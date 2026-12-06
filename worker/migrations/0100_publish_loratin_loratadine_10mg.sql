-- 0100: publish Loratin 10 mg tablet after exact manufacturer and independent
-- product-level corroboration. Public product references remain manufacturer-only.
INSERT OR IGNORE INTO medicine_clinical_guidelines (
 id,medicine_id,active_ingredients_json,strength,dosage_form,
 adult_dose_en,child_dose_en,pregnancy_category,pregnancy_note_en,
 mechanism_of_action_en,effectiveness_en,approved_uses_en,therapeutic_class_en,
 indications_en,side_effects_en,cautions_en,warnings_en,contraindications_en,
 interactions_en,guideline_status,source_refs_json,last_verified_at
) VALUES (
 'guideline-loratadine-10-tablet','gen-loratadine',
 '[{"name":"Loratadine","strength":"10 mg"}]','10 mg','Tablet',
 'The Square Loratin product information lists one 10 mg tablet once daily for adults and children over 6 years. Use only the dose and duration appropriate to the allergic condition and patient. This is product-label information, not a recommendation to start treatment without clinical advice.',
 'Square states that children over 6 years may take one 10 mg tablet once daily. For children aged 2–5 years, the manufacturer specifies 5 mg once daily as the oral suspension, not the 10 mg tablet. Loratadine is not recommended by the reviewed manufacturer information for children under 2 years because safety and efficacy have not been established. A clinician should select the formulation and dose.',
 'Not classified',
 'The Square manufacturer information states that safe use during pregnancy or lactation has not been established and that loratadine should be used only if the potential benefit justifies the potential risk to the fetus or infant. Pregnancy and breastfeeding use require clinician assessment.',
 'Loratadine is a long-acting, non-sedating antihistamine with selective peripheral histamine H1-receptor antagonistic activity. It reduces histamine-mediated allergic symptoms and has little anticholinergic activity.',
 'Provides symptomatic relief of allergic rhinitis and allergic skin conditions, including chronic urticaria. It may relieve sneezing, nasal discharge, itching and itchy or burning eyes.',
 'Seasonal and perennial allergic rhinitis; skin allergies including chronic urticaria.',
 'Second-generation, long-acting peripheral H1-receptor antagonist (antihistamine).',
 'Allergic rhinitis and allergic skin reactions including chronic idiopathic urticaria, as stated in the manufacturer product information.',
 'The manufacturer reports fatigue, nausea and headache rarely. Sedation and anticholinergic effects were observed at rates comparable to placebo; tachycardia and syncope have been reported rarely.',
 'Use caution in patients with known sensitivity to loratadine or formulation components. Follow age-specific formulation guidance. Avoid exceeding the recommended dose.',
 'Overdose may cause somnolence, tachycardia and headache in adults; extrapyramidal signs and palpitations have been reported in children. Seek urgent medical advice after suspected overdose.',
 'Hypersensitivity or idiosyncrasy to loratadine or any component of the formulation.',
 'The manufacturer reports no potentiating effect with alcohol in psychomotor-performance studies. Review other medicines and patient-specific factors with a pharmacist or prescriber.',
 'verified',
 '[
  {"title":"Square Pharmaceuticals — Loratin product information","url":"https://www.squarepharma.com.bd/product-details.php?pid=34","scope":"Official manufacturer confirms Loratin 10 mg tablet, indications and age-specific dosage guidance."},
  {"title":"Square Pharmaceuticals — Loratin prescribing information","url":"https://www.squarepharma.com.bd/downloads/Loratin.pdf","scope":"Official manufacturer leaflet confirms each Loratin tablet contains Loratadine USP 10 mg and provides indications, pharmacology, dosage, contraindications, adverse effects, pregnancy/lactation and storage information."}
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
 'brand-loratadine-loratin-10-tablet','gen-loratadine',
 'লোরাটিন','Loratin','স্কয়ার ফার্মাসিউটিক্যালস পিএলসি','Square Pharmaceuticals PLC',
 'Tablet','10 mg','verified',
 '[
  {"title":"Square Pharmaceuticals — Loratin product information","url":"https://www.squarepharma.com.bd/product-details.php?pid=34","scope":"Official manufacturer confirms Loratin 10 mg tablet, Loratadine and manufacturer."},
  {"title":"Square Pharmaceuticals — Loratin prescribing information","url":"https://www.squarepharma.com.bd/downloads/Loratin.pdf","scope":"Official manufacturer leaflet confirms each tablet contains Loratadine USP 10 mg."}
 ]',
 '2026-12-06','["লোরাটিন"]','["Loratin"]','["loratin","loratin-10"]',
 '[{"name":"Loratadine","strength":"10 mg"}]','human','not_checked',
 'DGDA DAR নম্বরের সঙ্গে নির্দিষ্ট পণ্য-মিল এখনো আলাদাভাবে যাচাই করা হয়নি।',
 3.01,'BDT','MediSondhan editorial verification record; reference price last checked 2026-12-06, confirm with pharmacy.',
 '100 tablets (10 x 10)',301.00,'2026-12-06',
 'guideline-loratadine-10-tablet'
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
 'system-curation','publish_verified_loratadine_loratin_10mg_tablet','medicine_brand',
 'loratadine-10mg-tablet-batch-0100',
 '{"published":["Loratin 10 mg Tablet"],"product_identity_basis":"Square official product page and prescribing information + independent MedEx exact product and MIMS brand listing","clinical_guideline":"guideline-loratadine-10-tablet","dgda_registry_match":"not_checked","price_date":"2026-12-06","date":"2026-12-06"}'
);
