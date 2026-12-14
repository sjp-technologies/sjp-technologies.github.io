-- Researched Rangpur chamber: exact Sarker Md Tanvir Zahid profile.
-- Hours and appointment phone are not published by the available listing; do not infer them.
UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Update Diagnostic","address":"Dhap, Jail Road, Rangpur Sadar, Rangpur","room":"প্রকাশিত নয়","days":"প্রকাশিত নয়","hours":"প্রকাশিত নয়","appointment_phone":"প্রকাশিত নয়"}]',
    appointment_phone_public='প্রকাশিত নয়',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Dr Sarker Md Tanvir Zahid — chamber listing","publisher":"Uposhorgo","source_url":"https://uposhorgo.com/rangpur/oncologist","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-15T22:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='rpmc-sarker-md-tanvir';

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Update Diagnostic Dhap Jail Road Rangpur'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' update diagnostic dhap jail road rangpur'),
    updated_at='2026-12-15T22:00:00.000Z'
WHERE entity_type='doctor' AND entity_id='rpmc-sarker-md-tanvir';
