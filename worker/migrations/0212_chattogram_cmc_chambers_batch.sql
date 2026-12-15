-- Batch 0212: four additional source-matched CMC clinical faculty chamber profiles.

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Popular Diagnostic Center, Chattogram","address":"20/B, K. B. Fazlul Kader Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday, Monday, Tuesday, Thursday","hours":"6:30 PM–9:00 PM","appointment_phone":"09666-787810"},{"facility_name":"Treatment Hospital, Chattogram","address":"100, O.R. Nizam Road, Panchlaish R/A, Road 04, Chattogram","room":"প্রকাশিত নয়","days":"Sunday, Monday, Tuesday, Thursday, Friday","hours":"8:00 PM–10:00 PM","appointment_phone":"+8801831-647484; 0241355606"}]',
    appointment_phone_public='09666-787810',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Mohammad Ershad Alam two chamber schedules","publisher":"DoctorAidBD; DoctorBDinfo","source_url":"https://doctoraidbd.com/vite.svg/doctor/dr-mohammad-ershad-alam/","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T00:40:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-surgery-mohammad-ershad-alam'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Popular Diagnostic Center, Chattogram","address":"20/B, K. B. Fazlul Kader Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday, Sunday, Monday, Tuesday, Wednesday","hours":"3:00 PM–6:00 PM","appointment_phone":"09666-787810"}]',
    appointment_phone_public='09666-787810',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Md. Jamal Uddin chamber schedule; CMC orthopaedics faculty identity confirmed","publisher":"DoctorAidBD; Chittagong Medical College","source_url":"https://doctoraidbd.com/bn/doctor/dr-md-jamal-uddin/","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T00:40:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-ortho-md-jamal-uddin'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Epic Health Care Ltd.","address":"Room 506, 19, K.B. Fazlul Kader Road, Panchlaish, Chattogram","room":"506","days":"Saturday–Wednesday","hours":"2:30 PM–4:00 PM","appointment_phone":"+8801814-759306; +8801984-499600; +8801847-005345"},{"facility_name":"Parkview Hospital Ltd.","address":"Room 321, 94/103, Katalgonj Road, Panchlaish, Chattogram","room":"321","days":"Monday, Thursday","hours":"3:00 PM–6:00 PM","appointment_phone":"+8801325-344680; +8801976-022111; +8801976-022333"}]',
    appointment_phone_public='+8801814-759306',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Md. Hosne Sadat Patwary two chamber schedules","publisher":"HeartBeat BD; RatingsBD; Uposhorgo","source_url":"https://heartbeatbd.com/doctor/21768/","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T00:40:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-respiratory-md-hosne-sadat-patwary'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Epic Health Care Ltd., Main Gate Branch","address":"19, K.B. Fazlul Kader Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Sunday, Monday, Tuesday, Wednesday","hours":"7:00 PM–10:00 PM","appointment_phone":"09610-800111"}]',
    appointment_phone_public='09610-800111',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Md. Mahfuzur Rahman chamber schedule; CMC cardiology faculty identity confirmed","publisher":"HealthIndex BD; Chittagong Medical College","source_url":"https://healthindex.bd/en/hospital/epic-health-care-ltd-main-gate-branch-chattogram","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T00:40:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-cardiology-md-mahfuzur-rahman'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Popular Diagnostic Center Treatment Hospital Epic Health Care Parkview Hospital K B Fazlul Kader Road O R Nizam Road Katalgonj Chattogram'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' popular diagnostic center treatment hospital epic health care parkview hospital k b fazlul kader road o r nizam road katalgonj chattogram'),
    updated_at='2026-12-16T00:40:00.000Z'
WHERE entity_type='doctor' AND entity_id IN (
  'cmc-surgery-mohammad-ershad-alam','cmc-ortho-md-jamal-uddin',
  'cmc-respiratory-md-hosne-sadat-patwary','cmc-cardiology-md-mahfuzur-rahman'
);
