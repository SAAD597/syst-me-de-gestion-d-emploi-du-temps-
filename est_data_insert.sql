-- =============================================================================
-- ESTSB — Ecole Supérieure de Technologie Sidi Bennour
-- Données RÉELLES : Filières + Niveaux (semestres) + Modules
-- =============================================================================

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

USE `edt`;

-- =============================================================================
-- ÉTAPE 1 — Vider les anciennes données de test
-- =============================================================================
DELETE FROM `timetable_entries`;
DELETE FROM `module_teachers`;
DELETE FROM `teacher_niveaux`;
DELETE FROM `absences`;
DELETE FROM `emplois_du_temps`;
DELETE FROM `modules`;
DELETE FROM `matieres`;
DELETE FROM `groupes`;
DELETE FROM `niveaux`;
DELETE FROM `filieres`;

-- Reset AUTO_INCREMENT
ALTER TABLE `filieres` AUTO_INCREMENT = 1;
ALTER TABLE `niveaux`  AUTO_INCREMENT = 1;
ALTER TABLE `groupes`  AUTO_INCREMENT = 1;
ALTER TABLE `modules`  AUTO_INCREMENT = 1;
ALTER TABLE `matieres` AUTO_INCREMENT = 1;

-- =============================================================================
-- ÉTAPE 2 — FILIÈRES
-- =============================================================================
INSERT INTO `filieres` (`id`, `nom`) VALUES
(1,  'Génie Informatique (GI)'),
(2,  'Techniques de Management (TM)'),
(3,  'Cyber Sécurité et Technologies Cloud (CSTC)'),
(4,  'Ingénierie des Systèmes Informatiques et Technologies Web (ISITW)'),
(5,  'Gestion Comptable et Financière (GCF)'),
(6,  'Comptabilité, Contrôle et Audit (CCA)'),
(7,  'Biotechnologies, Digitalisation et Amélioration des Productions Agricoles (BDAPA)');

-- =============================================================================
-- ÉTAPE 3 — NIVEAUX (= semestres)
-- =============================================================================
INSERT INTO `niveaux` (`id`, `nom`, `filiere_id`) VALUES
(1,  'S1', 1),
(2,  'S2', 1),
(3,  'S3', 1),
(4,  'S4', 1),
(5,  'S1', 2),
(6,  'S2', 2),
(7,  'S3', 2),
(8,  'S4', 2),
(9,  'S5', 3),
(10, 'S6', 3),
(11, 'S5', 4),
(12, 'S6', 4),
(13, 'S5', 5),
(14, 'S6', 5),
(15, 'S5', 6),
(16, 'S6', 6),
(17, 'S5', 7),
(18, 'S6', 7);

-- =============================================================================
-- ÉTAPE 4 — GROUPES
-- =============================================================================
INSERT INTO `groupes` (`id`, `nom`, `niveau_id`, `filiere_id`) VALUES
(1,  'GI-S1-A', 1, 1),
(2,  'GI-S1-B', 1, 1),
(3,  'GI-S2-A', 2, 1),
(4,  'GI-S2-B', 2, 1),
(5,  'GI-S3-A', 3, 1),
(6,  'GI-S3-B', 3, 1),
(7,  'GI-S4-A', 4, 1),
(8,  'GI-S4-B', 4, 1),
(9,  'TM-S1-A', 5, 2),
(10, 'TM-S1-B', 5, 2),
(11, 'TM-S2-A', 6, 2),
(12, 'TM-S2-B', 6, 2),
(13, 'TM-S3-A', 7, 2),
(14, 'TM-S3-B', 7, 2),
(15, 'TM-S4-A', 8, 2),
(16, 'TM-S4-B', 8, 2),
(17, 'CSTC-S5',  9,  3),
(18, 'CSTC-S6',  10, 3),
(19, 'ISITW-S5', 11, 4),
(20, 'ISITW-S6', 12, 4),
(21, 'GCF-S5',   13, 5),
(22, 'GCF-S6',   14, 5),
(23, 'CCA-S5',   15, 6),
(24, 'CCA-S6',   16, 6),
(25, 'BDAPA-S5', 17, 7),
(26, 'BDAPA-S6', 18, 7);

