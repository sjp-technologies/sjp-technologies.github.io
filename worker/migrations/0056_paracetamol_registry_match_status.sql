-- Publish Paracetamol brand products from Curex's Bangladesh product catalogue.
-- Regulatory match is tracked separately; absence of a DGHS/DGDA lookup result
-- must never be presented as proof of non-registration.
ALTER TABLE medicine_brands ADD COLUMN registry_match_status TEXT NOT NULL DEFAULT 'not_checked'
  CHECK (registry_match_status IN ('matched','not_matched','not_checked','lookup_unavailable'));
ALTER TABLE medicine_brands ADD COLUMN registry_match_note_bn TEXT;
