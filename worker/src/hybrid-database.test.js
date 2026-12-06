import test from "node:test";
import assert from "node:assert/strict";
import { createHybridDatabase } from "./hybrid-database.js";

function fakeJournalBinding() {
  const events = new Map();
  let sequence = 0;
  let mode = "d1-primary";
  let reason = "initial-primary";
  function state() {
    const all = [...events.values()];
    return {
      mode, reason, totalEvents: all.length,
      pendingD1: all.filter(x => !x.d1Applied).length,
      pendingTurso: all.filter(x => !x.tursoApplied).length,
      synchronized: all.filter(x => x.d1Applied && x.tursoApplied).length,
    };
  }
  return {
    idFromName: () => "journal-test",
    get: () => ({
      async fetch(request) {
        const url = new URL(request.url);
        let body = {};
        if (request.method === "POST") body = await request.json();
        if (url.pathname === "/state") return Response.json({ ok: true, ...state() });
        if (url.pathname === "/append") {
          const old = events.get(body.eventId);
          const payload = JSON.stringify({ statements: body.statements, label: body.label });
          if (old && old.payloadJson !== payload) return Response.json({ ok: false, error: "idempotency payload mismatch" }, { status: 409 });
          if (old) return Response.json({ ok: true, eventId: old.eventId, sequenceNo: old.sequenceNo, duplicate: true });
          const event = { eventId: body.eventId, sequenceNo: ++sequence, payload: { statements: body.statements, label: body.label }, payloadJson: payload, d1Applied: false, tursoApplied: false };
          events.set(event.eventId, event);
          return Response.json({ ok: true, eventId: event.eventId, sequenceNo: event.sequenceNo, duplicate: false });
        }
        if (url.pathname === "/event") {
          const event = events.get(url.searchParams.get("eventId"));
          if (!event) return Response.json({ ok: false, error: "not found" }, { status: 404 });
          return Response.json({ ok: true, d1Applied: event.d1Applied, tursoApplied: event.tursoApplied });
        }
        if (url.pathname === "/claim") {
          const target = body.target;
          const event = [...events.values()].sort((a,b)=>a.sequenceNo-b.sequenceNo).find(x => target === "d1" ? !x.d1Applied : !x.tursoApplied);
          return Response.json({ ok: true, event: event ? { eventId:event.eventId, sequenceNo:event.sequenceNo, payload:event.payload, leaseOwner:body.owner } : null });
        }
        if (url.pathname === "/ack") {
          const event = events.get(body.eventId);
          if (!event) return Response.json({ ok:false,error:"missing event" }, { status:404 });
          if (body.target === "d1") event.d1Applied = true; else event.tursoApplied = true;
          return Response.json({ ok:true });
        }
        if (url.pathname === "/fail") return Response.json({ ok:true });
        if (url.pathname === "/set-mode") {
          if (body.mode === "d1-primary" && (state().pendingD1 || state().pendingTurso)) {
            return Response.json({ ok:false,error:"backlog" }, { status:409 });
          }
          mode = body.mode; reason = body.reason;
          return Response.json({ ok:true, ...state() });
        }
        return Response.json({ ok:false,error:"not found" }, { status:404 });
      }
    })
  };
}

function fakeD1({ quota = false, readQuota = false, schemaReady = true } = {}) {
  const applied = new Set();
  const writes = [];
  function prepare(sql) {
    let args = [];
    return {
      sql,
      get args() { return args; },
      bind(...values) { args = values; return this; },
      async run() {
        if (sql.includes("_medisondhan_applied_events") && sql.includes("__recovery_probe__")) applied.add("__recovery_probe__");
        return { success:true, meta:{changes:0,rows_read:0,rows_written:0} };
      },
      async first() {
        if (readQuota && sql.trim().toUpperCase().startsWith("SELECT")) throw new Error("D1 Error 7500: daily row read quota exceeded");
        if (sql.includes("SELECT name FROM d1_migrations WHERE name=?")) {
          return schemaReady ? { name:args[0] } : null;
        }
        if (sql.includes("SELECT event_id FROM _medisondhan_applied_events")) {
          return applied.has(args[0]) ? { event_id:args[0] } : null;
        }
        if (sql.includes("recovery_read_probe")) return { recovery_read_probe:103 };
        return null;
      },
      async all() { if (readQuota) throw new Error("D1 Error 7500: daily row read quota exceeded"); return { success:true,results:[] }; }
    };
  }
  return {
    prepare,
    async batch(statements) {
      if (quota) throw new Error("D1 Error 7500: daily row write quota exceeded");
      const eventId = statements[0].args[0];
      if (applied.has(eventId)) throw new Error("UNIQUE constraint failed: _medisondhan_applied_events.event_id");
      applied.add(eventId);
      writes.push(...statements.slice(1).map(x=>({sql:x.sql,args:x.args})));
      return statements.map((_,i)=>({success:true,meta:{changes:i===0?1:1,rows_read:0,rows_written:1}}));
    },
    applied, writes,
    setQuota(value) { quota = value; },
    setReadQuota(value) { readQuota = value; },
    setSchemaReady(value) { schemaReady = value; }
  };
}

