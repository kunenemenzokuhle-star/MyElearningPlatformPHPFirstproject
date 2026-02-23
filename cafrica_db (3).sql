-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:4306
-- Generation Time: Feb 23, 2026 at 11:54 AM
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
-- Database: `cafrica_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int(11) NOT NULL,
  `fullname` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` enum('SuperAdmin','Editor') DEFAULT 'Editor',
  `profile_pic` varchar(255) DEFAULT 'default-avatar.png',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `fullname`, `email`, `password`, `role`, `profile_pic`, `created_at`) VALUES
(1, 'Super Admin', 'admin@cafrica.com', '$2y$10$qbkfxT0cQRsa0/rXlDvZOeWHShiM3i0PgK.gYqmUkOunTfNtp7G7S', 'SuperAdmin', '1770538614_1692084514491.jpg', '2026-02-08 08:00:29'),
(2, 'Adminstrator', 'menzo@gmail.com', '$2y$10$t0Hgt6v24IWPAcNfiLuw.OtaojGX6h0KnLYLM6JV0I.R3trQ7Hq0C', 'Editor', 'default-avatar.png', '2026-02-08 12:05:55');

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `id` int(11) NOT NULL,
  `student_id` int(11) DEFAULT NULL,
  `tutor_id` int(11) DEFAULT NULL,
  `topic` varchar(255) DEFAULT NULL,
  `session_date` date DEFAULT NULL,
  `session_time` time DEFAULT NULL,
  `status` enum('pending','confirmed','cancelled') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `icon_image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

CREATE TABLE `contact_messages` (
  `id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `subject` varchar(200) DEFAULT NULL,
  `message` text NOT NULL,
  `status` enum('unread','read') DEFAULT 'unread',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact_messages`
--

INSERT INTO `contact_messages` (`id`, `full_name`, `email`, `subject`, `message`, `status`, `created_at`) VALUES
(1, 'Mayo', 'mayo@gmail.com', 'warning', 'do not copy', 'unread', '2026-02-06 12:07:30'),
(2, 'Siciniseko Menzi Kunene', 'ksiciniseko@gmail.com', 'complain', 'i cant login', 'unread', '2026-02-15 07:35:57'),
(3, 'Siciniseko Menzi Kunene', 'ksiciniseko@gmail.com', 'warning', 'secure my data', 'unread', '2026-02-15 07:39:23'),
(4, 'Siciniseko Menzi Kunene', 'ksiciniseko@gmail.com', 'warning', 'please provide more', 'unread', '2026-02-15 07:43:40'),
(5, 'Siciniseko Menzi Kunene', 'ksiciniseko@gmail.com', 'exam', 'i want past papers', 'unread', '2026-02-18 08:20:10'),
(6, 'Siciniseko Menzi Kunene', 'sicinisekokunene77@gmail.com', 'Accountin paper 1', 'answe', 'unread', '2026-02-18 08:37:48'),
(7, 'Siciniseko Menzi Kunene', 'sicinisekokunene77@gmail.com', 'Accountin paper 1', 'why', 'unread', '2026-02-20 07:38:36');

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

CREATE TABLE `courses` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `category_id` int(11) DEFAULT NULL,
  `instructor_id` int(11) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT 0.00,
  `description` text DEFAULT NULL,
  `status` enum('pending','approved','rejected') DEFAULT 'pending',
  `course_image` varchar(255) DEFAULT NULL,
  `video_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `donations`
--

