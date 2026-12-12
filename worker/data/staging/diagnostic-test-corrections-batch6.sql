-- Staging-only diagnostic test content corrections: batch 6.
-- Selected gastrointestinal, microbiology and infectious-disease tests.
BEGIN;
UPDATE diagnostic_tests SET
description_bn='Clostridioides difficile toxin পরীক্ষা মলে C. difficile-এর toxin A ও/অথবা B শনাক্ত করে। সাধারণত antibiotic ব্যবহারের পর নতুন করে হওয়া পানির মতো ডায়রিয়ার ক্ষেত্রে পরীক্ষা করা হয়।',
description_en='Detects toxin A and/or B produced by Clostridioides difficile in stool, typically when evaluating new-onset watery diarrhoea after antibiotic exposure.',
preparation_bn='শুধু অনির্বাচিত গঠিত মল নয়, সাধারণত নতুন পানির মতো বা আকারহীন মলের নমুনা প্রয়োজন। সাম্প্রতিক antibiotic, হাসপাতালে ভর্তি ও laxative ব্যবহারের তথ্য জানান। পরীক্ষার আগে নিজে থেকে antibiotic বন্ধ করবেন না।',
preparation_en='A fresh unformed or watery stool specimen is generally required; formed stool is usually not tested. Report recent antibiotics, hospitalization, and laxative use. Do not stop prescribed antibiotics on your own.',
sample_type_bn='তাজা আকারহীন বা পানির মতো মল',
clinical_purpose_bn='উপসর্গযুক্ত রোগীর C. difficile infection (CDI) মূল্যায়নে ব্যবহৃত হয়; পরীক্ষার ফল clinical criteria ও প্রয়োজনে antigen/PCR-ভিত্তিক algorithm-এর সঙ্গে বিবেচনা করা হয়।',
result_context_bn='শুধু positive molecular test colonization-ও নির্দেশ করতে পারে, সক্রিয় toxin-mediated রোগ নয়। উপসর্গহীন ব্যক্তিকে সাধারণত পরীক্ষা করা হয় না এবং চিকিৎসার পর test-of-cure সাধারণত সুপারিশ করা হয় না।'
WHERE id='test-batch2-cdiff';

UPDATE diagnostic_tests SET
description_bn='Stool pancreatic elastase পরীক্ষা মলে pancreatic elastase-1 এনজাইমের মাত্রা মাপে। অগ্ন্যাশয়ের digestive enzyme উৎপাদন কমে গেলে মলের elastase কম হতে পারে।',
description_en='Measures pancreatic elastase-1 in stool. Low concentrations can indicate reduced pancreatic digestive enzyme output.',
preparation_bn='সাধারণত বিশেষ উপবাস লাগে না। সম্ভব হলে শক্ত বা আধা-শক্ত মলের নমুনা দিন; খুব পানির মতো মলে dilution-এর কারণে ফল মিথ্যা কম হতে পারে। pancreatic disease ও enzyme supplement ব্যবহারের তথ্য জানান।',
preparation_en='Usually no fasting is required. A formed or semi-formed stool specimen is preferred; watery stool can dilute the sample and produce a falsely low result. Report pancreatic disease and enzyme supplement use.',
sample_type_bn='পরিষ্কার পাত্রে সংগৃহীত মল; formed বা semi-formed নমুনা অগ্রাধিকারযোগ্য',
clinical_purpose_bn='Exocrine pancreatic insufficiency মূল্যায়নে, বিশেষত chronic pancreatitis, cystic fibrosis বা pancreatic surgery-পরবর্তী উপসর্গে ব্যবহৃত হয়।',
result_context_bn='কম elastase pancreatic insufficiency-এর পক্ষে যেতে পারে, তবে watery stool-এ ফল মিথ্যা কম হয়। ফল উপসর্গ, পুষ্টিগত অবস্থা ও অন্যান্য pancreatic assessment-এর সঙ্গে ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-pancreaticelastase';

