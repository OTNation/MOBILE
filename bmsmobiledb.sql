-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Nov 29, 2026 at 11:46 AM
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
-- Database: `bmsmobiledb`
--

-- --------------------------------------------------------

--
-- Table structure for table `api_tokens`
--

CREATE TABLE `api_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `token_hash` char(64) NOT NULL,
  `expires_at` datetime NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `audit_log`
--

CREATE TABLE `audit_log` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `username` varchar(40) NOT NULL,
  `user_full_name` varchar(120) NOT NULL,
  `action` varchar(24) NOT NULL,
  `table_affected` varchar(80) NOT NULL,
  `record_id` varchar(100) NOT NULL,
  `details` varchar(500) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `audit_log`
--

INSERT INTO `audit_log` (`id`, `user_id`, `username`, `user_full_name`, `action`, `table_affected`, `record_id`, `details`, `created_at`) VALUES
(1, 1, 'admin', 'School Administrator', 'SETUP', 'users', '1', 'Created the initial Administrator account', '2026-11-29 10:31:55'),
(2, 1, 'admin', 'School Administrator', 'LOGIN', 'users', '1', 'Signed in as Administrator', '2026-11-29 10:36:05'),
(3, 1, 'admin', 'School Administrator', 'LOGOUT', 'users', '1', 'Signed out', '2026-11-29 10:36:05'),
(4, 1, 'Admin', 'School Administrator', 'UPDATE', 'users', '1', 'Updated Administrator login credentials and removed any demo account', '2026-11-29 10:40:21'),
(5, 1, 'Admin', 'School Administrator', 'LOGIN', 'users', '1', 'Signed in as Administrator', '2026-11-29 10:40:47'),
(6, 1, 'Admin', 'School Administrator', 'LOGOUT', 'users', '1', 'Signed out', '2026-11-29 10:40:47');

-- --------------------------------------------------------

--
-- Table structure for table `login_attempts`
--

CREATE TABLE `login_attempts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `attempt_key` char(64) NOT NULL,
  `attempted_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `pending_accounts`
--

CREATE TABLE `pending_accounts` (
  `id` char(36) NOT NULL,
  `username` varchar(40) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(120) NOT NULL,
  `role` varchar(40) NOT NULL,
  `staff_no` varchar(80) NOT NULL DEFAULT '',
  `phone` varchar(40) NOT NULL DEFAULT '',
  `email` varchar(254) NOT NULL DEFAULT '',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `records`
--

CREATE TABLE `records` (
  `module_key` varchar(64) NOT NULL,
  `record_id` varchar(100) NOT NULL,
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`data`)),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `records`
--

INSERT INTO `records` (`module_key`, `record_id`, `data`, `created_at`, `updated_at`) VALUES
('activities', 'activities-1', '{\"id\":\"activities-1\",\"house_name\":\"Old Kampala House\",\"term_name\":\"2026 · Term 2\",\"activity_name\":\"Inter-house debate\",\"activity_type\":\"Competition\",\"activity_date\":\"2026-10-22\",\"result\":\"Scheduled\",\"supervisor\":\"Ms. Nambasa\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('activities', 'activities-2', '{\"id\":\"activities-2\",\"house_name\":\"Makerere House\",\"term_name\":\"2026 · Term 2\",\"activity_name\":\"Dormitory duty\",\"activity_type\":\"Duty\",\"activity_date\":\"2026-10-16\",\"result\":\"Scheduled\",\"supervisor\":\"Mr. Okello\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('beds', 'beds-1', '{\"id\":\"beds-1\",\"dormitory_name\":\"Old Kampala Hall\",\"bed_number\":\"OK-014\",\"bed_position\":\"Lower\",\"occupant\":\"Amina Nakato\",\"is_occupied\":\"Occupied\",\"condition_status\":\"Good\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('beds', 'beds-2', '{\"id\":\"beds-2\",\"dormitory_name\":\"Old Kampala Hall\",\"bed_number\":\"OK-015\",\"bed_position\":\"Upper\",\"occupant\":\"Grace Achieng\",\"is_occupied\":\"Occupied\",\"condition_status\":\"Good\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('beds', 'beds-3', '{\"id\":\"beds-3\",\"dormitory_name\":\"Old Kampala Hall\",\"bed_number\":\"OK-016\",\"bed_position\":\"Lower\",\"occupant\":\"—\",\"is_occupied\":\"Available\",\"condition_status\":\"Good\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('beds', 'beds-4', '{\"id\":\"beds-4\",\"dormitory_name\":\"Makerere Hall\",\"bed_number\":\"MK-028\",\"bed_position\":\"Single\",\"occupant\":\"Brian Okello\",\"is_occupied\":\"Occupied\",\"condition_status\":\"Fair\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('boarders', 'boarders-1', '{\"id\":\"boarders-1\",\"student_name\":\"Amina Nakato\",\"house_name\":\"Old Kampala House\",\"bed_number\":\"OK-014\",\"term_name\":\"2026 · Term 2\",\"reporting_date\":\"2026-06-01\",\"special_needs\":\"\",\"status\":\"Resident\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('boarders', 'boarders-2', '{\"id\":\"boarders-2\",\"student_name\":\"Brian Okello\",\"house_name\":\"Makerere House\",\"bed_number\":\"MK-028\",\"term_name\":\"2026 · Term 2\",\"reporting_date\":\"2026-06-01\",\"special_needs\":\"\",\"status\":\"Resident\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('boarders', 'boarders-3', '{\"id\":\"boarders-3\",\"student_name\":\"Grace Achieng\",\"house_name\":\"Old Kampala House\",\"bed_number\":\"OK-015\",\"term_name\":\"2026 · Term 2\",\"reporting_date\":\"2026-06-02\",\"special_needs\":\"Nut allergy\",\"status\":\"Resident\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('classes', 'classes-1', '{\"id\":\"classes-1\",\"class_name\":\"S1\",\"stream\":\"East\",\"class_teacher\":\"Ms. Nambasa\",\"capacity\":\"36\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('classes', 'classes-2', '{\"id\":\"classes-2\",\"class_name\":\"S2\",\"stream\":\"A\",\"class_teacher\":\"Mr. Okello\",\"capacity\":\"40\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('classes', 'classes-3', '{\"id\":\"classes-3\",\"class_name\":\"S3\",\"stream\":\"A\",\"class_teacher\":\"Ms. Achieng\",\"capacity\":\"38\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('classes', 'classes-4', '{\"id\":\"classes-4\",\"class_name\":\"S4\",\"stream\":\"A\",\"class_teacher\":\"Ms. Achieng\",\"capacity\":\"38\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('classes', 'classes-5', '{\"id\":\"classes-5\",\"class_name\":\"S5\",\"stream\":\"Arts\",\"class_teacher\":\"Mr. Kato\",\"capacity\":\"32\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('classes', 'classes-6', '{\"id\":\"classes-6\",\"class_name\":\"S6\",\"stream\":\"Arts\",\"class_teacher\":\"Mr. Kato\",\"capacity\":\"32\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('dormitories', 'dormitories-1', '{\"id\":\"dormitories-1\",\"dormitory_name\":\"Old Kampala Hall\",\"house_name\":\"Old Kampala House\",\"capacity\":\"48\",\"occupied_beds\":\"42\",\"supervisor\":\"Mrs. Auma\",\"condition_status\":\"Good\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('dormitories', 'dormitories-2', '{\"id\":\"dormitories-2\",\"dormitory_name\":\"Makerere Hall\",\"house_name\":\"Makerere House\",\"capacity\":\"56\",\"occupied_beds\":\"51\",\"supervisor\":\"Mr. Kato\",\"condition_status\":\"Fair\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('exeats', 'exeats-1', '{\"id\":\"exeats-1\",\"boarder_name\":\"Amina Nakato\",\"reason\":\"Weekend family visit\",\"departure_date\":\"2026-10-24\",\"expected_return\":\"2026-10-26\",\"actual_return\":\"\",\"collected_by\":\"Sarah Nakato\",\"approved_by\":\"Pending\",\"status\":\"Requested\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('exeats', 'exeats-2', '{\"id\":\"exeats-2\",\"boarder_name\":\"Brian Okello\",\"reason\":\"Medical appointment\",\"departure_date\":\"2026-10-13\",\"expected_return\":\"2026-10-14\",\"actual_return\":\"\",\"collected_by\":\"David Okello\",\"approved_by\":\"Mr. Okello\",\"status\":\"Overdue\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('houses', 'houses-1', '{\"id\":\"houses-1\",\"house_name\":\"Old Kampala House\",\"gender\":\"Girls\",\"house_master\":\"Ms. Nambasa\",\"matron\":\"Mrs. Auma\",\"motto\":\"Strength in unity\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('houses', 'houses-2', '{\"id\":\"houses-2\",\"house_name\":\"Mengo House\",\"gender\":\"Boys\",\"house_master\":\"Mr. Okello\",\"matron\":\"Mr. Kato\",\"motto\":\"Stand with honour\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('houses', 'houses-3', '{\"id\":\"houses-3\",\"house_name\":\"Kibuli House\",\"gender\":\"Girls\",\"house_master\":\"Ms. Achieng\",\"matron\":\"Mrs. Auma\",\"motto\":\"Together we rise\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('houses', 'houses-4', '{\"id\":\"houses-4\",\"house_name\":\"Namirembe House\",\"gender\":\"Boys\",\"house_master\":\"Mr. Kato\",\"matron\":\"Mr. Okello\",\"motto\":\"Aim for excellence\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('houses', 'houses-5', '{\"id\":\"houses-5\",\"house_name\":\"Rubaga House\",\"gender\":\"Girls\",\"house_master\":\"Ms. Nambasa\",\"matron\":\"Mrs. Auma\",\"motto\":\"Courage and service\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('houses', 'houses-6', '{\"id\":\"houses-6\",\"house_name\":\"Nsambya House\",\"gender\":\"Boys\",\"house_master\":\"Mr. Okello\",\"matron\":\"Mr. Kato\",\"motto\":\"Honour through effort\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('houses', 'houses-7', '{\"id\":\"houses-7\",\"house_name\":\"Makerere House\",\"gender\":\"Boys\",\"house_master\":\"Mr. Kato\",\"matron\":\"Mr. Okello\",\"motto\":\"Knowledge and character\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('inspections', 'inspections-1', '{\"id\":\"inspections-1\",\"dormitory_name\":\"Old Kampala Hall\",\"inspection_date\":\"2026-10-15\",\"inspector\":\"Mrs. Auma\",\"cleanliness_score\":\"88\",\"order_score\":\"92\",\"findings\":\"Floors clean; two lockers need labelling.\",\"action_required\":\"Label lockers by Friday\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('meal-attendance', 'meal-attendance-1', '{\"id\":\"meal-attendance-1\",\"boarder_name\":\"Amina Nakato\",\"meal_date\":\"2026-10-15\",\"meal_type\":\"Breakfast\",\"attended\":\"Yes\",\"special_diet\":\"Nut-free\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('meal-attendance', 'meal-attendance-2', '{\"id\":\"meal-attendance-2\",\"boarder_name\":\"Brian Okello\",\"meal_date\":\"2026-10-15\",\"meal_type\":\"Breakfast\",\"attended\":\"Yes\",\"special_diet\":\"—\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('meal-attendance', 'meal-attendance-3', '{\"id\":\"meal-attendance-3\",\"boarder_name\":\"Grace Achieng\",\"meal_date\":\"2026-10-15\",\"meal_type\":\"Breakfast\",\"attended\":\"Yes\",\"special_diet\":\"—\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('meal-plans', 'meal-plans-1', '{\"id\":\"meal-plans-1\",\"term_name\":\"2026 · Term 2\",\"day_of_week\":\"Monday\",\"meal_type\":\"Breakfast\",\"menu\":\"Porridge, eggs and fruit\",\"serving_time\":\"07:00\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('meal-plans', 'meal-plans-2', '{\"id\":\"meal-plans-2\",\"term_name\":\"2026 · Term 2\",\"day_of_week\":\"Monday\",\"meal_type\":\"Lunch\",\"menu\":\"Rice, beans and fresh greens\",\"serving_time\":\"13:00\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('meal-plans', 'meal-plans-3', '{\"id\":\"meal-plans-3\",\"term_name\":\"2026 · Term 2\",\"day_of_week\":\"Monday\",\"meal_type\":\"Supper\",\"menu\":\"Matooke, groundnut sauce and vegetables\",\"serving_time\":\"19:00\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('roll-call-entries', 'roll-call-entries-1', '{\"id\":\"roll-call-entries-1\",\"roll_call\":\"Old Kampala Hall · Night · 20:30\",\"boarder_name\":\"Amina Nakato\",\"status\":\"Present\",\"remark\":\"\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('roll-call-entries', 'roll-call-entries-2', '{\"id\":\"roll-call-entries-2\",\"roll_call\":\"Old Kampala Hall · Night · 20:30\",\"boarder_name\":\"Grace Achieng\",\"status\":\"Unaccounted\",\"remark\":\"Alert house master immediately\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('roll-call-entries', 'roll-call-entries-3', '{\"id\":\"roll-call-entries-3\",\"roll_call\":\"Makerere Hall · Night · 20:30\",\"boarder_name\":\"Brian Okello\",\"status\":\"Present\",\"remark\":\"\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('roll-calls', 'roll-calls-1', '{\"id\":\"roll-calls-1\",\"dormitory_name\":\"Old Kampala Hall\",\"check_date\":\"2026-10-15\",\"check_time\":\"20:30\",\"check_type\":\"Night\",\"conducted_by\":\"Mrs. Auma\",\"present_count\":\"41\",\"absent_count\":\"1\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('roll-calls', 'roll-calls-2', '{\"id\":\"roll-calls-2\",\"dormitory_name\":\"Makerere Hall\",\"check_date\":\"2026-10-15\",\"check_time\":\"20:30\",\"check_type\":\"Night\",\"conducted_by\":\"Mr. Okello\",\"present_count\":\"50\",\"absent_count\":\"1\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('staff', 'staff-1', '{\"id\":\"staff-1\",\"staff_no\":\"ST-001\",\"full_name\":\"Peter Okello\",\"gender\":\"Male\",\"phone\":\"+256 700 100 210\",\"email\":\"p.okello@tororo.school\",\"staff_type\":\"Administration\",\"status\":\"Active\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('staff', 'staff-2', '{\"id\":\"staff-2\",\"staff_no\":\"ST-009\",\"full_name\":\"Sarah Auma\",\"gender\":\"Female\",\"phone\":\"+256 700 100 209\",\"email\":\"s.auma@tororo.school\",\"staff_type\":\"Non-Teaching\",\"status\":\"Active\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('staff', 'staff-3', '{\"id\":\"staff-3\",\"staff_no\":\"ST-014\",\"full_name\":\"Grace Nambasa\",\"gender\":\"Female\",\"phone\":\"+256 700 100 214\",\"email\":\"g.nambasa@tororo.school\",\"staff_type\":\"Teaching\",\"status\":\"Active\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('students', 'students-1', '{\"id\":\"students-1\",\"admission_no\":\"TB-24018\",\"full_name\":\"Amina Nakato\",\"date_of_birth\":\"2009-03-12\",\"gender\":\"Female\",\"class_name\":\"S4\",\"status\":\"Active\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('students', 'students-2', '{\"id\":\"students-2\",\"admission_no\":\"TB-24021\",\"full_name\":\"Brian Okello\",\"date_of_birth\":\"2008-11-02\",\"gender\":\"Male\",\"class_name\":\"S5\",\"status\":\"Active\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('students', 'students-3', '{\"id\":\"students-3\",\"admission_no\":\"TB-23007\",\"full_name\":\"Grace Achieng\",\"date_of_birth\":\"2007-07-18\",\"gender\":\"Female\",\"class_name\":\"S6\",\"status\":\"Active\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('terms', 'terms-1', '{\"id\":\"terms-1\",\"academic_year\":\"2026\",\"term_name\":\"Term 2\",\"start_date\":\"2026-06-01\",\"end_date\":\"2026-08-28\",\"is_current\":\"Yes\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('visitors', 'visitors-1', '{\"id\":\"visitors-1\",\"visitor_name\":\"Sarah Nakato\",\"boarder_name\":\"Amina Nakato\",\"relationship\":\"Parent\",\"phone\":\"+256 700 123 456\",\"id_presented\":\"NIN CM9001123\",\"visit_date\":\"2026-10-11\",\"time_in\":\"10:05\",\"time_out\":\"11:20\",\"items_brought\":\"Personal effects\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('welfare-cases', 'welfare-cases-1', '{\"id\":\"welfare-cases-1\",\"boarder_name\":\"Amina Nakato\",\"case_type\":\"Health\",\"report_date\":\"2026-10-15\",\"details\":\"Reported a mild headache after prep.\",\"handled_by\":\"Mrs. Auma\",\"action_taken\":\"Rested and checked by sick bay.\",\"parent_informed\":\"Yes\",\"status\":\"In Progress\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55'),
('welfare-cases', 'welfare-cases-2', '{\"id\":\"welfare-cases-2\",\"boarder_name\":\"Brian Okello\",\"case_type\":\"Lost Property\",\"report_date\":\"2026-10-14\",\"details\":\"Missing school sweater from dormitory.\",\"handled_by\":\"Mr. Okello\",\"action_taken\":\"Checking dormitory lost property log.\",\"parent_informed\":\"No\",\"status\":\"Open\"}', '2026-11-29 10:31:55', '2026-11-29 10:31:55');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(40) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(120) NOT NULL,
  `role` varchar(40) NOT NULL,
  `linked_id` varchar(80) NOT NULL DEFAULT '',
  `phone` varchar(40) NOT NULL DEFAULT '',
  `email` varchar(254) NOT NULL DEFAULT '',
  `is_active` enum('Active','Disabled') NOT NULL DEFAULT 'Active',
  `last_login` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password_hash`, `full_name`, `role`, `linked_id`, `phone`, `email`, `is_active`, `last_login`, `created_at`, `updated_at`) VALUES
