-- MySQL dump 10.13  Distrib 8.4.13, for Win64 (x86_64)
--
-- Host: localhost    Database: comercial_huguito
-- ------------------------------------------------------
-- Server version	8.4.13

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `comercial_huguito`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `comercial_huguito` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `comercial_huguito`;

--
-- Table structure for table `categorias`
--

DROP TABLE IF EXISTS `categorias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categorias` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `descripcion` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_categorias_nombre` (`nombre`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categorias`
--

LOCK TABLES `categorias` WRITE;
/*!40000 ALTER TABLE `categorias` DISABLE KEYS */;
INSERT INTO `categorias` VALUES (1,'Máquinas rectas','Máquinas industriales para costura recta y confección textil.',1),(2,'Remalladoras','Máquinas industriales para remallar y sobrehilar prendas.',1),(3,'Collareteras','Máquinas industriales para recubrimientos y acabados textiles.',1),(4,'Máquinas especiales','Maquinaria especializada para procesos de confección.',1);
/*!40000 ALTER TABLE `categorias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clientes`
--

DROP TABLE IF EXISTS `clientes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `clientes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `address` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `first_name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `last_name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `role` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_clientes_email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clientes`
--

LOCK TABLES `clientes` WRITE;
/*!40000 ALTER TABLE `clientes` DISABLE KEYS */;
INSERT INTO `clientes` VALUES (1,'none','2026-12-02 00:46:04.636000','josecardenas@gmail.com','Jose','Cardenas','$2a$10$bc.vfMwYz9LVT1b.8h7uS.N4wBMktfSphe9d7DVTtFgTBR5VWyHYy','978453214','cliente'),(2,'Dirección ficticia 01, Lima Norte','2026-12-02 02:19:12.991667','cliente.demo01@example.test','Camila','Torres',NULL,'000000011','cliente'),(3,'Dirección ficticia 02, Lima Norte','2026-12-02 02:19:13.087848','cliente.demo02@example.test','Diego','Salazar',NULL,'000000012','cliente'),(4,'Dirección ficticia 03, Lima Norte','2026-12-02 02:19:13.206644','cliente.demo03@example.test','Valeria','Mendoza',NULL,'000000013','cliente'),(5,'Dirección ficticia 04, Lima Norte','2026-12-02 02:19:13.316091','cliente.demo04@example.test','Mateo','Rojas',NULL,'000000014','cliente'),(6,'Dirección ficticia 05, Lima Norte','2026-12-02 02:19:13.422946','cliente.demo05@example.test','Lucía','Paredes',NULL,'000000015','cliente'),(7,'prueba',NULL,'prueba@gmail.com','prueba1','prueba','prueba1','987654120',NULL);
/*!40000 ALTER TABLE `clientes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `empleados`
--

DROP TABLE IF EXISTS `empleados`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `empleados` (
  `id` int NOT NULL AUTO_INCREMENT,
  `apellidos` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `cargo` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `contrasena` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `correo` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `direccion` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `dni` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `fecha_contratacion` date DEFAULT NULL,
  `fecha_nacimiento` date DEFAULT NULL,
  `nombres` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `sueldo` double NOT NULL,
  `telefono` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_empleados_correo` (`correo`),
  UNIQUE KEY `uq_empleados_dni` (`dni`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `empleados`
--

LOCK TABLES `empleados` WRITE;
/*!40000 ALTER TABLE `empleados` DISABLE KEYS */;
INSERT INTO `empleados` VALUES (1,'Gonzales','analista','$2a$10$xowLkx7.wxcTmckSuwVG/ebuCwSasj5XdoD37bZ37BtRbkgYEWwdG','mariag.comercialhuguito@gmail.com','Av. Alfredo Mendiola 4820, Los Olivos, Lima 15304, Perú','1654875','2025-10-13','2000-03-22','Marta',1450,'987245615'),(2,'Quispe','almacenero','$2a$10$VlIa4i1WTlwcLHMZimAWu.Z6LPcvH.T1tXiI3FVyzMXHXmQd4owYi','empleado.demo01@example.test','Dirección ficticia 01, Lima Norte','99999981','2024-01-15','1990-05-15','Alonso',1600,'000000021'),(3,'Rojas','analista','$2a$10$VlIa4i1WTlwcLHMZimAWu.Z6LPcvH.T1tXiI3FVyzMXHXmQd4owYi','empleado.demo02@example.test','Dirección ficticia 02, Lima Norte','99999982','2024-05-01','1988-10-21','Mariana',1800,'000000022'),(4,'Cárdenas','repartidor','$2a$10$VlIa4i1WTlwcLHMZimAWu.Z6LPcvH.T1tXiI3FVyzMXHXmQd4owYi','empleado.demo03@example.test','Dirección ficticia 03, Lima Norte','99999983','2025-02-10','1993-03-09','Diego',1500,'000000023'),(5,'Salazar','almacenero','$2a$10$VlIa4i1WTlwcLHMZimAWu.Z6LPcvH.T1tXiI3FVyzMXHXmQd4owYi','empleado.demo04@example.test','Dirección ficticia 04, Lima Norte','99999984','2025-06-16','1985-12-04','Lucía',1700,'000000024'),(6,'Medina','analista','$2a$10$VlIa4i1WTlwcLHMZimAWu.Z6LPcvH.T1tXiI3FVyzMXHXmQd4owYi','empleado.demo05@example.test','Dirección ficticia 05, Lima Norte','99999985','2025-09-01','1991-07-28','Renzo',1650,'000000025');
/*!40000 ALTER TABLE `empleados` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movimientos_inventario`
--

DROP TABLE IF EXISTS `movimientos_inventario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movimientos_inventario` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `producto_id` int NOT NULL,
  `tipo` enum('ENTRADA','SALIDA','AJUSTE','SALDO_INICIAL') COLLATE utf8mb4_general_ci NOT NULL,
  `cantidad` int NOT NULL,
  `stock_anterior` int NOT NULL,
  `stock_resultante` int NOT NULL,
  `motivo` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `registrado_por` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `fecha_movimiento` datetime(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  PRIMARY KEY (`id`),
  KEY `idx_movimientos_producto_fecha` (`producto_id`,`fecha_movimiento`,`id`),
  KEY `idx_movimientos_tipo_fecha` (`tipo`,`fecha_movimiento`),
  CONSTRAINT `fk_movimientos_producto` FOREIGN KEY (`producto_id`) REFERENCES `productos` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movimientos_inventario`
--

LOCK TABLES `movimientos_inventario` WRITE;
/*!40000 ALTER TABLE `movimientos_inventario` DISABLE KEYS */;
INSERT INTO `movimientos_inventario` VALUES (1,3,'SALDO_INICIAL',2,0,2,'DEMO | Saldo inicial de demostración','Carga demo','2026-12-02 02:19:15.698943'),(2,4,'SALDO_INICIAL',3,0,3,'DEMO | Saldo inicial de demostración','Carga demo','2026-12-02 02:19:15.698943'),(3,5,'SALDO_INICIAL',1,0,1,'DEMO | Saldo inicial de demostración','Carga demo','2026-12-02 02:19:15.698943'),(4,6,'SALDO_INICIAL',2,0,2,'DEMO | Saldo inicial de demostración','Carga demo','2026-12-02 02:19:15.698943'),(5,7,'SALDO_INICIAL',1,0,1,'DEMO | Saldo inicial de demostración','Carga demo','2026-12-02 02:19:15.698943'),(6,8,'SALDO_INICIAL',1,0,1,'DEMO | Saldo inicial de demostración','Carga demo','2026-12-02 02:19:15.698943'),(7,9,'SALDO_INICIAL',3,0,3,'DEMO | Saldo inicial de demostración','Carga demo','2026-12-02 02:19:15.698943'),(8,10,'SALDO_INICIAL',2,0,2,'DEMO | Saldo inicial de demostración','Carga demo','2026-12-02 02:19:15.698943');
/*!40000 ALTER TABLE `movimientos_inventario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `productos`
--

DROP TABLE IF EXISTS `productos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `productos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `cantidad` int NOT NULL,
  `descripcion` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `fecha_registro` datetime(6) DEFAULT NULL,
  `imagen` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `precio` double NOT NULL,
  `proveedor_id` int DEFAULT NULL,
  `stock_minimo` int NOT NULL DEFAULT '0',
  `categoria_id` int DEFAULT NULL,
  `activo` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  KEY `idx_productos_proveedor` (`proveedor_id`),
  KEY `idx_productos_categoria_activo` (`categoria_id`,`activo`),
  CONSTRAINT `fk_productos_categorias` FOREIGN KEY (`categoria_id`) REFERENCES `categorias` (`id`) ON DELETE SET NULL ON UPDATE RESTRICT,
  CONSTRAINT `fk_productos_proveedores` FOREIGN KEY (`proveedor_id`) REFERENCES `proveedores` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `productos`
--

LOCK TABLES `productos` WRITE;
/*!40000 ALTER TABLE `productos` DISABLE KEYS */;
INSERT INTO `productos` VALUES (1,15,'Máquina de coser industrial de 1 aguja con puntada recta, lubricación automática y motor servo silencioso de bajo consumo energético.',NULL,'3df3873b-a659-4051-a2bb-0ed546b866f9_images.jpg','Máquina de Coser Recta Industrial Juki DDL-8700',2450,1,0,NULL,1),(2,9,'Remalladora industrial de 4 hilos (2 agujas) de alta velocidad con motor directo integrado (Direct Drive) y regulador de velocidad.','2026-12-01 22:15:11.111000','9562be05-05cf-43bf-978a-dd82d56861f3_images (1).jpg','Máquina Remalladora Industrial Siruba 747K-514M2-24',3150,1,10,NULL,1),(3,0,'DEMO | Máquina recta industrial para confección textil.','2026-12-02 02:19:14.282083','0ae2421d-36e5-407b-ad33-f23fefb4e9e3_Recta_Juki.jpg','Máquina recta industrial Juki',2450,2,1,1,1),(4,3,'DEMO | Máquina recta industrial para producción de prendas.','2026-12-02 02:19:14.452441','4566e5a8-d954-467b-a41c-6204fb5d138a_maquina3.png','Máquina recta industrial Jack',2150,3,1,1,1),(5,1,'DEMO | Remalladora para acabados y sobrehilado de prendas.','2026-12-02 02:19:14.622925','8d4d47cb-1ac0-4b32-acd6-df3f18ba0f8b_remalladora_siruba.png','Remalladora industrial Siruba',2950,4,1,2,1),(6,2,'DEMO | Collaretera industrial para acabados textiles.','2026-12-02 02:19:14.789084','09736509-7ee6-4f9d-87d9-cd8223565e19_collaretera_Juki.png','Collaretera industrial Juki',3900,5,1,3,1),(7,1,'DEMO | Máquina industrial para colocación de botones.','2026-12-02 02:19:14.968891','0520bd96-72eb-457e-8530-fe832f939d30_botonera_jack.png','Máquina botonera industrial Jack',4500,3,1,4,1),(8,1,'DEMO | Máquina recubridora para acabados de confección.','2026-12-02 02:19:15.160277','3d259529-598e-4374-8b45-4238d318e8ab_collaretera_Juki.png','Recubridora industrial Pegasus',4100,4,1,3,1),(9,3,'DEMO | Máquina recta para trabajos de confección.','2026-12-02 02:19:15.347932','38e3a2f7-8ddd-4407-84a9-29854adf46d0_maquina3.png','Máquina recta industrial Brother',2250,2,1,1,1),(10,2,'DEMO | Máquina industrial de costura para el sector textil.','2026-12-02 02:19:15.547863','4566e5a8-d954-467b-a41c-6204fb5d138a_maquina3.png','Máquina industrial Zoje',2300,5,1,1,1);
/*!40000 ALTER TABLE `productos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proveedores`
--

DROP TABLE IF EXISTS `proveedores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `proveedores` (
  `id` int NOT NULL AUTO_INCREMENT,
  `direccion` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `dni_gerente` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `nombre_empresa` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `nombre_gerente` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `ruc` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `telefono` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `fecha_registro` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_proveedores_ruc` (`ruc`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proveedores`
--

LOCK TABLES `proveedores` WRITE;
/*!40000 ALTER TABLE `proveedores` DISABLE KEYS */;
INSERT INTO `proveedores` VALUES (1,'v. Prolongación Huánuco 1845, Zona Industrial, La Victoria, Lima, Perú','17614875','Importaciones Textiles y Maquinaria S.A.C.','Carlos Mendoza Ríos','20608492153','(01) 482-9310',NULL),(2,'Dirección ficticia 01, Lima Norte','99999991','Distribuidora Textil Demo Norte S.A.C.','Gerente Demo 01','20999999991','000000001','2026-12-02 02:19:12.881519'),(3,'Dirección ficticia 02, Lima Norte','99999992','Equipos de Confección Demo S.A.C.','Gerente Demo 02','20999999992','000000002','2026-12-02 02:19:12.881519'),(4,'Dirección ficticia 03, Lima Norte','99999993','Suministros Industriales Demo S.A.C.','Gerente Demo 03','20999999993','000000003','2026-12-02 02:19:12.881519'),(5,'Dirección ficticia 04, Lima Norte','99999994','Repuestos Textiles Demo S.A.C.','Gerente Demo 04','20999999994','000000004','2026-12-02 02:19:12.881519');
/*!40000 ALTER TABLE `proveedores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `address` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `first_name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `last_name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `role` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_users_email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'none','2026-12-01 20:28:33.758000','rousguevara@gmail.com','Rousmery','Guevara','$2a$10$4IAbGxtZjQNHWzmq0FnPGeHoRT6wtkR4GXIPtkyP3l/QTpZrn62Be','987456859','administrador');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'comercial_huguito'
--

--
-- Dumping routines for database 'comercial_huguito'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-02 14:12:28
