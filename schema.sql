-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versión del servidor:         11.8.3-MariaDB - mariadb.org binary distribution
-- SO del servidor:              Win64
-- HeidiSQL Versión:             12.10.0.7000
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Volcando estructura de base de datos para foodpos
DROP DATABASE IF EXISTS `foodpos`;
CREATE DATABASE IF NOT EXISTS `foodpos` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */;
USE `foodpos`;

-- Volcando estructura para tabla foodpos.clientes
DROP TABLE IF EXISTS `clientes`;
CREATE TABLE IF NOT EXISTS `clientes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(120) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `creado_en` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `telefono` (`telefono`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla foodpos.clientes: ~2 rows (aproximadamente)
DELETE FROM `clientes`;
INSERT INTO `clientes` (`id`, `nombre`, `telefono`, `email`, `creado_en`) VALUES
	(1, 'Andres Ricardo', '9999921212', 'admin@example.com', '2025-11-12 23:21:33'),
	(8, 'Aron', '9999213415', 'aron@gmail.com', '2025-11-18 21:55:44');

-- Volcando estructura para tabla foodpos.ingredientes
DROP TABLE IF EXISTS `ingredientes`;
CREATE TABLE IF NOT EXISTS `ingredientes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(120) NOT NULL,
  `unidad` varchar(20) DEFAULT 'pz',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla foodpos.ingredientes: ~5 rows (aproximadamente)
DELETE FROM `ingredientes`;
INSERT INTO `ingredientes` (`id`, `nombre`, `unidad`) VALUES
	(1, 'Hamburguesa', 'X'),
	(2, 'Torta', 'X'),
	(3, 'Hot Dog', 'X'),
	(4, 'Burritas', 'X'),
	(5, 'Burritacos', 'X');

