-- Add product pack/price fields and publish the source-corroborated Napa Extra product.
-- Price: BDT 2.50/tablet; 12-tablet strip BDT 30; 11 x 12 box BDT 330.
ALTER TABLE medicine_brands ADD COLUMN pack_size_label TEXT;
ALTER TABLE medicine_brands ADD COLUMN pack_unit_count INTEGER;
ALTER TABLE medicine_brands ADD COLUMN strip_unit_count INTEGER;
ALTER TABLE medicine_brands ADD COLUMN strip_price_amount REAL;
ALTER TABLE medicine_brands ADD COLUMN pack_price_amount REAL;

INSERT INTO medicine_brands (
  id, medicine_id, brand_name_bn, brand_name_en,
  manufacturer_name_en, dosage_form, strength,
  verification_status, source_refs_json, active_ingredients_json,
  product_category, price_amount, currency, price_source,
  pack_size_label, pack_unit_count, strip_unit_count,
  strip_price_amount, pack_price_amount, last_verified_at
)
SELECT
  'brand-napa-extra-500-65-tablet',
  m.id,
  'নাপা এক্সট্রা',
  'Napa Extra',
  'Beximco Pharmaceuticals PLC.',
  'Tablet',
  '500 mg + 65 mg',
  'verified',
  '[{"title":"Beximco Pharma Annual Report 2023-24 — Leading Brands","url":"https://beximco-pharma.com/investor/annual-report-2023-24.pdf#page=16","scope":"Manufacturer-published source confirms Napa Extra tablet composition: Paracetamol 500 mg + Caffeine 65 mg.","accessed_at":"2026-12-03"},{"title":"MedEx — Napa Extra 500 mg+65 mg Tablet","url":"https://medex.com.bd/brands/10592/napa-extra-500-mg-tablet/bn","scope":"Corroborates brand, composition, manufacturer, unit price BDT 2.50, strip price BDT 30 and 11 x 12 box price BDT 330.","accessed_at":"2026-12-03"},{"title":"DrugDirectoryBD — Napa Extra Tablet","url":"https://drugdirectorybd.com/brands/napa-extra-500-mg-65-mg-6023?lang=bn","scope":"Independent price and pack corroboration: BDT 2.50 per tablet; 12 per strip at BDT 30; 11 x 12 box at BDT 330.","accessed_at":"2026-12-03"},{"title":"Beximco employee product-price confirmation","url":"","scope":"Direct user-provided confirmation that Napa Extra price is BDT 2.50 per tablet.","accessed_at":"2026-12-03"}]',
  '[{"name":"Paracetamol","strength":"500 mg"},{"name":"Caffeine","strength":"65 mg"}]',
  'human',
  2.50,
  'BDT',
  'Beximco employee confirmation; cross-checked against MedEx and DrugDirectoryBD',
  '11 x 12 tablets (132 tablets)',
  132,
  12,
  30.00,
  330.00,
  '2026-12-03'
FROM medicines m
WHERE LOWER(COALESCE(m.generic_name_en,'')) LIKE '%paracetamol%'
  AND LOWER(COALESCE(m.generic_name_en,'')) LIKE '%caffeine%'
  AND m.verification_status = 'verified'
LIMIT 1
ON CONFLICT(id) DO UPDATE SET
  price_amount=excluded.price_amount,
  currency=excluded.currency,
  price_source=excluded.price_source,
  pack_size_label=excluded.pack_size_label,
  pack_unit_count=excluded.pack_unit_count,
  strip_unit_count=excluded.strip_unit_count,
  strip_price_amount=excluded.strip_price_amount,
  pack_price_amount=excluded.pack_price_amount,
  source_refs_json=excluded.source_refs_json,
  verification_status='verified',
  last_verified_at=excluded.last_verified_at,
  updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now');

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES(
  'system-curation',
  'publish_napa_extra_product_price_pack',
  'medicine_brand',
  'brand-napa-extra-500-65-tablet',
  '{"brand":"Napa Extra","manufacturer":"Beximco Pharmaceuticals PLC.","generic":"Paracetamol + Caffeine","strength":"500 mg + 65 mg","form":"Tablet","unit_price_bdt":2.50,"strip":{"units":12,"price_bdt":30.00},"box":{"strips":11,"units":132,"price_bdt":330.00},"verification":"manufacturer source + independent medicine directories + employee confirmation","date":"2026-12-03"}'
);
