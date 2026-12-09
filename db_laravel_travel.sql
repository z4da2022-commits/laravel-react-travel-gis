-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 09, 2026 at 06:12 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_laravel_travel`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel_cache_lVSeyFR05esTDIM2', 's:7:\"forever\";', 2112000996),
('laravel_cache_o5Y1SFwcOG3yT84I', 's:7:\"forever\";', 2112000340),
('laravel_cache_tFPCKh4ymaiow8Uk', 's:7:\"forever\";', 2112000206),
('laravel_cache_u5uXRoYhibOIOX8X', 's:7:\"forever\";', 2112089850),
('laravel_cache_xdNsNeRA5f5HTF8q', 's:7:\"forever\";', 2112005634);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `name`, `slug`, `image`, `created_at`, `updated_at`) VALUES
(9, 'Kuliner', 'kuliner', 'ZoFe5B97cvufEHyCinQCjnPm93rfvvssz5fBscnl.png', '2026-12-08 19:36:39', '2026-12-08 20:02:23'),
(10, 'Bandara', 'bandara', '9hqHCMzkFVP1QfW2Pw2b9WxLEO1QYCMbM9ESjUN9.png', '2026-12-08 20:02:55', '2026-12-08 20:02:55'),
(11, 'Dermaga Wisata', 'dermaga-wisata', 'hU6frcSb9ReXvFIntGloc6BzrGqW5J8HOgh36dlj.png', '2026-12-08 20:04:12', '2026-12-08 20:04:12');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_09_19_150401_create_categories_table', 1),
(5, '2026_09_19_151029_create_places_table', 1),
(6, '2026_09_19_151401_create_place_images_table', 1),
(7, '2026_09_19_152610_create_sliders_table', 2),
(8, '2026_09_20_064019_create_personal_access_tokens_table', 3);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `places`
--

CREATE TABLE `places` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `category_id` bigint(20) UNSIGNED NOT NULL,
  `description` text NOT NULL,
  `phone` varchar(255) NOT NULL,
  `website` varchar(255) NOT NULL,
  `office_hours` varchar(255) NOT NULL,
  `address` text NOT NULL,
  `longitude` varchar(255) NOT NULL,
  `latitude` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `places`
--

INSERT INTO `places` (`id`, `title`, `slug`, `user_id`, `category_id`, `description`, `phone`, `website`, `office_hours`, `address`, `longitude`, `latitude`, `created_at`, `updated_at`) VALUES
(12, 'Gudeg Yu Djum Wijilan', 'gudeg-yu-djum-wijilan', 6, 9, '<p>Gudeg Yu Djum merupakan destinasi wisata kuliner legendaris khas Yogyakarta yang menyajikan nasi gudeg manis gurih lengkap dengan krecek, ayam kampung, dan telur bacem.</p>', '-', '-', '06:00 - 22:00 WIB', 'Jl. Wijilan No.167, Panembahan, Kec. Kraton, Kota Yogyakarta, Daerah Istimewa Yogyakarta', '110.3667', '-7.8048', '2026-12-08 19:38:42', '2026-12-08 19:38:42'),
(13, 'Sate Maranggi Haji Yetty', 'sate-maranggi-haji-yetty', 6, 9, '<p>Sate Maranggi Haji Yetty adalah destinasi kuliner ikonik di Purwakarta yang terkenal dengan daging sapi dan kambing empuk berbumbu khas serta sambal tomat segar.</p>', '-', '-', '08:00 - 21:00 WIB', 'Jl. Raya Cibungur, Cibungur, Kec. Bungursari, Kabupaten Purwakarta, Jawa Barat', '107.4682', '-6.4947', '2026-12-08 20:08:26', '2026-12-08 20:08:26'),
(14, 'Seafood Bantong Kelapa Dua Depok', 'seafood-bantong-kelapa-dua-depok', 6, 9, '<p>Seafood Bantong Kelapa Dua merupakan tempat kuliner hidangan laut populer di kawasan Cimanggis, Depok yang menyajikan beragam menu kepiting, kerang, udang, cumi saus padang, serta ikan bakar dengan porsi melimpah dan harga terjangkau.</p>', '-', '-', '15:00 - 01:00 WIB', 'Jl. Klp. Dua Raya No.2-55, Tugu, Kec. Cimanggis, Kota Depok, Jawa Barat 16451', '106.8428', '-6.3547', '2026-12-08 20:10:52', '2026-12-08 20:10:52'),
(15, 'Dermaga Marina Ancol', 'dermaga-marina-ancol', 6, 11, '<p>Dermaga Marina Ancol adalah pelabuhan wisata modern di pesisir Jakarta Utara yang menjadi titik keberangkatan utama kapal cepat menuju berbagai pulau wisata di Kepulauan Seribu.</p>', '-', 'https://ancol.com', '06:00 - 21:00 WIB', 'Jl. Lodan Timur No.7, Ancol, Kec. Pademangan, Kota Jakarta Utara, DKI Jakarta', '106.8351', '-6.1187', '2026-12-08 20:13:39', '2026-12-08 20:13:39'),
(16, 'Dermaga Sanur Bali', 'dermaga-sanur-bali', 6, 11, '<p>Dermaga Sanur merupakan pelabuhan wisata modern di pesisir timur Denpasar, Bali yang melayani penyeberangan kapal cepat menuju Nusa Penida dan Nusa Lembongan dengan pemandangan pantai matahari terbit.</p>', '-', '-', '06:00 - 18:00 WITA', 'Jl. Hang Tuah, Sanur Kaja, Denpasar Selatan, Kota Denpasar, Bali', '115.2627', '-8.6754', '2026-12-08 20:14:58', '2026-12-08 20:14:58'),
(17, 'Bandara Internasional Soekarno-Hatta', 'bandara-internasional-soekarno-hatta', 6, 10, '<p>Bandara Internasional Soekarno-Hatta adalah bandara udara utama yang melayani penerbangan domestik dan internasional wilayah Jabodetabek dengan fasilitas terminal modern dan akses kereta bandara.</p>', '138', 'https://soekarnohatta-airport.co.id', '24 Jam', 'Pajang, Kec. Benda, Kota Tangerang, Banten', '106.6558', '-6.1256', '2026-12-08 20:21:45', '2026-12-08 20:21:45'),
(18, 'Bandara Internasional I Gusti Ngurah Rai', 'bandara-internasional-i-gusti-ngurah-rai', 6, 10, '<p>Bandara Internasional I Gusti Ngurah Rai merupakan pintu gerbang udara utama Pulau Bali yang berlokasi di Tuban, Badung dan melayani jutaan wisatawan setiap tahun.</p>', '172', 'https://bali-airport.com', '24 Jam', 'Jalan Raya Gusti Ngurah Rai, Tuban, Kec. Kuta, Kabupaten Badung, Bali', '115.1675', '-8.7482', '2026-12-08 20:25:17', '2026-12-08 20:25:17'),
(19, 'Plataran Dharmawangsa', 'plataran-dharmawangsa', 6, 9, '<p>merupakan restoran fine dining bernuansa rumah joglo klasik Jawa di kawasan Kebayoran Baru, Jakarta Selatan yang menyajikan kuliner autentik Nusantara berkelas dengan suasana yang nyaman dan eksklusif.</p>', '021-29044167', 'https://plataran.com', '11:00 - 22:00 WIB', 'Jl. Dharmawangsa Raya No.6, Pulo, Kec. Kby. Baru, Kota Jakarta Selatan, DKI Jakarta 12160', '106.8016', '-6.2564', '2026-12-08 20:34:16', '2026-12-08 20:34:16'),
(20, 'Seribu Rasa Gunawarman', 'seribu-rasa-gunawarman', 6, 9, '<p>Seribu Rasa Gunawarman adalah destinasi kuliner Nusantara premium di Kebayoran Baru, Jakarta Selatan yang menghadirkan hidangan tradisional Indonesia dan Asia Tenggara berkelas dengan ruang makan privat bagi tamu VIP dan keluarga besar.</p>', '021-7227518', 'https://arenacorp.com', '11:00 - 22:00 WIB', 'Jl. Gunawarman No.28, Selong, Kec. Kby. Baru, Kota Jakarta Selatan, DKI Jakarta 12110', '106.8084', '-6.2351', '2026-12-08 20:39:19', '2026-12-08 20:39:19');

-- --------------------------------------------------------

--
-- Table structure for table `place_images`
--

CREATE TABLE `place_images` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `place_id` bigint(20) UNSIGNED NOT NULL,
  `image` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `place_images`
--

INSERT INTO `place_images` (`id`, `place_id`, `image`, `created_at`, `updated_at`) VALUES
(39, 12, 'akcvO2mjpmhSdt69kIeFJPX4QB9wmzNoKaH8eVtt.jpg', '2026-12-08 19:38:42', '2026-12-08 19:38:42'),
(40, 13, 'payRnnl04sa7FWnIoHx78ukP16wXPBguKPJugj66.webp', '2026-12-08 20:08:26', '2026-12-08 20:08:26'),
(41, 14, 'XAKfCd7GU7UJ8qao9Eemd1vugpMwH78x23ZRdNPV.jpg', '2026-12-08 20:11:54', '2026-12-08 20:11:54'),
(42, 15, 'kA6kmQXiqgOjxStJ9IypI6iJA2WfKyjYPINedDCW.jpg', '2026-12-08 20:15:54', '2026-12-08 20:15:54'),
(45, 18, 'EpYOfWYnLtgRKREUAiajTdaqjwaM7XDrGjQ1VD8J.jpg', '2026-12-08 20:25:17', '2026-12-08 20:25:17'),
(52, 16, 'kh0K77m5Y9TMR1ZTpAnyUDO7sNDJEPwVowGuUIqk.jpg', '2026-12-08 20:45:28', '2026-12-08 20:45:28'),
(54, 20, 'SPXdICAzSdQxVJD9WBCWjdXZ18Ag0Ie4n8HK8e4s.jpg', '2026-12-08 20:48:40', '2026-12-08 20:48:40'),
(60, 19, '7HfR40ZxD5o7vh9UBEPbgkqDcSHNMDU7ZsMTQ2Jt.jpg', '2026-12-08 20:56:18', '2026-12-08 20:56:18'),
(61, 17, 'SlUi4eERtFvN7tCjfOgOTW7fKbtAscXaFQRJF8A7.jpg', '2026-12-08 20:57:17', '2026-12-08 20:57:17');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('0JeyCWeY1EwKBRD6zqPBIHyJHBSd7n1KN73s00qN', NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiTzRPd3JHazNsbTJ5dVl2dVVpMktYclh1YVZjazF0ZlhpVmdHclc2aSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly9wdW55YS1yYWlwYWE0YWEudGFpbGM1ODYxYS50cy5uZXQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796717392),
('40e0PfJcqWVEJIM5FsPY5urg8Fvx0B9HTm56BwJ8', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36 Edg/153.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRlpzN2VYUFJrVlJnaGt5OGZRaENjdnpxbTNWZlRtZ3BrakxWVDhWZSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1789882689),
('BQMxOIkb8YHMP3hdsFDqTdIcn2QtrbhPhDUf0Pd8', NULL, '127.0.0.1', 'Mozilla/5.0 (compatible; ForestEngine/1.0; +https://forestengine.net/)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVDhHWFROVVRtV2cyMHg0UWxEYkpwNWNneHQwcXVWdng0M3JBdlRKbSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly9wdW55YS1yYWlwYWE0YWEudGFpbGM1ODYxYS50cy5uZXQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796716471),
('BZT18gzpP4uoLvMnCTnFkdvCvm6wlPirvWsQCbdR', NULL, '127.0.0.1', 'Mozilla/5.0 AppleWebKit/537.36 (KHTML, like Gecko; compatible; ClaudeBot/1.0; +claudebot@anthropic.com)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoienk5UjJWRVpCNWJ0SG9DeGN1Z1lxN05mV09rdVlKZnZVVHBDMkZpTyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly9wdW55YS1yYWlwYWE0YWEudGFpbGM1ODYxYS50cy5uZXQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796716731),
('DBOO5mYWoKJCCuobQWf7lkE23uAht443uKR82zZF', NULL, '127.0.0.1', 'Mozilla/5.0 (l9scan/2.0.165323a3a30323a3030343a303035323a333034323; +https://leakix.net)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYzZpd29EVW1NTXR0QjNpN05BMnNmMXkySXRFaU5taUdJYWplQTVHeiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly9wdW55YS1yYWlwYWE0YWEudGFpbGM1ODYxYS50cy5uZXQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796716505),
('dFQpXRjWUYrvQmXQKS8efhQz8uHS4Uhkckuad2M3', NULL, '127.0.0.1', 'Mozilla/5.0 (l9scan/2.0.335313e2535313e24383e2330313; +https://leakix.net)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibFplZ0tCNU5VbEdGbDVyMUhoSzVJc0hTRXZlTzZ0aEdaWHNMcXNYQyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly9wdW55YS1yYWlwYWE0YWEudGFpbGM1ODYxYS50cy5uZXQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796716505),
('e0WXh8pIGIBm1DIO4blvOUXNDaV05antVruR1CYR', NULL, '127.0.0.1', '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoicENkaVV5Z0M4ekZsb1J5Y0MzM2tURDZPNmVjZWg5cGptb3EwY1RlSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly9wdW55YS1yYWlwYWE0YWEudGFpbGM1ODYxYS50cy5uZXQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796716506),
('FB6HOynw4EqzRMnalHaMlm7FDlUdNULTgvwO6BG6', NULL, '127.0.0.1', 'Go-http-client/2.0', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiemtKZXJ0TVhtZFVJSU5uUHVnbnkyRnduMkd5MnBPWnh0TWhMSUdaOSI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796716503),
('FJTSmhjStzmePw725uiAHjc1P38yw7Xmqas9OupV', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWFZENXU0R1JRdVAycndBOHhlOGoxZkZHUDZSZ3dDT3lUd0VrdnBJZyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly9wdW55YS1yYWlwYWE0YWEudGFpbGM1ODYxYS50cy5uZXQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796730641),
('G8Aqijsi0cdzYIe1Z9X91nNbbT1rzB8X3kcV6lPW', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV1AzMm4zeXNrUzM1R2ZaSVJkNDhIWmpnR1dkU1dad3pYOFJ2dWdmRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly9wdW55YS1yYWlwYWE0YWEudGFpbGM1ODYxYS50cy5uZXQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796716507),
('iyRXcaXLlL5TOpqKWrOmjM1ceKjUgcbQIAPQZDRm', NULL, '127.0.0.1', 'Go-http-client/2.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiRlBoWUZjQkVsVjRnV2FpemNsUnBMZVVHcGFoRER4eU1kT2tLd3dkSSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly9wdW55YS1yYWlwYWE0YWEudGFpbGM1ODYxYS50cy5uZXQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796716502),
('JImaCxbfzBfYyTCeWDAoEyWVUOQywJcRgZ5Ghc7O', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiYVVLUHM1TGR1YnBJYTNVU3lqN2hGa2RmOE5sQVYzczhSMkFTM1llNyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796646064),
('JlM4BSvjwp6UMgd3c3Gz3Pn7I3Pjvjjb9329ugdJ', NULL, '127.0.0.1', 'Mozilla/5.0 (compatible; probe)', 'YToyOntzOjY6Il90b2tlbiI7czo0MDoiZWhwNWNuU0cyWHdINXhJNnlVU0w0WmdCUUJyZ3dyTTFYMm95N0VpZCI7czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796716586),
('K0ShvP4pd67uuGr9qM8mJk74kZvw9EXxLoYsokVp', NULL, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/150.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibzJOenlhcmZoSU83UmI3QnJhR1RzZjFkWXdiSUlidXd1OWVXQTdnQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly9wdW55YS1yYWlwYWE0YWEudGFpbGM1ODYxYS50cy5uZXQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796716588),
('Kz6fWs1AUy7AEaKln93uA17gZiGLXZhmqN8R669D', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/149.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiaVFmTzFBQmJLRVZmY0RlYVlVMHpqUXBwQUZuY2tuT2lCUVd6YzZOYyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly9wdW55YS1yYWlwYWE0YWEudGFpbGM1ODYxYS50cy5uZXQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796716508),
('lnHGuoAj2rhvcdb1q0xZBrszeLUjyLJb7Vbbs6Vm', NULL, '127.0.0.1', 'Mozilla/5.0 (l9scan/2.0.731323e2535313e24383e2330313; +https://leakix.net)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOHFpNk0yQ1R6bk95SWpXWlczQnF3TEdXM1FVTkVPQTZFRks4RnhZWiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly9wdW55YS1yYWlwYWE0YWEudGFpbGM1ODYxYS50cy5uZXQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796716504),
('LrmrwxIkBCFTpDOvfVuK3wWidRpYzStT6YGNaSgu', NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Linux x86_64; rv:83.0) Gecko/20100101 Firefox/83.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWHc3anR3a2dtT3NSSDFQNXZMS0tBZjBQWnFraTNVQUpKV05ybFQySiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly9wdW55YS1yYWlwYWE0YWEudGFpbGM1ODYxYS50cy5uZXQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796717478),
('ngE0FBFIAI9WgGVCE1IZMw7d6p98xuAMxWTfcrlW', NULL, '127.0.0.1', 'web-indexer-crawler/0.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoia1prMGJMRlo4QVRpTWp0NDNrQ2lwcjI3amdOWGJvOXR1cVZ1SXFNYiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly9wdW55YS1yYWlwYWE0YWEudGFpbGM1ODYxYS50cy5uZXQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796716507),
('oS9IYJklbnCjHDzatT7oqQoreLGJ11bLsIulVKyo', NULL, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiWEdQNXZQWVBuWFBxZlRlMm1OcEQxREt5Z1g0ZENRcFB5WndSSHRiViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDQ6Imh0dHA6Ly9wdW55YS1yYWlwYWE0YWEudGFpbGM1ODYxYS50cy5uZXQ6NDQzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796716472),
('qf3acffDB7YwliSwOlgIkDIQFEpPYA8LzJJAu47J', NULL, '127.0.0.1', 'RecordedFuture Global Inventory Crawler', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiT09TTnR6Y1JldDh3Rzdwdk9HQXlNd0dmQkw1MjNIaFgwYjY0c1hpaCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDQ6Imh0dHA6Ly9wdW55YS1yYWlwYWE0YWEudGFpbGM1ODYxYS50cy5uZXQ6NDQzIjtzOjU6InJvdXRlIjtOO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX19', 1796717092),
('rihi2WiWlA81K2MSNlxc2QaCePpzrTaYKQtcXoQ4', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibUI5QTFQTGRUMk8ybGQ0ME5vVHdUaklsYU5xQ3d0OEJrcnFzVEZKSyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly9wdW55YS1yYWlwYWE0YWEudGFpbGM1ODYxYS50cy5uZXQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796717319),
('T0OIWIi004JsUcAZ4h90zvwB7GRoC9607vtoFF8W', NULL, '127.0.0.1', 'Mozilla/5.0 (l9scan/2.0.568356a3a30323a3030343a303035323a333034323; +https://leakix.net)', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiekhSTUxoZWZXVUgxSmtlb3lWc3VTTW05V1NYUEljZkowY2F1S2YzaiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly9wdW55YS1yYWlwYWE0YWEudGFpbGM1ODYxYS50cy5uZXQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796716504),
('ULShNNsIh6ydjEnnR19i0kSBjT67Pa88pSvKa8FE', NULL, '127.0.0.1', '', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoibE5vVElwdzlYNllQN3o4TnpBUThGbUh2eEF6YWZXOXZ4UkdMcDZhcCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly9wdW55YS1yYWlwYWE0YWEudGFpbGM1ODYxYS50cy5uZXQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796716503),
('UrmIificpKo8xDkErMX9PCk8UFWTJaSCkKCIBNGs', NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiN0FYMDQ0c1pxbUFONVFXdU9GT1YwRnR1UnVCcUlXUllWMEE5WUJsQSI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly9wdW55YS1yYWlwYWE0YWEudGFpbGM1ODYxYS50cy5uZXQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796717387),
('V8tCTSxJX2yyOajyq7pJYBqKGjYqmfsiHrrkbCMi', NULL, '127.0.0.1', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_9_2) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/33.0.1750.152 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoialN5c0t1REx3RUhuSVh1Q1pRUkxVUUVtbm5qSk8yZXBwaktJMFpuRyI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly9wdW55YS1yYWlwYWE0YWEudGFpbGM1ODYxYS50cy5uZXQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796717502),
('VLBjJbsnG8ZASAsC0nauP7fWDIIfCCX6t2Wk2k5Q', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiUFZWV3EzMXNQdTRjS0JyMG02TXc2UllCd3ZiY3BDNnlhbmpFZGd2ZiI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6MjE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMCI7czo1OiJyb3V0ZSI7Tjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319fQ==', 1796638641),
('W90GKLmayja2eYtx9wMhEVdwUdfgrsdrKlqXDBLA', NULL, '127.0.0.1', 'Mozilla/5.0 (iPhone; CPU iPhone OS 18_3 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.3 Mobile/15E148 Safari/604.1', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiOUEzNVluakhMU1c4OW1EMWx5enpPaW45Q0gyenpZaUJxdW9rTllUdCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly9wdW55YS1yYWlwYWE0YWEudGFpbGM1ODYxYS50cy5uZXQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796716653),
('XlGCebh4YuELLKgDllhrtSrBlS44GL2PC840iBVc', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiVXNxWUZSb0xuem8xM1FGTlRqWTJvbGRwanV4Nkk2N2tuWUFNSXQxZCI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly9wdW55YS1yYWlwYWE0YWEudGFpbGM1ODYxYS50cy5uZXQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796716705),
('XSWcgnVeyrDRh3CThO4Yr5qec8jy1gSXq8iO6yla', NULL, '127.0.0.1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/153.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiZzVjVExXZkExTzdqTkFwbzlnUnJTdWMyc0hPeDRseHBuTTlLQk13ViI7czo5OiJfcHJldmlvdXMiO2E6Mjp7czozOiJ1cmwiO3M6NDA6Imh0dHA6Ly9wdW55YS1yYWlwYWE0YWEudGFpbGM1ODYxYS50cy5uZXQiO3M6NToicm91dGUiO047fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1796717490);

-- --------------------------------------------------------

--
-- Table structure for table `sliders`
--

CREATE TABLE `sliders` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `image` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sliders`
--

