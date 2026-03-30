SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;
SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";

CREATE DATABASE IF NOT EXISTS `edt` CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `edt`;

DROP TABLE IF EXISTS `absences`;
DROP TABLE IF EXISTS `timetable_entries`;
DROP TABLE IF EXISTS `emplois_du_temps`;
DROP TABLE IF EXISTS `module_teachers`;
DROP TABLE IF EXISTS `teacher_niveaux`;
DROP TABLE IF EXISTS `modules`;
DROP TABLE IF EXISTS `matieres`;
DROP TABLE IF EXISTS `users`;
DROP TABLE IF EXISTS `groupes`;
DROP TABLE IF EXISTS `rooms`;
DROP TABLE IF EXISTS `salles`;
DROP TABLE IF EXISTS `niveaux`;
DROP TABLE IF EXISTS `filieres`;
DROP TABLE IF EXISTS `test_table`;

CREATE TABLE `filieres` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `nom` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `niveaux` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nom` varchar(100) DEFAULT NULL,
  `filiere_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `groupes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nom` varchar(100) DEFAULT NULL,
  `niveau_id` int(11) DEFAULT NULL,
  `filiere_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `niveau_id` (`niveau_id`),
  CONSTRAINT `groupes_ibfk_1` FOREIGN KEY (`niveau_id`) REFERENCES `niveaux` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nom` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('admin','teacher','student') DEFAULT 'student',
  `groupe_id` int(11) DEFAULT NULL,
  `filiere_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  KEY `filiere_id` (`filiere_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `matieres` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nom` varchar(200) NOT NULL,
  `code` varchar(50) DEFAULT NULL,
  `niveau_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `modules` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `titre` varchar(160) NOT NULL,
  `niveau_id` int(11) NOT NULL,
  `code` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `niveau_id` (`niveau_id`),
  CONSTRAINT `modules_ibfk_1` FOREIGN KEY (`niveau_id`) REFERENCES `niveaux` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `rooms` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nom` varchar(80) NOT NULL,
  `capacite` int(11) NOT NULL DEFAULT 0,
  `type` enum('cours','td','tp') NOT NULL DEFAULT 'cours',
  PRIMARY KEY (`id`),
  UNIQUE KEY `nom` (`nom`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `salles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nom` varchar(100) NOT NULL,
  `type` enum('cours','td','tp') DEFAULT 'cours',
  `capacite` int(11) DEFAULT 30,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `emplois_du_temps` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `groupe_id` int(11) DEFAULT NULL,
  `matiere_id` int(11) DEFAULT NULL,
  `enseignant_id` int(11) DEFAULT NULL,
  `salle_id` int(11) DEFAULT NULL,
  `jour` varchar(20) DEFAULT NULL,
  `heure_debut` time DEFAULT NULL,
  `heure_fin` time DEFAULT NULL,
  `semaine_debut` date DEFAULT NULL,
  `semaine_fin` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `salle` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `groupe_id` (`groupe_id`),
  KEY `matiere_id` (`matiere_id`),
  KEY `enseignant_id` (`enseignant_id`),
  KEY `salle_id` (`salle_id`),
  CONSTRAINT `emplois_du_temps_ibfk_1` FOREIGN KEY (`groupe_id`) REFERENCES `groupes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `emplois_du_temps_ibfk_2` FOREIGN KEY (`matiere_id`) REFERENCES `matieres` (`id`) ON DELETE CASCADE,
  CONSTRAINT `emplois_du_temps_ibfk_3` FOREIGN KEY (`enseignant_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `emplois_du_temps_ibfk_4` FOREIGN KEY (`salle_id`) REFERENCES `salles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `timetable_entries` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `week_start` date NOT NULL,
  `day_of_week` tinyint(4) NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL,
  `kind` enum('cours','td','tp') NOT NULL DEFAULT 'cours',
  `module_id` int(11) NOT NULL,
  `teacher_id` int(11) NOT NULL,
  `group_id` int(11) DEFAULT NULL,
  `niveau_id` int(11) DEFAULT NULL,
  `room_id` int(11) NOT NULL,
  `notes` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `teacher_id` (`teacher_id`),
  KEY `group_id` (`group_id`),
  KEY `week_start` (`week_start`, `day_of_week`),
  KEY `fk_te_niveau` (`niveau_id`),
  KEY `module_id` (`module_id`),
  KEY `room_id` (`room_id`),
  CONSTRAINT `fk_te_niveau` FOREIGN KEY (`niveau_id`) REFERENCES `niveaux` (`id`) ON DELETE SET NULL,
  CONSTRAINT `timetable_entries_ibfk_1` FOREIGN KEY (`module_id`) REFERENCES `modules` (`id`) ON DELETE CASCADE,
  CONSTRAINT `timetable_entries_ibfk_2` FOREIGN KEY (`teacher_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `timetable_entries_ibfk_3` FOREIGN KEY (`group_id`) REFERENCES `groupes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `timetable_entries_ibfk_4` FOREIGN KEY (`room_id`) REFERENCES `rooms` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `module_teachers` (
  `module_id` int(11) NOT NULL,
  `teacher_id` int(11) NOT NULL,
  PRIMARY KEY (`module_id`, `teacher_id`),
  KEY `teacher_id` (`teacher_id`),
  CONSTRAINT `module_teachers_ibfk_1` FOREIGN KEY (`module_id`) REFERENCES `modules` (`id`) ON DELETE CASCADE,
  CONSTRAINT `module_teachers_ibfk_2` FOREIGN KEY (`teacher_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `teacher_niveaux` (
  `teacher_id` int(11) NOT NULL,
  `niveau_id` int(11) NOT NULL,
  PRIMARY KEY (`teacher_id`, `niveau_id`),
  KEY `fk_tn_niveau` (`niveau_id`),
  CONSTRAINT `fk_tn_niveau` FOREIGN KEY (`niveau_id`) REFERENCES `niveaux` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_tn_teacher` FOREIGN KEY (`teacher_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `absences` (
  `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `timetable_entry_id` int(11) NOT NULL,
  `status` enum('non_justifie','justifie') NOT NULL DEFAULT 'non_justifie',
  `reason` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_user_entry` (`user_id`, `timetable_entry_id`),
  KEY `timetable_entry_id` (`timetable_entry_id`),
  CONSTRAINT `absences_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `absences_ibfk_2` FOREIGN KEY (`timetable_entry_id`) REFERENCES `timetable_entries` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

CREATE TABLE `test_table` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `filieres` (`id`, `nom`, `created_at`) VALUES (1, 'Informatique', '2026-03-15 16:32:51');

INSERT INTO `niveaux` (`id`, `nom`, `filiere_id`) VALUES
(1,  'L1', 1),
(2,  'L2', 1),
(3,  'L3', 1),
(8,  'M1', 1),
(13, 'M2', 1);

INSERT INTO `groupes` (`id`, `nom`, `niveau_id`, `filiere_id`) VALUES
(1, 'L1A', 1, 1),
(2, 'L1B', 1, 1),
(3, 'L2A', 2, 1),
(7, 'M1A', 8, 1),
(8, 'M1B', 8, 1);

INSERT INTO `users` (`id`, `nom`, `email`, `password_hash`, `role`, `groupe_id`, `filiere_id`, `created_at`) VALUES
(1,  'Admin',         'admin@admin.com',    '$2y$10$Etx2t7mszDmdf4hdeD66GOaOeFLJcbsqt/maAiAX5sb/5A/V5qKuy', 'admin',   NULL, NULL, '2026-03-15 16:52:00'),
(2,  'Prof Math',     'prof.math@edt.fr',   '$2y$10$LsD2lOwHWENU/sdBfmgXX.1ElMRdshx9FVEh1YQsl7C3kYgmPIW1m', 'teacher', NULL, 1,    '2026-03-15 16:52:00'),
(3,  'Prof Info',     'prof.info@edt.fr',   '$2y$10$LsD2lOwHWENU/sdBfmgXX.1ElMRdshx9FVEh1YQsl7C3kYgmPIW1m', 'teacher', NULL, 1,    '2026-03-15 16:52:00'),
(4,  'Etudiant 1',    'etud1@edt.fr',       '$2y$10$.Ply4ff4nZWqLTdq3Qhj6Ovj5s6LGU3hxc7U9utJ76yaM6oGkm5Vq', 'student', 1,    NULL, '2026-03-15 16:52:00'),
(5,  'Etudiant 2',    'etud2@edt.fr',       '$2y$10$.Ply4ff4nZWqLTdq3Qhj6Ovj5s6LGU3hxc7U9utJ76yaM6oGkm5Vq', 'student', 1,    NULL, '2026-03-15 16:52:00'),
(6,  'Etudiant 3',    'etud3@edt.fr',       '$2y$10$.Ply4ff4nZWqLTdq3Qhj6Ovj5s6LGU3hxc7U9utJ76yaM6oGkm5Vq', 'student', 2,    NULL, '2026-03-15 16:52:00'),
(12, 'Prof Python',   'prof.python@edt.fr', '$2y$10$LsD2lOwHWENU/sdBfmgXX.1ElMRdshx9FVEh1YQsl7C3kYgmPIW1m', 'teacher', NULL, 1,    '2026-03-15 16:52:00'),
(13, 'Prof Gestion',  'prof.gestion@edt.fr','$2y$10$LsD2lOwHWENU/sdBfmgXX.1ElMRdshx9FVEh1YQsl7C3kYgmPIW1m', 'teacher', NULL, 1,    '2026-03-15 16:52:00'),
(16, 'Prof Reseaux',  'prof.reseaux@edt.fr','$2y$10$LsD2lOwHWENU/sdBfmgXX.1ElMRdshx9FVEh1YQsl7C3kYgmPIW1m', 'teacher', NULL, 1,    '2026-03-15 16:52:00'),
(18, 'Prof IHM',      'prof.ihm@edt.fr',    '$2y$10$LsD2lOwHWENU/sdBfmgXX.1ElMRdshx9FVEh1YQsl7C3kYgmPIW1m', 'teacher', NULL, 1,    '2026-03-15 16:52:00');

INSERT INTO `matieres` (`id`, `nom`, `code`, `niveau_id`, `created_at`) VALUES
(1, 'Développement Web',  NULL, 1, '2026-03-15 16:36:39'),
(2, 'Bases de données',   NULL, 1, '2026-03-15 16:36:39'),
(3, 'Python',             NULL, 8, '2026-03-15 16:36:39'),
(4, 'IHM',                NULL, 8, '2026-03-15 16:36:39'),
(5, 'Réseaux avancé',     NULL, 8, '2026-03-15 16:36:39'),
(6, 'Gestion de projet',  NULL, 8, '2026-03-15 16:36:39');

INSERT INTO `modules` (`id`, `titre`, `niveau_id`, `code`) VALUES
(1, 'Développement Web',  1, NULL),
(2, 'Bases de données',   1, NULL),
(3, 'Python',             8, NULL),
(4, 'IHM',                8, NULL),
(5, 'Réseaux avancé',     8, NULL),
(6, 'Gestion de projet',  8, NULL);

INSERT INTO `rooms` (`id`, `nom`, `capacite`, `type`) VALUES
(1, 'Salle A', 40, 'cours'),
(2, 'Salle B', 35, 'cours'),
(3, 'Salle 1', 56, 'tp'),
(4, 'Salle 2', 56, 'tp');

INSERT INTO `salles` (`id`, `nom`, `type`, `capacite`, `created_at`) VALUES
(1, 'Salle A', 'cours', 40, '2026-03-15 16:36:39'),
(2, 'Salle B', 'cours', 35, '2026-03-15 16:36:39'),
(3, 'Salle 1', 'tp',    56, '2026-03-15 16:36:39'),
(4, 'Salle 2', 'tp',    56, '2026-03-15 16:36:39');

INSERT INTO `emplois_du_temps` (`id`, `groupe_id`, `matiere_id`, `enseignant_id`, `salle_id`, `jour`, `heure_debut`, `heure_fin`, `semaine_debut`, `semaine_fin`, `created_at`, `salle`) VALUES
(1, 1, 1, 2, 1, 'lundi', '08:00:00', '10:00:00', '2024-01-15', NULL, '2026-03-15 16:37:05', 'Salle A'),
(2, 1, 2, 3, 2, 'mardi', '10:30:00', '12:00:00', '2024-01-15', NULL, '2026-03-15 16:37:05', 'Salle B');

INSERT INTO `timetable_entries` (`id`, `week_start`, `day_of_week`, `start_time`, `end_time`, `kind`, `module_id`, `teacher_id`, `group_id`, `niveau_id`, `room_id`, `notes`, `created_at`) VALUES
(5,  '2026-02-09', 1, '08:30:00', '12:30:00', 'cours', 6, 13, NULL, 8, 1, NULL, '2026-02-10 21:50:37'),
(6,  '2026-02-09', 1, '14:00:00', '16:00:00', 'tp',    5, 16, 7,    8, 3, '',   '2026-02-15 15:22:46'),
(7,  '2026-02-09', 1, '16:00:00', '18:00:00', 'tp',    5, 16, 8,    8, 3, '',   '2026-02-15 19:46:57'),
(8,  '2026-02-09', 2, '08:00:00', '10:00:00', 'tp',    5, 16, 8,    8, 3, '',   '2026-02-15 19:51:15'),
(9,  '2026-02-09', 3, '14:00:00', '16:00:00', 'cours', 6, 13, NULL, 8, 2, '',   '2026-02-16 20:16:30'),
(10, '2026-02-09', 3, '16:00:00', '18:00:00', 'td',    6, 13, NULL, 8, 2, '',   '2026-02-16 20:17:11'),
(11, '2026-02-09', 4, '08:30:00', '12:30:00', 'cours', 4, 18, NULL, 8, 1, 'revision JAVA et introduction IHM', '2026-02-16 20:18:51'),
(12, '2026-02-09', 4, '14:00:00', '16:00:00', 'tp',    3, 12, 7,    8, 3, '',   '2026-02-16 20:19:54'),
(14, '2026-02-09', 4, '14:00:00', '16:00:00', 'tp',    4, 18, 8,    8, 4, '',   '2026-02-16 20:23:48'),
(15, '2026-02-09', 4, '16:00:00', '18:00:00', 'tp',    4, 18, 7,    8, 4, '',   '2026-02-16 20:25:32'),
(16, '2026-02-09', 4, '16:00:00', '18:00:00', 'tp',    3, 12, 8,    8, 3, '',   '2026-02-16 20:26:28'),
(17, '2026-02-09', 5, '08:30:00', '12:30:00', 'cours', 4, 18, NULL, 8, 1, '',   '2026-02-16 20:27:30'),
(18, '2026-02-09', 5, '14:00:00', '16:00:00', 'tp',    4, 18, 7,    8, 3, '',   '2026-02-16 20:28:02'),
(19, '2026-02-09', 5, '14:00:00', '16:00:00', 'tp',    3, 12, 8,    8, 4, '',   '2026-02-16 20:28:31'),
(20, '2026-02-09', 5, '16:00:00', '18:00:00', 'tp',    3, 12, 7,    8, 4, '',   '2026-02-16 20:29:03'),
(21, '2026-02-09', 5, '16:00:00', '18:00:00', 'tp',    4, 18, 8,    8, 3, '',   '2026-02-16 20:29:31'),
(22, '2024-01-15', 1, '08:00:00', '10:00:00', 'cours', 1, 2,  1,    1, 1, 'Salle A101', '2026-03-15 16:26:55'),
(23, '2024-01-15', 2, '10:30:00', '12:00:00', 'td',    2, 3,  1,    1, 2, 'Labo Info',  '2026-03-15 16:26:55');

INSERT INTO `module_teachers` (`module_id`, `teacher_id`) VALUES
(3, 12),
(4, 18),
(5, 16),
(6, 13);

INSERT INTO `teacher_niveaux` (`teacher_id`, `niveau_id`) VALUES
(12, 13),
(13, 8);

INSERT INTO `absences` (`id`, `etudiant_id`, `emploi_du_temps_id`, `date_absence`, `justifiee`, `commentaire`, `created_at`) VALUES
(1, 4, 1, '2024-01-15', 0, NULL,              '2026-03-15 16:26:55'),
(2, 5, 1, '2024-01-15', 1, 'Absence médicale','2026-03-15 16:26:55'),
(3, 6, 2, '2024-01-15', 0, NULL,              '2026-03-15 16:26:55');

ALTER TABLE `filieres` AUTO_INCREMENT = 2;
ALTER TABLE `niveaux` AUTO_INCREMENT = 20;
ALTER TABLE `groupes` AUTO_INCREMENT = 20;
ALTER TABLE `users` AUTO_INCREMENT = 30;
ALTER TABLE `matieres` AUTO_INCREMENT = 7;
ALTER TABLE `modules` AUTO_INCREMENT = 7;
ALTER TABLE `rooms` AUTO_INCREMENT = 5;
ALTER TABLE `salles` AUTO_INCREMENT = 5;
ALTER TABLE `emplois_du_temps` AUTO_INCREMENT = 4;
ALTER TABLE `timetable_entries` AUTO_INCREMENT = 30;
ALTER TABLE `absences` AUTO_INCREMENT = 4;

SET FOREIGN_KEY_CHECKS = 1;

SELECT '=== TABLE ROW COUNTS ===' AS '';
SELECT 'filieres' AS tbl, COUNT(*) AS row_count FROM filieres;
SELECT 'niveaux' AS tbl, COUNT(*) AS row_count FROM niveaux;
SELECT 'groupes' AS tbl, COUNT(*) AS row_count FROM groupes;
SELECT 'users' AS tbl, COUNT(*) AS row_count FROM users;
SELECT 'matieres' AS tbl, COUNT(*) AS row_count FROM matieres;
SELECT 'modules' AS tbl, COUNT(*) AS row_count FROM modules;
SELECT 'rooms' AS tbl, COUNT(*) AS row_count FROM rooms;
SELECT 'salles' AS tbl, COUNT(*) AS row_count FROM salles;
SELECT 'emplois_du_temps' AS tbl, COUNT(*) AS row_count FROM emplois_du_temps;
SELECT 'timetable_entries' AS tbl, COUNT(*) AS row_count FROM timetable_entries;
SELECT 'module_teachers' AS tbl, COUNT(*) AS row_count FROM module_teachers;
SELECT 'teacher_niveaux' AS tbl, COUNT(*) AS row_count FROM teacher_niveaux;
SELECT 'absences' AS tbl, COUNT(*) AS row_count FROM absences;

SELECT '=== USERS TABLE ===' AS '';
SHOW COLUMNS FROM users;

SELECT '=== ORPHAN CHECK 1 ===' AS '';
SELECT te.id, te.teacher_id FROM timetable_entries te LEFT JOIN users u ON u.id = te.teacher_id WHERE u.id IS NULL;

SELECT '=== ORPHAN CHECK 2 ===' AS '';
SELECT te.id, te.module_id FROM timetable_entries te LEFT JOIN modules m ON m.id = te.module_id WHERE m.id IS NULL;

SELECT '=== ORPHAN CHECK 3 ===' AS '';
SELECT te.id, te.room_id FROM timetable_entries te LEFT JOIN rooms r ON r.id = te.room_id WHERE r.id IS NULL;

SELECT '=== FOREIGN KEYS ===' AS '';
SELECT CONSTRAINT_NAME, COLUMN_NAME, REFERENCED_TABLE_NAME, REFERENCED_COLUMN_NAME FROM information_schema.KEY_COLUMN_USAGE WHERE TABLE_SCHEMA = 'edt' AND TABLE_NAME = 'timetable_entries' AND REFERENCED_TABLE_NAME IS NOT NULL;
