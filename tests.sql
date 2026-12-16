-- =====================================================================
-- Cinémas de Dijon - contre-exemples
-- Chaque bloc commence par une ligne :
--     -- @refuse <libellé>    l'instruction doit être refusée par une contrainte
--     -- @accepte <libellé>   l'instruction doit être acceptée
-- Le vérificateur exécute chaque bloc après seed.sql, puis l'annule.
-- Au moins 6 @refuse, et des @accepte pour les cas limites valides.
-- =====================================================================

-- ---------------------------------------------------------------------
-- VILLE
-- ---------------------------------------------------------------------

-- @refuse ville : deux villes ne peuvent pas avoir le même nom (UNIQUE)
INSERT INTO ville (nom) SELECT nom FROM ville LIMIT 1;

-- @refuse ville : le nom est obligatoire (NOT NULL)
INSERT INTO ville (nom) VALUES (NULL);

-- @accepte ville : une ville au nom inédit est valide
INSERT INTO ville (nom) VALUES ('Ville inedite test');


-- ---------------------------------------------------------------------
-- CINEMA
-- ---------------------------------------------------------------------

-- @refuse cinéma : deux cinémas ne peuvent pas avoir le même nom (UNIQUE)
INSERT INTO cinema (id_ville, nom, adresse) SELECT id_ville, nom, 'Adresse inedite test' FROM cinema LIMIT 1;

-- @refuse cinéma : deux cinémas ne peuvent pas avoir la même adresse (UNIQUE)
INSERT INTO cinema (id_ville, nom, adresse) SELECT id_ville, 'Nom inedit test', adresse FROM cinema LIMIT 1;

-- @refuse cinéma : un cinéma doit être rattaché à une ville (NOT NULL)
INSERT INTO cinema (id_ville, nom, adresse) VALUES (NULL, 'Nom inedit test', 'Adresse inedite test');

-- @refuse cinéma : la ville doit exister (clé étrangère)
INSERT INTO cinema (id_ville, nom, adresse) VALUES (-1, 'Nom inedit test', 'Adresse inedite test');

-- @accepte cinéma : une ville peut avoir plusieurs cinémas
INSERT INTO cinema (id_ville, nom, adresse) SELECT id_ville, 'Nom inedit test', 'Adresse inedite test' FROM ville LIMIT 1;


-- ---------------------------------------------------------------------
-- SALLE
-- ---------------------------------------------------------------------

-- @refuse salle : la capacité doit être strictement positive (capacité 0)
INSERT INTO salle (id_cinema, capacite) SELECT id_cinema, 0 FROM cinema LIMIT 1;

-- @refuse salle : la capacité doit être strictement positive (capacité négative)
INSERT INTO salle (id_cinema, capacite) SELECT id_cinema, -5 FROM cinema LIMIT 1;

-- @refuse salle : la capacité est obligatoire (NOT NULL)
INSERT INTO salle (id_cinema, capacite) SELECT id_cinema, NULL FROM cinema LIMIT 1;

-- @refuse salle : une salle doit être rattachée à un cinéma (NOT NULL)
INSERT INTO salle (id_cinema, capacite) VALUES (NULL, 100);

-- @refuse salle : le cinéma doit exister (clé étrangère)
INSERT INTO salle (id_cinema, capacite) VALUES (-1, 100);

-- @accepte salle : une salle d'une seule place est valide (cas limite)
INSERT INTO salle (id_cinema, capacite) SELECT id_cinema, 1 FROM cinema LIMIT 1;


-- ---------------------------------------------------------------------
-- GENRE
-- ---------------------------------------------------------------------

-- @refuse genre : un genre est unique (UNIQUE)
INSERT INTO genre (genre) SELECT genre FROM genre LIMIT 1;

-- @refuse genre : le libellé est obligatoire (NOT NULL)
INSERT INTO genre (genre) VALUES (NULL);

-- @accepte genre : un genre au libellé inédit est valide
INSERT INTO genre (genre) VALUES ('Genre inedit test');


-- ---------------------------------------------------------------------
-- FILM
-- ---------------------------------------------------------------------

-- @refuse film : deux films ne peuvent pas avoir le même titre (UNIQUE)
INSERT INTO film (titre, duree, annee_sortie) SELECT titre, 100, 2020 FROM film LIMIT 1;

-- @refuse film : la durée doit être strictement positive (durée 0)
INSERT INTO film (titre, duree, annee_sortie) VALUES ('Film inedit test', 0, 2024);

-- @refuse film : la durée doit être strictement positive (durée négative)
INSERT INTO film (titre, duree, annee_sortie) VALUES ('Film inedit test', -10, 2024);

-- @refuse film : la durée est obligatoire (NOT NULL)
INSERT INTO film (titre, duree, annee_sortie) VALUES ('Film inedit test', NULL, 2024);

-- @refuse film : l'année de sortie est obligatoire (NOT NULL)
INSERT INTO film (titre, duree, annee_sortie) VALUES ('Film inedit test', 120, NULL);

-- @refuse film : le titre est obligatoire (NOT NULL)
INSERT INTO film (titre, duree, annee_sortie) VALUES (NULL, 120, 2024);

