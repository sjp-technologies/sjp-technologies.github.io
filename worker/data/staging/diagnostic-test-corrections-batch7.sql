-- Staging-only diagnostic test content corrections: batch 7.
-- Selected infectious serology and viral monitoring tests.
BEGIN;
UPDATE diagnostic_tests SET
description_bn='Chikungunya IgM পরীক্ষা রক্তে chikungunya virus-এর বিরুদ্ধে তৈরি IgM antibody শনাক্ত করে। উপসর্গ শুরুর কয়েক দিন পর antibody তৈরি হওয়ায় রোগের পর্যায় অনুযায়ী পরীক্ষার উপযোগিতা বদলায়।',
description_en='Detects IgM antibodies against chikungunya virus. Antibodies develop after the early phase of illness, so test performance depends on timing.',
preparation_bn='সাধারণত উপবাস লাগে না। জ্বর ও গিঁটে ব্যথা শুরুর তারিখ, ভ্রমণ এবং dengue বা অন্য arboviral infection-এর সম্ভাবনা জানান। খুব শুরুর দিকে IgM negative হতে পারে; চিকিৎসক প্রয়োজনমতো পরে পুনরায় পরীক্ষা বা PCR দিতে পারেন।',
preparation_en='Fasting is usually unnecessary. Report the onset of fever and joint pain, travel, and possible dengue or other arboviral exposure. IgM may be negative early; repeat serology or PCR may be considered by the clinician.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='উপসর্গ ও epidemiological exposure-এর ভিত্তিতে chikungunya infection-এর serological evidence শনাক্তে ব্যবহৃত হয়।',
result_context_bn='IgM কিছু সময় স্থায়ী থাকতে পারে এবং অন্য alphavirus-এর সঙ্গে cross-reaction হতে পারে। Positive ফল সাম্প্রতিক সংক্রমণের পক্ষে গেলেও একা নিশ্চিত নয়; illness day ও প্রয়োজনমতো confirmatory test বিবেচ্য।'
WHERE id='test-batch2-chikungunya';

UPDATE diagnostic_tests SET
description_bn='Leptospira IgM পরীক্ষা রক্তে Leptospira জীবাণুর বিরুদ্ধে তৈরি IgM antibody শনাক্ত করে। এটি leptospirosis-এর সাম্প্রতিক সংক্রমণের serological evidence দিতে পারে।',
description_en='Detects IgM antibodies to Leptospira and may provide serological evidence of recent leptospirosis.',
preparation_bn='সাধারণত উপবাস লাগে না। জ্বর, পেশিব্যথা, চোখ লাল হওয়া, বন্যার পানি বা প্রাণীর প্রস্রাবের সংস্পর্শ এবং উপসর্গ শুরুর তারিখ জানান। রোগের প্রথম দিকে antibody তৈরি না হওয়ায় negative হতে পারে।',
preparation_en='Fasting is usually unnecessary. Report fever, muscle pain, red eyes, exposure to floodwater or animal urine, and symptom onset. Antibodies may not yet be detectable early in illness.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='Leptospirosis সন্দেহে serological evidence শনাক্তে ব্যবহৃত হয়; রোগের পর্যায় ও স্থানীয় পরীক্ষাপদ্ধতি অনুযায়ী PCR বা MAT-এর প্রয়োজন হতে পারে।',
result_context_bn='IgM cross-reaction ও false-positive হতে পারে; খুব তাড়াতাড়ি পরীক্ষায় negative ফলও সম্ভব। Clinical findings, exposure history এবং প্রয়োজনমতো paired sera বা confirmatory assay-এর সঙ্গে ব্যাখ্যা করতে হয়।'
WHERE id='test-batch2-leptospira';

