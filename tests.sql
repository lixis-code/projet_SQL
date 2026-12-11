-- =====================================================================
-- Cinémas de Dijon - contre-exemples
-- Chaque bloc commence par une ligne :
--     -- @refuse <libellé>    l'instruction doit être refusée par une contrainte
--     -- @accepte <libellé>   l'instruction doit être acceptée
-- Le vérificateur exécute chaque bloc après seed.sql, puis l'annule.
-- Au moins 6 @refuse, et des @accepte pour les cas limites valides.
-- =====================================================================

-- @refuse prix négatif
-- INSERT INTO ... ;

-- @accepte séance à prix inconnu
-- INSERT INTO ... ;

-- ---------------------------------------------------------------------
-- VILLE
-- ---------------------------------------------------------------------

-- @refuse ville : deux villes ne peuvent pas avoir le même nom (UNIQUE)
INSERT INTO cinema.ville (nom) VALUES ('Ville test');
INSERT INTO cinema.ville (nom) VALUES ('Ville test');

-- @refuse ville : le nom est obligatoire (NOT NULL)
INSERT INTO cinema.ville (nom) VALUES (NULL);


-- ---------------------------------------------------------------------
-- CINEMA
-- ---------------------------------------------------------------------

-- @refuse cinéma : deux cinémas ne peuvent pas avoir le même nom (UNIQUE)
INSERT INTO cinema.ville (nom) VALUES ('Ville test');
INSERT INTO cinema.cinema (id_ville, nom, adresse) VALUES ((SELECT MAX(id_ville) FROM cinema.ville), 'Cinema test', '1 rue du test');
INSERT INTO cinema.cinema (id_ville, nom, adresse) VALUES ((SELECT MAX(id_ville) FROM cinema.ville), 'Cinema test', '2 rue du test');

-- @refuse cinéma : deux cinémas ne peuvent pas avoir la même adresse (UNIQUE)
INSERT INTO cinema.ville (nom) VALUES ('Ville test');
INSERT INTO cinema.cinema (id_ville, nom, adresse) VALUES ((SELECT MAX(id_ville) FROM cinema.ville), 'Cinema test 1', '1 rue du test');
INSERT INTO cinema.cinema (id_ville, nom, adresse) VALUES ((SELECT MAX(id_ville) FROM cinema.ville), 'Cinema test 2', '1 rue du test');

-- @refuse cinéma : un cinéma doit être rattaché à une ville (NOT NULL)
INSERT INTO cinema.cinema (id_ville, nom, adresse) VALUES (NULL, 'Cinema test', '1 rue du test');

-- @refuse cinéma : la ville doit exister (clé étrangère)
INSERT INTO cinema.cinema (id_ville, nom, adresse) VALUES (999999, 'Cinema test', '1 rue du test');

-- @accept cinéma : une ville peut avoir plusieurs cinémas
INSERT INTO cinema.ville (nom) VALUES ('Ville test');
INSERT INTO cinema.cinema (id_ville, nom, adresse) VALUES ((SELECT MAX(id_ville) FROM cinema.ville), 'Cinema test 1', '1 rue du test');
INSERT INTO cinema.cinema (id_ville, nom, adresse) VALUES ((SELECT MAX(id_ville) FROM cinema.ville), 'Cinema test 2', '2 rue du test');


-- ---------------------------------------------------------------------
-- SALLE
-- ---------------------------------------------------------------------

-- @refuse salle : la capacité doit être strictement positive (capacité 0)
INSERT INTO cinema.ville (nom) VALUES ('Ville test');
INSERT INTO cinema.cinema (id_ville, nom, adresse) VALUES ((SELECT MAX(id_ville) FROM cinema.ville), 'Cinema test', '1 rue du test');
INSERT INTO cinema.salle (id_cinema, capacite) VALUES ((SELECT MAX(id_cinema) FROM cinema.cinema), 0);

