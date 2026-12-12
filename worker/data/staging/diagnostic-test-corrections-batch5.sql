-- Staging-only diagnostic test content corrections: batch 5.
-- Semen, body-fluid and stool investigations.
BEGIN;
UPDATE diagnostic_tests SET
description_bn='Semen analysis পরীক্ষায় বীর্যের পরিমাণ, ঘনত্ব, শুক্রাণুর সংখ্যা, চলন, আকৃতি এবং liquefaction-এর মতো বৈশিষ্ট্য পরীক্ষা করা হয়।',
description_en='Evaluates semen volume and characteristics including sperm concentration, total count, motility, morphology, and liquefaction.',
preparation_bn='সাধারণত ২–৭ দিন বীর্যপাত থেকে বিরত থাকার পর নমুনা দিতে বলা হয়; নির্দিষ্ট বিরতির সময় পরীক্ষাগারের নির্দেশ অনুযায়ী মানুন। নির্ধারিত পাত্রে সম্পূর্ণ নমুনা সংগ্রহ করুন, lubricant বা সাধারণ condom ব্যবহার করবেন না এবং সংগ্রহের সময় লিখে দিন।',
preparation_en='A period of abstinence, commonly 2–7 days, is usually requested; follow the laboratory’s specified interval. Collect the complete specimen in the supplied container, avoid lubricants or ordinary condoms, and record the collection time.',
sample_type_bn='হস্তমৈথুনের মাধ্যমে নির্ধারিত জীবাণুমুক্ত বা পরীক্ষাগারের সরবরাহকৃত পাত্রে সংগৃহীত সম্পূর্ণ বীর্য',
clinical_purpose_bn='পুরুষের প্রজননক্ষমতা মূল্যায়নের প্রাথমিক পরীক্ষা এবং vasectomy-পরবর্তী শুক্রাণু অবশিষ্ট আছে কি না তা যাচাইয়ে ব্যবহৃত হয়।',
result_context_bn='শুক্রাণুর মান নমুনা সংগ্রহ, বিরতির সময়, জ্বর ও সাম্প্রতিক অসুস্থতায় পরিবর্তিত হতে পারে। একটি অস্বাভাবিক ফলের পর পুনরায় পরীক্ষা লাগতে পারে; ফল একা গর্ভধারণের নিশ্চয়তা বা অসম্ভবতা নির্ধারণ করে না।'
WHERE id='test-batch2-semen';

UPDATE diagnostic_tests SET
description_bn='CSF analysis পরীক্ষায় মস্তিষ্ক ও মেরুদণ্ডের চারপাশের cerebrospinal fluid-এর চাপ, চেহারা, কোষ, protein, glucose এবং প্রয়োজন অনুযায়ী জীবাণু বা অন্যান্য উপাদান পরীক্ষা করা হয়।',
description_en='Analyses cerebrospinal fluid (CSF) surrounding the brain and spinal cord, including opening pressure, appearance, cell counts, protein, glucose, and selected microbiological or other studies.',
preparation_bn='সাধারণত চিকিৎসকের তত্ত্বাবধানে lumbar puncture-এর মাধ্যমে নমুনা নেওয়া হয়। রক্তপাতের সমস্যা, anticoagulant বা antiplatelet ওষুধ, অ্যালার্জি, সংক্রমণ ও পূর্বের মেরুদণ্ডের সমস্যার তথ্য আগে জানান। এটি নিজে থেকে সংগ্রহের পরীক্ষা নয়।',
preparation_en='CSF is generally collected by lumbar puncture under clinical supervision. Before the procedure, report bleeding disorders, anticoagulant or antiplatelet medicines, allergies, infection, and prior spinal problems. This is not a self-collection test.',
sample_type_bn='Lumbar puncture-এর মাধ্যমে সংগৃহীত cerebrospinal fluid (CSF)',
clinical_purpose_bn='Meningitis বা encephalitis, subarachnoid haemorrhage, inflammatory বা demyelinating disease এবং নির্বাচিত neurological অবস্থার মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='কোষ, protein ও glucose-এর ফল সংক্রমণ, প্রদাহ, রক্তপাত এবং নমুনায় রক্ত মিশে যাওয়ার প্রভাব বিবেচনায় ব্যাখ্যা করতে হয়। Culture বা molecular test-এর ফল আসতে আলাদা সময় লাগতে পারে।'
WHERE id='test-batch2-csf';

