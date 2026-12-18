# This is an auto-generated Django model module.
# You'll have to do the following manually to clean this up:
#   * Rearrange models' order
#   * Make sure each model has one field with primary_key=True
#   * Make sure each ForeignKey and OneToOneField has `on_delete` set to the desired behavior
#   * Remove `managed = False` lines if you wish to allow Django to create, modify, and delete the table
# Feel free to rename the models, but don't rename db_table values or field names.
from django.db import models


class Categories(models.Model):
    category_id = models.AutoField(primary_key=True)
    category_name = models.CharField(unique=True, max_length=100)
    description = models.TextField(blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'categories'


class Customers(models.Model):
    customer_id = models.AutoField(primary_key=True)
    customer_name = models.CharField(max_length=150)
    phone = models.CharField(max_length=15, blank=True, null=True)
    email = models.CharField(unique=True, max_length=150, blank=True, null=True)
    address = models.TextField(blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'customers'


class Inventory(models.Model):
    inventory_id = models.AutoField(primary_key=True)
    product = models.OneToOneField('Products', models.DO_NOTHING)
    quantity_on_hand = models.IntegerField()
    reorder_level = models.IntegerField()
    last_updated = models.DateTimeField(blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'inventory'


class LowStockAlerts(models.Model):
    alert_id = models.AutoField(primary_key=True)
    product = models.ForeignKey('Products', models.DO_NOTHING)
    current_quantity = models.IntegerField()
    reorder_level = models.IntegerField()
    alert_message = models.CharField(max_length=255, blank=True, null=True)
    alert_date = models.DateTimeField(blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'low_stock_alerts'


class Payments(models.Model):
    payment_id = models.AutoField(primary_key=True)
    purchase = models.ForeignKey('Purchases', models.DO_NOTHING, blank=True, null=True)
    sale = models.ForeignKey('Sales', models.DO_NOTHING, blank=True, null=True)
    amount = models.DecimalField(max_digits=12, decimal_places=2)
    payment_date = models.DateField()
    payment_method = models.CharField(max_length=13)
    payment_status = models.CharField(max_length=9, blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'payments'


class Products(models.Model):
    product_id = models.AutoField(primary_key=True)
    category = models.ForeignKey(Categories, models.DO_NOTHING)
    product_name = models.CharField(max_length=150)
    description = models.TextField(blank=True, null=True)
    cost_price = models.DecimalField(max_digits=10, decimal_places=2)
    selling_price = models.DecimalField(max_digits=10, decimal_places=2)
    status = models.CharField(max_length=8, blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'products'


class PurchaseItems(models.Model):
    purchase_item_id = models.AutoField(primary_key=True)
    purchase = models.ForeignKey('Purchases', models.DO_NOTHING)
    product = models.ForeignKey(Products, models.DO_NOTHING)
    quantity = models.IntegerField()
    unit_cost = models.DecimalField(max_digits=10, decimal_places=2)
    subtotal = models.DecimalField(max_digits=12, decimal_places=2)

    class Meta:
        managed = False
        db_table = 'purchase_items'


class Purchases(models.Model):
    purchase_id = models.AutoField(primary_key=True)
    supplier = models.ForeignKey('Suppliers', models.DO_NOTHING)
    purchase_date = models.DateField()
    total_amount = models.DecimalField(max_digits=12, decimal_places=2)
    purchase_status = models.CharField(max_length=9, blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'purchases'


class SaleItems(models.Model):
    sale_item_id = models.AutoField(primary_key=True)
    sale = models.ForeignKey('Sales', models.DO_NOTHING)
    product = models.ForeignKey(Products, models.DO_NOTHING)
    quantity = models.IntegerField()
    unit_price = models.DecimalField(max_digits=10, decimal_places=2)
    subtotal = models.DecimalField(max_digits=12, decimal_places=2)

    class Meta:
        managed = False
        db_table = 'sale_items'


class Sales(models.Model):
    sale_id = models.AutoField(primary_key=True)
    customer = models.ForeignKey(Customers, models.DO_NOTHING)
    sale_date = models.DateField()
    total_amount = models.DecimalField(max_digits=12, decimal_places=2)
    sale_status = models.CharField(max_length=9, blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'sales'


class Suppliers(models.Model):
    supplier_id = models.AutoField(primary_key=True)
    supplier_name = models.CharField(max_length=150)
    contact_person = models.CharField(max_length=100, blank=True, null=True)
    phone = models.CharField(max_length=15, blank=True, null=True)
    email = models.CharField(unique=True, max_length=150, blank=True, null=True)
    address = models.TextField(blank=True, null=True)

    class Meta:
        managed = False
        db_table = 'suppliers'
