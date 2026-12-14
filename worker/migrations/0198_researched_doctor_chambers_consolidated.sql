-- Consolidated researched chamber enrichment for Chattogram and Rangpur.
-- Adds only identity-matched chamber records supported by published provider/directory rosters.
-- Existing doctor IDs and non-chamber profile data are preserved.

UPDATE doctors
SET
  chamber_locations_json = CASE id
    WHEN 'cmc-medicine-mohammed-rezaul-karim' THEN '[{"facility_name":"Parkview Hospital Limited","address":"94/103, Katalganj Road, Panchlaish, Chattogram","room":"227","days":"Saturday, Monday, Thursday","hours":"4:00 PM–6:00 PM","appointment_phone":"Parkview Hospital hotline"}]'
    WHEN 'rangpur-abu-md-towab' THEN '[{"facility_name":"Popular Diagnostic Center, Rangpur — Unit 2","address":"House 58, Road 1, Dhap, Jail Road, Rangpur","room":"তথ্য প্রকাশিত নয়","days":"Saturday, Sunday, Monday, Tuesday, Thursday","hours":"3:00 PM–8:00 PM","appointment_phone":"09666-787813"}]'
    WHEN 'rangpur-ashfaque-ahmmed' THEN '[{"facility_name":"Popular Diagnostic Centre Ltd., Rangpur Branch — Unit 1","address":"77/1, Road No. 1, Dhap, Jail Road, Rangpur-5400","room":"তথ্য প্রকাশিত নয়","days":"Saturday–Thursday","hours":"3:00 PM–8:00 PM (Friday বন্ধ)","appointment_phone":"09666-787813"}]'
    WHEN 'rpmc-md-shakhawat-hossain' THEN '[{"facility_name":"Popular Diagnostic Center, Rangpur — Unit 2","address":"House 58, Road 1, Dhap, Jail Road, Rangpur","room":"তথ্য প্রকাশিত নয়","days":"প্রকাশিত নয়","hours":"প্রকাশিত নয়","appointment_phone":"09666-787813"}]'
    ELSE chamber_locations_json
  END,
  appointment_phone_public = CASE id
    WHEN 'cmc-medicine-mohammed-rezaul-karim' THEN 'Parkview Hospital hotline'
    WHEN 'rangpur-abu-md-towab' THEN '09666-787813'
    WHEN 'rangpur-ashfaque-ahmmed' THEN '09666-787813'
    WHEN 'rpmc-md-shakhawat-hossain' THEN '09666-787813'
    ELSE appointment_phone_public
  END,
  source_refs_json = CASE id
    WHEN 'cmc-medicine-mohammed-rezaul-karim' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Our Consultant Doctors — Dr. Mohammad Rezaul Karim","publisher":"Parkview Hospital Limited","source_url":"https://parkview.com.bd/our-consultant-doctors/","accessed_at":"2026-12-15"}'))
    WHEN 'rangpur-abu-md-towab' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Asst. Prof. Dr Abu MD. Towab — chamber schedule","publisher":"DaktarList","source_url":"https://daktarlist.com/doctor/abu-md-towab-5781","accessed_at":"2026-12-15"}'), '$[#]',json('{"title":"Dr Abu Md Towab — chamber location","publisher":"Uposhorgo","source_url":"https://uposhorgo.com/en/doctor/35659-dr-abu-md-towab","accessed_at":"2026-12-15"}'))
    WHEN 'rangpur-ashfaque-ahmmed' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Asst. Prof. Dr. Ashfaque Ahmmed — Rangpur chamber details","publisher":"Popular Diagnostic Centre Ltd.","source_url":"https://www.populardiagnostic.com/doctors/neurology/asst-prof-dr-ashfaque-ahmmed-neurology/5104","accessed_at":"2026-12-15"}'))
    WHEN 'rpmc-md-shakhawat-hossain' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Dr. Md. Shakhawat Hossain — Rangpur chamber listing","publisher":"Doctor Bangladesh","source_url":"https://www.doctorbangladesh.com/","accessed_at":"2026-12-15"}'), '$[#]',json('{"title":"Rangpur gastroenterologist directory listing","publisher":"Uposhorgo","source_url":"https://uposhorgo.com/en/rangpur/gastroenterologist/rangpur","accessed_at":"2026-12-15"}'))
    ELSE source_refs_json
  END,
  updated_at = '2026-12-15T18:00:00.000Z',
  updated_by = 'system-curation',
  data_version = COALESCE(data_version,0) + 1
WHERE id IN (
  'cmc-medicine-mohammed-rezaul-karim',
  'rangpur-abu-md-towab',
  'rangpur-ashfaque-ahmmed',
  'rpmc-md-shakhawat-hossain'
);

UPDATE search_index
SET
  searchable_text = trim(COALESCE(searchable_text,'') || ' ' || COALESCE((SELECT group_concat(json_extract(value,'$.facility_name') || ' ' || json_extract(value,'$.address') || ' ' || json_extract(value,'$.hours') || ' ' || json_extract(value,'$.appointment_phone'),' ') FROM json_each((SELECT chamber_locations_json FROM doctors WHERE doctors.id=search_index.entity_id))),' ')),
  normalized_tokens = trim(COALESCE(normalized_tokens,'') || ' ' || COALESCE((SELECT group_concat(json_extract(value,'$.facility_name') || ' ' || json_extract(value,'$.address') || ' ' || json_extract(value,'$.hours') || ' ' || json_extract(value,'$.appointment_phone'),' ') FROM json_each((SELECT chamber_locations_json FROM doctors WHERE doctors.id=search_index.entity_id))),' ')),
  updated_at = '2026-12-15T18:00:00.000Z'
WHERE entity_type='doctor'
  AND entity_id IN (
    'cmc-medicine-mohammed-rezaul-karim',
    'rangpur-abu-md-towab',
    'rangpur-ashfaque-ahmmed',
    'rpmc-md-shakhawat-hossain'
  );
