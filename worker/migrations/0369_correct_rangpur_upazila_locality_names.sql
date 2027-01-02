-- 0369: correct two incorrect Bengali upazila labels in Rangpur.
-- Keep the canonical English names and stable geography IDs unchanged.
-- Also repair only Rangpur locality text that inherited either wrong Bengali label.

UPDATE geography_nodes
SET name_bn='বদরগঞ্জ',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE id='geo-BD55850003'
  AND node_type='upazila'
  AND name_en='Badarganj';

UPDATE geography_nodes
SET name_bn='তারাগঞ্জ',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE id='geo-BD55850092'
  AND node_type='upazila'
  AND name_en='Taraganj';

UPDATE facilities
SET area=CASE TRIM(COALESCE(area,''))
      WHEN 'মাদারগঞ্জ' THEN 'বদরগঞ্জ'
      WHEN 'বালাগঞ্জ' THEN 'তারাগঞ্জ'
      ELSE area
    END,
    upazila=CASE TRIM(COALESCE(upazila,''))
      WHEN 'মাদারগঞ্জ' THEN 'বদরগঞ্জ'
      WHEN 'বালাগঞ্জ' THEN 'তারাগঞ্জ'
      ELSE upazila
    END,
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE LOWER(TRIM(COALESCE(district,''))) IN ('rangpur','রংপুর')
  AND (
    TRIM(COALESCE(area,'')) IN ('মাদারগঞ্জ','বালাগঞ্জ')
    OR TRIM(COALESCE(upazila,'')) IN ('মাদারগঞ্জ','বালাগঞ্জ')
  );

UPDATE search_index
SET area=CASE TRIM(COALESCE(area,''))
      WHEN 'মাদারগঞ্জ' THEN 'বদরগঞ্জ'
      WHEN 'বালাগঞ্জ' THEN 'তারাগঞ্জ'
      ELSE area
    END,
    searchable_text=REPLACE(REPLACE(COALESCE(searchable_text,''),'মাদারগঞ্জ','বদরগঞ্জ'),'বালাগঞ্জ','তারাগঞ্জ'),
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE entity_type IN ('doctor','facility')
  AND LOWER(TRIM(COALESCE(district,''))) IN ('rangpur','রংপুর')
  AND (
    TRIM(COALESCE(area,'')) IN ('মাদারগঞ্জ','বালাগঞ্জ')
    OR INSTR(COALESCE(searchable_text,''),'মাদারগঞ্জ')>0
    OR INSTR(COALESCE(searchable_text,''),'বালাগঞ্জ')>0
  );

-- Fail the migration if the canonical bilingual labels are not present,
-- the existing Roumari label regresses, or wrong labels remain in Rangpur.
CREATE TEMP TABLE _verify_0369_locality_names(ok INTEGER NOT NULL CHECK(ok=1));
INSERT INTO _verify_0369_locality_names
SELECT CASE WHEN
  (SELECT name_bn FROM geography_nodes WHERE id='geo-BD55850003' AND node_type='upazila' AND name_en='Badarganj')='বদরগঞ্জ'
  AND (SELECT name_bn FROM geography_nodes WHERE id='geo-BD55850092' AND node_type='upazila' AND name_en='Taraganj')='তারাগঞ্জ'
  AND (SELECT name_bn FROM geography_nodes WHERE id='geo-BD55490079' AND node_type='upazila' AND name_en='Roumari')='রৌমারী'
  AND NOT EXISTS (
    SELECT 1 FROM facilities
    WHERE LOWER(TRIM(COALESCE(district,''))) IN ('rangpur','রংপুর')
      AND (
        TRIM(COALESCE(area,'')) IN ('মাদারগঞ্জ','বালাগঞ্জ')
        OR TRIM(COALESCE(upazila,'')) IN ('মাদারগঞ্জ','বালাগঞ্জ')
      )
  )
  AND NOT EXISTS (
    SELECT 1 FROM search_index
    WHERE entity_type IN ('doctor','facility')
      AND LOWER(TRIM(COALESCE(district,''))) IN ('rangpur','রংপুর')
      AND (
        TRIM(COALESCE(area,'')) IN ('মাদারগঞ্জ','বালাগঞ্জ')
        OR INSTR(COALESCE(searchable_text,''),'মাদারগঞ্জ')>0
        OR INSTR(COALESCE(searchable_text,''),'বালাগঞ্জ')>0
      )
  )
THEN 1 ELSE 0 END;
