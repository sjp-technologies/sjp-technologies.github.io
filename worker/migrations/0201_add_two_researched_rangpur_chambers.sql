-- Identity-matched Rangpur Medical College doctors with published chamber listings.
UPDATE doctors
SET
 chamber_locations_json = CASE id
  WHEN 'rpmc-md-tofael-hossain-bhuiyan' THEN '[{"facility_name":"Doctor’s Community Hospital, Rangpur","address":"Medical East Gate, Health City Road, Dhap, Rangpur","room":"প্রকাশিত নয়","days":"Every day","hours":"2:00 PM–4:00 PM","appointment_phone":"+8801717292458"},{"facility_name":"Apollo Diagnostic Center, Rangpur","address":"Dhap, Jail Road, Rangpur","room":"প্রকাশিত নয়","days":"Sunday, Tuesday, Thursday","hours":"4:00 PM–10:00 PM","appointment_phone":"+8801733008088"}]'
  WHEN 'rpmc-md-mokhlesur-rahman-sarker' THEN '[{"facility_name":"Apollo Diagnostic Center, Rangpur","address":"Medical Mor, Jail Road, Dhap, Rangpur","room":"প্রকাশিত নয়","days":"প্রকাশিত নয়","hours":"প্রকাশিত নয়","appointment_phone":"+8801733008088"}]'
  ELSE chamber_locations_json
 END,
 appointment_phone_public = CASE
  WHEN id='rpmc-md-tofael-hossain-bhuiyan' THEN '+8801717292458'
  WHEN id='rpmc-md-mokhlesur-rahman-sarker' THEN '+8801733008088'
  ELSE appointment_phone_public
 END,
 source_refs_json = CASE
  WHEN id='rpmc-md-tofael-hossain-bhuiyan' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Prof. Dr. Md. Tofael Hossain Bhuiyan — Rangpur chamber details","publisher":"Bangladesh Health Alliance","source_url":"https://bangladeshhealthalliance.com/neurosurgery-specialists-in-rangpur/","accessed_at":"2026-12-15"}'))
  WHEN id='rpmc-md-mokhlesur-rahman-sarker' THEN json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Dr. Md. Mokhlesur Rahman Sarkar — Rangpur chamber details","publisher":"InHealthyLife","source_url":"https://inhealthylife.com/medicine-specialist-in-rangpur/","accessed_at":"2026-12-15"}'))
  ELSE source_refs_json
 END,
 updated_at='2026-12-15T19:00:00.000Z',
 updated_by='system-curation',
 data_version=COALESCE(data_version,0)+1
WHERE id IN ('rpmc-md-tofael-hossain-bhuiyan','rpmc-md-mokhlesur-rahman-sarker');

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' ' || COALESCE((SELECT group_concat(json_extract(value,'$.facility_name') || ' ' || json_extract(value,'$.address') || ' ' || json_extract(value,'$.hours') || ' ' || json_extract(value,'$.appointment_phone'),' ') FROM json_each((SELECT chamber_locations_json FROM doctors WHERE doctors.id=search_index.entity_id))),' ')),
 normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' ' || COALESCE((SELECT group_concat(json_extract(value,'$.facility_name') || ' ' || json_extract(value,'$.address') || ' ' || json_extract(value,'$.hours') || ' ' || json_extract(value,'$.appointment_phone'),' ') FROM json_each((SELECT chamber_locations_json FROM doctors WHERE doctors.id=search_index.entity_id))),' ')),
 updated_at='2026-12-15T19:00:00.000Z'
WHERE entity_type='doctor' AND entity_id IN ('rpmc-md-tofael-hossain-bhuiyan','rpmc-md-mokhlesur-rahman-sarker');
