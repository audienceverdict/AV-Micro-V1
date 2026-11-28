-- MySQL dump 10.13  Distrib 8.4.13, for Linux (x86_64)
--
-- Host: localhost    Database: av_identity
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
-- Current Database: `av_identity`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `av_identity` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `av_identity`;

--
-- Table structure for table `auth_locks`
--

DROP TABLE IF EXISTS `auth_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_locks` (
  `id` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_locks`
--

LOCK TABLES `auth_locks` WRITE;
/*!40000 ALTER TABLE `auth_locks` DISABLE KEYS */;
INSERT INTO `auth_locks` VALUES (0),(1),(2),(3),(4),(5),(6),(7),(8),(9),(10),(11),(12),(13),(14),(15),(16),(17),(18),(19),(20),(21),(22),(23),(24),(25),(26),(27),(28),(29),(30),(31),(32),(33),(34),(35),(36),(37),(38),(39),(40),(41),(42),(43),(44),(45),(46),(47),(48),(49),(50),(51),(52),(53),(54),(55),(56),(57),(58),(59),(60),(61),(62),(63);
/*!40000 ALTER TABLE `auth_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `otp_verifications`
--

DROP TABLE IF EXISTS `otp_verifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `otp_verifications` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `attempt_count` int NOT NULL,
  `channel` varchar(16) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `expires_at` datetime(6) NOT NULL,
  `mobile` varchar(255) NOT NULL,
  `otp_hash` varchar(255) NOT NULL,
  `registration_binding` varchar(4096) DEFAULT NULL,
  `verified` bit(1) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `otp_verifications`
--

LOCK TABLES `otp_verifications` WRITE;
/*!40000 ALTER TABLE `otp_verifications` DISABLE KEYS */;
INSERT INTO `otp_verifications` VALUES (1,1,'EMAIL','2026-11-28 16:27:25.916065','1970-01-01 00:00:00.000000','girivennapusa8@gmail.com','$2a$10$35D97lyIzMEPsW220EjuP.WUMp0ZS0JOUhBgh6HdWdjjkKFpaP50K',NULL,0x00);
/*!40000 ALTER TABLE `otp_verifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_assignment_audits`
--

DROP TABLE IF EXISTS `role_assignment_audits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_assignment_audits` (
  `id` varchar(36) NOT NULL,
  `actor_id` varchar(36) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `new_assignments` tinytext NOT NULL,
  `previous_assignments` tinytext NOT NULL,
  `user_id` varchar(36) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_assignment_audits`
--

LOCK TABLES `role_assignment_audits` WRITE;
/*!40000 ALTER TABLE `role_assignment_audits` DISABLE KEYS */;
/*!40000 ALTER TABLE `role_assignment_audits` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_roles`
--

DROP TABLE IF EXISTS `user_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_roles` (
  `user_id` varchar(36) NOT NULL,
  `role` enum('ADMIN','MOVIE_MAKER','SOCIAL_MEDIA_MANAGER','THEATER_MANAGER','USER','VERIFIER') NOT NULL,
  PRIMARY KEY (`user_id`,`role`),
  CONSTRAINT `FKhfh9dx7w3ubf1co1vdev94g3f` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_roles`
--

LOCK TABLES `user_roles` WRITE;
/*!40000 ALTER TABLE `user_roles` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_verifier_shows`
--

DROP TABLE IF EXISTS `user_verifier_shows`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_verifier_shows` (
  `user_id` varchar(36) NOT NULL,
  `show_id` varchar(36) NOT NULL,
  PRIMARY KEY (`user_id`,`show_id`),
  CONSTRAINT `FKdu8x41bkoe08g4tsdvg6swxb1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_verifier_shows`
--

LOCK TABLES `user_verifier_shows` WRITE;
/*!40000 ALTER TABLE `user_verifier_shows` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_verifier_shows` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` varchar(36) NOT NULL,
  `alternative_mobile` varchar(20) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `email_verified_at` datetime(6) DEFAULT NULL,
  `enabled` bit(1) NOT NULL,
  `mobile` varchar(20) NOT NULL,
  `mobile_verified_at` datetime(6) DEFAULT NULL,
  `name` varchar(150) NOT NULL,
  `role` enum('ADMIN','MOVIE_MAKER','SOCIAL_MEDIA_MANAGER','THEATER_MANAGER','USER','VERIFIER') NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `deleted_at` datetime(6) DEFAULT NULL,
  `version` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK63cf888pmqtt5tipcne79xsbm` (`mobile`),
  UNIQUE KEY `UK6dotkott2kjsp8vw4d0m25fb7` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES ('94b162e5-4e71-47b3-ad17-b19bef30936c',NULL,'2026-11-16 04:25:53.471923','audienceverdict@gmail.com','2026-11-26 09:55:58.164419',0x01,'+918881178888',NULL,'Administrator','ADMIN','2026-11-26 09:55:58.254678',NULL,4),('da3a51ac-1619-4bb9-98e2-7eb85921a650',NULL,'2026-11-16 09:36:52.800073','girivennapusa8@gmail.com','2026-11-28 16:28:01.076530',0x01,'+918639616977','2026-11-16 09:36:52.800089','GIRIVARDHAN REDDY VENNAPUSA','USER','2026-11-28 16:28:01.203399',NULL,8);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'av_identity'
--

--
-- Dumping routines for database 'av_identity'
--

--
-- Current Database: `av_business`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `av_business` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `av_business`;

--
-- Table structure for table `booking_seats`
--

DROP TABLE IF EXISTS `booking_seats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking_seats` (
  `booking_id` varchar(36) NOT NULL,
  `seat_id` varchar(80) DEFAULT NULL,
  KEY `FKmbi9ciapn0nvat63t0a8tv478` (`booking_id`),
  CONSTRAINT `FKmbi9ciapn0nvat63t0a8tv478` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `booking_seats`
--

LOCK TABLES `booking_seats` WRITE;
/*!40000 ALTER TABLE `booking_seats` DISABLE KEYS */;
/*!40000 ALTER TABLE `booking_seats` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bookings`
--

DROP TABLE IF EXISTS `bookings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bookings` (
  `id` varchar(36) NOT NULL,
  `attended` bit(1) NOT NULL,
  `cancellation_reason` varchar(500) DEFAULT NULL,
  `confirmation_status` enum('AUTO','CONFIRMED','PENDING') NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `date` varchar(30) NOT NULL,
  `email` varchar(180) DEFAULT NULL,
  `mobile` varchar(30) NOT NULL,
  `movie` varchar(255) NOT NULL,
  `notification` varchar(500) DEFAULT NULL,
  `screen` varchar(255) NOT NULL,
  `show_id` varchar(36) NOT NULL,
  `status` enum('CANCELLED','CONFIRMED','PENDING') NOT NULL,
  `theatre` varchar(255) NOT NULL,
  `ticket_code` varchar(32) DEFAULT NULL,
  `ticket_count` int NOT NULL,
  `time` varchar(30) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `user_id` varchar(36) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKqkqd8hq6wtsyc8fixv4ov2oi5` (`ticket_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bookings`
--

LOCK TABLES `bookings` WRITE;
/*!40000 ALTER TABLE `bookings` DISABLE KEYS */;
/*!40000 ALTER TABLE `bookings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `catalog_legacy_issues`
--

DROP TABLE IF EXISTS `catalog_legacy_issues`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `catalog_legacy_issues` (
  `id` varchar(36) NOT NULL,
  `movie_id` varchar(36) NOT NULL,
  `field_name` varchar(80) NOT NULL,
  `original_value` mediumtext NOT NULL,
  `reason` varchar(200) NOT NULL,
  `created_at` timestamp(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `catalog_legacy_issues`
--

LOCK TABLES `catalog_legacy_issues` WRITE;
/*!40000 ALTER TABLE `catalog_legacy_issues` DISABLE KEYS */;
/*!40000 ALTER TABLE `catalog_legacy_issues` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `flyway_schema_history`
--

DROP TABLE IF EXISTS `flyway_schema_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `flyway_schema_history` (
  `installed_rank` int NOT NULL,
  `version` varchar(50) DEFAULT NULL,
  `description` varchar(200) NOT NULL,
  `type` varchar(20) NOT NULL,
  `script` varchar(1000) NOT NULL,
  `checksum` int DEFAULT NULL,
  `installed_by` varchar(100) NOT NULL,
  `installed_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `execution_time` int NOT NULL,
  `success` tinyint(1) NOT NULL,
  PRIMARY KEY (`installed_rank`),
  KEY `flyway_schema_history_s_idx` (`success`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `flyway_schema_history`
--

LOCK TABLES `flyway_schema_history` WRITE;
/*!40000 ALTER TABLE `flyway_schema_history` DISABLE KEYS */;
INSERT INTO `flyway_schema_history` VALUES (1,'1','legacy movie catalog','SQL','V1__legacy_movie_catalog.sql',-1861330136,'av_business','2026-11-16 04:24:36',511,1),(2,'2','enhanced movie catalog','SQL','V2__enhanced_movie_catalog.sql',1844597109,'av_business','2026-11-16 04:32:06',911,1),(3,'3','Backfill movie profiles','JDBC','db.migration.V3__Backfill_movie_profiles',2026101001,'av_business','2026-11-16 04:32:06',11,1),(4,'4','movie interests','SQL','V4__movie_interests.sql',285949392,'av_business','2026-11-16 10:40:32',271,1),(5,'5','theatre show ratings','SQL','V5__theatre_show_ratings.sql',-459867105,'av_business','2026-11-26 06:40:50',168,1),(6,'6','movie verdicts','SQL','V6__movie_verdicts.sql',392431019,'av_business','2026-11-26 09:51:56',463,1),(7,'7','movie audience pamphlet','SQL','V7__movie_audience_pamphlet.sql',1900318073,'av_business','2026-11-26 09:51:56',274,1),(8,'8','remove movie pamphlet assignment','SQL','V8__remove_movie_pamphlet_assignment.sql',-1232138271,'av_business','2026-11-26 10:28:46',608,1);
/*!40000 ALTER TABLE `flyway_schema_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `layout_recoveries`
--

DROP TABLE IF EXISTS `layout_recoveries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `layout_recoveries` (
  `id` varchar(36) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `previous_version_id` varchar(36) DEFAULT NULL,
  `recovered_version_id` varchar(36) NOT NULL,
  `screen_id` varchar(36) NOT NULL,
  `show_id` varchar(36) DEFAULT NULL,
  `source` varchar(100) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `layout_recoveries`
--

LOCK TABLES `layout_recoveries` WRITE;
/*!40000 ALTER TABLE `layout_recoveries` DISABLE KEYS */;
/*!40000 ALTER TABLE `layout_recoveries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `layout_seats`
--

DROP TABLE IF EXISTS `layout_seats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `layout_seats` (
  `id` varchar(36) NOT NULL,
  `category` varchar(40) NOT NULL,
  `color` varchar(7) DEFAULT NULL,
  `column_number` int NOT NULL,
  `disabled` bit(1) NOT NULL,
  `label` varchar(80) NOT NULL,
  `layout_version_id` varchar(36) NOT NULL,
  `row_number` int NOT NULL,
  `seat_id` varchar(80) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_layout_seat_label` (`layout_version_id`,`label`),
  UNIQUE KEY `uk_layout_seat_position` (`layout_version_id`,`row_number`,`column_number`),
  UNIQUE KEY `uk_layout_seat_identity` (`layout_version_id`,`seat_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `layout_seats`
--

LOCK TABLES `layout_seats` WRITE;
/*!40000 ALTER TABLE `layout_seats` DISABLE KEYS */;
/*!40000 ALTER TABLE `layout_seats` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `layout_versions`
--

DROP TABLE IF EXISTS `layout_versions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `layout_versions` (
  `id` varchar(36) NOT NULL,
  `active_screen_id` varchar(36) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `name` varchar(120) NOT NULL,
  `published_at` datetime(6) DEFAULT NULL,
  `screen_id` varchar(36) NOT NULL,
  `snapshot` longtext NOT NULL,
  `status` enum('ACTIVE','ARCHIVED','DRAFT') NOT NULL,
  `version_number` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKbq4xe9t5puhhj697chgb7uup7` (`screen_id`,`version_number`),
  UNIQUE KEY `UKhe9f52mkc4i0r62bu1a77o56s` (`active_screen_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `layout_versions`
--

LOCK TABLES `layout_versions` WRITE;
/*!40000 ALTER TABLE `layout_versions` DISABLE KEYS */;
/*!40000 ALTER TABLE `layout_versions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movie_cast`
--

DROP TABLE IF EXISTS `movie_cast`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movie_cast` (
  `movie_id` varchar(36) NOT NULL,
  `cast_name` varchar(150) DEFAULT NULL,
  KEY `movie_id` (`movie_id`),
  CONSTRAINT `movie_cast_ibfk_1` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movie_cast`
--

LOCK TABLES `movie_cast` WRITE;
/*!40000 ALTER TABLE `movie_cast` DISABLE KEYS */;
INSERT INTO `movie_cast` VALUES ('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Manoj Kumar Reddy'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Manika'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Charan Kasala'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Chaithanya'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Shekar'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Srinivas Bhogireddy'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Sangitha'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','S.S. Ramanjaneyulu K'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Devi'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Vikram Mahadev'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Chiranjeevi'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Kushalini'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Kota Jairam'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Sathish Saripalli'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Ananthalaxmi'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Kutumba Rao'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Ragav Angadi'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Chakri'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Swathi'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Eshwar Kasala'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Sitha'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Shanya Kasala'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Samanvitha Pawar'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Fayaz'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Ujwal'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Veerendra Babu'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Murali'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Renuka'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Ajay'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Varma'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Sai'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Funbucket Udayraj'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Akula Rayachur Rahaman'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Sandrapalle Venkateshwarlu'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','M. Mahidhar');
/*!40000 ALTER TABLE `movie_cast` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movie_credits`
--

DROP TABLE IF EXISTS `movie_credits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movie_credits` (
  `id` varchar(36) NOT NULL,
  `movie_id` varchar(36) NOT NULL,
  `person_id` varchar(36) NOT NULL,
  `credit_type` varchar(10) NOT NULL,
  `department` varchar(100) DEFAULT NULL,
  `role_title` varchar(150) NOT NULL,
  `character_name` varchar(150) DEFAULT NULL,
  `character_description` varchar(2000) DEFAULT NULL,
  `character_image_url` varchar(2000) DEFAULT NULL,
  `character_category` varchar(30) DEFAULT NULL,
  `character_occupation` varchar(150) DEFAULT NULL,
  `character_relationships` varchar(10000) DEFAULT NULL,
  `screen_time_minutes` int DEFAULT NULL,
  `billing_order` int DEFAULT NULL,
  `is_main_cast` tinyint(1) NOT NULL DEFAULT '0',
  `is_cameo` tinyint(1) NOT NULL DEFAULT '0',
  `is_voice_role` tinyint(1) NOT NULL DEFAULT '0',
  `role_key` varchar(64) NOT NULL,
  `created_at` timestamp(6) NOT NULL,
  `updated_at` timestamp(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_credit_role` (`movie_id`,`person_id`,`role_key`),
  KEY `idx_credit_movie_order` (`movie_id`,`billing_order`),
  KEY `idx_credit_person` (`person_id`),
  CONSTRAINT `movie_credits_ibfk_1` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`id`) ON DELETE CASCADE,
  CONSTRAINT `movie_credits_ibfk_2` FOREIGN KEY (`person_id`) REFERENCES `people` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movie_credits`
--

LOCK TABLES `movie_credits` WRITE;
/*!40000 ALTER TABLE `movie_credits` DISABLE KEYS */;
INSERT INTO `movie_credits` VALUES ('0082753a-e92d-428a-ada5-70eca61f7c68','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','6ac1a7fd-4f01-4825-896e-62b1acbc2ce1','CREW','Water Department','Water Department Crew',NULL,NULL,NULL,NULL,NULL,NULL,NULL,69,0,0,0,'f18c91abd1e1c097bd53f72e3b979044e0e9de3ead392b1ae65efe31c8f0e603','2026-11-28 16:03:28.487378','2026-11-28 16:03:28.487378'),('0205e010-8eaa-4485-ae33-577266e88039','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','03487041-0168-47b8-a5b5-d6f94ef54947','CREW','VFX','Roto Artist',NULL,NULL,NULL,NULL,NULL,NULL,NULL,16,0,0,0,'9628661eef959ae630957e88f34abb0602680a2ac5b3f89ee9fe706a61551b7c','2026-11-28 16:03:28.331255','2026-11-28 16:03:28.331255'),('05bb70f4-f41b-451c-a81c-6d54e4c411c1','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','80ef38a0-b84d-46a6-a4c5-c232048d2198','CREW','VFX','3D Artist',NULL,NULL,NULL,NULL,NULL,NULL,NULL,18,0,0,0,'b7576f1df594012e712dc4a170a1f83e973db6c85a3ba9af82924a723285fe36','2026-11-28 16:03:28.332443','2026-11-28 16:03:28.332443'),('074b0282-8c5d-4a83-8d29-9247fbb57693','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','faa29b10-a581-4c4a-b772-f3b0b7b6952d','CREW','Cinematography','Director of Photography (DOP)',NULL,NULL,NULL,NULL,NULL,NULL,NULL,8,0,0,0,'a22d1e43f2230957bdcfe1621653fefd69a76b100b3ef7c6b00ec43da7e0cd8d','2026-11-28 16:03:28.324875','2026-11-28 16:03:28.324875'),('0abbbf99-d57b-4c03-8ee2-b23cd920be6b','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','7f0a7e6d-7e19-4ab1-a2c6-591d6a148a9f','CREW','Mess / Catering','Catering Crew',NULL,NULL,NULL,NULL,NULL,NULL,NULL,66,0,0,0,'180a4015eb82a5f468bdd95883681c8f5178d4e0313d65284936c111ef7a4454','2026-11-28 16:03:28.424783','2026-11-28 16:03:28.424783'),('134eb3de-f515-4926-9757-b998a35659f4','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','29df9a60-5f8d-4756-a309-687fb68fefe9','CREW','Water Department','Water Department Crew',NULL,NULL,NULL,NULL,NULL,NULL,NULL,70,0,0,0,'f18c91abd1e1c097bd53f72e3b979044e0e9de3ead392b1ae65efe31c8f0e603','2026-11-28 16:03:28.488201','2026-11-28 16:03:28.488201'),('21d09f6c-e652-4b75-9fb6-b4a9c991f273','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','0c8588b0-daa9-429e-b96b-d464e07ca81e','CREW','Production Department','Production Chief',NULL,NULL,NULL,NULL,NULL,NULL,NULL,57,0,0,0,'d0a75d385b8bea6c3c2ecc63e81749d7be82c9be20aaa4d0f5ccf209de264b8d','2026-11-28 16:03:28.418927','2026-11-28 16:03:28.418927'),('221d0122-3050-41a3-a500-1d1c4deb4029','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','a09a42c3-970a-4f95-9267-1cbe93a0ea10','CREW','Steadicam','Assistant',NULL,NULL,NULL,NULL,NULL,NULL,NULL,12,0,0,0,'191835b598e9880183af6a7f01eb1529f0cc5ef2b59d0dc8c8d6de1a569b2dbe','2026-11-28 16:03:28.327364','2026-11-28 16:03:28.327364'),('2547cf9f-5ac9-4659-a57b-428e247fca22','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','13bbb011-e4e1-4716-b986-7acf02443b88','CREW','Direction','Assistant Director',NULL,NULL,NULL,NULL,NULL,NULL,NULL,5,0,0,0,'67950184cead830bb9cc8f5f6b7316f1302f1d2cdc9d656735c179d24b949c3f','2026-11-28 16:03:28.322853','2026-11-28 16:03:28.322853'),('2675997d-64e4-4347-80ef-b47d24a1912c','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','825f1c7c-455f-4978-940e-20559b3d48e8','CREW','Rostam','Rostam Crew',NULL,NULL,NULL,NULL,NULL,NULL,NULL,50,0,0,0,'7925ec1110a7091dd06a12bd5458fb8797ffa9975f4a90bd9c38e24be8eafe9c','2026-11-28 16:03:28.398119','2026-11-28 16:03:28.398119'),('2b6ca69a-db02-446e-a38f-0a106edf9e57','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','86d5be2b-b7e4-4383-96fe-f656ff2779bd','CREW','Censor Script','Censor Script',NULL,NULL,NULL,NULL,NULL,NULL,NULL,71,0,0,0,'4fbbb373f68f0e8543458dec2eef6f416a029ddc0acd546afed88fa02793e3fe','2026-11-28 16:03:28.488817','2026-11-28 16:03:28.488817'),('2ebfe9fa-704a-4704-8f27-e7c7e814d6a3','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','5ee6fb69-0e35-4f18-abe3-40dd2dfb1ca9','CREW','Crane Department','Crane Crew',NULL,NULL,NULL,NULL,NULL,NULL,NULL,30,0,0,0,'bc09ff79fcd7fd879d1bbb865a44c369e28c3132d7ca96a4024e7dea93d2c23d','2026-11-28 16:03:28.344540','2026-11-28 16:03:28.344540'),('3003de45-3156-4df4-b48f-b46c899bd2a3','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','024242e3-052b-4a6f-aa09-a89aa97789f9','CREW','Junior Artist Department','Junior Agent',NULL,NULL,NULL,NULL,NULL,NULL,NULL,51,0,0,0,'3fd00e71792d0999cf2f5c168604dd0909df532068b03c0c5fcb317edb410e06','2026-11-28 16:03:28.398817','2026-11-28 16:03:28.398817'),('322fa5e4-925a-433b-ab11-06f4cb525810','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','64f447b8-a11d-4d3b-b1b4-f2cbe1d44742','CREW','Crane Department','Crane Crew',NULL,NULL,NULL,NULL,NULL,NULL,NULL,31,0,0,0,'bc09ff79fcd7fd879d1bbb865a44c369e28c3132d7ca96a4024e7dea93d2c23d','2026-11-28 16:03:28.344962','2026-11-28 16:03:28.344962'),('345e3b8e-5327-4599-b529-c994ad299bdc','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','a09a42c3-970a-4f95-9267-1cbe93a0ea10','CREW','VFX','Prep Artist',NULL,NULL,NULL,NULL,NULL,NULL,NULL,17,0,0,0,'b5dab96cce869ba57cd0b527f3009e758a3b293ad6510f00f955563a5d4530c1','2026-11-28 16:03:28.331837','2026-11-28 16:03:28.331837'),('3bcc43a8-f894-413d-922e-aa45abe51ca9','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','b4862c18-bd59-444b-9292-f5e7c8c7cc4a','CREW','Production Department','Production Crew',NULL,NULL,NULL,NULL,NULL,NULL,NULL,60,0,0,0,'04ddf295bb87865cf26ffdb91165c91394eb29394093180692cf41bfd4f8a565','2026-11-28 16:03:28.421590','2026-11-28 16:03:28.421590'),('3dc698fb-2b42-46cc-985e-a11dbf654fe0','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','cad4d87b-8039-40df-8b33-b5aa81833159','CREW','Lighting Department','Light Boy',NULL,NULL,NULL,NULL,NULL,NULL,NULL,39,0,0,0,'93cd7733d766fc8ed76da1cec03bcde3c32afeee6916abbf755253fe0411c7d8','2026-11-28 16:03:28.384621','2026-11-28 16:03:28.384621'),('3f08b135-22a0-4439-af68-f41b724fd18c','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','fe8f76db-a799-4211-98f8-3c8b2b998cbc','CREW','40 Feet Crane','40 Feet Crane Crew',NULL,NULL,NULL,NULL,NULL,NULL,NULL,74,0,0,0,'aa06ae63100687857f3806bc82d22afb7c0158c8c229905ccb8070bc99d6b05c','2026-11-28 16:03:28.491968','2026-11-28 16:03:28.491968'),('40386700-f03c-4892-9f5f-62efd1e33cd5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','5d87a74c-bba1-4478-b2c3-1367d1e72ba3','CREW','Production Department','Production Crew',NULL,NULL,NULL,NULL,NULL,NULL,NULL,59,0,0,0,'04ddf295bb87865cf26ffdb91165c91394eb29394093180692cf41bfd4f8a565','2026-11-28 16:03:28.420755','2026-11-28 16:03:28.420755'),('4d4091d3-96cb-4fe2-9312-888fe0e4211a','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','32d92b76-6d51-440f-bc37-45c69f877f42','CREW','Direction','Assistant Director',NULL,NULL,NULL,NULL,NULL,NULL,NULL,7,0,0,0,'67950184cead830bb9cc8f5f6b7316f1302f1d2cdc9d656735c179d24b949c3f','2026-11-28 16:03:28.324193','2026-11-28 16:03:28.324193'),('4df9e0a9-f56e-4aa9-96dd-b3456259b6cf','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','ad0119d5-d97f-4af3-82be-c17faf6f62ce','CREW','Additional Crew','Additional Crew (designation pending)',NULL,NULL,NULL,NULL,NULL,NULL,NULL,13,0,0,0,'0207c0fdcbbc73412ddb0ec623935baf64cd4674d3e66b790de5f64dad1925fc','2026-11-28 16:03:28.328378','2026-11-28 16:03:28.328378'),('50d71cde-90d2-452f-bff2-b76075cbb844','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','3ff2e46b-f9be-44f5-a66f-b5e4ba69696d','CREW','Production Department','Production Crew',NULL,NULL,NULL,NULL,NULL,NULL,NULL,58,0,0,0,'04ddf295bb87865cf26ffdb91165c91394eb29394093180692cf41bfd4f8a565','2026-11-28 16:03:28.419597','2026-11-28 16:03:28.419597'),('52182b0c-db75-4324-b8ba-24f0db601cbd','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','c6580cec-d32d-4098-b331-51805d0b2d92','CREW','Direction','Associate Director 1',NULL,NULL,NULL,NULL,NULL,NULL,NULL,3,0,0,0,'59a8a497e16b915ce9ff565d55befa06494c8f43c5c94afd22a0657635cd06a2','2026-11-28 16:03:28.311612','2026-11-28 16:03:28.311612'),('554dde21-d211-4dac-9742-454ae289971f','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','0ae7a257-4db6-4308-b91b-527db5b1b49e','CREW','Direction','Co-Director',NULL,NULL,NULL,NULL,NULL,NULL,NULL,1,0,0,0,'3e9d05a2224df2281bc31b4f36b3dcc5936b0ca63650ba6a24ab06356ffe6815','2026-11-28 16:03:28.309934','2026-11-28 16:03:28.309934'),('5ef26e14-dd1e-49dd-b92c-6fe26de86b68','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','fe8f76db-a799-4211-98f8-3c8b2b998cbc','CREW','Music','Composer (listed with crane credit; principal music credit unconfirmed)',NULL,NULL,NULL,NULL,NULL,NULL,NULL,75,0,0,0,'3d12cc40fbdf763c40fee8770f9044461da07f6472410d92f71fa24f8d502df5','2026-11-28 16:03:28.506139','2026-11-28 16:03:28.506139'),('60ba37e8-a5e7-4577-afcb-55eff94933c6','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','578cbd8a-b363-4011-b526-cee13caab75e','CREW','Production Department','Production Crew',NULL,NULL,NULL,NULL,NULL,NULL,NULL,61,0,0,0,'04ddf295bb87865cf26ffdb91165c91394eb29394093180692cf41bfd4f8a565','2026-11-28 16:03:28.422088','2026-11-28 16:03:28.422088'),('625536ab-f572-45a9-8e42-7f2fd60ba3f8','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','b4de7c81-6ea1-46a1-8dbc-a2345dad274c','CREW','Art Department','Art Department Crew',NULL,NULL,NULL,NULL,NULL,NULL,NULL,53,0,0,0,'ae1ff2773619d4fb6f65a6aec89761b96525963e926edb67e0696db2458da49e','2026-11-28 16:03:28.400478','2026-11-28 16:03:28.400478'),('62d09e72-75b1-407a-9a79-da5342e6dff9','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','3cab5a24-d34e-484f-8b5c-31f65520e51a','CREW','Lighting Department','Electrician',NULL,NULL,NULL,NULL,NULL,NULL,NULL,41,0,0,0,'298156b976bdb2a199c37e09742ec38029a36003f993c8f8c5db2ce9b8a79d8f','2026-11-28 16:03:28.387699','2026-11-28 16:03:28.387699'),('64208cc9-1aea-4d30-a961-ccbd25f8f86b','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','fe8f76db-a799-4211-98f8-3c8b2b998cbc','CREW','Rostam','Rostam Crew',NULL,NULL,NULL,NULL,NULL,NULL,NULL,48,0,0,0,'7925ec1110a7091dd06a12bd5458fb8797ffa9975f4a90bd9c38e24be8eafe9c','2026-11-28 16:03:28.396709','2026-11-28 16:03:28.396709'),('64621ba4-dac9-442a-b5ec-ae6694988a5f','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','d1e8c8ee-75aa-4fcb-8359-b574a142997e','CREW','VFX','3D Artist',NULL,NULL,NULL,NULL,NULL,NULL,NULL,20,0,0,0,'b7576f1df594012e712dc4a170a1f83e973db6c85a3ba9af82924a723285fe36','2026-11-28 16:03:28.333720','2026-11-28 16:03:28.333720'),('666eb188-aa6e-4fb6-9099-d66aa863b2e0','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','b09c0335-5b8b-4aca-9c54-669805e5bec0','CREW','Mess / Catering','Catering Crew',NULL,NULL,NULL,NULL,NULL,NULL,NULL,67,0,0,0,'180a4015eb82a5f468bdd95883681c8f5178d4e0313d65284936c111ef7a4454','2026-11-28 16:03:28.485029','2026-11-28 16:03:28.485029'),('6aba309e-e765-4a33-8766-892f00454778','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','dd8ebd55-83de-42a1-85e6-b950e38b3e8a','CREW','Water Department','Water Department Crew',NULL,NULL,NULL,NULL,NULL,NULL,NULL,68,0,0,0,'f18c91abd1e1c097bd53f72e3b979044e0e9de3ead392b1ae65efe31c8f0e603','2026-11-28 16:03:28.486045','2026-11-28 16:03:28.486045'),('6cbdcdb5-e19c-4435-9153-c4b0f61d0749','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','76f1f3c2-086a-4660-97cf-7e9519d23bb9','CREW','Rostam','Rostam Crew',NULL,NULL,NULL,NULL,NULL,NULL,NULL,45,0,0,0,'7925ec1110a7091dd06a12bd5458fb8797ffa9975f4a90bd9c38e24be8eafe9c','2026-11-28 16:03:28.393365','2026-11-28 16:03:28.393365'),('6e14a5af-f5f8-42a7-85d3-917c4c697b0a','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','724e299e-1daa-465a-ba1e-9903f6de69ea','CREW','Titles','Title Credits',NULL,NULL,NULL,NULL,NULL,NULL,NULL,72,0,0,0,'4df148795ab0ccbf655d5c8ba2e50f6bb34201881e1493a8bf0fd6c81de6569f','2026-11-28 16:03:28.489954','2026-11-28 16:03:28.489954'),('7f39bf9a-2a51-4e52-9375-bf0ab563bff9','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','b09c0335-5b8b-4aca-9c54-669805e5bec0','CREW','Lighting Department','Light Boy',NULL,NULL,NULL,NULL,NULL,NULL,NULL,36,0,0,0,'93cd7733d766fc8ed76da1cec03bcde3c32afeee6916abbf755253fe0411c7d8','2026-11-28 16:03:28.381142','2026-11-28 16:03:28.381142'),('81000c81-1119-4a18-87ed-eeb0fcde727b','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','d0a2820b-daf5-4945-b03f-10c520fa4ddb','CREW','VFX','Storyboard Artist',NULL,NULL,NULL,NULL,NULL,NULL,NULL,25,0,0,0,'8fda8e5529a5502ee533093ec96527f9efd062678a8056541b25bf47cebe4333','2026-11-28 16:03:28.338352','2026-11-28 16:03:28.338352'),('81aad4b0-b439-48c2-a871-88e17645c1c6','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','45fb6798-ebb3-43db-bc30-94a4cefa23be','CREW','Rostam','Rostam Crew',NULL,NULL,NULL,NULL,NULL,NULL,NULL,44,0,0,0,'7925ec1110a7091dd06a12bd5458fb8797ffa9975f4a90bd9c38e24be8eafe9c','2026-11-28 16:03:28.391783','2026-11-28 16:03:28.391783'),('83a30019-0bd3-4b46-96d4-23307ddc7714','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','d7e38b39-ee26-4c36-a221-ce94898ace68','CREW','Lighting Department','Operator',NULL,NULL,NULL,NULL,NULL,NULL,NULL,42,0,0,0,'1c27efffc3092f6831769baa52dec6a6d148c35603cf996a27f6f65e5e6c755e','2026-11-28 16:03:28.388681','2026-11-28 16:03:28.388681'),('84471334-248b-4b51-b4de-4d2c85a8d2e0','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','d16eb6e5-69e3-47a1-b333-0c389d75a421','CREW','VFX','3D Artist',NULL,NULL,NULL,NULL,NULL,NULL,NULL,19,0,0,0,'b7576f1df594012e712dc4a170a1f83e973db6c85a3ba9af82924a723285fe36','2026-11-28 16:03:28.332986','2026-11-28 16:03:28.332986'),('8e073afe-b283-41f6-9a5e-420208604fff','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','fa98740d-e6c7-4366-b976-b4fa13daff2f','CREW','Editing','Editor',NULL,NULL,NULL,NULL,NULL,NULL,NULL,55,0,0,0,'c60e92c24b630a2597ff11cb0b82ef18e59a580d79a8ef6853517a3192966412','2026-11-28 16:03:28.417940','2026-11-28 16:03:28.417940'),('91190dbd-8cbd-4154-a223-170e3c337fc0','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','1ebaf6c4-29e0-49ed-970e-7b8e17173ef6','CREW','Digital Intermediate (DI)','Colorist',NULL,NULL,NULL,NULL,NULL,NULL,NULL,56,0,0,0,'88ec1122ae782b5d56e8875e4480d79206f96806c178936dfe36e8e5834790da','2026-11-28 16:03:28.418390','2026-11-28 16:03:28.418390'),('919d318d-7f88-4e05-a913-a74012f6f618','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','22b1d3a6-fba4-44b8-9989-3afef063aaf3','CREW','Crane Department','In-Charge',NULL,NULL,NULL,NULL,NULL,NULL,NULL,29,0,0,0,'085c9b32b4a834bded9c086b6b67a4eb4e75821d148c1a3d0f39fb7f7784b7b5','2026-11-28 16:03:28.343932','2026-11-28 16:03:28.343932'),('9319e91b-858b-49c9-a6d6-11ce82308d21','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','18845f59-82f2-45ba-950a-1bc537daf2e1','CREW','Titles','Title Credits',NULL,NULL,NULL,NULL,NULL,NULL,NULL,73,0,0,0,'4df148795ab0ccbf655d5c8ba2e50f6bb34201881e1493a8bf0fd6c81de6569f','2026-11-28 16:03:28.491044','2026-11-28 16:03:28.491044'),('962c2af3-7e28-4af3-b81a-b7156001ec3b','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','355ffd1e-f500-4cb5-bb92-51e2af07e026','CREW','Rostam','Rostam Crew',NULL,NULL,NULL,NULL,NULL,NULL,NULL,46,0,0,0,'7925ec1110a7091dd06a12bd5458fb8797ffa9975f4a90bd9c38e24be8eafe9c','2026-11-28 16:03:28.394725','2026-11-28 16:03:28.394725'),('96ed6d08-dbbc-4db7-85e5-7a350e1e9a71','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','8417969b-46c0-4ef5-b5e4-e8666e2ee199','CREW','Lighting Department','In-Charge',NULL,NULL,NULL,NULL,NULL,NULL,NULL,35,0,0,0,'2625b5e58ef88c42bc99ef5e542028af4bb9ddb5f2a6ca256c4bba2f269403a3','2026-11-28 16:03:28.379790','2026-11-28 16:03:28.379790'),('9cb6c3d5-8d0d-468f-8987-2420634f9671','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','6d93b4d1-6d56-4e81-b69f-bc60d3f7d7ac','CREW','Rostam','Rostam Crew',NULL,NULL,NULL,NULL,NULL,NULL,NULL,47,0,0,0,'7925ec1110a7091dd06a12bd5458fb8797ffa9975f4a90bd9c38e24be8eafe9c','2026-11-28 16:03:28.395909','2026-11-28 16:03:28.395909'),('9cbfc838-cc76-4b85-a0dd-9535a12c0859','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','24a426f5-db70-4969-ac1b-0c88ee86bfbe','CREW','Lighting Department','Driver',NULL,NULL,NULL,NULL,NULL,NULL,NULL,43,0,0,0,'b1fcb8cba3060a144dbf8219e9a5de1201a62960c4e07f12d7a3bce92b4611a0','2026-11-28 16:03:28.389670','2026-11-28 16:03:28.389670'),('9f925dad-197c-424b-8bc6-c94a003994e3','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','aeaa34d2-7e73-45f1-b477-f758f071804c','CREW','Production Department','DI Company Line Producer',NULL,NULL,NULL,NULL,NULL,NULL,NULL,64,0,0,0,'185fc00f5d1963e67c402fc333734b86fd4c6da9dca48eb0b497f01e197eb241','2026-11-28 16:03:28.423940','2026-11-28 16:03:28.423940'),('a18c3776-cf10-45b4-a7df-9ab9bfabc732','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','d7e38b39-ee26-4c36-a221-ce94898ace68','CREW','Steadicam','Operator',NULL,NULL,NULL,NULL,NULL,NULL,NULL,10,0,0,0,'74e0fe9c36939cf1584aaf2ac3630dde7be6329472ef4c79bfd9a723c6fa3ded','2026-11-28 16:03:28.326113','2026-11-28 16:03:28.326113'),('a1d6fa01-3d4e-4e96-a894-898015bb9c49','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','47e84e10-0ba3-49e2-965c-4f012fbdbdfe','CREW','Crane Department','Crane Crew',NULL,NULL,NULL,NULL,NULL,NULL,NULL,33,0,0,0,'bc09ff79fcd7fd879d1bbb865a44c369e28c3132d7ca96a4024e7dea93d2c23d','2026-11-28 16:03:28.373143','2026-11-28 16:03:28.373143'),('a30e04ae-3320-4330-8f3b-afd991f7807b','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','9caece65-38c6-4c04-a046-d6aad6fb1b88','CREW','Additional Crew','Additional Crew (designation pending)',NULL,NULL,NULL,NULL,NULL,NULL,NULL,14,0,0,0,'0207c0fdcbbc73412ddb0ec623935baf64cd4674d3e66b790de5f64dad1925fc','2026-11-28 16:03:28.329871','2026-11-28 16:03:28.329871'),('a31eee5e-53a3-4b39-b0c9-07ab47ba033d','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','8bdc69f1-6d4f-44a6-9a59-181d1d36ec19','CREW','Mess / Catering','Vanta Master',NULL,NULL,NULL,NULL,NULL,NULL,NULL,65,0,0,0,'ac3bc3a9e661f2e21876f20a024f4b5dc20cd4486addf275b624d5309aceaa25','2026-11-28 16:03:28.424347','2026-11-28 16:03:28.424347'),('a6beedfa-89ef-403a-9195-3a8520fa38ce','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','0b9dc672-c650-4087-aeb1-39ca582ed81e','CREW','Lighting Department','Light Boy',NULL,NULL,NULL,NULL,NULL,NULL,NULL,37,0,0,0,'93cd7733d766fc8ed76da1cec03bcde3c32afeee6916abbf755253fe0411c7d8','2026-11-28 16:03:28.382658','2026-11-28 16:03:28.382658'),('b5b47543-65c2-4217-a7cb-d7a98bf62800','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','d8ce5ab2-7d0b-40ad-ab62-70d70ec50034','CREW','Junior Artist Department','Assistant',NULL,NULL,NULL,NULL,NULL,NULL,NULL,52,0,0,0,'8903eeca8f628f42045ee4bc72b017884bb01be3a89ad2fb4c1ef2f43f45e554','2026-11-28 16:03:28.399682','2026-11-28 16:03:28.399682'),('b66f7587-3347-4bf1-8b94-c5fa533a99f9','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','e28856c3-6c5e-40e8-b77a-b79d5b3f9fea','CREW','Direction','Assistant Director',NULL,NULL,NULL,NULL,NULL,NULL,NULL,6,0,0,0,'67950184cead830bb9cc8f5f6b7316f1302f1d2cdc9d656735c179d24b949c3f','2026-11-28 16:03:28.323581','2026-11-28 16:03:28.323581'),('b8c830d1-0cea-4ca6-875f-aeb8065cba97','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','319462a0-1dbd-4203-bb79-0a456fc95472','CREW','Crane Department','Crane Crew',NULL,NULL,NULL,NULL,NULL,NULL,NULL,34,0,0,0,'bc09ff79fcd7fd879d1bbb865a44c369e28c3132d7ca96a4024e7dea93d2c23d','2026-11-28 16:03:28.378461','2026-11-28 16:03:28.378461'),('bea9face-fa99-4f2a-bf63-1135db094a29','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','43271446-f490-468e-ba69-f7f23dcc8dd5','CREW','Art Department','Art Department Crew',NULL,NULL,NULL,NULL,NULL,NULL,NULL,54,0,0,0,'ae1ff2773619d4fb6f65a6aec89761b96525963e926edb67e0696db2458da49e','2026-11-28 16:03:28.401252','2026-11-28 16:03:28.401252'),('beca391e-d3fc-41ab-9ec3-4280190b4994','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','2bde6871-ce04-4b58-8d02-9c1983f1fed7','CREW','VFX','Match Move Artist',NULL,NULL,NULL,NULL,NULL,NULL,NULL,23,0,0,0,'4c1c194201a54548b10ae851c0ac7fa578de2d90ae70ee9441ff07c9c7aa4741','2026-11-28 16:03:28.336377','2026-11-28 16:03:28.336377'),('c49fc1a2-1983-483f-9324-a67d4031bfdd','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','ca965e74-049b-4564-931e-b24ff45e71d6','CREW','VFX','VFX Director',NULL,NULL,NULL,NULL,NULL,NULL,NULL,15,0,0,0,'6cbb5904b940007ae0a1236b3b96c4ae9b0ab3f00da8b95d51eb8670df01a8b4','2026-11-28 16:03:28.330483','2026-11-28 16:03:28.330483'),('c6105589-a419-4881-98f8-304243451e57','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','f8db8974-5577-4dd4-84b3-c1242987cf61','CREW','Production Department','Cleaning',NULL,NULL,NULL,NULL,NULL,NULL,NULL,62,0,0,0,'d5d6f03b44525902e4078096caa701e9af90ec79bc9850a6a60f9858cdd3bd02','2026-11-28 16:03:28.422662','2026-11-28 16:03:28.422662'),('cd399bbd-42e2-4619-89f1-bacb72cbd086','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','24a426f5-db70-4969-ac1b-0c88ee86bfbe','CREW','Cinematography','Director of Photography (DOP)',NULL,NULL,NULL,NULL,NULL,NULL,NULL,9,0,0,0,'a22d1e43f2230957bdcfe1621653fefd69a76b100b3ef7c6b00ec43da7e0cd8d','2026-11-28 16:03:28.325387','2026-11-28 16:03:28.325387'),('cf0b2914-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','fcaa1473-5a65-4183-85d7-7d44fa4ec354','CAST',NULL,'Cast','Karan',NULL,NULL,NULL,NULL,NULL,NULL,0,0,0,0,'ba84bc93a24d338af820baf282092d375ade1018ddb3b178df0501afbb1347a6','2026-11-28 16:14:37.891896','2026-11-28 16:15:55.032628'),('cf0bcd59-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','e8fa8ea7-ca94-4483-9ade-40c76dd12490','CAST',NULL,'Cast','Anthara',NULL,NULL,NULL,NULL,NULL,NULL,1,0,0,0,'1355bfd74fe39384874a289215163a82a31b2365ebb3d0930edfd435091cdff3','2026-11-28 16:14:37.908710','2026-11-28 16:15:55.032738'),('cf0bea86-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','e0c450ea-2b19-4bb9-888c-4884d156e5bf','CAST',NULL,'Cast','Chaithu',NULL,NULL,NULL,NULL,NULL,NULL,2,0,0,0,'20670e48cd59240fb29f65fca3f985e652b5e1c73cc6f6f131994944073c36b2','2026-11-28 16:14:37.909522','2026-11-28 16:15:55.032773'),('cf0c1155-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','a39f0a7d-81f2-4947-a77f-7e30b1feb577','CAST',NULL,'Cast','Meghana',NULL,NULL,NULL,NULL,NULL,NULL,3,0,0,0,'dfe60b23389d0ec8bb028e31837ece818e26dd012c6ae6ce7bc1d386e188b004','2026-11-28 16:14:37.910332','2026-11-28 16:15:55.032796'),('cf0c3375-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','a2829267-6e9e-47aa-8374-bb5fb4c86dcb','CAST',NULL,'Cast','Dharma',NULL,NULL,NULL,NULL,NULL,NULL,4,0,0,0,'345080d79915f0e193ff9928569833f1e0bff4098749a42ffbc4024c201a8227','2026-11-28 16:14:37.911338','2026-11-28 16:15:55.032858'),('cf0c51d2-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','a39f0a7d-81f2-4947-a77f-7e30b1feb577','CAST',NULL,'Cast','Dhruva',NULL,NULL,NULL,NULL,NULL,NULL,3,0,0,0,'407dc29cf2f91093bb341bbe92698f996508d1c89e47292aaa17b56facb2da12','2026-11-28 16:14:37.912146','2026-11-28 16:15:55.032880'),('cf0c704d-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','87a9150a-462e-4651-befb-d0a01fcc3659','CAST',NULL,'Cast','Maharaju',NULL,NULL,NULL,NULL,NULL,NULL,5,0,0,0,'fdf95fe771a5832cabe5e785b88bc52164bae9d3f9f0fc8aee220d3e6fa35344','2026-11-28 16:14:37.912943','2026-11-28 16:15:55.032899'),('cf0c906c-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','0e7e80b5-9186-407b-bd9a-9d5521eae5f7','CAST',NULL,'Cast','Maharani',NULL,NULL,NULL,NULL,NULL,NULL,6,0,0,0,'2f012581a05a28e9dee8b21b09bb88df2c2b0a99c8d913595eee9105b10e2ef2','2026-11-28 16:14:37.913708','2026-11-28 16:15:55.032978'),('cf0cbfd8-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','8f25b785-a712-432d-b7ed-4e0a3270f196','CAST',NULL,'Cast','Sagar',NULL,NULL,NULL,NULL,NULL,NULL,7,0,0,0,'7c0d9ac496b857697e919f0218e7c5ee66530ce8fa114aaec5b0be68435b6788','2026-11-28 16:14:37.914780','2026-11-28 16:15:55.033018'),('cf0cfc50-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','07d50fcf-2df9-46ce-814e-5cd924d7cdc8','CAST',NULL,'Cast','Sagar Wife',NULL,NULL,NULL,NULL,NULL,NULL,8,0,0,0,'f2ed17e9f7f16cb24f73c18186b4a61d08ca455ec11d3d8e681d3e5d45e78efd','2026-11-28 16:14:37.916075','2026-11-28 16:15:55.033047'),('cf0d3d3c-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','bc6ac43f-943e-494f-bb96-20368778a9ed','CAST',NULL,'Cast','Yuvaraju',NULL,NULL,NULL,NULL,NULL,NULL,9,0,0,0,'a4558195ba158b7822276693bb1b7b2a3b73c0d0ad456b53026fb67023fce244','2026-11-28 16:14:37.917772','2026-11-28 16:15:55.033074'),('cf0d774c-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','d3efe597-36ea-485f-aace-a7cbe2f644d1','CAST',NULL,'Cast','Rakshasudu',NULL,NULL,NULL,NULL,NULL,NULL,10,0,0,0,'79e6e5531c711b2aed9aca9b86bf6e8a3eb889b78a8d9b957022bcbc2e5a1d27','2026-11-28 16:14:37.919502','2026-11-28 16:15:55.033096'),('cf0dab6b-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','efb39a3e-12f8-4e19-834a-cb50d52502a9','CAST',NULL,'Cast','Teacher',NULL,NULL,NULL,NULL,NULL,NULL,11,0,0,0,'3a7f3a7097c2f75948accdd65423913e2a2275d3ac63c92079339e6e0a6f02e2','2026-11-28 16:14:37.920589','2026-11-28 16:15:55.033140'),('cf0dda7c-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','c853b2e1-98cf-43ca-9479-05956fed82b2','CAST',NULL,'Cast','Aatma',NULL,NULL,NULL,NULL,NULL,NULL,12,0,0,0,'c29b82ded6206d1e3e6bced8a47344b378cd3b8e131bfa88fe9a37cc9b6b896b','2026-11-28 16:14:37.921975','2026-11-28 16:15:55.033245'),('cf0e0afe-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','f855a402-bd73-429e-93bc-fc36068e8a61','CAST',NULL,'Cast','Constable Ramaraju',NULL,NULL,NULL,NULL,NULL,NULL,13,0,0,0,'0774fc8352b6de2e561a8cc08a14b9100fe0b4f11d0f186ff27682b29df09fea','2026-11-28 16:14:37.923302','2026-11-28 16:15:55.033276'),('cf0e33f7-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','966cf264-8aab-4d9c-8b64-eda016b310d3','CAST',NULL,'Cast','Karan Mother',NULL,NULL,NULL,NULL,NULL,NULL,14,0,0,0,'6b3508ce4f012da7a1cdac3e92b4b41f0ab7bc207eabaf5d5a12810da3341cef','2026-11-28 16:14:37.924351','2026-11-28 16:15:55.033296'),('cf0ec8fd-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','d1cfdad0-cc16-470f-9397-1a7b0c6c5e4a','CAST',NULL,'Cast','Karan Father',NULL,NULL,NULL,NULL,NULL,NULL,15,0,0,0,'00c875f222c0a08711e2f9af9410aefcbe08ba1ec85152a3acefee8a8874e40f','2026-11-28 16:14:37.928071','2026-11-28 16:15:55.033318'),('cf0ef806-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','a127d5ac-b26f-4c3d-8f6c-aaa439d2807d','CAST',NULL,'Cast','Male Constable',NULL,NULL,NULL,NULL,NULL,NULL,16,0,0,0,'92e19a51b18663149b1e5527a89f8c1897e327c5977e1bbeab50dfad19ab0445','2026-11-28 16:14:37.929358','2026-11-28 16:15:55.033630'),('cf0f273c-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','ce890884-9860-43c3-b8a2-06b5912055a9','CAST',NULL,'Cast','Male Constable',NULL,NULL,NULL,NULL,NULL,NULL,17,0,0,0,'92e19a51b18663149b1e5527a89f8c1897e327c5977e1bbeab50dfad19ab0445','2026-11-28 16:14:37.930395','2026-11-28 16:15:55.033699'),('cf0f632d-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','16ec81dc-957b-465f-9ccc-4350b427b4e7','CAST',NULL,'Cast','Female Constable',NULL,NULL,NULL,NULL,NULL,NULL,18,0,0,0,'19ad459da073a6e2becb750096afa711a153c813a71cf98b80e26daab6d62a24','2026-11-28 16:14:37.931818','2026-11-28 16:15:55.033744'),('cf0f9eba-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','96812854-7182-4d1d-b541-bc2db0cfa10d','CAST',NULL,'Cast','Car Mechanic',NULL,NULL,NULL,NULL,NULL,NULL,19,0,0,0,'8886c4f41cc7676a000762364dbc61473795980bf8e5c16ac0a9f8cbf095a4d2','2026-11-28 16:14:37.933300','2026-11-28 16:15:55.033771'),('cf101ad3-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','991d254d-05e8-4ae4-88f5-793dc677cf52','CAST',NULL,'Cast','Dhruva Wife',NULL,NULL,NULL,NULL,NULL,NULL,20,0,0,0,'b36496b8d17d21d0176a83f3d30739d47d1fbddbec895e05f5eb99394b28b8e4','2026-11-28 16:14:37.936179','2026-11-28 16:15:55.033811'),('cf105d08-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','c7f59bd2-203a-44b4-98cc-a28bf94fbe68','CAST',NULL,'Cast','Dhruva Daughter',NULL,NULL,NULL,NULL,NULL,NULL,21,0,0,0,'3ea21d27b496ae669a8b4b77149c5d3367056bde14281083c76abf1067e168dc','2026-11-28 16:14:37.938252','2026-11-28 16:15:55.033836'),('cf10881e-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','bb47d3c1-fe5f-45af-93b5-73a352efbc95','CAST',NULL,'Cast','Shreya',NULL,NULL,NULL,NULL,NULL,NULL,22,0,0,0,'e9cb26611b88380d4ed2446895f4dfaca41724acc12da08caeccbf72088082cf','2026-11-28 16:14:37.939548','2026-11-28 16:15:55.033850'),('cf10c48f-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','97dd78fe-faad-474e-99df-d2eaea453a9e','CAST',NULL,'Cast','Skating Coach',NULL,NULL,NULL,NULL,NULL,NULL,23,0,0,0,'2246e456b621a0b313c6031554d6d59112f1fe013a9066bb0441a086ad4b1ab3','2026-11-28 16:14:37.940810','2026-11-28 16:15:55.033868'),('cf10efca-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','a1c15030-1320-4b31-bc4a-9925c77fb55b','CAST',NULL,'Cast','Karan Brother (Small)',NULL,NULL,NULL,NULL,NULL,NULL,24,0,0,0,'253c1a96983ed69a00db262c2693a6278c501e81500a62f00c94de7a0b918b78','2026-11-28 16:14:37.942157','2026-11-28 16:15:55.033984'),('cf1115a5-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','44bd1adb-db02-4cec-9e0e-7516a7b013d2','CAST',NULL,'Cast','Sarpanch',NULL,NULL,NULL,NULL,NULL,NULL,25,0,0,0,'86634a4b35449aec44b4e8e8a9f6fddcde37860b56049010e314a1d5bd6f1569','2026-11-28 16:14:37.943308','2026-11-28 16:15:55.034065'),('cf113682-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','0bf12e67-0616-4adb-8015-a5ca7e89f6b3','CAST',NULL,'Cast','Sarpanch Assistant',NULL,NULL,NULL,NULL,NULL,NULL,26,0,0,0,'153abb8e6108cb5129bcd2dd300d05986ae4384e5841007ccbe2cfb6d8fc927f','2026-11-28 16:14:37.944132','2026-11-28 16:15:55.034100'),('cf1158dd-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','648ce5a7-a31a-48dd-aca2-fb89237751fd','CAST',NULL,'Cast','Pakkinti Aunty',NULL,NULL,NULL,NULL,NULL,NULL,27,0,0,0,'e207ebc9e1329320d650e578c3d11806c3a607f35d7e0ae2e600c45ff7e2eb1e','2026-11-28 16:14:37.944984','2026-11-28 16:15:55.034147'),('cf117d6b-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','29df9a60-5f8d-4756-a309-687fb68fefe9','CAST',NULL,'Cast','Mufti Police',NULL,NULL,NULL,NULL,NULL,NULL,28,0,0,0,'32aafea33da111a82e5a336bb960ac090ad490b38f1b2c15aadbe9c64fb65787','2026-11-28 16:14:37.945875','2026-11-28 16:15:55.034179'),('cf11ab91-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','9d95ffc8-6831-4333-95d1-afe4fdc633fa','CAST',NULL,'Cast','Mufti Police',NULL,NULL,NULL,NULL,NULL,NULL,29,0,0,0,'32aafea33da111a82e5a336bb960ac090ad490b38f1b2c15aadbe9c64fb65787','2026-11-28 16:14:37.947063','2026-11-28 16:15:55.034214'),('cf11e0a0-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','b09c0335-5b8b-4aca-9c54-669805e5bec0','CAST',NULL,'Cast','Mufti Police',NULL,NULL,NULL,NULL,NULL,NULL,30,0,0,0,'32aafea33da111a82e5a336bb960ac090ad490b38f1b2c15aadbe9c64fb65787','2026-11-28 16:14:37.948115','2026-11-28 16:15:55.034247'),('cf122dfc-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','75d15622-399e-4a50-b1f2-71828aa0dcf1','CAST',NULL,'Cast','Kidnapper',NULL,NULL,NULL,NULL,NULL,NULL,31,0,0,0,'b957f96a20190db7b29d5dd6aad9b9bbc724e870c7ac11ffbf07d4fcc06e26f4','2026-11-28 16:14:37.949884','2026-11-28 16:15:55.034317'),('cf1292a4-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','f529365a-558a-4a4f-afae-269ef84443d8','CAST',NULL,'Cast','Kidnapper',NULL,NULL,NULL,NULL,NULL,NULL,32,0,0,0,'b957f96a20190db7b29d5dd6aad9b9bbc724e870c7ac11ffbf07d4fcc06e26f4','2026-11-28 16:14:37.951800','2026-11-28 16:15:55.034358'),('cf12d1bc-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','0544e8e5-eeca-4b51-9586-bd0f34e551c5','CAST',NULL,'Cast','Kidnapper',NULL,NULL,NULL,NULL,NULL,NULL,33,0,0,0,'b957f96a20190db7b29d5dd6aad9b9bbc724e870c7ac11ffbf07d4fcc06e26f4','2026-11-28 16:14:37.954201','2026-11-28 16:15:55.034384'),('cf12f7b1-eb46-11f1-8a57-e2fd4a91faa5','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','5cc2a97b-4a4c-468b-b371-e394ea943a15','CAST',NULL,'Cast','Kidnapper',NULL,NULL,NULL,NULL,NULL,NULL,34,0,0,0,'b957f96a20190db7b29d5dd6aad9b9bbc724e870c7ac11ffbf07d4fcc06e26f4','2026-11-28 16:14:37.955607','2026-11-28 16:15:55.034406'),('d27e8013-7d0a-480a-a7eb-4e843c64b6cd','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','135b8a57-087c-4dbc-90c3-6007bcd96799','CREW','Direction','Associate Director 2',NULL,NULL,NULL,NULL,NULL,NULL,NULL,4,0,0,0,'0700e8ca13d6d1eeeeb1d46b5608af4b682825ca3b71806769aba950357fa776','2026-11-28 16:03:28.312186','2026-11-28 16:03:28.312186'),('d3d8f840-1dc7-4c2c-a6eb-0907ca12c452','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','5d87a74c-bba1-4478-b2c3-1367d1e72ba3','CREW','Lighting Department','Light Boy',NULL,NULL,NULL,NULL,NULL,NULL,NULL,40,0,0,0,'93cd7733d766fc8ed76da1cec03bcde3c32afeee6916abbf755253fe0411c7d8','2026-11-28 16:03:28.385558','2026-11-28 16:03:28.385558'),('dc2a65a8-b16f-4a34-9a4a-3da94e2b0eee','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','b4bcacdf-e7b4-43a4-839a-d1d0e40b99eb','CREW','VFX','Title Designer',NULL,NULL,NULL,NULL,NULL,NULL,NULL,24,0,0,0,'83a274adc511c31494d60ec6447029d8dd6c0bb17bfe85dfd050d58b0a4b5f1c','2026-11-28 16:03:28.337438','2026-11-28 16:03:28.337438'),('dce6ceec-ee08-4e0b-aec3-c0fd17810476','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','396928a1-d7dc-4e6f-9818-9352995791c4','CREW','SFX','SFX',NULL,NULL,NULL,NULL,NULL,NULL,NULL,26,0,0,0,'3305b5272fb0cc2192a53430cbb3083959ded950b9c660357910303a921363d0','2026-11-28 16:03:28.339565','2026-11-28 16:03:28.339565'),('e0d10586-462c-43f5-871d-c46a29c4d82a','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','fa2d2846-0f11-463e-a5b7-69dd1ec577f5','CREW','VFX','Unreal Artist',NULL,NULL,NULL,NULL,NULL,NULL,NULL,21,0,0,0,'64af3f033045f569e0f4fe098b0858c459015b27850f5443b218b0073e96af37','2026-11-28 16:03:28.334762','2026-11-28 16:03:28.334762'),('e1ba8368-daf7-4e59-b260-f99b445994ad','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','fa4baf12-173d-4c92-8b81-b9c116c36bd0','CREW','Steadicam','Assistant',NULL,NULL,NULL,NULL,NULL,NULL,NULL,11,0,0,0,'191835b598e9880183af6a7f01eb1529f0cc5ef2b59d0dc8c8d6de1a569b2dbe','2026-11-28 16:03:28.326741','2026-11-28 16:03:28.326741'),('e5943bf0-edb3-45cc-a563-48ab287d1173','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','fff3d771-c63c-4a4c-915e-5548d1cc2b36','CREW','Crane Department','Crane Crew',NULL,NULL,NULL,NULL,NULL,NULL,NULL,32,0,0,0,'bc09ff79fcd7fd879d1bbb865a44c369e28c3132d7ca96a4024e7dea93d2c23d','2026-11-28 16:03:28.371694','2026-11-28 16:03:28.371694'),('f4e0753c-15ad-4a9c-b05e-92afbe1c1637','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','294e470c-bd3e-4107-9fa1-a7b2aed842a8','CREW','Lighting Department','Light Boy',NULL,NULL,NULL,NULL,NULL,NULL,NULL,38,0,0,0,'93cd7733d766fc8ed76da1cec03bcde3c32afeee6916abbf755253fe0411c7d8','2026-11-28 16:03:28.383734','2026-11-28 16:03:28.383734'),('f8bda379-a63f-4c4b-bdc7-ba76ed724b7b','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','359c830c-41ab-4d75-bf0b-96554f9aee3f','CREW','Production Department','Producer',NULL,NULL,NULL,NULL,NULL,NULL,NULL,63,0,0,0,'f0432e840393fc704f4d7a41be4d04544937dfcb44f70491af83559a91f5f869','2026-11-28 16:03:28.423382','2026-11-28 16:03:28.423382'),('fbc7238e-3102-4df5-9dd1-8d32fa8a8d20','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','ecac8185-c706-4955-ad76-6d3dfd42dbfe','CREW','VFX','AI Artist',NULL,NULL,NULL,NULL,NULL,NULL,NULL,22,0,0,0,'fac3364a237e4d2d6b04b49d852c2ad2d8a7156dccdc8981b26b4ae8258c8648','2026-11-28 16:03:28.335606','2026-11-28 16:03:28.335606'),('fe252394-b591-443b-974e-3de81e4f89c3','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','da2e2d47-3c4d-4ab0-84d9-f9b9748b2720','CREW','40 Feet Crane','40 Feet Crane Crew',NULL,NULL,NULL,NULL,NULL,NULL,NULL,28,0,0,0,'aa06ae63100687857f3806bc82d22afb7c0158c8c229905ccb8070bc99d6b05c','2026-11-28 16:03:28.343172','2026-11-28 16:03:28.343172'),('ff4b3537-3f57-4d88-98c0-00b850290404','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','86d5be2b-b7e4-4383-96fe-f656ff2779bd','CREW','Direction','Chief Associate Director',NULL,NULL,NULL,NULL,NULL,NULL,NULL,2,0,0,0,'c4b061f14b140ab588c21cc3175ef8a595a2abb9680736f32e671aeee4188e4c','2026-11-28 16:03:28.310864','2026-11-28 16:03:28.310864'),('ff5405d1-222b-45db-a906-21019e23b349','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','49ce3568-10e0-4cd8-a439-7dc11abef1ff','CREW','Rostam','Rostam Crew',NULL,NULL,NULL,NULL,NULL,NULL,NULL,49,0,0,0,'7925ec1110a7091dd06a12bd5458fb8797ffa9975f4a90bd9c38e24be8eafe9c','2026-11-28 16:03:28.397449','2026-11-28 16:03:28.397449');
/*!40000 ALTER TABLE `movie_credits` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movie_filming_locations`
--

DROP TABLE IF EXISTS `movie_filming_locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movie_filming_locations` (
  `movie_id` varchar(36) NOT NULL,
  `location_name` varchar(200) NOT NULL,
  PRIMARY KEY (`movie_id`,`location_name`),
  CONSTRAINT `movie_filming_locations_ibfk_1` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movie_filming_locations`
--

LOCK TABLES `movie_filming_locations` WRITE;
/*!40000 ALTER TABLE `movie_filming_locations` DISABLE KEYS */;
INSERT INTO `movie_filming_locations` VALUES ('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Andhra Pradesh, India (temporary placeholder)');
/*!40000 ALTER TABLE `movie_filming_locations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movie_genres`
--

DROP TABLE IF EXISTS `movie_genres`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movie_genres` (
  `movie_id` varchar(36) NOT NULL,
  `genre` varchar(80) DEFAULT NULL,
  KEY `movie_id` (`movie_id`),
  KEY `idx_movie_genres_value` (`genre`,`movie_id`),
  CONSTRAINT `movie_genres_ibfk_1` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movie_genres`
--

LOCK TABLES `movie_genres` WRITE;
/*!40000 ALTER TABLE `movie_genres` DISABLE KEYS */;
INSERT INTO `movie_genres` VALUES ('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Action'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Drama'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Mystery'),('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Thriller');
/*!40000 ALTER TABLE `movie_genres` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movie_interests`
--

DROP TABLE IF EXISTS `movie_interests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movie_interests` (
  `id` varchar(36) NOT NULL,
  `movie_id` varchar(36) NOT NULL,
  `user_id` varchar(36) NOT NULL,
  `created_at` timestamp(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_movie_interest_user` (`movie_id`,`user_id`),
  KEY `idx_movie_interest_count` (`movie_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movie_interests`
--

LOCK TABLES `movie_interests` WRITE;
/*!40000 ALTER TABLE `movie_interests` DISABLE KEYS */;
/*!40000 ALTER TABLE `movie_interests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movie_languages`
--

DROP TABLE IF EXISTS `movie_languages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movie_languages` (
  `movie_id` varchar(36) NOT NULL,
  `language_name` varchar(80) NOT NULL,
  PRIMARY KEY (`movie_id`,`language_name`),
  CONSTRAINT `movie_languages_ibfk_1` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movie_languages`
--

LOCK TABLES `movie_languages` WRITE;
/*!40000 ALTER TABLE `movie_languages` DISABLE KEYS */;
INSERT INTO `movie_languages` VALUES ('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Telugu');
/*!40000 ALTER TABLE `movie_languages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movie_media`
--

DROP TABLE IF EXISTS `movie_media`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movie_media` (
  `id` varchar(36) NOT NULL,
  `movie_id` varchar(36) NOT NULL,
  `media_type` varchar(40) NOT NULL,
  `title` varchar(200) DEFAULT NULL,
  `description` varchar(2000) DEFAULT NULL,
  `media_url` varchar(2000) NOT NULL,
  `thumbnail_url` varchar(2000) DEFAULT NULL,
  `language` varchar(80) DEFAULT NULL,
  `is_official` tinyint(1) NOT NULL DEFAULT '0',
  `is_primary` tinyint(1) NOT NULL DEFAULT '0',
  `display_order` int NOT NULL DEFAULT '0',
  `source_platform` varchar(80) DEFAULT NULL,
  `published_at` timestamp(6) NULL DEFAULT NULL,
  `created_at` timestamp(6) NOT NULL,
  `updated_at` timestamp(6) NOT NULL,
  `primary_movie_id` varchar(36) GENERATED ALWAYS AS ((case when `is_primary` then `movie_id` else NULL end)) VIRTUAL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_media_primary` (`primary_movie_id`),
  KEY `idx_media_movie_order` (`movie_id`,`display_order`),
  CONSTRAINT `movie_media_ibfk_1` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`id`) ON DELETE CASCADE,
  CONSTRAINT `chk_primary_poster` CHECK (((0 = `is_primary`) or (`media_type` in (_utf8mb4'POSTER',_utf8mb4'THEATRICAL_POSTER',_utf8mb4'FIRST_LOOK_POSTER',_utf8mb4'CHARACTER_POSTER'))))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movie_media`
--

LOCK TABLES `movie_media` WRITE;
/*!40000 ALTER TABLE `movie_media` DISABLE KEYS */;
INSERT INTO `movie_media` (`id`, `movie_id`, `media_type`, `title`, `description`, `media_url`, `thumbnail_url`, `language`, `is_official`, `is_primary`, `display_order`, `source_platform`, `published_at`, `created_at`, `updated_at`) VALUES ('c9a27276-a309-4827-95ce-223d14f0bd57','a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','POSTER',NULL,NULL,'https://drive.google.com/thumbnail?id=1qyjTFPIU-jiw_QoodI2uMwXeU_4DBejs&sz=w2000',NULL,NULL,0,1,0,NULL,NULL,'2026-11-28 16:07:09.040062','2026-11-28 16:15:55.004989');
/*!40000 ALTER TABLE `movie_media` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movie_posters`
--

DROP TABLE IF EXISTS `movie_posters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movie_posters` (
  `movie_id` varchar(36) NOT NULL,
  `poster_order` int NOT NULL,
  `poster_url` mediumtext NOT NULL,
  PRIMARY KEY (`movie_id`,`poster_order`),
  CONSTRAINT `movie_posters_ibfk_1` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movie_posters`
--

LOCK TABLES `movie_posters` WRITE;
/*!40000 ALTER TABLE `movie_posters` DISABLE KEYS */;
INSERT INTO `movie_posters` VALUES ('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4',0,'https://drive.google.com/thumbnail?id=1qyjTFPIU-jiw_QoodI2uMwXeU_4DBejs&sz=w2000');
/*!40000 ALTER TABLE `movie_posters` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movie_production_companies`
--

DROP TABLE IF EXISTS `movie_production_companies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movie_production_companies` (
  `movie_id` varchar(36) NOT NULL,
  `company_name` varchar(150) NOT NULL,
  PRIMARY KEY (`movie_id`,`company_name`),
  CONSTRAINT `movie_production_companies_ibfk_1` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movie_production_companies`
--

LOCK TABLES `movie_production_companies` WRITE;
/*!40000 ALTER TABLE `movie_production_companies` DISABLE KEYS */;
/*!40000 ALTER TABLE `movie_production_companies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movie_verdicts`
--

DROP TABLE IF EXISTS `movie_verdicts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movie_verdicts` (
  `id` varchar(36) NOT NULL,
  `user_id` varchar(36) NOT NULL,
  `movie_id` varchar(36) NOT NULL,
  `booking_id` varchar(36) NOT NULL,
  `answers_json` json NOT NULL,
  `answer_names_json` json NOT NULL,
  `overall_rating` int NOT NULL,
  `story_rating` int NOT NULL,
  `acting_rating` int NOT NULL,
  `music_rating` int NOT NULL,
  `direction_rating` int NOT NULL,
  `recommend_movie` tinyint(1) NOT NULL,
  `liked_most` varchar(1000) DEFAULT NULL,
  `improvement_suggestion` varchar(1000) DEFAULT NULL,
  `additional_comments` varchar(2000) DEFAULT NULL,
  `submitted_at` timestamp(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_movie_verdict_user_movie` (`user_id`,`movie_id`),
  KEY `fk_movie_verdict_booking` (`booking_id`),
  KEY `idx_movie_verdicts_movie_submitted` (`movie_id`,`submitted_at`),
  KEY `idx_movie_verdicts_user_submitted` (`user_id`,`submitted_at`),
  CONSTRAINT `fk_movie_verdict_booking` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`),
  CONSTRAINT `fk_movie_verdict_movie` FOREIGN KEY (`movie_id`) REFERENCES `movies` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movie_verdicts`
--

LOCK TABLES `movie_verdicts` WRITE;
/*!40000 ALTER TABLE `movie_verdicts` DISABLE KEYS */;
/*!40000 ALTER TABLE `movie_verdicts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `movies`
--

DROP TABLE IF EXISTS `movies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movies` (
  `id` varchar(36) NOT NULL,
  `title` varchar(200) NOT NULL,
  `poster_url` varchar(2000) DEFAULT NULL,
  `backdrop_url` varchar(2000) DEFAULT NULL,
  `trailer_url` varchar(2000) DEFAULT NULL,
  `description` varchar(2000) DEFAULT NULL,
  `language` varchar(80) NOT NULL,
  `duration` int NOT NULL,
  `release_date` date DEFAULT NULL,
  `certification` varchar(30) DEFAULT NULL,
  `director` varchar(150) DEFAULT NULL,
  `production` varchar(150) DEFAULT NULL,
  `status` varchar(20) NOT NULL,
  `created_at` timestamp(6) NOT NULL,
  `updated_at` timestamp(6) NOT NULL,
  `original_title` varchar(200) DEFAULT NULL,
  `tagline` varchar(300) DEFAULT NULL,
  `original_language` varchar(80) DEFAULT NULL,
  `release_status` varchar(30) DEFAULT NULL,
  `production_status` varchar(30) DEFAULT NULL,
  `country_of_origin` varchar(100) DEFAULT NULL,
  `distributor` varchar(150) DEFAULT NULL,
  `official_website` varchar(2000) DEFAULT NULL,
  `announcement_date` date DEFAULT NULL,
  `production_start_date` date DEFAULT NULL,
  `production_end_date` date DEFAULT NULL,
  `budget` decimal(19,2) DEFAULT NULL,
  `currency_code` varchar(3) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_movies_release` (`release_status`,`release_date`),
  KEY `idx_movies_production` (`production_status`),
  KEY `idx_movies_title` (`title`),
  KEY `idx_movies_status_language` (`status`,`language`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movies`
--

LOCK TABLES `movies` WRITE;
/*!40000 ALTER TABLE `movies` DISABLE KEYS */;
INSERT INTO `movies` VALUES ('a9b70d22-4d38-4bca-94f0-8a77d3ad47c4','Antahkarana','https://drive.google.com/thumbnail?id=1qyjTFPIU-jiw_QoodI2uMwXeU_4DBejs&sz=w2000',NULL,NULL,'Temporary fictional synopsis - needs replacement with the actual movie story.','Telugu',120,'2027-01-01','U/A (unconfirmed)',NULL,NULL,'UPCOMING','2026-11-28 13:58:15.176731','2026-11-28 16:16:02.059024','Antahkarana','A Story Beyond the Visible','Telugu','UPCOMING',NULL,'India',NULL,NULL,NULL,NULL,NULL,NULL,'INR');
/*!40000 ALTER TABLE `movies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` varchar(36) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `message` varchar(500) NOT NULL,
  `type` varchar(40) NOT NULL,
  `user_id` varchar(36) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `id` varchar(36) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `booking_id` varchar(36) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `provider` varchar(80) DEFAULT NULL,
  `provider_reference` varchar(120) DEFAULT NULL,
  `status` enum('FAILED','NOT_REQUIRED','PENDING','REFUNDED','VERIFIED') NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `people`
--

DROP TABLE IF EXISTS `people`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `people` (
  `id` varchar(36) NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `biography` varchar(10000) DEFAULT NULL,
  `profile_image_url` varchar(2000) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `nationality` varchar(100) DEFAULT NULL,
  `official_website` varchar(2000) DEFAULT NULL,
  `created_at` timestamp(6) NOT NULL,
  `updated_at` timestamp(6) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_people_name` (`full_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `people`
--

LOCK TABLES `people` WRITE;
/*!40000 ALTER TABLE `people` DISABLE KEYS */;
INSERT INTO `people` VALUES ('024242e3-052b-4a6f-aa09-a89aa97789f9','Anand Reddy',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.235829','2026-11-28 16:03:28.235829'),('03487041-0168-47b8-a5b5-d6f94ef54947','Durga Prasad',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.196949','2026-11-28 16:03:28.196949'),('0544e8e5-eeca-4b51-9586-bd0f34e551c5','Sandrapalle Venkateshwarlu',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.187467','2026-11-28 16:03:28.187467'),('07d50fcf-2df9-46ce-814e-5cd924d7cdc8','Devi',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.177067','2026-11-28 16:03:28.177067'),('0ae7a257-4db6-4308-b91b-527db5b1b49e','Ashok',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.188909','2026-11-28 16:03:28.188909'),('0b9dc672-c650-4087-aeb1-39ca582ed81e','Balu',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.230088','2026-11-28 16:03:28.230088'),('0bf12e67-0616-4adb-8015-a5ca7e89f6b3','Murali',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.183438','2026-11-28 16:03:28.183438'),('0c8588b0-daa9-429e-b96b-d464e07ca81e','K. Srinivas Rao',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.248870','2026-11-28 16:03:28.248870'),('0e7e80b5-9186-407b-bd9a-9d5521eae5f7','Sangitha',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.173789','2026-11-28 16:03:28.173789'),('135b8a57-087c-4dbc-90c3-6007bcd96799','Gopi',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.190287','2026-11-28 16:03:28.190287'),('13bbb011-e4e1-4716-b986-7acf02443b88','Bhanu',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.190749','2026-11-28 16:03:28.190749'),('16ec81dc-957b-465f-9ccc-4350b427b4e7','Swathi',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.180634','2026-11-28 16:03:28.180634'),('18845f59-82f2-45ba-950a-1bc537daf2e1','Molakala Vineeth Kumar Reddy',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.257488','2026-11-28 16:03:28.257488'),('1ebaf6c4-29e0-49ed-970e-7b8e17173ef6','Venkat P.',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.248420','2026-11-28 16:03:28.248420'),('22b1d3a6-fba4-44b8-9989-3afef063aaf3','Srinu Amalapuram',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.225964','2026-11-28 16:03:28.225964'),('24a426f5-db70-4969-ac1b-0c88ee86bfbe','Ramesh',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.193048','2026-11-28 16:03:28.193048'),('294e470c-bd3e-4107-9fa1-a7b2aed842a8','Bangaru Naidu',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.230851','2026-11-28 16:03:28.230851'),('29df9a60-5f8d-4756-a309-687fb68fefe9','Ajay',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.184076','2026-11-28 16:03:28.184076'),('2bde6871-ce04-4b58-8d02-9c1983f1fed7','Praveen',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.220030','2026-11-28 16:03:28.220030'),('319462a0-1dbd-4203-bb79-0a456fc95472','Anand',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.228709','2026-11-28 16:03:28.228709'),('32d92b76-6d51-440f-bc37-45c69f877f42','Sharath Elijala',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.191687','2026-11-28 16:03:28.191687'),('355ffd1e-f500-4cb5-bb92-51e2af07e026','Prashanth',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.233874','2026-11-28 16:03:28.233874'),('359c830c-41ab-4d75-bf0b-96554f9aee3f','Upendranath Reddy',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.251596','2026-11-28 16:03:28.251596'),('396928a1-d7dc-4e6f-9818-9352995791c4','Purushotham Raju',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.223423','2026-11-28 16:03:28.223423'),('3cab5a24-d34e-484f-8b5c-31f65520e51a','Suri Babu',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.232417','2026-11-28 16:03:28.232417'),('3ff2e46b-f9be-44f5-a66f-b5e4ba69696d','Ismail',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.249605','2026-11-28 16:03:28.249605'),('43271446-f490-468e-ba69-f7f23dcc8dd5','Ranga Reddy',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.247062','2026-11-28 16:03:28.247062'),('44bd1adb-db02-4cec-9e0e-7516a7b013d2','Veerendra Babu',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.183178','2026-11-28 16:03:28.183178'),('45fb6798-ebb3-43db-bc30-94a4cefa23be','A. Raju',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.233070','2026-11-28 16:03:28.233070'),('47e84e10-0ba3-49e2-965c-4f012fbdbdfe','Krishna Murthi',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.228055','2026-11-28 16:03:28.228055'),('49ce3568-10e0-4cd8-a439-7dc11abef1ff','Rajesh',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.234982','2026-11-28 16:03:28.234982'),('578cbd8a-b363-4011-b526-cee13caab75e','Chinna',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.250695','2026-11-28 16:03:28.250695'),('5cc2a97b-4a4c-468b-b371-e394ea943a15','M. Mahidhar',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.188291','2026-11-28 16:03:28.188291'),('5d87a74c-bba1-4478-b2c3-1367d1e72ba3','Gangadhar',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.231886','2026-11-28 16:03:28.231886'),('5ee6fb69-0e35-4f18-abe3-40dd2dfb1ca9','Konda Reddy',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.226372','2026-11-28 16:03:28.226372'),('648ce5a7-a31a-48dd-aca2-fb89237751fd','Renuka',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.183693','2026-11-28 16:03:28.183693'),('64f447b8-a11d-4d3b-b1b4-f2cbe1d44742','Krishna Reddy',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.226858','2026-11-28 16:03:28.226858'),('6ac1a7fd-4f01-4825-896e-62b1acbc2ce1','Omkar',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.256060','2026-11-28 16:03:28.256060'),('6d93b4d1-6d56-4e81-b69f-bc60d3f7d7ac','Shiva',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.234368','2026-11-28 16:03:28.234368'),('724e299e-1daa-465a-ba1e-9903f6de69ea','Vennapusa Girivardhan Reddy',NULL,'https://drive.google.com/file/d/144iKRntYgIXjrmNn-NSzK0JAOgoEniZs/view?usp=sharing',NULL,NULL,NULL,'2026-11-28 16:03:28.256688','2026-11-28 16:11:02.621778'),('75d15622-399e-4a50-b1f2-71828aa0dcf1','Funbucket Udayraj',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.185540','2026-11-28 16:03:28.185540'),('76f1f3c2-086a-4660-97cf-7e9519d23bb9','Ravindra',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.233544','2026-11-28 16:03:28.233544'),('7f0a7e6d-7e19-4ab1-a2c6-591d6a148a9f','Narsimma',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.254270','2026-11-28 16:03:28.254270'),('80ef38a0-b84d-46a6-a4c5-c232048d2198','Pavan',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.197399','2026-11-28 16:03:28.197399'),('825f1c7c-455f-4978-940e-20559b3d48e8','Vamshi',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.235371','2026-11-28 16:03:28.235371'),('8417969b-46c0-4ef5-b5e4-e8666e2ee199','Prabhakar',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.229290','2026-11-28 16:03:28.229290'),('86d5be2b-b7e4-4383-96fe-f656ff2779bd','Pavan Talari',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.189457','2026-11-28 16:03:28.189457'),('87a9150a-462e-4651-befb-d0a01fcc3659','Srinivas Bhogireddy',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.172526','2026-11-28 16:03:28.172526'),('8bdc69f1-6d4f-44a6-9a59-181d1d36ec19','Naresh',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.253360','2026-11-28 16:03:28.253360'),('8f25b785-a712-432d-b7ed-4e0a3270f196','S.S. Ramanjaneyulu K',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.175911','2026-11-28 16:03:28.175911'),('966cf264-8aab-4d9c-8b64-eda016b310d3','Ananthalaxmi',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.179033','2026-11-28 16:03:28.179033'),('96812854-7182-4d1d-b541-bc2db0cfa10d','Eshwar Kasala',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.181232','2026-11-28 16:03:28.181232'),('97dd78fe-faad-474e-99df-d2eaea453a9e','Fayaz',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.182574','2026-11-28 16:03:28.182574'),('991d254d-05e8-4ae4-88f5-793dc677cf52','Sitha',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.181537','2026-11-28 16:03:28.181537'),('9caece65-38c6-4c04-a046-d6aad6fb1b88','Vishnu Vardhan Kagitha',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.195674','2026-11-28 16:03:28.195674'),('9d95ffc8-6831-4333-95d1-afe4fdc633fa','Varma',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.184385','2026-11-28 16:03:28.184385'),('a09a42c3-970a-4f95-9267-1cbe93a0ea10','Sathish',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.194390','2026-11-28 16:03:28.194390'),('a127d5ac-b26f-4c3d-8f6c-aaa439d2807d','Ragav Angadi',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.179602','2026-11-28 16:03:28.179602'),('a1c15030-1320-4b31-bc4a-9925c77fb55b','Ujwal',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.182881','2026-11-28 16:03:28.182881'),('a2829267-6e9e-47aa-8374-bb5fb4c86dcb','Shekar',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.171810','2026-11-28 16:03:28.171810'),('a39f0a7d-81f2-4947-a77f-7e30b1feb577','Chaithanya',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.170948','2026-11-28 16:03:28.170948'),('ad0119d5-d97f-4af3-82be-c17faf6f62ce','Praveen K Potnuri',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.195063','2026-11-28 16:03:28.195063'),('aeaa34d2-7e73-45f1-b477-f758f071804c','Muramalla Pavan Naga Satya Sairam',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.251976','2026-11-28 16:03:28.251976'),('b09c0335-5b8b-4aca-9c54-669805e5bec0','Sai',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.184950','2026-11-28 16:03:28.184950'),('b4862c18-bd59-444b-9292-f5e7c8c7cc4a','Ramu',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.250248','2026-11-28 16:03:28.250248'),('b4bcacdf-e7b4-43a4-839a-d1d0e40b99eb','Ravi',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.221149','2026-11-28 16:03:28.221149'),('b4de7c81-6ea1-46a1-8dbc-a2345dad274c','Giri',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.246303','2026-11-28 16:03:28.246303'),('bb47d3c1-fe5f-45af-93b5-73a352efbc95','Samanvitha Pawar',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.182299','2026-11-28 16:03:28.182299'),('bc6ac43f-943e-494f-bb96-20368778a9ed','Vikram Mahadev',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.177424','2026-11-28 16:03:28.177424'),('c6580cec-d32d-4098-b331-51805d0b2d92','Subramanyam',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.189892','2026-11-28 16:03:28.189892'),('c7f59bd2-203a-44b4-98cc-a28bf94fbe68','Shanya Kasala',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.181919','2026-11-28 16:03:28.181919'),('c853b2e1-98cf-43ca-9479-05956fed82b2','Kota Jairam',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.178289','2026-11-28 16:03:28.178289'),('ca965e74-049b-4564-931e-b24ff45e71d6','Mahender Mada',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.196447','2026-11-28 16:03:28.196447'),('cad4d87b-8039-40df-8b33-b5aa81833159','Bhavani',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.231460','2026-11-28 16:03:28.231460'),('ce890884-9860-43c3-b8a2-06b5912055a9','Chakri',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.179892','2026-11-28 16:03:28.179892'),('d0a2820b-daf5-4945-b03f-10c520fa4ddb','Surendra',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.222316','2026-11-28 16:03:28.222316'),('d16eb6e5-69e3-47a1-b333-0c389d75a421','Jashiva',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.197837','2026-11-28 16:03:28.197837'),('d1cfdad0-cc16-470f-9397-1a7b0c6c5e4a','Kutumba Rao',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.179313','2026-11-28 16:03:28.179313'),('d1e8c8ee-75aa-4fcb-8359-b574a142997e','Ganesh',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.198263','2026-11-28 16:03:28.198263'),('d3efe597-36ea-485f-aace-a7cbe2f644d1','Chiranjeevi',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.177700','2026-11-28 16:03:28.177700'),('d7e38b39-ee26-4c36-a221-ce94898ace68','Venkat',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.193597','2026-11-28 16:03:28.193597'),('d8ce5ab2-7d0b-40ad-ab62-70d70ec50034','Shubhani',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.245639','2026-11-28 16:03:28.245639'),('da2e2d47-3c4d-4ab0-84d9-f9b9748b2720','Devnash',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.225311','2026-11-28 16:03:28.225311'),('dd8ebd55-83de-42a1-85e6-b950e38b3e8a','Anil',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.255319','2026-11-28 16:03:28.255319'),('e0c450ea-2b19-4bb9-888c-4884d156e5bf','Charan Kasala',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.169882','2026-11-28 16:03:28.169882'),('e28856c3-6c5e-40e8-b77a-b79d5b3f9fea','Narendra',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.191232','2026-11-28 16:03:28.191232'),('e8fa8ea7-ca94-4483-9ade-40c76dd12490','Manika',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.168533','2026-11-28 16:03:28.168533'),('ecac8185-c706-4955-ad76-6d3dfd42dbfe','Vennapusa Girivardhan Reddy',NULL,'https://drive.google.com/file/d/144iKRntYgIXjrmNn-NSzK0JAOgoEniZs/view?usp=sharing',NULL,NULL,NULL,'2026-11-28 16:03:28.218590','2026-11-28 16:10:40.643527'),('efb39a3e-12f8-4e19-834a-cb50d52502a9','Kushalini',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.178011','2026-11-28 16:03:28.178011'),('f529365a-558a-4a4f-afae-269ef84443d8','Akula Rayachur Rahaman',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.186059','2026-11-28 16:03:28.186059'),('f855a402-bd73-429e-93bc-fc36068e8a61','Sathish Saripalli',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.178558','2026-11-28 16:03:28.178558'),('f8db8974-5577-4dd4-84b3-c1242987cf61','Ganga',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.251110','2026-11-28 16:03:28.251110'),('fa2d2846-0f11-463e-a5b7-69dd1ec577f5','Upendra',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.198693','2026-11-28 16:03:28.198693'),('fa4baf12-173d-4c92-8b81-b9c116c36bd0','Dwaraka',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.194025','2026-11-28 16:03:28.194025'),('fa98740d-e6c7-4366-b976-b4fa13daff2f','U-Pen',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.247801','2026-11-28 16:03:28.247801'),('faa29b10-a581-4c4a-b772-f3b0b7b6952d','Sri Ram',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.192234','2026-11-28 16:03:28.192234'),('fcaa1473-5a65-4183-85d7-7d44fa4ec354','Manoj Kumar Reddy',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.127744','2026-11-28 16:03:28.127744'),('fe8f76db-a799-4211-98f8-3c8b2b998cbc','Krishna',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.234702','2026-11-28 16:03:28.234702'),('fff3d771-c63c-4a4c-915e-5548d1cc2b36','Anji Reddy',NULL,NULL,NULL,NULL,NULL,'2026-11-28 16:03:28.227421','2026-11-28 16:03:28.227421');
/*!40000 ALTER TABLE `people` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `person_skills`
--

DROP TABLE IF EXISTS `person_skills`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `person_skills` (
  `person_id` varchar(36) NOT NULL,
  `skill` varchar(100) NOT NULL,
  PRIMARY KEY (`person_id`,`skill`),
  CONSTRAINT `person_skills_ibfk_1` FOREIGN KEY (`person_id`) REFERENCES `people` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `person_skills`
--

LOCK TABLES `person_skills` WRITE;
/*!40000 ALTER TABLE `person_skills` DISABLE KEYS */;
/*!40000 ALTER TABLE `person_skills` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `person_social_links`
--

DROP TABLE IF EXISTS `person_social_links`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `person_social_links` (
  `id` varchar(36) NOT NULL,
  `person_id` varchar(36) NOT NULL,
  `platform` varchar(30) NOT NULL,
  `profile_url` varchar(2000) NOT NULL,
  `username` varchar(150) DEFAULT NULL,
  `is_verified_official` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp(6) NOT NULL,
  `updated_at` timestamp(6) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_social_person` (`person_id`),
  CONSTRAINT `person_social_links_ibfk_1` FOREIGN KEY (`person_id`) REFERENCES `people` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `person_social_links`
--

LOCK TABLES `person_social_links` WRITE;
/*!40000 ALTER TABLE `person_social_links` DISABLE KEYS */;
/*!40000 ALTER TABLE `person_social_links` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews` (
  `id` varchar(36) NOT NULL,
  `author` varchar(150) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `is_highlighted` bit(1) NOT NULL,
  `movie_id` varchar(36) NOT NULL,
  `platform` varchar(80) DEFAULT NULL,
  `rating` int NOT NULL,
  `status` enum('APPROVED','PENDING','REJECTED') NOT NULL,
  `text` varchar(2000) NOT NULL,
  `thumbnail` varchar(500) DEFAULT NULL,
  `title` varchar(180) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `user_id` varchar(36) DEFAULT NULL,
  `video_url` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `screens`
--

DROP TABLE IF EXISTS `screens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `screens` (
  `id` varchar(36) NOT NULL,
  `active_layout_version_id` varchar(36) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `layout_locked` bit(1) NOT NULL,
  `layout_version` int NOT NULL,
  `name` varchar(100) NOT NULL,
  `number` int NOT NULL,
  `row_count` int NOT NULL,
  `seats_per_row` int NOT NULL,
  `status` enum('ACTIVE','INACTIVE') NOT NULL,
  `theatre_id` varchar(36) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `screens`
--

LOCK TABLES `screens` WRITE;
/*!40000 ALTER TABLE `screens` DISABLE KEYS */;
/*!40000 ALTER TABLE `screens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `seat_holds`
--

DROP TABLE IF EXISTS `seat_holds`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `seat_holds` (
  `id` varchar(36) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `expires_at` datetime(6) NOT NULL,
  `held_at` datetime(6) NOT NULL,
  `seat_id` varchar(80) NOT NULL,
  `show_id` varchar(36) NOT NULL,
  `status` enum('ACTIVE','CANCELLED','CONVERTED','EXPIRED') NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `user_id` varchar(36) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seat_holds`
--

LOCK TABLES `seat_holds` WRITE;
/*!40000 ALTER TABLE `seat_holds` DISABLE KEYS */;
/*!40000 ALTER TABLE `seat_holds` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `seats`
--

DROP TABLE IF EXISTS `seats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `seats` (
  `id` varchar(80) NOT NULL,
  `category` varchar(40) NOT NULL,
  `color` varchar(7) DEFAULT NULL,
  `column_number` int NOT NULL,
  `disabled` bit(1) NOT NULL,
  `label` varchar(80) NOT NULL,
  `row_number` int NOT NULL,
  `screen_id` varchar(36) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKl7cbofci3ul82af1wd0ipfhq6` (`screen_id`,`label`),
  CONSTRAINT `FKle5tj2wlw9xe9wat223f2dq8j` FOREIGN KEY (`screen_id`) REFERENCES `screens` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seats`
--

LOCK TABLES `seats` WRITE;
/*!40000 ALTER TABLE `seats` DISABLE KEYS */;
/*!40000 ALTER TABLE `seats` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shows`
--

DROP TABLE IF EXISTS `shows`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `shows` (
  `id` varchar(36) NOT NULL,
  `booking_closes` datetime(6) DEFAULT NULL,
  `booking_opens` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `date` date NOT NULL,
  `end_time` time(6) NOT NULL,
  `hold_minutes` int NOT NULL,
  `layout_version` int NOT NULL,
  `layout_version_id` varchar(36) DEFAULT NULL,
  `max_tickets_per_mobile` int NOT NULL,
  `movie_id` varchar(36) NOT NULL,
  `require_admin_confirmation` bit(1) NOT NULL,
  `screen_id` varchar(36) NOT NULL,
  `seat_prices` json DEFAULT NULL,
  `start_time` time(6) NOT NULL,
  `status` enum('CANCELLED','CLOSED','OPEN') NOT NULL,
  `theatre_id` varchar(36) NOT NULL,
  `ticket_price` decimal(10,2) NOT NULL,
  `ticket_type` enum('FREE','PAID') NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shows`
--

LOCK TABLES `shows` WRITE;
/*!40000 ALTER TABLE `shows` DISABLE KEYS */;
/*!40000 ALTER TABLE `shows` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `theatre_ratings`
--

DROP TABLE IF EXISTS `theatre_ratings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `theatre_ratings` (
  `id` varchar(36) NOT NULL,
  `show_id` varchar(36) NOT NULL,
  `movie_id` varchar(36) NOT NULL,
  `theatre_id` varchar(36) NOT NULL,
  `voter_id` varchar(64) NOT NULL,
  `rating` int NOT NULL,
  `created_at` timestamp(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_theatre_rating_show_voter` (`show_id`,`voter_id`),
  KEY `idx_theatre_rating_show` (`show_id`),
  KEY `idx_theatre_rating_movie` (`movie_id`),
  CONSTRAINT `chk_theatre_rating_score` CHECK ((`rating` between 1 and 5))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `theatre_ratings`
--

LOCK TABLES `theatre_ratings` WRITE;
/*!40000 ALTER TABLE `theatre_ratings` DISABLE KEYS */;
/*!40000 ALTER TABLE `theatre_ratings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `theatres`
--

DROP TABLE IF EXISTS `theatres`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `theatres` (
  `id` varchar(36) NOT NULL,
  `address` varchar(500) NOT NULL,
  `city` varchar(100) NOT NULL,
  `contact` varchar(80) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `map_url` varchar(500) DEFAULT NULL,
  `name` varchar(180) NOT NULL,
  `state` varchar(100) NOT NULL,
  `status` enum('ACTIVE','INACTIVE') NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `theatres`
--

LOCK TABLES `theatres` WRITE;
/*!40000 ALTER TABLE `theatres` DISABLE KEYS */;
/*!40000 ALTER TABLE `theatres` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ticket_scan_audits`
--

DROP TABLE IF EXISTS `ticket_scan_audits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ticket_scan_audits` (
  `id` varchar(36) NOT NULL,
  `booking_id` varchar(36) DEFAULT NULL,
  `credential_hash` varchar(64) NOT NULL,
  `result` varchar(40) NOT NULL,
  `scanned_at` datetime(6) NOT NULL,
  `staff_id` varchar(36) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_ticket_scan_audits_booking` (`booking_id`,`scanned_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ticket_scan_audits`
--

LOCK TABLES `ticket_scan_audits` WRITE;
/*!40000 ALTER TABLE `ticket_scan_audits` DISABLE KEYS */;
/*!40000 ALTER TABLE `ticket_scan_audits` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `venue_media`
--

DROP TABLE IF EXISTS `venue_media`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `venue_media` (
  `id` varchar(36) NOT NULL,
  `title` varchar(180) DEFAULT NULL,
  `type` enum('IMAGE','VIDEO') NOT NULL,
  `url` varchar(500) NOT NULL,
  `theatre_id` varchar(36) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKh7sfsyixp9mob4hmxaskkent4` (`theatre_id`),
  CONSTRAINT `FKh7sfsyixp9mob4hmxaskkent4` FOREIGN KEY (`theatre_id`) REFERENCES `theatres` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `venue_media`
--

LOCK TABLES `venue_media` WRITE;
/*!40000 ALTER TABLE `venue_media` DISABLE KEYS */;
/*!40000 ALTER TABLE `venue_media` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `waiting_list_entries`
--

DROP TABLE IF EXISTS `waiting_list_entries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `waiting_list_entries` (
  `id` varchar(36) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `offer_expires_at` datetime(6) DEFAULT NULL,
  `position` int NOT NULL,
  `requested_seats_count` int NOT NULL,
  `show_id` varchar(36) NOT NULL,
  `status` enum('CANCELLED','CONVERTED','EXPIRED','OFFERED','WAITING') NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `user_id` varchar(36) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `waiting_list_entries`
--

LOCK TABLES `waiting_list_entries` WRITE;
/*!40000 ALTER TABLE `waiting_list_entries` DISABLE KEYS */;
/*!40000 ALTER TABLE `waiting_list_entries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'av_business'
--

--
-- Dumping routines for database 'av_business'
--

--
-- Current Database: `social_media`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `social_media` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_bin */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `social_media`;

--
-- Table structure for table `application_content`
--

DROP TABLE IF EXISTS `application_content`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `application_content` (
  `id` varchar(64) COLLATE utf8mb4_bin NOT NULL,
  `request_key` varchar(128) COLLATE utf8mb4_bin NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_bin NOT NULL,
  `caption` text COLLATE utf8mb4_bin NOT NULL,
  `content_type` varchar(16) COLLATE utf8mb4_bin NOT NULL,
  `media_type` varchar(64) COLLATE utf8mb4_bin DEFAULT NULL,
  `media_size` bigint NOT NULL DEFAULT '0',
  `youtube_privacy` varchar(16) COLLATE utf8mb4_bin NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `topic` varchar(16) COLLATE utf8mb4_bin DEFAULT NULL,
  `category_name` varchar(255) COLLATE utf8mb4_bin DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_content_request` (`request_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `application_content`
--

LOCK TABLES `application_content` WRITE;
/*!40000 ALTER TABLE `application_content` DISABLE KEYS */;
/*!40000 ALTER TABLE `application_content` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `application_video_assignment_audit`
--

DROP TABLE IF EXISTS `application_video_assignment_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `application_video_assignment_audit` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `content_id` bigint NOT NULL,
  `old_video_id` varchar(64) COLLATE utf8mb4_bin DEFAULT NULL,
  `new_video_id` varchar(64) COLLATE utf8mb4_bin DEFAULT NULL,
  `changed_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `ix_video_assignment_audit_content` (`content_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `application_video_assignment_audit`
--

LOCK TABLES `application_video_assignment_audit` WRITE;
/*!40000 ALTER TABLE `application_video_assignment_audit` DISABLE KEYS */;
/*!40000 ALTER TABLE `application_video_assignment_audit` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `application_video_uploads`
--

DROP TABLE IF EXISTS `application_video_uploads`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `application_video_uploads` (
  `content_id` bigint NOT NULL,
  `video_id` varchar(64) COLLATE utf8mb4_bin NOT NULL,
  `assigned_at` datetime(6) NOT NULL,
  PRIMARY KEY (`content_id`),
  KEY `ix_video_uploads` (`video_id`),
  CONSTRAINT `application_video_uploads_ibfk_1` FOREIGN KEY (`content_id`) REFERENCES `social_content` (`id`),
  CONSTRAINT `application_video_uploads_ibfk_2` FOREIGN KEY (`video_id`) REFERENCES `application_videos` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `application_video_uploads`
--

LOCK TABLES `application_video_uploads` WRITE;
/*!40000 ALTER TABLE `application_video_uploads` DISABLE KEYS */;
/*!40000 ALTER TABLE `application_video_uploads` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `application_videos`
--

DROP TABLE IF EXISTS `application_videos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `application_videos` (
  `id` varchar(64) COLLATE utf8mb4_bin NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_bin NOT NULL,
  `description` text COLLATE utf8mb4_bin,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `title_match_key` char(64) CHARACTER SET ascii COLLATE ascii_bin DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_application_video_title` (`title_match_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `application_videos`
--

LOCK TABLES `application_videos` WRITE;
/*!40000 ALTER TABLE `application_videos` DISABLE KEYS */;
/*!40000 ALTER TABLE `application_videos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `flyway_schema_history`
--

DROP TABLE IF EXISTS `flyway_schema_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `flyway_schema_history` (
  `installed_rank` int NOT NULL,
  `version` varchar(50) COLLATE utf8mb4_bin DEFAULT NULL,
  `description` varchar(200) COLLATE utf8mb4_bin NOT NULL,
  `type` varchar(20) COLLATE utf8mb4_bin NOT NULL,
  `script` varchar(1000) COLLATE utf8mb4_bin NOT NULL,
  `checksum` int DEFAULT NULL,
  `installed_by` varchar(100) COLLATE utf8mb4_bin NOT NULL,
  `installed_on` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `execution_time` int NOT NULL,
  `success` tinyint(1) NOT NULL,
  PRIMARY KEY (`installed_rank`),
  KEY `flyway_schema_history_s_idx` (`success`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `flyway_schema_history`
--

LOCK TABLES `flyway_schema_history` WRITE;
/*!40000 ALTER TABLE `flyway_schema_history` DISABLE KEYS */;
INSERT INTO `flyway_schema_history` VALUES (1,'1','schema','SQL','V1__schema.sql',1020986404,'social_media','2026-11-16 04:25:43',683,1),(2,'2','account leases','SQL','V2__account_leases.sql',-1983595248,'social_media','2026-11-16 04:25:43',80,1),(3,'3','reconciliation','SQL','V3__reconciliation.sql',1706811781,'social_media','2026-11-16 04:25:43',161,1),(4,'4','provider progress','SQL','V4__provider_progress.sql',1801486980,'social_media','2026-11-16 04:25:43',148,1),(5,'5','comments and application videos','SQL','V5__comments_and_application_videos.sql',440613006,'social_media','2026-11-16 04:25:44',470,1),(6,'6','statistics','SQL','V6__statistics.sql',-1344789710,'social_media','2026-11-16 04:25:44',238,1),(7,'7','publishing','SQL','V7__publishing.sql',940791608,'social_media','2026-11-16 04:25:44',219,1),(8,'8','comment replies','SQL','V8__comment_replies.sql',1189178791,'social_media','2026-11-16 04:25:45',313,1),(9,'9','audience video assignments','SQL','V9__audience_video_assignments.sql',-423296738,'social_media','2026-11-16 04:25:45',168,1),(10,'10','post categories and review','SQL','V10__post_categories_and_review.sql',2124846295,'social_media','2026-11-16 04:25:45',294,1),(11,'11','video title matching','SQL','V11__video_title_matching.sql',692211400,'social_media','2026-11-16 04:25:45',218,1),(12,'12','backfill video title matching','JDBC','db.migration.V12__backfill_video_title_matching',NULL,'social_media','2026-11-16 04:25:45',65,1),(13,'13','outbound top level comments','SQL','V13__outbound_top_level_comments.sql',-919301896,'social_media','2026-11-16 04:25:46',281,1);
/*!40000 ALTER TABLE `flyway_schema_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `social_account_leases`
--

DROP TABLE IF EXISTS `social_account_leases`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `social_account_leases` (
  `account_id` bigint NOT NULL,
  `owner` varchar(36) COLLATE utf8mb4_bin DEFAULT NULL,
  `expires_at` datetime(6) NOT NULL,
  PRIMARY KEY (`account_id`),
  CONSTRAINT `social_account_leases_ibfk_1` FOREIGN KEY (`account_id`) REFERENCES `social_accounts` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `social_account_leases`
--

LOCK TABLES `social_account_leases` WRITE;
/*!40000 ALTER TABLE `social_account_leases` DISABLE KEYS */;
/*!40000 ALTER TABLE `social_account_leases` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `social_accounts`
--

DROP TABLE IF EXISTS `social_accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `social_accounts` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `platform` varchar(32) COLLATE utf8mb4_bin NOT NULL,
  `external_account_id` varchar(191) COLLATE utf8mb4_bin NOT NULL,
  `account_name` varchar(255) COLLATE utf8mb4_bin DEFAULT NULL,
  `enabled` bit(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_account` (`platform`,`external_account_id`),
  KEY `ix_enabled` (`enabled`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `social_accounts`
--

LOCK TABLES `social_accounts` WRITE;
/*!40000 ALTER TABLE `social_accounts` DISABLE KEYS */;
/*!40000 ALTER TABLE `social_accounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `social_comment_replies`
--

DROP TABLE IF EXISTS `social_comment_replies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `social_comment_replies` (
  `id` varchar(36) COLLATE utf8mb4_bin NOT NULL,
  `comment_id` bigint DEFAULT NULL,
  `request_key` varchar(128) COLLATE utf8mb4_bin NOT NULL,
  `reply_text` longtext COLLATE utf8mb4_bin NOT NULL,
  `actor` varchar(191) COLLATE utf8mb4_bin NOT NULL,
  `status` varchar(32) COLLATE utf8mb4_bin NOT NULL,
  `external_reply_id` varchar(191) COLLATE utf8mb4_bin DEFAULT NULL,
  `reconciled_by` varchar(191) COLLATE utf8mb4_bin DEFAULT NULL,
  `error_message` varchar(255) COLLATE utf8mb4_bin DEFAULT NULL,
  `attempts` int NOT NULL DEFAULT '0',
  `next_attempt_at` datetime(6) DEFAULT NULL,
  `started_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `content_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_reply_request` (`actor`,`request_key`),
  KEY `ix_reply_queue` (`status`,`created_at`),
  KEY `comment_id` (`comment_id`),
  KEY `fk_outbound_comment_content` (`content_id`),
  CONSTRAINT `fk_outbound_comment_content` FOREIGN KEY (`content_id`) REFERENCES `social_content` (`id`),
  CONSTRAINT `social_comment_replies_ibfk_1` FOREIGN KEY (`comment_id`) REFERENCES `social_comments` (`id`),
  CONSTRAINT `ck_outbound_comment_target` CHECK ((((`comment_id` is not null) and (`content_id` is null)) or ((`comment_id` is null) and (`content_id` is not null))))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `social_comment_replies`
--

LOCK TABLES `social_comment_replies` WRITE;
/*!40000 ALTER TABLE `social_comment_replies` DISABLE KEYS */;
/*!40000 ALTER TABLE `social_comment_replies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `social_comment_tasks`
--

DROP TABLE IF EXISTS `social_comment_tasks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `social_comment_tasks` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `content_id` bigint NOT NULL,
  `parent_external_id` varchar(191) COLLATE utf8mb4_bin NOT NULL DEFAULT '',
  `page_cursor` text COLLATE utf8mb4_bin,
  `due_at` datetime(6) NOT NULL,
  `last_success_at` datetime(6) DEFAULT NULL,
  `status` varchar(32) COLLATE utf8mb4_bin NOT NULL DEFAULT 'PENDING',
  `error_message` varchar(255) COLLATE utf8mb4_bin DEFAULT NULL,
  `pages_fetched` bigint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_comment_task` (`content_id`,`parent_external_id`),
  KEY `ix_comment_due` (`due_at`),
  CONSTRAINT `social_comment_tasks_ibfk_1` FOREIGN KEY (`content_id`) REFERENCES `social_content` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `social_comment_tasks`
--

LOCK TABLES `social_comment_tasks` WRITE;
/*!40000 ALTER TABLE `social_comment_tasks` DISABLE KEYS */;
/*!40000 ALTER TABLE `social_comment_tasks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `social_comments`
--

DROP TABLE IF EXISTS `social_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `social_comments` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `content_id` bigint NOT NULL,
  `external_comment_id` varchar(191) COLLATE utf8mb4_bin NOT NULL,
  `parent_external_id` varchar(191) COLLATE utf8mb4_bin DEFAULT NULL,
  `author_id` varchar(255) COLLATE utf8mb4_bin DEFAULT NULL,
  `author_name` varchar(255) COLLATE utf8mb4_bin DEFAULT NULL,
  `comment_text` longtext COLLATE utf8mb4_bin,
  `published_at` datetime(6) DEFAULT NULL,
  `provider_updated_at` datetime(6) DEFAULT NULL,
  `retrieved_at` datetime(6) NOT NULL,
  `like_count` bigint DEFAULT NULL,
  `reply_count` bigint DEFAULT NULL,
  `resolved_at` datetime(6) DEFAULT NULL,
  `resolved_by` varchar(191) COLLATE utf8mb4_bin DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_comment` (`content_id`,`external_comment_id`),
  KEY `ix_comments_parent` (`content_id`,`parent_external_id`),
  CONSTRAINT `social_comments_ibfk_1` FOREIGN KEY (`content_id`) REFERENCES `social_content` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `social_comments`
--

LOCK TABLES `social_comments` WRITE;
/*!40000 ALTER TABLE `social_comments` DISABLE KEYS */;
/*!40000 ALTER TABLE `social_comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `social_content`
--

DROP TABLE IF EXISTS `social_content`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `social_content` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `account_id` bigint NOT NULL,
  `platform` varchar(32) COLLATE utf8mb4_bin NOT NULL,
  `external_content_id` varchar(191) COLLATE utf8mb4_bin NOT NULL,
  `content_type` varchar(32) COLLATE utf8mb4_bin DEFAULT NULL,
  `provider_content_type` varchar(64) COLLATE utf8mb4_bin DEFAULT NULL,
  `author_id` varchar(255) COLLATE utf8mb4_bin DEFAULT NULL,
  `author_name` varchar(255) COLLATE utf8mb4_bin DEFAULT NULL,
  `title` text COLLATE utf8mb4_bin,
  `caption` longtext COLLATE utf8mb4_bin,
  `permalink` text COLLATE utf8mb4_bin,
  `thumbnail_url` text COLLATE utf8mb4_bin,
  `published_at` datetime(6) DEFAULT NULL,
  `provider_updated_at` datetime(6) DEFAULT NULL,
  `retrieved_at` datetime(6) DEFAULT NULL,
  `engagement_metadata` json DEFAULT NULL,
  `provider_metadata` json DEFAULT NULL,
  `content_status` varchar(32) COLLATE utf8mb4_bin DEFAULT NULL,
  `fingerprint` varchar(64) COLLATE utf8mb4_bin DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_content` (`platform`,`account_id`,`external_content_id`),
  KEY `ix_published` (`account_id`,`published_at`),
  CONSTRAINT `social_content_ibfk_1` FOREIGN KEY (`account_id`) REFERENCES `social_accounts` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `social_content`
--

LOCK TABLES `social_content` WRITE;
/*!40000 ALTER TABLE `social_content` DISABLE KEYS */;
/*!40000 ALTER TABLE `social_content` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `social_credentials`
--

DROP TABLE IF EXISTS `social_credentials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `social_credentials` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `account_id` bigint NOT NULL,
  `credential_reference` varchar(255) COLLATE utf8mb4_bin NOT NULL,
  `expires_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_credential` (`account_id`),
  CONSTRAINT `social_credentials_ibfk_1` FOREIGN KEY (`account_id`) REFERENCES `social_accounts` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `social_credentials`
--

LOCK TABLES `social_credentials` WRITE;
/*!40000 ALTER TABLE `social_credentials` DISABLE KEYS */;
/*!40000 ALTER TABLE `social_credentials` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `social_media_assets`
--

DROP TABLE IF EXISTS `social_media_assets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `social_media_assets` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `content_id` bigint NOT NULL,
  `external_asset_id` varchar(191) COLLATE utf8mb4_bin NOT NULL,
  `media_type` varchar(32) COLLATE utf8mb4_bin DEFAULT NULL,
  `media_url` text COLLATE utf8mb4_bin,
  `thumbnail_url` text COLLATE utf8mb4_bin,
  `width` int DEFAULT NULL,
  `height` int DEFAULT NULL,
  `duration_seconds` decimal(18,6) DEFAULT NULL,
  `display_order` int NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_asset` (`content_id`,`external_asset_id`),
  CONSTRAINT `social_media_assets_ibfk_1` FOREIGN KEY (`content_id`) REFERENCES `social_content` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `social_media_assets`
--

LOCK TABLES `social_media_assets` WRITE;
/*!40000 ALTER TABLE `social_media_assets` DISABLE KEYS */;
/*!40000 ALTER TABLE `social_media_assets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `social_post_reviews`
--

DROP TABLE IF EXISTS `social_post_reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `social_post_reviews` (
  `content_id` bigint NOT NULL,
  `status` varchar(16) COLLATE utf8mb4_bin NOT NULL,
  `topic` varchar(16) COLLATE utf8mb4_bin NOT NULL,
  `category_name` varchar(255) COLLATE utf8mb4_bin NOT NULL,
  `reviewed_by` varchar(191) COLLATE utf8mb4_bin NOT NULL,
  `reviewed_at` datetime(6) NOT NULL,
  PRIMARY KEY (`content_id`),
  KEY `ix_review_status` (`status`,`content_id`),
  KEY `ix_review_category` (`topic`,`category_name`),
  CONSTRAINT `social_post_reviews_ibfk_1` FOREIGN KEY (`content_id`) REFERENCES `social_content` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `social_post_reviews`
--

LOCK TABLES `social_post_reviews` WRITE;
/*!40000 ALTER TABLE `social_post_reviews` DISABLE KEYS */;
/*!40000 ALTER TABLE `social_post_reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `social_publications`
--

DROP TABLE IF EXISTS `social_publications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `social_publications` (
  `id` varchar(64) COLLATE utf8mb4_bin NOT NULL,
  `content_id` varchar(64) COLLATE utf8mb4_bin NOT NULL,
  `platform` varchar(32) COLLATE utf8mb4_bin NOT NULL,
  `external_account_id` varchar(191) COLLATE utf8mb4_bin NOT NULL,
  `status` varchar(32) COLLATE utf8mb4_bin NOT NULL,
  `resume_status` varchar(32) COLLATE utf8mb4_bin DEFAULT NULL,
  `remote_reference` text COLLATE utf8mb4_bin,
  `external_content_id` varchar(191) COLLATE utf8mb4_bin DEFAULT NULL,
  `permalink` text COLLATE utf8mb4_bin,
  `error_message` varchar(255) COLLATE utf8mb4_bin DEFAULT NULL,
  `attempts` int NOT NULL DEFAULT '0',
  `next_attempt_at` datetime(6) NOT NULL,
  `deadline_at` datetime(6) NOT NULL,
  `started_at` datetime(6) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_publication` (`content_id`,`platform`,`external_account_id`),
  KEY `ix_publication_due` (`status`,`next_attempt_at`),
  CONSTRAINT `social_publications_ibfk_1` FOREIGN KEY (`content_id`) REFERENCES `application_content` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `social_publications`
--

LOCK TABLES `social_publications` WRITE;
/*!40000 ALTER TABLE `social_publications` DISABLE KEYS */;
/*!40000 ALTER TABLE `social_publications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `social_statistics_history`
--

DROP TABLE IF EXISTS `social_statistics_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `social_statistics_history` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `task_id` bigint NOT NULL,
  `snapshot_bucket` bigint NOT NULL,
  `observed_at` datetime(6) NOT NULL,
  `window_from` date NOT NULL,
  `window_to` date NOT NULL,
  `result` json NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_statistics_snapshot` (`task_id`,`snapshot_bucket`),
  CONSTRAINT `social_statistics_history_ibfk_1` FOREIGN KEY (`task_id`) REFERENCES `social_statistics_tasks` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `social_statistics_history`
--

LOCK TABLES `social_statistics_history` WRITE;
/*!40000 ALTER TABLE `social_statistics_history` DISABLE KEYS */;
/*!40000 ALTER TABLE `social_statistics_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `social_statistics_tasks`
--

DROP TABLE IF EXISTS `social_statistics_tasks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `social_statistics_tasks` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `account_id` bigint NOT NULL,
  `content_id` bigint NOT NULL DEFAULT '0',
  `operation` varchar(191) COLLATE utf8mb4_bin NOT NULL,
  `enabled` tinyint(1) NOT NULL DEFAULT '1',
  `due_at` datetime(6) NOT NULL,
  `status` varchar(32) COLLATE utf8mb4_bin NOT NULL DEFAULT 'PENDING',
  `last_attempt_at` datetime(6) DEFAULT NULL,
  `last_success_at` datetime(6) DEFAULT NULL,
  `error_message` varchar(255) COLLATE utf8mb4_bin DEFAULT NULL,
  `page_cursor` text COLLATE utf8mb4_bin,
  `progress` json DEFAULT NULL,
  `seen_cursors` json DEFAULT NULL,
  `window_from` date DEFAULT NULL,
  `window_to` date DEFAULT NULL,
  `result` json DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_statistics_task` (`account_id`,`content_id`,`operation`),
  KEY `ix_statistics_due` (`account_id`,`enabled`,`due_at`),
  CONSTRAINT `social_statistics_tasks_ibfk_1` FOREIGN KEY (`account_id`) REFERENCES `social_accounts` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `social_statistics_tasks`
--

LOCK TABLES `social_statistics_tasks` WRITE;
/*!40000 ALTER TABLE `social_statistics_tasks` DISABLE KEYS */;
/*!40000 ALTER TABLE `social_statistics_tasks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `social_sync_checkpoints`
--

DROP TABLE IF EXISTS `social_sync_checkpoints`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `social_sync_checkpoints` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `account_id` bigint NOT NULL,
  `sync_mode` varchar(32) COLLATE utf8mb4_bin NOT NULL,
  `last_successful_sync_at` datetime(6) DEFAULT NULL,
  `provider_high_watermark` text COLLATE utf8mb4_bin,
  `backfill_cursor` text COLLATE utf8mb4_bin,
  `backfill_completed` bit(1) NOT NULL,
  `last_attempt_at` datetime(6) DEFAULT NULL,
  `last_status` varchar(32) COLLATE utf8mb4_bin DEFAULT NULL,
  `window_from` datetime(6) DEFAULT NULL,
  `window_to` datetime(6) DEFAULT NULL,
  `window_cursor` text COLLATE utf8mb4_bin,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `last_reconciled_at` datetime(6) DEFAULT NULL,
  `window_reconciliation` bit(1) NOT NULL DEFAULT b'0',
  `retry_not_before` datetime(6) DEFAULT NULL,
  `ephemeral_cursor` text COLLATE utf8mb4_bin,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_checkpoint` (`account_id`,`sync_mode`),
  CONSTRAINT `social_sync_checkpoints_ibfk_1` FOREIGN KEY (`account_id`) REFERENCES `social_accounts` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `social_sync_checkpoints`
--

LOCK TABLES `social_sync_checkpoints` WRITE;
/*!40000 ALTER TABLE `social_sync_checkpoints` DISABLE KEYS */;
/*!40000 ALTER TABLE `social_sync_checkpoints` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `social_sync_jobs`
--

DROP TABLE IF EXISTS `social_sync_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `social_sync_jobs` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `account_id` bigint NOT NULL,
  `sync_mode` varchar(32) COLLATE utf8mb4_bin DEFAULT NULL,
  `started_at` datetime(6) DEFAULT NULL,
  `completed_at` datetime(6) DEFAULT NULL,
  `status` varchar(32) COLLATE utf8mb4_bin DEFAULT NULL,
  `fetched_count` bigint NOT NULL,
  `inserted_count` bigint NOT NULL,
  `updated_count` bigint NOT NULL,
  `skipped_count` bigint NOT NULL,
  `failed_count` bigint NOT NULL,
  `error_message` text COLLATE utf8mb4_bin,
  PRIMARY KEY (`id`),
  KEY `ix_job` (`account_id`,`started_at`),
  CONSTRAINT `social_sync_jobs_ibfk_1` FOREIGN KEY (`account_id`) REFERENCES `social_accounts` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `social_sync_jobs`
--

LOCK TABLES `social_sync_jobs` WRITE;
/*!40000 ALTER TABLE `social_sync_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `social_sync_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `video_user_assignments`
--

DROP TABLE IF EXISTS `video_user_assignments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `video_user_assignments` (
  `id` varchar(36) COLLATE utf8mb4_bin NOT NULL,
  `video_id` varchar(64) COLLATE utf8mb4_bin NOT NULL,
  `user_id` varchar(36) COLLATE utf8mb4_bin NOT NULL,
  `assigned_by` varchar(36) COLLATE utf8mb4_bin NOT NULL,
  `assignment_source` varchar(32) COLLATE utf8mb4_bin NOT NULL,
  `assigned_at` timestamp(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_audience_video` (`video_id`,`user_id`),
  KEY `ix_assignment_user` (`user_id`,`assigned_at`,`id`),
  KEY `ix_assignment_actor` (`assigned_by`),
  CONSTRAINT `fk_audience_video` FOREIGN KEY (`video_id`) REFERENCES `application_videos` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `video_user_assignments`
--

LOCK TABLES `video_user_assignments` WRITE;
/*!40000 ALTER TABLE `video_user_assignments` DISABLE KEYS */;
/*!40000 ALTER TABLE `video_user_assignments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'social_media'
--

--
-- Dumping routines for database 'social_media'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-28 17:41:57
