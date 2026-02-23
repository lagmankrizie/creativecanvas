-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 23, 2026 at 07:48 AM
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
-- Database: `creativecanvas`
--

-- --------------------------------------------------------

--
-- Table structure for table `article`
--

CREATE TABLE `article` (
  `art_id` int(11) NOT NULL,
  `title` varchar(254) DEFAULT NULL,
  `summary` varchar(1000) DEFAULT NULL,
  `content` text DEFAULT NULL,
  `created` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `category_id` int(11) DEFAULT NULL,
  `member_id` int(11) DEFAULT NULL,
  `image_id` int(11) DEFAULT NULL,
  `published` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------
INSERT INTO `article` (`id`, `title`, `summary`, `content`, `created`, `category_id`, `member_id`, `image_id`, `published`) VALUES
(1, 'A Fine Dessert', 'A Fine Dessert chronicles 300 years of social and technological change by following four different families across four centuries as they prepare the same blackberry fool recipe.', 'The story contrasts the evolving tools (from twigs to electric mixers) and social contexts (from enslaved labor to modern potlucks) of 1710, 1810, 1910, and 2010 to show what changes and what stays the same in human life.', '2025-07-15 12:21:03', 1, 2, 1, 1)
(2, 'A Different Pond', 'A Different Pond is a semi-autobiographical graphic novel that follows a young boy and his father on a pre-dawn fishing trip, capturing a quiet moment of connection and the lived reality of a Vietnamese refugee family', 'The illustration features a nocturnal landscape where Thi Bui uses a high-contrast, atmospheric palette—specifically pale bluish-greens and deep indigos—to mimic moonlight, while an "observer’s perspective" looks through foreground foliage to frame the father and son as small figures against the vastness of their environment.', '2025-07-15 12:21:03', 3, 2, 2, 1),
(3, 'The First Drawing', 'The First Drawing imagines the prehistoric moment a young boy discovers art by seeing a mammoth’s shape in the shadows of a cave wall and etching its outline.', 'The illustration uses flickering, multi-colored brushstrokes to mimic cave firelight, creating a visual divide between the illuminated artist in a moment of "enlightenment" and the tribe members watching from the dim shadows.', '2026-09-02 09:45:52', 4, 1, 3, 1),
(4, '', '', '', '2021-02-12 11:05:35', 3, 3, 4, 1),
(5, '', '', '', '2021-02-26 15:31:16', 3, 3, NULL, 1),
(6, '', '', '', '2021-03-02 21:02:47', 4, 1, 6, 1),
(7, 'The Great Wave off Kanagawa (Hokusai)', 'A stunning woodblock print from the Edo period depicting a massive wave threatening three boats with Mount Fuji in the background.', 'This is perhaps the most famous Japanese artwork in the world. It uses a bold blue (Prussian blue) and dynamic composition to show the power of nature against human endurance.', '2025-07-15 12:21:03', '2021-03-06 10:16:22', 2, 1, 7, 1),
(8, 'Basketball Swish', 'Perfect high-speed sports timing in the Philippines.', 'ibrant, high-energy shots of local street basketball in the Philippines. It captures the moment a ball passes through a makeshift hoop, with sweat, motion blur, and intense facial expressions from players.', '2021-03-12 14:45:49', 2, 2, 8, 1),
(9, 'The Iron Quest', 'Series on young workers at a ship graveyard.', 'Gritty, high-contrast photos of "ship-breaking" yards (like those in Chittagong). It features young men climbing massive steel skeletons of dismantled tankers with sparks flying from blowtorches.', '2021-03-12 17:09:40', 4, 1, 9, 1),
(10, 'Where the Wild Things Are', 'The visual journey of a young boy named Max who travels to an island of monsters after being sent to bed without supper.', 'A "mirror" effect where the dense cluster of the Milky Way galaxy is perfectly reflected in the glass-like surface of a still Montana alpine lake.', '2021-03-16 14:14:40', 3, 1, 10, 1),
(11, 'The Tale of Peter Rabbit', 'The adventurous and cautionary story of a mischievous rabbit who enters Mr. McGregors garden.', 'Intimate, often indoor portraits of women in Afghanistan under Taliban rule. It shows them in "secret" spaces—makeshift schools, beauty salons behind closed curtains, or private homes.', '2021-03-17 18:01:19', 2, 3, 11, 1),
(12, 'The Little Prince', 'A pilot stranded in the desert meets a young prince who has fallen to Earth from a tiny asteroid.', 'Extremely "crisp" images of high-end products (e.g., a luxury watch, a splashing perfume bottle, or a sleek car). The focus is on perfection, symmetry, and flawlessness.', '2021-03-20 11:24:52', 1, 2, 12, 1),
(13, 'The Flow App', 'A minimalist productivity tool concept.', 'Clean UI/UX design focused on cognitive load reduction.', '2021-03-21 08:44:01', 2, 2, 13, 1),
(14, 'Virtual Museum', 'A 360-degree interactive art gallery.', 'Web-based immersive tour of historical artifacts.', '2021-03-27 13:15:20', 1, 1, 14, 1),
(15, 'Pixel Pulse', 'A blog dedicated to indie game development.', 'Weekly deep-dives into coding, sprites, and mechanics.', '2021-04-03 20:36:08', 4, 2, 15, 1),
(16, 'Eco-Tracker', 'A mobile app for measuring carbon footprints.', 'Data visualization through interactive charts and graphs.', '2021-04-06 11:21:44', 2, 1, 16, 1),
(17, 'The Glitch Archive', 'An experimental site about "accidental" digital art.', 'Highlighting beauty in corrupted files and data loss.', '2021-04-08 09:46:31', 3, 3, 17, 1),
(18, 'Font-Foundry', 'A showcase of custom-built variable fonts.', 'Interactive "test-drive" pages for modern typography.', '2021-04-08 18:05:19', 2, 1, 18, 1),
(19, 'The Race to Save the Alps', 'Melting permafrosts threat to mountain trails.', 'An investigative report on the "thermal erosion" of Europe’s highest peaks. As temperatures in the Alps rise twice as fast as the global average, permafrost—the frozen "glue" holding rock faces together—is turning to mud.', '2021-04-11 11:52:02', 4, 2, 19, 1),
(20, 'Gen Z & Listening Bars', 'Why youth are trading clubs for vinyl rooms.','An exploration of the "2026 Music Media Reset." This cultural feature explains why younger generations are abandoning high-decibel nightclubs in favor of Jazz Kissa-style listening rooms.', '2021-04-15 10:04:39', 1, 2, 20, 1),
(21, 'Digital Age Policy', 'Protecting the developing mind in a tech world.', 'A peer-reviewed global policy imperative based on data from over 100,000 young adults. It argues for a society-wide restriction on smartphone access for children under 13.', '2021-04-19 19:08:11', 3, 3, 21, 1),
(22, 'The Rise of the AI Chatbot', 'History of ELIZA and the threat of AI delusions.', 'A historical and psychological analysis of the "ELIZA Effect"—where humans attribute human-like emotions to simple code. It traces the journey from the first 1960s chatbot to modern Generative AI.', '2021-04-22 08:49:27', 1, 1, 22, 1),
(23, 'Artemis II: Moon Bound', 'Deep dive into the mission to return to the moon.', 'A technical deep dive into the Orion capsule and the SLS (Space Launch System) as NASA prepares for the first crewed lunar mission in over 50 years (targeted for March 2026).', '2021-04-25 13:51:19', 4, 3, 23, 1),
(24, 'Economic Shifts 2026', 'Analysis of global markets and consumer trends.', 'An analysis of the "reorganization of global trade" and the persistent impact of 2025 tariffs on the 2026 market.', '2021-04-25 20:11:42', 1, 1, 24, 1);
--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `cat_id` int(11) NOT NULL,
  `name` varchar(24) DEFAULT NULL,
  `description` varchar(254) DEFAULT NULL,
  `navigation` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `image`
--

CREATE TABLE `image` (
  `img_id` int(11) NOT NULL,
  `file` varchar(254) DEFAULT NULL,
  `alt` varchar(1000) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `member`
--

CREATE TABLE `member` (
  `mem_id` int(11) NOT NULL,
  `forename` varchar(254) DEFAULT NULL,
  `surname` varchar(254) DEFAULT NULL,
  `email` varchar(254) DEFAULT NULL,
  `joined` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `picture` varchar(254) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `article`
--
ALTER TABLE `article`
  ADD PRIMARY KEY (`art_id`);

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`cat_id`);

--
-- Indexes for table `image`
--
ALTER TABLE `image`
  ADD PRIMARY KEY (`img_id`);

--
-- Indexes for table `member`
--
ALTER TABLE `member`
  ADD PRIMARY KEY (`mem_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
