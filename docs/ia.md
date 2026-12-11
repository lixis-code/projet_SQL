# Une proposition d'IA, vérifiée

## Prompt 1 : Generation du merdaid a partir d'un croquit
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

## Prompt 2 : Generation des test et adaptation global au systeme de verification

1. **Prompt utilisé** (copié tel quel) :
(j'ai oublier de concerver le promp)
Je lui ai demander de me generer les test en lui redonnant les consigne ainsi que se que j'attendait (tester tout les NOT NULL a la mains aurait ete un peut fastidieux autrement)
2. **Proposition reçue** (extrait utile) :

3. **Ce que j'ai vérifié, et comment** (petit jeu de données, contre-exemple,
   calcul à la main...) :
Il avait generer les test sans prendre en compte les commande de verification (car j'avait oublier de lui fournir)

4. **Ce que j'ai gardé, corrigé ou rejeté, et pourquoi** :

5. **Ce que j'aurais dû préciser dans le prompt** :
j'aurait du lui donner la systaxe de verification

Par ailleur, suite a sa, il m a aussi aider a comprendre pourquoi est ce que une partie de la verification ne s'operait pas correctement sur mon programe et ma aider a le corriger en concequence afin que ma base de donner soit adapter au format attendu par la verification
(je passe le format car la discution c'est faite en plusieurs etape)

## Prompt 3 : Generation des seed

1. **Prompt utilisé** (copié tel quel) :
il faut maintenant generer de la data pour la base de donner, voici la consigne : 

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
le fichier seed.sql 
3. **Ce que j'ai vérifié, et comment** (petit jeu de données, contre-exemple,
   calcul à la main...) :
verification a la mains
4. **Ce que j'ai gardé, corrigé ou rejeté, et pourquoi** :
tout m'avait l'air bon donc je n'est pas juger utile de le modifier
5. **Ce que j'aurais dû préciser dans le prompt** :