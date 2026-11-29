-- CMC Department of Neuro Surgery faculty batch 1.
-- Source: official Chittagong Medical College department roster.
-- Names, listed qualification and department only; no BM&DC status, chamber,
-- appointment phone or consultation schedule is asserted.
-- All records remain pending_review pending independent verification.

INSERT OR IGNORE INTO doctors
(id,name_bn,name_en,degrees_bn,degrees_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
VALUES
('cmc-neurosurgery-md-saiful-alam','ডা. মোঃ সাইফুল আলম','Dr. Md. Saiful Alam','এমএস','MS','["Neurosurgery"]','["dghs-facility-10000756"]','pending_review','[{"title":"Department of Neuro Surgery — Faculty Members","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Details/33","accessed_at":"2026-11-29"}]','system-seed','system-seed'),
('cmc-neurosurgery-mohammad-sanaullah','ডা. মোহাম্মদ সানাউল্লাহ','Dr. Mohammad Sanaullah','এমএস','MS','["Neurosurgery"]','["dghs-facility-10000756"]','pending_review','[{"title":"Department of Neuro Surgery — Faculty Members","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Details/33","accessed_at":"2026-11-29"}]','system-seed','system-seed'),
('cmc-neurosurgery-md-omar-faruke','ডা. মোঃ ওমর ফারুক','Dr. Md. Omar Faruke','এমএস','MS','["Neurosurgery"]','["dghs-facility-10000756"]','pending_review','[{"title":"Department of Neuro Surgery — Faculty Members","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Details/33","accessed_at":"2026-11-29"}]','system-seed','system-seed'),
('cmc-neurosurgery-mahfujul-quader','ডা. মাহফুজুল কাদের','Dr. Mahfujul Quader','এমএস','MS','["Neurosurgery"]','["dghs-facility-10000756"]','pending_review','[{"title":"Department of Neuro Surgery — Faculty Members","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Details/33","accessed_at":"2026-11-29"}]','system-seed','system-seed'),
('cmc-neurosurgery-md-ismail-hossain','ডা. মোঃ ইসমাইল হোসেন','Dr. Md. Ismail Hossain','এমএস','MS','["Neurosurgery"]','["dghs-facility-10000756"]','pending_review','[{"title":"Department of Neuro Surgery — Faculty Members","publisher":"Chittagong Medical College","source_url":"https://cmc.gov.bd/Departments/Details/33","accessed_at":"2026-11-29"}]','system-seed','system-seed');

INSERT OR IGNORE INTO search_index
(entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,normalized_tokens,district,area,specialty_or_category,searchable_text)
VALUES
('doctor','cmc-neurosurgery-md-saiful-alam','ডা. মোঃ সাইফুল আলম','Dr. Md. Saiful Alam','["সাইফুল আলম"]','["Md Saiful Alam"]','["md saiful alam","saiful alam"]','ডা মোঃ সাইফুল আলম dr md saiful alam neurosurgery','Chattogram','Panchlaish','Neurosurgery','ডা. মোঃ সাইফুল আলম Dr. Md. Saiful Alam Neurosurgery Chittagong Medical College Chattogram'),
('doctor','cmc-neurosurgery-mohammad-sanaullah','ডা. মোহাম্মদ সানাউল্লাহ','Dr. Mohammad Sanaullah','["মোহাম্মদ সানাউল্লাহ"]','["Mohammad Sanaullah"]','["mohammad sanaullah","sanaullah"]','ডা মোহাম্মদ সানাউল্লাহ dr mohammad sanaullah neurosurgery','Chattogram','Panchlaish','Neurosurgery','ডা. মোহাম্মদ সানাউল্লাহ Dr. Mohammad Sanaullah Neurosurgery Chittagong Medical College Chattogram'),
('doctor','cmc-neurosurgery-md-omar-faruke','ডা. মোঃ ওমর ফারুক','Dr. Md. Omar Faruke','["ওমর ফারুক"]','["Md Omar Faruke"]','["md omar faruke","omar faruke"]','ডা মোঃ ওমর ফারুক dr md omar faruke neurosurgery','Chattogram','Panchlaish','Neurosurgery','ডা. মোঃ ওমর ফারুক Dr. Md. Omar Faruke Neurosurgery Chittagong Medical College Chattogram'),
('doctor','cmc-neurosurgery-mahfujul-quader','ডা. মাহফুজুল কাদের','Dr. Mahfujul Quader','["মাহফুজুল কাদের"]','["Mahfujul Quader"]','["mahfujul quader"]','ডা মাহফুজুল কাদের dr mahfujul quader neurosurgery','Chattogram','Panchlaish','Neurosurgery','ডা. মাহফুজুল কাদের Dr. Mahfujul Quader Neurosurgery Chittagong Medical College Chattogram'),
('doctor','cmc-neurosurgery-md-ismail-hossain','ডা. মোঃ ইসমাইল হোসেন','Dr. Md. Ismail Hossain','["ইসমাইল হোসেন"]','["Md Ismail Hossain"]','["md ismail hossain","ismail hossain"]','ডা মোঃ ইসমাইল হোসেন dr md ismail hossain neurosurgery','Chattogram','Panchlaish','Neurosurgery','ডা. মোঃ ইসমাইল হোসেন Dr. Md. Ismail Hossain Neurosurgery Chittagong Medical College Chattogram');
