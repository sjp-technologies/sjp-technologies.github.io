-- 0107: publish Doxy-A 100 mg capsule after exact manufacturer and
-- independent product-level corroboration. Public source links remain manufacturer-only.
INSERT OR IGNORE INTO medicine_clinical_guidelines (
 id,medicine_id,active_ingredients_json,strength,dosage_form,
 adult_dose_en,child_dose_en,pregnancy_category,pregnancy_note_en,
 mechanism_of_action_en,effectiveness_en,approved_uses_en,therapeutic_class_en,
 indications_en,side_effects_en,cautions_en,warnings_en,contraindications_en,
 interactions_en,guideline_status,source_refs_json,last_verified_at
) VALUES (
 'guideline-doxycycline-100-capsule','gen-doxycycline',
 '[{"name":"Doxycycline","strength":"100 mg"}]','100 mg','Capsule',
 'The ACME Doxy-A product information describes 200 mg on the first day (as one 200 mg dose or 100 mg twice daily), followed by 100 mg once daily for susceptible infections. In severe infections, the initial 200 mg daily dose may be continued. The appropriate regimen and duration vary by infection and local resistance patterns; a registered prescriber must select the treatment. Do not use leftover antibiotics or stop early without clinical advice.',
 'Doxycycline is contraindicated in children under 8 years in the reviewed product information because of effects on developing teeth and bone. In children aged 8 years and older, use only when a clinician determines it is appropriate and selects a weight- and infection-specific regimen. The 100 mg capsule may not be suitable for every child.',
 'D',
 'Doxycycline should be avoided during pregnancy because tetracyclines may affect fetal bone growth and tooth development. Doxycycline enters breast milk; the reviewed product information advises against breastfeeding during treatment. Pregnancy or breastfeeding use requires specialist review; do not self-medicate.',
 'Doxycycline is a tetracycline antibiotic that enters susceptible bacterial cells and binds to the 30S ribosomal subunit, inhibiting bacterial protein synthesis. It is primarily bacteriostatic.',
 'Treats infections caused by susceptible organisms. It has activity against a range of Gram-positive and Gram-negative bacteria, atypical organisms, rickettsiae and spirochetes; susceptibility varies and must guide use.',
 'Respiratory, gastrointestinal, chlamydial and other infections caused by susceptible organisms; selected sexually transmitted infections, rickettsial infections and acne, as specified in the manufacturer product information and current treatment guidance.',
 'Tetracycline group antibiotic; broad-spectrum bacteriostatic antibacterial.',
 'Susceptible respiratory tract infections; selected gastrointestinal infections; chlamydial and other sexually transmitted infections; rickettsial and spirochetal infections; and acne, only when clinically appropriate and supported by susceptibility/treatment guidance.',
 'Possible adverse effects include nausea, vomiting, diarrhoea, anorexia, oesophageal irritation or ulceration, skin rash, photosensitivity and overgrowth of non-susceptible organisms. Rare blood or severe skin reactions may occur.',
 'Swallow capsules whole with plenty of water while sitting or standing, preferably with food if gastric irritation occurs; do not lie down immediately after taking. Avoid excessive sunlight/UV exposure and use sun protection. Separate administration from antacids or supplements containing calcium, magnesium, aluminium or iron.',
 'Tetracyclines during tooth development (the last half of pregnancy, infancy and childhood up to 8 years) may cause permanent tooth discolouration and affect bone growth. Antibiotic use without a susceptible bacterial indication promotes resistance. Seek care for severe diarrhoea, allergic reaction, painful swallowing or severe skin reaction.',
 'Hypersensitivity to doxycycline or other tetracyclines; children under 8 years; pregnancy; and lactation, as stated in the reviewed product information. Avoid concurrent methoxyflurane.',
 'Absorption is reduced by antacids containing aluminium, calcium or magnesium, iron preparations and bismuth salts. Barbiturates, carbamazepine and phenytoin may shorten doxycycline half-life. Oral anticoagulant effects may increase and dose adjustment may be needed. Tetracyclines may reduce the effectiveness of oral contraceptives and should generally not be combined with penicillins unless specifically directed.',
 'verified',
 '[
  {"title":"The ACME Laboratories — Doxy-A product information","url":"https://www.acmeglobal.com/products/pharmaceuticals/brand/doxy-a/","scope":"Official manufacturer confirms Doxy-A capsule contains Doxycycline Hydrochloride BP equivalent to Doxycycline 100 mg and provides indications and adult dosage."}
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
 'brand-doxycycline-doxy-a-100-capsule','gen-doxycycline',
 'ডক্সি-এ','Doxy-A','একমি ল্যাবরেটরিজ লিমিটেড','The ACME Laboratories Ltd.',
 'Capsule','100 mg','verified',
 '[
  {"title":"The ACME Laboratories — Doxy-A product information","url":"https://www.acmeglobal.com/products/pharmaceuticals/brand/doxy-a/","scope":"Official manufacturer confirms Doxy-A 100 mg capsule contains Doxycycline Hydrochloride BP equivalent to Doxycycline 100 mg."}
 ]',
 '2026-12-06','["ডক্সি-এ"]','["Doxy-A"]','["doxy-a","doxia","doksi-a"]',
 '[{"name":"Doxycycline","strength":"100 mg"}]','human','not_checked',
 'DGDA DAR নম্বরের সঙ্গে নির্দিষ্ট পণ্য-মিল এখনো আলাদাভাবে যাচাই করা হয়নি।',
 2.20,'BDT','MediSondhan editorial verification record; reference price last checked 2026-12-06, confirm with pharmacy.',
 '100 capsules (10 x 10)',220.00,'2026-12-06',
 'guideline-doxycycline-100-capsule'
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
 'system-curation','publish_verified_doxycycline_doxy_a_100mg_capsule','medicine_brand',
 'doxycycline-100mg-capsule-batch-0107',
 '{"published":["Doxy-A 100 mg Capsule"],"product_identity_basis":"ACME official product page + independent MedEx exact product and MIMS brand monograph","clinical_guideline":"guideline-doxycycline-100-capsule","safety":"prescription antibiotic; pregnancy/lactation and under-8 restrictions included","dgda_registry_match":"not_checked","price_date":"2026-12-06","date":"2026-12-06"}'
);
