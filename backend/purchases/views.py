
from decimal import Decimal, InvalidOperation
from datetime import date

from django.shortcuts import render, redirect
from django.contrib import messages
from django.contrib.auth.decorators import login_required
from django.db import transaction, IntegrityError
from django.db.models import Sum

from database.models import (
    Purchases,
    PurchaseItems,
    Payments,
    Suppliers,
    Products,
    Inventory
)


# ==============================
# PURCHASE MANAGEMENT
# ==============================

@login_required
def purchase_list(request):
    purchases = Purchases.objects.select_related(
        'supplier'
    ).all().order_by('-purchase_date')

    total_purchases = Purchases.objects.filter(
        purchase_status='RECEIVED'
    ).aggregate(
        total=Sum('total_amount')
    )['total'] or Decimal('0.00')

    return render(request, 'purchases.html', {
        'purchases': purchases,
        'total_purchases': total_purchases,
    })


@login_required
def create_purchase(request):
    suppliers = Suppliers.objects.all().order_by('supplier_name')
    products = Products.objects.all().order_by('product_name')

    product_options = []

    for product in products:
        inventory = Inventory.objects.filter(
            product_id=product.product_id
        ).first()

        product_options.append({
            'product': product,
            'stock': inventory.quantity_on_hand if inventory else 0,
        })

    if request.method == 'POST':
        try:
            supplier_id = request.POST.get('supplier')
            payment_method = request.POST.get('payment_method')

            amount_paid = Decimal(
                request.POST.get('amount_paid', '0')
            )

            product_ids = request.POST.getlist('product_id')
            quantities = request.POST.getlist('quantity')
            unit_costs = request.POST.getlist('unit_cost')

            if not supplier_id:
                raise ValueError("Please select a supplier.")

            if payment_method not in [
                'CASH', 'CARD', 'UPI', 'BANK_TRANSFER'
            ]:
                raise ValueError("Select a valid payment method.")

            if not product_ids or not (
                len(product_ids) == len(quantities) == len(unit_costs)
            ):
                raise ValueError("Please add at least one product.")

            if amount_paid < 0:
                raise ValueError("Payment cannot be negative.")

            items = {}

            for product_id, quantity, unit_cost in zip(
                product_ids, quantities, unit_costs
            ):

                if not product_id:
                    raise ValueError(
                        "Please select a product in every row."
                    )

                product_id = int(product_id)
                quantity = int(quantity)
                unit_cost = Decimal(unit_cost)

                if quantity <= 0 or unit_cost <= 0:
                    raise ValueError(
                        "Quantity and unit cost must be greater than zero."
                    )

                if product_id in items:
                    raise ValueError(
                        "Please select each product only once per purchase."
                    )

                items[product_id] = {
                    'quantity': quantity,
                    'unit_cost': unit_cost,
                }

            with transaction.atomic():

                supplier = Suppliers.objects.get(
                    pk=supplier_id
                )

                selected_products = Products.objects.filter(
                    product_id__in=items.keys()
                )

                product_map = {
                    product.product_id: product
                    for product in selected_products
                }

                if len(product_map) != len(items):
                    raise ValueError(
                        "One or more selected products do not exist."
                    )

                total_amount = sum(
                    (
                        item['unit_cost'] * item['quantity']
                        for item in items.values()
                    ),
                    Decimal('0.00')
                )

                if amount_paid > total_amount:
                    raise ValueError(
                        "Payment cannot exceed the purchase total."
                    )

                # Purchased items are received immediately.
                purchase = Purchases.objects.create(
                    supplier=supplier,
                    purchase_date=date.today(),
                    total_amount=total_amount,
                    purchase_status='RECEIVED',
                )

                for product_id, item in items.items():

                    product = product_map[product_id]

                    # Create inventory row if it does not exist.
                    Inventory.objects.get_or_create(
                        product=product,
                        defaults={
                            'quantity_on_hand': 0,
                            'reorder_level': 10,
                        }
                    )

                    # MySQL trigger automatically increases stock.
                    PurchaseItems.objects.create(
                        purchase=purchase,
                        product=product,
                        quantity=item['quantity'],
                        unit_cost=item['unit_cost'],
                        subtotal=(
                            item['unit_cost'] * item['quantity']
                        ),
                    )

                # Record payment only when an amount is paid.
                if amount_paid > 0:
                    Payments.objects.create(
                        purchase=purchase,
                        sale=None,
                        amount=amount_paid,
                        payment_date=date.today(),
                        payment_method=payment_method,
                        payment_status=(
                            'COMPLETED'
                            if amount_paid == total_amount
                            else 'PENDING'
                        ),
                    )

            messages.success(
                request,
                f"Purchase #{purchase.purchase_id} created successfully!"
            )

            return redirect('purchase_list')

        except Suppliers.DoesNotExist:
            messages.error(
                request,
                "Selected supplier was not found."
            )

        except (ValueError, InvalidOperation, TypeError) as error:
            messages.error(request, str(error))

        except IntegrityError:
            messages.error(
                request,
                "Purchase could not be saved. Please check your data."
            )

    return render(request, 'purchase_form.html', {
        'suppliers': suppliers,
        'product_options': product_options,
    })

from decimal import Decimal, InvalidOperation
from datetime import date

