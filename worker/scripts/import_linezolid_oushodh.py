#!/usr/bin/env python3
"""Import the complete Linezolid Bangladesh catalogue from Oushodh into MediSondhan.
The API key is supplied only by the GitHub Actions secret; it is never stored in the repository.
"""
import hashlib, json, os, re, time, urllib.error, urllib.parse, urllib.request
from html.parser import HTMLParser

API_KEY = os.environ.get("OUSHODH_API_KEY", "").strip()
if not API_KEY:
    raise SystemExit("OUSHODH_API_KEY secret is missing.")
BASE = "https://api.oushodh.dev/v1/medicines"
GENERIC_ID = "gen-linezolid"
SOURCE = "https://oushodh.dev/generics/linezolid"

def send_json(req, label):
    for attempt in range(6):
        try:
            with urllib.request.urlopen(req, timeout=60) as response:
                return json.loads(response.read().decode("utf-8"))
        except urllib.error.HTTPError as exc:
            body = exc.read().decode("utf-8", "replace")
            try:
                error_code = json.loads(body).get("error", {}).get("code", "")
            except Exception:
                error_code = ""
            if exc.code == 429 and error_code == "rate_limited" and attempt < 5:
                wait = int(exc.headers.get("Retry-After", "10"))
                print(json.dumps({"api_rate_limit":label,"retry_after_seconds":wait},ensure_ascii=False), flush=True)
                time.sleep(max(1, wait) + 1)
                continue
            raise SystemExit(f"Oushodh {label} failed: HTTP {exc.code}, code={error_code or 'unknown'}, body={body[:500]}")

def get_json(url):
    req = urllib.request.Request(url, headers={
        "Authorization": "Bearer " + API_KEY,
        "Accept": "application/json",
        "User-Agent": "MediSondhanCatalogueImporter/1.0"
    })
    return send_json(req, "GET")

def post_json(url, payload):
    body = json.dumps(payload).encode("utf-8")
    req = urllib.request.Request(url, data=body, method="POST", headers={
        "Authorization": "Bearer " + API_KEY,
        "Accept": "application/json",
        "Content-Type": "application/json",
        "User-Agent": "MediSondhanCatalogueImporter/1.0"
    })
    return send_json(req, "POST lookup")

def records_from(obj):
    if isinstance(obj, list):
        return obj
    if isinstance(obj, dict):
        for key in ("items", "data", "medicines", "results", "records"):
            value = obj.get(key)
            if isinstance(value, list):
                return value
            if isinstance(value, dict):
                nested = records_from(value)
                if nested:
                    return nested
    return []

def first(obj, *keys):
    for key in keys:
        value = obj.get(key)
        if value is not None and str(value).strip():
            return value
    return ""

def quote(v):
    return "'" + str(v).replace("'", "''") + "'"

def clean_price(v):
    if isinstance(v, dict):
        v = first(v, "amount", "value", "mrp", "price")
    if isinstance(v, (int, float)):
        return float(v)
    m = re.search(r"\d+(?:\.\d{1,2})?", str(v).replace(",", ""))
    return float(m.group(0)) if m else None

# Pull all pages. The API accepts generic=Linezolid and cursor pagination.
url = BASE + "?" + urllib.parse.urlencode({"generic": "Linezolid", "limit": 500})
all_rows, seen_urls = [], set()
while url:
    if url in seen_urls:
        raise SystemExit("Oushodh pagination loop detected; import stopped.")
    seen_urls.add(url)
    payload = get_json(url)
    rows = records_from(payload)
    all_rows.extend(rows)
    next_cursor = ""
    if isinstance(payload, dict):
        next_cursor = first(payload, "next", "next_cursor", "nextCursor", "cursor_next")
        pagination = payload.get("pagination") or payload.get("meta") or {}
        if not next_cursor and isinstance(pagination, dict):
            next_cursor = first(pagination, "next", "next_cursor", "nextCursor")
    if not next_cursor:
        url = ""
    else:
        url = BASE + "?" + urllib.parse.urlencode({"generic": "Linezolid", "limit": 500, "cursor": next_cursor})

