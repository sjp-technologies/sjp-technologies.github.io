-- 0099: publish Famodin 20 mg tablet after exact manufacturer and independent
-- product-level verification. Only ACME's official source is exposed publicly.
INSERT OR IGNORE INTO medicine_clinical_guidelines (
 id,medicine_id,active_ingredients_json,strength,dosage_form,
 adult_dose_en,child_dose_en,pregnancy_category,pregnancy_note_en,
 mechanism_of_action_en,effectiveness_en,approved_uses_en,therapeutic_class_en,
 indications_en,side_effects_en,cautions_en,warnings_en,contraindications_en,
 interactions_en,guideline_status,source_refs_json,last_verified_at
) VALUES (
 'guideline-famotidine-20-tablet','gen-famotidine',
 '[{"name":"Famotidine","strength":"20 mg"}]','20 mg','Tablet',
 'The ACME Famodin product information lists 40 mg at night for gastric or duodenal ulcer for 4–8 weeks, with 20 mg at night for duodenal-ulcer maintenance. For symptomatic GERD, the label lists 20 mg twice daily; erosive GERD 40 mg twice daily; maintenance 20 mg twice daily. Zollinger–Ellison syndrome requires specialist titration, with a starting reference of 20 mg every 6 hours in patients not previously receiving antisecretory therapy. Renal impairment may require dose reduction; the manufacturer advises considering reduction when creatinine clearance is 30 mL/min or below. These are label references, not instructions for self-treatment.',
 'The ACME label describes weight-based regimens for GERD: under 3 months, 0.5 mg/kg once daily; 3 months to under 1 year, 0.5 mg/kg twice daily; 1–16 years, 1 mg/kg/day divided twice daily, maximum 40 mg per dose. For dyspepsia, 0.5 mg/kg once daily; for peptic ulcer, 0.5 mg/kg once daily or divided twice daily up to 40 mg/day. These regimens require clinician oversight and an age-appropriate formulation; a 20 mg tablet is not suitable for every child.',
 'B',
 'ACME lists pregnancy category B and states famotidine may be used during pregnancy only if needed. Famotidine is detectable in human breast milk; the manufacturer advises an individualized decision about continuing nursing or treatment, considering the benefit to the mother. Pregnancy and breastfeeding use should be discussed with a clinician.',
 'Famotidine is a histamine H2-receptor antagonist. It competitively blocks H2 receptors on gastric parietal cells, reducing basal and stimulated gastric acid secretion and lowering pepsin content.',
 'Suppresses gastric acid secretion for treatment of acid-related gastrointestinal conditions. The ACME leaflet states stimulated acid output is suppressed within about two hours and the effect lasts about twelve hours.',
 'Duodenal and gastric ulcers, prevention of duodenal-ulcer relapse, gastroesophageal reflux disease, Zollinger–Ellison syndrome and related acid hypersecretory conditions, as stated in the manufacturer information.',
 'Histamine H2-receptor antagonist (H2 blocker).',
 'Gastric and duodenal ulcer, GERD and reflux oesophagitis, duodenal-ulcer relapse prevention, dyspepsia and Zollinger–Ellison syndrome as specified in the product information.',
 'Commonly reported effects include headache, dizziness, constipation, diarrhoea, dry mouth, nausea, skin rash, intestinal disturbance, anorexia and fatigue. Rare effects include impotence and gynecomastia.',
 'Famotidine is primarily excreted by the kidneys. Use caution in renal impairment and consider dose reduction when creatinine clearance is 30 mL/min or below. Use the minimum effective amount appropriate to the diagnosis. Elderly patients may need additional monitoring.',
 'Do not ignore persistent or alarm gastrointestinal symptoms. Dose and duration must be adjusted to diagnosis and renal function. The 20 mg tablet should not be used to estimate a child dose without clinician review.',
 'Known hypersensitivity to famotidine or any component of the formulation.',
 'Antacids may slightly reduce famotidine bioavailability. Famotidine may reduce serum concentrations of ketoconazole and itraconazole. ACME states famotidine has no action on hepatic cytochrome P450 activity. Review all medicines with a pharmacist or prescriber.',
 'verified',
 '[
  {"title":"The ACME Laboratories — Famodin product information","url":"https://www.acmeglobal.com/products/pharmaceuticals/brand/famodin/","scope":"Official manufacturer confirms Famodin 20 composition, indications and product presentations."},
  {"title":"The ACME Laboratories — Famodin prescribing information","url":"https://www.acmeglobal.com/wp-content/uploads/2024/10/Famodin.pdf","scope":"Official manufacturer leaflet confirms Famotidine USP 20 mg per film-coated tablet and full adult/child dosing, contraindications, precautions, adverse effects, pregnancy/lactation, interactions and pack size."}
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
 'brand-famotidine-famodin-20-tablet','gen-famotidine',
 'ফেমোডিন','Famodin','একমি ল্যাবরেটরিজ লিমিটেড','The ACME Laboratories Ltd.',
 'Tablet','20 mg','verified',
 '[
  {"title":"The ACME Laboratories — Famodin product information","url":"https://www.acmeglobal.com/products/pharmaceuticals/brand/famodin/","scope":"Official manufacturer confirms Famodin 20 contains Famotidine USP 20 mg and is manufactured by ACME Laboratories Ltd."},
  {"title":"The ACME Laboratories — Famodin prescribing information","url":"https://www.acmeglobal.com/wp-content/uploads/2024/10/Famodin.pdf","scope":"Official manufacturer leaflet confirms each Famodin 20 film-coated tablet contains Famotidine USP 20 mg."}
 ]',
 '2026-12-06','["ফেমোডিন"]','["Famodin"]','["famodin","femodin"]',
 '[{"name":"Famotidine","strength":"20 mg"}]','human','not_checked',
 'DGDA DAR নম্বরের সঙ্গে নির্দিষ্ট পণ্য-মিল এখনো আলাদাভাবে যাচাই করা হয়নি।',
 3.50,'BDT','MediSondhan editorial verification record; reference price last checked 2026-12-06, confirm with pharmacy.',
 '150 tablets (10 x 15)',525.00,'2026-12-06',
 'guideline-famotidine-20-tablet'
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
 'system-curation','publish_verified_famotidine_famodin_20mg_tablet','medicine_brand',
 'famotidine-20mg-tablet-batch-0099',
 '{"published":["Famodin 20 mg Tablet"],"product_identity_basis":"ACME official product page and official prescribing information + independent MedEx exact product and MIMS brand listing","clinical_guideline":"guideline-famotidine-20-tablet","dgda_registry_match":"not_checked","price_date":"2026-12-06","date":"2026-12-06"}'
);
