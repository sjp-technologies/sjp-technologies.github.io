-- 0238: Fill only genuinely missing doctor designations.
-- Owner's corrected rule (2026-12-17): retain every sourced title, including
-- titles outside the eight common categories. Consultant is only the fallback
-- when no designation is present at all.
UPDATE doctors
SET designation_en='Consultant',
    designation='Consultant',
    designation_bn='কনসালট্যান্ট',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
    updated_by='owner-designation-default',
    data_version=COALESCE(data_version,0)+1
WHERE (designation_en IS NULL OR trim(designation_en)='')
  AND (designation IS NULL OR trim(designation)='')
  AND (designation_bn IS NULL OR trim(designation_bn)='');

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'')||' Consultant কনসালট্যান্ট'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'')||' consultant কনসালট্যান্ট'),
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE entity_type='doctor'
  AND entity_id IN (SELECT id FROM doctors WHERE updated_by='owner-designation-default');

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES('owner-approved','fill_missing_doctor_designations','doctor','*',
       json_object('fallback','Consultant',
                   'scope','only records with genuinely missing designation',
                   'preserve_all_existing_titles',1,
                   'rule','retain any sourced designation outside the eight common categories'));
