-- Chattogram chamber records matched to existing CMC doctor IDs.
UPDATE doctors
SET
 chamber_locations_json = CASE id
  WHEN 'cmc-medicine-mahmud-hassan-arif' THEN '[{"facility_name":"Chevron Clinical Laboratory, Chattogram","address":"12/12 O. R. Nizam Road, Panchlaish, Chattogram-4203","room":"প্রকাশিত নয়","days":"Saturday–Thursday","hours":"5:30 PM–10:00 PM","appointment_phone":"+88031659435-7; +8801844041140"}]'
  WHEN 'cmc-neurosurgery-md-ismail-hossain' THEN '[{"facility_name":"Parkview Hospital Limited","address":"94/103, Katalganj Road, Panchlaish, Chattogram","room":"324","days":"Saturday–Wednesday","hours":"6:00 PM–9:00 PM","appointment_phone":"Parkview hotline: 01835-698415"}]'
  ELSE chamber_locations_json
 END,
 appointment_phone_public = CASE
  WHEN id='cmc-medicine-mahmud-hassan-arif' THEN '+8801844041140'
  WHEN id='cmc-neurosurgery-md-ismail-hossain' THEN '01835-698415'
  ELSE appointment_phone_public
 END,
 source_refs_json = CASE
  WHEN id='cmc-medicine-mahmud-hassan-arif' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Dr Mahmud Hassan Arif — Chevron chamber details","publisher":"DoctorsGallery","source_url":"https://doctorsgallery.net/dr-mahmud-hassan-arif/","accessed_at":"2026-12-15"}'))
  WHEN id='cmc-neurosurgery-md-ismail-hossain' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Our Consultant Doctors — Dr Md Ismail Hossain","publisher":"Parkview Hospital Limited","source_url":"https://parkview.com.bd/our-consultant-doctors/","accessed_at":"2026-12-15"}'))
  ELSE source_refs_json
 END,
 updated_at='2026-12-15T19:15:00.000Z',
 updated_by='system-curation',
 data_version=COALESCE(data_version,0)+1
WHERE id IN ('cmc-medicine-mahmud-hassan-arif','cmc-neurosurgery-md-ismail-hossain');

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' ' || COALESCE((SELECT group_concat(json_extract(value,'$.facility_name') || ' ' || json_extract(value,'$.address') || ' ' || json_extract(value,'$.hours') || ' ' || json_extract(value,'$.appointment_phone'),' ') FROM json_each((SELECT chamber_locations_json FROM doctors WHERE doctors.id=search_index.entity_id))),' ')),
 normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' ' || COALESCE((SELECT group_concat(json_extract(value,'$.facility_name') || ' ' || json_extract(value,'$.address') || ' ' || json_extract(value,'$.hours') || ' ' || json_extract(value,'$.appointment_phone'),' ') FROM json_each((SELECT chamber_locations_json FROM doctors WHERE doctors.id=search_index.entity_id))),' ')),
 updated_at='2026-12-15T19:15:00.000Z'
WHERE entity_type='doctor' AND entity_id IN ('cmc-medicine-mahmud-hassan-arif','cmc-neurosurgery-md-ismail-hossain');
