-- =====================================================================
-- Cinémas de Dijon - schéma
-- Exécuté par le vérificateur sur une base vide, dans le schéma public.
-- Pas de CREATE SCHEMA, pas de CREATE DATABASE.
-- =====================================================================

-- Vos tables (CREATE TABLE ...) avec leurs contraintes.

\set QUIET on
SET client_min_messages = warning;
DROP SCHEMA IF EXISTS cinema CASCADE;
CREATE SCHEMA cinema;
RESET client_min_messages;

CREATE TABLE cinema.ville (
    id_ville INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom      TEXT NOT NULL UNIQUE
);

CREATE TABLE cinema.cinema (
    id_cinema INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_ville  INT  NOT NULL REFERENCES cinema.ville (id_ville),
    nom       TEXT NOT NULL UNIQUE,
    adresse   TEXT NOT NULL UNIQUE
);

CREATE TABLE cinema.salle (
    id_salle  INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_cinema INT NOT NULL REFERENCES cinema.cinema (id_cinema),
    capacite  INT NOT NULL CHECK (capacite > 0)
);

CREATE TABLE cinema.genre (
    id_genre INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    genre    TEXT NOT NULL UNIQUE
);

CREATE TABLE cinema.film (
    id_film INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    titre         TEXT NOT NULL UNIQUE,
    duree         INT  NOT NULL CHECK (duree > 0),
    annee_sortie  INT  NOT NULL
);

-- Table d'association : la clé primaire composite empêche
-- qu'un film ait deux fois le même genre.
CREATE TABLE cinema.film_genre (
    id_film  INT NOT NULL REFERENCES cinema.film (id_film),
    id_genre INT NOT NULL REFERENCES cinema.genre (id_genre),
    PRIMARY KEY (id_film, id_genre)
);

CREATE TABLE cinema.seance (
    id_seance   INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_salle    INT  NOT NULL REFERENCES cinema.salle (id_salle),
    id_film     INT  NOT NULL REFERENCES cinema.film (id_film),
    date_seance DATE NOT NULL,
    heure_debut TIME NOT NULL,
    prix        INT CHECK (prix > 0),
    places_vendues INT NOT NULL DEFAULT 0 CHECK (places_vendues >= 0)
);

-- ---------------------------------------------------------------------
-- Contrat imposé : ces trois vues, avec exactement ces noms de colonnes.
-- Le vérificateur calcule les résultats attendus à partir d'elles.
-- ---------------------------------------------------------------------
-- CREATE VIEW v_cinema AS SELECT ... AS cinema FROM ...;
-- CREATE VIEW v_film   AS SELECT ... AS film, ... AS genre, ... AS duree_min FROM ...;
-- CREATE VIEW v_seance AS SELECT ... AS cinema, ... AS salle, ... AS film,
--                                ... AS debut, ... AS capacite,
--                                ... AS places_vendues, ... AS prix
--                         FROM ...;

-- Schéma PostgreSQL : base de données cinéma
-- Généré à partir de diagramme.md et description.md

CREATE VIEW cinema.v_cinema AS
SELECT c.nom AS cinema
FROM cinema.cinema c;

CREATE VIEW cinema.v_film AS
SELECT f.titre AS film,
    g.genre,
    f.duree AS duree_min
FROM cinema.film f
JOIN cinema.film_genre fg ON fg.id_film = f.id_film
JOIN cinema.genre g       ON g.id_genre = fg.id_genre;

CREATE VIEW cinema.v_seance AS
SELECT c.nom AS cinema,
    sa.id_salle AS salle,
    f.titre AS film,
    (s.date_seance + s.heure_debut) AS debut,
    sa.capacite,
    s.places_vendues,
    s.prix
FROM cinema.seance s
JOIN cinema.salle sa  ON sa.id_salle = s.id_salle
JOIN cinema.cinema c  ON c.id_cinema = sa.id_cinema
JOIN cinema.film f    ON f.id_film = s.id_film;