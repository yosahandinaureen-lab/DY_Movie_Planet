-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 03-12-2026 a las 05:38:15
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `dy_movie_planet`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `asiento`
--

CREATE TABLE `asiento` (
  `id_asiento` bigint(20) UNSIGNED NOT NULL,
  `id_sala` bigint(20) UNSIGNED NOT NULL,
  `fila` varchar(5) NOT NULL,
  `numero` smallint(5) UNSIGNED NOT NULL,
  `tipo` enum('NORMAL','PREFERENTE','VIP') NOT NULL DEFAULT 'NORMAL',
  `estado` enum('DISPONIBLE','INACTIVO') NOT NULL DEFAULT 'DISPONIBLE'
) ;

--
-- Volcado de datos para la tabla `asiento`
--

INSERT INTO `asiento` (`id_asiento`, `id_sala`, `fila`, `numero`, `tipo`, `estado`) VALUES
(11, 1, 'A', 1, 'NORMAL', 'DISPONIBLE'),
(12, 1, 'A', 2, 'NORMAL', 'DISPONIBLE'),
(13, 1, 'A', 3, 'NORMAL', 'DISPONIBLE'),
(14, 1, 'A', 4, 'NORMAL', 'DISPONIBLE'),
(15, 1, 'A', 5, 'NORMAL', 'DISPONIBLE'),
(16, 1, 'B', 1, 'NORMAL', 'DISPONIBLE'),
(17, 1, 'B', 2, 'NORMAL', 'DISPONIBLE'),
(18, 1, 'B', 3, 'NORMAL', 'DISPONIBLE'),
(19, 1, 'B', 4, 'NORMAL', 'DISPONIBLE'),
(20, 1, 'B', 5, 'NORMAL', 'DISPONIBLE'),
(36, 1, 'C', 1, 'NORMAL', 'DISPONIBLE'),
(37, 1, 'C', 2, 'NORMAL', 'DISPONIBLE'),
(38, 1, 'C', 3, 'NORMAL', 'DISPONIBLE'),
(39, 1, 'C', 4, 'NORMAL', 'DISPONIBLE'),
(40, 1, 'C', 5, 'NORMAL', 'DISPONIBLE'),
(41, 3, 'A', 1, 'NORMAL', 'DISPONIBLE'),
(42, 3, 'A', 2, 'NORMAL', 'DISPONIBLE'),
(43, 3, 'A', 3, 'NORMAL', 'DISPONIBLE'),
(44, 3, 'A', 4, 'NORMAL', 'DISPONIBLE'),
(45, 3, 'B', 1, 'NORMAL', 'DISPONIBLE'),
(46, 3, 'B', 2, 'NORMAL', 'DISPONIBLE'),
(47, 3, 'B', 3, 'NORMAL', 'DISPONIBLE'),
(48, 3, 'B', 4, 'NORMAL', 'DISPONIBLE'),
(49, 3, 'C', 1, 'NORMAL', 'DISPONIBLE'),
(50, 3, 'C', 2, 'NORMAL', 'DISPONIBLE'),
(51, 3, 'C', 3, 'NORMAL', 'DISPONIBLE'),
(52, 3, 'C', 4, 'NORMAL', 'DISPONIBLE'),
(53, 3, 'D', 1, 'NORMAL', 'DISPONIBLE'),
(54, 3, 'D', 2, 'NORMAL', 'DISPONIBLE'),
(55, 3, 'D', 3, 'NORMAL', 'DISPONIBLE'),
(56, 3, 'D', 4, 'NORMAL', 'DISPONIBLE'),
(57, 3, 'E', 1, 'NORMAL', 'DISPONIBLE'),
(58, 3, 'E', 2, 'NORMAL', 'DISPONIBLE'),
(59, 3, 'E', 3, 'NORMAL', 'DISPONIBLE'),
(60, 3, 'E', 4, 'NORMAL', 'DISPONIBLE'),
(72, 5, 'A', 1, 'NORMAL', 'DISPONIBLE'),
(73, 5, 'A', 2, 'NORMAL', 'DISPONIBLE'),
(74, 5, 'A', 3, 'NORMAL', 'DISPONIBLE'),
(75, 5, 'A', 4, 'NORMAL', 'DISPONIBLE'),
(76, 5, 'A', 5, 'NORMAL', 'DISPONIBLE'),
(77, 5, 'B', 1, 'NORMAL', 'DISPONIBLE'),
(78, 5, 'B', 2, 'NORMAL', 'DISPONIBLE'),
(79, 5, 'B', 3, 'NORMAL', 'DISPONIBLE'),
(80, 5, 'B', 4, 'NORMAL', 'DISPONIBLE'),
(81, 5, 'B', 5, 'NORMAL', 'DISPONIBLE'),
(82, 5, 'C', 1, 'NORMAL', 'DISPONIBLE'),
(83, 5, 'C', 2, 'NORMAL', 'DISPONIBLE'),
(84, 5, 'C', 3, 'NORMAL', 'DISPONIBLE'),
(85, 5, 'C', 4, 'NORMAL', 'DISPONIBLE'),
(86, 5, 'C', 5, 'NORMAL', 'DISPONIBLE'),
(87, 5, 'D', 1, 'NORMAL', 'DISPONIBLE'),
(88, 5, 'D', 2, 'NORMAL', 'DISPONIBLE'),
(89, 5, 'D', 3, 'NORMAL', 'DISPONIBLE'),
(90, 5, 'D', 4, 'NORMAL', 'DISPONIBLE'),
(91, 5, 'D', 5, 'NORMAL', 'DISPONIBLE'),
(92, 5, 'E', 1, 'NORMAL', 'DISPONIBLE'),
(93, 5, 'E', 2, 'NORMAL', 'DISPONIBLE'),
(94, 5, 'E', 3, 'NORMAL', 'DISPONIBLE'),
(95, 5, 'E', 4, 'NORMAL', 'DISPONIBLE'),
(96, 5, 'E', 5, 'NORMAL', 'DISPONIBLE'),
(103, 4, 'A', 1, 'NORMAL', 'DISPONIBLE'),
(104, 4, 'A', 2, 'NORMAL', 'DISPONIBLE'),
(105, 4, 'A', 3, 'NORMAL', 'DISPONIBLE'),
(106, 4, 'A', 4, 'NORMAL', 'DISPONIBLE'),
(107, 4, 'B', 1, 'NORMAL', 'DISPONIBLE'),
(108, 4, 'B', 2, 'NORMAL', 'DISPONIBLE'),
(109, 4, 'B', 3, 'NORMAL', 'DISPONIBLE'),
(110, 4, 'B', 4, 'NORMAL', 'DISPONIBLE'),
(111, 4, 'C', 1, 'NORMAL', 'DISPONIBLE'),
(112, 4, 'C', 2, 'NORMAL', 'DISPONIBLE'),
(113, 4, 'C', 3, 'NORMAL', 'DISPONIBLE'),
(114, 4, 'C', 4, 'NORMAL', 'DISPONIBLE'),
(115, 4, 'D', 1, 'NORMAL', 'DISPONIBLE'),
(116, 4, 'D', 2, 'NORMAL', 'DISPONIBLE'),
(117, 4, 'D', 3, 'NORMAL', 'DISPONIBLE'),
(118, 4, 'D', 4, 'NORMAL', 'DISPONIBLE'),
(119, 4, 'E', 1, 'NORMAL', 'DISPONIBLE'),
(120, 4, 'E', 2, 'NORMAL', 'DISPONIBLE'),
(121, 4, 'E', 3, 'NORMAL', 'DISPONIBLE'),
(122, 4, 'E', 4, 'NORMAL', 'DISPONIBLE');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `boleto`
--

