-- 0177: repair Paracetamol 500 mg tablet prices by writing the confirmed
-- unit and pack values explicitly. Migration 0176 depended on price_amount
-- already equalling 1.20, which could silently skip otherwise eligible rows.
-- Scope is limited to the five user-confirmed, verified 500 mg tablet brands.

UPDATE medicine_brands
SET
  price_amount = 1.20,
  currency = 'BDT',
  price_pack_size = CASE
    WHEN id = 'brand-paracetamol-ace-500' THEN '50 x 10 tablets'
    ELSE '10 tablets'
  END,
  price_pack_amount = CASE
    WHEN id = 'brand-paracetamol-ace-500' THEN 600.00
    ELSE 12.00
  END,
  price_source = 'User-confirmed unit MRP BDT 1.20 on 2026-12-10; pack cross-check: MedSheba Paracetamol catalogue (10 tablets BDT 12.00); Ace 50 x 10 tablets pack BDT 600.00.',
  price_checked_at = '2026-12-10',
  updated_at = strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE id IN (
  'brand-paracetamol-ace-500',
  'brand-paracetamol-fast-500',
  'brand-paracetamol-xcel-500',
  'brand-paracetamol-renova-500',
  'brand-paracetamol-reset-500'
)
AND medicine_id = 'gen-paracetamol'
AND verification_status = 'verified'
AND strength = '500 mg'
AND lower(dosage_form) = 'tablet';

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
SELECT
  'system-curation',
  'repair_paracetamol_500_tablet_unit_and_pack_prices',
  'medicine',
  'gen-paracetamol',
  json_object(
    'generic','Paracetamol',
    'strength','500 mg',
    'dosage_form','Tablet',
    'matched_verified_brands',COUNT(*),
    'unit_price_bdt',1.20,
    'strip_price_bdt',12.00,
    'strip_size','10 tablets',
    'ace_pack','50 x 10 tablets / BDT 600.00',
    'price_checked_at','2026-12-10'
  )
FROM medicine_brands
WHERE medicine_id='gen-paracetamol'
  AND verification_status='verified'
  AND strength='500 mg'
  AND lower(dosage_form)='tablet'
  AND id IN (
    'brand-paracetamol-ace-500',
    'brand-paracetamol-fast-500',
    'brand-paracetamol-xcel-500',
    'brand-paracetamol-renova-500',
    'brand-paracetamol-reset-500'
  );
