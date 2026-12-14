from rest_framework import serializers
from django.contrib.auth.models import User
from .models import TipoVehiculo, Vehiculo, Conductor, Viaje


class UserSerializer(serializers.ModelSerializer):
    class Meta:
        model = User
        fields = ['id', 'username', 'first_name', 'last_name', 'email', 'is_superuser']


class TipoVehiculoSerializer(serializers.ModelSerializer):
    class Meta:
        model = TipoVehiculo
        fields = '__all__'


class VehiculoSerializer(serializers.ModelSerializer):
    tipo_vehiculo_nombre = serializers.CharField(source='tipo_vehiculo.nombre', read_only=True)

    class Meta:
        model = Vehiculo
        fields = [
            'id', 'tipo_vehiculo', 'tipo_vehiculo_nombre',
            'patente', 'marca', 'modelo', 'anio', 'disponible', 'estado'
        ]


class ConductorSerializer(serializers.ModelSerializer):
    class Meta:
        model = Conductor
        fields = '__all__'


class ViajeSerializer(serializers.ModelSerializer):
    vehiculo_detalle = serializers.CharField(source='vehiculo.__str__', read_only=True)
    conductor_nombre = serializers.CharField(source='conductor.nombre', read_only=True)

    class Meta:
        model = Viaje
        fields = [
            'id', 'vehiculo', 'vehiculo_detalle', 'conductor', 'conductor_nombre',
            'origen', 'destino', 'fecha_salida', 'fecha_llegada', 'estado', 'observaciones'
        ]