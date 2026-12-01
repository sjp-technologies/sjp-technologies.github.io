-- Extend public detail data structures without inventing or auto-populating medical values.
-- All new clinical fields remain NULL until supported by a reliable source and review.
ALTER TABLE medicine_brands ADD COLUMN price_amount REAL;
ALTER TABLE medicine_brands ADD COLUMN currency TEXT NOT NULL DEFAULT 'BDT';
ALTER TABLE medicine_brands ADD COLUMN price_source TEXT;
ALTER TABLE medicine_brands ADD COLUMN adult_dose_bn TEXT;
ALTER TABLE medicine_brands ADD COLUMN adult_dose_en TEXT;
ALTER TABLE medicine_brands ADD COLUMN child_dose_bn TEXT;
ALTER TABLE medicine_brands ADD COLUMN child_dose_en TEXT;
ALTER TABLE medicine_brands ADD COLUMN indications_bn TEXT;
ALTER TABLE medicine_brands ADD COLUMN side_effects_bn TEXT;
ALTER TABLE medicine_brands ADD COLUMN cautions_bn TEXT;

ALTER TABLE diagnostic_tests ADD COLUMN sample_type_bn TEXT;
ALTER TABLE diagnostic_tests ADD COLUMN clinical_purpose_bn TEXT;
ALTER TABLE diagnostic_tests ADD COLUMN result_context_bn TEXT;
ALTER TABLE diagnostic_tests ADD COLUMN reference_range_bn TEXT;
ALTER TABLE diagnostic_tests ADD COLUMN report_time_bn TEXT;

CREATE INDEX IF NOT EXISTS idx_medicine_brands_verified_generic_price
 ON medicine_brands(medicine_id,verification_status,price_amount);
CREATE INDEX IF NOT EXISTS idx_diagnostic_tests_verified_name_en
 ON diagnostic_tests(verification_status,name_en);

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES('system-schema','add_inline_detail_fields','schema','unified-search-details',
'{"medicine_fields":["price_amount","currency","price_source","adult_dose_bn","adult_dose_en","child_dose_bn","child_dose_en","indications_bn","side_effects_bn","cautions_bn"],"diagnostic_test_fields":["sample_type_bn","clinical_purpose_bn","result_context_bn","reference_range_bn","report_time_bn"],"initial_values":"NULL until sourced and reviewed"}');
