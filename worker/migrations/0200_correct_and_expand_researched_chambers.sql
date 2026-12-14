-- Correct Rangpur chamber schedules against individual HealthIndex profiles;
-- add identity-matched Chattogram neurosurgeon chamber profile.
UPDATE doctors
SET
 chamber_locations_json = CASE id
  WHEN 'rangpur-shafiqus-saleheen' THEN '[{"facility_name":"Popular Diagnostic Centre Ltd. (Rangpur Branch, Unit-01)","address":"House 77/1, Road 01, Dhap, Jail Road, Rangpur-5400","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"5:30 PM–9:00 PM","appointment_phone":"09666-787813"}]'
  WHEN 'rangpur-raihan-ahmad' THEN '[{"facility_name":"Popular Diagnostic Centre Ltd. (Rangpur Branch, Unit-01)","address":"Unit-04, Jail Road, Dhap, Rangpur-5400","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"4:00 PM–9:00 PM","appointment_phone":"09666-787813"}]'
  WHEN 'rangpur-rajkumar-roy' THEN '[{"facility_name":"Popular Diagnostic Centre Ltd. (Rangpur Branch, Unit-01)","address":"77/1, Jail Road, Dhap, Rangpur-5400","room":"প্রকাশিত নয়","days":"Every day","hours":"4:00 PM–8:00 PM","appointment_phone":"09666-787813"}]'
  WHEN 'rpmc-md-zahurul-haque' THEN '[{"facility_name":"Popular Diagnostic Centre Ltd. (Rangpur Branch, Unit-01)","address":"77/1, Road 01, Dhap, Jail Road, Rangpur-5400","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"3:00 PM–9:00 PM","appointment_phone":"09666-787813"}]'
  WHEN 'rpmc-md-jahangir-kabir' THEN '[{"facility_name":"Popular Diagnostic Centre Ltd. (Rangpur Branch, Unit-01)","address":"77/1, Road 01, Dhap, Jail Road, Rangpur-5400","room":"প্রকাশিত নয়","days":"Saturday–Thursday; Friday","hours":"4:00 PM–9:00 PM (Saturday–Thursday); 10:00 AM–1:00 PM (Friday)","appointment_phone":"09666-787813"}]'
  WHEN 'cmc-neurosurgery-mahfujul-quader' THEN '[{"facility_name":"Epic Health Care Ltd., East Gate Branch","address":"19, K.B. Fazlul Kader Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"7:00 PM–10:00 PM","appointment_phone":"01854-092936"},{"facility_name":"Ibn Sina Diagnostic & Consultation Center, Chattogram","address":"House 12/A, Road 02, Katalgonj, Panchlaish, Chattogram; Room 810, Level 8","room":"810, Level 8","days":"Sunday–Thursday","hours":"7:30 PM–9:00 PM","appointment_phone":"01854-092936"}]'
  ELSE chamber_locations_json
 END,
 appointment_phone_public = CASE
  WHEN id IN ('rangpur-shafiqus-saleheen','rangpur-raihan-ahmad','rangpur-rajkumar-roy','rpmc-md-zahurul-haque','rpmc-md-jahangir-kabir') THEN '09666-787813'
  WHEN id='cmc-neurosurgery-mahfujul-quader' THEN '01854-092936'
  ELSE appointment_phone_public
 END,
 source_refs_json = CASE
  WHEN id='rangpur-shafiqus-saleheen' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Popular Diagnostic Centre Rangpur Unit-01 — doctor schedule","publisher":"HealthIndex BD","source_url":"https://healthindex.bd/en/hospital/popular-diagnostic-centre-ltd-rangpur-branch-unit-01","accessed_at":"2026-12-15"}'))
  WHEN id='rangpur-raihan-ahmad' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Raihan Ahmad — Rangpur chamber profile","publisher":"HealthIndex BD","source_url":"https://healthindex.bd/en/doctor/raihan-ahmad-neurologist","accessed_at":"2026-12-15"}'))
  WHEN id='rangpur-rajkumar-roy' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Rajkumar Roy — Rangpur chamber profile","publisher":"HealthIndex BD","source_url":"https://healthindex.bd/en/doctor/rajkumar-roy-neurosurgeon","accessed_at":"2026-12-15"}'))
  WHEN id='rpmc-md-zahurul-haque' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Zahurul Haque — Rangpur chamber profile","publisher":"HealthIndex BD","source_url":"https://healthindex.bd/en/doctor/zahurul-haque-urologist","accessed_at":"2026-12-15"}'))
  WHEN id='rpmc-md-jahangir-kabir' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Md. Jahangir Kabir Polash — Rangpur chamber profile","publisher":"HealthIndex BD","source_url":"https://healthindex.bd/en/doctor/md-jahangir-kabir-polash-medicine-specialist","accessed_at":"2026-12-15"}'))
  WHEN id='cmc-neurosurgery-mahfujul-quader' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Mahfujul Quader — Chattogram chamber profile","publisher":"HealthIndex BD","source_url":"https://healthindex.bd/en/doctor/mahfujul-quader-neurosurgeon","accessed_at":"2026-12-15"}'))
  ELSE source_refs_json
 END,
 updated_at='2026-12-15T18:45:00.000Z',
 updated_by='system-curation',
 data_version=COALESCE(data_version,0)+1
WHERE id IN ('rangpur-shafiqus-saleheen','rangpur-raihan-ahmad','rangpur-rajkumar-roy','rpmc-md-zahurul-haque','rpmc-md-jahangir-kabir','cmc-neurosurgery-mahfujul-quader');

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' ' || COALESCE((SELECT group_concat(json_extract(value,'$.facility_name') || ' ' || json_extract(value,'$.address') || ' ' || json_extract(value,'$.hours') || ' ' || json_extract(value,'$.appointment_phone'),' ') FROM json_each((SELECT chamber_locations_json FROM doctors WHERE doctors.id=search_index.entity_id))),' ')),
 normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' ' || COALESCE((SELECT group_concat(json_extract(value,'$.facility_name') || ' ' || json_extract(value,'$.address') || ' ' || json_extract(value,'$.hours') || ' ' || json_extract(value,'$.appointment_phone'),' ') FROM json_each((SELECT chamber_locations_json FROM doctors WHERE doctors.id=search_index.entity_id))),' ')),
 updated_at='2026-12-15T18:45:00.000Z'
WHERE entity_type='doctor' AND entity_id IN ('rangpur-shafiqus-saleheen','rangpur-raihan-ahmad','rangpur-rajkumar-roy','rpmc-md-zahurul-haque','rpmc-md-jahangir-kabir','cmc-neurosurgery-mahfujul-quader');
