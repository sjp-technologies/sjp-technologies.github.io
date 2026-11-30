-- Restore Prof. Dr. Binoy Paul's chamber information from his own published
-- professional website. Chamber details are intentionally sourced separately
-- from government verification of name, designation and qualifications.
UPDATE doctors
SET chamber_locations_json='[{"facility_name":"Popular Diagnostic Center","address":"20/B, K. B. Fazlul Kader Road, Panchlaish, Chattogram","days":"Saturday, Monday, Wednesday; Sunday","hours":"Saturday, Monday, Wednesday 4:00 PM–11:00 PM; Sunday 7:00 PM–11:00 PM","appointment_phone":"+88018166600063","source_url":"https://www.drbinoypaul.com/"},{"facility_name":"Apollo Imperial Hospitals","address":"2158/A, Zakir Hossain Road, Khulshi, Chattogram","days":"Sunday, Tuesday, Thursday","hours":"4:00 PM–7:00 PM","appointment_phone":"+8809610847847","source_url":"https://www.drbinoypaul.com/"},{"facility_name":"Max Hospital & Diagnostic","address":"35/36, Mehedibag Road, Chawkbazar, Chattogram","days":null,"hours":null,"appointment_phone":"+8801971903466","source_url":"https://www.drbinoypaul.com/"}]',
    appointment_phone_public='+88018166600063; +8809610847847; +8801971903466',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json('{"title":"Prof. Dr. Binoy Paul — Official Chamber & Appointment Information","publisher":"Dr. Binoy Paul (official professional website)","source_url":"https://www.drbinoypaul.com/","accessed_at":"2026-11-30"}')),
    last_verified_at='2026-11-30T00:00:00Z',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
    updated_by='system-curation'
WHERE id='cmc-gastro-binoy-paul' AND verification_status='verified';

UPDATE search_index
SET searchable_text=COALESCE(searchable_text,'')||' Popular Diagnostic Center Apollo Imperial Hospitals Max Hospital Mehedibag Khulshi Panchlaish 018166600063 09610847847 01971903466',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE entity_type='doctor' AND entity_id='cmc-gastro-binoy-paul';

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES('system-curation','restore_doctor_official_chamber_details','doctor','cmc-gastro-binoy-paul','{"chambers":3,"source":"doctor official professional website","government_verification_scope":"name, designation, qualifications, specialty","bmdc_check_status":"not_checked"}');
