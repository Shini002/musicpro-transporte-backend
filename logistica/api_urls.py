from django.urls import path
from rest_framework_simplejwt.views import TokenObtainPairView, TokenRefreshView
from . import api_views

urlpatterns = [
    # --- Autenticación JWT (/api/v0/auth/) ---
    path('v0/auth/login/', TokenObtainPairView.as_view(), name='api_v0_login'),
    path('v0/auth/refresh/', TokenRefreshView.as_view(), name='api_v0_refresh'),
    path('v0/auth/me/', api_views.api_v0_auth_me, name='api_v0_me'),

    # --- API Interna CRUD para React (/api/v0/) ---
    path('v0/vehiculos/', api_views.api_v0_vehiculos, name='api_v0_vehiculos'),
    path('v0/vehiculos/<int:pk>/', api_views.api_v0_vehiculo_detalle, name='api_v0_vehiculo_detalle'),
    path('v0/tipos-vehiculo/', api_views.api_v0_tipos_vehiculo, name='api_v0_tipos_vehiculo'),
    path('v0/conductores/', api_views.api_v0_conductores, name='api_v0_conductores'),
    path('v0/viajes/', api_views.api_v0_viajes, name='api_v0_viajes'),
    path('v0/viajes/<int:pk>/', api_views.api_v0_viaje_detalle, name='api_v0_viaje_detalle'),

    # --- API Externa Rol Proveedor (/api/v1/) -> Consume Sucursal ---
    path('v1/solicitudes-envio/', api_views.api_v1_solicitudes_envio, name='api_v1_solicitudes_envio'),
    path('v1/envios/<int:pk>/seguimiento/', api_views.api_v1_envio_seguimiento, name='api_v1_envio_seguimiento'),
    path('v1/tarifas/', api_views.api_v1_tarifas, name='api_v1_tarifas'),

    # API v1 - Rol Cliente (Consumo de Tienda MusicPro)
    path('v1/cliente/despachos-pendientes/', api_views.cliente_despachos_pendientes, name='api_v1_cliente_despachos'),
    path('v1/cliente/confirmaciones-retiro/', api_views.cliente_confirmar_retiro, name='api_v1_cliente_retiro'),
    path('v1/cliente/confirmaciones-entrega/', api_views.cliente_confirmar_entrega, name='api_v1_cliente_entrega'),
]