-- =====================================================================
-- Cinémas de Dijon - données
-- Exécuté juste après schema.sql. Privilégiez les cas métier (voir le
-- README) plutôt que le volume.
-- =====================================================================
-- ---------------------------------------------------------------------
-- Villes (3)
-- ---------------------------------------------------------------------
INSERT INTO ville (nom) VALUES
    ('Dijon'),        -- 1
    ('Quetigny'),     -- 2
    ('Chenôve');      -- 3

-- ---------------------------------------------------------------------
-- Cinémas (5)
-- ---------------------------------------------------------------------
INSERT INTO cinema (id_ville, nom, adresse) VALUES
    (1, 'Ciné Darcy',    '12 place Darcy, 21000 Dijon'),                -- 1
    (1, 'Ciné Devosge',  '6 rue Devosge, 21000 Dijon'),                 -- 2
    (1, 'Ciné Toison',   '1 avenue de la Toison d''Or, 21000 Dijon'),   -- 3
    (2, 'Ciné Quetigny', '3 avenue du Château, 21800 Quetigny'),        -- 4
    (3, 'Ciné Chenôve',  '8 rue Jean Jaurès, 21300 Chenôve');           -- 5

-- ---------------------------------------------------------------------
-- Salles (7)
-- ---------------------------------------------------------------------
INSERT INTO salle (id_cinema, capacite) VALUES
    (1, 100),   -- 1 : Ciné Darcy
    (1,  50),   -- 2 : Ciné Darcy
    (2,  80),   -- 3 : Ciné Devosge
    (3, 120),   -- 4 : Ciné Toison
    (3,  60),   -- 5 : Ciné Toison
    (4,  40),   -- 6 : Ciné Quetigny
    (5,  70);   -- 7 : Ciné Chenôve

-- ---------------------------------------------------------------------
-- Genres (4)
-- ---------------------------------------------------------------------
INSERT INTO genre (genre) VALUES
    ('Action'),            -- 1
    ('Comédie'),           -- 2
    ('Drame'),             -- 3
    ('Science-fiction');   -- 4

-- ---------------------------------------------------------------------
-- Films (10) : titre, durée en minutes, année de sortie
-- ---------------------------------------------------------------------
INSERT INTO film (titre, duree, annee_sortie) VALUES
    ('Les Vagues du Nord',  118, 2026),   -- 1
    ('Nuit Blanche',        104, 2025),   -- 2
    ('Le Grand Voyage',     132, 2024),   -- 3
    ('Code Rouge',           97, 2026),   -- 4
    ('La Maison du Lac',    109, 2023),   -- 5
    ('Rire en Cascade',      92, 2025),   -- 6
    ('Étoiles Perdues',     141, 2026),   -- 7
    ('Dernier Rempart',     126, 2022),   -- 8
    ('Souvenirs d''Été',    101, 2024),   -- 9
    ('Le Film Oublié',       88, 2019);   -- 10

-- ---------------------------------------------------------------------
-- Genres des films (chaque film a au moins un genre)
-- ---------------------------------------------------------------------
INSERT INTO film_genre (id_film, id_genre) VALUES
    (1, 1), (1, 4),   -- Les Vagues du Nord : action, science-fiction
    (2, 3),           -- Nuit Blanche : drame
    (3, 3), (3, 2),   -- Le Grand Voyage : drame, comédie
    (4, 1),           -- Code Rouge : action
    (5, 3),           -- La Maison du Lac : drame
    (6, 2),           -- Rire en Cascade : comédie
    (7, 4),           -- Étoiles Perdues : science-fiction
    (8, 1),           -- Dernier Rempart : action
    (9, 2), (9, 3),   -- Souvenirs d'Été : comédie, drame
    (10, 3);          -- Le Film Oublié : drame

-- ---------------------------------------------------------------------
-- Séances : (id_salle, id_film, date_seance, heure_debut, prix, places_vendues)
-- Les prix sont en euros (centimes possibles, ex. 7.50).
-- ---------------------------------------------------------------------

-- cas : film projeté dans 3 cinémas dans la semaine
--       (Les Vagues du Nord : Ciné Darcy, Ciné Devosge et Ciné Toison)
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix, places_vendues)
VALUES (1, 1, '2027-01-11', '20:30', 10, 62);
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix, places_vendues)
VALUES (3, 1, '2027-01-12', '20:00', 10, 40);
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix, places_vendues)
VALUES (4, 1, '2027-01-13', '21:00', 10, 66);

-- cas : film avec 3 séances dans seulement 2 cinémas
--       (Nuit Blanche : 2 séances à Ciné Darcy, 1 à Ciné Devosge)
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix, places_vendues)
VALUES (2, 2, '2027-01-12', '18:00', 9, 20);
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix, places_vendues)
VALUES (2, 2, '2027-01-15', '21:00', 9, 15);
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix, places_vendues)
VALUES (3, 2, '2027-01-14', '20:30', 9, 35);

-- cas : deux séances ex æquo au taux de remplissage le plus bas (10 %),
--       avec des capacités différentes : 10 / 100 et 4 / 40
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix, places_vendues)
VALUES (1, 3, '2027-01-13', '20:30', 9, 10);
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix, places_vendues)
VALUES (6, 4, '2027-01-14', '18:00', 8, 4);

-- autres séances de la semaine
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix, places_vendues)
VALUES (6, 3, '2027-01-16', '16:00', 9, 20);
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix, places_vendues)
VALUES (6, 4, '2027-01-15', '20:00', 8, 10);
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix, places_vendues)
VALUES (5, 7, '2027-01-12', '14:00', 6, 18);

-- cas : séance complète dans la semaine (100 places vendues sur 100)
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix, places_vendues)
VALUES (1, 6, '2027-01-16', '20:00', 11, 100);

-- cas : prix à confirmer
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix, places_vendues)
VALUES (3, 5, '2027-01-15', '14:00', NULL, 12);

-- cas : dimanche soir, fin de la semaine (dimanche 17, après 20 h)
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix, places_vendues)
VALUES (5, 4, '2027-01-17', '21:00', 8, 56);

-- cas : séance avant la semaine (Ciné Chenôve n'a aucune séance dans la semaine)
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix, places_vendues)
VALUES (7, 8, '2027-01-09', '20:30', 5, 21);

-- cas : séances après la semaine (Le Grand Voyage passe aussi à Ciné Chenôve,
--       ce qui fait 3 cinémas au total mais seulement 2 dans la semaine)
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix, places_vendues)
VALUES (7, 3, '2027-01-19', '20:00', 9, 35);
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix, places_vendues)
VALUES (4, 9, '2027-01-18', '10:00', 9, 30);