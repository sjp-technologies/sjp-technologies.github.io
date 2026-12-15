-- Complete the already-published Prof. Dr. Binoy Paul Max Hospital chamber.
-- Preserve the existing doctor ID and every other chamber entry; only fill verified blank schedule fields.
UPDATE doctors
SET chamber_locations_json = (
  SELECT json_group_array(
    json(
      CASE
        WHEN instr(lower(COALESCE(json_extract(e.value,'$.facility_name'),'')),'max')>0
         AND instr(lower(COALESCE(json_extract(e.value,'$.address'),'')),'mehedibag')>0
         AND (json_extract(e.value,'$.days') IS NULL OR trim(COALESCE(json_extract(e.value,'$.hours'),''))='')
        THEN json_set(
          e.value,
          '$.days','Saturday, Sunday, Monday, Tuesday, Wednesday',
          '$.hours','3:30 PM–4:30 PM (Saturday–Wednesday); Thursday and Friday বন্ধ',
          '$.appointment_phone','+8801713998199'
        )
        ELSE e.value
      END
    )
  )
  FROM json_each(doctors.chamber_locations_json) e
)
WHERE id='cmc-gastro-binoy-paul'
  AND json_valid(chamber_locations_json)=1
  AND EXISTS (
    SELECT 1 FROM json_each(doctors.chamber_locations_json) e
    WHERE instr(lower(COALESCE(json_extract(e.value,'$.facility_name'),'')),'max')>0
      AND instr(lower(COALESCE(json_extract(e.value,'$.address'),'')),'mehedibag')>0
      AND (json_extract(e.value,'$.days') IS NULL OR trim(COALESCE(json_extract(e.value,'$.hours'),''))='')
  );

UPDATE doctors
SET updated_at='2026-12-15T20:30:00.000+06:00',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-gastro-binoy-paul'
  AND EXISTS (
    SELECT 1 FROM json_each(doctors.chamber_locations_json) e
    WHERE instr(lower(COALESCE(json_extract(e.value,'$.facility_name'),'')),'max')>0
      AND instr(lower(COALESCE(json_extract(e.value,'$.address'),'')),'mehedibag')>0
      AND json_extract(e.value,'$.hours') LIKE '3:30 PM–4:30 PM%'
  );

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Max Hospital Mehedibag Chawkbazar 3:30 PM 4:30 PM'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' max hospital mehedibag chawkbazar 3:30 4:30'),
    updated_at='2026-12-15T20:30:00.000+06:00'
WHERE entity_type='doctor' AND entity_id='cmc-gastro-binoy-paul';
