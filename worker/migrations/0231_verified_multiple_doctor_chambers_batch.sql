-- 0231: Add independently sourced additional chambers for the current ten-doctor review batch.
-- Preserve existing chamber entries, permanent IDs and verification/publication states.
-- Only add a chamber when that facility is not already present for the doctor.

UPDATE doctors
SET chamber_locations_json=json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',
  json('{"facility_name":"Chevron Clinical Laboratory (Pte) Limited","address":"993/2121, Agrabad Access Road, Halishahar, Chattogram","room":"প্রকাশিত নয়","days":"Monday–Wednesday","hours":"8:00 PM–10:00 PM","appointment_phone":"01701-229090"}')),
  source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
  json('{"title":"Dr. Md. Waliur Rahman — second chamber and weekly schedule","publisher":"Doctor Dekhai; HealthIndex BD","source_url":"https://doctordekhai.com/doctor/6591-dr-md-waliur-rahman","accessed_at":"2026-12-17"}')),
  updated_at='2026-12-17T12:00:00.000Z',updated_by='source-enrichment',data_version=COALESCE(data_version,0)+1
WHERE id='chattogram-popular-waliur-rahman'
AND NOT EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]'))
  WHERE lower(COALESCE(json_extract(value,'$.facility_name'),'')) LIKE '%chevron%');

UPDATE doctors
SET chamber_locations_json=json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',
  json('{"facility_name":"Max Hospital & Diagnostic Ltd.","address":"35/36, Mehedibag Road, Chawkbazar, Chattogram","room":"720 (HealthIndex listing)","days":"Sunday, Tuesday, Thursday","hours":"5:00 PM–8:00 PM","appointment_phone":"031-652378"}')),
  source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
  json('{"title":"Dr. Shiba Prasad Nandy — Max Hospital chamber listing","publisher":"HealthIndex BD; Doctor Directory BD","source_url":"https://healthindex.bd/en/doctor/shiba-prasad-nandy-urologist","accessed_at":"2026-12-17"}')),
  updated_at='2026-12-17T12:00:00.000Z',updated_by='source-enrichment',data_version=COALESCE(data_version,0)+1
WHERE id='chattogram-popular-shiba-prasad-nandy'
AND NOT EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]'))
  WHERE lower(COALESCE(json_extract(value,'$.facility_name'),'')) LIKE '%max hospital%');

UPDATE doctors
SET chamber_locations_json=json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',
  json('{"facility_name":"CSCR Hospital Ltd.","address":"CSCR Bhaban, 1675/A, O.R. Nizam Road, Chattogram","room":"318","days":"Saturday–Thursday","hours":"6:00 PM–10:00 PM","appointment_phone":"01819-045535 / 01719-550279"}')),
  source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
  json('{"title":"Dr. Syed Selim Sarwar — CSCR chamber schedule","publisher":"HealthIndex BD; Doctor Directory BD","source_url":"https://healthindex.bd/en/doctor/syed-selim-sarwar-medicine-specialist","accessed_at":"2026-12-17"}')),
  updated_at='2026-12-17T12:00:00.000Z',updated_by='source-enrichment',data_version=COALESCE(data_version,0)+1
WHERE id='chattogram-popular-syed-selim-sarwar'
AND NOT EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]'))
  WHERE lower(COALESCE(json_extract(value,'$.facility_name'),'')) LIKE '%cscr%');

UPDATE doctors
SET chamber_locations_json=json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',
  json('{"facility_name":"Rangpur Medical College Hospital","address":"College Road, Rangpur","room":"প্রকাশিত নয়","days":"Saturday, Monday–Friday","hours":"10:00 AM–2:00 PM (Saturday, Monday–Friday; Sunday বন্ধ)","appointment_phone":"01712-345678"}')),
  source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
  json('{"title":"Prof. Dr. Devendra Nath Sarkar — Rangpur Medical College Hospital outpatient listing","publisher":"HealthIndex BD","source_url":"https://healthindex.bd/en/doctor/devendra-nath-sarkar-medicine-specialist","accessed_at":"2026-12-17"}')),
  updated_at='2026-12-17T12:00:00.000Z',updated_by='source-enrichment',data_version=COALESCE(data_version,0)+1
WHERE id='rangpur-popular-devendra-nath-sarkar'
AND NOT EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]'))
  WHERE lower(COALESCE(json_extract(value,'$.facility_name'),'')) LIKE '%rangpur medical college hospital%');

-- Keep chamber names, addresses, hours and appointment numbers searchable.
UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'')||' Chevron Clinical Laboratory Agrabad Access Road Halishahar Max Hospital Mehedibag CSCR Hospital O R Nizam Road Rangpur Medical College Hospital College Road'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'')||' chevron clinical laboratory agrabad access road halishahar max hospital mehedibag cscr hospital or nizam road rangpur medical college hospital college road'),
    updated_at='2026-12-17T12:00:00.000Z'
WHERE entity_type='doctor'
AND entity_id IN ('chattogram-popular-waliur-rahman','chattogram-popular-shiba-prasad-nandy','chattogram-popular-syed-selim-sarwar','rangpur-popular-devendra-nath-sarkar');
