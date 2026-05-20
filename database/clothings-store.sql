-- MySQL dump 10.13  Distrib 8.0.36, for Linux (x86_64)
--
-- Host: 139.180.213.183    Database: clothings-store
-- ------------------------------------------------------
-- Server version	8.0.40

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
-- Table structure for table `admins`
--

DROP TABLE IF EXISTS `admins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admins` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `avatar` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `birthday` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `gender` tinyint NOT NULL,
  `phone_number` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `remember_token` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `level` int NOT NULL,
  `status` tinyint NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `admins_email_unique` (`email`),
  UNIQUE KEY `admins_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admins`
--

LOCK TABLES `admins` WRITE;
/*!40000 ALTER TABLE `admins` DISABLE KEYS */;
INSERT INTO `admins` VALUES (1,'157202302220191026000342g6LFGCz0rHPe8DIkAnwD4QBmgw1UFu4LQn1JAPoK.jpg','Nguyễn Việt Hà','2023-01-01',1,'19001900','Ha Noi','info.shoesstore@gmail.com','$2y$10$4edleQ7FIcS8PthADtoE.uiy3SBXgEcRg0cNNLMbJKRudJkVsRMC2',NULL,1,1,'2025-04-28 07:09:23','2025-04-28 07:09:23'),(2,'171435350920240429081829wPt5OiGWqtqUbz4D4XaYDOALzoIjP9CPoq9o9P3o.jpg','Nguyễn Thị Phương Thảo','2000-10-28',0,'0981910437','Hải Dương','phuongthao@gmail.com','$2y$10$L/5hmAWQOJRgADlfd67aeuhWdLWHWLapA2fldMeq2ZQADM31joLsu',NULL,0,1,'2025-04-22 09:19:52','2025-04-22 09:19:52'),(3,'171435342320240429081703o2Vqq5IzeZbO7LxPn5dVg91R0NZZ52rAoqdhhBFQ.jpg','Lê thị ngọc Khánh','2004-06-22',0,'092218123','Hà Nội','ngockhanh@gmail.com','$2y$10$va0xLJTvUppIdgJMbVYC8OSFymov8oe6UdJriSSgEgMpsXTI9A3hK',NULL,0,1,'2025-03-27 01:11:13','2025-03-27 01:11:13'),(4,'157202302220191026000342g6LFGCz0rHPe8DIkAnwD4QBmgw1UFu4LQn1JAPoK.jpg','Hoàng Tú Anh','2023-01-01',1,'19001900','Ha Noi','admin@gmail.com','$2y$10$4edleQ7FIcS8PthADtoE.uiy3SBXgEcRg0cNNLMbJKRudJkVsRMC2',NULL,1,1,'2025-04-02 01:56:28','2025-04-02 01:56:28'),(18,'171435779920240429092959EBAL6TPlxwhCPUqRcbGWdyQHEM69jfnrD4Hm2fjl.jpg','Đặng Văn Hùng','2002-10-17 00:00:00',1,'0987145376','Hải Dương','vanhung123@gmail.com','$2y$10$yiZD7YimtK1k/g9ti5iVveOoPiUDHBFUmlegUUAdJlxqfmNNyG4tO',NULL,0,1,'2025-03-22 06:08:44','2025-03-22 06:08:44');
/*!40000 ALTER TABLE `admins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `colors`
--

DROP TABLE IF EXISTS `colors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `colors` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `code` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `colors`
--

LOCK TABLES `colors` WRITE;
/*!40000 ALTER TABLE `colors` DISABLE KEYS */;
INSERT INTO `colors` VALUES (1,'Đỏ','#ff4040','2025-01-26 14:33:54','2025-01-26 14:33:54'),(2,'Xanh','#3399ff','2025-04-29 15:41:45','2025-04-29 15:41:45'),(3,'Vàng','#ffff66','2025-02-06 10:47:08','2025-02-06 10:47:08'),(4,'Đen','#101010','2025-03-08 06:50:23','2025-03-08 06:50:23'),(5,'Xám','#dddddd','2025-04-13 01:50:31','2025-04-13 01:50:31'),(6,'Nâu','#8b0000','2025-03-13 12:41:31','2025-03-13 12:41:31'),(7,'Cam','#ff7f50','2025-02-21 09:56:02','2025-02-21 09:56:02'),(8,'Hồng','#f6546a','2025-02-12 11:35:37','2025-02-12 11:35:37'),(9,'Trắng','#ffffff','2025-02-28 04:10:01','2025-02-28 04:10:01'),(10,'Tím','#ff80ed','2025-02-13 10:03:18','2025-02-13 10:03:18');
/*!40000 ALTER TABLE `colors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contacts`
--

DROP TABLE IF EXISTS `contacts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `contacts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `phone_number` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci NOT NULL,
  `content` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contacts`
--

LOCK TABLES `contacts` WRITE;
/*!40000 ALTER TABLE `contacts` DISABLE KEYS */;
INSERT INTO `contacts` VALUES (1,'NguyenVietHa','0793330769','rerer','2025-02-12 13:46:24','2025-02-12 13:46:24'),(2,'g','079','hh','2025-03-24 14:42:08','2025-03-24 14:42:08');
/*!40000 ALTER TABLE `contacts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customers`
--

DROP TABLE IF EXISTS `customers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customers` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `birthday` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `gender` tinyint NOT NULL,
  `phone_number` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `score_awards` double(8,2) NOT NULL DEFAULT '0.00',
  `money_payment_transactions` double(8,2) NOT NULL DEFAULT '0.00',
  `remember_token` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `status` tinyint NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `email` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`,`phone_number`),
  UNIQUE KEY `customers_phone_number_unique` (`phone_number`)
) ENGINE=InnoDB AUTO_INCREMENT=66 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'Tươi','1997-08-13',0,'0868563617','số 11a Ngõ 282 Nguyễn Huy Tưởng','$2y$10$4edleQ7FIcS8PthADtoE.uiy3SBXgEcRg0cNNLMbJKRudJkVsRMC2',18.00,908.00,NULL,1,'2025-04-03 22:07:18','2025-04-03 22:07:18',NULL),(2,'Trần Thị Hằng','1994-01-19',0,'0914394493','Tây Mỗ Nam Từ Liêm Hà Nội','$2y$10$3URPd2aMEgvp/2mRj15hce.SGoPoAEVRrGNRv7Bds0m8.MEI1Gv/y',3.00,159.00,NULL,1,'2025-03-11 02:11:35','2025-03-11 02:11:35',NULL),(64,'Nguyen Viet Ha','2002-12-17',1,'0793330769','Hải Dương','$2y$10$EgRKwJ5CbjQYBEcYuTbl7OnL/.v7BpxdbSJsLJ2QXbZHgbdWFmJ9O',36.00,1819.00,'V8wn3Vp6mK82ZS6qpmJOlaW3xqpQj8xWZydwmxXSM9Wk0m8FnoaHYvk5Zson',1,'2025-03-08 16:36:03','2025-03-08 16:36:03','haviet1712@gmail.com'),(65,'Nguyễn Văn A','1990-08-30',1,'0981248222','Hà Nội','$2y$10$o9WJR33ATaq40AN7QZmpsOq10fEazgAYESjF8FcXS84oy3aKdm0dC',0.00,0.00,'JHvYJTDjbtTKZoMMsr2oXc7kOl3B3snAuFSKE19fycHPBDlK80gR8z8vfxRb',1,'2025-01-07 04:25:29','2025-01-07 04:25:29','gieomamsusong@gmail.com');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `manufacturers`
--

DROP TABLE IF EXISTS `manufacturers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `manufacturers` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `slug` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `link` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `manufacturers`
--

LOCK TABLES `manufacturers` WRITE;
/*!40000 ALTER TABLE `manufacturers` DISABLE KEYS */;
INSERT INTO `manufacturers` VALUES (1,'Adidas','adidas','adidas','2025-03-12 20:19:16','2025-03-12 20:19:16'),(2,'Nike','nike','Nike','2025-04-06 16:19:55','2025-04-06 16:19:55'),(3,'Việt Nam','viet-nam','Việt Nam','2025-01-26 20:41:49','2025-01-26 20:41:49');
/*!40000 ALTER TABLE `manufacturers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `product_id` int unsigned NOT NULL,
  `size_id` int NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `slug` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `code` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `quantity` int NOT NULL DEFAULT '0',
  `price` double(8,2) NOT NULL,
  `price_sale` double(8,2) NOT NULL,
  `status` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `product_id` (`product_id`),
  KEY `size_id` (`size_id`),
  CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `orders_fk_transaction` FOREIGN KEY (`order_id`) REFERENCES `transactions` (`order_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=353 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (237,'ORD202404240001519MV',571,6,'Áo kiểu cổ trụ thắt nơ tay cánh tiên','ao-kieu-co-tru-that-no-tay-canh-tien-1713891606','C0BVH104023STR',1,500.00,400.00,1,'2025-03-24 06:29:18','2025-03-24 06:29:18'),(238,'ORD20240424223402TDH',578,5,'Áo cardigan phối viền thắt nơ','ao-cardigan-phoi-vien-that-no-1713892017','FAVT021424SHOLA',1,500.00,400.00,1,'2025-04-04 18:21:08','2025-04-04 18:21:08'),(240,'ORD202404282240242YT',578,3,'Áo cardigan phối viền thắt nơ','ao-cardigan-phoi-vien-that-no-1713892017','FAVT021424SHOLA',1,500.00,400.00,0,'2025-04-13 00:17:45','2025-04-13 00:17:45'),(241,'ORD20240429093524XS5',579,3,'Đầm babydoll tay dài cổ sơ mi','dam-babydoll-tay-dai-co-so-mi-1713892065','CBVH014824SDE',1,600.00,404.00,1,'2025-04-19 18:25:26','2025-04-19 18:25:26'),(242,'ORD20240429093524XS5',581,4,'Áo Polo Nam Cotton','ao-polo-nam-cotton-1714026323','APC24089',1,200.00,199.00,1,'2025-04-28 19:13:54','2025-04-28 19:13:54'),(243,'ORD20240429093554MH2',576,3,'Đầm midi linen 2 dây thắt nơ vai','dam-midi-linen-2-day-that-no-vai-1713891920','FAQH012424SNAN',1,500.00,400.00,1,'2025-01-23 16:53:15','2025-01-23 16:53:15'),(244,'ORD20240429093703GAW',568,3,'Đầm midi form suông sát nách thắt nơ lưng','dam-midi-form-suong-sat-nach-that-no-lung-1713886776','CBLH073023SDE',1,1000.00,416.00,1,'2025-01-01 02:44:31','2025-01-01 02:44:31'),(246,'ORD20240429100723SEJ',578,5,'Áo cardigan phối viền thắt nơ','ao-cardigan-phoi-vien-that-no-1713892017','FAVT021424SHOLA',1,500.00,400.00,1,'2025-02-22 11:02:52','2025-02-22 11:02:52'),(247,'ORD20240429100744ZRH',581,1,'Áo Polo Nam Cotton','ao-polo-nam-cotton-1714026323','APC24089',2,200.00,199.00,1,'2025-01-22 23:00:51','2025-01-22 23:00:51'),(248,'ORD20240429102501W9R',581,4,'Váy trẻ em - nữ cá tính','ao-polo-nam-cotton-1714026323','APC24089',1,200.00,199.00,0,'2025-03-14 09:55:37','2025-03-14 09:55:37'),(250,'ORD20240429102501W9R',570,2,'Quần short jean form basic 2 túi','quan-short-jean-form-basic-2-tui-1713890116','FAQJ041924XLDE',1,800.00,590.00,0,'2025-02-26 04:35:36','2025-02-26 04:35:36'),(251,'ORD20240429104239DVP',581,4,'Váy trẻ em - nữ cá tính','ao-polo-nam-cotton-1714026323','APC24089',1,200.00,199.00,1,'2025-03-05 17:11:11','2025-03-05 17:11:11'),(253,'ORD20240429104239DVP',570,2,'Quần short jean form basic 2 túi','quan-short-jean-form-basic-2-tui-1713890116','FAQJ041924XLDE',1,800.00,590.00,1,'2025-01-31 00:09:06','2025-01-31 00:09:06'),(254,'ORD20240429172607PJR',580,4,'Đầm babydoll tay dài cổ sơ mi','dam-babydoll-tay-dai-co-so-mi-1713892086','CBVH014824SKE',1,600.00,404.00,1,'2025-03-20 21:11:57','2025-03-20 21:11:57'),(255,'ORD20240429173821U2H',579,3,'Đầm babydoll tay dài cổ sơ mi','dam-babydoll-tay-dai-co-so-mi-1713892065','CBVH014824SDE',1,600.00,404.00,1,'2025-03-06 09:32:32','2025-03-06 09:32:32'),(256,'ORD20240429173923KLD',578,6,'Áo cardigan phối viền thắt nơ','ao-cardigan-phoi-vien-that-no-1713892017','FAVT021424SHOLA',1,500.00,400.00,1,'2025-03-27 08:06:48','2025-03-27 08:06:48'),(257,'ORD2024042918005917Q',575,5,'Đầm midi linen 2 dây thắt nơ vai','dam-midi-linen-2-day-that-no-vai-1713891891','FAQH012424SLA',3,500.00,400.00,1,'2025-04-24 11:56:28','2025-04-24 11:56:28'),(258,'ORD202404291818232ZP',578,6,'Áo cardigan phối viền thắt nơ','ao-cardigan-phoi-vien-that-no-1713892017','FAVT021424SHOLA',1,500.00,400.00,0,'2025-03-13 11:21:57','2025-03-13 11:21:57'),(259,'ORD20240512171308M99',578,1,'Áo cardigan phối viền thắt nơ','ao-cardigan-phoi-vien-that-no-1713892017','FAVT021424SHOLA',1,500.00,400.00,0,'2025-01-17 21:00:23','2025-01-17 21:00:23'),(260,'ORD20240517124131NZH',584,3,'Balo da trơn','balo-da-tron-1714895486','51A1351',5,300.00,280.00,1,'2025-04-20 22:56:01','2025-04-20 22:56:01'),(261,'ORD20240517124131NZH',589,3,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715508545','12G1532',1,250.00,240.00,1,'2025-01-20 03:39:04','2025-01-20 03:39:04'),(262,'ORD20240517124213UCU',587,4,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715507335','17E3978',1,250.00,220.00,1,'2025-01-06 21:27:13','2025-01-06 21:27:13'),(263,'ORD20240517124251Y6I',586,4,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715506368','17E3900',1,250.00,220.00,1,'2025-04-03 00:18:52','2025-04-03 00:18:52'),(264,'ORD20240518144436PMB',587,3,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715507335','17E3978',1,250.00,220.00,0,'2025-03-24 09:12:45','2025-03-24 09:12:45'),(265,'ORD20240518144436PMB',578,5,'Áo cardigan phối viền thắt nơ','ao-cardigan-phoi-vien-that-no-1713892017','FAVT021424SHOLA',1,500.00,400.00,0,'2025-01-16 21:07:13','2025-01-16 21:07:13'),(266,'ORD20240518161446MRM',587,3,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715507335','17E3978',1,250.00,220.00,0,'2025-03-14 05:57:47','2025-03-14 05:57:47'),(267,'ORD20240518161446MRM',578,5,'Áo cardigan phối viền thắt nơ','ao-cardigan-phoi-vien-that-no-1713892017','FAVT021424SHOLA',1,500.00,400.00,0,'2025-03-15 14:27:18','2025-03-15 14:27:18'),(268,'ORD20240519142057SNN',585,1,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715506062','17E3986',1,250.00,220.00,0,'2025-02-01 06:23:13','2025-02-01 06:23:13'),(269,'ORD20240720170311UJT',587,4,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715507335','17E3978',2,250.00,220.00,0,'2025-02-25 12:34:11','2025-02-25 12:34:11'),(270,'ORD20240720170328CK5',587,4,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715507335','17E3978',2,250.00,220.00,0,'2025-03-05 19:41:15','2025-03-05 19:41:15'),(271,'ORD20240720170746KPI',587,4,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715507335','17E3978',2,250.00,220.00,0,'2025-02-02 12:43:45','2025-02-02 12:43:45'),(272,'ORD20240720170752NFO',587,4,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715507335','17E3978',2,250.00,220.00,0,'2025-04-02 04:35:02','2025-04-02 04:35:02'),(273,'ORD20240720170828CBA',587,4,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715507335','17E3978',2,250.00,220.00,0,'2025-04-29 08:43:55','2025-04-29 08:43:55'),(274,'ORD2024072017101049Y',587,4,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715507335','17E3978',2,250.00,220.00,1,'2025-03-20 05:54:35','2025-03-20 05:54:35'),(275,'ORD20240720171522PJH',588,3,'ÁO DÀI TAY DÁNG BABYDOLL','ao-dai-tay-dang-babydoll-1715508483','17G1594',1,250.00,240.00,0,'2025-02-06 03:21:07','2025-02-06 03:21:07'),(276,'ORD20240720171533MXN',588,3,'ÁO DÀI TAY DÁNG BABYDOLL','ao-dai-tay-dang-babydoll-1715508483','17G1594',1,250.00,240.00,0,'2025-03-07 23:01:53','2025-03-07 23:01:53'),(277,'ORD202407201716495SN',588,3,'ÁO DÀI TAY DÁNG BABYDOLL','ao-dai-tay-dang-babydoll-1715508483','17G1594',1,250.00,240.00,0,'2025-04-12 09:06:03','2025-04-12 09:06:03'),(278,'ORD20240720171659MMU',588,3,'ÁO DÀI TAY DÁNG BABYDOLL','ao-dai-tay-dang-babydoll-1715508483','17G1594',1,250.00,240.00,0,'2025-03-11 00:24:41','2025-03-11 00:24:41'),(279,'ORD20240720173638MOR',588,3,'ÁO DÀI TAY DÁNG BABYDOLL','ao-dai-tay-dang-babydoll-1715508483','17G1594',1,250.00,240.00,1,'2025-02-10 22:45:16','2025-02-10 22:45:16'),(280,'ORD20240720174021ODV',588,4,'ÁO DÀI TAY DÁNG BABYDOLL','ao-dai-tay-dang-babydoll-1715508483','17G1594',1,250.00,240.00,1,'2025-04-28 16:32:17','2025-04-28 16:32:17'),(281,'ORD20240720174120R4C',588,1,'ÁO DÀI TAY DÁNG BABYDOLL','ao-dai-tay-dang-babydoll-1715508483','17G1594',1,250.00,240.00,1,'2025-04-16 14:25:41','2025-04-16 14:25:41'),(282,'ORD20240720174247FIC',590,3,'CÀ VẠT NAM','ca-vat-nam-1715508660','54E2563',1,250.00,240.00,1,'2025-02-24 22:31:35','2025-02-24 22:31:35'),(283,'ORD20240720174817QX4',588,4,'ÁO DÀI TAY DÁNG BABYDOLL','ao-dai-tay-dang-babydoll-1715508483','17G1594',2,250.00,240.00,1,'2025-03-19 21:20:54','2025-03-19 21:20:54'),(284,'ORD20240720174853YRM',585,4,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715506062','17E3986',2,250.00,220.00,1,'2025-04-15 15:09:45','2025-04-15 15:09:45'),(285,'ORD202407201755506EV',585,4,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715506062','17E3986',2,250.00,220.00,0,'2025-02-19 11:46:05','2025-02-19 11:46:05'),(286,'ORD20240720175557R7Q',585,4,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715506062','17E3986',2,250.00,220.00,1,'2025-02-23 13:21:12','2025-02-23 13:21:12'),(287,'ORD202407201758595CW',585,4,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715506062','17E3986',2,250.00,220.00,1,'2025-04-30 07:27:45','2025-04-30 07:27:45'),(288,'ORD202407201758595CW',586,3,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715506368','17E3900',1,250.00,220.00,1,'2025-03-17 21:15:13','2025-03-17 21:15:13'),(289,'ORD2024072018001419X',586,4,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715506368','17E3900',1,250.00,220.00,1,'2025-01-22 11:52:51','2025-01-22 11:52:51'),(290,'ORD202407201801387OC',587,4,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715507335','17E3978',1,250.00,220.00,1,'2025-04-30 19:38:36','2025-04-30 19:38:36'),(291,'ORD20240720180305HXT',587,4,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715507335','17E3978',1,250.00,220.00,1,'2025-02-24 14:34:32','2025-02-24 14:34:32'),(292,'ORD20240720180606E9B',587,4,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715507335','17E3978',1,250.00,220.00,1,'2025-02-03 13:56:50','2025-02-03 13:56:50'),(293,'ORD20240720180720QKB',591,4,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,1,'2025-01-05 02:00:36','2025-01-05 02:00:36'),(294,'ORD20240720180901KCP',591,4,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,1,'2025-02-09 16:12:31','2025-02-09 16:12:31'),(295,'ORD20240720180901KCP',587,4,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715507335','17E3978',1,250.00,220.00,1,'2025-03-08 03:00:48','2025-03-08 03:00:48'),(296,'ORD20240720180946LNC',591,4,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,1,'2025-04-02 14:26:29','2025-04-02 14:26:29'),(297,'ORD20240720180946LNC',587,4,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715507335','17E3978',1,250.00,220.00,1,'2025-01-20 15:10:03','2025-01-20 15:10:03'),(298,'ORD20240720180946LNC',585,4,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715506062','17E3986',2,250.00,220.00,1,'2025-03-05 08:30:48','2025-03-05 08:30:48'),(299,'ORD20240720181254MIU',591,4,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,1,'2025-01-18 21:03:54','2025-01-18 21:03:54'),(300,'ORD20240720181322QTZ',591,4,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,0,'2025-01-20 07:47:05','2025-01-20 07:47:05'),(301,'ORD20240720181332AAR',591,4,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,1,'2025-02-12 23:43:44','2025-02-12 23:43:44'),(302,'ORD20240720181531SSW',591,4,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,1,'2025-02-06 23:17:27','2025-02-06 23:17:27'),(303,'ORD202407201816123M1',591,4,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,1,'2025-02-25 21:16:04','2025-02-25 21:16:04'),(304,'ORD20240720181707APD',591,4,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,1,'2025-02-18 12:28:02','2025-02-18 12:28:02'),(305,'ORD20240720181754C82',591,4,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,1,'2025-03-16 22:31:58','2025-03-16 22:31:58'),(306,'ORD20240720181924MIO',591,4,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,1,'2025-04-20 03:15:44','2025-04-20 03:15:44'),(307,'ORD20240720182202FA0',591,4,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,1,'2025-03-22 20:42:50','2025-03-22 20:42:50'),(308,'ORD20240720182315TGK',591,4,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,1,'2025-03-18 21:46:59','2025-03-18 21:46:59'),(309,'ORD20240720182357LIB',591,3,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,1,'2025-01-22 22:46:25','2025-01-22 22:46:25'),(310,'ORD20240720192322HGB',591,3,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,0,'2025-04-30 00:31:07','2025-04-30 00:31:07'),(311,'ORD20240720192326I8D',591,3,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,1,'2025-02-19 06:16:28','2025-02-19 06:16:28'),(312,'ORD202407201923444OX',591,3,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,1,'2025-01-10 05:48:55','2025-01-10 05:48:55'),(313,'ORD20240720192354H5X',591,3,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,0,'2025-01-19 10:15:14','2025-01-19 10:15:14'),(314,'ORD20240720192417ET7',591,3,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,1,'2025-03-06 09:49:26','2025-03-06 09:49:26'),(315,'ORD20240720192609V8M',591,4,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,1,'2025-01-27 18:21:31','2025-01-27 18:21:31'),(316,'ORD20240720192743K6V',588,4,'ÁO DÀI TAY DÁNG BABYDOLL','ao-dai-tay-dang-babydoll-1715508483','17G1594',1,250.00,240.00,1,'2025-03-02 14:19:16','2025-03-02 14:19:16'),(317,'ORD20240720193006DSS',585,3,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715506062','17E3986',1,250.00,220.00,1,'2025-04-13 16:31:50','2025-04-13 16:31:50'),(318,'ORD20240720193219EJ9',591,4,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,1,'2025-04-02 15:41:23','2025-04-02 15:41:23'),(319,'ORD20240720193310KFQ',591,4,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,1,'2025-01-31 04:51:29','2025-01-31 04:51:29'),(320,'ORD20240720195439EWO',591,4,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,1,'2025-04-27 01:13:13','2025-04-27 01:13:13'),(321,'ORD20240720201156A8W',591,4,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,1,'2025-01-10 15:31:44','2025-01-10 15:31:44'),(322,'ORD20240720201305DZR',591,4,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,0,'2025-03-02 01:58:58','2025-03-02 01:58:58'),(323,'ORD20240720201305DZR',590,4,'CÀ VẠT NAM','ca-vat-nam-1715508660','54E2563',3,250.00,240.00,0,'2025-02-01 11:19:41','2025-02-01 11:19:41'),(324,'ORD20240720201329O8P',591,4,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,1,'2025-04-08 02:41:30','2025-04-08 02:41:30'),(325,'ORD20240720201329O8P',590,4,'CÀ VẠT NAM','ca-vat-nam-1715508660','54E2563',3,250.00,240.00,1,'2025-02-01 03:28:30','2025-02-01 03:28:30'),(326,'ORD20240720201357O5K',591,4,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,1,'2025-04-15 09:17:58','2025-04-15 09:17:58'),(327,'ORD20240720201357O5K',590,4,'CÀ VẠT NAM','ca-vat-nam-1715508660','54E2563',3,250.00,240.00,1,'2025-03-10 12:04:25','2025-03-10 12:04:25'),(328,'ORD20240720201551UVZ',591,4,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,0,'2025-01-30 08:28:12','2025-01-30 08:28:12'),(329,'ORD20240720201551UVZ',590,4,'CÀ VẠT NAM','ca-vat-nam-1715508660','54E2563',3,250.00,240.00,0,'2025-03-03 06:07:45','2025-03-03 06:07:45'),(330,'ORD20240720201551UVZ',585,4,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715506062','17E3986',2,250.00,220.00,0,'2025-04-09 05:14:12','2025-04-09 05:14:12'),(331,'ORD20240720201619VUL',591,4,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,1,'2025-03-09 07:47:46','2025-03-09 07:47:46'),(332,'ORD20240720201619VUL',590,4,'CÀ VẠT NAM','ca-vat-nam-1715508660','54E2563',3,250.00,240.00,1,'2025-02-11 23:16:15','2025-02-11 23:16:15'),(333,'ORD20240720201619VUL',585,4,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715506062','17E3986',2,250.00,220.00,1,'2025-01-08 20:57:58','2025-01-08 20:57:58'),(334,'ORD20240720201750QBC',591,4,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,1,'2025-02-03 11:01:03','2025-02-03 11:01:03'),(335,'ORD20240720201750QBC',590,4,'CÀ VẠT NAM','ca-vat-nam-1715508660','54E2563',3,250.00,240.00,1,'2025-01-24 16:11:25','2025-01-24 16:11:25'),(336,'ORD20240720201750QBC',585,4,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715506062','17E3986',2,250.00,220.00,1,'2025-01-18 23:53:57','2025-01-18 23:53:57'),(337,'ORD20240720202317URK',591,4,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,0,'2025-01-19 22:55:30','2025-01-19 22:55:30'),(338,'ORD20240720202317URK',590,4,'CÀ VẠT NAM','ca-vat-nam-1715508660','54E2563',3,250.00,240.00,0,'2025-02-10 18:55:39','2025-02-10 18:55:39'),(339,'ORD20240720202317URK',585,4,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715506062','17E3986',2,250.00,220.00,0,'2025-01-28 01:51:47','2025-01-28 01:51:47'),(340,'ORD202407202023191VF',591,4,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,0,'2025-01-14 00:31:58','2025-01-14 00:31:58'),(341,'ORD202407202023191VF',590,4,'CÀ VẠT NAM','ca-vat-nam-1715508660','54E2563',3,250.00,240.00,0,'2025-04-14 21:04:29','2025-04-14 21:04:29'),(342,'ORD202407202023191VF',585,4,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715506062','17E3986',2,250.00,220.00,0,'2025-01-01 07:46:35','2025-01-01 07:46:35'),(343,'ORD20240720202426MT0',591,4,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,1,'2025-02-19 23:39:27','2025-02-19 23:39:27'),(344,'ORD20240720202426MT0',590,4,'CÀ VẠT NAM','ca-vat-nam-1715508660','54E2563',3,250.00,240.00,1,'2025-01-09 22:57:31','2025-01-09 22:57:31'),(345,'ORD20240720202426MT0',585,4,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715506062','17E3986',2,250.00,220.00,1,'2025-01-15 19:49:13','2025-01-15 19:49:13'),(346,'ORD202407202031579AX',591,4,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,0,'2025-02-17 06:13:35','2025-02-17 06:13:35'),(347,'ORD2024072020320174E',591,4,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',1,250.00,240.00,1,'2025-03-13 19:40:19','2025-03-13 19:40:19'),(348,'ORD20240720203239BDW',587,3,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715507335','17E3978',1,250.00,220.00,0,'2025-04-08 07:40:52','2025-04-08 07:40:52'),(349,'ORD20240720203250BRU',587,3,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715507335','17E3978',1,250.00,220.00,1,'2025-02-01 03:23:26','2025-02-01 03:23:26'),(350,'ORD20240720203309CFD',588,4,'ÁO DÀI TAY DÁNG BABYDOLL','ao-dai-tay-dang-babydoll-1715508483','17G1594',1,250.00,240.00,1,'2025-04-14 17:54:32','2025-04-14 17:54:32'),(351,'ORD20240720203408UFC',588,4,'ÁO DÀI TAY DÁNG BABYDOLL','ao-dai-tay-dang-babydoll-1715508483','17G1594',1,250.00,240.00,0,'2025-03-07 07:22:26','2025-03-07 07:22:26'),(352,'ORD20240720203423BHV',588,4,'ÁO DÀI TAY DÁNG BABYDOLL','ao-dai-tay-dang-babydoll-1715508483','17G1594',1,250.00,240.00,1,'2025-01-16 07:08:36','2025-01-16 07:08:36');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `post_categories`
--

DROP TABLE IF EXISTS `post_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `post_categories` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `sort_id` tinyint NOT NULL DEFAULT '0',
  `slug` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `post_categories_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `post_categories`
--

LOCK TABLES `post_categories` WRITE;
/*!40000 ALTER TABLE `post_categories` DISABLE KEYS */;
INSERT INTO `post_categories` VALUES (13,'Sự kiện tháng 5',1,'su-kien-thang-5','2025-04-29 00:15:50','2025-04-29 00:15:50'),(14,'Giảm giá - Sale off',0,'giam-gia-sale-off','2025-01-19 14:21:09','2025-01-19 14:21:09'),(15,'Tip  phối đồ',2,'tip-phoi-do','2025-04-09 22:58:11','2025-04-09 22:58:11'),(16,'Mẹo vặt với quần áo',3,'meo-vat-voi-quan-ao','2025-03-20 23:47:33','2025-03-20 23:47:33');
/*!40000 ALTER TABLE `post_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `post_tags`
--

DROP TABLE IF EXISTS `post_tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `post_tags` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `post_id` int unsigned NOT NULL,
  `tag_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `post_id` (`post_id`),
  KEY `post_tags_ibfk_2` (`tag_id`),
  CONSTRAINT `post_tags_ibfk_1` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`),
  CONSTRAINT `post_tags_ibfk_2` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `post_tags`
--

LOCK TABLES `post_tags` WRITE;
/*!40000 ALTER TABLE `post_tags` DISABLE KEYS */;
INSERT INTO `post_tags` VALUES (1,44,8,'2025-04-09 02:03:13','2025-04-09 02:03:13'),(2,42,8,'2025-01-14 10:53:29','2025-01-14 10:53:29'),(3,45,8,'2025-01-14 00:17:42','2025-01-14 00:17:42');
/*!40000 ALTER TABLE `post_tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `posts`
--

DROP TABLE IF EXISTS `posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `posts` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `thumbnail` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `description` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci,
  `content` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `slug` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `admin_name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `post_category_id` int unsigned NOT NULL,
  `view_count` int NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `posts_slug_unique` (`slug`),
  KEY `admin_name` (`admin_name`),
  KEY `posts_ibfk_1` (`post_category_id`),
  CONSTRAINT `posts_ibfk_1` FOREIGN KEY (`post_category_id`) REFERENCES `post_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `posts_ibfk_2` FOREIGN KEY (`admin_name`) REFERENCES `admins` (`name`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `posts`
--

LOCK TABLES `posts` WRITE;
/*!40000 ALTER TABLE `posts` DISABLE KEYS */;
INSERT INTO `posts` VALUES (42,'Nhận voucher giảm giá tháng 5','171419833420240427131214QnYemvXxBYZtB5jRVDU5eyvIIg2b3xjDUS9ioJOj.jpg','Voucher giảm giá','<p>Trong th&aacute;ng 5 n&agrave;y, ch&uacute;ng t&ocirc;i vui mừng th&ocirc;ng b&aacute;o về chương tr&igrave;nh khuyến m&atilde;i đặc biệt: &quot;Nhận Voucher Giảm Gi&aacute; Th&aacute;ng 5!&quot; Đ&acirc;y l&agrave; cơ hội tuyệt vời để bạn trải nghiệm c&aacute;c sản phẩm v&agrave; dịch vụ với mức gi&aacute; ưu đ&atilde;i, gi&uacute;p bạn tiết kiệm nhiều hơn khi mua sắm.</p>\r\n\r\n<h3>Chi tiết sự kiện:</h3>\r\n\r\n<ul>\r\n	<li><strong>Thời gian &aacute;p dụng:</strong> Từ ng&agrave;y 1/5 đến hết ng&agrave;y 31/5.</li>\r\n	<li><strong>Nội dung khuyến m&atilde;i:</strong> Mỗi kh&aacute;ch h&agrave;ng sẽ nhận được voucher giảm gi&aacute; khi tham gia mua sắm tại cửa h&agrave;ng hoặc trực tuyến. Voucher c&oacute; gi&aacute; trị giảm gi&aacute; từ 10% đến 30% t&ugrave;y theo gi&aacute; trị đơn h&agrave;ng.</li>\r\n</ul>\r\n\r\n<h3>L&agrave;m thế n&agrave;o để nhận voucher?</h3>\r\n\r\n<ul>\r\n	<li><strong>Mua h&agrave;ng trực tuyến:</strong> Khi bạn mua sắm tr&ecirc;n trang web của ch&uacute;ng t&ocirc;i trong thời gian diễn ra chương tr&igrave;nh, bạn sẽ tự động nhận được m&atilde; voucher giảm gi&aacute; sau khi ho&agrave;n tất đơn h&agrave;ng.</li>\r\n	<li><strong>Mua h&agrave;ng trực tiếp:</strong> Nếu bạn đến cửa h&agrave;ng của ch&uacute;ng t&ocirc;i, nh&acirc;n vi&ecirc;n sẽ cung cấp voucher giảm gi&aacute; tại quầy thanh to&aacute;n.</li>\r\n</ul>\r\n\r\n<h3>Điều kiện &aacute;p dụng:</h3>\r\n\r\n<ul>\r\n	<li>Voucher chỉ c&oacute; gi&aacute; trị trong th&aacute;ng 5.</li>\r\n	<li>Mỗi kh&aacute;ch h&agrave;ng chỉ được sử dụng một voucher cho mỗi đơn h&agrave;ng.</li>\r\n	<li>Voucher kh&ocirc;ng c&oacute; gi&aacute; trị quy đổi th&agrave;nh tiền mặt v&agrave; kh&ocirc;ng được &aacute;p dụng chung với c&aacute;c chương tr&igrave;nh khuyến m&atilde;i kh&aacute;c.</li>\r\n</ul>\r\n\r\n<p>Đ&acirc;y l&agrave; cơ hội tuyệt vời để bạn mua sắm những sản phẩm y&ecirc;u th&iacute;ch với gi&aacute; hấp dẫn. H&atilde;y chia sẻ th&ocirc;ng tin về chương tr&igrave;nh &quot;Nhận Voucher Giảm Gi&aacute; Th&aacute;ng 5!&quot; với bạn b&egrave; v&agrave; gia đ&igrave;nh để c&ugrave;ng tận hưởng ưu đ&atilde;i n&agrave;y.</p>\r\n\r\n<p>Nếu bạn c&oacute; bất kỳ c&acirc;u hỏi n&agrave;o về chương tr&igrave;nh hoặc cần hỗ trợ th&ecirc;m, vui l&ograve;ng li&ecirc;n hệ với ch&uacute;ng t&ocirc;i qua email hoặc số điện thoại hỗ trợ kh&aacute;ch h&agrave;ng. Ch&uacute;c bạn c&oacute; những trải nghiệm mua sắm tuyệt vời trong th&aacute;ng 5!</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<form>\r\n<p>&nbsp;</p>\r\n</form>','nhan-voucher-giam-gia-thang-5-1714205630','Nguyễn Việt Hà',14,3,'2025-03-13 20:21:13','2025-03-13 20:21:13'),(43,'Khai trương cơ sở mới tại Lê Duẩn','171419993620240427133856SuVx07W9QoJe9WN6sCXd5hvIyu1JwmBVNBB5eXss.jpg','Khai trương cơ sở mới - Nhiều ưu đã đang chờ bạn!','<p>Ch&uacute;ng t&ocirc;i vui mừng th&ocirc;ng b&aacute;o về việc khai trương hai cơ sở mới tại L&ecirc; Duẩn, mang đến cho qu&yacute; kh&aacute;ch h&agrave;ng những trải nghiệm mua sắm v&agrave; dịch vụ tốt nhất. Sự kiện n&agrave;y đ&aacute;nh dấu một bước tiến quan trọng trong việc mở rộng thương hiệu v&agrave; đ&aacute;p ứng nhu cầu ng&agrave;y c&agrave;ng cao của kh&aacute;ch h&agrave;ng trong khu vực.</p>\r\n\r\n<h3>Chi tiết sự kiện khai trương:</h3>\r\n\r\n<ul>\r\n	<li><strong>Địa điểm mới:</strong> Đường L&ecirc; Duẩn, quận X, th&agrave;nh phố Y.</li>\r\n	<li><strong>Thời gian khai trương:</strong> Ng&agrave;y 15 th&aacute;ng 5, từ 9:00 s&aacute;ng đến 5:00 chiều.</li>\r\n	<li><strong>Hoạt động khai trương:</strong> Ch&uacute;ng t&ocirc;i sẽ tổ chức nhiều hoạt động hấp dẫn như ph&aacute;t voucher giảm gi&aacute;, qu&agrave; tặng miễn ph&iacute; cho kh&aacute;ch h&agrave;ng đầu ti&ecirc;n, v&agrave; c&aacute;c buổi tr&igrave;nh diễn nghệ thuật.</li>\r\n</ul>\r\n\r\n<h3>C&aacute;c dịch vụ v&agrave; sản phẩm tại cơ sở mới:</h3>\r\n\r\n<ul>\r\n	<li><strong>Mua sắm:</strong> Cả hai cơ sở mới đều cung cấp đa dạng sản phẩm từ c&aacute;c ng&agrave;nh h&agrave;ng kh&aacute;c nhau như thời trang, điện tử, mỹ phẩm, v&agrave; đồ gia dụng.</li>\r\n	<li><strong>Dịch vụ:</strong> Kh&aacute;ch h&agrave;ng sẽ được trải nghiệm c&aacute;c dịch vụ chăm s&oacute;c kh&aacute;ch h&agrave;ng tốt nhất, bao gồm hỗ trợ mua sắm, tư vấn sản phẩm, v&agrave; dịch vụ hậu m&atilde;i.</li>\r\n</ul>\r\n\r\n<h3>Ưu đ&atilde;i đặc biệt nh&acirc;n dịp khai trương:</h3>\r\n\r\n<ul>\r\n	<li><strong>Voucher giảm gi&aacute;:</strong> Kh&aacute;ch h&agrave;ng tham dự sự kiện khai trương sẽ nhận được voucher giảm gi&aacute; từ 10% đến 20% cho c&aacute;c đơn h&agrave;ng trong th&aacute;ng đầu ti&ecirc;n.</li>\r\n	<li><strong>Qu&agrave; tặng miễn ph&iacute;:</strong> Những kh&aacute;ch h&agrave;ng đầu ti&ecirc;n đến tham quan cơ sở mới sẽ nhận được qu&agrave; tặng đặc biệt.</li>\r\n	<li><strong>Bốc thăm tr&uacute;ng thưởng:</strong> Trong suốt sự kiện, ch&uacute;ng t&ocirc;i sẽ tổ chức bốc thăm tr&uacute;ng thưởng với nhiều giải thưởng hấp dẫn, bao gồm c&aacute;c sản phẩm v&agrave; dịch vụ cao cấp.</li>\r\n</ul>\r\n\r\n<p>Ch&uacute;ng t&ocirc;i rất mong được ch&agrave;o đ&oacute;n bạn tại hai cơ sở mới tr&ecirc;n đường L&ecirc; Duẩn. Đ&acirc;y l&agrave; cơ hội tuyệt vời để bạn kh&aacute;m ph&aacute; những sản phẩm v&agrave; dịch vụ mới nhất, đồng thời tận hưởng c&aacute;c ưu đ&atilde;i đặc biệt nh&acirc;n dịp khai trương.</p>\r\n\r\n<p>Nếu bạn cần th&ecirc;m th&ocirc;ng tin hoặc hỗ trợ về sự kiện, vui l&ograve;ng li&ecirc;n hệ với ch&uacute;ng t&ocirc;i qua email hoặc số điện thoại hỗ trợ kh&aacute;ch h&agrave;ng. H&atilde;y c&ugrave;ng tham gia sự kiện để c&oacute; những trải nghiệm đ&aacute;ng nhớ!</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<p>&nbsp;</p>\r\n\r\n<form>&nbsp;</form>','khai-truong-co-so-moi-tai-le-duan-1714203704','Nguyễn Việt Hà',13,3,'2025-04-17 17:40:48','2025-04-17 17:40:48'),(44,'Mẹo phối đồ cho hè này','171420556120240427151241TJMqfnC1vUuIAUvO1AWfEC0WSHcDIWKnEAmzLUo3.jpg','Khám phá những tip phối đồ mới mẻ - bớt nhàm','<p>M&ugrave;a h&egrave; đang đến, mang theo những ng&agrave;y nắng ấm v&agrave; những chuyến d&atilde; ngoại th&uacute; vị. Dưới đ&acirc;y l&agrave; một số mẹo phối đồ gi&uacute;p bạn lu&ocirc;n tự tin v&agrave; thoải m&aacute;i trong m&ugrave;a h&egrave; n&agrave;y:</p>\r\n\r\n<h3>1. Ưu ti&ecirc;n chất liệu nhẹ v&agrave; tho&aacute;ng m&aacute;t</h3>\r\n\r\n<p>Trong m&ugrave;a h&egrave;, việc chọn những loại vải tho&aacute;ng m&aacute;t như cotton, linen, hoặc rayon l&agrave; rất quan trọng. Những chất liệu n&agrave;y gi&uacute;p bạn cảm thấy dễ chịu, tr&aacute;nh b&iacute; b&aacute;ch v&agrave; tạo sự th&ocirc;ng tho&aacute;ng cho l&agrave;n da.</p>\r\n\r\n<h3>2. M&agrave;u sắc s&aacute;ng v&agrave; họa tiết tươi mới</h3>\r\n\r\n<p>M&ugrave;a h&egrave; l&agrave; thời điểm tuyệt vời để thử nghiệm c&aacute;c m&agrave;u sắc s&aacute;ng như trắng, v&agrave;ng, xanh pastel, hoặc hồng nhạt. Những m&agrave;u sắc n&agrave;y gi&uacute;p bạn tr&ocirc;ng tươi trẻ v&agrave; m&aacute;t mẻ hơn. Họa tiết hoa, sọc ngang, v&agrave; họa tiết nhiệt đới cũng l&agrave; lựa chọn phổ biến cho m&ugrave;a h&egrave;.</p>\r\n\r\n<h3>3. Layering nhẹ nh&agrave;ng</h3>\r\n\r\n<p>D&ugrave; m&ugrave;a h&egrave; n&oacute;ng bức, bạn vẫn c&oacute; thể tạo hiệu ứng layering (phối nhiều lớp) bằng c&aacute;ch sử dụng &aacute;o kho&aacute;c nhẹ hoặc cardigan mỏng. Điều n&agrave;y kh&ocirc;ng chỉ tăng th&ecirc;m phong c&aacute;ch m&agrave; c&ograve;n gi&uacute;p bạn ứng ph&oacute; với sự thay đổi thời tiết khi đi từ ngo&agrave;i trời v&agrave;o trong nh&agrave;.</p>\r\n\r\n<h3>4. Đồ bơi v&agrave; trang phục dạo biển</h3>\r\n\r\n<p>Nếu bạn đi biển hoặc bơi lội, h&atilde;y chọn những bộ đồ bơi c&oacute; m&agrave;u sắc rực rỡ v&agrave; ph&ugrave; hợp với d&aacute;ng người. &Aacute;o kho&aacute;c kimono hoặc &aacute;o cho&agrave;ng nhẹ l&agrave; sự lựa chọn tuyệt vời khi đi từ b&atilde;i biển đến qu&aacute;n c&agrave; ph&ecirc; hoặc nh&agrave; h&agrave;ng.</p>\r\n\r\n<h3>5. Gi&agrave;y d&eacute;p thoải m&aacute;i</h3>\r\n\r\n<p>Gi&agrave;y d&eacute;p thoải m&aacute;i l&agrave; điều kh&ocirc;ng thể thiếu trong m&ugrave;a h&egrave;. H&atilde;y chọn c&aacute;c loại d&eacute;p sandal, d&eacute;p xỏ ng&oacute;n, hoặc gi&agrave;y thể thao nhẹ để di chuyển dễ d&agrave;ng v&agrave; giữ cho đ&ocirc;i ch&acirc;n lu&ocirc;n thoải m&aacute;i.</p>\r\n\r\n<h3>6. Phụ kiện hợp l&yacute;</h3>\r\n\r\n<p>Phụ kiện c&oacute; thể tạo điểm nhấn cho trang phục m&ugrave;a h&egrave; của bạn. N&oacute;n rộng v&agrave;nh, k&iacute;nh m&aacute;t, v&agrave; t&uacute;i x&aacute;ch nhẹ nh&agrave;ng l&agrave; những phụ kiện kh&ocirc;ng thể thiếu. H&atilde;y thử đeo những chiếc v&ograve;ng tay, v&ograve;ng cổ hoặc khuy&ecirc;n tai c&oacute; m&agrave;u sắc tươi s&aacute;ng để tăng th&ecirc;m sự th&uacute; vị cho trang phục của bạn.</p>\r\n\r\n<h3>7. Lu&ocirc;n mang theo kem chống nắng</h3>\r\n\r\n<p>D&ugrave; bạn đi đ&acirc;u, kem chống nắng l&agrave; vật dụng kh&ocirc;ng thể thiếu trong m&ugrave;a h&egrave;. H&atilde;y đảm bảo rằng bạn lu&ocirc;n mang theo kem chống nắng để bảo vệ l&agrave;n da khỏi tia UV c&oacute; hại.</p>\r\n\r\n<p>Bằng c&aacute;ch &aacute;p dụng những mẹo phối đồ n&agrave;y, bạn sẽ sẵn s&agrave;ng tận hưởng m&ugrave;a h&egrave; một c&aacute;ch thời trang v&agrave; thoải m&aacute;i. H&atilde;y tự tin thể hiện phong c&aacute;ch của bạn v&agrave; tận hưởng những khoảnh khắc tuyệt vời trong m&ugrave;a h&egrave; n&agrave;y!</p>','meo-phoi-do-cho-he-nay-1714205561','Nguyễn Việt Hà',15,2,'2025-03-20 03:20:21','2025-03-20 03:20:21'),(45,'Mẹo luôn giữ quần áo luôn mới','171420618720240427152307w5F2NXmaOz7wGbJkbFe7oZTUyLXbVx2Pzyyn3etu.png','Quần áo của bạn nhanh cũ ư ! Hãy đọc bài viết này để biết các mẹo hay giúp ích bạn.','<p>Để giữ quần &aacute;o của bạn lu&ocirc;n mới v&agrave; bền l&acirc;u, cần phải chăm s&oacute;c v&agrave; bảo quản đ&uacute;ng c&aacute;ch. Dưới đ&acirc;y l&agrave; một số mẹo gi&uacute;p bạn duy tr&igrave; quần &aacute;o lu&ocirc;n trong t&igrave;nh trạng tốt nhất:</p>\r\n\r\n<h3>1. Đọc kỹ nh&atilde;n m&aacute;c</h3>\r\n\r\n<p>Trước khi giặt quần &aacute;o, h&atilde;y lu&ocirc;n đọc nh&atilde;n m&aacute;c để biết c&aacute;ch chăm s&oacute;c th&iacute;ch hợp. C&aacute;c k&yacute; hiệu tr&ecirc;n nh&atilde;n m&aacute;c sẽ cho bạn biết liệu quần &aacute;o c&oacute; thể giặt m&aacute;y, giặt tay, hay cần giặt kh&ocirc;, cũng như nhiệt độ v&agrave; chế độ ủi.</p>\r\n\r\n<h3>2. Ph&acirc;n loại quần &aacute;o trước khi giặt</h3>\r\n\r\n<p>H&atilde;y ph&acirc;n loại quần &aacute;o theo m&agrave;u sắc v&agrave; loại vải trước khi giặt. Điều n&agrave;y gi&uacute;p tr&aacute;nh t&igrave;nh trạng m&agrave;u đậm l&agrave;m loang m&agrave;u v&agrave;o quần &aacute;o m&agrave;u s&aacute;ng, v&agrave; ngăn c&aacute;c loại vải kh&aacute;c nhau g&acirc;y hư hỏng cho nhau.</p>\r\n\r\n<h3>3. Sử dụng chất tẩy rửa nhẹ</h3>\r\n\r\n<p>Sử dụng chất tẩy rửa nhẹ nh&agrave;ng để bảo vệ m&agrave;u sắc v&agrave; cấu tr&uacute;c của vải. Tr&aacute;nh d&ugrave;ng qu&aacute; nhiều chất tẩy rửa v&igrave; n&oacute; c&oacute; thể g&acirc;y hại cho quần &aacute;o v&agrave; l&agrave;m hỏng m&aacute;y giặt.</p>\r\n\r\n<h3>4. Giặt đ&uacute;ng nhiệt độ</h3>\r\n\r\n<p>Đảm bảo giặt quần &aacute;o ở nhiệt độ ph&ugrave; hợp. Nhiệt độ cao c&oacute; thể g&acirc;y co r&uacute;t v&agrave; mất m&agrave;u, trong khi giặt ở nhiệt độ thấp sẽ bảo vệ vải v&agrave; giữ cho m&agrave;u sắc tươi mới hơn.</p>\r\n\r\n<h3>5. Hạn chế sử dụng m&aacute;y sấy</h3>\r\n\r\n<p>M&aacute;y sấy c&oacute; thể l&agrave;m quần &aacute;o co r&uacute;t v&agrave; mất h&igrave;nh dạng. Nếu c&oacute; thể, h&atilde;y phơi quần &aacute;o tự nhi&ecirc;n, tr&aacute;nh &aacute;nh nắng trực tiếp để giữ cho m&agrave;u sắc v&agrave; cấu tr&uacute;c vải được bảo to&agrave;n.</p>\r\n\r\n<h3>6. Sử dụng t&uacute;i giặt cho quần &aacute;o nhạy cảm</h3>\r\n\r\n<p>C&aacute;c loại quần &aacute;o như &aacute;o len, &aacute;o dệt kim, hoặc đồ l&oacute;t n&ecirc;n được giặt trong t&uacute;i giặt để tr&aacute;nh bị k&eacute;o gi&atilde;n hoặc hư hỏng do ma s&aacute;t với c&aacute;c vật dụng kh&aacute;c trong m&aacute;y giặt.</p>\r\n\r\n<h3>7. Xử l&yacute; vết bẩn ngay lập tức</h3>\r\n\r\n<p>Khi quần &aacute;o bị vấy bẩn, h&atilde;y xử l&yacute; ngay lập tức bằng c&aacute;ch thấm nhẹ vết bẩn v&agrave; sử dụng chất tẩy vết bẩn chuy&ecirc;n dụng. Tr&aacute;nh ch&agrave; x&aacute;t mạnh để kh&ocirc;ng l&agrave;m hỏng vải.</p>\r\n\r\n<h3>8. Bảo quản đ&uacute;ng c&aacute;ch</h3>\r\n\r\n<p>H&atilde;y cất giữ quần &aacute;o trong tủ kh&ocirc; r&aacute;o v&agrave; tho&aacute;ng m&aacute;t. D&ugrave;ng m&oacute;c treo quần &aacute;o c&oacute; đệm để tr&aacute;nh l&agrave;m hỏng vai &aacute;o hoặc l&agrave;m biến dạng quần &aacute;o.</p>\r\n\r\n<h3>9. Xoay v&ograve;ng quần &aacute;o</h3>\r\n\r\n<p>Để tr&aacute;nh quần &aacute;o bị m&agrave;i m&ograve;n do sử dụng qu&aacute; thường xuy&ecirc;n, h&atilde;y xoay v&ograve;ng quần &aacute;o của bạn. Thay đổi trang phục mỗi ng&agrave;y sẽ gi&uacute;p quần &aacute;o &iacute;t bị hao m&ograve;n hơn.</p>\r\n\r\n<h3>10. Đầu tư v&agrave;o quần &aacute;o chất lượng</h3>\r\n\r\n<p>Cuối c&ugrave;ng, đầu tư v&agrave;o quần &aacute;o chất lượng sẽ gi&uacute;p ch&uacute;ng bền l&acirc;u hơn. Những sản phẩm tốt thường được l&agrave;m từ vật liệu cao cấp v&agrave; c&oacute; độ bền cao hơn.</p>\r\n\r\n<p>Những mẹo tr&ecirc;n sẽ gi&uacute;p bạn giữ quần &aacute;o lu&ocirc;n trong t&igrave;nh trạng tốt nhất, gi&uacute;p bạn tiết kiệm thời gian v&agrave; tiền bạc trong việc mua sắm v&agrave; chăm s&oacute;c quần &aacute;o mới.</p>','meo-luon-giu-quan-ao-luon-moi-1714206187','Nguyễn Việt Hà',16,2,'2025-03-12 11:39:22','2025-03-12 11:39:22');
/*!40000 ALTER TABLE `posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_categories`
--

DROP TABLE IF EXISTS `product_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_categories` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `slug` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_categories`
--

LOCK TABLES `product_categories` WRITE;
/*!40000 ALTER TABLE `product_categories` DISABLE KEYS */;
INSERT INTO `product_categories` VALUES (1,'Nữ','nu','2025-01-02 04:58:50','2025-01-02 04:58:50'),(2,'Nam','nam','2025-01-29 09:53:55','2025-01-29 09:53:55'),(3,'Trẻ em','tre-em','2025-01-19 10:33:09','2025-01-19 10:33:09'),(4,'Sản phẩm đặc biệt','san-pham-dac-biet','2025-01-07 23:04:00','2025-01-07 23:04:00');
/*!40000 ALTER TABLE `product_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_sizes`
--

DROP TABLE IF EXISTS `product_sizes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_sizes` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int unsigned NOT NULL,
  `size_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `product_id` (`product_id`),
  KEY `size_id` (`size_id`),
  CONSTRAINT `product_size_ibfk_2` FOREIGN KEY (`size_id`) REFERENCES `sizes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `product_size_ibfk_3` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=160 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_sizes`
--

LOCK TABLES `product_sizes` WRITE;
/*!40000 ALTER TABLE `product_sizes` DISABLE KEYS */;
INSERT INTO `product_sizes` VALUES (1,568,1,'2025-04-10 11:40:35','2025-04-10 11:40:35'),(2,568,2,'2025-04-27 13:10:55','2025-04-27 13:10:55'),(3,568,3,'2025-02-14 06:52:55','2025-02-14 06:52:55'),(4,568,4,'2025-04-22 18:51:46','2025-04-22 18:51:46'),(5,566,1,'2025-03-08 01:40:11','2025-03-08 01:40:11'),(6,566,3,'2025-04-25 23:45:38','2025-04-25 23:45:38'),(7,566,2,'2025-01-17 17:47:38','2025-01-17 17:47:38'),(8,566,4,'2025-04-09 17:41:15','2025-04-09 17:41:15'),(9,567,1,'2025-03-25 11:03:24','2025-03-25 11:03:24'),(10,567,3,'2025-01-02 02:13:16','2025-01-02 02:13:16'),(11,567,4,'2025-04-26 01:56:06','2025-04-26 01:56:06'),(16,570,1,'2025-04-03 03:00:46','2025-04-03 03:00:46'),(17,570,2,'2025-04-26 09:15:32','2025-04-26 09:15:32'),(18,570,3,'2025-03-02 13:15:25','2025-03-02 13:15:25'),(19,570,4,'2025-03-18 14:30:28','2025-03-18 14:30:28'),(29,569,1,'2025-03-23 08:46:08','2025-03-23 08:46:08'),(30,569,2,'2025-02-27 00:19:19','2025-02-27 00:19:19'),(31,569,3,'2025-02-10 23:18:10','2025-02-10 23:18:10'),(32,569,4,'2025-02-03 19:32:53','2025-02-03 19:32:53'),(33,571,1,'2025-02-16 03:49:57','2025-02-16 03:49:57'),(34,571,3,'2025-01-10 08:31:06','2025-01-10 08:31:06'),(35,571,5,'2025-01-29 07:05:39','2025-01-29 07:05:39'),(36,571,6,'2025-04-24 09:54:57','2025-04-24 09:54:57'),(37,572,1,'2025-01-03 04:17:56','2025-01-03 04:17:56'),(38,572,3,'2025-01-31 15:44:45','2025-01-31 15:44:45'),(39,572,5,'2025-01-27 17:49:57','2025-01-27 17:49:57'),(40,572,6,'2025-02-11 17:55:32','2025-02-11 17:55:32'),(41,573,1,'2025-01-09 12:07:52','2025-01-09 12:07:52'),(42,573,3,'2025-02-07 06:52:45','2025-02-07 06:52:45'),(43,573,5,'2025-02-10 22:00:08','2025-02-10 22:00:08'),(44,573,6,'2025-04-03 17:22:28','2025-04-03 17:22:28'),(45,574,1,'2025-04-11 20:51:59','2025-04-11 20:51:59'),(46,574,3,'2025-04-17 04:12:32','2025-04-17 04:12:32'),(47,574,5,'2025-04-19 06:26:46','2025-04-19 06:26:46'),(48,574,6,'2025-04-13 19:36:17','2025-04-13 19:36:17'),(49,575,1,'2025-03-11 06:41:07','2025-03-11 06:41:07'),(50,575,3,'2025-02-07 22:36:46','2025-02-07 22:36:46'),(51,575,5,'2025-04-12 21:00:27','2025-04-12 21:00:27'),(52,575,6,'2025-02-05 13:12:01','2025-02-05 13:12:01'),(53,576,1,'2025-04-23 02:58:44','2025-04-23 02:58:44'),(54,576,3,'2025-04-04 23:17:39','2025-04-04 23:17:39'),(55,576,5,'2025-01-14 11:32:07','2025-01-14 11:32:07'),(56,576,6,'2025-01-26 11:47:38','2025-01-26 11:47:38'),(61,578,1,'2025-03-29 00:21:47','2025-03-29 00:21:47'),(62,578,3,'2025-04-29 14:26:03','2025-04-29 14:26:03'),(63,578,5,'2025-04-02 23:04:58','2025-04-02 23:04:58'),(64,578,6,'2025-04-15 00:06:42','2025-04-15 00:06:42'),(76,580,1,'2025-01-05 03:18:37','2025-01-05 03:18:37'),(77,580,3,'2025-03-10 16:13:00','2025-03-10 16:13:00'),(78,580,4,'2025-04-01 23:09:09','2025-04-01 23:09:09'),(79,579,1,'2025-01-09 19:06:48','2025-01-09 19:06:48'),(80,579,2,'2025-01-12 02:06:32','2025-01-12 02:06:32'),(81,579,3,'2025-01-30 01:12:18','2025-01-30 01:12:18'),(82,579,4,'2025-04-22 23:41:56','2025-04-22 23:41:56'),(110,581,2,'2025-04-23 18:52:49','2025-04-23 18:52:49'),(111,581,3,'2025-04-18 23:18:20','2025-04-18 23:18:20'),(112,581,4,'2025-03-23 11:53:15','2025-03-23 11:53:15'),(127,583,1,'2025-03-25 13:31:13','2025-03-25 13:31:13'),(128,583,2,'2025-02-23 07:56:24','2025-02-23 07:56:24'),(129,583,3,'2025-01-16 23:08:20','2025-01-16 23:08:20'),(130,583,4,'2025-02-09 19:52:27','2025-02-09 19:52:27'),(134,582,1,'2025-02-01 05:57:19','2025-02-01 05:57:19'),(135,582,3,'2025-02-06 18:09:15','2025-02-06 18:09:15'),(136,582,4,'2025-04-01 00:54:17','2025-04-01 00:54:17'),(137,584,3,'2025-04-10 22:03:42','2025-04-10 22:03:42'),(138,585,1,'2025-04-20 11:35:43','2025-04-20 11:35:43'),(139,585,3,'2025-01-08 15:47:30','2025-01-08 15:47:30'),(140,585,4,'2025-03-11 20:10:20','2025-03-11 20:10:20'),(141,586,1,'2025-03-28 05:29:11','2025-03-28 05:29:11'),(142,586,3,'2025-04-12 14:54:58','2025-04-12 14:54:58'),(143,586,4,'2025-01-10 10:07:18','2025-01-10 10:07:18'),(144,587,1,'2025-04-13 05:51:34','2025-04-13 05:51:34'),(145,587,3,'2025-01-03 22:56:01','2025-01-03 22:56:01'),(146,587,4,'2025-03-10 01:05:23','2025-03-10 01:05:23'),(147,588,1,'2025-04-02 08:38:54','2025-04-02 08:38:54'),(148,588,3,'2025-01-13 15:58:22','2025-01-13 15:58:22'),(149,588,4,'2025-01-30 05:55:07','2025-01-30 05:55:07'),(150,589,1,'2025-04-19 05:40:30','2025-04-19 05:40:30'),(151,589,3,'2025-04-04 10:37:13','2025-04-04 10:37:13'),(152,589,4,'2025-01-23 12:04:38','2025-01-23 12:04:38'),(153,590,1,'2025-03-14 04:31:29','2025-03-14 04:31:29'),(154,590,3,'2025-02-23 10:23:35','2025-02-23 10:23:35'),(155,590,4,'2025-02-20 14:23:30','2025-02-20 14:23:30'),(157,591,1,'2025-04-03 16:46:43','2025-04-03 16:46:43'),(158,591,3,'2025-03-13 16:43:11','2025-03-13 16:43:11'),(159,591,4,'2025-03-22 09:15:45','2025-03-22 09:15:45');
/*!40000 ALTER TABLE `product_sizes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `slug` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `code` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `product_category_id` int unsigned NOT NULL,
  `manufacturer_id` int unsigned DEFAULT NULL,
  `description` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci,
  `maintain` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci,
  `image` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `price_prime` double(8,2) NOT NULL,
  `price` double(8,2) NOT NULL,
  `price_sale` double(8,2) NOT NULL,
  `quantity` int NOT NULL,
  `admin_id` int unsigned NOT NULL,
  `bought` int NOT NULL DEFAULT '0',
  `view_count` int NOT NULL DEFAULT '0',
  `status` int NOT NULL DEFAULT '1',
  `color_id` int unsigned NOT NULL,
  `is_main` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `admin_id` (`admin_id`),
  KEY `product_category_id` (`product_category_id`),
  KEY `color_id` (`color_id`),
  KEY `manufacturer_id` (`manufacturer_id`),
  CONSTRAINT `products_ibfk_1` FOREIGN KEY (`product_category_id`) REFERENCES `product_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `products_ibfk_2` FOREIGN KEY (`manufacturer_id`) REFERENCES `manufacturers` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `products_ibfk_3` FOREIGN KEY (`color_id`) REFERENCES `colors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=594 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (566,'Đầm midi form suông sát nách thắt nơ lưng','dam-midi-form-suong-sat-nach-that-no-lung-1713886623','CBLH073023SLA',1,2,'<p>-&nbsp;Đầm midi form su&ocirc;ng s&aacute;t n&aacute;ch thắt nơ lưng.</p>\r\n\r\n<p>-&nbsp;Chất liệu sheer tơ tho&aacute;ng m&aacute;t, c&oacute; độ nhăn &iacute;t, bề mặt chất liệu mịn, chất rũ nhẹ v&agrave; độ bền cao.</p>\r\n\r\n<p>- Ph&ugrave; hợp mặc đi l&agrave;m, đi chơi, dạo phố, c&agrave; ph&ecirc; cuối tuần c&ugrave;ng bạn b&egrave;.</p>','<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>','171388662320240423223703Th3PNIvc2oRRVFats0do95Qy7qJk4P0xcDzdAFrF.webp',200.00,1000.00,416.00,1000,1,97,3,1,2,1,'2025-01-25 16:48:07','2025-01-25 16:48:07'),(567,'Đầm midi form suông sát nách thắt nơ lưng','dam-midi-form-suong-sat-nach-that-no-lung-1713886676','CBLH073023SHO',1,2,'<p>-&nbsp;Đầm midi form su&ocirc;ng s&aacute;t n&aacute;ch thắt nơ lưng.</p>\r\n\r\n<p>-&nbsp;Chất liệu sheer tơ tho&aacute;ng m&aacute;t, c&oacute; độ nhăn &iacute;t, bề mặt chất liệu mịn, chất rũ nhẹ v&agrave; độ bền cao.</p>\r\n\r\n<p>- Ph&ugrave; hợp mặc đi l&agrave;m, đi chơi, dạo phố, c&agrave; ph&ecirc; cuối tuần c&ugrave;ng bạn b&egrave;.</p>','<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>','171388667620240423223756yL2O8RDVyfNJRXxWz332pYZafWxonpi0Ja00cZMY.webp',200.00,1000.00,416.00,1000,1,61,1,1,8,0,'2025-03-26 11:07:27','2025-03-26 11:07:27'),(568,'Đầm midi form suông sát nách thắt nơ lưng','dam-midi-form-suong-sat-nach-that-no-lung-1713886776','CBLH073023SDE',1,2,'<p>-&nbsp;Đầm midi form su&ocirc;ng s&aacute;t n&aacute;ch thắt nơ lưng.</p>\r\n\r\n<p>-&nbsp;Chất liệu sheer tơ tho&aacute;ng m&aacute;t, c&oacute; độ nhăn &iacute;t, bề mặt chất liệu mịn, chất rũ nhẹ v&agrave; độ bền cao.</p>\r\n\r\n<p>- Ph&ugrave; hợp mặc đi l&agrave;m, đi chơi, dạo phố, c&agrave; ph&ecirc; cuối tuần c&ugrave;ng bạn b&egrave;.</p>','<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>','171388677620240423223936QlPwd8EAwFHshi8rO3p5xM7z8AqS5PUseHlSBNsI.webp',200.00,1000.00,416.00,1000,1,12,4,1,4,0,'2025-04-19 05:12:58','2025-04-19 05:12:58'),(569,'Quần short jean form basic 2 túi','quan-short-jean-form-basic-2-tui-1713890074','CBVH104023STR',1,3,'<p>-&nbsp;Đầm midi form su&ocirc;ng s&aacute;t n&aacute;ch thắt nơ lưng.</p>\r\n\r\n<p>-&nbsp;Chất liệu sheer tơ tho&aacute;ng m&aacute;t, c&oacute; độ nhăn &iacute;t, bề mặt chất liệu mịn, chất rũ nhẹ v&agrave; độ bền cao.</p>\r\n\r\n<p>- Ph&ugrave; hợp mặc đi l&agrave;m, đi chơi, dạo phố, c&agrave; ph&ecirc; cuối tuần c&ugrave;ng bạn b&egrave;.</p>','<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>','171389150020240423235820drc8ojdjtPnbI6wWnHA3itJDkS3qbMjsYa7qx2PC.webp',200.00,500.00,355.00,1000,1,69,7,1,7,1,'2025-02-17 16:42:30','2025-02-17 16:42:30'),(570,'Quần short jean form basic 2 túi','quan-short-jean-form-basic-2-tui-1713890116','FAQJ041924XLDE',1,1,'<p>-&nbsp;Đầm midi form su&ocirc;ng s&aacute;t n&aacute;ch thắt nơ lưng.</p>\r\n\r\n<p>-&nbsp;Chất liệu sheer tơ tho&aacute;ng m&aacute;t, c&oacute; độ nhăn &iacute;t, bề mặt chất liệu mịn, chất rũ nhẹ v&agrave; độ bền cao.</p>\r\n\r\n<p>- Ph&ugrave; hợp mặc đi l&agrave;m, đi chơi, dạo phố, c&agrave; ph&ecirc; cuối tuần c&ugrave;ng bạn b&egrave;.</p>','<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>','171389011620240423233516XnPjTDBGC4n23UuMDc8YpgdqMkRy4HcXPcNYHice.webp',200.00,800.00,590.00,1000,1,13,1,1,4,0,'2025-02-03 19:53:37','2025-02-03 19:53:37'),(571,'Áo kiểu cổ trụ thắt nơ tay cánh tiên','ao-kieu-co-tru-that-no-tay-canh-tien-1713891606','C0BVH104023STR',1,3,'<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>','<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>','171389160620240424000006xCoK8ejOb1g6iznsOVRxeyqRRKrV3KE5PFoYUY3A.webp',355.00,500.00,400.00,1000,1,51,2,1,9,1,'2025-01-27 01:20:35','2025-01-27 01:20:35'),(572,'Áo kiểu cổ trụ thắt nơ tay cánh tiên','ao-kieu-co-tru-that-no-tay-canh-tien-1713891681','CBVH104023SDE',1,3,'<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>','<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>','171389168120240424000121qFHdKwiEgDyQRjHMsZ4H2Li45S2EmtSPBrWiMhkc.webp',355.00,500.00,400.00,1000,1,18,2,1,4,1,'2025-01-29 19:02:07','2025-01-29 19:02:07'),(573,'Áo kiểu cổ trụ thắt nơ tay cánh tiên','ao-kieu-co-tru-that-no-tay-canh-tien-1713891811','CBVH104023SCA01',1,3,'<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>','<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>','171389181120240424000331QSiE2OeGkao9bPCi3n16Qr7F8wiCEB6TtpMuGbmw.webp',355.00,500.00,400.00,1000,1,33,1,1,7,1,'2025-03-07 19:08:51','2025-03-07 19:08:51'),(574,'Đầm midi linen 2 dây thắt nơ vai','dam-midi-linen-2-day-that-no-vai-1713891857','FAQH012424SHO',1,3,'<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>','<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>','17138918572024042400041767kPseWRA24p8zQCu5INcJ4YKKEFNMFj7rATsngY.webp',355.00,500.00,400.00,1000,1,8,0,1,8,1,'2025-01-03 14:37:55','2025-01-03 14:37:55'),(575,'Đầm midi linen 2 dây thắt nơ vai','dam-midi-linen-2-day-that-no-vai-1713891891','FAQH012424SLA',1,3,'<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>','<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>','1713891891202404240004515oUP1lPuOX9NRrDnUbrGm4hso9v5DoqY487Oi5zg.webp',355.00,500.00,400.00,1000,1,39,1,1,2,0,'2025-02-25 15:43:02','2025-02-25 15:43:02'),(576,'Đầm midi linen 2 dây thắt nơ vai','dam-midi-linen-2-day-that-no-vai-1713891920','FAQH012424SNAN',1,3,'<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>','<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>','171389192020240424000520ExHnchu1So5IsCfJ1DHCT5nCf3ayVcLTB0vK0gMb.webp',355.00,500.00,400.00,1000,1,71,4,1,6,1,'2025-01-31 10:41:26','2025-01-31 10:41:26'),(578,'Áo cardigan phối viền thắt nơ','ao-cardigan-phoi-vien-that-no-1713892017','FAVT021424SHOLA',1,3,'<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>','<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>','171389201720240424000657RAHoy1gKg2edfp3NmMbpU6lTRLtzZAomaGZBatBC.jpg',355.00,500.00,400.00,1000,1,40,9,1,2,1,'2025-04-16 06:18:06','2025-04-16 06:18:06'),(579,'Đầm babydoll tay dài cổ sơ mi','dam-babydoll-tay-dai-co-so-mi-1713892065','CBVH014824SDE',1,3,'<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>','<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>','171389206520240424000745gTMrIdfmTEkhaImDiRgYBzkY4pKQB3JRru6cZYRQ.webp',285.00,600.00,404.00,1000,1,84,3,1,4,1,'2025-03-16 23:26:13','2025-03-16 23:26:13'),(580,'Đầm babydoll tay dài cổ sơ mi','dam-babydoll-tay-dai-co-so-mi-1713892086','CBVH014824SKE',1,3,'<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>','<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>','17138921362024042400085664wd0OSPncVuhFpMDq9wgOWbWQKc7NhhPvlKqJCR.webp',285.00,600.00,404.00,1000,1,98,6,1,9,1,'2025-03-01 02:16:49','2025-03-01 02:16:49'),(581,'Váy trẻ em - nữ cá tính','ao-polo-nam-cotton-1714026323','APC24089',3,1,'<h1>Thiết Kế Can Phối Lịch L&atilde;m</h1>',NULL,'171435654320240429090903NljPmIPJvQDIoUHZifUYlCVOWdKQ7k6E0jqEVX8K.jpg',150.00,200.00,199.00,1000,1,41,5,1,2,1,'2025-03-12 13:05:29','2025-03-12 13:05:29'),(582,'Áo thun trơn FIT','ao-thun-tron-fit-1714894720','57E3464',2,2,'<p>&Aacute;o thun nam cổ tr&ograve;n, tay ngắn, kiểu d&aacute;ng Slim fit, form cơ bản.</p>\r\n\r\n<p>Chất liệu thun cao cấp, mang đến cho bạn nam sự trẻ trung, năng động nhưng cũng kh&ocirc;ng k&eacute;m phần hiện đại</p>','<p>Chi tiết bảo quản sản phẩm :&nbsp;</p>\r\n\r\n<p><strong>* C&aacute;c sản phẩm thuộc d&ograve;ng cao cấp (Senora) v&agrave; &aacute;o kho&aacute;c (dạ, tweed,&nbsp;l&ocirc;ng, phao) chỉ giặt kh&ocirc;,&nbsp;tuyệt đối kh&ocirc;ng giặt ướt.</strong></p>','171489517020240505144610xsE8uDQpnwbgs77c8RKlyXwLnM9M4nEe8t135lmi.jpg',200.00,350.00,320.00,1000,1,7,0,1,9,1,'2025-02-25 10:36:56','2025-02-25 10:36:56'),(583,'Áo thun nam DRX','ao-thun-nam-drx-1714894997','57E3025',2,3,'<p>&Aacute;o thun cổ tr&ograve;n, tay ngắn. D&aacute;ng xu&ocirc;ng. In h&igrave;nh v&agrave; chữ mặt trước.</p>\r\n\r\n<p>Mang phong c&aacute;ch khỏe khoắn, năng động với chất liệu thun co gi&atilde;n v&agrave; thấm h&uacute;t mồ h&ocirc;i tốt l&agrave; 1 team kh&ocirc;ng thể thiếu trong tủ đồ m&ugrave;a h&egrave; của mọi gia đ&igrave;nh. &Aacute;o c&oacute; độ co gi&atilde;n tốt, bền chắc, tho&aacute;ng m&aacute;t, thấm h&uacute;t mồ h&ocirc;i. Họa tiết in trẻ trung, nổi bật v&ocirc; c&ugrave;ng bắt mắt, l&agrave; điểm nhấn cho chiếc &aacute;o th&ecirc;m phần ấn tượng hơn.</p>',NULL,'1714895236202405051447162lKRQUZvB6diSBaZZCicH922vOTvnB1ZpIhEKDJi.jpg',250.00,300.00,270.00,1000,1,6,0,1,7,1,'2025-03-07 13:48:17','2025-03-07 13:48:17'),(584,'Balo da trơn','balo-da-tron-1714895486','51A1351',4,1,'<p>Balo da PU. Đ&oacute;ng mở bằng kh&oacute;a k&eacute;o kim loại. C&oacute; một quai cầm tay v&agrave; hai quai đeo vai c&oacute; thể điều chỉnh ở ph&iacute;a sau.&nbsp;</p>','<p>Chi tiết bảo quản sản phẩm :&nbsp;</p>\r\n\r\n<p><strong>* C&aacute;c sản phẩm thuộc d&ograve;ng cao cấp (Senora) v&agrave; &aacute;o kho&aacute;c (dạ, tweed,&nbsp;l&ocirc;ng, phao) chỉ giặt kh&ocirc;,&nbsp;tuyệt đối kh&ocirc;ng giặt ướt.</strong></p>\r\n\r\n<p>* Vải dệt kim: sau khi giặt sản phẩm phải được phơi ngang tr&aacute;nh bai gi&atilde;n.</p>\r\n\r\n<p>* Vải voan, lụa, chiffon n&ecirc;n giặt bằng tay.</p>\r\n\r\n<p>* Vải th&ocirc;, tuytsi, kaki kh&ocirc;ng c&oacute; phối hay trang tr&iacute; đ&aacute; cườm th&igrave; c&oacute; thể giặt m&aacute;y.</p>\r\n\r\n<p>* Vải th&ocirc;, tuytsi, kaki c&oacute;&nbsp;phối m&agrave;u tương phản hay trang tr&iacute; voan, lụa, đ&aacute; cườm th&igrave; cần giặt tay.</p>\r\n\r\n<p>* Đồ Jeans n&ecirc;n hạn chế giặt bằng m&aacute;y giặt v&igrave; sẽ l&agrave;m phai m&agrave;u jeans. Nếu giặt th&igrave;&nbsp;n&ecirc;n lộn tr&aacute;i sản phẩm khi giặt, đ&oacute;ng khuy, k&eacute;o kh&oacute;a, kh&ocirc;ng n&ecirc;n giặt chung c&ugrave;ng đồ s&aacute;ng m&agrave;u, tr&aacute;nh d&iacute;nh m&agrave;u v&agrave;o c&aacute;c sản phẩm kh&aacute;c.&nbsp;</p>\r\n\r\n<p>* C&aacute;c sản phẩm cần được giặt ngay kh&ocirc;ng ng&acirc;m tr&aacute;nh bị loang m&agrave;u, ph&acirc;n biệt m&agrave;u v&agrave; loại vải để tr&aacute;nh trường hợp vải phai. Kh&ocirc;ng n&ecirc;n giặt sản phẩm với x&agrave; ph&ograve;ng c&oacute; chất tẩy mạnh, n&ecirc;n giặt c&ugrave;ng x&agrave; ph&ograve;ng pha lo&atilde;ng.</p>\r\n\r\n<p>* C&aacute;c sản phẩm c&oacute; thể&nbsp;giặt bằng m&aacute;y th&igrave; chỉ n&ecirc;n để chế độ giặt nhẹ, vắt mức trung b&igrave;nh v&agrave; n&ecirc;n ph&acirc;n c&aacute;c loại sản phẩm c&ugrave;ng m&agrave;u v&agrave; c&ugrave;ng loại vải khi giặt.</p>\r\n\r\n<p>* N&ecirc;n phơi sản phẩm tại chỗ tho&aacute;ng m&aacute;t, tr&aacute;nh &aacute;nh nắng trực tiếp sẽ dễ bị phai bạc m&agrave;u, n&ecirc;n l&agrave;m kh&ocirc; quần &aacute;o bằng c&aacute;ch phơi ở những điểm gi&oacute; sẽ giữ m&agrave;u vải tốt hơn.</p>\r\n\r\n<p>* Những chất vải 100% cotton, kh&ocirc;ng n&ecirc;n phơi sản phẩm bằng mắc &aacute;o m&agrave; n&ecirc;n vắt ngang sản phẩm l&ecirc;n d&acirc;y phơi để tr&aacute;nh t&igrave;nh trạng rạn vải.</p>\r\n\r\n<p>* Khi ủi sản phẩm bằng b&agrave;n l&agrave; v&agrave; sử dụng chế độ hơi nước sẽ l&agrave;m cho sản phẩm dễ ủi phẳng, m&aacute;t v&agrave; kh&ocirc;ng bị ch&aacute;y, giữ m&agrave;u sản phẩm được đẹp v&agrave; bền l&acirc;u hơn. Nhiệt độ của b&agrave;n l&agrave; t&ugrave;y theo từng loại vải.&nbsp;</p>','171489548620240505145126tofctXNZQRqgmnq0jRdeDD2eYiQuy7H3R1QzlXCc.jpg',250.00,300.00,280.00,1000,1,7,1,1,5,1,'2025-02-11 13:10:37','2025-02-11 13:10:37'),(585,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715506062','17E3986',2,2,'<p>- &Aacute;o sơ mi tay d&agrave;i cổ đức kẻ sọc lịch thiệp.</p>\r\n\r\n<p>- Thiết kế kiểu&nbsp;d&aacute;ng regular rộng thoải m&aacute;i.</p>\r\n\r\n<p>- Họa tiết&nbsp;kẻ l&agrave; điểm nhấn cho chiếc &aacute;o th&ecirc;m trẻ trung v&agrave; bắt mắt</p>\r\n\r\n<p>- Kết hợp&nbsp;c&ugrave;ng quần &acirc;u, quần jeans, kaki ph&ugrave; hợp diện đi l&agrave;m, đi chơi, gặp gỡ đối t&aacute;c.</p>\r\n\r\n<p><strong>Th&ocirc;ng tin mẫu:</strong></p>\r\n\r\n<p><strong>Chiều cao:</strong>&nbsp;175 cm</p>\r\n\r\n<p><strong>C&acirc;n nặng:</strong>&nbsp;70 kg</p>\r\n\r\n<p><strong>Số đo 3 v&ograve;ng:</strong>98-75-97 cm</p>\r\n\r\n<p>Mẫu mặc size L</p>',NULL,'171550606220240512162742IBLbrH4bNZO1EfXxqwu47lACH8FcjuqBRVAXZiUO.png',200.00,250.00,220.00,990,1,15,4,1,9,1,'2025-01-12 00:28:13','2025-01-12 00:28:13'),(586,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715506368','17E3900',2,2,'<p>- &Aacute;o sơ mi tay d&agrave;i cổ đức kẻ sọc lịch thiệp.</p>\r\n\r\n<p>- Thiết kế kiểu&nbsp;d&aacute;ng regular rộng thoải m&aacute;i.</p>\r\n\r\n<p>- Họa tiết&nbsp;kẻ l&agrave; điểm nhấn cho chiếc &aacute;o th&ecirc;m trẻ trung v&agrave; bắt mắt</p>\r\n\r\n<p>- Kết hợp&nbsp;c&ugrave;ng quần &acirc;u, quần jeans, kaki ph&ugrave; hợp diện đi l&agrave;m, đi chơi, gặp gỡ đối t&aacute;c.</p>\r\n\r\n<p><strong>Th&ocirc;ng tin mẫu:</strong></p>\r\n\r\n<p><strong>Chiều cao:</strong>&nbsp;175 cm</p>\r\n\r\n<p><strong>C&acirc;n nặng:</strong>&nbsp;70 kg</p>\r\n\r\n<p><strong>Số đo 3 v&ograve;ng:</strong>98-75-97 cm</p>\r\n\r\n<p>Mẫu mặc size L</p>',NULL,'171550636820240512163248TGpAAYb1RhBsW8dXaRNWt8zWfV1r81X7Lss4XMhg.png',200.00,250.00,220.00,1000,1,53,2,1,9,1,'2025-02-20 10:49:18','2025-02-20 10:49:18'),(587,'ÁO SƠ MI HỌA TIẾT KẺ','ao-so-mi-hoa-tiet-ke-1715507335','17E3978',2,2,'<p>- &Aacute;o sơ mi tay d&agrave;i cổ đức kẻ sọc lịch thiệp.</p>\r\n\r\n<p>- Thiết kế kiểu&nbsp;d&aacute;ng regular rộng thoải m&aacute;i.</p>\r\n\r\n<p>- Họa tiết&nbsp;kẻ l&agrave; điểm nhấn cho chiếc &aacute;o th&ecirc;m trẻ trung v&agrave; bắt mắt</p>\r\n\r\n<p>- Kết hợp&nbsp;c&ugrave;ng quần &acirc;u, quần jeans, kaki ph&ugrave; hợp diện đi l&agrave;m, đi chơi, gặp gỡ đối t&aacute;c.</p>\r\n\r\n<p><strong>Th&ocirc;ng tin mẫu:</strong></p>\r\n\r\n<p><strong>Chiều cao:</strong>&nbsp;175 cm</p>\r\n\r\n<p><strong>C&acirc;n nặng:</strong>&nbsp;70 kg</p>\r\n\r\n<p><strong>Số đo 3 v&ograve;ng:</strong>98-75-97 cm</p>\r\n\r\n<p>Mẫu mặc size L</p>',NULL,'171550733520240512164855VYcPJXwBaMVJCCYazgiSoSoQPwZnVBpmzMHSGThi.jpg',200.00,250.00,220.00,999,1,21,4,1,9,1,'2025-04-10 04:41:49','2025-04-10 04:41:49'),(588,'ÁO DÀI TAY DÁNG BABYDOLL','ao-dai-tay-dang-babydoll-1715508483','17G1594',3,2,'<p>Thiết kế &aacute;o&nbsp;cổ tr&ograve;n diềm b&egrave;o nhỏ. Tay d&agrave;i bo chun co gi&atilde;n ở gấu. D&aacute;ng &aacute;o babydoll x&ograve;e đ&aacute;ng y&ecirc;u. Điểm nhấn l&agrave; h&agrave;ng hoa nh&iacute; được th&ecirc;u tỉ mỉ.&nbsp;Sử dụng chất vải th&ocirc; 1 lớp mềm mịn mang lại sự thoải m&aacute;i tuyệt đối cho b&eacute; y&ecirc;u.</p>\r\n\r\n<p><strong>Th&ocirc;ng tin mẫu:</strong></p>\r\n\r\n<p><strong>Chiều cao:</strong>&nbsp;128&nbsp;cm</p>\r\n\r\n<p><strong>C&acirc;n nặng:</strong>&nbsp;28&nbsp;kg</p>\r\n\r\n<p><strong>Mẫu mặc size 8-9</strong></p>\r\n\r\n<p>Lưu &yacute;: M&agrave;u sắc sản phẩm thực tế sẽ c&oacute; sự ch&ecirc;nh lệch nhỏ so với ảnh&nbsp;do điều kiện &aacute;nh s&aacute;ng khi chụp v&agrave; m&agrave;u sắc hiển thị&nbsp;qua mản h&igrave;nh m&aacute;y t&iacute;nh/ điện&nbsp;thoại.</p>',NULL,'17155084832024051217080388Wh3KFOAt7ql65nrpwtHbzSWxMx4Nc37KR7ce8a.jpg',200.00,250.00,240.00,994,1,41,5,1,9,1,'2025-04-15 15:01:15','2025-04-15 15:01:15'),(589,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715508545','12G1532',3,2,'<p>Thiết kế &aacute;o&nbsp;cổ tr&ograve;n diềm b&egrave;o nhỏ. Tay d&agrave;i bo chun co gi&atilde;n ở gấu. D&aacute;ng &aacute;o babydoll x&ograve;e đ&aacute;ng y&ecirc;u. Điểm nhấn l&agrave; h&agrave;ng hoa nh&iacute; được th&ecirc;u tỉ mỉ.&nbsp;Sử dụng chất vải th&ocirc; 1 lớp mềm mịn mang lại sự thoải m&aacute;i tuyệt đối cho b&eacute; y&ecirc;u.</p>\r\n\r\n<p><strong>Th&ocirc;ng tin mẫu:</strong></p>\r\n\r\n<p><strong>Chiều cao:</strong>&nbsp;128&nbsp;cm</p>\r\n\r\n<p><strong>C&acirc;n nặng:</strong>&nbsp;28&nbsp;kg</p>\r\n\r\n<p><strong>Mẫu mặc size 8-9</strong></p>\r\n\r\n<p>Lưu &yacute;: M&agrave;u sắc sản phẩm thực tế sẽ c&oacute; sự ch&ecirc;nh lệch nhỏ so với ảnh&nbsp;do điều kiện &aacute;nh s&aacute;ng khi chụp v&agrave; m&agrave;u sắc hiển thị&nbsp;qua mản h&igrave;nh m&aacute;y t&iacute;nh/ điện&nbsp;thoại.</p>',NULL,'1715508545202405121709058NJwGrvUOwf3k2jqzM82zxuMj4VU9DCwLTbcXog0.jpg',200.00,250.00,240.00,1000,1,40,2,1,3,0,'2025-04-16 13:00:51','2025-04-16 13:00:51'),(590,'CÀ VẠT NAM','ca-vat-nam-1715508660','54E2563',4,2,'<p>Họa tiết thanh lịch m&agrave;u sắc đa dạng, C&agrave; vạt đẹp sẽ l&agrave; phụ kiện gi&uacute;p c&aacute;c qu&yacute; &ocirc;ng nổi bật đầy nam t&iacute;nh. Chất liệu lụa cao cấp mềm mịn tạo cảm gi&aacute;c thoải m&aacute;i khi sử dụng.</p>\r\n\r\n<p>Phối hợp c&ugrave;ng với vest tạo n&ecirc;n một phong c&aacute;ch thời&nbsp;trang mới mẻ, lịch sự v&agrave; trang trọng.</p>\r\n\r\n<p>M&agrave;u sắc:&nbsp;Bạc H&agrave; -&nbsp;Xanh Cổ Vịt Đậm -&nbsp;Xanh Dương Đậm -&nbsp;Họa tiết Ghi Kh&oacute;i</p>',NULL,'171550866020240512171100kA6iVA5Dp4hjzv1HJtZSHTUOei5bnVNUw4AZPAwb.jpg',200.00,250.00,240.00,982,1,77,4,1,10,1,'2025-04-04 20:00:31','2025-04-04 20:00:31'),(591,'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG','set-ao-2-day-phoi-beo-xep-tang-1715868067','12G1535',3,2,'<p>Thiết kế &aacute;o&nbsp;cổ tr&ograve;n diềm b&egrave;o nhỏ. Tay d&agrave;i bo chun co gi&atilde;n ở gấu. D&aacute;ng &aacute;o babydoll x&ograve;e đ&aacute;ng y&ecirc;u. Điểm nhấn l&agrave; h&agrave;ng hoa nh&iacute; được th&ecirc;u tỉ mỉ.&nbsp;Sử dụng chất vải th&ocirc; 1 lớp mềm mịn mang lại sự thoải m&aacute;i tuyệt đối cho b&eacute; y&ecirc;u.</p>\r\n\r\n<p><strong>Th&ocirc;ng tin mẫu:</strong></p>\r\n\r\n<p><strong>Chiều cao:</strong>&nbsp;128&nbsp;cm</p>\r\n\r\n<p><strong>C&acirc;n nặng:</strong>&nbsp;28&nbsp;kg</p>\r\n\r\n<p><strong>Mẫu mặc size 8-9</strong></p>\r\n\r\n<p>Lưu &yacute;: M&agrave;u sắc sản phẩm thực tế sẽ c&oacute; sự ch&ecirc;nh lệch nhỏ so với ảnh&nbsp;do điều kiện &aacute;nh s&aacute;ng khi chụp v&agrave; m&agrave;u sắc hiển thị&nbsp;qua mản h&igrave;nh m&aacute;y t&iacute;nh/ điện&nbsp;thoại.</p>',NULL,'171586806720240516210107vDqLNRfrT6gciL6qVJlBcK4X5mqVXyL5Np78XDuX.jpg',200.00,250.00,240.00,973,1,67,7,1,1,1,'2025-02-02 13:00:05','2025-02-02 13:00:05');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sizes`
--

DROP TABLE IF EXISTS `sizes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sizes` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sizes`
--

LOCK TABLES `sizes` WRITE;
/*!40000 ALTER TABLE `sizes` DISABLE KEYS */;
INSERT INTO `sizes` VALUES (1,'S','2025-03-08 20:09:14','2025-03-08 20:09:14'),(2,'M','2025-04-04 00:58:54','2025-04-04 00:58:54'),(3,'L','2025-01-25 16:26:54','2025-01-25 16:26:54'),(4,'XL','2025-03-26 07:17:46','2025-03-26 07:17:46'),(5,'2XL','2025-04-18 11:08:09','2025-04-18 11:08:09'),(6,'3XL','2025-02-14 09:47:29','2025-02-14 09:47:29'),(7,'4XL','2025-01-20 15:33:01','2025-01-20 15:33:01'),(8,'5XL','2025-03-27 00:22:37','2025-03-27 00:22:37');
/*!40000 ALTER TABLE `sizes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tags`
--

DROP TABLE IF EXISTS `tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tags` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `slug` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tags_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tags`
--

LOCK TABLES `tags` WRITE;
/*!40000 ALTER TABLE `tags` DISABLE KEYS */;
INSERT INTO `tags` VALUES (8,'sự kiện mới','su-kien-moi','2025-01-07 03:14:05','2025-01-07 03:14:05');
/*!40000 ALTER TABLE `tags` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transactions`
--

DROP TABLE IF EXISTS `transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `customer_id` int unsigned DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `phone_number` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `address` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci NOT NULL,
  `customer_notes` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci,
  `notes` longtext CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci,
  `amount` double(8,2) NOT NULL,
  `score_awards` double(8,2) NOT NULL DEFAULT '0.00',
  `admin_id_status_shipped` int unsigned DEFAULT NULL,
  `admin_id_status_delivered` int unsigned DEFAULT NULL,
  `admin_id_status_cancel` int unsigned DEFAULT NULL,
  `payment_method` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci DEFAULT 'code',
  `status` int NOT NULL DEFAULT '0',
  `is_pay` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `order_id_unique` (`order_id`),
  KEY `customer_id` (`customer_id`),
  KEY `admin_id_status_shipped` (`admin_id_status_shipped`),
  KEY `admin_id_status_delivered` (`admin_id_status_delivered`),
  KEY `admin_id_status_cancel` (`admin_id_status_cancel`),
  CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `transactions_ibfk_3` FOREIGN KEY (`admin_id_status_shipped`) REFERENCES `admins` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `transactions_ibfk_4` FOREIGN KEY (`admin_id_status_delivered`) REFERENCES `admins` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `transactions_ibfk_5` FOREIGN KEY (`admin_id_status_cancel`) REFERENCES `admins` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions`
--

LOCK TABLES `transactions` WRITE;
/*!40000 ALTER TABLE `transactions` DISABLE KEYS */;
INSERT INTO `transactions` VALUES (1,'ORD202404240001519MV',NULL,'Nguyễn Văn A','0351234567','Hà Nội','Giao vào buổi sáng',NULL,400.00,0.00,1,1,NULL,NULL,2,0,'2025-01-16 15:02:32','2025-01-16 15:02:32'),(2,'ORD20240424223402TDH',NULL,'NguyenVietHa','0793330769','Hải Dương',NULL,NULL,400.00,0.00,1,1,NULL,NULL,2,0,'2025-03-01 17:30:25','2025-03-01 17:30:25'),(4,'ORD20240429093524XS5',64,'NguyenVietHa','0793330769','Hải Dương',NULL,NULL,603.00,0.00,1,1,NULL,NULL,2,0,'2025-01-12 18:24:33','2025-01-12 18:24:33'),(5,'ORD20240429093554MH2',64,'NguyenVietHa','0793330769','Hải Dương',NULL,NULL,400.00,0.00,1,1,NULL,NULL,2,0,'2025-04-30 15:31:27','2025-04-30 15:31:27'),(6,'ORD20240429093703GAW',64,'NguyenVietHa','0793330769','Hải Dương',NULL,NULL,416.00,0.00,1,1,NULL,NULL,2,0,'2025-03-24 22:23:42','2025-03-24 22:23:42'),(8,'ORD20240429100723SEJ',64,'NguyenVietHa','0793330769','Hải Dương',NULL,NULL,400.00,0.00,NULL,NULL,NULL,NULL,0,0,'2025-02-25 17:24:08','2025-02-25 17:24:08'),(9,'ORD20240429100744ZRH',64,'NguyenVietHa','0793330769','Hải Dương',NULL,NULL,398.00,0.00,18,NULL,NULL,NULL,1,0,'2025-01-30 19:49:37','2025-01-30 19:49:37'),(11,'ORD20240429172607PJR',64,'NguyenVietHa','0793330769','Hải Dương',NULL,NULL,404.00,0.00,NULL,NULL,NULL,NULL,0,0,'2025-04-12 22:55:38','2025-04-12 22:55:38'),(12,'ORD20240429173821U2H',64,'NguyenVietHa','0793330769','Hải Dương',NULL,'Lỗi hệ thống đã xảy ra',404.00,0.00,NULL,NULL,NULL,NULL,3,0,'2025-03-02 07:09:25','2025-03-02 07:09:25'),(13,'ORD20240429173923KLD',64,'NguyenVietHa','0793330769','Hải Dương',NULL,NULL,400.00,0.00,NULL,NULL,NULL,NULL,0,0,'2025-04-26 15:00:10','2025-04-26 15:00:10'),(14,'ORD2024042918005917Q',64,'NguyenVietHa','0793330769','Hải Dương',NULL,NULL,1200.00,0.00,NULL,NULL,NULL,NULL,0,0,'2025-02-07 05:32:37','2025-02-07 05:32:37'),(15,'ORD20240512171308M99',64,'NguyenVietHa','0793330769','Hải Dương',NULL,'Hết hàng',400.00,0.00,NULL,NULL,1,NULL,3,0,'2025-03-21 06:42:37','2025-03-21 06:42:37'),(16,'ORD20240517124131NZH',64,'Nguyen Viet Ha','0793330769','Hải Dương',NULL,NULL,1640.00,0.00,NULL,NULL,NULL,NULL,0,0,'2025-02-14 16:55:14','2025-02-14 16:55:14'),(17,'ORD20240517124213UCU',64,'Nguyen Viet Ha','0793330769','Hải Dương',NULL,'Lỗi hệ thống đã xảy ra',220.00,0.00,NULL,NULL,NULL,NULL,3,0,'2025-04-16 16:28:21','2025-04-16 16:28:21'),(18,'ORD20240517124251Y6I',64,'Nguyen Viet Ha','0793330769','Hải Dương',NULL,NULL,220.00,0.00,NULL,NULL,NULL,NULL,0,0,'2025-02-04 07:36:08','2025-02-04 07:36:08'),(19,'ORD2024072017101049Y',NULL,'09812489292','09812489292','09812489292','09812489292',NULL,440.00,0.00,NULL,NULL,NULL,NULL,0,0,'2025-04-05 12:35:34','2025-04-05 12:35:34'),(20,'ORD20240720173638MOR',NULL,'098128333','098128333','098128333 098128333','098128333 098128333 098128333',NULL,240.00,0.00,NULL,NULL,NULL,'vnpay',0,0,'2025-01-10 16:09:29','2025-01-10 16:09:29'),(21,'ORD20240720174021ODV',NULL,'0981248923','0981248923','0981248923 0981248923','0981248923 0981248923 0981248923','Lỗi hệ thống đã xảy ra',240.00,0.00,NULL,NULL,NULL,'vnpay',3,0,'2025-01-05 19:00:42','2025-01-05 19:00:42'),(22,'ORD20240720174120R4C',NULL,'0981248923','0981248923','0981248923','0981248923','Lỗi hệ thống đã xảy ra',240.00,0.00,NULL,NULL,NULL,'vnpay',3,0,'2025-04-25 22:35:02','2025-04-25 22:35:02'),(23,'ORD20240720174247FIC',NULL,'0981248923','0981248923','0981248923','0981248923','Lỗi hệ thống đã xảy ra',240.00,0.00,NULL,NULL,NULL,'vnpay',3,0,'2025-03-22 07:53:11','2025-03-22 07:53:11'),(24,'ORD20240720174817QX4',NULL,'0981248920','0981248920','0981248920','0981248920','Lỗi hệ thống đã xảy ra',480.00,0.00,NULL,NULL,NULL,'vnpay',3,0,'2025-02-26 19:40:48','2025-02-26 19:40:48'),(25,'ORD20240720174853YRM',NULL,'0981248920','0981248920','0981248920','0981248920',NULL,440.00,0.00,NULL,NULL,NULL,'vnpay',0,0,'2025-02-13 02:44:28','2025-02-13 02:44:28'),(26,'ORD20240720175557R7Q',NULL,'0981248920','0981248920','0981248920','0981248920',NULL,440.00,0.00,NULL,NULL,NULL,'vnpay',0,0,'2025-02-15 02:39:58','2025-02-15 02:39:58'),(27,'ORD202407201758595CW',NULL,'0981248925','0981248925','0981248925','0981248925','Lỗi hệ thống đã xảy ra',660.00,0.00,NULL,NULL,NULL,'vnpay',3,0,'2025-04-07 05:06:27','2025-04-07 05:06:27'),(28,'ORD2024072018001419X',NULL,'0981248333','0981248333','0981248333','0981248333','Lỗi hệ thống đã xảy ra',220.00,0.00,NULL,NULL,NULL,'vnpay',3,0,'2025-04-16 17:32:23','2025-04-16 17:32:23'),(29,'ORD202407201801387OC',NULL,'0981248333','0981248333','0981248333','0981248333',NULL,220.00,0.00,NULL,NULL,NULL,'vnpay',0,0,'2025-01-01 00:22:38','2025-01-01 00:22:38'),(30,'ORD20240720180305HXT',NULL,'0981248333','0981248333','0981248333','0981248333',NULL,220.00,0.00,NULL,NULL,NULL,'vnpay',0,0,'2025-02-12 21:15:57','2025-02-12 21:15:57'),(31,'ORD20240720180606E9B',NULL,'0981248333','0981248333','0981248333','0981248333','Lỗi hệ thống đã xảy ra',220.00,0.00,NULL,NULL,NULL,'vnpay',3,0,'2025-04-05 09:11:54','2025-04-05 09:11:54'),(32,'ORD20240720180720QKB',NULL,'0981248922','0981248922','0981248922','0981248922',NULL,240.00,0.00,NULL,NULL,NULL,'vnpay',0,0,'2025-04-14 06:11:43','2025-04-14 06:11:43'),(33,'ORD20240720180901KCP',NULL,'0908124822','0908124822','0908124822','0908124822',NULL,460.00,0.00,NULL,NULL,NULL,'vnpay',0,0,'2025-04-24 03:22:52','2025-04-24 03:22:52'),(34,'ORD20240720180946LNC',NULL,'0908124822','0908124822','0908124822','0908124822',NULL,900.00,0.00,NULL,NULL,NULL,'vnpay',0,0,'2025-01-16 22:19:17','2025-01-16 22:19:17'),(35,'ORD20240720181254MIU',NULL,'0981248920','0981248920','0981248920','0981248920',NULL,240.00,0.00,NULL,NULL,NULL,'vnpay',0,0,'2025-04-11 05:27:44','2025-04-11 05:27:44'),(36,'ORD20240720181332AAR',NULL,'0981248920','0981248920','0981248920',NULL,NULL,240.00,0.00,NULL,NULL,NULL,'vnpay',0,0,'2025-04-04 08:20:56','2025-04-04 08:20:56'),(37,'ORD20240720181531SSW',NULL,'0914394493','0914394493','0914394493',NULL,NULL,240.00,0.00,NULL,NULL,NULL,'vnpay',0,0,'2025-02-16 01:21:28','2025-02-16 01:21:28'),(38,'ORD202407201816123M1',NULL,'0914394493','0914394493','0914394493',NULL,'Lỗi hệ thống đã xảy ra',240.00,0.00,NULL,NULL,NULL,'vnpay',3,0,'2025-03-12 05:44:31','2025-03-12 05:44:31'),(39,'ORD20240720181707APD',NULL,'0914394493','0914394493','0914394493',NULL,NULL,240.00,0.00,NULL,NULL,NULL,'vnpay',0,0,'2025-04-04 00:38:12','2025-04-04 00:38:12'),(40,'ORD20240720181754C82',NULL,'0914394493','0914394493','0914394493',NULL,NULL,240.00,0.00,NULL,NULL,NULL,'vnpay',0,0,'2025-01-15 09:57:31','2025-01-15 09:57:31'),(41,'ORD20240720181924MIO',NULL,'0914394493','0914394493','0914394493',NULL,NULL,240.00,0.00,NULL,NULL,NULL,'vnpay',0,0,'2025-02-02 23:52:57','2025-02-02 23:52:57'),(42,'ORD20240720182202FA0',NULL,'0914394493','0914394493','0914394493',NULL,NULL,240.00,0.00,NULL,NULL,NULL,'vnpay',0,0,'2025-01-02 17:32:12','2025-01-02 17:32:12'),(43,'ORD20240720182315TGK',NULL,'0914394493','0914394493','0914394493',NULL,'Lỗi hệ thống đã xảy ra',240.00,0.00,NULL,NULL,NULL,'vnpay',3,0,'2025-01-30 16:02:11','2025-01-30 16:02:11'),(44,'ORD20240720182357LIB',NULL,'0914394493','0914394493','0914394493',NULL,NULL,240.00,0.00,NULL,NULL,NULL,'vnpay',0,0,'2025-01-24 03:34:22','2025-01-24 03:34:22'),(45,'ORD20240720192326I8D',NULL,'0981248920','0981248920','0981248920','0981248920',NULL,240.00,0.00,NULL,NULL,NULL,'vnpay',0,0,'2025-01-27 17:45:16','2025-01-27 17:45:16'),(46,'ORD202407201923444OX',NULL,'0981248920','0981248920','0981248920','0981248920',NULL,240.00,0.00,NULL,NULL,NULL,'vnpay',0,0,'2025-03-06 06:03:15','2025-03-06 06:03:15'),(47,'ORD20240720192417ET7',NULL,'0123 456 789','0123 456 789','0123 456 789',NULL,'Lỗi hệ thống đã xảy ra',240.00,0.00,NULL,NULL,NULL,'vnpay',3,0,'2025-01-02 01:00:30','2025-01-02 01:00:30'),(48,'ORD20240720192609V8M',NULL,'09812489200','09812489200','09812489200',NULL,'Lỗi hệ thống đã xảy ra',240.00,0.00,NULL,NULL,NULL,NULL,3,0,'2025-02-22 10:52:45','2025-02-22 10:52:45'),(49,'ORD20240720192743K6V',NULL,'09812489200','09812489200','09812489200',NULL,'Lỗi hệ thống đã xảy ra',240.00,0.00,NULL,NULL,NULL,'vnpay',3,0,'2025-01-20 03:22:18','2025-01-20 03:22:18'),(50,'ORD20240720193006DSS',NULL,'0868563617','0868563617','0868563617',NULL,'Lỗi hệ thống đã xảy ra',220.00,0.00,NULL,NULL,NULL,'vnpay',3,0,'2025-02-28 08:13:16','2025-02-28 08:13:16'),(51,'ORD20240720193219EJ9',NULL,'0868563617','0868563617','0868563617',NULL,NULL,240.00,0.00,NULL,NULL,NULL,'vnpay',0,0,'2025-04-25 06:59:27','2025-04-25 06:59:27'),(52,'ORD20240720193310KFQ',NULL,'0868563617','0868563617','0868563617',NULL,NULL,240.00,0.00,NULL,NULL,NULL,'vnpay',0,0,'2025-02-06 10:17:33','2025-02-06 10:17:33'),(53,'ORD20240720195439EWO',NULL,'0868563617','0868563617','0868563617',NULL,'Giao dịch thành công',240.00,0.00,NULL,NULL,NULL,'vnpay',0,1,'2025-03-21 06:29:19','2025-03-21 06:29:19'),(54,'ORD20240720201156A8W',NULL,'Nguyễn Văn A','0981222333','HN',NULL,'Giao dịch thành công',240.00,0.00,NULL,NULL,NULL,'vnpay',0,1,'2025-02-17 01:34:00','2025-02-17 01:34:00'),(55,'ORD20240720201329O8P',NULL,'0981222333','0981222333','0981222333',NULL,NULL,960.00,0.00,NULL,NULL,NULL,'cod',0,0,'2025-04-28 12:22:04','2025-04-28 12:22:04'),(56,'ORD20240720201357O5K',NULL,'0981222333','0981222333','0981222333','0981222333','Giao dịch thành công',960.00,0.00,NULL,NULL,NULL,'vnpay',0,1,'2025-03-28 09:08:25','2025-03-28 09:08:25'),(57,'ORD20240720201619VUL',65,'Nguyễn Văn A','0981248222','Hà Nội',NULL,NULL,1400.00,0.00,NULL,NULL,NULL,'vnpay',0,0,'2025-03-21 08:35:52','2025-03-21 08:35:52'),(58,'ORD20240720201750QBC',65,'Nguyễn Văn A','0981248222','Hà Nội',NULL,NULL,1400.00,0.00,NULL,NULL,NULL,'vnpay',0,0,'2025-01-18 15:34:08','2025-01-18 15:34:08'),(59,'ORD20240720202426MT0',65,'Nguyễn Văn A','0981248222','Hà Nội',NULL,'Giao dịch thành công',1400.00,0.00,NULL,NULL,NULL,'vnpay',0,1,'2025-04-01 04:03:03','2025-04-01 04:03:03'),(60,'ORD2024072020320174E',65,'Nguyễn Văn A','0981248222','Hà Nội',NULL,NULL,240.00,0.00,NULL,NULL,NULL,'cod',0,0,'2025-02-07 21:32:53','2025-02-07 21:32:53'),(61,'ORD20240720203250BRU',NULL,'0981248222','0981248222','0981248222',NULL,NULL,220.00,0.00,NULL,NULL,NULL,'cod',0,0,'2025-02-08 23:35:16','2025-02-08 23:35:16'),(62,'ORD20240720203309CFD',NULL,'0981248222','0981248222','0981248222',NULL,'Giao dịch thành công',240.00,0.00,NULL,NULL,NULL,'vnpay',0,1,'2025-03-23 05:17:44','2025-03-23 05:17:44'),(63,'ORD20240720203423BHV',NULL,'0981248222','0981248222','0981248222',NULL,NULL,240.00,0.00,NULL,NULL,NULL,'vnpay',0,0,'2025-02-19 03:42:53','2025-02-19 03:42:53');
/*!40000 ALTER TABLE `transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `variants`
--

DROP TABLE IF EXISTS `variants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `variants` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int unsigned NOT NULL,
  `variant_product_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `product_id` (`product_id`),
  KEY `variant_product_id` (`variant_product_id`),
  CONSTRAINT `variants_fk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `variants_fk_2` FOREIGN KEY (`variant_product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `variants`
--

LOCK TABLES `variants` WRITE;
/*!40000 ALTER TABLE `variants` DISABLE KEYS */;
INSERT INTO `variants` VALUES (1,566,567,'2025-01-03 02:41:16','2025-01-03 02:41:16'),(2,566,568,'2025-04-14 02:17:37','2025-04-14 02:17:37'),(5,569,570,'2025-01-30 03:24:24','2025-01-30 03:24:24'),(6,580,575,'2025-03-18 10:09:08','2025-03-18 10:09:08'),(10,591,589,'2025-02-24 16:32:30','2025-02-24 16:32:30');
/*!40000 ALTER TABLE `variants` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wishlists`
--

DROP TABLE IF EXISTS `wishlists`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wishlists` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `customer_id` int unsigned NOT NULL,
  `product_id` int unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `product_id` (`product_id`),
  KEY `wishlists_ibfk_1` (`customer_id`),
  CONSTRAINT `wishlists_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `wishlists_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wishlists`
--

LOCK TABLES `wishlists` WRITE;
/*!40000 ALTER TABLE `wishlists` DISABLE KEYS */;
/*!40000 ALTER TABLE `wishlists` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-04-11 20:00:38
