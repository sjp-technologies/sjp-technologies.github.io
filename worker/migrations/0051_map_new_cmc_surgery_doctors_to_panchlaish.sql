-- Keep newly added CMC Surgery faculty aligned with the existing CMC workplace mapping.
-- This updates only records linked to the Chittagong Medical College facility ID.
UPDATE doctors
SET geography_node_id='geo-ctg-area-panchlaish'
WHERE workplace_ids_json LIKE '%dghs-facility-10000756%'
  AND id IN (
    'cmc-surgery-md-abdur-rab',
    'cmc-surgery-mohammad-masud-karim',
    'cmc-surgery-mohammed-jahangir-kabir-bhuiyan',
    'cmc-surgery-md-salim',
    'cmc-surgery-md-anisul-hossain',
    'cmc-surgery-shahidul-huq',
    'cmc-surgery-mohammed-eyakub-hossain',
    'cmc-surgery-shakera-ahmed',
    'cmc-surgery-sayed-md-samser-nahid',
    'cmc-surgery-sayera-banu-sheuly',
    'cmc-surgery-mohammad-ahsanul-abedin',
    'cmc-surgery-mohammad-rashedul-hasan',
    'cmc-surgery-mohammad-ershad-alam',
    'cmc-surgery-najma-mahboob',
    'cmc-surgery-mayin-uddin-mahmud',
    'cmc-surgery-ahamed-faruque',
    'cmc-surgery-mina-ahmed'
  );

UPDATE search_index
SET geography_node_id = (
  SELECT d.geography_node_id FROM doctors d WHERE d.id = search_index.entity_id
)
WHERE entity_type='doctor'
  AND entity_id LIKE 'cmc-surgery-%'
  AND EXISTS (
    SELECT 1 FROM doctors d
    WHERE d.id=search_index.entity_id AND d.geography_node_id IS NOT NULL
  );
