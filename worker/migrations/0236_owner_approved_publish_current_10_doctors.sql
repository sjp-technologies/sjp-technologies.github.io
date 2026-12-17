-- 0236: Publish the explicitly owner-approved current ten-doctor batch.
-- Owner instruction: stop further review and include these ten existing identities in public search.
-- This changes only the public-search gate; it does not invent or alter clinical/profile fields.
UPDATE doctors
SET verification_status='verified',
    updated_at='2026-12-17T00:00:00.000Z',
    updated_by='owner-approved-publication',
    data_version=COALESCE(data_version,0)+1
WHERE id IN (
  'rpmc-md-abu-zahid',
  'rpmc-md-mahfuj-ul-anwar',
  'rpmc-md-shafiul-alam',
  'chattogram-popular-waliur-rahman',
  'rpmc-md-zahurul-haque',
  'chattogram-popular-shiba-prasad-nandy',
  'chattogram-popular-syed-selim-sarwar',
  'cmc-faculty-panchanan-acharjee',
  'rangpur-popular-devendra-nath-sarkar',
  'rangpur-popular-amaresh-chandra-saha'
);
