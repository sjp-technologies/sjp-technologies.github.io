import test from "node:test";
import assert from "node:assert/strict";

process.env.TURSO_DATABASE_URL = ":memory:";
const { default: handler } = await import("./api.mjs");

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
