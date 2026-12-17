-- 0234: Correct Abu Zahid's qualification transcription and source Mahfuj-Ul-Anwar's current academic role.
-- The journal sources do not establish Mahfuj-Ul-Anwar's degrees or any private chamber;
-- do not retain the unsupported MBBS/FCPS assertion or invent chamber details.

UPDATE doctors
SET degrees_en='MBBS, BCS (Health), MD (Cardiology), MACC (USA), FACP (USA), FESC',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
      json_object('title','Dr. Md. Abu Zahid Bosunia profile and qualifications','publisher','DoctorBangladesh','source_url','https://www.doctorbangladesh.com/dr-md-abu-zahid-bosunia/','accessed_at','2026-12-17','note','Corrected prior MESC transcription; profile lists MACC (USA).')),
    updated_at='2026-12-17T13:00:00.000Z',updated_by='source-enrichment',data_version=COALESCE(data_version,0)+1
WHERE id='rpmc-md-abu-zahid';

UPDATE doctors
SET degrees_en=NULL,
    designation_en='Associate Professor, Department of Medicine',
    institution='Rangpur Medical College',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
      json_object('title','Md. Mahfuj Ul Anwar — current academic affiliation and designation','publisher','Journal of Rangpur Medical College','source_url','https://journal.rpmc.edu.bd/index.php/jrpmc/article/view/211','accessed_at','2026-12-17','note','2026 journal article identifies him as Associate Professor, Department of Medicine, Rangpur Medical College; source does not establish degrees or a private chamber.')),
    updated_at='2026-12-17T13:00:00.000Z',updated_by='source-enrichment',data_version=COALESCE(data_version,0)+1
WHERE id='rpmc-md-mahfuj-ul-anwar';

UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'')||' MACC FACP FESC interventional cardiologist cardiology Mahfuj Ul Anwar Associate Professor Department of Medicine Rangpur Medical College'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'')||' macc facp fesc interventional cardiologist cardiology mahfuj ul anwar associate professor department medicine rangpur medical college'),
    updated_at='2026-12-17T13:00:00.000Z'
WHERE entity_type='doctor'
AND entity_id IN ('rpmc-md-abu-zahid','rpmc-md-mahfuj-ul-anwar');
