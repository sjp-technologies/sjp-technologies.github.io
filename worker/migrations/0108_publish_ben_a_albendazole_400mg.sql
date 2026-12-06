-- 0108: publish Ben-A 400 mg chewable tablet after exact manufacturer and
-- independent product-level corroboration.
INSERT OR IGNORE INTO medicine_clinical_guidelines (
 id,medicine_id,active_ingredients_json,strength,dosage_form,
 adult_dose_en,child_dose_en,pregnancy_category,pregnancy_note_en,
 mechanism_of_action_en,effectiveness_en,approved_uses_en,therapeutic_class_en,
 indications_en,side_effects_en,cautions_en,warnings_en,contraindications_en,
 interactions_en,guideline_status,source_refs_json,last_verified_at
) VALUES (
 'guideline-albendazole-400-chewable','gen-albendazole',
 '[{"name":"Albendazole","strength":"400 mg"}]','400 mg','Chewable Tablet',
 'For common intestinal helminth infections in adults, the ACME Ben-A product information lists 400 mg as a single dose. For strongyloidiasis or taeniasis, 400 mg once daily for 3 consecutive days; for giardiasis, 400 mg once daily for 5 days. For echinococcosis, treatment is specialist-supervised: patients over 60 kg receive 400 mg twice daily with meals for 28 days; those under 60 kg receive 15 mg/kg/day in two divided doses (maximum 800 mg/day), with treatment cycles and drug-free intervals as directed. Do not self-diagnose or self-treat persistent parasitic disease.',
 'The ACME information lists a single 200 mg dose for children aged 1–2 years (half of a 400 mg tablet or 5 ml of 200 mg/5 ml suspension); for children over 2 years, 400 mg as a single dose for common intestinal worms. Children under 1 year are not recommended. The chewable tablet should only be used when the child can safely chew it; use an age-appropriate formulation and clinician guidance.',
 'C',
 'Albendazole should be avoided during pregnancy unless a clinician determines that treatment is essential and the benefit outweighs risk. Pregnancy should be excluded before prolonged or high-dose treatment. Breastfeeding use requires clinician assessment. Do not self-administer during pregnancy or while breastfeeding.',
 'Albendazole is a benzimidazole anthelmintic. It binds parasite beta-tubulin and inhibits microtubule polymerization and glucose uptake, leading to energy depletion and death of susceptible worms, eggs and larvae.',
 'Has vermicidal, ovicidal and larvicidal activity against susceptible intestinal and tissue parasites. Absorption is low after a single intestinal dose but increases with fatty food during systemic treatment such as echinococcosis.',
 'Single or mixed intestinal helminth infestations including hookworm, roundworm, threadworm, whipworm and tapeworm; selected Strongyloides and Giardia infections; and specialist treatment of hydatid disease/echinococcosis, as described by the manufacturer.',
 'Benzimidazole anthelmintic.',
 'Intestinal nematode and selected cestode infections; strongyloidiasis, taeniasis and giardiasis; hydatid disease/echinococcosis under specialist supervision.',
 'Short-course treatment may cause abdominal pain, nausea, vomiting, headache or dizziness. With prolonged/high-dose treatment, elevated liver enzymes, leukopenia, bone-marrow suppression or other serious adverse effects may occur.',
 'For prolonged or high-dose treatment, monitor liver-function tests and blood counts before treatment and periodically during therapy. In neurocysticercosis, retinal examination and appropriate management of seizures or raised intracranial pressure may be required before treatment. Take with food for systemic hydatid-disease regimens as directed.',
 'Do not use unsupervised for suspected tissue infection, hydatid disease or neurocysticercosis. Exclude pregnancy before prolonged/high-dose therapy. Stop and seek medical review for jaundice, unusual bruising, fever, sore throat or severe abdominal symptoms during prolonged treatment.',
 'Known hypersensitivity to albendazole or other benzimidazoles. Avoid use during pregnancy unless a specialist determines that the benefit outweighs risk. Children under 1 year are not recommended by the reviewed product information.',
 'Dexamethasone, praziquantel and cimetidine may increase albendazole-sulfoxide exposure. Theophylline levels may require monitoring. Review concomitant medicines with a prescriber, especially during prolonged/high-dose treatment.',
 'verified',
 '[
  {"title":"The ACME Laboratories — Ben-A product information","url":"https://www.acmeglobal.com/products/pharmaceuticals/brand/ben-a/","scope":"Official manufacturer confirms Ben-A 400 chewable tablet, Albendazole USP 400 mg, indications and age-specific dosage."},
  {"title":"The ACME Laboratories — Ben-A prescribing leaflet","url":"https://www.acmeglobal.com/wp-content/uploads/2024/10/Ben-A.pdf","scope":"Official manufacturer confirms each chewable tablet contains Albendazole USP 400 mg and provides dosage, indications, precautions and pack details."}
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
 'brand-albendazole-ben-a-400-chewable','gen-albendazole',
 'বেন-এ','Ben-A','একমি ল্যাবরেটরিজ লিমিটেড','The ACME Laboratories Ltd.',
 'Chewable Tablet','400 mg','verified',
 '[
  {"title":"The ACME Laboratories — Ben-A product information","url":"https://www.acmeglobal.com/products/pharmaceuticals/brand/ben-a/","scope":"Official manufacturer confirms Ben-A 400 mg chewable tablet contains Albendazole USP 400 mg."},
  {"title":"The ACME Laboratories — Ben-A prescribing leaflet","url":"https://www.acmeglobal.com/wp-content/uploads/2024/10/Ben-A.pdf","scope":"Official manufacturer confirms composition and chewable tablet presentation."}
 ]',
 '2026-12-06','["বেন-এ"]','["Ben-A"]','["ben-a","bena","ben-a-400"]',
 '[{"name":"Albendazole","strength":"400 mg"}]','human','not_checked',
 'DGDA DAR নম্বরের সঙ্গে নির্দিষ্ট পণ্য-মিল এখনো আলাদাভাবে যাচাই করা হয়নি।',
 5.01,'BDT','MediSondhan editorial verification record; reference price last checked 2026-12-06, confirm with pharmacy.',
 '25 chewable tablets (25 x 1)',125.25,'2026-12-06',
 'guideline-albendazole-400-chewable'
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
 'system-curation','publish_verified_albendazole_ben_a_400mg_chewable','medicine_brand',
 'albendazole-400mg-chewable-batch-0108',
 '{"published":["Ben-A 400 mg Chewable Tablet"],"product_identity_basis":"ACME official product page and prescribing leaflet + independent MedEx exact product, MIMS brand and DIMS corroboration","clinical_guideline":"guideline-albendazole-400-chewable","safety":"pregnancy/age restrictions and prolonged-course monitoring included","dgda_registry_match":"not_checked","price_date":"2026-12-06","date":"2026-12-06"}'
);
