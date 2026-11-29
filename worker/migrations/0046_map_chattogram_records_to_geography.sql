-- Map existing Chattogram facilities to one canonical geography node by registry ID.
-- CMC doctor directory entries are linked to the Panchlaish location of Chattogram Medical College Hospital.
UPDATE facilities SET geography_node_id='geo-ctg-area-panchlaish' WHERE id IN ('dghs-facility-10000756','dghs-facility-21017','dghs-facility-21019','dghs-facility-21020','dghs-facility-21022','dghs-facility-21024','dghs-facility-21027','dghs-facility-21028','dghs-facility-25208','dghs-facility-25210','dghs-facility-25213','dghs-facility-26648','dghs-facility-27647','dghs-facility-31647','dghs-facility-34127','dghs-facility-35700','dghs-facility-37239','dghs-facility-30446','dghs-facility-30621','dghs-facility-26635','dghs-facility-39010','dghs-facility-21026','dghs-facility-21054','dghs-facility-40010','dghs-facility-25206');
UPDATE facilities SET geography_node_id='geo-ctg-area-kotwali' WHERE id IN ('dghs-facility-10000753','dghs-facility-21003','dghs-facility-21030');
UPDATE facilities SET geography_node_id='geo-ctg-area-halishahar' WHERE id IN ('dghs-facility-21001','dghs-facility-21002');
UPDATE facilities SET geography_node_id='geo-ctg-area-bayezid-bostami' WHERE id IN ('dghs-facility-34197');
UPDATE facilities SET geography_node_id='geo-ctg-area-khulshi' WHERE id IN ('dghs-facility-30445','dghs-facility-25211');
UPDATE facilities SET geography_node_id='geo-ctg-area-pahartali' WHERE id IN ('dghs-facility-26641');
UPDATE facilities SET geography_node_id='geo-ctg-area-chandgaon' WHERE id IN ('dghs-facility-19580');
UPDATE facilities SET geography_node_id='geo-ctg-area-agrabad' WHERE id IN ('dghs-facility-116290');
UPDATE facilities SET geography_node_id='geo-ctg-area-chattogram-port' WHERE id IN ('dghs-facility-10000759');
UPDATE facilities SET geography_node_id='geo-BD20150086' WHERE id IN ('dghs-facility-10000754','dghs-facility-38359');
UPDATE facilities SET geography_node_id='geo-BD20150037' WHERE id IN ('dghs-facility-38310','dghs-facility-35599');
UPDATE facilities SET geography_node_id='geo-BD20150053' WHERE id IN ('dghs-facility-21007','dghs-facility-21008','dghs-facility-21009','dghs-facility-21011');
UPDATE facilities SET geography_node_id='geo-BD20150012' WHERE id IN ('dghs-facility-35601');
UPDATE facilities SET geography_node_id='geo-BD20150018' WHERE id IN ('dghs-facility-33494','dghs-facility-27194');
UPDATE facilities SET geography_node_id='geo-BD20150061' WHERE id IN ('dghs-facility-25519','dghs-facility-34548');
UPDATE facilities SET geography_node_id='geo-BD20150074' WHERE id IN ('dghs-facility-38945');
UPDATE facilities SET geography_node_id='geo-BD20150008' WHERE id IN ('dghs-facility-38948');
UPDATE facilities SET geography_node_id='geo-BD20150082' WHERE id IN ('dghs-facility-27195','dghs-facility-28544');
UPDATE facilities SET geography_node_id='geo-BD20150047' WHERE id IN ('dghs-facility-26729');
UPDATE facilities SET geography_node_id='geo-BD20150033' WHERE id IN ('dghs-facility-20882');

UPDATE doctors
SET geography_node_id='geo-ctg-area-panchlaish'
WHERE workplace_ids_json LIKE '%dghs-facility-10000756%';

UPDATE search_index
SET geography_node_id = (
  SELECT d.geography_node_id FROM doctors d WHERE d.id = search_index.entity_id
)
WHERE entity_type='doctor'
  AND EXISTS (SELECT 1 FROM doctors d WHERE d.id=search_index.entity_id AND d.geography_node_id IS NOT NULL);

UPDATE search_index
SET geography_node_id = (
  SELECT f.geography_node_id FROM facilities f WHERE f.id = search_index.entity_id
)
WHERE entity_type='facility'
  AND EXISTS (SELECT 1 FROM facilities f WHERE f.id=search_index.entity_id AND f.geography_node_id IS NOT NULL);
