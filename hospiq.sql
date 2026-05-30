-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: May 30, 2026 at 04:41 PM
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
-- Database: `hospiq`
--

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

CREATE TABLE `appointments` (
  `id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `doctor_id` int(11) NOT NULL,
  `hospital_id` int(11) NOT NULL,
  `slot_id` int(11) NOT NULL,
  `appointment_date` date NOT NULL,
  `appointment_time` time NOT NULL,
  `consultation_type` enum('in_person','video_call') DEFAULT 'in_person',
  `status` enum('pending','accepted','rejected','rescheduled','completed','cancelled') DEFAULT 'pending',
  `reschedule_reason` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `illness_name` varchar(255) NOT NULL DEFAULT '',
  `illness_description` text DEFAULT NULL,
  `precautions` text DEFAULT NULL,
  `doctor_advice` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointments`
--

INSERT INTO `appointments` (`id`, `patient_id`, `doctor_id`, `hospital_id`, `slot_id`, `appointment_date`, `appointment_time`, `consultation_type`, `status`, `reschedule_reason`, `created_at`, `updated_at`, `illness_name`, `illness_description`, `precautions`, `doctor_advice`) VALUES
(2, 4, 4, 5, 13, '2026-05-21', '09:00:00', '', 'completed', NULL, '2026-05-21 17:32:20', '2026-05-22 18:26:11', '', NULL, NULL, 'take medicine '),
(3, 4, 4, 5, 18, '2026-05-21', '11:30:00', '', 'cancelled', NULL, '2026-05-21 18:14:02', '2026-05-22 17:20:33', '', NULL, NULL, NULL),
(4, 4, 4, 5, 104, '2026-05-23', '14:30:00', 'in_person', 'completed', NULL, '2026-05-22 19:40:46', '2026-05-27 04:40:52', '', '', '', NULL),
(5, 4, 4, 5, 76, '2026-05-26', '10:30:00', 'in_person', 'completed', NULL, '2026-05-25 18:59:04', '2026-05-27 09:22:16', '', '', '', NULL),
(6, 4, 5, 6, 130, '2026-05-26', '09:30:00', 'in_person', 'completed', NULL, '2026-05-25 19:43:06', '2026-05-25 19:44:51', 'fever', 'high fever', 'paracetamol', NULL),
(7, 1, 5, 6, 148, '2026-05-26', '16:00:00', 'in_person', 'cancelled', NULL, '2026-05-26 08:51:26', '2026-05-27 18:26:37', 'test 2', 'test 2', 'tester 2', NULL),
(8, 4, 4, 5, 173, '2026-05-27', '23:30:00', 'in_person', 'accepted', NULL, '2026-05-27 17:54:32', '2026-05-27 17:54:58', '', '', '', NULL),
(9, 4, 4, 5, 259, '2026-06-01', '23:30:00', 'in_person', 'rescheduled', 'no feeling well', '2026-05-27 18:05:47', '2026-05-30 07:25:18', '', '', '', NULL),
(10, 4, 5, 6, 140, '2026-05-27', '16:00:00', 'in_person', 'cancelled', NULL, '2026-05-27 18:10:45', '2026-05-27 18:11:23', '', '', '', NULL),
(11, 4, 5, 6, 140, '2026-05-27', '16:00:00', 'in_person', 'cancelled', NULL, '2026-05-27 18:12:15', '2026-05-27 18:25:42', '', '', '', NULL),
(12, 4, 5, 6, 141, '2026-05-28', '15:30:00', 'in_person', 'accepted', NULL, '2026-05-27 18:50:28', '2026-05-27 18:51:13', '', '', '', NULL),
(13, 4, 6, 7, 196, '2026-05-29', '09:30:00', 'in_person', 'completed', NULL, '2026-05-29 09:07:22', '2026-05-29 09:08:10', '', '', '', NULL),
(14, 4, 6, 7, 200, '2026-05-29', '14:00:00', 'in_person', 'completed', NULL, '2026-05-29 09:34:12', '2026-05-29 10:31:06', 'not well', 'need of water', 'Colgate ', 'need to take medicine '),
(15, 10, 7, 8, 208, '2026-05-29', '16:00:00', 'in_person', 'completed', NULL, '2026-05-29 10:33:55', '2026-05-29 10:38:10', 'fc1', 'fc1', 'fc1', 'take fir'),
(16, 4, 4, 5, 116, '2026-05-30', '15:00:00', 'in_person', 'completed', NULL, '2026-05-30 12:07:30', '2026-05-30 12:08:40', 'not feeling well', 'full fever', 'dolo', 'need to meet him');

-- --------------------------------------------------------

--
-- Table structure for table `auth_tokens`
--

CREATE TABLE `auth_tokens` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `token` text NOT NULL,
  `expires_at` datetime NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `auth_tokens`
--

INSERT INTO `auth_tokens` (`id`, `user_id`, `token`, `expires_at`, `created_at`) VALUES
(1, 1, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoxLCJlbWFpbCI6Im1AZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3Nzk5MDY5MDR9.p-tMBmr9T3H2VkEzYBz48AGME9FEFHtiopSVBvLveW8', '2026-05-27 20:35:04', '2026-05-20 18:35:04'),
(2, 1, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiMSIsImVtYWlsIjoibUBnLmMiLCJyb2xlIjoicGF0aWVudCIsImV4cCI6MTc3OTkwNzM2Nn0.xit6azs2FOEjYJsGhG9ZNvP2fnrEtXwOcMKOo6HAaKU', '2026-05-27 20:42:46', '2026-05-20 18:42:46'),
(3, 1, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiMSIsImVtYWlsIjoibUBnLmMiLCJyb2xlIjoicGF0aWVudCIsImV4cCI6MTc3OTk3NTcxNH0.qS6xIogohXvatlpy3TwOuicKyl9h7_LXMV3xLR329Ew', '2026-05-28 15:41:54', '2026-05-21 13:41:54'),
(4, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjo0LCJlbWFpbCI6Im0xQGcuYyIsInJvbGUiOiJwYXRpZW50IiwiZXhwIjoxNzc5OTg1NTM1fQ.z1-6Het-LWyiXt4Fy8M9hsGvH6V0qzz81qzk4X_KH1M', '2026-05-28 18:25:35', '2026-05-21 16:25:35'),
(5, 5, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjo1LCJlbWFpbCI6ImRAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc3OTk4NjkwOH0.yUm1lXPOL-gHlzq3UkN1vb1Y5yGiR6eDCZZXw5a2MO8', '2026-05-28 18:48:28', '2026-05-21 16:48:28'),
(6, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3Nzk5ODc2OTV9.d43zCEuzrBf0X_3Yj8WXtFiK_fg9fdaDiNobaCg_Dgw', '2026-05-28 19:01:35', '2026-05-21 17:01:35'),
(7, 5, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNSIsImVtYWlsIjoiZEBnLmMiLCJyb2xlIjoiZG9jdG9yIiwiZXhwIjoxNzc5OTg3OTI3fQ.hlNKnbsDZrr38YKD05QNP4IbiO5e2t62B4tyGpR0mI4', '2026-05-28 19:05:27', '2026-05-21 17:05:27'),
(8, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3Nzk5ODkyMTR9.vLk9Q82osnyMQaYn5UNRnsJkv5vxcZNyAFFU0jvPBpg', '2026-05-28 19:26:54', '2026-05-21 17:26:54'),
(9, 6, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjo2LCJlbWFpbCI6ImQyQGcuYyIsInJvbGUiOiJkb2N0b3IiLCJleHAiOjE3Nzk5ODk0MTZ9.aeQ_evVI-niWAIFFZ6SvX0Uei0yxtaIUiymb2733ki4', '2026-05-28 19:30:16', '2026-05-21 17:30:16'),
(10, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3Nzk5ODk0NTV9.dUBwgwCE1-KkCXQ7B54Fsqhc4wXRq20vktOxVzG3TY0', '2026-05-28 19:30:55', '2026-05-21 17:30:55'),
(11, 6, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNiIsImVtYWlsIjoiZDJAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc3OTk4OTU3NH0.5F2xmX_ou44FKBZIstW-qNuGrUls9E-KmOobDjxkAPE', '2026-05-28 19:32:54', '2026-05-21 17:32:54'),
(12, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3Nzk5ODk2NjN9.IzkWRD0pRo145A-x1q59TJmU9B3-Od_TZpBd4l4VTUM', '2026-05-28 19:34:23', '2026-05-21 17:34:23'),
(13, 6, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNiIsImVtYWlsIjoiZDJAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc3OTk5MjEzMn0.7ZJpo5PWztyrO4Bi9vYg1JXC5hlvIlxQTf-1NRLcqnI', '2026-05-28 20:15:32', '2026-05-21 18:15:32'),
(14, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3Nzk5OTQ5MzN9.lcwvpjWXnt8wyLqJPjUP8jDu-2ZCoS3Mel1cRysaDtc', '2026-05-28 21:02:13', '2026-05-21 19:02:13'),
(15, 6, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNiIsImVtYWlsIjoiZDJAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc3OTk5NTIzNX0._i4MzN4C-WnlsUmMOOGrW-l8gz7GA1pc6I_r2ko-zA8', '2026-05-28 21:07:15', '2026-05-21 19:07:15'),
(16, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3Nzk5OTUzMTV9.X65VqI9dFgl51N7SgWGsVAVkMQKLwNX9C3uTIMG2twQ', '2026-05-28 21:08:35', '2026-05-21 19:08:35'),
(17, 6, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNiIsImVtYWlsIjoiZDJAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDA3MDA5NH0.KC49gYMUNF1NXCccL8_RjdCLu5K2x72TF4jS6Qoozqo', '2026-05-29 17:54:54', '2026-05-22 15:54:54'),
(18, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODAwNzAyODJ9.gD4rQuFKfonfvP7IhmsHFA-C0zpESLhrESWZccghJvM', '2026-05-29 17:58:02', '2026-05-22 15:58:02'),
(19, 6, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNiIsImVtYWlsIjoiZDJAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDA3MDcxM30.dOTiG4lyAvgxfFiLhnCAsMv5hDOlEAJuD62RMXxFoC0', '2026-05-29 18:05:13', '2026-05-22 16:05:13'),
(20, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODAwNzE5NTd9.VkVTKWv7O7K0BnQfmU5QhEld-yA-z5cV1wS6FZBNeA0', '2026-05-29 18:25:57', '2026-05-22 16:25:57'),
(21, 6, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNiIsImVtYWlsIjoiZDJAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDA3MjA2Nn0.RZxbYENVP1eHKJGitg2lGxOsk7E-nXEIswAtWeysADA', '2026-05-29 18:27:46', '2026-05-22 16:27:46'),
(22, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODAwNzUyNjJ9.ZmQycBlI7AThNPN70jTO6jXIRKXXV_vXg6QOMq7g6KQ', '2026-05-29 19:21:02', '2026-05-22 17:21:02'),
(23, 6, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNiIsImVtYWlsIjoiZDJAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDA3OTE1N30.XRraFH0CHu8M7GvbCJ7ajoeas8Qx1V-U3V2Js3ptefY', '2026-05-29 20:25:57', '2026-05-22 18:25:57'),
(24, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODAwNzkyMzd9.EW-M3nM8M8fA6UvFnowj2bYlZsXGzzmUtCgbmJpiQsw', '2026-05-29 20:27:17', '2026-05-22 18:27:17'),
(25, 6, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNiIsImVtYWlsIjoiZDJAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDA3OTI4Nn0.r7SnDEV0MImEUQeOZWUJOPKWzkcuHFVXjSGmWNdfgHQ', '2026-05-29 20:28:06', '2026-05-22 18:28:06'),
(26, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODAwNzk1OTl9.gXAwfGMgLcmDdpuLb1rJuyTUB-ShgCRnpagc9e48o4E', '2026-05-29 20:33:19', '2026-05-22 18:33:19'),
(27, 6, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNiIsImVtYWlsIjoiZDJAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDA4MDQzN30.0r0GJWJXfS3irrdpfNnQcFo97V1gkrdvOmeu-wzkaUM', '2026-05-29 20:47:17', '2026-05-22 18:47:17'),
(28, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODAwODI2OTB9.pgm0vAWae1XhhQZNCPzPVu53V7a--Ln2Cwmq1VtCps4', '2026-05-29 21:24:50', '2026-05-22 19:24:50'),
(29, 6, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNiIsImVtYWlsIjoiZDJAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDA4MzAxM30.rIM6EeIdXCr_jglKdRyo5IxZ6qotZAXzRZcpCBvhPcQ', '2026-05-29 21:30:13', '2026-05-22 19:30:13'),
(30, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODAwODM2MzF9.wr-OLK4XA5X-wUWW5FKtp6KYt3Q1HZvdpVf4It8iwjw', '2026-05-29 21:40:31', '2026-05-22 19:40:31'),
(31, 6, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNiIsImVtYWlsIjoiZDJAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDA4MzcwNn0.B15hzhDt7mgrQAJwdfZZT85Ix1jSZdY9WygIaqW4abY', '2026-05-29 21:41:46', '2026-05-22 19:41:46'),
(32, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODAzMTIwMTl9.zYq_YLeKL9BguMoix7eq4kVWrHixDc1m49TkqTl82M8', '2026-06-01 13:06:59', '2026-05-25 11:06:59'),
(33, 7, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjo3LCJlbWFpbCI6ImlAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDM0Mjg2MX0.rPf4McbVIcodu8jyXnZGJ164BCDxzluBP5p8OeSmTQ8', '2026-06-01 21:41:01', '2026-05-25 19:41:01'),
(34, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODAzNDI5MTd9.VqNM-g38kNg-qV3O6Ukqezyx3IC-XH3fnr8rme1JmPA', '2026-06-01 21:41:57', '2026-05-25 19:41:57'),
(35, 7, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNyIsImVtYWlsIjoiaUBnLmMiLCJyb2xlIjoiZG9jdG9yIiwiZXhwIjoxNzgwMzQzMDQyfQ.5K4veED1LLddMTwj7YDd-y2YSCj_YXUZ2HORCwKIIeQ', '2026-06-01 21:44:02', '2026-05-25 19:44:02'),
(36, 1, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiMSIsImVtYWlsIjoibUBnLmMiLCJyb2xlIjoicGF0aWVudCIsImV4cCI6MTc4MDM4MTQ3MX0.YhZ9J2DVwWN9ObUG6E51DdpZefXu1e7xmGkbbSRlp90', '2026-06-02 08:24:31', '2026-05-26 06:24:31'),
(37, 6, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNiIsImVtYWlsIjoiZDJAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDM5MDM1Nn0.3yey1DGenDwJT796w6cr9NDYoLwKye8lgQJMKvy5FaI', '2026-06-02 10:52:36', '2026-05-26 08:52:36'),
(38, 7, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNyIsImVtYWlsIjoiaUBnLmMiLCJyb2xlIjoiZG9jdG9yIiwiZXhwIjoxNzgwMzkwNDU5fQ.xr57uuUDZZGPiSek7uSUInjGW32p2vtuR8aYyz0veV4', '2026-06-02 10:54:19', '2026-05-26 08:54:19'),
(39, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODAzOTA1ODJ9.GcvYekMdthQrzX22ZdIgb86pVPycEoSI39xw6BdQmb4', '2026-06-02 10:56:22', '2026-05-26 08:56:22'),
(40, 6, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNiIsImVtYWlsIjoiZDJAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDQ2MTU3MX0.sWLyr5C-f32VdcGSGrQcZB9Fkha65vbFBORoKCN4E80', '2026-06-03 06:39:31', '2026-05-27 04:39:31'),
(41, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODA0NjM3NDV9.zpqGj7UmHLXqnH4HS7dYfeGMWr0GH7GAZ1fYefgMPUQ', '2026-06-03 07:15:45', '2026-05-27 05:15:45'),
(42, 6, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNiIsImVtYWlsIjoiZDJAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDQ2MzgwOX0.zW3zqjZqwKgv-lTqo0oSwIUaagPbvxOF0qw4pwCC0Ys', '2026-06-03 07:16:49', '2026-05-27 05:16:49'),
(43, 1, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiMSIsImVtYWlsIjoibUBnLmMiLCJyb2xlIjoicGF0aWVudCIsImV4cCI6MTc4MDQ2NDYzNX0.e_leClDEOaUdn31W1MhabVzgaaXkqt0YfHVg34Fcu2g', '2026-06-03 07:30:35', '2026-05-27 05:30:35'),
(44, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODA0NjQ3MTJ9.l8Sms_3EbabKF31ZQQl5HXsrhnixXrTqWc6Cs4HZwzI', '2026-06-03 07:31:52', '2026-05-27 05:31:52'),
(45, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODA0NzgzOTN9.pmFVt9h1XnhMOlimqO7yVnXEUmG1LxRShY_l75lwL4g', '2026-06-03 11:19:53', '2026-05-27 09:19:53'),
(46, 6, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNiIsImVtYWlsIjoiZDJAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDQ3ODQ5MH0.S6Uz0HmjkHmnqlpgjmTzTR27T8iWRU1GQeBbxiWyeec', '2026-06-03 11:21:30', '2026-05-27 09:21:30'),
(47, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODA0ODU0Nzh9.qifJ51-92h9AhAjA-uNMQF2IGDJaoO0OeXUBFcB2iyo', '2026-06-03 13:17:58', '2026-05-27 11:17:58'),
(48, 6, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNiIsImVtYWlsIjoiZDJAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDUwODQzNH0.tB4Y-lExqUf1_UNZzlDzVsfHYLIrvzWm8g_leptm7Vw', '2026-06-03 19:40:34', '2026-05-27 17:40:34'),
(49, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODA1MDkyNjV9.Ku-qmIC7EVYxw_5goSpbD4Jk7eB7rUlRGvpBl2Q9aZU', '2026-06-03 19:54:25', '2026-05-27 17:54:25'),
(50, 6, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNiIsImVtYWlsIjoiZDJAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDUwOTI5M30.j4ToWY7DNUeOq3Wu34od1bCEA_coEE2gLpZADrDALoo', '2026-06-03 19:54:53', '2026-05-27 17:54:53'),
(51, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODA1MDkzMTh9.S0Q48zT3oC5iVyy9sk5-ir9O4-BArUuEuZhUSCPdnTA', '2026-06-03 19:55:18', '2026-05-27 17:55:18'),
(52, 6, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNiIsImVtYWlsIjoiZDJAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDUwOTg1NH0.DTE3Pdzq8XUmiWq9uuzm9-O2czSj5JbEE2gcKDL-IRk', '2026-06-03 20:04:14', '2026-05-27 18:04:14'),
(53, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODA1MDk5Mzd9.xIjBSCT_adgjLi-v3GUuWmAfu_4DwDjT1BCLbNPg1Yc', '2026-06-03 20:05:37', '2026-05-27 18:05:37'),
(54, 6, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNiIsImVtYWlsIjoiZDJAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDUwOTk2MX0.nAd2ixSdTfeIBUr8GS133XVHMHavEw6017t84G44O74', '2026-06-03 20:06:01', '2026-05-27 18:06:01'),
(55, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODA1MTAwMDN9.gkHfgoXT79cHeZHuOUmtFH6s-MOf2pypu2R-sRYw8F0', '2026-06-03 20:06:43', '2026-05-27 18:06:43'),
(56, 7, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNyIsImVtYWlsIjoiaUBnLmMiLCJyb2xlIjoiZG9jdG9yIiwiZXhwIjoxNzgwNTEwMzcxfQ.dnq2SMIXW3hs9dGSPhzMl8DFcGcy4wd1-XT6BGeqNZE', '2026-06-03 20:12:51', '2026-05-27 18:12:51'),
(57, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODA1MTEyMzJ9.Pxdd1IBBIx3szYHXd6B7DsyfoJBJjk_veAiq-3kz1XI', '2026-06-03 20:27:12', '2026-05-27 18:27:12'),
(58, 7, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNyIsImVtYWlsIjoiaUBnLmMiLCJyb2xlIjoiZG9jdG9yIiwiZXhwIjoxNzgwNTEyNjYzfQ.OtpZxKcrQO1lnXrjblvYV74ZjM5tLm-gKGG1RTB5SZM', '2026-06-03 20:51:03', '2026-05-27 18:51:03'),
(59, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODA1MTI3Nzd9.3QluExVyL-rV95uCATOsuwe992w_Ds3FGMGYNCYqQII', '2026-06-03 20:52:57', '2026-05-27 18:52:57'),
(60, 6, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNiIsImVtYWlsIjoiZDJAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDYzOTgwM30.iniXv1d_0554jxBOJ0rYY5l2Ax0LqUVp6eG5nEuVYFI', '2026-06-05 08:10:03', '2026-05-29 06:10:03'),
(61, 8, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjo4LCJlbWFpbCI6ImQzQGcuYyIsInJvbGUiOiJkb2N0b3IiLCJleHAiOjE3ODA2NDAxMTB9.VOEvKPB_DTVCUWlcGBkP6Xr9M2OPSjxIQpSisiXA7jY', '2026-06-05 08:15:10', '2026-05-29 06:15:10'),
(62, 6, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNiIsImVtYWlsIjoiZDJAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDY0MDI0Mn0.PNijDFIqg1miD4CzOlRCIl7G85Oz1cUdDNEOY-yMYdE', '2026-06-05 08:17:22', '2026-05-29 06:17:22'),
(63, 8, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiOCIsImVtYWlsIjoiZDNAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDY0MDQyMH0.ua8bTUJe8LnFy68SgiIdScFBGwaW0eNrc39dfdTrYPA', '2026-06-05 08:20:20', '2026-05-29 06:20:20'),
(64, 9, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjo5LCJlbWFpbCI6ImQ0QGcuYyIsInJvbGUiOiJkb2N0b3IiLCJleHAiOjE3ODA2NDc0NTF9.ysRUtcGieQhsyAFpab7Fz1rMUql_DpntvfLMB8UlwlQ', '2026-06-05 10:17:31', '2026-05-29 08:17:31'),
(65, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODA2NDc3ODB9.9NTRkl01fR_1qiu2W6tLXAUdEv3mtTWS_YUh0dYXRFI', '2026-06-05 10:23:00', '2026-05-29 08:23:00'),
(66, 8, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiOCIsImVtYWlsIjoiZDNAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDY1MDQ2OX0.Jxdm2Hb5jJ5JSMPv8N9hGTOqxCM4eLfHy2nxqmsdcD0', '2026-06-05 11:07:49', '2026-05-29 09:07:49'),
(67, 8, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiOCIsImVtYWlsIjoiZDNAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDY1MDU1MH0.n2HfqPORUbshSlxjc_8pqsp8H_TP8Cas4lBQxJaaTjY', '2026-06-05 11:09:10', '2026-05-29 09:09:10'),
(68, 9, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiOSIsImVtYWlsIjoiZDRAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDY1MDU2NH0._tnQMeQYnhnnYXp-Q3ZBRaHgcxXCtLwQOP_pfGMRL0M', '2026-06-05 11:09:24', '2026-05-29 09:09:24'),
(69, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODA2NTE5Mjd9.tWQICFUtHnQviWFQJVITZYrarQ2iXoDoyhtyh6DZE6s', '2026-06-05 11:32:07', '2026-05-29 09:32:07'),
(70, 8, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiOCIsImVtYWlsIjoiZDNAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDY1MTk2Nn0.fwP1XWfQ1nXBVB1Lh7WVBHWCNTdJ5YnkAET8slpiFiI', '2026-06-05 11:32:46', '2026-05-29 09:32:46'),
(71, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODA2NTIwMjF9.N6uSNR3QEmP2_xYIbiebQjVuMpUrwFVrpH6kIHcqYbs', '2026-06-05 11:33:41', '2026-05-29 09:33:41'),
(72, 8, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiOCIsImVtYWlsIjoiZDNAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDY1MjA3N30.0VWr5yeEbPlMhFc-4HIwZTFAfBiQkbo5RhFjTPjOhzM', '2026-06-05 11:34:37', '2026-05-29 09:34:37'),
(73, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODA2NTMzNzN9.5MWVlKA9_o5DfXOlyqQZ13t_PzZ9ysMml3joSlfQlRs', '2026-06-05 11:56:13', '2026-05-29 09:56:13'),
(74, 9, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiOSIsImVtYWlsIjoiZDRAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDY1MzUwN30.rdFWJBx6ocQOxJKZXiJrgKFfYDigdAJ0WA4xGGzn6ew', '2026-06-05 11:58:27', '2026-05-29 09:58:27'),
(75, 8, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiOCIsImVtYWlsIjoiZDNAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDY1MzUyN30.1SXBTMR6oICpLEkkJ-MFd7Jyw2dW4asRJ18K24XFSeM', '2026-06-05 11:58:47', '2026-05-29 09:58:47'),
(76, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODA2NTU1MDJ9.7UmsoXPvLG4TSpuhgQ7s0SKtO4X9IJPgPqdMpNtjMKQ', '2026-06-05 12:31:42', '2026-05-29 10:31:42'),
(77, 10, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoxMCwiZW1haWwiOiJmY0BnLmMiLCJyb2xlIjoicGF0aWVudCIsImV4cCI6MTc4MDY1NTU5OH0.qh3DoAIJ-wKTeo3tcvr6G9xoNqkplwmtDeTods-Woj8', '2026-06-05 12:33:18', '2026-05-29 10:33:18'),
(78, 11, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoxMSwiZW1haWwiOiJmY2QyQGcuYyIsInJvbGUiOiJkb2N0b3IiLCJleHAiOjE3ODA2NTU4Mzl9.ZCPSHLefuhmzqU8f-SPp0iqpWmSjKDnwKBTS4UZI040', '2026-06-05 12:37:19', '2026-05-29 10:37:19'),
(79, 9, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiOSIsImVtYWlsIjoiZDRAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDY1NTg2Nn0.qyVcXOhXexyv_5yP88xI0rSmtWQLqsG3t26q6mstMqg', '2026-06-05 12:37:46', '2026-05-29 10:37:46'),
(80, 10, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiMTAiLCJlbWFpbCI6ImZjQGcuYyIsInJvbGUiOiJwYXRpZW50IiwiZXhwIjoxNzgwNjU1OTQxfQ.nqJT0plLLQ5pM4F5j0FSFIPNQXtNnabd_G8AZxQGkA8', '2026-06-05 12:39:01', '2026-05-29 10:39:01'),
(81, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODA2NzEzMTF9.wG1k4zwqOen8SmKjHyHtOtCmejQ5R4kp4_JA4gp-Bqo', '2026-06-05 16:55:11', '2026-05-29 14:55:11'),
(82, 9, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiOSIsImVtYWlsIjoiZDRAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDY3MTQ2OX0.G79nA4mJv7Frod3u4MPPLJ1eEuzw7TNwa_GdDUkP_Wg', '2026-06-05 16:57:49', '2026-05-29 14:57:49'),
(83, 6, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNiIsImVtYWlsIjoiZDJAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDY3MTU2M30.8OMS0Lgxdk1A3Fj-APM85hWWJRurEMaeRmjRcpfWQ_8', '2026-06-05 16:59:23', '2026-05-29 14:59:23'),
(84, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODA3MjM4NTh9.58bBG-LhAEGx9lzm0Focv-_IXJ96xnU79lbBmvqQNAU', '2026-06-06 07:30:58', '2026-05-30 05:30:58'),
(85, 6, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNiIsImVtYWlsIjoiZDJAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDcyMzk2N30.LREOfTM_QnE87Jl9_RJktHkYGmHgf3jFmq0Lo8GaLdE', '2026-06-06 07:32:47', '2026-05-30 05:32:47'),
(86, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODA3MjQ2NTF9.bGT2njIiNm9Q8eBEeYGe1y7Hu6uOw4H-q0ExcUjnaUA', '2026-06-06 07:44:11', '2026-05-30 05:44:11'),
(87, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODA3MjY1OTF9.ykWXhc2BaSWUfLhyyBp-U4X7WO1E7Drd84v5w7lJDC0', '2026-06-06 08:16:31', '2026-05-30 06:16:31'),
(88, 6, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNiIsImVtYWlsIjoiZDJAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDczMDUwOX0.c6V1GC61WrkahNVb2dxh5JykXOuXOFrw1fm3HsfxHMk', '2026-06-06 09:21:49', '2026-05-30 07:21:49'),
(89, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODA3MzE2NDF9.FP5u9fZm2vZ35OrKULYevMKi_z9mmNHpF_pAQ1sDCsk', '2026-06-06 09:40:41', '2026-05-30 07:40:41'),
(90, 6, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNiIsImVtYWlsIjoiZDJAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDczMjQ2Nn0.SQX7jET5hvvOfGKx5rSHtkenHdKCv0S0FyJOJ5T3wMA', '2026-06-06 09:54:26', '2026-05-30 07:54:26'),
(91, 6, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNiIsImVtYWlsIjoiZDJAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDc0MzM0N30.Lc3Ji1PTahiPf-6sXD2UFOv5vaVVH9zC0Ofl_N6B78g', '2026-06-06 12:55:47', '2026-05-30 10:55:47'),
(92, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODA3NDM3NzB9.4qvgMpmCMIa33nZW0M_Fvzkh5gjyVsLXb77rLHyP-0Q', '2026-06-06 13:02:50', '2026-05-30 11:02:50'),
(93, 6, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNiIsImVtYWlsIjoiZDJAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDc0NDIyM30.K4uz4G-gSkzCK9syjuSEhmK3Kkju7ca4QdhdTAG2KXQ', '2026-06-06 13:10:23', '2026-05-30 11:10:23'),
(94, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODA3NDQyNjF9.Xp5n8OFymyxTsZxSECGQZXfU_TVosj7NaXVQIrXPRfY', '2026-06-06 13:11:01', '2026-05-30 11:11:01'),
(95, 6, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNiIsImVtYWlsIjoiZDJAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDc0NzY4MX0._MrsnsRCHGR_a7vrr4pyFWBDQHhUGXJet2vg0JUEYJY', '2026-06-06 14:08:01', '2026-05-30 12:08:01'),
(96, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODA3NDc3NTV9.UTouoinQvyyRWL7ewSB4zgvELInNSJoLYz6RM4E0B4k', '2026-06-06 14:09:15', '2026-05-30 12:09:15'),
(97, 6, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNiIsImVtYWlsIjoiZDJAZy5jIiwicm9sZSI6ImRvY3RvciIsImV4cCI6MTc4MDc0ODE5OH0.ALA1jhDd61bcbvxCts6zcKd7tMJ5NU3hRa0YaXqlYHY', '2026-06-06 14:16:38', '2026-05-30 12:16:38'),
(98, 4, 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoiNCIsImVtYWlsIjoibTFAZy5jIiwicm9sZSI6InBhdGllbnQiLCJleHAiOjE3ODA3NDk1NjV9.QmnhGRLGPthFDOynQ_XCaPpeqzbgIcIn4kDlkbsPj54', '2026-06-06 14:39:25', '2026-05-30 12:39:25');

-- --------------------------------------------------------

--
-- Table structure for table `availability_slots`
--

CREATE TABLE `availability_slots` (
  `id` int(11) NOT NULL,
  `doctor_id` int(11) NOT NULL,
  `slot_date` date NOT NULL,
  `slot_time` time NOT NULL,
  `is_booked` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `availability_slots`
--

INSERT INTO `availability_slots` (`id`, `doctor_id`, `slot_date`, `slot_time`, `is_booked`) VALUES
(13, 4, '2026-05-21', '09:00:00', 1),
(14, 4, '2026-05-21', '09:30:00', 0),
(15, 4, '2026-05-21', '10:00:00', 0),
(16, 4, '2026-05-21', '10:30:00', 0),
(17, 4, '2026-05-21', '11:00:00', 0),
(18, 4, '2026-05-21', '11:30:00', 0),
(19, 4, '2026-05-21', '14:00:00', 0),
(20, 4, '2026-05-21', '14:30:00', 0),
(21, 4, '2026-05-21', '15:00:00', 0),
(22, 4, '2026-05-21', '15:30:00', 0),
(23, 4, '2026-05-21', '16:00:00', 0),
(24, 4, '2026-05-21', '16:30:00', 0),
(25, 4, '2026-05-22', '09:00:00', 0),
(26, 4, '2026-05-22', '09:30:00', 0),
(27, 4, '2026-05-22', '10:00:00', 0),
(28, 4, '2026-05-22', '10:30:00', 0),
(29, 4, '2026-05-22', '11:00:00', 0),
(30, 4, '2026-05-22', '11:30:00', 0),
(31, 4, '2026-05-22', '14:00:00', 0),
(32, 4, '2026-05-22', '14:30:00', 0),
(33, 4, '2026-05-22', '15:00:00', 0),
(34, 4, '2026-05-22', '15:30:00', 0),
(35, 4, '2026-05-22', '16:00:00', 0),
(36, 4, '2026-05-22', '16:30:00', 0),
(37, 4, '2026-06-11', '09:00:00', 0),
(38, 4, '2026-06-11', '09:30:00', 0),
(39, 4, '2026-06-11', '10:00:00', 0),
(40, 4, '2026-06-11', '10:30:00', 0),
(41, 4, '2026-06-11', '11:00:00', 0),
(42, 4, '2026-06-11', '11:30:00', 0),
(43, 4, '2026-06-11', '14:00:00', 0),
(44, 4, '2026-06-11', '14:30:00', 0),
(45, 4, '2026-06-11', '15:00:00', 0),
(46, 4, '2026-06-11', '15:30:00', 0),
(47, 4, '2026-06-11', '16:00:00', 0),
(48, 4, '2026-06-11', '16:30:00', 0),
(49, 4, '2026-05-24', '09:00:00', 0),
(50, 4, '2026-05-24', '09:30:00', 0),
(51, 4, '2026-05-24', '10:00:00', 0),
(52, 4, '2026-05-24', '10:30:00', 0),
(53, 4, '2026-05-24', '11:00:00', 0),
(54, 4, '2026-05-24', '11:30:00', 0),
(55, 4, '2026-05-24', '14:00:00', 0),
(56, 4, '2026-05-24', '14:30:00', 0),
(57, 4, '2026-05-24', '15:00:00', 0),
(58, 4, '2026-05-24', '15:30:00', 0),
(59, 4, '2026-05-24', '16:00:00', 0),
(60, 4, '2026-05-24', '16:30:00', 0),
(61, 4, '2026-05-25', '09:00:00', 0),
(62, 4, '2026-05-25', '09:30:00', 0),
(63, 4, '2026-05-25', '10:00:00', 0),
(64, 4, '2026-05-25', '10:30:00', 0),
(65, 4, '2026-05-25', '11:00:00', 0),
(66, 4, '2026-05-25', '11:30:00', 0),
(67, 4, '2026-05-25', '14:00:00', 0),
(68, 4, '2026-05-25', '14:30:00', 0),
(69, 4, '2026-05-25', '15:00:00', 0),
(70, 4, '2026-05-25', '15:30:00', 0),
(71, 4, '2026-05-25', '16:00:00', 0),
(72, 4, '2026-05-25', '16:30:00', 0),
(73, 4, '2026-05-26', '09:00:00', 0),
(74, 4, '2026-05-26', '09:30:00', 0),
(75, 4, '2026-05-26', '10:00:00', 0),
(76, 4, '2026-05-26', '10:30:00', 1),
(77, 4, '2026-05-26', '11:00:00', 0),
(78, 4, '2026-05-26', '11:30:00', 0),
(79, 4, '2026-05-26', '14:00:00', 0),
(80, 4, '2026-05-26', '14:30:00', 0),
(81, 4, '2026-05-26', '15:00:00', 0),
(82, 4, '2026-05-26', '15:30:00', 0),
(83, 4, '2026-05-26', '16:00:00', 0),
(84, 4, '2026-05-26', '16:30:00', 0),
(85, 4, '2026-05-31', '09:00:00', 0),
(86, 4, '2026-05-31', '09:30:00', 0),
(87, 4, '2026-05-31', '10:00:00', 0),
(88, 4, '2026-05-31', '10:30:00', 0),
(89, 4, '2026-05-31', '11:00:00', 0),
(90, 4, '2026-05-31', '11:30:00', 0),
(91, 4, '2026-05-31', '14:00:00', 0),
(92, 4, '2026-05-31', '14:30:00', 0),
(93, 4, '2026-05-31', '15:00:00', 0),
(94, 4, '2026-05-31', '15:30:00', 0),
(95, 4, '2026-05-31', '16:00:00', 0),
(96, 4, '2026-05-31', '16:30:00', 0),
(97, 4, '2026-05-23', '09:00:00', 0),
(98, 4, '2026-05-23', '09:30:00', 0),
(99, 4, '2026-05-23', '10:00:00', 0),
(100, 4, '2026-05-23', '10:30:00', 0),
(101, 4, '2026-05-23', '11:00:00', 0),
(102, 4, '2026-05-23', '11:30:00', 0),
(103, 4, '2026-05-23', '14:00:00', 0),
(104, 4, '2026-05-23', '14:30:00', 1),
(105, 4, '2026-05-23', '15:00:00', 0),
(106, 4, '2026-05-23', '15:30:00', 0),
(107, 4, '2026-05-23', '16:00:00', 0),
(108, 4, '2026-05-23', '16:30:00', 0),
(109, 4, '2026-05-30', '09:00:00', 0),
(110, 4, '2026-05-30', '09:30:00', 0),
(111, 4, '2026-05-30', '10:00:00', 0),
(112, 4, '2026-05-30', '10:30:00', 0),
(113, 4, '2026-05-30', '11:00:00', 0),
(114, 4, '2026-05-30', '14:00:00', 0),
(115, 4, '2026-05-30', '14:30:00', 0),
(116, 4, '2026-05-30', '15:00:00', 1),
(117, 4, '2026-05-30', '15:30:00', 0),
(118, 4, '2026-05-30', '16:00:00', 0),
(130, 5, '2026-05-26', '09:30:00', 1),
(139, 5, '2026-05-27', '15:30:00', 0),
(140, 5, '2026-05-27', '16:00:00', 0),
(141, 5, '2026-05-28', '15:30:00', 1),
(142, 5, '2026-05-28', '16:00:00', 0),
(143, 5, '2026-05-29', '15:30:00', 0),
(144, 5, '2026-05-29', '16:00:00', 0),
(145, 5, '2026-05-30', '15:30:00', 0),
(146, 5, '2026-05-30', '16:00:00', 0),
(147, 5, '2026-05-26', '09:00:00', 0),
(148, 5, '2026-05-26', '16:00:00', 0),
(149, 4, '2026-05-28', '14:00:00', 0),
(150, 4, '2026-05-28', '14:30:00', 0),
(151, 4, '2026-05-28', '15:00:00', 0),
(152, 4, '2026-05-28', '15:30:00', 0),
(153, 4, '2026-05-28', '16:00:00', 0),
(154, 4, '2026-05-28', '16:30:00', 0),
(155, 4, '2026-05-29', '14:00:00', 0),
(156, 4, '2026-05-29', '14:30:00', 0),
(157, 4, '2026-05-29', '15:00:00', 0),
(158, 4, '2026-05-29', '15:30:00', 0),
(159, 4, '2026-05-29', '16:00:00', 0),
(160, 4, '2026-05-29', '16:30:00', 0),
(161, 5, '2026-05-31', '15:30:00', 0),
(162, 5, '2026-05-31', '16:00:00', 0),
(173, 4, '2026-05-27', '23:30:00', 1),
(184, 4, '2026-05-27', '09:00:00', 0),
(185, 4, '2026-05-27', '09:30:00', 0),
(186, 4, '2026-05-27', '10:00:00', 0),
(187, 4, '2026-05-27', '10:30:00', 0),
(188, 4, '2026-05-27', '11:00:00', 0),
(189, 4, '2026-05-27', '14:00:00', 0),
(190, 4, '2026-05-27', '14:30:00', 0),
(191, 4, '2026-05-27', '15:00:00', 0),
(192, 4, '2026-05-27', '15:30:00', 0),
(193, 4, '2026-05-27', '16:00:00', 0),
(194, 4, '2026-05-27', '23:43:00', 0),
(195, 6, '2026-05-29', '09:00:00', 0),
(196, 6, '2026-05-29', '09:30:00', 1),
(197, 6, '2026-05-29', '10:00:00', 0),
(198, 6, '2026-05-29', '10:30:00', 0),
(199, 6, '2026-05-29', '11:00:00', 0),
(200, 6, '2026-05-29', '14:00:00', 1),
(201, 6, '2026-05-29', '14:30:00', 0),
(202, 6, '2026-05-29', '15:00:00', 0),
(203, 6, '2026-05-29', '15:30:00', 0),
(204, 6, '2026-05-29', '16:00:00', 0),
(205, 6, '2026-05-29', '23:30:00', 0),
(206, 6, '2026-05-29', '23:42:00', 0),
(207, 7, '2026-05-29', '15:30:00', 0),
(208, 7, '2026-05-29', '16:00:00', 1),
(209, 7, '2026-05-31', '09:00:00', 0),
(210, 7, '2026-05-31', '09:30:00', 0),
(211, 7, '2026-05-31', '10:00:00', 0),
(212, 7, '2026-05-31', '10:30:00', 0),
(213, 7, '2026-05-31', '11:00:00', 0),
(214, 7, '2026-05-31', '14:00:00', 0),
(215, 7, '2026-05-31', '14:30:00', 0),
(216, 7, '2026-05-31', '15:00:00', 0),
(217, 7, '2026-05-31', '15:30:00', 0),
(218, 7, '2026-05-31', '16:00:00', 0),
(219, 7, '2026-06-01', '09:00:00', 0),
(220, 7, '2026-06-01', '09:30:00', 0),
(221, 7, '2026-06-01', '10:00:00', 0),
(222, 7, '2026-06-01', '10:30:00', 0),
(223, 7, '2026-06-01', '11:00:00', 0),
(224, 7, '2026-06-01', '14:00:00', 0),
(225, 7, '2026-06-01', '14:30:00', 0),
(226, 7, '2026-06-01', '15:00:00', 0),
(227, 7, '2026-06-01', '15:30:00', 0),
(228, 7, '2026-06-01', '16:00:00', 0),
(229, 6, '2026-05-30', '09:00:00', 0),
(230, 6, '2026-05-30', '09:30:00', 0),
(231, 6, '2026-05-30', '10:00:00', 0),
(232, 6, '2026-05-30', '10:30:00', 0),
(233, 6, '2026-05-30', '11:00:00', 0),
(234, 6, '2026-05-30', '14:00:00', 0),
(235, 6, '2026-05-30', '14:30:00', 0),
(236, 6, '2026-05-30', '15:00:00', 0),
(237, 6, '2026-05-30', '15:30:00', 0),
(238, 6, '2026-05-30', '16:00:00', 0),
(239, 8, '2026-05-29', '09:00:00', 0),
(240, 8, '2026-05-29', '09:30:00', 0),
(241, 8, '2026-05-29', '10:00:00', 0),
(242, 8, '2026-05-29', '10:30:00', 0),
(243, 8, '2026-05-29', '11:00:00', 0),
(244, 8, '2026-05-29', '14:00:00', 0),
(245, 8, '2026-05-29', '14:30:00', 0),
(246, 8, '2026-05-29', '15:00:00', 0),
(247, 8, '2026-05-29', '15:30:00', 0),
(248, 8, '2026-05-29', '16:00:00', 0),
(249, 4, '2026-06-01', '09:00:00', 0),
(250, 4, '2026-06-01', '09:30:00', 0),
(251, 4, '2026-06-01', '10:00:00', 0),
(252, 4, '2026-06-01', '10:30:00', 0),
(253, 4, '2026-06-01', '11:00:00', 0),
(254, 4, '2026-06-01', '14:00:00', 0),
(255, 4, '2026-06-01', '14:30:00', 0),
(256, 4, '2026-06-01', '15:00:00', 0),
(257, 4, '2026-06-01', '15:30:00', 0),
(258, 4, '2026-06-01', '16:00:00', 0),
(259, 4, '2026-06-01', '23:30:00', 1),
(260, 4, '2026-06-01', '23:42:00', 0);

-- --------------------------------------------------------

--
-- Table structure for table `doctor_profiles`
--

CREATE TABLE `doctor_profiles` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `hospital_id` int(11) NOT NULL,
  `specialization` varchar(100) NOT NULL,
  `license_number` varchar(100) NOT NULL,
  `years_experience` int(11) DEFAULT 0,
  `bio` text DEFAULT NULL,
  `status` enum('available','busy','in_surgery') DEFAULT 'available',
  `rating` decimal(3,2) DEFAULT 0.00,
  `total_patients` int(11) DEFAULT 0,
  `dynamic_timings` tinyint(1) NOT NULL DEFAULT 1,
  `active_slots` varchar(255) NOT NULL DEFAULT '1,2,3,4,5,6,7,8,9,10,11,12',
  `custom_timings` text DEFAULT NULL,
  `languages` varchar(255) DEFAULT 'English'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `doctor_profiles`
--

INSERT INTO `doctor_profiles` (`id`, `user_id`, `hospital_id`, `specialization`, `license_number`, `years_experience`, `bio`, `status`, `rating`, `total_patients`, `dynamic_timings`, `active_slots`, `custom_timings`, `languages`) VALUES
(4, 6, 5, 'heart', 'mc123', 5, 'heart specialist', 'available', 0.00, 0, 1, '1,2,3,4,5,6,7,8,9,10,11,12', '[\"09:00\",\"09:30\",\"10:00\",\"10:30\",\"11:00\",\"14:00\",\"14:30\",\"15:00\",\"15:30\",\"16:00\",\"23:30\",\"23:42\"]', 'English'),
(5, 7, 6, 'cardiac', 'mc123', 10, 'cardiac specialist', 'available', 0.00, 0, 1, '1,2,3,4,5,6,7,8,9,10,11,12', '[\"15:30\",\"16:00\"]', 'English, Telugu '),
(6, 8, 7, 'all specialst', 'mci123', 25, 'all specialst specialist', 'available', 0.00, 0, 1, '1,2,3,4,5,6,7,8,9,10,11,12', NULL, 'English,Tamil,Telugu'),
(7, 9, 8, 'cardiac', 'mci', 23, 'cardiac specialist', 'available', 0.00, 0, 1, '1,2,3,4,5,6,7,8,9,10,11,12', NULL, 'English'),
(8, 11, 9, 'c', 'mc', 12, 'c specialist', 'available', 0.00, 0, 1, '1,2,3,4,5,6,7,8,9,10,11,12', NULL, 'English');

-- --------------------------------------------------------

--
-- Table structure for table `health_report_documents`
--

CREATE TABLE `health_report_documents` (
  `id` int(11) NOT NULL,
  `report_id` int(11) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `file_type` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `health_report_documents`
--

INSERT INTO `health_report_documents` (`id`, `report_id`, `file_path`, `file_type`) VALUES
(1, 1, '6a14a6b312d7c_report_1779738294074_1.png', 'image/*'),
(2, 1, '6a14a6b313087_report_1779738294095_2.png', 'image/*'),
(3, 2, '6a155fddc9cdb_report_1779785696614_1.png', 'image/*'),
(4, 2, '6a155fddcad41_report_1779785696646_2.png', 'image/*'),
(5, 3, '6a1675d401810_report_1779856857010_1.png', 'image/*'),
(6, 4, '6a167e729302d_report_1779859060795_1.png', 'image/*'),
(7, 11, '6a1ad348ba4fc_Screenshot 2026-05-13 223942.png', 'image/png');

-- --------------------------------------------------------

--
-- Table structure for table `hospitals`
--

CREATE TABLE `hospitals` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL,
  `address` text NOT NULL,
  `city` varchar(100) NOT NULL,
  `type` enum('Government','Private','Clinic','Multispecialty') NOT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `latitude` decimal(10,8) DEFAULT NULL,
  `longitude` decimal(11,8) DEFAULT NULL,
  `opening_hours` varchar(100) DEFAULT '9:00 AM - 8:00 PM',
  `avg_rating` decimal(3,2) DEFAULT 0.00,
  `total_reviews` int(11) DEFAULT 0,
  `created_by` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hospitals`
--

INSERT INTO `hospitals` (`id`, `name`, `address`, `city`, `type`, `photo`, `latitude`, `longitude`, `opening_hours`, `avg_rating`, `total_reviews`, `created_by`, `created_at`) VALUES
(5, 'mohan hospitals ', 'poonamalle chennai', 'chennai', 'Private', '6a0f412847ac6_hospital_1779384587623.png', NULL, NULL, '9:00 AM - 8:00 PM', 4.00, 1, 6, '2026-05-21 17:30:16'),
(6, 'Isha hospitals ', 'coimbatore anna Nagar ', 'Tamilnadu ', 'Government', '6a14a5cd4fd5b_hospital_1779737983786.png', 13.08270000, 80.27070000, '9:00 AM - 8:00 PM', 5.00, 1, 7, '2026-05-25 19:41:01'),
(7, 'I will help you ', 'all over India , saveetha', 'chennai', 'Government', '6a192eeeefa84_hospital_1780035252362.png', 13.15186632, 78.99294897, '9:00 AM - 8:00 PM', 0.00, 0, 8, '2026-05-29 06:15:10'),
(8, 'saveetha', 'poonamalle ', 'chennai', 'Multispecialty', '6a194b9b08963_hospital_1780042637350.png', 13.15273880, 78.98732480, '9:00 AM - 8:00 PM', 0.00, 0, 9, '2026-05-29 08:17:31'),
(9, 'fch', 'fch', 'fch', 'Multispecialty', '6a196c5fd63cf_hospital_1780050924461.png', 13.14790695, 78.98445163, '9:00 AM - 8:00 PM', 5.00, 1, 11, '2026-05-29 10:37:19');

-- --------------------------------------------------------

--
-- Table structure for table `hospital_facilities`
--

CREATE TABLE `hospital_facilities` (
  `id` int(11) NOT NULL,
  `hospital_id` int(11) NOT NULL,
  `facility_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hospital_ratings`
--

CREATE TABLE `hospital_ratings` (
  `id` int(11) NOT NULL,
  `hospital_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `rating` tinyint(4) NOT NULL CHECK (`rating` between 1 and 5),
  `review` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hospital_ratings`
--

INSERT INTO `hospital_ratings` (`id`, `hospital_id`, `patient_id`, `rating`, `review`, `created_at`) VALUES
(1, 6, 4, 5, NULL, '2026-05-27 04:36:51'),
(2, 5, 4, 4, NULL, '2026-05-27 04:37:15'),
(3, 9, 4, 5, NULL, '2026-05-30 11:16:27');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `title` varchar(150) NOT NULL,
  `body` text NOT NULL,
  `type` enum('appointment','general','rating','status') DEFAULT 'general',
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `title`, `body`, `type`, `is_read`, `created_at`) VALUES
(1, 4, 'Appointment Booked', 'Your appointment has been booked successfully', 'appointment', 0, '2026-05-21 16:26:12'),
(2, 2, 'New Appointment', 'You have a new appointment request', 'appointment', 0, '2026-05-21 16:26:12'),
(3, 4, 'Appointment Booked', 'Your appointment has been booked successfully', 'appointment', 0, '2026-05-21 17:32:20'),
(4, 6, 'New Appointment', 'You have a new appointment request', 'appointment', 0, '2026-05-21 17:32:20'),
(5, 4, 'Appointment Booked', 'Your appointment has been booked successfully', 'appointment', 0, '2026-05-21 18:14:02'),
(6, 6, 'New Appointment', 'You have a new appointment request', 'appointment', 0, '2026-05-21 18:14:02'),
(7, 4, 'Appointment Accepted', 'Your appointment has been accepted', 'appointment', 0, '2026-05-21 19:07:28'),
(8, 4, 'Appointment Accepted', 'Your appointment has been accepted', 'appointment', 0, '2026-05-21 19:07:32'),
(9, 4, 'Appointment Cancelled', 'Your appointment has been cancelled successfully', 'appointment', 0, '2026-05-22 17:20:33'),
(10, 4, 'Medical Advice Received', 'Your doctor has updated your consultation advice and prescription', 'appointment', 0, '2026-05-22 18:26:11'),
(11, 4, 'Appointment Booked', 'Your appointment has been booked successfully', 'appointment', 0, '2026-05-22 19:40:46'),
(12, 6, 'New Appointment', 'You have a new appointment request', 'appointment', 0, '2026-05-22 19:40:46'),
(13, 4, 'Appointment Accepted', 'Your appointment has been accepted', 'appointment', 0, '2026-05-22 19:41:52'),
(14, 4, 'Appointment Booked', 'Your appointment has been booked successfully', 'appointment', 0, '2026-05-25 18:59:04'),
(15, 6, 'New Appointment', 'You have a new appointment request', 'appointment', 0, '2026-05-25 18:59:04'),
(16, 4, 'Appointment Booked', 'Your appointment has been booked successfully', 'appointment', 0, '2026-05-25 19:43:06'),
(17, 7, 'New Appointment', 'You have a new appointment request', 'appointment', 0, '2026-05-25 19:43:06'),
(18, 4, 'Appointment Accepted', 'Your appointment has been accepted', 'appointment', 0, '2026-05-25 19:44:07'),
(19, 1, 'Appointment Booked', 'Your appointment has been booked successfully', 'appointment', 0, '2026-05-26 08:51:26'),
(20, 7, 'New Appointment', 'You have a new appointment request', 'appointment', 0, '2026-05-26 08:51:26'),
(21, 1, 'Appointment Accepted', 'Your appointment has been accepted', 'appointment', 0, '2026-05-26 08:54:58'),
(22, 4, 'Appointment Booked', 'Your appointment has been booked successfully', 'appointment', 0, '2026-05-27 17:54:32'),
(23, 6, 'New Appointment', 'You have a new appointment request', 'appointment', 0, '2026-05-27 17:54:32'),
(24, 4, 'Appointment Accepted', 'Your appointment has been accepted', 'appointment', 0, '2026-05-27 17:54:58'),
(25, 4, 'Appointment Booked', 'Your appointment has been booked successfully', 'appointment', 0, '2026-05-27 18:05:47'),
(26, 6, 'New Appointment', 'You have a new appointment request', 'appointment', 0, '2026-05-27 18:05:47'),
(27, 4, 'Appointment Accepted', 'Your appointment has been accepted', 'appointment', 0, '2026-05-27 18:06:04'),
(28, 4, 'Appointment Booked', 'Your appointment has been booked successfully', 'appointment', 0, '2026-05-27 18:10:45'),
(29, 7, 'New Appointment', 'You have a new appointment request', 'appointment', 0, '2026-05-27 18:10:45'),
(30, 4, 'Appointment Cancelled', 'Your appointment has been cancelled successfully', 'appointment', 0, '2026-05-27 18:11:23'),
(31, 4, 'Appointment Booked', 'Your appointment has been booked successfully', 'appointment', 0, '2026-05-27 18:12:15'),
(32, 7, 'New Appointment', 'You have a new appointment request', 'appointment', 0, '2026-05-27 18:12:15'),
(33, 4, 'Appointment Accepted', 'Your appointment has been accepted', 'appointment', 0, '2026-05-27 18:12:55'),
(34, 4, 'Appointment Cancelled', 'Your appointment has been cancelled successfully', 'appointment', 0, '2026-05-27 18:25:42'),
(35, 1, 'Appointment Cancelled', 'Your appointment has been cancelled successfully', 'appointment', 0, '2026-05-27 18:26:37'),
(36, 4, 'Appointment Booked', 'Your appointment has been booked successfully', 'appointment', 0, '2026-05-27 18:50:28'),
(37, 7, 'New Appointment', 'You have a new appointment request', 'appointment', 0, '2026-05-27 18:50:28'),
(38, 4, 'Appointment Accepted', 'Your appointment has been accepted', 'appointment', 0, '2026-05-27 18:51:13'),
(39, 4, 'Appointment Booked', 'Your appointment has been booked successfully', 'appointment', 0, '2026-05-29 09:07:22'),
(40, 8, 'New Appointment', 'You have a new appointment request', 'appointment', 0, '2026-05-29 09:07:22'),
(41, 4, 'Appointment Booked', 'Your appointment has been booked successfully', 'appointment', 0, '2026-05-29 09:34:12'),
(42, 8, 'New Appointment', 'You have a new appointment request', 'appointment', 0, '2026-05-29 09:34:12'),
(43, 4, 'Medical Advice Received', 'Your doctor has updated your consultation advice and prescription', 'appointment', 0, '2026-05-29 10:31:06'),
(44, 10, 'Appointment Booked', 'Your appointment has been booked successfully', 'appointment', 0, '2026-05-29 10:33:55'),
(45, 9, 'New Appointment', 'You have a new appointment request', 'appointment', 0, '2026-05-29 10:33:55'),
(46, 10, 'Appointment Accepted', 'Your appointment has been accepted', 'appointment', 0, '2026-05-29 10:37:49'),
(47, 10, 'Medical Advice Received', 'Your doctor has updated your consultation advice and prescription', 'appointment', 0, '2026-05-29 10:38:10'),
(48, 4, 'Appointment Rescheduled', 'Your appointment has been rescheduled to 2026-06-01 at 23:30:00', 'appointment', 0, '2026-05-30 07:25:18'),
(49, 4, 'Appointment Booked', 'Your appointment has been booked successfully', 'appointment', 0, '2026-05-30 12:07:30'),
(50, 6, 'New Appointment', 'You have a new appointment request', 'appointment', 0, '2026-05-30 12:07:30'),
(51, 4, 'Medical Advice Received', 'Your doctor has updated your consultation advice and prescription', 'appointment', 0, '2026-05-30 12:08:19');

-- --------------------------------------------------------

--
-- Table structure for table `patient_health_reports`
--

CREATE TABLE `patient_health_reports` (
  `id` int(11) NOT NULL,
  `appointment_id` int(11) NOT NULL,
  `patient_id` int(11) NOT NULL,
  `doctor_id` int(11) NOT NULL,
  `health_status` varchar(255) NOT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `patient_health_reports`
--

INSERT INTO `patient_health_reports` (`id`, `appointment_id`, `patient_id`, `doctor_id`, `health_status`, `notes`, `created_at`) VALUES
(1, 6, 4, 5, 'Stable', 'to much of stress', '2026-05-25 19:44:51'),
(2, 6, 4, 5, 'Critical', 'need to take rest', '2026-05-26 08:54:53'),
(3, 4, 4, 4, 'Guarded', 'good', '2026-05-27 04:40:52'),
(4, 4, 4, 4, 'Guarded', 'need to take care', '2026-05-27 05:17:38'),
(5, 4, 4, 4, 'Stable', 'need to meet hospital ', '2026-05-27 05:19:13'),
(6, 5, 4, 4, 'Good', 'go to hospital ', '2026-05-27 09:22:16'),
(7, 13, 4, 6, 'Stable', 'good', '2026-05-29 09:08:10'),
(8, 14, 4, 6, 'Stable', 'need to take rest', '2026-05-29 09:35:03'),
(9, 14, 4, 6, 'Stable', 'need to take rest', '2026-05-29 09:53:10'),
(10, 15, 10, 7, 'Stable', 'take fir', '2026-05-29 10:38:33'),
(11, 16, 4, 4, 'Improving', 'need to meet him', '2026-05-30 12:08:40');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('patient','doctor') NOT NULL,
  `profile_photo` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `full_name`, `email`, `phone`, `password_hash`, `role`, `profile_photo`, `created_at`) VALUES
(1, 'mohan ', 'm@g.c', '1234567890', '$2y$10$7B4ywHXy2XrR47God5nS8efH276z4zys3BBcBHO0qhe5UfTbFHlLy', 'patient', NULL, '2026-05-20 18:35:04'),
(4, 'Mohan', 'm1@g.c', '12345', '$2y$10$j27kibvS.q2Xjpe35ss6neIm6e08sZ/AccpsSjOXQFVgeQS8ur8Za', 'patient', 'uploads/avatar_4_1779384459.png', '2026-05-21 16:25:35'),
(6, 'suresh', 'd2@g.c', '2', '$2y$10$QbmQYd/7SAU7.Y4ZUlghUuMP5OcTBZSgNPYKFYX9efs0wD.rtPpIW', 'doctor', 'uploads/avatar_6_1779390053.png', '2026-05-21 17:30:16'),
(7, 'isha', 'i@g.c', '1234567891', '$2y$10$sZFUnH7XlZtllDWfBY.Ds.xEc2BUGMca0/1SGXShbQED4u1PMnhym', 'doctor', 'uploads/doctors/6a14a5cd50cd0_doctor_1779737875582.png', '2026-05-25 19:41:01'),
(8, 'Dr Devudu', 'd3@g.c', '1234567892', '$2y$10$fWm8G.NVkRHgBd0N3sZ08eVxVn0iYJZWgXJEQPKO9zocuyXaVccBC', 'doctor', 'uploads/doctors/6a192eeef133d_doctor_1780035129709.png', '2026-05-29 06:15:10'),
(9, 'raj', 'd4@g.c', '1234567894', '$2y$10$GcqV3UpxonCDfyjPEZpHxO1xKGuuKqw41NROoGGGWNImQNf/bmIpa', 'doctor', 'uploads/doctors/6a194b9b0e26d_doctor_1780042568895.png', '2026-05-29 08:17:31'),
(10, 'fc1mohan', 'fc@g.c', '1234567895', '$2y$10$7s.0yVoIs6iLh7R4H3Y3YuZtvI/oqrzQdScOWWzEifnnFDzYMAPdO', 'patient', NULL, '2026-05-29 10:33:18'),
(11, 'fcd2', 'fcd2@g.c', '1234567896', '$2y$10$d2dKwBVAbyEVQ5tI1juM/u1RgoJn9v3gdrE3AMICTMu6De74X2QHG', 'doctor', 'uploads/doctors/6a196c5fd76c1_doctor_1780050855544.png', '2026-05-29 10:37:19');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `patient_id` (`patient_id`),
  ADD KEY `doctor_id` (`doctor_id`),
  ADD KEY `hospital_id` (`hospital_id`),
  ADD KEY `slot_id` (`slot_id`);

--
-- Indexes for table `auth_tokens`
--
ALTER TABLE `auth_tokens`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `availability_slots`
--
ALTER TABLE `availability_slots`
  ADD PRIMARY KEY (`id`),
  ADD KEY `doctor_id` (`doctor_id`);

--
-- Indexes for table `doctor_profiles`
--
ALTER TABLE `doctor_profiles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_id` (`user_id`),
  ADD KEY `hospital_id` (`hospital_id`);

--
-- Indexes for table `health_report_documents`
--
ALTER TABLE `health_report_documents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `report_id` (`report_id`);

--
-- Indexes for table `hospitals`
--
ALTER TABLE `hospitals`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `hospital_facilities`
--
ALTER TABLE `hospital_facilities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hospital_id` (`hospital_id`);

--
-- Indexes for table `hospital_ratings`
--
ALTER TABLE `hospital_ratings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `hospital_id` (`hospital_id`),
  ADD KEY `patient_id` (`patient_id`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `patient_health_reports`
--
ALTER TABLE `patient_health_reports`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `appointments`
--
ALTER TABLE `appointments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `auth_tokens`
--
ALTER TABLE `auth_tokens`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=99;

--
-- AUTO_INCREMENT for table `availability_slots`
--
ALTER TABLE `availability_slots`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=261;

--
-- AUTO_INCREMENT for table `doctor_profiles`
--
ALTER TABLE `doctor_profiles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `health_report_documents`
--
ALTER TABLE `health_report_documents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `hospitals`
--
ALTER TABLE `hospitals`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `hospital_facilities`
--
ALTER TABLE `hospital_facilities`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `hospital_ratings`
--
ALTER TABLE `hospital_ratings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT for table `patient_health_reports`
--
ALTER TABLE `patient_health_reports`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `appointments`
--
ALTER TABLE `appointments`
  ADD CONSTRAINT `appointments_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `appointments_ibfk_2` FOREIGN KEY (`doctor_id`) REFERENCES `doctor_profiles` (`id`),
  ADD CONSTRAINT `appointments_ibfk_3` FOREIGN KEY (`hospital_id`) REFERENCES `hospitals` (`id`),
  ADD CONSTRAINT `appointments_ibfk_4` FOREIGN KEY (`slot_id`) REFERENCES `availability_slots` (`id`);

--
-- Constraints for table `auth_tokens`
--
ALTER TABLE `auth_tokens`
  ADD CONSTRAINT `auth_tokens_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `availability_slots`
--
ALTER TABLE `availability_slots`
  ADD CONSTRAINT `availability_slots_ibfk_1` FOREIGN KEY (`doctor_id`) REFERENCES `doctor_profiles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `doctor_profiles`
--
ALTER TABLE `doctor_profiles`
  ADD CONSTRAINT `doctor_profiles_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `doctor_profiles_ibfk_2` FOREIGN KEY (`hospital_id`) REFERENCES `hospitals` (`id`);

--
-- Constraints for table `health_report_documents`
--
ALTER TABLE `health_report_documents`
  ADD CONSTRAINT `health_report_documents_ibfk_1` FOREIGN KEY (`report_id`) REFERENCES `patient_health_reports` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hospitals`
--
ALTER TABLE `hospitals`
  ADD CONSTRAINT `hospitals_ibfk_1` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `hospital_facilities`
--
ALTER TABLE `hospital_facilities`
  ADD CONSTRAINT `hospital_facilities_ibfk_1` FOREIGN KEY (`hospital_id`) REFERENCES `hospitals` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `hospital_ratings`
--
ALTER TABLE `hospital_ratings`
  ADD CONSTRAINT `hospital_ratings_ibfk_1` FOREIGN KEY (`hospital_id`) REFERENCES `hospitals` (`id`),
  ADD CONSTRAINT `hospital_ratings_ibfk_2` FOREIGN KEY (`patient_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
