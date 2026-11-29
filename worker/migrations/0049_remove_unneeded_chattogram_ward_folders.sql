-- Remove overly granular Chattogram ward folders; retain city and broad-area folders only.
-- Safe whether migration 0047 was applied or not.
DELETE FROM geography_nodes
WHERE parent_id = 'geo-ctg-city-corporation'
  AND source_code LIKE 'CTG-CCC-WARD-%';
