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


-- Dumping database structure for e_absensi_siswa
DROP DATABASE IF EXISTS `e_absensi_siswa`;
CREATE DATABASE IF NOT EXISTS `e_absensi_siswa` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `e_absensi_siswa`;

-- Dumping structure for table e_absensi_siswa.absences
DROP TABLE IF EXISTS `absences`;
CREATE TABLE IF NOT EXISTS `absences` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `student_id` bigint unsigned NOT NULL,
  `attendance_time` datetime NOT NULL,
  `checkout_time` datetime DEFAULT NULL,
  `status` enum('Hadir','Terlambat','Sakit','Izin','Alpha') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Hadir',
  `notes` text COLLATE utf8mb4_unicode_ci,
  `latitude` double DEFAULT NULL,
  `longitude` double DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `late_duration` int DEFAULT NULL,
  `reason` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `recorded_by` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_manual_corrected` tinyint(1) NOT NULL DEFAULT '0',
  `corrected_by` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `correction_note` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `absences_student_id_attendance_time_unique` (`student_id`,`attendance_time`),
  CONSTRAINT `absences_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=103 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table e_absensi_siswa.absences: ~66 rows (approximately)
DELETE FROM `absences`;
INSERT INTO `absences` (`id`, `student_id`, `attendance_time`, `checkout_time`, `status`, `notes`, `latitude`, `longitude`, `ip_address`, `late_duration`, `reason`, `recorded_by`, `is_manual_corrected`, `corrected_by`, `correction_note`, `created_at`, `updated_at`) VALUES
	(30, 182, '2026-04-16 17:47:48', NULL, 'Sakit', NULL, NULL, NULL, NULL, NULL, NULL, 'Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-04-16 10:47:48', '2026-04-16 10:47:48'),
	(31, 152, '2026-04-16 18:36:01', NULL, 'Sakit', NULL, NULL, NULL, NULL, NULL, NULL, 'Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-04-16 11:36:01', '2026-04-16 11:36:01'),
	(32, 153, '2026-04-16 18:36:45', NULL, 'Sakit', NULL, NULL, NULL, NULL, NULL, NULL, 'Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-04-16 11:36:45', '2026-04-16 11:36:45'),
	(33, 182, '2026-04-27 19:31:17', '2026-04-27 20:05:21', 'Terlambat', NULL, NULL, NULL, NULL, -91, NULL, 'Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-04-27 12:31:17', '2026-04-27 13:05:22'),
	(34, 182, '2026-04-29 00:23:07', NULL, 'Hadir', NULL, NULL, NULL, NULL, NULL, NULL, 'Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-04-28 17:23:07', '2026-04-28 17:23:07'),
	(35, 163, '2026-04-29 00:23:21', NULL, 'Hadir', NULL, NULL, NULL, NULL, NULL, NULL, 'Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-04-28 17:23:21', '2026-04-28 17:23:21'),
	(36, 169, '2026-04-29 00:23:43', NULL, 'Hadir', NULL, NULL, NULL, NULL, NULL, NULL, 'Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-04-28 17:23:43', '2026-04-28 17:23:43'),
	(37, 175, '2026-04-29 00:23:55', NULL, 'Izin', NULL, NULL, NULL, NULL, NULL, NULL, 'Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-04-28 17:23:55', '2026-04-28 17:23:55'),
	(38, 182, '2026-05-05 13:34:26', NULL, 'Terlambat', NULL, NULL, NULL, NULL, -394, NULL, 'Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-05-05 06:34:27', '2026-05-05 06:34:27'),
	(39, 157, '2026-05-05 13:39:25', NULL, 'Terlambat', NULL, NULL, NULL, NULL, -399, NULL, 'Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-05-05 06:39:25', '2026-05-05 06:39:25'),
	(40, 169, '2026-05-05 13:41:40', NULL, 'Terlambat', NULL, NULL, NULL, NULL, -402, NULL, 'Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-05-05 06:41:40', '2026-05-05 06:41:40'),
	(41, 163, '2026-05-05 13:42:43', NULL, 'Terlambat', NULL, NULL, NULL, NULL, -403, NULL, 'Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-05-05 06:42:43', '2026-05-05 06:42:43'),
	(42, 182, '2026-05-08 17:20:15', NULL, 'Terlambat', NULL, NULL, NULL, NULL, -20, NULL, 'Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-05-08 10:20:15', '2026-05-08 10:20:15'),
	(43, 163, '2026-05-08 17:21:04', NULL, 'Terlambat', NULL, NULL, NULL, NULL, -21, NULL, 'Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-05-08 10:21:04', '2026-05-08 10:21:04'),
	(44, 157, '2026-05-08 17:39:35', NULL, 'Terlambat', NULL, NULL, NULL, NULL, -40, NULL, 'Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-05-08 10:39:35', '2026-05-08 10:39:35'),
	(45, 181, '2026-05-08 17:39:46', NULL, 'Terlambat', NULL, NULL, NULL, NULL, -40, NULL, 'Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-05-08 10:39:46', '2026-05-08 10:39:46'),
	(46, 175, '2026-05-08 17:39:59', NULL, 'Terlambat', NULL, NULL, NULL, NULL, -40, NULL, 'Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-05-08 10:39:59', '2026-05-08 10:39:59'),
	(47, 165, '2026-05-08 18:39:45', NULL, 'Terlambat', NULL, NULL, NULL, NULL, -100, NULL, 'Admin Baru', 0, NULL, NULL, '2026-05-08 11:39:45', '2026-05-08 11:39:45'),
	(48, 158, '2026-05-08 18:43:53', NULL, 'Terlambat', NULL, NULL, NULL, NULL, -104, NULL, 'Admin Baru', 0, NULL, NULL, '2026-05-08 11:43:53', '2026-05-08 11:43:53'),
	(49, 177, '2026-05-08 18:44:04', NULL, 'Terlambat', NULL, NULL, NULL, NULL, -104, NULL, 'Admin Baru', 0, NULL, NULL, '2026-05-08 11:44:04', '2026-05-08 11:44:04'),
	(50, 182, '2026-05-10 16:21:28', NULL, 'Hadir', NULL, NULL, NULL, NULL, NULL, NULL, 'Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-05-10 09:21:28', '2026-05-10 09:21:28'),
	(51, 163, '2026-05-10 16:23:56', NULL, 'Hadir', NULL, NULL, NULL, NULL, NULL, NULL, 'Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-05-10 09:23:56', '2026-05-10 09:23:56'),
	(52, 169, '2026-05-10 16:24:14', NULL, 'Hadir', NULL, NULL, NULL, NULL, NULL, NULL, 'Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-05-10 09:24:14', '2026-05-10 09:24:14'),
	(53, 181, '2026-05-10 16:24:48', NULL, 'Hadir', NULL, NULL, NULL, NULL, NULL, NULL, 'Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-05-10 09:24:48', '2026-05-10 09:24:48'),
	(54, 157, '2026-05-10 16:24:58', NULL, 'Hadir', NULL, NULL, NULL, NULL, NULL, NULL, 'Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-05-10 09:24:58', '2026-05-10 09:24:58'),
	(55, 182, '2026-05-12 18:14:39', '2026-05-12 18:15:27', 'Terlambat', NULL, NULL, NULL, NULL, -15, NULL, 'Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-05-12 11:14:39', '2026-05-12 11:15:27'),
	(56, 182, '2026-04-30 00:00:00', NULL, 'Sakit', NULL, NULL, NULL, NULL, NULL, NULL, 'Wali Kelas: Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-05-13 11:05:58', '2026-05-13 11:05:58'),
	(57, 182, '2026-04-20 00:00:00', NULL, 'Sakit', NULL, NULL, NULL, NULL, NULL, NULL, 'Wali Kelas: Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-05-13 11:06:13', '2026-05-13 11:06:13'),
	(58, 182, '2026-05-14 22:53:28', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-05-14 15:53:28', '2026-05-14 15:53:28'),
	(59, 182, '2026-05-13 00:00:00', NULL, 'Sakit', NULL, NULL, NULL, NULL, NULL, NULL, 'Wali Kelas: Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-05-14 16:19:22', '2026-05-14 16:19:22'),
	(60, 157, '2026-05-14 23:22:43', NULL, 'Izin', NULL, NULL, NULL, NULL, NULL, NULL, 'Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-05-14 16:22:43', '2026-05-14 16:22:43'),
	(61, 163, '2026-05-15 15:16:10', NULL, 'Sakit', NULL, NULL, NULL, NULL, NULL, NULL, 'Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-05-15 08:16:10', '2026-05-15 08:16:10'),
	(62, 182, '2026-05-17 16:41:45', '2026-05-17 16:45:28', 'Hadir', NULL, NULL, NULL, NULL, NULL, NULL, 'Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-05-17 09:41:45', '2026-05-17 09:45:28'),
	(63, 157, '2026-05-17 16:45:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-17 10:26:22', '2026-05-17 10:26:22'),
	(64, 163, '2026-05-17 16:45:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-17 10:26:22', '2026-05-17 10:26:22'),
	(65, 169, '2026-05-17 16:45:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-17 10:26:22', '2026-05-17 10:26:22'),
	(66, 175, '2026-05-17 16:45:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-17 10:26:22', '2026-05-17 10:26:22'),
	(67, 181, '2026-05-17 16:45:00', NULL, 'Sakit', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-17 10:26:22', '2026-05-17 14:47:45'),
	(68, 182, '2026-05-17 00:00:00', NULL, 'Sakit', NULL, NULL, NULL, NULL, NULL, NULL, 'Wali Kelas: Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-05-17 13:54:42', '2026-05-17 13:54:42'),
	(69, 163, '2026-05-17 00:00:00', NULL, 'Izin', NULL, NULL, NULL, NULL, NULL, NULL, 'Wali Kelas: Ganjaran Omar Budiman S.Sos', 0, NULL, NULL, '2026-05-17 13:54:53', '2026-05-17 13:54:53'),
	(70, 152, '2026-05-17 18:00:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-17 15:29:29', '2026-05-17 15:29:29'),
	(71, 158, '2026-05-17 18:00:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-17 15:29:29', '2026-05-17 15:29:29'),
	(72, 164, '2026-05-17 18:00:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-17 15:29:29', '2026-05-17 15:29:29'),
	(73, 170, '2026-05-17 18:00:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-17 15:29:29', '2026-05-17 15:29:29'),
	(74, 176, '2026-05-17 18:00:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-17 15:29:29', '2026-05-17 15:29:29'),
	(75, 153, '2026-05-17 18:00:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-17 15:29:29', '2026-05-17 15:29:29'),
	(76, 159, '2026-05-17 18:00:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-17 15:29:29', '2026-05-17 15:29:29'),
	(77, 165, '2026-05-17 18:00:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-17 15:29:29', '2026-05-17 15:29:29'),
	(78, 171, '2026-05-17 18:00:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-17 15:29:29', '2026-05-17 15:29:29'),
	(79, 177, '2026-05-17 18:00:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-17 15:29:29', '2026-05-17 15:29:29'),
	(80, 154, '2026-05-17 18:00:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-17 15:29:29', '2026-05-17 15:29:29'),
	(81, 160, '2026-05-17 18:00:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-17 15:29:29', '2026-05-17 15:29:29'),
	(82, 166, '2026-05-17 18:00:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-17 15:29:29', '2026-05-17 15:29:29'),
	(83, 172, '2026-05-17 18:00:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-17 15:29:29', '2026-05-17 15:29:29'),
	(84, 178, '2026-05-17 18:00:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-17 15:29:29', '2026-05-17 15:29:29'),
	(85, 155, '2026-05-17 18:00:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-17 15:29:29', '2026-05-17 15:29:29'),
	(86, 161, '2026-05-17 18:00:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-17 15:29:29', '2026-05-17 15:29:29'),
	(87, 167, '2026-05-17 18:00:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-17 15:29:29', '2026-05-17 15:29:29'),
	(88, 173, '2026-05-17 18:00:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-17 15:29:29', '2026-05-17 15:29:29'),
	(89, 179, '2026-05-17 18:00:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-17 15:29:29', '2026-05-17 15:29:29'),
	(90, 156, '2026-05-17 18:00:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-17 15:29:29', '2026-05-17 15:29:29'),
	(91, 162, '2026-05-17 18:00:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-17 15:29:29', '2026-05-17 15:29:29'),
	(92, 168, '2026-05-17 18:00:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-17 15:29:29', '2026-05-17 15:29:29'),
	(93, 174, '2026-05-17 18:00:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-17 15:29:29', '2026-05-17 15:29:29'),
	(94, 180, '2026-05-17 18:00:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-17 15:29:29', '2026-05-17 15:29:29'),
	(96, 181, '2026-05-18 02:08:37', NULL, 'Hadir', NULL, NULL, NULL, NULL, NULL, NULL, 'Ganjaran Omar Budiman S.Sos', 1, 'Ganjaran Omar Budiman S.Sos', 'ada anaknya di sekolah', '2026-05-17 19:08:37', '2026-05-17 19:09:06'),
	(97, 163, '2026-05-18 02:10:27', NULL, 'Hadir', NULL, NULL, NULL, NULL, NULL, NULL, 'Ganjaran Omar Budiman S.Sos', 1, 'Ganjaran Omar Budiman S.Sos', 'hadir', '2026-05-17 19:10:27', '2026-05-18 08:09:51'),
	(99, 182, '2026-05-18 15:34:54', NULL, 'Izin', 'ada di sekolah', NULL, NULL, NULL, NULL, 'izin', 'Ganjaran Omar Budiman S.Sos', 1, 'Ganjaran Omar Budiman S.Sos', 'izin pulang cepet', '2026-05-18 08:34:54', '2026-05-18 08:35:18'),
	(100, 157, '2026-05-18 16:45:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-18 12:06:12', '2026-05-18 12:06:12'),
	(101, 169, '2026-05-18 16:45:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-18 12:06:12', '2026-05-18 12:06:12'),
	(102, 175, '2026-05-18 16:45:00', NULL, 'Alpha', NULL, NULL, NULL, NULL, NULL, NULL, 'System Auto', 0, NULL, NULL, '2026-05-18 12:06:12', '2026-05-18 12:06:12');

-- Dumping structure for table e_absensi_siswa.announcements
DROP TABLE IF EXISTS `announcements`;
CREATE TABLE IF NOT EXISTS `announcements` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `target_type` enum('all','class') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'all',
  `target_id` bigint unsigned DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `announcements_target_id_foreign` (`target_id`),
  CONSTRAINT `announcements_target_id_foreign` FOREIGN KEY (`target_id`) REFERENCES `classes` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table e_absensi_siswa.announcements: ~0 rows (approximately)
DELETE FROM `announcements`;
INSERT INTO `announcements` (`id`, `title`, `content`, `target_type`, `target_id`, `is_active`, `created_at`, `updated_at`) VALUES
	(1, 'PEMBAGIAN RAPORT SEMESTER GENAP', '<p>Yth. Bapak/Ibu Orang Tua/Wali Murid,</p><p>Sehubungan dengan berakhirnya kegiatan belajar mengajar untuk semester ini, kami mengundang Bapak/Ibu untuk hadir dalam kegiatan pembagian Laporan Hasil Belajar (Rapor) siswa yang akan dilaksanakan pada:</p><p>&nbsp;</p><p><strong>Hari/Tanggal:</strong> Jumat, 1 Mei 2026</p><p><strong>Waktu:</strong> [Masukkan Waktu, misal: 08.00 WIB - Selesai]</p><p><strong>Tempat:</strong> [Masukkan Lokasi, misal: Ruang Kelas masing-masing]</p><p>Kehadiran Bapak/Ibu sangat berarti bagi perkembangan pendidikan putra-putri kita. Terima kasih atas perhatian dan kerja samanya.</p><p>&nbsp;</p><p>&nbsp;</p><p>Hormat kami,</p><p><strong>Manajemen Sekolah</strong></p>', 'all', NULL, 1, '2026-04-27 12:44:47', '2026-04-27 12:44:47');

-- Dumping structure for table e_absensi_siswa.cache
DROP TABLE IF EXISTS `cache`;
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table e_absensi_siswa.cache: ~1 rows (approximately)
DELETE FROM `cache`;
INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
	('laravel-cache-max_absensi_settings_full', 'O:29:"Illuminate\\Support\\Collection":2:{s:8:"\0*\0items";a:1:{s:21:"attendance_start_time";s:5:"16:40";}s:28:"\0*\0escapeWhenCastingToString";b:0;}', 1779109556);

-- Dumping structure for table e_absensi_siswa.cache_locks
DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table e_absensi_siswa.cache_locks: ~0 rows (approximately)
DELETE FROM `cache_locks`;

-- Dumping structure for table e_absensi_siswa.classes
DROP TABLE IF EXISTS `classes`;
CREATE TABLE IF NOT EXISTS `classes` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `grade` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `major` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `dismissal_time` time DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `classes_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table e_absensi_siswa.classes: ~7 rows (approximately)
DELETE FROM `classes`;
INSERT INTO `classes` (`id`, `name`, `grade`, `major`, `description`, `status`, `created_at`, `updated_at`, `dismissal_time`) VALUES
	(1, '1B', '1', 'UMUM', 'Kelas terbaik', 'active', '2026-04-15 09:23:24', '2026-05-17 09:39:39', '16:45:00'),
	(2, '7B', '7', 'UMUM', NULL, 'active', '2026-04-15 09:23:24', '2026-04-15 09:23:24', NULL),
	(3, '8A', '8', 'UMUM', NULL, 'active', '2026-04-15 09:23:24', '2026-04-15 09:23:24', NULL),
	(4, '8B', '8', 'UMUM', NULL, 'active', '2026-04-15 09:23:24', '2026-04-15 09:23:24', NULL),
	(5, '9A', '9', 'UMUM', NULL, 'active', '2026-04-15 09:23:24', '2026-04-15 09:23:24', NULL),
	(6, '9B', '9', 'UMUM', NULL, 'active', '2026-04-15 09:23:24', '2026-04-15 09:23:24', NULL),
	(7, '1A', '1', 'UMUM', NULL, 'active', '2026-04-16 17:26:39', '2026-05-16 17:18:37', '10:00:00');

-- Dumping structure for table e_absensi_siswa.failed_jobs
DROP TABLE IF EXISTS `failed_jobs`;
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

-- Dumping data for table e_absensi_siswa.failed_jobs: ~0 rows (approximately)
DELETE FROM `failed_jobs`;

-- Dumping structure for table e_absensi_siswa.holidays
DROP TABLE IF EXISTS `holidays`;
CREATE TABLE IF NOT EXISTS `holidays` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `date` date NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `holidays_date_unique` (`date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table e_absensi_siswa.holidays: ~0 rows (approximately)
DELETE FROM `holidays`;

-- Dumping structure for table e_absensi_siswa.homeroom_teachers
DROP TABLE IF EXISTS `homeroom_teachers`;
CREATE TABLE IF NOT EXISTS `homeroom_teachers` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `class_id` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `homeroom_teachers_user_id_class_id_unique` (`user_id`,`class_id`),
  UNIQUE KEY `homeroom_teachers_class_id_unique` (`class_id`),
  CONSTRAINT `homeroom_teachers_class_id_foreign` FOREIGN KEY (`class_id`) REFERENCES `classes` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `homeroom_teachers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table e_absensi_siswa.homeroom_teachers: ~6 rows (approximately)
DELETE FROM `homeroom_teachers`;
INSERT INTO `homeroom_teachers` (`id`, `user_id`, `class_id`, `created_at`, `updated_at`) VALUES
	(1, 9, 1, '2026-04-15 09:23:27', '2026-04-15 09:23:27'),
	(2, 10, 2, '2026-04-15 09:23:29', '2026-04-15 09:23:29'),
	(3, 11, 3, '2026-04-15 09:23:32', '2026-04-15 09:23:32'),
	(4, 12, 4, '2026-04-15 09:23:34', '2026-04-15 09:23:34'),
	(5, 13, 5, '2026-04-15 09:23:36', '2026-04-15 09:23:36'),
	(6, 14, 6, '2026-04-15 09:23:38', '2026-04-15 09:23:38');

-- Dumping structure for table e_absensi_siswa.izin_requests
DROP TABLE IF EXISTS `izin_requests`;
CREATE TABLE IF NOT EXISTS `izin_requests` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `student_id` bigint unsigned NOT NULL,
  `request_date` date NOT NULL,
  `type` enum('Sakit','Izin') COLLATE utf8mb4_unicode_ci NOT NULL,
  `reason` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `attachment_path` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('Pending','Approved','Rejected') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pending',
  `approved_by` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `student_date_unique` (`student_id`,`request_date`),
  KEY `izin_requests_approved_by_foreign` (`approved_by`),
  CONSTRAINT `izin_requests_approved_by_foreign` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`),
  CONSTRAINT `izin_requests_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table e_absensi_siswa.izin_requests: ~7 rows (approximately)
DELETE FROM `izin_requests`;
INSERT INTO `izin_requests` (`id`, `student_id`, `request_date`, `type`, `reason`, `attachment_path`, `status`, `approved_by`, `created_at`, `updated_at`) VALUES
	(3, 152, '2026-04-16', 'Sakit', 'sakit', 'attachments/izin/SjEjSCROIKGFmdPhoLXEq6k3XECfS0prvDgrjDyK.png', 'Pending', NULL, '2026-04-15 20:26:04', '2026-04-15 20:26:04'),
	(4, 182, '2026-04-20', 'Sakit', 'sakit', NULL, 'Approved', 9, '2026-04-20 11:45:51', '2026-05-13 11:06:13'),
	(5, 173, '2026-04-30', 'Izin', 'acara keluarga', 'attachments/izin/g10cg9xFM95awTCM9mhuArIfq7pfH8n2o7JT7sRm.jpg', 'Pending', NULL, '2026-04-30 16:37:45', '2026-04-30 16:37:45'),
	(6, 182, '2026-04-30', 'Sakit', 'sakit', 'attachments/izin/GHsKKnKa0tlxaqRV9sCrxdYC9Z6zGxlPnFwtDyZh.jpg', 'Approved', 9, '2026-04-30 16:38:45', '2026-05-13 11:05:58'),
	(7, 182, '2026-05-13', 'Sakit', 'sakit', 'attachments/izin/Ft7aThKXdoiUnQXLdIEGBBv3BQhs6g8LF6QzA6Y2.jpg', 'Approved', 9, '2026-05-13 11:10:40', '2026-05-14 16:19:22'),
	(8, 182, '2026-05-17', 'Sakit', 'sakit', NULL, 'Approved', 9, '2026-05-17 13:51:08', '2026-05-17 13:54:42'),
	(9, 163, '2026-05-17', 'Izin', 'acara keluarga', NULL, 'Approved', 9, '2026-05-17 13:51:40', '2026-05-17 13:54:52');

-- Dumping structure for table e_absensi_siswa.jobs
DROP TABLE IF EXISTS `jobs`;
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

-- Dumping data for table e_absensi_siswa.jobs: ~0 rows (approximately)
DELETE FROM `jobs`;

-- Dumping structure for table e_absensi_siswa.job_batches
DROP TABLE IF EXISTS `job_batches`;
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

-- Dumping data for table e_absensi_siswa.job_batches: ~0 rows (approximately)
DELETE FROM `job_batches`;

-- Dumping structure for table e_absensi_siswa.migrations
DROP TABLE IF EXISTS `migrations`;
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table e_absensi_siswa.migrations: ~23 rows (approximately)
DELETE FROM `migrations`;
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '0001_01_01_000000_create_users_table', 1),
	(2, '0001_01_01_000001_create_cache_table', 1),
	(3, '0001_01_01_000002_create_jobs_table', 1),
	(4, '2025_11_02_125622_add_role_to_users_table', 1),
	(5, '2025_11_02_140334_create_personal_access_tokens_table', 1),
	(6, '2025_11_02_144311_create_class_models_table', 1),
	(7, '2025_11_02_145023_create_students_table', 1),
	(8, '2025_11_03_005701_create_homeroom_teachers_table', 1),
	(9, '2025_11_03_010534_create_parent_models_table', 1),
	(10, '2025_11_03_010749_create_parent_student_table', 1),
	(11, '2025_11_03_021930_create_absences_table', 1),
	(12, '2025_11_03_021954_create_settings_table', 1),
	(13, '2025_11_03_110810_add_status_to_classes_table', 1),
	(14, '2025_11_03_115348_add_status_to_students_table', 1),
	(15, '2025_11_03_235337_add_checkout_time_to_absences_table', 1),
	(16, '2025_11_04_030820_add_photo_to_students_table', 1),
	(17, '2025_11_04_044407_add_address_to_students_table', 1),
	(18, '2025_11_04_104306_add_email_to_students_table', 1),
	(19, '2025_11_04_105051_add_major_and_desc_to_classes_table', 1),
	(20, '2025_11_08_111315_add_birth_fields_to_students_table', 1),
	(21, '2025_11_08_152427_add_is_approved_to_users_table', 1),
	(22, '2025_11_11_094522_change_late_duration_to_integer_in_absences_table', 1),
	(23, '2025_11_11_101502_add_attendance_end_time_to_settings_table', 1),
	(24, '2025_11_11_141055_add_audit_fields_to_absences_table', 1),
	(25, '2025_11_11_153717_create_izin_requests_table', 1),
	(26, '2025_11_12_211635_make_class_id_nullable_on_homeroom_teachers_table', 1),
	(27, '2025_12_10_202521_create_announcements_table', 1),
	(28, '2025_12_10_211845_create_subjects_table', 1),
	(29, '2025_12_10_211850_create_schedules_table', 1),
	(30, '2025_12_11_130332_make_phone_number_nullable_in_parents_table', 1),
	(31, '2025_12_11_130631_fix_parents_nullable_sql', 1),
	(32, '2026_01_30_214210_add_geo_and_ip_to_absences_table', 2),
	(33, '2026_01_31_194651_add_teacher_id_to_schedules_table', 2),
	(34, '2026_01_31_194657_create_teaching_journals_table', 2),
	(35, '2026_01_31_194701_create_subject_attendances_table', 2),
	(36, '2026_01_31_201712_modify_role_enum_in_users_table', 2),
	(37, '2026_02_01_130811_modify_role_column_in_users_table', 2),
	(38, '2026_02_03_222913_add_is_demo_to_users_table', 2),
	(39, '2026_02_03_230000_add_is_demo_to_users_table', 2),
	(40, '2026_02_10_213810_create_teacher_attendances_table', 2),
	(41, '2026_02_10_221000_seed_school_location_settings', 2),
	(42, '2026_02_11_170756_add_nip_to_users_table', 2),
	(43, '2026_04_15_154009_add_photo_to_users_table', 3),
	(44, '2026_04_15_193731_fix_status_enum_alpha_in_absences_table', 3),
	(45, '2026_05_12_170851_add_dismissal_time_to_classes_table', 4),
	(46, '2026_05_17_225433_create_holidays_table', 5),
	(47, '2026_05_18_152505_add_notes_to_absences_table', 6);

-- Dumping structure for table e_absensi_siswa.parents
DROP TABLE IF EXISTS `parents`;
CREATE TABLE IF NOT EXISTS `parents` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `relation_status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `parents_phone_number_unique` (`phone_number`),
  KEY `parents_user_id_foreign` (`user_id`),
  CONSTRAINT `parents_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=56 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table e_absensi_siswa.parents: ~3 rows (approximately)
DELETE FROM `parents`;
INSERT INTO `parents` (`id`, `user_id`, `name`, `relation_status`, `phone_number`, `created_at`, `updated_at`) VALUES
	(52, 74, 'parent1', 'Ayah', '6285697760499', '2026-04-15 19:43:59', '2026-04-15 19:43:59'),
	(53, 75, 'parent2', 'Ayah', '628561182801', '2026-04-15 19:44:45', '2026-04-15 20:15:02'),
	(54, 76, 'Daryana', 'Ayah', '085211982776', '2026-04-16 10:40:55', '2026-04-16 13:25:17'),
	(55, 78, 'D.NUFUS', NULL, NULL, '2026-05-13 17:37:45', '2026-05-13 17:37:45');

-- Dumping structure for table e_absensi_siswa.parent_student
DROP TABLE IF EXISTS `parent_student`;
CREATE TABLE IF NOT EXISTS `parent_student` (
  `parent_id` bigint unsigned NOT NULL,
  `student_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`parent_id`,`student_id`),
  KEY `parent_student_student_id_foreign` (`student_id`),
  CONSTRAINT `parent_student_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `parents` (`id`) ON DELETE CASCADE,
  CONSTRAINT `parent_student_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table e_absensi_siswa.parent_student: ~6 rows (approximately)