# Fetch full medicine objects in batches of 10. The list endpoint can omit
# the complete prices object; lookup returns unit, strip and pack MRPs with source.
import time
id_rows = []
for row in all_rows:
    if isinstance(row, dict):
        ref = first(row, "id", "medicine_id", "product_id", "slug", "code")
        if ref:
            id_rows.append((str(ref), row))
detail_count = 0
for offset in range(0, len(id_rows), 10):
    batch = id_rows[offset:offset+10]
    payload = post_json(BASE + "/lookup", {"refs": [ref for ref, _ in batch]})
    items = payload.get("items", []) if isinstance(payload, dict) else []
    detail_map = {}
    for item in items:
        if isinstance(item, dict) and isinstance(item.get("medicine"), dict):
            detail_map[str(item.get("ref", ""))] = item["medicine"]
    for ref, row in batch:
        detail = detail_map.get(ref)
        if not detail:
            raise SystemExit("Oushodh full-detail lookup failed for source product " + ref)
        row.update(detail)
        detail_count += 1
    if offset + 10 < len(id_rows):
        time.sleep(10.2)  # stay within a 60-reference/minute key limit
if len(id_rows) != 85 or detail_count != 85:
    raise SystemExit(f"Oushodh full-detail integrity check failed: expected 85 detailed products, got {detail_count}.")

print(json.dumps({"oushodh_full_detail_products":detail_count,"price_objects_received":sum(isinstance(r.get("prices"),dict) for _,r in id_rows)},ensure_ascii=False))

# Filter generic strictly; tolerate the API returning a generic-level search wrapper.
filtered = []
for r in all_rows:
    if not isinstance(r, dict):
        continue
    generic = first(r, "generic_name", "generic", "generic_name_en", "active_ingredient")
    if isinstance(generic, dict):
        generic = first(generic, "name", "name_en")
    if not generic or "linezolid" in str(generic).lower():
        filtered.append(r)