-- Volcando estructura para tabla foodpos.pagos
DROP TABLE IF EXISTS `pagos`;
CREATE TABLE IF NOT EXISTS `pagos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `pedido_id` int(11) NOT NULL,
  `metodo` enum('EFECTIVO','TARJETA','TRANSFERENCIA') NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `fecha` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `pedido_id` (`pedido_id`),
  CONSTRAINT `pagos_ibfk_1` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=74 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla foodpos.pagos: ~44 rows (aproximadamente)
DELETE FROM `pagos`;
INSERT INTO `pagos` (`id`, `pedido_id`, `metodo`, `monto`, `fecha`) VALUES
	(11, 28, 'EFECTIVO', 200.00, '2025-11-13 23:36:26'),
	(12, 28, 'EFECTIVO', 100.00, '2025-11-13 23:36:43'),
	(13, 28, 'EFECTIVO', 100.00, '2025-11-13 23:38:04'),
	(14, 28, 'EFECTIVO', 100.00, '2025-11-13 23:46:18'),
	(15, 28, 'EFECTIVO', 200.00, '2025-11-13 23:48:56'),
	(16, 28, 'EFECTIVO', 200.00, '2025-11-13 23:49:03'),
	(17, 28, 'EFECTIVO', 200.00, '2025-11-13 23:49:34'),
	(18, 28, 'EFECTIVO', 100.00, '2025-11-13 23:51:54'),
	(19, 29, 'EFECTIVO', 200.00, '2025-11-13 23:53:00'),
	(20, 29, 'EFECTIVO', 200.00, '2025-11-13 23:53:00'),
	(21, 29, 'EFECTIVO', 100.00, '2025-11-13 23:56:03'),
	(22, 28, 'EFECTIVO', 200.00, '2025-11-13 23:56:44'),
	(23, 28, 'EFECTIVO', 100.00, '2025-11-13 23:57:33'),
	(24, 29, 'EFECTIVO', 200.00, '2025-11-13 23:58:55'),
	(25, 29, 'EFECTIVO', 200.00, '2025-11-14 00:02:17'),
	(26, 29, 'EFECTIVO', 200.00, '2025-11-14 00:03:42'),
	(27, 34, 'EFECTIVO', 100.00, '2025-11-14 00:04:23'),
	(30, 33, 'EFECTIVO', 200.00, '2025-11-14 00:19:37'),
	(31, 33, 'EFECTIVO', 200.00, '2025-11-14 00:19:45'),
	(35, 30, 'EFECTIVO', 100.00, '2025-11-14 00:22:00'),
	(50, 41, 'EFECTIVO', 100.00, '2025-11-14 08:04:46'),
	(51, 46, 'EFECTIVO', 12.00, '2025-11-14 10:06:59'),
	(52, 46, 'EFECTIVO', 200.00, '2025-11-14 10:27:43'),
	(53, 46, 'EFECTIVO', 200.00, '2025-11-14 10:27:55'),
	(54, 46, 'EFECTIVO', 100.00, '2025-11-14 10:27:59'),
	(55, 48, 'EFECTIVO', 200.00, '2025-11-14 10:30:42'),
	(56, 47, 'EFECTIVO', 200.00, '2025-11-14 10:31:32'),
	(57, 45, 'EFECTIVO', 200.00, '2025-11-14 10:33:01'),
	(58, 43, 'EFECTIVO', 100.00, '2025-11-14 10:35:54'),
	(59, 50, 'EFECTIVO', 102.00, '2025-11-14 10:44:22'),
	(60, 49, 'EFECTIVO', 2000.00, '2025-11-14 10:47:42'),
	(61, 49, 'EFECTIVO', 100.00, '2025-11-14 10:48:04'),
	(62, 49, 'EFECTIVO', 200.00, '2025-11-14 10:48:09'),
	(63, 49, 'EFECTIVO', 30.00, '2025-11-14 10:48:25'),
	(64, 57, 'EFECTIVO', 200.00, '2025-11-14 12:38:38'),
	(65, 59, 'EFECTIVO', 20.00, '2025-11-14 12:42:18'),
	(66, 60, 'EFECTIVO', 200.00, '2025-11-14 12:46:52'),
	(67, 61, 'EFECTIVO', 200.00, '2025-11-14 12:47:43'),
	(68, 62, 'EFECTIVO', 200.00, '2025-11-14 12:49:31'),
	(69, 58, 'EFECTIVO', 200.00, '2025-11-14 12:50:55'),
	(70, 56, 'EFECTIVO', 200.00, '2025-11-14 12:51:51'),
	(71, 55, 'EFECTIVO', 200.00, '2025-11-14 12:53:13'),
	(72, 54, 'EFECTIVO', 200.00, '2025-11-14 12:54:15'),
	(73, 63, 'EFECTIVO', 500.00, '2025-11-14 12:56:17');

-- Volcando estructura para tabla foodpos.pedidos
DROP TABLE IF EXISTS `pedidos`;
CREATE TABLE IF NOT EXISTS `pedidos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `cliente_id` int(11) DEFAULT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `fecha` timestamp NULL DEFAULT current_timestamp(),
  `estado` enum('ABIERTO','PAGADO','CANCELADO') DEFAULT 'ABIERTO',
  `total` decimal(10,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`id`),
  KEY `cliente_id` (`cliente_id`),
  KEY `usuario_id` (`usuario_id`),
  CONSTRAINT `pedidos_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE SET NULL,
  CONSTRAINT `pedidos_ibfk_2` FOREIGN KEY (`usuario_id`) REFERENCES `usuarios` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=67 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla foodpos.pedidos: ~32 rows (aproximadamente)
DELETE FROM `pedidos`;
INSERT INTO `pedidos` (`id`, `cliente_id`, `usuario_id`, `fecha`, `estado`, `total`) VALUES
	(28, NULL, NULL, '2025-11-13 23:36:17', 'PAGADO', 40.00),
	(29, NULL, NULL, '2025-11-13 23:52:42', 'PAGADO', 40.00),
	(30, NULL, NULL, '2025-11-14 00:03:45', 'PAGADO', 20.00),
	(33, NULL, NULL, '2025-11-14 00:03:58', 'PAGADO', 20.00),
	(34, NULL, NULL, '2025-11-14 00:03:58', 'PAGADO', 50.00),
	(39, NULL, NULL, '2025-11-14 00:40:43', 'ABIERTO', 0.00),
	(40, NULL, NULL, '2025-11-14 08:02:23', 'ABIERTO', 0.00),
	(41, 1, NULL, '2025-11-14 08:04:17', 'PAGADO', 40.00),
	(42, NULL, NULL, '2025-11-14 08:04:34', 'ABIERTO', 0.00),
	(43, NULL, NULL, '2025-11-14 08:05:41', 'PAGADO', 18.00),
	(45, NULL, NULL, '2025-11-14 10:04:50', 'PAGADO', 78.00),
	(46, NULL, NULL, '2025-11-14 10:06:11', 'PAGADO', 60.00),
	(47, NULL, NULL, '2025-11-14 10:28:16', 'PAGADO', 78.00),
	(48, 1, NULL, '2025-11-14 10:30:17', 'PAGADO', 120.00),
	(49, NULL, NULL, '2025-11-14 10:38:17', 'PAGADO', 18.00),
	(50, NULL, NULL, '2025-11-14 10:44:09', 'PAGADO', 18.00),
	(51, NULL, NULL, '2025-11-14 10:58:22', 'ABIERTO', 18.00),
	(52, NULL, NULL, '2025-11-14 12:10:00', 'ABIERTO', 36.00),
	(53, NULL, NULL, '2025-11-14 12:13:54', 'ABIERTO', 18.00),
	(54, NULL, NULL, '2025-11-14 12:18:19', 'PAGADO', 36.00),
	(55, NULL, NULL, '2025-11-14 12:34:37', 'PAGADO', 20.00),
	(56, NULL, NULL, '2025-11-14 12:37:13', 'PAGADO', 20.00),
	(57, NULL, NULL, '2025-11-14 12:38:29', 'PAGADO', 20.00),
	(58, NULL, NULL, '2025-11-14 12:40:50', 'PAGADO', 54.00),
	(59, NULL, NULL, '2025-11-14 12:42:08', 'PAGADO', 18.00),
	(60, NULL, NULL, '2025-11-14 12:44:27', 'PAGADO', 18.00),
	(61, NULL, NULL, '2025-11-14 12:47:34', 'PAGADO', 18.00),
	(62, NULL, NULL, '2025-11-14 12:49:13', 'PAGADO', 18.00),
	(63, NULL, NULL, '2025-11-14 12:56:03', 'PAGADO', 360.00),
	(64, NULL, NULL, '2025-11-18 22:43:47', 'ABIERTO', 30.00),
	(65, NULL, NULL, '2025-11-20 21:46:06', 'ABIERTO', 20.00),
	(66, NULL, NULL, '2025-11-20 23:00:25', 'ABIERTO', 0.00);

-- Volcando estructura para tabla foodpos.pedido_linea
DROP TABLE IF EXISTS `pedido_linea`;
CREATE TABLE IF NOT EXISTS `pedido_linea` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `pedido_id` int(11) NOT NULL,
  `producto_id` int(11) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `cantidad` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `pedido_id` (`pedido_id`),
  KEY `producto_id` (`producto_id`),
  CONSTRAINT `pedido_linea_ibfk_1` FOREIGN KEY (`pedido_id`) REFERENCES `pedidos` (`id`) ON DELETE CASCADE,
  CONSTRAINT `pedido_linea_ibfk_2` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=58 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla foodpos.pedido_linea: ~32 rows (aproximadamente)
DELETE FROM `pedido_linea`;
INSERT INTO `pedido_linea` (`id`, `pedido_id`, `producto_id`, `precio`, `cantidad`) VALUES
	(18, 29, 5, 20.00, 2),
	(19, 28, 5, 20.00, 2),
	(20, 34, 4, 50.00, 1),
	(24, 33, 5, 20.00, 1),
	(25, 30, 5, 20.00, 1),
	(27, 41, 5, 20.00, 2),
	(28, 46, 6, 60.00, 1),
	(29, 47, 6, 60.00, 1),
	(30, 48, 6, 60.00, 2),
	(31, 47, 7, 18.00, 1),
	(32, 45, 6, 60.00, 1),
	(33, 45, 7, 18.00, 1),
	(34, 43, 7, 18.00, 1),
	(36, 49, 7, 18.00, 1),
	(39, 50, 7, 18.00, 1),
	(40, 51, 7, 18.00, 1),
	(41, 52, 7, 18.00, 1),
	(42, 52, 7, 18.00, 1),
	(43, 53, 7, 18.00, 1),
	(45, 54, 7, 18.00, 1),
	(46, 54, 7, 18.00, 1),
	(47, 55, 5, 20.00, 1),
	(48, 56, 5, 20.00, 1),
	(49, 57, 5, 20.00, 1),
	(50, 58, 7, 18.00, 3),
	(51, 59, 7, 18.00, 1),
	(52, 60, 7, 18.00, 1),
	(53, 61, 7, 18.00, 1),
	(54, 62, 7, 18.00, 1),
	(55, 63, 7, 18.00, 20),
	(56, 64, 3, 15.00, 2),
	(57, 65, 5, 20.00, 1);

-- Volcando estructura para tabla foodpos.productos
DROP TABLE IF EXISTS `productos`;
CREATE TABLE IF NOT EXISTS `productos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(120) NOT NULL,
  `precio` decimal(10,2) NOT NULL,
  `stock` int(11) NOT NULL DEFAULT 0,
  `activo` tinyint(1) NOT NULL DEFAULT 1,
  `imagen_url` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla foodpos.productos: ~5 rows (aproximadamente)
