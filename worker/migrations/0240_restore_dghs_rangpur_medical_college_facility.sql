-- Restore the canonical DGHS facility record referenced by existing doctor profiles.
-- DGHS facility code: 10001618. Public name/location are used by doctor workplace resolvers.
-- Keep pending_review until facility registry details are independently reviewed.
-- This migration restores the canonical workplace target for existing doctor records.
-- Re-run production migration pipeline after updating its test schema fixture.

INSERT OR IGNORE INTO facilities (
  id, facility_type, name_bn, name_en, address_bn, address_en, area, city, district,
  phone_public_json, website, services_json, verification_status, source_refs_json,
  last_verified_at, created_by, updated_by
) VALUES (
  'dghs-facility-10001618',
  'hospital',
  'রংপুর মেডিকেল কলেজ হাসপাতাল',
  'Rangpur Medical College Hospital',
  NULL,
  NULL,
  NULL,
  'Rangpur',
  'Rangpur',
  '[]',
  NULL,
  '[]',
  'pending_review',
  '[{"title":"DGHS Facility Registry — facility code 10001618","publisher":"Directorate General of Health Services, Ministry of Health and Family Welfare","source_url":"https://hris.mohfw.gov.bd/public/facility-registry/"}]',
  NULL,
  'system-seed',
  'system-seed'
);

INSERT OR IGNORE INTO search_index (
  entity_type, entity_id, display_bn, display_en, aliases_bn_json, aliases_en_json,
  aliases_banglish_json, normalized_tokens, district, area, specialty_or_category, searchable_text
) VALUES (
  'facility',
  'dghs-facility-10001618',
  'রংপুর মেডিকেল কলেজ হাসপাতাল',
  'Rangpur Medical College Hospital',
  '["রংপুর মেডিকেল","রংপুর মেডিকেল কলেজ হাসপাতাল"]',
  '["Rangpur Medical College","RMCH"]',
  '["rangpur medical college hospital","rmch"]',
  'রংপুর মেডিকেল কলেজ হাসপাতাল rangpur medical college hospital rmch rangpur',
  'Rangpur',
  'Rangpur',
  'hospital',
  'রংপুর মেডিকেল কলেজ হাসপাতাল Rangpur Medical College Hospital Rangpur'
);
