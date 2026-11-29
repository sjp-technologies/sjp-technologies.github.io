-- DGHS Facility Registry starter batch: Chattogram district public hospitals.
-- Source: Ministry of Health & Family Welfare, DGHS Facility Registry.
-- All records are pending_review; none is publicly searchable until reviewed.
-- Apply only to the isolated medisondhan-dev D1 database.

INSERT OR IGNORE INTO facilities (
  id, facility_type, name_bn, name_en, address_bn, address_en, area, city, district,
  phone_public_json, website, services_json, verification_status, source_refs_json,
  last_verified_at, created_by, updated_by
) VALUES
(
  'dghs-facility-10000753',
  'hospital',
  'চট্টগ্রাম ২৫০ শয্যা বিশিষ্ট জেনারেল হাসপাতাল',
  'Chattogram 250 Bed General Hospital',
  'কোতোয়ালী, চট্টগ্রাম',
  'Kotwali, Chattogram',
  'Kotwali',
  'Chattogram',
  'Chattogram',
  '[]',
  NULL,
  '[]',
  'pending_review',
  '[{"title":"DGHS Facility Registry — facility ID 748 / code 10000753","publisher":"Directorate General of Health Services, Ministry of Health and Family Welfare","source_url":"https://hris.mohfw.gov.bd/public/facility-registry/","accessed_at":"2026-11-29"}]',
  NULL,
  'system-seed',
  'system-seed'
),
(
  'dghs-facility-10000754',
  'hospital',
  'চট্টগ্রাম সংক্রামক ব্যাধি হাসপাতাল',
  'Chattogram Infectious Disease Hospital',
  'সীতাকুণ্ড, চট্টগ্রাম',
  'Sitakunda, Chattogram',
  'Sitakunda',
  'Chattogram',
  'Chattogram',
  '[]',
  NULL,
  '[]',
  'pending_review',
  '[{"title":"DGHS Facility Registry — facility ID 749 / code 10000754","publisher":"Directorate General of Health Services, Ministry of Health and Family Welfare","source_url":"https://hris.mohfw.gov.bd/public/facility-registry/","accessed_at":"2026-11-29"}]',
  NULL,
  'system-seed',
  'system-seed'
),
(
  'dghs-facility-10000756',
  'hospital',
  'চট্টগ্রাম মেডিকেল কলেজ হাসপাতাল',
  'Chattogram Medical College Hospital',
  'পাঁচলাইশ, চট্টগ্রাম',
  'Panchlaish, Chattogram',
  'Panchlaish',
  'Chattogram',
  'Chattogram',
  '[]',
  NULL,
  '[]',
  'pending_review',
  '[{"title":"DGHS Facility Registry — facility ID 751 / code 10000756","publisher":"Directorate General of Health Services, Ministry of Health and Family Welfare","source_url":"https://hris.mohfw.gov.bd/public/facility-registry/","accessed_at":"2026-11-29"}]',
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
  'dghs-facility-10000753',
  'চট্টগ্রাম ২৫০ শয্যা বিশিষ্ট জেনারেল হাসপাতাল',
  'Chattogram 250 Bed General Hospital',
  '["জেনারেল হাসপাতাল","চট্টগ্রাম জেনারেল হাসপাতাল"]',
  '["Chattogram General Hospital","250 Bed General Hospital"]',
  '["chattogram general hospital","ctg general hospital"]',
  'চট্টগ্রাম ২৫০ শয্যা জেনারেল হাসপাতাল chattogram general hospital kotwali',
  'Chattogram',
  'Kotwali',
  'hospital',
  'চট্টগ্রাম ২৫০ শয্যা বিশিষ্ট জেনারেল হাসপাতাল Chattogram 250 Bed General Hospital Kotwali'
),
(
  'facility',
  'dghs-facility-10000754',
  'চট্টগ্রাম সংক্রামক ব্যাধি হাসপাতাল',
  'Chattogram Infectious Disease Hospital',
  '["সংক্রামক ব্যাধি হাসপাতাল"]',
  '["Infectious Disease Hospital"]',
  '["chattogram infectious disease hospital","ctg infectious hospital"]',
  'চট্টগ্রাম সংক্রামক ব্যাধি হাসপাতাল chattogram infectious disease hospital sitakunda',
  'Chattogram',
  'Sitakunda',
  'hospital',
  'চট্টগ্রাম সংক্রামক ব্যাধি হাসপাতাল Chattogram Infectious Disease Hospital Sitakunda'
),
(
  'facility',
  'dghs-facility-10000756',
  'চট্টগ্রাম মেডিকেল কলেজ হাসপাতাল',
  'Chattogram Medical College Hospital',
  '["চমেক হাসপাতাল","চট্টগ্রাম মেডিকেল কলেজ হাসপাতাল"]',
  '["CMCH","Chittagong Medical College Hospital"]',
  '["cmch","chattogram medical college hospital","chom ek hospital"]',
  'চট্টগ্রাম মেডিকেল কলেজ হাসপাতাল cmch chattogram medical college hospital panchlaish',
  'Chattogram',
  'Panchlaish',
  'hospital',
  'চট্টগ্রাম মেডিকেল কলেজ হাসপাতাল Chattogram Medical College Hospital Panchlaish CMCH'
);
