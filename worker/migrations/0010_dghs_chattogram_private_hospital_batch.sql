-- DGHS Facility Registry: additional Chattogram private hospital batch.
-- Source records are copied from the official active facility registry.
-- All records remain pending_review; public search must not expose them until approved.
-- Apply only to medisondhan-dev.

INSERT OR IGNORE INTO facilities (
  id, facility_type, name_bn, name_en, address_bn, address_en, area, city, district,
  phone_public_json, website, services_json, verification_status, source_refs_json,
  last_verified_at, created_by, updated_by
) VALUES
(
  'dghs-facility-21001',
  'hospital',
  'সাউথ পয়েন্ট হাসপাতাল (সিটিজি) লিমিটেড',
  'South Point Hospital (CTG) Ltd',
  'হালিশহর, চট্টগ্রাম',
  'Halishahar, Chattogram',
  'Halishahar',
  'Chattogram',
  'Chattogram',
  '[]',
  NULL,
  '[]',
  'pending_review',
  '[{"title":"DGHS Facility Registry — facility ID 21001 / code 10021413","publisher":"Directorate General of Health Services, Ministry of Health and Family Welfare","source_url":"https://hrm.dghs.gov.bd/index.php/public/facility-registry/reports/organization-list?is_active=1&page=400&submit=Run","accessed_at":"2026-11-29"}]',
  NULL,
  'system-seed',
  'system-seed'
),
(
  'dghs-facility-21002',
  'hospital',
  'হালিশহর জেনারেল হাসপাতাল লিমিটেড',
  'Halishahar General Hospital Ltd',
  'হালিশহর, চট্টগ্রাম',
  'Halishahar, Chattogram',
  'Halishahar',
  'Chattogram',
  'Chattogram',
  '[]',
  NULL,
  '[]',
  'pending_review',
  '[{"title":"DGHS Facility Registry — facility ID 21002 / code 10021414","publisher":"Directorate General of Health Services, Ministry of Health and Family Welfare","source_url":"https://hrm.dghs.gov.bd/index.php/public/facility-registry/reports/organization-list?is_active=1&page=400&submit=Run","accessed_at":"2026-11-29"}]',
  NULL,
  'system-seed',
  'system-seed'
),
(
  'dghs-facility-34197',
  'hospital',
  'নাগরিক হাসপাতাল চট্টগ্রাম',
  'Nagorik Hospital Chattogram',
  'বায়েজিদ বোস্তামী, চট্টগ্রাম',
  'Bayezid Bostami, Chattogram',
  'Bayezid Bostami',
  'Chattogram',
  'Chattogram',
  '[]',
  NULL,
  '[]',
  'pending_review',
  '[{"title":"DGHS Facility Registry — facility ID 34197 / code 10034609","publisher":"Directorate General of Health Services, Ministry of Health and Family Welfare","source_url":"https://hrm.dghs.gov.bd/public/facility-registry/reports/organization-list?is_active=1&page=662&submit=Run","accessed_at":"2026-11-29"}]',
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
  'dghs-facility-21001',
  'সাউথ পয়েন্ট হাসপাতাল (সিটিজি) লিমিটেড',
  'South Point Hospital (CTG) Ltd',
  '["সাউথ পয়েন্ট হাসপাতাল","সাউথপয়েন্ট হাসপাতাল"]',
  '["South Point Hospital Chittagong","Southpoint Hospital"]',
  '["south point hospital","southpoint hospital ctg"]',
  'সাউথ পয়েন্ট হাসপাতাল south point hospital halishahar chattogram',
  'Chattogram',
  'Halishahar',
  'hospital',
  'সাউথ পয়েন্ট হাসপাতাল (সিটিজি) লিমিটেড South Point Hospital CTG Ltd Halishahar Chattogram'
),
(
  'facility',
  'dghs-facility-21002',
  'হালিশহর জেনারেল হাসপাতাল লিমিটেড',
  'Halishahar General Hospital Ltd',
  '["হালিশহর জেনারেল হাসপাতাল"]',
  '["Halishahar General Hospital"]',
  '["halishahar general hospital"]',
  'হালিশহর জেনারেল হাসপাতাল halishahar general hospital chattogram',
  'Chattogram',
  'Halishahar',
  'hospital',
  'হালিশহর জেনারেল হাসপাতাল লিমিটেড Halishahar General Hospital Ltd Chattogram'
),
(
  'facility',
  'dghs-facility-34197',
  'নাগরিক হাসপাতাল চট্টগ্রাম',
  'Nagorik Hospital Chattogram',
  '["নাগরিক হাসপাতাল","নাগরিক হসপিটাল"]',
  '["Nagorik Hospital","Nagorik Hospital CTG"]',
  '["nagorik hospital","nagorik hospital chattogram"]',
  'নাগরিক হাসপাতাল nagorik hospital chattogram bayezid bostami',
  'Chattogram',
  'Bayezid Bostami',
  'hospital',
  'নাগরিক হাসপাতাল চট্টগ্রাম Nagorik Hospital Chattogram Bayezid Bostami'
);
