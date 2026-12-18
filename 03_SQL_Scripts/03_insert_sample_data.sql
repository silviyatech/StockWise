
-- ==========================================
-- StockWise - Retail Sales & Inventory System
-- Script 03: Insert Sample Data
-- ==========================================

USE stockwise;

-- 1. Categories
INSERT INTO categories (category_name, description) VALUES
('Electronics', 'Electronic products and accessories'),
('Clothing', 'Clothing and fashion products'),
('Groceries', 'Daily grocery items'),
('Home Appliances', 'Household electrical appliances'),
('Footwear', 'Shoes and sandals');

-- 2. Products
INSERT INTO products
(category_id, product_name, cost_price, selling_price) VALUES
(1, 'Laptop', 45000, 55000),
(1, 'Wireless Mouse', 400, 650),
(2, 'T-Shirt', 250, 499),
(2, 'Jeans', 700, 1199),
(3, 'Rice 5kg', 250, 350),
(3, 'Cooking Oil', 120, 160),
(4, 'Mixer Grinder', 1800, 2499),
(4, 'Electric Kettle', 650, 999),
(5, 'Sports Shoes', 900, 1499),
(5, 'Sandals', 300, 599);

-- 3. Suppliers
INSERT INTO suppliers
(supplier_name, contact_person, phone, email, address) VALUES
('Tech World Distributors', 'Rahul Sharma', '9876543210', 'techworld@example.com', 'Mumbai'),
('Fashion Hub Wholesale', 'Priya Patel', '9876543211', 'fashionhub@example.com', 'Pune'),
('Fresh Mart Suppliers', 'Amit Joshi', '9876543212', 'freshmart@example.com', 'Nashik'),
('Home Essentials Ltd', 'Sneha Kulkarni', '9876543213', 'homeessentials@example.com', 'Thane'),
('Step Up Footwear', 'Vikas Mehta', '9876543214', 'stepup@example.com', 'Nagpur');

-- 4. Customers
INSERT INTO customers
(customer_name, phone, email, address) VALUES
('Aarav Sharma', '9876500001', 'aarav@example.com', 'Mumbai'),
('Ananya Patil', '9876500002', 'ananya@example.com', 'Pune'),
('Rohan Desai', '9876500003', 'rohan@example.com', 'Nashik'),
('Isha Kulkarni', '9876500004', 'isha@example.com', 'Thane'),
('Kabir Mehta', '9876500005', 'kabir@example.com', 'Nagpur');

-- 5. Purchases
INSERT INTO purchases
(supplier_id, purchase_date, total_amount, purchase_status) VALUES
(1, '2026-12-10', 45400, 'RECEIVED'),
(2, '2026-12-11', 9500, 'RECEIVED'),
(3, '2026-12-12', 5000, 'RECEIVED'),
(4, '2026-12-13', 5400, 'PENDING'),
(5, '2026-12-14', 1800, 'RECEIVED');

-- 6. Purchase Items
INSERT INTO purchase_items
(purchase_id, product_id, quantity, unit_cost, subtotal) VALUES
(1, 1, 1, 45000, 45000),
(1, 2, 1, 400, 400),
(2, 3, 10, 250, 2500),
(2, 4, 10, 700, 7000),
(3, 5, 20, 250, 5000),
(4, 7, 3, 1800, 5400),
(5, 9, 2, 900, 1800);

-- 7. Sales
INSERT INTO sales
(customer_id, sale_date, total_amount, sale_status) VALUES
(1, '2026-12-15', 55650, 'COMPLETED'),
(2, '2026-12-15', 1199, 'COMPLETED'),
(3, '2026-12-16', 350, 'COMPLETED'),
(4, '2026-12-16', 2499, 'PENDING'),
(5, '2026-12-17', 1499, 'COMPLETED');

-- 8. Sale Items
INSERT INTO sale_items
(sale_id, product_id, quantity, unit_price, subtotal) VALUES
(1, 1, 1, 55000, 55000),
(2, 4, 1, 1199, 1199),
(3, 5, 1, 350, 350),
(4, 7, 1, 2499, 2499),
(5, 9, 1, 1499, 1499),
(1, 2, 1, 650, 650);

-- 9. Inventory
INSERT INTO inventory
(product_id, quantity_on_hand, reorder_level) VALUES
(1, 8, 5),
(2, 25, 10),
(3, 40, 15),
(4, 12, 5),
(5, 50, 20),
(6, 18, 10),
(7, 6, 5),
(8, 3, 5),
(9, 15, 8),
(10, 30, 10);

-- 10. Payments
INSERT INTO payments
(purchase_id, sale_id, amount, payment_date,
 payment_method, payment_status) VALUES
(1, NULL, 45400, '2026-12-10', 'BANK_TRANSFER', 'COMPLETED'),
(2, NULL, 9500, '2026-12-11', 'UPI', 'COMPLETED'),
(3, NULL, 5000, '2026-12-12', 'CASH', 'COMPLETED'),
(NULL, 1, 55650, '2026-12-15', 'CARD', 'COMPLETED'),
(NULL, 2, 1199, '2026-12-15', 'UPI', 'COMPLETED'),
(NULL, 3, 350, '2026-12-16', 'CASH', 'COMPLETED');

-- Verify sample data counts
SELECT 'categories' AS table_name, COUNT(*) AS total_records FROM categories
UNION ALL
SELECT 'products', COUNT(*) FROM products
UNION ALL
SELECT 'suppliers', COUNT(*) FROM suppliers
UNION ALL
SELECT 'customers', COUNT(*) FROM customers
UNION ALL
SELECT 'purchases', COUNT(*) FROM purchases
UNION ALL
SELECT 'purchase_items', COUNT(*) FROM purchase_items
UNION ALL
SELECT 'sales', COUNT(*) FROM sales
UNION ALL
SELECT 'sale_items', COUNT(*) FROM sale_items
UNION ALL
SELECT 'inventory', COUNT(*) FROM inventory
UNION ALL
SELECT 'payments', COUNT(*) FROM payments;
