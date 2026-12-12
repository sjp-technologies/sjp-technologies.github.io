-- Staging-only diagnostic test content corrections: batch 8.
-- Viral hepatitis, HIV monitoring and selected immunology tests.
BEGIN;
UPDATE diagnostic_tests SET
description_bn='Hepatitis A IgM পরীক্ষা রক্তে hepatitis A virus-এর বিরুদ্ধে তৈরি IgM antibody শনাক্ত করে। এটি সাধারণত সাম্প্রতিক বা চলমান acute hepatitis A সংক্রমণের প্রমাণ হিসেবে ব্যবহৃত হয়।',
description_en='Detects IgM antibodies to hepatitis A virus and is used as evidence of recent or current acute hepatitis A infection.',
preparation_bn='সাধারণত উপবাস লাগে না। জন্ডিস, বমি, পেটব্যথা, অসুস্থতা শুরুর তারিখ, ভ্রমণ, দূষিত খাবার বা পানির সংস্পর্শ এবং টিকার ইতিহাস জানান।',
preparation_en='Fasting is usually unnecessary. Report jaundice, vomiting, abdominal pain, symptom onset, travel, possible contaminated food or water exposure, and vaccination history.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='Acute viral hepatitis-এর কারণ অনুসন্ধানে hepatitis A infection শনাক্ত করতে ব্যবহৃত হয়।',
result_context_bn='IgM সাধারণত উপসর্গ শুরুর সময় positive হয় এবং কয়েক মাস থাকতে পারে। উপসর্গহীন ব্যক্তির screening-এ false-positive হতে পারে; clinical findings ও liver function test-এর সঙ্গে ফল ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-hepatitisAigm';

UPDATE diagnostic_tests SET
description_bn='Hepatitis E IgM পরীক্ষা রক্তে hepatitis E virus-এর বিরুদ্ধে তৈরি IgM antibody শনাক্ত করে। এটি সাম্প্রতিক HEV সংক্রমণের serological evidence দিতে পারে।',
description_en='Detects IgM antibodies to hepatitis E virus and can provide serological evidence of recent HEV infection.',
preparation_bn='সাধারণত উপবাস লাগে না। জন্ডিস, জ্বর, বমি, উপসর্গ শুরুর তারিখ, দূষিত পানি বা খাবারের সম্ভাব্য সংস্পর্শ এবং গর্ভাবস্থার তথ্য জানান।',
preparation_en='Fasting is usually unnecessary. Report jaundice, fever, vomiting, symptom onset, possible contaminated water or food exposure, and pregnancy.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='Acute hepatitis-এর কারণ অনুসন্ধানে hepatitis E সংক্রমণ শনাক্তে ব্যবহৃত হয়; গর্ভাবস্থায় বিশেষ clinical গুরুত্ব রয়েছে।',
result_context_bn='IgM false-positive বা দীর্ঘস্থায়ী হতে পারে এবং assay-ভেদে নির্ভরযোগ্যতা বদলায়। প্রয়োজনমতো HEV RNA, repeat serology ও liver assessment-এর সঙ্গে ফল ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-hepatitisEigm';

UPDATE diagnostic_tests SET
description_bn='HIV viral load পরীক্ষা রক্তে HIV RNA-এর পরিমাণ মাপে। এটি শরীরে ভাইরাসের প্রতিলিপির মাত্রা এবং antiretroviral therapy-র প্রতিক্রিয়া পর্যবেক্ষণে ব্যবহৃত হয়।',
description_en='Quantifies HIV RNA in blood and is used to assess viral replication and monitor response to antiretroviral therapy.',
preparation_bn='সাধারণত উপবাস লাগে না। ART ওষুধের নাম, নিয়মিত গ্রহণ, সাম্প্রতিক সংক্রমণ বা টিকা এবং আগের viral load ফল জানান। চিকিৎসকের পরামর্শ ছাড়া ART বন্ধ বা পরিবর্তন করবেন না।',
preparation_en='Fasting is usually unnecessary. Report ART medicines and adherence, recent infections or vaccinations, and previous viral-load results. Do not stop or change ART without medical advice.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত EDTA plasma; নির্দিষ্ট assay অনুযায়ী',
clinical_purpose_bn='HIV চিকিৎসা শুরুর আগে baseline viral load নির্ধারণ এবং ART চলাকালে viral suppression ও চিকিৎসার প্রতিক্রিয়া পর্যবেক্ষণে ব্যবহৃত হয়।',
result_context_bn='Undetectable ফল মানে assay-এর detection limit-এর নিচে; শরীর থেকে HIV নির্মূল হয়েছে—এমন নয়। খুব কম মাত্রার পরিবর্তন assay variability হতে পারে; ধারাবাহিক ফল ও চিকিৎসা-ইতিহাসের সঙ্গে ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-hivviral';