UPDATE diagnostic_tests SET
description_bn='H. pylori antibody পরীক্ষা রক্তে Helicobacter pylori-এর বিরুদ্ধে তৈরি antibody শনাক্ত করে। এটি পূর্বে বা বর্তমানে সংস্পর্শের ইঙ্গিত দিতে পারে, কিন্তু সক্রিয় সংক্রমণ নির্ভরযোগ্যভাবে আলাদা করতে পারে না।',
description_en='Detects antibodies to Helicobacter pylori in blood. Antibodies may reflect current or previous exposure and cannot reliably distinguish active from past infection.',
preparation_bn='সাধারণত উপবাস লাগে না। আগে H. pylori-এর চিকিৎসা নেওয়া হয়েছে কি না জানান। চিকিৎসার পরও antibody দীর্ঘদিন positive থাকতে পারে; সক্রিয় সংক্রমণ বা eradication যাচাইয়ে stool antigen বা urea breath test বেশি উপযোগী।',
preparation_en='Fasting is usually unnecessary. Report any previous H. pylori treatment. Antibodies can remain positive long after eradication; stool antigen or urea breath testing is preferred for active infection or test-of-cure.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum বা plasma—assay অনুযায়ী',
clinical_purpose_bn='H. pylori exposure-এর serological evidence মূল্যায়নে সীমিত ক্ষেত্রে ব্যবহৃত হয়; সক্রিয় সংক্রমণ নির্ণয় বা চিকিৎসা সফলতা যাচাইয়ের জন্য একে একক পরীক্ষা হিসেবে ব্যবহার করা উচিত নয়।',
result_context_bn='Positive antibody ফল পূর্বের সংক্রমণ থেকেও হতে পারে এবং চিকিৎসার পর negative হতে সময় লাগে। উপসর্গ, ঝুঁকি ও active-infection test-এর সঙ্গে ফল বিবেচনা করা হয়।'
WHERE id='test-batch2-hpyloriantibody';

UPDATE diagnostic_tests SET
description_bn='CMV IgM পরীক্ষা রক্তে cytomegalovirus-এর বিরুদ্ধে তৈরি IgM antibody শনাক্ত করে। এটি সাম্প্রতিক বা পুনঃসক্রিয় সংক্রমণের ইঙ্গিত দিতে পারে, তবে একা সংক্রমণের সময় নিশ্চিত করে না।',
description_en='Detects IgM antibodies to cytomegalovirus (CMV). IgM may occur with recent or reactivated infection but does not by itself establish timing or prove primary infection.',
preparation_bn='সাধারণত উপবাস লাগে না। গর্ভাবস্থা, অঙ্গ প্রতিস্থাপন, রোগপ্রতিরোধ ক্ষমতা কম থাকা এবং আগের CMV ফলের তথ্য জানান। গর্ভাবস্থায় ফল ব্যাখ্যার জন্য confirmatory serology বা avidity testing লাগতে পারে।',
preparation_en='Fasting is usually unnecessary. Report pregnancy, transplantation, immunosuppression, and previous CMV results. During pregnancy, confirmatory serology or avidity testing may be needed.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='সন্দেহভাজন সাম্প্রতিক CMV সংক্রমণের serological মূল্যায়নে, বিশেষত গর্ভাবস্থা বা immunocompromised অবস্থায়, ব্যবহৃত হয়।',
result_context_bn='False-positive IgM ও দীর্ঘস্থায়ী IgM হতে পারে। Positive ফল একা primary infection প্রমাণ করে না; CMV IgG, IgG avidity, paired samples ও প্রয়োজনমতো PCR-এর সঙ্গে ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-cmvigm';

UPDATE diagnostic_tests SET
description_bn='EBV VCA IgM পরীক্ষা Epstein–Barr virus-এর viral capsid antigen-এর বিরুদ্ধে তৈরি IgM antibody শনাক্ত করে। এটি সাধারণত প্রাথমিক EBV সংক্রমণের সময় দেখা যায়।',
description_en='Detects IgM antibodies to Epstein–Barr virus viral capsid antigen (VCA), which are commonly present during primary EBV infection.',
preparation_bn='সাধারণত উপবাস লাগে না। জ্বর, গলাব্যথা, lymph node ফুলে যাওয়া, ক্লান্তি এবং আগের EBV পরীক্ষার তথ্য জানান। চিকিৎসক প্রয়োজন অনুযায়ী EBV VCA IgG ও EBNA antibody-ও দিতে পারেন।',
preparation_en='Fasting is usually unnecessary. Report fever, sore throat, swollen lymph nodes, fatigue, and previous EBV results. The clinician may also order EBV VCA IgG and EBNA antibodies.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='Infectious mononucleosis এবং সাম্প্রতিক EBV সংক্রমণের serological মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='VCA IgM সাধারণত সাম্প্রতিক সংক্রমণের পক্ষে যায়, তবে false-positive বা দীর্ঘস্থায়ী positivity হতে পারে। VCA IgG ও EBNA pattern এবং উপসর্গের সঙ্গে ফল ব্যাখ্যা করতে হয়।'
WHERE id='test-batch2-ebvvcaigm';

