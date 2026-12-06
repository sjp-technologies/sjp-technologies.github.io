-- Additive production schema for diagnostic test price ranges.
-- Values are BDT minima/maxima across equivalent tests; null means not yet collected.
ALTER TABLE diagnostic_tests ADD COLUMN price_min_amount REAL;
ALTER TABLE diagnostic_tests ADD COLUMN price_max_amount REAL;
