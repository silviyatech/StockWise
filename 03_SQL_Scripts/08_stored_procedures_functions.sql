
-- ==========================================
-- StockWise - Retail Sales & Inventory System
-- Script 08: Stored Procedures and Functions
-- Day 8
-- ==========================================

USE stockwise;


-- ==========================================
-- PART 1: STORED PROCEDURES
-- ==========================================


-- Query 1: Create procedure to display all products

DELIMITER //

CREATE PROCEDURE GetAllProducts()
BEGIN
    SELECT *
    FROM products;
END //

DELIMITER ;


-- Query 2: Display all products

-- CALL GetAllProducts();


-- Query 3: Create procedure to search product by ID

CREATE PROCEDURE GetProductByID(
    IN p_product_id INT
)
SELECT *
FROM products
WHERE product_id = p_product_id;


-- Query 4: Search product by ID

-- CALL GetProductByID(1);


-- Query 5: Create procedure to display products by category

CREATE PROCEDURE GetProductsByCategory(
    IN p_category_id INT
)
SELECT
    p.product_id,
    p.product_name,
    c.category_name,
    p.selling_price
FROM products p
INNER JOIN categories c
    ON p.category_id = c.category_id
WHERE p.category_id = p_category_id;


-- Query 6: Display products by category

-- CALL GetProductsByCategory(1);


-- Query 7: Create procedure to add a new product

CREATE PROCEDURE AddNewProduct(
    IN p_product_name VARCHAR(100),
    IN p_category_id INT,
    IN p_cost_price DECIMAL(10,2),
    IN p_selling_price DECIMAL(10,2)
)
BEGIN
    INSERT INTO products (
        product_name,
        category_id,
        cost_price,
        selling_price
    )
VALUES (
    p_product_name,
    p_category_id,
    p_cost_price,
    p_selling_price
);


-- Query 8: Add a new product

-- Already tested:
-- CALL AddNewProduct('USB-C Hub', 1, 1200.00, 1799.00);


-- Query 9: Verify newly added product

-- SELECT
--     product_id,
--     product_name,
--     category_id,
--     cost_price,
--     selling_price
-- FROM products
-- WHERE product_name = 'USB-C Hub';


-- Query 10: Create procedure to update product prices

CREATE PROCEDURE UpdateProductPrices(
    IN p_product_id INT,
    IN p_cost_price DECIMAL(10,2),
    IN p_selling_price DECIMAL(10,2)
)
UPDATE products
SET
    cost_price = p_cost_price,
    selling_price = p_selling_price
WHERE product_id = p_product_id;


-- Query 11: Update product prices

-- Already tested:
-- CALL UpdateProductPrices(13, 1250.00, 1899.00);


-- Query 12: Verify updated product prices

-- SELECT
--     product_id,
--     product_name,
--     cost_price,
--     selling_price
-- FROM products
-- WHERE product_id = 13;


-- Query 13: Create procedure to check stock availability

CREATE PROCEDURE GetStockAvailability(
    IN p_product_id INT
)
SELECT
    p.product_id,
    p.product_name,
    i.quantity_on_hand,
    i.reorder_level,
    CASE
        WHEN i.quantity_on_hand <= i.reorder_level
            THEN 'LOW STOCK'
        ELSE 'STOCK AVAILABLE'
    END AS stock_status
FROM products p
INNER JOIN inventory i
    ON p.product_id = i.product_id
WHERE p.product_id = p_product_id;


-- Query 14: Check stock availability

-- CALL GetStockAvailability(8);


-- Query 15: Create procedure to display customer sales

CREATE PROCEDURE GetCustomerSales(
    IN p_customer_id INT
)
SELECT
    c.customer_id,
    c.customer_name,
    s.sale_id,
    s.sale_date,
    s.total_amount,
    s.sale_status
FROM customers c
INNER JOIN sales s
    ON c.customer_id = s.customer_id
WHERE c.customer_id = p_customer_id;


-- Query 16: Display customer sales

-- CALL GetCustomerSales(1);


-- Query 17: Create procedure to display supplier purchases

CREATE PROCEDURE GetSupplierPurchases(
    IN p_supplier_id INT
)
SELECT
    s.supplier_id,
    s.supplier_name,
    p.purchase_id,
    p.purchase_date,
    p.total_amount,
    p.purchase_status
FROM suppliers s
INNER JOIN purchases p
    ON s.supplier_id = p.supplier_id
WHERE s.supplier_id = p_supplier_id;


-- Query 18: Display supplier purchases

-- CALL GetSupplierPurchases(1);


-- ==========================================
-- PART 2: STORED FUNCTIONS
-- ==========================================


-- Query 19: Create function to calculate product profit

CREATE FUNCTION CalculateProductProfit(
    p_product_id INT
)
RETURNS DECIMAL(10,2)
DETERMINISTIC
RETURN (
    SELECT selling_price - cost_price
    FROM products
    WHERE product_id = p_product_id
);


-- Query 20: Calculate product profit

-- SELECT CalculateProductProfit(13) AS product_profit;


-- Query 21: Create function to calculate total completed sales

CREATE FUNCTION CalculateTotalSales()
RETURNS DECIMAL(10,2)
DETERMINISTIC
RETURN (
    SELECT COALESCE(SUM(total_amount), 0)
    FROM sales
    WHERE sale_status = 'COMPLETED'
);


-- Query 22: Calculate total completed sales

-- SELECT CalculateTotalSales() AS total_completed_sales;


-- Query 23: Create function to calculate total received purchases

CREATE FUNCTION CalculateTotalPurchases()
RETURNS DECIMAL(10,2)
DETERMINISTIC
RETURN (
    SELECT COALESCE(SUM(total_amount), 0)
    FROM purchases
    WHERE purchase_status = 'RECEIVED'
);


-- Query 24: Calculate total received purchases

-- SELECT CalculateTotalPurchases() AS total_received_purchases;


-- ==========================================
-- PART 3: FINAL VERIFICATION
-- ==========================================


-- Query 25: Display all stored procedures

-- SHOW PROCEDURE STATUS
-- WHERE Db = 'stockwise';


-- Query 26: Display all stored functions

-- SHOW FUNCTION STATUS
-- WHERE Db = 'stockwise';


-- ==========================================
-- END OF DAY 8
-- ==========================================


