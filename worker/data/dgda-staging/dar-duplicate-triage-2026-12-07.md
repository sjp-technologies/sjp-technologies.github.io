# DGDA Duplicate DAR Triage

- Source: `dar-duplicate-review-2026-12-06.json`
- Duplicate DAR groups reviewed: **165**
- Source rows represented: **337**

| Triage class | Groups | Priority |
|---|---:|---|
| Critical identity collision (different brand/generic identities) | 109 | P0 |
| Multiple brands, same generic | 38 | P1 |
| Same brand/generic, different strength/form | 13 | P2 |
| Exact duplicate candidate | 5 | P3 |

## Handling rules

1. **P0:** Do not use DAR as a unique product key. Keep records separate and verify brand, generic, strength, dosage form and manufacturer against product-level DGDA evidence.
2. **P1:** Keep each brand as a separate candidate. A shared DAR does not prove that each brand is independently registered.
3. **P2:** Preserve each strength/form as a separate presentation until product-level evidence confirms the relationship.
4. **P3:** Check whether rows are exact source duplicates before deduplicating; retain provenance.

**Safety boundary:** This triage is not a registration decision. No records are marked verified, approved or published. DAR matching alone is insufficient.

## P0 review queue

- **002-0140-039** — medrogest; regumen | medroxyprogesterone acetate; ethinylestradiol + lynestrenol
- **002-0157-077** — helmex vet; deminth | albendazole; morantel
- **002-0158-023** — bactipront; streptopen | sulphamethoxazole + trimethoprim; streptomycin
- **002-0229-077** — vitaphos; stomavet vet | toldimfos sodium; ammonium bicarbonate + gentian + ginger + nux vomica + sodium bicarbonate
- **002-0230-077** — tremacid; catophos vet | oxyclozanide; butaphosphan + cyanocobalamin
- **009-0117-007** — epazel | aluminium oxide + magnesium hydroxide; aluminium hydroxide + magnesium hydroxide
- **015--018** — promactil; unidon 10 | chlorpromazine hydrochloride; domperidone
- **015--052** — opthohomatropine 1%; miocarpine 1%; miocarpine 2% | homatropine hydrobromide; pilocarpine hydrochloride
- **015-0422-071** — methovate r; methovate | betamethasone + lidocaine hydrochloride + phenylephrine hydrochloride; betamethasone
- **015-0471-071** — f beta; fucort | betamethasone; betamethasone + fusidic acid
- **015-0502-023** — fcx; oflin | flucloxacillin; ofloxacin
- **015-0504-023** — zecef; g fix | cephradine; cefixime
- **022-0039-023** — polycillin 250; trimox | ampicillin; sulphamethoxazole + trimethoprim
- **025-0062-023** — keflin 250; ciprox ds | cephalexin; ciprofloxacin
- **025-0349-023** — sefur; adroxil | cefuroxime; cefadroxil
- **025-0878-052** — torcin 0.3%; xolamid 1% | tobramycin; brinzolamide
- **025-1528-071** — betson -cg cream; bestson-cg cream | betamethasone; betamethasone + clotrimazole + gentamicin
- **025-1529-071** — betson- n; betson -n | betamethasone; betamethasone + neomycin sulphate
- **028-0151-071** — dermidex; flupion 0.05% | fluocinolone acetonide; fluticasone propionate
- **036-0415-078** — nutrum gold; tpc | ascorbic acid + biotin + boron + calcium + chromium + copper + cyanocobalamin + elemental iron + folic acid + iodine + lutein + magnesium + manganese + molybdenum + niacin + nickel + pantothenic acid + phosphorous + pottassium + pyridoxine hydrochloride + riboflavin + selenium + silicon + tin + vanadium + vitamin a + vitamin b1 + vitamin d3 + vitamin e + vitamin k + zinc; cyanocobalamin + pyridoxine hydrochloride + vitamin b1
- **036-0534-078** — z-plex | nicotinamide + pyridoxine hydrochloride + riboflavin + vitamin b1 + zinc; niacinamide + pyridoxine hydrochloride + riboflavin + thiamine hydrochloride + zinc
- **042-0044-071** — clotrizole; betason n | clotrimazole; betamethasone + neomycin sulphate
- **047-0050-023** — reocin k 250; pronol 10 | phenoxymethyl penicillin; propranolol hydrochloride
- **047-0119-022** — corel 12.5; imped 5 | carvedilol; amlodipine
- **048-0106-023** — cusef ds 250; dfx 500 | cephradine; ciprofloxacin
- **048-0188-023** — xone-3 iv/im 250 mg; staxim iv/im | ceftriaxone; cefuroxime
- **048-0389-022** — bmd eze tablet; olmenor h 20/12.5 | bempedoic acid + ezetimibe; hydrochlorothiazide + olmesartan medoxomil
- **052-0026-023** — rofecin iv/im 750 mg; rofurox 750 mg | ceftriaxone; cefuroxime
- **052-0073-064** — naprosyn plus 375/20 mg; carticare 250mg/200mg | esomeprazole + naproxen; chondroitin + glucosamine
- **069-0088-067** — bpl ratidin; ebelzole 40 | pantoprazole; esomeprazole
- **078-0043-077** — supertrim; oxynid | sulphadiazine + trimethoprim; oxyclozanide + tetramisole hydrochloride
- **078-0053-078** — carox; evit c 250 | betacarotene + vitamin c + vitamin e; vitamin c
- **096-0050-023** — cephalexin; cloxacillin | cephalexin; cloxacillin
- **116-0243-071** — tacrolin 0.03%; clarizol | tacrolimus; clotrimazole
- **117-0035-023** — semotrim; eliroxime | sulphamethoxazole + trimethoprim; cefuroxime
- **117-0037-023** — recepra 500; eliroxime 250 | cephradine; cefuroxime
- **118-0059-023** — cefasia ds; induten 400 | cephradine; ceftibuten
- **127-0036-008** — mebendazole 100; diethyl carbamazine | mebendazole; diethylcarbamazine citrate
- **127-0153-008** — mebendazole 500; albendazole 400 | mebendazole; albendazole
- **138-0077-023** — quilev 500; dxproxil | levofloxacin; cefpodoxime
- **156-0014-071** — vansish; unique's whitefild | precipitated sulpher + salicylic acid; benzoic acid + salicylic acid
- **165-0030-023** — doxyson 100; hi floxin | doxycycline; sulphamethoxazole + trimethoprim
- **174--023** — euro; namicin 400 | erythromycin; lomefloxacin
- **188-0324-073** — orogurd oral gel; sorex | miconazole; amlexanox
- **188-0350-071** — licnil lotion; lulizol cream | ivermectin; luliconazole
- **196-0011-023** — ampicillin; roxicil 500 mg | ampicillin; cefuroxime
- **196-0016-023** — oxaprim; merocil 500 | sulphamethoxazole + trimethoprim; meropenem
- **210-0794-020** — voriol-200; amphocin b | voriconazole; amphotericin b
- **238-0005-023** — neotrim; bactocycline 250 | sulphamethoxazole + trimethoprim; tetracycline hydrochloride
- **239-0180-023** — gen 4 1g; levosina 750 | cefepime; levofloxacin
- **272--023** — erycin 250; erycin; linezol 400; linezol 600 | erythromycin; linezolid
- **276-0257-022** — loptan hz; exforge | hydrochlorothiazide + losartan potassium; amlodipine + valsartan
- **294-0008-077** — trimosul; an - worm bolus vet | sulphadiazine + trimethoprim; levamisole + triclabendazole
- **304-0015-077** — technomysol; technomisol | levamisole; tetramisole
- **304-0067-077** — rantal | morantel; morantel citrate
- **309-0165-010** — bleocin -15 iv; pazonib-200 | bleomycin; pazopanib
- **309-0179-010** — nab-ontaxel inj (iv); nab-ontaxel | paclitaxel; nanoparticle albumin-bound paclitaxel
- **317-0206-062** — calreef-dx | calcium (coral calcium) + vitamin d3; calcium + cholecalciferol (vit. d3)
- **337-0071-021** — desmin; arazin | desloratadine; cinnarizine
- **352-0135-022** — lovapres 5; losarva 50 | amlodipine; losartan potassium
- **353-0030-039** — desolon; ethila-fe | desogestrel + ethinylestradiol; ethinylestradiol + ferrous fumarate + lynestrenol
- **353-0035-023** — fluster 250 mg; amoclav | flucloxacillin; amoxicillin + clavulanic acid
- **353-0036-023** — fluster 500 mg; amoclav forte | flucloxacillin; amoxicillin + clavulanic acid
- **353-0047-023** — orcef 400; dolopen-500 | cefixime; flucloxacillin
- **353-0048-023** — cebuten; penmox-500 | ceftibuten; amoxicillin
- **353-0075-023** — furocef ds; tdcef | cefuroxime; cefixime
- **353-0076-023** — ernem-1 powder for infusion im/iv; tdcef | ertapenem; cefixime
- **353-0100-023** — ceftizone 500 mg im; avalon 500 | ceftriaxone; azithromycin
- **353-0142-023** — alexin; avalon iv | cephalexin; azithromycin
- **353-0155-023** — polycef; maclar | cephradine; clarithromycin
- **353-0165-023** — orcef; doxym 50 | cefixime; doxycycline
- **353-0166-023** — orcef; doxym 100 | cefixime; doxycycline
- **353-0170-023** — trucef; ciplon | cefpodoxime; ciprofloxacin
- **362-0088-052** — genclovir ophthalmic gel; travagen z | ganciclovir; travoprost
- **398-0001-077** — adpara bolus vet; shitril bolus (vet) | paracetamol; levamisole + triclabendazole
- **398-0002-077** — levaqure bolus vet; cipryl bolus | levamisole + triclabendazole; ciprofloxacin
- **398-0003-077** — advasol; shinora bolus; shinora bolus vet | levamisole; choline bitartrate + cobalt sulfate + cyanocobalamin + ferrous sulphate + thiamine mononitrate (b1)
- **398-0004-077** — adminth bolus; shillergen | albendazole; promethazine hydrochloride
- **398-0005-077** — thazine bolus vet; rumitop powder | promethazine hydrochloride; ammonium bicarbonate + gentian + ginger + nux vomica + sodium bicarbonate
- **398-0006-077** — molaxivet bolus; rumiguard powder for suspensio | meloxicam; calcium propionate + cobalt carbonate + dl-methionine + gentian + pyridoxine hydrochloride + silicon dioxide
- **398-0007-077** — adpyrin-d powder (vet); shitrim suspension | sulfadiazine + sulphadimidine + sulphapyridine; sulphadiazine + trimethoprim
- **398-0008-077** — a-toril powder (vet); levoshin solution | allopurinol; levofloxacin
- **398-0009-077** — salic plus powder; vermishin | acetylsalicylic acid + vitamin c; ivermectin
- **398-0010-077** — meqdaz powder (vet); shinamycin la | metronidazole; oxytetracycline
- **398-0011-077** — meqdaz bolus (vet); shitamol bolus (vet) | metronidazole; paracetamol
- **398-0012-077** — vetphen bolus (vet); shizine bolus | diphenhydramine hydrochloride; zinc
- **398-0013-077** — olinevet powder; shinamycin bolus | amprolium + sulfaquinoxaline sodium + vitamin k; oxytetracycline
- **398-0014-077** — levaqur ds bolus (vet); shinamycin ws powder | levamisole + triclabendazole; oxytetracycline
- **398-0015-077** — advasol powder (vet); cipryl 20 ws powder | levamisole; ciprofloxacin
- **398-0016-077** — adminth suspension (vet); ascarzin powder | albendazole; piperazine
- **398-0017-077** — furisim vet bolus; cipryl solution | furosemide; ciprofloxacin
- **398-0018-077** — adovaenro (vet); norflox-20 solution (vet) | enrofloxacin; norfloxacine
- **398-0019-077** — adoxte (vet); vermishin pour on | oxytetracycline; ivermectin
- **398-0021-077** — adovadox (vet); shinaflox-p | doxycycline; pefloxacin
- **398-0022-077** — adcflox (vet); shinityl powder | ciprofloxacin; tylosin
- **398-0023-077** — adleflox (vet) powder; tia-45 powder (vet) | levofloxacin; tiamulin hydrogen fumerate
- **398-0024-077** — chlorel (vet); shinidox powder | chlortetracycline hydrochloride; doxycycline
- **398-0025-077** — adlos (vet); khuranil solution | tylosin; sodium carbonate
- **398-0026-077** — adnorflox (vet); meloshin injection | norfloxacine; meloxicam
- **398-0027-077** — adoxter (vet); nitroshin 34 | oxytetracycline; nitroxynil
- **398-0028-077** — adotil (vet); vermishin pus | tilmicosin; clorsulon + ivermectin
- **398-0029-077** — adpoli (vet); shistavet | amprolium; pheniramine maleate
- **398-0031-077** — adclozine (vet); vermishin solution | sulphaclozine; ivermectin
- **398-0033-077** — admarbo (vet); sigen 10 inj (vet) | marbofloxacin; gentamicin
- **398-0034-077** — gentava (vet); simar inj (vet) | gentamicin; marbofloxacin
- **398-0035-077** — adlinco (vet); neoshin-50 wsp (vet) | lincomycin; neomycin sulphate
- **400-0326-042** — diretic; indapa plus-2 | frusemide + spironolactone; indapamide + perindopril erbumine
- **403-0010-062** — corsil-d | calcium (coral calcium) + vitamin d3; calcium + vitamin d3
- **403-0014-071** — bantovet -cl; bantovet-cl | betamethasone; betamethasone + clotrimazole

