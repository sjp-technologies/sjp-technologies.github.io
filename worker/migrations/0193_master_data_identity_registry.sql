-- MediSondhan Master Data Identity Registry
-- Existing entity IDs are retained verbatim. This registry centralizes identity
-- and provides a permanent uniqueness boundary without rewriting source tables.
CREATE TABLE IF NOT EXISTS master_data_identity (
  entity_type TEXT NOT NULL CHECK (entity_type IN (
    'doctor','medicine_generic','medicine_brand','medicine_product',
    'hospital','clinic','diagnostic_center','diagnostic_test'
  )),
  entity_id TEXT NOT NULL,
  source_table TEXT NOT NULL,
  source_record_id TEXT NOT NULL,
  canonical_name TEXT NOT NULL DEFAULT '',
  canonical_key TEXT NOT NULL DEFAULT '',
  created_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ','now')),
  PRIMARY KEY(entity_type, entity_id),
  UNIQUE(source_table, source_record_id)
);
CREATE INDEX IF NOT EXISTS idx_master_identity_type ON master_data_identity(entity_type);
CREATE INDEX IF NOT EXISTS idx_master_identity_key ON master_data_identity(entity_type, canonical_key);

-- Backfill all existing primary IDs as-is. No source rows are updated or deleted.
INSERT OR IGNORE INTO master_data_identity(entity_type,entity_id,source_table,source_record_id,canonical_name,canonical_key)
SELECT 'doctor',id,'doctors',id,COALESCE(NULLIF(name_en,''),name_bn),
 lower(trim(replace(replace(replace(COALESCE(NULLIF(name_en,''),name_bn),'  ',' '),'.',''),'  ',' ')))
FROM doctors WHERE id IS NOT NULL AND trim(id)<>'';
INSERT OR IGNORE INTO master_data_identity(entity_type,entity_id,source_table,source_record_id,canonical_name,canonical_key)
SELECT CASE facility_type WHEN 'hospital' THEN 'hospital' WHEN 'clinic' THEN 'clinic' WHEN 'diagnostic_center' THEN 'diagnostic_center' ELSE 'clinic' END,
 id,'facilities',id,COALESCE(NULLIF(name_en,''),name_bn),
 lower(trim(replace(replace(replace(COALESCE(NULLIF(name_en,''),name_bn),'  ',' '),'.',''),'  ',' ')))
FROM facilities WHERE id IS NOT NULL AND trim(id)<>'';
INSERT OR IGNORE INTO master_data_identity(entity_type,entity_id,source_table,source_record_id,canonical_name,canonical_key)
SELECT 'diagnostic_test',id,'diagnostic_tests',id,COALESCE(NULLIF(name_en,''),name_bn),
 lower(trim(replace(replace(replace(COALESCE(NULLIF(name_en,''),name_bn),'  ',' '),'.',''),'  ',' ')))
FROM diagnostic_tests WHERE id IS NOT NULL AND trim(id)<>'';
INSERT OR IGNORE INTO master_data_identity(entity_type,entity_id,source_table,source_record_id,canonical_name,canonical_key)
SELECT 'medicine_generic',id,'medicines',id,COALESCE(NULLIF(generic_name_en,''),generic_name_bn),
 lower(trim(replace(replace(replace(COALESCE(NULLIF(generic_name_en,''),generic_name_bn),'  ',' '),'.',''),'  ',' ')))
FROM medicines WHERE id IS NOT NULL AND trim(id)<>'';
INSERT OR IGNORE INTO master_data_identity(entity_type,entity_id,source_table,source_record_id,canonical_name,canonical_key)
SELECT 'medicine_product',id,'medicine_brands',id,COALESCE(NULLIF(brand_name_en,''),brand_name_bn),
 lower(trim(replace(replace(replace(COALESCE(NULLIF(brand_name_en,''),brand_name_bn),'  ',' '),'.',''),'  ',' ')))
FROM medicine_brands WHERE id IS NOT NULL AND trim(id)<>'';

-- Brand identity is distinct from each strength/form product presentation.
-- Deterministic brand IDs are derived from generic ID + normalized brand name;
-- existing product IDs remain untouched.
INSERT OR IGNORE INTO master_data_identity(entity_type,entity_id,source_table,source_record_id,canonical_name,canonical_key)
SELECT 'medicine_brand',
 'brand-' || lower(hex(substr(medicine_id || ':' || lower(trim(COALESCE(NULLIF(brand_name_en,''),brand_name_bn))),1,120))),
 'medicine_brands',
 medicine_id || ':' || lower(trim(COALESCE(NULLIF(brand_name_en,''),brand_name_bn))),
 COALESCE(NULLIF(brand_name_en,''),brand_name_bn),
 lower(trim(COALESCE(NULLIF(brand_name_en,''),brand_name_bn)))
