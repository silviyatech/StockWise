from django.contrib import admin
from .models import (
    Categories,
    Customers,
    Inventory,
    LowStockAlerts,
    Payments,
    Products,
    PurchaseItems,
    Purchases,
    SaleItems,
    Sales,
    Suppliers,
)

admin.site.register(Categories)
admin.site.register(Customers)
admin.site.register(Inventory)
admin.site.register(LowStockAlerts)
admin.site.register(Payments)
admin.site.register(Products)
admin.site.register(PurchaseItems)
admin.site.register(Purchases)
admin.site.register(SaleItems)
admin.site.register(Sales)
admin.site.register(Suppliers)