UPDATE diagnostic_tests SET
description_bn='Rubella IgG পরীক্ষা রক্তে rubella virus-এর বিরুদ্ধে IgG antibody-এর উপস্থিতি বা মাত্রা নির্ণয় করে। এটি সাধারণত পূর্বের সংক্রমণ বা টিকাদানের পর তৈরি immunity মূল্যায়নে ব্যবহৃত হয়।',
description_en='Measures rubella-specific IgG antibodies, generally to assess immunity from previous infection or vaccination.',
preparation_bn='সাধারণত উপবাস লাগে না। গর্ভাবস্থা বা গর্ভধারণের পরিকল্পনা, rubella vaccination-এর ইতিহাস এবং আগের পরীক্ষার ফল জানান। সাম্প্রতিক rash বা exposure থাকলে IgM বা অন্য পরীক্ষা প্রয়োজন হতে পারে।',
preparation_en='Fasting is usually unnecessary. Report pregnancy or pregnancy plans, rubella vaccination history, and previous results. Recent rash or exposure may require IgM or other testing.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='বিশেষত গর্ভাবস্থার আগে বা antenatal care-এ rubella immunity মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='Positive IgG সাধারণত immunity-এর পক্ষে যায়, তবে assay-specific threshold প্রযোজ্য। এটি acute infection নির্ণয় করে না; গর্ভাবস্থায় সাম্প্রতিক সংক্রমণের সন্দেহে IgM ও confirmatory assessment প্রয়োজন।'
WHERE id='test-batch2-rubellaigg';

UPDATE diagnostic_tests SET
description_bn='Toxoplasma IgM পরীক্ষা রক্তে Toxoplasma gondii-এর বিরুদ্ধে তৈরি IgM antibody শনাক্ত করে। এটি সাম্প্রতিক সংক্রমণের সম্ভাবনা মূল্যায়নে ব্যবহৃত হয়, তবে IgM দীর্ঘদিন positive থাকতে পারে।',
description_en='Detects IgM antibodies to Toxoplasma gondii. It may support assessment of recent infection, but IgM can persist and does not precisely date infection.',
preparation_bn='সাধারণত উপবাস লাগে না। গর্ভাবস্থা, রোগপ্রতিরোধ ক্ষমতা কম থাকা, কাঁচা বা অপর্যাপ্ত রান্না করা মাংস এবং মাটি বা বিড়ালের মলের সংস্পর্শের তথ্য জানান। Positive হলে confirmatory testing লাগতে পারে।',
preparation_en='Fasting is usually unnecessary. Report pregnancy, immunosuppression, undercooked meat, and soil or cat-litter exposure. A positive result may require confirmatory testing.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='গর্ভাবস্থা বা immunocompromised অবস্থায় toxoplasmosis-এর সম্ভাব্য সাম্প্রতিক সংক্রমণের serological মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='IgM false-positive বা দীর্ঘস্থায়ী হতে পারে। Toxoplasma IgG, avidity testing, repeat sample এবং প্রয়োজনমতো PCR বা বিশেষজ্ঞ মূল্যায়নের সঙ্গে ফল ব্যাখ্যা জরুরি; একা IgM দিয়ে গর্ভস্থ শিশুর সংক্রমণ নির্ধারণ করা যায় না।'
WHERE id='test-batch2-toxoplasmaigm';

UPDATE diagnostic_tests SET
description_bn='Anti-HBc পরীক্ষা hepatitis B core antigen-এর বিরুদ্ধে তৈরি antibody শনাক্ত করে। Total anti-HBc সাধারণত অতীত বা বর্তমান প্রাকৃতিক HBV সংক্রমণের প্রমাণ; টিকা নেওয়ার ফলে এটি তৈরি হয় না।',
description_en='Detects antibodies to hepatitis B core antigen. Total anti-HBc generally indicates previous or current natural HBV infection and is not produced by vaccination alone.',
preparation_bn='সাধারণত উপবাস লাগে না। আগের hepatitis B test, vaccination, সম্ভাব্য exposure, গর্ভাবস্থা এবং antiviral চিকিৎসার তথ্য জানান। ফল HBsAg ও anti-HBs-এর সঙ্গে একত্রে ব্যাখ্যা করা হয়।',
preparation_en='Fasting is usually unnecessary. Report previous hepatitis B tests, vaccination, possible exposure, pregnancy, and antiviral treatment. Interpret with HBsAg and anti-HBs.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum বা plasma',
clinical_purpose_bn='HBV সংক্রমণের অতীত বা বর্তমান exposure শনাক্ত এবং hepatitis B serology panel-এর অংশ হিসেবে সংক্রমণের পর্যায় মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='Total anti-HBc positive হলে পূর্বের বা বর্তমান সংক্রমণ বোঝাতে পারে; isolated anti-HBc-এর একাধিক ব্যাখ্যা রয়েছে। IgM anti-HBc acute infection-এ সহায়ক; HBsAg, anti-HBs ও প্রয়োজনমতো HBV DNA-এর সঙ্গে ফল ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-antihbc';

