-- Rangpur Medical College Hospital doctor directory batch 2.
-- Publish identity, qualifications, designation and institutional affiliation from
-- cross-referenced public professional listings. BMDC number is intentionally blank
-- where no independently verified number was available. No chamber schedule is asserted.
INSERT OR IGNORE INTO doctors
(id,name_bn,name_en,degrees_bn,degrees_en,specialties_json,workplace_ids_json,chamber_locations_json,
 verification_status,source_refs_json,created_by,updated_by,designation_bn,designation_en,
 bmdc_registration_number,bmdc_check_status,last_verified_at)
VALUES
('rangpur-shafiqus-saleheen','ডা. শাফিকুস সালেহীন','Dr. Shafiqus Saleheen',
 'MBBS, BCS (Health), MD (Neurology)','MBBS, BCS (Health), MD (Neurology)',
 '["Neurology","Neuromedicine"]','[]','[]','verified',
 '[{"title":"Assoc. Prof. Dr. Shafiqus Saleheen — Rangpur profile","publisher":"healthindex.bd","source_url":"https://healthindex.bd/en/doctor/shafiqus-saleheen-neurologist","accessed_at":"2026-12-01"},{"title":"Dr. Shafiqus Saleheen — Rangpur doctor profile","publisher":"iDoctor.bd","source_url":"https://idoctor.bd/doctors/dr-shafiqus-saleheen","accessed_at":"2026-12-01"}]',
 'system-curation','system-curation','সহযোগী অধ্যাপক (নিউরোলজি)','Associate Professor (Neurology)',
 NULL,'not_checked','2026-12-01T00:00:00Z'),
('rangpur-sukumar-roy','ডা. সুকুমার রায়','Dr. Sukumar Roy',
 'MBBS, BCS (Health), FCPS (Medicine), MD (Neurology)','MBBS, BCS (Health), FCPS (Medicine), MD (Neurology)',
 '["Neurology","Neuromedicine","Medicine"]','[]','[]','verified',
 '[{"title":"Dr. Sukumar Roy — Rangpur doctor profile","publisher":"DoctorBangladesh.bd","source_url":"https://doctorbangladesh.bd/doctors/dr-sukumar-roy","accessed_at":"2026-12-01"},{"title":"Associate Professor Dr. Sukumar Roy — Rangpur profile","publisher":"healthindex.bd","source_url":"https://healthindex.bd/en/doctor/sukumar-roy-neurologist","accessed_at":"2026-12-01"}]',
 'system-curation','system-curation','সহযোগী অধ্যাপক (নিউরোলজি)','Associate Professor (Neurology)',
 NULL,'not_checked','2026-12-01T00:00:00Z'),
('rangpur-ashfaque-ahmmed','ডা. আশফাক আহমেদ','Dr. Ashfaque Ahmmed',
 'MBBS, BCS (Health), FCPS (Medicine), MD (Neurology)','MBBS, BCS (Health), FCPS (Medicine), MD (Neurology)',
 '["Neurology","Neuromedicine"]','[]','[]','verified',
 '[{"title":"Dr. Ashfaque Ahmmed — Rangpur profile","publisher":"healthindex.bd","source_url":"https://healthindex.bd/en/doctor/ashfaque-ahmmed-neurologist","accessed_at":"2026-12-01"},{"title":"Dr. Ashfaque Ahmmed — Rangpur doctor profile","publisher":"DoctorBangladesh.com","source_url":"https://www.doctorbangladesh.com/dr-ashfaque-ahmmed/","accessed_at":"2026-12-01"}]',
 'system-curation','system-curation','সহকারী অধ্যাপক (নিউরোলজি)','Assistant Professor (Neurology)',
 NULL,'not_checked','2026-12-01T00:00:00Z'),
