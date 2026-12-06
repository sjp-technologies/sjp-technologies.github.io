-- Add verified minimum and maximum BDT price fields for diagnostic tests.
-- Existing scalar price_amount remains for backward compatibility.
ALTER TABLE diagnostic_tests ADD COLUMN price_min_amount REAL;
ALTER TABLE diagnostic_tests ADD COLUMN price_max_amount REAL;

-- Additive schema change; legacy diagnostic records and scalar prices are preserved.

-- Keep this migration additive and backward compatible with existing scalar prices.
