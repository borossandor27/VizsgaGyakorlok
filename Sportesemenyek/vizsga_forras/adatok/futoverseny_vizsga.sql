-- Sportesemények – futóversenyek – vizsgagyakorló adatbázis
SET NAMES utf8mb4;
CREATE DATABASE IF NOT EXISTS `futoverseny_vizsga` CHARACTER SET utf8mb4 COLLATE utf8mb4_hungarian_ci;
USE `futoverseny_vizsga`;

DROP TABLE IF EXISTS `verseny`;
DROP TABLE IF EXISTS `helyszin`;

CREATE TABLE `helyszin` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `varos` VARCHAR(255) NOT NULL,
  `helyszin` VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

INSERT INTO `helyszin` (`id`, `varos`, `helyszin`) VALUES
(1, 'Budapest', 'Hősök tere – Városliget'),
(2, 'Siófok', 'Balatoni strand, déli főkapu'),
(3, 'Debrecen', 'Nagyerdei Stadion'),
(4, 'Pécs', 'Széchenyi tér'),
(5, 'Miskolc', 'Lillafüred, Palota Szálloda előtt'),
(6, 'Győr', 'Széchenyi István Egyetem campus');

CREATE TABLE `verseny` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `nev` VARCHAR(255) NOT NULL,
  `helyszin_id` INT NOT NULL,
  `datum` DATE NOT NULL,
  `tav_km` DOUBLE NOT NULL,
  `nevezesi_dij` INT NOT NULL,
  `max_letszam` INT NOT NULL,
  `nevezettek` INT NOT NULL,
  FOREIGN KEY (`helyszin_id`) REFERENCES `helyszin` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

INSERT INTO `verseny` (`id`, `nev`, `helyszin_id`, `datum`, `tav_km`, `nevezesi_dij`, `max_letszam`, `nevezettek`) VALUES
(1, 'Budapest Maraton', 1, '2025-10-12', 42.2, 8500, 5000, 1750),
(2, 'Balatoni Félmaraton', 2, '2025-09-06', 21.1, 5000, 2000, 2000),
(3, 'Debrecen Futófesztivál', 3, '2025-08-23', 10.0, 3200, 1500, 1215),
(4, 'Pécsi Városvédő Futás', 4, '2025-07-19', 5.0, 2500, 800, 352),
(5, 'Miskolci Hegyimaraton', 5, '2025-11-02', 42.2, 7800, 3000, 2010),
(6, 'Győri Tavaszi Futam', 6, '2025-04-27', 10.0, 2900, 1200, 1200),
(7, 'Margitszigeti Esti Kör', 1, '2025-06-13', 5.3, 2200, 900, 477),
(8, 'Városligeti Félmaraton', 1, '2025-05-18', 21.1, 5200, 2500, 1900),
(9, 'Balaton-parti Családi Futás', 2, '2025-07-05', 3.0, 1500, 1000, 390),
(10, 'Nagyerdei Terepfutás', 3, '2025-10-04', 14.5, 3600, 700, 434),
(11, 'Mecsek Trail', 4, '2025-09-20', 28.4, 6400, 600, 510),
(12, 'Bükki Csillagtúra Futás', 5, '2025-06-28', 18.7, 4300, 500, 500),
(13, 'Rába-parti Váltó', 6, '2025-08-09', 12.0, 3900, 800, 568),
(14, 'Budai Hegyek Kihívás', 1, '2025-09-28', 25.6, 5900, 650, 611),
(15, 'Óév-búcsúztató Kocogás', 1, '2025-12-31', 7.0, 2000, 1500, 855),
(16, 'Siófoki Naplemente Futás', 2, '2025-08-16', 8.0, 2700, 1100, 880),
(17, 'Cívis Maraton', 3, '2025-04-06', 42.2, 7200, 1800, 774),
(18, 'Mikulásfutás', 6, '2025-12-06', 4.0, 1800, 1000, 660);
