-- Canonical DGHS facility records and doctor workplace links for the remaining seven profiles.
-- DGHS codes verified against the public Facility Registry; preserve doctor review status.
-- Existing Chattogram Medical College Hospital ID is retained.

INSERT OR IGNORE INTO facilities (
 id,facility_type,name_bn,name_en,address_bn,address_en,area,city,district,
 phone_public_json,website,services_json,verification_status,source_refs_json,
 last_verified_at,created_by,updated_by
) VALUES
('dghs-facility-10000753','hospital','চট্টগ্রাম ২৫০ শয্যা বিশিষ্ট জেনারেল হাসপাতাল','Chattogram 250 Bed General Hospital',NULL,'Anderkilla, Chattogram',NULL,'Chattogram','Chattogram','[]',NULL,'[]','pending_review','[{"title":"DGHS Facility Registry — 10000753","publisher":"DGHS, Ministry of Health and Family Welfare","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/facilities/748/profile"}]',NULL,'system-seed','system-seed'),
('dghs-facility-10000056','hospital','স্যার সলিমুল্লাহ মেডিকেল কলেজ মিটফোর্ড হাসপাতাল','Sir Salimullah Medical College Mitford Hospital',NULL,'Mitford, Babubazar, Dhaka',NULL,'Dhaka','Dhaka','[]',NULL,'[]','pending_review','[{"title":"DGHS Facility Registry — 10000056","publisher":"DGHS, Ministry of Health and Family Welfare","source_url":"https://hris.mohfw.gov.bd/public/facility-registry/facilities/52/profile"}]',NULL,'system-seed','system-seed'),
('dghs-facility-10000838','hospital','সীতাকুণ্ড উপজেলা স্বাস্থ্য কমপ্লেক্স','Sitakunda Upazila Health Complex',NULL,'Sitakunda, Chattogram',NULL,'Sitakunda','Chattogram','[]',NULL,'[]','pending_review','[{"title":"DGHS Facility Registry — 10000838","publisher":"DGHS, Ministry of Health and Family Welfare","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/facilities/833/profile"}]',NULL,'system-seed','system-seed'),
('dghs-facility-10035418','hospital','কক্সবাজার মেডিকেল কলেজ হাসপাতাল','Cox''s Bazar Medical College Hospital',NULL,'Cox''s Bazar Sadar, Cox''s Bazar',NULL,'Cox''s Bazar','Cox''s Bazar','[]',NULL,'[]','pending_review','[{"title":"DGHS Facility Registry — 10035418","publisher":"DGHS, Ministry of Health and Family Welfare","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/facilities/35006/profile"}]',NULL,'system-seed','system-seed');

INSERT OR IGNORE INTO search_index (
 entity_type,entity_id,display_bn,display_en,aliases_bn_json,aliases_en_json,
 aliases_banglish_json,normalized_tokens,district,area,specialty_or_category,searchable_text
) VALUES
('facility','dghs-facility-10000753','চট্টগ্রাম ২৫০ শয্যা বিশিষ্ট জেনারেল হাসপাতাল','Chattogram 250 Bed General Hospital','["চট্টগ্রাম জেনারেল হাসপাতাল","জেনারেল হাসপাতাল"]','["Chittagong General Hospital","Chattogram General Hospital"]','["chittagong general hospital"]','চট্টগ্রাম জেনারেল হাসপাতাল চট্টগ্রাম ২৫০ শয্যা general hospital','Chattogram','Chattogram','hospital','চট্টগ্রাম জেনারেল হাসপাতাল Chattogram 250 Bed General Hospital Anderkilla'),
('facility','dghs-facility-10000056','স্যার সলিমুল্লাহ মেডিকেল কলেজ মিটফোর্ড হাসপাতাল','Sir Salimullah Medical College Mitford Hospital','["স্যার সলিমুল্লাহ মেডিকেল কলেজ মিটফোর্ড হাসপাতাল"]','["Sir Salimullah Medical College","Mitford Hospital"]','["sir salimullah mitford hospital"]','স্যার সলিমুল্লাহ মেডিকেল কলেজ মিটফোর্ড হাসপাতাল sir salimullah mitford','Dhaka','Dhaka','hospital','স্যার সলিমুল্লাহ মেডিকেল কলেজ মিটফোর্ড হাসপাতাল Sir Salimullah Medical College Mitford Hospital Dhaka'),
('facility','dghs-facility-10000838','সীতাকুণ্ড উপজেলা স্বাস্থ্য কমপ্লেক্স','Sitakunda Upazila Health Complex','["সীতাকুণ্ড উপজেলা স্বাস্থ্য কমপ্লেক্স"]','["Sitakunda UHC"]','["sitakunda upazila health complex"]','সীতাকুণ্ড উপজেলা স্বাস্থ্য কমপ্লেক্স sitakunda upazila health complex','Chattogram','Sitakunda','hospital','সীতাকুণ্ড উপজেলা স্বাস্থ্য কমপ্লেক্স Sitakunda Upazila Health Complex Chattogram'),
('facility','dghs-facility-10035418','কক্সবাজার মেডিকেল কলেজ হাসপাতাল','Cox''s Bazar Medical College Hospital','["কক্সবাজার মেডিকেল কলেজ হাসপাতাল"]','["Coxs Bazar Medical College Hospital","Cox''s Bazar Medical College"]','["coxsbazar medical college hospital"]','কক্সবাজার মেডিকেল কলেজ হাসপাতাল coxs bazar medical college hospital','Cox''s Bazar','Cox''s Bazar','hospital','কক্সবাজার মেডিকেল কলেজ হাসপাতাল Cox''s Bazar Medical College Hospital Cox''s Bazar');

UPDATE doctors SET workplace_ids_json='["dghs-facility-10000753"]'
WHERE id='chattogram-popular-romal-chowdhury'
 AND (workplace_ids_json IS NULL OR TRIM(workplace_ids_json)='' OR TRIM(workplace_ids_json)='[]');

UPDATE doctors SET workplace_ids_json='["dghs-facility-10000056"]'
WHERE id='chattogram-popular-rokun-uddin'
 AND (workplace_ids_json IS NULL OR TRIM(workplace_ids_json)='' OR TRIM(workplace_ids_json)='[]');

UPDATE doctors SET workplace_ids_json='["dghs-facility-10000756"]'
WHERE id IN ('chattogram-popular-sanaullah-shamim','chattogram-popular-shiba-prasad-nandy','chattogram-popular-syed-selim-sarwar')
 AND (workplace_ids_json IS NULL OR TRIM(workplace_ids_json)='' OR TRIM(workplace_ids_json)='[]');

UPDATE doctors SET workplace_ids_json='["dghs-facility-10000838"]'
WHERE id='chattogram-popular-waliur-rahman'
 AND (workplace_ids_json IS NULL OR TRIM(workplace_ids_json)='' OR TRIM(workplace_ids_json)='[]');

UPDATE doctors SET institution='Cox''s Bazar Medical College Hospital',
 workplace_ids_json='["dghs-facility-10035418"]'
WHERE id='chattogram-popular-anupam-barua'
 AND (workplace_ids_json IS NULL OR TRIM(workplace_ids_json)='' OR TRIM(workplace_ids_json)='[]');
