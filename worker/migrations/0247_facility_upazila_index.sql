-- Keep canonical facility lookups efficient when filtering by upazila and district.
CREATE INDEX IF NOT EXISTS idx_facilities_upazila_district ON facilities(upazila, district);