UPDATE diagnostic_tests SET
description_bn='Pleural fluid analysis-এ ফুসফুসের আবরণী দুই স্তরের মাঝের তরল পরীক্ষা করা হয়। তরলের protein, LDH, glucose, pH, কোষ এবং প্রয়োজন অনুযায়ী জীবাণু বা malignant cell দেখা হয়।',
description_en='Examines fluid from the pleural space, assessing protein, LDH, glucose, pH, cells, and selected microbiological or cytological features.',
preparation_bn='Thoracentesis-এর মাধ্যমে প্রশিক্ষিত চিকিৎসক নমুনা সংগ্রহ করেন। রক্ত পাতলা করার ওষুধ, রক্তপাতের সমস্যা, অ্যালার্জি ও শ্বাসকষ্টের তথ্য আগে জানান। নমুনার বিভিন্ন পরীক্ষার জন্য আলাদা পাত্র লাগতে পারে।',
preparation_en='A trained clinician collects the specimen by thoracentesis. Report blood-thinning medicines, bleeding disorders, allergies, and breathing symptoms beforehand. Different tests may require separate collection tubes.',
sample_type_bn='Thoracentesis-এর মাধ্যমে সংগৃহীত pleural fluid',
clinical_purpose_bn='Pleural effusion-এর কারণ—যেমন সংক্রমণ, heart failure, malignancy বা প্রদাহ—নির্ণয়ে সহায়তা এবং transudate ও exudate পার্থক্য করতে ব্যবহৃত হয়।',
result_context_bn='ফল serum protein ও LDH, নমুনার pH, culture, cytology এবং imaging-এর সঙ্গে ব্যাখ্যা করা হয়। নমুনা সংগ্রহের পদ্ধতি ও দ্রুত প্রক্রিয়াকরণ বিশেষত pH ফলের জন্য গুরুত্বপূর্ণ।'
WHERE id='test-batch2-pleural';

UPDATE diagnostic_tests SET
description_bn='Ascitic বা peritoneal fluid analysis-এ পেটের গহ্বরে জমা তরল পরীক্ষা করা হয়। কোষ গণনা, albumin, protein এবং প্রয়োজন অনুযায়ী culture বা cytology করা হতে পারে।',
description_en='Analyses fluid accumulated in the peritoneal cavity, including cell count, albumin, protein, and selected culture or cytology studies.',
preparation_bn='Paracentesis-এর মাধ্যমে চিকিৎসক নমুনা সংগ্রহ করেন। রক্তপাতের সমস্যা, anticoagulant ওষুধ, অ্যালার্জি, জ্বর ও পেটব্যথার তথ্য জানান। Culture প্রয়োজন হলে নমুনা সংগ্রহের সময় নির্ধারিত blood-culture bottle-এ inoculation করা হতে পারে।',
preparation_en='A clinician collects the sample by paracentesis. Report bleeding disorders, anticoagulants, allergies, fever, and abdominal pain. When culture is required, bedside inoculation into designated blood-culture bottles may be performed.',
sample_type_bn='Paracentesis-এর মাধ্যমে সংগৃহীত ascitic/peritoneal fluid',
clinical_purpose_bn='নতুন বা অবনতিশীল ascites-এর কারণ অনুসন্ধান, spontaneous bacterial peritonitis শনাক্ত এবং portal hypertension-সম্পর্কিত ascites মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='Ascitic fluid neutrophil count, serum-ascites albumin gradient (SAAG), protein ও culture একত্রে ব্যাখ্যা করা হয়। Culture negative হলেও সংক্রমণ পুরোপুরি বাদ যায় না; clinical condition গুরুত্বপূর্ণ।'
WHERE id='test-batch2-ascitic';

