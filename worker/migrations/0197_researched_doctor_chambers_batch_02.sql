-- Research-backed Parkview chamber details, batch 02.
-- Only exact doctor identity matches from Parkview Hospital's current consultant roster.
UPDATE doctors
SET
  chamber_locations_json = CASE id
    WHEN 'cmc-medicine-abu-shahed-muhammed-zahed' THEN '[{"facility_name":"Parkview Hospital Limited","address":"94/103, Katalganj Road, Panchlaish, Chattogram","room":"308","days":"Sunday, Tuesday, Thursday","hours":"4:30 PM–9:00 PM","appointment_phone":"Parkview Hospital hotline"}]'
    WHEN 'cmc-medicine-mohammed-moinuddin-chowdhury' THEN '[{"facility_name":"Parkview Hospital Limited","address":"94/103, Katalganj Road, Panchlaish, Chattogram","room":"303","days":"Saturday, Monday, Wednesday","hours":"4:00 PM–8:00 PM; Sunday, Tuesday, Thursday 8:00 PM–10:00 PM; Friday বন্ধ","appointment_phone":"Parkview Hospital hotline"}]'
    WHEN 'cmc-surgery-mohammed-eyakub-hossain' THEN '[{"facility_name":"Parkview Hospital Limited","address":"94/103, Katalganj Road, Panchlaish, Chattogram","room":"310","days":"Tuesday, Thursday","hours":"5:00 PM–7:00 PM","appointment_phone":"01552-368248"}]'
    WHEN 'cmc-surgery-sayed-md-samser-nahid' THEN '[{"facility_name":"Parkview Hospital Limited","address":"94/103, Katalganj Road, Panchlaish, Chattogram","room":"228","days":"Saturday–Wednesday","hours":"6:00 PM–9:00 PM (Thursday ও Friday বন্ধ)","appointment_phone":"Parkview Hospital hotline"}]'
    WHEN 'cmc-surgery-najma-mahboob' THEN '[{"facility_name":"Parkview Hospital Limited","address":"94/103, Katalganj Road, Panchlaish, Chattogram","room":"301","days":"Sunday–Thursday","hours":"4:40 PM–7:00 PM (Friday ও Saturday বন্ধ)","appointment_phone":"01685-869540"}]'
    ELSE chamber_locations_json
  END,
  appointment_phone_public = CASE id
    WHEN 'cmc-medicine-abu-shahed-muhammed-zahed' THEN 'Parkview Hospital hotline'
    WHEN 'cmc-medicine-mohammed-moinuddin-chowdhury' THEN 'Parkview Hospital hotline'
    WHEN 'cmc-surgery-mohammed-eyakub-hossain' THEN '01552-368248'
    WHEN 'cmc-surgery-sayed-md-samser-nahid' THEN 'Parkview Hospital hotline'
    WHEN 'cmc-surgery-najma-mahboob' THEN '01685-869540'
    ELSE appointment_phone_public
  END,
  source_refs_json = CASE id
    WHEN 'cmc-medicine-abu-shahed-muhammed-zahed' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Our Consultant Doctors — Prof. Dr. A. S. M. Zahed","publisher":"Parkview Hospital Limited","source_url":"https://parkview.com.bd/our-consultant-doctors/","accessed_at":"2026-12-15"}'))
    WHEN 'cmc-medicine-mohammed-moinuddin-chowdhury' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Our Consultant Doctors — Dr. Mohammad Moinuddin Chowdhury","publisher":"Parkview Hospital Limited","source_url":"https://parkview.com.bd/our-consultant-doctors/","accessed_at":"2026-12-15"}'))
    WHEN 'cmc-surgery-mohammed-eyakub-hossain' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Our Consultant Doctors — Prof. Dr. Md. Eyakub Hossain","publisher":"Parkview Hospital Limited","source_url":"https://parkview.com.bd/our-consultant-doctors/","accessed_at":"2026-12-15"}'))
    WHEN 'cmc-surgery-sayed-md-samser-nahid' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Our Consultant Doctors — Dr. Sayed Md Samser Nahid","publisher":"Parkview Hospital Limited","source_url":"https://parkview.com.bd/our-consultant-doctors/","accessed_at":"2026-12-15"}'))
    WHEN 'cmc-surgery-najma-mahboob' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Our Consultant Doctors — Dr. Najma Mahboob","publisher":"Parkview Hospital Limited","source_url":"https://parkview.com.bd/our-consultant-doctors/","accessed_at":"2026-12-15"}'))
    ELSE source_refs_json
  END,
  updated_at = '2026-12-15T12:00:00.000Z',
  updated_by = 'system-curation',
  data_version = COALESCE(data_version,0) + 1
WHERE id IN (
  'cmc-medicine-abu-shahed-muhammed-zahed',
  'cmc-medicine-mohammed-moinuddin-chowdhury',
  'cmc-surgery-mohammed-eyakub-hossain',
  'cmc-surgery-sayed-md-samser-nahid',
  'cmc-surgery-najma-mahboob'
);

UPDATE search_index
SET
  searchable_text = trim(COALESCE(searchable_text,'') || ' ' || COALESCE((SELECT group_concat(json_extract(value,'$.facility_name') || ' ' || json_extract(value,'$.address') || ' ' || json_extract(value,'$.hours') || ' ' || json_extract(value,'$.appointment_phone'),' ') FROM json_each((SELECT chamber_locations_json FROM doctors WHERE doctors.id=search_index.entity_id))),' ')),
  normalized_tokens = trim(COALESCE(normalized_tokens,'') || ' ' || COALESCE((SELECT group_concat(json_extract(value,'$.facility_name') || ' ' || json_extract(value,'$.address') || ' ' || json_extract(value,'$.hours') || ' ' || json_extract(value,'$.appointment_phone'),' ') FROM json_each((SELECT chamber_locations_json FROM doctors WHERE doctors.id=search_index.entity_id))),' ')),
  updated_at = '2026-12-15T12:00:00.000Z'
WHERE entity_type='doctor'
  AND entity_id IN (
    'cmc-medicine-abu-shahed-muhammed-zahed',
    'cmc-medicine-mohammed-moinuddin-chowdhury',
    'cmc-surgery-mohammed-eyakub-hossain',
    'cmc-surgery-sayed-md-samser-nahid',
    'cmc-surgery-najma-mahboob'
  );
