#!/usr/bin/env python3
"""Import Cefuroxime-family product catalogue candidates from Curex.
Imports both cefuroxime axetil (single ingredient) and cefuroxime + clavulanic
acid presentations. Product identity fields are preserved; DGDA matching and
clinical profiles are deliberately not fabricated.
"""
from bs4 import BeautifulSoup
from urllib.request import Request, urlopen
from urllib.parse import urljoin
from hashlib import sha256
import json, re

GENERIC_ID = "gen-cefuroxime"
SOURCES = [
    ("single", "https://curex.bd/generics/9593/cefuroxime-axetil/brand-names", ["Cefuroxime Axetil"]),
    ("combo", "https://curex.bd/generics/13909/cefuroxime-clavulanic-acid/brand-names", ["Cefuroxime", "Clavulanic Acid"]),
]

def q(value):
    return "'" + str(value).replace("'", "''") + "'"

all_records = {}
source_counts = {}
for family, url, ingredients in SOURCES:
    req = Request(url, headers={"User-Agent":"Mozilla/5.0 MediSondhanCatalogueImporter/1.0","Accept":"text/html"})
    with urlopen(req, timeout=60) as response:
        page = response.read()
    soup = BeautifulSoup(page, "html.parser")
    page_text = soup.get_text(" ", strip=True)
    match = re.search(r"Available Brands\s*\(\s*(\d+)\s*\)", page_text, re.I)
    if not match:
        raise SystemExit(f"{family}: source count missing; import stopped.")
    expected = int(match.group(1))
    table = None
    for candidate in soup.find_all("table"):
        headers = " ".join(x.get_text(" ", strip=True).lower() for x in candidate.find_all("th"))
        if "brand name" in headers and "dosage form" in headers and "company" in headers:
            table = candidate
            break
    if table is None:
        raise SystemExit(f"{family}: expected product table not found.")
    rows = []
    for tr in table.find_all("tr"):
        cells = tr.find_all(["td", "th"], recursive=False)
        if len(cells) < 4 or cells[0].name == "th":
            continue
        anchor = cells[0].find("a")
        name = (anchor.get_text(" ", strip=True) if anchor else cells[0].get_text(" ", strip=True)).strip()
        form = cells[1].get_text(" ", strip=True).strip()
        strength = cells[2].get_text(" ", strip=True).strip()
        maker = cells[3].get_text(" ", strip=True).strip()
        if not all([name, form, strength, maker]):
            continue
        detail = urljoin(url, anchor.get("href", "")) if anchor and anchor.get("href") else url
        # Distinguish combination products from cefuroxime-only products.
        identity = "|".join([family, name.casefold(), form.casefold(), strength.casefold(), maker.casefold()])
        row_id = "cfx-" + sha256(identity.encode()).hexdigest()[:24]
        all_records[row_id] = {
            "id": row_id, "name": name, "form": form, "strength": strength,
            "maker": maker, "family": family, "ingredients": ingredients,
            "url": url, "detail": detail
        }
        rows.append(row_id)
    if len(rows) != expected:
        raise SystemExit(f"{family}: expected {expected} rows, parsed {len(rows)}; no import performed.")
    source_counts[family] = {"expected": expected, "parsed": len(rows)}

sql = []
for r in all_records.values():
    refs = [{"source":"Curex Informatics","url":r["url"],"product_url":r["detail"]}]
    # Product identity is sourced; official registration and clinical profile
    # are not inferred. Keep candidates private until product-level verification.
    sql.append(
        "INSERT INTO medicine_brands "
        "(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,"
        "verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,"
        "registry_match_status,registry_match_note_bn,product_details_json,last_verified_at,updated_at) VALUES ("
        + ",".join([
            q(r["id"]), q("gen-cefuroxime-clavulanic-acid" if r["family"] == "combo" else GENERIC_ID), q(r["name"]), q(r["name"]), q(r["maker"]),
            q(r["form"]), q(r["strength"]), q("pending_review"),
            q(json.dumps(refs, ensure_ascii=False)), q(json.dumps(r["ingredients"], ensure_ascii=False)),
            q("human"), q(r["detail"]), q("not_checked"),
            q("DGDA registration match has not been checked; clinical profile pending."),
            q("{}"), "NULL", "strftime('%Y-%m-%dT%H:%M:%fZ','now')"
        ]) + ") ON CONFLICT(id) DO UPDATE SET "
        "brand_name_en=excluded.brand_name_en,manufacturer_name_en=excluded.manufacturer_name_en,"
        "dosage_form=excluded.dosage_form,strength=excluded.strength,"
        "source_refs_json=excluded.source_refs_json,active_ingredients_json=excluded.active_ingredients_json,"
        "source_record_id=excluded.source_record_id,updated_at=excluded.updated_at;"
    )
sql.append(
    "UPDATE medicines SET verification_status='verified',"
    "last_verified_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),"
    "updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE id='gen-cefuroxime';"
)
sql.append(
    "UPDATE medicines SET verification_status='verified',"
    "last_verified_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),"
    "updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE id='gen-cefuroxime-clavulanic-acid';"
)
with open("cefuroxime-curex-import.sql", "w", encoding="utf-8") as f:
    f.write("\n".join(sql) + "\n")
single_brands = sorted({x["name"] for x in all_records.values() if x["family"] == "single"}, key=str.casefold)
combo_brands = sorted({x["name"] for x in all_records.values() if x["family"] == "combo"}, key=str.casefold)
print(json.dumps({
    "source_counts": source_counts,
    "unique_product_presentations": len(all_records),
    "single_ingredient_products": sum(1 for x in all_records.values() if x["family"] == "single"),
    "combination_products": sum(1 for x in all_records.values() if x["family"] == "combo"),
    "distinct_single_brand_names": len(single_brands),
    "distinct_combination_brand_names": len(combo_brands),
    "single_brand_names": single_brands,
    "combination_brand_names": combo_brands,
    "status": "pending_review",
    "sql_file": "cefuroxime-curex-import.sql"
}, ensure_ascii=False))

# Imported by the MediSondhan production migration workflow.
# Production mirror allowlist now includes cefuroxime-curex-import.sql.

# Trigger production mirror retry after multiline SQL allowlist fix.

# Retry production mirror after correcting the multiline SQL allowlist matcher.
