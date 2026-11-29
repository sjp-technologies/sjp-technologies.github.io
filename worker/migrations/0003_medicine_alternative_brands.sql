-- Verified alternative brand products grouped by the same generic medicine.
-- Never use this table to recommend a different active ingredient.
CREATE TABLE IF NOT EXISTS medicine_brands (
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
  UNIQUE(medicine_id, brand_name_en, strength, dosage_form)
);
CREATE INDEX IF NOT EXISTS idx_medicine_brands_generic_verified
  ON medicine_brands(medicine_id, verification_status, brand_name_bn);
CREATE INDEX IF NOT EXISTS idx_medicine_brands_name_en
  ON medicine_brands(brand_name_en);
CREATE INDEX IF NOT EXISTS idx_medicine_brands_manufacturer
  ON medicine_brands(manufacturer_name_en);
