# StockWise – Primary Keys and Foreign Keys

## 1. Categories
- Primary Key: category_id

## 2. Products
- Primary Key: product_id
- Foreign Key: category_id
- References: Categories(category_id)

## 3. Suppliers
- Primary Key: supplier_id

## 4. Customers
- Primary Key: customer_id

## 5. Purchases
- Primary Key: purchase_id
- Foreign Key: supplier_id
- References: Suppliers(supplier_id)

## 6. Purchase_Items
- Primary Key: purchase_item_id
- Foreign Key: purchase_id – References Purchases(purchase_id)
- Foreign Key: product_id – References Products(product_id)

## 7. Sales
- Primary Key: sale_id
- Foreign Key: customer_id
- References: Customers(customer_id)

## 8. Sale_Items
- Primary Key: sale_item_id
- Foreign Key: sale_id – References Sales(sale_id)
- Foreign Key: product_id – References Products(product_id)

## 9. Inventory
- Primary Key: inventory_id
- Foreign Key: product_id
- References: Products(product_id)
- UNIQUE: product_id

## 10. Payments
- Primary Key: payment_id
- Foreign Key: purchase_id – References Purchases(purchase_id)
- Foreign Key: sale_id – References Sales(sale_id)
- Exactly one of purchase_id or sale_id must be provided.

## Summary
Primary Keys uniquely identify records, while Foreign Keys establish relationships between tables and maintain referential integrity.