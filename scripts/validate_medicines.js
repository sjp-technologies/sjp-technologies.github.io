// MediSondhan Medicine JSON Validator (Node.js)
// ব্যবহার: node scripts/validate_medicines.js path/to/medicines.json

const fs = require('fs');

const REQUIRED_TOP_KEYS = [
  'generic',
  'brand',
  'product',
  'sections',
  'warning',
  'sources'
];

const REQUIRED_SECTIONS = [
  'route',
  'indications',
  'pharmacology',
  'dosage',
  'administration',
  'contraindications',
  'side_effects',
  'pregnancy_lactation',
  'precautions',
  'drug_interactions',
  'overdose',
  'storage',
  'packaging',
  'price'
];

function validateSingleMedicine(item, index, seenProductIds) {
  let errors = 0;
  let warnings = 0;
  const prodId = item?.product?.product_id || 'NO_PRODUCT_ID';
  const label = `[Index ${index} | ${prodId}]`;

  for (const key of REQUIRED_TOP_KEYS) {
    if (!item || typeof item !== 'object' || !(key in item)) {
      console.error(`❌ মূল অংশ অনুপস্থিত (${key}): ${label}`);
      errors++;
    }
  }

  if (errors > 0) return { errors, warnings };

  // 1. generic check
  const gen = item.generic || {};
  for (const k of ['generic_id', 'name_bn', 'name_en']) {
    if (!gen[k] || String(gen[k]).trim() === '') {
      console.error(`❌ generic.${k} খালি বা অনুপস্থিত: ${label}`);
      errors++;
    }
  }

  // 2. brand check
  const br = item.brand || {};
  for (const k of ['brand_id', 'name_bn', 'name_en', 'manufacturer_bn', 'manufacturer_en']) {
    if (!br[k] || String(br[k]).trim() === '') {
      console.error(`❌ brand.${k} খালি বা অনুপস্থিত: ${label}`);
      errors++;
    }
  }

  // 3. product check
  const pr = item.product || {};
  for (const k of ['product_id', 'strength', 'dosage_form_bn', 'dosage_form_en']) {
    if (!pr[k] || String(pr[k]).trim() === '') {
      console.error(`❌ product.${k} খালি বা অনুপস্থিত: ${label}`);
      errors++;
    }
  }

  if (pr.product_id) {
    if (seenProductIds.has(pr.product_id)) {
      console.error(`❌ ডুপ্লিকেট product.product_id পাওয়া গেছে: ${label}`);
      errors++;
    }
    seenProductIds.add(pr.product_id);
  }

  if (!Array.isArray(pr.composition) || pr.composition.length === 0) {
    console.error(`❌ product.composition অবশ্যই একটি নন-এম্পটি Array হতে হবে: ${label}`);
    errors++;
  } else {
    pr.composition.forEach((comp, cIdx) => {
      if (!comp.ingredient || !comp.strength) {
        console.error(`❌ composition #${cIdx + 1}-এ ingredient বা strength নেই: ${label}`);
        errors++;
      }
    });
  }

  // 4. sections check
  const sec = item.sections || {};
  for (const secKey of REQUIRED_SECTIONS) {
    if (!(secKey in sec)) {
      console.error(`❌ sections.${secKey} অনুপস্থিত: ${label}`);
      errors++;
    }
  }

  if (sec.price) {
    if (sec.price.currency !== 'BDT') {
      console.warn(`⚠️ sections.price.currency 'BDT' নয় (${sec.price.currency}): ${label}`);
      warnings++;
    }
    for (const priceField of ['unit_price', 'strip_price', 'price_min_amount', 'price_max_amount']) {
      if (sec.price[priceField] !== undefined && sec.price[priceField] !== null && typeof sec.price[priceField] !== 'number') {
        console.error(`❌ sections.price.${priceField} অবশ্যই সংখ্যা (Number) হতে হবে: ${label}`);
        errors++;
      }
    }
  }

  // 5. warning check
  if (!item.warning?.bn || !item.warning?.en) {
    console.error(`❌ warning.bn এবং warning.en বাধ্যতামূলক: ${label}`);
    errors++;
  }

  // 6. sources check
  if (!Array.isArray(item.sources) || item.sources.length === 0) {
    console.warn(`⚠️ sources তালিকা খালি: ${label}`);
    warnings++;
  } else {
    item.sources.forEach((src, sIdx) => {
      if (!src.name || !src.url) {
        console.warn(`⚠️ sources #${sIdx + 1}-এ name বা url অসম্পূর্ণ: ${label}`);
        warnings++;
      }
    });
  }

  return { errors, warnings };
}

function validateMedicinesFile(filePath) {
  let rawData;
  try {
    rawData = fs.readFileSync(filePath, 'utf8');
  } catch (err) {
    console.error(`❌ ফাইল পড়া যাচ্ছে না: ${err.message}`);
    process.exit(1);
  }

  let parsed;
  try {
    parsed = JSON.parse(rawData);
  } catch (err) {
    console.error(`❌ অবৈধ JSON ফরম্যাট: ${err.message}`);
    process.exit(1);
  }

  // একক অবজেক্ট অথবা অ্যারে—দুটোই সাপোর্ট করবে
  const items = Array.isArray(parsed) ? parsed : [parsed];
  const seenProductIds = new Set();
  let totalErrors = 0;
  let totalWarnings = 0;

  items.forEach((item, index) => {
    const res = validateSingleMedicine(item, index, seenProductIds);
    totalErrors += res.errors;
    totalWarnings += res.warnings;
  });

  console.log('\n--- ওষুধ (Medicine) যাচাইকরণ সারাংশ ---');
  console.log(`মোট রেকর্ড: ${items.length}`);
  console.log(`ত্রুটি (Errors): ${totalErrors}`);
  console.log(`সতর্কতা (Warnings): ${totalWarnings}`);

  if (totalErrors === 0) {
    console.log('✅ ওষুধের ডেটাবেজে আপলোডের জন্য ফাইলটি সম্পূর্ণ প্রস্তুত!');
  } else {
    console.log('❌ আপলোডের আগে উপরের ত্রুটিগুলো ঠিক করুন।');
    process.exit(1);
  }
}

const targetFile = process.argv[2];
if (!targetFile) {
  console.error('❌ ফাইলের পাথ দিন। উদাহরণ: node scripts/validate_medicines.js napa.json');
  process.exit(1);
}
validateMedicinesFile(targetFile);
