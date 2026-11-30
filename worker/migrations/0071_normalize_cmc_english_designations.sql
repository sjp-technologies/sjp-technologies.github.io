-- Repair English designation fields for CMC faculty records.
-- Bengali designations remain unchanged; values are sourced from the CMC faculty roster
-- already cited in migration 0068 and 0070.
UPDATE doctors
SET designation_en='Associate Professor',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE id IN ('cmc-anatomy-ishrat-jahan','cmc-physiology-shahin-akhter','cmc-medicine-mohammad-rezaul-karim');

UPDATE doctors
SET designation_en='Assistant Professor',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE id='cmc-pharmacology-rehnuma-urmi';

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES
('system-curation','normalize_english_designation','doctor','cmc-anatomy-ishrat-jahan','{"designation_bn":"সহযোগী অধ্যাপক","designation_en":"Associate Professor","source":"CMC official Anatomy faculty roster"}'),
('system-curation','normalize_english_designation','doctor','cmc-physiology-shahin-akhter','{"designation_bn":"সহযোগী অধ্যাপক","designation_en":"Associate Professor","source":"CMC official Physiology faculty roster"}'),
('system-curation','normalize_english_designation','doctor','cmc-pharmacology-rehnuma-urmi','{"designation_bn":"সহকারী অধ্যাপক","designation_en":"Assistant Professor","source":"CMC official Pharmacology faculty roster"}'),
('system-curation','normalize_english_designation','doctor','cmc-medicine-mohammad-rezaul-karim','{"designation_bn":"সহযোগী অধ্যাপক","designation_en":"Associate Professor","source":"CMC official Medicine faculty roster"}');
