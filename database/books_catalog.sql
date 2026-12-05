-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 05, 2026 at 08:28 PM
-- Server version: 8.4.7
-- PHP Version: 8.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `books_catalog`
--

-- --------------------------------------------------------

--
-- Table structure for table `books`
--

DROP TABLE IF EXISTS `books`;
CREATE TABLE IF NOT EXISTS `books` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `author` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `image_url` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL,
  `description` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `synopsis` text COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `books`
--

INSERT INTO `books` (`id`, `title`, `author`, `image_url`, `description`, `synopsis`) VALUES
(1, 'Dune', 'Frank Herbert', 'images/dune.jpg', 'lorem ipsum dolor sit amet consectetur adipiscing elit commodo quis dolor consequatur tempore possimus tempor facilis', 'lorem ipsum dolor sit amet consectetur adipiscing elit commodo quis dolor consequatur tempore possimus tempor facilis provident duis ipsum exercitation fuga omnis possimus adipiscing culpa proident repellendus'),
(2, 'Harry Potter and the Philosophers Stone', 'J.K. Rowling', 'images/harry-potter.jpg', 'lorem ipsum dolor sit amet consectetur adipiscing elit commodo quis dolor consequatur tempore possimus tempor facilis', 'lorem ipsum dolor sit amet consectetur adipiscing elit commodo quis dolor consequatur tempore possimus tempor facilis provident duis ipsum exercitation fuga omnis possimus adipiscing culpa proident repellendus'),
(3, 'The Hunger Games', 'Suzanne Collins', 'images/hunger-games.jpg', 'lorem ipsum dolor sit amet consectetur adipiscing elit commodo quis dolor consequatur tempore possimus tempor facilis', 'lorem ipsum dolor sit amet consectetur adipiscing elit commodo quis dolor consequatur tempore possimus tempor facilis provident duis ipsum exercitation fuga omnis possimus adipiscing culpa proident repellendus'),
(4, 'Leviathan Wakes', 'James S.A. Corey', 'images/leviathan-wakes.jpg', 'lorem ipsum dolor sit amet consectetur adipiscing elit commodo quis dolor consequatur tempore possimus tempor facilis', 'lorem ipsum dolor sit amet consectetur adipiscing elit commodo quis dolor consequatur tempore possimus tempor facilis provident duis ipsum exercitation fuga omnis possimus adipiscing culpa proident repellendus'),
(5, 'The Time Machine', 'H.G. Wells', 'images/time-machine.jpg', 'lorem ipsum dolor sit amet consectetur adipiscing elit commodo quis dolor consequatur tempore possimus tempor facilis', 'lorem ipsum dolor sit amet consectetur adipiscing elit commodo quis dolor consequatur tempore possimus tempor facilis provident duis ipsum exercitation fuga omnis possimus adipiscing culpa proident repellendus');

-- --------------------------------------------------------

--
-- Table structure for table `books_genres`
--

DROP TABLE IF EXISTS `books_genres`;
CREATE TABLE IF NOT EXISTS `books_genres` (
  `book_id` int UNSIGNED NOT NULL,
  `genre_id` int UNSIGNED NOT NULL,
  KEY `books_genres_book` (`book_id`),
  KEY `books_genres_genre` (`genre_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `books_genres`
--

INSERT INTO `books_genres` (`book_id`, `genre_id`) VALUES
(1, 1),
(1, 4),
(2, 2),
(2, 4),
(3, 4),
(4, 5),
(5, 1);

-- --------------------------------------------------------

--
-- Table structure for table `genres`
--

DROP TABLE IF EXISTS `genres`;
CREATE TABLE IF NOT EXISTS `genres` (
  `id` int UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `genres`
--

INSERT INTO `genres` (`id`, `name`) VALUES
(1, 'Science Fiction'),
(2, 'Fantasy'),
(3, 'Dystopian'),
(4, 'Adventure'),
(5, 'Mystery');

--
-- Constraints for dumped tables
--

--
-- Constraints for table `books_genres`
--
ALTER TABLE `books_genres`
  ADD CONSTRAINT `books_genres_book` FOREIGN KEY (`book_id`) REFERENCES `books` (`id`),
  ADD CONSTRAINT `books_genres_genre` FOREIGN KEY (`genre_id`) REFERENCES `genres` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
