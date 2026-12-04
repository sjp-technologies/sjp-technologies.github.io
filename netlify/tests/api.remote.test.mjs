import test from "node:test";
import assert from "node:assert/strict";

if (!process.env.TURSO_DATABASE_URL || !process.env.TURSO_AUTH_TOKEN) {
  throw new Error("Turso Development credentials are required");
}
const { default: handler } = await import("../functions/api.mjs");
const origin = "https://medisondhan.github.io";
const context = { ip: "198.51.100.27" };

async function get(path) {
  return handler(new Request("https://turso-dev-api.test" + path, {
    method: "GET",
    headers: { Origin: origin, Accept: "application/json" },
  }), context);
}

test("live Turso API health route responds", async () => {
  const response = await get("/health");
  assert.equal(response.status, 200);
  const data = await response.json();
  assert.equal(data.ok, true);
  assert.equal(data.service, "sjp-website-api");
});

for (const [label, query] of [
  ["English brand", "Napa"],
  ["English generic", "paracetamol"],
  ["Bengali generic", "প্যারাসিটামল"],
  ["Banglish generic", "paracetamol"],
]) {
  test("live Turso medicine search: " + label, async () => {
    const response = await get("/health-platform/search?q=" + encodeURIComponent(query) + "&type=medicine&limit=5");
    assert.equal(response.status, 200, await response.clone().text());
    const data = await response.json();
    assert.equal(data.ok, true);
    assert.equal(data.query, query);
    assert.ok(Number.isInteger(data.count));
    assert.ok(Array.isArray(data.results));
    assert.ok(data.results.length <= 5);
    for (const item of data.results) {
      assert.equal(item.entity_type, "medicine");
      assert.ok(item.entity_id);
      assert.ok(item.details);
      assert.ok(Array.isArray(item.alternatives));
    }
  });
}

test("live Turso API rejects invalid search input safely", async () => {
  const response = await get("/health-platform/search?q=&type=medicine");
  assert.equal(response.status, 400);
  const data = await response.json();
  assert.ok(data.error);
});

test("live Turso API detail route rejects an unknown record type", async () => {
  const response = await get("/health-platform/detail?type=unknown&id=test");
  assert.equal(response.status, 400);
});
