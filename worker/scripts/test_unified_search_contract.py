from pathlib import Path
import re
import sqlite3

root = Path(__file__).resolve().parents[1]
source = (root / "src/index.js").read_text(encoding="utf-8")
migration = (root / "migrations/0075_add_unified_inline_detail_fields.sql").read_text(encoding="utf-8")

# The new migration must be additive and safe for the already deployed schema.
db = sqlite3.connect(":memory:")
db.executescript("""
CREATE TABLE medicine_brands (id TEXT PRIMARY KEY, medicine_id TEXT);
CREATE TABLE diagnostic_tests (id TEXT PRIMARY KEY);
CREATE TABLE audit_logs (id INTEGER PRIMARY KEY AUTOINCREMENT, actor_uid TEXT, action TEXT, entity_type TEXT, entity_id TEXT, after_snapshot TEXT);
""")
db.executescript(migration)
medicine_columns = {row[1] for row in db.execute("PRAGMA table_info(medicine_brands)")}
test_columns = {row[1] for row in db.execute("PRAGMA table_info(diagnostic_tests)")}
required_medicine = {"price_amount", "currency", "price_source", "adult_dose_bn", "adult_dose_en",
                     "child_dose_bn", "child_dose_en", "indications_bn", "side_effects_bn", "cautions_bn"}
required_tests = {"sample_type_bn", "clinical_purpose_bn", "result_context_bn", "reference_range_bn", "report_time_bn"}
assert required_medicine <= medicine_columns, required_medicine - medicine_columns
assert required_tests <= test_columns, required_tests - test_columns
assert db.execute("SELECT COUNT(*) FROM audit_logs").fetchone()[0] == 1

# Public search remains one route and returns bounded details for all four result types.
for token in ('/health-platform/search', 'summary,details,alternatives,chambers',
              'facilityTypeClause', 'facility_type', 'LIMIT 12',
              'Access-Control-Allow-Origin', '"*"'):
    assert token in source, f"Worker source missing contract token: {token}"
for field in ("designation", "degrees", "chambers", "appointment_phone_public",
              "generic_name_bn", "adult_dose_bn", "child_dose_bn", "facility_services_json",
              "test_preparation_bn", "reference_range_bn", "test_price_amount"):
    assert field in source, f"Search query/mapper missing detail field: {field}"
assert "OPTIONS" in source and "Access-Control-Allow-Methods" in source
assert "verification_status='verified'" in source
print("PASS: additive detail migration, public response fields, verified-only search, bounded related brands, CORS and preflight contract")
