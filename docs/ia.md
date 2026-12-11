# Une proposition d'IA, vérifiée

## Prompt 1
1. **Prompt utilisé** (copié tel quel) :
genere moi le mermaid de se croquit (en cas de speculation, demande moi confirmation)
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
        int id_genre FK
        text titre
        int annee_sortie
        int duree
    }

    SEANCE {
        int id_seance PK
        int id_salle FK
        int id_film FK
        date date_seance
        time heure_debut
        int prix
    }

    VILLE ||--o{ CINEMA : "est situe dans"
    CINEMA ||--o{ SALLE : "possede"
    SALLE ||--o{ SEANCE : "accueille"
    FILM ||--o{ SEANCE : "est projete lors de"
    GENRE ||--o{ FILM : "classe"
```
2. **Proposition reçue** (extrait utile) :
Diagrame precedement montrer + proposition d'amelioration : 
Si un film peut avoir plusieurs genres (comme mentionné en haut de ton croquis), il faudra ajouter une table d'association `FILM_GENRE` pour passer sur une relation `N,N`.
3. **Ce que j'ai vérifié, et comment** (petit jeu de données, contre-exemple,
   calcul à la main...) :

4. **Ce que j'ai gardé, corrigé ou rejeté, et pourquoi** :
J'ai garder l'idée et mise en place car je trouvait cela interessant pour se que je voulait faire et reglait un probleme que j'avait deja constater plus tot mais que je ne savait pas encore comment resoudre.
5. **Ce que j'aurais dû préciser dans le prompt** :

## Prompt 2

1. **Prompt utilisé** (copié tel quel) :

2. **Proposition reçue** (extrait utile) :

3. **Ce que j'ai vérifié, et comment** (petit jeu de données, contre-exemple,
   calcul à la main...) :

4. **Ce que j'ai gardé, corrigé ou rejeté, et pourquoi** :

5. **Ce que j'aurais dû préciser dans le prompt** :










<!--patern-->
1. **Prompt utilisé** (copié tel quel) :

2. **Proposition reçue** (extrait utile) :

3. **Ce que j'ai vérifié, et comment** (petit jeu de données, contre-exemple,
   calcul à la main...) :

4. **Ce que j'ai gardé, corrigé ou rejeté, et pourquoi** :

5. **Ce que j'aurais dû préciser dans le prompt** :