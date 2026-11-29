-- DGHS Facility Registry: sixth Chattogram facilities batch.
-- Exact active registry records; no street address, phone, or service list inferred.
-- All records remain pending_review pending manual verification.
-- Dev branch / isolated Dev D1 only.

INSERT OR IGNORE INTO facilities (
  id, facility_type, name_bn, name_en, address_bn, address_en, area, city, district,
  phone_public_json, website, services_json, verification_status, source_refs_json,
  last_verified_at, created_by, updated_by
) VALUES
('dghs-facility-21026','diagnostic_center','ফ্যামিলি হেলথ কেয়ার','FAMILY HEALTH CARE','পাঁচলাইশ, চট্টগ্রাম','Panchlaish, Chattogram','Panchlaish','Chattogram','Chattogram','[]',NULL,'[]','pending_review','[{"title":"DGHS Facility Registry — facility ID 21026 / code 10021438","publisher":"Directorate General of Health Services, Ministry of Health and Family Welfare","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/reports/organization-list?is_active=1&page=400&submit=Run","accessed_at":"2026-11-29"}]',NULL,'system-seed','system-seed'),
('dghs-facility-21030','diagnostic_center','ম্যাক্স ডায়াগনস্টিক লিমিটেড','Max Diagnostic Ltd.','কোতোয়ালি, চট্টগ্রাম','Kotwali, Chattogram','Kotwali','Chattogram','Chattogram','[]',NULL,'[]','pending_review','[{"title":"DGHS Facility Registry — facility ID 21030 / code 10021442","publisher":"Directorate General of Health Services, Ministry of Health and Family Welfare","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/reports/organization-list?is_active=1&page=400&submit=Run","accessed_at":"2026-11-29"}]',NULL,'system-seed','system-seed');

INSERT OR IGNORE INTO search_index (
  entity_type, entity_id, display_bn, display_en, aliases_bn_json, aliases_en_json,
  aliases_banglish_json, normalized_tokens, district, area, specialty_or_category, searchable_text
) VALUES
('facility','dghs-facility-21026','ফ্যামিলি হেলথ কেয়ার','FAMILY HEALTH CARE','["ফ্যামিলি হেলথকেয়ার"]','["Family Health Care Chattogram","Family Health Care Panchlaish"]','["family health care","family healthcare panchlaish"]','ফ্যামিলি হেলথ কেয়ার family health care panchlaish chattogram','Chattogram','Panchlaish','diagnostic_center','ফ্যামিলি হেলথ কেয়ার FAMILY HEALTH CARE Panchlaish Chattogram diagnostic center'),
('facility','dghs-facility-21030','ম্যাক্স ডায়াগনস্টিক লিমিটেড','Max Diagnostic Ltd.','["ম্যাক্স ডায়াগনস্টিক","ম্যাক্স ডায়াগনস্টিক সেন্টার"]','["Max Diagnostic Limited","Max Diagnostic Kotwali"]','["max diagnostic","max diagnostic kotwali"]','ম্যাক্স ডায়াগনস্টিক max diagnostic kotwali chattogram','Chattogram','Kotwali','diagnostic_center','ম্যাক্স ডায়াগনস্টিক Max Diagnostic Ltd Kotwali Chattogram diagnostic center');
