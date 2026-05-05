CREATE DATABASE  IF NOT EXISTS `ecommerce_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `ecommerce_db`;
-- MySQL dump 10.13  Distrib 8.0.38, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: ecommerce_db
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `cart`
--

DROP TABLE IF EXISTS `cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart` (
  `id` varchar(255) NOT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `user_id` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK9emlp6m95v5er2bcqkjsw48he` (`user_id`),
  CONSTRAINT `FKl70asp4l4w0jmbm1tqyofho4o` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart`
--

LOCK TABLES `cart` WRITE;
/*!40000 ALTER TABLE `cart` DISABLE KEYS */;
INSERT INTO `cart` VALUES ('9d32b59a-a1ac-4da2-b9a1-d33df2da50eb','2026-04-14 16:14:07.770308','2026-04-14 16:14:07.770308','4aefb227-e25f-44df-82e9-f318e351b9fe'),('ab150330-6631-4958-a789-7245107cd974','2026-03-31 08:35:10.789391','2026-03-31 08:35:10.789391','07c285c3-0137-4e5b-81b0-08e90be3f15e'),('b65cfc41-ec98-4adf-82c9-5099eadd37e3','2026-03-31 10:59:21.553628','2026-03-31 10:59:21.553628','344fa60d-883c-4204-87c8-2701825888f2');
/*!40000 ALTER TABLE `cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart_item`
--

DROP TABLE IF EXISTS `cart_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart_item` (
  `id` varchar(255) NOT NULL,
  `quantity` int NOT NULL,
  `cart_id` varchar(255) DEFAULT NULL,
  `product_variant_id` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK1uobyhgl1wvgt1jpccia8xxs3` (`cart_id`),
  KEY `FKrdaiqcfk3wbovl9ctfiu8bnx2` (`product_variant_id`),
  CONSTRAINT `FK1uobyhgl1wvgt1jpccia8xxs3` FOREIGN KEY (`cart_id`) REFERENCES `cart` (`id`),
  CONSTRAINT `FKrdaiqcfk3wbovl9ctfiu8bnx2` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variant` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart_item`
--