## P1 review queue

- **002-0214-078** — enex e 400; e-gel ds | vitamin e
- **005-0619-077** — acimec 1%; acimec | ivermectin
- **012-0226-023** — benzapen 12 lac; benzapen 6 lac | benzathine penicillin
- **012-0631-050** — antazol plus; antazol plus metered dose | sodium cromoglycate + xylometazoline hydrochloride
- **012-0674-045** — cif z tr; zif-ci tr | ferrous sulphate + folic acid + zinc
- **015-0185-021** — promergan; promargan | promethazine hydrochloride
- **022-0059-023** — erocin; erocin ds | erythromycin
- **025-0241-018** — anset 4 odt; anset 5 mg | ondansetron
- **031-0031-023** — indomox 250; orgamox 250 | amoxicillin
- **031-0037-023** — orgaxim 200; orgaxim | cefixime
- **047-0108-015** — minirfor 850; minifor | metformin hydrochloride
- **076-0036-022** — aminol 100; aminol | atenolol
- **083-0162-067** — panto 40; p-gut 40 | pantoprazole
- **083-0238-078** — ecovit s soft gelatine 200; ecovit-400 | vitamin e
- **090-0014-027** — benzol; benzol 200; bezol | metronidazole
- **121-0051-023** — orfix; orfix 200 | cefixime
- **143-0675-045** — ; dipoetin 60 | darbepoetin
- **160-0128-023** — gigacef ds 250; gigacef | cephradine
- **185-0146-062** — g calcium gluconate 500; g-calcium gluconate | calcium gluconate
- **186-0159-044** — bexitrol hfa; bexitrol inhalation aerosol | salmeterol
- **186-0968-023** — fosamin 3 gm; fosamin 3gm | fosfomycin
- **210-0522-064** — napsec 500; napsec 375 | esomeprazole + naproxen
- **218-0017-034** — cetrizine; cetirizine dihydroch | cetirizine dihydrochloride
- **218-0018-034** — cefradine monohydrate; cefradine | cephradine
- **239-0481-028** — fludipen 0.5; fludipen 1 | flupenthixol
- **240-0313-018** — meclixine; melixin | meclizine hydrochloride + pyridoxine hydrochloride
- **259-0036-052** — tropicamide osl 1%; tobracin 1% | tropicamide
- **268-0034-023** — demox; demox 500 | amoxicillin
- **272-0074-024** — aloquin; malaquin 300 | quinine sulphate
- **276-0159-065** — doloran 100; doloran 100 mg/2 ml | tramadol hydrochloride
- **304-0357-041** — dixanol 320; dixanol 270 | iodixanol
- **317-0129-022** — vasopin plus 5/25; vasopin plus 5/50 | amlodipine + atenolol
- **318-0002-034** — sodium citrate; sodium | sodium citrate
- **318-0003-034** — sodium chloride; sodium | sodium chloride
- **325-0004-041** — disposable 10 ml; disposable syringe | disposable syringe
- **334-0151-015** — exofrmin 500; exformin 500 | metformin hydrochloride
- **336-0262-024** — miltefos 50; miltefos 10 | miltefosine
- **365-0007-067** — ofcid 20; prazover 20 | omeprazole
