-- SmartStop public snapshot: schema and operational data, 2026-12-05
-- User identities are synthetic; passwords are random and not shared.
-- Sessions, OTPs, companion tokens, reports, orders, tickets, payments and education documents are excluded.
-- Import into a NEW EMPTY database. See database/README.md.

-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 05, 2026 at 03:11 PM
-- Server version: 8.4.3
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_smartstop_recovery`
--

DELIMITER $$
--
-- Procedures
--
CREATE DEFINER=`root`@`localhost` PROCEDURE `assert_no_active_trip` (IN `p_schedule_id` VARCHAR(24), IN `p_route_id` VARCHAR(24), IN `p_vehicle_id` VARCHAR(24), IN `p_driver_id` INT UNSIGNED)  READS SQL DATA BEGIN
    IF EXISTS (
        SELECT 1 FROM perjalanan p
        WHERE p.status = 'Berjalan'
          AND ((p_schedule_id IS NOT NULL AND p.schedule_id = p_schedule_id)
            OR (p_route_id IS NOT NULL AND p.route_id = p_route_id)
            OR (p_vehicle_id IS NOT NULL AND p.vehicle_id = p_vehicle_id)
            OR (p_driver_id IS NOT NULL AND p.driver_id = p_driver_id))
    ) THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Data masih digunakan dalam perjalanan aktif.';
    END IF;
END$$

DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `auth_sessions`
--

CREATE TABLE `auth_sessions` (
  `id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `token_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expires_at` datetime NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `auth_sessions`
--

-- Private records excluded from public snapshot: auth_sessions

-- --------------------------------------------------------

--
-- Table structure for table `email_otps`
--

