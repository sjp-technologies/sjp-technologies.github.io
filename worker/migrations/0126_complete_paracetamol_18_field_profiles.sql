-- 0126: fill the agreed 18-field profile for every already-published Paracetamol brand presentation.
-- Existing product/source fields are reused; unsupported facts are explicitly labelled.
-- This does not claim DGDA registration where no product-level regulator evidence exists.
UPDATE medicine_brands
SET product_details_json = json_object(
  'brand_name', json_object('value', COALESCE(NULLIF(brand_name_en,''), NULLIF(brand_name_bn,''), 'তথ্য পাওয়া যায়নি'), 'evidence', json(source_refs_json)),
  'generic_name', json_object('value', 'Paracetamol', 'evidence', json(source_refs_json)),
  'active_ingredients', json_object('value', COALESCE(NULLIF(active_ingredients_json,'[]'), 'তথ্য পাওয়া যায়নি'), 'evidence', json(source_refs_json)),
  'strength', json_object('value', COALESCE(NULLIF(strength,''), 'তথ্য পাওয়া যায়নি'), 'evidence', json(source_refs_json)),
  'dosage_form', json_object('value', COALESCE(NULLIF(dosage_form,''), 'তথ্য পাওয়া যায়নি'), 'evidence', json(source_refs_json)),
  'route_of_administration', json_object('value', CASE WHEN lower(COALESCE(dosage_form,'')) IN ('tablet','capsule','powder for suspension','suspension','syrup') THEN 'Oral (dosage-form route; confirm product leaflet)' ELSE 'তথ্য পাওয়া যায়নি' END, 'evidence', json(source_refs_json)),
  'release_type', json_object('value', 'তথ্য পাওয়া যায়নি', 'evidence', json('[]')),
  'composition', json_object('value', COALESCE(NULLIF(active_ingredients_json,'[]'), 'তথ্য পাওয়া যায়নি'), 'evidence', json(source_refs_json)),
  'manufacturer', json_object('value', COALESCE(NULLIF(manufacturer_name_en,''), NULLIF(manufacturer_name_bn,''), 'তথ্য পাওয়া যায়নি'), 'evidence', json(source_refs_json)),
  'marketing_authorization_holder', json_object('value', 'তথ্য পাওয়া যায়নি', 'evidence', json('[]')),
  'country_of_origin', json_object('value', 'তথ্য পাওয়া যায়নি', 'evidence', json('[]')),
  'dgda_registration_number', json_object('value', 'তথ্য পাওয়া যায়নি', 'evidence', json('[]')),
  'dgda_registration_status', json_object('value', 'তথ্য পাওয়া যায়নি', 'evidence', json('[]')),
  'pack_presentation', json_object('value', COALESCE(NULLIF(price_pack_size,''), 'তথ্য পাওয়া যায়নি'), 'evidence', json(source_refs_json)),
  'approved_indications', json_object('value', COALESCE(NULLIF(approved_uses_en,''), NULLIF(indications_en,''), 'তথ্য পাওয়া যায়নি'), 'evidence', json(source_refs_json)),
  'contraindications', json_object('value', COALESCE(NULLIF(contraindications_en,''), 'তথ্য পাওয়া যায়নি'), 'evidence', json(source_refs_json)),
  'warnings_precautions', json_object('value', COALESCE(NULLIF(warnings_en,''), NULLIF(cautions_en,''), 'তথ্য পাওয়া যায়নি'), 'evidence', json(source_refs_json)),
  'storage_shelf_life', json_object('value', 'তথ্য পাওয়া যায়নি', 'evidence', json('[]'))
),
updated_at = strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-paracetamol'
  AND verification_status='verified'
  AND (product_details_json IS NULL OR product_details_json='{}' OR product_details_json='');

INSERT INTO audit_logs(actor_uid, action, entity_type, entity_id, after_snapshot)
SELECT 'system-curation','complete_paracetamol_18_field_profiles','medicine_brand','paracetamol-18-field-batch-01',
       json_object('generic','Paracetamol','profile_fields',18,'updated_products',COUNT(*),
                   'missing_values_policy','তথ্য পাওয়া যায়নি','dgda_registration_claimed',false,
                   'note','Only already-published verified Paracetamol presentations were enriched; no new products created.')
FROM medicine_brands
WHERE medicine_id='gen-paracetamol' AND verification_status='verified'
  AND product_details_json IS NOT NULL AND product_details_json<>'{}';
