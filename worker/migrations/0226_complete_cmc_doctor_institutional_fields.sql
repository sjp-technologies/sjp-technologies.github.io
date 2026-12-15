-- 0226: Complete verified CMC doctors' institutional role and workplace fields from official CMC faculty/department records.
-- Preserve existing values where already present; do not infer private chambers, appointment contacts or BMDC numbers.

UPDATE doctors
SET designation_en=CASE WHEN designation_en IS NULL OR trim(designation_en)='' OR designation_en='Consultant' THEN 'Associate Professor' ELSE designation_en END,
    designation=CASE WHEN designation IS NULL OR trim(designation)='' OR designation='Consultant' THEN 'Associate Professor' ELSE designation END,
    designation_bn=CASE WHEN designation_bn IS NULL OR trim(designation_bn)='' OR designation_bn='কনসালট্যান্ট' THEN 'সহযোগী অধ্যাপক' ELSE designation_bn END,
    institution=CASE WHEN institution IS NULL OR trim(institution)='' OR institution='চিকিৎসকের বর্তমান কর্মস্থল পাওয়া যায় নি' THEN 'Chittagong Medical College & Hospital' ELSE institution END,
    workplace_ids_json=CASE
      WHEN instr(COALESCE(workplace_ids_json,'[]'),'dghs-facility-10000756')>0 THEN COALESCE(workplace_ids_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(workplace_ids_json,''),'[]'),'$[#]','dghs-facility-10000756')
    END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://cmc.gov.bd/Departments/Profile/375')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty/department record: Dr. Abu Sayed Mohammad Iftekher Hossain","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Profile/375","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Abu Sayed Mohammad Iftekher Hossain');
UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Associate Professor Chittagong Medical College Hospital Chattogram Cardiac Surgery'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' associate professor chittagong medical college hospital chattogram cardiac surgery'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Abu Sayed Mohammad Iftekher Hossain'));


UPDATE doctors
SET designation_en=CASE WHEN designation_en IS NULL OR trim(designation_en)='' OR designation_en='Consultant' THEN 'Associate Professor' ELSE designation_en END,
    designation=CASE WHEN designation IS NULL OR trim(designation)='' OR designation='Consultant' THEN 'Associate Professor' ELSE designation END,
    designation_bn=CASE WHEN designation_bn IS NULL OR trim(designation_bn)='' OR designation_bn='কনসালট্যান্ট' THEN 'সহযোগী অধ্যাপক' ELSE designation_bn END,
    institution=CASE WHEN institution IS NULL OR trim(institution)='' OR institution='চিকিৎসকের বর্তমান কর্মস্থল পাওয়া যায় নি' THEN 'Chittagong Medical College & Hospital' ELSE institution END,
    workplace_ids_json=CASE
      WHEN instr(COALESCE(workplace_ids_json,'[]'),'dghs-facility-10000756')>0 THEN COALESCE(workplace_ids_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(workplace_ids_json,''),'[]'),'$[#]','dghs-facility-10000756')
    END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://cmc.gov.bd/Departments/Profile/202')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty/department record: Dr. Abu Yousuf Mohd. Nuruddin Jahangir","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Profile/202","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Abu Yousuf Mohd. Nuruddin Jahangir');
UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Associate Professor Chittagong Medical College Hospital Chattogram Cardiology'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' associate professor chittagong medical college hospital chattogram cardiology'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Abu Yousuf Mohd. Nuruddin Jahangir'));


