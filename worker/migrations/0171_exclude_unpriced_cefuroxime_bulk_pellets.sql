-- 0171: remove the user-excluded, unpriced bulk pellet intermediate.
-- Exact product identity: Cefuroxime Axeitl Taste, 400 gm/KG, Pellets,
-- Novo Healthcare and Pharma Ltd. This is not a consumer-ready presentation.
INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,before_snapshot,after_snapshot)
SELECT
  'system-curation',
  'exclude_unpriced_cefuroxime_bulk_pellets',
  'medicine_brand',
  id,
  json_object(
    'brand_name_en',brand_name_en,
    'medicine_id',medicine_id,
    'strength',strength,
    'dosage_form',dosage_form,
    'manufacturer_name_en',manufacturer_name_en,
    'price_amount',price_amount
  ),
  '{"catalogue_visibility":"excluded","reason":"User-directed exclusion: bulk pellets; no published price"}'
FROM medicine_brands
WHERE id='cfx-a4d3a6ce4ea91b11f501517f'
  AND medicine_id='gen-cefuroxime'
  AND lower(brand_name_en)='cefuroxime axeitl taste'
  AND lower(strength)='400 gm/kg'
  AND lower(dosage_form)='pellets'
  AND lower(manufacturer_name_en)='novo healthcare and pharma ltd.';

DELETE FROM search_index
WHERE entity_type='medicine'
  AND entity_id='cfx-a4d3a6ce4ea91b11f501517f';

DELETE FROM medicine_brands
WHERE id='cfx-a4d3a6ce4ea91b11f501517f'
  AND medicine_id='gen-cefuroxime'
  AND lower(brand_name_en)='cefuroxime axeitl taste'
  AND lower(strength)='400 gm/kg'
  AND lower(dosage_form)='pellets'
  AND lower(manufacturer_name_en)='novo healthcare and pharma ltd.';
