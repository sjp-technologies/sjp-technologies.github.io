-- Final, moderated publication support for public doctor contributions.
-- Apply after 0184. No submissions are auto-published by this migration.
ALTER TABLE doctors ADD COLUMN professional_category TEXT;
ALTER TABLE doctors ADD COLUMN registration_authority TEXT;
ALTER TABLE doctors ADD COLUMN registration_number_normalized TEXT;
ALTER TABLE doctors ADD COLUMN designation TEXT;
ALTER TABLE doctors ADD COLUMN institution TEXT;
ALTER TABLE doctors ADD COLUMN contact_phone TEXT;
ALTER TABLE doctors ADD COLUMN qualification TEXT;
ALTER TABLE doctors ADD COLUMN specialty TEXT;
ALTER TABLE doctors ADD COLUMN profile_source_submission_id TEXT;
CREATE UNIQUE INDEX IF NOT EXISTS idx_doctors_unique_professional_registration
  ON doctors(registration_authority, registration_number_normalized)
  WHERE registration_authority IS NOT NULL AND registration_number_normalized IS NOT NULL;
CREATE UNIQUE INDEX IF NOT EXISTS idx_doctors_unique_source_submission
  ON doctors(profile_source_submission_id)
  WHERE profile_source_submission_id IS NOT NULL;

-- Explicit range pricing is read by the public medicine detail API when these columns exist.
ALTER TABLE medicine_brands ADD COLUMN price_min_amount REAL;
ALTER TABLE medicine_brands ADD COLUMN price_max_amount REAL;
