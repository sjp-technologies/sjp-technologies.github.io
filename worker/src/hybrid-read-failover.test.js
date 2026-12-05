import test from "node:test";
import assert from "node:assert/strict";
import { createHybridReadFailover } from "./hybrid-read-failover.js";

function makeD1({ failReads = false, failWrites = false } = {}) {
  const calls = [];
  const db = {
    calls,
    prepare(sql) {
      return {
        sql,
        bind(...args) { return { sql, args, first: this.first, all: this.all, run: this.run }; },
        async first(...args) {
          calls.push({ method: "first", sql, args });
          if (failReads) throw new Error("D1_ERROR: 7500 daily row read limit exceeded");
          return { value: "D1" };
        },
        async all(...args) {
          calls.push({ method: "all", sql, args });
          if (failReads) throw new Error("D1_ERROR: 7500 daily row read limit exceeded");
          return { success: true, results: [{ value: "D1" }], meta: {} };
        },
        async run(...args) {
          calls.push({ method: "run", sql, args });
          if (failWrites) throw new Error("D1_ERROR: 7500 daily row read limit exceeded");
          return { success: true, meta: { changes: 1 } };
        },
      };
    },
    async batch(statements) {
      calls.push({ method: "batch", count: statements.length });
      if (failWrites) throw new Error("D1_ERROR: 7500 daily row read limit exceeded");
      return [];
    },
  };
  return db;
}

function makeTurso() {
  const calls = [];
  return {
    calls,
    async execute(statement) {
      calls.push(statement);
      return { columns: ["value"], rows: [["Turso"]], rowsRead: 1 };
    },
    async batch(statements) {
      calls.push({ batch: statements });
      return [];
    },
  };
}

test("uses D1 while healthy", async () => {
  const d1 = makeD1();
  const turso = makeTurso();
  const db = createHybridReadFailover(d1, turso);
  assert.deepEqual(await db.prepare("SELECT value").first(), { value: "D1" });
  assert.equal(turso.calls.length, 0);
  assert.equal(db.state.mode, "primary");
});

test("switches reads to Turso after recognized D1 quota exhaustion", async () => {
  const d1 = makeD1({ failReads: true });
  const turso = makeTurso();
  const db = createHybridReadFailover(d1, turso);
  const result = await db.prepare("SELECT value").first();
  assert.deepEqual(result, { value: "Turso" });
  assert.equal(db.state.mode, "secondary-read-only");
  assert.equal(turso.calls.length, 1);
});

test("does not switch for non-quota SQL errors", async () => {
  const d1 = makeD1();
  d1.prepare = (sql) => ({ sql, async first() { throw new Error("no such table: missing"); } });
  const db = createHybridReadFailover(d1, makeTurso());
  await assert.rejects(db.prepare("SELECT value").first(), /no such table/);
  assert.equal(db.state.mode, "primary");
});

test("fails closed for writes after read failover", async () => {
  const d1 = makeD1({ failReads: true });
  const db = createHybridReadFailover(d1, makeTurso());
  await db.prepare("SELECT value").first();
  await assert.rejects(db.prepare("INSERT INTO sample(value) VALUES(?)").bind("x").run(), /durable bidirectional synchronization/);
  await assert.rejects(db.batch([d1.prepare("INSERT INTO sample(value) VALUES(?)")]), /durable bidirectional synchronization/);
});

test("keeps writes on D1 while D1 is primary", async () => {
  const d1 = makeD1();
  const db = createHybridReadFailover(d1, makeTurso());
  const result = await db.prepare("INSERT INTO sample(value) VALUES(?)").bind("x").run();
  assert.equal(result.meta.changes, 1);
  assert.equal(d1.calls.at(-1).method, "run");
});
