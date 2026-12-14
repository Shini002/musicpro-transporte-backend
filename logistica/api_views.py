import requests
from django.utils import timezone
from django.db.models import ProtectedError
from rest_framework.decorators import api_view, permission_classes
from rest_framework.permissions import IsAuthenticated
from rest_framework.response import Response
from rest_framework import status

from .models import TipoVehiculo, Vehiculo, Conductor, Viaje
from .serializers import (
    UserSerializer,
    TipoVehiculoSerializer,
    VehiculoSerializer,
    ConductorSerializer,
    ViajeSerializer,
)

# ==============================================================================
# CONFIGURACIÓN DE INTEGRACIÓN CON TIENDA / SUCURSAL (ROL CLIENTE)
# ==============================================================================
URL_BASE_TIENDA = "http://192.168.100.101:8000/api/v1"
TIENDA_USER = "transporte_api"
TIENDA_PASS = "Transporte2026!"


def _obtener_headers_tienda():
    """Obtiene un token JWT fresco desde Tienda MusicPro automáticamente."""
    resp_login = requests.post(
        f"{URL_BASE_TIENDA}/auth/login/",
        json={"username": TIENDA_USER, "password": TIENDA_PASS},
        timeout=5,
    )
    resp_login.raise_for_status()
    token = resp_login.json()["access"]
    return {
        "Authorization": f"Bearer {token}",
        "Content-Type": "application/json",
        "Accept": "application/json",
    }

def extraer_json_seguro(respuesta):
    try:
        return respuesta.json()
    except ValueError:
        return {"detalle": respuesta.text}


# ==============================================================================
# SECCIÓN 1: API INTERNA (/api/v0/) — CONSUMIDA POR TU FRONTEND REACT
# ==============================================================================

@api_view(['GET'])
@permission_classes([IsAuthenticated])
def api_v0_auth_me(request):
    """Consulta los datos del usuario autenticado mediante el token JWT."""
    serializer = UserSerializer(request.user)
    return Response(serializer.data, status=status.HTTP_200_OK)


@api_view(['GET', 'POST'])
@permission_classes([IsAuthenticated])
def api_v0_vehiculos(request):
    """GET: Lista todos los vehículos | POST: Registra un nuevo vehículo."""
    if request.method == 'GET':
        vehiculos = Vehiculo.objects.select_related('tipo_vehiculo').all().order_by('-id')
        serializer = VehiculoSerializer(vehiculos, many=True)
        return Response(serializer.data, status=status.HTTP_200_OK)

    elif request.method == 'POST':
        serializer = VehiculoSerializer(data=request.data)
        if serializer.is_valid():
            serializer.save()
            return Response(serializer.data, status=status.HTTP_201_CREATED)
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)


@api_view(['GET', 'PUT', 'PATCH', 'DELETE'])
@permission_classes([IsAuthenticated])
def api_v0_vehiculo_detalle(request, pk):
    """Consulta, actualiza o elimina un vehículo específico por ID."""
    try:
        vehiculo = Vehiculo.objects.get(pk=pk)
    except Vehiculo.DoesNotExist:
        return Response({"error": "Vehículo no encontrado"}, status=status.HTTP_404_NOT_FOUND)

    if request.method == 'GET':
        serializer = VehiculoSerializer(vehiculo)
        return Response(serializer.data, status=status.HTTP_200_OK)

    elif request.method in ['PUT', 'PATCH']:
        parcial = request.method == 'PATCH'
        serializer = VehiculoSerializer(vehiculo, data=request.data, partial=parcial)
        if serializer.is_valid():
            serializer.save()
            return Response(serializer.data, status=status.HTTP_200_OK)
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)

    elif request.method == 'DELETE':
        if not request.user.is_staff:
            return Response(
                {"error": "No tienes permisos de administrador para eliminar vehículos."},
                status=status.HTTP_403_FORBIDDEN,
            )
        try:
            vehiculo.delete()
            return Response(status=status.HTTP_204_NO_CONTENT)
        except ProtectedError:
            return Response(
                {"error": "No se puede eliminar el vehículo porque tiene viajes asociados."},
                status=status.HTTP_400_BAD_REQUEST,
            )

@api_view(['GET'])
@permission_classes([IsAuthenticated])
def api_v0_tipos_vehiculo(request):
    """Lista los tipos de vehículo para los selectores de React."""
    tipos = TipoVehiculo.objects.all()
    serializer = TipoVehiculoSerializer(tipos, many=True)
    return Response(serializer.data, status=status.HTTP_200_OK)


@api_view(['GET'])
@permission_classes([IsAuthenticated])
def api_v0_conductores(request):
    """Lista los conductores activos para los selectores de React."""
    conductores = Conductor.objects.filter(activo=True)
    serializer = ConductorSerializer(conductores, many=True)
    return Response(serializer.data, status=status.HTTP_200_OK)


