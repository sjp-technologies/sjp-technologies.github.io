-- 0347: merge the five owner-approved duplicate doctor pairs from the 202-entry audit.
-- The Rezaul Karim name search also found a distinct Abul Mansur Mohammad Rezaul Karim;
-- that third doctor is intentionally excluded and remains untouched.

CREATE TEMP TABLE _doctor_merge_map (
  keeper_id TEXT NOT NULL,
  duplicate_id TEXT NOT NULL UNIQUE,
  pair_key TEXT NOT NULL
);
INSERT INTO _doctor_merge_map VALUES
('cmc-faculty-mohammad-masud-karim','cmc-surgery-mohammad-masud-karim','53+167'),
('cmc-medicine-mohammad-yunus','cmc-faculty-mohammed-yunus','57+88'),
('cmc-medicine-muhammad-habib-hassan','cmc-faculty-muhammad-habib-hassan','58+95'),
('cmc-medicine-mohammad-rezaul-karim','cmc-medicine-mohammed-rezaul-karim','87+94'),
('cmc-medicine-mohammed-jashim-uddin','cmc-faculty-mohammed-jashim-uddin','55+92');

-- Strictly require all ten selected records, and do not include the distinct Abul Mansur profile.
CREATE TEMP TABLE _doctor_merge_guard (
  ok INTEGER NOT NULL CHECK (ok=1)
);
INSERT INTO _doctor_merge_guard
SELECT CASE
 WHEN (SELECT COUNT(*) FROM _doctor_merge_map)=5
  AND (SELECT COUNT(*) FROM doctors d WHERE d.id IN
       (SELECT keeper_id FROM _doctor_merge_map UNION SELECT duplicate_id FROM _doctor_merge_map))=10
  AND NOT EXISTS (SELECT 1 FROM _doctor_merge_map m JOIN doctors d ON d.id=m.duplicate_id
                  WHERE m.pair_key='87+94' AND d.id='cmc-medicine-abul-mansur-rezaul-karim')
 THEN 1 ELSE 0 END;

-- Permanent before/after audit trail for each removed duplicate row.
INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,before_snapshot,after_snapshot)
SELECT 'owner','OWNER_APPROVED_DOCTOR_DUPLICATE_MERGE','doctors',d.id,
       json_object('id',d.id,'name_bn',d.name_bn,'name_en',d.name_en,
                   'degrees_bn',d.degrees_bn,'degrees_en',d.degrees_en,
                   'designation',d.designation,'specialties_json',d.specialties_json,
                   'chamber_locations_json',d.chamber_locations_json,
                   'workplace_ids_json',d.workplace_ids_json),
       json_object('merged_into',m.keeper_id,'pair_key',m.pair_key,
                   'merged_at',strftime('%Y-%m-%dT%H:%M:%fZ','now'))
FROM doctors d JOIN _doctor_merge_map m ON m.duplicate_id=d.id;

-- Consolidate clinical fields and preserve every distinct chamber entry.
UPDATE doctors AS k
SET degrees_bn=COALESCE(NULLIF(k.degrees_bn,''),(SELECT d.degrees_bn FROM doctors d JOIN _doctor_merge_map m ON m.duplicate_id=d.id WHERE m.keeper_id=k.id)),
    degrees_en=COALESCE(NULLIF(k.degrees_en,''),(SELECT d.degrees_en FROM doctors d JOIN _doctor_merge_map m ON m.duplicate_id=d.id WHERE m.keeper_id=k.id)),
    specialties_json=(
      SELECT json_group_array(value) FROM (
        SELECT DISTINCT j.value AS value
        FROM _doctor_merge_map m
        JOIN doctors d ON d.id=m.duplicate_id
        JOIN json_each(COALESCE(k.specialties_json,'[]')) j
        WHERE m.keeper_id=k.id
        UNION
        SELECT DISTINCT j.value AS value
        FROM _doctor_merge_map m
        JOIN doctors d ON d.id=m.duplicate_id
        JOIN json_each(COALESCE(d.specialties_json,'[]')) j
        WHERE m.keeper_id=k.id
      )
    ),
    chamber_locations_json=(
      SELECT json_group_array(json(chamber)) FROM (
        SELECT DISTINCT j.value AS chamber
        FROM json_each(COALESCE(k.chamber_locations_json,'[]')) j
        WHERE COALESCE(json_extract(j.value,'$.facility_name'),'') NOT IN ('','পাওয়া যায় নি','Not available')
        UNION
        SELECT DISTINCT j.value AS chamber
        FROM _doctor_merge_map m JOIN doctors d ON d.id=m.duplicate_id
        JOIN json_each(COALESCE(d.chamber_locations_json,'[]')) j
        WHERE m.keeper_id=k.id
          AND COALESCE(json_extract(j.value,'$.facility_name'),'') NOT IN ('','পাওয়া যায় নি','Not available')
      )
    ),
    workplace_ids_json=COALESCE(k.workplace_ids_json,
      (SELECT d.workplace_ids_json FROM doctors d JOIN _doctor_merge_map m ON m.duplicate_id=d.id WHERE m.keeper_id=k.id)),
    appointment_phone_public=COALESCE(k.appointment_phone_public,
      (SELECT d.appointment_phone_public FROM doctors d JOIN _doctor_merge_map m ON m.duplicate_id=d.id WHERE m.keeper_id=k.id)),
    profile_image=COALESCE(NULLIF(k.profile_image,'https://medisondhan.github.io/assets/doctor-placeholder.svg'),
      (SELECT d.profile_image FROM doctors d JOIN _doctor_merge_map m ON m.duplicate_id=d.id WHERE m.keeper_id=k.id),k.profile_image),
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
    updated_by='owner',
    data_version=COALESCE(k.data_version,0)+1
