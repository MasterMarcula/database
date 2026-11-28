CREATE DATABASE  IF NOT EXISTS `bitacora_cruceros` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `bitacora_cruceros`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: bitacora_cruceros
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `destinos`
--

DROP TABLE IF EXISTS `destinos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `destinos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pais` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `region_id` int NOT NULL,
  `descripcion` text COLLATE utf8mb4_unicode_ci,
  `imagen_url` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `duracion_escala_hs` decimal(5,2) DEFAULT NULL,
  `popularidad` decimal(5,2) DEFAULT '0.00',
  `activo` tinyint(1) DEFAULT '1',
  `fecha_creacion` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_destinos_nombre` (`nombre`),
  KEY `idx_destinos_region` (`region_id`),
  KEY `idx_destinos_pais` (`pais`),
  CONSTRAINT `fk_destinos_regiones` FOREIGN KEY (`region_id`) REFERENCES `regiones` (`id`),
  CONSTRAINT `chk_duracion` CHECK (((`duracion_escala_hs` is null) or (`duracion_escala_hs` >= 0))),
  CONSTRAINT `chk_popularidad` CHECK ((`popularidad` between 0 and 100))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `destinos`
--

LOCK TABLES `destinos` WRITE;
/*!40000 ALTER TABLE `destinos` DISABLE KEYS */;
INSERT INTO `destinos` VALUES (1,'Valencia','España',1,'Ciudad mediterranea famosa por su gastronomia, arquitectura y playas.','https://images.unsplash.com/photo-1593424436233-4b8a5f5f3f5e',8.00,95.00,1,'2026-11-25 18:08:56'),(2,'Barcelona','España',1,'Ciudad conocida por la Sagrada Familia y su arquitectura modernista.','',10.00,98.00,1,'2026-11-25 18:08:56'),(3,'Civitavecchia','Italia',1,'Puerto de acceso a la ciudad de Roma.','',9.00,90.00,1,'2026-11-25 18:08:56'),(4,'San Juan','Puerto Rico',2,'Ciudad caribeña con historia colonial y playas tropicales.','',7.00,92.00,1,'2026-11-25 18:08:56'),(5,'Nápoles','Italia',1,'Ciudad italiana famosa por su gastronomía, su centro histórico y su proximidad al volcán Vesubio y las ruinas de Pompeya.','https://images.openai.com/static-rsc-4/-TLXMetCvuZsaexc-b8fr_c5KuaB1Jv9F7kemskzstF2HVuLZwd3YQe7o8ozCfjeNoUdKCu73D4_NP556AWEztnja23XyPPUpjy9TFz5k_C6M3O4fAU24ErWK-fi_Wu31Ke-nMRFH1-sQjfdY---KNtrVFFLkbhI3JV0ftTZDBCJUbVI3PGR4sXHeF2vBWVy?purpose=fullsize',11.00,97.00,1,'2026-11-25 19:36:53'),(6,'Marsella','Francia',1,'Ciudad portuaria francesa conocida por su historia, su gastronomía y su antiguo puerto.',NULL,8.00,95.00,0,'2026-11-25 22:14:49');
/*!40000 ALTER TABLE `destinos` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-25 23:46:48
