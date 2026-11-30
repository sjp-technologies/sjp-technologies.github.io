-- Add independently verified Parkview chamber schedules to matching CMC Medicine faculty.
-- CMC roster confirms institutional identity/designation; Parkview's own profile confirms chamber details.
UPDATE doctors
SET designation_bn='অধ্যাপক',
    designation_en='Professor',
    chamber_locations_json='[{"facility_name":"Parkview Hospital Limited","address":"94/103, Katalganj Road, Panchlaish, Chattogram","room":"212","days":"Saturday, Sunday and Monday","hours":"2:00 PM–8:00 PM","appointment_phone":"01768219681 (serial 8:00–8:30 AM)","source_url":"https://parkview.com.bd/profile/dr-mohammad-jashim-uddin/"}]',
    appointment_phone_public='01768219681',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Parkview Hospital — official doctor profile and chamber schedule","publisher":"Parkview Hospital Limited","source_url":"https://parkview.com.bd/profile/dr-mohammad-jashim-uddin/","accessed_at":"2026-12-01"}')),
    last_verified_at='2026-12-01T00:00:00Z',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
    updated_by='system-curation'
WHERE id='cmc-medicine-mohammed-jashim-uddin' AND verification_status='verified';

UPDATE doctors
SET designation_bn='অধ্যাপক',
    designation_en='Professor',
    chamber_locations_json='[{"facility_name":"Parkview Hospital Limited","address":"94/103, Katalganj Road, Panchlaish, Chattogram","room":"319","days":"Saturday to Monday","hours":"7:00 PM–10:00 PM","appointment_phone":"01898901214","source_url":"https://parkview.com.bd/profile/dr-muhammad-yunus/"}]',
    appointment_phone_public='01898901214',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Parkview Hospital — official doctor profile and chamber schedule","publisher":"Parkview Hospital Limited","source_url":"https://parkview.com.bd/profile/dr-muhammad-yunus/","accessed_at":"2026-12-01"}')),
    last_verified_at='2026-12-01T00:00:00Z',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
    updated_by='system-curation'
WHERE id='cmc-medicine-mohammad-yunus' AND verification_status='verified';

UPDATE search_index
SET searchable_text=COALESCE(searchable_text,'')||' Parkview Hospital Limited Katalganj Panchlaish room 212 01768219681 Saturday Sunday Monday gastroenterologist',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE entity_type='doctor' AND entity_id='cmc-medicine-mohammed-jashim-uddin';

UPDATE search_index
SET searchable_text=COALESCE(searchable_text,'')||' Parkview Hospital Limited Katalganj Panchlaish room 319 01898901214 Saturday Sunday Monday Professor Medicine',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE entity_type='doctor' AND entity_id='cmc-medicine-mohammad-yunus';

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES
('system-curation','publish_verified_doctor_chamber','doctor','cmc-medicine-mohammed-jashim-uddin','{"facility":"Parkview Hospital Limited","room":"212","days":"Saturday, Sunday, Monday","hours":"2:00 PM–8:00 PM","serial":"01768219681","source":"Parkview official doctor profile; identity cross-referenced with CMC Medicine roster"}'),
('system-curation','publish_verified_doctor_chamber','doctor','cmc-medicine-mohammad-yunus','{"facility":"Parkview Hospital Limited","room":"319","days":"Saturday to Monday","hours":"7:00 PM–10:00 PM","serial":"01898901214","source":"Parkview official doctor profile; identity and CMC affiliation cross-referenced with CMC Medicine roster"}');