UPDATE diagnostic_tests SET
description_bn='Wound বা pus culture and sensitivity পরীক্ষায় ক্ষত বা পুঁজের নমুনা থেকে জীবাণু বৃদ্ধি করা হয় এবং শনাক্ত জীবাণুর বিরুদ্ধে কোন antibiotic কার্যকর হতে পারে তা পরীক্ষা করা হয়।',
description_en='Cultures a wound or pus specimen to identify bacterial pathogens and tests their antimicrobial susceptibility.',
preparation_bn='সম্ভব হলে antibiotic শুরু করার আগে নমুনা নেওয়া হয়, তবে চিকিৎসা বিলম্ব করা যাবে না। ক্ষতের উপরিভাগের swab-এর চেয়ে পরিষ্কারভাবে সংগৃহীত pus বা deep-tissue specimen অনেক ক্ষেত্রে বেশি উপযোগী। ব্যবহৃত antibiotic-এর তথ্য জানান।',
preparation_en='Collect before starting antibiotics when feasible, without delaying urgent treatment. Aspirated pus or a properly collected deep-tissue specimen is often more useful than a superficial wound swab. Report current antibiotics.',
sample_type_bn='ক্ষত থেকে সংগৃহীত pus, aspirate, deep-tissue specimen বা উপযুক্ত wound swab',
clinical_purpose_bn='ক্ষত, abscess বা surgical-site infection-এর জীবাণু শনাক্ত এবং উপযুক্ত antibiotic নির্বাচন করতে ব্যবহৃত হয়।',
result_context_bn='Surface swab-এ colonizing organism পাওয়া যেতে পারে, যা প্রকৃত সংক্রমণের কারণ নাও হতে পারে। Culture negative হলেও আগের antibiotic বা নমুনার সীমাবদ্ধতায় সংক্রমণ পুরোপুরি বাদ যায় না।'
WHERE id='test-batch2-woundculture';

UPDATE diagnostic_tests SET
description_bn='Throat swab culture-এ গলার পেছন ও tonsil-এর নির্দিষ্ট স্থান থেকে swab নিয়ে ব্যাকটেরিয়া, বিশেষত group A Streptococcus, আছে কি না পরীক্ষা করা হয়।',
description_en='Cultures a swab taken from the posterior throat and tonsillar areas to detect bacterial pathogens, particularly group A Streptococcus.',
preparation_bn='সম্ভব হলে antibiotic শুরু করার আগে নমুনা নিন। নমুনা দেওয়ার ঠিক আগে antiseptic gargle বা mouthwash ব্যবহার এড়িয়ে চলুন। swab যেন জিহ্বা, গাল বা দাঁতে না লাগে—এভাবে প্রশিক্ষিত কর্মী নমুনা নেন।',
preparation_en='Collect before antibiotics when feasible. Avoid antiseptic gargles or mouthwash immediately before sampling. A trained collector should swab the posterior throat and tonsillar areas while avoiding the tongue, cheeks, and teeth.',
sample_type_bn='Posterior pharynx ও tonsillar area থেকে সংগৃহীত throat swab',
clinical_purpose_bn='গলার ব্যাকটেরিয়াজনিত সংক্রমণ, বিশেষত group A streptococcal pharyngitis শনাক্তে ব্যবহৃত হয়; viral sore throat-এ bacterial culture প্রয়োজন হয় না।',
result_context_bn='Positive culture উপসর্গহীন carriage-ও নির্দেশ করতে পারে। Rapid antigen test বা molecular test-এর সঙ্গে ফল clinical presentation ও স্থানীয় নির্দেশিকা অনুযায়ী ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-throatculture';

UPDATE diagnostic_tests SET
description_bn='Vaginal swab microscopy-তে যোনিপথের স্রাব মাইক্রোস্কোপে পরীক্ষা করে yeast, clue cell, trichomonads, white blood cell এবং vaginal flora-এর বৈশিষ্ট্য দেখা হয়।',
description_en='Microscopically examines vaginal discharge for yeast, clue cells, trichomonads, white blood cells, and features of vaginal flora.',
preparation_bn='নমুনার আগে vaginal cream, pessary বা douche ব্যবহার করলে চিকিৎসককে জানান। সম্ভব হলে নমুনার ঠিক আগে যোনিপথে কোনো পণ্য ব্যবহার করবেন না। মাসিক, গর্ভাবস্থা, antibiotic বা antifungal ব্যবহারের তথ্য জানান।',
preparation_en='Tell the clinician about vaginal creams, pessaries, or douching. Avoid intravaginal products immediately before sampling when possible. Report menstruation, pregnancy, and recent antibiotics or antifungals.',
sample_type_bn='Vaginal wall বা posterior fornix থেকে সংগৃহীত vaginal discharge/swab',
clinical_purpose_bn='Vaginal discharge বা vaginitis-এর কারণ হিসেবে bacterial vaginosis, vulvovaginal candidiasis ও trichomoniasis মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='Microscopy-এর sensitivity সীমিত; negative ফল সংক্রমণ পুরোপুরি বাদ দেয় না। প্রয়োজন অনুযায়ী pH, whiff test, culture বা nucleic acid amplification test করা হয়।'
WHERE id='test-batch2-vaginalmicroscopy';

