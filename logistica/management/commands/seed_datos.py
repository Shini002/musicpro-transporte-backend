import random
from datetime import timedelta
from django.core.management.base import BaseCommand
from django.db import transaction
from django.utils import timezone
from faker import Faker
from logistica.models import TipoVehiculo, Vehiculo, Conductor, Viaje


class Command(BaseCommand):
    help = 'Genera datos masivos de tipos de vehículos, vehículos, conductores y viajes usando Faker'

    def add_arguments(self, parser):
        parser.add_argument(
            '--cantidad',
            type=int,
            default=50,
            help='Número de viajes a generar'
        )
        parser.add_argument(
            '--limpiar',
            action='store_true',
            help='Limpia los registros existentes antes de generar nuevos datos'
        )

    def handle(self, *args, **options):
        cantidad = options['cantidad']
        limpiar = options['limpiar']
        fake = Faker('es_CL')
        Faker.seed(42)

        if limpiar:
            self.stdout.write(self.style.WARNING('Limpiando registros previos de la base de datos...'))
            Viaje.objects.all().delete()
            Vehiculo.objects.all().delete()
            Conductor.objects.all().delete()
            TipoVehiculo.objects.all().delete()

        self.stdout.write(self.style.WARNING(f'Iniciando carga masiva de datos para {cantidad} viajes...'))

        # 1. Asegurar Tipos de Vehículo base
        tipos_nombres = ['Automóvil', 'Camioneta', 'Camión', 'Minibús', 'Furgón']
        tipos_objs = []
        for t_nombre in tipos_nombres:
            obj, _ = TipoVehiculo.objects.get_or_create(
                nombre=t_nombre,
                defaults={'descripcion': f'Vehículo destinado para operaciones de tipo {t_nombre.lower()}'}
            )
            tipos_objs.append(obj)

        # 2. Asegurar Conductores base (al menos 20)
        conductores = list(Conductor.objects.all())
        if len(conductores) < 20:
            nuevos_conductores = []
            for _ in range(20 - len(conductores)):
                nuevos_conductores.append(
                    Conductor(
                        rut=f"{random.randint(10, 25)}.{random.randint(100, 999)}.{random.randint(100, 999)}-{random.choice(['0','1','2','3','4','5','6','7','8','9','K'])}",
                        nombre=fake.name(),
                        licencia=random.choice(['Clase A1', 'Clase A2', 'Clase A4', 'Clase B']),
                        telefono=fake.phone_number(),
                        activo=random.choice([True, True, True, False])
                    )
                )
            Conductor.objects.bulk_create(nuevos_conductores, ignore_conflicts=True)
            conductores = list(Conductor.objects.all())

        # 3. Asegurar Vehículos base (al menos 15)
        vehiculos = list(Vehiculo.objects.all())
        if len(vehiculos) < 15:
            marcas = ['Chevrolet', 'Toyota', 'Mercedes-Benz', 'Hyundai', 'Ford', 'JAC', 'Foton']
            modelos = ['Hilux', 'NPR', 'Transit', 'H1', 'Actros', 'Deliver', 'City']
            nuevos_vehiculos = []
            for _ in range(15 - len(vehiculos)):
                letras = "".join(random.choices("BCDFGHJKLMNPRSTVWXYZ", k=4))
                numeros = random.randint(10, 99)
                nuevos_vehiculos.append(
                    Vehiculo(
                        tipo_vehiculo=random.choice(tipos_objs),
                        patente=f"{letras}-{numeros}",
                        marca=random.choice(marcas),
                        modelo=random.choice(modelos),
                        anio=random.randint(2015, 2026),
                        disponible=random.choice([True, True, False]),
                        estado=random.choice(['Operativo', 'En Mantención', 'Disponible'])
                    )
                )
            Vehiculo.objects.bulk_create(nuevos_vehiculos, ignore_conflicts=True)
            vehiculos = list(Vehiculo.objects.all())

        ids_vehiculos = [v.id for v in vehiculos]
        ids_conductores = [c.id for c in conductores]

        origenes_fake = [f"Bodega Central {fake.city()}" for _ in range(10)]
        destinos_fake = [f"Sucursal {fake.city()} ({fake.street_name()})" for _ in range(30)]
        estados_viaje = ['Programado', 'En curso', 'Finalizado', 'Cancelado']
        observaciones_fake = [fake.sentence(nb_words=6) for _ in range(20)]

        # 4. Inserción de Viajes por lotes
        lote_size = 5000
        insertados = 0

        while insertados < cantidad:
            actual_batch = min(lote_size, cantidad - insertados)
            lote_viajes = []

            for _ in range(actual_batch):
                dias_atras = random.randint(0, 30)
                f_salida = timezone.now() - timedelta(days=dias_atras)
                lote_viajes.append(
                    Viaje(
                        vehiculo_id=random.choice(ids_vehiculos),
                        conductor_id=random.choice(ids_conductores),
                        origen=random.choice(origenes_fake),
                        destino=random.choice(destinos_fake),
                        fecha_salida=f_salida,
                        estado=random.choice(estados_viaje),
                        observaciones=random.choice(observaciones_fake)
                    )
                )

            with transaction.atomic():
                Viaje.objects.bulk_create(lote_viajes, batch_size=5000)

            insertados += actual_batch

        self.stdout.write(
            self.style.SUCCESS(
                f'¡Carga masiva finalizada con éxito! Total en BD -> '
                f'Tipos: {TipoVehiculo.objects.count()} | '
                f'Vehículos: {Vehiculo.objects.count()} | '
                f'Conductores: {Conductor.objects.count()} | '
                f'Viajes: {Viaje.objects.count()}'
            )
        )