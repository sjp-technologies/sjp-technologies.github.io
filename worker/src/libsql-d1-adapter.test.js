import test from "node:test";
import assert from "node:assert/strict";
// CI validates migration manifests, database adapters, VisitorStore, and the Netlify API wrapper.
import { createD1Compat } from "./libsql-d1-adapter.js";

function makeClient() {
  const calls = [];
  return {
    calls,
    async execute(statement) {
      calls.push(statement);
      if (statement.sql.startsWith("SELECT")) {
        return { columns: ["id", "label"], rows: [[7, "চট্টগ্রাম"]], rowsRead: 1 };
      }
      return { columns: [], rows: [], rowsAffected: 1, lastInsertRowid: 42n, rowsWritten: 1 };
    },
    async batch(statements, mode) {
      calls.push({ batch: statements, mode });
      return statements.map(() => ({
        columns: ["id"], rows: [[1]], rowsAffected: 1, rowsWritten: 1,
      }));
    },
  };
}

test("prepare().bind().first() returns a row object", async () => {
  const client = makeClient();
  const db = createD1Compat(client);
  const row = await db.prepare("SELECT id, label FROM places WHERE id=?").bind(7).first();
  assert.deepEqual(row, { id: 7, label: "চট্টগ্রাম" });
  assert.deepEqual(client.calls[0].args, [7]);
});

test("first(column) returns scalar and missing rows return null", async () => {
  const client = makeClient();
  const db = createD1Compat(client);
  assert.equal(await db.prepare("SELECT id FROM places").first("id"), 7);
  client.execute = async () => ({ columns: ["id"], rows: [] });
  assert.equal(await db.prepare("SELECT id FROM places WHERE id=?").bind(999).first("id"), null);
});

test("all() returns D1-shaped results and preserves Bengali values", async () => {
  const db = createD1Compat(makeClient());
  const result = await db.prepare("SELECT id, label FROM places").all();
  assert.equal(result.success, true);
  assert.deepEqual(result.results, [{ id: 7, label: "চট্টগ্রাম" }]);
  assert.equal(result.meta.rows_read, 1);
});

test("run() returns D1-shaped write metadata", async () => {
  const db = createD1Compat(makeClient());
  const result = await db.prepare("INSERT INTO places(label) VALUES(?)").bind("ঢাকা").run();
  assert.equal(result.success, true);
  assert.equal(result.meta.changes, 1);
  assert.equal(result.meta.last_row_id, 42n);
  assert.equal(result.meta.rows_written, 1);
});

test("undefined bind values normalize to null", async () => {
  const client = makeClient();
  const db = createD1Compat(client);
  await db.prepare("SELECT ? AS value").bind(undefined).first();
  assert.deepEqual(client.calls[0].args, [null]);
});

test("batch() runs atomically in write mode and returns D1-shaped results", async () => {
  const client = makeClient();
  const db = createD1Compat(client);
  const result = await db.batch([
    db.prepare("INSERT INTO places(label) VALUES(?)").bind("ঢাকা"),
    db.prepare("UPDATE places SET label=? WHERE id=?").bind("চট্টগ্রাম", 7),
  ]);
  assert.equal(client.calls[0].mode, "write");
  assert.equal(client.calls[0].batch.length, 2);
  assert.equal(result.length, 2);
  assert.deepEqual(result[0].results, [{ id: 1 }]);
});

test("batch rejects statements from another adapter/client", async () => {
  const dbA = createD1Compat(makeClient());
  const dbB = createD1Compat(makeClient());
  await assert.rejects(dbA.batch([dbB.prepare("SELECT 1")]), /only statements prepared/);
});

test("prepare rejects empty SQL", () => {
  const db = createD1Compat(makeClient());
  assert.throws(() => db.prepare("  "), /non-empty/);
});
