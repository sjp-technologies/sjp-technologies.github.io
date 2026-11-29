-- CMC Department of Radiotherapy faculty batch 1.
-- Source: official Chittagong Medical College department roster.
-- Names, listed qualifications and department only; no BM&DC registration,
-- chamber, appointment phone or schedule is asserted.
-- All records remain pending_review pending independent manual verification.

INSERT OR IGNORE INTO doctors
(id,name_bn,name_en,degrees_bn,degrees_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
VALUES
('cmc-radiotherapy-sajjad-mohammad-yusuff','অধ্যাপক ডা. সাজ্জাদ মোহাম্মদ ইউসুফ','Prof. Dr. Sajjad Mohammad Yusuff','MCPS, FCPS','MCPS, FCPS','["Radiotherapy"]','["dghs-facility-10000756"]','pending_review','[{"title":"Department of Radiotherapy — Faculty Members","publisher":"Chittagong Medical College","source_url":"https://www.cmc.gov.bd/Departments/Details/39","accessed_at":"2026-11-29"}]','system-seed','system-seed'),
('cmc-radiotherapy-mohammad-ali-asgar-chowdhury','ডা. মোহাম্মদ আলী আসগর চৌধুরী','Dr. Mohammad Ali Asgar Chowdhury','FCPS','FCPS','["Radiotherapy"]','["dghs-facility-10000756"]','pending_review','[{"title":"Department of Radiotherapy — Faculty Members","publisher":"Chittagong Medical College","source_url":"https://www.cmc.gov.bd/Departments/Details/39","accessed_at":"2026-11-29"}]','system-seed','system-seed'),
('cmc-radiotherapy-mohammed-astefchar-hussain','ডা. মোহাম্মদ আসতেফচার হোসেন','Dr. Mohammed Astefchar Hussain','FCPS, M.Phil','FCPS, M.Phil','["Radiotherapy"]','["dghs-facility-10000756"]','pending_review','[{"title":"Department of Radiotherapy — Faculty Members","publisher":"Chittagong Medical College","source_url":"https://www.cmc.gov.bd/Departments/Details/39","accessed_at":"2026-11-29"}]','system-seed','system-seed'),
('cmc-radiotherapy-md-rakibul-hasan','ডা. মোঃ রাকিবুল হাসান','Dr. Md. Rakibul Hasan','এমডি','MD','["Radiotherapy"]','["dghs-facility-10000756"]','pending_review','[{"title":"Department of Radiotherapy — Faculty Members","publisher":"Chittagong Medical College","source_url":"https://www.cmc.gov.bd/Departments/Details/39","accessed_at":"2026-11-29"}]','system-seed','system-seed');

INSERT OR IGNORE INTO search_index
(entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,normalized_tokens,district,area,specialty_or_category,searchable_text)
VALUES
('doctor','cmc-radiotherapy-sajjad-mohammad-yusuff','অধ্যাপক ডা. সাজ্জাদ মোহাম্মদ ইউসুফ','Prof. Dr. Sajjad Mohammad Yusuff','["সাজ্জাদ মোহাম্মদ ইউসুফ"]','["Sajjad Mohammad Yusuff"]','["sajjad mohammad yusuff","sajjad yusuff"]','অধ্যাপক ডা সাজ্জাদ মোহাম্মদ ইউসুফ prof dr sajjad mohammad yusuff radiotherapy','Chattogram','Panchlaish','Radiotherapy','অধ্যাপক ডা. সাজ্জাদ মোহাম্মদ ইউসুফ Prof. Dr. Sajjad Mohammad Yusuff Radiotherapy Chittagong Medical College Chattogram'),
('doctor','cmc-radiotherapy-mohammad-ali-asgar-chowdhury','ডা. মোহাম্মদ আলী আসগর চৌধুরী','Dr. Mohammad Ali Asgar Chowdhury','["আলী আসগর চৌধুরী"]','["Mohammad Ali Asgar Chowdhury"]','["mohammad ali asgar chowdhury","ali asgar chowdhury"]','ডা মোহাম্মদ আলী আসগর চৌধুরী dr mohammad ali asgar chowdhury radiotherapy','Chattogram','Panchlaish','Radiotherapy','ডা. মোহাম্মদ আলী আসগর চৌধুরী Dr. Mohammad Ali Asgar Chowdhury Radiotherapy Chittagong Medical College Chattogram'),
('doctor','cmc-radiotherapy-mohammed-astefchar-hussain','ডা. মোহাম্মদ আসতেফচার হোসেন','Dr. Mohammed Astefchar Hussain','["আসতেফচার হোসেন"]','["Mohammed Astefchar Hussain"]','["mohammed astefchar hussain","astefchar hussain"]','ডা মোহাম্মদ আসতেফচার হোসেন dr mohammed astefchar hussain radiotherapy','Chattogram','Panchlaish','Radiotherapy','ডা. মোহাম্মদ আসতেফচার হোসেন Dr. Mohammed Astefchar Hussain Radiotherapy Chittagong Medical College Chattogram'),
('doctor','cmc-radiotherapy-md-rakibul-hasan','ডা. মোঃ রাকিবুল হাসান','Dr. Md. Rakibul Hasan','["রাকিবুল হাসান"]','["Md Rakibul Hasan"]','["md rakibul hasan","rakibul hasan"]','ডা মোঃ রাকিবুল হাসান dr md rakibul hasan radiotherapy','Chattogram','Panchlaish','Radiotherapy','ডা. মোঃ রাকিবুল হাসান Dr. Md. Rakibul Hasan Radiotherapy Chittagong Medical College Chattogram');
