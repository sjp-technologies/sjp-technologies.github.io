-- Search acceleration for MediSondhan public catalogue.
-- FTS5 replaces leading-wildcard LIKE scans over the complete search tables.
-- External-content indexes stay synchronized through triggers for all future
-- inserts, updates and deletes; aliases are indexed as stored JSON text too.

CREATE VIRTUAL TABLE IF NOT EXISTS search_index_fts USING fts5(
  display_bn,
  display_en,
  aliases_bn_json,
  aliases_en_json,
  aliases_banglish_json,
  normalized_tokens,
  searchable_text,
  content='search_index',
  content_rowid='id',
  tokenize='unicode61'
);

CREATE TRIGGER IF NOT EXISTS search_index_fts_ai AFTER INSERT ON search_index BEGIN
  INSERT INTO search_index_fts(rowid,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,normalized_tokens,searchable_text)
  VALUES(new.id,new.display_bn,new.display_en,new.aliases_bn_json,new.aliases_en_json,new.aliases_banglish_json,new.normalized_tokens,new.searchable_text);
END;

CREATE TRIGGER IF NOT EXISTS search_index_fts_ad AFTER DELETE ON search_index BEGIN
  INSERT INTO search_index_fts(search_index_fts,rowid,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,normalized_tokens,searchable_text)
  VALUES('delete',old.id,old.display_bn,old.display_en,old.aliases_bn_json,old.aliases_en_json,old.aliases_banglish_json,old.normalized_tokens,old.searchable_text);
END;

CREATE TRIGGER IF NOT EXISTS search_index_fts_au AFTER UPDATE ON search_index BEGIN
  INSERT INTO search_index_fts(search_index_fts,rowid,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,normalized_tokens,searchable_text)
  VALUES('delete',old.id,old.display_bn,old.display_en,old.aliases_bn_json,old.aliases_en_json,old.aliases_banglish_json,old.normalized_tokens,old.searchable_text);
  INSERT INTO search_index_fts(rowid,display_bn,display_en,aliases_bn_json,aliases_en_json,aliases_banglish_json,normalized_tokens,searchable_text)
  VALUES(new.id,new.display_bn,new.display_en,new.aliases_bn_json,new.aliases_en_json,new.aliases_banglish_json,new.normalized_tokens,new.searchable_text);
END;

CREATE VIRTUAL TABLE IF NOT EXISTS medicine_brands_fts USING fts5(
  brand_name_bn,
  brand_name_en,
  manufacturer_name_bn,
  manufacturer_name_en,
  aliases_bn_json,
  aliases_en_json,
  aliases_banglish_json,
  content='medicine_brands',
  content_rowid='rowid',
  tokenize='unicode61'
);

CREATE TRIGGER IF NOT EXISTS medicine_brands_fts_ai AFTER INSERT ON medicine_brands BEGIN
  INSERT INTO medicine_brands_fts(rowid,brand_name_bn,brand_name_en,manufacturer_name_bn,manufacturer_name_en,aliases_bn_json,aliases_en_json,aliases_banglish_json)
  VALUES(new.rowid,new.brand_name_bn,new.brand_name_en,new.manufacturer_name_bn,new.manufacturer_name_en,new.aliases_bn_json,new.aliases_en_json,new.aliases_banglish_json);
END;

CREATE TRIGGER IF NOT EXISTS medicine_brands_fts_ad AFTER DELETE ON medicine_brands BEGIN
  INSERT INTO medicine_brands_fts(medicine_brands_fts,rowid,brand_name_bn,brand_name_en,manufacturer_name_bn,manufacturer_name_en,aliases_bn_json,aliases_en_json,aliases_banglish_json)
  VALUES('delete',old.rowid,old.brand_name_bn,old.brand_name_en,old.manufacturer_name_bn,old.manufacturer_name_en,old.aliases_bn_json,old.aliases_en_json,old.aliases_banglish_json);
END;

CREATE TRIGGER IF NOT EXISTS medicine_brands_fts_au AFTER UPDATE ON medicine_brands BEGIN
  INSERT INTO medicine_brands_fts(medicine_brands_fts,rowid,brand_name_bn,brand_name_en,manufacturer_name_bn,manufacturer_name_en,aliases_bn_json,aliases_en_json,aliases_banglish_json)
  VALUES('delete',old.rowid,old.brand_name_bn,old.brand_name_en,old.manufacturer_name_bn,old.manufacturer_name_en,old.aliases_bn_json,old.aliases_en_json,old.aliases_banglish_json);
  INSERT INTO medicine_brands_fts(rowid,brand_name_bn,brand_name_en,manufacturer_name_bn,manufacturer_name_en,aliases_bn_json,aliases_en_json,aliases_banglish_json)
  VALUES(new.rowid,new.brand_name_bn,new.brand_name_en,new.manufacturer_name_bn,new.manufacturer_name_en,new.aliases_bn_json,new.aliases_en_json,new.aliases_banglish_json);
END;

-- Backfill existing catalogue rows into both full-text indexes.
INSERT INTO search_index_fts(search_index_fts) VALUES('rebuild');
INSERT INTO medicine_brands_fts(medicine_brands_fts) VALUES('rebuild');
