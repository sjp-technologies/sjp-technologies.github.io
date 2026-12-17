-- 0239: Restore source-backed designations that were flattened by 0238.
-- Owner's corrected rule: retain any sourced title, including titles outside the
-- eight common categories; use Consultant only where no designation is available.
-- Values below are taken from the already committed source-backed migrations 0230/0234.
UPDATE doctors SET
  designation_en='Associate Professor, Cardiology',
  designation='Associate Professor, Cardiology',
  designation_bn='কার্ডিওলজি বিভাগের সহযোগী অধ্যাপক',
  updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
  updated_by='owner-approved-source-designation-restoration',
  data_version=COALESCE(data_version,0)+1
WHERE id='rpmc-md-abu-zahid';

UPDATE doctors SET
  designation_en='Associate Professor, Department of Medicine',
  designation='Associate Professor, Department of Medicine',
  designation_bn='মেডিসিন বিভাগের সহযোগী অধ্যাপক',
  updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
  updated_by='owner-approved-source-designation-restoration',
  data_version=COALESCE(data_version,0)+1
WHERE id='rpmc-md-mahfuj-ul-anwar';

UPDATE doctors SET
  designation_en='Associate Professor, Medicine',
  designation='Associate Professor, Medicine',
  designation_bn='মেডিসিন বিভাগের সহযোগী অধ্যাপক',
  updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
  updated_by='owner-approved-source-designation-restoration',
  data_version=COALESCE(data_version,0)+1
WHERE id='rpmc-md-shafiul-alam';

UPDATE doctors SET
  designation_en='Consultant, Medicine',
  designation='Consultant, Medicine',
  designation_bn='মেডিসিন বিভাগের কনসালট্যান্ট',
  updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
  updated_by='owner-approved-source-designation-restoration',
  data_version=COALESCE(data_version,0)+1
WHERE id='chattogram-popular-waliur-rahman';

UPDATE doctors SET
  designation_en='Vice Principal, Professor',
  designation='Vice Principal, Professor',
  designation_bn='উপাধ্যক্ষ ও অধ্যাপক',
  updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
  updated_by='owner-approved-source-designation-restoration',
  data_version=COALESCE(data_version,0)+1
WHERE id='rpmc-md-zahurul-haque';

UPDATE doctors SET
  designation_en='Resident Surgeon, Urology',
  designation='Resident Surgeon, Urology',
  designation_bn='ইউরোলজি বিভাগের রেসিডেন্ট সার্জন',
  updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
  updated_by='owner-approved-source-designation-restoration',
  data_version=COALESCE(data_version,0)+1
WHERE id='chattogram-popular-shiba-prasad-nandy';

UPDATE doctors SET
  designation_en='Consultant, Medicine',
  designation='Consultant, Medicine',
  designation_bn='মেডিসিন বিভাগের কনসালট্যান্ট',
  updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
  updated_by='owner-approved-source-designation-restoration',
  data_version=COALESCE(data_version,0)+1
WHERE id='chattogram-popular-syed-selim-sarwar';

UPDATE doctors SET
  designation_en='Associate Professor & Head, Psychiatry',
  designation='Associate Professor & Head, Psychiatry',
  designation_bn='মনোরোগবিদ্যা বিভাগের সহযোগী অধ্যাপক ও বিভাগীয় প্রধান',
  updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
  updated_by='owner-approved-source-designation-restoration',
  data_version=COALESCE(data_version,0)+1
WHERE id='cmc-faculty-panchanan-acharjee';

UPDATE doctors SET
  designation_en='Professor & Head, Medicine',
  designation='Professor & Head, Medicine',
  designation_bn='মেডিসিন বিভাগের অধ্যাপক ও বিভাগীয় প্রধান',
  updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
  updated_by='owner-approved-source-designation-restoration',
  data_version=COALESCE(data_version,0)+1
WHERE id='rangpur-popular-devendra-nath-sarkar';

UPDATE doctors SET
  designation_en='Professor, Medicine',
  designation='Professor, Medicine',
  designation_bn='মেডিসিন বিভাগের অধ্যাপক',
  updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
  updated_by='owner-approved-source-designation-restoration',
  data_version=COALESCE(data_version,0)+1
WHERE id='rangpur-popular-amaresh-chandra-saha';

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'')||' '||
  (SELECT designation_en FROM doctors WHERE doctors.id=search_index.entity_id)||' '||
  (SELECT designation_bn FROM doctors WHERE doctors.id=search_index.entity_id)),
  normalized_tokens=trim(COALESCE(normalized_tokens,'')||' '||
  lower((SELECT designation_en FROM doctors WHERE doctors.id=search_index.entity_id))||' '||
  (SELECT designation_bn FROM doctors WHERE doctors.id=search_index.entity_id)),
  updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE entity_type='doctor'
AND entity_id IN (
 'rpmc-md-abu-zahid','rpmc-md-mahfuj-ul-anwar','rpmc-md-shafiul-alam',
 'chattogram-popular-waliur-rahman','rpmc-md-zahurul-haque',
 'chattogram-popular-shiba-prasad-nandy','chattogram-popular-syed-selim-sarwar',
 'cmc-faculty-panchanan-acharjee','rangpur-popular-devendra-nath-sarkar',
 'rangpur-popular-amaresh-chandra-saha'
);

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES('owner-approved','restore_source_backed_doctor_designations','doctor','*',
 json_object('scope','ten source-backed doctor records from migrations 0230 and 0234',
             'rule','preserve sourced designation outside the eight common categories; Consultant only if no sourced designation exists'));
