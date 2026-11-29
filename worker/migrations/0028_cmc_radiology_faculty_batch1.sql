-- CMC Department of Radiology faculty batch 1 (4 records).
-- Official CMC department roster confirms names, designation and listed qualifications.
-- These are institutional directory entries, NOT verified private chamber/appointment listings.
-- No BM&DC registration, phone, chamber or consultation schedule is asserted.
-- All records remain pending_review until independently checked.

INSERT OR IGNORE INTO doctors
(id,name_bn,name_en,degrees_bn,degrees_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
VALUES
('cmc-radiology-kazi-md-alam','ডা. কাজী মোঃ আলম','Dr. Kazi Md. Alam','M.Phil','M.Phil','["Radiology"]','["dghs-facility-10000756"]','pending_review','[{"title":"Department of Radiology — Faculty Members","publisher":"Chittagong Medical College","source_url":"https://www.cmc.gov.bd/Departments/Details/38","accessed_at":"2026-11-29"}]','system-seed','system-seed'),
('cmc-radiology-shabiha-quadir','ডা. শাবিহা কাদির','Dr. Shabiha Quadir','FCPS','FCPS','["Radiology"]','["dghs-facility-10000756"]','pending_review','[{"title":"Department of Radiology — Faculty Members","publisher":"Chittagong Medical College","source_url":"https://www.cmc.gov.bd/Departments/Details/38","accessed_at":"2026-11-29"}]','system-seed','system-seed'),
('cmc-radiology-kazi-mohmmad-moinuddin','ডা. কাজী মোহাম্মদ মঈনুদ্দিন','Dr. Kazi Mohmmad Moinuddin','MD','MD','["Radiology"]','["dghs-facility-10000756"]','pending_review','[{"title":"Department of Radiology — Faculty Members","publisher":"Chittagong Medical College","source_url":"https://www.cmc.gov.bd/Departments/Details/38","accessed_at":"2026-11-29"}]','system-seed','system-seed'),
('cmc-radiology-kakoli-chowdhury','ডা. কাকলী চৌধুরী','Dr. Kakoli Chowdhury','MCPS, FCPS','MCPS, FCPS','["Radiology"]','["dghs-facility-10000756"]','pending_review','[{"title":"Department of Radiology — Faculty Members","publisher":"Chittagong Medical College","source_url":"https://www.cmc.gov.bd/Departments/Details/38","accessed_at":"2026-11-29"}]','system-seed','system-seed');

INSERT OR IGNORE INTO search_index
(entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,normalized_tokens,district,area,specialty_or_category,searchable_text)
VALUES
('doctor','cmc-radiology-kazi-md-alam','ডা. কাজী মোঃ আলম','Dr. Kazi Md. Alam','[]','["Kazi Mohammad Alam"]','["kazi md alam","kazi mohammad alam","kazi alam"]','ডা কাজী মোঃ আলম dr kazi md alam radiology','Chattogram','Panchlaish','Radiology','ডা. কাজী মোঃ আলম Dr. Kazi Md. Alam Radiology Chittagong Medical College Chattogram'),
('doctor','cmc-radiology-shabiha-quadir','ডা. শাবিহা কাদির','Dr. Shabiha Quadir','[]','["Shabiha Qadir"]','["shabiha quadir","shabiha qadir"]','ডা শাবিহা কাদির dr shabiha quadir radiology','Chattogram','Panchlaish','Radiology','ডা. শাবিহা কাদির Dr. Shabiha Quadir Radiology Chittagong Medical College Chattogram'),
('doctor','cmc-radiology-kazi-mohmmad-moinuddin','ডা. কাজী মোহাম্মদ মঈনুদ্দিন','Dr. Kazi Mohmmad Moinuddin','[]','["Kazi Mohammad Moinuddin"]','["kazi mohmmad moinuddin","kazi mohammad moinuddin","moinuddin"]','ডা কাজী মোহাম্মদ মঈনুদ্দিন dr kazi mohmmad moinuddin radiology','Chattogram','Panchlaish','Radiology','ডা. কাজী মোহাম্মদ মঈনুদ্দিন Dr. Kazi Mohmmad Moinuddin Radiology Chittagong Medical College Chattogram'),
('doctor','cmc-radiology-kakoli-chowdhury','ডা. কাকলী চৌধুরী','Dr. Kakoli Chowdhury','[]','["Kakoli Chowdhury"]','["kakoli chowdhury","kakoli"]','ডা কাকলী চৌধুরী dr kakoli chowdhury radiology','Chattogram','Panchlaish','Radiology','ডা. কাকলী চৌধুরী Dr. Kakoli Chowdhury Radiology Chittagong Medical College Chattogram');
