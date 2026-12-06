-- 0105: publish Nexum 20 mg enteric-coated capsule after exact manufacturer
-- and independent product-level corroboration. Public source links remain manufacturer-only.
INSERT OR IGNORE INTO medicine_clinical_guidelines (
 id,medicine_id,active_ingredients_json,strength,dosage_form,
 adult_dose_en,child_dose_en,pregnancy_category,pregnancy_note_en,
 mechanism_of_action_en,effectiveness_en,approved_uses_en,therapeutic_class_en,
 indications_en,side_effects_en,cautions_en,warnings_en,contraindications_en,
 interactions_en,guideline_status,source_refs_json,last_verified_at
) VALUES (
 'guideline-esomeprazole-20-ec-capsule','gen-esomeprazole',
 '[{"name":"Esomeprazole","strength":"20 mg"}]','20 mg','Capsule (Enteric Coated)',
 'The Square Nexum prescribing information lists 20 mg or 40 mg once daily for healing erosive oesophagitis for 4–8 weeks; 20 mg once daily for maintenance; 20 mg once daily for symptomatic GERD for 4 weeks; and 20 mg or 40 mg once daily for prevention of NSAID-associated gastric ulcers for up to 6 months. For H. pylori eradication, the Square leaflet lists esomeprazole 20 mg twice daily with amoxicillin 1,000 mg twice daily and clarithromycin 500 mg twice daily for 10 days. Take the delayed-release capsule at least one hour before meals. Use only as prescribed; do not self-start antibiotic combination therapy.',
 'For patients aged 12 years and older, the Square product information lists 20 mg or 40 mg once daily for short-term GERD treatment for up to 8 weeks. The reviewed Square leaflet does not establish dosing for children under 12 years for this capsule. A clinician must select an age-appropriate formulation and dose.',
 'B',
 'The Square Bengali product guide lists pregnancy category B and advises use during pregnancy only when necessary. Esomeprazole is likely to be excreted in human milk; the manufacturer information advises a decision about stopping nursing or stopping the medicine based on the importance of treatment to the mother. Pregnancy and breastfeeding use require clinician assessment.',
 'Esomeprazole is the S-isomer of omeprazole and a proton-pump inhibitor. It specifically inhibits the gastric parietal-cell H+/K+-ATPase enzyme system, suppressing gastric acid secretion.',
 'Reduces gastric acid secretion to relieve GERD symptoms, heal erosive oesophagitis and reduce risk of selected NSAID-associated ulcers. In H. pylori infection it is used only as part of an appropriate antibiotic combination.',
 'Gastroesophageal reflux disease, healing and maintenance of erosive oesophagitis, symptomatic GERD, risk reduction of NSAID-associated gastric ulcer, and H. pylori eradication as part of triple therapy.',
 'Proton-pump inhibitor (PPI); antiulcer agent.',
 'GERD and erosive oesophagitis; maintenance of healing; symptomatic acid reflux; NSAID-associated gastric ulcer risk reduction; H. pylori-associated ulcer as part of combination therapy.',
 'Reported side effects include headache, diarrhoea and abdominal pain. Other gastrointestinal or skin reactions may occur; seek clinical review for persistent or severe symptoms.',
 'Exclude the possibility of gastric malignancy when gastric ulcer is suspected or before treating dyspepsia, because symptom relief may delay diagnosis. Delayed-release capsules should be taken on an empty stomach at least one hour before meals. Review prolonged treatment and patient-specific risks with a clinician.',
 'Do not use esomeprazole alone to eradicate H. pylori; use only the prescribed antibiotic regimen. Do not delay investigation of alarm symptoms such as gastrointestinal bleeding, unexplained weight loss, persistent vomiting or difficulty swallowing.',
 'Known hypersensitivity to esomeprazole, substituted benzimidazoles or any component of the formulation.',
 'Esomeprazole may reduce absorption of medicines whose bioavailability depends on gastric acidity, including ketoconazole and iron salts; digoxin exposure may increase. It inhibits CYP2C19 and may reduce diazepam clearance. Clarithromycin increases esomeprazole exposure during triple therapy. A pharmacist or prescriber should review the full medication list.',
 'verified',
 '[
  {"title":"Square Pharmaceuticals — Nexum product information","url":"https://squarepharma.com.bd/product-details.php?pid=8","scope":"Official manufacturer confirms Nexum esomeprazole capsule presentations, indications and 20 mg capsule pack presentation."},
  {"title":"Square Pharmaceuticals — Nexum prescribing information","url":"https://www.squarepharma.com.bd/downloads/1609923355_pdoc_Nexum.pdf","scope":"Official manufacturer confirms each Nexum 20 capsule contains enteric-coated pellets of Esomeprazole Magnesium Trihydrate equivalent to Esomeprazole 20 mg; includes adult and paediatric reference doses, indications, pregnancy/lactation, adverse effects and storage."},
  {"title":"Square Pharmaceuticals — Bengali product guide","url":"https://www.squarepharma.com.bd/product_guide/Oshudh%20Nirdeshika_Bangla.pdf","scope":"Official Bengali product guide includes pregnancy category B, pregnancy/lactation caution, indications, dosage and supply presentation."}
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
 'brand-esomeprazole-nexum-20-ec-capsule','gen-esomeprazole',
 'নেক্সাম','Nexum','স্কয়ার ফার্মাসিউটিক্যালস পিএলসি','Square Pharmaceuticals PLC',
 'Capsule (Enteric Coated)','20 mg','verified',
 '[
  {"title":"Square Pharmaceuticals — Nexum product information","url":"https://squarepharma.com.bd/product-details.php?pid=8","scope":"Official manufacturer confirms Nexum 20 capsule and Square Pharmaceuticals PLC as manufacturer."},
  {"title":"Square Pharmaceuticals — Nexum prescribing information","url":"https://www.squarepharma.com.bd/downloads/1609923355_pdoc_Nexum.pdf","scope":"Official manufacturer confirms each Nexum 20 delayed-release capsule contains enteric-coated pellets of Esomeprazole Magnesium Trihydrate equivalent to Esomeprazole 20 mg."}
 ]',
 '2026-12-06','["নেক্সাম"]','["Nexum"]','["nexum","neksum"]',
 '[{"name":"Esomeprazole","strength":"20 mg"}]','human','not_checked',
 'DGDA DAR নম্বরের সঙ্গে নির্দিষ্ট পণ্য-মিল এখনো আলাদাভাবে যাচাই করা হয়নি।',
 7.02,'BDT','MediSondhan editorial verification record; reference price last checked 2026-12-06, confirm with pharmacy.',
 '60 capsules (6 x 10)',421.20,'2026-12-06',
 'guideline-esomeprazole-20-ec-capsule'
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
 'system-curation','publish_verified_esomeprazole_nexum_20mg_capsule','medicine_brand',
 'esomeprazole-20mg-capsule-batch-0105',
 '{"published":["Nexum 20 mg Enteric-Coated Capsule"],"product_identity_basis":"Square official product page and prescribing information + independent MedEx exact product and MIMS brand listing","clinical_guideline":"guideline-esomeprazole-20-ec-capsule","dgda_registry_match":"not_checked","price_date":"2026-12-06","date":"2026-12-06"}'
);