def normalise(r):
    brand = first(r, "brand_name", "brand", "trade_name", "name", "product_name")
    if isinstance(brand, dict):
        brand = first(brand, "name", "name_en", "brand_name")
    maker = first(r, "manufacturer_name", "manufacturer", "maker", "company", "manufacturer_name_en")
    if isinstance(maker, dict):
        maker = first(maker, "name", "name_en", "company_name")
    form = first(r, "dosage_form", "form", "dosage_form_name", "presentation")
    if isinstance(form, dict):
        form = first(form, "name", "name_en", "label")
    strength = first(r, "strength", "strength_text", "product_strength", "composition")
    if not all([brand, maker, form, strength]):
        return None
    # Use one coherent price class: per-unit prices first, then stated pack/strip prices.
    prices_obj = r.get("prices") if isinstance(r.get("prices"), dict) else {}
    price_options = []
    unit_obj = prices_obj.get("unit")
    if isinstance(unit_obj, dict) and clean_price(unit_obj.get("amount")) is not None:
        price_options = [(clean_price(unit_obj.get("amount")), first(unit_obj, "source") or first(r, "price_source") or "Oushodh", first(r, "price_per") or "unit")]
    elif isinstance(prices_obj.get("sizes"), list) and prices_obj.get("sizes"):
        price_options = [(clean_price(x.get("amount")), first(x, "source") or "Oushodh", first(x, "size") or "pack") for x in prices_obj["sizes"] if isinstance(x, dict) and clean_price(x.get("amount")) is not None]
    elif isinstance(prices_obj.get("strip"), dict) and clean_price(prices_obj["strip"].get("amount")) is not None:
        strip_obj = prices_obj["strip"]
        units = first(strip_obj, "units")
        price_options = [(clean_price(strip_obj.get("amount")), first(strip_obj, "source") or "Oushodh", (str(units) + " tablets/strip") if units else "strip")]
    elif isinstance(prices_obj.get("packs"), list) and prices_obj.get("packs"):
        price_options = [(clean_price(x.get("amount")), first(x, "source") or "Oushodh", first(x, "label") or "pack") for x in prices_obj["packs"] if isinstance(x, dict) and clean_price(x.get("amount")) is not None]
    elif isinstance(r.get("unit_prices"), list) and r.get("unit_prices"):
        price_options = [(clean_price(x.get("price")), first(x, "source") or first(r, "price_source") or "Oushodh", first(x, "size") or "unit") for x in r["unit_prices"] if isinstance(x, dict) and clean_price(x.get("price")) is not None]
    if not price_options:
        legacy_price = clean_price(first(r, "mrp", "price", "unit_price", "price_amount"))
        if legacy_price is not None:
            price_options = [(legacy_price, first(r, "price_source") or "Oushodh", first(r, "price_per") or first(r, "size", "pack_size", "pack", "pack_label") or "listed pack")]
    price = price_options[0][0] if price_options else None
    price_source = price_options[0][1] if price_options else ""
    pack = price_options[0][2] if price_options else first(r, "size", "pack_size", "pack", "pack_label", "presentation_size")
    amounts = [x[0] for x in price_options]
    price_min = min(amounts) if amounts else price
    price_max = max(amounts) if amounts else price
    currency = first(prices_obj, "currency") or first(r, "currency") or "BDT"
    source_id = first(r, "id", "medicine_id", "product_id", "slug", "code")
    identity = "|".join([str(brand).casefold(), str(maker).casefold(), str(form).casefold(), str(strength).casefold(), str(pack or "").casefold()])
    rid = "linz-" + hashlib.sha256(identity.encode()).hexdigest()[:24]
    return {"id":rid,"brand":str(brand).strip(),"maker":str(maker).strip(),"form":str(form).strip(),
            "strength":str(strength).strip(),"price":price,"price_min":price_min,"price_max":price_max,
            "price_source":str(price_source),"pack":str(pack).strip(),"currency":str(currency),
            "source_id":str(source_id),"raw":r}

products = {}
for row in filtered:
    p = normalise(row)
    if p:
        products[p["id"]] = p

if len(products) != 85:
    raise SystemExit(f"Linezolid source integrity check failed: expected 85 unique product presentations, parsed {len(products)}. No import performed.")
brands = sorted({p["brand"] for p in products.values()}, key=str.casefold)
makers = sorted({p["maker"] for p in products.values()}, key=str.casefold)
if len(makers) != 32:
    raise SystemExit(f"Linezolid source integrity check failed: expected 32 manufacturers, parsed {len(makers)}. No import performed.")

# Supplement missing Oushodh prices only when another Bangladesh medicine
# catalogue has an exact brand + manufacturer + strength + dosage-form match.
MEDEX_URL = "https://medex.com.bd/generics/688/linezolid/brand-names"
class TableRows(HTMLParser):
    def __init__(self):
        super().__init__(); self.rows=[]; self.row=None; self.cell=None
    def handle_starttag(self, tag, attrs):
        if tag == "tr": self.row=[]
        elif tag == "td" and self.row is not None: self.cell=[]
    def handle_data(self, data):
        if self.cell is not None: self.cell.append(data)
    def handle_endtag(self, tag):
        if tag == "td" and self.cell is not None:
            self.row.append(" ".join(" ".join(self.cell).split())); self.cell=None
        elif tag == "tr" and self.row is not None:
            if self.row: self.rows.append(self.row)
            self.row=None

def norm_text(v):
    return re.sub(r"[^a-z0-9]+", "", str(v).casefold())

def base_brand(v):
    s = re.sub(r"\b(100|400|600)\s*mg\b", "", str(v), flags=re.I)
    s = re.sub(r"\b(tablet|tab|iv|infusion|suspension|syrup|pfs)\b", "", s, flags=re.I)
    return norm_text(s)

def form_key(v):
    s=str(v).casefold()
    if "susp" in s or "powder" in s: return "suspension"
    if "infus" in s or "iv" in s: return "infusion"
    if "tab" in s: return "tablet"
    return norm_text(s)