FROM medicine_brands
WHERE id IS NOT NULL AND trim(id)<>'' AND medicine_id IS NOT NULL
GROUP BY medicine_id, lower(trim(COALESCE(NULLIF(brand_name_en,''),brand_name_bn)));

-- Keep the central identity registry synchronized for future inserts.
CREATE TRIGGER IF NOT EXISTS trg_master_identity_doctors_insert AFTER INSERT ON doctors
BEGIN
 INSERT OR IGNORE INTO master_data_identity(entity_type,entity_id,source_table,source_record_id,canonical_name,canonical_key)
 VALUES('doctor',NEW.id,'doctors',NEW.id,COALESCE(NULLIF(NEW.name_en,''),NEW.name_bn),
 lower(trim(replace(replace(replace(COALESCE(NULLIF(NEW.name_en,''),NEW.name_bn),'  ',' '),'.',''),'  ',' '))));
END;
CREATE TRIGGER IF NOT EXISTS trg_master_identity_facilities_insert AFTER INSERT ON facilities
BEGIN
 INSERT OR IGNORE INTO master_data_identity(entity_type,entity_id,source_table,source_record_id,canonical_name,canonical_key)
 VALUES(CASE NEW.facility_type WHEN 'hospital' THEN 'hospital' WHEN 'clinic' THEN 'clinic' WHEN 'diagnostic_center' THEN 'diagnostic_center' ELSE 'clinic' END,
 NEW.id,'facilities',NEW.id,COALESCE(NULLIF(NEW.name_en,''),NEW.name_bn),
 lower(trim(replace(replace(replace(COALESCE(NULLIF(NEW.name_en,''),NEW.name_bn),'  ',' '),'.',''),'  ',' '))));
END;
CREATE TRIGGER IF NOT EXISTS trg_master_identity_tests_insert AFTER INSERT ON diagnostic_tests
BEGIN
 INSERT OR IGNORE INTO master_data_identity(entity_type,entity_id,source_table,source_record_id,canonical_name,canonical_key)
 VALUES('diagnostic_test',NEW.id,'diagnostic_tests',NEW.id,COALESCE(NULLIF(NEW.name_en,''),NEW.name_bn),
 lower(trim(replace(replace(replace(COALESCE(NULLIF(NEW.name_en,''),NEW.name_bn),'  ',' '),'.',''),'  ',' '))));
END;
CREATE TRIGGER IF NOT EXISTS trg_master_identity_generics_insert AFTER INSERT ON medicines
BEGIN
 INSERT OR IGNORE INTO master_data_identity(entity_type,entity_id,source_table,source_record_id,canonical_name,canonical_key)
 VALUES('medicine_generic',NEW.id,'medicines',NEW.id,COALESCE(NULLIF(NEW.generic_name_en,''),NEW.generic_name_bn),
 lower(trim(replace(replace(replace(COALESCE(NULLIF(NEW.generic_name_en,''),NEW.generic_name_bn),'  ',' '),'.',''),'  ',' '))));
END;
CREATE TRIGGER IF NOT EXISTS trg_master_identity_products_insert AFTER INSERT ON medicine_brands
BEGIN
 INSERT OR IGNORE INTO master_data_identity(entity_type,entity_id,source_table,source_record_id,canonical_name,canonical_key)
 VALUES('medicine_product',NEW.id,'medicine_brands',NEW.id,COALESCE(NULLIF(NEW.brand_name_en,''),NEW.brand_name_bn),
 lower(trim(replace(replace(replace(COALESCE(NULLIF(NEW.brand_name_en,''),NEW.brand_name_bn),'  ',' '),'.',''),'  ',' '))));
END;
CREATE TRIGGER IF NOT EXISTS trg_master_identity_brand_insert AFTER INSERT ON medicine_brands
BEGIN
 INSERT OR IGNORE INTO master_data_identity(entity_type,entity_id,source_table,source_record_id,canonical_name,canonical_key)
 VALUES('medicine_brand',
 'brand-' || lower(hex(substr(NEW.medicine_id || ':' || lower(trim(COALESCE(NULLIF(NEW.brand_name_en,''),NEW.brand_name_bn))),1,120))),
 'medicine_brands',
 NEW.medicine_id || ':' || lower(trim(COALESCE(NULLIF(NEW.brand_name_en,''),NEW.brand_name_bn))),
 COALESCE(NULLIF(NEW.brand_name_en,''),NEW.brand_name_bn),
 lower(trim(COALESCE(NULLIF(NEW.brand_name_en,''),NEW.brand_name_bn))));
END;

