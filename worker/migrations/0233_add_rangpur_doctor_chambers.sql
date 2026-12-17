-- 0233: Add independently corroborated chambers for the current doctor batch.
-- Do not infer a chamber for Mahfuj-Ul-Anwar where no reliable public listing was found.
-- Keep conflicting source schedules as provenance; do not overwrite existing entries.

UPDATE doctors
SET chamber_locations_json=json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',
  json('{"facility_name":"Doctor''s Diagnostic Centre Unit-2","address":"Dhap, Jail Road, Rangpur","room":"Not published","days":"Saturday–Thursday","hours":"4:00 PM–9:00 PM (Friday closed)","appointment_phone":"01791855246"}')),
  source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
  json('{"title":"Dr. Md. Abu Zahid Bosunia chamber listing","publisher":"DoctorBangladesh; Doctor Directory BD","source_url":"https://doctorbangladesh.bd/doctors/dr-md-abu-zahid-bosunia","accessed_at":"2026-12-17"}')),
  updated_at='2026-12-17T12:30:00.000Z',updated_by='source-enrichment',data_version=COALESCE(data_version,0)+1
WHERE id='rpmc-md-abu-zahid'
AND NOT EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]'))
 WHERE lower(COALESCE(json_extract(value,'$.facility_name'),'')) LIKE '%doctor%diagnostic%');

UPDATE doctors
SET chamber_locations_json=json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',
  json('{"facility_name":"Islami Bank Community Hospital Rangpur Ltd.","address":"Jail Road, Dhap, Rangpur","room":"Not published","days":"Saturday–Thursday","hours":"4:00 PM–8:00 PM (Friday closed)","appointment_phone":"01750-908297"}')),
  source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
  json('{"title":"Dr. Md. Abu Zahid Basunia alternate chamber listing","publisher":"HealthIndex BD; Doctor Directory BD","source_url":"https://healthindex.bd/en/doctor/md-abu-zahid-basunia-cardiologist","accessed_at":"2026-12-17"}')),
  updated_at='2026-12-17T12:30:00.000Z',updated_by='source-enrichment',data_version=COALESCE(data_version,0)+1
WHERE id='rpmc-md-abu-zahid'
AND NOT EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]'))
 WHERE lower(COALESCE(json_extract(value,'$.facility_name'),'')) LIKE '%islami bank%');

UPDATE doctors
SET chamber_locations_json=json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',
  json('{"facility_name":"Labaid Ltd. (Diagnostics), Rangpur","address":"House #69, Road #01, Dhap, Jail Road, Rangpur","room":"Not published","days":"Saturday, Sunday, Monday, Wednesday, Thursday","hours":"4:00 PM–9:00 PM","appointment_phone":"01766663030 / 01766663099"}')),
  source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
  json('{"title":"Asso. Prof. Dr. Md. Shafiul Alam chamber schedule","publisher":"Doctor Dekhai; DaktarAchen","source_url":"https://doctordekhai.com/doctor/5508-asso-prof-dr-md-shafiul-alam","accessed_at":"2026-12-17","note":"Other directory listings differ on Friday versus Thursday; source-specific schedule conflict retained."}')),
  updated_at='2026-12-17T12:30:00.000Z',updated_by='source-enrichment',data_version=COALESCE(data_version,0)+1
WHERE id='rpmc-md-shafiul-alam'
AND NOT EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]'))
 WHERE lower(COALESCE(json_extract(value,'$.facility_name'),'')) LIKE '%labaid%');

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'')||' Doctors Diagnostic Centre Unit-2 Islami Bank Community Hospital Rangpur Labaid Diagnostics House 69 Dhap Jail Road'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'')||' doctors diagnostic centre unit 2 islami bank community hospital rangpur labaid diagnostics house 69 dhap jail road'),
    updated_at='2026-12-17T12:30:00.000Z'
WHERE entity_type='doctor'
AND entity_id IN ('rpmc-md-abu-zahid','rpmc-md-shafiul-alam');
