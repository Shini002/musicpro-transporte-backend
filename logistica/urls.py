from django.urls import path
from . import views

urlpatterns = [
    path('', views.login_view, name='login'),
    path('logout/', views.logout_view, name='logout'),
    path('dashboard/', views.dashboard_view, name='dashboard'),
    
    # Rutas de compatibilidad para evitar errores en templates antiguos
    path('registro/', views.login_view, name='registro'),
    path('landing/', views.login_view, name='landing'),
    
    # CRUD de Vehículos 
    path('vehiculos/', views.listar_vehiculos, name='listar_vehiculos'),
    path('vehiculos/crear/', views.crear_vehiculo, name='crear_vehiculo'),
    path('vehiculos/editar/<int:pk>/', views.editar_vehiculo, name='editar_vehiculo'),
    path('vehiculos/eliminar/<int:pk>/', views.eliminar_vehiculo, name='eliminar_vehiculo'),

    # CRUD de Conductores
    path('conductores/', views.listar_conductores, name='listar_conductores'),
    path('conductores/crear/', views.crear_conductor, name='crear_conductor'),
    path('conductores/editar/<int:pk>/', views.editar_conductor, name='editar_conductor'),
    path('conductores/eliminar/<int:pk>/', views.eliminar_conductor, name='eliminar_conductor'),

    # CRUD de Viajes
    path('viajes/', views.listar_viajes, name='listar_viajes'),
    path('viajes/crear/', views.crear_viaje, name='crear_viaje'),
    path('viajes/editar/<int:pk>/', views.editar_viaje, name='editar_viaje'),
    path('viajes/eliminar/<int:pk>/', views.eliminar_viaje, name='eliminar_viaje'),

    # CRUD de Usuarios (Mantención de Sistema Propio)
    path('usuarios/', views.listar_usuarios, name='listar_usuarios'),
    path('usuarios/crear/', views.crear_usuario, name='crear_usuario'),
    path('usuarios/editar/<int:pk>/', views.editar_usuario, name='editar_usuario'),
    path('usuarios/eliminar/<int:pk>/', views.eliminar_usuario, name='eliminar_usuario'),

    # Módulo de Reportes ORM
    path('reportes/', views.reportes_view, name='reportes'),
]