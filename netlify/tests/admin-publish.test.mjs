import test from "node:test";
import assert from "node:assert/strict";
import { createClient } from "@libsql/client";
import worker from "../../worker/src/index.js";
import { createD1Compat } from "../../worker/src/libsql-d1-adapter.js";
import { createTursoVisitorStore, createTursoVisitorStoreBinding } from "../../worker/src/turso-visitor-store.js";

test("MediSondhan admin login, protected queue and verified publish flow", async () => {
  const client = createClient({ url: ":memory:" });
  const db = createD1Compat(client);
  const visitorStore = createTursoVisitorStore(client);
  const env = {
    MEDISONDHAN_DB: db,
    VISITOR_STORE: createTursoVisitorStoreBinding(visitorStore),
    MEDISONDHAN_ADMIN_PASSWORD: "test-medi-admin-password",
  };
  const origin = "https://medisondhan.github.io";
  const call = (path, method = "GET", body, token, requestOrigin = origin) => worker.fetch(
    new Request("https://api.test" + path, {
      method,
      headers: {
        Origin: requestOrigin,
        "CF-Connecting-IP": "198.51.100.77",
        ...(body === undefined ? {} : { "Content-Type": "application/json" }),
        ...(token ? { Authorization: "Bearer " + token } : {}),
      },
      ...(body === undefined ? {} : { body: JSON.stringify(body) }),
    }), env,
  );

  try {
    await client.batch([
      { sql: `CREATE TABLE facilities (
        id TEXT PRIMARY KEY, facility_type TEXT, name_bn TEXT, name_en TEXT,
        address_bn TEXT, address_en TEXT, area TEXT, city TEXT, district TEXT,
        phone_public_json TEXT, website TEXT, services_json TEXT, opening_hours_json TEXT,
        latitude REAL, longitude REAL, verification_status TEXT NOT NULL,
        source_refs_json TEXT NOT NULL DEFAULT '[]', last_verified_at TEXT,
        updated_at TEXT, created_at TEXT, updated_by TEXT, data_version INTEGER NOT NULL DEFAULT 1
      )`, args: [] },
      { sql: "CREATE TABLE doctors (id TEXT PRIMARY KEY, verification_status TEXT, created_at TEXT)", args: [] },
      { sql: `CREATE TABLE audit_logs (
        id INTEGER PRIMARY KEY AUTOINCREMENT, actor_uid TEXT, action TEXT,
        entity_type TEXT, entity_id TEXT, before_snapshot TEXT, after_snapshot TEXT
      )`, args: [] },
      { sql: "INSERT INTO facilities(id,name_bn,name_en,verification_status,source_refs_json,created_at,data_version) VALUES('ci-publish-facility','পরীক্ষা হাসপাতাল','Test Hospital','pending_review','[]','2026-12-05T00:00:00.000Z',1)", args: [] },
    ], "write");

    const noOrigin = await call("/admin/medisondhan-login", "POST", { password: env.MEDISONDHAN_ADMIN_PASSWORD }, undefined, "https://attacker.example");
    assert.equal(noOrigin.status, 403);

    const badLogin = await call("/admin/medisondhan-login", "POST", { password: "wrong-password" });
    assert.equal(badLogin.status, 401);

    const login = await call("/admin/medisondhan-login", "POST", { password: env.MEDISONDHAN_ADMIN_PASSWORD });
    assert.equal(login.status, 200);
    const { token, scope } = await login.json();
    assert.equal(scope, "medisondhan-dev-admin");
    assert.ok(token);

    const unauthenticated = await call("/admin/verification-queue");
    assert.equal(unauthenticated.status, 401);

    const queue = await call("/admin/verification-queue?type=facilities", "GET", undefined, token);
    assert.equal(queue.status, 200);
    const queueData = await queue.json();
    assert.equal(queueData.results.length, 1);
    assert.equal(queueData.results[0].record.id, "ci-publish-facility");

    const invalidEvidence = await call("/admin/verify-record", "POST", {
      entityType: "facilities", id: "ci-publish-facility", decision: "verified",
      reviewNote: "Source checked and record confirmed", evidenceUrls: [],
    }, token);
    assert.equal(invalidEvidence.status, 400);

    const invalidHttpEvidence = await call("/admin/verify-record", "POST", {
      entityType: "facilities", id: "ci-publish-facility", decision: "verified",
      reviewNote: "Source checked and record confirmed", evidenceUrls: ["http://example.org/source"],
    }, token);
    assert.equal(invalidHttpEvidence.status, 400);

    const publish = await call("/admin/verify-record", "POST", {
      entityType: "facilities", id: "ci-publish-facility", decision: "verified",
      reviewNote: "Source checked and record confirmed", evidenceUrls: ["https://example.org/source"],
    }, token);
    assert.equal(publish.status, 200);
    assert.equal((await publish.json()).verification_status, "verified");

    const stored = await client.execute({ sql: "SELECT verification_status,source_refs_json,data_version FROM facilities WHERE id=?", args: ["ci-publish-facility"] });
    assert.equal(stored.rows[0].verification_status, "verified");
    assert.equal(JSON.parse(stored.rows[0].source_refs_json).length, 1);
    assert.equal(Number(stored.rows[0].data_version), 2);

    const duplicateReview = await call("/admin/verify-record", "POST", {
      entityType: "facilities", id: "ci-publish-facility", decision: "verified",
      reviewNote: "Source checked and record confirmed", evidenceUrls: ["https://example.org/source"],
    }, token);
    assert.equal(duplicateReview.status, 409);

    const audit = await client.execute({ sql: "SELECT action FROM audit_logs WHERE entity_id='ci-publish-facility'", args: [] });
    assert.equal(audit.rows.length, 1);
    assert.equal(audit.rows[0].action, "RECORD_VERIFIED");
  } finally {
    await client.close();
  }
});
