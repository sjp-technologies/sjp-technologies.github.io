-- Batch 0218: seven additional CMC faculty chamber profiles.
-- Existing doctor identities and verification statuses remain unchanged.

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Evercare Hospital Chattogram","address":"H1, Ananna R/A, CDA, Hathazari, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"3:00 PM–5:00 PM","appointment_phone":"10678"},{"facility_name":"Medical Centre Hospital, Chattogram","address":"953, O.R. Nizam Road, GEC Mor, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"4:00 PM–6:00 PM","appointment_phone":"+8803165-8501-04"},{"facility_name":"Popular Diagnostic Centre Ltd. (Chattogram Branch)","address":"20/B, K.B. Fazlul Kader Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"6:00 PM–10:00 PM","appointment_phone":"09666-787810"},{"facility_name":"Epic Health Care Ltd., Main Gate Branch","address":"19, K.B. Fazlul Kader Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"4:00 PM–5:00 PM","appointment_phone":"09610-800111"},{"facility_name":"Chittagong Belle Vue Ltd.","address":"79/A, Jamal Khan Road, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"8:00 AM–12:00 PM","appointment_phone":"01969-901166"},{"facility_name":"Ibn Sina Diagnostic Center, Chattogram","address":"House 12/A, Road 02, Katalgonj R/A, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"5:00 PM–7:00 PM","appointment_phone":"10615; 09610-009622"}]',
    appointment_phone_public='09666-787810',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Prof. Dr. S. M. Ali Haider six chamber schedule; exact CMC Gastroenterology faculty identity confirmed","publisher":"RogirBondhu; DoctorBangladesh; HealthIndex BD","source_url":"https://rogirbondhu.com/doctors/specialty/gastroenterologist/chattogram","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T02:20:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-gastro-salahuddin-mohammed-ali-haider'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Chevron Clinical Laboratory, Chattogram","address":"12/12, O.R. Nizam Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"6:00 PM–10:00 PM (Friday বন্ধ)","appointment_phone":"+8801755-666969"},{"facility_name":"Chattagram Metropolitan Hospital Ltd.","address":"698/752, O.R. Nizam Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"প্রকাশিত নয়","hours":"অ্যাপয়েন্টমেন্টের সময় নিশ্চিত করতে হবে","appointment_phone":"01810-030998"},{"facility_name":"Janani Clinical Lab","address":"Jamalpur Super Market, Bariyerhat Pouroshava, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"6:00 PM–10:00 PM","appointment_phone":"+8801867-424874"}]',
    appointment_phone_public='+8801755-666969',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Prof. Dr. Shimul Kumar Bhowmik three distinct chamber locations; CMC Respiratory Medicine head identity confirmed","publisher":"RogirBondhu; DoctorAidBD; Chattagram Metropolitan Hospital","source_url":"https://rogirbondhu.com/doctors/dr-shimul-kumar-bhowmik","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T02:20:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-respiratory-shimul-kumar-bhowmik'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"CSCR Ltd.","address":"CSCR Bhaban, 2nd Floor, 1675/A, O.R. Nizam Road, West Gate of CMCH, Panchlaish, Chattogram","room":"2nd Floor","days":"প্রকাশিত নয়","hours":"প্রকাশিত নয়","appointment_phone":"প্রকাশিত নয়"}]',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Shakera Ahmed CSCR chamber location; exact CMC Surgery faculty identity confirmed","publisher":"Uposhorgo; Chittagong Medical College","source_url":"https://uposhorgo.com/en/chattogram/general-surgeon/panchlaish?page=2","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T02:20:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-surgery-shakera-ahmed'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Chattagram Metropolitan Hospital Ltd.","address":"698/752, O.R. Nizam Road, GEC Circle, Panchlaish, Chattogram","room":"5010","days":"Monday, Tuesday, Wednesday","hours":"2:00 PM–5:00 PM","appointment_phone":"+8801711-247147"}]',
    appointment_phone_public='+8801711-247147',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Prof. Dr. Quazi Abul Azad cardiac surgery chamber schedule; CMC faculty identity confirmed","publisher":"Chattagram Metropolitan Hospital; HealthIndex BD","source_url":"https://ctgmhpl.com/prof-dr-quazi-abul-azad","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T02:20:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-cardiac-surgery-quazi-abul-azad'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Ibn Sina Diagnostic & Consultation Center, Chattogram","address":"House 12/A, Road 02, Katalgonj R/A, Panchlaish, Chattogram","room":"501, Level 5","days":"Saturday–Thursday","hours":"6:00 PM–8:00 PM","appointment_phone":"10615; 09610-009622"}]',
    appointment_phone_public='10615',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Prof. Dr. Mohammad Qausarul Matin Ibn Sina chamber schedule; CMC Orthopaedics faculty identity confirmed","publisher":"HealthIndex BD; Ibn Sina Trust; Chittagong Medical College","source_url":"https://healthindex.bd/en/hospital/ibn-sina-diagnostic-consultation-center-chattogram","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T02:20:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-faculty-mohammad-qausarul-matin'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Popular Diagnostic Centre Ltd. (Chattogram Branch)","address":"20/B, K.B. Fazlul Kader Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday, Sunday, Monday","hours":"5:00 PM–7:00 PM","appointment_phone":"09666-787810"},{"facility_name":"Popular Diagnostic Centre Ltd. (Chattogram Branch)","address":"20/B, K.B. Fazlul Kader Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Tuesday, Wednesday","hours":"7:00 PM–9:00 PM","appointment_phone":"09666-787810"}]',
    appointment_phone_public='09666-787810',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Prof. Dr. Mohammed Younus official Popular Diagnostic Center chamber schedule","publisher":"Popular Diagnostic Center Ltd.; HealthIndex BD","source_url":"https://www.populardiagnostic.com/doctor/prof-dr-mohammad-younus","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T02:20:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-faculty-mohammed-yunus'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Bangladesh Eye Hospital, Chattogram Branch","address":"Probartak Sangha Building, 4th & 5th Floor, Probartak Circle, Panchlaish, Chattogram","room":"4th & 5th Floor","days":"প্রকাশিত নয়","hours":"প্রকাশিত নয়","appointment_phone":"+8801839-392525; +8801768-225275"}]',
    appointment_phone_public='+8801839-392525',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Tanuja Tanzin official Bangladesh Eye Hospital Chattogram consultant roster; CMC Ophthalmology faculty identity confirmed","publisher":"Bangladesh Eye Hospital; Chittagong Medical College","source_url":"https://chittagong.bdeyehospital.com/consultants/","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T02:20:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-faculty-tanuja-tanzin'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Evercare Hospital Medical Centre Hospital Popular Diagnostic Centre Epic Health Care Chittagong Belle Vue Ibn Sina Diagnostic Chevron Clinical Laboratory Janani Clinical Lab CSCR Chattagram Metropolitan Hospital Bangladesh Eye Hospital'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' evercare hospital medical centre hospital popular diagnostic centre epic health care chittagong belle vue ibn sina diagnostic chevron clinical laboratory janani clinical lab cscr chattagram metropolitan hospital bangladesh eye hospital'),
    updated_at='2026-12-16T02:20:00.000Z'
WHERE entity_type='doctor' AND entity_id IN (
  'cmc-gastro-salahuddin-mohammed-ali-haider','cmc-respiratory-shimul-kumar-bhowmik',
  'cmc-surgery-shakera-ahmed','cmc-cardiac-surgery-quazi-abul-azad',
  'cmc-faculty-mohammad-qausarul-matin','cmc-faculty-mohammed-yunus',
  'cmc-faculty-tanuja-tanzin'
);
