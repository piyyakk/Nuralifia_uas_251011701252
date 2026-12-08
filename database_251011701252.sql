-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.30 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.1.0.6537
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for db_uts_251011701252
CREATE DATABASE IF NOT EXISTS `db_uts_251011701252` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `db_uts_251011701252`;

-- Dumping structure for table db_uts_251011701252.articles
CREATE TABLE IF NOT EXISTS `articles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_uts_251011701252.articles: ~3 rows (approximately)
INSERT INTO `articles` (`id`, `title`, `content`, `image`) VALUES
	(1, 'Tips Camping untuk Pemula', 'Pilih lokasi yang ramah pemula, yaitu aksesnya mudah serta punya toilet dan sumber air. Cek prakiraan cuaca sebelum berangkat. Pasang tenda sebelum gelap di tanah yang rata, jangan memasak di dalam tenda, dan bawa pulang semua sampahmu.', 'img1.jpg'),
	(2, 'Cara Memilih Tenda', 'Pilih tenda sesuai jumlah orang dan sisakan ruang untuk barang. Tenda double layer lebih tahan terhadap embun dan hujan. Sebelum berangkat, cek kelengkapan frame, pasak, dan flysheet.', 'img2.jpg'),
	(3, 'Merawat Sleeping Bag', 'Setelah dipakai, angin-anginkan sleeping bag sampai benar-benar kering. Simpan di tempat yang tidak lembap supaya tidak berbau dan berjamur.', 'img5.jpg');

-- Dumping structure for table db_uts_251011701252.cache
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_uts_251011701252.cache: ~2 rows (approximately)
INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
	('laravel-cache-5c785c036466adea360111aa28563bfd556b5fba', 'i:1;', 1796710592),
	('laravel-cache-5c785c036466adea360111aa28563bfd556b5fba:timer', 'i:1796710592;', 1796710592);

-- Dumping structure for table db_uts_251011701252.cache_locks
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_uts_251011701252.cache_locks: ~0 rows (approximately)

-- Dumping structure for table db_uts_251011701252.camp_gears
CREATE TABLE IF NOT EXISTS `camp_gears` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rent_price` int unsigned NOT NULL,
  `stock` int unsigned NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_uts_251011701252.camp_gears: ~10 rows (approximately)
INSERT INTO `camp_gears` (`id`, `name`, `category`, `rent_price`, `stock`, `image`, `description`) VALUES
	(1, 'Tenda Dome 2 Orang', 'Tenda', 45000, 8, 'img1.jpg', 'Tenda dome double layer untuk 2 orang. Ringan dan cepat dipasang, cocok untuk pendakian santai atau camping berdua.'),
	(2, 'Tenda Dome 4 Orang', 'Tenda', 75000, 6, 'img2.jpg', 'Tenda dome double layer kapasitas 4 orang, sudah termasuk flysheet, pasak, dan frame. Ruangnya lega untuk camping bersama teman.'),
	(3, 'Carrier 60 Liter', 'Tas', 40000, 10, 'img3.jpg', 'Tas carrier 60 liter dengan back system yang bisa disesuaikan dan rain cover bawaan. Muat untuk perjalanan 2 sampai 3 hari.'),
	(4, 'Daypack 25 Liter', 'Tas', 20000, 12, 'img4.jpg', 'Tas harian 25 liter untuk tektok atau membawa perlengkapan ringan. Punya kantong samping untuk botol minum.'),
	(5, 'Sleeping Bag Polar', 'Perlengkapan Tidur', 20000, 15, 'img5.jpg', 'Sleeping bag bahan polar yang hangat, ringan, dan mudah dilipat. Nyaman dipakai saat malam yang dingin.'),
	(6, 'Matras Gulung', 'Perlengkapan Tidur', 10000, 20, 'img6.jpg', 'Matras gulung berbahan foam sebagai alas tidur di dalam tenda, menahan dingin dari tanah.'),
	(7, 'Kompor Portable', 'Alat Masak', 15000, 12, 'img7.jpg', 'Kompor gas portable dengan pemantik otomatis. Hemat tempat dan praktis dibawa naik gunung. Gas dibeli terpisah.'),
	(8, 'Nesting Set 4 Piece', 'Alat Masak', 12000, 9, 'img8.jpg', 'Satu set panci dan wajan lipat dari aluminium untuk memasak dan makan selama di camp.'),
	(9, 'Headlamp LED', 'Aksesoris', 10000, 18, 'img9.jpg', 'Lampu kepala LED dengan tiga mode cahaya dan tali elastis yang bisa disetel. Baterai sudah terpasang.'),
	(10, 'Trekking Pole', 'Aksesoris', 15000, 0, 'img10.jpg', 'Tongkat trekking aluminium yang panjangnya bisa diatur, membantu menjaga keseimbangan di jalur menanjak.');

