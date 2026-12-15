-- Batch 0215: seven source-matched Rangpur Medical College clinical faculty chamber records.
-- Exact names and specialties cross-checked against Rangpur Medical College's official faculty/editorial roster.

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Doctors Point & Diagnostic Center","address":"Dhap, Jail Road, Rangpur Sadar, Rangpur","room":"প্রকাশিত নয়","days":"প্রকাশিত নয়","hours":"প্রকাশিত নয়","appointment_phone":"প্রকাশিত নয়"}]',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Md. Abu Zahid Basunia chamber location; identity cross-matched to RpMC Cardiology faculty roster","publisher":"Uposhorgo; Journal of Rangpur Medical College","source_url":"https://uposhorgo.com/en/doctor/8386-dr-md-abu-zahid-basunia","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T01:25:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='rpmc-md-abu-zahid'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Islami Bank Community Hospital, Rangpur Branch","address":"Jail Road, Dhap, Rangpur","room":"316","days":"প্রকাশিত নয়","hours":"4:00 PM–9:30 PM (current appointment listing; weekly days not specified)","appointment_phone":"প্রকাশিত নয়"}]',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Prof. Dr. Md. Ashfaqur Rahman Romel current Islami Bank Rangpur appointment listing; identity cross-matched to RpMC Orthopaedics roster","publisher":"Islami Bank Hospital; Journal of Rangpur Medical College; DoctorInfoBD","source_url":"https://appointment.ibfbd.org/","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T01:25:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='rpmc-md-ashfaqur-rahman'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Labaid Diagnostics Rangpur","address":"House 69, Road 1, Dhap, Jail Road, Rangpur","room":"প্রকাশিত নয়","days":"প্রকাশিত নয়","hours":"প্রকাশিত নয়","appointment_phone":"+8801766-661480"}]',
    appointment_phone_public='+8801766-661480',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Associate Professor Dr. Shafiul Alam Labaid Diagnostics Rangpur roster; identity cross-matched to RpMC Medicine faculty roster","publisher":"DocTimeEasy; Journal of Rangpur Medical College","source_url":"https://doctimeeasy.blogspot.com/2016/10/labaid-diagnostics-rangpur-doctor-list.html","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T01:25:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='rpmc-md-shafiul-alam'
  AND 1=0 -- held: source is a 2016 roster and current chamber not reconfirmed
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Popular Diagnostic Centre Ltd. (Rangpur Branch, Unit-01)","address":"77/1, Road No. 1, Dhap, Jail Road, Rangpur","room":"প্রকাশিত নয়","days":"Saturday–Wednesday","hours":"4:00 PM–8:00 PM","appointment_phone":"+8809666-787813"},{"facility_name":"Good Health Hospital Rangpur","address":"Dhap, Jail Road, Rangpur","room":"প্রকাশিত নয়","days":"প্রকাশিত নয়","hours":"3:00 PM–9:00 PM (hospital chamber listing)","appointment_phone":"09606-974488; 09606-974489"}]',
    appointment_phone_public='+8809666-787813',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Prof. Dr. Ahsanul Habib (Lenin) two Rangpur chamber listings; identity cross-matched to RpMC ENT faculty roster","publisher":"HealthIndex BD; RatingsBD; Good Health Hospital; Journal of Rangpur Medical College","source_url":"https://healthindex.bd/en/doctor/ahsanul-habib-ent-specialist","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T01:25:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='rpmc-md-ahsanul-habib'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Good Health Hospital Rangpur","address":"Dhap, Jail Road, Rangpur","room":"প্রকাশিত নয়","days":"প্রকাশিত নয়","hours":"3:00 PM–9:00 PM","appointment_phone":"09606-974488; 09606-974489"}]',
    appointment_phone_public='09606-974488',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Prof. Dr. Md. Anowar Hossain Good Health Hospital chamber; RpMC Surgery Department and DGHS faculty identity confirmed","publisher":"Good Health Hospital; Rangpur Medical College; DGHS","source_url":"https://www.goodhealthhospital.care/en/doctors/","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T01:25:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='rpmc-md-anowar-hossain'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Labaid Diagnostics Rangpur","address":"House 69, Road 1, Dhap, Jail Road, Rangpur","room":"প্রকাশিত নয়","days":"প্রকাশিত নয়","hours":"প্রকাশিত নয়","appointment_phone":"+8801766-661480"}]',
    appointment_phone_public='+8801766-661480',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Prof. Dr. Md. Kumruzzaman Sarker Labaid Diagnostics Rangpur roster; RpMC Medicine faculty identity confirmed","publisher":"DocTimeEasy; Journal of Rangpur Medical College","source_url":"https://doctimeeasy.blogspot.com/2016/10/labaid-diagnostics-rangpur-doctor-list.html","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T01:25:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='rpmc-md-kumruzzaman-sarker'
  AND 1=0 -- held: source is a 2016 roster and current chamber not reconfirmed
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Popular Diagnostic Centre Ltd. (Rangpur Branch, Unit-01)","address":"77/1, Road No. 1, Dhap, Jail Road, Rangpur","room":"প্রকাশিত নয়","days":"Saturday, Sunday, Monday, Wednesday, Thursday","hours":"4:00 PM–8:00 PM","appointment_phone":"+8809666-787813"},{"facility_name":"Good Health Hospital Rangpur","address":"Dhap, Jail Road, Rangpur","room":"প্রকাশিত নয়","days":"প্রকাশিত নয়","hours":"3:00 PM–9:00 PM","appointment_phone":"09606-974488; 09606-974489"}]',
    appointment_phone_public='+8809666-787813',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Prof. Dr. Shahidul Islam Sugom two Rangpur chamber listings; identity cross-matched to RpMC Urology faculty roster","publisher":"HealthIndex BD; Doctorlist Bangladesh; Good Health Hospital; Journal of Rangpur Medical College","source_url":"https://healthindex.bd/en/doctor/shahidul-islam-sugom-urologist","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T01:25:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='rpmc-md-shahidul-islam'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Doctors Point Diagnostic Center Islami Bank Community Hospital Labaid Diagnostics Popular Diagnostic Centre Good Health Hospital Rangpur Dhap Jail Road'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' doctors point diagnostic center islami bank community hospital labaid diagnostics popular diagnostic centre good health hospital rangpur dhap jail road'),
    updated_at='2026-12-16T01:25:00.000Z'
WHERE entity_type='doctor' AND entity_id IN (
  'rpmc-md-abu-zahid','rpmc-md-ashfaqur-rahman',
  'rpmc-md-ahsanul-habib','rpmc-md-anowar-hossain',
  'rpmc-md-shahidul-islam'
);
