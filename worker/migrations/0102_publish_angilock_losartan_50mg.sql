-- 0102: publish Angilock 50 mg film-coated tablet after exact manufacturer
-- and independent product-level corroboration. Public source links are manufacturer-only.
INSERT OR IGNORE INTO medicine_clinical_guidelines (
 id,medicine_id,active_ingredients_json,strength,dosage_form,
 adult_dose_en,child_dose_en,pregnancy_category,pregnancy_note_en,
 mechanism_of_action_en,effectiveness_en,approved_uses_en,therapeutic_class_en,
 indications_en,side_effects_en,cautions_en,warnings_en,contraindications_en,
 interactions_en,guideline_status,source_refs_json,last_verified_at
) VALUES (
 'guideline-losartan-potassium-50-tablet','gen-losartan',
 '[{"name":"Losartan Potassium","strength":"50 mg"}]','50 mg','Tablet (Film Coated)',
 'The Square Angilock product information lists 50 mg once daily as the usual starting and maintenance dose for most adults. Depending on blood-pressure response, the dose may be increased to 100 mg once daily. In patients who are salt-depleted or volume-depleted, corrective measures should be taken and the starting dose reduced to 25 mg. Dosing must be individualized by a prescriber; do not stop or change antihypertensive treatment without medical advice.',
 'For hypertensive children aged 6 years and older, the MIMS prescribing information lists a usual starting dose of 0.7 mg/kg once daily, up to 50 mg total, adjusted according to blood-pressure response. Doses above 1.4 mg/kg or 100 mg/day have not been studied. Losartan is not recommended in children under 6 years or in paediatric patients with GFR below 30 mL/min/1.73 m². Use requires clinician supervision and an appropriate formulation.',
 'D',
 'Losartan is contraindicated in pregnancy. If pregnancy is detected, discontinue losartan as soon as possible and contact the treating clinician urgently for an alternative. MIMS also advises against use during lactation. Do not use during pregnancy or breastfeeding unless a specialist has provided a specific alternative plan.',
 'Losartan is an orally active angiotensin II type 1 (AT1) receptor antagonist. It blocks angiotensin II-mediated vasoconstriction and aldosterone release, reducing peripheral vascular resistance and blood pressure.',
 'Lowers blood pressure and provides renal-protective benefit in selected hypertensive patients with type 2 diabetes and proteinuria. Blood-pressure response is substantially present within one week; maximal effect may take 3–6 weeks.',
 'Treatment of hypertension, including use in combination with other antihypertensives; reduction of stroke risk in selected hypertensive patients with left ventricular hypertrophy; and treatment of diabetic nephropathy in type 2 diabetic patients with hypertension and proteinuria, as described in the prescribing information.',
 'Angiotensin II receptor blocker (ARB); antihypertensive.',
 'Hypertension; selected hypertensive patients with left ventricular hypertrophy; diabetic nephropathy in type 2 diabetes with hypertension and proteinuria.',
 'Possible adverse effects include dizziness, rash, angioedema (swelling of face, lips or tongue), symptomatic hypotension and renal impairment or failure, particularly in patients with renal artery stenosis.',
 'Correct intravascular volume depletion before starting or consider a lower starting dose. Use caution in hepatic impairment, renal artery stenosis, dehydration, and patients taking potassium-raising medicines. Monitor blood pressure, renal function and serum potassium as clinically appropriate.',
 'Stop and seek urgent medical advice if facial, lip or tongue swelling or severe faintness occurs. Losartan must not be used in pregnancy. Do not combine with another renin-angiotensin system blocker without specialist direction.',
 'Hypersensitivity to losartan or any component; severe hepatic impairment; pregnancy. Do not co-administer aliskiren with losartan in patients with diabetes, as stated in the prescribing information.',
 'Rifampicin and fluconazole may reduce levels of losartan active metabolite. Potassium-sparing diuretics, potassium supplements and potassium-containing salt substitutes may increase serum potassium. NSAIDs such as indomethacin may attenuate the antihypertensive effect and, with an ACE inhibitor/ARB and a diuretic, increase renal impairment risk. Hydrochlorothiazide may potentiate the blood-pressure-lowering effect.',
 'verified',
 '[
  {"title":"Square Pharmaceuticals — Angilock product information","url":"https://www.squarepharma.com.bd/product-details.php?pid=73","scope":"Official manufacturer confirms Angilock (Losartan Potassium), hypertension/heart-failure/diabetic-nephropathy indications, adult dosage and pack presentation."},
  {"title":"Square Pharmaceuticals — Angilock prescribing information","url":"https://www.squarepharma.com.bd/downloads/Angilock.pdf","scope":"Official manufacturer leaflet confirms Angilock 50 film-coated tablet contains Losartan Potassium USP 50 mg and provides dosage, indications and safety information."}
 ]',
 '2026-12-06'
);