-- @refuse salle : la capacité doit être strictement positive (capacité négative)
INSERT INTO cinema.ville (nom) VALUES ('Ville test');
INSERT INTO cinema.cinema (id_ville, nom, adresse) VALUES ((SELECT MAX(id_ville) FROM cinema.ville), 'Cinema test', '1 rue du test');
INSERT INTO cinema.salle (id_cinema, capacite) VALUES ((SELECT MAX(id_cinema) FROM cinema.cinema), -5);

-- @refuse salle : la capacité est obligatoire (NOT NULL)
INSERT INTO cinema.ville (nom) VALUES ('Ville test');
INSERT INTO cinema.cinema (id_ville, nom, adresse) VALUES ((SELECT MAX(id_ville) FROM cinema.ville), 'Cinema test', '1 rue du test');
INSERT INTO cinema.salle (id_cinema, capacite) VALUES ((SELECT MAX(id_cinema) FROM cinema.cinema), NULL);

-- @refuse salle : une salle doit être rattachée à un cinéma (NOT NULL)
INSERT INTO cinema.salle (id_cinema, capacite) VALUES (NULL, 100);

-- @refuse salle : le cinéma doit exister (clé étrangère)
INSERT INTO cinema.salle (id_cinema, capacite) VALUES (999999, 100);

-- @accept salle : une salle d'une seule place est valide (cas limite)
INSERT INTO cinema.ville (nom) VALUES ('Ville test');
INSERT INTO cinema.cinema (id_ville, nom, adresse) VALUES ((SELECT MAX(id_ville) FROM cinema.ville), 'Cinema test', '1 rue du test');
INSERT INTO cinema.salle (id_cinema, capacite) VALUES ((SELECT MAX(id_cinema) FROM cinema.cinema), 1);

-- @accept salle : un cinéma peut avoir plusieurs salles
INSERT INTO cinema.ville (nom) VALUES ('Ville test');
INSERT INTO cinema.cinema (id_ville, nom, adresse) VALUES ((SELECT MAX(id_ville) FROM cinema.ville), 'Cinema test', '1 rue du test');
INSERT INTO cinema.salle (id_cinema, capacite) VALUES ((SELECT MAX(id_cinema) FROM cinema.cinema), 100);
INSERT INTO cinema.salle (id_cinema, capacite) VALUES ((SELECT MAX(id_cinema) FROM cinema.cinema), 200);


-- ---------------------------------------------------------------------
-- GENRE
-- ---------------------------------------------------------------------

-- @refuse genre : un genre est unique (UNIQUE)
INSERT INTO cinema.genre (genre) VALUES ('Genre test');
INSERT INTO cinema.genre (genre) VALUES ('Genre test');

-- @refuse genre : le libellé est obligatoire (NOT NULL)
INSERT INTO cinema.genre (genre) VALUES (NULL);


-- ---------------------------------------------------------------------
-- FILM
-- ---------------------------------------------------------------------

-- @refuse film : deux films ne peuvent pas avoir le même titre (UNIQUE)
INSERT INTO cinema.film (titre, duree, annee_sortie) VALUES ('Film test', 120, 2024);
INSERT INTO cinema.film (titre, duree, annee_sortie) VALUES ('Film test', 90, 2020);

-- @refuse film : la durée doit être strictement positive (durée 0)
INSERT INTO cinema.film (titre, duree, annee_sortie) VALUES ('Film test', 0, 2024);

-- @refuse film : la durée doit être strictement positive (durée négative)
INSERT INTO cinema.film (titre, duree, annee_sortie) VALUES ('Film test', -10, 2024);

-- @refuse film : la durée est obligatoire (NOT NULL)
INSERT INTO cinema.film (titre, duree, annee_sortie) VALUES ('Film test', NULL, 2024);

-- @refuse film : l'année de sortie est obligatoire (NOT NULL)
INSERT INTO cinema.film (titre, duree, annee_sortie) VALUES ('Film test', 120, NULL);

-- @refuse film : le titre est obligatoire (NOT NULL)
INSERT INTO cinema.film (titre, duree, annee_sortie) VALUES (NULL, 120, 2024);

