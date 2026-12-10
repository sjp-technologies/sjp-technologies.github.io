-- 0182: fill remaining exact MedEx Paracetamol price matches across verified strengths/forms.
-- Source: MedEx Bangladesh Paracetamol brand catalogue, checked 2026-12-10.
-- Strict product match: brand + normalized manufacturer + strength + dosage-form family.
-- Never overwrites a current price or changes verification status. Pending/unverified rows are excluded.
WITH price_catalogue(brand,manufacturer,strength,form,unit_price,pack_size,pack_amount) AS (
VALUES
('Ace','Square Pharmaceuticals PLC','500 mg','Tablet',1.20,'25 x 10 tablets',300),
('Analpain','Pharmadesh Laboratories Ltd','500 mg','Tablet',1.25,'300 tablets',375),
('A-One','Apex Pharma Ltd','120 mg/5 ml','Oral Suspension',35,'60 ml bottle',35),
('Ace','Square Pharmaceuticals PLC','120 mg/5 ml','Oral Suspension',35,'60 ml bottle',35),
('Ace','Square Pharmaceuticals PLC','80 mg/ml','Pediatric Drops',30,'30 ml bottle',30),
('Ace','Square Pharmaceuticals PLC','125 mg','Suppository',6,'6 x 5 suppositories',180),
('Ace','Square Pharmaceuticals PLC','250 mg','Suppository',7,'6 x 5 suppositories',210),
('Ace','Square Pharmaceuticals PLC','500 mg','Suppository',10,'6 x 5 suppositories',300),
('Ace','Square Pharmaceuticals PLC','10 mg/ml','IV Infusion',150,'100 ml bottle',150),
('Ace Power','Square Pharmaceuticals PLC','1000 mg','Tablet',2.25,'20 x 10 tablets',450),
('Ace XR','Square Pharmaceuticals PLC','665 mg','Tablet (Extended Release)',2,'10 x 10 tablets',200),
('Aceta','Biopharma Limited','120 mg/5 ml','Oral Suspension',35,'60 ml bottle',35),
('Aceta-PD','Biopharma Limited','80 mg/ml','Pediatric Drops',30,'30 ml bottle',30),
('Act','Ambee Pharmaceuticals PLC','120 mg/5 ml','Oral Suspension',35,'60 ml bottle',35),
('Act','Ambee Pharmaceuticals PLC','80 mg/ml','Pediatric Drops',12.31,'15 ml bottle',12.31),
('Analpain','Pharmadesh Laboratories Ltd','120 mg/5 ml','Oral Suspension',35,'60 ml bottle',35),
('Analpain','Pharmadesh Laboratories Ltd','80 mg/ml','Pediatric Drops',20,'15 ml bottle',20),
('Asta','Rephco Pharmaceuticals Ltd','120 mg/5 ml','Oral Suspension',35,'60 ml bottle',35),
('Atopen','Kemiko Pharmaceuticals Ltd','120 mg/5 ml','Oral Suspension',35,'60 ml bottle',35),
('Benalgin XR','Benham Pharmaceuticals Ltd','665 mg','Tablet (Extended Release)',2,'10 x 10 tablets',200),
('Centamol','Central Pharmaceuticals Ltd','120 mg/5 ml','Oral Suspension',35,'60 ml bottle',35),
('Cetam','Pacific Pharmaceuticals Ltd','120 mg/5 ml','Oral Suspension',35,'60 ml bottle',35),
('Cetol','Aztec Pharmaceuticals Ltd','120 mg/5 ml','Oral Suspension',35,'60 ml bottle',35),
('D-Cetamol','Decent Pharma Laboratories Ltd','120 mg/5 ml','Oral Suspension',35,'60 ml bottle',35),
('Dola','Millat Pharmaceuticals Ltd','120 mg/5 ml','Oral Suspension',35,'60 ml bottle',35),
('Enyl','Euro Pharma Ltd','120 mg/5 ml','Oral Suspension',35,'60 ml bottle',35),
('Enyl Extend','Euro Pharma Ltd','665 mg','Tablet (Extended Release)',2,'10 x 10 tablets',200),
('Fast','ACME Laboratories Ltd','120 mg/5 ml','Oral Suspension',35,'60 ml bottle',35),
('Fast','ACME Laboratories Ltd','80 mg/ml','Pediatric Drops',20,'15 ml bottle',20),
('Fast','ACME Laboratories Ltd','125 mg','Suppository',4.03,'2 x 5 suppositories',40.30),
('Fast','ACME Laboratories Ltd','250 mg','Suppository',5.03,'2 x 5 suppositories',50.30),
('Fast','ACME Laboratories Ltd','500 mg','Suppository',8.07,'2 x 5 suppositories',80.70),
('Fast One','ACME Laboratories Ltd','1000 mg','Tablet',2.25,'20 x 10 tablets',450),
('Fast XR','ACME Laboratories Ltd','665 mg','Tablet (Extended Release)',2,'10 x 10 tablets',200),
('Feva','Ad-din Pharmaceuticals Ltd','120 mg/5 ml','Oral Suspension',35,'60 ml bottle',35),
('Feva','Ad-din Pharmaceuticals Ltd','80 mg/ml','Pediatric Drops',20,'15 ml bottle',20),
('Feva One','Ad-din Pharmaceuticals Ltd','1000 mg','Tablet',2.25,'20 x 10 tablets',450),
('Feva Rapid (Actizorb)','Ad-din Pharmaceuticals Ltd','500 mg','Tablet',1.30,'20 x 10 tablets',260),
('Fevac','Orion Pharma Ltd','120 mg/5 ml','Oral Suspension',35,'60 ml bottle',35),
('Fevac Extend','Orion Pharma Ltd','665 mg','Tablet (Extended Release)',2,'12 x 10 tablets',240),
('G-Paracetamol','Gonoshasthaya Pharma Ltd','120 mg/5 ml','Syrup',15,'60 ml bottle',15),
('G-Paracetamol','Gonoshasthaya Pharma Ltd','120 mg/5 ml','Oral Suspension',25,'60 ml bottle',25),
('Hepa','Hudson Pharmaceuticals Ltd','120 mg/5 ml','Oral Suspension',35,'60 ml bottle',35),
('M-Pol','Modern Pharmaceuticals Ltd','120 mg/5 ml','Oral Suspension',35,'60 ml bottle',35),
('Momodol','Drug International Ltd','125 mg','Suppository',4,'6 x 5 suppositories',120),
('Momodol','Drug International Ltd','250 mg','Suppository',5,'6 x 5 suppositories',150),
('Momodol','Drug International Ltd','500 mg','Suppository',8,'5 x 5 suppositories',200),
('Napa','Beximco Pharmaceuticals PLC','80 mg/ml','Pediatric Drops',20,'15 ml bottle',20),
('Napa','Beximco Pharmaceuticals PLC','125 mg','Suppository',4,'4 x 5 suppositories',80),
('Napa','Beximco Pharmaceuticals PLC','250 mg','Suppository',5,'4 x 5 suppositories',100),
('Napa','Beximco Pharmaceuticals PLC','500 mg','Suppository',8,'4 x 5 suppositories',160),
('Napa','Beximco Pharmaceuticals PLC','10 mg/ml','IV Infusion',150,'100 ml bottle',150),
('Napa','Beximco Pharmaceuticals PLC','120 mg/5 ml','Syrup',35,'60 ml bottle',35),
('Napa Extend','Beximco Pharmaceuticals PLC','665 mg','Tablet (Extended Release)',2,'8 x 24 tablets',384),
('Napa One','Beximco Pharmaceuticals PLC','1000 mg','Tablet',2.25,'20 x 10 tablets',450),
('Napa Rapid','Beximco Pharmaceuticals PLC','500 mg','Tablet',1.30,'27 x 10 tablets',351),
('Reset','Incepta Pharmaceuticals Ltd','120 mg/5 ml','Oral Suspension',35,'60 ml bottle',35),
('Reset','Incepta Pharmaceuticals Ltd','80 mg/ml','Pediatric Drops',20,'15 ml bottle',20),
('Reset','Incepta Pharmaceuticals Ltd','10 mg/ml','IV Infusion',150,'100 ml bottle',150),
('Reset ER','Incepta Pharmaceuticals Ltd','665 mg','Tablet (Extended Release)',2,'10 x 15 tablets',300),
('Renova','Opsonin Pharma Ltd','120 mg/5 ml','Oral Suspension',35,'60 ml bottle',35),
('Renova','Opsonin Pharma Ltd','80 mg/ml','Pediatric Drops',20,'15 ml bottle',20),
('Renova','Opsonin Pharma Ltd','10 mg/ml','IV Infusion',138,'100 ml bottle',138),
('Renova','Opsonin Pharma Ltd','60 mg','Suppository',3.51,'2 x 5 suppositories',35.10),
('Renova','Opsonin Pharma Ltd','125 mg','Suppository',4.02,'2 x 5 suppositories',40.20),
('Renova','Opsonin Pharma Ltd','250 mg','Suppository',5.02,'2 x 5 suppositories',50.20),
('Renova','Opsonin Pharma Ltd','500 mg','Suppository',8.03,'2 x 5 suppositories',80.30),
('Renova','Opsonin Pharma Ltd','120 mg/5 ml','Syrup',35,'60 ml bottle',35),
('Renova Max','Opsonin Pharma Ltd','1000 mg','Tablet',2.25,'10 x 10 tablets',225),
('Renova XR','Opsonin Pharma Ltd','665 mg','Tablet (Extended Release)',2,'24 x 10 tablets',480),
('Reset','Incepta Pharmaceuticals Ltd','500 mg','Tablet',1.20,'30 x 10 tablets',360),
('SB-Opa','Sunman-Birdem Pharma Ltd','500 mg','Tablet',0.80,'100 tablets',80),
('Sinapol','The IBN SINA Pharmaceutical PLC','120 mg/5 ml','Oral Suspension',35,'60 ml bottle',35),
('Sinapol','The IBN SINA Pharmaceutical PLC','120 mg/5 ml','Syrup',50,'100 ml bottle',50),
('Tamen','Eskayef Pharmaceuticals Ltd','10 mg/ml','IV Infusion',150,'100 ml bottle',150),
('Tamen','Eskayef Pharmaceuticals Ltd','120 mg/5 ml','Syrup',35,'60 ml bottle',35),
('Tamen XR','Eskayef Pharmaceuticals Ltd','665 mg','Tablet (Extended Release)',2,'12 x 10 tablets',240),
('Tamino','NIPRO JMI Pharma Ltd','120 mg/5 ml','Oral Suspension',35,'60 ml bottle',35),
('Tamino ER','NIPRO JMI Pharma Ltd','665 mg','Tablet (Extended Release)',2,'10 x 10 tablets',200),
('Tandamol','Medicon Pharmaceuticals Ltd','120 mg/5 ml','Oral Suspension',35,'60 ml bottle',35),
('Temol','Team Pharmaceuticals Ltd','120 mg/5 ml','Oral Suspension',35,'60 ml bottle',35),
('Temol XR','Team Pharmaceuticals Ltd','665 mg','Tablet (Extended Release)',2,'12 x 10 tablets',240),
('Tempac','Hallmark Pharmaceuticals Ltd','120 mg/5 ml','Oral Suspension',35,'60 ml bottle',35),
('Tempol','Asiatic Laboratories Ltd','80 mg/ml','Pediatric Drops',12.31,'15 ml bottle',12.31),
('Tempol','Asiatic Laboratories Ltd','120 mg/5 ml','Oral Suspension',16.34,'60 ml bottle',16.34),
('Tydenol','Edruc Limited','120 mg/5 ml','Oral Suspension',35,'60 ml bottle',35),
('Xcel','Advanced Chemical Industries PLC','120 mg/5 ml','Syrup',35,'60 ml bottle',35),
('Xcel','Advanced Chemical Industries PLC','120 mg/5 ml','Oral Suspension',50,'100 ml bottle',50),
('Xcel','Advanced Chemical Industries PLC','80 mg/ml','Pediatric Drops',20,'15 ml bottle',20),
('Xcel ER','Advanced Chemical Industries PLC','665 mg','Tablet (Extended Release)',2,'12 x 10 tablets',240),
('Xpa','Aristopharma Ltd','120 mg/5 ml','Oral Suspension',35,'60 ml bottle',35),
('Xpa','Aristopharma Ltd','80 mg/ml','Pediatric Drops',20,'15 ml bottle',20),
('Xpa','Aristopharma Ltd','250 mg','Suppository',6,'4 x 5 suppositories',120),
('Xpa','Aristopharma Ltd','500 mg','Suppository',9,'4 x 5 suppositories',180),
('Xpa XR','Aristopharma Ltd','665 mg','Tablet (Extended Release)',2,'20 x 10 tablets',400),
('Zerin','Jayson Pharmaceutical Ltd','120 mg/5 ml','Oral Suspension',35,'60 ml bottle',35),
('Zerin','Jayson Pharmaceutical Ltd','80 mg/ml','Pediatric Drops',12.34,'15 ml bottle',12.34)
),
matched AS (
 SELECT mb.id, p.unit_price, p.pack_size, p.pack_amount
 FROM medicine_brands mb JOIN price_catalogue p
 ON lower(replace(replace(replace(trim(mb.brand_name_en),' ',''),'-',''),'500','')) =
    lower(replace(replace(replace(trim(p.brand),' ',''),'-',''),'500',''))
 AND lower(replace(replace(replace(replace(replace(replace(replace(replace(trim(mb.manufacturer_name_en),'the ',''),' limited',''),' ltd',''),' plc',''),'pharmaceuticals','pharma'),'pharmaceutical','pharma'),'laboratories','labs'),'.','')) =
    lower(replace(replace(replace(replace(replace(replace(replace(replace(trim(p.manufacturer),'the ',''),' limited',''),' ltd',''),' plc',''),'pharmaceuticals','pharma'),'pharmaceutical','pharma'),'laboratories','labs'),'.',''))
 AND trim(mb.strength)=p.strength
 AND (
   (lower(mb.dosage_form)=lower(p.form))
   OR (lower(mb.dosage_form) IN ('suspension','oral suspension') AND lower(p.form)='oral suspension')
   OR (lower(mb.dosage_form) IN ('pediatric drops','paediatric drops') AND lower(p.form)='pediatric drops')
   OR (lower(mb.dosage_form) IN ('xr tablet','tablet (extended release)') AND lower(p.form)='tablet (extended release)')
 )
 WHERE mb.medicine_id='gen-paracetamol'
   AND mb.verification_status='verified'
   AND (mb.price_amount IS NULL OR mb.price_amount='')
)
UPDATE medicine_brands
SET price_amount=(SELECT unit_price FROM matched WHERE matched.id=medicine_brands.id),
    currency='BDT',
    price_pack_size=(SELECT pack_size FROM matched WHERE matched.id=medicine_brands.id),
    price_pack_amount=(SELECT pack_amount FROM matched WHERE matched.id=medicine_brands.id),
    price_source='MedEx Bangladesh Paracetamol brand catalogue; exact brand/manufacturer/strength/form match; https://medex.com.bd/generics/860/paracetamol/brand-names',
    price_checked_at='2026-12-10',
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE id IN (SELECT id FROM matched);
INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
SELECT 'system-curation','add_medex_remaining_paracetamol_prices','medicine','gen-paracetamol',
 json_object('source','MedEx Bangladesh Paracetamol brand catalogue','checked_at','2026-12-10',
 'scope','verified Paracetamol products; exact brand/manufacturer/strength/form; only blank prices',
 'priced_verified_products',COUNT(*))
FROM medicine_brands
WHERE medicine_id='gen-paracetamol' AND verification_status='verified'
AND price_source='MedEx Bangladesh Paracetamol brand catalogue; exact brand/manufacturer/strength/form match; https://medex.com.bd/generics/860/paracetamol/brand-names';
