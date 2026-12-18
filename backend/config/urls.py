
from django.contrib import admin
from django.urls import path, include
from django.contrib.auth import views as auth_views

from reports.views import dashboard
from accounts import views as account_views

urlpatterns = [
    path('admin/', admin.site.urls),

    # Authentication
    path(
        'register/',
        account_views.register,
        name='register'
    ),

    path(
        'login/',
        auth_views.LoginView.as_view(
            template_name='login.html',
            redirect_authenticated_user=False
        ),
        name='login'
    ),

    path(
        'logout/',
        auth_views.LogoutView.as_view(
            next_page='login'
        ),
        name='logout'
    ),

    # Application pages
    path('', dashboard, name='dashboard'),
    path('', include('inventory.urls')),
    path('', include('sales.urls')),
    path('', include('purchases.urls')),
]
