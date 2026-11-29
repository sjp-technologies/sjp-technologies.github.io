-- Add searchable aliases for medicine brands in Bangla, English and Banglish.
ALTER TABLE medicine_brands ADD COLUMN aliases_bn_json TEXT NOT NULL DEFAULT '[]';
ALTER TABLE medicine_brands ADD COLUMN aliases_en_json TEXT NOT NULL DEFAULT '[]';
ALTER TABLE medicine_brands ADD COLUMN aliases_banglish_json TEXT NOT NULL DEFAULT '[]';
