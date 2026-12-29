-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: vikao
-- ------------------------------------------------------
-- Server version	8.0.46-0ubuntu0.24.04.6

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
-- Table structure for table `activity_log`
--

DROP TABLE IF EXISTS `activity_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `activity_log` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned DEFAULT NULL,
  `action` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject_type` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subject_id` bigint unsigned DEFAULT NULL,
  `meta` json DEFAULT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_act_user` (`user_id`,`created_at`),
  KEY `idx_act_subject` (`subject_type`,`subject_id`)
) ENGINE=InnoDB AUTO_INCREMENT=91 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activity_log`
--

LOCK TABLES `activity_log` WRITE;
/*!40000 ALTER TABLE `activity_log` DISABLE KEYS */;
INSERT INTO `activity_log` VALUES (1,3,'listing.create','listing',1,NULL,'0.0.0.0','','2026-10-17 20:22:51'),(2,4,'listing.create','listing',2,NULL,'0.0.0.0','','2026-10-17 20:22:52'),(3,5,'listing.create','listing',3,NULL,'0.0.0.0','','2026-10-17 20:22:52'),(4,6,'listing.create','listing',4,NULL,'0.0.0.0','','2026-10-17 20:22:53'),(5,4,'listing.create','listing',5,NULL,'0.0.0.0','','2026-10-17 20:22:53'),(6,6,'listing.create','listing',6,NULL,'0.0.0.0','','2026-10-17 20:22:54'),(7,3,'listing.create','listing',7,NULL,'0.0.0.0','','2026-10-17 20:22:54'),(8,5,'listing.create','listing',8,NULL,'0.0.0.0','','2026-10-17 20:22:55'),(9,6,'listing.create','listing',9,NULL,'0.0.0.0','','2026-10-17 20:22:55'),(10,3,'listing.create','listing',10,NULL,'0.0.0.0','','2026-10-17 20:22:56'),(11,4,'listing.create','listing',11,NULL,'0.0.0.0','','2026-10-17 20:22:56'),(12,7,'listing.create','listing',12,NULL,'0.0.0.0','','2026-10-17 20:22:57'),(13,7,'listing.create','listing',13,NULL,'0.0.0.0','','2026-10-17 20:22:57'),(14,5,'listing.create','listing',14,NULL,'0.0.0.0','','2026-10-17 20:22:58'),(15,4,'listing.create','listing',15,NULL,'0.0.0.0','','2026-10-17 20:22:58'),(16,1,'listing.create','listing',16,NULL,'0.0.0.0','','2026-10-17 20:22:59'),(17,1,'listing.create','listing',17,NULL,'0.0.0.0','','2026-10-17 20:22:59'),(18,1,'listing.create','listing',18,NULL,'0.0.0.0','','2026-10-17 20:23:00'),(19,1,'listing.create','listing',19,NULL,'0.0.0.0','','2026-10-17 20:23:00'),(20,8,'auth.login',NULL,NULL,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 20:32:46'),(21,9,'auth.login',NULL,NULL,NULL,'102.206.114.252','Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.6.1 Mobile/15E148 Safari/604.1','2026-10-17 20:36:07'),(22,8,'listing.create','listing',20,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 20:49:41'),(23,8,'pms.approve','listing',20,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 20:54:30'),(24,8,'auth.logout',NULL,NULL,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 20:59:27'),(25,3,'auth.login',NULL,NULL,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 21:00:34'),(26,3,'listing.update','listing',1,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 21:06:11'),(27,3,'listing.update','listing',10,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 21:12:12'),(28,3,'listing.update','listing',7,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 21:15:19'),(29,3,'auth.logout',NULL,NULL,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 21:15:42'),(30,3,'auth.login',NULL,NULL,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 21:16:35'),(31,3,'auth.logout',NULL,NULL,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 21:17:56'),(32,4,'auth.login',NULL,NULL,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 21:19:32'),(33,4,'listing.update','listing',2,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 21:24:07'),(34,4,'listing.update','listing',15,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 21:31:23'),(35,4,'listing.update','listing',11,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 21:35:04'),(36,4,'listing.update','listing',5,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 21:37:33'),(37,4,'auth.logout',NULL,NULL,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 21:38:02'),(38,5,'auth.login',NULL,NULL,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 21:38:17'),(39,5,'listing.update','listing',8,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 21:41:38'),(40,5,'listing.update','listing',3,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 21:43:29'),(41,5,'listing.update','listing',14,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 21:45:28'),(42,5,'auth.logout',NULL,NULL,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 21:45:39'),(43,5,'auth.login',NULL,NULL,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 21:46:55'),(44,5,'auth.logout',NULL,NULL,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 21:50:54'),(45,6,'auth.login',NULL,NULL,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 21:51:09'),(46,6,'listing.update','listing',9,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 21:53:03'),(47,6,'listing.update','listing',6,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 21:56:23'),(48,6,'listing.update','listing',4,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 21:57:46'),(49,6,'auth.logout',NULL,NULL,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 21:57:54'),(50,7,'auth.login',NULL,NULL,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 21:58:09'),(51,7,'listing.update','listing',12,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 22:00:46'),(52,7,'listing.update','listing',13,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 22:03:51'),(53,7,'auth.logout',NULL,NULL,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 22:04:03'),(54,1,'auth.login',NULL,NULL,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 22:04:39'),(55,1,'pms.approve','listing',15,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 22:05:15'),(56,1,'pms.approve','listing',14,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 22:05:16'),(57,1,'pms.approve','listing',1,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 22:05:17'),(58,1,'pms.approve','listing',10,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 22:05:18'),(59,1,'pms.approve','listing',7,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 22:05:20'),(60,1,'pms.approve','listing',2,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 22:05:21'),(61,1,'pms.approve','listing',11,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 22:05:31'),(62,1,'pms.approve','listing',5,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 22:05:32'),(63,1,'pms.approve','listing',8,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 22:05:33'),(64,1,'pms.approve','listing',3,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 22:05:34'),(65,1,'pms.approve','listing',9,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 22:05:35'),(66,1,'pms.approve','listing',6,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 22:05:36'),(67,1,'pms.approve','listing',4,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 22:05:36'),(68,1,'pms.approve','listing',12,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 22:05:37'),(69,1,'pms.approve','listing',13,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 22:05:39'),(70,1,'auth.logout',NULL,NULL,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 22:07:28'),(71,2,'auth.login',NULL,NULL,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 22:08:03'),(72,2,'auth.logout',NULL,NULL,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 22:09:22'),(73,1,'auth.login',NULL,NULL,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 22:09:44'),(74,1,'listing.update','listing',19,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 22:13:27'),(75,1,'listing.update','listing',17,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 22:16:01'),(76,1,'listing.update','listing',18,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 22:17:58'),(77,1,'listing.update','listing',16,NULL,'102.206.114.252','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:157.0) Gecko/20100101 Firefox/157.0','2026-10-17 22:20:13'),(78,10,'auth.login',NULL,NULL,NULL,'197.248.155.195','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Mobile Safari/537.36','2026-10-17 23:19:23'),(79,1,'auth.login',NULL,NULL,NULL,'102.206.114.251','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:158.0) Gecko/20100101 Firefox/158.0','2026-10-18 18:15:42'),(80,9,'auth.login',NULL,NULL,NULL,'102.206.114.251','Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/26.6.1 Mobile/15E148 Safari/604.1','2026-10-18 18:44:25'),(81,1,'auth.login',NULL,NULL,NULL,'102.206.114.251','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:158.0) Gecko/20100101 Firefox/158.0','2026-10-19 15:14:39'),(82,1,'auth.login',NULL,NULL,NULL,'102.206.114.251','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:158.0) Gecko/20100101 Firefox/158.0','2026-10-19 17:40:27'),(83,1,'listing.create','listing',21,NULL,'102.206.114.251','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:158.0) Gecko/20100101 Firefox/158.0','2026-10-19 17:46:16'),(84,4,'auth.login',NULL,NULL,NULL,'102.206.114.251','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:158.0) Gecko/20100101 Firefox/158.0','2026-10-19 21:15:12'),(85,4,'order.create','order',1,NULL,'102.206.114.251','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:158.0) Gecko/20100101 Firefox/158.0','2026-10-19 21:24:29'),(86,4,'listing.create','listing',22,NULL,'105.164.52.98','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:158.0) Gecko/20100101 Firefox/158.0','2026-10-19 21:51:12'),(87,4,'pms.approve','listing',22,NULL,'105.164.52.98','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:158.0) Gecko/20100101 Firefox/158.0','2026-10-19 21:57:37'),(88,4,'auth.logout',NULL,NULL,NULL,'105.164.52.98','Mozilla/5.0 (Macintosh; Intel Mac OS X 10.15; rv:158.0) Gecko/20100101 Firefox/158.0','2026-10-19 22:01:36'),(89,10,'auth.login',NULL,NULL,NULL,'197.248.186.37','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Mobile Safari/537.36','2026-11-11 20:25:37'),(90,10,'order.create','order',2,NULL,'197.248.186.37','Mozilla/5.0 (Linux; Android 10; K) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Mobile Safari/537.36','2026-11-11 20:28:04');
/*!40000 ALTER TABLE `activity_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `badges`
--

DROP TABLE IF EXISTS `badges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `badges` (
  `id` smallint unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `icon` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `color_hex` char(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `badges`
--

LOCK TABLES `badges` WRITE;
/*!40000 ALTER TABLE `badges` DISABLE KEYS */;
INSERT INTO `badges` VALUES (1,'verified','Verified','Identity & phone verified by Vikao','fa-circle-check','#0EA5E9'),(2,'popular','Popular','Highly rated, fast-responding seller','fa-fire','#EF4444'),(3,'official','Official Vikao','Listings owned & managed by Vikao','fa-crown','#D97706'),(4,'top_seller','Top Seller','Consistent high-quality listings','fa-star','#8B5CF6');
/*!40000 ALTER TABLE `badges` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `id` smallint unsigned NOT NULL AUTO_INCREMENT,
  `parent_id` smallint unsigned DEFAULT NULL,
  `family` enum('residential','commercial','land','short_stay','service') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deal_type` enum('sale','rent','short_stay','service') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'fa-folder',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_postable` tinyint(1) NOT NULL DEFAULT '1',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `sort_order` smallint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`),
  KEY `idx_cat_parent` (`parent_id`),
  KEY `idx_cat_family` (`family`,`deal_type`),
  CONSTRAINT `fk_cat_parent` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=69 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,NULL,'residential',NULL,'Residential','residential','fa-house-chimney','Homes, apartments & rooms',0,1,0),(2,1,'residential','sale','Houses & Apartments For Sale','residential-for-sale','fa-house-circle-check','Own your next home',1,1,1),(3,1,'residential','rent','Houses & Apartments For Rent','residential-for-rent','fa-key','Long-term rentals',1,1,2),(4,NULL,'commercial',NULL,'Commercial','commercial','fa-building','Offices, shops, warehouses & venues',0,1,3),(5,4,'commercial','sale','Commercial Property For Sale','commercial-for-sale','fa-building-circle-check','Invest in commercial space',1,1,4),(6,4,'commercial','rent','Commercial Property For Rent','commercial-for-rent','fa-store','Lease space for your business',1,1,5),(7,NULL,'land',NULL,'Land','land','fa-mountain-sun','Plots, farms & acreage',0,1,6),(8,7,'land','sale','Land & Plots For Sale','land-for-sale','fa-map-location-dot','Buy land and plots',1,1,7),(9,7,'land','rent','Land & Plots For Lease','land-for-rent','fa-tractor','Lease land and yards',1,1,8),(10,NULL,'short_stay','short_stay','Short Stay','short-stay','fa-bed','Airbnbs, holiday homes & serviced apartments',1,1,9),(11,NULL,'service',NULL,'Services','services','fa-screwdriver-wrench','Trusted property professionals & labour',0,1,10),(12,11,'service','service','Architecture & Building Design','services-architecture-and-building-design','fa-compass-drafting',NULL,1,1,11),(13,11,'service','service','Interior Design & Decor','services-interior-design-and-decor','fa-couch',NULL,1,1,12),(14,11,'service','service','Construction & Masonry','services-construction-and-masonry','fa-trowel-bricks',NULL,1,1,13),(15,11,'service','service','Renovation & Remodeling','services-renovation-and-remodeling','fa-hammer',NULL,1,1,14),(16,11,'service','service','Plumbing','services-plumbing','fa-faucet-drip',NULL,1,1,15),(17,11,'service','service','Electrical Installation & Repair','services-electrical-installation-and-repair','fa-bolt',NULL,1,1,16),(18,11,'service','service','Painting & Decorating','services-painting-and-decorating','fa-paint-roller',NULL,1,1,17),(19,11,'service','service','Carpentry & Joinery','services-carpentry-and-joinery','fa-ruler-combined',NULL,1,1,18),(20,11,'service','service','Roofing & Gutters','services-roofing-and-gutters','fa-house-chimney-crack',NULL,1,1,19),(21,11,'service','service','Tiling & Flooring','services-tiling-and-flooring','fa-border-all',NULL,1,1,20),(22,11,'service','service','Gypsum Ceilings & Partitions','services-gypsum-ceilings-and-partitions','fa-layer-group',NULL,1,1,21),(23,11,'service','service','Welding & Metal Fabrication','services-welding-and-metal-fabrication','fa-fire-burner',NULL,1,1,22),(24,11,'service','service','Glass & Aluminium Works','services-glass-and-aluminium-works','fa-window-maximize',NULL,1,1,23),(25,11,'service','service','Waterproofing & Damp Proofing','services-waterproofing-and-damp-proofing','fa-umbrella',NULL,1,1,24),(26,11,'service','service','Paving & Cabro Works','services-paving-and-cabro-works','fa-road',NULL,1,1,25),(27,11,'service','service','Landscaping & Gardening','services-landscaping-and-gardening','fa-seedling',NULL,1,1,26),(28,11,'service','service','Home & Office Cleaning','services-home-and-office-cleaning','fa-broom',NULL,1,1,27),(29,11,'service','service','Post-construction Cleaning','services-post-construction-cleaning','fa-spray-can-sparkles',NULL,1,1,28),(30,11,'service','service','Fumigation & Pest Control','services-fumigation-and-pest-control','fa-bug-slash',NULL,1,1,29),(31,11,'service','service','Movers & Relocation','services-movers-and-relocation','fa-truck-moving',NULL,1,1,30),(32,11,'service','service','Security Guards & Patrols','services-security-guards-and-patrols','fa-user-shield',NULL,1,1,31),(33,11,'service','service','CCTV, Alarms & Access Control','services-cctv-alarms-and-access-control','fa-video',NULL,1,1,32),(34,11,'service','service','Electric Fence & Razor Wire','services-electric-fence-and-razor-wire','fa-bolt-lightning',NULL,1,1,33),(35,11,'service','service','Gate Automation','services-gate-automation','fa-dungeon',NULL,1,1,34),(36,11,'service','service','Solar & Inverter Installation','services-solar-and-inverter-installation','fa-solar-panel',NULL,1,1,35),(37,11,'service','service','Air Conditioning & Ventilation (HVAC)','services-air-conditioning-and-ventilation-hvac','fa-snowflake',NULL,1,1,36),(38,11,'service','service','Borehole Drilling','services-borehole-drilling','fa-water',NULL,1,1,37),(39,11,'service','service','Water Tanks, Pumps & Treatment','services-water-tanks-pumps-and-treatment','fa-droplet',NULL,1,1,38),(40,11,'service','service','Exhauster & Septic Services','services-exhauster-and-septic-services','fa-toilet',NULL,1,1,39),(41,11,'service','service','Biodigester Installation','services-biodigester-installation','fa-recycle',NULL,1,1,40),(42,11,'service','service','Waste Collection & Disposal','services-waste-collection-and-disposal','fa-dumpster',NULL,1,1,41),(43,11,'service','service','Swimming Pool Construction & Care','services-swimming-pool-construction-and-care','fa-person-swimming',NULL,1,1,42),(44,11,'service','service','Lift & Elevator Maintenance','services-lift-and-elevator-maintenance','fa-elevator',NULL,1,1,43),(45,11,'service','service','Fire Safety & Extinguishers','services-fire-safety-and-extinguishers','fa-fire-extinguisher',NULL,1,1,44),(46,11,'service','service','Internet, Wi-Fi & Networking','services-internet-wi-fi-and-networking','fa-wifi',NULL,1,1,45),(47,11,'service','service','TV, Satellite & Smart Home','services-tv-satellite-and-smart-home','fa-tv',NULL,1,1,46),(48,11,'service','service','Appliance Repair','services-appliance-repair','fa-blender',NULL,1,1,47),(49,11,'service','service','Locksmith','services-locksmith','fa-key',NULL,1,1,48),(50,11,'service','service','Handyman & General Repairs','services-handyman-and-general-repairs','fa-toolbox',NULL,1,1,49),(51,11,'service','service','Curtains, Blinds & Upholstery','services-curtains-blinds-and-upholstery','fa-scroll',NULL,1,1,50),(52,11,'service','service','Furniture Making & Repair','services-furniture-making-and-repair','fa-chair',NULL,1,1,51),(53,11,'service','service','Laundry & Dry Cleaning','services-laundry-and-dry-cleaning','fa-shirt',NULL,1,1,52),(54,11,'service','service','Housekeeping & Domestic Staff','services-housekeeping-and-domestic-staff','fa-people-roof',NULL,1,1,53),(55,11,'service','service','Caretaker & Property Supervision','services-caretaker-and-property-supervision','fa-clipboard-user',NULL,1,1,54),(56,11,'service','service','Land Surveying & Mapping','services-land-surveying-and-mapping','fa-map',NULL,1,1,55),(57,11,'service','service','Property Valuation','services-property-valuation','fa-scale-balanced',NULL,1,1,56),(58,11,'service','service','Quantity Surveying','services-quantity-surveying','fa-calculator',NULL,1,1,57),(59,11,'service','service','Structural & Civil Engineering','services-structural-and-civil-engineering','fa-helmet-safety',NULL,1,1,58),(60,11,'service','service','Conveyancing & Property Law','services-conveyancing-and-property-law','fa-gavel',NULL,1,1,59),(61,11,'service','service','Property Management','services-property-management','fa-building-user',NULL,1,1,60),(62,11,'service','service','Real Estate Agency & Brokerage','services-real-estate-agency-and-brokerage','fa-handshake',NULL,1,1,61),(63,11,'service','service','Home Inspection & Snagging','services-home-inspection-and-snagging','fa-magnifying-glass-location',NULL,1,1,62),(64,11,'service','service','Mortgage & Property Finance Advisory','services-mortgage-and-property-finance-advisory','fa-sack-dollar',NULL,1,1,63),(65,11,'service','service','Construction Equipment & Machinery Hire','services-construction-equipment-and-machinery-hire','fa-truck-pickup',NULL,1,1,64),(66,11,'service','service','Building Materials Supply','services-building-materials-supply','fa-cubes',NULL,1,1,65),(67,11,'service','service','Event Venue Setup & Decor','services-event-venue-setup-and-decor','fa-champagne-glasses',NULL,1,1,66),(68,11,'service','service','Photography & 360° Virtual Tours','services-photography-and-360-virtual-tours','fa-camera',NULL,1,1,67);
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `conversations`
--

