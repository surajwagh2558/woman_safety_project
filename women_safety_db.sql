-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 12, 2026 at 04:56 PM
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
-- Database: `women_safety_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`) VALUES
(4, 'admin', '$2y$10$tS0PDp7NAnQAvFQNHxYPCuyTDaR45oyE8lSeKpaz0lf.YyLgYpG1i');

-- --------------------------------------------------------

--
-- Table structure for table `emergency_contacts`
--

CREATE TABLE `emergency_contacts` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `contact_number` varchar(20) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `type` enum('Police','Help Center') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `emergency_contacts`
--

INSERT INTO `emergency_contacts` (`id`, `name`, `contact_number`, `email`, `address`, `type`) VALUES
(1, 'National Help Center for Women', '92701 09157', 'shravanishinde8421@email.com', 'SR NO 79/80, INDIRA VASAHAT, NEAR HANUMAN MANDIR, GANESH KHIND ROAD AUNDH PUNE, PUNE (M CORP.), PUNE CITY, PUNE, MAHARASHTRA', 'Help Center'),
(2, 'Hadapsar Police Station', '789651461', 'Hadpasr@policestaion.com', 'maharastra,India\r\nPune', 'Police'),
(4, 'Shravani Shinde', '92701 09157', 'shravanishinde8421@email.com', 'maharastra,India\r\nPune', 'Police');

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `message` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `feedback`
--

INSERT INTO `feedback` (`id`, `name`, `email`, `message`, `created_at`) VALUES
(1, 'Prajwal Maka', 'prajwalmaka777@gmail.com', 'jhkhjg hh ljl', '2025-09-07 14:03:28'),
(2, '', '', 'need a help', '2025-09-10 08:23:05');

-- --------------------------------------------------------

--
-- Table structure for table `incidents`
--

CREATE TABLE `incidents` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `incident_date` timestamp NOT NULL DEFAULT current_timestamp(),
  `status` enum('reported','in_progress','resolved') DEFAULT 'reported'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `incidents`
--

INSERT INTO `incidents` (`id`, `user_id`, `title`, `description`, `location`, `incident_date`, `status`) VALUES
(2, 1, 'SOS Emergency Alert', '', 'Lat: 18.483124, Lng: 73.957314', '2025-09-07 14:02:16', 'in_progress'),
(3, 1, 'SOS Emergency Alert', '', 'Lat: 18.483092, Lng: 73.957316', '2025-09-07 16:44:10', 'reported'),
(5, 3, 'SOS Emergency Alert', '', 'BhekraiNagar, Pune - 412110', '2025-09-10 07:48:41', 'reported'),
(6, 3, 'SOS Emergency Alert', '', 'Lat: 18.503154, Lng: 73.937341', '2025-09-10 07:50:38', 'reported'),
(7, 3, 'SOS Emergency Alert', 'i need help', 'Lat: 18.503154, Lng: 73.937341', '2025-09-10 07:52:08', 'reported'),
(8, 3, 'SOS Emergency Alert', 'i need help', 'Lat: 18.503154, Lng: 73.937341', '2025-09-10 07:52:26', 'reported'),
(9, 1, 'SOS Emergency Alert', 'i need help', 'Lat: 18.482815, Lng: 73.957296', '2025-09-11 15:09:06', 'reported'),
(10, 1, 'SOS Emergency Alert', 'i need help', 'Lat: 18.482815, Lng: 73.957296', '2025-09-11 15:19:07', 'reported'),
(11, 1, 'SOS Emergency Alert', '', 'Lat: 18.482815, Lng: 73.957296', '2025-09-11 15:20:47', 'reported'),
(12, 1, 'SOS Emergency Alert', '', 'Lat: 18.482868, Lng: 73.957021', '2025-09-11 15:24:36', 'reported'),
(13, 1, 'SOS Emergency Alert', 'i need help', 'Lat: 18.482815, Lng: 73.957296', '2025-09-11 15:30:18', 'reported'),
(14, 1, 'SOS Emergency Alert', 'i Need help !', 'Lat: 18.482802, Lng: 73.957284', '2025-09-12 05:31:31', 'reported'),
(15, 6, 'SOS Emergency Alert', 'help', 'Lat: 18.502968, Lng: 73.937380', '2025-09-12 07:11:17', 'in_progress'),
(16, 6, 'ghagsdh', 'hgasg', 'Theur, Pune - 412110', '2025-09-12 08:07:00', 'reported'),
(17, 6, 'SOS Emergency Alert', '', 'Lat: 18.503109, Lng: 73.937383', '2025-09-12 08:10:21', 'reported'),
(18, 6, 'SOS Emergency Alert', 'i need help', 'Lat: 18.483012, Lng: 73.957196', '2025-09-12 16:58:36', 'reported'),
(19, 6, 'SOS Emergency Alert', 'need help', 'Lat: 18.482796, Lng: 73.957309', '2025-09-12 18:58:20', 'reported'),
(20, 6, 'SOS Emergency Alert', '', 'Lat: 18.482796, Lng: 73.957309', '2025-09-12 19:13:49', 'reported'),
(21, 6, 'Harassment in Park', 'A stranger followed me while I was jogging in Central Park. I felt threatened.', 'Theur, Pune - 412110', '2025-09-12 19:14:00', 'reported'),
(22, 8, 'volience', 'need a help', 'BhekraiNagar, Pune - 412110', '2025-09-13 07:31:00', 'reported'),
(23, 8, 'SOS Emergency Alert', '', 'Lat: 18.602394, Lng: 73.793536', '2025-09-13 07:33:15', 'reported'),
(24, 8, 'SOS Emergency Alert', '', 'Lat: 18.602394, Lng: 73.793536', '2025-09-13 07:33:37', 'reported'),
(25, 8, 'SOS Emergency Alert', 'i need help', 'Lat: 18.602394, Lng: 73.793536', '2025-09-13 07:33:57', 'reported'),
(26, 9, 'SOS Emergency Alert', 'i need help', 'Lat: 18.582733, Lng: 73.832858', '2025-10-17 04:42:26', 'reported'),
(27, 9, 'SOS Emergency Alert', 'i need help', 'Lat: 18.582733, Lng: 73.832858', '2025-10-17 04:43:18', 'reported');