UPDATE doctors
SET designation_en=CASE WHEN designation_en IS NULL OR trim(designation_en)='' OR designation_en='Consultant' THEN 'Associate Professor' ELSE designation_en END,
    designation=CASE WHEN designation IS NULL OR trim(designation)='' OR designation='Consultant' THEN 'Associate Professor' ELSE designation END,
    designation_bn=CASE WHEN designation_bn IS NULL OR trim(designation_bn)='' OR designation_bn='কনসালট্যান্ট' THEN 'সহযোগী অধ্যাপক' ELSE designation_bn END,
    institution=CASE WHEN institution IS NULL OR trim(institution)='' OR institution='চিকিৎসকের বর্তমান কর্মস্থল পাওয়া যায় নি' THEN 'Chittagong Medical College & Hospital' ELSE institution END,
    workplace_ids_json=CASE
      WHEN instr(COALESCE(workplace_ids_json,'[]'),'dghs-facility-10000756')>0 THEN COALESCE(workplace_ids_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(workplace_ids_json,''),'[]'),'$[#]','dghs-facility-10000756')
    END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://cmc.gov.bd/Departments/Profile/114')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty/department record: Dr. Abul Mansur Mohammad Rezaul Karim","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Profile/114","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Abul Mansur Mohammad Rezaul Karim');
UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Associate Professor Chittagong Medical College Hospital Chattogram Medicine'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' associate professor chittagong medical college hospital chattogram medicine'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Abul Mansur Mohammad Rezaul Karim'));


UPDATE doctors
SET designation_en=CASE WHEN designation_en IS NULL OR trim(designation_en)='' OR designation_en='Consultant' THEN 'Associate Professor' ELSE designation_en END,
    designation=CASE WHEN designation IS NULL OR trim(designation)='' OR designation='Consultant' THEN 'Associate Professor' ELSE designation END,
    designation_bn=CASE WHEN designation_bn IS NULL OR trim(designation_bn)='' OR designation_bn='কনসালট্যান্ট' THEN 'সহযোগী অধ্যাপক' ELSE designation_bn END,
    institution=CASE WHEN institution IS NULL OR trim(institution)='' OR institution='চিকিৎসকের বর্তমান কর্মস্থল পাওয়া যায় নি' THEN 'Chittagong Medical College & Hospital' ELSE institution END,
    workplace_ids_json=CASE
      WHEN instr(COALESCE(workplace_ids_json,'[]'),'dghs-facility-10000756')>0 THEN COALESCE(workplace_ids_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(workplace_ids_json,''),'[]'),'$[#]','dghs-facility-10000756')
    END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://cmc.gov.bd/Departments/Profile/106')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty/department record: Dr. Aniruddha Ghose","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Profile/106","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Aniruddha Ghose');
UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Associate Professor Chittagong Medical College Hospital Chattogram Medicine'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' associate professor chittagong medical college hospital chattogram medicine'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Aniruddha Ghose'));


UPDATE doctors
SET designation_en=CASE WHEN designation_en IS NULL OR trim(designation_en)='' OR designation_en='Consultant' THEN 'Associate Professor' ELSE designation_en END,
    designation=CASE WHEN designation IS NULL OR trim(designation)='' OR designation='Consultant' THEN 'Associate Professor' ELSE designation END,
    designation_bn=CASE WHEN designation_bn IS NULL OR trim(designation_bn)='' OR designation_bn='কনসালট্যান্ট' THEN 'সহযোগী অধ্যাপক' ELSE designation_bn END,
    institution=CASE WHEN institution IS NULL OR trim(institution)='' OR institution='চিকিৎসকের বর্তমান কর্মস্থল পাওয়া যায় নি' THEN 'Chittagong Medical College & Hospital' ELSE institution END,
    workplace_ids_json=CASE
      WHEN instr(COALESCE(workplace_ids_json,'[]'),'dghs-facility-10000756')>0 THEN COALESCE(workplace_ids_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(workplace_ids_json,''),'[]'),'$[#]','dghs-facility-10000756')
    END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://www.cmc.gov.bd/Departments/Profile/310')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty/department record: Dr. Kakoli Chowdhury","publisher":"Chittagong Medical College","source_url":"https://www.cmc.gov.bd/Departments/Profile/310","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Kakoli Chowdhury');
UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Associate Professor Chittagong Medical College Hospital Chattogram Radiology'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' associate professor chittagong medical college hospital chattogram radiology'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Kakoli Chowdhury'));


