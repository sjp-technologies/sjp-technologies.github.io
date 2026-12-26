-- 0346: permanently remove three owner-rejected, obsolete Rangpur doctor records.
-- Safety: every requested name must resolve to exactly one Rangpur doctor row.
-- This migration deletes only those three records and their doctor identity/search references.

CREATE TEMP TABLE _rangpur_doctors_to_remove (
  target_key TEXT NOT NULL UNIQUE,
  doctor_id TEXT NOT NULL UNIQUE
);

INSERT INTO _rangpur_doctors_to_remove(target_key, doctor_id)
SELECT 'mostafizur-rahman-akand', id
FROM doctors
WHERE (name_bn LIKE '%মোস্তাফিজুর%রহমান%আকন্দ%'
       OR name_en LIKE '%Mostafizur%Rahman%Akand%'
       OR name_en LIKE '%Mostafizur%Rahman%Akond%'
       OR name_en LIKE '%Mustafizur%Rahman%Akand%')
  AND (id LIKE 'rpmc-%' OR id LIKE 'rangpur-%'
       OR COALESCE(institution,'') LIKE '%রংপুর%'
       OR COALESCE(institution,'') LIKE '%Rangpur%');

INSERT INTO _rangpur_doctors_to_remove(target_key, doctor_id)
SELECT 'sayada-siraj', id
FROM doctors
WHERE (name_bn LIKE '%সায়াদা%সিরাজ%'
       OR name_bn LIKE '%সাইয়াদা%সিরাজ%'
       OR name_en LIKE '%Sayada%Siraj%'
       OR name_en LIKE '%Syeda%Siraj%'
       OR name_en LIKE '%Saiyada%Siraj%')
  AND (id LIKE 'rpmc-%' OR id LIKE 'rangpur-%'
       OR COALESCE(institution,'') LIKE '%রংপুর%'
       OR COALESCE(institution,'') LIKE '%Rangpur%');

INSERT INTO _rangpur_doctors_to_remove(target_key, doctor_id)
SELECT 'sk-mahmudul-bari', id
FROM doctors
WHERE (name_bn LIKE '%এস%কে%মাহমুদুল%বারী%'
       OR name_en LIKE '%S K Mahmudul Bari%'
       OR name_en LIKE '%SK Mahmudul Bari%'
       OR name_en LIKE '%S.K. Mahmudul Bari%'
       OR (name_en LIKE '%Mahmudul%Bari%'
           AND (name_en LIKE '%S K%' OR name_en LIKE '%S.K.%' OR name_en LIKE '%SK%')))
  AND (id LIKE 'rpmc-%' OR id LIKE 'rangpur-%'
       OR COALESCE(institution,'') LIKE '%রংপুর%'
       OR COALESCE(institution,'') LIKE '%Rangpur%');

-- Abort before any deletion unless exactly three unique target records matched.
CREATE TEMP TABLE _rangpur_doctor_removal_guard (
  matched_count INTEGER NOT NULL CHECK (matched_count = 3)
);
INSERT INTO _rangpur_doctor_removal_guard
SELECT COUNT(*) FROM _rangpur_doctors_to_remove;

-- Preserve a permanent audit record, then remove every public and identity index.
INSERT INTO audit_logs(actor_uid, action, entity_type, entity_id, before_snapshot, after_snapshot)
SELECT 'owner',
       'OWNER_REQUESTED_PERMANENT_DOCTOR_REMOVAL',
       'doctors',
       d.id,
       json_object('id',d.id,'name_bn',d.name_bn,'name_en',d.name_en,
                   'institution',d.institution,'verification_status',d.verification_status,
                   'chamber_locations_json',d.chamber_locations_json),
       json_object('removed',json('true'),
                   'reason','Owner confirmed no current doctor or chamber in Rangpur',
                   'removed_at',strftime('%Y-%m-%dT%H:%M:%fZ','now'))
FROM doctors d
JOIN _rangpur_doctors_to_remove x ON x.doctor_id=d.id;

DELETE FROM search_index
WHERE entity_type='doctor'
  AND entity_id IN (SELECT doctor_id FROM _rangpur_doctors_to_remove);

DELETE FROM master_data_identity_aliases
WHERE entity_type='doctor'
  AND entity_id IN (SELECT doctor_id FROM _rangpur_doctors_to_remove);

DELETE FROM master_data_identity
WHERE entity_type='doctor'
  AND entity_id IN (SELECT doctor_id FROM _rangpur_doctors_to_remove);

DELETE FROM admin_content_state
WHERE entity_type='doctor'
  AND entity_id IN (SELECT doctor_id FROM _rangpur_doctors_to_remove);

DELETE FROM doctors
WHERE id IN (SELECT doctor_id FROM _rangpur_doctors_to_remove);

-- Final in-migration assertion: no doctor, search, or alias rows remain.
CREATE TEMP TABLE _rangpur_doctor_removal_verify (
  remaining_count INTEGER NOT NULL CHECK (remaining_count = 0)
);
INSERT INTO _rangpur_doctor_removal_verify
SELECT
  (SELECT COUNT(*) FROM doctors WHERE id IN (SELECT doctor_id FROM _rangpur_doctors_to_remove))
  + (SELECT COUNT(*) FROM search_index WHERE entity_type='doctor' AND entity_id IN (SELECT doctor_id FROM _rangpur_doctors_to_remove))
  + (SELECT COUNT(*) FROM master_data_identity_aliases WHERE entity_type='doctor' AND entity_id IN (SELECT doctor_id FROM _rangpur_doctors_to_remove))
  + (SELECT COUNT(*) FROM master_data_identity WHERE entity_type='doctor' AND entity_id IN (SELECT doctor_id FROM _rangpur_doctors_to_remove));

-- Applied to the pinned production Turso failover through the owner-approved doctor migration workflow.
