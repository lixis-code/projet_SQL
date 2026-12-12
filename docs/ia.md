# Une proposition d'IA, vérifiée

## Prompt 1 : Génération du Mermaid à partir d'un croquis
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
Diagramme précédemment montré + proposition d'amélioration :
Si un film peut avoir plusieurs genres (comme mentionné en haut de ton croquis), il faudra ajouter une table d'association `FILM_GENRE` pour passer sur une relation `N,N`.
3. **Ce que j'ai vérifié, et comment** (petit jeu de données, contre-exemple,
   calcul à la main...) :

4. **Ce que j'ai gardé, corrigé ou rejeté, et pourquoi** :
J'ai gardé l'idée et je l'ai mise en place, car je trouvais cela intéressant pour ce que je voulais faire, et elle réglait un problème que j'avais déjà constaté plus tôt mais que je ne savais pas encore comment résoudre.
5. **Ce que j'aurais dû préciser dans le prompt** :

## Prompt 2 : Génération des tests et adaptation globale au système de vérification

1. **Prompt utilisé** (copié tel quel) :
(j'ai oublié de conserver le prompt)
Je lui ai demandé de me générer les tests en lui redonnant les consignes ainsi que ce que j'attendais (tester tous les NOT NULL à la main aurait été un peu fastidieux autrement)
2. **Proposition reçue** (extrait utile) :

3. **Ce que j'ai vérifié, et comment** (petit jeu de données, contre-exemple,
   calcul à la main...) :
Il avait généré les tests sans prendre en compte les commandes de vérification (car j'avais oublié de les lui fournir)

4. **Ce que j'ai gardé, corrigé ou rejeté, et pourquoi** :

5. **Ce que j'aurais dû préciser dans le prompt** :
J'aurais dû lui donner la syntaxe de vérification

Par ailleurs, suite à ça, il m'a aussi aidé à comprendre pourquoi est-ce qu'une partie de la vérification ne s'opérait pas correctement sur mon programme, et il m'a aidé à le corriger en conséquence afin que ma base de données soit adaptée au format attendu par la vérification
(je passe le format car la discussion s'est faite en plusieurs étapes)

## Prompt 3 : Génération des seeds

1. **Prompt utilisé** (copié tel quel) :
il faut generer de la data pour la base de donner, voici la consigne : 

Pas besoin de volume : il faut des cas qui piègent les requêtes fausses.
Au moins 4 cinémas, 10 films, 3 genres, et :

- un cinéma sans séance dans la semaine, un film sans séance dans la semaine ;
- une séance à prix inconnu ;
- une séance le dimanche 17 janvier après 20 h ;
- une séance avant la semaine, une séance après ;
- une séance complète dans la semaine ;
- un film projeté dans au moins 3 cinémas dans la semaine ;
- deux séances ex æquo au taux de remplissage le plus bas.
2. **Proposition reçue** (extrait utile) :
Le fichier seed.sql
3. **Ce que j'ai vérifié, et comment** (petit jeu de données, contre-exemple,
   calcul à la main...) :
Vérification à la main
4. **Ce que j'ai gardé, corrigé ou rejeté, et pourquoi** :
Tout m'avait l'air bon, donc je n'ai pas jugé utile de le modifier
5. **Ce que j'aurais dû préciser dans le prompt** :

## Prompt 4 : Correction d'orthographe

1. **Prompt utilisé** (copié tel quel) :
sans modifier le contenu, corrige les faute d'orthographe
2. **Proposition reçue** (extrait utile) :
Fichier sans fautes d'orthographe
3. **Ce que j'ai vérifié, et comment** (petit jeu de données, contre-exemple,
   calcul à la main...) :
Étant donné mon niveau pitoyable en orthographe, je lui ai simplement fait confiance (il faut dire que sur ce point, j'en suis en partie dépendant depuis que les IA sont apparues)
4. **Ce que j'ai gardé, corrigé ou rejeté, et pourquoi** :
J'ai tout gardé
5. **Ce que j'aurais dû préciser dans le prompt** :