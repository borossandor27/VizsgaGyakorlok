-- Hidak nyilvántartása – vizsgagyakorló adatbázis
SET NAMES utf8mb4;
CREATE DATABASE IF NOT EXISTS `hid_vizsga` CHARACTER SET utf8mb4 COLLATE utf8mb4_hungarian_ci;
USE `hid_vizsga`;

DROP TABLE IF EXISTS `hid`;
DROP TABLE IF EXISTS `telepules`;

CREATE TABLE `telepules` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `telepules` VARCHAR(255) NOT NULL,
  `varmegye` VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

INSERT INTO `telepules` (`id`, `telepules`, `varmegye`) VALUES
(1, 'Budapest', 'Budapest'),
(2, 'Szolnok', 'Jász-Nagykun-Szolnok'),
(3, 'Kőröshegy', 'Somogy'),
(4, 'Dunaújváros', 'Fejér'),
(5, 'Esztergom', 'Komárom-Esztergom'),
(6, 'Szeged', 'Csongrád-Csanád');

CREATE TABLE `hid` (
  `azon` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `nev` VARCHAR(255) NOT NULL,
  `hossz` INT NOT NULL,
  `telepules_id` INT NOT NULL,
  `epites_eve` INT NOT NULL,
  FOREIGN KEY (`telepules_id`) REFERENCES `telepules` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

INSERT INTO `hid` (`azon`, `nev`, `hossz`, `telepules_id`, `epites_eve`) VALUES
(1, 'Lánchíd', 375, 1, 1849),
(2, 'Erzsébet híd', 378, 1, 1964),
(3, 'Tiszavirág híd', 556, 2, 2011),
(4, 'Kőröshegyi völgyhíd', 1872, 3, 2007),
(5, 'Megyeri híd', 1862, 1, 2008),
(6, 'Pentele híd', 1682, 4, 2007),
(7, 'Mária Valéria híd', 500, 5, 2001),
(8, 'Tisza-híd', 488, 6, 1989),
(9, 'Árpád híd', 928, 1, 1950),
(10, 'Szabadság híd', 333, 1, 1896),
(11, 'Margit híd', 607, 1, 1876),
(12, 'Petőfi híd', 514, 1, 1937),
(13, 'Rákóczi híd', 495, 1, 1995);
