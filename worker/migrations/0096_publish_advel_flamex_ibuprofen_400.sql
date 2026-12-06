-- 0096: publish individually corroborated Ibuprofen 400 mg tablets.
-- Both products are confirmed by the respective manufacturer's own product information
-- and an independent exact-product listing. DGDA DAR matching remains not_checked.
INSERT OR IGNORE INTO medicine_clinical_guidelines (
 id,medicine_id,active_ingredients_json,strength,dosage_form,
 adult_dose_en,child_dose_en,pregnancy_category,pregnancy_note_en,
 mechanism_of_action_en,effectiveness_en,approved_uses_en,therapeutic_class_en,
 indications_en,side_effects_en,cautions_en,warnings_en,contraindications_en,
 interactions_en,guideline_status,source_refs_json,last_verified_at
) VALUES (
 'guideline-ibuprofen-400-tablet','gen-ibuprofen',
 '[{"name":"Ibuprofen","strength":"400 mg"}]','400 mg','Tablet',
 'Manufacturer product information describes oral adult regimens in divided doses, commonly 1,200–1,800 mg/day for inflammatory conditions, with a maximum of 2,400 mg/day in the reviewed ACI/Opsonin monographs. For short-term mild pain or fever, the reviewed Advel monograph gives lower limits for some uses. The appropriate dose depends on indication, age, weight, kidney function, other medicines and the specific product label. This is reference information, not an instruction to self-medicate.',
 'Children require weight- and age-specific dosing and an appropriate formulation. The reviewed manufacturer monographs describe 20–30 mg/kg/day in divided doses for fever/pain and up to 30–40 mg/kg/day for juvenile inflammatory arthritis under medical supervision; product-specific maximums and age limits differ. A 400 mg tablet is not suitable for every child. A clinician must select the dose and formulation.',
 'Not classified',
 'The reviewed manufacturer information advises avoiding ibuprofen during pregnancy if possible; MedEx states it should not be used in the last trimester and should be used in the first or second trimester only if clearly necessary. Pregnancy decisions require a clinician. Ibuprofen enters breast milk in very low concentrations in the reviewed information; discuss use during breastfeeding with a healthcare professional.',
 'Ibuprofen is a non-steroidal anti-inflammatory drug (NSAID) that inhibits cyclo-oxygenase enzymes and reduces prostaglandin synthesis, producing analgesic, antipyretic and anti-inflammatory effects.',
 'Provides relief of mild to moderate pain and fever and reduces inflammation in responsive musculoskeletal and rheumatic conditions. Benefit and risk depend on the diagnosis and patient factors.',
 'Short-term relief of mild to moderate pain and fever, including dental, menstrual, musculoskeletal and inflammatory pain; product information also lists osteoarthritis, rheumatoid arthritis and juvenile inflammatory arthritis.',
 'Propionic-acid derivative; non-steroidal anti-inflammatory drug (NSAID).',
 'Pain and fever, primary dysmenorrhoea, osteoarthritis, rheumatoid arthritis and other inflammatory or musculoskeletal conditions as specified in the individual product information.',
 'Possible adverse effects include dyspepsia, abdominal discomfort, nausea, vomiting, diarrhoea, headache, dizziness and skin rash. Serious gastrointestinal ulceration, bleeding or perforation, kidney injury, fluid retention, cardiovascular events and severe hypersensitivity can occur.',
 'Use the lowest effective dose for the shortest duration. Use caution in people with peptic ulcer history, gastrointestinal bleeding, asthma or NSAID sensitivity, dehydration, kidney or liver impairment, cardiovascular disease, hypertension, older age or bleeding disorders.',
 'Do not combine with another NSAID unless specifically directed. Seek urgent care for black stools, vomiting blood, breathing difficulty, facial swelling, severe rash, chest pain or markedly reduced urine. Avoid use in late pregnancy. This record is not a substitute for the product leaflet or a prescriber.',
 'Hypersensitivity to ibuprofen or other NSAIDs; active or recurrent peptic ulcer or gastrointestinal bleeding/perforation; previous NSAID-related gastrointestinal bleeding; severe renal, hepatic or heart failure; active bleeding; and third-trimester pregnancy. Refer to the specific product leaflet for its full contraindication list.',
 'Bleeding risk may increase with anticoagulants, antiplatelet agents, corticosteroids and other medicines that cause gastrointestinal ulceration. Interactions may occur with aspirin/other NSAIDs, ACE inhibitors, diuretics, lithium, methotrexate, ciclosporin, tacrolimus and some antibiotics. A pharmacist or prescriber should review the full medication list.',
 'verified',
 '[
  {"title":"ACI — Flamex Ibuprofen product information","url":"https://www.aci-bd.com/Generic/Ibuprofen.pdf","scope":"Manufacturer confirms Ibuprofen BP 400 mg tablet, dosage, warnings, pregnancy/lactation, contraindications and interactions."},
  {"title":"Opsonin Pharma — Advel product information","url":"https://www.opsonin-pharma.com/uploads/pdf/pdf_1761047825.pdf","scope":"Manufacturer confirms Ibuprofen BP 400 mg tablet and product-specific clinical information."},
  {"title":"MedEx — Ibuprofen oral brand list","url":"https://medex.com.bd/generics/593/ibuprofen-oral/brand-names","scope":"Independent product-level corroboration of Advel 400 mg tablet and Flamex 400 mg tablet, manufacturers, forms and strengths."}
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
) VALUES
(
 'brand-ibuprofen-advel-400-tablet','gen-ibuprofen','এডভেল','Advel','অপসোনিন ফার্মা লিমিটেড','Opsonin Pharma Limited',
 'Tablet','400 mg','verified',
 '[
  {"title":"Opsonin Pharma — Advel product information","url":"https://www.opsonin-pharma.com/uploads/pdf/pdf_1761047825.pdf","scope":"Manufacturer confirms Advel 400 mg tablet; each tablet contains Ibuprofen BP 400 mg."},
  {"title":"MedEx — Advel 400 mg Tablet","url":"https://medex.com.bd/brands/11262/advel-400-mg-tablet/en","scope":"Independent exact product match: Ibuprofen 400 mg tablet, Opsonin Pharma Ltd.; listed unit price BDT 1.43 and 100-tablet pack BDT 143."},
  {"title":"MIMS Bangladesh — Advel","url":"https://www.mimsbangladesh.com/brands/advel","scope":"Independent brand monograph confirms Advel is an Ibuprofen brand by Opsonin Pharma Ltd.; tablet strength corroborated by manufacturer and MedEx."}
 ]',
 '2026-12-06','["এডভেল"]','["Advel"]','["advel","edvel"]',
 '[{"name":"Ibuprofen","strength":"400 mg"}]','human','not_checked',
 'DGDA DAR নম্বরের সঙ্গে নির্দিষ্ট পণ্য-মিল এখনো আলাদাভাবে যাচাই করা হয়নি।',
 1.43,'BDT','MedEx Bangladesh listing; confirm current retail price with pharmacy.',
 '100 tablets (10 x 10)',143.00,'2026-12-06',
 'guideline-ibuprofen-400-tablet'
),
(
 'brand-ibuprofen-flamex-400-tablet','gen-ibuprofen','ফ্লামেক্স','Flamex','এসিআই লিমিটেড','ACI Limited',
 'Tablet','400 mg','verified',
 '[
  {"title":"ACI — Flamex Ibuprofen product information","url":"https://www.aci-bd.com/Generic/Ibuprofen.pdf","scope":"Manufacturer confirms Flamex 400 mg film-coated tablet; each tablet contains Ibuprofen BP 400 mg."},
  {"title":"MedEx — Ibuprofen oral brand list","url":"https://medex.com.bd/generics/593/ibuprofen-oral/brand-names","scope":"Independent exact product match: Flamex 400 mg tablet, ACI Limited; listed unit price BDT 1.43 and 100-tablet pack BDT 143."},
  {"title":"ACI — Product list","url":"https://www.aci-bd.com/ACIProductList.pdf","scope":"Manufacturer product list identifies Flamex 400 mg tablet as Ibuprofen, 400 mg, tablet form."}
 ]',
 '2026-12-06','["ফ্লামেক্স"]','["Flamex"]','["flamex","flamx"]',
 '[{"name":"Ibuprofen","strength":"400 mg"}]','human','not_checked',
 'DGDA DAR নম্বরের সঙ্গে নির্দিষ্ট পণ্য-মিল এখনো আলাদাভাবে যাচাই করা হয়নি।',
 1.43,'BDT','MedEx Bangladesh listing; confirm current retail price with pharmacy.',
 '100 tablets (10 x 10)',143.00,'2026-12-06',
 'guideline-ibuprofen-400-tablet'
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
 'system-curation','publish_verified_ibuprofen_400mg_tablets','medicine_brand',
 'ibuprofen-400mg-tablet-batch-0096',
 '{"published":["Advel 400 mg Tablet","Flamex 400 mg Tablet"],"product_identity_basis":"manufacturer official product information + MedEx exact product listing","clinical_guideline":"guideline-ibuprofen-400-tablet","dgda_registry_match":"not_checked","date":"2026-12-06"}'
);
