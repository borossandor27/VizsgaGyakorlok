-- Mozijegyek – vizsgagyakorló adatbázis
SET NAMES utf8mb4;
CREATE DATABASE IF NOT EXISTS `mozi_vizsga` CHARACTER SET utf8mb4 COLLATE utf8mb4_hungarian_ci;
USE `mozi_vizsga`;

DROP TABLE IF EXISTS `vetites`;
DROP TABLE IF EXISTS `film`;

CREATE TABLE `film` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `cim` VARCHAR(255) NOT NULL,
  `mufaj` VARCHAR(255) NOT NULL,
  `hossz` INT NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

INSERT INTO `film` (`id`, `cim`, `mufaj`, `hossz`) VALUES
(1, 'Dűne: Második rész', 'sci-fi', 166),
(2, 'Oppenheimer', 'dráma', 180),
(3, 'Kung Fu Panda 4', 'animáció', 94),
(4, 'Fekete Párduc', 'akció', 134),
(5, 'A kis hableány', 'mese', 135),
(6, 'Barbie', 'vígjáték', 114);

CREATE TABLE `vetites` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `film_id` INT NOT NULL,
  `idopont` DATETIME NOT NULL,
  `terem` INT NOT NULL,
  `jegyar` INT NOT NULL,
  `szabad` INT NOT NULL,
  FOREIGN KEY (`film_id`) REFERENCES `film` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

INSERT INTO `vetites` (`id`, `film_id`, `idopont`, `terem`, `jegyar`, `szabad`) VALUES
(1, 1, '2026-03-06 15:00:00', 1, 1900, 120),
(2, 2, '2026-03-06 17:30:00', 2, 2400, 73),
(3, 3, '2026-03-06 20:30:00', 3, 2900, 26),
(4, 4, '2026-03-07 15:00:00', 1, 1900, 69),
(5, 1, '2026-03-07 17:30:00', 2, 2400, 80),
(6, 5, '2026-03-07 20:30:00', 3, 2900, 33),
(7, 6, '2026-03-08 15:00:00', 1, 1900, 76),
(8, 2, '2026-03-08 17:30:00', 2, 2400, 87),
(9, 3, '2026-03-08 20:30:00', 3, 2900, 40),
(10, 1, '2026-03-09 15:00:00', 1, 1900, 83),
(11, 6, '2026-03-09 17:30:00', 2, 2400, 36),
(12, 4, '2026-03-09 20:30:00', 3, 2900, 47),
(13, 1, '2026-03-10 15:00:00', 1, 1900, 90),
(14, 2, '2026-03-10 17:30:00', 2, 2400, 43),
(15, 3, '2026-03-10 20:30:00', 3, 2900, 54),
(16, 4, '2026-03-11 15:00:00', 1, 1900, 97),
(17, 1, '2026-03-11 17:30:00', 2, 2400, 50),
(18, 5, '2026-03-11 20:30:00', 3, 2900, 3),
(19, 6, '2026-03-12 15:00:00', 1, 1900, 104),
(20, 2, '2026-03-12 17:30:00', 2, 2400, 57),
(21, 3, '2026-03-12 20:30:00', 3, 2900, 10),
(22, 1, '2026-03-13 15:00:00', 1, 1900, 111),
(23, 6, '2026-03-13 17:30:00', 2, 2400, 64),
(24, 4, '2026-03-13 20:30:00', 3, 2900, 17);
