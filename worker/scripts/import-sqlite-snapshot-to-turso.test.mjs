import test from "node:test";
import assert from "node:assert/strict";
import { mkdtemp, rm } from "node:fs/promises";
import { tmpdir } from "node:os";
import { join } from "node:path";
import { createClient } from "@libsql/client";
import { importSqliteSnapshot } from "./import-sqlite-snapshot-to-turso.mjs";

test("imports schema, generated columns, rows, indexes, views, triggers and FK data", async () => {
  const dir = await mkdtemp(join(tmpdir(), "medisondhan-import-test-"));
  const source = createClient({ url: "file:" + join(dir, "source.db") });
  const target = createClient({ url: "file:" + join(dir, "target.db") });
  try {
    await source.execute("PRAGMA foreign_keys=ON");
    await source.execute("CREATE TABLE parents (id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL, name_upper TEXT GENERATED ALWAYS AS (upper(name)) STORED)");
    await source.execute("CREATE TABLE children (id INTEGER PRIMARY KEY, parent_id INTEGER NOT NULL REFERENCES parents(id), label TEXT NOT NULL)");
    await source.execute({ sql: "INSERT INTO parents(name) VALUES (?)", args: ["Chattogram"] });
    await source.execute({ sql: "INSERT INTO children(id,parent_id,label) VALUES (?,?,?)", args: [7, 1, "hospital"] });
    await source.execute("CREATE INDEX idx_children_parent ON children(parent_id)");
    await source.execute("CREATE VIEW child_summary AS SELECT p.name, c.label FROM parents p JOIN children c ON c.parent_id=p.id");
    await source.execute("CREATE TRIGGER trg_child_insert AFTER INSERT ON children BEGIN UPDATE parents SET name='trigger-fired' WHERE id=NEW.parent_id; END");

    const report = await importSqliteSnapshot(source, target);
    assert.equal(report.tables, 2);
    assert.equal(report.indexes, 1);
    assert.equal(report.views, 1);
    assert.equal(report.triggers, 1);
    assert.equal(report.totalRows, 2);
    assert.equal(report.foreignKeyErrors, 0);
    const generated = await target.execute("SELECT name_upper FROM parents WHERE id=1");
    assert.equal(generated.rows[0][0], "CHATTOGRAM");
    const view = await target.execute("SELECT name,label FROM child_summary");
    assert.equal(view.rows[0].name, "Chattogram");
    assert.equal(view.rows[0].label, "hospital");
    const seq = await target.execute("SELECT seq FROM sqlite_sequence WHERE name='parents'");
    assert.equal(Number(seq.rows[0][0]), 1);
    await target.execute("INSERT INTO children(id,parent_id,label) VALUES (8,1,'clinic')");
    const trigger = await target.execute("SELECT name,name_upper FROM parents WHERE id=1");
    assert.equal(trigger.rows[0].name, "trigger-fired");
    assert.equal(trigger.rows[0].name_upper, "TRIGGER-FIRED");
  } finally {
    source.close();
    target.close();
    await rm(dir, { recursive: true, force: true });
  }
});

test("refuses to overwrite a non-empty target", async () => {
  const dir = await mkdtemp(join(tmpdir(), "medisondhan-import-test-"));
  const source = createClient({ url: "file:" + join(dir, "source.db") });
  const target = createClient({ url: "file:" + join(dir, "target.db") });
  try {
    await source.execute("CREATE TABLE source_table (id INTEGER PRIMARY KEY)");
    await target.execute("CREATE TABLE existing_table (id INTEGER PRIMARY KEY)");
    await assert.rejects(
      importSqliteSnapshot(source, target),
      /Target database is not empty/
    );
  } finally {
    source.close();
    target.close();
    await rm(dir, { recursive: true, force: true });
  }
});
