-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3306
-- Tiempo de generación: 30-11-2025 a las 05:00:34
-- Versión del servidor: 9.1.0
-- Versión de PHP: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `vetcare_db`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
CREATE TABLE IF NOT EXISTS `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) COLLATE latin1_spanish_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
CREATE TABLE IF NOT EXISTS `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissions_group_id_b120cbf9` (`group_id`),
  KEY `auth_group_permissions_permission_id_84c5c92e` (`permission_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
CREATE TABLE IF NOT EXISTS `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE latin1_spanish_ci NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) COLLATE latin1_spanish_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  KEY `auth_permission_content_type_id_2f476e4b` (`content_type_id`)
) ENGINE=MyISAM AUTO_INCREMENT=49 DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

--
-- Volcado de datos para la tabla `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 2, 'add_permission'),
(6, 'Can change permission', 2, 'change_permission'),
(7, 'Can delete permission', 2, 'delete_permission'),
(8, 'Can view permission', 2, 'view_permission'),
(9, 'Can add group', 3, 'add_group'),
(10, 'Can change group', 3, 'change_group'),
(11, 'Can delete group', 3, 'delete_group'),
(12, 'Can view group', 3, 'view_group'),
(13, 'Can add content type', 4, 'add_contenttype'),
(14, 'Can change content type', 4, 'change_contenttype'),
(15, 'Can delete content type', 4, 'delete_contenttype'),
(16, 'Can view content type', 4, 'view_contenttype'),
(17, 'Can add session', 5, 'add_session'),
(18, 'Can change session', 5, 'change_session'),
(19, 'Can delete session', 5, 'delete_session'),
(20, 'Can view session', 5, 'view_session'),
(21, 'Can add clinical record', 6, 'add_clinicalrecord'),
(22, 'Can change clinical record', 6, 'change_clinicalrecord'),
(23, 'Can delete clinical record', 6, 'delete_clinicalrecord'),
(24, 'Can view clinical record', 6, 'view_clinicalrecord'),
(25, 'Can add owner', 7, 'add_owner'),
(26, 'Can change owner', 7, 'change_owner'),
(27, 'Can delete owner', 7, 'delete_owner'),
(28, 'Can view owner', 7, 'view_owner'),
(29, 'Can add user', 8, 'add_user'),
(30, 'Can change user', 8, 'change_user'),
(31, 'Can delete user', 8, 'delete_user'),
(32, 'Can view user', 8, 'view_user'),
(33, 'Can add clinical note', 9, 'add_clinicalnote'),
(34, 'Can change clinical note', 9, 'change_clinicalnote'),
(35, 'Can delete clinical note', 9, 'delete_clinicalnote'),
(36, 'Can view clinical note', 9, 'view_clinicalnote'),
(37, 'Can add attachment', 10, 'add_attachment'),
(38, 'Can change attachment', 10, 'change_attachment'),
(39, 'Can delete attachment', 10, 'delete_attachment'),
(40, 'Can view attachment', 10, 'view_attachment'),
(41, 'Can add patient', 11, 'add_patient'),
(42, 'Can change patient', 11, 'change_patient'),
(43, 'Can delete patient', 11, 'delete_patient'),
(44, 'Can view patient', 11, 'view_patient'),
(45, 'Can add appointment', 12, 'add_appointment'),
(46, 'Can change appointment', 12, 'change_appointment'),
(47, 'Can delete appointment', 12, 'delete_appointment'),
(48, 'Can view appointment', 12, 'view_appointment');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `core_appointment`
--

DROP TABLE IF EXISTS `core_appointment`;
CREATE TABLE IF NOT EXISTS `core_appointment` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `date_time` datetime(6) NOT NULL,
  `appointment_type` varchar(100) COLLATE latin1_spanish_ci NOT NULL,
  `notes` longtext COLLATE latin1_spanish_ci NOT NULL,
  `status` varchar(20) COLLATE latin1_spanish_ci NOT NULL,
  `created_by_id` bigint DEFAULT NULL,
  `patient_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `core_appointment_created_by_id_811e3f1f` (`created_by_id`),
  KEY `core_appointment_patient_id_960b1d60` (`patient_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `core_attachment`
--

DROP TABLE IF EXISTS `core_attachment`;
CREATE TABLE IF NOT EXISTS `core_attachment` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `file` varchar(100) COLLATE latin1_spanish_ci NOT NULL,
  `description` varchar(255) COLLATE latin1_spanish_ci NOT NULL,
  `uploaded_at` datetime(6) NOT NULL,
  `clinical_record_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `core_attachment_clinical_record_id_8e16d316` (`clinical_record_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `core_clinicalnote`
