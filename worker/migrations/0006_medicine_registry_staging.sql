-- Raw DGDA registry staging. Imported concepts remain private to admin review;
-- this table is never queried by public medicine search.
CREATE TABLE IF NOT EXISTS medicine_registry_staging (
  registry_code TEXT PRIMARY KEY,
  display_name TEXT NOT NULL,
  concept_class TEXT,
  source_name TEXT,
  owner_name TEXT,
  concept_reference_url TEXT,
  source_url TEXT NOT NULL,
  raw_concept_json TEXT NOT NULL,
  import_status TEXT NOT NULL DEFAULT 'pending_review'
    CHECK (import_status IN ('pending_review','reviewed','rejected')),
  imported_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ','now')),
  reviewed_at TEXT,
  reviewer_uid TEXT
);
CREATE INDEX IF NOT EXISTS idx_medicine_registry_staging_status
  ON medicine_registry_staging(import_status, display_name);
