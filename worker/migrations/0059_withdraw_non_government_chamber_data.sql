-- Remove chamber details sourced from non-government pages.
-- Only government-issued records and government institutional sources are accepted
-- for public verification under the revised curation policy.
UPDATE doctors
SET chamber_locations_json='[]',
    appointment_phone_public=NULL,
    source_refs_json=COALESCE((
      SELECT json_group_array(value)
      FROM json_each(doctors.source_refs_json)
      WHERE COALESCE(json_extract(value,'$.title'),'') <> 'Prof. Dr. Binoy Paul — Official Chamber & Appointment Information'
    ),'[]'),
    last_verified_at='2026-11-30T00:00:00Z',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
    updated_by='system-curation'
WHERE id='cmc-gastro-binoy-paul';

UPDATE search_index
SET searchable_text=REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(COALESCE(searchable_text,''),' Popular Diagnostic Center',''),' Apollo Imperial Hospitals',''),' Max Hospital',''),' Mehedibag',''),' Khulshi',''),' 018166600063 09610847847 01971903466',''),
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE entity_type='doctor' AND entity_id='cmc-gastro-binoy-paul';

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES('system-curation','withdraw_non_government_chamber_details','doctor','cmc-gastro-binoy-paul','{"chambers":"cleared","reason":"revised rule: government records only","bmdc_check_status":"not_checked"}');