-- =============================================================================
-- ÉTAPE 5 — MODULES
-- =============================================================================
INSERT INTO `modules` (`id`, `titre`, `niveau_id`, `code`) VALUES
(1,  'Algorithmique',                                                    1, 'GI-S1-M1'),
(2,  'Programmation C',                                                  1, 'GI-S1-M2'),
(3,  'Analyse Mathématique',                                             1, 'GI-S1-M3'),
(4,  'Architecture des Ordinateurs et Programmation Assembleur',         1, 'GI-S1-M4'),
(5,  'Systèmes d\'Information',                                          1, 'GI-S1-M5'),
(6,  'Langues Etrangères 1',                                             1, 'GI-S1-M6'),
(7,  'Méthodologie de Travail Universitaire (MTU)',                      1, 'GI-S1-M7'),
(8,  'Bases de Données',                                                 2, 'GI-S2-M1'),
(9,  'Programmation Structurée Avancée et Programmation Web',            2, 'GI-S2-M2'),
(10, 'Réseaux Informatiques',                                            2, 'GI-S2-M3'),
(11, 'Systèmes d\'Exploitation',                                         2, 'GI-S2-M4'),
(12, 'Algèbre',                                                          2, 'GI-S2-M5'),
(13, 'Langues Etrangères 2',                                             2, 'GI-S2-M6'),
(14, 'Culture Digitale',                                                 2, 'GI-S2-M7'),
(15, 'Programmation Orientée Objet (POO)',                               3, 'GI-S3-M1'),
(16, 'Cryptographie et Sécurité',                                        3, 'GI-S3-M2'),
(17, 'Administration des Réseaux',                                       3, 'GI-S3-M3'),
(18, 'Modélisation UML et Gestion de Projet',                            3, 'GI-S3-M4'),
(19, 'Algorithmes pour les Graphes et Machine Learning',                 3, 'GI-S3-M5'),
(20, 'Probabilités et Statistiques',                                     3, 'GI-S3-M6'),
(21, 'Compétences Culturelles et Artistiques',                           3, 'GI-S3-M7'),
(22, 'Bases de Données Avancées',                                        4, 'GI-S4-M1'),
(23, 'Sécurité des Systèmes et des Réseaux',                             4, 'GI-S4-M2'),
(24, 'Deep Learning et Analyse de Données',                              4, 'GI-S4-M3'),
(25, 'Langues Etrangères 4',                                             4, 'GI-S4-M4'),
(26, 'Développement Personnel',                                          4, 'GI-S4-M5'),
(27, 'Stage Professionnel',                                              4, 'GI-S4-M6'),
(28, 'Projet de Fin d\'Etudes (PFE)',                                    4, 'GI-S4-M7'),
(29, 'Management des Organisations',                                     5, 'TM-S1-M1'),
(30, 'Micro-économie',                                                   5, 'TM-S1-M2'),
(31, 'Comptabilité Générale I',                                          5, 'TM-S1-M3'),
(32, 'Mathématiques Appliquées et Informatique',                         5, 'TM-S1-M4'),
(33, 'Statistique et Techniques d\'Enquête',                             5, 'TM-S1-M5'),
(34, 'Langues Etrangères 1',                                             5, 'TM-S1-M6'),
(35, 'Méthodologie de Travail Universitaire (MTU)',                      5, 'TM-S1-M7'),
(36, 'Introduction à l\'Etude de Droit et Terminologie Juridique',      6, 'TM-S2-M1'),
(37, 'Marketing',                                                        6, 'TM-S2-M2'),
(38, 'Informatique de Gestion',                                          6, 'TM-S2-M3'),
(39, 'Comptabilité Générale II et Probabilités',                         6, 'TM-S2-M4'),
(40, 'Mathématiques Financières',                                        6, 'TM-S2-M5'),
(41, 'Langues Etrangères 2',                                             6, 'TM-S2-M6'),
(42, 'Culture Digitale',                                                 6, 'TM-S2-M7'),
(43, 'Management Stratégique et Droit Commercial',                       7, 'TM-S3-M1'),
(44, 'Gestion des Ressources Humaines',                                  7, 'TM-S3-M2'),
(45, 'Comptabilité Analytique et Système d\'Information',                7, 'TM-S3-M3'),
(46, 'Contrôle de Gestion et Management de la Qualité',                  7, 'TM-S3-M4'),
(47, 'Gestion de Production et Recherche Opérationnelle',                7, 'TM-S3-M5'),
(48, 'Langues Etrangères 3',                                             7, 'TM-S3-M6'),
(49, 'Compétences Culturelles et Artistiques',                           7, 'TM-S3-M7'),
(50, 'Analyse Financière et Business Plan',                              8, 'TM-S4-M1'),
(51, 'Fiscalité et Entrepreneuriat',                                     8, 'TM-S4-M2'),
(52, 'Comptabilité des Sociétés',                                        8, 'TM-S4-M3'),
(53, 'Langues Etrangères 4',                                             8, 'TM-S4-M4'),
(54, 'Développement Personnel',                                          8, 'TM-S4-M5'),
(55, 'Stage Professionnel',                                              8, 'TM-S4-M6'),
(56, 'Projet de Fin d\'Etudes (PFE)',                                    8, 'TM-S4-M7'),
(57, 'Sécurité des Systèmes d\'Information',                             9,  'CSTC-S5-M1'),
(58, 'Cryptographie Appliquée',                                          9,  'CSTC-S5-M2'),
(59, 'Administration des Réseaux et Sécurité',                           9,  'CSTC-S5-M3'),
(60, 'Technologies Cloud et Virtualisation',                             9,  'CSTC-S5-M4'),
(61, 'Développement Sécurisé',                                           9,  'CSTC-S5-M5'),
(62, 'Langues et Communication Professionnelle',                         9,  'CSTC-S5-M6'),
(63, 'Droit du Numérique et RGPD',                                       9,  'CSTC-S5-M7'),
(64, 'Sécurité des Réseaux Avancée',                                     10, 'CSTC-S6-M1'),
(65, 'Ethical Hacking et Pentesting',                                    10, 'CSTC-S6-M2'),
(66, 'Cloud Computing Avancé (AWS / Azure)',                              10, 'CSTC-S6-M3'),
(67, 'Forensique Numérique',                                             10, 'CSTC-S6-M4'),
(68, 'DevSecOps et CI/CD',                                               10, 'CSTC-S6-M5'),
(69, 'Stage et Projet Professionnel',                                    10, 'CSTC-S6-M6'),
(70, 'Projet de Fin d\'Etudes (PFE)',                                    10, 'CSTC-S6-M7'),
(71, 'Développement Web Avancé (Laravel / React)',                       11, 'ISITW-S5-M1'),
(72, 'Conception et Architecture des SI',                                11, 'ISITW-S5-M2'),
(73, 'Bases de Données Avancées et NoSQL',                               11, 'ISITW-S5-M3'),
(74, 'Développement Mobile (Android / Flutter)',                         11, 'ISITW-S5-M4'),
(75, 'Gestion de Projet Informatique (Agile / Scrum)',                   11, 'ISITW-S5-M5'),
(76, 'Langues et Communication Professionnelle',                         11, 'ISITW-S5-M6'),
(77, 'Entrepreneuriat et Innovation Numérique',                          11, 'ISITW-S5-M7'),
(78, 'Microservices et API REST',                                        12, 'ISITW-S6-M1'),
(79, 'Intelligence Artificielle et Big Data',                            12, 'ISITW-S6-M2'),
(80, 'DevOps et Cloud Deployment',                                       12, 'ISITW-S6-M3'),
(81, 'Sécurité des Applications Web',                                    12, 'ISITW-S6-M4'),
(82, 'UX/UI et Accessibilité Numérique',                                 12, 'ISITW-S6-M5'),
(83, 'Stage et Projet Professionnel',                                    12, 'ISITW-S6-M6'),
(84, 'Projet de Fin d\'Etudes (PFE)',                                    12, 'ISITW-S6-M7'),
(85, 'Comptabilité Approfondie et IFRS',                                 13, 'GCF-S5-M1'),
(86, 'Finance d\'Entreprise',                                            13, 'GCF-S5-M2'),
(87, 'Fiscalité des Entreprises',                                        13, 'GCF-S5-M3'),
(88, 'Contrôle Budgétaire et Tableau de Bord',                           13, 'GCF-S5-M4'),
(89, 'Système d\'Information Comptable (ERP)',                           13, 'GCF-S5-M5'),
(90, 'Langues et Communication Professionnelle',                         13, 'GCF-S5-M6'),
(91, 'Droit des Affaires',                                               13, 'GCF-S5-M7'),
(92, 'Analyse et Diagnostic Financier',                                  14, 'GCF-S6-M1'),
(93, 'Gestion de Trésorerie et Financement',                             14, 'GCF-S6-M2'),
(94, 'Consolidation des Comptes',                                        14, 'GCF-S6-M3'),
(95, 'Audit Financier',                                                  14, 'GCF-S6-M4'),
(96, 'Marketing Financier et Bancaire',                                  14, 'GCF-S6-M5'),
(97, 'Stage et Projet Professionnel',                                    14, 'GCF-S6-M6'),
(98, 'Projet de Fin d\'Etudes (PFE)',                                    14, 'GCF-S6-M7'),
(99,  'Comptabilité des Sociétés Avancée',                               15, 'CCA-S5-M1'),
(100, 'Contrôle de Gestion Avancé',                                      15, 'CCA-S5-M2'),
(101, 'Audit Interne et Externe',                                        15, 'CCA-S5-M3'),
(102, 'Fiscalité Avancée',                                               15, 'CCA-S5-M4'),
(103, 'Systèmes d\'Information et ERP Comptable',                        15, 'CCA-S5-M5'),
(104, 'Langues et Communication Professionnelle',                        15, 'CCA-S5-M6'),
(105, 'Droit des Sociétés',                                              15, 'CCA-S5-M7'),
(106, 'Normes IFRS et Consolidation',                                    16, 'CCA-S6-M1'),
(107, 'Commissariat aux Comptes',                                        16, 'CCA-S6-M2'),
(108, 'Gouvernance d\'Entreprise et Ethique',                            16, 'CCA-S6-M3'),
(109, 'Gestion des Risques Financiers',                                  16, 'CCA-S6-M4'),
(110, 'Analyse des Etats Financiers',                                    16, 'CCA-S6-M5'),
(111, 'Stage et Projet Professionnel',                                   16, 'CCA-S6-M6'),
(112, 'Projet de Fin d\'Etudes (PFE)',                                   16, 'CCA-S6-M7'),
(113, 'Biotechnologies Végétales et Animales',                           17, 'BDAPA-S5-M1'),
(114, 'Agriculture de Précision et Capteurs IoT',                        17, 'BDAPA-S5-M2'),
(115, 'Bioinformatique et Analyse de Données Biologiques',               17, 'BDAPA-S5-M3'),
(116, 'Gestion des Ressources en Eau et Sol',                            17, 'BDAPA-S5-M4'),
(117, 'Digitalisation des Filières Agricoles',                           17, 'BDAPA-S5-M5'),
(118, 'Langues et Communication Professionnelle',                        17, 'BDAPA-S5-M6'),
(119, 'Législation Agro-Alimentaire et Qualité',                         17, 'BDAPA-S5-M7'),
(120, 'Amélioration Génétique des Plantes',                              18, 'BDAPA-S6-M1'),
(121, 'Systèmes d\'Information Géographique (SIG) Agricole',             18, 'BDAPA-S6-M2'),
(122, 'Transformation et Valorisation des Produits Agricoles',           18, 'BDAPA-S6-M3'),
(123, 'Intelligence Artificielle Appliquée à l\'Agriculture',            18, 'BDAPA-S6-M4'),
(124, 'Entrepreneuriat Agro-Tech',                                       18, 'BDAPA-S6-M5'),
(125, 'Stage et Projet Professionnel',                                   18, 'BDAPA-S6-M6'),
(126, 'Projet de Fin d\'Etudes (PFE)',                                   18, 'BDAPA-S6-M7');

-- =============================================================================
-- Mettre aussi dans matieres pour compatibilité avec emplois_du_temps (legacy)
-- =============================================================================
INSERT INTO `matieres` (`id`, `nom`, `code`, `niveau_id`)
SELECT `id`, `titre`, `code`, `niveau_id` FROM `modules`;

-- =============================================================================
-- Fix AUTO_INCREMENT
-- =============================================================================
ALTER TABLE `filieres` AUTO_INCREMENT = 10;
ALTER TABLE `niveaux`  AUTO_INCREMENT = 20;
ALTER TABLE `groupes`  AUTO_INCREMENT = 30;
ALTER TABLE `modules`  AUTO_INCREMENT = 130;
ALTER TABLE `matieres` AUTO_INCREMENT = 130;

SET FOREIGN_KEY_CHECKS = 1;

-- =============================================================================
-- VÉRIFICATION
-- =============================================================================
SELECT '=== TOTAUX ===' AS '';
SELECT 'filieres' AS table_name, COUNT(*) AS total FROM filieres UNION ALL
SELECT 'niveaux',  COUNT(*) FROM niveaux  UNION ALL
SELECT 'groupes',  COUNT(*) FROM groupes  UNION ALL
SELECT 'modules',  COUNT(*) FROM modules;