--

DROP TABLE IF EXISTS `core_clinicalnote`;
CREATE TABLE IF NOT EXISTS `core_clinicalnote` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `date` date NOT NULL,
  `description` longtext COLLATE latin1_spanish_ci NOT NULL,
  `clinical_record_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `core_clinicalnote_clinical_record_id_11856a8a` (`clinical_record_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `core_clinicalrecord`
--

DROP TABLE IF EXISTS `core_clinicalrecord`;
CREATE TABLE IF NOT EXISTS `core_clinicalrecord` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `status` varchar(50) COLLATE latin1_spanish_ci NOT NULL,
  `summary` longtext COLLATE latin1_spanish_ci NOT NULL,
  `patient_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `patient_id` (`patient_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `core_owner`
--

DROP TABLE IF EXISTS `core_owner`;
CREATE TABLE IF NOT EXISTS `core_owner` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE latin1_spanish_ci NOT NULL,
  `rut` varchar(12) COLLATE latin1_spanish_ci NOT NULL,
  `phone` varchar(20) COLLATE latin1_spanish_ci NOT NULL,
  `address` varchar(200) COLLATE latin1_spanish_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `rut` (`rut`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `core_patient`
--

DROP TABLE IF EXISTS `core_patient`;
CREATE TABLE IF NOT EXISTS `core_patient` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE latin1_spanish_ci NOT NULL,
  `species` varchar(20) COLLATE latin1_spanish_ci NOT NULL,
  `breed` varchar(100) COLLATE latin1_spanish_ci NOT NULL,
  `sex` varchar(10) COLLATE latin1_spanish_ci NOT NULL,
  `neutered` tinyint(1) NOT NULL,
  `age_years` int UNSIGNED NOT NULL,
  `weight_kg` decimal(5,2) DEFAULT NULL,
  `color` varchar(50) COLLATE latin1_spanish_ci NOT NULL,
  `owner_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `core_patient_owner_id_601cfc69` (`owner_id`)
) ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `core_user`
--

DROP TABLE IF EXISTS `core_user`;
CREATE TABLE IF NOT EXISTS `core_user` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `password` varchar(128) COLLATE latin1_spanish_ci NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) COLLATE latin1_spanish_ci NOT NULL,
  `first_name` varchar(150) COLLATE latin1_spanish_ci NOT NULL,
  `last_name` varchar(150) COLLATE latin1_spanish_ci NOT NULL,
  `email` varchar(254) COLLATE latin1_spanish_ci NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  `rut` varchar(12) COLLATE latin1_spanish_ci NOT NULL,
  `role` varchar(20) COLLATE latin1_spanish_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `rut` (`rut`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

--
-- Volcado de datos para la tabla `core_user`
--

INSERT INTO `core_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`, `rut`, `role`) VALUES
(4, 'pbkdf2_sha256$1000000$eassIG6cQsOXOMXeCxGRTZ$DX8jv2VKbU/QtgNUniseoUdxfYxGwl6VvJArjIwqAhk=', '2025-11-30 03:56:27.783507', 0, 'veterinario1', 'Juan', 'Gutiérrez', 'veterinario1@clinica.cl', 0, 1, '2025-11-30 03:55:37.049688', '22.222.222-2', 'veterinario'),
(3, 'pbkdf2_sha256$1000000$hd0sEAhYCsJv1MpLVDGw6j$eorKVhDl2JzbZbyWAQ6wolQ4219KEfYXFNfdF5ld7Bg=', '2025-11-30 03:56:13.182687', 0, 'asistente1', 'María', 'González', 'asistente1@clinica.cl', 0, 1, '2025-11-30 03:55:36.528553', '11.111.111-1', 'asistente');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `core_user_groups`
--

DROP TABLE IF EXISTS `core_user_groups`;
CREATE TABLE IF NOT EXISTS `core_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `core_user_groups_user_id_group_id_c82fcad1_uniq` (`user_id`,`group_id`),
  KEY `core_user_groups_user_id_70b4d9b8` (`user_id`),
  KEY `core_user_groups_group_id_fe8c697f` (`group_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `core_user_user_permissions`
--

DROP TABLE IF EXISTS `core_user_user_permissions`;
CREATE TABLE IF NOT EXISTS `core_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `core_user_user_permissions_user_id_permission_id_73ea0daa_uniq` (`user_id`,`permission_id`),
  KEY `core_user_user_permissions_user_id_085123d3` (`user_id`),
  KEY `core_user_user_permissions_permission_id_35ccf601` (`permission_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
CREATE TABLE IF NOT EXISTS `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext COLLATE latin1_spanish_ci,
  `object_repr` varchar(200) COLLATE latin1_spanish_ci NOT NULL,
  `action_flag` smallint UNSIGNED NOT NULL,
  `change_message` longtext COLLATE latin1_spanish_ci NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6` (`user_id`)
) ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
CREATE TABLE IF NOT EXISTS `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) COLLATE latin1_spanish_ci NOT NULL,
  `model` varchar(100) COLLATE latin1_spanish_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=MyISAM AUTO_INCREMENT=13 DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

--
-- Volcado de datos para la tabla `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(2, 'auth', 'permission'),
(3, 'auth', 'group'),
(4, 'contenttypes', 'contenttype'),
(5, 'sessions', 'session'),
(6, 'core', 'clinicalrecord'),
(7, 'core', 'owner'),
(8, 'core', 'user'),
(9, 'core', 'clinicalnote'),
(10, 'core', 'attachment'),
(11, 'core', 'patient'),
(12, 'core', 'appointment');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
CREATE TABLE IF NOT EXISTS `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) COLLATE latin1_spanish_ci NOT NULL,
  `name` varchar(255) COLLATE latin1_spanish_ci NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=20 DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

--
-- Volcado de datos para la tabla `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2025-11-30 03:33:29.821328'),
(2, 'contenttypes', '0002_remove_content_type_name', '2025-11-30 03:33:29.857781'),
(3, 'auth', '0001_initial', '2025-11-30 03:33:30.028564'),
(4, 'auth', '0002_alter_permission_name_max_length', '2025-11-30 03:33:30.049636'),
(5, 'auth', '0003_alter_user_email_max_length', '2025-11-30 03:33:30.052336'),
(6, 'auth', '0004_alter_user_username_opts', '2025-11-30 03:33:30.055204'),
(7, 'auth', '0005_alter_user_last_login_null', '2025-11-30 03:33:30.058154'),
(8, 'auth', '0006_require_contenttypes_0002', '2025-11-30 03:33:30.058642'),
(9, 'auth', '0007_alter_validators_add_error_messages', '2025-11-30 03:33:30.061280'),
(10, 'auth', '0008_alter_user_username_max_length', '2025-11-30 03:33:30.063966'),
(11, 'auth', '0009_alter_user_last_name_max_length', '2025-11-30 03:33:30.066679'),
(12, 'auth', '0010_alter_group_name_max_length', '2025-11-30 03:33:30.086614'),
(13, 'auth', '0011_update_proxy_permissions', '2025-11-30 03:33:30.089707'),
(14, 'auth', '0012_alter_user_first_name_max_length', '2025-11-30 03:33:30.092355'),
(15, 'core', '0001_initial', '2025-11-30 03:33:30.548704'),
(16, 'admin', '0001_initial', '2025-11-30 03:33:30.658903'),
(17, 'admin', '0002_logentry_remove_auto_add', '2025-11-30 03:33:30.664104'),
(18, 'admin', '0003_logentry_add_action_flag_choices', '2025-11-30 03:33:30.668698'),
(19, 'sessions', '0001_initial', '2025-11-30 03:33:30.697037');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `django_session`
--

DROP TABLE IF EXISTS `django_session`;
CREATE TABLE IF NOT EXISTS `django_session` (
  `session_key` varchar(40) COLLATE latin1_spanish_ci NOT NULL,
  `session_data` longtext COLLATE latin1_spanish_ci NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_spanish_ci;

--
-- Volcado de datos para la tabla `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('6qba4500e64bjkffzoflp1atu19k7uok', '.eJxVjL0OwjAQg98lM4qaNL-M7DxDdHc5SAElUtNOiHenlTrAZMuf7bdIsC4lrZ3nNGVxFkacfjMEenLdQX5AvTdJrS7zhHKvyIN2eW2ZX5ej-3dQoJdtzWp0OTC7zMojGqSB0HsXLZgQXVAZrdaGIhlHuEkYmO0IXt_C5pX4fAH7_zhD:1vPYXz:A0_Eg6XhK9v-YWNjLfPQRoe1CB2YzbPQAhul08CNhUM', '2025-12-14 03:56:27.784910');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
