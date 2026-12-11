-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 07, 2026 at 09:03 AM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `migo`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin_profiles`
--

CREATE TABLE `admin_profiles` (
  `id` char(36) NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `role` varchar(255) NOT NULL DEFAULT 'admin',
  `status` varchar(255) NOT NULL DEFAULT 'active',
  `avatar_path` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admin_profiles`
--

INSERT INTO `admin_profiles` (`id`, `user_id`, `full_name`, `email`, `role`, `status`, `avatar_path`, `created_at`, `updated_at`) VALUES
('01a21c42-a111-752f-8654-4819a05ac524', 1, 'System Administrator', 'admin@migo.test', 'super_admin', 'active', NULL, '2026-11-27 01:07:38', '2026-11-27 01:07:38'),
('01a21c42-a1dd-7dba-9bb3-e37ae0d60112', 2, 'Olivia Operations', 'ops@migo.test', 'operations_admin', 'active', NULL, '2026-11-27 01:07:38', '2026-11-27 01:07:38'),
('01a21c42-a2a3-7d12-8d6c-16f08c6bd308', 3, 'Sam Support', 'support@migo.test', 'support_staff', 'active', 'admin-avatars/wiaGILJAKuYVK1ae7J5gMjelWqi8MJIQu6GPwTDb.jpg', '2026-11-27 01:07:38', '2026-12-01 23:01:12'),
('01a21c42-a367-740c-8f7e-9b4d8cc84fd5', 4, 'Sid Suspended', 'suspended-staff@migo.test', 'support_staff', 'suspended', NULL, '2026-11-27 01:07:38', '2026-11-27 01:07:38'),
('01a21c48-adaa-7600-8382-6110efbe43b3', 26, 'Dana Demo', 'sedemodiodana+ss1@gmail.com', 'operations_admin', 'active', NULL, '2026-11-27 01:14:14', '2026-11-27 01:14:14'),
('01a230b5-9081-786e-86dc-ee09f62e712e', 30, 'Elisha Mondragon', 'sedemodiodana+ss2@gmail.com', 'support_staff', 'active', NULL, '2026-12-01 00:25:35', '2026-12-01 00:25:35');

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` char(36) NOT NULL,
  `admin_id` char(36) DEFAULT NULL,
  `action` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `subject_type` varchar(30) DEFAULT NULL,
  `subject_id` char(36) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `admin_id`, `action`, `description`, `subject_type`, `subject_id`, `created_at`) VALUES
('004172be-3454-4068-973a-545bc3419fb1', '01a21c42-a111-752f-8654-4819a05ac524', 'rider.accreditation.for_final_approval', NULL, 'rider', '01a23fbd-2384-72f1-85ea-b33999e29def', '2026-12-03 22:51:22'),
('01c46d0f-e9e3-4a23-b788-6792a89218ac', NULL, 'complaint.filed', NULL, 'complaint', '01a22a9c-aa81-7441-9116-c1309227215b', '2026-11-29 20:00:40'),
('0987628b-c4b7-4b08-8b6e-eed2c9a6838d', '01a21c42-a111-752f-8654-4819a05ac524', 'complaint.penalty_applied', 'suspend_7', 'complaint', '01a21c42-b3d4-7ac0-871d-ed793fa5d676', '2026-11-22 20:07:43'),
('1299f302-e009-4b09-8e33-9391191828f5', '01a21c42-a111-752f-8654-4819a05ac524', 'dispatch.settings_updated', 'nearby_radius_km: default -> 3; auto_offline_seconds: default -> 300; approaching_radius_meters: default -> 500; trial_hours: default -> 72; trial_daily_limit: default -> 3; orientation_daily_limit: default -> 30; migocars_max_passengers: 4 -> 6', 'dispatch_settings', NULL, '2026-11-29 22:37:59'),
('13ad0124-bdee-4027-bc03-f0872c79909b', '01a21c42-a111-752f-8654-4819a05ac524', 'weather.advisory_cancelled', 'HEAVY RAIN', 'weather_advisory', NULL, '2026-12-01 19:46:16'),
('15c7f62e-7539-40db-9d68-eee2a9ffb869', '01a21c42-a111-752f-8654-4819a05ac524', 'complaint.rejected', 'no reason', 'complaint', '01a23060-d5e4-7e49-a9fe-6c7f3f0cc06f', '2026-11-30 22:54:07'),
('1d8eb134-ed40-43fa-b917-5413910c42ab', '01a21c42-a1dd-7dba-9bb3-e37ae0d60112', 'rider.orientation.scheduled', '2026-12-08 15:48:00 @ Cebu City (facilitator: Olivia Operations)', 'rider', '01a24ef2-5c51-760c-80bd-b958c559fc90', '2026-12-06 23:48:32'),
('1e47c3de-317f-4628-9167-5e96de23988a', '01a21c42-a111-752f-8654-4819a05ac524', 'rider.orientation.scheduled', '2026-12-11 14:50:00 @ cebu (facilitator: System Administrator)', 'rider', '01a23fbd-2384-72f1-85ea-b33999e29def', '2026-12-03 22:50:51'),
('26c7aacd-b009-4e13-887a-70e928d8dae9', NULL, 'complaint.filed', NULL, 'complaint', '01a24f58-6545-7d37-8dd9-872a8a0acafd', '2026-12-06 23:12:02'),
('2b1e1adf-9b66-4b03-a48b-b362e8d57d6e', NULL, 'complaint.filed', NULL, 'complaint', '01a21c42-b3da-7a51-84f6-96a13b6d2a2e', '2026-11-21 19:07:43'),
('2bc8e38c-507f-4d76-9684-e57a7792a69c', '01a21c42-a111-752f-8654-4819a05ac524', 'weather.advisory_posted', 'PAGASA info: HEAVY RAIN', 'weather_advisory', NULL, '2026-12-01 19:36:16'),
('2c09c205-90fd-427a-ae52-884f82a86471', '01a21c42-a1dd-7dba-9bb3-e37ae0d60112', 'rider.documents.verified', NULL, 'rider', '01a24ef2-5c51-760c-80bd-b958c559fc90', '2026-12-06 23:24:23'),
('34ac3052-14dd-464b-874c-8ada34b6b15d', '01a21c42-a111-752f-8654-4819a05ac524', 'rider.reactivated', NULL, 'rider', '01a21c42-b2bb-7f85-b23d-e3312612993c', '2026-11-30 01:10:01'),
('37a281df-594b-4813-ae14-d6770f61f3a2', NULL, 'complaint.filed', NULL, 'complaint', '01a22c10-79eb-79d2-a32f-8ed0ce56a14b', '2026-11-30 02:46:47'),
('38eff8f6-df53-4c34-93fe-33d59fbc1974', '01a21c42-a2a3-7d12-8d6c-16f08c6bd308', 'complaint.resolved', 'SAFEEEE', 'complaint', '01a22c10-79eb-79d2-a32f-8ed0ce56a14b', '2026-11-30 02:50:10'),
('39c5ae44-d2f8-4c99-bab9-190a1f2ec337', NULL, 'complaint.filed', NULL, 'complaint', '01a22a89-07bb-74a3-a1dd-564d2540ef99', '2026-11-29 19:39:13'),
('39c61430-a0f9-423b-9f29-8c6b88f05917', NULL, 'complaint.filed', NULL, 'complaint', '01a21c42-b3db-74fd-93cc-140fd0067621', '2026-11-27 01:07:43'),
('3c60c977-10fc-4b14-9602-1ed46dd90bfe', '01a21c42-a1dd-7dba-9bb3-e37ae0d60112', 'rider.approved', NULL, 'rider', '01a24ef2-5c51-760c-80bd-b958c559fc90', '2026-12-06 23:19:53'),
('3e3d89c4-92f2-4c9a-b620-b8890ce011c3', '01a21c42-a1dd-7dba-9bb3-e37ae0d60112', 'rider.inspection.passed', NULL, 'rider', '01a24ef2-5c51-760c-80bd-b958c559fc90', '2026-12-06 23:49:32'),
('42869760-a38d-4594-abc7-2da59700d9a6', NULL, 'complaint.filed', NULL, 'complaint', '01a21c42-b3d9-7ee1-bed2-502c378b574e', '2026-11-25 23:07:43'),
('44fd1641-299a-4c93-b336-813f89d7da59', '01a21c42-a1dd-7dba-9bb3-e37ae0d60112', 'rider.accreditation.for_final_approval', NULL, 'rider', '01a24ef2-5c51-760c-80bd-b958c559fc90', '2026-12-06 23:49:32'),
('481c0c90-a9e4-42a9-8d2d-13684b140158', '01a21c42-a111-752f-8654-4819a05ac524', 'rider.approved', NULL, 'rider', '01a23fbd-2384-72f1-85ea-b33999e29def', '2026-12-03 22:49:58'),
('48ffa0d4-7a12-448c-a1d1-4cc72952c4d5', '01a21c42-a2a3-7d12-8d6c-16f08c6bd308', 'complaint.investigation_started', 'pending -> under_investigation', 'complaint', '01a22a9c-aa81-7441-9116-c1309227215b', '2026-11-29 20:00:56'),
('4e88473b-b236-44ce-add2-73eb96742634', NULL, 'complaint.filed', NULL, 'complaint', '01a22a7a-37cd-754b-9409-66ffe14dd856', '2026-11-29 19:23:02'),
('50afa358-9fc2-424a-a4ea-8f1388b0e9da', '01a21c42-a2a3-7d12-8d6c-16f08c6bd308', 'complaint.investigation_started', 'pending -> under_investigation', 'complaint', '01a21c42-b3db-74fd-93cc-140fd0067621', '2026-11-28 04:49:54'),
('52f3454c-68a2-4a67-aaba-2cc110427b82', '01a21c42-a111-752f-8654-4819a05ac524', 'rider.accreditation.granted', NULL, 'rider', '01a23fbd-2384-72f1-85ea-b33999e29def', '2026-12-03 22:51:26'),
('569f670b-eeb7-4b5b-bf94-b368109085f6', '01a21c42-a111-752f-8654-4819a05ac524', 'weather.advisory_posted', 'PAGASA orange: HEAVY RAIN', 'weather_advisory', NULL, '2026-12-02 16:17:33'),
('57bcc3b7-49c0-4fca-8c9b-78ba19a9b7c1', NULL, 'complaint.filed', NULL, 'complaint', '01a21c42-b3d8-78b4-9d77-fcfd1b9aa7f8', '2026-11-25 00:07:43'),
('5a7433b0-3663-4ed8-8f11-90d00c13fe88', '01a21c42-a1dd-7dba-9bb3-e37ae0d60112', 'rider.accreditation.granted', NULL, 'rider', '01a24ef2-5c51-760c-80bd-b958c559fc90', '2026-12-06 23:49:38'),
('5cc8fcb8-ab77-4f12-859d-408d2cb31607', '01a21c42-a111-752f-8654-4819a05ac524', 'complaint.investigation_started', 'pending -> under_investigation', 'complaint', '01a22a89-07bb-74a3-a1dd-564d2540ef99', '2026-11-29 19:39:47'),
('5e1426cc-ab5a-4928-8247-f098720d267c', '01a21c42-a1dd-7dba-9bb3-e37ae0d60112', 'weather.advisory_posted', 'PAGASA yellow: HEAVY RAIN', 'weather_advisory', NULL, '2026-12-01 18:58:31'),
('603dbbb5-8f69-4e57-8452-8c46f79def3d', NULL, 'complaint.filed', NULL, 'complaint', '01a21c42-b3d9-7410-bed2-502c370fc120', '2026-11-20 22:07:43'),
('65542a29-ac5a-44e8-834f-998de0e7d9d5', '01a21c42-a111-752f-8654-4819a05ac524', 'rider.approved', NULL, 'rider', '01a21c42-ab06-7e08-8d6a-249b374374e5', '2026-11-30 22:13:43'),
('655c6c12-27f2-43e5-a15c-9b699b501d0c', '01a21c42-a111-752f-8654-4819a05ac524', 'weather.advisory_posted', 'PAGASA orange: HEAVY RAIN', 'weather_advisory', NULL, '2026-12-02 19:17:49'),
('67af329c-7f07-4650-b31f-32d10208b243', '01a21c42-a111-752f-8654-4819a05ac524', 'dispatch.settings_updated', 'trial_hours: 72 -> 48', 'dispatch_settings', NULL, '2026-12-03 22:23:55'),
('6c11c827-3baf-4eff-abcb-c6f04b03c392', '01a21c42-a2a3-7d12-8d6c-16f08c6bd308', 'complaint.investigation_started', 'pending -> under_investigation', 'complaint', '01a24f58-6545-7d37-8dd9-872a8a0acafd', '2026-12-06 23:13:47'),
('6e24d4a9-ecd5-4326-93ec-6ca4e3bababa', NULL, 'complaint.filed', NULL, 'complaint', '01a21c42-b3d3-7c41-970f-c95b262ecda9', '2026-11-24 01:07:43'),
('6e33f35d-4ace-4002-a645-7231f10c32aa', NULL, 'complaint.filed', NULL, 'complaint', '01a23060-d5e4-7e49-a9fe-6c7f3f0cc06f', '2026-11-30 22:53:02'),
('6f43f710-b986-4a37-9f4b-69e6d5c99672', '01a21c42-a111-752f-8654-4819a05ac524', 'rider.orientation.completed', 'Attended. ', 'rider', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', '2026-11-27 01:25:43'),
('7583a114-65e3-4a2b-99b3-889bbc0c0566', '01a21c42-a111-752f-8654-4819a05ac524', 'subscription.plan_created', 'Plan MINI TRIAL created at ₱350', 'subscription_plan', '4', '2026-12-06 22:32:05'),
('7639a5e6-0263-4be6-94fa-b5bdb588ea39', '01a21c42-a111-752f-8654-4819a05ac524', 'rider.documents.verified', NULL, 'rider', '01a23fbd-2384-72f1-85ea-b33999e29def', '2026-12-03 22:50:33'),
('7899a7db-7e39-4bf8-a24f-0db1cd6d9c95', NULL, 'complaint.filed', NULL, 'complaint', '01a21c42-b3d4-7ac0-871d-ed793fa5d676', '2026-11-21 20:07:43'),
('7ace53c6-8c64-464a-be99-ff9943ee9102', '01a21c42-a111-752f-8654-4819a05ac524', 'rider.approved', NULL, 'rider', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', '2026-11-27 01:25:10'),
('7b2bedc9-13f1-4279-ba8b-c61032c96aff', '01a21c42-a111-752f-8654-4819a05ac524', 'rider.accreditation.for_final_approval', NULL, 'rider', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', '2026-11-27 01:26:10'),
('8acd4b09-c1da-402f-a06b-9006767e8a09', '01a21c42-a2a3-7d12-8d6c-16f08c6bd308', 'complaint.rejected', 'There is no solid evidence', 'complaint', '01a22233-a900-7031-a663-b9a390236100', '2026-11-28 04:51:22'),
('8e262cf2-83fd-4ee2-81d8-e32cf55e329a', '01a21c42-a111-752f-8654-4819a05ac524', 'complaint.resolved', 'testing SOS', 'complaint', '01a22a89-07bb-74a3-a1dd-564d2540ef99', '2026-11-29 19:40:00'),
('8f48b6d2-4820-484a-97eb-95a7959391f3', '01a21c42-a1dd-7dba-9bb3-e37ae0d60112', 'weather.advisory_cancelled', 'HEAVY RAIN', 'weather_advisory', NULL, '2026-12-01 19:11:56'),
('8f8b0303-e822-47c9-9a45-b39c2b0cb303', NULL, 'complaint.filed', NULL, 'complaint', '01a22c0a-b69d-7e6e-a947-2324b6aedeb5', '2026-11-30 02:40:29'),
('91f4edbd-462f-4862-8a0a-b8df73a411b4', '01a21c42-a111-752f-8654-4819a05ac524', 'rider.orientation.completed', 'Attended. ', 'rider', '01a23fbd-2384-72f1-85ea-b33999e29def', '2026-12-03 22:50:56'),
('964f39ee-ad3c-4c2d-90a3-1074ad8eade0', NULL, 'complaint.filed', NULL, 'complaint', '01a21c42-b3d7-7316-8d1f-a775a2a860b5', '2026-11-22 00:07:43'),
('979a4cc2-ea8b-4716-80bb-708abd67d8df', '01a21c42-a111-752f-8654-4819a05ac524', 'weather.advisory_posted', 'PAGASA info: HEAVY RAIN', 'weather_advisory', NULL, '2026-12-01 19:46:35'),
('994e8069-e425-41ff-a72f-68f763cc2311', '01a21c42-a111-752f-8654-4819a05ac524', 'subscription.plan_updated', 'Plan MINI TRIAL updated (₱350, 7 days)', 'subscription_plan', '4', '2026-12-06 22:32:56'),
('9a91e2d9-4dfe-4e68-ba1b-da2790e94c51', NULL, 'complaint.filed', NULL, 'complaint', '01a21c42-b3ce-7bce-af16-8ccb3c0eae93', '2026-11-25 21:07:43'),
('9d5e7c1a-f394-444d-8876-ace0c595dd90', '01a21c42-a111-752f-8654-4819a05ac524', 'rider.inspection.passed', NULL, 'rider', '01a23fbd-2384-72f1-85ea-b33999e29def', '2026-12-03 22:51:22'),
('a146734e-a72d-4450-bbb0-ae713b703937', '01a21c42-a111-752f-8654-4819a05ac524', 'rider.documents.failed', 'No uploaded files', 'rider', '01a21c42-ab06-7e08-8d6a-249b374374e5', '2026-11-30 22:29:59'),
('a4e6aa4d-b663-4ec5-8d58-bbf7a2a1ba7c', NULL, 'complaint.filed', NULL, 'complaint', '01a21c42-b3db-7fef-93cc-140fd0bfd5be', '2026-11-22 23:07:43'),
('a8f252ce-06ac-4053-81bb-c0352475b76f', '01a21c42-a2a3-7d12-8d6c-16f08c6bd308', 'complaint.investigation_started', 'pending -> under_investigation', 'complaint', '01a22a7a-37cd-754b-9409-66ffe14dd856', '2026-11-29 19:38:27'),
('c26be626-2087-4cfa-a284-d6b1b9a34f4a', '01a21c42-a2a3-7d12-8d6c-16f08c6bd308', 'complaint.resolved', 'Test SOS for rider', 'complaint', '01a22a9c-aa81-7441-9116-c1309227215b', '2026-11-29 20:01:31'),
('ca11be3d-d992-48d6-910b-91b0c23d3144', '01a21c42-a111-752f-8654-4819a05ac524', 'weather.advisory_posted', 'PAGASA orange: HEAVY RAIN', 'weather_advisory', NULL, '2026-12-04 02:39:23'),
('d1d4a299-bff3-436c-bb55-b04d86f6a29d', '01a21c42-a1dd-7dba-9bb3-e37ae0d60112', 'rider.orientation.completed', 'Attended. ', 'rider', '01a24ef2-5c51-760c-80bd-b958c559fc90', '2026-12-06 23:48:39'),
('d666e782-544b-43f6-b49f-86cdd573280d', '01a21c42-a111-752f-8654-4819a05ac524', 'complaint.penalty_applied', 'warning', 'complaint', '01a21c42-b3d7-7316-8d1f-a775a2a860b5', '2026-11-23 00:07:43'),
('d9f86111-9418-4cf2-bff3-f2654880d9f1', '01a21c42-a111-752f-8654-4819a05ac524', 'rider.documents.verified', NULL, 'rider', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', '2026-11-27 01:25:17'),
('ddbbb48f-8e36-4bd0-a991-5176111674e8', '01a21c42-a2a3-7d12-8d6c-16f08c6bd308', 'complaint.resolved', 'False Alarm', 'complaint', '01a22a7a-37cd-754b-9409-66ffe14dd856', '2026-11-29 19:38:51'),
('e01c87f5-6f37-4f2d-b01e-b50b731174bc', '01a21c42-a111-752f-8654-4819a05ac524', 'rider.inspection.passed', NULL, 'rider', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', '2026-11-27 01:26:10'),
('e87788f5-94bc-438a-84c0-4cbb900fd333', '01a21c42-a111-752f-8654-4819a05ac524', 'weather.advisory_posted', 'PAGASA info: HEAVY RAIN', 'weather_advisory', NULL, '2026-12-06 17:13:25'),
('e9da855f-33f3-4b07-ac8b-90bfec8341ce', '01a21c42-a2a3-7d12-8d6c-16f08c6bd308', 'complaint.investigation_started', 'pending -> under_investigation', 'complaint', '01a22c10-79eb-79d2-a32f-8ed0ce56a14b', '2026-11-30 02:49:31'),
('eaf0bbb0-270c-4206-b9d4-2e48d14467e0', '01a21c42-a111-752f-8654-4819a05ac524', 'rider.accreditation.granted', NULL, 'rider', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', '2026-11-27 01:26:13'),
('f05e1471-e29e-43df-b700-68c2f373abba', NULL, 'complaint.filed', NULL, 'complaint', '01a22233-a900-7031-a663-b9a390236100', '2026-11-28 04:49:00'),
('fb233364-a118-40ce-b11a-b4af778a6dc0', '01a21c42-a111-752f-8654-4819a05ac524', 'weather.advisory_cancelled', 'HEAVY RAIN', 'weather_advisory', NULL, '2026-12-06 22:15:40'),
('fe4d5981-06b2-4426-8aeb-f8d86494d440', '01a21c42-a111-752f-8654-4819a05ac524', 'rider.orientation.scheduled', '2026-11-28 17:25:00 @ CEBU (facilitator: System Administrator)', 'rider', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', '2026-11-27 01:25:39');

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `id` char(36) NOT NULL,
  `booking_reference` varchar(20) DEFAULT NULL,
  `service_type` varchar(12) NOT NULL DEFAULT 'MIGOMOTO',
  `passenger_id` char(36) DEFAULT NULL,
  `rider_id` char(36) DEFAULT NULL,
  `passenger_count` tinyint(3) UNSIGNED DEFAULT NULL,
  `pickup_location` varchar(255) NOT NULL,
  `destination` varchar(255) NOT NULL,
  `pickup_lat` decimal(10,7) DEFAULT NULL,
  `pickup_lng` decimal(10,7) DEFAULT NULL,
  `destination_lat` decimal(10,7) DEFAULT NULL,
  `destination_lng` decimal(10,7) DEFAULT NULL,
  `notes` varchar(300) DEFAULT NULL,
  `recipient_name` varchar(120) DEFAULT NULL,
  `recipient_phone` varchar(30) DEFAULT NULL,
  `item_description` varchar(255) DEFAULT NULL,
  `package_size` varchar(20) DEFAULT NULL,
  `delivery_vehicle` varchar(20) DEFAULT NULL,
  `estimated_distance` decimal(8,2) DEFAULT NULL,
  `estimated_duration` int(10) UNSIGNED DEFAULT NULL,
  `estimated_fare` decimal(10,2) DEFAULT NULL,
  `final_fare` decimal(10,2) DEFAULT NULL,
  `booking_status` varchar(30) NOT NULL DEFAULT 'pending',
  `booking_date` timestamp NULL DEFAULT NULL,
  `requested_at` timestamp NULL DEFAULT NULL,
  `search_started_at` timestamp NULL DEFAULT NULL,
  `current_search_radius_km` decimal(5,2) DEFAULT NULL,
  `last_expansion_at` timestamp NULL DEFAULT NULL,
  `assigned_at` timestamp NULL DEFAULT NULL,
  `arrived_at` timestamp NULL DEFAULT NULL,
  `started_at` timestamp NULL DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `cancelled_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`id`, `booking_reference`, `service_type`, `passenger_id`, `rider_id`, `passenger_count`, `pickup_location`, `destination`, `pickup_lat`, `pickup_lng`, `destination_lat`, `destination_lng`, `notes`, `recipient_name`, `recipient_phone`, `item_description`, `package_size`, `delivery_vehicle`, `estimated_distance`, `estimated_duration`, `estimated_fare`, `final_fare`, `booking_status`, `booking_date`, `requested_at`, `search_started_at`, `current_search_radius_km`, `last_expansion_at`, `assigned_at`, `arrived_at`, `started_at`, `completed_at`, `cancelled_at`, `created_at`, `updated_at`) VALUES
('01a221cb-3d15-72fd-be71-1b81666073c5', 'BK-261128-BLIFC', 'MIGOCARS', '01a21c42-a807-7cdd-8a04-143e88e2bf02', NULL, 1, 'Lutac, Cebu, Central Visayas, 6037, Philippines', 'South Poblacion, Na-alad, Naga, Cebu, Central Visayas, 6037, Philippines', 10.2468150, 123.7280500, 10.2037821, 123.7548561, NULL, NULL, NULL, NULL, NULL, NULL, 7.30, 18, 144.50, NULL, 'cancelled_by_passenger', '2026-11-28 02:54:57', '2026-11-28 02:54:57', '2026-11-28 02:54:57', 1.00, '2026-11-28 02:54:57', NULL, NULL, NULL, NULL, '2026-11-28 02:55:22', '2026-11-28 02:54:57', '2026-11-28 02:55:22'),
('01a221cb-ee84-7851-999a-02c882c52aa3', 'BK-261128-UR4XV', 'MIGOMOTO', '01a21c42-a807-7cdd-8a04-143e88e2bf02', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 1, 'Lutac, Cebu, Central Visayas, 6037, Philippines', 'Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines', 10.2468150, 123.7280500, 10.2043189, 123.7549283, NULL, NULL, NULL, NULL, NULL, NULL, 7.24, 18, 82.40, 65.92, 'completed', '2026-11-28 02:55:42', '2026-11-28 02:55:42', '2026-11-28 02:55:42', 1.00, '2026-11-28 02:55:42', '2026-11-28 02:55:48', '2026-11-28 02:56:19', '2026-11-28 03:30:22', '2026-11-28 04:42:51', NULL, '2026-11-28 02:55:42', '2026-11-28 04:42:51'),
('01a22a5f-bce8-7f8d-aadf-75f66077bfb7', 'BK-261130-3S5ME', 'MIGOMOTO', '01a22a48-b554-7e1c-b3e1-5a4b3e29b212', NULL, 1, 'Lutac, Cebu, Central Visayas, 6037, Philippines', 'South Poblacion, Na-alad, Naga, Cebu, Central Visayas, 6037, Philippines', 10.2468150, 123.7280500, 10.2048046, 123.7522701, NULL, NULL, NULL, NULL, NULL, NULL, 6.98, 17, 79.80, NULL, 'cancelled_by_passenger', '2026-11-29 18:54:07', '2026-11-29 18:54:07', '2026-11-29 18:54:07', 2.00, '2026-11-29 18:54:31', NULL, NULL, NULL, NULL, '2026-11-29 18:54:50', '2026-11-29 18:54:07', '2026-11-29 18:54:50'),
('01a22a79-7c7a-7ab4-9f51-94e2468c919a', 'BK-261130-7PGW4', 'MIGOMOTO', '01a22a48-b554-7e1c-b3e1-5a4b3e29b212', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 1, 'Lutac, Cebu, Central Visayas, 6037, Philippines', 'Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines', 10.2468150, 123.7280500, 10.2042756, 123.7552648, NULL, NULL, NULL, NULL, NULL, NULL, 7.27, 18, 82.70, 82.70, 'completed', '2026-11-29 19:22:14', '2026-11-29 19:22:14', '2026-11-29 19:22:14', 1.00, '2026-11-29 19:22:14', '2026-11-29 19:22:19', '2026-11-29 19:22:26', '2026-11-29 19:22:58', '2026-11-29 20:02:15', NULL, '2026-11-29 19:22:14', '2026-11-29 20:02:15'),
('01a22b38-bcfe-7c5e-a100-3d35e7b3f6c8', 'BK-261130-49JA8', 'MIGOMOTO', '01a22a48-b554-7e1c-b3e1-5a4b3e29b212', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 1, 'Lutac, Cebu, Central Visayas, 6037, Philippines', 'Natalio Bacalso Avenue, Sangat, Cebu, Central Visayas, 6018, Philippines', 10.2468150, 123.7280500, 10.1325040, 123.6875905, NULL, NULL, NULL, NULL, NULL, NULL, 17.50, 42, 185.00, 185.00, 'completed', '2026-11-29 22:51:08', '2026-11-29 22:51:08', '2026-11-29 22:51:08', 1.00, '2026-11-29 22:51:08', '2026-11-29 22:51:14', '2026-11-29 22:51:58', '2026-11-29 22:52:34', '2026-11-29 22:52:37', NULL, '2026-11-29 22:51:08', '2026-11-29 22:52:37'),
('01a22c08-1968-7220-a74a-259e32e4b473', 'BK-261130-2G2A1', 'MIGOMOTO', '01a22a48-b554-7e1c-b3e1-5a4b3e29b212', NULL, 1, 'Lutac, Cebu, Central Visayas, 6037, Philippines', 'Bamboo Village, Basak Pardo, Cebu City, Central Visayas, 6000, Philippines', 10.2468150, 123.7280500, 10.2877796, 123.8643990, NULL, NULL, NULL, NULL, NULL, NULL, 20.28, 49, 212.80, NULL, 'cancelled_by_passenger', '2026-11-30 02:37:38', '2026-11-30 02:37:38', '2026-11-30 02:37:38', 2.00, '2026-11-30 02:38:02', NULL, NULL, NULL, NULL, '2026-11-30 02:38:11', '2026-11-30 02:37:38', '2026-11-30 02:38:11'),
('01a22c09-6c9a-7c83-8300-0639672e7100', 'BK-261130-OHUBB', 'MIGOMOTO', '01a22a48-b554-7e1c-b3e1-5a4b3e29b212', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 1, 'Lutac, Cebu, Central Visayas, 6037, Philippines', 'Villordon Street, Poblacion Ward Ⅰ, Calajo-an, Minglanilla, Cebu, Central Visayas, 6064, Philippines', 10.2468150, 123.7280500, 10.2450909, 123.7975520, NULL, NULL, NULL, NULL, NULL, NULL, 9.89, 24, 108.90, 108.90, 'completed', '2026-11-30 02:39:04', '2026-11-30 02:39:04', '2026-11-30 02:39:04', 1.00, '2026-11-30 02:39:04', '2026-11-30 02:39:10', '2026-11-30 02:39:28', '2026-11-30 02:39:44', '2026-11-30 02:50:56', NULL, '2026-11-30 02:39:04', '2026-11-30 02:50:56'),
('01a23060-8ee2-72e9-937d-874228fd3c8d', 'BK-261201-7PVVQ', 'MIGOMOTO', '01a22a48-b554-7e1c-b3e1-5a4b3e29b212', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 1, 'Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines', 'Saremaa, Pahina Central, Duljo Fatima, Cebu City, Central Visayas, 6000, Philippines', 10.2043992, 123.7548374, 10.2969630, 123.8930978, NULL, NULL, NULL, NULL, NULL, NULL, 23.79, 58, 247.90, 247.90, 'completed', '2026-11-30 22:52:44', '2026-11-30 22:52:44', '2026-11-30 22:52:44', 1.00, '2026-11-30 22:52:44', '2026-11-30 22:52:57', '2026-12-01 00:03:11', '2026-12-01 00:03:13', '2026-12-01 00:03:15', NULL, '2026-11-30 22:52:44', '2026-12-01 00:03:15'),
('01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 'BK-261202-ASD53', 'MIGOMOTO', '01a234a2-7f16-74e9-bc9c-99b7f339c793', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 1, 'Cebu South Road, South Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines', 'ARC Towers Suite 1903, Natalio Bacalso Avenue, Laguna, San Nicolas Proper, Calamba, Cebu City, Central Visayas, 6000, Philippines', 10.2043540, 123.7547998, 10.2980367, 123.8880893, 'naa ko may ref dapit', NULL, NULL, NULL, NULL, NULL, 23.30, 56, 243.00, 194.40, 'completed', '2026-12-01 18:45:17', '2026-12-01 18:45:17', '2026-12-01 18:45:17', 1.00, '2026-12-01 18:45:17', '2026-12-01 18:45:24', '2026-12-01 18:47:52', '2026-12-01 18:47:55', '2026-12-01 18:58:44', NULL, '2026-12-01 18:45:17', '2026-12-01 18:58:44'),
('01a234a6-6599-7876-abfd-7de42e5beb95', 'BK-261202-JHOV5', 'MIGOMOTO', '01a234a5-c592-7947-b653-6ddcd7baddf0', NULL, 1, 'Cebu South Road, South Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines', 'ARC Towers Suite 1903, Natalio Bacalso Avenue, Laguna, San Nicolas Proper, Calamba, Cebu City, Central Visayas, 6000, Philippines', 10.2043540, 123.7547998, 10.2980367, 123.8880893, NULL, NULL, NULL, NULL, NULL, NULL, 23.30, 56, 243.00, NULL, 'cancelled_by_passenger', '2026-12-01 18:47:29', '2026-12-01 18:47:29', '2026-12-01 18:47:29', 1.00, '2026-12-01 18:47:29', NULL, NULL, NULL, NULL, '2026-12-01 21:25:01', '2026-12-01 18:47:29', '2026-12-01 21:25:01'),
('01a23537-66df-7fdb-9649-755d5a9b33c1', 'BK-261202-6FXS3', 'MIGOMOTO', '01a234a5-c592-7947-b653-6ddcd7baddf0', NULL, 1, 'Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines', 'ARC Towers Suite 1903, Natalio Bacalso Avenue, Laguna, San Nicolas Proper, Calamba, Cebu City, Central Visayas, 6000, Philippines', 10.2043615, 123.7548169, 10.2980367, 123.8880893, NULL, NULL, NULL, NULL, NULL, NULL, 23.30, 56, 243.00, NULL, 'cancelled_by_passenger', '2026-12-01 21:25:52', '2026-12-01 21:25:52', '2026-12-01 21:25:53', 1.00, '2026-12-01 21:25:53', NULL, NULL, NULL, NULL, '2026-12-01 21:26:25', '2026-12-01 21:25:52', '2026-12-01 21:26:25'),
('01a23539-426a-7083-81e2-471328e00043', 'BK-261202-H6PCF', 'MIGOMOTO', '01a234a5-c592-7947-b653-6ddcd7baddf0', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 1, 'Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines', 'Cebu I.T. Park, Kasambagan, Cebu City, Central Visayas, 6000, Philippines', 10.2043615, 123.7548169, 10.3307983, 123.9068258, NULL, NULL, NULL, NULL, NULL, NULL, 28.31, 68, 293.10, 234.48, 'completed', '2026-12-01 21:27:54', '2026-12-01 21:27:54', '2026-12-01 21:27:54', 1.00, '2026-12-01 21:27:54', '2026-12-01 21:28:03', '2026-12-01 21:36:39', '2026-12-01 21:36:48', '2026-12-02 19:57:56', NULL, '2026-12-01 21:27:54', '2026-12-02 19:57:56'),
('01a23a0e-23be-7697-b87f-b1fee19d6162', 'BK-261203-RXD7U', 'MIGOMOTO', '01a22a48-b554-7e1c-b3e1-5a4b3e29b212', NULL, 1, 'Lutac, Cebu, Central Visayas, 6037, Philippines', 'Cebu South Road, South Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines', 10.2468150, 123.7280500, 10.2047962, 123.7550692, NULL, NULL, NULL, NULL, NULL, NULL, 7.19, 18, 81.90, NULL, 'cancelled_by_passenger', '2026-12-02 19:58:54', '2026-12-02 19:58:54', '2026-12-02 19:58:54', 3.00, '2026-12-02 19:59:36', NULL, NULL, NULL, NULL, '2026-12-02 19:59:56', '2026-12-02 19:58:54', '2026-12-02 19:59:56'),
('01a23a0f-8ad2-7618-a411-9010f0c7ce98', 'BK-261203-G2AOY', 'MIGOMOTO', '01a22a48-b554-7e1c-b3e1-5a4b3e29b212', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 1, 'Lutac, Cebu, Central Visayas, 6037, Philippines', 'South Poblacion, Tinaan, Naga, Cebu, Central Visayas, 6037, Philippines', 10.2468150, 123.7280500, 10.2033388, 123.7512903, NULL, NULL, NULL, NULL, NULL, NULL, 7.10, 18, 81.00, 81.00, 'completed', '2026-12-02 20:00:26', '2026-12-02 20:00:26', '2026-12-02 20:00:26', 1.00, '2026-12-02 20:00:26', '2026-12-02 20:00:39', '2026-12-02 20:12:53', '2026-12-02 20:12:57', '2026-12-02 20:22:13', NULL, '2026-12-02 20:00:26', '2026-12-02 20:22:13'),
('01a23a26-9caf-77eb-afbc-d5891552b69d', 'BK-261203-15F32', 'MIGOMOTO', '01a22a48-b554-7e1c-b3e1-5a4b3e29b212', NULL, 1, 'Lutac, Cebu, Central Visayas, 6037, Philippines', 'Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines', 10.2468150, 123.7280500, 10.2044489, 123.7551394, NULL, NULL, NULL, NULL, NULL, NULL, 7.24, 18, 82.40, NULL, 'cancelled_by_passenger', '2026-12-02 20:25:38', '2026-12-02 20:25:38', '2026-12-02 20:29:23', 2.00, '2026-12-02 20:29:46', NULL, NULL, NULL, NULL, '2026-12-02 20:29:49', '2026-12-02 20:25:38', '2026-12-02 20:29:49'),
('01a23a2f-35c7-733f-bd16-c3dc6feb6bc6', 'BK-261203-Z2NH6', 'MIGOMOTO', '01a22a48-b554-7e1c-b3e1-5a4b3e29b212', NULL, 1, 'Lutac, Cebu, Central Visayas, 6037, Philippines', 'Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines', 10.2468150, 123.7280500, 10.2044489, 123.7551394, NULL, NULL, NULL, NULL, NULL, NULL, 7.24, 18, 82.40, NULL, 'no_rider_found', '2026-12-02 20:35:02', '2026-12-02 20:35:02', '2026-12-02 20:35:02', 8.00, '2026-12-02 20:37:46', NULL, NULL, NULL, NULL, NULL, '2026-12-02 20:35:02', '2026-12-02 20:38:06'),
('01a23a3d-a40e-72d0-80c1-5323ad5590ca', 'BK-261203-RFGVW', 'MIGOMOTO', '01a22a48-b554-7e1c-b3e1-5a4b3e29b212', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 1, 'Lutac, Cebu, Central Visayas, 6037, Philippines', 'Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines', 10.2468150, 123.7280500, 10.2044489, 123.7551394, NULL, NULL, NULL, NULL, NULL, NULL, 7.24, 18, 82.40, 82.40, 'completed', '2026-12-02 20:50:47', '2026-12-02 20:50:47', '2026-12-02 20:54:00', 1.00, '2026-12-02 20:54:00', '2026-12-02 20:54:15', '2026-12-02 20:55:44', '2026-12-02 20:55:52', '2026-12-02 21:00:36', NULL, '2026-12-02 20:50:47', '2026-12-02 21:00:36'),
('01a23fd4-b174-7a08-9956-f003f573efc9', 'BK-261204-NVNI0', 'MIGOMOTO', '01a22a48-b554-7e1c-b3e1-5a4b3e29b212', NULL, 1, 'Lutac, Cebu, Central Visayas, 6037, Philippines', 'McVill, Poblacion Ward Ⅱ, Tulay, Minglanilla, Cebu, Central Visayas, 6064, Philippines', 10.2468150, 123.7280500, 10.2426301, 123.7907305, NULL, NULL, NULL, NULL, NULL, NULL, 8.94, 22, 99.40, NULL, 'cancelled_by_passenger', '2026-12-03 22:53:53', '2026-12-03 22:53:53', '2026-12-03 22:53:53', 8.00, '2026-12-03 22:55:42', NULL, NULL, NULL, NULL, '2026-12-03 22:56:06', '2026-12-03 22:53:53', '2026-12-03 22:56:06'),
('01a23fd7-a4f4-763d-b3e1-c66b41ef76c3', 'BK-261204-KCMBP', 'MIGOCARS', '01a22a48-b554-7e1c-b3e1-5a4b3e29b212', '01a23fbd-2384-72f1-85ea-b33999e29def', 6, 'Lutac, Cebu, Central Visayas, 6037, Philippines', 'SM Seaside, SRP Shared Pedestrian Bike Lane, SM Seaside City Cebu, Duljo Fatima, Cebu City, Central Visayas, 6000, Philippines', 10.2468150, 123.7280500, 10.2801807, 123.8817515, 'may tindahan', NULL, NULL, NULL, NULL, NULL, 22.39, 54, 370.85, 370.85, 'completed', '2026-12-03 22:57:06', '2026-12-03 22:57:06', '2026-12-03 22:57:06', 1.00, '2026-12-03 22:57:06', '2026-12-03 22:57:24', '2026-12-03 22:58:02', '2026-12-03 22:58:05', '2026-12-03 22:58:08', NULL, '2026-12-03 22:57:06', '2026-12-03 22:58:08'),
('01a24e16-1339-790a-af96-fae4fea5b410', 'BK-261207-DE8AH', 'MIGOMOTO', '01a2352e-7a6f-7fd2-9afc-3e27458b07fd', NULL, 1, 'Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines', 'Pasil National High School - Night, L. Flores Street, Tabo-an, Pasil, Duljo Fatima, Cebu City, Central Visayas, 6000, Philippines', 10.2043882, 123.7548450, 10.2906260, 123.8940545, NULL, NULL, NULL, NULL, NULL, NULL, 23.40, 57, 244.00, NULL, 'cancelled_by_passenger', '2026-12-06 17:19:59', '2026-12-06 17:19:59', '2026-12-06 17:19:59', 1.00, '2026-12-06 17:19:59', NULL, NULL, NULL, NULL, '2026-12-06 17:20:12', '2026-12-06 17:19:59', '2026-12-06 17:20:12'),
('01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 'BK-261207-7GSXW', 'MIGOCARS', '01a2352e-7a6f-7fd2-9afc-3e27458b07fd', '01a23fbd-2384-72f1-85ea-b33999e29def', 1, 'Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines', 'Upper Mohon, Lawaan I, Talisay, Cebu, Central Visayas, 6045, Philippines', 10.2043874, 123.7548425, 10.2571403, 123.8210290, NULL, NULL, NULL, NULL, NULL, NULL, 12.12, 30, 216.80, 173.44, 'completed', '2026-12-06 17:20:28', '2026-12-06 17:20:28', '2026-12-06 17:20:28', 2.00, '2026-12-06 17:20:51', '2026-12-06 17:21:06', '2026-12-06 17:30:26', '2026-12-06 17:36:11', '2026-12-06 21:40:45', NULL, '2026-12-06 17:20:28', '2026-12-06 21:40:45'),
('01a24f09-b3f4-7a9f-8248-7815627284c8', 'BK-261207-SLX53', 'MIGOCARS', '01a2352e-7a6f-7fd2-9afc-3e27458b07fd', NULL, 1, 'Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines', 'Liloan Norte Elementary School, Liloan Norte, Inabanga, Bohol, Central Visayas, 6332, Philippines', 10.2044012, 123.7548382, 10.0206267, 124.1065784, NULL, NULL, NULL, NULL, NULL, NULL, 56.67, 137, 885.05, NULL, 'cancelled_by_passenger', '2026-12-06 21:46:05', '2026-12-06 21:46:05', '2026-12-06 21:46:05', 3.00, '2026-12-06 21:46:46', NULL, NULL, NULL, NULL, '2026-12-06 21:47:00', '2026-12-06 21:46:05', '2026-12-06 21:47:00'),
('01a24f0a-e478-7d60-9a67-e0eb57406a2c', 'BK-261207-PDLZB', 'MIGOCARS', '01a2352e-7a6f-7fd2-9afc-3e27458b07fd', NULL, 1, 'Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines', 'Ilaud, Tambooc, Bohol, Central Visayas, 6332, Philippines', 10.2043950, 123.7548426, 10.0222057, 124.0821472, NULL, NULL, NULL, NULL, NULL, NULL, 53.51, 129, 837.65, NULL, 'cancelled_by_passenger', '2026-12-06 21:47:23', '2026-12-06 21:47:23', '2026-12-06 21:47:23', 3.00, '2026-12-06 21:48:06', NULL, NULL, NULL, NULL, '2026-12-06 21:48:17', '2026-12-06 21:47:23', '2026-12-06 21:48:17'),
('01a24f0c-0e95-74a3-a834-50a9fac7315a', 'BK-261207-4QEVM', 'MIGOCARS', '01a2352e-7a6f-7fd2-9afc-3e27458b07fd', NULL, 1, 'Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines', 'Poblacion Sur, Kabawan, Comaang, Bohol, Central Visayas, 6332, Philippines', 10.2043926, 123.7548425, 9.9595906, 124.0351939, NULL, NULL, NULL, NULL, NULL, NULL, 53.33, 128, 834.95, NULL, 'cancelled_by_passenger', '2026-12-06 21:48:39', '2026-12-06 21:48:39', '2026-12-06 21:48:39', 8.00, '2026-12-06 21:50:21', NULL, NULL, NULL, NULL, '2026-12-06 21:50:41', '2026-12-06 21:48:39', '2026-12-06 21:50:41'),
('01a24f3a-ad47-773f-acf8-c3cdf9e893fc', 'BK-261207-FZNEK', 'MIGOMOTO', '01a22a48-b554-7e1c-b3e1-5a4b3e29b212', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 1, 'Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines', 'Natalio Bacalso Avenue, North Poblacion, Tuyan, Naga, Cebu, Central Visayas, 6037, Philippines', 10.2044002, 123.7548387, 10.2260659, 123.7654100, NULL, NULL, NULL, NULL, NULL, NULL, 3.47, 9, 44.70, 44.70, 'completed', '2026-12-06 22:39:35', '2026-12-06 22:39:35', '2026-12-06 22:39:35', 8.00, '2026-12-06 22:41:56', '2026-12-06 22:42:02', '2026-12-06 22:42:06', '2026-12-06 22:42:09', '2026-12-06 22:42:16', NULL, '2026-12-06 22:39:35', '2026-12-06 22:42:16'),
('01a24f56-0a14-7b53-a0e6-9078537dac2d', 'BK-261207-6HCML', 'MIGOMOTO', '01a22a48-b554-7e1c-b3e1-5a4b3e29b212', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 1, 'Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines', 'Poblacion I, Carcar, Cebu, Central Visayas, 6019, Philippines', 10.2044036, 123.7548390, 10.1056657, 123.6336789, NULL, NULL, NULL, NULL, NULL, NULL, 22.38, 54, 233.80, 233.80, 'completed', '2026-12-06 23:09:28', '2026-12-06 23:09:28', '2026-12-06 23:09:28', 8.00, '2026-12-06 23:11:37', '2026-12-06 23:11:45', '2026-12-06 23:14:53', '2026-12-06 23:15:59', '2026-12-06 23:16:17', NULL, '2026-12-06 23:09:28', '2026-12-06 23:16:17'),
('039a1690-b0a0-4d20-bc20-445c3fba95f8', 'BK-261120-ZGIA8', 'MIGODALA', '01a21c42-a683-7958-8a85-e9b230836fe4', '01a21c42-b1f9-74b0-b419-731e42a827a0', NULL, 'Davao Doctors Hospital', 'Ateneo de Davao University', 7.0705000, 125.6130000, 7.0645000, 125.6118000, NULL, 'Carmen Villanueva', '09171234567', 'Documents in a brown envelope', 'small', NULL, 0.88, 3, 30.00, 30.00, 'completed', '2026-11-20 01:28:00', '2026-11-20 01:28:00', '2026-11-20 01:28:00', 1.00, NULL, '2026-11-20 01:29:00', '2026-11-20 01:34:00', '2026-11-20 01:36:00', '2026-11-20 01:39:00', NULL, '2026-11-20 01:28:00', '2026-11-20 01:28:00'),
('1042db3c-4d56-45bf-bace-00e0802c75b3', 'BK-261116-ZRKL8', 'MIGOCARS', '01a21c42-a8c9-7168-b253-04a96993c49f', '01a21c42-b135-783d-8764-d4fe643503a6', 2, 'Matina Town Square', 'SM City Davao, Ecoland', 7.0560000, 125.5755000, 7.0505000, 125.5895000, NULL, NULL, NULL, NULL, NULL, NULL, 2.16, 6, 67.40, 67.40, 'completed', '2026-11-16 06:39:00', '2026-11-16 06:39:00', '2026-11-16 06:39:00', 1.00, NULL, '2026-11-16 06:40:00', '2026-11-16 06:45:00', '2026-11-16 06:47:00', '2026-11-16 06:53:00', NULL, '2026-11-16 06:39:00', '2026-11-16 06:39:00'),
('15698515-08dd-4b9a-a621-91b1f3810e94', 'BK-261126-N6UFH', 'MIGOMOTO', '01a21c42-a42b-7f1e-ba85-3ab4d7ac7135', NULL, 1, 'SM City Davao, Ecoland', 'Ateneo de Davao University', 7.0505000, 125.5895000, 7.0645000, 125.6118000, NULL, NULL, NULL, NULL, NULL, NULL, 3.79, 11, 47.90, NULL, 'cancelled_by_passenger', '2026-11-26 02:15:00', '2026-11-26 02:15:00', '2026-11-26 02:15:00', 1.00, NULL, NULL, NULL, NULL, NULL, '2026-11-26 02:18:00', '2026-11-26 02:15:00', '2026-11-26 02:15:00'),
('2466ec72-358a-4dcf-b199-0fbfa2378b16', 'BK-261127-XB5LM', 'MIGOMOTO', '01a21c42-a8c9-7168-b253-04a96993c49f', '01a21c42-afb2-739d-8141-e77657f6d967', 1, 'Ateneo de Davao University', 'Davao International Airport', 7.0645000, 125.6118000, 7.1255000, 125.6460000, NULL, NULL, NULL, NULL, NULL, NULL, 10.09, 30, 110.90, NULL, 'in_progress', '2026-11-27 00:53:43', '2026-11-27 00:53:43', '2026-11-27 00:53:43', 1.00, NULL, '2026-11-27 00:54:43', '2026-11-27 00:59:43', '2026-11-27 01:01:43', NULL, NULL, '2026-11-27 00:53:43', '2026-11-27 00:53:43'),
('2aa8b971-2101-497b-8d55-7a4dcb019ad2', 'BK-261121-4CAAP', 'MIGOMOTO', '01a21c42-a42b-7f1e-ba85-3ab4d7ac7135', NULL, 1, 'Matina Town Square', 'SM City Davao, Ecoland', 7.0560000, 125.5755000, 7.0505000, 125.5895000, NULL, NULL, NULL, NULL, NULL, NULL, 2.16, 6, 31.60, NULL, 'expired', '2026-11-20 21:10:00', '2026-11-20 21:10:00', '2026-11-20 21:10:00', 1.00, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-20 21:10:00', '2026-11-20 21:10:00'),
('2da93d02-dda5-43e4-bf89-04bf41b9b070', 'BK-261115-1IQ7O', 'MIGOMOTO', '01a21c42-a42b-7f1e-ba85-3ab4d7ac7135', '01a21c42-afb2-739d-8141-e77657f6d967', 1, 'Davao International Airport', 'Ateneo de Davao University', 7.1255000, 125.6460000, 7.0645000, 125.6118000, NULL, NULL, NULL, NULL, NULL, NULL, 10.09, 30, 110.90, 110.90, 'completed', '2026-11-15 12:06:00', '2026-11-15 12:06:00', '2026-11-15 12:06:00', 1.00, NULL, '2026-11-15 12:07:00', '2026-11-15 12:12:00', '2026-11-15 12:14:00', '2026-11-15 12:44:00', NULL, '2026-11-15 12:06:00', '2026-11-15 12:06:00'),
('2e0ebabc-135d-4548-9da4-f556ea432892', 'BK-261103-WUCPJ', 'MIGODALA', '01a21c42-a4fd-794f-82a4-c7169b5216a5', '01a21c42-b1f9-74b0-b419-731e42a827a0', NULL, 'Matina Town Square', 'SM City Davao, Ecoland', 7.0560000, 125.5755000, 7.0505000, 125.5895000, NULL, 'Carmen Villanueva', '09171234567', 'Documents in a brown envelope', 'small', NULL, 2.16, 6, 43.92, 43.92, 'completed', '2026-11-03 10:36:00', '2026-11-03 10:36:00', '2026-11-03 10:36:00', 1.00, NULL, '2026-11-03 10:37:00', '2026-11-03 10:42:00', '2026-11-03 10:44:00', '2026-11-03 10:50:00', NULL, '2026-11-03 10:36:00', '2026-11-03 10:36:00'),
('3102fc6c-6f49-487d-8c9c-c4093810e1e9', 'BK-261106-RUNLW', 'MIGOCARS', '01a21c42-a8c9-7168-b253-04a96993c49f', '01a21c42-b135-783d-8764-d4fe643503a6', 2, 'Davao Doctors Hospital', 'Ateneo de Davao University', 7.0705000, 125.6130000, 7.0645000, 125.6118000, NULL, NULL, NULL, NULL, NULL, NULL, 0.88, 3, 50.00, 50.00, 'completed', '2026-11-06 12:03:00', '2026-11-06 12:03:00', '2026-11-06 12:03:00', 1.00, NULL, '2026-11-06 12:04:00', '2026-11-06 12:09:00', '2026-11-06 12:11:00', '2026-11-06 12:14:00', NULL, '2026-11-06 12:03:00', '2026-11-06 12:03:00'),
('3438f81b-ad29-413b-ad27-2a0a9ac86335', 'BK-261127-QCGUS', 'MIGOMOTO', '01a21c42-a807-7cdd-8a04-143e88e2bf02', '01a21c42-aeec-7953-937c-d2f167edd9f3', 1, 'Roxas Avenue, Davao City', 'Abreeza Mall, J.P. Laurel Ave', 7.0690000, 125.6120000, 7.0910000, 125.6125000, 'Wait by the main gate, please.', NULL, NULL, NULL, NULL, NULL, 3.18, 10, 41.80, NULL, 'cancelled_by_passenger', '2026-11-27 01:03:43', '2026-11-27 01:03:43', '2026-11-27 01:03:43', 1.00, NULL, '2026-11-27 01:04:43', NULL, NULL, NULL, '2026-11-28 02:54:16', '2026-11-27 01:03:43', '2026-11-28 02:54:16'),
('6e2f84d4-cb1f-458e-a996-50a0c35e37fe', 'BK-261124-8NZBL', 'MIGOMOTO', '01a21c42-a4fd-794f-82a4-c7169b5216a5', '01a21c42-b073-7072-884e-e6073f6de04d', 1, 'Davao Doctors Hospital', 'Matina Town Square', 7.0705000, 125.6130000, 7.0560000, 125.5755000, 'Changed my mind', NULL, NULL, NULL, NULL, NULL, 5.77, 17, 67.70, NULL, 'cancelled_by_passenger', '2026-11-24 10:05:00', '2026-11-24 10:05:00', '2026-11-24 10:05:00', 1.00, NULL, '2026-11-24 10:06:00', NULL, NULL, NULL, '2026-11-24 10:08:00', '2026-11-24 10:05:00', '2026-11-24 10:05:00'),
('751e9087-5f57-41a2-8f85-14130ddd7169', 'BK-261105-12RFV', 'MIGOMOTO', '01a21c42-a42b-7f1e-ba85-3ab4d7ac7135', '01a21c42-b073-7072-884e-e6073f6de04d', 1, 'Ateneo de Davao University', 'Davao International Airport', 7.0645000, 125.6118000, 7.1255000, 125.6460000, NULL, NULL, NULL, NULL, NULL, NULL, 10.09, 30, 110.90, 110.90, 'completed', '2026-11-04 23:01:00', '2026-11-04 23:01:00', '2026-11-04 23:01:00', 1.00, NULL, '2026-11-04 23:02:00', '2026-11-04 23:07:00', '2026-11-04 23:09:00', '2026-11-04 23:39:00', NULL, '2026-11-04 23:01:00', '2026-11-04 23:01:00'),
('874d43b0-930f-4f35-80a4-69e9f482bb78', 'BK-261118-1TSTH', 'MIGOMOTO', '01a21c42-a807-7cdd-8a04-143e88e2bf02', '01a21c42-b2bb-7f85-b23d-e3312612993c', 1, 'Ateneo de Davao University', 'Davao International Airport', 7.0645000, 125.6118000, 7.1255000, 125.6460000, NULL, NULL, NULL, NULL, NULL, NULL, 10.09, 30, 110.90, 110.90, 'completed', '2026-11-18 00:46:00', '2026-11-18 00:46:00', '2026-11-18 00:46:00', 1.00, NULL, '2026-11-18 00:47:00', '2026-11-18 00:52:00', '2026-11-18 00:54:00', '2026-11-18 01:24:00', NULL, '2026-11-18 00:46:00', '2026-11-18 00:46:00'),
('8bf54339-9062-4e5b-ac39-d2cb9833d10c', 'BK-261110-YKLLT', 'MIGOMOTO', '01a21c42-a683-7958-8a85-e9b230836fe4', '01a21c42-b2bb-7f85-b23d-e3312612993c', 1, 'SM City Davao, Ecoland', 'Matina Town Square', 7.0505000, 125.5895000, 7.0560000, 125.5755000, NULL, NULL, NULL, NULL, NULL, NULL, 2.16, 6, 31.60, 31.60, 'completed', '2026-11-10 10:23:00', '2026-11-10 10:23:00', '2026-11-10 10:23:00', 1.00, NULL, '2026-11-10 10:24:00', '2026-11-10 10:29:00', '2026-11-10 10:31:00', '2026-11-10 10:37:00', NULL, '2026-11-10 10:23:00', '2026-11-10 10:23:00'),
('918c69d8-d0c3-42e3-a7b2-94f4559a46e4', 'BK-261123-IZIDT', 'MIGOMOTO', '01a21c42-a5c0-7a18-a1a0-9a36dc996e3a', '01a21c42-b1f9-74b0-b419-731e42a827a0', 1, 'Abreeza Mall, J.P. Laurel Ave', 'Bankerohan Public Market', 7.0910000, 125.6125000, 7.0680000, 125.6020000, NULL, NULL, NULL, NULL, NULL, NULL, 3.65, 11, 46.50, NULL, 'cancelled_by_rider', '2026-11-23 00:30:00', '2026-11-23 00:30:00', '2026-11-23 00:30:00', 1.00, NULL, '2026-11-23 00:31:00', NULL, NULL, NULL, '2026-11-23 00:33:00', '2026-11-23 00:30:00', '2026-11-23 00:30:00'),
('9bf6d9aa-47d6-45b9-a14e-a86449cb4809', 'BK-261108-K7BEM', 'MIGOMOTO', '01a21c42-a807-7cdd-8a04-143e88e2bf02', '01a21c42-aeec-7953-937c-d2f167edd9f3', 1, 'Abreeza Mall, J.P. Laurel Ave', 'Roxas Avenue, Davao City', 7.0910000, 125.6125000, 7.0690000, 125.6120000, NULL, NULL, NULL, NULL, NULL, NULL, 3.18, 10, 41.80, 41.80, 'completed', '2026-11-08 11:13:00', '2026-11-08 11:13:00', '2026-11-08 11:13:00', 1.00, NULL, '2026-11-08 11:14:00', '2026-11-08 11:19:00', '2026-11-08 11:21:00', '2026-11-08 11:31:00', NULL, '2026-11-08 11:13:00', '2026-11-08 11:13:00'),
('9d1a1437-c526-42ff-941c-78ed54cd7ccd', 'BK-261030-QQSM8', 'MIGOMOTO', '01a21c42-a683-7958-8a85-e9b230836fe4', '01a21c42-aeec-7953-937c-d2f167edd9f3', 1, 'Bankerohan Public Market', 'Roxas Avenue, Davao City', 7.0680000, 125.6020000, 7.0690000, 125.6120000, NULL, NULL, NULL, NULL, NULL, NULL, 1.44, 4, 24.40, 24.40, 'completed', '2026-10-29 23:52:00', '2026-10-29 23:52:00', '2026-10-29 23:52:00', 1.00, NULL, '2026-10-29 23:53:00', '2026-10-29 23:58:00', '2026-10-30 00:00:00', '2026-10-30 00:04:00', NULL, '2026-10-29 23:52:00', '2026-10-29 23:52:00'),
('a1ba42ff-fbde-4cb8-8f07-dd3c20966136', 'BK-261113-YSV7K', 'MIGOMOTO', '01a21c42-a4fd-794f-82a4-c7169b5216a5', '01a21c42-b073-7072-884e-e6073f6de04d', 1, 'Bankerohan Public Market', 'Roxas Avenue, Davao City', 7.0680000, 125.6020000, 7.0690000, 125.6120000, NULL, NULL, NULL, NULL, NULL, NULL, 1.44, 4, 24.40, 24.40, 'completed', '2026-11-13 03:03:00', '2026-11-13 03:03:00', '2026-11-13 03:03:00', 1.00, NULL, '2026-11-13 03:04:00', '2026-11-13 03:09:00', '2026-11-13 03:11:00', '2026-11-13 03:15:00', NULL, '2026-11-13 03:03:00', '2026-11-13 03:03:00'),
('a9c9c3c8-ff99-47f8-92d9-575cd14a470a', 'BK-261101-VCCOH', 'MIGOMOTO', '01a21c42-a5c0-7a18-a1a0-9a36dc996e3a', '01a21c42-b2bb-7f85-b23d-e3312612993c', 1, 'Davao International Airport', 'Ateneo de Davao University', 7.1255000, 125.6460000, 7.0645000, 125.6118000, NULL, NULL, NULL, NULL, NULL, NULL, 10.09, 30, 110.90, 110.90, 'completed', '2026-11-01 03:54:00', '2026-11-01 03:54:00', '2026-11-01 03:54:00', 1.00, NULL, '2026-11-01 03:55:00', '2026-11-01 04:00:00', '2026-11-01 04:02:00', '2026-11-01 04:32:00', NULL, '2026-11-01 03:54:00', '2026-11-01 03:54:00'),
('b5943846-27d3-4aa1-af22-fe06bacd22de', 'BK-261122-NJMJB', 'MIGOMOTO', '01a21c42-a5c0-7a18-a1a0-9a36dc996e3a', '01a21c42-b073-7072-884e-e6073f6de04d', 1, 'Abreeza Mall, J.P. Laurel Ave', 'Roxas Avenue, Davao City', 7.0910000, 125.6125000, 7.0690000, 125.6120000, NULL, NULL, NULL, NULL, NULL, NULL, 3.18, 10, 41.80, 41.80, 'completed', '2026-11-22 07:42:00', '2026-11-22 07:42:00', '2026-11-22 07:42:00', 1.00, NULL, '2026-11-22 07:43:00', '2026-11-22 07:48:00', '2026-11-22 07:50:00', '2026-11-22 08:00:00', NULL, '2026-11-22 07:42:00', '2026-11-22 07:42:00'),
('bb6ccad3-5bb8-4fa3-b0a9-28b5e610a55f', 'BK-261111-P5465', 'MIGODALA', '01a21c42-a5c0-7a18-a1a0-9a36dc996e3a', '01a21c42-b1f9-74b0-b419-731e42a827a0', NULL, 'Roxas Avenue, Davao City', 'Abreeza Mall, J.P. Laurel Ave', 7.0690000, 125.6120000, 7.0910000, 125.6125000, NULL, 'Carmen Villanueva', '09171234567', 'Documents in a brown envelope', 'small', NULL, 3.18, 10, 56.16, 56.16, 'completed', '2026-11-11 09:41:00', '2026-11-11 09:41:00', '2026-11-11 09:41:00', 1.00, NULL, '2026-11-11 09:42:00', '2026-11-11 09:47:00', '2026-11-11 09:49:00', '2026-11-11 09:59:00', NULL, '2026-11-11 09:41:00', '2026-11-11 09:41:00'),
('bc8701b4-cc07-43d3-9cc6-3d40a32cb8c6', 'BK-261125-H8EOW', 'MIGOMOTO', '01a21c42-a42b-7f1e-ba85-3ab4d7ac7135', '01a21c42-aeec-7953-937c-d2f167edd9f3', 1, 'Roxas Avenue, Davao City', 'Abreeza Mall, J.P. Laurel Ave', 7.0690000, 125.6120000, 7.0910000, 125.6125000, NULL, NULL, NULL, NULL, NULL, NULL, 3.18, 10, 41.80, 41.80, 'completed', '2026-11-25 09:57:00', '2026-11-25 09:57:00', '2026-11-25 09:57:00', 1.00, NULL, '2026-11-25 09:58:00', '2026-11-25 10:03:00', '2026-11-25 10:05:00', '2026-11-25 10:15:00', NULL, '2026-11-25 09:57:00', '2026-11-25 09:57:00'),
('bc8bd345-3039-4c64-990f-88269dd049ae', 'BK-261125-2RCG3', 'MIGOMOTO', '01a21c42-a683-7958-8a85-e9b230836fe4', NULL, 1, 'Davao International Airport', 'Roxas Avenue, Davao City', 7.1255000, 125.6460000, 7.0690000, 125.6120000, NULL, NULL, NULL, NULL, NULL, NULL, 9.51, 29, 105.10, NULL, 'no_rider_found', '2026-11-25 15:40:00', '2026-11-25 15:40:00', '2026-11-25 15:40:00', 1.00, NULL, NULL, NULL, NULL, NULL, NULL, '2026-11-25 15:40:00', '2026-11-25 15:40:00'),
('df603c46-3e13-4f39-870f-cb4304ac4aad', 'BK-261123-NAWAG', 'MIGOMOTO', '01a21c42-a4fd-794f-82a4-c7169b5216a5', '01a21c42-afb2-739d-8141-e77657f6d967', 1, 'SM City Davao, Ecoland', 'Matina Town Square', 7.0505000, 125.5895000, 7.0560000, 125.5755000, NULL, NULL, NULL, NULL, NULL, NULL, 2.16, 6, 31.60, 31.60, 'completed', '2026-11-23 09:46:00', '2026-11-23 09:46:00', '2026-11-23 09:46:00', 1.00, NULL, '2026-11-23 09:47:00', '2026-11-23 09:52:00', '2026-11-23 09:54:00', '2026-11-23 10:00:00', NULL, '2026-11-23 09:46:00', '2026-11-23 09:46:00');

-- --------------------------------------------------------

--
-- Table structure for table `booking_ratings`
--

CREATE TABLE `booking_ratings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `booking_id` char(36) NOT NULL,
  `rater_type` varchar(20) NOT NULL,
  `rater_user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `rated_rider_id` char(36) DEFAULT NULL,
  `rating` tinyint(3) UNSIGNED NOT NULL,
  `comment` varchar(500) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `booking_ratings`
--

INSERT INTO `booking_ratings` (`id`, `booking_id`, `rater_type`, `rater_user_id`, `rated_rider_id`, `rating`, `comment`, `created_at`, `updated_at`) VALUES
(1, 'bc8701b4-cc07-43d3-9cc6-3d40a32cb8c6', 'passenger', 5, '01a21c42-aeec-7953-937c-d2f167edd9f3', 5, 'Fast and polite, thank you!', '2026-11-25 10:57:00', '2026-11-25 10:57:00'),
(2, 'df603c46-3e13-4f39-870f-cb4304ac4aad', 'passenger', 6, '01a21c42-afb2-739d-8141-e77657f6d967', 5, 'Fast and polite, thank you!', '2026-11-23 10:46:00', '2026-11-23 10:46:00'),
(3, '039a1690-b0a0-4d20-bc20-445c3fba95f8', 'passenger', 8, '01a21c42-b1f9-74b0-b419-731e42a827a0', 4, 'Good ride.', '2026-11-20 02:28:00', '2026-11-20 02:28:00'),
(4, '874d43b0-930f-4f35-80a4-69e9f482bb78', 'passenger', 10, '01a21c42-b2bb-7f85-b23d-e3312612993c', 3, 'Okay, a bit late.', '2026-11-18 01:46:00', '2026-11-18 01:46:00'),
(5, '2da93d02-dda5-43e4-bf89-04bf41b9b070', 'passenger', 5, '01a21c42-afb2-739d-8141-e77657f6d967', 5, 'Fast and polite, thank you!', '2026-11-15 13:06:00', '2026-11-15 13:06:00'),
(6, 'a1ba42ff-fbde-4cb8-8f07-dd3c20966136', 'passenger', 6, '01a21c42-b073-7072-884e-e6073f6de04d', 5, 'Fast and polite, thank you!', '2026-11-13 04:03:00', '2026-11-13 04:03:00'),
(7, '8bf54339-9062-4e5b-ac39-d2cb9833d10c', 'passenger', 8, '01a21c42-b2bb-7f85-b23d-e3312612993c', 4, 'Good ride.', '2026-11-10 11:23:00', '2026-11-10 11:23:00'),
(8, '9bf6d9aa-47d6-45b9-a14e-a86449cb4809', 'passenger', 10, '01a21c42-aeec-7953-937c-d2f167edd9f3', 3, 'Okay, a bit late.', '2026-11-08 12:13:00', '2026-11-08 12:13:00'),
(9, '751e9087-5f57-41a2-8f85-14130ddd7169', 'passenger', 5, '01a21c42-b073-7072-884e-e6073f6de04d', 5, 'Fast and polite, thank you!', '2026-11-05 00:01:00', '2026-11-05 00:01:00'),
(10, '2e0ebabc-135d-4548-9da4-f556ea432892', 'passenger', 6, '01a21c42-b1f9-74b0-b419-731e42a827a0', 5, 'Fast and polite, thank you!', '2026-11-03 11:36:00', '2026-11-03 11:36:00'),
(11, '9d1a1437-c526-42ff-941c-78ed54cd7ccd', 'passenger', 8, '01a21c42-aeec-7953-937c-d2f167edd9f3', 4, 'Good ride.', '2026-10-30 00:52:00', '2026-10-30 00:52:00'),
(12, '01a22a79-7c7a-7ab4-9f51-94e2468c919a', 'rider', 28, NULL, 4, NULL, '2026-11-29 21:57:04', '2026-11-29 21:57:04'),
(13, '01a22b38-bcfe-7c5e-a100-3d35e7b3f6c8', 'rider', 28, NULL, 4, NULL, '2026-11-29 22:52:40', '2026-11-29 22:52:40'),
(14, '01a22b38-bcfe-7c5e-a100-3d35e7b3f6c8', 'passenger', 29, '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 4, NULL, '2026-11-29 22:52:46', '2026-11-29 22:52:46'),
(15, '01a22c09-6c9a-7c83-8300-0639672e7100', 'rider', 28, NULL, 4, NULL, '2026-11-30 02:51:07', '2026-11-30 02:51:07'),
(16, '01a22c09-6c9a-7c83-8300-0639672e7100', 'passenger', 29, '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 4, NULL, '2026-11-30 02:51:09', '2026-11-30 02:51:09'),
(17, '01a23060-8ee2-72e9-937d-874228fd3c8d', 'passenger', 29, '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 3, NULL, '2026-12-01 00:03:22', '2026-12-01 00:03:22'),
(18, '01a23060-8ee2-72e9-937d-874228fd3c8d', 'rider', 28, NULL, 5, NULL, '2026-12-01 00:14:58', '2026-12-01 00:14:58'),
(19, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 'rider', 28, NULL, 5, NULL, '2026-12-01 18:59:06', '2026-12-01 18:59:06'),
(20, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 'passenger', 31, '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 1, 'baho kaayug ilok ang driver, wala pajud gi sanitized ang helmet bahog umog', '2026-12-01 19:10:40', '2026-12-01 19:10:40'),
(21, '01a23539-426a-7083-81e2-471328e00043', 'rider', 28, NULL, 5, NULL, '2026-12-02 19:58:00', '2026-12-02 19:58:00'),
(22, '01a23a0f-8ad2-7618-a411-9010f0c7ce98', 'rider', 28, NULL, 5, NULL, '2026-12-02 20:22:16', '2026-12-02 20:22:16'),
(23, '01a23a0f-8ad2-7618-a411-9010f0c7ce98', 'passenger', 29, '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 4, NULL, '2026-12-02 20:22:20', '2026-12-02 20:22:20'),
(24, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', 'rider', 28, NULL, 4, NULL, '2026-12-02 21:00:41', '2026-12-02 21:00:41'),
(25, '01a23fd7-a4f4-763d-b3e1-c66b41ef76c3', 'rider', 34, NULL, 4, NULL, '2026-12-03 22:58:15', '2026-12-03 22:58:15'),
(26, '01a23fd7-a4f4-763d-b3e1-c66b41ef76c3', 'passenger', 29, '01a23fbd-2384-72f1-85ea-b33999e29def', 4, NULL, '2026-12-03 22:59:35', '2026-12-03 22:59:35'),
(27, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 'rider', 34, NULL, 4, NULL, '2026-12-06 21:40:50', '2026-12-06 21:40:50'),
(28, '01a24f3a-ad47-773f-acf8-c3cdf9e893fc', 'passenger', 29, '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 5, NULL, '2026-12-06 22:43:06', '2026-12-06 22:43:06');

-- --------------------------------------------------------

--
-- Table structure for table `booking_route_points`
--

CREATE TABLE `booking_route_points` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `booking_id` char(36) NOT NULL,
  `latitude` decimal(10,7) NOT NULL,
  `longitude` decimal(10,7) NOT NULL,
  `speed` decimal(6,2) DEFAULT NULL,
  `recorded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `booking_route_points`
--

INSERT INTO `booking_route_points` (`id`, `booking_id`, `latitude`, `longitude`, `speed`, `recorded_at`) VALUES
(1, '2466ec72-358a-4dcf-b199-0fbfa2378b16', 7.0706000, 125.6152200, 28.00, '2026-11-27 01:01:43'),
(2, '2466ec72-358a-4dcf-b199-0fbfa2378b16', 7.0797500, 125.6203500, 30.00, '2026-11-27 01:02:43'),
(3, '2466ec72-358a-4dcf-b199-0fbfa2378b16', 7.0889000, 125.6254800, 32.00, '2026-11-27 01:03:43'),
(4, '2466ec72-358a-4dcf-b199-0fbfa2378b16', 7.0980500, 125.6306100, 34.00, '2026-11-27 01:04:43'),
(5, '01a221cb-ee84-7851-999a-02c882c52aa3', 10.2468150, 123.7280500, NULL, '2026-11-28 03:30:22'),
(6, '01a221cb-ee84-7851-999a-02c882c52aa3', 10.2468150, 123.7280500, NULL, '2026-11-28 03:31:46'),
(7, '01a221cb-ee84-7851-999a-02c882c52aa3', 10.2468150, 123.7280500, NULL, '2026-11-28 03:31:54'),
(8, '01a221cb-ee84-7851-999a-02c882c52aa3', 10.2468150, 123.7280500, NULL, '2026-11-28 03:42:30'),
(9, '01a221cb-ee84-7851-999a-02c882c52aa3', 10.2468150, 123.7280500, NULL, '2026-11-28 03:42:38'),
(10, '01a221cb-ee84-7851-999a-02c882c52aa3', 10.2468150, 123.7280500, NULL, '2026-11-28 03:43:08'),
(11, '01a221cb-ee84-7851-999a-02c882c52aa3', 10.2468150, 123.7280500, NULL, '2026-11-28 04:11:56'),
(12, '01a22a79-7c7a-7ab4-9f51-94e2468c919a', 10.2468150, 123.7280500, NULL, '2026-11-29 19:30:54'),
(13, '01a22a79-7c7a-7ab4-9f51-94e2468c919a', 10.2468150, 123.7280500, NULL, '2026-11-29 19:30:59'),
(14, '01a22a79-7c7a-7ab4-9f51-94e2468c919a', 10.2468150, 123.7280500, NULL, '2026-11-29 19:59:37'),
(15, '01a22c09-6c9a-7c83-8300-0639672e7100', 10.2468150, 123.7280500, NULL, '2026-11-30 02:46:36'),
(16, '01a22c09-6c9a-7c83-8300-0639672e7100', 10.2468150, 123.7280500, NULL, '2026-11-30 02:46:41'),
(17, '01a22c09-6c9a-7c83-8300-0639672e7100', 10.2468150, 123.7280500, NULL, '2026-11-30 02:47:32'),
(18, '01a22c09-6c9a-7c83-8300-0639672e7100', 10.2468150, 123.7280500, NULL, '2026-11-30 02:47:56'),
(19, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 10.2043863, 123.7548389, NULL, '2026-12-01 18:48:08'),
(20, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 10.2043947, 123.7548353, NULL, '2026-12-01 18:48:39'),
(21, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 10.2043947, 123.7548353, NULL, '2026-12-01 18:49:28'),
(22, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 10.2043947, 123.7548353, NULL, '2026-12-01 18:49:59'),
(23, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 10.2043906, 123.7548396, NULL, '2026-12-01 18:51:46'),
(24, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 10.2043938, 123.7548427, NULL, '2026-12-01 18:52:03'),
(25, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 10.2043938, 123.7548427, NULL, '2026-12-01 18:52:27'),
(26, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 10.2043938, 123.7548427, NULL, '2026-12-01 18:52:45'),
(27, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 10.2043938, 123.7548427, NULL, '2026-12-01 18:52:58'),
(28, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 10.2043990, 123.7548361, NULL, '2026-12-01 18:56:42'),
(29, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 10.2043906, 123.7548396, NULL, '2026-12-01 18:58:42'),
(30, '01a23539-426a-7083-81e2-471328e00043', 10.2043993, 123.7548365, NULL, '2026-12-01 21:37:06'),
(31, '01a23539-426a-7083-81e2-471328e00043', 10.2043985, 123.7548360, NULL, '2026-12-01 21:40:22'),
(32, '01a23539-426a-7083-81e2-471328e00043', 10.2044022, 123.7548367, NULL, '2026-12-01 21:51:34'),
(33, '01a23539-426a-7083-81e2-471328e00043', 10.2043966, 123.7548369, NULL, '2026-12-01 21:53:39'),
(34, '01a23539-426a-7083-81e2-471328e00043', 10.2043966, 123.7548369, NULL, '2026-12-01 21:54:02'),
(35, '01a23539-426a-7083-81e2-471328e00043', 10.2044006, 123.7548369, NULL, '2026-12-01 22:44:01'),
(36, '01a23539-426a-7083-81e2-471328e00043', 10.2044014, 123.7548412, NULL, '2026-12-01 22:44:10'),
(37, '01a23539-426a-7083-81e2-471328e00043', 10.2044017, 123.7548407, NULL, '2026-12-01 22:48:08'),
(38, '01a23539-426a-7083-81e2-471328e00043', 10.2044017, 123.7548407, NULL, '2026-12-01 22:48:35'),
(39, '01a23539-426a-7083-81e2-471328e00043', 10.2043985, 123.7548360, NULL, '2026-12-01 22:49:08'),
(40, '01a23539-426a-7083-81e2-471328e00043', 10.2043985, 123.7548360, NULL, '2026-12-01 22:49:14'),
(41, '01a23539-426a-7083-81e2-471328e00043', 10.2043985, 123.7548360, NULL, '2026-12-01 22:50:15'),
(42, '01a23539-426a-7083-81e2-471328e00043', 10.2043985, 123.7548360, NULL, '2026-12-01 22:51:20'),
(43, '01a23539-426a-7083-81e2-471328e00043', 10.2043985, 123.7548360, NULL, '2026-12-01 22:54:53'),
(44, '01a23539-426a-7083-81e2-471328e00043', 10.2043985, 123.7548360, NULL, '2026-12-01 22:55:07'),
(45, '01a23539-426a-7083-81e2-471328e00043', 10.2043985, 123.7548360, NULL, '2026-12-01 22:55:18'),
(46, '01a23539-426a-7083-81e2-471328e00043', 10.2043985, 123.7548360, NULL, '2026-12-01 22:56:15'),
(47, '01a23539-426a-7083-81e2-471328e00043', 10.2043985, 123.7548360, NULL, '2026-12-01 22:56:47'),
(48, '01a23539-426a-7083-81e2-471328e00043', 10.2044017, 123.7548407, NULL, '2026-12-01 22:57:10'),
(49, '01a23539-426a-7083-81e2-471328e00043', 10.2044017, 123.7548407, NULL, '2026-12-01 22:59:06'),
(50, '01a23539-426a-7083-81e2-471328e00043', 10.2043956, 123.7548349, NULL, '2026-12-01 23:02:56'),
(51, '01a23539-426a-7083-81e2-471328e00043', 10.2043992, 123.7548365, NULL, '2026-12-01 23:06:14'),
(52, '01a23539-426a-7083-81e2-471328e00043', 10.2043992, 123.7548365, NULL, '2026-12-01 23:06:19'),
(53, '01a23539-426a-7083-81e2-471328e00043', 10.2043985, 123.7548360, NULL, '2026-12-01 23:08:20'),
(54, '01a23539-426a-7083-81e2-471328e00043', 10.2043945, 123.7548357, NULL, '2026-12-01 23:16:55'),
(55, '01a23539-426a-7083-81e2-471328e00043', 10.2043947, 123.7548353, NULL, '2026-12-01 23:17:16'),
(56, '01a23539-426a-7083-81e2-471328e00043', 10.2043937, 123.7548356, NULL, '2026-12-01 23:18:27'),
(57, '01a23539-426a-7083-81e2-471328e00043', 10.2043937, 123.7548356, NULL, '2026-12-01 23:20:31'),
(58, '01a23539-426a-7083-81e2-471328e00043', 10.2044326, 123.7548559, NULL, '2026-12-01 23:20:51'),
(59, '01a23539-426a-7083-81e2-471328e00043', 10.2044355, 123.7548562, NULL, '2026-12-01 23:24:49'),
(60, '01a23539-426a-7083-81e2-471328e00043', 10.2044355, 123.7548562, NULL, '2026-12-01 23:25:01'),
(61, '01a23539-426a-7083-81e2-471328e00043', 10.2044326, 123.7548559, NULL, '2026-12-01 23:25:32'),
(62, '01a23539-426a-7083-81e2-471328e00043', 10.2043985, 123.7548360, NULL, '2026-12-01 23:28:05'),
(63, '01a23539-426a-7083-81e2-471328e00043', 10.2043985, 123.7548360, NULL, '2026-12-01 23:28:18'),
(64, '01a23539-426a-7083-81e2-471328e00043', 10.2043975, 123.7548362, NULL, '2026-12-01 23:29:58'),
(65, '01a23539-426a-7083-81e2-471328e00043', 10.2043975, 123.7548362, NULL, '2026-12-01 23:30:15'),
(66, '01a23539-426a-7083-81e2-471328e00043', 10.2043975, 123.7548362, NULL, '2026-12-01 23:32:10'),
(67, '01a23539-426a-7083-81e2-471328e00043', 10.2043985, 123.7548360, NULL, '2026-12-01 23:33:15'),
(68, '01a23539-426a-7083-81e2-471328e00043', 10.2043985, 123.7548360, NULL, '2026-12-01 23:38:43'),
(69, '01a23539-426a-7083-81e2-471328e00043', 10.2043985, 123.7548360, NULL, '2026-12-01 23:38:52'),
(70, '01a23539-426a-7083-81e2-471328e00043', 10.2044355, 123.7548562, NULL, '2026-12-01 23:39:29'),
(71, '01a23539-426a-7083-81e2-471328e00043', 10.2043985, 123.7548360, NULL, '2026-12-01 23:41:58'),
(72, '01a23539-426a-7083-81e2-471328e00043', 10.2043985, 123.7548360, NULL, '2026-12-01 23:43:04'),
(73, '01a23539-426a-7083-81e2-471328e00043', 10.2043963, 123.7548362, NULL, '2026-12-01 23:45:31'),
(74, '01a23539-426a-7083-81e2-471328e00043', 10.2043947, 123.7548353, NULL, '2026-12-01 23:45:45'),
(75, '01a23539-426a-7083-81e2-471328e00043', 10.2043947, 123.7548353, NULL, '2026-12-01 23:46:05'),
(76, '01a23539-426a-7083-81e2-471328e00043', 10.2043985, 123.7548360, NULL, '2026-12-01 23:46:20'),
(77, '01a23539-426a-7083-81e2-471328e00043', 10.2044374, 123.7548561, NULL, '2026-12-01 23:48:08'),
(78, '01a23539-426a-7083-81e2-471328e00043', 10.2044374, 123.7548561, NULL, '2026-12-01 23:49:15'),
(79, '01a23539-426a-7083-81e2-471328e00043', 10.2044374, 123.7548561, NULL, '2026-12-01 23:49:25'),
(80, '01a23539-426a-7083-81e2-471328e00043', 10.2044355, 123.7548562, NULL, '2026-12-01 23:51:14'),
(81, '01a23539-426a-7083-81e2-471328e00043', 10.2043975, 123.7548362, NULL, '2026-12-01 23:51:25'),
(82, '01a23539-426a-7083-81e2-471328e00043', 10.2043975, 123.7548362, NULL, '2026-12-01 23:52:09'),
(83, '01a23539-426a-7083-81e2-471328e00043', 10.2043975, 123.7548362, NULL, '2026-12-01 23:52:46'),
(84, '01a23539-426a-7083-81e2-471328e00043', 10.2043975, 123.7548362, NULL, '2026-12-01 23:53:20'),
(85, '01a23539-426a-7083-81e2-471328e00043', 10.2043975, 123.7548362, NULL, '2026-12-01 23:53:26'),
(86, '01a23539-426a-7083-81e2-471328e00043', 10.2044355, 123.7548562, NULL, '2026-12-01 23:54:47'),
(87, '01a23539-426a-7083-81e2-471328e00043', 10.2043975, 123.7548362, NULL, '2026-12-01 23:56:55'),
(88, '01a23539-426a-7083-81e2-471328e00043', 10.2043975, 123.7548362, NULL, '2026-12-01 23:58:13'),
(89, '01a23539-426a-7083-81e2-471328e00043', 10.2043975, 123.7548362, NULL, '2026-12-01 23:58:34'),
(90, '01a23539-426a-7083-81e2-471328e00043', 10.2044006, 123.7548369, NULL, '2026-12-02 00:02:25'),
(91, '01a23539-426a-7083-81e2-471328e00043', 10.2043995, 123.7548372, NULL, '2026-12-02 00:02:49'),
(92, '01a23539-426a-7083-81e2-471328e00043', 10.2043975, 123.7548362, NULL, '2026-12-02 00:03:00'),
(93, '01a23539-426a-7083-81e2-471328e00043', 10.2043975, 123.7548362, NULL, '2026-12-02 00:04:04'),
(94, '01a23539-426a-7083-81e2-471328e00043', 10.2044355, 123.7548562, NULL, '2026-12-02 00:04:27'),
(95, '01a23539-426a-7083-81e2-471328e00043', 10.2043975, 123.7548362, NULL, '2026-12-02 00:07:40'),
(96, '01a23539-426a-7083-81e2-471328e00043', 10.2043976, 123.7548366, NULL, '2026-12-02 00:10:14'),
(97, '01a23539-426a-7083-81e2-471328e00043', 10.2043976, 123.7548366, NULL, '2026-12-02 00:10:29'),
(98, '01a23539-426a-7083-81e2-471328e00043', 10.2044355, 123.7548562, NULL, '2026-12-02 00:12:28'),
(99, '01a23539-426a-7083-81e2-471328e00043', 10.2044370, 123.7548563, NULL, '2026-12-02 00:15:05'),
(100, '01a23539-426a-7083-81e2-471328e00043', 10.2043937, 123.7548356, NULL, '2026-12-02 00:15:39'),
(101, '01a23539-426a-7083-81e2-471328e00043', 10.2043975, 123.7548362, NULL, '2026-12-02 00:17:03'),
(102, '01a23539-426a-7083-81e2-471328e00043', 10.2043945, 123.7548357, NULL, '2026-12-02 00:19:24'),
(103, '01a23539-426a-7083-81e2-471328e00043', 10.2043947, 123.7548353, NULL, '2026-12-02 00:19:41'),
(104, '01a23539-426a-7083-81e2-471328e00043', 10.2043963, 123.7548362, NULL, '2026-12-02 00:24:25'),
(105, '01a23539-426a-7083-81e2-471328e00043', 10.2043963, 123.7548362, NULL, '2026-12-02 00:25:39'),
(106, '01a23539-426a-7083-81e2-471328e00043', 10.2043963, 123.7548362, NULL, '2026-12-02 00:26:22'),
(107, '01a23539-426a-7083-81e2-471328e00043', 10.2043985, 123.7548360, NULL, '2026-12-02 00:27:40'),
(108, '01a23539-426a-7083-81e2-471328e00043', 10.2468150, 123.7280500, NULL, '2026-12-02 19:57:41'),
(109, '01a23a0f-8ad2-7618-a411-9010f0c7ce98', 10.2468150, 123.7280500, NULL, '2026-12-02 20:22:11'),
(110, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', 10.2468150, 123.7280500, NULL, '2026-12-02 20:56:50'),
(111, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', 10.2468150, 123.7280500, NULL, '2026-12-02 21:00:34'),
(112, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043945, 123.7548534, NULL, '2026-12-06 17:40:01'),
(113, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043945, 123.7548534, NULL, '2026-12-06 17:40:21'),
(114, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043945, 123.7548534, NULL, '2026-12-06 17:40:59'),
(115, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043967, 123.7548550, NULL, '2026-12-06 17:42:17'),
(116, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043925, 123.7548594, NULL, '2026-12-06 17:43:34'),
(117, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043933, 123.7548508, NULL, '2026-12-06 17:43:45'),
(118, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043906, 123.7548436, NULL, '2026-12-06 17:46:07'),
(119, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043905, 123.7548421, NULL, '2026-12-06 17:46:18'),
(120, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043895, 123.7548404, NULL, '2026-12-06 17:46:58'),
(121, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043955, 123.7548436, NULL, '2026-12-06 17:49:04'),
(122, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043972, 123.7548533, NULL, '2026-12-06 17:49:40'),
(123, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2044040, 123.7548488, NULL, '2026-12-06 17:51:21'),
(124, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043972, 123.7548533, NULL, '2026-12-06 17:53:15'),
(125, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043940, 123.7548428, NULL, '2026-12-06 17:55:40'),
(126, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043949, 123.7548546, NULL, '2026-12-06 17:56:11'),
(127, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043949, 123.7548546, NULL, '2026-12-06 17:56:18'),
(128, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043949, 123.7548546, NULL, '2026-12-06 17:56:29'),
(129, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2044410, 123.7548780, NULL, '2026-12-06 17:57:14'),
(130, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2044419, 123.7548681, NULL, '2026-12-06 17:58:42'),
(131, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043946, 123.7548553, NULL, '2026-12-06 18:00:20'),
(132, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043945, 123.7548534, NULL, '2026-12-06 18:00:40'),
(133, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2044410, 123.7548780, NULL, '2026-12-06 18:09:32'),
(134, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2044410, 123.7548780, NULL, '2026-12-06 18:09:37'),
(135, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043925, 123.7548432, NULL, '2026-12-06 18:12:50'),
(136, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043928, 123.7548435, NULL, '2026-12-06 18:13:01'),
(137, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043902, 123.7548411, NULL, '2026-12-06 18:29:54'),
(138, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043894, 123.7548413, NULL, '2026-12-06 18:31:17'),
(139, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043894, 123.7548413, NULL, '2026-12-06 18:32:41'),
(140, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2044003, 123.7548362, NULL, '2026-12-06 20:50:26'),
(141, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2044067, 123.7548383, NULL, '2026-12-06 20:57:51'),
(142, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2044067, 123.7548383, NULL, '2026-12-06 20:57:56'),
(143, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043988, 123.7548381, NULL, '2026-12-06 21:07:08'),
(144, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2044043, 123.7548391, NULL, '2026-12-06 21:11:04'),
(145, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2044038, 123.7548384, NULL, '2026-12-06 21:11:15'),
(146, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2044043, 123.7548381, NULL, '2026-12-06 21:13:22'),
(147, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2044043, 123.7548381, NULL, '2026-12-06 21:13:31'),
(148, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2044044, 123.7548402, NULL, '2026-12-06 21:29:22'),
(149, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043851, 123.7548131, NULL, '2026-12-06 21:35:29'),
(150, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043851, 123.7548131, NULL, '2026-12-06 21:35:52'),
(151, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043851, 123.7548131, NULL, '2026-12-06 21:36:00'),
(152, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043895, 123.7548200, NULL, '2026-12-06 21:36:30'),
(153, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043950, 123.7548426, NULL, '2026-12-06 21:38:17'),
(154, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043963, 123.7548441, NULL, '2026-12-06 21:40:04'),
(155, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043963, 123.7548441, NULL, '2026-12-06 21:40:18'),
(156, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043963, 123.7548441, NULL, '2026-12-06 21:40:26'),
(157, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 10.2043932, 123.7548450, NULL, '2026-12-06 21:40:40'),
(158, '01a24f56-0a14-7b53-a0e6-9078537dac2d', 10.2043963, 123.7548422, NULL, '2026-12-06 23:16:15');

-- --------------------------------------------------------

--
-- Table structure for table `booking_status_history`
--

CREATE TABLE `booking_status_history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `booking_id` char(36) NOT NULL,
  `previous_status` varchar(30) DEFAULT NULL,
  `new_status` varchar(30) NOT NULL,
  `changed_by` bigint(20) UNSIGNED DEFAULT NULL,
  `actor_type` varchar(20) NOT NULL,
  `remarks` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `booking_status_history`
--

INSERT INTO `booking_status_history` (`id`, `booking_id`, `previous_status`, `new_status`, `changed_by`, `actor_type`, `remarks`, `created_at`) VALUES
(1, 'bc8701b4-cc07-43d3-9cc6-3d40a32cb8c6', 'pending', 'searching_for_rider', NULL, 'system', NULL, '2026-11-25 09:57:00'),
(2, 'bc8701b4-cc07-43d3-9cc6-3d40a32cb8c6', 'searching_for_rider', 'rider_assigned', 19, 'rider', NULL, '2026-11-25 09:59:00'),
(3, 'bc8701b4-cc07-43d3-9cc6-3d40a32cb8c6', 'rider_assigned', 'rider_arrived', 19, 'rider', NULL, '2026-11-25 10:01:00'),
(4, 'bc8701b4-cc07-43d3-9cc6-3d40a32cb8c6', 'rider_arrived', 'in_progress', 19, 'rider', NULL, '2026-11-25 10:03:00'),
(5, 'bc8701b4-cc07-43d3-9cc6-3d40a32cb8c6', 'in_progress', 'completed', 19, 'rider', NULL, '2026-11-25 10:05:00'),
(6, 'df603c46-3e13-4f39-870f-cb4304ac4aad', 'pending', 'searching_for_rider', NULL, 'system', NULL, '2026-11-23 09:46:00'),
(7, 'df603c46-3e13-4f39-870f-cb4304ac4aad', 'searching_for_rider', 'rider_assigned', 20, 'rider', NULL, '2026-11-23 09:48:00'),
(8, 'df603c46-3e13-4f39-870f-cb4304ac4aad', 'rider_assigned', 'rider_arrived', 20, 'rider', NULL, '2026-11-23 09:50:00'),
(9, 'df603c46-3e13-4f39-870f-cb4304ac4aad', 'rider_arrived', 'in_progress', 20, 'rider', NULL, '2026-11-23 09:52:00'),
(10, 'df603c46-3e13-4f39-870f-cb4304ac4aad', 'in_progress', 'completed', 20, 'rider', NULL, '2026-11-23 09:54:00'),
(11, 'b5943846-27d3-4aa1-af22-fe06bacd22de', 'pending', 'searching_for_rider', NULL, 'system', NULL, '2026-11-22 07:42:00'),
(12, 'b5943846-27d3-4aa1-af22-fe06bacd22de', 'searching_for_rider', 'rider_assigned', 21, 'rider', NULL, '2026-11-22 07:44:00'),
(13, 'b5943846-27d3-4aa1-af22-fe06bacd22de', 'rider_assigned', 'rider_arrived', 21, 'rider', NULL, '2026-11-22 07:46:00'),
(14, 'b5943846-27d3-4aa1-af22-fe06bacd22de', 'rider_arrived', 'in_progress', 21, 'rider', NULL, '2026-11-22 07:48:00'),
(15, 'b5943846-27d3-4aa1-af22-fe06bacd22de', 'in_progress', 'completed', 21, 'rider', NULL, '2026-11-22 07:50:00'),
(16, '039a1690-b0a0-4d20-bc20-445c3fba95f8', 'pending', 'searching_for_rider', NULL, 'system', NULL, '2026-11-20 01:28:00'),
(17, '039a1690-b0a0-4d20-bc20-445c3fba95f8', 'searching_for_rider', 'rider_assigned', 23, 'rider', NULL, '2026-11-20 01:30:00'),
(18, '039a1690-b0a0-4d20-bc20-445c3fba95f8', 'rider_assigned', 'rider_arrived', 23, 'rider', NULL, '2026-11-20 01:32:00'),
(19, '039a1690-b0a0-4d20-bc20-445c3fba95f8', 'rider_arrived', 'in_progress', 23, 'rider', NULL, '2026-11-20 01:34:00'),
(20, '039a1690-b0a0-4d20-bc20-445c3fba95f8', 'in_progress', 'completed', 23, 'rider', NULL, '2026-11-20 01:36:00'),
(21, '874d43b0-930f-4f35-80a4-69e9f482bb78', 'pending', 'searching_for_rider', NULL, 'system', NULL, '2026-11-18 00:46:00'),
(22, '874d43b0-930f-4f35-80a4-69e9f482bb78', 'searching_for_rider', 'rider_assigned', 24, 'rider', NULL, '2026-11-18 00:48:00'),
(23, '874d43b0-930f-4f35-80a4-69e9f482bb78', 'rider_assigned', 'rider_arrived', 24, 'rider', NULL, '2026-11-18 00:50:00'),
(24, '874d43b0-930f-4f35-80a4-69e9f482bb78', 'rider_arrived', 'in_progress', 24, 'rider', NULL, '2026-11-18 00:52:00'),
(25, '874d43b0-930f-4f35-80a4-69e9f482bb78', 'in_progress', 'completed', 24, 'rider', NULL, '2026-11-18 00:54:00'),
(26, '1042db3c-4d56-45bf-bace-00e0802c75b3', 'pending', 'searching_for_rider', NULL, 'system', NULL, '2026-11-16 06:39:00'),
(27, '1042db3c-4d56-45bf-bace-00e0802c75b3', 'searching_for_rider', 'rider_assigned', 22, 'rider', NULL, '2026-11-16 06:41:00'),
(28, '1042db3c-4d56-45bf-bace-00e0802c75b3', 'rider_assigned', 'rider_arrived', 22, 'rider', NULL, '2026-11-16 06:43:00'),
(29, '1042db3c-4d56-45bf-bace-00e0802c75b3', 'rider_arrived', 'in_progress', 22, 'rider', NULL, '2026-11-16 06:45:00'),
(30, '1042db3c-4d56-45bf-bace-00e0802c75b3', 'in_progress', 'completed', 22, 'rider', NULL, '2026-11-16 06:47:00'),
(31, '2da93d02-dda5-43e4-bf89-04bf41b9b070', 'pending', 'searching_for_rider', NULL, 'system', NULL, '2026-11-15 12:06:00'),
(32, '2da93d02-dda5-43e4-bf89-04bf41b9b070', 'searching_for_rider', 'rider_assigned', 20, 'rider', NULL, '2026-11-15 12:08:00'),
(33, '2da93d02-dda5-43e4-bf89-04bf41b9b070', 'rider_assigned', 'rider_arrived', 20, 'rider', NULL, '2026-11-15 12:10:00'),
(34, '2da93d02-dda5-43e4-bf89-04bf41b9b070', 'rider_arrived', 'in_progress', 20, 'rider', NULL, '2026-11-15 12:12:00'),
(35, '2da93d02-dda5-43e4-bf89-04bf41b9b070', 'in_progress', 'completed', 20, 'rider', NULL, '2026-11-15 12:14:00'),
(36, 'a1ba42ff-fbde-4cb8-8f07-dd3c20966136', 'pending', 'searching_for_rider', NULL, 'system', NULL, '2026-11-13 03:03:00'),
(37, 'a1ba42ff-fbde-4cb8-8f07-dd3c20966136', 'searching_for_rider', 'rider_assigned', 21, 'rider', NULL, '2026-11-13 03:05:00'),
(38, 'a1ba42ff-fbde-4cb8-8f07-dd3c20966136', 'rider_assigned', 'rider_arrived', 21, 'rider', NULL, '2026-11-13 03:07:00'),
(39, 'a1ba42ff-fbde-4cb8-8f07-dd3c20966136', 'rider_arrived', 'in_progress', 21, 'rider', NULL, '2026-11-13 03:09:00'),
(40, 'a1ba42ff-fbde-4cb8-8f07-dd3c20966136', 'in_progress', 'completed', 21, 'rider', NULL, '2026-11-13 03:11:00'),
(41, 'bb6ccad3-5bb8-4fa3-b0a9-28b5e610a55f', 'pending', 'searching_for_rider', NULL, 'system', NULL, '2026-11-11 09:41:00'),
(42, 'bb6ccad3-5bb8-4fa3-b0a9-28b5e610a55f', 'searching_for_rider', 'rider_assigned', 23, 'rider', NULL, '2026-11-11 09:43:00'),
(43, 'bb6ccad3-5bb8-4fa3-b0a9-28b5e610a55f', 'rider_assigned', 'rider_arrived', 23, 'rider', NULL, '2026-11-11 09:45:00'),
(44, 'bb6ccad3-5bb8-4fa3-b0a9-28b5e610a55f', 'rider_arrived', 'in_progress', 23, 'rider', NULL, '2026-11-11 09:47:00'),
(45, 'bb6ccad3-5bb8-4fa3-b0a9-28b5e610a55f', 'in_progress', 'completed', 23, 'rider', NULL, '2026-11-11 09:49:00'),
(46, '8bf54339-9062-4e5b-ac39-d2cb9833d10c', 'pending', 'searching_for_rider', NULL, 'system', NULL, '2026-11-10 10:23:00'),
(47, '8bf54339-9062-4e5b-ac39-d2cb9833d10c', 'searching_for_rider', 'rider_assigned', 24, 'rider', NULL, '2026-11-10 10:25:00'),
(48, '8bf54339-9062-4e5b-ac39-d2cb9833d10c', 'rider_assigned', 'rider_arrived', 24, 'rider', NULL, '2026-11-10 10:27:00'),
(49, '8bf54339-9062-4e5b-ac39-d2cb9833d10c', 'rider_arrived', 'in_progress', 24, 'rider', NULL, '2026-11-10 10:29:00'),
(50, '8bf54339-9062-4e5b-ac39-d2cb9833d10c', 'in_progress', 'completed', 24, 'rider', NULL, '2026-11-10 10:31:00'),
(51, '9bf6d9aa-47d6-45b9-a14e-a86449cb4809', 'pending', 'searching_for_rider', NULL, 'system', NULL, '2026-11-08 11:13:00'),
(52, '9bf6d9aa-47d6-45b9-a14e-a86449cb4809', 'searching_for_rider', 'rider_assigned', 19, 'rider', NULL, '2026-11-08 11:15:00'),
(53, '9bf6d9aa-47d6-45b9-a14e-a86449cb4809', 'rider_assigned', 'rider_arrived', 19, 'rider', NULL, '2026-11-08 11:17:00'),
(54, '9bf6d9aa-47d6-45b9-a14e-a86449cb4809', 'rider_arrived', 'in_progress', 19, 'rider', NULL, '2026-11-08 11:19:00'),
(55, '9bf6d9aa-47d6-45b9-a14e-a86449cb4809', 'in_progress', 'completed', 19, 'rider', NULL, '2026-11-08 11:21:00'),
(56, '3102fc6c-6f49-487d-8c9c-c4093810e1e9', 'pending', 'searching_for_rider', NULL, 'system', NULL, '2026-11-06 12:03:00'),
(57, '3102fc6c-6f49-487d-8c9c-c4093810e1e9', 'searching_for_rider', 'rider_assigned', 22, 'rider', NULL, '2026-11-06 12:05:00'),
(58, '3102fc6c-6f49-487d-8c9c-c4093810e1e9', 'rider_assigned', 'rider_arrived', 22, 'rider', NULL, '2026-11-06 12:07:00'),
(59, '3102fc6c-6f49-487d-8c9c-c4093810e1e9', 'rider_arrived', 'in_progress', 22, 'rider', NULL, '2026-11-06 12:09:00'),
(60, '3102fc6c-6f49-487d-8c9c-c4093810e1e9', 'in_progress', 'completed', 22, 'rider', NULL, '2026-11-06 12:11:00'),
(61, '751e9087-5f57-41a2-8f85-14130ddd7169', 'pending', 'searching_for_rider', NULL, 'system', NULL, '2026-11-04 23:01:00'),
(62, '751e9087-5f57-41a2-8f85-14130ddd7169', 'searching_for_rider', 'rider_assigned', 21, 'rider', NULL, '2026-11-04 23:03:00'),
(63, '751e9087-5f57-41a2-8f85-14130ddd7169', 'rider_assigned', 'rider_arrived', 21, 'rider', NULL, '2026-11-04 23:05:00'),
(64, '751e9087-5f57-41a2-8f85-14130ddd7169', 'rider_arrived', 'in_progress', 21, 'rider', NULL, '2026-11-04 23:07:00'),
(65, '751e9087-5f57-41a2-8f85-14130ddd7169', 'in_progress', 'completed', 21, 'rider', NULL, '2026-11-04 23:09:00'),
(66, '2e0ebabc-135d-4548-9da4-f556ea432892', 'pending', 'searching_for_rider', NULL, 'system', NULL, '2026-11-03 10:36:00'),
(67, '2e0ebabc-135d-4548-9da4-f556ea432892', 'searching_for_rider', 'rider_assigned', 23, 'rider', NULL, '2026-11-03 10:38:00'),
(68, '2e0ebabc-135d-4548-9da4-f556ea432892', 'rider_assigned', 'rider_arrived', 23, 'rider', NULL, '2026-11-03 10:40:00'),
(69, '2e0ebabc-135d-4548-9da4-f556ea432892', 'rider_arrived', 'in_progress', 23, 'rider', NULL, '2026-11-03 10:42:00'),
(70, '2e0ebabc-135d-4548-9da4-f556ea432892', 'in_progress', 'completed', 23, 'rider', NULL, '2026-11-03 10:44:00'),
(71, 'a9c9c3c8-ff99-47f8-92d9-575cd14a470a', 'pending', 'searching_for_rider', NULL, 'system', NULL, '2026-11-01 03:54:00'),
(72, 'a9c9c3c8-ff99-47f8-92d9-575cd14a470a', 'searching_for_rider', 'rider_assigned', 24, 'rider', NULL, '2026-11-01 03:56:00'),
(73, 'a9c9c3c8-ff99-47f8-92d9-575cd14a470a', 'rider_assigned', 'rider_arrived', 24, 'rider', NULL, '2026-11-01 03:58:00'),
(74, 'a9c9c3c8-ff99-47f8-92d9-575cd14a470a', 'rider_arrived', 'in_progress', 24, 'rider', NULL, '2026-11-01 04:00:00'),
(75, 'a9c9c3c8-ff99-47f8-92d9-575cd14a470a', 'in_progress', 'completed', 24, 'rider', NULL, '2026-11-01 04:02:00'),
(76, '9d1a1437-c526-42ff-941c-78ed54cd7ccd', 'pending', 'searching_for_rider', NULL, 'system', NULL, '2026-10-29 23:52:00'),
(77, '9d1a1437-c526-42ff-941c-78ed54cd7ccd', 'searching_for_rider', 'rider_assigned', 19, 'rider', NULL, '2026-10-29 23:54:00'),
(78, '9d1a1437-c526-42ff-941c-78ed54cd7ccd', 'rider_assigned', 'rider_arrived', 19, 'rider', NULL, '2026-10-29 23:56:00'),
(79, '9d1a1437-c526-42ff-941c-78ed54cd7ccd', 'rider_arrived', 'in_progress', 19, 'rider', NULL, '2026-10-29 23:58:00'),
(80, '9d1a1437-c526-42ff-941c-78ed54cd7ccd', 'in_progress', 'completed', 19, 'rider', NULL, '2026-10-30 00:00:00'),
(81, '15698515-08dd-4b9a-a621-91b1f3810e94', 'pending', 'searching_for_rider', NULL, 'system', NULL, '2026-11-26 02:15:00'),
(82, '15698515-08dd-4b9a-a621-91b1f3810e94', 'searching_for_rider', 'cancelled_by_passenger', 5, 'passenger', NULL, '2026-11-26 02:17:00'),
(83, '6e2f84d4-cb1f-458e-a996-50a0c35e37fe', 'pending', 'searching_for_rider', NULL, 'system', NULL, '2026-11-24 10:05:00'),
(84, '6e2f84d4-cb1f-458e-a996-50a0c35e37fe', 'searching_for_rider', 'cancelled_by_passenger', 6, 'passenger', NULL, '2026-11-24 10:07:00'),
(85, '918c69d8-d0c3-42e3-a7b2-94f4559a46e4', 'pending', 'searching_for_rider', NULL, 'system', NULL, '2026-11-23 00:30:00'),
(86, '918c69d8-d0c3-42e3-a7b2-94f4559a46e4', 'searching_for_rider', 'rider_assigned', 23, 'rider', NULL, '2026-11-23 00:32:00'),
(87, '918c69d8-d0c3-42e3-a7b2-94f4559a46e4', 'rider_assigned', 'cancelled_by_rider', 23, 'rider', NULL, '2026-11-23 00:34:00'),
(88, 'bc8bd345-3039-4c64-990f-88269dd049ae', 'pending', 'searching_for_rider', NULL, 'system', NULL, '2026-11-25 15:40:00'),
(89, 'bc8bd345-3039-4c64-990f-88269dd049ae', 'searching_for_rider', 'no_rider_found', NULL, 'system', NULL, '2026-11-25 15:42:00'),
(90, '2aa8b971-2101-497b-8d55-7a4dcb019ad2', 'pending', 'searching_for_rider', NULL, 'system', NULL, '2026-11-20 21:10:00'),
(91, '2aa8b971-2101-497b-8d55-7a4dcb019ad2', 'searching_for_rider', 'expired', NULL, 'system', NULL, '2026-11-20 21:12:00'),
(92, '3438f81b-ad29-413b-ad27-2a0a9ac86335', 'pending', 'searching_for_rider', NULL, 'system', NULL, '2026-11-27 01:03:43'),
(93, '3438f81b-ad29-413b-ad27-2a0a9ac86335', 'searching_for_rider', 'rider_assigned', 19, 'rider', NULL, '2026-11-27 01:05:43'),
(94, '2466ec72-358a-4dcf-b199-0fbfa2378b16', 'pending', 'searching_for_rider', NULL, 'system', NULL, '2026-11-27 00:53:43'),
(95, '2466ec72-358a-4dcf-b199-0fbfa2378b16', 'searching_for_rider', 'rider_assigned', 20, 'rider', NULL, '2026-11-27 00:55:43'),
(96, '2466ec72-358a-4dcf-b199-0fbfa2378b16', 'rider_assigned', 'rider_arrived', 20, 'rider', NULL, '2026-11-27 00:57:43'),
(97, '2466ec72-358a-4dcf-b199-0fbfa2378b16', 'rider_arrived', 'in_progress', 20, 'rider', NULL, '2026-11-27 00:59:43'),
(98, '3438f81b-ad29-413b-ad27-2a0a9ac86335', 'rider_assigned', 'cancelled_by_passenger', 10, 'passenger', 'Cancelled by passenger', '2026-11-28 02:54:16'),
(99, '01a221cb-3d15-72fd-be71-1b81666073c5', NULL, 'pending', 10, 'passenger', 'Ride requested', '2026-11-28 02:54:57'),
(100, '01a221cb-3d15-72fd-be71-1b81666073c5', 'pending', 'searching_for_rider', 10, 'passenger', 'Searching for a rider', '2026-11-28 02:54:57'),
(101, '01a221cb-3d15-72fd-be71-1b81666073c5', 'searching_for_rider', 'cancelled_by_passenger', 10, 'passenger', 'Cancelled by passenger', '2026-11-28 02:55:22'),
(102, '01a221cb-ee84-7851-999a-02c882c52aa3', NULL, 'pending', 10, 'passenger', 'Ride requested', '2026-11-28 02:55:42'),
(103, '01a221cb-ee84-7851-999a-02c882c52aa3', 'pending', 'searching_for_rider', 10, 'passenger', 'Searching for a rider', '2026-11-28 02:55:42'),
(104, '01a221cb-ee84-7851-999a-02c882c52aa3', 'searching_for_rider', 'rider_assigned', 28, 'rider', 'Accepted by rider', '2026-11-28 02:55:48'),
(105, '01a221cb-ee84-7851-999a-02c882c52aa3', 'rider_assigned', 'rider_arrived', 28, 'rider', 'Rider arrived at pickup', '2026-11-28 02:56:19'),
(106, '01a221cb-ee84-7851-999a-02c882c52aa3', 'rider_arrived', 'in_progress', 28, 'rider', 'Trip started', '2026-11-28 03:30:22'),
(107, '01a221cb-ee84-7851-999a-02c882c52aa3', 'in_progress', 'completed', 28, 'rider', 'Trip completed', '2026-11-28 04:42:51'),
(108, '01a22a5f-bce8-7f8d-aadf-75f66077bfb7', NULL, 'pending', 29, 'passenger', 'Ride requested', '2026-11-29 18:54:07'),
(109, '01a22a5f-bce8-7f8d-aadf-75f66077bfb7', 'pending', 'searching_for_rider', 29, 'passenger', 'Searching for a rider', '2026-11-29 18:54:07'),
(110, '01a22a5f-bce8-7f8d-aadf-75f66077bfb7', 'searching_for_rider', 'cancelled_by_passenger', 29, 'passenger', 'Cancelled by passenger', '2026-11-29 18:54:50'),
(111, '01a22a79-7c7a-7ab4-9f51-94e2468c919a', NULL, 'pending', 29, 'passenger', 'Ride requested', '2026-11-29 19:22:14'),
(112, '01a22a79-7c7a-7ab4-9f51-94e2468c919a', 'pending', 'searching_for_rider', 29, 'passenger', 'Searching for a rider', '2026-11-29 19:22:14'),
(113, '01a22a79-7c7a-7ab4-9f51-94e2468c919a', 'searching_for_rider', 'rider_assigned', 28, 'rider', 'Accepted by rider', '2026-11-29 19:22:19'),
(114, '01a22a79-7c7a-7ab4-9f51-94e2468c919a', 'rider_assigned', 'rider_arrived', 28, 'rider', 'Rider arrived at pickup', '2026-11-29 19:22:26'),
(115, '01a22a79-7c7a-7ab4-9f51-94e2468c919a', 'rider_arrived', 'in_progress', 28, 'rider', 'Trip started', '2026-11-29 19:22:58'),
(116, '01a22a79-7c7a-7ab4-9f51-94e2468c919a', 'in_progress', 'completed', 28, 'rider', 'Trip completed', '2026-11-29 20:02:16'),
(117, '01a22b38-bcfe-7c5e-a100-3d35e7b3f6c8', NULL, 'pending', 29, 'passenger', 'Ride requested', '2026-11-29 22:51:08'),
(118, '01a22b38-bcfe-7c5e-a100-3d35e7b3f6c8', 'pending', 'searching_for_rider', 29, 'passenger', 'Searching for a rider', '2026-11-29 22:51:08'),
(119, '01a22b38-bcfe-7c5e-a100-3d35e7b3f6c8', 'searching_for_rider', 'rider_assigned', 28, 'rider', 'Accepted by rider', '2026-11-29 22:51:14'),
(120, '01a22b38-bcfe-7c5e-a100-3d35e7b3f6c8', 'rider_assigned', 'rider_arrived', 28, 'rider', 'Rider arrived at pickup', '2026-11-29 22:51:58'),
(121, '01a22b38-bcfe-7c5e-a100-3d35e7b3f6c8', 'rider_arrived', 'in_progress', 28, 'rider', 'Trip started', '2026-11-29 22:52:34'),
(122, '01a22b38-bcfe-7c5e-a100-3d35e7b3f6c8', 'in_progress', 'completed', 28, 'rider', 'Trip completed', '2026-11-29 22:52:37'),
(123, '01a22c08-1968-7220-a74a-259e32e4b473', NULL, 'pending', 29, 'passenger', 'Ride requested', '2026-11-30 02:37:38'),
(124, '01a22c08-1968-7220-a74a-259e32e4b473', 'pending', 'searching_for_rider', 29, 'passenger', 'Searching for a rider', '2026-11-30 02:37:38'),
(125, '01a22c08-1968-7220-a74a-259e32e4b473', 'searching_for_rider', 'cancelled_by_passenger', 29, 'passenger', 'Cancelled by passenger', '2026-11-30 02:38:11'),
(126, '01a22c09-6c9a-7c83-8300-0639672e7100', NULL, 'pending', 29, 'passenger', 'Ride requested', '2026-11-30 02:39:04'),
(127, '01a22c09-6c9a-7c83-8300-0639672e7100', 'pending', 'searching_for_rider', 29, 'passenger', 'Searching for a rider', '2026-11-30 02:39:04'),
(128, '01a22c09-6c9a-7c83-8300-0639672e7100', 'searching_for_rider', 'rider_assigned', 28, 'rider', 'Accepted by rider', '2026-11-30 02:39:10'),
(129, '01a22c09-6c9a-7c83-8300-0639672e7100', 'rider_assigned', 'rider_arrived', 28, 'rider', 'Rider arrived at pickup', '2026-11-30 02:39:28'),
(130, '01a22c09-6c9a-7c83-8300-0639672e7100', 'rider_arrived', 'in_progress', 28, 'rider', 'Trip started', '2026-11-30 02:39:44'),
(131, '01a22c09-6c9a-7c83-8300-0639672e7100', 'in_progress', 'completed', 28, 'rider', 'Trip completed', '2026-11-30 02:50:56'),
(132, '01a23060-8ee2-72e9-937d-874228fd3c8d', NULL, 'pending', 29, 'passenger', 'Ride requested', '2026-11-30 22:52:44'),
(133, '01a23060-8ee2-72e9-937d-874228fd3c8d', 'pending', 'searching_for_rider', 29, 'passenger', 'Searching for a rider', '2026-11-30 22:52:44'),
(134, '01a23060-8ee2-72e9-937d-874228fd3c8d', 'searching_for_rider', 'rider_assigned', 28, 'rider', 'Accepted by rider', '2026-11-30 22:52:57'),
(135, '01a23060-8ee2-72e9-937d-874228fd3c8d', 'rider_assigned', 'rider_arrived', 28, 'rider', 'Rider arrived at pickup', '2026-12-01 00:03:11'),
(136, '01a23060-8ee2-72e9-937d-874228fd3c8d', 'rider_arrived', 'in_progress', 28, 'rider', 'Trip started', '2026-12-01 00:03:13'),
(137, '01a23060-8ee2-72e9-937d-874228fd3c8d', 'in_progress', 'completed', 28, 'rider', 'Trip completed', '2026-12-01 00:03:15'),
(138, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', NULL, 'pending', 31, 'passenger', 'Ride requested', '2026-12-01 18:45:17'),
(139, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 'pending', 'searching_for_rider', 31, 'passenger', 'Searching for a rider', '2026-12-01 18:45:17'),
(140, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 'searching_for_rider', 'rider_assigned', 28, 'rider', 'Accepted by rider', '2026-12-01 18:45:24'),
(141, '01a234a6-6599-7876-abfd-7de42e5beb95', NULL, 'pending', 32, 'passenger', 'Ride requested', '2026-12-01 18:47:29'),
(142, '01a234a6-6599-7876-abfd-7de42e5beb95', 'pending', 'searching_for_rider', 32, 'passenger', 'Searching for a rider', '2026-12-01 18:47:29'),
(143, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 'rider_assigned', 'rider_arrived', 28, 'rider', 'Rider arrived at pickup', '2026-12-01 18:47:52'),
(144, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 'rider_arrived', 'in_progress', 28, 'rider', 'Trip started', '2026-12-01 18:47:55'),
(145, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 'in_progress', 'completed', 28, 'rider', 'Trip completed', '2026-12-01 18:58:44'),
(146, '01a234a6-6599-7876-abfd-7de42e5beb95', 'searching_for_rider', 'cancelled_by_passenger', 32, 'passenger', 'Cancelled by passenger', '2026-12-01 21:25:01'),
(147, '01a23537-66df-7fdb-9649-755d5a9b33c1', NULL, 'pending', 32, 'passenger', 'Ride requested', '2026-12-01 21:25:52'),
(148, '01a23537-66df-7fdb-9649-755d5a9b33c1', 'pending', 'searching_for_rider', 32, 'passenger', 'Searching for a rider', '2026-12-01 21:25:53'),
(149, '01a23537-66df-7fdb-9649-755d5a9b33c1', 'searching_for_rider', 'cancelled_by_passenger', 32, 'passenger', 'Cancelled by passenger', '2026-12-01 21:26:25'),
(150, '01a23539-426a-7083-81e2-471328e00043', NULL, 'pending', 32, 'passenger', 'Ride requested', '2026-12-01 21:27:54'),
(151, '01a23539-426a-7083-81e2-471328e00043', 'pending', 'searching_for_rider', 32, 'passenger', 'Searching for a rider', '2026-12-01 21:27:54'),
(152, '01a23539-426a-7083-81e2-471328e00043', 'searching_for_rider', 'rider_assigned', 28, 'rider', 'Accepted by rider', '2026-12-01 21:28:03'),
(153, '01a23539-426a-7083-81e2-471328e00043', 'rider_assigned', 'rider_arrived', 28, 'rider', 'Rider arrived at pickup', '2026-12-01 21:36:39'),
(154, '01a23539-426a-7083-81e2-471328e00043', 'rider_arrived', 'in_progress', 28, 'rider', 'Trip started', '2026-12-01 21:36:48'),
(155, '01a23539-426a-7083-81e2-471328e00043', 'in_progress', 'completed', 28, 'rider', 'Trip completed', '2026-12-02 19:57:56'),
(156, '01a23a0e-23be-7697-b87f-b1fee19d6162', NULL, 'pending', 29, 'passenger', 'Ride requested', '2026-12-02 19:58:54'),
(157, '01a23a0e-23be-7697-b87f-b1fee19d6162', 'pending', 'searching_for_rider', 29, 'passenger', 'Searching for a rider', '2026-12-02 19:58:54'),
(158, '01a23a0e-23be-7697-b87f-b1fee19d6162', 'searching_for_rider', 'cancelled_by_passenger', 29, 'passenger', 'Cancelled by passenger', '2026-12-02 19:59:56'),
(159, '01a23a0f-8ad2-7618-a411-9010f0c7ce98', NULL, 'pending', 29, 'passenger', 'Ride requested', '2026-12-02 20:00:26'),
(160, '01a23a0f-8ad2-7618-a411-9010f0c7ce98', 'pending', 'searching_for_rider', 29, 'passenger', 'Searching for a rider', '2026-12-02 20:00:26'),
(161, '01a23a0f-8ad2-7618-a411-9010f0c7ce98', 'searching_for_rider', 'rider_assigned', 28, 'rider', 'Accepted by rider', '2026-12-02 20:00:39'),
(162, '01a23a0f-8ad2-7618-a411-9010f0c7ce98', 'rider_assigned', 'rider_arrived', 28, 'rider', 'Rider arrived at pickup', '2026-12-02 20:12:53'),
(163, '01a23a0f-8ad2-7618-a411-9010f0c7ce98', 'rider_arrived', 'in_progress', 28, 'rider', 'Trip started', '2026-12-02 20:12:57'),
(164, '01a23a0f-8ad2-7618-a411-9010f0c7ce98', 'in_progress', 'completed', 28, 'rider', 'Trip completed', '2026-12-02 20:22:13'),
(165, '01a23a26-9caf-77eb-afbc-d5891552b69d', NULL, 'pending', 29, 'passenger', 'Ride requested', '2026-12-02 20:25:38'),
(166, '01a23a26-9caf-77eb-afbc-d5891552b69d', 'pending', 'searching_for_rider', 29, 'passenger', 'Searching for a rider', '2026-12-02 20:25:38'),
(167, '01a23a26-9caf-77eb-afbc-d5891552b69d', 'searching_for_rider', 'no_rider_found', NULL, 'system', 'No rider accepted within the maximum search time', '2026-12-02 20:28:41'),
(168, '01a23a26-9caf-77eb-afbc-d5891552b69d', 'no_rider_found', 'searching_for_rider', 29, 'passenger', 'Passenger searched again', '2026-12-02 20:29:23'),
(169, '01a23a26-9caf-77eb-afbc-d5891552b69d', 'searching_for_rider', 'cancelled_by_passenger', 29, 'passenger', 'Cancelled by passenger', '2026-12-02 20:29:49'),
(170, '01a23a2f-35c7-733f-bd16-c3dc6feb6bc6', NULL, 'pending', 29, 'passenger', 'Ride requested', '2026-12-02 20:35:02'),
(171, '01a23a2f-35c7-733f-bd16-c3dc6feb6bc6', 'pending', 'searching_for_rider', 29, 'passenger', 'Searching for a rider', '2026-12-02 20:35:02'),
(172, '01a23a2f-35c7-733f-bd16-c3dc6feb6bc6', 'searching_for_rider', 'no_rider_found', NULL, 'system', 'No rider accepted within the maximum search time', '2026-12-02 20:38:06'),
(173, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', NULL, 'pending', 29, 'passenger', 'Ride requested', '2026-12-02 20:50:47'),
(174, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', 'pending', 'searching_for_rider', 29, 'passenger', 'Searching for a rider', '2026-12-02 20:50:47'),
(175, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', 'searching_for_rider', 'no_rider_found', NULL, 'system', 'No rider accepted within the maximum search time', '2026-12-02 20:53:51'),
(176, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', 'no_rider_found', 'searching_for_rider', 29, 'passenger', 'Passenger searched again', '2026-12-02 20:54:00'),
(177, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', 'searching_for_rider', 'rider_assigned', 28, 'rider', 'Accepted by rider', '2026-12-02 20:54:15'),
(178, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', 'rider_assigned', 'rider_arrived', 28, 'rider', 'Rider arrived at pickup', '2026-12-02 20:55:44'),
(179, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', 'rider_arrived', 'in_progress', 28, 'rider', 'Trip started', '2026-12-02 20:55:52'),
(180, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', 'in_progress', 'completed', 28, 'rider', 'Trip completed', '2026-12-02 21:00:36'),
(181, '01a23fd4-b174-7a08-9956-f003f573efc9', NULL, 'pending', 29, 'passenger', 'Ride requested', '2026-12-03 22:53:53'),
(182, '01a23fd4-b174-7a08-9956-f003f573efc9', 'pending', 'searching_for_rider', 29, 'passenger', 'Searching for a rider', '2026-12-03 22:53:53'),
(183, '01a23fd4-b174-7a08-9956-f003f573efc9', 'searching_for_rider', 'cancelled_by_passenger', 29, 'passenger', 'Cancelled by passenger', '2026-12-03 22:56:06'),
(184, '01a23fd7-a4f4-763d-b3e1-c66b41ef76c3', NULL, 'pending', 29, 'passenger', 'Ride requested', '2026-12-03 22:57:06'),
(185, '01a23fd7-a4f4-763d-b3e1-c66b41ef76c3', 'pending', 'searching_for_rider', 29, 'passenger', 'Searching for a rider', '2026-12-03 22:57:06'),
(186, '01a23fd7-a4f4-763d-b3e1-c66b41ef76c3', 'searching_for_rider', 'rider_assigned', 34, 'rider', 'Accepted by rider', '2026-12-03 22:57:24'),
(187, '01a23fd7-a4f4-763d-b3e1-c66b41ef76c3', 'rider_assigned', 'rider_arrived', 34, 'rider', 'Rider arrived at pickup', '2026-12-03 22:58:02'),
(188, '01a23fd7-a4f4-763d-b3e1-c66b41ef76c3', 'rider_arrived', 'in_progress', 34, 'rider', 'Trip started', '2026-12-03 22:58:05'),
(189, '01a23fd7-a4f4-763d-b3e1-c66b41ef76c3', 'in_progress', 'completed', 34, 'rider', 'Trip completed', '2026-12-03 22:58:08'),
(190, '01a24e16-1339-790a-af96-fae4fea5b410', NULL, 'pending', 33, 'passenger', 'Ride requested', '2026-12-06 17:19:59'),
(191, '01a24e16-1339-790a-af96-fae4fea5b410', 'pending', 'searching_for_rider', 33, 'passenger', 'Searching for a rider', '2026-12-06 17:19:59'),
(192, '01a24e16-1339-790a-af96-fae4fea5b410', 'searching_for_rider', 'cancelled_by_passenger', 33, 'passenger', 'Cancelled by passenger', '2026-12-06 17:20:12'),
(193, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', NULL, 'pending', 33, 'passenger', 'Ride requested', '2026-12-06 17:20:28'),
(194, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 'pending', 'searching_for_rider', 33, 'passenger', 'Searching for a rider', '2026-12-06 17:20:28'),
(195, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 'searching_for_rider', 'rider_assigned', 34, 'rider', 'Accepted by rider', '2026-12-06 17:21:06'),
(196, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 'rider_assigned', 'rider_arrived', 34, 'rider', 'Rider arrived at pickup', '2026-12-06 17:30:26'),
(197, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 'rider_arrived', 'in_progress', 34, 'rider', 'Trip started', '2026-12-06 17:36:11'),
(198, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 'in_progress', 'completed', 34, 'rider', 'Trip completed', '2026-12-06 21:40:46'),
(199, '01a24f09-b3f4-7a9f-8248-7815627284c8', NULL, 'pending', 33, 'passenger', 'Ride requested', '2026-12-06 21:46:05'),
(200, '01a24f09-b3f4-7a9f-8248-7815627284c8', 'pending', 'searching_for_rider', 33, 'passenger', 'Searching for a rider', '2026-12-06 21:46:05'),
(201, '01a24f09-b3f4-7a9f-8248-7815627284c8', 'searching_for_rider', 'cancelled_by_passenger', 33, 'passenger', 'Cancelled by passenger', '2026-12-06 21:47:00'),
(202, '01a24f0a-e478-7d60-9a67-e0eb57406a2c', NULL, 'pending', 33, 'passenger', 'Ride requested', '2026-12-06 21:47:23'),
(203, '01a24f0a-e478-7d60-9a67-e0eb57406a2c', 'pending', 'searching_for_rider', 33, 'passenger', 'Searching for a rider', '2026-12-06 21:47:23'),
(204, '01a24f0a-e478-7d60-9a67-e0eb57406a2c', 'searching_for_rider', 'cancelled_by_passenger', 33, 'passenger', 'Cancelled by passenger', '2026-12-06 21:48:17'),
(205, '01a24f0c-0e95-74a3-a834-50a9fac7315a', NULL, 'pending', 33, 'passenger', 'Ride requested', '2026-12-06 21:48:39'),
(206, '01a24f0c-0e95-74a3-a834-50a9fac7315a', 'pending', 'searching_for_rider', 33, 'passenger', 'Searching for a rider', '2026-12-06 21:48:39'),
(207, '01a24f0c-0e95-74a3-a834-50a9fac7315a', 'searching_for_rider', 'cancelled_by_passenger', 33, 'passenger', 'Cancelled by passenger', '2026-12-06 21:50:41'),
(208, '01a24f3a-ad47-773f-acf8-c3cdf9e893fc', NULL, 'pending', 29, 'passenger', 'Ride requested', '2026-12-06 22:39:35'),
(209, '01a24f3a-ad47-773f-acf8-c3cdf9e893fc', 'pending', 'searching_for_rider', 29, 'passenger', 'Searching for a rider', '2026-12-06 22:39:35'),
(210, '01a24f3a-ad47-773f-acf8-c3cdf9e893fc', 'searching_for_rider', 'rider_assigned', 28, 'rider', 'Accepted by rider', '2026-12-06 22:42:02'),
(211, '01a24f3a-ad47-773f-acf8-c3cdf9e893fc', 'rider_assigned', 'rider_arrived', 28, 'rider', 'Rider arrived at pickup', '2026-12-06 22:42:06'),
(212, '01a24f3a-ad47-773f-acf8-c3cdf9e893fc', 'rider_arrived', 'in_progress', 28, 'rider', 'Trip started', '2026-12-06 22:42:09'),
(213, '01a24f3a-ad47-773f-acf8-c3cdf9e893fc', 'in_progress', 'completed', 28, 'rider', 'Trip completed', '2026-12-06 22:42:16'),
(214, '01a24f56-0a14-7b53-a0e6-9078537dac2d', NULL, 'pending', 29, 'passenger', 'Ride requested', '2026-12-06 23:09:28'),
(215, '01a24f56-0a14-7b53-a0e6-9078537dac2d', 'pending', 'searching_for_rider', 29, 'passenger', 'Searching for a rider', '2026-12-06 23:09:28'),
(216, '01a24f56-0a14-7b53-a0e6-9078537dac2d', 'searching_for_rider', 'rider_assigned', 28, 'rider', 'Accepted by rider', '2026-12-06 23:11:45'),
(217, '01a24f56-0a14-7b53-a0e6-9078537dac2d', 'rider_assigned', 'rider_arrived', 28, 'rider', 'Rider arrived at pickup', '2026-12-06 23:14:53'),
(218, '01a24f56-0a14-7b53-a0e6-9078537dac2d', 'rider_arrived', 'in_progress', 28, 'rider', 'Trip started', '2026-12-06 23:15:59'),
(219, '01a24f56-0a14-7b53-a0e6-9078537dac2d', 'in_progress', 'completed', 28, 'rider', 'Trip completed', '2026-12-06 23:16:17');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('migo-cache-13e27ec4bc9786c16cedddee38aaf251', 'i:1;', 1796629936),
('migo-cache-13e27ec4bc9786c16cedddee38aaf251:timer', 'i:1796629936;', 1796629936),
('migo-cache-2b0fd25f1f9cbbd3463d465695e65c66', 'i:1;', 1796630529),
('migo-cache-2b0fd25f1f9cbbd3463d465695e65c66:timer', 'i:1796630529;', 1796630529),
('migo-cache-9e9fe0bb48f8c3169442dce34eb8465b', 'i:1;', 1796629756),
('migo-cache-9e9fe0bb48f8c3169442dce34eb8465b:timer', 'i:1796629756;', 1796629756),
('migo-cache-abf43af8aeec8b477254ab84033490f1', 'i:1;', 1796630017),
('migo-cache-abf43af8aeec8b477254ab84033490f1:timer', 'i:1796630017;', 1796630017),
('migo-cache-dispatch_settings', 'a:27:{s:25:\"approaching_radius_meters\";s:3:\"500\";s:21:\"arrival_radius_meters\";s:3:\"300\";s:20:\"auto_offline_seconds\";s:3:\"300\";s:26:\"expansion_interval_seconds\";s:2:\"20\";s:12:\"fare_base_km\";s:1:\"1\";s:13:\"fare_base_php\";s:2:\"20\";s:17:\"fare_cars_base_km\";s:1:\"1\";s:18:\"fare_cars_base_php\";s:2:\"50\";s:21:\"fare_cars_minimum_php\";s:2:\"50\";s:20:\"fare_cars_per_km_php\";s:2:\"15\";s:17:\"fare_dala_base_km\";s:1:\"1\";s:18:\"fare_dala_base_php\";s:2:\"30\";s:21:\"fare_dala_minimum_php\";s:2:\"30\";s:20:\"fare_dala_per_km_php\";s:2:\"12\";s:16:\"fare_minimum_php\";s:2:\"20\";s:15:\"fare_per_km_php\";s:2:\"10\";s:20:\"initial_dispatch_all\";s:1:\"1\";s:26:\"location_freshness_seconds\";s:2:\"60\";s:27:\"max_search_duration_seconds\";s:3:\"180\";s:23:\"migocars_max_passengers\";s:1:\"6\";s:23:\"migomoto_max_passengers\";s:1:\"1\";s:16:\"nearby_radius_km\";s:1:\"3\";s:24:\"offer_expiration_seconds\";s:2:\"20\";s:23:\"orientation_daily_limit\";s:2:\"30\";s:15:\"search_radii_km\";s:9:\"1,2,3,5,8\";s:17:\"trial_daily_limit\";s:1:\"3\";s:11:\"trial_hours\";s:2:\"48\";}', 1796630632),
('migo-cache-e050e2300873aa65cba82e00d37fa581', 'i:14;', 1796630152),
('migo-cache-e050e2300873aa65cba82e00d37fa581:timer', 'i:1796630152;', 1796630152),
('migo-cache-fa4ac7069cbbb1048e1d10e883438b2f', 'i:1;', 1796630090),
('migo-cache-fa4ac7069cbbb1048e1d10e883438b2f:timer', 'i:1796630090;', 1796630090),
('migo-cache-migoweather:forecast:7.06:125.61', 'a:6:{s:8:\"category\";s:5:\"light\";s:11:\"mm_per_hour\";d:2.3;s:11:\"probability\";i:77;s:12:\"thunderstorm\";b:0;s:6:\"source\";s:10:\"Open-Meteo\";s:5:\"label\";s:46:\"Automated forecast (hindi opisyal na advisory)\";}', 1796631003),
('migo-cache-weather:card:10.32:123.89', 'a:6:{s:8:\"location\";s:15:\"Cebu City, Cebu\";s:7:\"current\";a:6:{s:4:\"temp\";i:30;s:8:\"humidity\";i:71;s:4:\"wind\";i:14;s:4:\"rain\";i:15;s:4:\"code\";i:0;s:5:\"isDay\";b:1;}s:6:\"hourly\";a:8:{i:0;a:5:{s:4:\"time\";s:16:\"2026-12-07T15:00\";s:4:\"temp\";i:30;s:4:\"rain\";i:15;s:4:\"wind\";i:16;s:4:\"code\";i:0;}i:1;a:5:{s:4:\"time\";s:16:\"2026-12-07T18:00\";s:4:\"temp\";i:28;s:4:\"rain\";i:8;s:4:\"wind\";i:10;s:4:\"code\";i:0;}i:2;a:5:{s:4:\"time\";s:16:\"2026-12-07T21:00\";s:4:\"temp\";i:27;s:4:\"rain\";i:1;s:4:\"wind\";i:16;s:4:\"code\";i:51;}i:3;a:5:{s:4:\"time\";s:16:\"2026-12-08T00:00\";s:4:\"temp\";i:26;s:4:\"rain\";i:4;s:4:\"wind\";i:10;s:4:\"code\";i:0;}i:4;a:5:{s:4:\"time\";s:16:\"2026-12-08T03:00\";s:4:\"temp\";i:26;s:4:\"rain\";i:1;s:4:\"wind\";i:8;s:4:\"code\";i:45;}i:5;a:5:{s:4:\"time\";s:16:\"2026-12-08T06:00\";s:4:\"temp\";i:25;s:4:\"rain\";i:11;s:4:\"wind\";i:9;s:4:\"code\";i:51;}i:6;a:5:{s:4:\"time\";s:16:\"2026-12-08T09:00\";s:4:\"temp\";i:28;s:4:\"rain\";i:37;s:4:\"wind\";i:14;s:4:\"code\";i:51;}i:7;a:5:{s:4:\"time\";s:16:\"2026-12-08T12:00\";s:4:\"temp\";i:30;s:4:\"rain\";i:71;s:4:\"wind\";i:15;s:4:\"code\";i:51;}}s:5:\"daily\";a:7:{i:0;a:5:{s:4:\"date\";s:10:\"2026-12-07\";s:4:\"code\";i:51;s:3:\"max\";i:31;s:3:\"min\";i:25;s:4:\"rain\";i:62;}i:1;a:5:{s:4:\"date\";s:10:\"2026-12-08\";s:4:\"code\";i:51;s:3:\"max\";i:30;s:3:\"min\";i:25;s:4:\"rain\";i:71;}i:2;a:5:{s:4:\"date\";s:10:\"2026-12-09\";s:4:\"code\";i:53;s:3:\"max\";i:30;s:3:\"min\";i:25;s:4:\"rain\";i:86;}i:3;a:5:{s:4:\"date\";s:10:\"2026-12-10\";s:4:\"code\";i:51;s:3:\"max\";i:30;s:3:\"min\";i:25;s:4:\"rain\";i:88;}i:4;a:5:{s:4:\"date\";s:10:\"2026-12-11\";s:4:\"code\";i:51;s:3:\"max\";i:30;s:3:\"min\";i:25;s:4:\"rain\";i:60;}i:5;a:5:{s:4:\"date\";s:10:\"2026-12-12\";s:4:\"code\";i:51;s:3:\"max\";i:30;s:3:\"min\";i:25;s:4:\"rain\";i:58;}i:6;a:5:{s:4:\"date\";s:10:\"2026-12-13\";s:4:\"code\";i:51;s:3:\"max\";i:31;s:3:\"min\";i:25;s:4:\"rain\";i:45;}}s:6:\"source\";s:10:\"Open-Meteo\";s:5:\"label\";s:46:\"Automated forecast (hindi opisyal na advisory)\";}', 1796630850),
('migo-cache-xendit-reconcile:01a24ef2-5c51-760c-80bd-b958c559fc90', 'i:1;', 1796629985);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` bigint(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `complaints`
--

CREATE TABLE `complaints` (
  `id` char(36) NOT NULL,
  `report_type` varchar(20) NOT NULL DEFAULT 'complaint',
  `reporter_id` char(36) NOT NULL,
  `reporter_type` enum('rider','passenger') NOT NULL,
  `booking_id` char(36) DEFAULT NULL,
  `against_type` varchar(20) DEFAULT NULL,
  `against_id` char(36) DEFAULT NULL,
  `complaint_category` varchar(255) NOT NULL,
  `description` text NOT NULL,
  `occurred_at` timestamp NULL DEFAULT NULL,
  `incident_location` varchar(255) DEFAULT NULL,
  `complaint_status` enum('pending','under_investigation','resolved','rejected') NOT NULL DEFAULT 'pending',
  `assigned_to` char(36) DEFAULT NULL,
  `resolution_note` text DEFAULT NULL,
  `resolved_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `complaints`
--

INSERT INTO `complaints` (`id`, `report_type`, `reporter_id`, `reporter_type`, `booking_id`, `against_type`, `against_id`, `complaint_category`, `description`, `occurred_at`, `incident_location`, `complaint_status`, `assigned_to`, `resolution_note`, `resolved_at`, `created_at`, `updated_at`) VALUES
('01a21c42-b3ce-7bce-af16-8ccb3c0eae93', 'complaint', '01a21c42-a42b-7f1e-ba85-3ab4d7ac7135', 'passenger', 'bc8701b4-cc07-43d3-9cc6-3d40a32cb8c6', 'rider', '01a21c42-aeec-7953-937c-d2f167edd9f3', 'unsafe_driving', 'The rider drove very fast and overtook between trucks. I was scared the whole trip.', NULL, NULL, 'pending', NULL, NULL, NULL, '2026-11-25 21:07:43', '2026-11-25 21:07:43'),
('01a21c42-b3d3-7c41-970f-c95b262ecda9', 'complaint', '01a21c42-a4fd-794f-82a4-c7169b5216a5', 'passenger', 'df603c46-3e13-4f39-870f-cb4304ac4aad', 'rider', '01a21c42-afb2-739d-8141-e77657f6d967', 'overcharging', 'I was asked to pay more than the fare shown in the app.', NULL, NULL, 'under_investigation', '01a21c42-a2a3-7d12-8d6c-16f08c6bd308', NULL, NULL, '2026-11-24 01:07:43', '2026-11-24 01:07:43'),
('01a21c42-b3d4-7ac0-871d-ed793fa5d676', 'complaint', '01a21c42-a807-7cdd-8a04-143e88e2bf02', 'passenger', '874d43b0-930f-4f35-80a4-69e9f482bb78', 'rider', '01a21c42-b2bb-7f85-b23d-e3312612993c', 'harassment', 'The rider kept asking for my number and made inappropriate comments.', NULL, NULL, 'resolved', '01a21c42-a111-752f-8654-4819a05ac524', 'Complaint upheld. The rider is suspended for 7 days.', '2026-11-22 20:07:43', '2026-11-21 20:07:43', '2026-11-21 20:07:43'),
('01a21c42-b3d7-7316-8d1f-a775a2a860b5', 'complaint', '01a21c42-a683-7958-8a85-e9b230836fe4', 'passenger', '039a1690-b0a0-4d20-bc20-445c3fba95f8', 'rider', '01a21c42-b1f9-74b0-b419-731e42a827a0', 'rider_behavior', 'Rider was rude when I asked him to slow down.', NULL, NULL, 'resolved', '01a21c42-a2a3-7d12-8d6c-16f08c6bd308', 'Upheld as a minor complaint. Written warning sent to the rider.', '2026-11-23 00:07:43', '2026-11-22 00:07:43', '2026-11-22 00:07:43'),
('01a21c42-b3d8-78b4-9d77-fcfd1b9aa7f8', 'complaint', '01a21c42-b073-7072-884e-e6073f6de04d', 'rider', 'b5943846-27d3-4aa1-af22-fe06bacd22de', 'passenger', '01a21c42-a5c0-7a18-a1a0-9a36dc996e3a', 'no_show', 'The passenger was not at the pickup point and did not answer calls.', NULL, NULL, 'pending', NULL, NULL, NULL, '2026-11-25 00:07:43', '2026-11-25 00:07:43'),
('01a21c42-b3d9-7410-bed2-502c370fc120', 'complaint', '01a21c42-b1f9-74b0-b419-731e42a827a0', 'rider', '039a1690-b0a0-4d20-bc20-445c3fba95f8', 'passenger', '01a21c42-a683-7958-8a85-e9b230836fe4', 'rude_behavior', 'The passenger complained about the route.', NULL, NULL, 'rejected', '01a21c42-a2a3-7d12-8d6c-16f08c6bd308', 'Not enough evidence of rude behavior. No action taken.', '2026-11-21 22:07:43', '2026-11-20 22:07:43', '2026-11-20 22:07:43'),
('01a21c42-b3d9-7ee1-bed2-502c378b574e', 'support', '01a21c42-a42b-7f1e-ba85-3ab4d7ac7135', 'passenger', NULL, NULL, NULL, 'payment_help', 'How do I get a receipt for my last trip? I need it for work.', NULL, NULL, 'pending', NULL, NULL, NULL, '2026-11-25 23:07:43', '2026-11-25 23:07:43'),
('01a21c42-b3da-7a51-84f6-96a13b6d2a2e', 'support', '01a21c42-b073-7072-884e-e6073f6de04d', 'rider', NULL, NULL, NULL, 'app_problem', 'The map froze when I tried to start a trip.', NULL, NULL, 'resolved', '01a21c42-a2a3-7d12-8d6c-16f08c6bd308', 'Fixed in the latest update. Please reload the page.', '2026-11-22 19:07:43', '2026-11-21 19:07:43', '2026-11-21 19:07:43'),
('01a21c42-b3db-74fd-93cc-140fd0067621', 'incident', '01a21c42-a807-7cdd-8a04-143e88e2bf02', 'passenger', '874d43b0-930f-4f35-80a4-69e9f482bb78', 'rider', '01a21c42-b2bb-7f85-b23d-e3312612993c', 'accident', 'The motorcycle slipped on a wet road. We both fell but nobody was badly hurt.', '2026-11-19 01:07:43', 'Roxas Avenue near the overpass', 'under_investigation', '01a21c42-a2a3-7d12-8d6c-16f08c6bd308', NULL, NULL, '2026-11-27 01:07:43', '2026-11-28 04:49:54'),
('01a21c42-b3db-7fef-93cc-140fd0bfd5be', 'incident', '01a21c42-b135-783d-8764-d4fe643503a6', 'rider', '1042db3c-4d56-45bf-bace-00e0802c75b3', 'passenger', '01a21c42-a8c9-7168-b253-04a96993c49f', 'road_hazard', 'A large pothole near the market caused a near accident.', '2026-11-17 01:07:43', 'Bankerohan Public Market entrance', 'under_investigation', '01a21c42-a111-752f-8654-4819a05ac524', NULL, NULL, '2026-11-22 23:07:43', '2026-11-22 23:07:43'),
('01a22233-a900-7031-a663-b9a390236100', 'complaint', '01a21c42-a807-7cdd-8a04-143e88e2bf02', 'passenger', '01a221cb-ee84-7851-999a-02c882c52aa3', 'rider', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 'unsafe_driving', 'Unsafe driving and late', NULL, NULL, 'rejected', '01a21c42-a2a3-7d12-8d6c-16f08c6bd308', 'There is no solid evidence', '2026-11-28 04:51:22', '2026-11-28 04:49:00', '2026-11-28 04:51:22'),
('01a22a7a-37cd-754b-9409-66ffe14dd856', 'incident', '01a22a48-b554-7e1c-b3e1-5a4b3e29b212', 'passenger', '01a22a79-7c7a-7ab4-9f51-94e2468c919a', NULL, NULL, 'threat', 'SOS alert pressed by the passenger during an active trip. Open the SOS card on this page for the location and the saved emergency contact. Treat this as urgent: contact the passenger and the rider right away. If nobody can be reached, escalate to the proper emergency services.', '2026-11-29 19:23:02', 'Live location at the SOS: 10.24681, 123.72805', 'resolved', '01a21c42-a2a3-7d12-8d6c-16f08c6bd308', 'False Alarm', '2026-11-29 19:38:51', '2026-11-29 19:23:02', '2026-11-29 19:38:51'),
('01a22a89-07bb-74a3-a1dd-564d2540ef99', 'incident', '01a22a48-b554-7e1c-b3e1-5a4b3e29b212', 'passenger', '01a22a79-7c7a-7ab4-9f51-94e2468c919a', NULL, NULL, 'threat', 'SOS alert pressed by the passenger during an active trip. Open the SOS card on this page for the location and the saved emergency contact. Treat this as urgent: contact the passenger and the rider right away. If nobody can be reached, escalate to the proper emergency services.', '2026-11-29 19:39:13', 'Live location at the SOS: 10.30990, 123.89300', 'resolved', '01a21c42-a111-752f-8654-4819a05ac524', 'testing SOS', '2026-11-29 19:40:00', '2026-11-29 19:39:13', '2026-11-29 19:40:00'),
('01a22a9c-aa81-7441-9116-c1309227215b', 'incident', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 'rider', '01a22a79-7c7a-7ab4-9f51-94e2468c919a', NULL, NULL, 'threat', 'SOS alert pressed by the rider during an active trip. Open the SOS card on this page for the location. Treat this as urgent: contact the rider and the passenger right away. If nobody can be reached, escalate to the proper emergency services.', '2026-11-29 20:00:39', 'Live location at the SOS: 10.24681, 123.72805', 'resolved', '01a21c42-a2a3-7d12-8d6c-16f08c6bd308', 'Test SOS for rider', '2026-11-29 20:01:30', '2026-11-29 20:00:40', '2026-11-29 20:01:30'),
('01a22c0a-b69d-7e6e-a947-2324b6aedeb5', 'incident', '01a22a48-b554-7e1c-b3e1-5a4b3e29b212', 'passenger', '01a22c09-6c9a-7c83-8300-0639672e7100', NULL, NULL, 'threat', 'SOS alert pressed by the passenger during an active trip. Open the SOS card on this page for the location and the saved emergency contact. Treat this as urgent: contact the passenger and the rider right away. If nobody can be reached, escalate to the proper emergency services.', '2026-11-30 02:40:29', 'Live location at the SOS: 10.24681, 123.72805', 'pending', NULL, NULL, NULL, '2026-11-30 02:40:29', '2026-11-30 02:40:29'),
('01a22c10-79eb-79d2-a32f-8ed0ce56a14b', 'incident', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 'rider', '01a22c09-6c9a-7c83-8300-0639672e7100', NULL, NULL, 'threat', 'SOS alert pressed by the rider during an active trip. Open the SOS card on this page for the location. Treat this as urgent: contact the rider and the passenger right away. If nobody can be reached, escalate to the proper emergency services.', '2026-11-30 02:46:46', 'Live location at the SOS: 10.24681, 123.72805', 'resolved', '01a21c42-a2a3-7d12-8d6c-16f08c6bd308', 'SAFEEEE', '2026-11-30 02:50:10', '2026-11-30 02:46:47', '2026-11-30 02:50:10'),
('01a23060-d5e4-7e49-a9fe-6c7f3f0cc06f', 'incident', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 'rider', '01a23060-8ee2-72e9-937d-874228fd3c8d', NULL, NULL, 'threat', 'SOS alert pressed by the rider during an active trip. Open the SOS card on this page for the location. Treat this as urgent: contact the rider and the passenger right away. If nobody can be reached, escalate to the proper emergency services.', '2026-11-30 22:53:02', 'Live location at the SOS: 10.20440, 123.75484', 'rejected', '01a21c42-a111-752f-8654-4819a05ac524', 'no reason', '2026-11-30 22:54:07', '2026-11-30 22:53:02', '2026-11-30 22:54:07'),
('01a24f58-6545-7d37-8dd9-872a8a0acafd', 'incident', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 'rider', '01a24f56-0a14-7b53-a0e6-9078537dac2d', NULL, NULL, 'threat', 'SOS alert pressed by the rider during an active trip. Open the SOS card on this page for the location. Treat this as urgent: contact the rider and the passenger right away. If nobody can be reached, escalate to the proper emergency services.', '2026-12-06 23:12:02', 'Live location at the SOS: 10.20440, 123.75484', 'under_investigation', '01a21c42-a2a3-7d12-8d6c-16f08c6bd308', NULL, NULL, '2026-12-06 23:12:02', '2026-12-06 23:13:47');

-- --------------------------------------------------------

--
-- Table structure for table `complaint_penalties`
--

CREATE TABLE `complaint_penalties` (
  `id` char(36) NOT NULL,
  `complaint_id` varchar(36) NOT NULL,
  `subject_type` varchar(20) NOT NULL,
  `subject_id` varchar(36) NOT NULL,
  `severity` varchar(20) NOT NULL,
  `points` tinyint(3) UNSIGNED NOT NULL,
  `action` varchar(30) NOT NULL,
  `suspension_ends_at` timestamp NULL DEFAULT NULL,
  `suspension_lifted_at` timestamp NULL DEFAULT NULL,
  `suspension_reason` varchar(255) DEFAULT NULL,
  `expires_at` timestamp NOT NULL,
  `decided_by` varchar(36) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `complaint_penalties`
--

INSERT INTO `complaint_penalties` (`id`, `complaint_id`, `subject_type`, `subject_id`, `severity`, `points`, `action`, `suspension_ends_at`, `suspension_lifted_at`, `suspension_reason`, `expires_at`, `decided_by`, `created_at`) VALUES
('8360da71-b039-4359-9e8e-85a261f46365', '01a21c42-b3d4-7ac0-871d-ed793fa5d676', 'rider', '01a21c42-b2bb-7f85-b23d-e3312612993c', 'serious', 3, 'suspend_7', '2026-11-30 01:07:43', '2026-11-30 01:10:01', 'Suspended for 7 days after an upheld complaint.', '2027-02-20 20:07:43', '01a21c42-a111-752f-8654-4819a05ac524', '2026-11-22 20:07:43'),
('ee99bcb2-a1df-42c7-8d2d-cb5ed90dfcd2', '01a21c42-b3d7-7316-8d1f-a775a2a860b5', 'rider', '01a21c42-b1f9-74b0-b419-731e42a827a0', 'minor', 1, 'warning', NULL, NULL, NULL, '2027-02-21 00:07:43', '01a21c42-a111-752f-8654-4819a05ac524', '2026-11-23 00:07:43');

-- --------------------------------------------------------

--
-- Table structure for table `dispatch_settings`
--

CREATE TABLE `dispatch_settings` (
  `key` varchar(60) NOT NULL,
  `value` varchar(255) NOT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `updated_by` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `dispatch_settings`
--

INSERT INTO `dispatch_settings` (`key`, `value`, `updated_at`, `updated_by`) VALUES
('approaching_radius_meters', '500', '2026-11-29 22:37:59', 1),
('arrival_radius_meters', '300', '2026-11-27 01:07:37', NULL),
('auto_offline_seconds', '300', '2026-11-29 22:37:59', 1),
('expansion_interval_seconds', '20', '2026-11-27 01:07:37', NULL),
('fare_base_km', '1', '2026-11-27 01:07:37', NULL),
('fare_base_php', '20', '2026-11-27 01:07:37', NULL),
('fare_cars_base_km', '1', '2026-11-27 01:07:37', NULL),
('fare_cars_base_php', '50', '2026-11-27 01:07:37', NULL),
('fare_cars_minimum_php', '50', '2026-11-27 01:07:37', NULL),
('fare_cars_per_km_php', '15', '2026-11-27 01:07:37', NULL),
('fare_dala_base_km', '1', '2026-11-27 01:07:37', NULL),
('fare_dala_base_php', '30', '2026-11-27 01:07:37', NULL),
('fare_dala_minimum_php', '30', '2026-11-27 01:07:37', NULL),
('fare_dala_per_km_php', '12', '2026-11-27 01:07:37', NULL),
('fare_minimum_php', '20', '2026-11-27 01:07:37', NULL),
('fare_per_km_php', '10', '2026-11-27 01:07:37', NULL),
('initial_dispatch_all', '1', '2026-11-27 01:07:37', NULL),
('location_freshness_seconds', '60', '2026-11-27 01:07:37', NULL),
('max_search_duration_seconds', '180', '2026-11-27 01:07:37', NULL),
('migocars_max_passengers', '6', '2026-11-29 22:37:59', 1),
('migomoto_max_passengers', '1', '2026-11-27 01:07:37', NULL),
('nearby_radius_km', '3', '2026-11-29 22:37:59', 1),
('offer_expiration_seconds', '20', '2026-11-27 01:07:37', NULL),
('orientation_daily_limit', '30', '2026-11-29 22:37:59', 1),
('search_radii_km', '1,2,3,5,8', '2026-11-27 01:07:37', NULL),
('trial_daily_limit', '3', '2026-11-29 22:37:59', 1),
('trial_hours', '48', '2026-12-03 22:23:55', 1);

-- --------------------------------------------------------

--
-- Table structure for table `email_login_otps`
--

CREATE TABLE `email_login_otps` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(255) NOT NULL,
  `code_hash` varchar(64) NOT NULL,
  `expires_at` timestamp NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `consumed_at` timestamp NULL DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `email_login_otps`
--

INSERT INTO `email_login_otps` (`id`, `email`, `code_hash`, `expires_at`, `attempts`, `consumed_at`, `ip_address`, `created_at`, `updated_at`) VALUES
(1, 'sedemodiodana+c1@gmail.com', 'fb311a2e2cc40ea1334188346be4531970df88cf25bef8f077f3e5f785d7af09', '2026-11-27 01:29:45', 1, '2026-11-27 01:20:33', '127.0.0.1', '2026-11-27 01:19:45', '2026-11-27 01:20:33'),
(2, 'junjieadlawan015@gmail.com', '4dad192177d44e24ea06406f707e55d0e00d6e89314e60fd06caff2a74b25725', '2026-11-27 01:31:21', 0, NULL, '127.0.0.1', '2026-11-27 01:21:21', '2026-11-27 01:21:21'),
(3, 'junjieadlawan015+b1@gmail.com', 'd488ea4c2105fbe1397b1abda28510df788f73b27c42c38e0e1b7d1ab1c8a57d', '2026-11-27 01:31:29', 2, '2026-11-27 01:21:53', '127.0.0.1', '2026-11-27 01:21:29', '2026-11-27 01:21:53'),
(4, 'sedemodiodana+c2@gmail.com', 'fb6344685d59f87e74850a495d9adbfc1657378b478ab6d95b6f0e11b15cd194', '2026-11-30 22:43:21', 1, '2026-11-30 22:33:43', '127.0.0.1', '2026-11-30 22:33:21', '2026-11-30 22:33:43'),
(5, 'danasedemo@gmail.com', '5e8c83d081c99d5a246fd2fef35da2f8ace26279ef48b40e76d1bd3cebf64d18', '2026-12-03 22:34:17', 1, '2026-12-03 22:24:44', '127.0.0.1', '2026-12-03 22:24:17', '2026-12-03 22:24:44'),
(6, 'junjieadlawan015+67@gmail.com', 'f3ac1aaf699069fdc9b34a1d8ceb334e65190cb2d770f1cabc9b4cb884fb2822', '2026-12-06 21:17:48', 1, '2026-12-06 21:08:27', '192.168.110.240', '2026-12-06 21:07:48', '2026-12-06 21:08:27'),
(7, 'junjieadlawan015+67@gmail.com', 'c63554063574e48aeba61ad0f809edc45ee2badc511d6571818c7a9aa025d909', '2026-12-06 21:25:32', 1, '2026-12-06 21:16:04', '119.93.234.129', '2026-12-06 21:15:32', '2026-12-06 21:16:04');

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` varchar(255) NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` smallint(5) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `login_otps`
--

CREATE TABLE `login_otps` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `phone` varchar(20) NOT NULL,
  `code_hash` varchar(64) NOT NULL,
  `expires_at` timestamp NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL DEFAULT 0,
  `consumed_at` timestamp NULL DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2024_01_01_000000_create_passkeys_table', 1),
(5, '2026_01_27_000001_create_teams_table', 1),
(6, '2026_11_18_000000_create_admin_profiles_table', 1),
(7, '2026_11_19_000000_create_admin_operations_tables', 1),
(8, '2026_11_24_000000_create_complaint_penalties_table', 1),
(9, '2026_11_24_000001_create_rider_accreditation_tables', 1),
(10, '2026_11_27_000000_create_dispatch_tables', 1),
(11, '2026_11_28_000000_create_trip_tables', 1),
(12, '2026_11_30_000000_create_subscription_tables', 1),
(13, '2026_11_30_000001_create_login_otps_table', 1),
(14, '2026_11_30_000002_create_email_login_otps_table', 1),
(15, '2026_12_01_000000_create_trip_shares_table', 2),
(16, '2026_12_02_000000_create_trip_messages_table', 3),
(18, '2026_12_03_000000_create_sos_alerts_table', 4),
(19, '2026_12_04_000000_create_ulanalert_tables', 5);

-- --------------------------------------------------------

--
-- Table structure for table `motorcycle_inspections`
--

CREATE TABLE `motorcycle_inspections` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `rider_id` char(36) NOT NULL,
  `reinspection_of_id` bigint(20) UNSIGNED DEFAULT NULL,
  `status` varchar(20) NOT NULL,
  `make` varchar(60) NOT NULL,
  `model` varchar(60) NOT NULL,
  `plate_number` varchar(30) NOT NULL,
  `registration_number` varchar(60) NOT NULL,
  `registration_expiry` date NOT NULL,
  `condition` varchar(20) NOT NULL,
  `safety_equipment` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`safety_equipment`)),
  `roadworthy` tinyint(1) NOT NULL,
  `inspected_at` timestamp NOT NULL,
  `inspector_id` char(36) DEFAULT NULL,
  `findings` text DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `motorcycle_inspections`
--

INSERT INTO `motorcycle_inspections` (`id`, `rider_id`, `reinspection_of_id`, `status`, `make`, `model`, `plate_number`, `registration_number`, `registration_expiry`, `condition`, `safety_equipment`, `roadworthy`, `inspected_at`, `inspector_id`, `findings`, `remarks`, `created_at`, `updated_at`) VALUES
(1, '01a21c42-ae26-7424-aa31-fc16d49b9bcd', NULL, 'failed', 'Honda', 'TMX 155', 'ABC 1005', 'MV-933281', '2027-11-27', 'fair', '{\"rider_helmet\":true,\"passenger_helmet\":false,\"side_mirrors\":true,\"headlight\":true,\"tail_and_brake_lights\":true,\"horn\":true,\"turn_signals\":true}', 0, '2026-11-11 01:07:41', '01a21c42-a111-752f-8654-4819a05ac524', 'No passenger helmet. Please bring one and ask for a re-inspection.', NULL, '2026-11-11 01:07:41', '2026-11-11 01:07:41'),
(2, '01a21c42-aeec-7953-937c-d2f167edd9f3', NULL, 'passed', 'Honda', 'TMX 155', 'ABC 1006', 'MV-859743', '2027-11-27', 'good', '{\"rider_helmet\":true,\"passenger_helmet\":true,\"side_mirrors\":true,\"headlight\":true,\"tail_and_brake_lights\":true,\"horn\":true,\"turn_signals\":true}', 1, '2026-11-11 01:07:41', '01a21c42-a111-752f-8654-4819a05ac524', NULL, NULL, '2026-11-11 01:07:41', '2026-11-11 01:07:41'),
(3, '01a21c42-afb2-739d-8141-e77657f6d967', NULL, 'passed', 'Honda', 'TMX 155', 'ABC 1007', 'MV-470466', '2027-11-27', 'good', '{\"rider_helmet\":true,\"passenger_helmet\":true,\"side_mirrors\":true,\"headlight\":true,\"tail_and_brake_lights\":true,\"horn\":true,\"turn_signals\":true}', 1, '2026-11-11 01:07:42', '01a21c42-a111-752f-8654-4819a05ac524', NULL, NULL, '2026-11-11 01:07:42', '2026-11-11 01:07:42'),
(4, '01a21c42-b073-7072-884e-e6073f6de04d', NULL, 'passed', 'Honda', 'TMX 155', 'ABC 1008', 'MV-862353', '2027-11-27', 'good', '{\"rider_helmet\":true,\"passenger_helmet\":true,\"side_mirrors\":true,\"headlight\":true,\"tail_and_brake_lights\":true,\"horn\":true,\"turn_signals\":true}', 1, '2026-11-11 01:07:42', '01a21c42-a111-752f-8654-4819a05ac524', NULL, NULL, '2026-11-11 01:07:42', '2026-11-11 01:07:42'),
(5, '01a21c42-b135-783d-8764-d4fe643503a6', NULL, 'passed', 'Honda', 'TMX 155', 'ABC 1009', 'MV-310726', '2027-11-27', 'good', '{\"rider_helmet\":true,\"passenger_helmet\":true,\"side_mirrors\":true,\"headlight\":true,\"tail_and_brake_lights\":true,\"horn\":true,\"turn_signals\":true}', 1, '2026-11-11 01:07:42', '01a21c42-a111-752f-8654-4819a05ac524', NULL, NULL, '2026-11-11 01:07:42', '2026-11-11 01:07:42'),
(6, '01a21c42-b1f9-74b0-b419-731e42a827a0', NULL, 'passed', 'Honda', 'TMX 155', 'ABC 1010', 'MV-714187', '2027-11-27', 'good', '{\"rider_helmet\":true,\"passenger_helmet\":true,\"side_mirrors\":true,\"headlight\":true,\"tail_and_brake_lights\":true,\"horn\":true,\"turn_signals\":true}', 1, '2026-11-11 01:07:42', '01a21c42-a111-752f-8654-4819a05ac524', NULL, NULL, '2026-11-11 01:07:42', '2026-11-11 01:07:42'),
(7, '01a21c42-b2bb-7f85-b23d-e3312612993c', NULL, 'passed', 'Honda', 'TMX 155', 'ABC 1011', 'MV-208153', '2027-11-27', 'good', '{\"rider_helmet\":true,\"passenger_helmet\":true,\"side_mirrors\":true,\"headlight\":true,\"tail_and_brake_lights\":true,\"horn\":true,\"turn_signals\":true}', 1, '2026-11-11 01:07:42', '01a21c42-a111-752f-8654-4819a05ac524', NULL, NULL, '2026-11-11 01:07:42', '2026-11-11 01:07:42'),
(8, '01a21c51-ecd0-7d1e-9c27-406a11550c4b', NULL, 'passed', 'Honda', 'Click', 'ABC 1234', 'REG 123 456', '2030-11-27', 'good', '{\"rider_helmet\":true,\"passenger_helmet\":true,\"side_mirrors\":true,\"headlight\":true,\"tail_and_brake_lights\":true,\"horn\":true,\"turn_signals\":true}', 1, '2026-11-27 01:26:10', '01a21c42-a111-752f-8654-4819a05ac524', NULL, NULL, '2026-11-27 01:26:10', '2026-11-27 01:26:10'),
(9, '01a23fbd-2384-72f1-85ea-b33999e29def', NULL, 'passed', 'bear', 'brand', 'LMN 123', '1238667', '2030-12-19', 'good', '{\"rider_helmet\":true,\"passenger_helmet\":true,\"side_mirrors\":true,\"headlight\":true,\"tail_and_brake_lights\":true,\"horn\":true,\"turn_signals\":true}', 1, '2026-12-03 22:51:22', '01a21c42-a111-752f-8654-4819a05ac524', NULL, NULL, '2026-12-03 22:51:22', '2026-12-03 22:51:22'),
(10, '01a24ef2-5c51-760c-80bd-b958c559fc90', NULL, 'passed', 'honda', 'V. 2.0', 'CAD3309', '123456', '2030-12-17', 'good', '{\"rider_helmet\":true,\"passenger_helmet\":true,\"side_mirrors\":true,\"headlight\":true,\"tail_and_brake_lights\":true,\"horn\":true,\"turn_signals\":true}', 1, '2026-12-06 23:49:32', '01a21c42-a1dd-7dba-9bb3-e37ae0d60112', NULL, NULL, '2026-12-06 23:49:32', '2026-12-06 23:49:32');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` char(36) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `booking_id` char(36) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `notification_type` varchar(50) NOT NULL,
  `event` varchar(40) DEFAULT NULL,
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`data`)),
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `booking_id`, `title`, `message`, `notification_type`, `event`, `data`, `is_read`, `created_at`) VALUES
('021120a3-d3a1-4381-857b-9f93cf896a70', 28, '01a221cb-ee84-7851-999a-02c882c52aa3', 'Trip updated', 'Booking BK-261128-UR4XV is now completed.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"completed\"}', 0, '2026-11-28 04:42:51'),
('023486a7-cc13-440b-ad34-0b38521fc1c0', 29, '01a23a0f-8ad2-7618-a411-9010f0c7ce98', 'Trip completed', 'Fare ₱81.00. Please rate your rider.', 'dispatch', 'passenger.trip_completed', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"completed\"}', 0, '2026-12-02 20:22:13'),
('026ceff4-19ac-4478-8ad4-317f16e71c74', 33, '01a24f0c-0e95-74a3-a834-50a9fac7315a', 'Ride requested', 'Your request BK-261207-4QEVM has been sent.', 'dispatch', 'passenger.booking_request_submitted', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-06 21:48:40'),
('02b52473-94bd-4104-8fae-2ea2b07f1f17', 34, NULL, 'Document verification: Verified', 'Your original documents were verified at the Migo office.', 'rider_documents_verified', NULL, NULL, 0, '2026-12-03 22:50:33'),
('0346768f-b624-419c-90fd-cf455bd1c55b', NULL, '01a221cb-3d15-72fd-be71-1b81666073c5', 'New ride booking', 'BK-261128-BLIFC: Lutac, Cebu, Central Visayas, 6037, Philippines to South Poblacion, Na-alad, Naga, Cebu, Central Visayas, 6037, Philippines.', 'dispatch', 'admin.new_ride_booking', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 1, '2026-11-28 02:54:57'),
('037420dc-07b5-4e55-b4d0-42f8ebda1ec0', NULL, '01a23060-8ee2-72e9-937d-874228fd3c8d', 'Booking assigned', 'BK-261201-7PVVQ was accepted by Junjie Adlawan.', 'dispatch', 'admin.booking_assigned', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 1, '2026-11-30 22:52:57'),
('039f4a29-cfe2-49c5-9dbd-35cf5b8db470', 29, '01a22b38-bcfe-7c5e-a100-3d35e7b3f6c8', 'Ride requested', 'Your request BK-261130-49JA8 has been sent.', 'dispatch', 'passenger.booking_request_submitted', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-11-29 22:51:08'),
('0562c24c-214d-4a9c-ae5d-219a26a9d363', NULL, NULL, 'SOS ALERT: passenger needs help', 'Diodana Sedemo pressed SOS on trip BK-261130-7PGW4 (rider Junjie Adlawan, plate ABC 1234). Open it now.', 'incident_filed', NULL, '{\"url\":\"\\/admin\\/complaints\\/01a22a7a-37cd-754b-9409-66ffe14dd856\"}', 1, '2026-11-29 19:23:02'),
('05d032b2-4c8a-4ff3-83e1-fae3cd8d34b1', 29, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', 'Finding nearby riders...', 'Please wait while we connect you with an available rider.', 'dispatch', 'passenger.searching_for_rider', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-02 20:50:48'),
('060fe6cc-eff1-41a3-ac9e-802bdfa9baea', NULL, '01a23a26-9caf-77eb-afbc-d5891552b69d', 'Booking cancelled', 'BK-261203-15F32 was cancelled: cancelled by the passenger', 'dispatch', 'admin.booking_cancelled', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"cancelled_by_passenger\"}', 1, '2026-12-02 20:29:50'),
('063dc7d6-a9a6-4017-9be3-fa776afce9ea', 28, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', 'NEW RIDE REQUEST!', 'Pickup 0 m away (about 1 min). Trip 7.24 km. Fare ₱82.40. Lutac, Cebu, Central Visayas, 6037, Philippines to Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines', 'dispatch', 'rider.new_ride_request', '{\"offer_id\":35,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"searching_for_rider\"}', 0, '2026-12-02 20:54:00'),
('06a50616-acbb-4486-a6cf-4dcc9bb876ed', 28, NULL, 'Incident report under investigation', 'Your incident report is now being investigated by our support team.', 'complaint_investigation_started', NULL, NULL, 0, '2026-11-30 02:49:31'),
('0702527c-aa8b-4269-bf39-1ef8db5e05b3', NULL, NULL, 'New incident report (safety)', 'Liza Garcia sent a incident report.', 'incident_filed', NULL, '{\"url\":\"\\/admin\\/complaints\\/01a21c42-b3db-74fd-93cc-140fd0067621\"}', 1, '2026-11-27 01:07:43'),
('070c6d77-22c6-420e-9566-24500ad7769e', 24, NULL, 'Account reactivated', 'Your rider account has been reactivated.', 'rider_reactivated', NULL, NULL, 0, '2026-11-30 01:10:01'),
('0710bf05-2158-4a0e-b14d-d162cf148536', 29, '01a24f3a-ad47-773f-acf8-c3cdf9e893fc', 'Trip completed', 'Fare ₱44.70. Please rate your rider.', 'dispatch', 'passenger.trip_completed', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"completed\"}', 0, '2026-12-06 22:42:16'),
('07152037-61ef-4019-b163-6a15c3f31a57', 29, '01a23a2f-35c7-733f-bd16-c3dc6feb6bc6', 'No rider found', 'Sorry, we couldn\'t find an available rider nearby. Please try again.', 'dispatch', 'passenger.no_rider_found', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"no_rider_found\"}', 0, '2026-12-02 20:38:06'),
('09649022-5690-4473-8b7f-222b99216866', 29, '01a22a79-7c7a-7ab4-9f51-94e2468c919a', 'Trip completed', 'Fare ₱82.70. Please rate your rider.', 'dispatch', 'passenger.trip_completed', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"completed\"}', 0, '2026-11-29 20:02:16'),
('096e2d9c-ea4a-4c22-a3da-00933c6fac10', 32, '01a23539-426a-7083-81e2-471328e00043', 'Trip started', 'Your trip to Cebu I.T. Park, Kasambagan, Cebu City, Central Visayas, 6000, Philippines has started.', 'dispatch', 'passenger.trip_started', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"in_progress\"}', 0, '2026-12-01 21:36:48'),
('09fec51e-5dae-40d8-85d1-356b91965feb', 10, '01a221cb-ee84-7851-999a-02c882c52aa3', 'Ride requested', 'Your request BK-261128-UR4XV has been sent.', 'dispatch', 'passenger.booking_request_submitted', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-11-28 02:55:42'),
('0a52db44-ec5c-4939-a157-9598f0c70220', NULL, NULL, 'New complaint', 'Liza Garcia sent a complaint: Unsafe driving.', 'complaint_filed', NULL, '{\"url\":\"\\/admin\\/complaints\\/01a22233-a900-7031-a663-b9a390236100\"}', 1, '2026-11-28 04:49:00'),
('0a7daa2b-a8a2-41e3-bb5c-2588d9ec6b0a', 28, NULL, 'You are accredited', 'Congratulations! You are now an accredited Migo rider and can accept bookings.', 'rider_accreditation_granted', NULL, NULL, 0, '2026-11-27 01:26:13'),
('0a889a7b-6f64-4706-960e-e915b281d8c2', 29, '01a22b38-bcfe-7c5e-a100-3d35e7b3f6c8', 'Your rider is nearby', 'Junjie Adlawan is almost at your pickup point.', 'dispatch', 'passenger.rider_approaching', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-11-29 22:51:16'),
('0be198bf-d6c0-4401-9362-bd4324efac6b', 28, NULL, 'Incident report under investigation', 'Your incident report is now being investigated by our support team.', 'complaint_investigation_started', NULL, NULL, 0, '2026-12-06 23:13:47'),
('0ebfcf7c-d809-499e-8872-7b1a44c9b022', 33, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 'Trip started', 'Your trip to Upper Mohon, Lawaan I, Talisay, Cebu, Central Visayas, 6045, Philippines has started.', 'dispatch', 'passenger.trip_started', '{\"offer_id\":null,\"rider_id\":\"01a23fbd-2384-72f1-85ea-b33999e29def\",\"status\":\"in_progress\"}', 0, '2026-12-06 17:36:11'),
('0ecee662-6ebf-4a22-81df-17d62bbae987', 29, '01a23a2f-35c7-733f-bd16-c3dc6feb6bc6', 'Finding nearby riders...', 'Please wait while we connect you with an available rider.', 'dispatch', 'passenger.searching_for_rider', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-02 20:35:02'),
('0ed11b01-d78d-46e1-91d3-7c6d969af5f3', 29, '01a22c09-6c9a-7c83-8300-0639672e7100', 'Ride requested', 'Your request BK-261130-OHUBB has been sent.', 'dispatch', 'passenger.booking_request_submitted', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-11-30 02:39:04'),
('10825fec-c675-46c2-ba67-56afcd9877ea', 35, NULL, 'Subscription activated', 'Your MIGO subscription has been activated successfully. You can now receive unlimited eligible passenger bookings until December 14, 2026 3:52 PM.', 'subscription_activated', NULL, NULL, 0, '2026-12-06 23:52:58'),
('11314581-988e-428b-b20a-78f78ad3e947', NULL, NULL, 'New complaint', 'Tonyo Offline sent a complaint.', 'complaint_filed', NULL, '{\"url\":\"\\/admin\\/complaints\\/01a21c42-b3d9-7410-bed2-502c370fc120\"}', 1, '2026-11-20 22:07:43'),
('11363c18-9b9a-4698-8c21-9551ccb7513a', 10, NULL, 'Complaint rejected', 'Your complaint was not accepted. Reason: There is no solid evidence', 'complaint_rejected', NULL, NULL, 0, '2026-11-28 04:51:22'),
('1302b0c1-68b0-4aa7-9b5a-5794d90fc245', 29, '01a23fd4-b174-7a08-9956-f003f573efc9', 'Ride requested', 'Your request BK-261204-NVNI0 has been sent.', 'dispatch', 'passenger.booking_request_submitted', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-03 22:53:53'),
('1355a133-0039-4a94-986a-908c3471c38e', 29, '01a22b38-bcfe-7c5e-a100-3d35e7b3f6c8', 'Trip completed', 'Fare ₱185.00. Please rate your rider.', 'dispatch', 'passenger.trip_completed', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"completed\"}', 0, '2026-11-29 22:52:37'),
('14464e75-e7dc-40da-a5c2-c365d4053b40', NULL, '01a24f3a-ad47-773f-acf8-c3cdf9e893fc', 'New ride booking', 'BK-261207-FZNEK: Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines to Natalio Bacalso Avenue, North Poblacion, Tuyan, Naga, Cebu, Central Visayas, 6037, Philippines.', 'dispatch', 'admin.new_ride_booking', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-06 22:39:35'),
('14df807a-1200-4a5f-8e84-8cbf73253645', 34, NULL, 'Subscription activated', 'Your MIGO subscription has been activated successfully. You can now receive unlimited eligible passenger bookings until June 4, 2027 2:59 PM.', 'subscription_activated', NULL, NULL, 0, '2026-12-03 22:59:18'),
('156d1a8f-9cd5-4650-bae5-1fdb3b61c76e', 29, NULL, 'Incident report resolved', 'We reviewed your incident report and recorded the outcome. Resolution: False Alarm', 'complaint_resolved', NULL, NULL, 0, '2026-11-29 19:38:51'),
('1584666f-1918-40af-84b5-ab8d1b6ea25a', 29, '01a22a79-7c7a-7ab4-9f51-94e2468c919a', 'Ride requested', 'Your request BK-261130-7PGW4 has been sent.', 'dispatch', 'passenger.booking_request_submitted', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-11-29 19:22:14'),
('158b2c8d-f83f-41a8-86d1-126935001c1f', 28, '01a24f56-0a14-7b53-a0e6-9078537dac2d', 'Trip updated', 'Booking BK-261207-6HCML is now rider arrived.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_arrived\"}', 0, '2026-12-06 23:14:53'),
('15db3484-bba9-48a6-a0f7-9b24d928006d', 28, '01a22b38-bcfe-7c5e-a100-3d35e7b3f6c8', 'Trip updated', 'Booking BK-261130-49JA8 is now completed.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"completed\"}', 0, '2026-11-29 22:52:37'),
('16151b15-9066-4c6f-a224-fe594ee77e7f', NULL, '01a22c08-1968-7220-a74a-259e32e4b473', 'Booking cancelled', 'BK-261130-2G2A1 was cancelled: cancelled by the passenger', 'dispatch', 'admin.booking_cancelled', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"cancelled_by_passenger\"}', 1, '2026-11-30 02:38:11'),
('161c75ae-ae20-4da7-9cfe-3c74b1e34059', 28, '01a23a0e-23be-7697-b87f-b1fee19d6162', 'NEW RIDE REQUEST!', 'Pickup 0 m away (about 1 min). Trip 7.19 km. Fare ₱81.90. Lutac, Cebu, Central Visayas, 6037, Philippines to Cebu South Road, South Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines', 'dispatch', 'rider.new_ride_request', '{\"offer_id\":29,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"searching_for_rider\"}', 0, '2026-12-02 19:58:54'),
('174821a0-fd7e-4780-a885-d9f93cc99697', NULL, '01a22b38-bcfe-7c5e-a100-3d35e7b3f6c8', 'Booking assigned', 'BK-261130-49JA8 was accepted by Junjie Adlawan.', 'dispatch', 'admin.booking_assigned', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 1, '2026-11-29 22:51:14'),
('175cd3e5-4166-448b-9a67-fb5c12bb3720', 28, NULL, 'Subscription activated', 'Your MIGO subscription has been activated successfully. You can now receive unlimited eligible passenger bookings until February 27, 2027 5:27 PM.', 'subscription_activated', NULL, NULL, 0, '2026-11-27 01:27:03'),
('17640839-0aae-4ddf-8c56-c7f7bb4cb7a8', 32, '01a234a6-6599-7876-abfd-7de42e5beb95', 'UlanAlert: Posibleng matagalan', 'Malakas ang ulan o may weather advisory. Maaaring mas matagal ang biyahe. Posibleng madagdagan ng mga 6 minuto ang biyahe (trip BK-261202-JHOV5).', 'weather_alert', 'weather_eta', '{\"level\":\"warning\",\"extra_minutes\":6,\"reasons\":[\"May ulan o posibleng ulan sa susunod na oras.\",\"PAGASA: HEAVY RAIN\"]}', 0, '2026-12-01 19:00:01'),
('1a6f0c6e-7a12-4e41-8f4f-84ea48a7d4fc', 34, '01a23fd7-a4f4-763d-b3e1-c66b41ef76c3', 'Trip updated', 'Booking BK-261204-KCMBP is now rider arrived.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a23fbd-2384-72f1-85ea-b33999e29def\",\"status\":\"rider_arrived\"}', 0, '2026-12-03 22:58:02'),
('1a9851df-ce03-4903-869b-5c2d0ce56f6d', 29, '01a23a0f-8ad2-7618-a411-9010f0c7ce98', 'Rider Found!', 'Junjie Adlawan (ABC 1234) accepted your ride and is on the way.', 'dispatch', 'passenger.rider_found', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-12-02 20:00:39'),
('1c28c5d8-b3ff-4235-b855-93f91886394b', 11, '2466ec72-358a-4dcf-b199-0fbfa2378b16', 'MigoWeather Alert: Posibleng matagalan', 'Malakas ang ulan o may weather advisory. Maaaring mas matagal ang biyahe. Posibleng madagdagan ng mga 6 minuto ang biyahe (trip BK-261127-XB5LM).', 'weather_alert', 'weather_eta', '{\"level\":\"warning\",\"extra_minutes\":6,\"reasons\":[\"May ulan o posibleng ulan sa susunod na oras.\",\"PAGASA: HEAVY RAIN\"]}', 0, '2026-12-02 19:55:02'),
('1c295359-fc6f-48d7-81be-ba62be0c3c3f', 31, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 'Finding nearby riders...', 'Please wait while we connect you with an available rider.', 'dispatch', 'passenger.searching_for_rider', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-01 18:45:17'),
('1c6007c6-c9ee-4fad-bfb6-e7215204d0aa', 34, NULL, 'Free trial ended', 'Your MIGO free trial has ended. Choose a subscription plan to continue receiving bookings.', 'subscription_trial_expired', NULL, NULL, 0, '2026-12-06 17:10:01'),
('1c66cc24-d5af-4237-9998-85f2ea41e8aa', NULL, NULL, 'New incident report (safety)', 'Nelson Cars sent a incident report.', 'incident_filed', NULL, '{\"url\":\"\\/admin\\/complaints\\/01a21c42-b3db-7fef-93cc-140fd0bfd5be\"}', 1, '2026-11-22 23:07:43'),
('1c7f4a94-dd7d-4c7a-a445-03b7b7f1d660', NULL, NULL, 'SOS ALERT: rider needs help', 'Rider Junjie Adlawan (plate ABC 1234) pressed SOS on trip BK-261130-OHUBB with passenger Diodana Sedemo. Open it now.', 'incident_filed', NULL, '{\"url\":\"\\/admin\\/complaints\\/01a22c10-79eb-79d2-a32f-8ed0ce56a14b\"}', 1, '2026-11-30 02:46:47'),
('1c8c1016-58f3-48b5-82bd-8292aff40bda', 29, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', 'Trip completed', 'Fare ₱82.40. Please rate your rider.', 'dispatch', 'passenger.trip_completed', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"completed\"}', 0, '2026-12-02 21:00:36'),
('1ddf5035-32e1-40bb-ad94-86898b448869', NULL, NULL, 'Subscription payment received', 'Junjie Adlawan paid ₱599.00 for the Basic plan.', 'subscription_payment_received', NULL, '{\"url\":\"\\/admin\\/subscriptions?tab=payments\"}', 1, '2026-11-27 01:27:03'),
('1e96d7cc-269e-4f07-8c09-d94f05407cb4', 34, '01a23fd7-a4f4-763d-b3e1-c66b41ef76c3', 'NEW RIDE REQUEST!', 'Pickup 0 m away (about 1 min). Trip 22.39 km. Fare ₱370.85. Lutac, Cebu, Central Visayas, 6037, Philippines to SM Seaside, SRP Shared Pedestrian Bike Lane, SM Seaside City Cebu, Duljo Fatima, Cebu City, Central Visayas, 6000, Philippines', 'dispatch', 'rider.new_ride_request', '{\"offer_id\":36,\"rider_id\":\"01a23fbd-2384-72f1-85ea-b33999e29def\",\"status\":\"searching_for_rider\"}', 0, '2026-12-03 22:57:13'),
('1efb414b-35a0-4f16-b8f1-54f6999511aa', 32, '01a23539-426a-7083-81e2-471328e00043', 'Your rider has arrived', 'Your rider has arrived at your pickup location.', 'dispatch', 'passenger.rider_arrived', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_arrived\"}', 0, '2026-12-01 21:36:39'),
('1fd2b288-cc0a-41f5-9c05-a05f1574b80c', 29, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', 'Finding nearby riders...', 'Searching again...', 'dispatch', 'passenger.searching_for_rider', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-02 20:54:00'),
('1feadafc-59af-4550-b5a9-91f9e5ba8557', 35, NULL, 'Your free trial has started', 'Your MIGO free trial is now active! You can accept up to 3 bookings per day for 2 days. Enjoy your ride with MIGO!', 'subscription_trial_started', NULL, NULL, 0, '2026-12-06 23:49:38'),
('206a55c4-07a8-4966-983e-226edfeea953', 28, '01a22a79-7c7a-7ab4-9f51-94e2468c919a', 'NEW RIDE REQUEST!', 'Pickup 0 m away (about 1 min). Trip 7.27 km. Fare ₱82.70. Lutac, Cebu, Central Visayas, 6037, Philippines to Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines', 'dispatch', 'rider.new_ride_request', '{\"offer_id\":22,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"searching_for_rider\"}', 0, '2026-11-29 19:22:14'),
('20bf8664-5574-409a-ac92-a1378d051630', 34, '01a24f0c-0e95-74a3-a834-50a9fac7315a', 'NEW RIDE REQUEST!', 'Pickup 0 m away (about 1 min). Trip 53.33 km. Fare ₱834.95. Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines to Poblacion Sur, Kabawan, Comaang, Bohol, Central Visayas, 6332, Philippines', 'dispatch', 'rider.new_ride_request', '{\"offer_id\":40,\"rider_id\":\"01a23fbd-2384-72f1-85ea-b33999e29def\",\"status\":\"searching_for_rider\"}', 0, '2026-12-06 21:48:40'),
('22e12ea6-1f30-49b7-9ba5-ba9c26c80c7a', 29, '01a23fd7-a4f4-763d-b3e1-c66b41ef76c3', 'Ride requested', 'Your request BK-261204-KCMBP has been sent.', 'dispatch', 'passenger.booking_request_submitted', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-03 22:57:06'),
('23cccfb3-c2af-490e-9bdb-b0dbcb0478b0', NULL, '01a24f09-b3f4-7a9f-8248-7815627284c8', 'New ride booking', 'BK-261207-SLX53: Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines to Liloan Norte Elementary School, Liloan Norte, Inabanga, Bohol, Central Visayas, 6332, Philippines.', 'dispatch', 'admin.new_ride_booking', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-06 21:46:05'),
('23efeb7b-73c9-47d0-ac32-a103337fd7e4', 19, '3438f81b-ad29-413b-ad27-2a0a9ac86335', 'Passenger cancelled', 'Booking BK-261127-QCGUS was cancelled by the passenger. You are available for new requests again.', 'dispatch', 'rider.passenger_cancelled', '{\"offer_id\":null,\"rider_id\":\"01a21c42-aeec-7953-937c-d2f167edd9f3\",\"status\":\"cancelled_by_passenger\"}', 0, '2026-11-28 02:54:16'),
('242039f5-828d-4ab7-8a77-f8c5c477507a', 10, NULL, 'Incident report under investigation', 'Your incident report is now being investigated by our support team.', 'complaint_investigation_started', NULL, NULL, 0, '2026-11-28 04:49:54'),
('2453af8c-5015-4b17-8bfc-ef06aac1be19', 28, '01a23539-426a-7083-81e2-471328e00043', 'Trip updated', 'Booking BK-261202-H6PCF is now in progress.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"in_progress\"}', 0, '2026-12-01 21:36:48'),
('24f36ea1-1884-43a0-ab32-2ae7809246eb', 28, '01a23a0f-8ad2-7618-a411-9010f0c7ce98', 'MigoWeather Alert: Posibleng matagalan', 'Malakas ang ulan o may weather advisory. Maaaring mas matagal ang biyahe. Posibleng madagdagan ng mga 4 minuto ang biyahe (trip BK-261203-G2AOY).', 'weather_alert', 'weather_eta', '{\"level\":\"warning\",\"extra_minutes\":4,\"reasons\":[\"May ulan o posibleng ulan sa susunod na oras.\",\"PAGASA: HEAVY RAIN\"]}', 0, '2026-12-02 20:05:02'),
('24f530ca-291c-4ba7-a426-5a3a6f70d920', 29, '01a22c09-6c9a-7c83-8300-0639672e7100', 'Your rider has arrived', 'Your rider has arrived at your pickup location.', 'dispatch', 'passenger.rider_arrived', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_arrived\"}', 0, '2026-11-30 02:39:28'),
('25bd3827-8c98-448e-bc18-07a63ce820cb', 29, '01a24f56-0a14-7b53-a0e6-9078537dac2d', 'Trip completed', 'Fare ₱233.80. Please rate your rider.', 'dispatch', 'passenger.trip_completed', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"completed\"}', 0, '2026-12-06 23:16:17'),
('267b469c-f331-44de-ba42-937431b7045a', 31, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 'Your rider has arrived', 'Your rider has arrived at your pickup location.', 'dispatch', 'passenger.rider_arrived', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_arrived\"}', 0, '2026-12-01 18:47:52'),
('2682b80e-e633-42bf-bc69-b8d8fbc9df26', 29, '01a22a5f-bce8-7f8d-aadf-75f66077bfb7', 'Ride requested', 'Your request BK-261130-3S5ME has been sent.', 'dispatch', 'passenger.booking_request_submitted', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-11-29 18:54:07'),
('27467181-71e7-4bb4-b0e6-640783a03ecc', 28, '01a22c08-1968-7220-a74a-259e32e4b473', 'Ride request cancelled', 'This ride request is no longer available.', 'dispatch', 'rider.ride_request_cancelled', '{\"offer_id\":24,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"cancelled_by_passenger\"}', 0, '2026-11-30 02:38:11'),
('28d98208-a257-4837-84ea-41e98cf80ff2', NULL, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 'New ride booking', 'BK-261207-7GSXW: Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines to Upper Mohon, Lawaan I, Talisay, Cebu, Central Visayas, 6045, Philippines.', 'dispatch', 'admin.new_ride_booking', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 1, '2026-12-06 17:20:28'),
('2934ac23-69b9-4744-afb6-0e7cec444140', 33, '01a24f0c-0e95-74a3-a834-50a9fac7315a', 'Finding nearby riders...', 'Please wait while we connect you with an available rider.', 'dispatch', 'passenger.searching_for_rider', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-06 21:48:40'),
('295b7a88-0764-44e1-a752-71a5e0551e5d', 11, '2466ec72-358a-4dcf-b199-0fbfa2378b16', 'MigoWeather Alert: Posibleng matagalan', 'Malakas ang ulan o may weather advisory. Maaaring mas matagal ang biyahe. Posibleng madagdagan ng mga 6 minuto ang biyahe (trip BK-261127-XB5LM).', 'weather_alert', 'weather_eta', '{\"level\":\"warning\",\"extra_minutes\":6,\"reasons\":[\"May ulan o posibleng ulan sa susunod na oras.\",\"PAGASA: HEAVY RAIN\"]}', 0, '2026-12-02 19:20:04'),
('2acc8140-1341-49d4-82ea-d622de6e1c07', NULL, '01a22b38-bcfe-7c5e-a100-3d35e7b3f6c8', 'New ride booking', 'BK-261130-49JA8: Lutac, Cebu, Central Visayas, 6037, Philippines to Natalio Bacalso Avenue, Sangat, Cebu, Central Visayas, 6018, Philippines.', 'dispatch', 'admin.new_ride_booking', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 1, '2026-11-29 22:51:08'),
('2b78e723-979c-4b08-a8d5-769aff0c9e09', NULL, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', 'No rider found', 'BK-261203-RFGVW timed out without a rider accepting.', 'dispatch', 'admin.no_rider_found', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"no_rider_found\"}', 1, '2026-12-02 20:53:51'),
('2b8c24cd-159c-4e44-9094-176a8faa7d3f', 35, NULL, 'You are accredited', 'Congratulations! You are now an accredited Migo rider and can accept bookings.', 'rider_accreditation_granted', NULL, NULL, 0, '2026-12-06 23:49:38'),
('2d49cb35-bcf3-4b15-9631-06ee8140d51d', NULL, '01a234a6-6599-7876-abfd-7de42e5beb95', 'New ride booking', 'BK-261202-JHOV5: Cebu South Road, South Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines to ARC Towers Suite 1903, Natalio Bacalso Avenue, Laguna, San Nicolas Proper, Calamba, Cebu City, Central Visayas, 6000, Philippines.', 'dispatch', 'admin.new_ride_booking', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 1, '2026-12-01 18:47:29'),
('2f969d44-f2c7-4f5b-95ab-b6b652f90fea', 29, '01a24f56-0a14-7b53-a0e6-9078537dac2d', 'Your rider has arrived', 'Your rider has arrived at your pickup location.', 'dispatch', 'passenger.rider_arrived', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_arrived\"}', 0, '2026-12-06 23:14:53'),
('2fdfca58-9c3a-4a65-a7bf-24716d4e858f', 29, '01a24f56-0a14-7b53-a0e6-9078537dac2d', 'Trip started', 'Your trip to Poblacion I, Carcar, Cebu, Central Visayas, 6019, Philippines has started.', 'dispatch', 'passenger.trip_started', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"in_progress\"}', 0, '2026-12-06 23:15:59'),
('2feaf991-5e85-46ac-bc40-b025436b9115', 28, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', 'Ride request expired', 'You did not respond in time, so this request was removed.', 'dispatch', 'rider.ride_request_expired', '{\"offer_id\":34,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"searching_for_rider\"}', 0, '2026-12-02 20:53:01'),
('3055cb4c-9977-4cd4-a477-3b93ab5c72e4', NULL, NULL, 'New support request', 'Ely Available sent a support request.', 'support_filed', NULL, '{\"url\":\"\\/admin\\/complaints\\/01a21c42-b3da-7a51-84f6-96a13b6d2a2e\"}', 1, '2026-11-21 19:07:43'),
('30f0f357-38a4-4885-afc5-df15ef64fd63', 33, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 'Your rider is nearby', 'Dana Sedemo is almost at your pickup point.', 'dispatch', 'passenger.rider_approaching', '{\"offer_id\":null,\"rider_id\":\"01a23fbd-2384-72f1-85ea-b33999e29def\",\"status\":\"rider_assigned\"}', 0, '2026-12-06 17:21:11'),
('31894e7e-97c2-4659-9ab4-9794b4697130', NULL, '01a23a0f-8ad2-7618-a411-9010f0c7ce98', 'New ride booking', 'BK-261203-G2AOY: Lutac, Cebu, Central Visayas, 6037, Philippines to South Poblacion, Tinaan, Naga, Cebu, Central Visayas, 6037, Philippines.', 'dispatch', 'admin.new_ride_booking', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 1, '2026-12-02 20:00:26'),
('31a323ed-ad5a-456b-8352-cd32f8a27568', 34, '01a24f0c-0e95-74a3-a834-50a9fac7315a', 'Ride request expired', 'You did not respond in time, so this request was removed.', 'dispatch', 'rider.ride_request_expired', '{\"offer_id\":40,\"rider_id\":\"01a23fbd-2384-72f1-85ea-b33999e29def\",\"status\":\"searching_for_rider\"}', 0, '2026-12-06 21:49:01'),
('31e2ddef-ad2d-4428-ae9d-0fe55eb9cc1f', 29, '01a23060-8ee2-72e9-937d-874228fd3c8d', 'Trip completed', 'Fare ₱247.90. Please rate your rider.', 'dispatch', 'passenger.trip_completed', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"completed\"}', 0, '2026-12-01 00:03:15'),
('326af46b-e499-4b5a-a611-96cbd408da72', 29, '01a22c09-6c9a-7c83-8300-0639672e7100', 'Your rider is nearby', 'Junjie Adlawan is almost at your pickup point.', 'dispatch', 'passenger.rider_approaching', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-11-30 02:39:11'),
('328a024d-d2fb-475a-a38d-1209007f7f0f', NULL, '01a22a79-7c7a-7ab4-9f51-94e2468c919a', 'Booking assigned', 'BK-261130-7PGW4 was accepted by Junjie Adlawan.', 'dispatch', 'admin.booking_assigned', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 1, '2026-11-29 19:22:19'),
('32973c9a-8211-4b49-82d2-b44107679571', NULL, NULL, 'Subscription payment received', 'Dana Sedemo paid ₱1,099.00 for the Standard plan.', 'subscription_payment_received', NULL, '{\"url\":\"\\/admin\\/subscriptions?tab=payments\"}', 1, '2026-12-03 22:59:18'),
('32ac64f3-cd65-4c6b-8306-c2ed2f815280', NULL, '01a22c08-1968-7220-a74a-259e32e4b473', 'New ride booking', 'BK-261130-2G2A1: Lutac, Cebu, Central Visayas, 6037, Philippines to Bamboo Village, Basak Pardo, Cebu City, Central Visayas, 6000, Philippines.', 'dispatch', 'admin.new_ride_booking', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 1, '2026-11-30 02:37:38'),
('34f995f6-1ff3-4802-8f76-69b1825ddc59', 34, NULL, 'Your free trial has started', 'Your MIGO free trial is now active! You can accept up to 3 bookings per day for 2 days. Enjoy your ride with MIGO!', 'subscription_trial_started', NULL, NULL, 0, '2026-12-03 22:51:26'),
('3533e775-425d-40b6-8d60-6b0540c694be', 28, '01a23a0f-8ad2-7618-a411-9010f0c7ce98', 'NEW RIDE REQUEST!', 'Pickup 0 m away (about 1 min). Trip 7.1 km. Fare ₱81.00. Lutac, Cebu, Central Visayas, 6037, Philippines to South Poblacion, Tinaan, Naga, Cebu, Central Visayas, 6037, Philippines', 'dispatch', 'rider.new_ride_request', '{\"offer_id\":30,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"searching_for_rider\"}', 0, '2026-12-02 20:00:26'),
('35844e9e-238a-4f63-85f8-1846616c8653', 32, '01a234a6-6599-7876-abfd-7de42e5beb95', 'Ride requested', 'Your request BK-261202-JHOV5 has been sent.', 'dispatch', 'passenger.booking_request_submitted', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-01 18:47:29'),
('35bf9ca2-f609-46f5-811c-c7047bd76907', NULL, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 'New ride booking', 'BK-261202-ASD53: Cebu South Road, South Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines to ARC Towers Suite 1903, Natalio Bacalso Avenue, Laguna, San Nicolas Proper, Calamba, Cebu City, Central Visayas, 6000, Philippines.', 'dispatch', 'admin.new_ride_booking', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 1, '2026-12-01 18:45:17'),
('360cf690-3b13-493e-a955-0756b2f0b6ea', 29, '01a24f56-0a14-7b53-a0e6-9078537dac2d', 'Ride requested', 'Your request BK-261207-6HCML has been sent.', 'dispatch', 'passenger.booking_request_submitted', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-06 23:09:28'),
('375f6874-b7c2-431a-82dd-48410b1fd89c', 28, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', 'Trip updated', 'Booking BK-261203-RFGVW is now in progress.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"in_progress\"}', 0, '2026-12-02 20:55:52'),
('37d3cd54-5c86-4986-96a3-b39584c26df0', 29, '01a23a26-9caf-77eb-afbc-d5891552b69d', 'Ride requested', 'Your request BK-261203-15F32 has been sent.', 'dispatch', 'passenger.booking_request_submitted', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-02 20:25:38'),
('39704533-1bfe-4747-b27f-5c4b89569eea', 29, '01a23a26-9caf-77eb-afbc-d5891552b69d', 'Finding nearby riders...', 'Searching again...', 'dispatch', 'passenger.searching_for_rider', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-02 20:29:23'),
('3b1fdb69-e178-4d4d-a490-bfc6413563bd', 11, '2466ec72-358a-4dcf-b199-0fbfa2378b16', 'MigoWeather Alert: Posibleng matagalan', 'Malakas ang ulan o may weather advisory. Maaaring mas matagal ang biyahe. Posibleng madagdagan ng mga 6 minuto ang biyahe (trip BK-261127-XB5LM).', 'weather_alert', 'weather_eta', '{\"level\":\"warning\",\"extra_minutes\":6,\"reasons\":[\"PAGASA: HEAVY RAIN\"]}', 0, '2026-12-04 03:45:02'),
('3be6da81-f80b-4b13-a5c3-61cfe82a4239', 28, '01a22c08-1968-7220-a74a-259e32e4b473', 'NEW RIDE REQUEST!', 'Pickup 0 m away (about 1 min). Trip 20.28 km. Fare ₱212.80. Lutac, Cebu, Central Visayas, 6037, Philippines to Bamboo Village, Basak Pardo, Cebu City, Central Visayas, 6000, Philippines', 'dispatch', 'rider.new_ride_request', '{\"offer_id\":24,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"searching_for_rider\"}', 0, '2026-11-30 02:38:07'),
('3c13e121-448d-4251-9674-eaec346b6fba', NULL, '01a23fd4-b174-7a08-9956-f003f573efc9', 'Booking cancelled', 'BK-261204-NVNI0 was cancelled: cancelled by the passenger', 'dispatch', 'admin.booking_cancelled', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"cancelled_by_passenger\"}', 1, '2026-12-03 22:56:06'),
('3c811906-e72f-426b-b43c-8887b7cccd8e', NULL, NULL, 'SOS ALERT: rider needs help', 'Rider Junjie Adlawan (plate ABC 1234) pressed SOS on trip BK-261130-7PGW4 with passenger Diodana Sedemo. Open it now.', 'incident_filed', NULL, '{\"url\":\"\\/admin\\/complaints\\/01a22a9c-aa81-7441-9116-c1309227215b\"}', 1, '2026-11-29 20:00:40'),
('3dbf5b31-ffdc-4943-8d03-817ee0802a02', 35, NULL, 'Orientation completed', 'You completed the Migo rider orientation.', 'rider_orientation_completed', NULL, NULL, 0, '2026-12-06 23:48:39'),
('3fc22c38-7987-4704-ba13-dd65d137c61c', 28, '01a23539-426a-7083-81e2-471328e00043', 'MigoWeather Alert: Posibleng matagalan', 'Malakas ang ulan o may weather advisory. Maaaring mas matagal ang biyahe. Posibleng madagdagan ng mga 14 minuto ang biyahe (trip BK-261202-H6PCF).', 'weather_alert', 'weather_eta', '{\"level\":\"warning\",\"extra_minutes\":14,\"reasons\":[\"May ulan o posibleng ulan sa susunod na oras.\",\"PAGASA: HEAVY RAIN\"]}', 0, '2026-12-02 19:20:03'),
('3ffaf422-b6b8-407e-85d6-bb15b4c0ac3a', 28, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 'Trip updated', 'Booking BK-261202-ASD53 is now in progress.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"in_progress\"}', 0, '2026-12-01 18:47:55'),
('40fb8f08-b219-4b0d-837b-950cb1a06e50', 29, '01a23fd7-a4f4-763d-b3e1-c66b41ef76c3', 'Rider Found!', 'Dana Sedemo (LMN 123) accepted your ride and is on the way.', 'dispatch', 'passenger.rider_found', '{\"offer_id\":null,\"rider_id\":\"01a23fbd-2384-72f1-85ea-b33999e29def\",\"status\":\"rider_assigned\"}', 0, '2026-12-03 22:57:24'),
('41681f22-e6df-4667-9c59-1bbf989204d1', 29, '01a23a0e-23be-7697-b87f-b1fee19d6162', 'Ride requested', 'Your request BK-261203-RXD7U has been sent.', 'dispatch', 'passenger.booking_request_submitted', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-02 19:58:54'),
('41b84d06-cdc4-45bd-ac30-526485fb3fa4', NULL, '01a23a2f-35c7-733f-bd16-c3dc6feb6bc6', 'No rider found', 'BK-261203-Z2NH6 timed out without a rider accepting.', 'dispatch', 'admin.no_rider_found', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"no_rider_found\"}', 1, '2026-12-02 20:38:06'),
('427e036f-f0a1-4cb5-805f-cff486a48032', NULL, '01a23a2f-35c7-733f-bd16-c3dc6feb6bc6', 'New ride booking', 'BK-261203-Z2NH6: Lutac, Cebu, Central Visayas, 6037, Philippines to Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines.', 'dispatch', 'admin.new_ride_booking', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 1, '2026-12-02 20:35:02'),
('44a68f95-1bca-4b45-9600-e215a4df6136', 29, '01a23fd7-a4f4-763d-b3e1-c66b41ef76c3', 'Your rider is nearby', 'Dana Sedemo is almost at your pickup point.', 'dispatch', 'passenger.rider_approaching', '{\"offer_id\":null,\"rider_id\":\"01a23fbd-2384-72f1-85ea-b33999e29def\",\"status\":\"rider_assigned\"}', 0, '2026-12-03 22:57:26'),
('46df2ee1-889e-4519-81ba-898a40818c5d', 32, '01a23539-426a-7083-81e2-471328e00043', 'MigoWeather Alert: Posibleng matagalan', 'Malakas ang ulan o may weather advisory. Maaaring mas matagal ang biyahe. Posibleng madagdagan ng mga 14 minuto ang biyahe (trip BK-261202-H6PCF).', 'weather_alert', 'weather_eta', '{\"level\":\"warning\",\"extra_minutes\":14,\"reasons\":[\"PAGASA: HEAVY RAIN\"]}', 0, '2026-12-02 16:20:03'),
('46e39502-f33b-4a92-a13e-cf548b7a3238', 29, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', 'Trip started', 'Your trip to Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines has started.', 'dispatch', 'passenger.trip_started', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"in_progress\"}', 0, '2026-12-02 20:55:52'),
('47acc841-76db-428b-909c-ba4a993aa933', 28, NULL, 'Motorcycle inspection: Passed', 'Your motorcycle passed inspection.', 'rider_inspection_passed', NULL, NULL, 0, '2026-11-27 01:26:10'),
('483c05c5-dde4-4f07-a3a7-0418fb572b4a', 34, NULL, 'Application approved', 'Your online application has been approved. Next, visit the Migo office for face-to-face document verification. You can accept bookings only after final accreditation.', 'rider_approved', NULL, NULL, 0, '2026-12-03 22:49:58'),
('48ac9386-e4cf-491a-b39c-0ef7ce15a172', NULL, NULL, 'New rider application', 'Junjun Bolawan applied to become a motorcycle rider and is waiting for review.', 'rider_application_received', NULL, '{\"url\":\"\\/admin\\/riders?verification=pending\"}', 1, '2026-12-06 21:20:35'),
('48ba33cd-54c3-4758-85ee-22d45404fe2e', 32, '01a23539-426a-7083-81e2-471328e00043', 'MigoWeather Alert: Posibleng matagalan', 'Malakas ang ulan o may weather advisory. Maaaring mas matagal ang biyahe. Posibleng madagdagan ng mga 14 minuto ang biyahe (trip BK-261202-H6PCF).', 'weather_alert', 'weather_eta', '{\"level\":\"warning\",\"extra_minutes\":14,\"reasons\":[\"PAGASA: HEAVY RAIN\"]}', 0, '2026-12-02 16:55:02'),
('4a247692-e1cd-4771-be7b-1342dbbab007', NULL, '01a23a26-9caf-77eb-afbc-d5891552b69d', 'No rider found', 'BK-261203-15F32 timed out without a rider accepting.', 'dispatch', 'admin.no_rider_found', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"no_rider_found\"}', 1, '2026-12-02 20:28:41'),
('4a58c2ac-54a5-4b47-9072-0762f4a91db5', 11, '2466ec72-358a-4dcf-b199-0fbfa2378b16', 'MigoWeather Alert: Posibleng matagalan', 'Malakas ang ulan o may weather advisory. Maaaring mas matagal ang biyahe. Posibleng madagdagan ng mga 6 minuto ang biyahe (trip BK-261127-XB5LM).', 'weather_alert', 'weather_eta', '{\"level\":\"warning\",\"extra_minutes\":6,\"reasons\":[\"May ulan o posibleng ulan sa susunod na oras.\",\"PAGASA: HEAVY RAIN\"]}', 0, '2026-12-02 16:55:02'),
('4c04df22-73c6-4b41-b6f8-4b730c7c971a', 11, '2466ec72-358a-4dcf-b199-0fbfa2378b16', 'MigoWeather Alert: Posibleng matagalan', 'Malakas ang ulan o may weather advisory. Maaaring mas matagal ang biyahe. Posibleng madagdagan ng mga 6 minuto ang biyahe (trip BK-261127-XB5LM).', 'weather_alert', 'weather_eta', '{\"level\":\"warning\",\"extra_minutes\":6,\"reasons\":[\"PAGASA: HEAVY RAIN\"]}', 0, '2026-12-04 03:15:02'),
('4cd7925e-82ad-425d-aba0-2c0eeba4d562', 32, '01a23539-426a-7083-81e2-471328e00043', 'Rider Found!', 'Junjie Adlawan (ABC 1234) accepted your ride and is on the way.', 'dispatch', 'passenger.rider_found', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-12-01 21:28:03'),
('4ce586a8-eb16-487c-9e47-88ad43358c8a', 32, '01a23539-426a-7083-81e2-471328e00043', 'Trip completed', 'Fare ₱234.48. Please rate your rider.', 'dispatch', 'passenger.trip_completed', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"completed\"}', 0, '2026-12-02 19:57:56'),
('4cf000ad-97e4-4c28-8a50-fba4ec23efa0', 28, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', 'NEW RIDE REQUEST!', 'Pickup 0 m away (about 1 min). Trip 7.24 km. Fare ₱82.40. Lutac, Cebu, Central Visayas, 6037, Philippines to Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines', 'dispatch', 'rider.new_ride_request', '{\"offer_id\":34,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"searching_for_rider\"}', 0, '2026-12-02 20:52:38'),
('4d1ca88b-f3a5-47b0-bf44-3575704cfa31', 34, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 'NEW RIDE REQUEST!', 'Pickup 0 m away (about 1 min). Trip 12.12 km. Fare ₱216.80. Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines to Upper Mohon, Lawaan I, Talisay, Cebu, Central Visayas, 6045, Philippines', 'dispatch', 'rider.new_ride_request', '{\"offer_id\":37,\"rider_id\":\"01a23fbd-2384-72f1-85ea-b33999e29def\",\"status\":\"searching_for_rider\"}', 0, '2026-12-06 17:20:50'),
('4db7184f-abf3-472f-bf22-07bfd748473c', 28, '01a22a79-7c7a-7ab4-9f51-94e2468c919a', 'Trip updated', 'Booking BK-261130-7PGW4 is now completed.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"completed\"}', 0, '2026-11-29 20:02:16'),
('4db90841-dd52-4bc1-8b28-9993ffce12cf', 33, '01a24e16-1339-790a-af96-fae4fea5b410', 'Finding nearby riders...', 'Please wait while we connect you with an available rider.', 'dispatch', 'passenger.searching_for_rider', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-06 17:19:59'),
('4ebe90fa-80d8-409e-bfc3-6ff9cb207f68', 35, NULL, 'Orientation scheduled', 'Your rider orientation is on Dec 8, 2026 3:48 PM at Cebu City.', 'rider_orientation_scheduled', NULL, NULL, 0, '2026-12-06 23:48:32'),
('4f9a23c3-2b30-47c1-af23-666946bf41f9', 29, '01a23a0f-8ad2-7618-a411-9010f0c7ce98', 'Finding nearby riders...', 'Please wait while we connect you with an available rider.', 'dispatch', 'passenger.searching_for_rider', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-02 20:00:26'),
('4facf69e-03d2-4695-80c8-1ce148435d0f', NULL, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 'Booking assigned', 'BK-261202-ASD53 was accepted by Junjie Adlawan.', 'dispatch', 'admin.booking_assigned', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 1, '2026-12-01 18:45:24'),
('50b02488-828c-42e1-a323-c26bb019bf98', 29, '01a23a0f-8ad2-7618-a411-9010f0c7ce98', 'Your rider is nearby', 'Junjie Adlawan is almost at your pickup point.', 'dispatch', 'passenger.rider_approaching', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-12-02 20:00:41'),
('50b12afc-393d-4048-9f23-8b83c268caf3', 29, '01a23a2f-35c7-733f-bd16-c3dc6feb6bc6', 'Ride requested', 'Your request BK-261203-Z2NH6 has been sent.', 'dispatch', 'passenger.booking_request_submitted', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-02 20:35:02'),
('50fe9d41-e7b5-4c91-a429-9091219cbfc9', 29, NULL, 'Incident report under investigation', 'Your incident report is now being investigated by our support team.', 'complaint_investigation_started', NULL, NULL, 0, '2026-11-29 19:39:47'),
('5183824a-a0d0-4ae7-9c40-cc807a2f7a0a', 28, '01a23a0f-8ad2-7618-a411-9010f0c7ce98', 'Trip updated', 'Booking BK-261203-G2AOY is now rider arrived.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_arrived\"}', 0, '2026-12-02 20:12:53'),
('51936b23-4a37-440f-9647-4d667f0dd07f', NULL, '01a23539-426a-7083-81e2-471328e00043', 'New ride booking', 'BK-261202-H6PCF: Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines to Cebu I.T. Park, Kasambagan, Cebu City, Central Visayas, 6000, Philippines.', 'dispatch', 'admin.new_ride_booking', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 1, '2026-12-01 21:27:54'),
('52b4e3f1-cf10-407d-9054-7dca3d22405e', NULL, NULL, 'Subscription payment received', 'Junjun Bolawan paid ₱350.00 for the MINI TRIAL plan.', 'subscription_payment_received', NULL, '{\"url\":\"\\/admin\\/subscriptions?tab=payments\"}', 0, '2026-12-06 23:52:58'),
('5300b8af-057f-4cd0-bfc3-8b87b5f2f8fd', 33, '01a24f09-b3f4-7a9f-8248-7815627284c8', 'Ride requested', 'Your request BK-261207-SLX53 has been sent.', 'dispatch', 'passenger.booking_request_submitted', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-06 21:46:05'),
('540e9f1b-6764-4e3f-9fc9-43b5fdd5690e', 28, NULL, 'Orientation scheduled', 'Your rider orientation is on Nov 28, 2026 5:25 PM at CEBU.', 'rider_orientation_scheduled', NULL, NULL, 0, '2026-11-27 01:25:39'),
('542772a0-8dfc-4238-8178-1582b71abac4', 32, '01a23537-66df-7fdb-9649-755d5a9b33c1', 'Finding nearby riders...', 'Please wait while we connect you with an available rider.', 'dispatch', 'passenger.searching_for_rider', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-01 21:25:53'),
('544d136a-bdd0-400a-97ba-bb82c496f1dd', 28, '01a23060-8ee2-72e9-937d-874228fd3c8d', 'Trip updated', 'Booking BK-261201-7PVVQ is now in progress.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"in_progress\"}', 0, '2026-12-01 00:03:13'),
('550064c6-6f1e-48b2-bde2-85e838a38d48', 29, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', 'No rider found', 'Sorry, we couldn\'t find an available rider nearby. Please try again.', 'dispatch', 'passenger.no_rider_found', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"no_rider_found\"}', 0, '2026-12-02 20:53:51'),
('580b55fd-76d4-41a9-a096-0bf8f66ac71f', 28, '01a22c09-6c9a-7c83-8300-0639672e7100', 'Ride accepted', 'Head to the pickup point: Lutac, Cebu, Central Visayas, 6037, Philippines. Booking BK-261130-OHUBB.', 'dispatch', 'rider.ride_accepted_successfully', '{\"offer_id\":25,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-11-30 02:39:10'),
('586f925b-7208-45e1-bdbd-d836444b951a', NULL, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', 'Booking assigned', 'BK-261203-RFGVW was accepted by Junjie Adlawan.', 'dispatch', 'admin.booking_assigned', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 1, '2026-12-02 20:54:15'),
('58fb4d94-bd9c-4b1e-8aaa-693ab03f448c', NULL, '01a23539-426a-7083-81e2-471328e00043', 'Booking assigned', 'BK-261202-H6PCF was accepted by Junjie Adlawan.', 'dispatch', 'admin.booking_assigned', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 1, '2026-12-01 21:28:03'),
('597f36d9-3a08-4fa6-a866-667b50b0354a', 33, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 'Finding nearby riders...', 'Please wait while we connect you with an available rider.', 'dispatch', 'passenger.searching_for_rider', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-06 17:20:28'),
('5b16520c-92d2-4552-98cd-17c669d92844', NULL, '01a23537-66df-7fdb-9649-755d5a9b33c1', 'Booking cancelled', 'BK-261202-6FXS3 was cancelled: cancelled by the passenger', 'dispatch', 'admin.booking_cancelled', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"cancelled_by_passenger\"}', 1, '2026-12-01 21:26:25'),
('5cbe0770-980f-4f86-bca5-f83be265ee1d', 29, '01a22c09-6c9a-7c83-8300-0639672e7100', 'Rider Found!', 'Junjie Adlawan (ABC 1234) accepted your ride and is on the way.', 'dispatch', 'passenger.rider_found', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-11-30 02:39:10'),
('5d378471-fca2-49fc-9c8c-8ea14f085955', 29, '01a23060-8ee2-72e9-937d-874228fd3c8d', 'Trip started', 'Your trip to Saremaa, Pahina Central, Duljo Fatima, Cebu City, Central Visayas, 6000, Philippines has started.', 'dispatch', 'passenger.trip_started', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"in_progress\"}', 0, '2026-12-01 00:03:13'),
('5ea3d22a-77a1-4a5b-a885-8d2c2bfb0ab7', NULL, NULL, 'SOS cancelled by the rider', 'Rider Junjie Adlawan says the SOS on trip BK-261130-OHUBB was a false alarm. Please confirm they are safe, then close the incident report.', 'incident_filed', NULL, '{\"url\":\"\\/admin\\/complaints\\/01a22c10-79eb-79d2-a32f-8ed0ce56a14b\"}', 1, '2026-11-30 02:47:59'),
('5f8f4b07-420b-42e7-9db8-0f5484c7dbaf', NULL, '01a23a26-9caf-77eb-afbc-d5891552b69d', 'New ride booking', 'BK-261203-15F32: Lutac, Cebu, Central Visayas, 6037, Philippines to Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines.', 'dispatch', 'admin.new_ride_booking', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 1, '2026-12-02 20:25:38'),
('607a69e0-9687-4a4c-8d0f-333d40c92702', 28, NULL, 'Free trial ended', 'Your MIGO free trial has ended. Choose a subscription plan to continue receiving bookings.', 'subscription_trial_expired', NULL, NULL, 0, '2026-11-30 01:30:01'),
('60efbc97-fc85-49d4-ab3b-975f891343db', 33, '01a24e16-1339-790a-af96-fae4fea5b410', 'Ride requested', 'Your request BK-261207-DE8AH has been sent.', 'dispatch', 'passenger.booking_request_submitted', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-06 17:19:59'),
('614690fd-c1da-47ae-a00f-3858e90a82f6', 20, '2466ec72-358a-4dcf-b199-0fbfa2378b16', 'MigoWeather Alert: Posibleng matagalan', 'Malakas ang ulan o may weather advisory. Maaaring mas matagal ang biyahe. Posibleng madagdagan ng mga 6 minuto ang biyahe (trip BK-261127-XB5LM).', 'weather_alert', 'weather_eta', '{\"level\":\"warning\",\"extra_minutes\":6,\"reasons\":[\"PAGASA: HEAVY RAIN\"]}', 0, '2026-12-04 03:15:02');
INSERT INTO `notifications` (`id`, `user_id`, `booking_id`, `title`, `message`, `notification_type`, `event`, `data`, `is_read`, `created_at`) VALUES
('61ae4381-6ea1-4439-9230-acf8acc9e402', 29, '01a22c09-6c9a-7c83-8300-0639672e7100', 'Finding nearby riders...', 'Please wait while we connect you with an available rider.', 'dispatch', 'passenger.searching_for_rider', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-11-30 02:39:04'),
('6432e6a9-2e6a-41ba-92c1-275aa173550f', NULL, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 'Booking assigned', 'BK-261207-7GSXW was accepted by Dana Sedemo.', 'dispatch', 'admin.booking_assigned', '{\"offer_id\":null,\"rider_id\":\"01a23fbd-2384-72f1-85ea-b33999e29def\",\"status\":\"rider_assigned\"}', 1, '2026-12-06 17:21:06'),
('6471db58-5817-4663-9ba6-805110da4ee9', NULL, '01a24e16-1339-790a-af96-fae4fea5b410', 'Booking cancelled', 'BK-261207-DE8AH was cancelled: cancelled by the passenger', 'dispatch', 'admin.booking_cancelled', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"cancelled_by_passenger\"}', 1, '2026-12-06 17:20:12'),
('654fc269-63e6-4af9-8d72-6e3d07c76a7b', 29, '01a23fd7-a4f4-763d-b3e1-c66b41ef76c3', 'Your rider has arrived', 'Your rider has arrived at your pickup location.', 'dispatch', 'passenger.rider_arrived', '{\"offer_id\":null,\"rider_id\":\"01a23fbd-2384-72f1-85ea-b33999e29def\",\"status\":\"rider_arrived\"}', 0, '2026-12-03 22:58:02'),
('674e111e-3164-40ee-9020-47eb865bc1c2', NULL, '01a23060-8ee2-72e9-937d-874228fd3c8d', 'New ride booking', 'BK-261201-7PVVQ: Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines to Saremaa, Pahina Central, Duljo Fatima, Cebu City, Central Visayas, 6000, Philippines.', 'dispatch', 'admin.new_ride_booking', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 1, '2026-11-30 22:52:44'),
('6773a3bc-5c2a-48cd-bead-d695c9f213d9', 29, '01a24f3a-ad47-773f-acf8-c3cdf9e893fc', 'Rider Found!', 'Junjie Adlawan (ABC 1234) accepted your ride and is on the way.', 'dispatch', 'passenger.rider_found', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-12-06 22:42:02'),
('68a55a9b-1e7b-493d-a1b8-676a8ec82f42', 28, '01a23539-426a-7083-81e2-471328e00043', 'MigoWeather Alert: Posibleng matagalan', 'Malakas ang ulan o may weather advisory. Maaaring mas matagal ang biyahe. Posibleng madagdagan ng mga 14 minuto ang biyahe (trip BK-261202-H6PCF).', 'weather_alert', 'weather_eta', '{\"level\":\"warning\",\"extra_minutes\":14,\"reasons\":[\"May ulan o posibleng ulan sa susunod na oras.\",\"PAGASA: HEAVY RAIN\"]}', 0, '2026-12-02 19:55:01'),
('68e79302-a25b-4462-8630-70e2351d8b36', 10, '01a221cb-ee84-7851-999a-02c882c52aa3', 'Trip started', 'Your trip to Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines has started.', 'dispatch', 'passenger.trip_started', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"in_progress\"}', 0, '2026-11-28 03:30:22'),
('69c35698-fdec-405f-88e1-5f67dbf7fb4a', 28, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 'Trip updated', 'Booking BK-261202-ASD53 is now rider arrived.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_arrived\"}', 0, '2026-12-01 18:47:52'),
('6a1f0950-d09d-4ea7-b691-6f8777dbb3d3', 20, '2466ec72-358a-4dcf-b199-0fbfa2378b16', 'MigoWeather Alert: Posibleng matagalan', 'Malakas ang ulan o may weather advisory. Maaaring mas matagal ang biyahe. Posibleng madagdagan ng mga 6 minuto ang biyahe (trip BK-261127-XB5LM).', 'weather_alert', 'weather_eta', '{\"level\":\"warning\",\"extra_minutes\":6,\"reasons\":[\"PAGASA: HEAVY RAIN\"]}', 0, '2026-12-04 02:40:03'),
('6a44b416-5d16-4f7b-b948-ad1215e440f1', 29, NULL, 'Incident report under investigation', 'Your incident report is now being investigated by our support team.', 'complaint_investigation_started', NULL, NULL, 0, '2026-11-29 19:38:27'),
('6c33ca09-ae7a-4249-8197-96cae510e851', 28, '01a23a0f-8ad2-7618-a411-9010f0c7ce98', 'Trip updated', 'Booking BK-261203-G2AOY is now completed.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"completed\"}', 0, '2026-12-02 20:22:13'),
('6d1e0dc2-d3be-40c9-bfe3-00b730748b72', 29, '01a23060-8ee2-72e9-937d-874228fd3c8d', 'Your rider has arrived', 'Your rider has arrived at your pickup location.', 'dispatch', 'passenger.rider_arrived', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_arrived\"}', 0, '2026-12-01 00:03:11'),
('6ddb01af-f298-4e15-8100-6f4b84a7ade8', 29, '01a23060-8ee2-72e9-937d-874228fd3c8d', 'Your rider is nearby', 'Junjie Adlawan is almost at your pickup point.', 'dispatch', 'passenger.rider_approaching', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-11-30 22:53:01'),
('6e4e8396-93fd-4282-bc8f-dc745e8bb1df', NULL, NULL, 'SOS cancelled by the rider', 'Rider Junjie Adlawan says the SOS on trip BK-261207-6HCML was a false alarm. Please confirm they are safe, then close the incident report.', 'incident_filed', NULL, '{\"url\":\"\\/admin\\/complaints\\/01a24f58-6545-7d37-8dd9-872a8a0acafd\"}', 0, '2026-12-06 23:14:32'),
('6ee8ea89-a3a1-4c22-a59a-2dccbb1a8ae2', 28, '01a22c09-6c9a-7c83-8300-0639672e7100', 'Trip updated', 'Booking BK-261130-OHUBB is now in progress.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"in_progress\"}', 0, '2026-11-30 02:39:44'),
('6f358c3f-8fa7-4ada-837a-5455c7cf976e', 28, '01a23a0e-23be-7697-b87f-b1fee19d6162', 'Ride request expired', 'You did not respond in time, so this request was removed.', 'dispatch', 'rider.ride_request_expired', '{\"offer_id\":29,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"searching_for_rider\"}', 0, '2026-12-02 19:59:16'),
('6ff571e7-a34b-4012-bd1c-c47a220b6c9c', 28, '01a23a2f-35c7-733f-bd16-c3dc6feb6bc6', 'Ride request expired', 'You did not respond in time, so this request was removed.', 'dispatch', 'rider.ride_request_expired', '{\"offer_id\":33,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"searching_for_rider\"}', 0, '2026-12-02 20:35:26'),
('6ffbbb67-0b23-4bf2-8afd-f831a6174446', 34, '01a24f09-b3f4-7a9f-8248-7815627284c8', 'NEW RIDE REQUEST!', 'Pickup 0 m away (about 1 min). Trip 56.67 km. Fare ₱885.05. Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines to Liloan Norte Elementary School, Liloan Norte, Inabanga, Bohol, Central Visayas, 6332, Philippines', 'dispatch', 'rider.new_ride_request', '{\"offer_id\":38,\"rider_id\":\"01a23fbd-2384-72f1-85ea-b33999e29def\",\"status\":\"searching_for_rider\"}', 0, '2026-12-06 21:46:05'),
('707198e1-4f80-44bc-b171-c86c83d0b166', NULL, NULL, 'SOS cancelled by the rider', 'Rider Junjie Adlawan says the SOS on trip BK-261201-7PVVQ was a false alarm. Please confirm they are safe, then close the incident report.', 'incident_filed', NULL, '{\"url\":\"\\/admin\\/complaints\\/01a23060-d5e4-7e49-a9fe-6c7f3f0cc06f\"}', 1, '2026-11-30 22:55:31'),
('7250d162-53ce-4429-9d64-3bdd30eef735', 32, '01a234a6-6599-7876-abfd-7de42e5beb95', 'Finding nearby riders...', 'Please wait while we connect you with an available rider.', 'dispatch', 'passenger.searching_for_rider', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-01 18:47:29'),
('7405583c-f9ad-47ad-a247-2cb456b13098', 35, NULL, 'Motorcycle inspection: Passed', 'Your motorcycle passed inspection.', 'rider_inspection_passed', NULL, NULL, 0, '2026-12-06 23:49:32'),
('74499c70-e968-445a-8688-ccbe023209b1', 32, '01a23537-66df-7fdb-9649-755d5a9b33c1', 'Ride requested', 'Your request BK-261202-6FXS3 has been sent.', 'dispatch', 'passenger.booking_request_submitted', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-01 21:25:53'),
('767dee02-aa2a-4048-bde3-651b78dc441a', NULL, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', 'New ride booking', 'BK-261203-RFGVW: Lutac, Cebu, Central Visayas, 6037, Philippines to Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines.', 'dispatch', 'admin.new_ride_booking', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 1, '2026-12-02 20:50:48'),
('7696d52c-a4fa-4d1d-8b02-4fd6bfc01711', 34, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 'Trip updated', 'Booking BK-261207-7GSXW is now in progress.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a23fbd-2384-72f1-85ea-b33999e29def\",\"status\":\"in_progress\"}', 0, '2026-12-06 17:36:11'),
('770e0210-72f7-455c-a42d-1469b3ed8cfe', 20, '2466ec72-358a-4dcf-b199-0fbfa2378b16', 'MigoWeather Alert: Posibleng matagalan', 'Malakas ang ulan o may weather advisory. Maaaring mas matagal ang biyahe. Posibleng madagdagan ng mga 6 minuto ang biyahe (trip BK-261127-XB5LM).', 'weather_alert', 'weather_eta', '{\"level\":\"warning\",\"extra_minutes\":6,\"reasons\":[\"May ulan o posibleng ulan sa susunod na oras.\",\"PAGASA: HEAVY RAIN\"]}', 0, '2026-12-02 19:20:04'),
('78ae7fce-c9cc-4e84-86b3-e17c8bc0310a', 33, '01a24f09-b3f4-7a9f-8248-7815627284c8', 'Finding nearby riders...', 'Please wait while we connect you with an available rider.', 'dispatch', 'passenger.searching_for_rider', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-06 21:46:05'),
('7988c3dd-9b54-4c39-af92-224ec3b73555', 28, '01a23a2f-35c7-733f-bd16-c3dc6feb6bc6', 'NEW RIDE REQUEST!', 'Pickup 0 m away (about 1 min). Trip 7.24 km. Fare ₱82.40. Lutac, Cebu, Central Visayas, 6037, Philippines to Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines', 'dispatch', 'rider.new_ride_request', '{\"offer_id\":33,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"searching_for_rider\"}', 0, '2026-12-02 20:35:02'),
('79d55946-0c75-486b-aa6c-f1db5af036e1', 29, '01a23060-8ee2-72e9-937d-874228fd3c8d', 'Ride requested', 'Your request BK-261201-7PVVQ has been sent.', 'dispatch', 'passenger.booking_request_submitted', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-11-30 22:52:44'),
('79dda585-3e16-45dd-8a1a-07868edce0c1', 28, NULL, 'Incident report resolved', 'We reviewed your incident report and recorded the outcome. Resolution: Test SOS for rider', 'complaint_resolved', NULL, NULL, 0, '2026-11-29 20:01:31'),
('7bb620de-0f2a-4748-aa3b-0abb0650018b', 28, '01a24f56-0a14-7b53-a0e6-9078537dac2d', 'Trip updated', 'Booking BK-261207-6HCML is now in progress.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"in_progress\"}', 0, '2026-12-06 23:15:59'),
('7bead45b-051f-4730-b38a-a01a70a29052', 28, '01a23a26-9caf-77eb-afbc-d5891552b69d', 'Ride request expired', 'You did not respond in time, so this request was removed.', 'dispatch', 'rider.ride_request_expired', '{\"offer_id\":31,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"searching_for_rider\"}', 0, '2026-12-02 20:26:06'),
('7c43dc5b-9bba-4856-a1d1-9d01e04529fa', NULL, '01a22a79-7c7a-7ab4-9f51-94e2468c919a', 'New ride booking', 'BK-261130-7PGW4: Lutac, Cebu, Central Visayas, 6037, Philippines to Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines.', 'dispatch', 'admin.new_ride_booking', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 1, '2026-11-29 19:22:14'),
('7d6333d8-21ab-4aa1-8078-c2eff1a79d8a', 29, '01a22b38-bcfe-7c5e-a100-3d35e7b3f6c8', 'Trip started', 'Your trip to Natalio Bacalso Avenue, Sangat, Cebu, Central Visayas, 6018, Philippines has started.', 'dispatch', 'passenger.trip_started', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"in_progress\"}', 0, '2026-11-29 22:52:34'),
('7e710e69-ae1c-4386-8e18-1b1c3a1b43be', 28, '01a23a0f-8ad2-7618-a411-9010f0c7ce98', 'Ride accepted', 'Head to the pickup point: Lutac, Cebu, Central Visayas, 6037, Philippines. Booking BK-261203-G2AOY.', 'dispatch', 'rider.ride_accepted_successfully', '{\"offer_id\":30,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-12-02 20:00:39'),
('7e9be143-ea35-4925-bd46-9195d820f4d7', 34, '01a24f09-b3f4-7a9f-8248-7815627284c8', 'Ride request expired', 'You did not respond in time, so this request was removed.', 'dispatch', 'rider.ride_request_expired', '{\"offer_id\":38,\"rider_id\":\"01a23fbd-2384-72f1-85ea-b33999e29def\",\"status\":\"searching_for_rider\"}', 0, '2026-12-06 21:46:26'),
('80aa44a9-c0c4-4312-9ee2-a71251c08255', 28, NULL, 'Your free trial has started', 'Your MIGO free trial is now active! You can accept up to 3 bookings per day for 3 days. Enjoy your ride with MIGO!', 'subscription_trial_started', NULL, NULL, 0, '2026-11-27 01:26:13'),
('8123fd34-a7a8-4028-812c-8a83c1d751aa', 32, '01a23539-426a-7083-81e2-471328e00043', 'Finding nearby riders...', 'Please wait while we connect you with an available rider.', 'dispatch', 'passenger.searching_for_rider', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-01 21:27:54'),
('81759f5a-8648-4ec6-92a2-7fbd243568f0', 29, '01a23060-8ee2-72e9-937d-874228fd3c8d', 'Rider Found!', 'Junjie Adlawan (ABC 1234) accepted your ride and is on the way.', 'dispatch', 'passenger.rider_found', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-11-30 22:52:57'),
('81d2501a-d579-446d-9fe3-ee69dc8bbf63', 28, '01a22b38-bcfe-7c5e-a100-3d35e7b3f6c8', 'NEW RIDE REQUEST!', 'Pickup 0 m away (about 1 min). Trip 17.5 km. Fare ₱185.00. Lutac, Cebu, Central Visayas, 6037, Philippines to Natalio Bacalso Avenue, Sangat, Cebu, Central Visayas, 6018, Philippines', 'dispatch', 'rider.new_ride_request', '{\"offer_id\":23,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"searching_for_rider\"}', 0, '2026-11-29 22:51:08'),
('81eb1ce0-3465-43bd-a40b-1336dd56c44a', 20, '2466ec72-358a-4dcf-b199-0fbfa2378b16', 'MigoWeather Alert: Posibleng matagalan', 'Malakas ang ulan o may weather advisory. Maaaring mas matagal ang biyahe. Posibleng madagdagan ng mga 6 minuto ang biyahe (trip BK-261127-XB5LM).', 'weather_alert', 'weather_eta', '{\"level\":\"warning\",\"extra_minutes\":6,\"reasons\":[\"May ulan o posibleng ulan sa susunod na oras.\",\"PAGASA: HEAVY RAIN\"]}', 0, '2026-12-02 16:20:03'),
('8279be66-7aed-4424-b88e-9affa368be22', NULL, NULL, 'SOS ALERT: passenger needs help', 'Diodana Sedemo pressed SOS on trip BK-261130-OHUBB (rider Junjie Adlawan, plate ABC 1234). Open it now.', 'incident_filed', NULL, '{\"url\":\"\\/admin\\/complaints\\/01a22c0a-b69d-7e6e-a947-2324b6aedeb5\"}', 1, '2026-11-30 02:40:29'),
('82fb026f-f1b1-455b-874c-212eeb442950', 29, '01a22a79-7c7a-7ab4-9f51-94e2468c919a', 'Finding nearby riders...', 'Please wait while we connect you with an available rider.', 'dispatch', 'passenger.searching_for_rider', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-11-29 19:22:14'),
('8376d7eb-fafc-4898-a374-64bffa7ef4c7', 34, '01a24f0a-e478-7d60-9a67-e0eb57406a2c', 'NEW RIDE REQUEST!', 'Pickup 0 m away (about 1 min). Trip 53.51 km. Fare ₱837.65. Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines to Ilaud, Tambooc, Bohol, Central Visayas, 6332, Philippines', 'dispatch', 'rider.new_ride_request', '{\"offer_id\":39,\"rider_id\":\"01a23fbd-2384-72f1-85ea-b33999e29def\",\"status\":\"searching_for_rider\"}', 0, '2026-12-06 21:47:23'),
('842b7122-cfcc-40b3-8ca0-0c2e914143f0', 28, '01a23a26-9caf-77eb-afbc-d5891552b69d', 'Ride request cancelled', 'This ride request is no longer available.', 'dispatch', 'rider.ride_request_cancelled', '{\"offer_id\":32,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"cancelled_by_passenger\"}', 0, '2026-12-02 20:29:50'),
('850907ef-cdbb-4d39-89d9-c40552e715d8', 10, '3438f81b-ad29-413b-ad27-2a0a9ac86335', 'Your rider is nearby', 'Carlo Assigned is almost at your pickup point.', 'dispatch', 'passenger.rider_approaching', '{\"offer_id\":null,\"rider_id\":\"01a21c42-aeec-7953-937c-d2f167edd9f3\",\"status\":\"rider_assigned\"}', 0, '2026-11-27 01:08:01'),
('85639b0e-d45d-40e7-bc58-86059dc3a0cb', NULL, '01a221cb-ee84-7851-999a-02c882c52aa3', 'Booking assigned', 'BK-261128-UR4XV was accepted by Junjie Adlawan.', 'dispatch', 'admin.booking_assigned', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 1, '2026-11-28 02:55:48'),
('8588df07-3611-4e35-bd14-651a13feda27', NULL, '01a24f0a-e478-7d60-9a67-e0eb57406a2c', 'New ride booking', 'BK-261207-PDLZB: Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines to Ilaud, Tambooc, Bohol, Central Visayas, 6332, Philippines.', 'dispatch', 'admin.new_ride_booking', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-06 21:47:23'),
('85b5013f-b8bb-4784-9da9-06ccbc15b9fa', 20, '2466ec72-358a-4dcf-b199-0fbfa2378b16', 'MigoWeather Alert: Posibleng matagalan', 'Malakas ang ulan o may weather advisory. Maaaring mas matagal ang biyahe. Posibleng madagdagan ng mga 6 minuto ang biyahe (trip BK-261127-XB5LM).', 'weather_alert', 'weather_eta', '{\"level\":\"warning\",\"extra_minutes\":6,\"reasons\":[\"PAGASA: HEAVY RAIN\"]}', 0, '2026-12-04 03:45:02'),
('85c7c4c9-74e5-4e52-aec2-476e8d36a812', 31, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 'Ride requested', 'Your request BK-261202-ASD53 has been sent.', 'dispatch', 'passenger.booking_request_submitted', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-01 18:45:17'),
('86248cfe-41a3-44ee-a397-23a36b1f6adf', NULL, '01a221cb-ee84-7851-999a-02c882c52aa3', 'New ride booking', 'BK-261128-UR4XV: Lutac, Cebu, Central Visayas, 6037, Philippines to Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines.', 'dispatch', 'admin.new_ride_booking', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 1, '2026-11-28 02:55:42'),
('866f49ce-39b9-4059-802e-f0ec69e02146', 34, NULL, 'Free trial ending soon', 'Your MIGO free trial will expire soon. Subscribe to continue receiving passenger bookings.', 'subscription_trial_expiring', NULL, NULL, 0, '2026-12-05 03:35:01'),
('86945eaa-6138-445f-bae7-26f044d52a5d', 28, '01a23060-8ee2-72e9-937d-874228fd3c8d', 'NEW RIDE REQUEST!', 'Pickup 0 m away (about 1 min). Trip 23.79 km. Fare ₱247.90. Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines to Saremaa, Pahina Central, Duljo Fatima, Cebu City, Central Visayas, 6000, Philippines', 'dispatch', 'rider.new_ride_request', '{\"offer_id\":26,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"searching_for_rider\"}', 0, '2026-11-30 22:52:44'),
('8695a9dc-575b-41c2-80b9-2d05f8065dba', 29, '01a24f56-0a14-7b53-a0e6-9078537dac2d', 'Your rider is nearby', 'Junjie Adlawan is almost at your pickup point.', 'dispatch', 'passenger.rider_approaching', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-12-06 23:11:47'),
('8799ee1f-e584-4958-9b36-1743ca7f411c', 29, '01a23fd7-a4f4-763d-b3e1-c66b41ef76c3', 'Trip started', 'Your trip to SM Seaside, SRP Shared Pedestrian Bike Lane, SM Seaside City Cebu, Duljo Fatima, Cebu City, Central Visayas, 6000, Philippines has started.', 'dispatch', 'passenger.trip_started', '{\"offer_id\":null,\"rider_id\":\"01a23fbd-2384-72f1-85ea-b33999e29def\",\"status\":\"in_progress\"}', 0, '2026-12-03 22:58:05'),
('8886a951-8caf-4455-b41a-bc8a05d61cf1', NULL, '01a24f09-b3f4-7a9f-8248-7815627284c8', 'Booking cancelled', 'BK-261207-SLX53 was cancelled: cancelled by the passenger', 'dispatch', 'admin.booking_cancelled', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"cancelled_by_passenger\"}', 0, '2026-12-06 21:47:00'),
('8add0a3c-090a-44d8-8ca6-e34910ebe498', 33, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 'Ride requested', 'Your request BK-261207-7GSXW has been sent.', 'dispatch', 'passenger.booking_request_submitted', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-06 17:20:28'),
('8b2cbab3-d7b5-4506-aebb-ed1c148a4968', NULL, NULL, 'New complaint', 'Liza Garcia sent a complaint.', 'complaint_filed', NULL, '{\"url\":\"\\/admin\\/complaints\\/01a21c42-b3d4-7ac0-871d-ed793fa5d676\"}', 1, '2026-11-21 20:07:43'),
('8b9bc293-8f36-4818-a554-a2ffb0041cf9', NULL, '01a24f0c-0e95-74a3-a834-50a9fac7315a', 'Booking cancelled', 'BK-261207-4QEVM was cancelled: cancelled by the passenger', 'dispatch', 'admin.booking_cancelled', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"cancelled_by_passenger\"}', 0, '2026-12-06 21:50:41'),
('8c011ce2-b358-4db3-8dba-10418454a54b', 29, '01a23fd4-b174-7a08-9956-f003f573efc9', 'Finding nearby riders...', 'Please wait while we connect you with an available rider.', 'dispatch', 'passenger.searching_for_rider', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-03 22:53:53'),
('8c55bcb6-9736-45cb-a764-2f70ab1a649c', 29, NULL, 'Incident report resolved', 'We reviewed your incident report and recorded the outcome. Resolution: testing SOS', 'complaint_resolved', NULL, NULL, 0, '2026-11-29 19:40:00'),
('8cb1cd2d-8c53-41ed-b781-56cab48e4d9f', NULL, NULL, 'SOS ALERT: rider needs help', 'Rider Junjie Adlawan (plate ABC 1234) pressed SOS on trip BK-261207-6HCML with passenger Diodana Sedemo. Open it now.', 'incident_filed', NULL, '{\"url\":\"\\/admin\\/complaints\\/01a24f58-6545-7d37-8dd9-872a8a0acafd\"}', 0, '2026-12-06 23:12:02'),
('8d455a3d-c845-479e-b439-a0584c08572e', 28, '01a22c09-6c9a-7c83-8300-0639672e7100', 'Trip updated', 'Booking BK-261130-OHUBB is now completed.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"completed\"}', 0, '2026-11-30 02:50:57'),
('8da52f7d-5d11-48c1-b29b-8362550787b7', 28, '01a22b38-bcfe-7c5e-a100-3d35e7b3f6c8', 'Trip updated', 'Booking BK-261130-49JA8 is now in progress.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"in_progress\"}', 0, '2026-11-29 22:52:34'),
('8e4d5e3c-4720-49bc-80bb-3bf90a3d48e7', 31, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 'Trip started', 'Your trip to ARC Towers Suite 1903, Natalio Bacalso Avenue, Laguna, San Nicolas Proper, Calamba, Cebu City, Central Visayas, 6000, Philippines has started.', 'dispatch', 'passenger.trip_started', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"in_progress\"}', 0, '2026-12-01 18:47:55'),
('8e5345c6-1ccc-42ef-a2c7-0bb685872074', 28, NULL, 'Incident report rejected', 'Your incident report was not accepted. Reason: no reason', 'complaint_rejected', NULL, NULL, 0, '2026-11-30 22:54:07'),
('8ee409aa-74b9-497d-9e4d-05abebe0cb7d', 28, '01a24f3a-ad47-773f-acf8-c3cdf9e893fc', 'NEW RIDE REQUEST!', 'Pickup 0 m away (about 1 min). Trip 3.47 km. Fare ₱44.70. Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines to Natalio Bacalso Avenue, North Poblacion, Tuyan, Naga, Cebu, Central Visayas, 6037, Philippines', 'dispatch', 'rider.new_ride_request', '{\"offer_id\":41,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"searching_for_rider\"}', 0, '2026-12-06 22:41:56'),
('8ef19de3-cb34-41dc-968b-3bacb958f918', 33, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 'Rider Found!', 'Dana Sedemo (LMN 123) accepted your ride and is on the way.', 'dispatch', 'passenger.rider_found', '{\"offer_id\":null,\"rider_id\":\"01a23fbd-2384-72f1-85ea-b33999e29def\",\"status\":\"rider_assigned\"}', 0, '2026-12-06 17:21:06'),
('9034edf7-e7ae-4d32-8f4e-042089d8710b', 11, '2466ec72-358a-4dcf-b199-0fbfa2378b16', 'MigoWeather Alert: Posibleng matagalan', 'Malakas ang ulan o may weather advisory. Maaaring mas matagal ang biyahe. Posibleng madagdagan ng mga 6 minuto ang biyahe (trip BK-261127-XB5LM).', 'weather_alert', 'weather_eta', '{\"level\":\"warning\",\"extra_minutes\":6,\"reasons\":[\"PAGASA: HEAVY RAIN\"]}', 0, '2026-12-04 02:40:03'),
('9116ab19-91be-48b0-8c8c-84972922dbd8', 28, '01a23060-8ee2-72e9-937d-874228fd3c8d', 'Trip updated', 'Booking BK-261201-7PVVQ is now rider arrived.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_arrived\"}', 0, '2026-12-01 00:03:11'),
('9200291a-e9f0-4b2d-b6e6-38b8e005e304', 29, '01a22b38-bcfe-7c5e-a100-3d35e7b3f6c8', 'Your rider has arrived', 'Your rider has arrived at your pickup location.', 'dispatch', 'passenger.rider_arrived', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_arrived\"}', 0, '2026-11-29 22:51:58'),
('921b82ed-b69f-4d38-a25b-6e68732182bd', 28, '01a23a26-9caf-77eb-afbc-d5891552b69d', 'NEW RIDE REQUEST!', 'Pickup 0 m away (about 1 min). Trip 7.24 km. Fare ₱82.40. Lutac, Cebu, Central Visayas, 6037, Philippines to Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines', 'dispatch', 'rider.new_ride_request', '{\"offer_id\":32,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"searching_for_rider\"}', 0, '2026-12-02 20:29:28'),
('9271767b-4c97-402a-87dc-9666ba9df704', 29, '01a22c08-1968-7220-a74a-259e32e4b473', 'Ride requested', 'Your request BK-261130-2G2A1 has been sent.', 'dispatch', 'passenger.booking_request_submitted', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-11-30 02:37:38'),
('92ab9a9a-8941-4bb1-81ee-4975cf419dd6', NULL, NULL, 'SOS ALERT: rider needs help', 'Rider Junjie Adlawan (plate ABC 1234) pressed SOS on trip BK-261201-7PVVQ with passenger Diodana Sedemo. Open it now.', 'incident_filed', NULL, '{\"url\":\"\\/admin\\/complaints\\/01a23060-d5e4-7e49-a9fe-6c7f3f0cc06f\"}', 1, '2026-11-30 22:53:02'),
('92e3d857-e970-4b53-b999-d33c6eb0cf8d', NULL, '01a23fd7-a4f4-763d-b3e1-c66b41ef76c3', 'New ride booking', 'BK-261204-KCMBP: Lutac, Cebu, Central Visayas, 6037, Philippines to SM Seaside, SRP Shared Pedestrian Bike Lane, SM Seaside City Cebu, Duljo Fatima, Cebu City, Central Visayas, 6000, Philippines.', 'dispatch', 'admin.new_ride_booking', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 1, '2026-12-03 22:57:06'),
('93d8bd08-f37d-4152-80aa-71bba4bbd4bc', 28, NULL, 'Orientation completed', 'You completed the Migo rider orientation.', 'rider_orientation_completed', NULL, NULL, 0, '2026-11-27 01:25:43'),
('95082da5-693f-46f1-a531-47b1f5491a7b', NULL, '01a234a6-6599-7876-abfd-7de42e5beb95', 'Booking cancelled', 'BK-261202-JHOV5 was cancelled: cancelled by the passenger', 'dispatch', 'admin.booking_cancelled', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"cancelled_by_passenger\"}', 1, '2026-12-01 21:25:01'),
('95e122ca-38c9-49fb-b7db-68087ba2af2f', 28, '01a23539-426a-7083-81e2-471328e00043', 'NEW RIDE REQUEST!', 'Pickup 5 m away (about 1 min). Trip 28.31 km. Fare ₱293.10. Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines to Cebu I.T. Park, Kasambagan, Cebu City, Central Visayas, 6000, Philippines', 'dispatch', 'rider.new_ride_request', '{\"offer_id\":28,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"searching_for_rider\"}', 0, '2026-12-01 21:27:54'),
('968b86ce-5e5e-4a29-9b2e-0f0887aaa736', NULL, NULL, 'SOS cancelled by the passenger', 'Diodana Sedemo says the SOS on trip BK-261130-7PGW4 was a false alarm. Please confirm they are safe, then close the incident report.', 'incident_filed', NULL, '{\"url\":\"\\/admin\\/complaints\\/01a22a89-07bb-74a3-a1dd-564d2540ef99\"}', 1, '2026-11-29 19:39:38'),
('97ad55f7-c142-402e-afb8-898c4909240f', NULL, '01a24f56-0a14-7b53-a0e6-9078537dac2d', 'Booking assigned', 'BK-261207-6HCML was accepted by Junjie Adlawan.', 'dispatch', 'admin.booking_assigned', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-12-06 23:11:45'),
('9a5e1ec0-b659-4cdd-8aa1-ff925396b5e9', 34, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 'Trip updated', 'Booking BK-261207-7GSXW is now completed.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a23fbd-2384-72f1-85ea-b33999e29def\",\"status\":\"completed\"}', 0, '2026-12-06 21:40:46'),
('9a8c9d99-cd9f-4927-bc8a-c1a7ab200808', 35, NULL, 'Application approved', 'Your online application has been approved. Next, visit the Migo office for face-to-face document verification. You can accept bookings only after final accreditation.', 'rider_approved', NULL, NULL, 0, '2026-12-06 23:19:53'),
('9ac51d23-11e2-48a7-92cb-9953f7063c51', 28, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 'Trip updated', 'Booking BK-261202-ASD53 is now completed.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"completed\"}', 0, '2026-12-01 18:58:44'),
('9b66c79f-bd28-4994-8db0-a9c5261b5dfb', 29, '01a24f56-0a14-7b53-a0e6-9078537dac2d', 'Rider Found!', 'Junjie Adlawan (ABC 1234) accepted your ride and is on the way.', 'dispatch', 'passenger.rider_found', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-12-06 23:11:45'),
('9c0ef36c-16b5-4ab4-b4e6-2861b915896b', 28, '01a22a79-7c7a-7ab4-9f51-94e2468c919a', 'Trip updated', 'Booking BK-261130-7PGW4 is now in progress.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"in_progress\"}', 0, '2026-11-29 19:22:58'),
('9c8b068e-3183-4de2-b2d6-e6c59700dbdd', NULL, NULL, 'SOS cancelled by the passenger', 'Diodana Sedemo says the SOS on trip BK-261130-7PGW4 was a false alarm. Please confirm they are safe, then close the incident report.', 'incident_filed', NULL, '{\"url\":\"\\/admin\\/complaints\\/01a22a7a-37cd-754b-9409-66ffe14dd856\"}', 1, '2026-11-29 19:28:55'),
('9cba1ff7-58c5-404b-840d-d2f41f3891f7', 33, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 'Your rider has arrived', 'Your rider has arrived at your pickup location.', 'dispatch', 'passenger.rider_arrived', '{\"offer_id\":null,\"rider_id\":\"01a23fbd-2384-72f1-85ea-b33999e29def\",\"status\":\"rider_arrived\"}', 0, '2026-12-06 17:30:26'),
('9d55d6e2-505f-43ef-90df-0600a0febb5a', 28, '01a23539-426a-7083-81e2-471328e00043', 'Ride accepted', 'Head to the pickup point: Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines. Booking BK-261202-H6PCF.', 'dispatch', 'rider.ride_accepted_successfully', '{\"offer_id\":28,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-12-01 21:28:03'),
('9dc5e292-2060-49e6-bdd1-4f8048c5b360', NULL, NULL, 'New support request', 'Juan Dela Cruz sent a support request.', 'support_filed', NULL, '{\"url\":\"\\/admin\\/complaints\\/01a21c42-b3d9-7ee1-bed2-502c378b574e\"}', 1, '2026-11-25 23:07:43'),
('9f5f2920-aad6-48f7-a59d-2476fd03bb4b', 34, NULL, 'Motorcycle inspection: Passed', 'Your motorcycle passed inspection.', 'rider_inspection_passed', NULL, NULL, 0, '2026-12-03 22:51:22'),
('9f9dab48-c685-4306-94e9-68bf7d16d764', 10, '01a221cb-3d15-72fd-be71-1b81666073c5', 'Finding nearby riders...', 'Please wait while we connect you with an available rider.', 'dispatch', 'passenger.searching_for_rider', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-11-28 02:54:57'),
('9fb6efb8-29fc-4f69-ae21-2511b5b38c1e', 29, '01a22b38-bcfe-7c5e-a100-3d35e7b3f6c8', 'Finding nearby riders...', 'Please wait while we connect you with an available rider.', 'dispatch', 'passenger.searching_for_rider', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-11-29 22:51:08'),
('a185be68-0edf-4418-8069-e08407e86c59', 29, '01a22c08-1968-7220-a74a-259e32e4b473', 'Finding nearby riders...', 'Please wait while we connect you with an available rider.', 'dispatch', 'passenger.searching_for_rider', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-11-30 02:37:38'),
('a194a9fd-26fa-4844-99d6-e044a9dddb5f', 33, '01a24f0a-e478-7d60-9a67-e0eb57406a2c', 'Finding nearby riders...', 'Please wait while we connect you with an available rider.', 'dispatch', 'passenger.searching_for_rider', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-06 21:47:23'),
('a22e0b9b-967c-4451-b4fe-360341498c60', 34, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 'Ride accepted', 'Head to the pickup point: Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines. Booking BK-261207-7GSXW.', 'dispatch', 'rider.ride_accepted_successfully', '{\"offer_id\":37,\"rider_id\":\"01a23fbd-2384-72f1-85ea-b33999e29def\",\"status\":\"rider_assigned\"}', 0, '2026-12-06 17:21:06'),
('a3dec5df-b2b9-481e-b525-330c3b197daa', 28, '01a22c09-6c9a-7c83-8300-0639672e7100', 'NEW RIDE REQUEST!', 'Pickup 0 m away (about 1 min). Trip 9.89 km. Fare ₱108.90. Lutac, Cebu, Central Visayas, 6037, Philippines to Villordon Street, Poblacion Ward Ⅰ, Calajo-an, Minglanilla, Cebu, Central Visayas, 6064, Philippines', 'dispatch', 'rider.new_ride_request', '{\"offer_id\":25,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"searching_for_rider\"}', 0, '2026-11-30 02:39:04'),
('a49425eb-75b9-4579-92cf-85b607c3de8b', 28, '01a221cb-ee84-7851-999a-02c882c52aa3', 'Ride accepted', 'Head to the pickup point: Lutac, Cebu, Central Visayas, 6037, Philippines. Booking BK-261128-UR4XV.', 'dispatch', 'rider.ride_accepted_successfully', '{\"offer_id\":21,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-11-28 02:55:48'),
('a4cd14f2-31c7-4b84-b986-8e210f4000e4', 28, '01a23539-426a-7083-81e2-471328e00043', 'Trip updated', 'Booking BK-261202-H6PCF is now rider arrived.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_arrived\"}', 0, '2026-12-01 21:36:39'),
('a51568ea-965a-455e-b7f7-9497091d5b46', 34, NULL, 'Orientation completed', 'You completed the Migo rider orientation.', 'rider_orientation_completed', NULL, NULL, 0, '2026-12-03 22:50:56'),
('a5ecb2bf-29f6-446a-8e97-a55b7e871ea5', NULL, '01a22a5f-bce8-7f8d-aadf-75f66077bfb7', 'Booking cancelled', 'BK-261130-3S5ME was cancelled: cancelled by the passenger', 'dispatch', 'admin.booking_cancelled', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"cancelled_by_passenger\"}', 1, '2026-11-29 18:54:50'),
('a8340ea7-09ab-4945-b7af-b51dce289272', 28, '01a24f3a-ad47-773f-acf8-c3cdf9e893fc', 'Ride accepted', 'Head to the pickup point: Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines. Booking BK-261207-FZNEK.', 'dispatch', 'rider.ride_accepted_successfully', '{\"offer_id\":41,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-12-06 22:42:02'),
('a8b1fe9c-a8b6-41a7-83f1-1b0d773c1b0a', NULL, '01a24f56-0a14-7b53-a0e6-9078537dac2d', 'New ride booking', 'BK-261207-6HCML: Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines to Poblacion I, Carcar, Cebu, Central Visayas, 6019, Philippines.', 'dispatch', 'admin.new_ride_booking', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-06 23:09:28'),
('a8c462c3-4ff2-49fb-a88b-3b060888abb1', 28, '01a23a0f-8ad2-7618-a411-9010f0c7ce98', 'Trip updated', 'Booking BK-261203-G2AOY is now in progress.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"in_progress\"}', 0, '2026-12-02 20:12:57'),
('a8d88884-1af6-4ae6-875e-c2f48615681e', NULL, '01a22c09-6c9a-7c83-8300-0639672e7100', 'Booking assigned', 'BK-261130-OHUBB was accepted by Junjie Adlawan.', 'dispatch', 'admin.booking_assigned', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 1, '2026-11-30 02:39:10'),
('a9d74b8d-3f65-43dc-84c7-bec1f6cd3474', 28, NULL, 'Free trial ending soon', 'Your MIGO free trial will expire soon. Subscribe to continue receiving passenger bookings.', 'subscription_trial_expiring', NULL, NULL, 0, '2026-11-29 18:30:01'),
('a9fbe1fb-c64b-425e-bcb3-531cd9d4aee4', NULL, '3438f81b-ad29-413b-ad27-2a0a9ac86335', 'Booking cancelled', 'BK-261127-QCGUS was cancelled: cancelled by the passenger', 'dispatch', 'admin.booking_cancelled', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"cancelled_by_passenger\"}', 1, '2026-11-28 02:54:16'),
('aa62ee95-1a31-416d-bb89-53cb36b67ede', 14, NULL, 'Application approved', 'Your online application has been approved. Next, visit the Migo office for face-to-face document verification. You can accept bookings only after final accreditation.', 'rider_approved', NULL, NULL, 0, '2026-11-30 22:13:43'),
('aa6555bf-1150-4040-83ae-219312b852a6', 28, '01a24f56-0a14-7b53-a0e6-9078537dac2d', 'Ride accepted', 'Head to the pickup point: Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines. Booking BK-261207-6HCML.', 'dispatch', 'rider.ride_accepted_successfully', '{\"offer_id\":42,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-12-06 23:11:45'),
('ac1a767c-fa9d-4447-a74c-c02120acd56e', 11, '2466ec72-358a-4dcf-b199-0fbfa2378b16', 'MigoWeather Alert: Posibleng matagalan', 'Malakas ang ulan o may weather advisory. Maaaring mas matagal ang biyahe. Posibleng madagdagan ng mga 6 minuto ang biyahe (trip BK-261127-XB5LM).', 'weather_alert', 'weather_eta', '{\"level\":\"warning\",\"extra_minutes\":6,\"reasons\":[\"May ulan o posibleng ulan sa susunod na oras.\",\"PAGASA: HEAVY RAIN\"]}', 0, '2026-12-02 16:20:03'),
('ac30a81b-5e2c-455f-b562-f0aab7bd4b10', 10, '01a221cb-ee84-7851-999a-02c882c52aa3', 'Trip completed', 'Fare ₱65.92. Please rate your rider.', 'dispatch', 'passenger.trip_completed', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"completed\"}', 0, '2026-11-28 04:42:51'),
('ad4e9006-9552-4b68-8cf1-97a2de64bb73', 28, '01a221cb-ee84-7851-999a-02c882c52aa3', 'Trip updated', 'Booking BK-261128-UR4XV is now rider arrived.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_arrived\"}', 0, '2026-11-28 02:56:19'),
('ae1c7518-1df6-49cc-a032-acd2c7478c41', 29, '01a22a79-7c7a-7ab4-9f51-94e2468c919a', 'Your rider is nearby', 'Junjie Adlawan is almost at your pickup point.', 'dispatch', 'passenger.rider_approaching', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-11-29 19:22:21'),
('ae9e2cf7-8701-45fc-9535-17015d469a44', NULL, NULL, 'New complaint', 'Maria Santos sent a complaint.', 'complaint_filed', NULL, '{\"url\":\"\\/admin\\/complaints\\/01a21c42-b3d3-7c41-970f-c95b262ecda9\"}', 1, '2026-11-24 01:07:43'),
('b13d5764-8fe8-48f2-85a4-f58f5a74e1c2', 29, '01a22a79-7c7a-7ab4-9f51-94e2468c919a', 'Rider Found!', 'Junjie Adlawan (ABC 1234) accepted your ride and is on the way.', 'dispatch', 'passenger.rider_found', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-11-29 19:22:19'),
('b161f62b-d344-4b32-b157-41aa09e1f320', 28, '01a24f56-0a14-7b53-a0e6-9078537dac2d', 'NEW RIDE REQUEST!', 'Pickup 0 m away (about 1 min). Trip 22.38 km. Fare ₱233.80. Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines to Poblacion I, Carcar, Cebu, Central Visayas, 6019, Philippines', 'dispatch', 'rider.new_ride_request', '{\"offer_id\":42,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"searching_for_rider\"}', 0, '2026-12-06 23:11:36'),
('b2198d68-5752-4e38-8c46-bbce1820cc55', 28, '01a221cb-ee84-7851-999a-02c882c52aa3', 'Trip updated', 'Booking BK-261128-UR4XV is now in progress.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"in_progress\"}', 0, '2026-11-28 03:30:22'),
('b261e0c0-8a83-49ee-b9df-9b2afd044c14', 28, '01a22a79-7c7a-7ab4-9f51-94e2468c919a', 'Ride accepted', 'Head to the pickup point: Lutac, Cebu, Central Visayas, 6037, Philippines. Booking BK-261130-7PGW4.', 'dispatch', 'rider.ride_accepted_successfully', '{\"offer_id\":22,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-11-29 19:22:19'),
('b355b556-c207-4889-805c-5bc7e032e2b0', 29, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', 'Ride requested', 'Your request BK-261203-RFGVW has been sent.', 'dispatch', 'passenger.booking_request_submitted', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-02 20:50:48'),
('b4d777ab-c54e-4bcb-926d-4be041fb34e6', NULL, '01a23537-66df-7fdb-9649-755d5a9b33c1', 'New ride booking', 'BK-261202-6FXS3: Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines to ARC Towers Suite 1903, Natalio Bacalso Avenue, Laguna, San Nicolas Proper, Calamba, Cebu City, Central Visayas, 6000, Philippines.', 'dispatch', 'admin.new_ride_booking', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 1, '2026-12-01 21:25:53'),
('b5dfbba6-4321-43bf-810e-a4dbd0c93639', NULL, '01a23fd4-b174-7a08-9956-f003f573efc9', 'New ride booking', 'BK-261204-NVNI0: Lutac, Cebu, Central Visayas, 6037, Philippines to McVill, Poblacion Ward Ⅱ, Tulay, Minglanilla, Cebu, Central Visayas, 6064, Philippines.', 'dispatch', 'admin.new_ride_booking', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 1, '2026-12-03 22:53:53'),
('b7062a26-0f39-4a35-a7c5-5101c0adf4ba', 29, '01a24f3a-ad47-773f-acf8-c3cdf9e893fc', 'Trip started', 'Your trip to Natalio Bacalso Avenue, North Poblacion, Tuyan, Naga, Cebu, Central Visayas, 6037, Philippines has started.', 'dispatch', 'passenger.trip_started', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"in_progress\"}', 0, '2026-12-06 22:42:09'),
('b7d9a84b-14a8-4d2f-8867-7d2dd74b1aa1', NULL, NULL, 'New complaint', 'Ana Lopez sent a complaint.', 'complaint_filed', NULL, '{\"url\":\"\\/admin\\/complaints\\/01a21c42-b3d7-7316-8d1f-a775a2a860b5\"}', 1, '2026-11-22 00:07:43'),
('b7eeb144-5d12-4c33-84ed-0a7c6df2db5a', 28, '01a22c09-6c9a-7c83-8300-0639672e7100', 'Trip updated', 'Booking BK-261130-OHUBB is now rider arrived.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_arrived\"}', 0, '2026-11-30 02:39:28'),
('b88dae0e-8398-4ffb-9b00-57f2524a0899', 34, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 'Trip updated', 'Booking BK-261207-7GSXW is now rider arrived.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a23fbd-2384-72f1-85ea-b33999e29def\",\"status\":\"rider_arrived\"}', 0, '2026-12-06 17:30:26'),
('b99e4b1d-c3d2-4563-81b2-e83cae03d22e', 28, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 'NEW RIDE REQUEST!', 'Pickup 6 m away (about 1 min). Trip 23.3 km. Fare ₱243.00. Cebu South Road, South Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines to ARC Towers Suite 1903, Natalio Bacalso Avenue, Laguna, San Nicolas Proper, Calamba, Cebu City, Central Visayas, 6000, Philippines', 'dispatch', 'rider.new_ride_request', '{\"offer_id\":27,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"searching_for_rider\"}', 0, '2026-12-01 18:45:17'),
('bb6e515d-5d1a-4493-85f3-217821029439', 28, '01a24f3a-ad47-773f-acf8-c3cdf9e893fc', 'Trip updated', 'Booking BK-261207-FZNEK is now completed.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"completed\"}', 0, '2026-12-06 22:42:16'),
('bbdbdf79-b9de-4b61-9edd-5a516f1496e5', 29, '01a23fd7-a4f4-763d-b3e1-c66b41ef76c3', 'Finding nearby riders...', 'Please wait while we connect you with an available rider.', 'dispatch', 'passenger.searching_for_rider', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-03 22:57:06'),
('bc484b9f-7e37-4289-a536-0f108aaf3810', 28, '01a24f3a-ad47-773f-acf8-c3cdf9e893fc', 'Trip updated', 'Booking BK-261207-FZNEK is now in progress.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"in_progress\"}', 0, '2026-12-06 22:42:09'),
('bcfa79db-6429-4f6a-b4dd-7c912cc042f0', 34, '01a23fd7-a4f4-763d-b3e1-c66b41ef76c3', 'Trip updated', 'Booking BK-261204-KCMBP is now completed.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a23fbd-2384-72f1-85ea-b33999e29def\",\"status\":\"completed\"}', 0, '2026-12-03 22:58:08'),
('bdea276d-b08c-4635-9605-958295b41b16', 28, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 'Ride accepted', 'Head to the pickup point: Cebu South Road, South Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines. Booking BK-261202-ASD53.', 'dispatch', 'rider.ride_accepted_successfully', '{\"offer_id\":27,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-12-01 18:45:24'),
('be091176-65bb-4f70-a22a-2ae8134e1305', 20, '2466ec72-358a-4dcf-b199-0fbfa2378b16', 'UlanAlert: Posibleng matagalan', 'Malakas ang ulan o may weather advisory. Maaaring mas matagal ang biyahe. Posibleng madagdagan ng mga 3 minuto ang biyahe (trip BK-261127-XB5LM).', 'weather_alert', 'weather_eta', '{\"level\":\"warning\",\"extra_minutes\":3,\"reasons\":[\"PAGASA: HEAVY RAIN\"]}', 0, '2026-12-01 19:00:01'),
('be6d344d-fd71-461e-bb4f-0da389be3dc5', 28, NULL, 'Application approved', 'Your online application has been approved. Next, visit the Migo office for face-to-face document verification. You can accept bookings only after final accreditation.', 'rider_approved', NULL, NULL, 0, '2026-11-27 01:25:10'),
('beadd67a-fe6a-4ec6-8c40-89734f3d014e', 28, '01a23539-426a-7083-81e2-471328e00043', 'MigoWeather Alert: Posibleng matagalan', 'Malakas ang ulan o may weather advisory. Maaaring mas matagal ang biyahe. Posibleng madagdagan ng mga 14 minuto ang biyahe (trip BK-261202-H6PCF).', 'weather_alert', 'weather_eta', '{\"level\":\"warning\",\"extra_minutes\":14,\"reasons\":[\"PAGASA: HEAVY RAIN\"]}', 0, '2026-12-02 16:20:03'),
('bfec526f-2caa-4a5f-859b-8c5889ef2534', 11, '2466ec72-358a-4dcf-b199-0fbfa2378b16', 'UlanAlert: Posibleng matagalan', 'Malakas ang ulan o may weather advisory. Maaaring mas matagal ang biyahe. Posibleng madagdagan ng mga 3 minuto ang biyahe (trip BK-261127-XB5LM).', 'weather_alert', 'weather_eta', '{\"level\":\"warning\",\"extra_minutes\":3,\"reasons\":[\"PAGASA: HEAVY RAIN\"]}', 0, '2026-12-01 19:00:01'),
('c1324810-3850-47f9-be30-90da72bc8654', 34, '01a23fd7-a4f4-763d-b3e1-c66b41ef76c3', 'Trip updated', 'Booking BK-261204-KCMBP is now in progress.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a23fbd-2384-72f1-85ea-b33999e29def\",\"status\":\"in_progress\"}', 0, '2026-12-03 22:58:05'),
('c13f07fa-f818-4b4b-afb5-a12f99f4211b', 20, '2466ec72-358a-4dcf-b199-0fbfa2378b16', 'MigoWeather Alert: Posibleng matagalan', 'Malakas ang ulan o may weather advisory. Maaaring mas matagal ang biyahe. Posibleng madagdagan ng mga 6 minuto ang biyahe (trip BK-261127-XB5LM).', 'weather_alert', 'weather_eta', '{\"level\":\"warning\",\"extra_minutes\":6,\"reasons\":[\"May ulan o posibleng ulan sa susunod na oras.\",\"PAGASA: HEAVY RAIN\"]}', 0, '2026-12-02 19:55:02'),
('c16c2c98-ca8c-4b1b-9afc-7e42bc7e5983', 28, '01a22b38-bcfe-7c5e-a100-3d35e7b3f6c8', 'Trip updated', 'Booking BK-261130-49JA8 is now rider arrived.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_arrived\"}', 0, '2026-11-29 22:51:58'),
('c27ced03-a402-4708-8e07-19db200c73c5', 20, '2466ec72-358a-4dcf-b199-0fbfa2378b16', 'MigoWeather Alert: Posibleng matagalan', 'Malakas ang ulan o may weather advisory. Maaaring mas matagal ang biyahe. Posibleng madagdagan ng mga 6 minuto ang biyahe (trip BK-261127-XB5LM).', 'weather_alert', 'weather_eta', '{\"level\":\"warning\",\"extra_minutes\":6,\"reasons\":[\"May ulan o posibleng ulan sa susunod na oras.\",\"PAGASA: HEAVY RAIN\"]}', 0, '2026-12-02 16:55:02'),
('c2d774de-460a-4c90-846a-c194d9832ab5', NULL, '01a22a5f-bce8-7f8d-aadf-75f66077bfb7', 'New ride booking', 'BK-261130-3S5ME: Lutac, Cebu, Central Visayas, 6037, Philippines to South Poblacion, Na-alad, Naga, Cebu, Central Visayas, 6037, Philippines.', 'dispatch', 'admin.new_ride_booking', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 1, '2026-11-29 18:54:07');
INSERT INTO `notifications` (`id`, `user_id`, `booking_id`, `title`, `message`, `notification_type`, `event`, `data`, `is_read`, `created_at`) VALUES
('c32846b6-da57-4789-a518-97eda2cb7d9b', 29, '01a24f3a-ad47-773f-acf8-c3cdf9e893fc', 'Finding nearby riders...', 'Please wait while we connect you with an available rider.', 'dispatch', 'passenger.searching_for_rider', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-06 22:39:35'),
('c34063dc-bf75-4608-a4f0-cf6d49a45c0a', 10, '01a221cb-ee84-7851-999a-02c882c52aa3', 'Finding nearby riders...', 'Please wait while we connect you with an available rider.', 'dispatch', 'passenger.searching_for_rider', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-11-28 02:55:42'),
('c5b8dd59-8146-4614-a02a-5ca10f08592f', NULL, NULL, 'Subscription payment received', 'Dana Sedemo paid ₱599.00 for the Basic plan.', 'subscription_payment_received', NULL, '{\"url\":\"\\/admin\\/subscriptions?tab=payments\"}', 1, '2026-12-06 17:46:52'),
('c5dba12f-5a6e-4acb-8a6c-2356c7ac9439', 29, '01a23a0f-8ad2-7618-a411-9010f0c7ce98', 'Trip started', 'Your trip to South Poblacion, Tinaan, Naga, Cebu, Central Visayas, 6037, Philippines has started.', 'dispatch', 'passenger.trip_started', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"in_progress\"}', 0, '2026-12-02 20:12:57'),
('c63872b0-2246-462a-9d70-79ceffd87d3b', 14, NULL, 'Document verification: Failed', 'Your documents did not pass verification. No uploaded files', 'rider_documents_failed', NULL, NULL, 0, '2026-11-30 22:29:59'),
('c6b413ff-bdad-4097-8669-1dc2b441b427', 28, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', 'Trip updated', 'Booking BK-261203-RFGVW is now rider arrived.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_arrived\"}', 0, '2026-12-02 20:55:44'),
('c6d91456-9e88-4082-8838-331e65e9657c', 29, '01a23a0e-23be-7697-b87f-b1fee19d6162', 'Finding nearby riders...', 'Please wait while we connect you with an available rider.', 'dispatch', 'passenger.searching_for_rider', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-02 19:58:54'),
('c8276045-3a02-420f-89a8-cc7cf7efe13e', 10, '01a221cb-ee84-7851-999a-02c882c52aa3', 'Rider Found!', 'Junjie Adlawan (ABC 1234) accepted your ride and is on the way.', 'dispatch', 'passenger.rider_found', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-11-28 02:55:48'),
('c84d4ef5-dee7-4446-ae37-1e89aa65cd8b', NULL, '01a24f3a-ad47-773f-acf8-c3cdf9e893fc', 'Booking assigned', 'BK-261207-FZNEK was accepted by Junjie Adlawan.', 'dispatch', 'admin.booking_assigned', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-12-06 22:42:02'),
('c9f21285-79f8-462c-823a-99f1d6bc332a', NULL, '01a24f0a-e478-7d60-9a67-e0eb57406a2c', 'Booking cancelled', 'BK-261207-PDLZB was cancelled: cancelled by the passenger', 'dispatch', 'admin.booking_cancelled', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"cancelled_by_passenger\"}', 0, '2026-12-06 21:48:17'),
('c9fdbeae-1202-4903-9ca5-3f94f74a86f1', 28, '01a24f56-0a14-7b53-a0e6-9078537dac2d', 'Trip updated', 'Booking BK-261207-6HCML is now completed.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"completed\"}', 0, '2026-12-06 23:16:17'),
('cba75671-2ec8-459a-87aa-48aca35dc6c7', NULL, NULL, 'SOS cancelled by the passenger', 'Diodana Sedemo says the SOS on trip BK-261130-OHUBB was a false alarm. Please confirm they are safe, then close the incident report.', 'incident_filed', NULL, '{\"url\":\"\\/admin\\/complaints\\/01a22c0a-b69d-7e6e-a947-2324b6aedeb5\"}', 1, '2026-11-30 02:43:05'),
('cbf67207-8840-4727-8e21-a600309e0923', 29, '01a23a26-9caf-77eb-afbc-d5891552b69d', 'No rider found', 'Sorry, we couldn\'t find an available rider nearby. Please try again.', 'dispatch', 'passenger.no_rider_found', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"no_rider_found\"}', 0, '2026-12-02 20:28:41'),
('cdd6108b-013f-4532-a27e-677a9a5b7cac', 29, '01a23fd7-a4f4-763d-b3e1-c66b41ef76c3', 'Trip completed', 'Fare ₱370.85. Please rate your rider.', 'dispatch', 'passenger.trip_completed', '{\"offer_id\":null,\"rider_id\":\"01a23fbd-2384-72f1-85ea-b33999e29def\",\"status\":\"completed\"}', 0, '2026-12-03 22:58:08'),
('ce031ced-837e-4401-9be7-3d6b3db2ec8f', 28, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', 'Ride accepted', 'Head to the pickup point: Lutac, Cebu, Central Visayas, 6037, Philippines. Booking BK-261203-RFGVW.', 'dispatch', 'rider.ride_accepted_successfully', '{\"offer_id\":35,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-12-02 20:54:15'),
('d04199f3-817e-449a-8e0c-678bd0f45b27', 29, '01a22b38-bcfe-7c5e-a100-3d35e7b3f6c8', 'Rider Found!', 'Junjie Adlawan (ABC 1234) accepted your ride and is on the way.', 'dispatch', 'passenger.rider_found', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-11-29 22:51:14'),
('d06ce7ef-8719-403a-81d4-86acde1d38d9', 29, '01a22a79-7c7a-7ab4-9f51-94e2468c919a', 'Your rider has arrived', 'Your rider has arrived at your pickup location.', 'dispatch', 'passenger.rider_arrived', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_arrived\"}', 0, '2026-11-29 19:22:26'),
('d1b36f49-83ce-4aa7-9edd-1925e333ee32', 29, '01a22a79-7c7a-7ab4-9f51-94e2468c919a', 'Trip started', 'Your trip to Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines has started.', 'dispatch', 'passenger.trip_started', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"in_progress\"}', 0, '2026-11-29 19:22:58'),
('d1c3a89f-061b-4a26-9850-56e10492bf96', 32, '01a23539-426a-7083-81e2-471328e00043', 'MigoWeather Alert: Posibleng matagalan', 'Malakas ang ulan o may weather advisory. Maaaring mas matagal ang biyahe. Posibleng madagdagan ng mga 14 minuto ang biyahe (trip BK-261202-H6PCF).', 'weather_alert', 'weather_eta', '{\"level\":\"warning\",\"extra_minutes\":14,\"reasons\":[\"May ulan o posibleng ulan sa susunod na oras.\",\"PAGASA: HEAVY RAIN\"]}', 0, '2026-12-02 19:20:03'),
('d2c66767-ac69-498a-b85c-6eec3f4624fd', 28, '01a22a79-7c7a-7ab4-9f51-94e2468c919a', 'Trip updated', 'Booking BK-261130-7PGW4 is now rider arrived.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_arrived\"}', 0, '2026-11-29 19:22:26'),
('d385c43a-4cc3-4645-b3d3-60752a129590', 29, '01a24f3a-ad47-773f-acf8-c3cdf9e893fc', 'Your rider has arrived', 'Your rider has arrived at your pickup location.', 'dispatch', 'passenger.rider_arrived', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_arrived\"}', 0, '2026-12-06 22:42:06'),
('d48f9dd5-c84e-438c-abdf-1f840d0d81f7', 35, NULL, 'Document verification: Verified', 'Your original documents were verified at the Migo office.', 'rider_documents_verified', NULL, NULL, 0, '2026-12-06 23:24:23'),
('d4a6b9ea-2dc3-4978-9e38-12a5fc11aeeb', 29, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', 'Your rider is nearby', 'Junjie Adlawan is almost at your pickup point.', 'dispatch', 'passenger.rider_approaching', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-12-02 20:54:16'),
('d4bdaf07-54ea-4541-86f7-2397cf0617db', 28, '01a23060-8ee2-72e9-937d-874228fd3c8d', 'Ride accepted', 'Head to the pickup point: Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines. Booking BK-261201-7PVVQ.', 'dispatch', 'rider.ride_accepted_successfully', '{\"offer_id\":26,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-11-30 22:52:57'),
('d62d661b-6c84-4e27-91f5-416d25193130', 31, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 'Trip completed', 'Fare ₱194.40. Please rate your rider.', 'dispatch', 'passenger.trip_completed', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"completed\"}', 0, '2026-12-01 18:58:44'),
('d6dd5bd3-a170-4577-be63-6851868f1fd7', 29, '01a22c09-6c9a-7c83-8300-0639672e7100', 'Trip started', 'Your trip to Villordon Street, Poblacion Ward Ⅰ, Calajo-an, Minglanilla, Cebu, Central Visayas, 6064, Philippines has started.', 'dispatch', 'passenger.trip_started', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"in_progress\"}', 0, '2026-11-30 02:39:44'),
('d943155e-1e8c-47e2-aa42-1e1329378846', NULL, NULL, 'SOS ALERT: passenger needs help', 'Diodana Sedemo pressed SOS on trip BK-261130-7PGW4 (rider Junjie Adlawan, plate ABC 1234). Open it now.', 'incident_filed', NULL, '{\"url\":\"\\/admin\\/complaints\\/01a22a89-07bb-74a3-a1dd-564d2540ef99\"}', 1, '2026-11-29 19:39:13'),
('d956b8fc-7e88-42cb-abcf-cb74c5c39c33', NULL, '01a23a0f-8ad2-7618-a411-9010f0c7ce98', 'Booking assigned', 'BK-261203-G2AOY was accepted by Junjie Adlawan.', 'dispatch', 'admin.booking_assigned', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 1, '2026-12-02 20:00:39'),
('d98dd16d-8e44-4435-bcba-309689255895', 28, NULL, 'Incident report under investigation', 'Your incident report is now being investigated by our support team.', 'complaint_investigation_started', NULL, NULL, 0, '2026-11-29 20:00:56'),
('d998fcad-2833-4e64-88dd-1121ac8d47ef', NULL, '01a24f0c-0e95-74a3-a834-50a9fac7315a', 'New ride booking', 'BK-261207-4QEVM: Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines to Poblacion Sur, Kabawan, Comaang, Bohol, Central Visayas, 6332, Philippines.', 'dispatch', 'admin.new_ride_booking', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-06 21:48:40'),
('dcd68338-8a8f-4172-a50a-285213859245', NULL, NULL, 'New complaint', 'Ely Available sent a complaint.', 'complaint_filed', NULL, '{\"url\":\"\\/admin\\/complaints\\/01a21c42-b3d8-78b4-9d77-fcfd1b9aa7f8\"}', 1, '2026-11-25 00:07:43'),
('defb4870-bcd3-4813-8938-7686dd7a7611', NULL, '01a22c09-6c9a-7c83-8300-0639672e7100', 'New ride booking', 'BK-261130-OHUBB: Lutac, Cebu, Central Visayas, 6037, Philippines to Villordon Street, Poblacion Ward Ⅰ, Calajo-an, Minglanilla, Cebu, Central Visayas, 6064, Philippines.', 'dispatch', 'admin.new_ride_booking', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 1, '2026-11-30 02:39:04'),
('dfca8850-e473-4ae7-969c-d034b457e10e', NULL, '01a24e16-1339-790a-af96-fae4fea5b410', 'New ride booking', 'BK-261207-DE8AH: Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines to Pasil National High School - Night, L. Flores Street, Tabo-an, Pasil, Duljo Fatima, Cebu City, Central Visayas, 6000, Philippines.', 'dispatch', 'admin.new_ride_booking', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 1, '2026-12-06 17:19:59'),
('e0153bd6-89a7-4349-92b4-efe89ba84cff', NULL, '01a23a0e-23be-7697-b87f-b1fee19d6162', 'New ride booking', 'BK-261203-RXD7U: Lutac, Cebu, Central Visayas, 6037, Philippines to Cebu South Road, South Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines.', 'dispatch', 'admin.new_ride_booking', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 1, '2026-12-02 19:58:54'),
('e1ef3596-0112-4d32-94e1-315cc306efa1', 29, '01a23a0f-8ad2-7618-a411-9010f0c7ce98', 'Ride requested', 'Your request BK-261203-G2AOY has been sent.', 'dispatch', 'passenger.booking_request_submitted', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-02 20:00:26'),
('e36910e5-bc87-4e8d-849c-5527dd63ddb8', 28, '01a22b38-bcfe-7c5e-a100-3d35e7b3f6c8', 'Ride accepted', 'Head to the pickup point: Lutac, Cebu, Central Visayas, 6037, Philippines. Booking BK-261130-49JA8.', 'dispatch', 'rider.ride_accepted_successfully', '{\"offer_id\":23,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-11-29 22:51:14'),
('e46c393b-6293-4dcc-bace-1d34859ef757', 28, '01a221cb-ee84-7851-999a-02c882c52aa3', 'NEW RIDE REQUEST!', 'Pickup 0 m away (about 1 min). Trip 7.24 km. Fare ₱82.40. Lutac, Cebu, Central Visayas, 6037, Philippines to Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines', 'dispatch', 'rider.new_ride_request', '{\"offer_id\":21,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"searching_for_rider\"}', 0, '2026-11-28 02:55:42'),
('e5185f92-c04e-446f-8d75-3a8186bb1b9c', 28, NULL, 'Incident report resolved', 'We reviewed your incident report and recorded the outcome. Resolution: SAFEEEE', 'complaint_resolved', NULL, NULL, 0, '2026-11-30 02:50:10'),
('e5d940d2-7594-43f3-a29f-4f68c99eba8b', 32, '01a23539-426a-7083-81e2-471328e00043', 'Ride requested', 'Your request BK-261202-H6PCF has been sent.', 'dispatch', 'passenger.booking_request_submitted', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-01 21:27:54'),
('e5fbcc62-ce8b-46db-9559-575d16517f1a', 34, '01a24f0a-e478-7d60-9a67-e0eb57406a2c', 'Ride request expired', 'You did not respond in time, so this request was removed.', 'dispatch', 'rider.ride_request_expired', '{\"offer_id\":39,\"rider_id\":\"01a23fbd-2384-72f1-85ea-b33999e29def\",\"status\":\"searching_for_rider\"}', 0, '2026-12-06 21:47:46'),
('e5fd69c9-b591-4fae-8273-acd5643a6326', 34, NULL, 'Orientation scheduled', 'Your rider orientation is on Dec 11, 2026 2:50 PM at cebu.', 'rider_orientation_scheduled', NULL, NULL, 0, '2026-12-03 22:50:51'),
('e63b673a-6100-40a1-8cdc-5822baa16a54', 28, '01a23539-426a-7083-81e2-471328e00043', 'Trip updated', 'Booking BK-261202-H6PCF is now completed.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"completed\"}', 0, '2026-12-02 19:57:56'),
('e68640a0-de18-492f-b999-8cc5fa790d79', 28, NULL, 'Document verification: Verified', 'Your original documents were verified at the Migo office.', 'rider_documents_verified', NULL, NULL, 0, '2026-11-27 01:25:17'),
('e6a58f2e-60bc-46b0-a11b-63244dc9ca0d', 28, '01a23a26-9caf-77eb-afbc-d5891552b69d', 'NEW RIDE REQUEST!', 'Pickup 0 m away (about 1 min). Trip 7.24 km. Fare ₱82.40. Lutac, Cebu, Central Visayas, 6037, Philippines to Professional Academy of the Philippines, Natalio Bacalso Avenue, Central Poblacion, Tangke, Naga, Cebu, Central Visayas, 6037, Philippines', 'dispatch', 'rider.new_ride_request', '{\"offer_id\":31,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"searching_for_rider\"}', 0, '2026-12-02 20:25:46'),
('e70f89c3-4486-4557-b866-93c9fa41487a', 28, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', 'Trip updated', 'Booking BK-261203-RFGVW is now completed.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"completed\"}', 0, '2026-12-02 21:00:36'),
('e738ad8c-52a1-4147-ada2-6032e24a588f', 34, NULL, 'Subscription activated', 'Your MIGO subscription has been activated successfully. You can now receive unlimited eligible passenger bookings until September 4, 2027 2:59 PM.', 'subscription_activated', NULL, NULL, 0, '2026-12-06 17:46:52'),
('e85d9c01-9da3-4013-b131-edb4191383af', 28, '01a24f3a-ad47-773f-acf8-c3cdf9e893fc', 'Trip updated', 'Booking BK-261207-FZNEK is now rider arrived.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_arrived\"}', 0, '2026-12-06 22:42:06'),
('e869cb24-3047-476f-92a3-321eb5a13c54', 35, NULL, 'Subscription ending soon', 'Your MIGO subscription will expire on December 14, 2026. Renew now to avoid interruption to your booking eligibility.', 'subscription_expiring', NULL, NULL, 0, '2026-12-06 23:55:01'),
('e8f16931-f70a-44e3-b951-fa2ba2c5d0e9', 29, '01a24f56-0a14-7b53-a0e6-9078537dac2d', 'Finding nearby riders...', 'Please wait while we connect you with an available rider.', 'dispatch', 'passenger.searching_for_rider', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-06 23:09:28'),
('ea4bc259-3944-4bba-b98f-0c83adc4253b', 33, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 'Trip completed', 'Fare ₱173.44. Please rate your rider.', 'dispatch', 'passenger.trip_completed', '{\"offer_id\":null,\"rider_id\":\"01a23fbd-2384-72f1-85ea-b33999e29def\",\"status\":\"completed\"}', 0, '2026-12-06 21:40:46'),
('ea6fbf43-8ef9-4b5a-a6cc-3a2bd24ce71a', 28, '01a23060-8ee2-72e9-937d-874228fd3c8d', 'Trip updated', 'Booking BK-261201-7PVVQ is now completed.', 'dispatch', 'rider.trip_status_updated', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"completed\"}', 0, '2026-12-01 00:03:15'),
('ea733229-2df7-4d50-8d3e-aa0fae7f6bc5', NULL, '01a23a0e-23be-7697-b87f-b1fee19d6162', 'Booking cancelled', 'BK-261203-RXD7U was cancelled: cancelled by the passenger', 'dispatch', 'admin.booking_cancelled', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"cancelled_by_passenger\"}', 1, '2026-12-02 19:59:56'),
('ee584230-5529-4def-888d-211aa0f17038', NULL, '01a23fd7-a4f4-763d-b3e1-c66b41ef76c3', 'Booking assigned', 'BK-261204-KCMBP was accepted by Dana Sedemo.', 'dispatch', 'admin.booking_assigned', '{\"offer_id\":null,\"rider_id\":\"01a23fbd-2384-72f1-85ea-b33999e29def\",\"status\":\"rider_assigned\"}', 1, '2026-12-03 22:57:24'),
('ef228317-c5d5-479d-8e16-f6cb4b317df3', 34, '01a23fd7-a4f4-763d-b3e1-c66b41ef76c3', 'Ride accepted', 'Head to the pickup point: Lutac, Cebu, Central Visayas, 6037, Philippines. Booking BK-261204-KCMBP.', 'dispatch', 'rider.ride_accepted_successfully', '{\"offer_id\":36,\"rider_id\":\"01a23fbd-2384-72f1-85ea-b33999e29def\",\"status\":\"rider_assigned\"}', 0, '2026-12-03 22:57:24'),
('efb30788-07b9-4473-8d52-e264d9c33343', 29, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', 'Your rider has arrived', 'Your rider has arrived at your pickup location.', 'dispatch', 'passenger.rider_arrived', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_arrived\"}', 0, '2026-12-02 20:55:44'),
('f2c93ffc-c45d-49cd-92ec-b000a0625755', 28, '01a23539-426a-7083-81e2-471328e00043', 'MigoWeather Alert: Posibleng matagalan', 'Malakas ang ulan o may weather advisory. Maaaring mas matagal ang biyahe. Posibleng madagdagan ng mga 14 minuto ang biyahe (trip BK-261202-H6PCF).', 'weather_alert', 'weather_eta', '{\"level\":\"warning\",\"extra_minutes\":14,\"reasons\":[\"PAGASA: HEAVY RAIN\"]}', 0, '2026-12-02 16:55:02'),
('f30fce29-ad88-4454-9edc-43181a6eb44d', 29, '01a22c09-6c9a-7c83-8300-0639672e7100', 'Trip completed', 'Fare ₱108.90. Please rate your rider.', 'dispatch', 'passenger.trip_completed', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"completed\"}', 0, '2026-11-30 02:50:57'),
('f3ec41be-3b18-4481-9786-cbe835e9cf3d', 29, '01a23060-8ee2-72e9-937d-874228fd3c8d', 'Finding nearby riders...', 'Please wait while we connect you with an available rider.', 'dispatch', 'passenger.searching_for_rider', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-11-30 22:52:44'),
('f45992af-f2d9-42a0-abdc-86b7e6b1f52a', NULL, '01a221cb-3d15-72fd-be71-1b81666073c5', 'Booking cancelled', 'BK-261128-BLIFC was cancelled: cancelled by the passenger', 'dispatch', 'admin.booking_cancelled', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"cancelled_by_passenger\"}', 1, '2026-11-28 02:55:22'),
('f508d274-596b-4b05-bded-22bfb5a2e44b', 10, '01a221cb-3d15-72fd-be71-1b81666073c5', 'Ride requested', 'Your request BK-261128-BLIFC has been sent.', 'dispatch', 'passenger.booking_request_submitted', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-11-28 02:54:57'),
('f52e7f6b-77ae-4514-a5c6-34acbba6a5df', 29, '01a22a5f-bce8-7f8d-aadf-75f66077bfb7', 'Finding nearby riders...', 'Please wait while we connect you with an available rider.', 'dispatch', 'passenger.searching_for_rider', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-11-29 18:54:07'),
('f5986632-46d8-46a1-b369-52aaab776349', 32, '01a23539-426a-7083-81e2-471328e00043', 'MigoWeather Alert: Posibleng matagalan', 'Malakas ang ulan o may weather advisory. Maaaring mas matagal ang biyahe. Posibleng madagdagan ng mga 14 minuto ang biyahe (trip BK-261202-H6PCF).', 'weather_alert', 'weather_eta', '{\"level\":\"warning\",\"extra_minutes\":14,\"reasons\":[\"May ulan o posibleng ulan sa susunod na oras.\",\"PAGASA: HEAVY RAIN\"]}', 0, '2026-12-02 19:55:01'),
('f5995d7b-89be-4a5e-99e8-e34e328ce775', 29, '01a24f3a-ad47-773f-acf8-c3cdf9e893fc', 'Ride requested', 'Your request BK-261207-FZNEK has been sent.', 'dispatch', 'passenger.booking_request_submitted', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-06 22:39:35'),
('f680bae6-5ec8-4480-9c1a-9be06e790770', 10, '01a221cb-ee84-7851-999a-02c882c52aa3', 'Your rider has arrived', 'Your rider has arrived at your pickup location.', 'dispatch', 'passenger.rider_arrived', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_arrived\"}', 0, '2026-11-28 02:56:19'),
('f70ace39-71f4-4775-a120-24b37839bf82', 34, NULL, 'You are accredited', 'Congratulations! You are now an accredited Migo rider and can accept bookings.', 'rider_accreditation_granted', NULL, NULL, 0, '2026-12-03 22:51:26'),
('f73a3efb-2b1d-4869-aea4-30868282ff11', 33, '01a24f0a-e478-7d60-9a67-e0eb57406a2c', 'Ride requested', 'Your request BK-261207-PDLZB has been sent.', 'dispatch', 'passenger.booking_request_submitted', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-06 21:47:23'),
('f8704823-8a32-4654-8a6e-4a255f177f08', 29, '01a23a26-9caf-77eb-afbc-d5891552b69d', 'Finding nearby riders...', 'Please wait while we connect you with an available rider.', 'dispatch', 'passenger.searching_for_rider', '{\"offer_id\":null,\"rider_id\":null,\"status\":\"searching_for_rider\"}', 0, '2026-12-02 20:25:38'),
('fa4318d9-eb62-45e4-99ac-e49f3b5c49c2', 29, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', 'Rider Found!', 'Junjie Adlawan (ABC 1234) accepted your ride and is on the way.', 'dispatch', 'passenger.rider_found', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-12-02 20:54:15'),
('fb97492d-43cd-44ee-b5fd-916d8f1e25dc', 28, NULL, 'A passenger filed a report', 'A passenger filed a report about trip BK-261128-UR4XV. Our support team will review it and contact you if they need anything from you.', 'complaint_received', NULL, NULL, 0, '2026-11-28 04:49:00'),
('fc3e1db1-8fd3-4f0e-816f-328c3b00b36c', 29, '01a23a0f-8ad2-7618-a411-9010f0c7ce98', 'MigoWeather Alert: Posibleng matagalan', 'Malakas ang ulan o may weather advisory. Maaaring mas matagal ang biyahe. Posibleng madagdagan ng mga 4 minuto ang biyahe (trip BK-261203-G2AOY).', 'weather_alert', 'weather_eta', '{\"level\":\"warning\",\"extra_minutes\":4,\"reasons\":[\"May ulan o posibleng ulan sa susunod na oras.\",\"PAGASA: HEAVY RAIN\"]}', 0, '2026-12-02 20:05:02'),
('fd234d75-54a1-4977-86cb-05b4566c30b9', NULL, NULL, 'New complaint', 'Juan Dela Cruz sent a complaint.', 'complaint_filed', NULL, '{\"url\":\"\\/admin\\/complaints\\/01a21c42-b3ce-7bce-af16-8ccb3c0eae93\"}', 1, '2026-11-25 21:07:43'),
('fe0d0a67-328d-4a91-96ed-da008a1f9e32', 31, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', 'Rider Found!', 'Junjie Adlawan (ABC 1234) accepted your ride and is on the way.', 'dispatch', 'passenger.rider_found', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_assigned\"}', 0, '2026-12-01 18:45:24'),
('fe5e862f-2d90-431d-a2ab-e8d2b12240cf', 29, '01a23a0f-8ad2-7618-a411-9010f0c7ce98', 'Your rider has arrived', 'Your rider has arrived at your pickup location.', 'dispatch', 'passenger.rider_arrived', '{\"offer_id\":null,\"rider_id\":\"01a21c51-ecd0-7d1e-9c27-406a11550c4b\",\"status\":\"rider_arrived\"}', 0, '2026-12-02 20:12:53');

-- --------------------------------------------------------

--
-- Table structure for table `passengers`
--

CREATE TABLE `passengers` (
  `id` char(36) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `full_name` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(30) NOT NULL,
  `account_status` enum('active','suspended','deactivated') NOT NULL DEFAULT 'active',
  `suspension_reason` text DEFAULT NULL,
  `avatar_path` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `emergency_contact_name` varchar(80) DEFAULT NULL,
  `emergency_contact_phone` varchar(20) DEFAULT NULL,
  `emergency_contact_consent_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `passengers`
--

INSERT INTO `passengers` (`id`, `user_id`, `full_name`, `email`, `phone`, `account_status`, `suspension_reason`, `avatar_path`, `created_at`, `updated_at`, `emergency_contact_name`, `emergency_contact_phone`, `emergency_contact_consent_at`) VALUES
('01a21c42-a42b-7f1e-ba85-3ab4d7ac7135', 5, 'Juan Dela Cruz', 'juan@migo.test', '09171110001', 'active', NULL, NULL, '2026-11-27 01:07:39', '2026-11-27 01:07:39', NULL, NULL, NULL),
('01a21c42-a4fd-794f-82a4-c7169b5216a5', 6, 'Maria Santos', 'maria@migo.test', '', 'active', NULL, NULL, '2026-11-27 01:07:39', '2026-11-27 01:07:39', NULL, NULL, NULL),
('01a21c42-a5c0-7a18-a1a0-9a36dc996e3a', 7, 'Pedro Reyes', 'pedro@migo.test', '', 'active', NULL, NULL, '2026-11-27 01:07:39', '2026-11-27 01:07:39', NULL, NULL, NULL),
('01a21c42-a683-7958-8a85-e9b230836fe4', 8, 'Ana Lopez', NULL, '09171110004', 'active', NULL, NULL, '2026-11-27 01:07:39', '2026-11-27 01:07:39', NULL, NULL, NULL),
('01a21c42-a747-75db-ada8-a05c0a7f91e6', 9, '', NULL, '09171110005', 'active', NULL, NULL, '2026-11-27 01:07:39', '2026-11-27 01:07:39', NULL, NULL, NULL),
('01a21c42-a807-7cdd-8a04-143e88e2bf02', 10, 'Liza Garcia', 'liza@migo.test', '09171110006', 'active', NULL, NULL, '2026-11-27 01:07:40', '2026-11-27 01:07:40', NULL, NULL, NULL),
('01a21c42-a8c9-7168-b253-04a96993c49f', 11, 'Jose Ramos', 'jose@migo.test', '09171110007', 'active', NULL, NULL, '2026-11-27 01:07:40', '2026-11-27 01:07:40', NULL, NULL, NULL),
('01a21c42-a987-779d-a010-fc8e6d78542c', 12, 'Sandra Suspended', 'suspended@migo.test', '09171110008', 'suspended', 'Seeded for testing.', NULL, '2026-11-27 01:07:40', '2026-11-27 01:07:40', NULL, NULL, NULL),
('01a21c42-aa45-7795-94c7-c270da99bec4', 13, 'Dante Deactivated', 'deactivated@migo.test', '09171110009', 'deactivated', 'Seeded for testing.', NULL, '2026-11-27 01:07:40', '2026-11-27 01:07:40', NULL, NULL, NULL),
('01a21c4e-7724-7ac8-88ec-a686e9bd612b', 27, 'Diodana Jane C. Sedemo', 'sedemodiodana+c1@gmail.com', '', 'active', NULL, NULL, '2026-11-27 01:20:34', '2026-11-27 01:20:53', NULL, NULL, NULL),
('01a22a48-b554-7e1c-b3e1-5a4b3e29b212', 29, 'Diodana Sedemo', 'sedemodiodana@gmail.com', '', 'active', NULL, 'customer-avatars/2ofDOnCLr8I1J08FK2tuJUbtrjRfiNSiagUOGbqF.jpg', '2026-11-29 18:28:57', '2026-12-02 19:26:32', 'MAPAMILYA', '+639294828829', '2026-12-02 19:26:32'),
('01a234a2-7f16-74e9-bc9c-99b7f339c793', 31, 'Junjie Adlawan', 'junjieadlawan015@gmail.com', '', 'active', NULL, NULL, '2026-12-01 18:43:14', '2026-12-01 18:43:14', NULL, NULL, NULL),
('01a234a5-c592-7947-b653-6ddcd7baddf0', 32, 'Junjie Adlawan', 'junjieadlawan013@gmail.com', '', 'active', NULL, 'customer-avatars/82EE66H87oCLl4dfTFk0KuA38liFIe0xwQGHXYMH.jpg', '2026-12-01 18:46:48', '2026-12-01 23:00:37', NULL, NULL, NULL),
('01a2352e-7a6f-7fd2-9afc-3e27458b07fd', 33, 'Busssy', 'busssy32@gmail.com', '', 'active', NULL, NULL, '2026-12-01 21:16:08', '2026-12-01 21:16:08', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `passkeys`
--

CREATE TABLE `passkeys` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `credential_id` varchar(255) NOT NULL,
  `credential` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`credential`)),
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `password_reset_tokens`
--

INSERT INTO `password_reset_tokens` (`email`, `token`, `created_at`) VALUES
('sedemodiodana+ss2@gmail.com', '$2y$12$yJodcVq4BuNAjzn13ZuW/uRAMtYjuP0LPNKCil6Kqms3dyWKzD9zy', '2026-12-01 00:25:35');

-- --------------------------------------------------------

--
-- Table structure for table `riders`
--

CREATE TABLE `riders` (
  `id` char(36) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `full_name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `phone` varchar(30) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `profile_picture` varchar(255) DEFAULT NULL,
  `avatar_path` varchar(255) DEFAULT NULL,
  `license_number` varchar(255) NOT NULL,
  `license_expiry` date NOT NULL,
  `motorcycle_plate_number` varchar(255) NOT NULL,
  `vehicle_type` varchar(20) NOT NULL DEFAULT 'two_wheel',
  `application_status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `account_status` varchar(20) NOT NULL DEFAULT 'active',
  `rejection_reason` text DEFAULT NULL,
  `suspension_reason` text DEFAULT NULL,
  `reviewed_at` timestamp NULL DEFAULT NULL,
  `reviewed_by` char(36) DEFAULT NULL,
  `license_document` varchar(255) DEFAULT NULL,
  `registration_document` varchar(255) DEFAULT NULL,
  `official_receipt` varchar(255) DEFAULT NULL,
  `nbi_clearance` varchar(255) DEFAULT NULL,
  `document_verification_status` varchar(20) NOT NULL DEFAULT 'pending',
  `orientation_status` varchar(20) NOT NULL DEFAULT 'pending',
  `inspection_status` varchar(20) NOT NULL DEFAULT 'pending',
  `accreditation_status` varchar(30) NOT NULL DEFAULT 'not_accredited',
  `accredited_at` timestamp NULL DEFAULT NULL,
  `accredited_by` char(36) DEFAULT NULL,
  `accreditation_remarks` text DEFAULT NULL,
  `revoked_at` timestamp NULL DEFAULT NULL,
  `revoked_by` char(36) DEFAULT NULL,
  `revocation_reason` text DEFAULT NULL,
  `admin_remarks` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `riders`
--

INSERT INTO `riders` (`id`, `user_id`, `full_name`, `email`, `phone`, `address`, `profile_picture`, `avatar_path`, `license_number`, `license_expiry`, `motorcycle_plate_number`, `vehicle_type`, `application_status`, `account_status`, `rejection_reason`, `suspension_reason`, `reviewed_at`, `reviewed_by`, `license_document`, `registration_document`, `official_receipt`, `nbi_clearance`, `document_verification_status`, `orientation_status`, `inspection_status`, `accreditation_status`, `accredited_at`, `accredited_by`, `accreditation_remarks`, `revoked_at`, `revoked_by`, `revocation_reason`, `admin_remarks`, `created_at`, `updated_at`) VALUES
('01a21c42-ab06-7e08-8d6a-249b374374e5', 14, 'Rico Pending', 'r1@migo.test', '09172220001', 'Purok 1, Barangay Sample, Davao City', NULL, NULL, 'N03-26-100001', '2028-11-27', 'ABC 1001', 'two_wheel', 'approved', 'active', NULL, NULL, '2026-11-30 22:13:43', '01a21c42-a111-752f-8654-4819a05ac524', 'rider-documents/license.jpg', 'rider-documents/registration.jpg', 'rider-documents/receipt.jpg', 'rider-documents/nbi.pdf', 'failed', 'pending', 'pending', 'not_accredited', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-10-19 01:07:40', '2026-11-30 22:29:59'),
('01a21c42-abca-787e-a748-569cc0dd0d4f', 15, 'Dodong Approved', 'r2@migo.test', '09172220002', 'Purok 2, Barangay Sample, Davao City', NULL, NULL, 'N03-26-100002', '2028-11-27', 'ABC 1002', 'two_wheel', 'approved', 'active', NULL, NULL, '2026-11-07 01:07:41', '01a21c42-a111-752f-8654-4819a05ac524', 'rider-documents/license.jpg', 'rider-documents/registration.jpg', 'rider-documents/receipt.jpg', 'rider-documents/nbi.pdf', 'pending', 'pending', 'pending', 'not_accredited', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-10-20 01:07:41', '2026-11-26 01:07:41'),
('01a21c42-ac89-788b-9360-ba0b163f08cc', 16, 'Ramil Docs', 'r3@migo.test', '09172220003', 'Purok 3, Barangay Sample, Davao City', NULL, NULL, 'N03-26-100003', '2028-11-27', 'ABC 1003', 'two_wheel', 'approved', 'active', NULL, NULL, '2026-11-07 01:07:41', '01a21c42-a111-752f-8654-4819a05ac524', 'rider-documents/license.jpg', 'rider-documents/registration.jpg', 'rider-documents/receipt.jpg', 'rider-documents/nbi.pdf', 'verified', 'pending', 'pending', 'not_accredited', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-10-21 01:07:41', '2026-11-26 01:07:41'),
('01a21c42-ad56-79d7-a78a-55d4e605cf40', 17, 'Nonoy Orientation', 'r4@migo.test', '09172220004', 'Purok 4, Barangay Sample, Davao City', NULL, NULL, 'N03-26-100004', '2028-11-27', 'ABC 1004', 'two_wheel', 'approved', 'active', NULL, NULL, '2026-11-07 01:07:41', '01a21c42-a111-752f-8654-4819a05ac524', 'rider-documents/license.jpg', 'rider-documents/registration.jpg', 'rider-documents/receipt.jpg', 'rider-documents/nbi.pdf', 'verified', 'scheduled', 'pending', 'not_accredited', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-10-22 01:07:41', '2026-11-26 01:07:41'),
('01a21c42-ae26-7424-aa31-fc16d49b9bcd', 18, 'Bong Inspection', 'r5@migo.test', '09172220005', 'Purok 5, Barangay Sample, Davao City', NULL, NULL, 'N03-26-100005', '2028-11-27', 'ABC 1005', 'two_wheel', 'approved', 'active', NULL, NULL, '2026-11-07 01:07:41', '01a21c42-a111-752f-8654-4819a05ac524', 'rider-documents/license.jpg', 'rider-documents/registration.jpg', 'rider-documents/receipt.jpg', 'rider-documents/nbi.pdf', 'verified', 'completed', 'failed', 'not_accredited', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-10-23 01:07:41', '2026-11-26 01:07:41'),
('01a21c42-aeec-7953-937c-d2f167edd9f3', 19, 'Carlo Assigned', 'r6@migo.test', '09172220006', 'Purok 6, Barangay Sample, Davao City', NULL, NULL, 'N03-26-100006', '2028-11-27', 'ABC 1006', 'two_wheel', 'approved', 'active', NULL, NULL, '2026-11-07 01:07:41', '01a21c42-a111-752f-8654-4819a05ac524', 'rider-documents/license.jpg', 'rider-documents/registration.jpg', 'rider-documents/receipt.jpg', 'rider-documents/nbi.pdf', 'verified', 'completed', 'passed', 'accredited', '2026-11-12 01:07:41', '01a21c42-a111-752f-8654-4819a05ac524', NULL, NULL, NULL, NULL, NULL, '2026-10-24 01:07:41', '2026-11-26 01:07:41'),
('01a21c42-afb2-739d-8141-e77657f6d967', 20, 'Mario Ongoing', 'r7@migo.test', '09172220007', 'Purok 7, Barangay Sample, Davao City', NULL, NULL, 'N03-26-100007', '2028-11-27', 'ABC 1007', 'two_wheel', 'approved', 'active', NULL, NULL, '2026-11-07 01:07:42', '01a21c42-a111-752f-8654-4819a05ac524', 'rider-documents/license.jpg', 'rider-documents/registration.jpg', 'rider-documents/receipt.jpg', 'rider-documents/nbi.pdf', 'verified', 'completed', 'passed', 'accredited', '2026-11-12 01:07:42', '01a21c42-a111-752f-8654-4819a05ac524', NULL, NULL, NULL, NULL, NULL, '2026-10-25 01:07:42', '2026-11-26 01:07:42'),
('01a21c42-b073-7072-884e-e6073f6de04d', 21, 'Ely Available', 'r8@migo.test', '09172220008', 'Purok 8, Barangay Sample, Davao City', NULL, NULL, 'N03-26-100008', '2028-11-27', 'ABC 1008', 'two_wheel', 'approved', 'active', NULL, NULL, '2026-11-07 01:07:42', '01a21c42-a111-752f-8654-4819a05ac524', 'rider-documents/license.jpg', 'rider-documents/registration.jpg', 'rider-documents/receipt.jpg', 'rider-documents/nbi.pdf', 'verified', 'completed', 'passed', 'accredited', '2026-11-12 01:07:42', '01a21c42-a111-752f-8654-4819a05ac524', NULL, NULL, NULL, NULL, NULL, '2026-10-26 01:07:42', '2026-11-26 01:07:42'),
('01a21c42-b135-783d-8764-d4fe643503a6', 22, 'Nelson Cars', 'r9@migo.test', '09172220009', 'Purok 9, Barangay Sample, Davao City', NULL, NULL, 'N03-26-100009', '2028-11-27', 'ABC 1009', 'four_wheel', 'approved', 'active', NULL, NULL, '2026-11-07 01:07:42', '01a21c42-a111-752f-8654-4819a05ac524', 'rider-documents/license.jpg', 'rider-documents/registration.jpg', 'rider-documents/receipt.jpg', 'rider-documents/nbi.pdf', 'verified', 'completed', 'passed', 'accredited', '2026-11-12 01:07:42', '01a21c42-a111-752f-8654-4819a05ac524', NULL, NULL, NULL, NULL, NULL, '2026-10-27 01:07:42', '2026-11-26 01:07:42'),
('01a21c42-b1f9-74b0-b419-731e42a827a0', 23, 'Tonyo Offline', 'r10@migo.test', '09172220010', 'Purok 10, Barangay Sample, Davao City', NULL, NULL, 'N03-26-100010', '2028-11-27', 'ABC 1010', 'two_wheel', 'approved', 'active', NULL, NULL, '2026-11-07 01:07:42', '01a21c42-a111-752f-8654-4819a05ac524', 'rider-documents/license.jpg', 'rider-documents/registration.jpg', 'rider-documents/receipt.jpg', 'rider-documents/nbi.pdf', 'verified', 'completed', 'passed', 'accredited', '2026-11-12 01:07:42', '01a21c42-a111-752f-8654-4819a05ac524', NULL, NULL, NULL, NULL, NULL, '2026-10-28 01:07:42', '2026-11-26 01:07:42'),
('01a21c42-b2bb-7f85-b23d-e3312612993c', 24, 'Rey Suspended', 'r11@migo.test', '09172220011', 'Purok 11, Barangay Sample, Davao City', NULL, NULL, 'N03-26-100011', '2028-11-27', 'ABC 1011', 'two_wheel', 'approved', 'active', NULL, NULL, '2026-11-07 01:07:42', '01a21c42-a111-752f-8654-4819a05ac524', 'rider-documents/license.jpg', 'rider-documents/registration.jpg', 'rider-documents/receipt.jpg', 'rider-documents/nbi.pdf', 'verified', 'completed', 'passed', 'accredited', '2026-11-12 01:07:42', '01a21c42-a111-752f-8654-4819a05ac524', NULL, NULL, NULL, NULL, NULL, '2026-10-29 01:07:42', '2026-11-30 01:10:01'),
('01a21c42-b37d-788f-b48c-6e8f436dd0b3', 25, 'Rolly Rejected', 'r12@migo.test', '09172220012', 'Purok 12, Barangay Sample, Davao City', NULL, NULL, 'N03-26-100012', '2028-11-27', 'ABC 1012', 'two_wheel', 'rejected', 'active', 'License photo is unreadable. Please apply again.', NULL, '2026-11-07 01:07:43', '01a21c42-a111-752f-8654-4819a05ac524', 'rider-documents/license.jpg', 'rider-documents/registration.jpg', 'rider-documents/receipt.jpg', 'rider-documents/nbi.pdf', 'pending', 'pending', 'pending', 'not_accredited', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-10-30 01:07:43', '2026-11-26 01:07:43'),
('01a21c51-ecd0-7d1e-9c27-406a11550c4b', 28, 'Junjie Adlawan', 'junjieadlawan015+b1@gmail.com', '09121234567', 'Inoburan', 'rider-photos/MQ9tZQyNP0eT0UF5o36ZAKTc0tO5Ez37KyP7qN1X.jpg', NULL, 'NO-123 456', '2030-11-27', 'ABC 1234', 'two_wheel', 'approved', 'active', NULL, NULL, '2026-11-27 01:25:10', '01a21c42-a111-752f-8654-4819a05ac524', 'rider-documents/Om3smUi6zFVnkNtz0A2NU13aBikxoFZKIk5QFa2T.png', 'rider-documents/OJ0wzgf0YRxd8mOF8Fst3QRSNXzV0eHsiLms8LGL.png', 'rider-documents/7CCHvYDTzS2P94PMKtQ9JURJTXqHK4XFUgQic8c8.png', 'rider-documents/ih9NAD5EnWce09QB2XwFX9tDdRNDbT4UaMmBlfES.png', 'verified', 'completed', 'passed', 'accredited', '2026-11-27 01:26:13', '01a21c42-a111-752f-8654-4819a05ac524', NULL, NULL, NULL, NULL, NULL, '2026-11-27 01:24:20', '2026-11-27 01:26:13'),
('01a23fbd-2384-72f1-85ea-b33999e29def', 34, 'Dana Sedemo', 'danasedemo@gmail.com', '09783115387', 'CEBU', 'rider-photos/agKaXXfw7qxWuy5LA8fCky6HOLcWLM0uN0Ak2S3a.jpg', NULL, 'NO-123 654 789', '2030-12-29', 'LMN 123', 'four_wheel', 'approved', 'active', NULL, NULL, '2026-12-03 22:49:58', '01a21c42-a111-752f-8654-4819a05ac524', 'rider-documents/JgxzqMfrJUmh2OaMdi6IelICAKEpTdfSEEI3RZVm.png', 'rider-documents/45wEiv2hpM5AE2o1zPsIsdaJrUVNzWkMg07f5qQM.png', 'rider-documents/RCZVC5DFS2gsmSITvOqdqeIIr7aH79BwSjprLl2L.png', 'rider-documents/eWnautGEEWVN7wMeWo1jgBfF1JgUIvUpDKLh0p1M.png', 'verified', 'completed', 'passed', 'accredited', '2026-12-03 22:51:26', '01a21c42-a111-752f-8654-4819a05ac524', NULL, NULL, NULL, NULL, NULL, '2026-12-03 22:28:09', '2026-12-03 22:51:26'),
('01a24ef2-5c51-760c-80bd-b958c559fc90', 35, 'Junjun Bolawan', 'junjieadlawan015+67@gmail.com', '09606740867', 'Purok Sambag 1, Brgy. Inoburan, City of Naga, Cebu', 'rider-photos/L9qPbrfpGEzr1t9d5kvmEXuxpRdX2D9z9PzRFHyd.jpg', NULL, 'NO-134269', '2027-02-07', 'CAD3309', 'two_wheel', 'approved', 'active', NULL, NULL, '2026-12-06 23:19:53', '01a21c42-a1dd-7dba-9bb3-e37ae0d60112', 'rider-documents/Lk8krWbNbDSKq9f8p9DyLDSXb1c7DA6xybZZmzp7.jpg', 'rider-documents/9qnaCPwCZy3nlGVZJ94esWTblHHXljGu2vUTSdw1.jpg', 'rider-documents/YWA7yPYjt1sqieialEyMG0BNVyOpb9VkrWRdQPDS.jpg', 'rider-documents/3vnfTtMeJlZrYdzVPQcqmy8xBGIGPJEE58xrSQdO.jpg', 'verified', 'completed', 'passed', 'accredited', '2026-12-06 23:49:38', '01a21c42-a1dd-7dba-9bb3-e37ae0d60112', NULL, NULL, NULL, NULL, NULL, '2026-12-06 21:20:35', '2026-12-06 23:49:38');

-- --------------------------------------------------------

--
-- Table structure for table `rider_accreditation_history`
--

CREATE TABLE `rider_accreditation_history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `rider_id` char(36) NOT NULL,
  `stage` varchar(30) NOT NULL,
  `action` varchar(50) NOT NULL,
  `from_status` varchar(30) DEFAULT NULL,
  `to_status` varchar(30) DEFAULT NULL,
  `actor_id` char(36) DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rider_accreditation_history`
--

INSERT INTO `rider_accreditation_history` (`id`, `rider_id`, `stage`, `action`, `from_status`, `to_status`, `actor_id`, `remarks`, `created_at`) VALUES
(1, '01a21c42-ab06-7e08-8d6a-249b374374e5', 'application', 'submitted', 'pending', 'pending', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-07 01:07:40'),
(2, '01a21c42-abca-787e-a748-569cc0dd0d4f', 'application', 'approved', 'pending', 'approved', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-07 01:07:41'),
(3, '01a21c42-ac89-788b-9360-ba0b163f08cc', 'application', 'approved', 'pending', 'approved', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-07 01:07:41'),
(4, '01a21c42-ac89-788b-9360-ba0b163f08cc', 'documents', 'documents_verified', 'pending', 'verified', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-09 01:07:41'),
(5, '01a21c42-ad56-79d7-a78a-55d4e605cf40', 'application', 'approved', 'pending', 'approved', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-07 01:07:41'),
(6, '01a21c42-ad56-79d7-a78a-55d4e605cf40', 'documents', 'documents_verified', 'pending', 'verified', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-09 01:07:41'),
(7, '01a21c42-ad56-79d7-a78a-55d4e605cf40', 'orientation', 'orientation_scheduled', 'pending', 'scheduled', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-26 01:07:41'),
(8, '01a21c42-ae26-7424-aa31-fc16d49b9bcd', 'application', 'approved', 'pending', 'approved', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-07 01:07:41'),
(9, '01a21c42-ae26-7424-aa31-fc16d49b9bcd', 'documents', 'documents_verified', 'pending', 'verified', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-09 01:07:41'),
(10, '01a21c42-ae26-7424-aa31-fc16d49b9bcd', 'orientation', 'orientation_completed', 'scheduled', 'completed', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-10 01:07:41'),
(11, '01a21c42-ae26-7424-aa31-fc16d49b9bcd', 'inspection', 'inspection_failed', 'pending', 'failed', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-11 01:07:41'),
(12, '01a21c42-aeec-7953-937c-d2f167edd9f3', 'application', 'approved', 'pending', 'approved', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-07 01:07:41'),
(13, '01a21c42-aeec-7953-937c-d2f167edd9f3', 'documents', 'documents_verified', 'pending', 'verified', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-09 01:07:41'),
(14, '01a21c42-aeec-7953-937c-d2f167edd9f3', 'orientation', 'orientation_completed', 'scheduled', 'completed', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-10 01:07:41'),
(15, '01a21c42-aeec-7953-937c-d2f167edd9f3', 'inspection', 'inspection_passed', 'pending', 'passed', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-11 01:07:41'),
(16, '01a21c42-aeec-7953-937c-d2f167edd9f3', 'accreditation', 'accreditation_granted', 'not_accredited', 'accredited', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-12 01:07:41'),
(17, '01a21c42-afb2-739d-8141-e77657f6d967', 'application', 'approved', 'pending', 'approved', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-07 01:07:42'),
(18, '01a21c42-afb2-739d-8141-e77657f6d967', 'documents', 'documents_verified', 'pending', 'verified', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-09 01:07:42'),
(19, '01a21c42-afb2-739d-8141-e77657f6d967', 'orientation', 'orientation_completed', 'scheduled', 'completed', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-10 01:07:42'),
(20, '01a21c42-afb2-739d-8141-e77657f6d967', 'inspection', 'inspection_passed', 'pending', 'passed', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-11 01:07:42'),
(21, '01a21c42-afb2-739d-8141-e77657f6d967', 'accreditation', 'accreditation_granted', 'not_accredited', 'accredited', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-12 01:07:42'),
(22, '01a21c42-b073-7072-884e-e6073f6de04d', 'application', 'approved', 'pending', 'approved', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-07 01:07:42'),
(23, '01a21c42-b073-7072-884e-e6073f6de04d', 'documents', 'documents_verified', 'pending', 'verified', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-09 01:07:42'),
(24, '01a21c42-b073-7072-884e-e6073f6de04d', 'orientation', 'orientation_completed', 'scheduled', 'completed', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-10 01:07:42'),
(25, '01a21c42-b073-7072-884e-e6073f6de04d', 'inspection', 'inspection_passed', 'pending', 'passed', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-11 01:07:42'),
(26, '01a21c42-b073-7072-884e-e6073f6de04d', 'accreditation', 'accreditation_granted', 'not_accredited', 'accredited', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-12 01:07:42'),
(27, '01a21c42-b135-783d-8764-d4fe643503a6', 'application', 'approved', 'pending', 'approved', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-07 01:07:42'),
(28, '01a21c42-b135-783d-8764-d4fe643503a6', 'documents', 'documents_verified', 'pending', 'verified', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-09 01:07:42'),
(29, '01a21c42-b135-783d-8764-d4fe643503a6', 'orientation', 'orientation_completed', 'scheduled', 'completed', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-10 01:07:42'),
(30, '01a21c42-b135-783d-8764-d4fe643503a6', 'inspection', 'inspection_passed', 'pending', 'passed', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-11 01:07:42'),
(31, '01a21c42-b135-783d-8764-d4fe643503a6', 'accreditation', 'accreditation_granted', 'not_accredited', 'accredited', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-12 01:07:42'),
(32, '01a21c42-b1f9-74b0-b419-731e42a827a0', 'application', 'approved', 'pending', 'approved', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-07 01:07:42'),
(33, '01a21c42-b1f9-74b0-b419-731e42a827a0', 'documents', 'documents_verified', 'pending', 'verified', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-09 01:07:42'),
(34, '01a21c42-b1f9-74b0-b419-731e42a827a0', 'orientation', 'orientation_completed', 'scheduled', 'completed', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-10 01:07:42'),
(35, '01a21c42-b1f9-74b0-b419-731e42a827a0', 'inspection', 'inspection_passed', 'pending', 'passed', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-11 01:07:42'),
(36, '01a21c42-b1f9-74b0-b419-731e42a827a0', 'accreditation', 'accreditation_granted', 'not_accredited', 'accredited', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-12 01:07:42'),
(37, '01a21c42-b2bb-7f85-b23d-e3312612993c', 'application', 'approved', 'pending', 'approved', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-07 01:07:42'),
(38, '01a21c42-b2bb-7f85-b23d-e3312612993c', 'documents', 'documents_verified', 'pending', 'verified', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-09 01:07:42'),
(39, '01a21c42-b2bb-7f85-b23d-e3312612993c', 'orientation', 'orientation_completed', 'scheduled', 'completed', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-10 01:07:42'),
(40, '01a21c42-b2bb-7f85-b23d-e3312612993c', 'inspection', 'inspection_passed', 'pending', 'passed', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-11 01:07:42'),
(41, '01a21c42-b2bb-7f85-b23d-e3312612993c', 'accreditation', 'accreditation_granted', 'not_accredited', 'accredited', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-12 01:07:42'),
(42, '01a21c42-b37d-788f-b48c-6e8f436dd0b3', 'application', 'rejected', 'pending', 'rejected', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-07 01:07:43'),
(43, '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 'application', 'rider.approved', 'pending', 'approved', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-27 01:25:10'),
(44, '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 'documents', 'documents.verified', 'pending', 'verified', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-27 01:25:17'),
(45, '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 'orientation', 'orientation.scheduled', 'pending', 'scheduled', '01a21c42-a111-752f-8654-4819a05ac524', '2026-11-28 17:25:00 @ CEBU (facilitator: System Administrator)', '2026-11-27 01:25:39'),
(46, '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 'orientation', 'orientation.completed', 'scheduled', 'completed', '01a21c42-a111-752f-8654-4819a05ac524', 'Attended. ', '2026-11-27 01:25:43'),
(47, '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 'inspection', 'inspection.passed', 'pending', 'passed', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-27 01:26:10'),
(48, '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 'accreditation', 'accreditation.for_final_approval', 'not_accredited', 'for_final_approval', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-27 01:26:10'),
(49, '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 'accreditation', 'accreditation.granted', 'for_final_approval', 'accredited', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-27 01:26:13'),
(50, '01a21c42-b2bb-7f85-b23d-e3312612993c', 'account', 'rider.reactivated', 'suspended', 'active', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-30 01:10:01'),
(51, '01a21c42-ab06-7e08-8d6a-249b374374e5', 'application', 'rider.approved', 'pending', 'approved', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-30 22:13:43'),
(52, '01a21c42-ab06-7e08-8d6a-249b374374e5', 'documents', 'documents.failed', 'pending', 'failed', '01a21c42-a111-752f-8654-4819a05ac524', 'No uploaded files', '2026-11-30 22:29:59'),
(53, '01a23fbd-2384-72f1-85ea-b33999e29def', 'application', 'rider.approved', 'pending', 'approved', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-12-03 22:49:58'),
(54, '01a23fbd-2384-72f1-85ea-b33999e29def', 'documents', 'documents.verified', 'pending', 'verified', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-12-03 22:50:33'),
(55, '01a23fbd-2384-72f1-85ea-b33999e29def', 'orientation', 'orientation.scheduled', 'pending', 'scheduled', '01a21c42-a111-752f-8654-4819a05ac524', '2026-12-11 14:50:00 @ cebu (facilitator: System Administrator)', '2026-12-03 22:50:51'),
(56, '01a23fbd-2384-72f1-85ea-b33999e29def', 'orientation', 'orientation.completed', 'scheduled', 'completed', '01a21c42-a111-752f-8654-4819a05ac524', 'Attended. ', '2026-12-03 22:50:56'),
(57, '01a23fbd-2384-72f1-85ea-b33999e29def', 'inspection', 'inspection.passed', 'pending', 'passed', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-12-03 22:51:22'),
(58, '01a23fbd-2384-72f1-85ea-b33999e29def', 'accreditation', 'accreditation.for_final_approval', 'not_accredited', 'for_final_approval', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-12-03 22:51:22'),
(59, '01a23fbd-2384-72f1-85ea-b33999e29def', 'accreditation', 'accreditation.granted', 'for_final_approval', 'accredited', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-12-03 22:51:26'),
(60, '01a24ef2-5c51-760c-80bd-b958c559fc90', 'application', 'rider.approved', 'pending', 'approved', '01a21c42-a1dd-7dba-9bb3-e37ae0d60112', NULL, '2026-12-06 23:19:53'),
(61, '01a24ef2-5c51-760c-80bd-b958c559fc90', 'documents', 'documents.verified', 'pending', 'verified', '01a21c42-a1dd-7dba-9bb3-e37ae0d60112', NULL, '2026-12-06 23:24:23'),
(62, '01a24ef2-5c51-760c-80bd-b958c559fc90', 'orientation', 'orientation.scheduled', 'pending', 'scheduled', '01a21c42-a1dd-7dba-9bb3-e37ae0d60112', '2026-12-08 15:48:00 @ Cebu City (facilitator: Olivia Operations)', '2026-12-06 23:48:32'),
(63, '01a24ef2-5c51-760c-80bd-b958c559fc90', 'orientation', 'orientation.completed', 'scheduled', 'completed', '01a21c42-a1dd-7dba-9bb3-e37ae0d60112', 'Attended. ', '2026-12-06 23:48:39'),
(64, '01a24ef2-5c51-760c-80bd-b958c559fc90', 'inspection', 'inspection.passed', 'pending', 'passed', '01a21c42-a1dd-7dba-9bb3-e37ae0d60112', NULL, '2026-12-06 23:49:32'),
(65, '01a24ef2-5c51-760c-80bd-b958c559fc90', 'accreditation', 'accreditation.for_final_approval', 'not_accredited', 'for_final_approval', '01a21c42-a1dd-7dba-9bb3-e37ae0d60112', NULL, '2026-12-06 23:49:32'),
(66, '01a24ef2-5c51-760c-80bd-b958c559fc90', 'accreditation', 'accreditation.granted', 'for_final_approval', 'accredited', '01a21c42-a1dd-7dba-9bb3-e37ae0d60112', NULL, '2026-12-06 23:49:38');

-- --------------------------------------------------------

--
-- Table structure for table `rider_availability`
--

CREATE TABLE `rider_availability` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `rider_id` char(36) NOT NULL,
  `availability_status` varchar(30) NOT NULL DEFAULT 'offline',
  `is_online` tinyint(1) NOT NULL DEFAULT 0,
  `last_active_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rider_availability`
--

INSERT INTO `rider_availability` (`id`, `rider_id`, `availability_status`, `is_online`, `last_active_at`, `created_at`, `updated_at`) VALUES
(1, '01a21c42-aeec-7953-937c-d2f167edd9f3', 'offline', 0, '2026-11-28 02:54:16', '2026-11-27 01:07:41', '2026-11-29 18:27:01'),
(2, '01a21c42-afb2-739d-8141-e77657f6d967', 'on_trip', 1, '2026-11-27 01:07:42', '2026-11-27 01:07:42', '2026-11-27 01:07:42'),
(3, '01a21c42-b073-7072-884e-e6073f6de04d', 'offline', 0, '2026-11-27 01:07:42', '2026-11-27 01:07:42', '2026-11-27 01:12:46'),
(4, '01a21c42-b135-783d-8764-d4fe643503a6', 'offline', 0, '2026-11-27 01:07:42', '2026-11-27 01:07:42', '2026-11-27 01:12:46'),
(5, '01a21c42-b1f9-74b0-b419-731e42a827a0', 'offline', 0, '2026-11-26 01:07:42', '2026-11-27 01:07:42', '2026-11-27 01:07:42'),
(6, '01a21c42-b2bb-7f85-b23d-e3312612993c', 'offline', 0, '2026-11-26 01:07:42', '2026-11-27 01:07:42', '2026-11-27 01:07:42'),
(7, '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 'offline', 0, '2026-12-06 23:17:34', '2026-11-27 01:26:32', '2026-12-06 23:22:36'),
(8, '01a23fbd-2384-72f1-85ea-b33999e29def', 'offline', 0, '2026-12-06 22:12:00', '2026-12-03 22:53:45', '2026-12-06 22:17:01');

-- --------------------------------------------------------

--
-- Table structure for table `rider_booking_offers`
--

CREATE TABLE `rider_booking_offers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `booking_id` char(36) NOT NULL,
  `rider_id` char(36) NOT NULL,
  `distance_to_pickup` int(10) UNSIGNED NOT NULL,
  `estimated_pickup_time` int(10) UNSIGNED NOT NULL,
  `offer_status` varchar(30) NOT NULL DEFAULT 'sent',
  `notified_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NOT NULL,
  `responded_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rider_booking_offers`
--

INSERT INTO `rider_booking_offers` (`id`, `booking_id`, `rider_id`, `distance_to_pickup`, `estimated_pickup_time`, `offer_status`, `notified_at`, `expires_at`, `responded_at`, `created_at`, `updated_at`) VALUES
(1, 'bc8701b4-cc07-43d3-9cc6-3d40a32cb8c6', '01a21c42-aeec-7953-937c-d2f167edd9f3', 957, 6, 'accepted', '2026-11-25 09:57:00', '2026-11-25 09:57:20', '2026-11-25 09:57:08', '2026-11-25 09:57:00', '2026-11-25 09:57:00'),
(2, 'df603c46-3e13-4f39-870f-cb4304ac4aad', '01a21c42-afb2-739d-8141-e77657f6d967', 507, 3, 'accepted', '2026-11-23 09:46:00', '2026-11-23 09:46:20', '2026-11-23 09:46:08', '2026-11-23 09:46:00', '2026-11-23 09:46:00'),
(3, 'b5943846-27d3-4aa1-af22-fe06bacd22de', '01a21c42-b073-7072-884e-e6073f6de04d', 1307, 6, 'accepted', '2026-11-22 07:42:00', '2026-11-22 07:42:20', '2026-11-22 07:42:08', '2026-11-22 07:42:00', '2026-11-22 07:42:00'),
(4, '039a1690-b0a0-4d20-bc20-445c3fba95f8', '01a21c42-b1f9-74b0-b419-731e42a827a0', 1522, 4, 'accepted', '2026-11-20 01:28:00', '2026-11-20 01:28:20', '2026-11-20 01:28:08', '2026-11-20 01:28:00', '2026-11-20 01:28:00'),
(5, '874d43b0-930f-4f35-80a4-69e9f482bb78', '01a21c42-b2bb-7f85-b23d-e3312612993c', 1285, 7, 'accepted', '2026-11-18 00:46:00', '2026-11-18 00:46:20', '2026-11-18 00:46:08', '2026-11-18 00:46:00', '2026-11-18 00:46:00'),
(6, '1042db3c-4d56-45bf-bace-00e0802c75b3', '01a21c42-b135-783d-8764-d4fe643503a6', 398, 5, 'accepted', '2026-11-16 06:39:00', '2026-11-16 06:39:20', '2026-11-16 06:39:08', '2026-11-16 06:39:00', '2026-11-16 06:39:00'),
(7, '2da93d02-dda5-43e4-bf89-04bf41b9b070', '01a21c42-afb2-739d-8141-e77657f6d967', 594, 9, 'accepted', '2026-11-15 12:06:00', '2026-11-15 12:06:20', '2026-11-15 12:06:08', '2026-11-15 12:06:00', '2026-11-15 12:06:00'),
(8, 'a1ba42ff-fbde-4cb8-8f07-dd3c20966136', '01a21c42-b073-7072-884e-e6073f6de04d', 873, 6, 'accepted', '2026-11-13 03:03:00', '2026-11-13 03:03:20', '2026-11-13 03:03:08', '2026-11-13 03:03:00', '2026-11-13 03:03:00'),
(9, 'bb6ccad3-5bb8-4fa3-b0a9-28b5e610a55f', '01a21c42-b1f9-74b0-b419-731e42a827a0', 377, 7, 'accepted', '2026-11-11 09:41:00', '2026-11-11 09:41:20', '2026-11-11 09:41:08', '2026-11-11 09:41:00', '2026-11-11 09:41:00'),
(10, '8bf54339-9062-4e5b-ac39-d2cb9833d10c', '01a21c42-b2bb-7f85-b23d-e3312612993c', 1056, 3, 'accepted', '2026-11-10 10:23:00', '2026-11-10 10:23:20', '2026-11-10 10:23:08', '2026-11-10 10:23:00', '2026-11-10 10:23:00'),
(11, '9bf6d9aa-47d6-45b9-a14e-a86449cb4809', '01a21c42-aeec-7953-937c-d2f167edd9f3', 1232, 4, 'accepted', '2026-11-08 11:13:00', '2026-11-08 11:13:20', '2026-11-08 11:13:08', '2026-11-08 11:13:00', '2026-11-08 11:13:00'),
(12, '3102fc6c-6f49-487d-8c9c-c4093810e1e9', '01a21c42-b135-783d-8764-d4fe643503a6', 652, 3, 'accepted', '2026-11-06 12:03:00', '2026-11-06 12:03:20', '2026-11-06 12:03:08', '2026-11-06 12:03:00', '2026-11-06 12:03:00'),
(13, '751e9087-5f57-41a2-8f85-14130ddd7169', '01a21c42-b073-7072-884e-e6073f6de04d', 1377, 9, 'accepted', '2026-11-04 23:01:00', '2026-11-04 23:01:20', '2026-11-04 23:01:08', '2026-11-04 23:01:00', '2026-11-04 23:01:00'),
(14, '2e0ebabc-135d-4548-9da4-f556ea432892', '01a21c42-b1f9-74b0-b419-731e42a827a0', 361, 7, 'accepted', '2026-11-03 10:36:00', '2026-11-03 10:36:20', '2026-11-03 10:36:08', '2026-11-03 10:36:00', '2026-11-03 10:36:00'),
(15, 'a9c9c3c8-ff99-47f8-92d9-575cd14a470a', '01a21c42-b2bb-7f85-b23d-e3312612993c', 407, 7, 'accepted', '2026-11-01 03:54:00', '2026-11-01 03:54:20', '2026-11-01 03:54:08', '2026-11-01 03:54:00', '2026-11-01 03:54:00'),
(16, '9d1a1437-c526-42ff-941c-78ed54cd7ccd', '01a21c42-aeec-7953-937c-d2f167edd9f3', 886, 4, 'accepted', '2026-10-29 23:52:00', '2026-10-29 23:52:20', '2026-10-29 23:52:08', '2026-10-29 23:52:00', '2026-10-29 23:52:00'),
(17, '6e2f84d4-cb1f-458e-a996-50a0c35e37fe', '01a21c42-b073-7072-884e-e6073f6de04d', 1518, 8, 'accepted', '2026-11-24 10:05:00', '2026-11-24 10:05:20', '2026-11-24 10:05:08', '2026-11-24 10:05:00', '2026-11-24 10:05:00'),
(18, '918c69d8-d0c3-42e3-a7b2-94f4559a46e4', '01a21c42-b1f9-74b0-b419-731e42a827a0', 782, 4, 'accepted', '2026-11-23 00:30:00', '2026-11-23 00:30:20', '2026-11-23 00:30:08', '2026-11-23 00:30:00', '2026-11-23 00:30:00'),
(19, '3438f81b-ad29-413b-ad27-2a0a9ac86335', '01a21c42-aeec-7953-937c-d2f167edd9f3', 322, 3, 'accepted', '2026-11-27 01:03:43', '2026-11-27 01:04:03', '2026-11-27 01:03:51', '2026-11-27 01:03:43', '2026-11-27 01:03:43'),
(20, '2466ec72-358a-4dcf-b199-0fbfa2378b16', '01a21c42-afb2-739d-8141-e77657f6d967', 1474, 6, 'accepted', '2026-11-27 00:53:43', '2026-11-27 00:54:03', '2026-11-27 00:53:51', '2026-11-27 00:53:43', '2026-11-27 00:53:43'),
(21, '01a221cb-ee84-7851-999a-02c882c52aa3', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 0, 1, 'accepted', '2026-11-28 02:55:42', '2026-11-28 02:56:02', '2026-11-28 02:55:48', '2026-11-28 02:55:42', '2026-11-28 02:55:48'),
(22, '01a22a79-7c7a-7ab4-9f51-94e2468c919a', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 0, 1, 'accepted', '2026-11-29 19:22:14', '2026-11-29 19:22:34', '2026-11-29 19:22:19', '2026-11-29 19:22:14', '2026-11-29 19:22:19'),
(23, '01a22b38-bcfe-7c5e-a100-3d35e7b3f6c8', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 0, 1, 'accepted', '2026-11-29 22:51:08', '2026-11-29 22:51:28', '2026-11-29 22:51:14', '2026-11-29 22:51:08', '2026-11-29 22:51:14'),
(24, '01a22c08-1968-7220-a74a-259e32e4b473', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 0, 1, 'cancelled', '2026-11-30 02:38:07', '2026-11-30 02:38:27', NULL, '2026-11-30 02:38:07', '2026-11-30 02:38:11'),
(25, '01a22c09-6c9a-7c83-8300-0639672e7100', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 0, 1, 'accepted', '2026-11-30 02:39:04', '2026-11-30 02:39:24', '2026-11-30 02:39:10', '2026-11-30 02:39:04', '2026-11-30 02:39:10'),
(26, '01a23060-8ee2-72e9-937d-874228fd3c8d', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 0, 1, 'accepted', '2026-11-30 22:52:44', '2026-11-30 22:53:04', '2026-11-30 22:52:57', '2026-11-30 22:52:44', '2026-11-30 22:52:57'),
(27, '01a234a4-61cf-7e5a-bf15-e386d1ccb2d5', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 6, 1, 'accepted', '2026-12-01 18:45:17', '2026-12-01 18:45:37', '2026-12-01 18:45:24', '2026-12-01 18:45:17', '2026-12-01 18:45:24'),
(28, '01a23539-426a-7083-81e2-471328e00043', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 5, 1, 'accepted', '2026-12-01 21:27:54', '2026-12-01 21:28:14', '2026-12-01 21:28:03', '2026-12-01 21:27:54', '2026-12-01 21:28:03'),
(29, '01a23a0e-23be-7697-b87f-b1fee19d6162', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 0, 1, 'expired', '2026-12-02 19:58:54', '2026-12-02 19:59:14', NULL, '2026-12-02 19:58:54', '2026-12-02 19:59:16'),
(30, '01a23a0f-8ad2-7618-a411-9010f0c7ce98', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 0, 1, 'accepted', '2026-12-02 20:00:26', '2026-12-02 20:00:46', '2026-12-02 20:00:39', '2026-12-02 20:00:26', '2026-12-02 20:00:39'),
(32, '01a23a26-9caf-77eb-afbc-d5891552b69d', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 0, 1, 'cancelled', '2026-12-02 20:29:28', '2026-12-02 20:29:48', NULL, '2026-12-02 20:29:28', '2026-12-02 20:29:49'),
(33, '01a23a2f-35c7-733f-bd16-c3dc6feb6bc6', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 0, 1, 'expired', '2026-12-02 20:35:02', '2026-12-02 20:35:22', NULL, '2026-12-02 20:35:02', '2026-12-02 20:35:26'),
(35, '01a23a3d-a40e-72d0-80c1-5323ad5590ca', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 0, 1, 'accepted', '2026-12-02 20:54:00', '2026-12-02 20:54:20', '2026-12-02 20:54:15', '2026-12-02 20:54:00', '2026-12-02 20:54:15'),
(36, '01a23fd7-a4f4-763d-b3e1-c66b41ef76c3', '01a23fbd-2384-72f1-85ea-b33999e29def', 0, 1, 'accepted', '2026-12-03 22:57:13', '2026-12-03 22:57:33', '2026-12-03 22:57:24', '2026-12-03 22:57:13', '2026-12-03 22:57:24'),
(37, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', '01a23fbd-2384-72f1-85ea-b33999e29def', 0, 1, 'accepted', '2026-12-06 17:20:50', '2026-12-06 17:21:10', '2026-12-06 17:21:06', '2026-12-06 17:20:50', '2026-12-06 17:21:06'),
(38, '01a24f09-b3f4-7a9f-8248-7815627284c8', '01a23fbd-2384-72f1-85ea-b33999e29def', 0, 1, 'expired', '2026-12-06 21:46:05', '2026-12-06 21:46:25', NULL, '2026-12-06 21:46:05', '2026-12-06 21:46:26'),
(39, '01a24f0a-e478-7d60-9a67-e0eb57406a2c', '01a23fbd-2384-72f1-85ea-b33999e29def', 0, 1, 'expired', '2026-12-06 21:47:23', '2026-12-06 21:47:43', NULL, '2026-12-06 21:47:23', '2026-12-06 21:47:46'),
(40, '01a24f0c-0e95-74a3-a834-50a9fac7315a', '01a23fbd-2384-72f1-85ea-b33999e29def', 0, 1, 'expired', '2026-12-06 21:48:39', '2026-12-06 21:48:59', NULL, '2026-12-06 21:48:39', '2026-12-06 21:49:01'),
(41, '01a24f3a-ad47-773f-acf8-c3cdf9e893fc', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 0, 1, 'accepted', '2026-12-06 22:41:56', '2026-12-06 22:42:16', '2026-12-06 22:42:02', '2026-12-06 22:41:56', '2026-12-06 22:42:02'),
(42, '01a24f56-0a14-7b53-a0e6-9078537dac2d', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 0, 1, 'accepted', '2026-12-06 23:11:36', '2026-12-06 23:11:56', '2026-12-06 23:11:45', '2026-12-06 23:11:36', '2026-12-06 23:11:45');

-- --------------------------------------------------------

--
-- Table structure for table `rider_document_verifications`
--

CREATE TABLE `rider_document_verifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `rider_id` char(36) NOT NULL,
  `status` varchar(20) NOT NULL,
  `documents_checked` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`documents_checked`)),
  `verified_at` timestamp NOT NULL,
  `verified_by` char(36) DEFAULT NULL,
  `office_location` varchar(255) DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rider_document_verifications`
--

INSERT INTO `rider_document_verifications` (`id`, `rider_id`, `status`, `documents_checked`, `verified_at`, `verified_by`, `office_location`, `remarks`, `created_at`, `updated_at`) VALUES
(1, '01a21c42-ac89-788b-9360-ba0b163f08cc', 'verified', '{\"license\":true,\"registration\":true,\"receipt\":true,\"nbi\":true}', '2026-11-09 01:07:41', '01a21c42-a111-752f-8654-4819a05ac524', 'Migo Main Office', NULL, '2026-11-09 01:07:41', '2026-11-09 01:07:41'),
(2, '01a21c42-ad56-79d7-a78a-55d4e605cf40', 'verified', '{\"license\":true,\"registration\":true,\"receipt\":true,\"nbi\":true}', '2026-11-09 01:07:41', '01a21c42-a111-752f-8654-4819a05ac524', 'Migo Main Office', NULL, '2026-11-09 01:07:41', '2026-11-09 01:07:41'),
(3, '01a21c42-ae26-7424-aa31-fc16d49b9bcd', 'verified', '{\"license\":true,\"registration\":true,\"receipt\":true,\"nbi\":true}', '2026-11-09 01:07:41', '01a21c42-a111-752f-8654-4819a05ac524', 'Migo Main Office', NULL, '2026-11-09 01:07:41', '2026-11-09 01:07:41'),
(4, '01a21c42-aeec-7953-937c-d2f167edd9f3', 'verified', '{\"license\":true,\"registration\":true,\"receipt\":true,\"nbi\":true}', '2026-11-09 01:07:41', '01a21c42-a111-752f-8654-4819a05ac524', 'Migo Main Office', NULL, '2026-11-09 01:07:41', '2026-11-09 01:07:41'),
(5, '01a21c42-afb2-739d-8141-e77657f6d967', 'verified', '{\"license\":true,\"registration\":true,\"receipt\":true,\"nbi\":true}', '2026-11-09 01:07:42', '01a21c42-a111-752f-8654-4819a05ac524', 'Migo Main Office', NULL, '2026-11-09 01:07:42', '2026-11-09 01:07:42'),
(6, '01a21c42-b073-7072-884e-e6073f6de04d', 'verified', '{\"license\":true,\"registration\":true,\"receipt\":true,\"nbi\":true}', '2026-11-09 01:07:42', '01a21c42-a111-752f-8654-4819a05ac524', 'Migo Main Office', NULL, '2026-11-09 01:07:42', '2026-11-09 01:07:42'),
(7, '01a21c42-b135-783d-8764-d4fe643503a6', 'verified', '{\"license\":true,\"registration\":true,\"receipt\":true,\"nbi\":true}', '2026-11-09 01:07:42', '01a21c42-a111-752f-8654-4819a05ac524', 'Migo Main Office', NULL, '2026-11-09 01:07:42', '2026-11-09 01:07:42'),
(8, '01a21c42-b1f9-74b0-b419-731e42a827a0', 'verified', '{\"license\":true,\"registration\":true,\"receipt\":true,\"nbi\":true}', '2026-11-09 01:07:42', '01a21c42-a111-752f-8654-4819a05ac524', 'Migo Main Office', NULL, '2026-11-09 01:07:42', '2026-11-09 01:07:42'),
(9, '01a21c42-b2bb-7f85-b23d-e3312612993c', 'verified', '{\"license\":true,\"registration\":true,\"receipt\":true,\"nbi\":true}', '2026-11-09 01:07:42', '01a21c42-a111-752f-8654-4819a05ac524', 'Migo Main Office', NULL, '2026-11-09 01:07:42', '2026-11-09 01:07:42'),
(10, '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 'verified', '{\"license\":true,\"registration\":true,\"receipt\":true,\"nbi\":true}', '2026-11-27 01:25:17', '01a21c42-a111-752f-8654-4819a05ac524', NULL, NULL, '2026-11-27 01:25:17', '2026-11-27 01:25:17'),
(11, '01a21c42-ab06-7e08-8d6a-249b374374e5', 'failed', '{\"license\":false,\"registration\":false,\"receipt\":false,\"nbi\":false}', '2026-11-30 22:29:59', '01a21c42-a111-752f-8654-4819a05ac524', NULL, 'No uploaded files', '2026-11-30 22:29:59', '2026-11-30 22:29:59'),
(12, '01a23fbd-2384-72f1-85ea-b33999e29def', 'verified', '{\"license\":true,\"registration\":true,\"receipt\":true,\"nbi\":true}', '2026-12-03 22:50:33', '01a21c42-a111-752f-8654-4819a05ac524', NULL, NULL, '2026-12-03 22:50:33', '2026-12-03 22:50:33'),
(13, '01a24ef2-5c51-760c-80bd-b958c559fc90', 'verified', '{\"license\":true,\"registration\":true,\"receipt\":true,\"nbi\":true}', '2026-12-06 23:24:23', '01a21c42-a1dd-7dba-9bb3-e37ae0d60112', NULL, NULL, '2026-12-06 23:24:23', '2026-12-06 23:24:23');

-- --------------------------------------------------------

--
-- Table structure for table `rider_locations`
--

CREATE TABLE `rider_locations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `rider_id` char(36) NOT NULL,
  `latitude` decimal(10,7) NOT NULL,
  `longitude` decimal(10,7) NOT NULL,
  `heading` decimal(5,2) DEFAULT NULL,
  `speed` decimal(6,2) DEFAULT NULL,
  `accuracy` decimal(7,2) DEFAULT NULL,
  `last_location_update` timestamp NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rider_locations`
--

INSERT INTO `rider_locations` (`id`, `rider_id`, `latitude`, `longitude`, `heading`, `speed`, `accuracy`, `last_location_update`, `created_at`, `updated_at`) VALUES
(1, '01a21c42-aeec-7953-937c-d2f167edd9f3', 7.0730000, 125.6120000, 90.00, 0.00, 10.00, '2026-11-27 01:07:41', '2026-11-27 01:07:41', '2026-11-27 01:07:41'),
(2, '01a21c42-afb2-739d-8141-e77657f6d967', 7.0750000, 125.6140000, 90.00, 0.00, 10.00, '2026-11-27 01:07:42', '2026-11-27 01:07:42', '2026-11-27 01:07:42'),
(3, '01a21c42-b073-7072-884e-e6073f6de04d', 7.0690000, 125.6160000, 90.00, 0.00, 10.00, '2026-11-27 01:07:42', '2026-11-27 01:07:42', '2026-11-27 01:07:42'),
(4, '01a21c42-b135-783d-8764-d4fe643503a6', 7.0710000, 125.6120000, 90.00, 0.00, 10.00, '2026-11-27 01:07:42', '2026-11-27 01:07:42', '2026-11-27 01:07:42'),
(5, '01a21c42-b1f9-74b0-b419-731e42a827a0', 7.0730000, 125.6140000, 90.00, 0.00, 10.00, '2026-11-26 01:07:42', '2026-11-27 01:07:42', '2026-11-27 01:07:42'),
(6, '01a21c42-b2bb-7f85-b23d-e3312612993c', 7.0750000, 125.6160000, 90.00, 0.00, 10.00, '2026-11-26 01:07:42', '2026-11-27 01:07:42', '2026-11-27 01:07:42'),
(7, '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 10.2043963, 123.7548422, NULL, NULL, 111.00, '2026-12-06 23:17:34', '2026-11-27 01:26:32', '2026-12-06 23:17:34'),
(8, '01a23fbd-2384-72f1-85ea-b33999e29def', 10.2044054, 123.7548378, NULL, NULL, 106.00, '2026-12-06 22:12:00', '2026-12-03 22:53:44', '2026-12-06 22:12:00');

-- --------------------------------------------------------

--
-- Table structure for table `rider_orientations`
--

CREATE TABLE `rider_orientations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `rider_id` char(36) NOT NULL,
  `status` varchar(20) NOT NULL,
  `scheduled_at` timestamp NOT NULL,
  `location` varchar(255) NOT NULL,
  `facilitator_id` char(36) DEFAULT NULL,
  `scheduled_by` char(36) DEFAULT NULL,
  `attended` tinyint(1) DEFAULT NULL,
  `attendance_recorded_at` timestamp NULL DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `completed_by` char(36) DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rider_orientations`
--

INSERT INTO `rider_orientations` (`id`, `rider_id`, `status`, `scheduled_at`, `location`, `facilitator_id`, `scheduled_by`, `attended`, `attendance_recorded_at`, `completed_at`, `completed_by`, `remarks`, `created_at`, `updated_at`) VALUES
(1, '01a21c42-ad56-79d7-a78a-55d4e605cf40', 'scheduled', '2026-11-30 01:00:00', 'Migo Main Office, Training Room', '01a21c42-a111-752f-8654-4819a05ac524', '01a21c42-a111-752f-8654-4819a05ac524', NULL, NULL, NULL, NULL, NULL, '2026-11-26 01:07:41', '2026-11-26 01:07:41'),
(2, '01a21c42-ae26-7424-aa31-fc16d49b9bcd', 'completed', '2026-11-10 01:00:00', 'Migo Main Office, Training Room', '01a21c42-a111-752f-8654-4819a05ac524', '01a21c42-a111-752f-8654-4819a05ac524', 1, '2026-11-10 01:07:41', '2026-11-10 01:07:41', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-09 01:07:41', '2026-11-10 01:07:41'),
(3, '01a21c42-aeec-7953-937c-d2f167edd9f3', 'completed', '2026-11-10 01:00:00', 'Migo Main Office, Training Room', '01a21c42-a111-752f-8654-4819a05ac524', '01a21c42-a111-752f-8654-4819a05ac524', 1, '2026-11-10 01:07:41', '2026-11-10 01:07:41', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-09 01:07:41', '2026-11-10 01:07:41'),
(4, '01a21c42-afb2-739d-8141-e77657f6d967', 'completed', '2026-11-10 01:00:00', 'Migo Main Office, Training Room', '01a21c42-a111-752f-8654-4819a05ac524', '01a21c42-a111-752f-8654-4819a05ac524', 1, '2026-11-10 01:07:42', '2026-11-10 01:07:42', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-09 01:07:42', '2026-11-10 01:07:42'),
(5, '01a21c42-b073-7072-884e-e6073f6de04d', 'completed', '2026-11-10 01:00:00', 'Migo Main Office, Training Room', '01a21c42-a111-752f-8654-4819a05ac524', '01a21c42-a111-752f-8654-4819a05ac524', 1, '2026-11-10 01:07:42', '2026-11-10 01:07:42', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-09 01:07:42', '2026-11-10 01:07:42'),
(6, '01a21c42-b135-783d-8764-d4fe643503a6', 'completed', '2026-11-10 01:00:00', 'Migo Main Office, Training Room', '01a21c42-a111-752f-8654-4819a05ac524', '01a21c42-a111-752f-8654-4819a05ac524', 1, '2026-11-10 01:07:42', '2026-11-10 01:07:42', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-09 01:07:42', '2026-11-10 01:07:42'),
(7, '01a21c42-b1f9-74b0-b419-731e42a827a0', 'completed', '2026-11-10 01:00:00', 'Migo Main Office, Training Room', '01a21c42-a111-752f-8654-4819a05ac524', '01a21c42-a111-752f-8654-4819a05ac524', 1, '2026-11-10 01:07:42', '2026-11-10 01:07:42', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-09 01:07:42', '2026-11-10 01:07:42'),
(8, '01a21c42-b2bb-7f85-b23d-e3312612993c', 'completed', '2026-11-10 01:00:00', 'Migo Main Office, Training Room', '01a21c42-a111-752f-8654-4819a05ac524', '01a21c42-a111-752f-8654-4819a05ac524', 1, '2026-11-10 01:07:42', '2026-11-10 01:07:42', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-09 01:07:42', '2026-11-10 01:07:42'),
(9, '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 'completed', '2026-11-28 09:25:00', 'CEBU', '01a21c42-a111-752f-8654-4819a05ac524', '01a21c42-a111-752f-8654-4819a05ac524', 1, '2026-11-27 01:25:43', '2026-11-27 01:25:43', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-11-27 01:25:39', '2026-11-27 01:25:43'),
(10, '01a23fbd-2384-72f1-85ea-b33999e29def', 'completed', '2026-12-11 06:50:00', 'cebu', '01a21c42-a111-752f-8654-4819a05ac524', '01a21c42-a111-752f-8654-4819a05ac524', 1, '2026-12-03 22:50:56', '2026-12-03 22:50:56', '01a21c42-a111-752f-8654-4819a05ac524', NULL, '2026-12-03 22:50:51', '2026-12-03 22:50:56'),
(11, '01a24ef2-5c51-760c-80bd-b958c559fc90', 'completed', '2026-12-08 07:48:00', 'Cebu City', '01a21c42-a1dd-7dba-9bb3-e37ae0d60112', '01a21c42-a1dd-7dba-9bb3-e37ae0d60112', 1, '2026-12-06 23:48:39', '2026-12-06 23:48:39', '01a21c42-a1dd-7dba-9bb3-e37ae0d60112', NULL, '2026-12-06 23:48:32', '2026-12-06 23:48:39');

-- --------------------------------------------------------

--
-- Table structure for table `rider_subscriptions`
--

CREATE TABLE `rider_subscriptions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `rider_id` char(36) NOT NULL,
  `subscription_plan_id` bigint(20) UNSIGNED DEFAULT NULL,
  `plan_name_snapshot` varchar(80) NOT NULL,
  `duration_snapshot` varchar(40) NOT NULL,
  `price_snapshot` decimal(10,2) NOT NULL DEFAULT 0.00,
  `subscription_type` varchar(10) NOT NULL,
  `status` varchar(15) NOT NULL,
  `starts_at` timestamp NOT NULL,
  `expires_at` timestamp NOT NULL,
  `subscription_payment_id` bigint(20) UNSIGNED DEFAULT NULL,
  `trial_identity` varchar(64) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `rider_subscriptions`
--

INSERT INTO `rider_subscriptions` (`id`, `rider_id`, `subscription_plan_id`, `plan_name_snapshot`, `duration_snapshot`, `price_snapshot`, `subscription_type`, `status`, `starts_at`, `expires_at`, `subscription_payment_id`, `trial_identity`, `created_at`, `updated_at`) VALUES
(1, '01a21c51-ecd0-7d1e-9c27-406a11550c4b', NULL, 'Free Trial', '72 hours', 0.00, 'trial', 'expired', '2026-11-27 01:26:13', '2026-11-30 01:26:13', NULL, '2bf7d27d31abc1a408222f9254d1fc27502a3c2161595f3d735e7bc2e207a4f5', '2026-11-27 01:26:13', '2026-11-30 01:30:01'),
(2, '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 1, 'Basic', '3 months', 599.00, 'paid', 'active', '2026-11-27 01:27:03', '2027-02-27 01:27:03', 1, NULL, '2026-11-27 01:27:03', '2026-11-27 01:27:03'),
(3, '01a23fbd-2384-72f1-85ea-b33999e29def', NULL, 'Free Trial', '48 hours', 0.00, 'trial', 'expired', '2026-12-03 22:51:26', '2026-12-05 22:51:26', NULL, '1e63fd3574c5f801bbea9f243dbef9fa57b8892450de25f50522676ebd7c863b', '2026-12-03 22:51:26', '2026-12-06 17:10:01'),
(4, '01a23fbd-2384-72f1-85ea-b33999e29def', 2, 'Standard', '6 months', 1099.00, 'paid', 'active', '2026-12-03 22:59:18', '2027-06-03 22:59:18', 2, NULL, '2026-12-03 22:59:18', '2026-12-03 22:59:18'),
(5, '01a23fbd-2384-72f1-85ea-b33999e29def', 1, 'Basic', '3 months', 599.00, 'paid', 'scheduled', '2027-06-03 22:59:18', '2027-09-03 22:59:18', 3, NULL, '2026-12-06 17:46:52', '2026-12-06 17:46:52'),
(6, '01a24ef2-5c51-760c-80bd-b958c559fc90', NULL, 'Free Trial', '48 hours', 0.00, 'trial', 'active', '2026-12-06 23:49:38', '2026-12-08 23:49:38', NULL, 'a7a299743b009d3dada7031b7d3f4993c8ec7b7549f7a008d153f7b0ada0bdf9', '2026-12-06 23:49:38', '2026-12-06 23:49:38'),
(7, '01a24ef2-5c51-760c-80bd-b958c559fc90', 4, 'MINI TRIAL', '7 days', 350.00, 'paid', 'active', '2026-12-06 23:52:58', '2026-12-13 23:52:58', 4, NULL, '2026-12-06 23:52:58', '2026-12-06 23:52:58');

-- --------------------------------------------------------

--
-- Table structure for table `road_reports`
--

CREATE TABLE `road_reports` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `rider_id` char(36) DEFAULT NULL,
  `kind` varchar(12) NOT NULL,
  `latitude` decimal(10,7) NOT NULL,
  `longitude` decimal(10,7) NOT NULL,
  `radius_m` smallint(5) UNSIGNED NOT NULL DEFAULT 150,
  `road_name` varchar(120) DEFAULT NULL,
  `note` varchar(200) DEFAULT NULL,
  `status` varchar(12) NOT NULL DEFAULT 'unconfirmed',
  `verified_by` varchar(10) DEFAULT NULL,
  `verified_admin_id` char(36) DEFAULT NULL,
  `verified_at` timestamp NULL DEFAULT NULL,
  `closed_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `road_report_confirmations`
--

CREATE TABLE `road_report_confirmations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `road_report_id` bigint(20) UNSIGNED NOT NULL,
  `rider_id` char(36) NOT NULL,
  `still_blocked` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `safe_pickup_points`
--

CREATE TABLE `safe_pickup_points` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(120) NOT NULL,
  `note` varchar(200) DEFAULT NULL,
  `latitude` decimal(10,7) NOT NULL,
  `longitude` decimal(10,7) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('2xlaCB09vcIwTE8BSOwyIhhzcfK3lC26kMaKhkX1', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJrVUsxOWY4MFdDSWZmQnhPVlhkT1FpQXNHTzdCUXYxR3FLWW12N0Z5IiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvbG9jYWxob3N0OjgwMDBcL2FkbWluXC9zb3NcL2ZlZWQiLCJyb3V0ZSI6ImFkbWluLnNvcy5mZWVkIn0sInVybCI6eyJpbnRlbmRlZCI6Imh0dHA6XC9cL2xvY2FsaG9zdDo4MDAwXC9hZG1pblwvY29tcGxhaW50c1wvMDFhMjRmNTgtNjU0NS03ZDM3LThkZDktODcyYThhMGFjYWZkIn19', 1796627853),
('3ZywAjmtUw21SNZ0T1ixBflNaQEeyesYABdxLJlU', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJpQkdxcFBRMG9zWFBpaXNVdGZPSjVCb2hUeWQ5bGpxRE03ekRqNVhCIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2xvY2FsaG9zdDo4MDAwXC9hZG1pblwvc29zXC9mZWVkIiwicm91dGUiOiJhZG1pbi5zb3MuZmVlZCJ9LCJfZmxhc2giOnsib2xkIjpbXSwibmV3IjpbXX19', 1796627762),
('5EP2fFQkW5NyqrRN2ph4IWRx00uHhwGv7aFSw9Rk', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJ6b2poYlZ2ZXdaYWpTb01oM0ozZG1RYjVEVndOWTlRNDNGNlVjc0NEIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwIiwicm91dGUiOiJob21lIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1796624866),
('D6CkVEBPksatqwsnOBKImD1DHp2lyQe0iRmkAYPR', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJFY21ueU84OUtjaDEwQno4N3R3czZRZWhVYUVPNFlHbmNHZGprVWpnIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119fQ==', 1796623922),
('e4uXvWRseqoNEXPY70CgsWhD7FEKJCmr7c5Bma2h', NULL, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJGN2U5NnNDQlJPR3BXbGc0UVJEZ0NISVJmTlZMSlVXdW11V2RtVEFhIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvbG9jYWxob3N0OjgwMDBcL2Jpa2VyXC9kaXNwYXRjaFwvc3RhdGUiLCJyb3V0ZSI6ImJpa2VyLmRpc3BhdGNoLnN0YXRlIn19', 1796630181),
('O8RyKf6mpxcpqc5YB0dbYQDpvgPjIUP1H0ffbDTx', 2, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJ4QnhQcHp6Yk1CTlpvN0dIODA3S0VrSWVqeTFoZGNMT3lqMFZ1emhjIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL3dlYXRoZXIiLCJyb3V0ZSI6IndlYXRoZXIifSwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjIsInBhc3N3b3JkX2hhc2hfd2ViIjoiMDg0NTEzZWU2M2M2NjQzZmY4MzY5ZjI5MGNmMTlmOWEyOTQxNWRmMGY5Y2Y3ZjNkZDZiZmJmNWNmMDU0NzUzMyIsImluZXJ0aWEiOltdfQ==', 1796630469),
('UCla2QkbqzWNcEsed3hb8dg4hMLngzgcWP3KqrcJ', 28, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJoTlJBVEZhbllsY3IwOEs3OVJSQU5IRktuRlM0RXJjQlBrendWdWZmIiwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvMTI3LjAuMC4xOjgwMDBcL2Jpa2VyXC9kaXNwYXRjaFwvc3RhdGUiLCJyb3V0ZSI6ImJpa2VyLmRpc3BhdGNoLnN0YXRlIn0sImxvZ2luX3dlYl81OWJhMzZhZGRjMmIyZjk0MDE1ODBmMDE0YzdmNThlYTRlMzA5ODlkIjoyOCwicGFzc3dvcmRfaGFzaF93ZWIiOiI4MDllOTRjYWQwMDhkODc5MDdlN2I3N2Y4OWM1N2RhYjk4ODc2YWY0ZTk3ZDA4MDE3YjI0ZGU4ZTk1MDliODFlIn0=', 1796627854);

-- --------------------------------------------------------

--
-- Table structure for table `sos_alerts`
--

CREATE TABLE `sos_alerts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `initiator` varchar(10) NOT NULL DEFAULT 'passenger',
  `booking_id` char(36) NOT NULL,
  `passenger_id` char(36) DEFAULT NULL,
  `rider_id` char(36) DEFAULT NULL,
  `complaint_id` char(36) DEFAULT NULL,
  `trip_share_id` bigint(20) UNSIGNED DEFAULT NULL,
  `share_started_by_sos` tinyint(1) NOT NULL DEFAULT 0,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `accuracy_m` int(10) UNSIGNED DEFAULT NULL,
  `location_source` varchar(12) NOT NULL DEFAULT 'none',
  `contact_name` varchar(80) DEFAULT NULL,
  `contact_phone` varchar(20) DEFAULT NULL,
  `status` varchar(12) NOT NULL DEFAULT 'active',
  `cancelled_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sos_alerts`
--

INSERT INTO `sos_alerts` (`id`, `initiator`, `booking_id`, `passenger_id`, `rider_id`, `complaint_id`, `trip_share_id`, `share_started_by_sos`, `latitude`, `longitude`, `accuracy_m`, `location_source`, `contact_name`, `contact_phone`, `status`, `cancelled_at`, `created_at`, `updated_at`) VALUES
(1, 'rider', '01a22a79-7c7a-7ab4-9f51-94e2468c919a', '01a22a48-b554-7e1c-b3e1-5a4b3e29b212', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', '01a22a9c-aa81-7441-9116-c1309227215b', NULL, 0, 10.2468150, 123.7280500, 88, 'rider', NULL, NULL, 'active', NULL, '2026-11-29 20:00:40', '2026-11-29 20:00:40'),
(2, 'passenger', '01a22c09-6c9a-7c83-8300-0639672e7100', '01a22a48-b554-7e1c-b3e1-5a4b3e29b212', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', '01a22c0a-b69d-7e6e-a947-2324b6aedeb5', 6, 1, 10.2468150, 123.7280500, 212, 'passenger', NULL, NULL, 'cancelled', '2026-11-30 02:43:05', '2026-11-30 02:40:29', '2026-11-30 02:43:05'),
(3, 'rider', '01a22c09-6c9a-7c83-8300-0639672e7100', '01a22a48-b554-7e1c-b3e1-5a4b3e29b212', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', '01a22c10-79eb-79d2-a32f-8ed0ce56a14b', NULL, 0, 10.2468150, 123.7280500, 212, 'rider_phone', NULL, NULL, 'cancelled', '2026-11-30 02:47:59', '2026-11-30 02:46:47', '2026-11-30 02:47:59'),
(4, 'rider', '01a23060-8ee2-72e9-937d-874228fd3c8d', '01a22a48-b554-7e1c-b3e1-5a4b3e29b212', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', '01a23060-d5e4-7e49-a9fe-6c7f3f0cc06f', NULL, 0, 10.2043992, 123.7548374, 100, 'rider_phone', NULL, NULL, 'cancelled', '2026-11-30 22:55:31', '2026-11-30 22:53:02', '2026-11-30 22:55:31'),
(5, 'rider', '01a24f56-0a14-7b53-a0e6-9078537dac2d', '01a22a48-b554-7e1c-b3e1-5a4b3e29b212', '01a21c51-ecd0-7d1e-9c27-406a11550c4b', '01a24f58-6545-7d37-8dd9-872a8a0acafd', NULL, 0, 10.2044026, 123.7548392, 98, 'rider_phone', NULL, NULL, 'cancelled', '2026-12-06 23:14:32', '2026-12-06 23:12:02', '2026-12-06 23:14:32');

-- --------------------------------------------------------

--
-- Table structure for table `subscription_notice_log`
--

CREATE TABLE `subscription_notice_log` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `rider_subscription_id` bigint(20) UNSIGNED NOT NULL,
  `notice` varchar(40) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subscription_notice_log`
--

INSERT INTO `subscription_notice_log` (`id`, `rider_subscription_id`, `notice`, `created_at`) VALUES
(1, 1, 'trial_expiring', '2026-11-29 18:30:01'),
(74, 1, 'expired', '2026-11-30 01:30:01'),
(75, 3, 'trial_expiring', '2026-12-05 03:35:01'),
(92, 3, 'expired', '2026-12-06 17:10:01'),
(93, 7, 'expiring_7d', '2026-12-06 23:55:01');

-- --------------------------------------------------------

--
-- Table structure for table `subscription_payments`
--

CREATE TABLE `subscription_payments` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `rider_id` char(36) NOT NULL,
  `rider_subscription_id` bigint(20) UNSIGNED DEFAULT NULL,
  `subscription_plan_id` bigint(20) UNSIGNED DEFAULT NULL,
  `plan_name_snapshot` varchar(80) NOT NULL,
  `duration_snapshot` varchar(40) NOT NULL,
  `duration_value` smallint(5) UNSIGNED NOT NULL,
  `duration_unit` varchar(10) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_method` varchar(30) NOT NULL,
  `provider` varchar(20) DEFAULT NULL,
  `provider_session_id` varchar(100) DEFAULT NULL,
  `provider_payment_id` varchar(100) DEFAULT NULL,
  `checkout_url` text DEFAULT NULL,
  `transaction_reference` varchar(100) DEFAULT NULL,
  `payment_proof` varchar(255) DEFAULT NULL,
  `status` varchar(15) NOT NULL DEFAULT 'pending',
  `verified_by` char(36) DEFAULT NULL,
  `verified_at` timestamp NULL DEFAULT NULL,
  `rejection_reason` varchar(300) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subscription_payments`
--

INSERT INTO `subscription_payments` (`id`, `rider_id`, `rider_subscription_id`, `subscription_plan_id`, `plan_name_snapshot`, `duration_snapshot`, `duration_value`, `duration_unit`, `amount`, `payment_method`, `provider`, `provider_session_id`, `provider_payment_id`, `checkout_url`, `transaction_reference`, `payment_proof`, `status`, `verified_by`, `verified_at`, `rejection_reason`, `created_at`, `updated_at`) VALUES
(1, '01a21c51-ecd0-7d1e-9c27-406a11550c4b', 2, 1, 'Basic', '3 months', 3, 'month', 599.00, 'gcash', 'xendit', '6b094cd18269bb07ae4affcb', 'ewc_17e29788-3e80-4e91-876c-87b35d870df0', 'https://checkout-staging.xendit.co/web/6b094cd18269bb07ae4affcb', NULL, NULL, 'verified', NULL, '2026-11-27 01:27:03', NULL, '2026-11-27 01:26:41', '2026-11-27 01:27:03'),
(2, '01a23fbd-2384-72f1-85ea-b33999e29def', 4, 2, 'Standard', '6 months', 6, 'month', 1099.00, 'paymaya', 'xendit', '6b12649440ecfd1d16ee99eb', 'ewc_c2c0f408-1158-4afa-a631-a545c0379196', 'https://checkout-staging.xendit.co/web/6b12649440ecfd1d16ee99eb', NULL, NULL, 'verified', NULL, '2026-12-03 22:59:18', NULL, '2026-12-03 22:58:29', '2026-12-03 22:59:18'),
(3, '01a23fbd-2384-72f1-85ea-b33999e29def', 5, 1, 'Basic', '3 months', 3, 'month', 599.00, 'gcash', 'xendit', '6b160ff262a3e48eb8e4e74c', 'ewc_fde9193e-3e7c-4705-958e-0d38f44de82b', 'https://checkout-staging.xendit.co/web/6b160ff262a3e48eb8e4e74c', NULL, NULL, 'verified', NULL, '2026-12-06 17:46:52', NULL, '2026-12-06 17:46:27', '2026-12-06 17:46:52'),
(4, '01a24ef2-5c51-760c-80bd-b958c559fc90', 7, 4, 'MINI TRIAL', '7 days', 7, 'day', 350.00, 'gcash', 'xendit', '6b1665c52fdfd368e5fbee70', 'ewc_ef80e76a-b37c-4545-b654-c59b327eab2e', 'https://checkout-staging.xendit.co/web/6b1665c52fdfd368e5fbee70', NULL, NULL, 'verified', NULL, '2026-12-06 23:52:58', NULL, '2026-12-06 23:52:37', '2026-12-06 23:52:58');

-- --------------------------------------------------------

--
-- Table structure for table `subscription_plans`
--

CREATE TABLE `subscription_plans` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(80) NOT NULL,
  `description` text DEFAULT NULL,
  `color` varchar(7) DEFAULT NULL,
  `duration_value` smallint(5) UNSIGNED NOT NULL,
  `duration_unit` varchar(10) NOT NULL DEFAULT 'month',
  `price` decimal(10,2) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` smallint(5) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subscription_plans`
--

INSERT INTO `subscription_plans` (`id`, `name`, `description`, `color`, `duration_value`, `duration_unit`, `price`, `is_active`, `sort_order`, `created_at`, `updated_at`) VALUES
(1, 'Basic', '3 months of unlimited booking access.', '#F5C542', 3, 'month', 599.00, 1, 1, '2026-11-27 01:07:37', '2026-11-27 01:07:37'),
(2, 'Standard', '6 months of unlimited booking access.', '#2C4F73', 6, 'month', 1099.00, 1, 2, '2026-11-27 01:07:37', '2026-11-27 01:07:37'),
(3, 'Premium', '1 year of unlimited booking access.', '#171717', 12, 'month', 1999.00, 1, 3, '2026-11-27 01:07:37', '2026-11-27 01:07:37'),
(4, 'MINI TRIAL', NULL, '#1B7F5C', 7, 'day', 350.00, 1, 4, '2026-12-06 22:32:05', '2026-12-06 22:32:56');

-- --------------------------------------------------------

--
-- Table structure for table `teams`
--

CREATE TABLE `teams` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `slug` varchar(255) NOT NULL,
  `is_personal` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `team_invitations`
--

CREATE TABLE `team_invitations` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `code` varchar(64) NOT NULL,
  `team_id` bigint(20) UNSIGNED NOT NULL,
  `email` varchar(255) NOT NULL,
  `role` varchar(255) NOT NULL,
  `invited_by` bigint(20) UNSIGNED NOT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `accepted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `team_members`
--

CREATE TABLE `team_members` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `team_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `role` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `trip_messages`
--

CREATE TABLE `trip_messages` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `booking_id` char(36) NOT NULL,
  `sender_role` varchar(12) NOT NULL,
  `sender_user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `body` varchar(500) NOT NULL,
  `is_quick_reply` tinyint(1) NOT NULL DEFAULT 0,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `trip_messages`
--

INSERT INTO `trip_messages` (`id`, `booking_id`, `sender_role`, `sender_user_id`, `body`, `is_quick_reply`, `read_at`, `created_at`, `updated_at`) VALUES
(1, '01a221cb-ee84-7851-999a-02c882c52aa3', 'passenger', 10, 'Nasaan ka na po?', 1, '2026-11-28 03:27:18', '2026-11-28 03:26:58', '2026-11-28 03:27:18'),
(2, '01a221cb-ee84-7851-999a-02c882c52aa3', 'rider', 28, 'Nandito na po ako sa pickup.', 1, '2026-11-28 03:27:29', '2026-11-28 03:27:27', '2026-11-28 03:27:29'),
(3, '01a221cb-ee84-7851-999a-02c882c52aa3', 'passenger', 10, 'Sige po, salamat!', 1, '2026-11-28 03:28:09', '2026-11-28 03:28:09', '2026-11-28 03:28:09'),
(4, '01a221cb-ee84-7851-999a-02c882c52aa3', 'rider', 28, 'Here na maam', 0, '2026-11-28 03:29:49', '2026-11-28 03:29:47', '2026-11-28 03:29:49'),
(5, '01a221cb-ee84-7851-999a-02c882c52aa3', 'passenger', 10, 'Sige po, salamat!', 1, '2026-11-28 03:30:09', '2026-11-28 03:30:07', '2026-11-28 03:30:09'),
(6, '01a22a79-7c7a-7ab4-9f51-94e2468c919a', 'rider', 28, 'Papunta na po ako.', 1, '2026-11-29 19:22:40', '2026-11-29 19:22:34', '2026-11-29 19:22:40'),
(7, '01a24e16-85c3-7c1c-8c1a-38f82e579ae9', 'passenger', 33, 'Nandito na po ako.', 1, '2026-12-06 17:30:37', '2026-12-06 17:30:15', '2026-12-06 17:30:37');

-- --------------------------------------------------------

--
-- Table structure for table `trip_shares`
--

CREATE TABLE `trip_shares` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `booking_id` char(36) NOT NULL,
  `created_by_user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `token` varchar(64) NOT NULL,
  `expires_at` timestamp NOT NULL,
  `revoked_at` timestamp NULL DEFAULT NULL,
  `last_viewed_at` timestamp NULL DEFAULT NULL,
  `view_count` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `trip_shares`
--

INSERT INTO `trip_shares` (`id`, `booking_id`, `created_by_user_id`, `token`, `expires_at`, `revoked_at`, `last_viewed_at`, `view_count`, `created_at`, `updated_at`) VALUES
(1, '3438f81b-ad29-413b-ad27-2a0a9ac86335', 10, 'x6cc2eI5wqm8VIQPIlWfJxzQGccurwnZ1SqqNfJM', '2026-11-28 14:53:13', '2026-11-28 02:54:09', '2026-11-28 02:53:55', 2, '2026-11-28 02:53:13', '2026-11-28 02:54:09'),
(2, '01a221cb-ee84-7851-999a-02c882c52aa3', 10, 'lOEX31GH42LLFJQztPQTzcm7r4mUZ82WvNhIwfMZ', '2026-11-28 15:32:00', NULL, '2026-11-28 04:42:45', 9, '2026-11-28 03:32:00', '2026-11-28 04:42:45'),
(3, '01a22a79-7c7a-7ab4-9f51-94e2468c919a', 29, '8y7njHbg6cdp9mQIW4ALDGYB1UF2lTQh0NKgxAUE', '2026-11-30 07:23:02', '2026-11-29 19:28:55', '2026-11-29 19:28:32', 1, '2026-11-29 19:23:02', '2026-11-29 19:28:55'),
(4, '01a22a79-7c7a-7ab4-9f51-94e2468c919a', 29, '7IRmmHGJFtLEYc9LOIQfloseoN4FU8pRXDk6WqHE', '2026-11-30 07:39:13', '2026-11-29 19:39:38', '2026-11-29 19:39:29', 1, '2026-11-29 19:39:13', '2026-11-29 19:39:38'),
(5, '01a22b38-bcfe-7c5e-a100-3d35e7b3f6c8', 29, 'LSxVfuRxxCfPhqEzLhqo4fe20N5D3KnnPiQ7DA2i', '2026-11-30 10:51:28', NULL, '2026-11-29 22:51:35', 1, '2026-11-29 22:51:28', '2026-11-29 22:51:35'),
(6, '01a22c09-6c9a-7c83-8300-0639672e7100', 29, 'NSLMCir3k3l0HwBHg3Q5oDtl0FiWxxkBhaj8YLEn', '2026-11-30 14:40:29', '2026-11-30 02:43:05', '2026-11-30 02:42:34', 1, '2026-11-30 02:40:29', '2026-11-30 02:43:05');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `google_id` varchar(64) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `phone_verified_at` timestamp NULL DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `has_password` tinyint(1) NOT NULL DEFAULT 1,
  `role` varchar(20) NOT NULL DEFAULT 'customer',
  `two_factor_secret` text DEFAULT NULL,
  `two_factor_recovery_codes` text DEFAULT NULL,
  `two_factor_confirmed_at` timestamp NULL DEFAULT NULL,
  `current_team_id` bigint(20) UNSIGNED DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `google_id`, `phone`, `phone_verified_at`, `email_verified_at`, `password`, `has_password`, `role`, `two_factor_secret`, `two_factor_recovery_codes`, `two_factor_confirmed_at`, `current_team_id`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'System Administrator', 'admin@migo.test', NULL, NULL, NULL, '2026-11-27 01:07:38', '$2y$12$yjrRSENJtN4ccTD6WK7fBuR8ooCyp4L2Be80pNB/Lv28uuHBD7v6u', 1, 'admin', NULL, NULL, NULL, NULL, NULL, '2026-11-27 01:07:38', '2026-11-27 01:07:38'),
(2, 'Olivia Operations', 'ops@migo.test', NULL, NULL, NULL, '2026-11-27 01:07:38', '$2y$12$ouiGAWcB09wFY3B4MWXH2uqp4ac3ueEdN1X7hzGauNnb9DtBsRJou', 1, 'admin', NULL, NULL, NULL, NULL, NULL, '2026-11-27 01:07:38', '2026-11-27 01:07:38'),
(3, 'Sam Support', 'support@migo.test', NULL, NULL, NULL, '2026-11-27 01:07:38', '$2y$12$zTxLvUyt2tuB1k1pegy3JOerEvvCf9rKnhixNsSbGqRuoKRlFAZpm', 1, 'admin', NULL, NULL, NULL, NULL, NULL, '2026-11-27 01:07:38', '2026-11-27 01:07:38'),
(4, 'Sid Suspended', 'suspended-staff@migo.test', NULL, NULL, NULL, '2026-11-27 01:07:38', '$2y$12$p6GWtY/8gpkz/jDYBm1Svu/cZtozYfl5hOXA4L69cO.op.COqpCCy', 1, 'admin', NULL, NULL, NULL, NULL, NULL, '2026-11-27 01:07:38', '2026-11-27 01:07:38'),
(5, 'Juan Dela Cruz', 'juan@migo.test', NULL, '+639171110001', '2026-11-27 01:07:38', '2026-11-27 01:07:38', '$2y$12$LcGpeySit866GxnFfUNWROgiHmsgeSw1xK8fxjyl.behP9GiVOWNe', 1, 'customer', NULL, NULL, NULL, NULL, NULL, '2026-11-27 01:07:39', '2026-11-27 01:07:39'),
(6, 'Maria Santos', 'maria@migo.test', NULL, NULL, NULL, '2026-11-27 01:07:39', '$2y$12$Q6Il2OQpzB9475qiNP0kCO91BhY9.apSY2tINUEYpuWX263yMyN5K', 0, 'customer', NULL, NULL, NULL, NULL, NULL, '2026-11-27 01:07:39', '2026-11-27 01:07:39'),
(7, 'Pedro Reyes', 'pedro@migo.test', 'seed-google-0001', NULL, NULL, '2026-11-27 01:07:39', '$2y$12$GmVa6dimrWOYaKaSFYaDSei8eVFvQXC01HYzyfKAlya81JMzBpR82', 0, 'customer', NULL, NULL, NULL, NULL, NULL, '2026-11-27 01:07:39', '2026-11-27 01:07:39'),
(8, 'Ana Lopez', NULL, NULL, '+639171110004', '2026-11-27 01:07:39', NULL, '$2y$12$/6M1Yv3zYLFBcCSdC48a6eSosFS0PaWJFUi06HOhKG76ppV8I6yLO', 0, 'customer', NULL, NULL, NULL, NULL, NULL, '2026-11-27 01:07:39', '2026-11-27 01:07:39'),
(9, '', NULL, NULL, '+639171110005', '2026-11-27 01:07:39', NULL, '$2y$12$zIgHwl/KN9vOfTAbF8mDwuUnjtLh7QYFooVo86lSNWOKLF1Zm5aje', 0, 'customer', NULL, NULL, NULL, NULL, NULL, '2026-11-27 01:07:39', '2026-11-27 01:07:39'),
(10, 'Liza Garcia', 'liza@migo.test', NULL, '+639171110006', '2026-11-27 01:07:39', '2026-11-27 01:07:39', '$2y$12$0SNNkxKr8H0BJf/ckMVPpegp2zeXDKz45DiTNTB8CKt4/lTC2z7kq', 1, 'customer', NULL, NULL, NULL, NULL, NULL, '2026-11-27 01:07:40', '2026-11-27 01:07:40'),
(11, 'Jose Ramos', 'jose@migo.test', NULL, '+639171110007', '2026-11-27 01:07:40', '2026-11-27 01:07:40', '$2y$12$1RB.GnYbp3F16xNIJC7ZFeP4jx9JJWHAxhB.TT4EpO1B7P020nYlm', 1, 'customer', NULL, NULL, NULL, NULL, NULL, '2026-11-27 01:07:40', '2026-11-27 01:07:40'),
(12, 'Sandra Suspended', 'suspended@migo.test', NULL, '+639171110008', '2026-11-27 01:07:40', '2026-11-27 01:07:40', '$2y$12$Pspvu8aEPsbQFoGotZk4Mu.vjC/grJcmiLhMTFgAUbjIS55J46gB2', 1, 'customer', NULL, NULL, NULL, NULL, NULL, '2026-11-27 01:07:40', '2026-11-27 01:07:40'),
(13, 'Dante Deactivated', 'deactivated@migo.test', NULL, '+639171110009', '2026-11-27 01:07:40', '2026-11-27 01:07:40', '$2y$12$kLkPTVpNBQNf4yYrzag3NON9bpvE4MFtc.YA2Atq/KH9TyOoIQGAe', 1, 'customer', NULL, NULL, NULL, NULL, NULL, '2026-11-27 01:07:40', '2026-11-27 01:07:40'),
(14, 'Rico Pending', 'r1@migo.test', NULL, NULL, NULL, '2026-11-27 01:07:40', '$2y$12$diHNpZY.pdPVQ.QHf/fRnOvF0wFNyQEW/WzK4WNuujVJ3CRgnd1Nu', 1, 'biker', NULL, NULL, NULL, NULL, NULL, '2026-11-27 01:07:40', '2026-11-27 01:07:40'),
(15, 'Dodong Approved', 'r2@migo.test', NULL, NULL, NULL, '2026-11-27 01:07:40', '$2y$12$4Zt0qDDBO2PZD4JGwISoxeeC4BDznVCPecThX7Da/1YoMSvvOAmMK', 1, 'biker', NULL, NULL, NULL, NULL, NULL, '2026-11-27 01:07:41', '2026-11-27 01:07:41'),
(16, 'Ramil Docs', 'r3@migo.test', NULL, NULL, NULL, '2026-11-27 01:07:41', '$2y$12$jUyGH8xCVjgrs4RR/zJg.O6U5UhfZUZjoir4TiOO7UFe/rhqO0XkS', 1, 'biker', NULL, NULL, NULL, NULL, NULL, '2026-11-27 01:07:41', '2026-11-27 01:07:41'),
(17, 'Nonoy Orientation', 'r4@migo.test', NULL, NULL, NULL, '2026-11-27 01:07:41', '$2y$12$Dye5DS5MJMOMs88fKtkLJOuoN9Hu/l3877EifxXaX6zpKEZU0KAGG', 1, 'biker', NULL, NULL, NULL, NULL, NULL, '2026-11-27 01:07:41', '2026-11-27 01:07:41'),
(18, 'Bong Inspection', 'r5@migo.test', NULL, NULL, NULL, '2026-11-27 01:07:41', '$2y$12$oaN.7fB/Fxq1i8zWS7hWD.eDYwtCWMnaEw3gEXfWpr09YVG8/nBVe', 1, 'biker', NULL, NULL, NULL, NULL, NULL, '2026-11-27 01:07:41', '2026-11-27 01:07:41'),
(19, 'Carlo Assigned', 'r6@migo.test', NULL, NULL, NULL, '2026-11-27 01:07:41', '$2y$12$iD0ALuEpUoR86.JdhhldPumHKc.lx6ryIkw2hYoRKpObyacgOLiHa', 1, 'biker', NULL, NULL, NULL, NULL, NULL, '2026-11-27 01:07:41', '2026-11-27 01:07:41'),
(20, 'Mario Ongoing', 'r7@migo.test', NULL, NULL, NULL, '2026-11-27 01:07:41', '$2y$12$lQFmQvOPGDBhGZiis9Cu4.MYDQYXgHxnjPCuhVjmY10vnHKeFFpYm', 1, 'biker', NULL, NULL, NULL, NULL, NULL, '2026-11-27 01:07:42', '2026-11-27 01:07:42'),
(21, 'Ely Available', 'r8@migo.test', NULL, NULL, NULL, '2026-11-27 01:07:42', '$2y$12$/jrtjrSSa7W4g8DH/1OGxuW0oSUHTKHFZf/8zpgUvBSrQuwjHK0FG', 1, 'biker', NULL, NULL, NULL, NULL, NULL, '2026-11-27 01:07:42', '2026-11-27 01:07:42'),
(22, 'Nelson Cars', 'r9@migo.test', NULL, NULL, NULL, '2026-11-27 01:07:42', '$2y$12$EU4FXyS46Zhyh7U3b60p9eue4EVucJ6YitOefGsc2MTgfJ1YhKiTO', 1, 'biker', NULL, NULL, NULL, NULL, NULL, '2026-11-27 01:07:42', '2026-11-27 01:07:42'),
(23, 'Tonyo Offline', 'r10@migo.test', NULL, NULL, NULL, '2026-11-27 01:07:42', '$2y$12$6namWCkjZXKMbBtzlXEKfeGw8Mlldb5eXo0HZhgbLVr66J5Vq5MJe', 1, 'biker', NULL, NULL, NULL, NULL, NULL, '2026-11-27 01:07:42', '2026-11-27 01:07:42'),
(24, 'Rey Suspended', 'r11@migo.test', NULL, NULL, NULL, '2026-11-27 01:07:42', '$2y$12$GHTUIyeOj0LzzVK0kfg6n.9WpLEH4k1yxypdtQz084HjjIw1qUOVG', 1, 'biker', NULL, NULL, NULL, NULL, NULL, '2026-11-27 01:07:42', '2026-11-27 01:07:42'),
(25, 'Rolly Rejected', 'r12@migo.test', NULL, NULL, NULL, '2026-11-27 01:07:42', '$2y$12$OGYl8ZIoE7oqJmUDSnzKLuNttIDt1Xa4YHhLJVAH8Y87NuNZ9QjSm', 1, 'biker', NULL, NULL, NULL, NULL, NULL, '2026-11-27 01:07:43', '2026-11-27 01:07:43'),
(26, 'Dana Demo', 'sedemodiodana+ss1@gmail.com', NULL, NULL, NULL, NULL, '$2y$12$PpJgW5quQRvLB.mwuKc6meJzI/dRwOWBBkJyuv76Ldl7Cx21CkTx6', 1, 'admin', NULL, NULL, NULL, NULL, 'z7DE0AqcG1RZ5m6REEfyySbLbq8ozSFuFLC3i9TtLHzCVNSWdOgnskZPmf49', '2026-11-27 01:14:14', '2026-11-27 01:15:43'),
(27, 'Diodana Jane C. Sedemo', 'sedemodiodana+c1@gmail.com', NULL, NULL, NULL, '2026-11-27 01:20:33', '$2y$12$p3v6JedRfD3bf7/9lXHmQ.J2y7nYJqgwkk4bL9IsH2vVvR0bxihZC', 0, 'customer', NULL, NULL, NULL, NULL, NULL, '2026-11-27 01:20:34', '2026-11-27 01:20:53'),
(28, 'Junjie Adlawan', 'junjieadlawan015+b1@gmail.com', NULL, NULL, NULL, '2026-11-27 01:24:20', '$2y$12$/dQYey6nHKLVVbzEldpfQeu.NIePYx5WmUNwJAnDhh0dzCm5.CcZW', 1, 'biker', NULL, NULL, NULL, NULL, 'CCtqSIMNoXCVZLsIGI2Tk3LOKhjdX1IFUpEK1wFASlGdGj0o7y5xGGcRbaUE', '2026-11-27 01:24:20', '2026-12-06 22:09:15'),
(29, 'Diodana Sedemo', 'sedemodiodana@gmail.com', '115352725863738456313', NULL, NULL, '2026-11-29 18:28:56', '$2y$12$sCQCMFwSZWMRv9YngyMO0O18DUNRgAbVJXao3CGwxtnJkXh4d2kMG', 1, 'customer', NULL, NULL, NULL, NULL, NULL, '2026-11-29 18:28:57', '2026-12-06 22:23:42'),
(30, 'Elisha Mondragon', 'sedemodiodana+ss2@gmail.com', NULL, NULL, NULL, NULL, '$2y$12$b90w3PPKcZiV7sNDS2m8ReazYiQGzodI2kawQtaYafHQ23QRJ/mFa', 1, 'admin', NULL, NULL, NULL, NULL, NULL, '2026-12-01 00:25:35', '2026-12-01 00:25:35'),
(31, 'Junjie Adlawan', 'junjieadlawan015@gmail.com', '110077721410654618622', NULL, NULL, '2026-12-01 18:43:13', '$2y$12$BjZ5YwSCpvadPuNaLBHCbe276Q5yg8m9rpPqons03BQxJzjmN9oL2', 0, 'customer', NULL, NULL, NULL, NULL, NULL, '2026-12-01 18:43:14', '2026-12-01 18:43:14'),
(32, 'Junjie Adlawan', 'junjieadlawan013@gmail.com', '112597328510601892024', NULL, NULL, '2026-12-01 18:46:48', '$2y$12$WbCOP5vGbGJmTEg0im/mwuiDC3mqadRoC7u93mkWtkuzdk.2aJRna', 0, 'customer', NULL, NULL, NULL, NULL, NULL, '2026-12-01 18:46:48', '2026-12-01 18:46:48'),
(33, 'Busssy', 'busssy32@gmail.com', '113653793264797880517', NULL, NULL, '2026-12-01 21:16:07', '$2y$12$T2urDZdHpTe73AUfTAy9sOhJ4.0Ty0usnn6lK5dqUQ861ofGU5Hn2', 0, 'customer', NULL, NULL, NULL, NULL, NULL, '2026-12-01 21:16:08', '2026-12-01 21:16:08'),
(34, 'Dana Sedemo', 'danasedemo@gmail.com', NULL, NULL, NULL, '2026-12-03 22:28:09', '$2y$12$12qJ.oax8PTSkLNq8kxXGOXyKcyz2MV03Xc6Ow79neY29SAIPNPy.', 1, 'biker', NULL, NULL, NULL, NULL, NULL, '2026-12-03 22:28:09', '2026-12-03 22:28:09'),
(35, 'Junjun Bolawan', 'junjieadlawan015+67@gmail.com', NULL, NULL, NULL, '2026-12-06 21:20:35', '$2y$12$LafB5wdzDwl1f.F7ZlnLcO45bADSu1EDpR4BO4g8cwLVR2Kvo8G9i', 1, 'biker', NULL, NULL, NULL, NULL, NULL, '2026-12-06 21:20:35', '2026-12-06 21:20:35');

-- --------------------------------------------------------

--
-- Table structure for table `weather_advisories`
--

CREATE TABLE `weather_advisories` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `admin_id` char(36) DEFAULT NULL,
  `source` varchar(20) NOT NULL,
  `level` varchar(10) NOT NULL DEFAULT 'info',
  `title` varchar(120) NOT NULL,
  `message` text NOT NULL,
  `area_name` varchar(120) DEFAULT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `radius_km` decimal(6,2) DEFAULT NULL,
  `source_url` varchar(255) DEFAULT NULL,
  `starts_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `expires_at` timestamp NOT NULL,
  `cancelled_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `weather_advisories`
--

INSERT INTO `weather_advisories` (`id`, `admin_id`, `source`, `level`, `title`, `message`, `area_name`, `latitude`, `longitude`, `radius_km`, `source_url`, `starts_at`, `expires_at`, `cancelled_at`, `created_at`, `updated_at`) VALUES
(1, '01a21c42-a1dd-7dba-9bb3-e37ae0d60112', 'PAGASA', 'yellow', 'HEAVY RAIN', 'BABALA MAY PARATING MAGHANDA KAYO NG PANCIT BIHON', NULL, NULL, NULL, NULL, 'https://science.ph/articles/super-typhoon-yolanda-plows-through-visayas?from=category&category=research', '2026-12-01 18:58:31', '2026-12-02 00:58:31', '2026-12-01 19:11:56', '2026-12-01 18:58:31', '2026-12-01 19:11:56'),
(2, '01a21c42-a111-752f-8654-4819a05ac524', 'PAGASA', 'info', 'HEAVY RAIN', 'MALALANG ULAN MAGHANDA NG MGA SUMUSUNOD: \nPANCIT', NULL, NULL, NULL, NULL, NULL, '2026-12-01 19:36:16', '2026-12-02 01:36:16', '2026-12-01 19:46:16', '2026-12-01 19:36:16', '2026-12-01 19:46:16'),
(3, '01a21c42-a111-752f-8654-4819a05ac524', 'PAGASA', 'info', 'HEAVY RAIN', 'PAG BANTAY', NULL, NULL, NULL, NULL, NULL, '2026-12-01 19:46:35', '2026-12-02 01:46:35', NULL, '2026-12-01 19:46:35', '2026-12-01 19:46:35'),
(4, '01a21c42-a111-752f-8654-4819a05ac524', 'PAGASA', 'orange', 'HEAVY RAIN', 'PAALALA SA PARATING NA MALAKAS NA ULAN', NULL, NULL, NULL, NULL, 'https://www.pagasa.dost.gov.ph/', '2026-12-02 16:17:33', '2026-12-02 17:17:33', NULL, '2026-12-02 16:17:33', '2026-12-02 16:17:33'),
(5, '01a21c42-a111-752f-8654-4819a05ac524', 'PAGASA', 'orange', 'HEAVY RAIN', 'PAALALA: HEAVY RAIN', NULL, NULL, NULL, NULL, 'https://www.pagasa.dost.gov.ph/', '2026-12-02 19:17:49', '2026-12-02 20:17:49', NULL, '2026-12-02 19:17:49', '2026-12-02 19:17:49'),
(6, '01a21c42-a111-752f-8654-4819a05ac524', 'PAGASA', 'orange', 'HEAVY RAIN', 'Heavy rain is expected in Naga Cebu City.', 'NAGA CITY', NULL, NULL, NULL, 'https://www.pagasa.dost.gov.ph/', '2026-12-04 02:39:23', '2026-12-04 08:39:23', NULL, '2026-12-04 02:39:23', '2026-12-04 02:39:23'),
(7, '01a21c42-a111-752f-8654-4819a05ac524', 'PAGASA', 'info', 'HEAVY RAIN', 'facascee f', NULL, NULL, NULL, NULL, 'https://www.pagasa.dost.gov.ph/', '2026-12-06 17:13:24', '2026-12-06 23:13:24', '2026-12-06 22:15:40', '2026-12-06 17:13:24', '2026-12-06 22:15:40');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin_profiles`
--
ALTER TABLE `admin_profiles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `admin_profiles_user_id_unique` (`user_id`),
  ADD UNIQUE KEY `admin_profiles_email_unique` (`email`);

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `audit_logs_admin_id_foreign` (`admin_id`),
  ADD KEY `audit_logs_created_at_index` (`created_at`),
  ADD KEY `audit_logs_subject_type_subject_id_index` (`subject_type`,`subject_id`);

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `bookings_booking_reference_unique` (`booking_reference`),
  ADD KEY `bookings_passenger_id_foreign` (`passenger_id`),
  ADD KEY `bookings_booking_status_index` (`booking_status`),
  ADD KEY `bookings_booking_date_index` (`booking_date`),
  ADD KEY `bookings_created_at_index` (`created_at`),
  ADD KEY `bookings_status_requested_idx` (`booking_status`,`requested_at`),
  ADD KEY `bookings_rider_status_idx` (`rider_id`,`booking_status`),
  ADD KEY `bookings_service_type_index` (`service_type`);

--
-- Indexes for table `booking_ratings`
--
ALTER TABLE `booking_ratings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `booking_ratings_booking_id_rater_type_unique` (`booking_id`,`rater_type`),
  ADD KEY `booking_ratings_rated_rider_id_rater_type_index` (`rated_rider_id`,`rater_type`);

--
-- Indexes for table `booking_route_points`
--
ALTER TABLE `booking_route_points`
  ADD PRIMARY KEY (`id`),
  ADD KEY `booking_route_points_booking_id_id_index` (`booking_id`,`id`);

--
-- Indexes for table `booking_status_history`
--
ALTER TABLE `booking_status_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `booking_status_history_booking_id_id_index` (`booking_id`,`id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `complaints`
--
ALTER TABLE `complaints`
  ADD PRIMARY KEY (`id`),
  ADD KEY `complaints_booking_id_foreign` (`booking_id`),
  ADD KEY `complaints_assigned_to_foreign` (`assigned_to`),
  ADD KEY `complaints_reporter_type_reporter_id_index` (`reporter_type`,`reporter_id`),
  ADD KEY `complaints_complaint_status_index` (`complaint_status`),
  ADD KEY `complaints_created_at_index` (`created_at`),
  ADD KEY `complaints_report_type_index` (`report_type`);

--
-- Indexes for table `complaint_penalties`
--
ALTER TABLE `complaint_penalties`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `complaint_penalties_complaint_id_unique` (`complaint_id`),
  ADD KEY `complaint_penalties_subject_type_subject_id_expires_at_index` (`subject_type`,`subject_id`,`expires_at`),
  ADD KEY `complaint_penalties_suspension_ends_at_index` (`suspension_ends_at`);

--
-- Indexes for table `dispatch_settings`
--
ALTER TABLE `dispatch_settings`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `email_login_otps`
--
ALTER TABLE `email_login_otps`
  ADD PRIMARY KEY (`id`),
  ADD KEY `email_login_otps_email_created_at_index` (`email`,`created_at`),
  ADD KEY `email_login_otps_email_index` (`email`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  ADD KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `login_otps`
--
ALTER TABLE `login_otps`
  ADD PRIMARY KEY (`id`),
  ADD KEY `login_otps_phone_created_at_index` (`phone`,`created_at`),
  ADD KEY `login_otps_phone_index` (`phone`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `motorcycle_inspections`
--
ALTER TABLE `motorcycle_inspections`
  ADD PRIMARY KEY (`id`),
  ADD KEY `motorcycle_inspections_reinspection_of_id_foreign` (`reinspection_of_id`),
  ADD KEY `motorcycle_inspections_inspector_id_foreign` (`inspector_id`),
  ADD KEY `motorcycle_inspections_rider_id_id_index` (`rider_id`,`id`),
  ADD KEY `motorcycle_inspections_plate_number_index` (`plate_number`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_is_read_index` (`is_read`),
  ADD KEY `notifications_created_at_index` (`created_at`),
  ADD KEY `notifications_user_id_created_at_index` (`user_id`,`created_at`),
  ADD KEY `notifications_booking_id_event_index` (`booking_id`,`event`);

--
-- Indexes for table `passengers`
--
ALTER TABLE `passengers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `passengers_user_id_unique` (`user_id`),
  ADD UNIQUE KEY `passengers_email_unique` (`email`),
  ADD KEY `passengers_account_status_index` (`account_status`);

--
-- Indexes for table `passkeys`
--
ALTER TABLE `passkeys`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `passkeys_credential_id_unique` (`credential_id`),
  ADD KEY `passkeys_user_id_index` (`user_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `riders`
--
ALTER TABLE `riders`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `riders_email_unique` (`email`),
  ADD UNIQUE KEY `riders_license_number_unique` (`license_number`),
  ADD UNIQUE KEY `riders_motorcycle_plate_number_unique` (`motorcycle_plate_number`),
  ADD UNIQUE KEY `riders_user_id_unique` (`user_id`),
  ADD KEY `riders_reviewed_by_foreign` (`reviewed_by`),
  ADD KEY `riders_accredited_by_foreign` (`accredited_by`),
  ADD KEY `riders_revoked_by_foreign` (`revoked_by`),
  ADD KEY `riders_application_status_index` (`application_status`),
  ADD KEY `riders_account_status_index` (`account_status`),
  ADD KEY `riders_vehicle_type_index` (`vehicle_type`),
  ADD KEY `riders_document_verification_status_index` (`document_verification_status`),
  ADD KEY `riders_orientation_status_index` (`orientation_status`),
  ADD KEY `riders_inspection_status_index` (`inspection_status`),
  ADD KEY `riders_accreditation_status_index` (`accreditation_status`),
  ADD KEY `riders_created_at_index` (`created_at`);

--
-- Indexes for table `rider_accreditation_history`
--
ALTER TABLE `rider_accreditation_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `rider_accreditation_history_actor_id_foreign` (`actor_id`),
  ADD KEY `rider_accreditation_history_rider_id_id_index` (`rider_id`,`id`);

--
-- Indexes for table `rider_availability`
--
ALTER TABLE `rider_availability`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `rider_availability_rider_id_unique` (`rider_id`),
  ADD KEY `rider_availability_is_online_availability_status_index` (`is_online`,`availability_status`);

--
-- Indexes for table `rider_booking_offers`
--
ALTER TABLE `rider_booking_offers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `rider_booking_offers_booking_id_rider_id_unique` (`booking_id`,`rider_id`),
  ADD KEY `rider_booking_offers_rider_id_offer_status_expires_at_index` (`rider_id`,`offer_status`,`expires_at`),
  ADD KEY `rider_booking_offers_booking_id_offer_status_index` (`booking_id`,`offer_status`);

--
-- Indexes for table `rider_document_verifications`
--
ALTER TABLE `rider_document_verifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `rider_document_verifications_verified_by_foreign` (`verified_by`),
  ADD KEY `rider_document_verifications_rider_id_id_index` (`rider_id`,`id`);

--
-- Indexes for table `rider_locations`
--
ALTER TABLE `rider_locations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `rider_locations_rider_id_unique` (`rider_id`),
  ADD KEY `rider_locations_latitude_longitude_index` (`latitude`,`longitude`),
  ADD KEY `rider_locations_last_location_update_index` (`last_location_update`);

--
-- Indexes for table `rider_orientations`
--
ALTER TABLE `rider_orientations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `rider_orientations_facilitator_id_foreign` (`facilitator_id`),
  ADD KEY `rider_orientations_scheduled_by_foreign` (`scheduled_by`),
  ADD KEY `rider_orientations_completed_by_foreign` (`completed_by`),
  ADD KEY `rider_orientations_rider_id_id_index` (`rider_id`,`id`);

--
-- Indexes for table `rider_subscriptions`
--
ALTER TABLE `rider_subscriptions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `rider_subscriptions_trial_identity_unique` (`trial_identity`),
  ADD KEY `rider_subscriptions_subscription_plan_id_foreign` (`subscription_plan_id`),
  ADD KEY `rider_subscriptions_rider_id_status_expires_at_index` (`rider_id`,`status`,`expires_at`),
  ADD KEY `rider_subscriptions_status_expires_at_index` (`status`,`expires_at`),
  ADD KEY `rider_subscriptions_subscription_payment_id_index` (`subscription_payment_id`);

--
-- Indexes for table `road_reports`
--
ALTER TABLE `road_reports`
  ADD PRIMARY KEY (`id`),
  ADD KEY `road_reports_rider_id_foreign` (`rider_id`),
  ADD KEY `road_reports_verified_admin_id_foreign` (`verified_admin_id`),
  ADD KEY `road_reports_status_expires_at_index` (`status`,`expires_at`),
  ADD KEY `road_reports_latitude_longitude_index` (`latitude`,`longitude`);

--
-- Indexes for table `road_report_confirmations`
--
ALTER TABLE `road_report_confirmations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `road_report_confirmations_road_report_id_rider_id_unique` (`road_report_id`,`rider_id`),
  ADD KEY `road_report_confirmations_rider_id_foreign` (`rider_id`);

--
-- Indexes for table `safe_pickup_points`
--
ALTER TABLE `safe_pickup_points`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `sos_alerts`
--
ALTER TABLE `sos_alerts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sos_alerts_passenger_id_foreign` (`passenger_id`),
  ADD KEY `sos_alerts_rider_id_foreign` (`rider_id`),
  ADD KEY `sos_alerts_complaint_id_foreign` (`complaint_id`),
  ADD KEY `sos_alerts_trip_share_id_foreign` (`trip_share_id`),
  ADD KEY `sos_alerts_booking_id_status_index` (`booking_id`,`status`),
  ADD KEY `sos_alerts_created_at_index` (`created_at`);

--
-- Indexes for table `subscription_notice_log`
--
ALTER TABLE `subscription_notice_log`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `subscription_notice_log_rider_subscription_id_notice_unique` (`rider_subscription_id`,`notice`);

--
-- Indexes for table `subscription_payments`
--
ALTER TABLE `subscription_payments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `subscription_payments_provider_session_id_unique` (`provider_session_id`),
  ADD KEY `subscription_payments_rider_subscription_id_foreign` (`rider_subscription_id`),
  ADD KEY `subscription_payments_subscription_plan_id_foreign` (`subscription_plan_id`),
  ADD KEY `subscription_payments_verified_by_foreign` (`verified_by`),
  ADD KEY `subscription_payments_status_created_at_index` (`status`,`created_at`),
  ADD KEY `subscription_payments_rider_id_status_index` (`rider_id`,`status`),
  ADD KEY `subscription_payments_transaction_reference_index` (`transaction_reference`);

--
-- Indexes for table `subscription_plans`
--
ALTER TABLE `subscription_plans`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `teams`
--
ALTER TABLE `teams`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `teams_slug_unique` (`slug`);

--
-- Indexes for table `team_invitations`
--
ALTER TABLE `team_invitations`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `team_invitations_code_unique` (`code`),
  ADD KEY `team_invitations_team_id_foreign` (`team_id`),
  ADD KEY `team_invitations_invited_by_foreign` (`invited_by`);

--
-- Indexes for table `team_members`
--
ALTER TABLE `team_members`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `team_members_team_id_user_id_unique` (`team_id`,`user_id`),
  ADD KEY `team_members_user_id_foreign` (`user_id`);

--
-- Indexes for table `trip_messages`
--
ALTER TABLE `trip_messages`
  ADD PRIMARY KEY (`id`),
  ADD KEY `trip_messages_booking_id_id_index` (`booking_id`,`id`),
  ADD KEY `trip_messages_created_at_index` (`created_at`);

--
-- Indexes for table `trip_shares`
--
ALTER TABLE `trip_shares`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `trip_shares_token_unique` (`token`),
  ADD KEY `trip_shares_booking_id_revoked_at_index` (`booking_id`,`revoked_at`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_google_id_unique` (`google_id`),
  ADD UNIQUE KEY `users_phone_unique` (`phone`),
  ADD KEY `users_role_index` (`role`),
  ADD KEY `users_current_team_id_foreign` (`current_team_id`);

--
-- Indexes for table `weather_advisories`
--
ALTER TABLE `weather_advisories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `weather_advisories_admin_id_foreign` (`admin_id`),
  ADD KEY `weather_advisories_expires_at_cancelled_at_index` (`expires_at`,`cancelled_at`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `booking_ratings`
--
ALTER TABLE `booking_ratings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=29;

--
-- AUTO_INCREMENT for table `booking_route_points`
--
ALTER TABLE `booking_route_points`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=159;

--
-- AUTO_INCREMENT for table `booking_status_history`
--
ALTER TABLE `booking_status_history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=220;

--
-- AUTO_INCREMENT for table `email_login_otps`
--
ALTER TABLE `email_login_otps`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `login_otps`
--
ALTER TABLE `login_otps`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `motorcycle_inspections`
--
ALTER TABLE `motorcycle_inspections`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `passkeys`
--
ALTER TABLE `passkeys`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `rider_accreditation_history`
--
ALTER TABLE `rider_accreditation_history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=67;

--
-- AUTO_INCREMENT for table `rider_availability`
--
ALTER TABLE `rider_availability`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `rider_booking_offers`
--
ALTER TABLE `rider_booking_offers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT for table `rider_document_verifications`
--
ALTER TABLE `rider_document_verifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `rider_locations`
--
ALTER TABLE `rider_locations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `rider_orientations`
--
ALTER TABLE `rider_orientations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `rider_subscriptions`
--
ALTER TABLE `rider_subscriptions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `road_reports`
--
ALTER TABLE `road_reports`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `road_report_confirmations`
--
ALTER TABLE `road_report_confirmations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `safe_pickup_points`
--
ALTER TABLE `safe_pickup_points`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `sos_alerts`
--
ALTER TABLE `sos_alerts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `subscription_notice_log`
--
ALTER TABLE `subscription_notice_log`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=95;

--
-- AUTO_INCREMENT for table `subscription_payments`
--
ALTER TABLE `subscription_payments`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `subscription_plans`
--
ALTER TABLE `subscription_plans`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `teams`
--
ALTER TABLE `teams`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `team_invitations`
--
ALTER TABLE `team_invitations`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `team_members`
--
ALTER TABLE `team_members`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `trip_messages`
--
ALTER TABLE `trip_messages`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `trip_shares`
--
ALTER TABLE `trip_shares`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `weather_advisories`
--
ALTER TABLE `weather_advisories`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `admin_profiles`
--
ALTER TABLE `admin_profiles`
  ADD CONSTRAINT `admin_profiles_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD CONSTRAINT `audit_logs_admin_id_foreign` FOREIGN KEY (`admin_id`) REFERENCES `admin_profiles` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `bookings_passenger_id_foreign` FOREIGN KEY (`passenger_id`) REFERENCES `passengers` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `bookings_rider_id_foreign` FOREIGN KEY (`rider_id`) REFERENCES `riders` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `booking_ratings`
--
ALTER TABLE `booking_ratings`
  ADD CONSTRAINT `booking_ratings_booking_id_foreign` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `booking_ratings_rated_rider_id_foreign` FOREIGN KEY (`rated_rider_id`) REFERENCES `riders` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `booking_route_points`
--
ALTER TABLE `booking_route_points`
  ADD CONSTRAINT `booking_route_points_booking_id_foreign` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `booking_status_history`
--
ALTER TABLE `booking_status_history`
  ADD CONSTRAINT `booking_status_history_booking_id_foreign` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `complaints`
--
ALTER TABLE `complaints`
  ADD CONSTRAINT `complaints_assigned_to_foreign` FOREIGN KEY (`assigned_to`) REFERENCES `admin_profiles` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `complaints_booking_id_foreign` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `motorcycle_inspections`
--
ALTER TABLE `motorcycle_inspections`
  ADD CONSTRAINT `motorcycle_inspections_inspector_id_foreign` FOREIGN KEY (`inspector_id`) REFERENCES `admin_profiles` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `motorcycle_inspections_reinspection_of_id_foreign` FOREIGN KEY (`reinspection_of_id`) REFERENCES `motorcycle_inspections` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `motorcycle_inspections_rider_id_foreign` FOREIGN KEY (`rider_id`) REFERENCES `riders` (`id`);

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_booking_id_foreign` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `notifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `passengers`
--
ALTER TABLE `passengers`
  ADD CONSTRAINT `passengers_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `passkeys`
--
ALTER TABLE `passkeys`
  ADD CONSTRAINT `passkeys_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `riders`
--
ALTER TABLE `riders`
  ADD CONSTRAINT `riders_accredited_by_foreign` FOREIGN KEY (`accredited_by`) REFERENCES `admin_profiles` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `riders_reviewed_by_foreign` FOREIGN KEY (`reviewed_by`) REFERENCES `admin_profiles` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `riders_revoked_by_foreign` FOREIGN KEY (`revoked_by`) REFERENCES `admin_profiles` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `riders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `rider_accreditation_history`
--
ALTER TABLE `rider_accreditation_history`
  ADD CONSTRAINT `rider_accreditation_history_actor_id_foreign` FOREIGN KEY (`actor_id`) REFERENCES `admin_profiles` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `rider_accreditation_history_rider_id_foreign` FOREIGN KEY (`rider_id`) REFERENCES `riders` (`id`);

--
-- Constraints for table `rider_availability`
--
ALTER TABLE `rider_availability`
  ADD CONSTRAINT `rider_availability_rider_id_foreign` FOREIGN KEY (`rider_id`) REFERENCES `riders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `rider_booking_offers`
--
ALTER TABLE `rider_booking_offers`
  ADD CONSTRAINT `rider_booking_offers_booking_id_foreign` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `rider_booking_offers_rider_id_foreign` FOREIGN KEY (`rider_id`) REFERENCES `riders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `rider_document_verifications`
--
ALTER TABLE `rider_document_verifications`
  ADD CONSTRAINT `rider_document_verifications_rider_id_foreign` FOREIGN KEY (`rider_id`) REFERENCES `riders` (`id`),
  ADD CONSTRAINT `rider_document_verifications_verified_by_foreign` FOREIGN KEY (`verified_by`) REFERENCES `admin_profiles` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `rider_locations`
--
ALTER TABLE `rider_locations`
  ADD CONSTRAINT `rider_locations_rider_id_foreign` FOREIGN KEY (`rider_id`) REFERENCES `riders` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `rider_orientations`
--
ALTER TABLE `rider_orientations`
  ADD CONSTRAINT `rider_orientations_completed_by_foreign` FOREIGN KEY (`completed_by`) REFERENCES `admin_profiles` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `rider_orientations_facilitator_id_foreign` FOREIGN KEY (`facilitator_id`) REFERENCES `admin_profiles` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `rider_orientations_rider_id_foreign` FOREIGN KEY (`rider_id`) REFERENCES `riders` (`id`),
  ADD CONSTRAINT `rider_orientations_scheduled_by_foreign` FOREIGN KEY (`scheduled_by`) REFERENCES `admin_profiles` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `rider_subscriptions`
--
ALTER TABLE `rider_subscriptions`
  ADD CONSTRAINT `rider_subscriptions_rider_id_foreign` FOREIGN KEY (`rider_id`) REFERENCES `riders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `rider_subscriptions_subscription_plan_id_foreign` FOREIGN KEY (`subscription_plan_id`) REFERENCES `subscription_plans` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `road_reports`
--
ALTER TABLE `road_reports`
  ADD CONSTRAINT `road_reports_rider_id_foreign` FOREIGN KEY (`rider_id`) REFERENCES `riders` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `road_reports_verified_admin_id_foreign` FOREIGN KEY (`verified_admin_id`) REFERENCES `admin_profiles` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `road_report_confirmations`
--
ALTER TABLE `road_report_confirmations`
  ADD CONSTRAINT `road_report_confirmations_rider_id_foreign` FOREIGN KEY (`rider_id`) REFERENCES `riders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `road_report_confirmations_road_report_id_foreign` FOREIGN KEY (`road_report_id`) REFERENCES `road_reports` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `sos_alerts`
--
ALTER TABLE `sos_alerts`
  ADD CONSTRAINT `sos_alerts_booking_id_foreign` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sos_alerts_complaint_id_foreign` FOREIGN KEY (`complaint_id`) REFERENCES `complaints` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `sos_alerts_passenger_id_foreign` FOREIGN KEY (`passenger_id`) REFERENCES `passengers` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `sos_alerts_rider_id_foreign` FOREIGN KEY (`rider_id`) REFERENCES `riders` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `sos_alerts_trip_share_id_foreign` FOREIGN KEY (`trip_share_id`) REFERENCES `trip_shares` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `subscription_notice_log`
--
ALTER TABLE `subscription_notice_log`
  ADD CONSTRAINT `subscription_notice_log_rider_subscription_id_foreign` FOREIGN KEY (`rider_subscription_id`) REFERENCES `rider_subscriptions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `subscription_payments`
--
ALTER TABLE `subscription_payments`
  ADD CONSTRAINT `subscription_payments_rider_id_foreign` FOREIGN KEY (`rider_id`) REFERENCES `riders` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `subscription_payments_rider_subscription_id_foreign` FOREIGN KEY (`rider_subscription_id`) REFERENCES `rider_subscriptions` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `subscription_payments_subscription_plan_id_foreign` FOREIGN KEY (`subscription_plan_id`) REFERENCES `subscription_plans` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `subscription_payments_verified_by_foreign` FOREIGN KEY (`verified_by`) REFERENCES `admin_profiles` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `team_invitations`
--
ALTER TABLE `team_invitations`
  ADD CONSTRAINT `team_invitations_invited_by_foreign` FOREIGN KEY (`invited_by`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `team_invitations_team_id_foreign` FOREIGN KEY (`team_id`) REFERENCES `teams` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `team_members`
--
ALTER TABLE `team_members`
  ADD CONSTRAINT `team_members_team_id_foreign` FOREIGN KEY (`team_id`) REFERENCES `teams` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `team_members_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `trip_messages`
--
ALTER TABLE `trip_messages`
  ADD CONSTRAINT `trip_messages_booking_id_foreign` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `trip_shares`
--
ALTER TABLE `trip_shares`
  ADD CONSTRAINT `trip_shares_booking_id_foreign` FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_current_team_id_foreign` FOREIGN KEY (`current_team_id`) REFERENCES `teams` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `weather_advisories`
--
ALTER TABLE `weather_advisories`
  ADD CONSTRAINT `weather_advisories_admin_id_foreign` FOREIGN KEY (`admin_id`) REFERENCES `admin_profiles` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
