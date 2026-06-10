-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: gowildlifepark
-- ------------------------------------------------------
-- Server version	9.7.0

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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ '29c5e57d-43ce-11f1-bedb-f43909d9cb55:1-105';

--
-- Table structure for table `animal`
--

DROP TABLE IF EXISTS `animal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `animal` (
  `AnimalID` varchar(10) NOT NULL,
  `AnimalName` varchar(50) NOT NULL,
  `Gender` varchar(10) DEFAULT NULL,
  `YearOfArrival` int NOT NULL,
  `SpeciesID` varchar(10) DEFAULT NULL,
  `KeeperID` varchar(10) NOT NULL,
  `EnclosureID` varchar(10) NOT NULL,
  `DietID` varchar(10) NOT NULL,
  PRIMARY KEY (`AnimalID`),
  KEY `SpeciesID` (`SpeciesID`),
  KEY `KeeperID` (`KeeperID`),
  KEY `EnclosureID` (`EnclosureID`),
  KEY `DietID` (`DietID`),
  CONSTRAINT `animal_ibfk_1` FOREIGN KEY (`SpeciesID`) REFERENCES `species` (`SpeciesID`),
  CONSTRAINT `animal_ibfk_2` FOREIGN KEY (`KeeperID`) REFERENCES `keeper` (`KeeperID`),
  CONSTRAINT `animal_ibfk_3` FOREIGN KEY (`EnclosureID`) REFERENCES `enclosure` (`EnclosureID`),
  CONSTRAINT `animal_ibfk_4` FOREIGN KEY (`DietID`) REFERENCES `diet` (`DietID`),
  CONSTRAINT `animal_chk_1` CHECK ((`Gender` in (_utf8mb4'M',_utf8mb4'F'))),
  CONSTRAINT `animal_chk_2` CHECK ((`YearOfArrival` between 1900 and 2026))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `animal`
--

LOCK TABLES `animal` WRITE;
/*!40000 ALTER TABLE `animal` DISABLE KEYS */;
INSERT INTO `animal` VALUES ('A10','Gavin','M',2015,'S10','K2','E5','D2'),('A11','Lucy','F',2011,'S11','K3','E4','D3'),('A12','Robbie','M',2017,'S12','K3','E5','D1'),('A13','Laura','F',2018,'S13','K3','E3','D3'),('A14','Casey','F',2013,'S14','K3','E5','D2'),('A15','Trevor','M',2000,'S15','K3','E3','D1'),('A16','Polly','F',2017,'S16','K4','E2','D1'),('A17','Sarah','F',2015,'S17','K4','E2','D1'),('A18','Stan','M',2018,'S18','K4','E3','D1'),('A19','Kara','F',2001,'S19','K4','E4','D2'),('A20','Henry','M',2003,'S20','K4','E3','D2'),('A22','Eliza','F',2003,'S8','K2','E4','D2'),('A23','George','M',2000,NULL,'K1','E2','D1'),('A24','Carlos','M',2017,NULL,'K2','E3','D3'),('A25','Lenie','F',2015,NULL,'K3','E4','D3'),('A26','Roberta','F',2018,NULL,'K3','E5','D1'),('A27','Peter','M',2001,NULL,'K4','E2','D1'),('A28','Percy','M',2003,NULL,'K4','E2','D1'),('A29','Petal','F',2003,NULL,'K4','E2','D1'),('A3','Geoffrey','M',2018,'S3','K1','E2','D1'),('A30','Sammie','F',2013,NULL,'K4','E3','D1'),('A31','Lionel','M',2016,NULL,'K3','E4','D3'),('A32','Gertrude','F',2012,NULL,'K1','E2','D1'),('A33','Olive','F',2015,NULL,'K1','E1','D1'),('A34','Ossie','M',2011,NULL,'K1','E1','D1'),('A35','Lena','F',2017,NULL,'K3','E3','D3'),('A36','Rommy','F',2018,NULL,'K2','E3','D2'),('A37','Tulisa','F',2013,NULL,'K3','E3','D1'),('A38','Chrissie','F',2000,NULL,'K2','E3','D3'),('A39','Elsie','F',2017,NULL,'K2','E4','D2'),('A4','Oliver','M',2011,'S4','K1','E1','D1'),('A40','Colin','M',2015,NULL,'K2','E3','D3'),('A41','Hattie','F',2018,NULL,'K4','E3','D2'),('A42','Robbie','M',2017,NULL,'K2','E3','D2'),('A43','Luna','F',2018,NULL,'K3','E4','D3'),('A44','Rebbi','M',2013,NULL,'K3','E5','D1'),('A45','Penni','F',2000,NULL,'K4','E2','D1'),('A46','Emmie','F',2000,NULL,'K2','E4','D2'),('A47','Lope','M',2017,NULL,'K3','E3','D3'),('A48','Cressida','F',2015,NULL,'K3','E5','D2'),('A49','Tommy','M',2018,NULL,'K3','E3','D1'),('A50','Gareth','M',2017,NULL,'K1','E2','D1'),('A6','Roger','M',2000,'S6','K2','E3','D2'),('A7','Clive','M',2013,'S7','K2','E3','D3'),('A8','Eddie','M',2016,'S8','K2','E4','D2'),('A9','Arnie','M',2012,'S9','K2','E5','D1');
/*!40000 ALTER TABLE `animal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `diet`
--

