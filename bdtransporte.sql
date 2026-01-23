-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3307
-- Tiempo de generación: 22-12-2025 a las 22:42:24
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
-- Base de datos: `bdtransporte`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `asignacionruta`
--

CREATE TABLE `asignacionruta` (
  `IdAsignacion` int(11) NOT NULL,
  `IdVehiculo` int(11) NOT NULL,
  `IdConductor` int(11) NOT NULL,
  `IdRuta` int(11) NOT NULL,
  `Fecha` date NOT NULL,
  `Turno` enum('Mañana','Tarde','Noche') NOT NULL,
  `Estado` varchar(20) DEFAULT 'Activo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `asignacionruta`
--

INSERT INTO `asignacionruta` (`IdAsignacion`, `IdVehiculo`, `IdConductor`, `IdRuta`, `Fecha`, `Turno`, `Estado`) VALUES
(1, 1, 1, 1, '2025-10-24', 'Noche', 'Activo'),
(2, 2, 2, 2, '2025-10-24', 'Tarde', 'Activo'),
(3, 3, 3, 3, '2025-10-24', 'Noche', 'Activo'),
(4, 1, 1, 2, '2025-10-25', 'Mañana', 'Activo'),
(5, 2, 2, 3, '2025-10-25', 'Tarde', 'Activo'),
(6, 2, 2, 2, '2025-10-07', 'Tarde', 'Activo'),
(7, 1, 1, 1, '2025-10-28', 'Mañana', 'Activo');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `conductor`
--

CREATE TABLE `conductor` (
  `IdConductor` int(11) NOT NULL,
  `IdUsuario` int(11) DEFAULT NULL,
  `Nombre` varchar(100) DEFAULT NULL,
  `DNI` char(8) DEFAULT NULL,
  `Licencia` varchar(15) DEFAULT NULL,
  `Telefono` varchar(15) DEFAULT NULL,
  `Estado` varchar(20) DEFAULT 'Activo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `conductor`
--

INSERT INTO `conductor` (`IdConductor`, `IdUsuario`, `Nombre`, `DNI`, `Licencia`, `Telefono`, `Estado`) VALUES
(1, 1, 'Ramon Pérez', '12345678', 'A1', '987654321', 'Activo'),
(2, 2, 'Carlos Ramos', '87654321', 'A2', '912345678', 'Activo'),
(3, 3, 'Luis García', '11223344', 'A3', '999888777', 'Activo'),
(4, 2, 'yan', '76749293', 'HAGD', '906783546', 'Activo'),
(5, 4, 'YAN', '76749293', 'B987478', '976546434', 'Inactivo'),
(6, 7, 'daniel', '76749293', 'B987475', '976546433', 'Inactivo'),
(7, 1, 'TEST-1073233710328500', '20581448', 'LIC56789678908', '95210611', 'Activo'),
(8, 1, 'TEST-1073234041543999', '53040593', 'LIC56789678908', '91146049', 'Activo'),
(10, 1, 'TEST-1073234088696700', '61658234', 'LIC56789678908', '94231322', 'Activo'),
(11, 1, 'TEST-1073234115537100', '69713433', 'LIC56789678908', '912345678', 'Suspendido'),
(12, 1, 'TEST-1073379972515400', '22176861', 'LIC56789678908', '94081513', 'Activo'),
(13, 1, 'TEST-1073380272584999', '71906414', 'LIC56789678908', '94096968', 'Activo'),
(15, 1, 'TEST-1073380307356000', '92798909', 'LIC56789678908', '96037537', 'Activo'),
(16, 1, 'TEST-1073380325510500', '94601691', 'LIC56789678908', '912345678', 'Suspendido');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `horarioconductor`
--

CREATE TABLE `horarioconductor` (
  `IdHorario` int(11) NOT NULL,
  `IdConductor` int(11) NOT NULL,
  `Fecha` date NOT NULL,
  `HoraEntrada` time NOT NULL,
  `HoraSalida` time NOT NULL,
  `Turno` enum('Mañana','Tarde','Noche') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `horarioconductor`
--

INSERT INTO `horarioconductor` (`IdHorario`, `IdConductor`, `Fecha`, `HoraEntrada`, `HoraSalida`, `Turno`) VALUES
(1, 1, '2025-10-25', '05:30:00', '13:30:00', 'Mañana'),
(2, 2, '2025-10-25', '13:30:00', '21:30:00', 'Tarde'),
(3, 3, '2025-10-25', '21:30:00', '05:30:00', 'Noche');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `incidencia`
--

CREATE TABLE `incidencia` (
  `IdIncidencia` int(11) NOT NULL,
  `IdVehiculo` int(11) DEFAULT NULL,
  `IdConductor` int(11) DEFAULT NULL,
  `Fecha` date DEFAULT NULL,
  `Tipo` varchar(50) DEFAULT NULL,
  `Descripcion` varchar(200) DEFAULT NULL,
  `Estado` varchar(20) DEFAULT 'Pendiente'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mantenimiento`
--

CREATE TABLE `mantenimiento` (
  `IdMantenimiento` int(11) NOT NULL,
  `IdVehiculo` int(11) NOT NULL,
  `Fecha` date NOT NULL,
  `Tipo` varchar(50) NOT NULL,
  `Descripcion` varchar(255) NOT NULL,
  `Costo` decimal(10,2) NOT NULL,
  `Estado` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `mantenimiento`
--

INSERT INTO `mantenimiento` (`IdMantenimiento`, `IdVehiculo`, `Fecha`, `Tipo`, `Descripcion`, `Costo`, `Estado`) VALUES
(1, 1, '2025-01-10', 'PRUEBA-MANUAL', 'Prueba directa', 100.00, 'Pendiente'),
(2, 1, '2025-12-03', 'TEST-909282328052100', 'Mantenimiento de prueba', 200.00, 'Finalizado'),
(3, 1, '2025-12-03', 'TEST-909282632257100', 'Mantenimiento de prueba', 120.00, 'Pendiente'),
(4, 1, '2025-12-03', 'TEST-909282649769900', 'Mantenimiento de prueba', 120.00, 'Pendiente'),
(5, 1, '2025-12-03', 'TEST-909282668386900', 'Mantenimiento de prueba', 120.00, 'Pendiente'),
(7, 1, '2025-12-03', 'TEST-909282707537200', 'Mantenimiento de prueba', 120.00, 'Pendiente'),
(8, 1, '2025-12-04', 'TEST-1072642646103699', 'Mantenimiento de prueba', 200.00, 'Finalizado'),
(9, 1, '2025-12-04', 'TEST-1072643116663400', 'Mantenimiento de prueba', 120.00, 'Pendiente'),
(10, 1, '2025-12-04', 'TEST-1072643140568000', 'Mantenimiento de prueba', 120.00, 'Pendiente'),
(11, 1, '2025-12-04', 'TEST-1072643168426299', 'Mantenimiento de prueba', 120.00, 'Pendiente'),
(13, 1, '2025-12-04', 'TEST-1072643232296400', 'Mantenimiento de prueba', 120.00, 'Pendiente'),
(14, 1, '2025-12-04', 'TEST-1072973640791300', 'Mantenimiento de prueba', 200.00, 'Finalizado'),
(15, 1, '2025-12-04', 'TEST-1072974037151899', 'Mantenimiento de prueba', 120.00, 'Pendiente'),
(16, 1, '2025-12-04', 'TEST-1072974057158000', 'Mantenimiento de prueba', 120.00, 'Pendiente'),
(17, 1, '2025-12-04', 'TEST-1072974079844700', 'Mantenimiento de prueba', 120.00, 'Pendiente'),
(19, 1, '2025-12-04', 'TEST-1072974131345799', 'Mantenimiento de prueba', 120.00, 'Pendiente'),
(20, 1, '2025-12-04', 'TEST-1073327734107400', 'Mantenimiento de prueba', 200.00, 'Finalizado'),
(21, 1, '2025-12-04', 'TEST-1073328100617900', 'Mantenimiento de prueba', 120.00, 'Pendiente'),
(22, 1, '2025-12-04', 'TEST-1073328123357100', 'Mantenimiento de prueba', 120.00, 'Pendiente'),
(23, 1, '2025-12-04', 'TEST-1073328145462099', 'Mantenimiento de prueba', 120.00, 'Pendiente'),
(25, 1, '2025-12-04', 'TEST-1073328182943100', 'Mantenimiento de prueba', 120.00, 'Pendiente');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `movimientofinanciero`
--

CREATE TABLE `movimientofinanciero` (
  `IdMovimiento` int(11) NOT NULL,
  `Fecha` date DEFAULT NULL,
  `Tipo` varchar(10) DEFAULT NULL CHECK (`Tipo` in ('Ingreso','Egreso')),
  `Monto` decimal(10,2) DEFAULT NULL,
  `Descripcion` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `movimientofinanciero`
--

INSERT INTO `movimientofinanciero` (`IdMovimiento`, `Fecha`, `Tipo`, `Monto`, `Descripcion`) VALUES
(1, '2025-10-25', 'Ingreso', 1500.00, 'Depósito por venta de productos'),
(2, '2025-10-25', 'Egreso', 500.00, 'Pago de servicios básicos'),
(3, '2025-10-24', 'Ingreso', 2500.00, 'Cobro de cliente corporativo'),
(4, '2025-10-23', 'Egreso', 1200.00, 'Compra de materiales de oficina'),
(5, '2025-10-27', 'EGRESO', 1500.00, 'Nuevos vehiculos'),
(6, '2025-10-27', 'EGRESO', 400.00, 'Pagos del mes');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `registroasistencia`
--

CREATE TABLE `registroasistencia` (
  `IdAsistencia` int(11) NOT NULL,
  `IdConductor` int(11) NOT NULL,
  `Fecha` date NOT NULL,
  `HoraEntrada` time DEFAULT NULL,
  `HoraSalida` time DEFAULT NULL,
  `EstadoAsistencia` enum('Presente','Tarde','Falta') NOT NULL,
  `Observacion` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `registroasistencia`
--

INSERT INTO `registroasistencia` (`IdAsistencia`, `IdConductor`, `Fecha`, `HoraEntrada`, `HoraSalida`, `EstadoAsistencia`, `Observacion`) VALUES
(1, 1, '2025-10-25', '05:30:00', '13:30:00', 'Presente', 'Llegó a tiempo y completó su turno sin incidentes'),
(2, 2, '2025-10-25', '06:10:00', '14:10:00', 'Tarde', 'Ingresó 10 minutos tarde por tráfico intenso'),
(3, 3, '2025-10-25', NULL, NULL, 'Falta', 'No se presentó al turno de la mañana'),
(5, 1, '2025-10-25', '05:30:00', '13:30:00', 'Presente', 'Llegó a Tarde y completó su turno sin incidentes'),
(18, 1, '2025-10-26', '01:59:00', '14:59:00', 'Falta', 'xd'),
(19, 2, '2025-10-27', '05:30:00', '13:30:00', 'Falta', 'temprano'),
(20, 2, '2025-11-19', '05:09:00', '05:58:00', 'Presente', '');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ruta`
--

CREATE TABLE `ruta` (
  `IdRuta` int(11) NOT NULL,
  `NombreRuta` varchar(50) NOT NULL,
  `Origen` varchar(100) NOT NULL,
  `Destino` varchar(100) NOT NULL,
  `Paraderos` text DEFAULT NULL,
  `Distancia` decimal(10,2) DEFAULT NULL,
  `DuracionEstimada` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ruta`
--

INSERT INTO `ruta` (`IdRuta`, `NombreRuta`, `Origen`, `Destino`, `Paraderos`, `Distancia`, `DuracionEstimada`) VALUES
(1, 'Ruta 01 - SJL a Miraflores', 'San Juan de Lurigancho', 'Miraflores', 'San Carlos, Acho, Abancay, Angamos, Ricardo Palma', 18.50, '01:10:00'),
(2, 'Ruta 02 - Comas a La Molina', 'Comas', 'La Molina', 'Túpac Amaru, Caquetá, Javier Prado, La Fontana', 21.80, '01:30:00'),
(3, 'Ruta 03 - Villa El Salvador a San Isidro', 'Villa El Salvador', 'San Isidro', 'Parque Industrial, Atocongo, Benavides, Canaval y Moreyra', 23.20, '01:40:00'),
(5, 'Ruta 04', 'SJL', 'Los Olivos', 'San Carlos, Los Jardines, Acho, Pilas', 12.00, '02:00:00');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `IdUsuario` int(11) NOT NULL,
  `Correo` varchar(100) NOT NULL,
  `Clave` varchar(100) NOT NULL,
  `Rol` enum('Administrador','Conductor') NOT NULL,
  `Estado` varchar(20) DEFAULT 'Activo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`IdUsuario`, `Correo`, `Clave`, `Rol`, `Estado`) VALUES
(1, 'admin@transporte.com', 'a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3', 'Administrador', 'Activo'),
(2, 'naty@transporte.com', 'a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3', 'Conductor', 'Activo'),
(3, 'maria@transporte.com', 'a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3', 'Conductor', 'Activo'),
(4, 'conductor@transporte.com', 'a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3', 'Conductor', 'Activo'),
(5, 'nayeli@transporte.com', 'a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3', 'Conductor', 'Activo'),
(6, 'sofia@transporte.com', 'a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3', 'Conductor', 'Activo'),
(7, 'daniel@gmail.com', 'a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3', 'Conductor', 'Activo'),
(11, 'test1072674948213200@example.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'Conductor', 'Activo'),
(12, 'test1072674975837000@example.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'Conductor', 'Activo'),
(13, 'test1072675000094600@example.com', '49dc52e6bf2abe5ef6e2bb5b0f1ee2d765b922ae6cc8b95d39dc06c21c848f8c', 'Administrador', 'Inactivo'),
(14, 'test1072675042557100@example.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'Conductor', 'Activo'),
(15, 'test1072675064343800@example.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'Conductor', 'Activo'),
(17, 'test1072878432678600@example.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'Conductor', 'Activo'),
(18, 'test1072878456106500@example.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'Conductor', 'Activo'),
(19, 'test1072878477973100@example.com', '49dc52e6bf2abe5ef6e2bb5b0f1ee2d765b922ae6cc8b95d39dc06c21c848f8c', 'Administrador', 'Inactivo'),
(20, 'test1072878501640100@example.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'Conductor', 'Activo'),
(21, 'test1072878518287400@example.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'Conductor', 'Activo'),
(23, 'test1073450781175700@example.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'Conductor', 'Activo'),
(24, 'test1073450800487099@example.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'Conductor', 'Activo'),
(25, 'test1073450816923300@example.com', '49dc52e6bf2abe5ef6e2bb5b0f1ee2d765b922ae6cc8b95d39dc06c21c848f8c', 'Administrador', 'Inactivo'),
(26, 'test1073450842308900@example.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'Conductor', 'Activo'),
(27, 'test1073450861238900@example.com', '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92', 'Conductor', 'Activo');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vehiculo`
--

CREATE TABLE `vehiculo` (
  `IdVehiculo` int(11) NOT NULL,
  `Placa` varchar(10) NOT NULL,
  `Marca` varchar(50) DEFAULT NULL,
  `Modelo` varchar(50) DEFAULT NULL,
  `Año` int(11) DEFAULT NULL,
  `Estado` varchar(20) DEFAULT 'Activo'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `vehiculo`
--

INSERT INTO `vehiculo` (`IdVehiculo`, `Placa`, `Marca`, `Modelo`, `Año`, `Estado`) VALUES
(1, 'ABC-123', 'Toyota', 'Corolla', 2018, 'En mantenimiento'),
(2, 'BCD-456', 'Honda', 'Civic', 2021, 'En mantenimiento'),
(3, 'CDE-789', 'Nissan', 'Versa', 2019, 'Disponible'),
(4, 'DEF-101', 'Hyundai', 'Tucson', 2022, 'Ocupado'),
(5, 'EFG-202', 'Kia', 'Rio', 2022, 'Disponible'),
(6, 'ABC-124', 'HONDA', 'Corolla', 2020, 'Ocupado'),
(11, '1233', 'NI', 'RTT', 2023, 'Ocupado'),
(14, '12335', 'NI', 'RTT', 4000, 'Disponible'),
(18, '12336', 'NI', 'RTTT', 2032, 'Disponible'),
(22, 'TEST-999', 'Toyota', 'Yaris', 2024, 'Activo');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `asignacionruta`
--
ALTER TABLE `asignacionruta`
  ADD PRIMARY KEY (`IdAsignacion`),
  ADD KEY `IdVehiculo` (`IdVehiculo`),
  ADD KEY `IdConductor` (`IdConductor`),
  ADD KEY `IdRuta` (`IdRuta`);

--
-- Indices de la tabla `conductor`
--
ALTER TABLE `conductor`
  ADD PRIMARY KEY (`IdConductor`),
  ADD KEY `IdUsuario` (`IdUsuario`);

--
-- Indices de la tabla `horarioconductor`
--
ALTER TABLE `horarioconductor`
  ADD PRIMARY KEY (`IdHorario`),
  ADD KEY `IdConductor` (`IdConductor`);

--
-- Indices de la tabla `incidencia`
--
ALTER TABLE `incidencia`
  ADD PRIMARY KEY (`IdIncidencia`),
  ADD KEY `IdVehiculo` (`IdVehiculo`),
  ADD KEY `IdConductor` (`IdConductor`);

--
-- Indices de la tabla `mantenimiento`
--
ALTER TABLE `mantenimiento`
  ADD PRIMARY KEY (`IdMantenimiento`),
  ADD KEY `fk_mantenimiento_vehiculo` (`IdVehiculo`);

--
-- Indices de la tabla `movimientofinanciero`
--
ALTER TABLE `movimientofinanciero`
  ADD PRIMARY KEY (`IdMovimiento`);

--
-- Indices de la tabla `registroasistencia`
--
ALTER TABLE `registroasistencia`
  ADD PRIMARY KEY (`IdAsistencia`),
  ADD KEY `IdConductor` (`IdConductor`);

--
-- Indices de la tabla `ruta`
--
ALTER TABLE `ruta`
  ADD PRIMARY KEY (`IdRuta`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`IdUsuario`),
  ADD UNIQUE KEY `Correo` (`Correo`);

--
-- Indices de la tabla `vehiculo`
--
ALTER TABLE `vehiculo`
  ADD PRIMARY KEY (`IdVehiculo`),
  ADD UNIQUE KEY `Placa` (`Placa`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `asignacionruta`
--
ALTER TABLE `asignacionruta`
  MODIFY `IdAsignacion` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT de la tabla `conductor`
--
ALTER TABLE `conductor`
  MODIFY `IdConductor` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT de la tabla `horarioconductor`
--
ALTER TABLE `horarioconductor`
  MODIFY `IdHorario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `incidencia`
--
ALTER TABLE `incidencia`
  MODIFY `IdIncidencia` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `mantenimiento`
--
ALTER TABLE `mantenimiento`
  MODIFY `IdMantenimiento` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT de la tabla `movimientofinanciero`
--
ALTER TABLE `movimientofinanciero`
  MODIFY `IdMovimiento` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `registroasistencia`
--
ALTER TABLE `registroasistencia`
  MODIFY `IdAsistencia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT de la tabla `ruta`
--
ALTER TABLE `ruta`
  MODIFY `IdRuta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `IdUsuario` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT de la tabla `vehiculo`
--
ALTER TABLE `vehiculo`
  MODIFY `IdVehiculo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `asignacionruta`
--
ALTER TABLE `asignacionruta`
  ADD CONSTRAINT `asignacionruta_ibfk_1` FOREIGN KEY (`IdVehiculo`) REFERENCES `vehiculo` (`IdVehiculo`),
  ADD CONSTRAINT `asignacionruta_ibfk_2` FOREIGN KEY (`IdConductor`) REFERENCES `conductor` (`IdConductor`),
  ADD CONSTRAINT `asignacionruta_ibfk_3` FOREIGN KEY (`IdRuta`) REFERENCES `ruta` (`IdRuta`);

--
-- Filtros para la tabla `conductor`
--
ALTER TABLE `conductor`
  ADD CONSTRAINT `conductor_ibfk_1` FOREIGN KEY (`IdUsuario`) REFERENCES `usuario` (`IdUsuario`);

--
-- Filtros para la tabla `horarioconductor`
--
ALTER TABLE `horarioconductor`
  ADD CONSTRAINT `horarioconductor_ibfk_1` FOREIGN KEY (`IdConductor`) REFERENCES `conductor` (`IdConductor`);

--
-- Filtros para la tabla `incidencia`
--
ALTER TABLE `incidencia`
  ADD CONSTRAINT `incidencia_ibfk_1` FOREIGN KEY (`IdVehiculo`) REFERENCES `vehiculo` (`IdVehiculo`),
  ADD CONSTRAINT `incidencia_ibfk_2` FOREIGN KEY (`IdConductor`) REFERENCES `conductor` (`IdConductor`);

--
-- Filtros para la tabla `mantenimiento`
--
ALTER TABLE `mantenimiento`
  ADD CONSTRAINT `fk_mantenimiento_vehiculo` FOREIGN KEY (`IdVehiculo`) REFERENCES `vehiculo` (`IdVehiculo`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `registroasistencia`
--
ALTER TABLE `registroasistencia`
  ADD CONSTRAINT `registroasistencia_ibfk_1` FOREIGN KEY (`IdConductor`) REFERENCES `conductor` (`IdConductor`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
