from django.shortcuts import render, redirect, get_object_or_404
from django.contrib import messages
from django.contrib.auth import authenticate, login, logout
from django.contrib.auth.decorators import login_required
from django.views.decorators.http import require_POST
from django.contrib.auth.models import User
from .models import Vehiculo, Conductor, Viaje, TipoVehiculo
from django.db.models import Count, Q
from django.contrib.auth.decorators import user_passes_test

def login_view(request):
    error = None
    if request.method == 'POST':
        usuario = request.POST.get('username', '').strip()
        clave = request.POST.get('password', '').strip()
        
        user = authenticate(request, username=usuario, password=clave)
        if user is not None:
            login(request, user)
            return redirect('dashboard')
        else:
            error = 'Usuario o contraseña incorrectos. Intente nuevamente.'
            
    return render(request, 'logistica/login.html', {'error': error})

@user_passes_test(lambda u: u.is_superuser, login_url='login')
def listar_usuarios(request):
    usuarios = User.objects.all().order_by('id')
    return render(request, 'logistica/usuarios_list.html', {'usuarios': usuarios})

@require_POST
def logout_view(request):
    logout(request)
    return redirect('login')

@login_required
def dashboard_view(request):
    total_vehiculos = Vehiculo.objects.count()
    total_conductores = Conductor.objects.count()
    total_viajes = Viaje.objects.count()
    
    context = {
        'total_vehiculos': total_vehiculos,
        'total_conductores': total_conductores,
        'total_viajes': total_viajes,
    }
    return render(request, 'logistica/dashboard.html', context)

# --- CRUD VEHÍCULOS ---
@login_required
def listar_vehiculos(request):
    vehiculos = Vehiculo.objects.all()
    return render(request, 'logistica/vehiculos_list.html', {'vehiculos': vehiculos})

@login_required
def crear_vehiculo(request):
    tipos = TipoVehiculo.objects.all()
    if request.method == 'POST':
        patente = request.POST.get('patente', '').strip()
        marca = request.POST.get('marca', '').strip()
        modelo = request.POST.get('modelo', '').strip()
        anio = request.POST.get('anio', '').strip()
        tipo_id = request.POST.get('tipo_vehiculo', '').strip()
        estado = request.POST.get('estado', 'Operativo').strip()
        
        if not all([patente, marca, modelo, anio, tipo_id]):
            messages.error(request, "Todos los campos obligatorios deben ser completados.")
        else:
            try:
                tipo_obj = get_object_or_404(TipoVehiculo, pk=tipo_id)
                Vehiculo.objects.create(
                    tipo_vehiculo=tipo_obj,
                    patente=patente,
                    marca=marca,
                    modelo=modelo,
                    anio=int(anio),
                    disponible=True,
                    estado=estado
                )
                messages.success(request, f"Vehículo {patente} registrado exitosamente.")
                return redirect('listar_vehiculos')
            except Exception as e:
                messages.error(request, f"Error al registrar vehículo: {e}")
                
    return render(request, 'logistica/vehiculo_form.html', {'tipos': tipos})

@login_required
def editar_vehiculo(request, pk):
    vehiculo = get_object_or_404(Vehiculo, pk=pk)
    tipos = TipoVehiculo.objects.all()
    
    if request.method == 'POST':
        vehiculo.patente = request.POST.get('patente', '').strip()
        vehiculo.marca = request.POST.get('marca', '').strip()
        vehiculo.modelo = request.POST.get('modelo', '').strip()
        vehiculo.anio = int(request.POST.get('anio', 2020))
        tipo_id = request.POST.get('tipo_vehiculo', '')
        vehiculo.tipo_vehiculo = get_object_or_404(TipoVehiculo, pk=tipo_id)
        vehiculo.estado = request.POST.get('estado', '').strip()
        vehiculo.save()
        
        messages.success(request, f"Vehículo {vehiculo.patente} actualizado correctamente.")
        return redirect('listar_vehiculos')
        
    return render(request, 'logistica/vehiculo_form.html', {'vehiculo': vehiculo, 'tipos': tipos})

@login_required
@require_POST
def eliminar_vehiculo(request, pk):
    vehiculo = get_object_or_404(Vehiculo, pk=pk)
    patente = vehiculo.patente
    try:
        vehiculo.delete()
        messages.success(request, f"Vehículo {patente} eliminado correctamente.")
    except Exception:
        messages.error(request, "No se puede eliminar el vehículo porque tiene viajes u operaciones asociadas (Protegido).")
    return redirect('listar_vehiculos')

