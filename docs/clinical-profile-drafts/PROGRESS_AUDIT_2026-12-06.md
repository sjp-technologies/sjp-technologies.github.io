# Medicine clinical profile progress audit — 2026-12-06

Branch: `production/medisondhan`

A fresh read of all five JSON drafts was completed. Each parses successfully and contains 15 clinical sections plus a separate Mode of Action section.

| Profile | Complete sections | Needs review | Publication gate |
|---|---:|---:|---|
| Paracetamol 500 mg tablet | 7 | 8 | draft_needs_clinical_review |
| Cetirizine 10 mg tablet | 6 | 9 | draft_needs_clinical_review |
| Metformin 500 mg tablet | 7 | 8 | draft_needs_clinical_review |
| Azithromycin 500 mg tablet | 6 | 9 | draft_needs_clinical_review |
| Paracetamol 500 mg + Caffeine 65 mg tablet (Napa Extra) | 4 | 11 | draft_needs_clinical_review |
| **Total** | **30** | **45** | **No profile is approved for publication** |

Brand associations currently recorded in drafts:
- Cetirizine: Alatrol (Square), Alatin (Concord), Acitrin (ACI).
- Metformin: Formet (Bio Pharma), Metarin (Popular).
- Azithromycin: Azin (ACME).
- Combination: Napa Extra (Beximco), kept separate from plain paracetamol.
- Plain paracetamol: brand mapping intentionally left blank pending reconciliation of the 7 individually identified verified product candidates against the legacy aggregate count of 8.

This audit does not convert any section marked `needs_review` into an approved section. The remaining 45 review flags require product leaflet/local label checks and qualified clinical review; no artificial completion or publication was performed.

Resource guardrail: no Production D1 or Turso query/write, migration, or failover test was run. All changes are GitHub draft/documentation only.
