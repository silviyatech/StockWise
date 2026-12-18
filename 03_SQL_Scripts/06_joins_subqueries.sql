-- ==========================================
-- StockWise - Retail Sales & Inventory System
-- Script 06: JOINs and Subqueries
-- Day 6
-- ==========================================

USE stockwise;


-- ==========================================
-- StockWise - Retail Sales & Inventory System
-- Script 06: JOINs and Subqueries
-- Day 6
-- ==========================================

USE stockwise;


-- ==========================================
-- PART 1: JOINS
-- ==========================================

-- Query 1: INNER JOIN products and categories

SELECT
    p.product_name,
    c.category_name
FROM products p
INNER JOIN categories c
    ON p.category_id = c.category_id;


-- Query 2: INNER JOIN products, categories and inventory

SELECT
    p.product_name,
    c.category_name,
    p.selling_price,
    i.quantity_on_hand
FROM products p
INNER JOIN categories c
    ON p.category_id = c.category_id
INNER JOIN inventory i
    ON p.product_id = i.product_id;


-- Query 3: LEFT JOIN categories and products

SELECT
    c.category_name,
    p.product_name
FROM categories c
LEFT JOIN products p
    ON c.category_id = p.category_id;


-- Query 4: RIGHT JOIN products and categories

SELECT
    p.product_name,
    c.category_name
FROM products p
RIGHT JOIN categories c
    ON p.category_id = c.category_id;


-- Query 5: FULL OUTER JOIN simulation using UNION

SELECT
    p.product_name,
    c.category_name
FROM products p
LEFT JOIN categories c
    ON p.category_id = c.category_id

UNION

SELECT
    p.product_name,
    c.category_name
FROM products p
RIGHT JOIN categories c
    ON p.category_id = c.category_id;


-- Query 6: CROSS JOIN categories and customers

SELECT
    c.category_name,
    cu.customer_name
FROM categories c
CROSS JOIN customers cu;


-- Query 7: Detailed sales report using four tables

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
    ON si.product_id = p.product_id
ORDER BY s.sale_id;


-- Query 8: Detailed purchase report using four tables

SELECT
    pu.purchase_id,
    s.supplier_name,
    p.product_name,
    pi.quantity,
    pi.unit_cost,
    pi.subtotal
FROM purchases pu
INNER JOIN suppliers s
    ON pu.supplier_id = s.supplier_id
INNER JOIN purchase_items pi
    ON pu.purchase_id = pi.purchase_id
INNER JOIN products p
    ON pi.product_id = p.product_id
ORDER BY pu.purchase_id;


-- ==========================================
-- PART 2: SUBQUERIES
-- ==========================================

-- Query 9: Products priced above average selling price

SELECT
    product_name,
    selling_price
FROM products
WHERE selling_price > (
    SELECT AVG(selling_price)
    FROM products
);


-- Query 10: Products that have been sold

SELECT
    product_id,
    product_name
FROM products
WHERE product_id IN (
    SELECT product_id
    FROM sale_items
);


-- Query 11: Products that have never been sold

SELECT
    product_id,
    product_name
FROM products
WHERE product_id NOT IN (
    SELECT product_id
    FROM sale_items
);


-- Query 12: Customers who have made sales using EXISTS

SELECT
    c.customer_id,
    c.customer_name
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM sales s
    WHERE s.customer_id = c.customer_id
);


-- Query 13: Customers who have never made a sale

SELECT
    c.customer_id,
    c.customer_name
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM sales s
    WHERE s.customer_id = c.customer_id
);


-- Query 14: Products priced above their category average
-- Correlated Subquery

SELECT
    p.product_name,
    p.category_id,
    p.selling_price
FROM products p
WHERE p.selling_price > (
    SELECT AVG(p2.selling_price)
    FROM products p2
    WHERE p2.category_id = p.category_id
);


-- Query 15: Purchases above average purchase amount

SELECT
    purchase_id,
    total_amount,
    purchase_status
FROM purchases
WHERE total_amount > (
    SELECT AVG(total_amount)
    FROM purchases
);


-- ==========================================
-- END OF DAY 6 SQL SCRIPT
-- Total Queries: 15
-- ==========================================