UPDATE diagnostic_tests SET
description_bn='Endocervical swab culture-এ জরায়ুমুখের cervical canal থেকে নমুনা নিয়ে নির্দিষ্ট ব্যাকটেরিয়া বা অন্যান্য জীবাণু শনাক্তের চেষ্টা করা হয়।',
description_en='Cultures a specimen collected from the endocervical canal to detect selected bacterial or other microbial pathogens.',
preparation_bn='নমুনা নেওয়ার আগে সাম্প্রতিক antibiotic, vaginal medication, যৌনবাহিত সংক্রমণের ঝুঁকি ও উপসর্গ জানান। নির্দিষ্ট জীবাণু শনাক্তে culture-এর বদলে NAAT অধিক সংবেদনশীল হতে পারে; কোন পরীক্ষা হবে তা চিকিৎসক নির্ধারণ করেন।',
preparation_en='Report recent antibiotics, vaginal medicines, STI exposure risk, and symptoms. For some pathogens, nucleic acid amplification testing (NAAT) is more sensitive than culture; the clinician selects the appropriate test.',
sample_type_bn='Speculum examination-এর সময় endocervical canal থেকে সংগৃহীত swab',
clinical_purpose_bn='Cervicitis বা নির্বাচিত cervical infection-এর জীবাণু শনাক্তে ব্যবহৃত হয়; gonorrhoea ও chlamydia শনাক্তে সাধারণত নির্দিষ্ট NAAT পছন্দ করা হয়।',
result_context_bn='Culture-এ জীবাণু না পাওয়া সংক্রমণ পুরোপুরি বাদ দেয় না, বিশেষত antibiotic ব্যবহারের পর। নমুনার মান, পরীক্ষার লক্ষ্য জীবাণু ও NAAT ফলের সঙ্গে clinical assessment জরুরি।'
WHERE id='test-batch2-endocervical';

UPDATE diagnostic_tests SET
description_bn='Fungal culture পরীক্ষায় ত্বক, নখ, চুল বা শরীরের তরল/টিস্যুর নমুনা থেকে ছত্রাক বৃদ্ধি করে শনাক্ত করা হয়। ফল পেতে কয়েক দিন থেকে কয়েক সপ্তাহ লাগতে পারে।',
description_en='Attempts to grow and identify fungi from skin, nail, hair, tissue, or body-fluid specimens. Results may take days to several weeks.',
preparation_bn='নমুনার স্থান ও ধরন অনুযায়ী প্রস্তুতি আলাদা। topical বা oral antifungal ব্যবহারের তথ্য জানান; চিকিৎসকের নির্দেশ ছাড়া ওষুধ বন্ধ করবেন না। ত্বক বা নখের নমুনা পরিষ্কার ও শুকনো অবস্থায় সংগ্রহ করা হয়।',
preparation_en='Preparation depends on the specimen site and type. Report topical or oral antifungal use; do not stop treatment without advice. Skin or nail specimens are collected from an appropriately cleaned, dry area.',
sample_type_bn='ত্বক, নখ, চুল, tissue, sputum বা নির্দিষ্ট body fluid—সংক্রমণের স্থান অনুযায়ী',
clinical_purpose_bn='Dermatophyte, yeast বা গভীর fungal infection শনাক্ত এবং প্রয়োজন অনুযায়ী জীবাণুর প্রজাতি নির্ধারণে ব্যবহৃত হয়।',
result_context_bn='আগের antifungal চিকিৎসা, অল্প নমুনা বা ধীরগতির ছত্রাকে culture negative হতে পারে। দূষণ বা colonization-ও growth দিতে পারে; microscopy, histopathology ও clinical findings-এর সঙ্গে ফল ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-fungalculture';