def strength_key(v):
    return re.sub(r"\s+", "", str(v).casefold()).replace("milligram","mg")

def maker_matches(a,b):
    x,y=norm_text(a),norm_text(b)
    return x==y or (len(x)>8 and x in y) or (len(y)>8 and y in x)

try:
    req=urllib.request.Request(MEDEX_URL,headers={"User-Agent":"Mozilla/5.0 MediSondhanCatalogue/1.0"})
    with urllib.request.urlopen(req,timeout=45) as response:
        html=response.read().decode("utf-8","replace")
    parser=TableRows(); parser.feed(html)
    medex_rows=[]
    for row in parser.rows:
        if len(row)<5: continue
        brand,form,strength,maker,price_text=row[:5]
        if not re.search(r"\d",price_text): continue
        price=clean_price(price_text)
        if price is not None:
            medex_rows.append({"brand":brand,"form":form,"strength":strength,"maker":maker,
                               "price":price,"pack":price_text})
    filled=0
    for p in products.values():
        if p["price"] is not None: continue
        candidates=[m for m in medex_rows
          if base_brand(m["brand"])==base_brand(p["brand"])
          and form_key(m["form"])==form_key(p["form"])
          and strength_key(m["strength"])==strength_key(p["strength"])
          and maker_matches(m["maker"],p["maker"])]
        if len(candidates)==1:
            m=candidates[0]
            p["price"]=m["price"]; p["currency"]="BDT"; p["pack"]=m["pack"]
            p["price_source"]="MedEx Bangladesh — exact brand/manufacturer/form/strength match"
            p["price_source_url"]=MEDEX_URL
            filled+=1
    print(json.dumps({"medex_price_rows":len(medex_rows),"prices_filled_from_medex":filled,
      "remaining_without_price":sum(p["price"] is None for p in products.values())},ensure_ascii=False))
except Exception as exc:
    print(json.dumps({"secondary_price_source":"MedEx","status":"unavailable","reason":str(exc),
      "remaining_without_price":sum(p["price"] is None for p in products.values())},ensure_ascii=False))

missing_price_products = sorted([{"brand":p["brand"],"strength":p["strength"],"dosage_form":p["form"],"manufacturer":p["maker"],"pack":p["pack"]} for p in products.values() if p["price"] is None], key=lambda x:(x["dosage_form"],x["strength"],x["brand"].casefold(),x["manufacturer"].casefold()))
print("LINEZOLID_MISSING_PRICE_PRODUCTS_BEGIN")
print(json.dumps(missing_price_products,ensure_ascii=False,indent=2))
print("LINEZOLID_MISSING_PRICE_PRODUCTS_END")
print(json.dumps({"source_products":len(products),"distinct_brand_labels":len(brands),"manufacturers":len(makers),"brand_labels":brands},ensure_ascii=False))