UPDATE diagnostic_tests SET
description_bn='CD4 count পরীক্ষায় রক্তে CD4 T-lymphocyte-এর সংখ্যা মাপা হয়। এই immune cell সংক্রমণের বিরুদ্ধে শরীরের প্রতিরক্ষা সমন্বয়ে গুরুত্বপূর্ণ ভূমিকা রাখে।',
description_en='Measures the number of CD4 T lymphocytes in blood. These immune cells coordinate important aspects of the body’s defence against infection.',
preparation_bn='সাধারণত উপবাস লাগে না। HIV চিকিৎসা, সাম্প্রতিক জ্বর বা সংক্রমণ, steroid বা immunosuppressive ওষুধ এবং আগের CD4 ফল জানান। সম্ভব হলে ধারাবাহিক পরীক্ষা একই laboratory-তে করানো সুবিধাজনক।',
preparation_en='Fasting is usually unnecessary. Report HIV treatment, recent fever or infection, steroid or immunosuppressive medicines, and previous CD4 results. Serial monitoring is often easier to compare when performed by the same laboratory.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত EDTA whole blood',
clinical_purpose_bn='HIV-এ immune status মূল্যায়ন, opportunistic infection-এর ঝুঁকি নির্ধারণে সহায়তা এবং নির্বাচিত রোগীর চিকিৎসা পর্যবেক্ষণে ব্যবহৃত হয়।',
result_context_bn='CD4 count সংক্রমণ, stress, steroid ও দিনের সময় অনুযায়ী ওঠানামা করতে পারে। absolute count ও CD4 percentage, viral load এবং clinical condition একত্রে বিবেচনা করা হয়।'
WHERE id='test-batch2-cd4';

UPDATE diagnostic_tests SET
description_bn='HLA-B27 পরীক্ষা রক্তের শ্বেতকণিকার পৃষ্ঠে থাকা HLA-B27 protein marker শনাক্ত করে। এটি কিছু প্রদাহজনিত rheumatic disease-এর সঙ্গে সম্পর্কিত একটি inherited marker।',
description_en='Detects the inherited HLA-B27 cell-surface marker, which is associated with several inflammatory rheumatic conditions.',
preparation_bn='সাধারণত উপবাস লাগে না। কোমরব্যথা, চোখে প্রদাহ, psoriasis, inflammatory bowel disease এবং পরিবারের rheumatic disease-এর ইতিহাস জানান।',
preparation_en='Fasting is usually unnecessary. Report back pain, eye inflammation, psoriasis, inflammatory bowel disease, and family history of rheumatic disease.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত EDTA whole blood বা assay-নির্দিষ্ট নমুনা',
clinical_purpose_bn='Ankylosing spondylitis ও অন্যান্য axial spondyloarthritis সন্দেহে clinical assessment-এর সহায়ক হিসেবে ব্যবহৃত হয়।',
result_context_bn='HLA-B27 positive অনেক সুস্থ ব্যক্তিরও হতে পারে এবং positive ফল রোগ নিশ্চিত করে না। Negative ফলও spondyloarthritis পুরোপুরি বাদ দেয় না; উপসর্গ, examination ও imaging গুরুত্বপূর্ণ।'
WHERE id='test-batch2-hlab27';

UPDATE diagnostic_tests SET
description_bn='ANA পরীক্ষা রক্তে cell nucleus-এর বিভিন্ন উপাদানের বিরুদ্ধে তৈরি antinuclear antibody শনাক্ত করে। কিছু systemic autoimmune disease-এ ANA positive হতে পারে।',
description_en='Screens for antinuclear antibodies directed against components of the cell nucleus, which may be present in systemic autoimmune diseases.',
preparation_bn='সাধারণত উপবাস লাগে না। autoimmune রোগের উপসর্গ, সংক্রমণ, ব্যবহৃত ওষুধ এবং আগের ANA ফল জানান। সম্ভব হলে পরীক্ষাপদ্ধতি—যেমন HEp-2 IFA বা নির্দিষ্ট immunoassay—জেনে নিন।',
preparation_en='Fasting is usually unnecessary. Report autoimmune symptoms, infections, medicines, and previous ANA results. Where possible, note the assay method, such as HEp-2 indirect immunofluorescence or a specific immunoassay.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='Systemic lupus erythematosus, Sjögren syndrome, systemic sclerosis ও অন্যান্য connective-tissue disease সন্দেহে উপসর্গভিত্তিক মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='Low-titre ANA সুস্থ ব্যক্তির মধ্যেও দেখা যায়; positive ফল একা autoimmune disease নির্ণয় করে না। titre, staining pattern, specific antibody, উপসর্গ ও examination-এর সঙ্গে ব্যাখ্যা জরুরি।'
WHERE id='test-batch2-ana';

