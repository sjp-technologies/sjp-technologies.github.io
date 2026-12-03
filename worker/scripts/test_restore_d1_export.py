import importlib.util
from pathlib import Path
import tempfile
import unittest

# CI validates this helper against a synthetic D1-style SQL export only.

SCRIPT = Path(__file__).with_name("restore-d1-export-to-sqlite.py")
SPEC = importlib.util.spec_from_file_location("restore_d1_export", SCRIPT)
MODULE = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(MODULE)

class RestoreD1ExportTests(unittest.TestCase):
    def test_restores_schema_rows_and_checks_foreign_keys(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            sql_file = root / "source.sql"
            db_file = root / "restored.db"
            sql_file.write_text("""
              PRAGMA foreign_keys=OFF;
              BEGIN TRANSACTION;
              CREATE TABLE parent(id INTEGER PRIMARY KEY, name TEXT NOT NULL);
              CREATE TABLE child(id INTEGER PRIMARY KEY, parent_id INTEGER NOT NULL REFERENCES parent(id));
              INSERT INTO parent VALUES(1,'চট্টগ্রাম');
              INSERT INTO child VALUES(2,1);
              COMMIT;
            """, encoding="utf-8")
            report = MODULE.restore_export(sql_file, db_file)
            self.assertEqual(report["table_count"], 2)
            self.assertEqual(report["total_rows"], 2)
            self.assertEqual(report["foreign_key_violations"], 0)

    def test_refuses_to_overwrite_existing_database(self):
        with tempfile.TemporaryDirectory() as directory:
            root = Path(directory)
            sql_file = root / "source.sql"
            db_file = root / "restored.db"
            sql_file.write_text("CREATE TABLE x(id INTEGER);", encoding="utf-8")
            db_file.write_bytes(b"do not touch")
            with self.assertRaises(FileExistsError):
                MODULE.restore_export(sql_file, db_file)
            self.assertEqual(db_file.read_bytes(), b"do not touch")

if __name__ == "__main__":
    unittest.main()