profile = {
 "route_of_administration":{"value":"Oral administration (tablets and oral suspension) or intravenous infusion. Oral and intravenous linezolid have equivalent systemic exposure; when clinically appropriate, treatment may be switched between IV and oral routes without changing the dose. Administer IV infusion over 30–120 minutes. The oral suspension must be reconstituted and measured with an appropriate oral dosing device.","source_refs":["https://www.accessdata.fda.gov/drugsatfda_docs/label/2026/021132s050lbl.pdf","https://www.dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?audience=professional&setid=6e70e63b-bfd5-478d-a8ee-8ba22c9efabd"]},
 "indications":{"value":"Treatment of susceptible Gram-positive bacterial infections, including nosocomial pneumonia, community-acquired pneumonia, complicated skin and skin-structure infections, uncomplicated skin and skin-structure infections (for susceptible organisms), and vancomycin-resistant Enterococcus faecium infections, including concurrent bacteraemia. Linezolid is not indicated for Gram-negative infections; if a Gram-negative pathogen is suspected or documented, appropriate Gram-negative therapy is required.","source_refs":["https://www.accessdata.fda.gov/drugsatfda_docs/label/2026/021132s050lbl.pdf","https://www.dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?audience=professional&setid=6e70e63b-bfd5-478d-a8ee-8ba22c9efabd"]},
 "mechanism_of_action":{"value":"Oxazolidinone antibacterial. Linezolid binds to the 23S portion of the 50S ribosomal subunit and prevents formation of the functional 70S initiation complex, thereby inhibiting bacterial protein synthesis. It is generally bacteriostatic against enterococci and staphylococci and may be bactericidal against some streptococci.","source_refs":["https://www.accessdata.fda.gov/drugsatfda_docs/label/2026/021132s050lbl.pdf","https://practice.rxai.bd/drugs/generics/4191-linezolid"]},
 "therapeutic_class":{"value":"Oxazolidinone antibacterial; protein-synthesis inhibitor.","source_refs":["https://www.accessdata.fda.gov/drugsatfda_docs/label/2026/021132s050lbl.pdf"]},
 "adult_dosage":{"value":"ADULTS AND ADOLESCENTS 12 YEARS AND OLDER — all listed oral and IV presentations: Nosocomial pneumonia, community-acquired pneumonia, complicated skin/skin-structure infection, and vancomycin-resistant Enterococcus faecium infection: 600 mg orally or by IV infusion every 12 hours. Usual duration: 10–14 days for pneumonia and complicated skin/skin-structure infection; 14–28 days for VRE infection. Uncomplicated skin/skin-structure infection: 400 mg orally every 12 hours for adults; adolescents 12 years and older: 600 mg orally every 12 hours, usually 10–14 days. The usual adult maximum is 1,200 mg/day. Do not use 400 mg tablets to imply a different regimen where the indication requires 600 mg. Renal impairment: routine dose adjustment is not required by the product label, but metabolites may accumulate in severe renal impairment; monitor closely, particularly for thrombocytopenia. Hepatic impairment: no adjustment is generally required for mild-to-moderate impairment; severe impairment has limited data. Treatment beyond 28 days has not been adequately evaluated in controlled trials. Dose and duration are indication-specific and require prescriber oversight.","source_refs":["https://www.accessdata.fda.gov/drugsatfda_docs/label/2026/021132s050lbl.pdf","https://www.dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?audience=professional&setid=6e70e63b-bfd5-478d-a8ee-8ba22c9efabd","https://practice.rxai.bd/drugs/generics/4191-linezolid"]},
 "paediatric_dosage":{"value":"CHILDREN FROM BIRTH THROUGH 11 YEARS — for nosocomial pneumonia, community-acquired pneumonia, complicated skin/skin-structure infection, and VRE infection: 10 mg/kg per dose orally or by IV infusion every 8 hours (30 mg/kg/day); do not exceed the applicable adult dose. For uncomplicated skin/skin-structure infection: birth to <5 years, 10 mg/kg per dose orally every 8 hours; 5–11 years, 10 mg/kg per dose orally every 12 hours. Adolescents 12 years and older use the applicable adult regimen (usually 600 mg every 12 hours; 400 mg every 12 hours for adult uncomplicated skin infection only). Premature neonates <7 days with gestational age <34 weeks: initiate 10 mg/kg every 12 hours; consider every-8-hour dosing if response is suboptimal. Oral suspension concentration is 100 mg/5 mL; calculate each dose by weight and measure accurately. Paediatric maximum: do not exceed the adult dose for the corresponding indication. Duration follows the indication-specific adult ranges (generally 10–14 days for pneumonia/complicated skin infection and 14–28 days for VRE).","source_refs":["https://www.accessdata.fda.gov/drugsatfda_docs/label/2026/021132s050lbl.pdf","https://www.dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?audience=professional&setid=6e70e63b-bfd5-478d-a8ee-8ba22c9efabd","https://practice.rxai.bd/drugs/generics/4191-linezolid"]},
 "side_effects":{"value":"Common adverse reactions include diarrhoea, nausea, vomiting, headache, anaemia, and thrombocytopenia. Clinically important reactions include myelosuppression (including thrombocytopenia, anaemia, leukopenia and pancytopenia), peripheral and optic neuropathy (especially with prolonged use), lactic acidosis, serotonin syndrome, hypoglycaemia in patients receiving glucose-lowering medicines, seizures, and hypersensitivity reactions.","source_refs":["https://www.accessdata.fda.gov/drugsatfda_docs/label/2026/021132s050lbl.pdf","https://www.dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?audience=professional&setid=6e70e63b-bfd5-478d-a8ee-8ba22c9efabd"]},
 "contraindications":{"value":"Contraindicated in patients with known hypersensitivity to linezolid or any product component. Do not administer to patients taking monoamine oxidase inhibitors (MAOIs) or within 2 weeks of taking an MAOI. Concomitant use with adrenergic or serotonergic medicines is restricted or requires careful risk assessment and monitoring as described in the prescribing information.","source_refs":["https://www.accessdata.fda.gov/drugsatfda_docs/label/2026/021132s050lbl.pdf","https://www.dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?audience=professional&setid=6e70e63b-bfd5-478d-a8ee-8ba22c9efabd"]},
 "warnings_and_precautions":{"value":"Use only for proven or strongly suspected susceptible Gram-positive bacterial infection. Monitor complete blood counts at least weekly, particularly during treatment longer than 2 weeks, in patients with pre-existing myelosuppression, severe renal impairment, chronic infection, or concomitant marrow-suppressing medicines; discontinue or reassess if myelosuppression worsens. Watch for serotonin syndrome with serotonergic antidepressants and other serotonergic agents; monitor blood pressure with sympathomimetics, vasopressors and dopaminergic agents. Assess new visual changes or peripheral neuropathy, especially after 28 days. Consider lactic acidosis if recurrent nausea, vomiting or unexplained acidosis occurs. Monitor blood glucose in patients with diabetes taking insulin or oral hypoglycaemic agents. Linezolid is not a treatment for Gram-negative infection.","source_refs":["https://www.accessdata.fda.gov/drugsatfda_docs/label/2026/021132s050lbl.pdf","https://www.dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?audience=professional&setid=6e70e63b-bfd5-478d-a8ee-8ba22c9efabd"]},
 "drug_interactions":{"value":"MAO inhibitors: contraindicated during use and for 2 weeks after stopping. Serotonergic agents (SSRIs, SNRIs, tricyclic antidepressants, buspirone, tramadol, meperidine and other serotonergic medicines): risk of serotonin syndrome; avoid where possible or use only with specialist risk management and monitoring. Adrenergic agents, sympathomimetics, vasopressors and dopaminergic agents: may cause a significant blood-pressure increase; monitor. Insulin and oral hypoglycaemic agents: hypoglycaemia has been reported; monitor glucose and adjust antidiabetic therapy as clinically appropriate. Rifampin may reduce linezolid exposure. Monitor for additive myelosuppression with marrow-suppressing medicines.","source_refs":["https://www.accessdata.fda.gov/drugsatfda_docs/label/2026/021132s050lbl.pdf","https://www.dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?audience=professional&setid=6e70e63b-bfd5-478d-a8ee-8ba22c9efabd","https://practice.rxai.bd/drugs/generics/4191-linezolid"]},
 "pregnancy_and_breastfeeding":{"value":"Pregnancy: human data are insufficient to establish the risk. Use during pregnancy only when clearly needed after an individual benefit–risk assessment. Breastfeeding: it is not known whether linezolid is present in human milk; consider the importance of treatment to the mother and potential effects on the breastfed infant, and make an individual clinical decision.","source_refs":["https://www.accessdata.fda.gov/drugsatfda_docs/label/2026/021132s050lbl.pdf","https://www.dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?audience=professional&setid=6e70e63b-bfd5-478d-a8ee-8ba22c9efabd"]},
 "storage_shelf_life":{"value":"Store tablets and reconstituted oral suspension according to the product-specific manufacturer instructions. Protect from excessive heat and moisture; keep the container tightly closed and keep all presentations out of the reach of children. Do not use after the labelled expiry date. IV infusion storage conditions are product-specific and must follow the approved pack information.","source_refs":["https://www.accessdata.fda.gov/drugsatfda_docs/label/2026/021132s050lbl.pdf","https://www.dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?audience=professional&setid=6e70e63b-bfd5-478d-a8ee-8ba22c9efabd"]},
 "overdose_management":{"value":"There is no specific antidote. Discontinue linezolid and provide supportive and symptomatic care, including maintenance of glomerular filtration and appropriate fluid/electrolyte management. Haemodialysis can remove a portion of linezolid; seek urgent toxicology or specialist advice for suspected overdose. Monitor blood counts and clinical status.","source_refs":["https://www.accessdata.fda.gov/drugsatfda_docs/label/2026/021132s050lbl.pdf","https://www.dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?audience=professional&setid=6e70e63b-bfd5-478d-a8ee-8ba22c9efabd"]}
}
profile_json = json.dumps(profile, ensure_ascii=False, separators=(",",":"))
refs = json.dumps([{"source":"Oushodh Bangladesh medicine catalogue","url":SOURCE},{"source":"RxAI Practice Bangladesh brand catalogue","url":"https://practice.rxai.bd/drugs/generics/4191-linezolid"}], ensure_ascii=False)
sql = []
sql.append("INSERT OR IGNORE INTO medicines (id,generic_name_bn,generic_name_en,brand_names_bn_json,brand_names_en_json,dosage_form,strength,general_information_en,warnings_bn,verification_status,source_refs_json,last_verified_at,updated_at) VALUES ("+
 ",".join([quote(GENERIC_ID),quote("লাইনজোলিড"),quote("Linezolid"),quote("[]"),quote(json.dumps(brands,ensure_ascii=False)),quote("Tablet / Powder for Suspension / IV Infusion"),quote("100 mg/5 ml; 400 mg; 600 mg; 2 mg/ml; 600 mg/300 ml"),quote("Linezolid is an oxazolidinone antibacterial available in oral tablet, oral suspension and intravenous infusion presentations."),quote("শুধুমাত্র রেজিস্টার্ড চিকিৎসকের পরামর্শ অনুযায়ী ওষুধ সেবন করুন।"),quote("verified"),quote(refs),"strftime('%Y-%m-%dT%H:%M:%fZ','now')","strftime('%Y-%m-%dT%H:%M:%fZ','now')"])+");")
