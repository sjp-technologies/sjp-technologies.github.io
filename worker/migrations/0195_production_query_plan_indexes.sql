-- Production query-plan improvements shared by Cloudflare D1 and Turso.
-- All indexes are additive and preserve existing data and query semantics.
-- Search-index locality filters use the same normalized expression as the API.
CREATE INDEX IF NOT EXISTS idx_search_type_district_norm_display
  ON search_index(entity_type, LOWER(COALESCE(district,'')), display_bn, entity_id);

-- Verified doctor directory ordering in English.
CREATE INDEX IF NOT EXISTS idx_doctors_verified_name_en
  ON doctors(verification_status, name_en, id);

-- Facility district lookup uses LOWER(COALESCE(district,'')); keep facility type
-- after district so both district-only and district+type requests can use it.
CREATE INDEX IF NOT EXISTS idx_facilities_verified_district_norm_type
  ON facilities(verification_status, LOWER(COALESCE(district,'')), facility_type, id);
