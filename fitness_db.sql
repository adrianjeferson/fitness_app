-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 25, 2026 at 05:00 PM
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
-- Database: `fitness_app`
--

-- --------------------------------------------------------

--
-- Table structure for table `exercises`
--

CREATE TABLE `exercises` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `muscle_group` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `exercises`
--

INSERT INTO `exercises` (`id`, `name`, `description`, `muscle_group`, `created_at`) VALUES
(1, 'Bench Press', 'Chest exercise', 'Chest', '2026-03-18 09:59:15'),
(2, 'Squat', 'Leg exercise', 'Legs', '2026-03-18 09:59:15'),
(3, 'Lat Pulldown', 'Back exercise', 'Back', '2026-03-18 09:59:15'),
(4, 'Bicep Curl', 'Arm exercise', 'Arms', '2026-03-18 09:59:15'),
(5, 'Shoulder Press', 'Shoulder exercise', 'Shoulders', '2026-03-18 09:59:15');

-- --------------------------------------------------------

--
-- Table structure for table `sets`
--

CREATE TABLE `sets` (
  `id` int(11) NOT NULL,
  `workout_exercise_id` int(11) NOT NULL,
  `reps` int(11) NOT NULL,
  `weight` decimal(5,2) NOT NULL,
  `set_order` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sets`
--

INSERT INTO `sets` (`id`, `workout_exercise_id`, `reps`, `weight`, `set_order`) VALUES
(1, 1, 6, 20.00, 1),
(19, 16, 8, 50.00, 1),
(21, 19, 8, 150.00, 1),
(22, 20, 6, 50.00, 1),
(36, 38, 8, 40.00, 1),
(37, 38, 8, 40.00, 2),
(38, 41, 8, 45.00, 1),
(39, 41, 6, 45.00, 2),
(41, 42, 8, 50.00, 1);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password`, `created_at`) VALUES
(1, 'testuser1', 'testuser1@gmail.com', '$2y$10$kfbWNMQGYyjeeBBH9VCHKuD6K12AwqgI8o3yrLHLCIdIxlNJbc4Zq', '2026-03-18 13:05:21'),
(2, 'testuser2', 'testuser2@gmail.com', '$2y$10$1PA090gU35LFCbr9psCWJ.9NLTf/1MN3aLU3XUy1RXzZmZvOm13Ga', '2026-03-18 13:07:18');

-- --------------------------------------------------------

--
-- Table structure for table `workout_exercises`
--

