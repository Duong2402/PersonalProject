-- MySQL dump 10.13  Distrib 8.0.36, for Win64 (x86_64)
--
-- Host: localhost    Database: personalfinancedb
-- ------------------------------------------------------
-- Server version	8.0.37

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
-- Table structure for table `__efmigrationshistory`
--

DROP TABLE IF EXISTS `__efmigrationshistory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `__efmigrationshistory` (
  `MigrationId` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ProductVersion` varchar(32) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`MigrationId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `__efmigrationshistory`
--

LOCK TABLES `__efmigrationshistory` WRITE;
/*!40000 ALTER TABLE `__efmigrationshistory` DISABLE KEYS */;
INSERT INTO `__efmigrationshistory` VALUES ('20260129172613_InitialIdentitySetup','8.0.11'),('20260204093331_UpdateWalletWithBankInfo','8.0.11'),('20260204094925_AddTransactionSoftDeleteAndNaming','8.0.11'),('20260207033845_UpdateTaxAndGoalNaming','8.0.11'),('20260207135334_UpdateUsertaxprofileWithWallet','8.0.11');
/*!40000 ALTER TABLE `__efmigrationshistory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aspnetroleclaims`
--

DROP TABLE IF EXISTS `aspnetroleclaims`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aspnetroleclaims` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `RoleId` int NOT NULL,
  `ClaimType` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `ClaimValue` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  PRIMARY KEY (`Id`),
  KEY `IX_AspNetRoleClaims_RoleId` (`RoleId`),
  CONSTRAINT `FK_AspNetRoleClaims_AspNetRoles_RoleId` FOREIGN KEY (`RoleId`) REFERENCES `aspnetroles` (`Id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aspnetroleclaims`
--

LOCK TABLES `aspnetroleclaims` WRITE;
/*!40000 ALTER TABLE `aspnetroleclaims` DISABLE KEYS */;
/*!40000 ALTER TABLE `aspnetroleclaims` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aspnetroles`
--

DROP TABLE IF EXISTS `aspnetroles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aspnetroles` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `Name` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `NormalizedName` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `ConcurrencyStamp` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `RoleNameIndex` (`NormalizedName`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aspnetroles`
--

LOCK TABLES `aspnetroles` WRITE;
/*!40000 ALTER TABLE `aspnetroles` DISABLE KEYS */;
/*!40000 ALTER TABLE `aspnetroles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aspnetuserclaims`
--

DROP TABLE IF EXISTS `aspnetuserclaims`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aspnetuserclaims` (
  `Id` int NOT NULL AUTO_INCREMENT,
  `UserId` int NOT NULL,
  `ClaimType` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `ClaimValue` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  PRIMARY KEY (`Id`),
  KEY `IX_AspNetUserClaims_UserId` (`UserId`),
  CONSTRAINT `FK_AspNetUserClaims_users_UserId` FOREIGN KEY (`UserId`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aspnetuserclaims`
--

LOCK TABLES `aspnetuserclaims` WRITE;
/*!40000 ALTER TABLE `aspnetuserclaims` DISABLE KEYS */;
/*!40000 ALTER TABLE `aspnetuserclaims` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aspnetuserlogins`
--

DROP TABLE IF EXISTS `aspnetuserlogins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aspnetuserlogins` (
  `LoginProvider` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ProviderKey` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `ProviderDisplayName` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `UserId` int NOT NULL,
  PRIMARY KEY (`LoginProvider`,`ProviderKey`),
  KEY `IX_AspNetUserLogins_UserId` (`UserId`),
  CONSTRAINT `FK_AspNetUserLogins_users_UserId` FOREIGN KEY (`UserId`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aspnetuserlogins`
--

LOCK TABLES `aspnetuserlogins` WRITE;
/*!40000 ALTER TABLE `aspnetuserlogins` DISABLE KEYS */;
/*!40000 ALTER TABLE `aspnetuserlogins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aspnetuserroles`
--

DROP TABLE IF EXISTS `aspnetuserroles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aspnetuserroles` (
  `UserId` int NOT NULL,
  `RoleId` int NOT NULL,
  PRIMARY KEY (`UserId`,`RoleId`),
  KEY `IX_AspNetUserRoles_RoleId` (`RoleId`),
  CONSTRAINT `FK_AspNetUserRoles_AspNetRoles_RoleId` FOREIGN KEY (`RoleId`) REFERENCES `aspnetroles` (`Id`) ON DELETE CASCADE,
  CONSTRAINT `FK_AspNetUserRoles_users_UserId` FOREIGN KEY (`UserId`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aspnetuserroles`
--

LOCK TABLES `aspnetuserroles` WRITE;
/*!40000 ALTER TABLE `aspnetuserroles` DISABLE KEYS */;
/*!40000 ALTER TABLE `aspnetuserroles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `aspnetusertokens`
--

DROP TABLE IF EXISTS `aspnetusertokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `aspnetusertokens` (
  `UserId` int NOT NULL,
  `LoginProvider` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `Value` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  PRIMARY KEY (`UserId`,`LoginProvider`,`Name`),
  CONSTRAINT `FK_AspNetUserTokens_users_UserId` FOREIGN KEY (`UserId`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aspnetusertokens`
--

LOCK TABLES `aspnetusertokens` WRITE;
/*!40000 ALTER TABLE `aspnetusertokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `aspnetusertokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `budgets`
--

DROP TABLE IF EXISTS `budgets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `budgets` (
  `budget_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `category_id` int DEFAULT NULL,
  `amount_limit` decimal(15,2) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  PRIMARY KEY (`budget_id`),
  KEY `category_id` (`category_id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `budgets_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`),
  CONSTRAINT `budgets_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `budgets`
--

LOCK TABLES `budgets` WRITE;
/*!40000 ALTER TABLE `budgets` DISABLE KEYS */;
INSERT INTO `budgets` VALUES (1,1,2,3000000.00,'2024-01-01','2024-01-31'),(4,1,4,100000.00,'2026-02-10','2026-02-28'),(5,1,7,1200000.00,'2026-02-09','2026-12-30');
/*!40000 ALTER TABLE `budgets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `categories`
--

DROP TABLE IF EXISTS `categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categories` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `category_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `type` enum('Income','Expense') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  PRIMARY KEY (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Lương','Income'),(2,'Ăn uống','Expense'),(3,'Di chuyển','Expense'),(4,'Mua sắm','Expense'),(5,'Thuế','Expense'),(6,'Thu nhập khác','Income'),(7,'Giải trí','Expense'),(8,'Giáo dục','Expense'),(9,'Sức khỏe','Expense'),(10,'Chi tiêu khác','Expense');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `notification_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `title` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `type` enum('Info','Warning','Success') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'Info',
  `is_read` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`notification_id`),
  KEY `user_id1` (`user_id`),
  CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES (5,1,'Cảnh báo chi tiêu','Bạn đã tiêu quá 80% ngân sách tháng.','Warning',1,'2026-02-03 06:08:33'),(6,1,'Nhắc nhở hạn nợ','Hóa đơn thẻ tín dụng sẽ đến hạn sau 2 ngày.','Warning',1,'2026-02-02 06:08:33'),(7,1,'Thu nhập mới','Bạn vừa nhận được khoản tiền chuyển khoản 5.000.000đ.','Success',1,'2026-02-01 06:08:33'),(8,1,'Cảnh báo vượt hạn mức','Bạn đã chi tiêu 300,000đ cho \'Mua sắm\', vượt quá hạn mức (100,000đ) từ 10/02 đến 28/02.','Warning',1,'2026-02-10 02:40:55'),(9,1,'Trích quỹ tự động thành công','Tháng qua bạn dư 8,500,000đ. Đã trích 850,000đ vào quỹ tiết kiệm.','Success',1,'2026-02-10 03:39:47'),(10,1,'Trích quỹ tự động thành công','Tháng qua bạn dư 6,850,000đ. Đã trích 685,000đ vào quỹ tiết kiệm.','Success',0,'2026-03-18 02:02:44');
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `savinggoals`
--

DROP TABLE IF EXISTS `savinggoals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `savinggoals` (
  `goal_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `goal_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `target_amount` decimal(15,2) NOT NULL,
  `current_amount` decimal(15,2) DEFAULT '0.00',
  `start_date` date DEFAULT NULL,
  `target_date` date DEFAULT NULL,
  `status` enum('Active','Completed','Cancelled') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'Active',
  PRIMARY KEY (`goal_id`),
  KEY `user_id2` (`user_id`),
  CONSTRAINT `savinggoals_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `savinggoals`
--

LOCK TABLES `savinggoals` WRITE;
/*!40000 ALTER TABLE `savinggoals` DISABLE KEYS */;
INSERT INTO `savinggoals` VALUES (1,1,'Mua xe máy',50000000.00,50500000.00,'2026-02-03','2026-06-30','Completed'),(2,1,'Mua Xe Máy Honda',50000000.00,15200000.00,'2026-02-03','2026-12-31','Active'),(3,1,'Mua MacBook Pro',45000000.00,45000000.00,'2025-01-01','2025-12-01','Completed'),(4,1,'Đi du lịch Châu Âu',100000000.00,5000000.00,'2025-05-01','2026-01-01','Cancelled'),(5,1,'Mua BMW',1000000000.00,0.00,'2026-02-03','2026-12-31','Cancelled'),(6,1,'mua Iphone 16',30000000.00,30000000.00,'2026-02-03','2026-07-31','Cancelled'),(7,1,'Cưới vợ',300000000.00,0.00,'2026-02-03','2026-12-31','Active'),(8,1,'Xây nhà',30000000000.00,0.00,'2026-02-03','2027-12-31','Active');
/*!40000 ALTER TABLE `savinggoals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transactions`
--

DROP TABLE IF EXISTS `transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions` (
  `transaction_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `category_id` int DEFAULT NULL,
  `amount` decimal(15,2) NOT NULL,
  `note` text CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `transaction_date` date NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `wallet_id` int DEFAULT NULL,
  `goal_id` int DEFAULT NULL,
  `is_delete` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`transaction_id`),
  KEY `category_id1` (`category_id`),
  KEY `goal_id` (`goal_id`),
  KEY `user_id3` (`user_id`),
  KEY `wallet_id` (`wallet_id`),
  CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  CONSTRAINT `transactions_ibfk_2` FOREIGN KEY (`category_id`) REFERENCES `categories` (`category_id`),
  CONSTRAINT `transactions_ibfk_3` FOREIGN KEY (`wallet_id`) REFERENCES `wallets` (`wallet_id`),
  CONSTRAINT `transactions_ibfk_4` FOREIGN KEY (`goal_id`) REFERENCES `savinggoals` (`goal_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions`
--

LOCK TABLES `transactions` WRITE;
/*!40000 ALTER TABLE `transactions` DISABLE KEYS */;
INSERT INTO `transactions` VALUES (1,1,4,200000.00,'Mua sắm quần áo','2026-02-05','2026-02-05 02:48:49',1,NULL,0),(2,1,1,5000000.00,'Lương tháng 5','2026-02-05','2026-02-05 02:48:49',1,NULL,0),(3,1,10,1000000.00,'Gửi tiết kiệm tháng 5','2026-02-05','2026-02-05 02:48:49',2,NULL,1),(4,1,6,500000.00,'chuyển tiền nợ ','2026-02-08','2026-02-08 16:55:14',1,NULL,0),(5,1,6,500000.00,'Gửi tiền vay','2026-02-08','2026-02-08 16:58:10',1,NULL,0),(6,1,6,500000.00,'Chuyển tiền công','2026-02-09','2026-02-08 17:00:31',1,NULL,0),(7,1,6,50000.00,'Trả nợ nha','2026-02-09','2026-02-08 17:17:05',1,NULL,0),(8,1,6,20000.00,'Djtcumay','2026-02-09','2026-02-08 17:23:15',1,NULL,0),(9,1,4,300000.00,'Mua sắm quần áo','2026-02-10','2026-02-10 02:40:07',1,NULL,0),(10,1,1,10000000.00,'Lương tháng 01','2026-01-05','2026-02-10 03:35:20',1,NULL,0),(11,1,6,5000000.00,'Tiền thưởng dự án','2026-01-20','2026-02-10 03:35:20',1,NULL,0),(12,1,10,3000000.00,'Tiền thuê nhà tháng 1','2026-01-02','2026-02-10 03:35:20',1,NULL,0),(13,1,2,1500000.00,'Ăn uống cả tháng','2026-01-15','2026-02-10 03:35:20',1,NULL,0),(14,1,4,2000000.00,'Mua điện thoại mới','2026-01-25','2026-02-10 03:35:20',1,NULL,0),(15,1,6,1000000.00,'Tiền dự án tháng 12','2026-02-10','2026-02-10 14:56:59',1,NULL,0),(16,1,10,220000.00,'Trả tiền phòng T12','2026-02-10','2026-02-10 14:59:16',1,NULL,0);
/*!40000 ALTER TABLE `transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `Fullname` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `CreatedAt` datetime(6) NOT NULL,
  `UserName` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `NormalizedUserName` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `Email` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `NormalizedEmail` varchar(256) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `EmailConfirmed` tinyint(1) NOT NULL,
  `PasswordHash` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `SecurityStamp` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `ConcurrencyStamp` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `PhoneNumber` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci,
  `PhoneNumberConfirmed` tinyint(1) NOT NULL,
  `TwoFactorEnabled` tinyint(1) NOT NULL,
  `LockoutEnd` datetime(6) DEFAULT NULL,
  `LockoutEnabled` tinyint(1) NOT NULL,
  `AccessFailedCount` int NOT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `UserNameIndex` (`NormalizedUserName`),
  KEY `EmailIndex` (`NormalizedEmail`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Tran Thanh Binh','2026-01-30 00:37:09.985316','binhcd23','binhcd23','cdbinhnd0983@gmail.com','CDBINHND0983@GMAIL.COM',1,'AQAAAAIAAYagAAAAEHhual/MS7tRJcI+HWkozxHmxH/4fAqnc6/8+CP1o95OI99Hw7rhBvvgwg3v1VT6Iw==','IHHQBKUIORKEHIDYCBLPPRS645T4SHYS','769a12b9-c211-4caa-ae9f-aa2b51b61398',NULL,0,0,NULL,1,0),(3,'Thanh Long','2026-01-31 00:06:07.017959','binhnd02','BINHND02','ducbinhnd01@gmail.com','DUCBINHND01@GMAIL.COM',1,'AQAAAAIAAYagAAAAEJonzfVWYhLU5x9a2f0Ln9tcmHb8Nd6ZJdoDtIbJHRfplt8Pocqnq68oe2dvodCMdQ==','QVWQEXV5J56OCWCCKMQJYZEMVYKNA25B','1d20e6e8-31da-4a10-bb40-deb87200cdeb',NULL,0,0,NULL,1,0),(4,'dinh qui','2026-01-31 00:30:48.119381','bac','BAC','example@gmail.com','EXAMPLE@GMAIL.COM',0,'AQAAAAIAAYagAAAAEG55clZfPiMtfGY8oFSq2NKrLmef1LZrKMBs5MNbOwKr7kgufkLbaG4wZMOHQOqhMQ==','O3KM56PTQATUF3W4FLXRJZ2ODWQQBTTA','3bac135f-8f95-41b8-b0fa-e22458346319',NULL,0,0,NULL,1,0),(5,'nguyen van dui','2026-01-31 12:37:06.986621','abc','ABC','abc@gmail.com','ABC@GMAIL.COM',0,'AQAAAAIAAYagAAAAEKHS6RYDkq2mon0te2i0axLho+DXzAKIj5wPidwpbzZmkELbr/zPihlqgBr/4sTsJQ==','3IHBSDCBH4VS4N4JCG57JMMLSWGD3YA4','429658e5-239a-46bb-ab0e-3fa2c3850c76',NULL,0,0,NULL,1,0),(6,'nguyen van dui','2026-01-31 12:43:03.121139','abc_01','ABC_01','abc01@gmail.com','ABC01@GMAIL.COM',0,'AQAAAAIAAYagAAAAEAitYpXdM3OdfPAPyIXi3BfcPholC3zSGt7CfhYpQbB+IGMZm7TUpKPk66VGEzkvDg==','RP4ERTKKQCXFZBFFWIUFAJHFRPHPUXAV','3222779d-739f-4dfb-8c42-c0164b15ae50',NULL,0,0,NULL,1,0),(7,'nguyen van dui','2026-01-31 12:48:26.342816','abc_02','ABC_02','abc02@gmail.com','ABC02@GMAIL.COM',0,'AQAAAAIAAYagAAAAEAslPUvPaPX2NvTX+yzmKJ+FS2Jws7UtgUnn+CCUzCwYGCsba9oxccbIcz/+C6QEqg==','UDDRZRNC56XKZCDRQRB7WLVC62QS5R3C','a362b0a5-edbd-45d2-becf-da4707a173d8',NULL,0,0,NULL,1,0),(8,'nguyen van dui','2026-01-31 12:54:36.768847','abc_03','ABC_03','abc03@gmail.com','ABC03@GMAIL.COM',0,'AQAAAAIAAYagAAAAEGAGhyhcqwbl64txmPi5yZBICvSbfTEz+SKRdiBGf7+xQ1lHZ03LijmlekP5+wBPmw==','AEMRZQRMQGOFE4ODPWILP53R274XHDQ4','5cd98bfe-584e-4890-a0e9-1cadf8461286',NULL,0,0,NULL,1,0),(9,'nguyen van dui','2026-03-18 09:06:10.718377','test','TEST','nhungtrannd1977@gmail.com','NHUNGTRANND1977@GMAIL.COM',0,'AQAAAAIAAYagAAAAELKeCgRZwBC97Btpl25phw1XiRMJ0HoNbJRWV6EJBqtJbms/uAhRiILQrfhShJauQw==','52TUX6YIOJ4QWCALBYI252DTUSVH5JZ7','b3631e3b-3046-41b6-8c75-d6bfe3190eb3',NULL,0,0,NULL,1,0);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usertaxprofile`
--

DROP TABLE IF EXISTS `usertaxprofile`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usertaxprofile` (
  `user_id` int NOT NULL,
  `saving_rate` decimal(5,2) DEFAULT '10.00',
  `wallet_id` int DEFAULT NULL,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `IX_usertaxprofile_wallet_id` (`wallet_id`),
  CONSTRAINT `usertaxprofile_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  CONSTRAINT `usertaxprofile_ibfk_2` FOREIGN KEY (`wallet_id`) REFERENCES `wallets` (`wallet_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usertaxprofile`
--

LOCK TABLES `usertaxprofile` WRITE;
/*!40000 ALTER TABLE `usertaxprofile` DISABLE KEYS */;
INSERT INTO `usertaxprofile` VALUES (1,10.00,4),(3,10.00,5);
/*!40000 ALTER TABLE `usertaxprofile` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wallets`
--

DROP TABLE IF EXISTS `wallets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wallets` (
  `wallet_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `wallet_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `balance` decimal(15,2) DEFAULT '0.00',
  `wallet_type` enum('Spendable','Savings') CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT 'Spendable',
  `bank_id` int DEFAULT NULL,
  `card_holder_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `card_number` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci DEFAULT NULL,
  `is_default` tinyint(1) NOT NULL DEFAULT '0',
  `is_delete` tinyint(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`wallet_id`),
  KEY `user_id4` (`user_id`),
  CONSTRAINT `wallets_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wallets`
--

LOCK TABLES `wallets` WRITE;
/*!40000 ALTER TABLE `wallets` DISABLE KEYS */;
INSERT INTO `wallets` VALUES (1,1,'Ví Chi Tiêu',14315000.00,'Spendable',1,'Cu Duc Binh','0123456789123456',1,0),(2,1,'Ví Tiết Kiệm',480000.00,'Savings',3,'Cu Thanh Long','9876543210987612',0,0),(3,1,'Ví Chi Tiêu',520000.00,'Spendable',21,'TRAN DUONG','0912345678',0,0),(4,1,'Ví Tiết kiệm',1535000.00,'Savings',42,'TRAN DUONG','0912345678',0,0),(5,3,'Ví Tiết kiệm',0.00,'Savings',38,'THANH LONG','0912345678',0,0);
/*!40000 ALTER TABLE `wallets` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-10 18:21:12
