-- Geography schema only. Data seed is split into migrations 0037-0044 for D1 limits.
CREATE TABLE IF NOT EXISTS geography_nodes (
 id TEXT PRIMARY KEY,
 node_type TEXT NOT NULL CHECK(node_type IN ('division','district','upazila','city_corporation','thana','area','union')),
 source_code TEXT NOT NULL UNIQUE,
 parent_id TEXT REFERENCES geography_nodes(id),
 name_bn TEXT NOT NULL,
 name_en TEXT NOT NULL,
 slug TEXT NOT NULL,
 folder_path TEXT NOT NULL UNIQUE,
 latitude REAL,
 longitude REAL,
 source_name TEXT NOT NULL,
 source_license TEXT NOT NULL,
 source_url TEXT NOT NULL,
 verification_status TEXT NOT NULL DEFAULT 'pending_review' CHECK(verification_status IN ('pending_review','verified','rejected')),
 created_at TEXT NOT NULL DEFAULT(strftime('%Y-%m-%dT%H:%M:%fZ','now')),
 updated_at TEXT NOT NULL DEFAULT(strftime('%Y-%m-%dT%H:%M:%fZ','now'))
);
CREATE INDEX IF NOT EXISTS idx_geo_parent_type ON geography_nodes(parent_id,node_type);
CREATE INDEX IF NOT EXISTS idx_geo_name_bn ON geography_nodes(name_bn);
CREATE INDEX IF NOT EXISTS idx_geo_name_en ON geography_nodes(name_en);
CREATE INDEX IF NOT EXISTS idx_geo_folder_path ON geography_nodes(folder_path);
ALTER TABLE facilities ADD COLUMN geography_node_id TEXT REFERENCES geography_nodes(id);
ALTER TABLE doctors ADD COLUMN geography_node_id TEXT REFERENCES geography_nodes(id);
ALTER TABLE search_index ADD COLUMN geography_node_id TEXT REFERENCES geography_nodes(id);
