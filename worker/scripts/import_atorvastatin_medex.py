#!/usr/bin/env python3
"""Import the MedEx Bangladesh Atorvastatin Calcium catalogue into MediSondhan.
Reads one already-approved public catalogue page, creates stable product IDs,
keeps each strength/manufacturer as a separate presentation, and writes an
idempotent SQL import for the existing D1/Turso production schema.
"""
from bs4 import BeautifulSoup
from urllib.request import Request, urlopen
from hashlib import sha256
from urllib.parse import urljoin
import json, re, html

URL = "https://medex.com.bd/generics/92/atorvastatin-calcium/brand-names"
GENERIC_ID = "gen-atorvastatin"
RETRIEVED = "2026-12-14"
EXPECTED_ROWS = 143
req = Request(URL, headers={"User-Agent":"Mozilla/5.0 MediSondhanCatalogueImporter/1.0","Accept":"text/html"})
with urlopen(req, timeout=60) as response:
    raw = response.read()
soup = BeautifulSoup(raw, "html.parser")

table = None
for candidate in soup.find_all("table"):
    headers = " ".join(x.get_text(" ", strip=True).lower() for x in candidate.find_all("th"))
    if "brand name" in headers and "dosage form" in headers and "company" in headers and "pack size" in headers:
        table = candidate
        break
if table is None:
    raise SystemExit("MedEx Atorvastatin brand table not found; no SQL generated.")

def q(value):
    return "'" + str(value).replace("'", "''") + "'"

def money(value):
    if not value:
        return None
    m = re.search(r"(\d+(?:,\d{3})*(?:\.\d{1,2})?)", value.replace(",", ""))
    return float(m.group(1)) if m else None