INSERT INTO medicine_brands (
 id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_bn,manufacturer_name_en,
 dosage_form,strength,verification_status,source_refs_json,last_verified_at,
 aliases_bn_json,aliases_en_json,aliases_banglish_json,active_ingredients_json,
 product_category,registry_match_status,registry_match_note_bn,
 price_amount,currency,price_source,price_pack_size,price_pack_amount,price_checked_at,
 clinical_guideline_id
) VALUES (
 'brand-losartan-angilock-50-tablet','gen-losartan',
 'অ্যাঞ্জিলক','Angilock','স্কয়ার ফার্মাসিউটিক্যালস পিএলসি','Square Pharmaceuticals PLC',
 'Tablet (Film Coated)','50 mg','verified',
 '[
  {"title":"Square Pharmaceuticals — Angilock product information","url":"https://www.squarepharma.com.bd/product-details.php?pid=73","scope":"Official manufacturer confirms Angilock 50 tablet and identifies Losartan Potassium as the active ingredient."},
  {"title":"Square Pharmaceuticals — Angilock prescribing information","url":"https://www.squarepharma.com.bd/downloads/Angilock.pdf","scope":"Official manufacturer confirms each Angilock 50 film-coated tablet contains Losartan Potassium USP 50 mg."}
 ]',
 '2026-12-06','["অ্যাঞ্জিলক","এনজিলক"]','["Angilock"]','["angilock","anjilok","enjilok"]',
 '[{"name":"Losartan Potassium","strength":"50 mg"}]','human','not_checked',
 'DGDA DAR নম্বরের সঙ্গে নির্দিষ্ট পণ্য-মিল এখনো আলাদাভাবে যাচাই করা হয়নি।',
 10.00,'BDT','MediSondhan editorial verification record; reference price last checked 2026-12-06, confirm with pharmacy.',
 '50 tablets (5 x 10)',500.00,'2026-12-06',
 'guideline-losartan-potassium-50-tablet'
)
ON CONFLICT(id) DO UPDATE SET
 brand_name_bn=excluded.brand_name_bn,
 brand_name_en=excluded.brand_name_en,
 manufacturer_name_bn=excluded.manufacturer_name_bn,
 manufacturer_name_en=excluded.manufacturer_name_en,
 dosage_form=excluded.dosage_form,
 strength=excluded.strength,
 verification_status='verified',
 source_refs_json=excluded.source_refs_json,
 last_verified_at=excluded.last_verified_at,
 aliases_bn_json=excluded.aliases_bn_json,
 aliases_en_json=excluded.aliases_en_json,
 aliases_banglish_json=excluded.aliases_banglish_json,
 active_ingredients_json=excluded.active_ingredients_json,
 product_category=excluded.product_category,
 registry_match_status='not_checked',
 registry_match_note_bn=excluded.registry_match_note_bn,
 price_amount=excluded.price_amount,
 currency=excluded.currency,
 price_source=excluded.price_source,
 price_pack_size=excluded.price_pack_size,
 price_pack_amount=excluded.price_pack_amount,
 price_checked_at=excluded.price_checked_at,
 clinical_guideline_id=excluded.clinical_guideline_id,
 updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now');

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES(
 'system-curation','publish_verified_losartan_angilock_50mg_tablet','medicine_brand',
 'losartan-50mg-tablet-batch-0102',
 '{"published":["Angilock 50 mg Tablet"],"product_identity_basis":"Square official product page and prescribing information + independent MedEx exact product and MIMS brand listing","clinical_guideline":"guideline-losartan-potassium-50-tablet","dgda_registry_match":"not_checked","price_date":"2026-12-06","date":"2026-12-06"}'
);
