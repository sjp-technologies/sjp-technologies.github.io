-- 0351: publish the ten owner-supplied, validator-approved Dhaka doctor records.
-- Source JSON supplied by the owner on 2026-12-30. No unsupplied chamber hours,
-- street addresses, BMDC numbers, or facility IDs are inferred.
-- Idempotent: existing doctor IDs and search-index rows are left unchanged.

INSERT OR IGNORE INTO doctors (
  id, name_bn, name_en, degrees_en, specialties_json, workplace_ids_json,
  chamber_locations_json, appointment_phone_public, verification_status,
  source_refs_json, last_verified_at, designation_bn, institution,
  created_by, updated_by, updated_at, data_version
) VALUES
(
  'evercare-dhk-cardio-atahar-ali','অধ্যাপক ডা. মোঃ আতাহার আলী','Prof. Dr. Md. Atahar Ali',
  'MBBS, FCPS (Internal Medicine), MD (Cardiology)',json_array('Cardiology'),'[]',
  json_array(json_object('facility_name','Evercare Hospital Dhaka','appointment_phone','+8809666710678')),
  '+8809666710678','verified',json_array('https://www.evercarebd.com/bn/dhaka/doctors/all'),
  '2026-12-30T04:28:00.000Z','সিনিয়র কনসালটেন্ট','এভারকেয়ার হাসপাতাল ঢাকা',
  'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
),
(
  'evercare-dhk-ortho-atiar-rahman','ডা. মোঃ আতিয়ার রহমান','Dr. Md. Atiar Rahman',
  'MBBS (DMC), MS (Ortho)',json_array('Orthopedics'),'[]',
  json_array(json_object('facility_name','Evercare Hospital Dhaka','appointment_phone','+8809666710678')),
  '+8809666710678','verified',json_array('https://www.evercarebd.com/bn/dhaka/doctors/all'),
  '2026-12-30T04:28:00.000Z','সিনিয়র কনসালটেন্ট','এভারকেয়ার হাসপাতাল ঢাকা',
  'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
),
(
  'evercare-dhk-endo-ahsanul-haq-amin','ডা. আহসানুল হক আমিন','Dr. Ahsanul Haq Amin',
  'MBBS, MD (Endocrinology & Metabolism)',json_array('Endocrinology & Diabetology'),'[]',
  json_array(json_object('facility_name','Evercare Hospital Dhaka','appointment_phone','+8809666710678')),
  '+8809666710678','verified',json_array('https://www.evercarebd.com/en/dhaka/doctors/all'),
  '2026-12-30T04:28:00.000Z','সিনিয়র কনসালটেন্ট','এভারকেয়ার হাসপাতাল ঢাকা',
  'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
),
(
  'evercare-dhk-neurosurg-aliuzzaman-joarder','ডা. মোঃ আলিউজ্জামান জোয়ার্দার','Dr. Md. Aliuzzaman Joarder',
  'MBBS, MS (Neurosurgery)',json_array('Neurosurgery'),'[]',
  json_array(json_object('facility_name','Evercare Hospital Dhaka','appointment_phone','+8809666710678')),
  '+8809666710678','verified',json_array('https://www.evercarebd.com/en/dhaka/doctors/all'),
  '2026-12-30T04:28:00.000Z','সিনিয়র কনসালটেন্ট','এভারকেয়ার হাসপাতাল ঢাকা',
  'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
),
(
  'evercare-dhk-pedneph-azmeri-sultana','অধ্যাপক ডা. আজমেরী সুলতানা','Prof. Dr. Azmeri Sultana',
  'MBBS, DCH, MCPS (Paediatrics), FCPS (Paediatrics), FRCP (Glasgow)',json_array('Pediatric Nephrology'),'[]',
  json_array(json_object('facility_name','Evercare Hospital Dhaka','appointment_phone','+8809666710678')),
  '+8809666710678','verified',json_array('https://www.evercarebd.com/bn/dhaka/doctors/all'),
  '2026-12-30T04:28:00.000Z','সিনিয়র কনসালটেন্ট','এভারকেয়ার হাসপাতাল ঢাকা',
  'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
),
(
  'evercare-dhk-cardio-aqm-reza','অধ্যাপক ডা. এ. কিউ. এম. রেজা','Prof. Dr. A. Q. M. Reza',
  'MBBS, MD (Cardiology)',json_array('Cardiology'),'[]',
  json_array(json_object('facility_name','Evercare Hospital Dhaka','appointment_phone','+8809666710678')),
  '+8809666710678','verified',json_array('https://www.evercarebd.com/en/dhaka/doctors/all'),
  '2026-12-30T04:28:00.000Z','সিনিয়র কনসালটেন্ট','এভারকেয়ার হাসপাতাল ঢাকা',
  'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
),
(
  'evercare-dhk-gastro-sayeda-rahim','অধ্যাপক ডা. সায়েদা রহিম','Prof. Dr. Sayeda Rahim',
  'MBBS, FCPS (Medicine), MD (Gastroenterology)',json_array('Gastroenterology & Hepatology'),'[]',
  json_array(json_object('facility_name','Evercare Hospital Dhaka','appointment_phone','+8809666710678')),
  '+8809666710678','verified',json_array('https://www.evercarebd.com/en/dhaka/doctors/all'),
  '2026-12-30T04:28:00.000Z','সিনিয়র কনসালটেন্ট','এভারকেয়ার হাসপাতাল ঢাকা',
  'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
),
(
  'labaid-dhk-ent-abm-khorshed-alam','অধ্যাপক ডা. এ. বি. এম. খোরশেদ আলম','Prof. Dr. ABM Khorshed Alam',
  'MBBS, FCPS (ENT)',json_array('ENT & Head-Neck Surgery'),'[]',
  json_array(json_object('facility_name','LABAID Specialized Hospital, Dhanmondi','appointment_phone','+8809666710606')),
  '+8809666710606','verified',json_array('https://labaid.com.bd/'),
  '2026-12-30T04:28:00.000Z','অধ্যাপক ও কনসালটেন্ট','ল্যাবএইড স্পেশালাইজড হাসপাতাল, ধানমন্ডি',
  'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
),
(
  'popular-shantinagar-cardio-toufiqur-rahman','অধ্যাপক ডা. মোঃ তৌফিকুর রহমান ফারুক','Prof. Dr. Md. Toufiqur Rahman Faruque',
  'MBBS, MD (Cardiology), FCPS (Medicine), FACC (USA)',json_array('Cardiology'),'[]',
  json_array(json_object('facility_name','Popular Diagnostic Centre Ltd., Shantinagar','appointment_phone','+8809666787803')),
  '+8809666787803','verified',json_array('https://www.populardiagnostic.com/shantinagar'),
  '2026-12-30T04:28:00.000Z','অধ্যাপক ও কনসালটেন্ট','পপুলার ডায়াগনস্টিক সেন্টার, শান্তিনগর',
  'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
),
(
  'popular-shantinagar-nephro-dilip-kumar-roy','অধ্যাপক ডা. দিলীপ কুমার রায়','Prof. Dr. Dilip Kumar Roy',
  'MBBS, MD (Nephrology)',json_array('Nephrology'),'[]',
  json_array(json_object('facility_name','Popular Diagnostic Centre Ltd., Shantinagar','appointment_phone','+8809666787803')),
  '+8809666787803','verified',json_array('https://www.populardiagnostic.com/shantinagar'),
  '2026-12-30T04:28:00.000Z','অধ্যাপক ও কনসালটেন্ট','পপুলার ডায়াগনস্টিক সেন্টার, শান্তিনগর',
  'owner-approved-publication','owner-approved-publication',strftime('%Y-%m-%dT%H:%M:%fZ','now'),1
);