UPDATE doctors
SET designation_en=CASE WHEN designation_en IS NULL OR trim(designation_en)='' OR designation_en='Consultant' THEN 'Associate Professor' ELSE designation_en END,
    designation=CASE WHEN designation IS NULL OR trim(designation)='' OR designation='Consultant' THEN 'Associate Professor' ELSE designation END,
    designation_bn=CASE WHEN designation_bn IS NULL OR trim(designation_bn)='' OR designation_bn='কনসালট্যান্ট' THEN 'সহযোগী অধ্যাপক' ELSE designation_bn END,
    institution=CASE WHEN institution IS NULL OR trim(institution)='' OR institution='চিকিৎসকের বর্তমান কর্মস্থল পাওয়া যায় নি' THEN 'Chittagong Medical College & Hospital' ELSE institution END,
    workplace_ids_json=CASE
      WHEN instr(COALESCE(workplace_ids_json,'[]'),'dghs-facility-10000756')>0 THEN COALESCE(workplace_ids_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(workplace_ids_json,''),'[]'),'$[#]','dghs-facility-10000756')
    END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://www.cmc.gov.bd/Departments/Details/38')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty/department record: Dr. Kazi Mohmmad Moinuddin","publisher":"Chittagong Medical College","source_url":"https://www.cmc.gov.bd/Departments/Details/38","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Kazi Mohmmad Moinuddin');
UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Associate Professor Chittagong Medical College Hospital Chattogram Radiology'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' associate professor chittagong medical college hospital chattogram radiology'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Kazi Mohmmad Moinuddin'));


UPDATE doctors
SET designation_en=CASE WHEN designation_en IS NULL OR trim(designation_en)='' OR designation_en='Consultant' THEN 'Associate Professor' ELSE designation_en END,
    designation=CASE WHEN designation IS NULL OR trim(designation)='' OR designation='Consultant' THEN 'Associate Professor' ELSE designation END,
    designation_bn=CASE WHEN designation_bn IS NULL OR trim(designation_bn)='' OR designation_bn='কনসালট্যান্ট' THEN 'সহযোগী অধ্যাপক' ELSE designation_bn END,
    institution=CASE WHEN institution IS NULL OR trim(institution)='' OR institution='চিকিৎসকের বর্তমান কর্মস্থল পাওয়া যায় নি' THEN 'Chittagong Medical College & Hospital' ELSE institution END,
    workplace_ids_json=CASE
      WHEN instr(COALESCE(workplace_ids_json,'[]'),'dghs-facility-10000756')>0 THEN COALESCE(workplace_ids_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(workplace_ids_json,''),'[]'),'$[#]','dghs-facility-10000756')
    END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://cmc.gov.bd/Departments/Profile/307')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty/department record: Dr. Shabiha Quadir","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Profile/307","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Shabiha Quadir');
UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Associate Professor Chittagong Medical College Hospital Chattogram Radiology'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' associate professor chittagong medical college hospital chattogram radiology'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Shabiha Quadir'));


UPDATE doctors
SET designation_en=CASE WHEN designation_en IS NULL OR trim(designation_en)='' OR designation_en='Consultant' THEN 'Associate Professor' ELSE designation_en END,
    designation=CASE WHEN designation IS NULL OR trim(designation)='' OR designation='Consultant' THEN 'Associate Professor' ELSE designation END,
    designation_bn=CASE WHEN designation_bn IS NULL OR trim(designation_bn)='' OR designation_bn='কনসালট্যান্ট' THEN 'সহযোগী অধ্যাপক' ELSE designation_bn END,
    institution=CASE WHEN institution IS NULL OR trim(institution)='' OR institution='চিকিৎসকের বর্তমান কর্মস্থল পাওয়া যায় নি' THEN 'Chittagong Medical College & Hospital' ELSE institution END,
    workplace_ids_json=CASE
      WHEN instr(COALESCE(workplace_ids_json,'[]'),'dghs-facility-10000756')>0 THEN COALESCE(workplace_ids_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(workplace_ids_json,''),'[]'),'$[#]','dghs-facility-10000756')
    END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://cmc.gov.bd/Departments/Profile/270')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty/department record: Dr. Milon Krishna Sarker","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Profile/270","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Milon Krishna Sarker');
UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Associate Professor Chittagong Medical College Hospital Chattogram Orthopaedic Surgery'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' associate professor chittagong medical college hospital chattogram orthopaedic surgery'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Milon Krishna Sarker'));


UPDATE doctors
SET designation_en=CASE WHEN designation_en IS NULL OR trim(designation_en)='' OR designation_en='Consultant' THEN 'Associate Professor' ELSE designation_en END,
    designation=CASE WHEN designation IS NULL OR trim(designation)='' OR designation='Consultant' THEN 'Associate Professor' ELSE designation END,
    designation_bn=CASE WHEN designation_bn IS NULL OR trim(designation_bn)='' OR designation_bn='কনসালট্যান্ট' THEN 'সহযোগী অধ্যাপক' ELSE designation_bn END,
    institution=CASE WHEN institution IS NULL OR trim(institution)='' OR institution='চিকিৎসকের বর্তমান কর্মস্থল পাওয়া যায় নি' THEN 'Chittagong Medical College & Hospital' ELSE institution END,
    workplace_ids_json=CASE
      WHEN instr(COALESCE(workplace_ids_json,'[]'),'dghs-facility-10000756')>0 THEN COALESCE(workplace_ids_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(workplace_ids_json,''),'[]'),'$[#]','dghs-facility-10000756')
    END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://cmc.gov.bd/Departments/Profile/377')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty/department record: Dr. Mohammad Jahangir Alam","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Profile/377","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Mohammad Jahangir Alam');
UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Associate Professor Chittagong Medical College Hospital Chattogram Cardiac Surgery'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' associate professor chittagong medical college hospital chattogram cardiac surgery'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Mohammad Jahangir Alam'));


UPDATE doctors
SET designation_en=CASE WHEN designation_en IS NULL OR trim(designation_en)='' OR designation_en='Consultant' THEN 'Associate Professor' ELSE designation_en END,
    designation=CASE WHEN designation IS NULL OR trim(designation)='' OR designation='Consultant' THEN 'Associate Professor' ELSE designation END,
    designation_bn=CASE WHEN designation_bn IS NULL OR trim(designation_bn)='' OR designation_bn='কনসালট্যান্ট' THEN 'সহযোগী অধ্যাপক' ELSE designation_bn END,
    institution=CASE WHEN institution IS NULL OR trim(institution)='' OR institution='চিকিৎসকের বর্তমান কর্মস্থল পাওয়া যায় নি' THEN 'Chittagong Medical College & Hospital' ELSE institution END,
    workplace_ids_json=CASE
      WHEN instr(COALESCE(workplace_ids_json,'[]'),'dghs-facility-10000756')>0 THEN COALESCE(workplace_ids_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(workplace_ids_json,''),'[]'),'$[#]','dghs-facility-10000756')
    END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://cmc.gov.bd/Departments/Profile/118')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty/department record: Dr. Mohammad Mahmudur Rahaman Chowdhury","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Profile/118","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Mohammad Mahmudur Rahaman Chowdhury');
UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Associate Professor Chittagong Medical College Hospital Chattogram Medicine'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' associate professor chittagong medical college hospital chattogram medicine'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Mohammad Mahmudur Rahaman Chowdhury'));


