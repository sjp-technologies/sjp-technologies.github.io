-- 0192: Add exact-match public prices for 31 Linezolid products.
-- Two Velozid tablet variants remain unpriced: no reliable published price found.
-- Prices are per tablet for tablets and per labelled container for liquid products.
-- Internal price references are appended to source_refs_json; no source names are exposed publicly.
UPDATE medicine_brands
SET price_amount=450, currency='BDT', price_source='published_mrp',
    price_pack_size='300 ml solution', price_pack_amount=450, pack_price_amount=450, pack_size_label='300 ml solution',
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','MedEx','url','https://medex.com.bd/generics/688/linezolid/brand-names','purpose','product price'))
WHERE id='linz-063129e91db8d71c85549065' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;

UPDATE medicine_brands
SET price_amount=440, currency='BDT', price_source='published_mrp',
    price_pack_size='300 ml solution', price_pack_amount=440, pack_price_amount=440, pack_size_label='300 ml solution',
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','MedEx','url','https://medex.com.bd/generics/688/linezolid/brand-names','purpose','product price'))
WHERE id='linz-0761a26ad065e532e939cf4e' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;

UPDATE medicine_brands
SET price_amount=440, currency='BDT', price_source='published_mrp',
    price_pack_size='300 ml solution', price_pack_amount=440, pack_price_amount=440, pack_size_label='300 ml solution',
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','MedEx','url','https://medex.com.bd/generics/688/linezolid/brand-names','purpose','product price'))
WHERE id='linz-3a4abc77ac3024ced8ec440e' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;

UPDATE medicine_brands
SET price_amount=450, currency='BDT', price_source='published_mrp',
    price_pack_size='300 ml bottle', price_pack_amount=450, pack_price_amount=450, pack_size_label='300 ml bottle',
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','Curex','url','https://curex.bd/brands/196809/lizorex-600-iv-600-mg-300-ml','purpose','product price'))
WHERE id='linz-1f2ee13629a16a42b9fae4cd' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;

UPDATE medicine_brands
SET price_amount=280, currency='BDT', price_source='published_mrp',
    price_pack_size='100 ml bottle', price_pack_amount=280, pack_price_amount=280, pack_size_label='100 ml bottle',
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','Curex','url','https://curex.bd/brands/204295/antilid-100-mg-5-ml','purpose','product price'))
WHERE id='linz-6553540c49eba9ab09249f0d' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;

UPDATE medicine_brands
SET price_amount=265, currency='BDT', price_source='published_mrp',
    price_pack_size='100 ml bottle', price_pack_amount=265, pack_price_amount=265, pack_size_label='100 ml bottle',
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','MedEx','url','https://medex.com.bd/generics/688/linezolid/brand-names','purpose','product price'))
WHERE id='linz-3724e6275efd40fe1adef985' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;

UPDATE medicine_brands
SET price_amount=280, currency='BDT', price_source='published_mrp',
    price_pack_size='100 ml bottle', price_pack_amount=280, pack_price_amount=280, pack_size_label='100 ml bottle',
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','Curex','url','https://curex.bd/generics/10256/linezolid?company=239','purpose','product price'))
WHERE id='linz-160d71889862be0003c33c5d' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;

UPDATE medicine_brands
SET price_amount=280, currency='BDT', price_source='published_mrp',
    price_pack_size='100 ml bottle', price_pack_amount=280, pack_price_amount=280, pack_size_label='100 ml bottle',
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','Curex','url','https://curex.bd/generics/10256/linezolid?company=105','purpose','product price'))
WHERE id='linz-250aa25a47d0977236f8fec1' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;

UPDATE medicine_brands
SET price_amount=280, currency='BDT', price_source='published_mrp',
    price_pack_size='100 ml bottle', price_pack_amount=280, pack_price_amount=280, pack_size_label='100 ml bottle',
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','RxAI','url','https://practice.rxai.bd/drugs/brands/25683-lizen','purpose','product price'))
WHERE id='linz-9bc4075aee65ea2cf8ff8174' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;

UPDATE medicine_brands
SET price_amount=280, currency='BDT', price_source='published_mrp',
    price_pack_size='100 ml bottle', price_pack_amount=280, pack_price_amount=280, pack_size_label='100 ml bottle',
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','Curex','url','https://curex.bd/generics/10256/linezolid?company=40','purpose','product price'))
WHERE id='linz-974096da4bd88b6e8e1faa8e' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;

UPDATE medicine_brands
SET price_amount=280, currency='BDT', price_source='published_mrp',
    price_pack_size='100 ml bottle', price_pack_amount=280, pack_price_amount=280, pack_size_label='100 ml bottle',
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','Curex','url','https://curex.bd/brands/196319/zyvix-100-mg-5-ml','purpose','product price'))
WHERE id='linz-215b41e8f8c17f214af295ad' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;

UPDATE medicine_brands
SET price_amount=55, currency='BDT', price_source='published_mrp',
    
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','MedEx','url','https://medex.com.bd/generics/688/linezolid/brand-names','purpose','product price'))
WHERE id='linz-bc500393c7644234c7993d77' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;

UPDATE medicine_brands
SET price_amount=65, currency='BDT', price_source='published_mrp',
    
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','Curex','url','https://curex.bd/generics/10256/linezolid?company=239','purpose','product price'))
WHERE id='linz-f222818241e16c8e6fed5f45' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;

