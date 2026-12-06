-- 0112: add the complete, structured clinical monograph contract.
-- JSON columns preserve section-level evidence and explicit unavailable / N/A states.
-- Existing legacy fields remain for backward compatibility; no clinical data is inferred.
ALTER TABLE medicine_clinical_guidelines ADD COLUMN clinical_sections_json TEXT NOT NULL DEFAULT '{}';
ALTER TABLE medicine_clinical_guidelines ADD COLUMN pregnancy_guidelines_json TEXT NOT NULL DEFAULT '{}';
ALTER TABLE medicine_clinical_guidelines ADD COLUMN lactation_guidelines_json TEXT NOT NULL DEFAULT '{}';
ALTER TABLE medicine_clinical_guidelines ADD COLUMN section_review_json TEXT NOT NULL DEFAULT '{}';
ALTER TABLE medicine_clinical_guidelines ADD COLUMN evidence_quality TEXT;
ALTER TABLE medicine_clinical_guidelines ADD COLUMN reviewer_id TEXT;
ALTER TABLE medicine_clinical_guidelines ADD COLUMN reviewed_at TEXT;
ALTER TABLE medicine_clinical_guidelines ADD COLUMN completion_checked_at TEXT;

CREATE INDEX IF NOT EXISTS idx_medicine_guidelines_review_status
  ON medicine_clinical_guidelines(guideline_status, completion_checked_at);

-- The 15 required section keys are:
-- identification_composition, indications, dosage, administration,
-- contraindications, precautions, side_effects, drug_interactions,
-- pregnancy_guidelines, lactation_guidelines, pediatric_use, geriatric_use,
-- overdose_management, storage, sources_verification.
-- Each clinical_sections_json value must contain a section object with:
-- {status: "complete"|"not_applicable"|"unavailable"|"needs_review",
--  content: object|string|null, rationale: string|null, source_ids: string[]}.
-- pregnancy_guidelines_json and lactation_guidelines_json hold the detailed
-- structured subsections mandated by the locked roadmap. Empty objects are
-- intentionally incomplete, not evidence of safety or non-applicability.
