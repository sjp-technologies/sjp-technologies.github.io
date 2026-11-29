-- DGHS Facility Registry second Chattogram district batch.
-- Official registry records only; entries remain pending_review and hidden from public search.
-- Apply only to the isolated medisondhan-dev D1 database.

INSERT OR IGNORE INTO facilities (
  id, facility_type, name_bn, name_en, address_bn, address_en, area, city, district,
  phone_public_json, website, services_json, verification_status, source_refs_json,
  last_verified_at, created_by, updated_by
) VALUES
(
  'dghs-facility-116290',
  'clinic',
  'চট্টগ্রাম বন্দর স্বাস্থ্য কর্মকর্তার কার্যালয়',
  'Chattogram Port Health Office',
  'বারিক বিল্ডিং, আগ্রাবাদ, চট্টগ্রাম',
  'Barik Building, Agrabad, Chattogram',
  'Chittogram Port',
  'Chattogram',
  'Chattogram',
  '[]',
  NULL,
  '[]',
  'pending_review',
  '[{"title":"DGHS Facility Registry — facility ID 753 / code 116290","publisher":"Directorate General of Health Services, Ministry of Health and Family Welfare","source_url":"https://hris.mohfw.gov.bd/public/facility-registry/reports/organization-list","accessed_at":"2026-11-29"}]',
  NULL,
  'system-seed',
  'system-seed'
),
(
  'dghs-facility-10000759',
  'clinic',
  'চট্টগ্রাম স্কুল হেলথ ক্লিনিক',
  'Chattogram School Health Clinic',
  'চট্টগ্রাম বন্দর এলাকা, চট্টগ্রাম',
  'Chittogram Port area, Chattogram',
  'Chittogram Port',
  'Chattogram',
  'Chattogram',
  '[]',
  NULL,
  '[]',
  'pending_review',
  '[{"title":"DGHS Facility Registry — facility ID 754 / code 10000759","publisher":"Directorate General of Health Services, Ministry of Health and Family Welfare","source_url":"https://hris.mohfw.gov.bd/public/facility-registry/reports/organization-list","accessed_at":"2026-11-29"}]',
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
  'dghs-facility-116290',
  'চট্টগ্রাম বন্দর স্বাস্থ্য কর্মকর্তার কার্যালয়',
  'Chattogram Port Health Office',
  '["বন্দর স্বাস্থ্য অফিস","পোর্ট হেলথ অফিস"]',
  '["Chittagong Port Health Office","Port Health Office"]',
  '["port health office","chattogram port health"]',
  'চট্টগ্রাম বন্দর স্বাস্থ্য অফিস chattogram port health office agrabad',
  'Chattogram',
  'Chittogram Port',
  'clinic',
  'চট্টগ্রাম বন্দর স্বাস্থ্য কর্মকর্তার কার্যালয় Chattogram Port Health Office Agrabad'
),
(
  'facility',
  'dghs-facility-10000759',
  'চট্টগ্রাম স্কুল হেলথ ক্লিনিক',
  'Chattogram School Health Clinic',
  '["স্কুল স্বাস্থ্য ক্লিনিক"]',
  '["School Health Clinic"]',
  '["school health clinic chattogram"]',
  'চট্টগ্রাম স্কুল হেলথ ক্লিনিক chattogram school health clinic',
  'Chattogram',
  'Chittogram Port',
  'clinic',
  'চট্টগ্রাম স্কুল হেলথ ক্লিনিক Chattogram School Health Clinic'
);
