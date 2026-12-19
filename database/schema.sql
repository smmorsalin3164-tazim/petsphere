-- PetSphere initial schema (Cloudflare D1 / SQLite)
PRAGMA foreign_keys = ON;
CREATE TABLE IF NOT EXISTS businesses (
 id TEXT PRIMARY KEY, name TEXT NOT NULL, slug TEXT NOT NULL UNIQUE,
 category TEXT NOT NULL CHECK(category IN ('shop','vet','grooming','boarding','adoption','other')),
 description TEXT, phone TEXT, email TEXT, website_url TEXT,
 address TEXT NOT NULL, city TEXT NOT NULL DEFAULT 'Dhaka',
 status TEXT NOT NULL DEFAULT 'pending' CHECK(status IN ('pending','approved','rejected','suspended')),
 created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP, updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS pets (
 id TEXT PRIMARY KEY, business_id TEXT REFERENCES businesses(id) ON DELETE SET NULL,
 name TEXT NOT NULL, species TEXT NOT NULL CHECK(species IN ('cat','dog','bird','fish','rabbit','small_pet','other')),
 description TEXT, adoption_status TEXT NOT NULL DEFAULT 'not_for_adoption', created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS products (
 id TEXT PRIMARY KEY, business_id TEXT NOT NULL REFERENCES businesses(id) ON DELETE CASCADE,
 name TEXT NOT NULL, category TEXT, description TEXT, price_bdt INTEGER CHECK(price_bdt IS NULL OR price_bdt>=0),
 image_url TEXT, availability TEXT NOT NULL DEFAULT 'unknown', created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS service_categories (
 id TEXT PRIMARY KEY, name_en TEXT NOT NULL, name_bn TEXT NOT NULL, slug TEXT NOT NULL UNIQUE
);
CREATE TABLE IF NOT EXISTS business_reviews (
 id TEXT PRIMARY KEY, business_id TEXT NOT NULL REFERENCES businesses(id) ON DELETE CASCADE,
 display_name TEXT, rating INTEGER NOT NULL CHECK(rating BETWEEN 1 AND 5), comment TEXT,
 status TEXT NOT NULL DEFAULT 'pending', created_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_businesses_category_status ON businesses(category,status);
CREATE INDEX IF NOT EXISTS idx_businesses_city ON businesses(city);
CREATE INDEX IF NOT EXISTS idx_products_business ON products(business_id);
INSERT OR IGNORE INTO service_categories(id,name_en,name_bn,slug) VALUES
('shop','Pet shops','পেট শপ','pet-shops'),('vet','Veterinary','ভেটেরিনারি','veterinary'),
('grooming','Grooming','গ্রুমিং','grooming'),('boarding','Boarding','বোর্ডিং','boarding'),('adoption','Adoption','দত্তক','adoption');