CREATE TABLE `workout_exercises` (
  `id` int(11) NOT NULL,
  `workout_session_id` int(11) NOT NULL,
  `exercise_id` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `workout_exercises`
--

INSERT INTO `workout_exercises` (`id`, `workout_session_id`, `exercise_id`, `created_at`) VALUES
(1, 1, 1, '2026-03-18 13:05:52'),
(2, 3, 3, '2026-03-18 13:07:39'),
(3, 3, 4, '2026-03-18 13:07:52'),
(4, 4, 5, '2026-03-18 13:17:51'),
(5, 6, 2, '2026-03-18 14:33:47'),
(6, 8, 5, '2026-03-21 05:27:40'),
(7, 9, 5, '2026-03-21 05:28:03'),
(8, 10, 1, '2026-03-21 05:37:32'),
(9, 11, 1, '2026-03-21 05:48:09'),
(10, 12, 1, '2026-03-21 05:51:59'),
(11, 13, 1, '2026-03-21 05:53:06'),
(12, 14, 1, '2026-03-21 06:02:04'),
(13, 15, 5, '2026-03-21 06:02:20'),
(14, 18, 4, '2026-03-21 06:03:54'),
(15, 20, 1, '2026-03-21 06:12:48'),
(16, 21, 1, '2026-03-21 06:13:04'),
(17, 24, 1, '2026-03-21 06:16:56'),
(18, 25, 1, '2026-03-21 06:57:12'),
(19, 26, 2, '2026-03-21 06:58:47'),
(20, 27, 3, '2026-03-21 06:59:28'),
(21, 28, 1, '2026-03-22 05:06:15'),
(22, 29, 1, '2026-03-22 05:13:43'),
(23, 29, 5, '2026-03-22 05:14:06'),
(24, 31, 1, '2026-03-22 05:15:52'),
(25, 31, 4, '2026-03-22 05:16:07'),
(26, 32, 1, '2026-03-22 05:17:16'),
(27, 33, 4, '2026-03-22 05:17:54'),
(28, 34, 4, '2026-03-22 05:18:22'),
(29, 35, 4, '2026-03-22 05:23:46'),
(30, 35, 3, '2026-03-22 05:23:51'),
(31, 36, 2, '2026-03-22 05:25:20'),
(32, 37, 2, '2026-03-22 05:25:37'),
(33, 38, 5, '2026-03-22 05:35:23'),
(34, 39, 5, '2026-03-22 05:35:45'),
(35, 40, 1, '2026-03-22 05:39:45'),
(36, 41, 1, '2026-03-22 05:39:53'),
(37, 42, 4, '2026-03-22 05:40:29'),
(38, 43, 1, '2026-03-22 05:47:09'),
(39, 44, 1, '2026-03-22 05:47:16'),
(40, 28, 2, '2026-03-22 05:50:31'),
(41, 45, 3, '2026-03-24 07:23:09'),
(42, 45, 1, '2026-03-24 07:29:22'),
(43, 45, 2, '2026-03-24 07:29:24'),
(44, 46, 1, '2026-03-24 07:37:52');

-- --------------------------------------------------------

--
-- Table structure for table `workout_sessions`
--

CREATE TABLE `workout_sessions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `date` date NOT NULL,
  `start_time` datetime DEFAULT NULL,
  `end_time` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `workout_sessions`
--

INSERT INTO `workout_sessions` (`id`, `user_id`, `date`, `start_time`, `end_time`, `created_at`) VALUES
(1, 1, '2026-03-18', '2026-03-18 21:05:37', NULL, '2026-03-18 13:05:37'),
(2, 2, '2026-03-18', '2026-03-18 21:07:26', NULL, '2026-03-18 13:07:26'),
(3, 2, '2026-03-18', '2026-03-18 21:07:34', NULL, '2026-03-18 13:07:34'),
(4, 1, '2026-03-18', '2026-03-18 21:17:37', NULL, '2026-03-18 13:17:37'),
(5, 2, '2026-03-18', '2026-03-18 22:33:37', NULL, '2026-03-18 14:33:37'),
(6, 2, '2026-03-18', '2026-03-18 22:33:44', NULL, '2026-03-18 14:33:44'),
(7, 2, '2026-03-18', '2026-03-18 22:44:10', NULL, '2026-03-18 14:44:10'),
(8, 1, '2026-03-21', '2026-03-21 13:27:34', NULL, '2026-03-21 05:27:34'),
(9, 1, '2026-03-21', '2026-03-21 13:28:02', NULL, '2026-03-21 05:28:02'),
(10, 2, '2026-03-21', '2026-03-21 13:37:16', NULL, '2026-03-21 05:37:16'),
(11, 2, '2026-03-21', '2026-03-21 13:48:08', NULL, '2026-03-21 05:48:08'),
(12, 2, '2026-03-21', '2026-03-21 13:51:57', NULL, '2026-03-21 05:51:57'),
(13, 2, '2026-03-21', '2026-03-21 13:53:05', NULL, '2026-03-21 05:53:05'),
(14, 2, '2026-03-21', '2026-03-21 14:02:03', NULL, '2026-03-21 06:02:03'),
(15, 2, '2026-03-21', '2026-03-21 14:02:18', NULL, '2026-03-21 06:02:18'),
(16, 1, '2026-03-21', '2026-03-21 14:02:46', NULL, '2026-03-21 06:02:46'),
(17, 1, '2026-03-21', '2026-03-21 14:03:00', NULL, '2026-03-21 06:03:00'),
(18, 1, '2026-03-21', '2026-03-21 14:03:53', NULL, '2026-03-21 06:03:53'),
(19, 1, '2026-03-21', '2026-03-21 14:04:16', NULL, '2026-03-21 06:04:16'),
(20, 1, '2026-03-21', '2026-03-21 14:12:47', NULL, '2026-03-21 06:12:47'),
(21, 2, '2026-03-21', '2026-03-21 14:13:03', NULL, '2026-03-21 06:13:03'),
(22, 2, '2026-03-21', '2026-03-21 14:16:00', NULL, '2026-03-21 06:16:00'),
(23, 2, '2026-03-21', '2026-03-21 14:16:24', NULL, '2026-03-21 06:16:24'),
(24, 2, '2026-03-21', '2026-03-21 14:16:40', NULL, '2026-03-21 06:16:40'),
(25, 1, '2026-03-21', '2026-03-21 14:57:10', NULL, '2026-03-21 06:57:10'),
(26, 1, '2026-03-21', '2026-03-21 14:58:46', NULL, '2026-03-21 06:58:46'),
(27, 2, '2026-03-21', '2026-03-21 14:59:26', NULL, '2026-03-21 06:59:26'),
(28, 2, '2026-03-22', '2026-03-22 11:35:12', NULL, '2026-03-22 03:35:12'),
(29, 2, '2026-03-22', '2026-03-22 13:06:40', NULL, '2026-03-22 05:06:40'),
(30, 2, '2026-03-22', '2026-03-22 13:14:13', NULL, '2026-03-22 05:14:13'),
(31, 2, '2026-03-22', '2026-03-22 13:14:15', NULL, '2026-03-22 05:14:15'),
(32, 2, '2026-03-22', '2026-03-22 13:17:16', NULL, '2026-03-22 05:17:16'),
(33, 2, '2026-03-22', '2026-03-22 13:17:53', NULL, '2026-03-22 05:17:53'),
(34, 2, '2026-03-22', '2026-03-22 13:18:21', NULL, '2026-03-22 05:18:21'),
(35, 2, '2026-03-22', '2026-03-22 13:23:45', NULL, '2026-03-22 05:23:45'),
(36, 2, '2026-03-22', '2026-03-22 13:25:19', NULL, '2026-03-22 05:25:19'),
(37, 2, '2026-03-22', '2026-03-22 13:25:31', NULL, '2026-03-22 05:25:31'),
(38, 2, '2026-03-22', '2026-03-22 13:35:20', NULL, '2026-03-22 05:35:20'),
(39, 2, '2026-03-22', '2026-03-22 13:35:44', NULL, '2026-03-22 05:35:44'),
(40, 2, '2026-03-22', '2026-03-22 13:39:44', NULL, '2026-03-22 05:39:44'),
(41, 2, '2026-03-22', '2026-03-22 13:39:52', NULL, '2026-03-22 05:39:52'),
(42, 2, '2026-03-22', '2026-03-22 13:40:26', NULL, '2026-03-22 05:40:26'),
(43, 1, '2026-03-22', '2026-03-22 13:47:06', NULL, '2026-03-22 05:47:06'),
(44, 1, '2026-03-22', '2026-03-22 13:47:15', NULL, '2026-03-22 05:47:15'),
(45, 1, '2026-03-24', NULL, NULL, '2026-03-24 07:22:59'),
(46, 2, '2026-03-24', NULL, NULL, '2026-03-24 07:36:05');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `exercises`
--
ALTER TABLE `exercises`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sets`
--
ALTER TABLE `sets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_workout_exercise_id` (`workout_exercise_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `workout_exercises`
--
ALTER TABLE `workout_exercises`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_session_id` (`workout_session_id`),
  ADD KEY `idx_exercise_id` (`exercise_id`);

--
-- Indexes for table `workout_sessions`
--
ALTER TABLE `workout_sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user_id` (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `exercises`
--
ALTER TABLE `exercises`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `sets`
--
ALTER TABLE `sets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=42;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `workout_exercises`
--
ALTER TABLE `workout_exercises`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=45;

--
-- AUTO_INCREMENT for table `workout_sessions`
--
ALTER TABLE `workout_sessions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `sets`
--
ALTER TABLE `sets`
  ADD CONSTRAINT `sets_ibfk_1` FOREIGN KEY (`workout_exercise_id`) REFERENCES `workout_exercises` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `workout_exercises`
--
ALTER TABLE `workout_exercises`
  ADD CONSTRAINT `workout_exercises_ibfk_1` FOREIGN KEY (`workout_session_id`) REFERENCES `workout_sessions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `workout_exercises_ibfk_2` FOREIGN KEY (`exercise_id`) REFERENCES `exercises` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `workout_sessions`
--
ALTER TABLE `workout_sessions`
  ADD CONSTRAINT `workout_sessions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