function fakeTursoClient({ unavailable = false } = {}) {
  const applied = new Set();
  const writes = [];
  return {
    async execute(input) {
      if (unavailable) throw new Error("Turso service unavailable");
      const sql = typeof input === "string" ? input : input.sql;
      const args = typeof input === "string" ? [] : input.args || [];
      if (sql.includes("SELECT event_id FROM _medisondhan_applied_events")) {
        return { columns:["event_id"], rows:applied.has(args[0]) ? [[args[0]]] : [], rowsAffected:0 };
      }
      return { columns:[],rows:[],rowsAffected:0 };
    },
    async batch(statements) {
      if (unavailable) throw new Error("Turso service unavailable");
      const eventId = statements[0].args[0];
      if (applied.has(eventId)) throw new Error("UNIQUE constraint failed: _medisondhan_applied_events.event_id");
      applied.add(eventId);
      writes.push(...statements.slice(1));
      return statements.map(()=>({columns:[],rows:[],rowsAffected:1,rowsRead:0,rowsWritten:1}));
    },
    close() {},
    applied, writes,
    setUnavailable(value) { unavailable = value; }
  };
}

function setup({ quota = false, readQuota = false, schemaReady = true, tursoUnavailable = false, environment = "production", tursoOrg = "shahjalalsumon", tursoUrl = "libsql://medisondhan-prod-shahjalalsumon.aws-ap-southeast-1.turso.io" } = {}) {
  const d1 = fakeD1({ quota, readQuota, schemaReady });
  const turso = fakeTursoClient({ unavailable:tursoUnavailable });
  const journal = fakeJournalBinding();
  const env = {
    MEDISONDHAN_DB:d1,
    MEDISONDHAN_JOURNAL:journal,
    MEDISONDHAN_ENV:environment,
    TURSO_ORG:tursoOrg,
    TURSO_DATABASE_URL:tursoUrl,
    TURSO_AUTH_TOKEN:"unit-test-token"
  };
  const db = createHybridDatabase(env, null, { createTursoClient:()=>turso });
  return { db,d1,turso,journal };
}

test("D1-primary write is journaled, committed to D1, then mirrored to Turso", async () => {
  const { db,d1,turso,journal } = setup();
  const result = await db.prepare("INSERT INTO facilities(id) VALUES(?)").bind("facility-1").run();
  assert.equal(result.meta.changes, 1);
  assert.equal(d1.writes.length, 1);
  assert.equal(turso.writes.length, 1);
  const state = await (await journal.get("journal-test").fetch(new Request("https://journal/state"))).json();
  assert.equal(state.mode, "d1-primary");
  assert.equal(state.pendingD1, 0);
  assert.equal(state.pendingTurso, 0);
});


test("multi-statement business and audit writes share one atomic journal event", async () => {
  const { db,d1,turso,journal } = setup();
  const results = await db.batch([
    db.prepare("UPDATE facilities SET verification_status=? WHERE id=?").bind("verified","facility-4"),
    db.prepare("INSERT INTO audit_logs(action,entity_id) VALUES(?,?)").bind("RECORD_VERIFIED","facility-4")
  ]);
  assert.equal(results.length, 2);
  assert.equal(results[0].meta.changes, 1);
  assert.equal(results[1].meta.changes, 1);
  assert.equal(d1.writes.length, 2);
  assert.equal(turso.writes.length, 2);
  const state = await (await journal.get("journal-test").fetch(new Request("https://journal/state"))).json();
  assert.equal(state.totalEvents, 1);
  assert.equal(state.pendingD1, 0);
  assert.equal(state.pendingTurso, 0);
});

test("D1 Error 7500 moves writes to Turso and recovery waits for replay", async () => {
  const { db,d1,turso,journal } = setup({ quota:true });
  const result = await db.prepare("INSERT INTO facilities(id) VALUES(?)").bind("facility-2").run();
  assert.equal(result.meta.changes, 1);
  assert.equal(d1.writes.length, 0);
  assert.equal(turso.writes.length, 1);
  let state = await (await journal.get("journal-test").fetch(new Request("https://journal/state"))).json();
  assert.equal(state.mode, "turso-primary");
  assert.equal(state.pendingD1, 1);
  assert.equal(state.pendingTurso, 0);

  d1.setQuota(false);
  await db.reconcile({ maxEvents:100 });
  state = await (await journal.get("journal-test").fetch(new Request("https://journal/state"))).json();
  assert.equal(state.mode, "d1-primary");
  assert.equal(state.pendingD1, 0);
  assert.equal(state.pendingTurso, 0);
  assert.equal(d1.writes.length, 1);
});



