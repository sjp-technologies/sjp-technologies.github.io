-- DGHS registry-listed Chattogram district facility batch 3.
-- Pending manual review; not publicly searchable until approved.

INSERT OR IGNORE INTO facilities (
  id, facility_type, name_bn, name_en, address_bn, address_en, area, city, district,
  phone_public_json, website, services_json, verification_status, source_refs_json,
  last_verified_at, created_by, updated_by
) VALUES
(
  'dghs-facility-38310',
  'hospital',
  'কেয়ার পার্ক হাসপাতাল এন্ড ডায়াগনস্টিক কমপ্লেক্স',
  'Care Park Hospital & Diagnostic Complex',
  'হাটহাজারী, চট্টগ্রাম',
  'Hathazari, Chattogram',
  'Hathazari',
  'Chattogram',
  'Chattogram',
  '[]',
  NULL,
  '[]',
  'pending_review',
  '[{"title":"DGHS Facility Registry — facility ID 38310 / code 10038722","publisher":"Directorate General of Health Services, Ministry of Health and Family Welfare","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/reports/organization-list?is_active=1&page=744&submit=Run","accessed_at":"2026-11-29"}]',
  NULL,
  'system-seed',
  'system-seed'
),
(
  'dghs-facility-19580',
  'clinic',
  'ব্র্যাক (বিএইচপি) চাঁদগাঁও',
  'BRAC (BHP) Chandgaon',
  'চাঁদগাঁও, চট্টগ্রাম',
  'Chandgaon, Chattogram',
  'Chandgaon',
  'Chattogram',
  'Chattogram',
  '[]',
  NULL,
  '[]',
  'pending_review',
  '[{"title":"DGHS Facility Registry — facility ID 19580 / code 10019992","publisher":"Directorate General of Health Services, Ministry of Health and Family Welfare","source_url":"https://hris.mohfw.gov.bd/public/facility-registry/reports/organization-list?is_active=1&page=372&submit=Run","accessed_at":"2026-11-29"}]',
  NULL,
  'system-seed',
  'system-seed'
);

INSERT OR IGNORE INTO search_index (
  entity_type, entity_id, display_bn, display_en, aliases_bn_json, aliases_en_json,
  aliases_banglish_json, normalized_tokens, district, area, specialty_or_category, searchable_text
) VALUES
(
  'facility',
  'dghs-facility-38310',
  'কেয়ার পার্ক হাসপাতাল এন্ড ডায়াগনস্টিক কমপ্লেক্স',
  'Care Park Hospital & Diagnostic Complex',
  '["কেয়ার পার্ক হাসপাতাল","কেয়ার পার্ক ডায়াগনস্টিক"]',
  '["Care Park Hospital","Care Park Diagnostic Complex"]',
  '["care park hospital","care park diagnostic"]',
  'কেয়ার পার্ক হাসপাতাল care park hospital diagnostic complex hathazari chattogram',
  'Chattogram',
  'Hathazari',
  'hospital',
  'কেয়ার পার্ক হাসপাতাল এন্ড ডায়াগনস্টিক কমপ্লেক্স Care Park Hospital Hathazari Chattogram'
),
(
  'facility',
  'dghs-facility-19580',
  'ব্র্যাক (বিএইচপি) চাঁদগাঁও',
  'BRAC (BHP) Chandgaon',
  '["ব্র্যাক স্বাস্থ্যসেবা চাঁদগাঁও","ব্র্যাক ক্লিনিক চাঁদগাঁও"]',
  '["BRAC Health Programme Chandgaon"]',
  '["brac chandgaon","brac health chandgaon"]',
  'ব্র্যাক চাঁদগাঁও brac bhp chandgaon chattogram',
  'Chattogram',
  'Chandgaon',
  'clinic',
  'ব্র্যাক (বিএইচপি) চাঁদগাঁও BRAC BHP Chandgaon Chattogram'
);
