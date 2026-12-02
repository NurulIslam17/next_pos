-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: db
-- Generation Time: Dec 02, 2026 at 06:58 AM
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
-- Database: `my_pos`
--

-- --------------------------------------------------------

--
-- Table structure for table `purchases`
--

CREATE TABLE `purchases` (
  `id` bigint UNSIGNED NOT NULL,
  `purchase_no` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `purchase_date` date NOT NULL,
  `supplier_id` bigint UNSIGNED DEFAULT NULL,
  `shop_id` bigint UNSIGNED DEFAULT NULL,
  `payment_type_id` bigint UNSIGNED DEFAULT NULL,
  `reference_no` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `subtotal` decimal(14,2) NOT NULL DEFAULT '0.00',
  `discount` decimal(14,2) NOT NULL DEFAULT '0.00',
  `vat` decimal(14,2) NOT NULL DEFAULT '0.00',
  `total` decimal(14,2) NOT NULL DEFAULT '0.00',
  `paid_amount` decimal(14,2) NOT NULL DEFAULT '0.00',
  `due_amount` decimal(14,2) NOT NULL DEFAULT '0.00',
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_by` bigint UNSIGNED DEFAULT NULL,
  `approved_by` bigint UNSIGNED DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `purchases`
--

INSERT INTO `purchases` (`id`, `purchase_no`, `purchase_date`, `supplier_id`, `shop_id`, `payment_type_id`, `reference_no`, `note`, `subtotal`, `discount`, `vat`, `total`, `paid_amount`, `due_amount`, `status`, `created_by`, `approved_by`, `approved_at`, `created_at`, `updated_at`) VALUES
(1, 'PUR-KHL261202-5601', '2026-06-28', 35, 3, 1, 'PU_111135', 'Merged from V1 system', 43730.00, 0.00, 0.00, 43730.00, 43730.00, 0.00, 'pending', 5, NULL, NULL, '2026-12-02 03:44:13', '2026-12-02 03:44:13'),
(2, 'PUR-RAJ261202-2007', '2026-08-06', 36, 4, 1, 'PU_1111157', NULL, 1050.00, 0.00, 0.00, 1050.00, 1050.00, 0.00, 'pending', 6, NULL, NULL, '2026-12-02 03:50:02', '2026-12-02 03:50:02'),
(3, 'PUR-RAJ261202-6629', '2026-07-16', 37, 4, 1, 'PU_111874', NULL, 14430.00, 0.00, 0.00, 14430.00, 14430.00, 0.00, 'pending', 6, NULL, NULL, '2026-12-02 03:51:57', '2026-12-02 03:51:57'),
(4, 'PUR-RAJ261202-2771', '2026-07-16', 38, 4, 1, 'PU_111873', NULL, 48240.00, 0.00, 0.00, 48240.00, 48240.00, 0.00, 'pending', 6, NULL, NULL, '2026-12-02 03:57:11', '2026-12-02 03:57:11'),
(5, 'PUR-RAJ261202-1690', '2026-07-05', 39, 4, 1, 'PU_111507', NULL, 64395.00, 0.00, 0.00, 64395.00, 64395.00, 0.00, 'pending', 6, NULL, NULL, '2026-12-02 04:00:01', '2026-12-02 04:17:36'),
(6, 'PUR-RAJ261202-8648', '2026-07-05', 40, 4, 1, 'PU_111496', NULL, 31965.00, 0.00, 0.00, 31965.00, 31965.00, 0.00, 'pending', 6, NULL, NULL, '2026-12-02 04:28:50', '2026-12-02 04:28:50'),
(7, 'PUR-RNG261202-3429', '2026-11-19', 41, 7, 1, 'PU_1111238', NULL, 71195.00, 0.00, 0.00, 71195.00, 71195.00, 0.00, 'pending', 9, NULL, NULL, '2026-12-02 04:54:22', '2026-12-02 04:54:22'),
(8, 'PUR-RNG261202-9343', '2026-06-27', 42, 7, 1, 'PU_1111218', NULL, 2700.00, 0.00, 0.00, 2700.00, 2700.00, 0.00, 'pending', 9, NULL, NULL, '2026-12-02 04:56:52', '2026-12-02 04:56:52'),
(9, 'PUR-RNG261202-6737', '2026-07-02', 43, 7, 1, 'PU_111416', NULL, 7090.00, 0.00, 0.00, 7090.00, 7090.00, 0.00, 'pending', 9, NULL, NULL, '2026-12-02 05:00:47', '2026-12-02 05:00:47'),
(10, 'PUR-RNG261202-0664', '2026-07-01', 43, 7, 1, 'PU_111357', NULL, 26910.00, 0.00, 0.00, 26910.00, 26910.00, 0.00, 'pending', 9, NULL, NULL, '2026-12-02 05:04:30', '2026-12-02 05:04:30'),
(11, 'PUR-RNG261202-5932', '2026-11-19', 43, 7, 1, 'PU_1111217', NULL, 6480.00, 0.00, 0.00, 6480.00, 6480.00, 0.00, 'pending', 9, NULL, NULL, '2026-12-02 05:09:08', '2026-12-02 05:09:08'),
(12, 'PUR-RNG261202-8876', '2026-04-26', 43, 7, 1, 'PU_1111213', NULL, 16800.00, 0.00, 0.00, 16800.00, 16800.00, 0.00, 'pending', 9, NULL, NULL, '2026-12-02 05:10:51', '2026-12-02 05:10:51'),
(13, 'PUR-RNG261202-8722', '2026-07-02', 44, 7, 1, 'PU_111480', NULL, 1180.00, 0.00, 0.00, 1180.00, 1180.00, 0.00, 'pending', 9, NULL, NULL, '2026-12-02 05:16:37', '2026-12-02 05:16:37'),
(14, 'PUR-RNG261202-8345', '2026-01-20', 45, 7, 1, 'PU_111472', NULL, 85.00, 0.00, 0.00, 85.00, 85.00, 0.00, 'pending', 9, NULL, NULL, '2026-12-02 05:20:16', '2026-12-02 05:20:16'),
(15, 'PUR-RNG261202-0794', '2026-07-02', 45, 7, 1, 'PU_111471', NULL, 53440.00, 0.00, 0.00, 53440.00, 53440.00, 0.00, 'pending', 9, NULL, NULL, '2026-12-02 05:33:09', '2026-12-02 05:33:09'),
(16, 'PUR-RNG261202-4378', '2026-07-01', 46, 7, 1, 'PU_111353', NULL, 75065.00, 0.00, 0.00, 75065.00, 75065.00, 0.00, 'pending', 9, NULL, NULL, '2026-12-02 05:42:21', '2026-12-02 05:42:21'),
(17, 'PUR-RNG261202-8802', '2026-07-01', 47, 7, 1, 'PU_111328', NULL, 48210.00, 0.00, 0.00, 48210.00, 48210.00, 0.00, 'pending', 9, NULL, NULL, '2026-12-02 05:48:20', '2026-12-02 05:48:20'),
(18, 'PUR-RNG261202-2261', '2026-06-28', 48, 7, 1, 'PU_111150', NULL, 32145.00, 0.00, 0.00, 32145.00, 32145.00, 0.00, 'pending', 9, NULL, NULL, '2026-12-02 05:55:37', '2026-12-02 06:12:05'),
(19, 'PUR-DHK261202-2310', '2026-11-11', 49, 1, 1, 'PU_1111214', NULL, 10600.00, 0.00, 0.00, 10600.00, 10600.00, 0.00, 'pending', 3, NULL, NULL, '2026-12-02 06:41:54', '2026-12-02 06:41:54'),
(20, 'PUR-DHK261202-6839', '2026-09-22', 49, 1, 1, 'PU_1111187', NULL, 6550.00, 0.00, 0.00, 6550.00, 6550.00, 0.00, 'pending', 3, NULL, NULL, '2026-12-02 06:45:05', '2026-12-02 06:45:05'),
(21, 'PUR-DHK261202-6183', '2026-07-19', 49, 1, 1, 'PU_111877', NULL, 10600.00, 0.00, 0.00, 10600.00, 10600.00, 0.00, 'pending', 3, NULL, NULL, '2026-12-02 06:48:21', '2026-12-02 06:48:21');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `purchases`
--
ALTER TABLE `purchases`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `purchases_purchase_no_unique` (`purchase_no`),
  ADD KEY `purchases_supplier_id_foreign` (`supplier_id`),
  ADD KEY `purchases_shop_id_foreign` (`shop_id`),
  ADD KEY `purchases_payment_type_id_foreign` (`payment_type_id`),
  ADD KEY `purchases_created_by_foreign` (`created_by`),
  ADD KEY `purchases_approved_by_foreign` (`approved_by`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `purchases`
--
ALTER TABLE `purchases`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `purchases`
--
ALTER TABLE `purchases`
  ADD CONSTRAINT `purchases_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchases_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchases_payment_type_id_foreign` FOREIGN KEY (`payment_type_id`) REFERENCES `payment_types` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchases_shop_id_foreign` FOREIGN KEY (`shop_id`) REFERENCES `shops` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `purchases_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
