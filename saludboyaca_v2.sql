SET FOREIGN_KEY_CHECKS = 0;
SET time_zone = "+00:00";
/*!40101 SET NAMES utf8mb4 */;

DROP TABLE IF EXISTS `citas`;
DROP TABLE IF EXISTS `otp_tokens`;
DROP TABLE IF EXISTS `horarios`;
DROP TABLE IF EXISTS `log_accesos`;
DROP TABLE IF EXISTS `pacientes`;
DROP TABLE IF EXISTS `usuarios`;
DROP TABLE IF EXISTS `especialidades`;

CREATE TABLE `especialidades` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre` varchar(80) NOT NULL,
  `descripcion` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombres` varchar(80) NOT NULL,
  `apellidos` varchar(80) NOT NULL,
  `documento` varchar(20) NOT NULL,
  `email` varchar(100) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `rol` enum('MEDICO','RECEPCIONISTA','ENFERMERO') NOT NULL,
  `especialidad` varchar(80) DEFAULT NULL,
  `lang_preferido` varchar(5) DEFAULT 'es',
  `activo` tinyint(1) DEFAULT 1,
  PRIMARY KEY (`id`),
  UNIQUE KEY `documento` (`documento`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `pacientes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombres` varchar(80) NOT NULL,
  `apellidos` varchar(80) NOT NULL,
  `documento` varchar(20) NOT NULL,
  `fecha_nacimiento` date NOT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `eps` varchar(80) NOT NULL,
  `vereda_barrio` varchar(80) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `documento` (`documento`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `horarios` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_medico` int(11) NOT NULL,
  `dia_semana` tinyint(4) NOT NULL,
  `hora_inicio` time NOT NULL,
  `hora_fin` time NOT NULL,
  `max_citas` int(11) DEFAULT 10,
  PRIMARY KEY (`id`),
  KEY `id_medico` (`id_medico`),
  CONSTRAINT `horarios_ibfk_1` FOREIGN KEY (`id_medico`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `log_accesos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_usuario` int(11) DEFAULT NULL,
  `username` varchar(50) DEFAULT NULL,
  `accion` varchar(50) NOT NULL,
  `ip` varchar(45) DEFAULT NULL,
  `resultado` enum('EXITO','FALLO') NOT NULL,
  `fecha` datetime NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `otp_tokens` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_usuario` int(11) NOT NULL,
  `codigo` varchar(6) NOT NULL,
  `fecha_gen` datetime NULL,
  `expira_en` datetime NOT NULL,
  `usado` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `id_usuario` (`id_usuario`),
  CONSTRAINT `otp_tokens_ibfk_1` FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE `citas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `id_paciente` int(11) NOT NULL,
  `id_medico` int(11) NOT NULL,
  `id_especialidad` int(11) NOT NULL,
  `fecha_cita` date NOT NULL,
  `hora_cita` time NOT NULL,
  `motivo` varchar(300) DEFAULT NULL,
  `estado` enum('PROGRAMADA','CONFIRMADA','ATENDIDA','CANCELADA') DEFAULT 'PROGRAMADA',
  `observaciones` varchar(500) DEFAULT NULL,
  `fecha_registro` datetime NULL,
  `id_registrado_por` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `id_paciente` (`id_paciente`),
  KEY `id_medico` (`id_medico`),
  KEY `id_especialidad` (`id_especialidad`),
  CONSTRAINT `citas_ibfk_1` FOREIGN KEY (`id_paciente`) REFERENCES `pacientes` (`id`),
  CONSTRAINT `citas_ibfk_2` FOREIGN KEY (`id_medico`) REFERENCES `usuarios` (`id`),
  CONSTRAINT `citas_ibfk_3` FOREIGN KEY (`id_especialidad`) REFERENCES `especialidades` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `especialidades` (`id`, `nombre`, `descripcion`) VALUES
(1, 'Medicina General', 'Atención primaria y consulta general'),
(2, 'Odontología', 'Salud oral y procedimientos dentales'),
(3, 'Pediatría', 'Atención médica para menores de 18 años'),
(4, 'Ginecología', 'Salud femenina y control prenatal'),
(5, 'Optometría', 'Salud visual y prescripción de lentes');

INSERT INTO `usuarios` (`id`, `nombres`, `apellidos`, `documento`, `email`, `username`, `password`, `rol`, `especialidad`, `lang_preferido`, `activo`) VALUES
(1, 'Carlos Ernesto', 'Pedraza Rondón', '1052345678', 'saludboyaca1@gmail.com', 'cpedraza', '123admin', 'MEDICO', 'Medicina General', 'es', 1),
(2, 'Ana Lucía', 'Morales Vargas', '1052345679', 'saludboyaca1+medico@gmail.com', 'amorales', 'admin123', 'MEDICO', 'Pediatría', 'es', 1),
(3, 'María Eugenia', 'Suárez Cely', '1052345680', 'saludboyaca1+enfermero@gmail.com', 'msuarez', 'admin123', 'ENFERMERO', NULL, 'es', 1),
(4, 'Jorge Hernando', 'Báez Morales', '1052345681', 'saludboyaca1+recepcion@gmail.com', 'jbaez', 'admin123', 'RECEPCIONISTA', NULL, 'es', 1);

INSERT INTO `pacientes` (`id`, `nombres`, `apellidos`, `documento`, `fecha_nacimiento`, `telefono`, `email`, `eps`, `vereda_barrio`) VALUES
(1, 'Luz Marina', 'Rodríguez Pineda', '1052111001', '1985-03-14', '3101234567', 'lrodriguez@gmail.com', 'Salud Total', 'Barrio Centro'),
(2, 'Pedro Antonio', 'Cárdenas Ruiz', '1052111002', '1978-07-22', '3209876543', 'pcardenas@hotmail.com', 'Compensar', 'Vereda Palermo'),
(3, 'Sandra Milena', 'Torres Gómez', '1052111003', '1995-11-05', '3154567890', 'storres@gmail.com', 'Nueva EPS', 'Barrio Ricaurte'),
(4, 'Luis Felipe', 'Ospina Martínez', '1052111004', '1960-01-30', '3112345678', NULL, 'Medimás', 'Vereda El Lago'),
(5, 'Claudia Ximena', 'Herrera Suárez', '1052111005', '2001-08-18', '3187654321', 'cherrera@gmail.com', 'Sura', 'Barrio Bolívar'),
(6, 'Yesid Armando', 'Amaya Canaria', '1002461943', '2000-05-17', '3102198322', 'y.amaya0517@gmail.com', 'Nueva EPS', 'San José');

INSERT INTO `horarios` (`id`, `id_medico`, `dia_semana`, `hora_inicio`, `hora_fin`, `max_citas`) VALUES
(1, 1, 1, '07:00:00', '12:00:00', 10),
(2, 1, 2, '07:00:00', '12:00:00', 10),
(3, 1, 3, '07:00:00', '12:00:00', 10),
(4, 1, 4, '07:00:00', '12:00:00', 10),
(5, 1, 5, '07:00:00', '12:00:00', 10),
(6, 2, 1, '13:00:00', '18:00:00', 8),
(7, 2, 2, '13:00:00', '18:00:00', 8),
(8, 2, 3, '13:00:00', '18:00:00', 8),
(9, 2, 4, '13:00:00', '18:00:00', 8),
(10, 2, 5, '13:00:00', '18:00:00', 8);

INSERT INTO `citas` (`id`, `id_paciente`, `id_medico`, `id_especialidad`, `fecha_cita`, `hora_cita`, `motivo`, `estado`, `observaciones`, `fecha_registro`, `id_registrado_por`) VALUES
(1, 1, 1, 1, '2026-04-27', '08:00:00', 'Control tensión arterial', 'PROGRAMADA', NULL, '2026-04-27 17:24:03', 4),
(2, 2, 1, 1, '2026-04-27', '09:00:00', 'Consulta gripa y tos', 'ATENDIDA', NULL, '2026-04-27 17:24:03', 4),
(3, 3, 2, 3, '2026-04-28', '14:00:00', 'Control crecimiento niño', 'PROGRAMADA', NULL, '2026-04-27 17:24:03', 4),
(4, 4, 1, 1, '2026-04-29', '10:00:00', 'Dolor de cabeza frecuente', 'PROGRAMADA', NULL, '2026-04-27 17:24:03', 4),
(6, 5, 2, 4, '2026-05-02', '10:30:00', 'dolor bajo', 'PROGRAMADA', NULL, '2026-05-01 15:07:49', 1),
(7, 6, 1, 5, '2026-05-04', '14:00:00', 'verificar el aumento de las gafas', 'PROGRAMADA', NULL, '2026-05-02 14:29:33', 1);

INSERT INTO `log_accesos` (`id`, `id_usuario`, `username`, `accion`, `ip`, `resultado`, `fecha`) VALUES
(1, NULL, 'cpedraza', 'LOGIN_OTP_ENVIADO', '0:0:0:0:0:0:0:1', 'EXITO', '2026-05-01 21:35:40'),
(2, NULL, 'jbaez', 'LOGIN_OTP_ENVIADO', '0:0:0:0:0:0:0:1', 'EXITO', '2026-05-01 21:41:03'),
(3, NULL, 'cpedraza', 'LOGIN_OTP_ENVIADO', '0:0:0:0:0:0:0:1', 'EXITO', '2026-05-01 21:51:26'),
(4, NULL, 'cpedraza', 'LOGIN_OTP_ENVIADO', '0:0:0:0:0:0:0:1', 'EXITO', '2026-05-01 21:57:53');

INSERT INTO `otp_tokens` (`id`, `id_usuario`, `codigo`, `fecha_gen`, `expira_en`, `usado`) VALUES
(1, 1, '989124', '2026-05-01 21:35:37', '2026-05-02 02:40:37', 1),
(2, 4, '107563', '2026-05-01 21:40:53', '2026-05-02 02:45:53', 1),
(3, 1, '428210', '2026-05-01 21:51:13', '2026-05-02 02:56:13', 1),
(4, 1, '226614', '2026-05-01 21:57:53', '2026-05-02 03:02:53', 1);

SET FOREIGN_KEY_CHECKS = 1;
COMMIT;