INSERT OR IGNORE INTO search_index (
  entity_type, entity_id, display_bn, display_en, aliases_bn_json, aliases_en_json,
  aliases_banglish_json, normalized_tokens, district, area, specialty_or_category,
  searchable_text, updated_at
)
SELECT 'doctor', d.id, d.name_bn, d.name_en, '[]',
       json_array(d.name_en), '[]',
       lower(replace(replace(d.name_en,'.',''),'  ',' ')),
       'ঢাকা',
       CASE
         WHEN d.id LIKE 'evercare-%' THEN 'বসুন্ধরা'
         WHEN d.id LIKE 'labaid-%' THEN 'ধানমন্ডি'
         ELSE 'শান্তিনগর'
       END,
       json_extract(d.specialties_json,'$[0]'),
       trim(d.name_bn || ' ' || d.name_en || ' ' || d.degrees_en || ' ' ||
            json_extract(d.specialties_json,'$[0]') || ' ' || d.institution),
       strftime('%Y-%m-%dT%H:%M:%fZ','now')
FROM doctors d
WHERE d.id IN (
 'evercare-dhk-cardio-atahar-ali',
 'evercare-dhk-ortho-atiar-rahman',
 'evercare-dhk-endo-ahsanul-haq-amin',
 'evercare-dhk-neurosurg-aliuzzaman-joarder',
 'evercare-dhk-pedneph-azmeri-sultana',
 'evercare-dhk-cardio-aqm-reza',
 'evercare-dhk-gastro-sayeda-rahim',
 'labaid-dhk-ent-abm-khorshed-alam',
 'popular-shantinagar-cardio-toufiqur-rahman',
 'popular-shantinagar-nephro-dilip-kumar-roy'
);
