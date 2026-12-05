-- 0089: remove Curex copies of the three verified Cetirizine tablets.
-- The updated importer excludes these canonical products on future imports.
UPDATE medicine_brands
SET verification_status='pending_review',
    registry_match_status='not_checked',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-cetirizine'
  AND id LIKE 'curex-cet-%';

DELETE FROM medicine_brands
WHERE id IN (
 'brand-cetirizine-alatrol-10-tablet',
 'brand-cetirizine-alatin-10-tablet',
 'brand-cetirizine-acitrin-10-tablet',
 'curex-cet-b192627fa646acd7460e7769',
 'curex-cet-f83a2100f03d796747f646ca',
 'curex-cet-3754ad756bb54b46154094d2'
);

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES(
 'system-curation','remove_cetirizine_duplicate_catalogue_rows','medicine_brand','cetirizine-verified-10mg-tablets-dedupe-0089',
 '{"canonical_ids":["brand-cetirizine-alatrol-10","brand-cetirizine-alatin-10","brand-cetirizine-acitrin-10"],"removed_duplicate_ids":["brand-cetirizine-alatrol-10-tablet","brand-cetirizine-alatin-10-tablet","brand-cetirizine-acitrin-10-tablet","curex-cet-b192627fa646acd7460e7769","curex-cet-f83a2100f03d796747f646ca","curex-cet-3754ad756bb54b46154094d2"],"future_import_excludes_canonical_products":true,"date":"2026-12-05"}'
);
