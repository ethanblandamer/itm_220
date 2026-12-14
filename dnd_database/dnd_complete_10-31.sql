-- MySQL dump 10.13  Distrib 8.0.34, for Win64 (x86_64)
--
-- Host: localhost    Database: dnd_workout_system
-- ------------------------------------------------------
-- Server version	8.0.34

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
-- Table structure for table `character`
--

DROP TABLE IF EXISTS `character`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `character` (
  `character_id` int NOT NULL AUTO_INCREMENT,
  `character_name` varchar(45) NOT NULL,
  `user_id` int NOT NULL,
  `class_id` int NOT NULL,
  `current_level_id` int NOT NULL,
  PRIMARY KEY (`character_id`),
  KEY `fk_character_user1_idx` (`user_id`),
  KEY `fk_character_class1_idx` (`class_id`),
  KEY `fk_character_current_level1_idx` (`current_level_id`),
  CONSTRAINT `fk_character_class1` FOREIGN KEY (`class_id`) REFERENCES `class` (`class_id`),
  CONSTRAINT `fk_character_current_level1` FOREIGN KEY (`current_level_id`) REFERENCES `current_level` (`current_level_id`),
  CONSTRAINT `fk_character_user1` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `character`
--

LOCK TABLES `character` WRITE;
/*!40000 ALTER TABLE `character` DISABLE KEYS */;
INSERT INTO `character` VALUES (1,'Thorin',1,1,2),(2,'Elara',2,2,3),(3,'Kael',3,3,1),(4,'Lyra',4,4,2),(5,'Borin',5,5,4),(6,'Garrick',6,7,1),(7,'Mira',7,8,2),(8,'Cedric',8,9,3),(9,'Arwen',1,7,4),(10,'Darius',2,8,5),(11,'Seraphina',3,9,2),(12,'Roland',4,7,1),(13,'Nyla',5,8,3),(14,'Theron',6,9,4),(15,'Isolde',7,7,5),(16,'Brennan',8,8,2),(17,'Celeste',1,9,3),(18,'Alaric',2,7,1),(19,'Freya',3,8,4),(20,'Orin',4,9,5),(21,'Vivienne',5,7,2),(22,'Tobias',6,8,3),(23,'Liora',7,9,1),(24,'Magnus',8,7,4),(25,'Elowen',1,8,5),(26,'Aldric',1,1,1),(27,'Selene',2,2,2),(28,'Ronan',3,3,3),(29,'Talia',4,4,4),(30,'Grimm',5,5,5),(31,'Piper',1,6,2),(32,'Eamon',2,1,3),(33,'Luna',3,2,4),(34,'Dorian',4,3,5),(35,'Freya',5,4,1),(36,'Kellan',1,5,3),(37,'Maribel',2,6,4),(38,'Owen',3,1,5),(39,'Rosalie',4,2,1),(40,'Vance',5,3,2);
/*!40000 ALTER TABLE `character` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `class`
--

DROP TABLE IF EXISTS `class`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `class` (
  `class_id` int NOT NULL AUTO_INCREMENT,
  `class_name` varchar(45) NOT NULL,
  PRIMARY KEY (`class_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `class`
--

LOCK TABLES `class` WRITE;
/*!40000 ALTER TABLE `class` DISABLE KEYS */;
INSERT INTO `class` VALUES (1,'Fighter'),(2,'Wizard'),(3,'Rogue'),(4,'Barbarian'),(5,'Ranger'),(6,'Bard'),(7,'Paladin'),(8,'Monk'),(9,'Cleric');
/*!40000 ALTER TABLE `class` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `class_has_exercise`
--

DROP TABLE IF EXISTS `class_has_exercise`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `class_has_exercise` (
  `class_id` int NOT NULL,
  `exercise_id` int NOT NULL,
  `unlock_level` varchar(45) NOT NULL,
  PRIMARY KEY (`class_id`,`exercise_id`),
  KEY `fk_class_has_exercise_exercise1_idx` (`exercise_id`),
  KEY `fk_class_has_exercise_class_idx` (`class_id`),
  CONSTRAINT `fk_class_has_exercise_class` FOREIGN KEY (`class_id`) REFERENCES `class` (`class_id`),
  CONSTRAINT `fk_class_has_exercise_exercise1` FOREIGN KEY (`exercise_id`) REFERENCES `exercise` (`exercise_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `class_has_exercise`
--

LOCK TABLES `class_has_exercise` WRITE;
/*!40000 ALTER TABLE `class_has_exercise` DISABLE KEYS */;
INSERT INTO `class_has_exercise` VALUES (1,1,'1'),(1,4,'1'),(1,6,'2'),(1,10,'1'),(1,13,'1'),(1,15,'2'),(1,19,'1'),(2,1,'1'),(2,2,'1'),(2,5,'1'),(2,7,'2'),(2,10,'2'),(2,14,'1'),(2,16,'2'),(2,19,'2'),(3,1,'2'),(3,2,'1'),(3,3,'2'),(3,4,'2'),(3,8,'1'),(3,11,'1'),(3,13,'2'),(3,17,'1'),(3,20,'1'),(4,2,'2'),(4,4,'1'),(4,5,'2'),(4,9,'1'),(4,11,'2'),(4,14,'2'),(4,18,'1'),(4,20,'2'),(5,3,'1'),(5,5,'2'),(5,6,'1'),(5,8,'2'),(5,12,'1'),(5,15,'1'),(5,17,'2'),(6,3,'2'),(6,7,'1'),(6,9,'2'),(6,12,'2'),(6,16,'1'),(6,18,'2'),(9,1,'1'),(9,6,'1'),(9,9,'2'),(9,12,'2'),(9,18,'3');
/*!40000 ALTER TABLE `class_has_exercise` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `class_has_exercise_has_current_level`
--

DROP TABLE IF EXISTS `class_has_exercise_has_current_level`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `class_has_exercise_has_current_level` (
  `class_id` int NOT NULL,
  `exercise_id` int NOT NULL,
  `current_level_id` int NOT NULL,
  `max_reps` varchar(45) NOT NULL,
  PRIMARY KEY (`class_id`,`exercise_id`,`current_level_id`),
  KEY `fk_class_has_exercise_has_current_level_current_level1_idx` (`current_level_id`),
  KEY `fk_class_has_exercise_has_current_level_class_has_exercise1_idx` (`class_id`,`exercise_id`),
  CONSTRAINT `fk_class_has_exercise_has_current_level_class_has_exercise1` FOREIGN KEY (`class_id`, `exercise_id`) REFERENCES `class_has_exercise` (`class_id`, `exercise_id`),
  CONSTRAINT `fk_class_has_exercise_has_current_level_current_level1` FOREIGN KEY (`current_level_id`) REFERENCES `current_level` (`current_level_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `class_has_exercise_has_current_level`
--

LOCK TABLES `class_has_exercise_has_current_level` WRITE;
/*!40000 ALTER TABLE `class_has_exercise_has_current_level` DISABLE KEYS */;
INSERT INTO `class_has_exercise_has_current_level` VALUES (1,1,1,'30 seconds'),(2,2,1,'1 mile'),(3,3,2,'10 reps'),(4,4,1,'45 seconds'),(5,5,2,'2 miles');
/*!40000 ALTER TABLE `class_has_exercise_has_current_level` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `current_level`
--

DROP TABLE IF EXISTS `current_level`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `current_level` (
  `current_level_id` int NOT NULL,
  PRIMARY KEY (`current_level_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `current_level`
--

LOCK TABLES `current_level` WRITE;
/*!40000 ALTER TABLE `current_level` DISABLE KEYS */;
INSERT INTO `current_level` VALUES (1),(2),(3),(4),(5);
/*!40000 ALTER TABLE `current_level` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dice`
--

DROP TABLE IF EXISTS `dice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dice` (
  `dice_id` int NOT NULL AUTO_INCREMENT,
  `dice_name` varchar(45) NOT NULL,
  PRIMARY KEY (`dice_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dice`
--

LOCK TABLES `dice` WRITE;
/*!40000 ALTER TABLE `dice` DISABLE KEYS */;
INSERT INTO `dice` VALUES (1,'d4'),(2,'d6'),(3,'d8'),(4,'d10'),(5,'d20');
/*!40000 ALTER TABLE `dice` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `difficulty_modifier_type`
--

DROP TABLE IF EXISTS `difficulty_modifier_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `difficulty_modifier_type` (
  `difficulty_modifier_type_id` int NOT NULL AUTO_INCREMENT,
  `difficulty_modifier_type_name` varchar(45) NOT NULL,
  PRIMARY KEY (`difficulty_modifier_type_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `difficulty_modifier_type`
--

LOCK TABLES `difficulty_modifier_type` WRITE;
/*!40000 ALTER TABLE `difficulty_modifier_type` DISABLE KEYS */;
INSERT INTO `difficulty_modifier_type` VALUES (1,'Time'),(2,'Distance'),(3,'Weight');
/*!40000 ALTER TABLE `difficulty_modifier_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `exercise`
--

DROP TABLE IF EXISTS `exercise`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exercise` (
  `exercise_id` int NOT NULL AUTO_INCREMENT,
  `exercise_name` varchar(45) NOT NULL,
  `difficulty_modifier_type_id` int NOT NULL,
  PRIMARY KEY (`exercise_id`),
  KEY `fk_exercise_difficulty_modifier_type1_idx` (`difficulty_modifier_type_id`),
  CONSTRAINT `fk_exercise_difficulty_modifier_type1` FOREIGN KEY (`difficulty_modifier_type_id`) REFERENCES `difficulty_modifier_type` (`difficulty_modifier_type_id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exercise`
--

LOCK TABLES `exercise` WRITE;
/*!40000 ALTER TABLE `exercise` DISABLE KEYS */;
INSERT INTO `exercise` VALUES (1,'Plank',1),(2,'Running',2),(3,'Goblet Squat',3),(4,'Wall Sit',1),(5,'Walking',2),(6,'Push-Ups',1),(7,'Cycling',2),(8,'Deadlift',3),(9,'Mountain Climbers',1),(10,'Swimming',2),(11,'Bench Press',3),(12,'Jumping Jacks',1),(13,'Hiking',2),(14,'Kettlebell Swing',3),(15,'Burpees',1),(16,'Rowing',2),(17,'Lunges',3),(18,'Crunches',1),(19,'Sprinting',2),(20,'Barbell Squat',3);
/*!40000 ALTER TABLE `exercise` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `user_name` varchar(45) NOT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'Ethan'),(2,'Sarah'),(3,'Marcus'),(4,'Olivia'),(5,'Daniel'),(6,'James'),(7,'Alyssa'),(8,'Nathan'),(9,'Edward'),(10,'Erik'),(11,'Elana');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `workout`
--

DROP TABLE IF EXISTS `workout`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `workout` (
  `workout_id` int NOT NULL AUTO_INCREMENT,
  `character_id` int NOT NULL,
  `workout_date` datetime NOT NULL,
  `notes` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`workout_id`),
  KEY `character_id` (`character_id`),
  CONSTRAINT `workout_ibfk_1` FOREIGN KEY (`character_id`) REFERENCES `character` (`character_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `workout`
--

LOCK TABLES `workout` WRITE;
/*!40000 ALTER TABLE `workout` DISABLE KEYS */;
/*!40000 ALTER TABLE `workout` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `workout_exercise`
--

DROP TABLE IF EXISTS `workout_exercise`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `workout_exercise` (
  `workout_exercise_id` int NOT NULL AUTO_INCREMENT,
  `workout_id` int NOT NULL,
  `exercise_id` int NOT NULL,
  `quantity` decimal(10,2) NOT NULL,
  `measurement_unit` varchar(20) NOT NULL,
  `sets` int DEFAULT NULL,
  PRIMARY KEY (`workout_exercise_id`),
  KEY `workout_id` (`workout_id`),
  KEY `exercise_id` (`exercise_id`),
  CONSTRAINT `workout_exercise_ibfk_1` FOREIGN KEY (`workout_id`) REFERENCES `workout` (`workout_id`),
  CONSTRAINT `workout_exercise_ibfk_2` FOREIGN KEY (`exercise_id`) REFERENCES `exercise` (`exercise_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `workout_exercise`
--

LOCK TABLES `workout_exercise` WRITE;
/*!40000 ALTER TABLE `workout_exercise` DISABLE KEYS */;
/*!40000 ALTER TABLE `workout_exercise` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-10-31 17:35:20