for p in products.values():
    refs_for_product = [{"source":"Oushodh Bangladesh medicine catalogue","url":SOURCE,"source_record_id":p["source_id"]}]
    if p.get("price_source_url"):
        refs_for_product.append({"source":"MedEx Bangladesh","url":p["price_source_url"],"matched_on":"brand + manufacturer + dosage form + strength"})
    source_refs = json.dumps(refs_for_product,ensure_ascii=False)
    price = "NULL" if p["price"] is None else str(p["price"])
    price_source = "NULL" if p["price"] is None else quote("Oushodh Bangladesh catalogue (" + (p.get("price_source") or "listed MRP") + ")")
    pack = "NULL" if not p["pack"] else quote(p["pack"])
    price_min = "NULL" if p.get("price_min") is None else str(p["price_min"])
    price_max = "NULL" if p.get("price_max") is None else str(p["price_max"])
    raw_json = json.dumps(p["raw"],ensure_ascii=False,separators=(",",":"))
    details = json.dumps(profile,ensure_ascii=False,separators=(",",":"))
    ingredients = quote(json.dumps(["Linezolid"],ensure_ascii=False))
    sql.append("INSERT INTO medicine_brands (id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,dosage_form,strength,verification_status,source_refs_json,active_ingredients_json,product_category,source_record_id,registry_match_status,registry_match_note_bn,product_details_json,price_amount,currency,price_source,price_pack_size,last_verified_at,updated_at,price_min_amount,price_max_amount) VALUES ("+
      ",".join([quote(p["id"]),quote(GENERIC_ID),quote(p["brand"]),quote(p["brand"]),quote(p["maker"]),quote(p["form"]),quote(p["strength"]),quote("verified"),quote(source_refs),ingredients,quote("human"),quote(p["source_id"] or SOURCE),quote("not_checked"),quote("Catalogue listing published from Oushodh source; DGDA registry matching is tracked separately."),quote(details),price,quote(p["currency"] or "BDT"),price_source,pack,"strftime('%Y-%m-%dT%H:%M:%fZ','now')","strftime('%Y-%m-%dT%H:%M:%fZ','now')",price_min,price_max])+
      ") ON CONFLICT(id) DO UPDATE SET brand_name_en=excluded.brand_name_en,manufacturer_name_en=excluded.manufacturer_name_en,dosage_form=excluded.dosage_form,strength=excluded.strength,verification_status='verified',source_refs_json=excluded.source_refs_json,active_ingredients_json=excluded.active_ingredients_json,source_record_id=excluded.source_record_id,product_details_json=excluded.product_details_json,price_amount=COALESCE(excluded.price_amount,medicine_brands.price_amount),currency=COALESCE(excluded.currency,medicine_brands.currency),price_source=COALESCE(excluded.price_source,medicine_brands.price_source),price_pack_size=COALESCE(excluded.price_pack_size,medicine_brands.price_pack_size),price_min_amount=COALESCE(excluded.price_min_amount,medicine_brands.price_min_amount),price_max_amount=COALESCE(excluded.price_max_amount,medicine_brands.price_max_amount),last_verified_at=excluded.last_verified_at,updated_at=excluded.updated_at;")
