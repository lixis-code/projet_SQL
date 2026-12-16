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
        numeric prix
        int places_vendues
    }

    VILLE ||--o{ CINEMA : "contient"
    CINEMA ||--|{ SALLE : "possède"
    SALLE ||--o{ SEANCE : "accueille"
    FILM ||--o{ SEANCE : "est projeté lors de"
    FILM ||--|{ FILM_GENRE : "possède"
    GENRE ||--o{ FILM_GENRE : "classe"
```

Contrainte non visible dans le diagramme : `SEANCE` porte une contrainte
`UNIQUE (id_salle, date_seance, heure_debut)` (une salle ne commence pas deux
séances au même moment). Mermaid ne sait marquer `UK` que colonne par colonne.

## Cardinalités

<!-- Lisez chaque relation dans les deux sens, en français. -->
* **VILLE — CINEMA** :
  * *De `VILLE` vers `CINEMA` (0,N)* : Une ville contient **zéro, un ou plusieurs** cinémas.
    Justification : on peut enregistrer une ville avant d'y ajouter son cinéma, et rien n'oblige une ville à en avoir un.
  * *De `CINEMA` vers `VILLE` (1,1)* : Un cinéma est situé dans **une et une seule** ville.
    Justification : un cinéma a une seule adresse. Dans le schéma, `cinema.id_ville` est `NOT NULL` et référence `ville`.

* **CINEMA — SALLE** :
  * *De `CINEMA` vers `SALLE` (1,N)* : Un cinéma possède **une ou plusieurs** salles.
    Justification : c'est une règle du sujet (« un cinéma a une ou plusieurs salles »).
    Limite : le minimum de 1 n'est pas imposé par le schéma. Une clé étrangère ne peut pas obliger une ligne de `cinema` à avoir une ligne dans `salle`, il faudrait un trigger. C'est donc aux données d'insertion de respecter cette règle.
  * *De `SALLE` vers `CINEMA` (1,1)* : Une salle appartient à **un et un seul** cinéma.
    Justification : `salle.id_cinema` est `NOT NULL` et référence `cinema`.

* **SALLE — SEANCE** :
  * *De `SALLE` vers `SEANCE` (0,N)* : Une salle accueille **zéro, une ou plusieurs** séances.
    Justification : une salle peut ne rien avoir de programmé (le sujet dit qu'un cinéma peut n'avoir aucune séance).
  * *De `SEANCE` vers `SALLE` (1,1)* : Une séance se déroule dans **une et une seule** salle.
    Justification : `seance.id_salle` est `NOT NULL` et référence `salle`.

* **FILM — SEANCE** :
  * *De `FILM` vers `SEANCE` (0,N)* : Un film est programmé lors de **zéro, une ou plusieurs** séances.
    Justification : un film peut être au catalogue sans séance (le sujet demande un film sans séance dans la semaine).
  * *De `SEANCE` vers `FILM` (1,1)* : Une séance projette **un et un seul** film.
    Justification : `seance.id_film` est `NOT NULL` et référence `film` (pas de double programme).

* **FILM — GENRE (via `FILM_GENRE` — relation N,N)** :
  * *De `FILM` vers `GENRE` (1,N)* : Un film appartient à **un ou plusieurs** genres.
    Justification : le sujet donne un genre à chaque film ; on a choisi d'en autoriser plusieurs (voir les hypothèses de `description.md`).
    Limite : le minimum de 1 n'est pas imposé par le schéma (même raison que pour les salles : il faudrait un trigger).
  * *De `GENRE` vers `FILM` (0,N)* : Un genre regroupe **zéro, un ou plusieurs** films.
    Justification : on peut créer un genre avant d'avoir un film qui le porte.
  * *Table d'association `FILM_GENRE`* : sa clé primaire composite `(id_film, id_genre)` relie chaque film à ses genres et empêche qu'un film ait deux fois le même genre.
