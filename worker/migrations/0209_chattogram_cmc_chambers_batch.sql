-- Batch 0209: three additional identity-matched CMC clinical faculty chamber profiles.
-- Existing IDs and verification statuses remain unchanged.

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Islami Bank Hospital, Chattogram","address":"03, Sheikh Mujib Road, Agrabad, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"5:00 PM–7:00 PM (Friday বন্ধ)","appointment_phone":"+8801731-253990; +8801908-402233"}]',
    appointment_phone_public='+8801731-253990',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Md. Abdur Rob chamber schedule","publisher":"DoctorsGallery","source_url":"https://doctorsgallery.net/dr-md-abdur-rob/","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-15T23:58:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-medicine-md-abdur-rob'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Chevron Clinical Laboratory, Chattogram","address":"12/12, O.R. Nizam Road, Panchlaish, Chattogram","room":"621","days":"Saturday, Sunday, Tuesday, Wednesday, Thursday","hours":"6:00 PM–10:00 PM (Monday ও Friday বন্ধ)","appointment_phone":"+8801829-339102"}]',
    appointment_phone_public='+8801829-339102',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Md. Abdur Rouf chamber schedule","publisher":"Health BD; DoctorAidBD","source_url":"https://www.e-healthbd.com/dr-md-abdur-rouf","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-15T23:58:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-medicine-md-abdur-rouf'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Popular Diagnostic Center Ltd. (Chattogram Branch)","address":"20/B, K. B. Fazlul Kader Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday, Sunday, Wednesday, Thursday, Friday","hours":"2:30 PM–5:00 PM","appointment_phone":"+88096667-87810"},{"facility_name":"Holy Health Hospital, Chattogram","address":"107, Opposite Chittagong Medical College Gate, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"6:00 PM–8:00 PM (Friday বন্ধ)","appointment_phone":"+8801812-605505"},{"facility_name":"National Hospital & Sigma Lab Ltd.","address":"14/15, Mehedibag, Chattogram","room":"2018","days":"Saturday–Thursday","hours":"7:00 PM–9:00 PM (Friday বন্ধ)","appointment_phone":"+8801828-080472"}]',
    appointment_phone_public='+8801828-080472',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Ahsan Uddin Mahmud (Munna) — three chamber schedule; identity matched to CMC cardiac surgery faculty profile","publisher":"Doctor Dekhai; National Hospital","source_url":"https://doctordekhai.com/doctor/4411-assistant-professor-dr-ahsan-uddin-mahmud-munna","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-15T23:58:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-cardiac-surgery-ahsan-uddin-mahamud'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Islami Bank Hospital Agrabad Chevron Clinical Laboratory O R Nizam Road National Hospital Mehedibag Holy Health Hospital'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' islami bank hospital agrabad chevron clinical laboratory o r nizam road national hospital mehedibag holy health hospital'),
    updated_at='2026-12-15T23:58:00.000Z'
WHERE entity_type='doctor' AND entity_id IN (
  'cmc-medicine-md-abdur-rob','cmc-medicine-md-abdur-rouf','cmc-cardiac-surgery-ahsan-uddin-mahamud'
);
