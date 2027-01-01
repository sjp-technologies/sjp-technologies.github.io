-- 0368: normalize the locality mapping for all 27 existing + 15 newly published Rangpur doctors.
-- Their supplied chamber addresses identify Dhap; keep the district as Rangpur.
-- Only doctor search-index rows and doctor geography fields are touched.
CREATE TEMP TABLE _rangpur_0368_ids(id TEXT PRIMARY KEY);
INSERT INTO _rangpur_0368_ids(id) VALUES
('rpmc-md-anowar-hossain'),
('rpmc-md-ahsanul-habib'),
('rpmc-md-kumruzzaman-sarker'),
('rpmc-md-tofael-hossain-bhuiyan'),
('rpmc-md-mokhlesur-rahman-sarker'),
('rpmc-md-shahidul-islam'),
('rangpur-abu-md-towab'),
('rangpur-ashfaque-ahmmed'),
('rangpur-popular-priyabrata-karmokar'),
('rangpur-popular-helal-mia'),
('rpmc-md-abu-zahid'),
('rpmc-md-ashfaqur-rahman'),
('rpmc-md-zahurul-haque'),
('rpmc-md-jahangir-kabir'),
('rpmc-md-mahfuj-ul-anwar'),
('rpmc-md-shafiul-alam'),
('rpmc-md-shariful-islam'),
('rpmc-md-shakhawat-hossain'),
('rangpur-shajadur-rahman'),
('rangpur-rajkumar-roy'),
('rangpur-raihan-ahmad'),
('rangpur-shafiqus-saleheen'),
('rpmc-sarker-md-tanvir'),
('rangpur-sukumar-roy'),
('rangpur-popular-amaresh-chandra-saha'),
('rangpur-popular-devendra-nath-sarkar'),
('rangpur-popular-shah-sarwar-jahan'),
('rangpur-shakil-gafur'),
('rangpur-nawazes-farid'),
('rangpur-naushad-ali'),
('rangpur-noor-islam'),
('rangpur-zia-hayder-bosunia'),
('rangpur-rezaul-karim-endo'),
('rangpur-effat-zahan-abdullah-eva'),
('rangpur-khodeza-khatun-toma'),
('rangpur-sm-nurun-nabi'),
('rangpur-abdullahis-safi'),
('rangpur-rezaul-alam-reza'),
('rangpur-syed-anisuzzaman-mithun'),
('rangpur-narayan-chowdhury-nixon'),
('rangpur-jahan-afroza-khanam-lucky'),
('rangpur-maria-akhtar-dalia')
;
UPDATE search_index
SET district='Rangpur',
    area='Dhap',
    searchable_text=trim(COALESCE(searchable_text,'')||' Dhap Rangpur Rangpur Sadar Rangpur City Corporation'),
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE entity_type='doctor'
  AND entity_id IN (SELECT id FROM _rangpur_0368_ids);

CREATE TEMP TABLE _rangpur_0368_verify(ok INTEGER NOT NULL CHECK(ok=1));
INSERT INTO _rangpur_0368_verify
SELECT CASE WHEN
 (SELECT COUNT(*) FROM doctors d JOIN search_index si
   ON si.entity_type='doctor' AND si.entity_id=d.id
   WHERE d.id IN (SELECT id FROM _rangpur_0368_ids)
     AND d.verification_status='verified'
     AND si.district='Rangpur' AND si.area='Dhap')=42
THEN 1 ELSE 0 END;
