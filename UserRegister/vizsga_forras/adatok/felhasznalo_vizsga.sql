-- Felhasználó-nyilvántartás – vizsgagyakorló adatbázis
SET NAMES utf8mb4;
CREATE DATABASE IF NOT EXISTS `felhasznalo_vizsga` CHARACTER SET utf8mb4 COLLATE utf8mb4_hungarian_ci;
USE `felhasznalo_vizsga`;

DROP TABLE IF EXISTS `felhasznalo`;
DROP TABLE IF EXISTS `varos`;

CREATE TABLE `varos` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `varos` VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

INSERT INTO `varos` (`id`, `varos`) VALUES
(1, 'Budapest'),
(2, 'Debrecen'),
(3, 'Szeged'),
(4, 'Pécs'),
(5, 'Győr'),
(6, 'Miskolc');

CREATE TABLE `felhasznalo` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `nev` VARCHAR(255) NOT NULL,
  `email` VARCHAR(255) NOT NULL,
  `szuletett` DATE NOT NULL,
  `varos_id` INT NOT NULL,
  FOREIGN KEY (`varos_id`) REFERENCES `varos` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

INSERT INTO `felhasznalo` (`id`, `nev`, `email`, `szuletett`, `varos_id`) VALUES
(1, 'Kovács János', 'janos.kovacs@email.hu', '1985-05-12', 1),
(2, 'Nagy Erzsébet', 'erzsi.nagy@webmail.hu', '1992-03-24', 2),
(3, 'Tóth Gábor', 'gabor.toth@provider.com', '1978-11-02', 1),
(4, 'Kiss Dóra', 'dora.kiss@freemail.hu', '1995-07-15', 3),
(5, 'Molnár Péter', 'peter.molnar@ceg.hu', '1988-01-30', 4),
(6, 'Szabó Anna', 'anna.szabo@teszt.hu', '2000-09-10', 1),
(7, 'Farkas Balázs', 'balazs.farkas@email.hu', '1982-06-21', 5),
(8, 'Horváth Katalin', 'kati.horvath@iroda.hu', '1991-12-05', 2),
(9, 'Varga László', 'laszlo.varga@tarsasag.hu', '1975-04-18', 6),
(10, 'Mészáros Eszter', 'eszter.meszaros@webmail.hu', '1998-08-27', 1),
(11, 'Simon Tamás', 'tamas.simon@email.hu', '1989-02-11', 3),
(12, 'Bakos Zsófia', 'zsofia.bakos@freemail.hu', '1994-10-03', 2),
(13, 'Balogh Miklós', 'miklos.balogh@domain.hu', '1981-05-20', 1),
(14, 'Kelemen Rita', 'rita.kelemen@teszt.hu', '1990-03-14', 4),
(15, 'Papp Attila', 'attila.papp@provider.hu', '1972-11-28', 2),
(16, 'Fekete Zoltán', 'zoltan.fekete@email.hu', '1986-07-07', 1),
(17, 'Szalai Júlia', 'julia.szalai@webmail.hu', '1997-01-22', 5),
(18, 'Takács Gergő', 'gergo.takacs@ceg.hu', '1984-09-30', 3),
(19, 'Juhász Emese', 'emese.juhasz@iroda.hu', '1993-06-16', 1),
(20, 'Németh András', 'andras.nemeth@tarsasag.hu', '1980-12-12', 6);