DELETE FROM `parent_student`;
INSERT INTO `parent_student` (`parent_id`, `student_id`) VALUES
	(52, 152),
	(53, 153),
	(54, 163),
	(54, 171),
	(54, 173),
	(54, 182);

-- Dumping structure for table e_absensi_siswa.password_reset_tokens
DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table e_absensi_siswa.password_reset_tokens: ~0 rows (approximately)
DELETE FROM `password_reset_tokens`;
INSERT INTO `password_reset_tokens` (`email`, `token`, `created_at`) VALUES
	('admin@gmail.com', '$2y$12$Ii.Jfykx9mbmYjQXve.yW.4vz3JdaJUxOoZm.Z9lbVX586hk2SfHC', '2026-05-13 17:27:58');

-- Dumping structure for table e_absensi_siswa.personal_access_tokens
DROP TABLE IF EXISTS `personal_access_tokens`;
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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table e_absensi_siswa.personal_access_tokens: ~0 rows (approximately)
DELETE FROM `personal_access_tokens`;

-- Dumping structure for table e_absensi_siswa.schedules
DROP TABLE IF EXISTS `schedules`;
CREATE TABLE IF NOT EXISTS `schedules` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `class_id` bigint unsigned NOT NULL,
  `subject_id` bigint unsigned NOT NULL,
  `day` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `teacher_id` bigint unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `schedules_class_id_foreign` (`class_id`),
  KEY `schedules_subject_id_foreign` (`subject_id`),
  KEY `schedules_teacher_id_foreign` (`teacher_id`),
  CONSTRAINT `schedules_class_id_foreign` FOREIGN KEY (`class_id`) REFERENCES `classes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `schedules_subject_id_foreign` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON DELETE CASCADE,
  CONSTRAINT `schedules_teacher_id_foreign` FOREIGN KEY (`teacher_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table e_absensi_siswa.schedules: ~2 rows (approximately)
