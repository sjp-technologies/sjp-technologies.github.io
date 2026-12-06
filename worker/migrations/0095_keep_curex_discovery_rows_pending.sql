-- 0095: enforce the catalogue rule that discovery imports are never auto-published.
-- Curex index rows are candidate discovery records only. Individually verified
-- products remain in their canonical brand IDs and are not affected by this reset.
UPDATE medicine_brands
SET verification_status='pending_review',
    registry_match_status='not_checked',
    registry_match_note_bn='শুধু ক্যাটালগ তালিকা থেকে পাওয়া; প্রস্তুতকারকের পণ্য-তথ্য ও স্বাধীন উৎসে পৃথক যাচাই বাকি।',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE id LIKE 'curex-%'
  AND source_record_id IS NOT NULL
  AND source_refs_json LIKE '%Curex Informatics%';

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES(
 'system-curation',
 'keep_curex_discovery_imports_private',
 'medicine_brand',
 'curex-discovery-import-policy-0095',
 json_object(
   'policy','Curex catalogue discovery rows remain pending_review until each product is individually corroborated',
   'pending_curex_rows',(SELECT COUNT(*) FROM medicine_brands WHERE id LIKE 'curex-%' AND source_record_id IS NOT NULL AND source_refs_json LIKE '%Curex Informatics%' AND verification_status='pending_review'),
   'verified_curex_rows',(SELECT COUNT(*) FROM medicine_brands WHERE id LIKE 'curex-%' AND source_record_id IS NOT NULL AND source_refs_json LIKE '%Curex Informatics%' AND verification_status='verified'),
   'canonical_manually_verified_rows_preserved',1,
   'date','2026-12-06'
 )
);
