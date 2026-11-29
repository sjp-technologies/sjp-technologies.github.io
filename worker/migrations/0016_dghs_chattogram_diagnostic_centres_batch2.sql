-- DGHS Facility Registry: second Chattogram diagnostic-centre batch.
-- Exact active registry records; all remain pending_review until manual verification.
-- Development database only; no public exposure before approval.

INSERT OR IGNORE INTO facilities (
  id, facility_type, name_bn, name_en, address_bn, address_en, area, city, district,
  phone_public_json, website, services_json, verification_status, source_refs_json,
  last_verified_at, created_by, updated_by
) VALUES
('dghs-facility-30621','diagnostic_center','চট্টগ্রাম মেট্রোপলিটন ডায়াগনস্টিক সেন্টার লিঃ','CHATTRAGRAM METROPOLITAN DIAGNOSTIC CENTRE LTD.','পাঁচলাইশ, চট্টগ্রাম','Panchlaish, Chattogram','Panchlaish','Chattogram','Chattogram','[]',NULL,'[]','pending_review','[{"title":"DGHS Facility Registry — facility ID 30621 / code 10031033","publisher":"Directorate General of Health Services, Ministry of Health and Family Welfare","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/reports/organization-list?is_active=1&page=590&submit=Run","accessed_at":"2026-11-29"}]',NULL,'system-seed','system-seed'),
('dghs-facility-35601','diagnostic_center','হেলথ পয়েন্ট ডায়গনস্টিক এন্ড কনসালটেশন সেন্টার','HEALTH POINT DIAGNOSTIC & CONSULTATION CENTER','বোয়ালখালী, চট্টগ্রাম','Boalkhali, Chattogram','Boalkhali','Chattogram','Chattogram','[]',NULL,'[]','pending_review','[{"title":"DGHS Facility Registry — facility ID 35601 / code 10036013","publisher":"Directorate General of Health Services, Ministry of Health and Family Welfare","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/reports/organization-list?is_active=1&page=690&submit=Run","accessed_at":"2026-11-29"}]',NULL,'system-seed','system-seed');

INSERT OR IGNORE INTO search_index (
  entity_type, entity_id, display_bn, display_en, aliases_bn_json, aliases_en_json,
  aliases_banglish_json, normalized_tokens, district, area, specialty_or_category, searchable_text
) VALUES
('facility','dghs-facility-30621','চট্টগ্রাম মেট্রোপলিটন ডায়াগনস্টিক সেন্টার লিঃ','CHATTRAGRAM METROPOLITAN DIAGNOSTIC CENTRE LTD.','["চট্টগ্রাম মেট্রোপলিটন ডায়াগনস্টিক","মেট্রোপলিটন ডায়াগনস্টিক সেন্টার"]','["Chattogram Metropolitan Diagnostic Centre"]','["chattogram metropolitan diagnostic centre","ctg metropolitan diagnostic"]','চট্টগ্রাম মেট্রোপলিটন ডায়াগনস্টিক chattogram metropolitan diagnostic centre panchlaish','Chattogram','Panchlaish','diagnostic_center','চট্টগ্রাম মেট্রোপলিটন ডায়াগনস্টিক সেন্টার Chattogram Metropolitan Diagnostic Centre Panchlaish'),
('facility','dghs-facility-35601','হেলথ পয়েন্ট ডায়গনস্টিক এন্ড কনসালটেশন সেন্টার','HEALTH POINT DIAGNOSTIC & CONSULTATION CENTER','["হেলথ পয়েন্ট ডায়াগনস্টিক","হেলথ পয়েন্ট"]','["Health Point Diagnostic Center"]','["health point diagnostic consultation center"]','হেলথ পয়েন্ট ডায়গনস্টিক health point diagnostic consultation center boalkhali chattogram','Chattogram','Boalkhali','diagnostic_center','হেলথ পয়েন্ট ডায়গনস্টিক এন্ড কনসালটেশন সেন্টার Health Point Diagnostic Consultation Center Boalkhali Chattogram');
