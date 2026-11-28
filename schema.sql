
PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS customers (
  id TEXT PRIMARY KEY,
  customer_code TEXT UNIQUE,
  full_name TEXT,
  phone TEXT,
  phone_normalized TEXT,
  email TEXT,
  source TEXT DEFAULT 'unknown',
  notes TEXT,
  created_at TEXT DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS products (
  id TEXT PRIMARY KEY,
  sku TEXT UNIQUE,
  name TEXT NOT NULL,
  category TEXT,
  brand TEXT,
  description TEXT,
  selling_price INTEGER NOT NULL DEFAULT 0,
  cost_price INTEGER DEFAULT 0,
  stock_quantity INTEGER NOT NULL DEFAULT 0,
  status TEXT DEFAULT 'active',
  created_at TEXT DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS orders (
  id TEXT PRIMARYPRIMARYKEY,
  order_number TEXT UNIQUE,
  customer_id TEXT,
  status TEXT DEFAULT 'pending',
  subtotal INTEGER DEFAULT 0,
  discount INTEGER DEFAULT 0,
  total_amount INTEGER DEFAULT 0,
  currency TEXT DEFAULT 'TZS',
  notes TEXT,
  created_at TEXT DEFAULT CURRENT_TIMESTAMP,
  updated_at TEXT DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE IF NOT EXISTS order_items (
  id TEXT PRIMARYPRIMARYKEY,
  order_id TEXT NOT NULL,
  product_id TEXT,
  product_name TEXT NOT NULL,
  quantity INTEGER NOT NULL DEFAULT 1,
  unit_price INTEGER NOT NULL DEFAULT 0,
  line_total INTEGER NOT NULL DEFAULT 0,
  FOREIGN KEY (order_id) REFERENCES orders(id),
  FOREIGN KEY (product_id) REFERENCES products(id)
);

CREATE TABLE IF NOT EXISTS customer_interactions (
  id TEXT PRIMARYPRIMARYKEY,
  customer_id TEXT,
  channel TEXT,
  interaction_type TEXT,
  message_summary TEXT,
  product_id TEXT,
  source_reference TEXT,
  occurred_at TEXT DEFAULT CURRENT_TIMESTAMP,
  created_at TEXT DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (customer_id) REFERENCES customers(id),
  FOREIGN KEY (product_id) REFERENCES products(id)
);

CREATE TABLE IF NOT EXISTS payments (
  id TEXT PRIMARYPRIMARYKEY,
  order_id TEXT NOT NULL,
  amount INTEGER NOT NULL,
  currency TEXT DEFAULT 'TZS',
  payment_method TEXT,
  transaction_reference TEXT,
  status TEXT DEFAULT 'pending',
  paid_at TEXT,
  created_at TEXT DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (order_id) REFERENCES orders(id)
);

CREATE TABLE IF NOT EXISTS audit_logs (
  id TEXT PRIMARYPRIMARYKEY,
  actor TEXT,
  action TEXT NOT NULL,
  entity_type TEXT NOT NULL,
  entity_id TEXT,
  details TEXT,
  created_at TEXT DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX IF NOT EXISTS idx_customers_phone
ON customers(phone_normalized);

CREATE INDEX IF NOT EXISTS idx_customers_name
ON customers(full_name);

CREATE INDEX IF NOT EXISTS idx_products_name
ON products(name);

CREATE INDEX IF NOT EXISTS idx_orders_customer
ON orders(customer_id);

CREATE INDEX IF NOT EXISTS idx_orders_status
ON orders(status);

CREATE INDEX IF NOT EXISTS idx_interactions_customer
ON customer_interactions(customer_id);

CREATE INDEX IF NOT EXISTS idx_payments_order
ON payments(order_id);