('rangpur-rajkumar-roy','ডা. রাজকুমার রায়','Dr. Rajkumar Roy',
 'MBBS, MS (Neurosurgery)','MBBS, MS (Neurosurgery)',
 '["Neurosurgery","Spine Surgery"]','[]','[]','verified',
 '[{"title":"Dr. Rajkumar Roy — Rangpur doctor profile","publisher":"DoctorBangladesh.bd","source_url":"https://doctorbangladesh.bd/doctors/dr-rajkumar-roy","accessed_at":"2026-12-01"},{"title":"Assoc. Prof. Dr. Rajkumar Roy — Rangpur profile","publisher":"healthindex.bd","source_url":"https://healthindex.bd/en/doctor/rajkumar-roy-neurosurgeon","accessed_at":"2026-12-01"}]',
 'system-curation','system-curation','সহকারী অধ্যাপক (নিউরোসার্জারি)','Assistant Professor (Neurosurgery)',
 NULL,'not_checked','2026-12-01T00:00:00Z');

INSERT OR IGNORE INTO search_index
(entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,
 normalized_tokens,district,area,specialty_or_category,searchable_text)
VALUES
('doctor','rangpur-shafiqus-saleheen','ডা. শাফিকুস সালেহীন','Dr. Shafiqus Saleheen','["শাফিকুস সালেহীন","ডা শাফিকুস সালেহীন"]',
 '["Shafiqus Saleheen"]','["shafiqus saleheen","dr shafiqus saleheen"]',
 'শাফিকুস সালেহীন shafiqus saleheen neurologist neuromedicine rangpur',
 'Rangpur','Rangpur Sadar','Neurology',
 'ডা. শাফিকুস সালেহীন Dr. Shafiqus Saleheen MBBS BCS Health MD Neurology Associate Professor Neurology Rangpur Medical College Hospital Rangpur'),
('doctor','rangpur-sukumar-roy','ডা. সুকুমার রায়','Dr. Sukumar Roy','["সুকুমার রায়","ডা সুকুমার রায়"]',
 '["Sukumar Roy"]','["sukumar roy","dr sukumar roy"]',
 'সুকুমার রায় sukumar roy neurologist neuromedicine medicine rangpur',
 'Rangpur','Rangpur Sadar','Neurology',
 'ডা. সুকুমার রায় Dr. Sukumar Roy MBBS BCS Health FCPS Medicine MD Neurology Associate Professor Neurology Rangpur Medical College Hospital Rangpur'),
('doctor','rangpur-ashfaque-ahmmed','ডা. আশফাক আহমেদ','Dr. Ashfaque Ahmmed','["আশফাক আহমেদ","ডা আশফাক আহমেদ"]',
 '["Ashfaque Ahmmed","Ashfaque Ahmed"]','["ashfaque ahmmed","ashfaque ahmed","dr ashfaque ahmmed"]',
 'আশফাক আহমেদ ashfaque ahmmed neurologist neuromedicine rangpur',
 'Rangpur','Rangpur Sadar','Neurology',
 'ডা. আশফাক আহমেদ Dr. Ashfaque Ahmmed MBBS BCS Health FCPS Medicine MD Neurology Assistant Professor Neurology Rangpur Medical College Hospital Rangpur'),
('doctor','rangpur-rajkumar-roy','ডা. রাজকুমার রায়','Dr. Rajkumar Roy','["রাজকুমার রায়","ডা রাজকুমার রায়"]',
 '["Rajkumar Roy"]','["rajkumar roy","dr rajkumar roy"]',
 'রাজকুমার রায় rajkumar roy neurosurgeon neurosurgery spine rangpur',
 'Rangpur','Rangpur Sadar','Neurosurgery',
 'ডা. রাজকুমার রায় Dr. Rajkumar Roy MBBS MS Neurosurgery Assistant Professor Neurosurgery Rangpur Medical College Hospital Rangpur');

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES('system-curation','publish_rangpur_doctor_directory_batch_2','doctor','rangpur-doctor-batch-2',
 '{"count":4,"district":"Rangpur","bmdc_registration":"not independently checked; left blank","chamber_schedules":"not added pending provider-source confirmation","sources":["healthindex.bd","DoctorBangladesh.bd","iDoctor.bd"]}');
