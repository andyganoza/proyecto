-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: bd_mantenimientos
-- ------------------------------------------------------
-- Server version	8.0.43

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `equipos`
--

DROP TABLE IF EXISTS `equipos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipos` (
  `idequipo` int NOT NULL AUTO_INCREMENT,
  `cod_inventario` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `marca` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `modelo` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `serie` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipo` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ubicacion` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tecnicos_idtecnico` int DEFAULT NULL,
  `fecha_registro` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`idequipo`),
  UNIQUE KEY `cod_inventario` (`cod_inventario`),
  KEY `fk_equipo_tecnico` (`tecnicos_idtecnico`),
  CONSTRAINT `fk_equipo_tecnico` FOREIGN KEY (`tecnicos_idtecnico`) REFERENCES `tecnicos` (`idtecnico`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipos`
--

LOCK TABLES `equipos` WRITE;
/*!40000 ALTER TABLE `equipos` DISABLE KEYS */;
INSERT INTO `equipos` VALUES (12,'EQ-002','Laptop para jefe de área','Dell','Latitude 5410','DL5410B2','Laptop','Gerencia','OPERATIVO',44,'2025-11-25 22:18:45'),(13,'EQ-003','PC escritorio para recepción','Lenovo','ThinkCentre M720','LN720C3','PC Escritorio','Recepción','OPERATIVO',45,'2025-11-25 22:18:45'),(14,'EQ-004','Switch de 24 puertos','TP-Link','TL-SG1024','TPL1024D4','Switch','Cuarto de cableado','OPERATIVO',46,'2025-11-25 22:18:45'),(15,'EQ-005','Router principal de red','Cisco','RV340','CS340E5','Router','Data Center','OPERATIVO',48,'2025-11-25 22:18:45'),(16,'EQ-006','Monitor de 24 pulgadas','Samsung','S24F350','SM24F6','Monitor','Área Ventas','OPERATIVO',49,'2025-11-25 22:18:45'),(17,'EQ-007','Proyector para capacitaciones','Epson','X41+','EPX41H8','Proyector','Sala de reuniones','OPERATIVO',NULL,'2025-11-25 22:18:45'),(18,'EQ-008','Tablet para inventarios','Samsung','Galaxy Tab A7','TGTA7I9','Tablet','Almacén','OPERATIVO',52,'2025-11-25 22:18:45'),(19,'EQ-009','Servidor de archivos interno','HP','ProLiant DL380','HPDL380G7','Servidor','Data Center','OPERATIVO',54,'2025-11-25 22:18:45'),(22,'EQ-011','UPS de respaldo 1200VA','CyberPower','CP1200','CP1200A11','UPS','Data Center','OPERATIVO',50,'2025-11-25 22:28:35'),(24,'EQ-013','Cámara de seguridad IP','Hikvision','DS-2CD2143','HK2143C13','Cámara','Almacén','OPERATIVO',58,'2025-11-25 22:28:35'),(25,'EQ-014','PC administración','Acer','Veriton X','ACVX014','PC Escritorio','Administración','OPERATIVO',50,'2025-11-25 22:28:35'),(27,'EQ-016','Switch 10 puertos','Mikrotik','CRS110','MK110S16','Switch','Redes - Rack 1','OPERATIVO',58,'2025-11-25 22:28:35'),(28,'EQ-017','Proyector HD para sala','BenQ','MW560','BQMW56017','Proyector','Sala de reuniones','EN REPARACION',50,'2025-11-25 22:28:35'),(29,'EQ-018','Servidor de respaldo','Dell','PowerEdge T40','DLT4018','Servidor','Data Center','OPERATIVO',NULL,'2025-11-25 22:28:35'),(30,'EQ-019','Tablet de inventarios','Lenovo','Tab M10','LN10T19','Tableta','Almacén','INOPERATIVO',58,'2025-11-25 22:28:35'),(31,'EQ-020','Teléfono VoIP','Yealink','T31PP','YK31P20','Telefono IP','Oficina logística','INOPERATIVO',58,'2025-11-25 22:28:35'),(35,'EQ-044','muy optimo','HP','HPTGM','1234res','laptop','RRHH','OPERATIVO',58,'2025-11-27 08:27:07'),(45,'EQ-046','máquina con desperfectos','HP','SN345','SRN987123','laptop','Recursos Humanos','OPERATIVO',48,'2025-11-28 04:08:41'),(52,'EQ-047','EQUIPO EN CONDICIONES PRECARIAS','DELL','JKL234','SN2345','MONITOR','OFICINA CENTRAL','OPERATIVO',58,'2026-01-03 23:03:09');
/*!40000 ALTER TABLE `equipos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mantenimientos`
--

DROP TABLE IF EXISTS `mantenimientos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mantenimientos` (
  `idmantenimiento` int NOT NULL AUTO_INCREMENT,
  `tipo_incidencia` varchar(50) NOT NULL COMMENT 'SOFTWARE o HARDWARE',
  `descripcion` text NOT NULL,
  `ubicacion` varchar(200) NOT NULL COMMENT 'Nombre de la oficina',
  `estado` varchar(50) DEFAULT 'PENDIENTE' COMMENT 'PENDIENTE, EN ATENCION, FINALIZADO',
  `tecnicos_idtecnico` int DEFAULT NULL,
  `fecha_registro` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `fecha_atencion` timestamp NULL DEFAULT NULL,
  `fecha_finalizacion` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`idmantenimiento`),
  KEY `tecnicos_idtecnico` (`tecnicos_idtecnico`),
  CONSTRAINT `mantenimientos_ibfk_1` FOREIGN KEY (`tecnicos_idtecnico`) REFERENCES `tecnicos` (`idtecnico`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mantenimientos`
--

LOCK TABLES `mantenimientos` WRITE;
/*!40000 ALTER TABLE `mantenimientos` DISABLE KEYS */;
INSERT INTO `mantenimientos` VALUES (1,'SOFTWARE','COMPUTADORA NO INICIA SISTEMA OPERATIVO','OFICINA DE CONTABILIDAD','PENDIENTE',NULL,'2026-01-05 17:42:26',NULL,NULL),(2,'HARDWARE','TECLADO NO FUNCIONA','OFICINA DE RECURSOS HUMANOS','PENDIENTE',NULL,'2026-01-05 17:42:26',NULL,NULL),(3,'SOFTWARE','ERROR EN APLICACION DE FACTURACION','OFICINA DE VENTAS','EN ATENCION',1,'2026-01-05 17:42:26',NULL,NULL),(4,'HARDWARE','IMPRESORA ATASCADA','OFICINA DE GERENCIA','FINALIZADO',1,'2026-01-05 17:42:26',NULL,NULL),(5,'HARDWARE','LALALALA','RRHH','PENDIENTE',58,'2026-01-05 21:22:31',NULL,NULL),(6,'SOFTWARE','COMPUTADORA NO INICIA SISTEMA OPERATIVO','OFICINA DE CONTABILIDAD','PENDIENTE',NULL,'2026-01-05 21:26:57',NULL,NULL),(7,'HARDWARE','TECLADO NO FUNCIONA','OFICINA DE RECURSOS HUMANOS','PENDIENTE',NULL,'2026-01-05 21:26:57',NULL,NULL),(8,'HARDWARE','S','RRHH','PENDIENTE',58,'2026-01-05 21:37:52',NULL,NULL);
/*!40000 ALTER TABLE `mantenimientos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tecnicos`
--

DROP TABLE IF EXISTS `tecnicos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tecnicos` (
  `idtecnico` int NOT NULL AUTO_INCREMENT,
  `codigo_tecnico` varchar(20) NOT NULL,
  `dni` varchar(15) DEFAULT NULL,
  `nombre_pila` varchar(50) NOT NULL,
  `nombre_completo` varchar(100) NOT NULL,
  `especialidad` varchar(50) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `estado` enum('ACTIVO','EN CAPACITACION','INACTIVO') DEFAULT 'ACTIVO',
  `fecha_registro` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`idtecnico`),
  UNIQUE KEY `uq_codigo` (`codigo_tecnico`)
) ENGINE=InnoDB AUTO_INCREMENT=65 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tecnicos`
--

LOCK TABLES `tecnicos` WRITE;
/*!40000 ALTER TABLE `tecnicos` DISABLE KEYS */;
INSERT INTO `tecnicos` VALUES (1,'T001','12345678','Juan Pérez García','Juan','Soporte Técnico','987654321','juan.perez@example.com','INACTIVO','2025-11-12 03:22:41'),(43,'TEC001','70111222','Carlos','Carlos Ramírez Soto','Electrónica','987654321','c.ramirez@empresa.com','INACTIVO','2025-11-19 17:31:27'),(44,'TEC002','70888991','María','María Torres Díaz','Mecánica','987111222','m.torres@empresa.com','INACTIVO','2025-11-19 17:31:27'),(45,'TEC003','74455661','Luis','Luis Gómez Rivas','Electromecánica','984556677','l.gomez@empresa.com','INACTIVO','2025-11-19 17:31:27'),(46,'TEC004','73222444','Ana','Ana Flores Vega','Informática','981223344','a.flores@empresa.com','INACTIVO','2025-11-19 17:31:27'),(47,'TEC005','75512389','Jorge','Jorge Salazar Pino','Redes','989445566','j.salazar@empresa.com','INACTIVO','2025-11-19 17:31:27'),(48,'TEC006','70199887','Pedro','Pedro Núñez Castro','Electrónica','987665544','p.nunez@empresa.com','EN CAPACITACION','2025-11-19 17:31:27'),(49,'TEC007','70011229','Lucía','Lucía Campos Prado','Mecánica','982334455','l.campos@empresa.com','INACTIVO','2025-11-19 17:31:27'),(50,'TEC008','71233456','Diego','Diego Quispe López','Electromecánica','981122334','d.quispe@empresa.com','INACTIVO','2025-11-19 17:31:27'),(52,'TEC010','73322119','Miguel','Miguel Rojas Peña','Redes','984221199','m.rojas@empresa.com','INACTIVO','2025-11-19 17:31:27'),(53,'TEC011','74498122','Elena','Elena García Huamán','Electrónica','983221177','e.garcia@empresa.com','ACTIVO','2025-11-19 17:31:27'),(54,'TEC012','75532167','Ricardo','Ricardo Pérez Silva','Mecánica','987667788','r.perez@empresa.com','INACTIVO','2025-11-19 17:31:27'),(58,'TEC013','71994350','andy2','Andy Lino Ganoza Salas','Jaswer','921635221','linoganozasalas@gmail.com','ACTIVO','2025-11-19 20:43:05'),(64,'TEC014','87676787','panchitos','pancho panchito','electricista','987653456','panchito@gmail.com','ACTIVO','2026-01-03 23:55:16');
/*!40000 ALTER TABLE `tecnicos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `idusuario` int NOT NULL AUTO_INCREMENT,
  `nombre_usuario` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nombre_completo` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `rol` enum('ADMIN','USUARIO') DEFAULT 'USUARIO',
  `estado` enum('ACTIVO','INACTIVO') DEFAULT 'ACTIVO',
  `fecha_creacion` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`idusuario`),
  UNIQUE KEY `nombre_usuario` (`nombre_usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (7,'jluna','c33367701511b4f6020ec61ded352059','Juan Luna Campos','juan.luna@empresa.com','USUARIO','ACTIVO','2025-11-19 19:23:48'),(9,'rhuaman','e10adc3949ba59abbe56e057f20f883e','Ricardo Huamán Soto','ricardo.huaman@empresa.com','USUARIO','ACTIVO','2025-11-19 19:23:48'),(10,'pcastillo','e10adc3949ba59abbe56e057f20f883e','Paola Castillo Rivera','paola.castillo@empresa.com','USUARIO','ACTIVO','2025-11-19 19:23:48'),(11,'fflores','e10adc3949ba59abbe56e057f20f883e','Fernando Flores Vega','fernando.flores@empresa.com','USUARIO','ACTIVO','2025-11-19 19:23:48'),(12,'lvaldez','e10adc3949ba59abbe56e057f20f883e','Lucía Valdez Torres','lucia.valdez@empresa.com','USUARIO','ACTIVO','2025-11-19 19:23:48'),(13,'caguirree','e10adc3949ba59abbe56e057f20f883e','Carlos Aguirre Muñoz','carlos.aguirre@empresa.com','ADMIN','ACTIVO','2025-11-19 19:23:48'),(14,'druiz','e10adc3949ba59abbe56e057f20f883e','Diana Ruiz Paredes','diana.ruiz@empresa.com','ADMIN','ACTIVO','2025-11-19 19:23:48'),(15,'estebanp','e10adc3949ba59abbe56e057f20f883e','Esteban Pérez Ramos','esteban.perez@empresa.com','USUARIO','ACTIVO','2025-11-19 19:23:48'),(16,'margiori','e10adc3949ba59abbe56e057f20f883e','margiori falla rios','','USUARIO','ACTIVO','2025-11-19 20:44:32'),(27,'admin','0192023a7bbd73250516f069df18b500','Administrador General','admin@empresa.com','ADMIN','ACTIVO','2025-11-24 06:01:18'),(28,'andy','e10adc3949ba59abbe56e057f20f883e','andy salas','lino@gmail.com','ADMIN','ACTIVO','2025-11-24 06:06:53'),(30,'julia','fcea920f7412b5da7be0cf42b8c93759','julia','julioa@gmail.com','ADMIN','ACTIVO','2025-11-26 07:24:48'),(35,'linito','3a9497d20b1277709e91ac183ead8173','linito','linito@gmail.com','USUARIO','ACTIVO','2025-12-09 09:49:20');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'bd_mantenimientos'
--

--
-- Dumping routines for database 'bd_mantenimientos'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_actualizarEquipo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_actualizarEquipo`(
    IN p_id INT,
    IN p_cod VARCHAR(50),
    IN p_desc VARCHAR(500),
    IN p_marca VARCHAR(100),
    IN p_modelo VARCHAR(100),
    IN p_serie VARCHAR(100),
    IN p_tipo VARCHAR(100),
    IN p_ubicacion VARCHAR(200),
    IN p_estado VARCHAR(50),
    IN p_tecnico_id INT
)
BEGIN
    UPDATE equipos 
    SET 
        cod_inventario = p_cod,
        descripcion = p_desc,
        marca = p_marca,
        modelo = p_modelo,
        serie = p_serie,
        tipo = p_tipo,
        ubicacion = p_ubicacion,
        estado = p_estado,
        tecnicos_idtecnico = p_tecnico_id
    WHERE idequipo = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_actualizarMantenimiento` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_actualizarMantenimiento`(
    IN p_id INT,
    IN p_tipo VARCHAR(50),
    IN p_descripcion TEXT,
    IN p_ubicacion VARCHAR(200),
    IN p_estado VARCHAR(50),
    IN p_tecnico INT
)
BEGIN
    UPDATE mantenimientos SET
        tipo_incidencia = p_tipo,
        descripcion = p_descripcion,
        ubicacion = p_ubicacion,
        estado = p_estado,
        tecnicos_idtecnico = p_tecnico,
        fecha_atencion = CASE WHEN p_estado = 'EN ATENCION' AND fecha_atencion IS NULL THEN NOW() ELSE fecha_atencion END,
        fecha_finalizacion = CASE WHEN p_estado = 'FINALIZADO' AND fecha_finalizacion IS NULL THEN NOW() ELSE fecha_finalizacion END
    WHERE idmantenimiento = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_actualizarTecnico` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_actualizarTecnico`(
    IN p_id INT,
    IN p_codigo VARCHAR(20),
    IN p_dni VARCHAR(20),
    IN p_nombre_pila VARCHAR(50),
    IN p_nombre_completo VARCHAR(100),
    IN p_especialidad VARCHAR(50),
    IN p_telefono VARCHAR(20),
    IN p_email VARCHAR(50),
    IN p_estado ENUM('ACTIVO','EN CAPACITACION','INACTIVO')
)
BEGIN
    UPDATE tecnicos
    SET codigo_tecnico = p_codigo,
        dni = p_dni,
        nombre_pila = p_nombre_pila,
        nombre_completo = p_nombre_completo,
        especialidad = p_especialidad,
        telefono = p_telefono,
        email = p_email,
        estado = p_estado
    WHERE idtecnico = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_autenticarUsuario` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_autenticarUsuario`(
    IN p_usuario VARCHAR(50),
    IN p_password VARCHAR(255)
)
BEGIN
    SELECT 
        idusuario,
        nombre_usuario,
        nombre_completo,
        email,
        rol,
        estado
    FROM usuarios
    WHERE nombre_usuario = p_usuario 
      AND password = MD5(p_password)
      AND estado = 'ACTIVO';
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_buscarEquipos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_buscarEquipos`(IN p_texto VARCHAR(200))
BEGIN
    SELECT 
        e.idequipo,
        e.cod_inventario,
        e.descripcion,
        e.marca,
        e.modelo,
        e.serie,
        e.tipo,
        e.ubicacion,
        e.estado,
        e.tecnicos_idtecnico,
        e.fecha_registro,
        t.nombre_completo AS tecnico_nombre
    FROM equipos e
    LEFT JOIN tecnicos t ON e.tecnicos_idtecnico = t.idtecnico
    WHERE 
        e.cod_inventario LIKE CONCAT('%', p_texto, '%') OR
        e.descripcion LIKE CONCAT('%', p_texto, '%') OR
        e.marca LIKE CONCAT('%', p_texto, '%') OR
        e.modelo LIKE CONCAT('%', p_texto, '%') OR
        e.serie LIKE CONCAT('%', p_texto, '%')
    ORDER BY e.fecha_registro DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_buscarMantenimientos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_buscarMantenimientos`(IN p_texto VARCHAR(200))
BEGIN
    SELECT 
        m.idmantenimiento,
        m.tipo_incidencia,
        m.descripcion,
        m.ubicacion,
        m.estado,
        m.tecnicos_idtecnico,
        CONCAT(t.nombre_pila, ' ', t.apellido_paterno) AS tecnico_nombre,
        m.fecha_registro,
        m.fecha_atencion,
        m.fecha_finalizacion
    FROM mantenimientos m
    LEFT JOIN tecnicos t ON m.tecnicos_idtecnico = t.idtecnico
    WHERE m.descripcion LIKE CONCAT('%', p_texto, '%')
       OR m.ubicacion LIKE CONCAT('%', p_texto, '%')
       OR m.tipo_incidencia LIKE CONCAT('%', p_texto, '%')
    ORDER BY m.fecha_registro DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_cambiarPassword` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_cambiarPassword`(
    IN p_idusuario INT,
    IN p_passwordNueva VARCHAR(255)
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM usuarios WHERE idusuario = p_idusuario) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El usuario no existe';
    END IF;

    UPDATE usuarios
    SET password = MD5(p_passwordNueva)
    WHERE idusuario = p_idusuario;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_check_codigo_incidencia` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_check_codigo_incidencia`(
    IN p_codigo VARCHAR(50),
    OUT p_exists INT
)
BEGIN
    SELECT COUNT(1) INTO p_exists FROM mantenimientos WHERE codigo_incidencia = p_codigo;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_contarEquiposPorEstado` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_contarEquiposPorEstado`()
BEGIN
    SELECT 
        estado,
        COUNT(*) AS cantidad
    FROM equipos
    GROUP BY estado;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_contarRoles` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_contarRoles`()
BEGIN
    SELECT 
        SUM(rol = 'ADMIN') AS total_admins,
        SUM(rol = 'USUARIO') AS total_usuarios
    FROM usuarios;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_eliminarEquipo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_eliminarEquipo`(IN p_id INT)
BEGIN
    DELETE FROM equipos WHERE idequipo = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_eliminarMantenimiento` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_eliminarMantenimiento`(IN p_id INT)
BEGIN
    DELETE FROM mantenimientos WHERE idmantenimiento = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_eliminarTecnico` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_eliminarTecnico`(IN p_id INT)
BEGIN
    DELETE FROM tecnicos WHERE idtecnico = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_eliminarUsuario` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_eliminarUsuario`(
    IN p_idusuario INT
)
BEGIN
    IF NOT EXISTS (SELECT 1 FROM usuarios WHERE idusuario = p_idusuario) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El usuario no existe';
    END IF;

    -- No eliminar último admin
    IF (SELECT rol FROM usuarios WHERE idusuario = p_idusuario) = 'ADMIN'
       AND (SELECT COUNT(*) FROM usuarios WHERE rol = 'ADMIN' AND estado = 'ACTIVO') = 1 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No se puede eliminar el único administrador activo';
    END IF;

    DELETE FROM usuarios
    WHERE idusuario = p_idusuario;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_equiposSinTecnico` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_equiposSinTecnico`()
BEGIN
    SELECT 
        idequipo,
        cod_inventario,
        descripcion,
        estado,
        fecha_registro
    FROM equipos
    WHERE tecnicos_idtecnico IS NULL
    ORDER BY fecha_registro DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_insertarEquipo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_insertarEquipo`(
    IN p_cod VARCHAR(50),
    IN p_desc VARCHAR(500),
    IN p_marca VARCHAR(100),
    IN p_modelo VARCHAR(100),
    IN p_serie VARCHAR(100),
    IN p_tipo VARCHAR(100),
    IN p_ubicacion VARCHAR(200),
    IN p_estado VARCHAR(50),
    IN p_tecnico_id INT
)
BEGIN
    INSERT INTO equipos (
        cod_inventario, 
        descripcion, 
        marca, 
        modelo, 
        serie, 
        tipo, 
        ubicacion, 
        estado, 
        tecnicos_idtecnico,
        fecha_registro
    )
    VALUES (
        p_cod, 
        p_desc, 
        p_marca, 
        p_modelo, 
        p_serie, 
        p_tipo, 
        p_ubicacion, 
        p_estado, 
        p_tecnico_id,
        NOW()
    );
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_insertarMantenimiento` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_insertarMantenimiento`(
    IN p_tipo VARCHAR(50),
    IN p_descripcion TEXT,
    IN p_ubicacion VARCHAR(200),
    IN p_estado VARCHAR(50),
    IN p_tecnico INT
)
BEGIN
    INSERT INTO mantenimientos (tipo_incidencia, descripcion, ubicacion, estado, tecnicos_idtecnico)
    VALUES (p_tipo, p_descripcion, p_ubicacion, IFNULL(p_estado, 'PENDIENTE'), p_tecnico);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_insertarTecnico` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_insertarTecnico`(
    IN p_codigo VARCHAR(20),
    IN p_dni VARCHAR(20),
    IN p_nombre_pila VARCHAR(50),
    IN p_nombre_completo VARCHAR(100),
    IN p_especialidad VARCHAR(50),
    IN p_telefono VARCHAR(20),
    IN p_email VARCHAR(50),
    IN p_estado ENUM('ACTIVO','EN CAPACITACION','INACTIVO')
)
BEGIN
    INSERT INTO tecnicos
        (codigo_tecnico, dni, nombre_pila, nombre_completo, especialidad, telefono, email, estado)
    VALUES
        (p_codigo, p_dni, p_nombre_pila, p_nombre_completo, p_especialidad, p_telefono, p_email, p_estado);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_insertarUsuario` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_insertarUsuario`(
    IN p_nombreUsuario VARCHAR(50),
    IN p_password VARCHAR(255),
    IN p_nombreCompleto VARCHAR(100),
    IN p_email VARCHAR(100),
    IN p_rol ENUM('ADMIN','USUARIO')
)
BEGIN
    -- Validar nombre de usuario duplicado
    IF EXISTS (SELECT 1 FROM usuarios WHERE nombre_usuario = p_nombreUsuario) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El nombre de usuario ya existe';
    END IF;

    -- Validar email duplicado
    IF p_email IS NOT NULL AND EXISTS (SELECT 1 FROM usuarios WHERE email = p_email) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El email ya está registrado';
    END IF;

    INSERT INTO usuarios (nombre_usuario, password, nombre_completo, email, rol, estado)
    VALUES (p_nombreUsuario, MD5(p_password), p_nombreCompleto, p_email, p_rol, 'ACTIVO');
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_listarEquipos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_listarEquipos`()
BEGIN
    SELECT 
        e.idequipo,
        e.cod_inventario,
        e.descripcion,
        e.marca,
        e.modelo,
        e.serie,
        e.tipo,
        e.ubicacion,
        e.estado,
        e.tecnicos_idtecnico,
        e.fecha_registro,
        t.nombre_completo AS tecnico_nombre
    FROM equipos e
    LEFT JOIN tecnicos t ON e.tecnicos_idtecnico = t.idtecnico
    ORDER BY e.fecha_registro DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_listarEquiposOperativos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_listarEquiposOperativos`()
BEGIN
    SELECT 
        idequipo,
        cod_inventario,
        descripcion
    FROM equipos
    WHERE estado = 'OPERATIVO'
    ORDER BY cod_inventario;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_listarMantenimientos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_listarMantenimientos`()
BEGIN
    SELECT 
        m.idmantenimiento,
        m.tipo_incidencia,
        m.descripcion,
        m.ubicacion,
        m.estado,
        m.tecnicos_idtecnico,
        t.nombre_completo AS tecnico_nombre,
        m.fecha_registro,
        m.fecha_atencion,
        m.fecha_finalizacion
    FROM mantenimientos m
    LEFT JOIN tecnicos t ON m.tecnicos_idtecnico = t.idtecnico
    ORDER BY m.fecha_registro DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_listarTecnicos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_listarTecnicos`()
BEGIN
    SELECT idtecnico, codigo_tecnico, dni, nombre_pila, nombre_completo,
           especialidad, telefono, email, estado, fecha_registro
    FROM tecnicos
    ORDER BY idtecnico DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_listarTecnicosActivos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_listarTecnicosActivos`()
BEGIN
    SELECT 
        idtecnico,
        codigo_tecnico,
        nombre_pila,
        nombre_completo
    FROM tecnicos
    WHERE estado = 'ACTIVO'
    ORDER BY nombre_completo ASC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_listarUsuarios` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_listarUsuarios`()
BEGIN
    SELECT 
        idusuario,
        nombre_usuario,
        nombre_completo,
        email,
        rol,
        estado,
        fecha_creacion
    FROM usuarios
    ORDER BY nombre_completo ASC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_modificarEquipo` */;
ALTER DATABASE `bd_mantenimientos` CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_modificarEquipo`(
    IN p_id_equipo INT,
    IN p_codigo_equipo VARCHAR(20),
    IN p_tipo_equipo VARCHAR(50),
    IN p_marca VARCHAR(50),
    IN p_modelo VARCHAR(50),
    IN p_serie VARCHAR(50),
    IN p_estado VARCHAR(50),
    IN p_ubicacion VARCHAR(100)
)
BEGIN
    UPDATE equipos
    SET
        codigo_equipo = p_codigo_equipo,
        tipo_equipo   = p_tipo_equipo,
        marca         = p_marca,
        modelo        = p_modelo,
        serie         = p_serie,
        estado        = p_estado,
        ubicacion     = p_ubicacion
    WHERE idequipo = p_id_equipo;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
ALTER DATABASE `bd_mantenimientos` CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_modificarTecnico` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_modificarTecnico`(
    IN p_id INT,
    IN p_codigo VARCHAR(20),
    IN p_nombre_pila VARCHAR(50),
    IN p_nombre_completo VARCHAR(100),
    IN p_especialidad VARCHAR(50),
    IN p_telefono VARCHAR(20),
    IN p_email VARCHAR(50),
    IN p_estado ENUM('ACTIVO','EN CAPACITACION','INACTIVO')
)
BEGIN
    UPDATE tecnicos
    SET codigo_tecnico = p_codigo,
        nombre_pila = p_nombre_pila,
        nombre_completo = p_nombre_completo,
        especialidad = p_especialidad,
        telefono = p_telefono,
        email = p_email,
        estado = p_estado
    WHERE idtecnico = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_modificarUsuario` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_modificarUsuario`(
    IN p_idusuario INT,
    IN p_nombreUsuario VARCHAR(50),
    IN p_nombreCompleto VARCHAR(100),
    IN p_email VARCHAR(100),
    IN p_rol ENUM('ADMIN','USUARIO'),
    IN p_estado ENUM('ACTIVO','INACTIVO')
)
BEGIN
    -- Validar existencia
    IF NOT EXISTS (SELECT 1 FROM usuarios WHERE idusuario = p_idusuario) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El usuario no existe';
    END IF;

    -- Validar nombre usuario duplicado
    IF EXISTS (
        SELECT 1 FROM usuarios 
        WHERE nombre_usuario = p_nombreUsuario
        AND idusuario <> p_idusuario
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El nombre de usuario ya está en uso';
    END IF;

    -- Validar email duplicado
    IF p_email IS NOT NULL AND EXISTS (
        SELECT 1 FROM usuarios 
        WHERE email = p_email
        AND idusuario <> p_idusuario
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'El email ya está registrado';
    END IF;

    -- Evitar que quede sin admins
    IF (SELECT rol FROM usuarios WHERE idusuario = p_idusuario) = 'ADMIN'
       AND p_rol = 'USUARIO'
       AND (SELECT COUNT(*) FROM usuarios WHERE rol = 'ADMIN' AND estado = 'ACTIVO') = 1 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'No se puede cambiar el rol: quedaría sin administradores activos';
    END IF;

    UPDATE usuarios
    SET nombre_usuario = p_nombreUsuario,
        nombre_completo = p_nombreCompleto,
        email = p_email,
        rol = p_rol,
        estado = p_estado
    WHERE idusuario = p_idusuario;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_obtenerEquipo` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_obtenerEquipo`(IN p_id INT)
BEGIN
    SELECT 
        idequipo,
        cod_inventario,
        descripcion,
        marca,
        modelo,
        serie,
        tipo,
        ubicacion,
        estado,
        tecnicos_idtecnico,
        fecha_registro
    FROM equipos 
    WHERE idequipo = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ObtenerEquiposPorTecnico` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ObtenerEquiposPorTecnico`()
BEGIN
    SELECT 
        t.nombre AS tecnico,
        COUNT(e.idequipo) AS total
    FROM 
        tecnicos t
    LEFT JOIN 
        equipos e ON t.idtecnico = e.idtecnico
    GROUP BY 
        t.idtecnico, t.nombre
    ORDER BY 
        total DESC, t.nombre ASC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_obtenerMantenimiento` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_obtenerMantenimiento`(IN p_id INT)
BEGIN
    SELECT 
        idmantenimiento,
        tipo_incidencia,
        descripcion,
        ubicacion,
        estado,
        tecnicos_idtecnico,
        fecha_registro,
        fecha_atencion,
        fecha_finalizacion
    FROM mantenimientos
    WHERE idmantenimiento = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_obtenerTecnico` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_obtenerTecnico`(IN p_id INT)
BEGIN
    SELECT 
        idtecnico,
        codigo_tecnico,
        nombre_completo
    FROM tecnicos
    WHERE idtecnico = p_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_obtenerUsuario` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_obtenerUsuario`(
    IN p_idusuario INT
)
BEGIN
    SELECT 
        idusuario,
        nombre_usuario,
        nombre_completo,
        email,
        rol,
        estado,
        fecha_creacion
    FROM usuarios
    WHERE idusuario = p_idusuario;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_reporteMantenimientosPorTecnico` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_reporteMantenimientosPorTecnico`()
BEGIN
    SELECT 
        IFNULL(t.nombre_completo, 'Sin asignar') AS tecnico,
        IFNULL(t.codigo_tecnico, '-') AS codigo_tecnico,
        COUNT(m.idmantenimiento) AS total_mantenimientos,
        SUM(CASE WHEN m.tipo_incidencia = 'SOFTWARE' THEN 1 ELSE 0 END) AS preventivos,
        SUM(CASE WHEN m.tipo_incidencia = 'HARDWARE' THEN 1 ELSE 0 END) AS correctivos,
        SUM(CASE WHEN m.estado = 'PENDIENTE' OR m.estado = 'EN ATENCION' THEN 1 ELSE 0 END) AS pendientes,
        SUM(CASE WHEN m.estado = 'FINALIZADO' THEN 1 ELSE 0 END) AS completados
    FROM mantenimientos m
    LEFT JOIN tecnicos t ON m.tecnicos_idtecnico = t.idtecnico
    GROUP BY t.idtecnico, t.nombre_completo, t.codigo_tecnico
    ORDER BY total_mantenimientos DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_reporteMantenimientosPorTecnicoSimple` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_reporteMantenimientosPorTecnicoSimple`()
BEGIN
    SELECT 
        t.nombre_completo AS tecnico,
        COUNT(m.idmantenimiento) AS total_mantenimientos
    FROM tecnicos t
    LEFT JOIN mantenimientos m ON t.idtecnico = m.tecnico_id
    WHERE t.estado = 'ACTIVO'
    GROUP BY t.idtecnico, t.nombre_completo
    ORDER BY total_mantenimientos DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-05 19:46:30