# --- CRUD CONDUCTORES ---
@login_required
def listar_conductores(request):
    conductores = Conductor.objects.all()
    return render(request, 'logistica/conductores_list.html', {'conductores': conductores})

@login_required
def crear_conductor(request):
    if request.method == 'POST':
        rut = request.POST.get('rut', '').strip()
        nombre = request.POST.get('nombre', '').strip()
        licencia = request.POST.get('licencia', '').strip()
        telefono = request.POST.get('telefono', '').strip()
        activo = request.POST.get('activo') == 'on' 
        
        if not all([rut, nombre, licencia]):
            messages.error(request, "Los campos RUT, Nombre y Licencia son obligatorios.")
        else:
            try:
                Conductor.objects.create(
                    rut=rut,
                    nombre=nombre,
                    licencia=licencia,
                    telefono=telefono,
                    activo=activo
                )
                messages.success(request, f"Conductor {nombre} registrado exitosamente.")
                return redirect('listar_conductores')
            except Exception as e:
                messages.error(request, f"Error al registrar (Revise si el RUT ya existe). Detalles: {e}")
                
    return render(request, 'logistica/conductor_form.html')

@login_required
def editar_conductor(request, pk):
    conductor = get_object_or_404(Conductor, pk=pk)
    
    if request.method == 'POST':
        conductor.rut = request.POST.get('rut', '').strip()
        conductor.nombre = request.POST.get('nombre', '').strip()
        conductor.licencia = request.POST.get('licencia', '').strip()
        conductor.telefono = request.POST.get('telefono', '').strip()
        conductor.activo = request.POST.get('activo') == 'on'
        
        try:
            conductor.save()
            messages.success(request, f"Conductor {conductor.nombre} actualizado correctamente.")
            return redirect('listar_conductores')
        except Exception as e:
            messages.error(request, f"Error al actualizar: {e}")
        
    return render(request, 'logistica/conductor_form.html', {'conductor': conductor})

@login_required
@require_POST
def eliminar_conductor(request, pk):
    conductor = get_object_or_404(Conductor, pk=pk)
    nombre = conductor.nombre
    try:
        conductor.delete()
        messages.success(request, f"Conductor {nombre} eliminado correctamente.")
    except Exception:
        messages.error(request, "No se puede eliminar el conductor porque tiene viajes asociados en el sistema (Protegido).")
    return redirect('listar_conductores')

# --- CRUD VIAJES ---
@login_required
def listar_viajes(request):
    viajes = Viaje.objects.select_related('vehiculo', 'conductor').all().order_by('id')
    return render(request, 'logistica/viajes_list.html', {'viajes': viajes})

@login_required
def crear_viaje(request):
    vehiculos = Vehiculo.objects.filter(disponible=True)
    conductores = Conductor.objects.filter(activo=True)
    
    if request.method == 'POST':
        vehiculo_id = request.POST.get('vehiculo')
        conductor_id = request.POST.get('conductor')
        origen = request.POST.get('origen', '').strip()
        destino = request.POST.get('destino', '').strip()
        observaciones = request.POST.get('observaciones', '').strip()

        if not all([vehiculo_id, conductor_id, origen, destino]):
            messages.error(request, "Origen, destino, vehículo y conductor son obligatorios.")
        else:
            Viaje.objects.create(
                vehiculo_id=vehiculo_id,
                conductor_id=conductor_id,
                origen=origen,
                destino=destino,
                observaciones=observaciones
            )
            messages.success(request, "Viaje programado exitosamente.")
            return redirect('listar_viajes')

    return render(request, 'logistica/viaje_form.html', {'vehiculos': vehiculos, 'conductores': conductores})

@login_required
def editar_viaje(request, pk):
    viaje = get_object_or_404(Viaje, pk=pk)
    vehiculos = Vehiculo.objects.all()
    conductores = Conductor.objects.all()
    estados = Viaje.ESTADOS_VIAJE

    if request.method == 'POST':
        viaje.vehiculo_id = request.POST.get('vehiculo')
        viaje.conductor_id = request.POST.get('conductor')
        viaje.origen = request.POST.get('origen', '').strip()
        viaje.destino = request.POST.get('destino', '').strip()
        viaje.estado = request.POST.get('estado')
        viaje.observaciones = request.POST.get('observaciones', '').strip()
        viaje.save()
        messages.success(request, f"Viaje #{viaje.id} actualizado correctamente.")
        return redirect('listar_viajes')

    return render(request, 'logistica/viaje_form.html', {
        'viaje': viaje, 'vehiculos': vehiculos, 'conductores': conductores, 'estados': estados
    })

