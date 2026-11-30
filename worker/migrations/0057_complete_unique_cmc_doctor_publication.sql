-- Complete publication of the remaining unique CMC faculty profiles.
-- Five additional Medicine faculty IDs in migration 0031 were separate database
-- rows (not the same IDs as earlier batches) and are the canonical records for
-- these doctors; the parallel MEU committee entries remain pending duplicates.
-- Dr. Mohammad Ibrahim Chowdhury is published from the MEU record because the
-- Cardiology batch explicitly excluded him as already seeded in migration 0013.

UPDATE doctors
SET verification_status='verified',
    bmdc_check_status='not_checked',
    last_verified_at='2026-11-30T00:00:00Z',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
    updated_by='system-curation'
WHERE id IN (
  'cmc-medicine-mohammed-jashim-uddin',
  'cmc-medicine-md-abdus-sattar',
  'cmc-medicine-mohammad-rashed-mir-jada',
  'cmc-medicine-muhammad-habib-hassan',
  'cmc-medicine-mohammad-yunus',
  'cmc-faculty-mohammad-ibrahim-chowdhury'
);

UPDATE doctors
SET degrees_bn='ডি-কার্ড, এফসিপিএস, এমডি',
    degrees_en='D-Card, FCPS, MD',
    source_refs_json=json_insert(
      source_refs_json,
      '$[#]',
      json('{"title":"Department of Cardiology — Faculty Members","publisher":"Chittagong Medical College","source_url":"https://www.cmc.gov.bd/Departments/Details/20","accessed_at":"2026-11-30"}')
    )
WHERE id='cmc-faculty-mohammad-ibrahim-chowdhury';

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
VALUES('system-curation','complete_unique_cmc_faculty_publication','doctor','cmc-faculty-batch-2026-11-30',
'{"additional_unique_published":6,"total_unique_published":83,"duplicate_records_held_pending":5,"bmdc_check_status":"not_checked","scope":"official CMC institutional roster only"}');
