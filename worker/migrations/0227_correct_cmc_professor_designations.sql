-- 0227: Correct CMC faculty ranks where the official CMC records specify Professor rather than Associate Professor.

UPDATE doctors SET designation_en='Professor', designation='Professor', designation_bn='অধ্যাপক',
 source_refs_json=CASE WHEN instr(COALESCE(source_refs_json,'[]'),'https://cmc.gov.bd/Departments/Details/11')>0 THEN source_refs_json
 ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Official CMC faculty rank: Dr. Aniruddha Ghose","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Details/11","accessed_at":"2026-12-16"}')) END,
 updated_at='2026-12-16T00:00:00.000Z',updated_by='system-curation',data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Aniruddha Ghose');
UPDATE search_index SET searchable_text=trim(COALESCE(searchable_text,'')||' Professor অধ্যাপক'),
 normalized_tokens=trim(COALESCE(normalized_tokens,'')||' professor অধ্যাপক'),updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor' AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Aniruddha Ghose'));


UPDATE doctors SET designation_en='Professor', designation='Professor', designation_bn='অধ্যাপক',
 source_refs_json=CASE WHEN instr(COALESCE(source_refs_json,'[]'),'https://cmc.gov.bd/Departments/Details/11')>0 THEN source_refs_json
 ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Official CMC faculty rank: Dr. Abul Mansur Mohammad Rezaul Karim","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Details/11","accessed_at":"2026-12-16"}')) END,
 updated_at='2026-12-16T00:00:00.000Z',updated_by='system-curation',data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Abul Mansur Mohammad Rezaul Karim');
UPDATE search_index SET searchable_text=trim(COALESCE(searchable_text,'')||' Professor অধ্যাপক'),
 normalized_tokens=trim(COALESCE(normalized_tokens,'')||' professor অধ্যাপক'),updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor' AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Abul Mansur Mohammad Rezaul Karim'));


UPDATE doctors SET designation_en='Professor', designation='Professor', designation_bn='অধ্যাপক',
 source_refs_json=CASE WHEN instr(COALESCE(source_refs_json,'[]'),'https://cmc.gov.bd/Departments/Profile/109')>0 THEN source_refs_json
 ELSE json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',json('{"title":"Official CMC faculty rank: Dr. Mohammed Abu Yusuf Chowdhury","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Profile/109","accessed_at":"2026-12-16"}')) END,
 updated_at='2026-12-16T00:00:00.000Z',updated_by='system-curation',data_version=COALESCE(data_version,0)+1
WHERE lower(trim(name_en))=lower('Dr. Mohammed Abu Yusuf Chowdhury');
UPDATE search_index SET searchable_text=trim(COALESCE(searchable_text,'')||' Professor অধ্যাপক'),
 normalized_tokens=trim(COALESCE(normalized_tokens,'')||' professor অধ্যাপক'),updated_at='2026-12-16T00:00:00.000Z'
WHERE entity_type='doctor' AND entity_id IN (SELECT id FROM doctors WHERE lower(trim(name_en))=lower('Dr. Mohammed Abu Yusuf Chowdhury'));
