
from django.contrib.auth.decorators import login_required
from decimal import Decimal

from django.db import models
from django.db.models import Sum, F, ExpressionWrapper, DecimalField
from django.db.models.functions import TruncMonth
from django.shortcuts import render

from database.models import (
    Products,
    Customers,
    Suppliers,
    Sales,
    SaleItems,
    Purchases,
    PurchaseItems,
    Inventory,
)


@login_required
def dashboard(request):

    # TEMPORARY AUTHENTICATION DIAGNOSTIC
    print("DASHBOARD AUTHENTICATED:", request.user.is_authenticated)
    print("DASHBOARD USER:", request.user.username)

    # BASIC BUSINESS STATISTICS
    total_products = Products.objects.count()
    total_customers = Customers.objects.count()
    total_suppliers = Suppliers.objects.count()

    completed_sales = Sales.objects.filter(
        sale_status='COMPLETED'
    )

    total_sales_count = completed_sales.count()

    total_revenue = completed_sales.aggregate(
        total=Sum('total_amount')
    )['total'] or Decimal('0.00')

    total_purchases = Purchases.objects.filter(
        purchase_status='RECEIVED'
    ).aggregate(
        total=Sum('total_amount')
    )['total'] or Decimal('0.00')

    # INVENTORY STATISTICS
    low_stock_count = Inventory.objects.filter(
        quantity_on_hand__lte=F('reorder_level')
    ).count()

    total_stock = Inventory.objects.aggregate(
        total=Sum('quantity_on_hand')
    )['total'] or 0

    inventory_cost_value = Inventory.objects.aggregate(
        total=Sum(
            F('quantity_on_hand') * F('product__cost_price'),
            output_field=DecimalField(max_digits=14, decimal_places=2)
        )
    )['total'] or Decimal('0.00')

    inventory_selling_value = Inventory.objects.aggregate(
        total=Sum(
            F('quantity_on_hand') * F('product__selling_price'),
            output_field=DecimalField(max_digits=14, decimal_places=2)
        )
    )['total'] or Decimal('0.00')

    # PROFIT ANALYSIS
    profit_expression = ExpressionWrapper(
        F('subtotal') - (F('product__cost_price') * F('quantity')),
        output_field=DecimalField(max_digits=14, decimal_places=2)
    )

    total_profit = SaleItems.objects.filter(
        sale__sale_status='COMPLETED'
    ).aggregate(
        profit=Sum(profit_expression)
    )['profit'] or Decimal('0.00')

    # TOP-SELLING PRODUCTS
    top_products = (
        SaleItems.objects.filter(sale__sale_status='COMPLETED')
        .values('product__product_name')
        .annotate(
            total_quantity=Sum('quantity'),
            total_revenue=Sum('subtotal')
        )
        .order_by('-total_quantity')[:5]
    )

    # MONTHLY SALES REPORT
    monthly_sales = (
        completed_sales
        .annotate(month=TruncMonth('sale_date'))
        .values('month')
        .annotate(total=Sum('total_amount'))
        .order_by('month')
    )

    # RECENT SALES
    recent_sales = (
        Sales.objects.select_related('customer')
        .all()
        .order_by('-sale_date')[:5]
    )

    # LOW-STOCK PRODUCTS
    low_stock_products = (
        Inventory.objects.select_related('product')
        .filter(quantity_on_hand__lte=F('reorder_level'))
        .order_by('quantity_on_hand')[:5]
    )

    # DASHBOARD CONTEXT
    context = {
        'total_products': total_products,
        'total_customers': total_customers,
        'total_suppliers': total_suppliers,
        'total_revenue': total_revenue,
        'total_sales_count': total_sales_count,
        'total_purchases': total_purchases,
        'low_stock_count': low_stock_count,
        'total_stock': total_stock,
        'inventory_cost_value': inventory_cost_value,
        'inventory_selling_value': inventory_selling_value,
        'total_profit': total_profit,
        'top_products': top_products,
        'monthly_sales': monthly_sales,
        'recent_sales': recent_sales,
        'low_stock_products': low_stock_products,
    }

    return render(request, 'dashboard.html', context)
