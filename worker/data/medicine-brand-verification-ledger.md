# Medicine brand expansion — verification ledger

Date: 2026-11-30

## Policy
A product is publishable only after the exact brand + generic composition + strength + dosage form + manufacturer + current DGDA registration identity are matched to the official DGDA/DGHS registry. Manufacturer catalogues and third-party directories can identify candidates, but cannot alone promote a candidate to verified.

## First candidate staged (not public)
- Generic: Paracetamol
- Brand: Napa (নাপা)
- Strength/form: 500 mg tablet
- Manufacturer: Beximco Pharmaceuticals PLC.
- Candidate DAR shown by independent third-party listings: 186-0030-006
- Evidence: Oushodh (claims DGDA-register matching; record shown as Napa 500 mg Tablet, Paracetamol, Beximco, DGDA-listed) and Pharmasys public dashboard (shows Napa 500 mg Tablet, Beximco and DAR 186-0030-006).
- Database status: `pending_review`
- Public visibility: no
- Remaining check: retrieve the exact matching concept from the official DGDA/DGHS OCL collection and confirm the registry code, product status and product details before publication.

## Official registry
DGHS's Bangladesh Core FHIR guide identifies the DGDA Registered Drugs ValueSet as the official DGDA drug-product vocabulary, maintained in the national OCL terminology server, with 39,196 finished-product concepts. The OCL collection endpoint was not reachable during this verification attempt, so no brand has been marked verified on that basis.

## Sources
- DGHS FHIR ValueSet: https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs.html
- Oushodh: https://oushodh.dev/
- Pharmasys dashboard: https://www.pharmasys.app/dashboard

No brand candidates other than the above have been added to the production database in this checkpoint. No brand has been made publicly searchable.
