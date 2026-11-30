# DGDA medicine registry import

The production deployment workflow imports the first 100 concepts from the official DGHS OCL DGDA Registered Drugs ValueSet into `medicine_registry_staging` with `pending_review` status. These raw registry entries are private and are not exposed in public search until reviewed and matched to a generic ingredient, strength, and dosage form.

Source: https://fhir.dghs.gov.bd/core/ValueSet-dgda-registered-drugs
