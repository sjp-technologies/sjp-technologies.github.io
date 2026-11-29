-- MediSondhan development database: initial schema
-- Apply only to the dedicated medisondhan-dev D1 database.

PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS facilities (
  id TEXT PRIMARY KEY,
  facility_type TEXT NOT NULL CHECK (facility_type IN ('hospital','clinic','diagnostic_center','other')),
  name_bn TEXT NOT NULL,
  name_en TEXT,
  address_bn TEXT,
  address_en TEXT,
  area TEXT,
  city TEXT,
  district TEXT,
  phone_public_json TEXT NOT NULL DEFAULT '[]',
  website TEXT,
  services_json TEXT NOT NULL DEFAULT '[]',
  opening_hours_json TEXT,
  latitude REAL,
  longitude REAL,
  verification_status TEXT NOT NULL DEFAULT 'draft' CHECK (verification_status IN ('draft','pending_review','verified','rejected')),
  source_refs_json TEXT NOT NULL DEFAULT '[]',
  last_verified_at TEXT,
  created_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ','now')),
  updated_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ','now')),
  created_by TEXT,
  updated_by TEXT,
  data_version INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS doctors (
  id TEXT PRIMARY KEY,
  name_bn TEXT NOT NULL,
  name_en TEXT,
  degrees_bn TEXT,
  degrees_en TEXT,
  specialties_json TEXT NOT NULL DEFAULT '[]',
  workplace_ids_json TEXT NOT NULL DEFAULT '[]',
  chamber_locations_json TEXT NOT NULL DEFAULT '[]',
  appointment_phone_public TEXT,
  profile_image TEXT,
  verification_status TEXT NOT NULL DEFAULT 'draft' CHECK (verification_status IN ('draft','pending_review','verified','rejected')),
  source_refs_json TEXT NOT NULL DEFAULT '[]',
  last_verified_at TEXT,
  created_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ','now')),
  updated_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ','now')),
  created_by TEXT,
  updated_by TEXT,
  data_version INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS diagnostic_tests (
  id TEXT PRIMARY KEY,
  name_bn TEXT NOT NULL,
  name_en TEXT,
  category_id TEXT,
  description_bn TEXT,
  description_en TEXT,
  preparation_bn TEXT,
  preparation_en TEXT,
  price_amount REAL,
  currency TEXT NOT NULL DEFAULT 'BDT',
  price_source TEXT,
  price_checked_at TEXT,
  available_facility_ids_json TEXT NOT NULL DEFAULT '[]',
  verification_status TEXT NOT NULL DEFAULT 'draft' CHECK (verification_status IN ('draft','pending_review','verified','rejected')),
  source_refs_json TEXT NOT NULL DEFAULT '[]',
  last_verified_at TEXT,
  created_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ','now')),
  updated_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ','now')),
  created_by TEXT,
  updated_by TEXT,
  data_version INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS medicines (
  id TEXT PRIMARY KEY,
  generic_name_bn TEXT NOT NULL,
  generic_name_en TEXT,
  brand_names_bn_json TEXT NOT NULL DEFAULT '[]',
  brand_names_en_json TEXT NOT NULL DEFAULT '[]',
  dosage_form TEXT,
  strength TEXT,
  general_information_bn TEXT,
  general_information_en TEXT,
  warnings_bn TEXT,
  warnings_en TEXT,
  verification_status TEXT NOT NULL DEFAULT 'draft' CHECK (verification_status IN ('draft','pending_review','verified','rejected')),
  source_refs_json TEXT NOT NULL DEFAULT '[]',
  last_verified_at TEXT,
  created_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ','now')),
  updated_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ','now')),
  created_by TEXT,
  updated_by TEXT,
  data_version INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS health_articles (
  id TEXT PRIMARY KEY,
  title_bn TEXT NOT NULL,
  title_en TEXT,
  summary_bn TEXT,
  summary_en TEXT,
  body_bn TEXT,
  body_en TEXT,
  category_id TEXT,
  tags_json TEXT NOT NULL DEFAULT '[]',
  author_or_reviewer TEXT,
  reviewed_at TEXT,
  verification_status TEXT NOT NULL DEFAULT 'draft' CHECK (verification_status IN ('draft','pending_review','verified','rejected')),
  source_refs_json TEXT NOT NULL DEFAULT '[]',
  last_verified_at TEXT,
  created_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ','now')),
  updated_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ','now')),
  created_by TEXT,
  updated_by TEXT,
  data_version INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS emergency_services (
  id TEXT PRIMARY KEY,
  service_name_bn TEXT NOT NULL,
  service_name_en TEXT,
  phone_number TEXT NOT NULL,
  coverage_area TEXT,
  operating_notes_bn TEXT,
  operating_notes_en TEXT,
  verification_status TEXT NOT NULL DEFAULT 'draft' CHECK (verification_status IN ('draft','pending_review','verified','rejected')),
  source_refs_json TEXT NOT NULL DEFAULT '[]',
  last_verified_at TEXT,
  created_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ','now')),
  updated_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ','now')),
  created_by TEXT,
  updated_by TEXT,
  data_version INTEGER NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS search_index (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  entity_type TEXT NOT NULL CHECK (entity_type IN ('doctor','facility','diagnostic_test','medicine','health_article','emergency_service')),
  entity_id TEXT NOT NULL,
  display_bn TEXT NOT NULL,
  display_en TEXT,
  aliases_bn_json TEXT NOT NULL DEFAULT '[]',
  aliases_en_json TEXT NOT NULL DEFAULT '[]',
  aliases_banglish_json TEXT NOT NULL DEFAULT '[]',
  normalized_tokens TEXT NOT NULL DEFAULT '',
  district TEXT,
  area TEXT,
  specialty_or_category TEXT,
  searchable_text TEXT NOT NULL DEFAULT '',
  updated_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ','now')),
  UNIQUE(entity_type, entity_id)
);

CREATE TABLE IF NOT EXISTS admin_users (
  uid TEXT PRIMARY KEY,
  role TEXT NOT NULL CHECK (role IN ('editor','reviewer','administrator')),
  active INTEGER NOT NULL DEFAULT 1 CHECK (active IN (0,1)),
  created_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ','now'))
);

CREATE TABLE IF NOT EXISTS audit_logs (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  actor_uid TEXT NOT NULL,
  action TEXT NOT NULL,
  entity_type TEXT,
  entity_id TEXT,
  before_snapshot TEXT,
  after_snapshot TEXT,
  created_at TEXT NOT NULL DEFAULT (strftime('%Y-%m-%dT%H:%M:%fZ','now'))
);

CREATE INDEX IF NOT EXISTS idx_facilities_verified_type_district ON facilities(verification_status, facility_type, district);
CREATE INDEX IF NOT EXISTS idx_doctors_verified_name_bn ON doctors(verification_status, name_bn);
CREATE INDEX IF NOT EXISTS idx_tests_verified_name_bn ON diagnostic_tests(verification_status, name_bn);
CREATE INDEX IF NOT EXISTS idx_medicines_verified_generic_bn ON medicines(verification_status, generic_name_bn);
CREATE INDEX IF NOT EXISTS idx_articles_verified_category ON health_articles(verification_status, category_id);
CREATE INDEX IF NOT EXISTS idx_emergency_verified ON emergency_services(verification_status);
CREATE INDEX IF NOT EXISTS idx_search_type_district_area ON search_index(entity_type, district, area);
CREATE INDEX IF NOT EXISTS idx_search_display_bn ON search_index(display_bn);
CREATE INDEX IF NOT EXISTS idx_search_display_en ON search_index(display_en);
CREATE INDEX IF NOT EXISTS idx_audit_actor_created ON audit_logs(actor_uid, created_at);
