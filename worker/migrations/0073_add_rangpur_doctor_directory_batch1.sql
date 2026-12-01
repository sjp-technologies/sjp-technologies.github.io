-- Initial Rangpur Division doctor directory batch.
-- Doctor identity, qualifications and BMDC identifiers are from public doctor profiles
-- carrying BMDC verification labels; chamber schedules are intentionally not asserted here.
INSERT OR IGNORE INTO doctors
(id,name_bn,name_en,degrees_bn,degrees_en,specialties_json,workplace_ids_json,chamber_locations_json,
 verification_status,source_refs_json,created_by,updated_by,designation_bn,designation_en,
 bmdc_registration_number,bmdc_check_status,last_verified_at)
VALUES
('rangpur-raihan-ahmad','ডা. রায়হান আহমদ','Dr. Raihan Ahmad',
 'MBBS, FCPS (Medicine), MD (Neurology), CCD (Diabetology)',
 'MBBS, FCPS (Medicine), MD (Neurology), CCD (Diabetology)',
 '["Neurology","Medicine","Diabetology"]','[]','[]','verified',
 '[{"title":"Dr. Raihan Ahmad — BMDC verified profile","publisher":"DoctorBangladesh.bd","source_url":"https://doctorbangladesh.bd/doctors/dr-raihan-ahmad","accessed_at":"2026-12-01"}]',
 'system-curation','system-curation','সহকারী অধ্যাপক (মেডিসিন)','Assistant Professor (Medicine)',
 'A62771','not_checked','2026-12-01T00:00:00Z'),
('rangpur-shajadur-rahman','ডা. মোঃ সাজাদুর রহমান','Dr. Md. Shajadur Rahman',
 'MBBS, MD (Cardiology), FCPS (Medicine), MCPS (Medicine)',
 'MBBS, MD (Cardiology), FCPS (Medicine), MCPS (Medicine)',
 '["Cardiology","Medicine"]','[]','[]','verified',
 '[{"title":"Cardiologists in Rangpur — BMDC verified doctor listing","publisher":"RogirBondhu","source_url":"https://rogirbondhu.com/doctors/specialty/cardiologist/rangpur","accessed_at":"2026-12-01"}]',
 'system-curation','system-curation',NULL,NULL,'A-54764','not_checked','2026-12-01T00:00:00Z'),
('rangpur-abu-md-towab','ডা. আবু মোঃ তোয়াব','Dr. Abu Md. Towab',
 'MBBS, MD (Cardiology), CCD (BIRDEM), MACP (USA)',
 'MBBS, MD (Cardiology), CCD (BIRDEM), MACP (USA)',
 '["Cardiology","Diabetology"]','[]','[]','verified',
 '[{"title":"Cardiologists in Rangpur — BMDC verified doctor listing","publisher":"RogirBondhu","source_url":"https://rogirbondhu.com/doctors/specialty/cardiologist/rangpur","accessed_at":"2026-12-01"}]',
 'system-curation','system-curation',NULL,NULL,'A-44103','not_checked','2026-12-01T00:00:00Z');

INSERT OR IGNORE INTO search_index
(entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,
 normalized_tokens,district,area,specialty_or_category,searchable_text)
VALUES
('doctor','rangpur-raihan-ahmad','ডা. রায়হান আহমদ','Dr. Raihan Ahmad','["রায়হান আহমদ","ডাঃ রায়হান আহমেদ"]',
 '["Raihan Ahmad"]','["raihan ahmad","dr raihan ahmad"]',
 'রায়হান আহমদ raihan ahmad neurologist medicine diabetology rangpur',
 'Rangpur','Rangpur Sadar','Neurology',
 'ডা. রায়হান আহমদ Dr. Raihan Ahmad MBBS FCPS Medicine MD Neurology CCD Diabetology Assistant Professor Medicine Rangpur Medical College Hospital Rangpur BMDC A62771'),
('doctor','rangpur-shajadur-rahman','ডা. মোঃ সাজাদুর রহমান','Dr. Md. Shajadur Rahman','["সাজাদুর রহমান"]',
 '["Shajadur Rahman"]','["md shajadur rahman","shajadur rahman"]',
 'সাজাদুর রহমান shajadur rahman cardiologist cardiology medicine rangpur',
 'Rangpur','Rangpur Sadar','Cardiology',
 'ডা. মোঃ সাজাদুর রহমান Dr. Md. Shajadur Rahman MBBS MD Cardiology FCPS Medicine MCPS Medicine Cardiologist Rangpur BMDC A-54764'),
('doctor','rangpur-abu-md-towab','ডা. আবু মোঃ তোয়াব','Dr. Abu Md. Towab','["আবু মোঃ তোয়াব"]',
 '["Abu Md Towab"]','["abu md towab","abu towab"]',
 'আবু মোঃ তোয়াব abu md towab cardiologist diabetologist rangpur',
 'Rangpur','Rangpur Sadar','Cardiology',
 'ডা. আবু মোঃ তোয়াব Dr. Abu Md. Towab MBBS MD Cardiology CCD BIRDEM MACP USA Cardiologist Diabetologist Rangpur BMDC A-44103');

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES
('system-curation','publish_rangpur_doctor_directory_batch','doctor','rangpur-doctor-batch-1',
 '{"count":3,"district":"Rangpur","chamber_schedules":"not_added_without further verification","bmdc_check_status":"not_checked","sources":["DoctorBangladesh.bd","RogirBondhu"]}');