# Shared generic-level clinical content. This is identical for every strength
# and brand; only the product identity and price fields vary.
clinical = {
 "route_of_administration": {"value":"Oral administration. Take once daily, at any time of day, with or without food. Swallow the tablet with water. Use only the prescribed strength and regimen.", "source_refs":["https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=5a7594ca-30be-4350-827f-ef745a2a7e18","https://medex.com.bd/generics/92/atorvastatin-calcium/en"]},
 "indications": {"value":"Adjunct to diet for reduction of elevated total cholesterol, LDL-C, apolipoprotein B and triglycerides in adults with primary hyperlipidaemia and mixed dyslipidaemia; treatment of heterozygous familial hypercholesterolaemia in adults and children aged 10 years and older; reduction of LDL-C in homozygous familial hypercholesterolaemia; treatment of dysbetalipoproteinaemia and elevated triglycerides in appropriately selected adults; and reduction of major cardiovascular events (including myocardial infarction and stroke) in adults at increased cardiovascular risk when indicated. Clinical indication depends on the patient's risk profile and applicable product label.", "source_refs":["https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=5a7594ca-30be-4350-827f-ef745a2a7e18","https://medex.com.bd/generics/92/atorvastatin-calcium/en"]},
 "mechanism_of_action": {"value":"Atorvastatin is a selective, competitive inhibitor of HMG-CoA reductase, the rate-limiting enzyme responsible for conversion of HMG-CoA to mevalonate in hepatic cholesterol synthesis. Reduced hepatic cholesterol synthesis increases hepatic LDL-receptor expression and LDL uptake/clearance, lowering circulating LDL-C. It also reduces VLDL production and triglycerides and may modestly increase HDL-C.", "source_refs":["https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=5a7594ca-30be-4350-827f-ef745a2a7e18","https://medex.com.bd/generics/92/atorvastatin-calcium/en"]},
 "therapeutic_class": {"value":"HMG-CoA reductase inhibitor (statin); lipid-modifying / antihyperlipidaemic agent.", "source_refs":["https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=5a7594ca-30be-4350-827f-ef745a2a7e18","https://medex.com.bd/generics/92/atorvastatin-calcium/en"]},
 "adult_dosage": {"value":"ADULTS — ORAL TABLETS (all listed strengths 10 mg, 20 mg, 40 mg and 80 mg): usual starting dose is 10–20 mg once daily; the recommended dose range is 10–80 mg once daily. Patients requiring an LDL-C reduction greater than 45% may be started at 40 mg once daily. Select the dose according to baseline LDL-C, treatment goal, response and tolerability; adjust at intervals of 2–4 weeks or as clinically appropriate. The 10 mg, 20 mg, 40 mg and 80 mg tablets are strength options, not separate dosing schedules. Take once daily with or without food. Do not exceed 80 mg/day. Check lipid levels after initiation or dose adjustment. Dose selection and monitoring are prescriber responsibilities.", "source_refs":["https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=5a7594ca-30be-4350-827f-ef745a2a7e18","https://medex.com.bd/generics/92/atorvastatin-calcium/en"]},
 "paediatric_dosage": {"value":"CHILDREN AND ADOLESCENTS — ORAL TABLETS: use is established for selected patients aged 10 years and older with heterozygous familial hypercholesterolaemia. Start 10 mg once daily; the usual studied range is 10–20 mg once daily. For homozygous familial hypercholesterolaemia in patients aged 10 years and older, the labelled starting range is 10–20 mg once daily and dose may be titrated within 10–80 mg/day under specialist supervision. For HeFH, doses above 20 mg/day have not been established in the cited paediatric label. Safety and efficacy are not established for children under 10 years or pre-pubertal patients; do not extrapolate or calculate a dose for them. Paediatric treatment requires specialist assessment, diet therapy and lipid monitoring.", "source_refs":["https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=5a7594ca-30be-4350-827f-ef745a2a7e18","https://medex.com.bd/generics/92/atorvastatin-calcium/en"]},
 "side_effects": {"value":"Common adverse reactions include nasopharyngitis, arthralgia, diarrhoea, pain in extremity, urinary tract infection, nausea and muscle pain. Other reported effects include headache, dyspepsia, constipation, muscle spasms and elevations in liver enzymes or creatine kinase. Rare but serious reactions include myopathy, rhabdomyolysis, immune-mediated necrotising myopathy, severe hepatic injury and hypersensitivity reactions. Seek medical assessment for unexplained muscle pain or weakness, dark urine, jaundice or severe abdominal symptoms.", "source_refs":["https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=5a7594ca-30be-4350-827f-ef745a2a7e18","https://medex.com.bd/generics/92/atorvastatin-calcium/en"]},
 "contraindications": {"value":"Contraindicated in patients with known hypersensitivity to atorvastatin or any product component, acute liver failure, or decompensated cirrhosis. Do not use during pregnancy. Breastfeeding is not recommended during treatment. Review the exact locally marketed product insert for any additional product-specific contraindication.", "source_refs":["https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=5a7594ca-30be-4350-827f-ef745a2a7e18"]},
 "warnings_and_precautions": {"value":"Myopathy and rhabdomyolysis risk is increased by higher doses, age 65 years or older, uncontrolled hypothyroidism, renal impairment and interacting medicines. Discontinue and urgently assess if myopathy is suspected or creatine kinase is markedly elevated. Rare immune-mediated necrotising myopathy may persist after discontinuation. Assess liver function before initiation and when clinically indicated; discontinue promptly if serious hepatic injury with symptoms, hyperbilirubinaemia or jaundice occurs. Use cautiously with substantial alcohol intake or a history of liver disease. Check for secondary causes of dyslipidaemia and review concomitant medicines. Not indicated for use during pregnancy.", "source_refs":["https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=5a7594ca-30be-4350-827f-ef745a2a7e18","https://medex.com.bd/generics/92/atorvastatin-calcium/en"]},
 "drug_interactions": {"value":"Clinically important interactions include cyclosporine and certain antiviral agents (may substantially increase atorvastatin exposure); clarithromycin, itraconazole and other strong CYP3A4 inhibitors; erythromycin; fibrates (especially gemfibrozil), lipid-modifying doses of niacin and colchicine (increased myopathy risk); rifampin (timing affects atorvastatin exposure); grapefruit juice in large quantities; oral contraceptives (may increase hormone exposure); and digoxin (monitor concentrations where appropriate). Antacids and bile-acid sequestrants may alter measured exposure or lipid response. Review all prescription, non-prescription and herbal products before use.", "source_refs":["https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=5a7594ca-30be-4350-827f-ef745a2a7e18","https://medex.com.bd/generics/92/atorvastatin-calcium/en"]},
 "pregnancy_and_breastfeeding": {"value":"PREGNANCY: atorvastatin may cause fetal harm and should not be used during pregnancy. If pregnancy is recognised, discontinue and contact the treating clinician. The potential benefit of continued treatment is generally absent for most pregnant patients because atherosclerosis is a chronic process; exceptional cases require specialist decision. BREASTFEEDING: breastfeeding is not recommended during atorvastatin treatment because of the potential for serious adverse reactions in the breastfed infant. Discuss an alternative feeding or lipid-management plan with the treating clinician.", "source_refs":["https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=5a7594ca-30be-4350-827f-ef745a2a7e18"]},
 "storage": {"value":"Store at controlled room temperature, 20–25°C; permitted excursions are generally 15–30°C. Protect from moisture and keep in the original, tightly closed packaging. Keep out of reach of children. Follow the storage instructions printed on the individual manufacturer's pack if they are more specific.", "source_refs":["https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=5a7594ca-30be-4350-827f-ef745a2a7e18"]},
 "overdose_management": {"value":"There is no specific antidote for atorvastatin overdose. Provide symptomatic and supportive treatment, monitor vital signs and clinically relevant laboratory parameters, and obtain urgent medical/toxicology advice. Because atorvastatin is extensively bound to plasma proteins, haemodialysis is not expected to significantly enhance clearance. Management must be individualised in a healthcare setting.", "source_refs":["https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=5a7594ca-30be-4350-827f-ef745a2a7e18"]}
}
source_refs = [{"source":"MedEx Bangladesh","url":URL,"retrieved_at":RETRIEVED},{"source":"DailyMed official atorvastatin label","url":"https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?setid=5a7594ca-30be-4350-827f-ef745a2a7e18","retrieved_at":RETRIEVED}]

