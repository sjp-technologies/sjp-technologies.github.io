// MediSondhan Facility (Hospital & Diagnostic Center) JSON Validator (Node.js)
// ব্যবহার: node scripts/validate_facilities.js path/to/facilities.json

const fs = require('fs');

const REQUIRED_FIELDS = [
  'id',
  'facility_type',
  'name_bn',
  'name_en',
  'address_bn',
  'address_en',
  'area',
  'city',
  'district',
  'phone_public_json',
  'website',
  'services_json',
  'opening_hours_json',
  'latitude',
  'longitude',
  'verification_status',
  'source_refs_json',
  'last_verified_at',
  'created_at',
  'updated_at',
  'created_by',
  'updated_by',
  'data_version',
  'geography_node_id'
];

const CRITICAL_NON_EMPTY = [
  'id',
  'facility_type',
  'name_bn',
  'name_en',
  'district',
  'geography_node_id'
];

function validateSingleFacility(item, index, seenIds) {
  let errors = 0;
  let warnings = 0;
  const label = `[Index ${index} | ${item?.id || 'NO_ID'}]`;

  if (!item || typeof item !== 'object') {
    console.error(`❌ অবৈধ অবজেক্ট: ${label}`);
    return { errors: 1, warnings: 0 };
  }

  if (item.id) {
    if (seenIds.has(item.id)) {
      console.error(`❌ ডুপ্লিকেট id পাওয়া গেছে: ${label}`);
      errors++;
    }
    seenIds.add(item.id);
  }

  for (const field of REQUIRED_FIELDS) {
    if (!(field in item)) {
      console.error(`❌ ফিল্ড অনুপস্থিত (${field}): ${label}`);
      errors++;
    }
  }

  for (const field of CRITICAL_NON_EMPTY) {
    if (!item[field] || String(item[field]).trim() === '') {
      console.error(`❌ বাধ্যতামূলক ফিল্ড খালি (${field}): ${label}`);
      errors++;
    }
  }

  if (item.geography_node_id && !String(item.geography_node_id).startsWith('geo-')) {
    console.error(`❌ ভুল geography_node_id ফরম্যাট (${item.geography_node_id}): ${label}`);
    errors++;
  }

  if (!Array.isArray(item.phone_public_json)) {
    console.error(`❌ phone_public_json অবশ্যই একটি Array [...] হতে হবে: ${label}`);
    errors++;
  } else if (item.phone_public_json.length === 0) {
    console.warn(`⚠️ phone_public_json তালিকা খালি: ${label}`);
    warnings++;
  }

  if (!Array.isArray(item.services_json)) {
    console.error(`❌ services_json অবশ্যই একটি Array [...] হতে হবে: ${label}`);
    errors++;
  } else if (item.services_json.length === 0) {
    console.warn(`⚠️ services_json তালিকা খালি: ${label}`);
    warnings++;
  }

  if (!Array.isArray(item.source_refs_json)) {
    console.error(`❌ source_refs_json অবশ্যই একটি Array [...] হতে হবে: ${label}`);
    errors++;
  } else if (item.source_refs_json.length === 0) {
    console.warn(`⚠️ source_refs_json তালিকা খালি: ${label}`);
    warnings++;
  }

  if (item.data_version !== undefined && typeof item.data_version !== 'number') {
    console.error(`❌ data_version অবশ্যই সংখ্যা (Number) হতে হবে: ${label}`);
    errors++;
  }

  return { errors, warnings };
}

function validateFacilitiesFile(filePath) {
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

  const items = Array.isArray(parsed) ? parsed : [parsed];
  const seenIds = new Set();
  let totalErrors = 0;
  let totalWarnings = 0;

  items.forEach((item, index) => {
    const res = validateSingleFacility(item, index, seenIds);
    totalErrors += res.errors;
    totalWarnings += res.warnings;
  });

  console.log('\n--- প্রতিষ্ঠান (Hospital / Diagnostic) যাচাইকরণ সারাংশ ---');
  console.log(`মোট রেকর্ড: ${items.length}`);
  console.log(`ত্রুটি (Errors): ${totalErrors}`);
  console.log(`সতর্কতা (Warnings): ${totalWarnings}`);

  if (totalErrors === 0) {
    console.log('✅ প্রতিষ্ঠানের ডেটাবেজে আপলোডের জন্য ফাইলটি সম্পূর্ণ প্রস্তুত!');
  } else {
    console.log('❌ আপলোডের আগে উপরের ত্রুটিগুলো ঠিক করুন।');
    process.exit(1);
  }
}

const targetFile = process.argv[2];
if (!targetFile) {
  console.error('❌ ফাইলের পাথ দিন। উদাহরণ: node scripts/validate_facilities.js diagnostics.json');
  process.exit(1);
}
validateFacilitiesFile(targetFile);
