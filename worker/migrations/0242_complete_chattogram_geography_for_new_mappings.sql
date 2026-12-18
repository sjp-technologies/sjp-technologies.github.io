-- Complete geography links for facilities and doctors introduced by migration 0241.
-- Reuse canonical Chattogram geography nodes established in migration 0046.
UPDATE facilities
SET geography_node_id='geo-ctg-area-kotwali'
WHERE id='dghs-facility-10000753'
  AND geography_node_id IS NULL
  AND district='Chattogram';

UPDATE doctors
SET geography_node_id='geo-ctg-area-panchlaish'
WHERE workplace_ids_json LIKE '%dghs-facility-10000756%'
  AND geography_node_id IS NULL;

UPDATE search_index
SET geography_node_id=(
  SELECT f.geography_node_id FROM facilities f
  WHERE f.id=search_index.entity_id
)
WHERE entity_type='facility'
  AND entity_id='dghs-facility-10000753'
  AND EXISTS(
    SELECT 1 FROM facilities f
    WHERE f.id=search_index.entity_id
      AND f.geography_node_id IS NOT NULL
  );

UPDATE search_index
SET geography_node_id=(
  SELECT d.geography_node_id FROM doctors d
  WHERE d.id=search_index.entity_id
)
WHERE entity_type='doctor'
  AND entity_id IN (
    SELECT id FROM doctors
    WHERE workplace_ids_json LIKE '%dghs-facility-10000756%'
      AND geography_node_id IS NOT NULL
  );
