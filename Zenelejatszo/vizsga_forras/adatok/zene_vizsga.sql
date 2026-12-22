-- Zenelejátszó – vizsgagyakorló adatbázis
SET NAMES utf8mb4;
CREATE DATABASE IF NOT EXISTS `zene_vizsga` CHARACTER SET utf8mb4 COLLATE utf8mb4_hungarian_ci;
USE `zene_vizsga`;

DROP TABLE IF EXISTS `zeneszam`;
DROP TABLE IF EXISTS `mufaj`;

CREATE TABLE `mufaj` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `mufaj` VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

INSERT INTO `mufaj` (`id`, `mufaj`) VALUES
(1, 'Pop'),
(2, 'Rock'),
(3, 'Alternatív rock'),
(4, 'Elektronikus');

CREATE TABLE `zeneszam` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `cim` VARCHAR(255) NOT NULL,
  `eloado` VARCHAR(255) NOT NULL,
  `hossz` INT NOT NULL,
  `mufaj_id` INT NOT NULL,
  `kiadas_ev` INT NOT NULL,
  FOREIGN KEY (`mufaj_id`) REFERENCES `mufaj` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

INSERT INTO `zeneszam` (`id`, `cim`, `eloado`, `hossz`, `mufaj_id`, `kiadas_ev`) VALUES
(1, 'Blinding Lights', 'The Weeknd', 200, 1, 2019),
(2, 'Believer', 'Imagine Dragons', 204, 2, 2017),
(3, 'Shape of You', 'Ed Sheeran', 233, 1, 2017),
(4, 'Bohemian Rhapsody', 'Queen', 354, 2, 1975),
(5, 'Billie Jean', 'Michael Jackson', 294, 1, 1982),
(6, 'Smells Like Teen Spirit', 'Nirvana', 301, 3, 1991),
(7, 'Hotel California', 'Eagles', 391, 2, 1976),
(8, 'Rolling in the Deep', 'Adele', 228, 1, 2010),
(9, 'Uptown Funk', 'Mark Ronson', 270, 1, 2014),
(10, 'Radioactive', 'Imagine Dragons', 187, 2, 2012),
(11, 'Yellow', 'Coldplay', 269, 3, 2000),
(12, 'Viva la Vida', 'Coldplay', 242, 3, 2008),
(13, 'Perfect', 'Ed Sheeran', 263, 1, 2017),
(14, 'Take On Me', 'a-ha', 225, 1, 1985),
(15, 'Numb', 'Linkin Park', 187, 3, 2003),
(16, 'In the End', 'Linkin Park', 216, 3, 2000),
(17, 'Wonderwall', 'Oasis', 259, 3, 1995),
(18, 'One More Time', 'Daft Punk', 320, 4, 2000),
(19, 'Get Lucky', 'Daft Punk', 369, 4, 2013),
(20, 'Levels', 'Avicii', 202, 4, 2011),
(21, 'Another One Bites the Dust', 'Queen', 215, 2, 1980);
