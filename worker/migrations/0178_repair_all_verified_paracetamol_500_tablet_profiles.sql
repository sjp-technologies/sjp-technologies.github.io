-- 0178: repair the complete verified Paracetamol 500 mg tablet cohort.
-- Match the clinical guideline by exact generic + strength + dosage form,
-- rather than relying on a previously populated clinical_guideline_id.
-- This extends the already-reviewed 0173/0175 profile to every matching
-- verified brand presentation. Other strengths/forms are not modified.
UPDATE medicine_brands
SET clinical_guideline_id='guideline-paracetamol-500-tablet',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-paracetamol'
  AND verification_status='verified'
  AND strength='500 mg'
  AND lower(dosage_form)='tablet'
  AND EXISTS (
    SELECT 1 FROM medicine_clinical_guidelines g
    WHERE g.id='guideline-paracetamol-500-tablet'
      AND g.medicine_id=medicine_brands.medicine_id
      AND g.strength=medicine_brands.strength
      AND lower(g.dosage_form)=lower(medicine_brands.dosage_form)
      AND g.clinical_sections_json IS NOT NULL
      AND g.adult_dose_en IS NOT NULL
      AND g.child_dose_en IS NOT NULL
  );

UPDATE medicine_brands
SET product_details_json=json_set(
  json_object(
    'route_of_administration',json_object('value',json_extract(g.clinical_sections_json,'$.administration.content')),
    'indications',json_object('value',json_extract(g.clinical_sections_json,'$.indications.content')),
    'mechanism_of_action',json_object('value',g.mechanism_of_action_en),
    'therapeutic_class',json_object('value',g.therapeutic_class_en),
    'adult_dosage',json_object('value',g.adult_dose_en),
    'paediatric_dosage',json_object('value',g.child_dose_en),
    'side_effects',json_object('value',json_extract(g.clinical_sections_json,'$.side_effects.content')),
    'contraindications',json_object('value',json_extract(g.clinical_sections_json,'$.contraindications.content')),
    'warnings_and_precautions',json_object('value',json_object(
      'warnings',g.warnings_en,
      'precautions',g.cautions_en,
      'section',json_extract(g.clinical_sections_json,'$.precautions.content')
    )),
    'drug_interactions',json_object('value',json_extract(g.clinical_sections_json,'$.drug_interactions.content')),
    'pregnancy_and_breastfeeding',json_object('value',json_object(
      'pregnancy',json_extract(g.clinical_sections_json,'$.pregnancy_guidelines.content'),
      'breastfeeding',json_extract(g.clinical_sections_json,'$.lactation_guidelines.content')
    )),
    'storage',json_object('value',json_extract(g.clinical_sections_json,'$.storage.content')),
    'overdose_management',json_object('value',json_extract(g.clinical_sections_json,'$.overdose_management.content'))
  ),
  '$.adult_dosage.value',g.adult_dose_en,
  '$.paediatric_dosage.value',g.child_dose_en
)
FROM medicine_clinical_guidelines g
WHERE medicine_brands.medicine_id='gen-paracetamol'
  AND medicine_brands.verification_status='verified'
  AND medicine_brands.strength='500 mg'
  AND lower(medicine_brands.dosage_form)='tablet'
  AND g.id='guideline-paracetamol-500-tablet'
  AND g.medicine_id=medicine_brands.medicine_id
  AND g.strength=medicine_brands.strength
  AND lower(g.dosage_form)=lower(medicine_brands.dosage_form)
  AND g.clinical_sections_json IS NOT NULL
  AND g.adult_dose_en IS NOT NULL
  AND g.child_dose_en IS NOT NULL;

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
SELECT
  'system-curation',
  'repair_all_verified_paracetamol_500_tablet_13_sections_and_dosages',
  'medicine',
  'gen-paracetamol',
  json_object(
    'generic','Paracetamol',
    'strength','500 mg',
    'dosage_form','Tablet',
    'matched_verified_brands',COUNT(*),
    'clinical_sections',13,
    'adult_dosage_source','medicine_clinical_guidelines.adult_dose_en',
    'paediatric_dosage_source','medicine_clinical_guidelines.child_dose_en',
    'matching_rule','exact generic + strength + dosage form',
    'price_fields','preserved',
    'other_strengths_and_forms','not modified'
  )
FROM medicine_brands
WHERE medicine_id='gen-paracetamol'
  AND verification_status='verified'
  AND strength='500 mg'
  AND lower(dosage_form)='tablet'
  AND clinical_guideline_id='guideline-paracetamol-500-tablet';
