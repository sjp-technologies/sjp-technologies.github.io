-- Batch 0217: two exact CMC General Surgery faculty chamber profiles.

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Islami Bank Hospital, Chattogram","address":"3, Sheikh Mujib Road, Agrabad, Chattogram","room":"প্রকাশিত নয়","days":"Wednesday","hours":"3:00 PM–5:00 PM","appointment_phone":"+8801810-000122"},{"facility_name":"Medical Centre Hospital, Chattogram","address":"953, O.R. Nizam Road, GEC Mor, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"4:00 PM–6:00 PM (Friday বন্ধ)","appointment_phone":"+8801783-558161"}]',
    appointment_phone_public='+8801783-558161',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Sayera Banu Sheuly two chamber schedules; CMC Surgery faculty identity confirmed","publisher":"DoctorBangladesh; Medic.bd; HealthIndex BD; RogirBondhu","source_url":"https://doctorbangladesh.bd/doctors/dr-sayera-banu-sheuly","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T02:00:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-surgery-sayera-banu-sheuly'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Ibn Sina Diagnostic & Consultation Center, Chattogram","address":"House 12/A, Road 02, Katalganj R/A, Panchlaish, Chattogram","room":"707, Level 7","days":"Saturday–Thursday","hours":"7:00 PM–9:00 PM (Friday বন্ধ)","appointment_phone":"09610-009622"}]',
    appointment_phone_public='09610-009622',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Prof. Dr. Shahidul Huq Ibn Sina chamber schedule; CMC Surgery faculty identity confirmed","publisher":"HealthIndex BD; RogirBondhu; Chittagong Medical College","source_url":"https://healthindex.bd/en/doctor/shahidul-huq-general-laparoscopic-surgeon","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T02:00:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-surgery-shahidul-huq'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Islami Bank Hospital Medical Centre Hospital Ibn Sina Diagnostic Center Agrabad O R Nizam Road Katalgonj Chattogram'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' islami bank hospital medical centre hospital ibn sina diagnostic center agrabad o r nizam road katalgonj chattogram'),
    updated_at='2026-12-16T02:00:00.000Z'
WHERE entity_type='doctor' AND entity_id IN ('cmc-surgery-sayera-banu-sheuly','cmc-surgery-shahidul-huq');
