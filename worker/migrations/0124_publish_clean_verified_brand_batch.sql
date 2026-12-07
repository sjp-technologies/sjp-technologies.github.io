-- 0124: publish three clean brand identities with manufacturer + independent catalogue evidence.
-- This is product-identity verification only; no DGDA registration claim is made.
-- Ambiguous DAR collisions and candidates without manufacturer evidence remain pending.

INSERT INTO medicine_brands (
  id, medicine_id, brand_name_bn, brand_name_en,
  manufacturer_name_bn, manufacturer_name_en,
  dosage_form, strength, verification_status,
  source_refs_json, last_verified_at, active_ingredients_json, product_category
)
SELECT
  'brand-metformin-formet-500-tablet', 'gen-metformin',
  'ফরমেট', 'Formet',
  'বায়োফার্মা লিমিটেড', 'Biopharma Ltd.',
  'Tablet', '500 mg', 'verified',
  '[{"title":"Biopharma — Formet 500 mg Tablet (official manufacturer)","url":"https://biopharmabd.com/public/product-details/124","scope":"Manufacturer confirms Formet 500 mg tablet; each film-coated tablet contains Metformin Hydrochloride BP 500 mg."},{"title":"MIMS Bangladesh — Formet","url":"https://mimsbangladesh.com/brands/formet","scope":"Independent corroboration of Formet 500 mg tablet by Bio Pharma Ltd."},{"title":"MedEx — Metformin Hydrochloride brands","url":"https://medex.com.bd/index.php/generics/734/metformin-hydrochloride/brand-names","scope":"Independent cross-check of Formet 500 mg tablet by Biopharma Limited."}]',
  '2026-12-08',
  '[{"name":"Metformin Hydrochloride","strength":"500 mg"}]',
  'human'
WHERE EXISTS (SELECT 1 FROM medicines WHERE id='gen-metformin')
  AND NOT EXISTS (SELECT 1 FROM medicine_brands WHERE medicine_id='gen-metformin' AND lower(brand_name_en)='formet' AND strength='500 mg' AND dosage_form='Tablet');

INSERT INTO medicine_brands (
  id, medicine_id, brand_name_bn, brand_name_en,
  manufacturer_name_bn, manufacturer_name_en,
  dosage_form, strength, verification_status,
  source_refs_json, last_verified_at, active_ingredients_json, product_category
)
SELECT
  'brand-cetirizine-acitrin-10-tablet', 'gen-cetirizine',
  'এসিট্রিন', 'Acitrin',
  'এ সি আই লিমিটেড', 'ACI Limited',
  'Tablet', '10 mg', 'verified',
  '[{"title":"ACI — Acitrin official product information","url":"https://www.aci-bd.com/Brand/Acitrin.pdf","scope":"Manufacturer confirms Acitrin tablet contains Cetirizine Dihydrochloride BP 10 mg."},{"title":"MedEx — Acitrin 10 mg Tablet","url":"https://medex.com.bd/brands/11908/acitrin-10-mg-tablet","scope":"Independent cross-check of Cetirizine Hydrochloride 10 mg tablet by ACI Limited."}]',
  '2026-12-08',
  '[{"name":"Cetirizine Dihydrochloride","strength":"10 mg"}]',
  'human'
WHERE EXISTS (SELECT 1 FROM medicines WHERE id='gen-cetirizine')
  AND NOT EXISTS (SELECT 1 FROM medicine_brands WHERE medicine_id='gen-cetirizine' AND lower(brand_name_en)='acitrin' AND strength='10 mg' AND dosage_form='Tablet');

INSERT INTO medicine_brands (
  id, medicine_id, brand_name_bn, brand_name_en,
  manufacturer_name_bn, manufacturer_name_en,
  dosage_form, strength, verification_status,
  source_refs_json, last_verified_at, active_ingredients_json, product_category
)
SELECT
  'brand-azithromycin-azilit-500-tablet', 'gen-azithromycin',
  'এজিলিট', 'Azilit',
  'দেশ ফার্মাসিউটিক্যালস (প্রা.) লিমিটেড', 'Desh Pharmaceuticals (Pvt) Ltd.',
  'Tablet', '500 mg', 'verified',
  '[{"title":"Desh Pharmaceuticals — Azilit 500 official product information","url":"https://www.deshpharma.com/product/azilit-500","scope":"Manufacturer confirms Azilit-500 tablet contains Azithromycin USP equivalent to 500 mg anhydrous Azithromycin."},{"title":"MedEx — Azilit 500 mg Tablet","url":"https://medex.com.bd/brands/8579/azilit-500-mg-tablet","scope":"Independent cross-check of Azithromycin Dihydrate 500 mg tablet by Desh Pharmaceuticals Ltd."}]',
  '2026-12-08',
  '[{"name":"Azithromycin","strength":"500 mg"}]',
  'human'
WHERE EXISTS (SELECT 1 FROM medicines WHERE id='gen-azithromycin')
  AND NOT EXISTS (SELECT 1 FROM medicine_brands WHERE medicine_id='gen-azithromycin' AND lower(brand_name_en)='azilit' AND strength='500 mg' AND dosage_form='Tablet');

INSERT INTO audit_logs(actor_uid, action, entity_type, entity_id, after_snapshot)
VALUES
('system-curation','publish_clean_verified_brand_batch','medicine_brand','brand-batch-2026-12-08-01',
 '{"brands":[{"brand":"Formet","generic":"Metformin Hydrochloride","strength":"500 mg","form":"Tablet","manufacturer":"Biopharma Ltd."},{"brand":"Acitrin","generic":"Cetirizine Dihydrochloride","strength":"10 mg","form":"Tablet","manufacturer":"ACI Limited"},{"brand":"Azilit","generic":"Azithromycin","strength":"500 mg","form":"Tablet","manufacturer":"Desh Pharmaceuticals (Pvt) Ltd."}],"verification_basis":"manufacturer official product information plus independent medicine catalogue","dgda_registration_claimed":false,"registry_match_status":"not_checked","date":"2026-12-08"}');
