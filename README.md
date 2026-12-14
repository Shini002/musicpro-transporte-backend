# MusicPro Transporte — Backend Django (API REST v0 y v1)

Sistema backend para la gestión de flota, conductores y viajes de **MusicPro Transporte**, desarrollado con **Django**, **Django REST Framework**, **MySQL** y autenticación mediante **JWT (`djangorestframework-simplejwt`)**.

## Requisitos previos

- Python 3.10 o superior
- Servidor MySQL activo (Laragon o XAMPP) y HeidiSQL
- Git

## Instalación y ejecución

1. **Clonar el repositorio e ingresar al proyecto:**
   ```bash
   git clone [https://github.com/TU_USUARIO/musicpro-transporte-backend.git](https://github.com/TU_USUARIO/musicpro-transporte-backend.git)
   cd musicpro-transporte-backend
   ```

2. **Crear y activar el entorno virtual:**
   ```powershell
   python -m venv venv
   .\venv\Scripts\Activate.ps1
   ```

3. **Instalar las dependencias:**
   ```powershell
   pip install -r requirements.txt
   ```

4. **Configurar y cargar la base de datos MySQL:**
   - Revisar en `settings.py` (sección `DATABASES`) el nombre de la base de datos y las credenciales de MySQL.
   - Crear la base de datos en **HeidiSQL** con ese mismo nombre.
   - Cargar los registros iniciales usando **una** de estas dos opciones:
     - **Opción A (desde HeidiSQL):** Abrir `Archivo -> Cargar archivo SQL`, seleccionar el respaldo `.sql` incluido en el repositorio y ejecutar (`F9`).
     - **Opción B (desde Django):** Ejecutar las migraciones y cargar el respaldo JSON:
       ```powershell
       python manage.py migrate
       python manage.py loaddata respaldo_datos.json
       ```

5. **Levantar el servidor de desarrollo:**
   ```powershell
   python manage.py runserver 0.0.0.0:8000
   ```
   El backend quedará disponible en `http://127.0.0.1:8000/`.

## Credenciales de prueba

- **Administrador (`is_staff=True`):** usuario `isidora` / contraseña `1234`
- **Operador (`is_staff=False`):** usuario `operador` / contraseña `1234`

## Endpoints principales

### Autenticación JWT (`/api/v0/auth/`)
- `POST /api/v0/auth/login/` — Obtiene tokens `access` y `refresh`.
- `POST /api/v0/auth/refresh/` — Renueva el token de acceso.
- `GET /api/v0/auth/me/` — Retorna los datos y permisos del usuario autenticado.

### API Interna CRUD (`/api/v0/`)
- `GET, POST /api/v0/vehiculos/` — Listar y registrar vehículos.
- `GET, PUT, PATCH, DELETE /api/v0/vehiculos/<id>/` — Consultar, editar o eliminar un vehículo.
- `GET /api/v0/tipos-vehiculo/` — Listar tipos de vehículo.
- `GET /api/v0/conductores/` — Listar conductores activos.
- `GET, POST /api/v0/viajes/` — Listar y programar viajes.
- `GET, PUT, PATCH, DELETE /api/v0/viajes/<id>/` — Consultar, actualizar o eliminar un viaje.

### API Externa — Rol Proveedor (`/api/v1/`)
- `POST /api/v1/solicitudes-envio/` — Recibe solicitudes de despacho desde Tienda/Sucursal MusicPro.
- `GET /api/v1/envios/<id>/seguimiento/` — Consulta el estado y trazabilidad de un envío.
- `GET /api/v1/tarifas/` — Entrega tarifario estimado en CLP y disponibilidad de flota.

### API Externa — Rol Cliente (`/api/v1/cliente/`)
- `GET /api/v1/cliente/despachos-pendientes/` — Consulta pedidos pendientes de retiro en Tienda MusicPro.
- `POST /api/v1/cliente/confirmaciones-retiro/` — Notifica el retiro del pedido a Tienda MusicPro.
- `POST /api/v1/cliente/confirmaciones-entrega/` — Notifica la entrega final al cliente en Tienda MusicPro.
