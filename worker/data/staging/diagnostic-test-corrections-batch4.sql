-- Staging-only diagnostic test content corrections: batch 4.
-- Urine protein, chemistry and microscopy tests.
BEGIN;
UPDATE diagnostic_tests SET
description_bn='Urine albumin-to-creatinine ratio (UACR) পরীক্ষায় প্রস্রাবে albumin ও creatinine-এর অনুপাত মাপা হয়। এটি অল্প পরিমাণ albumin নিঃসরণ শনাক্ত করে কিডনির ক্ষতির প্রাথমিক ইঙ্গিত দিতে পারে।',
description_en='Measures the ratio of albumin to creatinine in urine. UACR detects moderately increased urinary albumin and can provide an early indicator of kidney damage.',
preparation_bn='সাধারণত সকালে প্রথম প্রস্রাবের নমুনা পছন্দ করা হয়; যেকোনো সময়ের spot sample-ও ব্যবহার হতে পারে। নমুনার আগে অতিরিক্ত ব্যায়াম এড়িয়ে চলুন। জ্বর, মূত্রনালির সংক্রমণ, মাসিক বা সাম্প্রতিক অসুস্থতার কথা জানান।',
preparation_en='A first-morning urine sample is often preferred, though a spot sample may be used. Avoid strenuous exercise before collection and report fever, urinary infection, menstruation, or recent illness.',
sample_type_bn='পরিষ্কার পাত্রে সংগৃহীত spot urine; সম্ভব হলে প্রথম সকালের মধ্যধারার প্রস্রাব',
clinical_purpose_bn='ডায়াবেটিস, উচ্চ রক্তচাপ ও দীর্ঘস্থায়ী কিডনি রোগে albuminuria শনাক্ত এবং কিডনির ঝুঁকি ও চিকিৎসার প্রতিক্রিয়া পর্যবেক্ষণে ব্যবহৃত হয়।',
result_context_bn='UACR সাময়িকভাবে জ্বর, সংক্রমণ, ব্যায়াম, মাসিক বা অনিয়ন্ত্রিত রক্তচাপে বাড়তে পারে। অস্বাভাবিক ফল সাধারণত পুনরায় পরীক্ষা ও eGFR-এর সঙ্গে মূল্যায়ন করা হয়।'
WHERE id='test-batch2-uacr';

UPDATE diagnostic_tests SET
description_bn='Urine microalbumin পরীক্ষা প্রস্রাবে অল্প পরিমাণ albumin শনাক্ত বা পরিমাপ করে। Albumin হলো রক্তের একটি প্রোটিন, যা সুস্থ কিডনি সাধারণত প্রস্রাবে খুব কম যেতে দেয়।',
description_en='Detects or measures small amounts of albumin in urine. Albumin is a blood protein that healthy kidneys normally retain, allowing only very small amounts into urine.',
preparation_bn='প্রথম সকালের মধ্যধারার প্রস্রাব পছন্দনীয় হতে পারে। নমুনা সংগ্রহের আগে অতিরিক্ত ব্যায়াম এড়িয়ে চলুন এবং জ্বর, সংক্রমণ, মাসিক বা সাম্প্রতিক অসুস্থতার তথ্য জানান।',
preparation_en='A first-morning midstream urine sample may be preferred. Avoid strenuous exercise before collection and report fever, infection, menstruation, or recent illness.',
sample_type_bn='পরিষ্কার পাত্রে সংগৃহীত spot urine বা নির্ধারিত সময়ের প্রস্রাব',
clinical_purpose_bn='ডায়াবেটিস ও উচ্চ রক্তচাপসহ কিডনি ক্ষতির ঝুঁকি আছে এমন ব্যক্তির প্রাথমিক albuminuria শনাক্ত ও পর্যবেক্ষণে ব্যবহৃত হয়; সম্ভব হলে UACR পদ্ধতি অগ্রাধিকার পায়।',
result_context_bn='শুধু urine albumin concentration প্রস্রাবের ঘনত্বে প্রভাবিত হয়। তাই creatinine-সহ অনুপাত এবং পুনরাবৃত্ত ফল বিবেচনা করা অধিক উপযোগী।'
WHERE id='test-batch2-microalbumin';

