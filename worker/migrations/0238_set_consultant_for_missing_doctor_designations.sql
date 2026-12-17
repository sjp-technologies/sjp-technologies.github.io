-- 0238: apply the owner's explicit fallback designation to doctors whose
-- designation is missing. Preserve every existing non-empty designation.
-- The owner explicitly instructed: if a doctor's designation is absent, use Consultant.
UPDATE doctors
SET designation_en='Consultant',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
    updated_by='owner-designation-default'
WHERE designation_en IS NULL OR trim(designation_en)='';

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
SELECT 'owner-approved','fill_missing_doctor_designation','doctor','*',
       json_object('designation_en','Consultant',
                   'scope','all doctors with NULL or blank designation_en',
                   'preserved_existing',1);
