# StockWise – Entity Attributes

## 1. Categories
- category_id – Unique category ID
- category_name – Name of category
- description – Category details

## 2. Products
- product_id – Unique product ID
- category_id – Category reference
- product_name – Product name
- description – Product details
- cost_price – Purchase cost per unit
- selling_price – Selling price per unit
- status – Active or inactive

## 3. Suppliers
- supplier_id – Unique supplier ID
- supplier_name – Supplier name
- contact_person – Contact person's name
- phone – Contact number
- email – Email address
- address – Supplier address

## 4. Customers
- customer_id – Unique customer ID
- customer_name – Customer name
- phone – Contact number
- email – Email address
- address – Customer address

## 5. Purchases
- purchase_id – Unique purchase ID
- supplier_id – Supplier reference
- purchase_date – Purchase date
- total_amount – Total purchase amount
- purchase_status – Purchase status

## 6. Purchase_Items
- purchase_item_id – Unique purchase item ID
- purchase_id – Purchase reference
- product_id – Product reference
- quantity – Quantity purchased
- unit_cost – Cost per unit
- subtotal – Item subtotal

## 7. Sales
- sale_id – Unique sale ID
- customer_id – Customer reference
- sale_date – Sale date
- total_amount – Total sales amount
- sale_status – Sale status

## 8. Sale_Items
- sale_item_id – Unique sale item ID
- sale_id – Sale reference
- product_id – Product reference
- quantity – Quantity sold
- unit_price – Selling price per unit
- subtotal – Item subtotal

## 9. Inventory
- inventory_id – Unique inventory ID
- product_id – Product reference
- quantity_on_hand – Available stock
- reorder_level – Minimum stock threshold
- last_updated – Last inventory update

## 10. Payments
- payment_id – Unique payment ID
- purchase_id – Related purchase, if applicable
- sale_id – Related sale, if applicable
- amount – Payment amount
- payment_date – Payment date
- payment_method – Payment method
- payment_status – Payment status