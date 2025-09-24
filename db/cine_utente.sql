-- MySQL dump 10.13  Distrib 8.0.18, for Win64 (x86_64)
--
-- Host: localhost    Database: cine
-- ------------------------------------------------------
-- Server version	5.7.28-log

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
-- Table structure for table `utente`
--

DROP TABLE IF EXISTS `utente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `utente` (
  `ID` bigint(20) NOT NULL AUTO_INCREMENT,
  `nome` varchar(50) NOT NULL,
  `cognome` varchar(50) NOT NULL,
  `PASSWORD_H` varchar(255) NOT NULL,
  `INTRODUZIONE` varchar(200) DEFAULT NULL,
  `email` varchar(50) NOT NULL,
  `website` varchar(50) DEFAULT NULL,
  `RUOLO` bigint(20) NOT NULL,
  `nomeazienda` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`ID`),
  UNIQUE KEY `EMAIL` (`email`),
  KEY `RUOLO` (`RUOLO`),
  CONSTRAINT `utente_ibfk_1` FOREIGN KEY (`RUOLO`) REFERENCES `ruolo` (`ID`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `utente`
--

LOCK TABLES `utente` WRITE;
/*!40000 ALTER TABLE `utente` DISABLE KEYS */;
INSERT INTO `utente` VALUES (1,'john','Doe','a51dda7c7ff50b61eaea0444371f4a6a9301e501','ciao sono John','john@gmail.com','www.john.it',2,NULL),(4,'jason','jason','$2a$10$0byUzNXzUlF6MrOOf.kkg.pnONIkK2o4P1oVBbITF8aHJ71CyhEOu','jason','jason@jason.com','jason',2,''),(5,'jason','jason','$2a$10$dTLA1pGMEMy5dd4lHsZRXe7PNlY9XHMjH2SgZAT3rtumqqlW./kxK','jason','jason@ja.com','jason.com',1,''),(9,'jack','jacky','$2a$10$T1oTu5u4fYv3.YM71E3qbeZtRzYWxwuKkIpNgCzmXo2DLvp/cy.Wa','ciao ','jack@gmail.com','',1,''),(10,'chris','cr','$2a$10$K5tSTpH0rBmFQ9.v1idFwOPJE0KQPaWrvorRTjoH1hSEUSqKzMi6u','ciaoo','chris@gmail.com','',1,''),(12,'jonathan','jonathan','$2a$10$9evpSupamRmIDoGHk78gbuyiIvIreT2pDpaMuZxmL3QGWg1dV69nW','','jona@gmail.com','',2,''),(20,'enzo','enzucc','$2a$10$0ruBxARH7pNEouQuLsPTauDnt9CPXIBM/PvnicKIjjLfN51Ib5U4O','','enzo@gmail.com','enzo.it',3,''),(22,'jess','jess','$2a$10$AMNovK26SU8pBHh9EXmC5erB9S7UFva9XmEDoaPB4TzWw0hekpnTO','','jess@gmail.com','',3,'');
/*!40000 ALTER TABLE `utente` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-24 12:47:20
