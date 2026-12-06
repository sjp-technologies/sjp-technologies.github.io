-- 0101: publish Camlodin 5 mg tablet after manufacturer and independent
-- product-level corroboration. Public source links remain manufacturer-only.
INSERT OR IGNORE INTO medicine_clinical_guidelines (
 id,medicine_id,active_ingredients_json,strength,dosage_form,
 adult_dose_en,child_dose_en,pregnancy_category,pregnancy_note_en,
 mechanism_of_action_en,effectiveness_en,approved_uses_en,therapeutic_class_en,
 indications_en,side_effects_en,cautions_en,warnings_en,contraindications_en,
 interactions_en,guideline_status,source_refs_json,last_verified_at
) VALUES (
 'guideline-amlodipine-5-tablet','gen-amlodipine',
 '[{"name":"Amlodipine","strength":"5 mg"}]','5 mg','Tablet',
 'The Square Camlodin product information lists an initial adult oral dose of 5 mg once daily for hypertension, with a maximum of 10 mg once daily. For stable or vasospastic chronic angina, the label lists 5–10 mg daily. Small or frail adults, older adults and people with hepatic insufficiency may be started at 2.5 mg daily. Dose must be individualized and adjusted by the prescriber; do not change antihypertensive treatment without medical advice.',
 'The reviewed Square Camlodin product leaflet does not provide a paediatric dose. Do not infer a child dose from the adult 5 mg tablet; paediatric use requires a clinician and an appropriate formulation.',
 'C',
 'MIMS Bangladesh lists pregnancy category C. The reviewed Square product leaflet does not establish safety in pregnancy or breastfeeding. Use during pregnancy only when a clinician determines the expected benefit justifies potential fetal risk. Breastfeeding decisions require individualized clinical advice.',
 'Amlodipine is a dihydropyridine calcium-channel antagonist. It inhibits transmembrane calcium influx into cardiac and vascular smooth muscle, relaxing peripheral arteries and reducing vascular resistance and blood pressure.',
 'Lowers blood pressure and improves coronary blood flow in appropriate patients with hypertension or angina. The long duration of action supports once-daily dosing.',
 'First-line treatment of hypertension; chronic stable angina; confirmed or suspected vasospastic angina, as specified in the Square manufacturer leaflet.',
 'Dihydropyridine calcium-channel blocker; antihypertensive and antianginal agent.',
 'Essential hypertension, chronic stable angina and vasospastic angina.',
 'Reported adverse effects include headache, peripheral oedema, fatigue, nausea, flushing, dizziness, gum hyperplasia and erythema multiforme. Excessive blood-pressure reduction may occur in susceptible patients.',
 'Use caution in hepatic impairment, congestive heart failure and severe aortic stenosis, and when combined with other peripheral vasodilators. Amlodipine is not a beta-blocker and does not protect against abrupt beta-blocker withdrawal; beta-blocker withdrawal should be gradual and supervised.',
 'Monitor blood pressure and clinical response. Severe overdose can cause excessive peripheral vasodilation, marked hypotension and reflex tachycardia; suspected overdose requires urgent medical care.',
 'Known hypersensitivity to amlodipine or other dihydropyridines.',
 'The Square leaflet reports no significant interaction with digoxin, warfarin or cimetidine in the reviewed studies; food does not alter absorption. Review all medicines and cardiac conditions with a prescriber, especially when using beta-blockers in patients with impaired left ventricular function.',
 'verified',
 '[
  {"title":"Square Pharmaceuticals — Camlodin prescribing information","url":"https://www.squarepharma.com.bd/downloads/1602347973_pdoc_Camlodin%20%20DS%20%20for%20Website.pdf","scope":"Official manufacturer confirms Camlodin 5 composition, hypertension/angina indications, adult dose, contraindication, precautions, interactions, adverse effects and pack size."}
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
 'brand-amlodipine-camlodin-5-tablet','gen-amlodipine',
 'ক্যামলোডিন','Camlodin','স্কয়ার ফার্মাসিউটিক্যালস পিএলসি','Square Pharmaceuticals PLC',
 'Tablet','5 mg','verified',
 '[
  {"title":"Square Pharmaceuticals — Camlodin prescribing information","url":"https://www.squarepharma.com.bd/downloads/1602347973_pdoc_Camlodin%20%20DS%20%20for%20Website.pdf","scope":"Official manufacturer leaflet confirms Camlodin 5 tablet contains Amlodipine Besilate BP equivalent to Amlodipine 5 mg and identifies Square Pharmaceuticals Ltd. as manufacturer."}
 ]',
 '2026-12-06','["ক্যামলোডিন"]','["Camlodin"]','["camlodin","kamlodin"]',
 '[{"name":"Amlodipine","strength":"5 mg"}]','human','not_checked',
 'DGDA DAR নম্বরের সঙ্গে নির্দিষ্ট পণ্য-মিল এখনো আলাদাভাবে যাচাই করা হয়নি।',
 5.02,'BDT','MediSondhan editorial verification record; reference price last checked 2026-12-06, confirm with pharmacy.',
 '60 tablets (4 x 15)',301.20,'2026-12-06',
 'guideline-amlodipine-5-tablet'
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
 'system-curation','publish_verified_amlodipine_camlodin_5mg_tablet','medicine_brand',
 'amlodipine-5mg-tablet-batch-0101',
 '{"published":["Camlodin 5 mg Tablet"],"product_identity_basis":"Square official prescribing information + independent MedEx exact product and MIMS brand listing","clinical_guideline":"guideline-amlodipine-5-tablet","dgda_registry_match":"not_checked","price_date":"2026-12-06","date":"2026-12-06"}'
);
