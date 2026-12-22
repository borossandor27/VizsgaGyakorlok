-- Gyümölcsök nyilvántartása – vizsgagyakorló adatbázis
SET NAMES utf8mb4;
CREATE DATABASE IF NOT EXISTS `gyumolcs_vizsga` CHARACTER SET utf8mb4 COLLATE utf8mb4_hungarian_ci;
USE `gyumolcs_vizsga`;

DROP TABLE IF EXISTS `szallitmany`;
DROP TABLE IF EXISTS `gyumolcs`;

CREATE TABLE `gyumolcs` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `nev` VARCHAR(255) NOT NULL,
  `nev_eng` VARCHAR(255) NOT NULL,
  `kep` VARCHAR(255) NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

INSERT INTO `gyumolcs` (`id`, `nev`, `nev_eng`, `kep`) VALUES
(1, 'Alma', 'apple', 'apple.png'),
(2, 'Avokádó', 'avocado', 'avocado.png'),
(3, 'Kókuszdió', 'coconut', 'coconut.png'),
(4, 'Guava', 'guava', 'guava.png'),
(5, 'Mézbogyó', 'mamoncillo', 'limoncillo.png'),
(6, 'Nagy szapota', 'mamey_sapote', 'mamey_sapote.png'),
(7, 'Mangó', 'mango', 'mango.png'),
(8, 'Arany alma', 'manzana_de_oro', 'manzana_de_aro.png'),
(9, 'Papaya', 'papaya', 'papaya.png'),
(10, 'Passiógyümölcs', 'passion_fruit', 'passion_fruit.png'),
(11, 'Ananász', 'pineapple', 'pineapple.png'),
(12, 'Sárkánygyümölcs', 'pitaya', 'pitaya.png'),
(13, 'Főzőbanán', 'plantain', 'plantain.png'),
(14, 'Tüskés annóna', 'soursop', 'soursop.png'),
(15, 'Csillaggyümölcs', 'starfruit', 'starfruit.png'),
(16, 'Tamarind', 'tamarind', 'tamarind.png');

CREATE TABLE `szallitmany` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `gyumolcs_id` INT NOT NULL,
  `mennyiseg` INT NOT NULL,
  `egysegar` INT NOT NULL,
  `erkezett` DATE NOT NULL,
  FOREIGN KEY (`gyumolcs_id`) REFERENCES `gyumolcs` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

INSERT INTO `szallitmany` (`id`, `gyumolcs_id`, `mennyiseg`, `egysegar`, `erkezett`) VALUES
(1, 1, 120, 199, '2026-01-10'),
(2, 2, 45, 799, '2026-01-12'),
(3, 3, 30, 999, '2026-01-15'),
(4, 4, 60, 649, '2026-01-18'),
(5, 5, 25, 899, '2026-01-20'),
(6, 6, 15, 1299, '2026-01-22'),
(7, 7, 80, 499, '2026-01-25'),
(8, 8, 10, 1999, '2026-01-27'),
(9, 9, 55, 559, '2026-01-28'),
(10, 10, 40, 699, '2026-01-30'),
(11, 11, 90, 459, '2026-02-02'),
(12, 12, 35, 1099, '2026-02-04'),
(13, 13, 70, 299, '2026-02-06'),
(14, 14, 20, 1399, '2026-02-08'),
(15, 15, 50, 749, '2026-02-10'),
(16, 16, 65, 399, '2026-02-12'),
(17, 1, 80, 189, '2026-02-15'),
(18, 1, 150, 209, '2026-03-05'),
(19, 2, 30, 829, '2026-02-18'),
(20, 2, 60, 789, '2026-03-10'),
(21, 7, 100, 479, '2026-02-20'),
(22, 7, 120, 519, '2026-03-12'),
(23, 9, 40, 549, '2026-02-22'),
(24, 9, 70, 579, '2026-03-08'),
(25, 11, 60, 449, '2026-02-25'),
(26, 11, 110, 469, '2026-03-15'),
(27, 13, 90, 289, '2026-02-28'),
(28, 13, 140, 309, '2026-03-18'),
(29, 15, 25, 769, '2026-02-27'),
(30, 15, 40, 729, '2026-03-20'),
(31, 16, 50, 389, '2026-03-01'),
(32, 16, 90, 419, '2026-03-22');
