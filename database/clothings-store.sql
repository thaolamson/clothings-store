-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th5 02, 2026 lúc 04:09 PM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `clothings-store`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `admins`
--

CREATE TABLE `admins` (
  `id` int(10) UNSIGNED NOT NULL,
  `avatar` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `birthday` varchar(255) NOT NULL,
  `gender` tinyint(4) NOT NULL,
  `phone_number` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `level` int(11) NOT NULL,
  `status` tinyint(4) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `admins`
--

INSERT INTO `admins` (`id`, `avatar`, `name`, `birthday`, `gender`, `phone_number`, `address`, `email`, `password`, `remember_token`, `level`, `status`, `created_at`, `updated_at`) VALUES
(1, '157202302220191026000342g6LFGCz0rHPe8DIkAnwD4QBmgw1UFu4LQn1JAPoK.jpg', 'Nguyễn Việt Hà', '2023-01-01', 1, '19001900', 'Ha Noi', 'info.shoesstore@gmail.com', '$2y$10$4edleQ7FIcS8PthADtoE.uiy3SBXgEcRg0cNNLMbJKRudJkVsRMC2', NULL, 1, 1, '2025-04-28 07:09:23', '2025-04-28 07:09:23'),
(4, '157202302220191026000342g6LFGCz0rHPe8DIkAnwD4QBmgw1UFu4LQn1JAPoK.jpg', 'Hoàng Tú Anh', '2023-01-01', 1, '19001900', 'Ha Noi', 'admin@gmail.com', '$2y$10$4edleQ7FIcS8PthADtoE.uiy3SBXgEcRg0cNNLMbJKRudJkVsRMC2', NULL, 1, 1, '2025-04-02 01:56:28', '2025-04-02 01:56:28'),
(19, '177428265720260323231737UinmIH4WfVtm7yVX5EHPtDSKiD57SgJ4TX6z2rWU.jpg', 'Vũ Minh thảo', '2004-09-16', 1, '0339773458', 'Hà nội', 'vuthaovu5@gmail.com', '$2y$10$HcsAXeLwL.igB3myepeq1OiWFxKxCDDZnIdJ5Es9IDIk0xhQLMVu6', NULL, 0, 1, '2026-03-23 16:17:37', '2026-04-27 16:01:04'),
(23, '157202302220191026000342g6LFGCz0rHPe8DIkAnwD4QBmgw1UFu4LQn1JAPoK.jpg', 'Vũ Minh Thảo_Admin', '2004-09-16', 0, '0812185423', 'Phú Thọ', 'vuthaovu55@gmail.com', '$2y$10$D7Aa2j5CMhDOKgYk7lbd..StdFJ8K.Z8v76Hd3pvbLG7kIC/ar7my', NULL, 1, 1, '2026-04-26 15:35:48', '2026-04-26 15:35:48'),
(24, '177737184320260428172403y36l1qvuJosK1lmxaKIac1YfkdOhMk8X02tEbqJv.jpg', 'Vũ minh Thao_Nv', '2026-04-15 00:00:00', 0, '0812185423', 'Quảng ninh', 'vuthaovu7@gmail.com', '$2y$10$0t1s3wzpswq.loGTXOqFueSwJMWcm61Mqc5JgecbOeQmxQdtC.45m', NULL, 0, 1, '2026-04-28 10:24:03', '2026-04-28 10:24:03');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `colors`
--

CREATE TABLE `colors` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` longtext NOT NULL,
  `code` varchar(45) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `colors`
--

INSERT INTO `colors` (`id`, `name`, `code`, `created_at`, `updated_at`) VALUES
(1, 'Đỏ', '#ff4040', '2025-01-26 14:33:54', '2025-01-26 14:33:54'),
(2, 'Xanh', '#3399ff', '2025-04-29 15:41:45', '2025-04-29 15:41:45'),
(3, 'Vàng', '#ffff66', '2025-02-06 10:47:08', '2025-02-06 10:47:08'),
(4, 'Đen', '#101010', '2025-03-08 06:50:23', '2025-03-08 06:50:23'),
(5, 'Xám', '#dddddd', '2025-04-13 01:50:31', '2025-04-13 01:50:31'),
(6, 'Nâu', '#8b0000', '2025-03-13 12:41:31', '2025-03-13 12:41:31'),
(7, 'Cam', '#ff7f50', '2025-02-21 09:56:02', '2025-02-21 09:56:02'),
(8, 'Hồng', '#f6546a', '2025-02-12 11:35:37', '2025-02-12 11:35:37'),
(9, 'Trắng', '#ffffff', '2025-02-28 04:10:01', '2025-02-28 04:10:01'),
(10, 'Tím', '#ff80ed', '2025-02-13 10:03:18', '2025-02-13 10:03:18');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `contacts`
--

CREATE TABLE `contacts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `phone_number` varchar(255) CHARACTER SET utf8 COLLATE utf8_general_ci NOT NULL,
  `content` longtext NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `contacts`
--

INSERT INTO `contacts` (`id`, `name`, `phone_number`, `content`, `created_at`, `updated_at`) VALUES
(1, 'NguyenVietHa', '0793330769', 'rerer', '2025-02-12 13:46:24', '2025-02-12 13:46:24'),
(2, 'g', '079', 'hh', '2025-03-24 14:42:08', '2025-03-24 14:42:08'),
(3, 'thao vu', '0339773458', 'sdfsdf', '2026-03-23 15:51:18', '2026-03-23 15:51:18'),
(4, 'thao vu', '0339773458', '345634', '2026-03-23 16:27:06', '2026-03-23 16:27:06'),
(5, 'thao vu', '0339773458', 'sdfsd', '2026-03-23 16:30:08', '2026-03-23 16:30:08'),
(6, 'thao vu', '0339773458', 'sdsdfs', '2026-03-23 16:31:38', '2026-03-23 16:31:38'),
(7, 'thao vu', '0339773458', 'gdfgfd', '2026-04-28 09:06:29', '2026-04-28 09:06:29');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `customers`
--

CREATE TABLE `customers` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `birthday` varchar(255) NOT NULL,
  `gender` tinyint(4) NOT NULL,
  `phone_number` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `score_awards` double(8,2) NOT NULL DEFAULT 0.00,
  `money_payment_transactions` double(8,2) NOT NULL DEFAULT 0.00,
  `remember_token` varchar(100) DEFAULT NULL,
  `status` tinyint(4) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `customers`
--

INSERT INTO `customers` (`id`, `name`, `birthday`, `gender`, `phone_number`, `address`, `password`, `score_awards`, `money_payment_transactions`, `remember_token`, `status`, `created_at`, `updated_at`, `email`) VALUES
(66, 'Vũ Minh Thảo', '2004-09-16', 1, '0339773458', 'khu 5 Đỗ Xuyên, Xã Liên Minh, Tỉnh Phú Thọ', '$2y$10$5.ahfvcdo3bg.DDPUIVdFObAlIamGR/ekqn4OZa3BcV.i/iIovwHK', 66.00, 3376.00, 'NkkFIOYzjb0rNSnzI8a1tIX6KHPUlhm9xzIGlGKf67RbNVe4i9Lcdbimftzb', 1, '2026-03-18 16:13:21', '2026-04-28 03:20:46', 'vuthaovu5@gmail.com'),
(67, 'Vu Minh thảo 2', '1990-08-18', 0, '0812185423', 'Hà nội', '$2y$10$2gSMJCEi2QhT8d9GJJ.ls.2kt6qPwziIDE/fQDhhgehVqhOZ9gLqO', 0.00, 0.00, 'ru7fyUax5Q3ut3bBXwsA1KQMs1NL5fktsBjNf15q7DJe73a8510TrozrwAwk', 1, '2026-04-28 10:22:55', '2026-04-28 10:22:55', 'vuthaovu6@gmail.com');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `manufacturers`
--

CREATE TABLE `manufacturers` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` longtext NOT NULL,
  `slug` longtext NOT NULL,
  `link` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `manufacturers`
--

INSERT INTO `manufacturers` (`id`, `name`, `slug`, `link`, `created_at`, `updated_at`) VALUES
(1, 'Adidas', 'adidas', 'adidas', '2025-03-12 20:19:16', '2025-03-12 20:19:16'),
(2, 'Nike', 'nike', 'Nike', '2025-04-06 16:19:55', '2025-04-06 16:19:55'),
(3, 'Việt Nam', 'viet-nam', 'Việt Nam', '2025-01-26 20:41:49', '2025-01-26 20:41:49');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `orders`
--

CREATE TABLE `orders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` varchar(255) NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `size_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `code` varchar(255) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `price` double(8,2) NOT NULL,
  `price_sale` double(8,2) NOT NULL,
  `status` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `orders`
--

INSERT INTO `orders` (`id`, `order_id`, `product_id`, `size_id`, `name`, `slug`, `code`, `quantity`, `price`, `price_sale`, `status`, `created_at`, `updated_at`) VALUES
(237, 'ORD202404240001519MV', 571, 6, 'Áo kiểu cổ trụ thắt nơ tay cánh tiên', 'ao-kieu-co-tru-that-no-tay-canh-tien-1713891606', 'C0BVH104023STR', 1, 500.00, 400.00, 1, '2025-03-24 06:29:18', '2025-03-24 06:29:18'),
(238, 'ORD20240424223402TDH', 578, 5, 'Áo cardigan phối viền thắt nơ', 'ao-cardigan-phoi-vien-that-no-1713892017', 'FAVT021424SHOLA', 1, 500.00, 400.00, 1, '2025-04-04 18:21:08', '2025-04-04 18:21:08'),
(240, 'ORD202404282240242YT', 578, 3, 'Áo cardigan phối viền thắt nơ', 'ao-cardigan-phoi-vien-that-no-1713892017', 'FAVT021424SHOLA', 1, 500.00, 400.00, 0, '2025-04-13 00:17:45', '2025-04-13 00:17:45'),
(241, 'ORD20240429093524XS5', 579, 3, 'Đầm babydoll tay dài cổ sơ mi', 'dam-babydoll-tay-dai-co-so-mi-1713892065', 'CBVH014824SDE', 1, 600.00, 404.00, 1, '2025-04-19 18:25:26', '2025-04-19 18:25:26'),
(242, 'ORD20240429093524XS5', 581, 4, 'Áo Polo Nam Cotton', 'ao-polo-nam-cotton-1714026323', 'APC24089', 1, 200.00, 199.00, 1, '2025-04-28 19:13:54', '2025-04-28 19:13:54'),
(243, 'ORD20240429093554MH2', 576, 3, 'Đầm midi linen 2 dây thắt nơ vai', 'dam-midi-linen-2-day-that-no-vai-1713891920', 'FAQH012424SNAN', 1, 500.00, 400.00, 1, '2025-01-23 16:53:15', '2025-01-23 16:53:15'),
(244, 'ORD20240429093703GAW', 568, 3, 'Đầm midi form suông sát nách thắt nơ lưng', 'dam-midi-form-suong-sat-nach-that-no-lung-1713886776', 'CBLH073023SDE', 1, 1000.00, 416.00, 1, '2025-01-01 02:44:31', '2025-01-01 02:44:31'),
(246, 'ORD20240429100723SEJ', 578, 5, 'Áo cardigan phối viền thắt nơ', 'ao-cardigan-phoi-vien-that-no-1713892017', 'FAVT021424SHOLA', 1, 500.00, 400.00, 1, '2025-02-22 11:02:52', '2025-02-22 11:02:52'),
(247, 'ORD20240429100744ZRH', 581, 1, 'Áo Polo Nam Cotton', 'ao-polo-nam-cotton-1714026323', 'APC24089', 2, 200.00, 199.00, 1, '2025-01-22 23:00:51', '2025-01-22 23:00:51'),
(248, 'ORD20240429102501W9R', 581, 4, 'Váy trẻ em - nữ cá tính', 'ao-polo-nam-cotton-1714026323', 'APC24089', 1, 200.00, 199.00, 0, '2025-03-14 09:55:37', '2025-03-14 09:55:37'),
(250, 'ORD20240429102501W9R', 570, 2, 'Quần short jean form basic 2 túi', 'quan-short-jean-form-basic-2-tui-1713890116', 'FAQJ041924XLDE', 1, 800.00, 590.00, 0, '2025-02-26 04:35:36', '2025-02-26 04:35:36'),
(251, 'ORD20240429104239DVP', 581, 4, 'Váy trẻ em - nữ cá tính', 'ao-polo-nam-cotton-1714026323', 'APC24089', 1, 200.00, 199.00, 1, '2025-03-05 17:11:11', '2025-03-05 17:11:11'),
(253, 'ORD20240429104239DVP', 570, 2, 'Quần short jean form basic 2 túi', 'quan-short-jean-form-basic-2-tui-1713890116', 'FAQJ041924XLDE', 1, 800.00, 590.00, 1, '2025-01-31 00:09:06', '2025-01-31 00:09:06'),
(254, 'ORD20240429172607PJR', 580, 4, 'Đầm babydoll tay dài cổ sơ mi', 'dam-babydoll-tay-dai-co-so-mi-1713892086', 'CBVH014824SKE', 1, 600.00, 404.00, 1, '2025-03-20 21:11:57', '2025-03-20 21:11:57'),
(255, 'ORD20240429173821U2H', 579, 3, 'Đầm babydoll tay dài cổ sơ mi', 'dam-babydoll-tay-dai-co-so-mi-1713892065', 'CBVH014824SDE', 1, 600.00, 404.00, 1, '2025-03-06 09:32:32', '2025-03-06 09:32:32'),
(256, 'ORD20240429173923KLD', 578, 6, 'Áo cardigan phối viền thắt nơ', 'ao-cardigan-phoi-vien-that-no-1713892017', 'FAVT021424SHOLA', 1, 500.00, 400.00, 1, '2025-03-27 08:06:48', '2025-03-27 08:06:48'),
(257, 'ORD2024042918005917Q', 575, 5, 'Đầm midi linen 2 dây thắt nơ vai', 'dam-midi-linen-2-day-that-no-vai-1713891891', 'FAQH012424SLA', 3, 500.00, 400.00, 1, '2025-04-24 11:56:28', '2025-04-24 11:56:28'),
(258, 'ORD202404291818232ZP', 578, 6, 'Áo cardigan phối viền thắt nơ', 'ao-cardigan-phoi-vien-that-no-1713892017', 'FAVT021424SHOLA', 1, 500.00, 400.00, 0, '2025-03-13 11:21:57', '2025-03-13 11:21:57'),
(259, 'ORD20240512171308M99', 578, 1, 'Áo cardigan phối viền thắt nơ', 'ao-cardigan-phoi-vien-that-no-1713892017', 'FAVT021424SHOLA', 1, 500.00, 400.00, 0, '2025-01-17 21:00:23', '2025-01-17 21:00:23'),
(260, 'ORD20240517124131NZH', 584, 3, 'Balo da trơn', 'balo-da-tron-1714895486', '51A1351', 5, 300.00, 280.00, 1, '2025-04-20 22:56:01', '2025-04-20 22:56:01'),
(261, 'ORD20240517124131NZH', 589, 3, 'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG', 'set-ao-2-day-phoi-beo-xep-tang-1715508545', '12G1532', 1, 250.00, 240.00, 1, '2025-01-20 03:39:04', '2025-01-20 03:39:04'),
(262, 'ORD20240517124213UCU', 587, 4, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715507335', '17E3978', 1, 250.00, 220.00, 1, '2025-01-06 21:27:13', '2025-01-06 21:27:13'),
(263, 'ORD20240517124251Y6I', 586, 4, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715506368', '17E3900', 1, 250.00, 220.00, 1, '2025-04-03 00:18:52', '2025-04-03 00:18:52'),
(264, 'ORD20240518144436PMB', 587, 3, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715507335', '17E3978', 1, 250.00, 220.00, 0, '2025-03-24 09:12:45', '2025-03-24 09:12:45'),
(265, 'ORD20240518144436PMB', 578, 5, 'Áo cardigan phối viền thắt nơ', 'ao-cardigan-phoi-vien-that-no-1713892017', 'FAVT021424SHOLA', 1, 500.00, 400.00, 0, '2025-01-16 21:07:13', '2025-01-16 21:07:13'),
(266, 'ORD20240518161446MRM', 587, 3, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715507335', '17E3978', 1, 250.00, 220.00, 0, '2025-03-14 05:57:47', '2025-03-14 05:57:47'),
(267, 'ORD20240518161446MRM', 578, 5, 'Áo cardigan phối viền thắt nơ', 'ao-cardigan-phoi-vien-that-no-1713892017', 'FAVT021424SHOLA', 1, 500.00, 400.00, 0, '2025-03-15 14:27:18', '2025-03-15 14:27:18'),
(268, 'ORD20240519142057SNN', 585, 1, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715506062', '17E3986', 1, 250.00, 220.00, 0, '2025-02-01 06:23:13', '2025-02-01 06:23:13'),
(269, 'ORD20240720170311UJT', 587, 4, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715507335', '17E3978', 2, 250.00, 220.00, 0, '2025-02-25 12:34:11', '2025-02-25 12:34:11'),
(270, 'ORD20240720170328CK5', 587, 4, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715507335', '17E3978', 2, 250.00, 220.00, 0, '2025-03-05 19:41:15', '2025-03-05 19:41:15'),
(271, 'ORD20240720170746KPI', 587, 4, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715507335', '17E3978', 2, 250.00, 220.00, 0, '2025-02-02 12:43:45', '2025-02-02 12:43:45'),
(272, 'ORD20240720170752NFO', 587, 4, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715507335', '17E3978', 2, 250.00, 220.00, 0, '2025-04-02 04:35:02', '2025-04-02 04:35:02'),
(273, 'ORD20240720170828CBA', 587, 4, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715507335', '17E3978', 2, 250.00, 220.00, 0, '2025-04-29 08:43:55', '2025-04-29 08:43:55'),
(274, 'ORD2024072017101049Y', 587, 4, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715507335', '17E3978', 2, 250.00, 220.00, 1, '2025-03-20 05:54:35', '2025-03-20 05:54:35'),
(275, 'ORD20240720171522PJH', 588, 3, 'ÁO DÀI TAY DÁNG BABYDOLL', 'ao-dai-tay-dang-babydoll-1715508483', '17G1594', 1, 250.00, 240.00, 0, '2025-02-06 03:21:07', '2025-02-06 03:21:07'),
(276, 'ORD20240720171533MXN', 588, 3, 'ÁO DÀI TAY DÁNG BABYDOLL', 'ao-dai-tay-dang-babydoll-1715508483', '17G1594', 1, 250.00, 240.00, 0, '2025-03-07 23:01:53', '2025-03-07 23:01:53'),
(277, 'ORD202407201716495SN', 588, 3, 'ÁO DÀI TAY DÁNG BABYDOLL', 'ao-dai-tay-dang-babydoll-1715508483', '17G1594', 1, 250.00, 240.00, 0, '2025-04-12 09:06:03', '2025-04-12 09:06:03'),
(278, 'ORD20240720171659MMU', 588, 3, 'ÁO DÀI TAY DÁNG BABYDOLL', 'ao-dai-tay-dang-babydoll-1715508483', '17G1594', 1, 250.00, 240.00, 0, '2025-03-11 00:24:41', '2025-03-11 00:24:41'),
(279, 'ORD20240720173638MOR', 588, 3, 'ÁO DÀI TAY DÁNG BABYDOLL', 'ao-dai-tay-dang-babydoll-1715508483', '17G1594', 1, 250.00, 240.00, 1, '2025-02-10 22:45:16', '2025-02-10 22:45:16'),
(280, 'ORD20240720174021ODV', 588, 4, 'ÁO DÀI TAY DÁNG BABYDOLL', 'ao-dai-tay-dang-babydoll-1715508483', '17G1594', 1, 250.00, 240.00, 1, '2025-04-28 16:32:17', '2025-04-28 16:32:17'),
(281, 'ORD20240720174120R4C', 588, 1, 'ÁO DÀI TAY DÁNG BABYDOLL', 'ao-dai-tay-dang-babydoll-1715508483', '17G1594', 1, 250.00, 240.00, 1, '2025-04-16 14:25:41', '2025-04-16 14:25:41'),
(282, 'ORD20240720174247FIC', 590, 3, 'CÀ VẠT NAM', 'ca-vat-nam-1715508660', '54E2563', 1, 250.00, 240.00, 1, '2025-02-24 22:31:35', '2025-02-24 22:31:35'),
(283, 'ORD20240720174817QX4', 588, 4, 'ÁO DÀI TAY DÁNG BABYDOLL', 'ao-dai-tay-dang-babydoll-1715508483', '17G1594', 2, 250.00, 240.00, 1, '2025-03-19 21:20:54', '2025-03-19 21:20:54'),
(284, 'ORD20240720174853YRM', 585, 4, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715506062', '17E3986', 2, 250.00, 220.00, 1, '2025-04-15 15:09:45', '2025-04-15 15:09:45'),
(285, 'ORD202407201755506EV', 585, 4, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715506062', '17E3986', 2, 250.00, 220.00, 0, '2025-02-19 11:46:05', '2025-02-19 11:46:05'),
(286, 'ORD20240720175557R7Q', 585, 4, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715506062', '17E3986', 2, 250.00, 220.00, 1, '2025-02-23 13:21:12', '2025-02-23 13:21:12'),
(287, 'ORD202407201758595CW', 585, 4, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715506062', '17E3986', 2, 250.00, 220.00, 1, '2025-04-30 07:27:45', '2025-04-30 07:27:45'),
(288, 'ORD202407201758595CW', 586, 3, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715506368', '17E3900', 1, 250.00, 220.00, 1, '2025-03-17 21:15:13', '2025-03-17 21:15:13'),
(289, 'ORD2024072018001419X', 586, 4, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715506368', '17E3900', 1, 250.00, 220.00, 1, '2025-01-22 11:52:51', '2025-01-22 11:52:51'),
(290, 'ORD202407201801387OC', 587, 4, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715507335', '17E3978', 1, 250.00, 220.00, 1, '2025-04-30 19:38:36', '2025-04-30 19:38:36'),
(291, 'ORD20240720180305HXT', 587, 4, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715507335', '17E3978', 1, 250.00, 220.00, 1, '2025-02-24 14:34:32', '2025-02-24 14:34:32'),
(292, 'ORD20240720180606E9B', 587, 4, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715507335', '17E3978', 1, 250.00, 220.00, 1, '2025-02-03 13:56:50', '2025-02-03 13:56:50'),
(295, 'ORD20240720180901KCP', 587, 4, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715507335', '17E3978', 1, 250.00, 220.00, 1, '2025-03-08 03:00:48', '2025-03-08 03:00:48'),
(297, 'ORD20240720180946LNC', 587, 4, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715507335', '17E3978', 1, 250.00, 220.00, 1, '2025-01-20 15:10:03', '2025-01-20 15:10:03'),
(298, 'ORD20240720180946LNC', 585, 4, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715506062', '17E3986', 2, 250.00, 220.00, 1, '2025-03-05 08:30:48', '2025-03-05 08:30:48'),
(316, 'ORD20240720192743K6V', 588, 4, 'ÁO DÀI TAY DÁNG BABYDOLL', 'ao-dai-tay-dang-babydoll-1715508483', '17G1594', 1, 250.00, 240.00, 1, '2025-03-02 14:19:16', '2025-03-02 14:19:16'),
(317, 'ORD20240720193006DSS', 585, 3, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715506062', '17E3986', 1, 250.00, 220.00, 1, '2025-04-13 16:31:50', '2025-04-13 16:31:50'),
(323, 'ORD20240720201305DZR', 590, 4, 'CÀ VẠT NAM', 'ca-vat-nam-1715508660', '54E2563', 3, 250.00, 240.00, 0, '2025-02-01 11:19:41', '2025-02-01 11:19:41'),
(325, 'ORD20240720201329O8P', 590, 4, 'CÀ VẠT NAM', 'ca-vat-nam-1715508660', '54E2563', 3, 250.00, 240.00, 1, '2025-02-01 03:28:30', '2025-02-01 03:28:30'),
(327, 'ORD20240720201357O5K', 590, 4, 'CÀ VẠT NAM', 'ca-vat-nam-1715508660', '54E2563', 3, 250.00, 240.00, 1, '2025-03-10 12:04:25', '2025-03-10 12:04:25'),
(329, 'ORD20240720201551UVZ', 590, 4, 'CÀ VẠT NAM', 'ca-vat-nam-1715508660', '54E2563', 3, 250.00, 240.00, 0, '2025-03-03 06:07:45', '2025-03-03 06:07:45'),
(330, 'ORD20240720201551UVZ', 585, 4, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715506062', '17E3986', 2, 250.00, 220.00, 0, '2025-04-09 05:14:12', '2025-04-09 05:14:12'),
(332, 'ORD20240720201619VUL', 590, 4, 'CÀ VẠT NAM', 'ca-vat-nam-1715508660', '54E2563', 3, 250.00, 240.00, 1, '2025-02-11 23:16:15', '2025-02-11 23:16:15'),
(333, 'ORD20240720201619VUL', 585, 4, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715506062', '17E3986', 2, 250.00, 220.00, 1, '2025-01-08 20:57:58', '2025-01-08 20:57:58'),
(335, 'ORD20240720201750QBC', 590, 4, 'CÀ VẠT NAM', 'ca-vat-nam-1715508660', '54E2563', 3, 250.00, 240.00, 1, '2025-01-24 16:11:25', '2025-01-24 16:11:25'),
(336, 'ORD20240720201750QBC', 585, 4, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715506062', '17E3986', 2, 250.00, 220.00, 1, '2025-01-18 23:53:57', '2025-01-18 23:53:57'),
(338, 'ORD20240720202317URK', 590, 4, 'CÀ VẠT NAM', 'ca-vat-nam-1715508660', '54E2563', 3, 250.00, 240.00, 0, '2025-02-10 18:55:39', '2025-02-10 18:55:39'),
(339, 'ORD20240720202317URK', 585, 4, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715506062', '17E3986', 2, 250.00, 220.00, 0, '2025-01-28 01:51:47', '2025-01-28 01:51:47'),
(341, 'ORD202407202023191VF', 590, 4, 'CÀ VẠT NAM', 'ca-vat-nam-1715508660', '54E2563', 3, 250.00, 240.00, 0, '2025-04-14 21:04:29', '2025-04-14 21:04:29'),
(342, 'ORD202407202023191VF', 585, 4, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715506062', '17E3986', 2, 250.00, 220.00, 0, '2025-01-01 07:46:35', '2025-01-01 07:46:35'),
(344, 'ORD20240720202426MT0', 590, 4, 'CÀ VẠT NAM', 'ca-vat-nam-1715508660', '54E2563', 3, 250.00, 240.00, 1, '2025-01-09 22:57:31', '2025-01-09 22:57:31'),
(345, 'ORD20240720202426MT0', 585, 4, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715506062', '17E3986', 2, 250.00, 220.00, 1, '2025-01-15 19:49:13', '2025-01-15 19:49:13'),
(348, 'ORD20240720203239BDW', 587, 3, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715507335', '17E3978', 1, 250.00, 220.00, 0, '2025-04-08 07:40:52', '2025-04-08 07:40:52'),
(349, 'ORD20240720203250BRU', 587, 3, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715507335', '17E3978', 1, 250.00, 220.00, 1, '2025-02-01 03:23:26', '2025-02-01 03:23:26'),
(350, 'ORD20240720203309CFD', 588, 4, 'ÁO DÀI TAY DÁNG BABYDOLL', 'ao-dai-tay-dang-babydoll-1715508483', '17G1594', 1, 250.00, 240.00, 1, '2025-04-14 17:54:32', '2025-04-14 17:54:32'),
(351, 'ORD20240720203408UFC', 588, 4, 'ÁO DÀI TAY DÁNG BABYDOLL', 'ao-dai-tay-dang-babydoll-1715508483', '17G1594', 1, 250.00, 240.00, 0, '2025-03-07 07:22:26', '2025-03-07 07:22:26'),
(352, 'ORD20240720203423BHV', 588, 4, 'ÁO DÀI TAY DÁNG BABYDOLL', 'ao-dai-tay-dang-babydoll-1715508483', '17G1594', 1, 250.00, 240.00, 1, '2025-01-16 07:08:36', '2025-01-16 07:08:36'),
(353, 'ORD20260318231449ZT2', 578, 3, 'Áo cardigan phối viền thắt nơ', 'ao-cardigan-phoi-vien-that-no-1713892017', 'FAVT021424SHOLA', 1, 500.00, 400.00, 1, '2026-03-18 16:14:49', '2026-03-18 16:14:49'),
(354, 'ORD20260318235615VMX', 578, 3, 'Áo cardigan phối viền thắt nơ', 'ao-cardigan-phoi-vien-that-no-1713892017', 'FAVT021424SHOLA', 1, 500.00, 400.00, 1, '2026-03-18 16:56:15', '2026-03-18 16:56:15'),
(355, 'ORD20260318235901ETP', 588, 4, 'ÁO DÀI TAY DÁNG BABYDOLL', 'ao-dai-tay-dang-babydoll-1715508483', '17G1594', 1, 250.00, 240.00, 1, '2026-03-18 16:59:01', '2026-03-18 16:59:01'),
(356, 'ORD20260319000402GVE', 575, 5, 'Đầm midi linen 2 dây thắt nơ vai', 'dam-midi-linen-2-day-that-no-vai-1713891891', 'FAQH012424SLA', 1, 500.00, 400.00, 1, '2026-03-18 17:04:02', '2026-03-18 17:04:02'),
(357, 'ORD20260319000433P8L', 578, 3, 'Áo cardigan phối viền thắt nơ', 'ao-cardigan-phoi-vien-that-no-1713892017', 'FAVT021424SHOLA', 1, 500.00, 400.00, 1, '2026-03-18 17:04:33', '2026-03-18 17:04:33'),
(358, 'ORD20260319001611QEJ', 588, 3, 'ÁO DÀI TAY DÁNG BABYDOLL', 'ao-dai-tay-dang-babydoll-1715508483', '17G1594', 1, 250.00, 240.00, 1, '2026-03-18 17:16:11', '2026-03-18 17:16:11'),
(359, 'ORD20260319105240RH7', 588, 3, 'ÁO DÀI TAY DÁNG BABYDOLL', 'ao-dai-tay-dang-babydoll-1715508483', '17G1594', 1, 250.00, 240.00, 1, '2026-03-19 03:52:40', '2026-03-19 03:52:40'),
(360, 'ORD20260319110518X7Z', 594, 3, 'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG', 'set-ao-2-day-phoi-beo-xep-tang-1773852670', '12G1535', 1, 1000.00, 250.00, 1, '2026-03-19 04:05:18', '2026-03-19 04:05:18'),
(361, 'ORD20260319110738NL8', 578, 3, 'Áo cardigan phối viền thắt nơ', 'ao-cardigan-phoi-vien-that-no-1713892017', 'FAVT021424SHOLA', 1, 500.00, 400.00, 1, '2026-03-19 04:07:38', '2026-03-19 04:07:38'),
(362, 'ORD20260319111420X6N', 594, 3, 'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG', 'set-ao-2-day-phoi-beo-xep-tang-1773852670', '12G1535', 1, 1000.00, 250.00, 0, '2026-03-19 04:14:20', '2026-03-19 04:14:20'),
(363, 'ORD20260319111426ULH', 594, 3, 'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG', 'set-ao-2-day-phoi-beo-xep-tang-1773852670', '12G1535', 1, 1000.00, 250.00, 1, '2026-03-19 04:14:26', '2026-03-19 04:14:26'),
(364, 'ORD20260319111634FII', 594, 3, 'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG', 'set-ao-2-day-phoi-beo-xep-tang-1773852670', '12G1535', 1, 1000.00, 250.00, 0, '2026-03-19 04:16:34', '2026-03-19 04:16:34'),
(365, 'ORD20260319111636WQP', 594, 3, 'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG', 'set-ao-2-day-phoi-beo-xep-tang-1773852670', '12G1535', 1, 1000.00, 250.00, 1, '2026-03-19 04:16:36', '2026-03-19 04:16:36'),
(366, 'ORD20260319111847LEB', 578, 5, 'Áo cardigan phối viền thắt nơ', 'ao-cardigan-phoi-vien-that-no-1713892017', 'FAVT021424SHOLA', 1, 500.00, 400.00, 1, '2026-03-19 04:18:47', '2026-03-19 04:18:47'),
(367, 'ORD20260319204303GDS', 594, 3, 'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG', 'set-ao-2-day-phoi-beo-xep-tang-1773852670', '12G1535', 1, 1000.00, 250.00, 1, '2026-03-19 13:43:03', '2026-03-19 13:43:03'),
(368, 'ORD20260319205357MNJ', 594, 3, 'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG', 'set-ao-2-day-phoi-beo-xep-tang-1773852670', '12G1535', 1, 1000.00, 250.00, 0, '2026-03-19 13:53:57', '2026-03-19 13:53:57'),
(369, 'ORD20260319205400QFT', 594, 3, 'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG', 'set-ao-2-day-phoi-beo-xep-tang-1773852670', '12G1535', 1, 1000.00, 250.00, 1, '2026-03-19 13:54:00', '2026-03-19 13:54:00'),
(370, 'ORD202603232254067TV', 578, 3, 'Áo cardigan phối viền thắt nơ', 'ao-cardigan-phoi-vien-that-no-1713892017', 'FAVT021424SHOLA', 1, 500.00, 400.00, 1, '2026-03-23 15:54:06', '2026-03-23 15:54:06'),
(371, 'ORD20260323230518MYC', 594, 2, 'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG', 'set-ao-2-day-phoi-beo-xep-tang-1773852670', '12G1535', 1, 800.00, 250.00, 1, '2026-03-23 16:05:18', '2026-03-23 16:05:18'),
(372, 'ORD2026032323111435W', 594, 2, 'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG', 'set-ao-2-day-phoi-beo-xep-tang-1773852670', '12G1535', 1, 800.00, 250.00, 1, '2026-03-23 16:11:14', '2026-03-23 16:11:14'),
(373, 'ORD20260323231509DUZ', 594, 2, 'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG', 'set-ao-2-day-phoi-beo-xep-tang-1773852670', '12G1535', 1, 800.00, 250.00, 0, '2026-03-23 16:15:09', '2026-03-23 16:15:09'),
(374, 'ORD20260419104915KNW', 578, 3, 'Áo cardigan phối viền thắt nơ', 'ao-cardigan-phoi-vien-that-no-1713892017', 'FAVT021424SHOLA', 1, 500.00, 400.00, 0, '2026-04-19 03:49:15', '2026-04-19 03:49:15'),
(375, 'ORD20260419104921WSQ', 578, 3, 'Áo cardigan phối viền thắt nơ', 'ao-cardigan-phoi-vien-that-no-1713892017', 'FAVT021424SHOLA', 1, 500.00, 400.00, 1, '2026-04-19 03:49:21', '2026-04-19 03:49:21'),
(376, 'ORD20260424191010FKY', 594, 1, 'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG', 'set-ao-2-day-phoi-beo-xep-tang-1773852670', '12G1535', 1, 800.00, 250.00, 1, '2026-04-24 12:10:10', '2026-04-24 12:10:10'),
(377, 'ORD20260424194932NHJ', 590, 1, 'CÀ VẠT NAM', 'ca-vat-nam-1715508660', '54E2563', 1, 250.00, 240.00, 1, '2026-04-24 12:49:32', '2026-04-24 12:49:32'),
(378, 'ORD20260424194932NHJ', 588, 1, 'ÁO DÀI TAY DÁNG BABYDOLL', 'ao-dai-tay-dang-babydoll-1715508483', '17G1594', 2, 250.00, 240.00, 1, '2026-04-24 12:49:32', '2026-04-24 12:49:32'),
(379, 'ORD20260424195035ILJ', 578, 3, 'Áo cardigan phối viền thắt nơ', 'ao-cardigan-phoi-vien-that-no-1713892017', 'FAVT021424SHOLA', 1, 500.00, 400.00, 1, '2026-04-24 12:50:35', '2026-04-24 12:50:35'),
(380, 'ORD20260424195915ARA', 578, 3, 'Áo cardigan phối viền thắt nơ', 'ao-cardigan-phoi-vien-that-no-1713892017', 'FAVT021424SHOLA', 1, 500.00, 400.00, 1, '2026-04-24 12:59:15', '2026-04-24 12:59:15'),
(381, 'ORD20260425105930FZU', 578, 3, 'Áo cardigan phối viền thắt nơ', 'ao-cardigan-phoi-vien-that-no-1713892017', 'FAVT021424SHOLA', 1, 500.00, 400.00, 1, '2026-04-25 03:59:30', '2026-04-25 03:59:30'),
(382, 'ORD20260425110022O8B', 587, 3, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715507335', '17E3978', 1, 250.00, 220.00, 1, '2026-04-25 04:00:22', '2026-04-25 04:00:22'),
(383, 'ORD20260425111418S8M', 587, 1, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715507335', '17E3978', 1, 250.00, 220.00, 0, '2026-04-25 04:14:18', '2026-04-25 04:14:18'),
(384, 'ORD20260425111418ERY', 587, 1, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715507335', '17E3978', 1, 250.00, 220.00, 0, '2026-04-25 04:14:18', '2026-04-25 04:14:18'),
(385, 'ORD20260425111423FNC', 587, 1, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715507335', '17E3978', 1, 250.00, 220.00, 1, '2026-04-25 04:14:23', '2026-04-25 04:14:23'),
(386, 'ORD20260425151203OQN', 578, 1, 'Áo cardigan phối viền thắt nơ', 'ao-cardigan-phoi-vien-that-no-1713892017', 'FAVT021424SHOLA', 1, 500.00, 400.00, 0, '2026-04-25 08:12:03', '2026-04-25 08:12:03'),
(387, 'ORD202604251515199KW', 578, 1, 'Áo cardigan phối viền thắt nơ', 'ao-cardigan-phoi-vien-that-no-1713892017', 'FAVT021424SHOLA', 1, 500.00, 400.00, 0, '2026-04-25 08:15:19', '2026-04-25 08:15:19'),
(388, 'ORD20260427212701RVU', 590, 1, 'CÀ VẠT NAM', 'ca-vat-nam-1715508660', '54E2563', 1, 250.00, 240.00, 0, '2026-04-27 14:27:01', '2026-04-27 14:27:01'),
(389, 'ORD20260428101658UHI', 587, 1, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715507335', '17E3978', 1, 250.00, 220.00, 1, '2026-04-28 03:16:58', '2026-04-28 03:16:58'),
(390, 'ORD20260428101904BSO', 579, 2, 'Đầm babydoll tay dài cổ sơ mi', 'dam-babydoll-tay-dai-co-so-mi-1713892065', 'CBVH014824SDE', 1, 600.00, 404.00, 1, '2026-04-28 03:19:04', '2026-04-28 03:19:04'),
(391, 'ORD20260428101926CJI', 579, 4, 'Đầm babydoll tay dài cổ sơ mi', 'dam-babydoll-tay-dai-co-so-mi-1713892065', 'CBVH014824SDE', 1, 600.00, 404.00, 1, '2026-04-28 03:19:26', '2026-04-28 03:19:26'),
(392, 'ORD202604281019464IW', 581, 3, 'Váy trẻ em - nữ cá tính', 'ao-polo-nam-cotton-1714026323', 'APC24089', 2, 200.00, 199.00, 0, '2026-04-28 03:19:46', '2026-04-28 03:19:46'),
(393, 'ORD20260428101950BMS', 581, 3, 'Váy trẻ em - nữ cá tính', 'ao-polo-nam-cotton-1714026323', 'APC24089', 2, 200.00, 199.00, 1, '2026-04-28 03:19:50', '2026-04-28 03:19:50'),
(394, 'ORD20260428154836SSO', 578, 1, 'Áo cardigan phối viền thắt nơ', 'ao-cardigan-phoi-vien-that-no-1713892017', 'FAVT021424SHOLA', 1, 500.00, 400.00, 0, '2026-04-28 08:48:36', '2026-04-28 08:48:36'),
(395, 'ORD20260428155924ODT', 578, 1, 'Áo cardigan phối viền thắt nơ', 'ao-cardigan-phoi-vien-that-no-1713892017', 'FAVT021424SHOLA', 1, 500.00, 400.00, 0, '2026-04-28 08:59:24', '2026-04-28 08:59:24');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `posts`
--

CREATE TABLE `posts` (
  `id` int(10) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `thumbnail` varchar(255) NOT NULL,
  `description` longtext DEFAULT NULL,
  `content` longtext NOT NULL,
  `slug` varchar(255) NOT NULL,
  `admin_name` varchar(255) NOT NULL,
  `post_category_id` int(10) UNSIGNED NOT NULL,
  `view_count` int(11) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `posts`
--

INSERT INTO `posts` (`id`, `title`, `thumbnail`, `description`, `content`, `slug`, `admin_name`, `post_category_id`, `view_count`, `created_at`, `updated_at`) VALUES
(46, 'Khai trương cơ sở mới tại Hà đông', '177737112220260428171202hgt3pOd7csG8jGi1IRX0dS1LEEQWX2TvNR7BgO7l.jpg', 'Khai trương cơ sở mới - Nhiều ưu đã đang chờ bạn!', '<p>Ch&uacute;ng t&ocirc;i vui mừng th&ocirc;ng b&aacute;o về việc khai trương hai cơ sở mới tại L&ecirc; Duẩn, mang đến cho qu&yacute; kh&aacute;ch h&agrave;ng những trải nghiệm mua sắm v&agrave; dịch vụ tốt nhất. Sự kiện n&agrave;y đ&aacute;nh dấu một bước tiến quan trọng trong việc mở rộng thương hiệu v&agrave; đ&aacute;p ứng nhu cầu ng&agrave;y c&agrave;ng cao của kh&aacute;ch h&agrave;ng trong khu vực.</p>\r\n\r\n<h3>Chi tiết sự kiện khai trương:</h3>\r\n\r\n<ul>\r\n	<li><strong>Địa điểm mới:</strong> Đường L&ecirc; Duẩn, quận X, th&agrave;nh phố Y.</li>\r\n	<li><strong>Thời gian khai trương:</strong> Ng&agrave;y 15 th&aacute;ng 5, từ 9:00 s&aacute;ng đến 5:00 chiều.</li>\r\n	<li><strong>Hoạt động khai trương:</strong> Ch&uacute;ng t&ocirc;i sẽ tổ chức nhiều hoạt động hấp dẫn như ph&aacute;t voucher giảm gi&aacute;, qu&agrave; tặng miễn ph&iacute; cho kh&aacute;ch h&agrave;ng đầu ti&ecirc;n, v&agrave; c&aacute;c buổi tr&igrave;nh diễn nghệ thuật.</li>\r\n</ul>\r\n\r\n<h3>C&aacute;c dịch vụ v&agrave; sản phẩm tại cơ sở mới:</h3>\r\n\r\n<ul>\r\n	<li><strong>Mua sắm:</strong> Cả hai cơ sở mới đều cung cấp đa dạng sản phẩm từ c&aacute;c ng&agrave;nh h&agrave;ng kh&aacute;c nhau như thời trang, điện tử, mỹ phẩm, v&agrave; đồ gia dụng.</li>\r\n	<li><strong>Dịch vụ:</strong> Kh&aacute;ch h&agrave;ng sẽ được trải nghiệm c&aacute;c dịch vụ chăm s&oacute;c kh&aacute;ch h&agrave;ng tốt nhất, bao gồm hỗ trợ mua sắm, tư vấn sản phẩm, v&agrave; dịch vụ hậu m&atilde;i.</li>\r\n</ul>\r\n\r\n<h3>Ưu đ&atilde;i đặc biệt nh&acirc;n dịp khai trương:</h3>\r\n\r\n<ul>\r\n	<li><strong>Voucher giảm gi&aacute;:</strong> Kh&aacute;ch h&agrave;ng tham dự sự kiện khai trương sẽ nhận được voucher giảm gi&aacute; từ 10% đến 20% cho c&aacute;c đơn h&agrave;ng trong th&aacute;ng đầu ti&ecirc;n.</li>\r\n	<li><strong>Qu&agrave; tặng miễn ph&iacute;:</strong> Những kh&aacute;ch h&agrave;ng đầu ti&ecirc;n đến tham quan cơ sở mới sẽ nhận được qu&agrave; tặng đặc biệt.</li>\r\n	<li><strong>Bốc thăm tr&uacute;ng thưởng:</strong> Trong suốt sự kiện, ch&uacute;ng t&ocirc;i sẽ tổ chức bốc thăm tr&uacute;ng thưởng với nhiều giải thưởng hấp dẫn, bao gồm c&aacute;c sản phẩm v&agrave; dịch vụ cao cấp.</li>\r\n</ul>\r\n\r\n<p>Ch&uacute;ng t&ocirc;i rất mong được ch&agrave;o đ&oacute;n bạn tại hai cơ sở mới tr&ecirc;n đường L&ecirc; Duẩn. Đ&acirc;y l&agrave; cơ hội tuyệt vời để bạn kh&aacute;m ph&aacute; những sản phẩm v&agrave; dịch vụ mới nhất, đồng thời tận hưởng c&aacute;c ưu đ&atilde;i đặc biệt nh&acirc;n dịp khai trương.</p>\r\n\r\n<p>Nếu bạn cần th&ecirc;m th&ocirc;ng tin hoặc hỗ trợ về sự kiện, vui l&ograve;ng li&ecirc;n hệ với ch&uacute;ng t&ocirc;i qua email hoặc số điện thoại hỗ trợ kh&aacute;ch h&agrave;ng. H&atilde;y c&ugrave;ng tham gia sự kiện để c&oacute; những trải nghiệm đ&aacute;ng nhớ!</p>', 'khai-truong-co-so-moi-tai-ha-dong-1777371122', 'Vũ Minh Thảo_Admin', 13, 1, '2026-04-28 10:12:02', '2026-04-28 10:12:30'),
(47, 'Mẹo luôn giữ quần áo luôn mới', '177737138120260428171621helcIXB3n2XI64VFnwgCHYrhRBCzpmfFWeBYU3bc.png', 'Quần áo của bạn nhanh cũ ư ! Hãy đọc bài viết này để biết các mẹo hay giúp ích bạn.', '<p>Để giữ quần &aacute;o của bạn lu&ocirc;n mới v&agrave; bền l&acirc;u, cần phải chăm s&oacute;c v&agrave; bảo quản đ&uacute;ng c&aacute;ch. Dưới đ&acirc;y l&agrave; một số mẹo gi&uacute;p bạn duy tr&igrave; quần &aacute;o lu&ocirc;n trong t&igrave;nh trạng tốt nhất:</p>\r\n\r\n<h3>1. Đọc kỹ nh&atilde;n m&aacute;c</h3>\r\n\r\n<p>Trước khi giặt quần &aacute;o, h&atilde;y lu&ocirc;n đọc nh&atilde;n m&aacute;c để biết c&aacute;ch chăm s&oacute;c th&iacute;ch hợp. C&aacute;c k&yacute; hiệu tr&ecirc;n nh&atilde;n m&aacute;c sẽ cho bạn biết liệu quần &aacute;o c&oacute; thể giặt m&aacute;y, giặt tay, hay cần giặt kh&ocirc;, cũng như nhiệt độ v&agrave; chế độ ủi.</p>\r\n\r\n<h3>2. Ph&acirc;n loại quần &aacute;o trước khi giặt</h3>\r\n\r\n<p>H&atilde;y ph&acirc;n loại quần &aacute;o theo m&agrave;u sắc v&agrave; loại vải trước khi giặt. Điều n&agrave;y gi&uacute;p tr&aacute;nh t&igrave;nh trạng m&agrave;u đậm l&agrave;m loang m&agrave;u v&agrave;o quần &aacute;o m&agrave;u s&aacute;ng, v&agrave; ngăn c&aacute;c loại vải kh&aacute;c nhau g&acirc;y hư hỏng cho nhau.</p>\r\n\r\n<h3>3. Sử dụng chất tẩy rửa nhẹ</h3>\r\n\r\n<p>Sử dụng chất tẩy rửa nhẹ nh&agrave;ng để bảo vệ m&agrave;u sắc v&agrave; cấu tr&uacute;c của vải. Tr&aacute;nh d&ugrave;ng qu&aacute; nhiều chất tẩy rửa v&igrave; n&oacute; c&oacute; thể g&acirc;y hại cho quần &aacute;o v&agrave; l&agrave;m hỏng m&aacute;y giặt.</p>\r\n\r\n<h3>4. Giặt đ&uacute;ng nhiệt độ</h3>\r\n\r\n<p>Đảm bảo giặt quần &aacute;o ở nhiệt độ ph&ugrave; hợp. Nhiệt độ cao c&oacute; thể g&acirc;y co r&uacute;t v&agrave; mất m&agrave;u, trong khi giặt ở nhiệt độ thấp sẽ bảo vệ vải v&agrave; giữ cho m&agrave;u sắc tươi mới hơn.</p>\r\n\r\n<h3>5. Hạn chế sử dụng m&aacute;y sấy</h3>\r\n\r\n<p>M&aacute;y sấy c&oacute; thể l&agrave;m quần &aacute;o co r&uacute;t v&agrave; mất h&igrave;nh dạng. Nếu c&oacute; thể, h&atilde;y phơi quần &aacute;o tự nhi&ecirc;n, tr&aacute;nh &aacute;nh nắng trực tiếp để giữ cho m&agrave;u sắc v&agrave; cấu tr&uacute;c vải được bảo to&agrave;n.</p>\r\n\r\n<h3>6. Sử dụng t&uacute;i giặt cho quần &aacute;o nhạy cảm</h3>\r\n\r\n<p>C&aacute;c loại quần &aacute;o như &aacute;o len, &aacute;o dệt kim, hoặc đồ l&oacute;t n&ecirc;n được giặt trong t&uacute;i giặt để tr&aacute;nh bị k&eacute;o gi&atilde;n hoặc hư hỏng do ma s&aacute;t với c&aacute;c vật dụng kh&aacute;c trong m&aacute;y giặt.</p>\r\n\r\n<h3>7. Xử l&yacute; vết bẩn ngay lập tức</h3>\r\n\r\n<p>Khi quần &aacute;o bị vấy bẩn, h&atilde;y xử l&yacute; ngay lập tức bằng c&aacute;ch thấm nhẹ vết bẩn v&agrave; sử dụng chất tẩy vết bẩn chuy&ecirc;n dụng. Tr&aacute;nh ch&agrave; x&aacute;t mạnh để kh&ocirc;ng l&agrave;m hỏng vải.</p>\r\n\r\n<h3>8. Bảo quản đ&uacute;ng c&aacute;ch</h3>\r\n\r\n<p>H&atilde;y cất giữ quần &aacute;o trong tủ kh&ocirc; r&aacute;o v&agrave; tho&aacute;ng m&aacute;t. D&ugrave;ng m&oacute;c treo quần &aacute;o c&oacute; đệm để tr&aacute;nh l&agrave;m hỏng vai &aacute;o hoặc l&agrave;m biến dạng quần &aacute;o.</p>\r\n\r\n<h3>9. Xoay v&ograve;ng quần &aacute;o</h3>\r\n\r\n<p>Để tr&aacute;nh quần &aacute;o bị m&agrave;i m&ograve;n do sử dụng qu&aacute; thường xuy&ecirc;n, h&atilde;y xoay v&ograve;ng quần &aacute;o của bạn. Thay đổi trang phục mỗi ng&agrave;y sẽ gi&uacute;p quần &aacute;o &iacute;t bị hao m&ograve;n hơn.</p>\r\n\r\n<h3>10. Đầu tư v&agrave;o quần &aacute;o chất lượng</h3>\r\n\r\n<p>Cuối c&ugrave;ng, đầu tư v&agrave;o quần &aacute;o chất lượng sẽ gi&uacute;p ch&uacute;ng bền l&acirc;u hơn. Những sản phẩm tốt thường được l&agrave;m từ vật liệu cao cấp v&agrave; c&oacute; độ bền cao hơn.</p>\r\n\r\n<p>Những mẹo tr&ecirc;n sẽ gi&uacute;p bạn giữ quần &aacute;o lu&ocirc;n trong t&igrave;nh trạng tốt nhất, gi&uacute;p bạn tiết kiệm thời gian v&agrave; tiền bạc trong việc mua sắm v&agrave; chăm s&oacute;c quần &aacute;o mới.</p>', 'meo-luon-giu-quan-ao-luon-moi-1777371381', 'Vũ Minh Thảo_Admin', 16, 1, '2026-04-28 10:16:21', '2026-04-28 10:30:06'),
(48, 'Mẹo phối đồ cho hè này', '1777372031202604281727110QDBuKE1FFMeodNRWqkARRi8g13wfjLLytjsFqDB.jpg', 'Khám phá những tip phối đồ mới mẻ - bớt nhàm', '<p>M&ugrave;a h&egrave; đang đến, mang theo những ng&agrave;y nắng ấm v&agrave; những chuyến d&atilde; ngoại th&uacute; vị. Dưới đ&acirc;y l&agrave; một số mẹo phối đồ gi&uacute;p bạn lu&ocirc;n tự tin v&agrave; thoải m&aacute;i trong m&ugrave;a h&egrave; n&agrave;y:</p>\r\n\r\n<h3>1. Ưu ti&ecirc;n chất liệu nhẹ v&agrave; tho&aacute;ng m&aacute;t</h3>\r\n\r\n<p>Trong m&ugrave;a h&egrave;, việc chọn những loại vải tho&aacute;ng m&aacute;t như cotton, linen, hoặc rayon l&agrave; rất quan trọng. Những chất liệu n&agrave;y gi&uacute;p bạn cảm thấy dễ chịu, tr&aacute;nh b&iacute; b&aacute;ch v&agrave; tạo sự th&ocirc;ng tho&aacute;ng cho l&agrave;n da.</p>\r\n\r\n<h3>2. M&agrave;u sắc s&aacute;ng v&agrave; họa tiết tươi mới</h3>\r\n\r\n<p>M&ugrave;a h&egrave; l&agrave; thời điểm tuyệt vời để thử nghiệm c&aacute;c m&agrave;u sắc s&aacute;ng như trắng, v&agrave;ng, xanh pastel, hoặc hồng nhạt. Những m&agrave;u sắc n&agrave;y gi&uacute;p bạn tr&ocirc;ng tươi trẻ v&agrave; m&aacute;t mẻ hơn. Họa tiết hoa, sọc ngang, v&agrave; họa tiết nhiệt đới cũng l&agrave; lựa chọn phổ biến cho m&ugrave;a h&egrave;.</p>\r\n\r\n<h3>3. Layering nhẹ nh&agrave;ng</h3>\r\n\r\n<p>D&ugrave; m&ugrave;a h&egrave; n&oacute;ng bức, bạn vẫn c&oacute; thể tạo hiệu ứng layering (phối nhiều lớp) bằng c&aacute;ch sử dụng &aacute;o kho&aacute;c nhẹ hoặc cardigan mỏng. Điều n&agrave;y kh&ocirc;ng chỉ tăng th&ecirc;m phong c&aacute;ch m&agrave; c&ograve;n gi&uacute;p bạn ứng ph&oacute; với sự thay đổi thời tiết khi đi từ ngo&agrave;i trời v&agrave;o trong nh&agrave;.</p>\r\n\r\n<h3>4. Đồ bơi v&agrave; trang phục dạo biển</h3>\r\n\r\n<p>Nếu bạn đi biển hoặc bơi lội, h&atilde;y chọn những bộ đồ bơi c&oacute; m&agrave;u sắc rực rỡ v&agrave; ph&ugrave; hợp với d&aacute;ng người. &Aacute;o kho&aacute;c kimono hoặc &aacute;o cho&agrave;ng nhẹ l&agrave; sự lựa chọn tuyệt vời khi đi từ b&atilde;i biển đến qu&aacute;n c&agrave; ph&ecirc; hoặc nh&agrave; h&agrave;ng.</p>\r\n\r\n<h3>5. Gi&agrave;y d&eacute;p thoải m&aacute;i</h3>\r\n\r\n<p>Gi&agrave;y d&eacute;p thoải m&aacute;i l&agrave; điều kh&ocirc;ng thể thiếu trong m&ugrave;a h&egrave;. H&atilde;y chọn c&aacute;c loại d&eacute;p sandal, d&eacute;p xỏ ng&oacute;n, hoặc gi&agrave;y thể thao nhẹ để di chuyển dễ d&agrave;ng v&agrave; giữ cho đ&ocirc;i ch&acirc;n lu&ocirc;n thoải m&aacute;i.</p>\r\n\r\n<h3>6. Phụ kiện hợp l&yacute;</h3>\r\n\r\n<p>Phụ kiện c&oacute; thể tạo điểm nhấn cho trang phục m&ugrave;a h&egrave; của bạn. N&oacute;n rộng v&agrave;nh, k&iacute;nh m&aacute;t, v&agrave; t&uacute;i x&aacute;ch nhẹ nh&agrave;ng l&agrave; những phụ kiện kh&ocirc;ng thể thiếu. H&atilde;y thử đeo những chiếc v&ograve;ng tay, v&ograve;ng cổ hoặc khuy&ecirc;n tai c&oacute; m&agrave;u sắc tươi s&aacute;ng để tăng th&ecirc;m sự th&uacute; vị cho trang phục của bạn.</p>\r\n\r\n<h3>7. Lu&ocirc;n mang theo kem chống nắng</h3>\r\n\r\n<p>D&ugrave; bạn đi đ&acirc;u, kem chống nắng l&agrave; vật dụng kh&ocirc;ng thể thiếu trong m&ugrave;a h&egrave;. H&atilde;y đảm bảo rằng bạn lu&ocirc;n mang theo kem chống nắng để bảo vệ l&agrave;n da khỏi tia UV c&oacute; hại.</p>\r\n\r\n<p>Bằng c&aacute;ch &aacute;p dụng những mẹo phối đồ n&agrave;y, bạn sẽ sẵn s&agrave;ng tận hưởng m&ugrave;a h&egrave; một c&aacute;ch thời trang v&agrave; thoải m&aacute;i. H&atilde;y tự tin thể hiện phong c&aacute;ch của bạn v&agrave; tận hưởng những khoảnh khắc tuyệt vời trong m&ugrave;a h&egrave; n&agrave;y!</p>', 'meo-phoi-do-cho-he-nay-1777372031', 'Vũ Minh thảo', 15, 2, '2026-04-28 10:27:11', '2026-05-02 13:13:34'),
(49, 'Nhận voucher giảm giá tháng 5', '177737210620260428172826bR0eMvKFmk1tTpsz8cWS6R9eULTB6C8okwgs9hu5.jpg', 'Voucher giảm giá', '<p>Trong th&aacute;ng 5 n&agrave;y, ch&uacute;ng t&ocirc;i vui mừng th&ocirc;ng b&aacute;o về chương tr&igrave;nh khuyến m&atilde;i đặc biệt: &quot;Nhận Voucher Giảm Gi&aacute; Th&aacute;ng 5!&quot; Đ&acirc;y l&agrave; cơ hội tuyệt vời để bạn trải nghiệm c&aacute;c sản phẩm v&agrave; dịch vụ với mức gi&aacute; ưu đ&atilde;i, gi&uacute;p bạn tiết kiệm nhiều hơn khi mua sắm.</p>\r\n\r\n<h3>Chi tiết sự kiện:</h3>\r\n\r\n<ul>\r\n	<li><strong>Thời gian &aacute;p dụng:</strong> Từ ng&agrave;y 1/5 đến hết ng&agrave;y 31/5.</li>\r\n	<li><strong>Nội dung khuyến m&atilde;i:</strong> Mỗi kh&aacute;ch h&agrave;ng sẽ nhận được voucher giảm gi&aacute; khi tham gia mua sắm tại cửa h&agrave;ng hoặc trực tuyến. Voucher c&oacute; gi&aacute; trị giảm gi&aacute; từ 10% đến 30% t&ugrave;y theo gi&aacute; trị đơn h&agrave;ng.</li>\r\n</ul>\r\n\r\n<h3>L&agrave;m thế n&agrave;o để nhận voucher?</h3>\r\n\r\n<ul>\r\n	<li><strong>Mua h&agrave;ng trực tuyến:</strong> Khi bạn mua sắm tr&ecirc;n trang web của ch&uacute;ng t&ocirc;i trong thời gian diễn ra chương tr&igrave;nh, bạn sẽ tự động nhận được m&atilde; voucher giảm gi&aacute; sau khi ho&agrave;n tất đơn h&agrave;ng.</li>\r\n	<li><strong>Mua h&agrave;ng trực tiếp:</strong> Nếu bạn đến cửa h&agrave;ng của ch&uacute;ng t&ocirc;i, nh&acirc;n vi&ecirc;n sẽ cung cấp voucher giảm gi&aacute; tại quầy thanh to&aacute;n.</li>\r\n</ul>\r\n\r\n<h3>Điều kiện &aacute;p dụng:</h3>\r\n\r\n<ul>\r\n	<li>Voucher chỉ c&oacute; gi&aacute; trị trong th&aacute;ng 5.</li>\r\n	<li>Mỗi kh&aacute;ch h&agrave;ng chỉ được sử dụng một voucher cho mỗi đơn h&agrave;ng.</li>\r\n	<li>Voucher kh&ocirc;ng c&oacute; gi&aacute; trị quy đổi th&agrave;nh tiền mặt v&agrave; kh&ocirc;ng được &aacute;p dụng chung với c&aacute;c chương tr&igrave;nh khuyến m&atilde;i kh&aacute;c.</li>\r\n</ul>\r\n\r\n<p>Đ&acirc;y l&agrave; cơ hội tuyệt vời để bạn mua sắm những sản phẩm y&ecirc;u th&iacute;ch với gi&aacute; hấp dẫn. H&atilde;y chia sẻ th&ocirc;ng tin về chương tr&igrave;nh &quot;Nhận Voucher Giảm Gi&aacute; Th&aacute;ng 5!&quot; với bạn b&egrave; v&agrave; gia đ&igrave;nh để c&ugrave;ng tận hưởng ưu đ&atilde;i n&agrave;y.</p>\r\n\r\n<p>Nếu bạn c&oacute; bất kỳ c&acirc;u hỏi n&agrave;o về chương tr&igrave;nh hoặc cần hỗ trợ th&ecirc;m, vui l&ograve;ng li&ecirc;n hệ với ch&uacute;ng t&ocirc;i qua email hoặc số điện thoại hỗ trợ kh&aacute;ch h&agrave;ng. Ch&uacute;c bạn c&oacute; những trải nghiệm mua sắm tuyệt vời trong th&aacute;ng 5!</p>', 'nhan-voucher-giam-gia-thang-5-1777372106', 'Vũ Minh thảo', 14, 3, '2026-04-28 10:28:26', '2026-05-02 13:13:27');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `post_categories`
--

CREATE TABLE `post_categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `sort_id` tinyint(4) NOT NULL DEFAULT 0,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `post_categories`
--

INSERT INTO `post_categories` (`id`, `name`, `sort_id`, `slug`, `created_at`, `updated_at`) VALUES
(13, 'Sự kiện tháng 5', 2, 'su-kien-thang-5', '2025-04-29 00:15:50', '2026-04-24 12:23:04'),
(14, 'Giảm giá - Sale off', 6, 'giam-gia-sale-off', '2025-01-19 14:21:09', '2026-04-24 12:19:35'),
(15, 'Tip  phối đồ', 2, 'tip-phoi-do', '2025-04-09 22:58:11', '2025-04-09 22:58:11'),
(16, 'Mẹo vặt với quần áo', 3, 'meo-vat-voi-quan-ao', '2025-03-20 23:47:33', '2025-03-20 23:47:33');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `post_tags`
--

CREATE TABLE `post_tags` (
  `id` int(10) UNSIGNED NOT NULL,
  `post_id` int(10) UNSIGNED NOT NULL,
  `tag_id` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `post_tags`
--

INSERT INTO `post_tags` (`id`, `post_id`, `tag_id`, `created_at`, `updated_at`) VALUES
(4, 46, 8, '2026-04-28 10:12:02', '2026-04-28 10:12:02'),
(5, 47, 8, '2026-04-28 10:16:21', '2026-04-28 10:16:21'),
(6, 48, 8, '2026-04-28 10:27:11', '2026-04-28 10:27:11'),
(7, 49, 8, '2026-04-28 10:28:26', '2026-04-28 10:28:26');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `products`
--

CREATE TABLE `products` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `slug` text NOT NULL,
  `code` varchar(255) NOT NULL,
  `product_category_id` int(10) UNSIGNED NOT NULL,
  `manufacturer_id` int(10) UNSIGNED DEFAULT NULL,
  `description` longtext DEFAULT NULL,
  `maintain` longtext DEFAULT NULL,
  `image` varchar(255) NOT NULL,
  `price_prime` double(8,2) NOT NULL,
  `price` double(8,2) NOT NULL,
  `price_sale` double(8,2) NOT NULL,
  `quantity` int(11) NOT NULL,
  `admin_id` int(10) UNSIGNED NOT NULL,
  `bought` int(11) NOT NULL DEFAULT 0,
  `view_count` int(11) NOT NULL DEFAULT 0,
  `status` int(11) NOT NULL DEFAULT 1,
  `color_id` int(10) UNSIGNED NOT NULL,
  `is_main` tinyint(1) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `products`
--

INSERT INTO `products` (`id`, `name`, `slug`, `code`, `product_category_id`, `manufacturer_id`, `description`, `maintain`, `image`, `price_prime`, `price`, `price_sale`, `quantity`, `admin_id`, `bought`, `view_count`, `status`, `color_id`, `is_main`, `created_at`, `updated_at`) VALUES
(566, 'Đầm midi form suông sát nách thắt nơ lưng', 'dam-midi-form-suong-sat-nach-that-no-lung-1713886623', 'CBLH073023SLA', 1, 2, '<p>-&nbsp;Đầm midi form su&ocirc;ng s&aacute;t n&aacute;ch thắt nơ lưng.</p>\r\n\r\n<p>-&nbsp;Chất liệu sheer tơ tho&aacute;ng m&aacute;t, c&oacute; độ nhăn &iacute;t, bề mặt chất liệu mịn, chất rũ nhẹ v&agrave; độ bền cao.</p>\r\n\r\n<p>- Ph&ugrave; hợp mặc đi l&agrave;m, đi chơi, dạo phố, c&agrave; ph&ecirc; cuối tuần c&ugrave;ng bạn b&egrave;.</p>', '<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>', '171388662320240423223703Th3PNIvc2oRRVFats0do95Qy7qJk4P0xcDzdAFrF.webp', 200.00, 1000.00, 416.00, 1000, 1, 97, 4, 1, 2, 1, '2025-01-25 16:48:07', '2026-03-23 15:56:48'),
(567, 'Đầm midi form suông sát nách thắt nơ lưng', 'dam-midi-form-suong-sat-nach-that-no-lung-1713886676', 'CBLH073023SHO', 1, 2, '<p>-&nbsp;Đầm midi form su&ocirc;ng s&aacute;t n&aacute;ch thắt nơ lưng.</p>\r\n\r\n<p>-&nbsp;Chất liệu sheer tơ tho&aacute;ng m&aacute;t, c&oacute; độ nhăn &iacute;t, bề mặt chất liệu mịn, chất rũ nhẹ v&agrave; độ bền cao.</p>\r\n\r\n<p>- Ph&ugrave; hợp mặc đi l&agrave;m, đi chơi, dạo phố, c&agrave; ph&ecirc; cuối tuần c&ugrave;ng bạn b&egrave;.</p>', '<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>', '171388667620240423223756yL2O8RDVyfNJRXxWz332pYZafWxonpi0Ja00cZMY.webp', 200.00, 1000.00, 416.00, 1000, 1, 61, 1, 1, 8, 0, '2025-03-26 11:07:27', '2026-03-23 15:56:48'),
(568, 'Đầm midi form suông sát nách thắt nơ lưng', 'dam-midi-form-suong-sat-nach-that-no-lung-1713886776', 'CBLH073023SDE', 1, 2, '<p>-&nbsp;Đầm midi form su&ocirc;ng s&aacute;t n&aacute;ch thắt nơ lưng.</p>\r\n\r\n<p>-&nbsp;Chất liệu sheer tơ tho&aacute;ng m&aacute;t, c&oacute; độ nhăn &iacute;t, bề mặt chất liệu mịn, chất rũ nhẹ v&agrave; độ bền cao.</p>\r\n\r\n<p>- Ph&ugrave; hợp mặc đi l&agrave;m, đi chơi, dạo phố, c&agrave; ph&ecirc; cuối tuần c&ugrave;ng bạn b&egrave;.</p>', '<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>', '171388677620240423223936QlPwd8EAwFHshi8rO3p5xM7z8AqS5PUseHlSBNsI.webp', 200.00, 1000.00, 416.00, 1000, 1, 12, 4, 1, 4, 0, '2025-04-19 05:12:58', '2026-03-23 15:56:48'),
(569, 'Quần short jean form basic 2 túi', 'quan-short-jean-form-basic-2-tui-1713890074', 'CBVH104023STR', 1, 3, '<p>-&nbsp;Đầm midi form su&ocirc;ng s&aacute;t n&aacute;ch thắt nơ lưng.</p>\r\n\r\n<p>-&nbsp;Chất liệu sheer tơ tho&aacute;ng m&aacute;t, c&oacute; độ nhăn &iacute;t, bề mặt chất liệu mịn, chất rũ nhẹ v&agrave; độ bền cao.</p>\r\n\r\n<p>- Ph&ugrave; hợp mặc đi l&agrave;m, đi chơi, dạo phố, c&agrave; ph&ecirc; cuối tuần c&ugrave;ng bạn b&egrave;.</p>', '<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>', '171389150020240423235820drc8ojdjtPnbI6wWnHA3itJDkS3qbMjsYa7qx2PC.webp', 200.00, 500.00, 355.00, 1000, 1, 69, 10, 1, 7, 1, '2025-02-17 16:42:30', '2026-05-02 13:38:38'),
(570, 'Quần short jean form basic 2 túi', 'quan-short-jean-form-basic-2-tui-1713890116', 'FAQJ041924XLDE', 1, 1, '<p>-&nbsp;Đầm midi form su&ocirc;ng s&aacute;t n&aacute;ch thắt nơ lưng.</p>\r\n\r\n<p>-&nbsp;Chất liệu sheer tơ tho&aacute;ng m&aacute;t, c&oacute; độ nhăn &iacute;t, bề mặt chất liệu mịn, chất rũ nhẹ v&agrave; độ bền cao.</p>\r\n\r\n<p>- Ph&ugrave; hợp mặc đi l&agrave;m, đi chơi, dạo phố, c&agrave; ph&ecirc; cuối tuần c&ugrave;ng bạn b&egrave;.</p>', '<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>', '171389011620240423233516XnPjTDBGC4n23UuMDc8YpgdqMkRy4HcXPcNYHice.webp', 200.00, 800.00, 590.00, 1000, 1, 13, 1, 1, 4, 0, '2025-02-03 19:53:37', '2025-02-03 19:53:37'),
(571, 'Áo kiểu cổ trụ thắt nơ tay cánh tiên', 'ao-kieu-co-tru-that-no-tay-canh-tien-1713891606', 'C0BVH104023STR', 1, 3, '<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>', '<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>', '171389160620240424000006xCoK8ejOb1g6iznsOVRxeyqRRKrV3KE5PFoYUY3A.webp', 355.00, 500.00, 400.00, 1000, 1, 51, 5, 1, 9, 1, '2025-01-27 01:20:35', '2026-05-02 08:10:08'),
(572, 'Áo kiểu cổ trụ thắt nơ tay cánh tiên', 'ao-kieu-co-tru-that-no-tay-canh-tien-1713891681', 'CBVH104023SDE', 1, 3, '<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>', '<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>', '171389168120240424000121qFHdKwiEgDyQRjHMsZ4H2Li45S2EmtSPBrWiMhkc.webp', 355.00, 500.00, 400.00, 1000, 1, 18, 3, 1, 4, 1, '2025-01-29 19:02:07', '2026-05-02 08:10:11'),
(573, 'Áo kiểu cổ trụ thắt nơ tay cánh tiên', 'ao-kieu-co-tru-that-no-tay-canh-tien-1713891811', 'CBVH104023SCA01', 1, 3, '<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>', '<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>', '171389181120240424000331QSiE2OeGkao9bPCi3n16Qr7F8wiCEB6TtpMuGbmw.webp', 355.00, 500.00, 400.00, 1000, 1, 33, 1, 1, 7, 1, '2025-03-07 19:08:51', '2025-03-07 19:08:51'),
(574, 'Đầm midi linen 2 dây thắt nơ vai', 'dam-midi-linen-2-day-that-no-vai-1713891857', 'FAQH012424SHO', 1, 3, '<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>', '<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>', '17138918572024042400041767kPseWRA24p8zQCu5INcJ4YKKEFNMFj7rATsngY.webp', 355.00, 500.00, 400.00, 1000, 1, 8, 0, 1, 8, 1, '2025-01-03 14:37:55', '2025-01-03 14:37:55'),
(575, 'Đầm midi linen 2 dây thắt nơ vai', 'dam-midi-linen-2-day-that-no-vai-1713891891', 'FAQH012424SLA', 1, 3, '<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>', '<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>', '1713891891202404240004515oUP1lPuOX9NRrDnUbrGm4hso9v5DoqY487Oi5zg.webp', 355.00, 500.00, 400.00, 999, 1, 39, 1, 1, 2, 0, '2025-02-25 15:43:02', '2025-02-25 15:43:02'),
(576, 'Đầm midi linen 2 dây thắt nơ vai', 'dam-midi-linen-2-day-that-no-vai-1713891920', 'FAQH012424SNAN', 1, 3, '<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>', '<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>', '171389192020240424000520ExHnchu1So5IsCfJ1DHCT5nCf3ayVcLTB0vK0gMb.webp', 355.00, 500.00, 400.00, 1000, 1, 71, 5, 1, 6, 1, '2025-01-31 10:41:26', '2026-05-02 08:09:51'),
(578, 'Áo cardigan phối viền thắt nơ', 'ao-cardigan-phoi-vien-that-no-1713892017', 'FAVT021424SHOLA', 1, 3, '<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>', '<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>', '171389201720240424000657RAHoy1gKg2edfp3NmMbpU6lTRLtzZAomaGZBatBC.jpg', 355.00, 500.00, 400.00, 990, 1, 43, 27, 1, 2, 1, '2025-04-16 06:18:06', '2026-05-02 13:13:14'),
(579, 'Đầm babydoll tay dài cổ sơ mi', 'dam-babydoll-tay-dai-co-so-mi-1713892065', 'CBVH014824SDE', 1, 3, '<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>', '<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>', '171389206520240424000745gTMrIdfmTEkhaImDiRgYBzkY4pKQB3JRru6cZYRQ.webp', 285.00, 600.00, 404.00, 998, 1, 86, 6, 1, 4, 1, '2025-03-16 23:26:13', '2026-05-02 13:13:01'),
(580, 'Đầm babydoll tay dài cổ sơ mi', 'dam-babydoll-tay-dai-co-so-mi-1713892086', 'CBVH014824SKE', 1, 3, '<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>', '<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>', '17138921362024042400085664wd0OSPncVuhFpMDq9wgOWbWQKc7NhhPvlKqJCR.webp', 285.00, 600.00, 404.00, 1000, 1, 98, 7, 1, 9, 1, '2025-03-01 02:16:49', '2026-03-18 17:03:39'),
(581, 'Váy trẻ em - nữ cá tính', 'ao-polo-nam-cotton-1714026323', 'APC24089', 3, 1, '<h1>Thiết Kế Can Phối Lịch L&atilde;m</h1>', NULL, '171435654320240429090903NljPmIPJvQDIoUHZifUYlCVOWdKQ7k6E0jqEVX8K.jpg', 150.00, 200.00, 199.00, 998, 1, 43, 7, 1, 2, 1, '2025-03-12 13:05:29', '2026-04-28 03:19:39'),
(582, 'Áo thun trơn FIT', 'ao-thun-tron-fit-1714894720', '57E3464', 2, 2, '<p>&Aacute;o thun nam cổ tr&ograve;n, tay ngắn, kiểu d&aacute;ng Slim fit, form cơ bản.</p>\r\n\r\n<p>Chất liệu thun cao cấp, mang đến cho bạn nam sự trẻ trung, năng động nhưng cũng kh&ocirc;ng k&eacute;m phần hiện đại</p>', '<p>Chi tiết bảo quản sản phẩm :&nbsp;</p>\r\n\r\n<p><strong>* C&aacute;c sản phẩm thuộc d&ograve;ng cao cấp (Senora) v&agrave; &aacute;o kho&aacute;c (dạ, tweed,&nbsp;l&ocirc;ng, phao) chỉ giặt kh&ocirc;,&nbsp;tuyệt đối kh&ocirc;ng giặt ướt.</strong></p>', '171489517020240505144610xsE8uDQpnwbgs77c8RKlyXwLnM9M4nEe8t135lmi.jpg', 200.00, 350.00, 320.00, 1000, 1, 7, 0, 1, 9, 1, '2025-02-25 10:36:56', '2025-02-25 10:36:56'),
(583, 'Áo thun nam DRX', 'ao-thun-nam-drx-1714894997', '57E3025', 2, 3, '<p>&Aacute;o thun cổ tr&ograve;n, tay ngắn. D&aacute;ng xu&ocirc;ng. In h&igrave;nh v&agrave; chữ mặt trước.</p>\r\n\r\n<p>Mang phong c&aacute;ch khỏe khoắn, năng động với chất liệu thun co gi&atilde;n v&agrave; thấm h&uacute;t mồ h&ocirc;i tốt l&agrave; 1 team kh&ocirc;ng thể thiếu trong tủ đồ m&ugrave;a h&egrave; của mọi gia đ&igrave;nh. &Aacute;o c&oacute; độ co gi&atilde;n tốt, bền chắc, tho&aacute;ng m&aacute;t, thấm h&uacute;t mồ h&ocirc;i. Họa tiết in trẻ trung, nổi bật v&ocirc; c&ugrave;ng bắt mắt, l&agrave; điểm nhấn cho chiếc &aacute;o th&ecirc;m phần ấn tượng hơn.</p>', NULL, '1714895236202405051447162lKRQUZvB6diSBaZZCicH922vOTvnB1ZpIhEKDJi.jpg', 250.00, 300.00, 270.00, 1000, 1, 6, 1, 1, 7, 1, '2025-03-07 13:48:17', '2026-03-18 16:09:37'),
(584, 'Balo da trơn', 'balo-da-tron-1714895486', '51A1351', 4, 1, '<p>Balo da PU. Đ&oacute;ng mở bằng kh&oacute;a k&eacute;o kim loại. C&oacute; một quai cầm tay v&agrave; hai quai đeo vai c&oacute; thể điều chỉnh ở ph&iacute;a sau.&nbsp;</p>', '<p>Chi tiết bảo quản sản phẩm :&nbsp;</p>\r\n\r\n<p><strong>* C&aacute;c sản phẩm thuộc d&ograve;ng cao cấp (Senora) v&agrave; &aacute;o kho&aacute;c (dạ, tweed,&nbsp;l&ocirc;ng, phao) chỉ giặt kh&ocirc;,&nbsp;tuyệt đối kh&ocirc;ng giặt ướt.</strong></p>\r\n\r\n<p>* Vải dệt kim: sau khi giặt sản phẩm phải được phơi ngang tr&aacute;nh bai gi&atilde;n.</p>\r\n\r\n<p>* Vải voan, lụa, chiffon n&ecirc;n giặt bằng tay.</p>\r\n\r\n<p>* Vải th&ocirc;, tuytsi, kaki kh&ocirc;ng c&oacute; phối hay trang tr&iacute; đ&aacute; cườm th&igrave; c&oacute; thể giặt m&aacute;y.</p>\r\n\r\n<p>* Vải th&ocirc;, tuytsi, kaki c&oacute;&nbsp;phối m&agrave;u tương phản hay trang tr&iacute; voan, lụa, đ&aacute; cườm th&igrave; cần giặt tay.</p>\r\n\r\n<p>* Đồ Jeans n&ecirc;n hạn chế giặt bằng m&aacute;y giặt v&igrave; sẽ l&agrave;m phai m&agrave;u jeans. Nếu giặt th&igrave;&nbsp;n&ecirc;n lộn tr&aacute;i sản phẩm khi giặt, đ&oacute;ng khuy, k&eacute;o kh&oacute;a, kh&ocirc;ng n&ecirc;n giặt chung c&ugrave;ng đồ s&aacute;ng m&agrave;u, tr&aacute;nh d&iacute;nh m&agrave;u v&agrave;o c&aacute;c sản phẩm kh&aacute;c.&nbsp;</p>\r\n\r\n<p>* C&aacute;c sản phẩm cần được giặt ngay kh&ocirc;ng ng&acirc;m tr&aacute;nh bị loang m&agrave;u, ph&acirc;n biệt m&agrave;u v&agrave; loại vải để tr&aacute;nh trường hợp vải phai. Kh&ocirc;ng n&ecirc;n giặt sản phẩm với x&agrave; ph&ograve;ng c&oacute; chất tẩy mạnh, n&ecirc;n giặt c&ugrave;ng x&agrave; ph&ograve;ng pha lo&atilde;ng.</p>\r\n\r\n<p>* C&aacute;c sản phẩm c&oacute; thể&nbsp;giặt bằng m&aacute;y th&igrave; chỉ n&ecirc;n để chế độ giặt nhẹ, vắt mức trung b&igrave;nh v&agrave; n&ecirc;n ph&acirc;n c&aacute;c loại sản phẩm c&ugrave;ng m&agrave;u v&agrave; c&ugrave;ng loại vải khi giặt.</p>\r\n\r\n<p>* N&ecirc;n phơi sản phẩm tại chỗ tho&aacute;ng m&aacute;t, tr&aacute;nh &aacute;nh nắng trực tiếp sẽ dễ bị phai bạc m&agrave;u, n&ecirc;n l&agrave;m kh&ocirc; quần &aacute;o bằng c&aacute;ch phơi ở những điểm gi&oacute; sẽ giữ m&agrave;u vải tốt hơn.</p>\r\n\r\n<p>* Những chất vải 100% cotton, kh&ocirc;ng n&ecirc;n phơi sản phẩm bằng mắc &aacute;o m&agrave; n&ecirc;n vắt ngang sản phẩm l&ecirc;n d&acirc;y phơi để tr&aacute;nh t&igrave;nh trạng rạn vải.</p>\r\n\r\n<p>* Khi ủi sản phẩm bằng b&agrave;n l&agrave; v&agrave; sử dụng chế độ hơi nước sẽ l&agrave;m cho sản phẩm dễ ủi phẳng, m&aacute;t v&agrave; kh&ocirc;ng bị ch&aacute;y, giữ m&agrave;u sản phẩm được đẹp v&agrave; bền l&acirc;u hơn. Nhiệt độ của b&agrave;n l&agrave; t&ugrave;y theo từng loại vải.&nbsp;</p>', '171489548620240505145126tofctXNZQRqgmnq0jRdeDD2eYiQuy7H3R1QzlXCc.jpg', 250.00, 300.00, 280.00, 1000, 1, 7, 2, 1, 5, 1, '2025-02-11 13:10:37', '2026-04-24 12:28:57'),
(585, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715506062', '17E3986', 2, 2, '<p>- &Aacute;o sơ mi tay d&agrave;i cổ đức kẻ sọc lịch thiệp.</p>\r\n\r\n<p>- Thiết kế kiểu&nbsp;d&aacute;ng regular rộng thoải m&aacute;i.</p>\r\n\r\n<p>- Họa tiết&nbsp;kẻ l&agrave; điểm nhấn cho chiếc &aacute;o th&ecirc;m trẻ trung v&agrave; bắt mắt</p>\r\n\r\n<p>- Kết hợp&nbsp;c&ugrave;ng quần &acirc;u, quần jeans, kaki ph&ugrave; hợp diện đi l&agrave;m, đi chơi, gặp gỡ đối t&aacute;c.</p>\r\n\r\n<p><strong>Th&ocirc;ng tin mẫu:</strong></p>\r\n\r\n<p><strong>Chiều cao:</strong>&nbsp;175 cm</p>\r\n\r\n<p><strong>C&acirc;n nặng:</strong>&nbsp;70 kg</p>\r\n\r\n<p><strong>Số đo 3 v&ograve;ng:</strong>98-75-97 cm</p>\r\n\r\n<p>Mẫu mặc size L</p>', NULL, '171550606220240512162742IBLbrH4bNZO1EfXxqwu47lACH8FcjuqBRVAXZiUO.png', 200.00, 250.00, 220.00, 990, 1, 15, 5, 1, 9, 1, '2025-01-12 00:28:13', '2026-03-19 08:57:58'),
(586, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715506368', '17E3900', 2, 2, '<p>- &Aacute;o sơ mi tay d&agrave;i cổ đức kẻ sọc lịch thiệp.</p>\r\n\r\n<p>- Thiết kế kiểu&nbsp;d&aacute;ng regular rộng thoải m&aacute;i.</p>\r\n\r\n<p>- Họa tiết&nbsp;kẻ l&agrave; điểm nhấn cho chiếc &aacute;o th&ecirc;m trẻ trung v&agrave; bắt mắt</p>\r\n\r\n<p>- Kết hợp&nbsp;c&ugrave;ng quần &acirc;u, quần jeans, kaki ph&ugrave; hợp diện đi l&agrave;m, đi chơi, gặp gỡ đối t&aacute;c.</p>\r\n\r\n<p><strong>Th&ocirc;ng tin mẫu:</strong></p>\r\n\r\n<p><strong>Chiều cao:</strong>&nbsp;175 cm</p>\r\n\r\n<p><strong>C&acirc;n nặng:</strong>&nbsp;70 kg</p>\r\n\r\n<p><strong>Số đo 3 v&ograve;ng:</strong>98-75-97 cm</p>\r\n\r\n<p>Mẫu mặc size L</p>', NULL, '171550636820240512163248TGpAAYb1RhBsW8dXaRNWt8zWfV1r81X7Lss4XMhg.png', 200.00, 250.00, 220.00, 1000, 1, 53, 2, 1, 9, 1, '2025-02-20 10:49:18', '2025-02-20 10:49:18'),
(587, 'ÁO SƠ MI HỌA TIẾT KẺ', 'ao-so-mi-hoa-tiet-ke-1715507335', '17E3978', 2, 2, '<p>- &Aacute;o sơ mi tay d&agrave;i cổ đức kẻ sọc lịch thiệp.</p>\r\n\r\n<p>- Thiết kế kiểu&nbsp;d&aacute;ng regular rộng thoải m&aacute;i.</p>\r\n\r\n<p>- Họa tiết&nbsp;kẻ l&agrave; điểm nhấn cho chiếc &aacute;o th&ecirc;m trẻ trung v&agrave; bắt mắt</p>\r\n\r\n<p>- Kết hợp&nbsp;c&ugrave;ng quần &acirc;u, quần jeans, kaki ph&ugrave; hợp diện đi l&agrave;m, đi chơi, gặp gỡ đối t&aacute;c.</p>\r\n\r\n<p><strong>Th&ocirc;ng tin mẫu:</strong></p>\r\n\r\n<p><strong>Chiều cao:</strong>&nbsp;175 cm</p>\r\n\r\n<p><strong>C&acirc;n nặng:</strong>&nbsp;70 kg</p>\r\n\r\n<p><strong>Số đo 3 v&ograve;ng:</strong>98-75-97 cm</p>\r\n\r\n<p>Mẫu mặc size L</p>', NULL, '171550733520240512164855VYcPJXwBaMVJCCYazgiSoSoQPwZnVBpmzMHSGThi.jpg', 200.00, 250.00, 220.00, 996, 1, 22, 9, 1, 9, 1, '2025-04-10 04:41:49', '2026-04-28 10:28:57'),
(588, 'ÁO DÀI TAY DÁNG BABYDOLL', 'ao-dai-tay-dang-babydoll-1715508483', '17G1594', 3, 2, '<p>Thiết kế &aacute;o&nbsp;cổ tr&ograve;n diềm b&egrave;o nhỏ. Tay d&agrave;i bo chun co gi&atilde;n ở gấu. D&aacute;ng &aacute;o babydoll x&ograve;e đ&aacute;ng y&ecirc;u. Điểm nhấn l&agrave; h&agrave;ng hoa nh&iacute; được th&ecirc;u tỉ mỉ.&nbsp;Sử dụng chất vải th&ocirc; 1 lớp mềm mịn mang lại sự thoải m&aacute;i tuyệt đối cho b&eacute; y&ecirc;u.</p>\r\n\r\n<p><strong>Th&ocirc;ng tin mẫu:</strong></p>\r\n\r\n<p><strong>Chiều cao:</strong>&nbsp;128&nbsp;cm</p>\r\n\r\n<p><strong>C&acirc;n nặng:</strong>&nbsp;28&nbsp;kg</p>\r\n\r\n<p><strong>Mẫu mặc size 8-9</strong></p>\r\n\r\n<p>Lưu &yacute;: M&agrave;u sắc sản phẩm thực tế sẽ c&oacute; sự ch&ecirc;nh lệch nhỏ so với ảnh&nbsp;do điều kiện &aacute;nh s&aacute;ng khi chụp v&agrave; m&agrave;u sắc hiển thị&nbsp;qua mản h&igrave;nh m&aacute;y t&iacute;nh/ điện&nbsp;thoại.</p>', NULL, '17155084832024051217080388Wh3KFOAt7ql65nrpwtHbzSWxMx4Nc37KR7ce8a.jpg', 200.00, 250.00, 240.00, 989, 1, 41, 10, 1, 9, 0, '2025-04-15 15:01:15', '2026-04-24 12:49:04'),
(589, 'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG', 'set-ao-2-day-phoi-beo-xep-tang-1715508545', '12G1532', 3, 2, '<p>Thiết kế &aacute;o&nbsp;cổ tr&ograve;n diềm b&egrave;o nhỏ. Tay d&agrave;i bo chun co gi&atilde;n ở gấu. D&aacute;ng &aacute;o babydoll x&ograve;e đ&aacute;ng y&ecirc;u. Điểm nhấn l&agrave; h&agrave;ng hoa nh&iacute; được th&ecirc;u tỉ mỉ.&nbsp;Sử dụng chất vải th&ocirc; 1 lớp mềm mịn mang lại sự thoải m&aacute;i tuyệt đối cho b&eacute; y&ecirc;u.</p>\r\n\r\n<p><strong>Th&ocirc;ng tin mẫu:</strong></p>\r\n\r\n<p><strong>Chiều cao:</strong>&nbsp;128&nbsp;cm</p>\r\n\r\n<p><strong>C&acirc;n nặng:</strong>&nbsp;28&nbsp;kg</p>\r\n\r\n<p><strong>Mẫu mặc size 8-9</strong></p>\r\n\r\n<p>Lưu &yacute;: M&agrave;u sắc sản phẩm thực tế sẽ c&oacute; sự ch&ecirc;nh lệch nhỏ so với ảnh&nbsp;do điều kiện &aacute;nh s&aacute;ng khi chụp v&agrave; m&agrave;u sắc hiển thị&nbsp;qua mản h&igrave;nh m&aacute;y t&iacute;nh/ điện&nbsp;thoại.</p>', NULL, '177703494420260424194904cUfoMvuYhd4Dh35DI083A3bXJaMJFy1zt08FBQfM.jpg', 200.00, 250.00, 240.00, 1000, 1, 40, 2, 1, 7, 0, '2025-04-16 13:00:51', '2026-04-24 12:49:04'),
(590, 'CÀ VẠT NAM', 'ca-vat-nam-1715508660', '54E2563', 4, 2, '<p>Họa tiết thanh lịch m&agrave;u sắc đa dạng, C&agrave; vạt đẹp sẽ l&agrave; phụ kiện gi&uacute;p c&aacute;c qu&yacute; &ocirc;ng nổi bật đầy nam t&iacute;nh. Chất liệu lụa cao cấp mềm mịn tạo cảm gi&aacute;c thoải m&aacute;i khi sử dụng.</p>\r\n\r\n<p>Phối hợp c&ugrave;ng với vest tạo n&ecirc;n một phong c&aacute;ch thời&nbsp;trang mới mẻ, lịch sự v&agrave; trang trọng.</p>\r\n\r\n<p>M&agrave;u sắc:&nbsp;Bạc H&agrave; -&nbsp;Xanh Cổ Vịt Đậm -&nbsp;Xanh Dương Đậm -&nbsp;Họa tiết Ghi Kh&oacute;i</p>', NULL, '171550866020240512171100kA6iVA5Dp4hjzv1HJtZSHTUOei5bnVNUw4AZPAwb.jpg', 200.00, 250.00, 240.00, 981, 1, 77, 8, 1, 10, 1, '2025-04-04 20:00:31', '2026-04-27 14:26:49'),
(594, 'SET ÁO 2 DÂY PHỐI BÈO XẾP TẦNG', 'set-ao-2-day-phoi-beo-xep-tang-1773852670', '12G1535', 3, 3, '<p>Thiết kế &aacute;o&nbsp;cổ tr&ograve;n diềm b&egrave;o nhỏ. Tay d&agrave;i bo chun co gi&atilde;n ở gấu. D&aacute;ng &aacute;o babydoll x&ograve;e đ&aacute;ng y&ecirc;u. Điểm nhấn l&agrave; h&agrave;ng hoa nh&iacute; được th&ecirc;u tỉ mỉ.&nbsp;Sử dụng chất vải th&ocirc; 1 lớp mềm mịn mang lại sự thoải m&aacute;i tuyệt đối cho b&eacute; y&ecirc;u.</p>\r\n\r\n<p><strong>Th&ocirc;ng tin mẫu:</strong></p>\r\n\r\n<p><strong>Chiều cao:</strong>&nbsp;128&nbsp;cm</p>\r\n\r\n<p><strong>C&acirc;n nặng:</strong>&nbsp;28&nbsp;kg</p>\r\n\r\n<p><strong>Mẫu mặc size 8-9</strong></p>\r\n\r\n<p>Lưu &yacute;: M&agrave;u sắc sản phẩm thực tế sẽ c&oacute; sự ch&ecirc;nh lệch nhỏ so với ảnh&nbsp;do điều kiện &aacute;nh s&aacute;ng khi chụp v&agrave; m&agrave;u sắc hiển thị&nbsp;qua mản h&igrave;nh m&aacute;y t&iacute;nh/ điện&nbsp;thoại.</p>', NULL, '177385267020260318235110tzcrFFT3BXgyxB4J6sjwzkN52n1yVAItg0vIQDqM.jpg', 230.00, 800.00, 250.00, 0, 1, 3, 9, 1, 3, 1, '2026-03-18 16:51:10', '2026-04-25 05:10:15'),
(601, 'Áo voan tơ in hoa cổ bèo tay phồng', 'ao-voan-to-in-hoa-co-beo-tay-phong-1777705974', 'A12354', 1, 3, '<p><strong>&Aacute;o Voan Tơ In Hoa Cổ B&egrave;o Tay Phồng&nbsp;</strong></p>\r\n\r\n<p>&Aacute;o voan tơ in hoa cổ b&egrave;o tay phồng mang đến vẻ đẹp dịu d&agrave;ng, nữ t&iacute;nh v&agrave; đầy cuốn h&uacute;t. Thiết kế&nbsp;<strong>cổ b&egrave;o</strong>&nbsp;mềm mại tạo điểm nhấn duy&ecirc;n d&aacute;ng cho phần cổ &aacute;o, kết hợp&nbsp;<strong>tay phồng</strong>&nbsp;gi&uacute;p tổng thể th&ecirc;m phần nhẹ nh&agrave;ng v&agrave; thanh lịch. Họa tiết&nbsp;<strong>in hoa</strong>&nbsp;mang lại cảm gi&aacute;c tươi tắn, trẻ trung v&agrave; rất ph&ugrave; hợp với phong c&aacute;ch ngọt ng&agrave;o.</p>\r\n\r\n<p>Chất liệu&nbsp;<strong>tơ</strong>&nbsp;mỏng nhẹ, mềm mại v&agrave; c&oacute; độ rũ tự nhi&ecirc;n, tạo cảm gi&aacute;c tho&aacute;ng m&aacute;t v&agrave; thoải m&aacute;i khi mặc. Vải nhẹ, bay bổng gi&uacute;p chiếc &aacute;o trở n&ecirc;n uyển chuyển v&agrave; dễ phối trong nhiều ho&agrave;n cảnh.</p>\r\n\r\n<p><strong>Đơn vị chịu tr&aacute;ch nhiệm sản phẩm:</strong>&nbsp;C&ocirc;ng ty Cổ Phần Sản Xuất Thương Mại T&acirc;m Minh Ph&aacute;t<br />\r\n<strong>Xuất xứ:</strong>&nbsp;Việt Nam</p>', '<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>', '177770597420260502141254WQGZDpr80Bt1fAWjPEGA0rSCXo6ynOwRQLEFPZvA.jpg', 300.00, 550.00, 450.00, 1000, 19, 0, 0, 1, 9, 1, '2026-05-02 07:12:54', '2026-05-02 07:12:54'),
(602, 'Áo kiểu sọc tay phồng phối bèo ngực', 'ao-kieu-soc-tay-phong-phoi-beo-nguc-1777706078', 'A12353', 1, 3, '<p><strong>&Aacute;o Kiểu Sọc Tay Phồng Phối B&egrave;o Ngực&nbsp;</strong></p>\r\n\r\n<p>&Aacute;o kiểu sọc tay phồng phối b&egrave;o ngực mang phong c&aacute;ch nữ t&iacute;nh, trẻ trung v&agrave; đầy duy&ecirc;n d&aacute;ng. Thiết kế&nbsp;<strong>tay phồng</strong>&nbsp;gi&uacute;p tạo điểm nhấn mềm mại cho phần vai, đồng thời che khuyết điểm bắp tay hiệu quả. Chi tiết&nbsp;<strong>b&egrave;o ngực</strong>&nbsp;nhẹ nh&agrave;ng kết hợp họa tiết&nbsp;<strong>sọc</strong>&nbsp;tạo n&ecirc;n tổng thể h&agrave;i h&ograve;a, vừa nổi bật vừa thanh lịch.</p>\r\n\r\n<p>Chất liệu&nbsp;<strong>linen sọc</strong>&nbsp;tho&aacute;ng m&aacute;t, nhẹ v&agrave; c&oacute; độ rũ tự nhi&ecirc;n, mang lại cảm gi&aacute;c dễ chịu khi mặc. Bề mặt vải c&oacute; v&acirc;n sọc tinh tế gi&uacute;p trang phục tr&ocirc;ng hiện đại, dễ phối v&agrave; ph&ugrave; hợp trong nhiều ho&agrave;n cảnh.</p>\r\n\r\n<p><strong>Đơn vị chịu tr&aacute;ch nhiệm sản phẩm:</strong>&nbsp;C&ocirc;ng ty Cổ Phần Sản Xuất Thương Mại T&acirc;m Minh Ph&aacute;t<br />\r\n<strong>Xuất xứ:</strong>&nbsp;Việt Nam</p>', '<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>', '177770611420260502141514A4SYoEjsDJclk00ZkPeewKlbxihK4Xbb2LHzVr42.jpg', 300.00, 650.00, 409.00, 99, 19, 0, 0, 1, 8, 1, '2026-05-02 07:14:38', '2026-05-02 07:15:14'),
(603, 'Quần tây dài ống suông', 'quan-tay-dai-ong-suong-1777709543', 'A12352', 1, 3, '<p><strong>Quần T&acirc;y D&agrave;i Ống Su&ocirc;ng</strong></p>\r\n\r\n<p>Quần t&acirc;y d&agrave;i ống su&ocirc;ng mang phong c&aacute;ch thanh lịch, tối giản nhưng vẫn rất hiện đại v&agrave; dễ ứng dụng. Thiết kế&nbsp;<strong>ống su&ocirc;ng</strong>&nbsp;gi&uacute;p tạo cảm gi&aacute;c đ&ocirc;i ch&acirc;n d&agrave;i v&agrave; thon gọn hơn, đồng thời mang lại sự thoải m&aacute;i khi vận động. Form quần gọn g&agrave;ng, đứng d&aacute;ng, ph&ugrave; hợp với nhiều v&oacute;c d&aacute;ng v&agrave; m&ocirc;i trường kh&aacute;c nhau.</p>\r\n\r\n<p>Chất liệu&nbsp;<strong>sẹc H&agrave;n</strong>&nbsp;c&oacute; bề mặt vải mịn, đứng form tốt v&agrave; &iacute;t nhăn, gi&uacute;p quần lu&ocirc;n giữ được vẻ chỉn chu, lịch sự. Vải c&oacute; độ d&agrave;y vừa phải, tạo cảm gi&aacute;c thoải m&aacute;i khi mặc suốt ng&agrave;y d&agrave;i, ph&ugrave; hợp cho cả đi l&agrave;m lẫn đi chơi.</p>\r\n\r\n<p><strong>Đơn vị chịu tr&aacute;ch nhiệm sản phẩm:</strong>&nbsp;C&ocirc;ng ty Cổ Phần Sản Xuất Thương Mại T&acirc;m Minh Ph&aacute;t<br />\r\n<strong>Xuất xứ:</strong>&nbsp;Việt Nam</p>', '<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>', '177770954320260502151223sMvod9pC0xsUya8BviExo3zr8z4mu2zVIxQ39dsL.jpg', 400.00, 700.00, 566.00, 49, 19, 0, 2, 1, 9, 1, '2026-05-02 08:12:23', '2026-05-02 13:34:42'),
(604, 'Quần dài ống đứng lưng liền đính nơ hông', 'quan-dai-ong-dung-lung-lien-dinh-no-hong-1777709666', 'A123511', 1, 3, '<p>Chi tiết sản phẩm</p>\r\n\r\n<p>-&nbsp;Quần d&agrave;i ống đứng lưng liền đ&iacute;nh nơ h&ocirc;ng.</p>\r\n\r\n<p>-&nbsp;Chất liệu casmia mềm mịn đứng form, cứng c&aacute;p, c&oacute; độ bền cao v&agrave; d&agrave;y dặn, bền bỉ theo thời gian.</p>\r\n\r\n<p>- Ph&ugrave; hợp mặc đi l&agrave;m, dạo phố, c&agrave; ph&ecirc; cuối tuần c&ugrave;ng bạn b&egrave;.</p>\r\n\r\n<p>Th&ocirc;ng số sản phẩm:</p>\r\n\r\n<p>- D&agrave;i sườn quần dưới lưng: 97.5 - 98 - 98.5 - 99<br />\r\n- Rộng eo: 66 - 70 - 74 - 78<br />\r\n- Rộng ống: 43 - 44 - 45 - 46</p>', '<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>', '177770966620260502151426FKOs4jmxSoVkao428MnYctJbc6IbqoBOSTv38bTk.jpg', 350.00, 600.00, 495.00, 96, 19, 0, 1, 1, 5, 0, '2026-05-02 08:14:27', '2026-05-02 08:17:54'),
(605, 'Quần dài ống đứng lưng liền đính nơ hông', 'quan-dai-ong-dung-lung-lien-dinh-no-hong-1777709806', 'A12350', 1, 3, '<p>Chi tiết sản phẩm</p>\r\n\r\n<p>-&nbsp;Quần d&agrave;i ống đứng lưng liền đ&iacute;nh nơ h&ocirc;ng.</p>\r\n\r\n<p>-&nbsp;Chất liệu casmia mềm mịn đứng form, cứng c&aacute;p, c&oacute; độ bền cao v&agrave; d&agrave;y dặn, bền bỉ theo thời gian.</p>\r\n\r\n<p>- Ph&ugrave; hợp mặc đi l&agrave;m, dạo phố, c&agrave; ph&ecirc; cuối tuần c&ugrave;ng bạn b&egrave;.</p>\r\n\r\n<p>Th&ocirc;ng số sản phẩm:</p>\r\n\r\n<p>- D&agrave;i sườn quần dưới lưng: 97.5 - 98 - 98.5 - 99<br />\r\n- Rộng eo: 66 - 70 - 74 - 78<br />\r\n- Rộng ống: 43 - 44 - 45 - 46</p>', '<p>- Giặt tay để tr&aacute;nh bay m&agrave;u hoặc x&ugrave; l&ocirc;ng, ủi nhiệt độ b&igrave;nh thường.</p>\r\n\r\n<p>- Kh&ocirc;ng vắt hoặc xoắn mạnh v&igrave; điều n&agrave;y c&oacute; thể g&acirc;y ra c&aacute;c nếp nhăn v&agrave; ảnh hưởng đến độ bền, cấu tr&uacute;c của vải.</p>\r\n\r\n<p>-&nbsp;Phơi, ủi mặt tr&aacute;i sản phẩm.</p>', '177770980620260502151646EQMRytpB2uMHB7xe4wjM0CcaKz5MaGbIzAPEw29N.jpg', 350.00, 600.00, 495.00, 50, 19, 0, 2, 1, 4, 1, '2026-05-02 08:16:46', '2026-05-02 10:57:36');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `product_categories`
--

CREATE TABLE `product_categories` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` longtext NOT NULL,
  `slug` longtext NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `product_categories`
--

INSERT INTO `product_categories` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(1, 'Nữ', 'nu', '2025-01-02 04:58:50', '2025-01-02 04:58:50'),
(2, 'Nam', 'nam', '2025-01-29 09:53:55', '2025-01-29 09:53:55'),
(3, 'Trẻ em', 'tre-em', '2025-01-19 10:33:09', '2025-01-19 10:33:09'),
(4, 'Sản phẩm đặc biệt', 'san-pham-dac-biet', '2025-01-07 23:04:00', '2025-01-07 23:04:00');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `product_sizes`
--

CREATE TABLE `product_sizes` (
  `id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `size_id` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `product_sizes`
--

INSERT INTO `product_sizes` (`id`, `product_id`, `size_id`, `created_at`, `updated_at`) VALUES
(1, 568, 1, '2025-04-10 11:40:35', '2025-04-10 11:40:35'),
(2, 568, 2, '2025-04-27 13:10:55', '2025-04-27 13:10:55'),
(3, 568, 3, '2025-02-14 06:52:55', '2025-02-14 06:52:55'),
(4, 568, 4, '2025-04-22 18:51:46', '2025-04-22 18:51:46'),
(9, 567, 1, '2025-03-25 11:03:24', '2025-03-25 11:03:24'),
(10, 567, 3, '2025-01-02 02:13:16', '2025-01-02 02:13:16'),
(11, 567, 4, '2025-04-26 01:56:06', '2025-04-26 01:56:06'),
(16, 570, 1, '2025-04-03 03:00:46', '2025-04-03 03:00:46'),
(17, 570, 2, '2025-04-26 09:15:32', '2025-04-26 09:15:32'),
(18, 570, 3, '2025-03-02 13:15:25', '2025-03-02 13:15:25'),
(19, 570, 4, '2025-03-18 14:30:28', '2025-03-18 14:30:28'),
(29, 569, 1, '2025-03-23 08:46:08', '2025-03-23 08:46:08'),
(30, 569, 2, '2025-02-27 00:19:19', '2025-02-27 00:19:19'),
(31, 569, 3, '2025-02-10 23:18:10', '2025-02-10 23:18:10'),
(32, 569, 4, '2025-02-03 19:32:53', '2025-02-03 19:32:53'),
(33, 571, 1, '2025-02-16 03:49:57', '2025-02-16 03:49:57'),
(34, 571, 3, '2025-01-10 08:31:06', '2025-01-10 08:31:06'),
(35, 571, 5, '2025-01-29 07:05:39', '2025-01-29 07:05:39'),
(36, 571, 6, '2025-04-24 09:54:57', '2025-04-24 09:54:57'),
(37, 572, 1, '2025-01-03 04:17:56', '2025-01-03 04:17:56'),
(38, 572, 3, '2025-01-31 15:44:45', '2025-01-31 15:44:45'),
(39, 572, 5, '2025-01-27 17:49:57', '2025-01-27 17:49:57'),
(40, 572, 6, '2025-02-11 17:55:32', '2025-02-11 17:55:32'),
(41, 573, 1, '2025-01-09 12:07:52', '2025-01-09 12:07:52'),
(42, 573, 3, '2025-02-07 06:52:45', '2025-02-07 06:52:45'),
(43, 573, 5, '2025-02-10 22:00:08', '2025-02-10 22:00:08'),
(44, 573, 6, '2025-04-03 17:22:28', '2025-04-03 17:22:28'),
(45, 574, 1, '2025-04-11 20:51:59', '2025-04-11 20:51:59'),
(46, 574, 3, '2025-04-17 04:12:32', '2025-04-17 04:12:32'),
(47, 574, 5, '2025-04-19 06:26:46', '2025-04-19 06:26:46'),
(48, 574, 6, '2025-04-13 19:36:17', '2025-04-13 19:36:17'),
(49, 575, 1, '2025-03-11 06:41:07', '2025-03-11 06:41:07'),
(50, 575, 3, '2025-02-07 22:36:46', '2025-02-07 22:36:46'),
(51, 575, 5, '2025-04-12 21:00:27', '2025-04-12 21:00:27'),
(52, 575, 6, '2025-02-05 13:12:01', '2025-02-05 13:12:01'),
(53, 576, 1, '2025-04-23 02:58:44', '2025-04-23 02:58:44'),
(54, 576, 3, '2025-04-04 23:17:39', '2025-04-04 23:17:39'),
(55, 576, 5, '2025-01-14 11:32:07', '2025-01-14 11:32:07'),
(56, 576, 6, '2025-01-26 11:47:38', '2025-01-26 11:47:38'),
(61, 578, 1, '2025-03-29 00:21:47', '2025-03-29 00:21:47'),
(62, 578, 3, '2025-04-29 14:26:03', '2025-04-29 14:26:03'),
(63, 578, 5, '2025-04-02 23:04:58', '2025-04-02 23:04:58'),
(64, 578, 6, '2025-04-15 00:06:42', '2025-04-15 00:06:42'),
(76, 580, 1, '2025-01-05 03:18:37', '2025-01-05 03:18:37'),
(77, 580, 3, '2025-03-10 16:13:00', '2025-03-10 16:13:00'),
(78, 580, 4, '2025-04-01 23:09:09', '2025-04-01 23:09:09'),
(79, 579, 1, '2025-01-09 19:06:48', '2025-01-09 19:06:48'),
(80, 579, 2, '2025-01-12 02:06:32', '2025-01-12 02:06:32'),
(81, 579, 3, '2025-01-30 01:12:18', '2025-01-30 01:12:18'),
(82, 579, 4, '2025-04-22 23:41:56', '2025-04-22 23:41:56'),
(110, 581, 2, '2025-04-23 18:52:49', '2025-04-23 18:52:49'),
(111, 581, 3, '2025-04-18 23:18:20', '2025-04-18 23:18:20'),
(112, 581, 4, '2025-03-23 11:53:15', '2025-03-23 11:53:15'),
(127, 583, 1, '2025-03-25 13:31:13', '2025-03-25 13:31:13'),
(128, 583, 2, '2025-02-23 07:56:24', '2025-02-23 07:56:24'),
(129, 583, 3, '2025-01-16 23:08:20', '2025-01-16 23:08:20'),
(130, 583, 4, '2025-02-09 19:52:27', '2025-02-09 19:52:27'),
(134, 582, 1, '2025-02-01 05:57:19', '2025-02-01 05:57:19'),
(135, 582, 3, '2025-02-06 18:09:15', '2025-02-06 18:09:15'),
(136, 582, 4, '2025-04-01 00:54:17', '2025-04-01 00:54:17'),
(137, 584, 3, '2025-04-10 22:03:42', '2025-04-10 22:03:42'),
(138, 585, 1, '2025-04-20 11:35:43', '2025-04-20 11:35:43'),
(139, 585, 3, '2025-01-08 15:47:30', '2025-01-08 15:47:30'),
(140, 585, 4, '2025-03-11 20:10:20', '2025-03-11 20:10:20'),
(141, 586, 1, '2025-03-28 05:29:11', '2025-03-28 05:29:11'),
(142, 586, 3, '2025-04-12 14:54:58', '2025-04-12 14:54:58'),
(143, 586, 4, '2025-01-10 10:07:18', '2025-01-10 10:07:18'),
(144, 587, 1, '2025-04-13 05:51:34', '2025-04-13 05:51:34'),
(145, 587, 3, '2025-01-03 22:56:01', '2025-01-03 22:56:01'),
(146, 587, 4, '2025-03-10 01:05:23', '2025-03-10 01:05:23'),
(147, 588, 1, '2025-04-02 08:38:54', '2025-04-02 08:38:54'),
(148, 588, 3, '2025-01-13 15:58:22', '2025-01-13 15:58:22'),
(149, 588, 4, '2025-01-30 05:55:07', '2025-01-30 05:55:07'),
(153, 590, 1, '2025-03-14 04:31:29', '2025-03-14 04:31:29'),
(154, 590, 3, '2025-02-23 10:23:35', '2025-02-23 10:23:35'),
(155, 590, 4, '2025-02-20 14:23:30', '2025-02-20 14:23:30'),
(164, 566, 4, '2026-03-23 15:56:48', '2026-03-23 15:56:48'),
(171, 594, 1, '2026-04-24 12:16:38', '2026-04-24 12:16:38'),
(172, 589, 2, '2026-04-24 12:49:04', '2026-04-24 12:49:04'),
(182, 601, 1, '2026-05-02 07:12:54', '2026-05-02 07:12:54'),
(183, 601, 2, '2026-05-02 07:12:54', '2026-05-02 07:12:54'),
(184, 601, 3, '2026-05-02 07:12:54', '2026-05-02 07:12:54'),
(189, 602, 1, '2026-05-02 07:15:14', '2026-05-02 07:15:14'),
(190, 602, 2, '2026-05-02 07:15:14', '2026-05-02 07:15:14'),
(191, 602, 3, '2026-05-02 07:15:14', '2026-05-02 07:15:14'),
(192, 602, 4, '2026-05-02 07:15:14', '2026-05-02 07:15:14'),
(193, 603, 1, '2026-05-02 08:12:23', '2026-05-02 08:12:23'),
(194, 603, 2, '2026-05-02 08:12:23', '2026-05-02 08:12:23'),
(195, 603, 3, '2026-05-02 08:12:23', '2026-05-02 08:12:23'),
(196, 603, 5, '2026-05-02 08:12:23', '2026-05-02 08:12:23'),
(197, 604, 1, '2026-05-02 08:14:27', '2026-05-02 08:14:27'),
(198, 604, 2, '2026-05-02 08:14:27', '2026-05-02 08:14:27'),
(199, 604, 3, '2026-05-02 08:14:27', '2026-05-02 08:14:27'),
(200, 604, 4, '2026-05-02 08:14:27', '2026-05-02 08:14:27'),
(201, 604, 6, '2026-05-02 08:14:27', '2026-05-02 08:14:27'),
(202, 605, 1, '2026-05-02 08:17:54', '2026-05-02 08:17:54'),
(203, 605, 2, '2026-05-02 08:17:54', '2026-05-02 08:17:54'),
(204, 605, 3, '2026-05-02 08:17:54', '2026-05-02 08:17:54'),
(205, 605, 4, '2026-05-02 08:17:54', '2026-05-02 08:17:54'),
(206, 605, 5, '2026-05-02 08:17:54', '2026-05-02 08:17:54');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `sizes`
--

CREATE TABLE `sizes` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` longtext NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `sizes`
--

INSERT INTO `sizes` (`id`, `name`, `created_at`, `updated_at`) VALUES
(1, 'S', '2025-03-08 20:09:14', '2025-03-08 20:09:14'),
(2, 'M', '2025-04-04 00:58:54', '2025-04-04 00:58:54'),
(3, 'L', '2025-01-25 16:26:54', '2025-01-25 16:26:54'),
(4, 'XL', '2025-03-26 07:17:46', '2025-03-26 07:17:46'),
(5, '2XL', '2025-04-18 11:08:09', '2025-04-18 11:08:09'),
(6, '3XL', '2025-02-14 09:47:29', '2025-02-14 09:47:29'),
(7, '4XL', '2025-01-20 15:33:01', '2025-01-20 15:33:01'),
(8, '5XL', '2025-03-27 00:22:37', '2025-03-27 00:22:37');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tags`
--

CREATE TABLE `tags` (
  `id` int(10) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `tags`
--

INSERT INTO `tags` (`id`, `name`, `slug`, `created_at`, `updated_at`) VALUES
(8, 'sự kiện mới', 'su-kien-moi', '2025-01-07 03:14:05', '2025-01-07 03:14:05'),
(9, 'mùa hè', 'mua-he', '2026-04-24 12:20:50', '2026-04-24 12:20:50');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` varchar(255) NOT NULL,
  `customer_id` int(10) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `phone_number` varchar(255) NOT NULL,
  `address` varchar(255) NOT NULL,
  `customer_notes` longtext DEFAULT NULL,
  `notes` longtext DEFAULT NULL,
  `amount` double(8,2) NOT NULL,
  `score_awards` double(8,2) NOT NULL DEFAULT 0.00,
  `admin_id_status_shipped` int(10) UNSIGNED DEFAULT NULL,
  `admin_id_status_delivered` int(10) UNSIGNED DEFAULT NULL,
  `admin_id_status_cancel` int(10) UNSIGNED DEFAULT NULL,
  `payment_method` varchar(45) DEFAULT 'code',
  `status` int(11) NOT NULL DEFAULT 0,
  `is_pay` tinyint(1) DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `transactions`
--

INSERT INTO `transactions` (`id`, `order_id`, `customer_id`, `name`, `phone_number`, `address`, `customer_notes`, `notes`, `amount`, `score_awards`, `admin_id_status_shipped`, `admin_id_status_delivered`, `admin_id_status_cancel`, `payment_method`, `status`, `is_pay`, `created_at`, `updated_at`) VALUES
(1, 'ORD202404240001519MV', NULL, 'Nguyễn Văn A', '0351234567', 'Hà Nội', 'Giao vào buổi sáng', NULL, 400.00, 0.00, 1, 1, NULL, NULL, 2, 0, '2025-01-16 15:02:32', '2025-01-16 15:02:32'),
(2, 'ORD20240424223402TDH', NULL, 'NguyenVietHa', '0793330769', 'Hải Dương', NULL, NULL, 400.00, 0.00, 1, 1, NULL, NULL, 2, 0, '2025-03-01 17:30:25', '2025-03-01 17:30:25'),
(19, 'ORD2024072017101049Y', NULL, '09812489292', '09812489292', '09812489292', '09812489292', NULL, 440.00, 0.00, NULL, NULL, NULL, NULL, 0, 0, '2025-04-05 12:35:34', '2025-04-05 12:35:34'),
(20, 'ORD20240720173638MOR', NULL, '098128333', '098128333', '098128333 098128333', '098128333 098128333 098128333', NULL, 240.00, 0.00, NULL, NULL, NULL, 'vnpay', 0, 0, '2025-01-10 16:09:29', '2025-01-10 16:09:29'),
(21, 'ORD20240720174021ODV', NULL, '0981248923', '0981248923', '0981248923 0981248923', '0981248923 0981248923 0981248923', 'Lỗi hệ thống đã xảy ra', 240.00, 0.00, NULL, NULL, NULL, 'vnpay', 3, 0, '2025-01-05 19:00:42', '2025-01-05 19:00:42'),
(22, 'ORD20240720174120R4C', NULL, '0981248923', '0981248923', '0981248923', '0981248923', 'Lỗi hệ thống đã xảy ra', 240.00, 0.00, NULL, NULL, NULL, 'vnpay', 3, 0, '2025-04-25 22:35:02', '2025-04-25 22:35:02'),
(23, 'ORD20240720174247FIC', NULL, '0981248923', '0981248923', '0981248923', '0981248923', 'Lỗi hệ thống đã xảy ra', 240.00, 0.00, NULL, NULL, NULL, 'vnpay', 3, 0, '2025-03-22 07:53:11', '2025-03-22 07:53:11'),
(24, 'ORD20240720174817QX4', NULL, '0981248920', '0981248920', '0981248920', '0981248920', 'Lỗi hệ thống đã xảy ra', 480.00, 0.00, NULL, NULL, NULL, 'vnpay', 3, 0, '2025-02-26 19:40:48', '2025-02-26 19:40:48'),
(25, 'ORD20240720174853YRM', NULL, '0981248920', '0981248920', '0981248920', '0981248920', NULL, 440.00, 0.00, NULL, NULL, NULL, 'vnpay', 0, 0, '2025-02-13 02:44:28', '2025-02-13 02:44:28'),
(26, 'ORD20240720175557R7Q', NULL, '0981248920', '0981248920', '0981248920', '0981248920', NULL, 440.00, 0.00, NULL, NULL, NULL, 'vnpay', 0, 0, '2025-02-15 02:39:58', '2025-02-15 02:39:58'),
(27, 'ORD202407201758595CW', NULL, '0981248925', '0981248925', '0981248925', '0981248925', 'Lỗi hệ thống đã xảy ra', 660.00, 0.00, NULL, NULL, NULL, 'vnpay', 3, 0, '2025-04-07 05:06:27', '2025-04-07 05:06:27'),
(28, 'ORD2024072018001419X', NULL, '0981248333', '0981248333', '0981248333', '0981248333', 'Lỗi hệ thống đã xảy ra', 220.00, 0.00, NULL, NULL, NULL, 'vnpay', 3, 0, '2025-04-16 17:32:23', '2025-04-16 17:32:23'),
(29, 'ORD202407201801387OC', NULL, '0981248333', '0981248333', '0981248333', '0981248333', NULL, 220.00, 0.00, NULL, NULL, NULL, 'vnpay', 0, 0, '2025-01-01 00:22:38', '2025-01-01 00:22:38'),
(30, 'ORD20240720180305HXT', NULL, '0981248333', '0981248333', '0981248333', '0981248333', NULL, 220.00, 0.00, NULL, NULL, NULL, 'vnpay', 0, 0, '2025-02-12 21:15:57', '2025-02-12 21:15:57'),
(31, 'ORD20240720180606E9B', NULL, '0981248333', '0981248333', '0981248333', '0981248333', 'Lỗi hệ thống đã xảy ra', 220.00, 0.00, NULL, NULL, NULL, 'vnpay', 3, 0, '2025-04-05 09:11:54', '2025-04-05 09:11:54'),
(49, 'ORD20240720192743K6V', NULL, '09812489200', '09812489200', '09812489200', NULL, 'Lỗi hệ thống đã xảy ra', 240.00, 0.00, NULL, NULL, NULL, 'vnpay', 3, 0, '2025-01-20 03:22:18', '2025-01-20 03:22:18'),
(50, 'ORD20240720193006DSS', NULL, '0868563617', '0868563617', '0868563617', NULL, 'Lỗi hệ thống đã xảy ra', 220.00, 0.00, NULL, NULL, NULL, 'vnpay', 3, 0, '2025-02-28 08:13:16', '2025-02-28 08:13:16'),
(61, 'ORD20240720203250BRU', NULL, '0981248222', '0981248222', '0981248222', NULL, NULL, 220.00, 0.00, NULL, NULL, NULL, 'cod', 0, 0, '2025-02-08 23:35:16', '2025-02-08 23:35:16'),
(62, 'ORD20240720203309CFD', NULL, '0981248222', '0981248222', '0981248222', NULL, 'Giao dịch thành công', 240.00, 0.00, NULL, NULL, NULL, 'vnpay', 0, 1, '2025-03-23 05:17:44', '2025-03-23 05:17:44'),
(63, 'ORD20240720203423BHV', NULL, '0981248222', '0981248222', '0981248222', NULL, NULL, 240.00, 0.00, NULL, NULL, NULL, 'vnpay', 0, 0, '2025-02-19 03:42:53', '2025-02-19 03:42:53'),
(64, 'ORD20260318231449ZT2', 66, 'Vũ Minh Thảo', '0339773458', 'khu 5 Đỗ Xuyên, Xã Liên Minh, Tỉnh Phú Thọ', NULL, NULL, 400.00, 0.00, NULL, NULL, NULL, 'vnpay', 0, 0, '2026-03-18 16:14:55', '2026-03-18 16:14:55'),
(65, 'ORD20260318235615VMX', NULL, 'thao vu', '0339773458', 'bac tu liem', 'giao nhanh giúp tôi', NULL, 400.00, 0.00, NULL, NULL, NULL, 'vnpay', 0, 0, '2026-03-18 16:56:35', '2026-03-18 16:56:35'),
(66, 'ORD20260318235901ETP', NULL, 'thao vu', '0339773458', 'bac tu liem', 'giao hàng nhanh', NULL, 240.00, 0.00, NULL, NULL, NULL, 'vnpay', 0, 0, '2026-03-18 16:59:13', '2026-03-18 16:59:13'),
(67, 'ORD20260319000402GVE', NULL, 'thao vu', '0339773458', 'bac tu liem', 'giao hàng nhanh', NULL, 400.00, 0.00, NULL, NULL, NULL, 'cod', 0, 0, '2026-03-18 17:04:15', '2026-03-18 17:04:15'),
(68, 'ORD20260319000433P8L', NULL, 'thao vu', '0339773458', 'bac tu liem', 'giao hàng', NULL, 400.00, 0.00, NULL, NULL, NULL, 'vnpay', 0, 0, '2026-03-18 17:04:52', '2026-03-18 17:04:52'),
(69, 'ORD20260319001611QEJ', NULL, 'thao vu', '0339773458', 'bac tu liem', 'giao hàng', NULL, 240.00, 0.00, NULL, NULL, NULL, 'vnpay', 0, 0, '2026-03-18 17:16:21', '2026-03-18 17:16:21'),
(70, 'ORD20260319105240RH7', 66, 'Vũ Minh Thảo', '0339773458', 'khu 5 Đỗ Xuyên, Xã Liên Minh, Tỉnh Phú Thọ', 'giao nhanh', 'Giao dịch thành công', 240.00, 0.00, NULL, NULL, NULL, 'vnpay', 0, 1, '2026-03-19 03:52:51', '2026-03-19 03:52:51'),
(71, 'ORD20260319110518X7Z', 66, 'Vũ Minh Thảo', '0339773458', 'khu 5 Đỗ Xuyên, Xã Liên Minh, Tỉnh Phú Thọ', 'giao hàng', 'Giao dịch thành công', 250.00, 0.00, NULL, NULL, NULL, 'vnpay', 0, 1, '2026-03-19 04:05:28', '2026-03-19 04:05:28'),
(72, 'ORD20260319110738NL8', 66, 'Vũ Minh Thảo', '0339773458', 'khu 5 Đỗ Xuyên, Xã Liên Minh, Tỉnh Phú Thọ', 'df', NULL, 400.00, 0.00, NULL, NULL, NULL, 'vnpay', 0, 0, '2026-03-19 04:07:42', '2026-03-19 04:07:42'),
(73, 'ORD20260319111426ULH', 66, 'Vũ Minh Thảo', '0339773458', 'khu 5 Đỗ Xuyên, Xã Liên Minh, Tỉnh Phú Thọ', NULL, NULL, 250.00, 0.00, NULL, NULL, NULL, 'vnpay', 0, 0, '2026-03-19 04:14:29', '2026-03-19 04:14:29'),
(74, 'ORD20260319111636WQP', 66, 'Vũ Minh Thảo', '0339773458', 'khu 5 Đỗ Xuyên, Xã Liên Minh, Tỉnh Phú Thọ', NULL, 'Giao dịch thành công', 250.00, 0.00, NULL, NULL, NULL, 'vnpay', 0, 1, '2026-03-19 04:16:37', '2026-03-19 04:16:37'),
(75, 'ORD20260319111847LEB', 66, 'Vũ Minh Thảo', '0339773458', 'khu 5 Đỗ Xuyên, Xã Liên Minh, Tỉnh Phú Thọ', 'giao hàng', NULL, 400.00, 0.00, NULL, NULL, NULL, 'vnpay', 0, 0, '2026-03-19 04:18:53', '2026-03-19 04:18:53'),
(76, 'ORD20260319204303GDS', 66, 'Vũ Minh Thảo', '0339773458', 'khu 5 Đỗ Xuyên, Xã Liên Minh, Tỉnh Phú Thọ', NULL, 'Giao dịch thành công', 250.00, 0.00, 1, NULL, NULL, 'vnpay', 1, 1, '2026-03-19 13:43:08', '2026-03-23 16:07:22'),
(77, 'ORD20260319205400QFT', 66, 'Vũ Minh Thảo', '0339773458', 'khu 5 Đỗ Xuyên, Xã Liên Minh, Tỉnh Phú Thọ', NULL, 'Giao dịch thành công', 250.00, 0.00, 1, 1, NULL, 'vnpay', 2, 1, '2026-03-19 13:54:02', '2026-03-19 14:02:46'),
(78, 'ORD202603232254067TV', 66, 'Vũ Minh Thảo', '0339773458', 'khu 5 Đỗ Xuyên, Xã Liên Minh, Tỉnh Phú Thọ', NULL, 'Giao dịch không thành công', 400.00, 0.00, 1, 1, NULL, 'vnpay', 2, 0, '2026-03-23 15:54:19', '2026-03-23 15:58:26'),
(79, 'ORD20260323230518MYC', 66, 'Vũ Minh Thảo', '0339773458', 'khu 5 Đỗ Xuyên, Xã Liên Minh, Tỉnh Phú Thọ', 'giao hàng nhanh', 'Giao dịch thành công', 250.00, 0.00, 1, 1, NULL, 'vnpay', 2, 1, '2026-03-23 16:05:31', '2026-03-23 16:07:50'),
(80, 'ORD2026032323111435W', 66, 'Vũ Minh Thảo', '0339773458', 'khu 5 Đỗ Xuyên, Xã Liên Minh, Tỉnh Phú Thọ', NULL, 'Giao dịch không thành công', 250.00, 0.00, 1, NULL, NULL, 'vnpay', 1, 0, '2026-03-23 16:11:19', '2026-03-23 16:14:31'),
(82, 'ORD20260419104921WSQ', 66, 'Vũ Minh Thảo', '0339773458', 'khu 5 Đỗ Xuyên, Xã Liên Minh, Tỉnh Phú Thọ', NULL, 'Giao dịch thành công', 400.00, 0.00, NULL, NULL, NULL, 'vnpay', 0, 1, '2026-04-19 03:49:24', '2026-04-19 03:49:24'),
(83, 'ORD20260424191010FKY', 66, 'Vũ Minh Thảo', '0339773458', 'khu 5 Đỗ Xuyên, Xã Liên Minh, Tỉnh Phú Thọ', 'fdsf', 'Giao dịch thành công', 250.00, 0.00, 1, 1, NULL, 'vnpay', 2, 1, '2026-04-24 12:10:15', '2026-04-24 12:11:34'),
(84, 'ORD20260424194932NHJ', 66, 'Vũ Minh Thảo', '0339773458', 'khu 5 Đỗ Xuyên, Xã Liên Minh, Tỉnh Phú Thọ', NULL, NULL, 720.00, 0.00, NULL, NULL, NULL, 'cod', 0, 0, '2026-04-24 12:49:43', '2026-04-24 12:49:43'),
(85, 'ORD20260424195035ILJ', 66, 'Vũ Minh Thảo', '0339773458', 'khu 5 Đỗ Xuyên, Xã Liên Minh, Tỉnh Phú Thọ', 'giao nhanh', 'Giao dịch thành công', 400.00, 0.00, 1, 1, NULL, 'vnpay', 2, 1, '2026-04-24 12:51:03', '2026-04-24 12:52:21'),
(86, 'ORD20260424195915ARA', 66, 'Vũ Minh Thảo', '0339773458', 'khu 5 Đỗ Xuyên, Xã Liên Minh, Tỉnh Phú Thọ', NULL, 'Giao dịch thành công', 400.00, 0.00, 1, 1, NULL, 'vnpay', 2, 1, '2026-04-24 12:59:25', '2026-04-24 13:02:31'),
(87, 'ORD20260425105930FZU', 66, 'Vũ Minh Thảo', '0339773458', 'khu 5 Đỗ Xuyên, Xã Liên Minh, Tỉnh Phú Thọ', NULL, NULL, 400.00, 0.00, NULL, NULL, NULL, 'cod', 0, 0, '2026-04-25 03:59:35', '2026-04-25 03:59:35'),
(88, 'ORD20260425110022O8B', 66, 'Vũ Minh Thảo', '0339773458', 'khu 5 Đỗ Xuyên, Xã Liên Minh, Tỉnh Phú Thọ', NULL, 'Giao dịch thành công', 220.00, 0.00, NULL, NULL, NULL, 'vnpay', 0, 1, '2026-04-25 04:00:26', '2026-04-25 04:00:26'),
(89, 'ORD20260425111423FNC', 66, 'Vũ Minh Thảo', '0339773458', 'khu 5 Đỗ Xuyên, Xã Liên Minh, Tỉnh Phú Thọ', NULL, 'Giao dịch thành công', 220.00, 0.00, NULL, NULL, NULL, 'vnpay', 0, 1, '2026-04-25 04:14:25', '2026-04-25 04:14:25'),
(90, 'ORD20260425151203OQN', 66, 'Vũ Minh Thảo', '0339773458', 'khu 5 Đỗ Xuyên, Xã Liên Minh, Tỉnh Phú Thọ', NULL, 'Mẫu này đang hết size', 400.00, 0.00, NULL, NULL, 19, 'vnpay', 3, 1, '2026-04-25 08:12:08', '2026-04-28 03:25:15'),
(91, 'ORD202604251515199KW', 66, 'Vũ Minh Thảo', '0339773458', 'khu 5 Đỗ Xuyên, Xã Liên Minh, Tỉnh Phú Thọ', NULL, 'hết hàng', 400.00, 0.00, NULL, NULL, 19, 'cod', 3, 0, '2026-04-25 08:15:26', '2026-04-28 03:25:02'),
(92, 'ORD20260428101658UHI', 66, 'Vũ Minh Thảo', '0339773458', 'khu 5 Đỗ Xuyên, Xã Liên Minh, Tỉnh Phú Thọ', NULL, NULL, 220.00, 0.00, 19, 19, NULL, 'cod', 2, 0, '2026-04-28 03:17:03', '2026-04-28 03:18:24'),
(93, 'ORD20260428101904BSO', 66, 'Vũ Minh Thảo', '0339773458', 'khu 5 Đỗ Xuyên, Xã Liên Minh, Tỉnh Phú Thọ', NULL, NULL, 404.00, 0.00, 19, 19, NULL, 'cod', 2, 0, '2026-04-28 03:19:10', '2026-04-28 03:20:46'),
(94, 'ORD20260428101926CJI', 66, 'Vũ Minh Thảo', '0339773458', 'khu 5 Đỗ Xuyên, Xã Liên Minh, Tỉnh Phú Thọ', NULL, NULL, 404.00, 0.00, 19, 19, NULL, 'cod', 2, 0, '2026-04-28 03:19:31', '2026-04-28 03:20:43'),
(95, 'ORD20260428101950BMS', 66, 'Vũ Minh Thảo', '0339773458', 'khu 5 Đỗ Xuyên, Xã Liên Minh, Tỉnh Phú Thọ', NULL, NULL, 398.00, 0.00, 19, 19, NULL, 'cod', 2, 0, '2026-04-28 03:19:52', '2026-04-28 03:20:42');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `variants`
--

CREATE TABLE `variants` (
  `id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `variant_product_id` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `variants`
--

INSERT INTO `variants` (`id`, `product_id`, `variant_product_id`, `created_at`, `updated_at`) VALUES
(5, 569, 570, '2025-01-30 03:24:24', '2025-01-30 03:24:24'),
(6, 580, 575, '2025-03-18 10:09:08', '2025-03-18 10:09:08'),
(12, 566, 567, '2026-03-23 15:56:48', '2026-03-23 15:56:48'),
(13, 566, 568, '2026-03-23 15:56:48', '2026-03-23 15:56:48'),
(14, 589, 588, '2026-04-24 12:49:04', '2026-04-24 12:49:04'),
(16, 605, 604, '2026-05-02 08:17:54', '2026-05-02 08:17:54');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `wishlists`
--

CREATE TABLE `wishlists` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` int(10) UNSIGNED NOT NULL,
  `product_id` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admins_email_unique` (`email`),
  ADD UNIQUE KEY `admins_name_unique` (`name`);

--
-- Chỉ mục cho bảng `colors`
--
ALTER TABLE `colors`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`id`,`phone_number`),
  ADD UNIQUE KEY `customers_phone_number_unique` (`phone_number`);

--
-- Chỉ mục cho bảng `manufacturers`
--
ALTER TABLE `manufacturers`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `size_id` (`size_id`);

--
-- Chỉ mục cho bảng `posts`
--
ALTER TABLE `posts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `posts_slug_unique` (`slug`),
  ADD KEY `admin_name` (`admin_name`),
  ADD KEY `posts_ibfk_1` (`post_category_id`);

--
-- Chỉ mục cho bảng `post_categories`
--
ALTER TABLE `post_categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `post_categories_slug_unique` (`slug`);

--
-- Chỉ mục cho bảng `post_tags`
--
ALTER TABLE `post_tags`
  ADD PRIMARY KEY (`id`),
  ADD KEY `post_id` (`post_id`),
  ADD KEY `post_tags_ibfk_2` (`tag_id`);

--
-- Chỉ mục cho bảng `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD KEY `admin_id` (`admin_id`),
  ADD KEY `product_category_id` (`product_category_id`),
  ADD KEY `color_id` (`color_id`),
  ADD KEY `manufacturer_id` (`manufacturer_id`);

--
-- Chỉ mục cho bảng `product_categories`
--
ALTER TABLE `product_categories`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `product_sizes`
--
ALTER TABLE `product_sizes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `size_id` (`size_id`);

--
-- Chỉ mục cho bảng `sizes`
--
ALTER TABLE `sizes`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `tags`
--
ALTER TABLE `tags`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `tags_slug_unique` (`slug`);

--
-- Chỉ mục cho bảng `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_id_unique` (`order_id`),
  ADD KEY `customer_id` (`customer_id`),
  ADD KEY `admin_id_status_shipped` (`admin_id_status_shipped`),
  ADD KEY `admin_id_status_delivered` (`admin_id_status_delivered`),
  ADD KEY `admin_id_status_cancel` (`admin_id_status_cancel`);

--
-- Chỉ mục cho bảng `variants`
--
ALTER TABLE `variants`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `variant_product_id` (`variant_product_id`);

--
-- Chỉ mục cho bảng `wishlists`
--
ALTER TABLE `wishlists`
  ADD PRIMARY KEY (`id`),
  ADD KEY `product_id` (`product_id`),
  ADD KEY `wishlists_ibfk_1` (`customer_id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT cho bảng `colors`
--
ALTER TABLE `colors`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `customers`
--
ALTER TABLE `customers`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=68;

--
-- AUTO_INCREMENT cho bảng `manufacturers`
--
ALTER TABLE `manufacturers`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `orders`
--
ALTER TABLE `orders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=396;

--
-- AUTO_INCREMENT cho bảng `posts`
--
ALTER TABLE `posts`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT cho bảng `post_categories`
--
ALTER TABLE `post_categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT cho bảng `post_tags`
--
ALTER TABLE `post_tags`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `products`
--
ALTER TABLE `products`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=606;

--
-- AUTO_INCREMENT cho bảng `product_categories`
--
ALTER TABLE `product_categories`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `product_sizes`
--
ALTER TABLE `product_sizes`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=207;

--
-- AUTO_INCREMENT cho bảng `sizes`
--
ALTER TABLE `sizes`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT cho bảng `tags`
--
ALTER TABLE `tags`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT cho bảng `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=96;

--
-- AUTO_INCREMENT cho bảng `variants`
--
ALTER TABLE `variants`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT cho bảng `wishlists`
--
ALTER TABLE `wishlists`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `posts`
--
ALTER TABLE `posts`
  ADD CONSTRAINT `posts_ibfk_1` FOREIGN KEY (`post_category_id`) REFERENCES `post_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `posts_ibfk_2` FOREIGN KEY (`admin_name`) REFERENCES `admins` (`name`);

--
-- Các ràng buộc cho bảng `post_tags`
--
ALTER TABLE `post_tags`
  ADD CONSTRAINT `post_tags_ibfk_1` FOREIGN KEY (`post_id`) REFERENCES `posts` (`id`),
  ADD CONSTRAINT `post_tags_ibfk_2` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_ibfk_1` FOREIGN KEY (`product_category_id`) REFERENCES `product_categories` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `products_ibfk_2` FOREIGN KEY (`manufacturer_id`) REFERENCES `manufacturers` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `products_ibfk_3` FOREIGN KEY (`color_id`) REFERENCES `colors` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `product_sizes`
--
ALTER TABLE `product_sizes`
  ADD CONSTRAINT `product_size_ibfk_2` FOREIGN KEY (`size_id`) REFERENCES `sizes` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `product_size_ibfk_3` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `transactions`
--
ALTER TABLE `transactions`
  ADD CONSTRAINT `transactions_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `transactions_ibfk_3` FOREIGN KEY (`admin_id_status_shipped`) REFERENCES `admins` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `transactions_ibfk_4` FOREIGN KEY (`admin_id_status_delivered`) REFERENCES `admins` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `transactions_ibfk_5` FOREIGN KEY (`admin_id_status_cancel`) REFERENCES `admins` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `transactions_ibfk_6` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `variants`
--
ALTER TABLE `variants`
  ADD CONSTRAINT `variants_fk_1` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `wishlists`
--
ALTER TABLE `wishlists`
  ADD CONSTRAINT `wishlists_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `wishlists_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