DELETE FROM `productos`;
INSERT INTO `productos` (`id`, `nombre`, `precio`, `stock`, `activo`, `imagen_url`) VALUES
	(3, 'Burritas', 15.00, 30, 1, '/static/images/burritas.jpg'),
	(4, 'Torta de Pastor', 50.00, 20, 1, '/static/images/tortadepastor.jpg'),
	(5, 'Burritacos', 20.00, 40, 1, '/static/images/burritacos.jpg'),
	(6, 'Hamburguesa', 60.00, 10, 1, '/static/images/hamburguesa.jpg'),
	(7, 'Hot dog', 18.00, 20, 1, '/static/images/hotdog.jpg');

-- Volcando estructura para tabla foodpos.recetas
DROP TABLE IF EXISTS `recetas`;
CREATE TABLE IF NOT EXISTS `recetas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `producto_id` int(11) NOT NULL,
  `rendimiento` int(11) DEFAULT 1,
  PRIMARY KEY (`id`),
  KEY `producto_id` (`producto_id`),
  CONSTRAINT `recetas_ibfk_1` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla foodpos.recetas: ~0 rows (aproximadamente)
DELETE FROM `recetas`;

-- Volcando estructura para tabla foodpos.receta_item
DROP TABLE IF EXISTS `receta_item`;
CREATE TABLE IF NOT EXISTS `receta_item` (
  `receta_id` int(11) NOT NULL,
  `ingrediente_id` int(11) NOT NULL,
  `cantidad` decimal(10,2) NOT NULL,
  PRIMARY KEY (`receta_id`,`ingrediente_id`),
  KEY `ingrediente_id` (`ingrediente_id`),
  CONSTRAINT `receta_item_ibfk_1` FOREIGN KEY (`receta_id`) REFERENCES `recetas` (`id`) ON DELETE CASCADE,
  CONSTRAINT `receta_item_ibfk_2` FOREIGN KEY (`ingrediente_id`) REFERENCES `ingredientes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla foodpos.receta_item: ~0 rows (aproximadamente)
