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

-- Dumping structure for table elearningsatpol.cache
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table elearningsatpol.cache: ~0 rows (approximately)
DELETE FROM `cache`;

-- Dumping structure for table elearningsatpol.cache_locks
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table elearningsatpol.cache_locks: ~0 rows (approximately)
DELETE FROM `cache_locks`;

-- Dumping structure for table elearningsatpol.failed_jobs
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

-- Dumping data for table elearningsatpol.failed_jobs: ~0 rows (approximately)
DELETE FROM `failed_jobs`;

-- Dumping structure for table elearningsatpol.jobs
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

-- Dumping data for table elearningsatpol.jobs: ~0 rows (approximately)
DELETE FROM `jobs`;

-- Dumping structure for table elearningsatpol.job_batches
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

-- Dumping data for table elearningsatpol.job_batches: ~0 rows (approximately)
DELETE FROM `job_batches`;

-- Dumping structure for table elearningsatpol.kategori_kelas
CREATE TABLE IF NOT EXISTS `kategori_kelas` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nama` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `keterangan` text COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table elearningsatpol.kategori_kelas: ~3 rows (approximately)
DELETE FROM `kategori_kelas`;
INSERT INTO `kategori_kelas` (`id`, `nama`, `keterangan`, `created_at`, `updated_at`) VALUES
	(1, 'Kelas 1', 'Kelas 1', '2025-11-12 03:59:08', '2025-11-27 01:46:05'),
	(4, 'Kelas 2', 'Kelas 2', '2025-11-27 01:45:56', '2025-11-27 01:45:56'),
	(5, 'Kelas 3', 'Kelas 3', '2025-11-27 01:46:16', '2025-11-27 01:46:16');

-- Dumping structure for table elearningsatpol.kategori_materis
CREATE TABLE IF NOT EXISTS `kategori_materis` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table elearningsatpol.kategori_materis: ~3 rows (approximately)
DELETE FROM `kategori_materis`;
INSERT INTO `kategori_materis` (`id`, `nama`, `keterangan`, `created_at`, `updated_at`) VALUES
	(5, 'SOP', 'Standar Operasional Prosedur', '2025-07-27 04:23:04', '2025-11-27 01:46:49'),
	(7, 'Perda', 'Peraturan Daerah', '2025-11-27 01:47:15', '2025-11-27 01:47:15'),
	(8, 'Penindakan Umum', 'Penindakan Umum', '2025-11-27 01:47:33', '2025-11-27 01:47:33');

-- Dumping structure for table elearningsatpol.kategori_regus
CREATE TABLE IF NOT EXISTS `kategori_regus` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `kategori_kelas_id` int NOT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table elearningsatpol.kategori_regus: ~3 rows (approximately)
DELETE FROM `kategori_regus`;
INSERT INTO `kategori_regus` (`id`, `kategori_kelas_id`, `nama`, `keterangan`, `created_at`, `updated_at`) VALUES
	(10, 1, 'Bangsumda', 'Bidang Sumber Daya', '2025-11-11 01:58:04', '2025-11-11 21:16:35'),
	(11, 1, 'Gakda', 'Penegakan Peraturan Daerah', '2025-11-11 01:58:59', '2025-11-11 21:16:39'),
	(12, 1, 'Tibum', 'Tindak Pidana Umum', '2025-11-11 01:59:14', '2025-11-11 21:16:45');

-- Dumping structure for table elearningsatpol.links
CREATE TABLE IF NOT EXISTS `links` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama_link` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `materi_id` int NOT NULL,
  `deskripsi_link` text COLLATE utf8mb4_general_ci NOT NULL,
  `link` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table elearningsatpol.links: ~9 rows (approximately)
