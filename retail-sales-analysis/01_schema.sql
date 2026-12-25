-- Retail sales schema (MySQL 8+ / SQLite 3.25+).
DROP TABLE IF EXISTS sales;
DROP TABLE IF EXISTS regions;
DROP TABLE IF EXISTS categories;
CREATE TABLE regions (region_id INTEGER PRIMARY KEY, region_name VARCHAR(40) NOT NULL UNIQUE);
CREATE TABLE categories (category_id INTEGER PRIMARY KEY, category_name VARCHAR(40) NOT NULL UNIQUE);
CREATE TABLE sales (
 order_id VARCHAR(20) PRIMARY KEY, order_date DATE NOT NULL,
 region_id INTEGER NOT NULL, category_id INTEGER NOT NULL,
 quantity INTEGER NOT NULL CHECK(quantity > 0), unit_price DECIMAL(12,2) NOT NULL,
 unit_cost DECIMAL(12,2) NOT NULL, discount_rate DECIMAL(5,4) NOT NULL CHECK(discount_rate BETWEEN 0 AND 1),
 FOREIGN KEY(region_id) REFERENCES regions(region_id), FOREIGN KEY(category_id) REFERENCES categories(category_id)
);
CREATE INDEX idx_sales_date ON sales(order_date);
CREATE INDEX idx_sales_region_category ON sales(region_id,category_id);
