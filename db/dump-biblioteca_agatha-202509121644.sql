-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: biblioteca_agatha
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `genere`
--

DROP TABLE IF EXISTS `genere`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `genere` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `nome` (`nome`),
  UNIQUE KEY `uk_genere_nome` (`nome`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `genere`
--

LOCK TABLES `genere` WRITE;
/*!40000 ALTER TABLE `genere` DISABLE KEYS */;
INSERT INTO `genere` VALUES (3,'Algoritmi'),(1,'Narrativa storica'),(4,'Realismo magico'),(2,'Sviluppo software');
/*!40000 ALTER TABLE `genere` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `libro`
--

DROP TABLE IF EXISTS `libro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `libro` (
  `libro_id` int unsigned NOT NULL AUTO_INCREMENT,
  `titolo` varchar(200) NOT NULL,
  `autore` varchar(150) NOT NULL,
  `isbn` varchar(50) DEFAULT NULL,
  `data_pubblicazione` date DEFAULT NULL,
  `editoriale` varchar(200) DEFAULT NULL,
  `edizione` int DEFAULT NULL,
  `lingua` varchar(30) DEFAULT NULL,
  `descrizione` text,
  `cover_url` text,
  `genere_id` int unsigned DEFAULT NULL,
  PRIMARY KEY (`libro_id`),
  UNIQUE KEY `isbn` (`isbn`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `libro`
--

LOCK TABLES `libro` WRITE;
/*!40000 ALTER TABLE `libro` DISABLE KEYS */;
INSERT INTO `libro` VALUES (1,'I promessi sposi','Alessandro Manzoni','9788807900257','1842-01-01','Treves',1,'it','Romanzo storico italiano.','https://covers.openlibrary.org/b/isbn/9788807900257-L.jpg',1),(2,'Il nome della rosa','Umberto Eco','9788845292613','1980-01-01','Bompiani',1,'it','Giallo storico ambientato in un monastero.','https://covers.openlibrary.org/b/isbn/9788845292613-L.jpg',1),(3,'War and Peace','Leo Tolstoy','9780140447934','1869-01-01','Penguin',1,'en','Clásico de la narrativa histórica rusa.','https://covers.openlibrary.org/b/isbn/9780140447934-L.jpg',1),(4,'The Pillars of the Earth','Ken Follett','9780451166890','1989-01-01','New American Library',1,'en','Catedral, intrigas y Edad Media.','',1),(5,'I Malavoglia','Giovanni Verga','9788807902459','1881-01-01','Einaudi',1,'it','Clásico del verismo italiano.','https://covers.openlibrary.org/b/isbn/9788807902459-L.jpg',1),(6,'Clean Code','Robert C. Martin','9780132350884','2008-08-01','Prentice Hall',1,'en','Principios y buenas prácticas.','https://covers.openlibrary.org/b/isbn/9780132350884-L.jpg',2),(7,'Effective Java','Joshua Bloch','9780134685991','2018-01-06','Addison-Wesley',3,'en','Mejores prácticas en Java.','https://covers.openlibrary.org/b/isbn/9780134685991-L.jpg',2),(8,'Design Patterns','Erich Gamma et al.','9780201633610','1994-10-21','Addison-Wesley',1,'en','Patrones de diseño GoF.','https://covers.openlibrary.org/b/isbn/9780201633610-L.jpg',2),(9,'Refactoring','Martin Fowler','9780134757599','2018-11-19','Addison-Wesley',2,'en','Mejorar el diseño del código existente.','https://covers.openlibrary.org/b/isbn/9780134757599-L.jpg',2),(10,'Introduction to Algorithms','Cormen, Leiserson, Rivest, Stein','9780262033848','2009-07-31','MIT Press',3,'en','CLRS: referencia clásica.','https://covers.openlibrary.org/b/isbn/9780262033848-L.jpg',3),(11,'Algorithms','Robert Sedgewick, Kevin Wayne','9780321573513','2011-03-19','Addison-Wesley',4,'en','Algoritmos modernos con Java.','https://covers.openlibrary.org/b/isbn/9780321573513-L.jpg',3),(12,'The Algorithm Design Manual','Steven S. Skiena','9781849967204','2008-01-01','Springer',2,'en','Guía práctica de diseño de algoritmos.','',3),(13,'Cien años de soledad','Gabriel García Márquez','9780307474728','1967-05-30','Sudamericana',1,'es','Obra cumbre del realismo mágico.','https://covers.openlibrary.org/b/isbn/9780307474728-L.jpg',4),(14,'El amor en los tiempos del cólera','Gabriel García Márquez','9780307389732','1985-03-05','Oveja Negra',1,'es','Historia de amor inolvidable.','https://covers.openlibrary.org/b/isbn/9780307389732-L.jpg',4),(15,'La casa de los espíritus','Isabel Allende','9788408197413','1982-01-01','Plaza & Janés',1,'es','Saga familiar con toques mágicos.','https://covers.openlibrary.org/b/isbn/9788408197413-L.jpg',4);
/*!40000 ALTER TABLE `libro` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'biblioteca_agatha'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-12 16:44:35
