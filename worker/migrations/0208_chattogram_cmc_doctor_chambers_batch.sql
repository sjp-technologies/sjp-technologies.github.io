-- Batch 0208: source-matched chambers for existing CMC faculty records.
-- Existing doctor IDs and verification states are preserved. No unverified schedule is inferred.

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"CSCR Hospital, Chattogram","address":"CSCR Bhaban, 1675/A, O.R. Nizam Road, Panchlaish, Chattogram","room":"227, Block B","days":"Saturday–Thursday","hours":"6:00 PM–10:00 PM (Friday বন্ধ)","appointment_phone":"+8801719550279"}]',
    appointment_phone_public='+8801719550279',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Prof. Dr. Abdullah Al Mahmood chamber listing","publisher":"DoctorBangladesh; Medic.bd","source_url":"https://doctorbangladesh.bd/doctors/dr-abdullah-al-mahmood","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-15T23:50:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-faculty-abdullah-al-mahmood'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"CSCR Hospital Ltd.","address":"CSCR Bhaban, 1675/A, O.R. Nizam Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Every day","hours":"7:00 PM–11:00 PM","appointment_phone":"+8801887656565"}]',
    appointment_phone_public='+8801887656565',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Anisul Awal chamber schedule","publisher":"HealthIndex BD; Medic.bd; Doctor Directory BD","source_url":"https://healthindex.bd/en/doctor/anisul-awal-cardiologist","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-15T23:50:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-cardiology-anisul-awal'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Chevron Clinical Laboratory (Pte) Ltd.","address":"12/12, O.R. Nizam Road, Panchlaish, Chattogram-4203","room":"903, Level 9","days":"Saturday–Wednesday","hours":"5:00 PM–8:00 PM (Thursday ও Friday বন্ধ)","appointment_phone":"+8801843-362621"}]',
    appointment_phone_public='+8801843-362621',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Enshad Ekram Ullah chamber schedule","publisher":"HealthIndex BD; RatingsBD; HealthCenterBD","source_url":"https://healthindex.bd/en/doctor/enshad-ekram-ullah-medicine-specialist","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-15T23:50:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-medicine-enshad-ekram-ullah'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"CSCR Hospital, Chattogram","address":"CSCR Bhaban, 1675/A, O.R. Nizam Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Sunday, Monday, Tuesday, Wednesday, Saturday","hours":"6:00 PM–10:00 PM (Thursday ও Friday বন্ধ)","appointment_phone":"+8801887656565"}]',
    appointment_phone_public='+8801887656565',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Prof. Dr. Mohammad Ibrahim Chowdhury chamber schedule","publisher":"DoctorAidBD; Doctor Directory BD; drctg.com","source_url":"https://drctg.com/medicine-specialist-at-cscr-hospital-chittagong/","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-15T23:50:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-faculty-mohammad-ibrahim-chowdhury'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"CSCR Hospital, Chattogram","address":"CSCR Bhaban, 1675/A, O.R. Nizam Road, Panchlaish, Chattogram","room":"308, Block A","days":"Saturday, Sunday, Monday, Thursday","hours":"4:00 PM–6:00 PM","appointment_phone":"+8801670-546680"},{"facility_name":"Chattogram Metropolitan Hospital","address":"698/752, O.R. Nizam Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"6:00 PM–10:00 PM (Friday বন্ধ)","appointment_phone":"+8801835-203547"}]',
    appointment_phone_public='+8801670-546680',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Muna Islam two chamber schedule","publisher":"Doctor Directory BD; Healtha.io; Health BD","source_url":"https://doctordirectory.bd/doctor/dr-muna-islam/","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-15T23:50:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-medicine-muna-islam'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Chevron Clinical Laboratory, Chattogram","address":"12/12, O.R. Nizam Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"6:00 PM–9:00 PM (Friday বন্ধ)","appointment_phone":"+8801755-666969"}]',
    appointment_phone_public='+8801755-666969',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Md. Nur Uddin Tareq chamber listing","publisher":"Doctor Directory BD; Uposhorgo","source_url":"https://doctordirectory.bd/hospitals/chittagong-medical-college-hospital/cardiologist/","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-15T23:50:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-cardiology-md-nur-uddin-tareq'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Asperia Health Care Ltd.","address":"1486/1672, O.R. Nizam Road, Probartak Circle, Chattogram","room":"প্রকাশিত নয়","days":"Saturday, Monday, Wednesday","hours":"2:00 PM–4:00 PM","appointment_phone":"+8809644-222888"},{"facility_name":"Surecell Medical","address":"Al-Noor Badrun Centre (3rd Floor), 1486/1672, O.R. Nizam Road, Chattogram","room":"3rd Floor","days":"Saturday, Monday, Wednesday","hours":"1:30 PM–3:30 PM","appointment_phone":"+8801701-664440"},{"facility_name":"Delta Health Care, Chittagong Limited","address":"28 Katalganj, Mirzapul Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"7:00 PM–9:00 PM (Friday বন্ধ)","appointment_phone":"+8801841-906010"},{"facility_name":"Evercare Hospital Chattogram","address":"H1, Ananna R/A, Oxygen–Kuwaish Road, Hathazari, Chattogram","room":"প্রকাশিত নয়","days":"Sunday, Tuesday","hours":"3:00 PM–6:00 PM","appointment_phone":"+8809610-800444"}]',
    appointment_phone_public='+8801841-906010',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Jabed Jahangir Tuhin four chamber schedule; identity matched to CMC orthopaedics faculty record","publisher":"DoctorBangladesh; HealthIndex BD","source_url":"https://www.doctorbangladesh.com/dr-jabed-jahangir-tuhin/","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-15T23:50:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-ortho-jabed-jahangir'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' CSCR Chevron Chattogram Metropolitan Hospital O R Nizam Road Panchlaish'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' cscr chevron chattogram metropolitan hospital o r nizam road panchlaish'),
    updated_at='2026-12-15T23:50:00.000Z'
WHERE entity_type='doctor' AND entity_id IN (
  'cmc-faculty-abdullah-al-mahmood','cmc-cardiology-anisul-awal',
  'cmc-medicine-enshad-ekram-ullah','cmc-faculty-mohammad-ibrahim-chowdhury',
  'cmc-medicine-muna-islam','cmc-cardiology-md-nur-uddin-tareq','cmc-ortho-jabed-jahangir'
);