-- @accepte film : un film d'une minute est valide (cas limite)
INSERT INTO film (titre, duree, annee_sortie) VALUES ('Film inedit test', 1, 2024);


-- ---------------------------------------------------------------------
-- FILM_GENRE
-- ---------------------------------------------------------------------

-- @refuse film_genre : un film ne peut pas avoir deux fois le même genre (clé primaire composite)
INSERT INTO film_genre (id_film, id_genre) SELECT id_film, id_genre FROM film_genre LIMIT 1;

-- @refuse film_genre : le film doit exister (clé étrangère)
INSERT INTO film_genre (id_film, id_genre) SELECT -1, id_genre FROM genre LIMIT 1;

-- @refuse film_genre : le genre doit exister (clé étrangère)
INSERT INTO film_genre (id_film, id_genre) SELECT id_film, -1 FROM film LIMIT 1;

-- @accepte film_genre : un film peut recevoir un genre qu'il n'a pas encore
INSERT INTO film_genre (id_film, id_genre) SELECT f.id_film, g.id_genre FROM film f CROSS JOIN genre g WHERE NOT EXISTS (SELECT 1 FROM film_genre fg WHERE fg.id_film = f.id_film AND fg.id_genre = g.id_genre) LIMIT 1;


-- ---------------------------------------------------------------------
-- SEANCE
-- ---------------------------------------------------------------------

-- @refuse séance : le prix doit être strictement positif (prix 0)
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix) SELECT s.id_salle, f.id_film, DATE '2027-01-12', TIME '20:30', 0 FROM salle s CROSS JOIN film f LIMIT 1;

-- @refuse séance : le prix doit être strictement positif (prix négatif)
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix) SELECT s.id_salle, f.id_film, DATE '2027-01-12', TIME '20:30', -5 FROM salle s CROSS JOIN film f LIMIT 1;

-- @refuse séance : le nombre de places vendues ne peut pas être négatif
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix, places_vendues) SELECT s.id_salle, f.id_film, DATE '2027-01-12', TIME '20:30', 10, -1 FROM salle s CROSS JOIN film f LIMIT 1;

-- @refuse séance : la date est obligatoire (NOT NULL)
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix) SELECT s.id_salle, f.id_film, NULL, TIME '20:30', 10 FROM salle s CROSS JOIN film f LIMIT 1;

-- @refuse séance : l'heure de début est obligatoire (NOT NULL)
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix) SELECT s.id_salle, f.id_film, DATE '2027-01-12', NULL, 10 FROM salle s CROSS JOIN film f LIMIT 1;

-- @refuse séance : la salle doit exister (clé étrangère)
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix) SELECT -1, id_film, DATE '2027-01-12', TIME '20:30', 10 FROM film LIMIT 1;

-- @refuse séance : le film doit exister (clé étrangère)
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix) SELECT id_salle, -1, DATE '2027-01-12', TIME '20:30', 10 FROM salle LIMIT 1;

-- @refuse séance : une salle ne commence pas deux séances au même moment (UNIQUE)
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix) SELECT id_salle, id_film, date_seance, heure_debut, 10 FROM seance LIMIT 1;

-- @accepte séance : la même salle peut avoir une autre séance le même jour, à une autre heure
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix) SELECT id_salle, id_film, date_seance, heure_debut + INTERVAL '1 minute', 10 FROM seance LIMIT 1;

-- @accepte séance : deux salles différentes peuvent commencer une séance au même moment
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix) SELECT sa.id_salle, se.id_film, se.date_seance, se.heure_debut, 10 FROM seance se JOIN salle sa ON sa.id_salle <> se.id_salle WHERE NOT EXISTS (SELECT 1 FROM seance x WHERE x.id_salle = sa.id_salle AND x.date_seance = se.date_seance AND x.heure_debut = se.heure_debut) LIMIT 1;

-- @accepte séance : un prix avec des centimes est valide
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix) SELECT s.id_salle, f.id_film, DATE '2027-01-12', TIME '20:30', 7.50 FROM salle s CROSS JOIN film f LIMIT 1;

-- @refuse séance : un prix négatif avec des centimes est refusé
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix) SELECT s.id_salle, f.id_film, DATE '2027-01-12', TIME '20:30', -0.50 FROM salle s CROSS JOIN film f LIMIT 1;

-- @accepte séance : un prix de 1 est valide (cas limite)
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix) SELECT s.id_salle, f.id_film, DATE '2027-01-12', TIME '20:30', 1 FROM salle s CROSS JOIN film f LIMIT 1;

-- @accepte séance : le prix peut être NULL (prix à confirmer)
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix) SELECT s.id_salle, f.id_film, DATE '2027-01-12', TIME '20:30', NULL FROM salle s CROSS JOIN film f LIMIT 1;

-- @accepte séance : 0 place vendue est valide (cas limite)
INSERT INTO seance (id_salle, id_film, date_seance, heure_debut, prix, places_vendues) SELECT s.id_salle, f.id_film, DATE '2027-01-12', TIME '20:30', 10, 0 FROM salle s CROSS JOIN film f LIMIT 1;
