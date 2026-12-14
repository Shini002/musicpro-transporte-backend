from django.contrib import admin
from django.urls import path, include

urlpatterns = [
    path('admin/', admin.site.urls),
    path('', include('logistica.urls')),
    path('api/', include('logistica.api_urls')),
]