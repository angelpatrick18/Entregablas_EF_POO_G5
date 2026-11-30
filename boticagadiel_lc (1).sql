-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 29-11-2026 a las 17:11:12
-- Versión del servidor: 10.11.19-MariaDB
-- Versión de PHP: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `boticagadiel_lc`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente`
--

CREATE TABLE `cliente` (
  `dni` char(8) NOT NULL,
  `nombres` varchar(100) NOT NULL,
  `apellidos` varchar(120) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `direccion` varchar(250) DEFAULT NULL
) ;

--
-- Volcado de datos para la tabla `cliente`
--

INSERT INTO `cliente` (`dni`, `nombres`, `apellidos`, `telefono`, `direccion`) VALUES
('40123987', 'Pedro', 'Salazar Vega', '988654321', 'Av. Atahualpa 450'),
('45678912', 'Elena', 'Torres Díaz', '977123456', 'Jr. Amalia Puga 120');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `compra`
--

CREATE TABLE `compra` (
  `codigo` int(11) NOT NULL,
  `fecha` datetime NOT NULL DEFAULT current_timestamp(),
  `proveedor_ruc` char(11) NOT NULL,
  `total` decimal(12,2) NOT NULL
) ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_compra`
--

CREATE TABLE `detalle_compra` (
  `id` int(11) NOT NULL,
  `compra_codigo` int(11) NOT NULL,
  `medicamento_codigo` varchar(20) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `costo_unitario` decimal(12,2) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL
) ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_venta`
--

CREATE TABLE `detalle_venta` (
  `id` int(11) NOT NULL,
  `venta_codigo` int(11) NOT NULL,
  `medicamento_codigo` varchar(20) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_unitario` decimal(12,2) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL
) ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `horario`
--

CREATE TABLE `horario` (
  `id` int(11) NOT NULL,
  `trabajador_codigo` varchar(20) NOT NULL,
  `dia` varchar(12) NOT NULL,
  `hora_entrada` time NOT NULL,
  `hora_salida` time NOT NULL
) ;

--
-- Volcado de datos para la tabla `horario`
--

