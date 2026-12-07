# Source DARs Not Found in DGHS OCL — Triage

- Unique DARs absent from retrieved OCL export: **1307**
- Matching source rows: **1328**
- Standard-format DARs: **1137**
- Non-standard-format DARs: **170**

## Breakdown by use-for

| Use for | Source rows | Unique DARs |
|---|---:|---:|
| Human | 713 | 701 |
| Veterinary | 614 | 605 |
| R | 1 | 1 |

**Interpretation:** These DARs were not found in the 39,195 concepts retrieved from DGHS OCL on this run. Absence is not proof of invalid, cancelled, or expired registration. Keep candidates pending until checked against official product-level DGDA evidence.

## Next verification sequence
1. Resolve non-standard DAR formatting first without overwriting the raw source value.
2. Check standard-format DARs missing from OCL against official DGDA product records.
3. Verify brand, generic, strength, dosage form, manufacturer and human/veterinary designation independently.
4. Publish only individually verified products; keep unresolved entries pending.

## Full machine-readable queue

See `source-dar-not-found-ocl-2026-12-07.json` for all source rows and exact raw fields.