UPDATE diagnostic_tests SET
description_bn='Urine protein-to-creatinine ratio (UPCR) পরীক্ষায় প্রস্রাবে মোট protein ও creatinine-এর অনুপাত মাপা হয়। এটি নির্দিষ্ট সময়ের প্রস্রাব সংগ্রহ ছাড়াই protein loss অনুমান করতে সাহায্য করে।',
description_en='Measures the ratio of total protein to creatinine in urine, helping estimate urinary protein loss without a timed collection.',
preparation_bn='সাধারণত spot urine, অনেক ক্ষেত্রে প্রথম সকালের নমুনা, সংগ্রহ করা হয়। পরিষ্কার পাত্রে মধ্যধারার প্রস্রাব দিন; জ্বর, সংক্রমণ, মাসিক ও কঠোর ব্যায়ামের তথ্য জানান।',
preparation_en='A spot urine sample, often the first morning specimen, is usually collected. Provide a clean-catch midstream sample and report fever, infection, menstruation, or strenuous exercise.',
sample_type_bn='পরিষ্কার পাত্রে সংগৃহীত spot urine; প্রথম সকালের নমুনা উপযোগী হতে পারে',
clinical_purpose_bn='কিডনি রোগে proteinuria শনাক্ত ও মাত্রা পর্যবেক্ষণ এবং নির্বাচিত ক্ষেত্রে nephrotic syndrome বা glomerular disease মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='UPCR প্রস্রাবের ঘনত্বের প্রভাব কিছুটা কমায়, তবে সংক্রমণ, জ্বর, ব্যায়াম ও অন্যান্য সাময়িক কারণে protein বাড়তে পারে। ফল eGFR, UACR ও ক্লিনিক্যাল তথ্যের সঙ্গে ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-upcr';

UPDATE diagnostic_tests SET
description_bn='২৪ ঘণ্টার প্রস্রাবের মোট প্রোটিন পরীক্ষা এক পূর্ণ ২৪ ঘণ্টায় নির্গত প্রস্রাবে মোট protein-এর পরিমাণ মাপে। এটি কিডনি দিয়ে protein ক্ষরণের পরিমাণ নির্ণয়ে ব্যবহৃত হয়।',
description_en='Measures the total amount of protein excreted in urine collected over a complete 24-hour period and helps quantify urinary protein loss.',
preparation_bn='নির্ধারিত সময়ে প্রথম প্রস্রাব টয়লেটে ফেলে সময় লিখে রাখুন; এরপর পরবর্তী ২৪ ঘণ্টার সব প্রস্রাব নির্ধারিত পাত্রে সংগ্রহ করুন, শেষ সময়ে ওই সময়ের প্রস্রাবসহ। কোনো নমুনা বাদ গেলে ল্যাবকে জানান; সংরক্ষণবিধি অনুসরণ করুন।',
preparation_en='At the start time, discard the first urine and record the time. Collect all urine for the next 24 hours, including the final specimen at the end time. Tell the laboratory if any urine is missed and follow storage instructions.',
sample_type_bn='সম্পূর্ণ ২৪ ঘণ্টায় সংগৃহীত প্রস্রাব',
clinical_purpose_bn='Proteinuria-এর পরিমাণ নির্ণয়, nephrotic-range protein loss মূল্যায়ন এবং নির্বাচিত কিডনি রোগের পর্যবেক্ষণে ব্যবহৃত হয়।',
result_context_bn='অসম্পূর্ণ সংগ্রহে ফল ভুলভাবে কম আসতে পারে। দৈনিক protein excretion শরীরের আকার, গর্ভাবস্থা ও ক্লিনিক্যাল পরিস্থিতির সঙ্গে বিবেচনা করা হয়; spot UPCR অনেক ক্ষেত্রে বিকল্প।'
WHERE id='test-batch2-24hprotein';