INSERT INTO `horario` (`id`, `trabajador_codigo`, `dia`, `hora_entrada`, `hora_salida`) VALUES
(1, 'TRB001', 'MONDAY', '08:00:00', '14:00:00'),
(2, 'TRB002', 'MONDAY', '14:00:00', '20:00:00'),
(3, 'TRB003', 'TUESDAY', '08:00:00', '16:00:00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `medicamento`
--

CREATE TABLE `medicamento` (
  `codigo` varchar(20) NOT NULL,
  `nombre` varchar(150) NOT NULL,
  `descripcion` varchar(250) DEFAULT NULL,
  `categoria` varchar(100) DEFAULT NULL,
  `precio` decimal(12,2) NOT NULL,
  `cantidad` int(11) NOT NULL DEFAULT 0,
  `fecha_vencimiento` date NOT NULL,
  `stock_minimo` int(11) NOT NULL DEFAULT 0
) ;

--
-- Volcado de datos para la tabla `medicamento`
--

INSERT INTO `medicamento` (`codigo`, `nombre`, `descripcion`, `categoria`, `precio`, `cantidad`, `fecha_vencimiento`, `stock_minimo`) VALUES
('MED001', 'Paracetamol 500 mg', 'Analgésico y antipirético', 'Analgésicos', 0.50, 200, '2028-06-30', 50),
('MED002', 'Ibuprofeno 400 mg', 'Antiinflamatorio', 'Analgésicos', 0.80, 120, '2028-03-15', 40),
('MED003', 'Amoxicilina 500 mg', 'Antibiótico', 'Antibióticos', 1.20, 8, '2027-12-01', 15),
('MED004', 'Loratadina 10 mg', 'Antialérgico', 'Antialérgicos', 0.70, 90, '2028-09-10', 30),
('MED005', 'Omeprazol 20 mg', 'Protector gástrico', 'Gastrointestinales', 0.90, 60, '2028-01-20', 25),
('MED006', 'Diclofenaco 50 mg', 'Antiinflamatorio no esteroideo', 'Analgésicos', 0.60, 150, '2028-05-12', 40),
('MED007', 'Naproxeno 550 mg', 'Analgésico y antiinflamatorio', 'Analgésicos', 0.90, 100, '2028-08-25', 30),
('MED008', 'Azitromicina 500 mg', 'Antibiótico macrólido', 'Antibióticos', 3.50, 45, '2028-02-18', 15),
('MED009', 'Ciprofloxacino 500 mg', 'Antibiótico quinolona', 'Antibióticos', 1.80, 60, '2027-11-30', 20),
('MED010', 'Cefalexina 500 mg', 'Antibiótico cefalosporina', 'Antibióticos', 1.10, 12, '2028-04-05', 20),
('MED011', 'Cetirizina 10 mg', 'Antialérgico', 'Antialérgicos', 0.50, 130, '2029-01-15', 30),
('MED012', 'Clorfenamina 4 mg', 'Antihistamínico', 'Antialérgicos', 0.20, 200, '2028-10-20', 50),
('MED013', 'Ranitidina 150 mg', 'Antiácido', 'Gastrointestinales', 0.40, 70, '2027-12-15', 25),
('MED014', 'Hioscina 10 mg', 'Antiespasmódico', 'Gastrointestinales', 0.70, 85, '2028-07-07', 25),
('MED015', 'Loperamida 2 mg', 'Antidiarreico', 'Gastrointestinales', 0.45, 9, '2028-03-03', 20),
('MED016', 'Metformina 850 mg', 'Antidiabético oral', 'Cardiometabólicos', 0.35, 180, '2028-09-30', 50),
('MED017', 'Losartán 50 mg', 'Antihipertensivo', 'Cardiometabólicos', 0.55, 140, '2029-02-28', 40),
('MED018', 'Enalapril 10 mg', 'Antihipertensivo', 'Cardiometabólicos', 0.30, 160, '2028-06-18', 40),
('MED019', 'Atorvastatina 20 mg', 'Reductor del colesterol', 'Cardiometabólicos', 1.00, 75, '2028-11-11', 25),
('MED020', 'Vitamina C 500 mg', 'Suplemento vitamínico', 'Vitaminas', 0.25, 300, '2029-03-31', 80),
('MED021', 'Complejo B', 'Suplemento vitamínico', 'Vitaminas', 0.40, 220, '2028-12-12', 60),
('MED022', 'Ácido fólico 5 mg', 'Suplemento vitamínico', 'Vitaminas', 0.15, 5, '2028-05-30', 20),
('MED023', 'Salbutamol inhalador', 'Broncodilatador', 'Respiratorios', 8.50, 25, '2028-01-10', 10),
('MED024', 'Ambroxol jarabe 120 ml', 'Mucolítico', 'Respiratorios', 6.80, 30, '2027-12-20', 10),
('MED025', 'Dexametasona 4 mg', 'Corticoide', 'Respiratorios', 0.80, 55, '2028-04-22', 20);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `movimiento_inventario`
--

CREATE TABLE `movimiento_inventario` (
  `id` int(11) NOT NULL,
  `fecha_hora` datetime NOT NULL DEFAULT current_timestamp(),
  `medicamento_codigo` varchar(20) NOT NULL,
  `nombre_medicamento` varchar(150) NOT NULL,
  `tipo` varchar(10) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `motivo` varchar(250) DEFAULT NULL
) ;

--
-- Volcado de datos para la tabla `movimiento_inventario`
--

INSERT INTO `movimiento_inventario` (`id`, `fecha_hora`, `medicamento_codigo`, `nombre_medicamento`, `tipo`, `cantidad`, `motivo`) VALUES
(1, '2026-11-27 16:40:02', 'MED001', 'Paracetamol 500 mg', 'ENTRADA', 200, 'Stock inicial'),
(2, '2026-11-27 16:40:02', 'MED002', 'Ibuprofeno 400 mg', 'ENTRADA', 120, 'Stock inicial'),
(3, '2026-11-27 16:40:02', 'MED003', 'Amoxicilina 500 mg', 'ENTRADA', 8, 'Stock inicial'),
(4, '2026-11-27 16:40:02', 'MED004', 'Loratadina 10 mg', 'ENTRADA', 90, 'Stock inicial'),
(5, '2026-11-27 16:40:02', 'MED005', 'Omeprazol 20 mg', 'ENTRADA', 60, 'Stock inicial'),
(6, '2026-11-27 16:40:02', 'MED006', 'Diclofenaco 50 mg', 'ENTRADA', 150, 'Stock inicial'),
(7, '2026-11-27 16:40:02', 'MED007', 'Naproxeno 550 mg', 'ENTRADA', 100, 'Stock inicial'),
(8, '2026-11-27 16:40:02', 'MED008', 'Azitromicina 500 mg', 'ENTRADA', 45, 'Stock inicial'),
(9, '2026-11-27 16:40:02', 'MED009', 'Ciprofloxacino 500 mg', 'ENTRADA', 60, 'Stock inicial'),
(10, '2026-11-27 16:40:02', 'MED010', 'Cefalexina 500 mg', 'ENTRADA', 12, 'Stock inicial'),
(11, '2026-11-27 16:40:02', 'MED011', 'Cetirizina 10 mg', 'ENTRADA', 130, 'Stock inicial'),
(12, '2026-11-27 16:40:02', 'MED012', 'Clorfenamina 4 mg', 'ENTRADA', 200, 'Stock inicial'),
(13, '2026-11-27 16:40:02', 'MED013', 'Ranitidina 150 mg', 'ENTRADA', 70, 'Stock inicial'),
(14, '2026-11-27 16:40:02', 'MED014', 'Hioscina 10 mg', 'ENTRADA', 85, 'Stock inicial'),
(15, '2026-11-27 16:40:02', 'MED015', 'Loperamida 2 mg', 'ENTRADA', 9, 'Stock inicial'),
(16, '2026-11-27 16:40:02', 'MED016', 'Metformina 850 mg', 'ENTRADA', 180, 'Stock inicial'),
(17, '2026-11-27 16:40:02', 'MED017', 'Losartán 50 mg', 'ENTRADA', 140, 'Stock inicial'),
(18, '2026-11-27 16:40:02', 'MED018', 'Enalapril 10 mg', 'ENTRADA', 160, 'Stock inicial'),
(19, '2026-11-27 16:40:02', 'MED019', 'Atorvastatina 20 mg', 'ENTRADA', 75, 'Stock inicial'),
(20, '2026-11-27 16:40:02', 'MED020', 'Vitamina C 500 mg', 'ENTRADA', 300, 'Stock inicial'),
(21, '2026-11-27 16:40:02', 'MED021', 'Complejo B', 'ENTRADA', 220, 'Stock inicial'),
(22, '2026-11-27 16:40:02', 'MED022', 'Ácido fólico 5 mg', 'ENTRADA', 5, 'Stock inicial'),
(23, '2026-11-27 16:40:02', 'MED023', 'Salbutamol inhalador', 'ENTRADA', 25, 'Stock inicial'),
(24, '2026-11-27 16:40:02', 'MED024', 'Ambroxol jarabe 120 ml', 'ENTRADA', 30, 'Stock inicial'),
(25, '2026-11-27 16:40:02', 'MED025', 'Dexametasona 4 mg', 'ENTRADA', 55, 'Stock inicial');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `proveedor`
--

CREATE TABLE `proveedor` (
  `ruc` char(11) NOT NULL,
  `razon_social` varchar(150) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `direccion` varchar(250) DEFAULT NULL
) ;

--
-- Volcado de datos para la tabla `proveedor`
--

INSERT INTO `proveedor` (`ruc`, `razon_social`, `telefono`, `direccion`) VALUES
('20498765432', 'Droguería Norte E.I.R.L.', '076-374747', 'Av. Perú 810'),
('20512345678', 'Distribuidora Andina S.A.C.', '076-363636', 'Jr. Del Comercio 250');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `trabajador`
--

CREATE TABLE `trabajador` (
  `codigo` varchar(20) NOT NULL,
  `nombres` varchar(100) NOT NULL,
  `apellidos` varchar(120) NOT NULL,
  `cargo` varchar(100) NOT NULL,
  `telefono` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `trabajador`
--

INSERT INTO `trabajador` (`codigo`, `nombres`, `apellidos`, `cargo`, `telefono`) VALUES
('TRB001', 'María', 'Quispe Rojas', 'Químico farmacéutico', '944111222'),
('TRB002', 'Luis', 'Vargas Díaz', 'Técnico en farmacia', '955333444'),
('TRB003', 'Carlos', 'Mendoza Ríos', 'Técnico en farmacia', '966555666');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `nombre_usuario` varchar(50) NOT NULL,
  `contrasena` varchar(255) NOT NULL,
  `rol` varchar(20) NOT NULL,
  `trabajador_codigo` varchar(20) NOT NULL
) ;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`nombre_usuario`, `contrasena`, `rol`, `trabajador_codigo`) VALUES
('admin', 'admin123', 'ADMINISTRADOR', 'TRB001'),
('vendedor', 'vend123', 'VENDEDOR', 'TRB002');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `venta`
--

