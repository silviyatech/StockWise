
from decimal import Decimal, InvalidOperation
from datetime import date

from django.contrib import messages
from django.contrib.auth.decorators import login_required
from django.db import transaction, IntegrityError
from django.db.models import Sum
from django.shortcuts import render, redirect

from database.models import (
    Sales, SaleItems, Payments, Customers,
    Products, Inventory
)


# ==============================
# SALES MANAGEMENT
# ==============================

@login_required
def sales_list(request):
    sales = Sales.objects.select_related(
        'customer'
    ).all().order_by('-sale_date')

    total_revenue = Sales.objects.filter(
        sale_status='COMPLETED'
    ).aggregate(
        total=Sum('total_amount')
    )['total'] or Decimal('0.00')

    return render(request, 'sales.html', {
        'sales': sales,
        'total_revenue': total_revenue,
    })


@login_required
def create_sale(request):

    # Only active products can be sold.
    customers = Customers.objects.all().order_by('customer_name')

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
            customer_id = request.POST.get('customer')
            payment_method = request.POST.get('payment_method')

            amount_paid = Decimal(
                request.POST.get('amount_paid', '0')
            )

            product_ids = request.POST.getlist('product_id')
            quantities = request.POST.getlist('quantity')

            if not customer_id:
                raise ValueError("Please select a customer.")

            if payment_method not in [
                'CASH', 'CARD', 'UPI', 'BANK_TRANSFER'
            ]:
                raise ValueError(
                    "Please select a valid payment method."
                )

            if not product_ids or len(product_ids) != len(quantities):
                raise ValueError("Please add at least one product.")

            if amount_paid <= 0:
                raise ValueError(
                    "Payment amount must be greater than zero."
                )

            requested = {}

            for product_id, quantity in zip(
                product_ids, quantities
            ):

                if not product_id:
                    raise ValueError(
                        "Please select a product in every row."
                    )

                quantity = int(quantity)

                if quantity <= 0:
                    raise ValueError(
                        "Product quantity must be at least 1."
                    )

                product_id = int(product_id)

                requested[product_id] = (
                    requested.get(product_id, 0) + quantity
                )

            with transaction.atomic():

                customer = Customers.objects.get(
                    pk=customer_id
                )

                # Validate that every selected product is active.
                selected_products = Products.objects.filter(
                    product_id__in=requested.keys(),
                    status='active'
                )

                product_map = {
                    product.product_id: product
                    for product in selected_products
                }

                if len(product_map) != len(requested):
                    raise ValueError(
                        "One or more selected products are inactive "
                        "or do not exist."
                    )

                # Lock inventory rows to prevent simultaneous overselling.
                inventory_rows = (
                    Inventory.objects.select_for_update()
                    .filter(product_id__in=requested.keys())
                    .order_by('product_id')
                )

                inventory_map = {
                    item.product_id: item
                    for item in inventory_rows
                }

                total_amount = Decimal('0.00')

                for product_id, quantity in requested.items():

                    if product_id not in inventory_map:
                        raise ValueError(
                            f"Inventory record missing for "
                            f"{product_map[product_id].product_name}."
                        )

                    inventory = inventory_map[product_id]

                    if quantity > inventory.quantity_on_hand:
                        raise ValueError(
                            f"Insufficient stock for "
                            f"{product_map[product_id].product_name}. "
                            f"Available: {inventory.quantity_on_hand}."
                        )

                    total_amount += (
                        product_map[product_id].selling_price * quantity
                    )

                if amount_paid > total_amount:
                    raise ValueError(
                        "Payment cannot be greater than the sale total."
                    )

                sale_status = (
                    'COMPLETED'
                    if amount_paid == total_amount
                    else 'PENDING'
                )

                sale = Sales.objects.create(
                    customer=customer,
                    sale_date=date.today(),
                    total_amount=total_amount,
                    sale_status=sale_status,
                )

                for product_id, quantity in requested.items():

                    product = product_map[product_id]
                    unit_price = product.selling_price

                    SaleItems.objects.create(
                        sale=sale,
                        product=product,
                        quantity=quantity,
                        unit_price=unit_price,
                        subtotal=unit_price * quantity,
                    )

                    # MySQL trigger automatically deducts inventory.

                Payments.objects.create(
                    purchase=None,
                    sale=sale,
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
                f"Sale #{sale.sale_id} created successfully!"
            )

            return redirect('sales_list')

        except Customers.DoesNotExist:
            messages.error(
                request,
                "Selected customer was not found."
            )

        except (ValueError, InvalidOperation, TypeError) as error:
            messages.error(request, str(error))

        except IntegrityError:
            messages.error(
                request,
                "The sale could not be saved. Please check the data and stock."
            )

    return render(request, 'sale_form.html', {
        'customers': customers,
        'product_options': product_options,
    })
