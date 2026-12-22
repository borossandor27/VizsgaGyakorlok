-- Éttermi rendelések – vizsgagyakorló adatbázis
SET NAMES utf8mb4;
CREATE DATABASE IF NOT EXISTS `etterem_vizsga` CHARACTER SET utf8mb4 COLLATE utf8mb4_hungarian_ci;
USE `etterem_vizsga`;

DROP TABLE IF EXISTS `tetel`;
DROP TABLE IF EXISTS `etel`;

CREATE TABLE `etel` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `etel` VARCHAR(255) NOT NULL,
  `kategoria` VARCHAR(255) NOT NULL,
  `ar` INT NOT NULL,
  `kep` VARCHAR(255) NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

INSERT INTO `etel` (`id`, `etel`, `kategoria`, `ar`, `kep`) VALUES
(1, 'Somlói galuska', 'Desszertek', 1290, 'Somlói galuska.png'),
(2, 'Somlói deluxe', 'Desszertek', 1490, 'Somlói deluxe.png'),
(3, 'Palacsinta', 'Desszertek', 890, 'Palacsinta.png'),
(4, 'Gulyásleves', 'Előételek', 1890, 'Gulyásleves.png'),
(5, 'Gulyásleves extra', 'Előételek', 2090, 'Gulyásleves extra.png'),
(6, 'Rántott sajt', 'Főételek', 2290, 'Rántott sajt.png'),
(7, 'Rántott sajt dupla', 'Főételek', 2590, 'Rántott sajt dupla.png'),
(8, 'Rántott csirke', 'Frissensült ételek', 2390, 'Rántott csirke.png'),
(9, 'Sült krumpli', 'Frissensült ételek', 1290, 'Sült krumpli.png'),
(10, 'Ásványvíz', 'Italok', 490, 'Ásványvíz.png'),
(11, 'Szódavíz', 'Italok', 390, 'Szódavíz.png'),
(12, 'Cola', 'Italok', 690, 'Cola.png'),
(13, 'Narancslé', 'Italok', 790, 'Narancslé.png'),
(14, 'Halászlé', 'Levesek', 2490, 'Halászlé.png'),
(15, 'Cézár saláta', 'Saláták', 2190, 'Cézár saláta.png'),
(16, 'Töltött paprika', 'Vega ételek', 1990, 'Töltött paprika.png');

CREATE TABLE `tetel` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `asztal` INT NOT NULL,
  `etel_id` INT NOT NULL,
  `mennyiseg` INT NOT NULL,
  `allapot` VARCHAR(255) NOT NULL,
  `idopont` DATETIME NOT NULL,
  FOREIGN KEY (`etel_id`) REFERENCES `etel` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

INSERT INTO `tetel` (`id`, `asztal`, `etel_id`, `mennyiseg`, `allapot`, `idopont`) VALUES
(1, 1, 4, 1, 'folyamatban', '2025-06-28 14:22:17'),
(2, 1, 10, 1, 'folyamatban', '2025-06-28 14:22:17'),
(3, 2, 1, 1, 'elkészült', '2025-06-28 14:22:17'),
(4, 2, 6, 1, 'elkészült', '2025-06-28 14:22:17'),
(5, 2, 10, 1, 'elkészült', '2025-06-28 14:22:17'),
(6, 3, 6, 1, 'fizetve', '2025-06-28 14:22:17'),
(7, 3, 10, 1, 'fizetve', '2025-06-28 14:22:17'),
(8, 1, 5, 1, 'folyamatban', '2025-06-28 16:50:36'),
(9, 2, 2, 1, 'elkészült', '2025-06-28 16:50:36'),
(10, 2, 7, 1, 'elkészült', '2025-06-28 16:50:36'),
(11, 3, 11, 2, 'fizetve', '2025-06-28 16:50:36'),
(12, 1, 4, 1, 'folyamatban', '2025-06-28 12:22:17'),
(13, 1, 10, 1, 'folyamatban', '2025-06-28 12:22:17'),
(14, 2, 1, 1, 'elkészült', '2025-06-28 12:22:17'),
(15, 2, 6, 1, 'elkészült', '2025-06-28 12:22:17'),
(16, 2, 10, 1, 'elkészült', '2025-06-28 12:22:17'),
(17, 3, 6, 1, 'fizetve', '2025-06-28 12:22:17'),
(18, 3, 10, 1, 'fizetve', '2025-06-28 12:22:17'),
(19, 1, 5, 1, 'folyamatban', '2025-06-28 14:50:36'),
(20, 2, 2, 1, 'elkészült', '2025-06-28 14:50:36'),
(21, 2, 7, 1, 'elkészült', '2025-06-28 14:50:36'),
(22, 3, 11, 2, 'fizetve', '2025-06-28 14:50:36'),
(23, 1, 4, 1, 'folyamatban', '2025-06-28 12:22:17'),
(24, 1, 10, 1, 'folyamatban', '2025-06-28 12:22:17'),
(25, 2, 1, 1, 'elkészült', '2025-06-28 12:22:17'),
(26, 2, 6, 1, 'elkészült', '2025-06-28 12:22:17'),
(27, 2, 10, 1, 'elkészült', '2025-06-28 12:22:17'),
(28, 3, 6, 1, 'fizetve', '2025-06-28 12:22:17'),
(29, 3, 10, 1, 'fizetve', '2025-06-28 12:22:17'),
(30, 1, 5, 1, 'folyamatban', '2025-06-28 14:50:36'),
(31, 2, 2, 1, 'elkészült', '2025-06-28 14:50:36'),
(32, 2, 7, 1, 'elkészült', '2025-06-28 14:50:36'),
(33, 3, 11, 2, 'fizetve', '2025-06-28 14:50:36'),
(34, 4, 12, 1, 'folyamatban', '2025-06-29 13:15:00'),
(35, 4, 15, 1, 'folyamatban', '2025-06-29 13:15:00'),
(36, 4, 8, 1, 'elkészült', '2025-06-29 13:30:00'),
(37, 4, 9, 1, 'elkészült', '2025-06-29 13:30:00'),
(38, 5, 13, 1, 'fizetve', '2025-06-29 14:00:00'),
(39, 5, 16, 1, 'fizetve', '2025-06-29 14:00:00'),
(40, 5, 11, 1, 'folyamatban', '2025-06-29 14:20:00'),
(41, 5, 14, 1, 'folyamatban', '2025-06-29 14:20:00'),
(42, 6, 3, 2, 'elkészült', '2025-06-29 15:00:00'),
(43, 6, 10, 1, 'elkészült', '2025-06-29 15:00:00');
