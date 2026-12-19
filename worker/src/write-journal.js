const json = (value, status = 200) => new Response(JSON.stringify(value), {
  status,
  headers: { "Content-Type": "application/json; charset=utf-8", "Cache-Control": "no-store" },
});

const TARGETS = new Set(["d1", "turso"]);
const MAX_STATEMENTS = 100;
const MAX_SQL_LENGTH = 20000;
const MAX_EVENT_BYTES = 512 * 1024;
const LEASE_MS = 30000;

function safeArgs(args) {
  if (!Array.isArray(args)) throw new Error("Journal statement args must be an array");
  return args.map((value) => {
    if (value === undefined) return null;
    if (value === null || typeof value === "string" || typeof value === "number" || typeof value === "boolean") return value;
    if (typeof value === "bigint") return { __type: "bigint", value: value.toString() };
    if (value instanceof Uint8Array) return { __type: "blob", value: Array.from(value) };
    throw new Error("Unsupported journal argument type");
  });
}

function decodeArgs(args) {
  return (args || []).map((value) => {
    if (value && value.__type === "bigint") return BigInt(value.value);
    if (value && value.__type === "blob") return new Uint8Array(value.value);
    return value;
  });
}

export class MediSondhanWriteJournal {
  constructor(ctx) {
    this.ctx = ctx;
    const sql = ctx.storage.sql;
    sql.exec(`
      CREATE TABLE IF NOT EXISTS journal_events (
        event_id TEXT PRIMARY KEY,
        sequence_no INTEGER NOT NULL UNIQUE,
        payload_json TEXT NOT NULL,
        created_at TEXT NOT NULL,
        d1_applied INTEGER NOT NULL DEFAULT 0,
        turso_applied INTEGER NOT NULL DEFAULT 0,
        d1_attempts INTEGER NOT NULL DEFAULT 0,
        turso_attempts INTEGER NOT NULL DEFAULT 0,
        last_error TEXT,
        lease_target TEXT,
        lease_owner TEXT,
        lease_until INTEGER
      )
    `);
    sql.exec("CREATE INDEX IF NOT EXISTS idx_journal_events_d1_pending ON journal_events(d1_applied, sequence_no)");
    sql.exec("CREATE INDEX IF NOT EXISTS idx_journal_events_turso_pending ON journal_events(turso_applied, sequence_no)");
    sql.exec(`
      CREATE TABLE IF NOT EXISTS journal_meta (
        meta_key TEXT PRIMARY KEY,
        meta_value TEXT NOT NULL,
        updated_at TEXT NOT NULL
      )
    `);
    sql.exec(
      "INSERT OR IGNORE INTO journal_meta(meta_key,meta_value,updated_at) VALUES('mode','d1-primary',?)",
      new Date().toISOString()
    );
    sql.exec(
      "INSERT OR IGNORE INTO journal_meta(meta_key,meta_value,updated_at) VALUES('reason','initial-primary',?)",
      new Date().toISOString()
    );
  }

  getMeta(key) {
    const row = this.ctx.storage.sql.exec(
      "SELECT meta_value FROM journal_meta WHERE meta_key=?",
      key
    ).toArray()[0];
    return row?.meta_value ?? null;
  }

  setMeta(key, value) {
    this.ctx.storage.sql.exec(
      "INSERT INTO journal_meta(meta_key,meta_value,updated_at) VALUES(?,?,?) ON CONFLICT(meta_key) DO UPDATE SET meta_value=excluded.meta_value,updated_at=excluded.updated_at",
      key, String(value), new Date().toISOString()
    );
  }

  state() {
    const counts = this.ctx.storage.sql.exec(`
      SELECT
        COUNT(*) AS total,
        SUM(CASE WHEN d1_applied=0 THEN 1 ELSE 0 END) AS pending_d1,
        SUM(CASE WHEN turso_applied=0 THEN 1 ELSE 0 END) AS pending_turso,
        SUM(CASE WHEN d1_applied=1 AND turso_applied=1 THEN 1 ELSE 0 END) AS synchronized
      FROM journal_events
    `).one();
    return {
      mode: this.getMeta("mode") || "d1-primary",
      reason: this.getMeta("reason") || "unknown",
      totalEvents: Number(counts?.total || 0),
      pendingD1: Number(counts?.pending_d1 || 0),
      pendingTurso: Number(counts?.pending_turso || 0),
      synchronized: Number(counts?.synchronized || 0),
    };
  }

