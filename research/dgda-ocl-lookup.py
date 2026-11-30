#!/usr/bin/env python3
"""Read-only route diagnosis for the official DGHS OCL DGDA registry."""
import json, urllib.request, urllib.error, urllib.parse
from datetime import datetime, timezone

API = "https://api.tr.ocl.dghs.gov.bd"
WEB = "https://tr.ocl.dghs.gov.bd"
ORG = "MoHFW"
COLLECTION = "dgda-registered-drugs-valueset"
SYSTEM = "https://fhir.dghs.gov.bd/core/CodeSystem/dgda-drug-registry"
BRANDS = ["Napa", "Pamix", "Fap", "Nipa", "Depol", "Cetam", "Ace", "Fast", "Xcel", "Reset", "Renova"]

def get(url):
    req = urllib.request.Request(url, headers={
        "User-Agent": "MediSondhan-DGDA-Registry-Research/1.1",
        "Accept": "application/json, application/fhir+json, */*",
    })
    try:
        with urllib.request.urlopen(req, timeout=35) as r:
            raw = r.read()
            try: body = json.loads(raw.decode("utf-8"))
            except Exception: body = raw[:1200].decode("utf-8", "replace")
            return {"status": r.status, "content_type": r.headers.get("Content-Type"), "body": body}
    except urllib.error.HTTPError as e:
        return {"status": e.code, "reason": str(e.reason), "body": e.read(1200).decode("utf-8", "replace")}
    except Exception as e:
        return {"status": "ERROR", "error": type(e).__name__ + ": " + str(e)}

results = {"retrieved_at": datetime.now(timezone.utc).isoformat(), "official_source": "DGHS national OCL terminology server for DGDA registry", "probes": {}, "brands": {}}
# Retrieve the machine-readable API specification from the documented Swagger UI.
for label, url in {
    "swagger_openapi": API + "/swagger/?format=openapi",
    "swagger_json": API + "/swagger.json",
    "web_collection_root": WEB + f"/orgs/{ORG}/collections/{COLLECTION}/",
    "api_collection_root": API + f"/orgs/{ORG}/collections/{COLLECTION}/",
    "web_collection_concepts": WEB + f"/orgs/{ORG}/collections/{COLLECTION}/concepts/?q=Napa&verbose=true&page_size=30",
    "api_collection_concepts": API + f"/orgs/{ORG}/collections/{COLLECTION}/concepts/?q=Napa&verbose=true&page_size=30",
    "fhir_metadata": WEB + "/api/fhir/metadata",
    "fhir_lookup_empty": WEB + "/api/fhir/CodeSystem/$lookup?" + urllib.parse.urlencode({"system": SYSTEM}),
}.items():
    results["probes"][label] = {"url": url, **get(url)}

spec = results["probes"]["swagger_openapi"].get("body")
if isinstance(spec, dict):
    paths = spec.get("paths", {})
    results["swagger_paths"] = [p for p in paths if any(k in p.lower() for k in ("concept", "collection", "fhir", "lookup"))]
    results["swagger_path_count"] = len(paths)
else:
    results["swagger_paths"] = []

# Query the concepts route on the API host and the public OCL host for every candidate.
for brand in BRANDS:
    q = urllib.parse.urlencode({"q": brand, "verbose": "true", "page_size": "100"})
    urls = {
        "api": API + f"/orgs/{ORG}/collections/{COLLECTION}/concepts/?" + q,
        "web": WEB + f"/orgs/{ORG}/collections/{COLLECTION}/concepts/?" + q,
    }
    results["brands"][brand] = {host: {"url": url, **get(url)} for host, url in urls.items()}

with open("research/dgda-ocl-results.json", "w", encoding="utf-8") as f:
    json.dump(results, f, ensure_ascii=False, indent=2)
print("Swagger paths matching concept/collection/FHIR/lookup:", results["swagger_paths"][:50])
for name, outcomes in results["brands"].items():
    print(name + ": " + ", ".join(host + "=" + str(outcome["status"]) for host, outcome in outcomes.items()))
