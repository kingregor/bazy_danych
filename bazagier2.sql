-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 08, 2026 at 09:10 PM
-- Wersja serwera: 10.4.32-MariaDB
-- Wersja PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `bazagier2`
--
CREATE DATABASE IF NOT EXISTS `bazagier2` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `bazagier2`;

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `gry`
--

CREATE TABLE `gry` (
  `id_gry` int(11) NOT NULL,
  `tytul` varchar(100) DEFAULT NULL,
  `id_producenta` int(11) NOT NULL,
  `id_wydawcy` int(11) NOT NULL,
  `gatunek` varchar(50) DEFAULT NULL,
  `data_wydania` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `gry`
--

INSERT INTO `gry` (`id_gry`, `tytul`, `id_producenta`, `id_wydawcy`, `gatunek`, `data_wydania`) VALUES
(1, 'Wiedźmin 3: Dziki Gon', 1, 1, 'RPG', '2015-05-18'),
(2, 'Cyberpunk 2077', 1, 1, 'RPG', '2020-12-10'),
(3, 'Dying Light 2 Stay Human: Reloaded Edition', 2, 3, 'Akcja, Przygodowe, RPG', '2022-02-04'),
(4, 'Ghostrunner 2', 3, 4, 'Akcja, Przygodowe, Strategie', '2023-10-26'),
(5, 'The Invincible', 6, 5, 'Akcja, Przygodowe, Niezależne', '2023-11-06'),
(6, 'Frostpunk', 4, 5, 'Symulacje, Strategie', '2018-04-24'),
(7, 'Moonlighter', 7, 5, 'Akcja, Przygodowe, Niezależne', '2018-05-29'),
(8, 'Fishing Clash', 5, 2, 'Mobilne', '2017-10-12'),
(9, 'Dead Island: Riptide Definitive Edition', 2, 6, 'Akcja', '2016-05-31'),
(10, 'This War of Mine', 4, 5, 'Przygodowe, Niezależne, Symulacje', '2014-11-14'),
(11, 'Portal', 9, 8, 'Logiczne, Przygodowe', '2007-10-10'),
(12, 'Portal 2', 9, 8, 'Logiczne, Przygodowe', '2011-04-19'),
(13, 'Half-Life 2', 9, 8, 'Akcja, FPS', '2004-11-16'),
(14, 'Half-Life 2: Episode One', 9, 8, 'Akcja, FPS', '2006-06-01'),
(15, 'Half-Life 2: Episode Two', 9, 8, 'Akcja, FPS', '2007-10-10'),
(16, 'Left 4 Dead 2', 9, 8, 'Akcja, FPS, Horror', '2009-11-17'),
(17, 'Team Fortress 2', 9, 8, 'Akcja, FPS', '2007-10-10'),
(18, 'Half-Life: Alyx', 9, 8, 'Akcja, FPS', '2020-03-23'),
(19, 'Bastion', 10, 9, 'Akcja, RPG', '2011-08-16'),
(20, 'Transistor', 10, 9, 'Akcja, RPG', '2014-05-20'),
(21, 'Pyre', 10, 9, 'RPG, Sportowe', '2017-07-25'),
(22, 'Hades', 10, 9, 'Akcja, RPG, Roguelike', '2020-09-17'),
(23, 'Baldur\'s Gate 3', 11, 7, 'RPG, Turowe', '2023-08-03'),
(24, 'Divinity: Original Sin 2', 11, 7, 'RPG, Turowe', '2017-09-14'),
(25, 'Hollow Knight', 12, 10, 'Akcja, Platformowe, Metroidvania', '2017-02-24'),
(26, 'Stardew Valley', 13, 11, 'Symulacje, RPG', '2016-02-26'),
(27, 'Terraria', 14, 12, 'Przygodowe, Survival, Sandbox', '2011-05-16'),
(28, 'Factorio', 15, 13, 'Symulacje, Strategie', '2020-08-14'),
(29, 'FTL: Faster Than Light', 16, 14, 'Strategie, Roguelike', '2012-09-14'),
(30, 'Into the Breach', 16, 14, 'Strategie, Turowe', '2018-02-27');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `producenci`
--

CREATE TABLE `producenci` (
  `id_producenta` int(11) NOT NULL,
  `nazwa` varchar(100) NOT NULL,
  `kraj` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `producenci`
--

INSERT INTO `producenci` (`id_producenta`, `nazwa`, `kraj`) VALUES
(1, 'CD PROJEKT RED', 'Polska'),
(2, 'Techland', 'Polska'),
(3, 'One More Level', 'Polska'),
(4, '11 bit studios', 'Polska'),
(5, 'Ten Square Games', 'Polska'),
(6, 'Starward Industries', 'Polska'),
(7, 'Digital Sun', 'Hiszpania'),
(8, 'Deep Silver', 'Austria'),
(9, 'Valve', 'Stany Zjednoczone'),
(10, 'Supergiant Games', 'Stany Zjednoczone'),
(11, 'Larian Studios', 'Belgia'),
(12, 'Team Cherry', 'Australia'),
(13, 'ConcernedApe', 'Stany Zjednoczone'),
(14, 'Re-Logic', 'Stany Zjednoczone'),
(15, 'Wube Software', 'Czechy'),
(16, 'Subset Games', 'Stany Zjednoczone');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `wydawcy`
--

CREATE TABLE `wydawcy` (
  `id_wydawcy` int(11) NOT NULL,
  `nazwa` varchar(100) NOT NULL,
  `kraj` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `wydawcy`
--

INSERT INTO `wydawcy` (`id_wydawcy`, `nazwa`, `kraj`) VALUES
(1, 'CD PROJEKT RED', 'Polska'),
(2, 'Ten Square Games', 'Polska'),
(3, 'Techland', 'Polska'),
(4, '505 Games', 'Włochy'),
(5, '11 bit studios', 'Polska'),
(6, 'Deep Silver', 'Austria'),
(7, 'Larian Studios', 'Belgia'),
(8, 'Valve', 'Stany Zjednoczone'),
(9, 'Supergiant Games', 'Stany Zjednoczone'),
(10, 'Team Cherry', 'Australia'),
(11, 'ConcernedApe', 'Stany Zjednoczone'),
(12, 'Re-Logic', 'Stany Zjednoczone'),
(13, 'Wube Software', 'Czechy'),
(14, 'Subset Games', 'Stany Zjednoczone');

--
-- Indeksy dla zrzutów tabel
--

--
-- Indeksy dla tabeli `gry`
--
ALTER TABLE `gry`
  ADD PRIMARY KEY (`id_gry`),
  ADD KEY `id_producenta` (`id_producenta`),
  ADD KEY `id_wydawcy` (`id_wydawcy`);

--
-- Indeksy dla tabeli `producenci`
--
ALTER TABLE `producenci`
  ADD PRIMARY KEY (`id_producenta`);

--
-- Indeksy dla tabeli `wydawcy`
--
ALTER TABLE `wydawcy`
  ADD PRIMARY KEY (`id_wydawcy`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `gry`
--
ALTER TABLE `gry`
  MODIFY `id_gry` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `producenci`
--
ALTER TABLE `producenci`
  MODIFY `id_producenta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `wydawcy`
--
ALTER TABLE `wydawcy`
  MODIFY `id_wydawcy` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `gry`
--
ALTER TABLE `gry`
  ADD CONSTRAINT `gry_ibfk_1` FOREIGN KEY (`id_producenta`) REFERENCES `producenci` (`id_producenta`),
  ADD CONSTRAINT `gry_ibfk_2` FOREIGN KEY (`id_wydawcy`) REFERENCES `wydawcy` (`id_wydawcy`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
