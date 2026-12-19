-- Add optional public media URLs for generic medicines, individual brand products and facilities.
-- Doctor profile photos use the existing doctors.profile_image column.
ALTER TABLE facilities ADD COLUMN image_url TEXT;
ALTER TABLE medicines ADD COLUMN image_url TEXT;
ALTER TABLE medicine_brands ADD COLUMN image_url TEXT;
