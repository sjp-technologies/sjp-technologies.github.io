-- 0094 compatibility migration: retain Azimex and Azilit as private candidates.
-- Manufacturer/catalogue identity evidence alone does not establish DGDA registration
-- identity. Do not publish either candidate until the exact registered product is checked.
UPDATE medicine_brands
SET verification_status='pending_review',
    registry_match_status='not_checked',
    clinical_guideline_id=NULL,
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-azithromycin'
  AND brand_name_en IN ('Azimex','Azilit')
  AND strength='500 mg'
  AND dosage_form='Tablet';

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES(
 'system-verification',
 'retain_azimex_azilit_as_pending_until_registration_match',
 'medicine',
 'gen-azithromycin',
 '{"brands":["Azimex 500 mg Tablet","Azilit 500 mg Tablet"],"verification_status":"pending_review","registry_match_status":"not_checked","reason":"Exact DGDA registered product identity has not been established; candidates remain private."}'
);