-- @accept film : un film d'une minute est valide (cas limite)
INSERT INTO cinema.film (titre, duree, annee_sortie) VALUES ('Film test', 1, 2024);


-- ---------------------------------------------------------------------
-- FILM_GENRE
-- ---------------------------------------------------------------------

-- @refuse film_genre : un film ne peut pas avoir deux fois le même genre (clé primaire composite)
INSERT INTO cinema.film (titre, duree, annee_sortie) VALUES ('Film test', 120, 2024);
INSERT INTO cinema.genre (genre) VALUES ('Genre test');
INSERT INTO cinema.film_genre (id_film, id_genre) VALUES ((SELECT MAX(id_film) FROM cinema.film), (SELECT MAX(id_genre) FROM cinema.genre));
INSERT INTO cinema.film_genre (id_film, id_genre) VALUES ((SELECT MAX(id_film) FROM cinema.film), (SELECT MAX(id_genre) FROM cinema.genre));

-- @refuse film_genre : le film doit exister (clé étrangère)
INSERT INTO cinema.genre (genre) VALUES ('Genre test');
INSERT INTO cinema.film_genre (id_film, id_genre) VALUES (999999, (SELECT MAX(id_genre) FROM cinema.genre));

-- @refuse film_genre : le genre doit exister (clé étrangère)
INSERT INTO cinema.film (titre, duree, annee_sortie) VALUES ('Film test', 120, 2024);
INSERT INTO cinema.film_genre (id_film, id_genre) VALUES ((SELECT MAX(id_film) FROM cinema.film), 999999);

-- @accept film_genre : un film peut avoir plusieurs genres différents
INSERT INTO cinema.film (titre, duree, annee_sortie) VALUES ('Film test', 120, 2024);
INSERT INTO cinema.genre (genre) VALUES ('Genre test 1');
INSERT INTO cinema.genre (genre) VALUES ('Genre test 2');
INSERT INTO cinema.film_genre (id_film, id_genre) SELECT (SELECT MAX(id_film) FROM cinema.film), id_genre FROM cinema.genre WHERE genre IN ('Genre test 1', 'Genre test 2');

-- @accept film_genre : un même genre peut être partagé par plusieurs films
INSERT INTO cinema.film (titre, duree, annee_sortie) VALUES ('Film test 1', 120, 2024);
INSERT INTO cinema.film (titre, duree, annee_sortie) VALUES ('Film test 2', 100, 2023);
INSERT INTO cinema.genre (genre) VALUES ('Genre test');
INSERT INTO cinema.film_genre (id_film, id_genre) SELECT id_film, (SELECT MAX(id_genre) FROM cinema.genre) FROM cinema.film WHERE titre IN ('Film test 1', 'Film test 2');


-- ---------------------------------------------------------------------
-- SEANCE
-- ---------------------------------------------------------------------

-- @refuse séance : le prix doit être strictement positif (prix 0)
INSERT INTO cinema.ville (nom) VALUES ('Ville test');
INSERT INTO cinema.cinema (id_ville, nom, adresse) VALUES ((SELECT MAX(id_ville) FROM cinema.ville), 'Cinema test', '1 rue du test');
INSERT INTO cinema.salle (id_cinema, capacite) VALUES ((SELECT MAX(id_cinema) FROM cinema.cinema), 100);
INSERT INTO cinema.film (titre, duree, annee_sortie) VALUES ('Film test', 120, 2024);
INSERT INTO cinema.seance (id_salle, id_film, date_seance, heure_debut, prix) VALUES ((SELECT MAX(id_salle) FROM cinema.salle), (SELECT MAX(id_film) FROM cinema.film), '2026-12-20', '20:30', 0);

