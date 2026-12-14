-- Additional identity-matched Rangpur chamber records researched from published chamber rosters.
-- Existing IDs and all non-chamber fields are preserved.
UPDATE doctors
SET
 chamber_locations_json = CASE id
  WHEN 'rangpur-shafiqus-saleheen' THEN '[{"facility_name":"Popular Diagnostic Centre Ltd., Rangpur Branch — Unit 1","address":"77/1, Road No-1, Dhap, Jail Road, Rangpur-5400","room":"তথ্য প্রকাশিত নয়","days":"Saturday–Thursday","hours":"5:30 PM–9:00 PM","appointment_phone":"09666-787813"}]'
  WHEN 'rangpur-raihan-ahmad' THEN '[{"facility_name":"Popular Diagnostic Center, Rangpur — Unit 4","address":"Unit-04, Jail Road, Dhap, Rangpur-5400","room":"তথ্য প্রকাশিত নয়","days":"Saturday–Thursday","hours":"4:00 PM–9:00 PM (Friday বন্ধ)","appointment_phone":"09666-787813"}]'
  WHEN 'rangpur-rajkumar-roy' THEN '[{"facility_name":"Popular Diagnostic Center, Rangpur — Unit 1","address":"77/1, Jail Road, Dhap, Rangpur-5400","room":"তথ্য প্রকাশিত নয়","days":"প্রতিদিন","hours":"4:00 PM–8:00 PM","appointment_phone":"09666-787813"}]'
  WHEN 'rpmc-md-zahurul-haque' THEN '[{"facility_name":"Popular Diagnostic Centre Ltd., Rangpur Branch — Unit 1","address":"77/1, Road No-1, Dhap, Jail Road, Rangpur-5400","room":"তথ্য প্রকাশিত নয়","days":"Saturday–Thursday","hours":"3:00 PM–9:00 PM (Friday বন্ধ)","appointment_phone":"09666-787813"}]'
  WHEN 'rpmc-md-jahangir-kabir' THEN '[{"facility_name":"Popular Diagnostic Centre Ltd., Rangpur Branch — Unit 1","address":"77/1, Road No-1, Dhap, Jail Road, Rangpur-5400","room":"তথ্য প্রকাশিত নয়","days":"Saturday–Thursday; Friday","hours":"4:00 PM–9:00 PM (Saturday–Thursday); 10:00 AM–1:00 PM (Friday)","appointment_phone":"09666-787813"}]'
  ELSE chamber_locations_json
 END,
 appointment_phone_public = CASE id
  WHEN 'rangpur-shafiqus-saleheen' THEN '09666-787813'
  WHEN 'rangpur-raihan-ahmad' THEN '09666-787813'
  WHEN 'rangpur-rajkumar-roy' THEN '09666-787813'
  WHEN 'rpmc-md-zahurul-haque' THEN '09666-787813'
  WHEN 'rpmc-md-jahangir-kabir' THEN '09666-787813'
  ELSE appointment_phone_public
 END,
 source_refs_json = CASE id
  WHEN 'rangpur-shafiqus-saleheen' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Asso. Prof. Dr. Shafiqus Saleheen — official branch schedule","publisher":"Popular Diagnostic Centre Ltd.","source_url":"https://old.populardiagnostic.com/our-doctor-profile/3633/Asso.-Prof.-Dr.-Shafiqus-Saleheen","accessed_at":"2026-12-15"}'))
  WHEN 'rangpur-raihan-ahmad' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Dr. Raihan Ahmad — chamber and appointment","publisher":"Doctor Bangladesh","source_url":"https://doctorbangladesh.bd/doctors/dr-raihan-ahmad","accessed_at":"2026-12-15"}'))
  WHEN 'rangpur-rajkumar-roy' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Dr. Rajkumar Roy — chamber and appointment","publisher":"Doctor Bangladesh","source_url":"https://doctorbangladesh.bd/doctors/dr-rajkumar-roy","accessed_at":"2026-12-15"}'))
  WHEN 'rpmc-md-zahurul-haque' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Assoc. Prof. Dr. Zahurul Haque — chamber schedule","publisher":"HealthIndex BD","source_url":"https://healthindex.bd/en/doctor/zahurul-haque-urologist","accessed_at":"2026-12-15"}'))
  WHEN 'rpmc-md-jahangir-kabir' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Assoc. Prof. Dr. Md. Jahangir Kabir Polash — chamber schedule","publisher":"HealthIndex BD","source_url":"https://healthindex.bd/en/doctor/md-jahangir-kabir-polash-medicine-specialist","accessed_at":"2026-12-15"}'))
  ELSE source_refs_json
 END,
 updated_at='2026-12-15T18:30:00.000Z',
 updated_by='system-curation',
 data_version=COALESCE(data_version,0)+1
WHERE id IN ('rangpur-shafiqus-saleheen','rangpur-raihan-ahmad','rangpur-rajkumar-roy','rpmc-md-zahurul-haque','rpmc-md-jahangir-kabir');

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' ' || COALESCE((SELECT group_concat(json_extract(value,'$.facility_name') || ' ' || json_extract(value,'$.address') || ' ' || json_extract(value,'$.hours') || ' ' || json_extract(value,'$.appointment_phone'),' ') FROM json_each((SELECT chamber_locations_json FROM doctors WHERE doctors.id=search_index.entity_id))),' ')),
 normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' ' || COALESCE((SELECT group_concat(json_extract(value,'$.facility_name') || ' ' || json_extract(value,'$.address') || ' ' || json_extract(value,'$.hours') || ' ' || json_extract(value,'$.appointment_phone'),' ') FROM json_each((SELECT chamber_locations_json FROM doctors WHERE doctors.id=search_index.entity_id))),' ')),
 updated_at='2026-12-15T18:30:00.000Z'
WHERE entity_type='doctor' AND entity_id IN ('rangpur-shafiqus-saleheen','rangpur-raihan-ahmad','rangpur-rajkumar-roy','rpmc-md-zahurul-haque','rpmc-md-jahangir-kabir');
