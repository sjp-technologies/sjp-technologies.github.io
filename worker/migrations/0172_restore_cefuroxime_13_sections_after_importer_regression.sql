-- 0172: restore Cefuroxime-family 13-section product details after importer regression.
-- The importer previously replaced populated product_details_json with {} on every upsert.
-- Rehydrate from each product's exact linked clinical guideline; do not alter prices or DGDA status.
UPDATE medicine_brands
SET product_details_json = (
  SELECT json_object(
    'route_of_administration', json_object('value', json_extract(g.clinical_sections_json, '$.route_of_administration.content')),
    'indications', json_object('value', json_extract(g.clinical_sections_json, '$.indications.content')),
    'mechanism_of_action', json_object('value', json_extract(g.clinical_sections_json, '$.mechanism_of_action.content')),
    'therapeutic_class', json_object('value', json_extract(g.clinical_sections_json, '$.therapeutic_class.content')),
    'adult_dosage', json_object('value', json_extract(g.clinical_sections_json, '$.adult_dosage.content')),
    'paediatric_dosage', json_object('value', json_extract(g.clinical_sections_json, '$.paediatric_dosage.content')),
    'side_effects', json_object('value', json_extract(g.clinical_sections_json, '$.side_effects.content')),
    'contraindications', json_object('value', json_extract(g.clinical_sections_json, '$.contraindications.content')),
    'warnings_and_precautions', json_object('value', json_extract(g.clinical_sections_json, '$.warnings_precautions.content')),
    'drug_interactions', json_object('value', json_extract(g.clinical_sections_json, '$.drug_interactions.content')),
    'pregnancy_and_breastfeeding', json_object('value', json_extract(g.clinical_sections_json, '$.pregnancy_breastfeeding.content')),
    'storage_shelf_life', json_object('value', json_extract(g.clinical_sections_json, '$.storage.content')),
    'overdose_management', json_object('value', json_extract(g.clinical_sections_json, '$.overdose_management.content'))
  )
  FROM medicine_clinical_guidelines g
  WHERE g.id = medicine_brands.clinical_guideline_id
    AND g.clinical_sections_json IS NOT NULL
)
WHERE medicine_id IN ('gen-cefuroxime','gen-cefuroxime-clavulanic-acid')
  AND clinical_guideline_id IS NOT NULL
  AND EXISTS (
    SELECT 1 FROM medicine_clinical_guidelines g
    WHERE g.id = medicine_brands.clinical_guideline_id
      AND g.clinical_sections_json IS NOT NULL
  );

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES(
  'system-curation',
  'restore_cefuroxime_family_13_public_sections_after_importer_regression',
  'medicine',
  'cefuroxime-family',
  '{"sections":13,"generic_families":["gen-cefuroxime","gen-cefuroxime-clavulanic-acid"],"source":"exact linked medicine_clinical_guidelines","root_cause":"catalogue importer overwrote product_details_json with empty object","prices":"preserved","dgda_status":"unchanged"}'
);
