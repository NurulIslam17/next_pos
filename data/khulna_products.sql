-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: db
-- Generation Time: Dec 01, 2026 at 11:58 AM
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
(130, 'fef9f47a-8878-440d-b2a3-fc7c65736bdd', 142, 'lobon bati & camoch', 'kh99', 'kh99', 0, NULL, 68, 3, 70, 70, '4', '4', '4', NULL, NULL, NULL, '2', NULL, '2026-06-28 12:50:00', '2026-06-28 12:50:00'),
(129, 'fef9f47a-8878-440d-b2a3-fc7c65736bdd', 141, 'wall showpich frame', 'kh98', 'kh98', 0, NULL, 68, 3, 700, 700, '4', '4', '4', NULL, NULL, NULL, '2', NULL, '2026-06-28 12:48:25', '2026-06-28 12:48:25'),
(128, 'fef9f47a-8878-440d-b2a3-fc7c65736bdd', 140, 'boro fuldani', 'kh97', 'kh97', 0, NULL, 68, 3, 140, 140, '4', '4', '4', NULL, NULL, NULL, '2', NULL, '2026-06-28 12:46:39', '2026-06-28 12:46:39'),
(127, 'fef9f47a-8878-440d-b2a3-fc7c65736bdd', 139, 'soup bati', 'kh96', 'kh96', 0, NULL, 68, 3, 30, 30, '4', '4', '4', NULL, NULL, NULL, '2', NULL, '2026-06-28 12:45:17', '2026-06-28 12:45:17'),
(126, 'fef9f47a-8878-440d-b2a3-fc7c65736bdd', 138, '2 bati set', 'kh95', 'kh95', 0, NULL, 68, 3, 90, 90, '4', '4', '4', NULL, NULL, NULL, '2', NULL, '2026-06-28 12:43:17', '2026-06-28 12:43:17'),
(125, 'fef9f47a-8878-440d-b2a3-fc7c65736bdd', 137, '3 bati set', 'kh94', 'kh94', 0, NULL, 68, 3, 180, 180, '4', '4', '4', NULL, NULL, NULL, '2', NULL, '2026-06-28 12:42:11', '2026-06-28 12:42:11'),
(124, 'fef9f47a-8878-440d-b2a3-fc7c65736bdd', 136, '4 bati set', 'kh93', 'kh93', 0, NULL, 68, 3, 260, 260, '4', '4', '4', NULL, NULL, NULL, '2', NULL, '2026-06-28 12:40:23', '2026-06-28 12:40:23'),
(123, 'fef9f47a-8878-440d-b2a3-fc7c65736bdd', 135, '5 bati set', 'kh92', 'kh92', 0, NULL, 68, 3, 350, 350, '4', '4', '4', NULL, NULL, NULL, '2', NULL, '2026-06-28 12:38:30', '2026-06-28 12:38:30'),
(122, 'fef9f47a-8878-440d-b2a3-fc7c65736bdd', 134, 'kolomdani', 'kh91', 'kh91', 0, NULL, 68, 3, 30, 30, '4', '4', '4', NULL, NULL, NULL, '2', NULL, '2026-06-28 12:36:53', '2026-06-28 12:36:53'),
(121, 'fef9f47a-8878-440d-b2a3-fc7c65736bdd', 133, 'medium plate', 'kh90', 'kh90', 0, NULL, 68, 3, 90, 90, '4', '4', '4', NULL, NULL, NULL, '2', NULL, '2026-06-28 12:34:34', '2026-06-28 12:34:34'),
(120, 'fef9f47a-8878-440d-b2a3-fc7c65736bdd', 132, 'boro plate', 'kh89', 'kh89', 0, NULL, 68, 3, 105, 105, '4', '4', '4', NULL, NULL, NULL, '2', NULL, '2026-06-28 12:33:07', '2026-06-28 12:33:07'),
(119, 'fef9f47a-8878-440d-b2a3-fc7c65736bdd', 131, 'coil bati', 'kh88', 'kh88', 0, NULL, 68, 3, 65, 65, '4', '4', '4', NULL, NULL, NULL, '2', NULL, '2026-06-28 12:31:10', '2026-06-28 12:31:10'),
(118, 'fef9f47a-8878-440d-b2a3-fc7c65736bdd', 130, 'cup pirich', 'kh87', 'kh87', 0, NULL, 68, 3, 55, 55, '4', '4', '4', NULL, NULL, NULL, '2', NULL, '2026-06-28 12:29:35', '2026-06-28 12:29:35'),
(117, 'fef9f47a-8878-440d-b2a3-fc7c65736bdd', 129, 'mug', 'kh86', 'kh86', 0, NULL, 68, 3, 55, 55, '4', '4', '4', NULL, NULL, NULL, '2', NULL, '2026-06-28 12:27:41', '2026-06-28 12:27:41'),
(116, 'fef9f47a-8878-440d-b2a3-fc7c65736bdd', 128, 'curry patil 3 set', 'kh85', 'kh85', 0, NULL, 68, 3, 450, 450, '4', '4', '4', NULL, NULL, NULL, '2', NULL, '2026-06-28 12:25:41', '2026-06-28 12:25:41'),
(134, 'fef9f47a-8878-440d-b2a3-fc7c65736bdd', 146, 'batna & kat', 'kh103', 'kh103', 0, NULL, 68, 3, 120, 120, '4', '4', '4', NULL, NULL, NULL, '2', NULL, '2026-06-28 12:56:02', '2026-06-28 12:56:02'),
(133, 'fef9f47a-8878-440d-b2a3-fc7c65736bdd', 145, 'soup camoch', 'kh102', 'kh102', 0, NULL, 68, 3, 35, 35, '4', '4', '4', NULL, NULL, NULL, '2', NULL, '2026-06-28 12:54:48', '2026-06-28 12:54:48'),
(132, 'fef9f47a-8878-440d-b2a3-fc7c65736bdd', 144, 'boro camoch', 'kh101', 'kh101', 0, NULL, 68, 3, 55, 55, '4', '4', '4', NULL, NULL, NULL, '2', NULL, '2026-06-28 12:53:14', '2026-06-28 12:53:14'),
(131, 'fef9f47a-8878-440d-b2a3-fc7c65736bdd', 143, 'glass', 'kh100', 'kh100', 0, NULL, 68, 3, 45, 45, '4', '4', '4', NULL, NULL, NULL, '2', NULL, '2026-06-28 12:51:26', '2026-06-28 12:51:26');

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