records = []
for tr in table.find_all("tr"):
    cells = tr.find_all(["td","th"], recursive=False)
    if len(cells) < 5 or cells[0].name == "th":
        continue
    brand = cells[0].get_text(" ", strip=True).replace("Image:","").strip()
    form = cells[1].get_text(" ", strip=True).replace("Image: Tablet","").strip() or "Tablet"
    strength = cells[2].get_text(" ", strip=True)
    maker = cells[3].get_text(" ", strip=True)
    price_text = cells[4].get_text(" ", strip=True)
    if not all([brand,form,strength,maker]):
        continue
    unit_price = money(re.search(r"Unit Price\s*:\s*৳\s*([\d,.]+)", price_text, re.I).group(1)) if re.search(r"Unit Price\s*:\s*৳\s*([\d,.]+)", price_text, re.I) else None
    pack = re.search(r"\(([^:]+):\s*৳\s*([\d,.]+)\)", price_text)
    pack_size = pack.group(1).strip() if pack else None
    pack_amount = money(pack.group(2)) if pack else None
    strength_norm = re.sub(r"\s+", " ", strength).strip()
    identity = "|".join([brand.casefold(), strength_norm.casefold(), form.casefold(), maker.casefold()])
    if brand.casefold() == "atasin" and strength_norm.casefold() == "10 mg" and "advanced chemical" in maker.casefold():
        ident = "brand-atorvastatin-atasin-10-tablet"
    else:
        ident = "atorvastatin-medex-" + sha256(identity.encode("utf-8")).hexdigest()[:24]
    details = dict(clinical)
    # Store product identity in the same payload; clinical sections remain shared.
    details["product_identity"] = {
      "brand_name":{"value":brand,"evidence":source_refs},
      "generic_name":{"value":"Atorvastatin","evidence":source_refs},
      "active_ingredients":{"value":"Atorvastatin (as atorvastatin calcium)","evidence":source_refs},
      "strength":{"value":strength_norm,"evidence":source_refs},
      "dosage_form":{"value":form,"evidence":source_refs},
      "manufacturer":{"value":maker,"evidence":source_refs},
      "pack_presentation":{"value":pack_size or "তথ্য পাওয়া যায়নি","evidence":source_refs}
    }
    details["source_refs"] = source_refs
    refs_json = json.dumps(source_refs, ensure_ascii=False, separators=(",",":"))
    details_json = json.dumps(details, ensure_ascii=False, separators=(",",":"))
    records.append((ident,brand,form,strength_norm,maker,unit_price,pack_size,pack_amount,refs_json,details_json,URL))

if len(records) != EXPECTED_ROWS:
    raise SystemExit(f"Expected {EXPECTED_ROWS} MedEx product presentations; parsed {len(records)}. No import SQL generated.")

# Duplicate identities are never silently published twice.
keys = [(r[1].casefold(),r[3].casefold(),r[2].casefold(),r[4].casefold()) for r in records]
if len(set(keys)) != len(keys):
    raise SystemExit("Duplicate brand/strength/form/manufacturer identities detected; no import SQL generated.")

