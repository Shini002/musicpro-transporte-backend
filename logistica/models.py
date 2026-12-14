from django.db import models
from django.utils import timezone

class TipoVehiculo(models.Model):
    nombre = models.CharField(max_length=80, unique=True, verbose_name="Tipo de Vehículo")
    descripcion = models.TextField(blank=True, null=True, verbose_name="Descripción")

    class Meta:
        verbose_name = "Tipo de Vehículo"
        verbose_name_plural = "Tipos de Vehículos"

    def __str__(self):
        return self.nombre

class Vehiculo(models.Model):
    ESTADOS_VEHICULO = [
        ('Disponible', 'Disponible'),
        ('Operativo', 'Operativo'),
        ('En Mantención', 'En Mantención'),
        ('Fuera de Servicio', 'Fuera de Servicio'),
    ]
    
    tipo_vehiculo = models.ForeignKey(TipoVehiculo, on_delete=models.PROTECT)
    patente = models.CharField(max_length=15, unique=True)
    marca = models.CharField(max_length=80)
    modelo = models.CharField(max_length=80)
    anio = models.IntegerField()
    disponible = models.BooleanField(default=True)
    estado = models.CharField(max_length=25, choices=ESTADOS_VEHICULO, default='Disponible')

    class Meta:
        verbose_name = "Vehículo"
        verbose_name_plural = "Vehículos"

    def __str__(self):
        return f"{self.marca} {self.modelo} ({self.patente})"

class Conductor(models.Model):
    rut = models.CharField(max_length=20, unique=True, verbose_name="RUT Conductor")
    nombre = models.CharField(max_length=150, verbose_name="Nombre Completo")
    licencia = models.CharField(max_length=30, verbose_name="Tipo de Licencia")
    telefono = models.CharField(max_length=30, blank=True, null=True, verbose_name="Teléfono")
    activo = models.BooleanField(default=True, verbose_name="Conductor Activo")

    class Meta:
        verbose_name = "Conductor"
        verbose_name_plural = "Conductores"

    def __str__(self):
        return f"{self.nombre} ({self.rut})"

class Viaje(models.Model):
    ESTADOS_VIAJE = [
        ('Programado', 'Programado'),
        ('En curso', 'En curso'),
        ('Finalizado', 'Finalizado'),
        ('Cancelado', 'Cancelado'),
    ]

    vehiculo = models.ForeignKey(
        Vehiculo,
        on_delete=models.PROTECT,
        related_name="viajes",
        verbose_name="Vehículo Asignado"
    )
    conductor = models.ForeignKey(
        Conductor,
        on_delete=models.PROTECT,
        related_name="viajes",
        verbose_name="Conductor Responsable"
    )
    origen = models.CharField(max_length=150, verbose_name="Origen")
    destino = models.CharField(max_length=150, verbose_name="Destino")
    fecha_salida = models.DateTimeField(default=timezone.now, verbose_name="Fecha de Salida")
    fecha_llegada = models.DateTimeField(blank=True, null=True, verbose_name="Fecha de Llegada")
    estado = models.CharField(max_length=25, choices=ESTADOS_VIAJE, default='Programado', verbose_name="Estado del Viaje")
    observaciones = models.TextField(blank=True, null=True, verbose_name="Observaciones")

    class Meta:
        verbose_name = "Viaje"
        verbose_name_plural = "Viajes"

    def __str__(self):
        return f"Viaje {self.id}: {self.origen} -> {self.destino} ({self.estado})"