@login_required
@require_POST
def eliminar_viaje(request, pk):
    viaje = get_object_or_404(Viaje, pk=pk)
    viaje.delete()
    messages.success(request, "Viaje eliminado del sistema.")
    return redirect('listar_viajes')

# --- MANTENCIÓN DE USUARIOS ---
@login_required
def listar_usuarios(request):
    usuarios = User.objects.all().order_by('id')
    return render(request, 'logistica/usuarios_list.html', {'usuarios': usuarios})

@login_required
def crear_usuario(request):
    if request.method == 'POST':
        username = request.POST.get('username', '').strip()
        nombre = request.POST.get('nombre', '').strip()
        apellidos = request.POST.get('apellidos', '').strip()
        email = request.POST.get('email', '').strip()
        clave = request.POST.get('password', '').strip()
        activo = request.POST.get('activo') == 'on'

        if not all([username, clave]):
            messages.error(request, "El nombre de usuario y la contraseña son obligatorios.")
        elif User.objects.filter(username=username).exists():
            messages.error(request, "El nombre de usuario ya existe. Elija otro.")
        else:
            try:
                User.objects.create_user(
                    username=username,
                    password=clave,
                    first_name=nombre,
                    last_name=apellidos,
                    email=email,
                    is_active=activo
                )
                messages.success(request, f"Usuario {username} creado exitosamente.")
                return redirect('listar_usuarios')
            except Exception as e:
                messages.error(request, f"Error al crear usuario: {e}")

    return render(request, 'logistica/usuario_form.html')

@login_required
def editar_usuario(request, pk):
    usuario = get_object_or_404(User, pk=pk)

    if request.method == 'POST':
        usuario.username = request.POST.get('username', '').strip()
        usuario.first_name = request.POST.get('nombre', '').strip()
        usuario.last_name = request.POST.get('apellidos', '').strip()
        usuario.email = request.POST.get('email', '').strip()
        usuario.is_active = request.POST.get('activo') == 'on'
        
        nueva_clave = request.POST.get('password', '').strip()
        if nueva_clave:
            usuario.set_password(nueva_clave)

        try:
            usuario.save()
            messages.success(request, f"Usuario {usuario.username} actualizado correctamente.")
            return redirect('listar_usuarios')
        except Exception as e:
            messages.error(request, f"Error al actualizar usuario: {e}")

    return render(request, 'logistica/usuario_form.html', {'usuario_obj': usuario})

@login_required
@require_POST
def eliminar_usuario(request, pk):
    usuario = get_object_or_404(User, pk=pk)
    username = usuario.username
    
    if request.user.pk == usuario.pk:
        messages.error(request, "No puedes eliminar tu propia cuenta mientras estás logueado.")
        return redirect('listar_usuarios')
        
    try:
        usuario.delete()
        messages.success(request, f"Usuario {username} eliminado del sistema.")
    except Exception as e:
        messages.error(request, f"Error al eliminar usuario: {e}")
        
    return redirect('listar_usuarios')

# --- REPORTES ---
@login_required
def reportes_view(request):
    total_vehiculos = Vehiculo.objects.count()
    total_conductores = Conductor.objects.count()
    total_viajes = Viaje.objects.count()
    vehiculos_por_tipo = Vehiculo.objects.values('tipo_vehiculo__nombre').annotate(cantidad=Count('id'))
    viajes_por_estado = Viaje.objects.values('estado').annotate(cantidad=Count('id'))
    conductores_activos = Conductor.objects.filter(activo=True).count()
    conductores_inactivos = Conductor.objects.filter(activo=False).count()
    top_conductores = Conductor.objects.annotate(total_viajes=Count('viajes')).order_by('-total_viajes')[:3]
    top_vehiculos = Vehiculo.objects.annotate(total_viajes=Count('viajes')).order_by('-total_viajes')[:3]
    viajes_bodega = Viaje.objects.filter(Q(origen__icontains='Bodega') | Q(destino__icontains='Bodega')).count()
    ultimos_viajes = Viaje.objects.select_related('vehiculo', 'conductor').order_by('-id')[:5]

    context = {
        'total_vehiculos': total_vehiculos,
        'total_conductores': total_conductores,
        'total_viajes': total_viajes,
        'vehiculos_por_tipo': vehiculos_por_tipo,
        'viajes_por_estado': viajes_por_estado,
        'conductores_activos': conductores_activos,
        'conductores_inactivos': conductores_inactivos,
        'top_conductores': top_conductores,
        'top_vehiculos': top_vehiculos,
        'viajes_bodega': viajes_bodega,
        'ultimos_viajes': ultimos_viajes,
    }
    return render(request, 'logistica/reportes.html', context)