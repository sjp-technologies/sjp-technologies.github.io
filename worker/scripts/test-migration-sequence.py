#!/usr/bin/env python3
"""Validate the live Production baseline and pending 0082 on isolated SQLite."""
from pathlib import Path
import sqlite3
import sys

ROOT = Path(__file__).resolve().parents[1]
MIGRATIONS = ROOT / "migrations"
EXCLUDED = {"0002_development_seed_records.sql"}
PENDING = {"0082_import_chattogram_diagnostic_candidates.sql"}

files = sorted(p for p in MIGRATIONS.glob("*.sql") if p.name not in EXCLUDED)
if not files:
    raise SystemExit("No production migration files found")
pending_files = [p for p in files if p.name in PENDING]
baseline_files = [p for p in files if p.name not in PENDING]
if len(pending_files) != len(PENDING):
    raise SystemExit("The expected pending migration 0082 is missing")

conn = sqlite3.connect(":memory:")
conn.row_factory = sqlite3.Row
conn.execute("PRAGMA foreign_keys=ON")
applied = []

def execute(path):
    sql = path.read_text(encoding="utf-8")
    try:
        conn.executescript(sql)
    except Exception as exc:
        raise RuntimeError(f"Migration failed: {path.name}: {exc}") from exc
    applied.append(path.name)

def validate_integrity(label):
    integrity = conn.execute("PRAGMA integrity_check").fetchone()[0]
    fk_errors = conn.execute("PRAGMA foreign_key_check").fetchall()
    if integrity != "ok":
        raise RuntimeError(f"{label}: SQLite integrity_check failed: {integrity}")
    if fk_errors:
        raise RuntimeError(f"{label}: foreign-key violations: {len(fk_errors)}; first={dict(fk_errors[0])}")

try:
    for path in baseline_files:
        execute(path)
    validate_integrity("baseline")
    print(f"PASS: {len(baseline_files)} migrations executed for the live Production baseline (through 0081)")

    # Migration 0082 was added after the last successful Production deployment.
    # Validate it only after the live baseline has been built.
    for path in pending_files:
        execute(path)
    validate_integrity("after pending migration")

    candidate_ids = [
        "dghs-facility-30445", "dghs-facility-30446", "dghs-facility-35599",
        "dghs-facility-30621", "dghs-facility-35601", "dghs-facility-26641",
        "dghs-facility-39010", "dghs-facility-33494", "dghs-facility-25519",
        "dghs-facility-34548", "dghs-facility-38945", "dghs-facility-38948",
        "dghs-facility-26729", "dghs-facility-21026", "dghs-facility-21030",
        "dghs-facility-21054", "dghs-facility-40010",
    ]
    marks = ",".join("?" for _ in candidate_ids)
    facility_count = conn.execute(
        f"SELECT COUNT(*) FROM facilities WHERE id IN ({marks})", candidate_ids
    ).fetchone()[0]
    pending_count = conn.execute(
        f"SELECT COUNT(*) FROM facilities WHERE id IN ({marks}) AND verification_status='pending_review'",
        candidate_ids,
    ).fetchone()[0]
    indexed_count = conn.execute(
        f"SELECT COUNT(*) FROM search_index WHERE entity_type='facility' AND entity_id IN ({marks})",
        candidate_ids,
    ).fetchone()[0]
    if facility_count != 17 or pending_count != 17 or indexed_count != 17:
        raise RuntimeError(
            f"0082 expected 17 pending-only indexed candidates; got facilities={facility_count}, "
            f"pending={pending_count}, indexed={indexed_count}"
        )

    tables = conn.execute(
        "SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'sqlite_%' ORDER BY name"
    ).fetchall()
    indexes = conn.execute(
        "SELECT name FROM sqlite_master WHERE type='index' AND name NOT LIKE 'sqlite_%' ORDER BY name"
    ).fetchall()
    print("PASS: pending migration 0082 adds exactly 17 pending_review facility candidates and 17 search-index rows")
    print(f"PASS: {len(tables)} tables; {len(indexes)} explicit indexes")
    print("PASS: PRAGMA integrity_check = ok")
    print("PASS: PRAGMA foreign_key_check = no violations")
    print("Validated migration sequence:")
    for name in applied:
        print(f"  {name}")
except Exception as exc:
    print(f"FAIL: {exc}", file=sys.stderr)
    print(f"Completed before failure: {len(applied)}", file=sys.stderr)
    raise
finally:
    conn.close()
