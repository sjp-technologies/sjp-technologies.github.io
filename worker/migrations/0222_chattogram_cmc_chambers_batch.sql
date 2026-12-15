-- Batch 0222: three source-matched CMC clinical faculty chamber profiles.

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"CSCR Hospital, Chattogram","address":"CSCR Bhaban, 1675/A, O.R. Nizam Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"5:00 PM–7:00 PM (Friday বন্ধ)","appointment_phone":"+8801887-656565"},{"facility_name":"Evercare Hospital Chattogram","address":"Plot H1, Anannya CDA Residential Area, Oxygen–Kuwaish Road, Hathazari, Chattogram","room":"প্রকাশিত নয়","days":"Sunday, Wednesday, Thursday","hours":"3:00 PM–5:00 PM","appointment_phone":"10633"},{"facility_name":"Max Hospital & Diagnostic, Chattogram","address":"35/36, Mehedibag Road, Chawkbazar, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"7:00 PM–9:00 PM (Friday বন্ধ)","appointment_phone":"+8801713-998199"}]',
    appointment_phone_public='+8801887-656565',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Mohammad Fazle Maruf three chamber schedules; CMC Cardiac Surgery faculty identity confirmed","publisher":"Doctor Dekhai; HealthIndex BD; Chittagong Medical College","source_url":"https://doctordekhai.com/doctor/6691-dr-mohammad-fazle-maruf","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T03:20:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-cardiac-surgery-mohammad-fazle-maruf'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Lancet Diagnostic Centre, Chattogram","address":"106/B, K.B. Fazlul Kader Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Wednesday","hours":"6:00 PM–10:00 PM","appointment_phone":"01971-899990"}]',
    appointment_phone_public='01971-899990',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Assistant Professor Dr. Fahmida Islam Chowdhury Lancet chamber schedule; CMC Obstetrics & Gynaecology faculty identity confirmed","publisher":"HealthIndex BD; Chittagong Medical College","source_url":"https://healthindex.bd/en/hospital/lancet-diagnostic-centre-chattogram","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T03:20:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-faculty-fahmida-islam-chowdhury'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Lancet Diagnostic & Research Center, Chattogram","address":"106/B, K.B. Fazlul Kader Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"প্রকাশিত নয়","hours":"প্রকাশিত নয়","appointment_phone":"প্রকাশিত নয়"}]',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Md. Mukhlesur Rahman Lancet chamber location; exact name and ENT specialty matched to CMC faculty record","publisher":"Uposhorgo; Chittagong Medical College","source_url":"https://uposhorgo.com/en/chattogram/ent-specialist","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T03:20:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-ent-md-mukhlesur-rahman'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' CSCR Hospital Evercare Hospital Max Hospital Lancet Diagnostic Centre Lancet Diagnostic Research Center Chattogram'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' cscr hospital evercare hospital max hospital lancet diagnostic centre lancet diagnostic research center chattogram'),
    updated_at='2026-12-16T03:20:00.000Z'
WHERE entity_type='doctor' AND entity_id IN (
  'cmc-cardiac-surgery-mohammad-fazle-maruf',
  'cmc-faculty-fahmida-islam-chowdhury',
  'cmc-ent-md-mukhlesur-rahman'
);
