-- 0232: Remove chamber phone numbers that could not be independently confirmed.
-- Keep chamber identity, address, schedule and source provenance unchanged.
UPDATE doctors
SET chamber_locations_json=json_remove(
  chamber_locations_json,
  '$[' || (
    SELECT key FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]'))
    WHERE lower(COALESCE(json_extract(value,'$.facility_name'),'')) LIKE '%max hospital%'
    LIMIT 1
  ) || '].appointment_phone'
),
updated_at='2026-12-17T12:00:00.000Z',
updated_by='source-correction',
data_version=COALESCE(data_version,0)+1
WHERE id='chattogram-popular-shiba-prasad-nandy'
AND EXISTS (
  SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]'))
  WHERE lower(COALESCE(json_extract(value,'$.facility_name'),'')) LIKE '%max hospital%'
    AND json_extract(value,'$.appointment_phone') IS NOT NULL
);

UPDATE doctors
SET chamber_locations_json=json_remove(
  chamber_locations_json,
  '$[' || (
    SELECT key FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]'))
    WHERE lower(COALESCE(json_extract(value,'$.facility_name'),'')) LIKE '%rangpur medical college hospital%'
    LIMIT 1
  ) || '].appointment_phone'
),
updated_at='2026-12-17T12:00:00.000Z',
updated_by='source-correction',
data_version=COALESCE(data_version,0)+1
WHERE id='rangpur-popular-devendra-nath-sarkar'
AND EXISTS (
  SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]'))
  WHERE lower(COALESCE(json_extract(value,'$.facility_name'),'')) LIKE '%rangpur medical college hospital%'
    AND json_extract(value,'$.appointment_phone') IS NOT NULL
);
