-- Batch 0219: two verified CMC Medicine faculty chamber records, using canonical verified doctor IDs.

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Popular Diagnostic Center, Chattogram","address":"20/B, K.B. Fazlul Kader Road, Panchlaish, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"3:00 PM–5:00 PM (Friday বন্ধ)","appointment_phone":"09666-787810"}]',
    appointment_phone_public='09666-787810',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Prof. Dr. Mohammed Rashed Mirjada Popular chamber schedule; identity matched to verified CMC Medicine faculty profile","publisher":"RatingsBD; Chittagong Medical College","source_url":"https://ratings.com.bd/hospital/popular-diagnostic-center-chattogram/","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T02:35:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-medicine-mohammad-rashed-mir-jada'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Chittagong Belle Vue Ltd.","address":"79/A, Jamal Khan Road, Chattogram","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"5:00 PM–10:00 PM (Friday বন্ধ)","appointment_phone":"01969-901166"}]',
    appointment_phone_public='01969-901166',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Prof. Dr. Mohammad Habib Hasan Belle Vue chamber schedule; identity matched to verified CMC Medicine faculty profile","publisher":"HealthIndex BD; Chittagong Medical College","source_url":"https://healthindex.bd/en/hospital/chittagong-belle-vue-ltd-chattogram","accessed_at":"2026-12-15"}')),
    updated_at='2026-12-16T02:35:00.000Z', updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE id='cmc-medicine-muhammad-habib-hassan'
  AND (chamber_locations_json IS NULL OR instr(chamber_locations_json,'পাওয়া যায় নি')>0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Popular Diagnostic Center Chittagong Belle Vue Jamal Khan Road Panchlaish'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' popular diagnostic center chittagong belle vue jamal khan road panchlaish'),
    updated_at='2026-12-16T02:35:00.000Z'
WHERE entity_type='doctor' AND entity_id IN (
  'cmc-medicine-mohammad-rashed-mir-jada','cmc-medicine-muhammad-habib-hassan'
);
