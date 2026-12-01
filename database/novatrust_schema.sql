-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: novatrustbank
-- ------------------------------------------------------
-- Server version	8.4.5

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
-- Table structure for table `accounts`
--

DROP TABLE IF EXISTS `accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `accounts` (
  `account_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `account_number` varchar(20) NOT NULL,
  `account_type` enum('SAVINGS','CURRENT') DEFAULT 'SAVINGS',
  `balance` decimal(15,2) DEFAULT '0.00',
  `status` enum('ACTIVE','BLOCKED','CLOSED') DEFAULT 'ACTIVE',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`account_id`),
  UNIQUE KEY `account_number` (`account_number`),
  KEY `fk_accounts_user` (`user_id`),
  CONSTRAINT `fk_accounts_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts`
--

LOCK TABLES `accounts` WRITE;
/*!40000 ALTER TABLE `accounts` DISABLE KEYS */;
INSERT INTO `accounts` VALUES (1,1,'0001','SAVINGS',761191.04,'ACTIVE','2026-03-10 13:12:13','2026-08-11 11:54:13'),(2,1,'0002','CURRENT',12499.00,'ACTIVE','2026-03-10 13:23:40','2026-08-11 11:47:05'),(3,2,'0027','SAVINGS',0.00,'ACTIVE','2026-05-20 15:00:41','2026-05-20 15:00:41');
/*!40000 ALTER TABLE `accounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `feedback`
--

DROP TABLE IF EXISTS `feedback`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `feedback` (
  `feedback_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `rating` int NOT NULL,
  `comments` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`feedback_id`),
  KEY `fk_feedback_user` (`user_id`),
  CONSTRAINT `fk_feedback_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  CONSTRAINT `feedback_chk_1` CHECK ((`rating` between 1 and 5))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `feedback`
--

LOCK TABLES `feedback` WRITE;
/*!40000 ALTER TABLE `feedback` DISABLE KEYS */;
/*!40000 ALTER TABLE `feedback` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `insurance_plans`
--

DROP TABLE IF EXISTS `insurance_plans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `insurance_plans` (
  `insurance_id` int NOT NULL AUTO_INCREMENT,
  `insurance_name` varchar(100) NOT NULL,
  `insurance_type` enum('HEALTH','LIFE','VEHICLE','TRAVEL','ACCIDENT') NOT NULL,
  `coverage_amount` decimal(15,2) NOT NULL,
  `premium_amount` decimal(15,2) NOT NULL,
  `tenure_years` int NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`insurance_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `insurance_plans`
--

LOCK TABLES `insurance_plans` WRITE;
/*!40000 ALTER TABLE `insurance_plans` DISABLE KEYS */;
INSERT INTO `insurance_plans` VALUES (1,'Nova Health Secure','HEALTH',1000000.00,25000.00,5,'Comprehensive health insurance coverage for medical emergencies and hospitalization.',1,'2026-08-17 19:28:22','2026-08-17 19:28:22'),(2,'Nova Life Protect','LIFE',2500000.00,30000.00,10,'Life insurance plan providing financial protection for your family.',1,'2026-08-17 19:28:22','2026-08-17 19:28:22'),(3,'Nova Travel Shield','TRAVEL',500000.00,8000.00,1,'Travel insurance covering medical emergencies, trip disruptions and travel-related risks.',1,'2026-08-17 19:28:22','2026-08-17 19:28:22');
/*!40000 ALTER TABLE `insurance_plans` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `loans`
--

DROP TABLE IF EXISTS `loans`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `loans` (
  `loan_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `account_id` int NOT NULL,
  `loan_amount` decimal(15,2) NOT NULL,
  `interest_rate` decimal(5,2) NOT NULL,
  `tenure_months` int NOT NULL,
  `monthly_emi` decimal(15,2) NOT NULL,
  `loan_type` varchar(50) DEFAULT NULL,
  `emi_paid_count` int NOT NULL DEFAULT '0',
  `outstanding_amount` decimal(15,2) DEFAULT NULL,
  `next_emi_date` date DEFAULT NULL,
  `loan_status` enum('APPLIED','APPROVED','REJECTED','ACTIVE','CLOSED') DEFAULT 'APPLIED',
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`loan_id`),
  KEY `fk_loan_user` (`user_id`),
  KEY `fk_loan_account` (`account_id`),
  CONSTRAINT `fk_loan_account` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`account_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_loan_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `loans`
--

LOCK TABLES `loans` WRITE;
/*!40000 ALTER TABLE `loans` DISABLE KEYS */;
INSERT INTO `loans` VALUES (1,1,1,100000.00,10.50,12,8814.86,NULL,0,100000.00,'2026-09-11','CLOSED','2026-03-16','2027-03-16','2026-03-15 20:22:58'),(2,1,1,56000.00,10.50,12,4936.32,NULL,0,56000.00,'2026-09-11','CLOSED','2026-03-16','2027-03-16','2026-03-15 22:05:28'),(3,1,1,56000.00,10.50,12,4936.32,NULL,0,56000.00,'2026-09-11','CLOSED','2026-03-16','2027-03-16','2026-03-15 22:05:30'),(4,1,1,1000000.00,10.50,11,95751.11,NULL,0,1000000.00,'2026-09-11','CLOSED','2026-03-16','2027-02-16','2026-03-16 10:52:21'),(5,1,1,200000.00,10.50,12,17629.72,NULL,0,0.00,NULL,'CLOSED','2026-08-11','2027-08-11','2026-08-11 11:31:01'),(6,1,1,100000.00,10.50,12,8814.86,NULL,1,0.00,NULL,'CLOSED','2026-08-11','2027-08-11','2026-08-11 11:38:15'),(7,1,1,500000.00,10.50,36,16251.22,NULL,2,0.00,NULL,'CLOSED','2026-08-11','2029-08-11','2026-08-11 11:52:36');
/*!40000 ALTER TABLE `loans` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `notification_id` int NOT NULL AUTO_INCREMENT,
  `account_id` int NOT NULL,
  `transaction_id` int DEFAULT NULL,
  `title` varchar(100) NOT NULL,
  `message` varchar(255) NOT NULL,
  `notification_type` enum('TRANSACTION','OFFER','SYSTEM') DEFAULT 'TRANSACTION',
  `is_read` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`notification_id`),
  KEY `fk_notify_account` (`account_id`),
  KEY `fk_notify_transaction` (`transaction_id`),
  CONSTRAINT `fk_notify_account` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`account_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_notify_transaction` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`transaction_id`) ON DELETE SET NULL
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
-- Table structure for table `offers`
--

DROP TABLE IF EXISTS `offers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `offers` (
  `offer_id` int NOT NULL AUTO_INCREMENT,
  `offer_title` varchar(100) NOT NULL,
  `offer_description` varchar(255) NOT NULL,
  `offer_type` enum('CASHBACK','DISCOUNT','INTEREST','VOUCHER') NOT NULL,
  `min_amount` decimal(15,2) DEFAULT NULL,
  `max_amount` decimal(15,2) DEFAULT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`offer_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `offers`
--

LOCK TABLES `offers` WRITE;
/*!40000 ALTER TABLE `offers` DISABLE KEYS */;
/*!40000 ALTER TABLE `offers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `services`
--

DROP TABLE IF EXISTS `services`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `services` (
  `service_id` int NOT NULL AUTO_INCREMENT,
  `service_name` varchar(50) NOT NULL,
  `service_key` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `icon` varchar(100) DEFAULT NULL,
  `redirect_url` varchar(100) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '1',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`service_id`),
  UNIQUE KEY `service_name` (`service_name`),
  UNIQUE KEY `service_key` (`service_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `services`
--

LOCK TABLES `services` WRITE;
/*!40000 ALTER TABLE `services` DISABLE KEYS */;
/*!40000 ALTER TABLE `services` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transactions`
--

DROP TABLE IF EXISTS `transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transactions` (
  `transaction_id` int NOT NULL AUTO_INCREMENT,
  `sender_account_id` int DEFAULT NULL,
  `receiver_account_id` int DEFAULT NULL,
  `amount` decimal(15,2) NOT NULL,
  `transaction_type` enum('DEBIT','CREDIT','TRANSFER') NOT NULL,
  `transaction_status` enum('PENDING','SUCCESS','FAILED') DEFAULT 'SUCCESS',
  `reference_id` varchar(50) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `transaction_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`transaction_id`),
  KEY `fk_tx_sender` (`sender_account_id`),
  KEY `fk_tx_receiver` (`receiver_account_id`),
  CONSTRAINT `fk_tx_receiver` FOREIGN KEY (`receiver_account_id`) REFERENCES `accounts` (`account_id`),
  CONSTRAINT `fk_tx_sender` FOREIGN KEY (`sender_account_id`) REFERENCES `accounts` (`account_id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transactions`
--

LOCK TABLES `transactions` WRITE;
/*!40000 ALTER TABLE `transactions` DISABLE KEYS */;
INSERT INTO `transactions` VALUES (1,1,2,499.00,'TRANSFER','SUCCESS','497859c8-be1b-44c2-b98e-2c56aca8a4fc','Account to account transfer','2026-03-10 13:26:11'),(2,1,NULL,4936.32,'DEBIT','SUCCESS','EMI-ED5FEFAD','EMI payment for Loan #3','2026-03-16 10:22:56'),(3,1,NULL,4936.32,'DEBIT','SUCCESS','EMI-33CD7D37','EMI payment for Loan #3','2026-03-16 10:23:19'),(4,1,NULL,4936.32,'DEBIT','SUCCESS','EMI-8FB8D5C1','EMI payment for Loan #3','2026-03-16 10:23:23'),(5,1,NULL,56000.00,'DEBIT','SUCCESS','LOAN-CLOSE-C71F438B','Full loan repayment for Loan #3','2026-03-16 10:40:07'),(6,1,NULL,56000.00,'DEBIT','SUCCESS','LOAN-CLOSE-76FB1E24','Full loan repayment for Loan #2','2026-03-16 10:41:09'),(7,1,NULL,100000.00,'DEBIT','SUCCESS','LOAN-CLOSE-936EB058','Full loan repayment for Loan #1','2026-03-16 10:41:16'),(8,NULL,1,1000000.00,'CREDIT','SUCCESS','LOAN-EAE14AF3','Loan disbursement of Rs.1,000,000.00','2026-03-16 10:52:21'),(9,1,NULL,1000000.00,'DEBIT','SUCCESS','LOAN-CLOSE-6F8B2E73','Full loan repayment for Loan #4','2026-03-16 10:52:52'),(10,NULL,1,200000.00,'CREDIT','SUCCESS','LOAN-73DEEC6B','Loan disbursement of Rs.200,000.00','2026-08-11 11:31:01'),(11,1,NULL,200000.00,'DEBIT','SUCCESS','LOAN-CLOSE-B6B76F97','Full loan repayment for Loan #5','2026-08-11 11:31:56'),(12,NULL,1,100000.00,'CREDIT','SUCCESS','LOAN-AD0E1C64','Loan disbursement of Rs.100,000.00','2026-08-11 11:38:16'),(13,1,NULL,8814.86,'DEBIT','SUCCESS','EMI-B5DD66BD','EMI payment for Loan #6','2026-08-11 11:38:32'),(14,1,NULL,91185.14,'DEBIT','SUCCESS','LOAN-CLOSE-22F69DBA','Full loan repayment for Loan #6','2026-08-11 11:38:56'),(15,1,2,12000.00,'TRANSFER','SUCCESS','42b91afb-407c-4604-aa31-42dbc79e3d3c','Account to account transfer','2026-08-11 11:47:05'),(16,NULL,1,500000.00,'CREDIT','SUCCESS','LOAN-4E2F3CC0','Loan disbursement of Rs.500,000.00','2026-08-11 11:52:36'),(17,1,NULL,16251.22,'DEBIT','SUCCESS','EMI-9944F6C0','EMI payment for Loan #7','2026-08-11 11:53:50'),(18,1,NULL,16251.22,'DEBIT','SUCCESS','EMI-D4EA80B8','EMI payment for Loan #7','2026-08-11 11:53:58'),(19,1,NULL,467497.56,'DEBIT','SUCCESS','LOAN-CLOSE-7A4FD103','Full loan repayment for Loan #7','2026-08-11 11:54:13');
/*!40000 ALTER TABLE `transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_insurance`
--

DROP TABLE IF EXISTS `user_insurance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_insurance` (
  `user_insurance_id` int NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `insurance_id` int NOT NULL,
  `policy_number` varchar(50) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `premium_amount` decimal(15,2) NOT NULL,
  `insurance_status` enum('ACTIVE','EXPIRED','CANCELLED') DEFAULT 'ACTIVE',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_insurance_id`),
  UNIQUE KEY `policy_number` (`policy_number`),
  KEY `fk_ui_user` (`user_id`),
  KEY `fk_ui_insurance` (`insurance_id`),
  CONSTRAINT `fk_ui_insurance` FOREIGN KEY (`insurance_id`) REFERENCES `insurance_plans` (`insurance_id`) ON DELETE CASCADE,
  CONSTRAINT `fk_ui_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_insurance`
--

LOCK TABLES `user_insurance` WRITE;
/*!40000 ALTER TABLE `user_insurance` DISABLE KEYS */;
INSERT INTO `user_insurance` VALUES (1,1,1,'POL-ca8699bf','2026-08-18','2031-08-18',25000.00,'CANCELLED','2026-08-17 19:29:26'),(2,1,1,'POL-78bc59d5','2026-08-18','2031-08-18',25000.00,'CANCELLED','2026-08-17 19:45:15'),(3,1,1,'POL-b679170f','2026-08-18','2031-08-18',25000.00,'CANCELLED','2026-08-17 20:02:30'),(4,1,1,'POL-6c31bb36','2026-08-18','2031-08-18',25000.00,'CANCELLED','2026-08-17 20:08:45');
/*!40000 ALTER TABLE `user_insurance` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `password` varchar(255) NOT NULL,
  `dob` date DEFAULT NULL,
  `gender` enum('MALE','FEMALE','OTHER') DEFAULT NULL,
  `address` text,
  `status` enum('ACTIVE','BLOCKED','DELETED') DEFAULT 'ACTIVE',
  `is_verified` tinyint(1) DEFAULT '0',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `phone` (`phone`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Rahul Sharma','Rahul@gmail.com','9874561230','Rahul@123','2008-03-10','MALE','Pune','ACTIVE',0,'2026-03-10 10:51:56','2026-03-10 10:51:56'),(2,'Vedant Chavhan','vedant@gmail.com','9865457526','Vedant@123','2003-04-27','MALE','Nashik','ACTIVE',0,'2026-05-20 07:08:29','2026-05-20 07:08:29');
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

-- Dump completed on 2026-12-01 22:19:18
