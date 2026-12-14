-- MediSondhan master identity coverage, aliases and duplicate-candidate reporting.
-- Does not rewrite, delete, or merge any source record or existing ID.
CREATE TABLE IF NOT EXISTS master_data_identity_aliases (
  entity_type TEXT NOT NULL CHECK (entity_type IN (
    'doctor','medicine_generic','medicine_brand','medicine_product',
    'hospital','clinic','diagnostic_center','diagnostic_test'
  )),
  entity_id TEXT NOT NULL,
  alias_name TEXT NOT NULL,
  alias_key TEXT NOT NULL,
  source TEXT NOT NULL DEFAULT 'system',
  created_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ','now')),
  PRIMARY KEY(entity_type, entity_id, alias_key),
  FOREIGN KEY(entity_type, entity_id) REFERENCES master_data_identity(entity_type, entity_id)
);
CREATE INDEX IF NOT EXISTS idx_master_identity_alias_key
  ON master_data_identity_aliases(entity_type, alias_key);

-- Separate, explicit counts for all eight identity classes.
CREATE VIEW IF NOT EXISTS master_data_identity_counts AS
SELECT entity_type, COUNT(*) AS total_records
FROM master_data_identity
GROUP BY entity_type;

-- Duplicate candidates are surfaced for review; records are never auto-merged.
CREATE VIEW IF NOT EXISTS master_data_identity_duplicate_candidates AS
SELECT entity_type, canonical_key, COUNT(*) AS matching_records,
       GROUP_CONCAT(entity_id, '|') AS entity_ids,
       GROUP_CONCAT(canonical_name, ' / ') AS names
FROM master_data_identity
WHERE canonical_key <> ''
GROUP BY entity_type, canonical_key
HAVING COUNT(*) > 1;

-- Register canonical names and common alternative spellings as searchable aliases.
INSERT OR IGNORE INTO master_data_identity_aliases(entity_type,entity_id,alias_name,alias_key,source)
SELECT entity_type,entity_id,canonical_name,canonical_key,'canonical'
FROM master_data_identity
WHERE canonical_name <> '' AND canonical_key <> '';

CREATE TRIGGER IF NOT EXISTS trg_master_identity_alias_doctors
AFTER INSERT ON doctors
BEGIN
 INSERT OR IGNORE INTO master_data_identity_aliases(entity_type,entity_id,alias_name,alias_key,source)
 SELECT 'doctor',NEW.id,NEW.name_en,lower(trim(replace(replace(NEW.name_en,'.',''),'  ',' '))),'source' WHERE COALESCE(NEW.name_en,'')<>'';
 INSERT OR IGNORE INTO master_data_identity_aliases(entity_type,entity_id,alias_name,alias_key,source)
 SELECT 'doctor',NEW.id,NEW.name_bn,lower(trim(NEW.name_bn)),'source'
 WHERE COALESCE(NEW.name_bn,'')<>'';
END;

CREATE TRIGGER IF NOT EXISTS trg_master_identity_alias_facilities
AFTER INSERT ON facilities
BEGIN
 INSERT OR IGNORE INTO master_data_identity_aliases(entity_type,entity_id,alias_name,alias_key,source)
 SELECT CASE NEW.facility_type WHEN 'hospital' THEN 'hospital' WHEN 'diagnostic_center' THEN 'diagnostic_center' ELSE 'clinic' END,
 NEW.id,NEW.name_en,lower(trim(replace(replace(NEW.name_en,'.',''),'  ',' '))),'source';
 INSERT OR IGNORE INTO master_data_identity_aliases(entity_type,entity_id,alias_name,alias_key,source)
 SELECT CASE NEW.facility_type WHEN 'hospital' THEN 'hospital' WHEN 'diagnostic_center' THEN 'diagnostic_center' ELSE 'clinic' END,
 NEW.id,NEW.name_bn,lower(trim(NEW.name_bn)),'source' WHERE COALESCE(NEW.name_bn,'')<>'';
END;

CREATE TRIGGER IF NOT EXISTS trg_master_identity_alias_tests
AFTER INSERT ON diagnostic_tests
BEGIN
 INSERT OR IGNORE INTO master_data_identity_aliases(entity_type,entity_id,alias_name,alias_key,source)
 SELECT 'diagnostic_test',NEW.id,NEW.name_en,lower(trim(replace(replace(NEW.name_en,'.',''),'  ',' '))),'source';
 INSERT OR IGNORE INTO master_data_identity_aliases(entity_type,entity_id,alias_name,alias_key,source)
 SELECT 'diagnostic_test',NEW.id,NEW.name_bn,lower(trim(NEW.name_bn)),'source' WHERE COALESCE(NEW.name_bn,'')<>'';
END;

CREATE TRIGGER IF NOT EXISTS trg_master_identity_alias_generics
AFTER INSERT ON medicines
BEGIN
 INSERT OR IGNORE INTO master_data_identity_aliases(entity_type,entity_id,alias_name,alias_key,source)
 SELECT 'medicine_generic',NEW.id,NEW.generic_name_en,lower(trim(replace(replace(NEW.generic_name_en,'.',''),'  ',' '))),'source' WHERE COALESCE(NEW.generic_name_en,'')<>'';
 INSERT OR IGNORE INTO master_data_identity_aliases(entity_type,entity_id,alias_name,alias_key,source)
 SELECT 'medicine_generic',NEW.id,NEW.generic_name_bn,lower(trim(NEW.generic_name_bn)),'source' WHERE COALESCE(NEW.generic_name_bn,'')<>'';
END;

CREATE TRIGGER IF NOT EXISTS trg_master_identity_alias_products
AFTER INSERT ON medicine_brands
BEGIN
 INSERT OR IGNORE INTO master_data_identity_aliases(entity_type,entity_id,alias_name,alias_key,source)
 SELECT 'medicine_product',NEW.id,NEW.brand_name_en,lower(trim(replace(replace(NEW.brand_name_en,'.',''),'  ',' '))),'source' WHERE COALESCE(NEW.brand_name_en,'')<>'';
 INSERT OR IGNORE INTO master_data_identity_aliases(entity_type,entity_id,alias_name,alias_key,source)
 SELECT 'medicine_product',NEW.id,NEW.brand_name_bn,lower(trim(NEW.brand_name_bn)),'source' WHERE COALESCE(NEW.brand_name_bn,'')<>'';
END;
