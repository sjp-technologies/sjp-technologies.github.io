import test from "node:test";
import assert from "node:assert/strict";
import { createClient } from "@libsql/client";
import { createD1Compat } from "./libsql-d1-adapter.js";

test("real libSQL in-memory database supports D1 adapter CRUD and atomic batch", async () => {
  const client = createClient({ url: ":memory:" });
  const db = createD1Compat(client);
  try {
    await db.prepare("CREATE TABLE sample (id INTEGER PRIMARY KEY, label TEXT UNIQUE, optional_value TEXT)").run();
    const inserted = await db.prepare("INSERT INTO sample(id,label,optional_value) VALUES(?,?,?)")
      .bind(1, "চট্টগ্রাম", undefined).run();
    assert.equal(inserted.meta.changes, 1);

    const one = await db.prepare("SELECT id,label,optional_value FROM sample WHERE id=?").bind(1).first();
    assert.deepEqual(one, { id: 1, label: "চট্টগ্রাম", optional_value: null });

    const all = await db.prepare("SELECT id,label FROM sample ORDER BY id").all();
    assert.deepEqual(all.results, [{ id: 1, label: "চট্টগ্রাম" }]);

    await assert.rejects(db.batch([
      db.prepare("INSERT INTO sample(id,label) VALUES(?,?)").bind(2, "ঢাকা"),
      db.prepare("INSERT INTO sample(id,label) VALUES(?,?)").bind(3, "চট্টগ্রাম"),
    ]));

    const afterRollback = await db.prepare("SELECT id,label FROM sample ORDER BY id").all();
    assert.deepEqual(afterRollback.results, [{ id: 1, label: "চট্টগ্রাম" }]);
  } finally {
    client.close();
  }
});
