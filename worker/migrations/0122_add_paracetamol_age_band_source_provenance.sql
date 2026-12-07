-- 0122: add the second product-specific 500 mg SmPC referenced by the
-- paediatric/geriatric sections of the shared Paracetamol monograph.
UPDATE medicine_clinical_guidelines
SET source_refs_json='[{"id":"paracetamol-smPC-100828-2025","title":"Paracetamol 500 mg Tablet — Summary of Product Characteristics","publisher":"electronic Medicines Compendium / Medley Pharma Limited","url":"https://www.medicines.org.uk/emc/product/100828/smpc","reviewed_on":"2026-12-07","evidence":"Composition, indications, dosage, contraindications, warnings, interactions, pregnancy/lactation label, adverse effects, overdose, mechanism, storage."},{"id":"paracetamol-lactmed-2026","title":"Acetaminophen — Drugs and Lactation Database (LactMed)","publisher":"US National Library of Medicine / NIH","url":"https://www.ncbi.nlm.nih.gov/sites/books/NBK501194/","reviewed_on":"2026-12-07","evidence":"Human milk concentrations, infant exposure estimates, infant effects, breastfeeding recommendation; revision 2026-04-15."},{"id":"paracetamol-uktis-pregnancy-2023","title":"Therapeutic Use of Paracetamol in Pregnancy","publisher":"UK Teratology Information Service (UKTIS)","url":"https://uktis.org/monographs/therapeutic-use-of-paracetamol-in-pregnancy/","reviewed_on":"2026-12-07","evidence":"Pregnancy outcomes, fever-related risks, trimester-related observational signals, clinical risk-benefit; summary issued 2023-08."},{"id":"paracetamol-rcog-2026","title":"Paracetamol in pregnancy","publisher":"Royal College of Obstetricians and Gynaecologists","url":"https://www.rcog.org.uk/news/paracetamol-in-pregnancy/","reviewed_on":"2026-12-07","evidence":"2026-01-21 statement on systematic review; no clinically important increase in autism, ADHD or intellectual disability."},{"id":"paracetamol-cohort-2026","title":"Paracetamol exposure during pregnancy, major congenital malformations and perinatal/postnatal outcomes","publisher":"Human Reproduction Open / Oxford University Press","url":"https://academic.oup.com/hropen/article/2026/3/hoag037/8665291","reviewed_on":"2026-12-07","evidence":"2026 cohort: first- and third-trimester exposure not associated with major congenital malformations or adverse perinatal/postnatal outcomes."},{"id":"paracetamol-dailymed-2026","title":"Acetaminophen 500 mg tablet — Drug Facts label","publisher":"US National Library of Medicine DailyMed","url":"https://dailymed.nlm.nih.gov/dailymed/drugInfo.cfm?audience=consumer&setid=ab79fd60-8315-4c63-8045-1b0511ac268f","reviewed_on":"2026-12-07","evidence":"500 mg tablet label, liver warning, duplicate-product warning, indications and adult maximum 4,000 mg/24 h; updated 2026-04-10."},{"id":"paracetamol-smPC-101491-2025","title":"Paracetamol 500mg Tablets — Summary of Product Characteristics","publisher":"electronic Medicines Compendium / Flamingo Pharma UK Ltd","url":"https://www.medicines.org.uk/emc/product/101491/smpc","reviewed_on":"2026-12-07","evidence":"Second 500 mg tablet product label used only to document product-specific paediatric age-band variation and geriatric dosing context; not a universal Bangladesh dosing instruction."}]',
    clinical_sections_json=json_set(
      clinical_sections_json,
      '$.sources_verification.source_ids', json('["paracetamol-smPC-100828-2025","paracetamol-lactmed-2026","paracetamol-uktis-pregnancy-2023","paracetamol-rcog-2026","paracetamol-cohort-2026","paracetamol-dailymed-2026","paracetamol-smPC-101491-2025"]'),
      '$.sources_verification.content.bn',
      'তথ্যসূত্র 7 ডিসেম্বর 2026-এ পর্যালোচিত। প্রধান উৎস: UK SmPC (2025; দুটি 500 mg tablet product label), UKTIS pregnancy summary (2023), RCOG pregnancy evidence update (2026), Human Reproduction Open cohort (2026), NIH/NLM LactMed (2026) এবং DailyMed 500 mg label (2026)। UK/US label বাংলাদেশ DGDA অনুমোদনের বিকল্প নয়; ব্র্যান্ডভিত্তিক leaflet ও স্থানীয় নির্দেশনা আলাদাভাবে যাচাই করতে হবে। পেশাদার ফার্মাসিস্ট/চিকিৎসকের sign-off বাকি।',
      '$.sources_verification.content.en',
      'Sources reviewed 2026-12-07: two UK SmPCs for 500 mg tablet products (2025), UKTIS pregnancy summary (2023), RCOG pregnancy evidence update (2026), Human Reproduction Open cohort (2026), NIH/NLM LactMed (2026), and DailyMed 500 mg label (2026). UK/US labelling is not Bangladesh DGDA approval; each Bangladesh brand leaflet and local direction must be checked separately. Pharmacist/clinician sign-off remains pending.'
    ),
    section_review_json=json_set(
      section_review_json,
      '$.sections.sources_verification.source_ids', json('["paracetamol-smPC-100828-2025","paracetamol-lactmed-2026","paracetamol-uktis-pregnancy-2023","paracetamol-rcog-2026","paracetamol-cohort-2026","paracetamol-dailymed-2026","paracetamol-smPC-101491-2025"]')
    ),
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE id='guideline-paracetamol-500-tablet'
  AND medicine_id='gen-paracetamol'
  AND strength='500 mg'
  AND dosage_form='Tablet';

INSERT INTO audit_logs(actor_uid,action,entity_type,entity_id,after_snapshot)
SELECT 'system-curation','add_paracetamol_age_band_source_provenance',
       'medicine_clinical_guideline',id,
       json_object('added_source','paracetamol-smPC-101491-2025',
                   'source_scope','product-specific paediatric age bands; not a universal dose',
                   'guideline_status',guideline_status,
                   'professional_signoff','pending')
FROM medicine_clinical_guidelines
WHERE id='guideline-paracetamol-500-tablet';
