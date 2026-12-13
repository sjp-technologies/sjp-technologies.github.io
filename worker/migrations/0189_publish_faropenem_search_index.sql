-- 0189: Finalize Faropenem public catalogue publication and make the generic searchable.
-- Idempotent across D1 and the pinned Turso mirror. DGDA registry matching remains not_checked.
UPDATE medicine_brands
SET verification_status='verified',
    registry_match_status='not_checked',
    registry_match_note_bn='বিশ্বস্ত বাংলাদেশি ওষুধ ক্যাটালগে প্রকাশিত ব্র্যান্ড তথ্য; DGDA registry match দাবি করা হচ্ছে না।',
    last_verified_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-faropenem'
  AND id IN (
    'faropenem-farobac-150','faropenem-farobac-200',
    'faropenem-farobest-150','faropenem-farobest-200',
    'faropenem-faromax-150','faropenem-faromax-200',
    'faropenem-faronex-150','faropenem-faronex-200',
    'faropenem-faropen-150','faropenem-faropen-200',
    'faropenem-farospec-150','faropenem-farospec-200',
    'faropenem-farpem-150','faropenem-farpem-200',
    'faropenem-kaipen-150','faropenem-kaipen-200',
    'faropenem-nemotis-150','faropenem-nemotis-200',
    'faropenem-neopem-150','faropenem-neopem-200',
    'faropenem-novofar-150','faropenem-novofar-200',
    'faropenem-orfanem-150','faropenem-orfanem-200',
    'faropenem-unipem-150','faropenem-unipem-200'
  );

INSERT INTO search_index (
  entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,
  aliases_banglish_json,normalized_tokens,specialty_or_category,searchable_text
)
SELECT
  'medicine',m.id,m.generic_name_bn,m.generic_name_en,
  '["ফ্যারোপেনেম","ফারোপেনেম"]',
  '["Faropenem","Faropenem sodium","Faropenem tablet"]',
  '["faropenem","faropenam","faropenem sodium"]',
  'faropenem faropenam faropenem sodium ফ্যারোপেনেম ফারোপেনেম',
  'Antibacterial',
  'Faropenem Faropenem sodium Faropenem tablet ফ্যারোপেনেম ফারোপেনেম ' ||
  COALESCE((SELECT group_concat(brand_name_en,' ') FROM medicine_brands
    WHERE medicine_id=m.id AND verification_status='verified'),'')
FROM medicines m
WHERE m.id='gen-faropenem'
ON CONFLICT(entity_type,entity_id) DO UPDATE SET
  display_bn=excluded.display_bn,
  display_en=excluded.display_en,
  aliases_bn_json=excluded.aliases_bn_json,
  aliases_en_json=excluded.aliases_en_json,
  aliases_banglish_json=excluded.aliases_banglish_json,
  normalized_tokens=excluded.normalized_tokens,
  specialty_or_category=excluded.specialty_or_category,
  searchable_text=excluded.searchable_text,
  updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now');

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
SELECT 'system-curation','publish_faropenem_public_search_catalogue','medicine','gen-faropenem',
 json_object('verified_brands',COUNT(*),'distinct_brands',COUNT(DISTINCT brand_name_en),
 'search_index','upserted','registry_match_status','not_checked')
FROM medicine_brands
WHERE medicine_id='gen-faropenem' AND verification_status='verified';
