-- DGHS Facility Registry: eighth Chattogram facilities batch.
-- Exact active registry record; no street address, phone, website or service list inferred.
-- All records remain pending_review pending manual verification.
-- Development branch / isolated Dev D1 only.

INSERT OR IGNORE INTO facilities (
  id, facility_type, name_bn, name_en, address_bn, address_en, area, city, district,
  phone_public_json, website, services_json, verification_status, source_refs_json,
  last_verified_at, created_by, updated_by
) VALUES
('dghs-facility-21054','diagnostic_center','চিটাগাং স্কয়ার ক্লিনিক্যাল ল্যাবরেটরী লিমিটেড','CHITTAGONG SQUARE CLINICAL LABORATORY LTD','পাঁচলাইশ, চট্টগ্রাম','Panchlaish, Chattogram','Panchlaish','Chattogram','Chattogram','[]',NULL,'[]','pending_review','[{"title":"DGHS Facility Registry — facility ID 21054 / code 10021466","publisher":"Directorate General of Health Services, Ministry of Health and Family Welfare","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/reports/organization-list?is_active=1&page=401&submit=Run","accessed_at":"2026-11-29"}]',NULL,'system-seed','system-seed');

INSERT OR IGNORE INTO search_index (
  entity_type, entity_id, display_bn, display_en, aliases_bn_json, aliases_en_json,
  aliases_banglish_json, normalized_tokens, district, area, specialty_or_category, searchable_text
) VALUES
('facility','dghs-facility-21054','চিটাগাং স্কয়ার ক্লিনিক্যাল ল্যাবরেটরী লিমিটেড','CHITTAGONG SQUARE CLINICAL LABORATORY LTD','["চিটাগাং স্কয়ার ক্লিনিক্যাল ল্যাবরেটরি","চট্টগ্রাম স্কয়ার ক্লিনিক্যাল ল্যাব"]','["Chittagong Square Clinical Laboratory","Chittagong Square Clinical Lab Panchlaish"]','["chittagong square clinical laboratory","chittagong square clinical lab","ctg square clinical lab"]','চিটাগাং স্কয়ার ক্লিনিক্যাল ল্যাবরেটরী chittagong square clinical laboratory panchlaish chattogram','Chattogram','Panchlaish','diagnostic_center','চিটাগাং স্কয়ার ক্লিনিক্যাল ল্যাবরেটরী CHITTAGONG SQUARE CLINICAL LABORATORY LTD Panchlaish Chattogram diagnostic center');
