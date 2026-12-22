-- Könyváruház – vizsgagyakorló adatbázis
SET NAMES utf8mb4;
CREATE DATABASE IF NOT EXISTS `konyv_vizsga` CHARACTER SET utf8mb4 COLLATE utf8mb4_hungarian_ci;
USE `konyv_vizsga`;

DROP TABLE IF EXISTS `konyv`;
DROP TABLE IF EXISTS `kiado`;

CREATE TABLE `kiado` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `kiado` VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

INSERT INTO `kiado` (`id`, `kiado`) VALUES
(1, 'Káner'),
(2, 'Európa'),
(3, 'Kossuth'),
(4, 'Móra'),
(5, 'Geopen'),
(6, 'Magvető'),
(7, 'Libri');

CREATE TABLE `konyv` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `cim` VARCHAR(255) NOT NULL,
  `szerzo` VARCHAR(255) NOT NULL,
  `kiado_id` INT NOT NULL,
  `kiadas_ev` INT NOT NULL,
  `ar` INT NOT NULL,
  `keszleten` VARCHAR(255) NOT NULL,
  `kep` VARCHAR(255) NULL,
  FOREIGN KEY (`kiado_id`) REFERENCES `kiado` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

INSERT INTO `konyv` (`id`, `cim`, `szerzo`, `kiado_id`, `kiadas_ev`, `ar`, `keszleten`, `kep`) VALUES
(1, 'A Gyűrűk Ura', 'J.R.R. Tolkien', 1, 1954, 2990, 'igen', 'borito1.jpg'),
(2, '1984', 'George Orwell', 2, 1949, 1990, 'nem', 'borito2.jpg'),
(3, 'Az alkimista', 'Paulo Coelho', 3, 1988, 1490, 'igen', 'borito3.jpg'),
(4, 'Az öreg halász és a tenger', 'Ernest Hemingway', 2, 1952, 1500, 'igen', 'oreg-halasz-hemingway.jpg'),
(5, 'A kis herceg', 'Antoine de Saint-Exupéry', 4, 1943, 1200, 'nem', 'B1352406.jpg'),
(6, 'Büszkeség és balítélet', 'Jane Austen', 2, 2022, 1800, 'igen', 'B1442941.jpg'),
(7, 'A három testőr', 'Alexandre Dumas', 2, 2023, 1990, 'nem', '120415558.jpg'),
(8, 'Kafka a tengerparton', 'Haruki Murakami', 5, 2017, 2200, 'igen', 'borito4.jpg'),
(9, 'Báró Wenckheim hazatér', 'Krasznahorkai László', 6, 2016, 2500, 'nem', 'baro-wenckheim-01-borito.jpg'),
(10, '11/22/63', 'Stephen King', 2, 2016, 7299, 'igen', '11-22-63-211861.jpg'),
(11, 'Szép új világ', 'Aldous Huxley', 2, 1932, 2100, 'nem', 'ID250-51713.jpg'),
(12, 'Az öreg halász és a tenger (új kiadás)', 'Ernest Hemingway', 7, 2020, 1500, 'igen', '6321426_4.jpg');
