#!/usr/bin/env python3
"""Import Curex Bangladesh Cetirizine product catalogue as private review candidates.
Curex lists 140 product presentations. A single catalogue listing is not enough
for product verification; only individually corroborated products may be published.
Keep form/strength/manufacturer distinct and DGDA status not_checked unless matched.
"""
from bs4 import BeautifulSoup
from urllib.request import Request, urlopen
from urllib.parse import urljoin
from hashlib import sha256
import json, re

URL = "https://curex.bd/generics/9631/cetirizine-hydrochloride/brand-names"
req = Request(URL, headers={"User-Agent":"Mozilla/5.0 MediSondhanCatalogueImporter/1.0","Accept":"text/html"})
with urlopen(req, timeout=45) as response:
    page = response.read()
soup = BeautifulSoup(page, "html.parser")
page_text = soup.get_text(" ", strip=True)
if not re.search(r"Available Brands\s*\(\s*140\s*\)", page_text, re.I):
    raise SystemExit("Curex source count is not 64; refusing incomplete import.")
table = None
for candidate in soup.find_all("table"):
    headers = " ".join(x.get_text(" ", strip=True).lower() for x in candidate.find_all("th"))
    if "brand name" in headers and "dosage form" in headers and "company" in headers:
        table = candidate
        break
if table is None:
    raise SystemExit("Could not locate expected Curex Cetirizine brand table.")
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
    if not all([name,form,strength,company]):
        continue
    detail=urljoin(URL,a.get("href","")) if a and a.get("href") else URL
    low=(company+" "+form+" "+name).lower()
    category="veterinary" if "vet" in low or "veterinary" in low else ("unknown" if "raw material" in low or "chemical" in company.lower() else "human")
    key="|".join([name.casefold(),strength.casefold(),form.casefold(),company.casefold()])
    ident="curex-cet-"+sha256(key.encode()).hexdigest()[:24]
    refs=[{"source":"Curex Informatics","url":URL,"product_url":detail,"retrieved_at":"2026-12-01"}]
    def q(v): return "'"+str(v).replace("'","''")+"'"
    records.append((ident,name,company,form,strength,category,json.dumps(refs,ensure_ascii=False),detail))
if len(records)!=140:
    raise SystemExit(f"Expected 140 Curex product rows, parsed {len(records)}; no import performed.")
# These three 10 mg tablets have canonical, individually verified rows with
# full prescribing details. Do not re-import their Curex catalogue copies.
canonical = {
    ("alatrol", "10 mg", "tablet", "square pharmaceuticals plc"),
    ("alatin", "10 mg", "tablet", "concord pharmaceuticals ltd."),
    ("acitrin", "10 mg", "tablet", "aci ltd."),
}
records = [r for r in records if (r[1].casefold(), r[4].casefold(), r[3].casefold(), r[2].casefold()) not in canonical]
if len(records)!=137:
    raise SystemExit(f"Expected 137 non-canonical Curex product rows after excluding 3 canonical tablets, got {len(records)}.")
lines=[]
for ident,name,company,form,strength,category,refs,detail in records:
    lines.append(
      "INSERT INTO medicine_brands (id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,registry_match_status,registry_match_note_bn,last_verified_at,updated_at) VALUES ("
      + ",".join([q(ident),q("gen-cetirizine"),q(name),q(name),q(company),q(form),q(strength),q("pending_review"),q(refs),q(json.dumps(["Cetirizine"])),q(category),q(detail),q("not_checked"),q("DGHS/DGDA ডাটাবেজে এই পণ্যের নির্দিষ্ট মিল এখনো যাচাই করা হয়নি।"),"strftime('%Y-%m-%dT%H:%M:%fZ','now')","strftime('%Y-%m-%dT%H:%M:%fZ','now')"])
      + ") ON CONFLICT(id) DO UPDATE SET "
      + "brand_name_bn=excluded.brand_name_bn,manufacturer_name_en=excluded.manufacturer_name_en,verification_status='pending_review',source_refs_json=excluded.source_refs_json,active_ingredients_json=excluded.active_ingredients_json,product_category=excluded.product_category,source_record_id=excluded.source_record_id,registry_match_status='not_checked',registry_match_note_bn=excluded.registry_match_note_bn,updated_at=excluded.updated_at;"
    )
lines.append("UPDATE medicines SET verification_status='verified',last_verified_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE id='gen-cetirizine';")
with open("cetirizine-curex-import.sql","w",encoding="utf-8") as f:
    f.write("\n".join(lines)+"\n")
print(json.dumps({"source_rows":len(records),"sql_statements":len(records),"canonical_products_excluded":3,"verification_status":"pending_review","reason":"Curex discovery listing alone is not sufficient product verification","sql_file":"cetirizine-curex-import.sql"},ensure_ascii=False))