-- --------------------------------------------------------

--
-- Table structure for table `safety_tips`
--

CREATE TABLE `safety_tips` (
  `id` int(11) NOT NULL,
  `title` varchar(255) NOT NULL,
  `content` text NOT NULL,
  `category` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `safety_tips`
--

INSERT INTO `safety_tips` (`id`, `title`, `content`, `category`, `created_at`) VALUES
(1, 'Be Aware of Your Surroundings', 'Always pay attention to what is happening around you. Avoid distractions like using your phone when walking in unfamiliar areas.', 'General Safety', '2025-09-07 13:06:20'),
(2, 'Trust Your Instincts', 'If a situation doesn\'t feel right, trust your gut feeling and remove yourself from it immediately.', 'General Safety', '2025-09-07 13:06:20'),
(3, 'Share Your Location', 'When going out, share your live location with trusted contacts using apps or messaging services.', 'Technology', '2025-09-07 13:06:20'),
(4, 'Emergency Contacts', 'Keep important emergency numbers on speed dial and easily accessible.', 'Preparedness', '2025-09-07 13:06:20'),
(5, 'asda', 'adsda sad a asdwdadaw s', 'Travel', '2025-09-07 15:00:30');

-- --------------------------------------------------------

--
-- Table structure for table `trusted_contacts`
--

CREATE TABLE `trusted_contacts` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `relationship` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `trusted_contacts`
--

INSERT INTO `trusted_contacts` (`id`, `user_id`, `name`, `phone`, `email`, `relationship`, `created_at`) VALUES
(5, 3, 'shravani', '9270109157', 'dfgt@gmail.com', 'friends', '2025-09-10 07:50:17'),
(7, 1, 'Shruti Patil', '2316549841', 'Spatil@gmail.com', 'Sister', '2025-09-12 05:32:34'),
(11, 8, 'Prajwal Maka', '09545797879', 'prajwalmaka777@gmail.com', 'friends', '2025-09-13 07:32:43'),
(12, 9, 'parjwal', '70387948408', 'prajwalmaka777@gmail.com', 'friends', '2025-10-17 04:41:16');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `phone`, `created_at`) VALUES
(1, 'Shravani Shinde', 'prajwalmaka777@gmail.com', '$2y$10$RD5y7gLgEIV.lEtq8jexv.bvl/Qm9a88DnSvNORdOVLJpZf8q41Q.', '9545797879', '2025-09-07 13:31:57'),
(3, 'srushti patil', 'srushtip2105@gmail.com', '$2y$10$/fMQZxAPejSwZdrRKZukiuzH7HQpSR5jUQUcAojNtkbf2WNSX/SHm', '70387948408', '2025-09-10 07:46:19'),
(5, 'rekha prajapati', 'rekhagamer917@gmail.com', '$2y$10$AggV0t.v1vQcUf9cCLPwieT0dRT.99Gn9LipPbFQ5uuY9NTCEIzyK', '6392553366', '2025-09-11 15:27:09'),
(6, 'shravani', 'shravanishinde8421@email.com', '$2y$10$mT3j8goYg3VHvTrUtEKUXumra85X3OjP7aG6MLXw53lnEvqugN.BO', '9270109157', '2025-09-12 07:09:42'),
(8, 'srushti patil', 'rekhaprajapati6666@gmail.com', '$2y$10$B6s9EdRv75hPqZcxGRRMce/DIUq0S/gzOoYWv.OzCQp263zWPg9le', '7387948408', '2025-09-13 07:31:20'),
(9, 'Shravani Shinde', 'shravanishinde@gmail.com', '$2y$10$o50PpmryqPOiuQfSfkygWu314dfIWdHSXSa9Gn94KLoVlKhpkEH/W', '1234567890', '2025-10-17 03:23:14');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `emergency_contacts`
--
ALTER TABLE `emergency_contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `incidents`
--
ALTER TABLE `incidents`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `safety_tips`
--
ALTER TABLE `safety_tips`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `trusted_contacts`
--
ALTER TABLE `trusted_contacts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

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
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `emergency_contacts`
--
ALTER TABLE `emergency_contacts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `incidents`
--
ALTER TABLE `incidents`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `safety_tips`
--
ALTER TABLE `safety_tips`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `trusted_contacts`
--
ALTER TABLE `trusted_contacts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `incidents`
--
ALTER TABLE `incidents`
  ADD CONSTRAINT `incidents_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `trusted_contacts`
--
ALTER TABLE `trusted_contacts`
  ADD CONSTRAINT `trusted_contacts_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