UPDATE diagnostic_tests SET
description_bn='Anti-HBs পরীক্ষা hepatitis B surface antigen-এর বিরুদ্ধে তৈরি antibody-এর মাত্রা মাপে। এটি hepatitis B টিকা বা পূর্বের সংক্রমণের পর immunity-এর প্রমাণ দিতে পারে।',
description_en='Measures antibodies to hepatitis B surface antigen and can indicate immunity following vaccination or recovery from past infection.',
preparation_bn='সাধারণত উপবাস লাগে না। hepatitis B vaccination-এর তারিখ, আগের HBV infection এবং immune suppression-এর তথ্য জানান। প্রয়োজন হলে টিকার নির্দিষ্ট সময় পর antibody পরীক্ষা করা হয়।',
preparation_en='Fasting is usually unnecessary. Report hepatitis B vaccination dates, previous HBV infection, and immunosuppression. When indicated, antibody testing is timed after the vaccine series.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum বা plasma',
clinical_purpose_bn='Hepatitis B vaccination বা পূর্বের সংক্রমণের পর immunity মূল্যায়ন এবং নির্দিষ্ট ঝুঁকিপূর্ণ পেশা বা রোগীর ক্ষেত্রে vaccine response যাচাইয়ে ব্যবহৃত হয়।',
result_context_bn='Anti-HBs positive একা টিকা ও পূর্বের সংক্রমণের পার্থক্য করে না; anti-HBc ও HBsAg-এর সঙ্গে ব্যাখ্যা করতে হয়। Protective threshold assay ও clinical guideline অনুযায়ী বিবেচনা করা হয়।'
WHERE id='test-batch2-antihbs';

UPDATE diagnostic_tests SET
description_bn='HBeAg পরীক্ষা রক্তে hepatitis B e antigen শনাক্ত করে। এটি কিছু HBV সংক্রমণে ভাইরাসের সক্রিয় প্রতিলিপি তৈরি ও তুলনামূলক বেশি সংক্রমণক্ষমতার সঙ্গে সম্পর্কিত।',
description_en='Detects hepatitis B e antigen (HBeAg), which in some HBV infections is associated with active viral replication and increased infectivity.',
preparation_bn='সাধারণত উপবাস লাগে না। আগের HBV test, antiviral চিকিৎসা এবং গর্ভাবস্থার তথ্য জানান। HBeAg-এর পাশাপাশি HBV DNA ও liver function test প্রয়োজন হতে পারে।',
preparation_en='Fasting is usually unnecessary. Report previous HBV tests, antiviral treatment, and pregnancy. HBV DNA and liver function tests may also be needed.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum বা plasma',
clinical_purpose_bn='Chronic hepatitis B-তে viral replication ও infectivity মূল্যায়নে HBV serology panel-এর অংশ হিসেবে ব্যবহৃত হয়।',
result_context_bn='HBeAg negative হলেও precore বা basal core promoter variant-এর কারণে HBV replication চলতে পারে। তাই HBeAg একা viral load বা সংক্রমণক্ষমতা নির্ধারণ করে না; HBV DNA ও অন্যান্য ফলের সঙ্গে ব্যাখ্যা জরুরি।'
WHERE id='test-batch2-hbeag';

UPDATE diagnostic_tests SET
description_bn='Anti-HBe পরীক্ষা hepatitis B e antigen-এর বিরুদ্ধে তৈরি antibody শনাক্ত করে। HBeAg থেকে anti-HBe-তে পরিবর্তন কিছু রোগীর ক্ষেত্রে viral replication কমার সঙ্গে সম্পর্কিত হতে পারে।',
description_en='Detects antibodies to hepatitis B e antigen. Development of anti-HBe after HBeAg may be associated with reduced viral replication in some patients.',
preparation_bn='সাধারণত উপবাস লাগে না। আগের HBeAg ও HBV DNA ফল, antiviral চিকিৎসা এবং liver disease-এর ইতিহাস জানান।',
preparation_en='Fasting is usually unnecessary. Report previous HBeAg and HBV DNA results, antiviral treatment, and liver disease history.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum বা plasma',
clinical_purpose_bn='Chronic hepatitis B-এর serological পর্যায় ও HBeAg seroconversion মূল্যায়নে অন্যান্য HBV marker-এর সঙ্গে ব্যবহৃত হয়।',
result_context_bn='Anti-HBe positive হলেই ভাইরাস নিষ্ক্রিয় বা সংক্রমণক্ষমতা নেই—এমন নয়। HBeAg-negative chronic hepatitis-এও HBV DNA বেশি থাকতে পারে; viral load ও liver assessment প্রয়োজন।'
WHERE id='test-batch2-antihbe';
COMMIT;