DELETE FROM `schedules`;
INSERT INTO `schedules` (`id`, `class_id`, `subject_id`, `day`, `start_time`, `end_time`, `created_at`, `updated_at`, `teacher_id`) VALUES
	(1, 1, 2, 'Senin', '08:00:00', '12:00:00', '2026-04-14 15:28:36', '2026-04-14 15:28:36', NULL),
	(2, 1, 1, 'Senin', '12:00:00', '13:00:00', '2026-04-14 15:29:30', '2026-04-14 15:29:30', NULL),
	(3, 1, 3, 'Kamis', '08:00:00', '10:00:00', '2026-04-15 20:20:28', '2026-04-15 20:20:28', 72);

-- Dumping structure for table e_absensi_siswa.sessions
DROP TABLE IF EXISTS `sessions`;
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

-- Dumping data for table e_absensi_siswa.sessions: ~0 rows (approximately)
DELETE FROM `sessions`;

-- Dumping structure for table e_absensi_siswa.settings
DROP TABLE IF EXISTS `settings`;
CREATE TABLE IF NOT EXISTS `settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `settings_key_unique` (`key`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table e_absensi_siswa.settings: ~22 rows (approximately)
DELETE FROM `settings`;
INSERT INTO `settings` (`id`, `key`, `value`, `description`, `created_at`, `updated_at`) VALUES
	(1, 'school_name', 'E-ABSENSI SISWA', NULL, '2026-04-15 09:25:31', '2026-05-16 16:07:44'),
	(2, 'attendance_start_time', '16:40', NULL, '2026-04-15 09:25:31', '2026-05-17 09:37:47'),
	(3, 'late_tolerance_minutes', '5', NULL, '2026-04-15 09:25:31', '2026-04-27 16:07:43'),
	(4, 'attendance_end_time', '18:00', NULL, '2026-04-15 09:25:31', '2026-05-17 09:37:47'),
	(5, 'wa_api_endpoint', 'https://api.fonnte.com/send', NULL, '2026-04-15 09:25:31', '2026-04-15 10:18:50'),
	(6, 'wa_api_key', 'GjXvpZ6RzsYXywixspND', NULL, '2026-04-15 09:25:31', '2026-04-15 14:29:33'),
	(7, 'school_logo', 'logo/ElqNKdTxM14yP22AS1ZvtIrq6l8bkYu0zKtd6sS8.png', NULL, '2026-04-15 09:25:31', '2026-05-13 14:58:54'),
	(8, 'app_version', 'v1.0.0', NULL, '2026-04-15 10:18:50', '2026-04-15 10:18:50'),
	(9, 'school_address', 'Jl. raya dadap cengin RT 001/003', NULL, '2026-04-15 10:18:50', '2026-04-15 18:12:51'),
	(10, 'attendance_teacher_enter_start', '06:00', NULL, '2026-04-15 10:18:50', '2026-04-15 10:18:50'),
	(11, 'attendance_teacher_late_limit', '07:15', NULL, '2026-04-15 10:18:50', '2026-04-15 10:18:50'),
	(12, 'attendance_teacher_exit_start', '14:00', NULL, '2026-04-15 10:18:50', '2026-04-15 10:18:50'),
	(13, 'school_latitude', '', NULL, '2026-04-15 10:18:50', '2026-04-15 10:18:50'),
	(14, 'school_longitude', '', NULL, '2026-04-15 10:18:50', '2026-04-15 10:18:50'),
	(15, 'school_radius', '100', NULL, '2026-04-15 10:18:50', '2026-04-15 10:18:50'),
	(16, 'school_email', 'nurulamin@gmail.com', NULL, '2026-04-15 10:18:50', '2026-05-12 13:30:50'),
	(17, 'school_phone', '085697760499', NULL, '2026-04-15 10:18:50', '2026-05-12 13:30:50'),
	(18, 'social_facebook', 'https://facebook.com/minurulamin', NULL, '2026-04-15 10:18:50', '2026-05-12 13:30:50'),
	(19, 'social_instagram', 'https://instagram.com/mi_nurulamin', NULL, '2026-04-15 10:18:50', '2026-05-12 13:30:50'),
	(20, 'enable_location_check', 'false', NULL, '2026-04-15 10:18:50', '2026-04-15 10:18:50'),
	(21, 'enable_ip_check', 'false', NULL, '2026-04-15 10:18:50', '2026-04-15 10:18:50'),
	(22, 'allowed_ip_addresses', '', NULL, '2026-04-15 10:18:50', '2026-04-15 10:18:50');

-- Dumping structure for table e_absensi_siswa.students
DROP TABLE IF EXISTS `students`;
CREATE TABLE IF NOT EXISTS `students` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nisn` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nis` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gender` enum('Laki-laki','Perempuan') COLLATE utf8mb4_unicode_ci NOT NULL,
  `class_id` bigint unsigned NOT NULL,
  `photo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'default_avatar.png',
  `barcode_data` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone_number` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `birth_place` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `birth_date` date DEFAULT NULL,
  `status` enum('active','inactive') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `students_nisn_unique` (`nisn`),
  UNIQUE KEY `students_barcode_data_unique` (`barcode_data`),
  UNIQUE KEY `students_nis_unique` (`nis`),
  UNIQUE KEY `students_email_unique` (`email`),
  KEY `students_class_id_foreign` (`class_id`),
  CONSTRAINT `students_class_id_foreign` FOREIGN KEY (`class_id`) REFERENCES `classes` (`id`) ON DELETE RESTRICT
) ENGINE=InnoDB AUTO_INCREMENT=183 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table e_absensi_siswa.students: ~30 rows (approximately)
DELETE FROM `students`;
INSERT INTO `students` (`id`, `nisn`, `nis`, `name`, `email`, `gender`, `class_id`, `photo`, `barcode_data`, `phone_number`, `address`, `birth_place`, `birth_date`, `status`, `created_at`, `updated_at`) VALUES
	(152, '1234567801', '123401', 'Siswa 1', 'siswa1@gmail.com', 'Perempuan', 2, 'default_avatar.png', '006b56ad-baad-41d9-aafe-2b3d78df74aa', NULL, NULL, 'Jakarta', '2023-08-17', 'active', '2026-04-15 18:52:38', '2026-04-16 17:07:44'),
	(153, '1234567802', '123402', 'Siswa 2', 'siswa2@gmail.com', 'Laki-laki', 3, 'default_avatar.png', '3fe83729-4d54-466d-af0c-fedf2b88dbdf', NULL, NULL, 'Jakarta', '2023-08-18', 'active', '2026-04-15 18:52:38', '2026-04-16 17:07:44'),
	(154, '1234567803', '123403', 'Siswa 3', 'siswa3@gmail.com', 'Perempuan', 4, 'default_avatar.png', 'fec3de12-0ea0-4782-99d7-f6587b151dfe', NULL, NULL, 'Jakarta', '2023-08-19', 'active', '2026-04-15 18:52:38', '2026-04-15 18:52:38'),
	(155, '1234567804', '123404', 'Siswa 4', 'siswa4@gmail.com', 'Laki-laki', 5, 'default_avatar.png', '11cd71bc-463c-4ea3-9dd2-7fe566c217ea', NULL, NULL, 'Jakarta', '2023-08-20', 'active', '2026-04-15 18:52:38', '2026-04-15 18:52:38'),
	(156, '1234567805', '123405', 'Siswa 5', 'siswa5@gmail.com', 'Perempuan', 6, 'default_avatar.png', 'de888bdb-de9a-41f8-bc8b-6c347a2c7b5f', NULL, NULL, 'Jakarta', '2023-08-21', 'active', '2026-04-15 18:52:38', '2026-04-15 18:52:38'),
	(157, '1234567806', '123406', 'Siswa 6', 'siswa6@gmail.com', 'Laki-laki', 1, 'default_avatar.png', 'e21abcf3-0345-48b4-9d82-a6a96a12e22e', NULL, NULL, 'Jakarta', '2023-08-22', 'active', '2026-04-15 18:52:38', '2026-04-15 18:52:38'),
	(158, '1234567807', '123407', 'Siswa 7', 'siswa7@gmail.com', 'Perempuan', 2, 'default_avatar.png', 'c96a4e65-1ddd-4f77-b209-f27022a72f63', NULL, NULL, 'Jakarta', '2023-08-23', 'active', '2026-04-15 18:52:38', '2026-04-15 18:52:38'),
	(159, '1234567808', '123408', 'Siswa 8', 'siswa8@gmail.com', 'Laki-laki', 3, 'default_avatar.png', '3d6f0d76-46a5-4aa3-bdd7-b3cbdf9c8018', NULL, NULL, 'Jakarta', '2023-08-24', 'active', '2026-04-15 18:52:38', '2026-04-15 18:52:38'),
	(160, '1234567809', '123409', 'Siswa 9', 'siswa9@gmail.com', 'Perempuan', 4, 'default_avatar.png', 'a297f803-e7a2-4cf1-8549-da467c6f609f', NULL, NULL, 'Jakarta', '2023-08-25', 'active', '2026-04-15 18:52:38', '2026-04-15 18:52:38'),
	(161, '1234567810', '123410', 'Siswa 10', 'siswa10@gmail.com', 'Laki-laki', 5, 'default_avatar.png', '734f5ac0-3550-45ca-aaf5-f37e321570e1', NULL, NULL, 'Jakarta', '2023-08-26', 'active', '2026-04-15 18:52:38', '2026-04-15 18:52:38'),
	(162, '1234567811', '123411', 'Siswa 11', 'siswa11@gmail.com', 'Perempuan', 6, 'default_avatar.png', '33eafb40-d34b-4f51-8dd8-321f3082c644', NULL, NULL, 'Jakarta', '2023-08-27', 'active', '2026-04-15 18:52:38', '2026-04-15 18:52:38'),
	(163, '1234567812', '123412', 'Siswa 12', 'siswa12@gmail.com', 'Laki-laki', 1, 'photos/students/BQguiCJtF4YfBua7Uz7rntdoZWpshqzXpXtqgcHp.png', 'bee60fca-9220-482b-b4a8-2146846f6245', NULL, NULL, 'Jakarta', '2023-08-28', 'active', '2026-04-15 18:52:38', '2026-04-15 19:00:56'),
	(164, '1234567813', '123413', 'Siswa 13', 'siswa13@gmail.com', 'Perempuan', 2, 'default_avatar.png', '0b700ba7-c0eb-4a73-916b-88536ef1c9af', NULL, NULL, 'Jakarta', '2023-08-29', 'active', '2026-04-15 18:52:38', '2026-04-15 18:52:38'),
	(165, '1234567814', '123414', 'Siswa 14', 'siswa14@gmail.com', 'Laki-laki', 3, 'default_avatar.png', '31811cc9-0d33-4c8e-8a0c-3b47e5135a3c', NULL, NULL, 'Jakarta', '2023-08-30', 'active', '2026-04-15 18:52:38', '2026-04-15 18:52:38'),
	(166, '1234567815', '123415', 'Siswa 15', 'siswa15@gmail.com', 'Perempuan', 4, 'default_avatar.png', 'ad30572e-117d-43fc-a5a5-9f609b99561c', NULL, NULL, 'Jakarta', '2023-08-31', 'active', '2026-04-15 18:52:38', '2026-04-15 18:52:38'),
	(167, '1234567816', '123416', 'Siswa 16', 'siswa16@gmail.com', 'Laki-laki', 5, 'default_avatar.png', 'dc19b97e-9428-41a4-8496-154d49ef055d', NULL, NULL, 'Jakarta', '2023-09-01', 'active', '2026-04-15 18:52:38', '2026-04-15 18:52:38'),
	(168, '1234567817', '123417', 'Siswa 17', 'siswa17@gmail.com', 'Perempuan', 6, 'default_avatar.png', 'b0f89c57-e184-41d7-997b-9425ff3410db', NULL, NULL, 'Jakarta', '2023-09-02', 'active', '2026-04-15 18:52:38', '2026-04-15 18:52:38'),
	(169, '1234567818', '123418', 'Siswa 18', 'siswa18@gmail.com', 'Laki-laki', 1, 'photos/students/OU3sVAJtv982TxjPaJS4Mx3ztjTdAADlUhgvzcVj.png', 'e77f450f-bf23-462b-aee5-e87401629758', NULL, NULL, 'Jakarta', '2023-09-03', 'active', '2026-04-15 18:52:38', '2026-04-15 19:09:03'),
	(170, '1234567819', '123419', 'Siswa 19', 'siswa19@gmail.com', 'Perempuan', 2, 'default_avatar.png', '3c957343-b0d8-4755-8f72-412c8d334629', NULL, NULL, 'Jakarta', '2023-09-04', 'active', '2026-04-15 18:52:38', '2026-04-15 18:52:38'),
	(171, '1234567820', '123420', 'Siswa 20', 'siswa20@gmail.com', 'Laki-laki', 3, 'default_avatar.png', '6d2f9a85-4972-4c26-822d-894a05beedda', NULL, NULL, 'Jakarta', '2023-09-05', 'active', '2026-04-15 18:52:38', '2026-04-15 18:52:38'),
	(172, '1234567821', '123421', 'Siswa 21', 'siswa21@gmail.com', 'Perempuan', 4, 'default_avatar.png', '0d259834-1b0c-47fc-a497-96e7fd7d73e7', NULL, NULL, 'Jakarta', '2023-09-06', 'active', '2026-04-15 18:52:38', '2026-04-15 18:52:38'),
	(173, '1234567822', '123422', 'Siswa 22', 'siswa22@gmail.com', 'Laki-laki', 5, 'default_avatar.png', '724fef74-0ce6-48e6-92a7-b49d44c4357a', NULL, NULL, 'Jakarta', '2023-09-07', 'active', '2026-04-15 18:52:38', '2026-04-15 18:52:38'),
	(174, '1234567823', '123423', 'Siswa 23', 'siswa23@gmail.com', 'Perempuan', 6, 'default_avatar.png', '65ae9897-60c1-4fe0-94ee-0fa6ffebc223', NULL, NULL, 'Jakarta', '2023-09-08', 'active', '2026-04-15 18:52:38', '2026-04-15 18:52:38'),
	(175, '1234567824', '123424', 'Siswa 24', 'siswa24@gmail.com', 'Laki-laki', 1, 'photos/students/13U4dixnJuMmOxPyFz8GvAbrSSVqksju0JqYwYwH.png', '3a826ab9-ecdb-404b-9cc4-e7ac92439089', NULL, NULL, 'Jakarta', '2023-09-09', 'active', '2026-04-15 18:52:38', '2026-04-15 19:09:43'),
	(176, '1234567825', '123425', 'Siswa 25', 'siswa25@gmail.com', 'Perempuan', 2, 'default_avatar.png', '02faa45d-cb1a-487d-9079-933f2bcec74e', NULL, NULL, 'Jakarta', '2023-09-10', 'active', '2026-04-15 18:52:38', '2026-04-15 18:52:38'),
	(177, '1234567826', '123426', 'Siswa 26', 'siswa26@gmail.com', 'Laki-laki', 3, 'default_avatar.png', '4f585e91-e2de-4fd2-b2a6-f826c3b95d5e', NULL, NULL, 'Jakarta', '2023-09-11', 'active', '2026-04-15 18:52:38', '2026-04-15 18:52:38'),
	(178, '1234567827', '123427', 'Siswa 27', 'siswa27@gmail.com', 'Perempuan', 4, 'default_avatar.png', '50b819ad-f5db-4a8b-9d23-f57375e2a91d', NULL, NULL, 'Jakarta', '2023-09-12', 'active', '2026-04-15 18:52:38', '2026-04-15 18:52:38'),
	(179, '1234567828', '123428', 'Siswa 28', 'siswa28@gmail.com', 'Laki-laki', 5, 'default_avatar.png', 'bd5a7209-995c-4a73-9c07-1c91d33e3e37', NULL, NULL, 'Jakarta', '2023-09-13', 'active', '2026-04-15 18:52:38', '2026-04-15 18:52:38'),
	(180, '1234567829', '123429', 'Siswa 29', 'siswa29@gmail.com', 'Perempuan', 6, 'default_avatar.png', '11fae932-e56d-4519-879a-38469fe87b5c', NULL, NULL, 'Jakarta', '2023-09-14', 'active', '2026-04-15 18:52:38', '2026-04-15 18:52:38'),
	(181, '1234567830', '123430', 'Siswa 30', 'siswa30@gmail.com', 'Laki-laki', 1, 'default_avatar.png', '0792d994-8480-484d-937f-d2f879c6419f', NULL, NULL, 'Jakarta', '2023-09-15', 'active', '2026-04-15 18:52:38', '2026-04-15 18:52:38'),
	(182, '00000000001', '000001', 'Dahyatin Nupus', 'dhytnnfs@gmail.com', 'Perempuan', 1, 'photos/students/tDfzEnXuC0NV05qs9v46kdnUFrQkhKRTRTJfN8Zy.png', 'ba14d7f8-ab32-4a1b-ac9d-bf21b2f19afa', '085697760499', NULL, 'Tangerang', '2003-08-02', 'active', '2026-04-16 10:38:54', '2026-04-16 10:46:05');