WHERE k.id IN (SELECT keeper_id FROM _doctor_merge_map);

-- Keep the canonical search row and incorporate duplicate search text before removing duplicate rows.
UPDATE search_index AS k
SET searchable_text=trim(COALESCE(k.searchable_text,'')||' '||
  COALESCE((SELECT d.searchable_text FROM search_index d
            JOIN _doctor_merge_map m ON m.duplicate_id=d.entity_id
            WHERE m.keeper_id=k.entity_id LIMIT 1),'')),
    normalized_tokens=trim(COALESCE(k.normalized_tokens,'')||' '||
  COALESCE((SELECT d.normalized_tokens FROM search_index d
            JOIN _doctor_merge_map m ON m.duplicate_id=d.entity_id
            WHERE m.keeper_id=k.entity_id LIMIT 1),'')),
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE k.entity_type='doctor' AND k.entity_id IN (SELECT keeper_id FROM _doctor_merge_map);

INSERT OR IGNORE INTO master_data_identity_aliases(entity_type,entity_id,alias_name,alias_key,source,created_at)
SELECT a.entity_type,m.keeper_id,a.alias_name,a.alias_key,'merged_duplicate',a.created_at
FROM master_data_identity_aliases a JOIN _doctor_merge_map m ON m.duplicate_id=a.entity_id
WHERE a.entity_type='doctor';

DELETE FROM search_index WHERE entity_type='doctor'
 AND entity_id IN (SELECT duplicate_id FROM _doctor_merge_map);
DELETE FROM master_data_identity_aliases WHERE entity_type='doctor'
 AND entity_id IN (SELECT duplicate_id FROM _doctor_merge_map);
DELETE FROM master_data_identity WHERE entity_type='doctor'
 AND entity_id IN (SELECT duplicate_id FROM _doctor_merge_map);
DELETE FROM admin_content_state WHERE entity_type='doctor'
 AND entity_id IN (SELECT duplicate_id FROM _doctor_merge_map);
DELETE FROM doctors WHERE id IN (SELECT duplicate_id FROM _doctor_merge_map);

-- Final assertions: five canonical doctors remain, duplicates and their public indexes are gone.
CREATE TEMP TABLE _doctor_merge_verify (ok INTEGER NOT NULL CHECK(ok=1));
INSERT INTO _doctor_merge_verify
SELECT CASE WHEN
 (SELECT COUNT(*) FROM doctors WHERE id IN (SELECT keeper_id FROM _doctor_merge_map))=5
 AND (SELECT COUNT(*) FROM doctors WHERE id IN (SELECT duplicate_id FROM _doctor_merge_map))=0
 AND (SELECT COUNT(*) FROM search_index WHERE entity_type='doctor' AND entity_id IN (SELECT duplicate_id FROM _doctor_merge_map))=0
 AND (SELECT COUNT(*) FROM master_data_identity WHERE entity_type='doctor' AND entity_id IN (SELECT duplicate_id FROM _doctor_merge_map))=0
 AND (SELECT COUNT(*) FROM master_data_identity_aliases WHERE entity_type='doctor' AND entity_id IN (SELECT duplicate_id FROM _doctor_merge_map))=0
 AND (SELECT COUNT(*) FROM doctors WHERE id='cmc-medicine-abul-mansur-rezaul-karim')=1
THEN 1 ELSE 0 END;
