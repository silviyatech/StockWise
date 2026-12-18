
-- ==========================================
-- StockWise - Retail Sales & Inventory System
-- Script 09: Triggers and Transactions
-- Day 9
-- ==========================================

USE stockwise;


-- ==========================================
-- PART 1: INVENTORY TRIGGERS
-- ==========================================


-- Query 1: Automatically increase inventory after purchase

CREATE TRIGGER AfterPurchaseItemInsert
AFTER INSERT ON purchase_items
FOR EACH ROW
UPDATE inventory
SET quantity_on_hand = quantity_on_hand + NEW.quantity
WHERE product_id = NEW.product_id;


-- Query 2: Automatically decrease inventory after sale

CREATE TRIGGER AfterSaleItemInsert
AFTER INSERT ON sale_items
FOR EACH ROW
UPDATE inventory
SET quantity_on_hand = quantity_on_hand - NEW.quantity
WHERE product_id = NEW.product_id;


-- ==========================================
-- PART 2: LOW STOCK ALERTS
-- ==========================================


-- Query 3: Create low-stock alerts table

CREATE TABLE low_stock_alerts (
    alert_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    current_quantity INT NOT NULL,
    reorder_level INT NOT NULL,
    alert_message VARCHAR(255),
    alert_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);


-- Query 4: Automatically generate low-stock alerts

CREATE TRIGGER AfterInventoryUpdate
AFTER UPDATE ON inventory
FOR EACH ROW
INSERT INTO low_stock_alerts (
    product_id,
    current_quantity,
    reorder_level,
    alert_message
)
SELECT
    NEW.product_id,
    NEW.quantity_on_hand,
    NEW.reorder_level,
    CONCAT('Low stock alert for product ID: ', NEW.product_id)
FROM DUAL
WHERE OLD.quantity_on_hand > NEW.reorder_level
  AND NEW.quantity_on_hand <= NEW.reorder_level;


-- Query 5: Test low-stock alert

-- UPDATE inventory
-- SET quantity_on_hand = 5
-- WHERE product_id = 1;


-- Query 6: View generated low-stock alerts

-- SELECT *
-- FROM low_stock_alerts
-- WHERE product_id = 1;


-- ==========================================
-- PART 3: INVENTORY PROTECTION
-- ==========================================


-- Query 7: Restore Laptop inventory after testing

-- UPDATE inventory
-- SET quantity_on_hand = 8
-- WHERE product_id = 1;


-- Query 8: Prevent negative inventory

CREATE TRIGGER PreventNegativeStock
BEFORE UPDATE ON inventory
FOR EACH ROW
SET NEW.quantity_on_hand =
    IF(
        NEW.quantity_on_hand < 0,
        OLD.quantity_on_hand,
        NEW.quantity_on_hand
    );


-- Query 9: Test negative stock protection

-- UPDATE inventory
-- SET quantity_on_hand = -5
-- WHERE product_id = 1;


-- ==========================================
-- PART 4: TRANSACTIONS
-- ==========================================


-- Query 10: Test COMMIT

-- START TRANSACTION;

-- UPDATE inventory
-- SET quantity_on_hand = quantity_on_hand + 2
-- WHERE product_id = 1;

-- COMMIT;

-- SELECT *
-- FROM inventory
-- WHERE product_id = 1;


-- Query 11: Test ROLLBACK

-- START TRANSACTION;

-- UPDATE inventory
-- SET quantity_on_hand = quantity_on_hand + 5
-- WHERE product_id = 1;

-- ROLLBACK;

-- SELECT *
-- FROM inventory
-- WHERE product_id = 1;


-- ==========================================
-- PART 5: FINAL VERIFICATION
-- ==========================================


-- Query 12: Display all triggers

-- SHOW TRIGGERS;


-- Query 13: Display low-stock alerts

-- SELECT *
-- FROM low_stock_alerts
-- ORDER BY alert_date DESC;


-- ==========================================
-- END OF DAY 9
-- ==========================================
