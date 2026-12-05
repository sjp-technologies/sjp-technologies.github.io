-- 0090: keep only one canonical row for the locked Paracetamol 500 mg tablet roster.
-- Curex is a discovery source; its catalogue-only copies stay pending and are not
-- re-imported for the ten locked products by the updated importer.
UPDATE medicine_brands
SET verification_status='pending_review',
    registry_match_status='not_checked',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-paracetamol'
  AND id LIKE 'curex-para-%';

UPDATE medicine_brands
SET verification_status='pending_review',
    registry_match_status='not_checked',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-paracetamol'
  AND brand_name_en IN ('Nipa','Cetam')
  AND strength='500 mg'
  AND dosage_form='Tablet';

DELETE FROM medicine_brands
WHERE medicine_id='gen-paracetamol'
  AND brand_name_en IN ('Napa','Pamix','Ace','Fast','Xcel','Reset','Renova','Fap','Nipa','Cetam')
  AND strength='500 mg'
  AND dosage_form='Tablet'
  AND id NOT IN (
    'brand-napa-500-tablet',
    'brand-paracetamol-pamix-500',
    'brand-paracetamol-ace-500',
    'brand-paracetamol-fast-500',
    'brand-paracetamol-xcel-500',
    'brand-paracetamol-reset-500',
    'brand-paracetamol-renova-500',
    'brand-paracetamol-fap-500',
    'brand-paracetamol-nipa-500',
    'brand-paracetamol-cetam-500'
  );

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES(
 'system-curation','deduplicate_locked_paracetamol_500mg_products','medicine_brand','paracetamol-locked-roster-dedupe-0090',
 '{"canonical_verified":["Napa","Pamix","Ace","Fast","Xcel","Reset","Renova","Fap"],"canonical_pending":["Nipa","Cetam"],"curex_discovery_rows":"pending_review","duplicates_removed_for_locked_products":true,"dgda_registry_match_for_verified_eight":"not_checked","date":"2026-12-05"}'
);