-- Dumping structure for table e_absensi_siswa.subjects
DROP TABLE IF EXISTS `subjects`;
CREATE TABLE IF NOT EXISTS `subjects` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table e_absensi_siswa.subjects: ~2 rows (approximately)
DELETE FROM `subjects`;
INSERT INTO `subjects` (`id`, `name`, `code`, `created_at`, `updated_at`) VALUES
	(1, 'PKN', 'PKN-01', '2026-04-14 15:27:05', '2026-04-14 15:27:05'),
	(2, 'MATEMATIKA', 'MTK-1', '2026-04-14 15:27:28', '2026-04-14 15:27:50'),
	(3, 'BAHASA INDONESIA', 'BI-01', '2026-04-15 19:48:33', '2026-04-15 19:48:33');

-- Dumping structure for table e_absensi_siswa.subject_attendances
DROP TABLE IF EXISTS `subject_attendances`;
CREATE TABLE IF NOT EXISTS `subject_attendances` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `teaching_journal_id` bigint unsigned NOT NULL,
  `student_id` bigint unsigned NOT NULL,
  `status` enum('Hadir','Izin','Sakit','Alpha','Terlambat') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Hadir',
  `notes` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `subject_attendances_teaching_journal_id_foreign` (`teaching_journal_id`),
  KEY `subject_attendances_student_id_foreign` (`student_id`),
  CONSTRAINT `subject_attendances_student_id_foreign` FOREIGN KEY (`student_id`) REFERENCES `students` (`id`) ON DELETE CASCADE,
  CONSTRAINT `subject_attendances_teaching_journal_id_foreign` FOREIGN KEY (`teaching_journal_id`) REFERENCES `teaching_journals` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table e_absensi_siswa.subject_attendances: ~0 rows (approximately)
