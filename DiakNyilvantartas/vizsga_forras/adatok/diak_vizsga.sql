-- Diáknyilvántartás – vizsgagyakorló adatbázis
SET NAMES utf8mb4;
CREATE DATABASE IF NOT EXISTS `diak_vizsga` CHARACTER SET utf8mb4 COLLATE utf8mb4_hungarian_ci;
USE `diak_vizsga`;

DROP TABLE IF EXISTS `jegy`;
DROP TABLE IF EXISTS `tantargy`;

CREATE TABLE `tantargy` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `tantargy` VARCHAR(255) NOT NULL,
  `tanar` VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

INSERT INTO `tantargy` (`id`, `tantargy`, `tanar`) VALUES
(1, 'Matematika', 'Horgas Csaba'),
(2, 'Fizika', 'Horgas Csaba'),
(3, 'Történelem', 'Vass Edit'),
(4, 'Magyar nyelv', 'Vass Edit'),
(5, 'Testnevelés', 'Kovács Gábor'),
(6, 'Kémia', 'Németh Ilona'),
(7, 'Biológia', 'Németh Ilona'),
(8, 'Informatika', 'Szabó László'),
(9, 'Angol', 'Molnár Krisztina'),
(10, 'Földrajz', 'Papp Tamás');

CREATE TABLE `jegy` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `diak` VARCHAR(255) NOT NULL,
  `osztaly` VARCHAR(255) NOT NULL,
  `tantargy_id` INT NOT NULL,
  `erdemjegy` INT NOT NULL,
  `datum` DATE NOT NULL,
  FOREIGN KEY (`tantargy_id`) REFERENCES `tantargy` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

INSERT INTO `jegy` (`id`, `diak`, `osztaly`, `tantargy_id`, `erdemjegy`, `datum`) VALUES
(1, 'Balogh Ádám', '10.A', 1, 5, '2024-02-01'),
(2, 'Balogh Ádám', '10.A', 1, 4, '2024-02-15'),
(3, 'Balogh Ádám', '10.A', 3, 3, '2024-02-10'),
(4, 'Csonka Beáta', '10.A', 2, 2, '2024-02-05'),
(5, 'Csonka Beáta', '10.A', 8, 5, '2024-02-20'),
(6, 'Dudás Csilla', '10.A', 4, 4, '2024-02-11'),
(7, 'Nagy Kevin', '11.B', 1, 3, '2024-02-01'),
(8, 'Nagy Kevin', '11.B', 9, 5, '2024-02-08'),
(9, 'Barna Vivien', '11.B', 10, 4, '2024-02-12'),
(10, 'Sándor Olivér', '11.B', 1, 5, '2024-04-26'),
(11, 'Oláh Laura', '11.B', 2, 1, '2024-04-23'),
(12, 'Kelemen Hanna', '10.A', 8, 4, '2024-02-12'),
(13, 'Mészáros Janka', '10.A', 1, 5, '2024-03-03'),
(14, 'Pál Márk', '11.B', 5, 1, '2024-03-31'),
(15, 'Balogh Ádám', '10.A', 7, 2, '2024-02-26'),
(16, 'Juhász Gergő', '10.A', 1, 3, '2024-05-10'),
(17, 'Veres Szonja', '11.B', 9, 4, '2024-02-02'),
(18, 'Zsigmond Tibor', '11.B', 5, 4, '2024-02-27'),
(19, 'Lakatos Imre', '10.A', 1, 5, '2024-03-11'),
(20, 'Barna Vivien', '11.B', 1, 1, '2024-02-13'),
(21, 'Lakatos Imre', '10.A', 10, 2, '2024-04-03'),
(22, 'Varga Roland', '11.B', 6, 2, '2024-02-21'),
(23, 'Sándor Olivér', '11.B', 2, 3, '2024-04-20'),
(24, 'Dudás Csilla', '10.A', 7, 4, '2024-04-10'),
(25, 'Veres Szonja', '11.B', 6, 1, '2024-02-15'),
(26, 'Fekete Dávid', '10.A', 4, 3, '2024-03-09'),
(27, 'Takács Petra', '11.B', 7, 2, '2024-04-07'),
(28, 'Varga Roland', '11.B', 7, 1, '2024-05-09'),
(29, 'Oláh Laura', '11.B', 7, 1, '2024-04-29'),
(30, 'Rácz Nóra', '11.B', 5, 2, '2024-04-08'),
(31, 'Varga Roland', '11.B', 7, 2, '2024-04-30'),
(32, 'Oláh Laura', '11.B', 7, 3, '2024-04-29'),
(33, 'Rácz Nóra', '11.B', 4, 1, '2024-02-09'),
(34, 'Oláh Laura', '11.B', 6, 1, '2024-04-24'),
(35, 'Rácz Nóra', '11.B', 8, 3, '2024-05-07'),
(36, 'Sándor Olivér', '11.B', 4, 1, '2024-03-10'),
(37, 'Oláh Laura', '11.B', 9, 1, '2024-04-27'),
(38, 'Pál Márk', '11.B', 6, 1, '2024-03-08'),
(39, 'Oláh Laura', '11.B', 4, 3, '2024-02-01'),
(40, 'Rácz Nóra', '11.B', 5, 3, '2024-02-11'),
(41, 'Sándor Olivér', '11.B', 5, 3, '2024-04-21'),
(42, 'Takács Petra', '11.B', 4, 3, '2024-05-01'),
(43, 'Pál Márk', '11.B', 4, 2, '2024-02-15'),
(44, 'Oláh Laura', '11.B', 9, 2, '2024-02-16'),
(45, 'Nagy Kevin', '11.B', 8, 3, '2024-02-04'),
(46, 'Rácz Nóra', '11.B', 6, 1, '2024-03-10'),
(47, 'Varga Roland', '11.B', 9, 1, '2024-05-07'),
(48, 'Nagy Kevin', '11.B', 9, 1, '2024-03-08'),
(49, 'Veres Szonja', '11.B', 9, 2, '2024-03-10'),
(50, 'Varga Roland', '11.B', 4, 3, '2024-03-08'),
(51, 'Varga Roland', '11.B', 5, 3, '2024-05-24'),
(52, 'Sándor Olivér', '11.B', 8, 3, '2024-04-07'),
(53, 'Veres Szonja', '11.B', 5, 2, '2024-04-26'),
(54, 'Veres Szonja', '11.B', 8, 1, '2024-05-03'),
(55, 'Varga Roland', '11.B', 7, 1, '2024-05-03'),
(56, 'Nagy Kevin', '11.B', 4, 1, '2024-05-29'),
(57, 'Oláh Laura', '11.B', 8, 2, '2024-04-29'),
(58, 'Rácz Nóra', '11.B', 4, 3, '2024-03-29'),
(59, 'Sándor Olivér', '11.B', 7, 1, '2024-04-18'),
(60, 'Pál Márk', '11.B', 7, 3, '2024-03-31'),
(61, 'Nagy Kevin', '11.B', 7, 3, '2024-04-22'),
(62, 'Takács Petra', '11.B', 7, 2, '2024-03-06');