UPDATE diagnostic_tests SET
description_bn='AFB culture পরীক্ষায় sputum বা অন্য নমুনা থেকে acid-fast bacilli, বিশেষত Mycobacterium tuberculosis complex, বৃদ্ধি করে শনাক্ত করা হয়।',
description_en='Cultures specimens for acid-fast bacilli, particularly organisms in the Mycobacterium tuberculosis complex, allowing organism recovery and further identification.',
preparation_bn='ফুসফুসের TB সন্দেহে সাধারণত গভীর কাশি থেকে সংগৃহীত sputum লাগে; লালা নয়। নমুনা জীবাণুমুক্ত পাত্রে সংগ্রহ করুন এবং পরীক্ষাগারের নির্দেশ অনুযায়ী জমা দিন। TB-এর ওষুধ চললে তা জানান।',
preparation_en='For suspected pulmonary TB, a deep-cough sputum specimen is generally required rather than saliva. Collect into the sterile container and submit as instructed. Report current or recent TB treatment.',
sample_type_bn='Sputum; রোগের স্থান অনুযায়ী অন্য sterile body fluid, tissue বা aspirate',
clinical_purpose_bn='যক্ষ্মা ও অন্যান্য mycobacterial infection শনাক্ত, জীবাণু পৃথকীকরণ এবং প্রয়োজন অনুযায়ী drug susceptibility testing-এর জন্য ব্যবহৃত হয়।',
result_context_bn='Culture সংবেদনশীল হলেও ফল পেতে কয়েক সপ্তাহ লাগতে পারে। Negative culture TB পুরোপুরি বাদ দেয় না; smear, molecular test, imaging ও clinical assessment একত্রে বিবেচনা করা হয়।'
WHERE id='test-batch2-afbculture';

UPDATE diagnostic_tests SET
description_bn='GeneXpert MTB/RIF পরীক্ষা molecular পদ্ধতিতে Mycobacterium tuberculosis complex-এর genetic material শনাক্ত করে এবং rifampicin resistance-এর সঙ্গে সম্পর্কিত mutation খোঁজে।',
description_en='A rapid molecular assay that detects Mycobacterium tuberculosis complex DNA and mutations associated with rifampicin resistance.',
preparation_bn='ফুসফুসের TB-এর জন্য সাধারণত গভীর কাশি থেকে sputum সংগ্রহ করা হয়; লালা নয়। নমুনা সংগ্রহের আগে মুখ পরিষ্কার পানি দিয়ে কুলি করা যেতে পারে। আগের TB চিকিৎসা ও রোগের ইতিহাস জানান।',
preparation_en='For pulmonary TB, collect deep-cough sputum rather than saliva. Rinsing the mouth with plain water beforehand may be advised. Report previous TB treatment and relevant clinical history.',
sample_type_bn='সাধারণত sputum; extrapulmonary TB সন্দেহে পরীক্ষার অনুমোদিত পদ্ধতি অনুযায়ী নির্দিষ্ট body fluid বা tissue',
clinical_purpose_bn='সন্দেহভাজন TB দ্রুত শনাক্ত এবং rifampicin resistance-এর প্রাথমিক molecular evidence পেতে ব্যবহৃত হয়, যাতে দ্রুত চিকিৎসা-সিদ্ধান্ত নেওয়া যায়।',
result_context_bn='Rifampicin resistance শনাক্ত না হওয়া অন্য সব TB ওষুধে সংবেদনশীলতা নিশ্চিত করে না। পূর্বে চিকিৎসিত রোগীতে মৃত জীবাণুর DNA-ও positive হতে পারে; culture ও অতিরিক্ত drug-susceptibility test প্রয়োজন হতে পারে।'
WHERE id='test-batch2-genexpert';

UPDATE diagnostic_tests SET
description_bn='TB PCR পরীক্ষায় নমুনায় Mycobacterium tuberculosis complex-এর DNA শনাক্ত করা হয়। এটি দ্রুত molecular evidence দিতে পারে, তবে কোন PCR পদ্ধতি ব্যবহৃত হচ্ছে তার ওপর নির্ভর করে ফলের অর্থ বদলায়।',
description_en='Detects DNA from Mycobacterium tuberculosis complex in a specimen. Interpretation depends on the specific PCR assay and specimen type.',
preparation_bn='নমুনা রোগের স্থান অনুযায়ী sputum, tissue বা body fluid হতে পারে। নির্দিষ্ট পাত্র, সংগ্রহপদ্ধতি ও পরিবহনবিধি পরীক্ষাগারের কাছ থেকে জেনে নিন। আগের TB চিকিৎসা এবং বর্তমান ওষুধের তথ্য জানান।',
preparation_en='The specimen may be sputum, tissue, or body fluid depending on the suspected disease site. Confirm the required container, collection method, and transport conditions with the laboratory. Report previous TB treatment and current medicines.',
sample_type_bn='রোগের স্থান ও assay অনুযায়ী sputum, tissue, lymph-node aspirate বা নির্দিষ্ট body fluid',
clinical_purpose_bn='নির্বাচিত ক্ষেত্রে pulmonary বা extrapulmonary TB-এর molecular detection-এ ব্যবহৃত হয়; assay অনুমোদন ও নমুনার ধরন অনুযায়ী ব্যবহার নির্ধারিত হয়।',
result_context_bn='PCR positive হলে জীবিত জীবাণু আছে—এটি নিশ্চিত হয় না; পূর্বের চিকিৎসার পরও DNA থাকতে পারে। Negative ফল নমুনায় জীবাণু কম থাকলে TB বাদ দেয় না; clinical, imaging, culture ও অনুমোদিত rapid molecular test-এর সঙ্গে ব্যাখ্যা জরুরি।'
WHERE id='test-batch2-tbpcr';