CREATE TABLE `venta` (
  `codigo` int(11) NOT NULL,
  `fecha` datetime NOT NULL DEFAULT current_timestamp(),
  `vendedor_codigo` varchar(20) NOT NULL,
  `cliente_dni` char(8) DEFAULT NULL,
  `total` decimal(12,2) NOT NULL
) ;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cliente`
--
ALTER TABLE `cliente`
  ADD PRIMARY KEY (`dni`);

--
-- Indices de la tabla `compra`
--
ALTER TABLE `compra`
  ADD PRIMARY KEY (`codigo`),
  ADD KEY `FK_compra_proveedor` (`proveedor_ruc`),
  ADD KEY `IX_compra_fecha` (`fecha`);

--
-- Indices de la tabla `detalle_compra`
--
ALTER TABLE `detalle_compra`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK_detalle_compra_compra` (`compra_codigo`),
  ADD KEY `FK_detalle_compra_medicamento_codigo` (`medicamento_codigo`);

--
-- Indices de la tabla `detalle_venta`
--
ALTER TABLE `detalle_venta`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK_detalle_venta_venta` (`venta_codigo`),
  ADD KEY `FK_detalle_venta_medicamento_codigo` (`medicamento_codigo`);

--
-- Indices de la tabla `horario`
--
ALTER TABLE `horario`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK_horario_trabajador` (`trabajador_codigo`);

