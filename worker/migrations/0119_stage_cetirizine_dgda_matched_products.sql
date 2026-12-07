-- 0119: enrich three exact Cetirizine 10 mg tablet product records.
-- Official DGDA records match brand, generic, dosage form and manufacturer.
-- Manufacturer product information confirms the 10 mg tablet strength.
-- These products remain pending_review until the shared 15-section clinical
-- monograph is complete under MEDISONDHAN_MEDICINE_CATALOGUE_LOCKED_ROADMAP.md.
-- Product identity / registry match is not itself a publication approval.

-- Cezin 10 Tablet — DAR 238-30-21.
UPDATE medicine_brands
SET brand_name_bn='Cezin',
    brand_name_en='Cezin',
    manufacturer_name_en='Medicon Pharmaceuticals Ltd.',
    dosage_form='Tablet',
    strength='10 mg',
    registration_number='238-30-21',
    regulatory_code=NULL,
    active_ingredients_json='[{"name":"Cetirizine Dihydrochloride","strength":"10 mg"}]',
    product_category='human',
    registry_match_status='matched',
    registry_match_note_bn='DGDA/ADR সরকারি রেকর্ডে Cezin 10 Tablet পাওয়া গেছে; DAR 238-30-21; জেনেরিক Cetirizine Dihydrochloride; প্রস্তুতকারক Medicon Pharmaceuticals Ltd.। Medicon-এর নিজস্ব পণ্যতথ্যে প্রতিটি ট্যাবলেটে Cetirizine Dihydrochloride BP 10 mg নিশ্চিত করা হয়েছে।',
    source_refs_json='[
      {"title":"DGDA/ADR — Cezin 10 Tablet, DAR 238-30-21","url":"https://adr.dgdagov.info/view-medicine/2025","scope":"Official product-level registry match: brand, generic, tablet form, manufacturer and DAR number."},
      {"title":"Medicon Pharmaceuticals — Cezin","url":"https://www.medicon-bd.com/product/77/Cezin","scope":"Manufacturer confirms each Cezin film-coated tablet contains Cetirizine Dihydrochloride BP 10 mg."}
    ]',
    clinical_guideline_id='guideline-cetirizine-10-tablet',
    verification_status='pending_review',
    last_verified_at='2026-12-07',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-cetirizine'
  AND lower(brand_name_en)='cezin'
  AND lower(manufacturer_name_en)='medicon pharmaceuticals ltd.';

INSERT INTO medicine_brands (
 id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,
 dosage_form,strength,registration_number,verification_status,source_refs_json,
 last_verified_at,aliases_bn_json,aliases_en_json,aliases_banglish_json,
 regulatory_code,active_ingredients_json,product_category,source_record_id,
 registry_match_status,registry_match_note_bn,clinical_guideline_id
)
SELECT
 'brand-cetirizine-cezin-10-tablet','gen-cetirizine','Cezin','Cezin',
 'Medicon Pharmaceuticals Ltd.','Tablet','10 mg','238-30-21','pending_review',
 '[{"title":"DGDA/ADR — Cezin 10 Tablet, DAR 238-30-21","url":"https://adr.dgdagov.info/view-medicine/2025","scope":"Official product-level registry match."},{"title":"Medicon Pharmaceuticals — Cezin","url":"https://www.medicon-bd.com/product/77/Cezin","scope":"Manufacturer confirms Cetirizine Dihydrochloride BP 10 mg per tablet."}]',
 '2026-12-07','[]','[]','[]',NULL,
 '[{"name":"Cetirizine Dihydrochloride","strength":"10 mg"}]','human',
 'dgda-adr:2025','matched',
 'DGDA/ADR সরকারি রেকর্ডে Cezin 10 Tablet পাওয়া গেছে; DAR 238-30-21।',
 'guideline-cetirizine-10-tablet'
WHERE NOT EXISTS (
 SELECT 1 FROM medicine_brands
 WHERE medicine_id='gen-cetirizine'
   AND lower(brand_name_en)='cezin'
   AND lower(manufacturer_name_en)='medicon pharmaceuticals ltd.'
   AND lower(dosage_form)='tablet' AND strength='10 mg'
);

