# MediSondhan — 18-field medicine brand publication standard

Every product presentation (brand + generic + strength + dosage form + manufacturer) must carry all 18 keys below before it is published. A missing fact is stored as the literal Bengali value **তথ্য পাওয়া যায়নি**; do not leave a field blank or infer it.

The JSON object is stored in `medicine_brands.product_details_json`. Every key has a `value` and an `evidence` array. Evidence entries should include source title, URL, source class (DGDA/DGHS official, manufacturer, or independent reference), and the fact supported. Do not claim DGDA registration merely because a DAR-like code occurs in a source snapshot.

## Required 18 fields

1. `brand_name` — brand / marketed product name
2. `generic_name` — generic name
3. `active_ingredients` — exact active ingredient(s)
4. `strength` — strength per unit / per volume
5. `dosage_form` — tablet, capsule, suspension, injection, etc.
6. `route_of_administration` — oral, topical, injection, ophthalmic, etc.
7. `release_type` — immediate, delayed, extended, modified release, or not applicable
8. `composition` — complete declared composition
9. `manufacturer` — legal manufacturer name
10. `marketing_authorization_holder` — marketing authorization holder / brand owner
11. `country_of_origin` — manufacturing country
12. `dgda_registration_number` — exact registration / DAR identifier as supported by source
13. `dgda_registration_status` — registered / status unavailable / other sourced status
14. `pack_presentation` — pack size, unit count, concentration and presentation
15. `approved_indications` — approved uses, not promotional claims
16. `contraindications` — sourced contraindications
17. `warnings_precautions` — sourced warnings and precautions
18. `storage_shelf_life` — storage conditions and shelf life

## Publication rules

- Normalize candidates by generic, then verify every brand presentation independently.
- Keep different strengths, forms, release types, and manufacturers as distinct product records.
- A DAR value is not a unique product key. Conflicting or malformed values must not merge products.
- For any unavailable fact, write `তথ্য পাওয়া যায়নি` and attach an empty evidence array plus a field-level note explaining that no reliable source was located.
- Do not invent clinical information. For indications, contraindications, warnings, storage, and shelf life, use an official product insert / manufacturer source / authoritative regulator source where available. If unavailable, record the missing-value literal.
- The five identity fields generic, active ingredient, strength, dosage form, and manufacturer must be established before publication; an unavailable value in one of these identity fields means the product identity is not safe to publish.
- Do not mark DGDA status as verified without regulator evidence.
