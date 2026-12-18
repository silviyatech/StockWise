
-- ==========================================
-- StockWise - Database Validation
-- Script 04: Data and Relationship Checks
-- ==========================================

USE stockwise;

-- 1. Check purchase totals
SELECT
    p.purchase_id,
    p.total_amount AS recorded_total,
    COALESCE(SUM(pi.subtotal), 0) AS calculated_total
FROM purchases p
LEFT JOIN purchase_items pi
    ON p.purchase_id = pi.purchase_id
GROUP BY p.purchase_id, p.total_amount;

-- 2. Check sales totals
SELECT
    s.sale_id,
    s.total_amount AS recorded_total,
    COALESCE(SUM(si.subtotal), 0) AS calculated_total
FROM sales s
LEFT JOIN sale_items si
    ON s.sale_id = si.sale_id
GROUP BY s.sale_id, s.total_amount;

-- 3. Check products without valid categories
SELECT p.product_id, p.product_name
FROM products p
LEFT JOIN categories c
    ON p.category_id = c.category_id
WHERE c.category_id IS NULL;

-- 4. Check purchases without valid suppliers
SELECT p.purchase_id, p.supplier_id
FROM purchases p
LEFT JOIN suppliers s
    ON p.supplier_id = s.supplier_id
WHERE s.supplier_id IS NULL;

-- 5. Check sales without valid customers
SELECT s.sale_id, s.customer_id
FROM sales s
LEFT JOIN customers c
    ON s.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- 6. Check purchase items without valid products
SELECT pi.purchase_item_id, pi.product_id
FROM purchase_items pi
LEFT JOIN products p
    ON pi.product_id = p.product_id
WHERE p.product_id IS NULL;

-- 7. Check sale items without valid products
SELECT si.sale_item_id, si.product_id
FROM sale_items si
LEFT JOIN products p
    ON si.product_id = p.product_id
WHERE p.product_id IS NULL;

-- 8. Check inventory without valid products
SELECT i.inventory_id, i.product_id
FROM inventory i
LEFT JOIN products p
    ON i.product_id = p.product_id
WHERE p.product_id IS NULL;

-- 9. Check payments with invalid references
SELECT p.payment_id, p.purchase_id, p.sale_id
FROM payments p
LEFT JOIN purchases pu
    ON p.purchase_id = pu.purchase_id
LEFT JOIN sales s
    ON p.sale_id = s.sale_id
WHERE
    (p.purchase_id IS NOT NULL AND pu.purchase_id IS NULL)
    OR
    (p.sale_id IS NOT NULL AND s.sale_id IS NULL);

-- 10. Check products missing inventory records
SELECT p.product_id, p.product_name
FROM products p
LEFT JOIN inventory i
    ON p.product_id = i.product_id
WHERE i.product_id IS NULL;

-- ==========================================
-- StockWise - Database Validation
-- Script 04: Data and Relationship Checks
-- ==========================================

USE stockwise;

-- 1. Check purchase totals
SELECT
    p.purchase_id,
    p.total_amount AS recorded_total,
    COALESCE(SUM(pi.subtotal), 0) AS calculated_total
FROM purchases p
LEFT JOIN purchase_items pi
    ON p.purchase_id = pi.purchase_id
GROUP BY p.purchase_id, p.total_amount;

-- 2. Check sales totals
SELECT
    s.sale_id,
    s.total_amount AS recorded_total,
    COALESCE(SUM(si.subtotal), 0) AS calculated_total
FROM sales s
LEFT JOIN sale_items si
    ON s.sale_id = si.sale_id
GROUP BY s.sale_id, s.total_amount;

-- 3. Check products without valid categories
SELECT p.product_id, p.product_name
FROM products p
LEFT JOIN categories c
    ON p.category_id = c.category_id
WHERE c.category_id IS NULL;

-- 4. Check purchases without valid suppliers
SELECT p.purchase_id, p.supplier_id
FROM purchases p
LEFT JOIN suppliers s
    ON p.supplier_id = s.supplier_id
WHERE s.supplier_id IS NULL;

-- 5. Check sales without valid customers
SELECT s.sale_id, s.customer_id
FROM sales s
LEFT JOIN customers c
    ON s.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- 6. Check purchase items without valid products
SELECT pi.purchase_item_id, pi.product_id
FROM purchase_items pi
LEFT JOIN products p
    ON pi.product_id = p.product_id
WHERE p.product_id IS NULL;

-- 7. Check sale items without valid products
SELECT si.sale_item_id, si.product_id
FROM sale_items si
LEFT JOIN products p
    ON si.product_id = p.product_id
WHERE p.product_id IS NULL;

-- 8. Check inventory without valid products
SELECT i.inventory_id, i.product_id
FROM inventory i
LEFT JOIN products p
    ON i.product_id = p.product_id
WHERE p.product_id IS NULL;

-- 9. Check payments with invalid references
SELECT p.payment_id, p.purchase_id, p.sale_id
FROM payments p
LEFT JOIN purchases pu
    ON p.purchase_id = pu.purchase_id
LEFT JOIN sales s
    ON p.sale_id = s.sale_id
WHERE
    (p.purchase_id IS NOT NULL AND pu.purchase_id IS NULL)
    OR
    (p.sale_id IS NOT NULL AND s.sale_id IS NULL);

-- 10. Check products missing inventory records
SELECT p.product_id, p.product_name
FROM products p
LEFT JOIN inventory i
    ON p.product_id = i.product_id
WHERE i.product_id IS NULL;