UPDATE diagnostic_tests SET
description_bn='Synovial fluid analysis-এ জয়েন্টের ভেতরের তরল পরীক্ষা করা হয়। তরলের চেহারা, কোষ গণনা, crystal এবং প্রয়োজন অনুযায়ী Gram stain ও culture করা হয়।',
description_en='Examines fluid from a joint, including its appearance, cell count, crystal analysis, and, when indicated, Gram stain and culture.',
preparation_bn='Arthrocentesis-এর মাধ্যমে চিকিৎসক নমুনা নেন। anticoagulant বা antiplatelet ওষুধ, রক্তপাতের সমস্যা, অ্যালার্জি, জ্বর এবং জয়েন্টে লালভাব বা ব্যথার তথ্য জানান। সংক্রমণের সন্দেহ থাকলে নমুনা দ্রুত পরীক্ষাগারে পাঠানো জরুরি।',
preparation_en='A clinician obtains the sample by arthrocentesis. Report anticoagulant or antiplatelet medicines, bleeding disorders, allergies, fever, and joint redness or pain. When infection is suspected, prompt specimen transport is important.',
sample_type_bn='Arthrocentesis-এর মাধ্যমে সংগৃহীত synovial fluid',
clinical_purpose_bn='Septic arthritis, gout বা calcium pyrophosphate crystal arthritis এবং অন্যান্য inflammatory বা non-inflammatory joint disease-এর পার্থক্য নির্ণয়ে ব্যবহৃত হয়।',
result_context_bn='Crystal পাওয়া গেলেও একই সঙ্গে joint infection থাকতে পারে। Cell count, differential, crystal microscopy, Gram stain ও culture একত্রে clinical findings-এর সঙ্গে ব্যাখ্যা করতে হয়।'
WHERE id='test-batch2-synovial';

UPDATE diagnostic_tests SET
description_bn='Stool ova and parasite পরীক্ষা মলে পরজীবীর ডিম, cyst, trophozoite বা অন্যান্য parasite শনাক্তের জন্য মাইক্রোস্কোপিক পরীক্ষা।',
description_en='Microscopic examination of stool for parasite eggs, cysts, trophozoites, or other intestinal parasite forms.',
preparation_bn='পরিষ্কার, শুকনো ও নির্ধারিত পাত্রে মল সংগ্রহ করুন; প্রস্রাব, পানি বা toilet cleaner যেন না মেশে। একাধিক দিনে একাধিক নমুনা দিতে বলা হতে পারে। laxative, barium বা সাম্প্রতিক antiparasitic ওষুধের তথ্য জানান।',
preparation_en='Collect stool in the supplied clean, dry container, avoiding contamination with urine, water, or toilet cleaner. Samples from multiple days may be requested. Report laxatives, barium, and recent antiparasitic medicines.',
sample_type_bn='পরিষ্কার পাত্রে সংগৃহীত তাজা মল; প্রয়োজন অনুযায়ী একাধিক নমুনা',
clinical_purpose_bn='দীর্ঘস্থায়ী বা সংক্রমণজনিত ডায়রিয়া, পেটের অস্বস্তি এবং intestinal parasitic infection সন্দেহে পরজীবী শনাক্তে ব্যবহৃত হয়।',
result_context_bn='একটি নমুনায় পরজীবী না পাওয়া গেলেও সংক্রমণ পুরোপুরি বাদ যায় না; পরজীবীর জীবনচক্র ও অনিয়মিত নিঃসরণের কারণে একাধিক নমুনা লাগতে পারে। প্রয়োজন অনুযায়ী antigen বা molecular test করা হয়।'
WHERE id='test-batch2-stoolop';