  async fetch(request) {
    const url = new URL(request.url);
    try {
      if (url.pathname === "/state" && request.method === "GET") return json({ ok: true, ...this.state() });

      if (url.pathname === "/append" && request.method === "POST") {
        const body = await request.json();
        const eventId = String(body.eventId || "").trim();
        const statements = body.statements;
        if (!/^[A-Za-z0-9._:-]{8,160}$/.test(eventId)) return json({ ok: false, error: "Invalid eventId" }, 400);
        if (!Array.isArray(statements) || statements.length < 1 || statements.length > MAX_STATEMENTS) {
          return json({ ok: false, error: "Invalid journal statement count" }, 400);
        }
        const normalized = statements.map((item) => {
          if (!item || typeof item.sql !== "string" || !item.sql.trim() || item.sql.length > MAX_SQL_LENGTH) {
            throw new Error("Invalid journal SQL statement");
          }
          return { sql: item.sql, args: safeArgs(item.args || []) };
        });
        const payload = JSON.stringify({ statements: normalized, label: String(body.label || "mutation").slice(0, 100) });
        if (new TextEncoder().encode(payload).byteLength > MAX_EVENT_BYTES) return json({ ok: false, error: "Journal event exceeds size limit" }, 413);
        let sequenceNo, duplicate = false;
        this.ctx.storage.transactionSync(() => {
          const existing = this.ctx.storage.sql.exec(
            "SELECT sequence_no FROM journal_events WHERE event_id=?",
            eventId
          ).toArray()[0];
          if (existing) {
            if (existing.payload_json !== payload) throw new Error("Idempotency key reused with a different mutation payload");
            sequenceNo = Number(existing.sequence_no);
            duplicate = true;
            return;
          }
          const max = this.ctx.storage.sql.exec("SELECT COALESCE(MAX(sequence_no),0)+1 AS next FROM journal_events").one();
          sequenceNo = Number(max.next);
          this.ctx.storage.sql.exec(
            "INSERT INTO journal_events(event_id,sequence_no,payload_json,created_at) VALUES(?,?,?,?)",
            eventId, sequenceNo, payload, new Date().toISOString()
          );
        });
        return json({ ok: true, eventId, sequenceNo, duplicate });
      }

      if (url.pathname === "/failed-events" && request.method === "GET") {
        const rows = this.ctx.storage.sql.exec(
          "SELECT event_id,sequence_no,created_at,d1_applied,turso_applied,d1_attempts,turso_attempts,last_error FROM journal_events WHERE (d1_applied=0 OR turso_applied=0) AND last_error IS NOT NULL ORDER BY sequence_no LIMIT 100"
        ).toArray();
        return json({ ok: true, events: rows.map(row => ({
          eventId: row.event_id, sequenceNo: Number(row.sequence_no), createdAt: row.created_at,
          d1Applied: Number(row.d1_applied) === 1, tursoApplied: Number(row.turso_applied) === 1,
          d1Attempts: Number(row.d1_attempts), tursoAttempts: Number(row.turso_attempts),
          lastError: String(row.last_error || "").slice(0, 500)
        })) });
      }

      if (url.pathname === "/quarantine-bmdc-check" && request.method === "POST") {
        const body = await request.json();
        const eventIds = Array.isArray(body.eventIds) ? [...new Set(body.eventIds.map(value => String(value)))] : [];
        if (!eventIds.length || eventIds.length > 100 || body.confirm !== "QUARANTINE_FAILED_BMDC_EDITOR_WRITES") {
          return json({ ok: false, error: "Explicit BMDC journal recovery confirmation and event IDs are required" }, 400);
        }
        const quarantined = [];
        this.ctx.storage.transactionSync(() => {
          for (const eventId of eventIds) {
            const row = this.ctx.storage.sql.exec(
              "SELECT event_id,last_error,d1_applied,turso_applied FROM journal_events WHERE event_id=?",
              eventId
            ).toArray()[0];
            if (!row || !String(row.last_error || "").includes("CHECK constraint failed: bmdc_check_status IN ('not_checked','verified','not_found','needs_manual_review')")) {
              throw new Error("Refusing to quarantine an event without the exact known BMDC CHECK failure");
            }
            if (Number(row.d1_applied) === 1 || Number(row.turso_applied) === 1) {
              throw new Error("Refusing to quarantine an event already applied to one or more databases");
            }
            this.ctx.storage.sql.exec(
              "UPDATE journal_events SET d1_applied=1,turso_applied=1,last_error=?,lease_target=NULL,lease_owner=NULL,lease_until=NULL WHERE event_id=?",
              "QUARANTINED (not applied): " + String(row.last_error).slice(0, 350), eventId
            );
            quarantined.push(eventId);
          }
        });
        return json({ ok: true, quarantined });
      }

      if (url.pathname === "/event" && request.method === "GET") {
        const eventId = String(url.searchParams.get("eventId") || "");
        if (!eventId) return json({ ok: false, error: "eventId is required" }, 400);
        const row = this.ctx.storage.sql.exec(
          "SELECT event_id,sequence_no,d1_applied,turso_applied FROM journal_events WHERE event_id=?",
          eventId
        ).toArray()[0];
        if (!row) return json({ ok: false, error: "Journal event not found" }, 404);
        return json({
          ok: true, eventId: row.event_id, sequenceNo: Number(row.sequence_no),
          d1Applied: Number(row.d1_applied) === 1,
          tursoApplied: Number(row.turso_applied) === 1
        });
      }

      if (url.pathname === "/claim" && request.method === "POST") {
        const body = await request.json();
        const target = String(body.target || "");
        const owner = String(body.owner || "");
        if (!TARGETS.has(target) || !/^[A-Za-z0-9._:-]{8,160}$/.test(owner)) return json({ ok: false, error: "Invalid claim target or owner" }, 400);
        let claimed = null, busy = false;
        const now = Date.now();
        this.ctx.storage.transactionSync(() => {
          const row = this.ctx.storage.sql.exec(
            "SELECT event_id,sequence_no,payload_json,lease_until,lease_owner,lease_target FROM journal_events WHERE " + (target === "d1" ? "d1_applied=0" : "turso_applied=0") + " ORDER BY sequence_no LIMIT 1"
          ).toArray()[0];
          if (!row) return;
          if (row.lease_until && Number(row.lease_until) > now && (row.lease_owner !== owner || row.lease_target !== target)) { busy = true; return; }
          this.ctx.storage.sql.exec(
            "UPDATE journal_events SET lease_target=?,lease_owner=?,lease_until=? WHERE event_id=?",
            target, owner, now + LEASE_MS, row.event_id
          );
          claimed = {
            eventId: row.event_id,
            sequenceNo: Number(row.sequence_no),
            payload: JSON.parse(row.payload_json),
            leaseOwner: owner,
            leaseUntil: now + LEASE_MS,
          };
        });
        return json({ ok: true, event: claimed, busy });
      }

      if (url.pathname === "/ack" && request.method === "POST") {
        const body = await request.json();
        const target = String(body.target || ""), eventId = String(body.eventId || ""), owner = String(body.owner || "");
        if (!TARGETS.has(target) || !eventId || !owner) return json({ ok: false, error: "Invalid acknowledgement" }, 400);
        const appliedColumn = target === "d1" ? "d1_applied" : "turso_applied";
        const result = this.ctx.storage.sql.exec(
          "UPDATE journal_events SET " + appliedColumn + "=1,last_error=NULL,lease_target=NULL,lease_owner=NULL,lease_until=NULL WHERE event_id=? AND lease_target=? AND lease_owner=?",
          eventId, target, owner
        );
        const changed = Number(this.ctx.storage.sql.exec("SELECT changes() AS n").one().n || 0);
        if (!changed) return json({ ok: false, error: "Journal lease lost before acknowledgement" }, 409);
        return json({ ok: true, eventId, target });
      }

      if (url.pathname === "/fail" && request.method === "POST") {
        const body = await request.json();
        const target = String(body.target || ""), eventId = String(body.eventId || ""), owner = String(body.owner || "");
        if (!TARGETS.has(target) || !eventId || !owner) return json({ ok: false, error: "Invalid failure report" }, 400);
        const attemptsColumn = target === "d1" ? "d1_attempts" : "turso_attempts";
        this.ctx.storage.sql.exec(
          "UPDATE journal_events SET " + attemptsColumn + "=" + attemptsColumn + "+1,last_error=?,lease_target=NULL,lease_owner=NULL,lease_until=NULL WHERE event_id=? AND lease_target=? AND lease_owner=?",
          String(body.error || "unknown").slice(0, 500), eventId, target, owner
        );
        return json({ ok: true, eventId, target });
      }

      if (url.pathname === "/set-mode" && request.method === "POST") {
        const body = await request.json();
        const mode = String(body.mode || "");
        const reason = String(body.reason || "operator-or-health-check").slice(0, 200);
        if (!["d1-primary", "turso-primary"].includes(mode)) return json({ ok: false, error: "Invalid journal mode" }, 400);
        const current = this.getMeta("mode") || "d1-primary";
        if (mode === "d1-primary") {
          const pending = this.ctx.storage.sql.exec("SELECT SUM(CASE WHEN d1_applied=0 THEN 1 ELSE 0 END) AS pending_d1,SUM(CASE WHEN turso_applied=0 THEN 1 ELSE 0 END) AS pending_turso FROM journal_events").one();
          const pendingD1 = Number(pending?.pending_d1 || 0);
          const pendingTurso = Number(pending?.pending_turso || 0);
          if (pendingD1 > 0 || pendingTurso > 0) return json({ ok: false, error: "Cannot restore D1 primary until both databases are reconciled", pendingD1, pendingTurso }, 409);
        }
        if (current !== mode) {
          this.setMeta("mode", mode);
          this.setMeta("reason", reason);
        }
        return json({ ok: true, ...this.state() });
      }

      if (url.pathname === "/prune" && request.method === "POST") {
        const body = await request.json();
        if (body.confirm !== "PRUNE_SYNCHRONIZED_EVENTS") return json({ ok: false, error: "Explicit prune confirmation required" }, 400);
        const cutoff = new Date(Date.now() - 30 * 86400000).toISOString();
        const result = this.ctx.storage.sql.exec(
          "DELETE FROM journal_events WHERE d1_applied=1 AND turso_applied=1 AND created_at<?",
          cutoff
        );
        return json({ ok: true, deleted: Number(result.rowsWritten || 0) });
      }

      return json({ ok: false, error: "Not found" }, 404);
    } catch (error) {
      return json({ ok: false, error: String(error?.message || error).slice(0, 300) }, 500);
    }
  }
}

export function decodeJournalArgs(args) {
  return decodeArgs(args);
}