-- @refuse séance : le prix doit être strictement positif (prix négatif)
INSERT INTO cinema.ville (nom) VALUES ('Ville test');
INSERT INTO cinema.cinema (id_ville, nom, adresse) VALUES ((SELECT MAX(id_ville) FROM cinema.ville), 'Cinema test', '1 rue du test');
INSERT INTO cinema.salle (id_cinema, capacite) VALUES ((SELECT MAX(id_cinema) FROM cinema.cinema), 100);
INSERT INTO cinema.film (titre, duree, annee_sortie) VALUES ('Film test', 120, 2024);
INSERT INTO cinema.seance (id_salle, id_film, date_seance, heure_debut, prix) VALUES ((SELECT MAX(id_salle) FROM cinema.salle), (SELECT MAX(id_film) FROM cinema.film), '2026-12-20', '20:30', -5);

-- @refuse séance : le nombre de places vendues ne peut pas être négatif
INSERT INTO cinema.ville (nom) VALUES ('Ville test');
INSERT INTO cinema.cinema (id_ville, nom, adresse) VALUES ((SELECT MAX(id_ville) FROM cinema.ville), 'Cinema test', '1 rue du test');
INSERT INTO cinema.salle (id_cinema, capacite) VALUES ((SELECT MAX(id_cinema) FROM cinema.cinema), 100);
INSERT INTO cinema.film (titre, duree, annee_sortie) VALUES ('Film test', 120, 2024);
INSERT INTO cinema.seance (id_salle, id_film, date_seance, heure_debut, prix, places_vendues) VALUES ((SELECT MAX(id_salle) FROM cinema.salle), (SELECT MAX(id_film) FROM cinema.film), '2026-12-20', '20:30', 10, -1);

-- @refuse séance : la date est obligatoire (NOT NULL)
INSERT INTO cinema.ville (nom) VALUES ('Ville test');
INSERT INTO cinema.cinema (id_ville, nom, adresse) VALUES ((SELECT MAX(id_ville) FROM cinema.ville), 'Cinema test', '1 rue du test');
INSERT INTO cinema.salle (id_cinema, capacite) VALUES ((SELECT MAX(id_cinema) FROM cinema.cinema), 100);
INSERT INTO cinema.film (titre, duree, annee_sortie) VALUES ('Film test', 120, 2024);
INSERT INTO cinema.seance (id_salle, id_film, date_seance, heure_debut, prix) VALUES ((SELECT MAX(id_salle) FROM cinema.salle), (SELECT MAX(id_film) FROM cinema.film), NULL, '20:30', 10);

-- @refuse séance : l'heure de début est obligatoire (NOT NULL)
INSERT INTO cinema.ville (nom) VALUES ('Ville test');
INSERT INTO cinema.cinema (id_ville, nom, adresse) VALUES ((SELECT MAX(id_ville) FROM cinema.ville), 'Cinema test', '1 rue du test');
INSERT INTO cinema.salle (id_cinema, capacite) VALUES ((SELECT MAX(id_cinema) FROM cinema.cinema), 100);
INSERT INTO cinema.film (titre, duree, annee_sortie) VALUES ('Film test', 120, 2024);
INSERT INTO cinema.seance (id_salle, id_film, date_seance, heure_debut, prix) VALUES ((SELECT MAX(id_salle) FROM cinema.salle), (SELECT MAX(id_film) FROM cinema.film), '2026-12-20', NULL, 10);

-- @refuse séance : la salle doit exister (clé étrangère)
INSERT INTO cinema.film (titre, duree, annee_sortie) VALUES ('Film test', 120, 2024);
INSERT INTO cinema.seance (id_salle, id_film, date_seance, heure_debut, prix) VALUES (999999, (SELECT MAX(id_film) FROM cinema.film), '2026-12-20', '20:30', 10);

-- @refuse séance : le film doit exister (clé étrangère)
INSERT INTO cinema.ville (nom) VALUES ('Ville test');
INSERT INTO cinema.cinema (id_ville, nom, adresse) VALUES ((SELECT MAX(id_ville) FROM cinema.ville), 'Cinema test', '1 rue du test');
INSERT INTO cinema.salle (id_cinema, capacite) VALUES ((SELECT MAX(id_cinema) FROM cinema.cinema), 100);
INSERT INTO cinema.seance (id_salle, id_film, date_seance, heure_debut, prix) VALUES ((SELECT MAX(id_salle) FROM cinema.salle), 999999, '2026-12-20', '20:30', 10);

