-- Batch 0221: two exact CMC Medicine / Physical Medicine faculty chamber profiles.

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Popular Diagnostic Centre Ltd. (Chattogram Branch)","address":"20/B, K.B. Fazlul Kader Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"2:30 PM–6:30 PM","appointment_phone":"09666-787810"},{"facility_name":"Popular Diagnostic Centre Ltd. (Chattogram Branch)","address":"20/B, K.B. Fazlul Kader Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Friday","hours":"8:00 AM–12:00 PM","appointment_phone":"09666-787810"}]',
    appointment_phone_public='09666-787810',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Prof. Dr. M. A. Sattar Popular Diagnostic chamber schedule; CMC Medicine faculty identity matched to verified Prof. Dr. Md. Abdus Sattar record","publisher":"HealthCareBD; Chittagong Medical College","source_url":"https://www.healthcarebd.com/doctors-in-panchlaish/","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T03:05:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-medicine-md-abdus-sattar'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Popular Diagnostic Centre Ltd. (Chattogram Branch)","address":"20/B, K.B. Fazlul Kader Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"9:00 PM–10:00 PM","appointment_phone":"09666-787810"}]',
    appointment_phone_public='09666-787810',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Prof. Dr. Md. Shawkat Hossain Popular chamber schedule; CMC Physical Medicine faculty identity confirmed","publisher":"HealthIndex BD; RatingsBD; Chittagong Medical College","source_url":"https://healthindex.bd/en/hospital/popular-diagnostic-centre-ltd-chattogram-branch","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T03:05:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-faculty-md-shawkat-hossain'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Popular Diagnostic Centre Chattogram K B Fazlul Kader Road Panchlaish'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' popular diagnostic centre chattogram k b fazlul kader road panchlaish'),
    updated_at='2026-12-16T03:05:00.000Z'
WHERE entity_type='doctor' AND entity_id IN ('cmc-medicine-md-abdus-sattar','cmc-faculty-md-shawkat-hossain');
