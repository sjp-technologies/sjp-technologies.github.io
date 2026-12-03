import test from "node:test";
import assert from "node:assert/strict";
import { createClient } from "@libsql/client";
import { importSqliteSnapshot } from "../scripts/import-sqlite-snapshot-to-turso.mjs";

test("snapshot importer copies tables, FK data, indexes, views, triggers and autoincrement state", async () => {
  const source = createClient({ url: ":memory:", intMode: "bigint" });
  const target = createClient({ url: ":memory:", intMode: "bigint" });
  try {
    await source.executeMultiple(`
      PRAGMA foreign_keys=ON;
      CREATE TABLE parent (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        name_lower TEXT GENERATED ALWAYS AS (lower(name)) STORED
      );
      CREATE TABLE child (
        id INTEGER PRIMARY KEY,
        parent_id INTEGER NOT NULL REFERENCES parent(id),
        note TEXT NOT NULL
      );
      CREATE TABLE audit (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        child_id INTEGER NOT NULL,
        action TEXT NOT NULL
      );
      CREATE INDEX idx_child_parent ON child(parent_id);
      CREATE VIEW child_view AS SELECT child.id, parent.name, child.note
        FROM child JOIN parent ON parent.id=child.parent_id;
      CREATE TRIGGER child_insert_audit AFTER INSERT ON child
      BEGIN INSERT INTO audit(child_id,action) VALUES(NEW.id,'insert'); END;
      INSERT INTO parent(id,name) VALUES(1,'Alpha'),(2,'Beta'),(9,'Old');
      DELETE FROM parent WHERE id=9;
      INSERT INTO child(id,parent_id,note) VALUES(1,1,'বাংলা ডেটা');
    `);

    const report = await importSqliteSnapshot(source, target, { chunkSize: 2 });
    assert.equal(report.tables, 3);
    assert.equal(report.indexes, 1);
    assert.equal(report.views, 1);
    assert.equal(report.triggers, 1);
    assert.equal(report.totalRows, 4);

    const parent = await target.execute("SELECT id,name,name_lower FROM parent WHERE id=1");
    assert.equal(parent.rows[0][2], "alpha");
    const view = await target.execute("SELECT name,note FROM child_view");
    assert.equal(view.rows[0][0], "Alpha");
    assert.equal(view.rows[0][1], "বাংলা ডেটা");

    await target.execute("INSERT INTO child(id,parent_id,note) VALUES(2,2,'new row')");
    const auditCount = await target.execute("SELECT COUNT(*) FROM audit");
    assert.equal(Number(auditCount.rows[0][0]), 2);

    await target.execute("INSERT INTO parent(name) VALUES('Gamma')");
    const nextId = await target.execute("SELECT id FROM parent WHERE name='Gamma'");
    assert.equal(Number(nextId.rows[0][0]), 10);

    const foreignKeys = await target.execute("PRAGMA foreign_key_check");
    assert.equal(foreignKeys.rows.length, 0);
  } finally {
    source.close();
    target.close();
  }
});

test("snapshot importer refuses a non-empty target without deleting it", async () => {
  const source = createClient({ url: ":memory:" });
  const target = createClient({ url: ":memory:" });
  try {
    await source.execute("CREATE TABLE source_table(id INTEGER PRIMARY KEY)");
    await target.execute("CREATE TABLE keep_me(id INTEGER PRIMARY KEY)");
    await assert.rejects(importSqliteSnapshot(source, target), /not empty/);
    const kept = await target.execute("SELECT name FROM sqlite_master WHERE name='keep_me'");
    assert.equal(kept.rows.length, 1);
  } finally {
    source.close();
    target.close();
  }
});