UPDATE diagnostic_tests SET
description_bn='Stool reducing substances পরীক্ষা মলে reducing sugar-এর উপস্থিতি শনাক্ত করে। এটি বিশেষত শিশুদের carbohydrate malabsorption-এর সম্ভাবনা মূল্যায়নে ব্যবহৃত একটি সহায়ক পরীক্ষা।',
description_en='Screens stool for reducing sugars and may support evaluation of carbohydrate malabsorption, particularly in infants and young children.',
preparation_bn='পরীক্ষাগারের সরবরাহকৃত পরিষ্কার পাত্রে তাজা মল সংগ্রহ করুন। প্রস্রাব বা পানি মেশাবেন না এবং নমুনা দ্রুত জমা দিন; সংরক্ষণের নিয়ম পরীক্ষাগার থেকে জেনে নিন। সাম্প্রতিক খাবার ও ওষুধের তথ্য জানান।',
preparation_en='Collect fresh stool in the laboratory-provided clean container. Avoid urine or water contamination and submit promptly; confirm storage requirements with the laboratory. Report recent diet and medicines.',
sample_type_bn='পরিষ্কার পাত্রে সংগৃহীত তাজা মল',
clinical_purpose_bn='বিশেষত শিশুদের lactose বা অন্যান্য carbohydrate malabsorption সন্দেহে প্রাথমিক সহায়ক পরীক্ষা হিসেবে ব্যবহৃত হয়।',
result_context_bn='Positive ফল carbohydrate malabsorption নিশ্চিত করে না; বয়স, খাদ্য, stool pH, উপসর্গ এবং প্রয়োজনে নির্দিষ্ট breath বা enzyme test-এর সঙ্গে মূল্যায়ন করতে হয়।'
WHERE id='test-batch2-stoolreducing';

UPDATE diagnostic_tests SET
description_bn='Fecal calprotectin পরীক্ষা মলে calprotectin নামের প্রদাহ-সম্পর্কিত প্রোটিনের মাত্রা মাপে। অন্ত্রের neutrophil-জনিত প্রদাহ হলে এর মাত্রা বাড়তে পারে।',
description_en='Measures calprotectin, an inflammation-associated protein in stool that can rise with neutrophil-driven intestinal inflammation.',
preparation_bn='পরিষ্কার পাত্রে মল সংগ্রহ করুন এবং প্রস্রাব বা toilet water মেশাবেন না। NSAID, proton-pump inhibitor, সাম্প্রতিক gastrointestinal infection ও ব্যবহৃত ওষুধের তথ্য চিকিৎসককে জানান; নিজে থেকে ওষুধ বন্ধ করবেন না।',
preparation_en='Collect stool in a clean container without urine or toilet-water contamination. Report NSAIDs, proton-pump inhibitors, recent gastrointestinal infection, and medicines; do not stop medication without advice.',
sample_type_bn='পরিষ্কার পাত্রে সংগৃহীত মল',
clinical_purpose_bn='Inflammatory bowel disease (IBD) ও irritable bowel syndrome-এর মতো অবস্থার পার্থক্য করতে সহায়তা এবং IBD-এর প্রদাহ ও চিকিৎসার প্রতিক্রিয়া পর্যবেক্ষণে ব্যবহৃত হয়।',
result_context_bn='সংক্রমণ, NSAID ব্যবহার ও অন্যান্য অন্ত্রের প্রদাহেও calprotectin বাড়তে পারে। সীমান্তবর্তী বা অপ্রত্যাশিত ফল উপসর্গ ও চিকিৎসকের মূল্যায়নের ভিত্তিতে পুনরায় পরীক্ষা করা হতে পারে।'
WHERE id='test-batch2-calprotectin';

