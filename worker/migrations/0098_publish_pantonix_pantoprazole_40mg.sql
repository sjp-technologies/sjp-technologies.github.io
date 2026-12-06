-- 0098: publish Pantonix 40 mg delayed-release/enteric-coated tablet.
-- Exact identity is confirmed by Incepta's official product page and independently
-- cross-checked against MedEx and MIMS. Public source links remain manufacturer-only.
INSERT OR IGNORE INTO medicine_clinical_guidelines (
 id,medicine_id,active_ingredients_json,strength,dosage_form,
 adult_dose_en,child_dose_en,pregnancy_category,pregnancy_note_en,
 mechanism_of_action_en,effectiveness_en,approved_uses_en,therapeutic_class_en,
 indications_en,side_effects_en,cautions_en,warnings_en,contraindications_en,
 interactions_en,guideline_status,source_refs_json,last_verified_at
) VALUES (
 'guideline-pantoprazole-40-ec-tablet','gen-pantoprazole',
 '[{"name":"Pantoprazole","strength":"40 mg"}]','40 mg','Tablet (Enteric Coated)',
 'The Incepta Pantonix product information lists 40 mg once daily before breakfast for adults, with treatment duration generally 2–8 weeks depending on diagnosis. The leaflet gives 2–4 weeks for duodenal ulcer, 4–8 weeks for gastric ulcer and reflux oesophagitis, and 40 mg twice daily with appropriate antibiotics for one week for H. pylori eradication. Zollinger–Ellison syndrome requires individualized specialist dosing. Use the lowest effective dose for the shortest appropriate duration; these are label references, not self-treatment instructions.',
 'The Incepta product information states that data are not available for administration of pantoprazole to neonates and children. Do not infer a paediatric dose from the adult tablet strength; paediatric use and formulation must be determined by a qualified clinician.',
 'B',
 'MIMS Bangladesh lists US FDA pregnancy category B. Incepta states animal studies did not find fetal risk, but pregnancy use should still be assessed by a clinician against the expected benefit and available human evidence. The reviewed Incepta page does not provide a specific lactation recommendation; consult a clinician before use while breastfeeding.',
 'Pantoprazole is a substituted benzimidazole proton-pump inhibitor. It suppresses the final step in gastric acid production by binding to the H+/K+-ATPase enzyme system on gastric parietal cells, inhibiting basal and stimulated acid secretion.',
 'Reduces gastric acid secretion for healing and symptom control in acid-related gastrointestinal disorders. The clinical response and duration depend on the diagnosis and patient factors.',
 'Peptic ulcer disease, gastroesophageal reflux disease, ulcers resistant to H2-receptor antagonists, NSAID-induced ulcers, H. pylori eradication in combination with antibiotics, Zollinger–Ellison syndrome, and prophylaxis for acid aspiration during anaesthesia, as listed by the manufacturer.',
 'Substituted benzimidazole; proton-pump inhibitor (PPI).',
 'Gastric and duodenal ulcer disease, GERD/reflux oesophagitis, NSAID-associated ulceration, H. pylori-associated peptic ulcer as part of combination therapy, hypersecretory conditions including Zollinger–Ellison syndrome, and peri-anaesthetic acid aspiration prophylaxis.',
 'Commonly reported effects include headache and diarrhoea. Other reported effects include abdominal pain, dizziness, nausea, epigastric discomfort, flatulence, peripheral oedema, skin rash and pruritus.',
 'Swallow delayed-release tablets whole; do not split, chew or crush. Review the need for ongoing therapy periodically. Use caution in patients with persistent or alarm gastrointestinal symptoms and investigate the underlying cause.',
 'Do not delay assessment of gastrointestinal bleeding, unexplained weight loss, persistent vomiting, difficulty swallowing or suspected malignancy. H. pylori eradication requires an appropriate antibiotic regimen; pantoprazole alone does not eradicate the infection.',
 'Known hypersensitivity to pantoprazole or any component of the formulation.',
 'The reviewed Incepta product information reports no significant interaction signal in clinical studies. A prescriber or pharmacist should still review the complete medication list, particularly when starting combination H. pylori treatment or long-term acid suppression.',
 'verified',
 '[
  {"title":"Incepta Pharmaceuticals — Pantonix product information","url":"https://inceptapharma.com/product-details.php?pid=832","scope":"Official manufacturer confirms Pantonix 40 delayed-release tablet contains pantoprazole equivalent to 40 mg and provides indications, adult dosing, warnings, adverse effects, pregnancy/children information and pack size."}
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
 'brand-pantoprazole-pantonix-40-ec-tablet','gen-pantoprazole',
 'প্যান্টোনিক্স','Pantonix','ইনসেপ্টা ফার্মাসিউটিক্যালস লিমিটেড','Incepta Pharmaceuticals Ltd.',
 'Tablet (Enteric Coated)','40 mg','verified',
 '[
  {"title":"Incepta Pharmaceuticals — Pantonix product information","url":"https://inceptapharma.com/product-details.php?pid=832","scope":"Official manufacturer confirms Pantonix 40 delayed-release tablet; each tablet contains Pantoprazole Sodium Sesquihydrate USP equivalent to Pantoprazole 40 mg."}
 ]',
 '2026-12-06','["প্যান্টোনিক্স"]','["Pantonix"]','["pantonix","pantoniks"]',
 '[{"name":"Pantoprazole","strength":"40 mg"}]','human','not_checked',
 'DGDA DAR নম্বরের সঙ্গে নির্দিষ্ট পণ্য-মিল এখনো আলাদাভাবে যাচাই করা হয়নি।',
 10.00,'BDT','MediSondhan editorial verification record; reference price last checked 2026-12-06, confirm with pharmacy.',
 '98 tablets (7 x 14)',980.00,'2026-12-06',
 'guideline-pantoprazole-40-ec-tablet'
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
 'system-curation','publish_verified_pantoprazole_pantonix_40mg_tablet','medicine_brand',
 'pantoprazole-40mg-ec-tablet-batch-0098',
 '{"published":["Pantonix 40 mg Enteric-Coated Tablet"],"product_identity_basis":"Incepta official product page + independent MedEx exact product listing and MIMS brand listing","clinical_guideline":"guideline-pantoprazole-40-ec-tablet","dgda_registry_match":"not_checked","price_date":"2026-12-06","date":"2026-12-06"}'
);
