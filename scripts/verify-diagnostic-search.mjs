const BASE = "https://sjp-website-api.shahjalalpramanik-bpl.workers.dev";
const ORIGIN = "https://medisondhan.github.io";
const rows = [
  {
    "id": "test-extra-bilirubin-total",
    "bn": "সিরাম বিলিরুবিন (টোটাল)",
    "en": "Serum Bilirubin (Total)",
    "banglish": [
      "bilirubin total"
    ]
  },
  {
    "id": "test-extra-bilirubin-direct",
    "bn": "ডাইরেক্ট বিলিরুবিন",
    "en": "Direct Bilirubin",
    "banglish": [
      "bilirubin direct"
    ]
  },
  {
    "id": "test-extra-alp",
    "bn": "সিরাম অ্যালকালাইন ফসফাটেজ (ALP)",
    "en": "Serum Alkaline Phosphatase (ALP)",
    "banglish": [
      "alp"
    ]
  },
  {
    "id": "test-extra-ggt",
    "bn": "গামা গ্লুটামাইল ট্রান্সফারেজ (GGT)",
    "en": "Gamma-Glutamyl Transferase (GGT)",
    "banglish": [
      "ggt"
    ]
  },
  {
    "id": "test-extra-total-protein",
    "bn": "সিরাম টোটাল প্রোটিন",
    "en": "Serum Total Protein",
    "banglish": [
      "total protein"
    ]
  },
  {
    "id": "test-extra-albumin",
    "bn": "সিরাম অ্যালবুমিন",
    "en": "Serum Albumin",
    "banglish": [
      "albumin"
    ]
  },
  {
    "id": "test-extra-calcium",
    "bn": "সিরাম ক্যালসিয়াম (টোটাল)",
    "en": "Serum Calcium (Total)",
    "banglish": [
      "calcium"
    ]
  },
  {
    "id": "test-extra-uric-acid",
    "bn": "সিরাম ইউরিক অ্যাসিড",
    "en": "Serum Uric Acid",
    "banglish": [
      "uric acid"
    ]
  },
  {
    "id": "test-extra-cholesterol-total",
    "bn": "সিরাম টোটাল কোলেস্টেরল",
    "en": "Serum Total Cholesterol",
    "banglish": [
      "cholesterol total"
    ]
  },
  {
    "id": "test-extra-hdl",
    "bn": "এইচডিএল কোলেস্টেরল",
    "en": "HDL Cholesterol",
    "banglish": [
      "hdl"
    ]
  },
  {
    "id": "test-extra-ldl",
    "bn": "এলডিএল কোলেস্টেরল",
    "en": "LDL Cholesterol",
    "banglish": [
      "ldl"
    ]
  },
  {
    "id": "test-extra-triglycerides",
    "bn": "সিরাম ট্রাইগ্লিসারাইড",
    "en": "Serum Triglycerides",
    "banglish": [
      "triglycerides"
    ]
  },
  {
    "id": "test-extra-ft4",
    "bn": "ফ্রি থাইরক্সিন (Free T4)",
    "en": "Free Thyroxine (FT4)",
    "banglish": [
      "ft4"
    ]
  },
  {
    "id": "test-extra-t3",
    "bn": "ট্রাইআয়োডোথাইরোনিন (T3)",
    "en": "Triiodothyronine (T3)",
    "banglish": [
      "t3"
    ]
  },
  {
    "id": "test-extra-t4",
    "bn": "থাইরক্সিন (Total T4)",
    "en": "Thyroxine (Total T4)",
    "banglish": [
      "t4"
    ]
  },
  {
    "id": "test-extra-prolactin",
    "bn": "সিরাম প্রোল্যাক্টিন",
    "en": "Serum Prolactin",
    "banglish": [
      "prolactin"
    ]
  },
  {
    "id": "test-extra-testosterone",
    "bn": "সিরাম টেস্টোস্টেরন",
    "en": "Serum Testosterone",
    "banglish": [
      "testosterone"
    ]
  },
  {
    "id": "test-extra-psa",
    "bn": "প্রোস্টেট স্পেসিফিক অ্যান্টিজেন (PSA)",
    "en": "Prostate-Specific Antigen (PSA)",
    "banglish": [
      "psa"
    ]
  },
  {
    "id": "test-extra-beta-hcg",
    "bn": "বিটা এইচসিজি (রক্ত)",
    "en": "Beta-hCG (Blood)",
    "banglish": [
      "beta hcg"
    ]
  },
  {
    "id": "test-extra-ferritin",
    "bn": "সিরাম ফেরিটিন",
    "en": "Serum Ferritin",
    "banglish": [
      "ferritin"
    ]
  },
  {
    "id": "test-extra-d-dimer",
    "bn": "ডি-ডাইমার",
    "en": "D-Dimer",
    "banglish": [
      "d dimer"
    ]
  },
  {
    "id": "test-extra-pt-inr",
    "bn": "প্রোথ্রম্বিন টাইম ও INR",
    "en": "Prothrombin Time (PT/INR)",
    "banglish": [
      "pt inr"
    ]
  },
  {
    "id": "test-extra-aptt",
    "bn": "অ্যাক্টিভেটেড পার্শিয়াল থ্রম্বোপ্লাস্টিন টাইম",
    "en": "Activated Partial Thromboplastin Time (aPTT)",
    "banglish": [
      "aptt"
    ]
  },
  {
    "id": "test-extra-reticulocyte-count",
    "bn": "রেটিকুলোসাইট কাউন্ট",
    "en": "Reticulocyte Count",
    "banglish": [
      "reticulocyte count"
    ]
  },
  {
    "id": "test-extra-pbf",
    "bn": "পেরিফেরাল ব্লাড ফিল্ম",
    "en": "Peripheral Blood Film (PBF)",
    "banglish": [
      "pbf"
    ]
  },
  {
    "id": "test-extra-platelet-count",
    "bn": "প্লেটলেট কাউন্ট",
    "en": "Platelet Count",
    "banglish": [
      "platelet count"
    ]
  },
  {
    "id": "test-extra-hb-electrophoresis",
    "bn": "হিমোগ্লোবিন ইলেক্ট্রোফোরেসিস",
    "en": "Hemoglobin Electrophoresis",
    "banglish": [
      "hb electrophoresis"
    ]
  },
  {
    "id": "test-extra-hemoglobin",
    "bn": "হিমোগ্লোবিন (Hb%)",
    "en": "Hemoglobin (Hb)",
    "banglish": [
      "hemoglobin"
    ]
  },
  {
    "id": "test-extra-wbc-count",
    "bn": "টোটাল WBC কাউন্ট",
    "en": "Total White Blood Cell (WBC) Count",
    "banglish": [
      "wbc count"
    ]
  },
  {
    "id": "test-extra-blood-culture",
    "bn": "ব্লাড কালচার",
    "en": "Blood Culture",
    "banglish": [
      "blood culture"
    ]
  },
  {
    "id": "test-extra-urine-culture",
    "bn": "ইউরিন কালচার",
    "en": "Urine Culture",
    "banglish": [
      "urine culture"
    ]
  },
  {
    "id": "test-extra-sputum-afb",
    "bn": "স্পুটাম AFB স্মিয়ার",
    "en": "Sputum AFB Smear",
    "banglish": [
      "sputum afb"
    ]
  },
  {
    "id": "test-extra-sputum-culture",
    "bn": "স্পুটাম কালচার",
    "en": "Sputum Culture",
    "banglish": [
      "sputum culture"
    ]
  },
  {
    "id": "test-extra-gram-stain",
    "bn": "গ্রাম স্টেইন",
    "en": "Gram Stain",
    "banglish": [
      "gram stain"
    ]
  },
  {
    "id": "test-extra-hbsag",
    "bn": "হেপাটাইটিস বি সারফেস অ্যান্টিজেন (HBsAg)",
    "en": "Hepatitis B Surface Antigen (HBsAg)",
    "banglish": [
      "hbsag"
    ]
  },
  {
    "id": "test-extra-anti-hcv",
    "bn": "অ্যান্টি-এইচসিভি",
    "en": "Anti-HCV (Hepatitis C Antibody)",
    "banglish": [
      "anti hcv"
    ]
  },
  {
    "id": "test-extra-hiv-screen",
    "bn": "এইচআইভি ১ ও ২ স্ক্রিনিং",
    "en": "HIV-1 and HIV-2 Screening",
    "banglish": [
      "hiv screen"
    ]
  },
  {
    "id": "test-extra-dengue-ns1",
    "bn": "ডেঙ্গু NS1 অ্যান্টিজেন",
    "en": "Dengue NS1 Antigen",
    "banglish": [
      "dengue ns1"
    ]
  },
  {
    "id": "test-extra-dengue-igm-igg",
    "bn": "ডেঙ্গু IgM ও IgG অ্যান্টিবডি",
    "en": "Dengue IgM and IgG Antibodies",
    "banglish": [
      "dengue igm igg"
    ]
  },
  {
    "id": "test-extra-malaria-parasite",
    "bn": "ম্যালেরিয়া প্যারাসাইট পরীক্ষা",
    "en": "Malaria Parasite Test",
    "banglish": [
      "malaria parasite"
    ]
  },
  {
    "id": "test-extra-widal",
    "bn": "উইডাল টেস্ট",
    "en": "Widal Test",
    "banglish": [
      "widal"
    ]
  },
  {
    "id": "test-extra-vdrl",
    "bn": "ভিডিআরএল (VDRL)",
    "en": "VDRL Test",
    "banglish": [
      "vdrl"
    ]
  },
  {
    "id": "test-extra-aso",
    "bn": "এএসও টাইটার",
    "en": "Anti-Streptolysin O (ASO) Titre",
    "banglish": [
      "aso"
    ]
  },
  {
    "id": "test-extra-rf",
    "bn": "রিউমাটয়েড ফ্যাক্টর (RF)",
    "en": "Rheumatoid Factor (RF)",
    "banglish": [
      "rf"
    ]
  },
  {
    "id": "test-extra-urine-pregnancy",
    "bn": "প্রস্রাবের প্রেগন্যান্সি টেস্ট",
    "en": "Urine Pregnancy Test (hCG)",
    "banglish": [
      "urine pregnancy"
    ]
  },
  {
    "id": "test-extra-stool-re",
    "bn": "স্টুল রুটিন পরীক্ষা (Stool R/E)",
    "en": "Stool Routine Examination",
    "banglish": [
      "stool re"
    ]
  },
  {
    "id": "test-extra-fobt",
    "bn": "স্টুল অকাল্ট ব্লাড টেস্ট (FOBT)",
    "en": "Fecal Occult Blood Test (FOBT)",
    "banglish": [
      "fobt"
    ]
  },
  {
    "id": "test-extra-procalcitonin",
    "bn": "প্রোক্যালসিটোনিন (PCT)",
    "en": "Procalcitonin (PCT)",
    "banglish": [
      "procalcitonin"
    ]
  },
  {
    "id": "test-extra-troponin-i",
    "bn": "হাই সেনসিটিভ ট্রোপোনিন-I",
    "en": "High-Sensitivity Troponin I",
    "banglish": [
      "troponin i"
    ]
  },
  {
    "id": "test-extra-bun",
    "bn": "ব্লাড ইউরিয়া নাইট্রোজেন (BUN)",
    "en": "Blood Urea Nitrogen (BUN)",
    "banglish": [
      "bun"
    ]
  }
];
const failures = [];
let checks = 0;
async function check(row, language, query) {
  checks++;
  const url = BASE + "/health-platform/search?q=" + encodeURIComponent(query) + "&type=diagnostic_test&limit=100&debug=1";
  let response, body;
  for (let attempt=0; attempt<3; attempt++) {
    try {
      response = await fetch(url, {headers:{Origin:ORIGIN,"Cache-Control":"no-cache"}});
      body = await response.json();
      if (response.ok && body.ok === true) break;
    } catch (e) { body = {error:String(e)}; }
    await new Promise(r=>setTimeout(r,400*(attempt+1)));
  }
  const found = (body?.results || []).some(item=>item.entity_id===row.id);
  if (!response?.ok || body?.ok !== true || !found) failures.push({id:row.id,language,query,status:response?.status,results:(body?.results||[]).slice(0,5),error:body?.error});
}
async function pool(items, size, fn) {
  let next=0;
  await Promise.all(Array.from({length:size},async()=>{while(next<items.length){const i=next++;await fn(items[i]);}}));
}
const tasks=rows.flatMap(row=>[
  {row,language:"English",query:row.en},
  {row,language:"বাংলা",query:row.bn},
  ...row.banglish.map(query=>({row,language:"Banglish",query}))
]);
await pool(tasks,5,t=>check(t.row,t.language,t.query));
const summary={ok:failures.length===0,totalTests:rows.length,queries:checks,passed:checks-failures.length,failed:failures.length,failures};
console.log(JSON.stringify(summary,null,2));
if(failures.length) process.exit(1);
