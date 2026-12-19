-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 19, 2026 at 11:02 AM
-- Server version: 8.0.46
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `lost_found`
--

-- --------------------------------------------------------

--
-- Table structure for table `claims`
--

CREATE TABLE `claims` (
  `claim_id` int NOT NULL,
  `item_id` int NOT NULL,
  `user_id` int NOT NULL,
  `claim_date` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `claim_status` varchar(20) NOT NULL DEFAULT 'pending',
  `owner_answer` text,
  `claimant_return_consent` tinyint(1) NOT NULL DEFAULT '0',
  `decision_reason` varchar(1000) DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `claimant_return_confirmed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `claims`
--

INSERT INTO `claims` (`claim_id`, `item_id`, `user_id`, `claim_date`, `claim_status`, `owner_answer`, `claimant_return_consent`, `decision_reason`, `reviewed_at`, `claimant_return_confirmed_at`) VALUES
(2, 2, 1, '2026-10-12 21:49:34', 'approved', NULL, 0, NULL, NULL, '2026-10-13 12:52:47'),
(5, 11, 3, '2026-10-13 09:00:29', 'approved', 'it is cracked', 1, NULL, '2026-10-13 12:46:58', '2026-10-13 12:48:01');

-- --------------------------------------------------------

--
-- Table structure for table `claim_experience_feedback`
--

CREATE TABLE `claim_experience_feedback` (
  `feedback_id` bigint NOT NULL,
  `claim_id` int NOT NULL,
  `user_id` int NOT NULL,
  `rating` tinyint UNSIGNED NOT NULL,
  `message` varchar(1000) NOT NULL DEFAULT '',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `claim_match_feedback`
--

CREATE TABLE `claim_match_feedback` (
  `feedback_id` bigint NOT NULL,
  `user_id` int NOT NULL,
  `source_item_id` int NOT NULL,
  `matched_item_id` int NOT NULL,
  `feedback` varchar(20) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `claim_messages`
--

CREATE TABLE `claim_messages` (
  `message_id` bigint NOT NULL,
  `claim_id` int NOT NULL,
  `sender_user_id` int NOT NULL,
  `message_body` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `claim_messages`
--

INSERT INTO `claim_messages` (`message_id`, `claim_id`, `sender_user_id`, `message_body`, `created_at`) VALUES
(4, 5, 3, 'thanks', '2026-10-13 09:51:31'),
(5, 5, 1, 'any time', '2026-10-13 09:54:25');

-- --------------------------------------------------------

--
-- Table structure for table `email_change_requests`
--

CREATE TABLE `email_change_requests` (
  `user_id` int NOT NULL,
  `pending_email` varchar(100) NOT NULL,
  `token_hash` char(64) NOT NULL,
  `expires_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `items`
--

CREATE TABLE `items` (
  `item_id` int NOT NULL,
  `user_id` int NOT NULL,
  `item_name` varchar(100) NOT NULL,
  `description` text,
  `category` varchar(50) DEFAULT NULL,
  `status` varchar(20) NOT NULL,
  `location` varchar(150) DEFAULT NULL,
  `date_lost_found` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `image` varchar(255) DEFAULT NULL,
  `owner_hint` text,
  `resolved_at` datetime DEFAULT NULL,
  `resolution_type` varchar(30) DEFAULT NULL,
  `reporter_return_consent` tinyint(1) NOT NULL DEFAULT '0',
  `claimant_return_consent` tinyint(1) NOT NULL DEFAULT '0',
  `private_handover_contact` text,
  `private_handover_latitude` decimal(10,7) DEFAULT NULL,
  `private_handover_longitude` decimal(10,7) DEFAULT NULL,
  `last_confirmed_at` datetime DEFAULT NULL,
  `reporter_return_confirmed_at` datetime DEFAULT NULL,
  `is_hidden` tinyint(1) NOT NULL DEFAULT '0',
  `moderation_reason` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `items`
--

INSERT INTO `items` (`item_id`, `user_id`, `item_name`, `description`, `category`, `status`, `location`, `date_lost_found`, `created_at`, `image`, `owner_hint`, `resolved_at`, `resolution_type`, `reporter_return_consent`, `claimant_return_consent`, `private_handover_contact`, `private_handover_latitude`, `private_handover_longitude`, `last_confirmed_at`, `reporter_return_confirmed_at`, `is_hidden`, `moderation_reason`) VALUES
(1, 2, 'Student ID', '', 'Documents', 'lost', 'KILIFI', '2026-10-12', '2026-10-11 21:56:33', NULL, NULL, '2026-10-13 03:22:18', 'reporter_found', 0, 0, NULL, NULL, NULL, NULL, NULL, 0, NULL),
(2, 2, 'exam card', 'found at school', 'Electronics', 'found', 'KILIFI', '2026-09-29', '2026-10-11 23:33:20', NULL, NULL, '2026-10-13 00:49:34', 'owner_claim', 1, 0, NULL, NULL, NULL, NULL, '2026-10-13 12:48:45', 0, NULL),
(11, 1, 'Book', '', 'Documents', 'found', 'Kilifi', '2026-10-08', '2026-10-13 08:38:25', '6b95a8b11364a1b0c6aef33aee1e8170.jpg', 'Black and cracked', '2026-10-13 12:46:58', 'owner_claim', 0, 0, 'Call 0110513073', -3.6167162, 39.8655796, NULL, '2026-10-13 12:53:50', 0, NULL),
(12, 1, 'Key', 'Found with padlock at the school compound on Friday morning', 'Other', 'found', 'Kenya', '2026-10-07', '2026-10-13 10:37:39', '1b750881b23657ce5b05fa3b6c1f73b8.jpg', 'Two keys', NULL, NULL, 0, 0, 'At school', -3.6166984, 39.8656009, NULL, NULL, 0, NULL),
(13, 2, 'dcijhkg', 'yuj dfc', 'Clothing', 'lost', 'rdf', '2026-10-01', '2026-10-15 12:32:32', NULL, 'sdfdyjfuhj', NULL, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, 0, NULL),
(14, 2, 'dcijhkg', 'yuj dfc', 'Clothing', 'lost', 'rdf', '2026-10-01', '2026-10-15 12:32:38', NULL, 'sdfdyjfuhj', NULL, NULL, 0, 0, NULL, NULL, NULL, NULL, NULL, 0, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `item_categories`
--

CREATE TABLE `item_categories` (
  `category_id` int NOT NULL,
  `name` varchar(80) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `item_categories`
--

INSERT INTO `item_categories` (`category_id`, `name`, `is_active`, `created_at`) VALUES
(1, 'Electronics', 1, '2026-10-13 00:50:38'),
(2, 'Documents', 1, '2026-10-13 00:50:38'),
(3, 'Clothing', 1, '2026-10-13 00:50:38'),
(4, 'Bags', 1, '2026-10-13 00:50:38'),
(5, 'Other', 1, '2026-10-13 00:50:38');

-- --------------------------------------------------------

--
-- Table structure for table `password_resets`
--

CREATE TABLE `password_resets` (
  `user_id` int NOT NULL,
  `token_hash` char(64) NOT NULL,
  `expires_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `site_feedback`
--

CREATE TABLE `site_feedback` (
  `feedback_id` int NOT NULL,
  `user_id` int DEFAULT NULL,
  `category` varchar(40) NOT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `site_settings`
--

CREATE TABLE `site_settings` (
  `setting_key` varchar(80) NOT NULL,
  `setting_value` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `site_settings`
--

INSERT INTO `site_settings` (`setting_key`, `setting_value`) VALUES
('contact_email', ''),
('site_logo', ''),
('site_name', 'LOST AND FOUND');

-- --------------------------------------------------------

--
-- Table structure for table `system_activity_logs`
--

CREATE TABLE `system_activity_logs` (
  `log_id` bigint NOT NULL,
  `actor_user_id` int DEFAULT NULL,
  `action` varchar(80) NOT NULL,
  `details` varchar(500) NOT NULL DEFAULT '',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `system_activity_logs`
--

INSERT INTO `system_activity_logs` (`log_id`, `actor_user_id`, `action`, `details`, `created_at`) VALUES
(1, 1, 'appearance_preference_updated', 'dark', '2026-10-13 01:11:55'),
(2, 1, 'appearance_preference_updated', 'light', '2026-10-13 01:41:52'),
(45, 2, 'user_logout', 'Signed out', '2026-10-13 08:06:38'),
(46, 1, 'user_login', 'Successful sign-in', '2026-10-13 08:08:34'),
(47, 2, 'user_login', 'Successful sign-in', '2026-10-13 08:09:25'),
(48, 1, 'user_login', 'Successful sign-in', '2026-10-13 08:34:23'),
(49, 1, 'item_reported', 'Item ID 11', '2026-10-13 08:38:25'),
(50, 3, 'user_login', 'Successful sign-in', '2026-10-13 08:58:40'),
(51, 3, 'claim_submitted', 'Item ID 11', '2026-10-13 09:00:32'),
(52, 2, 'user_login', 'Successful sign-in', '2026-10-13 09:06:14'),
(53, 2, 'claim_needs_info', 'Claim ID 5; item ID 11; reason: Is it cracked or still in good condition', '2026-10-13 09:08:02'),
(54, 3, 'claim_information_submitted', 'Claim ID 5', '2026-10-13 09:09:02'),
(55, 2, 'claim_approved', 'Claim ID 5; item ID 11', '2026-10-13 09:47:02'),
(56, 3, 'item_return_confirmed', 'Claim ID 5', '2026-10-13 09:48:01'),
(57, 2, 'item_return_confirmed', 'Item ID 2', '2026-10-13 09:48:45'),
(58, 3, 'claim_message_sent', 'Claim ID 5', '2026-10-13 09:51:31'),
(59, 1, 'user_login', 'Successful sign-in', '2026-10-13 09:52:22'),
(60, 1, 'item_return_confirmed', 'Claim ID 2', '2026-10-13 09:52:47'),
(61, 1, 'item_return_confirmed', 'Item ID 11', '2026-10-13 09:53:50'),
(62, 1, 'claim_message_sent', 'Claim ID 5', '2026-10-13 09:54:25'),
(63, 1, 'user_login', 'Successful sign-in', '2026-10-13 10:33:03'),
(64, 1, 'item_reported', 'Item ID 12', '2026-10-13 10:37:39'),
(65, 1, 'user_logout', 'Signed out', '2026-10-13 11:56:30'),
(66, 2, 'user_login', 'Successful sign-in', '2026-10-13 12:03:41'),
(67, 2, 'user_logout', 'Signed out', '2026-10-14 20:14:07'),
(68, 2, 'user_login', 'Successful sign-in', '2026-10-14 20:15:04'),
(69, 2, 'user_logout', 'Signed out', '2026-10-14 22:21:50'),
(70, 2, 'user_login', 'Successful sign-in', '2026-10-14 22:22:10'),
(71, 2, 'item_reported', 'Item ID 13', '2026-10-15 12:32:32'),
(72, 2, 'item_reported', 'Item ID 14', '2026-10-15 12:32:38'),
(73, 2, 'possible_duplicate_report', 'Item ID 14', '2026-10-15 12:32:38');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(20) NOT NULL DEFAULT 'user',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `profile_photo` varchar(255) DEFAULT NULL,
  `preferred_language` varchar(5) NOT NULL DEFAULT 'en'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `full_name`, `email`, `phone`, `password`, `role`, `created_at`, `profile_photo`, `preferred_language`) VALUES
(1, 'Abigael Joy', 'abigaeljoy98@gmail.com', '0110513073', '$2y$10$wF0Ie8sinOwROSH4z30SFuXL9wMBb8hLymFzohWT1ZwkUsN/1kNdO', 'user', '2026-10-11 21:28:14', NULL, 'en'),
(2, 'Abigael Imbala', 'imbalajoy@gmail.com', '0733460083', '$2y$10$sc19z88.OvYiWnEdU17AG.2KR2ZXqbKflVZn75Cj82e/clEgQuC6K', 'admin', '2026-10-11 21:34:37', NULL, 'en'),
(3, 'jacob', 'paulinemangobahati@gmail.com', '0715902776', '$2y$10$WK4Mi5BcCTJydeGrn/rume4hA9ksdEf34C/MH9s9lJg2EgGeHeCzW', 'user', '2026-10-12 20:00:37', NULL, 'en');

-- --------------------------------------------------------

--
-- Table structure for table `user_account_status`
--

CREATE TABLE `user_account_status` (
  `user_id` int NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `suspension_reason` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_notifications`
--

CREATE TABLE `user_notifications` (
  `notification_id` bigint NOT NULL,
  `user_id` int NOT NULL,
  `kind` varchar(20) NOT NULL,
  `message` varchar(500) NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user_notifications`
--

INSERT INTO `user_notifications` (`notification_id`, `user_id`, `kind`, `message`, `is_read`, `created_at`) VALUES
(12, 1, 'claims', 'A possible owner submitted a claim for Book.', 1, '2026-10-13 09:00:29'),
(13, 3, 'claims', 'Your claim for Book was submitted for administrator review.', 1, '2026-10-13 09:00:32'),
(14, 3, 'claims', 'More information requested for Book: Is it cracked or still in good condition', 1, '2026-10-13 09:07:58'),
(15, 1, 'claims', 'The claimant provided additional information for Book.', 1, '2026-10-13 09:09:02'),
(16, 3, 'claims', 'Claim approved for Book.', 1, '2026-10-13 09:46:58'),
(17, 1, 'claims', 'The claimant confirmed receiving Book.', 1, '2026-10-13 09:48:01'),
(18, 1, 'claims', 'The finder confirmed the return. Please confirm it in My Claims.', 1, '2026-10-13 09:48:45'),
(19, 1, 'claims', 'You have a new private handover message about Book.', 1, '2026-10-13 09:51:31'),
(20, 2, 'claims', 'The claimant confirmed receiving exam card.', 1, '2026-10-13 09:52:47'),
(21, 3, 'claims', 'The finder confirmed the return. Please confirm it in My Claims.', 1, '2026-10-13 09:53:50'),
(22, 3, 'claims', 'You have a new private handover message about Book.', 1, '2026-10-13 09:54:25');

-- --------------------------------------------------------

--
-- Table structure for table `user_settings`
--

CREATE TABLE `user_settings` (
  `user_id` int NOT NULL,
  `notification_email_claims` tinyint(1) NOT NULL DEFAULT '1',
  `notification_email_items` tinyint(1) NOT NULL DEFAULT '1',
  `notification_web_claims` tinyint(1) NOT NULL DEFAULT '1',
  `notification_web_items` tinyint(1) NOT NULL DEFAULT '1',
  `preferred_categories` text,
  `preferred_location` varchar(150) NOT NULL DEFAULT '',
  `theme` varchar(10) NOT NULL DEFAULT 'light',
  `updated_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `user_settings`
--

INSERT INTO `user_settings` (`user_id`, `notification_email_claims`, `notification_email_items`, `notification_web_claims`, `notification_web_items`, `preferred_categories`, `preferred_location`, `theme`, `updated_at`) VALUES
(1, 1, 1, 1, 1, NULL, '', 'light', '2026-10-13 01:41:52'),
(2, 1, 1, 1, 1, NULL, '', 'light', '2026-10-13 01:02:02'),
(3, 1, 1, 1, 1, NULL, '', 'light', '2026-10-13 11:33:01');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `claims`
--
ALTER TABLE `claims`
  ADD PRIMARY KEY (`claim_id`),
  ADD KEY `item_id` (`item_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `claim_experience_feedback`
--
ALTER TABLE `claim_experience_feedback`
  ADD PRIMARY KEY (`feedback_id`),
  ADD UNIQUE KEY `uq_claim_experience_feedback` (`claim_id`,`user_id`),
  ADD KEY `fk_claim_experience_user` (`user_id`);

--
-- Indexes for table `claim_match_feedback`
--
ALTER TABLE `claim_match_feedback`
  ADD PRIMARY KEY (`feedback_id`),
  ADD UNIQUE KEY `uq_match_feedback` (`user_id`,`source_item_id`,`matched_item_id`),
  ADD KEY `fk_match_feedback_source` (`source_item_id`),
  ADD KEY `fk_match_feedback_matched` (`matched_item_id`);

--
-- Indexes for table `claim_messages`
--
ALTER TABLE `claim_messages`
  ADD PRIMARY KEY (`message_id`),
  ADD KEY `idx_claim_messages` (`claim_id`,`created_at`),
  ADD KEY `fk_claim_messages_sender` (`sender_user_id`);

--
-- Indexes for table `email_change_requests`
--
ALTER TABLE `email_change_requests`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `pending_email` (`pending_email`),
  ADD UNIQUE KEY `token_hash` (`token_hash`),
  ADD KEY `idx_email_change_expires_at` (`expires_at`);

--
-- Indexes for table `items`
--
ALTER TABLE `items`
  ADD PRIMARY KEY (`item_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `item_categories`
--
ALTER TABLE `item_categories`
  ADD PRIMARY KEY (`category_id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `token_hash` (`token_hash`),
  ADD KEY `idx_password_resets_expires_at` (`expires_at`);

--
-- Indexes for table `site_feedback`
--
ALTER TABLE `site_feedback`
  ADD PRIMARY KEY (`feedback_id`),
  ADD KEY `fk_site_feedback_user` (`user_id`);

--
-- Indexes for table `site_settings`
--
ALTER TABLE `site_settings`
  ADD PRIMARY KEY (`setting_key`);

--
-- Indexes for table `system_activity_logs`
--
ALTER TABLE `system_activity_logs`
  ADD PRIMARY KEY (`log_id`),
  ADD KEY `idx_activity_created_at` (`created_at`),
  ADD KEY `idx_activity_actor` (`actor_user_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `user_account_status`
--
ALTER TABLE `user_account_status`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `user_notifications`
--
ALTER TABLE `user_notifications`
  ADD PRIMARY KEY (`notification_id`),
  ADD KEY `idx_user_notifications` (`user_id`,`is_read`,`created_at`);

--
-- Indexes for table `user_settings`
--
ALTER TABLE `user_settings`
  ADD PRIMARY KEY (`user_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `claims`
--
ALTER TABLE `claims`
  MODIFY `claim_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `claim_experience_feedback`
--
ALTER TABLE `claim_experience_feedback`
  MODIFY `feedback_id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `claim_match_feedback`
--
ALTER TABLE `claim_match_feedback`
  MODIFY `feedback_id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `claim_messages`
--
ALTER TABLE `claim_messages`
  MODIFY `message_id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `items`
--
ALTER TABLE `items`
  MODIFY `item_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `item_categories`
--
ALTER TABLE `item_categories`
  MODIFY `category_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `site_feedback`
--
ALTER TABLE `site_feedback`
  MODIFY `feedback_id` int NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `system_activity_logs`
--
ALTER TABLE `system_activity_logs`
  MODIFY `log_id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=74;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `user_notifications`
--
ALTER TABLE `user_notifications`
  MODIFY `notification_id` bigint NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `claims`
--
ALTER TABLE `claims`
  ADD CONSTRAINT `claims_ibfk_1` FOREIGN KEY (`item_id`) REFERENCES `items` (`item_id`),
  ADD CONSTRAINT `claims_ibfk_2` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `claim_experience_feedback`
--
ALTER TABLE `claim_experience_feedback`
  ADD CONSTRAINT `fk_claim_experience_claim` FOREIGN KEY (`claim_id`) REFERENCES `claims` (`claim_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_claim_experience_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `claim_match_feedback`
--
ALTER TABLE `claim_match_feedback`
  ADD CONSTRAINT `fk_match_feedback_matched` FOREIGN KEY (`matched_item_id`) REFERENCES `items` (`item_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_match_feedback_source` FOREIGN KEY (`source_item_id`) REFERENCES `items` (`item_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_match_feedback_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `claim_messages`
--
ALTER TABLE `claim_messages`
  ADD CONSTRAINT `fk_claim_messages_claim` FOREIGN KEY (`claim_id`) REFERENCES `claims` (`claim_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_claim_messages_sender` FOREIGN KEY (`sender_user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `items`
--
ALTER TABLE `items`
  ADD CONSTRAINT `items_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `site_feedback`
--
ALTER TABLE `site_feedback`
  ADD CONSTRAINT `fk_site_feedback_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `system_activity_logs`
--
ALTER TABLE `system_activity_logs`
  ADD CONSTRAINT `fk_activity_actor` FOREIGN KEY (`actor_user_id`) REFERENCES `users` (`user_id`) ON DELETE SET NULL;

--
-- Constraints for table `user_account_status`
--
ALTER TABLE `user_account_status`
  ADD CONSTRAINT `fk_account_status_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `user_notifications`
--
ALTER TABLE `user_notifications`
  ADD CONSTRAINT `fk_user_notifications_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;

--
-- Constraints for table `user_settings`
--
ALTER TABLE `user_settings`
  ADD CONSTRAINT `fk_user_settings_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