lines = []
for ident,brand,form,strength,maker,unit_price,pack_size,pack_amount,refs_json,details_json,source_url in records:
    aliases_en = json.dumps([brand], ensure_ascii=False)
    aliases_bn = "[]"
    aliases_banglish = json.dumps([brand.casefold()], ensure_ascii=False)
    values = [
      q(ident),q(GENERIC_ID),q(brand),q(brand),q(maker),q(form),q(strength),
      q("verified"),q(refs_json),q(json.dumps(["Atorvastatin"],ensure_ascii=False)),
      q("human"),q(source_url),q("not_checked"),
      q("MedEx Bangladesh source catalogue থেকে সংগৃহীত; DGDA registry match আলাদাভাবে দাবি করা হচ্ছে না।"),
      "strftime('%Y-%m-%dT%H:%M:%fZ','now')",
      q(aliases_bn),q(aliases_en),q(aliases_banglish),
      "NULL" if unit_price is None else str(unit_price),
      q("BDT"),q("MedEx Bangladesh"),"NULL" if pack_size is None else q(pack_size),
      "NULL" if pack_amount is None else str(pack_amount),q(RETRIEVED),
      "NULL" if ident != "brand-atorvastatin-atasin-10-tablet" else q("guideline-atorvastatin-10-coated-tablet"),
      q(details_json)
    ]
    columns = "id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,registry_match_status,registry_match_note_bn,last_verified_at,aliases_bn_json,aliases_en_json,aliases_banglish_json,price_amount,currency,price_source,price_pack_size,price_pack_amount,price_checked_at,clinical_guideline_id,product_details_json"
    lines.append("INSERT INTO medicine_brands ("+columns+") VALUES ("+",".join(values)+") ON CONFLICT(id) DO UPDATE SET brand_name_bn=excluded.brand_name_bn,brand_name_en=excluded.brand_name_en,manufacturer_name_en=excluded.manufacturer_name_en,dosage_form=excluded.dosage_form,strength=excluded.strength,verification_status='verified',source_refs_json=excluded.source_refs_json,active_ingredients_json=excluded.active_ingredients_json,product_category='human',source_record_id=excluded.source_record_id,registry_match_status='not_checked',registry_match_note_bn=excluded.registry_match_note_bn,last_verified_at=excluded.last_verified_at,aliases_bn_json=excluded.aliases_bn_json,aliases_en_json=excluded.aliases_en_json,aliases_banglish_json=excluded.aliases_banglish_json,price_amount=excluded.price_amount,currency='BDT',price_source=excluded.price_source,price_pack_size=excluded.price_pack_size,price_pack_amount=excluded.price_pack_amount,price_checked_at=excluded.price_checked_at,clinical_guideline_id=COALESCE(medicine_brands.clinical_guideline_id,excluded.clinical_guideline_id),product_details_json=excluded.product_details_json,updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now');")

lines += [
 "UPDATE medicines SET verification_status='verified', brand_names_en_json=(SELECT json_group_array(DISTINCT brand_name_en) FROM medicine_brands WHERE medicine_id='gen-atorvastatin' AND verification_status='verified'), brand_names_bn_json=(SELECT json_group_array(DISTINCT brand_name_bn) FROM medicine_brands WHERE medicine_id='gen-atorvastatin' AND verification_status='verified'), last_verified_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'), updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE id='gen-atorvastatin';",
 "INSERT INTO search_index(entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,normalized_tokens,district,area,specialty_or_category,searchable_text,updated_at) SELECT 'medicine',m.id,m.generic_name_bn,m.generic_name_en,m.brand_names_bn_json,m.brand_names_en_json,'[]',LOWER(COALESCE(m.generic_name_bn,'')||' '||COALESCE(m.generic_name_en,'')||' atorvastatin'),NULL,NULL,'Medicine',LOWER(COALESCE(m.generic_name_bn,'')||' '||COALESCE(m.generic_name_en,'')||' atorvastatin '||COALESCE(m.brand_names_en_json,'')),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM medicines m WHERE m.id='gen-atorvastatin' AND m.verification_status='verified' ON CONFLICT(entity_type,entity_id) DO UPDATE SET display_bn=excluded.display_bn,display_en=excluded.display_en,aliases_bn_json=excluded.aliases_bn_json,aliases_en_json=excluded.aliases_en_json,normalized_tokens=excluded.normalized_tokens,searchable_text=excluded.searchable_text,updated_at=excluded.updated_at;",
 "INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot) VALUES('system-curation','publish_atorvastatin_medex_catalogue','medicine','gen-atorvastatin',"+q(json.dumps({"expected_product_presentations":EXPECTED_ROWS,"source":"MedEx Bangladesh","clinical_sections":13,"price":"product-specific; source price or unavailable","publication":"source-backed catalogue publication; DGDA match not asserted"},ensure_ascii=False)) + ");"
]
with open("atorvastatin-medex-import.sql","w",encoding="utf-8") as f:
    f.write("\n".join(lines)+"\n")
print(json.dumps({"source":"MedEx Bangladesh","product_presentations":len(records),"unique_identities":len(set(keys)),"clinical_sections":13,"sql_statements":len(lines),"output":"atorvastatin-medex-import.sql","publication_status":"verified source catalogue; no second review gate","prices":sum(r[5] is not None for r in records),"missing_prices":sum(r[5] is None for r in records)},ensure_ascii=False))
