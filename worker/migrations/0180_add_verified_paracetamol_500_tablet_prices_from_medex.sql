-- 0180: populate sourced MRP and pack prices for exact verified Paracetamol 500 mg tablets.
-- Source: MedEx Bangladesh Paracetamol brand catalogue, checked 2026-12-10.
-- Match gate: same generic, verified status, 500 mg tablet, exact brand, normalized manufacturer.
-- Does not overwrite an existing price, change verification status, or touch other strengths/forms.
WITH price_catalogue(brand_name_en, manufacturer_source, unit_price, pack_size, pack_amount) AS (
VALUES
  ('Acep', 'Zenith Pharmaceuticals Ltd', 1.2, '20 x 10 tablets', 240),
  ('Aceta', 'Biopharma Limited', 1.2, '20 x 10 tablets', 240),
  ('Aceto', 'Reliance Pharmaceuticals Ltd', 1.2, '100 tablets', 120),
  ('Act', 'Ambee Pharmaceuticals PLC', 1.2, '25 x 10 tablets', 300),
  ('Adol', 'Union Pharmaceuticals Ltd', 1.2, '12 x 10 tablets', 144),
  ('Ampol', 'Al-Madina Pharmaceuticals Ltd', 0.8, '30 x 10 tablets', 240),
  ('Asta', 'Rephco Pharmaceuticals Ltd', 1.2, '250 tablets', 300),
  ('Atopen', 'Kemiko Pharmaceuticals Ltd', 0.8, '20 x 10 tablets', 160),
  ('Centamol', 'Central Pharmaceuticals Ltd', 1.2, '200 tablets', 240),
  ('Cetam', 'Pacific Pharmaceuticals Ltd', 1.2, '20 x 10 tablets', 240),
  ('Cetol', 'Aztec Pharmaceuticals Ltd', 1.2, '100 tablets', 120),
  ('Cpmol', 'Cosmo Pharma Laboratories Ltd', 0.8, '25 x 10 tablets', 200),
  ('D-Cetamol', 'Decent Pharma Laboratories Ltd', 1.2, '250 tablets', 300),
  ('Dola', 'Millat Pharmaceuticals Ltd', 1.2, '200 tablets', 240),
  ('Enyl', 'Euro Pharma Ltd', 1.2, '20 x 10 tablets', 240),
  ('Fap', 'Beacon Pharmaceuticals PLC', 0.7, '50 x 10 tablets', 350),
  ('Fast', 'ACME Laboratories Ltd', 1.2, '50 x 10 tablets', 600),
  ('Feva', 'Ad-din Pharmaceuticals Ltd', 1.2, '30 x 10 tablets', 360),
  ('Fevac', 'Orion Pharma Ltd', 1.2, '20 x 10 tablets', 240),
  ('Fevimol', 'Goodman Pharmaceuticals Ltd', 0.8, '10 x 10 tablets', 80),
  ('Fevnil-P', 'C2C Pharma Ltd', 1.2, '20 x 10 tablets', 240),
  ('Fibi', 'MST Pharma', 1.2, '200 tablets', 240),
  ('G-Paracetamol', 'Gonoshasthaya Pharma Ltd', 1, '10 x 10 tablets', 100),
  ('Hepa', 'Hudson Pharmaceuticals Ltd', 1.2, '500 tablets', 600),
  ('M-Pol', 'Modern Pharmaceuticals Ltd', 1.2, '200 tablets', 240),
  ('Napa', 'Beximco Pharmaceuticals PLC', 1.2, '51 x 10 tablets', 612),
  ('Neopara', 'Bristol Pharmaceuticals Ltd', 1.2, '100 tablets', 120),
  ('Nova', 'Cosmic Pharma Ltd', 1.2, '200 tablets', 240),
  ('Painil', 'Kumudini Pharma Ltd', 0.8, '50 x 10 tablets', 400),
  ('Pamix', 'Ziska Pharmaceuticals Ltd', 0.8, '20 x 10 tablets', 160),
  ('Panol', 'Virgo Pharmaceuticals Ltd', 1.2, '500 tablets', 600),
  ('Para', 'Amico Laboratories Ltd', 1.2, '200 tablets', 240),
  ('Paracetamol', 'Pristine Pharmaceuticals Ltd', 1.2, '20 x 10 tablets', 240),
  ('Paragesic', 'SMC Enterprise Ltd', 1.2, '10 x 10 tablets', 120),
  ('Parajor', 'Sharif Pharmaceuticals Ltd', 1.2, '20 x 10 tablets', 240),
  ('Paratop', 'Naafco Pharma PLC', 1.2, '20 x 10 tablets', 240),
  ('Paret', 'Oyster Pharmaceuticals Ltd', 1.2, '250 tablets', 300),
  ('Pol', 'Globe Pharmaceuticals Ltd', 1.2, '20 x 10 tablets', 240),
  ('Prefer', 'Marksman Pharmaceuticals Ltd', 1.2, '300 tablets', 360),
  ('Premol', 'Premier Pharmaceuticals Ltd', 1.2, '100 tablets', 120),
  ('Promel', 'Apollo Pharmaceutical Ltd', 1.2, '100 tablets', 120),
  ('Pyrac', 'Medimet Pharmaceuticals Ltd', 1.2, '200 tablets', 240),
  ('Pyralgin', 'Renata PLC', 1.2, '50 x 10 tablets', 600),
  ('Pyrex', 'Concord Pharmaceuticals Ltd', 0.8, '50 x 10 tablets', 400),
  ('Pyrexil', 'Veritas Pharmaceuticals Ltd', 1.2, '20 x 10 tablets', 240),
  ('Pyrin', 'Quality Pharmaceuticals Ltd', 1.2, '250 tablets', 300),
  ('Qcet', 'OSL Pharma Limited', 1.2, '25 x 10 tablets', 300),
  ('Reliv', 'Astra Biopharmaceuticals Ltd', 0.8, '10 x 10 tablets', 80),
  ('Remalgin', 'Reman Drug Laboratories Ltd', 1.2, '250 tablets', 300),
  ('Renova', 'Opsonin Pharma Ltd', 1.2, '25 x 10 tablets', 300),
  ('Reset', 'Incepta Pharmaceuticals Ltd', 1.2, '30 x 10 tablets', 360),
  ('SB-Opa', 'Sunman-Birdem Pharma Ltd', 0.8, '100 tablets', 80),
  ('Seridol', 'Sonear Laboratories Ltd', 1.2, '100 tablets', 120),
  ('Silpol', 'Silco Pharmaceutical Ltd', 1.2, '10 x 10 tablets', 120),
  ('Sinapol', 'The IBN SINA Pharmaceutical PLC', 1.2, '25 x 10 tablets', 300),
  ('Tamen', 'Eskayef Pharmaceuticals Ltd', 1.2, '20 x 10 tablets', 240),
  ('Tamino', 'NIPRO JMI Pharma Ltd', 1.2, '20 x 10 tablets', 240),
  ('Tandamol', 'Medicon Pharmaceuticals Ltd', 1.2, '30 x 10 tablets', 360),
  ('Temnor', 'Centeon Pharma Ltd', 0.8, '10 x 10 tablets', 80),
  ('Temol', 'Team Pharmaceuticals Ltd', 1.2, '20 x 10 tablets', 240),
  ('Tempac', 'Hallmark Pharmaceuticals Ltd', 1.2, '200 tablets', 240),
  ('Tempanil', 'Amulet Pharmaceuticals Ltd', 1.2, '250 tablets', 300),
  ('Tempil', 'Alco Pharma Ltd', 0.8, '20 x 10 tablets', 160),
  ('Tempol', 'Asiatic Laboratories Ltd', 0.8, '20 x 10 tablets', 160),
  ('Tydenol', 'Edruc Limited', 1.2, '200 tablets', 240),
  ('Windol', 'Army Pharma Limited', 1.2, '20 x 10 tablets', 240),
  ('Xcel', 'Advanced Chemical Industries PLC', 1.2, '50 x 10 tablets', 600),
  ('Xpa', 'Aristopharma Ltd', 1.2, '25 x 10 tablets', 300),
  ('Zerin', 'Jayson Pharmaceutical Ltd', 1.2, '50 x 10 tablets', 600)
)
UPDATE medicine_brands
SET
  price_amount = (SELECT p.unit_price FROM price_catalogue p
    WHERE lower(trim(medicine_brands.brand_name_en))=lower(trim(p.brand_name_en))
      AND lower(trim(replace(replace(replace(replace(medicine_brands.manufacturer_name_en,'the ',''),' plc.',''),' ltd.',''),' limited','')))
        = lower(trim(replace(replace(replace(replace(p.manufacturer_source,'the ',''),' plc.',''),' ltd.',''),' limited','')))),
  currency = 'BDT',
  price_pack_size = (SELECT p.pack_size FROM price_catalogue p
    WHERE lower(trim(medicine_brands.brand_name_en))=lower(trim(p.brand_name_en))
      AND lower(trim(replace(replace(replace(replace(medicine_brands.manufacturer_name_en,'the ',''),' plc.',''),' ltd.',''),' limited','')))
        = lower(trim(replace(replace(replace(replace(p.manufacturer_source,'the ',''),' plc.',''),' ltd.',''),' limited','')))),
  price_pack_amount = (SELECT p.pack_amount FROM price_catalogue p
    WHERE lower(trim(medicine_brands.brand_name_en))=lower(trim(p.brand_name_en))
      AND lower(trim(replace(replace(replace(replace(medicine_brands.manufacturer_name_en,'the ',''),' plc.',''),' ltd.',''),' limited','')))
        = lower(trim(replace(replace(replace(replace(p.manufacturer_source,'the ',''),' plc.',''),' ltd.',''),' limited','')))),
  price_source = 'MedEx Bangladesh Paracetamol brand catalogue; exact brand/manufacturer/500 mg tablet match; https://medex.com.bd/generics/860/paracetamol/brand-names',
  price_checked_at = '2026-12-10',
  updated_at = strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-paracetamol'
  AND verification_status='verified'
  AND strength='500 mg'
  AND lower(dosage_form)='tablet'
  AND (price_amount IS NULL OR price_amount='')
  AND EXISTS (
    SELECT 1 FROM price_catalogue p
    WHERE lower(trim(medicine_brands.brand_name_en))=lower(trim(p.brand_name_en))
      AND lower(trim(replace(replace(replace(replace(medicine_brands.manufacturer_name_en,'the ',''),' plc.',''),' ltd.',''),' limited','')))
        = lower(trim(replace(replace(replace(replace(p.manufacturer_source,'the ',''),' plc.',''),' ltd.',''),' limited','')))
  );

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
SELECT 'system-curation','add_medex_verified_paracetamol_500_tablet_prices','medicine','gen-paracetamol',
  json_object('source','MedEx Bangladesh Paracetamol brand catalogue',
    'checked_at','2026-12-10','eligible_catalogue_rows',69,
    'priced_verified_500mg_tablets',COUNT(*),
    'scope','exact brand + normalized manufacturer + 500 mg tablet; existing prices and pending records preserved')
FROM medicine_brands
WHERE medicine_id='gen-paracetamol' AND verification_status='verified'
  AND strength='500 mg' AND lower(dosage_form)='tablet'
  AND price_source='MedEx Bangladesh Paracetamol brand catalogue; exact brand/manufacturer/500 mg tablet match; https://medex.com.bd/generics/860/paracetamol/brand-names';
