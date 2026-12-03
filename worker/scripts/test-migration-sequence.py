#!/usr/bin/env python3
"""Execute the production migration candidate set against isolated SQLite memory DB."""
from pathlib import Path
import sqlite3
import sys

ROOT = Path(__file__).resolve().parents[1]
MIGRATIONS = ROOT / "migrations"
EXCLUDED = {"0002_development_seed_records.sql"}

files = sorted(
    p for p in MIGRATIONS.glob("*.sql")
    if p.name not in EXCLUDED
)
if not files:
    raise SystemExit("No production migration files found")

conn = sqlite3.connect(":memory:")
conn.row_factory = sqlite3.Row
conn.execute("PRAGMA foreign_keys=ON")

applied = []
try:
    for path in files:
        sql = path.read_text(encoding="utf-8")
        try:
            conn.executescript(sql)
        except Exception as exc:
            raise RuntimeError(f"Migration failed: {path.name}: {exc}") from exc
        applied.append(path.name)

    integrity = conn.execute("PRAGMA integrity_check").fetchone()[0]
    fk_errors = conn.execute("PRAGMA foreign_key_check").fetchall()
    tables = conn.execute(
        "SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%' ORDER BY name"
    ).fetchall()
    indexes = conn.execute(
        "SELECT name FROM sqlite_master WHERE type='index' AND name NOT LIKE 'sqlite_%' ORDER BY name"
    ).fetchall()

    if integrity != "ok":
        raise RuntimeError(f"SQLite integrity_check failed: {integrity}")
    if fk_errors:
        raise RuntimeError(f"Foreign key violations: {len(fk_errors)}; first={dict(fk_errors[0])}")

    print(f"PASS: {len(applied)} production-candidate migrations executed in lexicographic order")
    print(f"PASS: {len(tables)} tables; {len(indexes)} explicit indexes")
    print("PASS: PRAGMA integrity_check = ok")
    print("PASS: PRAGMA foreign_key_check = no violations")
    print("Applied migration manifest:")
    for name in applied:
        print(f"  {name}")
except Exception as exc:
    print(f"FAIL: {exc}", file=sys.stderr)
    print(f"Completed before failure: {len(applied)}", file=sys.stderr)
    raise
finally:
    conn.close()
