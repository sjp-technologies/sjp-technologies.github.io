-- Batch 0214: four more source-matched CMC clinical profiles and one chamber correction.
-- Existing doctor IDs, verification statuses and existing chamber rows are preserved.

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Epic Healthcare, Chattogram","address":"19, K.B. Fazlul Kader Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"2:30 PM–6:00 PM (Friday বন্ধ)","appointment_phone":"+8801746-500717"},{"facility_name":"Popular Diagnostic Center, Chattogram","address":"20/B, K. B. Fazlul Kader Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Sunday, Tuesday, Thursday","hours":"6:00 PM–8:00 PM","appointment_phone":"+8801836-112977"}]',
    appointment_phone_public='+8801746-500717',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Mohammad Abdul Hye two chamber schedule; CMC orthopaedics faculty identity confirmed","publisher":"InHealthyLife; Chittagong Medical College","source_url":"https://inhealthylife.com/orthopedic-specialist-in-chittagong/","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T01:10:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-ortho-mohammed-abdul-hye'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"CSCR Hospital, Chattogram","address":"CSCR Bhaban, 1675/A, O.R. Nizam Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday, Sunday, Monday, Tuesday, Wednesday","hours":"7:00 PM–10:00 PM (Thursday ও Friday বন্ধ)","appointment_phone":"+8801744-589950"},{"facility_name":"Popular Diagnostic Center, Chattogram","address":"20/B, K. B. Fazlul Kader Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"6:00 PM–9:00 PM (Friday বন্ধ)","appointment_phone":"09666-787810"}]',
    appointment_phone_public='+8801744-589950',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Prof. Dr. Kazi Mohammad Monwarul Karim Babor two chamber schedules","publisher":"DoctorDirectory BD; HealthIndex BD","source_url":"https://doctordirectory.bd/doctors/chattogram/urologist/","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T01:10:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-faculty-kazi-mohammad-monwarul-karim'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Chattagram Metropolitan Hospital Ltd.","address":"698/752, O.R. Nizam Road, GEC Circle, Panchlaish, Chattogram","room":"411","days":"Saturday, Sunday, Monday","hours":"7:00 PM–10:00 PM","appointment_phone":"+8801810-030998"},{"facility_name":"Ibn Sina Diagnostic & Consultation Center, Chattogram","address":"House 12/A, Road 02, Katalganj R/A, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday, Monday, Wednesday","hours":"7:00 PM–9:00 PM","appointment_phone":"10615; +8809610-010615"}]',
    appointment_phone_public='10615',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Prof. Dr. Masud Rana two chamber schedules","publisher":"HealthIndex BD; Chattogram Metropolitan Hospital; Ibn Sina Diagnostic","source_url":"https://healthindex.bd/en/hospital/chattagram-metropolitan-hospital-ltd-chattogram","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T01:10:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-gastro-masud-rana'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Delta Health Care Hospital, Chattogram","address":"28, Katalganj, Mirzapul Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"প্রকাশিত নয়","hours":"প্রকাশিত নয়","appointment_phone":"প্রকাশিত নয়"}]',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Md. Myen Uddin Mozumder chamber location; CMC and Labaid orthopaedic roster identity confirmed","publisher":"Uposhorgo; Labaid Specialized Hospital","source_url":"https://uposhorgo.com/en/doctor/8290-dr-md-myen-uddin-mozumder","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T01:10:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-ortho-md-myen-uddin-mozumder'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

-- Correct the Evercare schedule previously stored for Dr. Jabed Jahangir Tuhin.
UPDATE doctors
SET chamber_locations_json=json_set(
      chamber_locations_json,
      '$[3].days','Sunday, Tuesday, Thursday',
      '$[3].hours','2:00 PM–5:00 PM',
      '$[3].appointment_phone','+8809612-310663',
      '$[3].address','H1, Ananna R/A, CDA, Hathazari, Chattogram'
    ),
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Jabed Jahangir Tuhin Evercare chamber correction","publisher":"InHealthyLife","source_url":"https://inhealthylife.com/orthopedic-specialist-in-chittagong/","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T01:10:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-ortho-jabed-jahangir'
  AND json_valid(chamber_locations_json)=1
  AND json_array_length(chamber_locations_json)>=4;

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Epic Healthcare Popular Diagnostic Center CSCR Hospital Chattagram Metropolitan Hospital Ibn Sina Diagnostic Delta Health Care Chattogram'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' epic healthcare popular diagnostic center cscr hospital chattagram metropolitan hospital ibn sina diagnostic delta health care chattogram'),
    updated_at='2026-12-16T01:10:00.000Z'
WHERE entity_type='doctor' AND entity_id IN (
  'cmc-ortho-mohammed-abdul-hye','cmc-faculty-kazi-mohammad-monwarul-karim',
  'cmc-gastro-masud-rana','cmc-ortho-md-myen-uddin-mozumder',
  'cmc-ortho-jabed-jahangir'
);