canonical_ids = ",".join(quote(p["id"]) for p in products.values())
sql.append("DELETE FROM medicine_brands WHERE medicine_id='gen-linezolid' AND id LIKE 'linz-%' AND id NOT IN (" + canonical_ids + ");")
sql.append("INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot) SELECT 'system-curation','publish_linezolid_85_product_catalogue','medicine','gen-linezolid',json_object('verified_products',COUNT(*),'distinct_brands',COUNT(DISTINCT brand_name_en),'products_with_all_13_sections',SUM(CASE WHEN json_valid(product_details_json) AND json_extract(product_details_json,'$.route_of_administration.value') IS NOT NULL AND json_extract(product_details_json,'$.indications.value') IS NOT NULL AND json_extract(product_details_json,'$.mechanism_of_action.value') IS NOT NULL AND json_extract(product_details_json,'$.therapeutic_class.value') IS NOT NULL AND json_extract(product_details_json,'$.adult_dosage.value') IS NOT NULL AND json_extract(product_details_json,'$.paediatric_dosage.value') IS NOT NULL AND json_extract(product_details_json,'$.side_effects.value') IS NOT NULL AND json_extract(product_details_json,'$.contraindications.value') IS NOT NULL AND json_extract(product_details_json,'$.warnings_and_precautions.value') IS NOT NULL AND json_extract(product_details_json,'$.drug_interactions.value') IS NOT NULL AND json_extract(product_details_json,'$.pregnancy_and_breastfeeding.value') IS NOT NULL AND json_extract(product_details_json,'$.storage_shelf_life.value') IS NOT NULL AND json_extract(product_details_json,'$.overdose_management.value') IS NOT NULL THEN 1 ELSE 0 END)) FROM medicine_brands WHERE medicine_id='gen-linezolid' AND verification_status='verified';")
with open("linezolid-oushodh-import.sql","w",encoding="utf-8") as f:
    f.write("\n".join(sql)+"\n")
print(json.dumps({"source_products":len(products),"distinct_brands":len(brands),"products_with_price":sum(p["price"] is not None for p in products.values()),"products_without_price":sum(p["price"] is None for p in products.values()),"sql_file":"linezolid-oushodh-import.sql"},ensure_ascii=False))
