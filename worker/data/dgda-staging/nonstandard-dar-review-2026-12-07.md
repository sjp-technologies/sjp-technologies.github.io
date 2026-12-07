# Non-standard DAR Format Review Queue

- Rows flagged: **181**
- Pattern counts: short_or_missing_middle_segment: 45; missing_trailing_segment: 128; non_numeric_prefix: 2; other_nonstandard: 6
- Use-for counts: Human: 177; Veterinary: 4

These values fail the reconciliation script's strict `###-####-###` DAR pattern. This is a **format anomaly**, not proof that a registration is invalid. Do not auto-correct, drop, or publish these records based on pattern alone.

## Review rules
1. Preserve the exact source DAR string.
2. Check the product and manufacturer against official DGDA registration evidence.
3. Record any normalized DAR separately with the evidence and reviewer.
4. Keep unresolved rows in pending review.

## Flagged rows

| Source SL | Raw DAR | Brand | Generic | Manufacturer | Use |
|---:|---|---|---|---|---|
| 83 | 084--008 | Aldaben    200 | Albendazole | Ad-din Pharmaceuticals Ltd. | Human |
| 1476 | 096--079 | Oral Saline Albion | Dextrose Anhydrous + Potassium Chloride + Sodium Chloride + Trisodium Citrate | Albion Laboratories Ltd. | Human |
| 1977 | 272--023 | Erycin    250 | Erythromycin | Alco Pharma Limited | Human |
| 1978 | 272--023 | Erycin | Erythromycin | Alco Pharma Limited | Human |
| 1980 | 272--024 | Malquin | Chloroquine Phosphate | Alco Pharma Limited | Human |
| 1990 | 272--023 | Linezol    400 | Linezolid | Alco Pharma Limited | Human |
| 1991 | 272--023 | Linezol    600 | Linezolid | Alco Pharma Limited | Human |
| 2005 | 272--027 | Ornizol | Ornidazole | Alco Pharma Limited | Human |
| 2007 | 272--028 | Tixol | Flupenthixol + Melitracen | Alco Pharma Limited | Human |
| 2008 | 272--028 | Tixol | Flupenthixol + Melitracen | Alco Pharma Limited | Human |
| 2069 | 272-0260- | Dumaflox | Ciprofloxacin | Alco Pharma Limited | Human |
| 2078 | 272-0263- | Emiset Oral Solution | Ondansetron | Alco Pharma Limited | Human |
| 2634 | 135--023 | Zeocin    500 | Azithromycin | APC Pharma Limited | Human |
| 2887 | 170-0257- | Adnor 3 | Doxepin | Apex Pharma Ltd. | Human |
| 2993 | 076--023 | Acefra    500 | Cephradine | Apollo Pharmaceutical Laboratories Ltd. | Human |
| 3329 | BIS-0329-052 | Betaxol    0.5% | Betaxolol | Aristopharma Limited | Human |
| 3583 | 143-0619- | Laczyme | Lactase | Aristopharma Limited | Human |
| 3586 | 143-0622- | Aristoderm | Betamethasone + Clotrimazole + Gentamicin | Aristopharma Limited | Human |
| 3591 | 143-0627- | Norzim | Amitriptyline Hydrochloride + Chlordiazepoxide | Aristopharma Limited | Human |
| 3595 | 143-0631- | Dualvir | Ledipasvir + Sofosbuvir | Aristopharma Limited | Human |
| 4499 | 341--078 | Lique - E    200 | Vitamin E | Beacon Pharmaceuticals PLC | Human |
| 4571 | 341-0133- | Xoleron | Zoledronic Acid | Beacon Pharmaceuticals PLC | Human |
| 4679 | 341-0237- | Duratocin | Carbetocin | Beacon Pharmaceuticals PLC | Human |
| 4711 | 341-0267- | Pemetrex 500 | Pemetrexed | Beacon Pharmaceuticals PLC | Human |
| 4712 | 341-0268- | Pemetrex | Pemetrexed | Beacon Pharmaceuticals PLC | Human |
| 4714 | 341-0266- | Cytabin 500 | Cytarabine | Beacon Pharmaceuticals PLC | Human |
| 4718 | 341-0273- | Linamide 10 | Lenalidomide | Beacon Pharmaceuticals PLC | Human |
| 4719 | 341-0274- | Linamide 25 | Lenalidomide | Beacon Pharmaceuticals PLC | Human |
| 4720 | 341-0276- | Paloxi | Palonosetron | Beacon Pharmaceuticals PLC | Human |
| 4721 | 341-0279- | Daclavir | Daclatasvir | Beacon Pharmaceuticals PLC | Human |
| 4722 | 341-0280- | Slipaid | Doxepin | Beacon Pharmaceuticals PLC | Human |
| 4725 | 341-0286- | Arsenor | Apremilast | Beacon Pharmaceuticals PLC | Human |
| 4727 | 341-0283- | Tetrazin | Tetrabenazine | Beacon Pharmaceuticals PLC | Human |
| 4728 | 341-0289- | Slipaid 6 | Doxepin | Beacon Pharmaceuticals PLC | Human |
| 4729 | 341-0288- | Doxoven 200 | Doxophylline | Beacon Pharmaceuticals PLC | Human |
| 4765 | 341-0327- | Dacarzin | Dacarbazine | Beacon Pharmaceuticals PLC | Human |
| 5185 | 125--067 | Omeben    20 | Omeprazole | Benham Pharmaceuticals Ltd. | Human |
| 6030 | 186-0900- | Lesovir-C | Ledipasvir + Sofosbuvir | Beximco Pharmaceuticals Ltd. | Human |
| 6032 | 186-0904- | Zoltero | Zoledronic Acid | Beximco Pharmaceuticals Ltd. | Human |
| 6047 | 186-0913- | NuFrenxit | Amitriptyline Hydrochloride + Chlordiazepoxide | Beximco Pharmaceuticals Ltd. | Human |
| 6907 | 085-0042- | B.T.Phosphan (Vet) | Tonophosphan + Vitamin B12 | Bridge Pharmaceuticals Ltd. | Human |
| 7132 | 5-0086-078 | Chemo C | Vitamin C | Chemist Laboratories Ltd. | Human |
| 7649 | 100--007 | Cosmacid | Aluminium Oxide + Magnesium Hydroxide | Cosmic Pharma Ltd. | Human |
| 7894 | 20-0121-067 | Imax 20 | Esomeprazole | Delta Pharma Limited | Human |
| 8533 | 029--078 | Heptavit | Nicotinamide + Pantothenic acid + Pyridoxine Hydrochloride + Riboflavin + Vitamin A + Vitamin B1 + Vitamin C + Vitamin D | Doctor's Chemicals Works Ltd. | Human |
| 10953 | 308-0203- | Zatral | Alfuzosin Hydrochloride | Eskayef Pharmaceuticals Ltd., Tongi,Gazipur | Human |
| 10976 | 308--060 |  | Lactulose | Eskayef Pharmaceuticals Ltd., Tongi,Gazipur | Human |
| 11256 | 308-0603- | Valenty 10 | Vardenafil Hydrochloride | Eskayef Pharmaceuticals Ltd., Tongi,Gazipur | Human |
| 11257 | 308-0604- | Valenty 20 | Vardenafil Hydrochloride | Eskayef Pharmaceuticals Ltd., Tongi,Gazipur | Human |
| 11270 | 308-0623- | Reelife | Amitriptyline Hydrochloride + Chlordiazepoxide | Eskayef Pharmaceuticals Ltd., Tongi,Gazipur | Human |
| 12503 | 015--018 | Promactil | Chlorpromazine Hydrochloride | G. A. Company Ltd. | Human |
| 12504 | 015--018 | Promactil | Chlorpromazine Hydrochloride | G. A. Company Ltd. | Human |
| 12509 | 015--018 | Unidon    10 | Domperidone | G. A. Company Ltd. | Human |
| 12514 | 015--052 | Opthohomatropine    1% | Homatropine Hydrobromide | G. A. Company Ltd. | Human |
| 12517 | 015--078 | Vitamadex | Nicotinamide + Pantothenic acid + Pyridoxine Hydrochloride + Riboflavin + Vitamin A + Vitamin B1 + Vitamin C + Vitamin D | G. A. Company Ltd. | Human |
| 12521 | 015--030 | Isonid    300 | Isoniazid | G. A. Company Ltd. | Human |
| 12549 | 015--052 | Miocarpine    1% | Pilocarpine Hydrochloride | G. A. Company Ltd. | Human |
| 12550 | 015--071 | Nivacin | Nitrofurazone | G. A. Company Ltd. | Human |
| 12551 | 015--052 | Miocarpine    2% | Pilocarpine Hydrochloride | G. A. Company Ltd. | Human |
| 12679 | 362-0091- | Loteflam | Loteprednol Etabonate | General Pharmaceuticals Ltd, Unit-2 | Human |
| 12683 | 362-0100- | Pentazo IM/IV/SC | Pentazocine | General Pharmaceuticals Ltd, Unit-2 | Human |
| 13123 | 240-0447- | Mirabeg | Mirabegron | General Pharmaceuticals Ltd. | Human |
| 13808 | 083-0518- | KayOn | Phytomenadione | Globe Pharmaceuticals Ltd. | Human |
| 14146 | 185--037 | Neostigmine | Neostigmine Methyl Sulphate | Gonoshasthaya Pharmaceuticals Ltd. | Human |
| 14167 | 185-0232- | G-Azathioprine | Azathioprine | Gonoshasthaya Pharmaceuticals Ltd. | Human |
| 14798 | 323-0410- | Zoclast 4mg/5ml | Zoledronic Acid | Healthcare Pharmaceuticals Ltd. | Human |
| 14826 | 323-0446- | Neufil 120 mcg/0.2 ml | Filgrastim | Healthcare Pharmaceuticals Ltd. | Human |
| 14829 | 323-0450- | Angiodin | Bivalirudin | Healthcare Pharmaceuticals Ltd. | Human |
| 14849 | 323-0482- | Initer Prefilled Syringe | Erythropoietin | Healthcare Pharmaceuticals Ltd. | Human |
| 15558 | 239-0451- | Peroxyl | Hydrogen Peroxide 50% | Ibn Sina Pharmaceutical Ind. Ltd. | Human |
| 16049 | n-0388-044 | Windel    2 | Salbutamol | Incepta Pharmaceuticals Ltd. | Human |
| 16205 | 116-0588- | Alfasin  XR | Alfuzosin Hydrochloride | Incepta Pharmaceuticals Ltd. | Human |
| 16366 | 116-0772- | Zolenic | Zoledronic Acid | Incepta Pharmaceuticals Ltd. | Human |
| 16441 | 116-0850- | Drometa | Zoledronic Acid | Incepta Pharmaceuticals Ltd. | Human |
| 16476 | 116-0891- | Beuflox | Ciprofloxacin | Incepta Pharmaceuticals Ltd. | Human |
| 16619 | 116-1055- | Windel Nebuliser Solution | Salbutamol | Incepta Pharmaceuticals Ltd. | Human |
| 16620 | 116-1056- | Windel Plus Neubilser Solution | Ipratropium Bromide + Salbutamol | Incepta Pharmaceuticals Ltd. | Human |
| 16625 | 116-1061- | Twinvir | Ledipasvir + Sofosbuvir | Incepta Pharmaceuticals Ltd. | Human |
| 16627 | 116-1054- | Glyset Mix | Insulin Aspert 30/70 | Incepta Pharmaceuticals Ltd. | Human |
| 16638 | 116-1071- | Tiozol | Tioconazole | Incepta Pharmaceuticals Ltd. | Human |
| 16639 | 116-1075- | Virodacla | Daclatasvir | Incepta Pharmaceuticals Ltd. | Human |
| 16640 | 116-1078- | Racetril 10 | Racecadrotil | Incepta Pharmaceuticals Ltd. | Human |
| 16641 | 116-1079- | Racetril 30 | Racecadrotil | Incepta Pharmaceuticals Ltd. | Human |
| 16643 | 116-1081- | Ferimax 200 IV | Elemental Iron | Incepta Pharmaceuticals Ltd. | Human |
| 16644 | 116-1082- | Detomax IV | Dexmedetomidine | Incepta Pharmaceuticals Ltd. | Human |
| 16648 | 116-1096- | Advixa 40 | Adalimumab | Incepta Pharmaceuticals Ltd. | Human |
| 16649 | 116-1097- | Denosis 60 | Denosumab | Incepta Pharmaceuticals Ltd. | Human |
| 16650 | 116-1098- | Denosis 120 | Denosumab | Incepta Pharmaceuticals Ltd. | Human |
| 16651 | 116-1099- | Pertuza 420 | Pertuzumab | Incepta Pharmaceuticals Ltd. | Human |
| 17047 | 366-0037- | Intamycin Vet | Gentamicin | Incepta Pharmaceuticals Ltd. (Dhamrai Unit) | Human |
| 17056 | 366-0049- | Duozol DS Vet | Levamisole + Triclabendazole | Incepta Pharmaceuticals Ltd. (Dhamrai Unit) | Human |
| 17300 | 363-0020- | Protet-IG | Human Tetanus Immunoglobulin | Incepta Pharmaceuticals Ltd., Vaccine Division | Human |
| 17301 | 363-0021- | Vaxitet Vaccine 5 ml | Adsorbed Tetanus Vaccine | Incepta Pharmaceuticals Ltd., Vaccine Division | Human |
| 17302 | 363-0019- | Rubavax-M | Measles And Rubella Vaccine | Incepta Pharmaceuticals Ltd., Vaccine Division | Human |
| 17303 | 363-0016- | Antivenom Injection | Snake Venom Antiserum | Incepta Pharmaceuticals Ltd., Vaccine Division | Human |
| 17816 | 351-0139- | Daclacee 60 | Daclatasvir | Jenphar Bangladesh Ltd. | Human |
| 17823 | 351-0146- | Harvocee | Ledipasvir + Sofosbuvir | Jenphar Bangladesh Ltd. | Human |
| 17919 | 383-0001- | Ethylene Oxide 20%+Carbon Di | Carbon Di Oxide + Ethylene Oxide | JMI Industrial Gas Ltd. | Human |
| 17920 | 383-0002- | Ethylene Oxide 30% + Carbon Di | Carbon Di Oxide + Ethylene Oxide | JMI Industrial Gas Ltd. | Human |
| 17921 | 383-0003- | Ethylene Oxide 70% + Carbon Di | Carbon Di Oxide + Ethylene Oxide | JMI Industrial Gas Ltd. | Human |
| 18789 | 220-0007- | Medical Air | Medical Compressed Gas | Linde Bangladesh Limited | Human |
| 18790 | 220-0004- | Liquid Medical Oxygen | Liquid Medical Oxygen | Linde Bangladesh Limited | Human |
| 18791 | 220-0005- | Compressed Breathing Oxygen | Liquid Medical Oxygen Compressed | Linde Bangladesh Limited | Human |
| 18816 | 065--023 | Flox    500 | Ciprofloxacin | Maks Drugs Ltd. | Human |
| 19537 | 344-0023- | Hyperoxi | Hydrogen Peroxide 50% | Momtaz Pharmaceuticals Ltd. | Human |
| 20078 | 022--071 | Scabimul | Benzyl Benzoate | National Laboratories Ltd. | Human |
| 20419 | 267--052 | OCUPROST 0.005% STERILE EYE | Latanoprost | Navana Pharmaceuticals Ltd. | Human |
| 20755 | 174--023 | Euro | Erythromycin | Nipa Pharmaceuticals Ltd. | Human |
| 20761 | 174--045 | Fefa  TR | Ferrous Sulphate + Folic Acid + Zinc | Nipa Pharmaceuticals Ltd. | Human |
| 20766 | 174--023 | Namicin    400 | Lomefloxacin | Nipa Pharmaceuticals Ltd. | Human |
| 20964 | 352-0145- | Adarbi 40 | Azilsartan Medoxomil | NIPRO JMI Pharma Limited | Human |
| 20972 | 352-0153- | Doxiva 200 | Doxophylline | NIPRO JMI Pharma Limited | Human |
| 20973 | 352-0154- | Adarbi 80 | Azilsartan Medoxomil | NIPRO JMI Pharma Limited | Human |
| 21546 | 335--023 | Meronix IV | Meropenem | Novo Healthcare and Pharma Ltd. | Human |
| 22854 | 025-0952- | Zoledron IV Infusion | Zoledronic Acid | Opsonin Pharma Limited | Human |
| 22943 | 025-0858- | Decason T | Dexamethasone + Tobramycin | Opsonin Pharma Limited | Human |
| 24023 | 160--022 | Tenomin 50 | Atenolol | Pacific Pharmaceuticals Ltd. | Human |
| 24106 | 160-0267- | Sevelax | Liquid Paraffin + Magnesium Hydroxide | Pacific Pharmaceuticals Ltd. | Human |
| 25292 | 336-0612- | Lotenol G | Gatifloxacin + Loteprednol Etabonate | Popular Pharmaceuticals Ltd. | Human |
| 25293 | 336-0613- | Optafenac TS | Nepafenac | Popular Pharmaceuticals Ltd. | Human |
| 25314 | 336-0601- | Fatisol IV | Refined Soyabeen Oil | Popular Pharmaceuticals Ltd. | Human |
| 25917 | 052-0119- | Norline | Noradrenaline | Radiant Pharmaceuticals Ltd. | Human |
| 26273 | 117--078 | E Tox | Betacarotene + Vitamin C + Vitamin E | Reliance Pharmaceuticals Ltd. | Human |
| 26827 | 20m-0515-062 | Mazic    20mg/5ml | Zinc | Renata Limited | Human |
| 26962 | 002-0755- | Arbecin IV | Carbetocin | Renata Limited | Human |
| 26965 | 002-0758- | Azisan-40 | Azilsartan Medoxomil | Renata Limited | Human |
| 26966 | 002-0759- | Azisan-80 | Azilsartan Medoxomil | Renata Limited | Human |
| 27373 | 353-0065- | Meropen 250 | Meropenem | Renata Limited, Gazipur | Human |
| 29049 | 321--045 | Zif | Ferrous Sulphate + Folic Acid + Zinc | Square Pharmaceuticals PLC, Gazipur | Human |
| 29057 | 321--014 | Diliner  DR | Duloxetine | Square Pharmaceuticals PLC, Gazipur | Human |
| 29284 | 321-0354- | Bonizol IV | Zoledronic Acid | Square Pharmaceuticals PLC, Gazipur | Human |
| 30074 | 012-0869- | Uriten | Alfuzosin Hydrochloride | Square Pharmaceuticals PLC, Pabna | Human |
| 30396 | 012-1201- | Betamin Vet | Ascorbic Acid + Betaine + Calcium Chloride Dihydrate + Magnesium Chloride Hexahydrate + Potassium Chloride + Sodium Chloride | Square Pharmaceuticals PLC, Pabna | Veterinary |
| 30441 | 012--050 | Flonasin Metered Dose | Azelastine + Fluticasone Propionate | Square Pharmaceuticals PLC, Pabna | Human |
| 30463 | 012-1278- | Garlin | Garlic Oil | Square Pharmaceuticals PLC, Pabna | Human |
| 30464 | 012-1275- | Luraprex 40 | Lurasidone Hydrochloride | Square Pharmaceuticals PLC, Pabna | Human |
| 30468 | 012-1287- | Ariprex | Aripiprazole | Square Pharmaceuticals PLC, Pabna | Human |
| 30470 | 012-1286- | Ariprex 2 | Aripiprazole | Square Pharmaceuticals PLC, Pabna | Human |
| 30471 | 012-1284- | Femastin | Estriol | Square Pharmaceuticals PLC, Pabna | Human |
| 30474 | 012-1288- | RivaXa 2.5 | Rivaroxaban | Square Pharmaceuticals PLC, Pabna | Human |
| 30475 | 012-1291- | Virux HC | Acyclovir + Hydrocortisone | Square Pharmaceuticals PLC, Pabna | Human |
| 30478 | 012-1294- | Utal | Ulipristal Acetate | Square Pharmaceuticals PLC, Pabna | Human |
| 31840 | 304--012 | Oxaprin | Enoxaprin | Techno Drugs Ltd. | Human |
| 31841 | 304--012 | Oxaprin | Enoxaprin | Techno Drugs Ltd. | Human |
| 31842 | 304--012 | Oxaprin | Enoxaprin | Techno Drugs Ltd. | Human |
| 31856 | 304--077 |  | Cypermethrin | Techno Drugs Ltd. | Veterinary |
| 31960 | 304-0387- | Ostometa | Zoledronic Acid | Techno Drugs Ltd. | Human |
| 32411 | 0.5-0262-047 | Pizo A   0.5 | Pizotifen | The ACME Laboratories Ltd. | Human |
| 32554 | 15-0500-028 | Sizopra    15 | Aripiprazole | The ACME Laboratories Ltd. | Human |
| 32674 | 036--077 | Combipen Vet | Benzyl Penicillin + Procaine Penicillin | The ACME Laboratories Ltd. | Veterinary |
| 32840 | 036-798(-077 | Anticoc | Toltrazuril | The ACME Laboratories Ltd. | Veterinary |
| 32881 | 036-0852- | Moxilin Vet LA | Amoxicillin | The ACME Laboratories Ltd. | Human |
| 32882 | 036-0853- | Moxilin Vet LA | Amoxicillin | The ACME Laboratories Ltd. | Human |
| 32885 | 036-0856- | Betalyte Vet | Ascorbic Acid + Betaine + Calcium Chloride Dihydrate + Magnesium Chloride Hexahydrate + Potassium Chloride + Sodium Chloride | The ACME Laboratories Ltd. | Human |
| 32893 | 036-0864- | Limbix | Amitriptyline + Chlordiazepoxide | The ACME Laboratories Ltd. | Human |
| 32899 | 036-0870- | Magvet Plus | Liquid Paraffin + Magnesium Hydroxide | The ACME Laboratories Ltd. | Human |
| 32900 | 036-0871- | Oxecone-S Vet | Aluminium Hydroxide + Aluminium Hydroxide Gel + Magnesium Hydroxide + Simethicone | The ACME Laboratories Ltd. | Human |
| 32901 | 036-0872- | Dirovet WSP | Metronidazole | The ACME Laboratories Ltd. | Human |
| 32902 | 036-0873- | Trizon Vet | Ceftriaxone | The ACME Laboratories Ltd. | Human |
| 32903 | 036-0874- | Phenadryl Vet | Diphenhydramine Hydrochloride | The ACME Laboratories Ltd. | Human |
| 32904 | 036-0875- | CP-Vet | Calcium Carbonate + Cyanocobalamin + Diabasic Calcium Phosphate + Magnesium + Vitamin D3 | The ACME Laboratories Ltd. | Human |
| 32917 | 036-0888- | Zilsart-40 | Azilsartan Medoxomil | The ACME Laboratories Ltd. | Human |
| 32918 | 036-0889- | Zilsart-80 | Azilsartan Medoxomil | The ACME Laboratories Ltd. | Human |
| 32926 | 036-0899- | Lactos | Lactase | The ACME Laboratories Ltd. | Human |
| 33236 | 214--078 | Winvit B | Nicotinamide + Pyridoxine Hydrochloride + Riboflavin + Vitamin B1 | The White Horse Pharmaceuticals Ltd. | Human |
| 33766 | 225-0429- | Alfumax ER 10 | Alfuzosin Hydrochloride | Unimed Unihealth Pharmaceuticals Ltd. | Human |
| 33814 | 225-0477- | Unifarin-1 | Warfarin Sodium | Unimed Unihealth Pharmaceuticals Ltd. | Human |
| 33815 | 225-0478- | Unifarin-2 | Warfarin Sodium | Unimed Unihealth Pharmaceuticals Ltd. | Human |
| 33816 | 225-0479- | Unifarin-2.5 | Warfarin Sodium | Unimed Unihealth Pharmaceuticals Ltd. | Human |
| 33818 | 225-0483- | Pepto-Care | Bismuth Subsalicylate | Unimed Unihealth Pharmaceuticals Ltd. | Human |
| 33821 | 225-0485- | Dilinda 150 Unicap | Indacaterol | Unimed Unihealth Pharmaceuticals Ltd. | Human |
| 33822 | 225-0486- | Dilinda 300 Unicap | Indacaterol | Unimed Unihealth Pharmaceuticals Ltd. | Human |
| 33827 | 225-0491- | Alfumax 2.5 | Alfuzosin Hydrochloride | Unimed Unihealth Pharmaceuticals Ltd. | Human |
| 33834 | 225-0498- | Pulmodox 200 mg | Doxophylline | Unimed Unihealth Pharmaceuticals Ltd. | Human |
| 34888 | 242-0289- | Pink Bismol Oral Suspension | Bismuth Subsalicylate | Ziska Pharmaceuticals Ltd. | Human |
| 34893 | 242-0294- | Uliroid | Ulipristal Acetate | Ziska Pharmaceuticals Ltd. | Human |
| 34894 | 242-0295- | Aggreno | Aspirin Immediate Release Tablet + Dipyridamole Extended Release Pellets | Ziska Pharmaceuticals Ltd. | Human |
| 34895 | 242-0296- | Z-Lidocain Plus | Epinephrine + Lidocaine | Ziska Pharmaceuticals Ltd. | Human |
| 34898 | 242-0300- | Unifer DS | Iron Sucrose (Iron (Iii) Hydroxide Sucrose Complex) | Ziska Pharmaceuticals Ltd. | Human |
| 34899 | 242-0301- | Vitilen | Methoxsalen | Ziska Pharmaceuticals Ltd. | Human |
| 34900 | 242-0302- | Limitrol | Amitriptyline Hydrochloride + Chlordiazepoxide | Ziska Pharmaceuticals Ltd. | Human |
