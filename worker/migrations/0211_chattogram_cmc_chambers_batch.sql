-- Batch 0211: source-matched chamber records for four existing CMC clinical faculty.
-- Existing doctor IDs and verification statuses are preserved.

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Medical Centre Hospital, Chattogram","address":"953, O.R. Nizam Road, GEC Mor, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday, Monday, Wednesday","hours":"3:00 PM–5:00 PM","appointment_phone":"+8803165-8501"},{"facility_name":"Labaid Diagnostics Chittagong","address":"3046, O.R. Nizam Road, Golpahar, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Sunday, Tuesday, Thursday","hours":"5:00 PM–9:00 PM","appointment_phone":"+8801766-662829"},{"facility_name":"Labaid Specialized Hospital, Chattogram","address":"3046, O.R. Nizam Road, Nasirabad, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Sunday, Tuesday, Thursday","hours":"5:30 PM–9:00 PM","appointment_phone":"+8801766-662829"}]',
    appointment_phone_public='+8801766-662829',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Sanjoy Das three chamber schedules; CMC ENT faculty identity confirmed","publisher":"HealthIndex BD; DoctorBangladesh; RogirBondhu; Chittagong Medical College","source_url":"https://healthindex.bd/en/doctor/sanjoy-das-ent-specialist","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T00:25:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-ent-sanjoy-das'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"National Hospital, Chattogram","address":"14/15, Dampara Lane, Mehedibag, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Tuesday","hours":"3:00 PM–5:00 PM","appointment_phone":"+8801863-265857"},{"facility_name":"Ibn Sina Diagnostic Center, Chattogram","address":"House 12/A, Road 02, Katalgonj, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Tuesday","hours":"7:00 PM–9:00 PM","appointment_phone":"+8801886-610115"},{"facility_name":"Faridganj Diabetic Hospital","address":"Ayesha Filling Station, Old Baily Road, Faridganj, Chandpur","room":"প্রকাশিত নয়","days":"Friday","hours":"3:30 PM–7:30 PM","appointment_phone":"+8801550-698070"},{"facility_name":"Hitoishi X-Ray Clinic","address":"700, Shahid Muktijodda Road, Chandpur-3600","room":"প্রকাশিত নয়","days":"Thursday; Friday","hours":"Thursday 5:00 PM–8:30 PM; Friday 9:00 AM–1:00 PM","appointment_phone":"+8801732-856040"}]',
    appointment_phone_public='+8801863-265857',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Prof. Dr. Ahmed Sharif four chamber schedule; CMC ENT department identity confirmed","publisher":"Medic.bd; Chittagong Medical College; Ibn Sina Trust","source_url":"https://medic.bd/doctor/prof-dr-ahmed-sharif-ent-specialist-chattogram","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T00:25:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-faculty-ahmed-sharif'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Peoples Hospital Ltd.","address":"94, K.B. Fazlul Kader Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"4:00 PM–7:00 PM","appointment_phone":"+8801819-635944"},{"facility_name":"Epic Health Care Ltd., Main Gate Branch","address":"19, K.B. Fazlul Kader Road, Panchlaish, Chattogram (opposite CMCH Main Gate)","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"7:00 PM–9:00 PM","appointment_phone":"+8809610-800111"},{"facility_name":"Max Hospital Ltd.","address":"35/36, Mehedibag Road, Chawkbazar, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"6:00 PM–8:00 PM","appointment_phone":"+8801713-998199"},{"facility_name":"Epic Health Care Ltd., East Gate Branch","address":"19, K.B. Fazlul Kader Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"7:00 PM–10:00 PM","appointment_phone":"+8809610-800111"}]',
    appointment_phone_public='+8809610-800111',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Mohammad Abu Faisal multiple chamber schedule; CMC Gastroenterology identity confirmed","publisher":"HealthIndex BD; Health BD; Doctor Directory BD; drctg.com","source_url":"https://healthindex.bd/en/doctor/mohammad-abu-faisal-gastroenterologist","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T00:25:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-gastro-mohammad-abu-faisal'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Epic Health Care Ltd.","address":"19, K.B. Fazlul Kader Road, Panchlaish, Chattogram","room":"416","days":"Saturday, Sunday, Tuesday, Wednesday, Thursday","hours":"6:00 PM–10:00 PM (Monday ও Friday বন্ধ)","appointment_phone":"+8801847-452919"}]',
    appointment_phone_public='+8801847-452919',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Prof. Dr. Ershad Uddin Ahmed chamber schedule; CMC Gastroenterology faculty identity confirmed","publisher":"Health BD; drctg.com","source_url":"https://www.e-healthbd.com/speciality/Gastroenterology","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T00:25:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-gastro-ershad-uddin-ahmed'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Medical Centre Hospital Labaid Diagnostics Labaid Specialized Hospital National Hospital Ibn Sina Diagnostic Faridganj Diabetic Hospital Hitoishi X-Ray Clinic Peoples Hospital Epic Health Care Max Hospital Chattogram'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' medical centre hospital labaid diagnostics labaid specialized hospital national hospital ibn sina diagnostic faridganj diabetic hospital hitoishi x ray clinic peoples hospital epic health care max hospital chattogram'),
    updated_at='2026-12-16T00:25:00.000Z'
WHERE entity_type='doctor' AND entity_id IN (
  'cmc-ent-sanjoy-das','cmc-faculty-ahmed-sharif',
  'cmc-gastro-mohammad-abu-faisal','cmc-gastro-ershad-uddin-ahmed'
);
