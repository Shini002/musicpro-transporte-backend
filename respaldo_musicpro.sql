-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versión del servidor:         9.1.0 - MySQL Community Server - GPL
-- SO del servidor:              Win64
-- HeidiSQL Versión:             12.22.0.7382
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Volcando estructura de base de datos para transporte_db
CREATE DATABASE IF NOT EXISTS `transporte_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `transporte_db`;

-- Volcando estructura para tabla transporte_db.auth_group
CREATE TABLE IF NOT EXISTS `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Volcando datos para la tabla transporte_db.auth_group: 0 rows

-- Volcando estructura para tabla transporte_db.auth_group_permissions
CREATE TABLE IF NOT EXISTS `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissions_group_id_b120cbf9` (`group_id`),
  KEY `auth_group_permissions_permission_id_84c5c92e` (`permission_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Volcando datos para la tabla transporte_db.auth_group_permissions: 0 rows

-- Volcando estructura para tabla transporte_db.auth_permission
CREATE TABLE IF NOT EXISTS `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  KEY `auth_permission_content_type_id_2f476e4b` (`content_type_id`)
) ENGINE=MyISAM AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Volcando datos para la tabla transporte_db.auth_permission: 40 rows
INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
	(1, 'Can add log entry', 1, 'add_logentry'),
	(2, 'Can change log entry', 1, 'change_logentry'),
	(3, 'Can delete log entry', 1, 'delete_logentry'),
	(4, 'Can view log entry', 1, 'view_logentry'),
	(5, 'Can add permission', 3, 'add_permission'),
	(6, 'Can change permission', 3, 'change_permission'),
	(7, 'Can delete permission', 3, 'delete_permission'),
	(8, 'Can view permission', 3, 'view_permission'),
	(9, 'Can add group', 2, 'add_group'),
	(10, 'Can change group', 2, 'change_group'),
	(11, 'Can delete group', 2, 'delete_group'),
	(12, 'Can view group', 2, 'view_group'),
	(13, 'Can add user', 4, 'add_user'),
	(14, 'Can change user', 4, 'change_user'),
	(15, 'Can delete user', 4, 'delete_user'),
	(16, 'Can view user', 4, 'view_user'),
	(17, 'Can add content type', 5, 'add_contenttype'),
	(18, 'Can change content type', 5, 'change_contenttype'),
	(19, 'Can delete content type', 5, 'delete_contenttype'),
	(20, 'Can view content type', 5, 'view_contenttype'),
	(21, 'Can add session', 6, 'add_session'),
	(22, 'Can change session', 6, 'change_session'),
	(23, 'Can delete session', 6, 'delete_session'),
	(24, 'Can view session', 6, 'view_session'),
	(25, 'Can add Conductor', 7, 'add_conductor'),
	(26, 'Can change Conductor', 7, 'change_conductor'),
	(27, 'Can delete Conductor', 7, 'delete_conductor'),
	(28, 'Can view Conductor', 7, 'view_conductor'),
	(29, 'Can add Tipo de Vehículo', 8, 'add_tipovehiculo'),
	(30, 'Can change Tipo de Vehículo', 8, 'change_tipovehiculo'),
	(31, 'Can delete Tipo de Vehículo', 8, 'delete_tipovehiculo'),
	(32, 'Can view Tipo de Vehículo', 8, 'view_tipovehiculo'),
	(33, 'Can add Vehículo', 9, 'add_vehiculo'),
	(34, 'Can change Vehículo', 9, 'change_vehiculo'),
	(35, 'Can delete Vehículo', 9, 'delete_vehiculo'),
	(36, 'Can view Vehículo', 9, 'view_vehiculo'),
	(37, 'Can add Viaje', 10, 'add_viaje'),
	(38, 'Can change Viaje', 10, 'change_viaje'),
	(39, 'Can delete Viaje', 10, 'delete_viaje'),
	(40, 'Can view Viaje', 10, 'view_viaje');

-- Volcando estructura para tabla transporte_db.auth_user
CREATE TABLE IF NOT EXISTS `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Volcando datos para la tabla transporte_db.auth_user: 1 rows
INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
	(1, 'pbkdf2_sha256$1500000$mL3BcMLVGiZkelwHetGxvC$Qg8AY02zT3WdL/wtO4EF4wkkPYyiBO4qPD7CAmyN4Bg=', '2026-12-13 20:40:23.550485', 1, 'isidora', 'Isidora', 'Olguin', 'isidora.olguin@inacapmail.cl', 1, 1, '2026-11-08 01:42:36.289360'),
	(2, 'pbkdf2_sha256$1500000$Jnr8MBRwvGYIOEmS8fOjks$6B+PlJWGuIE7xZtz1Np1VrrGCS5CJAIzfoKFYdt72+A=', NULL, 0, 'operador', '', '', '', 0, 1, '2026-12-14 03:10:29.003470');

-- Volcando estructura para tabla transporte_db.auth_user_groups
CREATE TABLE IF NOT EXISTS `auth_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_user_id_6a12ed8b` (`user_id`),
  KEY `auth_user_groups_group_id_97559544` (`group_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Volcando datos para la tabla transporte_db.auth_user_groups: 0 rows

