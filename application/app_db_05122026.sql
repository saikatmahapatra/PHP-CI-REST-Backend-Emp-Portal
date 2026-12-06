-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: localhost
-- Generation Time: Dec 05, 2026 at 05:03 PM
-- Server version: 10.4.21-MariaDB
-- PHP Version: 7.3.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `app_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `master_data`
--

CREATE TABLE `master_data` (
  `id` bigint(20) NOT NULL,
  `master_type` enum('city','state','country','employment_type','leave_type','family_relationship','asset_type','company','department','designation','degree','institute','qualification','specialization','cms_type','event_type','security_question','site_config','workspace_solution','work_location','work_zone','bank','leave_reason') NOT NULL,
  `master_sub_type` varchar(32) DEFAULT NULL,
  `master_key` varchar(64) DEFAULT NULL,
  `master_value` varchar(100) DEFAULT NULL,
  `master_code` varchar(12) DEFAULT NULL,
  `master_created_by` bigint(20) DEFAULT NULL,
  `master_created_on` datetime DEFAULT current_timestamp(),
  `master_updated_by` bigint(20) DEFAULT NULL,
  `master_updated_on` datetime DEFAULT NULL,
  `master_status` enum('Y','N') DEFAULT 'Y'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `master_data`
--

INSERT INTO `master_data` (`id`, `master_type`, `master_sub_type`, `master_key`, `master_value`, `master_code`, `master_created_by`, `master_created_on`, `master_updated_by`, `master_updated_on`, `master_status`) VALUES
(1, 'department', NULL, NULL, 'Coal', NULL, NULL, NULL, NULL, NULL, 'Y'),
(2, 'department', NULL, NULL, 'Non Coal', NULL, NULL, NULL, NULL, NULL, 'Y'),
(3, 'department', NULL, NULL, 'Minor Minerals', NULL, NULL, NULL, NULL, NULL, 'Y'),
(4, 'department', NULL, NULL, 'GIS', NULL, NULL, NULL, NULL, NULL, 'Y'),
(5, 'department', NULL, NULL, 'Survey', NULL, NULL, NULL, NULL, NULL, 'Y'),
(6, 'department', NULL, NULL, 'HR & Admin', NULL, NULL, NULL, NULL, NULL, 'Y'),
(7, 'department', NULL, NULL, 'Accounts', NULL, NULL, NULL, NULL, NULL, 'Y'),
(8, 'department', NULL, NULL, 'General Business', NULL, NULL, NULL, NULL, NULL, 'Y'),
(9, 'department', NULL, NULL, 'Mine Plan', NULL, NULL, NULL, NULL, NULL, 'Y'),
(10, 'department', NULL, NULL, 'Geological Exploration', NULL, NULL, NULL, NULL, NULL, 'Y'),
(11, 'department', NULL, NULL, 'Geophysics', NULL, NULL, NULL, NULL, NULL, 'Y'),
(12, 'department', NULL, NULL, 'Administration', NULL, NULL, NULL, NULL, NULL, 'Y'),
(13, 'department', NULL, NULL, 'Business Development', NULL, NULL, NULL, NULL, NULL, 'Y'),
(16, 'workspace_solution', NULL, NULL, 'Remote', 'R', NULL, '2023-05-17 13:49:44', NULL, NULL, 'Y'),
(18, 'workspace_solution', NULL, NULL, 'Hybrid', 'H', NULL, '2023-05-17 13:52:53', NULL, NULL, 'Y'),
(19, 'workspace_solution', NULL, NULL, 'Office', 'O', NULL, '2023-05-17 13:53:08', NULL, NULL, 'Y'),
(20, 'work_location', NULL, NULL, 'Kolkata', 'IN-WB-KOL', NULL, '2023-05-17 17:26:44', NULL, NULL, 'Y'),
(21, 'degree', NULL, NULL, 'Bachelor of Commerce (B.Com)', NULL, NULL, '2023-05-17 18:09:03', NULL, NULL, 'Y'),
(22, 'degree', NULL, NULL, 'Bachelor of Engineering / Technology (B.E/B.Tech)', NULL, NULL, '2023-05-17 18:09:03', NULL, NULL, 'Y'),
(23, 'degree', NULL, NULL, 'Bachelor of Computer Applications (BCA)', NULL, NULL, '2023-05-17 18:09:03', NULL, NULL, 'Y'),
(24, 'degree', NULL, NULL, 'Bachelor in Sports Management (BSM)', NULL, NULL, '2023-05-17 18:09:03', NULL, NULL, 'Y'),
(25, 'degree', NULL, NULL, 'Bachelor of Hotel Management (BHM)', NULL, NULL, '2023-05-17 18:09:03', NULL, NULL, 'Y'),
(26, 'degree', NULL, NULL, 'Bachelor of Arts (B.A.)', NULL, NULL, '2023-05-17 18:09:03', NULL, NULL, 'Y'),
(27, 'degree', NULL, NULL, 'Bachelor of Education (B.Ed.)', NULL, NULL, '2023-05-17 18:09:03', NULL, NULL, 'Y'),
(28, 'degree', NULL, NULL, 'Master of Engineering/Technology (ME/M.Tech)', NULL, NULL, '2023-05-17 18:09:03', NULL, NULL, 'Y'),
(29, 'degree', NULL, NULL, 'Bachelor of Science (B.Sc.)', NULL, NULL, '2023-05-17 18:09:03', NULL, NULL, 'Y'),
(30, 'degree', NULL, NULL, 'Master of Commerce (M.Com)', NULL, NULL, '2023-05-17 18:09:03', NULL, NULL, 'Y'),
(31, 'degree', NULL, NULL, 'Master of Arts (M.A.)', NULL, NULL, '2023-05-17 18:09:03', NULL, NULL, 'Y'),
(32, 'degree', NULL, NULL, 'Master of Science (M.Sc.)', NULL, NULL, '2023-05-17 18:09:03', NULL, NULL, 'Y'),
(33, 'degree', NULL, NULL, 'Madhyamik/10th', NULL, NULL, '2023-05-17 18:09:03', NULL, NULL, 'Y'),
(34, 'degree', NULL, NULL, 'Higher Secondary/12th', NULL, NULL, '2023-05-17 18:09:03', NULL, NULL, 'Y'),
(36, 'degree', NULL, NULL, 'Master Of Business Administration (M.B.A)', NULL, NULL, '2023-05-17 18:09:03', NULL, NULL, 'Y'),
(37, 'degree', NULL, NULL, 'Master of Computer Application (MCA)', NULL, NULL, '2023-05-17 18:09:03', NULL, NULL, 'Y'),
(38, 'degree', NULL, NULL, 'Master of Pharmacy (M.Pharma)', NULL, NULL, '2023-05-17 18:09:03', NULL, NULL, 'Y'),
(41, 'degree', NULL, NULL, 'Master of Science And Technology', NULL, NULL, '2023-05-17 18:09:03', NULL, NULL, 'Y'),
(52, 'institute', NULL, NULL, 'Adamas University', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(53, 'institute', NULL, NULL, 'Aliah University', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(54, 'institute', NULL, NULL, 'Amity University', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(56, 'institute', NULL, NULL, 'Bengal Engineering & Science University', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(58, 'institute', NULL, NULL, 'Brainware University', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(59, 'institute', NULL, NULL, 'University of Calcutta', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(60, 'institute', NULL, NULL, 'University of Burdwan', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(64, 'institute', NULL, NULL, 'Jadavpur University', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(65, 'institute', NULL, NULL, 'University of Kalyani', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(66, 'institute', NULL, NULL, 'Maulana Abul Kalam Azad University of Technology (WBUT)', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(68, 'institute', NULL, NULL, 'Presidency University', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(69, 'institute', NULL, NULL, 'Rabindra Bharati University', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(71, 'institute', NULL, NULL, 'Techno India University', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(72, 'institute', NULL, NULL, 'University of Engineering & Management (UEM), Kolkata', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(73, 'institute', NULL, NULL, 'Vidyasagar University', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(74, 'institute', NULL, NULL, 'West Bengal State University', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(75, 'institute', NULL, NULL, 'St. Xavier\'s University, Kolkata', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(76, 'institute', NULL, NULL, 'Symbiosis International University', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(77, 'institute', NULL, NULL, 'CBSE Board', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(78, 'institute', NULL, NULL, 'ICSE Board', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(79, 'institute', NULL, NULL, 'WBBSE (Madhyamik)', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(80, 'institute', NULL, NULL, 'WBCHSE (Higher Secondary)', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(82, 'institute', NULL, NULL, 'NCVTE', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(83, 'institute', NULL, NULL, 'Utkal University Bhubneshwar', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(85, 'institute', NULL, NULL, 'Symbiosis Internation University', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(86, 'institute', NULL, NULL, 'Indian School Of Mines', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(87, 'institute', NULL, NULL, 'IIT ISM Dhanbad', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(88, 'institute', NULL, NULL, 'Central University Of Karnataka', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(89, 'institute', NULL, NULL, 'Asutosh College Affiliated To University Of Calcutta', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(90, 'institute', NULL, NULL, 'National Institute Of Business Management', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(91, 'institute', NULL, NULL, 'Burdwan University', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(92, 'institute', NULL, NULL, 'Banaras Hindu University', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(93, 'institute', NULL, NULL, 'IIT Kharagpur', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(96, 'institute', NULL, NULL, 'Fergusson College Pune University', NULL, NULL, '2023-05-17 18:10:06', NULL, NULL, 'Y'),
(115, 'qualification', NULL, NULL, '10th', NULL, NULL, '2023-05-17 18:13:04', NULL, NULL, 'Y'),
(116, 'qualification', NULL, NULL, '12th', NULL, NULL, '2023-05-17 18:13:04', NULL, NULL, 'Y'),
(117, 'qualification', NULL, NULL, 'Diploma', NULL, NULL, '2023-05-17 18:13:04', NULL, NULL, 'Y'),
(118, 'qualification', NULL, NULL, 'Graduation', NULL, NULL, '2023-05-17 18:13:04', NULL, NULL, 'Y'),
(119, 'qualification', NULL, NULL, 'Post Graduation', NULL, NULL, '2023-05-17 18:13:04', NULL, NULL, 'Y'),
(120, 'qualification', NULL, NULL, 'Doctorate', NULL, NULL, '2023-05-17 18:13:04', NULL, NULL, 'Y'),
(128, 'specialization', NULL, NULL, 'Civil Engineering', NULL, NULL, '2023-05-17 18:13:31', NULL, NULL, 'Y'),
(129, 'specialization', NULL, NULL, 'IT/Computer Science', NULL, NULL, '2023-05-17 18:13:31', NULL, NULL, 'Y'),
(130, 'specialization', NULL, NULL, 'Electrical Engineering', NULL, NULL, '2023-05-17 18:13:31', NULL, NULL, 'Y'),
(144, 'specialization', NULL, NULL, 'Marketing', NULL, NULL, '2023-05-17 18:13:31', NULL, NULL, 'Y'),
(145, 'specialization', NULL, NULL, 'Human Resources', NULL, NULL, '2023-05-17 18:13:31', NULL, NULL, 'Y'),
(149, 'specialization', NULL, NULL, 'Operations Management', NULL, NULL, '2023-05-17 18:13:31', NULL, NULL, 'Y'),
(152, 'specialization', NULL, NULL, 'Mining Engineering', NULL, NULL, '2023-05-17 18:13:31', NULL, NULL, 'Y'),
(153, 'specialization', NULL, NULL, 'Arts', NULL, NULL, '2023-05-17 18:13:31', NULL, NULL, 'Y'),
(154, 'specialization', NULL, NULL, 'Science', NULL, NULL, '2023-05-17 18:13:31', NULL, NULL, 'Y'),
(155, 'specialization', NULL, NULL, 'Commerce', NULL, NULL, '2023-05-17 18:13:31', NULL, NULL, 'Y'),
(156, 'specialization', NULL, NULL, 'General Subjects', NULL, NULL, '2023-05-17 18:13:31', NULL, NULL, 'Y'),
(160, 'specialization', NULL, NULL, '10th Standard Subjects', NULL, NULL, '2023-05-17 18:13:31', NULL, NULL, 'Y'),
(161, 'specialization', NULL, NULL, 'Not Applicable', NULL, NULL, '2023-05-17 18:13:31', NULL, NULL, 'Y'),
(162, 'specialization', NULL, NULL, 'Geology and Geophysics', NULL, NULL, '2023-05-17 18:13:31', NULL, NULL, 'Y'),
(163, 'specialization', NULL, NULL, 'Geology', NULL, NULL, '2023-05-17 18:13:31', NULL, NULL, 'Y'),
(164, 'specialization', NULL, NULL, 'Geophysics', NULL, NULL, '2023-05-17 18:13:31', NULL, NULL, 'Y'),
(165, 'specialization', NULL, NULL, 'Geography', NULL, NULL, '2023-05-17 18:13:31', NULL, NULL, 'Y'),
(169, 'specialization', NULL, NULL, 'Hydro Geology', NULL, NULL, '2023-05-17 18:13:31', NULL, NULL, 'Y'),
(170, 'specialization', NULL, NULL, 'Survey', NULL, NULL, '2023-05-17 18:13:31', NULL, NULL, 'Y'),
(171, 'specialization', NULL, NULL, 'Chemistry', NULL, NULL, '2023-05-17 18:13:31', NULL, NULL, 'Y'),
(172, 'specialization', NULL, NULL, 'Draughtsman Civil', NULL, NULL, '2023-05-17 18:13:31', NULL, NULL, 'Y'),
(173, 'specialization', NULL, NULL, 'Applied Geology', NULL, NULL, '2023-05-17 18:13:31', NULL, NULL, 'Y'),
(174, 'specialization', NULL, NULL, 'GIS Geoinformatics GIS', NULL, NULL, '2023-05-17 18:13:31', NULL, NULL, 'Y'),
(175, 'specialization', NULL, NULL, 'Environment', NULL, NULL, '2023-05-17 18:13:31', NULL, NULL, 'Y'),
(185, 'designation', NULL, NULL, 'CEO', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(186, 'designation', NULL, NULL, 'CTO', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(187, 'designation', NULL, NULL, 'CFO', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(188, 'designation', NULL, NULL, 'Accountant', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(189, 'designation', NULL, NULL, 'Advisor', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(190, 'designation', NULL, NULL, 'Assistant Surveyor', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(191, 'designation', NULL, NULL, 'Geologist', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(192, 'designation', NULL, NULL, 'Geomatic', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(193, 'designation', NULL, NULL, 'HR Executive', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(194, 'designation', NULL, NULL, 'Trainee HR Executive', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(195, 'designation', NULL, NULL, 'Office Coordinator', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(196, 'designation', NULL, NULL, 'Secretariate', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(197, 'designation', NULL, NULL, 'Sr. Consultant Geophysics', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(198, 'designation', NULL, NULL, 'Sr. Geologist', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(199, 'designation', NULL, NULL, 'Surveyor', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(200, 'designation', NULL, NULL, 'Trainee Surveyor', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(201, 'designation', NULL, NULL, 'Trainee Geologist', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(202, 'designation', NULL, NULL, 'VP - Operation', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(203, 'designation', NULL, NULL, 'VP - Technical', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(204, 'designation', NULL, NULL, 'Sr. Accountant', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(205, 'designation', NULL, NULL, 'Survey Tainee', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(206, 'designation', NULL, NULL, 'Sales Executive', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(207, 'designation', NULL, NULL, 'Sr. Surveyor', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(208, 'designation', NULL, NULL, 'Data Analyst', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(209, 'designation', NULL, NULL, 'Executive', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(210, 'designation', NULL, NULL, 'BD Executive', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(211, 'designation', NULL, NULL, 'HOD of HR & Admin', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(212, 'designation', NULL, NULL, 'HOD of Coal', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(213, 'designation', NULL, NULL, 'HOD of Non Coal', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(214, 'designation', NULL, NULL, 'HOD of Geophysics', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(215, 'designation', NULL, NULL, 'HOD of Minor Minerals', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(216, 'designation', NULL, NULL, 'HOD of GIS', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(217, 'designation', NULL, NULL, 'HOD of Survey', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(218, 'designation', NULL, NULL, 'HOD of Finance', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(219, 'designation', NULL, NULL, 'Trainee', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(220, 'designation', NULL, NULL, 'SEISMIC OBSERVER', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(221, 'designation', NULL, NULL, 'Associate Manager', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(224, 'designation', NULL, NULL, 'HOD of GeoTech & HydroGeo', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(225, 'designation', NULL, NULL, 'GIS Executive', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(226, 'designation', NULL, NULL, 'Associate', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(227, 'designation', NULL, NULL, 'GIS Trainee', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(228, 'designation', NULL, NULL, 'Assistant Manager', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(229, 'designation', NULL, NULL, 'Mining Engineer', NULL, NULL, '2023-05-17 18:20:35', NULL, NULL, 'Y'),
(248, 'employment_type', NULL, NULL, 'Employee Full Time', 'AE001', NULL, '2023-05-17 18:21:36', NULL, NULL, 'Y'),
(249, 'employment_type', NULL, NULL, 'Employee Part Time', 'AE002', NULL, '2023-05-17 18:21:36', NULL, NULL, 'Y'),
(250, 'employment_type', NULL, NULL, 'Contractual', 'BE001', NULL, '2023-05-17 18:21:36', NULL, NULL, 'Y'),
(251, 'employment_type', NULL, NULL, 'Non Employee', 'AE003', NULL, '2023-05-17 18:21:36', NULL, NULL, 'Y'),
(252, 'employment_type', NULL, NULL, 'Probationary', 'AE004', NULL, '2023-05-17 18:21:36', NULL, NULL, 'Y'),
(255, 'family_relationship', NULL, NULL, 'Aunt', NULL, NULL, '2023-05-17 18:22:30', NULL, NULL, 'Y'),
(256, 'family_relationship', NULL, NULL, 'Brother', NULL, NULL, '2023-05-17 18:22:30', NULL, NULL, 'Y'),
(257, 'family_relationship', NULL, NULL, 'Child', NULL, NULL, '2023-05-17 18:22:30', NULL, NULL, 'Y'),
(258, 'family_relationship', NULL, NULL, 'Deceased son\'s daughter', NULL, NULL, '2023-05-17 18:22:30', NULL, NULL, 'Y'),
(259, 'family_relationship', NULL, NULL, 'Deceased son\'s son', NULL, NULL, '2023-05-17 18:22:30', NULL, NULL, 'Y'),
(260, 'family_relationship', NULL, NULL, 'Deceased son\'s widow', NULL, NULL, '2023-05-17 18:22:30', NULL, NULL, 'Y'),
(261, 'family_relationship', NULL, NULL, 'Domestic Partner', NULL, NULL, '2023-05-17 18:22:30', NULL, NULL, 'Y'),
(262, 'family_relationship', NULL, NULL, 'Ex-Spouse', NULL, NULL, '2023-05-17 18:22:30', NULL, NULL, 'Y'),
(263, 'family_relationship', NULL, NULL, 'Father', NULL, NULL, '2023-05-17 18:22:30', NULL, NULL, 'Y'),
(264, 'family_relationship', NULL, NULL, 'Father-In-Law', NULL, NULL, '2023-05-17 18:22:30', NULL, NULL, 'Y'),
(265, 'family_relationship', NULL, NULL, 'Grand Child', NULL, NULL, '2023-05-17 18:22:30', NULL, NULL, 'Y'),
(266, 'family_relationship', NULL, NULL, 'Grand Father', NULL, NULL, '2023-05-17 18:22:30', NULL, NULL, 'Y'),
(267, 'family_relationship', NULL, NULL, 'Grand Mother', NULL, NULL, '2023-05-17 18:22:30', NULL, NULL, 'Y'),
(268, 'family_relationship', NULL, NULL, 'Mother', NULL, NULL, '2023-05-17 18:22:30', NULL, NULL, 'Y'),
(269, 'family_relationship', NULL, NULL, 'Mother-In-Law	', NULL, NULL, '2023-05-17 18:22:30', NULL, NULL, 'Y'),
(270, 'family_relationship', NULL, NULL, 'Nephew', NULL, NULL, '2023-05-17 18:22:30', NULL, NULL, 'Y'),
(271, 'family_relationship', NULL, NULL, 'Niece', NULL, NULL, '2023-05-17 18:22:30', NULL, NULL, 'Y'),
(272, 'family_relationship', NULL, NULL, 'Others', NULL, NULL, '2023-05-17 18:22:30', NULL, NULL, 'Y'),
(273, 'family_relationship', NULL, NULL, 'Sister', NULL, NULL, '2023-05-17 18:22:30', NULL, NULL, 'Y'),
(274, 'family_relationship', NULL, NULL, 'Uncle', NULL, NULL, '2023-05-17 18:22:30', NULL, NULL, 'Y'),
(275, 'family_relationship', NULL, NULL, 'Spouse', NULL, NULL, '2023-05-17 18:22:30', NULL, NULL, 'Y'),
(281, 'state', NULL, NULL, 'Andhra Pradesh', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(282, 'state', NULL, NULL, 'Arunachal Pradesh', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(283, 'state', NULL, NULL, 'Assam', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(284, 'state', NULL, NULL, 'Bihar', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(285, 'state', NULL, NULL, 'Chhattisgarh', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(286, 'state', NULL, NULL, 'Goa', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(287, 'state', NULL, NULL, 'Gujarat', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(288, 'state', NULL, NULL, 'Haryana', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(289, 'state', NULL, NULL, 'Himachal Pradesh', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(290, 'state', NULL, NULL, 'Jammu and Kashmir', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(291, 'state', NULL, NULL, 'Jharkhand', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(292, 'state', NULL, NULL, 'Karnataka', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(293, 'state', NULL, NULL, 'Kerala', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(294, 'state', NULL, NULL, 'Madya Pradesh', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(295, 'state', NULL, NULL, 'Maharashtra', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(296, 'state', NULL, NULL, 'Manipur', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(297, 'state', NULL, NULL, 'Meghalaya', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(298, 'state', NULL, NULL, 'Mizoram', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(299, 'state', NULL, NULL, 'Nagaland', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(300, 'state', NULL, NULL, 'Orissa', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(301, 'state', NULL, NULL, 'Punjab', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(302, 'state', NULL, NULL, 'Rajasthan', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(303, 'state', NULL, NULL, 'Sikkim', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(304, 'state', NULL, NULL, 'Tamil Nadu', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(305, 'state', NULL, NULL, 'Tripura', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(306, 'state', NULL, NULL, 'Uttaranchal', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(307, 'state', NULL, NULL, 'Uttar Pradesh', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(308, 'state', NULL, NULL, 'West Bengal', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(309, 'state', NULL, NULL, 'Andaman and Nicobar Islands', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(310, 'state', NULL, NULL, 'Chandigarh', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(311, 'state', NULL, NULL, 'Dadar and Nagar Haveli', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(312, 'state', NULL, NULL, 'Daman and Diu', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(313, 'state', NULL, NULL, 'Delhi', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(314, 'state', NULL, NULL, 'Lakshadeep', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(315, 'state', NULL, NULL, 'Pondicherry', NULL, NULL, '2023-05-19 12:57:13', NULL, NULL, 'Y'),
(344, 'bank', NULL, NULL, 'Allahabad Bank', NULL, NULL, '2023-05-19 13:13:11', NULL, NULL, 'Y'),
(346, 'bank', NULL, NULL, 'Axis Bank', NULL, NULL, '2023-05-19 13:13:11', NULL, NULL, 'Y'),
(347, 'bank', NULL, NULL, 'Bank of Baroda', NULL, NULL, '2023-05-19 13:13:11', NULL, NULL, 'Y'),
(348, 'bank', NULL, NULL, 'HDFC Bank', NULL, NULL, '2023-05-19 13:13:11', NULL, NULL, 'Y'),
(349, 'bank', NULL, NULL, 'ICICI Bank', NULL, NULL, '2023-05-19 13:13:11', NULL, NULL, 'Y'),
(350, 'bank', NULL, NULL, 'State Bank of India', NULL, NULL, '2023-05-19 13:13:11', NULL, NULL, 'Y'),
(351, 'bank', NULL, NULL, 'IDBI Bank', NULL, NULL, '2023-05-19 13:13:11', NULL, NULL, 'Y'),
(353, 'bank', NULL, NULL, 'Union Bank of India', NULL, NULL, '2023-05-19 13:13:11', NULL, NULL, 'Y'),
(354, 'bank', NULL, NULL, 'Punjab National Bank', NULL, NULL, '2023-05-19 13:13:11', NULL, NULL, 'Y'),
(355, 'bank', NULL, NULL, 'Vijaya Bank', NULL, NULL, '2023-05-19 13:13:11', NULL, NULL, 'Y'),
(356, 'bank', NULL, NULL, 'Yes Bank Ltd', NULL, NULL, '2023-05-19 13:13:11', NULL, NULL, 'Y'),
(357, 'bank', NULL, NULL, 'Citi Bank', NULL, NULL, '2023-05-19 13:13:11', NULL, NULL, 'Y'),
(358, 'bank', NULL, NULL, 'Punjab & Sind Bank', NULL, NULL, '2023-05-19 13:13:11', NULL, NULL, 'Y'),
(359, 'bank', NULL, NULL, 'South Indian Bank', NULL, NULL, '2023-05-19 13:13:11', NULL, NULL, 'Y'),
(360, 'bank', NULL, NULL, 'Indian Bank', NULL, NULL, '2023-05-19 13:13:11', NULL, NULL, 'Y'),
(361, 'bank', NULL, NULL, 'Indian Overseas Bank', NULL, NULL, '2023-05-19 13:13:11', NULL, NULL, 'Y'),
(362, 'bank', NULL, NULL, 'IndusInd Bank', NULL, NULL, '2023-05-19 13:13:11', NULL, NULL, 'Y'),
(365, 'bank', NULL, NULL, 'Karnataka Bank Ltd', NULL, NULL, '2023-05-19 13:13:11', NULL, NULL, 'Y'),
(367, 'bank', NULL, NULL, 'Oriental Bank of Commerce', NULL, NULL, '2023-05-19 13:13:11', NULL, NULL, 'Y'),
(368, 'bank', NULL, NULL, 'State Bank (Group)', NULL, NULL, '2023-05-19 13:13:11', NULL, NULL, 'Y'),
(407, 'bank', NULL, NULL, 'Canara Bank', NULL, NULL, '2023-05-19 13:30:25', NULL, '2023-05-19 09:59:58', 'Y'),
(408, 'bank', NULL, NULL, 'Bandhan Bank', NULL, NULL, '2023-05-19 13:30:25', NULL, '2023-05-19 09:59:58', 'Y'),
(409, 'company', NULL, NULL, 'SS SURVEY', NULL, NULL, '2023-05-19 04:47:05', NULL, NULL, 'Y'),
(410, 'company', NULL, NULL, 'MP CONSULTENT', NULL, NULL, '2023-05-19 04:47:05', NULL, NULL, 'Y'),
(411, 'company', NULL, NULL, 'Kiriburu Iron Ore Mine, RMD, SAIL', NULL, NULL, '2023-05-19 04:47:05', NULL, NULL, 'Y'),
(412, 'company', NULL, NULL, 'Navbharat Fuse Co. Ltd. Raipur', NULL, NULL, '2023-05-19 04:47:05', NULL, NULL, 'Y'),
(413, 'company', NULL, NULL, 'Special Blast Pvt. Ltd. Raipur', NULL, NULL, '2023-05-19 04:47:05', NULL, NULL, 'Y'),
(414, 'company', NULL, NULL, 'Misrilall Mines Pvt. Ltd., Chaibasa', NULL, NULL, '2023-05-19 04:47:05', NULL, NULL, 'Y'),
(415, 'company', NULL, NULL, 'Thakurani Iron Ore Mines of M/S P.K. Jain Chaibasa', NULL, NULL, '2023-05-19 04:47:05', NULL, NULL, 'Y'),
(416, 'company', NULL, NULL, 'IIC TECHNOLOGIES LTD.', NULL, NULL, '2023-05-19 04:47:05', NULL, NULL, 'Y'),
(417, 'company', NULL, NULL, 'SGS PVT LTD', NULL, NULL, '2023-05-19 04:47:05', NULL, NULL, 'Y'),
(418, 'company', NULL, NULL, 'HIND GEO PVT LTD', NULL, NULL, '2023-05-19 04:47:05', NULL, NULL, 'Y'),
(419, 'company', NULL, NULL, 'Geovale Services', NULL, NULL, '2023-05-19 04:47:05', NULL, NULL, 'Y'),
(420, 'company', NULL, NULL, 'COSMOGRAPHY PVT LTD.', NULL, NULL, '2023-05-19 04:47:05', NULL, NULL, 'Y'),
(421, 'company', NULL, NULL, 'ACE SURVEY', NULL, NULL, '2023-05-19 04:47:05', NULL, NULL, 'Y'),
(422, 'company', NULL, NULL, 'Essel Mining & Industries Ltd (Aditya Birla Group)', NULL, NULL, '2023-05-19 04:47:05', NULL, NULL, 'Y'),
(423, 'company', NULL, NULL, 'SESA GOA LTD (VEDANTA GROUP)', NULL, NULL, '2023-05-19 04:47:05', NULL, NULL, 'Y'),
(425, 'company', NULL, NULL, 'Hindalco Industries Ltd (Aditya Birla Group)', NULL, NULL, '2023-05-19 04:47:05', NULL, NULL, 'Y'),
(426, 'company', NULL, NULL, 'Hard Castle GIS Solution Pvt Ltd', NULL, NULL, '2023-05-19 04:47:05', NULL, NULL, 'Y'),
(427, 'company', NULL, NULL, 'SENS GEOMIN CONSULTANCY PVT. LTD.', NULL, NULL, '2023-05-19 04:47:05', NULL, NULL, 'Y'),
(428, 'company', NULL, NULL, 'Riding Consulting Engineers India LTD.', NULL, NULL, '2023-05-19 04:47:05', NULL, NULL, 'Y'),
(429, 'company', NULL, NULL, 'HSBC Electronic Data Processing India Pvt Ltd ', NULL, NULL, '2023-05-19 04:47:05', NULL, NULL, 'Y'),
(430, 'company', NULL, NULL, 'P. M. Enterprise (Cal) Pvt Ltd', NULL, NULL, '2023-05-19 04:47:05', NULL, NULL, 'Y'),
(431, 'company', NULL, NULL, 'UNICEF', NULL, NULL, '2023-05-19 04:47:05', NULL, NULL, 'Y'),
(432, 'company', NULL, NULL, 'Bandhan Bank', NULL, NULL, '2023-05-19 04:47:05', NULL, NULL, 'Y'),
(442, 'city', 'city', NULL, 'Kolkata', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(443, 'city', 'city', NULL, 'National Capital Region (NCR)', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(444, 'city', 'city', NULL, 'Mumbai', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(445, 'city', 'city', NULL, 'Chennai', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(446, 'city', 'city', NULL, 'Bangalore', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(447, 'city', 'city', NULL, 'Hyderabad', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(448, 'city', 'city', NULL, 'Pune', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(449, 'city', 'city', NULL, 'Ahmedabad', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(450, 'city', 'city', NULL, 'Surat', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(451, 'city', 'city', NULL, 'Visakhapatnam', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(452, 'city', 'city', NULL, 'Jaipur', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(453, 'city', 'city', NULL, 'Kochi', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(454, 'city', 'city', NULL, 'Kanpur', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(455, 'city', 'city', NULL, 'Nagpur', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(456, 'city', 'city', NULL, 'Coimbatore', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(457, 'city', 'city', NULL, 'Raipur', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(458, 'city', 'city', NULL, 'Jodhpur', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(459, 'city', 'city', NULL, 'Salem', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(460, 'city', 'city', NULL, 'Madurai', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(461, 'city', 'city', NULL, 'Durgapur', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(462, 'city', 'city', NULL, 'Asansol', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(463, 'city', 'city', NULL, 'Bardhaman', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(464, 'city', 'dist', NULL, 'Purba Medinipur', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(465, 'city', 'dist', NULL, 'Paschim Medinipur', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(467, 'city', 'city', NULL, 'Sliliguri', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(468, 'city', 'city', NULL, 'Malda', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(469, 'city', 'city', NULL, 'Hazaribag', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(470, 'city', 'dist', NULL, 'South 24 Parganas', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(471, 'city', 'dist', NULL, 'North 24 Parganas', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(472, 'city', 'city', NULL, 'Bankura', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(473, 'city', 'city', NULL, 'Kalyani', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(474, 'city', 'city', NULL, 'Alipurduar', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(475, 'city', 'city', NULL, 'Nadia', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(476, 'city', 'city', NULL, 'Kharagpur', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(477, 'city', 'city', NULL, 'Howrah', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(478, 'city', 'city', NULL, 'Raiganj', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(479, 'city', 'city', NULL, 'Balurghat', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(480, 'city', 'city', NULL, 'Cooch Behar', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(481, 'city', 'city', NULL, 'Bangaon', NULL, NULL, '2023-05-19 10:01:32', NULL, NULL, 'Y'),
(482, 'work_location', 'city', NULL, 'Durgapur', NULL, NULL, '2023-05-19 10:06:11', NULL, NULL, 'Y'),
(483, 'work_location', 'city', NULL, 'Asansol', NULL, NULL, '2023-05-19 10:06:11', NULL, NULL, 'Y'),
(484, 'work_location', 'city', NULL, 'Jharkhand', NULL, NULL, '2023-05-19 10:06:11', NULL, NULL, 'Y'),
(485, 'work_location', 'city', NULL, 'Assam', NULL, NULL, '2023-05-19 10:06:11', NULL, NULL, 'Y'),
(486, 'work_location', 'city', NULL, 'Meghalaya', NULL, NULL, '2023-05-19 10:06:11', NULL, NULL, 'Y'),
(487, 'work_location', 'city', NULL, 'Raipur', NULL, NULL, '2023-05-19 10:06:11', NULL, NULL, 'Y'),
(502, 'city', 'city', NULL, 'Hoogly', NULL, NULL, '2023-05-19 10:56:11', NULL, NULL, 'Y'),
(504, 'city', 'city', NULL, 'Purulia', NULL, NULL, '2023-05-19 10:58:24', NULL, NULL, 'Y'),
(505, 'city', 'city', NULL, 'Berhamore', NULL, NULL, '2023-05-19 11:00:19', NULL, NULL, 'Y'),
(506, 'designation', NULL, NULL, 'HOD', NULL, NULL, '2023-05-21 20:06:57', NULL, NULL, 'Y'),
(507, 'designation', NULL, NULL, 'Software Engineer', NULL, NULL, '2023-05-21 20:06:57', NULL, NULL, 'Y'),
(508, 'department', NULL, NULL, 'IT', NULL, NULL, '2023-05-21 20:08:04', NULL, NULL, 'Y'),
(509, 'leave_reason', NULL, NULL, 'Personal work/reason', NULL, NULL, '2023-05-26 00:12:20', NULL, NULL, 'Y'),
(510, 'leave_reason', NULL, NULL, 'Planned leave', NULL, NULL, '2023-05-26 00:12:20', NULL, NULL, 'Y'),
(511, 'leave_reason', NULL, NULL, 'Medical emergency of family/others', NULL, NULL, '2023-05-26 00:12:20', NULL, NULL, 'Y'),
(513, 'leave_reason', NULL, NULL, 'Illness - contagious diseases (fever, flu, colds, or strep throat)', NULL, NULL, '2023-05-26 00:12:20', NULL, NULL, 'Y'),
(514, 'leave_reason', NULL, NULL, 'Illness - COVID-19', NULL, NULL, '2023-05-26 00:12:20', NULL, NULL, 'Y'),
(515, 'leave_reason', NULL, NULL, 'Medical treatment/checkup of self', NULL, NULL, '2023-05-26 00:12:20', NULL, NULL, 'Y'),
(516, 'leave_reason', NULL, NULL, 'Medical treatment/checkup of family members', NULL, NULL, '2023-05-26 00:12:20', NULL, NULL, 'Y'),
(517, 'leave_reason', NULL, NULL, 'Self occasion - wedding/engagement', NULL, NULL, '2023-05-26 00:12:20', NULL, NULL, 'Y'),
(518, 'leave_reason', NULL, NULL, 'Social occasions of self/family', NULL, NULL, '2023-05-26 00:12:20', NULL, NULL, 'Y'),
(521, 'leave_reason', NULL, NULL, 'Illness - injury/pain', NULL, NULL, '2023-05-26 04:18:15', NULL, NULL, 'Y'),
(523, 'leave_reason', NULL, NULL, 'Sickness - others', NULL, NULL, '2023-05-26 04:22:05', NULL, NULL, 'Y'),
(526, 'leave_reason', NULL, NULL, 'Medical emergency of self', NULL, NULL, '2023-05-26 04:22:05', NULL, NULL, 'Y'),
(528, 'leave_reason', NULL, NULL, 'Festival celebration', NULL, NULL, '2023-05-26 04:24:54', NULL, NULL, 'Y'),
(534, 'leave_reason', NULL, NULL, 'Social occasion of relatives/friends', NULL, NULL, '2023-05-26 06:23:30', NULL, NULL, 'Y'),
(535, 'leave_reason', NULL, NULL, 'Illness - others', NULL, NULL, '2023-05-27 08:08:36', NULL, NULL, 'Y'),
(536, 'leave_reason', NULL, NULL, 'Family / personal emergency', NULL, NULL, '2023-05-27 08:30:32', NULL, NULL, 'Y'),
(537, 'leave_reason', NULL, NULL, 'Election/Vote', NULL, NULL, '2023-05-27 08:44:47', NULL, NULL, 'Y'),
(538, 'leave_reason', NULL, NULL, 'Paid Time Off', NULL, NULL, '2023-05-27 08:57:03', NULL, NULL, 'Y'),
(539, 'leave_reason', NULL, NULL, 'Educational purpose', NULL, NULL, '2023-05-27 09:10:31', NULL, NULL, 'Y'),
(542, 'degree', NULL, NULL, 'ITI', NULL, NULL, '2023-06-03 09:14:11', NULL, '2023-06-03 05:43:21', 'Y'),
(543, 'degree', NULL, NULL, 'Diploma', NULL, NULL, '2023-06-03 09:14:11', NULL, '2023-06-03 05:43:21', 'Y'),
(547, 'degree', NULL, NULL, 'Other Bachelor Degree', NULL, NULL, '2023-06-03 09:16:13', NULL, '2023-06-03 05:44:38', 'Y'),
(548, 'degree', NULL, NULL, 'Other Master Degree', NULL, NULL, '2023-06-03 09:16:13', NULL, '2023-06-03 05:44:38', 'Y'),
(549, 'degree', NULL, NULL, 'Doctorate', NULL, NULL, '2023-06-03 09:16:13', NULL, '2023-06-03 05:44:38', 'Y'),
(550, 'institute', NULL, NULL, 'Kazi Nazrul University', NULL, 97, '2023-08-08 10:33:21', NULL, NULL, 'Y'),
(551, 'city', NULL, NULL, 'Raniganj', NULL, 97, '2023-08-08 10:34:44', NULL, NULL, 'Y'),
(552, 'designation', NULL, NULL, 'Principal Consultant', NULL, 11, '2023-12-13 02:01:34', NULL, NULL, 'Y'),
(553, 'designation', NULL, NULL, 'Civil Engineer', NULL, 11, '2024-01-09 04:29:39', NULL, NULL, 'Y'),
(554, 'designation', NULL, NULL, 'Chief Consultant', NULL, 11, '2024-03-19 23:37:54', NULL, NULL, 'Y'),
(555, 'designation', NULL, NULL, 'Electrical Engineer', NULL, 11, '2024-04-09 03:26:44', NULL, NULL, 'Y'),
(556, 'designation', NULL, NULL, 'Advisor - Geology', NULL, 11, '2024-06-27 00:39:46', NULL, NULL, 'Y'),
(557, 'designation', NULL, NULL, 'Receptionist', NULL, 11, '2024-08-05 02:21:24', NULL, NULL, 'Y'),
(558, 'designation', NULL, NULL, 'Junior Consultant - GIS & RS', NULL, 11, '2024-09-19 04:38:35', NULL, NULL, 'Y'),
(559, 'designation', NULL, NULL, 'Intern - Geologist', NULL, 11, '2024-11-05 04:18:22', NULL, NULL, 'Y'),
(560, 'designation', NULL, NULL, 'Geophysicist', NULL, 11, '2024-11-28 03:54:22', NULL, NULL, 'Y'),
(561, 'designation', NULL, NULL, 'Associate Consultant - GIS &RS', NULL, 11, '2025-04-02 04:47:09', NULL, NULL, 'Y'),
(562, 'designation', NULL, NULL, 'Consultant', NULL, 11, '2025-05-21 04:34:41', NULL, NULL, 'Y'),
(563, 'designation', NULL, NULL, 'Junio Consultant - Geology', NULL, 11, '2025-08-01 01:12:26', NULL, NULL, 'Y'),
(564, 'designation', NULL, NULL, 'Mechanic', NULL, 11, '2025-10-07 01:22:19', NULL, NULL, 'Y'),
(565, 'designation', NULL, NULL, 'Associate Consultant - Geology', NULL, 11, '2025-11-10 04:16:30', NULL, NULL, 'Y'),
(566, 'designation', NULL, NULL, 'Senior Consultant - Geology', NULL, 11, '2025-12-01 05:02:30', NULL, NULL, 'Y'),
(567, 'designation', NULL, NULL, 'Mechanical Engineer', NULL, 11, '2026-01-12 01:34:58', NULL, NULL, 'Y'),
(568, 'designation', NULL, NULL, 'Site Coordinator', NULL, 11, '2026-05-06 04:01:06', NULL, NULL, 'Y');

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `id` bigint(20) NOT NULL,
  `settings_key` varchar(255) DEFAULT NULL,
  `settings_value` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `assets`
--

CREATE TABLE `assets` (
  `id` bigint(20) NOT NULL,
  `asset_type_id` int(11) DEFAULT NULL,
  `asset_name` varchar(30) DEFAULT NULL,
  `asset_tech_specification` text DEFAULT NULL,
  `asset_purchased_date` date DEFAULT NULL,
  `asset_service_date` date DEFAULT NULL,
  `asset_oem_serial_no` varchar(20) DEFAULT NULL,
  `asset_tag_id` varchar(30) NOT NULL,
  `asset_price` float DEFAULT NULL,
  `asset_decomissioned` enum('Y','N') NOT NULL DEFAULT 'N',
  `asset_decomissioned_date` date DEFAULT NULL,
  `asset_added_by` bigint(20) DEFAULT NULL,
  `asset_updated_by` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `ci_sessions`
--

CREATE TABLE `ci_sessions` (
  `id` varchar(40) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `timestamp` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `data` blob NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `contents`
--

CREATE TABLE `contents` (
  `id` bigint(20) NOT NULL,
  `content_type` enum('page','post','review','comment','news','notice','policy') NOT NULL DEFAULT 'page' COMMENT 'page,post,review,comment',
  `content_title` text DEFAULT NULL,
  `content_slug` text DEFAULT NULL,
  `content_text` longtext DEFAULT NULL,
  `content_meta_keywords` text DEFAULT NULL,
  `content_meta_description` text DEFAULT NULL,
  `content_meta_author` text DEFAULT NULL,
  `content_display_from_date` date DEFAULT NULL,
  `content_display_to_date` date DEFAULT NULL,
  `content_created_by` bigint(20) DEFAULT NULL,
  `content_created_on` datetime NOT NULL DEFAULT current_timestamp(),
  `content_updated_by` bigint(20) DEFAULT NULL,
  `content_updated_on` datetime DEFAULT NULL,
  `content_status` enum('Y','N') NOT NULL DEFAULT 'Y',
  `content_archived` enum('Y','N') NOT NULL DEFAULT 'N'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `holidays`
--

CREATE TABLE `holidays` (
  `id` bigint(20) NOT NULL,
  `holiday_date` date DEFAULT NULL,
  `holiday_type` char(1) DEFAULT 'C',
  `holiday_description` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `leave_applications`
--

CREATE TABLE `leave_applications` (
  `id` bigint(20) NOT NULL,
  `leave_req_id` varchar(20) DEFAULT NULL,
  `user_id` bigint(20) NOT NULL,
  `leave_type` enum('CL','PL','OL','SL','CO') DEFAULT NULL,
  `leave_reason_id` bigint(11) DEFAULT NULL,
  `leave_reason` varchar(100) DEFAULT NULL,
  `leave_from_date` date DEFAULT NULL,
  `leave_to_date` date NOT NULL,
  `leave_term` enum('F','H','FD','HD1','HD2') DEFAULT 'F',
  `applied_for_days_count` float DEFAULT NULL,
  `approved_for_days_count` float DEFAULT NULL,
  `excluded_days` text DEFAULT NULL,
  `leave_status` char(1) DEFAULT NULL,
  `leave_created_on` datetime DEFAULT NULL,
  `supervisor_approver_id` bigint(20) DEFAULT NULL,
  `supervisor_approver_status` char(1) DEFAULT NULL,
  `supervisor_approver_comment` varchar(50) DEFAULT NULL,
  `supervisor_approver_datetime` datetime DEFAULT NULL,
  `director_approver_id` bigint(20) DEFAULT NULL,
  `director_approver_status` char(1) NOT NULL,
  `director_approver_comment` varchar(50) DEFAULT NULL,
  `director_approver_datetime` datetime DEFAULT NULL,
  `hr_approver_id` bigint(20) DEFAULT NULL,
  `hr_approver_status` char(1) NOT NULL,
  `hr_approver_comment` varchar(50) DEFAULT NULL,
  `hr_approver_datetime` datetime DEFAULT NULL,
  `cancel_requested` enum('N','Y') DEFAULT 'N',
  `cancel_requested_by` bigint(20) DEFAULT NULL,
  `cancel_request_reason` varchar(50) DEFAULT NULL,
  `cancel_request_datetime` datetime DEFAULT NULL,
  `cancelled_by` bigint(20) DEFAULT NULL,
  `cancellation_reason` varchar(50) DEFAULT NULL,
  `cancellation_datetime` datetime DEFAULT NULL,
  `on_apply_cl_bal` float(10,2) DEFAULT NULL,
  `on_apply_pl_bal` float(10,2) DEFAULT NULL,
  `on_apply_ol_bal` float(10,2) DEFAULT NULL,
  `on_apply_sl_bal` float(10,2) DEFAULT NULL,
  `on_apply_co_bal` float(10,2) DEFAULT NULL,
  `debited_cl` float(10,2) DEFAULT NULL,
  `debited_pl` float(10,2) DEFAULT NULL,
  `debited_ol` float(10,2) DEFAULT NULL,
  `debited_sl` float(10,2) DEFAULT NULL,
  `debited_co` float(10,2) DEFAULT NULL,
  `credited_cl` float(10,2) DEFAULT NULL,
  `credited_pl` float(10,2) DEFAULT NULL,
  `credited_ol` float(10,2) DEFAULT NULL,
  `credited_sl` float(10,2) DEFAULT NULL,
  `credited_co` float(10,2) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `projects`
--

CREATE TABLE `projects` (
  `id` bigint(20) NOT NULL,
  `project_number` varchar(30) DEFAULT NULL,
  `project_name` varchar(100) NOT NULL,
  `project_desc` varchar(300) NOT NULL,
  `project_status` enum('Y','N') NOT NULL DEFAULT 'Y',
  `project_start_date` date DEFAULT NULL,
  `project_end_date` date DEFAULT NULL,
  `created_on` datetime DEFAULT NULL,
  `updated_on` datetime DEFAULT NULL,
  `created_by` bigint(20) DEFAULT NULL,
  `updated_by` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `project_tasks`
--

CREATE TABLE `project_tasks` (
  `id` bigint(20) NOT NULL,
  `task_name` varchar(60) DEFAULT NULL,
  `task_parent_id` int(11) DEFAULT NULL,
  `task_status` enum('Y','N') DEFAULT 'Y'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `srbac_roles`
--

CREATE TABLE `srbac_roles` (
  `id` bigint(20) NOT NULL,
  `role_code` varchar(30) DEFAULT NULL,
  `role_name` varchar(60) DEFAULT NULL,
  `role_permissions` text DEFAULT NULL,
  `role_status` enum('Y','N') DEFAULT 'Y'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `timesheet`
--

CREATE TABLE `timesheet` (
  `id` bigint(20) NOT NULL,
  `timesheet_date` date DEFAULT NULL,
  `project_id` bigint(20) NOT NULL,
  `task_id` bigint(20) DEFAULT NULL,
  `timesheet_hours` float(3,2) DEFAULT NULL,
  `timesheet_description` varchar(200) DEFAULT NULL,
  `timesheet_created_by` bigint(20) NOT NULL,
  `timesheet_updated_by` bigint(20) NOT NULL,
  `timesheet_reviewed_by` bigint(20) NOT NULL,
  `timesheet_review_status` enum('P','A','R') DEFAULT 'P',
  `timesheet_reviewed_on` datetime DEFAULT NULL,
  `timesheet_status` enum('Y','N') NOT NULL DEFAULT 'Y',
  `timesheet_created_on` datetime DEFAULT current_timestamp(),
  `timesheet_updated_on` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `uploads`
--

CREATE TABLE `uploads` (
  `id` bigint(20) NOT NULL,
  `upload_related_to` varchar(50) DEFAULT NULL COMMENT 'related to user, album, product etc',
  `upload_related_to_id` bigint(20) DEFAULT NULL COMMENT 'user id, album id, product id etc primary key',
  `upload_file_type_name` varchar(50) DEFAULT NULL COMMENT 'user_dp, album_img, product_img',
  `upload_file_name` varchar(254) DEFAULT NULL,
  `upload_file_binary_obj` blob DEFAULT NULL,
  `upload_text_1` text DEFAULT NULL,
  `upload_text_2` text DEFAULT NULL,
  `upload_text_3` text DEFAULT NULL,
  `upload_mime_type` varchar(100) DEFAULT NULL,
  `upload_by_user_id` bigint(20) DEFAULT NULL,
  `upload_is_featured` enum('Y','N') NOT NULL DEFAULT 'N',
  `upload_status` enum('Y','N') NOT NULL DEFAULT 'Y',
  `upload_datetime` datetime DEFAULT current_timestamp(),
  `upload_is_verified` char(1) DEFAULT 'N',
  `upload_verified_by` bigint(20) DEFAULT NULL,
  `upload_verified_on` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) NOT NULL,
  `user_email` varchar(254) NOT NULL,
  `user_password` char(128) NOT NULL,
  `user_full_name` varchar(32) DEFAULT NULL,
  `user_role` int(2) DEFAULT NULL,
  `user_type` enum('S','U') DEFAULT 'U' COMMENT 'S=System Defined, U=User Defined Real User',
  `user_account_id` varchar(10) DEFAULT NULL,
  `user_phone` varchar(15) DEFAULT NULL,
  `user_created_on` timestamp NULL DEFAULT current_timestamp(),
  `user_reset_password_key` char(128) DEFAULT NULL,
  `user_activation_key` char(128) DEFAULT NULL,
  `user_created_by` bigint(20) DEFAULT NULL,
  `user_status` enum('Y','N','A') DEFAULT 'N' COMMENT 'Y=Active, N=Inactive, A=Archived',
  `user_login_date_time` datetime DEFAULT NULL,
  `password_updated_on` datetime DEFAULT NULL,
  `user_status_updated_by` bigint(20) DEFAULT NULL,
  `user_status_updated_on` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `user_academics`
--

CREATE TABLE `user_academics` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `academic_degree` bigint(20) DEFAULT NULL,
  `academic_from_year` year(4) DEFAULT NULL,
  `academic_to_year` year(4) DEFAULT NULL,
  `academic_institute` bigint(20) DEFAULT NULL,
  `academic_marks_percentage` float(4,2) DEFAULT NULL,
  `academic_specialization` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `user_addresses`
--

CREATE TABLE `user_addresses` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `address_type` enum('S','B','W','C','P','H') DEFAULT 'W',
  `shipping_address_type` enum('H','W') DEFAULT NULL,
  `name` varchar(50) DEFAULT NULL,
  `phone1` varchar(15) DEFAULT NULL,
  `locality` varchar(100) DEFAULT NULL,
  `address` varchar(200) DEFAULT NULL,
  `city` bigint(20) DEFAULT NULL,
  `state` bigint(20) DEFAULT NULL,
  `zip` varchar(10) DEFAULT NULL,
  `country` varchar(20) DEFAULT NULL,
  `landmark` varchar(100) DEFAULT NULL,
  `phone2` varchar(15) DEFAULT NULL,
  `address_verification_status` enum('P','V','C') NOT NULL DEFAULT 'P'
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `user_bank_account`
--

CREATE TABLE `user_bank_account` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `account_uses` enum('SAL','REI') DEFAULT NULL,
  `account_type` enum('SB','SA','CU','RE') DEFAULT 'SB',
  `bank_id` int(11) DEFAULT NULL,
  `bank_account_no` varchar(16) DEFAULT NULL,
  `ifsc_code` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `user_emergency_contacts`
--

CREATE TABLE `user_emergency_contacts` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `contact_person_name` varchar(60) DEFAULT NULL,
  `contact_person_address` varchar(300) DEFAULT NULL,
  `relationship_with_contact` bigint(20) DEFAULT NULL,
  `contact_person_phone1` varchar(15) DEFAULT NULL,
  `contact_person_phone2` varchar(12) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `user_meta`
--

CREATE TABLE `user_meta` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `user_email2` varchar(255) DEFAULT NULL,
  `user_gender` char(1) DEFAULT NULL,
  `user_department` bigint(20) DEFAULT NULL,
  `user_designation` bigint(20) DEFAULT NULL,
  `user_bio` text DEFAULT NULL,
  `user_dob` date DEFAULT NULL,
  `user_blood_group` varchar(4) DEFAULT NULL,
  `user_doj` date DEFAULT NULL,
  `user_employment_type` bigint(20) DEFAULT NULL,
  `user_work_base_location_id` bigint(20) DEFAULT NULL,
  `user_workspace_solution_type` bigint(20) DEFAULT NULL,
  `user_work_deputation_loc_id` bigint(20) DEFAULT NULL,
  `user_work_zone_id` bigint(20) DEFAULT NULL,
  `user_dor` date DEFAULT NULL,
  `user_phone2` varchar(15) DEFAULT NULL,
  `user_pan_no` varchar(10) DEFAULT NULL,
  `user_uan_no` varchar(16) DEFAULT NULL,
  `user_supervisor_id` bigint(20) DEFAULT NULL,
  `user_hr_approver_id` bigint(20) DEFAULT NULL,
  `user_director_approver_id` bigint(20) DEFAULT NULL,
  `user_finance_approver_id` bigint(20) DEFAULT NULL,
  `user_approver_updated_on` datetime DEFAULT NULL,
  `user_approver_updated_by` bigint(20) DEFAULT NULL,
  `cl` float(10,2) DEFAULT NULL,
  `sl` float(10,2) DEFAULT NULL,
  `pl` float(10,2) DEFAULT NULL,
  `ol` float(10,2) DEFAULT NULL,
  `co` float(10,2) DEFAULT NULL,
  `spl` float(10,2) DEFAULT NULL,
  `leave_balance_updated_on` datetime DEFAULT NULL,
  `leave_balance_updated_by` bigint(20) DEFAULT NULL,
  `leave_balance_bulk_updated_on` datetime DEFAULT NULL,
  `leave_balance_bulk_updated_by` bigint(20) DEFAULT NULL,
  `ol_updated_by_cron_on` datetime DEFAULT NULL,
  `cl_updated_by_cron_on` datetime DEFAULT NULL,
  `pl_updated_by_cron_on` datetime DEFAULT NULL,
  `user_meta_updated_on` datetime DEFAULT NULL,
  `user_meta_updated_by` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `user_work_exp`
--

CREATE TABLE `user_work_exp` (
  `id` bigint(20) NOT NULL,
  `user_id` bigint(20) DEFAULT NULL,
  `company_id` bigint(20) DEFAULT NULL,
  `job_location_id` bigint(20) DEFAULT NULL,
  `from_date` date DEFAULT NULL,
  `to_date` date DEFAULT NULL,
  `designation_id` bigint(20) DEFAULT NULL,
  `job_description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `master_data`