LOCK TABLES `cart_item` WRITE;
/*!40000 ALTER TABLE `cart_item` DISABLE KEYS */;
INSERT INTO `cart_item` VALUES ('5d176654-9abd-42b0-bea9-3d6f267c2364',2,'9d32b59a-a1ac-4da2-b9a1-d33df2da50eb','10f12ab7-78db-4055-a0b4-5ab447aa2561');
/*!40000 ALTER TABLE `cart_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `category` (
  `id` varchar(255) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK46ccwnsi9409t36lurvtyljak` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category`
--

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
INSERT INTO `category` VALUES ('3e72e251-14b8-4304-a4e8-97708d3b336a','Các loại áo sơ mi nam nữ, công sở và thời trang dạo phố.','SHIRTS'),('8fe99ca3-5f11-4a24-990d-6ca8e871e4ff','Áo nỉ dài tay, giữ ấm tốt và phong cách thể thao.','SWEATSHIRT'),('96e590f8-cd45-42bd-af22-c0fac165838a','Quần short năng động, thoải mái cho các hoạt động hàng ngày.','SHORTS'),('ad440be1-2f30-49df-912f-59d869dfcc78','Quần Jeans ống đứng phong cách cổ điển, chất liệu denim 100% cotton dày dặn, bền màu.','JEANS'),('bb17a439-661e-4c5e-bdf4-72a92fc59d76','Áo thun cổ tròn và áo thun có cổ, phù hợp cho mọi lứa tuổi.','T-SHIRT & POLO');
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `colors`
--

DROP TABLE IF EXISTS `colors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `colors` (
  `id` varchar(255) NOT NULL,
  `hex` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `colors`
--

LOCK TABLES `colors` WRITE;
/*!40000 ALTER TABLE `colors` DISABLE KEYS */;
INSERT INTO `colors` VALUES ('4ce3fb9f-2c70-11f1-ab0e-4a884f9d91d1','#FF0000','Red'),('4ce402da-2c70-11f1-ab0e-4a884f9d91d1','#0000FF','Blue'),('4ce405ac-2c70-11f1-ab0e-4a884f9d91d1','#00FF00','Green'),('4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','#000000','Black'),('4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','#FFFFFF','White'),('4ce40715-2c70-11f1-ab0e-4a884f9d91d1','#000080','Navy'),('4ce40775-2c70-11f1-ab0e-4a884f9d91d1','#A52A2A','Brown'),('80ac4675-2cf5-11f1-a3ee-3aabebe16bcb','#FFC0CB','Pink');
/*!40000 ALTER TABLE `colors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invalidated_token`
--

DROP TABLE IF EXISTS `invalidated_token`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `invalidated_token` (
  `id` varchar(255) NOT NULL,
  `expiry_time` datetime(6) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invalidated_token`
--

LOCK TABLES `invalidated_token` WRITE;
/*!40000 ALTER TABLE `invalidated_token` DISABLE KEYS */;
INSERT INTO `invalidated_token` VALUES ('002b88e4-0b78-414c-9da8-b40c01d9e295','2026-04-26 17:39:13.000000'),('020d1cb7-18c7-4362-b856-6827c3ec34b8','2026-04-20 07:33:01.000000'),('0a017a77-0f1d-4a99-a1f4-0477172342ae','2026-04-25 19:55:32.000000'),('1001dd48-7cb8-4e52-a9ab-8c81a6c53ce4','2026-04-25 22:04:30.000000'),('17f1ed26-d4b5-4348-a245-c01ab76bf606','2026-04-27 16:54:48.000000'),('1a1e5f00-3dba-408f-bc0c-75b3a7216ac4','2026-04-27 17:44:48.000000'),('1cda7bab-0bd3-4517-929e-38425b62798e','2026-04-26 23:22:09.000000'),('1e758456-4ce3-47b5-ac5f-23eb7525725c','2026-04-27 10:09:10.000000'),('1ed56917-285c-48b6-a4bf-49f95872d078','2026-04-26 21:54:10.000000'),('1fe904dc-0af7-4798-9c0e-0390b4cf06dc','2026-04-25 08:10:03.000000'),('213d1600-fb20-46bc-8e9d-1f9fcbb7ce03','2026-04-26 19:20:10.000000'),('221b1685-9e93-463c-b1cb-030406e49a4b','2026-04-24 07:49:40.000000'),('238b4c87-e5af-4e28-8f47-15520ce30b22','2026-04-27 12:27:36.000000'),('253fd61c-efc0-4134-8b99-b80e9600ad06','2026-04-16 07:02:09.000000'),('266ae8f2-08fc-4913-be80-cfe0cbf50ff8','2026-04-26 21:22:10.000000'),('273244f5-d249-4f90-a8d5-6160e5b00432','2026-04-26 20:58:10.000000'),('2d5142d5-b694-451e-989c-55e22e68fd71','2026-04-15 09:48:46.000000'),('2e06c7d4-b293-4ec4-9d7c-fe6b631018a7','2026-04-26 17:47:13.000000'),('3195a887-f234-45f9-980e-f7f474d2a37f','2026-04-26 18:13:13.000000'),('31989392-08d3-49d7-98ca-04e41fcbab9d','2026-04-27 15:44:28.000000'),('33d95127-65a7-45f1-8d34-2a7cafcf261b','2026-04-27 10:25:10.000000'),('35166cc3-8f32-44bd-b43e-6a03fe95a771','2026-04-27 07:49:10.000000'),('3535d33b-1e51-4eca-a968-0fea01598e61','2026-04-26 20:34:10.000000'),('360167f9-9004-4c45-9d53-2a246e776ad9','2026-04-26 20:01:10.000000'),('364a5885-5922-4a00-b6c8-394e08b8473a','2026-04-27 18:00:48.000000'),('38879e85-b122-432b-b024-b48d2a6e3553','2026-04-27 09:45:10.000000'),('3cd329a3-aa5c-4654-b5d4-63e0e0a145c6','2026-04-24 08:04:28.000000'),('3d8b1573-66c6-4279-8f5b-7d5b43a7e247','2026-04-27 08:49:10.000000'),('3ecd9c6b-cc6f-4c15-9aed-148b6a6c0329','2026-04-27 09:13:10.000000'),('41e0ac77-60ce-4b6f-ad75-14a7ea63493c','2026-04-27 15:25:12.000000'),('43430c06-9a67-4339-9a75-48c60ffe271f','2026-04-26 21:30:10.000000'),('47376dba-8a26-444e-ae7a-02fe7a1fcb83','2026-04-26 18:05:10.000000'),('49a4a803-fe3f-49ee-b2fd-aabb5ceacd24','2026-04-26 20:09:13.000000'),('4aa726cb-51d3-4521-bd08-d77c857060ea','2026-04-15 09:13:59.000000'),('4bc76b73-4159-4f29-9e51-f4330bce6060','2026-04-26 21:14:10.000000'),('4d7f4dff-efc7-4610-8685-71b5ce90d83c','2026-04-22 08:54:31.000000'),('4eb0eea9-3e3e-4205-8ef2-d4777363a516','2026-04-27 08:57:10.000000'),('55b9577a-82ad-47d9-9e8f-cbd74c8a60ee','2026-04-27 12:36:10.000000'),('57240e02-3b49-4d04-8ea0-93051ecabb43','2026-04-25 01:30:05.000000'),('5748104c-1c55-437b-8863-e6e34df367f2','2026-04-27 18:24:48.000000'),('5fad9e42-be1d-4d5a-8503-7af7c507a131','2026-04-27 10:42:45.000000'),('619fe008-4a83-4eaf-825e-74224ed67901','2026-04-26 17:14:49.000000'),('6403ae28-39bf-4e41-b5c5-50b1b8aba94f','2026-04-27 08:33:10.000000'),('6679eaa1-8e71-4c13-9a29-02dd95ef6d6f','2026-04-26 18:22:13.000000'),('670d946f-d81b-46e2-988a-9c299539e263','2026-04-26 19:45:10.000000'),('67f2ed7a-2474-4c16-bc00-c2b54ffbf079','2026-04-16 06:57:14.000000'),('687105c9-8101-4092-a31d-b5ca78245760','2026-04-27 09:21:10.000000'),('68abd029-236d-4efd-bd42-d74cdadcd726','2026-04-26 20:17:13.000000'),('6bec95a2-668d-4e72-9047-fb303cd34fc0','2026-04-27 17:02:53.000000'),('752736db-a792-4838-a2cc-f303bd77be10','2026-04-15 08:37:45.000000'),('754ca0e6-5c3e-48f1-917c-3ce621417aa3','2026-04-27 17:35:52.000000'),('77d0b3d5-22fc-4815-a70c-524134bd1f66','2026-04-15 08:57:38.000000'),('78b031a1-2beb-44db-8a1b-0fd634c9abb2','2026-04-27 08:41:10.000000'),('79d801b9-d590-4984-b83e-ed37d09fc2c4','2026-04-27 15:52:31.000000'),('7f275ff3-4845-4424-af04-cf77415b7380','2026-04-26 20:50:10.000000'),('87bc2425-390b-400d-a010-8c404b9341f7','2026-04-25 21:56:20.000000'),('8819ce03-3d03-4cc4-9e31-cea58d791a0a','2026-04-27 16:00:31.000000'),('8a92a70a-1aaa-4404-9bc0-cd3cf7ee9b34','2026-04-27 10:34:10.000000'),('8eadca22-f601-45bf-a084-0189ea82af0f','2026-04-25 19:34:28.000000'),('914a4d0a-79c2-4551-9d4e-4df9684d0bb0','2026-04-27 00:28:16.000000'),('9169e1b7-96c7-40b5-b157-ff6fd4ccf1fc','2026-04-27 09:37:10.000000'),('923b0979-231d-48b4-9a4c-038d3b3762cd','2026-04-22 08:46:15.000000'),('92d9c8c1-3c76-4295-a053-6336e77f84d6','2026-04-27 17:52:48.000000'),('93886416-5096-4acc-831f-b7a91b388396','2026-04-26 19:04:10.000000'),('94a2a922-d086-4b0a-942a-bafb7d9b7d21','2026-04-15 09:10:39.000000'),('963c8ba1-77d5-476a-bc36-4cf4e16ed273','2026-04-15 09:22:35.000000'),('98b2200d-2196-4409-a18b-25a15683b5d0','2026-04-26 17:31:13.000000'),('98fb18a4-ebdb-42ea-ac2a-7db1ea51c83c','2026-04-26 21:46:10.000000'),('99bc5e52-3e2a-49fe-b3ae-72e17beb5e15','2026-04-16 07:07:03.000000'),('9a5c58ca-b8ed-4b53-a811-d7e46db977d7','2026-04-25 07:53:10.000000'),('9ad4c64e-f595-45b1-bab7-b6abc129233e','2026-04-27 08:15:23.000000'),('9c50cd7a-664c-4366-8ba8-4d4c9acabcb5','2026-04-26 18:40:10.000000'),('9e9df38d-2d75-446f-9e32-7035aead80a4','2026-04-26 19:12:10.000000'),('9fa243a2-c41c-4b37-afc0-b931fb0981f3','2026-04-26 18:48:10.000000'),('a2a92aeb-16bc-4184-ae73-863ac46361b7','2026-04-27 08:05:10.000000'),('a2fd625f-6ac4-4f5a-96c2-159ba9f9c338','2026-04-26 19:28:10.000000'),('a559ec29-4e37-48e8-abb2-58d46fa98e60','2026-04-27 17:27:01.000000'),('a7960d0d-c3ac-44d8-b8b5-762d6c58d020','2026-04-26 19:37:10.000000'),('a90a28da-6870-4355-8dc7-1c12124e29f2','2026-04-26 22:57:31.000000'),('abc92a78-53e5-45a5-8fd8-41139008aa81','2026-04-24 07:06:08.000000'),('ac0d45aa-132c-4f06-a65d-324985017752','2026-04-15 09:54:09.000000'),('b007e6c9-1aab-4b14-bad1-3584b42f780b','2026-04-26 21:38:10.000000'),('b23ca003-f37a-4981-ade9-2bf77766caec','2026-04-16 19:35:06.000000'),('b4335bd5-7be6-471d-8b32-113396eac123','2026-04-26 17:57:10.000000'),('b75285ee-31b8-44e2-b0fa-eaaef26fb784','2026-04-15 09:32:48.000000'),('b955f307-e0df-4f8c-a7a5-2ff062008c82','2026-04-27 07:41:10.000000'),('bacbdb9e-b90d-486f-aba9-1f92b15b418f','2026-04-27 07:08:49.000000'),('bb1eb947-f4d2-44f4-9a2d-1a69fcc0aac8','2026-04-27 10:01:10.000000'),('bd441ffb-2dc7-4868-af43-18d6d2895263','2026-04-27 07:17:10.000000'),('c053d241-2684-47fb-ad16-7065b02a02b0','2026-04-25 01:35:15.000000'),('c1a7ebb8-225e-4a65-93a3-126b9d1f9991','2026-04-22 08:32:39.000000'),('c5808c92-774e-470a-be5e-8963440e2864','2026-04-26 20:25:16.000000'),('c7a6f75f-f493-46ac-bf7a-4bdf4a9d976b','2026-04-16 06:52:15.000000'),('c94f7abf-9d12-446c-8193-5fdb081cf1bb','2026-04-22 09:12:16.000000'),('c9fc3063-3879-47df-a7ba-67bf17690c63','2026-04-27 18:08:48.000000'),('ccc165e5-ceab-4efb-be09-14c6544b4dfb','2026-04-27 09:05:10.000000'),('cf29ce6b-716d-445e-91c6-419537627a32','2026-04-27 18:16:48.000000'),('d6e59d5a-7e61-4b45-a852-43c6a04b8d48','2026-04-27 07:57:10.000000'),('d7be7575-3c98-4935-83e9-ac01f751e9eb','2026-04-27 07:33:10.000000'),('d98933bf-cf11-4dfc-a499-4d2c8c039ca2','2026-04-26 17:23:10.000000'),('da9b6704-451f-413b-9e81-937b155f2483','2026-04-26 16:36:28.000000'),('decdf076-33ac-4789-b636-36f832434951','2026-04-25 08:45:53.000000'),('df035e0b-11a2-448e-82f5-e859b161b0b5','2026-04-27 16:46:01.000000'),('df51fa10-c211-4dd7-9028-a3fcf5e853b2','2026-04-15 09:05:24.000000'),('e0f918ca-7e4a-4ae4-bccc-7f77caa850cb','2026-04-27 07:25:10.000000'),('e1057af5-adf9-41ea-8e15-6b4155f97983','2026-04-27 09:53:10.000000'),('e1d8df9a-051e-4ad3-87c3-b06f5e64a58c','2026-04-27 16:08:52.000000'),('e245174b-f6ac-4632-b350-e445e3ac964f','2026-04-22 09:17:50.000000'),('e55bd46f-31bd-4f41-84dd-ac1731011c06','2026-04-27 10:17:10.000000'),('e5827378-23d8-44d2-a253-6d87c5ab3a3e','2026-04-15 09:39:52.000000'),('e5c35607-e835-4921-8cdb-65c85059da1b','2026-04-15 08:52:10.000000'),('e9a74539-6c05-4158-a473-47676476767d','2026-04-27 09:29:10.000000'),('ebe844d8-d36f-4ba2-a066-a46cb4a1ef37','2026-04-26 21:06:10.000000'),('ec8694b0-9705-426a-9381-21b23eb50be4','2026-04-15 08:25:11.000000'),('ed7384a4-0189-40a2-8d79-128c789c9c6c','2026-04-27 16:37:48.000000'),('ed9a2acb-20c3-4f8e-8438-803d8e158f37','2026-04-27 08:24:59.000000'),('f4170aec-a591-402c-91aa-86c4743c473b','2026-04-26 18:32:10.000000'),('f599949c-72bb-467b-9496-b2515f0faf8c','2026-04-26 20:42:10.000000'),('f5a85cdf-8e60-44c5-9faf-0d63c607f850','2026-04-27 16:29:05.000000'),('f5d6c86b-abbe-4a17-accc-dd1f356397ac','2026-04-26 18:56:10.000000'),('f5fdf4d6-15d2-4744-8be6-5770585c2283','2026-04-15 09:27:29.000000'),('f74a3af3-e773-4991-8c25-4c9bd81f76e6','2026-04-27 16:19:01.000000'),('f9419585-822b-4920-a285-4194422a2f87','2026-04-15 08:47:13.000000'),('f974577e-041f-4155-afa0-57bf5bb55313','2026-04-26 16:24:03.000000'),('fac7c875-d094-4e02-bc98-8758416ccad1','2026-04-24 03:03:17.000000'),('fb758c98-c968-4ce1-8801-00eeabb643f4','2026-04-26 19:53:10.000000'),('fd151fdc-0afc-4c84-afac-b733325d394e','2026-04-25 19:40:46.000000');
/*!40000 ALTER TABLE `invalidated_token` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_item`
--

DROP TABLE IF EXISTS `order_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_item` (
  `id` varchar(255) NOT NULL,
  `price` double DEFAULT NULL,
  `quantity` int NOT NULL,
  `order_id` varchar(255) DEFAULT NULL,
  `product_variant_id` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKt4dc2r9nbvbujrljv3e23iibt` (`order_id`),
  KEY `FKasbjwtdare2wb3anogb1oai26` (`product_variant_id`),
  CONSTRAINT `FKasbjwtdare2wb3anogb1oai26` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variant` (`id`),
  CONSTRAINT `FKt4dc2r9nbvbujrljv3e23iibt` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_item`
--

LOCK TABLES `order_item` WRITE;
/*!40000 ALTER TABLE `order_item` DISABLE KEYS */;
INSERT INTO `order_item` VALUES ('023fc126-ea39-4492-8988-1892b0053780',450000,2,'1bfdca27-132b-40a1-87ed-9384d87aa117','10f12ab7-78db-4055-a0b4-5ab447aa2561'),('0b914d2f-1141-437e-906d-ebbff6ac2daa',950000,2,'06594700-5df3-406c-a703-14403ca6b97a','03ca0a7a-816f-4f36-b9ca-f066ae4fcc41'),('1000ffae-080d-4c1b-87f5-bca619946a98',450000,2,'04f378af-ca75-4cb1-a8e8-1b098cfe0e8c','10f12ab7-78db-4055-a0b4-5ab447aa2561'),('17734641-df0b-4521-bbd8-a40de458c655',420000,1,'3243fda3-bada-485c-b385-4bdafd211c1a','0fe143d5-184d-432e-9823-6f5bf52ce369'),('1b5c289a-fd86-44b0-ad0b-42516b44779e',450000,2,'159c2818-c870-4f0e-8de5-25b3eb5f6a23','10f12ab7-78db-4055-a0b4-5ab447aa2561'),('2f5919af-c2b5-4ecc-9c0c-e3450b8d2e7b',490000,1,'25600e98-9f37-4104-aab7-76878926834c','233b9af8-67c4-48c3-a628-407d402de2cb'),('305aecc7-0f02-42f8-9cf8-d833d17aa9ec',450000,2,'2ef9ce9c-62ce-42ad-aa31-1a83745ee6e9','10f12ab7-78db-4055-a0b4-5ab447aa2561'),('59382d99-0095-4ce2-895c-0cb9f445a22a',950000,2,'66eeb843-80a4-4ebf-8830-b1580cc21269','03ca0a7a-816f-4f36-b9ca-f066ae4fcc41'),('5f978e9d-98b1-40fe-baff-fbcb12cd73b3',420000,1,'91254cf1-69a1-421a-a036-921558977443','0fe143d5-184d-432e-9823-6f5bf52ce369'),('6061d01a-057b-403b-a3ff-551063d4c32a',450000,1,'fbcedffc-7df1-46bb-b627-525dcc49e247','10f12ab7-78db-4055-a0b4-5ab447aa2561'),('83726ead-0d65-41c5-9320-b472aaa67d63',420000,1,'aee1721d-fe91-49b5-9496-3e6812cd9ca7','0fe143d5-184d-432e-9823-6f5bf52ce369'),('87988e63-8ee9-4d2d-b807-ba99852bb9c5',490000,2,'ced0f41b-2e46-4bb7-aa0f-6518c0dae394','233b9af8-67c4-48c3-a628-407d402de2cb'),('88a9997b-de3c-4f75-ad11-36f6d5e4ba5d',650000,1,'f9262405-947c-4217-86f7-6248cf7bc631','0c9ff288-40f3-436c-a045-e40fb619cb76'),('8b35c18f-d21c-4a74-af2e-d23152970d28',450000,2,'c7d48907-1408-4f7c-9043-affa315bf4e6','10f12ab7-78db-4055-a0b4-5ab447aa2561'),('8c0d8762-b6a1-4843-ab5a-2c3d15003d46',500000,2,'7fa769cc-84e2-4120-a29a-0d7ef03cdc58','60396c61-b7b6-4363-b226-4ca5234a8626'),('91a54ede-9fba-4734-b7c0-e37cdde26b7a',490000,1,'fbcedffc-7df1-46bb-b627-525dcc49e247','233b9af8-67c4-48c3-a628-407d402de2cb'),('93d3ca37-3606-4d44-aa43-c92673881b24',650000,1,'0d736695-54b3-41f9-8e5a-c9c039582f60','4542db2f-c194-45ee-bcfb-33adc6b8bc78'),('9a209137-5143-420d-8c02-cc902aba4e62',450000,2,'bc0051ce-4539-434e-b83a-f9ca3958b71d','10f12ab7-78db-4055-a0b4-5ab447aa2561'),('9da79932-0d4b-448c-a414-12910813100b',450000,2,'8d58f9b0-dd9a-4d67-8ac2-710a8cd38935','10f12ab7-78db-4055-a0b4-5ab447aa2561'),('a0a520d6-531a-4bb7-8cee-b91313340cf3',650000,1,'00fe99bb-1167-4c68-b1e5-fa3d8cc14942','4542db2f-c194-45ee-bcfb-33adc6b8bc78'),('a2cc2a22-4f1d-49fd-b14f-7ebfbc25a763',490000,1,'fcbcd3d9-2267-4e12-8f5c-2633497fc61f','233b9af8-67c4-48c3-a628-407d402de2cb'),('a6f493fc-5116-4740-90ef-3aae677e7fef',500000,1,'18772baf-6326-4509-8370-c60de2276a00','60396c61-b7b6-4363-b226-4ca5234a8626'),('ad422b91-ee26-4a7b-94ba-a2ba30beab20',650000,1,'47b74b26-8341-4e44-8a3d-b514efb0bbe8','4542db2f-c194-45ee-bcfb-33adc6b8bc78'),('ae581ba4-e50e-48b4-a7ff-ed8f077f9db5',490000,1,'298e47e4-134b-44f6-bd5f-8179ff3d2343','233b9af8-67c4-48c3-a628-407d402de2cb'),('b05f9000-f1d4-4a40-b10b-d52bf973ec62',450000,1,'af681d91-0cea-474f-8a17-87b148133816','10f12ab7-78db-4055-a0b4-5ab447aa2561'),('c0787c88-1b90-4672-a728-1229f0f549b3',450000,2,'2493782e-b1d4-4e46-bb7a-03aafc83ad0f','10f12ab7-78db-4055-a0b4-5ab447aa2561'),('c3110f22-d485-4a2c-bd0b-9d81356e5e4d',450000,1,'18d61ad6-f663-49c8-b4a3-8819431c0cc0','10f12ab7-78db-4055-a0b4-5ab447aa2561'),('d21346ff-0aa1-4a0b-b3bd-66773382184b',650000,1,'088235dd-e96c-4eb5-ac7a-ef6b7da7bfd5','4542db2f-c194-45ee-bcfb-33adc6b8bc78'),('e40fc9aa-c151-41ef-8cf7-cfa96d115be3',650000,1,'8f94e8e0-d601-4b39-8bd0-f7069f792159','4542db2f-c194-45ee-bcfb-33adc6b8bc78'),('e48c0bc9-fd0c-4dd0-a4e9-3b8f9307ebac',500000,1,'18772baf-6326-4509-8370-c60de2276a00','e844af8c-587d-4686-9d1e-85daf12e596e'),('e8286116-0ae3-4cd2-9396-e8097f72c78e',420000,1,'ced0f41b-2e46-4bb7-aa0f-6518c0dae394','0fe143d5-184d-432e-9823-6f5bf52ce369'),('ea22ecdc-492e-4210-a39a-cfea2bee75fb',950000,2,'7fa769cc-84e2-4120-a29a-0d7ef03cdc58','03ca0a7a-816f-4f36-b9ca-f066ae4fcc41'),('f380ddab-8f54-4742-af29-5b6867913e62',500000,2,'7fa769cc-84e2-4120-a29a-0d7ef03cdc58','2e2aba1a-a6b7-4322-970e-7dfcaaaa23cf');
/*!40000 ALTER TABLE `order_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` varchar(255) NOT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `order_status` enum('CANCELLED','COMPLETED','CONFIRMED','PENDING','SHIPPING') DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `code` varchar(255) DEFAULT NULL,
  `first_name` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `total_price` double DEFAULT NULL,
  `user_id` varchar(255) DEFAULT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKel9kyl84ego2otj2accfd8mr7` (`user_id`),
  CONSTRAINT `FKel9kyl84ego2otj2accfd8mr7` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES ('00fe99bb-1167-4c68-b1e5-fa3d8cc14942','2026-04-19 14:37:35.568191','CANCELLED','qaaaa',NULL,'xÁ','ADAS','+84987321212',650000,'07c285c3-0137-4e5b-81b0-08e90be3f15e','2026-04-19 14:56:47.780921','aaaa','VN','a@gmail.com'),('04f378af-ca75-4cb1-a8e8-1b098cfe0e8c','2026-04-14 17:00:16.996131','PENDING','qaaaa',NULL,'ĐÂSDASD','ADASDA','+84987321212',900000,'4aefb227-e25f-44df-82e9-f318e351b9fe','2026-04-14 17:00:16.996131',NULL,NULL,NULL),('06594700-5df3-406c-a703-14403ca6b97a','2026-04-09 09:25:35.359341','PENDING','string','string','string','string','string',1900000,'07c285c3-0137-4e5b-81b0-08e90be3f15e','2026-04-09 09:25:35.359341',NULL,NULL,NULL),('088235dd-e96c-4eb5-ac7a-ef6b7da7bfd5','2026-04-21 16:25:15.636983','COMPLETED','qaaaa',NULL,'ád','ád','+84987321212',650000,'07c285c3-0137-4e5b-81b0-08e90be3f15e','2026-04-21 16:25:41.253487','aaaa','VN','a@gmail.com'),('0d736695-54b3-41f9-8e5a-c9c039582f60','2026-04-21 16:17:56.640746','COMPLETED','qaaaa',NULL,'ádas','áda','+84987321212',650000,'07c285c3-0137-4e5b-81b0-08e90be3f15e','2026-04-21 16:18:26.588198','aaaa','VN','a@gmail.com'),('159c2818-c870-4f0e-8de5-25b3eb5f6a23','2026-04-14 16:59:42.119435','CANCELLED','qaaaa',NULL,'ÁD','ÁDAS','+84987321212',900000,'4aefb227-e25f-44df-82e9-f318e351b9fe','2026-04-14 17:00:16.916554',NULL,NULL,NULL),('18d61ad6-f663-49c8-b4a3-8819431c0cc0','2026-04-14 16:40:10.187413','CANCELLED','qaaaa',NULL,'âsa','sấ','+84987321212',450000,'4aefb227-e25f-44df-82e9-f318e351b9fe','2026-04-14 16:40:44.028655',NULL,NULL,NULL),('1bfdca27-132b-40a1-87ed-9384d87aa117','2026-04-14 16:54:14.987495','CANCELLED','qaaaa',NULL,'ádd','ádas','+84987321212',900000,'4aefb227-e25f-44df-82e9-f318e351b9fe','2026-04-14 16:54:44.507811',NULL,NULL,NULL),('2493782e-b1d4-4e46-bb7a-03aafc83ad0f','2026-04-10 05:08:06.659410','CANCELLED','string','string','string','string','string',900000,'344fa60d-883c-4204-87c8-2701825888f2','2026-04-24 08:30:19.080753',NULL,NULL,NULL),('25600e98-9f37-4104-aab7-76878926834c','2026-04-21 15:46:33.181938','CANCELLED','qaaaa',NULL,'qew','qưeqw','+84987321212',490000,'07c285c3-0137-4e5b-81b0-08e90be3f15e','2026-04-21 15:55:23.256540','aaaa','VN','a@gmail.com'),('298e47e4-134b-44f6-bd5f-8179ff3d2343','2026-04-21 15:34:10.347749','CANCELLED','qaaaa',NULL,'ád','adsas','+84987321212',490000,'07c285c3-0137-4e5b-81b0-08e90be3f15e','2026-04-21 15:46:33.103050','aaaa','VN','a@gmail.com'),('2ef9ce9c-62ce-42ad-aa31-1a83745ee6e9','2026-04-14 16:51:36.146477','CANCELLED','qaaaa',NULL,'adsasd','ádasd','+84987321212',900000,'4aefb227-e25f-44df-82e9-f318e351b9fe','2026-04-14 16:52:22.263767',NULL,NULL,NULL),('3243fda3-bada-485c-b385-4bdafd211c1a','2026-04-14 12:08:07.782048','PENDING','qaaaa',NULL,'sdasdas','ádasd','+84987321212',420000,'07c285c3-0137-4e5b-81b0-08e90be3f15e','2026-04-14 12:08:07.782048',NULL,NULL,NULL),('47b74b26-8341-4e44-8a3d-b514efb0bbe8','2026-04-21 16:13:13.208862','COMPLETED','qaaaa',NULL,'q','ád','+84987321212',650000,'07c285c3-0137-4e5b-81b0-08e90be3f15e','2026-04-21 16:14:57.276986','aaaa','VN','a@gmail.com'),('7fa769cc-84e2-4120-a29a-0d7ef03cdc58','2026-04-09 13:07:24.793355','CANCELLED','string','string','string','string','string',3900000,'344fa60d-883c-4204-87c8-2701825888f2','2026-04-24 08:30:22.190278',NULL,NULL,NULL),('8d58f9b0-dd9a-4d67-8ac2-710a8cd38935','2026-04-14 16:55:06.302604','CANCELLED','qaaaa',NULL,'áda','đá','+84987321212',900000,'4aefb227-e25f-44df-82e9-f318e351b9fe','2026-04-14 16:59:24.290271',NULL,NULL,NULL),('8f94e8e0-d601-4b39-8bd0-f7069f792159','2026-04-19 14:34:39.431585','CANCELLED','qaaaa',NULL,'đa','áda','+84987321212',650000,'07c285c3-0137-4e5b-81b0-08e90be3f15e','2026-04-19 14:37:35.496338','aaaa','VN','a@gmail.com'),('91254cf1-69a1-421a-a036-921558977443','2026-04-14 16:26:40.358086','CANCELLED','qaaaa',NULL,'sâ','âsa','+84987321212',420000,'4aefb227-e25f-44df-82e9-f318e351b9fe','2026-04-14 16:27:47.341551',NULL,NULL,NULL),('aee1721d-fe91-49b5-9496-3e6812cd9ca7','2026-04-14 12:06:59.234092','PENDING','qaaaa',NULL,'đâsda','ádasdas','+84987321212',420000,'07c285c3-0137-4e5b-81b0-08e90be3f15e','2026-04-14 12:06:59.234092',NULL,NULL,NULL),('af681d91-0cea-474f-8a17-87b148133816','2026-04-14 16:35:58.955152','CANCELLED','qaaaa',NULL,'áda','dá','+84987321212',450000,'4aefb227-e25f-44df-82e9-f318e351b9fe','2026-04-14 16:40:10.090773',NULL,NULL,NULL),('bc0051ce-4539-434e-b83a-f9ca3958b71d','2026-04-14 16:52:22.376842','CANCELLED','qaaaa',NULL,'ádas','ádasd','+84987321212',900000,'4aefb227-e25f-44df-82e9-f318e351b9fe','2026-04-14 16:54:14.796331',NULL,NULL,NULL),('c7d48907-1408-4f7c-9043-affa315bf4e6','2026-04-14 16:59:24.676381','CANCELLED','qaaaa',NULL,'ADS','ÁDAS','+84987321212',900000,'4aefb227-e25f-44df-82e9-f318e351b9fe','2026-04-14 16:59:42.020099',NULL,NULL,NULL),('ced0f41b-2e46-4bb7-aa0f-6518c0dae394','2026-04-21 15:55:23.355857','CANCELLED','qaaaa',NULL,'sdsd','sdsd','+84987321212',1400000,'07c285c3-0137-4e5b-81b0-08e90be3f15e','2026-04-21 16:04:41.433917','aaaa','VN','a@gmail.com'),('f9262405-947c-4217-86f7-6248cf7bc631','2026-04-21 16:04:41.531968','COMPLETED','qaaaa',NULL,'á','á','+84987321212',650000,'07c285c3-0137-4e5b-81b0-08e90be3f15e','2026-04-21 16:05:02.252996','aaaa','VN','a@gmail.com'),('fbcedffc-7df1-46bb-b627-525dcc49e247','2026-04-16 03:28:19.036881','CANCELLED','qaaaa',NULL,'áda','adasdas','+84987321212',940000,'07c285c3-0137-4e5b-81b0-08e90be3f15e','2026-04-16 03:45:59.335263','aaaa','VN','a@gmail.com'),('fcbcd3d9-2267-4e12-8f5c-2633497fc61f','2026-04-24 08:31:05.865728','COMPLETED','ádasd',NULL,'ádad','dsas','0969855154',490000,'344fa60d-883c-4204-87c8-2701825888f2','2026-04-24 08:31:57.230041','adsasd','VN','a@gmail.com');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment_events`
--

DROP TABLE IF EXISTS `payment_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_events` (
  `id` varchar(255) NOT NULL,
  `event_type` varchar(100) NOT NULL,
  `payload_json` tinytext NOT NULL,
  `process_result` varchar(30) DEFAULT NULL,
  `processed_at` datetime(6) DEFAULT NULL,
  `provider` varchar(30) NOT NULL,
  `provider_event_id` varchar(100) NOT NULL,
  `signature_valid` bit(1) NOT NULL,
  `payment_id` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_provider_event` (`provider`,`provider_event_id`),
  KEY `FKe86hr8sww5wcn9aiilg8ykchi` (`payment_id`),
  CONSTRAINT `FKe86hr8sww5wcn9aiilg8ykchi` FOREIGN KEY (`payment_id`) REFERENCES `payments` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_events`
--

LOCK TABLES `payment_events` WRITE;
/*!40000 ALTER TABLE `payment_events` DISABLE KEYS */;
/*!40000 ALTER TABLE `payment_events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `id` varchar(255) NOT NULL,
  `amount` double NOT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `currency` varchar(3) NOT NULL,
  `failure_code` varchar(100) DEFAULT NULL,
  `failure_message` varchar(1000) DEFAULT NULL,
  `idempotency_key` varchar(100) NOT NULL,
  `provider` enum('MOMO','PAYPAL','STRIPE','VNPAY') NOT NULL,
  `provider_payment_intent_id` varchar(100) DEFAULT NULL,
  `provider_transaction_id` varchar(100) DEFAULT NULL,
  `status` enum('CANCELLED','EXPIRED','FAILED','INITIATED','PENDING','REFUNDED','SUCCESS') NOT NULL,
  `updated_at` datetime(6) DEFAULT NULL,
  `order_id` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKj4pdqn1207fuhx2gybp1ue799` (`idempotency_key`),
  KEY `idx_payment_provider_transaction_id` (`provider_transaction_id`),
  KEY `idx_payment_provider_payment_intent_id` (`provider_payment_intent_id`),
  KEY `FK81gagumt0r8y3rmudcgpbk42l` (`order_id`),
  CONSTRAINT `FK81gagumt0r8y3rmudcgpbk42l` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES ('1aa7a95c-f782-4596-ac8e-b9e5fb860e5f',650000,'2026-04-19 14:37:35.927083','VND',NULL,'Payment expired after 15 minutes','payment_1776609455883_e9mqgbi8f','VNPAY',NULL,'payment_1776609455883_e9mqgbi8f','EXPIRED','2026-04-19 14:56:47.773389','00fe99bb-1167-4c68-b1e5-fa3d8cc14942'),('29356b97-5412-4046-8d67-57d59e058c0b',650000,'2026-04-21 16:25:16.242856','VND',NULL,NULL,'payment_1776788716132_t3l7ldn7d','VNPAY',NULL,'payment_1776788716132_t3l7ldn7d','SUCCESS','2026-04-21 16:25:41.246860','088235dd-e96c-4eb5-ac7a-ef6b7da7bfd5'),('3a8f89f4-cc9a-439a-bd34-071bc9858cfe',490000,'2026-04-21 15:34:11.232083','VND',NULL,'Payment expired after 15 minutes','payment_1776785651102_wy4rcy99n','VNPAY',NULL,'payment_1776785651102_wy4rcy99n','EXPIRED','2026-04-21 15:54:03.106408','298e47e4-134b-44f6-bd5f-8179ff3d2343'),('652a9617-4a36-4daf-8d05-420eec338efa',940000,'2026-04-16 03:28:19.683550','VND',NULL,'Payment expired after 15 minutes','payment_1776310099560_z7bopunp4','VNPAY',NULL,'payment_1776310099560_z7bopunp4','EXPIRED','2026-04-16 03:45:59.324963','fbcedffc-7df1-46bb-b627-525dcc49e247'),('65ef5b1a-9077-4883-8bff-27dee80cfb8e',490000,'2026-04-21 15:46:33.703821','VND',NULL,'Payment expired after 15 minutes','payment_1776786393660_dpl09vkxb','VNPAY',NULL,'payment_1776786393660_dpl09vkxb','EXPIRED','2026-04-21 16:03:41.765446','25600e98-9f37-4104-aab7-76878926834c'),('97a387a3-3f45-4dad-b22a-13d7099f0422',650000,'2026-04-21 16:17:57.039681','VND',NULL,NULL,'payment_1776788276971_4wjcieffu','VNPAY',NULL,'payment_1776788276971_4wjcieffu','SUCCESS','2026-04-21 16:18:26.582819','0d736695-54b3-41f9-8e5a-c9c039582f60'),('ba13dff6-4c1d-45c5-a0e4-c0c51935b7d7',650000,'2026-04-21 16:13:13.733965','VND',NULL,NULL,'payment_1776787993671_k83iipd42','VNPAY',NULL,'payment_1776787993671_k83iipd42','SUCCESS','2026-04-21 16:14:57.240350','47b74b26-8341-4e44-8a3d-b514efb0bbe8'),('bfcc6217-7846-4ebb-82bf-6adb30d47bae',650000,'2026-04-21 16:04:42.646515','VND',NULL,NULL,'payment_1776787482579_yn9tdj4c1','VNPAY',NULL,'payment_1776787482579_yn9tdj4c1','SUCCESS','2026-04-21 16:05:02.242310','f9262405-947c-4217-86f7-6248cf7bc631'),('c1b07c8e-fb80-4694-95f3-a8aa49fedebf',650000,'2026-04-19 14:34:39.999783','VND',NULL,'Payment expired after 15 minutes','payment_1776609279895_muc4eyxxo','VNPAY',NULL,'payment_1776609279895_muc4eyxxo','EXPIRED','2026-04-19 14:51:47.772570','8f94e8e0-d601-4b39-8bd0-f7069f792159'),('dc693675-89fc-4e7e-97de-0b9b93e4938b',490000,'2026-04-24 08:31:06.468969','VND',NULL,NULL,'payment_1777019466404_71lvj9zat','VNPAY',NULL,'payment_1777019466404_71lvj9zat','SUCCESS','2026-04-24 08:31:57.223954','fcbcd3d9-2267-4e12-8f5c-2633497fc61f'),('ef8b4927-3b55-4577-8ada-a495a3f47802',1400000,'2026-04-21 15:55:23.909625','VND',NULL,'Payment expired after 15 minutes','payment_1776786923840_zr5kakxuw','VNPAY',NULL,'payment_1776786923840_zr5kakxuw','EXPIRED','2026-04-21 16:10:52.160910','ced0f41b-2e46-4bb7-aa0f-6518c0dae394');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permission`
--

DROP TABLE IF EXISTS `permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `permission` (
  `name` varchar(255) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permission`
--

LOCK TABLES `permission` WRITE;
/*!40000 ALTER TABLE `permission` DISABLE KEYS */;
/*!40000 ALTER TABLE `permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product` (
  `id` varchar(255) NOT NULL,
  `brand` varchar(255) DEFAULT NULL,
  `description` text,
  `max_price` double DEFAULT NULL,
  `min_price` double DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `category_id` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK1mtsbur82frn64de7balymq9s` (`category_id`),
  CONSTRAINT `FK1mtsbur82frn64de7balymq9s` FOREIGN KEY (`category_id`) REFERENCES `category` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` VALUES ('03225b9c-4171-4f7a-a921-6ab905613771','Levents','Quần Jeans dáng Baggy rộng rãi, điểm nhấn bằng các đường chỉ khâu tinh tế trên nền vải Raw Denim cao cấp.',890000,890000,'Levents® Raw Denim Stitch Baggy Jeans','ad440be1-2f30-49df-912f-59d869dfcc78'),('0f26a284-1116-4b07-8c2b-fe100d30ac94','Levents','Quần short jeans đường may nổi, chất liệu denim cao cấp.',490000,490000,'Levents® Raw Denim Stitch Jorts','96e590f8-cd45-42bd-af22-c0fac165838a'),('15641ea0-60fd-4751-8c0b-db85c3c75ee3','Levents','Áo khoác Denim Trucker form dáng cứng cáp, mang lại vẻ ngoài bụi bặm và thời thượng.',1250000,1250000,'Levents® Raw Denim Trucker Jacket','ad440be1-2f30-49df-912f-59d869dfcc78'),('565a163d-b013-455d-9b22-3eb34b0d81f0','Levents','Sự kết hợp đặc biệt giữa Levents và Hello Kitty với hiệu ứng vẩy sơn (Splatter) độc đáo trên form Baggy trẻ trung.',950000,950000,'Levents® x Hello Kitty Splatter Baggy Jeans','ad440be1-2f30-49df-912f-59d869dfcc78'),('5eae7406-a53f-4ac6-b9da-f5e148d48879','Levents','Thiết kế Semi-Oversized thoải mái với hình in Catalog Butterfly độc đáo, chất vải cotton dày dặn.',420000,420000,'Levents® Butterfly Catalog Semi-Oversized Tee','bb17a439-661e-4c5e-bdf4-72a92fc59d76'),('6a59cec2-eb2f-47eb-bb86-ea85403f321c','Levents','Quần short collab Hello Kitty, họa tiết emoji dễ thương độc đáo.',420000,420000,'Levents® x Hello Kitty Emoji Pattern Shortpants','96e590f8-cd45-42bd-af22-c0fac165838a'),('6e36ba92-740a-4e1c-8614-df9de0e439a5','Levents','Áo sơ mi tay dài form boxy, họa tiết kẻ sọc thời trang.',450000,450000,'Levents® Striped Boxy Long Sleeve Shirt','3e72e251-14b8-4304-a4e8-97708d3b336a'),('71ea26cf-3ffa-4fdd-a690-532c0a18bdbb','Levents','Quần short classic họa tiết ngôi sao ba điểm, phong cách streetwear.',390000,390000,'Levents® Triple Star Classic Shorts','96e590f8-cd45-42bd-af22-c0fac165838a'),('736eb7cd-382f-4565-9258-aa66904719cc','Levents','Chất vải Heavyweight cao cấp, hình thêu Sakura tỉ mỉ.',500000,500000,'Levents® Sakura Heavyweight Tee - White','bb17a439-661e-4c5e-bdf4-72a92fc59d76'),('7f6d7b89-83c8-45cd-90ef-8c2a575afe5c','Levents','Phiên bản đặc biệt City Edition với form dáng Oversized năng động, đại diện cho các thành phố lớn.',450000,450000,'Levents® City Edition Oversized Tee','bb17a439-661e-4c5e-bdf4-72a92fc59d76'),('819d10e0-3aed-4bd6-babc-4b04f091450f','Levents','Áo hoodie boxy phiên bản seasonal, thiết kế tối giản sang trọng.',620000,620000,'Levents® Seasonal Hoodie Boxy','8fe99ca3-5f11-4a24-990d-6ca8e871e4ff'),('b3e5cfb8-aafa-456f-926b-a8ab284db9ac','Levents','Áo thun kẻ ngang form Boxy hiện đại, màu sắc phối theo mùa cực kỳ trẻ trung.',490000,490000,'Levents® Seasonal Striped Boxy Tee','bb17a439-661e-4c5e-bdf4-72a92fc59d76'),('cf3e32b6-67d4-4364-8181-ce34ab223014','Levents','Áo hoodie form boxy họa tiết cá heo, chất liệu nỉ dày dặn giữ ấm tốt.',650000,650000,'Levents® Dolphin Hoodie Boxy 2.0','8fe99ca3-5f11-4a24-990d-6ca8e871e4ff'),('e7b69fd4-718e-4aa0-b3fb-41842acc9464','Levents','Áo sweater logo XL form boxy, chất liệu nỉ mềm mại thoải mái.',580000,580000,'Levents® XL Logo Boxy Sweater','8fe99ca3-5f11-4a24-990d-6ca8e871e4ff'),('ef5f994e-98e2-46d2-aa91-bea163d8bdc9','Levents','Quần short cargo họa tiết plaid năng động, nhiều túi tiện lợi.',490000,490000,'Levents® Sporty Plaid Cargo Shorts','96e590f8-cd45-42bd-af22-c0fac165838a'),('f355dd8b-321d-4ad7-9bae-3ccc8cd1cd92','Levents','Áo hoodie kéo khóa logo XL form boxy, phong cách streetwear cao cấp.',720000,720000,'Levents® XL Logo Zipper Hoodie Boxy','8fe99ca3-5f11-4a24-990d-6ca8e871e4ff');
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_image`
--

DROP TABLE IF EXISTS `product_image`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_image` (
  `id` varchar(255) NOT NULL,
  `image_url` varchar(255) DEFAULT NULL,
  `color_id` varchar(255) NOT NULL,
  `product_id` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FKs1pb0wne82vghm13ycb21l2kt` (`color_id`),
  KEY `FK6oo0cvcdtb6qmwsga468uuukk` (`product_id`),
  CONSTRAINT `FK6oo0cvcdtb6qmwsga468uuukk` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`),
  CONSTRAINT `FKs1pb0wne82vghm13ycb21l2kt` FOREIGN KEY (`color_id`) REFERENCES `colors` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_image`
--

LOCK TABLES `product_image` WRITE;
/*!40000 ALTER TABLE `product_image` DISABLE KEYS */;
INSERT INTO `product_image` VALUES ('01593058-0552-4a3f-851f-50642c251545','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892638/Indigo_d1_d0j18q.webp','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','0f26a284-1116-4b07-8c2b-fe100d30ac94'),('03c3f06c-16a8-4254-b081-abec47f26cc1','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892633/Black_f_jz7npq.webp','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','0f26a284-1116-4b07-8c2b-fe100d30ac94'),('06d6eeed-e7e1-4dd8-9c34-f015ddfb5e18','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892213/paris_b_owiqlt.webp','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','7f6d7b89-83c8-45cd-90ef-8c2a575afe5c'),('08329bf9-121e-4393-be85-27577a03c1c1','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892363/White_d2_wxnoi0.webp','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','5eae7406-a53f-4ac6-b9da-f5e148d48879'),('098c3f6c-3f88-4460-adfc-6fbc59c62e32','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774964917/Blue_f_rif5nu.webp','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','15641ea0-60fd-4751-8c0b-db85c3c75ee3'),('0c8572b0-68df-4881-967b-51201340210d','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892660/Navy_b_eetvdw.webp','4ce40715-2c70-11f1-ab0e-4a884f9d91d1','71ea26cf-3ffa-4fdd-a690-532c0a18bdbb'),('0cda590a-e01d-40aa-b5fe-2607fb7c4a0f','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892552/Blue_d2_wnrgv4.webp','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','cf3e32b6-67d4-4364-8181-ce34ab223014'),('0d9bdae1-b08c-497a-8814-4c883d6f7ce1','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892615/Brown_d1_kpquce.webp','4ce40775-2c70-11f1-ab0e-4a884f9d91d1','ef5f994e-98e2-46d2-aa91-bea163d8bdc9'),('0e9b0c63-fc42-4b0d-b9b7-fd441a2a45b1','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892418/Red_d3_hifyk8.webp','4ce3fb9f-2c70-11f1-ab0e-4a884f9d91d1','6e36ba92-740a-4e1c-8614-df9de0e439a5'),('0ec5d8bf-7e32-4f92-a0ef-18fefa20bec1','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892605/Blue_Grey_d1_xykkyx.webp','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','ef5f994e-98e2-46d2-aa91-bea163d8bdc9'),('10868487-3bc2-4a45-ad53-4b30b2a59fef','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774964881/Blue_b_zjdeqt.webp','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','565a163d-b013-455d-9b22-3eb34b0d81f0'),('11721aff-68c8-4656-84af-a8f81bbdcbdc','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774964897/Black_b_budomn.webp','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','03225b9c-4171-4f7a-a921-6ab905613771'),('1336e1f8-c05d-4ec3-8d21-8255f787b580','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892650/Black_f_bnbnfh.webp','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','71ea26cf-3ffa-4fdd-a690-532c0a18bdbb'),('145f75ba-6010-409c-840e-75d5f6510bef','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892528/Brown_d1_ff6hki.webp','4ce40775-2c70-11f1-ab0e-4a884f9d91d1','f355dd8b-321d-4ad7-9bae-3ccc8cd1cd92'),('1850bcca-6c73-4e4b-8eee-412e026a5375','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892640/Indigo_d21_ci1jsf.webp','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','0f26a284-1116-4b07-8c2b-fe100d30ac94'),('1d5f214d-0d43-4c27-adae-4d37e8d698b6','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774956025/White_d2_ev9eor.webp','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','e7b69fd4-718e-4aa0-b3fb-41842acc9464'),('1f6321ed-9d6d-4122-8161-8dbd9593708d','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892557/Blue_f_jqljrb.webp','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','cf3e32b6-67d4-4364-8181-ce34ab223014'),('2277fd2d-1705-4e7f-8ad7-0c4f2160dc48','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892345/black_b_jrtaud.webp','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','736eb7cd-382f-4565-9258-aa66904719cc'),('250555d4-84cb-4684-b059-6106c2783ac7','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892652/Grey_b_zpzzh3.webp','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','71ea26cf-3ffa-4fdd-a690-532c0a18bdbb'),('2594bbd1-79c5-4c50-b1c9-e04c06239a73','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892193/green_b_ljw9zr.webp','4ce405ac-2c70-11f1-ab0e-4a884f9d91d1','b3e5cfb8-aafa-456f-926b-a8ab284db9ac'),('2a7d77e4-7243-4cb9-b9cd-a121ee40f44a','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892550/Blue_d1_fl3y6v.webp','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','cf3e32b6-67d4-4364-8181-ce34ab223014'),('2b57c223-2c6e-4345-b615-1f75479a3f6e','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892657/Grey_f_hoaj2t.webp','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','71ea26cf-3ffa-4fdd-a690-532c0a18bdbb'),('3600c1be-159d-4671-a5f2-594d65dbe21d','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892214/paris_f_f78awg.webp','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','7f6d7b89-83c8-45cd-90ef-8c2a575afe5c'),('3659381c-d2e9-44c6-82f6-6415a25bf707','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892413/Red_b_mx7dga.webp','4ce3fb9f-2c70-11f1-ab0e-4a884f9d91d1','6e36ba92-740a-4e1c-8614-df9de0e439a5'),('38f9e5ef-453e-4dc9-b2d5-33f925bae8b3','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892625/Black_b_yl2c9z.webp','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','0f26a284-1116-4b07-8c2b-fe100d30ac94'),('3954f65e-2d3d-4049-a920-419dc2825b57','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892481/Black_d1_mmbzto.webp','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','819d10e0-3aed-4bd6-babc-4b04f091450f'),('3d8eaf91-c9db-4fd5-a1b8-56875aaaaaf9','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892346/black_f_fgxvex.webp','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','736eb7cd-382f-4565-9258-aa66904719cc'),('42378c10-4aaa-412e-850b-7f9eee97b19b','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892648/Black_d1_cyor1a.webp','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','71ea26cf-3ffa-4fdd-a690-532c0a18bdbb'),('43d91d40-d23c-45f3-a67a-af01203a762c','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892349/white_f_jzje39.webp','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','736eb7cd-382f-4565-9258-aa66904719cc'),('4ef94226-14c1-416f-86b8-607b70580ba3','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892348/white_b_zkjqgk.webp','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','736eb7cd-382f-4565-9258-aa66904719cc'),('530766c2-9c05-4558-bad8-e7de009d9971','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892483/Black_f_ajsqah.webp','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','819d10e0-3aed-4bd6-babc-4b04f091450f'),('548ce0da-619d-48f2-9e48-05e2b9a6fce9','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892609/Blue_Grey_f_mscdzv.webp','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','ef5f994e-98e2-46d2-aa91-bea163d8bdc9'),('573b6c87-32c4-43da-a250-914fec5f6984','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774964912/Blue_b_ndk9vy.webp','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','15641ea0-60fd-4751-8c0b-db85c3c75ee3'),('58adff4d-a010-400a-8528-fa1f4c3b5fac','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892671/Grey_d1_k5qszb.webp','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','6a59cec2-eb2f-47eb-bb86-ea85403f321c'),('59e206f1-2316-4e78-8cf0-509f71a01f0c','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892608/Blue_Grey_d2_ttohtz.webp','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','ef5f994e-98e2-46d2-aa91-bea163d8bdc9'),('612b17b7-3df5-4df2-aaab-ea4a29455af2','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892214/tokyo_b_vqe7xi.webp','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','7f6d7b89-83c8-45cd-90ef-8c2a575afe5c'),('6685e4ee-8de0-41fc-8030-3ea56eb4b3d7','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892215/tokyo_f_uwlkxd.webp','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','7f6d7b89-83c8-45cd-90ef-8c2a575afe5c'),('6a7f48a3-1ecb-466c-a301-605f3d2da09d','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892526/Brown_b_rmeb7q.webp','4ce40775-2c70-11f1-ab0e-4a884f9d91d1','f355dd8b-321d-4ad7-9bae-3ccc8cd1cd92'),('6e761348-2d9d-4490-bc8c-b73a35f7d9b5','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892478/Black_b_mew48j.webp','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','819d10e0-3aed-4bd6-babc-4b04f091450f'),('7246bd89-1589-4c91-8910-24eb7203330e','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892687/Navy_d2_wwkuc6.webp','4ce40715-2c70-11f1-ab0e-4a884f9d91d1','6a59cec2-eb2f-47eb-bb86-ea85403f321c'),('731e8dc7-bf9a-49a5-9844-04ff860d9ce6','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892683/Navy_d1_a0d16b.webp','4ce40715-2c70-11f1-ab0e-4a884f9d91d1','6a59cec2-eb2f-47eb-bb86-ea85403f321c'),('7323f67b-b0c4-4595-8e5a-e6f6144e870a','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774956025/White_b_gnmmha.webp','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','e7b69fd4-718e-4aa0-b3fb-41842acc9464'),('7a701dcb-6886-4755-9e76-8b3293dda535','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892364/White_f_l1wozs.webp','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','5eae7406-a53f-4ac6-b9da-f5e148d48879'),('7af0a59c-fd0b-495e-9c7e-991d271513d2','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774956025/White_d1_nebzle.webp','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','e7b69fd4-718e-4aa0-b3fb-41842acc9464'),('7b9db1c6-f9cb-490e-9083-bdb2bc2bd612','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892194/pink_f_momf5c.webp','80ac4675-2cf5-11f1-a3ee-3aabebe16bcb','b3e5cfb8-aafa-456f-926b-a8ab284db9ac'),('7c7a62b5-fcf2-4b0c-8088-8c6a3db40daf','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892414/Red_d1_sktltu.webp','4ce3fb9f-2c70-11f1-ab0e-4a884f9d91d1','6e36ba92-740a-4e1c-8614-df9de0e439a5'),('80a23474-d49e-4466-aa50-015e58fd0056','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774964914/Blue_d2_xkqzmu.webp','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','15641ea0-60fd-4751-8c0b-db85c3c75ee3'),('8143b44c-6093-4dcc-acac-5f658f3ccc13','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892420/Red_f_duoyfk.webp','4ce3fb9f-2c70-11f1-ab0e-4a884f9d91d1','6e36ba92-740a-4e1c-8614-df9de0e439a5'),('827b3398-5fb0-42e1-85f6-104790101922','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774964881/Blue_d1_binday.webp','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','565a163d-b013-455d-9b22-3eb34b0d81f0'),('8440ca58-16f0-46b2-9b7b-1567a3513a8e','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774964899/Black_f_hjd2kb.webp','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','03225b9c-4171-4f7a-a921-6ab905613771'),('88324528-0d99-4e01-bd30-1278e0bea7ab','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892631/Black_d2_qswzxd.webp','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','0f26a284-1116-4b07-8c2b-fe100d30ac94'),('887d9117-1304-40e6-8ba3-03b55c9e97c3','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892680/Navy_b_wfpbwt.webp','4ce40715-2c70-11f1-ab0e-4a884f9d91d1','6a59cec2-eb2f-47eb-bb86-ea85403f321c'),('8a473431-9a9a-4941-a7d0-6764c2f0674f','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892668/Grey_b_krrrno.webp','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','6a59cec2-eb2f-47eb-bb86-ea85403f321c'),('8a5bb0d6-fd53-480a-97cf-b90bf88444d9','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892617/Brown_f_o6y0xj.webp','4ce40775-2c70-11f1-ab0e-4a884f9d91d1','ef5f994e-98e2-46d2-aa91-bea163d8bdc9'),('8ba7caee-1ad2-4bbb-b2cb-cceff27bb1f4','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892192/blue_b_oloxjq.webp','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','b3e5cfb8-aafa-456f-926b-a8ab284db9ac'),('90c9dc20-fadd-4721-bdba-73d8b176aa46','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774964881/Blue_f_sdg1ab.webp','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','565a163d-b013-455d-9b22-3eb34b0d81f0'),('913ffe20-d70d-40a7-89f4-cfa91741e75a','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892359/White_b_bwsu9i.webp','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','5eae7406-a53f-4ac6-b9da-f5e148d48879'),('91ac9a2b-4fb5-4491-a74d-2cede9a292cb','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892628/Black_d1_ekl6iy.webp','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','0f26a284-1116-4b07-8c2b-fe100d30ac94'),('97671a53-3fcd-4047-87e0-2bf8b1d2ecd9','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892635/Indigo_b_rm1tzz.webp','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','0f26a284-1116-4b07-8c2b-fe100d30ac94'),('995b951b-3617-4ba0-8090-673a32424f2d','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892612/Brown_b_zdyqh2.webp','4ce40775-2c70-11f1-ab0e-4a884f9d91d1','ef5f994e-98e2-46d2-aa91-bea163d8bdc9'),('9aada438-1929-46c5-a6ee-8c0fe3d20d62','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892534/Brown_f_w9kac5.webp','4ce40775-2c70-11f1-ab0e-4a884f9d91d1','f355dd8b-321d-4ad7-9bae-3ccc8cd1cd92'),('a01bc4ee-4ed5-4497-9ee3-030defcb95c6','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892530/Brown_d2_dbzji7.webp','4ce40775-2c70-11f1-ab0e-4a884f9d91d1','f355dd8b-321d-4ad7-9bae-3ccc8cd1cd92'),('a7913965-39fa-49a0-86ab-17bf682ede92','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892532/Brown_d3_a0gjdk.webp','4ce40775-2c70-11f1-ab0e-4a884f9d91d1','f355dd8b-321d-4ad7-9bae-3ccc8cd1cd92'),('ad3c1547-6b48-4703-8153-9fb6e940abbc','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892193/green_f_zsj9w3.webp','4ce405ac-2c70-11f1-ab0e-4a884f9d91d1','b3e5cfb8-aafa-456f-926b-a8ab284db9ac'),('aede777e-343e-4c5c-a487-dd663412c3de','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892665/Navy_f_h5zsa5.webp','4ce40715-2c70-11f1-ab0e-4a884f9d91d1','71ea26cf-3ffa-4fdd-a690-532c0a18bdbb'),('b6124529-f8b9-43cc-9a7b-2827e965825d','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892689/Navy_f_k1zz4v.webp','4ce40715-2c70-11f1-ab0e-4a884f9d91d1','6a59cec2-eb2f-47eb-bb86-ea85403f321c'),('baeceb72-cdb9-4a3a-af40-ae0cb3299891','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892482/Black_d2_eqpq6b.webp','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','819d10e0-3aed-4bd6-babc-4b04f091450f'),('c366c0c9-b313-46b2-ab64-9e362f6de375','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892675/Grey_f_ja3mve.webp','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','6a59cec2-eb2f-47eb-bb86-ea85403f321c'),('c3e5a246-1538-4fa7-a532-0b540dcc9594','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892547/Blue_b_sz6a43.webp','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','cf3e32b6-67d4-4364-8181-ce34ab223014'),('c7d78e4b-cb87-48f7-a988-9894358b220a','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892556/Blue_d3_aeneno.webp','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','cf3e32b6-67d4-4364-8181-ce34ab223014'),('cdc7770b-e068-47f9-9594-0d83080de826','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774956025/White_f_f6cxvy.webp','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','e7b69fd4-718e-4aa0-b3fb-41842acc9464'),('cf6ddc44-88c1-4c49-ae26-6233577d7778','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892663/Navy_d1_rzfagd.webp','4ce40715-2c70-11f1-ab0e-4a884f9d91d1','71ea26cf-3ffa-4fdd-a690-532c0a18bdbb'),('d1e9193a-0ec6-41fc-a0a2-4d7d1ce6af44','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892192/blue_f_dfj195.webp','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','b3e5cfb8-aafa-456f-926b-a8ab284db9ac'),('d7776e4f-ae21-46c4-93fd-9c54897a43f6','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892416/Red_d2_ipt6cm.webp','4ce3fb9f-2c70-11f1-ab0e-4a884f9d91d1','6e36ba92-740a-4e1c-8614-df9de0e439a5'),('dc3d98c8-cfb5-4a19-84f7-230e3837dd1d','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892603/Blue_Grey_b_mqdwti.webp','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','ef5f994e-98e2-46d2-aa91-bea163d8bdc9'),('e78ae6e5-7c29-4ccb-8ad9-cef61c4fb228','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892642/Indigo_f_jot5d8.webp','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','0f26a284-1116-4b07-8c2b-fe100d30ac94'),('ef4aeb0a-e30a-4796-a4e2-887b75064875','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892361/White_d1_hjb1fy.webp','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','5eae7406-a53f-4ac6-b9da-f5e148d48879'),('f064ae6e-a7d4-4501-80d7-fe7715670af1','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892655/Grey_d1_uocjvr.webp','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','71ea26cf-3ffa-4fdd-a690-532c0a18bdbb'),('f2a968e5-3b12-4afc-a47a-6a812c488a0c','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774964899/Black_d1_j1bldl.webp','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','03225b9c-4171-4f7a-a921-6ab905613771'),('f8a32552-e1f8-4085-a161-2bf334b20012','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892645/Black_b_lg9gmv.webp','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','71ea26cf-3ffa-4fdd-a690-532c0a18bdbb'),('f8a71a83-5edd-4a13-9055-7e374ccd831f','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892193/pink_b_gyzkg3.webp','80ac4675-2cf5-11f1-a3ee-3aabebe16bcb','b3e5cfb8-aafa-456f-926b-a8ab284db9ac'),('fceddc5e-0131-4ea6-943a-e93c85ceb528','https://res.cloudinary.com/dbf0isqpa/image/upload/v1774892673/Grey_d2_w7njxi.webp','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','6a59cec2-eb2f-47eb-bb86-ea85403f321c');
/*!40000 ALTER TABLE `product_image` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_variant`
--

DROP TABLE IF EXISTS `product_variant`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_variant` (
  `id` varchar(255) NOT NULL,
  `price` double NOT NULL,
  `quantity` int NOT NULL,
  `size` varchar(255) DEFAULT NULL,
  `color_id` varchar(255) DEFAULT NULL,
  `product_id` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK26sy7x8elnn2ox3gju8hv79o9` (`color_id`),
  KEY `FKgrbbs9t374m9gg43l6tq1xwdj` (`product_id`),
  CONSTRAINT `FK26sy7x8elnn2ox3gju8hv79o9` FOREIGN KEY (`color_id`) REFERENCES `colors` (`id`),
  CONSTRAINT `FKgrbbs9t374m9gg43l6tq1xwdj` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_variant`
--

LOCK TABLES `product_variant` WRITE;
/*!40000 ALTER TABLE `product_variant` DISABLE KEYS */;
INSERT INTO `product_variant` VALUES ('03ca0a7a-816f-4f36-b9ca-f066ae4fcc41',950000,22,'28','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','565a163d-b013-455d-9b22-3eb34b0d81f0'),('07f88821-a63f-4e5d-b984-2d0cab549bc8',390000,17,'XL','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','71ea26cf-3ffa-4fdd-a690-532c0a18bdbb'),('08816cbb-1472-4745-9528-f41fb59203f7',500000,20,'M','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','736eb7cd-382f-4565-9258-aa66904719cc'),('0bb26056-c70a-416c-b451-3fc04a5c2126',390000,18,'XXL','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','71ea26cf-3ffa-4fdd-a690-532c0a18bdbb'),('0c9ff288-40f3-436c-a045-e40fb619cb76',650000,20,'XL','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','cf3e32b6-67d4-4364-8181-ce34ab223014'),('0d54741f-d18f-4934-bfa2-5b4b5da5ecd3',420000,20,'XL','4ce40715-2c70-11f1-ab0e-4a884f9d91d1','6a59cec2-eb2f-47eb-bb86-ea85403f321c'),('0e0d7af6-b8e9-4c97-aaa9-d0e39a71830f',580000,20,'XXL','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','e7b69fd4-718e-4aa0-b3fb-41842acc9464'),('0fe143d5-184d-432e-9823-6f5bf52ce369',420000,43,'M','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','5eae7406-a53f-4ac6-b9da-f5e148d48879'),('10ebb54c-7692-457f-8786-b730b5738ea9',490000,30,'XL','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','b3e5cfb8-aafa-456f-926b-a8ab284db9ac'),('10f12ab7-78db-4055-a0b4-5ab447aa2561',450000,124,'L','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','7f6d7b89-83c8-45cd-90ef-8c2a575afe5c'),('1a8762e0-1ffd-4969-b55c-13361b0efc9b',580000,20,'M','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','e7b69fd4-718e-4aa0-b3fb-41842acc9464'),('1fc11edf-8409-4f50-b0c4-7a697bc27adc',420000,50,'XL','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','5eae7406-a53f-4ac6-b9da-f5e148d48879'),('20c337dc-c96b-4da0-8ad2-852d352ea159',500000,20,'L','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','736eb7cd-382f-4565-9258-aa66904719cc'),('233b9af8-67c4-48c3-a628-407d402de2cb',490000,25,'M','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','0f26a284-1116-4b07-8c2b-fe100d30ac94'),('23874b3d-01a1-426f-96ce-65cb64139ddd',580000,20,'L','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','e7b69fd4-718e-4aa0-b3fb-41842acc9464'),('24306daf-fd13-41fd-b68e-e1f9182cca96',720000,20,'XL','4ce40775-2c70-11f1-ab0e-4a884f9d91d1','f355dd8b-321d-4ad7-9bae-3ccc8cd1cd92'),('291ce645-9801-48aa-93df-90eae0d8abc0',450000,100,'XXL','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','7f6d7b89-83c8-45cd-90ef-8c2a575afe5c'),('2e2aba1a-a6b7-4322-970e-7dfcaaaa23cf',500000,20,'M','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','736eb7cd-382f-4565-9258-aa66904719cc'),('308f395d-1bb8-4c1a-9d90-5ac6ea826cbb',390000,20,'XL','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','71ea26cf-3ffa-4fdd-a690-532c0a18bdbb'),('31838b82-a497-41fd-b686-623f371f520a',490000,30,'L','4ce405ac-2c70-11f1-ab0e-4a884f9d91d1','b3e5cfb8-aafa-456f-926b-a8ab284db9ac'),('31ce3f96-a24f-40c4-a34f-afa1c90971f5',490000,20,'XL','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','ef5f994e-98e2-46d2-aa91-bea163d8bdc9'),('3454e550-9408-42c1-a156-85b69973bc85',890000,20,'28','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','03225b9c-4171-4f7a-a921-6ab905613771'),('35467603-52fd-4ee2-94b9-1d0debb729d5',490000,20,'XL','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','0f26a284-1116-4b07-8c2b-fe100d30ac94'),('3674cac4-1fce-4129-a6e0-00641daa8afe',890000,25,'30','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','03225b9c-4171-4f7a-a921-6ab905613771'),('36eb2602-7b11-429a-a01f-94bcec55abae',490000,20,'L','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','ef5f994e-98e2-46d2-aa91-bea163d8bdc9'),('384a6055-ba45-41ee-8f5b-18de29699b04',580000,20,'XL','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','e7b69fd4-718e-4aa0-b3fb-41842acc9464'),('39c8b7fa-e32f-47ce-a058-90360d5963bd',390000,20,'M','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','71ea26cf-3ffa-4fdd-a690-532c0a18bdbb'),('3ad759a6-2351-4881-8fe1-102eecd9d5e1',420000,20,'XXL','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','6a59cec2-eb2f-47eb-bb86-ea85403f321c'),('3eeab457-480b-494d-9a21-81ff55fda948',490000,20,'M','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','ef5f994e-98e2-46d2-aa91-bea163d8bdc9'),('4542db2f-c194-45ee-bcfb-33adc6b8bc78',650000,22,'XXL','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','cf3e32b6-67d4-4364-8181-ce34ab223014'),('48867a3e-9a0a-4e03-a1bf-c0037a0929dd',1250000,15,'XL','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','15641ea0-60fd-4751-8c0b-db85c3c75ee3'),('49cf0a25-5f38-4695-8a1a-71a4888d7c08',390000,20,'S','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','71ea26cf-3ffa-4fdd-a690-532c0a18bdbb'),('4c02c2db-5e34-4cbc-95a9-ea291896b606',490000,30,'S','80ac4675-2cf5-11f1-a3ee-3aabebe16bcb','b3e5cfb8-aafa-456f-926b-a8ab284db9ac'),('4c0cfdee-398f-40c6-8dcf-b84206fe3132',420000,20,'XXL','4ce40715-2c70-11f1-ab0e-4a884f9d91d1','6a59cec2-eb2f-47eb-bb86-ea85403f321c'),('504aa6a6-076e-4b54-b852-c29e1fbf4581',620000,20,'S','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','819d10e0-3aed-4bd6-babc-4b04f091450f'),('50b1317a-1520-4a0e-af4b-004ec79fb85a',390000,20,'S','4ce40715-2c70-11f1-ab0e-4a884f9d91d1','71ea26cf-3ffa-4fdd-a690-532c0a18bdbb'),('54905925-826b-4894-9c33-ab39a46015d1',950000,15,'30','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','565a163d-b013-455d-9b22-3eb34b0d81f0'),('58cde1dd-4e6c-48fc-8340-efcc65762e1e',580000,20,'S','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','e7b69fd4-718e-4aa0-b3fb-41842acc9464'),('5a762bf8-ca66-42bf-9b94-c021d8463ce6',490000,20,'S','4ce40775-2c70-11f1-ab0e-4a884f9d91d1','ef5f994e-98e2-46d2-aa91-bea163d8bdc9'),('5b80900d-d7f7-4ff4-8555-532fcea6690d',490000,20,'XXL','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','ef5f994e-98e2-46d2-aa91-bea163d8bdc9'),('5ba62d9a-7975-4b21-87bd-da602f401a0c',720000,20,'L','4ce40775-2c70-11f1-ab0e-4a884f9d91d1','f355dd8b-321d-4ad7-9bae-3ccc8cd1cd92'),('60073109-35c2-4a6d-b14d-efb12ee407a6',490000,20,'M','4ce40775-2c70-11f1-ab0e-4a884f9d91d1','ef5f994e-98e2-46d2-aa91-bea163d8bdc9'),('60396c61-b7b6-4363-b226-4ca5234a8626',500000,19,'S','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','736eb7cd-382f-4565-9258-aa66904719cc'),('6056e55a-2927-4484-80d4-628224c7d136',720000,20,'S','4ce40775-2c70-11f1-ab0e-4a884f9d91d1','f355dd8b-321d-4ad7-9bae-3ccc8cd1cd92'),('61043b97-bdef-4a69-987b-31c9216683a6',490000,20,'XXL','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','0f26a284-1116-4b07-8c2b-fe100d30ac94'),('614d3fe6-75fe-4094-b978-fd5cc2b78ed2',620000,20,'XL','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','819d10e0-3aed-4bd6-babc-4b04f091450f'),('64f5e8eb-4e36-4e5d-945e-601e8ec166b8',650000,20,'L','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','cf3e32b6-67d4-4364-8181-ce34ab223014'),('6592b86b-56f8-4d32-ae6a-ec34a4236780',450000,100,'M','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','7f6d7b89-83c8-45cd-90ef-8c2a575afe5c'),('676e341d-3de7-4b31-ae87-2767879e6b1b',390000,20,'XL','4ce40715-2c70-11f1-ab0e-4a884f9d91d1','71ea26cf-3ffa-4fdd-a690-532c0a18bdbb'),('6ab456b3-6c33-42b9-88e6-d0ae8a0c2491',390000,20,'XXL','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','71ea26cf-3ffa-4fdd-a690-532c0a18bdbb'),('6c016eeb-4e17-4d29-b274-07f3c990ce90',420000,50,'L','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','5eae7406-a53f-4ac6-b9da-f5e148d48879'),('6c2f88b4-26d8-446e-b8e4-1e8f60f720e7',950000,10,'34','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','565a163d-b013-455d-9b22-3eb34b0d81f0'),('6cb404a3-3107-48db-81b2-d7b038b0b9ef',500000,20,'L','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','736eb7cd-382f-4565-9258-aa66904719cc'),('707249e1-e6bb-4f62-9905-0263916e053c',450000,100,'XL','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','7f6d7b89-83c8-45cd-90ef-8c2a575afe5c'),('70f8ff19-4e71-4983-b628-e311907bd34b',420000,50,'XXL','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','5eae7406-a53f-4ac6-b9da-f5e148d48879'),('77c97039-bf7f-4de2-b7da-098ced29513f',490000,20,'S','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','ef5f994e-98e2-46d2-aa91-bea163d8bdc9'),('7e7d0f84-089d-4776-8574-59c428076030',1250000,15,'S','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','15641ea0-60fd-4751-8c0b-db85c3c75ee3'),('7fdf73cd-c133-4663-be28-042a620de62b',420000,20,'S','4ce40715-2c70-11f1-ab0e-4a884f9d91d1','6a59cec2-eb2f-47eb-bb86-ea85403f321c'),('80b1406d-109d-43ef-8981-d651353dfcae',490000,20,'L','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','0f26a284-1116-4b07-8c2b-fe100d30ac94'),('886bfd0b-215e-4745-859d-42f850a83a15',620000,20,'M','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','819d10e0-3aed-4bd6-babc-4b04f091450f'),('8cf750b6-04cb-4526-8511-148b42e46997',450000,20,'XL','4ce3fb9f-2c70-11f1-ab0e-4a884f9d91d1','6e36ba92-740a-4e1c-8614-df9de0e439a5'),('90b58980-ad46-488b-8d5c-bf9f6154d57b',620000,20,'L','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','819d10e0-3aed-4bd6-babc-4b04f091450f'),('9133244c-292f-4add-9775-5a459a644890',490000,20,'S','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','0f26a284-1116-4b07-8c2b-fe100d30ac94'),('915c8deb-1d44-45b8-a465-39331aadeec7',420000,20,'M','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','6a59cec2-eb2f-47eb-bb86-ea85403f321c'),('93470433-a8c1-4e49-9eb5-f7157b9d1553',490000,20,'M','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','0f26a284-1116-4b07-8c2b-fe100d30ac94'),('97997f7d-4092-4ac4-8f7b-6ebdb8d971c2',500000,20,'XL','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','736eb7cd-382f-4565-9258-aa66904719cc'),('97a8c72d-520a-41e9-87d6-e7cc101203c3',1250000,20,'L','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','15641ea0-60fd-4751-8c0b-db85c3c75ee3'),('992ca0f1-f11b-4ff3-9da2-49176abcc62e',390000,20,'M','4ce40715-2c70-11f1-ab0e-4a884f9d91d1','71ea26cf-3ffa-4fdd-a690-532c0a18bdbb'),('99d187c5-4bd4-4a36-bbe9-1bfccf1cf037',450000,20,'M','4ce3fb9f-2c70-11f1-ab0e-4a884f9d91d1','6e36ba92-740a-4e1c-8614-df9de0e439a5'),('9b4648d1-d49c-4df4-a4bc-4271f69a25c5',420000,20,'S','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','6a59cec2-eb2f-47eb-bb86-ea85403f321c'),('9b8af651-4044-4eaa-a6e6-abed8950de7d',500000,20,'XL','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','736eb7cd-382f-4565-9258-aa66904719cc'),('a81aac65-5841-4b21-a4a6-47aed31f7c3d',390000,20,'M','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','71ea26cf-3ffa-4fdd-a690-532c0a18bdbb'),('aa6dec22-aca1-4aa3-a014-e0be91a5f41d',490000,20,'XXL','4ce40775-2c70-11f1-ab0e-4a884f9d91d1','ef5f994e-98e2-46d2-aa91-bea163d8bdc9'),('ab267808-1105-45a8-9aaf-4d2902f778ed',420000,20,'L','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','6a59cec2-eb2f-47eb-bb86-ea85403f321c'),('af1f044a-6509-412a-bcf7-a89ebd9a809d',450000,20,'XXL','4ce3fb9f-2c70-11f1-ab0e-4a884f9d91d1','6e36ba92-740a-4e1c-8614-df9de0e439a5'),('b8a01b31-9106-4494-8e05-0da973bbb5bd',420000,20,'L','4ce40715-2c70-11f1-ab0e-4a884f9d91d1','6a59cec2-eb2f-47eb-bb86-ea85403f321c'),('c1c925a9-cb1e-4409-8a80-e465d79a5837',390000,20,'XXL','4ce40715-2c70-11f1-ab0e-4a884f9d91d1','71ea26cf-3ffa-4fdd-a690-532c0a18bdbb'),('c26ea4d3-e95a-4137-8613-91cdeeb454a3',890000,15,'34','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','03225b9c-4171-4f7a-a921-6ab905613771'),('c2796a90-8df2-4c3e-a493-203560c0a2ab',490000,20,'S','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','0f26a284-1116-4b07-8c2b-fe100d30ac94'),('c66a11a2-4929-4f7e-ad59-41ad1273d941',490000,20,'XL','4ce40775-2c70-11f1-ab0e-4a884f9d91d1','ef5f994e-98e2-46d2-aa91-bea163d8bdc9'),('c6b087b3-8e27-4a2a-8dab-44586a7e1ab8',420000,20,'M','4ce40715-2c70-11f1-ab0e-4a884f9d91d1','6a59cec2-eb2f-47eb-bb86-ea85403f321c'),('c970a333-06c6-48a0-be91-3d83adf90aeb',720000,20,'XXL','4ce40775-2c70-11f1-ab0e-4a884f9d91d1','f355dd8b-321d-4ad7-9bae-3ccc8cd1cd92'),('cae0f5f5-8331-4f0f-968c-a4836992afd4',450000,20,'S','4ce3fb9f-2c70-11f1-ab0e-4a884f9d91d1','6e36ba92-740a-4e1c-8614-df9de0e439a5'),('d3bc7443-f1dc-4f39-9115-0d2f7ff3f79f',1250000,20,'M','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','15641ea0-60fd-4751-8c0b-db85c3c75ee3'),('d3c32e51-ae50-4d71-9424-5ffa0a7f6d73',500000,20,'XXL','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','736eb7cd-382f-4565-9258-aa66904719cc'),('d70209af-f059-41df-b977-77002c0dd199',390000,20,'L','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','71ea26cf-3ffa-4fdd-a690-532c0a18bdbb'),('dbbe4e13-ad4a-4458-9d31-f4aa1a65c13d',450000,20,'L','4ce3fb9f-2c70-11f1-ab0e-4a884f9d91d1','6e36ba92-740a-4e1c-8614-df9de0e439a5'),('e36a6120-2a10-4983-a55f-bdb406a2acd7',390000,20,'S','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','71ea26cf-3ffa-4fdd-a690-532c0a18bdbb'),('e47d9a2d-2a69-45d9-af89-0b22ec160229',490000,30,'M','80ac4675-2cf5-11f1-a3ee-3aabebe16bcb','b3e5cfb8-aafa-456f-926b-a8ab284db9ac'),('e58fc591-7e7e-42bc-b007-bfa138dde86e',890000,25,'32','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','03225b9c-4171-4f7a-a921-6ab905613771'),('e844af8c-587d-4686-9d1e-85daf12e596e',500000,19,'XXL','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','736eb7cd-382f-4565-9258-aa66904719cc'),('eb211f46-1263-41c5-ae0e-3dff3284bf97',390000,20,'L','4ce40715-2c70-11f1-ab0e-4a884f9d91d1','71ea26cf-3ffa-4fdd-a690-532c0a18bdbb'),('eb28a4f0-6b0f-4f9d-bd72-e38ff6a85087',650000,20,'M','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','cf3e32b6-67d4-4364-8181-ce34ab223014'),('ec463ac7-7d73-4068-92de-3a17a9d68d01',720000,20,'M','4ce40775-2c70-11f1-ab0e-4a884f9d91d1','f355dd8b-321d-4ad7-9bae-3ccc8cd1cd92'),('edb89eca-2210-4796-8fba-e815fd264712',950000,15,'32','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','565a163d-b013-455d-9b22-3eb34b0d81f0'),('eeb057d6-49b3-4592-9639-7699192925c0',420000,50,'S','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','5eae7406-a53f-4ac6-b9da-f5e148d48879'),('f0b2b0a1-6059-4257-b8d4-0535fadd1e01',490000,20,'XXL','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','0f26a284-1116-4b07-8c2b-fe100d30ac94'),('f11bae54-e569-437b-850c-14da04f89442',650000,20,'S','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','cf3e32b6-67d4-4364-8181-ce34ab223014'),('f29166c9-9d98-4e73-b114-8891de34bd28',450000,100,'S','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','7f6d7b89-83c8-45cd-90ef-8c2a575afe5c'),('f31e797b-1b98-4047-aaed-d31c60856640',490000,20,'L','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','0f26a284-1116-4b07-8c2b-fe100d30ac94'),('f749cb85-368c-40fe-9f02-ba1b7b4d9f5c',420000,20,'XL','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','6a59cec2-eb2f-47eb-bb86-ea85403f321c'),('f77c1e18-d0f9-4fa4-8432-484480c21a57',490000,20,'L','4ce40775-2c70-11f1-ab0e-4a884f9d91d1','ef5f994e-98e2-46d2-aa91-bea163d8bdc9'),('f8fb43f1-8cd3-43f7-81f9-bc0f2ede39c2',490000,20,'XL','4ce402da-2c70-11f1-ab0e-4a884f9d91d1','0f26a284-1116-4b07-8c2b-fe100d30ac94'),('fb1013e3-5751-4d3f-85c7-a67b99c461e8',620000,20,'XXL','4ce4063f-2c70-11f1-ab0e-4a884f9d91d1','819d10e0-3aed-4bd6-babc-4b04f091450f'),('fb3a8b94-96c2-4f41-af7d-01a964e75cd9',390000,20,'L','4ce406ab-2c70-11f1-ab0e-4a884f9d91d1','71ea26cf-3ffa-4fdd-a690-532c0a18bdbb');
/*!40000 ALTER TABLE `product_variant` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role`
--

DROP TABLE IF EXISTS `role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role` (
  `name` varchar(255) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role`
--

LOCK TABLES `role` WRITE;
/*!40000 ALTER TABLE `role` DISABLE KEYS */;
INSERT INTO `role` VALUES ('ADMIN','Admin role'),('USER','User role');
/*!40000 ALTER TABLE `role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_permissions`
--

DROP TABLE IF EXISTS `role_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_permissions` (
  `role_name` varchar(255) NOT NULL,
  `permissions_name` varchar(255) NOT NULL,
  PRIMARY KEY (`role_name`,`permissions_name`),
  KEY `FKf5aljih4mxtdgalvr7xvngfn1` (`permissions_name`),
  CONSTRAINT `FKcppvu8fk24eqqn6q4hws7ajux` FOREIGN KEY (`role_name`) REFERENCES `role` (`name`),
  CONSTRAINT `FKf5aljih4mxtdgalvr7xvngfn1` FOREIGN KEY (`permissions_name`) REFERENCES `permission` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_permissions`
--

LOCK TABLES `role_permissions` WRITE;
/*!40000 ALTER TABLE `role_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `role_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id` varchar(255) NOT NULL,
  `city` varchar(255) DEFAULT NULL,
  `created_at` datetime(6) DEFAULT NULL,
  `dob` date DEFAULT NULL,
  `first_name` varchar(255) DEFAULT NULL,
  `last_name` varchar(255) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKsb8bbouer5wak8vyiiy4pf2bx` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES ('07c285c3-0137-4e5b-81b0-08e90be3f15e',NULL,'2026-03-31 02:36:15.224686',NULL,NULL,NULL,'$2a$10$xe.ab7t/I2jbnBLDdHeyCeblCRYJYEJ3xw7NV08.wLZYX0pCgU9/a','admin'),('160e5257-a950-4ed6-9980-f6e791a7fcb7','string','2026-04-10 04:46:36.983000','2026-04-10','string','string','$2a$10$FTg1gXy.gcHSP6Eqxj08Q.WeBJY7PQ8ki6m5akhelg/x1bgv7F9XC','string'),('344fa60d-883c-4204-87c8-2701825888f2','string','2026-03-31 10:58:42.295724','2026-03-31','string','string','$2a$10$LScqqY/pNCsu.zJfIy6dzelPr0yqmwD9sLVtqMQa6jakxCIcwKx0y','nhat1'),('4aefb227-e25f-44df-82e9-f318e351b9fe','string','2026-04-14 16:13:36.431653','2026-04-14',NULL,NULL,'$2a$10$12agJPfvWo6/JXGlinSaBeZen3tNVAzdfqMopr0NCjn3dhz03XFdi','nhat2');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_roles`
--

DROP TABLE IF EXISTS `user_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_roles` (
  `user_id` varchar(255) NOT NULL,
  `roles_name` varchar(255) NOT NULL,
  PRIMARY KEY (`user_id`,`roles_name`),
  KEY `FK6pmbiap985ue1c0qjic44pxlc` (`roles_name`),
  CONSTRAINT `FK55itppkw3i07do3h7qoclqd4k` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`),
  CONSTRAINT `FK6pmbiap985ue1c0qjic44pxlc` FOREIGN KEY (`roles_name`) REFERENCES `role` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_roles`
--

LOCK TABLES `user_roles` WRITE;
/*!40000 ALTER TABLE `user_roles` DISABLE KEYS */;
INSERT INTO `user_roles` VALUES ('07c285c3-0137-4e5b-81b0-08e90be3f15e','ADMIN'),('160e5257-a950-4ed6-9980-f6e791a7fcb7','USER'),('344fa60d-883c-4204-87c8-2701825888f2','USER'),('4aefb227-e25f-44df-82e9-f318e351b9fe','USER');
/*!40000 ALTER TABLE `user_roles` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-26 22:32:59
