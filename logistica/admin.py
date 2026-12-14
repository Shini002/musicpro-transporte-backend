from django.contrib import admin
from .models import TipoVehiculo, Vehiculo, Conductor, Viaje

admin.site.site_header = "MusicPro Transporte - Administración"
admin.site.site_title = "Portal Admin Transporte"
admin.site.index_title = "Gestión de Flota, Conductores y Viajes"

@admin.register(TipoVehiculo)
class TipoVehiculoAdmin(admin.ModelAdmin):
    list_display = ('id', 'nombre', 'descripcion')
    search_fields = ('nombre',)

@admin.register(Vehiculo)
class VehiculoAdmin(admin.ModelAdmin):
    list_display = ('id', 'patente', 'marca', 'modelo', 'anio', 'tipo_vehiculo', 'disponible', 'estado')
    list_filter = ('disponible', 'estado', 'tipo_vehiculo', 'anio')
    search_fields = ('patente', 'marca', 'modelo')
    list_editable = ('disponible', 'estado')

@admin.register(Conductor)
class ConductorAdmin(admin.ModelAdmin):
    list_display = ('id', 'rut', 'nombre', 'licencia', 'telefono', 'activo')
    list_filter = ('activo', 'licencia')
    search_fields = ('rut', 'nombre', 'telefono')
    list_editable = ('activo',)

@admin.register(Viaje)
class ViajeAdmin(admin.ModelAdmin):
    list_display = ('id', 'vehiculo', 'conductor', 'origen', 'destino', 'fecha_salida', 'estado')
    list_filter = ('estado', 'fecha_salida')
    search_fields = ('origen', 'destino', 'conductor__nombre', 'vehiculo__patente')
    list_editable = ('estado',)