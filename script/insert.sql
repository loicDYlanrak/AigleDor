-- Insertion des données dans genre
INSERT INTO genre (nom) VALUES
('Homme'),
('Femme'),
('Enfant'),
('Bébé');

-- Insertion des données dans catAge
INSERT INTO catAge (nom, min, max) VALUES
('Adulte', 18, 60),
('Jeune', 13, 17),
('Enfant', 4, 12),
('Tout-petit', 0, 3),
('Senior', 61, 100);

-- Insertion des données dans couleur
INSERT INTO couleur (nom) VALUES
('Noir'),
('Blanc'),
('Rouge'),
('Bleu'),
('Vert'),
('Jaune'),
('Marron'),
('Gris'),
('Beige'),
('Bordeaux'),
('Kaki'),
('Orange');

-- Insertion des modèles Aigle d'Or Madagascar
INSERT INTO modele (nom, idGenre, idCatAge) VALUES
-- Modèles Homme Adulte
('Gazelle Pro', 1, 1),
('Vazimba Sprint', 1, 1),
('Baobab Trail', 1, 1),
('Rova Classic', 1, 1),
('Mora Mora Walk', 1, 1),

-- Modèles Homme Senior
('Tanosy Confort', 1, 5),
('Ranovory Relax', 1, 5),

-- Modèles Femme Adulte
('Hira Fashion', 2, 1),
('Masoala Elegance', 2, 1),
('Lavaso Sport', 2, 1),
('Tsara Beauty', 2, 1),
('Nosy Be Summer', 2, 1),

-- Modèles Femme Senior
('Mamaky Comfort', 2, 5),
('Fihavanana Style', 2, 5),

-- Modèles Jeune (13-17 ans)
('Tantara Junior', 1, 2),
('Volana Youth', 2, 2),

-- Modèles Enfant (4-12 ans)
('Kintana Kids', 1, 3),
('Mamelo Enfant', 2, 3),

-- Modèles Bébé (0-3 ans)
('Beby First', 4, 4),
('Tiny Steps', 4, 4);

-- Insertion des produits (modèles avec différentes pointures et couleurs)
-- Pour Gazelle Pro (Homme Adulte)
INSERT INTO produits (idModele, pointure, idCouleur) VALUES
(1, 39, 1), (1, 40, 1), (1, 41, 1), (1, 42, 1), (1, 43, 1), (1, 44, 1), (1, 45, 1),
(1, 39, 3), (1, 40, 3), (1, 41, 3), (1, 42, 3), (1, 43, 3), (1, 44, 3), (1, 45, 3),
(1, 39, 4), (1, 40, 4), (1, 41, 4), (1, 42, 4), (1, 43, 4), (1, 44, 4), (1, 45, 4);

-- Pour Vazimba Sprint
INSERT INTO produits (idModele, pointure, idCouleur) VALUES
(2, 40, 1), (2, 41, 1), (2, 42, 1), (2, 43, 1), (2, 44, 1),
(2, 40, 6), (2, 41, 6), (2, 42, 6), (2, 43, 6), (2, 44, 6);

-- Pour Baobab Trail
INSERT INTO produits (idModele, pointure, idCouleur) VALUES
(3, 41, 7), (3, 42, 7), (3, 43, 7), (3, 44, 7),
(3, 41, 11), (3, 42, 11), (3, 43, 11), (3, 44, 11);

-- Pour Rova Classic
INSERT INTO produits (idModele, pointure, idCouleur) VALUES
(4, 39, 1), (4, 40, 1), (4, 41, 1), (4, 42, 1), (4, 43, 1),
(4, 39, 9), (4, 40, 9), (4, 41, 9), (4, 42, 9), (4, 43, 9);

-- Pour Mora Mora Walk
INSERT INTO produits (idModele, pointure, idCouleur) VALUES
(5, 40, 8), (5, 41, 8), (5, 42, 8), (5, 43, 8), (5, 44, 8);

