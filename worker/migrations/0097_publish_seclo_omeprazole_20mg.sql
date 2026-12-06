-- 0097: publish Seclo 20 mg enteric-coated capsule after manufacturer and
-- independent product-identity corroboration. Only official manufacturer sources
-- are exposed in the public product record; third-party cross-checks remain internal.
INSERT OR IGNORE INTO medicine_clinical_guidelines (
 id,medicine_id,active_ingredients_json,strength,dosage_form,
 adult_dose_en,child_dose_en,pregnancy_category,pregnancy_note_en,
 mechanism_of_action_en,effectiveness_en,approved_uses_en,therapeutic_class_en,
 indications_en,side_effects_en,cautions_en,warnings_en,contraindications_en,
 interactions_en,guideline_status,source_refs_json,last_verified_at
) VALUES (
 'guideline-omeprazole-20-ec-capsule','gen-omeprazole',
 '[{"name":"Omeprazole","strength":"20 mg"}]','20 mg','Capsule (Enteric Coated)',
 'The Square Seclo product information lists 20 mg once daily for many gastric/duodenal ulcer and reflux indications, commonly for 4–8 weeks depending on diagnosis and response. For Helicobacter pylori eradication, the leaflet describes omeprazole 20 mg twice daily as part of a clinician-selected combination with antibiotics for 7–14 days. Other conditions, including Zollinger–Ellison syndrome, require individualized specialist dosing. Take before meals as directed by the product information. Do not use these regimens to self-treat undiagnosed symptoms.',
 'The Square product information describes use in children over 1 year for GERD/acid-related disorders: age over 1 year and weight 10–20 kg, 10 mg once daily, increasing to 20 mg if needed; age over 2 years and weight over 20 kg, 20 mg once daily, increasing to 40 mg if needed. The 20 mg capsule may not be suitable for every child; age, weight, diagnosis and formulation must be assessed by a clinician.',
 'C',
 'MIMS Bangladesh lists pregnancy category C. The Square manufacturer leaflet cites prospective epidemiological studies showing no adverse pregnancy or fetal/newborn effects and states omeprazole can be used during pregnancy; it also notes omeprazole is excreted in breast milk but is unlikely to affect the child at therapeutic doses. Because these sources express different levels of caution, pregnancy or breastfeeding use should be decided with a qualified clinician; do not interpret the category as proof of safety.',
 'Omeprazole is a substituted benzimidazole proton-pump inhibitor. It suppresses gastric acid secretion by inhibiting the hydrogen-potassium ATPase (H+/K+ ATPase) enzyme system in gastric parietal cells.',
 'Reduces gastric acid secretion and supports healing of acid-related injury in the stomach and oesophagus. Clinical benefit depends on the underlying diagnosis and appropriate duration.',
 'Gastroesophageal reflux disease including reflux oesophagitis, acid reflux disease, duodenal and benign gastric ulcers, Helicobacter pylori eradication regimens in peptic ulcer disease, prophylaxis of acid aspiration, Zollinger–Ellison syndrome, and NSAID-associated gastric or duodenal ulcers/erosions, as stated in the manufacturer product information.',
 'Substituted benzimidazole; proton-pump inhibitor (PPI); antiulcer agent.',
 'GERD and reflux oesophagitis; acid reflux disease; gastric and duodenal ulcers; H. pylori-associated peptic ulcer as part of combination therapy; NSAID-associated ulcers/erosions; acid aspiration prophylaxis; Zollinger–Ellison syndrome.',
 'Possible adverse effects reported in the manufacturer information include nausea, diarrhoea, abdominal colic, paraesthesia, dizziness and headache. Symptoms are generally described as mild and transient. Seek clinical review for persistent or severe symptoms.',
 'If gastric ulcer is suspected, malignancy should be excluded before starting treatment because symptom relief may delay diagnosis. Dose adjustment may be required in hepatic impairment; the manufacturer leaflet notes 10–20 mg daily may be sufficient. Renal impairment and older age do not require adjustment according to the reviewed leaflet.',
 'Symptom improvement does not rule out gastric malignancy. Use only for an appropriate indication and duration. H. pylori treatment requires the prescribed antibiotic combination; omeprazole alone does not eradicate the infection.',
 'The reviewed Square manufacturer information states there are no known specific contraindications. Do not use if there is known hypersensitivity to omeprazole or any product component; consult the current package leaflet.',
 'Omeprazole may delay elimination of diazepam, phenytoin and warfarin; monitoring and possible dose adjustment may be required. Reduced intragastric acidity may reduce ketoconazole absorption. Digoxin bioavailability may increase. Clarithromycin and omeprazole plasma concentrations may increase when co-administered. Review all medicines with a pharmacist or prescriber.',
 'verified',
 '[
  {"title":"Square Pharmaceuticals — Seclo product information","url":"https://www.squarepharma.com.bd/product-details.php?pid=10","scope":"Official manufacturer product page confirms Omeprazole Seclo capsule/tablet, indications, and pack presentation."},
  {"title":"Square Pharmaceuticals — Seclo prescribing information","url":"https://www.squarepharma.com.bd/downloads/1616994208_pdoc_Seclo.pdf","scope":"Official manufacturer leaflet confirms Omeprazole BP 20 mg enteric-coated granules per capsule, clinical information, dosing, pregnancy/lactation, adverse effects and interactions."}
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
 'brand-omeprazole-seclo-20-ec-capsule','gen-omeprazole',
 'সেকলো','Seclo','স্কয়ার ফার্মাসিউটিক্যালস পিএলসি','Square Pharmaceuticals PLC',
 'Capsule (Enteric Coated)','20 mg','verified',
 '[
  {"title":"Square Pharmaceuticals — Seclo product information","url":"https://www.squarepharma.com.bd/product-details.php?pid=10","scope":"Official manufacturer product page confirms Seclo 20 capsule, Omeprazole and manufacturer."},
  {"title":"Square Pharmaceuticals — Seclo prescribing information","url":"https://www.squarepharma.com.bd/downloads/1616994208_pdoc_Seclo.pdf","scope":"Official manufacturer leaflet confirms each Seclo 20 capsule contains Omeprazole BP 20 mg as enteric-coated granules."}
 ]',
 '2026-12-06','["সেকলো"]','["Seclo"]','["seclo","seklo"]',
 '[{"name":"Omeprazole","strength":"20 mg"}]','human','not_checked',
 'DGDA DAR নম্বরের সঙ্গে নির্দিষ্ট পণ্য-মিল এখনো আলাদাভাবে যাচাই করা হয়নি।',
 6.00,'BDT','MediSondhan editorial verification record; reference price last checked 2026-12-06, confirm with pharmacy.',
 '120 capsules (12 x 10)',720.00,'2026-12-06',
 'guideline-omeprazole-20-ec-capsule'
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
 'system-curation','publish_verified_omeprazole_seclo_20mg_capsule','medicine_brand',
 'omeprazole-20mg-ec-capsule-batch-0097',
 '{"published":["Seclo 20 mg Enteric-Coated Capsule"],"product_identity_basis":"Square manufacturer product information + independent MedEx exact product listing; MIMS brand-level corroboration","clinical_guideline":"guideline-omeprazole-20-ec-capsule","dgda_registry_match":"not_checked","price_date":"2026-12-06","date":"2026-12-06"}'
);
