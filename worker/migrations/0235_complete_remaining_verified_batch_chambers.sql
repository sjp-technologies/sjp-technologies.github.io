-- 0235: Complete additional independently corroborated chamber locations in the current 10-doctor batch.
-- No unverified phone numbers are added. Existing chamber records are preserved and deduplicated by facility/address.

UPDATE doctors
SET chamber_locations_json=json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',
  json('{"facility_name":"Belle Vue Hospital","address":"Prabartak Hill, 12/12, O.R. Nizam Road, Panchlaish, Chattogram","room":"Not published","days":"Saturday–Thursday","hours":"5:00 PM–8:00 PM","appointment_phone":"031652378"}')),
  source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),
  '$[#]',json('{"title":"Dr. Shiba Prasad Nandy chamber locations","publisher":"RogirBondhu","source_url":"https://rogirbondhu.com/doctors/dr-shiba-prasad-nandy","accessed_at":"2026-12-17","note":"Max Hospital phone omitted pending independent confirmation; Belle Vue number is listed specifically for Belle Vue."}')),
  updated_at='2026-12-17T13:00:00.000Z',updated_by='source-enrichment',data_version=COALESCE(data_version,0)+1
WHERE id='chattogram-popular-shiba-prasad-nandy'
AND NOT EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]'))
 WHERE lower(COALESCE(json_extract(value,'$.facility_name'),'')) LIKE '%belle vue%');

UPDATE doctors
SET chamber_locations_json=json_insert(COALESCE(NULLIF(chamber_locations_json,''),'[]'),'$[#]',
  json('{"facility_name":"Rangpur Medical College Hospital","address":"45 Medical College Road, Rangpur","room":"Not published","days":"Saturday, Sunday, Tuesday, Wednesday, Thursday, Friday","hours":"9:00 AM–1:00 PM","appointment_phone":null}')),
  source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),
  '$[#]',json('{"title":"Prof. Dr. Amaresh Chandra Shaha chamber schedule","publisher":"RogirBondhu; RatingsBD","source_url":"https://rogirbondhu.com/doctors/amaresh-chandra-shaha-medicine-specialist","accessed_at":"2026-12-17","note":"Hospital chamber hours are listed separately from the Popular Diagnostic Centre chamber."}')),
  updated_at='2026-12-17T13:00:00.000Z',updated_by='source-enrichment',data_version=COALESCE(data_version,0)+1
WHERE id='rangpur-popular-amaresh-chandra-saha'
AND NOT EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]'))
 WHERE lower(COALESCE(json_extract(value,'$.facility_name'),'')) LIKE '%rangpur medical college%');

UPDATE doctors
SET chamber_locations_json=(
  SELECT json_group_array(
    CASE WHEN lower(COALESCE(json_extract(value,'$.facility_name'),'')) LIKE '%rangpur medical college hospital%'
      THEN json_set(value,'$.address','45 Medical College Road, Rangpur')
      ELSE value END
  )
  FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]'))
),
source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),
  '$[#]',json('{"title":"Prof. Dr. Devendra Nath Sarkar hospital chamber listing","publisher":"RogirBondhu; RatingsBD","source_url":"https://rogirbondhu.com/doctors/dr-devendra-nath-sarkar","accessed_at":"2026-12-17","note":"Hospital schedule reported as 10:00 AM–2:00 PM; appointment phone intentionally omitted because it was not independently verified."}')),
updated_at='2026-12-17T13:00:00.000Z',updated_by='source-enrichment',data_version=COALESCE(data_version,0)+1
WHERE id='rangpur-popular-devendra-nath-sarkar'
AND EXISTS (SELECT 1 FROM json_each(COALESCE(NULLIF(chamber_locations_json,''),'[]'))
 WHERE lower(COALESCE(json_extract(value,'$.facility_name'),'')) LIKE '%rangpur medical college hospital%');

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'')||' Belle Vue Hospital Prabartak Hill O R Nizam Road Panchlaish Rangpur Medical College Hospital 45 Medical College Road'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'')||' belle vue hospital prabartak hill o r nizam road panchlaish rangpur medical college hospital 45 medical college road'),
    updated_at='2026-12-17T13:00:00.000Z'
WHERE entity_type='doctor'
AND entity_id IN ('chattogram-popular-shiba-prasad-nandy','rangpur-popular-amaresh-chandra-saha','rangpur-popular-devendra-nath-sarkar');
