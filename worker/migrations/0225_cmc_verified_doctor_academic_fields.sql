-- 0225: Fill missing academic qualification fields for exact-name CMC faculty matches.
-- Only official CMC faculty records are used. No BMDC number, private chamber, phone,
-- consultation hours, or verification-status changes are inferred.
-- Existing values are preserved; only blank qualification fields are filled.


UPDATE doctors
SET degrees_en=CASE WHEN degrees_en IS NULL OR trim(degrees_en)='' THEN 'MS' ELSE degrees_en END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://cmc.gov.bd/Departments/Profile/375')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty profile: Dr. Abu Sayed Mohammad Iftekher Hossain","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Profile/375","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Abu Sayed Mohammad Iftekher Hossain')
  AND (degrees_en IS NULL OR trim(degrees_en)='' OR instr(COALESCE(source_refs_json,''),'https://cmc.gov.bd/Departments/Profile/375')=0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' MS Cardiac Surgery Chittagong Medical College Chattogram'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' ms cardiac surgery chittagong medical college chattogram'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
  AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Abu Sayed Mohammad Iftekher Hossain'));


UPDATE doctors
SET degrees_en=CASE WHEN degrees_en IS NULL OR trim(degrees_en)='' THEN 'MD' ELSE degrees_en END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://cmc.gov.bd/Departments/Profile/202')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty profile: Dr. Abu Yousuf Mohd. Nuruddin Jahangir","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Profile/202","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Abu Yousuf Mohd. Nuruddin Jahangir')
  AND (degrees_en IS NULL OR trim(degrees_en)='' OR instr(COALESCE(source_refs_json,''),'https://cmc.gov.bd/Departments/Profile/202')=0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' MD Cardiology Chittagong Medical College Chattogram'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' md cardiology chittagong medical college chattogram'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
  AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Abu Yousuf Mohd. Nuruddin Jahangir'));


UPDATE doctors
SET degrees_en=CASE WHEN degrees_en IS NULL OR trim(degrees_en)='' THEN 'FCPS, MD' ELSE degrees_en END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://cmc.gov.bd/Departments/Profile/114')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty profile: Dr. Abul Mansur Mohammad Rezaul Karim","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Profile/114","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Abul Mansur Mohammad Rezaul Karim')
  AND (degrees_en IS NULL OR trim(degrees_en)='' OR instr(COALESCE(source_refs_json,''),'https://cmc.gov.bd/Departments/Profile/114')=0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' FCPS, MD Medicine Chittagong Medical College Chattogram'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' fcps  md medicine chittagong medical college chattogram'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
  AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Abul Mansur Mohammad Rezaul Karim'));


UPDATE doctors
SET degrees_en=CASE WHEN degrees_en IS NULL OR trim(degrees_en)='' THEN 'FCPS, MD' ELSE degrees_en END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://cmc.gov.bd/Departments/Profile/106')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty profile: Dr. Aniruddha Ghose","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Profile/106","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Aniruddha Ghose')
  AND (degrees_en IS NULL OR trim(degrees_en)='' OR instr(COALESCE(source_refs_json,''),'https://cmc.gov.bd/Departments/Profile/106')=0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' FCPS, MD Medicine Chittagong Medical College Chattogram'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' fcps  md medicine chittagong medical college chattogram'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
  AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Aniruddha Ghose'));


UPDATE doctors
SET degrees_en=CASE WHEN degrees_en IS NULL OR trim(degrees_en)='' THEN 'MCPS, FCPS' ELSE degrees_en END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://www.cmc.gov.bd/Departments/Profile/310')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty profile: Dr. Kakoli Chowdhury","publisher":"Chittagong Medical College","source_url":"https://www.cmc.gov.bd/Departments/Profile/310","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Kakoli Chowdhury')
  AND (degrees_en IS NULL OR trim(degrees_en)='' OR instr(COALESCE(source_refs_json,''),'https://www.cmc.gov.bd/Departments/Profile/310')=0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' MCPS, FCPS Radiology Chittagong Medical College Chattogram'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' mcps  fcps radiology chittagong medical college chattogram'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
  AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Kakoli Chowdhury'));


UPDATE doctors
SET degrees_en=CASE WHEN degrees_en IS NULL OR trim(degrees_en)='' THEN 'MD' ELSE degrees_en END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://www.cmc.gov.bd/Departments/Profile/309')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty profile: Dr. Kazi Mohmmad Moinuddin","publisher":"Chittagong Medical College","source_url":"https://www.cmc.gov.bd/Departments/Profile/309","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Kazi Mohmmad Moinuddin')
  AND (degrees_en IS NULL OR trim(degrees_en)='' OR instr(COALESCE(source_refs_json,''),'https://www.cmc.gov.bd/Departments/Profile/309')=0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' MD Radiology Chittagong Medical College Chattogram'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' md radiology chittagong medical college chattogram'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
  AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Kazi Mohmmad Moinuddin'));


UPDATE doctors
SET degrees_en=CASE WHEN degrees_en IS NULL OR trim(degrees_en)='' THEN 'FCPS' ELSE degrees_en END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://www.cmc.gov.bd/Departments/Profile/307')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty profile: Dr. Shabiha Quadir","publisher":"Chittagong Medical College","source_url":"https://www.cmc.gov.bd/Departments/Profile/307","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Shabiha Quadir')
  AND (degrees_en IS NULL OR trim(degrees_en)='' OR instr(COALESCE(source_refs_json,''),'https://www.cmc.gov.bd/Departments/Profile/307')=0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' FCPS Radiology Chittagong Medical College Chattogram'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' fcps radiology chittagong medical college chattogram'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
  AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Shabiha Quadir'));


UPDATE doctors
SET degrees_en=CASE WHEN degrees_en IS NULL OR trim(degrees_en)='' THEN 'MS' ELSE degrees_en END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://cmc.gov.bd/Departments/Profile/270')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty profile: Dr. Milon Krishna Sarker","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Profile/270","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Milon Krishna Sarker')
  AND (degrees_en IS NULL OR trim(degrees_en)='' OR instr(COALESCE(source_refs_json,''),'https://cmc.gov.bd/Departments/Profile/270')=0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' MS Orthopaedic Surgery Chittagong Medical College Chattogram'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' ms orthopaedic surgery chittagong medical college chattogram'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
  AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Milon Krishna Sarker'));


UPDATE doctors
SET degrees_en=CASE WHEN degrees_en IS NULL OR trim(degrees_en)='' THEN 'FCPS, MS' ELSE degrees_en END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://www.cmc.gov.bd/Departments/Profile/377')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty profile: Dr. Mohammad Jahangir Alam","publisher":"Chittagong Medical College","source_url":"https://www.cmc.gov.bd/Departments/Profile/377","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Mohammad Jahangir Alam')
  AND (degrees_en IS NULL OR trim(degrees_en)='' OR instr(COALESCE(source_refs_json,''),'https://www.cmc.gov.bd/Departments/Profile/377')=0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' FCPS, MS Cardiac Surgery Chittagong Medical College Chattogram'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' fcps  ms cardiac surgery chittagong medical college chattogram'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
  AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Mohammad Jahangir Alam'));


UPDATE doctors
SET degrees_en=CASE WHEN degrees_en IS NULL OR trim(degrees_en)='' THEN 'FCPS' ELSE degrees_en END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://cmc.gov.bd/Departments/Profile/118')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty profile: Dr. Mohammad Mahmudur Rahaman Chowdhury","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Profile/118","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Mohammad Mahmudur Rahaman Chowdhury')
  AND (degrees_en IS NULL OR trim(degrees_en)='' OR instr(COALESCE(source_refs_json,''),'https://cmc.gov.bd/Departments/Profile/118')=0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' FCPS Medicine Chittagong Medical College Chattogram'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' fcps medicine chittagong medical college chattogram'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
  AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Mohammad Mahmudur Rahaman Chowdhury'));


UPDATE doctors
SET degrees_en=CASE WHEN degrees_en IS NULL OR trim(degrees_en)='' THEN 'MD' ELSE degrees_en END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://cmc.gov.bd/Departments/Profile/109')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty profile: Dr. Mohammed Abu Yusuf Chowdhury","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Profile/109","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Mohammed Abu Yusuf Chowdhury')
  AND (degrees_en IS NULL OR trim(degrees_en)='' OR instr(COALESCE(source_refs_json,''),'https://cmc.gov.bd/Departments/Profile/109')=0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' MD Medicine Chittagong Medical College Chattogram'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' md medicine chittagong medical college chattogram'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
  AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Mohammed Abu Yusuf Chowdhury'));


UPDATE doctors
SET degrees_en=CASE WHEN degrees_en IS NULL OR trim(degrees_en)='' THEN 'FCPS' ELSE degrees_en END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://cmc.gov.bd/Departments/Profile/121')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty profile: Dr. Mohammed Jahedul Islam","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Profile/121","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Mohammed Jahedul Islam')
  AND (degrees_en IS NULL OR trim(degrees_en)='' OR instr(COALESCE(source_refs_json,''),'https://cmc.gov.bd/Departments/Profile/121')=0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' FCPS Medicine Chittagong Medical College Chattogram'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' fcps medicine chittagong medical college chattogram'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
  AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Mohammed Jahedul Islam'));


UPDATE doctors
SET degrees_en=CASE WHEN degrees_en IS NULL OR trim(degrees_en)='' THEN 'FCPS' ELSE degrees_en END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://cmc.gov.bd/Departments/Profile/116')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty profile: Dr. Muhammed Syedul Alam","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Profile/116","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Muhammed Syedul Alam')
  AND (degrees_en IS NULL OR trim(degrees_en)='' OR instr(COALESCE(source_refs_json,''),'https://cmc.gov.bd/Departments/Profile/116')=0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' FCPS Medicine Chittagong Medical College Chattogram'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' fcps medicine chittagong medical college chattogram'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
  AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Muhammed Syedul Alam'));


UPDATE doctors
SET degrees_en=CASE WHEN degrees_en IS NULL OR trim(degrees_en)='' THEN 'MD' ELSE degrees_en END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://www.cmc.gov.bd/Departments/Profile/205')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty profile: Dr. Newaz Mohsin Ismail Yousuf","publisher":"Chittagong Medical College","source_url":"https://www.cmc.gov.bd/Departments/Profile/205","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Newaz Mohsin Ismail Yousuf')
  AND (degrees_en IS NULL OR trim(degrees_en)='' OR instr(COALESCE(source_refs_json,''),'https://www.cmc.gov.bd/Departments/Profile/205')=0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' MD Cardiology Chittagong Medical College Chattogram'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' md cardiology chittagong medical college chattogram'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
  AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Newaz Mohsin Ismail Yousuf'));


UPDATE doctors
SET degrees_en=CASE WHEN degrees_en IS NULL OR trim(degrees_en)='' THEN 'FCPS' ELSE degrees_en END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://cmc.gov.bd/Departments/Profile/123')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty profile: Dr. Ummay Fatema Khatun","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Profile/123","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Ummay Fatema Khatun')
  AND (degrees_en IS NULL OR trim(degrees_en)='' OR instr(COALESCE(source_refs_json,''),'https://cmc.gov.bd/Departments/Profile/123')=0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' FCPS Medicine Chittagong Medical College Chattogram'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' fcps medicine chittagong medical college chattogram'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
  AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Ummay Fatema Khatun'));


UPDATE doctors
SET degrees_en=CASE WHEN degrees_en IS NULL OR trim(degrees_en)='' THEN 'M. Phil' ELSE degrees_en END,
    source_refs_json=CASE
      WHEN instr(COALESCE(source_refs_json,'[]'),'https://www.cmc.gov.bd/Departments/Details/38')>0 THEN COALESCE(source_refs_json,'[]')
      ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
        json('{"title":"Official CMC faculty profile: Dr. Kazi Md. Alam","publisher":"Chittagong Medical College","source_url":"https://www.cmc.gov.bd/Departments/Details/38","accessed_at":"2026-12-16"}'))
    END,
    updated_at='2026-12-16T00:00:00.000Z',
    updated_by='system-curation',
    data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Kazi Md. Alam')
  AND (degrees_en IS NULL OR trim(degrees_en)='' OR instr(COALESCE(source_refs_json,''),'https://www.cmc.gov.bd/Departments/Details/38')=0);

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'') || ' M. Phil Radiology Chittagong Medical College Chattogram'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'') || ' m  phil radiology chittagong medical college chattogram'),
    updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor'
  AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Kazi Md. Alam'));