UPDATE doctors
SET designation_en=CASE WHEN designation_en IS NULL OR trim(designation_en)='' OR designation_en='Consultant' THEN 'Associate Professor' ELSE designation_en END,
    designation=CASE WHEN designation IS NULL OR trim(designation)='' OR designation='Consultant' THEN 'Associate Professor' ELSE designation END,
    designation_bn=CASE WHEN designation_bn IS NULL OR trim(designation_bn)='' OR designation_bn='কনসালট্যান্ট' THEN 'সহযোগী অধ্যাপক' ELSE designation_bn END,
    institution=CASE WHEN institution IS NULL OR trim(institution)='' OR institution='চিকিৎসকের বর্তমান কর্মস্থল পাওয়া যায় নি' THEN 'Chittagong Medical College & Hospital' ELSE institution END,
    workplace_ids_json=CASE
      WHEN instr(COALESCE(workplace_ids_json,'[]'),'dghs-facility-10000756')>0 THEN COALESCE(workplace_ids_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(workplace_ids_json,''),'[]'),'$[#]','dghs-facility-10000756')
    END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://cmc.gov.bd/Departments/Profile/109')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty/department record: Dr. Mohammed Abu Yusuf Chowdhury","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Profile/109","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Mohammed Abu Yusuf Chowdhury');
UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Associate Professor Chittagong Medical College Hospital Chattogram Medicine'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' associate professor chittagong medical college hospital chattogram medicine'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Mohammed Abu Yusuf Chowdhury'));


UPDATE doctors
SET designation_en=CASE WHEN designation_en IS NULL OR trim(designation_en)='' OR designation_en='Consultant' THEN 'Associate Professor' ELSE designation_en END,
    designation=CASE WHEN designation IS NULL OR trim(designation)='' OR designation='Consultant' THEN 'Associate Professor' ELSE designation END,
    designation_bn=CASE WHEN designation_bn IS NULL OR trim(designation_bn)='' OR designation_bn='কনসালট্যান্ট' THEN 'সহযোগী অধ্যাপক' ELSE designation_bn END,
    institution=CASE WHEN institution IS NULL OR trim(institution)='' OR institution='চিকিৎসকের বর্তমান কর্মস্থল পাওয়া যায় নি' THEN 'Chittagong Medical College & Hospital' ELSE institution END,
    workplace_ids_json=CASE
      WHEN instr(COALESCE(workplace_ids_json,'[]'),'dghs-facility-10000756')>0 THEN COALESCE(workplace_ids_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(workplace_ids_json,''),'[]'),'$[#]','dghs-facility-10000756')
    END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://cmc.gov.bd/Departments/Profile/121')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty/department record: Dr. Mohammed Jahedul Islam","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Profile/121","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Mohammed Jahedul Islam');
UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Associate Professor Chittagong Medical College Hospital Chattogram Medicine'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' associate professor chittagong medical college hospital chattogram medicine'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Mohammed Jahedul Islam'));


UPDATE doctors
SET designation_en=CASE WHEN designation_en IS NULL OR trim(designation_en)='' OR designation_en='Consultant' THEN 'Associate Professor' ELSE designation_en END,
    designation=CASE WHEN designation IS NULL OR trim(designation)='' OR designation='Consultant' THEN 'Associate Professor' ELSE designation END,
    designation_bn=CASE WHEN designation_bn IS NULL OR trim(designation_bn)='' OR designation_bn='কনসালট্যান্ট' THEN 'সহযোগী অধ্যাপক' ELSE designation_bn END,
    institution=CASE WHEN institution IS NULL OR trim(institution)='' OR institution='চিকিৎসকের বর্তমান কর্মস্থল পাওয়া যায় নি' THEN 'Chittagong Medical College & Hospital' ELSE institution END,
    workplace_ids_json=CASE
      WHEN instr(COALESCE(workplace_ids_json,'[]'),'dghs-facility-10000756')>0 THEN COALESCE(workplace_ids_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(workplace_ids_json,''),'[]'),'$[#]','dghs-facility-10000756')
    END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://cmc.gov.bd/Departments/Profile/116')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty/department record: Dr. Muhammed Syedul Alam","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Profile/116","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Muhammed Syedul Alam');
UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Associate Professor Chittagong Medical College Hospital Chattogram Medicine'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' associate professor chittagong medical college hospital chattogram medicine'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Muhammed Syedul Alam'));


