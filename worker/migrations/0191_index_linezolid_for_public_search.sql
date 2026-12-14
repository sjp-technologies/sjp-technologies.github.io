-- 0191: Add the verified Linezolid generic to the public medicine search index.
-- The 85 verified product presentations already exist in medicine_brands.
-- Search API returns catalogue results only through search_index, so publish the
-- generic search row and let the existing brand EXISTS clause match all brands.
INSERT INTO search_index (
  entity_type, entity_id, display_bn, display_en,
  aliases_bn_json, aliases_en_json, aliases_banglish_json,
  normalized_tokens, district, area, specialty_or_category,
  searchable_text, updated_at
)
SELECT
  'medicine',
  m.id,
  m.generic_name_bn,
  m.generic_name_en,
  COALESCE(m.brand_names_bn_json, '[]'),
  COALESCE(m.brand_names_en_json, '[]'),
  '[]',
  LOWER(COALESCE(m.generic_name_bn, '') || ' ' || COALESCE(m.generic_name_en, '') || ' linezolid'),
  NULL,
  NULL,
  'Medicine',
  LOWER(COALESCE(m.generic_name_bn, '') || ' ' || COALESCE(m.generic_name_en, '') || ' linezolid'),
  strftime('%Y-%m-%dT%H:%M:%fZ', 'now')
FROM medicines m
WHERE m.id = 'gen-linezolid'
  AND m.verification_status = 'verified'
ON CONFLICT(entity_type, entity_id) DO UPDATE SET
  display_bn = excluded.display_bn,
  display_en = excluded.display_en,
  aliases_bn_json = excluded.aliases_bn_json,
  aliases_en_json = excluded.aliases_en_json,
  aliases_banglish_json = excluded.aliases_banglish_json,
  normalized_tokens = excluded.normalized_tokens,
  specialty_or_category = excluded.specialty_or_category,
  searchable_text = excluded.searchable_text,
  updated_at = excluded.updated_at;
