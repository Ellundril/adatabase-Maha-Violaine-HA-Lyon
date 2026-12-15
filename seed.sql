-- =====================================================
-- seed.sql — La Remise
-- Données de test cohérentes et crédibles
-- Ordre des INSERT = ordre de l'arbre de dépendances
-- (on n'écrit jamais l'id : SERIAL le génère tout seul)
-- =====================================================


-- ========== NIVEAU 0 : tables sans clé étrangère ==========

-- 8 catégories (les 7 de l'énoncé + 1)
INSERT INTO categorie (nom) VALUES
('Électroménager'),
('Mobilier'),
('Vêtements'),
('Livres'),
('Vaisselle'),
('Jouets'),
('Informatique'),
('Vélos et sport');

-- 6 compétences
INSERT INTO competence (nom) VALUES
('électricité'),
('couture'),
('menuiserie'),
('informatique'),
('mécanique vélo'),
('petite électronique');

-- 10 personnes (donneurs et/ou participants aux ateliers)
INSERT INTO personne (nom, prenom, telephone, adresse, mail, estAdherent) VALUES
('Martin', 'Léa', '0611223344', 'Lyon', 'lea.martin@mail.fr', TRUE),
('Bernard', 'Hugo', '0622334455', 'Villeurbanne', 'hugo.bernard@mail.fr', TRUE),
('Dubois', 'Chloé', '0633445566', 'Lyon', 'chloe.dubois@mail.fr', FALSE),
('Thomas', 'Lucas', '0644556677', 'Vénissieux', 'lucas.thomas@mail.fr', FALSE),
('Robert', 'Emma', '0655667788', 'Lyon', 'emma.robert@mail.fr', TRUE),
('Richard', 'Nathan', '0666778899', 'Bron', 'nathan.richard@mail.fr', FALSE),
('Petit', 'Inès', '0677889900', 'Lyon', 'ines.petit@mail.fr', TRUE),
('Durand', 'Karim', '0688990011', 'Caluire', 'karim.durand@mail.fr', FALSE),
('Leroy', 'Sarah', '0699001122', 'Lyon', 'sarah.leroy@mail.fr', TRUE),
('Moreau', 'Paul', '0610203040', 'Oullins', 'paul.moreau@mail.fr', FALSE);

-- 12 bénévoles
INSERT INTO benevole (nom, prenom, telephone, adresse, mail, dateAdhesion) VALUES
('Garcia', 'Marc', '0701020304', 'Lyon', 'marc.garcia@laremise.fr', '2023-01-15'),
('Roux', 'Julie', '0702030405', 'Lyon', 'julie.roux@laremise.fr', '2023-06-01'),
('Fournier', 'Amina', '0703040506', 'Villeurbanne', 'amina.fournier@laremise.fr', '2024-02-10'),
('Girard', 'Louis', '0704050607', 'Lyon', 'louis.girard@laremise.fr', '2024-03-20'),
('Bonnet', 'Yanis', '0705060708', 'Bron', 'yanis.bonnet@laremise.fr', '2024-09-05'),
('Lambert', 'Sophie', '0706070809', 'Lyon', 'sophie.lambert@laremise.fr', '2025-01-12'),
('Fontaine', 'Théo', '0707080910', 'Lyon', 'theo.fontaine@laremise.fr', '2025-04-18'),
('Chevalier', 'Nora', '0708091011', 'Caluire', 'nora.chevalier@laremise.fr', '2025-06-30'),
('Blanc', 'Élise', '0709101112', 'Lyon', 'elise.blanc@laremise.fr', '2025-10-02'),
('Guerin', 'Samir', '0710111213', 'Vénissieux', 'samir.guerin@laremise.fr', '2026-01-08'),
('Muller', 'Claire', '0711121314', 'Lyon', 'claire.muller@laremise.fr', '2026-03-15'),
('Faure', 'Adam', '0712131415', 'Oullins', 'adam.faure@laremise.fr', '2026-05-20');

-- 10 ventes (une vente peut contenir plusieurs objets)
INSERT INTO vente (dateVente, modePaiement) VALUES
('2026-04-02', 'espèces'),
('2026-05-15', 'cartes'),
('2026-06-20', 'chèques'),
('2026-07-08', 'cartes'),
('2026-08-01', 'espèces'),
('2026-09-10', 'cartes'),
('2026-10-05', 'espèces'),
('2026-10-28', 'cartes'),
('2026-11-18', 'chèques'),
('2026-12-05', 'cartes');


-- ========== NIVEAU 1 ==========

-- 15 dépôts (Léa Martin, personne 1, a fait 4 dépôts → question 6)
INSERT INTO depot (dateDepot, lieuDepot, personne_id) VALUES
('2026-03-05', 'boutique', 1),
('2026-03-20', 'domicile', 2),
('2026-04-10', 'boutique', 3),
('2026-05-02', 'boutique', 1),
('2026-05-18', 'domicile', 4),
('2026-06-07', 'boutique', 5),
('2026-07-12', 'boutique', 1),
('2026-08-25', 'domicile', 6),
('2026-09-14', 'boutique', 7),
('2026-10-03', 'boutique', 2),
('2026-10-21', 'domicile', 8),
('2026-11-04', 'boutique', 1),
('2026-11-12', 'domicile', 9),
('2026-11-26', 'boutique', 3),
('2026-12-08', 'boutique', 10);

-- 4 ateliers (animés par un bénévole)
INSERT INTO atelier (dateAtelier, intitule, duree, nbPlaces, benevole_id) VALUES
('2026-06-13', 'Réparer son vélo', 2.00, 8, 7),
('2026-09-19', 'Initiation à la couture', 3.00, 6, 3),
('2026-11-07', 'Petites réparations électriques', 2.50, 10, 1),
('2026-12-19', 'Customiser ses meubles', 3.00, 8, 4);

-- Compétences des bénévoles (chaque compétence a au moins 1 bénévole)
INSERT INTO benevoleCompetence (benevole_id, competence_id) VALUES
(1, 1), (1, 6),
(2, 1),
(3, 2),
(4, 3),
(5, 4),
(6, 4), (6, 6),
(7, 5),
(8, 5), (8, 3),
(9, 2),
(10, 3),
(11, 1), (11, 4),
(12, 2), (12, 5);


-- ========== NIVEAU 2 ==========

-- 40 objets à différents statuts
-- arrivé / en réparation / recyclé : pas de date de mise en rayon, pas de prix
-- en rayon : date + prix étiquette, pas encore de vente
-- vendu : date + prix étiquette + vente + prix payé
INSERT INTO objet (nom, statut, etatArrivee, poids, dateMiseEnRayon, prixEtiquette, prixPaye, depot_id, vente_id, categorie_id) VALUES
-- dépôt 1 (2026-03-05)
('Grille-pain', 'en rayon', 'bon état', 1.200, '2026-03-10', 8.00, NULL, 1, NULL, 1),
('Chaise en bois', 'vendu', 'bon état', 4.500, '2026-03-12', 12.00, 10.00, 1, 1, 2),
('Lot de 5 romans', 'vendu', 'bon état', 2.000, '2026-03-10', 5.00, 5.00, 1, 1, 4),
-- dépôt 2 (2026-03-20)
('Bouilloire électrique', 'vendu', 'à réparer', 1.000, '2026-04-20', 10.00, 10.00, 2, 2, 1),
('Manteau d''hiver', 'vendu', 'bon état', 1.500, '2026-03-25', 15.00, 12.00, 2, 2, 3),
('Service à thé', 'en rayon', 'bon état', 3.000, '2026-03-28', 18.00, NULL, 2, NULL, 5),
-- dépôt 3 (2026-04-10)
('Table basse', 'vendu', 'bon état', 12.000, '2026-04-15', 25.00, 25.00, 3, 3, 2),
('Robot de cuisine', 'recyclé', 'hors service', 3.500, NULL, NULL, NULL, 3, NULL, 1),
('Puzzle 1000 pièces', 'en rayon', 'bon état', 0.800, '2026-04-15', 4.00, NULL, 3, NULL, 6),
-- dépôt 4 (2026-05-02)
('Vélo enfant', 'vendu', 'à réparer', 9.000, '2026-05-20', 30.00, 28.00, 4, 3, 8),
('Ordinateur portable', 'recyclé', 'à réparer', 2.300, NULL, NULL, NULL, 4, NULL, 7),
('Assiettes x6', 'vendu', 'bon état', 2.400, '2026-05-05', 6.00, 6.00, 4, 4, 5),
-- dépôt 5 (2026-05-18)
('Commode', 'vendu', 'bon état', 25.000, '2026-05-25', 40.00, 35.00, 5, 4, 2),
('Jean', 'vendu', 'bon état', 0.600, '2026-05-22', 5.00, 5.00, 5, 5, 3),
-- dépôt 6 (2026-06-07)
('Lampe de bureau', 'vendu', 'à réparer', 1.100, '2026-06-20', 9.00, 9.00, 6, 5, 1),
('Jeu de société', 'vendu', 'bon état', 1.000, '2026-06-10', 7.00, 7.00, 6, 6, 6),
('Raquette de tennis', 'en rayon', 'bon état', 0.400, '2026-06-10', 6.00, NULL, 6, NULL, 8),
-- dépôt 7 (2026-07-12)
('Aspirateur', 'vendu', 'à réparer', 5.000, '2026-07-25', 35.00, 30.00, 7, 6, 1),
('Étagère', 'vendu', 'bon état', 15.000, '2026-07-15', 20.00, 20.00, 7, 7, 2),
('Dictionnaire', 'en rayon', 'bon état', 1.800, '2026-07-15', 3.00, NULL, 7, NULL, 4),
-- dépôt 8 (2026-08-25)
('Clavier', 'vendu', 'à réparer', 0.700, '2026-09-05', 8.00, 8.00, 8, 7, 7),
('Veste en cuir', 'en rayon', 'bon état', 1.400, '2026-08-28', 25.00, NULL, 8, NULL, 3),
('Micro-ondes', 'recyclé', 'hors service', 11.000, NULL, NULL, NULL, 8, NULL, 1),
-- dépôt 9 (2026-09-14)
('Fauteuil', 'vendu', 'bon état', 18.000, '2026-09-18', 45.00, 40.00, 9, 8, 2),
('Casserole', 'vendu', 'bon état', 1.300, '2026-09-18', 4.00, 4.00, 9, 8, 5),
('Imprimante', 'en rayon', 'à réparer', 6.500, '2026-10-10', 20.00, NULL, 9, NULL, 7),
-- dépôt 10 (2026-10-03)
('Vélo adulte', 'vendu', 'à réparer', 14.000, '2026-10-20', 60.00, 55.00, 10, 9, 8),
('Peluche', 'en rayon', 'bon état', 0.300, '2026-10-06', 2.00, NULL, 10, NULL, 6),
-- dépôt 11 (2026-10-21)
('Machine à coudre', 'vendu', 'à réparer', 8.000, '2026-11-05', 40.00, 40.00, 11, 9, 1),
('Robe', 'en rayon', 'bon état', 0.500, '2026-10-25', 8.00, NULL, 11, NULL, 3),
-- dépôt 12 (2026-11-04)
('Radio vintage', 'en réparation', 'à réparer', 2.000, NULL, NULL, NULL, 12, NULL, 1),
('Bibliothèque', 'vendu', 'bon état', 30.000, '2026-11-08', 50.00, 45.00, 12, 10, 2),
('Lot de bandes dessinées', 'en rayon', 'bon état', 1.200, '2026-11-08', 6.00, NULL, 12, NULL, 4),
-- dépôt 13 (2026-11-12)
('Trottinette', 'en réparation', 'à réparer', 4.000, NULL, NULL, NULL, 13, NULL, 8),
('Verres x8', 'en rayon', 'bon état', 1.600, '2026-11-15', 5.00, NULL, 13, NULL, 5),
-- dépôt 14 (2026-11-26)
('Écran d''ordinateur', 'en réparation', 'à réparer', 4.500, NULL, NULL, NULL, 14, NULL, 7),
('Poupée', 'arrivé', 'bon état', 0.400, NULL, NULL, NULL, 14, NULL, 6),
('Pull en laine', 'arrivé', 'bon état', 0.500, NULL, NULL, NULL, 14, NULL, 3),
-- dépôt 15 (2026-12-08)
('Cafetière', 'arrivé', 'à réparer', 1.500, NULL, NULL, NULL, 15, NULL, 1),
('Ballon de foot', 'arrivé', 'bon état', 0.400, NULL, NULL, NULL, 15, NULL, 8);

-- Inscriptions aux ateliers (l'atelier 4 est à venir : personne n'est encore présent)
INSERT INTO inscriptionPA (personne_id, atelier_id, estPresent, dateInscription) VALUES
(1, 1, TRUE, '2026-06-01'),
(2, 1, TRUE, '2026-06-02'),
(4, 1, FALSE, '2026-06-05'),
(6, 1, TRUE, '2026-06-08'),
(9, 1, TRUE, '2026-06-10'),
(3, 2, TRUE, '2026-09-01'),
(5, 2, TRUE, '2026-09-03'),
(7, 2, FALSE, '2026-09-10'),
(10, 2, TRUE, '2026-09-12'),
(1, 3, TRUE, '2026-10-20'),
(2, 3, FALSE, '2026-10-22'),
(8, 3, TRUE, '2026-10-25'),
(9, 3, TRUE, '2026-10-30'),
(3, 4, FALSE, '2026-12-01'),
(6, 4, FALSE, '2026-12-03'),
(10, 4, FALSE, '2026-12-08');


-- ========== NIVEAU 3 ==========

-- 15 réparations (un objet peut avoir plusieurs tentatives)
INSERT INTO reparation (duree, dateReparation, reparationOk, objet_id, benevole_id) VALUES
(1.50, '2026-04-15', 'réussie', 4, 1),
(2.00, '2026-05-12', 'échouée', 11, 5),
(1.00, '2026-05-14', 'échouée', 11, 6),
(1.00, '2026-05-15', 'réussie', 10, 7),
(0.75, '2026-06-15', 'réussie', 15, 1),
(1.50, '2026-07-16', 'échouée', 18, 2),
(1.00, '2026-07-20', 'réussie', 18, 1),
(1.25, '2026-08-30', 'échouée', 23, 2),
(0.50, '2026-09-01', 'réussie', 21, 5),
(2.50, '2026-10-05', 'réussie', 26, 6),
(1.00, '2026-10-08', 'échouée', 27, 7),
(2.00, '2026-10-15', 'réussie', 27, 8),
(3.00, '2026-11-01', 'réussie', 29, 1),
(1.50, '2026-11-20', 'échouée', 31, 2),
(2.00, '2026-12-02', 'échouée', 36, 6);