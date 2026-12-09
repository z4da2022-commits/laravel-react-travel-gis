-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 09, 2026 at 02:38 AM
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
(5, 'Gunung', 'gunung', 'v5VE0jAmJxiWvdncW5zD149aXoKn8ewObjD0fUcD.png', '2026-11-17 12:05:42', '2026-11-17 12:05:42'),
(6, 'Danau', 'danau', 'OH2DzN1ktI5bHxJvZkdyKRo8xA5OCenewsKnnf14.png', '2026-11-17 12:05:42', '2026-11-17 12:05:42'),
(8, 'Pantai', 'pantai', 'Kvs74aDkqH7WM0NyWapixXw53J0URWcxSVOwDw0A.png', '2026-11-17 12:05:42', '2026-11-17 12:05:42');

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
(3, 'Gunung Prau', 'gunung-prau', 6, 5, '<p>Gunung Prau berada di kawasan Dataran Tinggi Dieng, Jawa Tengah dan dikenal sebagai salah satu jalur pendakian favorit dengan pemandangan padang sabana luas serta panorama matahari terbit berlatar deretan gunung di Jawa Tengah.</p>', '-', '-', '24 Jam', 'Patakbanteng, Kec. Kejajar, Kabupaten Wonosobo, Jawa Tengah, Indonesia', '109.9225', '-7.1872', '2026-11-25 09:12:30', '2026-12-09 01:15:10'),
(4, 'Gunung Tangkuban Perahu', 'gunung-tangkuban-perahu', 6, 5, '<p>Gunung Tangkuban Perahu merupakan wisata gunung berapi di kawasan Lembang, Bandung Barat yang terkenal dengan bentuknya menyerupai perahu terbalik serta pemandangan Kawah Ratu yang mudah dijangkau pengunjung.</p>', '-', '-', '08:00 - 17:00 WIB', 'Cikahuripan, Kec. Lembang, Kabupaten Bandung Barat, Jawa Barat, Indonesia', '107.6098', '-6.7596', '2026-11-25 09:12:30', '2026-12-09 01:15:10'),
(5, 'Gunung Bromo', 'gunung-bromo', 6, 5, '<p>Gunung Bromo adalah gunung berapi aktif di Taman Nasional Bromo Tengger Semeru yang terkenal dengan pemandangan matahari terbit dari Puncak Penanjakan, hamparan lautan pasir berbisik, dan kawah aktifnya.</p>', '-', '-', '24 Jam', 'Area Gn. Bromo, Podokoyo, Kec. Tosari, Pasuruan, Jawa Timur, Indonesia', '112.9530', '-7.9425', '2026-11-25 09:12:30', '2026-12-09 01:15:10'),
(6, 'Pantai Jimbaran', 'pantai-jimbaran', 6, 8, '<p>Pantai Jimbaran terkenal dengan suasana pantainya yang tenang, air laut yang jernih, serta deretan restoran hidangan laut bakar di tepi pantai yang menjadi tempat favorit wisatawan untuk menikmati matahari terbenam.</p>', '-', '-', '07:00 - 23:00 WITA', 'Jimbaran, Kec. Kuta Sel., Kabupaten Badung, Bali, Indonesia', '115.1669', '-8.7745', '2026-12-02 13:35:18', '2026-12-09 01:25:40'),
(7, 'Pantai Parangtritis', 'pantai-parangtritis', 6, 8, '<p>Pantai Parangtritis merupakan wisata pantai legendaris di pesisir selatan Yogyakarta yang menawarkan panorama gumuk pasir, tebing karang di sisi timur, serta beragam aktivitas wisata seperti menyusuri bibir pantai sambil menikmati pemandangan senja.</p>', '-', '-', '24 Jam', 'Kec. Kretek, Kabupaten Bantul, Daerah Istimewa Yogyakarta, Indonesia', '110.3324', '-8.0257', '2026-12-02 13:35:18', '2026-12-09 01:25:40'),
(8, 'Pantai Tanjung Tinggi', 'pantai-tanjung-tinggi', 6, 8, '<p>Pantai Tanjung Tinggi adalah pantai eksotis di Pulau Belitung yang terkenal sebagai lokasi syuting film Laskar Pelangi. Daya tarik utamanya berupa hamparan pasir putih bersih, air laut berwarna biru jernih, serta susunan batu granit raksasa di tepi pantai.</p>', '-', '-', '24 Jam', 'Kec. Sijuk, Kabupaten Belitung, Kepulauan Bangka Belitung, Indonesia', '107.7214', '-2.5533', '2026-12-02 13:35:18', '2026-12-09 01:25:40'),
(9, 'Danau Beratan Bedugul', 'danau-beratan-bedugul', 6, 6, '<p>Danau Beratan Bedugul adalah danau pegunungan yang ikonik di kawasan sejuk Bedugul, Tabanan, Bali. Dikenal dengan pemandangan Pura Ulun Danu Beratan yang tampak mengapung di atas permukaan air yang tenang serta udara pegunungan yang menyegarkan.</p>', '-', '-', '07:00 - 19:00 WITA', 'Candikuning, Kec. Baturiti, Kabupaten Tabanan, Bali, Indonesia', '-8.2752', '-8.2752', '2026-12-02 13:35:18', '2026-12-09 01:25:40'),
(10, 'Situ Patenggang', 'situ-patenggang', 6, 6, '<p>Situ Patenggang adalah destinasi wisata danau alami yang terletak di kawasan sejuk Ciwidey, Bandung Selatan. Dikelilingi oleh hamparan perkebunan teh yang hijau dan udara pegunungan yang segar, pengunjung dapat berkeliling danau menggunakan perahu atau bersantai di tepi danau.</p>', '-', '-', '08:00 - 17:00 WIB', 'Patengan, Kec. Rancabali, Kabupaten Bandung, Jawa Barat, Indonesia', '107.3578', '-7.1667', '2026-12-02 13:35:18', '2026-12-09 01:25:40'),
(11, 'Pantai Kuta Bali', 'pantai-kuta-bali', 6, 8, '<p>Pantai Kuta merupakan destinasi wisata pantai paling ikonik di Bali yang terkenal dengan hamparan pasir putihnya yang luas, ombak yang cocok untuk berselancar bagi pemula, serta pemandangan matahari terbenam yang memukau.</p>', '-', '-', '24 Jam', 'Jl. Pantai Kuta, Kuta, Kabupaten Badung, Bali, Indonesia', '115.1686', '-8.7185', '2026-12-02 13:35:18', '2026-12-09 01:25:40');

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
(1, 3, 'rPjEoTFBRMxhpCoUxo1oFHELfUzpMVsOpOp8acLp.jpg', '2026-11-25 09:13:05', '2026-12-09 01:15:10'),
(2, 3, '7e10wiFjgnsWMNnQaf3YAvFsgs9ExTx8YMrXxmgi.jpg', '2026-11-25 09:13:05', '2026-12-09 01:15:10'),
(3, 3, 'NjhCqhEFIBZU9C9mUIJkS3Gr4YUB0iGKl5hVTMAU.jpg', '2026-11-25 09:13:05', '2026-12-09 01:15:10'),
(4, 4, 'RkyZoLRqtKBHCuNeA1NxYgy5mcDPkQ2U5DzkrP8P.jpg', '2026-11-25 09:13:05', '2026-12-09 01:15:10'),
(5, 4, 'nEFB2rvmtcUoETp5XjWAtFH1VyTJrG9sbyXrMHwg.jpg', '2026-11-25 09:13:05', '2026-12-09 01:15:10'),
(6, 4, 'Y7pSpycgjUig50xx1Ydv6OVddTPGMudMTTQc7qcC.jpg', '2026-11-25 09:13:05', '2026-12-09 01:15:10'),
(7, 5, 'IX8LaUPuUUt1JfJHAUdgfpfkwERTtcDZzK3EsmK3.jpg', '2026-11-25 09:13:05', '2026-12-09 01:15:10'),
(8, 5, '6q5ArniK33TLIfJoV0GQt0zKy3jSa4N7PXs7KrrY.jpg', '2026-11-25 09:13:05', '2026-12-09 01:15:10'),
(9, 5, 'EzZXU7iPAaXbOsE2MWfV8LToDlnw8x2JamIWQpmU.jpg', '2026-11-25 09:13:05', '2026-12-09 01:15:10'),
(10, 6, 'uantGgskGHIb2BgkMIuunWwKsIwB6nLiuPem91k1.jpg', '2026-12-02 13:36:00', '2026-12-09 01:25:40'),
(11, 6, 'KNQmoUrDmhp0fFS6zH3pouatXF6oF6NTMPBJKvcN.jpg', '2026-12-02 13:36:00', '2026-12-09 01:25:40'),
(12, 6, '8C116fsNU2wXx3TQHd654o2b7YidRaI2IL6FcNfK.jpg', '2026-12-02 13:36:00', '2026-12-09 01:25:40'),
(13, 7, 'oi9C5h1WFEol3gIfsraQEK5m0SgXFGvwJlpWaYuB.jpg', '2026-12-02 13:36:00', '2026-12-09 01:25:40'),
(14, 7, 'qcvZJrMYtfzrkbxtzzaIZ9h7CDAS5WBSdD9h1mKH.jpg', '2026-12-02 13:36:00', '2026-12-09 01:25:40'),
(15, 7, 'WOsgJawcw3wkVlE8n1ojLwhDCcVhCcaTe4GbmXsz.jpg', '2026-12-02 13:36:00', '2026-12-09 01:25:40'),
(16, 8, 'TTaINjQ2w3TqQROJ0ogH833YEPvfymQnTz7tx3ey.jpg', '2026-12-02 13:36:00', '2026-12-09 01:25:40'),
(17, 8, '8rmbgcFNXzjBLU9CbJQgUnqXYdZzxYyx7C2tw0BU.jpg', '2026-12-02 13:36:00', '2026-12-09 01:25:40'),
(18, 8, 'lRydjwSuZqVtIRaClFkJi7iFuhMbNlHkE60oRSi1.jpg', '2026-12-02 13:36:00', '2026-12-09 01:25:40'),
(19, 9, '0Fxj688SdX2EPpUMxHsvnthgS4hTX6pTxxgYCTfW.jpg', '2026-12-02 13:36:00', '2026-12-09 01:25:40'),
(20, 9, '8RZg03hHhsNqW3qifkcoR7POZOfwWJQB9bUOuKVj.jpg', '2026-12-02 13:36:00', '2026-12-09 01:25:40'),
(21, 9, 'GHBvBZPbEoyr9PjtzWF7ioAJNhUM4O9474S5TUIX.jpg', '2026-12-02 13:36:00', '2026-12-09 01:25:40'),
(22, 10, 'Csu5B0J9zA0Lm7pgjhVHXeqoL6m6yNWfxiQlocBF.jpg', '2026-12-02 13:36:00', '2026-12-09 01:25:40'),
(23, 10, '4O2N4rDxlLrVfXXYx3iRxR4bRyNlkI5HnVhJ1Kny.jpg', '2026-12-02 13:36:00', '2026-12-09 01:25:40'),
(24, 10, 'rc04J4Kn006rk0XaQ5MTAYAU9Qd7UH4F1sqKb0CY.webp', '2026-12-02 13:36:00', '2026-12-09 01:25:40'),
(25, 11, 'ixJAiYygHH8GTjZ92ivCJ0oRpcIyyyi8ItxruoNc.jpg', '2026-12-02 13:36:00', '2026-12-09 01:25:40'),
(26, 11, 'pO011mW6u5qn20jDo3vKHUzeiiHKXfwYx0uBO6HS.jpg', '2026-12-02 13:36:00', '2026-12-09 01:25:40'),
(27, 11, 'HCkQrZLhlLIqGn5sa62TfnhtLSeuPU5MQbFfmx6R.jpg', '2026-12-02 13:36:00', '2026-12-09 01:25:40'),
(28, 11, 'VKMG0i22XWpS4Y8a3GyataRBezQfLMKlW1R4pFs8.jpg', '2026-12-02 13:36:00', '2026-12-09 01:25:40'),
(29, 11, 'tWIhwQsrO7saNGnZ6NXtvcBtDqgYWwiCCU9IxsrC.jpg', '2026-12-02 13:36:00', '2026-12-09 01:25:40'),
(30, 11, 'z4dHTPj93FOrR3hAiHI6EEbEqMNTZlCE20C4ec8J.jpg', '2026-12-02 13:36:00', '2026-12-09 01:25:40'),
(31, 10, 'h8pWU7oO6KZCQcIzkBNjhEaRKkZp8nOhCeoh5g7K.jpg', '2026-12-02 13:36:00', '2026-12-09 01:25:40'),
(32, 9, 'zxPvgZwu5yWVHZz7QjS2PqzpWdjhWFUwnIX5tidK.jpg', '2026-12-02 13:36:00', '2026-12-09 01:25:40'),
(33, 8, 's28RSJbeNOsBCgpB4v6aZrNSwqKFZ0iD7KIejK6K.jpg', '2026-12-02 13:36:00', '2026-12-09 01:25:40'),
(34, 7, 'kbSw3vbRJGV6VVobIs8jA6s0UhqPJZ1eO4fmTWGu.webp', '2026-12-02 13:36:00', '2026-12-09 01:25:40'),
(35, 6, 'Bb3mYKiSB0m2xO06clNNAE4n8QOG5m0ga3Yxn583.webp', '2026-12-02 13:36:00', '2026-12-09 01:25:40'),
(36, 5, '9yq1Kx4crc273DR2W5zNmlMZkPTuUFwlAqyC3kFZ.jpg', '2026-11-25 09:13:05', '2026-12-09 01:15:10'),
(37, 4, '6PKAWxhbDyL5VMzbfuWnoQvbZ0IH5JzSa1OkA8yL.jpg', '2026-11-25 09:13:05', '2026-12-09 01:15:10'),
(38, 3, 'k8rQp7IN8ChEVvyyumuep41ddXh8nDD9xBddmlkk.webp', '2026-11-25 09:13:05', '2026-12-09 01:15:10');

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
(3, 6, 'RN15ljvE9vOOtmtNTMRoCvrc1mOusxGUOLTuVRL2.jpg', '2026-11-21 08:44:10', '2026-11-21 08:44:10'),
(4, 6, 'QCi6mLT4OkVGNKEZ8AMt6MmcCUdY9eC0vAIbtQna.jpg', '2026-11-21 08:44:10', '2026-11-21 08:44:10'),
(5, 6, 'v0uOR8z3eeV4EmW8I6u0JZo40gumYaQ0WyjdSyn1.jpg', '2026-11-21 08:44:10', '2026-11-21 08:44:10'),
(6, 6, 'tIzu9vqpMVEhaoLxfj3GpcJxEyTm5a88andxtLst.jpg', '2026-11-21 08:44:10', '2026-11-21 08:44:10'),
(7, 6, 'SaFXhjA3dufrBM20UN1DDSJgUIwp0DOrUJmjdGu5.jpg', '2026-11-21 08:44:10', '2026-11-21 08:44:10'),
(9, 6, 'Dg0fQPm2eSWcDyGjetwbj0tAfbqOnDN64piZ4I7k.jpg', '2026-11-21 08:44:10', '2026-11-21 08:44:10');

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `place_images`
--
ALTER TABLE `place_images`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `sliders`
--
ALTER TABLE `sliders`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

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
