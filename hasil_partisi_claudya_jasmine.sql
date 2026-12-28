/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.11.20-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: db_sewa_kostum
-- ------------------------------------------------------
-- Server version	10.11.20-MariaDB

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
-- Table structure for table `penyewaan_range`
--

DROP TABLE IF EXISTS `penyewaan_range`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `penyewaan_range` (
  `id_penyewaan` int(11) NOT NULL AUTO_INCREMENT,
  `id_pelanggan` int(11) NOT NULL,
  `tgl_sewa` date NOT NULL,
  `total_biaya` decimal(12,2) NOT NULL,
  `status` varchar(20) NOT NULL,
  PRIMARY KEY (`id_penyewaan`,`tgl_sewa`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
 PARTITION BY RANGE (year(`tgl_sewa`))
(PARTITION `p2025` VALUES LESS THAN (2026) ENGINE = InnoDB,
 PARTITION `p2026` VALUES LESS THAN (2027) ENGINE = InnoDB,
 PARTITION `p2027` VALUES LESS THAN (2028) ENGINE = InnoDB,
 PARTITION `pmax` VALUES LESS THAN MAXVALUE ENGINE = InnoDB);
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `penyewaan_range`
--

LOCK TABLES `penyewaan_range` WRITE;
/*!40000 ALTER TABLE `penyewaan_range` DISABLE KEYS */;
INSERT INTO `penyewaan_range` VALUES
(5,3,'2025-01-05',100000.00,'Dikembalikan'),
(6,1,'2025-11-30',300000.00,'Dikembalikan'),
(1,1,'2026-12-10',420000.00,'Disewa'),
(2,2,'2026-12-11',180000.00,'Disewa'),
(7,3,'2027-02-14',180000.00,'Disewa');
/*!40000 ALTER TABLE `penyewaan_range` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pembayaran_list`
--

DROP TABLE IF EXISTS `pembayaran_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pembayaran_list` (
  `id_pembayaran` int(11) NOT NULL AUTO_INCREMENT,
  `id_penyewaan` int(11) NOT NULL,
  `metode_bayar` varchar(10) NOT NULL,
  `jumlah_bayar` decimal(12,2) NOT NULL,
  PRIMARY KEY (`id_pembayaran`,`metode_bayar`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
 PARTITION BY LIST  COLUMNS(`metode_bayar`)
(PARTITION `p_tunai` VALUES IN ('Tunai') ENGINE = InnoDB,
 PARTITION `p_transfer` VALUES IN ('Transfer') ENGINE = InnoDB,
 PARTITION `p_qris` VALUES IN ('QRIS') ENGINE = InnoDB);
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pembayaran_list`
--

LOCK TABLES `pembayaran_list` WRITE;
/*!40000 ALTER TABLE `pembayaran_list` DISABLE KEYS */;
INSERT INTO `pembayaran_list` VALUES
(2,2,'Tunai',90000.00),
(4,4,'Tunai',240000.00),
(1,1,'Transfer',420000.00);
/*!40000 ALTER TABLE `pembayaran_list` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pelanggan_hash`
--

DROP TABLE IF EXISTS `pelanggan_hash`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pelanggan_hash` (
  `id_pelanggan` int(11) NOT NULL AUTO_INCREMENT,
  `nama_pelanggan` varchar(100) NOT NULL,
  `no_telepon` varchar(15) NOT NULL,
  PRIMARY KEY (`id_pelanggan`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
 PARTITION BY HASH (`id_pelanggan`)
PARTITIONS 3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pelanggan_hash`
--

LOCK TABLES `pelanggan_hash` WRITE;
/*!40000 ALTER TABLE `pelanggan_hash` DISABLE KEYS */;
INSERT INTO `pelanggan_hash` VALUES
(3,'Salsa Putri','081234567803'),
(6,'Bumi Pratama','081234567806'),
(1,'Rina Aprilia','081234567801'),
(4,'Lily Moncy','081234567804'),
(7,'Maya Bulan','081234567807'),
(2,'Dimas Pratama','081234567802'),
(5,'Citra Lestari','081234567805'),
(8,'Adam Xavier','081234567808');
/*!40000 ALTER TABLE `pelanggan_hash` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kostum_key`
--

DROP TABLE IF EXISTS `kostum_key`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `kostum_key` (
  `id_kostum` int(11) NOT NULL,
  `nama_kostum` varchar(100) NOT NULL,
  `harga_sewa` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_kostum`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
 PARTITION BY KEY (`id_kostum`)
PARTITIONS 3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kostum_key`
--

LOCK TABLES `kostum_key` WRITE;
/*!40000 ALTER TABLE `kostum_key` DISABLE KEYS */;
INSERT INTO `kostum_key` VALUES
(4,'Kostum Spider-Man',90000.00),
(5,'Jubah Hu Tao',100000.00),
(1,'Kimono Nezuko',75000.00),
(2,'Seragam Survey Corps',65000.00),
(3,'Armor Raiden Shogun',120000.00);
/*!40000 ALTER TABLE `kostum_key` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `penyewaan_sub`
--

DROP TABLE IF EXISTS `penyewaan_sub`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `penyewaan_sub` (
  `id_penyewaan` int(11) NOT NULL,
  `tgl_sewa` date NOT NULL,
  `total_biaya` decimal(12,2) NOT NULL,
  PRIMARY KEY (`id_penyewaan`,`tgl_sewa`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci
 PARTITION BY RANGE (year(`tgl_sewa`))
SUBPARTITION BY HASH (month(`tgl_sewa`))
SUBPARTITIONS 2
(PARTITION `p2025` VALUES LESS THAN (2026) ENGINE = InnoDB,
 PARTITION `p2026` VALUES LESS THAN (2027) ENGINE = InnoDB,
 PARTITION `pmax` VALUES LESS THAN MAXVALUE ENGINE = InnoDB);
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `penyewaan_sub`
--

LOCK TABLES `penyewaan_sub` WRITE;
/*!40000 ALTER TABLE `penyewaan_sub` DISABLE KEYS */;
INSERT INTO `penyewaan_sub` VALUES
(4,'2024-08-20',240000.00),
(3,'2024-03-15',150000.00),
(5,'2025-01-05',100000.00),
(6,'2025-11-30',300000.00),
(1,'2026-12-10',420000.00),
(2,'2026-12-11',180000.00),
(7,'2027-02-14',180000.00);
/*!40000 ALTER TABLE `penyewaan_sub` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-27 22:37:26
