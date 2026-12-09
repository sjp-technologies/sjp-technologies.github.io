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
        price_text = cells[4].get_text(" ", strip=True).strip() if len(cells) > 4 else ""
        price_match = re.search(r"(?:৳|Tk\.?\s*)([0-9][0-9,]*(?:\.[0-9]{1,2})?)", price_text, re.I)
        price_amount = float(price_match.group(1).replace(",", "")) if price_match else None
        pack_label = price_text.split(":", 1)[0].strip() if ":" in price_text else ""
        if not all([name, form, strength, maker]):
            continue
        detail = urljoin(url, anchor.get("href", "")) if anchor and anchor.get("href") else url
        # Distinguish combination products from cefuroxime-only products.
        identity = "|".join([family, name.casefold(), form.casefold(), strength.casefold(), maker.casefold()])
        row_id = "cfx-" + sha256(identity.encode()).hexdigest()[:24]
        # User-directed exclusion: this bulk pellet intermediate has no published
        # price and is not a consumer-ready medicine presentation.
        excluded_identity = (
            family == "single"
            and name.casefold() == "cefuroxime axeitl taste"
            and form.casefold() == "pellets"
            and strength.casefold() == "400 gm/kg"
            and maker.casefold() == "novo healthcare and pharma ltd."
        )
        rows.append(row_id)  # count the source row for source-integrity validation
        if excluded_identity:
            continue
        all_records[row_id] = {
            "id": row_id, "name": name, "form": form, "strength": strength,
            "maker": maker, "family": family, "ingredients": ingredients,
            "price_text": price_text, "price_amount": price_amount,
            "pack_label": pack_label, "url": url, "detail": detail
        }
    if len(rows) != expected:
        raise SystemExit(f"{family}: expected {expected} rows, parsed {len(rows)}; no import performed.")
    source_counts[family] = {"expected": expected, "parsed": len(rows)}

sql = []
for r in all_records.values():
    refs = [{"source":"Curex Informatics","url":r["url"],"product_url":r["detail"]}]
    # Publish sourced catalogue entries immediately. DGDA registry matching is
    # tracked independently and must never block catalogue visibility.
    sql.append(
        "INSERT INTO medicine_brands "
        "(id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,"
        "verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,"
        "registry_match_status,registry_match_note_bn,product_details_json,price_amount,currency,price_source,"
        "price_pack_size,last_verified_at,updated_at) VALUES ("
        + ",".join([
            q(r["id"]), q("gen-cefuroxime-clavulanic-acid" if r["family"] == "combo" else GENERIC_ID), q(r["name"]), q(r["name"]), q(r["maker"]),
            q(r["form"]), q(r["strength"]), q("verified"),
            q(json.dumps(refs, ensure_ascii=False)), q(json.dumps(r["ingredients"], ensure_ascii=False)),
            q("human"), q(r["detail"]), q("not_checked"),
            q("Catalogue-listed from Curex source; DGDA product registration match not confirmed."),
            q("{}"), str(r["price_amount"]) if r["price_amount"] is not None else "NULL",
            q("BDT"),
            q("Curex Informatics product listing; price not inferred") if r["price_amount"] is not None else "NULL",
            q(r["pack_label"]) if r["pack_label"] else "NULL",
            "strftime('%Y-%m-%dT%H:%M:%fZ','now')", "strftime('%Y-%m-%dT%H:%M:%fZ','now')"
        ]) + ") ON CONFLICT(id) DO UPDATE SET "
        "brand_name_en=excluded.brand_name_en,manufacturer_name_en=excluded.manufacturer_name_en,"
        "dosage_form=excluded.dosage_form,strength=excluded.strength,"
        "verification_status='verified',registry_match_note_bn=excluded.registry_match_note_bn,"
        "source_refs_json=excluded.source_refs_json,active_ingredients_json=excluded.active_ingredients_json,"
        "source_record_id=excluded.source_record_id,product_details_json=CASE WHEN excluded.product_details_json IS NOT NULL AND excluded.product_details_json NOT IN ('','{}') THEN excluded.product_details_json ELSE medicine_brands.product_details_json END,"
        "price_amount=COALESCE(excluded.price_amount,medicine_brands.price_amount),"
        "currency=COALESCE(excluded.currency,medicine_brands.currency),"
        "price_source=COALESCE(excluded.price_source,medicine_brands.price_source),"
        "price_pack_size=COALESCE(excluded.price_pack_size,medicine_brands.price_pack_size),"
        "last_verified_at=excluded.last_verified_at,updated_at=excluded.updated_at;"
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
    "price_captured_products": sum(1 for x in all_records.values() if x["price_amount"] is not None),
    "price_missing_products": sum(1 for x in all_records.values() if x["price_amount"] is None),
    "missing_price_products": [
        {"generic_family": "Cefuroxime" if x["family"] == "single" else "Cefuroxime + Clavulanic Acid", "brand": x["name"], "strength": x["strength"], "dosage_form": x["form"], "manufacturer": x["maker"], "product_url": x["detail"]}
        for x in all_records.values() if x["price_amount"] is None
    ],
    "status": "published_catalogue",
    "sql_file": "cefuroxime-curex-import.sql"
}, ensure_ascii=False))

# Imported by the MediSondhan production migration workflow.
# Production mirror allowlist now includes cefuroxime-curex-import.sql.

# Trigger production mirror retry after multiline SQL allowlist fix.

# Retry production mirror after correcting the multiline SQL allowlist matcher.