DELETE FROM `links`;
INSERT INTO `links` (`id`, `nama_link`, `materi_id`, `deskripsi_link`, `link`, `created_at`, `updated_at`) VALUES
	(1, 'Modul 1', 1, 'Lorem Ipsum', 'uploads/link_materi/1752228506_sample2.pdf', '2025-07-11 03:08:26', '2025-07-11 03:08:26'),
	(2, 'Modul 2', 1, 'Test test', 'uploads/link_materi/1752228964_sample3.pdf', '2025-07-11 03:16:04', '2025-07-11 03:16:04'),
	(3, 'xcZ', 1, 'czx', 'uploads/link_materi/1752228991_forcast.zip', '2025-07-11 03:16:31', '2025-07-11 03:16:31'),
	(4, 'test', 5, 'Test', 'uploads/link_materi/1752237115_sample2.pdf', '2025-07-11 05:31:55', '2025-07-11 05:31:55'),
	(5, 'test 2', 5, 'fads', 'uploads/link_materi/1752237135_sample3.pdf', '2025-07-11 05:32:15', '2025-07-11 05:32:15'),
	(6, 'fsda', 6, 'fasd', 'uploads/link_materi/1752543821_forcast.zip', '2025-07-14 18:43:41', '2025-07-14 18:43:41'),
	(7, 'File SOP', 8, 'ini adalah file sop', 'uploads/link_materi/1753615643_1683353154_54566d3bdfe7e5074cab.pdf', '2025-07-27 04:27:23', '2025-07-27 04:27:23'),
	(9, 'SOP', 12, 'test', 'uploads/link_materi/1755217679_1683353154_54566d3bdfe7e5074cab.pdf', '2025-08-15 00:27:59', '2025-08-15 00:27:59'),
	(10, 'MENINGKATKAN KEWASPADAAN BAGI ASN PEMKOT SURABAYA-1', 16, 'file pdf', 'uploads/link_materi/1764547088_MENINGKATKAN KEWASPADAAN BAGI ASN PEMKOT SURABAYA-1.pdf', '2025-11-30 23:58:09', '2025-11-30 23:58:09');

