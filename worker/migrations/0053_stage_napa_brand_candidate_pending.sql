-- First product-level brand candidate from the 25-generic expansion.
-- It is deliberately pending_review: third-party corroboration is not a substitute
-- for an exact match in the official DGDA/DGHS registry. Public search excludes it.
INSERT INTO medicine_brands (
  id, medicine_id, brand_name_bn, brand_name_en,
  manufacturer_name_en, dosage_form, strength, registration_number,
  verification_status, source_refs_json, active_ingredients_json,
  product_category, source_record_id, last_verified_at
) VALUES (
  'brand-napa-500-tablet',
  'gen-paracetamol',
  'নাপা',
  'Napa',
  'Beximco Pharmaceuticals PLC.',
  'Tablet',
  '500 mg',
  '186-0030-006',
  'pending_review',
  '[{"title":"Oushodh Bangladesh medicine data API","url":"https://oushodh.dev/","scope":"third-party record corroborates Napa 500 mg Tablet, Paracetamol, Beximco and DGDA-listed flag; official registry code match still required","accessed_at":"2026-11-30"},{"title":"Pharmasys dashboard public product listing","url":"https://www.pharmasys.app/dashboard","scope":"third-party corroboration of Napa 500 mg Tablet, Beximco and DAR 186-0030-006; not an official DGDA record","accessed_at":"2026-11-30"}]',
  '[{"name":"Paracetamol","strength":"500 mg"}]',
  'human',
  NULL,
  NULL
)
ON CONFLICT(id) DO NOTHING;

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES(
  'system-curation',
  'stage_brand_candidate_pending_official_registry_match',
  'medicine_brand',
  'brand-napa-500-tablet',
  '{"generic_id":"gen-paracetamol","brand":"Napa","strength":"500 mg","dosage_form":"Tablet","manufacturer":"Beximco Pharmaceuticals PLC.","candidate_dar":"186-0030-006","status":"pending_review","publicly_visible":false,"reason":"Third-party corroboration found; exact DGDA/DGHS OCL registry concept not yet independently retrieved."}'
);