CREATE TABLE `email_otps` (
  `id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `otp_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `purpose` enum('register','reset_password') COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` int UNSIGNED DEFAULT '0',
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `email_otps`
--

-- Private records excluded from public snapshot: email_otps

-- --------------------------------------------------------

--
-- Table structure for table `halte`
--

CREATE TABLE `halte` (
  `id` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `area` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `lat` decimal(10,7) DEFAULT NULL,
  `lng` decimal(10,7) DEFAULT NULL,
  `verified` tinyint(1) NOT NULL DEFAULT '0',
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `facilities` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `photo_url` varchar(1000) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ;

--
-- Dumping data for table `halte`
--

INSERT INTO `halte` (`id`, `name`, `type`, `area`, `address`, `lat`, `lng`, `verified`, `active`, `created_at`, `updated_at`, `facilities`, `photo_url`) VALUES
('HLT-7732E5F8', 'Halte Percobaan', 'Halte portabel', 'Banyumas', 'Lokasi pengujian', NULL, NULL, 0, 0, '2026-11-29 12:00:15', '2026-11-29 12:00:43', NULL, NULL),
('HLT-CDF32F3E', 'Halte Uji Relasi', 'Halte portabel', 'Banyumas', 'Lokasi percobaan', NULL, NULL, 0, 0, '2026-11-29 12:25:46', '2026-11-29 12:30:12', NULL, NULL),
('K1K-01', 'SMA N 1 Bukateja', 'Halte portabel', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-02', 'Victoria 2', 'Halte portabel', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-03', 'Simpang 3 Bojong 2', 'Halte portabel', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-04', 'Kedungmenjangan 2', 'Halte portabel', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-05', 'MAN Purbalingga 2', 'Halte portabel', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-06', 'SMP N 2 Purbalingga 2', 'Halte portabel', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-07', 'Taman Gringsing 2', 'Halte portabel', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-08', 'Simpang 3 Yuro', 'Halte portabel', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-09', 'Terminal Purbalingga', 'Terminal bus', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-10', 'SMK YPT 2', 'Halte portabel', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-11', 'Selabaya 2', 'Halte portabel', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-12', 'SMP N 2 Kalimanah 2', 'Halte portabel', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-13', 'Fak. Teknik Unsoed 2', 'Halte portabel', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-14', 'Terminal Jompo', 'Terminal bus', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-15', 'Akper Yakpermas', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-16', 'Banjarsari 2', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-17', 'Bulog Klahang 2', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-18', 'SMA N 1 Sokaraja 2', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-19', 'Simpang 4 Klenteng 2', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-20', 'SMP N 1 Sokaraja 2', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-21', 'SMP N 2 Sokaraja', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-22', 'UMP Kampus II', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-23', 'RS Orthopedi', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-24', 'RS Margono Soekarjo', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-25', 'Simpang 4 Pancurawis', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-26', 'Simpang 4 Karangbawang 1', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-27', 'Andhang Pangrenan 1', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-28', 'Bioskop Rajawali 1', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-29', 'Bank Mandiri 1', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-30', 'RRI', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-31', 'SMP N 1 Purwokerto', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-32', 'Pratistha Harsa', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-33', 'Pasar Pon', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-34', 'Pasar Manis', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-35', 'Bruderan', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-36', 'SMA N 1 Purwokerto', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-37', 'SMK N 2 Purwokerto', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-38', 'Pasar Wage 1', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-39', 'Pasar Wage 2', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-40', 'Bioskop Rajawali 2', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-41', 'Andhang Pangrenan 2', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-42', 'Simpang 4 Karangbawang 2', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-43', 'Terminal Bulupitu', 'Terminal bus', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1K-OD', 'Terminal Bukateja', 'Terminal bus', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1P-01', 'SPBU Candimas', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1P-02', 'Depo Pelita', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1P-03', 'SMP N 1 Sokaraja', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1P-04', 'Simpang 4 Klenteng 1', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1P-05', 'SMA N 1 Sokaraja 1', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1P-06', 'Bulog Klahang 1', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1P-07', 'Banjarsari', 'Halte portabel', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1P-08', 'Terminal Jompo', 'Terminal bus', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1P-09', 'Fak. Teknik Unsoed 1', 'Halte portabel', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1P-10', 'SMP N 2 Kalimanah 1', 'Halte portabel', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1P-11', 'Selabaya 1', 'Halte portabel', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1P-12', 'SMK YPT 1', 'Halte portabel', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1P-13', 'Terminal Purbalingga', 'Terminal bus', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1P-14', 'Indokores', 'Halte portabel', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1P-15', 'Usman Janatin', 'Halte portabel', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1P-16', 'Taman Gringsing 1', 'Halte portabel', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1P-17', 'SMP N 2 Purbalingga 1', 'Halte portabel', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1P-18', 'MAN Purbalingga 1', 'Halte portabel', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1P-19', 'Kedungmenjangan 1', 'Halte portabel', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1P-20', 'Simpang 3 Bojong 1', 'Halte portabel', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1P-21', 'Victoria', 'Halte portabel', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1P-22', 'SMK N 1 Bukateja', 'Halte portabel', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1P-23', 'Terminal Bukateja', 'Terminal bus', 'Purbalingga', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('K1P-OD', 'Terminal Bulupitu', 'Terminal bus', 'Banyumas', '', NULL, NULL, 0, 1, '2026-11-29 11:45:56', '2026-11-29 11:45:56', NULL, NULL),
('TEST-01', 'Halte Uji Koneksi', 'Halte portabel', 'Purwokerto', NULL, NULL, NULL, 0, 0, '2026-11-29 10:32:23', '2026-11-29 11:45:56', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `informasi`
--

CREATE TABLE `informasi` (
  `id` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` enum('Pengumuman','Perubahan Jadwal','Perubahan Rute','Gangguan Layanan') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pengumuman',
  `content` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('Draf','Dipublikasikan') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Draf',
  `created_by` int UNSIGNED NOT NULL,
  `published_at` datetime DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Triggers `informasi`
--
DELIMITER $$
CREATE TRIGGER `notify_information_insert` AFTER INSERT ON `informasi` FOR EACH ROW INSERT INTO notifikasi (
    user_id,
    type,
    title,
    message,
    reference_id
)
SELECT
    id,
    'informasi',
    NEW.title,
    NEW.content,
    NEW.id
FROM users
WHERE role = 'penumpang'
AND status = 'aktif'
AND NEW.status = 'Dipublikasikan'
AND NEW.active = TRUE
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `notify_information_publish` AFTER UPDATE ON `informasi` FOR EACH ROW INSERT INTO notifikasi (
    user_id,
    type,
    title,
    message,
    reference_id
)
SELECT
    id,
    'informasi',
    NEW.title,
    NEW.content,
    NEW.id
FROM users
WHERE role = 'penumpang'
AND status = 'aktif'
AND OLD.status = 'Draf'
AND NEW.status = 'Dipublikasikan'
AND NEW.active = TRUE
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `jadwal`
--

CREATE TABLE `jadwal` (
  `id` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `route_id` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `vehicle_id` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `driver_id` int UNSIGNED NOT NULL,
  `departure_time` time NOT NULL,
  `arrival_time` time NOT NULL,
  `status` enum('Draf','Aktif') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Draf',
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jadwal`
--

INSERT INTO `jadwal` (`id`, `route_id`, `vehicle_id`, `driver_id`, `departure_time`, `arrival_time`, `status`, `active`, `created_at`, `updated_at`) VALUES
('JDW-001', 'K1-K', 'BUS-TEST-03', 3, '13:34:00', '16:50:00', 'Draf', 1, '2026-11-29 13:18:16', '2026-11-29 13:18:16'),
('K1-K', 'K1-P', 'BUS-TEST-03', 3, '12:34:00', '17:07:00', 'Aktif', 1, '2026-12-03 14:39:49', '2026-12-03 14:39:49'),
('PW12', 'K1-K', 'BUS-TEST-01', 3, '13:45:00', '14:45:00', 'Draf', 0, '2026-11-29 13:05:59', '2026-11-29 13:06:08'),
('TEST-01', 'K1-K', 'TEST01', 18, '16:08:00', '17:08:00', 'Aktif', 1, '2026-12-04 15:08:46', '2026-12-04 15:08:46');

--
-- Triggers `jadwal`
--
DELIMITER $$
CREATE TRIGGER `protect_running_schedule` BEFORE UPDATE ON `jadwal` FOR EACH ROW BEGIN
    CALL assert_no_active_trip(
        OLD.id, NULL, NULL, NULL
    );
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `jadwal_hari`
--

CREATE TABLE `jadwal_hari` (
  `schedule_id` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `day` enum('Senin','Selasa','Rabu','Kamis','Jumat','Sabtu','Minggu') COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jadwal_hari`
--

INSERT INTO `jadwal_hari` (`schedule_id`, `day`) VALUES
('JDW-001', 'Rabu'),
('K1-K', 'Senin'),
('PW12', 'Selasa'),
('TEST-01', 'Senin'),
('TEST-01', 'Selasa'),
('TEST-01', 'Rabu'),
('TEST-01', 'Kamis'),
('TEST-01', 'Jumat'),
('TEST-01', 'Sabtu'),
('TEST-01', 'Minggu');

--
-- Triggers `jadwal_hari`
--
DELIMITER $$
CREATE TRIGGER `protect_running_day_delete` BEFORE DELETE ON `jadwal_hari` FOR EACH ROW BEGIN
    CALL assert_no_active_trip(
        OLD.schedule_id, NULL, NULL, NULL
    );
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `protect_running_day_insert` BEFORE INSERT ON `jadwal_hari` FOR EACH ROW BEGIN
    CALL assert_no_active_trip(
        NEW.schedule_id, NULL, NULL, NULL
    );
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `protect_running_day_update` BEFORE UPDATE ON `jadwal_hari` FOR EACH ROW BEGIN
    CALL assert_no_active_trip(
        OLD.schedule_id, NULL, NULL, NULL
    );

    IF NEW.schedule_id <> OLD.schedule_id THEN
        CALL assert_no_active_trip(
            NEW.schedule_id, NULL, NULL, NULL
        );
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `kendaraan`
--

CREATE TABLE `kendaraan` (
  `id` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `plate_number` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `capacity` int UNSIGNED NOT NULL,
  `status` enum('Tersedia','Beroperasi','Perawatan') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Tersedia',
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kendaraan`
--

INSERT INTO `kendaraan` (`id`, `name`, `plate_number`, `capacity`, `status`, `active`, `created_at`, `updated_at`) VALUES
('BUS-TEST-01', 'Bus Percobaan 01', 'R 9991 XX', 30, 'Tersedia', 0, '2026-11-29 12:43:09', '2026-11-29 13:16:13'),
('BUS-TEST-02', 'Bus Percobaan 02', 'R 9992 XX', 30, 'Tersedia', 0, '2026-11-29 12:43:09', '2026-11-29 13:16:18'),
('BUS-TEST-03', 'Bus Percobaan 03', 'R 9993 XX', 30, 'Beroperasi', 1, '2026-11-29 12:43:09', '2026-11-29 13:17:12'),
('BUS-TEST-04', 'SmartStop Backend Sandbox', 'R 6969 XX', 27, 'Perawatan', 0, '2026-12-04 12:56:10', '2026-12-04 12:56:44'),
('SUPARJO', 'bimbim', 'R 5098 CO', 15, 'Tersedia', 0, '2026-11-29 12:55:50', '2026-11-29 12:57:17'),
('TEST01', 'BusCalvin', 'R305', 40, 'Beroperasi', 1, '2026-12-04 15:07:49', '2026-12-04 15:07:49');

--
-- Triggers `kendaraan`
--
DELIMITER $$
CREATE TRIGGER `protect_running_vehicle` BEFORE UPDATE ON `kendaraan` FOR EACH ROW BEGIN
    IF NEW.active = FALSE
        OR NEW.status <> 'Beroperasi'
        OR NEW.capacity <> OLD.capacity
        OR NEW.plate_number <> OLD.plate_number
    THEN
        CALL assert_no_active_trip(
            NULL, NULL, OLD.id, NULL
        );
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `protect_vehicle_schedule` BEFORE UPDATE ON `kendaraan` FOR EACH ROW BEGIN
    DECLARE jadwal_id VARCHAR(24) DEFAULT NULL;

    IF OLD.active = TRUE
       AND (
           NEW.active = FALSE
           OR (
               OLD.status != 'Perawatan'
               AND NEW.status = 'Perawatan'
           )
       )
    THEN
        SELECT id INTO jadwal_id
        FROM jadwal
        WHERE vehicle_id = OLD.id
        AND active = TRUE
        LIMIT 1 FOR UPDATE;

        IF jadwal_id IS NOT NULL THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT =
                'Kendaraan masih digunakan dalam jadwal perjalanan.';
        END IF;
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `kode_pendamping`
--

CREATE TABLE `kode_pendamping` (
  `user_id` int UNSIGNED NOT NULL,
  `token_hash` char(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expires_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `kode_pendamping`
--

-- Private records excluded from public snapshot: kode_pendamping

-- --------------------------------------------------------

--
-- Table structure for table `masukan`
--

CREATE TABLE `masukan` (
  `id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `category` enum('Kritik','Saran','Keluhan','Lainnya') COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('Baru','Diproses','Ditanggapi') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Baru',
  `response` text COLLATE utf8mb4_unicode_ci,
  `responded_by` int UNSIGNED DEFAULT NULL,
  `responded_at` datetime DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `masukan`
--

-- Private records excluded from public snapshot: masukan

--
-- Triggers `masukan`
--
DELIMITER $$
CREATE TRIGGER `notify_feedback_response` AFTER UPDATE ON `masukan` FOR EACH ROW INSERT INTO notifikasi (
    user_id,
    type,
    title,
    message,
    reference_id
)
SELECT
    NEW.user_id,
    'masukan',
    'Admin menanggapi masukanmu',

    CONCAT(
        'Tanggapan untuk masukan "',
        NEW.subject,
        '": ',
        NEW.response
    ),

    CAST(NEW.id AS CHAR)

WHERE OLD.status <> 'Ditanggapi'
AND NEW.status = 'Ditanggapi'
AND NEW.response IS NOT NULL
AND NEW.active = TRUE
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2026_01_01_000001_create_users_and_auth_tables', 1),
(2, '2026_01_01_000002_create_transit_tables', 1),
(3, '2026_01_01_000003_create_fleet_schedule_and_fare_tables', 1),
(4, '2026_01_01_000004_create_operations_and_communication_tables', 1),
(5, '2026_12_03_000001_add_reported_at_to_perjalanan', 2),
(6, '2026_12_04_000001_create_passenger_tickets', 3),
(7, '2026_12_04_000002_add_registration_category_to_users', 3),
(8, '2026_12_04_000003_create_midtrans_payments', 4),
(9, '2026_12_04_144356_create_otps_table', 5),
(10, '2026_12_05_092913_expand_fare_categories', 5),
(11, '2026_12_05_120835_add_admin_status_to_tiket_table', 6),
(12, '2026_12_05_121305_add_admin_status_details_to_tiket_table', 7);

-- --------------------------------------------------------

--
-- Table structure for table `notifikasi`
--

CREATE TABLE `notifikasi` (
  `id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `type` enum('verifikasi','masukan','informasi','jadwal','rute') COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference_id` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT '0',
  `read_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pembayaran`
--

CREATE TABLE `pembayaran` (
  `id` bigint UNSIGNED NOT NULL,
  `order_id` bigint UNSIGNED NOT NULL,
  `provider_order_id` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` int UNSIGNED NOT NULL,
  `status` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'created',
  `snap_token` text COLLATE utf8mb4_unicode_ci,
  `redirect_url` text COLLATE utf8mb4_unicode_ci,
  `transaction_id` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_type` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `needs_refund` tinyint(1) NOT NULL DEFAULT '0',
  `checked_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pembayaran`
--

-- Private records excluded from public snapshot: pembayaran

-- --------------------------------------------------------

--
-- Table structure for table `perjalanan`
--

CREATE TABLE `perjalanan` (
  `id` int UNSIGNED NOT NULL,
  `schedule_id` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `route_id` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `vehicle_id` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `driver_id` int UNSIGNED NOT NULL,
  `service_date` date NOT NULL,
  `status` enum('Berjalan','Selesai') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Berjalan',
  `last_stop_id` varchar(24) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `started_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `finished_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `reported_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pesanan`
--

CREATE TABLE `pesanan` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `request_key` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `request_hash` char(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `schedule_id` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `service_date` date NOT NULL,
  `trip_id` int UNSIGNED DEFAULT NULL,
  `origin_id` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `destination_id` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total` int UNSIGNED NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pesanan`
--

-- Private records excluded from public snapshot: pesanan

-- --------------------------------------------------------

--
-- Table structure for table `rute`
--

CREATE TABLE `rute` (
  `id` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `area` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `direction` enum('Pergi','Pulang') COLLATE utf8mb4_unicode_ci NOT NULL,
  `duration` int UNSIGNED DEFAULT NULL,
  `status` enum('Draf','Aktif') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Draf',
  `active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rute`
--

INSERT INTO `rute` (`id`, `name`, `area`, `direction`, `duration`, `status`, `active`, `created_at`, `updated_at`) VALUES
('HT56', 'Rute HT56 (perlu review)', 'Banyumas–Purbalingga', 'Pulang', NULL, 'Draf', 1, '2026-11-30 00:42:53', '2026-12-04 15:57:37'),
('K1-K', 'Bukateja → Bulupitu', 'Banyumas–Purbalingga', 'Pulang', NULL, 'Aktif', 1, '2026-11-30 00:42:53', '2026-11-30 00:42:53'),
('K1-P', 'Bulupitu → Bukateja', 'Banyumas–Purbalingga', 'Pergi', NULL, 'Aktif', 1, '2026-11-30 00:42:53', '2026-11-30 00:42:53'),
('TEST-RELASI-01', 'Rute uji relasi (perlu review)', 'Banyumas–Purbalingga', 'Pulang', NULL, 'Draf', 1, '2026-11-30 00:42:53', '2026-11-30 00:42:53'),
('TEST-RUTE-01', 'Rute uji (perlu review)', 'Banyumas–Purbalingga', 'Pulang', NULL, 'Draf', 1, '2026-11-30 00:42:53', '2026-11-30 00:42:53');

-- --------------------------------------------------------

--
-- Table structure for table `rute_halte`
--

CREATE TABLE `rute_halte` (
  `route_id` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stop_id` varchar(24) COLLATE utf8mb4_unicode_ci NOT NULL,
  `urutan` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rute_halte`
--

INSERT INTO `rute_halte` (`route_id`, `stop_id`, `urutan`) VALUES
('HT56', 'K1K-09', 1),
('HT56', 'K1K-15', 2),
('K1-K', 'K1K-02', 1),
('K1-K', 'K1K-OD', 2),
('K1-K', 'K1K-01', 3),
('K1-K', 'K1K-03', 4),
('K1-K', 'K1K-04', 5),
('K1-K', 'K1K-05', 6),
('K1-K', 'K1K-06', 7),
('K1-K', 'K1K-07', 8),
('K1-K', 'K1K-08', 9),
('K1-K', 'K1K-09', 10),
('K1-K', 'K1K-10', 11),
('K1-K', 'K1K-11', 12),
('K1-K', 'K1K-12', 13),
('K1-K', 'K1K-13', 14),
('K1-K', 'K1K-14', 15),
('K1-K', 'K1K-15', 16),
('K1-K', 'K1K-16', 17),
('K1-K', 'K1K-17', 18),
('K1-K', 'K1K-18', 19),
('K1-K', 'K1K-19', 20),
('K1-K', 'K1K-20', 21),
('K1-K', 'K1K-21', 22),
('K1-K', 'K1K-22', 23),
('K1-K', 'K1K-23', 24),
('K1-K', 'K1K-24', 25),
('K1-K', 'K1K-25', 26),
('K1-K', 'K1K-26', 27),
('K1-K', 'K1K-27', 28),
('K1-K', 'K1K-28', 29),
('K1-K', 'K1K-29', 30),
('K1-K', 'K1K-30', 31),
('K1-K', 'K1K-31', 32),
('K1-K', 'K1K-32', 33),
('K1-K', 'K1K-33', 34),
('K1-K', 'K1K-34', 35),
('K1-K', 'K1K-35', 36),
('K1-K', 'K1K-36', 37),
('K1-K', 'K1K-37', 38),
('K1-K', 'K1K-38', 39),
('K1-K', 'K1K-39', 40),
('K1-K', 'K1K-40', 41),
('K1-K', 'K1K-41', 42),
('K1-K', 'K1K-42', 43),
('K1-K', 'K1K-43', 44),
('K1-P', 'K1P-OD', 1),
('K1-P', 'K1P-01', 2),
('K1-P', 'K1P-02', 3),
('K1-P', 'K1P-03', 4),
('K1-P', 'K1P-04', 5),
('K1-P', 'K1P-05', 6),
('K1-P', 'K1P-06', 7),
('K1-P', 'K1P-07', 8),
('K1-P', 'K1P-08', 9),
('K1-P', 'K1P-09', 10),
('K1-P', 'K1P-10', 11),
('K1-P', 'K1P-11', 12),
('K1-P', 'K1P-12', 13),
('K1-P', 'K1P-13', 14),
('K1-P', 'K1P-14', 15),
('K1-P', 'K1P-15', 16),
('K1-P', 'K1P-16', 17),
('K1-P', 'K1P-17', 18),
('K1-P', 'K1P-18', 19),
('K1-P', 'K1P-19', 20),
('K1-P', 'K1P-20', 21),
('K1-P', 'K1P-21', 22),
('K1-P', 'K1P-22', 23),
('K1-P', 'K1P-23', 24),
('TEST-RELASI-01', 'K1K-43', 1),
('TEST-RELASI-01', 'HLT-CDF32F3E', 2),
('TEST-RUTE-01', 'K1K-04', 1),
('TEST-RUTE-01', 'K1K-01', 2),
('TEST-RUTE-01', 'K1K-05', 3);

--
-- Triggers `rute_halte`
--
DELIMITER $$
CREATE TRIGGER `protect_running_stop_delete` BEFORE DELETE ON `rute_halte` FOR EACH ROW BEGIN
    CALL assert_no_active_trip(
        NULL, OLD.route_id, NULL, NULL
    );
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `protect_running_stop_insert` BEFORE INSERT ON `rute_halte` FOR EACH ROW BEGIN
    CALL assert_no_active_trip(
        NULL, NEW.route_id, NULL, NULL
    );
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `protect_running_stop_update` BEFORE UPDATE ON `rute_halte` FOR EACH ROW BEGIN
    CALL assert_no_active_trip(
        NULL, OLD.route_id, NULL, NULL
    );

    IF NEW.route_id <> OLD.route_id THEN
        CALL assert_no_active_trip(
            NULL, NEW.route_id, NULL, NULL
        );
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `tarif`
--

CREATE TABLE `tarif` (
  `id` int UNSIGNED NOT NULL,
  `category` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nominal` int UNSIGNED NOT NULL,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `label` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tarif`
--

INSERT INTO `tarif` (`id`, `category`, `nominal`, `updated_at`, `label`) VALUES
(1, 'umum', 5000, '2026-12-05 09:37:40', 'Umum'),
(2, 'pelajar', 2000, '2026-12-05 09:30:22', 'Pelajar'),
(3, 'mahasiswa', 2000, '2026-12-05 09:30:22', 'Mahasiswa');

-- --------------------------------------------------------

--
-- Table structure for table `tiket`
--

CREATE TABLE `tiket` (
  `code` char(36) COLLATE utf8mb4_unicode_ci NOT NULL,
  `order_id` bigint UNSIGNED NOT NULL,
  `passenger_id` int UNSIGNED DEFAULT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fare` int UNSIGNED NOT NULL,
  `status` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'reserved',
  `payment_method` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'cash',
  `payment_status` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `boarded_at` timestamp NULL DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `admin_status` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `admin_status_basis` varchar(16) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `admin_status_reason` varchar(250) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `admin_status_updated_at` timestamp NULL DEFAULT NULL,
  `admin_status_updated_by` bigint UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `tiket`
--

-- Private records excluded from public snapshot: tiket

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int UNSIGNED NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(254) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('admin','sopir','penumpang') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'penumpang',
  `category` enum('umum','pelajar','mahasiswa') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'umum',
  `status` enum('menunggu_verifikasi','aktif','nonaktif') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'menunggu_verifikasi',
  `email_verified_at` datetime DEFAULT NULL,
  `created_by` int UNSIGNED DEFAULT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `registration_category` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `phone`, `password_hash`, `role`, `category`, `status`, `email_verified_at`, `created_by`, `created_at`, `updated_at`, `registration_category`) VALUES

(1, 'Akun Demo 1', 'demo1@example.invalid', NULL, '$2y$10$EOl715TPZ331KGSzEeTlX..v7N6/ti14OCAoF06nG4Nqnf3eL5882', 'penumpang', 'umum', 'aktif', '2026-11-29 11:11:56', NULL, '2026-11-29 11:08:05', '2026-11-29 11:11:56', NULL),
(2, 'Akun Demo 2', 'demo2@example.invalid', NULL, '$2y$10$Q/Z0gm7zutfTjmghx0kekeC2kLBNbIMoHZsqTdC0u8PCqrYvhpxcy', 'admin', 'umum', 'aktif', NULL, NULL, '2026-11-29 11:22:29', '2026-12-04 11:18:03', NULL),
(3, 'Akun Demo 3', 'demo3@example.invalid', NULL, '$2y$10$s8/wXPqGZO5uH6pS4.q77ux.M8ea1.mE/pX1OVrNTVpiWVdL.oYTy', 'sopir', 'umum', 'aktif', NULL, 2, '2026-11-29 11:34:20', '2026-11-29 11:34:20', NULL),
(4, 'Akun Demo 4', 'demo4@example.invalid', NULL, '$2y$10$OuYe35tc6qAw1vU2oyvrKu43i.b5xKY5ThmN2qiHP0K2UW8Ykg4IG', 'sopir', 'umum', 'nonaktif', NULL, 2, '2026-11-29 11:40:20', '2026-11-29 11:41:54', NULL),
(5, 'Akun Demo 5', 'demo5@example.invalid', NULL, '$2y$10$ZYqRO8xCQv2/Z/F0eY9MauIg3r3wHo6iuAVblWOweXxts2L8DJNK2', 'penumpang', 'umum', 'aktif', '2026-11-29 14:05:34', NULL, '2026-11-29 14:04:41', '2026-12-04 15:00:54', NULL),
(6, 'Akun Demo 6', 'demo6@example.invalid', NULL, '$2y$10$p3RhGifhTfJDqnqbDJ1U/eTbfw5XrnD2jKTiNWp990Q.4LWX8gOuG', 'penumpang', 'umum', 'menunggu_verifikasi', NULL, NULL, '2026-11-29 22:17:52', '2026-11-29 22:17:52', NULL),
(7, 'Akun Demo 7', 'demo7@example.invalid', NULL, '$2y$10$a1ywLK.bVomeBJ/h2CuVOOwWNTIVWwlBGx0FAbQzVm5z1XBJwaN6a', 'penumpang', 'umum', 'menunggu_verifikasi', NULL, NULL, '2026-11-29 22:18:14', '2026-11-29 22:18:14', NULL),
(8, 'Akun Demo 8', 'demo8@example.invalid', NULL, '$2y$10$hVF1p6KdFwOGWzHQ7VLJquStw0NIUhaNu5Aoz2HA7jzqI/Z.jatTi', 'penumpang', 'umum', 'aktif', '2026-11-29 22:20:36', NULL, '2026-11-29 22:18:51', '2026-11-29 22:20:36', NULL),
(12, 'Akun Demo 12', 'demo12@example.invalid', NULL, '$2y$10$6PGT2j6oJqjaBU/2TpW5YuvVajfEPIfbJJW13eJrgrwCsRSaEwa8e', 'penumpang', 'umum', 'menunggu_verifikasi', NULL, NULL, '2026-12-04 14:07:49', '2026-12-04 14:07:49', 'umum'),
(14, 'Akun Demo 14', 'demo14@example.invalid', NULL, '$2y$10$hEXPpTil31cyPw0dpo6XT.HhS6VQnSnSftbKJpOYDPg4HjvEzzS7O', 'penumpang', 'umum', 'menunggu_verifikasi', NULL, NULL, '2026-12-04 14:23:43', '2026-12-04 14:23:43', 'umum'),
(15, 'Akun Demo 15', 'demo15@example.invalid', NULL, '$2y$10$JznuAgmNfPzdr8vklHrRyOzfBtNK2itvoenLGCI2A5/OK/XvRlz2u', 'penumpang', 'umum', 'menunggu_verifikasi', NULL, NULL, '2026-12-04 14:40:04', '2026-12-04 14:40:04', 'umum'),
(17, 'Akun Demo 17', 'demo17@example.invalid', NULL, '$2y$10$al9mDburaawMoCK1sYXRTO9WADNoy.qn33FOw.RA9CK9sF1nvp8oi', 'penumpang', 'umum', 'menunggu_verifikasi', NULL, NULL, '2026-12-04 14:53:28', '2026-12-04 14:53:28', 'umum'),
(18, 'Akun Demo 18', 'demo18@example.invalid', NULL, '$2y$10$KoGxsVe5QIGSR1fZSRrlqeF6QTxOX37oalTNkiltjPIrSdutPK6PW', 'sopir', 'umum', 'aktif', NULL, 2, '2026-12-04 15:05:13', '2026-12-04 15:05:13', NULL),
(19, 'Akun Demo 19', 'demo19@example.invalid', NULL, '$2y$10$Oyfnp3rb9aKV.E3VtG3lEOuJatAonXp0gRxPFKl8lho46wVJFF8/K', 'penumpang', 'umum', 'aktif', '2026-12-05 15:23:42', NULL, '2026-12-05 14:35:59', '2026-12-05 15:23:42', 'pelajar');

--
-- Triggers `users`
--
DELIMITER $$
CREATE TRIGGER `protect_driver_schedule` BEFORE UPDATE ON `users` FOR EACH ROW BEGIN
    DECLARE jadwal_id VARCHAR(24) DEFAULT NULL;

    IF OLD.role = 'sopir'
       AND OLD.status = 'aktif'
       AND (
           NEW.status != 'aktif'
           OR NEW.role != 'sopir'
       )
    THEN
        SELECT id INTO jadwal_id
        FROM jadwal
        WHERE driver_id = OLD.id
        AND active = TRUE
        LIMIT 1 FOR UPDATE;

        IF jadwal_id IS NOT NULL THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT =
                'Sopir masih digunakan dalam jadwal perjalanan.';
        END IF;
    END IF;
END
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `protect_running_driver` BEFORE UPDATE ON `users` FOR EACH ROW BEGIN
    IF OLD.role = 'sopir'
        AND (
            NEW.status <> 'aktif'
            OR NEW.role <> 'sopir'
        )
    THEN
        CALL assert_no_active_trip(
            NULL, NULL, NULL, OLD.id
        );
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `verifikasi_pendidikan`
--

CREATE TABLE `verifikasi_pendidikan` (
  `id` int UNSIGNED NOT NULL,
  `user_id` int UNSIGNED NOT NULL,
  `category` enum('pelajar','mahasiswa') COLLATE utf8mb4_unicode_ci NOT NULL,
  `institution` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `student_number` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `document_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `document_mime` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `document_size` int UNSIGNED NOT NULL,
  `document_data` mediumblob NOT NULL,
  `status` enum('Menunggu','Disetujui','Ditolak','Dicabut') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Menunggu',
  `admin_note` text COLLATE utf8mb4_unicode_ci,
  `reviewed_by` int UNSIGNED DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `revoked_by` int UNSIGNED DEFAULT NULL,
  `revoked_at` datetime DEFAULT NULL,
  `revoke_reason` text COLLATE utf8mb4_unicode_ci,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `verifikasi_pendidikan`
--

-- Private records excluded from public snapshot: verifikasi_pendidikan

--
-- Triggers `verifikasi_pendidikan`
--
DELIMITER $$
CREATE TRIGGER `notify_verification_update` AFTER UPDATE ON `verifikasi_pendidikan` FOR EACH ROW INSERT INTO notifikasi (
    user_id,
    type,
    title,
    message,
    reference_id
)
SELECT
    NEW.user_id,
    'verifikasi',

    CASE NEW.status
        WHEN 'Disetujui' THEN 'Verifikasi pendidikan disetujui'
        WHEN 'Ditolak' THEN 'Verifikasi pendidikan ditolak'
        WHEN 'Dicabut' THEN 'Verifikasi pendidikan dicabut'
    END,

    CASE NEW.status
        WHEN 'Disetujui' THEN
            CONCAT(
                'Selamat! Verifikasi ',
                NEW.category,
                ' kamu telah disetujui. Kamu mendapatkan hak tarif khusus pendidikan.'
            )

        WHEN 'Ditolak' THEN
            CONCAT(
                'Pengajuan verifikasi ditolak. Alasan: ',
                COALESCE(NEW.admin_note, '-')
            )

        WHEN 'Dicabut' THEN
            CONCAT(
                'Verifikasi pendidikan kamu telah dicabut. Alasan: ',
                COALESCE(NEW.revoke_reason, '-')
            )
    END,

    CAST(NEW.id AS CHAR)

WHERE OLD.status <> NEW.status
AND NEW.status IN (
    'Disetujui',
    'Ditolak',
    'Dicabut'
)
$$
DELIMITER ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `auth_sessions`
--
ALTER TABLE `auth_sessions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `token_hash` (`token_hash`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `email_otps`
--
ALTER TABLE `email_otps`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `halte`
--
ALTER TABLE `halte`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `informasi`
--
ALTER TABLE `informasi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `jadwal`
--
ALTER TABLE `jadwal`
  ADD PRIMARY KEY (`id`),
  ADD KEY `route_id` (`route_id`),
  ADD KEY `vehicle_id` (`vehicle_id`),
  ADD KEY `driver_id` (`driver_id`);

--
-- Indexes for table `jadwal_hari`
--
ALTER TABLE `jadwal_hari`
  ADD PRIMARY KEY (`schedule_id`,`day`);

--
-- Indexes for table `kendaraan`
--
ALTER TABLE `kendaraan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `plate_number` (`plate_number`);

--
-- Indexes for table `kode_pendamping`
--
ALTER TABLE `kode_pendamping`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `kode_pendamping_token_hash_unique` (`token_hash`);

--
-- Indexes for table `masukan`
--
ALTER TABLE `masukan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `responded_by` (`responded_by`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notifikasi`
--
ALTER TABLE `notifikasi`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_notifikasi_user` (`user_id`,`is_read`);

--
-- Indexes for table `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `pembayaran_order_id_unique` (`order_id`),
  ADD UNIQUE KEY `pembayaran_provider_order_id_unique` (`provider_order_id`),
  ADD UNIQUE KEY `pembayaran_transaction_id_unique` (`transaction_id`);

--
-- Indexes for table `perjalanan`
--
ALTER TABLE `perjalanan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_daily_trip` (`schedule_id`,`service_date`),
  ADD KEY `route_id` (`route_id`),
  ADD KEY `vehicle_id` (`vehicle_id`),
  ADD KEY `driver_id` (`driver_id`),
  ADD KEY `last_stop_id` (`last_stop_id`);

--
-- Indexes for table `pesanan`
--
ALTER TABLE `pesanan`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `pesanan_user_id_request_key_unique` (`user_id`,`request_key`),
  ADD KEY `pesanan_schedule_id_service_date_index` (`schedule_id`,`service_date`),
  ADD KEY `pesanan_trip_id_foreign` (`trip_id`),
  ADD KEY `pesanan_origin_id_foreign` (`origin_id`),
  ADD KEY `pesanan_destination_id_foreign` (`destination_id`);

--
-- Indexes for table `rute`
--
ALTER TABLE `rute`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `rute_halte`
--
ALTER TABLE `rute_halte`
  ADD PRIMARY KEY (`route_id`,`stop_id`),
  ADD UNIQUE KEY `route_id` (`route_id`,`urutan`),
  ADD KEY `stop_id` (`stop_id`);

--
-- Indexes for table `tarif`
--
ALTER TABLE `tarif`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `category` (`category`),
  ADD UNIQUE KEY `tarif_label_unique` (`label`);

--
-- Indexes for table `tiket`
--
ALTER TABLE `tiket`
  ADD PRIMARY KEY (`code`),
  ADD KEY `tiket_order_id_foreign` (`order_id`),
  ADD KEY `tiket_passenger_id_foreign` (`passenger_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `verifikasi_pendidikan`
--
ALTER TABLE `verifikasi_pendidikan`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_verifikasi_user` (`user_id`),
  ADD KEY `idx_verifikasi_status` (`status`),
  ADD KEY `reviewed_by` (`reviewed_by`),
  ADD KEY `revoked_by` (`revoked_by`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `auth_sessions`
--
ALTER TABLE `auth_sessions`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `email_otps`
--
ALTER TABLE `email_otps`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `masukan`
--
ALTER TABLE `masukan`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `notifikasi`
--
ALTER TABLE `notifikasi`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pembayaran`
--
ALTER TABLE `pembayaran`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `perjalanan`
--
ALTER TABLE `perjalanan`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `pesanan`
--
ALTER TABLE `pesanan`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `tarif`
--
ALTER TABLE `tarif`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `verifikasi_pendidikan`
--
ALTER TABLE `verifikasi_pendidikan`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `auth_sessions`
--
ALTER TABLE `auth_sessions`
  ADD CONSTRAINT `auth_sessions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `email_otps`
--
ALTER TABLE `email_otps`
  ADD CONSTRAINT `email_otps_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `informasi`
--
ALTER TABLE `informasi`
  ADD CONSTRAINT `informasi_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `jadwal`
--
ALTER TABLE `jadwal`
  ADD CONSTRAINT `jadwal_ibfk_1` FOREIGN KEY (`route_id`) REFERENCES `rute` (`id`),
  ADD CONSTRAINT `jadwal_ibfk_2` FOREIGN KEY (`vehicle_id`) REFERENCES `kendaraan` (`id`),
  ADD CONSTRAINT `jadwal_ibfk_3` FOREIGN KEY (`driver_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `jadwal_hari`
--
ALTER TABLE `jadwal_hari`
  ADD CONSTRAINT `jadwal_hari_ibfk_1` FOREIGN KEY (`schedule_id`) REFERENCES `jadwal` (`id`);

--
-- Constraints for table `kode_pendamping`
--
ALTER TABLE `kode_pendamping`
  ADD CONSTRAINT `kode_pendamping_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `masukan`
--
ALTER TABLE `masukan`
  ADD CONSTRAINT `masukan_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `masukan_ibfk_2` FOREIGN KEY (`responded_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `notifikasi`
--
ALTER TABLE `notifikasi`
  ADD CONSTRAINT `notifikasi_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `pembayaran`
--
ALTER TABLE `pembayaran`
  ADD CONSTRAINT `pembayaran_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `pesanan` (`id`);

--
-- Constraints for table `perjalanan`
--
ALTER TABLE `perjalanan`
  ADD CONSTRAINT `perjalanan_ibfk_1` FOREIGN KEY (`schedule_id`) REFERENCES `jadwal` (`id`),
  ADD CONSTRAINT `perjalanan_ibfk_2` FOREIGN KEY (`route_id`) REFERENCES `rute` (`id`),
  ADD CONSTRAINT `perjalanan_ibfk_3` FOREIGN KEY (`vehicle_id`) REFERENCES `kendaraan` (`id`),
  ADD CONSTRAINT `perjalanan_ibfk_4` FOREIGN KEY (`driver_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `perjalanan_ibfk_5` FOREIGN KEY (`last_stop_id`) REFERENCES `halte` (`id`);

--
-- Constraints for table `pesanan`
--
ALTER TABLE `pesanan`
  ADD CONSTRAINT `pesanan_destination_id_foreign` FOREIGN KEY (`destination_id`) REFERENCES `halte` (`id`),
  ADD CONSTRAINT `pesanan_origin_id_foreign` FOREIGN KEY (`origin_id`) REFERENCES `halte` (`id`),
  ADD CONSTRAINT `pesanan_schedule_id_foreign` FOREIGN KEY (`schedule_id`) REFERENCES `jadwal` (`id`),
  ADD CONSTRAINT `pesanan_trip_id_foreign` FOREIGN KEY (`trip_id`) REFERENCES `perjalanan` (`id`),
  ADD CONSTRAINT `pesanan_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `rute_halte`
--
ALTER TABLE `rute_halte`
  ADD CONSTRAINT `rute_halte_ibfk_1` FOREIGN KEY (`route_id`) REFERENCES `rute` (`id`),
  ADD CONSTRAINT `rute_halte_ibfk_2` FOREIGN KEY (`stop_id`) REFERENCES `halte` (`id`);

--
-- Constraints for table `tiket`
--
ALTER TABLE `tiket`
  ADD CONSTRAINT `tiket_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `pesanan` (`id`),
  ADD CONSTRAINT `tiket_passenger_id_foreign` FOREIGN KEY (`passenger_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `verifikasi_pendidikan`
--
ALTER TABLE `verifikasi_pendidikan`
  ADD CONSTRAINT `verifikasi_pendidikan_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `verifikasi_pendidikan_ibfk_2` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `verifikasi_pendidikan_ibfk_3` FOREIGN KEY (`revoked_by`) REFERENCES `users` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
