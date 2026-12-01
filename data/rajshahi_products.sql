-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: db
-- Generation Time: Dec 01, 2026 at 09:36 AM
-- Server version: 8.0.46
-- PHP Version: 8.3.37

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `new_pos_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint UNSIGNED NOT NULL,
  `tenant_id` char(36) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `main_product_id` bigint UNSIGNED DEFAULT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `product_code` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `barcode_symbol` int DEFAULT '1',
  `expiry_date` date DEFAULT NULL,
  `product_category_id` bigint UNSIGNED NOT NULL,
  `brand_id` bigint UNSIGNED NOT NULL,
  `product_cost` double NOT NULL,
  `product_price` double NOT NULL,
  `product_unit` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sale_unit` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `purchase_unit` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `stock_alert` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `quantity_limit` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `order_tax` double DEFAULT NULL,
  `tax_type` enum('1','2') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `tenant_id`, `main_product_id`, `name`, `code`, `product_code`, `barcode_symbol`, `expiry_date`, `product_category_id`, `brand_id`, `product_cost`, `product_price`, `product_unit`, `sale_unit`, `purchase_unit`, `stock_alert`, `quantity_limit`, `order_tax`, `tax_type`, `notes`, `created_at`, `updated_at`) VALUES
(870, '6185fc1f-0280-448f-a937-8069fb2805b5', 882, 'Aplick 2 pich', 'RAJ - 32', 'RAJ - 32', 0, NULL, 49, 4, 1890, 1890, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-16 14:52:26', '2026-07-16 14:52:26'),
(1168, '6185fc1f-0280-448f-a937-8069fb2805b5', 1180, 'BORO PLATE 3 POD', 'RAJ - 87', 'RAJ - 87', 0, NULL, 145, 4, 105, 105, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-06 12:31:57', '2026-08-06 12:31:57'),
(482, '6185fc1f-0280-448f-a937-8069fb2805b5', 494, 'ROYL LONG WALLET', 'RAJ -1', 'RAJ -1', 0, NULL, 17, 12, 1550, 1550, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-05 10:35:47', '2026-07-05 10:35:47'),
(493, '6185fc1f-0280-448f-a937-8069fb2805b5', 505, 'RANS REVERSE BELT', 'RAJ -1 2', 'RAJ -1 2', 0, NULL, 18, 12, 950, 950, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-05 11:07:48', '2026-07-05 11:07:48'),
(491, '6185fc1f-0280-448f-a937-8069fb2805b5', 503, 'RANS JET BLACK', 'RAJ -10', 'RAJ -10', 0, NULL, 90, 12, 950, 950, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-05 11:00:00', '2026-07-05 11:00:00'),
(1190, '6185fc1f-0280-448f-a937-8069fb2805b5', 1202, 'SOUP CHAMOCH', 'RAJ -100', 'RAJ -100', 0, NULL, 145, 4, 35, 35, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-06 14:00:52', '2026-08-06 14:00:52'),
(1191, '6185fc1f-0280-448f-a937-8069fb2805b5', 1203, 'BATNA  KAT', 'RAJ -101', 'RAJ -101', 0, NULL, 145, 4, 120, 120, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-06 14:02:59', '2026-08-06 14:02:59'),
(1192, '6185fc1f-0280-448f-a937-8069fb2805b5', 1204, 'MURI', 'RAJ -102', 'RAJ -102', 0, NULL, 38, 4, 105, 105, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-06 14:07:27', '2026-08-06 14:07:27'),
(1218, '6185fc1f-0280-448f-a937-8069fb2805b5', 1230, 'chal vaja', 'RAJ -103', 'RAJ -103', 0, NULL, 38, 4, 110, 110, '5', '5', '5', '18', NULL, NULL, '1', NULL, '2026-08-24 14:56:50', '2026-08-24 14:56:50'),
(1219, '6185fc1f-0280-448f-a937-8069fb2805b5', 1231, 'NAKSHI KATHA', 'RAJ -104', 'RAJ -104', 0, NULL, 49, 4, 8400, 8400, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-24 15:08:36', '2026-08-24 15:08:36'),
(1220, '6185fc1f-0280-448f-a937-8069fb2805b5', 1232, '2 PICH', 'RAJ -105', 'RAJ -105', 0, NULL, 49, 4, 2160, 2160, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-24 15:10:11', '2026-08-24 15:10:11'),
(1221, '6185fc1f-0280-448f-a937-8069fb2805b5', 1233, 'One pich', 'RAJ -106', 'RAJ -106', 0, NULL, 49, 4, 1080, 1080, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-24 15:11:43', '2026-08-24 15:11:43'),
(1222, '6185fc1f-0280-448f-a937-8069fb2805b5', 1234, 'one pich', 'RAJ -107', 'RAJ -107', 0, NULL, 49, 4, 1050, 1050, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-24 15:13:57', '2026-08-24 15:13:57'),
(1223, '6185fc1f-0280-448f-a937-8069fb2805b5', 1235, '2 PICH', 'RAJ -108', 'RAJ -108', 0, NULL, 49, 4, 2350, 2350, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-24 15:16:13', '2026-08-24 15:16:13'),
(1224, '6185fc1f-0280-448f-a937-8069fb2805b5', 1236, '3 PICH', 'RAJ -109', 'RAJ -109', 0, NULL, 49, 4, 2350, 2350, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-24 15:17:33', '2026-08-24 15:17:33'),
(492, '6185fc1f-0280-448f-a937-8069fb2805b5', 504, 'RANS  MESH BELT', 'RAJ -11', 'RAJ -11', 0, NULL, 90, 12, 1100, 1100, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-05 11:06:28', '2026-07-05 11:06:28'),
(1225, '6185fc1f-0280-448f-a937-8069fb2805b5', 1237, 'VOYEL 3 pich', 'RAJ -110', 'RAJ -110', 0, NULL, 49, 4, 1560, 1560, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-24 15:20:53', '2026-08-24 15:20:53'),
(1226, '6185fc1f-0280-448f-a937-8069fb2805b5', 1238, 'Gujrati 3 pich', 'RAJ -111', 'RAJ -111', 0, NULL, 49, 4, 1820, 1820, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-24 15:22:59', '2026-08-24 15:22:59'),
(1227, '6185fc1f-0280-448f-a937-8069fb2805b5', 1239, 'Applick 2 pich', 'RAJ -112', 'RAJ -112', 0, NULL, 49, 4, 1820, 1820, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-24 15:28:18', '2026-08-24 15:28:18'),
(1228, '6185fc1f-0280-448f-a937-8069fb2805b5', 1240, 'Kusi par 2 pich pride', 'RAJ -113', 'RAJ -113', 0, NULL, 49, 4, 1820, 1820, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-24 15:29:56', '2026-08-24 15:29:56'),
(1229, '6185fc1f-0280-448f-a937-8069fb2805b5', 1241, 'Bed cover nokshi', 'RAJ -114', 'RAJ -114', 0, NULL, 49, 4, 1820, 1820, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-24 15:32:08', '2026-08-24 15:32:08'),
(1230, '6185fc1f-0280-448f-a937-8069fb2805b5', 1242, '1 pich', 'RAJ -115', 'RAJ -115', 0, NULL, 49, 4, 760, 760, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-24 15:34:57', '2026-08-24 15:34:57'),
(494, '6185fc1f-0280-448f-a937-8069fb2805b5', 506, 'RANS MINOR COMBO', 'RAJ -13', 'RAJ -13', 0, NULL, 90, 12, 2225, 2225, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-05 11:09:16', '2026-07-05 11:09:16'),
(495, '6185fc1f-0280-448f-a937-8069fb2805b5', 507, 'RANS MEGA COMBO', 'RAJ -14', 'RAJ -14', 0, NULL, 90, 12, 3300, 3300, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-05 11:10:43', '2026-07-05 11:10:43'),
(497, '6185fc1f-0280-448f-a937-8069fb2805b5', 509, 'SOTO RONJI 3*5', 'RAJ -18', 'RAJ -18', 0, NULL, 91, 4, 2080, 2080, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-05 11:19:39', '2026-07-05 11:19:39'),
(498, '6185fc1f-0280-448f-a937-8069fb2805b5', 510, 'TABLE MATT PRINT', 'RAJ -19', 'RAJ -19', 0, NULL, 91, 4, 975, 975, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-05 11:21:18', '2026-07-05 11:21:18'),
(483, '6185fc1f-0280-448f-a937-8069fb2805b5', 495, 'Rans Elegant', 'RAJ -2', 'RAJ -2', 0, NULL, 17, 12, 1300, 1300, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-05 10:39:53', '2026-07-05 10:39:53'),
(499, '6185fc1f-0280-448f-a937-8069fb2805b5', 511, 'TABLE MATT JAMDANI', 'RAJ -20', 'RAJ -20', 0, NULL, 91, 4, 1270, 1270, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-05 11:23:57', '2026-07-05 11:23:57'),
(500, '6185fc1f-0280-448f-a937-8069fb2805b5', 512, 'ROUND MATT 36 INCH', 'RAJ -21', 'RAJ -21', 0, NULL, 91, 4, 1235, 1235, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-05 11:25:31', '2026-07-05 11:25:31'),
(501, '6185fc1f-0280-448f-a937-8069fb2805b5', 513, 'ROUND MATT 11 INCH', 'RAJ -22', 'RAJ -22', 0, NULL, 91, 4, 130, 130, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-05 11:28:11', '2026-07-05 11:28:11'),
(502, '6185fc1f-0280-448f-a937-8069fb2805b5', 514, 'SOTO RONJI 2*3 INCH', 'RAJ -23', 'RAJ -23', 0, NULL, 91, 4, 715, 715, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-05 11:33:11', '2026-07-05 11:33:11'),
(503, '6185fc1f-0280-448f-a937-8069fb2805b5', 515, 'PAPOSH 18*24', 'RAJ -24', 'RAJ -24', 0, NULL, 91, 4, 430, 430, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-05 11:35:10', '2026-07-05 11:35:10'),
(504, '6185fc1f-0280-448f-a937-8069fb2805b5', 516, 'PAPOSH 18*28', 'RAJ -25', 'RAJ -25', 0, NULL, 91, 4, 490, 490, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-05 11:37:22', '2026-07-05 11:37:22'),
(505, '6185fc1f-0280-448f-a937-8069fb2805b5', 517, 'TABLE RANAR', 'RAJ -26', 'RAJ -26', 0, NULL, 91, 4, 870, 870, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-05 11:39:00', '2026-07-05 11:39:00'),
(506, '6185fc1f-0280-448f-a937-8069fb2805b5', 518, 'WALL MATT', 'RAJ -27', 'RAJ -27', 0, NULL, 91, 4, 1980, 1980, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-05 11:41:05', '2026-07-05 11:41:05'),
(866, '6185fc1f-0280-448f-a937-8069fb2805b5', 878, '3 pich', 'RAJ -28', 'RAJ -28', 0, NULL, 49, 4, 1560, 1560, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-16 14:45:36', '2026-07-16 14:45:36'),
(867, '6185fc1f-0280-448f-a937-8069fb2805b5', 879, '2 pich', 'RAJ -29', 'RAJ -29', 0, NULL, 49, 4, 1560, 1560, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-16 14:47:25', '2026-07-16 14:47:25'),
(484, '6185fc1f-0280-448f-a937-8069fb2805b5', 496, 'RANS PRIME', 'RAJ -3', 'RAJ -3', 0, NULL, 17, 12, 1550, 1550, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-05 10:41:20', '2026-07-05 10:41:20'),
(868, '6185fc1f-0280-448f-a937-8069fb2805b5', 880, 'Nokshi bed cover', 'RAJ -30', 'RAJ -30', 0, NULL, 49, 4, 1850, 1850, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-16 14:49:01', '2026-07-16 14:49:01'),
(869, '6185fc1f-0280-448f-a937-8069fb2805b5', 881, 'Gujrati 3 pich', 'RAJ -31', 'RAJ -31', 0, NULL, 49, 4, 1890, 1890, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-16 14:50:41', '2026-07-16 14:50:41'),
(871, '6185fc1f-0280-448f-a937-8069fb2805b5', 883, 'Nokshi katha (jamalpur)', 'RAJ -33', 'RAJ -33', 0, NULL, 49, 4, 3280, 3280, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-16 14:56:00', '2026-07-16 14:56:00'),
(1156, '6185fc1f-0280-448f-a937-8069fb2805b5', 1168, 'Supari pata plate', 'RAJ -34', 'RAJ -34', 0, NULL, 91, 4, 150, 150, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-06 10:40:18', '2026-08-06 10:40:18'),
(1157, '6185fc1f-0280-448f-a937-8069fb2805b5', 1169, 'Khadi  2 pich', 'RAJ -35', 'RAJ -35', 0, NULL, 49, 4, 2870, 2870, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-06 10:47:54', '2026-08-06 10:47:54'),
(1158, '6185fc1f-0280-448f-a937-8069fb2805b5', 1170, 'Semi bolaka 3 pich', 'RAJ -36', 'RAJ -36', 0, NULL, 49, 4, 3250, 3250, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-06 10:50:02', '2026-08-06 10:50:02'),
(1159, '6185fc1f-0280-448f-a937-8069fb2805b5', 1171, 'Bexi 2 pich', 'RAJ -37', 'RAJ -37', 0, NULL, 49, 4, 3120, 3120, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-06 10:51:49', '2026-08-06 10:51:49'),
(1160, '6185fc1f-0280-448f-a937-8069fb2805b5', 1172, 'Bed sheet', 'RAJ -38', 'RAJ -38', 0, NULL, 49, 4, 4160, 4160, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-06 10:57:06', '2026-08-06 10:57:06'),
(872, '6185fc1f-0280-448f-a937-8069fb2805b5', 884, 'Nokshi katha (jessore)', 'RAJ -39', 'RAJ -39', 0, NULL, 49, 4, 4810, 4810, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-16 15:07:43', '2026-07-16 15:07:43'),
(485, '6185fc1f-0280-448f-a937-8069fb2805b5', 497, 'RANS NAVARRO', 'RAJ -4', 'RAJ -4', 0, NULL, 17, 12, 1300, 1300, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-05 10:42:56', '2026-07-05 10:42:56'),
(1154, '6185fc1f-0280-448f-a937-8069fb2805b5', 1166, 'MURI', 'RAJ -40', 'RAJ -40', 0, NULL, 38, 10, 105, 105, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-06 10:35:37', '2026-08-06 10:35:37'),
(1155, '6185fc1f-0280-448f-a937-8069fb2805b5', 1167, 'CHAL VAJA', 'RAJ -41', 'RAJ -41', 0, NULL, 38, 10, 110, 110, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-06 10:37:06', '2026-08-06 10:37:06'),
(486, '6185fc1f-0280-448f-a937-8069fb2805b5', 498, 'RANS SUPREMME', 'RAJ -5', 'RAJ -5', 0, NULL, 17, 12, 1500, 1550, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-05 10:48:54', '2026-07-05 10:48:54'),
(487, '6185fc1f-0280-448f-a937-8069fb2805b5', 499, 'RANS AURA SHORT WALLET', 'RAJ -6', 'RAJ -6', 0, NULL, 17, 12, 950, 950, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-05 10:50:57', '2026-07-05 10:50:57'),
(488, '6185fc1f-0280-448f-a937-8069fb2805b5', 500, 'RANS TACTIQ', 'RAJ -7', 'RAJ -7', 0, NULL, 17, 12, 520, 520, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-05 10:52:15', '2026-07-05 10:52:15'),
(489, '6185fc1f-0280-448f-a937-8069fb2805b5', 501, 'RANS HOLDET', 'RAJ -8', 'RAJ -8', 0, NULL, 90, 12, 450, 450, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-05 10:54:00', '2026-07-05 10:54:00'),
(1161, '6185fc1f-0280-448f-a937-8069fb2805b5', 1173, 'MUG', 'RAJ -84', 'RAJ -84', 0, NULL, 145, 4, 55, 55, '5', '5', '5', '30', NULL, NULL, '1', NULL, '2026-08-06 11:23:02', '2026-08-06 11:23:02'),
(1162, '6185fc1f-0280-448f-a937-8069fb2805b5', 1174, 'CUP PIRICH', 'RAJ -85', 'RAJ -85', 0, NULL, 145, 4, 55, 55, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-06 11:25:41', '2026-08-06 11:25:41'),
(1165, '6185fc1f-0280-448f-a937-8069fb2805b5', 1177, 'KOYEL BATI', 'RAJ -86', 'RAJ -86', 0, NULL, 145, 4, 65, 65, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-06 12:24:23', '2026-08-06 12:24:23'),
(1170, '6185fc1f-0280-448f-a937-8069fb2805b5', 1182, 'MEDIUM PLATE', 'RAJ -88', 'RAJ -88', 0, NULL, 145, 4, 90, 90, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-06 12:37:55', '2026-08-06 12:37:55'),
(1174, '6185fc1f-0280-448f-a937-8069fb2805b5', 1186, 'KOLOM DANI 3 POD', 'RAJ -89', 'RAJ -89', 0, NULL, 145, 4, 30, 30, '5', '5', '5', '30', NULL, NULL, '1', NULL, '2026-08-06 13:15:53', '2026-08-06 13:15:53'),
(490, '6185fc1f-0280-448f-a937-8069fb2805b5', 502, 'CORCO BELT', 'RAJ -9', 'RAJ -9', 0, NULL, 90, 12, 1100, 1100, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-05 10:55:18', '2026-07-05 10:55:18'),
(1176, '6185fc1f-0280-448f-a937-8069fb2805b5', 1188, '5 BATI SET', 'RAJ -90', 'RAJ -90', 0, NULL, 145, 4, 350, 350, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-06 13:17:36', '2026-08-06 13:17:36'),
(1177, '6185fc1f-0280-448f-a937-8069fb2805b5', 1189, '4 BATI SET', 'RAJ -91', 'RAJ -91', 0, NULL, 145, 4, 260, 260, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-06 13:20:26', '2026-08-06 13:20:26'),
(1179, '6185fc1f-0280-448f-a937-8069fb2805b5', 1191, '3 BATI SET', 'RAJ -92', 'RAJ -92', 0, NULL, 145, 4, 180, 180, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-06 13:23:01', '2026-08-06 13:23:01'),
(1180, '6185fc1f-0280-448f-a937-8069fb2805b5', 1192, '2 BATI SET', 'RAJ -93', 'RAJ -93', 0, NULL, 145, 4, 90, 90, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-06 13:24:32', '2026-08-06 13:24:32'),
(1184, '6185fc1f-0280-448f-a937-8069fb2805b5', 1196, 'SOUP BATI 2 POD SINGLE', 'RAJ -94', 'RAJ -94', 0, NULL, 145, 4, 30, 30, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-06 13:47:29', '2026-08-06 13:47:29'),
(1185, '6185fc1f-0280-448f-a937-8069fb2805b5', 1197, 'BORO FULDANI', 'RAJ -95', 'RAJ -95', 0, NULL, 145, 4, 140, 140, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-06 13:52:00', '2026-08-06 13:52:00'),
(1186, '6185fc1f-0280-448f-a937-8069fb2805b5', 1198, 'WALL SOPICH FRAME', 'RAJ -96', 'RAJ -96', 0, NULL, 145, 4, 700, 700, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-06 13:54:02', '2026-08-06 13:54:02'),
(1187, '6185fc1f-0280-448f-a937-8069fb2805b5', 1199, 'LOBON BATI', 'RAJ -97', 'RAJ -97', 0, NULL, 145, 4, 70, 70, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-06 13:55:24', '2026-08-06 13:55:24'),
(1188, '6185fc1f-0280-448f-a937-8069fb2805b5', 1200, 'GLASS', 'RAJ -98', 'RAJ -98', 0, NULL, 145, 4, 45, 45, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-06 13:56:57', '2026-08-06 13:56:57'),
(1189, '6185fc1f-0280-448f-a937-8069fb2805b5', 1201, 'BORO CHAMOCH 3 POD', 'RAJ -99', 'RAJ -99', 0, NULL, 145, 4, 55, 55, '5', '5', '5', NULL, NULL, NULL, '1', NULL, '2026-08-06 13:59:34', '2026-08-06 13:59:34'),
(496, '6185fc1f-0280-448f-a937-8069fb2805b5', 508, 'SHOTO RONJI 4*6 INCH BORO', 'RAJ-17', 'RAJ-17', 0, NULL, 91, 4, 3510, 3510, '5', '5', '5', NULL, NULL, NULL, '2', NULL, '2026-07-05 11:18:15', '2026-07-05 11:18:15');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `products_product_category_id_foreign` (`product_category_id`),
  ADD KEY `products_brand_id_foreign` (`brand_id`),
  ADD KEY `products_main_product_id_foreign` (`main_product_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1304;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_brand_id_foreign` FOREIGN KEY (`brand_id`) REFERENCES `brands` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `products_main_product_id_foreign` FOREIGN KEY (`main_product_id`) REFERENCES `main_products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `products_product_category_id_foreign` FOREIGN KEY (`product_category_id`) REFERENCES `product_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