--
-- Indices de la tabla `medicamento`
--
ALTER TABLE `medicamento`
  ADD PRIMARY KEY (`codigo`);

--
-- Indices de la tabla `movimiento_inventario`
--
ALTER TABLE `movimiento_inventario`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IX_movimiento_medicamento_fecha` (`medicamento_codigo`,`fecha_hora` DESC);

--
-- Indices de la tabla `proveedor`
--
ALTER TABLE `proveedor`
  ADD PRIMARY KEY (`ruc`);

--
-- Indices de la tabla `trabajador`
--
ALTER TABLE `trabajador`
  ADD PRIMARY KEY (`codigo`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`nombre_usuario`),
  ADD KEY `FK_usuario_trabajador` (`trabajador_codigo`);

--
-- Indices de la tabla `venta`
--
ALTER TABLE `venta`
  ADD PRIMARY KEY (`codigo`),
  ADD KEY `FK_venta_trabajador` (`vendedor_codigo`),
  ADD KEY `FK_venta_cliente` (`cliente_dni`),
  ADD KEY `IX_venta_fecha` (`fecha`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `compra`
--
ALTER TABLE `compra`
  MODIFY `codigo` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `detalle_compra`
--
ALTER TABLE `detalle_compra`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `detalle_venta`
--
ALTER TABLE `detalle_venta`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `horario`
--
ALTER TABLE `horario`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `movimiento_inventario`
--
ALTER TABLE `movimiento_inventario`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `venta`
--
ALTER TABLE `venta`
  MODIFY `codigo` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `compra`
--
ALTER TABLE `compra`
  ADD CONSTRAINT `FK_compra_proveedor` FOREIGN KEY (`proveedor_ruc`) REFERENCES `proveedor` (`ruc`);

--
-- Filtros para la tabla `detalle_compra`
--
ALTER TABLE `detalle_compra`
  ADD CONSTRAINT `FK_detalle_compra_compra` FOREIGN KEY (`compra_codigo`) REFERENCES `compra` (`codigo`),
  ADD CONSTRAINT `FK_detalle_compra_medicamento_codigo` FOREIGN KEY (`medicamento_codigo`) REFERENCES `medicamento` (`codigo`);

--
-- Filtros para la tabla `detalle_venta`
--
ALTER TABLE `detalle_venta`
  ADD CONSTRAINT `FK_detalle_venta_medicamento_codigo` FOREIGN KEY (`medicamento_codigo`) REFERENCES `medicamento` (`codigo`),
  ADD CONSTRAINT `FK_detalle_venta_venta` FOREIGN KEY (`venta_codigo`) REFERENCES `venta` (`codigo`);

--
-- Filtros para la tabla `horario`
--
ALTER TABLE `horario`
  ADD CONSTRAINT `FK_horario_trabajador` FOREIGN KEY (`trabajador_codigo`) REFERENCES `trabajador` (`codigo`);

--
-- Filtros para la tabla `movimiento_inventario`
--
ALTER TABLE `movimiento_inventario`
  ADD CONSTRAINT `FK_movimiento_medicamento_codigo` FOREIGN KEY (`medicamento_codigo`) REFERENCES `medicamento` (`codigo`);

--
-- Filtros para la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD CONSTRAINT `FK_usuario_trabajador` FOREIGN KEY (`trabajador_codigo`) REFERENCES `trabajador` (`codigo`);

--
-- Filtros para la tabla `venta`
--
ALTER TABLE `venta`
  ADD CONSTRAINT `FK_venta_cliente` FOREIGN KEY (`cliente_dni`) REFERENCES `cliente` (`dni`),
  ADD CONSTRAINT `FK_venta_trabajador` FOREIGN KEY (`vendedor_codigo`) REFERENCES `trabajador` (`codigo`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