INSERT INTO `sliders` (`id`, `user_id`, `image`, `created_at`, `updated_at`) VALUES
(15, 6, 'whZpP3WfTq6Pi7CUe5KYdLCym1dsxlwXQJTE8SBH.jpg', '2026-12-08 20:26:02', '2026-12-08 20:26:02'),
(19, 6, 'ugljnBCdXK8yAz9tew6zYXZ1mRUR0eTAF1AYOzf7.jpg', '2026-12-08 20:27:02', '2026-12-08 20:27:02'),
(23, 6, '995JuQUDnqBWwu34hl4kt73VVO9Dfu8eKdsBH8C5.jpg', '2026-12-08 20:44:54', '2026-12-08 20:44:54'),
(25, 6, 'H4Kx7yfvh2oTksF9iQqFa2IefzlG0htNn98BK2b4.jpg', '2026-12-08 20:56:58', '2026-12-08 20:56:58');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'Administrator', 'admin@gmail.com', NULL, '$2y$12$qDXYONJ0lbxiRQ00CmlwruLCB1ZKLoghPnH95R39UMDH4GsetgE9u', NULL, '2026-11-14 07:20:15', '2026-12-09 00:40:10'),
(6, 'Jasmine', 'jasmine@gmail.com', NULL, '$2y$12$JUorvK.zkZ6oo1igkh6Yl.pMlfepX..jYQWNF7krClmgAyxOzZu/W', NULL, '2026-11-14 07:20:15', '2026-12-09 00:40:10');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indexes for table `places`
--
ALTER TABLE `places`
  ADD PRIMARY KEY (`id`),
  ADD KEY `places_category_id_foreign` (`category_id`),
  ADD KEY `places_user_id_foreign` (`user_id`);

--
-- Indexes for table `place_images`
--
ALTER TABLE `place_images`
  ADD PRIMARY KEY (`id`),
  ADD KEY `place_images_place_id_foreign` (`place_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `sliders`
--
ALTER TABLE `sliders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sliders_user_id_foreign` (`user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `places`
--
ALTER TABLE `places`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `place_images`
--
ALTER TABLE `place_images`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=62;

--
-- AUTO_INCREMENT for table `sliders`
--
ALTER TABLE `sliders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `places`
--
ALTER TABLE `places`
  ADD CONSTRAINT `places_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `places_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `place_images`
--
ALTER TABLE `place_images`
  ADD CONSTRAINT `place_images_place_id_foreign` FOREIGN KEY (`place_id`) REFERENCES `places` (`id`);

--
-- Constraints for table `sliders`
--
ALTER TABLE `sliders`
  ADD CONSTRAINT `sliders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