--
ALTER TABLE `master_data`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `assets`
--
ALTER TABLE `assets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `asset_tag_id` (`asset_tag_id`),
  ADD UNIQUE KEY `asset_oem_serial_no` (`asset_oem_serial_no`);

--
-- Indexes for table `ci_sessions`
--
ALTER TABLE `ci_sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ci_sessions_timestamp` (`timestamp`);

--
-- Indexes for table `contents`
--
ALTER TABLE `contents`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `holidays`
--
ALTER TABLE `holidays`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `leave_applications`
--
ALTER TABLE `leave_applications`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `projects`
--
ALTER TABLE `projects`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `project_name` (`project_name`);

--
-- Indexes for table `project_tasks`
--
ALTER TABLE `project_tasks`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `task_name` (`task_name`);

--
-- Indexes for table `srbac_roles`
--
ALTER TABLE `srbac_roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `role_name` (`role_name`),
  ADD UNIQUE KEY `role_code` (`role_code`(1));

--
-- Indexes for table `timesheet`
--
ALTER TABLE `timesheet`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `uploads`
--
ALTER TABLE `uploads`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `user_email` (`user_email`);

--
-- Indexes for table `user_academics`
--
ALTER TABLE `user_academics`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_addresses`
--
ALTER TABLE `user_addresses`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_bank_account`
--
ALTER TABLE `user_bank_account`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_emergency_contacts`
--
ALTER TABLE `user_emergency_contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_meta`
--
ALTER TABLE `user_meta`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_work_exp`
--
ALTER TABLE `user_work_exp`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `master_data`
--
ALTER TABLE `master_data`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=569;

--
-- AUTO_INCREMENT for table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `assets`
--
ALTER TABLE `assets`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `contents`
--
ALTER TABLE `contents`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `holidays`
--
ALTER TABLE `holidays`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `leave_applications`
--
ALTER TABLE `leave_applications`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `projects`
--
ALTER TABLE `projects`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `project_tasks`
--
ALTER TABLE `project_tasks`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `srbac_roles`
--
ALTER TABLE `srbac_roles`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `timesheet`
--
ALTER TABLE `timesheet`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `uploads`
--
ALTER TABLE `uploads`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_academics`
--
ALTER TABLE `user_academics`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_addresses`
--
ALTER TABLE `user_addresses`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_bank_account`
--
ALTER TABLE `user_bank_account`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_emergency_contacts`
--
ALTER TABLE `user_emergency_contacts`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_meta`
--
ALTER TABLE `user_meta`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user_work_exp`
--
ALTER TABLE `user_work_exp`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