UPDATE doctors
SET designation_en=CASE WHEN designation_en IS NULL OR trim(designation_en)='' OR designation_en='Consultant' THEN 'Associate Professor' ELSE designation_en END,
    designation=CASE WHEN designation IS NULL OR trim(designation)='' OR designation='Consultant' THEN 'Associate Professor' ELSE designation END,
    designation_bn=CASE WHEN designation_bn IS NULL OR trim(designation_bn)='' OR designation_bn='কনসালট্যান্ট' THEN 'সহযোগী অধ্যাপক' ELSE designation_bn END,
    institution=CASE WHEN institution IS NULL OR trim(institution)='' OR institution='চিকিৎসকের বর্তমান কর্মস্থল পাওয়া যায় নি' THEN 'Chittagong Medical College & Hospital' ELSE institution END,
    workplace_ids_json=CASE
      WHEN instr(COALESCE(workplace_ids_json,'[]'),'dghs-facility-10000756')>0 THEN COALESCE(workplace_ids_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(workplace_ids_json,''),'[]'),'$[#]','dghs-facility-10000756')
    END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://www.cmc.gov.bd/Departments/Profile/205')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty/department record: Dr. Newaz Mohsin Ismail Yousuf","publisher":"Chittagong Medical College","source_url":"https://www.cmc.gov.bd/Departments/Profile/205","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Newaz Mohsin Ismail Yousuf');
UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Associate Professor Chittagong Medical College Hospital Chattogram Cardiology'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' associate professor chittagong medical college hospital chattogram cardiology'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Newaz Mohsin Ismail Yousuf'));


UPDATE doctors
SET designation_en=CASE WHEN designation_en IS NULL OR trim(designation_en)='' OR designation_en='Consultant' THEN 'Associate Professor' ELSE designation_en END,
    designation=CASE WHEN designation IS NULL OR trim(designation)='' OR designation='Consultant' THEN 'Associate Professor' ELSE designation END,
    designation_bn=CASE WHEN designation_bn IS NULL OR trim(designation_bn)='' OR designation_bn='কনসালট্যান্ট' THEN 'সহযোগী অধ্যাপক' ELSE designation_bn END,
    institution=CASE WHEN institution IS NULL OR trim(institution)='' OR institution='চিকিৎসকের বর্তমান কর্মস্থল পাওয়া যায় নি' THEN 'Chittagong Medical College & Hospital' ELSE institution END,
    workplace_ids_json=CASE
      WHEN instr(COALESCE(workplace_ids_json,'[]'),'dghs-facility-10000756')>0 THEN COALESCE(workplace_ids_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(workplace_ids_json,''),'[]'),'$[#]','dghs-facility-10000756')
    END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://cmc.gov.bd/Departments/Profile/123')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty/department record: Dr. Ummay Fatema Khatun","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Profile/123","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Ummay Fatema Khatun');
UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Associate Professor Chittagong Medical College Hospital Chattogram Medicine'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' associate professor chittagong medical college hospital chattogram medicine'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Ummay Fatema Khatun'));


UPDATE doctors
SET designation_en=CASE WHEN designation_en IS NULL OR trim(designation_en)='' OR designation_en='Consultant' THEN 'Associate Professor' ELSE designation_en END,
    designation=CASE WHEN designation IS NULL OR trim(designation)='' OR designation='Consultant' THEN 'Associate Professor' ELSE designation END,
    designation_bn=CASE WHEN designation_bn IS NULL OR trim(designation_bn)='' OR designation_bn='কনসালট্যান্ট' THEN 'সহযোগী অধ্যাপক' ELSE designation_bn END,
    institution=CASE WHEN institution IS NULL OR trim(institution)='' OR institution='চিকিৎসকের বর্তমান কর্মস্থল পাওয়া যায় নি' THEN 'Chittagong Medical College & Hospital' ELSE institution END,
    workplace_ids_json=CASE
      WHEN instr(COALESCE(workplace_ids_json,'[]'),'dghs-facility-10000756')>0 THEN COALESCE(workplace_ids_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(workplace_ids_json,''),'[]'),'$[#]','dghs-facility-10000756')
    END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://cmc.gov.bd/Departments/Details/38')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty/department record: Dr. Kazi Md. Alam","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Details/38","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Kazi Md. Alam');
UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Associate Professor Chittagong Medical College Hospital Chattogram Radiology'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' associate professor chittagong medical college hospital chattogram radiology'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Kazi Md. Alam'));


UPDATE doctors
SET designation_en=CASE WHEN designation_en IS NULL OR trim(designation_en)='' OR designation_en='Consultant' THEN 'Associate Professor' ELSE designation_en END,
    designation=CASE WHEN designation IS NULL OR trim(designation)='' OR designation='Consultant' THEN 'Associate Professor' ELSE designation END,
    designation_bn=CASE WHEN designation_bn IS NULL OR trim(designation_bn)='' OR designation_bn='কনসালট্যান্ট' THEN 'সহযোগী অধ্যাপক' ELSE designation_bn END,
    institution=CASE WHEN institution IS NULL OR trim(institution)='' OR institution='চিকিৎসকের বর্তমান কর্মস্থল পাওয়া যায় নি' THEN 'Chittagong Medical College & Hospital' ELSE institution END,
    workplace_ids_json=CASE
      WHEN instr(COALESCE(workplace_ids_json,'[]'),'dghs-facility-10000756')>0 THEN COALESCE(workplace_ids_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(workplace_ids_json,''),'[]'),'$[#]','dghs-facility-10000756')
    END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://www.cmc.gov.bd/Departments/Details/33')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty/department record: Dr. Mohammad Sanaullah","publisher":"Chittagong Medical College","source_url":"https://www.cmc.gov.bd/Departments/Details/33","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Mohammad Sanaullah');
UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Associate Professor Chittagong Medical College Hospital Chattogram Neurosurgery'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' associate professor chittagong medical college hospital chattogram neurosurgery'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Mohammad Sanaullah'));


UPDATE doctors
SET designation_en=CASE WHEN designation_en IS NULL OR trim(designation_en)='' OR designation_en='Consultant' THEN 'Associate Professor' ELSE designation_en END,
    designation=CASE WHEN designation IS NULL OR trim(designation)='' OR designation='Consultant' THEN 'Associate Professor' ELSE designation END,
    designation_bn=CASE WHEN designation_bn IS NULL OR trim(designation_bn)='' OR designation_bn='কনসালট্যান্ট' THEN 'সহযোগী অধ্যাপক' ELSE designation_bn END,
    institution=CASE WHEN institution IS NULL OR trim(institution)='' OR institution='চিকিৎসকের বর্তমান কর্মস্থল পাওয়া যায় নি' THEN 'Chittagong Medical College & Hospital' ELSE institution END,
    workplace_ids_json=CASE
      WHEN instr(COALESCE(workplace_ids_json,'[]'),'dghs-facility-10000756')>0 THEN COALESCE(workplace_ids_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(workplace_ids_json,''),'[]'),'$[#]','dghs-facility-10000756')
    END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://www.cmc.gov.bd/Departments/Details/33')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty/department record: Dr. Md. Omar Faruke","publisher":"Chittagong Medical College","source_url":"https://www.cmc.gov.bd/Departments/Details/33","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Md. Omar Faruke');
UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' Associate Professor Chittagong Medical College Hospital Chattogram Neurosurgery'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' associate professor chittagong medical college hospital chattogram neurosurgery'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Md. Omar Faruke'));

-- Neurosurgery department page explicitly lists both faculty with MS qualifications.
UPDATE doctors SET degrees_en=CASE WHEN degrees_en IS NULL OR trim(degrees_en)='' THEN 'MS' ELSE degrees_en END
WHERE lower(trim(name_en)) IN (lower('Dr. Mohammad Sanaullah'),lower('Dr. Md. Omar Faruke'));
