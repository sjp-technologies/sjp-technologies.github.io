-- 0127: ensure every already-published doctor is discoverable through the public search index.
-- Preserve existing aliases and location metadata; rebuild searchable text from the doctor record.
INSERT INTO search_index (
  entity_type, entity_id, display_bn, display_en,
  aliases_bn_json, aliases_en_json, aliases_banglish_json,
  normalized_tokens, district, area, specialty_or_category,
  searchable_text, geography_node_id, updated_at
)
SELECT
  'doctor',
  d.id,
  d.name_bn,
  d.name_en,
  COALESCE(si.aliases_bn_json,'[]'),
  CASE
    WHEN COALESCE(si.aliases_en_json,'[]')='[]' AND d.name_en IS NOT NULL
      THEN json_array(d.name_en)
    ELSE COALESCE(si.aliases_en_json,'[]')
  END,
  CASE
    WHEN COALESCE(si.aliases_banglish_json,'[]')='[]' AND d.name_en IS NOT NULL
      THEN json_array(lower(d.name_en))
    ELSE COALESCE(si.aliases_banglish_json,'[]')
  END,
  trim(COALESCE(d.name_bn,'')||' '||COALESCE(d.name_en,'')||' '||
       COALESCE(d.degrees_bn,'')||' '||COALESCE(d.degrees_en,'')||' '||
       COALESCE(d.specialties_json,'')||' '||
       COALESCE(si.normalized_tokens,'')),
  COALESCE(si.district,
    CASE WHEN g.node_type='district' THEN g.name_en
         WHEN gp.node_type='district' THEN gp.name_en
         ELSE NULL END),
  COALESCE(si.area,CASE WHEN g.node_type IN ('area','thana','upazila','city_corporation') THEN g.name_en ELSE NULL END),
  COALESCE(si.specialty_or_category, json_extract(d.specialties_json,'$[0]')),
  trim(COALESCE(d.name_bn,'')||' '||COALESCE(d.name_en,'')||' '||
       COALESCE(d.degrees_bn,'')||' '||COALESCE(d.degrees_en,'')||' '||
       COALESCE(d.specialties_json,'')||' '||
       COALESCE(si.searchable_text,'')),
  COALESCE(d.geography_node_id,si.geography_node_id),
  strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM doctors d
LEFT JOIN search_index si ON si.entity_type='doctor' AND si.entity_id=d.id
LEFT JOIN geography_nodes g ON g.id=d.geography_node_id
LEFT JOIN geography_nodes gp ON gp.id=g.parent_id
WHERE d.verification_status='verified'
ON CONFLICT(entity_type,entity_id) DO UPDATE SET
  display_bn=excluded.display_bn,
  display_en=excluded.display_en,
  aliases_bn_json=excluded.aliases_bn_json,
  aliases_en_json=excluded.aliases_en_json,
  aliases_banglish_json=excluded.aliases_banglish_json,
  normalized_tokens=excluded.normalized_tokens,
  district=excluded.district,
  area=excluded.area,
  specialty_or_category=excluded.specialty_or_category,
  searchable_text=excluded.searchable_text,
  geography_node_id=excluded.geography_node_id,
  updated_at=excluded.updated_at;

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
SELECT 'system-curation','rebuild_verified_doctor_search_index','doctor','doctor-search-index-2026-12-08',
       json_object('verified_doctors',(SELECT COUNT(*) FROM doctors WHERE verification_status='verified'),
                   'indexed_verified_doctors',(SELECT COUNT(*) FROM doctors d JOIN search_index si ON si.entity_type='doctor' AND si.entity_id=d.id WHERE d.verification_status='verified'),
                   'total_doctor_records',(SELECT COUNT(*) FROM doctors),
                   'scope','search index only; no doctor status or clinical data changed');
