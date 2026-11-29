-- CMC Department of Respiratory Medicine faculty batch 1 (3 roster entries).
-- Official CMC department roster is the source for names and listed qualifications.
-- No BM&DC registration, chamber, appointment phone or consultation schedule is asserted.
-- All records remain pending_review pending independent manual verification.

INSERT OR IGNORE INTO doctors
(id,name_bn,name_en,degrees_bn,degrees_en,specialties_json,workplace_ids_json,verification_status,source_refs_json,created_by,updated_by)
VALUES
('cmc-respiratory-shimul-kumar-bhowmik','অধ্যাপক ডা. শিমুল কুমার ভৌমিক','Prof. Dr. Shimul Kumar Bhowmik','MD','MD','["Respiratory Medicine"]','["dghs-facility-10000756"]','pending_review','[{"title":"Department of Respiratory Medicine — Faculty Members","publisher":"Chittagong Medical College","source_url":"https://www.cmc.gov.bd/Departments/Details/13","accessed_at":"2026-11-29"}]','system-seed','system-seed'),
('cmc-respiratory-md-hosne-sadat-patwary','ডা. মোঃ হোসনে সাদাত পাটোয়ারী','Dr. Md. Hosne Sadat Patwary','MD','MD','["Respiratory Medicine"]','["dghs-facility-10000756"]','pending_review','[{"title":"Department of Respiratory Medicine — Faculty Members","publisher":"Chittagong Medical College","source_url":"https://www.cmc.gov.bd/Departments/Details/13","accessed_at":"2026-11-29"}]','system-seed','system-seed'),
('cmc-respiratory-abul-kalam-md-mohiuddin','ডা. আবুল কালাম মোঃ মহিউদ্দিন','Dr. Abul Kalam Md. Mohiuddin','MD','MD','["Respiratory Medicine"]','["dghs-facility-10000756"]','pending_review','[{"title":"Department of Respiratory Medicine — Faculty Members","publisher":"Chittagong Medical College","source_url":"https://www.cmc.gov.bd/Departments/Details/13","accessed_at":"2026-11-29"}]','system-seed','system-seed');

INSERT OR IGNORE INTO search_index
(entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,normalized_tokens,district,area,specialty_or_category,searchable_text)
VALUES
('doctor','cmc-respiratory-shimul-kumar-bhowmik','অধ্যাপক ডা. শিমুল কুমার ভৌমিক','Prof. Dr. Shimul Kumar Bhowmik','["শিমুল কুমার ভৌমিক"]','["Shimul Kumar Bhowmik"]','["shimul kumar bhowmik","shimul bhowmik"]','অধ্যাপক ডা শিমুল কুমার ভৌমিক prof dr shimul kumar bhowmik respiratory medicine','Chattogram','Panchlaish','Respiratory Medicine','অধ্যাপক ডা. শিমুল কুমার ভৌমিক Prof. Dr. Shimul Kumar Bhowmik Respiratory Medicine Chittagong Medical College Chattogram'),
('doctor','cmc-respiratory-md-hosne-sadat-patwary','ডা. মোঃ হোসনে সাদাত পাটোয়ারী','Dr. Md. Hosne Sadat Patwary','["হোসনে সাদাত পাটোয়ারী"]','["Hosne Sadat Patwary"]','["md hosne sadat patwary","hosne sadat patwary"]','ডা মোঃ হোসনে সাদাত পাটোয়ারী dr md hosne sadat patwary respiratory medicine','Chattogram','Panchlaish','Respiratory Medicine','ডা. মোঃ হোসনে সাদাত পাটোয়ারী Dr. Md. Hosne Sadat Patwary Respiratory Medicine Chittagong Medical College Chattogram'),
('doctor','cmc-respiratory-abul-kalam-md-mohiuddin','ডা. আবুল কালাম মোঃ মহিউদ্দিন','Dr. Abul Kalam Md. Mohiuddin','["আবুল কালাম মহিউদ্দিন"]','["Abul Kalam Mohiuddin"]','["abul kalam md mohiuddin","abul kalam mohiuddin"]','ডা আবুল কালাম মোঃ মহিউদ্দিন dr abul kalam md mohiuddin respiratory medicine','Chattogram','Panchlaish','Respiratory Medicine','ডা. আবুল কালাম মোঃ মহিউদ্দিন Dr. Abul Kalam Md. Mohiuddin Respiratory Medicine Chittagong Medical College Chattogram');