UPDATE diagnostic_tests SET
description_bn='Urine calcium পরীক্ষা প্রস্রাবে ক্যালসিয়ামের পরিমাণ মাপে। এটি কিডনি দিয়ে calcium নিঃসরণ এবং শরীরের calcium balance মূল্যায়নে সহায়তা করে।',
description_en='Measures calcium excreted in urine and helps assess renal calcium handling and overall calcium balance.',
preparation_bn='পরীক্ষাটি spot urine বা ২৪ ঘণ্টার সংগ্রহ হতে পারে। ২৪ ঘণ্টার পরীক্ষা হলে সব প্রস্রাব নির্ধারিত নিয়মে সংগ্রহ করুন। calcium supplement, vitamin D, diuretic ও খাদ্যাভ্যাসের তথ্য চিকিৎসককে জানান; নিজে থেকে পরিবর্তন করবেন না।',
preparation_en='Testing may use a spot sample or a 24-hour collection. For a timed collection, collect all urine as instructed. Report calcium supplements, vitamin D, diuretics, and dietary factors; do not change them without advice.',
sample_type_bn='Spot urine অথবা সম্পূর্ণ ২৪ ঘণ্টার সংগৃহীত প্রস্রাব',
clinical_purpose_bn='কিডনিতে পাথর হওয়ার ঝুঁকি, hypercalcemia, hypercalciuria এবং calcium বা parathyroid-সম্পর্কিত সমস্যার মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='খাদ্যে calcium ও sodium, পানি গ্রহণ, ওষুধ, বয়স এবং কিডনির কার্যক্ষমতা ফলকে প্রভাবিত করে। পরীক্ষার ধরন ও সংগ্রহের সময় অনুযায়ী রেফারেন্স রেঞ্জ আলাদা।'
WHERE id='test-batch2-urinecalcium';

UPDATE diagnostic_tests SET
description_bn='Urine sodium পরীক্ষা প্রস্রাবে sodium-এর ঘনত্ব বা নির্গমনের পরিমাণ মাপে। এটি কিডনি কীভাবে sodium ও পানি নিয়ন্ত্রণ করছে তা মূল্যায়নে সহায়তা করে।',
description_en='Measures sodium concentration or excretion in urine and helps assess how the kidneys regulate sodium and water.',
preparation_bn='পরীক্ষাটি spot urine বা ২৪ ঘণ্টার সংগ্রহ হতে পারে। লবণ গ্রহণ, বমি বা ডায়রিয়া, পানিশূন্যতা এবং diuretic-সহ সব ওষুধের তথ্য জানান। চিকিৎসকের নির্দেশ ছাড়া খাদ্য বা ওষুধ পরিবর্তন করবেন না।',
preparation_en='Testing may use a spot sample or a 24-hour collection. Report salt intake, vomiting or diarrhoea, dehydration, and all medicines including diuretics. Do not change diet or medication without advice.',
sample_type_bn='Spot urine অথবা সম্পূর্ণ ২৪ ঘণ্টার সংগৃহীত প্রস্রাব',
clinical_purpose_bn='Hyponatremia বা sodium imbalance-এর কারণ অনুসন্ধান, volume status মূল্যায়ন এবং কিডনির sodium handling বোঝার জন্য ব্যবহৃত হয়।',
result_context_bn='Urine sodium একা শরীরের পানির অবস্থা নির্ধারণ করে না। সাম্প্রতিক saline বা diuretic, কিডনির রোগ, খাদ্যগ্রহণ ও রক্তের sodium-এর সঙ্গে মিলিয়ে ব্যাখ্যা করতে হয়।'
WHERE id='test-batch2-urinesodium';

UPDATE diagnostic_tests SET
description_bn='Urine potassium পরীক্ষা প্রস্রাবে potassium-এর ঘনত্ব বা নির্গমনের পরিমাণ মাপে। এটি কিডনি potassium ধরে রাখছে নাকি বেশি বের করে দিচ্ছে তা বুঝতে সাহায্য করে।',
description_en='Measures urinary potassium concentration or excretion and helps determine whether the kidneys are conserving or losing potassium.',
preparation_bn='Spot urine বা ২৪ ঘণ্টার প্রস্রাব নেওয়া হতে পারে। potassium supplement, diuretic, বমি, ডায়রিয়া ও খাদ্যাভ্যাসের তথ্য জানান। চিকিৎসকের পরামর্শ ছাড়া potassium বা ওষুধের মাত্রা পরিবর্তন করবেন না।',
preparation_en='A spot or 24-hour urine sample may be used. Report potassium supplements, diuretics, vomiting, diarrhoea, and dietary factors. Do not change potassium intake or medicines without medical advice.',
sample_type_bn='Spot urine অথবা সম্পূর্ণ ২৪ ঘণ্টার সংগৃহীত প্রস্রাব',
clinical_purpose_bn='রক্তে potassium কম বা বেশি হওয়ার কারণ অনুসন্ধান এবং renal potassium loss বা potassium conservation মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='ফল রক্তের potassium, acid-base balance, kidney function, urine flow ও ওষুধের সঙ্গে ব্যাখ্যা করা হয়। Spot ও ২৪ ঘণ্টার পরীক্ষার ব্যাখ্যা এক নয়।'
WHERE id='test-batch2-urinepotassium';

