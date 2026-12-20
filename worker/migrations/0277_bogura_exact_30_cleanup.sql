-- 0277: Keep the Bogura addition at the requested exact 30 records.
-- The first queued deployment consumed the initial 0276 revision with two extra facility rows.
-- Remove only those two rows and their corresponding search-index entries; retain the other 30.

DELETE FROM search_index
WHERE entity_type='emergency_service'
AND entity_id IN ('bog26-nandigram-20bed','bog26-aliahat-20bed');

DELETE FROM emergency_services
WHERE id IN ('bog26-nandigram-20bed','bog26-aliahat-20bed');
