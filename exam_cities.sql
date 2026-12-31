-- phpMyAdmin SQL Dump
-- version 5.2.3deb1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 31, 2026 at 09:13 AM
-- Server version: 11.8.6-MariaDB-5ubuntu0.1 from Ubuntu
-- PHP Version: 8.5.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `np03cy4a240020`
--

-- --------------------------------------------------------

--
-- Table structure for table `exam_cities`
--

CREATE TABLE `exam_cities` (
  `city_id` int(11) NOT NULL,
  `city_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `exam_cities`
--

INSERT INTO `exam_cities` (`city_id`, `city_name`) VALUES
(1, 'Kathmandu'),
(2, 'Pokhara'),
(3, 'Chitwan'),
(4, 'Dharan'),
(5, 'Butwal');

--
-- Triggers `exam_cities`
--
DELIMITER $$
CREATE TRIGGER `read_only_delete_8c7d99de` BEFORE DELETE ON `exam_cities` FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'You can read exam_cities, but you cannot change it.'
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `read_only_insert_9ad6174b` BEFORE INSERT ON `exam_cities` FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'You can read exam_cities, but you cannot change it.'
$$
DELIMITER ;
DELIMITER $$
CREATE TRIGGER `read_only_update_2408c3ce` BEFORE UPDATE ON `exam_cities` FOR EACH ROW SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'You can read exam_cities, but you cannot change it.'
$$
DELIMITER ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `exam_cities`
--
ALTER TABLE `exam_cities`
  ADD PRIMARY KEY (`city_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `exam_cities`
--
ALTER TABLE `exam_cities`
  MODIFY `city_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