-- Volcando estructura para tabla transporte_db.auth_user_user_permissions
CREATE TABLE IF NOT EXISTS `auth_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permissions_user_id_a95ead1b` (`user_id`),
  KEY `auth_user_user_permissions_permission_id_1fbb5f2c` (`permission_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Volcando datos para la tabla transporte_db.auth_user_user_permissions: 0 rows

-- Volcando estructura para tabla transporte_db.django_admin_log
CREATE TABLE IF NOT EXISTS `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6` (`user_id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Volcando datos para la tabla transporte_db.django_admin_log: 0 rows

-- Volcando estructura para tabla transporte_db.django_content_type
CREATE TABLE IF NOT EXISTS `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Volcando datos para la tabla transporte_db.django_content_type: 10 rows
INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
	(1, 'admin', 'logentry'),
	(2, 'auth', 'group'),
	(3, 'auth', 'permission'),
	(4, 'auth', 'user'),
	(5, 'contenttypes', 'contenttype'),
	(6, 'sessions', 'session'),
	(7, 'logistica', 'conductor'),
	(8, 'logistica', 'tipovehiculo'),
	(9, 'logistica', 'vehiculo'),
	(10, 'logistica', 'viaje');

-- Volcando estructura para tabla transporte_db.django_migrations
CREATE TABLE IF NOT EXISTS `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Volcando datos para la tabla transporte_db.django_migrations: 22 rows
INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
	(1, 'contenttypes', '0001_initial', '2026-11-08 00:31:00.567528'),
	(2, 'auth', '0001_initial', '2026-11-08 00:31:00.765446'),
	(3, 'admin', '0001_initial', '2026-11-08 00:31:00.832783'),
	(4, 'admin', '0002_logentry_remove_auto_add', '2026-11-08 00:31:00.835493'),
	(5, 'admin', '0003_logentry_add_action_flag_choices', '2026-11-08 00:31:00.838175'),
	(6, 'contenttypes', '0002_remove_content_type_name', '2026-11-08 00:31:00.864485'),
	(7, 'auth', '0002_alter_permission_name_max_length', '2026-11-08 00:31:00.877709'),
	(8, 'auth', '0003_alter_user_email_max_length', '2026-11-08 00:31:00.893943'),
	(9, 'auth', '0004_alter_user_username_opts', '2026-11-08 00:31:00.896684'),
	(10, 'auth', '0005_alter_user_last_login_null', '2026-11-08 00:31:00.909661'),
	(11, 'auth', '0006_require_contenttypes_0002', '2026-11-08 00:31:00.910084'),
	(12, 'auth', '0007_alter_validators_add_error_messages', '2026-11-08 00:31:00.912979'),
	(13, 'auth', '0008_alter_user_username_max_length', '2026-11-08 00:31:00.926901'),
	(14, 'auth', '0009_alter_user_last_name_max_length', '2026-11-08 00:31:00.940620'),
	(15, 'auth', '0010_alter_group_name_max_length', '2026-11-08 00:31:00.955304'),
	(16, 'auth', '0011_update_proxy_permissions', '2026-11-08 00:31:00.958584'),
	(17, 'auth', '0012_alter_user_first_name_max_length', '2026-11-08 00:31:00.971213'),
	(18, 'logistica', '0001_initial', '2026-11-08 00:31:01.045815'),
	(19, 'logistica', '0002_conductor_telefono_despacho_fecha_creacion_and_more', '2026-11-08 00:31:01.096053'),
	(20, 'logistica', '0003_tipovehiculo_remove_itemcarga_despacho_and_more', '2026-11-08 00:31:01.281118'),
	(21, 'sessions', '0001_initial', '2026-11-08 00:31:01.294288'),
	(22, 'logistica', '0004_alter_vehiculo_anio_alter_vehiculo_disponible_and_more', '2026-11-08 23:17:44.620704');

-- Volcando estructura para tabla transporte_db.django_session
CREATE TABLE IF NOT EXISTS `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Volcando datos para la tabla transporte_db.django_session: 1 rows
INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
	('9m9hz0il54h4phor2rs45nmzdti1yqbz', '.eJxVjEEOwiAQRe_C2hCGtsi4dN8zkBkGpGpoUtqV8e7apAvd_vfef6lA21rC1tISJlEXBer0uzHFR6o7kDvV26zjXNdlYr0r-qBNj7Ok5_Vw_w4KtfKtvfMIAhgd9BZJLHBmBHYotue-s-SyT5A95sFgFw2eeeiMeMPoyBr1_gDJYTcc:1xQCAe:I71bflZWj8dZOGI27MmXa6fRhMhhF-fPjvg3JwuznUY', '2026-11-22 23:19:32.476248'),
	('fx5yhst0va01n5henrrfm7o2evjx1q8c', '.eJxVjEEOwiAQRe_C2hCGtsi4dN8zkBkGpGpoUtqV8e7apAvd_vfef6lA21rC1tISJlEXBer0uzHFR6o7kDvV26zjXNdlYr0r-qBNj7Ok5_Vw_w4KtfKtvfMIAhgd9BZJLHBmBHYotue-s-SyT5A95sFgFw2eeeiMeMPoyBr1_gDJYTcc:1xcpy9:6bkJCmBJP8JKX5Dc7asluvaUG-JCv1eKTgDEGQHeo2g', '2026-12-27 20:14:53.112467');

-- Volcando estructura para tabla transporte_db.logistica_conductor
CREATE TABLE IF NOT EXISTS `logistica_conductor` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(150) NOT NULL,
  `activo` tinyint(1) NOT NULL,
  `telefono` varchar(30) DEFAULT NULL,
  `licencia` varchar(30) NOT NULL,
  `rut` varchar(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `rut` (`rut`)
) ENGINE=MyISAM AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Volcando datos para la tabla transporte_db.logistica_conductor: 20 rows
INSERT INTO `logistica_conductor` (`id`, `nombre`, `activo`, `telefono`, `licencia`, `rut`) VALUES
	(1, 'Margarita Daniela Mansilla Concha', 0, '+56 9 3496 0013', 'Clase B', '11.970.944-6'),
	(2, 'Javiera Magdalena Navarrete Espinoza', 1, '+56 9 6402 6542', 'Clase A4', '10.861.870-1'),
	(3, 'María Patricia Bastías Cerda', 1, '+56 2 2578 1618', 'Clase A1', '11.500.267-8'),
	(4, 'Nadia Acuña Retamal', 1, '+56 2 2534 1316', 'Clase A4', '25.987.551-2'),
	(5, 'Carlos Figueroa', 1, '+56 800 319 283', 'Clase B', '16.908.663-3'),
	(6, 'Dagoberto Alonso Espinoza García', 1, '+56 2 2430 5641', 'Clase A1', '13.733.704-1'),
	(7, 'Yolanda Castillo Vidal', 1, '+56 800 924 238', 'Clase B', '25.370.741-0'),
	(8, 'Guido Ortiz Espinoza', 1, '+56 2 3387 1012', 'Clase A2', '13.777.124-7'),
	(9, 'María Teresa Corvalán Carvajal', 1, '+56 9 2718 4514', 'Clase A2', '24.136.483-1'),
	(10, 'Alex Enrique Ormeño Vallejos', 1, '+56 9 3348 9325', 'Clase A2', '15.248.112-2'),
	(11, 'Luz González García', 1, '+56 2 2215 4303', 'Clase A1', '13.195.612-4'),
	(12, 'Juan Arturo Gaete Silva', 1, '+56 65 342 4896', 'Clase A2', '24.698.533-1'),
	(13, 'Raquel Villegas Ortiz', 1, '+56 800 478 713', 'Clase B', '22.594.314-4'),
	(14, 'David Cristóbal González Neira', 0, '+56 2 2431 0518', 'Clase A4', '21.156.556-7'),
	(15, 'Martín Alexis Cordero Venegas', 0, '+56 2 3676 3116', 'Clase A4', '25.333.881-K'),
	(16, 'Antonio Fabián Solar Soto', 0, '+56 44 395 1333', 'Clase A2', '15.699.497-3'),
	(17, 'Pedro Víctor Aros Parra', 1, '+56 9 3708 0132', 'Clase A4', '21.402.900-K'),
	(18, 'Gloria María Vera Retamales', 0, '+56 61 244 6872', 'Clase A1', '21.162.454-6'),
	(19, 'Raúl Sanhueza', 1, '+56 800 900 978', 'Clase A2', '24.152.440-9'),
	(20, 'Juan Flores', 1, '+56 9 3136 1939', 'Clase B', '15.481.866-9');

-- Volcando estructura para tabla transporte_db.logistica_tipovehiculo
CREATE TABLE IF NOT EXISTS `logistica_tipovehiculo` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) NOT NULL,
  `descripcion` longtext,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nombre` (`nombre`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Volcando datos para la tabla transporte_db.logistica_tipovehiculo: 5 rows
INSERT INTO `logistica_tipovehiculo` (`id`, `nombre`, `descripcion`) VALUES
	(1, 'Automóvil', 'Vehículo destinado para operaciones de tipo automóvil'),
	(2, 'Camioneta', 'Vehículo destinado para operaciones de tipo camioneta'),
	(3, 'Camión', 'Vehículo destinado para operaciones de tipo camión'),
	(4, 'Minibús', 'Vehículo destinado para operaciones de tipo minibús'),
	(5, 'Furgón', 'Vehículo destinado para operaciones de tipo furgón');

-- Volcando estructura para tabla transporte_db.logistica_vehiculo
CREATE TABLE IF NOT EXISTS `logistica_vehiculo` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `patente` varchar(15) NOT NULL,
  `marca` varchar(80) NOT NULL,
  `modelo` varchar(80) NOT NULL,
  `anio` int NOT NULL,
  `disponible` tinyint(1) NOT NULL,
  `estado` varchar(25) NOT NULL,
  `tipo_vehiculo_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `patente` (`patente`),
  KEY `logistica_vehiculo_tipo_vehiculo_id_2decd0cb` (`tipo_vehiculo_id`)
) ENGINE=MyISAM AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Volcando datos para la tabla transporte_db.logistica_vehiculo: 15 rows
INSERT INTO `logistica_vehiculo` (`id`, `patente`, `marca`, `modelo`, `anio`, `disponible`, `estado`, `tipo_vehiculo_id`) VALUES
	(1, 'XDKB-40', 'Toyota', 'NPR', 2019, 1, 'En Mantención', 4),
	(2, 'GXLJ-17', 'Toyota', 'Actros', 2025, 0, 'En Mantención', 4),
	(3, 'LKKN-30', 'Foton', 'NPR', 2015, 0, 'Operativo', 3),
	(4, 'VLTD-82', 'Hyundai', 'Hilux', 2025, 1, 'En Mantención', 5),
	(5, 'PFSM-91', 'Hyundai', 'H1', 2023, 0, 'En Mantención', 1),
	(6, 'JJTP-72', 'Mercedes-Benz', 'Deliver', 2017, 1, 'Operativo', 3),
	(7, 'ZWMX-42', 'Mercedes-Benz', 'Deliver', 2020, 1, 'Operativo', 3),
	(8, 'NTYV-34', 'Hyundai', 'H1', 2016, 1, 'Operativo', 4),
	(9, 'VGXP-40', 'Hyundai', 'NPR', 2020, 0, 'Operativo', 5),
	(10, 'DHGF-51', 'Hyundai', 'Actros', 2019, 0, 'Operativo', 1),
	(11, 'VZTM-40', 'Foton', 'Hilux', 2025, 1, 'Disponible', 4),
	(12, 'TZVL-29', 'JAC', 'H1', 2024, 1, 'En Mantención', 5),
	(13, 'NMBZ-29', 'Toyota', 'NPR', 2020, 1, 'Operativo', 4),
	(14, 'GSMJ-70', 'Mercedes-Benz', 'Hilux', 2025, 0, 'Disponible', 4),
	(15, 'CSJB-38', 'JAC', 'H1', 2015, 0, 'En Mantención', 1);

-- Volcando estructura para tabla transporte_db.logistica_viaje
CREATE TABLE IF NOT EXISTS `logistica_viaje` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `origen` varchar(150) NOT NULL,
  `destino` varchar(150) NOT NULL,
  `fecha_salida` datetime(6) NOT NULL,
  `fecha_llegada` datetime(6) DEFAULT NULL,
  `estado` varchar(25) NOT NULL,
  `observaciones` longtext,
  `conductor_id` bigint NOT NULL,
  `vehiculo_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `logistica_viaje_conductor_id_39e04277` (`conductor_id`),
  KEY `logistica_viaje_vehiculo_id_d132e55a` (`vehiculo_id`)
) ENGINE=MyISAM AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- Volcando datos para la tabla transporte_db.logistica_viaje: 100 rows
INSERT INTO `logistica_viaje` (`id`, `origen`, `destino`, `fecha_salida`, `fecha_llegada`, `estado`, `observaciones`, `conductor_id`, `vehiculo_id`) VALUES
	(1, 'Bodega Central Paredones', 'Sucursal Pelluhue (Calle Pedro Aguirre Cerda)', '2026-10-27 00:46:53.373274', NULL, 'Finalizado', 'Fugit ab explicabo quidem sequi veritatis in.', 12, 4),
	(2, 'Bodega Central Pudahuel', 'Sucursal Yerbas Buenas (Sofía Jara)', '2026-10-09 00:46:53.373318', NULL, 'Cancelado', 'Dolor rem possimus iure nam totam.', 2, 15),
	(3, 'Bodega Central Porvenir', 'Sucursal Calera de Tango (José Rosales)', '2026-10-18 00:46:53.373329', NULL, 'Finalizado', 'Ipsa quas et non maiores harum nemo ducimus.', 18, 3),
	(4, 'Bodega Central Monte Patria', 'Sucursal Alto del Carmen (Avenida Francisco Bilbao)', '2026-10-17 00:46:53.373336', NULL, 'Finalizado', 'In velit perspiciatis temporibus nulla.', 5, 11),
	(5, 'Bodega Central San Juan de la Costa', 'Sucursal San Esteban (Psje. Caupolicán)', '2026-11-08 00:46:53.373344', NULL, 'Programado', 'Doloribus omnis ab quibusdam quo autem.', 13, 2),
	(6, 'Bodega Central Pudahuel', 'Sucursal Limache (Los Alerces)', '2026-10-16 00:46:53.373351', NULL, 'Programado', 'Fugit ab explicabo quidem sequi veritatis in.', 8, 4),
	(7, 'Bodega Central Monte Patria', 'Sucursal Puente Alto (Calle Los Lirios)', '2026-10-28 00:46:53.373358', NULL, 'En curso', 'A unde modi quaerat quia perferendis.', 2, 5),
	(8, 'Bodega Central Porvenir', 'Sucursal Curarrehue (Avenida Matías Cortés)', '2026-10-18 00:46:53.373367', NULL, 'En curso', 'Possimus provident aperiam illum molestiae impedit.', 17, 3),
	(9, 'Bodega Central San Juan de la Costa', 'Sucursal Portezuelo (Ximena Garrido)', '2026-10-11 00:46:53.373374', NULL, 'Cancelado', 'Fugit ab explicabo quidem sequi veritatis in.', 7, 15),
	(10, 'Bodega Central Monte Patria', 'Sucursal Paillaco (Calle Zunilda Vergara)', '2026-10-31 00:46:53.373380', NULL, 'Cancelado', 'Omnis iure ipsam distinctio labore temporibus recusandae cumque.', 1, 6),
	(11, 'Bodega Central Monte Patria', 'Sucursal Vichuquén (Avda. Luis Segovia)', '2026-10-16 00:46:53.373387', NULL, 'Cancelado', 'Quisquam maxime occaecati earum aspernatur.', 18, 6),
	(12, 'Bodega Central San Juan de la Costa', 'Sucursal Cauquenes (Manuel Rodríguez)', '2026-10-15 00:46:53.373393', NULL, 'Cancelado', 'A unde modi quaerat quia perferendis.', 10, 15),
	(13, 'Bodega Central Curanilahue', 'Sucursal Pelluhue (Calle Pedro Aguirre Cerda)', '2026-10-27 00:46:53.373400', NULL, 'En curso', 'Ipsa quas et non maiores harum nemo ducimus.', 14, 15),
	(14, 'Bodega Central El Bosque', 'Sucursal Constitución (Calle Catalina Carrasco)', '2026-11-05 00:46:53.373407', NULL, 'Finalizado', 'Eligendi optio nulla at.', 8, 10),
	(15, 'Bodega Central Saavedra', 'Sucursal Caldera (Calle Las Mosquetas)', '2026-11-04 00:46:53.373413', NULL, 'Programado', 'Dolor rem possimus iure nam totam.', 11, 14),
	(16, 'Bodega Central Monte Patria', 'Sucursal Curarrehue (Avenida Matías Cortés)', '2026-10-22 00:46:53.373419', NULL, 'Programado', 'Quisquam maxime occaecati earum aspernatur.', 6, 11),
	(17, 'Bodega Central Monte Patria', 'Sucursal Curarrehue (Avenida Matías Cortés)', '2026-10-31 00:46:53.373425', NULL, 'Finalizado', 'Quisquam maxime occaecati earum aspernatur.', 9, 15),
	(18, 'Bodega Central Saavedra', 'Sucursal Portezuelo (Ximena Garrido)', '2026-11-01 00:46:53.373432', NULL, 'Programado', 'Itaque reiciendis pariatur voluptates.', 15, 12),
	(19, 'Bodega Central Romeral', 'Sucursal Portezuelo (Ximena Garrido)', '2026-11-08 00:46:53.373438', NULL, 'Cancelado', 'Dolor rem possimus iure nam totam.', 15, 9),
	(20, 'Bodega Central El Bosque', 'Sucursal El Monte (Manuel Rodríguez)', '2026-10-29 00:46:53.373444', NULL, 'Finalizado', 'Rerum harum quo veniam accusantium.', 1, 13),
	(21, 'Bodega Central Romeral', 'Sucursal Cauquenes (Manuel Rodríguez)', '2026-11-02 00:46:53.373450', NULL, 'Programado', 'Quisquam maxime occaecati earum aspernatur.', 13, 1),
	(22, 'Bodega Central Monte Patria', 'Sucursal Camarones (Lautaro)', '2026-10-10 00:46:53.373457', NULL, 'Finalizado', 'A unde modi quaerat quia perferendis.', 20, 11),
	(23, 'Bodega Central Monte Patria', 'Sucursal San Esteban (Psje. Caupolicán)', '2026-10-13 00:46:53.373463', NULL, 'Programado', 'Rerum harum quo veniam accusantium.', 1, 5),
	(24, 'Bodega Central Monte Patria', 'Sucursal Puente Alto (Calle Los Lirios)', '2026-10-11 00:46:53.373469', NULL, 'En curso', 'In velit perspiciatis temporibus nulla.', 18, 5),
	(25, 'Bodega Central Paredones', 'Sucursal Illapel (Calle Los Girasoles)', '2026-10-22 00:46:53.373476', NULL, 'Cancelado', 'Magni pariatur eveniet possimus mollitia.', 18, 4),
	(26, 'Bodega Central El Bosque', 'Sucursal Illapel (Calle Los Girasoles)', '2026-10-14 00:46:53.373482', NULL, 'Programado', 'Quia labore ea doloribus.', 15, 3),
	(27, 'Bodega Central Paredones', 'Sucursal Malloa (Alonso de Ribera)', '2026-10-14 00:46:53.373488', NULL, 'En curso', 'Quisquam maxime occaecati earum aspernatur.', 20, 6),
	(28, 'Bodega Central Porvenir', 'Sucursal San Esteban (Psje. Caupolicán)', '2026-10-17 00:46:53.373495', NULL, 'En curso', 'Magni pariatur eveniet possimus mollitia.', 6, 11),
	(29, 'Bodega Central Monte Patria', 'Sucursal Paillaco (Calle Zunilda Vergara)', '2026-10-29 00:46:53.373501', NULL, 'Finalizado', 'Et quidem ipsam repellendus tempora incidunt tenetur ipsum.', 2, 12),
	(30, 'Bodega Central Melipilla', 'Sucursal Constitución (Calle Catalina Carrasco)', '2026-10-25 00:46:53.373507', NULL, 'En curso', 'Quisquam maxime occaecati earum aspernatur.', 9, 3),
	(31, 'Bodega Central Monte Patria', 'Sucursal Romeral (Calle Artemio Muñoz)', '2026-10-19 00:46:53.373513', NULL, 'Finalizado', 'In velit perspiciatis temporibus nulla.', 15, 14),
	(32, 'Bodega Central Romeral', 'Sucursal Lonquimay (Ramón Arias)', '2026-11-08 00:46:53.373520', NULL, 'En curso', 'Eligendi optio nulla at.', 2, 9),
	(33, 'Bodega Central Curanilahue', 'Sucursal San Esteban (Psje. Caupolicán)', '2026-10-19 00:46:53.373526', NULL, 'Finalizado', 'Fugit ab explicabo quidem sequi veritatis in.', 20, 2),
	(34, 'Bodega Central Curanilahue', 'Sucursal Santa Juana (Pasaje Camilo Henríquez)', '2026-10-28 00:46:53.373533', NULL, 'Cancelado', 'Ipsa quas et non maiores harum nemo ducimus.', 9, 7),
	(35, 'Bodega Central El Bosque', 'Sucursal Alto del Carmen (Avenida Francisco Bilbao)', '2026-11-06 00:46:53.373539', NULL, 'En curso', 'Inventore veniam ullam numquam optio commodi.', 1, 4),
	(36, 'Bodega Central Curanilahue', 'Sucursal Yerbas Buenas (Sofía Jara)', '2026-11-04 00:46:53.373545', NULL, 'Programado', 'Perferendis dolore dicta ad doloribus.', 20, 6),
	(37, 'Bodega Central Pudahuel', 'Sucursal Curarrehue (Avenida Matías Cortés)', '2026-10-19 00:46:53.373551', NULL, 'En curso', 'Et quidem ipsam repellendus tempora incidunt tenetur ipsum.', 8, 1),
	(38, 'Bodega Central Saavedra', 'Sucursal Puente Alto (Calle Los Lirios)', '2026-11-06 00:46:53.373557', NULL, 'En curso', 'Quisquam maxime occaecati earum aspernatur.', 6, 9),
	(39, 'Bodega Central El Bosque', 'Sucursal Constitución (Calle Catalina Carrasco)', '2026-10-15 00:46:53.373563', NULL, 'En curso', 'Possimus provident aperiam illum molestiae impedit.', 5, 6),
	(40, 'Bodega Central Saavedra', 'Sucursal Vichuquén (Avda. Luis Segovia)', '2026-10-19 00:46:53.373569', NULL, 'Finalizado', 'Eligendi optio nulla at.', 7, 13),
	(41, 'Bodega Central Curanilahue', 'Sucursal Cabildo (Avda. Caupolicán)', '2026-10-13 00:46:53.373576', NULL, 'Cancelado', 'Inventore veniam ullam numquam optio commodi.', 13, 9),
	(42, 'Bodega Central Paredones', 'Sucursal Cabildo (Avda. Caupolicán)', '2026-10-29 00:46:53.373582', NULL, 'Programado', 'Rerum harum quo veniam accusantium.', 18, 7),
	(43, 'Bodega Central Pudahuel', 'Sucursal Curarrehue (Avenida Matías Cortés)', '2026-10-25 00:46:53.373588', NULL, 'Programado', 'Doloremque excepturi tempora aspernatur corrupti.', 7, 10),
	(44, 'Bodega Central Pudahuel', 'Sucursal Santa Juana (Pasaje Camilo Henríquez)', '2026-10-25 00:46:53.373594', NULL, 'Finalizado', 'Eligendi optio nulla at.', 4, 8),
	(45, 'Bodega Central Paredones', 'Sucursal Pelluhue (Calle Pedro Aguirre Cerda)', '2026-10-25 00:46:53.373601', NULL, 'En curso', 'Fugit ab explicabo quidem sequi veritatis in.', 11, 6),
	(46, 'Bodega Central San Juan de la Costa', 'Sucursal Negrete (Salvador Allende Gossens)', '2026-10-25 00:46:53.373607', NULL, 'Programado', 'Doloribus omnis ab quibusdam quo autem.', 18, 6),
	(47, 'Bodega Central El Bosque', 'Sucursal Puente Alto (Calle Los Lirios)', '2026-10-09 00:46:53.373613', NULL, 'En curso', 'Doloremque excepturi tempora aspernatur corrupti.', 13, 3),
	(48, 'Bodega Central El Bosque', 'Sucursal Romeral (Calle Artemio Muñoz)', '2026-10-15 00:46:53.373619', NULL, 'Finalizado', 'Quia labore ea doloribus.', 12, 10),
	(49, 'Bodega Central El Bosque', 'Sucursal Pelluhue (Calle Pedro Aguirre Cerda)', '2026-11-01 00:46:53.373625', NULL, 'Cancelado', 'Omnis iure ipsam distinctio labore temporibus recusandae cumque.', 12, 9),
	(50, 'Bodega Central Melipilla', 'Sucursal Galvarino (Benjamín Muñoz)', '2026-11-02 00:46:53.373631', NULL, 'Programado', 'A unde modi quaerat quia perferendis.', 2, 13),
	(51, 'Bodega Central Monte Patria', 'Sucursal Camarones (Lautaro)', '2026-10-22 00:46:53.373637', NULL, 'Finalizado', 'Doloremque excepturi tempora aspernatur corrupti.', 17, 10),
	(52, 'Bodega Central Melipilla', 'Sucursal Pudahuel (Pasaje Víctor Martínez)', '2026-10-24 00:46:53.373643', NULL, 'Programado', 'Omnis iure ipsam distinctio labore temporibus recusandae cumque.', 12, 9),
	(53, 'Bodega Central Romeral', 'Sucursal Cauquenes (Manuel Rodríguez)', '2026-11-01 00:46:53.373648', NULL, 'Programado', 'Perferendis dolore dicta ad doloribus.', 10, 13),
	(54, 'Bodega Central Porvenir', 'Sucursal Alto del Carmen (Avenida Francisco Bilbao)', '2026-11-05 00:46:53.373655', NULL, 'En curso', 'Ipsa quas et non maiores harum nemo ducimus.', 5, 7),
	(55, 'Bodega Central Pudahuel', 'Sucursal Santa Juana (Pasaje Camilo Henríquez)', '2026-10-21 00:46:53.373661', NULL, 'Finalizado', 'Nostrum quisquam iste suscipit nemo quaerat fugit.', 18, 7),
	(56, 'Bodega Central Saavedra', 'Sucursal San Esteban (Psje. Caupolicán)', '2026-11-02 00:46:53.373667', NULL, 'En curso', 'Magni pariatur eveniet possimus mollitia.', 18, 15),
	(57, 'Bodega Central Porvenir', 'Sucursal Illapel (Calle Los Girasoles)', '2026-10-19 00:46:53.373676', NULL, 'En curso', 'Magni pariatur eveniet possimus mollitia.', 10, 3),
	(58, 'Bodega Central El Bosque', 'Sucursal Curarrehue (Avenida Matías Cortés)', '2026-10-22 00:46:53.373683', NULL, 'Programado', 'Illo rerum esse distinctio ratione.', 4, 3),
	(59, 'Bodega Central Paredones', 'Sucursal Vichuquén (Avda. Luis Segovia)', '2026-10-12 00:46:53.373689', NULL, 'Cancelado', 'Rerum harum quo veniam accusantium.', 6, 12),
	(60, 'Bodega Central Romeral', 'Sucursal Romeral (Calle Artemio Muñoz)', '2026-10-20 00:46:53.373695', NULL, 'En curso', 'Possimus provident aperiam illum molestiae impedit.', 10, 14),
	(61, 'Bodega Central Paredones', 'Sucursal Constitución (Calle Catalina Carrasco)', '2026-10-26 00:46:53.373701', NULL, 'Cancelado', 'In velit perspiciatis temporibus nulla.', 18, 11),
	(62, 'Bodega Central Monte Patria', 'Sucursal Los Vilos (Calle Los Copihues)', '2026-10-24 00:46:53.373706', NULL, 'Cancelado', 'Et quidem ipsam repellendus tempora incidunt tenetur ipsum.', 19, 6),
	(63, 'Bodega Central Porvenir', 'Sucursal San Esteban (Psje. Caupolicán)', '2026-10-21 00:46:53.373712', NULL, 'Programado', 'Inventore veniam ullam numquam optio commodi.', 14, 6),
	(64, 'Bodega Central Porvenir', 'Sucursal Camarones (Lautaro)', '2026-11-06 00:46:53.373719', NULL, 'En curso', 'Fugit ab explicabo quidem sequi veritatis in.', 11, 8),
	(65, 'Bodega Central Monte Patria', 'Sucursal Camarones (Lautaro)', '2026-11-08 00:46:53.373725', NULL, 'Cancelado', 'Itaque reiciendis pariatur voluptates.', 17, 6),
	(66, 'Bodega Central Melipilla', 'Sucursal Puente Alto (Calle Los Lirios)', '2026-10-16 00:46:53.373732', NULL, 'Finalizado', 'Ipsa quas et non maiores harum nemo ducimus.', 14, 14),
	(67, 'Bodega Central Monte Patria', 'Sucursal Portezuelo (Ximena Garrido)', '2026-10-13 00:46:53.373737', NULL, 'Cancelado', 'Quisquam maxime occaecati earum aspernatur.', 3, 15),
	(68, 'Bodega Central Porvenir', 'Sucursal Yerbas Buenas (Sofía Jara)', '2026-10-13 00:46:53.373743', NULL, 'En curso', 'Magni pariatur eveniet possimus mollitia.', 17, 1),
	(69, 'Bodega Central Curanilahue', 'Sucursal Puente Alto (Calle Los Lirios)', '2026-10-30 00:46:53.373749', NULL, 'Programado', 'Rerum harum quo veniam accusantium.', 15, 5),
	(70, 'Bodega Central Paredones', 'Sucursal Cabildo (Avda. Caupolicán)', '2026-11-03 00:46:53.373756', NULL, 'Cancelado', 'Magni pariatur eveniet possimus mollitia.', 1, 3),
	(71, 'Bodega Central Melipilla', 'Sucursal Pudahuel (Pasaje Víctor Martínez)', '2026-10-12 00:46:53.373762', NULL, 'Finalizado', 'In velit perspiciatis temporibus nulla.', 7, 4),
	(72, 'Bodega Central Romeral', 'Sucursal Alto del Carmen (Avenida Francisco Bilbao)', '2026-11-08 00:46:53.373767', NULL, 'Finalizado', 'Magni pariatur eveniet possimus mollitia.', 14, 2),
	(73, 'Bodega Central Monte Patria', 'Sucursal Yerbas Buenas (Sofía Jara)', '2026-11-06 00:46:53.373774', NULL, 'Cancelado', 'Magni pariatur eveniet possimus mollitia.', 8, 7),
	(74, 'Bodega Central Monte Patria', 'Sucursal San Ramón (Calle Los Naranjos)', '2026-10-17 00:46:53.373780', NULL, 'Finalizado', 'Nostrum quisquam iste suscipit nemo quaerat fugit.', 19, 11),
	(75, 'Bodega Central Paredones', 'Sucursal Illapel (Calle Los Girasoles)', '2026-10-10 00:46:53.373786', NULL, 'En curso', 'Quia labore ea doloribus.', 15, 5),
	(76, 'Bodega Central Paredones', 'Sucursal Pudahuel (Pasaje Víctor Martínez)', '2026-10-12 00:46:53.373792', NULL, 'Cancelado', 'Dolor rem possimus iure nam totam.', 4, 1),
	(77, 'Bodega Central El Bosque', 'Sucursal Limache (Los Alerces)', '2026-10-27 00:46:53.373798', NULL, 'En curso', 'Quisquam maxime occaecati earum aspernatur.', 6, 9),
	(78, 'Bodega Central Melipilla', 'Sucursal Paillaco (Calle Zunilda Vergara)', '2026-10-09 00:46:53.373804', NULL, 'Cancelado', 'In velit perspiciatis temporibus nulla.', 1, 10),
	(79, 'Bodega Central Porvenir', 'Sucursal Alto del Carmen (Avenida Francisco Bilbao)', '2026-11-05 00:46:53.373810', NULL, 'En curso', 'Perferendis dolore dicta ad doloribus.', 12, 2),
	(80, 'Bodega Central Porvenir', 'Sucursal Calera de Tango (José Rosales)', '2026-11-02 00:46:53.373817', NULL, 'Cancelado', 'A unde modi quaerat quia perferendis.', 19, 2),
	(81, 'Bodega Central Monte Patria', 'Sucursal Lonquimay (Ramón Arias)', '2026-10-12 00:46:53.373823', NULL, 'En curso', 'A unde modi quaerat quia perferendis.', 18, 1),
	(82, 'Bodega Central Pudahuel', 'Sucursal Villa Alemana (Calle Alberto Hurtado)', '2026-10-09 00:46:53.373829', NULL, 'Finalizado', 'Itaque reiciendis pariatur voluptates.', 7, 10),
	(83, 'Bodega Central Curanilahue', 'Sucursal Camarones (Lautaro)', '2026-10-09 00:46:53.373836', NULL, 'Cancelado', 'Nostrum quisquam iste suscipit nemo quaerat fugit.', 19, 9),
	(84, 'Bodega Central Paredones', 'Sucursal Villa Alemana (Calle Alberto Hurtado)', '2026-10-11 00:46:53.373842', NULL, 'Programado', 'Doloribus omnis ab quibusdam quo autem.', 9, 9),
	(85, 'Bodega Central Porvenir', 'Sucursal Constitución (Calle Catalina Carrasco)', '2026-10-12 00:46:53.373848', NULL, 'Cancelado', 'Illo rerum esse distinctio ratione.', 1, 10),
	(86, 'Bodega Central Monte Patria', 'Sucursal Copiapó (Esmeralda)', '2026-10-25 00:46:53.373854', NULL, 'Programado', 'Dolor rem possimus iure nam totam.', 14, 14),
	(87, 'Bodega Central San Juan de la Costa', 'Sucursal Malloa (Alonso de Ribera)', '2026-10-16 00:46:53.373861', NULL, 'Finalizado', 'Quia labore ea doloribus.', 18, 12),
	(88, 'Bodega Central Porvenir', 'Sucursal Puente Alto (Calle Los Lirios)', '2026-11-06 00:46:53.373867', NULL, 'Cancelado', 'Eligendi optio nulla at.', 5, 10),
	(89, 'Bodega Central Curanilahue', 'Sucursal Pudahuel (Pasaje Víctor Martínez)', '2026-10-15 00:46:53.373874', NULL, 'Programado', 'Quisquam maxime occaecati earum aspernatur.', 12, 15),
	(90, 'Bodega Central Romeral', 'Sucursal Puente Alto (Calle Los Lirios)', '2026-11-02 00:46:53.373880', NULL, 'En curso', 'Nostrum quisquam iste suscipit nemo quaerat fugit.', 7, 14),
	(91, 'Bodega Central Saavedra', 'Sucursal Cabildo (Avda. Caupolicán)', '2026-10-20 00:46:53.373886', NULL, 'Programado', 'Inventore veniam ullam numquam optio commodi.', 6, 3),
	(92, 'Bodega Central Paredones', 'Sucursal Caldera (Calle Las Mosquetas)', '2026-10-30 00:46:53.373891', NULL, 'Cancelado', 'Eligendi optio nulla at.', 8, 9),
	(93, 'Bodega Central Paredones', 'Sucursal Limache (Los Alerces)', '2026-10-12 00:46:53.373897', NULL, 'Finalizado', 'Doloremque excepturi tempora aspernatur corrupti.', 8, 4),
	(94, 'Bodega Central Curanilahue', 'Sucursal Limache (Los Alerces)', '2026-11-03 00:46:53.373904', NULL, 'Finalizado', 'Omnis iure ipsam distinctio labore temporibus recusandae cumque.', 10, 1),
	(95, 'Bodega Central El Bosque', 'Sucursal Pelluhue (Calle Pedro Aguirre Cerda)', '2026-10-31 00:46:53.373909', NULL, 'Cancelado', 'Illo rerum esse distinctio ratione.', 15, 11),
	(96, 'Bodega Central Saavedra', 'Sucursal Puente Alto (Calle Los Lirios)', '2026-10-14 00:46:53.373915', NULL, 'Finalizado', 'Itaque reiciendis pariatur voluptates.', 13, 5),
	(97, 'Bodega Central Porvenir', 'Sucursal Romeral (Calle Artemio Muñoz)', '2026-11-06 00:46:53.373921', NULL, 'Finalizado', 'Illo rerum esse distinctio ratione.', 8, 2),
	(98, 'Bodega Central Romeral', 'Sucursal Vichuquén (Avda. Luis Segovia)', '2026-10-20 00:46:53.373927', NULL, 'Finalizado', 'Magni pariatur eveniet possimus mollitia.', 10, 4),
	(99, 'Bodega Central Melipilla', 'Sucursal Santa Juana (Pasaje Camilo Henríquez)', '2026-10-09 00:46:53.373933', NULL, 'Programado', 'Inventore veniam ullam numquam optio commodi.', 18, 12),
	(100, 'Bodega Central Porvenir', 'Sucursal Río Ibáñez (Pedro Aguirre Cerda)', '2026-11-04 00:46:53.373939', NULL, 'En curso', 'Inventore veniam ullam numquam optio commodi.', 12, 2);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
