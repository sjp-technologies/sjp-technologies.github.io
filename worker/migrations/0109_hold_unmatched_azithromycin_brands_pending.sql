-- 0109: enforce the product-level publication gate for Azimex and Azilit.
-- Manufacturer and independent catalogue references are retained as candidate evidence,
-- but the exact DGDA registered product match remains unverified.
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
 'hold_unmatched_azithromycin_brands_pending_review',
 'medicine',
 'gen-azithromycin',
 '{"brands":["Azimex 500 mg Tablet","Azilit 500 mg Tablet"],"verification_status":"pending_review","registry_match_status":"not_checked","reason":"DGDA registration/product identity not yet confirmed; do not expose as verified alternatives."}'
);
