#!/usr/bin/env python3
"""Import the current Curex Paracetamol catalogue into production D1.
The source index reports 491 listings. Exact duplicate product identities are
upserted rather than creating duplicate brand rows. DGHS/DGDA status remains
not_checked unless a product-level official match is actually obtained.
"""
from bs4 import BeautifulSoup
from urllib.request import Request, urlopen
from urllib.parse import urljoin
from hashlib import sha256
import json, re, html, sys

URL = "https://curex.bd/generics/10415/paracetamol/brand-names"
req = Request(URL, headers={"User-Agent":"Mozilla/5.0 MediSondhanCatalogueImporter/1.0","Accept":"text/html"})
with urlopen(req, timeout=45) as response:
    page = response.read()
soup = BeautifulSoup(page, "html.parser")
heading = soup.find(string=re.compile(r"Available Brands\s*\(\s*491\s*\)", re.I))
if not heading:
    text = soup.get_text(" ", strip=True)
    if not re.search(r"Available Brands\s*\(\s*491\s*\)", text, re.I):
        raise SystemExit("Curex source count is not 491; refusing an incomplete import.")
table = None
for candidate in soup.find_all("table"):
    headers = " ".join(x.get_text(" ", strip=True).lower() for x in candidate.find_all("th"))
    if "brand name" in headers and "dosage form" in headers and "company" in headers:
        table = candidate
        break
if table is None:
    raise SystemExit("Could not locate the expected Curex brand table.")
records=[]
for tr in table.find_all("tr"):
    cells=tr.find_all(["td","th"], recursive=False)
    if len(cells)<4 or cells[0].name=="th":
        continue
    a=cells[0].find("a")
    name=(a.get_text(" ",strip=True) if a else cells[0].get_text(" ",strip=True)).strip()
    form=cells[1].get_text(" ",strip=True)
    strength=cells[2].get_text(" ",strip=True)
    company=cells[3].get_text(" ",strip=True)
    if not name or not form or not strength or not company:
        continue
    detail=urljoin(URL,a.get("href","")) if a and a.get("href") else URL
    low=(company+" "+form+" "+name).lower()
    category="veterinary" if "vet" in low or "veterinary" in low else ("unknown" if "raw material" in low or "chemical" in company.lower() else "human")
    ingredients = [] if "+" in strength else ["Paracetamol"]
    # Keep the source listing's brand/product identity, strength, form and maker.
    key="|".join([name.casefold(),strength.casefold(),form.casefold(),company.casefold()])
    ident="curex-para-"+sha256(key.encode()).hexdigest()[:24]
    refs=[{"source":"Curex Informatics","url":URL,"product_url":detail,"retrieved_at":"2026-12-01"}]
    def q(v): return "'"+str(v).replace("'","''")+"'"
    records.append((ident,name,company,form,strength,category,json.dumps(refs,ensure_ascii=False),detail))
if len(records)!=491:
    raise SystemExit(f"Expected 491 Curex product rows, parsed {len(records)}; no import performed.")
# Keep the manually reviewed locked roster in canonical rows only. The Curex
# copies below are duplicates of existing verified or explicitly pending records.
canonical_names = {"napa","pamix","ace","fast","xcel","reset","renova","fap","nipa","cetam"}
def is_locked_duplicate(row):
    name = re.sub(r"[^a-z0-9]", "", row[1].casefold())
    strength = re.sub(r"\\s+", "", row[4].casefold())
    form = row[3].casefold()
    return name in canonical_names and "500mg" in strength and "tablet" in form
locked_duplicates = [r for r in records if is_locked_duplicate(r)]
records = [r for r in records if not is_locked_duplicate(r)]
if len(locked_duplicates) != 10:
    raise SystemExit("Expected 10 locked duplicate product rows, found " + str(len(locked_duplicates)) + ": " + json.dumps([(r[1],r[3],r[4],r[2]) for r in locked_duplicates], ensure_ascii=False))
if len(records)!=481:
    raise SystemExit(f"Expected 481 non-canonical Curex rows after excluding 10 locked products, got {len(records)}.")
lines=[]
for ident,name,company,form,strength,category,refs,detail in records:
    lines.append(
      "INSERT INTO medicine_brands (id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,registry_match_status,registry_match_note_bn,last_verified_at,updated_at) VALUES ("
      + ",".join([q(ident),q("gen-paracetamol"),q(name),q(name),q(company),q(form),q(strength),q("pending_review"),q(refs),q(json.dumps(ingredients)),q(category),q(detail),q("not_checked"),q("DGHS/DGDA ডাটাবেজে এই পণ্যের নির্দিষ্ট মিল এখনো যাচাই করা হয়নি।"),"strftime('%Y-%m-%dT%H:%M:%fZ','now')","strftime('%Y-%m-%dT%H:%M:%fZ','now')"])
      + ") ON CONFLICT(id) DO UPDATE SET "
      + "brand_name_bn=excluded.brand_name_bn,manufacturer_name_en=excluded.manufacturer_name_en,verification_status='pending_review',source_refs_json=excluded.source_refs_json,active_ingredients_json=excluded.active_ingredients_json,product_category=excluded.product_category,source_record_id=excluded.source_record_id,registry_match_status='not_checked',registry_match_note_bn=excluded.registry_match_note_bn,updated_at=excluded.updated_at;"
    )
lines += [
 "UPDATE medicines SET verification_status='verified',last_verified_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE id='gen-paracetamol';",
]

with open("paracetamol-curex-import.sql","w",encoding="utf-8") as f: f.write("\n".join(lines)+"\n")
print(json.dumps({"source_rows":len(records),"sql_statements":len(records),"canonical_products_excluded":10,"verification_status":"pending_review","reason":"Curex discovery listing alone is not sufficient product verification","sql_file":"paracetamol-curex-import.sql"},ensure_ascii=False))