UPDATE diagnostic_tests SET
description_bn='Urine ketone পরীক্ষা প্রস্রাবে ketone body শনাক্ত বা পরিমাপ করে। শরীর পর্যাপ্ত glucose ব্যবহার করতে না পারলে বা carbohydrate কম পেলে চর্বি ভেঙে ketone তৈরি করে।',
description_en='Detects or measures ketone bodies in urine. The body produces ketones when it relies more heavily on fat for energy, such as during insufficient glucose availability or low carbohydrate intake.',
preparation_bn='সাধারণত বিশেষ প্রস্তুতি লাগে না। ডায়াবেটিস, রক্তের glucose, বমি, জ্বর, উপবাস, কম carbohydrate খাদ্যাভ্যাস এবং ব্যবহৃত ওষুধের তথ্য জানান। ডায়াবেটিসের সঙ্গে অসুস্থতা বা বমি থাকলে জরুরি চিকিৎসা নির্দেশনা অনুসরণ করুন।',
preparation_en='Usually no special preparation is required. Report diabetes, blood glucose, vomiting, fever, fasting, low-carbohydrate diet, and medicines. If diabetes is accompanied by illness or vomiting, follow urgent sick-day medical advice.',
sample_type_bn='তাজা spot urine, পরিষ্কার পাত্রে সংগৃহীত',
clinical_purpose_bn='ডায়াবেটিসে ketoacidosis-এর সম্ভাবনা মূল্যায়নে সহায়ক, এবং দীর্ঘ উপবাস, বমি বা carbohydrate ঘাটতিতে ketone উৎপাদন শনাক্তে ব্যবহৃত হয়।',
result_context_bn='Urine ketone রক্তের ketone-এর তুলনায় বিলম্বে পরিবর্তিত হতে পারে এবং dehydration-এ ঘনত্ব প্রভাবিত হয়। Diabetic ketoacidosis সন্দেহে blood beta-hydroxybutyrate ও acid-base পরীক্ষা অধিক গুরুত্বপূর্ণ; urine result একা যথেষ্ট নয়।'
WHERE id='test-batch2-urineketones';

UPDATE diagnostic_tests SET
description_bn='Urine bilirubin পরীক্ষা প্রস্রাবে conjugated bilirubin আছে কি না শনাক্ত করে। স্বাভাবিক অবস্থায় bilirubin প্রস্রাবে থাকে না; লিভার বা পিত্তনালির সমস্যায় এটি দেখা যেতে পারে।',
description_en='Detects conjugated bilirubin in urine. Bilirubin is normally absent from urine, but may appear with certain liver or bile-duct disorders.',
preparation_bn='সাধারণত উপবাস লাগে না। পরিষ্কার পাত্রে তাজা মধ্যধারার প্রস্রাব দিন এবং নমুনা দ্রুত পরীক্ষাগারে পাঠান; আলোতে দীর্ঘক্ষণ রাখলে ফল প্রভাবিত হতে পারে। জন্ডিস, গাঢ় প্রস্রাব ও ব্যবহৃত ওষুধের তথ্য জানান।',
preparation_en='Fasting is usually unnecessary. Provide a fresh clean-catch midstream sample and deliver it promptly; prolonged light exposure can affect the result. Report jaundice, dark urine, and medicines.',
sample_type_bn='তাজা পরিষ্কার মধ্যধারার spot urine',
clinical_purpose_bn='জন্ডিস, লিভারের রোগ বা পিত্তনালির বাধার প্রাথমিক মূল্যায়নে urinalysis-এর অংশ হিসেবে ব্যবহৃত হয়।',
result_context_bn='Positive urine bilirubin conjugated hyperbilirubinemia-এর ইঙ্গিত দিতে পারে, তবে serum bilirubin, liver enzymes ও clinical assessment প্রয়োজন। কিছু ওষুধ ও নমুনা-সংক্রান্ত কারণে ফল প্রভাবিত হতে পারে।'
WHERE id='test-batch2-urinebilirubin';

