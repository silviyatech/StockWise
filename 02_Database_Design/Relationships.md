# StockWise – Database Relationships

## 1. One-to-One Relationships

### Products and Inventory
- One product has exactly one inventory record.
- One inventory record belongs to one product.
- Implemented using UNIQUE product_id in Inventory.

## 2. One-to-Many Relationships

### Categories and Products
- One category can contain multiple products.
- Each product belongs to one category.

### Suppliers and Purchases
- One supplier can have multiple purchases.
- Each purchase belongs to one supplier.

### Customers and Sales
- One customer can have multiple sales.
- Each sale belongs to one customer.

### Purchases and Purchase_Items
- One purchase can contain multiple purchase items.
- Each purchase item belongs to one purchase.

### Products and Purchase_Items
- One product can appear in multiple purchase items.
- Each purchase item refers to one product.

### Sales and Sale_Items
- One sale can contain multiple sale items.
- Each sale item belongs to one sale.

### Products and Sale_Items
- One product can appear in multiple sale items.
- Each sale item refers to one product.

### Purchases and Payments
- One purchase can have multiple payment records.
- Each purchase payment belongs to one purchase.

### Sales and Payments
- One sale can have multiple payment records.
- Each sale payment belongs to one sale.

## 3. Many-to-Many Relationships

### Purchases and Products
- One purchase can contain multiple products.
- One product can appear in multiple purchases.
- Purchase_Items resolves this relationship.

### Sales and Products
- One sale can contain multiple products.
- One product can appear in multiple sales.
- Sale_Items resolves this relationship.

## Summary
StockWise uses one-to-one, one-to-many and many-to-many relationships to maintain an organized relational database.