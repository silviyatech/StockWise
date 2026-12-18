-- ==========================================
-- StockWise - Retail Sales & Inventory System
-- Script 05: Basic SQL Queries
-- Day 5
-- ==========================================

USE stockwise;


USE stockwise;

-- ==========================================
-- DAY 5: PRACTICAL BUSINESS QUERIES
-- ==========================================

-- Query 1: Products that need restocking
SELECT
    p.product_name,
    i.quantity_on_hand,
    i.reorder_level
FROM inventory i
JOIN products p
    ON i.product_id = p.product_id
WHERE i.quantity_on_hand <= i.reorder_level;


-- Query 2: Find the most expensive product
SELECT product_name, selling_price
FROM products
ORDER BY selling_price DESC
LIMIT 1;


-- Query 3: Calculate total completed sales
SELECT SUM(total_amount) AS total_completed_sales
FROM sales
WHERE sale_status = 'COMPLETED';

-- Query 4: Products priced above ₹1,000
SELECT product_name, selling_price
FROM products
WHERE selling_price > 1000
ORDER BY selling_price DESC;

-- Query 5: Total amount spent on purchases
SELECT SUM(total_amount) AS total_purchase_amount
FROM purchases
WHERE purchase_status = 'RECEIVED';

-- Query 6: Customer-wise sales report
SELECT
    c.customer_name,
    SUM(s.total_amount) AS total_spent
FROM customers c
JOIN sales s
    ON c.customer_id = s.customer_id
WHERE s.sale_status = 'COMPLETED'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spent DESC;

-- Query 7: Count completed sales
SELECT COUNT(*) AS completed_sales
FROM sales
WHERE sale_status = 'COMPLETED';

-- Query 8: Product-wise sales quantity
SELECT
    p.product_name,
    SUM(si.quantity) AS total_quantity_sold
FROM products p
JOIN sale_items si
    ON p.product_id = si.product_id
JOIN sales s
    ON si.sale_id = s.sale_id
WHERE s.sale_status = 'COMPLETED'
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity_sold DESC;

-- Query 9: Product-wise revenue
SELECT
    p.product_name,
    SUM(si.subtotal) AS total_revenue
FROM products p
JOIN sale_items si
    ON p.product_id = si.product_id
JOIN sales s
    ON si.sale_id = s.sale_id
WHERE s.sale_status = 'COMPLETED'
GROUP BY p.product_id, p.product_name
ORDER BY total_revenue DESC;

-- Query 10: Supplier-wise purchase report
SELECT
    sp.supplier_name,
    SUM(p.total_amount) AS total_purchase_amount
FROM suppliers sp
JOIN purchases p
    ON sp.supplier_id = p.supplier_id
WHERE p.purchase_status = 'RECEIVED'
GROUP BY sp.supplier_id, sp.supplier_name
ORDER BY total_purchase_amount DESC;

-- Query 11: Display pending sales
SELECT
    s.sale_id,
    c.customer_name,
    s.sale_date,
    s.total_amount,
    s.sale_status
FROM sales s
JOIN customers c
    ON s.customer_id = c.customer_id
WHERE s.sale_status = 'PENDING';

-- Query 12: Category-wise product analysis
SELECT
    c.category_name,
    COUNT(p.product_id) AS total_products
FROM categories c
LEFT JOIN products p
    ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name
ORDER BY total_products DESC;

-- Query 13: Products below reorder level
SELECT
    p.product_name,
    i.quantity_on_hand,
    i.reorder_level
FROM products p
JOIN inventory i
    ON p.product_id = i.product_id
WHERE i.quantity_on_hand < i.reorder_level;

-- Query 14: Payment method analysis
SELECT
    payment_method,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM payments
WHERE payment_status = 'COMPLETED'
GROUP BY payment_method
ORDER BY total_amount DESC;

-- Query 15: Sales summary report
SELECT
    COUNT(*) AS total_sales,
    SUM(total_amount) AS total_sales_amount,
    AVG(total_amount) AS average_sale_amount,
    MIN(total_amount) AS smallest_sale,
    MAX(total_amount) AS largest_sale
FROM sales
WHERE sale_status = 'COMPLETED';