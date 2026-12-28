/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.11.20-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: medusas_db
-- ------------------------------------------------------
-- Server version	10.11.20-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `especies`
--

DROP TABLE IF EXISTS `especies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `especies` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nombre_comun` varchar(120) NOT NULL,
  `nombre_cientifico` varchar(150) NOT NULL,
  `clase` varchar(60) NOT NULL,
  `peligrosidad` enum('Baja','Moderada','Alta','Extrema') NOT NULL DEFAULT 'Moderada',
  `habitat` varchar(150) NOT NULL,
  `bioluminiscente` tinyint(1) NOT NULL DEFAULT 0,
  `imagen` varchar(150) DEFAULT NULL,
  `descripcion` text DEFAULT NULL,
  `creado_en` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `especies`
--

LOCK TABLES `especies` WRITE;
/*!40000 ALTER TABLE `especies` DISABLE KEYS */;
INSERT INTO `especies` VALUES
(1,'Medusa luna','Aurelia aurita','Scyphozoa','Baja','Aguas costeras templadas y frías',0,'luna.jpg','Campana translúcida en forma de plato con cuatro anillos visibles en su interior. Su picadura suele ser inofensiva para humanos.','2026-12-28 18:43:17'),
(2,'Medusa inmortal','Turritopsis dohrnii','Hydrozoa','Baja','Mar Mediterráneo y aguas templadas',0,'inmortal.jpg','Conocida por su capacidad de revertir su ciclo celular a fase de pólipo bajo condiciones de estrés o envejecimiento.','2026-12-28 18:43:17'),
(3,'Avispa de mar','Chironex fleckeri','Cubozoa','Extrema','Indo-Pacífico tropical',0,'avispa.jpg','Cubomedusa de cuerpo casi transparente y tentáculos largos altamente urticantes. Una de las criaturas marinas más venenosas.','2026-12-28 18:43:17'),
(4,'Medusa peine o de cristal','Aequorea victoria','Hydrozoa','Baja','Océano Pacífico norte',1,'cristal.jpg','Famosa por su bioluminiscencia y por la proteína fluorescente verde (GFP) utilizada en investigación científica.','2026-12-28 18:43:17'),
(5,'Medusa melena de león','Cyanea capillata','Scyphozoa','Alta','Atlántico norte y océano Ártico',0,'melena.jpg','Una de las medusas más grandes conocidas, con cientos de tentáculos finos que pueden alcanzar decenas de metros.','2026-12-28 18:43:17');
/*!40000 ALTER TABLE `especies` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-28 18:38:08
