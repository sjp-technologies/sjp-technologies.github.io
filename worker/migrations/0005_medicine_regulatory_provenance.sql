-- Provenance and regulatory identity fields for medicine catalogue ingestion.
-- Registry concepts are imported as pending_review; a reviewer must verify product
-- equivalence (same active ingredients, strength and dosage form) before publication.
ALTER TABLE medicine_brands ADD COLUMN regulatory_code TEXT;
ALTER TABLE medicine_brands ADD COLUMN active_ingredients_json TEXT NOT NULL DEFAULT '[]';
ALTER TABLE medicine_brands ADD COLUMN product_category TEXT NOT NULL DEFAULT 'human'
  CHECK (product_category IN ('human','veterinary','unknown'));
ALTER TABLE medicine_brands ADD COLUMN source_record_id TEXT;
CREATE UNIQUE INDEX IF NOT EXISTS idx_medicine_brands_regulatory_code
  ON medicine_brands(regulatory_code) WHERE regulatory_code IS NOT NULL;
CREATE INDEX IF NOT EXISTS idx_medicine_brands_source_record
  ON medicine_brands(source_record_id);
