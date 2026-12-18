
from django.urls import path
from . import views

urlpatterns = [
    path('products/', views.product_list, name='product_list'),
    path('products/add/', views.add_product, name='add_product'),
    path('products/edit/<int:product_id>/', views.edit_product, name='edit_product'),
    path('products/delete/<int:product_id>/', views.delete_product, name='delete_product'),
    path('inventory/', views.inventory_list, name='inventory_list'),
    path('inventory/update/<int:inventory_id>/', views.update_inventory, name='update_inventory'),
]
