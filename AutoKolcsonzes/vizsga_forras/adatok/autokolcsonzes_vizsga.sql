-- Autókölcsönzés – vizsgagyakorló adatbázis
SET NAMES utf8mb4;
CREATE DATABASE IF NOT EXISTS `autokolcsonzes_vizsga` CHARACTER SET utf8mb4 COLLATE utf8mb4_hungarian_ci;
USE `autokolcsonzes_vizsga`;

DROP TABLE IF EXISTS `kolcsonzes`;
DROP TABLE IF EXISTS `auto`;

CREATE TABLE `auto` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `rendszam` VARCHAR(255) NOT NULL,
  `marka` VARCHAR(255) NOT NULL,
  `modell` VARCHAR(255) NOT NULL,
  `napi_dij` INT NOT NULL,
  `kep` VARCHAR(255) NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

INSERT INTO `auto` (`id`, `rendszam`, `marka`, `modell`, `napi_dij`, `kep`) VALUES
(1, 'AA-AB-123', 'Volkswagen', 'Golf 8', 18000, 'volkswagen.png'),
(2, 'AA-CD-456', 'Toyota', 'Corolla', 22000, 'toyota.png'),
(3, 'AE-BC-789', 'Tesla', 'Model 3', 45000, 'tesla.png'),
(4, 'AA-ZZ-999', 'Ford', 'Transit', 25000, 'ford.png'),
(5, 'AE-XX-111', 'BMW', 'X5', 55000, 'bmw.png'),
(6, 'AA-EE-222', 'Fiat', '500e', 15000, 'fiat.png'),
(7, 'AA-FF-333', 'Skoda', 'Octavia', 19500, 'skoda.png');

CREATE TABLE `kolcsonzes` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `ugyfel` VARCHAR(255) NOT NULL,
  `auto_id` INT NOT NULL,
  `mettol` DATE NOT NULL,
  `meddig` DATE NOT NULL,
  FOREIGN KEY (`auto_id`) REFERENCES `auto` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

INSERT INTO `kolcsonzes` (`id`, `ugyfel`, `auto_id`, `mettol`, `meddig`) VALUES
(1, 'Kovács János', 1, '2025-01-10', '2025-01-15'),
(2, 'Nagy Andrea', 2, '2025-01-12', '2025-01-20'),
(3, 'Tóth Péter', 3, '2025-02-01', '2025-02-05'),
(4, 'Szabó Zoltán', 4, '2025-02-10', '2025-02-12'),
(5, 'Kiss Mária', 5, '2025-03-05', '2025-03-10'),
(6, 'Nagy Andrea', 6, '2025-03-15', '2025-03-18'),
(7, 'Tóth Péter', 7, '2025-04-01', '2025-04-07'),
(8, 'Szabó Zoltán', 1, '2025-04-10', '2025-04-15'),
(9, 'Kiss Mária', 2, '2025-05-20', '2025-05-25'),
(10, 'Kovács János', 3, '2025-06-01', '2025-06-10'),
(11, 'Nagy Andrea', 4, '2025-06-12', '2025-06-15'),
(12, 'Tóth Péter', 5, '2025-07-05', '2025-07-12'),
(13, 'Szabó Zoltán', 6, '2025-07-20', '2025-07-22'),
(14, 'Kiss Mária', 7, '2025-08-01', '2025-08-05'),
(15, 'Kovács János', 1, '2025-08-10', '2025-08-15'),
(16, 'Nagy Andrea', 2, '2025-09-01', '2025-09-10'),
(17, 'Tóth Péter', 3, '2025-09-15', '2025-09-20'),
(18, 'Szabó Zoltán', 4, '2025-10-05', '2025-10-08'),
(19, 'Kiss Mária', 5, '2025-10-15', '2025-10-22'),
(20, 'Kovács János', 6, '2025-11-01', '2025-11-05'),
(21, 'Nagy Andrea', 7, '2025-11-10', '2025-11-15'),
(22, 'Tóth Péter', 1, '2025-12-01', '2025-12-08'),
(23, 'Szabó Zoltán', 2, '2025-12-15', '2025-12-22'),
(24, 'Kiss Mária', 3, '2026-01-05', '2026-01-10'),
(25, 'Kovács János', 4, '2026-01-15', '2026-01-20'),
(26, 'Nagy Andrea', 5, '2026-01-25', '2026-01-30'),
(27, 'Tóth Péter', 6, '2026-02-01', '2026-02-05'),
(28, 'Szabó Zoltán', 7, '2026-02-10', '2026-02-14'),
(29, 'Kiss Mária', 1, '2026-02-15', '2026-02-18'),
(30, 'Kovács János', 2, '2026-02-16', '2026-02-20');
