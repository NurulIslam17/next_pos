-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: db
-- Generation Time: Dec 01, 2026 at 11:11 AM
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
(1338, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 1350, 'Nokshi Katha', 'RN26112682', 'RN26112682', 1, NULL, 21, 5, 8400, 8400, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-11-26 14:38:00', '2026-11-26 14:38:00'),
(1344, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 1356, 'Monipuri Gamsa', 'RN26113462', 'RN26113462', 1, NULL, 146, 5, 270, 270, '6', '6', '6', '10', NULL, NULL, '2', NULL, '2026-11-30 15:20:12', '2026-11-30 15:20:12'),
(1339, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 1351, '2-pic', 'RN26114855', 'RN26114855', 1, NULL, 75, 5, 2160, 2160, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-11-26 14:43:20', '2026-11-26 14:43:20'),
(1340, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 1352, '1 pic', 'RN26116793', 'RN26116793', 1, NULL, 151, 5, 1080, 1080, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-11-26 14:45:01', '2026-11-26 14:45:01'),
(1360, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 1372, 'মিডিয়াম ফুলদানী', 'RN26121646', 'RN26121646', 1, NULL, 152, 5, 90, 90, '6', '6', '6', '20', NULL, NULL, '2', NULL, '2026-12-01 10:59:51', '2026-12-01 10:59:51'),
(1361, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 1373, 'গোল শো-পিচ', 'RN26122198', 'RN26122198', 1, NULL, 152, 5, 45, 45, '6', '6', '6', '20', NULL, NULL, '2', NULL, '2026-12-01 11:00:58', '2026-12-01 11:00:58'),
(1357, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 1369, 'খারা পাতিল', 'RN26122281', 'RN26122281', 1, NULL, 152, 5, 110, 110, '6', '6', '6', '10', NULL, NULL, '2', NULL, '2026-12-01 10:56:42', '2026-12-01 10:56:42'),
(1362, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 1374, 'পা-ঘসা', 'RN26122838', 'RN26122838', 1, NULL, 152, 5, 20, 20, '6', '6', '6', '100', NULL, NULL, '2', NULL, '2026-12-01 11:01:50', '2026-12-01 11:01:50'),
(1358, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 1370, '৪ বাটি সেট', 'RN26123061', 'RN26123061', 1, NULL, 152, 5, 225, 225, '6', '6', '6', '25', NULL, NULL, '2', NULL, '2026-12-01 10:57:46', '2026-12-01 10:57:46'),
(1353, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 1365, 'কারি পাতিল ৩সেট', 'RN26123129', 'RN26123129', 1, NULL, 152, 5, 430, 430, '6', '6', '6', '10', NULL, NULL, '2', NULL, '2026-12-01 10:34:23', '2026-12-01 10:34:23'),
(1346, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 1358, 'মগ', 'RN26123954', 'RN26123954', 1, NULL, 152, 5, 70, 70, '6', '6', '6', '100', NULL, NULL, '2', NULL, '2026-12-01 10:11:36', '2026-12-01 10:11:36'),
(1350, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 1362, 'কাঠ', 'RN26124011', 'RN26124011', 1, NULL, 152, 5, 40, 40, '6', '6', '6', '50', NULL, NULL, '2', NULL, '2026-12-01 10:29:39', '2026-12-01 10:29:39'),
(1363, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 1375, 'টি-পট সেট', 'RN26124346', 'RN26124346', 1, NULL, 152, 5, 1235, 1235, '6', '6', '6', '3', NULL, NULL, '2', NULL, '2026-12-01 11:03:00', '2026-12-01 11:03:00'),
(1347, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 1359, 'গ্লাস', 'RN26124846', 'RN26124846', 1, NULL, 152, 5, 50, 50, '6', '6', '6', '50', NULL, NULL, '2', NULL, '2026-12-01 10:14:28', '2026-12-01 10:14:28'),
(1345, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 1357, 'Allahu', 'RN26125823', 'RN26125823', 1, NULL, 152, 5, 55, 55, '6', '6', '6', '10', NULL, NULL, '2', NULL, '2026-12-01 10:06:38', '2026-12-01 10:06:38'),
(1354, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 1366, 'জগ', 'RN26125838', 'RN26125838', 1, NULL, 152, 5, 185, 185, '6', '6', '6', '15', NULL, NULL, '2', NULL, '2026-12-01 10:35:23', '2026-12-01 10:35:23'),
(1364, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 1376, 'ঢাকনা বাটি', 'RN26128078', 'RN26128078', 1, NULL, 152, 5, 95, 95, '6', '6', '6', '10', NULL, NULL, '2', NULL, '2026-12-01 11:04:10', '2026-12-01 11:04:10'),
(1356, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 1368, 'বড় প্লেট', 'RN26128339', 'RN26128339', 1, NULL, 152, 5, 110, 110, '6', '6', '6', '70', NULL, NULL, '2', NULL, '2026-12-01 10:55:31', '2026-12-01 10:55:31'),
(1348, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 1360, 'কয়েলবাটি', 'RN26128656', 'RN26128656', 1, NULL, 152, 5, 60, 60, '6', '6', '6', '100', NULL, NULL, '2', NULL, '2026-12-01 10:16:13', '2026-12-01 10:16:13'),
(1349, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 1361, 'বাটনা', 'RN26128808', 'RN26128808', 1, NULL, 152, 5, 70, 70, '6', '6', '6', '100', NULL, NULL, '2', NULL, '2026-12-01 10:18:17', '2026-12-01 10:18:17'),
(1352, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 1364, 'কলমদানী', 'RN26128819', 'RN26128819', 1, NULL, 152, 5, 40, 40, '6', '6', '6', '60', NULL, NULL, '2', NULL, '2026-12-01 10:32:09', '2026-12-01 10:32:09'),
(1351, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 1363, 'কাপ-প্রিচ', 'RN26128914', 'RN26128914', 1, NULL, 152, 5, 65, 65, '6', '6', '6', '120', NULL, NULL, '2', NULL, '2026-12-01 10:30:58', '2026-12-01 10:30:58'),
(1359, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 1371, 'বড় ফুলদানী', 'RN26129510', 'RN26129510', 1, NULL, 152, 5, 140, 140, '6', '6', '6', '19', NULL, NULL, '2', NULL, '2026-12-01 10:58:48', '2026-12-01 10:58:48'),
(1355, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 1367, 'ঝুলনা টপ ৩সেট', 'RN26129626', 'RN26129626', 1, NULL, 152, 5, 300, 300, '6', '6', '6', '20', NULL, NULL, '2', NULL, '2026-12-01 10:54:33', '2026-12-01 10:54:33'),
(445, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 457, 'KASAR THALA  9\"', 'RPS-52', 'RPS-52', 0, NULL, 34, 5, 2425, 2425, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 13:56:48', '2026-07-02 13:56:48'),
(446, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 458, 'KASAR GLASH', 'RPS-53', 'RPS-53', 0, NULL, 34, 5, 1990, 1990, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 13:58:05', '2026-07-02 13:58:05'),
(447, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 459, 'KASAR GLASH', 'RPS-54', 'RPS-54', 0, NULL, 34, 5, 2230, 2230, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 13:59:22', '2026-07-02 13:59:22'),
(448, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 460, 'KASAR TOAL GLASH', 'RPS-55', 'RPS-55', 0, NULL, 34, 5, 1870, 1870, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-07-02 14:00:26', '2026-07-02 14:00:26'),
(449, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 461, 'KASAR TOAL GLASH', 'RPS-56', 'RPS-56', 0, NULL, 34, 5, 1950, 1950, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 14:01:28', '2026-07-02 14:01:28'),
(450, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 462, 'KASAR TOAL GLASH', 'RPS-57', 'RPS-57', 0, NULL, 34, 5, 1850, 1850, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 14:02:32', '2026-07-02 14:02:32'),
(451, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 463, 'PIT.BORO.MOG', 'RPS-58', 'RPS-58', 0, NULL, 89, 5, 1235, 1235, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-07-02 14:04:04', '2026-07-02 14:04:04'),
(452, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 464, 'PIT.BORO.MOG', 'RPS-59', 'RPS-59', 0, NULL, 89, 5, 1650, 1650, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 14:05:06', '2026-07-02 14:05:06'),
(453, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 465, 'PIT.BORO.MOG', 'RPS-60', 'RPS-60', 0, NULL, 89, 5, 1585, 1585, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 14:06:08', '2026-07-02 14:06:08'),
(454, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 466, 'PIT.CHOTO.MOG', 'RPS-61', 'RPS-61', 0, NULL, 89, 5, 885, 885, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-07-02 14:07:19', '2026-07-02 14:07:19'),
(455, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 467, 'PIT.CHOTO.MOG', 'RPS-62', 'RPS-62', 0, NULL, 89, 5, 865, 865, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-07-02 14:08:15', '2026-07-02 14:08:15'),
(456, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 468, 'KASAR BATI', 'RPS-63', 'RPS-63', 0, NULL, 34, 5, 1080, 1080, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 14:09:34', '2026-07-02 14:09:34'),
(457, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 469, 'KASAR BATI', 'RPS-64', 'RPS-64', 0, NULL, 34, 5, 1300, 1300, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 14:10:32', '2026-07-02 14:10:32'),
(458, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 470, 'KASAR BATI', 'RPS-65', 'RPS-65', 0, NULL, 34, 5, 1280, 1280, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 14:11:40', '2026-07-02 14:11:40'),
(459, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 471, 'PIT.THALA', 'RPS-66', 'RPS-66', 0, NULL, 89, 5, 1820, 1820, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 14:12:52', '2026-07-02 14:12:52'),
(460, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 472, 'PIT.THALA', 'RPS-67', 'RPS-67', 0, NULL, 89, 5, 1930, 1930, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 14:14:01', '2026-07-02 14:14:01'),
(461, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 473, 'PIT.THALA', 'RPS-68', 'RPS-68', 0, NULL, 89, 5, 1850, 1850, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 14:15:05', '2026-07-02 14:15:05'),
(462, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 474, 'PIT.THALA', 'RPS-69', 'RPS-69', 0, NULL, 89, 5, 1730, 1730, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 14:17:11', '2026-07-02 14:17:11'),
(463, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 475, 'PIT.GLASH', 'RPS-70', 'RPS-70', 0, NULL, 89, 5, 1435, 1435, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 14:19:43', '2026-07-02 14:19:43'),
(464, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 476, 'PIT.GLASH', 'RPS-71', 'RPS-71', 0, NULL, 89, 5, 1465, 1465, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 14:21:46', '2026-07-02 14:21:46'),
(465, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 477, 'PIT.GLASH', 'RPS-72', 'RPS-72', 0, NULL, 89, 5, 1180, 1180, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 14:23:11', '2026-07-02 14:23:11'),
(466, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 478, 'PIT.BATI', 'RPS-73', 'RPS-73', 0, NULL, 89, 5, 1080, 1080, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-07-02 14:25:22', '2026-07-02 14:25:22'),
(467, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 479, 'PIT.BATI', 'RPS-74', 'RPS-74', 0, NULL, 89, 5, 1025, 1025, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 14:27:14', '2026-07-02 14:27:14'),
(468, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 480, 'PIT.BATI', 'RPS-75', 'RPS-75', 0, NULL, 89, 5, 1115, 1115, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 14:30:36', '2026-07-02 14:30:36'),
(469, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 481, 'PIT.BATI', 'RPS-76', 'RPS-76', 0, NULL, 89, 5, 1045, 1045, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 14:32:39', '2026-07-02 14:32:39'),
(470, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 482, 'PIT.BATI', 'RPS-77', 'RPS-77', 0, NULL, 89, 5, 1130, 1130, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 14:34:41', '2026-07-02 14:34:41'),
(471, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 483, 'TREE', 'RPS-78', 'RPS-78', 0, NULL, 89, 5, 85, 85, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 14:36:33', '2026-07-02 14:36:33'),
(472, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 484, 'FULDANI', 'RPS-79', 'RPS-79', 0, NULL, 83, 5, 110, 110, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 15:15:14', '2026-07-02 15:15:14'),
(473, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 485, 'JUELARY BOX', 'RPS-80', 'RPS-80', 0, NULL, 83, 5, 100, 100, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 15:16:28', '2026-07-02 15:16:28'),
(474, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 486, 'SONGKHO', 'RPS-81', 'RPS-81', 0, NULL, 83, 5, 170, 170, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 15:17:39', '2026-07-02 15:17:39'),
(475, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 487, 'PODDO', 'RPS-82', 'RPS-82', 0, NULL, 83, 5, 100, 100, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 15:19:54', '2026-07-02 15:19:54'),
(476, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 488, 'PUTUL', 'RPS-83', 'RPS-83', 0, NULL, 83, 5, 130, 130, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 15:20:56', '2026-07-02 15:20:56'),
(477, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 489, 'STAR TRE', 'RPS-84', 'RPS-84', 0, NULL, 83, 5, 85, 85, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-07-02 15:21:59', '2026-07-02 15:21:59'),
(478, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 490, 'NOUKA', 'RPS-85', 'RPS-85', 0, NULL, 83, 5, 100, 100, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 15:23:07', '2026-07-02 15:23:07'),
(479, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 491, 'KOSTAR', 'RPS-86', 'RPS-86', 0, NULL, 83, 5, 65, 65, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-07-02 15:24:06', '2026-07-02 15:24:06'),
(136, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 148, 'Royal Long Wallet', 'RPS1', 'RPS1', 0, NULL, 19, 5, 1550, 1550, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-06-28 14:46:22', '2026-06-28 14:46:22'),
(145, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 157, 'Black Belt', 'RPS10', 'RPS10', 0, NULL, 20, 5, 990, 990, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-06-28 15:06:11', '2026-06-28 15:06:11'),
(146, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 158, 'Mesh Belt', 'RPS11', 'RPS11', 0, NULL, 20, 5, 1150, 1150, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-06-28 15:12:50', '2026-06-28 15:12:50'),
(147, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 159, 'Reverse Belt', 'RPS12', 'RPS12', 0, NULL, 20, 5, 950, 950, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-06-28 15:13:48', '2026-06-28 15:13:48'),
(148, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 160, 'Small Combo', 'RPS13', 'RPS13', 0, NULL, 69, 5, 2225, 2225, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-06-28 15:15:47', '2026-06-28 15:15:47'),
(149, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 161, 'Big Combo', 'RPS14', 'RPS14', 0, NULL, 69, 5, 3300, 3300, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-06-28 15:16:55', '2026-06-28 15:16:55'),
(314, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 326, '3-pics', 'RPS15', 'RPS15', 0, NULL, 32, 5, 1620, 1620, '6', '6', '6', '12', NULL, NULL, '2', NULL, '2026-07-01 11:13:04', '2026-07-01 11:13:04'),
(321, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 333, '2-pics', 'RPS16', 'RPS16', 0, NULL, 75, 5, 1620, 1620, '6', '6', '6', '3', NULL, NULL, '2', NULL, '2026-07-01 11:59:57', '2026-07-01 11:59:57'),
(322, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 334, 'Cover Bed', 'RPS17', 'RPS17', 0, NULL, 76, 5, 1850, 1850, '6', '6', '6', '3', NULL, NULL, '2', NULL, '2026-07-01 12:02:14', '2026-07-01 12:02:14'),
(324, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 336, '3Pic Gujrati', 'RPS18', 'RPS18', 0, NULL, 32, 5, 1620, 1620, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-07-01 12:05:14', '2026-07-01 12:05:14'),
(327, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 339, 'Aplic 2Pic', 'RPS19', 'RPS19', 0, NULL, 75, 5, 1890, 1890, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-07-01 12:11:34', '2026-07-01 12:11:34'),
(137, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 149, 'Elegant Long Wallet', 'RPS2', 'RPS2', 0, NULL, 19, 5, 1300, 1300, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-06-28 14:49:07', '2026-06-28 14:49:07'),
(329, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 341, 'Noksi katha', 'RPS20', 'RPS20', 0, NULL, 21, 5, 3240, 3240, '6', '6', '6', '3', NULL, NULL, '2', NULL, '2026-07-01 12:13:03', '2026-07-01 12:13:03'),
(333, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 345, 'SOTORONJI-4’*6’', 'RPS21', 'RPS21', 0, NULL, 77, 5, 3640, 3640, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-07-01 12:23:01', '2026-07-01 12:23:01'),
(334, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 346, 'SOTORONJI-3’*5’', 'RPS22', 'RPS22', 0, NULL, 78, 5, 2150, 2150, '6', '6', '6', '4', NULL, NULL, '2', NULL, '2026-07-01 12:24:55', '2026-07-01 12:24:55'),
(336, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 348, 'MATE PRINT', 'RPS23', 'RPS23', 0, NULL, 78, 5, 2150, 2150, '6', '6', '6', '5', NULL, NULL, '2', NULL, '2026-07-01 12:27:23', '2026-07-01 12:27:23'),
(337, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 349, 'TEBLE MATE JAMDANI', 'RPS24', 'RPS24', 0, NULL, 78, 5, 1320, 1320, '6', '6', '6', '5', NULL, NULL, '2', NULL, '2026-07-01 12:28:50', '2026-07-01 12:28:50'),
(338, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 350, 'RAUND MATE 36”', 'RPS25', 'RPS25', 0, NULL, 78, 5, 1280, 1280, '6', '6', '6', '5', NULL, NULL, '2', NULL, '2026-07-01 12:29:58', '2026-07-01 12:29:58'),
(339, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 351, 'RAUND MATE 11”', 'RPS26', 'RPS26', 0, NULL, 78, 5, 135, 135, '6', '6', '6', '21', NULL, NULL, '2', NULL, '2026-07-01 12:31:57', '2026-07-01 12:31:57'),
(340, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 352, 'SOTORONJI-2’*3’', 'RPS27', 'RPS27', 0, NULL, 78, 5, 740, 740, '6', '6', '6', '15', NULL, NULL, '2', NULL, '2026-07-01 12:33:16', '2026-07-01 12:33:16'),
(342, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 354, 'SOTORONJI PAPOSH – 18”*24”', 'RPS28', 'RPS28', 0, NULL, 78, 5, 445, 445, '6', '6', '6', '14', NULL, NULL, '2', NULL, '2026-07-01 12:34:28', '2026-07-01 12:34:28'),
(343, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 355, 'SOTORONJI PAPOSH –18”*28”', 'RPS29', 'RPS29', 0, NULL, 78, 5, 510, 510, '6', '6', '6', '14', NULL, NULL, '2', NULL, '2026-07-01 12:35:44', '2026-07-01 12:35:44'),
(138, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 150, 'Prime Long Wallet', 'RPS3', 'RPS3', 0, NULL, 19, 5, 1550, 1550, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-06-28 14:52:14', '2026-06-28 14:52:14'),
(344, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 356, 'WALL MATE', 'RPS30', 'RPS30', 0, NULL, 78, 5, 1980, 1980, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-07-01 12:36:49', '2026-07-01 12:36:49'),
(351, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 363, 'TEBLE RUNER', 'RPS31', 'RPS31', 0, NULL, 78, 5, 870, 870, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-01 13:31:47', '2026-07-01 13:31:47'),
(353, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 365, 'LAL MURI', 'RPS32', 'RPS32', 0, NULL, 79, 5, 110, 110, '6', '6', '6', '20', NULL, NULL, '2', NULL, '2026-07-01 14:24:35', '2026-07-01 14:24:35'),
(354, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 366, 'CHAL VAJA', 'RPS33', 'RPS33', 0, NULL, 79, 5, 110, 110, '6', '6', '6', '10', NULL, NULL, '2', NULL, '2026-07-01 14:25:45', '2026-07-01 14:25:45'),
(355, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 367, 'Noksi katha', 'RPS34', 'RPS34', 0, NULL, 21, 5, 4550, 4550, '6', '6', '6', '3', NULL, NULL, '2', NULL, '2026-07-01 14:31:54', '2026-07-01 14:31:54'),
(427, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 439, '3-pic', 'RPS340', 'RPS340', 0, NULL, 32, 5, 2350, 2350, '6', '6', '6', '6', NULL, NULL, '2', NULL, '2026-07-02 11:52:02', '2026-07-02 11:52:02'),
(356, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 368, 'BED SHEED', 'RPS35', 'RPS35', 0, NULL, 80, 5, 3900, 3900, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-01 14:33:44', '2026-07-01 14:33:44'),
(357, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 369, 'BEXI 2 PICE', 'RPS36', 'RPS36', 0, NULL, 75, 5, 3120, 3120, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-07-01 14:35:33', '2026-07-01 14:35:33'),
(358, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 370, 'SEMI BOLAKA 3 PICE', 'RPS37', 'RPS37', 0, NULL, 32, 5, 3120, 3120, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-01 14:36:40', '2026-07-01 14:36:40'),
(414, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 426, 'KHADI 2 PICE', 'RPS38', 'RPS38', 0, NULL, 75, 5, 2870, 2870, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-07-02 10:06:53', '2026-07-02 10:06:53'),
(415, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 427, 'SUPARI PAATA', 'RPS39', 'RPS39', 0, NULL, 83, 5, 150, 150, '6', '6', '6', '9', NULL, NULL, '2', NULL, '2026-07-02 10:10:56', '2026-07-02 10:10:56'),
(139, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 151, 'Navrro Long Wallet', 'RPS4', 'RPS4', 0, NULL, 19, 5, 1300, 1300, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-06-28 14:54:16', '2026-06-28 14:54:16'),
(428, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 440, '3-pic', 'RPS41', 'RPS41', 0, NULL, 32, 5, 1950, 1950, '6', '6', '6', '6', NULL, NULL, '2', NULL, '2026-07-02 11:56:43', '2026-07-02 11:56:43'),
(430, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 442, '3-pic', 'RPS42', 'RPS42', 0, NULL, 32, 5, 3000, 3000, '6', '6', '6', '7', NULL, NULL, '2', NULL, '2026-07-02 11:59:09', '2026-07-02 11:59:09'),
(433, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 445, '2-pic', 'RPS43', 'RPS43', 0, NULL, 75, 5, 3000, 3000, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 12:03:22', '2026-07-02 12:03:22'),
(436, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 448, '3-pic', 'RPS44', 'RPS44', 0, NULL, 32, 5, 1050, 1050, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-07-02 12:08:40', '2026-07-02 12:08:40'),
(437, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 449, '2-pic', 'RPS45', 'RPS45', 0, NULL, 75, 5, 1050, 1550, '6', '6', '6', '3', NULL, NULL, '2', NULL, '2026-07-02 12:09:45', '2026-07-02 12:09:45'),
(438, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 450, 'Little frog dress', 'RPS46', 'RPS46', 0, NULL, 87, 5, 875, 875, '6', '6', '6', '12', NULL, NULL, '2', NULL, '2026-07-02 12:29:37', '2026-07-02 12:29:37'),
(439, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 451, 'PARTY DRESS', 'RPS47', 'RPS47', 0, NULL, 88, 5, 1300, 1300, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-07-02 12:32:16', '2026-07-02 12:32:16'),
(440, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 452, 'Little frog dress', 'RPS48', 'RPS48', 0, NULL, 87, 5, 560, 560, '6', '6', '6', '15', NULL, NULL, '2', NULL, '2026-07-02 12:37:18', '2026-07-02 12:37:18'),
(441, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 453, 'BED COVER', 'RPS49', 'RPS49', 0, NULL, 80, 5, 1500, 1500, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 12:38:25', '2026-07-02 12:38:25'),
(140, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 152, 'Suprem Long Wallet', 'RPS5', 'RPS5', 0, NULL, 19, 5, 1500, 1500, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-06-28 14:59:11', '2026-06-28 14:59:11'),
(442, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 454, 'KASAR THALA 10\"', 'RPS50', 'RPS50', 0, NULL, 34, 5, 2935, 2935, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-07-02 13:41:15', '2026-07-02 13:41:15'),
(444, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 456, 'KASAR THALA  9\"', 'RPS51', 'RPS51', 0, NULL, 34, 5, 2635, 2635, '6', '6', '6', '1', NULL, NULL, '2', NULL, '2026-07-02 13:55:55', '2026-07-02 13:55:55'),
(141, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 153, 'Aura Short Wallet', 'RPS6', 'RPS6', 0, NULL, 19, 5, 950, 950, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-06-28 15:00:47', '2026-06-28 15:00:47'),
(142, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 154, 'Tactiq Short Wallet', 'RPS7', 'RPS7', 0, NULL, 19, 5, 520, 520, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-06-28 15:02:18', '2026-06-28 15:02:18'),
(143, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 155, 'Holdet Card Holder', 'RPS8', 'RPS8', 0, NULL, 19, 5, 450, 450, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-06-28 15:03:32', '2026-06-28 15:03:32'),
(144, 'a055adf9-5323-4ae8-b450-e6a6777e9f57', 156, 'Corco Belt', 'RPS9', 'RPS9', 0, NULL, 20, 5, 1100, 1100, '6', '6', '6', '2', NULL, NULL, '2', NULL, '2026-06-28 15:05:04', '2026-06-28 15:05:04');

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
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1365;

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
