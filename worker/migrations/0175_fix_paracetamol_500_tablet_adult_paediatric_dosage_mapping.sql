-- 0175: correct the Paracetamol 500 mg Tablet dosage fields in the
-- same 13-section product_details_json structure used by migration 0172.
-- The canonical guideline stores adult_dose_en and child_dose_en as columns;
-- clinical_sections_json.dosage.content combines both and pediatric_use is absent.
-- Preserve all other clinical sections, brand identity, verification and price data.
UPDATE medicine_brands
SET product_details_json = json_set(
  product_details_json,
  '$.adult_dosage.value',
  (
    SELECT g.adult_dose_en
    FROM medicine_clinical_guidelines g
    WHERE g.id = medicine_brands.clinical_guideline_id
      AND g.medicine_id = 'gen-paracetamol'
      AND g.strength = '500 mg'
      AND g.dosage_form = 'Tablet'
      AND g.adult_dose_en IS NOT NULL
  ),
  '$.paediatric_dosage.value',
  (
    SELECT g.child_dose_en
    FROM medicine_clinical_guidelines g
    WHERE g.id = medicine_brands.clinical_guideline_id
      AND g.medicine_id = 'gen-paracetamol'
      AND g.strength = '500 mg'
      AND g.dosage_form = 'Tablet'
      AND g.child_dose_en IS NOT NULL
  )
)
WHERE medicine_id = 'gen-paracetamol'
  AND strength = '500 mg'
  AND dosage_form = 'Tablet'
  AND verification_status = 'verified'
  AND clinical_guideline_id = 'guideline-paracetamol-500-tablet'
  AND EXISTS (
    SELECT 1
    FROM medicine_clinical_guidelines g
    WHERE g.id = medicine_brands.clinical_guideline_id
      AND g.medicine_id = 'gen-paracetamol'
      AND g.strength = '500 mg'
      AND g.dosage_form = 'Tablet'
      AND g.adult_dose_en IS NOT NULL
      AND g.child_dose_en IS NOT NULL
  );

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
SELECT
  'system-curation',
  'fix_paracetamol_500_tablet_adult_paediatric_dosage_mapping',
  'medicine',
  'gen-paracetamol',
  json_object(
    'strength','500 mg',
    'dosage_form','Tablet',
    'adult_source','medicine_clinical_guidelines.adult_dose_en',
    'paediatric_source','medicine_clinical_guidelines.child_dose_en',
    'updated_verified_brands',COUNT(*),
    'other_sections_and_price_fields','preserved'
  )
FROM medicine_brands
WHERE medicine_id='gen-paracetamol'
  AND strength='500 mg'
  AND dosage_form='Tablet'
  AND verification_status='verified'
  AND clinical_guideline_id='guideline-paracetamol-500-tablet';