-- Pour Tanosy Confort (Senior)
INSERT INTO produits (idModele, pointure, idCouleur) VALUES
(6, 40, 1), (6, 41, 1), (6, 42, 1), (6, 43, 1),
(6, 40, 8), (6, 41, 8), (6, 42, 8), (6, 43, 8);

-- Pour Ranovory Relax
INSERT INTO produits (idModele, pointure, idCouleur) VALUES
(7, 40, 9), (7, 41, 9), (7, 42, 9), (7, 43, 9);

-- Pour Hira Fashion (Femme)
INSERT INTO produits (idModele, pointure, idCouleur) VALUES
(8, 35, 3), (8, 36, 3), (8, 37, 3), (8, 38, 3), (8, 39, 3),
(8, 35, 10), (8, 36, 10), (8, 37, 10), (8, 38, 10), (8, 39, 10),
(8, 35, 2), (8, 36, 2), (8, 37, 2), (8, 38, 2), (8, 39, 2);

-- Pour Masoala Elegance
INSERT INTO produits (idModele, pointure, idCouleur) VALUES
(9, 36, 1), (9, 37, 1), (9, 38, 1), (9, 39, 1),
(9, 36, 10), (9, 37, 10), (9, 38, 10), (9, 39, 10);

-- Pour Lavaso Sport
INSERT INTO produits (idModele, pointure, idCouleur) VALUES
(10, 36, 4), (10, 37, 4), (10, 38, 4), (10, 39, 4),
(10, 36, 5), (10, 37, 5), (10, 38, 5), (10, 39, 5);

-- Pour Tsara Beauty
INSERT INTO produits (idModele, pointure, idCouleur) VALUES
(11, 35, 12), (11, 36, 12), (11, 37, 12), (11, 38, 12),
(11, 35, 7), (11, 36, 7), (11, 37, 7), (11, 38, 7);

-- Pour Nosy Be Summer
INSERT INTO produits (idModele, pointure, idCouleur) VALUES
(12, 36, 6), (12, 37, 6), (12, 38, 6), (12, 39, 6),
(12, 36, 5), (12, 37, 5), (12, 38, 5), (12, 39, 5);

-- Pour Mamaky Comfort (Femme Senior)
INSERT INTO produits (idModele, pointure, idCouleur) VALUES
(13, 36, 9), (13, 37, 9), (13, 38, 9), (13, 39, 9);

-- Pour Fihavanana Style
INSERT INTO produits (idModele, pointure, idCouleur) VALUES
(14, 36, 8), (14, 37, 8), (14, 38, 8), (14, 39, 8);

-- Pour Tantara Junior (Jeune Homme)
INSERT INTO produits (idModele, pointure, idCouleur) VALUES
(15, 36, 4), (15, 37, 4), (15, 38, 4), (15, 39, 4),
(15, 36, 3), (15, 37, 3), (15, 38, 3), (15, 39, 3);

-- Pour Volana Youth (Jeune Femme)
INSERT INTO produits (idModele, pointure, idCouleur) VALUES
(16, 35, 12), (16, 36, 12), (16, 37, 12), (16, 38, 12);

-- Pour Kintana Kids (Enfant Garçon)
INSERT INTO produits (idModele, pointure, idCouleur) VALUES
(17, 28, 4), (17, 29, 4), (17, 30, 4), (17, 31, 4), (17, 32, 4),
(17, 28, 3), (17, 29, 3), (17, 30, 3), (17, 31, 3), (17, 32, 3);

-- Pour Mamelo Enfant (Enfant Fille)
INSERT INTO produits (idModele, pointure, idCouleur) VALUES
(18, 28, 3), (18, 29, 3), (18, 30, 3), (18, 31, 3),
(18, 28, 12), (18, 29, 12), (18, 30, 12), (18, 31, 12);

-- Pour Beby First (Bébé)
INSERT INTO produits (idModele, pointure, idCouleur) VALUES
(19, 18, 2), (19, 19, 2), (19, 20, 2), (19, 21, 2),
(19, 18, 12), (19, 19, 12), (19, 20, 12), (19, 21, 12);

