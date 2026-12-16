-- Source-backed qualification enrichment. Keep existing verification states unchanged.
-- Applied through the MediSondhan hybrid database write path; do not execute as a raw D1-only write.

UPDATE doctors
SET degrees_en='MBBS, BCS (Health), MD (Respiratory Medicine)',
    institution='Chittagong General Hospital',
    designation_en='Assistant Professor',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
      json_object('title','Asst. Prof Dr Romal Chowdhury — Popular Chattogram profile','publisher','Popular Diagnostic Centre Ltd.','source_url','https://www.populardiagnostic.com/doctors/chest-medicine/asst-prof-dr-romal-chowdhury/7335','accessed_at','2026-12-16')),
    updated_at='2026-12-16T10:30:00.000Z',updated_by='source-enrichment',data_version=data_version+1
WHERE id='chattogram-popular-romal-chowdhury' AND (degrees_en IS NULL OR trim(degrees_en)='');

UPDATE doctors
SET degrees_en='MBBS, BCS (Health), MD (Cardiology)',
    institution='Sir Salimullah Medical College & Mitford Hospital',
    designation_en='Assistant Professor',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
      json_object('title','Asst. Pro. Dr. Md. Rokun Uddin — Doctor Profile','publisher','Popular Diagnostic Centre Ltd.','source_url','https://old.populardiagnostic.com/our-doctor-profile/4164/Asst.-Pro.-Dr.-Md.-Rokun-Uddin','accessed_at','2026-12-16')),
    updated_at='2026-12-16T10:30:00.000Z',updated_by='source-enrichment',data_version=data_version+1
WHERE id='chattogram-popular-rokun-uddin' AND (degrees_en IS NULL OR trim(degrees_en)='');

UPDATE doctors
SET degrees_en='MBBS, BCS (Health), MS (Neurosurgery), FACS (USA)',
    institution='Chittagong Medical College & Hospital',
    designation_en='Assistant Professor, Neurosurgery',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
      json_object('title','Dr. Md. Sanaullah Shamim — Neurosurgery profile','publisher','Medic BD','source_url','https://medic.bd/doctor/dr-md-sanaullah-shamim-neurosurgeon-chattogram','accessed_at','2026-12-16')),
    updated_at='2026-12-16T10:30:00.000Z',updated_by='source-enrichment',data_version=data_version+1
WHERE id='chattogram-popular-sanaullah-shamim' AND (degrees_en IS NULL OR trim(degrees_en)='');

UPDATE doctors
SET degrees_en='MBBS, BCS (Health), MS (Orthopaedic Surgery)',
    institution='Rangpur Medical College & Hospital',
    designation_en='Associate Professor, Orthopaedics',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
      json_object('title','Dr. Md. Ashfaqur Rahman (Romel) — Orthopaedics profile','publisher','Medic BD','source_url','https://medic.bd/doctor/dr-md-ashfaqur-rahman-romel-orthopedic-surgeon-rangpur','accessed_at','2026-12-16')),
    updated_at='2026-12-16T10:30:00.000Z',updated_by='source-enrichment',data_version=data_version+1
WHERE id='rpmc-md-ashfaqur-rahman' AND (degrees_en IS NULL OR trim(degrees_en)='');

UPDATE doctors
SET degrees_en='MBBS, FCPS (Medicine)',
    designation_en='Associate Professor, Medicine',
    source_refs_json=json_insert(COALESCE(NULLIF(source_refs_json,''),'[]'),'$[#]',
      json_object('title','Asso. Prof. Dr. Md. Jahangir Kabir Polash — Medicine profile','publisher','Popular Diagnostic Centre Ltd.','source_url','https://www.populardiagnostic.com/doctors/medicine/asso-prof-dr-md-jahangir-kabir-polash-medicine/3923','accessed_at','2026-12-16')),
    updated_at='2026-12-16T10:30:00.000Z',updated_by='source-enrichment',data_version=data_version+1
WHERE id='rpmc-md-jahangir-kabir' AND (degrees_en IS NULL OR trim(degrees_en)='');

-- Md. Shafiul Alam is intentionally excluded: the available institutional and
-- third-party sources conflict on current designation and subspecialty identity.
