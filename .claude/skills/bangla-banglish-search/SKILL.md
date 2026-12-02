---
name: bangla-banglish-search
description: Audit Bengali, English and Banglish medicine/health search normalization and relevance.
---

# Search audit

- Inspect current search code, aliases, schema, API filters and existing tests before changes.
- Test Bengali script, English terms and common Banglish transliterations.
- Normalize Unicode consistently; preserve canonical display values and source spellings.
- Treat transliteration as a search alias only, never as evidence of medicine identity.
- Check tokenization, spelling variants, partial matches, ranking, empty queries, punctuation and mixed-language input.
- Ensure results do not expose unverified medicine equivalence or unsupported clinical claims.
- Add regression tests for every discovered failure. Do not change production services.
