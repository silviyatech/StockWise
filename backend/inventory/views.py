
from django.db import models, IntegrityError, transaction
from django.shortcuts import render, redirect, get_object_or_404
from django.contrib import messages
from django.contrib.auth.decorators import login_required

from database.models import Products, Categories, Inventory


# ==============================
# PRODUCT MANAGEMENT
# ==============================

@login_required
def product_list(request):
    products = Products.objects.select_related(
        'category'
    ).all().order_by('product_name')

    return render(request, 'products.html', {
        'products': products
    })


@login_required
def add_product(request):
    categories = Categories.objects.all()

    if request.method == 'POST':
        try:
            with transaction.atomic():
                category_id = request.POST.get('category')
                product_name = request.POST.get(
                    'product_name', ''
                ).strip()
                description = request.POST.get(
                    'description', ''
                ).strip()
                cost_price = request.POST.get('cost_price')
                selling_price = request.POST.get('selling_price')

                if not product_name or not category_id or not cost_price or not selling_price:
                    raise ValueError(
                        "Please fill in all required fields."
                    )

                if float(cost_price) < 0 or float(selling_price) < 0:
                    raise ValueError("Prices cannot be negative.")

                if float(selling_price) < float(cost_price):
                    raise ValueError(
                        "Selling price cannot be less than cost price."
                    )

                product = Products.objects.create(
                    category_id=category_id,
                    product_name=product_name,
                    description=description,
                    cost_price=cost_price,
                    selling_price=selling_price,
                    status='active'
                )

                Inventory.objects.get_or_create(
                    product=product,
                    defaults={
                        'quantity_on_hand': 0,
                        'reorder_level': 5
                    }
                )

            messages.success(
                request,
                "Product added successfully!"
            )
            return redirect('product_list')

        except (ValueError, IntegrityError) as error:
            messages.error(request, str(error))

    return render(request, 'product_form.html', {
        'categories': categories,
        'page_title': 'Add Product'
    })


@login_required
def edit_product(request, product_id):
    product = get_object_or_404(Products, pk=product_id)
    categories = Categories.objects.all()

    if request.method == 'POST':
        try:
            product_name = request.POST.get(
                'product_name', ''
            ).strip()
            category_id = request.POST.get('category')
            cost_price = request.POST.get('cost_price')
            selling_price = request.POST.get('selling_price')

            if not product_name or not category_id or not cost_price or not selling_price:
                raise ValueError(
                    "Please fill in all required fields."
                )

            if float(cost_price) < 0 or float(selling_price) < 0:
                raise ValueError("Prices cannot be negative.")

            if float(selling_price) < float(cost_price):
                raise ValueError(
                    "Selling price cannot be less than cost price."
                )

            product.product_name = product_name
            product.category_id = category_id
            product.description = request.POST.get(
                'description', ''
            ).strip()
            product.cost_price = cost_price
            product.selling_price = selling_price

            product.save()

            messages.success(
                request,
                "Product updated successfully!"
            )
            return redirect('product_list')

        except (ValueError, IntegrityError) as error:
            messages.error(request, str(error))

    return render(request, 'product_form.html', {
        'product': product,
        'categories': categories,
        'page_title': 'Edit Product'
    })


# ==============================
# DEACTIVATE PRODUCT
# ==============================

@login_required
def delete_product(request, product_id):
    if request.method == 'POST':
        product = get_object_or_404(
            Products,
            pk=product_id
        )

        try:
            product.status = 'inactive'
            product.save(update_fields=['status'])

            messages.success(
                request,
                f"{product.product_name} deactivated successfully!"
            )

        except IntegrityError:
            messages.error(
                request,
                "Unable to deactivate this product."
            )

    return redirect('product_list')


# ==============================
# INVENTORY MANAGEMENT
# ==============================

@login_required
def inventory_list(request):
    inventory_items = Inventory.objects.select_related(
        'product'
    ).all().order_by('product__product_name')

    low_stock_items = Inventory.objects.filter(
        quantity_on_hand__lte=models.F('reorder_level')
    ).count()

    return render(request, 'inventory.html', {
        'inventory_items': inventory_items,
        'low_stock_items': low_stock_items,
    })


@login_required
def update_inventory(request, inventory_id):
    inventory = get_object_or_404(
        Inventory,
        pk=inventory_id
    )

    if request.method == 'POST':
        try:
            quantity = int(
                request.POST.get('quantity_on_hand')
            )
            reorder_level = int(
                request.POST.get('reorder_level')
            )

            if quantity < 0 or reorder_level < 0:
                raise ValueError(
                    "Stock values cannot be negative."
                )

            with transaction.atomic():
                inventory.quantity_on_hand = quantity
                inventory.reorder_level = reorder_level
                inventory.save()

            messages.success(
                request,
                "Inventory updated successfully!"
            )

        except (ValueError, TypeError):
            messages.error(
                request,
                "Please enter valid non-negative whole numbers."
            )

    return redirect('inventory_list')
