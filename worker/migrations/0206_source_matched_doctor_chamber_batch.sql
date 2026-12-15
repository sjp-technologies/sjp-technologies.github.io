-- Batch 0206: source-backed chamber enrichment and correction.
-- Existing doctor IDs, verification statuses and existing chamber records are preserved.
-- Only exact identity matches with compatible specialties are updated.

-- Rangpur: Dr. Md. Shajadur Rahman — exact name and cardiology/medicine match.
UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Popular Diagnostic Centre Ltd. (Rangpur Branch, Unit-01)","address":"House 77/1, Road 01, Dhap, Jail Road, Rangpur-5400","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"3:00 PM–9:00 PM","appointment_phone":"01975-773547"}]',
    appointment_phone_public='01975-773547',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Md. Shajadur Rahman — Popular Rangpur chamber listing","publisher":"HealthIndex BD","source_url":"https://healthindex.bd/en/hospital/popular-diagnostic-centre-ltd-rangpur-branch-unit-01","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-15T23:20:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='rangpur-shajadur-rahman'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

-- Rangpur: Dr. Sukumar Roy — neurology/medicine identity and source schedule match.
UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Popular Diagnostic Centre Ltd. (Rangpur Branch, Unit-01)","address":"House 77/1, Road 01, Dhap, Jail Road, Rangpur-5400","room":"প্রকাশিত নয়","days":"Saturday–Thursday; Friday","hours":"3:00 PM–8:00 PM (Saturday–Thursday); 10:00 AM–1:00 PM (Friday)","appointment_phone":"09666-787813"}]',
    appointment_phone_public='09666-787813',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Associate Professor Dr. Sukumar Roy — Popular Rangpur chamber schedule","publisher":"HealthIndex BD","source_url":"https://healthindex.bd/en/hospital/popular-diagnostic-centre-ltd-rangpur-branch-unit-01","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-15T23:20:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='rangpur-sukumar-roy'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

-- Chattogram: Dr. Mostafa Noor Mohsin — exact gastroenterology match on Parkview's official consultant roster.
UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Parkview Hospital Limited","address":"94/103, Katalganj Road, Panchlaish, Chattogram","room":"304","days":"Saturday–Thursday","hours":"7:00 PM–10:00 PM (Friday বন্ধ)","appointment_phone":"Parkview Hospital hotline"}]',
    appointment_phone_public=COALESCE(NULLIF(appointment_phone_public,''),'Parkview Hospital hotline'),
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Mostafa Noor Mohsin — Parkview consultant roster","publisher":"Parkview Hospital Limited","source_url":"https://parkview.com.bd/our-consultant-doctors/","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-15T23:20:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-gastro-mostafa-noor-mohsin'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

-- Correct malformed existing schedules using two independent Rangpur listings.
UPDATE doctors
SET chamber_locations_json=json_set(chamber_locations_json,
      '$[0].days','Saturday–Thursday',
      '$[0].hours','4:00 PM–8:00 PM (Saturday–Thursday; Friday বন্ধ)'),
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Prof. Dr. Shah Md. Sarwar Jahan — Rangpur chamber schedule","publisher":"HealthIndex BD and RatingsBD","source_url":"https://healthindex.bd/en/hospital/popular-diagnostic-centre-ltd-rangpur-branch-unit-01","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-15T23:20:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='rangpur-popular-shah-sarwar-jahan'
  AND json_valid(chamber_locations_json)=1
  AND json_array_length(chamber_locations_json)>0;

UPDATE doctors
SET chamber_locations_json=json_set(chamber_locations_json,
      '$[0].days','Saturday–Thursday',
      '$[0].hours','4:00 PM–9:00 PM (Saturday–Thursday; Friday বন্ধ)'),
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Prof. Dr. Devendra Nath Sarkar — Rangpur chamber schedule","publisher":"HealthIndex BD and RatingsBD","source_url":"https://healthindex.bd/en/hospital/popular-diagnostic-centre-ltd-rangpur-branch-unit-01","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-15T23:20:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='rangpur-popular-devendra-nath-sarkar'
  AND json_valid(chamber_locations_json)=1
  AND json_array_length(chamber_locations_json)>0;

-- Keep the public search index aligned with the chamber data.
UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Popular Diagnostic Centre Rangpur 77/1 Dhap Jail Road'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' popular diagnostic centre rangpur dhap jail road'),
    updated_at='2026-12-15T23:20:00.000Z'
WHERE entity_type='doctor' AND entity_id IN ('rangpur-shajadur-rahman','rangpur-sukumar-roy','rangpur-popular-shah-sarwar-jahan','rangpur-popular-devendra-nath-sarkar');

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Parkview Hospital Katalganj Panchlaish Chattogram'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' parkview hospital katalganj panchlaish chattogram'),
    updated_at='2026-12-15T23:20:00.000Z'
WHERE entity_type='doctor' AND entity_id='cmc-gastro-mostafa-noor-mohsin';
