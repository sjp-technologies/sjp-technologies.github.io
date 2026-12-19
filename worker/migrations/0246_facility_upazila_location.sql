-- Add the upazila level to canonical facilities so doctor workplace locations
-- can be maintained at district, upazila, area and address level.
ALTER TABLE facilities ADD COLUMN upazila TEXT;
