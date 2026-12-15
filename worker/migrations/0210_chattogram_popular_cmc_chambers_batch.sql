-- Batch 0210: three additional exact CMC faculty roster matches at Popular Diagnostic Centre.
-- No new doctor records; all updates are scoped to existing doctor IDs.

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Popular Diagnostic Centre Ltd. (Chattogram Branch)","address":"20/B, K. B. Fazlul Kader Road, Panchlaish, Chattogram-4203","room":"প্রকাশিত নয়","days":"Saturday–Wednesday","hours":"9:00 PM–10:00 PM","appointment_phone":"09666-787810"}]',
    appointment_phone_public='09666-787810',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Mohmmed Saleh Uddin Siddique CMC profile and Popular chamber schedule","publisher":"Chittagong Medical College; HealthIndex BD","source_url":"https://cmc.gov.bd/Departments/Profile/201","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T00:10:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-cardiology-mohmmed-saleh-uddin-siddique'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Popular Diagnostic Centre Ltd. (Chattogram Branch)","address":"20/B, K. B. Fazlul Kader Road, Panchlaish, Chattogram-4203","room":"প্রকাশিত নয়","days":"Saturday, Sunday, Tuesday, Wednesday, Thursday","hours":"7:00 PM–10:00 PM","appointment_phone":"09666-787810"}]',
    appointment_phone_public='09666-787810',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Muhammad Khurshed Alam CMC faculty profile and Popular chamber schedule","publisher":"Chittagong Medical College; HealthIndex BD","source_url":"https://cmc.gov.bd/Departments/Details/20","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T00:10:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-cardiology-muhammad-khurshed-alam'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Popular Diagnostic Centre Ltd. (Chattogram Branch)","address":"20/B, K. B. Fazlul Kader Road, Panchlaish, Chattogram-4203","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"7:00 PM–9:00 PM (Friday বন্ধ)","appointment_phone":"09666-787810"}]',
    appointment_phone_public='09666-787810',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Pankaj Kumar Chowdhury chamber schedule and CMC faculty roster","publisher":"DoctorAidBD; DoctorGuideBD; Chittagong Medical College","source_url":"https://doctoraidbd.com/bn/doctor/dr-pankaj-kumar-chowdhury/","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T00:10:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-ent-pankaj-kumar-chowdhury'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Popular Diagnostic Centre Chattogram 20/B K B Fazlul Kader Road Panchlaish'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' popular diagnostic centre chattogram 20 b k b fazlul kader road panchlaish'),
    updated_at='2026-12-16T00:10:00.000Z'
WHERE entity_type='doctor' AND entity_id IN (
  'cmc-cardiology-mohmmed-saleh-uddin-siddique',
  'cmc-cardiology-muhammad-khurshed-alam',
  'cmc-ent-pankaj-kumar-chowdhury'
);