CREATE TABLE `boleto` (
  `id_boleto` bigint(20) UNSIGNED NOT NULL,
  `id_compra` bigint(20) UNSIGNED NOT NULL,
  `id_funcion` bigint(20) UNSIGNED NOT NULL,
  `id_asiento` bigint(20) UNSIGNED NOT NULL,
  `precio` decimal(8,2) NOT NULL,
  `descuento` decimal(8,2) NOT NULL DEFAULT 0.00,
  `precio_final` decimal(8,2) NOT NULL,
  `estado` enum('RESERVADO','PAGADO','CANCELADO') NOT NULL DEFAULT 'RESERVADO',
  `fecha_registro` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `boleto`
--

INSERT INTO `boleto` (`id_boleto`, `id_compra`, `id_funcion`, `id_asiento`, `precio`, `descuento`, `precio_final`, `estado`, `fecha_registro`) VALUES
(1, 1, 1, 17, 85.00, 17.00, 68.00, 'PAGADO', '2026-12-02 22:36:52'),
(2, 1, 1, 18, 85.00, 17.00, 68.00, 'PAGADO', '2026-12-02 22:36:52'),
(3, 1, 1, 19, 85.00, 17.00, 68.00, 'PAGADO', '2026-12-02 22:36:52'),
(4, 1, 1, 20, 85.00, 17.00, 68.00, 'PAGADO', '2026-12-02 22:36:52');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `carrito`
--

CREATE TABLE `carrito` (
  `id_carrito` bigint(20) UNSIGNED NOT NULL,
  `id_usuario` bigint(20) UNSIGNED NOT NULL,
  `estado` enum('ACTIVO','COMPRADO','CANCELADO') NOT NULL DEFAULT 'ACTIVO',
  `fecha_creacion` datetime NOT NULL DEFAULT current_timestamp(),
  `fecha_actualizacion` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `carrito`
--

INSERT INTO `carrito` (`id_carrito`, `id_usuario`, `estado`, `fecha_creacion`, `fecha_actualizacion`) VALUES
(1, 6, 'COMPRADO', '2026-12-02 22:36:33', '2026-12-02 22:36:52');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cine`
--

CREATE TABLE `cine` (
  `id_cine` bigint(20) UNSIGNED NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `estado` varchar(100) NOT NULL,
  `municipio` varchar(100) NOT NULL,
  `direccion` varchar(250) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `correo` varchar(150) DEFAULT NULL,
  `estado_cine` enum('ACTIVO','INACTIVO') NOT NULL DEFAULT 'ACTIVO',
  `fecha_registro` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `cine`
--

INSERT INTO `cine` (`id_cine`, `nombre`, `estado`, `municipio`, `direccion`, `telefono`, `correo`, `estado_cine`, `fecha_registro`) VALUES
(1, 'DY Movie Planet Cuautla', 'Morelos', 'Cuautla', 'Direcci?n de la sucursal', '7350000000', 'cuautla@dymovieplanet.com', 'ACTIVO', '2026-11-25 22:31:42');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `compra`
--

CREATE TABLE `compra` (
  `id_compra` bigint(20) UNSIGNED NOT NULL,
  `id_usuario` bigint(20) UNSIGNED NOT NULL,
  `id_promocion` bigint(20) UNSIGNED DEFAULT NULL,
  `subtotal` decimal(10,2) NOT NULL,
  `descuento` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total` decimal(10,2) NOT NULL,
  `metodo_pago` enum('EFECTIVO','TARJETA','TRANSFERENCIA') NOT NULL,
  `estado` enum('PENDIENTE','PAGADA','CANCELADA') NOT NULL DEFAULT 'PENDIENTE',
  `fecha_compra` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `compra`
--

INSERT INTO `compra` (`id_compra`, `id_usuario`, `id_promocion`, `subtotal`, `descuento`, `total`, `metodo_pago`, `estado`, `fecha_compra`) VALUES
(1, 6, 1, 340.00, 68.00, 272.00, 'EFECTIVO', 'PAGADA', '2026-12-02 22:36:46');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_carrito`
--

CREATE TABLE `detalle_carrito` (
  `id_detalle_carrito` bigint(20) UNSIGNED NOT NULL,
  `id_carrito` bigint(20) UNSIGNED NOT NULL,
  `id_funcion` bigint(20) UNSIGNED NOT NULL,
  `id_asiento` bigint(20) UNSIGNED NOT NULL,
  `cantidad` int(11) NOT NULL DEFAULT 1,
  `precio_unitario` decimal(8,2) NOT NULL,
  `fecha_agregado` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `detalle_carrito`
--

INSERT INTO `detalle_carrito` (`id_detalle_carrito`, `id_carrito`, `id_funcion`, `id_asiento`, `cantidad`, `precio_unitario`, `fecha_agregado`) VALUES
(1, 1, 1, 17, 1, 85.00, '2026-12-02 22:36:33'),
(2, 1, 1, 18, 1, 85.00, '2026-12-02 22:36:33'),
(3, 1, 1, 19, 1, 85.00, '2026-12-02 22:36:33'),
(4, 1, 1, 20, 1, 85.00, '2026-12-02 22:36:33');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `funcion`
--

CREATE TABLE `funcion` (
  `id_funcion` bigint(20) UNSIGNED NOT NULL,
  `id_pelicula` bigint(20) UNSIGNED NOT NULL,
  `id_sala` bigint(20) UNSIGNED NOT NULL,
  `fecha_funcion` date NOT NULL,
  `hora_funcion` time NOT NULL,
  `precio` decimal(8,2) NOT NULL,
  `estado` enum('PROGRAMADA','CANCELADA','FINALIZADA') NOT NULL DEFAULT 'PROGRAMADA',
  `fecha_registro` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `funcion`
--

INSERT INTO `funcion` (`id_funcion`, `id_pelicula`, `id_sala`, `fecha_funcion`, `hora_funcion`, `precio`, `estado`, `fecha_registro`) VALUES
(1, 3, 1, '2026-12-19', '06:30:00', 85.00, 'PROGRAMADA', '2026-12-02 22:03:55'),
(2, 1, 5, '2026-12-20', '05:20:00', 85.00, 'PROGRAMADA', '2026-12-02 22:04:35'),
(3, 5, 5, '2026-12-03', '11:05:00', 85.00, 'PROGRAMADA', '2026-12-02 22:05:15'),
(4, 2, 3, '2026-12-03', '18:25:00', 85.00, 'PROGRAMADA', '2026-12-02 22:05:42');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `genero`
--

CREATE TABLE `genero` (
  `id_genero` int(10) UNSIGNED NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `descripcion` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `genero`
--

INSERT INTO `genero` (`id_genero`, `nombre`, `descripcion`) VALUES
(1, 'Acci?n', 'Pel?culas de acci?n y aventura'),
(2, 'Animaci?n', 'Pel?culas animadas'),
(3, 'Comedia', 'Pel?culas de comedia'),
(4, 'Drama', 'Pel?culas dram?ticas'),
(5, 'Terror', 'Pel?culas de terror y suspenso'),
(6, 'Romance', 'Pel?culas rom?nticas'),
(7, 'Ciencia ficci?n', 'Pel?culas de ciencia ficci?n'),
(8, 'Fantas?a', 'Pel?culas de fantas?a'),
(9, 'Documental', 'Pel?culas documentales');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `notificacion`
--

CREATE TABLE `notificacion` (
  `id_notificacion` bigint(20) UNSIGNED NOT NULL,
  `id_usuario` bigint(20) UNSIGNED NOT NULL,
  `titulo` varchar(150) NOT NULL,
  `mensaje` text NOT NULL,
  `tipo` enum('PROMOCION','COMPRA','RESERVACION','SISTEMA') NOT NULL DEFAULT 'SISTEMA',
  `leida` tinyint(1) NOT NULL DEFAULT 0,
  `fecha_envio` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pago`
--

CREATE TABLE `pago` (
  `id_pago` bigint(20) UNSIGNED NOT NULL,
  `id_compra` bigint(20) UNSIGNED NOT NULL,
  `monto` decimal(10,2) NOT NULL,
  `metodo_pago` enum('EFECTIVO','TARJETA','TRANSFERENCIA') NOT NULL,
  `referencia` varchar(100) DEFAULT NULL,
  `estado` enum('PENDIENTE','APROBADO','RECHAZADO','REEMBOLSADO') NOT NULL DEFAULT 'PENDIENTE',
  `fecha_pago` datetime DEFAULT NULL,
  `fecha_registro` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `pago`
--

INSERT INTO `pago` (`id_pago`, `id_compra`, `monto`, `metodo_pago`, `referencia`, `estado`, `fecha_pago`, `fecha_registro`) VALUES
(1, 1, 272.00, 'EFECTIVO', NULL, 'APROBADO', '2026-12-02 22:36:52', '2026-12-02 22:36:47');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pelicula`
--

CREATE TABLE `pelicula` (
  `id_pelicula` bigint(20) UNSIGNED NOT NULL,
  `titulo` varchar(150) NOT NULL,
  `sinopsis` text NOT NULL,
  `duracion_min` smallint(5) UNSIGNED NOT NULL,
  `clasificacion` varchar(10) NOT NULL,
  `idioma_original` varchar(50) DEFAULT NULL,
  `poster_url` varchar(500) DEFAULT NULL,
  `trailer_url` varchar(500) DEFAULT NULL,
  `fecha_estreno` date DEFAULT NULL,
  `estado` enum('PROXIMAMENTE','EN_CARTELERA','FINALIZADA') NOT NULL DEFAULT 'PROXIMAMENTE',
  `fecha_registro` datetime NOT NULL DEFAULT current_timestamp()
) ;

--
-- Volcado de datos para la tabla `pelicula`
--

INSERT INTO `pelicula` (`id_pelicula`, `titulo`, `sinopsis`, `duracion_min`, `clasificacion`, `idioma_original`, `poster_url`, `trailer_url`, `fecha_estreno`, `estado`, `fecha_registro`) VALUES
(1, 'Duna: Parte Tres', 'Duna: Parte Tres se desarrolla casi dos décadas después de que Paul Atreides tomara el control del Imperio. Ahora, convertido en un emperador despiadado, Paul deberá enfrentar las consecuencias de su reinado mientras viejos aliados regresan, surgen nuevas y aterradoras amenazas y la traición acecha en cada sombra. ', 170, 'B', 'Español', 'https://gameoverdrive.com.br/wp-content/uploads/2026/11/dune-part-three-official-poster_1783537689.webp', '', '2026-12-18', 'PROXIMAMENTE', '2026-12-02 21:52:43'),
(2, 'Spider-Man: Un Nuevo (Nuevo) Día', 'Comienza un nuevo día para Peter Parker. Luchar contra el crimen a tiempo completo como Spider-Man en un mundo que no lo recuerda, sumado a la presión de ver a sus viejos amigos seguir adelante sin él, provoca un cambio en Peter que quizás no pueda controlar.', 152, 'B', 'Español', 'https://static0.srcdn.com/wordpress/wp-content/uploads/sharedimages/2026/04/spider-man-brand-new-day-poster.jpg?q=49&fit=contain&w=480&dpr=2', '', '2026-12-16', 'EN_CARTELERA', '2026-12-02 21:54:17'),
(3, 'Avengers: Doomsday', 'En AVENGERS: DOOMSDAY, queridos héroes de tres universos distintos se verán arrastrados hacia una colisión mortal y enfrentarán una amenaza existencial como ninguna otra que hayan encontrado.', 135, 'B', 'Español', 'https://josegeek.com/wp-content/uploads/2026/11/Avengers-doomsday-669x992-1.webp', '', '2026-12-16', 'PROXIMAMENTE', '2026-12-02 21:55:49'),
(4, 'El Gato con Sombrero', '¡Conoce a El Gato Con Sombrero como nunca antes lo habías visto! Fiel a la maravillosa y extravagante tradición de Dr. Seuss, El Gato Con Sombrero llega por primera vez a la pantalla grande en su debut cinematográfico animado, con una nueva y épica aventura cargada de irreverencia, donde reinan el caos, la magia y las travesuras.', 114, 'A', 'Español', 'https://tse2.mm.bing.net/th/id/OIF.kcNwuBTHRZyNFuE5ThG43Q?r=0&rs=1&pid=ImgDetMain&o=7&rm=3', '', '2026-11-05', 'EN_CARTELERA', '2026-12-02 21:58:45'),
(5, 'El Corazón De La Bestia', 'Tras un aterrador accidente aéreo, el oficial de las Fuerzas Especiales James Belmont (Brad Pitt) y su perro de combate, Odin, quedan varados en lo más profundo de la naturaleza salvaje de Alaska. Juntos, se ven obligados a librar una brutal lucha por sobrevivir. ', 161, 'B', 'Español', 'https://cuevana.org.es/wp-content/uploads/2026/11/cuevana-150-poster-bfab8b40ce-1-450x675.webp', '', '2026-09-25', 'EN_CARTELERA', '2026-12-02 22:01:45');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pelicula_genero`
--

CREATE TABLE `pelicula_genero` (
  `id_pelicula` bigint(20) UNSIGNED NOT NULL,
  `id_genero` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `promocion`
--

CREATE TABLE `promocion` (
  `id_promocion` bigint(20) UNSIGNED NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `tipo_descuento` enum('PORCENTAJE','MONTO_FIJO') NOT NULL,
  `valor_descuento` decimal(8,2) NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date NOT NULL,
  `estado` enum('ACTIVA','INACTIVA') NOT NULL DEFAULT 'ACTIVA',
  `fecha_registro` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `promocion`
--

INSERT INTO `promocion` (`id_promocion`, `nombre`, `descripcion`, `tipo_descuento`, `valor_descuento`, `fecha_inicio`, `fecha_fin`, `estado`, `fecha_registro`) VALUES
(1, 'Estudiante', 'Descuento para clientes que acrediten ser estudiantes.', 'PORCENTAJE', 20.00, '2026-01-01', '2027-12-31', 'ACTIVA', '2026-11-25 23:03:20'),
(2, 'Adulto Mayor', 'Descuento para clientes adultos mayores.', 'PORCENTAJE', 30.00, '2026-01-01', '2027-12-01', 'ACTIVA', '2026-11-25 23:03:20'),
(3, 'General', 'Tarifa general sin descuento.', 'PORCENTAJE', 0.00, '2026-01-01', '2027-12-31', 'ACTIVA', '2026-11-25 23:03:20'),
(4, 'Niños', '', 'PORCENTAJE', 10.00, '2026-12-01', '2027-12-31', 'ACTIVA', '2026-12-02 20:53:50');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `resena`
--

CREATE TABLE `resena` (
  `id_resena` bigint(20) UNSIGNED NOT NULL,
  `id_usuario` bigint(20) UNSIGNED NOT NULL,
  `id_pelicula` bigint(20) UNSIGNED NOT NULL,
  `calificacion` tinyint(3) UNSIGNED NOT NULL,
  `comentario` text DEFAULT NULL,
  `fecha_resena` datetime NOT NULL DEFAULT current_timestamp()
) ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reservacion`
--

CREATE TABLE `reservacion` (
  `id_reservacion` bigint(20) UNSIGNED NOT NULL,
  `id_usuario` bigint(20) UNSIGNED NOT NULL,
  `id_funcion` bigint(20) UNSIGNED NOT NULL,
  `id_asiento` bigint(20) UNSIGNED NOT NULL,
  `fecha_reservacion` datetime NOT NULL DEFAULT current_timestamp(),
  `fecha_vencimiento` datetime NOT NULL,
  `estado` enum('ACTIVA','CONFIRMADA','CANCELADA','VENCIDA') NOT NULL DEFAULT 'ACTIVA'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `reservacion`
--

INSERT INTO `reservacion` (`id_reservacion`, `id_usuario`, `id_funcion`, `id_asiento`, `fecha_reservacion`, `fecha_vencimiento`, `estado`) VALUES
(1, 6, 1, 17, '2026-12-02 22:36:33', '2026-12-02 22:46:33', 'CONFIRMADA'),
(2, 6, 1, 18, '2026-12-02 22:36:33', '2026-12-02 22:46:33', 'CONFIRMADA'),
(3, 6, 1, 19, '2026-12-02 22:36:33', '2026-12-02 22:46:33', 'CONFIRMADA'),
(4, 6, 1, 20, '2026-12-02 22:36:33', '2026-12-02 22:46:33', 'CONFIRMADA');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rol`
--

CREATE TABLE `rol` (
  `id_rol` int(10) UNSIGNED NOT NULL,
  `nombre` varchar(30) NOT NULL,
  `descripcion` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `rol`
--

INSERT INTO `rol` (`id_rol`, `nombre`, `descripcion`) VALUES
(1, 'CLIENTE', 'Usuario cliente de DY Movie Planet'),
(2, 'ADMIN', 'Administrador del sistema DY Movie Planet');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sala`
--

CREATE TABLE `sala` (
  `id_sala` bigint(20) UNSIGNED NOT NULL,
  `id_cine` bigint(20) UNSIGNED NOT NULL,
  `nombre` varchar(50) NOT NULL,
  `capacidad` smallint(5) UNSIGNED NOT NULL,
  `tipo_sala` enum('TRADICIONAL','3D','VIP','IMAX') NOT NULL DEFAULT 'TRADICIONAL',
  `estado` enum('ACTIVA','MANTENIMIENTO','INACTIVA') NOT NULL DEFAULT 'ACTIVA'
) ;

--
-- Volcado de datos para la tabla `sala`
--

INSERT INTO `sala` (`id_sala`, `id_cine`, `nombre`, `capacidad`, `tipo_sala`, `estado`) VALUES
(1, 1, 'Sala 1', 15, 'VIP', 'ACTIVA'),
(2, 1, 'Sala 2', 15, 'VIP', 'ACTIVA'),
(3, 1, 'Sala 3', 20, '3D', 'ACTIVA'),
(4, 1, 'Sala 4', 20, '3D', 'ACTIVA'),
(5, 1, 'Sala 5', 25, 'TRADICIONAL', 'ACTIVA');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `id_usuario` bigint(20) UNSIGNED NOT NULL,
  `id_rol` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `nombre` varchar(100) NOT NULL,
  `correo` varchar(150) NOT NULL,
  `clave_hash` varchar(255) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `estado` enum('ACTIVO','BLOQUEADO','INACTIVO') NOT NULL DEFAULT 'ACTIVO',
  `fecha_registro` datetime NOT NULL DEFAULT current_timestamp(),
  `fecha_actualizacion` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`id_usuario`, `id_rol`, `nombre`, `correo`, `clave_hash`, `telefono`, `fecha_nacimiento`, `estado`, `fecha_registro`, `fecha_actualizacion`) VALUES
(5, 2, 'Administrador', 'admin@dymovieplanet.com', '$2a$12$cYtLajVRx06xROlh/f1FnejKOw1PFvrePtlH6MxWShf0ZllPvh/6C', NULL, NULL, 'ACTIVO', '2026-11-29 13:49:59', '2026-11-29 13:49:59'),
(6, 1, 'Yosahandi', 'yosahandinaureen@gmail.com', '$2a$10$HbYvQFuO86jMWl4WN.UwyuE6L80OKSPIW.b/z.Tbxu.Xfwwv49YTS', '777 118 2176', NULL, 'ACTIVO', '2026-12-02 22:11:22', '2026-12-02 22:11:22');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `asiento`
--
ALTER TABLE `asiento`
  ADD PRIMARY KEY (`id_asiento`),
  ADD UNIQUE KEY `id_sala` (`id_sala`,`fila`,`numero`);

--
-- Indices de la tabla `boleto`
--
ALTER TABLE `boleto`
  ADD PRIMARY KEY (`id_boleto`),
  ADD UNIQUE KEY `uq_boleto_funcion_asiento` (`id_funcion`,`id_asiento`),
  ADD KEY `fk_boleto_compra` (`id_compra`),
  ADD KEY `fk_boleto_asiento` (`id_asiento`);

--
-- Indices de la tabla `carrito`
--
ALTER TABLE `carrito`
  ADD PRIMARY KEY (`id_carrito`),
  ADD KEY `idx_carrito_usuario_estado` (`id_usuario`,`estado`);

--
-- Indices de la tabla `cine`
--
ALTER TABLE `cine`
  ADD PRIMARY KEY (`id_cine`);

--
-- Indices de la tabla `compra`
--
ALTER TABLE `compra`
  ADD PRIMARY KEY (`id_compra`),
  ADD KEY `fk_compra_usuario` (`id_usuario`),
  ADD KEY `fk_compra_promocion` (`id_promocion`);

--
-- Indices de la tabla `detalle_carrito`
--
ALTER TABLE `detalle_carrito`
  ADD PRIMARY KEY (`id_detalle_carrito`),
  ADD UNIQUE KEY `uq_carrito_funcion_asiento` (`id_carrito`,`id_funcion`,`id_asiento`),
  ADD KEY `fk_detalle_carrito_funcion` (`id_funcion`),
  ADD KEY `fk_detalle_carrito_asiento` (`id_asiento`);

--
-- Indices de la tabla `funcion`
--
ALTER TABLE `funcion`
  ADD PRIMARY KEY (`id_funcion`),
  ADD UNIQUE KEY `uq_funcion_sala_horario` (`id_sala`,`fecha_funcion`,`hora_funcion`),
  ADD KEY `fk_funcion_pelicula` (`id_pelicula`);

--
-- Indices de la tabla `genero`
--
ALTER TABLE `genero`
  ADD PRIMARY KEY (`id_genero`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indices de la tabla `notificacion`
--
ALTER TABLE `notificacion`
  ADD PRIMARY KEY (`id_notificacion`),
  ADD KEY `idx_notificacion_usuario_leida` (`id_usuario`,`leida`);

--
-- Indices de la tabla `pago`
--
ALTER TABLE `pago`
  ADD PRIMARY KEY (`id_pago`),
  ADD KEY `fk_pago_compra` (`id_compra`);

--
-- Indices de la tabla `pelicula`
--
ALTER TABLE `pelicula`
  ADD PRIMARY KEY (`id_pelicula`),
  ADD KEY `idx_pelicula_titulo` (`titulo`),
  ADD KEY `idx_pelicula_estado` (`estado`);

--
-- Indices de la tabla `pelicula_genero`
--
ALTER TABLE `pelicula_genero`
  ADD PRIMARY KEY (`id_pelicula`,`id_genero`),
  ADD KEY `fk_pelicula_genero_genero` (`id_genero`);

--
-- Indices de la tabla `promocion`
--
ALTER TABLE `promocion`
  ADD PRIMARY KEY (`id_promocion`);

--
-- Indices de la tabla `resena`
--
ALTER TABLE `resena`
  ADD PRIMARY KEY (`id_resena`),
  ADD KEY `fk_resena_usuario` (`id_usuario`),
  ADD KEY `idx_resena_pelicula` (`id_pelicula`);

--
-- Indices de la tabla `reservacion`
--
ALTER TABLE `reservacion`
  ADD PRIMARY KEY (`id_reservacion`),
  ADD KEY `fk_reservacion_usuario` (`id_usuario`),
  ADD KEY `fk_reservacion_asiento` (`id_asiento`),
  ADD KEY `idx_reservacion_funcion_asiento` (`id_funcion`,`id_asiento`);

--
-- Indices de la tabla `rol`
--
ALTER TABLE `rol`
  ADD PRIMARY KEY (`id_rol`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indices de la tabla `sala`
--
ALTER TABLE `sala`
  ADD PRIMARY KEY (`id_sala`),
  ADD UNIQUE KEY `id_cine` (`id_cine`,`nombre`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id_usuario`),
  ADD UNIQUE KEY `correo` (`correo`),
  ADD KEY `fk_usuario_rol` (`id_rol`),
  ADD KEY `idx_usuario_nombre` (`nombre`),
  ADD KEY `idx_usuario_estado` (`estado`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `asiento`
--
ALTER TABLE `asiento`
  MODIFY `id_asiento` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `boleto`
--
ALTER TABLE `boleto`
  MODIFY `id_boleto` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `carrito`
--
ALTER TABLE `carrito`
  MODIFY `id_carrito` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `cine`
--
ALTER TABLE `cine`
  MODIFY `id_cine` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `compra`
--
ALTER TABLE `compra`
  MODIFY `id_compra` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `detalle_carrito`
--
ALTER TABLE `detalle_carrito`
  MODIFY `id_detalle_carrito` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `funcion`
--
ALTER TABLE `funcion`
  MODIFY `id_funcion` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `genero`
--
ALTER TABLE `genero`
  MODIFY `id_genero` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `notificacion`
--
ALTER TABLE `notificacion`
  MODIFY `id_notificacion` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `pago`
--
ALTER TABLE `pago`
  MODIFY `id_pago` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `pelicula`
--
ALTER TABLE `pelicula`
  MODIFY `id_pelicula` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `promocion`
--
ALTER TABLE `promocion`
  MODIFY `id_promocion` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `resena`
--
ALTER TABLE `resena`
  MODIFY `id_resena` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `reservacion`
--
ALTER TABLE `reservacion`
  MODIFY `id_reservacion` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de la tabla `rol`
--
ALTER TABLE `rol`
  MODIFY `id_rol` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `sala`
--
ALTER TABLE `sala`
  MODIFY `id_sala` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `id_usuario` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `asiento`
--
ALTER TABLE `asiento`
  ADD CONSTRAINT `fk_asiento_sala` FOREIGN KEY (`id_sala`) REFERENCES `sala` (`id_sala`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `boleto`
--
ALTER TABLE `boleto`
  ADD CONSTRAINT `fk_boleto_asiento` FOREIGN KEY (`id_asiento`) REFERENCES `asiento` (`id_asiento`),
  ADD CONSTRAINT `fk_boleto_compra` FOREIGN KEY (`id_compra`) REFERENCES `compra` (`id_compra`),
  ADD CONSTRAINT `fk_boleto_funcion` FOREIGN KEY (`id_funcion`) REFERENCES `funcion` (`id_funcion`);

--
-- Filtros para la tabla `carrito`
--
ALTER TABLE `carrito`
  ADD CONSTRAINT `fk_carrito_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`);

--
-- Filtros para la tabla `compra`
--
ALTER TABLE `compra`
  ADD CONSTRAINT `fk_compra_promocion` FOREIGN KEY (`id_promocion`) REFERENCES `promocion` (`id_promocion`),
  ADD CONSTRAINT `fk_compra_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`);

--
-- Filtros para la tabla `detalle_carrito`
--
ALTER TABLE `detalle_carrito`
  ADD CONSTRAINT `fk_detalle_carrito_asiento` FOREIGN KEY (`id_asiento`) REFERENCES `asiento` (`id_asiento`),
  ADD CONSTRAINT `fk_detalle_carrito_carrito` FOREIGN KEY (`id_carrito`) REFERENCES `carrito` (`id_carrito`),
  ADD CONSTRAINT `fk_detalle_carrito_funcion` FOREIGN KEY (`id_funcion`) REFERENCES `funcion` (`id_funcion`);

--
-- Filtros para la tabla `funcion`
--
ALTER TABLE `funcion`
  ADD CONSTRAINT `fk_funcion_pelicula` FOREIGN KEY (`id_pelicula`) REFERENCES `pelicula` (`id_pelicula`),
  ADD CONSTRAINT `fk_funcion_sala` FOREIGN KEY (`id_sala`) REFERENCES `sala` (`id_sala`);

--
-- Filtros para la tabla `notificacion`
--
ALTER TABLE `notificacion`
  ADD CONSTRAINT `fk_notificacion_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`);

--
-- Filtros para la tabla `pago`
--
ALTER TABLE `pago`
  ADD CONSTRAINT `fk_pago_compra` FOREIGN KEY (`id_compra`) REFERENCES `compra` (`id_compra`);

--
-- Filtros para la tabla `pelicula_genero`
--
ALTER TABLE `pelicula_genero`
  ADD CONSTRAINT `fk_pelicula_genero_genero` FOREIGN KEY (`id_genero`) REFERENCES `genero` (`id_genero`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_pelicula_genero_pelicula` FOREIGN KEY (`id_pelicula`) REFERENCES `pelicula` (`id_pelicula`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `resena`
--
ALTER TABLE `resena`
  ADD CONSTRAINT `fk_resena_pelicula` FOREIGN KEY (`id_pelicula`) REFERENCES `pelicula` (`id_pelicula`),
  ADD CONSTRAINT `fk_resena_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`);

--
-- Filtros para la tabla `reservacion`
--
ALTER TABLE `reservacion`
  ADD CONSTRAINT `fk_reservacion_asiento` FOREIGN KEY (`id_asiento`) REFERENCES `asiento` (`id_asiento`),
  ADD CONSTRAINT `fk_reservacion_funcion` FOREIGN KEY (`id_funcion`) REFERENCES `funcion` (`id_funcion`),
  ADD CONSTRAINT `fk_reservacion_usuario` FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`);

--
-- Filtros para la tabla `sala`
--
ALTER TABLE `sala`
  ADD CONSTRAINT `fk_sala_cine` FOREIGN KEY (`id_cine`) REFERENCES `cine` (`id_cine`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD CONSTRAINT `fk_usuario_rol` FOREIGN KEY (`id_rol`) REFERENCES `rol` (`id_rol`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
