// Trigger the required doctor-data validation check; validation rules are unchanged.
// Existing doctor validation rules are intentionally unchanged.
// MediSondhan Doctor JSON Validator (Node.js)
// ব্যবহার: node validate_doctors.js medisondhan_dhaka_20_doctors_v2.json

const fs = require('fs');

const REQUIRED_FIELDS = [
  'doctor_id',
  'name_bn',
  'name_en',
  'bmdc_registration',
  'verification_status',
  'last_verified_at',
  'designation_bn',
  'designation_en',
  'qualification',
  'degrees',
  'specialty',
  'workplace_id',
  'workplace_bn',
  'division',
  'district',
  'geography_id',
  'chambers',
  'sources'
];

const CRITICAL_NON_EMPTY = [
  'doctor_id',
  'name_bn',
  'name_en',
  'specialty',
  'division',
  'district',
  'geography_id'
];

function validateDoctorsFile(filePath) {
  let rawData;
  try {
    rawData = fs.readFileSync(filePath, 'utf8');
  } catch (err) {
    console.error(`❌ ফাইল পড়া যাচ্ছে না: ${err.message}`);
    process.exit(1);
  }

  let doctors;
  try {
    doctors = JSON.parse(rawData);
  } catch (err) {
    console.error(`❌ অবৈধ JSON ফরম্যাট: ${err.message}`);
    process.exit(1);
  }

  if (!Array.isArray(doctors)) {
    console.error('❌ মূল ডেটা অবশ্যই একটি JSON Array [...] হতে হবে।');
    process.exit(1);
  }

  const seenIds = new Set();
  let errorCount = 0;
  let warningCount = 0;

  doctors.forEach((doc, index) => {
    const label = `[Index ${index} | ${doc.doctor_id || 'NO_ID'}]`;

    if (doc.doctor_id) {
      if (seenIds.has(doc.doctor_id)) {
        console.error(`❌ ডুপ্লিকেট doctor_id পাওয়া গেছে: ${label}`);
        errorCount++;
      }
      seenIds.add(doc.doctor_id);
    }

    for (const field of REQUIRED_FIELDS) {
      if (!(field in doc)) {
        console.error(`❌ ফিল্ড অনুপস্থিত (${field}): ${label}`);
        errorCount++;
      }
    }

    for (const field of CRITICAL_NON_EMPTY) {
      if (!doc[field] || String(doc[field]).trim() === '') {
        console.error(`❌ বাধ্যতামূলক ফিল্ড খালি (${field}): ${label}`);
        errorCount++;
      }
    }

    if (doc.name_en && !/^[A-Za-z.\s()-]+$/.test(doc.name_en)) {
      console.warn(`⚠️ ইংরেজি নামে অপ্রত্যাশিত অক্ষর (${doc.name_en}): ${label}`);
      warningCount++;
    }

    if (doc.geography_id && !doc.geography_id.startsWith('geo-')) {
      console.error(`❌ ভুল geography_id ফরম্যাট (${doc.geography_id}): ${label}`);
      errorCount++;
    }

    if (!Array.isArray(doc.chambers) || doc.chambers.length === 0) {
      console.warn(`⚠️ কোনো চেম্বার যুক্ত নেই: ${label}`);
      warningCount++;
    } else {
      doc.chambers.forEach((ch, cIdx) => {
        if (!ch.name || !ch.phone) {
          console.error(`❌ চেম্বার #${cIdx + 1}-এ নাম বা ফোন নম্বর নেই: ${label}`);
          errorCount++;
        } else if (!ch.phone.startsWith('+880')) {
          console.warn(`⚠️ ফোন নম্বর +880 দিয়ে শুরু হয়নি (${ch.phone}): ${label}`);
          warningCount++;
        }
      });
    }
  });

  console.log('\n--- যাচাইকরণ সারাংশ ---');
  console.log(`মোট রেকর্ড: ${doctors.length}`);
  console.log(`ত্রুটি (Errors): ${errorCount}`);
  console.log(`সতর্কতা (Warnings): ${warningCount}`);

  if (errorCount === 0) {
    console.log('✅ ডেটাবেজে আপলোডের জন্য ফাইলটি সম্পূর্ণ প্রস্তুত!');
  } else {
    console.log('❌ আপলোডের আগে উপরের ত্রুটিগুলো ঠিক করুন।');
    process.exit(1);
  }
}

const targetFile = process.argv[2] || 'medisondhan_dhaka_20_doctors_v2.json';
validateDoctorsFile(targetFile);
