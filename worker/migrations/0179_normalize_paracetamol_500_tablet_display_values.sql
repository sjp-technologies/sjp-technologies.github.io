-- 0179: preserve existing brand identity/product metadata and store the 13
-- Paracetamol 500 mg tablet clinical sections as plain displayable text values.
-- The preceding repair populated nested section objects; this migration corrects
-- the value shape expected by productDetailValue() without touching price fields.
UPDATE medicine_brands
SET product_details_json=json_set(
  COALESCE(NULLIF(product_details_json,''),'{}'),
  '$.route_of_administration',json_object('value',json_extract(g.clinical_sections_json,'$.administration.content.en')),
  '$.indications',json_object('value',json_extract(g.clinical_sections_json,'$.indications.content.en')),
  '$.mechanism_of_action',json_object('value',g.mechanism_of_action_en),
  '$.therapeutic_class',json_object('value',g.therapeutic_class_en),
  '$.adult_dosage',json_object('value',g.adult_dose_en),
  '$.paediatric_dosage',json_object('value',g.child_dose_en),
  '$.side_effects',json_object('value',json_extract(g.clinical_sections_json,'$.side_effects.content.en')),
  '$.contraindications',json_object('value',json_extract(g.clinical_sections_json,'$.contraindications.content.en')),
  '$.warnings_and_precautions',json_object('value',
    'Warnings: '||COALESCE(g.warnings_en,'')||' Precautions: '||COALESCE(g.cautions_en,'')),
  '$.drug_interactions',json_object('value',json_extract(g.clinical_sections_json,'$.drug_interactions.content.en')),
  '$.pregnancy_and_breastfeeding',json_object('value',
    'Pregnancy: '||COALESCE(json_extract(g.clinical_sections_json,'$.pregnancy_guidelines.content.en'),'')
    ||' Breastfeeding: '||COALESCE(json_extract(g.clinical_sections_json,'$.lactation_guidelines.content.en'),'')),
  '$.storage',json_object('value',json_extract(g.clinical_sections_json,'$.storage.content.en')),
  '$.overdose_management',json_object('value',json_extract(g.clinical_sections_json,'$.overdose_management.content.en'))
),
updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM medicine_clinical_guidelines g
WHERE medicine_brands.medicine_id='gen-paracetamol'
  AND medicine_brands.verification_status='verified'
  AND medicine_brands.strength='500 mg'
  AND lower(medicine_brands.dosage_form)='tablet'
  AND medicine_brands.clinical_guideline_id=g.id
  AND g.id='guideline-paracetamol-500-tablet'
  AND g.medicine_id=medicine_brands.medicine_id
  AND g.strength=medicine_brands.strength
  AND lower(g.dosage_form)=lower(medicine_brands.dosage_form)
  AND g.clinical_sections_json IS NOT NULL
  AND g.adult_dose_en IS NOT NULL
  AND g.child_dose_en IS NOT NULL;

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
SELECT 'system-curation',
       'normalize_paracetamol_500_tablet_13_section_display_values',
       'medicine','gen-paracetamol',
       json_object('generic','Paracetamol','strength','500 mg','dosage_form','Tablet',
                   'matched_verified_brands',COUNT(*),
                   'value_shape','product_details_json.<section>.value is plain text',
                   'preserved','brand identity, registration, pack and price metadata')
FROM medicine_brands
WHERE medicine_id='gen-paracetamol'
  AND verification_status='verified'
  AND strength='500 mg'
  AND lower(dosage_form)='tablet'
  AND clinical_guideline_id='guideline-paracetamol-500-tablet';