UPDATE diagnostic_tests SET
description_bn='Urine urobilinogen পরীক্ষা প্রস্রাবে urobilinogen-এর পরিমাণ বা উপস্থিতি মূল্যায়ন করে। অন্ত্রে bilirubin থেকে urobilinogen তৈরি হয়; এর কিছু অংশ রক্তে শোষিত হয়ে প্রস্রাবে বের হয়।',
description_en='Assesses urobilinogen in urine. Urobilinogen is formed from bilirubin in the intestine; some is reabsorbed and excreted in urine.',
preparation_bn='সাধারণত বিশেষ প্রস্তুতি লাগে না। তাজা প্রস্রাব পরিষ্কার পাত্রে সংগ্রহ করে দ্রুত পরীক্ষা করানো উচিত; আলো ও দীর্ঘ সংরক্ষণে urobilinogen কমে যেতে পারে। লিভার বা রক্তের রোগ এবং ওষুধের তথ্য জানান।',
preparation_en='Usually no special preparation is required. Collect fresh urine in a clean container and test promptly; light exposure and prolonged storage can reduce urobilinogen. Report liver or blood disorders and medicines.',
sample_type_bn='তাজা spot urine',
clinical_purpose_bn='জন্ডিসের ধরন, লিভারের কার্যক্রম এবং লোহিত রক্তকণিকা অতিরিক্ত ভাঙার সম্ভাবনা মূল্যায়নে urinalysis-এর সহায়ক অংশ হিসেবে ব্যবহৃত হয়।',
result_context_bn='Urobilinogen কম বা বেশি হওয়ার একাধিক কারণ রয়েছে এবং urine bilirubin-এর ফলের সঙ্গে একত্রে বিবেচনা করা হয়। নমুনা সংরক্ষণ, ওষুধ ও পরীক্ষাপদ্ধতি ফলকে প্রভাবিত করতে পারে।'
WHERE id='test-batch2-urobilinogen';

UPDATE diagnostic_tests SET
description_bn='Urine cytology পরীক্ষায় প্রস্রাবের মধ্যে থাকা কোষ মাইক্রোস্কোপে পরীক্ষা করা হয়। বিশেষভাবে মূত্রথলি ও মূত্রনালির আবরণী কোষে ক্যানসারজনিত বা অস্বাভাবিক পরিবর্তন খোঁজা হয়।',
description_en='Examines cells shed into urine under a microscope, looking particularly for malignant or abnormal cells from the lining of the bladder and urinary tract.',
preparation_bn='সাধারণত catheter দিয়ে নেওয়া নমুনার বদলে পরিষ্কার পাত্রে সদ্য সংগৃহীত প্রস্রাব দেওয়া হয়; অনেক সময় একাধিক দিনের নমুনা লাগে। নমুনা সংগ্রহ ও সংরক্ষণের নির্দিষ্ট নিয়ম পরীক্ষাগারের কাছ থেকে জেনে নিন।',
preparation_en='A freshly voided clean-catch specimen is commonly preferred over a catheter specimen; samples from more than one day may be requested. Obtain the laboratory’s specific collection and preservation instructions.',
sample_type_bn='সদ্য সংগৃহীত প্রস্রাব; পরীক্ষাগারের নির্দেশ অনুযায়ী এক বা একাধিক নমুনা',
clinical_purpose_bn='বিশেষত urothelial carcinoma সন্দেহে, পরিচিত bladder cancer-এর পর্যবেক্ষণে এবং দৃশ্যমান বা অদৃশ্য hematuria-এর মূল্যায়নে অন্যান্য পরীক্ষার সঙ্গে ব্যবহৃত হয়।',
result_context_bn='Negative cytology ক্যানসার সম্পূর্ণ বাদ দেয় না, বিশেষত low-grade tumor-এ কোষ শনাক্ত নাও হতে পারে। ফল cystoscopy, imaging ও clinical findings-এর সঙ্গে ব্যাখ্যা করতে হয়।'
WHERE id='test-batch2-urinecytology';
COMMIT;