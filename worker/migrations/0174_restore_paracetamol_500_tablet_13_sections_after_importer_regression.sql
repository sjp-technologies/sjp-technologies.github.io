-- 0174: restore the successful Cefuroxime 13-section publication pattern
-- to the exact Paracetamol 500 mg Tablet clinical-guideline group after importer overwrite.
-- Brand identity, manufacturer, verification status and price fields are untouched.
-- Other Paracetamol strengths/forms are intentionally excluded until their own
-- exact-product clinical guideline exists.
UPDATE medicine_brands
SET product_details_json = (
  SELECT json_object(
    'route_of_administration', json_object('value', json_extract(g.clinical_sections_json, '$.administration.content')),
    'indications', json_object('value', json_extract(g.clinical_sections_json, '$.indications.content')),
    'mechanism_of_action', json_object('value', g.mechanism_of_action_en),
    'therapeutic_class', json_object('value', g.therapeutic_class_en),
    'adult_dosage', json_object('value', json_extract(g.clinical_sections_json, '$.dosage.content')),
    'paediatric_dosage', json_object('value', json_extract(g.clinical_sections_json, '$.pediatric_use.content')),
    'side_effects', json_object('value', json_extract(g.clinical_sections_json, '$.side_effects.content')),
    'contraindications', json_object('value', json_extract(g.clinical_sections_json, '$.contraindications.content')),
    'warnings_and_precautions', json_object('value', json_object(
      'warnings', g.warnings_en,
      'precautions', g.cautions_en,
      'section', json_extract(g.clinical_sections_json, '$.precautions.content')
    )),
    'drug_interactions', json_object('value', json_extract(g.clinical_sections_json, '$.drug_interactions.content')),
    'pregnancy_and_breastfeeding', json_object('value', json_object(
      'pregnancy', json_extract(g.clinical_sections_json, '$.pregnancy_guidelines.content'),
      'breastfeeding', json_extract(g.clinical_sections_json, '$.lactation_guidelines.content')
    )),
    'storage', json_object('value', json_extract(g.clinical_sections_json, '$.storage.content')),
    'overdose_management', json_object('value', json_extract(g.clinical_sections_json, '$.overdose_management.content'))
  )
  FROM medicine_clinical_guidelines g
  WHERE g.id = medicine_brands.clinical_guideline_id
    AND g.medicine_id = 'gen-paracetamol'
    AND g.strength = '500 mg'
    AND g.dosage_form = 'Tablet'
    AND g.clinical_sections_json IS NOT NULL
)
WHERE medicine_id = 'gen-paracetamol'
  AND strength = '500 mg'
  AND dosage_form = 'Tablet'
  AND verification_status = 'verified'
  AND clinical_guideline_id = 'guideline-paracetamol-500-tablet'
  AND EXISTS (
    SELECT 1 FROM medicine_clinical_guidelines g
    WHERE g.id = medicine_brands.clinical_guideline_id
      AND g.medicine_id = 'gen-paracetamol'
      AND g.strength = '500 mg'
      AND g.dosage_form = 'Tablet'
      AND g.clinical_sections_json IS NOT NULL
  );

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
SELECT
  'system-curation',
  'restore_paracetamol_500_tablet_13_sections_after_importer_regression',
  'medicine',
  'gen-paracetamol',
  json_object(
    'generic','Paracetamol',
    'strength','500 mg',
    'dosage_form','Tablet',
    'profile_sections',13,
    'updated_verified_brands',COUNT(*),
    'price_fields','preserved',
    'other_strengths_and_forms','not modified; require exact-product guideline'
  )
FROM medicine_brands
WHERE medicine_id='gen-paracetamol'
  AND strength='500 mg'
  AND dosage_form='Tablet'
  AND verification_status='verified'
  AND clinical_guideline_id='guideline-paracetamol-500-tablet'
  AND product_details_json IS NOT NULL
  AND product_details_json <> '{}';