CREATE TABLE `donations` (
  `id` int(11) NOT NULL,
  `donor_name` varchar(100) DEFAULT NULL,
  `donor_email` varchar(100) DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `status` enum('pending','completed') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `donations`
--

INSERT INTO `donations` (`id`, `donor_name`, `donor_email`, `amount`, `message`, `payment_method`, `status`, `created_at`) VALUES
(1, 'Menzokuhle', 'menzo@gmail.com', NULL, NULL, 'MTN MoMo', 'pending', '2026-02-08 08:45:45'),
(3, 'menzi', 'menzi@gmail.com', 0.00, NULL, 'MTN MoMo', 'pending', '2026-02-08 09:27:54'),
(5, 'Menzo', 'ksiciniseko@gmail.com', 0.00, NULL, 'MTN MoMo', 'pending', '2026-02-15 07:06:36'),
(6, 'Menzo', 'kunenesiciniseko@gmail.com', 200.00, NULL, 'MTN MoMo', 'pending', '2026-02-15 07:14:33'),
(7, 'soko', 'kunenesiciniseko@gmail.com', 70.00, NULL, 'MTN MoMo', 'pending', '2026-02-15 07:25:51'),
(8, '', '', NULL, NULL, NULL, 'pending', '2026-02-22 11:50:10'),
(9, 'menzi', 'ksiciniseko@gmail.com', 8000.00, 'support', NULL, '', '2026-02-22 11:56:49'),
(10, 'menzi', 'ksiciniseko@gmail.com', 500.00, 'support kids', NULL, '', '2026-02-22 11:58:37'),
(11, 'menzi', 'ksiciniseko@gmail.com', 700.00, 'support', NULL, '', '2026-02-22 12:04:51');

-- --------------------------------------------------------

--
-- Table structure for table `messages`
--

CREATE TABLE `messages` (
  `id` int(11) NOT NULL,
  `sender_id` int(11) NOT NULL,
  `message_text` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `newsletter_subscribers`
--

CREATE TABLE `newsletter_subscribers` (
  `id` int(11) NOT NULL,
  `user_email` varchar(255) NOT NULL,
  `subscribed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `newsletter_subscribers`
--

INSERT INTO `newsletter_subscribers` (`id`, `user_email`, `subscribed_at`) VALUES
(1, 'menzi@gmail.com', '2026-02-03 08:27:27'),
(4, 'mthobii@gmail.com', '2026-02-03 13:40:02'),
(23, 'ksiciniseko@gmail.com', '2026-02-23 09:34:27');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `id` int(11) NOT NULL,
  `order_code` varchar(20) NOT NULL,
  `customer_name` varchar(100) NOT NULL,
  `customer_email` varchar(100) NOT NULL,
  `customer_phone` varchar(20) NOT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `worksheet_names` text NOT NULL,
  `payment_status` enum('Pending','Paid','Cancelled') DEFAULT 'Pending',
  `payment_method` varchar(50) DEFAULT NULL,
  `proof_screenshot` varchar(255) DEFAULT NULL,
  `payment_method_type` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`id`, `order_code`, `customer_name`, `customer_email`, `customer_phone`, `total_amount`, `worksheet_names`, `payment_status`, `payment_method`, `proof_screenshot`, `payment_method_type`, `created_at`) VALUES
(1, 'CAF8785', 'Lulu figuredo', 'ksiciniseko@gmail.com', '79526350', 38.00, 'Geography, Accountin paper 1', 'Pending', NULL, NULL, NULL, '2026-02-22 10:31:54'),
(2, 'CAF4136', 'Lulu figuredo', 'ksiciniseko@gmail.com', '79526350', 38.00, 'Geography, Accountin paper 1', 'Pending', NULL, NULL, NULL, '2026-02-22 10:37:24'),
(3, 'CAF1606', 'Lulu figuredo', 'ksiciniseko@gmail.com', '79526350', 38.00, 'Geography, Accountin paper 1', 'Pending', NULL, NULL, NULL, '2026-02-22 10:38:27'),
(4, 'CAF3811', 'Lulu figuredo', 'ksiciniseko@gmail.com', '79526350', 38.00, 'Geography, Accountin paper 1', 'Pending', NULL, NULL, NULL, '2026-02-22 10:40:21'),
(5, 'CAF2733', 'Lulu figuredo', 'ksiciniseko@gmail.com', '79526350', 38.00, 'Geography, Accountin paper 1', 'Pending', NULL, 'uploads/proofs/Proof_CAF2733_20260222_114559.png', NULL, '2026-02-22 10:43:28'),
(6, 'CAF4259', 'Lulu figuredo', 'ksiciniseko@gmail.com', '79526350', 48.00, 'Geography, Accountin paper 1', 'Pending', NULL, NULL, NULL, '2026-02-22 10:47:18'),
(7, 'CAF3561', 'Melusi figuredo', 'ksiciniseko@gmail.com', '79526350', 48.00, 'Geography, Accountin paper 1', 'Pending', NULL, 'uploads/proofs/Proof_CAF3561_1771758457.jpg', NULL, '2026-02-22 11:01:34'),
(8, 'CAF7004', 'Gca Dlamini', 'ksiciniseko@gmail.com', '79526348', 58.00, 'Geography, Accountin paper 1, ICT', 'Pending', NULL, 'uploads/proofs/Proof_CAF7004_1771758637.png', NULL, '2026-02-22 11:10:05'),
(9, 'CAF7131', 'Mayo Dlamini', 'ksiciniseko@gmail.com', '76896870', 58.00, 'Geography, Accountin paper 1, ICT', 'Pending', NULL, 'uploads/proofs/Proof_CAF7131_1771759128.png', NULL, '2026-02-22 11:18:10'),
(10, 'CAF6392', 'Melusi figuredo', 'ksiciniseko@gmail.com', '76896870', 108.00, 'Geography, Accountin paper 1, ICT', 'Pending', NULL, 'uploads/proofs/Proof_CAF6392_1771759606.png', NULL, '2026-02-22 11:26:11'),
(11, 'CAF7562', 'Lulu figuredo', 'ksiciniseko@gmail.com', '79526350', 130.00, 'Geography, Accountin paper 1, ICT', 'Pending', NULL, 'uploads/proofs/Proof_CAF7562_1771760532.png', NULL, '2026-02-22 11:41:33'),
(12, 'CAF4088', 'meluleki gamedze', 'ksiciniseko@gmail.com', '79526348', 152.00, 'Geography, Accountin paper 1, ICT', 'Pending', NULL, 'uploads/proofs/Proof_CAF4088_1771762032.png', NULL, '2026-02-22 12:06:26');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `id` int(11) NOT NULL,
  `email` varchar(100) NOT NULL,
  `passcode` varchar(6) NOT NULL,
  `expires_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `password_resets`
--

INSERT INTO `password_resets` (`id`, `email`, `passcode`, `expires_at`) VALUES
(5, 'kunenesiciniseko@gmail.com', '377367', '2026-02-15 12:40:06'),
(6, 'ksiciniseko@gmail.com', '117186', '2026-02-19 11:46:36');

-- --------------------------------------------------------

--
-- Table structure for table `past_papers`
--

CREATE TABLE `past_papers` (
  `id` int(11) NOT NULL,
  `subject_name` varchar(255) NOT NULL,
  `year` int(4) NOT NULL,
  `level` enum('Grade 7SPC','Form3/JC','Form5/EGCSE','IGCSE','A Levels','GCSE') NOT NULL,
  `category` enum('Past Paper','Marking Scheme','Syllabus','Study Guide') NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `past_papers`
--

INSERT INTO `past_papers` (`id`, `subject_name`, `year`, `level`, `category`, `price`, `file_path`, `created_at`) VALUES
(3, 'Geography', 2022, 'Form5/EGCSE', 'Past Paper', 7.00, '1770552134_Geography.pdf', '2026-02-08 12:02:14'),
(4, 'ICT', 2025, 'Form5/EGCSE', 'Past Paper', 10.00, '1770552954_ICT.pdf', '2026-02-08 12:15:55'),
(5, 'Accountin paper 1', 2025, 'Form5/EGCSE', 'Past Paper', 5.00, '1771157041_Accountin_paper_1.pdf', '2026-02-15 12:04:01');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `transaction_id` varchar(255) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `status` enum('pending','successful','failed') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchases`
--

CREATE TABLE `purchases` (
  `id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `item_name` varchar(255) NOT NULL,
  `type` varchar(50) DEFAULT 'paper',
  `amount` decimal(10,2) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `purchase_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `registered_schools`
--

CREATE TABLE `registered_schools` (
  `id` int(11) NOT NULL,
  `school_name` varchar(150) NOT NULL,
  `school_email` varchar(100) NOT NULL,
  `school_phone` varchar(20) NOT NULL,
  `school_location` varchar(150) NOT NULL,
  `nearest_town` varchar(100) NOT NULL,
  `postal_address` text NOT NULL,
  `registration_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `registered_schools`
--

INSERT INTO `registered_schools` (`id`, `school_name`, `school_email`, `school_phone`, `school_location`, `nearest_town`, `postal_address`, `registration_date`) VALUES
(1, 'Manzini high schoo', 'kunenesiciniseko@gmail.com', '+26876869188', 'manzini ', 'Manzini', 'p.o box 45', '2026-02-04 12:16:54'),
(2, 'siteki high school', 'sitekihighschool@gmail.com', '+268n79675687', 'Lubombo', 'Siteki', 'P.O.Box 34 Siteki', '2026-02-07 08:59:58');

-- --------------------------------------------------------

--
-- Table structure for table `registertbl`
--

CREATE TABLE `registertbl` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(20) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `schools`
--

CREATE TABLE `schools` (
  `id` int(11) NOT NULL,
  `school_name` varchar(255) NOT NULL,
  `school_email` varchar(255) NOT NULL,
  `school_phone` varchar(50) DEFAULT NULL,
  `school_location` varchar(255) DEFAULT NULL,
  `nearest_town` varchar(100) DEFAULT NULL,
  `postal_address` text DEFAULT NULL,
  `registration_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `schools`
--

INSERT INTO `schools` (`id`, `school_name`, `school_email`, `school_phone`, `school_location`, `nearest_town`, `postal_address`, `registration_date`) VALUES
(3, 'Melo high school', 'melo@gmail.com', '909877655', 'manzini ', 'Manzini', 'p.o box 45', '2026-02-14 10:29:05'),
(10, 'siciniseko high school', 'sicinisekokunene77@gmail.com', '+26876869188', 'manzini ', 'Manzini', 'Manzini, Matsapha Mahlabatsini', '2026-02-20 09:58:39'),
(11, 'siciniseko high school', 'ksiciniseko@gmail.com', '+26876869188', 'manzini ', 'Manzini', 'p.o box 567', '2026-02-20 11:35:10');

-- --------------------------------------------------------

--
-- Table structure for table `subscribers`
--

CREATE TABLE `subscribers` (
  `id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `subscribed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tutor_bookings`
--

CREATE TABLE `tutor_bookings` (
  `id` int(11) NOT NULL,
  `student_name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `subject` varchar(100) NOT NULL,
  `booking_datetime` datetime NOT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tutor_bookings`
--

INSERT INTO `tutor_bookings` (`id`, `student_name`, `email`, `phone`, `subject`, `booking_datetime`, `notes`, `created_at`) VALUES
(1, 'melon dlamini', 'ksiciniseko@gmail.com', '+268 7686 9188', 'Accounting', '2026-02-18 10:10:00', 'double creditor topic', '2026-02-15 08:10:21'),
(2, 'melokuhle', 'ksiciniseko@gmail.com', '+26876869188', 'English', '2026-02-21 10:11:00', 'friend letter', '2026-02-15 08:12:16'),
(3, 'melon dlamini', 'sicinisekokunene77@gmail.com', '76869188', 'Mathematics', '2026-02-07 10:33:00', 'mmmkk', '2026-02-18 08:33:42'),
(4, 'melon dlamini', 'ksiciniseko@gmail.com', '76869188', 'English', '2026-02-28 10:48:00', 'kkkk', '2026-02-18 08:48:56'),
(5, 'melokuhle', 'kunenesiciniseko@gmail.com', '79526261', 'Physics', '2026-02-28 11:57:00', 'check', '2026-02-20 09:57:44'),
(6, 'Menzo', 'ksiciniseko@gmail.com', '79526348', 'Mathematics', '2026-02-28 13:52:00', 'learn', '2026-02-21 11:53:03');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `role` enum('student','instructor','admin') DEFAULT 'student',
  `status` enum('active','pending','blocked') DEFAULT 'active',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` enum('student','instructor') NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `registered_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `phone`, `password`, `role`, `created_at`, `registered_at`) VALUES
(4, 'kusa', 'kusa@gmail.com', '78657894', '$2y$10$H6C9zhXOTnalemWSZ2ZaNeMMgWMDREpmg5ynO6XGa8RDV.TOOhU9e', 'instructor', '2026-02-08 07:05:28', '2026-02-18 12:10:47'),
(7, 'muzi mhlanga', 'muzi@gmail.com', '78976546', '$2y$10$BLcqifU63VfE4RttBOupqO6W7BwRAd8IDn8duHt7LK0Qf4uOjSHRC', 'student', '2026-02-15 09:20:53', '2026-02-18 12:10:47'),
(15, 'mula', 'mula@gmail.com', '76869188', '$2y$10$0HOqZyWEEUfiHwoof6h2w.9GP9Z/.ZSuegHk0uMwIAkKg7r/5ZInG', 'student', '2026-02-18 10:16:45', '2026-02-18 12:10:47'),
(16, 'messi', 'messi@gmail.com', '79123456', '$2y$10$Aqh3WRMcYrj2mcrVhXx.Fu3y/DREqUdJaQEBe7trp8J9ParkdvShe', 'instructor', '2026-02-18 10:40:26', '2026-02-18 12:10:47'),
(17, 'Kunene', 'ksiciniseko@gmail.com', '76869189', '$2y$10$Xiyb3E6Z20fCeZSZAjT/Mu6TICPiHmJPXIrKIGGcvPyd4ZeeW4MWa', 'student', '2026-02-19 10:31:07', '2026-02-19 10:31:07'),
(18, 'Siciniseko Menzi Kunene', 'sicinisekokunene77@gmail.com', '76869186', '$2y$10$1ySwtIIwN.Ve9HRn41FUmed6lDhCgrWlTmQYTBqsVgLU2kiVl/Qca', 'instructor', '2026-02-19 10:35:02', '2026-02-19 10:35:02'),
(19, 'muzo', 'muzo@gmail.com', '76869180', '$2y$10$RQtnM1ZTIcGVq1O9WqESL.h74xSzF71o57dbCdHB.VqK51Jtwgidi', 'instructor', '2026-02-19 10:36:28', '2026-02-19 10:36:28'),
(21, 'mula', 'ksiiciniseko@gmail.com', '79526348', '$2y$10$KwDQB6SBWwhSwkfG6If8QeN.8tPHfSjd7jiO/n4DeypBRYODTbrj.', 'student', '2026-02-21 11:56:53', '2026-02-21 11:56:53'),
(22, 'Lulu', 'lulu@gmail.com', '79526350', '$2y$10$lmXoDLgR5KiXz.FepNap/O47PAioB6XzJwFylrmVmYixOcvW6yhl6', 'student', '2026-02-22 08:26:26', '2026-02-22 08:26:26');

-- --------------------------------------------------------

--
-- Table structure for table `worksheets`
--

CREATE TABLE `worksheets` (
  `id` int(11) NOT NULL,
  `worksheet_name` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `year` int(4) NOT NULL,
  `category` enum('Business Worksheet','School Worksheet','Organisation Worksheet','Individual Worksheet') NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `worksheets`
--

INSERT INTO `worksheets` (`id`, `worksheet_name`, `description`, `year`, `category`, `price`, `file_path`, `created_at`) VALUES
(1, 'baby cuddling', '', 2026, 'Individual Worksheet', 5.00, '1770377212_baby_cuddling.pdf', '2026-02-06 11:26:52'),
(3, 'sylubus', '', 2026, 'School Worksheet', 7.00, '1770552195_AWS Certified Solutions Architect Official Study Guide ( PDFDrive ).pdf', '2026-02-08 12:03:15'),
(5, 'business plan', '', 2026, 'Business Worksheet', 34.00, '1771145365_Session 2.pdf', '2026-02-15 08:49:25');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `tutor_id` (`tutor_id`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `contact_messages`
--
ALTER TABLE `contact_messages`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category_id` (`category_id`),
  ADD KEY `instructor_id` (`instructor_id`);

--
-- Indexes for table `donations`
--
ALTER TABLE `donations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `messages`
--
ALTER TABLE `messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sender_id` (`sender_id`);

--
-- Indexes for table `newsletter_subscribers`
--
ALTER TABLE `newsletter_subscribers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_email` (`user_email`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_code` (`order_code`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `past_papers`
--
ALTER TABLE `past_papers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `transaction_id` (`transaction_id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `purchases`
--
ALTER TABLE `purchases`
  ADD PRIMARY KEY (`id`),
  ADD KEY `student_id` (`student_id`);

--
-- Indexes for table `registered_schools`
--
ALTER TABLE `registered_schools`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `registertbl`
--
ALTER TABLE `registertbl`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `schools`
--
ALTER TABLE `schools`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `school_email` (`school_email`);

--
-- Indexes for table `subscribers`
--
ALTER TABLE `subscribers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `tutor_bookings`
--
ALTER TABLE `tutor_bookings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `worksheets`
--
ALTER TABLE `worksheets`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `contact_messages`
--
ALTER TABLE `contact_messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `donations`
--
ALTER TABLE `donations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `messages`
--
ALTER TABLE `messages`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `newsletter_subscribers`
--
ALTER TABLE `newsletter_subscribers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `password_resets`
--
ALTER TABLE `password_resets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `past_papers`
--
ALTER TABLE `past_papers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `purchases`
--
ALTER TABLE `purchases`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `registered_schools`
--
ALTER TABLE `registered_schools`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `registertbl`
--
ALTER TABLE `registertbl`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `schools`
--
ALTER TABLE `schools`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `subscribers`
--
ALTER TABLE `subscribers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `tutor_bookings`
--
ALTER TABLE `tutor_bookings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `worksheets`
--
ALTER TABLE `worksheets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `bookings_ibfk_2` FOREIGN KEY (`tutor_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `courses`
--
ALTER TABLE `courses`
  ADD CONSTRAINT `courses_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`),
  ADD CONSTRAINT `courses_ibfk_2` FOREIGN KEY (`instructor_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `messages`
--
ALTER TABLE `messages`
  ADD CONSTRAINT `messages_ibfk_1` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `purchases`
--
ALTER TABLE `purchases`
  ADD CONSTRAINT `purchases_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
