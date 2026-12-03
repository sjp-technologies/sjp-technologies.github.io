# MediSondhan — Diagnostic Centre Directory Expansion to 100

Date: 2026-12-03  
Goal: Build a 100-record diagnostic-centre directory covering Dhaka, Chattogram and Rangpur city, prioritising established providers and exact branches.

## Critical publication policy
- Do not label a centre "verified" from a name-only directory listing.
- Use the DGHS Facility Registry to confirm the registered facility identity, type and city/area.
- Use the provider's own official website/contact/branch page to verify that the named branch exists and to confirm its address/phone/website/services.
- Where the government registry record and provider branch evidence are not yet matched, stage the record as pending_review; never expose it publicly as verified.
- Do not invent phone numbers, addresses, operating hours, service lists or branch names.
- Do not create duplicate records for the same physical branch. Different branches are separate records only when each is independently confirmed.
- Keep the existing verified Chattogram records intact; add new branches without replacing or renaming existing rows.

## Target distribution (100 total)
Provisional planning split, to be adjusted after querying the live Production D1 count:
- Dhaka city: 40
- Chattogram city: 35
- Rangpur city: 25

The target is 100 unique diagnostic-centre records across these three cities, not 100 per city. Before writing the production migration, query the live count by city and calculate the exact number still needed. Do not infer the live count from migration file counts.

## Already present as verified in repository history (Chattogram)
The following entries are explicitly inserted as verified in migration 0065 and 0067; check the live D1 before treating them as current active rows:
1. Epic Health Care Ltd. — Main Gate Branch
2. Chevron Clinical Laboratory (Pte.) Ltd. — Panchlaish
3. Ibn Sina Diagnostic & Consultation Center — Chattogram
4. Labaid Diagnostics — Chattogram
5. Popular Diagnostic Centre Ltd. — Chattogram Branch
6. Parkview Diagnostic Center

Existing older Chattogram DGHS-derived candidate batches in migrations 0015–0018 and 0022 were originally staged as pending_review; do not count those as publicly verified.

## Strong initial provider candidates and evidence

### Chattogram
- Epic Health Care — Main Gate, East Gate, Andorkilla, Halishahar branches. Provider official page lists addresses and central phone. Source: https://www.epichcl.com/
- Chevron Clinical Laboratory — Panchlaish and other branch listings. Provider official site: https://chevronlab.com/
- Ibn Sina Diagnostic & Consultation Center — Katalganj/Panchlaish. Provider official contact page: https://www.ibnsinatrust.com/contact.php
- Labaid Diagnostics — Chattogram branch. Provider official branch page: https://labaiddiagnostics.com/branch/details/chattogram
- Popular Diagnostic Centre — Chattogram branch. Provider official branch directory: https://www.populardiagnostic.com/our-branches
- Parkview Diagnostic Center — Panchlaish. Provider official site: https://parkview.com.bd/

### Dhaka
- Popular Diagnostic Centre — Dhanmondi, English Road, Shantinagar, Shyamoli, Mirpur, Badda, Uttara Sector 4, Uttara Sector 13, Jatrabari and other listed units. Official branch directory: https://www.populardiagnostic.com/our-branches
- Ibn Sina Diagnostic & Consultation Center — Dhanmondi, Malibagh, Mirpur, Savar, Badda, Uttara, Doyagonj and other units. Official provider contact/unit pages: https://www.ibnsinatrust.com/contact.php and https://www.ibnsinatrust.com/Present_Units.php
- Labaid Diagnostics — Dhanmondi, Uttara, Kalabagan, Mirpur, Doyaganj, Gulshan and Malibagh units. Official directory: https://labaid.com.bd/en/diagnostics
- Square Hospitals diagnostic and consultation units — DGHS listing confirms a diagnostic/consultation facility in Mirpur (facility ID 33258, code 10033670). Match its current official branch address/contact before publication.

### Rangpur
- Popular Diagnostic Centre — Rangpur branch appears in the provider's official branch directory: https://www.populardiagnostic.com/our-branches
- Labaid Diagnostics — Rangpur branch appears in the provider's official diagnostic-centre directory: https://labaid.com.bd/en/diagnostics
- DGHS registry candidates in Rangpur city include:
  - Modern Digital Diagnostic Centre (facility ID 34847, code 10035259), Rangpur Sadar.
  - Sushastho Diagnostic Center, Rangpur (facility ID 34398, code 10034810), Rangpur City Corporation / Rangpur Sadar.
  - Life Diagnostic Centre (facility ID 33496, code 10033908), Rangpur City Corporation / Rangpur Sadar.
  - Rangpur Diabetic Samity (facility ID 35445, code 10035857), Rangpur City Corporation / Rangpur Sadar.
  - Global Eye & Health Care Hospital Ltd (Lab) (facility ID 39662, code 10040074), Rangpur Sadar.
  - Prime Care Hospital and Diagnostic Center, Rangpur (facility ID 37964, code 10038376), Rangpur Sadar.
These are registry candidates, not automatically verified public listings. Match provider-side evidence for branch address/contact/services before promotion.

## Primary and secondary research sources
1. DGHS / Ministry of Health and Family Welfare Facility Registry — identity, active listing, facility type and administrative location:
   https://hrm.dghs.gov.bd/public/facility-registry/reports/organization-list
   https://hrm.dghs.gov.bd/public/facility-registry/reports/organization-summary
2. Provider official branch/contact pages — branch address, phone, services and current branch presence.
3. Healthindex / Shurokkha and other directories may help discover candidates but must not alone justify verified publication.

## Implementation plan
1. Query live Production D1 diagnostics and current verified diagnostic_center count by city; do not assume totals from source migrations.
2. Build a deduplicated candidate roster to reach the 100 unique-centre target, prioritising the established providers listed above.
3. For each candidate, record official English/Bengali name, exact area/address, public phone, official website, services only when stated by provider, DGHS facility ID/code and source URLs with access date.
4. Insert only independently corroborated records as verified. Stage incomplete candidates as pending_review and keep them out of public search.
5. Add each verified facility to the unified search_index with English display name and Bengali/English/Banglish aliases; ensure city/district/area fields are correct.
6. Map records to existing geography nodes only when the correct node is confirmed.
7. Use a new forward-only, idempotent migration; never edit applied migrations or reset Production D1.
8. Deploy through the existing production workflow, then test API and browser search for English, Bengali and Banglish in all three cities and confirm the exact verified total is 100.
9. Update the operational runbook with commit, workflow run, per-city counts, verification status and remaining pending candidates.

## Known source observations (2026-12-03)
- DGHS registry confirms multiple Rangpur Sadar diagnostic listings including Modern Digital, Sushastho, Life Diagnostic, Rangpur Diabetic Samity, Global Eye & Health Care Hospital (Lab), and Prime Care.
- Popular's official directory lists a Rangpur branch and a Chattogram branch plus multiple Dhaka branches.
- Labaid's official diagnostic directory lists a Rangpur branch and multiple Dhaka branches.
- The Chattogram provider directory shows Epic branches beyond the Main Gate location, including East Gate, Andorkilla and Halishahar.
- A third-party Chattogram directory reports a large pool of diagnostic centres, useful for discovery only, not final verification.

## Safety / integrity
No production database changes are made by this planning document. Do not claim the target has been reached until the live Production D1 query and public search tests confirm 100 unique, verified diagnostic-centre records.
