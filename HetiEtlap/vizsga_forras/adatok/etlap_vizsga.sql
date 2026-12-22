-- Heti étlap – vizsgagyakorló adatbázis
SET NAMES utf8mb4;
CREATE DATABASE IF NOT EXISTS `etlap_vizsga` CHARACTER SET utf8mb4 COLLATE utf8mb4_hungarian_ci;
USE `etlap_vizsga`;

DROP TABLE IF EXISTS `etlap`;
DROP TABLE IF EXISTS `kategoria`;

CREATE TABLE `kategoria` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `kategoria` VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

INSERT INTO `kategoria` (`id`, `kategoria`) VALUES
(1, 'Leves'),
(2, 'Főétel'),
(3, 'Saláta'),
(4, 'Desszert');

CREATE TABLE `etlap` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `nev` VARCHAR(255) NOT NULL,
  `kategoria_id` INT NOT NULL,
  `datum` DATE NOT NULL,
  `ar` INT NOT NULL,
  `kaloria` INT NOT NULL,
  FOREIGN KEY (`kategoria_id`) REFERENCES `kategoria` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

INSERT INTO `etlap` (`id`, `nev`, `kategoria_id`, `datum`, `ar`, `kaloria`) VALUES
(1, 'Újházi tyúkhúsleves', 1, '2025-05-05', 620, 210),
(2, 'Sült csirkecomb rizi-bizivel', 2, '2025-05-05', 1630, 775),
(3, 'Túrórudi', 4, '2025-05-05', 500, 295),
(4, 'Babgulyás', 1, '2025-05-06', 810, 285),
(5, 'Mákos tészta', 2, '2025-05-06', 1590, 685),
(6, 'Alma', 4, '2025-05-06', 460, 205),
(7, 'Ponty halászlé', 1, '2025-05-07', 770, 360),
(8, 'Rakott burgonya', 2, '2025-05-07', 1550, 760),
(9, 'Szőlő', 4, '2025-05-07', 650, 280),
(10, 'Csontleves', 1, '2025-05-08', 730, 270),
(11, 'Bécsi szelet sült burgonyával', 2, '2025-05-08', 1510, 670),
(12, 'Uborkasaláta', 3, '2025-05-08', 580, 60),
(13, 'Tejszínes leves', 1, '2025-05-09', 690, 345),
(14, 'Borsófőzelék sült virslivel', 2, '2025-05-09', 1700, 745),
(15, 'Kókuszgolyó', 4, '2025-05-09', 570, 265),
(16, 'Meggyleves', 1, '2025-05-12', 650, 255),
(17, 'Töltött paprika rizzsel', 2, '2025-05-12', 1660, 655),
(18, 'Tejberizs', 4, '2025-05-12', 530, 340),
(19, 'Gombaleves', 1, '2025-05-13', 840, 330),
(20, 'Rántott hal krumplipürével', 2, '2025-05-13', 1620, 730),
(21, 'Banán', 4, '2025-05-13', 490, 250),
(22, 'Zöldségleves', 1, '2025-05-14', 800, 240),
(23, 'Csirkepaprikás galuskával', 2, '2025-05-14', 1580, 640),
(24, 'Narancs', 4, '2025-05-14', 450, 325),
(25, 'Húsleves cérnametélttel', 1, '2025-05-15', 760, 315),
(26, 'Sertéspörkölt nokedlivel', 2, '2025-05-15', 1540, 715),
(27, 'Gyümölcssaláta', 4, '2025-05-15', 640, 235),
(28, 'Paradicsomleves', 1, '2025-05-16', 720, 225),
(29, 'Lecsó tojással rizzsel', 2, '2025-05-16', 1500, 790),
(30, 'Almás rétes', 4, '2025-05-16', 600, 310);
