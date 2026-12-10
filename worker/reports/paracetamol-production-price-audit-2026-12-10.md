# MediSondhan — Paracetamol Production Price Audit

- Audit run: [GitHub Actions #4](https://github.com/sjp-technologies/sjp-technologies.github.io/actions/runs/48566501495)
- Database: pinned Production Turso; read-only query; no data writes.
- Audit date: 2026-12-10
- Verified product rows: 1163
- Rows with complete price/source/pack: 8
- Rows missing price: 1155
- Unique brand/manufacturer/strength/form combinations missing price: 696
- Canonical generic verified records: 1163; distinct brand labels: 366
- Legacy generic records held pending review: 177 rows / 101 distinct brand labels (not included in verified price denominator).

## Missing-price roster

| Brand | Manufacturer | Strength | Form | Records |
|---|---|---:|---|---:|
| 2 A | Mystic Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 1 |
| 2 A | Mystic Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| 2 A A | Mystic Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| 2 A A | Mystic Pharmaceuticals Ltd. | 500 mg | Tablet | 2 |
| A-One | Apex Pharma Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| A-One XR | Apex Pharma Ltd. | 665 mg | Tablet (Extended Release) | 1 |
| A-One XR | Apex Pharma Ltd. | 665 mg | Xr Tablet | 2 |
| Ace | Square Pharmaceuticals PLC | 10 mg/ml | IV Infusion | 1 |
| Ace | Square Pharmaceuticals PLC | 120 mg/5 ml | Oral Suspension | 1 |
| Ace | Square Pharmaceuticals PLC, Pabna | 120 mg/5 ml | Suspension | 2 |
| Ace | Square Pharmaceuticals PLC | 120 mg/5 ml | Syrup | 1 |
| Ace | Square Pharmaceuticals PLC, Pabna | 120 mg/5 ml | Syrup | 2 |
| Ace | Square Pharmaceuticals PLC | 125 mg | Suppository | 1 |
| Ace | Square Pharmaceuticals PLC | 250 mg | Suppository | 1 |
| Ace | Square Pharmaceuticals PLC | 500 mg | Suppository | 1 |
| Ace | Square Formulations Ltd. | 500 mg | Tablet | 2 |
| Ace | Square Pharmaceuticals PLC, Gazipur | 500 mg | Tablet | 2 |
| Ace | Square Pharmaceuticals PLC, Pabna | 500 mg | Tablet | 2 |
| Ace | Square Pharmaceuticals PLC, Pabna | 80 mg/ml | Paediatric Drops | 2 |
| Ace | Square Pharmaceuticals PLC | 80 mg/ml | Pediatric Drops | 1 |
| Ace    125 | Square Pharmaceuticals PLC, Pabna | 125 mg | Suppository | 2 |
| Ace    250 | Square Pharmaceuticals PLC, Pabna | 250 mg | Suppository | 2 |
| Ace    500 | Square Pharmaceuticals PLC, Pabna | 500 mg | Suppository | 2 |
| Ace    60 | Square Pharmaceuticals PLC, Pabna | 60 mg | Suppository | 2 |
| Ace  DT  120 | Square Pharmaceuticals PLC, Pabna | 120 mg | Tablet | 2 |
| ACE ER | Square Pharmaceuticals PLC, Pabna | 665 mg | Xr Tablet | 2 |
| Ace IV Infusion | Square Pharmaceuticals PLC | 1 gm/100 ml | IV Infusion | 1 |
| Ace IV Infusion | Square Pharmaceuticals PLC, Gazipur | 1 gm/100 ml | IV Infusion | 2 |
| Ace Power | Square Pharmaceuticals PLC | 1000 mg | Tablet | 1 |
| Ace Power | Square Pharmaceuticals PLC, Pabna | 1000 mg | Tablet | 2 |
| Ace XR | Square Pharmaceuticals PLC | 665 mg | Tablet (Extended Release) | 1 |
| Ace XR | Square Pharmaceuticals PLC, Gazipur | 665 mg | Xr Tablet | 2 |
| ACE-Vet | Square Pharmaceuticals PLC | 2 gm | Bolus | 1 |
| Ace-Vet Bolus | Square Formulations Ltd. | 2 gm | Bolus | 1 |
| Acemol | Huqsons Laboratories Ltd. Suspened | 500 mg | Tablet | 1 |
| Acep | Zenith Pharmaceuticals Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Acep | Zenith Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| Acep | Zenith Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Acep | Zenith Pharmaceuticals Ltd. | 80 mg/ml | Paediatric Drops | 2 |
| Acep | Zenith Pharmaceuticals Ltd. | 80 mg/ml | Pediatric Drops | 1 |
| Aceta | Biopharma Limited | 120 mg/5 ml | Oral Suspension | 1 |
| Aceta | Biopharma Ltd. | 120 mg/5 ml | Suspension | 2 |
| Aceta | Biopharma Limited | 500 mg | Tablet | 1 |
| Aceta | Biopharma Limited | 80 mg/ml | Paediatric Drops | 1 |
| Aceta | Biopharma Ltd. | 80 mg/ml | Paediatric Drops | 2 |
| Aceta    500 | Biopharma Ltd. | 500 mg | Tablet | 2 |
| Aceta Extend | Biopharma Limited | 665 mg | Tablet (Extended Release) | 1 |
| Aceta Extend | Biopharma Ltd. | 665 mg | Xr Tablet | 2 |
| Aceta One | Biopharma Limited | 1000 mg | Tablet | 1 |
| Aceta Vet | Biopharma Limited | 2 gm | Bolus | 1 |
| Aceta-PD | Biopharma Limited | 80 mg/ml | Pediatric Drops | 1 |
| Acetamine | Hope Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Acetaminophen | Square Pharmaceuticals PLC, Gazipur | .5 gm/50 ml | IV Infusion | 2 |
| Aceto | Reliance Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Acetophane | Reliance Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 3 |
| Acitamol (Vet) | ACI Limited | 2 gm | Bolus | 1 |
| Act | Ambee Pharmaceuticals Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Act | Ambee Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| Act | Ambee Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Act | Ambee Pharmaceuticals Ltd. | 80 mg/ml | Paediatric Drops | 2 |
| Act | Ambee Pharmaceuticals Ltd. | 80 mg/ml | Pediatric Drops | 1 |
| Action XR | Albion Laboratories Ltd. | 665 mg | Tablet (Extended Release) | 1 |
| Actol | Somatec Pharmaceuticals Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Actol | Somatec Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| Actol | Somatec Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Adcet | Advent Pharma Ltd. | 2 gm | Bolus | 1 |
| Adol | Union Pharmaceuticals Ltd | 120 mg/5 ml | Oral Suspension | 1 |
| Adol | Union Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| Adol | Union Pharmaceuticals Ltd | 500 mg | Tablet | 1 |
| Adol | Union Pharmaceuticals Ltd. | 500 mg | Tablet | 2 |
| Adpara Bolus Vet | Adova Pharmaceuticals Ltd. | 2 gm | Bolus | 1 |
| Alkaparol | Alkad Laboratories | 120 mg/5 ml | Oral Suspension | 1 |
| Ampol | Al-Madina Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Ampol 500 | Al-Madina Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Ampol XR | Al-Madina Pharmaceuticals Ltd. | 665 mg | Tablet (Extended Release) | 1 |
| Ampol XR | Al-Madina Pharmaceuticals Ltd. | 665 mg | Xr Tablet | 2 |
| Ana | Cipla Ltd. | 120 mg/5 ml | Suspension | 3 |
| Ana | Cipla Ltd. | 500 mg | Tablet | 3 |
| Analpain | Pharmadesh Laboratories Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Analpain | Pharmadesh Laboratories Ltd. | 500 mg | Tablet | 1 |
| Analpain | Pharmadesh Laboratories Ltd. | 80 mg/ml | Pediatric Drops | 1 |
| Anamol | Maks Drug Limited | 120 mg/5 ml | Suspension | 1 |
| Anamol | Maks Drugs Ltd. | 120 mg/5 ml | Suspension | 2 |
| Anamol | Maks Drug Limited | 500 mg | Tablet | 1 |
| Anamol | Maks Drugs Ltd. | 500 mg | Tablet | 2 |
| Anapol | Pharmik Laboratories Ltd. | 120 mg/5 ml | Suspension | 3 |
| Anpyrel | Universal Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 1 |
| Anpyrel | Universal Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Antap | Ablation Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 1 |
| Antap | Ablation Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Antifever Bolus (Vet) | Al-Madina Pharmaceuticals Ltd. | 2 gm | Bolus | 1 |
| Antifever Powder (Vet) | Al-Madina Pharmaceuticals Ltd. | 50 gm/100 gm | Water Soluble Powder | 1 |
| Archi | Aexim Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 1 |
| Archi | Aexim Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Asmol | Sharif Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 3 |
| Asmol | Sharif Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Asta | Rephco Pharmaceuticals Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Asta | Rephco Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| Asta | Rephco Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Asta XR | Rephco Pharmaceuticals Ltd. | 665 mg | Tablet (Extended Release) | 1 |
| Asta XR | Rephco Pharmaceuticals Ltd. | 665 mg | Xr Tablet | 2 |
| Atopen | Kemiko Pharmaceuticals Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Atopen | Kemiko Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| Atopen | Kemiko Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Atopen Extend | Kemiko Pharmaceuticals Ltd. | 665 mg | Tablet (Extended Release) | 1 |
| Atopen Vet | Kemiko Pharmaceuticals Ltd. | 2 gm | Bolus | 1 |
| ATP | General Pharmaceuticals Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| ATP | General Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| ATP | General Pharmaceuticals Ltd. | 120 mg/5 ml | Syrup | 2 |
| ATP | General Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| ATP XR | General Pharmaceuticals Ltd. | 665 mg | Tablet (Extended Release) | 1 |
| ATP XR Tablet | General Pharmaceuticals Ltd. | 665 mg | Xr Tablet | 3 |
| Benalgin | Benham Pharmaceuticals Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Benalgin | Benham Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| Benalgin XR | Benham Pharmaceuticals Ltd. | 665 mg | Tablet (Extended Release) | 1 |
| Benalgin XR | Benham Pharmaceuticals Ltd. | 665 mg | Xr Tablet | 2 |
| Bepol | Bengal drugs Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Bepol | Bengal Drugs & Chemical Works Pharm. Ltd. | 120 mg/5 ml | Suspension | 2 |
| BK-Acephen | RRP Pharmaceutical (Veterinary) | 2 gm | Bolus | 1 |
| Bp Para | Bristol Pharma Ltd. | 500 mg | Tablet | 3 |
| Bt Mol | Bengal Techno Pharma Ltd. | 500 mg | Tablet | 1 |
| Centamol | Central Pharmaceuticals Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Centamol | Central Pharmaceutical Ltd. | 120 mg/5 ml | Suspension | 2 |
| Centamol | Central Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Centamol | Central Pharmaceutical Ltd. | 500 mg | Tablet | 2 |
| Ceta | Jalalabad Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Cetadol | Doctor's Chemicals Works Ltd. | 120 mg/5 ml | Suspension | 3 |
| Cetadol | Doctor's Chemicals Works Ltd. | 500 mg | Tablet | 3 |
| Cetajap | Jalalabad Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 1 |
| Cetajol | Jalpha Laboratories Ltd. | 120 mg/5 ml | Suspension | 1 |
| Cetajol | Jalpha Laboratories Ltd. | 500 mg | Tablet | 1 |
| Cetal | Supreme Pharmaceutical Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Cetal | Supreme Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| Cetal | Supreme Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Cetalgin | Synovia Pharma PLC. | 120 mg/5 ml | Syrup | 3 |
| Cetalgin | Synovia Pharma PLC. | 500 mg | Tablet | 3 |
| Cetam | Pacific Pharmaceuticals Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Cetam | Pacific Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| Cetam | Pacific Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Cetol | Aztec Pharmaceuticals Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Cetol | Aztec Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| Cetol | Aztec Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Comidol | Comilla Laboratories Ltd. | 500 mg | Tablet | 1 |
| Cpmol | Cosmo Pharma Laboratories Ltd. | 500 mg | Tablet | 1 |
| Crystamol | Crystal Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 1 |
| Crystamol | Crystal Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| D Cetamol | Decent Pharma Laboratories Ltd. | 120 mg/5 ml | Suspension | 2 |
| D Cetamol | Decent Pharma Laboratories Ltd. | 500 mg | Tablet | 2 |
| D-Cetamol | Decent Pharma Laboratories Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| D-Cetamol | Decent Pharma Laboratories Ltd. | 500 mg | Tablet | 1 |
| D-Paracetamol | Dolphin Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Depol | Desh Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 3 |
| Depol | Desh Pharmaceuticals Ltd. | 500 mg | Tablet | 4 |
| Depol Extended | Desh Pharmaceuticals Ltd. | 665 mg | Tablet (Extended Release) | 1 |
| Depyrin | Delta Pharma PLC. | 120 mg/5 ml | Suspension | 1 |
| Depyrin | Delta Pharma Limited | 120 mg/5 ml | Suspension | 2 |
| Depyrin | Delta Pharma PLC. | 500 mg | Tablet | 1 |
| Depyrin | Delta Pharma Limited | 500 mg | Tablet | 2 |
| Direct Compressible Paracetamo | Square Pharmaceuticals PLC, (Chemical Division) | 100 % | Raw Materials | 2 |
| Disprol | Reckitt & Benckiser Ltd. | 500 mg | Tablet | 1 |
| Disprol | Reckitt Benckiser Bangladesh Ltd. | 500 mg | Tablet | 2 |
| Dola | Millat Pharmaceuticals Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Dola | Millat Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| Dola | Millat Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Doliprance | Synovia Pharma PLC. | 250 mg | Suppository | 1 |
| Doliprance    250 | Synovia Pharma PLC. | 250 mg | Suppository | 2 |
| Doliprane | Synovia Pharma PLC. | 125 mg | Suppository | 1 |
| Doliprane    125 | Synovia Pharma PLC. | 125 mg | Suppository | 2 |
| Dolomol | Sunypun Pharmaceutical Ltd. | 120 mg/5 ml | Suspension | 1 |
| Duet-Regular | Silva Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 3 |
| Duet-Regular | Silva Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Ease | Orbit Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 1 |
| Ease | Avarox Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| Ease | Avarox Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Ease    500 | Avarox Pharmaceuticals Ltd. | 500 mg | Tablet | 2 |
| Eco | Save Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Eco Extend | Save Pharmaceuticals Ltd. | 665 mg | Er Tablet | 1 |
| Enyl | Euro Pharma Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Enyl | Euro Pharma Ltd. | 120 mg/5 ml | Suspension | 2 |
| Enyl | Euro Pharma Ltd. | 500 mg | Tablet | 1 |
| Enyl    500 | Euro Pharma Ltd. | 500 mg | Tablet | 2 |
| Enyl Extend | Euro Pharma Ltd. | 665 mg | Tablet (Extended Release) | 1 |
| Enyl Extend Tablet | Euro Pharma Ltd. | 665 mg | Xr Tablet | 3 |
| Ero-pa (Vet) | Super Power Pharmaceuticals Ltd. | 2 gm | Bolus | 1 |
| Exceta | Beacon Pharmaceuticals PLC | 665 mg | Xr Tablet | 3 |
| Fap    500 | Beacon Pharmaceuticals PLC | 500 mg | Tablet | 2 |
| Fast | The ACME Laboratories Ltd. | 120 mg/5 ml | Suspension | 2 |
| Fast | The ACME Laboratories Ltd. | 120 mg/5 ml | Syrup | 2 |
| Fast | The ACME Laboratories Ltd. | 2 gm | Bolus | 1 |
| Fast | The ACME Laboratories Ltd. | 500 mg | Tablet | 2 |
| Fast | The ACME Laboratories Ltd. | 80 mg/ml | Paediatric Drops | 2 |
| Fast    125 | The ACME Laboratories Ltd. | 125 mg | Suppository | 2 |
| Fast    250 | The ACME Laboratories Ltd. | 250 mg | Suppository | 2 |
| Fast    500 | The ACME Laboratories Ltd. | 500 mg | Suppository | 2 |
| Fast One | The ACME Laboratories Ltd. | 1000 mg | Tablet | 3 |
| Fast XR | The ACME Laboratories Ltd. | 665 mg | Tablet (Extended Release) | 1 |
| Fast XR | The ACME Laboratories Ltd. | 665 mg | Xr Tablet | 2 |
| Fast-Vet WSP | The ACME Laboratories Ltd. | 50 gm/100 gm | Water Soluble Powder | 1 |
| Fea | Navana Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 3 |
| Fea | Navana Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| FEA | Navana Pharmaceuticals Ltd. | 665 mg | Xr Tablet | 1 |
| FEA XR | Navana Pharmaceuticals Ltd. | 665 mg | Xr Tablet | 2 |
| Fendol | Janasheba Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 1 |
| Fendol | Janasheba Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Fep-Junior | Beacon Pharmaceuticals PLC | 120 mg | Tablet | 3 |
| Feva | Ad-din Pharmaceuticals Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Feva | Ad-din Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| Feva | Ad-din Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Feva | Ad-din Pharmaceuticals Ltd. | 80 mg/ml | Paediatric Drops | 2 |
| Feva | Ad-din Pharmaceuticals Ltd. | 80 mg/ml | Pediatric Drops | 1 |
| Feva 125 | Ad-din Pharmaceuticals Ltd. | 125 mg | Suppository | 3 |
| Feva 250 | Ad-din Pharmaceuticals Ltd. | 250 mg | Suppository | 3 |
| Feva Extand | Ad-din Pharmaceuticals Ltd. | 665 mg | Tablet (Extended Release) | 1 |
| Feva One | Ad-din Pharmaceuticals Ltd. | 1000 mg | Tablet | 1 |
| Feva Rapid (Actizorb) | Ad-din Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Fevac | Orion Pharma Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Fevac | Orion Pharma Ltd. | 120 mg/5 ml | Suspension | 2 |
| Fevac | Orion Pharma Ltd. | 500 mg | Tablet | 3 |
| Fevac Extend | Orion Pharma Ltd. | 665 mg | Tablet (Extended Release) | 1 |
| Fevac IV Infusion | Orion Infusion Ltd. | 1 gm/100 ml | IV Infusion | 3 |
| Fevac Pediatric Drop | Orion Pharma Ltd. | 80 mg/ml | Paediatric Drops | 3 |
| Feverol | Bios Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Fevimol | Goodman Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Fevimol 500 | Goodman Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Fevimol 500 | Goodman Pharmaceuticals Ltd | 500 mg | Tablet | 2 |
| Fevnil-P | C2C Pharma Limited | 500 mg | Tablet | 1 |
| Fevnil-P Tablet | C2C Pharma Limited | 500 mg | Tablet | 1 |
| Fevrex | Novus Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 3 |
| Fevrex | Novus Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Fevrex    500 | Novus Pharmaceuticals Ltd. | 500 mg | Tablet | 2 |
| Fevrigesic | Tropical Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 1 |
| Fibi | MST Pharma and Healthcare Ltd. | 120 mg/5 ml | Suspension | 3 |
| Fibi | MST Pharma | 500 mg | Tablet | 1 |
| Fibi | MST Pharma and Healthcare Ltd. | 500 mg | Tablet | 2 |
| Fibi-XR | MST Pharma and Healthcare Ltd. | 665 mg | Xr Tablet | 3 |
| Fitamol | Synovia Pharma PLC. | 120 mg/5 ml | Suspension | 3 |
| Fitamol | Synovia Pharma PLC. | 500 mg | Tablet | 3 |
| G Paracetamol | Gonoshasthaya Pharmaceuticals Ltd. | 500 mg | Tablet | 2 |
| G-Paracetamol | Gonoshasthaya Pharma Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| G-Paracetamol | Gonoshasthaya Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| G-Paracetamol | Gonoshasthaya Pharma Ltd. | 120 mg/5 ml | Syrup | 1 |
| G-Paracetamol | Gonoshasthaya Pharma Ltd. | 500 mg | Tablet | 1 |
| Gesic | Popular Pharmaceuticals PLC | 10 mg/ml | IV Infusion | 1 |
| Gesic | Popular Pharmaceuticals PLC | 120 mg/5 ml | Suspension | 1 |
| Gesic | Popular Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| Gesic | Popular Pharmaceuticals PLC | 500 mg | Tablet | 1 |
| Gesic | Popular Pharmaceuticals Ltd. | 500 mg | Tablet | 2 |
| Gesic | Popular Pharmaceuticals PLC | 80 mg/ml | Paediatric Drops | 1 |
| Gesic | Popular Pharmaceuticals Ltd. | 80 mg/ml | Paediatric Drops | 2 |
| GESIC | Popular Infusions Ltd. | 1 gm/100 ml | IV Infusion | 1 |
| Gesic IV Infusion | Popular Pharmaceuticals PLC | 1 gm/100 ml | IV Infusion | 1 |
| Gesic IV Infusion | Popular Pharmaceuticals Ltd. | 1 gm/100 ml | IV Infusion | 2 |
| Gesic Vet | Popular Pharmaceuticals PLC | 2 gm | Bolus | 1 |
| Getamol | Greenland Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Globe'S Paracetamol | Globe Laboratories (Pvt.) Ltd. | 500 mg | Tablet | 1 |
| Hepa | Hudson Pharmaceuticals Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Hepa | Hudson Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| Hepa | Hudson Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Hipa | Rasa Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Inopa | Innova Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 1 |
| Inopa | Innova Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Ispha | Globex Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 3 |
| Ispha | Globex Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Japamol | Dr. Jalil's Pharma (Pvt) Ltd. | 500 mg | Tablet | 1 |
| Kap | Kafma Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 1 |
| Kap | Kafma Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Lapain | Bikalpa Friends Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 1 |
| Lapain | Bikalpa Friends Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Longpara | The IBN SINA Pharmaceutical PLC | 665 mg | Tablet (Extended Release) | 1 |
| Longpara | Ibn Sina Pharmaceutical Ind. Ltd. | 665 mg | Xr Tablet | 2 |
| M-Pol | Modern Pharmaceuticals Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| M-Pol | Modern Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| M-Pol | Modern Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Mapol | Mafnaz Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 1 |
| Mapol | Mafnaz Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Micetamol | Microbe Laboratories Ltd. | 120 mg/5 ml | Suspension | 1 |
| Micetamol | Microbe Laboratories Ltd. | 500 mg | Tablet | 1 |
| Momentol | Pharmaco International Ltd. | 500 mg | Tablet | 1 |
| Momodol | Drug International Ltd. | 125 mg | Suppository | 1 |
| Momodol | Drug International Ltd. | 250 mg | Suppository | 1 |
| Momodol | Drug International Ltd. | 500 mg | Suppository | 1 |
| Momodol 125 Suppository | Drug International Ltd. | 250 mg | Suppository | 1 |
| Momodol 500 Suppository | Drug International Ltd. | 500 mg | Suppository | 1 |
| Momodol XR | Drug International Ltd. | 665 mg | Tablet (Extended Release) | 1 |
| Napa | Beximco Pharmaceuticals Ltd. | 10 mg/ml | IV Infusion | 1 |
| Napa | Beximco Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| Napa | Beximco Pharmaceuticals Ltd. | 120 mg/5 ml | Syrup | 3 |
| Napa | Beximco Pharmaceuticals Ltd. | 125 mg | Suppository | 1 |
| Napa | Beximco Pharmaceuticals Ltd. | 250 mg | Suppository | 1 |
| Napa | Beximco Pharmaceuticals Ltd. | 500 mg | Suppository | 1 |
| Napa | Beximco Pharmaceuticals Ltd. | 500 mg | Tablet | 2 |
| Napa | Beximco Pharmaceuticals Ltd. | 60 mg | Suppository | 1 |
| Napa | Beximco Pharmaceuticals Ltd. | 80 mg/ml | Paediatric Drops | 2 |
| Napa | Beximco Pharmaceuticals Ltd. | 80 mg/ml | Pediatric Drops | 1 |
| Napa    125 | Beximco Pharmaceuticals Ltd. | 125 mg | Suppository | 2 |
| Napa    250 | Beximco Pharmaceuticals Ltd. | 250 mg | Suppository | 2 |
| Napa    500 | Beximco Pharmaceuticals Ltd. | 500 mg | Suppository | 2 |
| Napa    60 | Beximco Pharmaceuticals Ltd. | 60 mg | Suppository | 2 |
| Napa  DT | Beximco Pharmaceuticals Ltd. | 500 mg | Tablet | 2 |
| Napa Extend | Beximco Pharmaceuticals Ltd. | 665 mg | Tablet (Extended Release) | 1 |
| Napa Extend | Beximco Pharmaceuticals Ltd. | 665 mg | Xr Tablet | 2 |
| Napa Extend | Beximco Pharmaceuticals Ltd., Kaliakoir | 665 mg | Xr Tablet | 2 |
| Napa IV | Beximco Pharmaceuticals Ltd. | 1 gm/100 ml | IV Infusion | 1 |
| Napa IV | Beximco Pharmaceuticals Ltd., Kaliakoir | 1 gm/100 ml | IV Infusion | 2 |
| Napa Meltab | Beximco Pharmaceuticals Ltd. | 160 mg | Mouth Dissolving Tablet | 3 |
| Napa One | Beximco Pharmaceuticals Ltd. | 1000 mg | Tablet | 3 |
| Napa Rapid | Beximco Pharmaceuticals Ltd. | 500 mg | Rapid Tablet | 2 |
| Napa Rapid | Beximco Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Nebs | Ethical Drug Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Nebs | Ethical Drug Ltd. | 120 mg/5 ml | Suspension | 2 |
| Nebs | Ethical Drug Ltd. | 500 mg | Tablet | 3 |
| Neopara | Bristol Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| New Tamol Vet | Newtec Pharmaceuticals Ltd. | 2 gm | Bolus | 1 |
| New Tamol Vet | Newtec Pharmaceuticals Ltd. | 50 gm/100 gm | Water Soluble Powder | 1 |
| Nipa | Nipa Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 3 |
| Nipa | Nipa Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Nipa | Nipa Pharmaceuticals Ltd. | 80 mg/ml | Paediatric Drops | 3 |
| Nofeva | Labaid Pharma Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Nofeva | Labaid Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| Nor Extend | Novelta Bestway Pharmaceuticals Ltd. | 665 mg | Xr Tablet | 1 |
| Notem | Standard Laboratories Ltd. | 120 mg/5 ml | Suspension | 3 |
| Notem | Standard Laboratories Ltd. | 500 mg | Tablet | 1 |
| Nova | Cosmic Pharma Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Nova | Cosmic Pharma Ltd. | 120 mg/5 ml | Suspension | 2 |
| Nova | Cosmic Pharma Ltd. | 500 mg | Tablet | 3 |
| Nova XR | Cosmic Pharma Ltd. | 665 mg | Xr Tablet | 1 |
| Noval | United Laboratories Ltd. | 120 mg/5 ml | Suspension | 1 |
| Noval | United Laboratories Ltd. | 500 mg | Tablet | 1 |
| Nuceta | FnF Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| One-Aceta Bolus (Vet) | One Pharma Ltd. | 2 gm | Bolus | 1 |
| P-Mol | Momtaz Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 3 |
| P-Tamolvet | Navana Pharmaceuticals Ltd. | 2 gm | Bolus | 1 |
| Pafeno | Dolphin Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 1 |
| Painil | Kumudini Pharma Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Painil | Kumudini Pharma Ltd. | 500 mg | Tablet | 3 |
| Pam | Everest Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 3 |
| PAM | Everest Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Pamix | Ziska Pharmaceuticals Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Pana | Skylab Ltd. | 500 mg | Tablet | 1 |
| Panacit | Dider Pharma Ltd., | 500 mg | Tablet | 3 |
| Panalgex | Eastern Drug Co. (Pvt.) Ltd. | 120 mg/5 ml | Suspension | 1 |
| Panalgex | Eastern Drug Co. (Pvt.) Ltd. | 500 mg | Tablet | 1 |
| Panalgin | S. N. Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Panata | North Bengal Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 1 |
| Panata | North Bengal Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Panil | Kumudini Pharma Ltd. | 120 mg/5 ml | Suspension | 3 |
| Panol | Virgo Pharmaceuticals Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Panol | Virgo Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| Panol | Virgo Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Para | Amico Laboratories Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Para | Amico Laboratories Ltd. | 120 mg/5 ml | Suspension | 2 |
| Para | Amico Laboratories Ltd. | 500 mg | Tablet | 3 |
| Para | Amico Laboratories Ltd. | 80 mg/ml | Pediatric Drops | 1 |
| Para C | Chemist Laboratories Ltd. | 120 mg/5 ml | Suspension | 2 |
| Para C | Chemist Laboratories Ltd. | 500 mg | Tablet | 2 |
| Para S | Amico Laboratories Ltd. | 80 mg/ml | Paediatric Drops | 2 |
| Para-AL | Albion Laboratories Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Para-AL | Albion Laboratories Ltd. | 120 mg/5 ml | Suspension | 2 |
| Para-AL Vet | Albion Laboratories Ltd. | 2 gm | Bolus | 1 |
| Para-C | Chemist Laboratories Ltd. | 2 gm | Bolus | 1 |
| Para-C Powder Vet | Chemist Laboratories Ltd. | 50 gm/100 gm | Water Soluble Powder | 1 |
| Para-Power | Rampart-Power Bangladesh Ltd. | 2 gm | Bolus | 1 |
| Paracetamol | Delta Chemicals Ltd. | 100 % | Raw Materials | 1 |
| Paracetamol | Gonoshasthaya Basic Chemical Ltd. | 100 % | Raw Materials | 1 |
| Paracetamol | Nip Chemicals And Pharmaceuticals Ltd. | 100 % | Raw Materials | 1 |
| Paracetamol | Pharmatek Chemicals Ltd. | 100 % | Raw Materials | 1 |
| Paracetamol | Square Pharmaceuticals PLC, (Chemical Division) | 100 % | Raw Materials | 1 |
| Paracetamol | Albert David (BD) Limited | 120 mg/5 ml | Suspension | 1 |
| Paracetamol | EDCL (Dhaka) | 120 mg/5 ml | Suspension | 2 |
| Paracetamol | Novatek Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| Paracetamol | EDCL (Dhaka) | 120 mg/5 ml | Syrup | 2 |
| Paracetamol | Bridge Pharmaceuticals Ltd. | 2 gm | Bolus | 1 |
| Paracetamol | Pristine Pharmaceuticals | 500 mg | Tablet | 1 |
| Paracetamol | Bengal Drugs & Chemical Works Pharm. Ltd. | 500 mg | Tablet | 2 |
| Paracetamol | EDCL (Bogra) | 500 mg | Tablet | 2 |
| Paracetamol | EDCL (Dhaka) | 500 mg | Tablet | 2 |
| Paracetamol | Monicopharma Limited | 500 mg | Tablet | 2 |
| Paracetamol | Pharmacil Ltd. | 500 mg | Tablet | 2 |
| Paracetamol | Pharmik Laboratories Ltd. | 500 mg | Tablet | 2 |
| Paracetamol | Ziska Pharmaceuticals Ltd. | 500 mg | Tablet | 2 |
| Paracetamol 500 | Pristine Pharmaceuticals | 500 mg | Tablet | 3 |
| Paracetamol Bulk | World API Chemical Industry Ltd. | 100 % | Raw Materials | 2 |
| Paracetamol DS | Albion Laboratories Ltd. | 1000 mg | Tablet | 3 |
| PARACETAMOL RAPID | Albion Laboratories Ltd. | 500 mg | Tablet | 1 |
| Paracetamol SL | Standard Laboratories Ltd. | 500 mg | Tablet | 2 |
| Paracetamol Vet | Icon Pharmaceuticals | 2 gm | Bolus | 1 |
| Paracetamol XR | Albion Specialized Pharma Limited | 665 mg | Xr Tablet | 1 |
| Paracimed | MedRx Life Science Ltd. | 2 gm | Bolus | 1 |
| Paracitol | KDH Laboratories Ltd. | 500 mg | Tablet | 1 |
| Paraciv | Beacon Pharmaceuticals PLC | 10 mg/ml | IV Infusion | 1 |
| Paraciv IV | Beacon Pharmaceuticals PLC | 1 gm/100 ml | IV Infusion | 3 |
| Paradil | Biogen Pharmaceuticals Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Paradil | Biogen Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| Paradil | Biogen Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Paradil Vet | Biogen Pharmaceuticals Ltd. | 2 gm | Bolus | 1 |
| Paradon | Healthcare Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Parafol | United Pharmaceuticals Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Parafol | United Chemicals & Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| Parafol | United Chemicals & Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Paragesic | SMC Enterprise Ltd | 500 mg | Tablet | 1 |
| Paragesic | SMC Enterprise Limited | 500 mg | Tablet | 2 |
| Parajor | Sharif Pharmaceuticals Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Parajor | Sharif Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Parajor XR | Sharif Pharmaceuticals Ltd. | 665 mg | Tablet (Extended Release) | 1 |
| Paramark | Hallmark Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Paramex | National Laboratories Ltd. | 120 mg/5 ml | Suspension | 3 |
| Paramex | National Laboratories Ltd. | 500 mg | Tablet | 3 |
| Paramol | Seema Pharmaceuticals Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Paramol | Indo-Bangla Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| Paramol | Seema Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Paramol 500 | Indo-Bangla Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Paranaaf | Naafco Pharma PLC | 120 mg/5 ml | Suspension | 1 |
| Paranaaf | Naafco Pharma Ltd. | 120 mg/5 ml | Suspension | 2 |
| Parapyrol | GlaxoSmithKline Bangladesh Ltd. | 120 mg/5 ml | Suspension | 1 |
| Parapyrol | GlaxoSmithKline Bangladesh Ltd. | 500 mg | Tablet | 1 |
| Parasic XR | Physic pharmaceuticals ltd. | 665 mg | Tablet (Extended Release) | 1 |
| Parasic XR | Physic Pharmaceuticals Ltd., | 665 mg | Xr Tablet | 2 |
| Parasin | Zaman Pharmaceutical Ltd, | 500 mg | Tablet | 1 |
| Paratam 500 Tablet | Albion Specialized Pharma Limited | 500 mg | Tablet | 1 |
| Paratam Extend | Albion Laboratories Ltd. | 665 mg | Tablet (Extended Release) | 1 |
| Paratam One Tablet | Albion Specialized Pharma Limited | 1000 mg | Tablet | 1 |
| Paratam Rapid Tablet | Albion Specialized Pharma Limited | 500 mg | Rapid Tablet | 1 |
| Paratem | Theraputics (BD) Ltd. | 120 mg/5 ml | Suspension | 1 |
| Paratem | Theraputics (BD) Ltd. | 500 mg | Tablet | 1 |
| Paravet | FnF Pharmaceuticals Ltd. | 2 gm | Bolus | 1 |
| Paravion-Vet Powder | Vion Pharmaceuticals (Veterinary) | 50 gm/100 gm | Water Soluble Powder | 1 |
| Paraxia | Pharmasia Ltd. | 120 mg/5 ml | Suspension | 3 |
| Paraxia | Pharmasia Ltd. | 500 mg | Tablet | 3 |
| Paraxia | Pharmasia Ltd. | 80 mg/ml | Paediatric Drops | 3 |
| Paret | Oyster Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Parondol | Rex Pharma | 120 mg/5 ml | Suspension | 1 |
| PCM 500 | Today Pharma Ltd. | 500 mg | Tablet | 1 |
| PCM ER Tab | Today Pharma Ltd. | 665 mg | Er Tablet | 1 |
| Peace | Novo Healthcare and Pharma Ltd. | 500 mg | Tablet | 3 |
| Pedicit | Unique Pharmaceutical Ltd. | 120 mg/5 ml | Suspension | 3 |
| Pedicit | Unique Pharmaceutical Ltd. | 500 mg | Tablet | 3 |
| Peraset (Vet) | Leader Pharmaceuticals Limited | 2 gm | Bolus | 1 |
| PIE Suspension | Alkad Laboratories | 120 mg/5 ml | Suspension | 3 |
| PM | Reliance Pharmaceuticals Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Pol | Globe Pharmaceuticals Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Pol | Globe Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Pol Extend | Globe Pharmaceuticals Ltd. | 665 mg | Er Tablet | 1 |
| Pol Forte 1 gm | Globe Pharmaceuticals Ltd. | 1000 mg | Tablet | 3 |
| POL Suspension | Globe Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 3 |
| Pol Vet Bolus | Globe Pharmaceuticals Ltd. | 2 gm | Bolus | 1 |
| Prefer | Marksman Pharmaceuticals Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Prefer | Marksman Pharmaceutical Ltd. | 120 mg/5 ml | Suspension | 2 |
| Prefer | Marksman Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Prefer    500 | Marksman Pharmaceutical Ltd. | 500 mg | Tablet | 2 |
| Premol | Premier Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 3 |
| Premol | Premier Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Promel | Apollo Pharmaceutical Laboratories Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Promel | Apollo Pharmaceutical Laboratories Ltd. | 120 mg/5 ml | Suspension | 2 |
| Promel | Apollo Pharmaceutical Laboratories Ltd. | 500 mg | Tablet | 3 |
| Promel Extend | Apollo Pharmaceutical Laboratories Ltd. | 665 mg | Xr Tablet | 3 |
| Pronap 500 mg | Promixco Pharmaceutical Ltd. | 500 mg | Tablet | 1 |
| Pyrac | Medimet Pharmaceuticals Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Pyrac | Medimet Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| Pyrac | Medimet Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Pyralgin | Renata PLC | 120 mg/5 ml | Oral Suspension | 1 |
| Pyralgin | Renata Limited | 120 mg/5 ml | Suspension | 2 |
| Pyralgin | Renata PLC | 2 gm | Bolus | 1 |
| Pyralgin | Renata PLC | 500 mg | Tablet | 1 |
| Pyralgin | Renata Limited | 500 mg | Tablet | 2 |
| Pyralgin | Renata Ltd., Bhaluka | 500 mg | Tablet | 2 |
| Pyralgin | Renata PLC | 665 mg | Xr Tablet | 1 |
| Pyralgin (Vet) | Renata PLC | 50 gm/100 gm | Water Soluble Powder | 1 |
| Pyralgin ER | Renata Limited | 665 mg | Xr Tablet | 2 |
| Pyramol | Peoples Pharma Ltd. | 120 mg/5 ml | Suspension | 3 |
| Pyramol | Peoples Pharma Ltd. | 500 mg | Tablet | 3 |
| Pyrenol XR | Delta Pharma PLC. | 665 mg | Tablet (Extended Release) | 1 |
| Pyrenol XR | Delta Pharma Limited | 665 mg | Xr Tablet | 2 |
| Pyresin | Novelta Bestway Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Pyrex | Concord Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Pyrex Tablet | Concord Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Pyrex XR | Concord Pharmaceuticals Ltd. | 665 mg | Tablet (Extended Release) | 1 |
| Pyrex XR | Concord Pharmaceuticals Ltd. | 665 mg | Xr Tablet | 2 |
| Pyrexil | Veritas Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Pyrexil Extend | Veritas Pharmaceuticals Ltd. | 665 mg | Tablet (Extended Release) | 1 |
| Pyrexil Extend | Veritas Pharmaceuticals Ltd. | 665 mg | Xr Tablet | 2 |
| Pyrin | Quality Pharmaceuticals (Pvt) Ltd. | 120 mg/5 ml | Suspension | 3 |
| Pyrin | Quality Pharmaceuticals (Pvt) Ltd. | 500 mg | Tablet | 3 |
| Pyroba | Gentry Pharmaceuticals Ltd. | 2 gm | Bolus | 1 |
| Pyrovet Bolus | Techno Drugs Ltd. | 2 gm | Bolus | 1 |
| Qcet | OSL Pharma Limited | 120 mg/5 ml | Oral Suspension | 1 |
| Qcet | OSL Pharma Limited | 120 mg/5 ml | Syrup | 1 |
| Qcet | OSL Pharma Limited | 500 mg | Tablet | 1 |
| Qcet | OSL Pharma Limited | 80 mg/ml | Pediatric Drops | 1 |
| Qcet 250 mg | OSL Pharma Limited | 250 mg | Suppository | 1 |
| Qcet 250 mg | OSL Pharma Ltd. | 250 mg | Suppository | 2 |
| Qcet 500 | OSL Pharma Ltd. | 500 mg | Suppository | 2 |
| Qcet 500 | OSL Pharma Limited | 500 mg | Tablet | 1 |
| Qcet 500 | OSL Pharma Ltd. | 500 mg | Tablet | 2 |
| QCET 60 | OSL Pharma Limited | 60 mg | Suppository | 1 |
| QCET 60 | OSL Pharma Ltd. | 60 mg | Suppository | 2 |
| Qcet Syrup | OSL Pharma Limited | 120 mg/5 ml | Syrup | 1 |
| Qcet Syrup | OSL Pharma Ltd. | 120 mg/5 ml | Syrup | 2 |
| Qcet XR | OSL Pharma Limited | 665 mg | Tablet (Extended Release) | 1 |
| QECT 12G mg | OSL Pharma Limited | 125 mg | Suppository | 1 |
| QECT 12G mg | OSL Pharma Ltd. | 125 mg | Suppository | 2 |
| Quick | Oasis Laboratories Ltd. | 120 mg/5 ml | Suspension | 1 |
| Quick | Oasis Laboratories Ltd. | 500 mg | Tablet | 1 |
| Rapipro 500 | MSF Pharmaceuticals Ltd., | 500 mg | Tablet | 3 |
| Reliv | Astra Biopharmaceuticals Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Reliv | Astra Biopharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| Reliv | Astra Biopharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Remalgin | Reman Drug Laboratories Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Remalgin | Reman Drug Laboratories Ltd. | 120 mg/5 ml | Suspension | 2 |
| Remalgin | Reman Drug Laboratories Ltd. | 500 mg | Tablet | 3 |
| Remedy (Vet) | Bengal Remedies Ltd. | 2 gm | Bolus | 1 |
| Remol | Doctor Tims Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 3 |
| Remol | Doctor Tims Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Renova | Opsonin Pharma Ltd. | 10 mg/ml | IV Infusion | 1 |
| Renova | Opsonin Pharma Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Renova | Opsonin Pharma Limited | 120 mg/5 ml | Suspension | 2 |
| Renova | Opsonin Pharma Ltd. | 120 mg/5 ml | Syrup | 1 |
| Renova | Opsonin Pharma Limited | 120 mg/5 ml | Syrup | 2 |
| Renova | Opsonin Pharma Ltd. | 125 mg | Suppository | 1 |
| Renova | Opsonin Pharma Ltd. | 250 mg | Suppository | 1 |
| Renova | Opsonin Pharma Ltd. | 500 mg | Suppository | 1 |
| Renova | Opsonin Pharma Ltd. | 60 mg | Suppository | 1 |
| Renova | Opsonin Pharma Ltd. | 665 mg | Xr Tablet | 1 |
| Renova | Opsonin Pharma Limited | 80 mg/ml | Paediatric Drops | 2 |
| Renova | Opsonin Pharma Ltd. | 80 mg/ml | Pediatric Drops | 1 |
| Renova    125 | Opsonin Pharma Limited | 125 mg | Suppository | 2 |
| Renova    250 | Opsonin Pharma Limited | 250 mg | Suppository | 2 |
| Renova    500 | Opsonin Pharma Limited | 500 mg | Suppository | 2 |
| Renova    500 | Opsonin Pharma Limited | 500 mg | Tablet | 2 |
| Renova 60 mg | Opsonin Pharma Limited | 60 mg | Suppository | 2 |
| Renova IV | Opsonin Pharma Ltd. | 1 gm/100 ml | IV Infusion | 1 |
| Renova IV | Opsonin Pharma Limited | 1 gm/100 ml | IV Infusion | 2 |
| Renova Max | Opsonin Pharma Ltd. | 1000 mg | Tablet | 1 |
| Renova Max | Opsonin Pharma Limited | 1000 mg | Tablet | 2 |
| Renova XR | Opsonin Pharma Ltd. | 665 mg | Tablet (Extended Release) | 1 |
| Renova XR | Opsonin Pharma Limited | 665 mg | Xr Tablet | 2 |
| Reset | Incepta Pharmaceuticals Ltd. | 1 gm/100 ml | IV Infusion | 1 |
| Reset | Incepta Pharmaceuticals Ltd. | 10 mg/ml | IV Infusion | 1 |
| Reset | Incepta Pharmaceuticals Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Reset | Incepta Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| Reset | Incepta Pharmaceuticals Ltd. | 120 mg/5 ml | Syrup | 2 |
| Reset | Incepta Pharmaceuticals Ltd. | 500 mg | Tablet | 2 |
| Reset | Incepta Pharmaceuticals Ltd. | 80 mg/ml | Paediatric Drops | 2 |
| Reset | Incepta Pharmaceuticals Ltd. | 80 mg/ml | Pediatric Drops | 1 |
| Reset 500 | Incepta Pharmaceuticals Ltd. | .5 gm/50 ml | IV Infusion | 2 |
| Reset 500 IV | Incepta Pharmaceuticals Ltd. | 1 gm/100 ml | IV Infusion | 2 |
| Reset ER | Incepta Pharmaceuticals Ltd. | 665 mg | Tablet (Extended Release) | 1 |
| Reset ER 665 | Incepta Pharmaceuticals Ltd. | 665 mg | Er Tablet | 1 |
| SB-Opa | Sunman-Birdem Pharma Ltd. | 500 mg | Tablet | 1 |
| SB-Opa 500 | Sunman-Birdem Pharma Ltd. | 500 mg | Tablet | 3 |
| Seridol | Sonear Laboratories Ltd. | 500 mg | Tablet | 1 |
| Servigesic | Nevian Lifescience PLC | 500 mg | Tablet | 1 |
| Servigesic | Novartis  (Bangladesh) Ltd. | 500 mg | Tablet | 2 |
| Shafa | Seba Laboratories Ltd. | 120 mg/5 ml | Suspension | 3 |
| Shitamol Bolus (Vet) | Shinil Pharma Limited | 2 gm | Bolus | 1 |
| Shitamol Powder (Vet) | Shinil Pharma Limited | 50 gm/100 gm | Water Soluble Powder | 1 |
| Silpol | Silco Pharmaceutical Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Silpol | Silco Pharmaceuticlas Ltd. | 120 mg/5 ml | Suspension | 2 |
| Silpol | Silco Pharmaceutical Ltd. | 500 mg | Tablet | 1 |
| Silpol | Silco Pharmaceuticlas Ltd. | 500 mg | Tablet | 2 |
| Sinapol | The IBN SINA Pharmaceutical PLC | 120 mg/5 ml | Oral Suspension | 1 |
| Sinapol | Ibn Sina Pharmaceutical Ind. Ltd. | 120 mg/5 ml | Suspension | 2 |
| Sinapol | The IBN SINA Pharmaceutical PLC | 120 mg/5 ml | Syrup | 1 |
| Sinapol | The IBN SINA Pharmaceutical PLC | 500 mg | Tablet | 1 |
| Sinapol | Ibn Sina Pharmaceutical Ind. Ltd. | 500 mg | Tablet | 2 |
| Sinapol Paediatric Drops | The IBN SINA Pharmaceutical PLC | 80 mg/ml | Paediatric Drops | 1 |
| Sinapol Paediatric Drops | Ibn Sina Pharmaceutical Ind. Ltd. | 80 mg/ml | Paediatric Drops | 2 |
| Spa | Jams Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 1 |
| Spa | Jams Pharmaceuticals Ltd. | 2 gm | Bolus | 1 |
| Spa | Jams Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| T-fall | Royal Pharmaceutical | 120 mg/5 ml | Suspension | 1 |
| T-fall | Royal Pharmaceutical | 500 mg | Tablet | 1 |
| Tam-ER | Bengal Drugs & Chemical Works Pharm. Ltd. | 665 mg | Xr Tablet | 3 |
| Tam-ER Tablet | Bengal Drugs & Chemical Works Pharm. Ltd. | 665 mg | Er Tablet | 1 |
| Tamen | Eskayef Pharmaceuticals Ltd., Tongi,Gazipur | 1 gm/100 ml | IV Infusion | 2 |
| Tamen | Eskayef Pharmaceuticals Ltd. | 10 mg/ml | IV Infusion | 1 |
| Tamen | Eskayef Pharmaceuticals Ltd. Mirpur. | 120 mg/5 ml | Suspension | 2 |
| Tamen | Eskayef Pharmaceuticals Ltd., Tongi,Gazipur | 120 mg/5 ml | Suspension | 2 |
| Tamen | Eskayef Pharmaceuticals Ltd. | 120 mg/5 ml | Syrup | 1 |
| Tamen | Eskayef Pharmaceuticals Ltd. Mirpur. | 120 mg/5 ml | Syrup | 2 |
| Tamen | Eskayef Pharmaceuticals Ltd., Tongi,Gazipur | 120 mg/5 ml | Syrup | 2 |
| Tamen | Eskayef Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Tamen | Eskayef Pharmaceuticals Ltd. Mirpur. | 500 mg | Tablet | 2 |
| Tamen | Eskayef Pharmaceuticals Ltd. Mirpur. | 80 mg/ml | Paediatric Drops | 2 |
| Tamen | Eskayef Pharmaceuticals Ltd., Tongi,Gazipur | 80 mg/ml | Paediatric Drops | 2 |
| Tamen    250 | Eskayef Pharmaceuticals Ltd., Tongi,Gazipur | 250 mg | Suppository | 2 |
| Tamen    500 | Eskayef Pharmaceuticals Ltd., Tongi,Gazipur | 500 mg | Suppository | 2 |
| Tamen DT | Eskayef Pharmaceuticals Ltd. | 120 mg | Tablet | 1 |
| Tamen DT | Eskayef Pharmaceuticals Ltd., Tongi,Gazipur | 120 mg | Tablet | 2 |
| Tamen Ultra | Eskayef Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Tamen Ultra | Eskayef Pharmaceuticals Ltd., Tongi,Gazipur | 500 mg | Tablet | 2 |
| Tamen XR | Eskayef Pharmaceuticals Ltd. | 665 mg | Tablet (Extended Release) | 1 |
| Tamen XR | Eskayef Pharmaceuticals Ltd., Tongi,Gazipur | 665 mg | Xr Tablet | 2 |
| Tamino | NIPRO JMI Pharma Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Tamino | NIPRO JMI Pharma Limited | 120 mg/5 ml | Suspension | 2 |
| Tamino | NIPRO JMI Pharma Ltd. | 500 mg | Tablet | 1 |
| Tamino | NIPRO JMI Pharma Limited | 500 mg | Tablet | 2 |
| Tamino ER | NIPRO JMI Pharma Ltd. | 665 mg | Tablet (Extended Release) | 1 |
| Tamino ER | NIPRO JMI Pharma Limited | 665 mg | Xr Tablet | 2 |
| Tamol | Apex Pharma Ltd. | 120 mg/5 ml | Suspension | 3 |
| Tamol | Apex Pharma Ltd. | 500 mg | Tablet | 3 |
| Tampain | BC Laboratories Ltd. | 120 mg/5 ml | Suspension | 1 |
| Tampain | BC Laboratories Ltd. | 500 mg | Tablet | 1 |
| Tandamol | Medicon Pharmaceuticals Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Tandamol | Medicon Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| Tandamol | Medicon Pharmaceuticals Ltd. | 2 gm | Bolus | 1 |
| Tandamol | Medicon Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Tatamol-Vet Blous | Atlas Pharmaceutical (Veterinary) | 2 gm | Bolus | 1 |
| Temcare IV | Techno Drugs Ltd. | 1 gm/100 ml | IV Infusion | 1 |
| Temcare IV | Techno Drugs Ltd., Gazipur | 1 gm/100 ml | IV Infusion | 2 |
| Temnor | Centeon Pharma Limited | 500 mg | Tablet | 3 |
| Temnor XR 665 | Centeon Pharma Limited | 665 mg | Xr Tablet | 3 |
| Temol | Team Pharmaceuticals Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Temol | Team Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| Temol | Team Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Temol XR | Team Pharmaceuticals Ltd. | 665 mg | Tablet (Extended Release) | 1 |
| Temol XR | Team Pharmaceuticals Ltd. | 665 mg | Xr Tablet | 2 |
| Tempa | Paradise Chemical Industries. | 120 mg/5 ml | Suspension | 1 |
| Tempa | Paradise Chemical Industries. | 500 mg | Tablet | 1 |
| Tempac | Hallmark Pharmaceuticals Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Tempac | Hallmark Pharmaceuticals Ltd. | 250 mg | Tablet | 1 |
| Tempac | Hallmark Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Tempacit | Amulet Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 3 |
| Tempanil | Amulet Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Tempar | SinoHealth Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 1 |
| Tempil | Alco Pharma Ltd. | 500 mg | Tablet | 1 |
| Tempol | Asiatic Laboratories Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Tempol | Asiatic Laboratories Ltd. | 120 mg/5 ml | Suspension | 2 |
| Tempol | Asiatic Laboratories Ltd. | 500 mg | Tablet | 3 |
| Tempol | Asiatic Laboratories Ltd. | 80 mg/ml | Paediatric Drops | 2 |
| Tempol | Asiatic Laboratories Ltd. | 80 mg/ml | Pediatric Drops | 1 |
| Temrif | Monicopharma Ltd. | 120 mg/5 ml | Syrup | 1 |
| Temrif | Monicopharma Limited | 120 mg/5 ml | Syrup | 2 |
| Timidal | G. A. Company Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Timidal | G. A. Company Ltd. | 120 mg/5 ml | Suspension | 2 |
| Timidal | G. A. Company Ltd. | 500 mg | Tablet | 3 |
| TolVet | Eon Pharmaceuticals Ltd. | 2 gm | Bolus | 1 |
| Top Vet | JP Pharmaceuticals (Veterinary) | 2 gm | Bolus | 1 |
| Tydenol | Edruc Limited | 120 mg/5 ml | Oral Suspension | 1 |
| Tydenol | Edruc Ltd. | 120 mg/5 ml | Suspension | 2 |
| Tydenol | Edruc Limited | 500 mg | Tablet | 1 |
| Tydenol | Edruc Ltd. | 500 mg | Tablet | 2 |
| Tylen | Jenphar Bangladesh Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Tylen | Jenphar Bangladesh Ltd. | 120 mg/5 ml | Suspension | 2 |
| Tylen | Jenphar Bangladesh Ltd. | 500 mg | Tablet | 3 |
| Tynol | Salton Pharmaceuticals Ltd. | 500 mg | Tablet | 1 |
| Ucet | Unimed Unihealth Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 3 |
| Ucet | Unimed Unihealth Pharmaceuticals Ltd. | 250 mg | Suppository | 1 |
| Ucet | Unimed Unihealth Pharmaceuticals Ltd. | 500 mg | Suppository | 1 |
| Ucet 1000 | Unimed Unihealth Pharmaceuticals Ltd. | 1000 mg | Tablet | 3 |
| UCET 500mg Tablet | Unimed Unihealth Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Ucet Extend | Unimed Unihealth Pharmaceuticals Ltd. | 665 mg | Tablet (Extended Release) | 1 |
| Ucet Rapid | Unimed Unihealth Pharmaceuticals Ltd. | 500 mg | Rapid Tablet | 3 |
| W. Paracetamol | Weinberg Pharmaceuticals | 500 mg | Tablet | 1 |
| Windol | Army Pharma Limited | 500 mg | Tablet | 1 |
| Windol 500 Tablet | Army Pharma Limited | 500 mg | Tablet | 1 |
| X-mol | Guardian Healthcare Ltd. | 665 mg | Er Tablet | 1 |
| X-mol ER | Guardian Healthcare Ltd. | 665 mg | Tablet (Extended Release) | 1 |
| Xcel | ACI Limited | 120 mg | Tablet | 1 |
| Xcel | ACI Limited | 120 mg/5 ml | Oral Suspension | 1 |
| Xcel | Advanced Chemical Industries Limited | 120 mg/5 ml | Suspension | 2 |
| Xcel | ACI Limited | 120 mg/5 ml | Syrup | 1 |
| Xcel | Advanced Chemical Industries Limited | 120 mg/5 ml | Syrup | 2 |
| Xcel | ACI Limited | 125 mg | Suppository | 1 |
| Xcel | ACI Limited | 250 mg | Suppository | 1 |
| Xcel | Advanced Chemical Industries Limited | 500 mg | Tablet | 2 |
| Xcel | Advanced Chemical Industries Limited | 80 mg/ml | Paediatric Drops | 2 |
| Xcel | ACI Limited | 80 mg/ml | Pediatric Drops | 1 |
| Xcel    125 | Advanced Chemical Industries Limited | 125 mg | Suppository | 2 |
| Xcel    250 | Advanced Chemical Industries Limited | 250 mg | Suppository | 2 |
| Xcel   DISPERSABLE | Advanced Chemical Industries Limited | 120 mg | Tablet | 2 |
| Xcel 500 | ACI Limited | 500 mg | Suppository | 1 |
| Xcel 500 | Advanced Chemical Industries Limited | 500 mg | Suppository | 2 |
| Xcel 665 ET | ACI Limited | 665 mg | Er Tablet | 1 |
| Xcel ER | ACI Limited | 665 mg | Tablet (Extended Release) | 1 |
| Xcel ODT | ACI Limited | 500 mg | Orodispersible Tablet | 1 |
| Xcel ODT | Advanced Chemical Industries Limited | 500 mg | Orodispersible Tablet | 2 |
| Xpa | Aristopharma Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Xpa | Aristopharma Limited | 120 mg/5 ml | Suspension | 2 |
| Xpa | Aristopharma Ltd. | 125 mg | Suppository | 1 |
| Xpa | Aristopharma Ltd. | 250 mg | Suppository | 1 |
| Xpa | Aristopharma Ltd. | 500 mg | Suppository | 1 |
| Xpa | Aristopharma Ltd. | 500 mg | Tablet | 1 |
| Xpa | Aristopharma Limited | 500 mg | Tablet | 2 |
| Xpa | Aristopharma Ltd. | 665 mg | Xr Tablet | 1 |
| Xpa | Aristopharma Limited | 80 mg/ml | Paediatric Drops | 2 |
| Xpa | Aristopharma Ltd. | 80 mg/ml | Pediatric Drops | 1 |
| Xpa 125 | Aristopharma Limited | 125 mg | Suppository | 2 |
| Xpa 250 | Aristopharma Limited | 250 mg | Suppository | 2 |
| Xpa 500 | Aristopharma Limited | 500 mg | Suppository | 2 |
| Xpa XR | Aristopharma Ltd. | 665 mg | Tablet (Extended Release) | 1 |
| Xpa XR | Aristopharma Limited | 665 mg | Xr Tablet | 2 |
| Zerin | Jayson Pharmaceuticals Ltd. | 120 mg/5 ml | Oral Suspension | 1 |
| Zerin | Jayson Pharmaceuticals Ltd. | 120 mg/5 ml | Suspension | 2 |
| Zerin | Jayson Pharmaceuticals Ltd. | 500 mg | Tablet | 3 |
| Zerin | Jayson Pharmaceuticals Ltd. | 80 mg/ml | Paediatric Drops | 2 |
| Zerin | Jayson Pharmaceuticals Ltd. | 80 mg/ml | Pediatric Drops | 1 |

## Interpretation

Repeated records can represent separate DGDA/source records for the same product identity; this roster groups by brand, manufacturer, strength and form. Do not copy one product's price to a different strength or dosage form. Prices must be checked against a current pack-specific source before writing.