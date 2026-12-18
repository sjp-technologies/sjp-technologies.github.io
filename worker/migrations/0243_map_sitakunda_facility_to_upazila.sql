-- Map Sitakunda Upazila Health Complex to its canonical upazila node.
-- The diagnostics intentionally count all facilities in Chattogram district,
-- not only Chattogram city; Sitakunda must therefore use the upazila node.
UPDATE facilities
SET geography_node_id='geo-BD20150086'
WHERE id='dghs-facility-10000838'
  AND geography_node_id IS NULL
  AND district='Chattogram';

UPDATE search_index
SET geography_node_id='geo-BD20150086'
WHERE entity_type='facility'
  AND entity_id='dghs-facility-10000838'
  AND EXISTS (
    SELECT 1 FROM facilities
    WHERE id='dghs-facility-10000838'
      AND geography_node_id='geo-BD20150086'
  );
