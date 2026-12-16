-- =====================================================================
-- Cinémas de Dijon - schéma
-- Exécuté par le vérificateur sur une base vide, dans le schéma public.
-- Pas de CREATE SCHEMA, pas de CREATE DATABASE.
-- =====================================================================

-- Vos tables (CREATE TABLE ...) avec leurs contraintes.

\set QUIET on
CREATE TABLE ville (
    id_ville INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom      TEXT NOT NULL UNIQUE
);

CREATE TABLE cinema (
    id_cinema INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_ville  INT  NOT NULL REFERENCES ville (id_ville),
    nom       TEXT NOT NULL UNIQUE,
    adresse   TEXT NOT NULL UNIQUE
);

CREATE TABLE salle (
    id_salle  INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_cinema INT NOT NULL REFERENCES cinema (id_cinema),
    capacite  INT NOT NULL CHECK (capacite > 0)
);

CREATE TABLE genre (
    id_genre INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    genre    TEXT NOT NULL UNIQUE
);

CREATE TABLE film (
    id_film INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    titre         TEXT NOT NULL UNIQUE,
    duree         INT  NOT NULL CHECK (duree > 0),
    annee_sortie  INT  NOT NULL
);

-- Table d'association : la clé primaire composite empêche
-- qu'un film ait deux fois le même genre.
CREATE TABLE film_genre (
    id_film  INT NOT NULL REFERENCES film (id_film),
    id_genre INT NOT NULL REFERENCES genre (id_genre),
    PRIMARY KEY (id_film, id_genre)
);

CREATE TABLE seance (
    id_seance   INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_salle    INT  NOT NULL REFERENCES salle (id_salle),
    id_film     INT  NOT NULL REFERENCES film (id_film),
    date_seance DATE NOT NULL,
    heure_debut TIME NOT NULL,
    -- NUMERIC(6,2) : prix en euros avec centimes (ex. 7.50), sans erreur
    -- d'arrondi. NULL = prix à confirmer.
    prix        NUMERIC(6, 2) CHECK (prix > 0),
    places_vendues INT NOT NULL DEFAULT 0 CHECK (places_vendues >= 0),
    -- Une salle ne commence pas deux séances au même moment.
    UNIQUE (id_salle, date_seance, heure_debut)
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

CREATE VIEW v_cinema AS
SELECT c.nom AS cinema
FROM cinema c;

CREATE VIEW v_film AS
SELECT f.titre AS film,
    g.genre,
    f.duree AS duree_min
FROM film f
JOIN film_genre fg ON fg.id_film = f.id_film
JOIN genre g       ON g.id_genre = fg.id_genre;

CREATE VIEW v_seance AS
SELECT c.nom AS cinema,
    sa.id_salle AS salle,
    f.titre AS film,
    (s.date_seance + s.heure_debut) AS debut,
    sa.capacite,
    s.places_vendues,
    s.prix
FROM seance s
JOIN salle sa  ON sa.id_salle = s.id_salle
JOIN cinema c  ON c.id_cinema = sa.id_cinema
JOIN film f    ON f.id_film = s.id_film;