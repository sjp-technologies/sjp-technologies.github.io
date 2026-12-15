-- Batch 0216: six source-matched CMC clinical faculty chamber locations.
-- Exact names and clinical specialties matched to CMC faculty profiles.

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Popular Diagnostic Centre Ltd. (Chattogram Branch)","address":"20/B, K. B. Fazlul Kader Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"5:00 PM–7:00 PM (Friday বন্ধ)","appointment_phone":"09666-787810"}]',
    appointment_phone_public='09666-787810',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Assistant Professor Dr. Md. Mostafizur Rahman Popular chamber listing; CMC Cardiology faculty identity confirmed","publisher":"HealthIndex BD; Chittagong Medical College","source_url":"https://healthindex.bd/en/hospital/popular-diagnostic-centre-ltd-chattogram-branch","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T01:45:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-cardiology-mohammed-mostafizur-rahman'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Ibn Sina Diagnostic & Consultation Center, Chattogram","address":"House 12/A, Road 02, Katalganj R/A, Panchlaish, Chattogram","room":"707, Level 7","days":"Monday, Wednesday","hours":"5:00 PM–7:00 PM","appointment_phone":"10615; +8809610-009622"}]',
    appointment_phone_public='10615',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Assoc. Prof. Dr. Md. Ariful Haque Ibn Sina chamber schedule; CMC Gastroenterology faculty identity confirmed","publisher":"HealthIndex BD; Chittagong Medical College","source_url":"https://healthindex.bd/en/hospital/ibn-sina-diagnostic-consultation-center-chattogram","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T01:45:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-gastro-md-ariful-haque'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Epic Health Care Ltd., Main Gate Branch","address":"Epic Center, 19, K.B. Fazlul Kader Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday, Sunday, Monday, Wednesday, Thursday","hours":"5:00 PM–8:00 PM","appointment_phone":"09610-800111; 09610-800222"}]',
    appointment_phone_public='09610-800111',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Mohammed Habibur Rahman Epic Health Care chamber schedule; CMC Medicine faculty identity confirmed","publisher":"DoctorAidBD; Chittagong Medical College; Toxicology Society of Bangladesh","source_url":"https://doctoraidbd.com/en/doctor/dr-mohammed-habibur-rahman/","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T01:45:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-medicine-mohammed-habibur-rahman'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Labaid Specialized Hospital, Chattogram","address":"3046, O.R. Nizam Road, Golpahar, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"প্রকাশিত নয়","hours":"প্রকাশিত নয়","appointment_phone":"প্রকাশিত নয়"}]',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Md. Kamrul Hasan Lohani Labaid official consultant roster; CMC Medicine faculty identity confirmed","publisher":"Labaid Specialized Hospital; Chittagong Medical College","source_url":"https://www.labaid.com.bd/en/hospital/labaid-specialized-hospital-chattogram","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T01:45:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-medicine-md-kamrul-hasan-lohani'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Chattagram Metropolitan Hospital Ltd.","address":"698/752, O.R. Nizam Road, GEC Circle, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"প্রকাশিত নয়","hours":"প্রকাশিত নয়","appointment_phone":"01810-030998"}]',
    appointment_phone_public='01810-030998',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Md. Kafil Uddin official Metropolitan Hospital cardiology consultant roster; CMC Cardiology faculty identity confirmed","publisher":"Chattagram Metropolitan Hospital; Chittagong Medical College","source_url":"https://www.ctgmhpl.com/doctors/","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T01:45:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-cardiology-md-kafil-uddin'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Parkside Hospital","address":"Khagrachhari Sadar, Khagrachhari","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"5:00 PM–9:00 PM (Friday বন্ধ)","appointment_phone":"প্রকাশিত নয়"}]',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Mitan Chakma Parkside Hospital chamber schedule; exact name and ENT specialty matched to CMC faculty record","publisher":"BestDoctor BD; Chittagong Medical College","source_url":"https://bestdoctor.bd/bn/guides/evening-doctor-chambers","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T01:45:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-ent-mitan-chakma'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Popular Diagnostic Centre Ibn Sina Diagnostic Epic Health Care Labaid Specialized Hospital Chattagram Metropolitan Hospital Parkside Hospital Khagrachhari'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' popular diagnostic centre ibn sina diagnostic epic health care labaid specialized hospital chattagram metropolitan hospital parkside hospital khagrachhari'),
    updated_at='2026-12-16T01:45:00.000Z'
WHERE entity_type='doctor' AND entity_id IN (
  'cmc-cardiology-mohammed-mostafizur-rahman','cmc-gastro-md-ariful-haque',
  'cmc-medicine-mohammed-habibur-rahman','cmc-medicine-md-kamrul-hasan-lohani',
  'cmc-cardiology-md-kafil-uddin','cmc-ent-mitan-chakma'
);
