#!/usr/bin/env python3
"""Detect duplicate doctor records by BMDC registration, then normalized names.

Supports the current MediSondhan keys (bmdc_registration, chambers[].name/phone)
and the proposed aliases (bmdc_number, chambers[].chamber_name/serial_number).
Name matching is exact after normalization; it is a duplicate warning gate, not
proof that two people are identical. Same-name collisions must be reviewed.
"""
from __future__ import annotations

import argparse
import json
import re
import sys
import unicodedata
from pathlib import Path
from typing import Any, Iterable

# Longest/multiword titles first. Only strip titles at the beginning.
TITLE_RE = re.compile(
    r"^(?:"
    r"associate\s+professor|assistant\s+professor|"
    r"সহযোগী\s+অধ্যাপক|সহকারী\s+অধ্যাপক|"
    r"professor|prof|doctor|dr|"
    r"অধ্যাপক|প্রফেসর|ডাক্তার|ডাঃ|ডা"
    r")(?=$|[\s.,:;()\-])[\s.,:;()\-]*",
    re.IGNORECASE,
)

def normalize_name(value: Any) -> str:
    if not isinstance(value, str) or not value.strip():
        return ""
    name = unicodedata.normalize("NFKC", value).casefold().strip()
    previous = None
    while name != previous:
        previous = name
        name = TITLE_RE.sub("", name, count=1).strip()
    # Ignore punctuation, symbols and all whitespace while preserving
    # Bengali/Latin letters, combining marks and digits.
    return "".join(
        ch for ch in name
        if not ch.isspace()
        and unicodedata.category(ch)[0] not in {"P", "S"}
    )

def normalize_bmdc(value: Any) -> str:
    if not isinstance(value, str):
        return ""
    return re.sub(r"[\s\-./]", "", value).upper()

def doctor_label(doc: dict[str, Any], source: str, index: int) -> str:
    return str(doc.get("name_bn") or doc.get("name_en") or doc.get("doctor_id") or f"{source}[{index}]")

def read_doctors(paths: Iterable[str]) -> list[tuple[dict[str, Any], str, int]]:
    rows: list[tuple[dict[str, Any], str, int]] = []
    for filename in paths:
        path = Path(filename)
        try:
            data = json.loads(path.read_text(encoding="utf-8"))
        except (OSError, json.JSONDecodeError) as exc:
            print(f"ERROR: cannot read {path}: {exc}", file=sys.stderr)
            raise SystemExit(2)
        if not isinstance(data, list):
            print(f"ERROR: {path} must contain a JSON array", file=sys.stderr)
            raise SystemExit(2)
        for index, doc in enumerate(data):
            if not isinstance(doc, dict):
                print(f"ERROR: {path}[{index}] must be an object", file=sys.stderr)
                raise SystemExit(2)
            rows.append((doc, str(path), index))
    return rows

def run_self_tests() -> None:
    assert normalize_name("অধ্যাপক ডা. এস. এম. সাদলি") == normalize_name("ডা. এস এম সাদলি")
    assert normalize_name("Prof. Dr. S. M. Rezaul Irfan") == normalize_name("Dr SM Rezaul Irfan")
    assert normalize_bmdc("a-45890") == normalize_bmdc("A 45890")
    
def main() -> int:
    run_self_tests()
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--self-test", action="store_true", help="Run normalization regression tests and exit.")
    parser.add_argument("--baseline", nargs="*", default=[], help="Existing doctor JSON files; baseline collisions are not re-reported.")
    parser.add_argument("--incoming", nargs="+", help="New/changed doctor JSON files to check.")
    args = parser.parse_args()
    if args.self_test:
        print("PASS: doctor duplicate normalization self-tests.")
        return 0
    if not args.incoming:
        parser.error("--incoming is required unless --self-test is used.")

    baseline = read_doctors(args.baseline)
    incoming = read_doctors(args.incoming)

    seen_bmdc: dict[str, str] = {}
    seen_en: dict[str, str] = {}
    seen_bn: dict[str, str] = {}

    # Load baseline as comparison data; do not fail on historical duplicates.
    for doc, source, index in baseline:
        label = doctor_label(doc, source, index)
        bmdc = normalize_bmdc(doc.get("bmdc_registration") or doc.get("bmdc_number"))
        en = normalize_name(doc.get("name_en"))
        bn = normalize_name(doc.get("name_bn"))
        if bmdc:
            seen_bmdc.setdefault(bmdc, label)
        if en:
            seen_en.setdefault(en, label)
        if bn:
            seen_bn.setdefault(bn, label)

    errors = 0
    for doc, source, index in incoming:
        label = doctor_label(doc, source, index)
        bmdc = normalize_bmdc(doc.get("bmdc_registration") or doc.get("bmdc_number"))
        en = normalize_name(doc.get("name_en"))
        bn = normalize_name(doc.get("name_bn"))

        matches: list[str] = []
        if bmdc and bmdc in seen_bmdc:
            matches.append(f"BMDC {bmdc} matches {seen_bmdc[bmdc]}")
        if en and en in seen_en:
            matches.append(f"normalized English name matches {seen_en[en]}")
        if bn and bn in seen_bn:
            matches.append(f"normalized Bengali name matches {seen_bn[bn]}")

        if matches:
            print(f"DUPLICATE CANDIDATE: {label} ({source}[{index}])")
            for match in matches:
                print(f"  - {match}")
            errors += 1
        # Track every incoming record, including rejected candidates, so a
        # duplicate later in the same batch cannot slip through.
        if bmdc:
            seen_bmdc.setdefault(bmdc, label)
        if en:
            seen_en.setdefault(en, label)
        if bn:
            seen_bn.setdefault(bn, label)

    print(f"\nIncoming records: {len(incoming)}")
    print(f"Duplicate candidates: {errors}")
    if errors:
        print("FAIL: review these candidates before publication. Name matches can be same-name people; confirm identity before merging records.")
        return 1
    print("PASS: no BMDC or exact normalized-name duplicates found.")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
