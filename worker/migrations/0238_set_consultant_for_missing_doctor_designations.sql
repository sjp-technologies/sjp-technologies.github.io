-- 0238: normalize every doctor designation to the owner's eight approved categories.
-- Owner rule confirmed 2026-12-17: any unclassified/missing rank defaults to Consultant.
-- Existing approved categories are retained; all unknown, unrecognized or missing
-- designations become Consultant. Keep the three public designation fields aligned.
WITH current_values AS (
  SELECT id,
    lower(trim(COALESCE(NULLIF(designation_en,''),NULLIF(designation,''),NULLIF(designation_bn,''),''))) AS v
  FROM doctors
)
UPDATE doctors
SET
  designation_en = CASE
    WHEN (SELECT v FROM current_values WHERE current_values.id=doctors.id) IN ('professor','prof.','অধ্যাপক') THEN 'Professor'
    WHEN (SELECT v FROM current_values WHERE current_values.id=doctors.id) IN ('associate professor','assoc. professor','সহযোগী অধ্যাপক') THEN 'Associate Professor'
    WHEN (SELECT v FROM current_values WHERE current_values.id=doctors.id) IN ('assistant professor','asst. professor','সহকারী অধ্যাপক') THEN 'Assistant Professor'
    WHEN (SELECT v FROM current_values WHERE current_values.id=doctors.id) IN ('consultant','কনসালট্যান্ট','কনসালটেন্ট') THEN 'Consultant'
    WHEN (SELECT v FROM current_values WHERE current_values.id=doctors.id) IN ('specialist','বিশেষজ্ঞ') THEN 'Specialist'
    WHEN (SELECT v FROM current_values WHERE current_values.id=doctors.id) IN ('medical officer','মেডিকেল অফিসার') THEN 'Medical Officer'
    WHEN (SELECT v FROM current_values WHERE current_values.id=doctors.id) IN ('general practitioner','সাধারণ চিকিৎসক') THEN 'General Practitioner'
    WHEN (SELECT v FROM current_values WHERE current_values.id=doctors.id) IN ('private practitioner','ব্যক্তিগতভাবে চিকিৎসা প্রদানকারী') THEN 'Private Practitioner'
    ELSE 'Consultant' END,
  designation = CASE
    WHEN (SELECT v FROM current_values WHERE current_values.id=doctors.id) IN ('professor','prof.','অধ্যাপক') THEN 'Professor'
    WHEN (SELECT v FROM current_values WHERE current_values.id=doctors.id) IN ('associate professor','assoc. professor','সহযোগী অধ্যাপক') THEN 'Associate Professor'
    WHEN (SELECT v FROM current_values WHERE current_values.id=doctors.id) IN ('assistant professor','asst. professor','সহকারী অধ্যাপক') THEN 'Assistant Professor'
    WHEN (SELECT v FROM current_values WHERE current_values.id=doctors.id) IN ('consultant','কনসালট্যান্ট','কনসালটেন্ট') THEN 'Consultant'
    WHEN (SELECT v FROM current_values WHERE current_values.id=doctors.id) IN ('specialist','বিশেষজ্ঞ') THEN 'Specialist'
    WHEN (SELECT v FROM current_values WHERE current_values.id=doctors.id) IN ('medical officer','মেডিকেল অফিসার') THEN 'Medical Officer'
    WHEN (SELECT v FROM current_values WHERE current_values.id=doctors.id) IN ('general practitioner','সাধারণ চিকিৎসক') THEN 'General Practitioner'
    WHEN (SELECT v FROM current_values WHERE current_values.id=doctors.id) IN ('private practitioner','ব্যক্তিগতভাবে চিকিৎসা প্রদানকারী') THEN 'Private Practitioner'
    ELSE 'Consultant' END,
  designation_bn = CASE
    WHEN (SELECT v FROM current_values WHERE current_values.id=doctors.id) IN ('professor','prof.','অধ্যাপক') THEN 'অধ্যাপক'
    WHEN (SELECT v FROM current_values WHERE current_values.id=doctors.id) IN ('associate professor','assoc. professor','সহযোগী অধ্যাপক') THEN 'সহযোগী অধ্যাপক'
    WHEN (SELECT v FROM current_values WHERE current_values.id=doctors.id) IN ('assistant professor','asst. professor','সহকারী অধ্যাপক') THEN 'সহকারী অধ্যাপক'
    WHEN (SELECT v FROM current_values WHERE current_values.id=doctors.id) IN ('consultant','কনসালট্যান্ট','কনসালটেন্ট') THEN 'কনসালট্যান্ট'
    WHEN (SELECT v FROM current_values WHERE current_values.id=doctors.id) IN ('specialist','বিশেষজ্ঞ') THEN 'বিশেষজ্ঞ'
    WHEN (SELECT v FROM current_values WHERE current_values.id=doctors.id) IN ('medical officer','মেডিকেল অফিসার') THEN 'মেডিকেল অফিসার'
    WHEN (SELECT v FROM current_values WHERE current_values.id=doctors.id) IN ('general practitioner','সাধারণ চিকিৎসক') THEN 'সাধারণ চিকিৎসক'
    WHEN (SELECT v FROM current_values WHERE current_values.id=doctors.id) IN ('private practitioner','ব্যক্তিগতভাবে চিকিৎসা প্রদানকারী') THEN 'ব্যক্তিগতভাবে চিকিৎসা প্রদানকারী'
    ELSE 'কনসালট্যান্ট' END,
  updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
  updated_by='owner-approved-designation-normalization',
  data_version=COALESCE(data_version,0)+1;

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'')||' '||
      (SELECT designation_en FROM doctors WHERE doctors.id=search_index.entity_id)||' '||
      (SELECT designation_bn FROM doctors WHERE doctors.id=search_index.entity_id)),
    normalized_tokens=trim(COALESCE(normalized_tokens,'')||' '||
      lower((SELECT designation_en FROM doctors WHERE doctors.id=search_index.entity_id))||' '||
      (SELECT designation_bn FROM doctors WHERE doctors.id=search_index.entity_id)),
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE entity_type='doctor'
  AND entity_id IN (SELECT id FROM doctors WHERE updated_by='owner-approved-designation-normalization');

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES('owner-approved','normalize_all_doctor_designations','doctor','*',
       json_object('approved_categories',json_array('Professor','Associate Professor','Assistant Professor','Consultant','Specialist','Medical Officer','General Practitioner','Private Practitioner'),
                   'fallback','Consultant',
                   'scope','all doctors; preserve approved categories and map all others to Consultant',
                   'doctor_rows_updated',(SELECT COUNT(*) FROM doctors WHERE updated_by='owner-approved-designation-normalization')));