DROP TABLE IF EXISTS `conversations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `conversations` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `listing_id` bigint unsigned NOT NULL,
  `buyer_id` bigint unsigned NOT NULL,
  `seller_id` bigint unsigned NOT NULL,
  `last_message_id` bigint unsigned DEFAULT NULL,
  `last_message_at` datetime DEFAULT NULL,
  `buyer_unread` int unsigned NOT NULL DEFAULT '0',
  `seller_unread` int unsigned NOT NULL DEFAULT '0',
  `buyer_archived_at` datetime DEFAULT NULL,
  `seller_archived_at` datetime DEFAULT NULL,
  `blocked_by` bigint unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uuid` (`uuid`),
  UNIQUE KEY `uq_conv` (`listing_id`,`buyer_id`),
  KEY `idx_conv_buyer` (`buyer_id`,`last_message_at`),
  KEY `idx_conv_seller` (`seller_id`,`last_message_at`),
  CONSTRAINT `fk_conv_buyer` FOREIGN KEY (`buyer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_conv_listing` FOREIGN KEY (`listing_id`) REFERENCES `listings` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_conv_seller` FOREIGN KEY (`seller_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `conversations`
--

LOCK TABLES `conversations` WRITE;
/*!40000 ALTER TABLE `conversations` DISABLE KEYS */;
INSERT INTO `conversations` VALUES (1,'1f5f7401-b471-4fc8-81ae-4e7f650b6068',2,5,4,3,'2026-10-17 20:23:00',1,2,NULL,NULL,NULL,'2026-10-17 20:23:00'),(2,'2f9ee4c0-1d11-41a1-b95f-4629567d4725',12,5,7,4,'2026-10-17 20:23:00',0,1,NULL,NULL,NULL,'2026-10-17 20:23:00'),(3,'81f97300-122b-451f-811f-31f3b442eb83',13,1,7,5,'2026-10-18 18:35:42',0,1,NULL,NULL,NULL,'2026-10-18 18:35:42'),(4,'fda41663-9b3e-4674-af01-26680248a8af',10,4,3,6,'2026-10-19 21:35:53',0,1,NULL,NULL,NULL,'2026-10-19 21:35:38');
/*!40000 ALTER TABLE `conversations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `countries`
--

DROP TABLE IF EXISTS `countries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `countries` (
  `id` smallint unsigned NOT NULL AUTO_INCREMENT,
  `iso2` char(2) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `iso3` char(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone_code` varchar(6) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `currency_code` char(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `region` enum('east_africa','central_africa','horn_of_africa','other') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'east_africa',
  `level1_label` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Region',
  `level2_label` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'District',
  `level3_label` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Area',
  `is_active` tinyint(1) NOT NULL DEFAULT '0',
  `sort_order` smallint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `iso2` (`iso2`),
  UNIQUE KEY `iso3` (`iso3`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `countries`
--

LOCK TABLES `countries` WRITE;
/*!40000 ALTER TABLE `countries` DISABLE KEYS */;
INSERT INTO `countries` VALUES (1,'KE','KEN','Kenya','+254','KES','east_africa','County','Sub-county','Area / Estate',1,0),(2,'UG','UGA','Uganda','+256','UGX','east_africa','District','County / Municipality','Parish / Area',0,1),(3,'TZ','TZA','Tanzania','+255','TZS','east_africa','Region','District','Ward / Area',0,2),(4,'RW','RWA','Rwanda','+250','RWF','east_africa','Province','District','Sector',0,3),(5,'BI','BDI','Burundi','+257','BIF','east_africa','Province','Commune','Colline / Area',0,4),(6,'SS','SSD','South Sudan','+211','SSP','east_africa','State','County','Payam / Area',0,5),(7,'ET','ETH','Ethiopia','+251','ETB','horn_of_africa','Region','Zone','Woreda',0,6),(8,'SO','SOM','Somalia','+252','SOS','horn_of_africa','State','Region','District',0,7),(9,'DJ','DJI','Djibouti','+253','DJF','horn_of_africa','Region','District','Area',0,8),(10,'ER','ERI','Eritrea','+291','ERN','horn_of_africa','Region','District','Area',0,9),(11,'CD','COD','DR Congo','+243','CDF','central_africa','Province','Territory / City','Commune',0,10),(12,'CG','COG','Congo (Brazzaville)','+242','XAF','central_africa','Department','District','Area',0,11),(13,'CF','CAF','Central African Republic','+236','XAF','central_africa','Prefecture','Sub-prefecture','Area',0,12),(14,'CM','CMR','Cameroon','+237','XAF','central_africa','Region','Department','Arrondissement',0,13),(15,'GA','GAB','Gabon','+241','XAF','central_africa','Province','Department','Area',0,14),(16,'GQ','GNQ','Equatorial Guinea','+240','XAF','central_africa','Province','District','Area',0,15),(17,'TD','TCD','Chad','+235','XAF','central_africa','Province','Department','Area',0,16),(18,'ST','STP','São Tomé and Príncipe','+239','STN','central_africa','District','Area','Area',0,17);
/*!40000 ALTER TABLE `countries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_outbox`
--

DROP TABLE IF EXISTS `email_outbox`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_outbox` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `to_email` varchar(190) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `to_name` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subject` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `body_html` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `template` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('queued','sent','failed','simulated') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'queued',
  `attempts` tinyint unsigned NOT NULL DEFAULT '0',
  `last_error` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `related_type` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `related_id` bigint unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `sent_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_mail_status` (`status`,`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_outbox`
--

LOCK TABLES `email_outbox` WRITE;
/*!40000 ALTER TABLE `email_outbox` DISABLE KEYS */;
INSERT INTO `email_outbox` VALUES (1,'amina@demo.vikao.io','Amina Hassan','Your ad is live on Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your ad is live 🎉</h1><p>Great news — <b>4 Bedroom Maisonette with DSQ in Runda Gardens</b> has been approved and is now visible to buyers on Vikao.</p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','ad_approved','simulated',0,NULL,'listing',1,'2026-10-17 20:22:51','2026-10-17 20:22:51'),(2,'brian@demo.vikao.io','Brian Kiprono','Your ad is live on Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your ad is live 🎉</h1><p>Great news — <b>Modern 2 Bedroom Apartment in Kilimani with Gym &amp; Pool</b> has been approved and is now visible to buyers on Vikao.</p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','ad_approved','simulated',0,NULL,'listing',2,'2026-10-17 20:22:52','2026-10-17 20:22:52'),(3,'wanjiru@demo.vikao.io','Wanjiru Mwangi','Your ad is live on Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your ad is live 🎉</h1><p>Great news — <b>Spacious Bedsitter to Let in Ruaka near Two Rivers</b> has been approved and is now visible to buyers on Vikao.</p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','ad_approved','simulated',0,NULL,'listing',3,'2026-10-17 20:22:52','2026-10-17 20:22:52'),(4,'otieno@demo.vikao.io','Otieno Ouma','Your ad is live on Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your ad is live 🎉</h1><p>Great news — <b>3 Bedroom Bungalow for Rent in Milimani, Kisumu</b> has been approved and is now visible to buyers on Vikao.</p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','ad_approved','simulated',0,NULL,'listing',4,'2026-10-17 20:22:53','2026-10-17 20:22:53'),(5,'brian@demo.vikao.io','Brian Kiprono','Your ad is live on Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your ad is live 🎉</h1><p>Great news — <b>Grade A Office Space to Let in Westlands — 2,400 sq ft</b> has been approved and is now visible to buyers on Vikao.</p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','ad_approved','simulated',0,NULL,'listing',5,'2026-10-17 20:22:53','2026-10-17 20:22:53'),(6,'otieno@demo.vikao.io','Otieno Ouma','Your ad is live on Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your ad is live 🎉</h1><p>Great news — <b>10,000 sq ft Godown for Sale on Mombasa Road</b> has been approved and is now visible to buyers on Vikao.</p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','ad_approved','simulated',0,NULL,'listing',6,'2026-10-17 20:22:54','2026-10-17 20:22:54'),(7,'amina@demo.vikao.io','Amina Hassan','Your ad is live on Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your ad is live 🎉</h1><p>Great news — <b>Ground-floor Shop to Let on Moi Avenue, Nairobi CBD</b> has been approved and is now visible to buyers on Vikao.</p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','ad_approved','simulated',0,NULL,'listing',7,'2026-10-17 20:22:54','2026-10-17 20:22:54'),(8,'wanjiru@demo.vikao.io','Wanjiru Mwangi','Your ad is live on Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your ad is live 🎉</h1><p>Great news — <b>1/8 Acre Plots in Kitengela — Ready Title Deeds</b> has been approved and is now visible to buyers on Vikao.</p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','ad_approved','simulated',0,NULL,'listing',8,'2026-10-17 20:22:55','2026-10-17 20:22:55'),(9,'otieno@demo.vikao.io','Otieno Ouma','Your ad is live on Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your ad is live 🎉</h1><p>Great news — <b>5 Acres Agricultural Land for Lease in Naivasha</b> has been approved and is now visible to buyers on Vikao.</p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','ad_approved','simulated',0,NULL,'listing',9,'2026-10-17 20:22:55','2026-10-17 20:22:55'),(10,'amina@demo.vikao.io','Amina Hassan','Your ad is live on Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your ad is live 🎉</h1><p>Great news — <b>Beachfront 3BR Villa in Diani with Private Pool</b> has been approved and is now visible to buyers on Vikao.</p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','ad_approved','simulated',0,NULL,'listing',10,'2026-10-17 20:22:56','2026-10-17 20:22:56'),(11,'brian@demo.vikao.io','Brian Kiprono','Your ad is live on Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your ad is live 🎉</h1><p>Great news — <b>Cosy 1BR Airbnb in Kilimani — Netflix &amp; Fast Wi-Fi</b> has been approved and is now visible to buyers on Vikao.</p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','ad_approved','simulated',0,NULL,'listing',11,'2026-10-17 20:22:56','2026-10-17 20:22:56'),(12,'kevin@demo.vikao.io','Kevin Mutua','Your ad is live on Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your ad is live 🎉</h1><p>Great news — <b>Licensed Plumber — Leaks, Installations &amp; Borehole Pumps</b> has been approved and is now visible to buyers on Vikao.</p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','ad_approved','simulated',0,NULL,'listing',12,'2026-10-17 20:22:57','2026-10-17 20:22:57'),(13,'kevin@demo.vikao.io','Kevin Mutua','Your ad is live on Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your ad is live 🎉</h1><p>Great news — <b>Professional Movers — Homes &amp; Offices, Fully Insured</b> has been approved and is now visible to buyers on Vikao.</p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','ad_approved','simulated',0,NULL,'listing',13,'2026-10-17 20:22:57','2026-10-17 20:22:57'),(14,'msonyieliud@gmail.com','Msonyi Eliud','Your ad is live on Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your ad is live 🎉</h1><p>Great news — <b>Spacious 2 Bedroom Ruiru</b> has been approved and is now visible to buyers on Vikao.</p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','ad_approved','simulated',0,NULL,'listing',20,'2026-10-17 20:54:30','2026-10-17 20:54:30'),(15,'brian@demo.vikao.io','Brian Kiprono','Your ad is live on Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your ad is live 🎉</h1><p>Great news — <b>Co-working Desks Available in Upper Hill</b> has been approved and is now visible to buyers on Vikao.</p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','ad_approved','simulated',0,NULL,'listing',15,'2026-10-17 22:05:15','2026-10-17 22:05:15'),(16,'wanjiru@demo.vikao.io','Wanjiru Mwangi','Your ad is live on Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your ad is live 🎉</h1><p>Great news — <b>3 Bedroom Townhouse for Sale in Syokimau</b> has been approved and is now visible to buyers on Vikao.</p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','ad_approved','simulated',0,NULL,'listing',14,'2026-10-17 22:05:16','2026-10-17 22:05:16'),(17,'amina@demo.vikao.io','Amina Hassan','Your ad is live on Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your ad is live 🎉</h1><p>Great news — <b>4 Bedroom Maisonette with DSQ in Runda Gardens</b> has been approved and is now visible to buyers on Vikao.</p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','ad_approved','simulated',0,NULL,'listing',1,'2026-10-17 22:05:17','2026-10-17 22:05:17'),(18,'amina@demo.vikao.io','Amina Hassan','Your ad is live on Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your ad is live 🎉</h1><p>Great news — <b>Beachfront 3BR Villa in Diani with Private Pool</b> has been approved and is now visible to buyers on Vikao.</p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','ad_approved','simulated',0,NULL,'listing',10,'2026-10-17 22:05:18','2026-10-17 22:05:18'),(19,'amina@demo.vikao.io','Amina Hassan','Your ad is live on Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your ad is live 🎉</h1><p>Great news — <b>Ground-floor Shop to Let on Moi Avenue, Nairobi CBD</b> has been approved and is now visible to buyers on Vikao.</p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','ad_approved','simulated',0,NULL,'listing',7,'2026-10-17 22:05:20','2026-10-17 22:05:20'),(20,'brian@demo.vikao.io','Brian Kiprono','Your ad is live on Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your ad is live 🎉</h1><p>Great news — <b>Modern 2 Bedroom Apartment in Kilimani with Gym &amp; Pool</b> has been approved and is now visible to buyers on Vikao.</p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','ad_approved','simulated',0,NULL,'listing',2,'2026-10-17 22:05:21','2026-10-17 22:05:21'),(21,'brian@demo.vikao.io','Brian Kiprono','Your ad is live on Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your ad is live 🎉</h1><p>Great news — <b>Cosy 1BR Airbnb in Kilimani — Netflix &amp; Fast Wi-Fi</b> has been approved and is now visible to buyers on Vikao.</p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','ad_approved','simulated',0,NULL,'listing',11,'2026-10-17 22:05:30','2026-10-17 22:05:30'),(22,'brian@demo.vikao.io','Brian Kiprono','Your ad is live on Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your ad is live 🎉</h1><p>Great news — <b>Grade A Office Space to Let in Westlands — 2,400 sq ft</b> has been approved and is now visible to buyers on Vikao.</p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','ad_approved','simulated',0,NULL,'listing',5,'2026-10-17 22:05:32','2026-10-17 22:05:32'),(23,'wanjiru@demo.vikao.io','Wanjiru Mwangi','Your ad is live on Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your ad is live 🎉</h1><p>Great news — <b>1/8 Acre Plots in Kitengela — Ready Title Deeds</b> has been approved and is now visible to buyers on Vikao.</p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','ad_approved','simulated',0,NULL,'listing',8,'2026-10-17 22:05:33','2026-10-17 22:05:33'),(24,'wanjiru@demo.vikao.io','Wanjiru Mwangi','Your ad is live on Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your ad is live 🎉</h1><p>Great news — <b>Spacious Bedsitter to Let in Ruaka near Two Rivers</b> has been approved and is now visible to buyers on Vikao.</p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','ad_approved','simulated',0,NULL,'listing',3,'2026-10-17 22:05:34','2026-10-17 22:05:34'),(25,'otieno@demo.vikao.io','Otieno Ouma','Your ad is live on Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your ad is live 🎉</h1><p>Great news — <b>5 Acres Agricultural Land for Lease in Naivasha</b> has been approved and is now visible to buyers on Vikao.</p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','ad_approved','simulated',0,NULL,'listing',9,'2026-10-17 22:05:35','2026-10-17 22:05:35'),(26,'otieno@demo.vikao.io','Otieno Ouma','Your ad is live on Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your ad is live 🎉</h1><p>Great news — <b>10,000 sq ft Godown for Sale on Mombasa Road</b> has been approved and is now visible to buyers on Vikao.</p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','ad_approved','simulated',0,NULL,'listing',6,'2026-10-17 22:05:36','2026-10-17 22:05:36'),(27,'otieno@demo.vikao.io','Otieno Ouma','Your ad is live on Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your ad is live 🎉</h1><p>Great news — <b>3 Bedroom Bungalow for Rent in Milimani, Kisumu</b> has been approved and is now visible to buyers on Vikao.</p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','ad_approved','simulated',0,NULL,'listing',4,'2026-10-17 22:05:36','2026-10-17 22:05:36'),(28,'kevin@demo.vikao.io','Kevin Mutua','Your ad is live on Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your ad is live 🎉</h1><p>Great news — <b>Licensed Plumber — Leaks, Installations &amp; Borehole Pumps</b> has been approved and is now visible to buyers on Vikao.</p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','ad_approved','simulated',0,NULL,'listing',12,'2026-10-17 22:05:37','2026-10-17 22:05:37'),(29,'kevin@demo.vikao.io','Kevin Mutua','Your ad is live on Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your ad is live 🎉</h1><p>Great news — <b>Professional Movers — Homes &amp; Offices, Fully Insured</b> has been approved and is now visible to buyers on Vikao.</p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','ad_approved','simulated',0,NULL,'listing',13,'2026-10-17 22:05:39','2026-10-17 22:05:39'),(30,'brian@demo.vikao.io','Brian Kiprono','Order VKO-261019-42268 confirmed — Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your reservation is confirmed ✅</h1><p>Hi Brian Kiprono, thank you for reserving with Vikao. Our team will reach out within 24 hours to arrange the next steps.</p><table width=\"100%\" style=\"border-top:1px solid #eee;margin:16px 0\"><tr><td style=\"padding:8px 0;color:#64748B\">Order number</td><td style=\"padding:8px 0;text-align:right;font-weight:600\">VKO-261019-42268</td></tr><tr><td style=\"padding:8px 0;color:#64748B\">Property</td><td style=\"padding:8px 0;text-align:right;font-weight:600\">5 bedroom Bungalow sitting on 3 acres , fronts tarmac +water tank.  Fully serviced @Mweiga</td></tr><tr><td style=\"padding:8px 0;color:#64748B\">Location</td><td style=\"padding:8px 0;text-align:right;font-weight:600\">Kieni, Nyeri</td></tr><tr><td style=\"padding:8px 0;color:#64748B\">Package</td><td style=\"padding:8px 0;text-align:right;font-weight:600\">Wholesome Price</td></tr><tr><td style=\"padding:8px 0;color:#64748B\">Package total</td><td style=\"padding:8px 0;text-align:right;font-weight:600\">KSh 18,500,000</td></tr><tr><td style=\"padding:8px 0;color:#64748B\">Reservation fee paid</td><td style=\"padding:8px 0;text-align:right;font-weight:600\">KSh 185,000</td></tr><tr><td style=\"padding:8px 0;color:#64748B\">Status</td><td style=\"padding:8px 0;text-align:right;font-weight:600\">Paid</td></tr></table><p><a href=\"http://localhost/vikao/order.php?id=2ba00861-4d14-4d64-937d-b9568ee22c2b\" style=\"display:inline-block;background:#D97706;color:#fff;padding:12px 20px;border-radius:10px;text-decoration:none;font-weight:600\">View your order</a></p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','order_paid','simulated',0,NULL,'order',1,'2026-10-19 21:26:33','2026-10-19 21:26:33'),(31,'brian@demo.vikao.io','Brian Kiprono','Your ad is live on Vikao','<!doctype html><html><body style=\"margin:0;background:#FDFBF7;font-family:Segoe UI,Arial,sans-serif;color:#1E293B\">\n<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"background:#FDFBF7;padding:24px 0\"><tr><td align=\"center\">\n<table width=\"600\" cellpadding=\"0\" cellspacing=\"0\" style=\"max-width:600px;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #eee7da\">\n<tr><td style=\"background:#1E293B;padding:20px 28px;color:#FDFBF7;font-size:22px;font-weight:700\">Vikao<span style=\"color:#F59E0B\">.</span></td></tr>\n<tr><td style=\"padding:28px\"><h1 style=\"font-size:20px;margin:0 0 16px\">Your ad is live 🎉</h1><p>Great news — <b>Beutiful 3 Bedroom in Thome</b> has been approved and is now visible to buyers on Vikao.</p></td></tr>\n<tr><td style=\"padding:18px 28px;background:#F8F5EE;color:#64748B;font-size:12px\">You received this email because of activity on your Vikao account · vikao.io</td></tr>\n</table></td></tr></table></body></html>','ad_approved','simulated',0,NULL,'listing',22,'2026-10-19 21:57:37','2026-10-19 21:57:37');
/*!40000 ALTER TABLE `email_outbox` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `favourites`
--

DROP TABLE IF EXISTS `favourites`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `favourites` (
  `user_id` bigint unsigned NOT NULL,
  `listing_id` bigint unsigned NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`,`listing_id`),
  KEY `idx_fav_listing` (`listing_id`),
  CONSTRAINT `fk_fav_listing` FOREIGN KEY (`listing_id`) REFERENCES `listings` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_fav_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `favourites`
--

LOCK TABLES `favourites` WRITE;
/*!40000 ALTER TABLE `favourites` DISABLE KEYS */;
INSERT INTO `favourites` VALUES (4,1,'2026-10-19 21:30:31'),(4,2,'2026-10-19 21:30:33'),(4,10,'2026-10-19 21:30:24'),(5,1,'2026-10-17 20:23:00'),(5,2,'2026-10-17 20:23:00'),(5,10,'2026-10-17 20:23:00');
/*!40000 ALTER TABLE `favourites` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `features`
--

DROP TABLE IF EXISTS `features`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `features` (
  `id` smallint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'fa-check',
  `feature_group` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'General',
  `families` set('residential','commercial','land','short_stay') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` smallint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=117 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `features`
--

LOCK TABLES `features` WRITE;
/*!40000 ALTER TABLE `features` DISABLE KEYS */;
INSERT INTO `features` VALUES (1,'24-hour Electricity','24-hour-electricity','fa-plug-circle-bolt','Utilities','residential,commercial,short_stay',0),(2,'24-hour Security','24-hour-security','fa-shield-halved','Security','residential,commercial,short_stay',1),(3,'Access Control / Biometric Entry','access-control-biometric-entry','fa-fingerprint','Security','residential,commercial,short_stay',2),(4,'Air Conditioning','air-conditioning','fa-snowflake','Comfort','residential,commercial,short_stay',3),(5,'Airport Transfer','airport-transfer','fa-plane-arrival','Lifestyle','short_stay',4),(6,'Alarm System','alarm-system','fa-bell','Security','residential,commercial,short_stay',5),(7,'Ample Natural Light','ample-natural-light','fa-sun','Building','residential,commercial',6),(8,'Appliances Included','appliances-included','fa-blender','Interior','residential,short_stay',7),(9,'Approved Subdivision','approved-subdivision','fa-object-ungroup','Documents','land',8),(10,'Backup Generator','backup-generator','fa-car-battery','Utilities','residential,commercial,short_stay',9),(11,'Backup Water Supply','backup-water-supply','fa-faucet-drip','Utilities','commercial',10),(12,'Balcony','balcony','fa-person-through-window','Outdoor','residential,short_stay',11),(13,'Banking Hall Ready','banking-hall-ready','fa-building-columns','Building','commercial',12),(14,'Bathtub','bathtub','fa-bath','Interior','residential,short_stay',13),(15,'BBQ Area','bbq-area','fa-fire-burner','Outdoor','residential,short_stay',14),(16,'Beach Access','beach-access','fa-umbrella-beach','Outdoor','residential,land,short_stay',15),(17,'Beacons in Place','beacons-in-place','fa-location-pin','Documents','land',16),(18,'Boardroom','boardroom','fa-chalkboard-user','Workspace','commercial',17),(19,'Borehole','borehole','fa-water','Utilities','residential,commercial,land,short_stay',18),(20,'Breakfast Included','breakfast-included','fa-mug-hot','Comfort','short_stay',19),(21,'Built-in Wardrobes','built-in-wardrobes','fa-door-closed','Interior','residential,short_stay',20),(22,'Bus Stage Nearby','bus-stage-nearby','fa-bus','Location','residential,commercial,land',21),(23,'Cabled / Structured Network','cabled-structured-network','fa-network-wired','Tech','commercial',22),(24,'Canteen / Food Court','canteen-food-court','fa-utensils','Amenities','commercial',23),(25,'CCTV Surveillance','cctv-surveillance','fa-video','Security','residential,commercial,short_stay',24),(26,'Change of User Approved','change-of-user-approved','fa-file-circle-check','Documents','land',25),(27,'Children\'s Play Area','childrens-play-area','fa-children','Lifestyle','residential,short_stay',26),(28,'Clubhouse','clubhouse','fa-champagne-glasses','Lifestyle','residential,short_stay',27),(29,'Conference Facilities','conference-facilities','fa-people-group','Workspace','commercial',28),(30,'Controlled Development','controlled-development','fa-city','Location','land',29),(31,'Daily Housekeeping','daily-housekeeping','fa-broom','Comfort','short_stay',30),(32,'Dedicated Loading Bay','dedicated-loading-bay','fa-truck-ramp-box','Logistics','commercial',31),(33,'Disability-friendly Washrooms','disability-friendly-washrooms','fa-restroom','Building','commercial',32),(34,'Dishwasher','dishwasher','fa-sink','Interior','residential,short_stay',33),(35,'Dock Levellers','dock-levellers','fa-truck-loading','Logistics','commercial',34),(36,'DSQ / Staff Quarters','dsq-staff-quarters','fa-door-open','Interior','residential',35),(37,'Electric Fence','electric-fence','fa-bolt-lightning','Security','residential,commercial,land,short_stay',36),(38,'Electricity Connection','electricity-connection','fa-plug','Utilities','land',37),(39,'Elevator / Lift','elevator-lift','fa-elevator','Building','residential,commercial,short_stay',38),(40,'Emergency Exit','emergency-exit','fa-person-running','Safety','residential,commercial,short_stay',39),(41,'En Suite Bedrooms','en-suite-bedrooms','fa-toilet','Interior','residential,short_stay',40),(42,'Fertile Soil','fertile-soil','fa-seedling','Natural','land',41),(43,'Fibre Internet Ready','fibre-internet-ready','fa-ethernet','Tech','residential,commercial,short_stay',42),(44,'Fire Alarm','fire-alarm','fa-bell','Safety','residential,commercial,short_stay',43),(45,'Fire Sprinkler System','fire-sprinkler-system','fa-shower','Safety','commercial',44),(46,'Firefighting Equipment','firefighting-equipment','fa-fire-extinguisher','Safety','residential,commercial,short_stay',45),(47,'Fireplace','fireplace','fa-fire','Comfort','residential,short_stay',46),(48,'Fitted Kitchen','fitted-kitchen','fa-kitchen-set','Interior','residential,short_stay',47),(49,'Flexible Payment Plan','flexible-payment-plan','fa-calendar-check','Commercial terms','land',48),(50,'Forklift Access','forklift-access','fa-dolly','Logistics','commercial',49),(51,'Free Parking on Premises','free-parking-on-premises','fa-car','Building','short_stay',50),(52,'Frontage / Street Visibility','frontage-street-visibility','fa-signs-post','Location','commercial',51),(53,'Garden','garden','fa-seedling','Outdoor','residential,short_stay',52),(54,'Gated Community','gated-community','fa-dungeon','Security','residential,land,short_stay',53),(55,'Guest Washroom','guest-washroom','fa-restroom','Interior','residential,commercial',54),(56,'Gym','gym','fa-dumbbell','Lifestyle','residential,commercial,short_stay',55),(57,'High Ceilings','high-ceilings','fa-arrows-up-down','Building','residential,commercial',56),(58,'Hot Water / Instant Shower','hot-water-instant-shower','fa-shower','Utilities','residential,short_stay',57),(59,'Intercom','intercom','fa-phone-volume','Security','residential,commercial,short_stay',58),(60,'IoT / Smart Home','iot-smart-home','fa-microchip','Tech','residential,short_stay',59),(61,'Irrigation Ready','irrigation-ready','fa-shower','Utilities','land',60),(62,'Jacuzzi / Hot Tub','jacuzzi-hot-tub','fa-hot-tub-person','Lifestyle','residential,short_stay',61),(63,'Kitchenette','kitchenette','fa-mug-saucer','Amenities','commercial',62),(64,'Laundry Area','laundry-area','fa-shirt','Interior','residential,short_stay',63),(65,'Linen & Towels','linen-and-towels','fa-bed','Comfort','short_stay',64),(66,'Mature Trees','mature-trees','fa-tree','Natural','land',65),(67,'Mezzanine Floor','mezzanine-floor','fa-stairs','Building','commercial',66),(68,'Microwave','microwave','fa-square-caret-right','Interior','short_stay',67),(69,'Murram Access Road','murram-access-road','fa-road-circle-check','Access','land',68),(70,'Near Hospital','near-hospital','fa-hospital','Location','residential,land',69),(71,'Near School','near-school','fa-school','Location','residential,land',70),(72,'Near Shopping Centre','near-shopping-centre','fa-cart-shopping','Location','residential,land',71),(73,'Netflix','netflix','fa-film','Tech','short_stay',72),(74,'Night Security Only','night-security-only','fa-moon','Security','residential,commercial',73),(75,'Open-plan Layout','open-plan-layout','fa-vector-square','Workspace','commercial',74),(76,'Own Compound','own-compound','fa-house-flag','Outdoor','residential',75),(77,'Partitioned Offices','partitioned-offices','fa-table-cells-large','Workspace','commercial',76),(78,'Patio','patio','fa-chair','Outdoor','residential,short_stay',77),(79,'Perimeter Fence / Wall','perimeter-fence-wall','fa-border-top-left','Security','land',78),(80,'Pet Friendly','pet-friendly','fa-paw','Lifestyle','residential,short_stay',79),(81,'Post-paid Meter','post-paid-meter','fa-file-invoice','Utilities','residential,commercial',80),(82,'Pre-paid Meter','pre-paid-meter','fa-gauge','Utilities','residential,commercial',81),(83,'Raised Floors','raised-floors','fa-layer-group','Building','commercial',82),(84,'Ready Title Deed','ready-title-deed','fa-file-contract','Documents','land',83),(85,'Ready to Build','ready-to-build','fa-helmet-safety','Documents','land',84),(86,'Reception Area','reception-area','fa-bell-concierge','Workspace','commercial',85),(87,'River / Stream on Land','river-stream-on-land','fa-water','Natural','land',86),(88,'Rooftop Terrace','rooftop-terrace','fa-building-flag','Outdoor','residential,commercial,short_stay',87),(89,'Sea / Lake View','sea-lake-view','fa-water','Outdoor','residential,short_stay',88),(90,'Secure Parking','secure-parking','fa-square-parking','Building','residential,commercial,short_stay',89),(91,'Self Check-in','self-check-in','fa-key','Lifestyle','short_stay',90),(92,'Server Room','server-room','fa-server','Tech','commercial',91),(93,'Sewer Line','sewer-line','fa-toilet-paper','Utilities','land',92),(94,'Signage Space','signage-space','fa-rectangle-ad','Location','commercial',93),(95,'Smart Meter','smart-meter','fa-gauge-high','Utilities','residential,commercial',94),(96,'Smart TV & Streaming','smart-tv-and-streaming','fa-tv','Tech','residential,short_stay',95),(97,'Smoke Detectors','smoke-detectors','fa-house-fire','Safety','residential,commercial,short_stay',96),(98,'Solar Water Heating','solar-water-heating','fa-solar-panel','Utilities','residential,commercial,short_stay',97),(99,'Sound System','sound-system','fa-volume-high','Comfort','commercial,short_stay',98),(100,'Stage / Podium','stage-podium','fa-microphone','Amenities','commercial',99),(101,'Steam / Sauna','steam-sauna','fa-temperature-arrow-up','Lifestyle','residential,short_stay',100),(102,'Street Lights','street-lights','fa-lightbulb','Building','residential,land',101),(103,'Study / Home Office','study-home-office','fa-laptop','Interior','residential,short_stay',102),(104,'Swimming Pool','swimming-pool','fa-person-swimming','Lifestyle','residential,commercial,short_stay',103),(105,'Tarmac Road Frontage','tarmac-road-frontage','fa-road','Access','land',104),(106,'Three-phase Power','three-phase-power','fa-bolt','Utilities','commercial',105),(107,'Tiled Floors','tiled-floors','fa-border-all','Interior','residential,commercial',106),(108,'Truck Access','truck-access','fa-truck','Logistics','commercial',107),(109,'Ventilation / Extraction','ventilation-extraction','fa-fan','Building','commercial',108),(110,'Visitor Parking','visitor-parking','fa-square-parking','Building','commercial',109),(111,'Walk-in Closet','walk-in-closet','fa-shirt','Interior','residential,short_stay',110),(112,'Water Connection','water-connection','fa-faucet','Utilities','land',111),(113,'Water Storage Tank','water-storage-tank','fa-droplet','Utilities','residential,commercial,short_stay',112),(114,'Wheelchair Accessible','wheelchair-accessible','fa-wheelchair','Building','residential,commercial,short_stay',113),(115,'Wi-Fi','wi-fi','fa-wifi','Tech','residential,commercial,short_stay',114),(116,'Workspace / Desk','workspace-desk','fa-desktop','Comfort','short_stay',115);
/*!40000 ALTER TABLE `features` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `listing_commercial_details`
--

DROP TABLE IF EXISTS `listing_commercial_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `listing_commercial_details` (
  `listing_id` bigint unsigned NOT NULL,
  `property_type_id` smallint unsigned NOT NULL,
  `size_value` decimal(12,2) DEFAULT NULL,
  `size_unit` enum('sqft','sqm') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'sqm',
  `size_sqm` decimal(12,2) DEFAULT NULL,
  `parking_spaces` smallint unsigned DEFAULT NULL,
  `condition` enum('new','used','renovated','off_plan') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `furnishing` enum('furnished','semi_furnished','unfurnished') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `floor_number` smallint DEFAULT NULL,
  `total_floors` smallint DEFAULT NULL,
  `capacity_people` int unsigned DEFAULT NULL,
  `washrooms` tinyint unsigned DEFAULT NULL,
  `power_phase` enum('single','three') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `zoning` enum('commercial','industrial','mixed_use','special') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`listing_id`),
  KEY `idx_cd_filter` (`property_type_id`,`size_sqm`),
  CONSTRAINT `fk_cd_listing` FOREIGN KEY (`listing_id`) REFERENCES `listings` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_cd_ptype` FOREIGN KEY (`property_type_id`) REFERENCES `property_types` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `listing_commercial_details`
--

LOCK TABLES `listing_commercial_details` WRITE;
/*!40000 ALTER TABLE `listing_commercial_details` DISABLE KEYS */;
INSERT INTO `listing_commercial_details` VALUES (5,39,2400.00,'sqft',222.97,6,'new','semi_furnished',6,12,NULL,NULL,'three','commercial'),(6,32,10000.00,'sqft',929.03,12,'used','unfurnished',NULL,NULL,NULL,NULL,'three','industrial'),(7,45,45.00,'sqm',45.00,NULL,'renovated','unfurnished',NULL,NULL,NULL,NULL,NULL,NULL),(15,23,6.00,'sqm',6.00,NULL,'new','furnished',NULL,NULL,NULL,NULL,NULL,NULL),(19,39,1200.00,'sqft',111.48,4,'new','furnished',11,18,NULL,NULL,'three','commercial');
/*!40000 ALTER TABLE `listing_commercial_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `listing_features`
--

DROP TABLE IF EXISTS `listing_features`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `listing_features` (
  `listing_id` bigint unsigned NOT NULL,
  `feature_id` smallint unsigned NOT NULL,
  PRIMARY KEY (`listing_id`,`feature_id`),
  KEY `idx_lf_feature` (`feature_id`,`listing_id`),
  CONSTRAINT `fk_lf_feature` FOREIGN KEY (`feature_id`) REFERENCES `features` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_lf_listing` FOREIGN KEY (`listing_id`) REFERENCES `listings` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `listing_features`
--

LOCK TABLES `listing_features` WRITE;
/*!40000 ALTER TABLE `listing_features` DISABLE KEYS */;
INSERT INTO `listing_features` VALUES (1,10),(1,19),(1,25),(1,36),(1,37),(1,41),(1,48),(1,53),(1,54),(1,90),(2,2),(2,10),(2,12),(2,39),(2,43),(2,56),(2,88),(2,104),(3,25),(3,58),(3,82),(3,107),(3,113),(4,21),(4,53),(4,74),(4,76),(4,80),(4,90),(5,3),(5,10),(5,18),(5,39),(5,45),(5,86),(5,92),(5,110),(6,19),(6,32),(6,57),(6,74),(6,106),(6,108),(7,22),(7,25),(7,52),(7,94),(8,17),(8,38),(8,49),(8,84),(8,85),(8,112),(9,19),(9,42),(9,61),(9,79),(10,4),(10,16),(10,31),(10,51),(10,65),(10,96),(10,104),(10,115),(11,58),(11,73),(11,88),(11,91),(11,115),(11,116),(14,19),(14,27),(14,54),(14,56),(15,29),(15,63),(15,75),(15,115),(16,10),(16,25),(16,36),(16,37),(16,41),(16,53),(16,56),(16,60),(16,98),(16,104),(16,111),(17,2),(17,10),(17,27),(17,36),(17,39),(17,56),(17,59),(17,104),(18,30),(18,38),(18,49),(18,54),(18,84),(18,105),(18,112),(19,10),(19,18),(19,23),(19,39),(19,45),(19,83),(19,86),(19,110),(20,1),(20,2),(20,3),(20,4),(20,6),(20,7),(20,8),(20,10),(20,12),(20,14),(20,21),(20,22),(20,25),(20,27),(20,28),(20,36),(20,37),(20,39),(20,41),(20,43),(20,44),(20,46),(20,47),(20,48),(20,53),(20,54),(20,55),(20,56),(20,57),(20,59),(20,62),(20,70),(20,71),(20,72),(20,115),(21,1),(21,2),(21,7),(21,12),(21,27),(21,41),(21,43),(21,111),(21,113),(21,115),(22,1),(22,2),(22,6),(22,14),(22,15),(22,19),(22,25),(22,27),(22,34),(22,36),(22,37),(22,40),(22,47),(22,48),(22,56),(22,58),(22,59),(22,62),(22,64),(22,71),(22,72),(22,76),(22,78),(22,81),(22,82),(22,95),(22,96),(22,98),(22,101),(22,111),(22,115);
/*!40000 ALTER TABLE `listing_features` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `listing_land_details`
--

DROP TABLE IF EXISTS `listing_land_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `listing_land_details` (
  `listing_id` bigint unsigned NOT NULL,
  `property_type_id` smallint unsigned NOT NULL,
  `size_value` decimal(12,4) NOT NULL,
  `size_unit` enum('acre','hectare','sqm','sqft','plot_50x100','plot_40x80','plot_100x100') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'acre',
  `size_acres` decimal(12,4) DEFAULT NULL,
  `tenure` enum('freehold','leasehold','community','not_sure') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lease_years_remaining` smallint unsigned DEFAULT NULL,
  `title_status` enum('title_deed','allotment_letter','share_certificate','lease_certificate','pending_subdivision','processing','none') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `zoning` enum('residential','commercial','agricultural','industrial','mixed_use','institutional') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `topography` enum('flat','gentle_slope','steep','valley','hilltop','waterfront') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `soil_type` enum('red_soil','black_cotton','loam','sandy','rocky','murram','volcanic') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `road_access` enum('tarmac','murram','gravel','footpath','none') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `distance_to_tarmac_km` decimal(6,2) DEFAULT NULL,
  `is_corner_plot` tinyint(1) DEFAULT NULL,
  `is_subdivided` tinyint(1) DEFAULT NULL,
  `is_fenced` tinyint(1) DEFAULT NULL,
  `is_serviced` tinyint(1) DEFAULT NULL,
  `payment_plan` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`listing_id`),
  KEY `idx_ld_filter` (`property_type_id`,`size_acres`),
  CONSTRAINT `fk_ld_listing` FOREIGN KEY (`listing_id`) REFERENCES `listings` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_ld_ptype` FOREIGN KEY (`property_type_id`) REFERENCES `property_types` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `listing_land_details`
--

LOCK TABLES `listing_land_details` WRITE;
/*!40000 ALTER TABLE `listing_land_details` DISABLE KEYS */;
INSERT INTO `listing_land_details` VALUES (8,61,1.0000,'plot_50x100',0.1148,'freehold',NULL,'title_deed','residential','flat','red_soil','murram',1.50,NULL,NULL,1,1,1),(9,52,5.0000,'acre',5.0000,'freehold',NULL,'title_deed','agricultural','flat','loam','gravel',NULL,NULL,NULL,NULL,NULL,0),(18,55,1.0000,'plot_50x100',0.1148,'freehold',NULL,'title_deed','residential','flat',NULL,'tarmac',NULL,NULL,1,1,1,1);
/*!40000 ALTER TABLE `listing_land_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `listing_media`
--

DROP TABLE IF EXISTS `listing_media`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `listing_media` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `listing_id` bigint unsigned NOT NULL,
  `media_type` enum('image','floor_plan','document') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'image',
  `storage` enum('local','s3','cdn') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'local',
  `path` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `thumb_path` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mime_type` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `size_bytes` int unsigned NOT NULL,
  `width` smallint unsigned DEFAULT NULL,
  `height` smallint unsigned DEFAULT NULL,
  `sort_order` smallint NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_media_listing` (`listing_id`,`sort_order`),
  CONSTRAINT `fk_media_listing` FOREIGN KEY (`listing_id`) REFERENCES `listings` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=249 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `listing_media`
--

LOCK TABLES `listing_media` WRITE;
/*!40000 ALTER TABLE `listing_media` DISABLE KEYS */;
INSERT INTO `listing_media` VALUES (115,20,'image','local','uploads/listings/2026/10/20-197a08a0a0a08df3.jpg','uploads/listings/2026/10/20-197a08a0a0a08df3-thumb.jpg','image/jpeg',79275,1024,768,0,'2026-10-17 20:49:40'),(116,20,'image','local','uploads/listings/2026/10/20-7b750942c9e9f3c0.webp','uploads/listings/2026/10/20-7b750942c9e9f3c0-thumb.jpg','image/webp',48208,428,321,1,'2026-10-17 20:49:41'),(117,20,'image','local','uploads/listings/2026/10/20-e42bfe2ab26479b4.jpg','uploads/listings/2026/10/20-e42bfe2ab26479b4-thumb.jpg','image/jpeg',110539,1024,768,2,'2026-10-17 20:49:41'),(118,20,'image','local','uploads/listings/2026/10/20-a0d9f44322edeba7.jpg','uploads/listings/2026/10/20-a0d9f44322edeba7-thumb.jpg','image/jpeg',54722,576,768,3,'2026-10-17 20:49:41'),(119,20,'image','local','uploads/listings/2026/10/20-b1d978e8b3cebef2.jpg','uploads/listings/2026/10/20-b1d978e8b3cebef2-thumb.jpg','image/jpeg',46839,600,400,4,'2026-10-17 20:49:41'),(120,20,'image','local','uploads/listings/2026/10/20-89b312665cdcd54a.webp','uploads/listings/2026/10/20-89b312665cdcd54a-thumb.jpg','image/webp',34200,428,321,5,'2026-10-17 20:49:41'),(121,1,'image','local','uploads/listings/2026/10/1-0a7ad5fb61c8c3e0.jpg','uploads/listings/2026/10/1-0a7ad5fb61c8c3e0-thumb.jpg','image/jpeg',65724,480,600,0,'2026-10-17 21:06:11'),(122,1,'image','local','uploads/listings/2026/10/1-8d0113e7bc0ca860.jpg','uploads/listings/2026/10/1-8d0113e7bc0ca860-thumb.jpg','image/jpeg',54954,450,600,1,'2026-10-17 21:06:11'),(123,1,'image','local','uploads/listings/2026/10/1-ba610e8438d202b0.jpg','uploads/listings/2026/10/1-ba610e8438d202b0-thumb.jpg','image/jpeg',56818,764,401,2,'2026-10-17 21:06:11'),(124,1,'image','local','uploads/listings/2026/10/1-3d13e3f1660945e7.jpg','uploads/listings/2026/10/1-3d13e3f1660945e7-thumb.jpg','image/jpeg',305381,1440,1440,3,'2026-10-17 21:06:11'),(125,1,'image','local','uploads/listings/2026/10/1-97f2dcbcabf1a04d.jpg','uploads/listings/2026/10/1-97f2dcbcabf1a04d-thumb.jpg','image/jpeg',263914,866,862,4,'2026-10-17 21:06:11'),(126,1,'image','local','uploads/listings/2026/10/1-62520dbcf0666b4d.jpg','uploads/listings/2026/10/1-62520dbcf0666b4d-thumb.jpg','image/jpeg',54722,576,768,5,'2026-10-17 21:06:11'),(127,10,'image','local','uploads/listings/2026/10/10-ce9952d26fb98397.jpg','uploads/listings/2026/10/10-ce9952d26fb98397-thumb.jpg','image/jpeg',198773,868,575,0,'2026-10-17 21:12:12'),(128,10,'image','local','uploads/listings/2026/10/10-54fa68ffad22f237.jpg','uploads/listings/2026/10/10-54fa68ffad22f237-thumb.jpg','image/jpeg',159126,868,575,1,'2026-10-17 21:12:12'),(129,10,'image','local','uploads/listings/2026/10/10-d1d0f74e15a9c795.jpg','uploads/listings/2026/10/10-d1d0f74e15a9c795-thumb.jpg','image/jpeg',147369,868,575,2,'2026-10-17 21:12:12'),(130,10,'image','local','uploads/listings/2026/10/10-e2e1d24276505547.jpg','uploads/listings/2026/10/10-e2e1d24276505547-thumb.jpg','image/jpeg',128439,1024,679,3,'2026-10-17 21:12:12'),(131,10,'image','local','uploads/listings/2026/10/10-be9c722e6762ede1.jpg','uploads/listings/2026/10/10-be9c722e6762ede1-thumb.jpg','image/jpeg',95440,1019,707,4,'2026-10-17 21:12:12'),(132,10,'image','local','uploads/listings/2026/10/10-dadf1f7e2f33bc97.jpg','uploads/listings/2026/10/10-dadf1f7e2f33bc97-thumb.jpg','image/jpeg',148245,1024,683,5,'2026-10-17 21:12:12'),(133,7,'image','local','uploads/listings/2026/10/7-d1081731d20e93d9.jpg','uploads/listings/2026/10/7-d1081731d20e93d9-thumb.jpg','image/jpeg',155671,960,720,0,'2026-10-17 21:15:19'),(134,7,'image','local','uploads/listings/2026/10/7-3e1e13ec6fa258ab.jpg','uploads/listings/2026/10/7-3e1e13ec6fa258ab-thumb.jpg','image/jpeg',42831,600,400,1,'2026-10-17 21:15:19'),(135,7,'image','local','uploads/listings/2026/10/7-06d4aa6110d1f914.jpg','uploads/listings/2026/10/7-06d4aa6110d1f914-thumb.jpg','image/jpeg',37055,640,480,2,'2026-10-17 21:15:19'),(136,7,'image','local','uploads/listings/2026/10/7-73a46f2b4caf9e89.jpg','uploads/listings/2026/10/7-73a46f2b4caf9e89-thumb.jpg','image/jpeg',23566,516,387,3,'2026-10-17 21:15:19'),(137,7,'image','local','uploads/listings/2026/10/7-4142082268ac104d.jpg','uploads/listings/2026/10/7-4142082268ac104d-thumb.jpg','image/jpeg',36397,764,401,4,'2026-10-17 21:15:19'),(138,7,'image','local','uploads/listings/2026/10/7-2c057c99d9b8d2bc.webp','uploads/listings/2026/10/7-2c057c99d9b8d2bc-thumb.jpg','image/webp',14280,428,321,5,'2026-10-17 21:15:19'),(139,2,'image','local','uploads/listings/2026/10/2-8d4321f64e223327.jpg','uploads/listings/2026/10/2-8d4321f64e223327-thumb.jpg','image/jpeg',487358,1440,1920,0,'2026-10-17 21:24:06'),(140,2,'image','local','uploads/listings/2026/10/2-777c5cc9a837dde4.jpg','uploads/listings/2026/10/2-777c5cc9a837dde4-thumb.jpg','image/jpeg',56603,576,768,1,'2026-10-17 21:24:06'),(141,2,'image','local','uploads/listings/2026/10/2-d813cc3481427339.jpg','uploads/listings/2026/10/2-d813cc3481427339-thumb.jpg','image/jpeg',86910,576,768,2,'2026-10-17 21:24:06'),(142,2,'image','local','uploads/listings/2026/10/2-88c9ba6d5b87efce.jpg','uploads/listings/2026/10/2-88c9ba6d5b87efce-thumb.jpg','image/jpeg',31365,400,300,3,'2026-10-17 21:24:06'),(143,2,'image','local','uploads/listings/2026/10/2-0476f0a4386121cc.jpg','uploads/listings/2026/10/2-0476f0a4386121cc-thumb.jpg','image/jpeg',32124,764,401,4,'2026-10-17 21:24:06'),(144,2,'image','local','uploads/listings/2026/10/2-0d86a77141ba3202.jpg','uploads/listings/2026/10/2-0d86a77141ba3202-thumb.jpg','image/jpeg',68996,1024,683,5,'2026-10-17 21:24:07'),(145,15,'image','local','uploads/listings/2026/10/15-a81574ac1c5173a3.webp','uploads/listings/2026/10/15-a81574ac1c5173a3-thumb.jpg','image/webp',1289042,5000,3333,0,'2026-10-17 21:31:21'),(146,15,'image','local','uploads/listings/2026/10/15-f0b57817895a4b25.jpg','uploads/listings/2026/10/15-f0b57817895a4b25-thumb.jpg','image/jpeg',1165136,5000,3331,1,'2026-10-17 21:31:21'),(147,15,'image','local','uploads/listings/2026/10/15-bd6d1d69a38d20c7.jpg','uploads/listings/2026/10/15-bd6d1d69a38d20c7-thumb.jpg','image/jpeg',1737290,5000,3331,2,'2026-10-17 21:31:22'),(148,15,'image','local','uploads/listings/2026/10/15-dcc6571ef3deae92.jpg','uploads/listings/2026/10/15-dcc6571ef3deae92-thumb.jpg','image/jpeg',1484197,5000,3331,3,'2026-10-17 21:31:23'),(149,15,'image','local','uploads/listings/2026/10/15-d9a92cc95e54638f.webp','uploads/listings/2026/10/15-d9a92cc95e54638f-thumb.jpg','image/webp',131456,1618,1080,4,'2026-10-17 21:31:23'),(150,15,'image','local','uploads/listings/2026/10/15-df6dbbc970f5a185.webp','uploads/listings/2026/10/15-df6dbbc970f5a185-thumb.jpg','image/webp',215596,1620,1080,5,'2026-10-17 21:31:23'),(151,11,'image','local','uploads/listings/2026/10/11-dacb919f00ead5c5.webp','uploads/listings/2026/10/11-dacb919f00ead5c5-thumb.jpg','image/webp',24866,720,480,0,'2026-10-17 21:35:03'),(152,11,'image','local','uploads/listings/2026/10/11-76d995b9d4b05703.webp','uploads/listings/2026/10/11-76d995b9d4b05703-thumb.jpg','image/webp',57784,1200,800,1,'2026-10-17 21:35:03'),(153,11,'image','local','uploads/listings/2026/10/11-a73a54f68ad1c3e1.webp','uploads/listings/2026/10/11-a73a54f68ad1c3e1-thumb.jpg','image/webp',26148,720,480,2,'2026-10-17 21:35:04'),(154,11,'image','local','uploads/listings/2026/10/11-cb31743a7647707a.webp','uploads/listings/2026/10/11-cb31743a7647707a-thumb.jpg','image/webp',63008,1200,803,3,'2026-10-17 21:35:04'),(155,11,'image','local','uploads/listings/2026/10/11-abdbdf2e062ef11d.webp','uploads/listings/2026/10/11-abdbdf2e062ef11d-thumb.jpg','image/webp',26148,720,480,4,'2026-10-17 21:35:04'),(156,11,'image','local','uploads/listings/2026/10/11-a0d735b13cce7cdc.webp','uploads/listings/2026/10/11-a0d735b13cce7cdc-thumb.jpg','image/webp',31152,720,480,5,'2026-10-17 21:35:04'),(157,5,'image','local','uploads/listings/2026/10/5-460225375f651e88.webp','uploads/listings/2026/10/5-460225375f651e88-thumb.jpg','image/webp',73406,864,575,0,'2026-10-17 21:37:33'),(158,5,'image','local','uploads/listings/2026/10/5-967bd22ce01b553f.webp','uploads/listings/2026/10/5-967bd22ce01b553f-thumb.jpg','image/webp',75724,800,600,1,'2026-10-17 21:37:33'),(159,5,'image','local','uploads/listings/2026/10/5-61f53330e558c564.webp','uploads/listings/2026/10/5-61f53330e558c564-thumb.jpg','image/webp',95978,800,600,2,'2026-10-17 21:37:33'),(160,5,'image','local','uploads/listings/2026/10/5-e13f953db0c42e2e.webp','uploads/listings/2026/10/5-e13f953db0c42e2e-thumb.jpg','image/webp',87630,800,600,3,'2026-10-17 21:37:33'),(161,5,'image','local','uploads/listings/2026/10/5-e271fe8543d4cb18.webp','uploads/listings/2026/10/5-e271fe8543d4cb18-thumb.jpg','image/webp',71540,800,600,4,'2026-10-17 21:37:33'),(162,5,'image','local','uploads/listings/2026/10/5-e0ebfdd6cc1b970b.webp','uploads/listings/2026/10/5-e0ebfdd6cc1b970b-thumb.jpg','image/webp',84818,864,575,5,'2026-10-17 21:37:33'),(163,8,'image','local','uploads/listings/2026/10/8-95c6550aa81e0ade.jpg','uploads/listings/2026/10/8-95c6550aa81e0ade-thumb.jpg','image/jpeg',138193,800,500,0,'2026-10-17 21:41:37'),(164,8,'image','local','uploads/listings/2026/10/8-2dd11bde9d1317e7.jpg','uploads/listings/2026/10/8-2dd11bde9d1317e7-thumb.jpg','image/jpeg',187633,1080,1080,1,'2026-10-17 21:41:38'),(165,8,'image','local','uploads/listings/2026/10/8-144be0e3552e4e16.jpg','uploads/listings/2026/10/8-144be0e3552e4e16-thumb.jpg','image/jpeg',138193,800,500,2,'2026-10-17 21:41:38'),(166,8,'image','local','uploads/listings/2026/10/8-dd3e369088d0fa05.jpg','uploads/listings/2026/10/8-dd3e369088d0fa05-thumb.jpg','image/jpeg',147654,800,500,3,'2026-10-17 21:41:38'),(167,8,'image','local','uploads/listings/2026/10/8-b8562a5164e34152.jpg','uploads/listings/2026/10/8-b8562a5164e34152-thumb.jpg','image/jpeg',165005,800,500,4,'2026-10-17 21:41:38'),(168,8,'image','local','uploads/listings/2026/10/8-e7e2e016f15ee0ef.jpg','uploads/listings/2026/10/8-e7e2e016f15ee0ef-thumb.jpg','image/jpeg',339641,1600,1200,5,'2026-10-17 21:41:38'),(169,3,'image','local','uploads/listings/2026/10/3-95381f22f456635d.webp','uploads/listings/2026/10/3-95381f22f456635d-thumb.jpg','image/webp',55304,1080,1350,0,'2026-10-17 21:43:29'),(170,3,'image','local','uploads/listings/2026/10/3-61fb093010ef5ea4.webp','uploads/listings/2026/10/3-61fb093010ef5ea4-thumb.jpg','image/webp',34568,1080,1350,1,'2026-10-17 21:43:29'),(171,3,'image','local','uploads/listings/2026/10/3-ed0aeb26d1cd1cb6.webp','uploads/listings/2026/10/3-ed0aeb26d1cd1cb6-thumb.jpg','image/webp',73938,1080,1350,2,'2026-10-17 21:43:29'),(172,3,'image','local','uploads/listings/2026/10/3-302bab2d374a41bd.webp','uploads/listings/2026/10/3-302bab2d374a41bd-thumb.jpg','image/webp',66630,1080,1350,3,'2026-10-17 21:43:29'),(173,3,'image','local','uploads/listings/2026/10/3-3c91dd0c161e359e.webp','uploads/listings/2026/10/3-3c91dd0c161e359e-thumb.jpg','image/webp',63312,1080,1350,4,'2026-10-17 21:43:29'),(174,3,'image','local','uploads/listings/2026/10/3-7d4447d64e0e7cbc.webp','uploads/listings/2026/10/3-7d4447d64e0e7cbc-thumb.jpg','image/webp',55304,1080,1350,5,'2026-10-17 21:43:29'),(175,14,'image','local','uploads/listings/2026/10/14-85a8f94d5bc7b4de.webp','uploads/listings/2026/10/14-85a8f94d5bc7b4de-thumb.jpg','image/webp',62946,769,577,0,'2026-10-17 21:45:27'),(176,14,'image','local','uploads/listings/2026/10/14-1631421cf92eede2.webp','uploads/listings/2026/10/14-1631421cf92eede2-thumb.jpg','image/webp',77440,769,577,1,'2026-10-17 21:45:27'),(177,14,'image','local','uploads/listings/2026/10/14-008eb8ca2ad70c18.webp','uploads/listings/2026/10/14-008eb8ca2ad70c18-thumb.jpg','image/webp',19778,771,581,2,'2026-10-17 21:45:27'),(178,14,'image','local','uploads/listings/2026/10/14-a06c33d1f42ff1cc.webp','uploads/listings/2026/10/14-a06c33d1f42ff1cc-thumb.jpg','image/webp',31506,769,577,3,'2026-10-17 21:45:28'),(179,14,'image','local','uploads/listings/2026/10/14-822c17be0ef5b531.webp','uploads/listings/2026/10/14-822c17be0ef5b531-thumb.jpg','image/webp',52028,769,577,4,'2026-10-17 21:45:28'),(180,14,'image','local','uploads/listings/2026/10/14-bfe7f72f5f06abe3.webp','uploads/listings/2026/10/14-bfe7f72f5f06abe3-thumb.jpg','image/webp',20518,771,581,5,'2026-10-17 21:45:28'),(181,9,'image','local','uploads/listings/2026/10/9-bada43c2ddbd2589.jpg','uploads/listings/2026/10/9-bada43c2ddbd2589-thumb.jpg','image/jpeg',257188,1080,1466,0,'2026-10-17 21:53:02'),(182,9,'image','local','uploads/listings/2026/10/9-5ca832dd213bcf90.jpg','uploads/listings/2026/10/9-5ca832dd213bcf90-thumb.jpg','image/jpeg',258106,1600,1200,1,'2026-10-17 21:53:03'),(183,9,'image','local','uploads/listings/2026/10/9-f81f46dbdee5caa9.jpg','uploads/listings/2026/10/9-f81f46dbdee5caa9-thumb.jpg','image/jpeg',260668,1600,1200,2,'2026-10-17 21:53:03'),(184,9,'image','local','uploads/listings/2026/10/9-3047d5b67979d4e4.jpg','uploads/listings/2026/10/9-3047d5b67979d4e4-thumb.jpg','image/jpeg',273319,1600,1200,3,'2026-10-17 21:53:03'),(185,9,'image','local','uploads/listings/2026/10/9-85f6f16e1903e67f.jpg','uploads/listings/2026/10/9-85f6f16e1903e67f-thumb.jpg','image/jpeg',206027,1600,1200,4,'2026-10-17 21:53:03'),(186,9,'image','local','uploads/listings/2026/10/9-d1f4e7698003c3f6.jpg','uploads/listings/2026/10/9-d1f4e7698003c3f6-thumb.jpg','image/jpeg',454082,1600,1200,5,'2026-10-17 21:53:03'),(187,6,'image','local','uploads/listings/2026/10/6-4249118bc4e1dec5.jpg','uploads/listings/2026/10/6-4249118bc4e1dec5-thumb.jpg','image/jpeg',299269,1600,1204,0,'2026-10-17 21:56:22'),(188,6,'image','local','uploads/listings/2026/10/6-fad6cf1527a7b417.jpg','uploads/listings/2026/10/6-fad6cf1527a7b417-thumb.jpg','image/jpeg',128121,1280,963,1,'2026-10-17 21:56:23'),(189,6,'image','local','uploads/listings/2026/10/6-d64d8d96e53dae85.jpg','uploads/listings/2026/10/6-d64d8d96e53dae85-thumb.jpg','image/jpeg',244600,1600,1204,2,'2026-10-17 21:56:23'),(190,6,'image','local','uploads/listings/2026/10/6-c722e5454a9d60ec.jpg','uploads/listings/2026/10/6-c722e5454a9d60ec-thumb.jpg','image/jpeg',144201,1600,1204,3,'2026-10-17 21:56:23'),(191,6,'image','local','uploads/listings/2026/10/6-c6d4e4b8cb8d93a8.jpg','uploads/listings/2026/10/6-c6d4e4b8cb8d93a8-thumb.jpg','image/jpeg',141954,1280,963,4,'2026-10-17 21:56:23'),(192,6,'image','local','uploads/listings/2026/10/6-323b539a8edff787.jpg','uploads/listings/2026/10/6-323b539a8edff787-thumb.jpg','image/jpeg',89240,1280,963,5,'2026-10-17 21:56:23'),(193,4,'image','local','uploads/listings/2026/10/4-99c378a9a524758d.jpg','uploads/listings/2026/10/4-99c378a9a524758d-thumb.jpg','image/jpeg',371296,1200,900,0,'2026-10-17 21:57:45'),(194,4,'image','local','uploads/listings/2026/10/4-41aa712023db360c.jpg','uploads/listings/2026/10/4-41aa712023db360c-thumb.jpg','image/jpeg',224824,1200,900,1,'2026-10-17 21:57:46'),(195,4,'image','local','uploads/listings/2026/10/4-22cf0c05408c6dca.jpg','uploads/listings/2026/10/4-22cf0c05408c6dca-thumb.jpg','image/jpeg',336228,1200,900,2,'2026-10-17 21:57:46'),(196,4,'image','local','uploads/listings/2026/10/4-15395aff69a904c7.jpg','uploads/listings/2026/10/4-15395aff69a904c7-thumb.jpg','image/jpeg',309840,1200,900,3,'2026-10-17 21:57:46'),(197,4,'image','local','uploads/listings/2026/10/4-29983219b577b81e.jpg','uploads/listings/2026/10/4-29983219b577b81e-thumb.jpg','image/jpeg',385410,1200,900,4,'2026-10-17 21:57:46'),(198,4,'image','local','uploads/listings/2026/10/4-26e798e4220ea5f3.jpg','uploads/listings/2026/10/4-26e798e4220ea5f3-thumb.jpg','image/jpeg',305301,1200,900,5,'2026-10-17 21:57:46'),(199,12,'image','local','uploads/listings/2026/10/12-fd589fe9d495ad99.webp','uploads/listings/2026/10/12-fd589fe9d495ad99-thumb.jpg','image/webp',82442,867,1156,0,'2026-10-17 22:00:45'),(200,12,'image','local','uploads/listings/2026/10/12-776621cee77dd426.jpg','uploads/listings/2026/10/12-776621cee77dd426-thumb.jpg','image/jpeg',26779,553,555,1,'2026-10-17 22:00:45'),(201,12,'image','local','uploads/listings/2026/10/12-2c5759b41a67e4d0.webp','uploads/listings/2026/10/12-2c5759b41a67e4d0-thumb.jpg','image/webp',71640,720,778,2,'2026-10-17 22:00:45'),(202,12,'image','local','uploads/listings/2026/10/12-e0ea7bdfb51004c8.jpg','uploads/listings/2026/10/12-e0ea7bdfb51004c8-thumb.jpg','image/jpeg',33260,739,415,3,'2026-10-17 22:00:45'),(203,12,'image','local','uploads/listings/2026/10/12-f2784f320fca6e3c.webp','uploads/listings/2026/10/12-f2784f320fca6e3c-thumb.jpg','image/webp',59654,696,614,4,'2026-10-17 22:00:46'),(204,12,'image','local','uploads/listings/2026/10/12-f21604fce7181461.jpg','uploads/listings/2026/10/12-f21604fce7181461-thumb.jpg','image/jpeg',39944,739,415,5,'2026-10-17 22:00:46'),(205,13,'image','local','uploads/listings/2026/10/13-316899ab5bbb14b2.jpg','uploads/listings/2026/10/13-316899ab5bbb14b2-thumb.jpg','image/jpeg',32764,601,510,0,'2026-10-17 22:03:51'),(206,13,'image','local','uploads/listings/2026/10/13-1b077c6a8a853149.jpg','uploads/listings/2026/10/13-1b077c6a8a853149-thumb.jpg','image/jpeg',226041,1280,720,1,'2026-10-17 22:03:51'),(207,13,'image','local','uploads/listings/2026/10/13-25ffb2d35a7d7edf.jpg','uploads/listings/2026/10/13-25ffb2d35a7d7edf-thumb.jpg','image/jpeg',30835,554,554,2,'2026-10-17 22:03:51'),(208,13,'image','local','uploads/listings/2026/10/13-01da9dc272f70fa2.jpg','uploads/listings/2026/10/13-01da9dc272f70fa2-thumb.jpg','image/jpeg',42309,400,400,3,'2026-10-17 22:03:51'),(209,13,'image','local','uploads/listings/2026/10/13-50edf9ad0ca102e1.jpg','uploads/listings/2026/10/13-50edf9ad0ca102e1-thumb.jpg','image/jpeg',49465,415,739,4,'2026-10-17 22:03:51'),(210,13,'image','local','uploads/listings/2026/10/13-70bce7454e8babdf.webp','uploads/listings/2026/10/13-70bce7454e8babdf-thumb.jpg','image/webp',142402,1080,1440,5,'2026-10-17 22:03:51'),(211,19,'image','local','uploads/listings/2026/10/19-6e1c69b736a6c234.webp','uploads/listings/2026/10/19-6e1c69b736a6c234-thumb.jpg','image/webp',126434,1280,720,0,'2026-10-17 22:13:26'),(212,19,'image','local','uploads/listings/2026/10/19-39b3765bee06cb10.webp','uploads/listings/2026/10/19-39b3765bee06cb10-thumb.jpg','image/webp',261118,1280,720,1,'2026-10-17 22:13:26'),(213,19,'image','local','uploads/listings/2026/10/19-4abb61ccba53ae99.webp','uploads/listings/2026/10/19-4abb61ccba53ae99-thumb.jpg','image/webp',138790,1280,720,2,'2026-10-17 22:13:26'),(214,19,'image','local','uploads/listings/2026/10/19-034ea6b48580824d.webp','uploads/listings/2026/10/19-034ea6b48580824d-thumb.jpg','image/webp',93884,1280,719,3,'2026-10-17 22:13:26'),(215,19,'image','local','uploads/listings/2026/10/19-7a7ae4848c8d6046.webp','uploads/listings/2026/10/19-7a7ae4848c8d6046-thumb.jpg','image/webp',138288,1280,720,4,'2026-10-17 22:13:27'),(216,19,'image','local','uploads/listings/2026/10/19-4d06dfb84c7af823.webp','uploads/listings/2026/10/19-4d06dfb84c7af823-thumb.jpg','image/webp',156264,1280,720,5,'2026-10-17 22:13:27'),(217,17,'image','local','uploads/listings/2026/10/17-c6bd4e5dbdaed51e.webp','uploads/listings/2026/10/17-c6bd4e5dbdaed51e-thumb.jpg','image/webp',78154,480,600,0,'2026-10-17 22:16:00'),(218,17,'image','local','uploads/listings/2026/10/17-36ae9864689e628f.webp','uploads/listings/2026/10/17-36ae9864689e628f-thumb.jpg','image/webp',72288,1080,1350,1,'2026-10-17 22:16:00'),(219,17,'image','local','uploads/listings/2026/10/17-5f207e7ba3abf4f4.webp','uploads/listings/2026/10/17-5f207e7ba3abf4f4-thumb.jpg','image/webp',101142,1080,1350,2,'2026-10-17 22:16:00'),(220,17,'image','local','uploads/listings/2026/10/17-e9368bb633e54ebf.webp','uploads/listings/2026/10/17-e9368bb633e54ebf-thumb.jpg','image/webp',105676,1080,1350,3,'2026-10-17 22:16:01'),(221,17,'image','local','uploads/listings/2026/10/17-2c6c96c02298a20d.webp','uploads/listings/2026/10/17-2c6c96c02298a20d-thumb.jpg','image/webp',51700,1080,1350,4,'2026-10-17 22:16:01'),(222,17,'image','local','uploads/listings/2026/10/17-9379a33e5f3db678.webp','uploads/listings/2026/10/17-9379a33e5f3db678-thumb.jpg','image/webp',129938,1080,1350,5,'2026-10-17 22:16:01'),(223,18,'image','local','uploads/listings/2026/10/18-975e6d512270fba6.jpg','uploads/listings/2026/10/18-975e6d512270fba6-thumb.jpg','image/jpeg',302205,1000,1000,0,'2026-10-17 22:17:58'),(224,18,'image','local','uploads/listings/2026/10/18-2a720927ab7a7922.jpg','uploads/listings/2026/10/18-2a720927ab7a7922-thumb.jpg','image/jpeg',321412,1000,1000,1,'2026-10-17 22:17:58'),(225,18,'image','local','uploads/listings/2026/10/18-0dcf17e4be183465.jpg','uploads/listings/2026/10/18-0dcf17e4be183465-thumb.jpg','image/jpeg',299097,1000,1000,2,'2026-10-17 22:17:58'),(226,18,'image','local','uploads/listings/2026/10/18-8ce753b7fa3b5c7f.jpg','uploads/listings/2026/10/18-8ce753b7fa3b5c7f-thumb.jpg','image/jpeg',281226,1000,1000,3,'2026-10-17 22:17:58'),(227,18,'image','local','uploads/listings/2026/10/18-9ad3c757e752ef06.jpg','uploads/listings/2026/10/18-9ad3c757e752ef06-thumb.jpg','image/jpeg',288068,1000,1000,4,'2026-10-17 22:17:58'),(228,18,'image','local','uploads/listings/2026/10/18-e6980393702c114a.jpg','uploads/listings/2026/10/18-e6980393702c114a-thumb.jpg','image/jpeg',302205,1000,1000,5,'2026-10-17 22:17:58'),(229,16,'image','local','uploads/listings/2026/10/16-a19c91169039622c.jpg','uploads/listings/2026/10/16-a19c91169039622c-thumb.jpg','image/jpeg',223689,1170,785,0,'2026-10-17 22:20:12'),(230,16,'image','local','uploads/listings/2026/10/16-a44de6a83416817f.jpg','uploads/listings/2026/10/16-a44de6a83416817f-thumb.jpg','image/jpeg',201057,1170,785,1,'2026-10-17 22:20:12'),(231,16,'image','local','uploads/listings/2026/10/16-67c9c60019129dce.jpg','uploads/listings/2026/10/16-67c9c60019129dce-thumb.jpg','image/jpeg',187927,1170,785,2,'2026-10-17 22:20:12'),(232,16,'image','local','uploads/listings/2026/10/16-fcd9c9fc3aa2db9d.jpg','uploads/listings/2026/10/16-fcd9c9fc3aa2db9d-thumb.jpg','image/jpeg',355970,1170,785,3,'2026-10-17 22:20:13'),(233,16,'image','local','uploads/listings/2026/10/16-929411963945f16a.jpg','uploads/listings/2026/10/16-929411963945f16a-thumb.jpg','image/jpeg',223689,1170,785,4,'2026-10-17 22:20:13'),(234,16,'image','local','uploads/listings/2026/10/16-efe59256278fae6c.jpg','uploads/listings/2026/10/16-efe59256278fae6c-thumb.jpg','image/jpeg',201057,1170,785,5,'2026-10-17 22:20:13'),(235,21,'image','local','uploads/listings/2026/10/21-f42c6dba034910f9.jpg','uploads/listings/2026/10/21-f42c6dba034910f9-thumb.jpg','image/jpeg',359720,1600,1200,0,'2026-10-19 17:46:14'),(236,21,'image','local','uploads/listings/2026/10/21-2558612ad3ed1406.jpg','uploads/listings/2026/10/21-2558612ad3ed1406-thumb.jpg','image/jpeg',377431,1200,1600,1,'2026-10-19 17:46:14'),(237,21,'image','local','uploads/listings/2026/10/21-1248cec43ff06a70.jpg','uploads/listings/2026/10/21-1248cec43ff06a70-thumb.jpg','image/jpeg',324780,1600,1200,2,'2026-10-19 17:46:15'),(238,21,'image','local','uploads/listings/2026/10/21-58789351da33953c.jpg','uploads/listings/2026/10/21-58789351da33953c-thumb.jpg','image/jpeg',315923,1200,1600,3,'2026-10-19 17:46:15'),(239,21,'image','local','uploads/listings/2026/10/21-4b1da128f230f7a7.jpg','uploads/listings/2026/10/21-4b1da128f230f7a7-thumb.jpg','image/jpeg',283853,1200,1600,4,'2026-10-19 17:46:15'),(240,21,'image','local','uploads/listings/2026/10/21-fbff82fc20673a6b.jpg','uploads/listings/2026/10/21-fbff82fc20673a6b-thumb.jpg','image/jpeg',420229,1200,1600,5,'2026-10-19 17:46:15'),(241,21,'image','local','uploads/listings/2026/10/21-c98df3a19ef7c133.jpg','uploads/listings/2026/10/21-c98df3a19ef7c133-thumb.jpg','image/jpeg',299871,1200,1600,6,'2026-10-19 17:46:15'),(242,21,'image','local','uploads/listings/2026/10/21-c6219dd3a0d01de9.jpg','uploads/listings/2026/10/21-c6219dd3a0d01de9-thumb.jpg','image/jpeg',335873,1200,1600,7,'2026-10-19 17:46:16'),(243,22,'image','local','uploads/listings/2026/10/22-14e233de03e85299.jpg','uploads/listings/2026/10/22-14e233de03e85299-thumb.jpg','image/jpeg',315923,1200,1600,0,'2026-10-19 21:51:11'),(244,22,'image','local','uploads/listings/2026/10/22-b708de99b623f238.jpg','uploads/listings/2026/10/22-b708de99b623f238-thumb.jpg','image/jpeg',283853,1200,1600,1,'2026-10-19 21:51:12'),(245,22,'image','local','uploads/listings/2026/10/22-dba63bb9998eefd7.jpg','uploads/listings/2026/10/22-dba63bb9998eefd7-thumb.jpg','image/jpeg',359720,1600,1200,2,'2026-10-19 21:51:12'),(246,22,'image','local','uploads/listings/2026/10/22-5cb8971cf8fc6000.jpg','uploads/listings/2026/10/22-5cb8971cf8fc6000-thumb.jpg','image/jpeg',377431,1200,1600,3,'2026-10-19 21:51:12'),(247,22,'image','local','uploads/listings/2026/10/22-bb20712e77257083.jpg','uploads/listings/2026/10/22-bb20712e77257083-thumb.jpg','image/jpeg',420229,1200,1600,4,'2026-10-19 21:51:12'),(248,22,'image','local','uploads/listings/2026/10/22-6b60df555a4e05c4.jpg','uploads/listings/2026/10/22-6b60df555a4e05c4-thumb.jpg','image/jpeg',299871,1200,1600,5,'2026-10-19 21:51:12');
/*!40000 ALTER TABLE `listing_media` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `listing_packages`
--

DROP TABLE IF EXISTS `listing_packages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `listing_packages` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `listing_id` bigint unsigned NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `package_type` enum('outright','installment','lease','short_stay','custom') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'outright',
  `total_price` decimal(14,2) NOT NULL,
  `deposit_amount` decimal(14,2) DEFAULT NULL,
  `installments` smallint unsigned DEFAULT NULL,
  `installment_amount` decimal(14,2) DEFAULT NULL,
  `duration_months` smallint unsigned DEFAULT NULL,
  `is_recommended` tinyint(1) NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `sort_order` smallint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  KEY `idx_pkg_listing` (`listing_id`,`is_active`),
  CONSTRAINT `fk_pkg_listing` FOREIGN KEY (`listing_id`) REFERENCES `listings` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `listing_packages`
--

LOCK TABLES `listing_packages` WRITE;
/*!40000 ALTER TABLE `listing_packages` DISABLE KEYS */;
INSERT INTO `listing_packages` VALUES (10,19,'3-year lease','3 months rent-free fit-out period.','lease',6048000.00,504000.00,NULL,NULL,36,1,1,0),(11,19,'1-year lease',NULL,'lease',2016000.00,504000.00,NULL,NULL,12,0,1,1),(12,17,'12-month lease','2 months deposit + first month rent.','lease',2160000.00,360000.00,NULL,NULL,12,1,1,0),(13,17,'24-month lease','5% off monthly rent when you commit for 2 years.','lease',4104000.00,360000.00,NULL,NULL,24,0,1,1),(14,18,'Cash price','Pay in full within 30 days.','outright',1500000.00,NULL,NULL,NULL,NULL,1,1,0),(15,18,'12-month plan',NULL,'installment',1650000.00,300000.00,12,112500.00,NULL,0,1,1),(16,16,'Cash purchase','5% discount for full payment within 90 days.','outright',119000000.00,NULL,NULL,NULL,NULL,1,1,0),(17,16,'24-month instalments','20% deposit, balance over 24 months interest-free.','installment',128500000.00,25000000.00,24,4312500.00,NULL,0,1,1),(18,16,'Mortgage (partner bank)','10% deposit, financing via our partner banks.','custom',125000000.00,12500000.00,NULL,NULL,NULL,0,1,2),(19,21,'Wholesome Price',NULL,'outright',18500000.00,NULL,NULL,NULL,NULL,1,1,0);
/*!40000 ALTER TABLE `listing_packages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `listing_reports`
--

DROP TABLE IF EXISTS `listing_reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `listing_reports` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `listing_id` bigint unsigned NOT NULL,
  `reporter_id` bigint unsigned DEFAULT NULL,
  `reason` enum('scam','wrong_category','sold','duplicate','offensive','wrong_price','other') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `details` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('open','reviewed','dismissed') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'open',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_rep_status` (`status`),
  KEY `fk_rep_listing` (`listing_id`),
  KEY `fk_rep_user` (`reporter_id`),
  CONSTRAINT `fk_rep_listing` FOREIGN KEY (`listing_id`) REFERENCES `listings` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_rep_user` FOREIGN KEY (`reporter_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `listing_reports`
--

LOCK TABLES `listing_reports` WRITE;
/*!40000 ALTER TABLE `listing_reports` DISABLE KEYS */;
/*!40000 ALTER TABLE `listing_reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `listing_residential_details`
--

DROP TABLE IF EXISTS `listing_residential_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `listing_residential_details` (
  `listing_id` bigint unsigned NOT NULL,
  `property_type_id` smallint unsigned NOT NULL,
  `bedrooms` tinyint unsigned DEFAULT NULL,
  `bathrooms` tinyint unsigned DEFAULT NULL,
  `toilets` tinyint unsigned DEFAULT NULL,
  `size_value` decimal(12,2) DEFAULT NULL,
  `size_unit` enum('sqft','sqm') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'sqm',
  `size_sqm` decimal(12,2) DEFAULT NULL,
  `self_contained` tinyint(1) DEFAULT NULL,
  `condition` enum('new','used','renovated','off_plan') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `furnishing` enum('furnished','semi_furnished','unfurnished') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `floor_number` smallint DEFAULT NULL,
  `total_floors` smallint DEFAULT NULL,
  `parking_spaces` tinyint unsigned DEFAULT NULL,
  `year_built` smallint unsigned DEFAULT NULL,
  `pets_allowed` tinyint(1) DEFAULT NULL,
  `max_guests` tinyint unsigned DEFAULT NULL,
  `beds` tinyint unsigned DEFAULT NULL,
  `min_nights` smallint unsigned DEFAULT NULL,
  `check_in_time` time DEFAULT NULL,
  `check_out_time` time DEFAULT NULL,
  `cleaning_fee` decimal(14,2) DEFAULT NULL,
  `security_deposit` decimal(14,2) DEFAULT NULL,
  PRIMARY KEY (`listing_id`),
  KEY `idx_rd_filter` (`property_type_id`,`bedrooms`,`bathrooms`),
  KEY `idx_rd_size` (`size_sqm`),
  CONSTRAINT `fk_rd_listing` FOREIGN KEY (`listing_id`) REFERENCES `listings` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_rd_ptype` FOREIGN KEY (`property_type_id`) REFERENCES `property_types` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `listing_residential_details`
--

LOCK TABLES `listing_residential_details` WRITE;
/*!40000 ALTER TABLE `listing_residential_details` DISABLE KEYS */;
INSERT INTO `listing_residential_details` VALUES (1,9,4,5,NULL,380.00,'sqm',380.00,1,'used','unfurnished',NULL,NULL,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(2,1,2,2,NULL,1180.00,'sqft',109.63,1,'new','unfurnished',9,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(3,2,0,1,NULL,28.00,'sqm',28.00,1,'used','unfurnished',2,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(4,4,3,2,NULL,210.00,'sqm',210.00,1,'renovated','semi_furnished',NULL,NULL,2,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(10,16,3,3,NULL,NULL,'sqm',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,6,4,2,'14:00:00','10:00:00',3000.00,10000.00),(11,1,1,1,NULL,NULL,'sqm',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,2,1,1,'13:00:00','11:00:00',NULL,NULL),(14,15,3,3,NULL,160.00,'sqm',160.00,1,'new','unfurnished',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(16,16,5,6,NULL,650.00,'sqm',650.00,1,'new','semi_furnished',NULL,NULL,4,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(17,1,3,4,NULL,210.00,'sqm',210.00,1,'new','unfurnished',7,NULL,2,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(20,1,2,2,2,50.00,'sqm',50.00,1,'new','unfurnished',2,NULL,2,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(21,4,5,5,NULL,NULL,'sqm',NULL,NULL,'renovated','semi_furnished',NULL,NULL,NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(22,4,3,3,3,140.00,'sqm',140.00,1,'used','semi_furnished',NULL,NULL,5,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `listing_residential_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `listing_reviews`
--

DROP TABLE IF EXISTS `listing_reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `listing_reviews` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `listing_id` bigint unsigned NOT NULL,
  `submission_type` enum('new','edit','resubmit') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `snapshot` json DEFAULT NULL,
  `decision` enum('pending','approved','rejected') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `reason` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reviewer_id` bigint unsigned DEFAULT NULL,
  `reviewer_source` enum('pms','system') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pms',
  `submitted_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `decided_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_rev_queue` (`decision`,`submitted_at`),
  KEY `idx_rev_listing` (`listing_id`),
  KEY `fk_rev_reviewer` (`reviewer_id`),
  CONSTRAINT `fk_rev_listing` FOREIGN KEY (`listing_id`) REFERENCES `listings` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_rev_reviewer` FOREIGN KEY (`reviewer_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `listing_reviews`
--

LOCK TABLES `listing_reviews` WRITE;
/*!40000 ALTER TABLE `listing_reviews` DISABLE KEYS */;
INSERT INTO `listing_reviews` VALUES (1,1,'new','{\"price\": 68500000, \"title\": \"4 Bedroom Maisonette with DSQ in Runda Gardens\", \"category_id\": 2}','approved',NULL,2,'pms','2026-10-17 20:22:51','2026-10-17 20:22:51'),(2,2,'new','{\"price\": 14200000, \"title\": \"Modern 2 Bedroom Apartment in Kilimani with Gym & Pool\", \"category_id\": 2}','approved',NULL,2,'pms','2026-10-17 20:22:52','2026-10-17 20:22:52'),(3,3,'new','{\"price\": 13500, \"title\": \"Spacious Bedsitter to Let in Ruaka near Two Rivers\", \"category_id\": 3}','approved',NULL,2,'pms','2026-10-17 20:22:52','2026-10-17 20:22:52'),(4,4,'new','{\"price\": 65000, \"title\": \"3 Bedroom Bungalow for Rent in Milimani, Kisumu\", \"category_id\": 3}','approved',NULL,2,'pms','2026-10-17 20:22:53','2026-10-17 20:22:53'),(5,5,'new','{\"price\": 130, \"title\": \"Grade A Office Space to Let in Westlands — 2,400 sq ft\", \"category_id\": 6}','approved',NULL,2,'pms','2026-10-17 20:22:53','2026-10-17 20:22:53'),(6,6,'new','{\"price\": 95000000, \"title\": \"10,000 sq ft Godown for Sale on Mombasa Road\", \"category_id\": 5}','approved',NULL,2,'pms','2026-10-17 20:22:54','2026-10-17 20:22:54'),(7,7,'new','{\"price\": 85000, \"title\": \"Ground-floor Shop to Let on Moi Avenue, Nairobi CBD\", \"category_id\": 6}','approved',NULL,2,'pms','2026-10-17 20:22:54','2026-10-17 20:22:54'),(8,8,'new','{\"price\": 1250000, \"title\": \"1/8 Acre Plots in Kitengela — Ready Title Deeds\", \"category_id\": 8}','approved',NULL,2,'pms','2026-10-17 20:22:55','2026-10-17 20:22:55'),(9,9,'new','{\"price\": 40000, \"title\": \"5 Acres Agricultural Land for Lease in Naivasha\", \"category_id\": 9}','approved',NULL,2,'pms','2026-10-17 20:22:55','2026-10-17 20:22:55'),(10,10,'new','{\"price\": 28000, \"title\": \"Beachfront 3BR Villa in Diani with Private Pool\", \"category_id\": 10}','approved',NULL,2,'pms','2026-10-17 20:22:56','2026-10-17 20:22:56'),(11,11,'new','{\"price\": 6500, \"title\": \"Cosy 1BR Airbnb in Kilimani — Netflix & Fast Wi-Fi\", \"category_id\": 10}','approved',NULL,2,'pms','2026-10-17 20:22:56','2026-10-17 20:22:56'),(12,12,'new','{\"price\": 1500, \"title\": \"Licensed Plumber — Leaks, Installations & Borehole Pumps\", \"category_id\": 16}','approved',NULL,2,'pms','2026-10-17 20:22:57','2026-10-17 20:22:57'),(13,13,'new','{\"price\": null, \"title\": \"Professional Movers — Homes & Offices, Fully Insured\", \"category_id\": 31}','approved',NULL,2,'pms','2026-10-17 20:22:57','2026-10-17 20:22:57'),(14,14,'new','{\"price\": 11800000, \"title\": \"3 Bedroom Townhouse for Sale in Syokimau\", \"category_id\": 2}','approved',NULL,1,'pms','2026-10-17 20:22:58','2026-10-17 22:05:16'),(15,15,'new','{\"price\": 12000, \"title\": \"Co-working Desks Available in Upper Hill\", \"category_id\": 6}','approved',NULL,1,'pms','2026-10-17 20:22:58','2026-10-17 22:05:15'),(16,16,'new','{\"price\": 125000000, \"title\": \"Karen Ridge Villas — 5 Bedroom Smart Home\", \"category_id\": 2}','approved',NULL,1,'pms','2026-10-17 20:22:59','2026-10-17 20:22:58'),(17,17,'new','{\"price\": 180000, \"title\": \"The Vikao Residences Kileleshwa — 3BR Units\", \"category_id\": 3}','approved',NULL,1,'pms','2026-10-17 20:22:59','2026-10-17 20:22:59'),(18,18,'new','{\"price\": 1650000, \"title\": \"Vikao Gardens Kitengela — Serviced 50×100 Plots\", \"category_id\": 8}','approved',NULL,1,'pms','2026-10-17 20:23:00','2026-10-17 20:22:59'),(19,19,'new','{\"price\": 140, \"title\": \"Vikao Business Park Upper Hill — Office Suites\", \"category_id\": 6}','approved',NULL,1,'pms','2026-10-17 20:23:00','2026-10-17 20:23:00'),(20,20,'new','{\"price\": 21000, \"title\": \"Spacious 2 Bedroom Ruiru\", \"category_id\": 3}','approved',NULL,8,'pms','2026-10-17 20:49:41','2026-10-17 20:54:30'),(21,1,'edit','{\"price\": 68500000, \"title\": \"4 Bedroom Maisonette with DSQ in Runda Gardens\", \"category_id\": 2}','approved',NULL,1,'pms','2026-10-17 21:06:11','2026-10-17 22:05:17'),(22,10,'edit','{\"price\": 28000, \"title\": \"Beachfront 3BR Villa in Diani with Private Pool\", \"category_id\": 10}','approved',NULL,1,'pms','2026-10-17 21:12:12','2026-10-17 22:05:18'),(23,7,'edit','{\"price\": 85000, \"title\": \"Ground-floor Shop to Let on Moi Avenue, Nairobi CBD\", \"category_id\": 6}','approved',NULL,1,'pms','2026-10-17 21:15:19','2026-10-17 22:05:20'),(24,2,'edit','{\"price\": 14200000, \"title\": \"Modern 2 Bedroom Apartment in Kilimani with Gym & Pool\", \"category_id\": 2}','approved',NULL,1,'pms','2026-10-17 21:24:07','2026-10-17 22:05:21'),(25,15,'edit','{\"price\": 12000, \"title\": \"Co-working Desks Available in Upper Hill\", \"category_id\": 6}','approved',NULL,1,'pms','2026-10-17 21:31:23','2026-10-17 22:05:15'),(26,11,'edit','{\"price\": 6500, \"title\": \"Cosy 1BR Airbnb in Kilimani — Netflix & Fast Wi-Fi\", \"category_id\": 10}','approved',NULL,1,'pms','2026-10-17 21:35:04','2026-10-17 22:05:30'),(27,5,'edit','{\"price\": 130, \"title\": \"Grade A Office Space to Let in Westlands — 2,400 sq ft\", \"category_id\": 6}','approved',NULL,1,'pms','2026-10-17 21:37:33','2026-10-17 22:05:32'),(28,8,'edit','{\"price\": 1250000, \"title\": \"1/8 Acre Plots in Kitengela — Ready Title Deeds\", \"category_id\": 8}','approved',NULL,1,'pms','2026-10-17 21:41:38','2026-10-17 22:05:33'),(29,3,'edit','{\"price\": 13500, \"title\": \"Spacious Bedsitter to Let in Ruaka near Two Rivers\", \"category_id\": 3}','approved',NULL,1,'pms','2026-10-17 21:43:29','2026-10-17 22:05:34'),(30,14,'edit','{\"price\": 11800000, \"title\": \"3 Bedroom Townhouse for Sale in Syokimau\", \"category_id\": 2}','approved',NULL,1,'pms','2026-10-17 21:45:28','2026-10-17 22:05:16'),(31,9,'edit','{\"price\": 40000, \"title\": \"5 Acres Agricultural Land for Lease in Naivasha\", \"category_id\": 9}','approved',NULL,1,'pms','2026-10-17 21:53:03','2026-10-17 22:05:35'),(32,6,'edit','{\"price\": 95000000, \"title\": \"10,000 sq ft Godown for Sale on Mombasa Road\", \"category_id\": 5}','approved',NULL,1,'pms','2026-10-17 21:56:23','2026-10-17 22:05:36'),(33,4,'edit','{\"price\": 65000, \"title\": \"3 Bedroom Bungalow for Rent in Milimani, Kisumu\", \"category_id\": 3}','approved',NULL,1,'pms','2026-10-17 21:57:46','2026-10-17 22:05:36'),(34,12,'edit','{\"price\": 1500, \"title\": \"Licensed Plumber — Leaks, Installations & Borehole Pumps\", \"category_id\": 16}','approved',NULL,1,'pms','2026-10-17 22:00:46','2026-10-17 22:05:37'),(35,13,'edit','{\"price\": null, \"title\": \"Professional Movers — Homes & Offices, Fully Insured\", \"category_id\": 31}','approved',NULL,1,'pms','2026-10-17 22:03:51','2026-10-17 22:05:39'),(36,19,'edit','{\"price\": 140, \"title\": \"Vikao Business Park Upper Hill — Office Suites\", \"category_id\": 6}','approved',NULL,1,'pms','2026-10-17 22:13:27','2026-10-17 22:13:26'),(37,17,'edit','{\"price\": 180000, \"title\": \"The Vikao Residences Kileleshwa — 3BR Units\", \"category_id\": 3}','approved',NULL,1,'pms','2026-10-17 22:16:01','2026-10-17 22:16:00'),(38,18,'edit','{\"price\": 1650000, \"title\": \"Vikao Gardens Kitengela — Serviced 50×100 Plots\", \"category_id\": 8}','approved',NULL,1,'pms','2026-10-17 22:17:58','2026-10-17 22:17:58'),(39,16,'edit','{\"price\": 125000000, \"title\": \"Karen Ridge Villas — 5 Bedroom Smart Home\", \"category_id\": 2}','approved',NULL,1,'pms','2026-10-17 22:20:13','2026-10-17 22:20:12'),(40,21,'new','{\"price\": 18500000, \"title\": \"5 bedroom Bungalow sitting on 3 acres , fronts tarmac +water tank.  Fully serviced @Mweiga\", \"category_id\": 2}','approved',NULL,1,'pms','2026-10-19 17:46:16','2026-10-19 17:46:14'),(41,22,'new','{\"price\": 85000, \"title\": \"Beutiful 3 Bedroom in Thome\", \"category_id\": 3}','approved',NULL,4,'pms','2026-10-19 21:51:12','2026-10-19 21:57:37');
/*!40000 ALTER TABLE `listing_reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `listing_service_areas`
--

DROP TABLE IF EXISTS `listing_service_areas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `listing_service_areas` (
  `listing_id` bigint unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  PRIMARY KEY (`listing_id`,`location_id`),
  KEY `idx_lsa_loc` (`location_id`),
  CONSTRAINT `fk_lsa_listing` FOREIGN KEY (`listing_id`) REFERENCES `listings` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_lsa_loc` FOREIGN KEY (`location_id`) REFERENCES `locations` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `listing_service_areas`
--

LOCK TABLES `listing_service_areas` WRITE;
/*!40000 ALTER TABLE `listing_service_areas` DISABLE KEYS */;
INSERT INTO `listing_service_areas` VALUES (13,140),(12,208),(13,208),(13,373),(12,511),(13,511);
/*!40000 ALTER TABLE `listing_service_areas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `listing_service_details`
--

DROP TABLE IF EXISTS `listing_service_details`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `listing_service_details` (
  `listing_id` bigint unsigned NOT NULL,
  `provider_type` enum('individual','company','freelancer','agency') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'individual',
  `business_name` varchar(140) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pricing_model` enum('fixed','hourly','daily','per_sqm','per_unit','per_visit','quote') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'quote',
  `years_experience` tinyint unsigned DEFAULT NULL,
  `team_size` enum('solo','2_5','6_20','21_50','50_plus') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `availability` enum('weekdays','weekends','everyday','on_call') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `emergency_service` tinyint(1) NOT NULL DEFAULT '0',
  `provides_materials` tinyint(1) NOT NULL DEFAULT '0',
  `free_site_visit` tinyint(1) NOT NULL DEFAULT '0',
  `is_insured` tinyint(1) NOT NULL DEFAULT '0',
  `warranty_months` smallint unsigned DEFAULT NULL,
  `license_body` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `license_number` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `response_time` enum('within_1h','same_day','within_24h','within_3d') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `languages` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`listing_id`),
  CONSTRAINT `fk_sd_listing` FOREIGN KEY (`listing_id`) REFERENCES `listings` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `listing_service_details`
--

LOCK TABLES `listing_service_details` WRITE;
/*!40000 ALTER TABLE `listing_service_details` DISABLE KEYS */;
INSERT INTO `listing_service_details` VALUES (12,'company','Mutua Plumbing Works','per_visit',9,'2_5','everyday',1,1,1,0,6,'NCA','NCA-8/PL/2291','same_day','English, Swahili, Kamba'),(13,'company','SwiftMove Kenya','quote',6,'6_20','everyday',0,1,1,1,NULL,NULL,NULL,'within_24h',NULL);
/*!40000 ALTER TABLE `listing_service_details` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `listing_stats_daily`
--

DROP TABLE IF EXISTS `listing_stats_daily`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `listing_stats_daily` (
  `listing_id` bigint unsigned NOT NULL,
  `stat_date` date NOT NULL,
  `views` int unsigned NOT NULL DEFAULT '0',
  `phone_reveals` int unsigned NOT NULL DEFAULT '0',
  `chats_started` int unsigned NOT NULL DEFAULT '0',
  `favourites` int unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`listing_id`,`stat_date`),
  CONSTRAINT `fk_lsd_listing` FOREIGN KEY (`listing_id`) REFERENCES `listings` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `listing_stats_daily`
--

LOCK TABLES `listing_stats_daily` WRITE;
/*!40000 ALTER TABLE `listing_stats_daily` DISABLE KEYS */;
INSERT INTO `listing_stats_daily` VALUES (1,'2026-10-17',44,0,0,0),(1,'2026-10-19',4,0,0,1),(1,'2026-12-26',5,0,0,0),(1,'2026-12-27',2,0,0,0),(1,'2026-12-28',1,0,0,0),(1,'2026-12-29',1,0,0,0),(2,'2026-10-17',0,0,1,0),(2,'2026-10-19',0,0,0,1),(2,'2026-11-10',1,0,0,0),(2,'2026-12-26',5,0,0,0),(2,'2026-12-27',2,0,0,0),(2,'2026-12-28',1,0,0,0),(2,'2026-12-29',1,0,0,0),(3,'2026-10-17',14,0,0,0),(3,'2026-10-19',2,0,0,0),(3,'2026-11-10',1,0,0,0),(3,'2026-12-26',5,0,0,0),(3,'2026-12-27',2,0,0,0),(3,'2026-12-28',1,0,0,0),(3,'2026-12-29',1,0,0,0),(4,'2026-10-19',1,0,0,0),(4,'2026-12-26',5,0,0,0),(4,'2026-12-27',1,0,0,0),(4,'2026-12-28',1,0,0,0),(4,'2026-12-29',1,0,0,0),(5,'2026-12-26',5,0,0,0),(5,'2026-12-27',2,0,0,0),(5,'2026-12-28',1,0,0,0),(5,'2026-12-29',1,0,0,0),(6,'2026-10-18',1,0,0,0),(6,'2026-12-26',5,0,0,0),(6,'2026-12-27',1,0,0,0),(6,'2026-12-28',1,0,0,0),(6,'2026-12-29',1,0,0,0),(7,'2026-11-10',1,0,0,0),(7,'2026-12-26',5,0,0,0),(7,'2026-12-27',1,0,0,0),(7,'2026-12-28',1,0,0,0),(7,'2026-12-29',1,0,0,0),(8,'2026-10-18',2,0,0,0),(8,'2026-10-19',4,0,0,0),(8,'2026-12-26',5,0,0,0),(8,'2026-12-27',2,0,0,0),(8,'2026-12-28',1,0,0,0),(8,'2026-12-29',1,0,0,0),(9,'2026-10-18',1,0,0,0),(9,'2026-12-26',5,0,0,0),(9,'2026-12-27',1,0,0,0),(9,'2026-12-28',1,0,0,0),(9,'2026-12-29',1,0,0,0),(10,'2026-10-17',18,0,0,0),(10,'2026-10-19',5,1,1,1),(10,'2026-12-26',5,0,0,0),(10,'2026-12-27',2,0,0,0),(10,'2026-12-28',1,0,0,0),(10,'2026-12-29',1,0,0,0),(11,'2026-10-19',4,0,0,0),(11,'2026-12-26',5,0,0,0),(11,'2026-12-27',2,0,0,0),(11,'2026-12-28',1,0,0,0),(11,'2026-12-29',1,0,0,0),(12,'2026-10-17',1,0,1,0),(12,'2026-10-19',3,0,0,0),(12,'2026-11-04',1,0,0,0),(12,'2026-12-26',5,0,0,0),(12,'2026-12-27',1,0,0,0),(12,'2026-12-28',1,0,0,0),(12,'2026-12-29',1,0,0,0),(13,'2026-10-17',1,0,0,0),(13,'2026-10-18',2,1,1,0),(13,'2026-10-19',4,0,0,0),(13,'2026-12-26',5,0,0,0),(13,'2026-12-27',1,0,0,0),(13,'2026-12-28',1,0,0,0),(13,'2026-12-29',1,0,0,0),(14,'2026-10-19',1,0,0,0),(14,'2026-11-11',3,0,0,0),(14,'2026-12-26',5,0,0,0),(14,'2026-12-27',2,0,0,0),(14,'2026-12-28',1,0,0,0),(14,'2026-12-29',1,0,0,0),(15,'2026-10-19',3,0,0,0),(15,'2026-11-10',1,0,0,0),(15,'2026-12-26',5,0,0,0),(15,'2026-12-27',2,0,0,0),(15,'2026-12-28',1,0,0,0),(15,'2026-12-29',1,0,0,0),(16,'2026-10-17',1,0,0,0),(16,'2026-11-13',3,0,0,0),(16,'2026-12-26',5,0,0,0),(16,'2026-12-27',2,0,0,0),(16,'2026-12-28',1,0,0,0),(16,'2026-12-29',1,0,0,0),(17,'2026-10-17',2,0,0,0),(17,'2026-10-18',1,0,0,0),(17,'2026-10-19',2,0,0,0),(17,'2026-10-22',1,0,0,0),(17,'2026-12-26',5,0,0,0),(17,'2026-12-27',2,0,0,0),(17,'2026-12-28',1,0,0,0),(17,'2026-12-29',1,0,0,0),(18,'2026-10-18',1,0,0,0),(18,'2026-12-26',5,0,0,0),(18,'2026-12-27',2,0,0,0),(18,'2026-12-28',1,0,0,0),(18,'2026-12-29',1,0,0,0),(19,'2026-12-26',5,0,0,0),(19,'2026-12-27',3,0,0,0),(19,'2026-12-28',1,0,0,0),(19,'2026-12-29',1,0,0,0),(20,'2026-10-17',1,0,0,0),(20,'2026-10-19',2,0,0,0),(20,'2026-12-26',5,0,0,0),(20,'2026-12-27',2,0,0,0),(20,'2026-12-28',1,0,0,0),(20,'2026-12-29',1,0,0,0),(21,'2026-10-19',2,0,0,0),(21,'2026-11-06',4,0,0,0),(21,'2026-11-10',2,0,0,0),(21,'2026-11-11',1,0,0,0),(21,'2026-11-13',1,0,0,0),(21,'2026-12-26',6,0,0,0),(21,'2026-12-27',2,0,0,0),(21,'2026-12-28',1,0,0,0),(21,'2026-12-29',1,0,0,0),(22,'2026-12-26',5,0,0,0),(22,'2026-12-27',2,0,0,0),(22,'2026-12-28',1,0,0,0),(22,'2026-12-29',1,0,0,0);
/*!40000 ALTER TABLE `listing_stats_daily` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `listings`
--

DROP TABLE IF EXISTS `listings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `listings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `ref_code` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `category_id` smallint unsigned NOT NULL,
  `family` enum('residential','commercial','land','short_stay','service') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `deal_type` enum('sale','rent','short_stay','service') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_official` tinyint(1) NOT NULL DEFAULT '0',
  `title` varchar(140) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(170) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description_html` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description_text` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `country_id` smallint unsigned NOT NULL,
  `location_id` int unsigned NOT NULL,
  `region_id` int unsigned DEFAULT NULL,
  `address` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estate` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `price` decimal(14,2) DEFAULT NULL,
  `currency_code` char(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'KES',
  `price_unit` enum('entire','sqft','sqm','acre','hectare','plot','hour','day','job','visit','sqm_service','unit') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'entire',
  `billing_period` enum('once','hour','night','day','week','month','quarter','half_year','year') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'once',
  `is_negotiable` tinyint(1) NOT NULL DEFAULT '0',
  `reservation_fee` decimal(14,2) DEFAULT NULL,
  `has_service_charge` tinyint(1) NOT NULL DEFAULT '0',
  `service_charge_amount` decimal(14,2) DEFAULT NULL,
  `service_charge_period` enum('month','quarter','year') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `service_charge_notes` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `listed_by` enum('owner','agent','developer','company','individual') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'owner',
  `youtube_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `youtube_video_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cover_media_id` bigint unsigned DEFAULT NULL,
  `status` enum('draft','pending','active','rejected','closed','expired','sold') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `close_reason` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_premium` tinyint(1) NOT NULL DEFAULT '0',
  `premium_until` datetime DEFAULT NULL,
  `popularity_score` decimal(10,4) NOT NULL DEFAULT '0.0000',
  `views_count` int unsigned NOT NULL DEFAULT '0',
  `favourites_count` int unsigned NOT NULL DEFAULT '0',
  `chats_count` int unsigned NOT NULL DEFAULT '0',
  `phone_reveals_count` int unsigned NOT NULL DEFAULT '0',
  `pms_property_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `pms_unit_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `submitted_at` datetime DEFAULT NULL,
  `published_at` datetime DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL,
  `closed_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uuid` (`uuid`),
  UNIQUE KEY `ref_code` (`ref_code`),
  KEY `idx_l_browse` (`status`,`family`,`deal_type`,`published_at`),
  KEY `idx_l_cat` (`status`,`category_id`,`published_at`),
  KEY `idx_l_loc` (`status`,`region_id`,`location_id`),
  KEY `idx_l_price` (`status`,`price`),
  KEY `idx_l_user` (`user_id`,`status`),
  KEY `idx_l_official` (`is_official`,`status`),
  KEY `idx_l_premium` (`is_premium`,`status`,`popularity_score`),
  KEY `idx_l_pms` (`pms_unit_id`),
  KEY `fk_l_cat` (`category_id`),
  KEY `fk_l_country` (`country_id`),
  KEY `fk_l_loc` (`location_id`),
  KEY `fk_l_region` (`region_id`),
  FULLTEXT KEY `ft_listing` (`title`,`description_text`,`estate`,`address`),
  CONSTRAINT `fk_l_cat` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  CONSTRAINT `fk_l_country` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`),
  CONSTRAINT `fk_l_loc` FOREIGN KEY (`location_id`) REFERENCES `locations` (`id`),
  CONSTRAINT `fk_l_region` FOREIGN KEY (`region_id`) REFERENCES `locations` (`id`),
  CONSTRAINT `fk_l_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `listings`
--

LOCK TABLES `listings` WRITE;
/*!40000 ALTER TABLE `listings` DISABLE KEYS */;
INSERT INTO `listings` VALUES (1,'63e30ace-0caf-4f27-aeac-a103291bb413','VK-G3YLTF',3,2,'residential','sale',0,'4 Bedroom Maisonette with DSQ in Runda Gardens','4-bedroom-maisonette-with-dsq-in-runda-gardens','<p>Elegant <strong>4 bedroom maisonette</strong> on a quarter-acre in a quiet gated community in Runda.</p><p>All bedrooms en suite, a spacious lounge opening to a manicured garden, fitted kitchen with pantry, and a detached DSQ.</p><p>Ready title deed. Viewing by appointment.</p>','Elegant 4 bedroom maisonette on a quarter-acre in a quiet gated community in Runda.\nAll bedrooms en suite, a spacious lounge opening to a manicured garden, fitted kitchen with pantry, and a detached DSQ.\nReady title deed. Viewing by appointment.',1,518,511,'Off Kiambu Road','Runda Gardens',NULL,NULL,68500000.00,'KES','entire','once',0,NULL,1,15000.00,'month','Security, garbage collection and common-area maintenance','owner','https://youtu.be/XK_69FgKkL0','XK_69FgKkL0',121,'active',NULL,1,NULL,0.0000,1213,31,0,0,NULL,NULL,'2026-10-17 21:06:11','2026-09-29 06:22:51','2026-12-16 22:05:17',NULL,'2026-09-29 20:22:51','2026-12-29 00:48:57',NULL),(2,'6cf96f4d-182d-47db-b624-082b8467bc7a','VK-2BFRKW',4,2,'residential','sale',0,'Modern 2 Bedroom Apartment in Kilimani with Gym & Pool','modern-2-bedroom-apartment-in-kilimani-with-gym-pool','<p>Brand-new 2 bedroom apartment, master en suite, open-plan kitchen and a large balcony with city views.</p><p>Amenities: rooftop pool, gym, high-speed lifts, backup generator and 24-hour security.</p>','Brand-new 2 bedroom apartment, master en suite, open-plan kitchen and a large balcony with city views.\nAmenities: rooftop pool, gym, high-speed lifts, backup generator and 24-hour security.',1,527,511,NULL,'Lenana Road',NULL,NULL,14200000.00,'KES','entire','once',0,NULL,1,9000.00,'month',NULL,'owner','https://youtu.be/dtFA6U0aE8c','dtFA6U0aE8c',139,'active',NULL,0,NULL,0.0000,950,24,1,0,NULL,NULL,'2026-10-17 21:24:06','2026-10-15 08:22:52','2026-12-16 22:05:21',NULL,'2026-10-15 20:22:52','2026-12-29 00:48:57',NULL),(3,'36fec1a5-ba14-4eab-b78d-a3f1a56cefb0','VK-EC9NBF',5,3,'residential','rent',0,'Spacious Bedsitter to Let in Ruaka near Two Rivers','spacious-bedsitter-to-let-in-ruaka-near-two-rivers','<p>Clean, well-lit bedsitter with separate kitchenette and tiled floors. Instant shower, water 24/7 and prepaid tokens.</p><p>5 minutes to Ruaka town and Two Rivers Mall.</p>','Clean, well-lit bedsitter with separate kitchenette and tiled floors. Instant shower, water 24/7 and prepaid tokens.\n5 minutes to Ruaka town and Two Rivers Mall.',1,239,208,NULL,NULL,NULL,NULL,13500.00,'KES','entire','month',0,NULL,0,NULL,NULL,NULL,'owner','https://youtu.be/IYyTxXkwme8','IYyTxXkwme8',169,'active',NULL,0,NULL,0.0000,422,10,0,0,NULL,NULL,'2026-10-17 21:43:29','2026-10-17 04:22:52','2026-12-16 22:05:34',NULL,'2026-10-17 20:22:52','2026-12-29 00:48:57',NULL),(4,'a92584c5-f839-4f20-96bd-6da9c359ad60','VK-UWZCZS',6,3,'residential','rent',0,'3 Bedroom Bungalow for Rent in Milimani, Kisumu','3-bedroom-bungalow-for-rent-in-milimani-kisumu','<p>Charming 3 bedroom bungalow on a leafy compound with lake breeze. Master en suite, own compound and secure parking for 2 cars.</p>','Charming 3 bedroom bungalow on a leafy compound with lake breeze. Master en suite, own compound and secure parking for 2 cars.',1,470,458,NULL,NULL,NULL,NULL,65000.00,'KES','entire','month',0,NULL,0,NULL,NULL,NULL,'owner',NULL,NULL,193,'active',NULL,0,NULL,0.0000,269,6,0,0,NULL,NULL,'2026-10-17 21:57:45','2026-10-12 18:22:53','2026-12-16 22:05:36',NULL,'2026-10-12 20:22:53','2026-12-29 00:48:58',NULL),(5,'16e1889b-2b5d-4e3a-b642-742bb8de3c8d','VK-XMGXRQ',4,6,'commercial','rent',0,'Grade A Office Space to Let in Westlands — 2,400 sq ft','grade-a-office-space-to-let-in-westlands-2-400-sq-ft','<p>Fitted Grade A office floor with boardroom, reception and server room. Backup generator, high-speed lifts and ample parking (1:400 ft²).</p>','Fitted Grade A office floor with boardroom, reception and server room. Backup generator, high-speed lifts and ample parking (1:400 ft²).',1,513,511,NULL,'Woodvale Grove',NULL,NULL,130.00,'KES','sqft','month',0,NULL,1,35.00,'month','KSh 35 per ft² per month','owner','https://youtu.be/jcvI-MAWc2U','jcvI-MAWc2U',157,'active',NULL,0,NULL,0.0000,389,9,0,0,NULL,NULL,'2026-10-17 21:37:33','2026-10-02 06:22:53','2026-12-16 22:05:32',NULL,'2026-10-02 20:22:53','2026-12-29 00:48:57',NULL),(6,'ef66b7fd-0fc7-456f-b523-2e169d1836b0','VK-XJJRWU',6,5,'commercial','sale',0,'10,000 sq ft Godown for Sale on Mombasa Road','10-000-sq-ft-godown-for-sale-on-mombasa-road','<p>Steel-frame godown on 1/2 acre with 3 roller-shutter doors, 9m eaves height, office block and three-phase power. Trucks access from Mombasa Road.</p>','Steel-frame godown on 1/2 acre with 3 roller-shutter doors, 9m eaves height, office block and three-phase power. Trucks access from Mombasa Road.',1,153,140,NULL,NULL,NULL,NULL,95000000.00,'KES','entire','once',0,NULL,0,NULL,NULL,NULL,'owner',NULL,NULL,187,'active',NULL,0,NULL,0.0000,199,4,0,0,NULL,NULL,'2026-10-17 21:56:22','2026-10-11 11:22:54','2026-12-16 22:05:36',NULL,'2026-10-11 20:22:54','2026-12-29 00:48:58',NULL),(7,'f21531ab-06e3-404e-8957-cf0b82ffe3b3','VK-DYQEBL',3,6,'commercial','rent',0,'Ground-floor Shop to Let on Moi Avenue, Nairobi CBD','ground-floor-shop-to-let-on-moi-avenue-nairobi-cbd','<p>Prime street-facing shop with glass frontage and heavy foot traffic. Ideal for retail, pharmacy or mobile-money agency.</p>','Prime street-facing shop with glass frontage and heavy foot traffic. Ideal for retail, pharmacy or mobile-money agency.',1,619,511,NULL,NULL,NULL,NULL,85000.00,'KES','entire','month',0,NULL,0,NULL,NULL,NULL,'owner',NULL,NULL,133,'active',NULL,0,NULL,0.0000,309,7,0,0,NULL,NULL,'2026-10-17 21:15:19','2026-10-01 09:22:54','2026-12-16 22:05:20',NULL,'2026-10-01 20:22:54','2026-12-29 00:48:58',NULL),(8,'22f12fd3-9c1d-4dbb-aad7-862ef0fa7ee0','VK-JKTDHA',5,8,'land','sale',0,'1/8 Acre Plots in Kitengela — Ready Title Deeds','1-8-acre-plots-in-kitengela-ready-title-deeds','<p>Serviced 50×100 plots, 1.5km off Namanga Road. Water and electricity on site, murram roads and perimeter fence.</p><p>Pay in 12 months with 30% deposit. Free site visits every Saturday.</p>','Serviced 50×100 plots, 1.5km off Namanga Road. Water and electricity on site, murram roads and perimeter fence.\nPay in 12 months with 30% deposit. Free site visits every Saturday.',1,385,373,NULL,NULL,NULL,NULL,1250000.00,'KES','plot','once',0,NULL,0,NULL,NULL,NULL,'owner','https://youtu.be/puODEhLhYe8','puODEhLhYe8',163,'active',NULL,0,NULL,0.0000,735,18,0,0,NULL,NULL,'2026-10-17 21:41:37','2026-10-14 00:22:55','2026-12-16 22:05:33',NULL,'2026-10-14 20:22:55','2026-12-29 00:48:57',NULL),(9,'dcb2a42a-bae8-426c-b039-5846ef60850c','VK-72APCF',6,9,'land','rent',0,'5 Acres Agricultural Land for Lease in Naivasha','5-acres-agricultural-land-for-lease-in-naivasha','<p>Fertile, flat land with a borehole and irrigation lines. Suitable for horticulture. Minimum lease 3 years.</p>','Fertile, flat land with a borehole and irrigation lines. Suitable for horticulture. Minimum lease 3 years.',1,337,331,NULL,NULL,NULL,NULL,40000.00,'KES','acre','year',0,NULL,0,NULL,NULL,NULL,'owner',NULL,NULL,181,'active',NULL,0,NULL,0.0000,129,3,0,0,NULL,NULL,'2026-10-17 21:53:02','2026-10-13 14:22:55','2026-12-16 22:05:35',NULL,'2026-10-13 20:22:55','2026-12-29 00:48:58',NULL),(10,'f62faef3-8505-4147-bb3d-277db6e37e81','VK-PPP7NM',3,10,'short_stay','short_stay',0,'Beachfront 3BR Villa in Diani with Private Pool','beachfront-3br-villa-in-diani-with-private-pool','<p>Wake up to the Indian Ocean. Private pool, chef on request, Wi-Fi and daily housekeeping. 3 minutes walk to the beach.</p>','Wake up to the Indian Ocean. Private pool, chef on request, Wi-Fi and daily housekeeping. 3 minutes walk to the beach.',1,35,33,NULL,NULL,NULL,NULL,28000.00,'KES','entire','night',0,NULL,0,NULL,NULL,NULL,'owner','https://youtu.be/mrsmzuBUyrs','mrsmzuBUyrs',127,'active',NULL,1,NULL,0.0000,874,22,1,1,NULL,NULL,'2026-10-17 21:12:12','2026-10-13 01:22:56','2026-12-16 22:05:18',NULL,'2026-10-13 20:22:56','2026-12-29 00:48:57',NULL),(11,'5e4b41e1-c7ad-4b67-9b93-723f5264be1e','VK-WCAJFQ',4,10,'short_stay','short_stay',0,'Cosy 1BR Airbnb in Kilimani — Netflix & Fast Wi-Fi','cosy-1br-airbnb-in-kilimani-netflix-fast-wi-fi','<p>Stylish one-bedroom with workspace, self check-in and rooftop views. Near Yaya Centre.</p>','Stylish one-bedroom with workspace, self check-in and rooftop views. Near Yaya Centre.',1,527,511,NULL,NULL,NULL,NULL,6500.00,'KES','entire','night',0,NULL,0,NULL,NULL,NULL,'owner','https://youtu.be/ahpgNzBt1Is','ahpgNzBt1Is',151,'active',NULL,1,'2026-12-12 21:44:07',0.0000,553,13,0,0,NULL,NULL,'2026-10-17 21:35:03','2026-10-09 02:22:56','2026-12-16 22:05:30',NULL,'2026-10-09 20:22:56','2026-12-29 00:48:57',NULL),(12,'8144303a-7a10-42db-8b4a-e50322906690','VK-8NX4KN',7,16,'service','service',0,'Licensed Plumber — Leaks, Installations & Borehole Pumps','licensed-plumber-leaks-installations-borehole-pumps','<p>Fast, tidy and guaranteed plumbing for homes and offices: leak repairs, new installations, water heaters, pumps and tanks.</p><p>Same-day response across Nairobi and Kiambu.</p>','Fast, tidy and guaranteed plumbing for homes and offices: leak repairs, new installations, water heaters, pumps and tanks.\nSame-day response across Nairobi and Kiambu.',1,511,511,NULL,NULL,NULL,NULL,1500.00,'KES','visit','once',0,NULL,0,NULL,NULL,NULL,'company',NULL,NULL,199,'active',NULL,0,NULL,0.0000,343,8,1,0,NULL,NULL,'2026-10-17 22:00:45','2026-10-08 18:22:57','2026-12-16 22:05:37',NULL,'2026-10-08 20:22:57','2026-12-29 00:48:58',NULL),(13,'5b1f844c-5900-43aa-95cf-78df90e1716a','VK-5J2R27',7,31,'service','service',0,'Professional Movers — Homes & Offices, Fully Insured','professional-movers-homes-offices-fully-insured','<p>Packing, wrapping, transport and unpacking with a trained crew. Fully insured moves within Nairobi and upcountry.</p>','Packing, wrapping, transport and unpacking with a trained crew. Fully insured moves within Nairobi and upcountry.',1,511,511,NULL,NULL,NULL,NULL,NULL,'KES','job','once',0,NULL,0,NULL,NULL,NULL,'company',NULL,NULL,205,'active',NULL,0,NULL,0.0000,225,5,1,1,NULL,NULL,'2026-10-17 22:03:51','2026-10-13 15:22:57','2026-12-16 22:05:39',NULL,'2026-10-13 20:22:57','2026-12-29 00:48:58',NULL),(14,'80d7bed7-ab81-4a87-a7fa-5a85a6702b0a','VK-7GHJ7J',5,2,'residential','sale',0,'3 Bedroom Townhouse for Sale in Syokimau','3-bedroom-townhouse-for-sale-in-syokimau','<p>Lovely townhouse in a gated community near the SGR terminus. Master en suite, gym and children\'s play area.</p>','Lovely townhouse in a gated community near the SGR terminus. Master en suite, gym and children\'s play area.',1,152,140,NULL,NULL,NULL,NULL,11800000.00,'KES','entire','once',0,NULL,0,NULL,NULL,NULL,'owner',NULL,NULL,175,'active',NULL,0,NULL,0.0000,13,0,0,0,NULL,NULL,'2026-10-17 21:45:27','2026-10-17 22:05:16','2026-12-16 22:05:16',NULL,'2026-10-02 20:22:58','2026-12-29 00:48:57',NULL),(15,'6559eeb0-5eb4-4adb-aebe-cf3dec68fa8d','VK-DK5CBW',4,6,'commercial','rent',0,'Co-working Desks Available in Upper Hill','co-working-desks-available-in-upper-hill','<p>Hot desks and dedicated desks with fibre internet, coffee and meeting rooms. Flexible monthly plans.</p>','Hot desks and dedicated desks with fibre internet, coffee and meeting rooms. Flexible monthly plans.',1,620,511,NULL,NULL,NULL,NULL,12000.00,'KES','entire','month',0,NULL,0,NULL,NULL,NULL,'owner','https://youtu.be/H7MYbEXupkY','H7MYbEXupkY',145,'active',NULL,1,'2026-12-12 21:43:57',0.0000,13,0,0,0,NULL,NULL,'2026-10-17 21:31:19','2026-10-17 22:05:15','2026-12-16 22:05:15',NULL,'2026-10-14 20:22:58','2026-12-29 00:48:57',NULL),(16,'9fc0fe54-1d68-439f-88ab-979c54a11488','VK-YFJ3ED',1,2,'residential','sale',1,'Karen Ridge Villas — 5 Bedroom Smart Home','karen-ridge-villas-5-bedroom-smart-home','<p>Managed by <strong>Vikao</strong>. A contemporary 5 bedroom villa on 1/2 acre with smart-home automation, solar backup, heated pool and landscaped gardens.</p><p>Reserve online to lock in this unit. Your reservation fee is deducted from the final price.</p>','Managed by Vikao. A contemporary 5 bedroom villa on 1/2 acre with smart-home automation, solar backup, heated pool and landscaped gardens.\nReserve online to lock in this unit. Your reservation fee is deducted from the final price.',1,541,511,NULL,'Karen Ridge',NULL,NULL,125000000.00,'KES','entire','once',0,250000.00,0,NULL,NULL,NULL,'developer','https://youtu.be/9ibFnyEobo4','9ibFnyEobo4',229,'active',NULL,1,NULL,0.0000,1959,0,0,0,'PMS-PROP-0012','KR-V05','2026-10-17 22:20:12','2026-10-14 20:22:59',NULL,NULL,'2026-10-17 20:22:58','2026-12-29 00:48:57',NULL),(17,'5b95657c-b185-4aa0-be74-7cd101717ed8','VK-7E8HX8',1,3,'residential','rent',1,'The Vikao Residences Kileleshwa — 3BR Units','the-vikao-residences-kileleshwa-3br-units','<p>Fully serviced 3 bedroom apartments with DSQ, managed by Vikao. Gym, pool, kids\' area, backup power and 24/7 concierge.</p>','Fully serviced 3 bedroom apartments with DSQ, managed by Vikao. Gym, pool, kids\' area, backup power and 24/7 concierge.',1,528,511,NULL,NULL,NULL,NULL,180000.00,'KES','entire','month',0,20000.00,1,18000.00,'month',NULL,'company','https://youtu.be/ems4CiONOY8','ems4CiONOY8',217,'active',NULL,1,NULL,0.0000,2264,0,0,0,'PMS-PROP-0007','VRK-7B','2026-10-17 22:16:00','2026-10-16 20:22:59',NULL,NULL,'2026-10-17 20:22:59','2026-12-29 00:48:56',NULL),(18,'feca8c8b-3099-4de6-8f7c-d729ae3a2c6b','VK-Z8QUUP',1,8,'land','sale',1,'Vikao Gardens Kitengela — Serviced 50×100 Plots','vikao-gardens-kitengela-serviced-50x100-plots','<p>Gated, serviced plots with cabro roads, water and power. Individual title deeds. Reserve a plot today and pick your preferred position at site visit.</p>','Gated, serviced plots with cabro roads, water and power. Individual title deeds. Reserve a plot today and pick your preferred position at site visit.',1,385,373,NULL,NULL,NULL,NULL,1650000.00,'KES','plot','once',0,50000.00,0,NULL,NULL,NULL,'company',NULL,NULL,223,'active',NULL,1,NULL,0.0000,2107,0,0,0,'PMS-PROP-0021','VGK-PLOTS','2026-10-17 22:17:58','2026-10-14 20:23:00',NULL,NULL,'2026-10-17 20:22:59','2026-12-29 00:48:56',NULL),(19,'793f07b0-cffa-4d0e-a905-1eb470b25e49','VK-WCD9LH',1,6,'commercial','rent',1,'Vikao Business Park Upper Hill — Office Suites','vikao-business-park-upper-hill-office-suites','<p>Plug-and-play office suites from 1,200 ft² in a green-certified tower. Raised floors, fibre, backup power and 1:300 parking.</p>','Plug-and-play office suites from 1,200 ft² in a green-certified tower. Raised floors, fibre, backup power and 1:300 parking.',1,620,511,NULL,NULL,NULL,NULL,140.00,'KES','sqft','month',0,30000.00,1,30.00,'month','KSh 30 / ft² / month','company','https://youtu.be/u1Q4kDwIhkw','u1Q4kDwIhkw',211,'active',NULL,1,NULL,0.0000,1402,0,0,0,'PMS-PROP-0030','VBP-11A','2026-10-17 22:13:26','2026-10-16 20:23:00',NULL,NULL,'2026-10-17 20:23:00','2026-12-29 00:48:56',NULL),(20,'2b6ca1fd-ba57-4e1a-b688-1c188b0081d3','VK-N6T7WM',8,3,'residential','rent',0,'Spacious 2 Bedroom Ruiru','spacious-2-bedroom-ruiru','<p>This is my first ad...I do not know what to say but I hope it all works out</p>','This is my first ad...I do not know what to say but I hope it all works out',1,228,208,'Fourways Junction','Mugutha Estate',NULL,NULL,21000.00,'KES','entire','month',1,NULL,0,NULL,NULL,NULL,'owner','https://youtu.be/bxdKp9Cr-l0','bxdKp9Cr-l0',115,'active',NULL,0,NULL,0.0000,12,0,0,0,NULL,NULL,'2026-10-17 20:49:40','2026-10-17 20:54:30','2026-12-16 20:54:30',NULL,'2026-10-17 20:49:40','2026-12-29 00:48:57',NULL),(21,'64311ea1-52b3-48f6-b9d6-3be3666f3545','VK-B9QK3P',1,2,'residential','sale',1,'5 bedroom Bungalow sitting on 3 acres , fronts tarmac +water tank.  Fully serviced @Mweiga','5-bedroom-bungalow-sitting-on-3-acres-fronts-tarmac-water-tank-fully-serviced-mweiga','<p>Selling this 5 bedroom Bungalow sitting on 3 acres , fronts tarmac +water tank.&nbsp;</p><p>Fully serviced @Mweiga</p><p><br></p><p>Kshs 18.5m&nbsp;whole</p>','Selling this 5 bedroom Bungalow sitting on 3 acres , fronts tarmac +water tank. \nFully serviced @Mweiga\n\nKshs 18.5m whole',1,180,178,NULL,NULL,NULL,NULL,18500000.00,'KES','entire','once',1,185000.00,0,NULL,NULL,NULL,'agent',NULL,NULL,235,'active',NULL,1,NULL,0.0000,20,0,0,0,NULL,NULL,'2026-10-19 17:46:14','2026-10-19 17:46:16',NULL,NULL,'2026-10-19 17:46:14','2026-12-29 00:48:56',NULL),(22,'ac8ce56c-cfc0-472c-89f8-006c83b9f7d3','VK-EYBSXD',4,3,'residential','rent',0,'Beutiful 3 Bedroom in Thome','beutiful-3-bedroom-in-thome','<p>skajdnjasndioa; iojdaosjd opasjdpo. oasjdosajdoi oijsaoidsaiodj ijsdo jas</p>','skajdnjasndioa; iojdaosjd opasjdpo. oasjdosajdoi oijsaoidsaiodj ijsdo jas',1,561,511,'Thome 5th street','Thome Park',NULL,NULL,85000.00,'KES','entire','month',1,NULL,0,NULL,NULL,NULL,'owner',NULL,NULL,243,'active',NULL,0,NULL,0.0000,9,0,0,0,NULL,NULL,'2026-10-19 21:51:11','2026-10-19 21:57:37','2026-12-18 21:57:37',NULL,'2026-10-19 21:51:11','2026-12-29 00:48:57',NULL);
/*!40000 ALTER TABLE `listings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `locations`
--

DROP TABLE IF EXISTS `locations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `locations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `country_id` smallint unsigned NOT NULL,
  `parent_id` int unsigned DEFAULT NULL,
  `level` tinyint unsigned NOT NULL,
  `name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `full_name` varchar(400) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `is_popular` tinyint(1) NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_loc_slug` (`country_id`,`slug`),
  KEY `idx_loc_parent` (`parent_id`),
  KEY `idx_loc_level` (`country_id`,`level`),
  FULLTEXT KEY `ft_loc_name` (`name`,`full_name`),
  CONSTRAINT `fk_loc_country` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`),
  CONSTRAINT `fk_loc_parent` FOREIGN KEY (`parent_id`) REFERENCES `locations` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=629 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `locations`
--

LOCK TABLES `locations` WRITE;
/*!40000 ALTER TABLE `locations` DISABLE KEYS */;
INSERT INTO `locations` VALUES (1,1,NULL,1,'Mombasa','mombasa','Mombasa','001',NULL,NULL,1,1),(2,1,1,2,'Changamwe','changamwe','Changamwe, Mombasa',NULL,NULL,NULL,0,1),(3,1,2,3,'Changamwe','changamwe-2','Changamwe, Changamwe, Mombasa',NULL,NULL,NULL,0,1),(4,1,2,3,'Port Reitz','port-reitz','Port Reitz, Changamwe, Mombasa',NULL,NULL,NULL,0,1),(5,1,2,3,'Chaani','chaani','Chaani, Changamwe, Mombasa',NULL,NULL,NULL,0,1),(6,1,1,2,'Jomvu','jomvu','Jomvu, Mombasa',NULL,NULL,NULL,0,1),(7,1,6,3,'Miritini','miritini','Miritini, Jomvu, Mombasa',NULL,NULL,NULL,0,1),(8,1,6,3,'Mikindani','mikindani','Mikindani, Jomvu, Mombasa',NULL,NULL,NULL,0,1),(9,1,6,3,'Jomvu Kuu','jomvu-kuu','Jomvu Kuu, Jomvu, Mombasa',NULL,NULL,NULL,0,1),(10,1,1,2,'Kisauni','kisauni','Kisauni, Mombasa',NULL,NULL,NULL,0,1),(11,1,10,3,'Bamburi','bamburi','Bamburi, Kisauni, Mombasa',NULL,NULL,NULL,0,1),(12,1,10,3,'Shanzu','shanzu','Shanzu, Kisauni, Mombasa',NULL,NULL,NULL,0,1),(13,1,10,3,'Mjambere','mjambere','Mjambere, Kisauni, Mombasa',NULL,NULL,NULL,0,1),(14,1,10,3,'Mwakirunge','mwakirunge','Mwakirunge, Kisauni, Mombasa',NULL,NULL,NULL,0,1),(15,1,10,3,'Utange','utange','Utange, Kisauni, Mombasa',NULL,NULL,NULL,0,1),(16,1,1,2,'Nyali','nyali','Nyali, Mombasa',NULL,NULL,NULL,0,1),(17,1,16,3,'Nyali','nyali-2','Nyali, Nyali, Mombasa',NULL,NULL,NULL,1,1),(18,1,16,3,'Kongowea','kongowea','Kongowea, Nyali, Mombasa',NULL,NULL,NULL,0,1),(19,1,16,3,'Frere Town','frere-town','Frere Town, Nyali, Mombasa',NULL,NULL,NULL,0,1),(20,1,16,3,'Ziwa la Ngombe','ziwa-la-ngombe','Ziwa la Ngombe, Nyali, Mombasa',NULL,NULL,NULL,0,1),(21,1,16,3,'Links Road','links-road','Links Road, Nyali, Mombasa',NULL,NULL,NULL,0,1),(22,1,1,2,'Likoni','likoni','Likoni, Mombasa',NULL,NULL,NULL,0,1),(23,1,22,3,'Likoni','likoni-2','Likoni, Likoni, Mombasa',NULL,NULL,NULL,0,1),(24,1,22,3,'Shika Adabu','shika-adabu','Shika Adabu, Likoni, Mombasa',NULL,NULL,NULL,0,1),(25,1,22,3,'Timbwani','timbwani','Timbwani, Likoni, Mombasa',NULL,NULL,NULL,0,1),(26,1,1,2,'Mvita','mvita','Mvita, Mombasa',NULL,NULL,NULL,0,1),(27,1,26,3,'Mombasa Island','mombasa-island','Mombasa Island, Mvita, Mombasa',NULL,NULL,NULL,0,1),(28,1,26,3,'Tudor','tudor','Tudor, Mvita, Mombasa',NULL,NULL,NULL,0,1),(29,1,26,3,'Old Town','old-town','Old Town, Mvita, Mombasa',NULL,NULL,NULL,0,1),(30,1,26,3,'Kizingo','kizingo','Kizingo, Mvita, Mombasa',NULL,NULL,NULL,0,1),(31,1,26,3,'Ganjoni','ganjoni','Ganjoni, Mvita, Mombasa',NULL,NULL,NULL,0,1),(32,1,26,3,'Tononoka','tononoka','Tononoka, Mvita, Mombasa',NULL,NULL,NULL,0,1),(33,1,NULL,1,'Kwale','kwale','Kwale','002',NULL,NULL,1,1),(34,1,33,2,'Msambweni','msambweni','Msambweni, Kwale',NULL,NULL,NULL,0,1),(35,1,34,3,'Diani','diani','Diani, Msambweni, Kwale',NULL,NULL,NULL,1,1),(36,1,34,3,'Ukunda','ukunda','Ukunda, Msambweni, Kwale',NULL,NULL,NULL,0,1),(37,1,34,3,'Galu','galu','Galu, Msambweni, Kwale',NULL,NULL,NULL,0,1),(38,1,34,3,'Msambweni Town','msambweni-town','Msambweni Town, Msambweni, Kwale',NULL,NULL,NULL,0,1),(39,1,33,2,'Lunga Lunga','lunga-lunga','Lunga Lunga, Kwale',NULL,NULL,NULL,0,1),(40,1,33,2,'Matuga','matuga','Matuga, Kwale',NULL,NULL,NULL,0,1),(41,1,33,2,'Kinango','kinango','Kinango, Kwale',NULL,NULL,NULL,0,1),(42,1,NULL,1,'Kilifi','kilifi','Kilifi','003',NULL,NULL,1,1),(43,1,42,2,'Kilifi North','kilifi-north','Kilifi North, Kilifi',NULL,NULL,NULL,0,1),(44,1,43,3,'Kilifi Town','kilifi-town','Kilifi Town, Kilifi North, Kilifi',NULL,NULL,NULL,0,1),(45,1,43,3,'Mnarani','mnarani','Mnarani, Kilifi North, Kilifi',NULL,NULL,NULL,0,1),(46,1,43,3,'Bofa','bofa','Bofa, Kilifi North, Kilifi',NULL,NULL,NULL,0,1),(47,1,42,2,'Kilifi South','kilifi-south','Kilifi South, Kilifi',NULL,NULL,NULL,0,1),(48,1,47,3,'Mtwapa','mtwapa','Mtwapa, Kilifi South, Kilifi',NULL,NULL,NULL,0,1),(49,1,47,3,'Kikambala','kikambala','Kikambala, Kilifi South, Kilifi',NULL,NULL,NULL,0,1),(50,1,47,3,'Shimo la Tewa','shimo-la-tewa','Shimo la Tewa, Kilifi South, Kilifi',NULL,NULL,NULL,0,1),(51,1,42,2,'Kaloleni','kaloleni','Kaloleni, Kilifi',NULL,NULL,NULL,0,1),(52,1,42,2,'Rabai','rabai','Rabai, Kilifi',NULL,NULL,NULL,0,1),(53,1,42,2,'Ganze','ganze','Ganze, Kilifi',NULL,NULL,NULL,0,1),(54,1,42,2,'Malindi','malindi','Malindi, Kilifi',NULL,NULL,NULL,0,1),(55,1,54,3,'Malindi Town','malindi-town','Malindi Town, Malindi, Kilifi',NULL,NULL,NULL,0,1),(56,1,54,3,'Watamu','watamu','Watamu, Malindi, Kilifi',NULL,NULL,NULL,0,1),(57,1,54,3,'Casuarina','casuarina','Casuarina, Malindi, Kilifi',NULL,NULL,NULL,0,1),(58,1,42,2,'Magarini','magarini','Magarini, Kilifi',NULL,NULL,NULL,0,1),(59,1,NULL,1,'Tana River','tana-river','Tana River','004',NULL,NULL,0,1),(60,1,59,2,'Garsen','garsen','Garsen, Tana River',NULL,NULL,NULL,0,1),(61,1,59,2,'Galole','galole','Galole, Tana River',NULL,NULL,NULL,0,1),(62,1,59,2,'Bura','bura','Bura, Tana River',NULL,NULL,NULL,0,1),(63,1,NULL,1,'Lamu','lamu','Lamu','005',NULL,NULL,0,1),(64,1,63,2,'Lamu East','lamu-east','Lamu East, Lamu',NULL,NULL,NULL,0,1),(65,1,63,2,'Lamu West','lamu-west','Lamu West, Lamu',NULL,NULL,NULL,0,1),(66,1,65,3,'Lamu Island','lamu-island','Lamu Island, Lamu West, Lamu',NULL,NULL,NULL,0,1),(67,1,65,3,'Shela','shela','Shela, Lamu West, Lamu',NULL,NULL,NULL,0,1),(68,1,65,3,'Mpeketoni','mpeketoni','Mpeketoni, Lamu West, Lamu',NULL,NULL,NULL,0,1),(69,1,NULL,1,'Taita Taveta','taita-taveta','Taita Taveta','006',NULL,NULL,0,1),(70,1,69,2,'Taveta','taveta','Taveta, Taita Taveta',NULL,NULL,NULL,0,1),(71,1,69,2,'Wundanyi','wundanyi','Wundanyi, Taita Taveta',NULL,NULL,NULL,0,1),(72,1,69,2,'Mwatate','mwatate','Mwatate, Taita Taveta',NULL,NULL,NULL,0,1),(73,1,69,2,'Voi','voi','Voi, Taita Taveta',NULL,NULL,NULL,0,1),(74,1,73,3,'Voi Town','voi-town','Voi Town, Voi, Taita Taveta',NULL,NULL,NULL,0,1),(75,1,73,3,'Mbololo','mbololo','Mbololo, Voi, Taita Taveta',NULL,NULL,NULL,0,1),(76,1,NULL,1,'Garissa','garissa','Garissa','007',NULL,NULL,0,1),(77,1,76,2,'Garissa Township','garissa-township','Garissa Township, Garissa',NULL,NULL,NULL,0,1),(78,1,76,2,'Balambala','balambala','Balambala, Garissa',NULL,NULL,NULL,0,1),(79,1,76,2,'Lagdera','lagdera','Lagdera, Garissa',NULL,NULL,NULL,0,1),(80,1,76,2,'Dadaab','dadaab','Dadaab, Garissa',NULL,NULL,NULL,0,1),(81,1,76,2,'Fafi','fafi','Fafi, Garissa',NULL,NULL,NULL,0,1),(82,1,76,2,'Ijara','ijara','Ijara, Garissa',NULL,NULL,NULL,0,1),(83,1,NULL,1,'Wajir','wajir','Wajir','008',NULL,NULL,0,1),(84,1,83,2,'Wajir North','wajir-north','Wajir North, Wajir',NULL,NULL,NULL,0,1),(85,1,83,2,'Wajir East','wajir-east','Wajir East, Wajir',NULL,NULL,NULL,0,1),(86,1,83,2,'Tarbaj','tarbaj','Tarbaj, Wajir',NULL,NULL,NULL,0,1),(87,1,83,2,'Wajir West','wajir-west','Wajir West, Wajir',NULL,NULL,NULL,0,1),(88,1,83,2,'Eldas','eldas','Eldas, Wajir',NULL,NULL,NULL,0,1),(89,1,83,2,'Wajir South','wajir-south','Wajir South, Wajir',NULL,NULL,NULL,0,1),(90,1,NULL,1,'Mandera','mandera','Mandera','009',NULL,NULL,0,1),(91,1,90,2,'Mandera West','mandera-west','Mandera West, Mandera',NULL,NULL,NULL,0,1),(92,1,90,2,'Banissa','banissa','Banissa, Mandera',NULL,NULL,NULL,0,1),(93,1,90,2,'Mandera North','mandera-north','Mandera North, Mandera',NULL,NULL,NULL,0,1),(94,1,90,2,'Mandera South','mandera-south','Mandera South, Mandera',NULL,NULL,NULL,0,1),(95,1,90,2,'Mandera East','mandera-east','Mandera East, Mandera',NULL,NULL,NULL,0,1),(96,1,90,2,'Lafey','lafey','Lafey, Mandera',NULL,NULL,NULL,0,1),(97,1,NULL,1,'Marsabit','marsabit','Marsabit','010',NULL,NULL,0,1),(98,1,97,2,'Moyale','moyale','Moyale, Marsabit',NULL,NULL,NULL,0,1),(99,1,97,2,'North Horr','north-horr','North Horr, Marsabit',NULL,NULL,NULL,0,1),(100,1,97,2,'Saku','saku','Saku, Marsabit',NULL,NULL,NULL,0,1),(101,1,97,2,'Laisamis','laisamis','Laisamis, Marsabit',NULL,NULL,NULL,0,1),(102,1,NULL,1,'Isiolo','isiolo','Isiolo','011',NULL,NULL,0,1),(103,1,102,2,'Isiolo North','isiolo-north','Isiolo North, Isiolo',NULL,NULL,NULL,0,1),(104,1,102,2,'Isiolo South','isiolo-south','Isiolo South, Isiolo',NULL,NULL,NULL,0,1),(105,1,NULL,1,'Meru','meru','Meru','012',NULL,NULL,0,1),(106,1,105,2,'Igembe South','igembe-south','Igembe South, Meru',NULL,NULL,NULL,0,1),(107,1,105,2,'Igembe Central','igembe-central','Igembe Central, Meru',NULL,NULL,NULL,0,1),(108,1,105,2,'Igembe North','igembe-north','Igembe North, Meru',NULL,NULL,NULL,0,1),(109,1,105,2,'Tigania West','tigania-west','Tigania West, Meru',NULL,NULL,NULL,0,1),(110,1,105,2,'Tigania East','tigania-east','Tigania East, Meru',NULL,NULL,NULL,0,1),(111,1,105,2,'North Imenti','north-imenti','North Imenti, Meru',NULL,NULL,NULL,0,1),(112,1,111,3,'Meru Town','meru-town','Meru Town, North Imenti, Meru',NULL,NULL,NULL,0,1),(113,1,111,3,'Makutano','makutano','Makutano, North Imenti, Meru',NULL,NULL,NULL,0,1),(114,1,111,3,'Kooje','kooje','Kooje, North Imenti, Meru',NULL,NULL,NULL,0,1),(115,1,105,2,'Buuri','buuri','Buuri, Meru',NULL,NULL,NULL,0,1),(116,1,105,2,'Central Imenti','central-imenti','Central Imenti, Meru',NULL,NULL,NULL,0,1),(117,1,105,2,'South Imenti','south-imenti','South Imenti, Meru',NULL,NULL,NULL,0,1),(118,1,NULL,1,'Tharaka-Nithi','tharaka-nithi','Tharaka-Nithi','013',NULL,NULL,0,1),(119,1,118,2,'Maara','maara','Maara, Tharaka-Nithi',NULL,NULL,NULL,0,1),(120,1,118,2,'Chuka/Igambang\'ombe','chuka-igambangombe','Chuka/Igambang\'ombe, Tharaka-Nithi',NULL,NULL,NULL,0,1),(121,1,118,2,'Tharaka','tharaka','Tharaka, Tharaka-Nithi',NULL,NULL,NULL,0,1),(122,1,NULL,1,'Embu','embu','Embu','014',NULL,NULL,0,1),(123,1,122,2,'Manyatta','manyatta','Manyatta, Embu',NULL,NULL,NULL,0,1),(124,1,123,3,'Embu Town','embu-town','Embu Town, Manyatta, Embu',NULL,NULL,NULL,0,1),(125,1,123,3,'Kangaru','kangaru','Kangaru, Manyatta, Embu',NULL,NULL,NULL,0,1),(126,1,122,2,'Runyenjes','runyenjes','Runyenjes, Embu',NULL,NULL,NULL,0,1),(127,1,122,2,'Mbeere South','mbeere-south','Mbeere South, Embu',NULL,NULL,NULL,0,1),(128,1,122,2,'Mbeere North','mbeere-north','Mbeere North, Embu',NULL,NULL,NULL,0,1),(129,1,NULL,1,'Kitui','kitui','Kitui','015',NULL,NULL,0,1),(130,1,129,2,'Mwingi North','mwingi-north','Mwingi North, Kitui',NULL,NULL,NULL,0,1),(131,1,129,2,'Mwingi West','mwingi-west','Mwingi West, Kitui',NULL,NULL,NULL,0,1),(132,1,129,2,'Mwingi Central','mwingi-central','Mwingi Central, Kitui',NULL,NULL,NULL,0,1),(133,1,129,2,'Kitui West','kitui-west','Kitui West, Kitui',NULL,NULL,NULL,0,1),(134,1,129,2,'Kitui Rural','kitui-rural','Kitui Rural, Kitui',NULL,NULL,NULL,0,1),(135,1,129,2,'Kitui Central','kitui-central','Kitui Central, Kitui',NULL,NULL,NULL,0,1),(136,1,135,3,'Kitui Town','kitui-town','Kitui Town, Kitui Central, Kitui',NULL,NULL,NULL,0,1),(137,1,135,3,'Kalundu','kalundu','Kalundu, Kitui Central, Kitui',NULL,NULL,NULL,0,1),(138,1,129,2,'Kitui East','kitui-east','Kitui East, Kitui',NULL,NULL,NULL,0,1),(139,1,129,2,'Kitui South','kitui-south','Kitui South, Kitui',NULL,NULL,NULL,0,1),(140,1,NULL,1,'Machakos','machakos','Machakos','016',NULL,NULL,1,1),(141,1,140,2,'Masinga','masinga','Masinga, Machakos',NULL,NULL,NULL,0,1),(142,1,140,2,'Yatta','yatta','Yatta, Machakos',NULL,NULL,NULL,0,1),(143,1,140,2,'Kangundo','kangundo','Kangundo, Machakos',NULL,NULL,NULL,0,1),(144,1,143,3,'Tala','tala','Tala, Kangundo, Machakos',NULL,NULL,NULL,0,1),(145,1,143,3,'Kangundo Town','kangundo-town','Kangundo Town, Kangundo, Machakos',NULL,NULL,NULL,0,1),(146,1,140,2,'Matungulu','matungulu','Matungulu, Machakos',NULL,NULL,NULL,0,1),(147,1,146,3,'Tala','tala-2','Tala, Matungulu, Machakos',NULL,NULL,NULL,0,1),(148,1,146,3,'Kangundo Road','kangundo-road','Kangundo Road, Matungulu, Machakos',NULL,NULL,NULL,0,1),(149,1,146,3,'Kyeleni','kyeleni','Kyeleni, Matungulu, Machakos',NULL,NULL,NULL,0,1),(150,1,140,2,'Kathiani','kathiani','Kathiani, Machakos',NULL,NULL,NULL,0,1),(151,1,140,2,'Mavoko','mavoko','Mavoko, Machakos',NULL,NULL,NULL,0,1),(152,1,151,3,'Syokimau','syokimau','Syokimau, Mavoko, Machakos',NULL,NULL,NULL,1,1),(153,1,151,3,'Athi River','athi-river','Athi River, Mavoko, Machakos',NULL,NULL,NULL,0,1),(154,1,151,3,'Mlolongo','mlolongo','Mlolongo, Mavoko, Machakos',NULL,NULL,NULL,0,1),(155,1,151,3,'Katani','katani','Katani, Mavoko, Machakos',NULL,NULL,NULL,0,1),(156,1,151,3,'Greatwall Gardens','greatwall-gardens','Greatwall Gardens, Mavoko, Machakos',NULL,NULL,NULL,0,1),(157,1,140,2,'Machakos Town','machakos-town','Machakos Town, Machakos',NULL,NULL,NULL,0,1),(158,1,157,3,'Machakos CBD','machakos-cbd','Machakos CBD, Machakos Town, Machakos',NULL,NULL,NULL,0,1),(159,1,157,3,'Mua Hills','mua-hills','Mua Hills, Machakos Town, Machakos',NULL,NULL,NULL,0,1),(160,1,157,3,'Kalama','kalama','Kalama, Machakos Town, Machakos',NULL,NULL,NULL,0,1),(161,1,140,2,'Mwala','mwala','Mwala, Machakos',NULL,NULL,NULL,0,1),(162,1,NULL,1,'Makueni','makueni','Makueni','017',NULL,NULL,0,1),(163,1,162,2,'Mbooni','mbooni','Mbooni, Makueni',NULL,NULL,NULL,0,1),(164,1,162,2,'Kilome','kilome','Kilome, Makueni',NULL,NULL,NULL,0,1),(165,1,162,2,'Kaiti','kaiti','Kaiti, Makueni',NULL,NULL,NULL,0,1),(166,1,165,3,'Kilala','kilala','Kilala, Kaiti, Makueni',NULL,NULL,NULL,0,1),(167,1,165,3,'Kee','kee','Kee, Kaiti, Makueni',NULL,NULL,NULL,0,1),(168,1,162,2,'Makueni','makueni-sub-county','Makueni, Makueni',NULL,NULL,NULL,0,1),(169,1,168,3,'Wote Town','wote-town','Wote Town, Makueni, Makueni',NULL,NULL,NULL,0,1),(170,1,162,2,'Kibwezi West','kibwezi-west','Kibwezi West, Makueni',NULL,NULL,NULL,0,1),(171,1,162,2,'Kibwezi East','kibwezi-east','Kibwezi East, Makueni',NULL,NULL,NULL,0,1),(172,1,NULL,1,'Nyandarua','nyandarua','Nyandarua','018',NULL,NULL,0,1),(173,1,172,2,'Kinangop','kinangop','Kinangop, Nyandarua',NULL,NULL,NULL,0,1),(174,1,172,2,'Kipipiri','kipipiri','Kipipiri, Nyandarua',NULL,NULL,NULL,0,1),(175,1,172,2,'Ol Kalou','ol-kalou','Ol Kalou, Nyandarua',NULL,NULL,NULL,0,1),(176,1,172,2,'Ol Joro Orok','ol-joro-orok','Ol Joro Orok, Nyandarua',NULL,NULL,NULL,0,1),(177,1,172,2,'Ndaragwa','ndaragwa','Ndaragwa, Nyandarua',NULL,NULL,NULL,0,1),(178,1,NULL,1,'Nyeri','nyeri','Nyeri','019',NULL,NULL,0,1),(179,1,178,2,'Tetu','tetu','Tetu, Nyeri',NULL,NULL,NULL,0,1),(180,1,178,2,'Kieni','kieni','Kieni, Nyeri',NULL,NULL,NULL,0,1),(181,1,178,2,'Mathira','mathira','Mathira, Nyeri',NULL,NULL,NULL,0,1),(182,1,178,2,'Othaya','othaya','Othaya, Nyeri',NULL,NULL,NULL,0,1),(183,1,178,2,'Mukurweini','mukurweini','Mukurweini, Nyeri',NULL,NULL,NULL,0,1),(184,1,178,2,'Nyeri Town','nyeri-town','Nyeri Town, Nyeri',NULL,NULL,NULL,0,1),(185,1,184,3,'Nyeri CBD','nyeri-cbd','Nyeri CBD, Nyeri Town, Nyeri',NULL,NULL,NULL,0,1),(186,1,184,3,'Ruring\'u','ruringu','Ruring\'u, Nyeri Town, Nyeri',NULL,NULL,NULL,0,1),(187,1,184,3,'Kamakwa','kamakwa','Kamakwa, Nyeri Town, Nyeri',NULL,NULL,NULL,0,1),(188,1,184,3,'Skuta','skuta','Skuta, Nyeri Town, Nyeri',NULL,NULL,NULL,0,1),(189,1,NULL,1,'Kirinyaga','kirinyaga','Kirinyaga','020',NULL,NULL,0,1),(190,1,189,2,'Mwea','mwea','Mwea, Kirinyaga',NULL,NULL,NULL,0,1),(191,1,190,3,'Wanguru','wanguru','Wanguru, Mwea, Kirinyaga',NULL,NULL,NULL,0,1),(192,1,190,3,'Ngurubani','ngurubani','Ngurubani, Mwea, Kirinyaga',NULL,NULL,NULL,0,1),(193,1,189,2,'Gichugu','gichugu','Gichugu, Kirinyaga',NULL,NULL,NULL,0,1),(194,1,189,2,'Ndia','ndia','Ndia, Kirinyaga',NULL,NULL,NULL,0,1),(195,1,189,2,'Kirinyaga Central','kirinyaga-central','Kirinyaga Central, Kirinyaga',NULL,NULL,NULL,0,1),(196,1,195,3,'Kerugoya','kerugoya','Kerugoya, Kirinyaga Central, Kirinyaga',NULL,NULL,NULL,0,1),(197,1,195,3,'Kutus','kutus','Kutus, Kirinyaga Central, Kirinyaga',NULL,NULL,NULL,0,1),(198,1,NULL,1,'Murang\'a','muranga','Murang\'a','021',NULL,NULL,0,1),(199,1,198,2,'Kangema','kangema','Kangema, Murang\'a',NULL,NULL,NULL,0,1),(200,1,198,2,'Mathioya','mathioya','Mathioya, Murang\'a',NULL,NULL,NULL,0,1),(201,1,198,2,'Kiharu','kiharu','Kiharu, Murang\'a',NULL,NULL,NULL,0,1),(202,1,201,3,'Murang\'a Town','muranga-town','Murang\'a Town, Kiharu, Murang\'a',NULL,NULL,NULL,0,1),(203,1,201,3,'Mukuyu','mukuyu','Mukuyu, Kiharu, Murang\'a',NULL,NULL,NULL,0,1),(204,1,198,2,'Kigumo','kigumo','Kigumo, Murang\'a',NULL,NULL,NULL,0,1),(205,1,198,2,'Maragwa','maragwa','Maragwa, Murang\'a',NULL,NULL,NULL,0,1),(206,1,198,2,'Kandara','kandara','Kandara, Murang\'a',NULL,NULL,NULL,0,1),(207,1,198,2,'Gatanga','gatanga','Gatanga, Murang\'a',NULL,NULL,NULL,0,1),(208,1,NULL,1,'Kiambu','kiambu','Kiambu','022',NULL,NULL,1,1),(209,1,208,2,'Gatundu South','gatundu-south','Gatundu South, Kiambu',NULL,NULL,NULL,0,1),(210,1,208,2,'Gatundu North','gatundu-north','Gatundu North, Kiambu',NULL,NULL,NULL,0,1),(211,1,208,2,'Juja','juja','Juja, Kiambu',NULL,NULL,NULL,0,1),(212,1,211,3,'Juja','juja-2','Juja, Juja, Kiambu',NULL,NULL,NULL,1,1),(213,1,211,3,'Juja Farm','juja-farm','Juja Farm, Juja, Kiambu',NULL,NULL,NULL,0,1),(214,1,211,3,'Kalimoni','kalimoni','Kalimoni, Juja, Kiambu',NULL,NULL,NULL,0,1),(215,1,211,3,'Witeithie','witeithie','Witeithie, Juja, Kiambu',NULL,NULL,NULL,0,1),(216,1,208,2,'Thika Town','thika-town','Thika Town, Kiambu',NULL,NULL,NULL,0,1),(217,1,216,3,'Thika Town','thika-town-2','Thika Town, Thika Town, Kiambu',NULL,NULL,NULL,1,1),(218,1,216,3,'Makongeni (Thika)','makongeni-thika','Makongeni (Thika), Thika Town, Kiambu',NULL,NULL,NULL,0,1),(219,1,216,3,'Section 9','section-9','Section 9, Thika Town, Kiambu',NULL,NULL,NULL,0,1),(220,1,216,3,'Landless','landless','Landless, Thika Town, Kiambu',NULL,NULL,NULL,0,1),(221,1,216,3,'Ngoingwa','ngoingwa','Ngoingwa, Thika Town, Kiambu',NULL,NULL,NULL,0,1),(222,1,208,2,'Ruiru','ruiru','Ruiru, Kiambu',NULL,NULL,NULL,0,1),(223,1,222,3,'Ruiru Town','ruiru-town','Ruiru Town, Ruiru, Kiambu',NULL,NULL,NULL,1,1),(224,1,222,3,'Membley','membley','Membley, Ruiru, Kiambu',NULL,NULL,NULL,0,1),(225,1,222,3,'Kamakis','kamakis','Kamakis, Ruiru, Kiambu',NULL,NULL,NULL,0,1),(226,1,222,3,'Tatu City','tatu-city','Tatu City, Ruiru, Kiambu',NULL,NULL,NULL,0,1),(227,1,222,3,'Githurai 45','githurai-45','Githurai 45, Ruiru, Kiambu',NULL,NULL,NULL,0,1),(228,1,222,3,'Kimbo','kimbo','Kimbo, Ruiru, Kiambu',NULL,NULL,NULL,0,1),(229,1,222,3,'Kahawa Sukari','kahawa-sukari','Kahawa Sukari, Ruiru, Kiambu',NULL,NULL,NULL,0,1),(230,1,208,2,'Githunguri','githunguri','Githunguri, Kiambu',NULL,NULL,NULL,0,1),(231,1,230,3,'Githunguri Town','githunguri-town','Githunguri Town, Githunguri, Kiambu',NULL,NULL,NULL,0,1),(232,1,230,3,'Githiga','githiga','Githiga, Githunguri, Kiambu',NULL,NULL,NULL,0,1),(233,1,208,2,'Kiambu','kiambu-sub-county','Kiambu, Kiambu',NULL,NULL,NULL,0,1),(234,1,233,3,'Kiambu Town','kiambu-town','Kiambu Town, Kiambu, Kiambu',NULL,NULL,NULL,0,1),(235,1,233,3,'Ndumberi','ndumberi','Ndumberi, Kiambu, Kiambu',NULL,NULL,NULL,0,1),(236,1,233,3,'Ting\'ang\'a','tinganga','Ting\'ang\'a, Kiambu, Kiambu',NULL,NULL,NULL,0,1),(237,1,233,3,'Riabai','riabai','Riabai, Kiambu, Kiambu',NULL,NULL,NULL,0,1),(238,1,208,2,'Kiambaa','kiambaa','Kiambaa, Kiambu',NULL,NULL,NULL,0,1),(239,1,238,3,'Ruaka','ruaka','Ruaka, Kiambaa, Kiambu',NULL,NULL,NULL,1,1),(240,1,238,3,'Banana','banana','Banana, Kiambaa, Kiambu',NULL,NULL,NULL,0,1),(241,1,238,3,'Karuri','karuri','Karuri, Kiambaa, Kiambu',NULL,NULL,NULL,0,1),(242,1,238,3,'Ndenderu','ndenderu','Ndenderu, Kiambaa, Kiambu',NULL,NULL,NULL,0,1),(243,1,238,3,'Kiambaa','kiambaa-2','Kiambaa, Kiambaa, Kiambu',NULL,NULL,NULL,0,1),(244,1,238,3,'Muchatha','muchatha','Muchatha, Kiambaa, Kiambu',NULL,NULL,NULL,0,1),(245,1,208,2,'Kabete','kabete','Kabete, Kiambu',NULL,NULL,NULL,0,1),(246,1,245,3,'Wangige','wangige','Wangige, Kabete, Kiambu',NULL,NULL,NULL,0,1),(247,1,245,3,'Lower Kabete','lower-kabete','Lower Kabete, Kabete, Kiambu',NULL,NULL,NULL,0,1),(248,1,245,3,'Gitaru','gitaru','Gitaru, Kabete, Kiambu',NULL,NULL,NULL,0,1),(249,1,245,3,'Kibichiku','kibichiku','Kibichiku, Kabete, Kiambu',NULL,NULL,NULL,0,1),(250,1,208,2,'Kikuyu','kikuyu','Kikuyu, Kiambu',NULL,NULL,NULL,0,1),(251,1,250,3,'Kikuyu Town','kikuyu-town','Kikuyu Town, Kikuyu, Kiambu',NULL,NULL,NULL,0,1),(252,1,250,3,'Kinoo','kinoo','Kinoo, Kikuyu, Kiambu',NULL,NULL,NULL,0,1),(253,1,250,3,'Muguga','muguga','Muguga, Kikuyu, Kiambu',NULL,NULL,NULL,0,1),(254,1,250,3,'Thogoto','thogoto','Thogoto, Kikuyu, Kiambu',NULL,NULL,NULL,0,1),(255,1,250,3,'Gikambura','gikambura','Gikambura, Kikuyu, Kiambu',NULL,NULL,NULL,0,1),(256,1,208,2,'Limuru','limuru','Limuru, Kiambu',NULL,NULL,NULL,0,1),(257,1,256,3,'Limuru Town','limuru-town','Limuru Town, Limuru, Kiambu',NULL,NULL,NULL,0,1),(258,1,256,3,'Tigoni','tigoni','Tigoni, Limuru, Kiambu',NULL,NULL,NULL,0,1),(259,1,256,3,'Ngecha','ngecha','Ngecha, Limuru, Kiambu',NULL,NULL,NULL,0,1),(260,1,256,3,'Rironi','rironi','Rironi, Limuru, Kiambu',NULL,NULL,NULL,0,1),(261,1,208,2,'Lari','lari','Lari, Kiambu',NULL,NULL,NULL,0,1),(262,1,NULL,1,'Turkana','turkana','Turkana','023',NULL,NULL,0,1),(263,1,262,2,'Turkana North','turkana-north','Turkana North, Turkana',NULL,NULL,NULL,0,1),(264,1,262,2,'Turkana West','turkana-west','Turkana West, Turkana',NULL,NULL,NULL,0,1),(265,1,262,2,'Turkana Central','turkana-central','Turkana Central, Turkana',NULL,NULL,NULL,0,1),(266,1,262,2,'Loima','loima','Loima, Turkana',NULL,NULL,NULL,0,1),(267,1,262,2,'Turkana South','turkana-south','Turkana South, Turkana',NULL,NULL,NULL,0,1),(268,1,262,2,'Turkana East','turkana-east','Turkana East, Turkana',NULL,NULL,NULL,0,1),(269,1,NULL,1,'West Pokot','west-pokot','West Pokot','024',NULL,NULL,0,1),(270,1,269,2,'Kapenguria','kapenguria','Kapenguria, West Pokot',NULL,NULL,NULL,0,1),(271,1,269,2,'Sigor','sigor','Sigor, West Pokot',NULL,NULL,NULL,0,1),(272,1,269,2,'Kacheliba','kacheliba','Kacheliba, West Pokot',NULL,NULL,NULL,0,1),(273,1,269,2,'Pokot South','pokot-south','Pokot South, West Pokot',NULL,NULL,NULL,0,1),(274,1,NULL,1,'Samburu','samburu','Samburu','025',NULL,NULL,0,1),(275,1,274,2,'Samburu West','samburu-west','Samburu West, Samburu',NULL,NULL,NULL,0,1),(276,1,274,2,'Samburu North','samburu-north','Samburu North, Samburu',NULL,NULL,NULL,0,1),(277,1,274,2,'Samburu East','samburu-east','Samburu East, Samburu',NULL,NULL,NULL,0,1),(278,1,NULL,1,'Trans Nzoia','trans-nzoia','Trans Nzoia','026',NULL,NULL,0,1),(279,1,278,2,'Kwanza','kwanza','Kwanza, Trans Nzoia',NULL,NULL,NULL,0,1),(280,1,278,2,'Endebess','endebess','Endebess, Trans Nzoia',NULL,NULL,NULL,0,1),(281,1,278,2,'Saboti','saboti','Saboti, Trans Nzoia',NULL,NULL,NULL,0,1),(282,1,278,2,'Kiminini','kiminini','Kiminini, Trans Nzoia',NULL,NULL,NULL,0,1),(283,1,282,3,'Kitale Town','kitale-town','Kitale Town, Kiminini, Trans Nzoia',NULL,NULL,NULL,0,1),(284,1,282,3,'Kiminini','kiminini-2','Kiminini, Kiminini, Trans Nzoia',NULL,NULL,NULL,0,1),(285,1,278,2,'Cherangany','cherangany','Cherangany, Trans Nzoia',NULL,NULL,NULL,0,1),(286,1,NULL,1,'Uasin Gishu','uasin-gishu','Uasin Gishu','027',NULL,NULL,1,1),(287,1,286,2,'Soy','soy','Soy, Uasin Gishu',NULL,NULL,NULL,0,1),(288,1,286,2,'Turbo','turbo','Turbo, Uasin Gishu',NULL,NULL,NULL,0,1),(289,1,288,3,'Huruma (Eldoret)','huruma-eldoret','Huruma (Eldoret), Turbo, Uasin Gishu',NULL,NULL,NULL,0,1),(290,1,288,3,'Kapsaos','kapsaos','Kapsaos, Turbo, Uasin Gishu',NULL,NULL,NULL,0,1),(291,1,288,3,'Turbo Town','turbo-town','Turbo Town, Turbo, Uasin Gishu',NULL,NULL,NULL,0,1),(292,1,286,2,'Moiben','moiben','Moiben, Uasin Gishu',NULL,NULL,NULL,0,1),(293,1,286,2,'Ainabkoi','ainabkoi','Ainabkoi, Uasin Gishu',NULL,NULL,NULL,0,1),(294,1,293,3,'Eldoret CBD','eldoret-cbd','Eldoret CBD, Ainabkoi, Uasin Gishu',NULL,NULL,NULL,0,1),(295,1,293,3,'Kapsoya','kapsoya','Kapsoya, Ainabkoi, Uasin Gishu',NULL,NULL,NULL,0,1),(296,1,293,3,'Pioneer','pioneer','Pioneer, Ainabkoi, Uasin Gishu',NULL,NULL,NULL,0,1),(297,1,286,2,'Kapseret','kapseret','Kapseret, Uasin Gishu',NULL,NULL,NULL,0,1),(298,1,297,3,'Langas','langas','Langas, Kapseret, Uasin Gishu',NULL,NULL,NULL,0,1),(299,1,297,3,'Kapseret','kapseret-2','Kapseret, Kapseret, Uasin Gishu',NULL,NULL,NULL,0,1),(300,1,297,3,'Simat','simat','Simat, Kapseret, Uasin Gishu',NULL,NULL,NULL,0,1),(301,1,286,2,'Kesses','kesses','Kesses, Uasin Gishu',NULL,NULL,NULL,0,1),(302,1,301,3,'Elgon View','elgon-view','Elgon View, Kesses, Uasin Gishu',NULL,NULL,NULL,0,1),(303,1,301,3,'Racecourse','racecourse','Racecourse, Kesses, Uasin Gishu',NULL,NULL,NULL,0,1),(304,1,301,3,'Tulwet','tulwet','Tulwet, Kesses, Uasin Gishu',NULL,NULL,NULL,0,1),(305,1,NULL,1,'Elgeyo-Marakwet','elgeyo-marakwet','Elgeyo-Marakwet','028',NULL,NULL,0,1),(306,1,305,2,'Marakwet East','marakwet-east','Marakwet East, Elgeyo-Marakwet',NULL,NULL,NULL,0,1),(307,1,305,2,'Marakwet West','marakwet-west','Marakwet West, Elgeyo-Marakwet',NULL,NULL,NULL,0,1),(308,1,305,2,'Keiyo North','keiyo-north','Keiyo North, Elgeyo-Marakwet',NULL,NULL,NULL,0,1),(309,1,305,2,'Keiyo South','keiyo-south','Keiyo South, Elgeyo-Marakwet',NULL,NULL,NULL,0,1),(310,1,NULL,1,'Nandi','nandi','Nandi','029',NULL,NULL,0,1),(311,1,310,2,'Tinderet','tinderet','Tinderet, Nandi',NULL,NULL,NULL,0,1),(312,1,310,2,'Aldai','aldai','Aldai, Nandi',NULL,NULL,NULL,0,1),(313,1,310,2,'Nandi Hills','nandi-hills','Nandi Hills, Nandi',NULL,NULL,NULL,0,1),(314,1,310,2,'Chesumei','chesumei','Chesumei, Nandi',NULL,NULL,NULL,0,1),(315,1,310,2,'Emgwen','emgwen','Emgwen, Nandi',NULL,NULL,NULL,0,1),(316,1,310,2,'Mosop','mosop','Mosop, Nandi',NULL,NULL,NULL,0,1),(317,1,NULL,1,'Baringo','baringo','Baringo','030',NULL,NULL,0,1),(318,1,317,2,'Tiaty','tiaty','Tiaty, Baringo',NULL,NULL,NULL,0,1),(319,1,317,2,'Baringo North','baringo-north','Baringo North, Baringo',NULL,NULL,NULL,0,1),(320,1,317,2,'Baringo Central','baringo-central','Baringo Central, Baringo',NULL,NULL,NULL,0,1),(321,1,317,2,'Baringo South','baringo-south','Baringo South, Baringo',NULL,NULL,NULL,0,1),(322,1,317,2,'Mogotio','mogotio','Mogotio, Baringo',NULL,NULL,NULL,0,1),(323,1,317,2,'Eldama Ravine','eldama-ravine','Eldama Ravine, Baringo',NULL,NULL,NULL,0,1),(324,1,NULL,1,'Laikipia','laikipia','Laikipia','031',NULL,NULL,0,1),(325,1,324,2,'Laikipia West','laikipia-west','Laikipia West, Laikipia',NULL,NULL,NULL,0,1),(326,1,324,2,'Laikipia East','laikipia-east','Laikipia East, Laikipia',NULL,NULL,NULL,0,1),(327,1,326,3,'Nanyuki','nanyuki','Nanyuki, Laikipia East, Laikipia',NULL,NULL,NULL,0,1),(328,1,326,3,'Likii','likii','Likii, Laikipia East, Laikipia',NULL,NULL,NULL,0,1),(329,1,326,3,'Timau','timau','Timau, Laikipia East, Laikipia',NULL,NULL,NULL,0,1),(330,1,324,2,'Laikipia North','laikipia-north','Laikipia North, Laikipia',NULL,NULL,NULL,0,1),(331,1,NULL,1,'Nakuru','nakuru','Nakuru','032',NULL,NULL,1,1),(332,1,331,2,'Molo','molo','Molo, Nakuru',NULL,NULL,NULL,0,1),(333,1,331,2,'Njoro','njoro','Njoro, Nakuru',NULL,NULL,NULL,0,1),(334,1,333,3,'Njoro Town','njoro-town','Njoro Town, Njoro, Nakuru',NULL,NULL,NULL,0,1),(335,1,333,3,'Egerton','egerton','Egerton, Njoro, Nakuru',NULL,NULL,NULL,0,1),(336,1,331,2,'Naivasha','naivasha','Naivasha, Nakuru',NULL,NULL,NULL,0,1),(337,1,336,3,'Naivasha Town','naivasha-town','Naivasha Town, Naivasha, Nakuru',NULL,NULL,NULL,0,1),(338,1,336,3,'Kongoni','kongoni','Kongoni, Naivasha, Nakuru',NULL,NULL,NULL,0,1),(339,1,336,3,'Mai Mahiu','mai-mahiu','Mai Mahiu, Naivasha, Nakuru',NULL,NULL,NULL,0,1),(340,1,336,3,'Karagita','karagita','Karagita, Naivasha, Nakuru',NULL,NULL,NULL,0,1),(341,1,336,3,'Hells Gate','hells-gate','Hells Gate, Naivasha, Nakuru',NULL,NULL,NULL,0,1),(342,1,331,2,'Gilgil','gilgil','Gilgil, Nakuru',NULL,NULL,NULL,0,1),(343,1,342,3,'Gilgil Town','gilgil-town','Gilgil Town, Gilgil, Nakuru',NULL,NULL,NULL,0,1),(344,1,342,3,'Elementaita','elementaita','Elementaita, Gilgil, Nakuru',NULL,NULL,NULL,0,1),(345,1,331,2,'Kuresoi South','kuresoi-south','Kuresoi South, Nakuru',NULL,NULL,NULL,0,1),(346,1,331,2,'Kuresoi North','kuresoi-north','Kuresoi North, Nakuru',NULL,NULL,NULL,0,1),(347,1,331,2,'Subukia','subukia','Subukia, Nakuru',NULL,NULL,NULL,0,1),(348,1,331,2,'Rongai','rongai','Rongai, Nakuru',NULL,NULL,NULL,0,1),(349,1,348,3,'Kiamunyi','kiamunyi','Kiamunyi, Rongai, Nakuru',NULL,NULL,NULL,0,1),(350,1,348,3,'Rongai Town','rongai-town','Rongai Town, Rongai, Nakuru',NULL,NULL,NULL,0,1),(351,1,348,3,'Soilo','soilo','Soilo, Rongai, Nakuru',NULL,NULL,NULL,0,1),(352,1,331,2,'Bahati','bahati','Bahati, Nakuru',NULL,NULL,NULL,0,1),(353,1,331,2,'Nakuru Town West','nakuru-town-west','Nakuru Town West, Nakuru',NULL,NULL,NULL,0,1),(354,1,353,3,'Kaptembwo','kaptembwo','Kaptembwo, Nakuru Town West, Nakuru',NULL,NULL,NULL,0,1),(355,1,353,3,'London','london','London, Nakuru Town West, Nakuru',NULL,NULL,NULL,0,1),(356,1,353,3,'Barut','barut','Barut, Nakuru Town West, Nakuru',NULL,NULL,NULL,0,1),(357,1,353,3,'Shabab','shabab','Shabab, Nakuru Town West, Nakuru',NULL,NULL,NULL,0,1),(358,1,331,2,'Nakuru Town East','nakuru-town-east','Nakuru Town East, Nakuru',NULL,NULL,NULL,0,1),(359,1,358,3,'Nakuru CBD','nakuru-cbd','Nakuru CBD, Nakuru Town East, Nakuru',NULL,NULL,NULL,0,1),(360,1,358,3,'Milimani (Nakuru)','milimani-nakuru','Milimani (Nakuru), Nakuru Town East, Nakuru',NULL,NULL,NULL,0,1),(361,1,358,3,'Section 58','section-58','Section 58, Nakuru Town East, Nakuru',NULL,NULL,NULL,0,1),(362,1,358,3,'Lanet','lanet','Lanet, Nakuru Town East, Nakuru',NULL,NULL,NULL,0,1),(363,1,358,3,'Free Area','free-area','Free Area, Nakuru Town East, Nakuru',NULL,NULL,NULL,0,1),(364,1,NULL,1,'Narok','narok','Narok','033',NULL,NULL,0,1),(365,1,364,2,'Kilgoris','kilgoris','Kilgoris, Narok',NULL,NULL,NULL,0,1),(366,1,364,2,'Emurua Dikirr','emurua-dikirr','Emurua Dikirr, Narok',NULL,NULL,NULL,0,1),(367,1,364,2,'Narok North','narok-north','Narok North, Narok',NULL,NULL,NULL,0,1),(368,1,367,3,'Narok Town','narok-town','Narok Town, Narok North, Narok',NULL,NULL,NULL,0,1),(369,1,367,3,'Olopito','olopito','Olopito, Narok North, Narok',NULL,NULL,NULL,0,1),(370,1,364,2,'Narok East','narok-east','Narok East, Narok',NULL,NULL,NULL,0,1),(371,1,364,2,'Narok South','narok-south','Narok South, Narok',NULL,NULL,NULL,0,1),(372,1,364,2,'Narok West','narok-west','Narok West, Narok',NULL,NULL,NULL,0,1),(373,1,NULL,1,'Kajiado','kajiado','Kajiado','034',NULL,NULL,1,1),(374,1,373,2,'Kajiado North','kajiado-north','Kajiado North, Kajiado',NULL,NULL,NULL,0,1),(375,1,374,3,'Ngong','ngong','Ngong, Kajiado North, Kajiado',NULL,NULL,NULL,1,1),(376,1,374,3,'Ongata Rongai','ongata-rongai','Ongata Rongai, Kajiado North, Kajiado',NULL,NULL,NULL,1,1),(377,1,374,3,'Olekasasi','olekasasi','Olekasasi, Kajiado North, Kajiado',NULL,NULL,NULL,0,1),(378,1,374,3,'Kiserian','kiserian','Kiserian, Kajiado North, Kajiado',NULL,NULL,NULL,0,1),(379,1,374,3,'Matasia','matasia','Matasia, Kajiado North, Kajiado',NULL,NULL,NULL,0,1),(380,1,374,3,'Nkoroi','nkoroi','Nkoroi, Kajiado North, Kajiado',NULL,NULL,NULL,0,1),(381,1,373,2,'Kajiado Central','kajiado-central','Kajiado Central, Kajiado',NULL,NULL,NULL,0,1),(382,1,381,3,'Kajiado Town','kajiado-town','Kajiado Town, Kajiado Central, Kajiado',NULL,NULL,NULL,0,1),(383,1,381,3,'Ilbissil','ilbissil','Ilbissil, Kajiado Central, Kajiado',NULL,NULL,NULL,0,1),(384,1,373,2,'Kajiado East','kajiado-east','Kajiado East, Kajiado',NULL,NULL,NULL,0,1),(385,1,384,3,'Kitengela','kitengela','Kitengela, Kajiado East, Kajiado',NULL,NULL,NULL,1,1),(386,1,384,3,'Isinya','isinya','Isinya, Kajiado East, Kajiado',NULL,NULL,NULL,0,1),(387,1,384,3,'Kipeto','kipeto','Kipeto, Kajiado East, Kajiado',NULL,NULL,NULL,0,1),(388,1,384,3,'Oloosirkon','oloosirkon','Oloosirkon, Kajiado East, Kajiado',NULL,NULL,NULL,0,1),(389,1,373,2,'Kajiado West','kajiado-west','Kajiado West, Kajiado',NULL,NULL,NULL,0,1),(390,1,389,3,'Magadi','magadi','Magadi, Kajiado West, Kajiado',NULL,NULL,NULL,0,1),(391,1,389,3,'Keekonyokie','keekonyokie','Keekonyokie, Kajiado West, Kajiado',NULL,NULL,NULL,0,1),(392,1,373,2,'Kajiado South','kajiado-south','Kajiado South, Kajiado',NULL,NULL,NULL,0,1),(393,1,392,3,'Loitokitok','loitokitok','Loitokitok, Kajiado South, Kajiado',NULL,NULL,NULL,0,1),(394,1,392,3,'Kimana','kimana','Kimana, Kajiado South, Kajiado',NULL,NULL,NULL,0,1),(395,1,NULL,1,'Kericho','kericho','Kericho','035',NULL,NULL,0,1),(396,1,395,2,'Kipkelion East','kipkelion-east','Kipkelion East, Kericho',NULL,NULL,NULL,0,1),(397,1,395,2,'Kipkelion West','kipkelion-west','Kipkelion West, Kericho',NULL,NULL,NULL,0,1),(398,1,395,2,'Ainamoi','ainamoi','Ainamoi, Kericho',NULL,NULL,NULL,0,1),(399,1,398,3,'Kericho Town','kericho-town','Kericho Town, Ainamoi, Kericho',NULL,NULL,NULL,0,1),(400,1,398,3,'Kapsoit','kapsoit','Kapsoit, Ainamoi, Kericho',NULL,NULL,NULL,0,1),(401,1,395,2,'Bureti','bureti','Bureti, Kericho',NULL,NULL,NULL,0,1),(402,1,395,2,'Belgut','belgut','Belgut, Kericho',NULL,NULL,NULL,0,1),(403,1,395,2,'Sigowet/Soin','sigowet-soin','Sigowet/Soin, Kericho',NULL,NULL,NULL,0,1),(404,1,NULL,1,'Bomet','bomet','Bomet','036',NULL,NULL,0,1),(405,1,404,2,'Sotik','sotik','Sotik, Bomet',NULL,NULL,NULL,0,1),(406,1,404,2,'Chepalungu','chepalungu','Chepalungu, Bomet',NULL,NULL,NULL,0,1),(407,1,404,2,'Bomet East','bomet-east','Bomet East, Bomet',NULL,NULL,NULL,0,1),(408,1,404,2,'Bomet Central','bomet-central','Bomet Central, Bomet',NULL,NULL,NULL,0,1),(409,1,404,2,'Konoin','konoin','Konoin, Bomet',NULL,NULL,NULL,0,1),(410,1,NULL,1,'Kakamega','kakamega','Kakamega','037',NULL,NULL,0,1),(411,1,410,2,'Lugari','lugari','Lugari, Kakamega',NULL,NULL,NULL,0,1),(412,1,410,2,'Likuyani','likuyani','Likuyani, Kakamega',NULL,NULL,NULL,0,1),(413,1,410,2,'Malava','malava','Malava, Kakamega',NULL,NULL,NULL,0,1),(414,1,410,2,'Lurambi','lurambi','Lurambi, Kakamega',NULL,NULL,NULL,0,1),(415,1,414,3,'Kakamega Town','kakamega-town','Kakamega Town, Lurambi, Kakamega',NULL,NULL,NULL,0,1),(416,1,414,3,'Milimani (Kakamega)','milimani-kakamega','Milimani (Kakamega), Lurambi, Kakamega',NULL,NULL,NULL,0,1),(417,1,410,2,'Navakholo','navakholo','Navakholo, Kakamega',NULL,NULL,NULL,0,1),(418,1,410,2,'Mumias West','mumias-west','Mumias West, Kakamega',NULL,NULL,NULL,0,1),(419,1,410,2,'Mumias East','mumias-east','Mumias East, Kakamega',NULL,NULL,NULL,0,1),(420,1,410,2,'Matungu','matungu','Matungu, Kakamega',NULL,NULL,NULL,0,1),(421,1,410,2,'Butere','butere','Butere, Kakamega',NULL,NULL,NULL,0,1),(422,1,410,2,'Khwisero','khwisero','Khwisero, Kakamega',NULL,NULL,NULL,0,1),(423,1,410,2,'Shinyalu','shinyalu','Shinyalu, Kakamega',NULL,NULL,NULL,0,1),(424,1,410,2,'Ikolomani','ikolomani','Ikolomani, Kakamega',NULL,NULL,NULL,0,1),(425,1,NULL,1,'Vihiga','vihiga','Vihiga','038',NULL,NULL,0,1),(426,1,425,2,'Vihiga','vihiga-sub-county','Vihiga, Vihiga',NULL,NULL,NULL,0,1),(427,1,425,2,'Sabatia','sabatia','Sabatia, Vihiga',NULL,NULL,NULL,0,1),(428,1,425,2,'Hamisi','hamisi','Hamisi, Vihiga',NULL,NULL,NULL,0,1),(429,1,425,2,'Luanda','luanda','Luanda, Vihiga',NULL,NULL,NULL,0,1),(430,1,425,2,'Emuhaya','emuhaya','Emuhaya, Vihiga',NULL,NULL,NULL,0,1),(431,1,NULL,1,'Bungoma','bungoma','Bungoma','039',NULL,NULL,0,1),(432,1,431,2,'Mt. Elgon','mt-elgon','Mt. Elgon, Bungoma',NULL,NULL,NULL,0,1),(433,1,431,2,'Sirisia','sirisia','Sirisia, Bungoma',NULL,NULL,NULL,0,1),(434,1,431,2,'Kabuchai','kabuchai','Kabuchai, Bungoma',NULL,NULL,NULL,0,1),(435,1,431,2,'Bumula','bumula','Bumula, Bungoma',NULL,NULL,NULL,0,1),(436,1,431,2,'Kanduyi','kanduyi','Kanduyi, Bungoma',NULL,NULL,NULL,0,1),(437,1,436,3,'Bungoma Town','bungoma-town','Bungoma Town, Kanduyi, Bungoma',NULL,NULL,NULL,0,1),(438,1,436,3,'Musikoma','musikoma','Musikoma, Kanduyi, Bungoma',NULL,NULL,NULL,0,1),(439,1,431,2,'Webuye East','webuye-east','Webuye East, Bungoma',NULL,NULL,NULL,0,1),(440,1,431,2,'Webuye West','webuye-west','Webuye West, Bungoma',NULL,NULL,NULL,0,1),(441,1,431,2,'Kimilili','kimilili','Kimilili, Bungoma',NULL,NULL,NULL,0,1),(442,1,431,2,'Tongaren','tongaren','Tongaren, Bungoma',NULL,NULL,NULL,0,1),(443,1,NULL,1,'Busia','busia','Busia','040',NULL,NULL,0,1),(444,1,443,2,'Teso North','teso-north','Teso North, Busia',NULL,NULL,NULL,0,1),(445,1,443,2,'Teso South','teso-south','Teso South, Busia',NULL,NULL,NULL,0,1),(446,1,443,2,'Nambale','nambale','Nambale, Busia',NULL,NULL,NULL,0,1),(447,1,443,2,'Matayos','matayos','Matayos, Busia',NULL,NULL,NULL,0,1),(448,1,443,2,'Butula','butula','Butula, Busia',NULL,NULL,NULL,0,1),(449,1,443,2,'Funyula','funyula','Funyula, Busia',NULL,NULL,NULL,0,1),(450,1,443,2,'Budalangi','budalangi','Budalangi, Busia',NULL,NULL,NULL,0,1),(451,1,NULL,1,'Siaya','siaya','Siaya','041',NULL,NULL,0,1),(452,1,451,2,'Ugenya','ugenya','Ugenya, Siaya',NULL,NULL,NULL,0,1),(453,1,451,2,'Ugunja','ugunja','Ugunja, Siaya',NULL,NULL,NULL,0,1),(454,1,451,2,'Alego Usonga','alego-usonga','Alego Usonga, Siaya',NULL,NULL,NULL,0,1),(455,1,451,2,'Gem','gem','Gem, Siaya',NULL,NULL,NULL,0,1),(456,1,451,2,'Bondo','bondo','Bondo, Siaya',NULL,NULL,NULL,0,1),(457,1,451,2,'Rarieda','rarieda','Rarieda, Siaya',NULL,NULL,NULL,0,1),(458,1,NULL,1,'Kisumu','kisumu','Kisumu','042',NULL,NULL,1,1),(459,1,458,2,'Kisumu East','kisumu-east','Kisumu East, Kisumu',NULL,NULL,NULL,0,1),(460,1,459,3,'Mamboleo','mamboleo','Mamboleo, Kisumu East, Kisumu',NULL,NULL,NULL,0,1),(461,1,459,3,'Kajulu','kajulu','Kajulu, Kisumu East, Kisumu',NULL,NULL,NULL,0,1),(462,1,459,3,'Riat','riat','Riat, Kisumu East, Kisumu',NULL,NULL,NULL,0,1),(463,1,459,3,'Kibos','kibos','Kibos, Kisumu East, Kisumu',NULL,NULL,NULL,0,1),(464,1,458,2,'Kisumu West','kisumu-west','Kisumu West, Kisumu',NULL,NULL,NULL,0,1),(465,1,464,3,'Kisian','kisian','Kisian, Kisumu West, Kisumu',NULL,NULL,NULL,0,1),(466,1,464,3,'Maseno','maseno','Maseno, Kisumu West, Kisumu',NULL,NULL,NULL,0,1),(467,1,464,3,'Otonglo','otonglo','Otonglo, Kisumu West, Kisumu',NULL,NULL,NULL,0,1),(468,1,458,2,'Kisumu Central','kisumu-central','Kisumu Central, Kisumu',NULL,NULL,NULL,0,1),(469,1,468,3,'Kisumu CBD','kisumu-cbd','Kisumu CBD, Kisumu Central, Kisumu',NULL,NULL,NULL,0,1),(470,1,468,3,'Milimani (Kisumu)','milimani-kisumu','Milimani (Kisumu), Kisumu Central, Kisumu',NULL,NULL,NULL,0,1),(471,1,468,3,'Kondele','kondele','Kondele, Kisumu Central, Kisumu',NULL,NULL,NULL,0,1),(472,1,468,3,'Nyalenda','nyalenda','Nyalenda, Kisumu Central, Kisumu',NULL,NULL,NULL,0,1),(473,1,468,3,'Tom Mboya Estate','tom-mboya-estate','Tom Mboya Estate, Kisumu Central, Kisumu',NULL,NULL,NULL,0,1),(474,1,458,2,'Seme','seme','Seme, Kisumu',NULL,NULL,NULL,0,1),(475,1,458,2,'Nyando','nyando','Nyando, Kisumu',NULL,NULL,NULL,0,1),(476,1,458,2,'Muhoroni','muhoroni','Muhoroni, Kisumu',NULL,NULL,NULL,0,1),(477,1,458,2,'Nyakach','nyakach','Nyakach, Kisumu',NULL,NULL,NULL,0,1),(478,1,NULL,1,'Homa Bay','homa-bay','Homa Bay','043',NULL,NULL,0,1),(479,1,478,2,'Kasipul','kasipul','Kasipul, Homa Bay',NULL,NULL,NULL,0,1),(480,1,478,2,'Kabondo Kasipul','kabondo-kasipul','Kabondo Kasipul, Homa Bay',NULL,NULL,NULL,0,1),(481,1,478,2,'Karachuonyo','karachuonyo','Karachuonyo, Homa Bay',NULL,NULL,NULL,0,1),(482,1,478,2,'Rangwe','rangwe','Rangwe, Homa Bay',NULL,NULL,NULL,0,1),(483,1,478,2,'Homa Bay Town','homa-bay-town','Homa Bay Town, Homa Bay',NULL,NULL,NULL,0,1),(484,1,478,2,'Ndhiwa','ndhiwa','Ndhiwa, Homa Bay',NULL,NULL,NULL,0,1),(485,1,478,2,'Suba North','suba-north','Suba North, Homa Bay',NULL,NULL,NULL,0,1),(486,1,478,2,'Suba South','suba-south','Suba South, Homa Bay',NULL,NULL,NULL,0,1),(487,1,NULL,1,'Migori','migori','Migori','044',NULL,NULL,0,1),(488,1,487,2,'Rongo','rongo','Rongo, Migori',NULL,NULL,NULL,0,1),(489,1,487,2,'Awendo','awendo','Awendo, Migori',NULL,NULL,NULL,0,1),(490,1,487,2,'Suna East','suna-east','Suna East, Migori',NULL,NULL,NULL,0,1),(491,1,487,2,'Suna West','suna-west','Suna West, Migori',NULL,NULL,NULL,0,1),(492,1,487,2,'Uriri','uriri','Uriri, Migori',NULL,NULL,NULL,0,1),(493,1,487,2,'Nyatike','nyatike','Nyatike, Migori',NULL,NULL,NULL,0,1),(494,1,487,2,'Kuria West','kuria-west','Kuria West, Migori',NULL,NULL,NULL,0,1),(495,1,487,2,'Kuria East','kuria-east','Kuria East, Migori',NULL,NULL,NULL,0,1),(496,1,NULL,1,'Kisii','kisii','Kisii','045',NULL,NULL,0,1),(497,1,496,2,'Bonchari','bonchari','Bonchari, Kisii',NULL,NULL,NULL,0,1),(498,1,496,2,'South Mugirango','south-mugirango','South Mugirango, Kisii',NULL,NULL,NULL,0,1),(499,1,496,2,'Bomachoge Borabu','bomachoge-borabu','Bomachoge Borabu, Kisii',NULL,NULL,NULL,0,1),(500,1,496,2,'Bobasi','bobasi','Bobasi, Kisii',NULL,NULL,NULL,0,1),(501,1,496,2,'Bomachoge Chache','bomachoge-chache','Bomachoge Chache, Kisii',NULL,NULL,NULL,0,1),(502,1,496,2,'Nyaribari Masaba','nyaribari-masaba','Nyaribari Masaba, Kisii',NULL,NULL,NULL,0,1),(503,1,496,2,'Nyaribari Chache','nyaribari-chache','Nyaribari Chache, Kisii',NULL,NULL,NULL,0,1),(504,1,496,2,'Kitutu Chache North','kitutu-chache-north','Kitutu Chache North, Kisii',NULL,NULL,NULL,0,1),(505,1,496,2,'Kitutu Chache South','kitutu-chache-south','Kitutu Chache South, Kisii',NULL,NULL,NULL,0,1),(506,1,NULL,1,'Nyamira','nyamira','Nyamira','046',NULL,NULL,0,1),(507,1,506,2,'Kitutu Masaba','kitutu-masaba','Kitutu Masaba, Nyamira',NULL,NULL,NULL,0,1),(508,1,506,2,'West Mugirango','west-mugirango','West Mugirango, Nyamira',NULL,NULL,NULL,0,1),(509,1,506,2,'North Mugirango','north-mugirango','North Mugirango, Nyamira',NULL,NULL,NULL,0,1),(510,1,506,2,'Borabu','borabu','Borabu, Nyamira',NULL,NULL,NULL,0,1),(511,1,NULL,1,'Nairobi','nairobi','Nairobi','047',NULL,NULL,1,1),(512,1,511,2,'Westlands','westlands','Westlands, Nairobi',NULL,NULL,NULL,0,1),(513,1,512,3,'Westlands','westlands-2','Westlands, Westlands, Nairobi',NULL,NULL,NULL,1,1),(514,1,512,3,'Parklands','parklands','Parklands, Westlands, Nairobi',NULL,NULL,NULL,1,1),(515,1,512,3,'Spring Valley','spring-valley','Spring Valley, Westlands, Nairobi',NULL,NULL,NULL,0,1),(516,1,512,3,'Loresho','loresho','Loresho, Westlands, Nairobi',NULL,NULL,NULL,0,1),(517,1,512,3,'Kitisuru','kitisuru','Kitisuru, Westlands, Nairobi',NULL,NULL,NULL,0,1),(518,1,512,3,'Runda','runda','Runda, Westlands, Nairobi',NULL,NULL,NULL,1,1),(519,1,512,3,'Gigiri','gigiri','Gigiri, Westlands, Nairobi',NULL,NULL,NULL,0,1),(520,1,512,3,'Rosslyn','rosslyn','Rosslyn, Westlands, Nairobi',NULL,NULL,NULL,0,1),(521,1,512,3,'Nyari','nyari','Nyari, Westlands, Nairobi',NULL,NULL,NULL,0,1),(522,1,512,3,'Muthaiga','muthaiga','Muthaiga, Westlands, Nairobi',NULL,NULL,NULL,0,1),(523,1,512,3,'Highridge','highridge','Highridge, Westlands, Nairobi',NULL,NULL,NULL,0,1),(524,1,512,3,'Kangemi','kangemi','Kangemi, Westlands, Nairobi',NULL,NULL,NULL,0,1),(525,1,512,3,'Mountain View','mountain-view','Mountain View, Westlands, Nairobi',NULL,NULL,NULL,0,1),(526,1,511,2,'Dagoretti North','dagoretti-north','Dagoretti North, Nairobi',NULL,NULL,NULL,0,1),(527,1,526,3,'Kilimani','kilimani','Kilimani, Dagoretti North, Nairobi',NULL,NULL,NULL,1,1),(528,1,526,3,'Kileleshwa','kileleshwa','Kileleshwa, Dagoretti North, Nairobi',NULL,NULL,NULL,1,1),(529,1,526,3,'Lavington','lavington','Lavington, Dagoretti North, Nairobi',NULL,NULL,NULL,1,1),(530,1,526,3,'Hurlingham','hurlingham','Hurlingham, Dagoretti North, Nairobi',NULL,NULL,NULL,0,1),(531,1,526,3,'Kawangware','kawangware','Kawangware, Dagoretti North, Nairobi',NULL,NULL,NULL,0,1),(532,1,526,3,'Gatina','gatina','Gatina, Dagoretti North, Nairobi',NULL,NULL,NULL,0,1),(533,1,526,3,'Valley Arcade','valley-arcade','Valley Arcade, Dagoretti North, Nairobi',NULL,NULL,NULL,0,1),(534,1,511,2,'Dagoretti South','dagoretti-south','Dagoretti South, Nairobi',NULL,NULL,NULL,0,1),(535,1,534,3,'Riruta','riruta','Riruta, Dagoretti South, Nairobi',NULL,NULL,NULL,1,1),(536,1,534,3,'Uthiru','uthiru','Uthiru, Dagoretti South, Nairobi',NULL,NULL,NULL,0,1),(537,1,534,3,'Waithaka','waithaka','Waithaka, Dagoretti South, Nairobi',NULL,NULL,NULL,0,1),(538,1,534,3,'Mutu-ini','mutu-ini','Mutu-ini, Dagoretti South, Nairobi',NULL,NULL,NULL,0,1),(539,1,534,3,'Ngando','ngando','Ngando, Dagoretti South, Nairobi',NULL,NULL,NULL,0,1),(540,1,511,2,'Langata','langata','Langata, Nairobi',NULL,NULL,NULL,0,1),(541,1,540,3,'Karen','karen','Karen, Langata, Nairobi',NULL,NULL,NULL,1,1),(542,1,540,3,'Langata','langata-2','Langata, Langata, Nairobi',NULL,NULL,NULL,1,1),(543,1,540,3,'Nairobi West','nairobi-west','Nairobi West, Langata, Nairobi',NULL,NULL,NULL,0,1),(544,1,540,3,'South C','south-c','South C, Langata, Nairobi',NULL,NULL,NULL,0,1),(545,1,540,3,'Madaraka','madaraka','Madaraka, Langata, Nairobi',NULL,NULL,NULL,0,1),(546,1,540,3,'Nyayo Highrise','nyayo-highrise','Nyayo Highrise, Langata, Nairobi',NULL,NULL,NULL,0,1),(547,1,540,3,'Otiende','otiende','Otiende, Langata, Nairobi',NULL,NULL,NULL,0,1),(548,1,511,2,'Kibra','kibra','Kibra, Nairobi',NULL,NULL,NULL,0,1),(549,1,548,3,'Kibra','kibra-2','Kibra, Kibra, Nairobi',NULL,NULL,NULL,0,1),(550,1,548,3,'Woodley','woodley','Woodley, Kibra, Nairobi',NULL,NULL,NULL,0,1),(551,1,548,3,'Jamhuri','jamhuri','Jamhuri, Kibra, Nairobi',NULL,NULL,NULL,0,1),(552,1,548,3,'Sarangombe','sarangombe','Sarangombe, Kibra, Nairobi',NULL,NULL,NULL,0,1),(553,1,548,3,'Lindi','lindi','Lindi, Kibra, Nairobi',NULL,NULL,NULL,0,1),(554,1,511,2,'Roysambu','roysambu','Roysambu, Nairobi',NULL,NULL,NULL,0,1),(555,1,554,3,'Roysambu','roysambu-2','Roysambu, Roysambu, Nairobi',NULL,NULL,NULL,0,1),(556,1,554,3,'Zimmerman','zimmerman','Zimmerman, Roysambu, Nairobi',NULL,NULL,NULL,0,1),(557,1,554,3,'Kahawa West','kahawa-west','Kahawa West, Roysambu, Nairobi',NULL,NULL,NULL,0,1),(558,1,554,3,'Kahawa Wendani','kahawa-wendani','Kahawa Wendani, Roysambu, Nairobi',NULL,NULL,NULL,1,1),(559,1,554,3,'Githurai 44','githurai-44','Githurai 44, Roysambu, Nairobi',NULL,NULL,NULL,0,1),(560,1,554,3,'Garden Estate','garden-estate','Garden Estate, Roysambu, Nairobi',NULL,NULL,NULL,0,1),(561,1,554,3,'Thome','thome','Thome, Roysambu, Nairobi',NULL,NULL,NULL,0,1),(562,1,554,3,'Lumumba Drive','lumumba-drive','Lumumba Drive, Roysambu, Nairobi',NULL,NULL,NULL,0,1),(563,1,511,2,'Kasarani','kasarani','Kasarani, Nairobi',NULL,NULL,NULL,0,1),(564,1,563,3,'Kasarani','kasarani-2','Kasarani, Kasarani, Nairobi',NULL,NULL,NULL,1,1),(565,1,563,3,'Mwiki','mwiki','Mwiki, Kasarani, Nairobi',NULL,NULL,NULL,0,1),(566,1,563,3,'Clay City','clay-city','Clay City, Kasarani, Nairobi',NULL,NULL,NULL,0,1),(567,1,563,3,'Njiru','njiru','Njiru, Kasarani, Nairobi',NULL,NULL,NULL,0,1),(568,1,563,3,'Ruai','ruai','Ruai, Kasarani, Nairobi',NULL,NULL,NULL,0,1),(569,1,563,3,'Sunton','sunton','Sunton, Kasarani, Nairobi',NULL,NULL,NULL,0,1),(570,1,563,3,'Hunters','hunters','Hunters, Kasarani, Nairobi',NULL,NULL,NULL,0,1),(571,1,511,2,'Ruaraka','ruaraka','Ruaraka, Nairobi',NULL,NULL,NULL,0,1),(572,1,571,3,'Baba Dogo','baba-dogo','Baba Dogo, Ruaraka, Nairobi',NULL,NULL,NULL,0,1),(573,1,571,3,'Utalii','utalii','Utalii, Ruaraka, Nairobi',NULL,NULL,NULL,0,1),(574,1,571,3,'Mathare North','mathare-north','Mathare North, Ruaraka, Nairobi',NULL,NULL,NULL,0,1),(575,1,571,3,'Lucky Summer','lucky-summer','Lucky Summer, Ruaraka, Nairobi',NULL,NULL,NULL,0,1),(576,1,571,3,'Korogocho','korogocho','Korogocho, Ruaraka, Nairobi',NULL,NULL,NULL,0,1),(577,1,511,2,'Embakasi South','embakasi-south','Embakasi South, Nairobi',NULL,NULL,NULL,0,1),(578,1,577,3,'Imara Daima','imara-daima','Imara Daima, Embakasi South, Nairobi',NULL,NULL,NULL,0,1),(579,1,577,3,'Kwa Njenga','kwa-njenga','Kwa Njenga, Embakasi South, Nairobi',NULL,NULL,NULL,0,1),(580,1,577,3,'Pipeline','pipeline','Pipeline, Embakasi South, Nairobi',NULL,NULL,NULL,0,1),(581,1,577,3,'Kware','kware','Kware, Embakasi South, Nairobi',NULL,NULL,NULL,0,1),(582,1,577,3,'Fedha','fedha','Fedha, Embakasi South, Nairobi',NULL,NULL,NULL,0,1),(583,1,511,2,'Embakasi North','embakasi-north','Embakasi North, Nairobi',NULL,NULL,NULL,0,1),(584,1,583,3,'Dandora','dandora','Dandora, Embakasi North, Nairobi',NULL,NULL,NULL,0,1),(585,1,583,3,'Kariobangi North','kariobangi-north','Kariobangi North, Embakasi North, Nairobi',NULL,NULL,NULL,0,1),(586,1,511,2,'Embakasi Central','embakasi-central','Embakasi Central, Nairobi',NULL,NULL,NULL,0,1),(587,1,586,3,'Kayole','kayole','Kayole, Embakasi Central, Nairobi',NULL,NULL,NULL,0,1),(588,1,586,3,'Komarock','komarock','Komarock, Embakasi Central, Nairobi',NULL,NULL,NULL,0,1),(589,1,586,3,'Matopeni','matopeni','Matopeni, Embakasi Central, Nairobi',NULL,NULL,NULL,0,1),(590,1,586,3,'Saika','saika','Saika, Embakasi Central, Nairobi',NULL,NULL,NULL,0,1),(591,1,511,2,'Embakasi East','embakasi-east','Embakasi East, Nairobi',NULL,NULL,NULL,0,1),(592,1,591,3,'Utawala','utawala','Utawala, Embakasi East, Nairobi',NULL,NULL,NULL,1,1),(593,1,591,3,'Mihango','mihango','Mihango, Embakasi East, Nairobi',NULL,NULL,NULL,0,1),(594,1,591,3,'Embakasi','embakasi','Embakasi, Embakasi East, Nairobi',NULL,NULL,NULL,1,1),(595,1,591,3,'Upper Savannah','upper-savannah','Upper Savannah, Embakasi East, Nairobi',NULL,NULL,NULL,0,1),(596,1,591,3,'Lower Savannah','lower-savannah','Lower Savannah, Embakasi East, Nairobi',NULL,NULL,NULL,0,1),(597,1,591,3,'Tassia','tassia','Tassia, Embakasi East, Nairobi',NULL,NULL,NULL,0,1),(598,1,591,3,'Nyayo Embakasi','nyayo-embakasi','Nyayo Embakasi, Embakasi East, Nairobi',NULL,NULL,NULL,0,1),(599,1,511,2,'Embakasi West','embakasi-west','Embakasi West, Nairobi',NULL,NULL,NULL,0,1),(600,1,599,3,'Umoja','umoja','Umoja, Embakasi West, Nairobi',NULL,NULL,NULL,0,1),(601,1,599,3,'Kariobangi South','kariobangi-south','Kariobangi South, Embakasi West, Nairobi',NULL,NULL,NULL,0,1),(602,1,599,3,'Mowlem','mowlem','Mowlem, Embakasi West, Nairobi',NULL,NULL,NULL,0,1),(603,1,599,3,'Donholm','donholm','Donholm, Embakasi West, Nairobi',NULL,NULL,NULL,0,1),(604,1,599,3,'Savannah','savannah','Savannah, Embakasi West, Nairobi',NULL,NULL,NULL,0,1),(605,1,511,2,'Makadara','makadara','Makadara, Nairobi',NULL,NULL,NULL,0,1),(606,1,605,3,'Buruburu','buruburu','Buruburu, Makadara, Nairobi',NULL,NULL,NULL,1,1),(607,1,605,3,'South B','south-b','South B, Makadara, Nairobi',NULL,NULL,NULL,1,1),(608,1,605,3,'Makongeni','makongeni','Makongeni, Makadara, Nairobi',NULL,NULL,NULL,0,1),(609,1,605,3,'Viwandani','viwandani','Viwandani, Makadara, Nairobi',NULL,NULL,NULL,0,1),(610,1,605,3,'Harambee','harambee','Harambee, Makadara, Nairobi',NULL,NULL,NULL,0,1),(611,1,605,3,'Industrial Area','industrial-area','Industrial Area, Makadara, Nairobi',NULL,NULL,NULL,0,1),(612,1,511,2,'Kamukunji','kamukunji','Kamukunji, Nairobi',NULL,NULL,NULL,0,1),(613,1,612,3,'Eastleigh','eastleigh','Eastleigh, Kamukunji, Nairobi',NULL,NULL,NULL,0,1),(614,1,612,3,'Pumwani','pumwani','Pumwani, Kamukunji, Nairobi',NULL,NULL,NULL,0,1),(615,1,612,3,'California','california','California, Kamukunji, Nairobi',NULL,NULL,NULL,0,1),(616,1,612,3,'Airbase','airbase','Airbase, Kamukunji, Nairobi',NULL,NULL,NULL,0,1),(617,1,612,3,'Kamukunji','kamukunji-2','Kamukunji, Kamukunji, Nairobi',NULL,NULL,NULL,0,1),(618,1,511,2,'Starehe','starehe','Starehe, Nairobi',NULL,NULL,NULL,0,1),(619,1,618,3,'Nairobi CBD','nairobi-cbd','Nairobi CBD, Starehe, Nairobi',NULL,NULL,NULL,0,1),(620,1,618,3,'Upper Hill','upper-hill','Upper Hill, Starehe, Nairobi',NULL,NULL,NULL,1,1),(621,1,618,3,'Ngara','ngara','Ngara, Starehe, Nairobi',NULL,NULL,NULL,0,1),(622,1,618,3,'Pangani','pangani','Pangani, Starehe, Nairobi',NULL,NULL,NULL,0,1),(623,1,618,3,'Ziwani','ziwani','Ziwani, Starehe, Nairobi',NULL,NULL,NULL,0,1),(624,1,618,3,'Kariokor','kariokor','Kariokor, Starehe, Nairobi',NULL,NULL,NULL,0,1),(625,1,511,2,'Mathare','mathare','Mathare, Nairobi',NULL,NULL,NULL,0,1),(626,1,625,3,'Mathare','mathare-2','Mathare, Mathare, Nairobi',NULL,NULL,NULL,0,1),(627,1,625,3,'Huruma','huruma','Huruma, Mathare, Nairobi',NULL,NULL,NULL,0,1),(628,1,625,3,'Mabatini','mabatini','Mabatini, Mathare, Nairobi',NULL,NULL,NULL,0,1);
/*!40000 ALTER TABLE `locations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `membership_tiers`
--

DROP TABLE IF EXISTS `membership_tiers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `membership_tiers` (
  `id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `rank_order` tinyint NOT NULL,
  `color_hex` char(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `max_active_ads` int unsigned DEFAULT NULL,
  `monthly_price` decimal(14,2) NOT NULL DEFAULT '0.00',
  `currency_code` char(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'KES',
  `perks` json DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `membership_tiers`
--

LOCK TABLES `membership_tiers` WRITE;
/*!40000 ALTER TABLE `membership_tiers` DISABLE KEYS */;
INSERT INTO `membership_tiers` VALUES (1,'bronze','Bronze Member',1,'#B45309','fa-medal',20,0.00,'KES','[\"20 active ads\", \"Standard support\"]'),(2,'silver','Silver Member',2,'#64748B','fa-award',75,1500.00,'KES','[\"75 active ads\", \"2 boosts / month\", \"Priority review\"]'),(3,'gold','Gold Member',3,'#D97706','fa-crown',NULL,4500.00,'KES','[\"Unlimited ads\", \"10 boosts / month\", \"Top of search\", \"Dedicated manager\"]');
/*!40000 ALTER TABLE `membership_tiers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `messages`
--

DROP TABLE IF EXISTS `messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `messages` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `conversation_id` bigint unsigned NOT NULL,
  `sender_id` bigint unsigned NOT NULL,
  `body` varchar(2000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `message_type` enum('text','system','offer') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'text',
  `read_at` datetime DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_msg_conv` (`conversation_id`,`id`),
  KEY `fk_msg_sender` (`sender_id`),
  CONSTRAINT `fk_msg_conv` FOREIGN KEY (`conversation_id`) REFERENCES `conversations` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_msg_sender` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `messages`
--

LOCK TABLES `messages` WRITE;
/*!40000 ALTER TABLE `messages` DISABLE KEYS */;
INSERT INTO `messages` VALUES (1,1,5,'Hi Brian, is the Kilimani apartment still available? Is the price negotiable?','text',NULL,'2026-10-17 20:23:00.842',NULL),(2,1,4,'Hello Wanjiru! Yes it is available. We can discuss on price after a viewing — are you free Saturday?','text',NULL,'2026-10-17 20:23:00.853',NULL),(3,1,5,'Saturday 11am works. Here is my pin: https://maps.google.com/?q=Kilimani','text',NULL,'2026-10-17 20:23:00.863',NULL),(4,2,5,'Hello, do you handle borehole pump repairs in Ruaka?','text',NULL,'2026-10-17 20:23:00.879',NULL),(5,3,1,'Is this still available?','text',NULL,'2026-10-18 18:35:42.413',NULL),(6,4,4,'Hey nataka this unit...is it still there?','text',NULL,'2026-10-19 21:35:53.935',NULL);
/*!40000 ALTER TABLE `messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notification_preferences`
--

DROP TABLE IF EXISTS `notification_preferences`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notification_preferences` (
  `user_id` bigint unsigned NOT NULL,
  `channel` enum('in_app','email','sms','push') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `enabled` tinyint(1) NOT NULL DEFAULT '1',
  PRIMARY KEY (`user_id`,`channel`,`type`),
  CONSTRAINT `fk_np_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notification_preferences`
--

LOCK TABLES `notification_preferences` WRITE;
/*!40000 ALTER TABLE `notification_preferences` DISABLE KEYS */;
/*!40000 ALTER TABLE `notification_preferences` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `type` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `body` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `icon` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `link_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `data` json DEFAULT NULL,
  `read_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_notif_user` (`user_id`,`read_at`,`created_at`),
  CONSTRAINT `fk_notif_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES (1,1,'welcome','Welcome to Vikao 🎉','Your account is ready. Post your first ad or start exploring homes, land and spaces.','fa-hand-sparkles','/sell.php',NULL,NULL,'2026-10-17 20:22:50'),(2,2,'welcome','Welcome to Vikao 🎉','Your account is ready. Post your first ad or start exploring homes, land and spaces.','fa-hand-sparkles','/sell.php',NULL,NULL,'2026-10-17 20:22:50'),(3,3,'welcome','Welcome to Vikao 🎉','Your account is ready. Post your first ad or start exploring homes, land and spaces.','fa-hand-sparkles','/sell.php',NULL,'2026-10-17 21:17:44','2026-10-17 20:22:50'),(4,4,'welcome','Welcome to Vikao 🎉','Your account is ready. Post your first ad or start exploring homes, land and spaces.','fa-hand-sparkles','/sell.php',NULL,'2026-10-17 21:20:20','2026-10-17 20:22:50'),(5,5,'welcome','Welcome to Vikao 🎉','Your account is ready. Post your first ad or start exploring homes, land and spaces.','fa-hand-sparkles','/sell.php',NULL,NULL,'2026-10-17 20:22:51'),(6,6,'welcome','Welcome to Vikao 🎉','Your account is ready. Post your first ad or start exploring homes, land and spaces.','fa-hand-sparkles','/sell.php',NULL,NULL,'2026-10-17 20:22:51'),(7,7,'welcome','Welcome to Vikao 🎉','Your account is ready. Post your first ad or start exploring homes, land and spaces.','fa-hand-sparkles','/sell.php',NULL,NULL,'2026-10-17 20:22:51'),(8,3,'ad_approved','Your ad is live 🎉','\"4 Bedroom Maisonette with DSQ in Runda Gardens\" was approved and is now visible to buyers.','fa-circle-check','/ad.php?id=63e30ace-0caf-4f27-aeac-a103291bb413',NULL,'2026-10-17 21:17:44','2026-10-17 20:22:51'),(9,4,'ad_approved','Your ad is live 🎉','\"Modern 2 Bedroom Apartment in Kilimani with Gym & Pool\" was approved and is now visible to buyers.','fa-circle-check','/ad.php?id=6cf96f4d-182d-47db-b624-082b8467bc7a',NULL,'2026-10-17 21:20:20','2026-10-17 20:22:52'),(10,5,'ad_approved','Your ad is live 🎉','\"Spacious Bedsitter to Let in Ruaka near Two Rivers\" was approved and is now visible to buyers.','fa-circle-check','/ad.php?id=36fec1a5-ba14-4eab-b78d-a3f1a56cefb0',NULL,NULL,'2026-10-17 20:22:52'),(11,6,'ad_approved','Your ad is live 🎉','\"3 Bedroom Bungalow for Rent in Milimani, Kisumu\" was approved and is now visible to buyers.','fa-circle-check','/ad.php?id=a92584c5-f839-4f20-96bd-6da9c359ad60',NULL,NULL,'2026-10-17 20:22:53'),(12,4,'ad_approved','Your ad is live 🎉','\"Grade A Office Space to Let in Westlands — 2,400 sq ft\" was approved and is now visible to buyers.','fa-circle-check','/ad.php?id=16e1889b-2b5d-4e3a-b642-742bb8de3c8d',NULL,'2026-10-17 21:20:20','2026-10-17 20:22:53'),(13,6,'ad_approved','Your ad is live 🎉','\"10,000 sq ft Godown for Sale on Mombasa Road\" was approved and is now visible to buyers.','fa-circle-check','/ad.php?id=ef66b7fd-0fc7-456f-b523-2e169d1836b0',NULL,NULL,'2026-10-17 20:22:54'),(14,3,'ad_approved','Your ad is live 🎉','\"Ground-floor Shop to Let on Moi Avenue, Nairobi CBD\" was approved and is now visible to buyers.','fa-circle-check','/ad.php?id=f21531ab-06e3-404e-8957-cf0b82ffe3b3',NULL,'2026-10-17 21:17:44','2026-10-17 20:22:54'),(15,5,'ad_approved','Your ad is live 🎉','\"1/8 Acre Plots in Kitengela — Ready Title Deeds\" was approved and is now visible to buyers.','fa-circle-check','/ad.php?id=22f12fd3-9c1d-4dbb-aad7-862ef0fa7ee0',NULL,NULL,'2026-10-17 20:22:55'),(16,6,'ad_approved','Your ad is live 🎉','\"5 Acres Agricultural Land for Lease in Naivasha\" was approved and is now visible to buyers.','fa-circle-check','/ad.php?id=dcb2a42a-bae8-426c-b039-5846ef60850c',NULL,NULL,'2026-10-17 20:22:55'),(17,3,'ad_approved','Your ad is live 🎉','\"Beachfront 3BR Villa in Diani with Private Pool\" was approved and is now visible to buyers.','fa-circle-check','/ad.php?id=f62faef3-8505-4147-bb3d-277db6e37e81',NULL,'2026-10-17 21:17:44','2026-10-17 20:22:56'),(18,4,'ad_approved','Your ad is live 🎉','\"Cosy 1BR Airbnb in Kilimani — Netflix & Fast Wi-Fi\" was approved and is now visible to buyers.','fa-circle-check','/ad.php?id=5e4b41e1-c7ad-4b67-9b93-723f5264be1e',NULL,'2026-10-17 21:20:20','2026-10-17 20:22:56'),(19,7,'ad_approved','Your ad is live 🎉','\"Licensed Plumber — Leaks, Installations & Borehole Pumps\" was approved and is now visible to buyers.','fa-circle-check','/ad.php?id=8144303a-7a10-42db-8b4a-e50322906690',NULL,NULL,'2026-10-17 20:22:57'),(20,7,'ad_approved','Your ad is live 🎉','\"Professional Movers — Homes & Offices, Fully Insured\" was approved and is now visible to buyers.','fa-circle-check','/ad.php?id=5b1f844c-5900-43aa-95cf-78df90e1716a',NULL,NULL,'2026-10-17 20:22:57'),(21,4,'new_message','New message from Wanjiru Mwangi','Modern 2 Bedroom Apartment in Kilimani with Gym & Pool — \"Hi Brian, is the Kilimani apartment still available? Is the price negotiable?\"','fa-comment-dots','/chats.php?c=1f5f7401-b471-4fc8-81ae-4e7f650b6068',NULL,'2026-10-17 21:20:15','2026-10-17 20:23:00'),(22,5,'new_message','New message from Brian Kiprono','Modern 2 Bedroom Apartment in Kilimani with Gym & Pool — \"Hello Wanjiru! Yes it is available. We can discuss on price after a viewing — a…\"','fa-comment-dots','/chats.php?c=1f5f7401-b471-4fc8-81ae-4e7f650b6068',NULL,NULL,'2026-10-17 20:23:00'),(23,7,'new_message','New message from Wanjiru Mwangi','Licensed Plumber — Leaks, Installations & Borehole Pumps — \"Hello, do you handle borehole pump repairs in Ruaka?\"','fa-comment-dots','/chats.php?c=2f9ee4c0-1d11-41a1-b95f-4629567d4725',NULL,NULL,'2026-10-17 20:23:00'),(24,8,'welcome','Welcome to Vikao 🎉','Your account is ready. Post your first ad or start exploring homes, land and spaces.','fa-hand-sparkles','/vikao/sell.php',NULL,'2026-10-17 20:33:02','2026-10-17 20:32:46'),(25,9,'welcome','Welcome to Vikao 🎉','Your account is ready. Post your first ad or start exploring homes, land and spaces.','fa-hand-sparkles','/vikao/sell.php',NULL,'2026-10-17 20:44:34','2026-10-17 20:36:07'),(26,8,'ad_approved','Your ad is live 🎉','\"Spacious 2 Bedroom Ruiru\" was approved and is now visible to buyers.','fa-circle-check','/vikao/ad.php?id=2b6ca1fd-ba57-4e1a-b688-1c188b0081d3',NULL,NULL,'2026-10-17 20:54:30'),(27,4,'ad_approved','Your ad is live 🎉','\"Co-working Desks Available in Upper Hill\" was approved and is now visible to buyers.','fa-circle-check','/vikao/ad.php?id=6559eeb0-5eb4-4adb-aebe-cf3dec68fa8d',NULL,NULL,'2026-10-17 22:05:15'),(28,5,'ad_approved','Your ad is live 🎉','\"3 Bedroom Townhouse for Sale in Syokimau\" was approved and is now visible to buyers.','fa-circle-check','/vikao/ad.php?id=80d7bed7-ab81-4a87-a7fa-5a85a6702b0a',NULL,NULL,'2026-10-17 22:05:16'),(29,3,'ad_approved','Your ad is live 🎉','\"4 Bedroom Maisonette with DSQ in Runda Gardens\" was approved and is now visible to buyers.','fa-circle-check','/vikao/ad.php?id=63e30ace-0caf-4f27-aeac-a103291bb413',NULL,NULL,'2026-10-17 22:05:17'),(30,3,'ad_approved','Your ad is live 🎉','\"Beachfront 3BR Villa in Diani with Private Pool\" was approved and is now visible to buyers.','fa-circle-check','/vikao/ad.php?id=f62faef3-8505-4147-bb3d-277db6e37e81',NULL,NULL,'2026-10-17 22:05:18'),(31,3,'ad_approved','Your ad is live 🎉','\"Ground-floor Shop to Let on Moi Avenue, Nairobi CBD\" was approved and is now visible to buyers.','fa-circle-check','/vikao/ad.php?id=f21531ab-06e3-404e-8957-cf0b82ffe3b3',NULL,NULL,'2026-10-17 22:05:20'),(32,4,'ad_approved','Your ad is live 🎉','\"Modern 2 Bedroom Apartment in Kilimani with Gym & Pool\" was approved and is now visible to buyers.','fa-circle-check','/vikao/ad.php?id=6cf96f4d-182d-47db-b624-082b8467bc7a',NULL,NULL,'2026-10-17 22:05:21'),(33,4,'ad_approved','Your ad is live 🎉','\"Cosy 1BR Airbnb in Kilimani — Netflix & Fast Wi-Fi\" was approved and is now visible to buyers.','fa-circle-check','/vikao/ad.php?id=5e4b41e1-c7ad-4b67-9b93-723f5264be1e',NULL,NULL,'2026-10-17 22:05:30'),(34,4,'ad_approved','Your ad is live 🎉','\"Grade A Office Space to Let in Westlands — 2,400 sq ft\" was approved and is now visible to buyers.','fa-circle-check','/vikao/ad.php?id=16e1889b-2b5d-4e3a-b642-742bb8de3c8d',NULL,NULL,'2026-10-17 22:05:32'),(35,5,'ad_approved','Your ad is live 🎉','\"1/8 Acre Plots in Kitengela — Ready Title Deeds\" was approved and is now visible to buyers.','fa-circle-check','/vikao/ad.php?id=22f12fd3-9c1d-4dbb-aad7-862ef0fa7ee0',NULL,NULL,'2026-10-17 22:05:33'),(36,5,'ad_approved','Your ad is live 🎉','\"Spacious Bedsitter to Let in Ruaka near Two Rivers\" was approved and is now visible to buyers.','fa-circle-check','/vikao/ad.php?id=36fec1a5-ba14-4eab-b78d-a3f1a56cefb0',NULL,NULL,'2026-10-17 22:05:34'),(37,6,'ad_approved','Your ad is live 🎉','\"5 Acres Agricultural Land for Lease in Naivasha\" was approved and is now visible to buyers.','fa-circle-check','/vikao/ad.php?id=dcb2a42a-bae8-426c-b039-5846ef60850c',NULL,NULL,'2026-10-17 22:05:35'),(38,6,'ad_approved','Your ad is live 🎉','\"10,000 sq ft Godown for Sale on Mombasa Road\" was approved and is now visible to buyers.','fa-circle-check','/vikao/ad.php?id=ef66b7fd-0fc7-456f-b523-2e169d1836b0',NULL,NULL,'2026-10-17 22:05:36'),(39,6,'ad_approved','Your ad is live 🎉','\"3 Bedroom Bungalow for Rent in Milimani, Kisumu\" was approved and is now visible to buyers.','fa-circle-check','/vikao/ad.php?id=a92584c5-f839-4f20-96bd-6da9c359ad60',NULL,NULL,'2026-10-17 22:05:36'),(40,7,'ad_approved','Your ad is live 🎉','\"Licensed Plumber — Leaks, Installations & Borehole Pumps\" was approved and is now visible to buyers.','fa-circle-check','/vikao/ad.php?id=8144303a-7a10-42db-8b4a-e50322906690',NULL,NULL,'2026-10-17 22:05:37'),(41,7,'ad_approved','Your ad is live 🎉','\"Professional Movers — Homes & Offices, Fully Insured\" was approved and is now visible to buyers.','fa-circle-check','/vikao/ad.php?id=5b1f844c-5900-43aa-95cf-78df90e1716a',NULL,NULL,'2026-10-17 22:05:39'),(42,10,'welcome','Welcome to Vikao 🎉','Your account is ready. Post your first ad or start exploring homes, land and spaces.','fa-hand-sparkles','/vikao/sell.php',NULL,'2026-11-11 20:29:05','2026-10-17 23:19:23'),(43,7,'new_message','New message from Vikao Official Store','Professional Movers — Homes & Offices, Fully Insured — \"Is this still available?\"','fa-comment-dots','/vikao/chats.php?c=81f97300-122b-451f-811f-31f3b442eb83',NULL,NULL,'2026-10-18 18:35:42'),(44,4,'order_paid','Reservation confirmed · VKO-261019-42268','We received KSh 185,000. Our team will contact you within 24 hours.','fa-receipt','/vikao/order.php?id=2ba00861-4d14-4d64-937d-b9568ee22c2b',NULL,NULL,'2026-10-19 21:26:33'),(45,1,'order_received','New reservation VKO-261019-42268','Brian Kiprono reserved \"5 bedroom Bungalow sitting on 3 acres , fronts tarmac +water tank.  Fully serviced @Mweiga\"','fa-bag-shopping','/vikao/pms/index.php',NULL,NULL,'2026-10-19 21:26:33'),(46,3,'new_message','New message from Brian Kiprono','Beachfront 3BR Villa in Diani with Private Pool — \"Hey nataka this unit...is it still there?\"','fa-comment-dots','/vikao/chats.php?c=fda41663-9b3e-4674-af01-26680248a8af',NULL,NULL,'2026-10-19 21:35:53'),(47,4,'ad_approved','Your ad is live 🎉','\"Beutiful 3 Bedroom in Thome\" was approved and is now visible to buyers.','fa-circle-check','/vikao/ad.php?id=ac8ce56c-cfc0-472c-89f8-006c83b9f7d3',NULL,NULL,'2026-10-19 21:57:37');
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_status_history`
--

DROP TABLE IF EXISTS `order_status_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_status_history` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint unsigned NOT NULL,
  `from_status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `to_status` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `note` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `actor` enum('customer','system','pms','payment') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'system',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_osh_order` (`order_id`),
  CONSTRAINT `fk_osh_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_status_history`
--

LOCK TABLES `order_status_history` WRITE;
/*!40000 ALTER TABLE `order_status_history` DISABLE KEYS */;
INSERT INTO `order_status_history` VALUES (1,1,NULL,'pending_payment','Order created','customer','2026-10-19 21:24:29'),(2,1,'pending_payment','paid','M-Pesa receipt S2PXH24R0R','payment','2026-10-19 21:26:33'),(3,2,NULL,'pending_payment','Order created','customer','2026-11-11 20:28:04');
/*!40000 ALTER TABLE `order_status_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `order_number` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `listing_id` bigint unsigned NOT NULL,
  `package_id` bigint unsigned DEFAULT NULL,
  `contact_name` varchar(160) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact_email` varchar(190) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `contact_phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_number` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `preferred_contact` enum('phone','email','whatsapp') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'phone',
  `preferred_viewing_date` date DEFAULT NULL,
  `notes` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `listing_snapshot` json NOT NULL,
  `package_snapshot` json DEFAULT NULL,
  `package_total` decimal(14,2) NOT NULL DEFAULT '0.00',
  `reservation_fee` decimal(14,2) NOT NULL,
  `amount_due` decimal(14,2) NOT NULL,
  `amount_paid` decimal(14,2) NOT NULL DEFAULT '0.00',
  `currency_code` char(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'KES',
  `status` enum('pending_payment','paid','processing','completed','cancelled','refunded','expired') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending_payment',
  `pms_sync_status` enum('pending','sent','acknowledged','failed') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `pms_reference` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `paid_at` datetime DEFAULT NULL,
  `cancelled_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uuid` (`uuid`),
  UNIQUE KEY `order_number` (`order_number`),
  KEY `idx_ord_user` (`user_id`,`created_at`),
  KEY `idx_ord_listing` (`listing_id`,`status`),
  KEY `idx_ord_status` (`status`),
  KEY `fk_ord_package` (`package_id`),
  CONSTRAINT `fk_ord_listing` FOREIGN KEY (`listing_id`) REFERENCES `listings` (`id`),
  CONSTRAINT `fk_ord_package` FOREIGN KEY (`package_id`) REFERENCES `listing_packages` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_ord_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'2ba00861-4d14-4d64-937d-b9568ee22c2b','VKO-261019-42268',4,21,19,'Brian Kiprono','brian@demo.vikao.io','+254712000222','33647557','whatsapp','2026-10-23','ABCD','{\"id\": 21, \"uuid\": \"64311ea1-52b3-48f6-b9d6-3be3666f3545\", \"cover\": \"uploads/listings/2026/10/21-f42c6dba034910f9-thumb.jpg\", \"price\": \"18500000.00\", \"title\": \"5 bedroom Bungalow sitting on 3 acres , fronts tarmac +water tank.  Fully serviced @Mweiga\", \"family\": \"residential\", \"currency\": \"KES\", \"location\": \"Kieni, Nyeri\", \"ref_code\": \"VK-B9QK3P\", \"deal_type\": \"sale\", \"price_suffix\": \"\"}','{\"id\": 19, \"name\": \"Wholesome Price\", \"is_active\": 1, \"listing_id\": 21, \"sort_order\": 0, \"description\": null, \"total_price\": \"18500000.00\", \"installments\": null, \"package_type\": \"outright\", \"deposit_amount\": null, \"is_recommended\": 1, \"duration_months\": null, \"installment_amount\": null}',18500000.00,185000.00,185000.00,185000.00,'KES','paid','sent',NULL,'2026-10-19 21:26:33',NULL,'2026-10-19 21:24:29','2026-10-19 21:26:33'),(2,'941449a8-7ed3-4e97-a032-064425c0f6f2','VKO-261111-13939',10,21,19,'Jam Wanderi','jamlickwanderi@gmail.com','+254724828952',NULL,'phone','2026-11-12',NULL,'{\"id\": 21, \"uuid\": \"64311ea1-52b3-48f6-b9d6-3be3666f3545\", \"cover\": \"uploads/listings/2026/10/21-f42c6dba034910f9-thumb.jpg\", \"price\": \"18500000.00\", \"title\": \"5 bedroom Bungalow sitting on 3 acres , fronts tarmac +water tank.  Fully serviced @Mweiga\", \"family\": \"residential\", \"currency\": \"KES\", \"location\": \"Kieni, Nyeri\", \"ref_code\": \"VK-B9QK3P\", \"deal_type\": \"sale\", \"price_suffix\": \"\"}','{\"id\": 19, \"name\": \"Wholesome Price\", \"is_active\": 1, \"listing_id\": 21, \"sort_order\": 0, \"description\": null, \"total_price\": \"18500000.00\", \"installments\": null, \"package_type\": \"outright\", \"deposit_amount\": null, \"is_recommended\": 1, \"duration_months\": null, \"installment_amount\": null}',18500000.00,185000.00,185000.00,0.00,'KES','pending_payment','pending',NULL,NULL,NULL,'2026-11-11 20:28:04','2026-11-11 20:28:04');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment_methods`
--

DROP TABLE IF EXISTS `payment_methods`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_methods` (
  `id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `country_id` smallint unsigned DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `is_simulated` tinyint(1) NOT NULL DEFAULT '0',
  `sort_order` smallint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`),
  KEY `fk_pm_country` (`country_id`),
  CONSTRAINT `fk_pm_country` FOREIGN KEY (`country_id`) REFERENCES `countries` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_methods`
--

LOCK TABLES `payment_methods` WRITE;
/*!40000 ALTER TABLE `payment_methods` DISABLE KEYS */;
INSERT INTO `payment_methods` VALUES (1,'mpesa','M-Pesa','mpesa',1,1,1,1),(2,'airtel_money','Airtel Money','airtel',1,0,0,2),(3,'card','Visa / Mastercard','card',NULL,0,0,3),(4,'bank_transfer','Bank Transfer','bank',NULL,0,0,4);
/*!40000 ALTER TABLE `payment_methods` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `order_id` bigint unsigned NOT NULL,
  `payment_method_id` tinyint unsigned NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `currency_code` char(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'KES',
  `payer_phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `merchant_request_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `checkout_request_id` varchar(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `provider_receipt` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `result_code` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `result_desc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('initiated','pending','success','failed','cancelled','timeout') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'initiated',
  `is_simulated` tinyint(1) NOT NULL DEFAULT '0',
  `request_payload` json DEFAULT NULL,
  `callback_payload` json DEFAULT NULL,
  `initiated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `completed_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uuid` (`uuid`),
  UNIQUE KEY `checkout_request_id` (`checkout_request_id`),
  UNIQUE KEY `provider_receipt` (`provider_receipt`),
  KEY `idx_pay_order` (`order_id`),
  KEY `idx_pay_status` (`status`),
  KEY `fk_pay_method` (`payment_method_id`),
  CONSTRAINT `fk_pay_method` FOREIGN KEY (`payment_method_id`) REFERENCES `payment_methods` (`id`),
  CONSTRAINT `fk_pay_order` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,'7958c492-6a92-4591-80ec-3ffaa853f6ff',1,1,185000.00,'KES','+254712000222','MR-E53FB50825','ws_CO_19102026212559819577','S2PXH24R0R','0','The service request is processed successfully.','success',1,'{\"Amount\": 185000, \"PartyA\": \"254712000222\", \"PhoneNumber\": \"254712000222\", \"TransactionDesc\": \"Vikao reservation\", \"TransactionType\": \"CustomerPayBillOnline\", \"AccountReference\": \"VKO-261019-42268\", \"BusinessShortCode\": \"174379\"}','{\"ResultCode\": 0, \"ResultDesc\": \"The service request is processed successfully.\", \"CallbackMetadata\": {\"Amount\": 185000, \"PhoneNumber\": \"+254712000222\", \"TransactionDate\": \"20261019212633\", \"MpesaReceiptNumber\": \"S2PXH24R0R\"}}','2026-10-19 21:25:59','2026-10-19 21:26:33');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pms_events`
--

DROP TABLE IF EXISTS `pms_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pms_events` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `event_type` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `aggregate_type` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `aggregate_id` bigint unsigned NOT NULL,
  `payload` json NOT NULL,
  `status` enum('pending','delivered','failed','acknowledged') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `attempts` tinyint unsigned NOT NULL DEFAULT '0',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `delivered_at` datetime DEFAULT NULL,
  `acknowledged_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_pms_status` (`status`,`created_at`),
  KEY `idx_pms_agg` (`aggregate_type`,`aggregate_id`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pms_events`
--

LOCK TABLES `pms_events` WRITE;
/*!40000 ALTER TABLE `pms_events` DISABLE KEYS */;
INSERT INTO `pms_events` VALUES (1,'listing.submitted','listing',1,'{\"title\": \"4 Bedroom Maisonette with DSQ in Runda Gardens\", \"user_id\": 3, \"listing_id\": 1}','delivered',1,'2026-10-17 20:22:51','2026-10-17 20:22:51',NULL),(2,'listing.submitted','listing',2,'{\"title\": \"Modern 2 Bedroom Apartment in Kilimani with Gym & Pool\", \"user_id\": 4, \"listing_id\": 2}','delivered',1,'2026-10-17 20:22:52','2026-10-17 20:22:52',NULL),(3,'listing.submitted','listing',3,'{\"title\": \"Spacious Bedsitter to Let in Ruaka near Two Rivers\", \"user_id\": 5, \"listing_id\": 3}','delivered',1,'2026-10-17 20:22:52','2026-10-17 20:22:52',NULL),(4,'listing.submitted','listing',4,'{\"title\": \"3 Bedroom Bungalow for Rent in Milimani, Kisumu\", \"user_id\": 6, \"listing_id\": 4}','delivered',1,'2026-10-17 20:22:53','2026-10-17 20:22:53',NULL),(5,'listing.submitted','listing',5,'{\"title\": \"Grade A Office Space to Let in Westlands — 2,400 sq ft\", \"user_id\": 4, \"listing_id\": 5}','delivered',1,'2026-10-17 20:22:53','2026-10-17 20:22:53',NULL),(6,'listing.submitted','listing',6,'{\"title\": \"10,000 sq ft Godown for Sale on Mombasa Road\", \"user_id\": 6, \"listing_id\": 6}','delivered',1,'2026-10-17 20:22:54','2026-10-17 20:22:54',NULL),(7,'listing.submitted','listing',7,'{\"title\": \"Ground-floor Shop to Let on Moi Avenue, Nairobi CBD\", \"user_id\": 3, \"listing_id\": 7}','delivered',1,'2026-10-17 20:22:54','2026-10-17 20:22:54',NULL),(8,'listing.submitted','listing',8,'{\"title\": \"1/8 Acre Plots in Kitengela — Ready Title Deeds\", \"user_id\": 5, \"listing_id\": 8}','delivered',1,'2026-10-17 20:22:55','2026-10-17 20:22:55',NULL),(9,'listing.submitted','listing',9,'{\"title\": \"5 Acres Agricultural Land for Lease in Naivasha\", \"user_id\": 6, \"listing_id\": 9}','delivered',1,'2026-10-17 20:22:55','2026-10-17 20:22:55',NULL),(10,'listing.submitted','listing',10,'{\"title\": \"Beachfront 3BR Villa in Diani with Private Pool\", \"user_id\": 3, \"listing_id\": 10}','delivered',1,'2026-10-17 20:22:56','2026-10-17 20:22:56',NULL),(11,'listing.submitted','listing',11,'{\"title\": \"Cosy 1BR Airbnb in Kilimani — Netflix & Fast Wi-Fi\", \"user_id\": 4, \"listing_id\": 11}','delivered',1,'2026-10-17 20:22:56','2026-10-17 20:22:56',NULL),(12,'listing.submitted','listing',12,'{\"title\": \"Licensed Plumber — Leaks, Installations & Borehole Pumps\", \"user_id\": 7, \"listing_id\": 12}','delivered',1,'2026-10-17 20:22:57','2026-10-17 20:22:57',NULL),(13,'listing.submitted','listing',13,'{\"title\": \"Professional Movers — Homes & Offices, Fully Insured\", \"user_id\": 7, \"listing_id\": 13}','delivered',1,'2026-10-17 20:22:57','2026-10-17 20:22:57',NULL),(14,'listing.submitted','listing',14,'{\"title\": \"3 Bedroom Townhouse for Sale in Syokimau\", \"user_id\": 5, \"listing_id\": 14}','delivered',1,'2026-10-17 20:22:58','2026-10-17 20:22:58',NULL),(15,'listing.submitted','listing',15,'{\"title\": \"Co-working Desks Available in Upper Hill\", \"user_id\": 4, \"listing_id\": 15}','delivered',1,'2026-10-17 20:22:58','2026-10-17 20:22:58',NULL),(16,'listing.submitted','listing',20,'{\"title\": \"Spacious 2 Bedroom Ruiru\", \"user_id\": 8, \"listing_id\": 20}','delivered',1,'2026-10-17 20:49:41','2026-10-17 20:49:41',NULL),(17,'listing.updated','listing',1,'{\"title\": \"4 Bedroom Maisonette with DSQ in Runda Gardens\", \"user_id\": 3, \"listing_id\": 1}','delivered',1,'2026-10-17 21:06:11','2026-10-17 21:06:11',NULL),(18,'listing.updated','listing',10,'{\"title\": \"Beachfront 3BR Villa in Diani with Private Pool\", \"user_id\": 3, \"listing_id\": 10}','delivered',1,'2026-10-17 21:12:12','2026-10-17 21:12:12',NULL),(19,'listing.updated','listing',7,'{\"title\": \"Ground-floor Shop to Let on Moi Avenue, Nairobi CBD\", \"user_id\": 3, \"listing_id\": 7}','delivered',1,'2026-10-17 21:15:19','2026-10-17 21:15:19',NULL),(20,'listing.updated','listing',2,'{\"title\": \"Modern 2 Bedroom Apartment in Kilimani with Gym & Pool\", \"user_id\": 4, \"listing_id\": 2}','delivered',1,'2026-10-17 21:24:07','2026-10-17 21:24:07',NULL),(21,'listing.updated','listing',15,'{\"title\": \"Co-working Desks Available in Upper Hill\", \"user_id\": 4, \"listing_id\": 15}','delivered',1,'2026-10-17 21:31:23','2026-10-17 21:31:23',NULL),(22,'listing.updated','listing',11,'{\"title\": \"Cosy 1BR Airbnb in Kilimani — Netflix & Fast Wi-Fi\", \"user_id\": 4, \"listing_id\": 11}','delivered',1,'2026-10-17 21:35:04','2026-10-17 21:35:04',NULL),(23,'listing.updated','listing',5,'{\"title\": \"Grade A Office Space to Let in Westlands — 2,400 sq ft\", \"user_id\": 4, \"listing_id\": 5}','delivered',1,'2026-10-17 21:37:33','2026-10-17 21:37:33',NULL),(24,'listing.updated','listing',8,'{\"title\": \"1/8 Acre Plots in Kitengela — Ready Title Deeds\", \"user_id\": 5, \"listing_id\": 8}','delivered',1,'2026-10-17 21:41:38','2026-10-17 21:41:38',NULL),(25,'listing.updated','listing',3,'{\"title\": \"Spacious Bedsitter to Let in Ruaka near Two Rivers\", \"user_id\": 5, \"listing_id\": 3}','delivered',1,'2026-10-17 21:43:29','2026-10-17 21:43:29',NULL),(26,'listing.updated','listing',14,'{\"title\": \"3 Bedroom Townhouse for Sale in Syokimau\", \"user_id\": 5, \"listing_id\": 14}','delivered',1,'2026-10-17 21:45:28','2026-10-17 21:45:28',NULL),(27,'listing.updated','listing',9,'{\"title\": \"5 Acres Agricultural Land for Lease in Naivasha\", \"user_id\": 6, \"listing_id\": 9}','delivered',1,'2026-10-17 21:53:03','2026-10-17 21:53:03',NULL),(28,'listing.updated','listing',6,'{\"title\": \"10,000 sq ft Godown for Sale on Mombasa Road\", \"user_id\": 6, \"listing_id\": 6}','delivered',1,'2026-10-17 21:56:23','2026-10-17 21:56:23',NULL),(29,'listing.updated','listing',4,'{\"title\": \"3 Bedroom Bungalow for Rent in Milimani, Kisumu\", \"user_id\": 6, \"listing_id\": 4}','delivered',1,'2026-10-17 21:57:46','2026-10-17 21:57:46',NULL),(30,'listing.updated','listing',12,'{\"title\": \"Licensed Plumber — Leaks, Installations & Borehole Pumps\", \"user_id\": 7, \"listing_id\": 12}','delivered',1,'2026-10-17 22:00:46','2026-10-17 22:00:46',NULL),(31,'listing.updated','listing',13,'{\"title\": \"Professional Movers — Homes & Offices, Fully Insured\", \"user_id\": 7, \"listing_id\": 13}','delivered',1,'2026-10-17 22:03:51','2026-10-17 22:03:51',NULL),(32,'order.paid','order',1,'{\"listing\": {\"id\": 21, \"uuid\": \"64311ea1-52b3-48f6-b9d6-3be3666f3545\", \"cover\": \"uploads/listings/2026/10/21-f42c6dba034910f9-thumb.jpg\", \"price\": \"18500000.00\", \"title\": \"5 bedroom Bungalow sitting on 3 acres , fronts tarmac +water tank.  Fully serviced @Mweiga\", \"family\": \"residential\", \"currency\": \"KES\", \"location\": \"Kieni, Nyeri\", \"ref_code\": \"VK-B9QK3P\", \"deal_type\": \"sale\", \"price_suffix\": \"\"}, \"package\": {\"id\": 19, \"name\": \"Wholesome Price\", \"is_active\": 1, \"listing_id\": 21, \"sort_order\": 0, \"description\": null, \"total_price\": \"18500000.00\", \"installments\": null, \"package_type\": \"outright\", \"deposit_amount\": null, \"is_recommended\": 1, \"duration_months\": null, \"installment_amount\": null}, \"currency\": \"KES\", \"customer\": {\"name\": \"Brian Kiprono\", \"email\": \"brian@demo.vikao.io\", \"phone\": \"+254712000222\", \"viewing_date\": \"2026-10-23\", \"preferred_contact\": \"whatsapp\"}, \"amount_paid\": 185000, \"order_number\": \"VKO-261019-42268\", \"mpesa_receipt\": \"S2PXH24R0R\"}','delivered',1,'2026-10-19 21:26:33','2026-10-19 21:26:33',NULL),(33,'listing.submitted','listing',22,'{\"title\": \"Beutiful 3 Bedroom in Thome\", \"user_id\": 4, \"listing_id\": 22}','delivered',1,'2026-10-19 21:51:12','2026-10-19 21:51:12',NULL);
/*!40000 ALTER TABLE `pms_events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `property_types`
--

DROP TABLE IF EXISTS `property_types`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `property_types` (
  `id` smallint unsigned NOT NULL AUTO_INCREMENT,
  `family` enum('residential','commercial','land') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(40) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'fa-building',
  `sort_order` smallint NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_ptype` (`family`,`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `property_types`
--

LOCK TABLES `property_types` WRITE;
/*!40000 ALTER TABLE `property_types` DISABLE KEYS */;
INSERT INTO `property_types` VALUES (1,'residential','Apartment','apartment','fa-building',0),(2,'residential','Bedsitter','bedsitter','fa-bed',1),(3,'residential','Block of Flats','block-of-flats','fa-city',2),(4,'residential','Bungalow','bungalow','fa-house',3),(5,'residential','Cottage','cottage','fa-house-chimney-window',4),(6,'residential','Duplex','duplex','fa-house-flag',5),(7,'residential','Farm House','farm-house','fa-wheat-awn',6),(8,'residential','Hostel / Student Room','hostel-student-room','fa-graduation-cap',7),(9,'residential','Maisonette','maisonette','fa-house-chimney',8),(10,'residential','Mansion','mansion','fa-landmark',9),(11,'residential','Penthouse','penthouse','fa-building-columns',10),(12,'residential','Servant Quarter (SQ)','servant-quarter-sq','fa-door-closed',11),(13,'residential','Single Room','single-room','fa-door-open',12),(14,'residential','Studio','studio','fa-couch',13),(15,'residential','Townhouse','townhouse','fa-house-chimney-user',14),(16,'residential','Villa','villa','fa-umbrella-beach',15),(17,'commercial','Ballroom','ballroom','fa-champagne-glasses',0),(18,'commercial','Banquet / Function Hall','banquet-function-hall','fa-people-group',1),(19,'commercial','Bar & Restaurant Space','bar-and-restaurant-space','fa-utensils',2),(20,'commercial','Church / Place of Worship','church-place-of-worship','fa-place-of-worship',3),(21,'commercial','Clinic / Medical Suite','clinic-medical-suite','fa-house-medical',4),(22,'commercial','Club / Lounge','club-lounge','fa-music',5),(23,'commercial','Co-working Space','co-working-space','fa-laptop-house',6),(24,'commercial','Cold Room','cold-room','fa-temperature-low',7),(25,'commercial','Commercial Building','commercial-building','fa-building',8),(26,'commercial','Complex','complex','fa-city',9),(27,'commercial','Conference Centre','conference-centre','fa-chalkboard-user',10),(28,'commercial','Data Centre / Server Room','data-centre-server-room','fa-server',11),(29,'commercial','Events Ground','events-ground','fa-tents',12),(30,'commercial','Factory','factory','fa-industry',13),(31,'commercial','Filling Station','filling-station','fa-gas-pump',14),(32,'commercial','Godown','godown','fa-warehouse',15),(33,'commercial','Guest House / Lodge','guest-house-lodge','fa-hotel',16),(34,'commercial','Hospital','hospital','fa-hospital',17),(35,'commercial','Hotel','hotel','fa-hotel',18),(36,'commercial','Kiosk','kiosk','fa-shop',19),(37,'commercial','Mall Space','mall-space','fa-bag-shopping',20),(38,'commercial','Mixed-use Building','mixed-use-building','fa-building-circle-arrow-right',21),(39,'commercial','Office','office','fa-briefcase',22),(40,'commercial','Open Space','open-space','fa-vector-square',23),(41,'commercial','Parking / Yard','parking-yard','fa-square-parking',24),(42,'commercial','Restaurant','restaurant','fa-utensils',25),(43,'commercial','Retail Space','retail-space','fa-cash-register',26),(44,'commercial','School / Institution','school-institution','fa-school',27),(45,'commercial','Shop','shop','fa-store',28),(46,'commercial','Showroom','showroom','fa-car',29),(47,'commercial','Stall','stall','fa-store-slash',30),(48,'commercial','Studio (Creative / Media)','studio-creative-media','fa-photo-film',31),(49,'commercial','Supermarket Space','supermarket-space','fa-cart-shopping',32),(50,'commercial','Warehouse','warehouse','fa-warehouse',33),(51,'commercial','Workshop / Garage','workshop-garage','fa-screwdriver-wrench',34),(52,'land','Agricultural / Farmland','agricultural-farmland','fa-wheat-awn',0),(53,'land','Beachfront Plot','beachfront-plot','fa-umbrella-beach',1),(54,'land','Commercial Plot','commercial-plot','fa-store',2),(55,'land','Gated Community Plot','gated-community-plot','fa-dungeon',3),(56,'land','Industrial Plot','industrial-plot','fa-industry',4),(57,'land','Institutional Plot','institutional-plot','fa-school',5),(58,'land','Mixed-use Plot','mixed-use-plot','fa-layer-group',6),(59,'land','Quarry / Mining Land','quarry-mining-land','fa-hill-rockslide',7),(60,'land','Ranch','ranch','fa-cow',8),(61,'land','Residential Plot','residential-plot','fa-house',9),(62,'land','Riverside / Lakeside Land','riverside-lakeside-land','fa-water',10),(63,'land','Serviced Plot','serviced-plot','fa-faucet',11);
/*!40000 ALTER TABLE `property_types` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `push_devices`
--

DROP TABLE IF EXISTS `push_devices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `push_devices` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `platform` enum('ios','android','web') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_used_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_push_token` (`token`(255)),
  KEY `fk_push_user` (`user_id`),
  CONSTRAINT `fk_push_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `push_devices`
--

LOCK TABLES `push_devices` WRITE;
/*!40000 ALTER TABLE `push_devices` DISABLE KEYS */;
/*!40000 ALTER TABLE `push_devices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `rate_limits`
--

DROP TABLE IF EXISTS `rate_limits`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rate_limits` (
  `bucket` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `hits` int unsigned NOT NULL DEFAULT '0',
  `window_ends` datetime NOT NULL,
  PRIMARY KEY (`bucket`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rate_limits`
--

LOCK TABLES `rate_limits` WRITE;
/*!40000 ALTER TABLE `rate_limits` DISABLE KEYS */;
INSERT INTO `rate_limits` VALUES ('chat:4',1,'2026-10-19 21:36:53'),('login:102.206.112.53',1,'2026-12-26 20:31:21'),('login:102.206.113.198',1,'2026-11-07 08:27:58'),('login:102.206.114.251',2,'2026-10-19 21:25:06'),('login:102.206.114.252',3,'2026-10-17 22:14:39'),('login:197.248.186.37',2,'2026-11-11 20:35:33'),('post:3',4,'2026-10-17 22:05:41'),('post:4',1,'2026-10-19 22:51:11'),('post:5',3,'2026-10-17 22:41:37'),('post:6',3,'2026-10-17 22:53:02'),('post:7',2,'2026-10-17 23:00:45'),('post:8',1,'2026-10-17 21:49:40'),('register:102.206.114.252',2,'2026-10-17 21:32:46'),('register:197.248.155.195',1,'2026-10-18 00:19:23'),('stk:4',1,'2026-10-19 21:30:59');
/*!40000 ALTER TABLE `rate_limits` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `saved_searches`
--

DROP TABLE IF EXISTS `saved_searches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `saved_searches` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `query` json NOT NULL,
  `notify` tinyint(1) NOT NULL DEFAULT '1',
  `last_notified_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `fk_ss_user` (`user_id`),
  CONSTRAINT `fk_ss_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `saved_searches`
--

LOCK TABLES `saved_searches` WRITE;
/*!40000 ALTER TABLE `saved_searches` DISABLE KEYS */;
/*!40000 ALTER TABLE `saved_searches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_badges`
--

DROP TABLE IF EXISTS `user_badges`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_badges` (
  `user_id` bigint unsigned NOT NULL,
  `badge_id` smallint unsigned NOT NULL,
  `awarded_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `expires_at` datetime DEFAULT NULL,
  PRIMARY KEY (`user_id`,`badge_id`),
  KEY `fk_ub_badge` (`badge_id`),
  CONSTRAINT `fk_ub_badge` FOREIGN KEY (`badge_id`) REFERENCES `badges` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_ub_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_badges`
--

LOCK TABLES `user_badges` WRITE;
/*!40000 ALTER TABLE `user_badges` DISABLE KEYS */;
INSERT INTO `user_badges` VALUES (1,1,'2026-10-17 20:22:50',NULL),(1,3,'2026-10-17 20:22:50',NULL),(3,1,'2026-10-17 20:22:51',NULL),(3,2,'2026-10-17 20:22:51',NULL),(4,1,'2026-10-17 20:22:51',NULL),(6,1,'2026-10-17 20:22:51',NULL),(6,2,'2026-10-17 20:22:51',NULL),(7,1,'2026-10-17 20:22:51',NULL),(10,1,'2026-10-17 23:19:23',NULL),(10,2,'2026-10-17 23:19:23',NULL);
/*!40000 ALTER TABLE `user_badges` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_oauth_accounts`
--

DROP TABLE IF EXISTS `user_oauth_accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_oauth_accounts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `provider` enum('google','apple','facebook') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `provider_user_id` varchar(191) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `provider_email` varchar(190) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `access_token_enc` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `refresh_token_enc` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `token_expires_at` datetime DEFAULT NULL,
  `raw_profile` json DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_oauth_provider` (`provider`,`provider_user_id`),
  UNIQUE KEY `uq_oauth_user_provider` (`user_id`,`provider`),
  CONSTRAINT `fk_oauth_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_oauth_accounts`
--

LOCK TABLES `user_oauth_accounts` WRITE;
/*!40000 ALTER TABLE `user_oauth_accounts` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_oauth_accounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_tokens`
--

DROP TABLE IF EXISTS `user_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `type` enum('remember','api','password_reset','email_verify','phone_otp') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `token_hash` char(64) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `device_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `token_hash` (`token_hash`),
  KEY `idx_tok_user` (`user_id`,`type`),
  CONSTRAINT `fk_tok_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_tokens`
--

LOCK TABLES `user_tokens` WRITE;
/*!40000 ALTER TABLE `user_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_type` enum('normal','official') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'normal',
  `role` enum('user','staff','admin') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'user',
  `first_name` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_name` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `display_name` varchar(120) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(190) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone_country_id` smallint unsigned DEFAULT NULL,
  `password_hash` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar_url` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bio` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `location_id` int unsigned DEFAULT NULL,
  `membership_tier_id` tinyint unsigned DEFAULT NULL,
  `membership_expires_at` datetime DEFAULT NULL,
  `email_verified_at` datetime DEFAULT NULL,
  `phone_verified_at` datetime DEFAULT NULL,
  `status` enum('active','suspended','banned','pending') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `locale` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'en-KE',
  `theme` enum('system','light','dark') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'system',
  `last_login_at` datetime DEFAULT NULL,
  `last_seen_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uuid` (`uuid`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `uq_users_phone` (`phone`),
  KEY `idx_users_type` (`account_type`),
  KEY `fk_users_tier` (`membership_tier_id`),
  KEY `fk_users_loc` (`location_id`),
  KEY `fk_users_country` (`phone_country_id`),
  CONSTRAINT `fk_users_country` FOREIGN KEY (`phone_country_id`) REFERENCES `countries` (`id`),
  CONSTRAINT `fk_users_loc` FOREIGN KEY (`location_id`) REFERENCES `locations` (`id`),
  CONSTRAINT `fk_users_tier` FOREIGN KEY (`membership_tier_id`) REFERENCES `membership_tiers` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2dd35280-ddf8-47a1-8992-c435adf2dee3','official','admin','Vikao','Official Store','Vikao Official Store','official@vikao.io','+254700100200',1,'$2y$10$x4EgFNtnBr/17NZB26Kd..DnP9WVWYzyYN6ABfEx9KSRbTrot3rRy',NULL,NULL,NULL,3,'2027-10-17 20:22:50','2026-10-17 20:22:50',NULL,'active','en-KE','dark','2026-10-19 17:40:27','2026-10-19 17:45:13','2026-10-17 20:22:50','2026-10-19 17:45:13',NULL),(2,'842fd146-f3b5-4dff-8cdf-b965b5dae160','normal','staff','Pms','Reviewer','PMS Reviewer','pms@vikao.io','+254700100201',1,'$2y$10$9l6CQJohCUOoNuMaPYdgk.zdk5hTAo8YpKBTQl8fgrBErxt2Oc7tO',NULL,NULL,NULL,3,'2027-10-17 20:22:50',NULL,NULL,'active','en-KE','system','2026-10-17 22:08:03','2026-10-17 22:08:03','2026-10-17 20:22:50','2026-10-17 22:08:03',NULL),(3,'fd7f6869-4e88-4272-999b-e0aed8cfe867','normal','user','Amina','Hassan','Amina Hassan','amina@demo.vikao.io','+254712000111',1,'$2y$10$7xeJz/9bXR6F/qsshWI7m.6BwrBr31OlvCHLy/NK4NYi0erXcM0ne',NULL,NULL,NULL,3,'2027-10-17 20:22:50',NULL,NULL,'active','en-KE','light','2026-10-17 21:16:35','2026-10-17 21:16:35','2026-10-17 20:22:50','2026-10-17 21:17:49',NULL),(4,'c42f84b2-198a-45f0-a19d-4e01c27301b2','normal','user','Brian','Kiprono','Brian Kiprono','brian@demo.vikao.io','+254712000222',1,'$2y$10$jUvEf1JFzioKHH4eHZmhq.fnc9HAfKHBdKCKKnWn3LSGo/esIBIgm',NULL,NULL,NULL,2,'2027-10-17 20:22:50',NULL,NULL,'active','en-KE','light','2026-10-19 21:15:12','2026-10-19 21:59:50','2026-10-17 20:22:50','2026-10-19 21:59:50',NULL),(5,'6f6523a0-3c73-4a3b-b910-feddc754f3d6','normal','user','Wanjiru','Mwangi','Wanjiru Mwangi','wanjiru@demo.vikao.io','+254712000333',1,'$2y$10$F0dRCfCciKZF87C4ZiJIZ.dAw/g/yb8iLLcQ1t6F4nwIJ1Bbht.l6',NULL,NULL,NULL,1,'2027-10-17 20:22:51',NULL,NULL,'active','en-KE','system','2026-10-17 21:46:55','2026-10-17 21:48:58','2026-10-17 20:22:51','2026-10-17 21:48:58',NULL),(6,'c0eeabc4-49f7-46e7-bc04-8b748b86d7c1','normal','user','Otieno','Ouma','Otieno Ouma','otieno@demo.vikao.io','+254712000444',1,'$2y$10$oZiiD1yISqfDkg9teRHCZ.B1oclyuwmgnUmniMXJtMDIrtCQb4IVy',NULL,NULL,NULL,2,'2027-10-17 20:22:51',NULL,NULL,'active','en-KE','system','2026-10-17 21:51:09','2026-10-17 21:57:45','2026-10-17 20:22:51','2026-10-17 21:57:45',NULL),(7,'183870b5-51b9-491e-bbf5-37d398394b78','normal','user','Kevin','Mutua','Kevin Mutua','kevin@demo.vikao.io','+254712000555',1,'$2y$10$hWowaNLRPjH0evune/TAO.wh64a0Rv7ZC9e/cf9RO.S5ndG7MU8ea',NULL,NULL,NULL,3,'2027-10-17 20:22:51',NULL,NULL,'active','en-KE','system','2026-10-17 21:58:09','2026-10-17 22:03:51','2026-10-17 20:22:51','2026-10-17 22:03:51',NULL),(8,'5a66bdbc-e9d7-4224-a521-2d84eec9edcb','normal','user','Msonyi','Eliud','Msonyi Eliud','msonyieliud@gmail.com','+254711235021',1,'$2y$10$COhdZMLvC2K6o96TGM2wTe8pVXG9vd5nC3kW09VlFjc/q/gAz021S',NULL,NULL,NULL,1,'2027-10-17 20:32:46',NULL,NULL,'active','en-KE','dark','2026-10-17 20:32:46','2026-10-17 20:59:13','2026-10-17 20:32:46','2026-10-17 20:59:13',NULL),(9,'d9c03e10-757b-4b55-b888-94a106342369','normal','user','Mzee','Moja','Mzee Moja','mzeemoja99@gmail.com','+254711235023',1,'$2y$10$kUgOOBg4T9/no0tflvwQEezMc3gCtVbKjMM78FeOEQewyOnkbmskW',NULL,NULL,NULL,3,'2027-10-17 20:36:07',NULL,NULL,'active','en-KE','system','2026-10-18 18:44:25','2026-10-18 19:09:58','2026-10-17 20:36:07','2026-10-18 19:09:58',NULL),(10,'c3a64479-9b4d-4d7b-8c1c-d95bfcba0b71','normal','user','Jam','Wanderi','Jam Wanderi','jamlickwanderi@gmail.com','+254724828952',1,'$2y$10$.JLjKEg/e8cXmXJYMceLQemT8Y/hngeb8D8FERu1297gg8J0yTzIW',NULL,NULL,185,3,'2027-11-12 21:44:37',NULL,NULL,'active','en-KE','system','2026-11-11 20:25:37','2026-11-11 20:28:03','2026-10-17 23:19:23','2026-11-12 21:44:37',NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-29 18:33:47
