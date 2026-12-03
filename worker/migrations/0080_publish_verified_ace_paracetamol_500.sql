-- Publish Ace 500 mg tablet after manufacturer + independent catalogue verification.
-- Price uses the matching MedEx and MedSheba listing; alternate conflicting
-- historical listings are not treated as current price evidence.
UPDATE medicine_brands
SET verification_status='verified',
    manufacturer_name_en='Square Pharmaceuticals PLC',
    dosage_form='Tablet',
    strength='500 mg',
    active_ingredients_json='[{"name":"Paracetamol","strength":"500 mg"}]',
    price_amount=1.20,
    currency='BDT',
    price_source='MedEx and MedSheba listings; manufacturer product information confirms product identity and pack presentation',
    pack_size_label='50 x 10 tablets (500 tablets)',
    pack_unit_count=500,
    strip_unit_count=10,
    strip_price_amount=12.00,
    pack_price_amount=600.00,
    source_refs_json='[
      {"title":"Square Pharmaceuticals — Ace official product information","url":"https://www.squarepharma.com.bd/product-details.php?pid=147","scope":"Manufacturer confirms Ace is Paracetamol and lists Ace Tablet 500 mg."},
      {"title":"Square Pharmaceuticals — Ace product document","url":"https://www.squarepharma.com.bd/downloads/1633251214_pdoc_Ace%20DS%20for%20website%20new%20copy.pdf","scope":"Manufacturer confirms each Ace 500 tablet contains Paracetamol BP 500 mg and each box contains 500 tablets in blister pack."},
      {"title":"MedEx — Ace 500 mg Tablet","url":"https://medex.com.bd/brands/10377/ace-500-mg-tablet/en","scope":"Independent cross-check of brand, generic, strength, form, manufacturer, unit price BDT 1.20 and 10-tablet strip BDT 12."},
      {"title":"MedSheba — Ace 500 mg Tablet","url":"https://medsheba.com/ace/500-mg-tablet/","scope":"Independent cross-check of manufacturer, Paracetamol 500 mg tablet, BDT 1.20 unit price, 10-tablet strip BDT 12 and 500-tablet pack BDT 600; price checked 22 Nov 2026."}
    ]',
    last_verified_at='2026-12-03',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE id='brand-paracetamol-ace-500'
  AND medicine_id='gen-paracetamol'
  AND brand_name_en='Ace'
  AND dosage_form='Tablet'
  AND strength='500 mg';

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
SELECT 'system-curation','publish_verified_paracetamol_brand','medicine_brand','brand-paracetamol-ace-500',
'{"brand":"Ace","generic":"Paracetamol","strength":"500 mg","form":"Tablet","manufacturer":"Square Pharmaceuticals PLC","unit_price_bdt":1.20,"strip":{"count":10,"price_bdt":12.00},"pack":{"count":500,"price_bdt":600.00},"identity_sources":["Square Pharmaceuticals official product information","MedEx","MedSheba"],"registration_number_claimed":false,"date":"2026-12-03"}'
WHERE EXISTS (
 SELECT 1 FROM medicine_brands
 WHERE id='brand-paracetamol-ace-500' AND verification_status='verified'
);