UPDATE diagnostic_tests SET
description_bn='Anti-dsDNA পরীক্ষা রক্তে double-stranded DNA-এর বিরুদ্ধে তৈরি antibody শনাক্ত করে। এটি systemic lupus erythematosus (SLE)-এর সঙ্গে বিশেষভাবে সম্পর্কিত।',
description_en='Detects antibodies against double-stranded DNA, an autoantibody particularly associated with systemic lupus erythematosus (SLE).',
preparation_bn='সাধারণত উপবাস লাগে না। SLE-এর উপসর্গ, kidney involvement, আগের ANA ও anti-dsDNA ফল এবং ব্যবহৃত immunosuppressive ওষুধের তথ্য জানান।',
preparation_en='Fasting is usually unnecessary. Report SLE symptoms, possible kidney involvement, previous ANA and anti-dsDNA results, and immunosuppressive medicines.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='SLE নির্ণয়ের সহায়ক হিসেবে এবং পরিচিত SLE-তে, বিশেষত lupus nephritis-এর ঝুঁকি বা disease activity পর্যবেক্ষণে ব্যবহৃত হয়।',
result_context_bn='Anti-dsDNA positive SLE-এর পক্ষে যায়, তবে assay-ভেদে specificity ও sensitivity আলাদা। Negative ফল SLE বাদ দেয় না; complement C3/C4, urinalysis, kidney function ও clinical findings-এর সঙ্গে ব্যাখ্যা করা হয়।'
WHERE id='test-batch2-antidsdna';

UPDATE diagnostic_tests SET
description_bn='Anti-CCP পরীক্ষা রক্তে cyclic citrullinated peptide-এর বিরুদ্ধে antibody শনাক্ত করে। এটি rheumatoid arthritis-এর সঙ্গে উচ্চ specificity-তে সম্পর্কিত হতে পারে।',
description_en='Detects antibodies to cyclic citrullinated peptides, which are relatively specific markers associated with rheumatoid arthritis.',
preparation_bn='সাধারণত উপবাস লাগে না। জয়েন্ট ফুলে যাওয়া, সকালের stiffness, উপসর্গের সময়কাল, rheumatoid factor এবং ব্যবহৃত ওষুধের তথ্য জানান।',
preparation_en='Fasting is usually unnecessary. Report joint swelling, morning stiffness, symptom duration, rheumatoid factor results, and medicines.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='Rheumatoid arthritis সন্দেহে diagnosis সমর্থন, বিশেষত প্রাথমিক রোগে, এবং inflammatory arthritis-এর differential assessment-এ ব্যবহৃত হয়।',
result_context_bn='Anti-CCP positive rheumatoid arthritis-এর সম্ভাবনা বাড়ায়, কিন্তু একা রোগ নির্ণয় করে না। Negative ফলেও rheumatoid arthritis থাকতে পারে; joint examination, rheumatoid factor ও inflammatory markers-এর সঙ্গে ব্যাখ্যা জরুরি।'
WHERE id='test-batch2-anticcp';

UPDATE diagnostic_tests SET
description_bn='Complement C3 ও C4 পরীক্ষা রক্তে complement system-এর দুটি protein-এর মাত্রা মাপে। রোগপ্রতিরোধ ব্যবস্থার সক্রিয়তায় এদের মাত্রা কমতে বা কিছু প্রদাহজনিত অবস্থায় বদলাতে পারে।',
description_en='Measures circulating complement proteins C3 and C4. Their levels may fall through immune-complex consumption or change in selected inflammatory conditions.',
preparation_bn='সাধারণত উপবাস লাগে না। autoimmune রোগ, সাম্প্রতিক সংক্রমণ, কিডনির সমস্যা এবং immunosuppressive চিকিৎসার তথ্য জানান। আগের C3/C4 ফল থাকলে সঙ্গে রাখুন।',
preparation_en='Fasting is usually unnecessary. Report autoimmune disease, recent infection, kidney problems, and immunosuppressive treatment. Provide previous C3/C4 results if available.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='SLE ও immune-complex disease, glomerulonephritis এবং নির্বাচিত complement deficiency বা inflammatory condition-এর মূল্যায়নে ব্যবহৃত হয়।',
result_context_bn='C3 বা C4 কমা complement consumption-এর ইঙ্গিত দিতে পারে, কিন্তু একাধিক রোগে দেখা যায়। স্বাভাবিক ফল autoimmune disease বাদ দেয় না; urinalysis, kidney function ও clinical findings-এর সঙ্গে ব্যাখ্যা জরুরি।'
WHERE id='test-batch2-complement';

