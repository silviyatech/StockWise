
from django.urls import path
from . import views

urlpatterns = [
    path('purchases/', views.purchase_list, name='purchase_list'),
    path('purchases/create/', views.create_purchase, name='create_purchase'),
]
