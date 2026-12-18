-- ==========================================
-- StockWise - Retail Sales & Inventory System
-- Script 07: Views and Indexes
-- Day 7
-- ==========================================

USE stockwise;

-- ==========================================
-- StockWise - Retail Sales & Inventory System
-- Script 07: Views and Indexes
-- Day 7
-- Total Queries: 21
-- ==========================================

USE stockwise;


-- ==========================================
-- PART 1: CREATING AND USING VIEWS
-- ==========================================

-- Query 1: Create Product Details View

CREATE VIEW product_details_view AS
SELECT
    p.product_id,
    p.product_name,
    c.category_name,
    p.cost_price,
    p.selling_price,
    i.quantity_on_hand
FROM products p
INNER JOIN categories c
    ON p.category_id = c.category_id
INNER JOIN inventory i
    ON p.product_id = i.product_id;


-- Query 2: Display all product details from View

SELECT *
FROM product_details_view;


-- Query 3: Create Sales Report View

CREATE VIEW sales_report_view AS
SELECT
    s.sale_id,
    c.customer_name,
    p.product_name,
    si.quantity,
    si.unit_price,
    si.subtotal
FROM sales s
INNER JOIN customers c
    ON s.customer_id = c.customer_id
INNER JOIN sale_items si
    ON s.sale_id = si.sale_id
INNER JOIN products p
    ON si.product_id = p.product_id;


-- Query 4: Display Sales Report

SELECT *
FROM sales_report_view
ORDER BY sale_id;


-- Query 5: Create Purchase Report View

CREATE VIEW purchase_report_view AS
SELECT
    pu.purchase_id,
    s.supplier_name,
    p.product_name,
    pi.quantity,
    pi.unit_cost,
    pi.subtotal,
    pu.purchase_status
FROM purchases pu
INNER JOIN suppliers s
    ON pu.supplier_id = s.supplier_id
INNER JOIN purchase_items pi
    ON pu.purchase_id = pi.purchase_id
INNER JOIN products p
    ON pi.product_id = p.product_id;


-- Query 6: Display Purchase Report

SELECT *
FROM purchase_report_view
ORDER BY purchase_id;


-- Query 7: Display only Electronics products

SELECT *
FROM product_details_view
WHERE category_name = 'Electronics';


-- Query 8: Display products sorted by selling price

SELECT *
FROM product_details_view
ORDER BY selling_price DESC;


-- Query 9: Update Product Details View using CREATE OR REPLACE

CREATE OR REPLACE VIEW product_details_view AS
SELECT
    p.product_id,
    p.product_name,
    c.category_name,
    p.cost_price,
    p.selling_price,
    p.status,
    i.quantity_on_hand
FROM products p
INNER JOIN categories c
    ON p.category_id = c.category_id
INNER JOIN inventory i
    ON p.product_id = i.product_id;


-- Query 10: Verify updated Product Details View

SELECT *
FROM product_details_view;


-- ==========================================
-- PART 2: CREATING AND VERIFYING INDEXES
-- ==========================================

-- Query 11: Create Index on Product Name

CREATE INDEX idx_products_product_name
ON products(product_name);


-- Query 12: Create Index on Customer Email

CREATE INDEX idx_customers_email
ON customers(email);


-- Query 13: Create Index on Sale Date

CREATE INDEX idx_sales_sale_date
ON sales(sale_date);


-- Query 14: View indexes on Products

SHOW INDEX FROM products;


-- Query 15: View indexes on Customers

SHOW INDEX FROM customers;


-- Query 16: View indexes on Sales

SHOW INDEX FROM sales;


-- ==========================================
-- PART 3: QUERY PERFORMANCE ANALYSIS
-- ==========================================

-- Query 17: Analyze product search using EXPLAIN

EXPLAIN
SELECT *
FROM products
WHERE product_name = 'Laptop';


-- Query 18: Analyze customer search using EXPLAIN

EXPLAIN
SELECT *
FROM customers
WHERE email = 'aarav@example.com';


-- Query 19: Analyze sales date search using EXPLAIN

EXPLAIN
SELECT *
FROM sales
WHERE sale_date = '2026-12-15';


-- ==========================================
-- PART 4: INDEX MANAGEMENT
-- ==========================================

-- Query 20: Drop Customer Email Index

DROP INDEX idx_customers_email
ON customers;


-- Query 21: Recreate Customer Email Index

CREATE INDEX idx_customers_email
ON customers(email);


-- ==========================================
-- END OF DAY 7 SQL SCRIPT
-- Total Queries: 21
-- ==========================================
