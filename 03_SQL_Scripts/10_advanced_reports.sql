USE stockwise;

-- =========================================
-- DAY 10: ADVANCED BUSINESS REPORTS
-- =========================================

-- 1. Sales report by customer
SELECT
    c.customer_name,
    COUNT(s.sale_id) AS total_orders,
    SUM(s.total_amount) AS total_sales
FROM customers c
INNER JOIN sales s ON c.customer_id = s.customer_id
WHERE s.sale_status = 'COMPLETED'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_sales DESC;

-- 2. Best-selling products
SELECT
    p.product_name,
    SUM(si.quantity) AS units_sold,
    SUM(si.subtotal) AS revenue
FROM products p
INNER JOIN sale_items si ON p.product_id = si.product_id
INNER JOIN sales s ON si.sale_id = s.sale_id
WHERE s.sale_status = 'COMPLETED'
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC;

-- 3. Low-stock products
SELECT
    p.product_id,
    p.product_name,
    i.quantity_on_hand,
    i.reorder_level
FROM products p
INNER JOIN inventory i ON p.product_id = i.product_id
WHERE i.quantity_on_hand <= i.reorder_level;

-- 4. Inventory valuation
SELECT
    SUM(p.cost_price * i.quantity_on_hand) AS total_inventory_cost,
    SUM(p.selling_price * i.quantity_on_hand) AS potential_inventory_value
FROM products p
INNER JOIN inventory i ON p.product_id = i.product_id;

-- 5. Monthly sales report
SELECT
    DATE_FORMAT(sale_date, '%Y-%m') AS sales_month,
    COUNT(*) AS total_orders,
    SUM(total_amount) AS monthly_revenue
FROM sales
WHERE sale_status = 'COMPLETED'
GROUP BY DATE_FORMAT(sale_date, '%Y-%m')
ORDER BY sales_month;

-- 6. Supplier purchase report
SELECT
    s.supplier_name,
    COUNT(p.purchase_id) AS total_purchases,
    SUM(p.total_amount) AS total_purchase_amount
FROM suppliers s
INNER JOIN purchases p ON s.supplier_id = p.supplier_id
GROUP BY s.supplier_id, s.supplier_name
ORDER BY total_purchase_amount DESC;

-- 7. Business summary
SELECT
    (SELECT COUNT(*) FROM products) AS total_products,
    (SELECT COUNT(*) FROM customers) AS total_customers,
    (SELECT COUNT(*) FROM suppliers) AS total_suppliers,
    (SELECT COUNT(*) FROM sales
     WHERE sale_status = 'COMPLETED') AS completed_sales,
    (SELECT COALESCE(SUM(total_amount), 0) FROM sales
     WHERE sale_status = 'COMPLETED') AS total_revenue,
    (SELECT COUNT(*) FROM inventory
     WHERE quantity_on_hand <= reorder_level) AS low_stock_products;

-- 8. Final database validation
SHOW TABLES;

SELECT COUNT(*) AS total_products
FROM products;

SELECT
    COUNT(*) AS total_inventory_records,
    SUM(quantity_on_hand) AS total_stock_units
FROM inventory;

SHOW TRIGGERS;