UPDATE diagnostic_tests SET
description_bn='Malaria rapid antigen test রক্তে Plasmodium পরজীবীর নির্দিষ্ট antigen শনাক্ত করে। এটি দ্রুত malaria-এর সম্ভাবনা যাচাইয়ে সহায়তা করে।',
description_en='Detects specific Plasmodium antigens in blood and provides a rapid test for possible malaria infection.',
preparation_bn='সাধারণত বিশেষ প্রস্তুতি লাগে না। জ্বর শুরুর সময়, ভ্রমণের ইতিহাস এবং আগে malaria-এর চিকিৎসা বা antimalarial ওষুধ নেওয়ার তথ্য জানান। গুরুতর অসুস্থ হলে পরীক্ষার ফলের অপেক্ষায় চিকিৎসা বিলম্ব করবেন না।',
preparation_en='No special preparation is usually required. Report fever onset, travel history, and previous malaria treatment or antimalarial use. Do not delay urgent care while awaiting a result if severely unwell.',
sample_type_bn='আঙুলের ডগা থেকে capillary whole blood অথবা শিরার EDTA whole blood—kit অনুযায়ী',
clinical_purpose_bn='জ্বর বা malaria-ঝুঁকিপূর্ণ এলাকায় ভ্রমণের পর malaria দ্রুত শনাক্তে ব্যবহৃত হয়; species-specific antigen থাকলে প্রজাতি সম্পর্কে ধারণা দিতে পারে।',
result_context_bn='Rapid test negative হলেও parasitaemia কম থাকলে malaria বাদ যায় না। Positive antigen চিকিৎসার পর কিছুদিন থাকতে পারে; প্রয়োজন অনুযায়ী thick/thin blood film ও পুনরায় পরীক্ষা করা হয়।'
WHERE id='test-batch2-malaria';

UPDATE diagnostic_tests SET
description_bn='Dengue RT-PCR পরীক্ষায় রক্তে dengue virus-এর RNA শনাক্ত করা হয়। সংক্রমণের প্রাথমিক viremic পর্যায়ে এটি ভাইরাস শনাক্ত করতে পারে এবং serotype নির্ধারণেও সহায়তা করতে পারে।',
description_en='Detects dengue viral RNA in blood by reverse-transcription polymerase chain reaction, particularly during the early viraemic phase; some assays also identify serotype.',
preparation_bn='সাধারণত উপবাস লাগে না। জ্বর শুরুর দিন ও আগের dengue সংক্রমণের ইতিহাস জানান। নমুনা সংগ্রহের দিন রোগের পর্যায়ের সঙ্গে মিলিয়ে পরীক্ষা নির্বাচন জরুরি; চিকিৎসকের পরামর্শ অনুযায়ী NS1 বা antibody test-ও লাগতে পারে।',
preparation_en='Fasting is usually unnecessary. Report the day fever began and any previous dengue infection. Test selection should match the illness stage; NS1 antigen or antibody testing may also be appropriate.',
sample_type_bn='শিরার রক্ত থেকে serum বা plasma—নির্দিষ্ট assay অনুযায়ী',
clinical_purpose_bn='জ্বরের প্রথম কয়েক দিনে acute dengue infection molecularভাবে শনাক্ত এবং assay সমর্থন করলে dengue serotype নির্ধারণে ব্যবহৃত হয়।',
result_context_bn='রোগের পরবর্তী পর্যায়ে viral RNA কমে গেলে RT-PCR negative হতে পারে। Negative ফল dengue পুরোপুরি বাদ দেয় না; illness day, NS1/antibody result ও clinical assessment-এর সঙ্গে ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-denguertpcr';
COMMIT;