DROP TABLE IF EXISTS `diet`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `diet` (
  `DietID` varchar(10) NOT NULL,
  `DietType` varchar(20) NOT NULL,
  `NoOfFeedsPerDay` int NOT NULL,
  PRIMARY KEY (`DietID`),
  CONSTRAINT `diet_chk_1` CHECK ((`DietType` in (_utf8mb4'Omnivore',_utf8mb4'Herbivore',_utf8mb4'Carnivore'))),
  CONSTRAINT `diet_chk_2` CHECK ((`NoOfFeedsPerDay` between 1 and 10))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `diet`
--

LOCK TABLES `diet` WRITE;
/*!40000 ALTER TABLE `diet` DISABLE KEYS */;
INSERT INTO `diet` VALUES ('D1','Omnivore',6),('D2','Herbivore',6),('D3','Carnivore',4);
/*!40000 ALTER TABLE `diet` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `enclosure`
--

DROP TABLE IF EXISTS `enclosure`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `enclosure` (
  `EnclosureID` varchar(10) NOT NULL,
  `EnclosureType` varchar(30) NOT NULL,
  `EnclosureLocation` varchar(20) NOT NULL,
  PRIMARY KEY (`EnclosureID`),
  CONSTRAINT `enclosure_chk_1` CHECK ((`EnclosureType` in (_utf8mb4'Glass',_utf8mb4'Moat',_utf8mb4'Fence',_utf8mb4'Walled',_utf8mb4'Pen'))),
  CONSTRAINT `enclosure_chk_2` CHECK ((`EnclosureLocation` in (_utf8mb4'North',_utf8mb4'South',_utf8mb4'East',_utf8mb4'West')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `enclosure`
--

LOCK TABLES `enclosure` WRITE;
/*!40000 ALTER TABLE `enclosure` DISABLE KEYS */;
INSERT INTO `enclosure` VALUES ('E1','Moat','North'),('E2','Glass','North'),('E3','Fence','South'),('E4','Walled','South'),('E5','Pen','South');
/*!40000 ALTER TABLE `enclosure` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `keeper`
--

DROP TABLE IF EXISTS `keeper`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `keeper` (
  `KeeperID` varchar(10) NOT NULL,
  `KeeperName` varchar(50) NOT NULL,
  `KeeperDoB` date NOT NULL,
  `KeeperRank` varchar(20) NOT NULL,
  PRIMARY KEY (`KeeperID`),
  CONSTRAINT `keeper_chk_1` CHECK ((`KeeperRank` in (_utf8mb4'Senior',_utf8mb4'Standard',_utf8mb4'Junior')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `keeper`
--

LOCK TABLES `keeper` WRITE;
/*!40000 ALTER TABLE `keeper` DISABLE KEYS */;
INSERT INTO `keeper` VALUES ('K1','Dave','2064-06-18','Senior'),('K2','Kayden','1985-01-21','Junior'),('K3','Suki','1998-08-09','Standard'),('K4','Temi','2000-04-16','Senior');
/*!40000 ALTER TABLE `keeper` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `species`
--

DROP TABLE IF EXISTS `species`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `species` (
  `SpeciesID` varchar(10) NOT NULL,
  `SpeciesType` varchar(50) NOT NULL,
  `SpeciesGroup` varchar(30) NOT NULL,
  `Lifestyle` varchar(30) DEFAULT NULL,
  `ConservationStatus` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`SpeciesID`),
  CONSTRAINT `species_chk_1` CHECK ((`Lifestyle` in (_utf8mb4'Troop',_utf8mb4'Solitary',_utf8mb4'Social',_utf8mb4'Herd',_utf8mb4'Pride',_utf8mb4'Group'))),
  CONSTRAINT `species_chk_2` CHECK ((`ConservationStatus` in (_utf8mb4'Threatened',_utf8mb4'Critically Endangered',_utf8mb4'Vulnerable',_utf8mb4'Endangered',_utf8mb4'Least Concern')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `species`
--

LOCK TABLES `species` WRITE;
/*!40000 ALTER TABLE `species` DISABLE KEYS */;
INSERT INTO `species` VALUES ('S10','Giant Tortoise','Reptile','Herd','Vulnerable'),('S11','Lion','Mammal','Pride','Vulnerable'),('S12','Raccoon','Mammal','Solitary','Least Concern'),('S13','Leopard','Mammal','Solitary','Threatened'),('S14','Chinchilla','Mammal','Solitary','Endangered'),('S15','Tamarin','Mammal','Troop','Critically Endangered'),('S16','Penguin','Bird','Group','Threatened'),('S17','Sea Turtle','Reptile','Solitary','Endangered'),('S18','Sloth','Mammal','Solitary','Endangered'),('S19','Kakapo','Bird','Solitary','Endangered'),('S20','Hippopotamus','Mammal','Herd','Vulnerable'),('S3','Gorilla','Mammal','Troop','Threatened'),('S4','Orang-utan','Mammal','Solitary','Critically Endangered'),('S6','Rhinoceros','Mammal','Solitary','Critically Endangered'),('S7','Crocodile','Reptile','Social','Vulnerable'),('S8','Elephant','Mammal','Herd','Threatened'),('S9','Armadillo','Mammal','Solitary','Endangered');
/*!40000 ALTER TABLE `species` ENABLE KEYS */;
UNLOCK TABLES;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-10 15:38:06