@api_view(['GET', 'POST'])
@permission_classes([IsAuthenticated])
def api_v0_viajes(request):
    """GET: Lista todos los viajes | POST: Crea un nuevo viaje."""
    if request.method == 'GET':
        viajes = Viaje.objects.select_related('vehiculo', 'conductor').all().order_by('-fecha_salida')
        serializer = ViajeSerializer(viajes, many=True)
        return Response(serializer.data, status=status.HTTP_200_OK)

    elif request.method == 'POST':
        serializer = ViajeSerializer(data=request.data)
        if serializer.is_valid():
            serializer.save()
            return Response(serializer.data, status=status.HTTP_201_CREATED)
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)


@api_view(['GET', 'PUT', 'PATCH', 'DELETE'])
@permission_classes([IsAuthenticated])
def api_v0_viaje_detalle(request, pk):
    """Consulta, actualiza o elimina un viaje específico por ID."""
    try:
        viaje = Viaje.objects.get(pk=pk)
    except Viaje.DoesNotExist:
        return Response({"error": "Viaje no encontrado"}, status=status.HTTP_404_NOT_FOUND)

    if request.method == 'GET':
        serializer = ViajeSerializer(viaje)
        return Response(serializer.data, status=status.HTTP_200_OK)

    elif request.method in ['PUT', 'PATCH']:
        parcial = request.method == 'PATCH'
        serializer = ViajeSerializer(viaje, data=request.data, partial=parcial)
        if serializer.is_valid():
            viaje_actualizado = serializer.save()
            if viaje_actualizado.estado == 'Finalizado' and not viaje_actualizado.fecha_llegada:
                viaje_actualizado.fecha_llegada = timezone.now()
                viaje_actualizado.save()
            return Response(ViajeSerializer(viaje_actualizado).data, status=status.HTTP_200_OK)
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)

    elif request.method == 'DELETE':
        viaje.delete()
        return Response(status=status.HTTP_204_NO_CONTENT)


# ==============================================================================
# SECCIÓN 2: API EXTERNA (/api/v1/) — ROL PROVEEDOR (3 SERVICIOS PUBLICADOS)
# Sucursal consume estos endpoints desde nuestro sistema Transporte
# ==============================================================================

@api_view(['POST'])
@permission_classes([IsAuthenticated])
def api_v1_solicitudes_envio(request):
    """
    Servicio Proveedor 1:
    Recibe una solicitud de envío desde Sucursal y crea un Viaje Programado.
    """
    origen = request.data.get('origen')
    destino = request.data.get('destino')
    observaciones = request.data.get('observaciones', 'Solicitud recibida vía API desde Sucursal')

    if not origen or not destino:
        return Response(
            {"error": "Los campos 'origen' y 'destino' son obligatorios."},
            status=status.HTTP_400_BAD_REQUEST,
        )

    vehiculo = Vehiculo.objects.filter(disponible=True).first()
    conductor = Conductor.objects.filter(activo=True).first()

    if not vehiculo or not conductor:
        return Response(
            {"error": "No hay vehículos disponibles o conductores activos en este momento."},
            status=status.HTTP_400_BAD_REQUEST,
        )

    nuevo_viaje = Viaje.objects.create(
        vehiculo=vehiculo,
        conductor=conductor,
        origen=origen,
        destino=destino,
        estado='Programado',
        observaciones=observaciones,
    )

    return Response(
        {
            "mensaje": "Solicitud de envío registrada correctamente en Transporte",
            "envio_id": nuevo_viaje.id,
            "estado": nuevo_viaje.estado,
            "vehiculo": f"{vehiculo.marca} {vehiculo.modelo} ({vehiculo.patente})",
            "conductor": conductor.nombre,
            "origen": nuevo_viaje.origen,
            "destino": nuevo_viaje.destino,
        },
        status=status.HTTP_201_CREATED,
    )


@api_view(['GET'])
@permission_classes([IsAuthenticated])
def api_v1_envio_seguimiento(request, pk):
    """
    Servicio Proveedor 2:
    Permite a Sucursal consultar el estado y seguimiento de un despacho por ID.
    """
    try:
        viaje = Viaje.objects.select_related('vehiculo', 'conductor').get(pk=pk)
    except Viaje.DoesNotExist:
        return Response({"error": "Envío no encontrado"}, status=status.HTTP_404_NOT_FOUND)

    return Response(
        {
            "envio_id": viaje.id,
            "estado": viaje.estado,
            "origen": viaje.origen,
            "destino": viaje.destino,
            "fecha_salida": viaje.fecha_salida,
            "fecha_llegada": viaje.fecha_llegada,
            "vehiculo_patente": viaje.vehiculo.patente,
            "conductor_nombre": viaje.conductor.nombre,
            "observaciones": viaje.observaciones,
        },
        status=status.HTTP_200_OK,
    )


