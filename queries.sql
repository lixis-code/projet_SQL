-- =====================================================================
-- Cinémas de Dijon - requêtes
-- Une seule requête SELECT après chaque marqueur « -- Qn ». Ne changez
-- ni les marqueurs ni les noms de colonnes demandés.
-- Semaine de référence : du lundi 11 au dimanche 17 janvier 2027.
-- =====================================================================

-- Q1 Séances de la semaine et prix moyen, pour chaque cinéma (cinema, nb_seances, prix_moyen)
-- Semaine = de lundi 11/01 à 00:00 (inclus) à lundi 18/01 à 00:00 (exclu).
-- On part de v_cinema (LEFT JOIN) pour garder les cinémas sans séance dans
-- la semaine : ils sortent avec 0 séance et un prix moyen NULL.
-- Le filtre sur la semaine est dans le ON, pas dans un WHERE, sinon le
-- LEFT JOIN redeviendrait une jointure interne.
-- AVG ignore les prix inconnus (NULL), mais COUNT(s.film) compte la séance.
SELECT c.cinema,
    COUNT(s.film)         AS nb_seances,
    ROUND(AVG(s.prix), 2) AS prix_moyen
FROM v_cinema c
LEFT JOIN v_seance s
    ON s.cinema = c.cinema
    AND s.debut >= TIMESTAMP '2027-01-11 00:00'
    AND s.debut <  TIMESTAMP '2027-01-18 00:00'
GROUP BY c.cinema;


-- Q2 Séance la moins remplie, ex æquo compris (cinema, salle, film, debut, taux_remplissage)
-- Taux de remplissage en pourcentage = 100 * places vendues / capacité.
SELECT cinema, salle, film, debut,
    ROUND(100.0 * places_vendues / capacite, 2) AS taux_remplissage
FROM v_seance
WHERE debut >= TIMESTAMP '2027-01-11 00:00'
    AND debut <  TIMESTAMP '2027-01-18 00:00'
ORDER BY 1.0 * places_vendues / capacite
FETCH FIRST 1 ROW WITH TIES;


-- Q3 Films projetés dans au moins 3 cinémas (film, nb_cinemas)
SELECT film,
    COUNT(DISTINCT cinema) AS nb_cinemas
FROM v_seance
WHERE debut >= TIMESTAMP '2027-01-11 00:00'
    AND debut <  TIMESTAMP '2027-01-18 00:00'
GROUP BY film
HAVING COUNT(DISTINCT cinema) >= 3
ORDER BY nb_cinemas DESC, film;


-- Q4 Films sans aucune séance de la semaine à moins de 7 € (film)
-- Un prix inconnu (NULL) n'est pas écarte
SELECT DISTINCT f.film
FROM v_film f
WHERE NOT EXISTS (
    SELECT 1
    FROM v_seance s
    WHERE s.film = f.film
        AND s.debut >= TIMESTAMP '2027-01-11 00:00'
        AND s.debut <  TIMESTAMP '2027-01-18 00:00'
        AND s.prix < 7
);


-- Q5 Top 3 des films par places vendues, ex æquo compris (film, places_vendues)
SELECT film, SUM(places_vendues) AS places_vendues
FROM v_seance
WHERE debut >= TIMESTAMP '2027-01-11 00:00'
    AND debut <  TIMESTAMP '2027-01-18 00:00'
GROUP BY film
ORDER BY SUM(places_vendues) DESC
FETCH FIRST 3 ROWS WITH TIES;
