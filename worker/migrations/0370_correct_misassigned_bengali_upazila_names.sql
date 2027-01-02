-- 0370: correct additional source-level Bengali upazila label mismatches.
-- Stable geographic IDs and English names are unchanged. Only these 13 exact,
-- verified upazila labels and directly inherited locality labels are updated.

CREATE TEMP TABLE _geo_label_fix_0370(
  id TEXT PRIMARY KEY,
  district_en TEXT NOT NULL,
  district_bn TEXT NOT NULL,
  name_en TEXT NOT NULL,
  old_bn TEXT NOT NULL,
  new_bn TEXT NOT NULL
);

INSERT INTO _geo_label_fix_0370(id,district_en,district_bn,name_en,old_bn,new_bn) VALUES
('geo-BD10040085','Barguna','বরগুনা','Patharghata','চারঘাট','পাথরঘাটা'),
('geo-BD10060094','Barishal','বরিশাল','Ujirpur','মিরপুর','উজিরপুর'),
('geo-BD20150053','Chattogram','চট্টগ্রাম','Mirsarai','সরাইল','মীরসরাই'),
('geo-BD20460067','Khagrachhari','খাগড়াছড়ি','Manikchhari','ফটিকছড়ি','মানিকছড়ি'),
('geo-BD20750036','Noakhali','নোয়াখালী','Hatiya','পটিয়া','হাতিয়া'),
('geo-BD40410047','Jashore','যশোর','Jashore Sadar','নাটোর সদর','যশোর সদর'),
('geo-BD40470040','Khulna','খুলনা','Dighalia','কাঠালিয়া','দিঘলিয়া'),
('geo-BD40470064','Khulna','খুলনা','Paikgachha','চৌগাছা','পাইকগাছা'),
('geo-BD50100020','Bogura','বগুড়া','Bogura Sadar','মাগুরা সদর','বগুড়া সদর'),
('geo-BD50810053','Rajshahi','রাজশাহী','Mohanpur','লালমোহন','মোহনপুর'),
('geo-BD55730045','Nilphamari','নীলফামারী','Kishoreganj','কিশোরগঞ্জ সদর','কিশোরগঞ্জ'),
('geo-BD55730085','Nilphamari','নীলফামারী','Saidpur','ফরিদপুর','সৈয়দপুর'),
('geo-BD60580056','Moulvibazar','মৌলভীবাজার','Kamalganj','জামালগঞ্জ','কমলগঞ্জ');

-- Validate the target geography identities before changing any values.
CREATE TEMP TABLE _assert_geo_0370_targets(ok INTEGER NOT NULL CHECK(ok=1));
INSERT INTO _assert_geo_0370_targets
SELECT CASE WHEN
  (SELECT COUNT(*) FROM geography_nodes g JOIN _geo_label_fix_0370 c ON c.id=g.id
    WHERE g.node_type='upazila' AND g.name_en=c.name_en AND g.name_bn=c.old_bn)=13
THEN 1 ELSE 0 END;

UPDATE geography_nodes
SET name_bn=(SELECT c.new_bn FROM _geo_label_fix_0370 c WHERE c.id=geography_nodes.id),
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE id IN (SELECT id FROM _geo_label_fix_0370)
  AND node_type='upazila'
  AND name_en=(SELECT c.name_en FROM _geo_label_fix_0370 c WHERE c.id=geography_nodes.id);

-- Repair only matching, exact old Bengali labels in the corresponding district.
UPDATE facilities
SET area=COALESCE((
      SELECT c.new_bn FROM _geo_label_fix_0370 c
      WHERE c.old_bn=TRIM(COALESCE(facilities.area,''))
        AND LOWER(TRIM(COALESCE(facilities.district,''))) IN (LOWER(c.district_en),LOWER(c.district_bn))
    ),area),
    upazila=COALESCE((
      SELECT c.new_bn FROM _geo_label_fix_0370 c
      WHERE c.old_bn=TRIM(COALESCE(facilities.upazila,''))
        AND LOWER(TRIM(COALESCE(facilities.district,''))) IN (LOWER(c.district_en),LOWER(c.district_bn))
    ),upazila),
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE EXISTS (
  SELECT 1 FROM _geo_label_fix_0370 c
  WHERE LOWER(TRIM(COALESCE(facilities.district,''))) IN (LOWER(c.district_en),LOWER(c.district_bn))
    AND (
      TRIM(COALESCE(facilities.area,''))=c.old_bn
      OR TRIM(COALESCE(facilities.upazila,''))=c.old_bn
    )
);

UPDATE search_index
SET area=COALESCE((
      SELECT c.new_bn FROM _geo_label_fix_0370 c
      WHERE c.old_bn=TRIM(COALESCE(search_index.area,''))
        AND LOWER(TRIM(COALESCE(search_index.district,''))) IN (LOWER(c.district_en),LOWER(c.district_bn))
    ),area),
    searchable_text=COALESCE((
      SELECT REPLACE(COALESCE(search_index.searchable_text,''),c.old_bn,c.new_bn)
      FROM _geo_label_fix_0370 c
      WHERE c.old_bn=TRIM(COALESCE(search_index.area,''))
        AND LOWER(TRIM(COALESCE(search_index.district,''))) IN (LOWER(c.district_en),LOWER(c.district_bn))
    ),searchable_text),
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE entity_type IN ('doctor','facility')
  AND EXISTS (
    SELECT 1 FROM _geo_label_fix_0370 c
    WHERE LOWER(TRIM(COALESCE(search_index.district,''))) IN (LOWER(c.district_en),LOWER(c.district_bn))
      AND TRIM(COALESCE(search_index.area,''))=c.old_bn
  );

-- Fail the migration if any target failed, any old exact locality label survives,
-- or the previously corrected Rangpur labels regress.
CREATE TEMP TABLE _verify_geo_0370(ok INTEGER NOT NULL CHECK(ok=1));
INSERT INTO _verify_geo_0370
SELECT CASE WHEN
  (SELECT COUNT(*) FROM geography_nodes g JOIN _geo_label_fix_0370 c ON c.id=g.id
    WHERE g.node_type='upazila' AND g.name_en=c.name_en AND g.name_bn=c.new_bn)=13
  AND NOT EXISTS (
    SELECT 1 FROM facilities f JOIN _geo_label_fix_0370 c
      ON LOWER(TRIM(COALESCE(f.district,''))) IN (LOWER(c.district_en),LOWER(c.district_bn))
    WHERE TRIM(COALESCE(f.area,''))=c.old_bn OR TRIM(COALESCE(f.upazila,''))=c.old_bn
  )
  AND NOT EXISTS (
    SELECT 1 FROM search_index si JOIN _geo_label_fix_0370 c
      ON LOWER(TRIM(COALESCE(si.district,''))) IN (LOWER(c.district_en),LOWER(c.district_bn))
    WHERE si.entity_type IN ('doctor','facility') AND TRIM(COALESCE(si.area,''))=c.old_bn
  )
  AND (SELECT name_bn FROM geography_nodes WHERE id='geo-BD55850003' AND name_en='Badarganj')='বদরগঞ্জ'
  AND (SELECT name_bn FROM geography_nodes WHERE id='geo-BD55850092' AND name_en='Taraganj')='তারাগঞ্জ'
  AND (SELECT name_bn FROM geography_nodes WHERE id='geo-BD55490079' AND name_en='Roumari')='রৌমারী'
THEN 1 ELSE 0 END;
