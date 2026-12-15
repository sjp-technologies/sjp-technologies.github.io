-- Batch 0213: four chamber locations for the existing CMC psychiatry faculty record.

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Labaid Specialized Hospital, Chattogram","address":"3046, O.R. Nizam Road, Golpahar, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday, Monday, Wednesday","hours":"6:00 PM–9:00 PM","appointment_phone":"+8801766-662829"},{"facility_name":"Max Hospital & Diagnostic, Chattogram","address":"35/36, Mehedibag Road, Chawkbazar, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Wednesday","hours":"3:00 PM–6:00 PM","appointment_phone":"+8801852-302835"},{"facility_name":"Epic Health Care Ltd., East Gate Branch","address":"19, K.B. Fazlul Kader Road, Panchlaish, Chattogram","room":"913","days":"Saturday–Wednesday","hours":"7:00 PM–9:00 PM","appointment_phone":"09610-800111"},{"facility_name":"Labaid Diagnostics Chittagong","address":"3046, O.R. Nizam Road, Golpahar, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday, Monday, Wednesday","hours":"6:00 PM–9:00 PM","appointment_phone":"+8801766-662828"}]',
    appointment_phone_public='09610-800111',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Panchanan Acharjee four chamber schedules; CMC psychiatry faculty identity confirmed","publisher":"Epic Health Care; HealthIndex BD; DoctorBangladesh; RogirBondhu","source_url":"https://www.epichcl.com/doctors/dr-panchanan-acharjee","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T00:55:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-faculty-panchanan-acharjee'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Labaid Specialized Hospital Max Hospital Epic Health Care East Gate Labaid Diagnostics Chattogram'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' labaid specialized hospital max hospital epic health care east gate labaid diagnostics chattogram'),
    updated_at='2026-12-16T00:55:00.000Z'
WHERE entity_type='doctor' AND entity_id='cmc-faculty-panchanan-acharjee';