-- Dumping structure for table elearningsatpol.materis
CREATE TABLE IF NOT EXISTS `materis` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `judul` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `isi` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `video` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `kategori_materi_id` bigint unsigned NOT NULL,
  `kategori_kelas_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `thumbnail` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `images` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_sertif` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pernyataan_sertifikat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan_sertifikat` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `foto_tanda_tangan` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `materis_kategori_materi_id_foreign` (`kategori_materi_id`),
  CONSTRAINT `materis_kategori_materi_id_foreign` FOREIGN KEY (`kategori_materi_id`) REFERENCES `kategori_materis` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table elearningsatpol.materis: ~0 rows (approximately)
DELETE FROM `materis`;
INSERT INTO `materis` (`id`, `judul`, `isi`, `video`, `kategori_materi_id`, `kategori_kelas_id`, `created_at`, `updated_at`, `thumbnail`, `images`, `no_sertif`, `pernyataan_sertifikat`, `keterangan_sertifikat`, `foto_tanda_tangan`, `start_date`, `end_date`) VALUES
	(16, 'MENINGKATKAN KEWASPADAAN BAGI ASN PEMKOT SURABAYA', '<h3>1. Pengantar Kewaspadaan Dini</h3><p><strong>Apa itu Kewaspadaan Dini?</strong>&nbsp;Kewaspadaan dini adalah serangkaian upaya dan tindakan yang dilakukan untuk mendeteksi potensi ancaman, tantangan, hambatan, dan gangguan secara awal. Tujuannya adalah agar tindakan pencegahan dapat dilakukan sebelum permasalahan menjadi lebih besar dan mengganggu stabilitas keamanan dan ketertiban di masyarakat.</p><p><strong>Mengapa Kewaspadaan Dini Penting?</strong></p><ul><li>Meningkatkan ketangguhan wilayah terhadap ancaman dan konflik</li><li>Memperkuat peran serta masyarakat dan pemerintah daerah</li><li>Mengurangi dampak negatif dari berbagai potensi gangguan keamanan</li><li>Membantu dalam pengambilan keputusan yang cepat dan tepat</li></ul><h3>2. Fungsi dan Tujuan Kewaspadaan Dini</h3><p><strong>Fungsi:</strong></p><ul><li>Pendeteksian dan identifikasi awal potensi ancaman</li><li>Menilai dan menganalisis situasi yang berkembang</li><li>Memberikan peringatan dini kepada pihak terkait</li><li>Melakukan langkah-langkah pencegahan dan mitigasi</li></ul><p><strong>Tujuan:</strong>&nbsp;Memastikan situasi stabil dan aman di wilayah kelurahan serta memperkuat sinergi antara pemerintah dan masyarakat dalam menjaga kestabilan sosial.</p><h3>3. Peran ASN dan Masyarakat dalam Kewaspadaan Dini</h3><ul><li><strong>ASN Pemkot Surabaya:</strong>&nbsp;Membangun koordinasi, mengumpulkan dan menganalisis informasi, serta melakukan tindakan pencegahan.</li><li><strong>Tokoh Masyarakat:</strong>&nbsp;Memberikan informasi yang akurat dan membantu deteksi awal masalah.</li><li><strong>Ketua RT/RW, Tokoh Agama, Pemuda:</strong>&nbsp;Menjadi penghubung informasi dan menjadi perpanjangan tangan dalam penerapan kewaspadaan.</li></ul><h3>4. Langkah-Langkah Kewaspadaan Dini</h3><h4>A. Pengumpulan Informasi (Baket/Informasi)</h4><ul><li>Melakukan wawancara, surveilans, pengamatan langsung</li><li>Mengidentifikasi tanda, gejala, dan fakta yang muncul di masyarakat</li><li>Memilah informasi berdasarkan fakta dan opini</li></ul><h4>B. Pemetaan Wilayah dan Potensi Konflik</h4><ul><li>Mengidentifikasi batas wilayah, objek vital, tempat hiburan, dan lokasi rawan kriminal serta bencana</li><li>Mengetahui jumlah warga, mayoritas pekerjaan, agama, dan konflik yang sedang berlangsung</li></ul><h4>C. Analisis dan Penilaian</h4><ul><li>Melakukan analisis relevansi dan validitas informasi</li><li>Menilai tingkat kerawanan dan potensi konflik dalam wilayah</li></ul><h4>D. Upaya Pencegahan</h4><ul><li>Menyusun langkah-langkah pencegahan berdasarkan hasil analisis</li><li>Melibatkan masyarakat dan tokoh masyarakat dalam pencegahan konflik</li></ul><h3>5. Pemetaan dan Data Informasi</h3><p>Berikut adalah data yang perlu dikumpulkan untuk mendukung kewaspadaan dini:</p><ul><li>Informasi tentang tokoh masyarakat dan kontaknya</li><li>Jumlah kepala keluarga, penduduk, dan karakteristiknya</li><li>Batas wilayah dan objek penting di sekitar</li><li>Informasi tentang konflik yang pernah terjadi dan potensi konflik yang sedang ada</li><li>Kondisi wilayah dan faktor penyebabnya</li></ul><h3>6. Upaya Pencegahan dan Mitigasi Konflik</h3><p>Langkah-langkah yang dapat diambil meliputi:</p><ul><li>Sosialisasi dan komunikasi yang efektif kepada masyarakat</li><li>Meningkatkan pengawasan dan patroli wilayah</li><li>Melibatkan tokoh masyarakat dalam menjaga kondusivitas</li><li>Melakukan kegiatan preventif dan resolusi konflik secara dini</li></ul>', 'https://www.youtube.com/watch?v=sOKH5hRPS2E', 5, 1, '2025-08-21 15:30:19', '2025-12-01 00:33:41', 'thumbnails/KU6LTSXm0BVDcriYYtAAwIJdUGGpnU8py13Ggim0.png', '["materi_images\\/p24eOSWYgu7YWSNkjJYLL0ePmNYBEp5BaNb76dMn.png"]', 'KDW/2024/Surabaya/005', 'Kepala Satuan Polisi Pamong Praja Kota Surabaya, berdasarkan Peraturan Pemerintah Nomor 17 Tahun 2020 tentang Managemen Pegawai Negeri Sipil, dengan ini menyatakan bahwa yang tersebut dibawah ini :', 'Yang diselenggarakan oleh Satuan Polisi Pamong Praja dan Pengembangan Sumber Daya Manusia Kota Surabaya pada tanggal 3 November 2025 yang meliputi 3 Jam Pelajaran dengan Baik.', 'foto_tanda_tangan/p356fpu9UtbJQfupRcmB79ohs0Pgxw5hujAqAFeX.png', '2025-11-03', '2026-02-28');

-- Dumping structure for table elearningsatpol.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table elearningsatpol.migrations: ~15 rows (approximately)
DELETE FROM `migrations`;
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '0001_01_01_000000_create_users_table', 1),
	(2, '0001_01_01_000001_create_cache_table', 1),
	(3, '0001_01_01_000002_create_jobs_table', 1),
	(4, '2025_06_22_112215_create_kategori_regus_table', 1),
	(5, '2025_06_22_112215_create_personels_table', 1),
	(6, '2025_06_22_112216_create_kategori_materis_table', 1),
	(7, '2025_06_22_112216_create_materis_table', 1),
	(8, '2025_06_22_112217_create_personel_materi_table', 1),
	(9, '2025_06_22_112217_create_quizzes_table', 1),
	(10, '2025_08_21_153154_add_unique_id_to_sertifikats_table', 2),
	(11, '2025_08_21_153556_change_number_length_in_sertifikats_table', 3),
	(12, '2025_09_11_031320_add_keterangan_to_kategori_regus_table', 4),
	(13, '2025_09_11_032639_add_keterangan_to_kategori_materis_table', 5),
	(14, '2025_09_12_005741_add_tanggal_to_materis_table', 6),
	(15, '2025_09_12_012250_add_date_range_to_materis_table', 7);

-- Dumping structure for table elearningsatpol.password_reset_tokens
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table elearningsatpol.password_reset_tokens: ~0 rows (approximately)
DELETE FROM `password_reset_tokens`;

-- Dumping structure for table elearningsatpol.pembelajarans
CREATE TABLE IF NOT EXISTS `pembelajarans` (
  `id` int NOT NULL AUTO_INCREMENT,
  `personel_id` int NOT NULL,
  `mingguke` int NOT NULL,
  `catatan` text COLLATE utf8mb4_general_ci NOT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table elearningsatpol.pembelajarans: ~0 rows (approximately)
DELETE FROM `pembelajarans`;
INSERT INTO `pembelajarans` (`id`, `personel_id`, `mingguke`, `catatan`, `created_at`, `updated_at`) VALUES
	(2, 25, 1, 'asdasd', '2025-11-13 02:36:34', '2025-11-13 10:08:18');

-- Dumping structure for table elearningsatpol.personels
CREATE TABLE IF NOT EXISTS `personels` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_kategori_regu` bigint DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `foto` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'default.jpg',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `personels_user_id_foreign` (`user_id`),
  CONSTRAINT `personels_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table elearningsatpol.personels: ~0 rows (approximately)
DELETE FROM `personels`;
INSERT INTO `personels` (`id`, `user_id`, `nama`, `id_kategori_regu`, `tanggal_lahir`, `foto`, `created_at`, `updated_at`) VALUES
	(26, 44, 'Bariq Adyatma', 10, '2003-06-08', 'personel/foto/default.jpg', '2025-11-26 06:37:19', '2025-11-26 06:37:19'),
	(27, 45, 'Jariyah', 10, '1986-05-28', 'personel/foto/default.jpg', '2025-11-27 01:45:04', '2025-11-27 01:45:04'),
	(28, 46, 'EMAS DESCY RAHMAWATI, S.Sos', 10, '1993-12-16', 'personel/foto/default.jpg', '2025-11-27 01:57:10', '2025-11-27 01:57:10'),
	(29, 47, 'LUTFIA MAWARDANI S.I.Kom', 10, '1993-12-18', 'personel/foto/default.jpg', '2025-11-27 01:58:07', '2025-11-27 01:58:07'),
	(30, 48, 'SEPTY NUR DAYANA', 10, '1989-09-22', 'personel/foto/default.jpg', '2025-11-27 01:58:59', '2025-11-27 01:58:59'),
	(31, 49, 'LAILIA ROCHMA', 10, '1994-04-13', 'personel/foto/default.jpg', '2025-11-27 01:59:29', '2025-11-27 01:59:29'),
	(32, 50, 'MAHELLA TIARA', 10, '1996-05-18', 'personel/foto/default.jpg', '2025-11-27 02:00:01', '2025-11-27 02:00:01'),
	(33, 51, 'MELYANA SEVEN JUNI CHRISTINA MANURUNG', 10, '1989-06-07', 'personel/foto/default.jpg', '2025-11-27 02:00:38', '2025-11-27 02:00:38'),
	(34, 52, 'PUTRI AYU NINGRUM', 10, '1995-06-28', 'personel/foto/default.jpg', '2025-11-27 02:01:33', '2025-11-27 02:01:33'),
	(35, 53, 'PRAMITA DWI SAGITA', 10, '1995-06-28', 'personel/foto/default.jpg', '2025-11-27 02:02:08', '2025-11-27 02:02:08'),
	(36, 55, 'MOHAMAD RIKI EFENDI, S.I.K.', 10, '1995-02-23', 'personel/foto/default.jpg', '2025-11-27 02:03:34', '2025-11-27 02:03:34'),
	(37, 56, 'NOVI ARIAYADI, S.I.Kom', 10, '1994-03-28', 'personel/foto/default.jpg', '2025-11-27 02:04:10', '2025-11-27 02:04:10'),
	(38, 57, 'FERI PRAMUDI', 10, '1991-03-25', 'personel/foto/default.jpg', '2025-11-27 02:04:41', '2025-11-27 02:04:41'),
	(39, 58, 'MOH. HISYAM YAHYA', 10, '1995-04-21', 'personel/foto/default.jpg', '2025-11-27 02:05:10', '2025-11-27 02:05:10'),
	(40, 59, 'CHAIRUL BIMA AFRIZAL, S.I.Kom.', 10, '1992-08-24', 'personel/foto/default.jpg', '2025-11-27 02:06:09', '2025-11-27 02:06:09'),
	(41, 60, 'HARI NOFIANTO', 10, '1984-11-28', 'personel/foto/default.jpg', '2025-11-27 02:06:43', '2025-11-27 02:06:43'),
	(42, 61, 'Ari Kurniawan, S.Kom., M.T.', 10, '1973-03-30', 'personel/foto/E33Aj8vbXHvpyeYcllIOI0HtTqWWZXjxyUZ0Wd9n.jpg', '2025-12-09 02:42:12', '2026-01-11 15:56:46'),
	(47, 67, 'Fahrul Adib', 10, '1999-11-11', 'personel/foto/nyYeoXTXV6DrtfVfnAB9ljizwDllm4NIciYa6QuM.jpg', '2026-01-17 03:04:27', '2026-01-17 03:04:27');

-- Dumping structure for table elearningsatpol.personel_materi
CREATE TABLE IF NOT EXISTS `personel_materi` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `personel_id` bigint unsigned NOT NULL,
  `test_id` bigint unsigned NOT NULL,
  `sudah_mengerjakan` tinyint(1) NOT NULL DEFAULT '0',
  `skor` int DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `personel_materi_personel_id_foreign` (`personel_id`),
  KEY `personel_materi_materi_id_foreign` (`test_id`),
  CONSTRAINT `personel_materi_materi_id_foreign` FOREIGN KEY (`test_id`) REFERENCES `tests` (`id`) ON DELETE CASCADE,
  CONSTRAINT `personel_materi_personel_id_foreign` FOREIGN KEY (`personel_id`) REFERENCES `personels` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table elearningsatpol.personel_materi: ~0 rows (approximately)
DELETE FROM `personel_materi`;
INSERT INTO `personel_materi` (`id`, `personel_id`, `test_id`, `sudah_mengerjakan`, `skor`, `created_at`, `updated_at`) VALUES
	(35, 26, 16, 1, 30, '2026-01-12 03:27:57', '2026-01-12 03:27:57');

-- Dumping structure for table elearningsatpol.quizzes
CREATE TABLE IF NOT EXISTS `quizzes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `test_id` bigint unsigned NOT NULL,
  `pertanyaan` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `opsi_a` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `opsi_b` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `opsi_c` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `opsi_d` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bobot` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `jawaban` char(1) COLLATE utf8mb4_unicode_ci NOT NULL,
  `durasi` int NOT NULL DEFAULT '60',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `quizzes_materi_id_foreign` (`test_id`),
  CONSTRAINT `quizzes_materi_id_foreign` FOREIGN KEY (`test_id`) REFERENCES `tests` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table elearningsatpol.quizzes: ~0 rows (approximately)
DELETE FROM `quizzes`;
INSERT INTO `quizzes` (`id`, `test_id`, `pertanyaan`, `opsi_a`, `opsi_b`, `opsi_c`, `opsi_d`, `bobot`, `jawaban`, `durasi`, `created_at`, `updated_at`) VALUES
	(42, 16, 'Apa tujuan utama dari kewaspadaan dini menurut laporan ini?', 'Meningkatkan kegiatan ekonomi daerah', 'Melindungi stabilitas keamanan dan ketertiban di daerah', 'Meningkatkan pembangunan infrastruktur', 'Meningkatkan pendapatan daerah', NULL, 'B', 20, '2025-12-01 00:21:08', '2025-12-01 00:21:08'),
	(43, 16, 'Salah satu fungsi dari kewaspadaan dini adalah:', 'Melakukan proyek pembangunan massal', 'Memberikan peringatan dini terhadap potensi gangguan keamanan', 'Meningkatan pendapatan masyarakat', 'Mengelola administrasi keuangan daerah', NULL, 'B', 20, '2025-12-01 00:21:47', '2025-12-01 00:21:47'),
	(44, 16, 'Dalam proses pengumpulan informasi, apa yang perlu dipisahkan menurut laporan?', 'Data dan laporan keuangan', 'Fakta dan opini', 'Peta dan surveilans', 'Program kerja dan anggaran', NULL, 'B', 20, '2025-12-01 00:22:34', '2025-12-01 00:22:34'),
	(45, 16, 'Siapa yang perlu dihubungi dan dikumpulkan informasinya di tingkat kelurahan?', 'Ketua RT, Ketua RW, tokoh agama dan tokoh pemuda', 'Kepala desa dan warga', 'Pengusaha dan pengelola pasar', 'Polisi dan tentara', NULL, 'A', 20, '2025-12-01 00:23:23', '2025-12-01 00:23:23'),
	(46, 16, 'Menurut laporan ini, salah satu langkah awal dalam alur kewaspadaan dini adalah', 'Melakukan pembangunan fisik', 'Pengawasan ketat terhadap warga', 'Peningkatan keamanan digital', 'Pemetaan lokasi dan kondisi wilayah', NULL, 'D', 20, '2025-12-01 00:24:03', '2025-12-01 00:24:03'),
	(47, 16, 'Upaya-upaya yang dilakukan untuk mengidentifikasi potensi gangguan adalah', 'Sosialisasi ke masyarakat', 'Melakukan operasi militer', 'Pemetaan baket dan pencegahan', 'Memberikan subsidi ekonomi', NULL, 'C', 20, '2025-12-01 00:24:54', '2025-12-01 00:24:54'),
	(48, 16, 'Apa yang termasuk dalam bahan baket/informasi yang harus dikumpulkan?', 'Data keuangan dan pemasaran pasar', 'Data pengeluaran anggaran', 'Data statistik pendidikan', 'Tanda, gejala, fakta, masalah, peristiwa', NULL, 'D', 20, '2025-12-01 00:25:29', '2025-12-01 00:25:29'),
	(49, 16, 'Kapan waktu yang paling tepat untuk melakukan pengamatan dan surveilans dalam pengumpulan baket/informasi?', 'Dalam proses penelitian dan pengamatan rutin', 'Saat ada kegiatan besar', 'Setelah terjadinya kejadian', 'Saat libur nasional', NULL, 'A', 20, '2025-12-01 00:26:01', '2025-12-01 00:26:01'),
	(50, 16, 'Siapa yang bertanggung jawab melakukan analisa dan interpretasi informasi dalam sistem kewaspadaan dini?', 'Pemerintah pusat', 'Aparat keamanan dan pemerintah daerah', 'Masyarakat umum', 'Pelaku usaha', NULL, 'B', 20, '2025-12-01 00:26:46', '2025-12-01 00:26:46'),
	(51, 16, 'Salah satu indikator yang perlu diketahui dalam pemetaan wilayah adalah', 'Jumlah sekolah di daerah', 'Nama-nama pemilik toko', 'Jumlah penduduk dan jumlah kepala keluarga', 'Tingkat inflasi di daerah', NULL, 'C', 20, '2025-12-01 00:27:45', '2025-12-01 00:27:45');

-- Dumping structure for table elearningsatpol.sertifikats
CREATE TABLE IF NOT EXISTS `sertifikats` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `personel_id` bigint unsigned NOT NULL,
  `materi_id` bigint unsigned NOT NULL,
  `number` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `durasi` int DEFAULT NULL,
  `unique_id` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table elearningsatpol.sertifikats: ~6 rows (approximately)
DELETE FROM `sertifikats`;
INSERT INTO `sertifikats` (`id`, `personel_id`, `materi_id`, `number`, `durasi`, `unique_id`, `created_at`, `updated_at`) VALUES
	(1, 1, 5, '33', 4, NULL, '2025-07-14 03:22:16', '2025-07-14 03:22:24'),
	(2, 5, 16, 'halo/adfaf.a123', NULL, '6016', '2025-08-21 15:36:27', '2025-08-21 15:36:27'),
	(3, 10, 16, 'halo/adfaf.a123', NULL, '6740', '2025-08-23 01:30:40', '2025-08-23 01:30:40'),
	(4, 14, 16, 'halo/adfaf.a123', NULL, '6461', '2025-08-24 11:30:47', '2025-08-24 11:30:47'),
	(5, 15, 16, 'halo/adfaf.a123', NULL, '3662', '2025-08-24 17:02:12', '2025-08-24 17:02:12'),
	(6, 26, 16, 'KDW/2024/Surabaya/005', NULL, '8447', '2026-01-12 03:28:18', '2026-01-12 03:28:18');

-- Dumping structure for table elearningsatpol.sessions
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

-- Dumping data for table elearningsatpol.sessions: ~1 rows (approximately)
DELETE FROM `sessions`;
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
	('9RFKqqwJ5MV3pVHnKzE7IQpTjTJWgLXzyPgi8iPL', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/144.0.0.0 Safari/537.36', 'YTozOntzOjY6Il90b2tlbiI7czo0MDoiV3diRE1rcXJnbHF4VXYwRWJEY25uc1IyelV2eTJCbWF3U2ZOUmJJUyI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6Mjc6Imh0dHA6Ly9sb2NhbGhvc3Q6ODAwMC9sb2dpbiI7fXM6NjoiX2ZsYXNoIjthOjI6e3M6Mzoib2xkIjthOjA6e31zOjM6Im5ldyI7YTowOnt9fX0=', 1768644452);

-- Dumping structure for table elearningsatpol.tests
CREATE TABLE IF NOT EXISTS `tests` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama_test` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `materi_id` int NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table elearningsatpol.tests: ~0 rows (approximately)
DELETE FROM `tests`;
INSERT INTO `tests` (`id`, `nama_test`, `materi_id`, `created_at`, `updated_at`) VALUES
	(16, 'Test Pertama', 16, '2025-09-18 00:54:29', '2025-11-26 06:29:32');

