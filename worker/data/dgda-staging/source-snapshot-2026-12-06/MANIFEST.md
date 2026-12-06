# MediSondhan medicine source snapshot — 2026-12-06

Source repository: https://github.com/sabsar42/Bangladesh-Medicine-Data-Analysis
Source README says the author scraped 50,000+ entries from DGDA Bangladesh. DOI: 10.17632/3x5gsr2jm3.1 (Mendeley Data).
This is a secondary scraped snapshot, not a direct DGHS OCL export and not independently regulator-verified.

## Retrieved and staged files
All files are under worker/data/dgda-staging/source-snapshot-2026-12-06/

| Dataset | Rows | Unique DAR in file |
|---|---:|---:|
| Allopathic (5 parts) | 35,015 | 34,843 |
| Ayurvedic | 5,138 | 4,325 |
| Herbal | 858 | 855 |
| Homeopathic + Biochemic | 2,481 | 2,239 |
| Unani | 8,263 | 7,318 |
| TOTAL | 51,755 | 49,580 (sum of per-file unique DARs; cross-category duplicates not reconciled) |

Allopathic data quality checks:
- Missing DAR: 0
- Missing generic: 0
- Missing manufacturer: 0
- Missing brand: 3
- Duplicate DAR rows within allopathic file: 172
- Human-use: 33,086
- Veterinary-use: 1,888

Other categories have different schemas (e.g. combined dosage/generic-strength fields) and require normalization before joining.

## Reconciliation against official target
DGHS national OCL ValueSet documentation reports 39,196 finished pharmaceutical product concepts. This staged snapshot contains 51,755 rows across several medicine systems; it must not be treated as the same universe or a replacement for the 39,196 OCL concepts.
Direct OCL concept export and comparison: NOT YET COMPLETED.
Official registry current-status check: NOT YET COMPLETED.
MediSondhan database import: 0.
Public publication: 0.

## Next processing gates
1. Obtain the official OCL concepts via the supported API/pagination.
2. Normalize each category to source-preserving staging records.
3. Reconcile by DAR/registration ID, brand, manufacturer, generic/ingredient, strength, dosage form.
4. Mark exact matches, conflicts, obsolete/duplicate entries and unverified entries.
5. Only publish individually verified products after provenance and review gates.