DELETE FROM `receta_item`;

-- Volcando estructura para tabla foodpos.ubicaciones_cliente
DROP TABLE IF EXISTS `ubicaciones_cliente`;
CREATE TABLE IF NOT EXISTS `ubicaciones_cliente` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `cliente_id` int(11) NOT NULL,
  `lat` decimal(10,6) NOT NULL,
  `lng` decimal(10,6) NOT NULL,
  `capturado_en` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `cliente_id` (`cliente_id`),
  CONSTRAINT `ubicaciones_cliente_ibfk_1` FOREIGN KEY (`cliente_id`) REFERENCES `clientes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla foodpos.ubicaciones_cliente: ~0 rows (aproximadamente)
DELETE FROM `ubicaciones_cliente`;

-- Volcando estructura para tabla foodpos.usuarios
DROP TABLE IF EXISTS `usuarios`;
CREATE TABLE IF NOT EXISTS `usuarios` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `username` varchar(60) NOT NULL,
  `password_hash` varchar(128) NOT NULL,
  `rol` varchar(20) DEFAULT 'cajero',
  `creado_en` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Volcando datos para la tabla foodpos.usuarios: ~1 rows (aproximadamente)
DELETE FROM `usuarios`;
INSERT INTO `usuarios` (`id`, `username`, `password_hash`, `rol`, `creado_en`) VALUES
	(1, 'admin', '8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918', 'admin', '2025-11-12 22:09:14');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
