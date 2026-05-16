CREATE DATABASE  IF NOT EXISTS `neuroplay` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_bin */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `neuroplay`;
-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: 137.131.193.98    Database: neuroplay
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `activity`
--

DROP TABLE IF EXISTS `activity`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `activity` (
  `act_id` int NOT NULL,
  `act_lev_id` int NOT NULL,
  `act_question` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `act_optionA` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `act_optionB` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `act_optionC` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `act_optionD` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `act_answer` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `act_ansAudio` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `act_anotherOptionAudio` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  PRIMARY KEY (`act_id`,`act_lev_id`),
  KEY `act_lev_id` (`act_lev_id`),
  CONSTRAINT `activity_ibfk_1` FOREIGN KEY (`act_lev_id`) REFERENCES `levels` (`lev_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activity`
--

LOCK TABLES `activity` WRITE;
/*!40000 ALTER TABLE `activity` DISABLE KEYS */;
INSERT INTO `activity` VALUES (1,1,'Qual dessas é a letra A?','A','O','','','A','letterA.mp3','letterO.mp3'),(2,1,'Qual dessas é a letra A?','E','A','','','A','letterA.mp3','letterE.mp3'),(3,1,'Qual dessas é a letra A?','A','I','','','A','letterA.mp3','letterI.mp3'),(4,2,'Qual dessas é a letra E?','E','U','','','E','letterE.mp3','letterU.mp3'),(5,2,'Qual dessas é a letra E?','I','E','','','E','letterE.mp3','letterI.mp3'),(6,2,'Qual dessas é a letra E?','E','A','','','E','letterE.mp3','letterA.mp3'),(7,3,'Qual dessas é a letra I?','I','O','','','I','letterI.mp3','letterO.mp3'),(8,3,'Qual dessas é a letra I?','A','I','','','I','letterI.mp3','letterA.mp3'),(9,3,'Qual dessas é a letra I?','I','U','','','I','letterI.mp3','letterU.mp3'),(10,4,'Qual dessas é a letra O?','O','A','','','O','letterO.mp3','letterA.mp3'),(11,4,'Qual dessas é a letra O?','I','O','','','O','letterO.mp3','letterI.mp3'),(12,4,'Qual dessas é a letra O?','O','E','','','O','letterO.mp3','letterE.mp3'),(13,5,'Qual dessas é a letra U?','U','E','','','U','letterU.mp3','letterE.mp3'),(14,5,'Qual dessas é a letra U?','U','I','','','U','letterU.mp3','letterI.mp3'),(15,5,'Qual dessas é a letra U?','U','O','','','U','letterU.mp3','letterO.mp3'),(16,6,'João ganhou o presente que tanto queria no seu aniversário. Qual emoção condiz com a mesma emoção que ele?','Feliz','Triste','','','Feliz','',''),(17,6,'Ana foi escolhida para dançar na apresentação da escola e está muito contente, como ela se sentiu?','Raiva','Feliz','','','Feliz','',''),(18,6,'Maria ficou muito feliz porque se saiu bem na prova. Qual dos personagens combina com sua emoção?','Feliz','Nojo','','','Feliz','',''),(19,1,'Agora, repita o som da letra A:',NULL,NULL,NULL,NULL,'A','letterA.mp3',NULL),(20,2,'Agora, repita o som da letra E:',NULL,NULL,NULL,NULL,'E','letterE.mp3',NULL),(21,3,'Agora, repita o som da letra I:',NULL,NULL,NULL,NULL,'I','letterI.mp3',NULL),(22,4,'Agora, repita o som da letra O:',NULL,NULL,NULL,NULL,'O','letterO.mp3',NULL),(23,5,'Agora, repita o som da letra U:',NULL,NULL,NULL,NULL,'U','letterU.mp3',NULL);
/*!40000 ALTER TABLE `activity` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `animal`
--

DROP TABLE IF EXISTS `animal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `animal` (
  `ani_id` int NOT NULL,
  `ani_desc` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `ani_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `ani_photo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `ani_descAudio` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  PRIMARY KEY (`ani_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `animal`
--

LOCK TABLES `animal` WRITE;
/*!40000 ALTER TABLE `animal` DISABLE KEYS */;
INSERT INTO `animal` VALUES (1,'Organização e disciplina : As abelhas são conhecidas pela cooperação, lealdade, organização, disciplina, ordem, alma, diligência, produtividade e harmonia;','Abelha','beeStamp.png','descBee.mp3'),(2,'Memória: O elefante é símbolo de memória, solidariedade, companheirismo, sabedoria, força, longevidade, estabilidade','Elefante','elephantStamp.png','descElephant.mp3'),(3,'Adaptabilidade e Resiliência: As iguanas são animais muito adaptáveis, capazes de viver em diferentes ambientes, desde florestas tropicais até regiões desérticas, elas têm uma grande capacidade de resistir a condições adversas.','Iguana','iguanaStamp.png','descIguana.mp3'),(4,'Força e sabedoria: A onça é frequentemente associada à força e poder natural, porque é predador de topo, lguns povos indígenas acreditam que a onça possui sabedoria e uma forte conexão com a natureza.','Onça','ounceStamp.png','descOunce.mp3'),(5,'Proteção e laços fortes: A imponência e a força física do urso o tornam um símbolo de poder, eles têm laços fortes com seus filhotes e com a sua família.','Urso','bearStamp.png','descBear.mp3'),(6,'Comunicação: Os golfinhos são frequentemente descritos como animais alegres, inteligentes e sociáveis, com um forte senso de comunidade e comunicação.','Golfinho','elephantStamp.jpg','descDolphin.mp3');
/*!40000 ALTER TABLE `animal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `audio_log`
--

DROP TABLE IF EXISTS `audio_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `audio_log` (
  `log_id` int NOT NULL AUTO_INCREMENT,
  `log_stu_id` int NOT NULL,
  `log_lev_id` int NOT NULL,
  `log_act_id` int DEFAULT NULL,
  `log_audio_type` varchar(50) COLLATE utf8mb4_bin NOT NULL,
  `log_audio` varchar(255) COLLATE utf8mb4_bin NOT NULL,
  `log_timestamp` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`log_id`),
  KEY `audiolog_ibfk_1` (`log_stu_id`),
  KEY `audiolog_ibfk_2` (`log_lev_id`),
  KEY `audiolog_ibfk_3` (`log_act_id`,`log_lev_id`),
  CONSTRAINT `audiolog_ibfk_1` FOREIGN KEY (`log_stu_id`) REFERENCES `student` (`stu_id`),
  CONSTRAINT `audiolog_ibfk_2` FOREIGN KEY (`log_lev_id`) REFERENCES `levels` (`lev_id`),
  CONSTRAINT `audiolog_ibfk_3` FOREIGN KEY (`log_act_id`, `log_lev_id`) REFERENCES `activity` (`act_id`, `act_lev_id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audio_log`
--

LOCK TABLES `audio_log` WRITE;
/*!40000 ALTER TABLE `audio_log` DISABLE KEYS */;
INSERT INTO `audio_log` VALUES (1,1,1,NULL,'CORRECT_ANSWER','a','2026-05-15 02:45:47'),(2,1,1,NULL,'CORRECT_ANSWER','oi elefante e joão vitor a','2026-05-15 02:45:47'),(3,1,1,NULL,'CORRECT_ANSWER','a a','2026-05-15 02:47:37'),(4,1,1,NULL,'CORRECT_ANSWER','ah','2026-05-15 02:48:31'),(5,1,1,NULL,'CORRECT_ANSWER','ah eu','2026-05-15 02:48:31'),(6,1,1,NULL,'CORRECT_ANSWER','ah eu sou','2026-05-15 02:48:31'),(7,1,1,NULL,'CORRECT_ANSWER','o','2026-05-15 02:48:31'),(8,1,1,NULL,'WRONG_OPTION','alô','2026-05-16 15:44:49'),(9,1,1,NULL,'CORRECT_ANSWER','ah ah ah','2026-05-16 15:45:27'),(10,1,2,NULL,'WRONG_OPTION','elefante','2026-05-16 15:45:48'),(11,1,2,NULL,'WRONG_OPTION','oi','2026-05-16 15:46:22'),(12,1,1,NULL,'CORRECT_ANSWER','a','2026-05-16 15:47:38'),(13,1,1,NULL,'CORRECT_ANSWER','a','2026-05-16 15:47:38'),(14,1,1,NULL,'CORRECT_ANSWER','ah','2026-05-16 15:47:38'),(15,1,1,NULL,'CORRECT_ANSWER','a','2026-05-16 15:48:51'),(16,1,2,NULL,'WRONG_OPTION','elefante','2026-05-16 15:49:25'),(17,1,2,NULL,'CORRECT_ANSWER','é','2026-05-16 15:49:51'),(18,1,3,NULL,'CORRECT_ANSWER','í','2026-05-16 15:50:17'),(19,1,4,NULL,'WRONG_OPTION','ouvido','2026-05-16 15:50:35'),(20,1,4,NULL,'CORRECT_ANSWER','o','2026-05-16 15:51:10'),(21,1,5,NULL,'CORRECT_ANSWER','u','2026-05-16 15:51:26'),(22,1,5,NULL,'WRONG_OPTION','único','2026-05-16 15:51:57');
/*!40000 ALTER TABLE `audio_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `levels`
--

DROP TABLE IF EXISTS `levels`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `levels` (
  `lev_id` int NOT NULL,
  `lev_name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `lev_description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `lev_difficulty` int DEFAULT NULL,
  `lev_ani_id` int DEFAULT NULL,
  `lev_sta_id` int DEFAULT NULL,
  PRIMARY KEY (`lev_id`),
  KEY `lev_ani_id` (`lev_ani_id`),
  KEY `lev_sta_id` (`lev_sta_id`),
  CONSTRAINT `levels_ibfk_1` FOREIGN KEY (`lev_ani_id`) REFERENCES `animal` (`ani_id`),
  CONSTRAINT `levels_ibfk_2` FOREIGN KEY (`lev_sta_id`) REFERENCES `stamp` (`sta_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `levels`
--

LOCK TABLES `levels` WRITE;
/*!40000 ALTER TABLE `levels` DISABLE KEYS */;
INSERT INTO `levels` VALUES (1,'Alfabetizaçao','Vamos conhecer a letra A',0,1,1),(2,'Alfabetizaçao','Vamos conhecer a letra E',0,2,2),(3,'Alfabetizaçao','Vamos conhecer a letra I',0,3,3),(4,'Alfabetizaçao','Vamos conhecer a letra O',0,4,4),(5,'Alfabetizaçao','Vamos conhecer a letra U',0,5,5),(6,'Emoções','Vamos conhecer as emoções',0,6,6);
/*!40000 ALTER TABLE `levels` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `professional`
--

DROP TABLE IF EXISTS `professional`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `professional` (
  `prof_id` int NOT NULL,
  `prof_desc` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `prof_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `prof_email` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `prof_user` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `prof_password` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `prof_profileImage` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `prof_faceId` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  PRIMARY KEY (`prof_id`),
  UNIQUE KEY `prof_user` (`prof_user`),
  CONSTRAINT `professional_chk_1` CHECK ((`prof_desc` in (_utf8mb4'Terapeuta',_utf8mb4'Professor')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `professional`
--

LOCK TABLES `professional` WRITE;
/*!40000 ALTER TABLE `professional` DISABLE KEYS */;
INSERT INTO `professional` VALUES (1,'Professor','Ludmilla','ludmilla@gmail.com','ludmilla.s','12345678','Ludmilla1.png',NULL),(2,'Professor','Gabrielle','gabi@gmail.com','gabi.s','12345678','',NULL),(3,'Professor','Ingrid','ingrid@gmail.com','ingrid.s','12345678',NULL,'[-0.02813422866165638,0.054865457117557526,0.09255996346473694,-0.06221718341112137,-0.07848245650529861,-0.050825849175453186,-0.09523560106754303,-0.08251368999481201,0.1931881457567215,-0.1463456153869629,0.23626333475112915,-0.029702097177505493,-0.21224285662174225,0.01877184771001339,-0.07137551158666611,0.24436233937740326,-0.17758819460868835,-0.12106665223836899,0.003870119573548436,-0.07337701320648193,0.05099921301007271,0.06907717883586884,-0.006213658954948187,0.1009146198630333,-0.09348129481077194,-0.408708781003952,-0.05801806226372719,-0.11094897985458374,-0.016816766932606697,-0.04869765788316727,-0.03624230623245239,0.15281593799591064,-0.10177430510520935,0.05882199853658676,0.09790942072868347,0.09616781026124954,-0.009192847646772861,-0.0768314078450203,0.18580952286720276,0.10763861238956451,-0.17720133066177368,-0.027194947004318237,0.030922671779990196,0.2183098942041397,0.13858729600906372,0.010915699414908886,0.0806194469332695,-0.1433056741952896,0.14723558723926544,-0.24275758862495422,0.006239382084459066,0.16960814595222473,0.09061858803033829,0.07423297315835953,0.08984150737524033,-0.1977495700120926,0.0006966954097151756,0.07129666954278946,-0.2158479243516922,0.06454575806856155,0.0011315853334963322,-0.04999885335564613,-0.046704038977622986,-0.1091807410120964,0.2419542372226715,0.1489114910364151,-0.18072648346424103,-0.07252703607082367,0.2302110642194748,-0.13810427486896515,-0.09013084322214127,-0.027872281149029732,-0.13528066873550415,-0.1967989206314087,-0.22761517763137817,-0.035830918699502945,0.3922311067581177,0.1361842155456543,-0.24309326708316803,0.046713151037693024,-0.03667391091585159,-0.05997977778315544,0.012298671528697014,0.18135826289653778,-0.049182478338479996,0.003913015127182007,-0.007806336507201195,-0.03631415218114853,0.172163724899292,-0.0053469156846404076,0.02790653333067894,0.25984111428260803,-0.07238882035017014,0.11335097998380661,0.016094421967864037,0.03580102324485779,-0.15758050978183746,-0.03347625210881233,-0.13206717371940613,-0.08944299072027206,-0.10970740020275116,-0.07935065776109695,-0.02114269696176052,0.09764984250068665,-0.21728616952896118,0.17098893225193024,-0.03374210000038147,-0.03507698327302933,-0.0019602549728006124,0.11913837492465973,-0.07223617285490036,-0.06738996505737305,0.1460045725107193,-0.19335465133190155,0.18585334718227386,0.1702648550271988,0.06871270388364792,0.19944706559181213,0.05078190937638283,0.11708369851112366,-0.006900451611727476,-0.09812594950199127,-0.16786444187164307,-0.06746270507574081,0.00875173695385456,-0.059633832424879074,-0.06311406940221786,-0.0009387613972648978]'),(4,'Terapeuta','Sara Jessica','ga@ga.com','sara.s','12345678',NULL,NULL),(5,'Professor','cleiaa','cleia@gmail.com','cleiaa.s','12345678',NULL,NULL),(6,'Terapeuta','cleia','cleia@gmail.com','cleia.s','12345678','',NULL),(7,'Professor','alice','alice@gmail.com','alicec','12345678',NULL,NULL),(8,'Professor','Cleia','cleia@gmail.com','cleia.amaral','12345678','Cleia8.jpg',NULL),(9,'Professor','a','a@gmail.com','a','12345678',NULL,NULL);
/*!40000 ALTER TABLE `professional` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `progress`
--

DROP TABLE IF EXISTS `progress`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `progress` (
  `prog_id` int NOT NULL,
  `prog_stu_id` int DEFAULT NULL,
  `prog_lev_id` int DEFAULT NULL,
  `prog_act_id` int DEFAULT NULL,
  `prog_date` date DEFAULT NULL,
  PRIMARY KEY (`prog_id`),
  KEY `prog_stu_id` (`prog_stu_id`),
  KEY `prog_lev_id` (`prog_lev_id`),
  KEY `prog_act_id` (`prog_act_id`),
  CONSTRAINT `progress_ibfk_1` FOREIGN KEY (`prog_stu_id`) REFERENCES `student` (`stu_id`),
  CONSTRAINT `progress_ibfk_2` FOREIGN KEY (`prog_lev_id`) REFERENCES `levels` (`lev_id`),
  CONSTRAINT `progress_ibfk_3` FOREIGN KEY (`prog_act_id`) REFERENCES `activity` (`act_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `progress`
--

LOCK TABLES `progress` WRITE;
/*!40000 ALTER TABLE `progress` DISABLE KEYS */;
INSERT INTO `progress` VALUES (1,1,1,NULL,'2025-06-05'),(2,1,2,NULL,'2025-06-05'),(3,2,1,NULL,'2025-06-05'),(4,2,2,NULL,'2025-06-05'),(5,2,3,NULL,'2025-06-05'),(6,3,1,NULL,'2025-06-05'),(7,4,1,NULL,'2025-06-05'),(8,5,1,NULL,'2025-06-05'),(9,4,2,NULL,'2025-06-05'),(10,1,3,NULL,'2025-06-10'),(11,1,4,NULL,'2025-06-10'),(12,1,5,NULL,'2025-06-10'),(13,2,4,NULL,'2025-06-11'),(14,7,1,NULL,'2025-06-14'),(15,8,1,NULL,'2025-06-16'),(16,2,5,NULL,'2025-06-16'),(17,9,1,NULL,'2025-06-17'),(18,9,2,NULL,'2025-06-17'),(19,10,1,NULL,'2025-06-17'),(20,11,1,NULL,'2025-06-25'),(21,11,2,NULL,'2025-06-25'),(22,11,3,NULL,'2025-06-25'),(23,11,4,NULL,'2025-06-25'),(24,11,5,NULL,'2025-06-25'),(25,11,6,NULL,'2025-06-25'),(26,12,1,NULL,'2025-06-25'),(27,13,1,NULL,'2025-06-25'),(28,13,2,NULL,'2025-06-25'),(29,14,1,NULL,'2025-06-25'),(30,1,6,NULL,'2025-10-17');
/*!40000 ALTER TABLE `progress` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `progress_animal`
--

DROP TABLE IF EXISTS `progress_animal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `progress_animal` (
  `progAni_id` int NOT NULL,
  `progAni_prog_id` int DEFAULT NULL,
  `progAni_ani_id` int DEFAULT NULL,
  `progAni_date` date DEFAULT NULL,
  PRIMARY KEY (`progAni_id`),
  KEY `progAni_prog_id` (`progAni_prog_id`),
  KEY `progAni_ani_id` (`progAni_ani_id`),
  CONSTRAINT `progress_animal_ibfk_1` FOREIGN KEY (`progAni_prog_id`) REFERENCES `progress` (`prog_id`),
  CONSTRAINT `progress_animal_ibfk_2` FOREIGN KEY (`progAni_ani_id`) REFERENCES `animal` (`ani_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `progress_animal`
--

LOCK TABLES `progress_animal` WRITE;
/*!40000 ALTER TABLE `progress_animal` DISABLE KEYS */;
INSERT INTO `progress_animal` VALUES (1,1,1,'2025-06-05'),(2,2,2,'2025-06-05'),(3,3,1,'2025-06-05'),(4,4,2,'2025-06-05'),(5,5,3,'2025-06-05'),(6,6,1,'2025-06-05'),(7,7,1,'2025-06-05'),(8,8,1,'2025-06-05'),(9,9,2,'2025-06-05'),(10,10,3,'2025-06-10'),(11,11,4,'2025-06-10'),(12,12,5,'2025-06-10'),(13,13,4,'2025-06-11'),(14,14,1,'2025-06-14'),(15,15,1,'2025-06-16'),(16,16,5,'2025-06-16'),(17,17,1,'2025-06-17'),(18,18,2,'2025-06-17'),(19,19,1,'2025-06-17'),(20,20,1,'2025-06-25'),(21,21,2,'2025-06-25'),(22,22,3,'2025-06-25'),(23,23,4,'2025-06-25'),(24,24,5,'2025-06-25'),(25,25,6,'2025-06-25'),(26,26,1,'2025-06-25'),(27,27,1,'2025-06-25'),(28,28,2,'2025-06-25'),(29,29,1,'2025-06-25'),(30,30,6,'2025-10-17');
/*!40000 ALTER TABLE `progress_animal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `progress_stamp`
--

DROP TABLE IF EXISTS `progress_stamp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `progress_stamp` (
  `progSta_id` int NOT NULL,
  `progSta_prog_id` int DEFAULT NULL,
  `progSta_sta_id` int DEFAULT NULL,
  `progSta_date` date DEFAULT NULL,
  PRIMARY KEY (`progSta_id`),
  KEY `progSta_prog_id` (`progSta_prog_id`),
  KEY `progSta_sta_id` (`progSta_sta_id`),
  CONSTRAINT `progress_stamp_ibfk_1` FOREIGN KEY (`progSta_prog_id`) REFERENCES `progress` (`prog_id`),
  CONSTRAINT `progress_stamp_ibfk_2` FOREIGN KEY (`progSta_sta_id`) REFERENCES `stamp` (`sta_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `progress_stamp`
--

LOCK TABLES `progress_stamp` WRITE;
/*!40000 ALTER TABLE `progress_stamp` DISABLE KEYS */;
INSERT INTO `progress_stamp` VALUES (1,1,1,'2025-06-05'),(2,2,2,'2025-06-05'),(3,3,1,'2025-06-05'),(4,4,2,'2025-06-05'),(5,5,3,'2025-06-05'),(6,6,1,'2025-06-05'),(7,7,1,'2025-06-05'),(8,8,1,'2025-06-05'),(9,9,2,'2025-06-05'),(10,10,3,'2025-06-10'),(11,11,4,'2025-06-10'),(12,12,5,'2025-06-10'),(13,13,4,'2025-06-11'),(14,14,1,'2025-06-14'),(15,15,1,'2025-06-16'),(16,16,5,'2025-06-16'),(17,17,1,'2025-06-17'),(18,18,2,'2025-06-17'),(19,19,1,'2025-06-17'),(20,20,1,'2025-06-25'),(21,21,2,'2025-06-25'),(22,22,3,'2025-06-25'),(23,23,4,'2025-06-25'),(24,24,5,'2025-06-25'),(25,25,6,'2025-06-25'),(26,26,1,'2025-06-25'),(27,27,1,'2025-06-25'),(28,28,2,'2025-06-25'),(29,29,1,'2025-06-25'),(30,30,6,'2025-10-17');
/*!40000 ALTER TABLE `progress_stamp` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stamp`
--

DROP TABLE IF EXISTS `stamp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stamp` (
  `sta_id` int NOT NULL,
  `sta_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `sta_photo` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  PRIMARY KEY (`sta_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stamp`
--

LOCK TABLES `stamp` WRITE;
/*!40000 ALTER TABLE `stamp` DISABLE KEYS */;
INSERT INTO `stamp` VALUES (1,'beeStamp','beeStamp.png'),(2,'elephantStamp','elephantStamp.png'),(3,'iguanaStamp','iguanaStamp.png'),(4,'onçaStamp','ounceStamp.png'),(5,'ursoStamp','bearStamp.png'),(6,'golfinhoStamp','elephantStamp.jpg');
/*!40000 ALTER TABLE `stamp` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student`
--

DROP TABLE IF EXISTS `student`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `student` (
  `stu_id` int NOT NULL,
  `stu_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `stu_age` int DEFAULT NULL,
  `stu_diagnostic` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `stu_user` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `stu_password` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `stu_prof_id` int DEFAULT NULL,
  `stu_profileImage` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `stu_faceId` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  PRIMARY KEY (`stu_id`),
  UNIQUE KEY `stu_user` (`stu_user`),
  KEY `stu_prof_id` (`stu_prof_id`),
  CONSTRAINT `student_ibfk_1` FOREIGN KEY (`stu_prof_id`) REFERENCES `professional` (`prof_id`),
  CONSTRAINT `student_chk_1` CHECK ((`stu_diagnostic` in (_utf8mb4'TDAH',_utf8mb4'Dislexia',_utf8mb4'TEA',_utf8mb4'Outro')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student`
--

LOCK TABLES `student` WRITE;
/*!40000 ALTER TABLE `student` DISABLE KEYS */;
INSERT INTO `student` VALUES (1,'gabrielle',5,'Dislexia','gabiopires','12345678',2,'','[-0.09607391804456711,0.1242167130112648,0.09123921394348145,-0.015258164145052433,-0.08041843771934509,-0.039414018392562866,-0.037730250507593155,-0.19947345554828644,0.3048456609249115,-0.10327734053134918,0.18682581186294556,0.05456142872571945,-0.2757260799407959,0.0968874990940094,-0.026217706501483917,0.18778495490550995,-0.10863686352968216,-0.1555825024843216,-0.04089367389678955,-0.03226423263549805,-0.0006141802296042442,-0.04538257420063019,0.074471615254879,0.1144530177116394,-0.179671511054039,-0.28937479853630066,-0.14534999430179596,-0.14197298884391785,-0.07255379110574722,0.010391436517238617,0.013315456919372082,0.01625172793865204,-0.14210645854473114,0.014328527264297009,0.04550767317414284,0.08309348672628403,-0.10939375311136246,-0.15556775033473969,0.2718382477760315,0.04739564284682274,-0.2550932466983795,-0.08738216012716293,-0.0016319826245307922,0.23135250806808472,0.16801725327968597,-0.029393624514341354,0.12118489295244217,-0.1104426458477974,0.1443404108285904,-0.27445659041404724,0.06500274688005447,0.16545601189136505,0.07942259311676025,0.06960737705230713,0.14833059906959534,-0.15273842215538025,0.07490836083889008,0.12215476483106613,-0.15699824690818787,0.041863929480314255,0.12592317163944244,-0.03377576172351837,-0.03479016199707985,-0.0727066844701767,0.2645547091960907,0.2066049724817276,-0.14798350632190704,-0.06105417385697365,0.19220995903015137,-0.1685757339000702,-0.09170293062925339,0.07682929933071136,-0.1827634871006012,-0.2774263918399811,-0.2837030291557312,-0.02957276813685894,0.49160170555114746,0.21880684792995453,-0.16494110226631165,0.020079102367162704,-0.062074460089206696,0.036738134920597076,0.050674550235271454,0.1744774729013443,-0.036749258637428284,0.038596540689468384,-0.05869113653898239,-0.026066584512591362,0.2666604220867157,-0.028031185269355774,-0.028813958168029785,0.2772665321826935,-0.019299432635307312,0.011968822218477726,-0.026881419122219086,0.020229309797286987,-0.06311781704425812,-0.06321771442890167,-0.12268932163715363,-0.05131830275058746,-0.012909936718642712,0.04977457597851753,0.011967955157160759,0.08448529988527298,-0.2521838843822479,0.11294052004814148,-0.008579305373132229,-0.018904682248830795,-0.017898688092827797,0.04120689630508423,-0.13399222493171692,-0.034196097403764725,0.17869609594345093,-0.25202277302742004,0.1627194881439209,0.12857724726200104,-0.055457960814237595,0.09025521576404572,0.022078117355704308,0.08070173114538193,-0.012074905447661877,-0.05361998826265335,-0.14964638650417328,-0.072616346180439,0.04762036353349686,-0.031698163598775864,0.0382881760597229,0.0043712337501347065]'),(2,'henrique',10,'TDAH','henrique.s','12345678',1,'',NULL),(3,'sara',1,'TEA','sara.s','12345678',NULL,NULL,NULL),(4,'gabriel',5,'TEA','gabriel.s','12345678',NULL,NULL,NULL),(5,'joão',6,'TEA','joao.s','12345678',1,NULL,NULL),(6,'alo',10,'TDAH','ss',NULL,2,NULL,NULL),(7,'Biatriz',10,'TDAH','bia.s','12345678',1,NULL,NULL),(8,'alice',10,'Outro','alice.s','12345678',NULL,NULL,NULL),(9,'lucas',10,'Outro','lucas.s','12345678lucas',6,'',NULL),(10,'Diogo',12,'Outro','diogo.s','12345678',6,NULL,NULL),(11,'alice',10,'Dislexia','alice','12345678',NULL,NULL,NULL),(12,'Luiz',10,'Outro','luiz','12345678l',NULL,NULL,NULL),(13,'gustavo',12,'Outro','gustavo','12345678',8,'gustavo13.jpg',NULL),(14,'cristian',12,'Outro','cristian','12345678',8,NULL,NULL);
/*!40000 ALTER TABLE `student` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-16 12:56:52
