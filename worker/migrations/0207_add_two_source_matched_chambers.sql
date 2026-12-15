-- Batch 0207: two additional source-matched chambers.
-- 0206 remains immutable after its successful production application.
-- Preserve existing chamber entries and doctor identities.

-- Rangpur: retain Dr. Abu Md. Towab's existing Unit-2 chamber and add separately listed Unit-1 chamber.
UPDATE doctors
SET chamber_locations_json=CASE
      WHEN EXISTS (
        SELECT 1 FROM json_each(chamber_locations_json)
        WHERE instr(lower(COALESCE(json_extract(value,'$.facility_name'),'')),'unit-1')>0
           OR instr(lower(COALESCE(json_extract(value,'$.address'),'')),'77/1')>0
      ) THEN chamber_locations_json
      ELSE json_insert(chamber_locations_json,'$[#]',json('{"facility_name":"Popular Diagnostic Center, Rangpur — Unit 1","address":"77/1, Road 01, Dhap, Jail Road, Rangpur-5400","room":"প্রকাশিত নয়","days":"Saturday, Sunday, Monday, Tuesday, Thursday","hours":"4:00 PM–9:00 PM","appointment_phone":"09666-787813"}'))
    END,
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Abu Md. Towab — Popular Diagnostic Center Unit-1 chamber listing","publisher":"Doctorlist Bangladesh","source_url":"https://www.doctorlist.info.bd/rangpur-doctors","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-15T23:35:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='rangpur-abu-md-towab'
  AND json_valid(chamber_locations_json)=1
  AND json_array_length(chamber_locations_json)>0;

-- Chattogram: Prof. Dr. Mohammad Musa Meah — exact paediatrics identity match between CMCH and Parkview records.
UPDATE doctors
SET chamber_locations_json=CASE
      WHEN EXISTS (
        SELECT 1 FROM json_each(chamber_locations_json)
        WHERE instr(lower(COALESCE(json_extract(value,'$.facility_name'),'')),'parkview')>0
      ) THEN chamber_locations_json
      ELSE json_insert(chamber_locations_json,'$[#]',json('{"facility_name":"Parkview Hospital Limited","address":"94/103, Katalganj Road, Panchlaish, Chattogram","room":"214","days":"Saturday, Sunday, Tuesday, Wednesday","hours":"6:00 PM–9:00 PM (Monday, Thursday ও Friday বন্ধ)","appointment_phone":"+8801839-608569"}'))
    END,
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Prof. Dr. Mohammad Musa — Parkview consultant roster; identity matched to Prof. Dr. Mohammad Musa Meah at CMCH","publisher":"Parkview Hospital Limited; Chattogram Medical College Hospital","source_url":"https://parkview.com.bd/our-consultant-doctors/","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-15T23:35:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-faculty-mohammed-musa-meah'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Popular Diagnostic Center Unit 1 77/1 Road 01 Dhap Rangpur'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' popular diagnostic center unit 1 77 1 road 01 dhap rangpur'),
    updated_at='2026-12-15T23:35:00.000Z'
WHERE entity_type='doctor' AND entity_id='rangpur-abu-md-towab';

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Parkview Hospital Katalganj Panchlaish Chattogram'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' parkview hospital katalganj panchlaish chattogram'),
    updated_at='2026-12-15T23:35:00.000Z'
WHERE entity_type='doctor' AND entity_id='cmc-faculty-mohammed-musa-meah';