-- Pour Tiny Steps (Bébé)
INSERT INTO produits (idModele, pointure, idCouleur) VALUES
(20, 18, 5), (20, 19, 5), (20, 20, 5), (20, 21, 5),
(20, 18, 6), (20, 19, 6), (20, 20, 6), (20, 21, 6);

-- Insertion des tarifs (prix en Ariary Malagasy - MGA)
INSERT INTO tarif (idProduit, Prix) VALUES
-- Gazelle Pro
(1, 120000), (2, 120000), (3, 120000), (4, 120000), (5, 120000), (6, 120000), (7, 120000),
(8, 120000), (9, 120000), (10, 120000), (11, 120000), (12, 120000), (13, 120000), (14, 120000),
(15, 120000), (16, 120000), (17, 120000), (18, 120000), (19, 120000), (20, 120000), (21, 120000),

-- Vazimba Sprint
(22, 95000), (23, 95000), (24, 95000), (25, 95000), (26, 95000),
(27, 95000), (28, 95000), (29, 95000), (30, 95000), (31, 95000),

-- Baobab Trail
(32, 150000), (33, 150000), (34, 150000), (35, 150000),
(36, 150000), (37, 150000), (38, 150000), (39, 150000),

-- Rova Classic
(40, 135000), (41, 135000), (42, 135000), (43, 135000), (44, 135000),
(45, 135000), (46, 135000), (47, 135000), (48, 135000), (49, 135000),

-- Mora Mora Walk
(50, 110000), (51, 110000), (52, 110000), (53, 110000), (54, 110000),

-- Tanosy Confort
(55, 105000), (56, 105000), (57, 105000), (58, 105000),
(59, 105000), (60, 105000), (61, 105000), (62, 105000),

-- Ranovory Relax
(63, 100000), (64, 100000), (65, 100000), (66, 100000),

-- Hira Fashion
(67, 115000), (68, 115000), (69, 115000), (70, 115000), (71, 115000),
(72, 115000), (73, 115000), (74, 115000), (75, 115000), (76, 115000),
(77, 115000), (78, 115000), (79, 115000), (80, 115000), (81, 115000),

-- Masoala Elegance
(82, 140000), (83, 140000), (84, 140000), (85, 140000),
(86, 140000), (87, 140000), (88, 140000), (89, 140000),

-- Lavaso Sport
(90, 108000), (91, 108000), (92, 108000), (93, 108000),
(94, 108000), (95, 108000), (96, 108000), (97, 108000),

-- Tsara Beauty
(98, 125000), (99, 125000), (100, 125000), (101, 125000),
(102, 125000), (103, 125000), (104, 125000), (105, 125000),

-- Nosy Be Summer
(106, 98000), (107, 98000), (108, 98000), (109, 98000),
(110, 98000), (111, 98000), (112, 98000), (113, 98000),

-- Mamaky Comfort
(114, 95000), (115, 95000), (116, 95000), (117, 95000),

-- Fihavanana Style
(118, 90000), (119, 90000), (120, 90000), (121, 90000),

-- Tantara Junior
(122, 75000), (123, 75000), (124, 75000), (125, 75000),
(126, 75000), (127, 75000), (128, 75000), (129, 75000),

-- Volana Youth
(130, 78000), (131, 78000), (132, 78000), (133, 78000),

-- Kintana Kids
(134, 55000), (135, 55000), (136, 55000), (137, 55000), (138, 55000),
(139, 55000), (140, 55000), (141, 55000), (142, 55000), (143, 55000),

-- Mamelo Enfant
(144, 55000), (145, 55000), (146, 55000), (147, 55000),
(148, 55000), (149, 55000), (150, 55000), (151, 55000),

-- Beby First
(152, 35000), (153, 35000), (154, 35000), (155, 35000),
(156, 35000), (157, 35000), (158, 35000), (159, 35000),

-- Tiny Steps
(160, 38000), (161, 38000), (162, 38000), (163, 38000),
(164, 38000), (165, 38000), (166, 38000), (167, 38000);

-- Exemple de requêtes utiles
