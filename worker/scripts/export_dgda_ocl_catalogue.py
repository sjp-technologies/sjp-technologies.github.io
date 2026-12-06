#!/usr/bin/env python3
"""Export DGHS-curated DGDA registered-drug concepts from the national OCL server.

This is a READ-ONLY source export. It never writes to D1, Turso, or a live API.
Raw concepts remain unverified staging candidates until normalized and reviewed.
"""
from __future__ import annotations
import argparse, json, sys, time
from datetime import datetime, timezone
from pathlib import Path
from urllib.error import HTTPError, URLError
from urllib.parse import urlencode
from urllib.request import Request, urlopen

API = "https://api.tr.ocl.dghs.gov.bd"
COLLECTION_PATH = "/orgs/MoHFW/collections/dgda-registered-drugs-valueset/"
COLLECTION = API + COLLECTION_PATH
DEFAULT_PAGE_SIZE = 100
USER_AGENT = "MediSondhan-DGDA-ReadOnly-Exporter/1.0"


def get_json(url: str, timeout: int = 90):
    req = Request(url, headers={"Accept": "application/json", "User-Agent": USER_AGENT})
    with urlopen(req, timeout=timeout) as response:
        body = response.read()
        try:
            return json.loads(body.decode("utf-8"))
        except json.JSONDecodeError as exc:
            preview = body[:300].decode("utf-8", "replace").replace("\\n", " ")
            raise RuntimeError(f"Non-JSON OCL response (HTTP {response.status}, content-type={response.headers.get('Content-Type')}): {preview}") from exc


def records_and_next(payload):
    if isinstance(payload, list):
        return payload, None
    if not isinstance(payload, dict):
        raise ValueError("Unexpected OCL response: expected object or list")
    rows = payload.get("results")
    if rows is None:
        rows = payload.get("concepts")
    if rows is None:
        raise ValueError("OCL response has no results/concepts array; refusing partial export")
    return rows, payload.get("next")


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--out", default="data/dgda-ocl-raw.jsonl")
    ap.add_argument("--page-size", type=int, default=DEFAULT_PAGE_SIZE)
    ap.add_argument("--max-records", type=int, default=0, help="0 means follow all pages")
    ap.add_argument("--sleep", type=float, default=0.15)
    args = ap.parse_args()
    if not 1 <= args.page_size <= 1000:
        ap.error("--page-size must be between 1 and 1000")
    out = Path(args.out)
    out.parent.mkdir(parents=True, exist_ok=True)
    url = COLLECTION + "concepts/?" + urlencode({"limit": args.page_size, "verbose": "true"})
    count = pages = 0
    seen = set()
    started = datetime.now(timezone.utc).isoformat()
    with out.open("w", encoding="utf-8") as stream:
        while url:
            if url in seen:
                raise RuntimeError("Pagination loop detected; export aborted")
            seen.add(url)
            try:
                payload = get_json(url)
            except (HTTPError, URLError, TimeoutError, json.JSONDecodeError) as exc:
                raise RuntimeError(f"Read failed at page {pages + 1}: {exc}") from exc
            rows, next_url = records_and_next(payload)
            if not isinstance(rows, list):
                raise ValueError("OCL results field is not a list")
            if not rows:
                break
            for item in rows:
                if not isinstance(item, dict):
                    continue
                code = item.get("id") or item.get("concept_url") or item.get("url")
                if not code:
                    raise ValueError("A concept has no stable identifier; refusing lossy export")
                stream.write(json.dumps({
                    "source_system": "DGHS OCL / DGDA registered drugs",
                    "source_collection": COLLECTION,
                    "source_concept_id": code,
                    "retrieved_at": datetime.now(timezone.utc).isoformat(),
                    "review_status": "pending_normalization",
                    "raw_concept": item,
                }, ensure_ascii=False) + "\n")
                count += 1
                if args.max_records and count >= args.max_records:
                    next_url = None
                    break
            pages += 1
            stream.flush()
            print(f"page={pages} exported={count}", file=sys.stderr)
            url = next_url
            if url and args.sleep:
                time.sleep(args.sleep)
    manifest = {
        "source": COLLECTION,
        "source_authority": "DGDA registry, curated/mapped by DGHS",
        "export_started_at": started,
        "export_completed_at": datetime.now(timezone.utc).isoformat(),
        "records_exported": count,
        "pages_read": pages,
        "file": str(out),
        "status": "raw_private_staging_only",
        "publications": 0,
        "database_writes": 0,
        "limitations": [
            "Raw registry concepts are not automatically equivalent to verified public product pages.",
            "Normalize generic ingredient, strength, dosage form, route, manufacturer and product category before deduplication.",
            "Preserve DAR/registry identifiers and raw source payload; flag missing or conflicting values.",
            "Do not infer clinical dosing, indications, pregnancy/lactation advice or safety content from a registry listing."
        ]
    }
    out.with_suffix(out.suffix + ".manifest.json").write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(manifest, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