-- Arcet 10 mg Tablet — DAR 352-20-21.
UPDATE medicine_brands
SET brand_name_bn='Arcet',
    brand_name_en='Arcet',
    manufacturer_name_en='NIPRO JMI Pharma Limited',
    dosage_form='Tablet',
    strength='10 mg',
    registration_number='352-20-21',
    regulatory_code=NULL,
    active_ingredients_json='[{"name":"Cetirizine Dihydrochloride","strength":"10 mg"}]',
    product_category='human',
    registry_match_status='matched',
    registry_match_note_bn='DGDA/ADR সরকারি রেকর্ডে Arcet Tablet পাওয়া গেছে; DAR 352-20-21; জেনেরিক Cetirizine Dihydrochloride; প্রস্তুতকারক NIPRO JMI Pharma Limited। NIPRO JMI-এর পণ্যতথ্য ও prescribing information-এ Arcet Tablet নিশ্চিত; MIMS/MedEx-এ 10 mg tablet presentation corroborated।',
    source_refs_json='[
      {"title":"DGDA/ADR — Arcet Tablet, DAR 352-20-21","url":"https://adr.dgdagov.info/view-medicine/3948","scope":"Official product-level registry match: brand, generic, tablet form, manufacturer and DAR number."},
      {"title":"NIPRO JMI Pharma — Arcet","url":"https://www.niprojmipharma.com/product-details/24","scope":"Manufacturer confirms Arcet and Cetirizine Dihydrochloride tablet dosage form."},
      {"title":"NIPRO JMI Pharma — Arcet prescribing information","url":"https://www.niprojmipharma.com/product-details/24","scope":"Manufacturer prescribing information for the Arcet product family."}
    ]',
    clinical_guideline_id='guideline-cetirizine-10-tablet',
    verification_status='pending_review',
    last_verified_at='2026-12-07',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-cetirizine'
  AND lower(brand_name_en)='arcet'
  AND lower(manufacturer_name_en)='nipro jmi pharma limited';

INSERT INTO medicine_brands (
 id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,
 dosage_form,strength,registration_number,verification_status,source_refs_json,
 last_verified_at,aliases_bn_json,aliases_en_json,aliases_banglish_json,
 regulatory_code,active_ingredients_json,product_category,source_record_id,
 registry_match_status,registry_match_note_bn,clinical_guideline_id
)
SELECT
 'brand-cetirizine-arcet-10-tablet','gen-cetirizine','Arcet','Arcet',
 'NIPRO JMI Pharma Limited','Tablet','10 mg','352-20-21','pending_review',
 '[{"title":"DGDA/ADR — Arcet Tablet, DAR 352-20-21","url":"https://adr.dgdagov.info/view-medicine/3948","scope":"Official product-level registry match."},{"title":"NIPRO JMI Pharma — Arcet","url":"https://www.niprojmipharma.com/product-details/24","scope":"Manufacturer confirms Arcet and Cetirizine Dihydrochloride tablet dosage form."}]',
 '2026-12-07','[]','[]','[]',NULL,
 '[{"name":"Cetirizine Dihydrochloride","strength":"10 mg"}]','human',
 'dgda-adr:3948','matched',
 'DGDA/ADR সরকারি রেকর্ডে Arcet Tablet পাওয়া গেছে; DAR 352-20-21।',
 'guideline-cetirizine-10-tablet'
WHERE NOT EXISTS (
 SELECT 1 FROM medicine_brands
 WHERE medicine_id='gen-cetirizine'
   AND lower(brand_name_en)='arcet'
   AND lower(manufacturer_name_en)='nipro jmi pharma limited'
   AND lower(dosage_form)='tablet' AND strength='10 mg'
);

