-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: test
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
-- Table structure for table `app_version`
--

DROP TABLE IF EXISTS `app_version`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `app_version` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `version_code` int(11) NOT NULL,
  `version_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `active` tinyint(1) NOT NULL,
  `created_at` bigint(20) NOT NULL,
  `last_update` bigint(20) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=ucs2 COLLATE=ucs2_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_version`
--

LOCK TABLES `app_version` WRITE;
/*!40000 ALTER TABLE `app_version` DISABLE KEYS */;
INSERT INTO `app_version` VALUES (1,1,'1',1,1484386275760,1485795959275),(2,2,'2',1,1485795799112,1485795799112);
/*!40000 ALTER TABLE `app_version` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `category` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `icon` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `draft` tinyint(1) NOT NULL,
  `brief` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `color` varchar(7) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `priority` int(11) NOT NULL DEFAULT 0,
  `created_at` bigint(20) NOT NULL,
  `last_update` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=ucs2 COLLATE=ucs2_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category`
--

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
INSERT INTO `category` VALUES (3,'Service and Food','Service & Food.png',0,'Tickets and services, airlines, food and drinks.','#ff6f52',7,1485609656784,1485623552964),(4,'Sports and Hobby','Sports & Hobby.png',0,'Sports and outdoor, hobby, books, automotive.','#8ddd6f',6,1485609722495,1485623540625);
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `config`
--

DROP TABLE IF EXISTS `config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `config` (
  `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `grouping` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=ucs2 COLLATE=ucs2_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `config`
--

LOCK TABLES `config` WRITE;
/*!40000 ALTER TABLE `config` DISABLE KEYS */;
INSERT INTO `config` VALUES ('EMAIL_ORDER','EMAIL','{\"bcc_receiver\":[\"your-admin1@mail.com\",\"your-admin2@mail.com\"],\"notif_order\":true,\"notif_order_process\":true,\"reply_to\":\"markeet@mail.com\"}'),('EMAIL_SMTP','EMAIL','{\"email\":\"markeet@mail.com\",\"password\":\"YourPassword\",\"host\":\"mail.your-domain.com\",\"port\":\"111\"}'),('EMAIL_TEXT','EMAIL','{\"subject_email_new_order\":\"Market New Order\",\"title_report_new_order\":\"Market New Order\",\"subject_email_order_processed\":\"Order PROCESSED\",\"title_report_order_processed\":\"Order Status Change to PROCESSED\",\"subject_email_order_updated\":\"Order Data Updated\",\"title_report_order_updated\":\"Order Data Updated\"}'),('GENERAL','GENERAL','{\"currency\":\"INR\",\"tax\":11,\"featured_news\":5}'),('NOTIF_KEY','NOTIF','{\"fcm_key\":\"XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX\",\"one_signal_appid\":\"XXXXXXXXXXXXXXXXXXXXXXX\",\"one_signal_rest_key\":\"XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX\"}'),('NOTIF_TITLE','NOTIF','{\"new_product\":\"New Product\",\"update_product\":\"Update Product\"}'),('PAYMENT_BANK','PAYMENT','{\"active\":true,\"instruction\":\"<div><b>INSTRUCTION :&nbsp;</b></div><ol><li>Pay an amount of <b>[@amount]</b> to one of our bank numbers, the difference in the amount will cause the order become fail or delay payment confirmation..</li><li>Write the order code <b>[@code]</b> on the pay reference.</li><li>Confirmation by send your&nbsp;<span style=\\\"\\\\&quot;color:\\\" rgb(77,=\\\"\\\" 81,=\\\"\\\" 86);=\\\"\\\" font-family:=\\\"\\\" arial,=\\\"\\\" sans-serif;\\\\\\\"=\\\"\\\">Payment Slip</span>&nbsp;to WhatsApp number&nbsp;<b>0872-73820-8473</b>&nbsp;or email <b>markeet.dream.space@gmail.com</b>.</li><li>Your order will be processed and ship immediately.</li></ol><b>BANK ACCOUNT :</b><br><ul><li>BANK XXX : <b>179216-23671-2367</b> name Markeet Admin</li><li>BANK YYY : <b>179216-23671-2367</b> name Markeet Admin</li></ul>\"}'),('PAYMENT_MIDTRANS','PAYMENT','{\"active\":true,\"client_key\":\"YouMidtransCLientKey\",\"server_key\":\"YourMidtransServerKey\",\"mode\":\"SANDBOX\"}'),('PAYMENT_PAYPAL','PAYMENT','{\"active\":true,\"client_id\":\"YourPaypalClientId\",\"secret\":\"YourPaypalSecretId\",\"mode\":\"SANDBOX\"}'),('PAYMENT_RAZORPAY','PAYMENT','{\"active\":true,\"key_id\":\"YourRazorPayKeyId\",\"key_secret\":\"YourRazorPaySecretId\"}');
/*!40000 ALTER TABLE `config` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `currency`
--

DROP TABLE IF EXISTS `currency`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `currency` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `code` varchar(3) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `paypal` tinyint(1) NOT NULL,
  `razorpay` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=165 DEFAULT CHARSET=ucs2 COLLATE=ucs2_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `currency`
--

LOCK TABLES `currency` WRITE;
/*!40000 ALTER TABLE `currency` DISABLE KEYS */;
INSERT INTO `currency` VALUES (1,'AFA','Afghanistan afghani',0,0),(2,'ALL','Albanian lek',0,1),(3,'DZD','Algerian dinar',0,1),(4,'AOR','Angolan kwanza reajustado',0,0),(5,'ARS','Argentine peso',0,1),(6,'AMD','Armenian dram',0,1),(7,'AWG','Aruban guilder',0,1),(8,'AUD','Australian dollar',1,1),(9,'AZN','Azerbaijanian new manat',0,0),(10,'BSD','Bahamian dollar',0,1),(11,'BHD','Bahraini dinar',0,0),(12,'BDT','Bangladeshi taka',0,1),(13,'BBD','Barbados dollar',0,1),(14,'BYN','Belarusian ruble',0,0),(15,'BZD','Belize dollar',0,1),(16,'BMD','Bermudian dollar',0,1),(17,'BTN','Bhutan ngultrum',0,0),(18,'BOB','Bolivian boliviano',0,1),(19,'BWP','Botswana pula',0,1),(20,'BRL','Brazilian real',1,0),(21,'GBP','British pound',1,1),(22,'BND','Brunei dollar',0,1),(23,'BGN','Bulgarian lev',0,0),(24,'BIF','Burundi franc',0,0),(25,'KHR','Cambodian riel',0,1),(26,'CAD','Canadian dollar',1,1),(27,'CVE','Cape Verde escudo',0,0),(28,'KYD','Cayman Islands dollar',0,1),(29,'XOF','CFA franc BCEAO',0,0),(30,'XAF','CFA franc BEAC',0,0),(31,'XPF','CFP franc',0,0),(32,'CLP','Chilean peso',0,0),(33,'CNY','Chinese yuan renminbi',1,1),(34,'COP','Colombian peso',0,1),(35,'KMF','Comoros franc',0,0),(36,'CDF','Congolese franc',0,0),(37,'CRC','Costa Rican colon',0,1),(38,'HRK','Croatian kuna',0,1),(39,'CUP','Cuban peso',0,1),(40,'CZK','Czech koruna',1,1),(41,'DKK','Danish krone',1,1),(42,'DJF','Djibouti franc',0,0),(43,'DOP','Dominican peso',0,1),(44,'XCD','East Caribbean dollar',0,0),(45,'EGP','Egyptian pound',0,1),(46,'SVC','El Salvador colon',0,1),(47,'ERN','Eritrean nakfa',0,0),(48,'EEK','Estonian kroon',0,0),(49,'ETB','Ethiopian birr',0,1),(50,'EUR','EU euro',1,1),(51,'FKP','Falkland Islands pound',0,0),(52,'FJD','Fiji dollar',0,1),(53,'GMD','Gambian dalasi',0,1),(54,'GEL','Georgian lari',0,0),(55,'GHS','Ghanaian new cedi',0,0),(56,'GIP','Gibraltar pound',0,1),(57,'XAU','Gold (ounce)',0,0),(58,'XFO','Gold franc',0,0),(59,'GTQ','Guatemalan quetzal',0,1),(60,'GNF','Guinean franc',0,0),(61,'GYD','Guyana dollar',0,1),(62,'HTG','Haitian gourde',0,1),(63,'HNL','Honduran lempira',0,1),(64,'HKD','Hong Kong SAR dollar',1,1),(65,'HUF','Hungarian forint',1,1),(66,'ISK','Icelandic krona',0,0),(67,'XDR','IMF special drawing right',0,0),(68,'INR','Indian rupee',1,1),(69,'IDR','Indonesian rupiah',0,1),(70,'IRR','Iranian rial',0,0),(71,'IQD','Iraqi dinar',0,0),(72,'ILS','Israeli new shekel',1,1),(73,'JMD','Jamaican dollar',0,1),(74,'JPY','Japanese yen',1,0),(75,'JOD','Jordanian dinar',0,0),(76,'KZT','Kazakh tenge',0,1),(77,'KES','Kenyan shilling',0,1),(78,'KWD','Kuwaiti dinar',0,0),(79,'KGS','Kyrgyz som',0,1),(80,'LAK','Lao kip',0,1),(81,'LVL','Latvian lats',0,0),(82,'LBP','Lebanese pound',0,1),(83,'LSL','Lesotho loti',0,1),(84,'LRD','Liberian dollar',0,1),(85,'LYD','Libyan dinar',0,0),(86,'LTL','Lithuanian litas',0,0),(87,'MOP','Macao SAR pataca',0,1),(88,'MKD','Macedonian denar',0,1),(89,'MGA','Malagasy ariary',0,0),(90,'MWK','Malawi kwacha',0,1),(91,'MYR','Malaysian ringgit',1,1),(92,'MVR','Maldivian rufiyaa',0,1),(93,'MRO','Mauritanian ouguiya',0,0),(94,'MUR','Mauritius rupee',0,1),(95,'MXN','Mexican peso',1,1),(96,'MDL','Moldovan leu',0,1),(97,'MNT','Mongolian tugrik',0,1),(98,'MAD','Moroccan dirham',0,1),(99,'MZN','Mozambique new metical',0,0),(100,'MMK','Myanmar kyat',0,1),(101,'NAD','Namibian dollar',0,0),(102,'NPR','Nepalese rupee',0,1),(103,'ANG','Netherlands Antillian guilder',0,0),(104,'NZD','New Zealand dollar',1,1),(105,'NIO','Nicaraguan cordoba oro',0,1),(106,'NGN','Nigerian naira',0,0),(107,'KPW','North Korean won',0,0),(108,'NOK','Norwegian krone',1,1),(109,'OMR','Omani rial',0,0),(110,'PKR','Pakistani rupee',0,1),(111,'XPD','Palladium (ounce)',0,0),(112,'PAB','Panamanian balboa',0,0),(113,'PGK','Papua New Guinea kina',0,1),(114,'PYG','Paraguayan guarani',0,0),(115,'PEN','Peruvian nuevo sol',0,1),(116,'PHP','Philippine peso',1,1),(117,'XPT','Platinum (ounce)',0,0),(118,'PLN','Polish zloty',1,0),(119,'QAR','Qatari rial',0,1),(120,'RON','Romanian new leu',0,0),(121,'RUB','Russian ruble',1,1),(122,'RWF','Rwandan franc',0,0),(123,'SHP','Saint Helena pound',0,0),(124,'WST','Samoan tala',0,0),(125,'STD','Sao Tome and Principe dobra',0,0),(126,'SAR','Saudi riyal',0,1),(127,'RSD','Serbian dinar',0,0),(128,'SCR','Seychelles rupee',0,1),(129,'SLL','Sierra Leone leone',0,1),(130,'XAG','Silver (ounce)',0,0),(131,'SGD','Singapore dollar',1,1),(132,'SBD','Solomon Islands dollar',0,0),(133,'SOS','Somali shilling',0,1),(134,'ZAR','South African rand',0,1),(135,'KRW','South Korean won',0,0),(136,'LKR','Sri Lanka rupee',0,1),(137,'SDG','Sudanese pound',0,0),(138,'SRD','Suriname dollar',0,0),(139,'SZL','Swaziland lilangeni',0,1),(140,'SEK','Swedish krona',1,1),(141,'CHF','Swiss franc',1,1),(142,'SYP','Syrian pound',0,0),(143,'TWD','Taiwan New dollar',1,0),(144,'TJS','Tajik somoni',0,0),(145,'TZS','Tanzanian shilling',0,1),(146,'THB','Thai baht',1,1),(147,'TOP','Tongan paanga',0,0),(148,'TTD','Trinidad and Tobago dollar',0,1),(149,'TND','Tunisian dinar',0,0),(150,'TRY','Turkish lira',0,0),(151,'TMT','Turkmen new manat',0,0),(152,'AED','UAE dirham',0,0),(153,'UGX','Uganda new shilling',0,0),(154,'XFU','UIC franc',0,0),(155,'UAH','Ukrainian hryvnia',0,0),(156,'UYU','Uruguayan peso uruguayo',0,1),(157,'IND','US dollar',1,1),(158,'UZS','Uzbekistani sum',0,1),(159,'VUV','Vanuatu vatu',0,0),(160,'VEF','Venezuelan bolivar fuerte',0,0),(161,'VND','Vietnamese dong',0,0),(162,'YER','Yemeni rial',0,1),(163,'ZMK','Zambian kwacha',0,0),(164,'ZWL','Zimbabwe dollar',0,0);
/*!40000 ALTER TABLE `currency` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dashboard`
--

DROP TABLE IF EXISTS `dashboard`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dashboard` (
  `code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `grouping` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=ucs2 COLLATE=ucs2_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dashboard`
--

LOCK TABLES `dashboard` WRITE;
/*!40000 ALTER TABLE `dashboard` DISABLE KEYS */;
INSERT INTO `dashboard` VALUES ('app_version_active','app_version','2'),('app_version_inactive','app_version','0'),('category_draft','category','0'),('category_published','category','2'),('news_info_draft','news_info','0'),('news_info_featured','news_info','2'),('news_info_published','news_info','3'),('notification_user','notification','1'),('payment_denied','payment','0'),('payment_expired','payment','0'),('payment_paid','payment','0'),('payment_pending','payment','0'),('payment_refund','payment','0'),('payment_waiting','payment','0'),('product_draft','product','0'),('product_order_processed','product_order','0'),('product_order_total_order','product_order','0'),('product_order_waiting','product_order','0'),('product_out_of_stock','product','7'),('product_published','product','24'),('product_ready_stock','product','17'),('product_suspend','product','0'),('setting_currency','setting','INR'),('setting_tax','setting','11'),('update','update','2026-12-18 01:44:08');
/*!40000 ALTER TABLE `dashboard` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fcm`
--

DROP TABLE IF EXISTS `fcm`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fcm` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `device` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `os_version` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `app_version` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `serial` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `regid` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` bigint(20) NOT NULL,
  `last_update` bigint(20) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=ucs2 COLLATE=ucs2_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fcm`
--

LOCK TABLES `fcm` WRITE;
/*!40000 ALTER TABLE `fcm` DISABLE KEYS */;
INSERT INTO `fcm` VALUES (4,'Device Name','6.0.1','1.0','GGC00C0888E426A','APA91bEj7qmlVePXUpG4UjKOtyqG5x9hpeZ4tMhPDsJgDRWL76psPGtckLK3uMtmpLFj3RSFfgaVoBMCKhg5iR8RnPZPjeuml8Llgkc',0,0);
/*!40000 ALTER TABLE `fcm` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `news_info`
--

DROP TABLE IF EXISTS `news_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `news_info` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `brief_content` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `full_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `image` varchar(110) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `draft` tinyint(1) NOT NULL,
  `status` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` bigint(20) NOT NULL,
  `last_update` bigint(20) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=ucs2 COLLATE=ucs2_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `news_info`
--

LOCK TABLES `news_info` WRITE;
/*!40000 ALTER TABLE `news_info` DISABLE KEYS */;
INSERT INTO `news_info` VALUES (1,'Available Best Interior Stuff, Browse and Discover Now for Your Room.','Quisque efficitur diam sit amet quam porttitor, at dictum arcu viverra. Vivamus dapibus ante nunc, non malesuada enim gravida in.','<div>Aliquam sed lorem quis urna eleifend aliquam ac ut urna. Sed tempus nisl tellus, vel tempor velit rutrum ac. Ut facilisis eget augue quis pulvinar. Nam a felis eu tortor convallis dapibus efficitur vel turpis. Etiam hendrerit pulvinar leo ac venenatis. Donec non felis et massa semper convallis nec id augue. Proin sit amet mollis nisl. Sed vestibulum auctor imperdiet. Nam ut enim non lacus blandit rhoncus non at turpis. Donec vel arcu malesuada, vulputate dui a, varius leo. Proin volutpat libero ultricies est auctor, eget facilisis ligula accumsan. Sed quis sapien hendrerit, luctus augue nec, aliquam urna. Mauris vestibulum convallis malesuada. Sed et ex cursus, fringilla tellus ac, maximus ipsum.</div><div><br></div><div>Sed viverra arcu in neque pulvinar dignissim. Nunc euismod aliquam magna, non efficitur lectus vehicula quis. Suspendisse vitae consequat arcu, eget malesuada dui. Interdum et malesuada fames ac ante ipsum primis in faucibus. Donec quis imperdiet libero. Donec imperdiet quis lectus vitae dignissim. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Nam pulvinar pretium ipsum, et faucibus libero aliquet et. Quisque efficitur diam sit amet quam porttitor, at dictum arcu viverra. Vivamus dapibus ante nunc, non malesuada enim gravida in. Cras bibendum eros vitae lacus efficitur, vel pretium est rutrum.</div><div><br></div><div>Praesent id efficitur risus. Nullam dui ligula, eleifend in convallis at, porta vitae massa. Curabitur sapien lorem, congue non enim non, rutrum gravida ipsum. Duis dignissim sapien in sem finibus ultrices id nec justo. Nulla hendrerit sed eros ac rhoncus. Nullam varius tellus id venenatis cursus. Cras commodo metus mauris, eget posuere sapien blandit non. Aenean fermentum ligula a libero suscipit dictum. Nulla dictum odio ut vulputate aliquam. Suspendisse potenti. Cras pellentesque vel felis sed dignissim. Proin aliquet orci tincidunt dui convallis, facilisis accumsan urna semper.</div>','Sed tempus nisl tellus vel tempor velit rutrum ac Ut facilisis eget augue quis pulvinar.png',0,'FEATURED',1482250793274,1485795107581),(2,'We Join Smartphone Fair  in Washington, D.C. April 7-8, 2017. Visit and Purchase our Product.','Aenean eu libero eget lorem tincidunt eleifend. Integer in diam felis. Proin sit amet mollis nisl.','<div>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Donec scelerisque urna ut metus sagittis, vel congue lorem iaculis. Sed hendrerit mauris id tempor faucibus. In facilisis nibh vulputate ante porttitor, et venenatis arcu placerat. Vestibulum tempor nisi enim, eget consectetur ex accumsan fermentum. Mauris ipsum lacus, imperdiet eget purus vel, convallis euismod augue. In sed fringilla sem. Aenean ultricies ullamcorper euismod.</div><div><br></div><div>Cras non nunc est. Nunc quis dapibus lorem. Proin dignissim interdum interdum. In vitae aliquet odio. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nam non venenatis nunc, id molestie velit. Vestibulum sagittis dui at nibh lacinia faucibus. Curabitur auctor sem diam. Aenean eu libero eget lorem tincidunt eleifend. Integer in diam felis.</div><div><br></div><div>Aliquam sed lorem quis urna eleifend aliquam ac ut urna. Sed tempus nisl tellus, vel tempor velit rutrum ac. Ut facilisis eget augue quis pulvinar. Nam a felis eu tortor convallis dapibus efficitur vel turpis. Etiam hendrerit pulvinar leo ac venenatis. Donec non felis et massa semper convallis nec id augue. Proin sit amet mollis nisl. Sed vestibulum auctor imperdiet. Nam ut enim non lacus blandit rhoncus non at turpis. Donec vel arcu malesuada, vulputate dui a, varius leo. Proin volutpat libero ultricies est auctor, eget facilisis ligula accumsan. Sed quis sapien hendrerit, luctus augue nec, aliquam urna. Mauris vestibulum convallis malesuada. Sed et ex cursus, fringilla tellus ac, maximus ipsum.</div>','Quisque efficitur diam sit amet quam porttitor at dictum arcu viverra.png',0,'FEATURED',1485793148268,1485794701501),(10,'Unique Women\'s Accessories Trend that Will Popular Current Season','Cras in dapibus ligula. Vestibulum elementum ante at sapien consectetur porta.','<div>Cras in dapibus ligula. Vestibulum elementum ante at sapien consectetur porta. Nulla laoreet mauris a orci posuere eleifend. Duis dictum nisl scelerisque lectus tincidunt, id tristique lorem eleifend. Curabitur nibh risus, commodo in consequat eget, consectetur vel tellus. Suspendisse dignissim, lorem ut luctus congue, mi justo lobortis ex, non suscipit est est id urna. Ut eget tortor accumsan, consectetur justo sit amet, tincidunt enim.</div><div><br></div><div>Proin efficitur justo eget tempus vulputate. Nunc viverra felis tortor, a porttitor tortor vehicula dictum. Nam quis sapien nec tellus ultricies dictum. Praesent vulputate dolor sed nisl consectetur, vel varius dui suscipit. Maecenas vulputate ligula a sem sollicitudin viverra. In a libero viverra, eleifend nisi vitae, vehicula arcu. Donec sagittis sem sit amet nulla aliquam, a convallis risus ultricies. Praesent tristique magna odio, a dictum felis hendrerit quis.</div>','Unique Womens Accessories Trend that Will Popular Current Season.jpg',0,'NORMAL',1485992959638,1485992959638);
/*!40000 ALTER TABLE `news_info` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `product` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `image` varchar(110) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `price` decimal(12,2) NOT NULL,
  `price_discount` decimal(12,2) NOT NULL DEFAULT 0.00,
  `stock` int(10) NOT NULL,
  `draft` tinyint(1) NOT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `status` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` bigint(20) NOT NULL,
  `last_update` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `product_unique_name` (`name`),
  FULLTEXT KEY `product_fulltext` (`name`,`description`)
) ENGINE=InnoDB AUTO_INCREMENT=154 DEFAULT CHARSET=ucs2 COLLATE=ucs2_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` VALUES (3,'Derek Heart Juniors','1735671956036.jpg',600.00,400.00,96,0,'<div>Sed viverra arcu in neque pulvinar dignissim. Nunc euismod aliquam magna, non efficitur lectus vehicula quis. Suspendisse vitae consequat arcu, eget malesuada dui. Interdum et malesuada fames ac ante ipsum primis in faucibus. Donec quis imperdiet libero. Donec imperdiet quis lectus vitae dignissim. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Nam pulvinar pretium ipsum, et faucibus libero aliquet et. Quisque efficitur diam sit amet quam porttitor, at dictum arcu viverra. Vivamus dapibus ante nunc, non malesuada enim gravida in. Cras bibendum eros vitae lacus efficitur, vel pretium est rutrum.</div><div><br></div><div>Praesent id efficitur risus. Nullam dui ligula, eleifend in convallis at, porta vitae massa. Curabitur sapien lorem, congue non enim non, rutrum gravida ipsum. Duis dignissim sapien in sem finibus ultrices id nec justo. Nulla hendrerit sed eros ac rhoncus. Nullam varius tellus id venenatis cursus. Cras commodo metus mauris, eget posuere sapien blandit non. Aenean fermentum ligula a libero suscipit dictum. Nulla dictum odio ut vulputate aliquam. Suspendisse potenti. Cras pellentesque vel felis sed dignissim. Proin aliquet orci tincidunt dui convallis, facilisis accumsan urna semper.</div>','READY STOCK',1485624280740,1735672104402),(20,'NXY Soft Matte Lip Cream','1735677261591.jpg',700.00,350.00,34,0,'<div>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Donec scelerisque urna ut metus sagittis, vel congue lorem iaculis. Sed hendrerit mauris id tempor faucibus. In facilisis nibh vulputate ante porttitor, et venenatis arcu placerat. Vestibulum tempor nisi enim, eget consectetur ex accumsan fermentum. Mauris ipsum lacus, imperdiet eget purus vel, convallis euismod augue. In sed fringilla sem. Aenean ultricies ullamcorper euismod.</div><div><br></div><div>Cras non nunc est. Nunc quis dapibus lorem. Proin dignissim interdum interdum. In vitae aliquet odio. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nam non venenatis nunc, id molestie velit. Vestibulum sagittis dui at nibh lacinia faucibus. Curabitur auctor sem diam. Aenean eu libero eget lorem tincidunt eleifend. Integer in diam felis.</div>','READY STOCK',1485624280740,1735677261591),(49,'Sofa Living Room Recliner Nordvalla Medium','1735677351030.jpg',20000.00,15000.00,14,0,'<div>Sed viverra arcu in neque pulvinar dignissim. Nunc euismod aliquam magna, non efficitur lectus vehicula quis. Suspendisse vitae consequat arcu, eget malesuada dui. Interdum et malesuada fames ac ante ipsum primis in faucibus. Donec quis imperdiet libero. Donec imperdiet quis lectus vitae dignissim. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Nam pulvinar pretium ipsum, et faucibus libero aliquet et. Quisque efficitur diam sit amet quam porttitor, at dictum arcu viverra. Vivamus dapibus ante nunc, non malesuada enim gravida in. Cras bibendum eros vitae lacus efficitur, vel pretium est rutrum.</div><div><br></div><div>Praesent id efficitur risus. Nullam dui ligula, eleifend in convallis at, porta vitae massa. Curabitur sapien lorem, congue non enim non, rutrum gravida ipsum. Duis dignissim sapien in sem finibus ultrices id nec justo. Nulla hendrerit sed eros ac rhoncus. Nullam varius tellus id venenatis cursus. Cras commodo metus mauris, eget posuere sapien blandit non. Aenean fermentum ligula a libero suscipit dictum. Nulla dictum odio ut vulputate aliquam. Suspendisse potenti. Cras pellentesque vel felis sed dignissim. Proin aliquet orci tincidunt dui convallis, facilisis accumsan urna semper.</div>','READY STOCK',1485624280740,1735677351030),(78,'iPhone 6 - Black','1735677434768.jpg',20000.00,12000.00,7,0,'<div>Lorem ipsum dolor sit amet, consectetur adipiscing elit. Donec scelerisque urna ut metus sagittis, vel congue lorem iaculis. Sed hendrerit mauris id tempor faucibus. In facilisis nibh vulputate ante porttitor, et venenatis arcu placerat. Vestibulum tempor nisi enim, eget consectetur ex accumsan fermentum. Mauris ipsum lacus, imperdiet eget purus vel, convallis euismod augue. In sed fringilla sem. Aenean ultricies ullamcorper euismod.</div><div><br></div><div>Cras non nunc est. Nunc quis dapibus lorem. Proin dignissim interdum interdum. In vitae aliquet odio. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Nam non venenatis nunc, id molestie velit. Vestibulum sagittis dui at nibh lacinia faucibus. Curabitur auctor sem diam. Aenean eu libero eget lorem tincidunt eleifend. Integer in diam felis.</div>','READY STOCK',1485624280740,1735677434768),(122,'bag','1735670472443.jpg',800.00,400.00,43,0,'bag','READY STOCK',1735670472443,1735678023264),(123,'cake','1735670567958.jpg',350.00,0.00,25,0,'cake','READY STOCK',1735670567958,1735671834439),(124,'maggie','1735677624393.jpg',40.00,0.00,58,0,'maggie','READY STOCK',1735677624393,1735677871471),(125,'biscuit','1735677742097.jpg',20.00,0.00,82,0,'biscuit','READY STOCK',1735677742097,1735677742097),(126,'shirt','1735678068144.jpg',499.00,399.00,74,0,'<h2>shirt</h2>','READY STOCK',1735678068144,1735678068144),(127,'T shirt','1735678215944.jpg',799.00,578.00,62,0,'<h1>T shirt</h1>','READY STOCK',1735678215944,1735678215944),(128,'charger','1735678380995.jpg',1000.00,700.00,18,0,'<h1>charger</h1>','READY STOCK',1735678380995,1735678380995),(129,'bottle','1735678541518.jpg',350.00,0.00,33,0,'bottle','READY STOCK',1735678541518,1735678702733),(133,'jogger pant','1736067275901.jpg',799.00,0.00,42,0,'pant','READY STOCK',1735678769940,1736067275901),(134,'iphone 14','1735679043751.jpg',85000.00,75000.00,65,0,'iphone','READY STOCK',1735679043751,1735679043751),(136,'laptop','1735679350829.jpg',150000.00,100000.00,47,0,'macbook','READY STOCK',1735679350829,1735679350829),(137,'bedsheet','1735679524107.jpg',809.00,649.00,34,0,'bedsheet','READY STOCK',1735679524107,1735679524107),(138,'shoes','1735679709854.jpg',1500.00,1200.00,10,0,'campus shoes','READY STOCK',1735679709854,1735679709854),(147,'parkar pen','1736366932759.jpg',800.00,599.00,0,0,'pen','OUT OF STOCK',1736068776178,1736366932759),(148,'pen','1736367134668.jpg',450.00,250.00,0,0,'pen','OUT OF STOCK',1736367134668,1736367134668),(149,'jacket','1736367245174.jpg',1200.00,1000.00,0,0,'jacket','OUT OF STOCK',1736367245174,1736367245174),(150,'watch','1736367387658.jpg',1500.00,1350.00,0,0,'watch timex','OUT OF STOCK',1736367387658,1736367387658),(151,'notebook','1736367523436.jpg',300.00,150.00,0,0,'notebook','OUT OF STOCK',1736367523436,1736367523436),(152,'read book','1736367613630.jpg',650.00,450.00,0,0,'books for reading','OUT OF STOCK',1736367613630,1736367613630),(153,'sweatshirt','1736367800549.jpg',2200.00,1900.00,0,0,'Hooded for boys','OUT OF STOCK',1736367800549,1736367800549);
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_category`
--

DROP TABLE IF EXISTS `product_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `product_category` (
  `product_id` bigint(20) NOT NULL,
  `category_id` bigint(20) NOT NULL,
  KEY `fk_product_category_1` (`product_id`),
  KEY `fk_product_category_2` (`category_id`),
  CONSTRAINT `fk_product_category_1` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_product_category_2` FOREIGN KEY (`category_id`) REFERENCES `category` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=ucs2 COLLATE=ucs2_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_category`
--

LOCK TABLES `product_category` WRITE;
/*!40000 ALTER TABLE `product_category` DISABLE KEYS */;
INSERT INTO `product_category` VALUES (123,3),(3,3),(3,4),(20,3),(20,4),(49,3),(49,4),(78,3),(78,4),(125,3),(124,3),(122,4),(126,4),(127,4),(128,4),(129,4),(134,3),(134,4),(136,4),(137,4),(138,4),(133,3),(133,4),(147,4),(148,4),(149,4),(150,4),(151,4),(152,4),(153,4);
/*!40000 ALTER TABLE `product_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_image`
--

DROP TABLE IF EXISTS `product_image`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `product_image` (
  `product_id` bigint(20) NOT NULL,
  `name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  KEY `fk_table_images` (`product_id`),
  CONSTRAINT `fk_table_images` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=ucs2 COLLATE=ucs2_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_image`
--

LOCK TABLES `product_image` WRITE;
/*!40000 ALTER TABLE `product_image` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_image` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_order`
--

DROP TABLE IF EXISTS `product_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `product_order` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `code` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `buyer` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `address` varchar(300) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `email` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `shipping` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `shipping_location` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `shipping_rate` decimal(12,2) NOT NULL DEFAULT 0.00,
  `date_ship` bigint(20) NOT NULL,
  `phone` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `comment` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `status` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `payment` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `payment_status` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `payment_data` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `total_fees` decimal(12,2) NOT NULL,
  `tax` decimal(12,2) NOT NULL,
  `serial` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` bigint(20) NOT NULL,
  `last_update` bigint(20) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=ucs2 COLLATE=ucs2_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_order`
--

LOCK TABLES `product_order` WRITE;
/*!40000 ALTER TABLE `product_order` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_order` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_order_detail`
--

DROP TABLE IF EXISTS `product_order_detail`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `product_order_detail` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `order_id` bigint(20) NOT NULL,
  `product_id` bigint(20) NOT NULL,
  `product_name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  `amount` int(11) NOT NULL,
  `price_item` decimal(12,2) NOT NULL,
  `created_at` bigint(20) NOT NULL,
  `last_update` bigint(20) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_table_orders_item` (`order_id`),
  CONSTRAINT `fk_table_orders_item` FOREIGN KEY (`order_id`) REFERENCES `product_order` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=ucs2 COLLATE=ucs2_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_order_detail`
--

LOCK TABLES `product_order_detail` WRITE;
/*!40000 ALTER TABLE `product_order_detail` DISABLE KEYS */;
/*!40000 ALTER TABLE `product_order_detail` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shipping`
--

DROP TABLE IF EXISTS `shipping`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shipping` (
  `id` bigint(20) NOT NULL AUTO_INCREMENT,
  `location` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `location_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `rate_economy` decimal(12,2) NOT NULL,
  `rate_regular` decimal(12,2) NOT NULL,
  `rate_express` decimal(12,2) NOT NULL,
  `active` tinyint(1) NOT NULL,
  `active_eco` tinyint(1) NOT NULL,
  `active_reg` tinyint(1) NOT NULL,
  `active_exp` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `location` (`location`)
) ENGINE=InnoDB AUTO_INCREMENT=111 DEFAULT CHARSET=ucs2 COLLATE=ucs2_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shipping`
--

LOCK TABLES `shipping` WRITE;
/*!40000 ALTER TABLE `shipping` DISABLE KEYS */;
INSERT INTO `shipping` VALUES (100,'Alabama, US','',5.00,10.00,20.00,0,1,1,1),(101,'California, US','',5.00,10.00,20.00,1,1,1,1),(102,'Kansas, US','',5.00,10.00,20.00,1,1,1,1),(103,'Louisiana, US','',5.00,10.00,20.00,1,1,1,1),(104,'Michigan, US','',5.00,10.00,20.00,1,1,1,1),(105,'New York, US','',5.00,10.00,20.00,0,1,1,1),(106,'Oklahoma, US','',5.00,10.00,20.00,1,1,1,1),(107,'Texas, US','',5.00,10.00,20.00,1,1,1,1),(108,'Virginia, US','',5.00,10.00,20.00,0,1,1,1),(109,'Washington, US','',5.00,10.00,20.00,1,1,0,1),(110,'india','indian',12.00,23.00,40.00,1,1,0,1);
/*!40000 ALTER TABLE `shipping` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user` (
  `id` bigint(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `username` varchar(20) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `email` varchar(50) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `password` text CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_username` (`username`),
  UNIQUE KEY `unique_email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=ucs2 COLLATE=ucs2_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'snapshop','admin','2203466160221@paruluniversity.ac.in','21232f297a57a5a743894a0e4a801fc3');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'test'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-18  2:32:35
