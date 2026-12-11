# Diagramme

<!-- Diagramme entité-relation en Mermaid (rendu par GitHub). -->

```mermaid
erDiagram
    VILLE {
        int id_ville PK
        text nom UK
    }

    CINEMA {
        int id_cinema PK
        int id_ville FK
        text nom UK
        text adresse UK
    }

    SALLE {
        int id_salle PK
        int id_cinema FK
        int capacite
    }

    GENRE {
        int id_genre PK
        text genre UK
    }

    FILM {
        int id_film PK
        text titre UK
        int annee_sortie
        int duree
    }

    FILM_GENRE {
        int id_film PK, FK
        int id_genre PK, FK
    }

    SEANCE {
        int id_seance PK
        int id_salle FK
        int id_film FK
        date date_seance
        time heure_debut
        int prix
        int place_vendu
    }

    VILLE ||--o{ CINEMA : "est situe dans"
    CINEMA ||--o{ SALLE : "possede"
    SALLE ||--o{ SEANCE : "accueille"
    FILM ||--o{ SEANCE : "est projete lors de"
    FILM ||--|{ FILM_GENRE : "possede"
    GENRE ||--o{ FILM_GENRE : "classe"
```

## Cardinalités

<!-- Lisez chaque relation dans les deux sens, en français. -->
* **VILLE — CINEMA** :
  * *De `VILLE` vers `CINEMA` (0,N ou 1,N)* : Une ville peut contenir **zéro, un ou plusieurs** cinémas.
  * *De `CINEMA` vers `VILLE` (1,1)* : Un cinéma est situé dans **une et une seule** ville.

* **CINEMA — SALLE** :
  * *De `CINEMA` vers `SALLE` (1,N)* : Un cinéma possède **une ou plusieurs** salles (ou **zéro ou plusieurs** : `0,N`).
  * *De `SALLE` vers `CINEMA` (1,1)* : Une salle appartient à **un et un seul** cinéma.

* **SALLE — SEANCE** :
  * *De `SALLE` vers `SEANCE` (0,N)* : Une salle peut accueillir **zéro, une ou plusieurs** séances.
  * *De `SEANCE` vers `SALLE` (1,1)* : Une séance se déroule dans **une et une seule** salle.

* **FILM — SEANCE** :
  * *De `FILM` vers `SEANCE` (0,N)* : Un film peut être programmé lors de **zéro, une ou plusieurs** séances.
  * *De `SEANCE` vers `FILM` (1,1)* : Une séance projette **un et un seul** film.

* **FILM — GENRE (via `FILM_GENRE` — relation N,N)** :
  * *De `FILM` vers `GENRE` (1,N)* : Un film appartient à **un ou plusieurs** genres.
  * *De `GENRE` vers `FILM` (0,N)* : Un genre peut regrouper **zéro, un ou plusieurs** films.
  * *Table d'association `FILM_GENRE`* : Possède une clé primaire composite `(id_film, id_genre)` qui relie chaque film à ses différents genres.