-- Dumping structure for table db_uts_251011701252.failed_jobs
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_uts_251011701252.failed_jobs: ~0 rows (approximately)

-- Dumping structure for table db_uts_251011701252.galleries
CREATE TABLE IF NOT EXISTS `galleries` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_uts_251011701252.galleries: ~4 rows (approximately)
INSERT INTO `galleries` (`id`, `title`, `image`) VALUES
	(1, 'Tenda Dome', 'img2.jpg'),
	(2, 'Carrier 60 Liter', 'img3.jpg'),
	(3, 'Kompor Portable', 'img7.jpg'),
	(4, 'Headlamp LED', 'img9.jpg');

-- Dumping structure for table db_uts_251011701252.jobs
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_uts_251011701252.jobs: ~0 rows (approximately)

-- Dumping structure for table db_uts_251011701252.job_batches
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

-- Dumping data for table db_uts_251011701252.job_batches: ~0 rows (approximately)

-- Dumping structure for table db_uts_251011701252.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_uts_251011701252.migrations: ~5 rows (approximately)
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '0001_01_01_000000_create_users_table', 1),
	(2, '0001_01_01_000001_create_cache_table', 1),
	(3, '0001_01_01_000002_create_jobs_table', 1),
	(4, '2026_10_19_000000_create_camp_gears_table', 1),
	(5, '2026_12_08_000000_create_company_tables', 1);

-- Dumping structure for table db_uts_251011701252.password_reset_tokens
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_uts_251011701252.password_reset_tokens: ~0 rows (approximately)

-- Dumping structure for table db_uts_251011701252.profiles
CREATE TABLE IF NOT EXISTS `profiles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `about` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_uts_251011701252.profiles: ~1 rows (approximately)
INSERT INTO `profiles` (`id`, `name`, `about`, `address`, `phone`, `email`) VALUES
	(1, 'Camp Outdoor', 'Camp Outdoor adalah usaha penyewaan perlengkapan camping dan outdoor dengan tarif harian. Kami menyediakan tenda, tas carrier, sleeping bag, matras, alat masak, dan aksesoris pendakian, sehingga kamu bisa berkemah tanpa harus membeli semua perlengkapan sendiri.', 'Jl. Griya Indah Serpong, Gunung Sindur, Bogor', '0851-6285-7032', 'campoutdoor@example.com');

-- Dumping structure for table db_uts_251011701252.sessions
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

-- Dumping data for table db_uts_251011701252.sessions: ~2 rows (approximately)
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
	('hsJmc2qCPwmeRRJBywZaQ5SgsXdE5Lzp12EC51co', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJva3NranZqc3dvOGhhUWsydGpjVHJmcE8wNzczalZnSFJSUWs0cW9MIiwiX2ZsYXNoIjp7Im5ldyI6W10sIm9sZCI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2xvZ2luIiwicm91dGUiOiJsb2dpbiJ9fQ==', 1796710500),
	('o6AdHN0LrOD7UK1PZqYsM2bOIdEf8DkvbSqwNfh4', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiIxamtoWncySDBtbkFGUXpRVVJIUEZMZVd3bmFjTzhDNmtJcUF4TFhxIiwiX2ZsYXNoIjp7Im5ldyI6W10sIm9sZCI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDAiLCJyb3V0ZSI6ImhvbWUifSwiYWRtaW5faWQiOjEsImFkbWluX25hbWUiOiJOdXIgQWxpZmlhIn0=', 1796710723);

-- Dumping structure for table db_uts_251011701252.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table db_uts_251011701252.users: ~1 rows (approximately)
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
	(1, 'Nur Alifia', 'admin@campoutdoor.test', NULL, '$2y$12$IZAB9E7ek4sUr6ZsgdP3b.vDmEQmS8rrjcz9RjKvxz9OXvW8UY3BO', NULL, '2026-12-07 20:40:41', '2026-12-07 20:40:41');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
