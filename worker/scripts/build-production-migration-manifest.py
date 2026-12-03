#!/usr/bin/env python3
"""Build a deterministic, checksum-pinned manifest of production candidate SQL migrations."""
from collections import Counter
from pathlib import Path
import argparse
import hashlib
import json
import re

ROOT = Path(__file__).resolve().parents[1]
MIGRATIONS = ROOT / "migrations"
EXCLUDED = {"0002_development_seed_records.sql"}
PATTERN = re.compile(r"^(\d{4})_(.+)\.sql$")

def build_manifest():
    files = sorted(p for p in MIGRATIONS.glob("*.sql") if p.name not in EXCLUDED)
    if not files:
        raise SystemExit("No production migration files found")
    entries = []
    for path in files:
        match = PATTERN.match(path.name)
        if not match:
            raise SystemExit(f"Unexpected migration filename: {path.name}")
        raw = path.read_bytes()
        entries.append({
            "sequence_prefix": match.group(1),
            "filename": path.name,
            "bytes": len(raw),
            "sha256": hashlib.sha256(raw).hexdigest(),
        })
    counts = Counter(item["sequence_prefix"] for item in entries)
    duplicates = sorted(prefix for prefix, count in counts.items() if count > 1)
    numeric = sorted(int(prefix) for prefix in counts)
    missing = [f"{n:04d}" for n in range(min(numeric), max(numeric) + 1) if n not in numeric]
    return {
        "format": "medisondhan-production-migration-manifest-v1",
        "source_directory": "worker/migrations",
        "excluded_files": sorted(EXCLUDED),
        "migration_count": len(entries),
        "duplicate_sequence_prefixes": duplicates,
        "missing_sequence_prefixes": missing,
        "migrations": entries,
    }

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--output", help="Write JSON to this path instead of stdout")
    args = parser.parse_args()
    manifest = build_manifest()
    payload = json.dumps(manifest, ensure_ascii=False, indent=2) + "\n"
    if args.output:
        Path(args.output).write_text(payload, encoding="utf-8")
    else:
        print(payload, end="")
    print(
        f"PASS: manifest includes {manifest['migration_count']} production files; "
        f"duplicate prefixes={manifest['duplicate_sequence_prefixes']}; "
        f"missing prefixes={manifest['missing_sequence_prefixes']}"
    )

if __name__ == "__main__":
    main()
