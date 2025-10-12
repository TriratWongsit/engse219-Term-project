-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 11, 2025 at 06:18 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `theelderscrollsvskyrimdb`
--

-- --------------------------------------------------------

--
-- Table structure for table `characterequip`
--

CREATE TABLE `characterequip` (
  `char_equip_id` int(11) NOT NULL,
  `char_id` int(11) NOT NULL,
  `slot_type_id` int(11) NOT NULL,
  `item_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `characterequip`
--

INSERT INTO `characterequip` (`char_equip_id`, `char_id`, `slot_type_id`, `item_id`) VALUES
(1, 8, 7, 701),
(15, 10, 1, 101),
(17, 10, 5, 502),
(18, 10, 5, 502),
(19, 10, 5, 501),
(20, 10, 5, 502),
(24, 10, 6, 601),
(25, 10, 7, 702),
(26, 10, 2, 201),
(27, 10, 3, 301),
(28, 10, 5, 501),
(29, 10, 5, 501),
(31, 11, 3, 301),
(32, 11, 4, 401),
(33, 11, 2, 201),
(34, 11, 6, 601),
(35, 11, 7, 701),
(39, 11, 1, 102),
(50, 11, 5, 501),
(56, 15, 1, 102),
(58, 15, 2, 202),
(59, 15, 5, 501),
(60, 15, 5, 502);

--
-- Triggers `characterequip`
--
DELIMITER $$
CREATE TRIGGER `trg_check_item_level` BEFORE INSERT ON `characterequip` FOR EACH ROW BEGIN
  DECLARE charLevel INT;
  DECLARE reqLevel INT;

  SELECT level INTO charLevel FROM Characters WHERE char_id = NEW.char_id;
  SELECT req_level INTO reqLevel FROM Items WHERE item_id = NEW.item_id;

  IF charLevel IS NULL OR reqLevel IS NULL THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Invalid char_id or item_id';
  ELSEIF charLevel < reqLevel THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Character level too low for this item';
  END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `characterperks`
--

CREATE TABLE `characterperks` (
  `char_id` int(11) NOT NULL,
  `perk_id` int(11) NOT NULL,
  `unlocked` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `characterperks`
--

INSERT INTO `characterperks` (`char_id`, `perk_id`, `unlocked`) VALUES
(10, 1, 0),
(10, 2, 0),
(10, 3, 0),
(10, 4, 0),
(10, 5, 0),
(10, 6, 0),
(10, 7, 0),
(10, 8, 0),
(11, 1, 1),
(11, 2, 0),
(11, 3, 0),
(11, 4, 0),
(11, 5, 0),
(11, 6, 0),
(11, 7, 0),
(11, 8, 0),
(13, 1, 0),
(13, 2, 0),
(13, 3, 0),
(13, 4, 0),
(13, 5, 0),
(13, 6, 0),
(13, 7, 0),
(13, 8, 0),
(15, 1, 1),
(15, 2, 1),
(15, 3, 0),
(15, 4, 0),
(15, 5, 0),
(15, 6, 0),
(15, 7, 0),
(15, 8, 0);

-- --------------------------------------------------------

--
-- Table structure for table `characters`
--

CREATE TABLE `characters` (
  `char_id` int(11) NOT NULL,
  `player_id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `race_id` int(11) NOT NULL,
  `level` int(11) DEFAULT 1,
  `exp` int(11) DEFAULT 0,
  `hp` int(11) DEFAULT 100,
  `magicka` int(11) DEFAULT 100,
  `stamina` int(11) DEFAULT 100,
  `carry_weight` int(11) DEFAULT 100,
  `defense` int(11) DEFAULT 0,
  `perk_points` int(11) DEFAULT 0,
  `status_points` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `characters`
--

INSERT INTO `characters` (`char_id`, `player_id`, `name`, `race_id`, `level`, `exp`, `hp`, `magicka`, `stamina`, `carry_weight`, `defense`, `perk_points`, `status_points`) VALUES
(8, 9, 'eg007', 4, 20, 0, 100, 100, 100, 100, 0, 18, 180),
(10, 8, 'user15572310', 1, 20, 0, 116, 118, 118, 105, 0, 37, 138),
(11, 8, 'eg007', 1, 14, 0, 105, 106, 109, 100, 0, 12, 110),
(13, 10, 'Sunnoy', 1, 1, 0, 100, 100, 100, 100, 0, 0, 0),
(15, 10, 'Platuna', 1, 4, 0, 104, 112, 110, 105, 0, 1, 4);

-- --------------------------------------------------------

--
-- Table structure for table `characterskills`
--

CREATE TABLE `characterskills` (
  `char_id` int(11) NOT NULL,
  `skill_id` int(11) NOT NULL,
  `skill_level` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `characterskills`
--

INSERT INTO `characterskills` (`char_id`, `skill_id`, `skill_level`) VALUES
(10, 1, 6),
(10, 2, 5),
(10, 3, 0),
(10, 4, 0),
(10, 5, 0),
(10, 6, 0),
(10, 7, 0),
(11, 1, 4),
(11, 2, 3),
(11, 3, 2),
(11, 4, 0),
(11, 5, 0),
(11, 6, 0),
(11, 7, 1),
(13, 1, 0),
(13, 2, 0),
(13, 3, 0),
(13, 4, 0),
(13, 5, 0),
(13, 6, 0),
(13, 7, 0),
(15, 1, 5),
(15, 2, 2),
(15, 3, 3),
(15, 4, 1),
(15, 5, 1),
(15, 6, 0),
(15, 7, 0);

-- --------------------------------------------------------

--
-- Table structure for table `items`
--

CREATE TABLE `items` (
  `item_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `slot_type_id` int(11) NOT NULL,
  `req_level` int(11) DEFAULT 1,
  `is_bound` tinyint(1) DEFAULT 0,
  `durability` int(11) DEFAULT 100,
  `atk` int(11) DEFAULT 0,
  `defense` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `items`
--

INSERT INTO `items` (`item_id`, `name`, `slot_type_id`, `req_level`, `is_bound`, `durability`, `atk`, `defense`) VALUES
(101, 'Iron Sword', 1, 1, 0, 100, 5, 0),
(102, 'Steel Sword', 1, 3, 0, 100, 8, 0),
(103, 'Ebony Sword', 1, 5, 0, 100, 12, 0),
(201, 'Iron Helmet', 2, 1, 0, 100, 0, 3),
(202, 'Steel Helmet', 2, 3, 0, 100, 0, 5),
(203, 'Dragonbone Helmet', 2, 5, 0, 100, 0, 8),
(301, 'Iron Armor', 3, 1, 0, 100, 0, 8),
(302, 'Steel Armor', 3, 3, 0, 100, 0, 12),
(303, 'Ebony Armor', 3, 5, 0, 100, 0, 18),
(401, 'Iron Boots', 4, 1, 0, 100, 0, 2),
(402, 'Steel Boots', 4, 3, 0, 100, 0, 3),
(403, 'Dragon Boots', 4, 5, 0, 100, 0, 5),
(501, 'Gold Ring', 5, 1, 0, 100, 1, 1),
(502, 'Silver Ring', 5, 2, 0, 100, 2, 1),
(601, 'Amulet of Health', 6, 4, 0, 100, 0, 0),
(701, 'Iron Shield', 7, 1, 0, 100, 0, 5),
(702, 'Steel Shield', 7, 3, 0, 100, 0, 8);

-- --------------------------------------------------------

--
-- Table structure for table `leveltable`
--

CREATE TABLE `leveltable` (
  `level` int(11) NOT NULL,
  `min_exp` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `leveltable`
--

INSERT INTO `leveltable` (`level`, `min_exp`) VALUES
(1, 0),
(2, 100),
(3, 300),
(4, 600),
(5, 1000),
(6, 1500),
(7, 2100),
(8, 2800),
(9, 3600),
(10, 4500);

-- --------------------------------------------------------

--
-- Table structure for table `perks`
--

CREATE TABLE `perks` (
  `perk_id` int(11) NOT NULL,
  `perk_name` varchar(50) NOT NULL,
  `skill_id` int(11) NOT NULL,
  `required_level` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `perks`
--

INSERT INTO `perks` (`perk_id`, `perk_name`, `skill_id`, `required_level`) VALUES
(1, 'Armsman', 1, 1),
(2, 'Fighting Stance', 1, 5),
(3, 'Barbarian', 2, 1),
(4, 'Overdraw', 3, 1),
(5, 'Destruction Dual Casting', 4, 10),
(6, 'Novice Restoration', 5, 1),
(7, 'Alchemist', 6, 1),
(8, 'Backstab', 7, 1);

-- --------------------------------------------------------

--
-- Table structure for table `players`
--

CREATE TABLE `players` (
  `player_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `players`
--

INSERT INTO `players` (`player_id`, `username`, `email`, `is_active`) VALUES
(8, 'PlatunaV2', 'phutcharapon_su67@live.rmutl.ac.th', 1),
(9, 'egg', 'egg@gmail.com', 1),
(10, 'B1', 'B1@gmail.com', 1);

-- --------------------------------------------------------

--
-- Table structure for table `races`
--

CREATE TABLE `races` (
  `race_id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `base_STR` int(11) DEFAULT 0,
  `base_AGI` int(11) DEFAULT 0,
  `base_INT` int(11) DEFAULT 0,
  `base_VIT` int(11) DEFAULT 0,
  `base_DEX` int(11) DEFAULT 0,
  `base_LUK` int(11) DEFAULT 0,
  `bonus_hp` int(11) DEFAULT 0,
  `bonus_magicka` int(11) DEFAULT 0,
  `bonus_stamina` int(11) DEFAULT 0,
  `bonus_defense` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `races`
--

INSERT INTO `races` (`race_id`, `name`, `description`, `base_STR`, `base_AGI`, `base_INT`, `base_VIT`, `base_DEX`, `base_LUK`, `bonus_hp`, `bonus_magicka`, `bonus_stamina`, `bonus_defense`) VALUES
(1, 'Nord', 'Strong warrior race', 8, 6, 4, 7, 5, 3, 0, 0, 0, 0),
(2, 'Breton', 'Magical race', 5, 5, 8, 5, 5, 4, 0, 0, 0, 0),
(3, 'Redguard', 'Agile and skilled in combat', 7, 7, 5, 6, 6, 3, 0, 0, 0, 0),
(4, 'Khajiit', 'Stealthy cat-like race', 5, 8, 5, 5, 7, 4, 0, 0, 0, 0),
(5, 'Argonian', 'Amphibious and sneaky', 6, 7, 4, 6, 6, 5, 0, 0, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `skills`
--

CREATE TABLE `skills` (
  `skill_id` int(11) NOT NULL,
  `skill_name` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `skills`
--

INSERT INTO `skills` (`skill_id`, `skill_name`) VALUES
(1, 'One-Handed'),
(2, 'Two-Handed'),
(3, 'Archery'),
(4, 'Destruction'),
(5, 'Restoration'),
(6, 'Alchemy'),
(7, 'Sneak');

-- --------------------------------------------------------

--
-- Table structure for table `slottypes`
--

CREATE TABLE `slottypes` (
  `slot_type_id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `max_items` int(11) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `slottypes`
--

INSERT INTO `slottypes` (`slot_type_id`, `name`, `max_items`) VALUES
(1, 'Weapon', 1),
(2, 'Helmet', 1),
(3, 'Armor', 1),
(4, 'Boots', 1),
(5, 'Ring', 2),
(6, 'Amulet', 1),
(7, 'Shield', 1);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `characterequip`
--
ALTER TABLE `characterequip`
  ADD PRIMARY KEY (`char_equip_id`),
  ADD KEY `item_id` (`item_id`),
  ADD KEY `idx_equip_char` (`char_id`),
  ADD KEY `idx_equip_slot` (`slot_type_id`);

--
-- Indexes for table `characterperks`
--
ALTER TABLE `characterperks`
  ADD PRIMARY KEY (`char_id`,`perk_id`),
  ADD KEY `perk_id` (`perk_id`);

--
-- Indexes for table `characters`
--
ALTER TABLE `characters`
  ADD PRIMARY KEY (`char_id`),
  ADD UNIQUE KEY `player_id` (`player_id`,`name`),
  ADD KEY `race_id` (`race_id`),
  ADD KEY `idx_char_player` (`player_id`);

--
-- Indexes for table `characterskills`
--
ALTER TABLE `characterskills`
  ADD PRIMARY KEY (`char_id`,`skill_id`),
  ADD KEY `skill_id` (`skill_id`);

--
-- Indexes for table `items`
--
ALTER TABLE `items`
  ADD PRIMARY KEY (`item_id`),
  ADD KEY `fk_slot_type` (`slot_type_id`);

--
-- Indexes for table `leveltable`
--
ALTER TABLE `leveltable`
  ADD PRIMARY KEY (`level`);

--
-- Indexes for table `perks`
--
ALTER TABLE `perks`
  ADD PRIMARY KEY (`perk_id`),
  ADD KEY `skill_id` (`skill_id`);

--
-- Indexes for table `players`
--
ALTER TABLE `players`
  ADD PRIMARY KEY (`player_id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `races`
--
ALTER TABLE `races`
  ADD PRIMARY KEY (`race_id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indexes for table `skills`
--
ALTER TABLE `skills`
  ADD PRIMARY KEY (`skill_id`);

--
-- Indexes for table `slottypes`
--
ALTER TABLE `slottypes`
  ADD PRIMARY KEY (`slot_type_id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `characterequip`
--
ALTER TABLE `characterequip`
  MODIFY `char_equip_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `characters`
--
ALTER TABLE `characters`
  MODIFY `char_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `items`
--
ALTER TABLE `items`
  MODIFY `item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=703;

--
-- AUTO_INCREMENT for table `perks`
--
ALTER TABLE `perks`
  MODIFY `perk_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `players`
--
ALTER TABLE `players`
  MODIFY `player_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `races`
--
ALTER TABLE `races`
  MODIFY `race_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `skills`
--
ALTER TABLE `skills`
  MODIFY `skill_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `slottypes`
--
ALTER TABLE `slottypes`
  MODIFY `slot_type_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `characterequip`
--
ALTER TABLE `characterequip`
  ADD CONSTRAINT `characterequip_ibfk_1` FOREIGN KEY (`char_id`) REFERENCES `characters` (`char_id`),
  ADD CONSTRAINT `characterequip_ibfk_2` FOREIGN KEY (`slot_type_id`) REFERENCES `slottypes` (`slot_type_id`),
  ADD CONSTRAINT `characterequip_ibfk_3` FOREIGN KEY (`item_id`) REFERENCES `items` (`item_id`);

--
-- Constraints for table `characterperks`
--
ALTER TABLE `characterperks`
  ADD CONSTRAINT `characterperks_ibfk_1` FOREIGN KEY (`char_id`) REFERENCES `characters` (`char_id`),
  ADD CONSTRAINT `characterperks_ibfk_2` FOREIGN KEY (`perk_id`) REFERENCES `perks` (`perk_id`);

--
-- Constraints for table `characters`
--
ALTER TABLE `characters`
  ADD CONSTRAINT `characters_ibfk_1` FOREIGN KEY (`player_id`) REFERENCES `players` (`player_id`),
  ADD CONSTRAINT `characters_ibfk_2` FOREIGN KEY (`race_id`) REFERENCES `races` (`race_id`);

--
-- Constraints for table `characterskills`
--
ALTER TABLE `characterskills`
  ADD CONSTRAINT `characterskills_ibfk_1` FOREIGN KEY (`char_id`) REFERENCES `characters` (`char_id`),
  ADD CONSTRAINT `characterskills_ibfk_2` FOREIGN KEY (`skill_id`) REFERENCES `skills` (`skill_id`);

--
-- Constraints for table `items`
--
ALTER TABLE `items`
  ADD CONSTRAINT `fk_slot_type` FOREIGN KEY (`slot_type_id`) REFERENCES `slottypes` (`slot_type_id`),
  ADD CONSTRAINT `items_ibfk_1` FOREIGN KEY (`slot_type_id`) REFERENCES `slottypes` (`slot_type_id`);

--
-- Constraints for table `perks`
--
ALTER TABLE `perks`
  ADD CONSTRAINT `perks_ibfk_1` FOREIGN KEY (`skill_id`) REFERENCES `skills` (`skill_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
