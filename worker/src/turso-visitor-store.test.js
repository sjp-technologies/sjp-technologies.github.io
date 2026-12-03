import test from "node:test";
import assert from "node:assert/strict";
import { createClient } from "@libsql/client";
import { createTursoVisitorStore } from "./turso-visitor-store.js";

async function request(store, storeId, path, method = "GET", body) {
  const response = await store.fetch(storeId, new Request("https://unit.test" + path, {
    method,
    headers: body === undefined ? {} : { "Content-Type": "application/json" },
    body: body === undefined ? undefined : JSON.stringify(body),
  }));
  return { status: response.status, body: await response.json() };
}

test("visitor namespaces remain isolated and visits/stats work", async () => {
  const client = createClient({ url: ":memory:" });
  const store = createTursoVisitorStore(client);
  try {
    const first = await request(store, "medisondhan-visitor-store", "/visit", "POST", { visitorId: "med-user-0001" });
    assert.deepEqual(first.body, { ok: true, newVisitor: true });
    const again = await request(store, "medisondhan-visitor-store", "/visit", "POST", { visitorId: "med-user-0001" });
    assert.equal(again.body.newVisitor, false);
    await request(store, "global-visitor-store", "/visit", "POST", { visitorId: "sjp-user-0001" });

    const medStats = await request(store, "medisondhan-visitor-store", "/stats");
    const globalStats = await request(store, "global-visitor-store", "/stats");
    assert.equal(medStats.body.totalVisitors, 1);
    assert.equal(globalStats.body.totalVisitors, 1);
    assert.equal(medStats.body.todayVisitors, 1);
  } finally { client.close(); }
});

test("login rate limiting blocks on fifth failure and clears on success", async () => {
  const client = createClient({ url: ":memory:" });
  const store = createTursoVisitorStore(client);
  const key = "a".repeat(64);
  try {
    for (let i = 1; i <= 4; i++) {
      const result = await request(store, "global-visitor-store", "/login-rate-limit", "POST", { clientKey: key, action: "failure" });
      assert.equal(result.body.failures, i);
      assert.equal(result.status, 200);
    }
    const blocked = await request(store, "global-visitor-store", "/login-rate-limit", "POST", { clientKey: key, action: "failure" });
    assert.equal(blocked.status, 429);
    assert.equal(blocked.body.allowed, false);
    const reset = await request(store, "global-visitor-store", "/login-rate-limit", "POST", { clientKey: key, action: "success" });
    assert.equal(reset.body.reset, true);
    const check = await request(store, "global-visitor-store", "/login-rate-limit", "POST", { clientKey: key, action: "check" });
    assert.equal(check.body.allowed, true);
  } finally { client.close(); }
});

test("CMS, announcement, audit, backup dry-run and restore preserve namespace", async () => {
  const client = createClient({ url: ":memory:" });
  const store = createTursoVisitorStore(client);
  try {
    const announcement = await request(store, "global-visitor-store", "/config", "POST", { enabled: true, text: "সেবা আপডেট" });
    assert.equal(announcement.body.announcement.enabled, true);
    const page = await request(store, "global-visitor-store", "/pages", "POST", { page: "about", title: "আমাদের সম্পর্কে" });
    assert.equal(page.body.ok, true);
    const content = await request(store, "global-visitor-store", "/content", "POST", { heroTitle: "MediSondhan" });
    assert.equal(content.body.ok, true);

    const backup = await request(store, "global-visitor-store", "/backup");
    assert.equal(backup.body.format, "sjp-website-backup-v2");
    assert.equal(backup.body.storeId, "global-visitor-store");
    assert.equal(backup.body.siteConfig.length, 3);
    const dry = await request(store, "global-visitor-store", "/restore", "POST", { ...backup.body, dryRun: true });
    assert.equal(dry.body.validated, true);

    await request(store, "global-visitor-store", "/config", "POST", { enabled: false, text: "পরিবর্তিত" });
    const restored = await request(store, "global-visitor-store", "/restore", "POST", backup.body);
    assert.equal(restored.body.ok, true);
    const after = await request(store, "global-visitor-store", "/config");
    assert.equal(after.body.announcement.enabled, true);

    await request(store, "medisondhan-visitor-store", "/visit", "POST", { visitorId: "med-restore-user-1" });
    const medBackup = await request(store, "medisondhan-visitor-store", "/backup");
    assert.equal(medBackup.body.storeId, "medisondhan-visitor-store");
    assert.equal(medBackup.body.visitors.length, 1);
    await request(store, "medisondhan-visitor-store", "/visit", "POST", { visitorId: "med-restore-user-2" });
    const medRestore = await request(store, "medisondhan-visitor-store", "/restore", "POST", medBackup.body);
    assert.equal(medRestore.body.ok, true);
    const medStats = await request(store, "medisondhan-visitor-store", "/stats");
    assert.equal(medStats.body.totalVisitors, 1);
    const wrongStore = await request(store, "medisondhan-visitor-store", "/restore", "POST", backup.body);
    assert.equal(wrongStore.status, 400);
  } finally { client.close(); }
});

test("download clicks are counted and reported per store", async () => {
  const client = createClient({ url: ":memory:" });
  const store = createTursoVisitorStore(client);
  try {
    const add = await request(store, "global-visitor-store", "/download-click", "POST", { appId: "medhar-lorai", appName: "মেধার লড়াই" });
    assert.equal(add.body.tracked, true);
    const report = await request(store, "global-visitor-store", "/download-report");
    assert.equal(report.body.total, 1);
    assert.equal(report.body.apps[0].appId, "medhar-lorai");
    const medReport = await request(store, "medisondhan-visitor-store", "/download-report");
    assert.equal(medReport.body.total, 0);
  } finally { client.close(); }
});
