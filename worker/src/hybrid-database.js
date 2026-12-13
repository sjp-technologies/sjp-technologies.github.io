import { createClient } from "@libsql/client/web";
import { createD1Compat } from "./libsql-d1-adapter.js";
import { classifyD1FailoverError } from "./d1-failover-classifier.js";
import { decodeJournalArgs } from "./write-journal.js";

const STATEMENT = Symbol("medisondhan-journal-statement");
const APPLIED_DDL = "CREATE TABLE IF NOT EXISTS _medisondhan_applied_events (event_id TEXT PRIMARY KEY, applied_at TEXT NOT NULL)";
const DEFAULT_TURSO_URL = "libsql://medisondhan-prod-shahjalalsumon.aws-ap-southeast-1.turso.io";
const PRODUCTION_TURSO_HOST = "medisondhan-prod-shahjalalsumon.aws-ap-southeast-1.turso.io";
const markerReadyCache = new WeakMap();

function isFailoverError(error) {
  return classifyD1FailoverError(error).failover;
}

function jsonRequest(path, body, method = "POST") {
  return new Request("https://medisondhan-journal.internal" + path, {
    method,
    headers: { "Content-Type": "application/json" },
    ...(body === undefined ? {} : { body: JSON.stringify(body) }),
  });
}

export function createHybridDatabase(env, request = null, dependencies = {}) {
  const d1 = env.MEDISONDHAN_DB;
  if (!d1 || typeof d1.prepare !== "function" || typeof d1.batch !== "function") {
    throw new Error("Production D1 binding MEDISONDHAN_DB is unavailable");
  }
  if (!env.MEDISONDHAN_JOURNAL) throw new Error("MediSondhan durable write journal binding is unavailable");

  let markerReady = markerReadyCache.get(d1);
  if (!markerReady) { markerReady = { d1:false, turso:false }; markerReadyCache.set(d1, markerReady); }

  const journalId = env.MEDISONDHAN_JOURNAL.idFromName("medisondhan-write-journal-v1");
  const journal = env.MEDISONDHAN_JOURNAL.get(journalId);
  const runtimeEnvironment = String(env.MEDISONDHAN_ENV || "production").trim().toLowerCase();
  if (runtimeEnvironment !== "production" && runtimeEnvironment !== "staging") {
    throw new Error("Unsupported MEDISONDHAN_ENV; expected production or staging");
  }
  const tursoUrl = String(env.TURSO_DATABASE_URL || (runtimeEnvironment === "production" ? DEFAULT_TURSO_URL : "")).trim();
  const tursoToken = env.TURSO_AUTH_TOKEN;
  let tursoClient;
  let tursoCompat;

  function getTurso() {
    if (!tursoToken) throw new Error("TURSO_AUTH_TOKEN is not configured in the Worker");
    if (!tursoClient) {
      const parsed = new URL(tursoUrl);
      const expectedHost = runtimeEnvironment === "production"
        ? PRODUCTION_TURSO_HOST
        : "medisondhan-staging-" + String(env.TURSO_ORG || "").trim().toLowerCase() + ".aws-ap-southeast-1.turso.io";
      if ((runtimeEnvironment === "staging" && !String(env.TURSO_ORG || "").trim()) ||
          parsed.protocol !== "libsql:" ||
          parsed.hostname !== expectedHost ||
          parsed.port ||
          parsed.username ||
          parsed.password ||
          parsed.pathname !== "" ||
          parsed.search ||
          parsed.hash) {
        throw new Error(runtimeEnvironment === "staging"
          ? "Worker Turso endpoint is not pinned to the isolated Staging database"
          : "Worker Turso endpoint is not pinned to medisondhan-prod");
      }
      const makeClient = dependencies.createTursoClient || createClient;
      tursoClient = makeClient({ url: tursoUrl, authToken: tursoToken, intMode: "number" });
      tursoCompat = createD1Compat(tursoClient);
    }
    return { client: tursoClient, compat: tursoCompat };
  }

  async function journalCall(path, body, method = "POST") {
    const response = await journal.fetch(jsonRequest(path, body, method));
    const result = await response.json();
    if (!response.ok || result.ok !== true) throw new Error(result.error || "Write journal request failed");
    return result;
  }

  async function getState() {
    return journalCall("/state", undefined, "GET");
  }

  async function setMode(mode, reason) {
    return journalCall("/set-mode", { mode, reason });
  }

  function ownerId() {
    return crypto.randomUUID();
  }

  async function ensureMarker(target) {
    if (markerReady[target]) return;
    if (target === "d1") {
      await d1.prepare(APPLIED_DDL).run();
    } else {
      await getTurso().client.execute(APPLIED_DDL);
    }
    markerReady[target] = true;
  }

  async function applyClaimedEvent(target, event) {
    const statements = event.payload.statements.map((item) => ({
      sql: item.sql,
      args: decodeJournalArgs(item.args),
    }));
    const marker = {
      sql: "INSERT INTO _medisondhan_applied_events(event_id,applied_at) VALUES(?,?)",
      args: [event.eventId, new Date().toISOString()],
    };
    try {
      await ensureMarker(target);
      if (target === "d1") {
        const batch = [marker, ...statements].map((item) => d1.prepare(item.sql).bind(...item.args));
        return await d1.batch(batch);
      }
      const { compat } = getTurso();
      const batch = [marker, ...statements].map((item) => compat.prepare(item.sql).bind(...item.args));
      return await compat.batch(batch);
    } catch (error) {
      // The active database may have committed and the Worker may have died
      // before the Durable Object acknowledgement. The marker is committed in
      // the same transaction as the business statements, making replay safe.
      try {
        const found = target === "d1"
          ? await d1.prepare("SELECT event_id FROM _medisondhan_applied_events WHERE event_id=?").bind(event.eventId).first()
          : await getTurso().compat.prepare("SELECT event_id FROM _medisondhan_applied_events WHERE event_id=?").bind(event.eventId).first();
        if (found?.event_id === event.eventId) return [];
      } catch {}
      throw error;
    }
  }

  async function drainUntil(target, stopEventId, limit = 100) {
    const owner = ownerId();
    let applied = 0;
    for (; applied < limit; applied++) {
      const claim = await journalCall("/claim", { target, owner });
      const event = claim.event;
      if (!event) {
        if (claim.busy) { await new Promise((resolve) => setTimeout(resolve, 100)); continue; }
        break;
      }
      try {
        const results = await applyClaimedEvent(target, event);
        await journalCall("/ack", { target, eventId: event.eventId, owner });
        if (event.eventId === stopEventId) return { found: true, results };
      } catch (error) {
        await journalCall("/fail", {
          target, eventId: event.eventId, owner,
          error: String(error?.message || error).slice(0, 500),
        });
        throw error;
      }
    }
    return { found: false, applied };
  }

  async function eventApplied(eventId, target) {
    const response = await journal.fetch(new Request(
      "https://medisondhan-journal.internal/event?eventId=" + encodeURIComponent(eventId),
      { method: "GET" }
    ));
    if (!response.ok) return false;
    const result = await response.json();
    return target === "d1" ? result.d1Applied === true : result.tursoApplied === true;
  }

  async function persistWrite(statements, label = "worker-mutation", returnAll = false) {
    const suppliedKey = request?.headers?.get("Idempotency-Key") || "";
    const eventId = /^[A-Za-z0-9._:-]{8,160}$/.test(suppliedKey) ? suppliedKey : crypto.randomUUID();
    const appended = await journalCall("/append", {
      eventId,
      label,
      statements: statements.map((item) => ({ sql: item.sql, args: item.args })),
    });
    let state = await getState();
    if (env.MEDISONDHAN_PRIMARY_DATABASE === "turso" && state.mode !== "turso-primary") {
      await setMode("turso-primary", "Turso is the configured permanent production primary; D1 is a secondary replica");
      state = await getState();
    }
    let primaryTarget = state.mode === "turso-primary" ? "turso" : "d1";
    let primaryResults;

    if (primaryTarget === "d1") {
      try {
        const drained = await drainUntil("d1", eventId);
        if (!drained.found && !(await eventApplied(eventId, "d1"))) {
          throw new Error("D1 journal event remains pending after ordered replay");
        }
        primaryResults = drained.results || [];
      } catch (error) {
        if (!isFailoverError(error)) throw error;
        await setMode("turso-primary", classifyD1FailoverError(error).reason);
        primaryTarget = "turso";
      }
    }

    if (primaryTarget === "turso") {
      const drained = await drainUntil("turso", eventId);
      if (!drained.found && !(await eventApplied(eventId, "turso"))) {
        throw new Error("Turso journal event remains pending; no database committed this write");
      }
      primaryResults = drained.results || [];
      // Turso is the configured production primary. Do not make the user's
      // successful write wait for the secondary D1 replica; the durable journal
      // retains the event and scheduled reconciliation replays it.
      const mirror = (async () => {
        try {
          await drainUntil("d1", eventId);
          const refreshed = await getState();
          if (env.MEDISONDHAN_PRIMARY_DATABASE !== "turso" && refreshed.pendingD1 === 0) {
            await setMode("d1-primary", "D1 write replay succeeded; journal backlog reconciled");
          }
        } catch (error) {
          console.error("Background D1 replica replay deferred", String(error?.message || error).slice(0, 300));
        }
      })();
      if (typeof dependencies.waitUntil === "function") dependencies.waitUntil(mirror);
      else await mirror;
    } else {
      // D1 has committed the user's mutation. Turso mirroring is best-effort;
      // the durable journal retains any failure for scheduled retry.
      try { await drainUntil("turso", eventId); } catch (error) {
        // A staging run must never hide a broken replica path: its gate is
        // specifically proving that both isolated databases receive writes.
        if (runtimeEnvironment === "staging") throw error;
      }
    }

    const zeroResult = () => ({ success: true, meta: { changes: 0, rows_read: 0, rows_written: 0 } });
    const userResults = primaryResults.length ? primaryResults.slice(1) : [];
    if (appended.duplicate && userResults.length === 0) {
      return returnAll ? statements.map(() => zeroResult()) : zeroResult();
    }
    if (returnAll) return userResults.length ? userResults : statements.map(() => zeroResult());
    return userResults.length ? userResults[userResults.length - 1] : zeroResult();
  }

  async function read(sql, args, method, columnName) {
    let state = await getState();
    if (env.MEDISONDHAN_PRIMARY_DATABASE === "turso" && state.mode !== "turso-primary") {
      await setMode("turso-primary", "Turso is the configured permanent production primary; D1 is a secondary replica");
      await drainUntil("turso", "__read_failover_reconcile__", 1000);
      state = await getState();
      if (state.pendingTurso > 0) throw new Error("Turso primary read paused: journal backlog is not fully synchronized");
    }
    if (state.mode === "turso-primary") {
      const stmt = getTurso().compat.prepare(sql).bind(...args);
      return method === "first" ? stmt.first(columnName) : stmt.all();
    }
    try {
      return await d1.prepare(sql).bind(...args)[method](...(method === "first" && columnName !== undefined ? [columnName] : []));
    } catch (error) {
      if (!isFailoverError(error)) throw error;
      await setMode("turso-primary", classifyD1FailoverError(error).reason);
      // Never serve a stale replica after D1 fails. Replay every earlier D1
      // mutation first; if Turso is unavailable or backlog remains, fail closed.
      await drainUntil("turso", "__read_failover_reconcile__", 1000);
      const refreshed = await getState();
      if (refreshed.pendingTurso > 0) throw new Error("Turso read failover paused: replica journal backlog is not fully synchronized");
      const stmt = getTurso().compat.prepare(sql).bind(...args);
      return method === "first" ? stmt.first(columnName) : stmt.all();
    }
  }

  function prepare(sql) {
    if (typeof sql !== "string" || !sql.trim()) throw new TypeError("SQL must be a non-empty string");
    function make(args = []) {
      const statement = {
        [STATEMENT]: true,
        sql,
        args,
        bind(...values) { return make(values); },
        first(columnName) { return read(sql, args, "first", columnName); },
        all() { return read(sql, args, "all"); },
        run() { return persistWrite([{ sql, args }], "prepared-statement"); },
      };
      return statement;
    }
    return make();
  }

  async function batch(statements) {
    if (!Array.isArray(statements) || statements.length === 0) return [];
    const normalized = statements.map((statement) => {
      if (!statement?.[STATEMENT]) throw new TypeError("batch() accepts only statements prepared by this hybrid database");
      return { sql: statement.sql, args: statement.args };
    });
    return await persistWrite(normalized, "prepared-batch", true);
  }

  async function probeD1ReadAndWrite() {
    // D1 must have caught up with the schema migrations already applied to Turso.
    // Require the diagnostic price-range migration too; an older D1 must never be treated as schema-current.
    if (runtimeEnvironment === "production") {
      const schemaVersion = await d1.prepare("SELECT name FROM d1_migrations WHERE name=?")
        .bind("0118_diagnostic_test_price_ranges.sql").first();
      if (!schemaVersion?.name) throw new Error("D1 schema is behind the Turso production migration baseline");
    } else {
      const doctorColumns = await d1.prepare("PRAGMA table_info(doctors)").all();
      const medicineColumns = await d1.prepare("PRAGMA table_info(medicine_brands)").all();
      const doctorNames = new Set((doctorColumns.results || []).map((row) => String(row.name)));
      const medicineNames = new Set((medicineColumns.results || []).map((row) => String(row.name)));
      if (!doctorNames.has("registration_authority") ||
          !medicineNames.has("price_min_amount") ||
          !medicineNames.has("price_max_amount")) {
        throw new Error("Staging registration/publication schema is incomplete");
      }
    }
    // Recovery is accepted only after both a real read and a harmless,
    // idempotent write succeed. A successful ping alone is insufficient.
    await d1.prepare("SELECT COUNT(*) AS recovery_read_probe FROM d1_migrations").first();
    await ensureMarker("d1");
    await d1.prepare("INSERT INTO _medisondhan_applied_events(event_id,applied_at) VALUES('__recovery_probe__',?) ON CONFLICT(event_id) DO UPDATE SET applied_at=excluded.applied_at")
      .bind(new Date().toISOString()).run();
    return true;
  }

  async function reconcile({ maxEvents = 100 } = {}) {
    let state = await getState();
    if (env.MEDISONDHAN_PRIMARY_DATABASE === "turso" && state.mode !== "turso-primary") {
      await setMode("turso-primary", "Turso is the configured permanent production primary; D1 is a secondary replica");
      state = await getState();
    }
    if (state.mode === "turso-primary") {
      // Finish any event whose append survived a Worker crash but whose Turso
      // apply/ack did not. Turso is the active writer until D1 is reconciled.
      try { await drainUntil("turso", "__reconcile_probe__", maxEvents); } catch { return getState(); }
      try {
        await probeD1ReadAndWrite();
        await drainUntil("d1", "__reconcile_probe__", maxEvents);
        const refreshed = await getState();
        if (env.MEDISONDHAN_PRIMARY_DATABASE !== "turso" && refreshed.pendingD1 === 0 && refreshed.pendingTurso === 0) {
          await setMode("d1-primary", "D1 read/write probes passed and bidirectional journal backlog is zero");
        }
      } catch {}
      return getState();
    }
    // D1 is primary: recover any append left unfinished by a terminated
    // Worker, then mirror the same ordered journal into Turso.
    try {
      await drainUntil("d1", "__reconcile_probe__", maxEvents);
    } catch (error) {
      if (!isFailoverError(error)) return getState();
      await setMode("turso-primary", classifyD1FailoverError(error).reason);
      try { await drainUntil("turso", "__reconcile_probe__", maxEvents); } catch {}
      return getState();
    }
    try { await drainUntil("turso", "__reconcile_probe__", maxEvents); } catch {}
    return getState();
  }

  async function prune() {
    return journalCall("/prune", { confirm: "PRUNE_SYNCHRONIZED_EVENTS" });
  }

  return { prepare, batch, reconcile, getState, prune };
}

// Production retry marker after shared-guideline migration 0093.
// Production uses Turso as its permanent read/write primary; D1 is a reconciled replica.
// Production retry marker after migration 0094: pending Azithromycin candidates.
