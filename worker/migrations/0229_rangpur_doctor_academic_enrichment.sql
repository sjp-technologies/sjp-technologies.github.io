-- 0229: Source-backed Rangpur doctor academic-field enrichment.
-- Preserve verification status. Chamber schedules are not changed by this migration.

UPDATE doctors
SET degrees_en='MBBS, MD (Medicine), RpMCH',
    institution='Rangpur Medical College & Hospital',
    designation_en='Associate Professor, Medicine',
    designation='Associate Professor',
    designation_bn='সহযোগী অধ্যাপক',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
      json('{"title":"Asso. Prof. Dr. Helal Mia — official doctor profile","publisher":"Popular Diagnostic Centre Ltd.","source_url":"https://www.populardiagnostic.com/doctors/medicine/asso-prof-dr-helal-mia-medicine/3653","accessed_at":"2026-12-16"}')),
    updated_at='2026-12-16T12:00:00.000Z',
    updated_by='source-enrichment',
    data_version=COALESCE(data_version,0)+1
WHERE id='rangpur-popular-helal-mia'
  AND (degrees_en IS NULL OR trim(degrees_en)='');

UPDATE doctors
SET degrees_en='MBBS, MD (Medicine), RpMCH',
    institution='Rangpur Medical College & Hospital',
    designation_en='Assistant Professor, Medicine',
    designation='Assistant Professor',
    designation_bn='সহকারী অধ্যাপক',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
      json('{"title":"Asst. Prof. Dr. Priobrata Karmoker — official doctor profile","publisher":"Popular Diagnostic Centre Ltd.","source_url":"https://www.populardiagnostic.com/doctors/medicine/asst-prof-dr-priobrata-karmoker-medicine/3629","accessed_at":"2026-12-16"}')),
    updated_at='2026-12-16T12:00:00.000Z',
    updated_by='source-enrichment',
    data_version=COALESCE(data_version,0)+1
WHERE id='rangpur-popular-priyabrata-karmokar'
  AND (degrees_en IS NULL OR trim(degrees_en)='');

UPDATE doctors
SET degrees_en='MBBS, MD (Gastroenterology), MACP (USA), MACG (USA)',
    institution='Rangpur Medical College & Hospital',
    designation_en='Assistant Professor, Gastroenterology',
    designation='Assistant Professor',
    designation_bn='সহকারী অধ্যাপক',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
      json('{"title":"Asst. Prof. Dr. Md. Shakhawat Hossain — official doctor profile","publisher":"Popular Diagnostic Centre Ltd.","source_url":"https://www.populardiagnostic.com/doctors/gastroenterology/asst-prof-dr-md-shakhawat-hossain-gastroenterology/4154","accessed_at":"2026-12-16"}'),
      json('{"title":"Editorial Masthead — Journal of Rangpur Medical College","publisher":"Rangpur Medical College","source_url":"https://journal.rpmc.edu.bd/index.php/jrpmc/about/editorialMasthead","accessed_at":"2026-12-16"}')),
    updated_at='2026-12-16T12:00:00.000Z',
    updated_by='source-enrichment',
    data_version=COALESCE(data_version,0)+1
WHERE id='rpmc-md-shakhawat-hossain'
  AND (degrees_en IS NULL OR trim(degrees_en)='');

-- Search index receives the newly verified academic terms; status is unchanged.
UPDATE search_index
SET searchable_text=trim(COALESCE(searchable_text,'')||' MBBS MD Medicine Gastroenterology RpMCH MACP MACG Associate Professor Assistant Professor Rangpur Medical College'),
    normalized_tokens=trim(COALESCE(normalized_tokens,'')||' mbbs md medicine gastroenterology rpmch macp macg associate professor assistant'),
    updated_at='2026-12-16T12:00:00.000Z'
WHERE entity_type='doctor'
  AND entity_id IN ('rangpur-popular-helal-mia','rangpur-popular-priyabrata-karmokar','rpmc-md-shakhawat-hossain');