-- @accept séance : un prix de 1 est valide (cas limite)
INSERT INTO cinema.ville (nom) VALUES ('Ville test');
INSERT INTO cinema.cinema (id_ville, nom, adresse) VALUES ((SELECT MAX(id_ville) FROM cinema.ville), 'Cinema test', '1 rue du test');
INSERT INTO cinema.salle (id_cinema, capacite) VALUES ((SELECT MAX(id_cinema) FROM cinema.cinema), 100);
INSERT INTO cinema.film (titre, duree, annee_sortie) VALUES ('Film test', 120, 2024);
INSERT INTO cinema.seance (id_salle, id_film, date_seance, heure_debut, prix) VALUES ((SELECT MAX(id_salle) FROM cinema.salle), (SELECT MAX(id_film) FROM cinema.film), '2026-12-20', '20:30', 1);

-- @accept séance : le prix peut être NULL (prix à confirmer)
INSERT INTO cinema.ville (nom) VALUES ('Ville test');
INSERT INTO cinema.cinema (id_ville, nom, adresse) VALUES ((SELECT MAX(id_ville) FROM cinema.ville), 'Cinema test', '1 rue du test');
INSERT INTO cinema.salle (id_cinema, capacite) VALUES ((SELECT MAX(id_cinema) FROM cinema.cinema), 100);
INSERT INTO cinema.film (titre, duree, annee_sortie) VALUES ('Film test', 120, 2024);
INSERT INTO cinema.seance (id_salle, id_film, date_seance, heure_debut, prix) VALUES ((SELECT MAX(id_salle) FROM cinema.salle), (SELECT MAX(id_film) FROM cinema.film), '2026-12-20', '20:30', NULL);

-- @accept séance : 0 place vendue est valide (cas limite)
INSERT INTO cinema.ville (nom) VALUES ('Ville test');
INSERT INTO cinema.cinema (id_ville, nom, adresse) VALUES ((SELECT MAX(id_ville) FROM cinema.ville), 'Cinema test', '1 rue du test');
INSERT INTO cinema.salle (id_cinema, capacite) VALUES ((SELECT MAX(id_cinema) FROM cinema.cinema), 100);
INSERT INTO cinema.film (titre, duree, annee_sortie) VALUES ('Film test', 120, 2024);
INSERT INTO cinema.seance (id_salle, id_film, date_seance, heure_debut, prix, places_vendues) VALUES ((SELECT MAX(id_salle) FROM cinema.salle), (SELECT MAX(id_film) FROM cinema.film), '2026-12-20', '20:30', 10, 0);

-- @accept séance : un même film peut être projeté à plusieurs séances
INSERT INTO cinema.ville (nom) VALUES ('Ville test');
INSERT INTO cinema.cinema (id_ville, nom, adresse) VALUES ((SELECT MAX(id_ville) FROM cinema.ville), 'Cinema test', '1 rue du test');
INSERT INTO cinema.salle (id_cinema, capacite) VALUES ((SELECT MAX(id_cinema) FROM cinema.cinema), 100);
INSERT INTO cinema.film (titre, duree, annee_sortie) VALUES ('Film test', 120, 2024);
INSERT INTO cinema.seance (id_salle, id_film, date_seance, heure_debut, prix) VALUES ((SELECT MAX(id_salle) FROM cinema.salle), (SELECT MAX(id_film) FROM cinema.film), '2026-12-20', '14:00', 8);
INSERT INTO cinema.seance (id_salle, id_film, date_seance, heure_debut, prix) VALUES ((SELECT MAX(id_salle) FROM cinema.salle), (SELECT MAX(id_film) FROM cinema.film), '2026-12-20', '20:30', 10);