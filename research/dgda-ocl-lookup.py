#!/usr/bin/env python3
"""Read-only product-name searches against the official DGHS OCL DGDA registry."""
import json
import time
import urllib.parse
import urllib.request
import urllib.error
from datetime import datetime, timezone

BASE = "https://api.tr.ocl.dghs.gov.bd"
ORG = "MoHFW"
COLLECTION = "dgda-registered-drugs-valueset"
BRANDS = ["Napa", "Pamix", "Fap", "Nipa", "Depol", "Cetam", "Ace", "Fast", "Xcel", "Reset", "Renova"]

def fetch(url):
    req = urllib.request.Request(
        url,
        headers={
            "User-Agent": "MediSondhan-DGDA-Registry-Research/1.0",
            "Accept": "application/json",
        },
    )
    with urllib.request.urlopen(req, timeout=45) as response:
        return json.loads(response.read().decode("utf-8"))

results = {
    "source": f"{BASE}/orgs/{ORG}/collections/{COLLECTION}/concepts/",
    "retrieved_at": datetime.now(timezone.utc).isoformat(),
    "official_source_description": "DGHS national OCL terminology server; DGDA registered drug product concepts",
    "brands": {},
}
for brand in BRANDS:
    url = f"{BASE}/orgs/{ORG}/collections/{COLLECTION}/concepts/?" + urllib.parse.urlencode({
        "q": brand,
        "verbose": "true",
        "page_size": "100",
    })
    item = {"query_url": url, "pages": [], "records": [], "error": None}
    try:
        page_url = url
        for page_num in range(1, 11):
            payload = fetch(page_url)
            item["pages"].append({
                "page": page_num,
                "count": payload.get("count"),
                "next": payload.get("next"),
            })
            rows = payload.get("results", [])
            item["records"].extend(rows)
            next_url = payload.get("next")
            if not next_url:
                break
            page_url = next_url if next_url.startswith("http") else urllib.parse.urljoin(BASE, next_url)
            time.sleep(0.15)
    except (urllib.error.URLError, TimeoutError, json.JSONDecodeError, ValueError) as exc:
        item["error"] = f"{type(exc).__name__}: {exc}"
    results["brands"][brand] = item
    print(f"{brand}: {len(item['records'])} official registry concepts; error={item['error']}")
    time.sleep(0.2)

with open("research/dgda-ocl-results.json", "w", encoding="utf-8") as out:
    json.dump(results, out, ensure_ascii=False, indent=2)
print("Saved research/dgda-ocl-results.json")