UPDATE diagnostic_tests SET
description_bn='Fecal fat পরীক্ষা মলে চর্বির পরিমাণ বা উপস্থিতি মূল্যায়ন করে। খাবারের চর্বি ঠিকমতো হজম বা শোষিত না হলে মলে চর্বি বেড়ে যেতে পারে।',
description_en='Assesses the amount or presence of fat in stool. Increased stool fat can occur when dietary fat is not properly digested or absorbed.',
preparation_bn='পরীক্ষার ধরন অনুযায়ী নির্দিষ্ট খাদ্যাভ্যাস বজায় রাখা এবং কখনও কয়েক দিনের মল সংগ্রহের প্রয়োজন হতে পারে। চিকিৎসক বা পরীক্ষাগারের নির্দেশ ছাড়া খাদ্যে চর্বি কমাবেন বা supplement বন্ধ করবেন না।',
preparation_en='Depending on the method, a specified dietary fat intake and collection over several days may be required. Do not restrict dietary fat or stop supplements unless instructed by the clinician or laboratory.',
sample_type_bn='Spot stool অথবা নির্ধারিত সময়ের সম্পূর্ণ সংগৃহীত মল',
clinical_purpose_bn='Steatorrhea ও fat malabsorption মূল্যায়ন এবং pancreatic insufficiency বা small-intestinal malabsorption-এর সম্ভাবনা অনুসন্ধানে ব্যবহৃত হয়।',
result_context_bn='মলে চর্বি বৃদ্ধি pancreatic, biliary বা intestinal সমস্যায় হতে পারে। সংগ্রহের সম্পূর্ণতা, খাদ্যগ্রহণ ও পরীক্ষাপদ্ধতি ফলকে প্রভাবিত করে; অন্যান্য পরীক্ষা দিয়ে কারণ নির্ধারণ করা হয়।'
WHERE id='test-batch2-fecalfat';

UPDATE diagnostic_tests SET
description_bn='H. pylori stool antigen পরীক্ষা মলে Helicobacter pylori ব্যাকটেরিয়ার antigen শনাক্ত করে। এটি পাকস্থলীর H. pylori সংক্রমণ নির্ণয় এবং চিকিৎসার পর সংক্রমণ নির্মূল হয়েছে কি না যাচাইয়ে ব্যবহৃত হয়।',
description_en='Detects Helicobacter pylori antigens in stool and is used to identify active infection and confirm eradication after treatment.',
preparation_bn='সাধারণত proton-pump inhibitor অন্তত ২ সপ্তাহ এবং antibiotic বা bismuth অন্তত ৪ সপ্তাহ বন্ধ থাকার পর পরীক্ষা বেশি নির্ভরযোগ্য হতে পারে; তবে ওষুধ কেবল চিকিৎসকের নির্দেশে সাময়িক বন্ধ করবেন। পরীক্ষাগারের নির্দেশ অনুসরণ করুন।',
preparation_en='Testing is generally more reliable after withholding proton-pump inhibitors for about 2 weeks and antibiotics or bismuth for about 4 weeks; stop medicines only under clinician guidance. Follow laboratory instructions.',
sample_type_bn='পরিষ্কার, শুকনো পাত্রে সংগৃহীত মল',
clinical_purpose_bn='সক্রিয় H. pylori সংক্রমণ শনাক্ত এবং eradication therapy-র পর সংক্রমণ নির্মূল হয়েছে কি না নিশ্চিত করতে ব্যবহৃত হয়।',
result_context_bn='PPI, antibiotic বা bismuth ব্যবহারে false-negative হতে পারে। চিকিৎসা শেষ হওয়ার অন্তত ৪ সপ্তাহ পর এবং PPI বন্ধের উপযুক্ত বিরতি রেখে test-of-cure করা হয়; antibody test দিয়ে eradication নিশ্চিত করা যায় না।'
WHERE id='test-batch2-hpyloristool';

