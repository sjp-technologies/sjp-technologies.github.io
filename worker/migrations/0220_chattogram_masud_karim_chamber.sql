-- Batch 0220: one verified CMC General Surgery faculty chamber record.

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Chevron Clinical Laboratory (Pte.) Ltd.","address":"12/12, O.R. Nizam Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"5:30 PM–8:00 PM","appointment_phone":"+8801755-666969"}]',
    appointment_phone_public='+8801755-666969',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Professor Dr. Mohammad Masud Karim Chevron chamber schedule; CMC Surgery faculty identity confirmed","publisher":"FindOutDoctor; Chittagong Medical College; BICC 2024","source_url":"https://www.findoutdoctor.com/2018/12/colorectal-surgery-doctors-chattogram.html","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T02:50:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-faculty-mohammad-masud-karim'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Chevron Clinical Laboratory O R Nizam Road Panchlaish Chattogram'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' chevron clinical laboratory o r nizam road panchlaish chattogram'),
    updated_at='2026-12-16T02:50:00.000Z'
WHERE entity_type='doctor' AND entity_id='cmc-faculty-mohammad-masud-karim';
