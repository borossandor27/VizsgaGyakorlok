-- Teendők nyilvántartása (Todo) – vizsgagyakorló adatbázis
SET NAMES utf8mb4;
CREATE DATABASE IF NOT EXISTS `todo_vizsga` CHARACTER SET utf8mb4 COLLATE utf8mb4_hungarian_ci;
USE `todo_vizsga`;

DROP TABLE IF EXISTS `teendo`;
DROP TABLE IF EXISTS `felhasznalo`;

CREATE TABLE `felhasznalo` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `nev` VARCHAR(255) NOT NULL,
  `email` VARCHAR(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

INSERT INTO `felhasznalo` (`id`, `nev`, `email`) VALUES
(1, 'Kiss Anna', 'anna.kiss@example.com'),
(2, 'Nagy Béla', 'bela.nagy@example.com'),
(3, 'Tóth Csilla', 'csilla.toth@example.com'),
(4, 'Szabó Dániel', 'daniel.szabo@example.com'),
(5, 'Varga Eszter', 'eszter.varga@example.com'),
(6, 'Horváth Ferenc', 'ferenc.horvath@example.com'),
(7, 'Molnár Gabriella', 'gabriella.molnar@example.com'),
(8, 'Kovács Imre', 'imre.kovacs@example.com'),
(9, 'Balogh Júlia', 'julia.balogh@example.com'),
(10, 'Papp László', 'laszlo.papp@example.com');

CREATE TABLE `teendo` (
  `id` INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
  `cim` VARCHAR(255) NOT NULL,
  `leiras` VARCHAR(255) NOT NULL,
  `idopont` DATETIME NOT NULL,
  `felhasznalo_id` INT NOT NULL,
  `allapot` VARCHAR(255) NOT NULL,
  FOREIGN KEY (`felhasznalo_id`) REFERENCES `felhasznalo` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_hungarian_ci;

INSERT INTO `teendo` (`id`, `cim`, `leiras`, `idopont`, `felhasznalo_id`, `allapot`) VALUES
(1, 'Projekt kickoff', 'Új projekt indító megbeszélés', '2026-02-05 09:00:00', 1, 'kész'),
(2, 'Orvosi vizsgálat', 'Éves kontroll', '2026-02-10 15:30:00', 1, 'kész'),
(3, 'Határidő', 'Dokumentáció leadása', '2026-02-20 23:59:00', 1, 'nyitott'),
(4, 'Csapatépítő', 'Bowling est', '2026-03-01 18:00:00', 1, 'nyitott'),
(5, 'Prezentáció', 'Ügyfél bemutató', '2026-03-10 10:00:00', 1, 'nyitott'),
(6, 'Sprint tervezés', 'Következő sprint feladatok', '2026-02-06 10:00:00', 2, 'kész'),
(7, 'Fogorvos', 'Kontroll', '2026-02-11 08:00:00', 2, 'kész'),
(8, 'Workshop', 'REST API tervezés', '2026-02-18 13:00:00', 2, 'nyitott'),
(9, 'Release', 'Verzió kiadás', '2026-02-28 17:00:00', 2, 'nyitott'),
(10, 'Retro', 'Sprint retrospektív', '2026-03-05 16:00:00', 2, 'nyitott'),
(11, 'Tanulás', 'SQL gyakorlás', '2026-02-07 19:00:00', 3, 'kész'),
(12, 'Meetup', 'Tech előadás', '2026-02-14 18:00:00', 3, 'nyitott'),
(13, 'Vizsga', 'Backend modul', '2026-02-21 09:00:00', 3, 'nyitott'),
(14, 'Határidő', 'Projekt beadás', '2026-02-27 23:59:00', 3, 'nyitott'),
(15, 'Interjú', 'Állásinterjú', '2026-03-06 11:00:00', 3, 'nyitott'),
(16, 'Edzés', 'Kondi', '2026-02-05 17:30:00', 4, 'kész'),
(17, 'Bevásárlás', 'Heti nagybevásárlás', '2026-02-08 10:00:00', 4, 'kész'),
(18, 'Tanulás', 'C# gyakorlás', '2026-02-15 18:00:00', 4, 'nyitott'),
(19, 'Határidő', 'WinForms projekt', '2026-02-25 23:00:00', 4, 'nyitott'),
(20, 'Mozi', 'Premier film', '2026-03-02 20:00:00', 4, 'nyitott'),
(21, 'Meeting', 'HR megbeszélés', '2026-02-06 14:00:00', 5, 'kész'),
(22, 'Prezentáció', 'Belső demo', '2026-02-12 09:30:00', 5, 'nyitott'),
(23, 'Határidő', 'Tesztelési jegyzőkönyv', '2026-02-22 23:59:00', 5, 'nyitott'),
(24, 'Csapatlunch', 'Közös ebéd', '2026-02-26 12:00:00', 5, 'nyitott'),
(25, 'Workshop', 'UI/UX', '2026-03-04 10:00:00', 5, 'nyitott'),
(26, 'Meeting', 'Vezetői egyeztetés', '2026-02-07 11:00:00', 6, 'kész'),
(27, 'Határidő', 'Riport leadás', '2026-02-16 23:59:00', 6, 'nyitott'),
(28, 'Utazás', 'Üzleti út', '2026-02-19 06:00:00', 6, 'nyitott'),
(29, 'Visszatérés', 'Hazautazás', '2026-02-21 20:00:00', 6, 'nyitott'),
(30, 'Prezentáció', 'Eredmények bemutatása', '2026-03-03 09:00:00', 6, 'nyitott'),
(31, 'Tanulás', 'Node.js', '2026-02-08 18:00:00', 7, 'kész'),
(32, 'Hackathon', '24 órás kódolás', '2026-02-15 09:00:00', 7, 'nyitott'),
(33, 'Pihenés', 'Szabadnap', '2026-02-17 00:00:00', 7, 'nyitott'),
(34, 'Határidő', 'Hackathon leadás', '2026-02-16 23:59:00', 7, 'nyitott'),
(35, 'Bemutató', 'Projekt prezentáció', '2026-03-01 14:00:00', 7, 'nyitott'),
(36, 'Meeting', 'Ügyfél egyeztetés', '2026-02-09 10:00:00', 8, 'kész'),
(37, 'Határidő', 'Szerződés aláírás', '2026-02-13 12:00:00', 8, 'nyitott'),
(38, 'Admin', 'Számlázás', '2026-02-18 09:00:00', 8, 'nyitott'),
(39, 'Prezentáció', 'Éves terv', '2026-02-24 15:00:00', 8, 'nyitott'),
(40, 'Szabadság', 'Pihenés', '2026-03-07 00:00:00', 8, 'nyitott'),
(41, 'Edzés', 'Futás', '2026-02-05 06:30:00', 9, 'kész'),
(42, 'Orvos', 'Szemészet', '2026-02-12 16:00:00', 9, 'nyitott'),
(43, 'Határidő', 'Projekt zárás', '2026-02-20 18:00:00', 9, 'nyitott'),
(44, 'Kirándulás', 'Hétvégi túra', '2026-03-08 08:00:00', 9, 'nyitott'),
(45, 'Meeting', 'Napi standup', '2026-02-05 09:15:00', 10, 'kész'),
(46, 'Tanulás', 'Adatbázis optimalizálás', '2026-02-11 19:00:00', 10, 'kész'),
(47, 'Határidő', 'Indexelési terv', '2026-02-23 23:59:00', 10, 'nyitott'),
(48, 'Workshop', 'Biztonság', '2026-02-27 10:00:00', 10, 'nyitott'),
(49, 'Prezentáció', 'Záró előadás', '2026-03-09 11:00:00', 10, 'nyitott');