UPDATE diagnostic_tests SET
description_bn='ANCA পরীক্ষা neutrophil-এর কিছু উপাদানের বিরুদ্ধে তৈরি antineutrophil cytoplasmic antibody শনাক্ত করে। এটি বিশেষত কিছু small-vessel vasculitis-এর মূল্যায়নে ব্যবহৃত হয়।',
description_en='Detects antineutrophil cytoplasmic antibodies directed against components of neutrophils and is used in the evaluation of selected small-vessel vasculitides.',
preparation_bn='সাধারণত উপবাস লাগে না। কিডনি, ফুসফুস, নাক-সাইনাস বা স্নায়ুর উপসর্গ, সংক্রমণ এবং ব্যবহৃত ওষুধের তথ্য জানান। পরীক্ষাটি IFA pattern ও MPO/PR3 antigen-specific assay—দুই ধাপে হতে পারে।',
preparation_en='Fasting is usually unnecessary. Report kidney, lung, sinus, or nerve symptoms, infections, and medicines. Testing may include an immunofluorescence pattern and MPO/PR3 antigen-specific assays.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='Granulomatosis with polyangiitis, microscopic polyangiitis ও eosinophilic granulomatosis with polyangiitis-এর মতো vasculitis সন্দেহে অন্যান্য clinical evidence-এর সঙ্গে ব্যবহৃত হয়।',
result_context_bn='ANCA positive অন্য রোগ বা সংক্রমণেও হতে পারে এবং vasculitis নিশ্চিত করে না। Negative ফলও রোগ বাদ দেয় না; MPO/PR3, urine, kidney function, imaging ও কখনও biopsy প্রয়োজন হয়।'
WHERE id='test-batch2-anca';

UPDATE diagnostic_tests SET
description_bn='Anti-TPO পরীক্ষা রক্তে thyroid peroxidase enzyme-এর বিরুদ্ধে তৈরি antibody শনাক্ত করে। এই antibody autoimmune thyroid disease-এ, বিশেষত Hashimoto thyroiditis-এ, প্রায়ই পাওয়া যায়।',
description_en='Detects antibodies to thyroid peroxidase, an enzyme involved in thyroid hormone synthesis; these antibodies are common in autoimmune thyroid disease, particularly Hashimoto thyroiditis.',
preparation_bn='সাধারণত উপবাস লাগে না। thyroid medicine, pregnancy, thyroid surgery এবং আগের TSH বা thyroid antibody ফলের তথ্য জানান।',
preparation_en='Fasting is usually unnecessary. Report thyroid medicines, pregnancy, thyroid surgery, and previous TSH or thyroid antibody results.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='Hypothyroidism বা goitre-এর সম্ভাব্য autoimmune কারণ মূল্যায়নে এবং নির্বাচিত ক্ষেত্রে thyroid dysfunction-এর ঝুঁকি বোঝার জন্য ব্যবহৃত হয়।',
result_context_bn='Anti-TPO positive হলেও thyroid hormone স্বাভাবিক থাকতে পারে; antibody level দিয়ে একা thyroid function বা রোগের তীব্রতা নির্ধারণ করা যায় না। TSH, free T4 ও clinical context গুরুত্বপূর্ণ।'
WHERE id='test-batch2-antitpo';

UPDATE diagnostic_tests SET
description_bn='Anti-thyroglobulin পরীক্ষা রক্তে thyroglobulin protein-এর বিরুদ্ধে তৈরি antibody শনাক্ত করে। এটি কিছু autoimmune thyroid disease-এ পাওয়া যায় এবং thyroglobulin tumour-marker পরীক্ষার ব্যাখ্যায়ও প্রভাব ফেলতে পারে।',
description_en='Detects antibodies to thyroglobulin. These may occur in autoimmune thyroid disease and can interfere with interpretation of serum thyroglobulin tumour-marker measurements.',
preparation_bn='সাধারণত উপবাস লাগে না। thyroid surgery বা radioiodine treatment, thyroid cancer follow-up, thyroid medicine এবং আগের antibody ফলের তথ্য জানান।',
preparation_en='Fasting is usually unnecessary. Report thyroid surgery or radioiodine treatment, thyroid cancer follow-up, thyroid medicines, and previous antibody results.',
sample_type_bn='শিরার রক্ত থেকে সংগৃহীত serum',
clinical_purpose_bn='Autoimmune thyroid disease-এর মূল্যায়নে এবং differentiated thyroid cancer follow-up-এ thyroglobulin ফল ব্যাখ্যার সহায়ক হিসেবে ব্যবহৃত হয়।',
result_context_bn='Anti-thyroglobulin antibody থাকলে thyroglobulin assay-তে interference হয়ে ফল মিথ্যা কম বা অনির্ভরযোগ্য হতে পারে। TSH, anti-TPO, thyroglobulin ও clinical history-এর সঙ্গে ব্যাখ্যা প্রয়োজন।'
WHERE id='test-batch2-antithyroglobulin';
COMMIT;