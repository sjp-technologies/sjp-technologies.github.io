-- 0093: normalize clinical monographs by exact product identity.
-- One guideline is shared by every brand with the same generic/combination,
-- strength and dosage form. Brand identity, manufacturer and price remain
-- brand-specific. Do not infer missing clinical values.
CREATE TABLE IF NOT EXISTS medicine_clinical_guidelines (
  id TEXT PRIMARY KEY,
  medicine_id TEXT NOT NULL REFERENCES medicines(id),
  active_ingredients_json TEXT NOT NULL DEFAULT '[]',
  strength TEXT NOT NULL,
  dosage_form TEXT NOT NULL,
  adult_dose_en TEXT,
  child_dose_en TEXT,
  pregnancy_category TEXT,
  pregnancy_note_en TEXT,
  mechanism_of_action_en TEXT,
  effectiveness_en TEXT,
  approved_uses_en TEXT,
  therapeutic_class_en TEXT,
  indications_en TEXT,
  side_effects_en TEXT,
  cautions_en TEXT,
  warnings_en TEXT,
  contraindications_en TEXT,
  interactions_en TEXT,
  guideline_status TEXT NOT NULL DEFAULT 'incomplete'
    CHECK (guideline_status IN ('draft','incomplete','verified')),
  source_refs_json TEXT NOT NULL DEFAULT '[]',
  last_verified_at TEXT,
  created_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ','now')),
  updated_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ','now')),
  UNIQUE(medicine_id, active_ingredients_json, strength, dosage_form)
);

ALTER TABLE medicine_brands ADD COLUMN clinical_guideline_id TEXT;

CREATE INDEX IF NOT EXISTS idx_medicine_guidelines_identity
  ON medicine_clinical_guidelines(medicine_id, strength, dosage_form, guideline_status);
CREATE INDEX IF NOT EXISTS idx_medicine_brands_guideline
  ON medicine_brands(clinical_guideline_id, verification_status);

-- Seed the shared monographs from the already-reviewed canonical records.
-- These are copied once into the guideline entity; brand rows remain intact
-- for backward compatibility while the API exposes the shared entity.
INSERT OR IGNORE INTO medicine_clinical_guidelines (
  id, medicine_id, active_ingredients_json, strength, dosage_form,
  adult_dose_en, child_dose_en, pregnancy_category, pregnancy_note_en,
  mechanism_of_action_en, effectiveness_en, approved_uses_en,
  therapeutic_class_en, indications_en, side_effects_en, cautions_en,
  warnings_en, contraindications_en, interactions_en, guideline_status,
  source_refs_json, last_verified_at
)
SELECT
  CASE medicine_id
    WHEN 'gen-paracetamol' THEN 'guideline-paracetamol-500-tablet'
    WHEN 'gen-cetirizine' THEN 'guideline-cetirizine-10-tablet'
    WHEN 'gen-metformin' THEN 'guideline-metformin-500-tablet'
    WHEN 'gen-azithromycin' THEN 'guideline-azithromycin-500-tablet'
    WHEN 'gen-paracetamol-caffeine' THEN 'guideline-paracetamol-caffeine-500-65-tablet'
  END,
  medicine_id, COALESCE(active_ingredients_json,'[]'), strength, dosage_form,
  adult_dose_en, child_dose_en, pregnancy_category, pregnancy_note_en,
  mechanism_of_action_en, effectiveness_en, approved_uses_en,
  therapeutic_class_en, indications_en, side_effects_en, cautions_en,
  warnings_en, contraindications_en, interactions_en,
  CASE
    WHEN adult_dose_en IS NOT NULL AND child_dose_en IS NOT NULL
     AND side_effects_en IS NOT NULL AND mechanism_of_action_en IS NOT NULL
     AND pregnancy_note_en IS NOT NULL AND indications_en IS NOT NULL
     AND cautions_en IS NOT NULL AND contraindications_en IS NOT NULL
     AND interactions_en IS NOT NULL
    THEN 'verified' ELSE 'incomplete'
  END,
  COALESCE(source_refs_json,'[]'), last_verified_at
FROM medicine_brands
WHERE id IN (
  'brand-napa-500-tablet',
  'brand-cetirizine-alatrol-10',
  'brand-metformin-formet-500',
  'brand-azithromycin-azin-500',
  'brand-napa-extra-500-65-tablet'
);

-- Link every verified brand in each exact product group to its shared guideline.
UPDATE medicine_brands
SET clinical_guideline_id = 'guideline-paracetamol-500-tablet',
    updated_at = strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-paracetamol' AND strength='500 mg'
  AND dosage_form='Tablet' AND verification_status='verified';

UPDATE medicine_brands
SET clinical_guideline_id = 'guideline-cetirizine-10-tablet',
    updated_at = strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-cetirizine' AND strength='10 mg'
  AND dosage_form='Tablet' AND verification_status='verified';

UPDATE medicine_brands
SET clinical_guideline_id = 'guideline-metformin-500-tablet',
    updated_at = strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-metformin' AND strength='500 mg'
  AND dosage_form='Tablet' AND verification_status='verified';

UPDATE medicine_brands
SET clinical_guideline_id = 'guideline-azithromycin-500-tablet',
    updated_at = strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-azithromycin' AND strength='500 mg'
  AND dosage_form='Tablet' AND verification_status='verified';

UPDATE medicine_brands
SET clinical_guideline_id = 'guideline-paracetamol-caffeine-500-65-tablet',
    updated_at = strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-paracetamol-caffeine' AND strength='500 mg + 65 mg'
  AND dosage_form='Tablet' AND verification_status='verified';

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES(
 'system-schema','normalize_shared_medicine_clinical_guidelines','schema',
 'medicine-clinical-guidelines-v1',
 '{"identity_key":["medicine_id / exact generic or combination","active ingredients","strength","dosage_form"],"seeded_groups":["Paracetamol 500 mg Tablet","Cetirizine 10 mg Tablet","Metformin 500 mg Tablet","Azithromycin 500 mg Tablet","Paracetamol 500 mg + Caffeine 65 mg Tablet"],"brand_specific":["brand","manufacturer","registration","price","pack"],"napa_extra_status":"incomplete until product-specific clinical monograph is reviewed"}'
);
