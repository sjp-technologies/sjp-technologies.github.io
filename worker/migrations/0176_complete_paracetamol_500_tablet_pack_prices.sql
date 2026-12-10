-- 0176: complete strip/pack price details for the five user-confirmed
-- Paracetamol 500 mg conventional tablet brands.
-- Unit MRP remains BDT 1.20 as confirmed by the user on 2026-12-10.
-- Strip reference: MedSheba Paracetamol catalogue (10 tablets = BDT 12.00).
-- Ace's existing 50 x 10 pack (BDT 600.00) is retained.
-- No other strengths/forms or unverified products are modified.

UPDATE medicine_brands
SET
  currency = 'BDT',
  price_pack_size = CASE
    WHEN id = 'brand-paracetamol-ace-500' THEN COALESCE(NULLIF(price_pack_size,''),'50 x 10 tablets')
    ELSE '10 tablets'
  END,
  price_pack_amount = CASE
    WHEN id = 'brand-paracetamol-ace-500' THEN COALESCE(price_pack_amount,600)
    ELSE 12
  END,
  price_source = COALESCE(NULLIF(price_source,''),'User-confirmed unit MRP BDT 1.20 on 2026-12-10')
    || ' | Pack/strip cross-check: MedSheba Paracetamol catalogue, 10 tablets BDT 12.00; https://medsheba.com/generic/paracetamol/ (price page checked 2026-11-22). Ace 50 x 10 pack BDT 600 retained from existing catalogue record.',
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
AND lower(dosage_form) = 'tablet'
AND price_amount = 1.2;

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
SELECT
  'system-curation',
  'complete_paracetamol_500_tablet_pack_prices',
  'medicine',
  'gen-paracetamol',
  json_object(
    'generic','Paracetamol',
    'strength','500 mg',
    'dosage_form','Tablet',
    'brands_updated',COUNT(*),
    'unit_price_bdt',1.20,
    'strip_price_bdt',12.00,
    'strip_size','10 tablets',
    'ace_pack_preserved','50 x 10 tablets / BDT 600.00',
    'source','User confirmation 2026-12-10; MedSheba Paracetamol price catalogue',
    'other_strengths_forms_and_pending_products','not modified'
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