test("D1 read quota routes reads to synchronized Turso; Turso outage fails closed", async () => {
  const { db,journal } = setup({ readQuota:true });
  const result = await db.prepare("SELECT id FROM facilities").all();
  assert.deepEqual(result.results, []);
  let state = await (await journal.get("journal-test").fetch(new Request("https://journal/state"))).json();
  assert.equal(state.mode, "turso-primary");

  const unavailable = setup({ readQuota:true, tursoUnavailable:true });
  await assert.rejects(unavailable.db.prepare("SELECT id FROM facilities").all(), /Turso service unavailable/);
  state = await (await unavailable.journal.get("journal-test").fetch(new Request("https://journal/state"))).json();
  assert.equal(state.mode, "turso-primary");
});

test("Turso outage leaves D1-committed journal events pending and retries automatically", async () => {
  const { db,turso,journal } = setup({ tursoUnavailable:true });
  const result = await db.prepare("INSERT INTO facilities(id) VALUES(?)").bind("facility-5").run();
  assert.equal(result.meta.changes, 1);
  let state = await (await journal.get("journal-test").fetch(new Request("https://journal/state"))).json();
  assert.equal(state.pendingD1, 0);
  assert.equal(state.pendingTurso, 1);

  await db.reconcile({ maxEvents:100 });
  state = await (await journal.get("journal-test").fetch(new Request("https://journal/state"))).json();
  assert.equal(state.pendingTurso, 1);

  turso.setUnavailable(false);
  await db.reconcile({ maxEvents:100 });
  state = await (await journal.get("journal-test").fetch(new Request("https://journal/state"))).json();
  assert.equal(state.pendingTurso, 0);
  assert.equal(state.synchronized, 1);
});

test("Idempotency-Key prevents duplicate journal application", async () => {
  const { d1,turso } = setup();
  const request = new Request("https://api.test", { headers:{ "Idempotency-Key":"request-0000001" } });
  const { createHybridDatabase: make } = await import("./hybrid-database.js");
  const env = {
    MEDISONDHAN_DB:d1,
    MEDISONDHAN_JOURNAL:fakeJournalBinding(),
    TURSO_DATABASE_URL:"libsql://medisondhan-prod-shahjalalsumon.aws-ap-southeast-1.turso.io",
    TURSO_AUTH_TOKEN:"unit-test-token"
  };
  const db = make(env, request, { createTursoClient:()=>turso });
  const first = await db.prepare("INSERT INTO facilities(id) VALUES(?)").bind("facility-3").run();
  const second = await db.prepare("INSERT INTO facilities(id) VALUES(?)").bind("facility-3").run();
  assert.equal(first.meta.changes, 1);
  assert.equal(second.meta.changes, 0);
  assert.equal(d1.writes.length, 1);
  assert.equal(turso.writes.length, 1);
});


test("explicit staging environment accepts only its exact isolated Turso endpoint", async () => {
  const staged = setup({
    environment:"staging",
    tursoUrl:"libsql://medisondhan-staging-shahjalalsumon.aws-ap-southeast-1.turso.io"
  });
  await staged.db.prepare("INSERT INTO facilities(id) VALUES(?)").bind("staging-only").run();
  assert.equal(staged.turso.writes.length, 1);

  const wrongHost = setup({
    environment:"staging",
    tursoUrl:"libsql://medisondhan-prod-shahjalalsumon.aws-ap-southeast-1.turso.io"
  });
  await assert.rejects(
    wrongHost.db.prepare("INSERT INTO facilities(id) VALUES(?)").bind("blocked").run(),
    /not pinned to the isolated Staging database/
  );

  const wrongOrg = setup({
    environment:"staging",
    tursoOrg:"other-org",
    tursoUrl:"libsql://medisondhan-staging-shahjalalsumon.aws-ap-southeast-1.turso.io"
  });
  await assert.rejects(
    wrongOrg.db.prepare("INSERT INTO facilities(id) VALUES(?)").bind("blocked").run(),
    /not pinned to the isolated Staging database/
  );
});


test("D1 does not become primary until the Turso migration baseline is present", async () => {
  const { db,d1,journal } = setup({ quota:true });
  await db.prepare("INSERT INTO facilities(id) VALUES(?)").bind("facility-schema-gate").run();
  d1.setQuota(false);
  d1.setSchemaReady(false);
  await db.reconcile({ maxEvents:100 });
  let state = await (await journal.get("journal-test").fetch(new Request("https://journal/state"))).json();
  assert.equal(state.mode, "turso-primary");
  assert.equal(state.pendingD1, 1);

  d1.setSchemaReady(true);
  await db.reconcile({ maxEvents:100 });
  state = await (await journal.get("journal-test").fetch(new Request("https://journal/state"))).json();
  assert.equal(state.mode, "d1-primary");
  assert.equal(state.pendingD1, 0);
  assert.equal(state.pendingTurso, 0);
});
