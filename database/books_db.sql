-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 07, 2026 at 05:02 AM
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
-- Database: `books_db`
--
CREATE DATABASE IF NOT EXISTS `books_db` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `books_db`;

-- --------------------------------------------------------

--
-- Table structure for table `books`
--

DROP TABLE IF EXISTS `books`;
CREATE TABLE IF NOT EXISTS `books` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `author` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `description` text COLLATE utf8mb4_general_ci NOT NULL,
  `sypnosis` text COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `books`
--

INSERT DELAYED IGNORE INTO `books` (`id`, `title`, `author`, `image`, `description`, `sypnosis`) VALUES
(3, 'Percy Jackson: The Lightning Thief', 'Rick Riordan', 'percy_jackson_book_cover.jpg', 'It blends modern life with Greek mythology, following Percy as he learns he is a demigod and becomes involved in a conflict among the Olympian gods.', 'The Lightning Thief follows Percy Jackson, a twelve-year-old boy with dyslexia and ADHD, as he discovers his true identity as the son of Poseidon. After a series of events, including an attack from a Fury, Percy is sent to Camp Half-Blood, a safe haven for demigods. There, he learns about his divine powers and embarks on a quest to return Zeus stolen lightning bolt before a war breaks out among the gods. Along the way, Percy faces various challenges, including encounters with monsters and the Minotaur, and forms a bond with his fellow demigods, Annabeth Chase and Grover Weasley. The story is filled with adventure, friendship, and the exploration of Greek mythology in a modern setting.'),
(1, 'Minecraft: The Island', 'Max Brooks', 'minecraft_the_island_book_cover.jpg', 'The story follows a protagonist from the real world who wakes up in the Minecraft universe with no memory of their past, only general knowledge of the world.', 'The novel \"Minecraft: The Island\" by Max Brooks follows the story of a young adult who finds themselves stranded on an island in the Minecraft universe. The protagonist, who has no memory of who they are or how they got there, must navigate the challenges of survival in this blocky world. The book is divided into chapters, each teaching a specific life lesson, and the plot revolves around the protagonist struggle to understand the rules of the new world and to find a way home. The story is a blend of adventure, survival, and the unique mechanics of the Minecraft game, making it a unique and engaging read for fans of both the game and literature.'),
(2, 'No Longer Human', 'Dazai Osamu', 'no_longer_human_book_cover.jpg', 'No Longer Human is a semi-autobiographical 1948 novel by Osamu Dazai that explores alienation, identity, and the struggle to connect with society through the life of Yozo Ōba.', 'No Longer Human by Dazai Osamu is a profound exploration of the human condition through the life of Oba Yōzō. The novel is narrated through three notebooks, each detailing a different phase of Yōzōs life. The first notebook covers his childhood, where he feels an overwhelming sense of alienation due to his familys domineering nature. The second notebook depicts his late high school and early university years, where he grows from an impish child to a handsome young man while maintaining his clownish disguise. The third and final notebook reveals his late twenties, where he drifts into drinking, failed relationships, and drug addiction, ultimately leading to his institutionalization and exiling. The novel is semi-autobiographical and deeply confessional, offering a stark record of a man who believes he has been disqualified from humanity.');

-- --------------------------------------------------------

--
-- Table structure for table `book_genres`
--

DROP TABLE IF EXISTS `book_genres`;
CREATE TABLE IF NOT EXISTS `book_genres` (
  `book_id` int NOT NULL,
  `genre_id` int NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `book_genres`
--

INSERT DELAYED IGNORE INTO `book_genres` (`book_id`, `genre_id`) VALUES
(1, 1),
(1, 4),
(1, 6),
(1, 9),
(2, 1),
(2, 8),
(2, 9),
(2, 5),
(3, 2),
(3, 3),
(3, 7),
(3, 5);

-- --------------------------------------------------------

--
-- Table structure for table `genres`
--

DROP TABLE IF EXISTS `genres`;
CREATE TABLE IF NOT EXISTS `genres` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `genres`
--

INSERT DELAYED IGNORE INTO `genres` (`id`, `name`) VALUES
(1, 'Adventure'),
(2, 'Classic'),
(3, 'Coming-Of-Age'),
(4, 'Fantasy'),
(5, 'Fiction'),
(6, 'Mythology'),
(7, 'Psychological'),
(8, 'Survival'),
(9, 'Young Adult');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
