
from django.urls import path
from . import views

urlpatterns = [
    path('sales/', views.sales_list, name='sales_list'),
    path('sales/create/', views.create_sale, name='create_sale'),
]
