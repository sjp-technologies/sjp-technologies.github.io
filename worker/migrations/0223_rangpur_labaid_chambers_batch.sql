-- Batch 0223: current Labaid Diagnostics Rangpur listings for two verified RpMC Medicine faculty records.
-- These records were held in 0215 because the only then-available roster was old; this batch uses current 2026 listings.

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Labaid Ltd. (Diagnostics), Rangpur","address":"House 69, Road 01, Dhap, Jail Road, Rangpur-5400","room":"প্রকাশিত নয়","days":"Saturday, Sunday, Monday, Wednesday, Friday","hours":"4:00 PM–9:00 PM","appointment_phone":"+8801766-663099"}]',
    appointment_phone_public='+8801766-663099',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Dr. Md. Shafiul Alam current Labaid Rangpur chamber schedule; exact RpMC Medicine faculty identity confirmed","publisher":"Doctorlist Bangladesh; HealthIndex BD; Labaid Diagnostics","source_url":"https://www.doctorlist.info.bd/hospital/labaid-diagnostic-rangpur","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T03:35:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='rpmc-md-shafiul-alam'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Labaid Ltd. (Diagnostics), Rangpur","address":"House 69, Road 01, Dhap, Jail Road, Rangpur-5400","room":"প্রকাশিত নয়","days":"প্রকাশিত নয়","hours":"প্রকাশিত নয়","appointment_phone":"+8801766-663099"}]',
    appointment_phone_public='+8801766-663099',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Prof. Dr. Md. Kumruzzaman Sarker current Labaid Rangpur chamber location; name and Medicine specialty matched to RpMC faculty listing","publisher":"HealthIndex BD; Doctorlist Bangladesh; Labaid Diagnostics","source_url":"https://healthindex.bd/en/hospital/labaid-limited-diagnostics-rangpur","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T03:35:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='rpmc-md-kumruzzaman-sarker'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Labaid Diagnostics Rangpur House 69 Road 01 Dhap Jail Road'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' labaid diagnostics rangpur house 69 road 01 dhap jail road'),
    updated_at='2026-12-16T03:35:00.000Z'
WHERE entity_type='doctor' AND entity_id IN ('rpmc-md-shafiul-alam','rpmc-md-kumruzzaman-sarker');
