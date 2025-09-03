-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: imobiliaria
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
-- Table structure for table `apartamento`
--

DROP TABLE IF EXISTS `apartamento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `apartamento` (
  `numero` varchar(5) NOT NULL,
  `tipo` varchar(20) DEFAULT NULL,
  `codigo_cond` int(5) DEFAULT NULL,
  `valor` double(10,2) DEFAULT 0.00,
  PRIMARY KEY (`numero`),
  KEY `fk_ap_cond` (`codigo_cond`),
  CONSTRAINT `fk_ap_cond` FOREIGN KEY (`codigo_cond`) REFERENCES `condominio` (`codigo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `apartamento`
--

LOCK TABLES `apartamento` WRITE;
/*!40000 ALTER TABLE `apartamento` DISABLE KEYS */;
INSERT INTO `apartamento` VALUES ('A101','Padrão',1,110000.00),('A201','Padrão',1,126500.00),('A301','Padrão',1,137500.00),('A401','Padrão',1,148500.00),('A501','Cobertura',1,165000.00),('A701','Cobertura',1,250000.00),('B101','Padrão',2,200000.00),('B201','Padrão',2,215000.00),('B301','Padrão',2,225000.00),('B401','Padrão',2,115150.00),('B501','Cobertura',2,250000.00);
/*!40000 ALTER TABLE `apartamento` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `imobiliaria`.`apartamento_AFTER_INSERT` 
AFTER INSERT ON `apartamento` FOR EACH ROW
BEGIN
if new.tipo = 'Cobertura' THEN insert into 
garagem (numero_ap, tipo)
values (new.numero,'Coberta');
END if;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `condominio`
--

DROP TABLE IF EXISTS `condominio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `condominio` (
  `codigo` int(5) NOT NULL AUTO_INCREMENT,
  `nome` varchar(50) DEFAULT NULL,
  `endereco` varchar(80) DEFAULT NULL,
  `matricula_sind` int(3) DEFAULT NULL,
  PRIMARY KEY (`codigo`),
  KEY `fx_cond_sindico` (`matricula_sind`),
  CONSTRAINT `fx_cond_sindico` FOREIGN KEY (`matricula_sind`) REFERENCES `sindico` (`matricula`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `condominio`
--

LOCK TABLES `condominio` WRITE;
/*!40000 ALTER TABLE `condominio` DISABLE KEYS */;
INSERT INTO `condominio` VALUES (1,'Condomínio São Paulo','Alameda Getúlio Vargas, número 897, Centro, São Paulo',1),(2,'Condomínio Brasil','Avenida General Gusmão, número 453, Penha, São Paulo',2);
/*!40000 ALTER TABLE `condominio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary table structure for view `contato_sindico_vw`
--

DROP TABLE IF EXISTS `contato_sindico_vw`;
/*!50001 DROP VIEW IF EXISTS `contato_sindico_vw`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `contato_sindico_vw` AS SELECT
 1 AS `nome_sind`,
  1 AS `telefone_sind` */;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `garagem`
--

