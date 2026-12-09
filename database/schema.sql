PRAGMA foreign_keys=ON;
CREATE TABLE IF NOT EXISTS users (
 id TEXT PRIMARY KEY, full_name TEXT NOT NULL, phone TEXT NOT NULL UNIQUE, email TEXT UNIQUE,
 password_hash TEXT NOT NULL, role TEXT NOT NULL DEFAULT 'customer' CHECK(role IN('customer','seller','service_provider','adoption_partner','admin')),
 status TEXT NOT NULL DEFAULT 'active' CHECK(status IN('active','pending','suspended')), created_at TEXT NOT NULL DEFAULT(datetime('now')), updated_at TEXT NOT NULL DEFAULT(datetime('now'))
);
CREATE TABLE IF NOT EXISTS auth_sessions (
 id TEXT PRIMARY KEY, user_id TEXT NOT NULL REFERENCES users(id) ON DELETE CASCADE, token_hash TEXT NOT NULL UNIQUE,
 expires_at TEXT NOT NULL, created_at TEXT NOT NULL DEFAULT(datetime('now')), last_seen_at TEXT
);
CREATE INDEX IF NOT EXISTS auth_sessions_user_idx ON auth_sessions(user_id,expires_at);
CREATE TABLE IF NOT EXISTS sellers (
 id TEXT PRIMARY KEY, user_id TEXT UNIQUE REFERENCES users(id), business_name TEXT NOT NULL, owner_name TEXT NOT NULL,
 phone TEXT NOT NULL, email TEXT, business_type TEXT NOT NULL, city TEXT NOT NULL DEFAULT 'Dhaka', area TEXT, address TEXT,
 description TEXT, verification_status TEXT NOT NULL DEFAULT 'pending' CHECK(verification_status IN('pending','approved','rejected','suspended')),
 verified_at TEXT, created_at TEXT NOT NULL DEFAULT(datetime('now'))
);
CREATE TABLE IF NOT EXISTS listings (
 id TEXT PRIMARY KEY, seller_id TEXT REFERENCES sellers(id), listing_type TEXT NOT NULL CHECK(listing_type IN('product','service','adoption')),
 title TEXT NOT NULL, description TEXT, category TEXT NOT NULL, price INTEGER CHECK(price IS NULL OR price>=0),
 currency TEXT NOT NULL DEFAULT 'BDT', stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK(stock_quantity>=0),
 city TEXT NOT NULL DEFAULT 'Dhaka', area TEXT, address TEXT, image_url TEXT,
 status TEXT NOT NULL DEFAULT 'pending' CHECK(status IN('draft','pending','approved','rejected','paused')),
 created_at TEXT NOT NULL DEFAULT(datetime('now')), updated_at TEXT NOT NULL DEFAULT(datetime('now'))
);
CREATE INDEX IF NOT EXISTS listings_public_idx ON listings(status,listing_type,category,city,area);
CREATE INDEX IF NOT EXISTS listings_seller_idx ON listings(seller_id,status);
CREATE TABLE IF NOT EXISTS customers (
 id TEXT PRIMARY KEY, user_id TEXT NOT NULL UNIQUE REFERENCES users(id) ON DELETE CASCADE,
 full_name TEXT NOT NULL, phone TEXT NOT NULL, email TEXT, created_at TEXT NOT NULL DEFAULT(datetime('now'))
);
CREATE TABLE IF NOT EXISTS customer_addresses (
 id TEXT PRIMARY KEY, customer_id TEXT NOT NULL REFERENCES customers(id) ON DELETE CASCADE,
 recipient_name TEXT NOT NULL, phone TEXT NOT NULL, address TEXT NOT NULL, city TEXT NOT NULL DEFAULT 'Dhaka',
 area TEXT NOT NULL, landmark TEXT, is_default INTEGER NOT NULL DEFAULT 0 CHECK(is_default IN(0,1)),
 created_at TEXT NOT NULL DEFAULT(datetime('now'))
);
CREATE TABLE IF NOT EXISTS orders (
 id TEXT PRIMARY KEY, customer_id TEXT NOT NULL REFERENCES customers(id), seller_id TEXT NOT NULL REFERENCES sellers(id),
 status TEXT NOT NULL DEFAULT 'pending' CHECK(status IN('pending','confirmed','processing','shipped','delivered','cancelled','refunded')),
 payment_method TEXT NOT NULL DEFAULT 'cod' CHECK(payment_method IN('cod','gateway','manual')),
 payment_status TEXT NOT NULL DEFAULT 'unpaid' CHECK(payment_status IN('unpaid','pending','paid','failed','refunded')),
 subtotal INTEGER NOT NULL CHECK(subtotal>=0), delivery_fee INTEGER NOT NULL DEFAULT 0 CHECK(delivery_fee>=0),
 platform_fee INTEGER NOT NULL DEFAULT 0 CHECK(platform_fee>=0), total INTEGER NOT NULL CHECK(total>=0),
 delivery_name TEXT NOT NULL, delivery_phone TEXT NOT NULL, delivery_address TEXT NOT NULL, city TEXT NOT NULL, area TEXT,
 notes TEXT, created_at TEXT NOT NULL DEFAULT(datetime('now')), updated_at TEXT NOT NULL DEFAULT(datetime('now'))
);
CREATE INDEX IF NOT EXISTS orders_customer_idx ON orders(customer_id,created_at);
CREATE INDEX IF NOT EXISTS orders_seller_idx ON orders(seller_id,status,created_at);
CREATE TABLE IF NOT EXISTS order_items (
 id TEXT PRIMARY KEY, order_id TEXT NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
 listing_id TEXT REFERENCES listings(id), title_snapshot TEXT NOT NULL, unit_price INTEGER NOT NULL CHECK(unit_price>=0),
 quantity INTEGER NOT NULL CHECK(quantity>0), line_total INTEGER NOT NULL CHECK(line_total>=0)
);
CREATE TABLE IF NOT EXISTS service_bookings (
 id TEXT PRIMARY KEY, customer_id TEXT REFERENCES customers(id), listing_id TEXT NOT NULL REFERENCES listings(id),
 requested_date TEXT, customer_name TEXT NOT NULL, customer_phone TEXT NOT NULL, notes TEXT,
 status TEXT NOT NULL DEFAULT 'requested' CHECK(status IN('requested','accepted','declined','completed','cancelled')),
 created_at TEXT NOT NULL DEFAULT(datetime('now')), updated_at TEXT NOT NULL DEFAULT(datetime('now'))
);
CREATE TABLE IF NOT EXISTS adoption_applications (
 id TEXT PRIMARY KEY, listing_id TEXT NOT NULL REFERENCES listings(id), applicant_name TEXT NOT NULL,
 phone TEXT NOT NULL, address TEXT NOT NULL, household_details TEXT, experience TEXT, status TEXT NOT NULL DEFAULT 'pending',
 created_at TEXT NOT NULL DEFAULT(datetime('now'))
);
CREATE TABLE IF NOT EXISTS partner_leads (
 id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL, phone TEXT NOT NULL, business_type TEXT NOT NULL,
 created_at TEXT NOT NULL DEFAULT(datetime('now'))
);
CREATE TABLE IF NOT EXISTS reviews (
 id TEXT PRIMARY KEY, customer_id TEXT NOT NULL REFERENCES customers(id), listing_id TEXT NOT NULL REFERENCES listings(id),
 rating INTEGER NOT NULL CHECK(rating BETWEEN 1 AND 5), review_text TEXT, status TEXT NOT NULL DEFAULT 'pending',
 created_at TEXT NOT NULL DEFAULT(datetime('now'))
);
CREATE TABLE IF NOT EXISTS favorites (
 customer_id TEXT NOT NULL REFERENCES customers(id), listing_id TEXT NOT NULL REFERENCES listings(id),
 created_at TEXT NOT NULL DEFAULT(datetime('now')), PRIMARY KEY(customer_id,listing_id)
);
CREATE TABLE IF NOT EXISTS moderation_reports (
 id TEXT PRIMARY KEY, reporter_user_id TEXT REFERENCES users(id), listing_id TEXT REFERENCES listings(id),
 reason TEXT NOT NULL, details TEXT, status TEXT NOT NULL DEFAULT 'open', created_at TEXT NOT NULL DEFAULT(datetime('now'))
);
CREATE TABLE IF NOT EXISTS seller_settlements (
 id TEXT PRIMARY KEY, seller_id TEXT NOT NULL REFERENCES sellers(id), period_start TEXT NOT NULL, period_end TEXT NOT NULL,
 gross_amount INTEGER NOT NULL CHECK(gross_amount>=0), platform_fee INTEGER NOT NULL CHECK(platform_fee>=0),
 net_amount INTEGER NOT NULL CHECK(net_amount>=0), status TEXT NOT NULL DEFAULT 'pending', paid_at TEXT,
 created_at TEXT NOT NULL DEFAULT(datetime('now'))
);
CREATE TABLE IF NOT EXISTS admin_audit_log (
 id INTEGER PRIMARY KEY AUTOINCREMENT, actor_id TEXT REFERENCES users(id), action TEXT NOT NULL,
 target_type TEXT, target_id TEXT, details TEXT, created_at TEXT NOT NULL DEFAULT(datetime('now'))
);