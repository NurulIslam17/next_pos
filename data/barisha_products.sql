-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: db
-- Generation Time: Dec 01, 2026 at 09:53 AM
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
(1265, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 1277, 'হালিম বাটি', 'BA26091064', 'BA26091064', 0, NULL, 118, 2, 35, 35, '3', '3', '3', '4', NULL, NULL, '2', NULL, '2026-09-02 16:31:54', '2026-09-02 16:31:54'),
(1262, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 1274, 'লা ইলাহা', 'BA26091331', 'BA26091331', 0, NULL, 118, 2, 105, 105, '3', '3', '3', '5', NULL, NULL, '2', NULL, '2026-09-02 16:23:18', '2026-09-02 16:23:18'),
(1264, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 1276, 'মিডিয়াম প্লেট', 'BA26092478', 'BA26092478', 0, NULL, 118, 2, 100, 100, '3', '3', '3', '5', NULL, NULL, '2', NULL, '2026-09-02 16:29:25', '2026-09-02 16:29:25'),
(1255, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 1267, 'সানকী', 'BA26093033', 'BA26093033', 0, NULL, 118, 2, 100, 100, '3', '3', '3', '5', NULL, NULL, '2', NULL, '2026-09-02 15:56:01', '2026-09-02 15:56:01'),
(1258, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 1270, 'ওয়াল পাতা', 'BA26093314', 'BA26093314', 0, NULL, 118, 2, 105, 105, '3', '3', '3', '5', NULL, NULL, '2', NULL, '2026-09-02 16:05:06', '2026-09-02 16:05:06'),
(1260, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 1272, 'লবন বাটি', 'BA26093521', 'BA26093521', 0, NULL, 118, 2, 55, 55, '3', '3', '3', '5', NULL, NULL, '2', NULL, '2026-09-02 16:10:24', '2026-09-02 16:10:24'),
(1261, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 1273, 'তাওয়া', 'BA26093597', 'BA26093597', 0, NULL, 118, 2, 100, 100, '3', '3', '3', '5', NULL, NULL, '2', NULL, '2026-09-02 16:12:49', '2026-09-02 16:12:49'),
(1252, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 1264, 'কড়াই', 'BA26093694', 'BA26093694', 0, NULL, 118, 2, 120, 120, '3', '3', '3', '3', NULL, NULL, '2', NULL, '2026-09-02 15:45:17', '2026-09-02 15:45:17'),
(1291, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 1303, 'নকশী বেড কভার', 'BA26094224', 'BA26094224', 0, NULL, 56, 2, 1820, 1820, '3', '3', '3', '2', NULL, NULL, '2', NULL, '2026-09-22 10:01:16', '2026-09-22 10:01:16'),
(1257, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 1269, 'জগ', 'BA26094521', 'BA26094521', 0, NULL, 118, 2, 180, 180, '3', '3', '3', '5', NULL, NULL, '2', NULL, '2026-09-02 16:01:30', '2026-09-02 16:01:30'),
(1253, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 1265, 'বাটনা ও কাট', 'BA26095258', 'BA26095258', 0, NULL, 118, 2, 120, 120, '3', '3', '3', '5', NULL, NULL, '2', NULL, '2026-09-02 15:49:12', '2026-09-02 15:49:12'),
(1256, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 1268, 'মাটির মগ', 'BA26095317', 'BA26095317', 0, NULL, 118, 2, 60, 60, '3', '3', '3', '5', NULL, NULL, '2', NULL, '2026-09-02 15:58:40', '2026-09-02 15:58:40'),
(1263, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 1275, 'দুই বাটি সেট', 'BA26095544', 'BA26095544', 0, NULL, 118, 2, 105, 105, '3', '3', '3', '5', NULL, NULL, '2', NULL, '2026-09-02 16:26:13', '2026-09-02 16:26:13'),
(1251, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 1263, 'কারী পাতিল ৩ পিচ সেট', 'BA26095736', 'BA26095736', 0, NULL, 118, 2, 450, 450, '3', '3', '3', '3', NULL, NULL, '2', NULL, '2026-09-02 15:43:52', '2026-09-02 15:43:52'),
(1254, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 1266, 'ব্যাংক', 'BA26098611', 'BA26098611', 0, NULL, 118, 2, 105, 105, '3', '3', '3', '5', NULL, NULL, '2', NULL, '2026-09-02 15:51:24', '2026-09-02 15:51:24'),
(1250, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 1262, 'prantik muri', 'BA26099506', 'BA26099506', 0, NULL, 36, 2, 105, 105, '3', '3', '3', '5', NULL, NULL, '2', NULL, '2026-09-02 13:20:58', '2026-09-02 13:20:58'),
(1259, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 1271, 'ট্রে', 'BA26099614', 'BA26099614', 0, NULL, 118, 2, 120, 120, '3', '3', '3', '2', NULL, NULL, '2', NULL, '2026-09-02 16:08:08', '2026-09-02 16:08:08'),
(550, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 562, 'Three Piece', 'PB-01', 'PB-01', 0, NULL, 47, 2, 1620, 1620, '3', '3', '3', '3', NULL, NULL, '2', NULL, '2026-07-07 09:34:00', '2026-07-07 09:34:00'),
(551, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 563, 'Two Piece', 'PB-02', 'PB-02', 0, NULL, 48, 2, 1620, 1620, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-07 09:35:26', '2026-07-07 09:35:26'),
(553, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 565, 'Bed Cover', 'PB-03', 'PB-03', 0, NULL, 56, 2, 1850, 1850, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-07 09:36:54', '2026-07-07 09:36:54'),
(554, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 566, 'Three Piece Gujrati', 'PB-04', 'PB-04', 0, NULL, 103, 2, 1890, 1890, '3', '3', '3', '2', NULL, NULL, '2', NULL, '2026-07-07 09:40:16', '2026-07-07 09:40:16'),
(556, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 568, 'Aplik p', 'PB-05', 'PB-05', 0, NULL, 71, 2, 1890, 1890, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-07 09:42:40', '2026-07-07 09:42:40'),
(558, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 570, 'Noksi katha', 'PB-06', 'PB-06', 0, NULL, 14, 2, 3240, 3240, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-07 09:44:51', '2026-07-07 09:44:51'),
(562, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 574, 'Rans Royal Long wallet', 'PB-07', 'PB-07', 0, NULL, 58, 2, 1550, 1550, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-07 09:56:05', '2026-07-07 09:56:05'),
(563, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 575, 'Rans Elegant Long wallet', 'PB-08', 'PB-08', 0, NULL, 58, 2, 1300, 1300, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-07 09:57:17', '2026-07-07 09:57:17'),
(564, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 576, 'Rans Prime Long wallet', 'PB-09', 'PB-09', 0, NULL, 58, 2, 1550, 1550, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-07 09:58:21', '2026-07-07 09:58:21'),
(565, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 577, 'Rans Navarro Long wallet', 'PB-10', 'PB-10', 0, NULL, 58, 2, 1300, 1300, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-07 10:00:06', '2026-07-07 10:00:06'),
(732, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 744, 'লাভ ট্রে', 'PB-100', 'PB-100', 0, NULL, 118, 2, 85, 85, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-09 17:27:29', '2026-07-09 17:27:29'),
(733, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 745, 'ওয়াল শোপিচ পাট', 'PB-101', 'PB-101', 0, NULL, 119, 2, 600, 600, '3', '3', '3', '2', NULL, NULL, '2', NULL, '2026-07-09 17:29:15', '2026-07-09 17:29:15'),
(734, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 746, 'ওয়াল শোপিচ মাছ', 'PB-102', 'PB-102', 0, NULL, 119, 2, 800, 800, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-09 17:30:20', '2026-07-09 17:30:20'),
(735, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 747, 'ওয়াল শোপিচ ফুল', 'PB-103', 'PB-103', 0, NULL, 119, 2, 800, 800, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-09 17:31:10', '2026-07-09 17:31:10'),
(736, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 748, 'ওয়াল শোপিচ কেনভাস', 'PB-104', 'PB-104', 0, NULL, 119, 2, 700, 700, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-09 17:32:06', '2026-07-09 17:32:06'),
(737, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 749, 'খেলনা পতুল', 'PB-105', 'PB-105', 0, NULL, 118, 2, 20, 20, '3', '3', '3', '6', NULL, NULL, '2', NULL, '2026-07-09 17:33:25', '2026-07-09 17:33:25'),
(738, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 750, 'পামিস', 'PB-106', 'PB-106', 0, NULL, 118, 2, 20, 20, '3', '3', '3', '3', NULL, NULL, '2', NULL, '2026-07-09 17:34:21', '2026-07-09 17:34:21'),
(739, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 751, 'আল্লাহু', 'PB-107', 'PB-107', 0, NULL, 118, 2, 100, 100, '3', '3', '3', '3', NULL, NULL, '2', NULL, '2026-07-09 17:35:17', '2026-07-09 17:35:17'),
(740, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 752, 'নকশি কাথা', 'PB-108', 'PB-108', 0, NULL, 14, 2, 3100, 3100, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-09 17:37:27', '2026-07-09 17:37:27'),
(741, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 753, 'নকশি বিচানা চাদর', 'PB-109', 'PB-109', 0, NULL, 56, 2, 2800, 2800, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-09 17:38:27', '2026-07-09 17:38:27'),
(566, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 578, 'Rans Suprime Long wallet', 'PB-11', 'PB-11', 0, NULL, 58, 2, 1500, 1500, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-07 10:01:37', '2026-07-07 10:01:37'),
(742, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 754, 'নকশি বিচানা চাদর হলুদ', 'PB-110', 'PB-110', 0, NULL, 56, 2, 1800, 1800, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-09 17:39:35', '2026-07-09 17:39:35'),
(743, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 755, 'নকশি কাথা', 'PB-111', 'PB-111', 0, NULL, 14, 2, 8400, 8400, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-09 17:40:59', '2026-07-09 17:40:59'),
(744, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 756, 'Two Piece', 'PB-112', 'PB-112', 0, NULL, 48, 2, 2160, 2160, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-09 17:42:16', '2026-07-09 17:42:16'),
(745, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 757, 'one piece', 'PB-113', 'PB-113', 0, NULL, 114, 2, 1080, 1080, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-09 17:43:50', '2026-07-09 17:43:50'),
(746, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 758, 'monipuri ghamsa', 'PB-114', 'PB-114', 0, NULL, 120, 2, 270, 270, '3', '3', '3', '2', NULL, NULL, '2', NULL, '2026-07-12 16:38:55', '2026-07-12 16:38:55'),
(567, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 579, 'Rans Aura Short wallet', 'PB-12', 'PB-12', 0, NULL, 59, 2, 950, 950, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-07 10:02:40', '2026-07-07 10:02:40'),
(568, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 580, 'Rans Tactiq Short wallet', 'PB-13', 'PB-13', 0, NULL, 59, 2, 520, 520, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-07 10:04:24', '2026-07-07 10:04:24'),
(569, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 581, 'Rans Holdet Cart Holder', 'PB-14', 'PB-14', 0, NULL, 60, 2, 450, 450, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-07 10:05:34', '2026-07-07 10:05:34'),
(570, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 582, 'Rans Corco Belt', 'PB-15', 'PB-15', 0, NULL, 61, 2, 1100, 1100, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-07 10:06:48', '2026-07-07 10:06:48'),
(571, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 583, 'Rans Jet Black Belt', 'PB-16', 'PB-16', 0, NULL, 61, 2, 950, 950, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-07 10:08:02', '2026-07-07 10:08:02'),
(572, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 584, 'Rans Mesh Belt', 'PB-17', 'PB-17', 0, NULL, 61, 2, 1150, 1150, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-07 10:09:22', '2026-07-07 10:09:22'),
(573, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 585, 'Rans Reverse Belt', 'PB-18', 'PB-18', 0, NULL, 61, 2, 950, 950, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-07 10:10:20', '2026-07-07 10:10:20'),
(574, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 586, 'Rans Minor Small Combo', 'PB-19', 'PB-19', 0, NULL, 62, 2, 2225, 2225, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-07 10:11:31', '2026-07-07 10:11:31'),
(575, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 587, 'Rans Mega Big Combo', 'PB-20', 'PB-20', 0, NULL, 63, 2, 3300, 3300, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-07 10:12:37', '2026-07-07 10:12:37'),
(576, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 588, 'Satoranje 4\'*6\'', 'PB-21', 'PB-21', 0, NULL, 107, 2, 3640, 3640, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-07 10:26:41', '2026-07-07 10:26:41'),
(577, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 589, 'Satoranje 3\'*5\'', 'PB-22', 'PB-22', 0, NULL, 107, 2, 2150, 2150, '3', '3', '3', '2', NULL, NULL, '2', NULL, '2026-07-07 10:30:22', '2026-07-07 10:30:22'),
(578, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 590, 'Satoranje Mate Print', 'PB-23', 'PB-23', 0, NULL, 107, 2, 1040, 1040, '3', '3', '3', '3', NULL, NULL, '2', NULL, '2026-07-07 10:31:57', '2026-07-07 10:31:57'),
(579, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 591, 'Satoranje Table Mate Jamdani', 'PB-24', 'PB-24', 0, NULL, 107, 2, 1320, 1320, '3', '3', '3', '3', NULL, NULL, '2', NULL, '2026-07-07 10:33:22', '2026-07-07 10:33:22'),
(580, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 592, 'Satoranje Round Mate 36\"', 'PB-25', 'PB-25', 0, NULL, 107, 2, 1280, 1280, '3', '3', '3', '3', NULL, NULL, '2', NULL, '2026-07-07 10:34:46', '2026-07-07 10:34:46'),
(581, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 593, 'Satoranje Round Mate 11\"', 'PB-26', 'PB-26', 0, NULL, 107, 2, 135, 135, '3', '3', '3', '5', NULL, NULL, '2', NULL, '2026-07-07 10:39:08', '2026-07-07 10:39:08'),
(582, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 594, 'Satoranje 2\'*3\'', 'PB-27', 'PB-27', 0, NULL, 107, 2, 740, 740, '3', '3', '3', '5', NULL, NULL, '2', NULL, '2026-07-07 10:41:01', '2026-07-07 10:41:01'),
(584, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 596, 'Satoranje Paposh 18\"*24\"', 'PB-28', 'PB-28', 0, NULL, 107, 2, 445, 445, '3', '3', '3', '4', NULL, NULL, '2', NULL, '2026-07-07 10:42:48', '2026-07-07 10:42:48'),
(585, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 597, 'Satoranje Paposh 18\"*28\"', 'PB-29', 'PB-29', 0, NULL, 107, 2, 550, 550, '3', '3', '3', '3', NULL, NULL, '2', NULL, '2026-07-07 10:44:16', '2026-07-07 10:44:16'),
(587, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 599, 'Satoranje Whall mate', 'PB-30', 'PB-30', 0, NULL, 107, 2, 1980, 1980, '3', '3', '3', '2', NULL, NULL, '2', NULL, '2026-07-07 10:45:42', '2026-07-07 10:45:42'),
(588, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 600, 'Satoranje Table Ranar', 'PB-31', 'PB-31', 0, NULL, 107, 2, 870, 870, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-07 10:47:05', '2026-07-07 10:47:05'),
(610, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 622, 'Noksi katha', 'PB-32', 'PB-32', 0, NULL, 14, 2, 4550, 4550, '3', '3', '3', '3', NULL, NULL, '2', NULL, '2026-07-07 16:08:12', '2026-07-07 16:08:12'),
(612, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 624, 'Bed Sit Cover', 'PB-33', 'PB-33', 0, NULL, 56, 2, 3900, 3900, '3', '3', '3', '2', NULL, NULL, '2', NULL, '2026-07-07 16:09:45', '2026-07-07 16:09:45'),
(614, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 626, 'Baxi two Piece', 'PB-34', 'PB-34', 0, NULL, 48, 2, 3120, 3120, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-07 16:11:03', '2026-07-07 16:11:03'),
(615, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 627, 'Sami Bolaka Three Piece', 'PB-35', 'PB-35', 0, NULL, 47, 2, 3120, 3120, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-07 16:12:25', '2026-07-07 16:12:25'),
(617, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 629, 'Khadi Two Piece', 'PB-36', 'PB-36', 0, NULL, 48, 2, 2870, 2870, '3', '3', '3', NULL, NULL, NULL, '2', NULL, '2026-07-07 16:15:07', '2026-07-07 16:15:07'),
(620, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 632, 'Supary pathar plate', 'PB-37', 'PB-37', 0, NULL, 110, 2, 150, 150, '3', '3', '3', '2', NULL, NULL, '2', NULL, '2026-07-07 16:18:37', '2026-07-07 16:18:37'),
(623, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 635, 'Prantik Muri', 'PB-38', 'PB-38', 0, NULL, 112, 2, 110, 110, '3', '3', '3', '5', NULL, NULL, '2', NULL, '2026-07-07 16:21:40', '2026-07-07 16:21:40'),
(625, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 637, 'Choul vaza', 'PB-39', 'PB-39', 0, NULL, 113, 2, 110, 110, '3', '3', '3', '5', NULL, NULL, '2', NULL, '2026-07-07 16:23:33', '2026-07-07 16:23:33'),
(626, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 638, 'Three Piece', 'PB-40', 'PB-40', 0, NULL, 47, 2, 2350, 2350, '3', '3', '3', '5', NULL, NULL, '2', NULL, '2026-07-07 16:26:01', '2026-07-07 16:26:01'),
(627, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 639, 'Three Piece+one piece-3', 'PB-41', 'PB-41', 0, NULL, 47, 2, 1950, 1950, '3', '3', '3', '3', NULL, NULL, '2', NULL, '2026-07-08 09:36:44', '2026-07-08 09:36:44'),
(628, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 640, 'Three Piece+two piece 1', 'PB-42', 'PB-42', 0, NULL, 47, 2, 3000, 3000, '3', '3', '3', '2', NULL, NULL, '2', NULL, '2026-07-08 09:38:10', '2026-07-08 09:38:10'),
(629, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 641, 'Three Piece+two piece 3', 'PB-43', 'PB-43', 0, NULL, 48, 2, 1050, 1050, '3', '3', '3', '2', NULL, NULL, '2', NULL, '2026-07-08 09:39:41', '2026-07-08 09:39:41'),
(630, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 642, 'one piece', 'PB-44', 'PB-44', 0, NULL, 114, 2, 875, 875, '3', '3', '3', '2', NULL, NULL, '2', NULL, '2026-07-08 09:41:18', '2026-07-08 09:41:18'),
(631, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 643, 'one piece', 'PB-45', 'PB-45', 0, NULL, 114, 2, 1300, 1300, '3', '3', '3', '2', NULL, NULL, '2', NULL, '2026-07-08 09:42:32', '2026-07-08 09:42:32'),
(632, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 644, 'one piece', 'PB-46', 'PB-46', 0, NULL, 114, 2, 560, 560, '3', '3', '3', '5', NULL, NULL, '2', NULL, '2026-07-08 09:43:39', '2026-07-08 09:43:39'),
(633, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 645, 'Bet Sit', 'PB-47', 'PB-47', 0, NULL, 56, 2, 1500, 1500, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-08 09:44:54', '2026-07-08 09:44:54'),
(634, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 646, 'Three Piece', 'PB-48', 'PB-48', 0, NULL, 47, 2, 2500, 2500, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-08 09:46:09', '2026-07-08 09:46:09'),
(635, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 647, 'kashar plate 10\" 507g', 'PB-49', 'PB-49', 0, NULL, 115, 2, 3165, 3165, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 09:48:38', '2026-07-08 09:48:38'),
(636, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 648, 'kashar plate 10\" 440g', 'PB-49-b', 'PB-49-b', 0, NULL, 115, 2, 2750, 2750, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 09:51:31', '2026-07-08 09:51:31'),
(637, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 649, 'kashar plate 9\" 423g', 'PB-50-A', 'PB-50-A', 0, NULL, 115, 2, 2540, 2540, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 09:53:41', '2026-07-08 09:53:41'),
(638, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 650, 'kashar plate 9\" 378g', 'PB-50-B', 'PB-50-B', 0, NULL, 115, 2, 2355, 2355, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 09:55:15', '2026-07-08 09:55:15'),
(639, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 651, 'kashar Glass  332g', 'PB-51-A', 'PB-51-A', 0, NULL, 115, 2, 2065, 2065, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 09:57:04', '2026-07-08 09:57:04'),
(640, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 652, 'kashar Glass  325g', 'PB-51-B', 'PB-51-B', 0, NULL, 115, 2, 2030, 2030, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 09:58:50', '2026-07-08 09:58:50'),
(641, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 653, 'kashar towel Glass  416g', 'PB-52-A', 'PB-52-A', 0, NULL, 115, 2, 2600, 2600, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:02:23', '2026-07-08 10:02:23'),
(642, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 654, 'kashar towel Glass  372g', 'PB-52-B', 'PB-52-B', 0, NULL, 115, 2, 2325, 2325, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:05:22', '2026-07-08 10:05:22'),
(643, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 655, 'kashar towel Glass  428g', 'PB-52-C', 'PB-52-C', 0, NULL, 115, 2, 2675, 2675, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:06:47', '2026-07-08 10:06:47'),
(644, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 656, 'kashar towel Glass  416g', 'PB-52-D', 'PB-52-D', 0, NULL, 115, 2, 2600, 2600, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:08:01', '2026-07-08 10:08:01'),
(645, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 657, 'petal Handel mug 458g', 'PB-53-A', 'PB-53-A', 0, NULL, 116, 2, 1645, 1645, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:13:03', '2026-07-08 10:13:03'),
(646, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 658, 'petal Handel mug 414g', 'PB-53-B', 'PB-53-B', 0, NULL, 116, 2, 1490, 1490, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:14:18', '2026-07-08 10:14:18'),
(647, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 659, 'petal Handel mug 342g', 'PB-53-C', 'PB-53-C', 0, NULL, 116, 2, 1230, 1230, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:15:21', '2026-07-08 10:15:21'),
(648, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 660, 'petal Handel mug 334g', 'PB-53-D', 'PB-53-D', 0, NULL, 116, 2, 1200, 1200, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:16:40', '2026-07-08 10:16:40'),
(649, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 661, 'petal Small mug 236g', 'PB-54-A', 'PB-54-A', 0, NULL, 116, 2, 850, 850, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:18:02', '2026-07-08 10:18:02'),
(650, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 662, 'petal Small mug 244g', 'PB-54-B', 'PB-54-B', 0, NULL, 116, 2, 875, 875, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:19:14', '2026-07-08 10:19:14'),
(651, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 663, 'kashar BOWL  225g', 'PB-55-A', 'PB-55-A', 0, NULL, 115, 2, 1405, 1405, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:22:04', '2026-07-08 10:22:04'),
(652, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 664, 'kashar BOWL  212g', 'PB-55-B', 'PB-55-B', 0, NULL, 115, 2, 1325, 1325, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:23:06', '2026-07-08 10:23:06'),
(653, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 665, 'kashar BOWL  230g', 'PB-55-C', 'PB-55-C', 0, NULL, 115, 2, 1435, 1435, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:24:09', '2026-07-08 10:24:09'),
(654, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 666, 'petal Plate 500g', 'PB-56-A', 'PB-56-A', 0, NULL, 116, 2, 1800, 1800, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:26:12', '2026-07-08 10:26:12'),
(655, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 667, 'petal Plate 460g', 'PB-56-B', 'PB-56-B', 0, NULL, 116, 2, 1655, 1655, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:27:06', '2026-07-08 10:27:06'),
(656, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 668, 'petal Plate 480g', 'PB-56-C', 'PB-56-C', 0, NULL, 116, 2, 1728, 1728, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:28:14', '2026-07-08 10:28:14'),
(657, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 669, 'petal Plate 430g', 'PB-56-D', 'PB-56-D', 0, NULL, 116, 2, 1545, 1545, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:29:27', '2026-07-08 10:29:27'),
(658, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 670, 'Petal Glass 485g', 'PB-57-A', 'PB-57-A', 0, NULL, 116, 2, 1745, 1745, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:30:53', '2026-07-08 10:30:53'),
(659, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 671, 'petal Glass 420g', 'PB-57-B', 'PB-57-B', 0, NULL, 116, 2, 1510, 1510, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:31:58', '2026-07-08 10:31:58'),
(660, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 672, 'petal Glass 400g', 'PB-57-C', 'PB-57-C', 0, NULL, 116, 2, 1440, 1440, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:33:22', '2026-07-08 10:33:22'),
(661, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 673, 'Petal BOWL  210g', 'PB-58-A', 'PB-58-A', 0, NULL, 116, 2, 775, 775, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:34:37', '2026-07-08 10:34:37'),
(662, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 674, 'Petal BOWL  208g', 'PB-58-B', 'PB-58-B', 0, NULL, 116, 2, 710, 710, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:35:37', '2026-07-08 10:35:37'),
(663, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 675, 'Petal BOWL  188g', 'PB-58-C', 'PB-58-C', 0, NULL, 116, 2, 675, 675, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:36:32', '2026-07-08 10:36:32'),
(664, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 676, 'Petal BOWL  192g', 'PB-58-D', 'PB-58-D', 0, NULL, 116, 2, 685, 685, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:37:34', '2026-07-08 10:37:34'),
(665, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 677, 'Petal BOWL  195g', 'PB-58-E', 'PB-58-E', 0, NULL, 116, 2, 700, 700, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:38:34', '2026-07-08 10:38:34'),
(666, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 678, 'Petal BOWL  180g', 'PB-58-F', 'PB-58-F', 0, NULL, 116, 2, 650, 650, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:39:51', '2026-07-08 10:39:51'),
(667, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 679, 'JEPSAM TRAY', 'PB-59', 'PB-59', 0, NULL, 117, 2, 85, 85, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:52:39', '2026-07-08 10:52:39'),
(668, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 680, 'JEPSAM FULDANI', 'PB-60', 'PB-60', 0, NULL, 117, 2, 110, 110, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:54:45', '2026-07-08 10:54:45'),
(669, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 681, 'JEPSAM JEWELRY BOX', 'PB-61', 'PB-61', 0, NULL, 117, 2, 100, 100, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:55:52', '2026-07-08 10:55:52'),
(670, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 682, 'JEPSAM SHANKO', 'PB-62', 'PB-62', 0, NULL, 117, 2, 85, 85, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:57:03', '2026-07-08 10:57:03'),
(671, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 683, 'JEPSAM LOTUS', 'PB-63', 'PB-63', 0, NULL, 117, 2, 100, 100, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 10:58:52', '2026-07-08 10:58:52'),
(672, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 684, 'JEPSAM DOLL', 'PB-64', 'PB-64', 0, NULL, 117, 2, 130, 130, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 11:00:53', '2026-07-08 11:00:53'),
(673, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 685, 'JEPSAM HANDLE CUP', 'PB-65', 'PB-65', 0, NULL, 117, 2, 85, 85, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 11:02:29', '2026-07-08 11:02:29'),
(674, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 686, 'JEPSAM STAR TRAY', 'PB-66', 'PB-66', 0, NULL, 117, 2, 85, 85, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 11:03:33', '2026-07-08 11:03:33'),
(675, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 687, 'JEPSAM BOAT', 'PB-67', 'PB-67', 0, NULL, 117, 2, 100, 100, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 11:04:29', '2026-07-08 11:04:29'),
(676, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 688, 'JEPSAM COASTER', 'PB-68', 'PB-68', 0, NULL, 117, 2, 65, 65, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 11:05:35', '2026-07-08 11:05:35'),
(677, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 689, 'Mati Kari patil 3 set', 'PB-69', 'PB-69', 0, NULL, 118, 2, 450, 450, '3', '3', '3', '2', NULL, NULL, '2', NULL, '2026-07-08 11:07:51', '2026-07-08 11:07:51'),
(678, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 690, 'mati mug', 'PB-70', 'PB-70', 0, NULL, 118, 2, 55, 55, '3', '3', '3', '5', NULL, NULL, '2', NULL, '2026-07-08 11:08:57', '2026-07-08 11:08:57'),
(679, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 691, 'Mati cup handle', 'PB-71', 'PB-71', 0, NULL, 118, 2, 55, 55, '3', '3', '3', '10', NULL, NULL, '2', NULL, '2026-07-08 11:10:08', '2026-07-08 11:10:08'),
(680, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 692, 'Mati koel bati 1 No', 'PB-72', 'PB-72', 0, NULL, 118, 2, 65, 65, '3', '3', '3', '2', NULL, NULL, '2', NULL, '2026-07-08 11:12:25', '2026-07-08 11:12:25'),
(689, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 701, 'Mati Large Plate', 'PB-73', 'PB-73', 0, NULL, 118, 2, 105, 105, '3', '3', '3', '10', NULL, NULL, '2', NULL, '2026-07-08 11:36:18', '2026-07-08 11:36:18'),
(690, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 702, 'Mati medium plate', 'PB-74', 'PB-74', 0, NULL, 118, 2, 90, 90, '3', '3', '3', '0', NULL, NULL, '2', NULL, '2026-07-08 11:42:31', '2026-07-08 11:42:31'),
(691, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 703, 'Mati Pen Stand', 'PB-75', 'PB-75', 0, NULL, 118, 2, 30, 30, '3', '3', '3', '5', NULL, NULL, '2', NULL, '2026-07-08 11:44:21', '2026-07-08 11:44:21'),
(692, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 704, 'Mati 5 bati set', 'PB-76', 'PB-76', 0, NULL, 118, 2, 350, 350, '3', '3', '3', '3', NULL, NULL, '2', NULL, '2026-07-08 11:45:34', '2026-07-08 11:45:34'),
(693, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 705, 'Mati 4 bati set', 'PB-77', 'PB-77', 0, NULL, 118, 2, 260, 260, '3', '3', '3', '3', NULL, NULL, '2', NULL, '2026-07-09 09:53:22', '2026-07-09 09:53:22'),
(694, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 706, 'Mati 3 bati set', 'PB-78', 'PB-78', 0, NULL, 118, 2, 180, 180, '3', '3', '3', '3', NULL, NULL, '2', NULL, '2026-07-09 09:54:27', '2026-07-09 09:54:27'),
(695, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 707, 'Mati 2 bati set', 'PB-79', 'PB-79', 0, NULL, 118, 2, 90, 90, '3', '3', '3', '5', NULL, NULL, '2', NULL, '2026-07-09 09:55:41', '2026-07-09 09:55:41'),
(696, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 708, 'Mati Sup bati', 'PB-80', 'PB-80', 0, NULL, 118, 2, 30, 30, '3', '3', '3', '5', NULL, NULL, '2', NULL, '2026-07-09 09:56:46', '2026-07-09 09:56:46'),
(697, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 709, 'Mati Large fuldani', 'PB-81', 'PB-81', 0, NULL, 118, 2, 140, 140, '3', '3', '3', '3', NULL, NULL, '2', NULL, '2026-07-09 09:58:20', '2026-07-09 09:58:20'),
(699, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 711, 'Mati Wall Sopich Frame', 'PB-82', 'PB-82', 0, NULL, 118, 2, 700, 700, '3', '3', '3', '2', NULL, NULL, '2', NULL, '2026-07-09 10:00:09', '2026-07-09 10:00:09'),
(700, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 712, 'Mati Salt Bowl And Spon', 'PB-83', 'PB-83', 0, NULL, 118, 2, 70, 70, '3', '3', '3', '2', NULL, NULL, '2', NULL, '2026-07-09 10:01:44', '2026-07-09 10:01:44'),
(701, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 713, 'Mati Glass', 'PB-84', 'PB-84', 0, NULL, 118, 2, 45, 45, '3', '3', '3', '4', NULL, NULL, '2', NULL, '2026-07-09 10:02:45', '2026-07-09 10:02:45'),
(702, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 714, 'Mati Big Spoon', 'PB-85', 'PB-85', 0, NULL, 118, 2, 55, 55, '3', '3', '3', '5', NULL, NULL, '2', NULL, '2026-07-09 10:03:54', '2026-07-09 10:03:54'),
(703, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 715, 'Mati Sup Spoon', 'PB-86', 'PB-86', 0, NULL, 118, 2, 35, 35, '3', '3', '3', '3', NULL, NULL, '2', NULL, '2026-07-09 10:05:34', '2026-07-09 10:05:34'),
(705, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 717, 'Mati Batna And Cut', 'PB-87', 'PB-87', 0, NULL, 118, 2, 120, 120, '3', '3', '3', '2', NULL, NULL, '2', NULL, '2026-07-09 10:07:32', '2026-07-09 10:07:32'),
(713, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 725, 'bank', 'PB-88', 'PB-88', 0, NULL, 118, 2, 85, 85, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-09 10:18:49', '2026-07-09 10:18:49'),
(715, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 727, 'kari patil', 'PB-89', 'PB-89', 0, NULL, 118, 2, 415, 415, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-09 10:20:11', '2026-07-09 10:20:11'),
(716, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 728, 'kharoy', 'PB-90', 'PB-90', 0, NULL, 118, 2, 105, 105, '3', '3', '3', '2', NULL, NULL, '2', NULL, '2026-07-09 10:21:39', '2026-07-09 10:21:39'),
(718, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 730, 'toua', 'PB-91', 'PB-91', 0, NULL, 118, 2, 95, 95, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-09 10:22:52', '2026-07-09 10:22:52'),
(719, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 731, 'prodip', 'PB-92', 'PB-92', 0, NULL, 118, 2, 10, 10, '3', '3', '3', '5', NULL, NULL, '2', NULL, '2026-07-09 10:24:14', '2026-07-09 10:24:14'),
(721, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 733, 'জগ', 'PB-93', 'PB-93', 0, NULL, 118, 2, 200, 200, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-09 10:25:28', '2026-07-09 10:25:28'),
(726, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 738, 'আট কোনা ছোট প্লেট', 'PB-94', 'PB-94', 0, NULL, 118, 2, 55, 55, '3', '3', '3', '2', NULL, NULL, '2', NULL, '2026-07-09 17:20:33', '2026-07-09 17:20:33'),
(727, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 739, 'সানকি', 'PB-95', 'PB-95', 0, NULL, 118, 2, 95, 95, '3', '3', '3', '2', NULL, NULL, '2', NULL, '2026-07-09 17:21:54', '2026-07-09 17:21:54'),
(728, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 740, '4 কোনা ছোট প্লেট', 'PB-96', 'PB-96', 0, NULL, 118, 2, 55, 55, '3', '3', '3', '2', NULL, NULL, '2', NULL, '2026-07-09 17:23:08', '2026-07-09 17:23:08'),
(729, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 741, 'চার কোনা ট্রে', 'PB-97', 'PB-97', 0, NULL, 118, 2, 75, 75, '3', '3', '3', '2', NULL, NULL, '2', NULL, '2026-07-09 17:24:00', '2026-07-09 17:24:00'),
(730, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 742, 'পাতা ট্রে', 'PB-98', 'PB-98', 0, NULL, 118, 2, 100, 100, '3', '3', '3', '2', NULL, NULL, '2', NULL, '2026-07-09 17:25:14', '2026-07-09 17:25:14'),
(731, 'a13a686d-1a6b-4eeb-8845-35b0cb7b2af6', 743, 'লতা ট্রে', 'PB-99', 'PB-99', 0, NULL, 118, 2, 80, 80, '3', '3', '3', '1', NULL, NULL, '2', NULL, '2026-07-09 17:26:18', '2026-07-09 17:26:18');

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
