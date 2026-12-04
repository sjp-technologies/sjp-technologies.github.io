import test from "node:test";
import assert from "node:assert/strict";

process.env.TURSO_DATABASE_URL = ":memory:";
process.env.ADMIN_PASSWORD = "unit-admin-secret";
const { default: handler } = await import("../functions/api.mjs");

test("Netlify API wrapper reuses Worker health endpoint", async () => { // isolated in-memory runtime
  const response = await handler(new Request("https://api.test/health"), { ip: "203.0.113.10" });
  assert.equal(response.status, 200);
  assert.deepEqual(await response.json(), { ok: true, service: "sjp-website-api" });
  assert.equal(response.headers.get("access-control-allow-origin"), "*");
});

test("Netlify API wrapper routes MediSondhan visits to isolated Turso store", async () => {
  const origin = "https://medisondhan.github.io";
  const visit = await handler(new Request("https://api.test/health-platform/visit", {
    method: "POST",
    headers: { Origin: origin, "Content-Type": "application/json" },
    body: JSON.stringify({ visitorId: "netlify-med-user-1" }),
  }), { ip: "203.0.113.11" });
  assert.equal(visit.status, 200);
  assert.deepEqual(await visit.json(), { ok: true, newVisitor: true });

  const stats = await handler(new Request("https://api.test/health-platform/stats", {
    headers: { Origin: origin },
  }), { ip: "203.0.113.11" });
  assert.equal(stats.status, 200);
  const data = await stats.json();
  assert.equal(data.totalVisitors, 1);
  assert.equal(data.todayVisitors, 1);
});

test("Netlify API wrapper rejects a disallowed origin for MediSondhan visit", async () => {
  const response = await handler(new Request("https://api.test/health-platform/visit", {
    method: "POST",
    headers: { Origin: "https://evil.example", "Content-Type": "application/json" },
    body: JSON.stringify({ visitorId: "bad-origin-visitor" }),
  }), { ip: "203.0.113.12" });
  assert.equal(response.status, 403);
});

test("protected MediSondhan backup route exports its separate visitor namespace", async () => {
  const origin = "https://medisondhan.github.io";
  const login = await handler(new Request("https://api.test/admin/login", {
    method: "POST",
    headers: { Origin: origin, "Content-Type": "application/json" },
    body: JSON.stringify({ password: "unit-admin-secret" }),
  }), { ip: "203.0.113.13" });
  assert.equal(login.status, 200);
  const { token } = await login.json();

  const visit = await handler(new Request("https://api.test/health-platform/visit", {
    method: "POST",
    headers: { Origin: origin, "Content-Type": "application/json" },
    body: JSON.stringify({ visitorId: "backup-med-user-1" }),
  }), { ip: "203.0.113.13" });
  assert.equal(visit.status, 200);

  const denied = await handler(new Request("https://api.test/admin/medisondhan-backup", {
    headers: { Origin: origin },
  }), { ip: "203.0.113.13" });
  assert.equal(denied.status, 401);

  const backup = await handler(new Request("https://api.test/admin/medisondhan-backup", {
    headers: { Origin: origin, Authorization: "Bearer " + token },
  }), { ip: "203.0.113.13" });
  assert.equal(backup.status, 200);
  const data = await backup.json();
  assert.equal(data.format, "sjp-website-backup-v2");
  assert.equal(data.storeId, "medisondhan-visitor-store");
  assert.equal(data.visitors.some((item) => item.visitor_id === "backup-med-user-1"), true);
});

test("dedicated API host root returns a small service status document", async () => { // CI also lints both production deployment workflows
  const response = await handler(new Request("https://api.test/"), { ip: "203.0.113.14" });
  assert.equal(response.status, 200);
  assert.deepEqual(await response.json(), { ok: true, service: "MediSondhan API", health: "/health" });
});
