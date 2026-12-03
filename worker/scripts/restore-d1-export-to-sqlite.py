#!/usr/bin/env python3
"""Restore a private Cloudflare D1 SQL export into a NEW local SQLite file."""
from pathlib import Path
import argparse
import json
import sqlite3

def restore_export(sql_path: Path, output_path: Path):
    sql_path = Path(sql_path)
    output_path = Path(output_path)
    if not sql_path.is_file():
        raise FileNotFoundError(f"SQL export not found: {sql_path}")
    if output_path.exists():
        raise FileExistsError(f"Refusing to overwrite existing SQLite file: {output_path}")
    output_path.parent.mkdir(parents=True, exist_ok=True)
    created = False
    connection = None
    try:
        sql = sql_path.read_text(encoding="utf-8-sig")
        connection = sqlite3.connect(str(output_path))
        created = True
        connection.execute("PRAGMA foreign_keys=OFF")
        connection.executescript(sql)
        connection.commit()
        connection.execute("PRAGMA foreign_keys=ON")

        integrity = connection.execute("PRAGMA integrity_check").fetchone()[0]
        foreign_key_errors = connection.execute("PRAGMA foreign_key_check").fetchall()
        if integrity != "ok":
            raise RuntimeError(f"SQLite integrity_check failed: {integrity}")
        if foreign_key_errors:
            raise RuntimeError(f"Foreign-key check failed with {len(foreign_key_errors)} violation(s)")

        tables = connection.execute(
            "SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%' ORDER BY name"
        ).fetchall()
        counts = {}
        for (name,) in tables:
            safe = '"' + name.replace('"', '""') + '"'
            counts[name] = connection.execute(f"SELECT COUNT(*) FROM {safe}").fetchone()[0]
        return {
            "sqlite_path": str(output_path),
            "table_count": len(tables),
            "row_counts": counts,
            "total_rows": sum(counts.values()),
            "integrity_check": integrity,
            "foreign_key_violations": 0,
        }
    except Exception:
        if connection is not None:
            connection.close()
            connection = None
        if created and output_path.exists():
            output_path.unlink()
        raise
    finally:
        if connection is not None:
            connection.close()

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--input", required=True, help="Private D1 SQL export file")
    parser.add_argument("--output", required=True, help="New local SQLite output file; must not exist")
    args = parser.parse_args()
    report = restore_export(Path(args.input), Path(args.output))
    print("PASS: D1 SQL export restored to a new local SQLite file")
    print(json.dumps(report, ensure_ascii=False, indent=2))

if __name__ == "__main__":
    main()