-- Rotazin 10 Tablet — DAR 24-51-21.
UPDATE medicine_brands
SET brand_name_bn='Rotazin',
    brand_name_en='Rotazin',
    manufacturer_name_en='National Drug Company Ltd.',
    dosage_form='Tablet',
    strength='10 mg',
    registration_number='24-51-21',
    regulatory_code=NULL,
    active_ingredients_json='[{"name":"Cetirizine Dihydrochloride","strength":"10 mg"}]',
    product_category='human',
    registry_match_status='matched',
    registry_match_note_bn='DGDA/ADR সরকারি রেকর্ডে Rotazin 10 Tablet পাওয়া গেছে; DAR 24-51-21; জেনেরিক Cetirizine Dihydrochloride; প্রস্তুতকারক National Drug Company Ltd.। প্রস্তুতকারকের নিজস্ব product insert-এ প্রতি film-coated tablet-এ Cetirizine Dihydrochloride BP 10 mg নিশ্চিত করা হয়েছে।',
    source_refs_json='[
      {"title":"DGDA/ADR — Rotazin 10 Tablet, DAR 24-51-21","url":"https://adr.dgdagov.info/view-medicine/1948","scope":"Official product-level registry match: brand, generic, tablet form, manufacturer and DAR number."},
      {"title":"National Drug Company — Rotazin product information","url":"https://nationaldrugbd.com/medicine/rotazin/","scope":"Manufacturer identifies Rotazin and its Cetirizine generic."},
      {"title":"National Drug Company — Rotazin product insert","url":"https://nationaldrugbd.com/wp-content/uploads/2024/10/Rotazin-Insert-1.pdf","scope":"Manufacturer confirms each film-coated Rotazin tablet contains Cetirizine Dihydrochloride BP 10 mg."}
    ]',
    clinical_guideline_id='guideline-cetirizine-10-tablet',
    verification_status='pending_review',
    last_verified_at='2026-12-07',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-cetirizine'
  AND lower(brand_name_en)='rotazin'
  AND lower(manufacturer_name_en)='national drug company ltd.';

INSERT INTO medicine_brands (
 id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_en,
 dosage_form,strength,registration_number,verification_status,source_refs_json,
 last_verified_at,aliases_bn_json,aliases_en_json,aliases_banglish_json,
 regulatory_code,active_ingredients_json,product_category,source_record_id,
 registry_match_status,registry_match_note_bn,clinical_guideline_id
)
SELECT
 'brand-cetirizine-rotazin-10-tablet','gen-cetirizine','Rotazin','Rotazin',
 'National Drug Company Ltd.','Tablet','10 mg','24-51-21','pending_review',
 '[{"title":"DGDA/ADR — Rotazin 10 Tablet, DAR 24-51-21","url":"https://adr.dgdagov.info/view-medicine/1948","scope":"Official product-level registry match."},{"title":"National Drug Company — Rotazin product insert","url":"https://nationaldrugbd.com/wp-content/uploads/2024/10/Rotazin-Insert-1.pdf","scope":"Manufacturer confirms Cetirizine Dihydrochloride BP 10 mg per tablet."}]',
 '2026-12-07','[]','[]','[]',NULL,
 '[{"name":"Cetirizine Dihydrochloride","strength":"10 mg"}]','human',
 'dgda-adr:1948','matched',
 'DGDA/ADR সরকারি রেকর্ডে Rotazin 10 Tablet পাওয়া গেছে; DAR 24-51-21।',
 'guideline-cetirizine-10-tablet'
WHERE NOT EXISTS (
 SELECT 1 FROM medicine_brands
 WHERE medicine_id='gen-cetirizine'
   AND lower(brand_name_en)='rotazin'
   AND lower(manufacturer_name_en)='national drug company ltd.'
   AND lower(dosage_form)='tablet' AND strength='10 mg'
);

-- Keep the clinical profile gate explicit: product identity is corroborated,
-- but these products must not appear publicly until the shared monograph is complete.
INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
SELECT 'system-curation','stage_dgda_matched_cetirizine_brand_pending_clinical_profile',
       'medicine_brand', id,
       json_object(
         'brand',brand_name_en,
         'generic','Cetirizine Dihydrochloride',
         'strength',strength,
         'dosage_form',dosage_form,
         'manufacturer',manufacturer_name_en,
         'DAR',registration_number,
         'registry_match_status',registry_match_status,
         'verification_status',verification_status,
         'clinical_guideline_id',clinical_guideline_id,
         'publication_gate','pending until full structured clinical profile review',
         'independent_cross_check','MedEx Bangladesh exact product listing'
       )
FROM medicine_brands
WHERE medicine_id='gen-cetirizine'
  AND brand_name_en IN ('Cezin','Arcet','Rotazin')
  AND strength='10 mg' AND dosage_form='Tablet'
  AND registry_match_status='matched';