-- Dumping structure for table elearningsatpol.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `username` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nip` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '-',
  `img` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '-',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pesonel',
  `otp_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `otp_expired_at` datetime DEFAULT NULL,
  `reset_password_token` text COLLATE utf8mb4_unicode_ci,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Tidak Aktif',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=68 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table elearningsatpol.users: ~21 rows (approximately)
DELETE FROM `users`;
INSERT INTO `users` (`id`, `email`, `username`, `nip`, `img`, `email_verified_at`, `password`, `remember_token`, `role`, `otp_code`, `otp_expired_at`, `reset_password_token`, `status`, `created_at`, `updated_at`) VALUES
	(1, 'heilh6020@gmail.com', 'admin', '143234234', '-', NULL, '$2y$10$lSSsCohPhFIPn8S4yj33aefLBHvIWYBPUiwFzkt3XnR2A9xi/Sxz.', NULL, 'Admin', NULL, NULL, NULL, 'Aktif', '2025-05-23 15:39:49', '2025-12-29 04:26:48'),
	(44, 'bariqadyatma@gmail.com', 'bariq', '-', '-', NULL, '$2y$12$a2B3ziw9Y7tcERR33.M46elO1B3IvgZQh.MtQHzGmTn7LC1bSvMUO', NULL, 'Personel', NULL, NULL, NULL, 'Aktif', '2025-11-26 06:37:19', '2026-01-12 03:24:37'),
	(45, 'jariyah@gmail.com', 'jariyah', '-', '-', NULL, '$2y$12$aEy8UHABh0JwWvNYsT1m3uXM5668QQXjYllfoW0u7qSd2QOnw4IuG', NULL, 'Personel', NULL, NULL, NULL, 'Aktif', '2025-11-27 01:45:04', '2025-11-27 01:45:04'),
	(46, 'emasdescy@gmail.com', 'emasdescy', '-', '-', NULL, '$2y$12$mf0Ey6FA957Q4ihZtDKtiuGx8EM3ctmLNKGO15BvQI7M7cprLwkRq', NULL, 'Personel', NULL, NULL, NULL, 'Aktif', '2025-11-27 01:57:10', '2025-11-27 01:57:10'),
	(47, 'lutfiamawardani@gmail.com', 'lutfiamawardani', '-', '-', NULL, '$2y$12$ntE/MHbDpvPLG3msDB5jA.c.loTk.QKXiGDDW6YvINMvNwzFVlfFW', NULL, 'Personel', NULL, NULL, NULL, 'Aktif', '2025-11-27 01:58:07', '2025-11-27 01:58:07'),
	(48, 'septynur@gmail.com', 'septynur', '-', '-', NULL, '$2y$12$S0BaPN3Wi9WOEDYd8WT6Q.RsOs3ESSP5YchGFSIPrAFuDwA4sCXmO', NULL, 'Personel', NULL, NULL, NULL, 'Aktif', '2025-11-27 01:58:59', '2025-11-27 01:58:59'),
	(49, 'lailia@gmail.com', 'lailia', '-', '-', NULL, '$2y$12$SOlSQWFmcdvBLGaUHsgARO2EfH2lBhJHlS2paAued.lR9THxRVL.y', NULL, 'Personel', NULL, NULL, NULL, 'Aktif', '2025-11-27 01:59:29', '2025-11-27 01:59:29'),
	(50, 'tiara@gmail.com', 'tiara', '-', '-', NULL, '$2y$12$s8/SWMx/Qk7VPnbc94nSiulS7OcSKgj0AQUf5E2sOIIQJzJyqQZQK', NULL, 'Personel', NULL, NULL, NULL, 'Aktif', '2025-11-27 02:00:01', '2025-11-27 02:00:01'),
	(51, 'sevenjuni@gmail.com', 'sevenjuni', '-', '-', NULL, '$2y$12$yx/fQsqE3iSEbeJ0C2f0OOwofqRVSfqR7dBDcU56kEwTAsrPP5saC', NULL, 'Personel', NULL, NULL, NULL, 'Aktif', '2025-11-27 02:00:38', '2025-11-27 02:00:38'),
	(52, 'putriayu@gmail.com', 'putriayu', '-', '-', NULL, '$2y$12$RiT5LiZKBae2blF6St0KvuHE7kOTWDqA2Zro9tKBL2peUzhQXi.UG', NULL, 'Personel', NULL, NULL, NULL, 'Aktif', '2025-11-27 02:01:33', '2025-11-27 02:01:33'),
	(53, 'pramita@gmail.com', 'pramita', '-', '-', NULL, '$2y$12$ZNx4EVp.KfoKvFEFxDD8zOSbSjeSQ1pljnHx/QUl3cn6/dB1xL2Gi', NULL, 'Personel', NULL, NULL, NULL, 'Aktif', '2025-11-27 02:02:08', '2025-11-27 02:02:08'),
	(54, 'husnulfuad@gmail.com', 'HUSNUL FUAD DWI ANTARIKSA, S.Kom', '1', '-', NULL, '$2y$12$0SN8GEP0oTaXbIJjXU.zNOCFQx6ryXHVrqv0SRF3yTqoJ98bz/z4q', NULL, 'Admin', NULL, NULL, NULL, 'Aktif', '2025-11-27 02:02:37', '2025-11-27 02:02:37'),
	(55, 'rikiefendi@gmail.com', 'rikiefendi', '-', '-', NULL, '$2y$12$/pVjQa3pQA83F6iCjC4pN.ogbgYHwj4KuNRYo0n9MkcXk4psKNYHW', NULL, 'Personel', NULL, NULL, NULL, 'Aktif', '2025-11-27 02:03:34', '2025-11-27 02:03:34'),
	(56, 'noviariayadi@gmail.com', 'noviariayadi', '-', '-', NULL, '$2y$12$9IYWTxIZUlGNqx.RPkc1L.Y7X8Q3sGfTdA5pH4jCcP/oNSoUhX6QO', NULL, 'Personel', NULL, NULL, NULL, 'Aktif', '2025-11-27 02:04:10', '2025-11-27 02:04:10'),
	(57, 'feripramudi@gmail.com', 'feripramudi', '-', '-', NULL, '$2y$12$/QG91q5sI0Dbxpg.bQPTweq4iLGw.F0TJV.rslI1FFg5cYfvv0YW6', NULL, 'Personel', NULL, NULL, NULL, 'Aktif', '2025-11-27 02:04:41', '2025-11-27 02:04:41'),
	(58, 'hisyamyahya@gmail.com', 'hisyamyahya', '-', '-', NULL, '$2y$12$E2PsSGMbZQ9t9qD9a/k0.umMSzUd.nT8bTIj3BDEYArJrwv952E5e', NULL, 'Personel', NULL, NULL, NULL, 'Aktif', '2025-11-27 02:05:10', '2025-11-27 02:05:10'),
	(59, 'chairulbima@gmail.com', 'chairulbima', '-', '-', NULL, '$2y$12$17n0eh6dArEOI1OGJX01Tub4oDy8ouuOHm64ulxrlrGT92TtG6P8e', NULL, 'Personel', NULL, NULL, NULL, 'Aktif', '2025-11-27 02:06:09', '2025-11-27 02:06:09'),
	(60, 'harinofianto@gmail.com', 'harinofianto', '-', '-', NULL, '$2y$12$VT8ERiHNbYlVLveKJ3BpiuyR.y0JTSJH/3MZXmQPhRhXb2K59A4a2', NULL, 'Personel', NULL, NULL, NULL, 'Aktif', '2025-11-27 02:06:43', '2025-11-27 02:06:43'),
	(61, 'arikurniawan@unesa.ac.id', 'arikurniawan', '-', '-', NULL, '$2y$12$4U.Nl/BAGDR6usuTUP1D9uyEtwmeE0YxH5iGbSH5EtAsAp5n99Z4e', NULL, 'Personel', NULL, NULL, NULL, 'Aktif', '2025-12-09 02:42:12', '2025-12-09 02:42:12'),
	(66, 'fahruladib09@gmail.com', 'instruktur', '12423123321', '-', NULL, '$2y$12$fjm5YlaJP2LlnzaavW9u9eVmO8dAKLgvfkQRwm/Shw9/4H/vJxkAi', NULL, 'Instruktur', NULL, NULL, NULL, 'Aktif', '2026-01-16 21:20:53', '2026-01-17 03:07:12'),
	(67, 'fahruladib9@gmail.com', 'sudendev', '123412412313', '-', NULL, '$2y$12$UM6fXQj8SwKyuRpU/xpcguaK01u/Y8nki7tIvOzLxqb0zoAxsZZse', NULL, 'Personel', NULL, NULL, NULL, 'Aktif', '2026-01-17 03:04:26', '2026-01-17 03:05:49');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
