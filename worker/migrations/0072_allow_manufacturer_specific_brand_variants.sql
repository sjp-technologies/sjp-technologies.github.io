-- Allow identical brand/form/strength presentations from different manufacturers.
-- The source importer assigns stable IDs that include manufacturer identity.
CREATE TABLE medicine_brands_new (
  id TEXT PRIMARY KEY,
  medicine_id TEXT NOT NULL REFERENCES medicines(id) ON DELETE CASCADE,
  brand_name_bn TEXT NOT NULL,
  brand_name_en TEXT,
  manufacturer_name_bn TEXT,
  manufacturer_name_en TEXT,
  dosage_form TEXT,
  strength TEXT,
  registration_number TEXT,
  verification_status TEXT NOT NULL DEFAULT 'draft'
    CHECK (verification_status IN ('draft','pending_review','verified','rejected')),
  source_refs_json TEXT NOT NULL DEFAULT '[]',
  last_verified_at TEXT,
  created_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ','now')),
  updated_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ','now')),
  aliases_bn_json TEXT NOT NULL DEFAULT '[]',
  aliases_en_json TEXT NOT NULL DEFAULT '[]',
  aliases_banglish_json TEXT NOT NULL DEFAULT '[]',
  regulatory_code TEXT,
  active_ingredients_json TEXT NOT NULL DEFAULT '[]',
  product_category TEXT NOT NULL DEFAULT 'human'
    CHECK (product_category IN ('human','veterinary','unknown')),
  source_record_id TEXT,
  registry_match_status TEXT NOT NULL DEFAULT 'not_checked'
    CHECK (registry_match_status IN ('matched','not_matched','not_checked','lookup_unavailable')),
  registry_match_note_bn TEXT
);

INSERT INTO medicine_brands_new (
 id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_bn,manufacturer_name_en,
 dosage_form,strength,registration_number,verification_status,source_refs_json,last_verified_at,
 created_at,updated_at,aliases_bn_json,aliases_en_json,aliases_banglish_json,regulatory_code,
 active_ingredients_json,product_category,source_record_id,registry_match_status,registry_match_note_bn
)
SELECT
 id,medicine_id,brand_name_bn,brand_name_en,manufacturer_name_bn,manufacturer_name_en,
 dosage_form,strength,registration_number,verification_status,source_refs_json,last_verified_at,
 created_at,updated_at,aliases_bn_json,aliases_en_json,aliases_banglish_json,regulatory_code,
 active_ingredients_json,product_category,source_record_id,registry_match_status,registry_match_note_bn
FROM medicine_brands;

DROP TABLE medicine_brands;
ALTER TABLE medicine_brands_new RENAME TO medicine_brands;

CREATE UNIQUE INDEX IF NOT EXISTS idx_medicine_brands_regulatory_code
 ON medicine_brands(regulatory_code) WHERE regulatory_code IS NOT NULL;
CREATE INDEX IF NOT EXISTS idx_medicine_brands_generic_verified
 ON medicine_brands(medicine_id,verification_status,brand_name_bn);
CREATE INDEX IF NOT EXISTS idx_medicine_brands_name_en ON medicine_brands(brand_name_en);
CREATE INDEX IF NOT EXISTS idx_medicine_brands_manufacturer ON medicine_brands(manufacturer_name_en);
CREATE INDEX IF NOT EXISTS idx_medicine_brands_source_record ON medicine_brands(source_record_id);
CREATE INDEX IF NOT EXISTS idx_medicine_brands_curex_variant
 ON medicine_brands(medicine_id,brand_name_en,strength,dosage_form,manufacturer_name_en);

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES('system-curation','remove_overbroad_brand_variant_uniqueness','medicine_brand','medicine-brands-schema',
'{"change":"Removed unique constraint on medicine_id+brand_name_en+strength+dosage_form; manufacturer-specific presentations retained by stable product ID."}');