UPDATE diagnostic_tests SET
description_bn='Urea breath test-এ নির্দিষ্ট isotope-যুক্ত urea পান করানোর পর নিঃশ্বাসে carbon dioxide-এর isotope মাপা হয়। H. pylori ব্যাকটেরিয়ার urease enzyme থাকলে পরীক্ষার সংকেত তৈরি হয়।',
description_en='After ingestion of isotope-labelled urea, the test measures labelled carbon dioxide in breath. Urease produced by H. pylori generates the test signal.',
preparation_bn='পরীক্ষার আগে সাধারণত নির্দিষ্ট সময় উপবাস করতে হয়। PPI প্রায় ২ সপ্তাহ এবং antibiotic বা bismuth প্রায় ৪ সপ্তাহ বন্ধ রাখার প্রয়োজন হতে পারে; চিকিৎসকের অনুমতি ছাড়া কোনো ওষুধ বন্ধ করবেন না। পরীক্ষাগারের নির্দিষ্ট নিয়ম মানুন।',
preparation_en='A fasting period is usually required. Proton-pump inhibitors may need to be withheld for about 2 weeks and antibiotics or bismuth for about 4 weeks; do not stop medicines without clinician approval. Follow the laboratory protocol.',
sample_type_bn='নির্ধারিত urea দ্রবণ গ্রহণের আগে ও পরে সংগৃহীত নিঃশ্বাসের নমুনা',
clinical_purpose_bn='সক্রিয় H. pylori সংক্রমণ শনাক্ত এবং চিকিৎসার পর eradication নিশ্চিত করতে ব্যবহৃত হয়।',
result_context_bn='PPI, antibiotic ও bismuth false-negative ফল দিতে পারে। চিকিৎসা শেষ হওয়ার অন্তত ৪ সপ্তাহ পর এবং PPI থেকে উপযুক্ত বিরতির পর test-of-cure করা হয়; ফল উপসর্গ ও চিকিৎসার ইতিহাসের সঙ্গে ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-breathurea';

UPDATE diagnostic_tests SET
description_bn='Fecal immunochemical test (FIT) মলে মানুষের haemoglobin শনাক্ত করে। এটি অন্ত্রের নিচের অংশ থেকে অল্প পরিমাণ রক্তপাত খুঁজে পেতে ব্যবহৃত হয়।',
description_en='Detects human haemoglobin in stool and is used to identify small amounts of bleeding, particularly from the lower gastrointestinal tract.',
preparation_bn='সাধারণত বিশেষ খাদ্যনিয়ন্ত্রণ বা উপবাস লাগে না। নির্ধারিত kit দিয়ে মলের নমুনা সংগ্রহ করুন এবং নির্দেশিত সময়ের মধ্যে জমা দিন। দৃশ্যমান রক্তপাত, মাসিক বা পাইলসের উপসর্গ থাকলে চিকিৎসককে জানান।',
preparation_en='Usually no dietary restriction or fasting is required. Collect the sample using the supplied kit and return it within the specified period. Tell the clinician about visible bleeding, menstruation, or haemorrhoid symptoms.',
sample_type_bn='নির্ধারিত FIT collection kit-এ সংগৃহীত মলের অল্প অংশ',
clinical_purpose_bn='উপসর্গহীন প্রাপ্তবয়স্কদের colorectal cancer screening programme-এ এবং নির্বাচিত ক্ষেত্রে অন্ত্রের রক্তপাতের প্রাথমিক অনুসন্ধানে ব্যবহৃত হয়।',
result_context_bn='Positive FIT হলে রক্তপাতের উৎস নির্ণয়ে সাধারণত colonoscopy প্রয়োজন। Negative ফল colorectal cancer পুরোপুরি বাদ দেয় না; উপসর্গ বা iron-deficiency anaemia থাকলে চিকিৎসকের মূল্যায়ন জরুরি।'
WHERE id='test-batch2-fit';
COMMIT;