DELETE FROM `subject_attendances`;

-- Dumping structure for table e_absensi_siswa.teacher_attendances
DROP TABLE IF EXISTS `teacher_attendances`;
CREATE TABLE IF NOT EXISTS `teacher_attendances` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `date` date NOT NULL,
  `clock_in` time DEFAULT NULL,
  `clock_out` time DEFAULT NULL,
  `status` enum('present','late','permission','sick','alpha') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'alpha',
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `photo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `teacher_attendances_user_id_date_unique` (`user_id`,`date`),
  CONSTRAINT `teacher_attendances_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table e_absensi_siswa.teacher_attendances: ~0 rows (approximately)
DELETE FROM `teacher_attendances`;

-- Dumping structure for table e_absensi_siswa.teaching_journals
DROP TABLE IF EXISTS `teaching_journals`;
CREATE TABLE IF NOT EXISTS `teaching_journals` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `schedule_id` bigint unsigned NOT NULL,
  `teacher_id` bigint unsigned NOT NULL,
  `date` date NOT NULL,
  `start_time` time DEFAULT NULL,
  `end_time` time DEFAULT NULL,
  `topic` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `teaching_journals_schedule_id_foreign` (`schedule_id`),
  KEY `teaching_journals_teacher_id_foreign` (`teacher_id`),
  CONSTRAINT `teaching_journals_schedule_id_foreign` FOREIGN KEY (`schedule_id`) REFERENCES `schedules` (`id`) ON DELETE CASCADE,
  CONSTRAINT `teaching_journals_teacher_id_foreign` FOREIGN KEY (`teacher_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table e_absensi_siswa.teaching_journals: ~0 rows (approximately)
DELETE FROM `teaching_journals`;

-- Dumping structure for table e_absensi_siswa.users
DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nip` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `photo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` enum('super_admin','guru','wali_kelas','orang_tua','kepala_sekolah','siswa') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'orang_tua',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_approved` tinyint(1) NOT NULL DEFAULT '0',
  `is_demo` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  UNIQUE KEY `users_nip_unique` (`nip`)
) ENGINE=InnoDB AUTO_INCREMENT=79 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table e_absensi_siswa.users: ~20 rows (approximately)
DELETE FROM `users`;
INSERT INTO `users` (`id`, `name`, `nip`, `email`, `photo`, `role`, `email_verified_at`, `password`, `remember_token`, `is_approved`, `is_demo`, `created_at`, `updated_at`) VALUES
	(4, 'Admin Nufus', NULL, 'adminnufus@gmail.com', NULL, 'super_admin', NULL, '$2y$12$KbPxMshVED0e6kM5N1DvEeL9QqxFzOjTQvXxmjVqPu86e7cH32JD.', NULL, 1, 0, '2026-04-14 14:17:11', '2026-04-14 14:17:11'),
	(5, 'Khalish', NULL, 'khalish@gmail.com', NULL, 'super_admin', NULL, '$2y$12$lO33/NYSCIGZjlYWQga8Juj7QfxTDZYvgGT6lC1AHWSjckGa3YtSW', NULL, 1, 0, '2026-04-14 14:52:14', '2026-04-14 14:52:14'),
	(9, 'Ganjaran Omar Budiman S.Sos', NULL, 'wk1@test.com', NULL, 'wali_kelas', '2026-04-15 09:23:27', '$2y$12$lnXOUFbG9p82vd/I9h4o1OCB78z.57bgX8ktuUIXpKvM3br5yaygO', NULL, 1, 0, '2026-04-15 09:23:27', '2026-04-15 10:39:52'),
	(10, 'Ajimat Simanjuntak', NULL, 'wk2@test.com', NULL, 'wali_kelas', '2026-04-15 09:23:29', '$2y$12$zsFLxXaHC0rHhTaMDbtFE.LYVh7p4lY90qhX8PpsIKp5RIdEcCdGq', NULL, 1, 0, '2026-04-15 09:23:29', '2026-04-15 09:23:29'),
	(11, 'Vero Ihsan Firgantoro S.T.', NULL, 'wk3@test.com', NULL, 'wali_kelas', '2026-04-15 09:23:32', '$2y$12$0k/7if.y0tEGW1w.6zeWb.U4Fyr85Vt/6QIdVTOtJAWdGAsLZsrwy', NULL, 1, 0, '2026-04-15 09:23:32', '2026-04-15 09:23:32'),
	(12, 'Murti Utama', NULL, 'wk4@test.com', NULL, 'wali_kelas', '2026-04-15 09:23:34', '$2y$12$s/Ldw0G5rPkAxPjWpaRBvO/harTAqWnFO3hVn5AS2e7OYt1oIDNBq', NULL, 1, 0, '2026-04-15 09:23:34', '2026-04-15 09:23:34'),
	(13, 'Purwadi Rosman Budiyanto', NULL, 'wk5@test.com', NULL, 'wali_kelas', '2026-04-15 09:23:36', '$2y$12$pREZ3r/8YAPzm9cCoXueGuAM4i/CrcKXKdHAzNf9uRCsf8oX5tLhy', NULL, 1, 0, '2026-04-15 09:23:36', '2026-04-15 09:23:36'),
	(14, 'Warta Pranowo', NULL, 'wk6@test.com', NULL, 'wali_kelas', '2026-04-15 09:23:38', '$2y$12$WqG/V23wDXLc37SRymsDYOzSNKw/1tqtKpsJHRNvBY4fZJPER2sxe', NULL, 1, 0, '2026-04-15 09:23:38', '2026-04-15 09:23:38'),
	(65, 'Nufus', NULL, 'nufus@gmail.com', NULL, 'super_admin', NULL, '$2y$12$I2hQdo/NmdIUwds3chVZHeUQSYx6oDB6euiEhVO5188LwC23PA70K', NULL, 1, 0, '2026-04-15 09:50:54', '2026-04-15 09:50:54'),
	(68, 'Nufus', NULL, 'dhytnnfs@gmail.com', NULL, 'super_admin', NULL, '$2y$12$0UuLOKWXHG9BlkSp9Dk7x.aYAWh8rML4auQrNPZnLBBSeXN6/9bKi', NULL, 1, 0, '2026-04-15 14:13:32', '2026-04-15 14:13:32'),
	(69, 'Drs. Budi Santoso, M.Pd.', NULL, 'budi@gmail.com', NULL, 'guru', NULL, '$2y$12$7C.UUMO9R9gBvCCKPfMr8eU5p.lSmkCdVRlhBhVLHQfHGals1r.ge', NULL, 1, 0, '2026-04-15 19:37:24', '2026-04-15 19:37:24'),
	(70, 'Dra. Siti Nurhaliza, M.Pd.', NULL, 'siti@gmail.com', NULL, 'guru', NULL, '$2y$12$tfQ4I.fryDDF0LneQ8LLoezJe7cEgHzZBYeVBa2r13PT9K7OwHIIC', NULL, 1, 0, '2026-04-15 19:38:05', '2026-04-15 19:38:05'),
	(71, 'Drs. Ahmad Fauzi, M.Si.', NULL, 'ahmad@gmail.co', NULL, 'guru', NULL, '$2y$12$PCJ75rzeE9kRQnsOjabXSOXDy55t0IBIBON5QixGgo6wdZabutWD6', NULL, 1, 0, '2026-04-15 19:38:45', '2026-04-15 19:38:45'),
	(72, 'Dra. Dewi Lestari, M.Pd.', NULL, 'dewi@gmail.com', NULL, 'guru', NULL, '$2y$12$whsA3RizB4nwdzpxeHCquehRfenQxbw18R1LNNw20xQVayy85EHLi', NULL, 1, 0, '2026-04-15 19:39:35', '2026-04-15 19:46:11'),
	(73, 'Rina Kartika, S.Pd., M.Pd.', NULL, 'rina@gmail.com', NULL, 'guru', NULL, '$2y$12$Rd65uiBRsgQ/jquKZGurC.89BVa9bSux3ZAmLZ2GzBpWviBWMI1dm', NULL, 1, 0, '2026-04-15 19:40:22', '2026-04-15 19:40:22'),
	(74, 'parent1', NULL, 'parent1@gmail.com', NULL, 'orang_tua', NULL, '$2y$12$6/vDWT1qpTntjqsUYqH9m.YxFJJ1XZq5aqq9qXKz3T1W75qsWaSUG', NULL, 1, 0, '2026-04-15 19:43:59', '2026-04-15 19:43:59'),
	(75, 'parent2', NULL, 'parent@gmail.co', NULL, 'orang_tua', NULL, '$2y$12$NkGC3KIOMTdnMxQMC1u37.TauR08QtX7fvODXCNzVBr0wFVQhZeea', NULL, 1, 0, '2026-04-15 19:44:45', '2026-04-15 19:44:45'),
	(76, 'Daryana', NULL, 'daryana@gmail.com', NULL, 'orang_tua', NULL, '$2y$12$f5l4kMZWC.JnxLOcuIlG4Ot5LbE6x1RJJmzlNvMSHrkvZ1dnoRMRK', NULL, 1, 0, '2026-04-16 10:40:55', '2026-04-16 13:20:45'),
	(77, 'Admin Baru', NULL, 'admin@gmail.com', NULL, 'super_admin', NULL, '$2y$12$z9t0pqMsqp6RNexFsFPa.uxbbEURaOyHLJV7OE2hcdmYsUwPpUlnO', 'hoUayRkbBvP2zKBgVbKTSvoo63HP70GVIWHgZnVmhmqZdvCtU6HQYuhtFqj7', 1, 0, '2026-05-08 11:12:03', '2026-05-08 11:12:03'),
	(78, 'D.NUFUS', NULL, 'dhytnnfs2823@gmail.com', NULL, 'orang_tua', NULL, '$2y$12$T7klbhFDHcW49QqJAGHmoeUDuuzvP1FapEuA5k0zVNbHBIldUfu7i', NULL, 0, 0, '2026-05-13 17:37:45', '2026-05-13 17:37:45');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
