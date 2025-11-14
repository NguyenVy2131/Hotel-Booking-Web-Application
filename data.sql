CREATE DATABASE  IF NOT EXISTS `hotelbooking` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `hotelbooking`;
-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: localhost    Database: hotelbooking
-- ------------------------------------------------------
-- Server version	8.0.42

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
-- Table structure for table `amenity`
--

DROP TABLE IF EXISTS `amenity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `amenity` (
  `amenity_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`amenity_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `amenity`
--

LOCK TABLES `amenity` WRITE;
/*!40000 ALTER TABLE `amenity` DISABLE KEYS */;
INSERT INTO `amenity` VALUES (1,'WiFi'),(2,'TV'),(3,'Bathtub'),(4,'Mini Bar'),(5,'Balcony'),(6,'Breakfast'),(7,'Air Conditioner');
/*!40000 ALTER TABLE `amenity` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `booking`
--

DROP TABLE IF EXISTS `booking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking` (
  `booking_id` int NOT NULL AUTO_INCREMENT,
  `check_in_date` date DEFAULT NULL,
  `check_out_date` date DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `status` enum('CANCELLED','CHECKED_IN','CHECKED_OUT','CONFIRMED','PENDING') DEFAULT NULL,
  `total_price` double NOT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `room_id` int NOT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`booking_id`),
  KEY `FKq83pan5xy2a6rn0qsl9bckqai` (`room_id`),
  KEY `FKkgseyy7t56x7lkjgu3wah5s3t` (`user_id`),
  CONSTRAINT `FKkgseyy7t56x7lkjgu3wah5s3t` FOREIGN KEY (`user_id`) REFERENCES `user` (`user_id`),
  CONSTRAINT `FKq83pan5xy2a6rn0qsl9bckqai` FOREIGN KEY (`room_id`) REFERENCES `room` (`room_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `booking`
--