(1, 'Admin', '$2y$10$zgeQGWNvLu56ipiE5q3sxeI08ue3QAjxfa.gTxE1RpY6e3eqb5rjy', 'School Administrator', 'Administrator', '', '', '', 'Active', '2026-11-29 10:40:47', '2026-11-29 10:31:55', '2026-11-29 10:40:47');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `api_tokens`
--
ALTER TABLE `api_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `api_tokens_hash_unique` (`token_hash`),
  ADD KEY `api_tokens_expiry_idx` (`expires_at`),
  ADD KEY `api_tokens_user_fk` (`user_id`);

--
-- Indexes for table `audit_log`
--
ALTER TABLE `audit_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `audit_log_created_at_idx` (`created_at`),
  ADD KEY `audit_log_record_idx` (`table_affected`,`record_id`),
  ADD KEY `audit_log_user_fk` (`user_id`);

--
-- Indexes for table `login_attempts`
--
ALTER TABLE `login_attempts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `login_attempts_window_idx` (`attempt_key`,`attempted_at`);

--
-- Indexes for table `pending_accounts`
--
ALTER TABLE `pending_accounts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `pending_accounts_username_unique` (`username`),
  ADD KEY `pending_accounts_created_at_idx` (`created_at`);

--
-- Indexes for table `records`
--
ALTER TABLE `records`
  ADD PRIMARY KEY (`module_key`,`record_id`),
  ADD KEY `records_updated_at_idx` (`updated_at`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_username_unique` (`username`),
  ADD KEY `users_active_idx` (`is_active`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `api_tokens`
--
ALTER TABLE `api_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `audit_log`
--
ALTER TABLE `audit_log`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `login_attempts`
--
ALTER TABLE `login_attempts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `api_tokens`
--
ALTER TABLE `api_tokens`
  ADD CONSTRAINT `api_tokens_user_fk` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `audit_log`
--
ALTER TABLE `audit_log`
  ADD CONSTRAINT `audit_log_user_fk` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
