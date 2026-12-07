-- 0125: persist the complete 18-field medicine brand profile.
-- Missing values are explicit ("তথ্য পাওয়া যায়নি"), never inferred.
-- Each field's evidence is stored alongside the value in product_details_json.
ALTER TABLE medicine_brands
  ADD COLUMN product_details_json TEXT NOT NULL DEFAULT '{}';
