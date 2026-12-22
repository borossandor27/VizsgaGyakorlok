-- Képgaléria – vizsgagyakorló adatbázis
SET NAMES utf8mb4;
CREATE DATABASE IF NOT EXISTS `galeria_vizsga` CHARACTER SET utf8mb4 COLLATE utf8mb4_hungarian_ci;
USE `galeria_vizsga`;

DROP TABLE IF EXISTS `festmeny`;
DROP TABLE IF EXISTS `festo`;

CREATE TABLE `festo` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `festo` VARCHAR(255) NOT NULL,
  `szuletett` INT NOT NULL,
  `meghalt` INT NOT NULL,
  `nemzetiseg` VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

INSERT INTO `festo` (`id`, `festo`, `szuletett`, `meghalt`, `nemzetiseg`) VALUES
(1, 'Leonardo da Vinci', 1452, 1519, 'olasz'),
(2, 'Vincent van Gogh', 1853, 1890, 'holland'),
(3, 'Edvard Munch', 1863, 1944, 'norvég'),
(4, 'Johannes Vermeer', 1632, 1675, 'holland'),
(5, 'Salvador Dalí', 1904, 1989, 'spanyol'),
(6, 'Pablo Picasso', 1881, 1973, 'spanyol'),
(7, 'Claude Monet', 1840, 1926, 'francia'),
(8, 'Raffaello Santi', 1483, 1520, 'olasz'),
(9, 'Sandro Botticelli', 1445, 1510, 'olasz');

CREATE TABLE `festmeny` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `cim` VARCHAR(255) NOT NULL,
  `festo_id` INT NOT NULL,
  `ev` INT NOT NULL,
  `szelesseg` INT NOT NULL,
  `magassag` INT NOT NULL,
  `statusz` VARCHAR(255) NOT NULL,
  `kep` VARCHAR(255) NULL,
  FOREIGN KEY (`festo_id`) REFERENCES `festo` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

INSERT INTO `festmeny` (`id`, `cim`, `festo_id`, `ev`, `szelesseg`, `magassag`, `statusz`, `kep`) VALUES
(1, 'Mona Lisa', 1, 1506, 53, 77, 'kiállítva', '1.png'),
(2, 'Csillagos éj', 2, 1889, 92, 74, 'kiállítva', '2.png'),
(3, 'A sikoly', 3, 1893, 73, 91, 'kölcsönzött', '3.png'),
(4, 'Leány gyöngy fülbevalóval', 4, 1665, 39, 44, 'kiállítva', '4.png'),
(5, 'Az emlékezet állandósága', 5, 1931, 33, 24, 'tárolt', '5.png'),
(6, 'Guernica', 6, 1937, 777, 349, 'kiállítva', '6.png'),
(7, 'Vízililiomok', 7, 1906, 180, 200, 'kölcsönzött', '7.png'),
(8, 'Az utolsó vacsora', 1, 1498, 880, 460, 'tárolt', '8.png'),
(9, 'Athéni iskola', 8, 1511, 770, 500, 'kiállítva', '9.png'),
(10, 'Vénusz születése', 9, 1485, 278, 172, 'kiállítva', '10.png');