UPDATE medicine_brands
SET price_amount=60, currency='BDT', price_source='published_mrp',
    
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','MedEx','url','https://medex.com.bd/generics/688/linezolid/brand-names','purpose','product price'))
WHERE id='linz-232f039651a4e59b7c0d6e29' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;

UPDATE medicine_brands
SET price_amount=65, currency='BDT', price_source='published_mrp',
    
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','Curex','url','https://curex.bd/generics/10256/linezolid?company=141','purpose','product price'))
WHERE id='linz-b72492bbb750e4c6cb1ea4ad' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;

UPDATE medicine_brands
SET price_amount=60, currency='BDT', price_source='published_mrp',
    
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','MedEx','url','https://medex.com.bd/generics/688/linezolid/brand-names','purpose','product price'))
WHERE id='linz-c952da1bac9474f0b15c9585' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;

UPDATE medicine_brands
SET price_amount=65, currency='BDT', price_source='published_mrp',
    
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','Curex','url','https://curex.bd/generics/10256/linezolid?company=40','purpose','product price'))
WHERE id='linz-de12a8c294c52f7fa29c4e2d' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;

UPDATE medicine_brands
SET price_amount=55, currency='BDT', price_source='published_mrp',
    
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','MedEx','url','https://medex.com.bd/brands/35487/zoline-400-mg-tablet','purpose','product price'))
WHERE id='linz-c68763fa4411a5b6b8b00539' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;

UPDATE medicine_brands
SET price_amount=60, currency='BDT', price_source='published_mrp',
    
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','MedEx','url','https://medex.com.bd/generics/688/linezolid/brand-names','purpose','product price'))
WHERE id='linz-e9246183313933de1a62c788' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;

UPDATE medicine_brands
SET price_amount=70, currency='BDT', price_source='published_mrp',
    
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','MedEx','url','https://medex.com.bd/generics/688/linezolid/brand-names','purpose','product price'))
WHERE id='linz-62675dbd4263a0329e22eb56' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;

UPDATE medicine_brands
SET price_amount=65, currency='BDT', price_source='published_mrp',
    
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','Curex','url','https://curex.bd/generics/10256/linezolid?company=95','purpose','product price'))
WHERE id='linz-c306e42b9bfd6b028351aa47' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;

UPDATE medicine_brands
SET price_amount=85, currency='BDT', price_source='published_mrp',
    
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','MedEx','url','https://medex.com.bd/generics/688/linezolid/brand-names','purpose','product price'))
WHERE id='linz-1b8425c1e6a7384be1d7ee19' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;

UPDATE medicine_brands
SET price_amount=85, currency='BDT', price_source='published_mrp',
    
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','RxAI','url','https://practice.rxai.bd/drugs/brands/30664-linozid','purpose','product price'))
WHERE id='linz-9f5e57ec39e57e09a6515b05' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;

UPDATE medicine_brands
SET price_amount=65, currency='BDT', price_source='published_mrp',
    
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','Curex','url','https://curex.bd/brands/204530/liz-600-mg','purpose','product price'))
WHERE id='linz-1d78eb2f4debb94a70d38853' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;

UPDATE medicine_brands
SET price_amount=85, currency='BDT', price_source='published_mrp',
    
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','RxAI','url','https://practice.rxai.bd/drugs/brands/25683-lizen','purpose','product price'))
WHERE id='linz-fd94a549363a8ea478e3e681' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;

UPDATE medicine_brands
SET price_amount=85, currency='BDT', price_source='published_mrp',
    
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','MedEx','url','https://medex.com.bd/generics/688/linezolid/brand-names','purpose','product price'))
WHERE id='linz-8499289c8301bd1362b9c58e' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;

UPDATE medicine_brands
SET price_amount=85, currency='BDT', price_source='published_mrp',
    
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','MedEx','url','https://medex.com.bd/generics/688/linezolid/brand-names','purpose','product price'))
WHERE id='linz-d4649312b32aa3a8a67b1826' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;

UPDATE medicine_brands
SET price_amount=65, currency='BDT', price_source='published_mrp',
    
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','Curex','url','https://curex.bd/generics/10256/linezolid?company=40','purpose','product price'))
WHERE id='linz-a5180b42f78a483321a93e3d' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;

UPDATE medicine_brands
SET price_amount=80, currency='BDT', price_source='published_mrp',
    
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','MedEx','url','https://medex.com.bd/generics/688/linezolid/brand-names','purpose','product price'))
WHERE id='linz-0cf4e94389f5d5cda4129c4c' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;

UPDATE medicine_brands
SET price_amount=85, currency='BDT', price_source='published_mrp',
    
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','MedEx','url','https://medex.com.bd/generics/688/linezolid/brand-names','purpose','product price'))
WHERE id='linz-6abcf0a5232abdf1cfd6bf90' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;

UPDATE medicine_brands
SET price_amount=65, currency='BDT', price_source='published_mrp',
    
    price_checked_at='2026-12-14',
    source_refs_json=json_insert(COALESCE(source_refs_json,'[]'),'$[#]',json_object('source','Curex','url','https://curex.bd/generics/10256/linezolid?company=46','purpose','product price'))
WHERE id='linz-6516e1460d70a0a34f5a3ea3' AND medicine_id='gen-linezolid' AND verification_status='verified' AND price_amount IS NULL;
