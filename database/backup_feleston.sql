-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.4.3 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.8.0.6908
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

-- Dumping structure for table portofolio.cache
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table portofolio.cache: ~0 rows (approximately)

-- Dumping structure for table portofolio.cache_locks
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table portofolio.cache_locks: ~0 rows (approximately)

-- Dumping structure for table portofolio.contact_details
CREATE TABLE IF NOT EXISTS `contact_details` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `label` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` varchar(1024) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sort_order` int unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `contact_details_sort_order_index` (`sort_order`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table portofolio.contact_details: ~4 rows (approximately)
INSERT INTO `contact_details` (`id`, `label`, `value`, `icon`, `sort_order`, `created_at`, `updated_at`) VALUES
	(1, 'Domisili', 'Jakarta, Indonesia', 'fa-solid fa-location-dot', 1, '2026-10-25 19:21:10', '2026-10-25 19:21:10'),
	(2, 'Status', 'Siswa aktif kelas XI · SMK Negeri 71 Jakarta', 'fa-solid fa-graduation-cap', 2, '2026-10-25 19:21:10', '2026-10-25 19:21:10'),
	(3, 'Fokus', 'Backend, Full-Stack, dan Arsitektur Sistem', 'fa-solid fa-layer-group', 3, '2026-10-25 19:21:10', '2026-10-25 19:21:10'),
	(4, 'Target', 'PKL di software house modern', 'fa-solid fa-bullseye', 4, '2026-10-25 19:21:10', '2026-10-25 19:21:10');

-- Dumping structure for table portofolio.contact_opportunities
CREATE TABLE IF NOT EXISTS `contact_opportunities` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `sort_order` int unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `contact_opportunities_sort_order_index` (`sort_order`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table portofolio.contact_opportunities: ~3 rows (approximately)
INSERT INTO `contact_opportunities` (`id`, `icon`, `title`, `description`, `sort_order`, `created_at`, `updated_at`) VALUES
	(1, 'fa-solid fa-briefcase', 'Praktik Kerja Lapangan', 'Menargetkan software house modern dengan stack Next.js dan Laravel untuk membuka peluang rekrutmen langsung atau beasiswa industri.', 1, '2026-10-25 19:21:10', '2026-10-25 19:21:10'),
	(2, 'fa-solid fa-people-group', 'Kolaborasi Proyek', 'Pengembangan aplikasi full-stack, mulai dari perancangan basis data, API, hingga antarmuka yang siap digunakan.', 2, '2026-10-25 19:21:10', '2026-10-25 19:21:10'),
	(3, 'fa-solid fa-comments', 'Diskusi Teknis', 'Membahas backend, basis data, system design, atau bertukar ide seputar teknologi dan pengembangan perangkat lunak.', 3, '2026-10-25 19:21:10', '2026-10-25 19:21:10');

-- Dumping structure for table portofolio.experiences
CREATE TABLE IF NOT EXISTS `experiences` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `period` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `company` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `tags` json DEFAULT NULL,
  `sort_order` int unsigned NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `experiences_sort_order_index` (`sort_order`),
  KEY `experiences_is_active_index` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table portofolio.experiences: ~3 rows (approximately)
INSERT INTO `experiences` (`id`, `period`, `icon`, `role`, `company`, `description`, `tags`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES
	(1, 'Proyek Mandiri', 'fa-solid fa-code', 'Pengembang Full-Stack Mandiri', 'Jakarta, Indonesia', 'Membangun tiga proyek utama dari perancangan basis data, API, hingga antarmuka pengguna dengan fokus pada kontrol arsitektur dan kualitas kode.', '["Nuxt", "Laravel", "MySQL", "Tailwind CSS"]', 1, 1, '2026-10-25 19:21:10', '2026-10-25 19:21:10'),
	(2, 'Kelas XI · Sekarang', 'fa-solid fa-graduation-cap', 'Rekayasa Perangkat Lunak', 'SMK Negeri 71 Jakarta', 'Menempuh pendidikan vokasi dengan fokus pada Pemrograman Berorientasi Objek, struktur data, dan rekayasa sistem perangkat lunak.', '["RPL", "OOP", "Struktur Data"]', 2, 1, '2026-10-25 19:21:10', '2026-10-25 19:21:10'),
	(3, 'Fondasi Akademik', 'fa-solid fa-language', 'Lulusan SMP Bilingual', 'Jakarta, Indonesia', 'Menguasai bahasa Inggris teknis untuk menyerap dokumentasi resmi, melakukan riset mandiri, dan mempelajari literatur teknologi global tanpa hambatan bahasa.', '["Bahasa Inggris Teknis", "Riset Mandiri"]', 3, 1, '2026-10-25 19:21:10', '2026-10-25 19:21:10');

-- Dumping structure for table portofolio.failed_jobs
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table portofolio.failed_jobs: ~0 rows (approximately)

-- Dumping structure for table portofolio.jobs
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table portofolio.jobs: ~0 rows (approximately)

-- Dumping structure for table portofolio.job_batches
CREATE TABLE IF NOT EXISTS `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table portofolio.job_batches: ~0 rows (approximately)

-- Dumping structure for table portofolio.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table portofolio.migrations: ~0 rows (approximately)
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '0001_01_01_000000_create_users_table', 1),
	(2, '0001_01_01_000001_create_cache_table', 1),
	(3, '0001_01_01_000002_create_jobs_table', 1),
	(4, '2026_10_26_000001_create_profiles_table', 1),
	(5, '2026_10_26_000002_create_social_links_table', 1),
	(6, '2026_10_26_000003_create_sections_table', 1),
	(7, '2026_10_26_000004_create_services_table', 1),
	(8, '2026_10_26_000005_create_skill_groups_table', 1),
	(9, '2026_10_26_000006_create_experiences_table', 1),
	(10, '2026_10_26_000007_create_projects_table', 1),
	(11, '2026_10_26_000008_create_contact_details_table', 1),
	(12, '2026_10_26_000009_create_contact_opportunities_table', 1),
	(13, '2026_10_26_000010_create_personal_access_tokens_table', 1),
	(14, '2026_10_26_000011_add_is_admin_to_users_table', 1);

-- Dumping structure for table portofolio.password_reset_tokens
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table portofolio.password_reset_tokens: ~0 rows (approximately)

-- Dumping structure for table portofolio.personal_access_tokens
CREATE TABLE IF NOT EXISTS `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  KEY `personal_access_tokens_expires_at_index` (`expires_at`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table portofolio.personal_access_tokens: ~1 rows (approximately)
INSERT INTO `personal_access_tokens` (`id`, `tokenable_type`, `tokenable_id`, `name`, `token`, `abilities`, `last_used_at`, `expires_at`, `created_at`, `updated_at`) VALUES
	(20, 'App\\Models\\User', 1, 'panel-admin-portofolio', 'b4b152430d2b34eea9cfb2f1d49f751630437235964932bd8e6ba7fd3a8354aa', '["*"]', '2026-10-26 05:54:42', NULL, '2026-10-25 22:10:53', '2026-10-26 05:54:42'),
	(22, 'App\\Models\\User', 1, 'panel-admin-portofolio', '28f1fb46dadd494d6b0492c305bfbe5b063447ee52649dee8b0d80487c6289ad', '["*"]', '2026-10-28 02:11:13', NULL, '2026-10-27 16:41:42', '2026-10-28 02:11:13');

-- Dumping structure for table portofolio.profiles
CREATE TABLE IF NOT EXISTS `profiles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `short_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `typed_role` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hero_kicker` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Portofolio',
  `hero_greeting` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Halo, saya',
  `hero_name_line_1` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hero_name_line_2` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hero_description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `availability_label` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Terbuka untuk PKL',
  `location` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `school` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `major` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `portrait_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `hero_cta_label` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Hubungi Saya',
  `footer_note` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table portofolio.profiles: ~0 rows (approximately)
INSERT INTO `profiles` (`id`, `name`, `short_name`, `role`, `typed_role`, `hero_kicker`, `hero_greeting`, `hero_name_line_1`, `hero_name_line_2`, `hero_description`, `availability_label`, `location`, `school`, `major`, `email`, `portrait_path`, `hero_cta_label`, `footer_note`, `created_at`, `updated_at`) VALUES
	(1, 'Muhammad Akbar Hafiz Zain', 'Hafiz', 'Software Engineer', 'Backend & Full-Stack Architect', 'Portofolio', 'Halo, saya', 'Muhammad Akbar', 'Hafiz Zain', 'Saya merancang backend yang terkontrol dan aplikasi full-stack yang cepat, terukur, serta siap dikembangkan untuk kebutuhan nyata.', 'Terbuka untuk PKL', 'Jakarta, Indonesia', 'SMK Negeri 71 Jakarta', 'Rekayasa Perangkat Lunak', 'm.akbarhafizzain@gmail.com', 'profile/hafiz-portrait.jpeg', 'Hubungi Saya', 'Dibangun dengan Vue.js & Tailwind CSS.', '2026-10-25 19:21:09', '2026-10-25 19:21:09');

-- Dumping structure for table portofolio.projects
CREATE TABLE IF NOT EXISTS `projects` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `image_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image_alt` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `width` int unsigned DEFAULT NULL,
  `height` int unsigned DEFAULT NULL,
  `tags` json DEFAULT NULL,
  `url` varchar(2048) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sort_order` int unsigned NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `projects_sort_order_index` (`sort_order`),
  KEY `projects_is_active_index` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table portofolio.projects: ~3 rows (approximately)
INSERT INTO `projects` (`id`, `title`, `category`, `description`, `image_path`, `image_alt`, `width`, `height`, `tags`, `url`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES
	(1, 'Matcha Muse', 'Toko Online Premium', 'Platform toko online matcha premium dengan katalog, kustomisasi pesanan, keranjang, pembayaran, dan panel administrasi dalam satu ekosistem.', 'projects/matcha-muse.webp', 'Tangkapan layar beranda Matcha Muse dengan foto minuman matcha', 1280, 636, '["Nuxt 4", "Laravel 11", "Tailwind CSS", "MySQL"]', 'https://example.com/matcha-muse', 1, 1, '2026-10-25 19:21:10', '2026-10-25 19:21:10'),
	(2, 'POS Kasir', 'Sistem Kasir', 'Aplikasi kasir berbasis API untuk mengelola barang, transaksi, stok, dan riwayat penjualan secara konsisten dan langsung.', 'projects/0d0xW220WKPaCDv2nfoCDs71Z99dmIB4jicvilpP.png', 'Tangkapan layar halaman kasir POS Kasir dengan daftar barang dan keranjang', 1365, 673, '["Nuxt 3", "Laravel", "Tailwind CSS", "MySQL"]', 'https://example.com/pos-kasir', 2, 1, '2026-10-25 19:21:10', '2026-10-25 22:16:15'),
	(3, 'E-Kalkulator', 'Aplikasi Web', 'Kalkulator digital 12 digit dengan operasi dasar, persentase, memori independen, dan fitur markup untuk kebutuhan kasir.', 'projects/e-kalkulator.webp', 'Tangkapan layar E-Kalkulator dengan tombol angka dan memori', 1280, 633, '["HTML", "CSS", "JavaScript"]', 'https://example.com/e-kalkulator', 3, 1, '2026-10-25 19:21:10', '2026-10-25 19:21:10');

-- Dumping structure for table portofolio.sections
CREATE TABLE IF NOT EXISTS `sections` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kicker` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(2048) COLLATE utf8mb4_unicode_ci NOT NULL,
  `highlight` varchar(2048) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `meta` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `sections_key_unique` (`key`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table portofolio.sections: ~8 rows (approximately)
INSERT INTO `sections` (`id`, `key`, `kicker`, `title`, `highlight`, `description`, `meta`, `created_at`, `updated_at`) VALUES
	(1, 'services', 'Layanan', 'Solusi digital dengan', 'kendali penuh.', 'Dari arsitektur backend hingga antarmuka pengguna, saya menyusun sistem yang rapi, aman, dan mudah dikembangkan.', '[]', '2026-10-25 19:21:10', '2026-10-25 20:10:15'),
	(2, 'skills', 'Keahlian', 'Teknologi untuk', 'membangun sistem.', 'Saya bekerja dengan stack modern untuk merancang backend, basis data, dan antarmuka yang saling terhubung dengan rapi.', '{"stats": [{"label": "Proyek Full-Stack", "value": "3"}, {"label": "Kelas · RPL", "value": "XI"}]}', '2026-10-25 19:21:10', '2026-10-25 19:21:10'),
	(3, 'experience', 'Pengalaman', 'Fondasi yang terus', 'bertumbuh.', 'Perjalanan saya dibangun dari pendidikan vokasi, fondasi bahasa, dan proyek nyata yang saya kerjakan secara mandiri.', NULL, '2026-10-25 19:21:10', '2026-10-25 19:21:10'),
	(4, 'projects', 'Projek', 'Karya yang saya', 'bangun dari nol.', 'Tiga proyek utama yang menggabungkan arsitektur backend, basis data relasional, dan antarmuka yang berfokus pada pengguna.', NULL, '2026-10-25 19:21:10', '2026-10-25 19:21:10'),
	(5, 'contact_hero', 'Kontak', 'Mari bangun sesuatu yang', 'berarti.', 'Terbuka untuk diskusi teknis, kolaborasi proyek, dan peluang Praktik Kerja Lapangan (PKL). Saya percaya produk yang baik lahir dari fondasi teknis yang jelas dan komunikasi yang terbuka.', NULL, '2026-10-25 19:21:10', '2026-10-25 19:21:10'),
	(6, 'contact_channels', 'Saluran Kontak', 'Pilih jalur yang paling', 'nyaman.', 'Email menjadi jalur utama untuk peluang formal, sementara media sosial terbuka untuk percakapan yang lebih ringan.', NULL, '2026-10-25 19:21:10', '2026-10-25 19:21:10'),
	(7, 'contact_opportunities', 'Peluang', 'Ruang untuk tumbuh dan', 'berkontribusi.', 'Saya mencari lingkungan yang menantang, menghargai kualitas kode, dan memberi ruang untuk belajar langsung dari praktik industri.', NULL, '2026-10-25 19:21:10', '2026-10-25 19:21:10'),
	(8, 'contact_principle', 'Prinsip Kerja', '“Pegang kendali penuh atas arsitektur. AI adalah pengganda efisiensi, bukan pengganti proses berpikir.”', NULL, 'Setiap baris kode harus dipahami, diuji, dan dipertanggungjawabkan.', NULL, '2026-10-25 19:21:10', '2026-10-25 19:21:10');

-- Dumping structure for table portofolio.services
CREATE TABLE IF NOT EXISTS `services` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `number` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `tags` json DEFAULT NULL,
  `sort_order` int unsigned NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `services_sort_order_index` (`sort_order`),
  KEY `services_is_active_index` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table portofolio.services: ~4 rows (approximately)
INSERT INTO `services` (`id`, `number`, `icon`, `title`, `description`, `tags`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES
	(1, '01', 'fa-solid fa-server', 'Rekayasa Backend', 'Perancangan API, autentikasi, logika bisnis, dan pengelolaan data yang aman, konsisten, serta siap dikembangkan.', '["Laravel", "Node.js", "Golang"]', 1, 1, '2026-10-25 19:21:10', '2026-10-25 19:21:10'),
	(2, '02', 'fa-solid fa-layer-group', 'Pengembangan Full-Stack', 'Pengembangan aplikasi web end-to-end, mulai dari struktur data dan API hingga antarmuka yang responsif dan mudah digunakan.', '["Next.js", "Nuxt", "Tailwind CSS"]', 2, 1, '2026-10-25 19:21:10', '2026-10-25 19:21:10'),
	(3, '03', 'fa-solid fa-diagram-project', 'Desain Sistem & Basis Data', 'Pemodelan alur sistem, ERD, dan skema relasional agar fondasi aplikasi tetap terukur dan mudah dirawat.', '["draw.io", "Prisma", "MySQL"]', 3, 1, '2026-10-25 19:21:10', '2026-10-25 19:21:10');

-- Dumping structure for table portofolio.sessions
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table portofolio.sessions: ~0 rows (approximately)

-- Dumping structure for table portofolio.skill_groups
CREATE TABLE IF NOT EXISTS `skill_groups` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `items` json DEFAULT NULL,
  `sort_order` int unsigned NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `skill_groups_sort_order_index` (`sort_order`),
  KEY `skill_groups_is_active_index` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table portofolio.skill_groups: ~3 rows (approximately)
INSERT INTO `skill_groups` (`id`, `icon`, `title`, `items`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES
	(1, 'fa-solid fa-code', 'Frontend & Full-Stack', '["Next.js", "React", "Astro.js", "Nuxt", "Tailwind CSS"]', 1, 1, '2026-10-25 19:21:10', '2026-10-25 19:21:10'),
	(2, 'fa-solid fa-database', 'Backend & Basis Data', '["Golang", "Node.js", "Laravel", "Express", "PHP", "Prisma", "MySQL", "MariaDB", "PostgreSQL"]', 2, 1, '2026-10-25 19:21:10', '2026-10-25 19:21:10'),
	(3, 'fa-solid fa-pen-ruler', 'Desain Sistem & Alat Bantu', '["draw.io", "Figma", "Git & GitHub", "VS Code", "Eclipse", "Antigravity"]', 3, 1, '2026-10-25 19:21:10', '2026-10-25 19:21:10');

-- Dumping structure for table portofolio.social_links
CREATE TABLE IF NOT EXISTS `social_links` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `label` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `href` varchar(2048) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `aria_label` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `sort_order` int unsigned NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `social_links_sort_order_index` (`sort_order`),
  KEY `social_links_is_active_index` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table portofolio.social_links: ~2 rows (approximately)
INSERT INTO `social_links` (`id`, `label`, `value`, `href`, `icon`, `aria_label`, `description`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES
	(1, 'Email', 'm.akbarhafizzain@gmail.com', 'mailto:m.akbarhafizzain@gmail.com', 'fa-solid fa-envelope', 'Kirim email ke Muhammad Akbar Hafiz Zain', 'Jalur tercepat untuk peluang PKL, kolaborasi proyek, dan diskusi teknis.', 1, 1, '2026-10-25 19:21:10', '2026-10-25 19:21:10'),
	(2, 'Instagram', '@imhafiiiiz', 'https://www.instagram.com/imhafiiiiz?igsh=NmRuOHd1cHpvem5w', 'fa-brands fa-instagram', 'Buka profil Instagram Hafiz', 'Lihat aktivitas, proses, dan karya terbaru yang sedang saya kerjakan.', 2, 1, '2026-10-25 19:21:10', '2026-10-25 19:21:10'),
	(3, 'Facebook', 'Muhammad Akbar Hafiz Zain', 'https://www.facebook.com/share/1BHFi7FKd2/', 'fa-brands fa-facebook-f', 'Buka profil Facebook Hafiz', 'Terhubung melalui jejaring sosial untuk percakapan yang lebih santai.', 3, 1, '2026-10-25 19:21:10', '2026-10-25 19:21:10');

-- Dumping structure for table portofolio.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_admin` tinyint(1) NOT NULL DEFAULT '0',
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  KEY `users_is_admin_index` (`is_admin`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table portofolio.users: ~0 rows (approximately)
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `is_admin`, `remember_token`, `created_at`, `updated_at`) VALUES
	(1, 'Muhammad Akbar Hafiz Zain', 'm.akbarhafizzain@gmail.com', '2026-10-25 19:22:08', '$2y$12$dJLGCQf4kJsowjA3YQbPFubZOPPPkzpeRXzlDCuO6emylLYuAQXEe', 1, NULL, '2026-10-25 19:21:09', '2026-10-25 19:22:08');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
