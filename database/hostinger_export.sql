-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: practicum_system
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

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
-- Table structure for table `attendance_logs`
--

DROP TABLE IF EXISTS `attendance_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `attendance_logs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `student_id` int(11) NOT NULL,
  `log_date` date NOT NULL,
  `time_in` time NOT NULL,
  `time_out` time DEFAULT NULL,
  `hours_rendered` decimal(6,2) NOT NULL DEFAULT 0.00,
  `remarks` varchar(255) DEFAULT NULL,
  `status` enum('pending','verified','rejected') NOT NULL DEFAULT 'pending',
  `verified_by` int(11) DEFAULT NULL,
  `verified_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_student_date` (`student_id`,`log_date`),
  KEY `verified_by` (`verified_by`),
  CONSTRAINT `attendance_logs_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE,
  CONSTRAINT `attendance_logs_ibfk_2` FOREIGN KEY (`verified_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `attendance_logs`
--

LOCK TABLES `attendance_logs` WRITE;
/*!40000 ALTER TABLE `attendance_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `attendance_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chat_typing`
--

DROP TABLE IF EXISTS `chat_typing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chat_typing` (
  `user_id` int(11) NOT NULL,
  `user_role` enum('admin','coordinator','student','partner') NOT NULL,
  `partner_id` int(11) NOT NULL,
  `partner_role` enum('admin','coordinator','student','partner') NOT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`user_id`,`user_role`,`partner_id`,`partner_role`),
  KEY `idx_chat_typing_partner` (`partner_id`,`partner_role`,`updated_at`),
  CONSTRAINT `fk_chat_typing_partner_user` FOREIGN KEY (`partner_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_chat_typing_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat_typing`
--

LOCK TABLES `chat_typing` WRITE;
/*!40000 ALTER TABLE `chat_typing` DISABLE KEYS */;
/*!40000 ALTER TABLE `chat_typing` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `company_programs`
--

DROP TABLE IF EXISTS `company_programs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `company_programs` (
  `company_id` int(11) NOT NULL,
  `program_id` int(11) NOT NULL,
  PRIMARY KEY (`company_id`,`program_id`),
  KEY `fk_company_program_program` (`program_id`),
  CONSTRAINT `fk_company_program_company` FOREIGN KEY (`company_id`) REFERENCES `partner_companies` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_company_program_program` FOREIGN KEY (`program_id`) REFERENCES `programs` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `company_programs`
--

LOCK TABLES `company_programs` WRITE;
/*!40000 ALTER TABLE `company_programs` DISABLE KEYS */;
INSERT INTO `company_programs` VALUES (16,18),(16,19),(16,20);
/*!40000 ALTER TABLE `company_programs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `coordinators`
--

DROP TABLE IF EXISTS `coordinators`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `coordinators` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `id_number` varchar(60) DEFAULT NULL,
  `department` varchar(120) DEFAULT 'OJT Department',
  `signature_file` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`),
  UNIQUE KEY `uq_coordinators_id_number` (`id_number`),
  CONSTRAINT `fk_coordinators_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `coordinators`
--

LOCK TABLES `coordinators` WRITE;
/*!40000 ALTER TABLE `coordinators` DISABLE KEYS */;
INSERT INTO `coordinators` VALUES (29,73,'321123','OJT Department','uploads/signatures/f2f097f28de324a2a387a11977ac9639.jpg'),(31,82,'23234343','OJT Department','uploads/signatures/f32657e46d1327b2e46b36cf2b4af4cf.jpg'),(32,83,'2343432','OJT Department','uploads/signatures/a0494240fef1e7929447452ba786edf6.jpg');
/*!40000 ALTER TABLE `coordinators` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `daily_time_records`
--

DROP TABLE IF EXISTS `daily_time_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `daily_time_records` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `student_id` int(11) NOT NULL,
  `work_date` date NOT NULL,
  `time_in` time NOT NULL,
  `time_out` time NOT NULL,
  `hours` decimal(6,2) NOT NULL,
  `tasks_done` text NOT NULL,
  `verification_status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `verified_by` int(11) DEFAULT NULL,
  `verified_at` datetime DEFAULT NULL,
  `verification_notes` text DEFAULT NULL,
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_dtr_student` (`student_id`),
  CONSTRAINT `fk_dtr_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `daily_time_records`
--

LOCK TABLES `daily_time_records` WRITE;
/*!40000 ALTER TABLE `daily_time_records` DISABLE KEYS */;
INSERT INTO `daily_time_records` VALUES (5,21,'2026-06-11','00:52:00','04:52:00',4.00,'well done','approved',75,'2026-06-11 00:53:14',NULL,'2026-06-10 16:52:33');
/*!40000 ALTER TABLE `daily_time_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `deployments`
--

DROP TABLE IF EXISTS `deployments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `deployments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `student_id` int(11) NOT NULL,
  `partner_company_id` int(11) NOT NULL,
  `coordinator_id` int(11) DEFAULT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `status` enum('pending','deployed','completed','cancelled') NOT NULL DEFAULT 'deployed',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `student_id` (`student_id`),
  KEY `partner_company_id` (`partner_company_id`),
  KEY `coordinator_id` (`coordinator_id`),
  CONSTRAINT `deployments_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE,
  CONSTRAINT `deployments_ibfk_2` FOREIGN KEY (`partner_company_id`) REFERENCES `partner_companies` (`id`) ON DELETE CASCADE,
  CONSTRAINT `deployments_ibfk_3` FOREIGN KEY (`coordinator_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `deployments`
--

LOCK TABLES `deployments` WRITE;
/*!40000 ALTER TABLE `deployments` DISABLE KEYS */;
/*!40000 ALTER TABLE `deployments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dtr_drafts`
--

DROP TABLE IF EXISTS `dtr_drafts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dtr_drafts` (
  `student_id` int(11) NOT NULL,
  `work_date` date DEFAULT NULL,
  `time_in` varchar(5) DEFAULT NULL,
  `time_out` varchar(5) DEFAULT NULL,
  `time_in_locked` tinyint(1) NOT NULL DEFAULT 0,
  `time_out_locked` tinyint(1) NOT NULL DEFAULT 0,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `morning_time_in` varchar(5) DEFAULT NULL,
  `morning_time_out` varchar(5) DEFAULT NULL,
  `afternoon_time_in` varchar(5) DEFAULT NULL,
  `afternoon_time_out` varchar(5) DEFAULT NULL,
  `morning_time_in_locked` tinyint(1) NOT NULL DEFAULT 0,
  `morning_time_out_locked` tinyint(1) NOT NULL DEFAULT 0,
  `afternoon_time_in_locked` tinyint(1) NOT NULL DEFAULT 0,
  `afternoon_time_out_locked` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`student_id`),
  CONSTRAINT `fk_dtr_drafts_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dtr_drafts`
--

LOCK TABLES `dtr_drafts` WRITE;
/*!40000 ALTER TABLE `dtr_drafts` DISABLE KEYS */;
INSERT INTO `dtr_drafts` VALUES (21,NULL,NULL,NULL,0,0,'2026-06-18 02:49:04',NULL,NULL,NULL,NULL,0,0,0,0);
/*!40000 ALTER TABLE `dtr_drafts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_logs`
--

DROP TABLE IF EXISTS `email_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `email_logs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `recipient_email` varchar(190) NOT NULL,
  `subject` varchar(255) NOT NULL,
  `type` varchar(80) NOT NULL,
  `sent_at` datetime NOT NULL,
  `status` enum('sent','failed') NOT NULL,
  `error_message` text DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=154 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_logs`
--

LOCK TABLES `email_logs` WRITE;
/*!40000 ALTER TABLE `email_logs` DISABLE KEYS */;
INSERT INTO `email_logs` VALUES (71,'natzumekirito@gmail.com','Your AMA Practicum Coordinator Account','account_credentials','2026-05-05 16:08:22','sent',NULL),(72,'maaperez07@gmail.com','Your AMA Practicum Partner Account','account_credentials','2026-05-05 16:10:38','sent',NULL),(73,'markandreyperez@yahoo.com','You are now enrolled in OJT – AMA Computer College','student_enrollment','2026-05-05 16:12:07','sent',NULL),(74,'maaperez07@gmail.com','Student Deployment Documents Forwarded','deployment_forwarded','2026-05-05 16:20:03','sent',NULL),(75,'markandreyperez@yahoo.com','OJT Orientation Instructions','orientation_email','2026-05-05 16:21:27','sent',NULL),(76,'natzumekirito@gmail.com','OJT Orientation Instructions','orientation_email','2026-05-05 16:21:29','sent',NULL),(77,'markandreyperez@yahoo.com','OJT Orientation Schedule','orientation_notice','2026-05-05 16:23:21','sent',NULL),(78,'natzumekirito@gmail.com','OJT Orientation Schedule','orientation_notice','2026-05-05 16:23:23','sent',NULL),(79,'markandreyperez@yahoo.com','Your OJT Has Officially Started','ojt_started','2026-05-05 16:26:06','sent',NULL),(80,'natzumekirito@gmail.com','Student OJT Has Officially Started','ojt_started','2026-05-05 16:26:07','sent',NULL),(81,'markandreyperez@yahoo.com','Your AMA Practicum Account Credentials','account_credentials','2026-05-09 14:12:45','sent',NULL),(82,'natzumekirito@gmail.com','Your AMA Practicum Coordinator Account','account_credentials','2026-05-11 14:18:42','sent',NULL),(83,'maaperez07@gmail.com','Your AMA Practicum Partner Account','account_credentials','2026-05-11 14:29:26','sent',NULL),(84,'markandreyperez@yahoo.com','Your AMA Practicum Partner Account','account_credentials','2026-05-11 14:58:02','sent',NULL),(85,'test@gmail.com','Your AMA Practicum Partner Account','account_credentials','2026-05-11 15:01:45','sent',NULL),(86,'test2@gmail.com','Your AMA Practicum Partner Account','account_credentials','2026-05-11 15:02:33','sent',NULL),(87,'testv4@gmail.com','Your AMA Practicum Coordinator Account','account_credentials','2026-05-11 15:22:31','sent',NULL),(88,'testv6@gmail.com','Your AMA Practicum Coordinator Account','account_credentials','2026-05-11 15:22:54','sent',NULL),(89,'test.test@gmail.com','Your AMA Practicum Coordinator Account','account_credentials','2026-05-11 15:23:15','sent',NULL),(90,'testv7@gmail.com','Your AMA Practicum Coordinator Account','account_credentials','2026-05-11 15:24:01','sent',NULL),(91,'test@gmail.com','Your AMA Practicum Coordinator Account','account_credentials','2026-05-11 21:09:34','sent',NULL),(92,'testv2@gmail.com','Your AMA Practicum Coordinator Account','account_credentials','2026-05-11 21:20:09','sent',NULL),(93,'12@23123.com','Your AMA Practicum Coordinator Account','account_credentials','2026-05-11 21:28:53','sent',NULL),(94,'guess@ik.kr','Your AMA Practicum Coordinator Account','account_credentials','2026-05-11 21:33:58','sent',NULL),(95,'12312321@edd.com','Your AMA Practicum Coordinator Account','account_credentials','2026-05-11 21:38:01','sent',NULL),(96,'stillnotsamefuck@fuck.com','Your AMA Practicum Coordinator Account','account_credentials','2026-05-11 22:20:02','sent',NULL),(97,'test@gmail.com','Your AMA Practicum Coordinator Account','account_credentials','2026-05-12 21:55:30','sent',NULL),(98,'natzumekirito@gmail.com','Your AMA Practicum Coordinator Account','account_credentials','2026-05-12 21:55:56','sent',NULL),(99,'12312321@edd.com','Your AMA Practicum Coordinator Account','account_credentials','2026-05-12 21:56:29','sent',NULL),(100,'natzumekirito@gmail.com','Your AMA Practicum Account Credentials','account_credentials','2026-05-12 22:01:45','sent',NULL),(101,'markandreyperez@yahoo.com','Your AMA OJT password has been reset','password_reset','2026-05-12 22:51:54','sent',NULL),(102,'markandreyperez@yahoo.com','Your AMA OJT Portal Email Has Been Updated','email_changed','2026-05-12 22:53:32','sent',NULL),(103,'maaperez07@gmail.com','Your AMA Practicum Partner Account','account_credentials','2026-05-14 20:29:45','sent',NULL),(104,'markperez0706@gmail.com','You are now enrolled in OJT – AMA Computer College','student_enrollment','2026-05-14 21:49:34','sent',NULL),(105,'markandreyperez@yahoo.com','Your AMA Practicum Student Account','account_credentials','2026-05-14 21:52:22','sent',NULL),(106,'markandreyperez@yahoo.com','You are now enrolled in OJT – AMA Computer College','student_enrollment','2026-05-14 21:53:49','sent',NULL),(107,'test@gmail.com','Your AMA Practicum Student Account','account_credentials','2026-05-16 22:54:33','sent',NULL),(108,'kramdreyan@gmail.com','Your AMA Practicum Partner Account','account_credentials','2026-05-17 00:04:00','sent',NULL),(109,'kramdreyan@gmail.com','Your AMA Practicum Partner Account','account_credentials','2026-05-17 01:11:06','sent',NULL),(110,'maaperez07@gmail.com','Student Deployment Documents Forwarded','deployment_forwarded','2026-05-18 23:36:58','sent',NULL),(111,'markandreyperez@yahoo.com','OJT Orientation Instructions','orientation_email','2026-05-18 23:38:21','sent',NULL),(112,'natzumekirito@gmail.com','OJT Orientation Instructions','orientation_email','2026-05-18 23:38:26','sent',NULL),(113,'markandreyperez@yahoo.com','OJT Orientation Instructions','orientation_email','2026-05-19 00:40:14','sent',NULL),(114,'natzumekirito@gmail.com','OJT Orientation Instructions','orientation_email','2026-05-19 00:40:20','sent',NULL),(115,'markandreyperez@yahoo.com','OJT Orientation Schedule','orientation_notice','2026-05-19 23:08:43','sent',NULL),(116,'natzumekirito@gmail.com','OJT Orientation Schedule','orientation_notice','2026-05-19 23:08:48','sent',NULL),(117,'markandreyperez@yahoo.com','Your OJT Has Officially Started','ojt_started','2026-05-19 23:24:45','sent',NULL),(118,'natzumekirito@gmail.com','Student OJT Has Officially Started','ojt_started','2026-05-19 23:24:50','sent',NULL),(119,'markandreyperez@yahoo.com','You are now enrolled in OJT – AMA Computer College','student_enrollment','2026-05-19 23:58:45','sent',NULL),(120,'maaperez07@gmail.com','Student Deployment Documents Forwarded','deployment_forwarded','2026-05-20 00:03:06','sent',NULL),(121,'markandreyperez@yahoo.com','OJT Orientation Schedule','orientation_notice','2026-05-20 00:05:46','sent',NULL),(122,'natzumekirito@gmail.com','OJT Orientation Schedule','orientation_notice','2026-05-20 00:05:51','sent',NULL),(123,'markandreyperez@yahoo.com','Your OJT Has Officially Started','ojt_started','2026-05-20 00:06:21','sent',NULL),(124,'natzumekirito@gmail.com','Student OJT Has Officially Started','ojt_started','2026-05-20 00:06:26','sent',NULL),(125,'markandreyperez@yahoo.com','You are now enrolled in OJT – AMA Computer College','student_enrollment','2026-05-20 09:00:04','sent',NULL),(126,'test@gmail.com','You are now enrolled in OJT – AMA Computer College','student_enrollment','2026-05-20 22:57:08','sent',NULL),(127,'maaperez07@gmail.com','Student Deployment Documents Forwarded','deployment_forwarded','2026-05-23 16:22:43','sent',NULL),(128,'markandreyperez@yahoo.com','OJT Orientation Schedule','orientation_notice','2026-05-23 16:27:24','sent',NULL),(129,'natzumekirito@gmail.com','OJT Orientation Schedule','orientation_notice','2026-05-23 16:27:29','sent',NULL),(130,'markandreyperez@yahoo.com','Your OJT Has Officially Started','ojt_started','2026-05-23 17:24:18','sent',NULL),(131,'natzumekirito@gmail.com','Student OJT Has Officially Started','ojt_started','2026-05-23 17:24:22','sent',NULL),(132,'natzumekirito@gmail.com','Your AMA Practicum Coordinator Account','account_credentials','2026-06-07 09:27:36','sent',NULL),(133,'maaperez07@gmail.com','Your AMA Practicum Industry Partner Account','account_credentials','2026-06-07 09:30:03','sent',NULL),(134,'markandreyperez@yahoo.com','You are now enrolled in OJT – AMA Computer College','student_enrollment','2026-06-07 09:32:45','sent',NULL),(135,'markandreyperez@yahoo.com','Your AMA Practicum Account Credentials','account_credentials','2026-06-07 09:34:21','sent',NULL),(136,'kramdreyan@gmail.com','You are now enrolled in OJT – AMA Computer College','student_enrollment','2026-06-08 11:41:36','sent',NULL),(137,'markandreyperez@yahoo.com','You are now enrolled in OJT – AMA Computer College','student_enrollment','2026-06-08 12:10:47','sent',NULL),(138,'maaperez07@gmail.com','Student Deployment Documents Forwarded','application/pdf','2026-06-08 12:17:30','sent',NULL),(139,'markandreyperez@yahoo.com','OJT Orientation Schedule','orientation_notice','2026-06-08 12:26:14','sent',NULL),(140,'natzumekirito@gmail.com','OJT Orientation Schedule','orientation_notice','2026-06-08 12:26:20','sent',NULL),(141,'markandreyperez@yahoo.com','OJT Orientation Schedule','orientation_notice','2026-06-08 12:28:17','sent',NULL),(142,'natzumekirito@gmail.com','OJT Orientation Schedule','orientation_notice','2026-06-08 12:28:24','sent',NULL),(143,'markandreyperez@yahoo.com','OJT Orientation Schedule','orientation_notice','2026-06-08 12:29:58','sent',NULL),(144,'natzumekirito@gmail.com','OJT Orientation Schedule','orientation_notice','2026-06-08 12:30:08','sent',NULL),(145,'markandreyperez@yahoo.com','Your OJT Has Officially Started','ojt_started','2026-06-08 13:06:59','sent',NULL),(146,'natzumekirito@gmail.com','Student OJT Has Officially Started','ojt_started','2026-06-08 13:07:06','sent',NULL),(147,'kramdreyan@gmail.com','You are now enrolled in OJT – AMA Computer College','student_enrollment','2026-06-08 13:23:14','sent',NULL),(148,'maaperez07@gmail.com','Student Deployment Documents Forwarded','application/pdf','2026-06-08 13:28:14','sent',NULL),(149,'kramdreyan@gmail.com','OJT Orientation Schedule','orientation_notice','2026-06-08 13:28:37','sent',NULL),(150,'natzumekirito@gmail.com','OJT Orientation Schedule','orientation_notice','2026-06-08 13:28:43','sent',NULL),(151,'markperez0706@gmail.com','Your AMA Practicum Coordinator Account','account_credentials','2026-06-08 13:56:44','sent',NULL),(152,'markperez0706@gmail.com','Your AMA Practicum Coordinator Account','account_credentials','2026-06-08 14:04:57','sent',NULL),(153,'testing@domain.com','Your AMA Practicum Coordinator Account','account_credentials','2026-06-18 15:49:03','sent',NULL);
/*!40000 ALTER TABLE `email_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `evaluations`
--

DROP TABLE IF EXISTS `evaluations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `evaluations` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `enrollment_id` int(11) NOT NULL,
  `company_id` int(11) NOT NULL,
  `rating` tinyint(4) NOT NULL,
  `criteria_ratings` text DEFAULT NULL,
  `final_grade` decimal(5,2) DEFAULT NULL,
  `comments` text NOT NULL,
  `certificate_file` varchar(255) DEFAULT NULL,
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `enrollment_id` (`enrollment_id`),
  KEY `fk_eval_company` (`company_id`),
  CONSTRAINT `fk_eval_company` FOREIGN KEY (`company_id`) REFERENCES `partner_companies` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_eval_enrollment` FOREIGN KEY (`enrollment_id`) REFERENCES `ojt_enrollments` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evaluations`
--

LOCK TABLES `evaluations` WRITE;
/*!40000 ALTER TABLE `evaluations` DISABLE KEYS */;
/*!40000 ALTER TABLE `evaluations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `messages`
--

DROP TABLE IF EXISTS `messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `messages` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `sender_id` int(11) NOT NULL,
  `sender_role` enum('admin','coordinator','student','partner') NOT NULL,
  `receiver_id` int(11) NOT NULL,
  `receiver_role` enum('admin','coordinator','student','partner') NOT NULL,
  `message_text` text NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_messages_conversation` (`sender_id`,`sender_role`,`receiver_id`,`receiver_role`,`created_at`),
  KEY `idx_messages_inbox` (`receiver_id`,`receiver_role`,`is_read`,`created_at`),
  CONSTRAINT `fk_messages_receiver` FOREIGN KEY (`receiver_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_messages_sender` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `messages`
--

LOCK TABLES `messages` WRITE;
/*!40000 ALTER TABLE `messages` DISABLE KEYS */;
INSERT INTO `messages` VALUES (1,79,'student',73,'coordinator','LOL',1,'2026-06-17 05:28:27'),(2,79,'student',73,'coordinator','hahaha',1,'2026-06-17 05:28:37'),(3,73,'coordinator',79,'student','hahahahah',1,'2026-06-17 05:28:50'),(4,79,'student',73,'coordinator','hahahaha',1,'2026-06-17 05:32:02'),(5,73,'coordinator',79,'student','hahahaha',1,'2026-06-17 05:32:17'),(6,73,'coordinator',79,'student','haha',1,'2026-06-17 05:32:23'),(7,1,'admin',80,'student','ayay ka!',0,'2026-06-17 23:57:47'),(8,1,'admin',73,'coordinator','hell',1,'2026-06-17 23:59:21'),(9,1,'admin',73,'coordinator','hahahaah',1,'2026-06-17 23:59:59'),(10,73,'coordinator',1,'admin','umaau',1,'2026-06-18 00:00:02'),(11,73,'coordinator',1,'admin','haha',1,'2026-06-18 00:00:05');
/*!40000 ALTER TABLE `messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'2026_05_05_000002_add_needs_revision_to_predeployment_status',1),(2,'2026_05_05_000003_make_enrollment_schedule_nullable',2);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `notifications` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `title` varchar(160) NOT NULL,
  `message` text NOT NULL,
  `link` varchar(255) DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_notifications_user` (`user_id`),
  CONSTRAINT `fk_notifications_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=136 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES (91,73,'Pre-deployment review requested','Mark Andrey Perez submitted all pre-deployment requirements for review.','/amaccmanagementsystem/index.php?r=coordinator_students',1,'2026-06-07 01:36:30'),(93,75,'New Weekly Report pending approval','Mark Andrey Perez submitted weekly report #1. Please review.','/amaccmanagementsystem/index.php?r=partner_submissions&student_id=18&tab=weekly',0,'2026-06-07 02:46:43'),(94,75,'New DTR pending approval','Mark Andrey Perez submitted a DTR for Jun 02, 2026. Please review.','/amaccmanagementsystem/index.php?r=partner_submissions&student_id=18&tab=dtr',0,'2026-06-07 02:47:47'),(96,73,'Daily Time Record approved by Industry Partner','Mark Andrey Perez\'s Daily Time Record has been approved by the Industry Partner.','/amaccmanagementsystem/index.php?r=coordinator_students',1,'2026-06-07 02:50:20'),(98,73,'Weekly Report approved by Industry Partner','Mark Andrey Perez\'s Weekly Report has been approved by the Industry Partner.','/amaccmanagementsystem/index.php?r=coordinator_students',1,'2026-06-07 02:50:40'),(100,73,'Pre-deployment review requested','Kuramu Doreyan submitted all pre-deployment requirements for review.','/amaccmanagementsystem/index.php?r=coordinator_students',1,'2026-06-08 03:44:20'),(106,79,'OJT enrollment created','You have been enrolled for OJT deployment at TECHLOG DEV.','/amaccmanagementsystem/index.php?r=student_documents',1,'2026-06-08 04:10:47'),(107,73,'Pre-deployment review requested','Mark Andrey Perez submitted all pre-deployment requirements for review.','/amaccmanagementsystem/index.php?r=coordinator_students',1,'2026-06-08 04:13:24'),(108,79,'Requirements approved','All of your pre-deployment requirements have been approved by your coordinator.','/amaccmanagementsystem/index.php?r=student',1,'2026-06-08 04:13:55'),(109,75,'Student deployment forwarded','Mark Andrey Perez has been forwarded to your Industry Partner Portal for review.','/amaccmanagementsystem/index.php?r=partner_portal&enrollment=15',0,'2026-06-08 04:17:30'),(110,79,'Deployment accepted','TECHLOG DEV accepted your deployment documents.','/amaccmanagementsystem/index.php?r=student',1,'2026-06-08 04:17:36'),(111,73,'Deployment accepted','TECHLOG DEV accepted Mark Andrey Perez\'s deployment.','/amaccmanagementsystem/index.php?r=coordinator_students&focus_student=21',1,'2026-06-08 04:17:36'),(112,79,'Orientation scheduled','TECHLOG DEV scheduled your OJT orientation.','/amaccmanagementsystem/index.php?r=student_timeline',1,'2026-06-08 04:26:20'),(113,73,'Orientation scheduled','TECHLOG DEV scheduled orientation for Mark Andrey Perez.','/amaccmanagementsystem/index.php?r=coordinator_students&focus_student=21',1,'2026-06-08 04:26:20'),(114,79,'Orientation scheduled','TECHLOG DEV scheduled your OJT orientation.','/amaccmanagementsystem/index.php?r=student_timeline',1,'2026-06-08 04:28:24'),(115,73,'Orientation scheduled','TECHLOG DEV scheduled orientation for Mark Andrey Perez.','/amaccmanagementsystem/index.php?r=coordinator_students&focus_student=21',1,'2026-06-08 04:28:24'),(116,79,'Orientation scheduled','TECHLOG DEV scheduled your OJT orientation.','/amaccmanagementsystem/index.php?r=student_timeline',1,'2026-06-08 04:30:08'),(117,73,'Orientation scheduled','TECHLOG DEV scheduled orientation for Mark Andrey Perez.','/amaccmanagementsystem/index.php?r=coordinator_students&focus_student=21',1,'2026-06-08 04:30:08'),(118,79,'OJT officially started','Your official OJT start date is 2026-06-09.','/amaccmanagementsystem/index.php?r=student',1,'2026-06-08 05:07:06'),(119,73,'Student OJT started','Mark Andrey Perez officially started OJT at TECHLOG DEV.','/amaccmanagementsystem/index.php?r=coordinator_students&focus_student=21',1,'2026-06-08 05:07:06'),(120,80,'OJT enrollment created','You have been enrolled for OJT deployment at TECHLOG DEV.','/amaccmanagementsystem/index.php?r=student_documents',0,'2026-06-08 05:23:14'),(121,73,'Pre-deployment review requested','Kuramu Doreyan submitted all pre-deployment requirements for review.','/amaccmanagementsystem/index.php?r=coordinator_students',1,'2026-06-08 05:25:24'),(122,80,'Requirements approved','All of your pre-deployment requirements have been approved by your coordinator.','/amaccmanagementsystem/index.php?r=student',0,'2026-06-08 05:26:08'),(123,80,'Deployment accepted','TECHLOG DEV accepted your deployment documents.','/amaccmanagementsystem/index.php?r=student',0,'2026-06-08 05:28:12'),(124,73,'Deployment accepted','TECHLOG DEV accepted Kuramu Doreyan\'s deployment.','/amaccmanagementsystem/index.php?r=coordinator_students&focus_student=22',1,'2026-06-08 05:28:12'),(125,75,'Student deployment forwarded','Kuramu Doreyan has been forwarded to your Industry Partner Portal for review.','/amaccmanagementsystem/index.php?r=partner_portal&enrollment=16',0,'2026-06-08 05:28:14'),(126,80,'Orientation scheduled','TECHLOG DEV scheduled your OJT orientation.','/amaccmanagementsystem/index.php?r=student_timeline',0,'2026-06-08 05:28:43'),(127,73,'Orientation scheduled','TECHLOG DEV scheduled orientation for Kuramu Doreyan.','/amaccmanagementsystem/index.php?r=coordinator_students&focus_student=22',1,'2026-06-08 05:28:43'),(128,73,'Coordinator evaluation updated','Mark Andrey Perez updated their evaluation of your OJT coordination.','index.php?r=coordinator_student_final&student_id=21&eval=coordinator',0,'2026-06-10 15:46:20'),(129,73,'Industry partner evaluation received','Mark Andrey Perez submitted an evaluation of the industry partner and OJT supervisor.','index.php?r=coordinator_student_final&student_id=21&eval=industry_partner',0,'2026-06-10 15:55:38'),(130,75,'New DTR pending approval','Mark Andrey Perez submitted a DTR for Jun 11, 2026. Please review.','/amaccmanagementsystem/index.php?r=partner_submissions&student_id=21&tab=dtr',0,'2026-06-10 16:52:34'),(131,79,'Daily Time Record approved','Your Daily Time Record was approved by your Industry Partner.','/amaccmanagementsystem/index.php?r=student_records',1,'2026-06-10 16:53:14'),(132,73,'Daily Time Record approved by Industry Partner','Mark Andrey Perez\'s Daily Time Record has been approved by the Industry Partner.','/amaccmanagementsystem/index.php?r=coordinator_students',0,'2026-06-10 16:53:14'),(133,75,'New Weekly Report pending approval','Mark Andrey Perez submitted weekly report #1. Please review.','/amaccmanagementsystem/index.php?r=partner_submissions&student_id=21&tab=weekly',0,'2026-06-11 07:28:59'),(134,79,'Weekly Report approved','Your Weekly Report was approved by your Industry Partner.','/amaccmanagementsystem/index.php?r=student_records',1,'2026-06-17 02:22:10'),(135,73,'Weekly Report approved by Industry Partner','Mark Andrey Perez\'s Weekly Report has been approved by the Industry Partner.','/amaccmanagementsystem/index.php?r=coordinator_students',0,'2026-06-17 02:22:10');
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ojt_enrollments`
--

DROP TABLE IF EXISTS `ojt_enrollments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ojt_enrollments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `student_id` int(11) NOT NULL,
  `company_id` int(11) NOT NULL,
  `academic_term` varchar(40) DEFAULT NULL,
  `term_start_date` date DEFAULT NULL,
  `term_end_date` date DEFAULT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `required_hours` int(11) NOT NULL,
  `status` enum('pending','active','completed') NOT NULL DEFAULT 'pending',
  `predeployment_status` enum('not_submitted','submitted','approved','needs_revision','forwarded','accepted','orientation_scheduled','orientation_completed') NOT NULL DEFAULT 'not_submitted',
  `endorsement_file` varchar(255) DEFAULT NULL,
  `forwarded_at` datetime DEFAULT NULL,
  `accepted_at` datetime DEFAULT NULL,
  `orientation_datetime` datetime DEFAULT NULL,
  `orientation_notes` text DEFAULT NULL,
  `official_start_date` date DEFAULT NULL,
  `projected_end_date` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `student_id` (`student_id`),
  KEY `fk_enroll_company` (`company_id`),
  CONSTRAINT `fk_enroll_company` FOREIGN KEY (`company_id`) REFERENCES `partner_companies` (`id`),
  CONSTRAINT `fk_enroll_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ojt_enrollments`
--

LOCK TABLES `ojt_enrollments` WRITE;
/*!40000 ALTER TABLE `ojt_enrollments` DISABLE KEYS */;
INSERT INTO `ojt_enrollments` VALUES (15,21,16,'2533 (3rd Tri) - SY 2025-2026','2026-06-15','2026-09-07','2026-06-09','2026-09-01',486,'active','orientation_completed','(generated-pdf)','2026-06-08 12:17:23','2026-06-08 12:17:36','2026-06-08 12:30:00','DONT BE LATE','2026-06-09','2026-09-01','2026-06-08 04:10:37'),(16,22,16,'2533 (3rd Tri) - SY 2025-2026','2026-06-10','2026-09-20',NULL,NULL,486,'pending','orientation_scheduled','(generated-pdf)','2026-06-08 13:28:07','2026-06-08 13:28:12','2026-06-09 08:00:00','DONT BE LATE',NULL,NULL,'2026-06-08 05:23:07');
/*!40000 ALTER TABLE `ojt_enrollments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `partner_companies`
--

DROP TABLE IF EXISTS `partner_companies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `partner_companies` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `name` varchar(190) NOT NULL,
  `address` text NOT NULL,
  `contact_person` varchar(150) NOT NULL,
  `contact_email` varchar(190) NOT NULL,
  `contact_number` varchar(60) DEFAULT NULL,
  `moa_mou_file` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `fk_companies_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `partner_companies`
--

LOCK TABLES `partner_companies` WRITE;
/*!40000 ALTER TABLE `partner_companies` DISABLE KEYS */;
INSERT INTO `partner_companies` VALUES (16,75,'TECHLOG DEV','Katipunan\r\nKatipunan','Ernesto Kumar','maaperez07@gmail.com','+63 951 192 5735','uploads/company_moa_mou/7a8ca66c96bcd11eb9b2a8c6e1110f27.png','2026-06-07 01:29:58');
/*!40000 ALTER TABLE `partner_companies` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `program_terms`
--

DROP TABLE IF EXISTS `program_terms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `program_terms` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `term_label` varchar(120) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `term_label` (`term_label`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `program_terms`
--

LOCK TABLES `program_terms` WRITE;
/*!40000 ALTER TABLE `program_terms` DISABLE KEYS */;
INSERT INTO `program_terms` VALUES (10,'2523 (2nd Tri) - SY 2025-2026','2026-05-14 13:28:18'),(20,'2533 (3rd Tri) - SY 2025-2026','2026-06-07 01:32:09'),(22,'2613 (1st Tri) - SY 2027-2028','2026-06-18 06:38:27');
/*!40000 ALTER TABLE `program_terms` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `programs`
--

DROP TABLE IF EXISTS `programs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `programs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `code` varchar(40) NOT NULL,
  `name` varchar(190) NOT NULL,
  `term` varchar(120) NOT NULL DEFAULT '',
  `required_hours` int(11) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `programs`
--

LOCK TABLES `programs` WRITE;
/*!40000 ALTER TABLE `programs` DISABLE KEYS */;
INSERT INTO `programs` VALUES (18,'BSIT','Bachelor of Science in Information Technology','',486,1,'2026-05-04 06:45:57'),(19,'BSBA','Bachelor of Science in Business Administration','',600,1,'2026-05-04 06:45:57'),(20,'BSCS','Bachelor of Science in Computer Science','',120,1,'2026-05-04 06:45:57'),(21,'BSCOE','Bachelor of Science in Computer Engineering','',240,1,'2026-05-04 06:45:57'),(23,'BSMT','Bachelor of Science in Maritine Transportation','',480,1,'2026-05-04 07:24:35'),(26,'BSVS','Bachelor of Science in Vulcanizing Shop','',360,1,'2026-05-09 07:43:48');
/*!40000 ALTER TABLE `programs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_evaluations`
--

DROP TABLE IF EXISTS `student_evaluations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `student_evaluations` (
  `student_id` int(11) NOT NULL,
  `partner_ratings` text DEFAULT NULL,
  `partner_grade` decimal(5,2) DEFAULT NULL,
  `partner_comments` text DEFAULT NULL,
  `partner_status` varchar(20) NOT NULL DEFAULT 'pending',
  `coordinator_ratings` text DEFAULT NULL,
  `coordinator_grade` decimal(5,2) DEFAULT NULL,
  `coordinator_comments` text DEFAULT NULL,
  `coordinator_status` varchar(20) NOT NULL DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`student_id`),
  CONSTRAINT `fk_student_eval_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_evaluations`
--

LOCK TABLES `student_evaluations` WRITE;
/*!40000 ALTER TABLE `student_evaluations` DISABLE KEYS */;
INSERT INTO `student_evaluations` VALUES (21,'{\"ip1\":5,\"ip2\":5,\"ip3\":5,\"ip4\":5,\"ip5\":5,\"ip6\":5,\"ip7\":5,\"ip8\":5,\"os1\":5,\"os2\":5,\"os3\":5,\"os4\":5,\"os5\":5,\"os6\":5,\"os7\":5,\"os8\":5}',100.00,'lksndfflknsb,hgnzs;lmnbe;wl','submitted','{\"oc1\":5,\"oc2\":5,\"oc3\":5,\"oc4\":5,\"oc5\":4,\"oc6\":5,\"oc7\":5,\"oc8\":5}',97.50,'','submitted','2026-06-10 15:30:57','2026-06-10 15:55:38');
/*!40000 ALTER TABLE `student_evaluations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_final_requirements`
--

DROP TABLE IF EXISTS `student_final_requirements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `student_final_requirements` (
  `student_id` int(11) NOT NULL,
  `position_held` varchar(255) DEFAULT NULL,
  `job_description` text DEFAULT NULL,
  `job_description_status` varchar(20) NOT NULL DEFAULT 'pending',
  `company_history` text DEFAULT NULL,
  `company_description` text DEFAULT NULL,
  `company_mission` text DEFAULT NULL,
  `company_vision` text DEFAULT NULL,
  `company_profile_status` varchar(20) NOT NULL DEFAULT 'pending',
  `personal_observation` text DEFAULT NULL,
  `personal_observation_status` varchar(20) NOT NULL DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `po_facilities` text DEFAULT NULL,
  `po_services` text DEFAULT NULL,
  `po_employee` text DEFAULT NULL,
  `po_management` text DEFAULT NULL,
  `po_organization` text DEFAULT NULL,
  `po_recommendation` text DEFAULT NULL,
  PRIMARY KEY (`student_id`),
  CONSTRAINT `fk_final_req_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_final_requirements`
--

LOCK TABLES `student_final_requirements` WRITE;
/*!40000 ALTER TABLE `student_final_requirements` DISABLE KEYS */;
INSERT INTO `student_final_requirements` VALUES (21,'69',';sdifg \'kmk g;dlgrt;hn,dh/ ,fgh/.th','submitted','lkndz mg',';dt\',dg le',';smg;l,e;g l,','\'sf,sr\'\r\n, g\'hl ,rt','submitted',NULL,'submitted','2026-06-10 15:56:16','2026-06-11 08:01:28','\'oijefnlkm qk','lwkeje\'lk w\'lk',';jwf\'lsdkfj ;j','pwejslfkfs','\'ksjrg\'slgkjdf','\'ijf\'sdkjgfg;fdkg\r\n\\');
/*!40000 ALTER TABLE `student_final_requirements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_requirements`
--

DROP TABLE IF EXISTS `student_requirements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `student_requirements` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `student_id` int(11) NOT NULL,
  `requirement_key` varchar(80) NOT NULL,
  `requirement_name` varchar(150) NOT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `status` enum('pending','uploaded','approved','rejected') NOT NULL DEFAULT 'pending',
  `notes` text DEFAULT NULL,
  `uploaded_at` datetime DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_student_requirement` (`student_id`,`requirement_key`),
  CONSTRAINT `fk_requirements_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_requirements`
--

LOCK TABLES `student_requirements` WRITE;
/*!40000 ALTER TABLE `student_requirements` DISABLE KEYS */;
INSERT INTO `student_requirements` VALUES (54,21,'guardian_consent','Parent/Guardian Consent Form','uploads/requirements/21/ce79ab8582d48795a9d206f7932aee01.png','approved','','2026-06-08 12:13:19','2026-06-08 12:13:50'),(55,21,'philhealth','PhilHealth Card / Document','uploads/requirements/21/0b853a5e3e28a72f91deac2c118f2e5b.png','approved','','2026-06-08 12:13:19','2026-06-08 12:13:51'),(56,21,'vaccine_card','Vaccine Card','uploads/requirements/21/81adedbae096810cbd00d6becb431ee0.png','approved','','2026-06-08 12:13:19','2026-06-08 12:13:52'),(57,21,'guardian_id','Guardian\'s Valid ID','uploads/requirements/21/59ad5b2e3f859d7af2d78069a46042a6.png','approved','','2026-06-08 12:13:19','2026-06-08 12:13:54'),(58,21,'cor','Certificate of Registration (COR)','uploads/requirements/21/ce47a1ce1244c712efd3ee744aa47bc7.png','approved','','2026-06-08 12:13:19','2026-06-08 12:13:55'),(59,22,'guardian_consent','Parent/Guardian Consent Form','uploads/requirements/22/8207205e5c0ee4d48bbf1fbec1a36124.png','approved','','2026-06-08 13:25:22','2026-06-08 13:25:56'),(60,22,'philhealth','PhilHealth Card / Document','uploads/requirements/22/59c3c7c12869784e8ee97acb6393cd30.png','approved','','2026-06-08 13:25:22','2026-06-08 13:25:59'),(61,22,'vaccine_card','Vaccine Card','uploads/requirements/22/648a708f418761a0e2af0088d262516b.png','approved','','2026-06-08 13:25:22','2026-06-08 13:26:02'),(62,22,'guardian_id','Guardian\'s Valid ID','uploads/requirements/22/216a326493b3debd65840c27df2a79f1.png','approved','','2026-06-08 13:25:22','2026-06-08 13:26:07'),(63,22,'cor','Certificate of Registration (COR)','uploads/requirements/22/ab6417689c077b1f1f36d959d2e33fe5.png','approved','','2026-06-08 13:25:22','2026-06-08 13:26:08');
/*!40000 ALTER TABLE `student_requirements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `students`
--

DROP TABLE IF EXISTS `students`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `students` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `student_no` varchar(60) NOT NULL,
  `program_id` int(11) DEFAULT NULL,
  `course` varchar(120) NOT NULL,
  `year_level` varchar(60) NOT NULL,
  `section` varchar(80) DEFAULT NULL,
  `birthdate` date DEFAULT NULL,
  `profile_completed` tinyint(1) NOT NULL DEFAULT 0,
  `cor_file` varchar(255) NOT NULL,
  `photo_file` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `contact_number` varchar(60) DEFAULT NULL,
  `emergency_contact_name` varchar(150) DEFAULT NULL,
  `emergency_contact_number` varchar(60) DEFAULT NULL,
  `guardian_name` varchar(150) DEFAULT NULL,
  `guardian_contact` varchar(60) DEFAULT NULL,
  `coordinator_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`),
  UNIQUE KEY `student_no` (`student_no`),
  KEY `fk_students_coord` (`coordinator_id`),
  CONSTRAINT `fk_students_coord` FOREIGN KEY (`coordinator_id`) REFERENCES `users` (`id`),
  CONSTRAINT `fk_students_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `students`
--

LOCK TABLES `students` WRITE;
/*!40000 ALTER TABLE `students` DISABLE KEYS */;
INSERT INTO `students` VALUES (21,79,'22015974810',18,'Bachelor of Science in Information Technology','4th Year','3','2001-06-07',1,'uploads/cor/2d4907516b591e981ad88ccde7e88a84.png','uploads/profiles/ed036aeb061e15bb194fe05ff2731bee.png','Katipunan\r\nKatipunan','+63 951 192 5735','Marites Perez','091234567890','','',73,'2026-06-08 04:10:01'),(22,80,'22015974811',18,'Bachelor of Science in Information Technology','4th Year','3','2001-06-11',1,'uploads/cor/5c999fbb94db22d41364c15ada112878.png','uploads/profiles/f86a5dbcc57790115f941762853d2a50.png','Katipunan\r\nKatipunan','+63 939 393 4223','Marites Perez','091234567890','','',73,'2026-06-08 05:18:47');
/*!40000 ALTER TABLE `students` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `email` varchar(190) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('admin','coordinator','student','partner') NOT NULL,
  `created_by` int(11) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `password_changed` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  KEY `fk_users_creator` (`created_by`),
  CONSTRAINT `fk_users_creator` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=84 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'System Administrator','admin@ama.edu.ph','$2y$10$JO/OCDLIWlVjUhu9..WaPe5ToDP/VJ6VjPvca26ujfyq8dna4b.xS','admin',NULL,1,1,'2026-05-02 14:01:27'),(73,'Maria Santos','natzumekirito@gmail.com','$2y$10$LXcVQ2dOKGE4js0XOH8URe25Gp4LvpT447G.W/0K93WJVzVykcdfy','coordinator',1,1,1,'2026-06-07 01:27:29'),(75,'TECHLOG DEV','maaperez07@gmail.com','$2y$10$djf386IHP.nu8FTomniUmedw8GpL8DmpfyP5QdgFyPFdyiGAu/F2q','partner',1,1,1,'2026-06-07 01:29:58'),(79,'Mark Andrey Perez','markandreyperez@yahoo.com','$2y$10$1WavapBxdmcHP9A5mdBMHOuVu02wSEPr5bUGanBwu12JZdlriFq3O','student',73,1,1,'2026-06-08 04:10:01'),(80,'Kuramu Doreyan','kramdreyan@gmail.com','$2y$10$F0Va3h9IHdm3g2TGUAJxZOAW0eJHBNBZepoAhmHTUax3Pt/BPs6pC','student',73,1,1,'2026-06-08 05:18:47'),(82,'SECRET','markperez0706@gmail.com','$2y$10$heExQCBYXpWVUc/vcRG2OOFh4iHtBrUoOpf77Cg/kd1TjRngrK9Ou','coordinator',1,1,0,'2026-06-08 06:04:48'),(83,'Errant Kram','testing@domain.com','$2y$10$YTDErG.Il3P8wtBU.aOzI.jQivs.9cOfH/eJIlIUbmvke3ET1aGzW','coordinator',1,1,0,'2026-06-18 07:48:57');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `weekly_proof_of_work`
--

DROP TABLE IF EXISTS `weekly_proof_of_work`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `weekly_proof_of_work` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `report_id` int(11) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_proof_report` (`report_id`),
  CONSTRAINT `fk_proof_report` FOREIGN KEY (`report_id`) REFERENCES `weekly_reports` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `weekly_proof_of_work`
--

LOCK TABLES `weekly_proof_of_work` WRITE;
/*!40000 ALTER TABLE `weekly_proof_of_work` DISABLE KEYS */;
/*!40000 ALTER TABLE `weekly_proof_of_work` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `weekly_report_files`
--

DROP TABLE IF EXISTS `weekly_report_files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `weekly_report_files` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `weekly_report_id` int(11) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `file_name` varchar(255) NOT NULL,
  `file_type` varchar(20) NOT NULL,
  `file_size` int(11) NOT NULL DEFAULT 0,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_wrf_report` (`weekly_report_id`),
  CONSTRAINT `fk_wrf_report` FOREIGN KEY (`weekly_report_id`) REFERENCES `weekly_reports` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `weekly_report_files`
--

LOCK TABLES `weekly_report_files` WRITE;
/*!40000 ALTER TABLE `weekly_report_files` DISABLE KEYS */;
INSERT INTO `weekly_report_files` VALUES (7,3,'uploads/proof/21/e07299a0255f49209ed21462.png','dog.png','png',103108,'2026-06-11 07:28:59'),(8,3,'uploads/proof/21/92592c139be7199cf72ccd8a.png','dog.png','png',103108,'2026-06-11 07:28:59');
/*!40000 ALTER TABLE `weekly_report_files` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `weekly_reports`
--

DROP TABLE IF EXISTS `weekly_reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `weekly_reports` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `student_id` int(11) NOT NULL,
  `week_no` int(11) NOT NULL,
  `date_covered_start` date DEFAULT NULL,
  `date_covered_end` date DEFAULT NULL,
  `report_text` text DEFAULT NULL,
  `accomplishments` text DEFAULT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `verification_status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `verified_by` int(11) DEFAULT NULL,
  `verified_at` datetime DEFAULT NULL,
  `verification_notes` text DEFAULT NULL,
  `hours_counted` tinyint(1) DEFAULT 0,
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_student_week` (`student_id`,`week_no`),
  KEY `idx_verification_status` (`verification_status`),
  CONSTRAINT `fk_reports_student` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `weekly_reports`
--

LOCK TABLES `weekly_reports` WRITE;
/*!40000 ALTER TABLE `weekly_reports` DISABLE KEYS */;
INSERT INTO `weekly_reports` VALUES (3,21,1,'2026-06-01','2026-06-07','','RUBBING CHICKEN',NULL,'approved',75,'2026-06-17 10:22:10',NULL,0,'2026-06-11 07:28:59');
/*!40000 ALTER TABLE `weekly_reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'practicum_system'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-06-19 15:03:22
