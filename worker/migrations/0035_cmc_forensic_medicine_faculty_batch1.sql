-- CMC Department of Forensic Medicine faculty batch 1 (5 roster entries).
-- Source: official CMC department roster; names, listed qualifications and designations only.
-- No chamber, consultation schedule, private phone or BM&DC registration is asserted.
-- All records remain pending_review pending independent manual verification.

INSERT OR IGNORE INTO doctors
(id,name_bn,name_en,degrees_bn,degrees_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
VALUES
('cmc-forensic-sumon-mutsuddy','অধ্যাপক ডা. সুমন মুৎসুদ্দী','Dr. Sumon Mutsuddy','MCPS','MCPS','["Forensic Medicine"]','["dghs-facility-10000756"]','pending_review','[{"title":"Department of Forensic Medicine — Faculty Members","publisher":"Chittagong Medical College","source_url":"https://www.cmc.gov.bd/Departments/Details/9","accessed_at":"2026-11-29"}]','system-seed','system-seed'),
('cmc-forensic-khaled-hossain','অধ্যাপক ডা. খালেদ হোসেন','Dr. Khaled Hossain','MBBS','MBBS','["Forensic Medicine"]','["dghs-facility-10000756"]','pending_review','[{"title":"Department of Forensic Medicine — Faculty Members","publisher":"Chittagong Medical College","source_url":"https://www.cmc.gov.bd/Departments/Details/9","accessed_at":"2026-11-29"}]','system-seed','system-seed'),
('cmc-forensic-sumon-das','ডা. সুমন দাস','Dr. Sumon Das','MPhil','M. Phil','["Forensic Medicine"]','["dghs-facility-10000756"]','pending_review','[{"title":"Department of Forensic Medicine — Faculty Members","publisher":"Chittagong Medical College","source_url":"https://www.cmc.gov.bd/Departments/Details/9","accessed_at":"2026-11-29"}]','system-seed','system-seed'),
('cmc-forensic-chinmay-barua','ডা. চিন্ময় বড়ুয়া','Dr. Chinmay Barua','MBBS','MBBS','["Forensic Medicine"]','["dghs-facility-10000756"]','pending_review','[{"title":"Department of Forensic Medicine — Faculty Members","publisher":"Chittagong Medical College","source_url":"https://www.cmc.gov.bd/Departments/Details/9","accessed_at":"2026-11-29"}]','system-seed','system-seed'),
('cmc-forensic-aparna-das','ডা. অপর্ণা দাস','Dr. Aparna Das','FCPS (Paediatrics)','FCPS (Paediatrics)','["Forensic Medicine"]','["dghs-facility-10000756"]','pending_review','[{"title":"Department of Forensic Medicine — Faculty Members","publisher":"Chittagong Medical College","source_url":"https://www.cmc.gov.bd/Departments/Details/9","accessed_at":"2026-11-29"}]','system-seed','system-seed');

INSERT OR IGNORE INTO search_index
(entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,normalized_tokens,district,area,specialty_or_category,searchable_text)
VALUES
('doctor','cmc-forensic-sumon-mutsuddy','অধ্যাপক ডা. সুমন মুৎসুদ্দী','Dr. Sumon Mutsuddy','["সুমন মুৎসুদ্দী"]','["Sumon Mutsuddy"]','["sumon mutsuddy","suman mutsuddy"]','অধ্যাপক ডা সুমন মুৎসুদ্দী dr sumon mutsuddy forensic medicine','Chattogram','Panchlaish','Forensic Medicine','অধ্যাপক ডা. সুমন মুৎসুদ্দী Dr. Sumon Mutsuddy Forensic Medicine Chittagong Medical College Chattogram'),
('doctor','cmc-forensic-khaled-hossain','অধ্যাপক ডা. খালেদ হোসেন','Dr. Khaled Hossain','["খালেদ হোসেন"]','["Khaled Hossain"]','["khaled hossain","khalid hossain"]','অধ্যাপক ডা খালেদ হোসেন dr khaled hossain forensic medicine','Chattogram','Panchlaish','Forensic Medicine','অধ্যাপক ডা. খালেদ হোসেন Dr. Khaled Hossain Forensic Medicine Chittagong Medical College Chattogram'),
('doctor','cmc-forensic-sumon-das','ডা. সুমন দাস','Dr. Sumon Das','["সুমন দাস"]','["Sumon Das"]','["sumon das","suman das"]','ডা সুমন দাস dr sumon das forensic medicine','Chattogram','Panchlaish','Forensic Medicine','ডা. সুমন দাস Dr. Sumon Das Forensic Medicine Chittagong Medical College Chattogram'),
('doctor','cmc-forensic-chinmay-barua','ডা. চিন্ময় বড়ুয়া','Dr. Chinmay Barua','["চিন্ময় বড়ুয়া"]','["Chinmay Barua"]','["chinmay barua","chinmoy barua"]','ডা চিন্ময় বড়ুয়া dr chinmay barua forensic medicine','Chattogram','Panchlaish','Forensic Medicine','ডা. চিন্ময় বড়ুয়া Dr. Chinmay Barua Forensic Medicine Chittagong Medical College Chattogram'),
('doctor','cmc-forensic-aparna-das','ডা. অপর্ণা দাস','Dr. Aparna Das','["অপর্ণা দাস"]','["Aparna Das"]','["aparna das"]','ডা অপর্ণা দাস dr aparna das forensic medicine','Chattogram','Panchlaish','Forensic Medicine','ডা. অপর্ণা দাস Dr. Aparna Das Forensic Medicine Chittagong Medical College Chattogram');
