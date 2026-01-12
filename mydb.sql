-- MySQL dump 10.13  Distrib 8.0.40, for Win64 (x86_64)
--
-- Host: localhost    Database: userdb
-- ------------------------------------------------------
-- Server version	8.0.40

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
-- Table structure for table `comments`
--

DROP TABLE IF EXISTS `comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `comments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `image_id` int NOT NULL,
  `commenter` varchar(255) NOT NULL,
  `comment` text NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `image_id` (`image_id`),
  CONSTRAINT `comments_ibfk_1` FOREIGN KEY (`image_id`) REFERENCES `images` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comments`
--

LOCK TABLES `comments` WRITE;
/*!40000 ALTER TABLE `comments` DISABLE KEYS */;
INSERT INTO `comments` VALUES (2,9,'TOM','Lens....','2025-03-02 02:57:52'),(4,9,'prince','An eye of the camera','2025-03-02 03:02:03'),(5,4,'prince','🦅','2025-03-02 07:54:38'),(6,8,'TOM','🌷','2025-03-07 17:54:50');
/*!40000 ALTER TABLE `comments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `images`
--

DROP TABLE IF EXISTS `images`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `images` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) DEFAULT NULL,
  `description` text,
  `image_path` varchar(255) DEFAULT NULL,
  `uploader` varchar(255) DEFAULT NULL,
  `uploaded_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `likes` int DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `images`
--

LOCK TABLES `images` WRITE;
/*!40000 ALTER TABLE `images` DISABLE KEYS */;
INSERT INTO `images` VALUES (1,'TIGER','tiger','/uploads/1740505792535.jpg','prince','2025-02-25 17:49:52',22),(2,'Koala Bear','hi\r\n','/uploads/1740505826189.webp','prince','2025-02-25 17:50:26',12),(4,'Bald eagle','eagle','/uploads/1740507979368.jpg','TOM','2025-02-25 18:26:19',15),(7,'art','paint bruh','/uploads/1740510482236.webp','prince','2025-02-25 19:08:02',16),(8,'Rose','Christmas Roses','/uploads/1740512193493.avif','prince','2025-02-25 19:36:33',12),(9,'Camera lens.','A Camera lens on a black BG','/uploads/1740557063498.webp','prince','2025-02-26 08:04:23',41),(10,'LUCY','anime','/uploads/1740575040847.jpg','lucy','2025-02-26 13:04:00',37),(11,'Lion','lion is the king of the jungle','/uploads/1742822266744.jpg','bharath','2025-03-24 13:17:46',6),(12,'Leopard','one leap is often enough to catch and kill their prey','/uploads/1742822377062.jpg','bharath','2025-03-24 13:19:37',6),(13,'Cat','A playable animal','/uploads/1742822491398.jpg','bharath','2025-03-24 13:21:31',3),(14,'Bear','Caniforms','/uploads/1742822836076.jpg','bharath','2025-03-24 13:27:16',3),(15,'Horse drawing','can\'t express','/uploads/1742823164929.avif','bharath','2025-03-24 13:32:44',3),(16,'Lord Shiva','Shiva','/uploads/1742823383112.jpg','bharath','2025-03-24 13:36:23',7),(17,'Jesus','Jesus','/uploads/1742823426208.jpg','bharath','2025-03-24 13:37:06',8),(18,'Krishna and Radha','❤️','/uploads/1742823689752.webp','bharath','2025-03-24 13:41:29',13),(19,'Flower','A beautiful flower ','/uploads/1742823952471.avif','bharath','2025-03-24 13:45:52',2),(20,'Flower','A beautiful flower ','/uploads/1742823981568.avif','bharath','2025-03-24 13:46:21',6),(21,'Car','Retro style\r\n','/uploads/1742824119622.avif','bharath','2025-03-24 13:48:39',2),(22,'Mandala art','A black-and-white line-art illustration of a woman from behind in a traditional lehenga-choli.','/uploads/1742829897509.jpg','bharath','2025-03-24 15:24:57',6),(24,'Nature','A vibrant, abstract watercolor painting featuring a purple-blue background with pink blossoming trees and a circular focal point in the center.','/uploads/1742830210459.jpg','bharath','2025-03-24 15:30:10',6),(25,'Release of buterflies','A pencil-shaded silhouette of a woman releasing birds beneath a barren tree, set against a faint sun in a circular frame.','/uploads/1742830378628.jpg','bharath','2025-03-24 15:32:58',2),(26,'Winter Charm','A pencil sketch portrait of a young woman wearing a pom-pom beanie, highlighting her gentle features and flowing hair.','/uploads/1742830438089.jpg','bharath','2025-03-24 15:33:58',2),(27,' Om Shiva','A pencil sketch blending the Om symbol, Lord Shiva’s profile, a serpent, and a damru into one harmonious composition.','/uploads/1742830514116.jpg','bharath','2025-03-24 15:35:14',5),(28,'Casual Confidence','A pencil portrait of a young man wearing a hoodie and headband, exuding a focused and laid-back vibe.','/uploads/1742830577620.jpg','bharath','2025-03-24 15:36:17',3),(29,'Cascade','A colorful acrylic painting of a cascading waterfall surrounded by lush, vibrant trees under a bright sky.\r\n','/uploads/1742830652887.jpg','bharath','2025-03-24 15:37:32',2),(30,'girl','girl','/uploads/1742830825191.jpg','bharath','2025-03-24 15:40:25',7),(31,'Cat','Meow','/uploads/1744350473745.jpg','bharath','2025-04-11 05:47:53',10),(33,'nature','🍄‍🟫🌷','/uploads/1746182035843.webp','bharath','2025-05-02 10:33:55',2);
/*!40000 ALTER TABLE `images` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `gender` enum('male','female','other') NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `profile_pic` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Bharath S B','sbbharath81@gmail.com','7676823974','male','$2b$10$Q1nL3tA/ohnVa5MobIGVMeQ.qfDOpb0zKZWSxhHFpKAFW8rCZhM2K','2025-02-22 19:53:09',NULL),(2,'astha','astha12@gmail.com','1234567891','male','$2b$10$vnxhW0366VKZRK620zCNb.uvns9XlbKIDd37zJRgxCoZ4JRYAOMCi','2025-02-22 20:15:04',NULL),(3,'bhoomika','bhoomsb8@gmail.com','8618933107','male','$2b$10$Tk7UuTPEZDlFdHczp6X9WOM1iaYE/wmsnHBjHQsvbEfouJDa.X20q','2025-02-22 20:23:58',NULL),(4,'happy','happy@12.com','8954627365','female','$2b$10$1sMMr8tl4dXpaoJI.rQrgu2lA1Hc0D5Kp8E6iLTi9ik7sDwF5ZZ9i','2025-02-22 21:13:25',NULL),(5,'lalu','lara@12gmail.comm','8618933107','male','$2b$10$GgSAKVaoF3V811njsW06E.0ozfObGRrIz.R0e49Tkr7QAP2c/5bDK','2025-02-23 06:54:01',NULL),(6,'hey','hey@12.com','4567891231','female','$2b$10$tNlRoYkHr78Eu3O7pJJBV.zF7/1hSIjP2M1f5w3Xohi20zKuVHC76','2025-02-23 07:14:37',NULL),(7,'hey','hey@13.com','4567891231','female','$2b$10$.j/s8upfUPz9/LiCSewna.vGZG8C9CxwJvL4abooRk2EgfXipB5Ma','2025-02-23 07:15:00',NULL),(8,'TOM','tom12@gmail.com','9874563218','male','$2b$10$MG0wqsA3vcXCF84Zb2KNm.OUc6AHfnVOrCmqvzgevWyrNXUT3JQhW','2025-02-25 12:23:09',NULL),(9,'prince','prince12@gmail.com','4586213970','male','$2b$10$O3JDHlMZW5R8iukJyb.dhegZazkWaWDL9QMb0MDjINZTGWI0UZrZG','2025-02-25 18:28:01',NULL),(10,'lucy','lucy12@gmail.com','8524567193','female','$2b$10$S.4FlM43lcpLksNi5mILQucQQh6qHSVf5FLmqL0qQyJXXZFzABbr2','2025-02-26 13:01:00',NULL),(11,'Ashik','Ashik12@gmail.com','9876543210','male','$2b$10$/FotBsCZQ2P6WKqhe/UiJuakM.vBkZRjpOEYGKb4r0Sdzmp494XDa','2025-03-13 15:42:10',NULL),(12,'bharath','sbbharath@gmail.com','7676823974','male','$2b$10$DGjwz3/4ynzDI97COsX8fukcd4INbYRKkaae04oNxhyI39fGQIRH6','2025-03-24 13:13:42',NULL),(13,'dragon','lara1@12gmail.comm','4548745612','male','$2b$10$jmnz2CCrwqsl21eqjn.ucOEIfV/V2lGWYEknxBxKbW4GGKOXPmllu','2025-04-03 09:25:30',NULL);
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

-- Dump completed on 2025-05-12 20:00:14