from django.shortcuts import render, redirect
from django.contrib import messages
from django.contrib.auth.decorators import login_required
from django.db import transaction, IntegrityError
from django.db.models import Sum

from database.models import (
    Purchases,
    PurchaseItems,
    Payments,
    Suppliers,
    Products,
    Inventory
)


# ==============================
# PURCHASE MANAGEMENT
# ==============================

@login_required
def purchase_list(request):
    purchases = Purchases.objects.select_related(
        'supplier'
    ).all().order_by('-purchase_date')

    total_purchases = Purchases.objects.filter(
        purchase_status='RECEIVED'
    ).aggregate(
        total=Sum('total_amount')
    )['total'] or Decimal('0.00')

    return render(request, 'purchases.html', {
        'purchases': purchases,
        'total_purchases': total_purchases,
    })


@login_required
def create_purchase(request):

    suppliers = Suppliers.objects.all().order_by('supplier_name')

    # Only active products can be purchased.
    products = Products.objects.filter(
        status='active'
    ).order_by('product_name')

    product_options = []

    for product in products:
        inventory = Inventory.objects.filter(
            product_id=product.product_id
        ).first()

        product_options.append({
            'product': product,
            'stock': inventory.quantity_on_hand if inventory else 0,
        })

    if request.method == 'POST':
        try:
            supplier_id = request.POST.get('supplier')
            payment_method = request.POST.get('payment_method')

            amount_paid = Decimal(
                request.POST.get('amount_paid', '0')
            )

            product_ids = request.POST.getlist('product_id')
            quantities = request.POST.getlist('quantity')
            unit_costs = request.POST.getlist('unit_cost')

            if not supplier_id:
                raise ValueError("Please select a supplier.")

            if payment_method not in [
                'CASH', 'CARD', 'UPI', 'BANK_TRANSFER'
            ]:
                raise ValueError("Select a valid payment method.")

            if not product_ids or not (
                len(product_ids) == len(quantities) == len(unit_costs)
            ):
                raise ValueError("Please add at least one product.")

            if amount_paid < 0:
                raise ValueError("Payment cannot be negative.")

            items = {}

            for product_id, quantity, unit_cost in zip(
                product_ids, quantities, unit_costs
            ):

                if not product_id:
                    raise ValueError(
                        "Please select a product in every row."
                    )

                product_id = int(product_id)
                quantity = int(quantity)
                unit_cost = Decimal(unit_cost)

                if quantity <= 0 or unit_cost <= 0:
                    raise ValueError(
                        "Quantity and unit cost must be greater than zero."
                    )

                if product_id in items:
                    raise ValueError(
                        "Please select each product only once per purchase."
                    )

                items[product_id] = {
                    'quantity': quantity,
                    'unit_cost': unit_cost,
                }

            with transaction.atomic():

                supplier = Suppliers.objects.get(
                    pk=supplier_id
                )

                # Validate that every selected product is active.
                selected_products = Products.objects.filter(
                    product_id__in=items.keys(),
                    status='active'
                )

                product_map = {
                    product.product_id: product
                    for product in selected_products
                }

                if len(product_map) != len(items):
                    raise ValueError(
                        "One or more selected products are inactive or do not exist."
                    )

                total_amount = sum(
                    (
                        item['unit_cost'] * item['quantity']
                        for item in items.values()
                    ),
                    Decimal('0.00')
                )

                if amount_paid > total_amount:
                    raise ValueError(
                        "Payment cannot exceed the purchase total."
                    )

                # Create purchase.
                purchase = Purchases.objects.create(
                    supplier=supplier,
                    purchase_date=date.today(),
                    total_amount=total_amount,
                    purchase_status='RECEIVED',
                )

                for product_id, item in items.items():

                    product = product_map[product_id]

                    # Ensure inventory row exists.
                    Inventory.objects.get_or_create(
                        product=product,
                        defaults={
                            'quantity_on_hand': 0,
                            'reorder_level': 10,
                        }
                    )

                    # MySQL trigger automatically increases stock.
                    PurchaseItems.objects.create(
                        purchase=purchase,
                        product=product,
                        quantity=item['quantity'],
                        unit_cost=item['unit_cost'],
                        subtotal=(
                            item['unit_cost'] * item['quantity']
                        ),
                    )

                # Create payment record only when payment is made.
                if amount_paid > 0:
                    Payments.objects.create(
                        purchase=purchase,
                        sale=None,
                        amount=amount_paid,
                        payment_date=date.today(),
                        payment_method=payment_method,
                        payment_status=(
                            'COMPLETED'
                            if amount_paid == total_amount
                            else 'PENDING'
                        ),
                    )

            messages.success(
                request,
                f"Purchase #{purchase.purchase_id} created successfully!"
            )

            return redirect('purchase_list')

        except Suppliers.DoesNotExist:
            messages.error(
                request,
                "Selected supplier was not found."
            )

        except (ValueError, InvalidOperation, TypeError) as error:
            messages.error(request, str(error))

        except IntegrityError:
            messages.error(
                request,
                "Purchase could not be saved. Please check your data."
            )

    return render(request, 'purchase_form.html', {
        'suppliers': suppliers,
        'product_options': product_options,
    })