LOCK TABLES `booking` WRITE;
/*!40000 ALTER TABLE `booking` DISABLE KEYS */;
/*!40000 ALTER TABLE `booking` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment`
--

DROP TABLE IF EXISTS `payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment` (
  `payment_id` int NOT NULL AUTO_INCREMENT,
  `amount` double NOT NULL,
  `payment_date` datetime(6) DEFAULT NULL,
  `payment_status` enum('FAILED','PAID','PENDING','REFUNDED','UNPAID') DEFAULT NULL,
  `payment_type` enum('BANK_TRANSFER','CASH','CREDIT_CARD','E_WALLET') DEFAULT NULL,
  `booking_id` int DEFAULT NULL,
  PRIMARY KEY (`payment_id`),
  UNIQUE KEY `UKku02qy6369hn9uhy3n7jk9v6e` (`booking_id`),
  CONSTRAINT `FKqewrl4xrv9eiad6eab3aoja65` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`booking_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment`
--

LOCK TABLES `payment` WRITE;
/*!40000 ALTER TABLE `payment` DISABLE KEYS */;
/*!40000 ALTER TABLE `payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role`
--

DROP TABLE IF EXISTS `role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role` (
  `role_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role`
--

LOCK TABLES `role` WRITE;
/*!40000 ALTER TABLE `role` DISABLE KEYS */;
INSERT INTO `role` VALUES (1,'ADMIN'),(2,'CLIENT'),(3,'VISITOR');
/*!40000 ALTER TABLE `role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `room`
--

DROP TABLE IF EXISTS `room`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `room` (
  `room_id` int NOT NULL AUTO_INCREMENT,
  `capacity` int NOT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `is_active` bit(1) NOT NULL,
  `price` double NOT NULL,
  `room_number` varchar(255) DEFAULT NULL,
  `room_type` varchar(255) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `view_type` varchar(255) DEFAULT NULL,
  `number_of_bed` int NOT NULL,
  `room_name` varchar(255) DEFAULT NULL,
  `status` enum('AVAILABLE','MAINTENANCE','OCCUPIED','RESERVED') DEFAULT NULL,
  PRIMARY KEY (`room_id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `room`
--

LOCK TABLES `room` WRITE;
/*!40000 ALTER TABLE `room` DISABLE KEYS */;
INSERT INTO `room` VALUES (1,2,'2025-08-01 14:04:22.000000','Spacious deluxe room with sea view.',_binary '',120,'A101','Deluxe','2025-08-11 14:04:22.000000','Sea View',1,'Deluxe Sea View','AVAILABLE'),(2,3,'2025-08-04 14:04:22.000000','Modern executive room with city view.',_binary '',90,'A102','Executive','2025-08-11 14:04:22.000000','City View',2,'Executive City View','AVAILABLE'),(3,2,'2025-08-06 14:04:22.000000','Affordable standard room with garden view.',_binary '',60,'B201','Standard','2025-08-11 14:04:22.000000','Garden View',1,'Standard Garden View','AVAILABLE'),(4,2,'2025-07-30 14:04:22.000000','Luxurious suite with direct ocean front view.',_binary '',200,'C301','Deluxe','2025-08-11 14:04:22.000000','Ocean View',1,'Suite Ocean Front','AVAILABLE'),(5,4,'2025-08-03 14:04:22.000000','Spacious family room with private garden access.',_binary '',150,'B202','Standard','2025-08-11 14:04:22.000000','Garden View',3,'Family Garden View','AVAILABLE'),(6,4,'2025-07-27 14:04:22.000000','Top-floor penthouse with stunning city skyline.',_binary '',300,'D401','Executive','2025-08-11 14:04:22.000000','City View',2,'Penthouse City Skyline','AVAILABLE'),(7,2,'2025-08-07 14:04:22.000000','Cozy standard room with city view.',_binary '',70,'B203','Standard','2025-08-11 14:04:22.000000','City View',1,'Standard City View','AVAILABLE'),(8,3,'2025-08-02 14:04:22.000000','Executive room with ocean breeze and balcony.',_binary '',110,'A103','Executive','2025-08-11 14:04:22.000000','Ocean View',2,'Executive Ocean Breeze','AVAILABLE'),(9,2,'2025-08-05 14:04:22.000000','Deluxe room with panoramic mountain view.',_binary '',130,'E501','Deluxe','2025-08-11 14:04:22.000000','Mountain View',1,'Deluxe Mountain View','AVAILABLE'),(16,1,'2025-08-16 04:58:46.486402','ds',_binary '',88,'555','Suite','2025-08-16 04:58:46.486402','Sea View',1,'demo','AVAILABLE'),(17,1,'2025-08-16 05:02:57.733367','dfh',_binary '',99,'555','Suite','2025-08-16 05:02:57.733367','Sea View',1,'demo','AVAILABLE'),(18,2,'2025-08-16 05:08:17.130221','tr',_binary '',111,'555','Suite','2025-08-16 05:08:17.130221','Sea View',1,'demo','AVAILABLE');
/*!40000 ALTER TABLE `room` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `room_amenities`
--

DROP TABLE IF EXISTS `room_amenities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `room_amenities` (
  `room_id` int NOT NULL,
  `amenity_id` int NOT NULL,
  KEY `FK28uamxr8f5b5ix6rsx4p3xp88` (`amenity_id`),
  KEY `FK5hjyttdqm1931pct5kaix8d6x` (`room_id`),
  CONSTRAINT `FK28uamxr8f5b5ix6rsx4p3xp88` FOREIGN KEY (`amenity_id`) REFERENCES `amenity` (`amenity_id`),
  CONSTRAINT `FK5hjyttdqm1931pct5kaix8d6x` FOREIGN KEY (`room_id`) REFERENCES `room` (`room_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `room_amenities`
--

LOCK TABLES `room_amenities` WRITE;
/*!40000 ALTER TABLE `room_amenities` DISABLE KEYS */;
INSERT INTO `room_amenities` VALUES (1,1),(1,2),(1,3),(2,1),(2,2),(2,3),(3,1),(3,2),(3,3),(4,1),(4,2),(4,3),(5,1),(5,2),(5,3),(6,1),(6,2),(6,3),(7,1),(7,2),(7,3),(8,1),(8,2),(8,3),(9,1),(9,2),(9,3),(1,4),(3,4),(5,4),(7,4),(9,4),(16,1),(17,2),(18,1);
/*!40000 ALTER TABLE `room_amenities` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `room_image`
--

DROP TABLE IF EXISTS `room_image`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `room_image` (
  `image_id` int NOT NULL AUTO_INCREMENT,
  `created_at` datetime(6) DEFAULT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `room_id` int NOT NULL,
  `is_avatar` bit(1) NOT NULL,
  PRIMARY KEY (`image_id`),
  KEY `FKcme41omxvwoj00bhqk7fwt70v` (`room_id`),
  CONSTRAINT `FKcme41omxvwoj00bhqk7fwt70v` FOREIGN KEY (`room_id`) REFERENCES `room` (`room_id`)
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `room_image`
--

LOCK TABLES `room_image` WRITE;
/*!40000 ALTER TABLE `room_image` DISABLE KEYS */;
INSERT INTO `room_image` VALUES (1,'2025-08-11 15:33:49.000000','Detail0.png',1,_binary ''),(2,'2025-08-11 15:33:49.000000','Detail2.png',1,_binary '\0'),(3,'2025-08-11 15:33:49.000000','Detail3.png',1,_binary '\0'),(4,'2025-08-11 15:33:49.000000','Detail4.png',1,_binary '\0'),(5,'2025-08-11 15:33:49.000000','Detail0.png',2,_binary ''),(6,'2025-08-11 15:33:49.000000','Detail2.png',2,_binary '\0'),(7,'2025-08-11 15:33:49.000000','Detail3.png',2,_binary '\0'),(8,'2025-08-11 15:33:49.000000','Detail4.png',2,_binary '\0'),(9,'2025-08-11 15:33:49.000000','Detail0.png',3,_binary ''),(10,'2025-08-11 15:33:49.000000','Detail2.png',3,_binary '\0'),(11,'2025-08-11 15:33:49.000000','Detail3.png',3,_binary '\0'),(12,'2025-08-11 15:33:49.000000','Detail4.png',3,_binary '\0'),(13,'2025-08-11 15:33:49.000000','Detail0.png',4,_binary ''),(14,'2025-08-11 15:33:49.000000','Detail2.png',4,_binary '\0'),(15,'2025-08-11 15:33:49.000000','Detail3.png',4,_binary '\0'),(16,'2025-08-11 15:33:49.000000','Detail4.png',4,_binary '\0'),(17,'2025-08-11 15:33:49.000000','Detail0.png',5,_binary ''),(18,'2025-08-11 15:33:49.000000','Detail2.png',5,_binary '\0'),(19,'2025-08-11 15:33:49.000000','Detail3.png',5,_binary '\0'),(20,'2025-08-11 15:33:49.000000','Detail4.png',5,_binary '\0'),(21,'2025-08-11 15:33:49.000000','Detail0.png',6,_binary ''),(22,'2025-08-11 15:33:49.000000','Detail2.png',6,_binary '\0'),(23,'2025-08-11 15:33:49.000000','Detail3.png',6,_binary '\0'),(24,'2025-08-11 15:33:49.000000','Detail4.png',6,_binary '\0'),(25,'2025-08-11 15:33:49.000000','Detail0.png',7,_binary ''),(26,'2025-08-11 15:33:49.000000','Detail2.png',7,_binary '\0'),(27,'2025-08-11 15:33:49.000000','Detail3.png',7,_binary '\0'),(28,'2025-08-11 15:33:49.000000','Detail4.png',7,_binary '\0'),(29,'2025-08-11 15:33:49.000000','Detail0.png',8,_binary ''),(30,'2025-08-11 15:33:49.000000','Detail2.png',8,_binary '\0'),(31,'2025-08-11 15:33:49.000000','Detail3.png',8,_binary '\0'),(32,'2025-08-11 15:33:49.000000','Detail4.png',8,_binary '\0'),(33,'2025-08-11 15:33:49.000000','Detail0.png',9,_binary ''),(34,'2025-08-11 15:33:49.000000','Detail2.png',9,_binary '\0'),(35,'2025-08-11 15:33:49.000000','Detail3.png',9,_binary '\0'),(36,'2025-08-11 15:33:49.000000','Detail4.png',9,_binary '\0'),(37,NULL,'295fc589-bd1f-4b55-a3b5-79e0ab28cf5d.jpg',16,_binary ''),(38,NULL,'889a7f85-bc0e-4096-9322-daf67ffb24e3.jpg',17,_binary ''),(39,NULL,'14589b7a-565a-4168-8025-45228d53b8fe.jpg',18,_binary '');
/*!40000 ALTER TABLE `room_image` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `address` varchar(255) DEFAULT NULL,
  `avatar_url` varchar(255) DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `enabled` bit(1) NOT NULL,
  `first_name` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `role_id` int NOT NULL,
  PRIMARY KEY (`user_id`),
  KEY `FKn82ha3ccdebhokx3a8fgdqeyy` (`role_id`),
  CONSTRAINT `FKn82ha3ccdebhokx3a8fgdqeyy` FOREIGN KEY (`role_id`) REFERENCES `role` (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'Hanoi, Vietnam',NULL,'2025-08-18 20:18:57.000000','admin@hotel.com',_binary '','System','Admin','admin123','0123456789','2025-08-18 20:18:57.000000',1),(2,'HCMC, Vietnam',NULL,'2025-08-18 20:18:57.000000','client1@gmail.com',_binary '','Nguyen','An','client123','0987654321','2025-08-18 20:18:57.000000',2),(3,'Danang, Vietnam',NULL,'2025-08-18 20:18:57.000000','client2@gmail.com',_binary '','Tran','Binh','client456','0911222333','2025-08-18 20:18:57.000000',2);
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-18 21:19:10