DROP TABLE IF EXISTS `garagem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `garagem` (
  `numero` int(3) NOT NULL AUTO_INCREMENT,
  `tipo` varchar(20) DEFAULT NULL,
  `numero_ap` varchar(5) DEFAULT NULL,
  PRIMARY KEY (`numero`),
  KEY `fk_gar_apartamento` (`numero_ap`),
  CONSTRAINT `fk_gar_apartamento` FOREIGN KEY (`numero_ap`) REFERENCES `apartamento` (`numero`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `garagem`
--

LOCK TABLES `garagem` WRITE;
/*!40000 ALTER TABLE `garagem` DISABLE KEYS */;
INSERT INTO `garagem` VALUES (2,'Padrão','A201'),(3,'Padrão','A301'),(4,'Padrão','A401'),(5,'Coberta','A501'),(6,'Padrão','B101'),(7,'Padrão','B101'),(8,'Padrão','B201'),(9,'Padrão','B201'),(10,'Padrão','B301'),(11,'Padrão','B301'),(16,'Coberta',NULL);
/*!40000 ALTER TABLE `garagem` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `imobiliaria`.`garagem_AFTER_DELETE` 
AFTER DELETE ON `garagem` FOR EACH ROW
BEGIN
UPDATE apartamento
    SET valor = valor * 0.7
    WHERE numero = garagem.numero_ap;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `morador`
--

DROP TABLE IF EXISTS `morador`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `morador` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `numero_ap` varchar(5) NOT NULL,
  `nome_ap` varchar(80) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_morador_ap` (`numero_ap`),
  CONSTRAINT `fk_morador_ap` FOREIGN KEY (`numero_ap`) REFERENCES `apartamento` (`numero`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `morador`
--

LOCK TABLES `morador` WRITE;
/*!40000 ALTER TABLE `morador` DISABLE KEYS */;
INSERT INTO `morador` VALUES (1,'a101','Carlos Eduardo'),(2,'a101','Maria Luiza'),(3,'a201','Pedro Castro'),(4,'b101','Benedito Goes'),(5,'b101','Joana Melo');
/*!40000 ALTER TABLE `morador` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proprietario`
--

DROP TABLE IF EXISTS `proprietario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `proprietario` (
  `rg` varchar(15) NOT NULL,
  `nome` varchar(80) DEFAULT NULL,
  `telefone` varchar(15) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`rg`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proprietario`
--

LOCK TABLES `proprietario` WRITE;
/*!40000 ALTER TABLE `proprietario` DISABLE KEYS */;
INSERT INTO `proprietario` VALUES ('12345678-0','Carlos Eduardo','(11) 3256-7890','carloseduardoead@email.com.br'),('32145678-4','Oswaldo Lima','(11) 2314-9876','oswaldolimaead@email.com.br'),('32156788-0','Pedro Castro','(11) 3452-8743','pedroead@email.com.br'),('46536267-3','Maria Luiza','(11) 2345-1627','marialuizaead@email.com.br'),('54367281-2','Joana Darc','(11) 4563-2315','joanadarcead@email.com.br'),('74853928-2','Benedito Goes','(11) 3427-4132','beneditogoesead@email.com.br'),('76534126-4','Matheus Henrique','(11) 2234-1123','matheushenriqueead@email.com.br'),('98635314-5','Augusto Silva','(11) 4122-2134','augustosilvaead@email.com.br'),('99987271-1','Marcos Vinicius','(11) 2124-2427','marcosviniciusead@email.com.br');
/*!40000 ALTER TABLE `proprietario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proprietario_apartamento`
--

DROP TABLE IF EXISTS `proprietario_apartamento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `proprietario_apartamento` (
  `prop_ap_id` int(3) NOT NULL AUTO_INCREMENT,
  `numero_ap` varchar(5) DEFAULT NULL,
  `rg_prop` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`prop_ap_id`),
  KEY `fk_pa_apartamento` (`numero_ap`),
  KEY `fk_pa_proprietario` (`rg_prop`),
  CONSTRAINT `fk_pa_apartamento` FOREIGN KEY (`numero_ap`) REFERENCES `apartamento` (`numero`),
  CONSTRAINT `fk_pa_proprietario` FOREIGN KEY (`rg_prop`) REFERENCES `proprietario` (`rg`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proprietario_apartamento`
--

LOCK TABLES `proprietario_apartamento` WRITE;
/*!40000 ALTER TABLE `proprietario_apartamento` DISABLE KEYS */;
INSERT INTO `proprietario_apartamento` VALUES (1,'A101','76534126-4'),(2,'A201','32145678-4'),(3,'A301','32156788-0'),(4,'A401','46536267-3'),(5,'A501','54367281-2'),(6,'B101','76534126-4'),(7,'B201','76534126-4'),(8,'B301','98635314-5'),(9,'B401','99987271-1'),(10,'B501','99987271-1');
/*!40000 ALTER TABLE `proprietario_apartamento` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sindico`
--

DROP TABLE IF EXISTS `sindico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sindico` (
  `matricula` int(3) NOT NULL AUTO_INCREMENT,
  `nome` varchar(80) DEFAULT NULL,
  `endereco` varchar(80) DEFAULT NULL,
  `telefone` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`matricula`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sindico`
--

LOCK TABLES `sindico` WRITE;
/*!40000 ALTER TABLE `sindico` DISABLE KEYS */;
INSERT INTO `sindico` VALUES (1,'Antonio Carlos','Avenida Santos Dumont, número 789, Califórnia, São Paulo','(11) 3456-6787'),(2,'Sidnei Delgado','Alameda XV de Novembro, número 123, Jockey Club, São Paulo','(11) 3452-4562');
/*!40000 ALTER TABLE `sindico` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary table structure for view `total_aptos_vw`
--

DROP TABLE IF EXISTS `total_aptos_vw`;
/*!50001 DROP VIEW IF EXISTS `total_aptos_vw`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `total_aptos_vw` AS SELECT
 1 AS `condominio`,
  1 AS `total_aptos` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vw_unidades_moradores`
--

DROP TABLE IF EXISTS `vw_unidades_moradores`;
/*!50001 DROP VIEW IF EXISTS `vw_unidades_moradores`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `vw_unidades_moradores` AS SELECT
 1 AS `numero_apartamento`,
  1 AS `nome_condominio`,
  1 AS `qtde_moradores` */;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `contato_sindico_vw`
--

/*!50001 DROP VIEW IF EXISTS `contato_sindico_vw`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `contato_sindico_vw` AS select `sindico`.`nome` AS `nome_sind`,`sindico`.`telefone` AS `telefone_sind` from `sindico` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `total_aptos_vw`
--

/*!50001 DROP VIEW IF EXISTS `total_aptos_vw`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `total_aptos_vw` AS select `apartamento`.`codigo_cond` AS `condominio`,count(0) AS `total_aptos` from `apartamento` group by `apartamento`.`codigo_cond` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_unidades_moradores`
--

/*!50001 DROP VIEW IF EXISTS `vw_unidades_moradores`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_general_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_unidades_moradores` AS select `a`.`numero` AS `numero_apartamento`,`c`.`nome` AS `nome_condominio`,coalesce(count(`m`.`id`),0) AS `qtde_moradores` from ((`apartamento` `a` join `condominio` `c` on(`c`.`codigo` = `a`.`codigo_cond`)) left join `morador` `m` on(`m`.`numero_ap` = `a`.`numero`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-02 22:06:42
