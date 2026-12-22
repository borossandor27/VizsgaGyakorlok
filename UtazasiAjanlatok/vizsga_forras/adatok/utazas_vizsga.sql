-- Utazási ajánlatok – vizsgagyakorló adatbázis
SET NAMES utf8mb4;
CREATE DATABASE IF NOT EXISTS `utazas_vizsga` CHARACTER SET utf8mb4 COLLATE utf8mb4_hungarian_ci;
USE `utazas_vizsga`;

DROP TABLE IF EXISTS `csomag`;
DROP TABLE IF EXISTS `orszag`;

CREATE TABLE `orszag` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `orszag` VARCHAR(255) NOT NULL,
  `kontinens` VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

INSERT INTO `orszag` (`id`, `orszag`, `kontinens`) VALUES
(1, 'Görögország', 'Európa'),
(2, 'Olaszország', 'Európa'),
(3, 'Spanyolország', 'Európa'),
(4, 'Egyesült Arab Emírségek', 'Ázsia'),
(5, 'Csehország', 'Európa'),
(6, 'Maldív-szigetek', 'Ázsia'),
(7, 'Japán', 'Ázsia'),
(8, 'Egyiptom', 'Afrika');

CREATE TABLE `csomag` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `nev` VARCHAR(255) NOT NULL,
  `varos` VARCHAR(255) NOT NULL,
  `orszag_id` INT NOT NULL,
  `indulas` DATE NOT NULL,
  `ejszakak` INT NOT NULL,
  `ar` INT NOT NULL,
  `max_fo` INT NOT NULL,
  FOREIGN KEY (`orszag_id`) REFERENCES `orszag` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

INSERT INTO `csomag` (`id`, `nev`, `varos`, `orszag_id`, `indulas`, `ejszakak`, `ar`, `max_fo`) VALUES
(1, 'Görög nyár', 'Szantorini', 1, '2026-07-10', 7, 285000, 30),
(2, 'Toszkán körutazás', 'Firenze', 2, '2026-08-03', 5, 198000, 20),
(3, 'Barcelonai hétvége', 'Barcelona', 3, '2026-09-19', 3, 142000, 40),
(4, 'Dubaji fény', 'Dubaj', 4, '2026-11-14', 6, 520000, 15),
(5, 'Prágai városnézés', 'Prága', 5, '2026-10-04', 4, 118000, 25),
(6, 'Maldív álom', 'Malé', 6, '2026-06-28', 10, 890000, 10),
(7, 'Athéni emlékek', 'Athén', 1, '2026-05-15', 4, 164000, 30),
(8, 'Krétai pihenés', 'Heraklion', 1, '2026-08-21', 8, 312000, 45),
(9, 'Római vakáció', 'Róma', 2, '2026-04-24', 4, 156000, 35),
(10, 'Velencei karnevál', 'Velence', 2, '2026-02-13', 3, 149000, 28),
(11, 'Szicíliai kaland', 'Palermo', 2, '2026-06-12', 7, 265000, 24),
(12, 'Madridi séták', 'Madrid', 3, '2026-05-08', 4, 171000, 32),
(13, 'Mallorcai napsütés', 'Palma', 3, '2026-07-24', 7, 298000, 50),
(14, 'Tokiói cseresznyevirág', 'Tokió', 7, '2026-03-27', 9, 980000, 16),
(15, 'Kiotói templomok', 'Kiotó', 7, '2026-10-16', 8, 870000, 14),
(16, 'Piramisok földje', 'Kairó', 8, '2026-11-06', 6, 342000, 26),
(17, 'Vörös-tengeri búvárkodás', 'Hurghada', 8, '2026-09-04', 7, 274000, 40),
(18, 'Brnói kiruccanás', 'Brno', 5, '2026-04-10', 2, 69000, 40);
