-- 0237: restore Mahfuj-Ul-Anwar to the public doctor search index.
-- 0234 updated his doctor profile/search text but used UPDATE only; it did not
-- create the search_index row when that identity had no prior index entry.
-- This upsert preserves existing aliases/location metadata and does not alter
-- doctor verification or profile fields.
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
       COALESCE(d.designation_en,'')||' '||COALESCE(d.institution,'')||' '||
       COALESCE(d.specialties_json,'')||' '||COALESCE(si.normalized_tokens,'')),
  COALESCE(si.district,
    CASE WHEN g.node_type='district' THEN g.name_en
         WHEN gp.node_type='district' THEN gp.name_en
         ELSE NULL END),
  COALESCE(si.area,CASE WHEN g.node_type IN ('area','thana','upazila','city_corporation') THEN g.name_en ELSE NULL END),
  COALESCE(si.specialty_or_category, json_extract(d.specialties_json,'$[0]')),
  trim(COALESCE(d.name_bn,'')||' '||COALESCE(d.name_en,'')||' '||
       COALESCE(d.degrees_bn,'')||' '||COALESCE(d.degrees_en,'')||' '||
       COALESCE(d.designation_en,'')||' '||COALESCE(d.institution,'')||' '||
       COALESCE(d.specialties_json,'')||' '||COALESCE(si.searchable_text,'')),
  COALESCE(d.geography_node_id,si.geography_node_id),
  strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM doctors d
LEFT JOIN search_index si ON si.entity_type='doctor' AND si.entity_id=d.id
LEFT JOIN geography_nodes g ON g.id=d.geography_node_id
LEFT JOIN geography_nodes gp ON gp.id=g.parent_id
WHERE d.id='rpmc-md-mahfuj-ul-anwar'
  AND d.verification_status='verified'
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
SELECT 'system-curation','restore_doctor_search_index','doctor','rpmc-md-mahfuj-ul-anwar',
       json_object('indexed',EXISTS(SELECT 1 FROM search_index WHERE entity_type='doctor' AND entity_id='rpmc-md-mahfuj-ul-anwar'),
                   'reason','0234 updated search_index but did not INSERT when row was absent');
-- Re-trigger production migration workflow after the D1 daily quota reset.