@api_view(['GET'])
@permission_classes([IsAuthenticated])
def api_v1_tarifas(request):
    """
    Servicio Proveedor 3:
    Entrega las tarifas estimadas según los tipos de vehículos registrados.
    """
    tarifas_base = {
        "Automóvil": 15000,
        "Camioneta": 25000,
        "Furgón": 35000,
        "Minibús": 50000,
        "Camión": 80000,
    }

    tipos = TipoVehiculo.objects.all()
    resultado = []
    for tipo in tipos:
        disponibles = Vehiculo.objects.filter(tipo_vehiculo=tipo, disponible=True).count()
        resultado.append({
            "tipo_vehiculo_id": tipo.id,
            "tipo_vehiculo": tipo.nombre,
            "tarifa_estimada_clp": tarifas_base.get(tipo.nombre, 30000),
            "vehiculos_disponibles": disponibles,
        })

    return Response(
        {
            "proveedor": "MusicPro Transporte",
            "moneda": "CLP",
            "tarifas": resultado,
        },
        status=status.HTTP_200_OK,
    )

# ==============================================================================
# ROL CLIENTE: CONSUMO DE SERVICIOS DE TIENDA MUSICPRO (/api/v1/cliente/...)
# ==============================================================================

@api_view(['GET'])
@permission_classes([IsAuthenticated])
def cliente_despachos_pendientes(request):
    """Consume GET /despachos-pendientes/ en Tienda MusicPro."""
    try:
        headers = _obtener_headers_tienda()
        respuesta = requests.get(
            f"{URL_BASE_TIENDA}/despachos-pendientes/",
            headers=headers,
            timeout=5,
        )
        return Response(respuesta.json(), status=respuesta.status_code)
    except requests.exceptions.RequestException as e:
        return Response(
            {"error": "No se pudo conectar con Tienda MusicPro", "detalle": str(e)},
            status=status.HTTP_503_SERVICE_UNAVAILABLE,
        )


@api_view(['POST'])
@permission_classes([IsAuthenticated])
def cliente_confirmar_retiro(request):
    """Consume POST /confirmaciones-retiro/ en Tienda MusicPro usando datos reales de Transporte."""
    venta_id = request.data.get("venta_id")
    if not venta_id:
        return Response(
            {"error": "El campo 'venta_id' es obligatorio."},
            status=status.HTTP_400_BAD_REQUEST,
        )

    # Toma un vehículo y conductor reales de la base de datos si no vienen en el body
    vehiculo_obj = Vehiculo.objects.filter(disponible=True).first()
    conductor_obj = Conductor.objects.filter(activo=True).first()

    payload = {
        "venta_id": int(venta_id),
        "vehiculo": request.data.get(
            "vehiculo",
            f"{vehiculo_obj.marca} {vehiculo_obj.modelo} ({vehiculo_obj.patente})" if vehiculo_obj else "Furgón Transporte",
        ),
        "conductor": request.data.get(
            "conductor",
            conductor_obj.nombre if conductor_obj else "Conductor Asignado",
        ),
        "codigo_envio": request.data.get("codigo_envio", f"ENV-{venta_id}"),
    }

    try:
        headers = _obtener_headers_tienda()
        respuesta = requests.post(
            f"{URL_BASE_TIENDA}/confirmaciones-retiro/",
            json=payload,
            headers=headers,
            timeout=5,
        )
        return Response(respuesta.json(), status=respuesta.status_code)
    except requests.exceptions.RequestException as e:
        return Response(
            {"error": "No se pudo confirmar el retiro en Tienda MusicPro", "detalle": str(e)},
            status=status.HTTP_503_SERVICE_UNAVAILABLE,
        )


@api_view(['POST'])
@permission_classes([IsAuthenticated])
def cliente_confirmar_entrega(request):
    """Consume POST /confirmaciones-entrega/ en Tienda MusicPro."""
    venta_id = request.data.get("venta_id")
    if not venta_id:
        return Response(
            {"error": "El campo 'venta_id' es obligatorio."},
            status=status.HTTP_400_BAD_REQUEST,
        )

    try:
        headers = _obtener_headers_tienda()
        respuesta = requests.post(
            f"{URL_BASE_TIENDA}/confirmaciones-entrega/",
            json={"venta_id": int(venta_id)},
            headers=headers,
            timeout=5,
        )
        return Response(respuesta.json(), status=respuesta.status_code)
    except requests.exceptions.RequestException as e:
        return Response(
            {"error": "No se pudo confirmar la entrega en Tienda MusicPro", "detalle": str(e)},
            status=status.HTTP_503_SERVICE_UNAVAILABLE,
        )