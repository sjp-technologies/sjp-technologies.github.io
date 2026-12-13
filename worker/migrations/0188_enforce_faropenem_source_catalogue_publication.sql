-- 0188: Idempotent publication-state enforcement for source-backed Faropenem catalogue.
-- Keeps the accepted 13-brand / 26-presentation catalogue out of the redundant second-review queue.
UPDATE medicine_brands
SET verification_status='verified',
    registry_match_status='source_catalogue',
    registry_match_note_bn='MedEx Bangladesh brand catalogue থেকে সংগৃহীত; আলাদা দ্বিতীয় প্রশাসনিক রিভিউ প্রয়োজন নেই। DGDA registry match বা clinical sign-off দাবি করা হচ্ছে না।',
    last_verified_at=strftime('%Y-%m-%dT%H:%M:%fZ','now'),
    updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now')
WHERE medicine_id='gen-faropenem'
  AND id IN (
    'faropenem-farobac-150','faropenem-farobac-200',
    'faropenem-farobest-150','faropenem-farobest-200',
    'faropenem-faromax-150','faropenem-faromax-200',
    'faropenem-faronex-150','faropenem-faronex-200',
    'faropenem-faropen-150','faropenem-faropen-200',
    'faropenem-farospec-150','faropenem-farospec-200',
    'faropenem-farpem-150','faropenem-farpem-200',
    'faropenem-kaipen-150','faropenem-kaipen-200',
    'faropenem-nemotis-150','faropenem-nemotis-200',
    'faropenem-neopem-150','faropenem-neopem-200',
    'faropenem-novofar-150','faropenem-novofar-200',
    'faropenem-orfanem-150','faropenem-orfanem-200',
    'faropenem-unipem-150','faropenem-unipem-200'
  );
