import test from "node:test";
import assert from "node:assert/strict";
import { createClient } from "@libsql/client";
import { createTursoVisitorStore } from "../../worker/src/turso-visitor-store.js";

const url = process.env.TURSO_DATABASE_URL || "";
const authToken = process.env.TURSO_AUTH_TOKEN || "";
if (!url || !authToken) throw new Error("TURSO_DATABASE_URL and TURSO_AUTH_TOKEN are required");
const client = createClient({ url, authToken });
const store = createTursoVisitorStore(client);
const visitorId = "ci-turso-" + crypto.randomUUID().replaceAll("-", "");
const request = (path, method = "GET", body) => new Request("https://visitor-store.test" + path, {
  method,
  ...(body === undefined ? {} : { headers: { "Content-Type": "application/json" }, body: JSON.stringify(body) }),
});
const json = async (response) => ({ status: response.status, body: await response.json() });

test("live Turso VisitorStore namespaces isolate visits and support backup validation", async () => {
  const med = "medisondhan-visitor-store";
  const global = "global-visitor-store";
  try {
    const visit = await json(await store.fetch(med, request("/visit", "POST", { visitorId })));
    assert.equal(visit.status, 200);
    assert.equal(visit.body.ok, true);
    assert.equal(visit.body.newVisitor, true);

    const stats = await json(await store.fetch(med, request("/stats")));
    assert.equal(stats.status, 200);
    assert.ok(stats.body.totalVisitors >= 1);
    assert.ok(stats.body.todayVisitors >= 1);

    const backup = await json(await store.fetch(med, request("/backup")));
    assert.equal(backup.status, 200);
    assert.equal(backup.body.format, "sjp-website-backup-v2");
    assert.equal(backup.body.storeId, med);
    assert.ok(backup.body.visitors.some((row) => row.visitor_id === visitorId));

    const dryRun = await json(await store.fetch(med, request("/restore", "POST", { ...backup.body, dryRun: true })));
    assert.equal(dryRun.status, 200);
    assert.equal(dryRun.body.dryRun, true);
    assert.equal(dryRun.body.validated, true);

    const crossNamespace = await json(await store.fetch(global, request("/backup")));
    assert.equal(crossNamespace.status, 200);
    assert.equal(crossNamespace.body.storeId, global);
    assert.equal(crossNamespace.body.visitors.some((row) => row.visitor_id === visitorId), false);

    const rejectedRestore = await json(await store.fetch(global, request("/restore", "POST", { ...backup.body, dryRun: true })));
    assert.equal(rejectedRestore.status, 400);
  } finally {
    for (const table of ["visitor_store_daily_visits", "visitor_store_visitors"]) {
      await client.execute({ sql: "DELETE FROM " + table + " WHERE store_id=? AND visitor_id=?", args: ["medisondhan-visitor-store", visitorId] });
    }
    await client.close();
  }
});
