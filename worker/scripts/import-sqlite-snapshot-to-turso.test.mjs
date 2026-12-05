import test from "node:test";
import assert from "node:assert/strict";
import { tableChecksum } from "./import-sqlite-snapshot-to-turso.mjs";

function fakeClient(rows) {
  return {
    async execute(input) {
      const sql = typeof input === "string" ? input : input.sql;
      if (!/ORDER BY/.test(sql)) return { rows: rows.map((row) => [...row]) };
      const sorted = rows.map((row) => [...row]).sort((a, b) => JSON.stringify(a).localeCompare(JSON.stringify(b)));
      const args = input.args || [];
      return { rows: sorted.slice(Number(args[1]), Number(args[1]) + Number(args[0])) };
    },
  };
}

test("table checksum is independent of row order", async () => {
  const a = await tableChecksum(fakeClient([[1, "alpha"], [2, "beta"]]), "items", ["id", "name"], { pageSize: 1 });
  const b = await tableChecksum(fakeClient([[2, "beta"], [1, "alpha"]]), "items", ["id", "name"]);
  assert.equal(a, b);
  assert.match(a, /^[a-f0-9]{64}$/);
});

test("table checksum detects changed content", async () => {
  const a = await tableChecksum(fakeClient([[1, "alpha"], [2, "beta"]]), "items", ["id", "name"]);
  const b = await tableChecksum(fakeClient([[1, "alpha"], [2, "BETA"]]), "items", ["id", "name"]);
  assert.notEqual(a, b);
});

test("table checksum distinguishes null, text, number, and blob values", async () => {
  const a = await tableChecksum(fakeClient([[null, "1", 1, new Uint8Array([1, 2])]]), "items", ["n", "s", "i", "b"]);
  const b = await tableChecksum(fakeClient([["", "1", 1, new Uint8Array([1, 2])]]), "items", ["n", "s", "i", "b"]);
  assert.notEqual(a, b);
});
