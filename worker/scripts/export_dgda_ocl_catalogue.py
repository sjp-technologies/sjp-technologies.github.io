#!/usr/bin/env python3
"""Read-only bulk export of DGHS-curated DGDA registered-drug concepts from OCL."""
from __future__ import annotations
import argparse, io, json, sys, time, zipfile
from datetime import datetime, timezone
from pathlib import Path
from urllib.error import HTTPError, URLError
from urllib.request import Request, urlopen

API = "https://api.tr.ocl.dghs.gov.bd"
COLLECTION_PATH = "/orgs/MoHFW/collections/dgda-registered-drugs-valueset/"
COLLECTION = API + COLLECTION_PATH
USER_AGENT = "MediSondhan-DGDA-ReadOnly-Exporter/2.0"


def request_bytes(url, method="GET", timeout=180):
    req = Request(url, method=method, headers={
        "Accept": "application/json, application/zip, */*",
        "User-Agent": USER_AGENT,
    })
    try:
        with urlopen(req, timeout=timeout) as response:
            return response.status, response.headers, response.read()
    except HTTPError as exc:
        # Preserve status/body so callers can fall back when the OCL server
        # responds with an upstream 5xx instead of a normal API error.
        return exc.code, exc.headers, exc.read()


def get_json(url):
    status, headers, body = request_bytes(url)
    if status != 200:
        raise RuntimeError(f"OCL metadata request returned HTTP {status}: {url}")
    try:
        return json.loads(body.decode("utf-8"))
    except Exception as exc:
        raise RuntimeError(f"OCL metadata was not JSON (HTTP {status}, {headers.get('Content-Type')}): {body[:250]!r}") from exc


def unpack_concepts(zip_bytes):
    with zipfile.ZipFile(io.BytesIO(zip_bytes)) as archive:
        json_names = [n for n in archive.namelist() if n.lower().endswith(".json")]
        if not json_names:
            raise RuntimeError("OCL ZIP contains no JSON file")
        # A collection export is normally one JSON document. Prefer the largest JSON member.
        member = max(json_names, key=lambda n: archive.getinfo(n).file_size)
        payload = json.loads(archive.read(member).decode("utf-8-sig"))
    if isinstance(payload, list):
        concepts = payload
    elif isinstance(payload, dict):
        concepts = payload.get("concepts")
        if concepts is None:
            concepts = payload.get("results")
        if concepts is None and payload.get("id"):
            concepts = [payload]
    else:
        concepts = None
    if not isinstance(concepts, list):
        raise RuntimeError("Export JSON has no concepts/results array; refusing to write an incomplete dataset")
    return concepts, member


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--out", default="data/dgda-ocl-raw.jsonl")
    ap.add_argument("--max-records", type=int, default=0, help="0 means export all records")
    ap.add_argument("--poll-seconds", type=int, default=30)
    ap.add_argument("--max-wait-minutes", type=int, default=45)
    args = ap.parse_args()
    started = datetime.now(timezone.utc).isoformat()
    out = Path(args.out)
    out.parent.mkdir(parents=True, exist_ok=True)

    metadata = get_json(COLLECTION + "latest/")
    version = metadata.get("id") or metadata.get("version")
    if not version:
        raise RuntimeError(f"Latest collection metadata has no version id: {json.dumps(metadata)[:500]}")
    export_url = COLLECTION + version.rstrip("/") + "/export/"

    # Create the export first; some OCL deployments return HTTP 500 for HEAD
    # when no export job exists yet.
    status, _, post_body = request_bytes(export_url, method="POST")
    archive_bytes = b""
    json_member = "collection-version-response.json"
    if status in (200, 201, 202, 204, 409):
        deadline = time.time() + args.max_wait_minutes * 60
        while True:
            status, _, _ = request_bytes(export_url, method="HEAD")
            if status == 200:
                break
            if status not in (204, 208, 404, 500):
                raise RuntimeError(f"OCL export readiness check failed: HTTP {status}")
            if time.time() >= deadline:
                raise RuntimeError("Timed out waiting for OCL bulk export to finish")
            print(f"OCL export is still processing (HTTP {status}); retrying...", file=sys.stderr)
            time.sleep(max(5, args.poll_seconds))
        status, headers, archive_bytes = request_bytes(export_url, timeout=600)
        if status != 200 or not archive_bytes.startswith(b"PK"):
            archive_bytes = b""
    if not archive_bytes:
        # Fallback: OCL documents this GET as the JSON equivalent of its ZIP export.
        # compress=true asks the API to return a ZIP when supported.
        version_url = COLLECTION + version.rstrip("/") + "/?includeConcepts=true&includeMappings=true&includeRetired=true&limit=0&compress=true"
        status, headers, body = request_bytes(version_url, timeout=600)
        if status != 200:
            preview = body[:300].decode("utf-8", "replace")
            raise RuntimeError(f"OCL bulk export and version fallback failed (export POST HTTP {status}; version GET HTTP {status}: {preview})")
        if body.startswith(b"PK"):
            archive_bytes = body
        else:
            try:
                payload = json.loads(body.decode("utf-8-sig"))
            except Exception as exc:
                raise RuntimeError(f"OCL version fallback returned neither ZIP nor JSON: {body[:300]!r}") from exc
            concepts = payload.get("concepts") or payload.get("results") if isinstance(payload, dict) else payload
            if not isinstance(concepts, list):
                raise RuntimeError("OCL version fallback JSON has no concepts array")
            json_member = "inline-version-response.json"
    if archive_bytes:
        concepts, json_member = unpack_concepts(archive_bytes)
    if not concepts:
        raise RuntimeError("OCL export contains zero concepts; refusing to replace/produce an empty catalogue")

    count = 0
    with out.open("w", encoding="utf-8") as stream:
        for item in concepts:
            if not isinstance(item, dict):
                continue
            code = item.get("id") or item.get("concept_url") or item.get("url")
            if not code:
                raise RuntimeError("A concept has no stable identifier; refusing lossy export")
            stream.write(json.dumps({
                "source_system": "DGHS OCL / DGDA registered drugs",
                "source_collection": COLLECTION,
                "source_version": version,
                "source_concept_id": code,
                "retrieved_at": datetime.now(timezone.utc).isoformat(),
                "review_status": "pending_normalization",
                "raw_concept": item,
            }, ensure_ascii=False) + "\\n")
            count += 1
            if args.max_records and count >= args.max_records:
                break

    manifest = {
        "source": COLLECTION,
        "source_authority": "DGDA registry, curated/mapped by DGHS",
        "collection_version": version,
        "export_started_at": started,
        "export_completed_at": datetime.now(timezone.utc).isoformat(),
        "records_exported": count,
        "source_export_records": len(concepts),
        "zip_bytes": len(archive_bytes),
        "zip_json_member": json_member,
        "file": str(out),
        "status": "raw_private_staging_only",
        "publications": 0,
        "database_writes": 0,
        "limitations": [
            "Raw registry concepts are not verified public product pages.",
            "Normalize ingredient, strength, dosage form, route, manufacturer and product category before deduplication.",
            "Preserve DAR/registry identifiers and raw payload; flag missing or conflicting values.",
            "Do not infer clinical dosing, indications, pregnancy/lactation advice or safety content from registry listings."
        ]
    }
    out.with_suffix(out.suffix + ".manifest.json").write_text(json.dumps(manifest, ensure_ascii=False, indent=2) + "\\n", encoding="utf-8")
    print(json.dumps(manifest, ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
