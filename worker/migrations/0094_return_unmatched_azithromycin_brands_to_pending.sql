-- 0094: keep Azimex and Azilit private until individual product-level corroboration is complete.
-- These two Azithromycin 500 mg tablet candidates were not independently matched
-- to an exact MIMS brand product in the reviewed source set. Do not expose them
-- as verified brands or attach them to the shared verified clinical guideline.

UPDATE medicine_brands
SET verification_status='pending_review',
    clinical_guideline_id=NULL,
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-azithromycin'
  AND brand_name_en IN ('Azimex','Azilit')
  AND strength='500 mg'
  AND dosage_form='Tablet';

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES(
  'system-verification',
  'return_unmatched_azithromycin_candidates_to_pending_review',
  'medicine',
  'gen-azithromycin',
  '{"brands":["Azimex 500 mg Tablet","Azilit 500 mg Tablet"],"reason":"Exact individual brand-product corroboration is incomplete; candidates remain private and excluded from verified search.","registry_status":"not_checked"}'
);
