# Une proposition d'IA, vérifiée

## Prompt 1 : Génération du Mermaid à partir d'un croquis
1. **Prompt utilisé** (copié tel quel) :
genere moi le mermaid de se croquit (en cas de speculation, demande moi confirmation)
(croquis non fourni dans la documentation)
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
Vérification de la cohérence de la proposition et de son intérêt dans mon modèle.
4. **Ce que j'ai gardé, corrigé ou rejeté, et pourquoi** :
J'ai gardé l'idée et je l'ai mise en place, car je trouvais cela intéressant pour ce que je voulais faire, et elle réglait un problème que j'avais déjà constaté plus tôt mais que je ne savais pas encore comment résoudre.

## Prompt 2 : Génération des tests et adaptation globale au système de vérification

Il m'a aussi aidé à comprendre pourquoi une partie de la vérification ne s'opérait pas correctement sur mon programme, et il m'a aidé à le corriger en conséquence, afin que ma base de données soit adaptée au format attendu par la vérification.
(Je passe le format et les détails, car la discussion s'est faite en plusieurs étapes.)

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

## Prompt 5 : Vérification globale par agent

PS : jusqu'à présent, je me contentais d'utiliser de l'assistance. Cependant, pour faire la vérification globale, je suis passé par de l'agentique afin que la vérification soit plus efficace, grâce aux skills que j'ai intégrés à ce dernier pour d'autres projets (sans compter qu'au niveau des tokens, c'est aussi moins coûteux).

1. **Prompt utilisé** (copié tel quel) :
SANS RIEN MODIFIER : 
peut tu lire le readme puis le code et me dire si j'ai oublier des element de la consigne
regarde aussi le description.md et le diagrame.md et dit moi si j'ai oublier de specifier certaine chose dedans
2. **Proposition reçue** (extrait utile) :
    1. Code : ce qui manque par rapport à la consigne

    Ce qui manque au schéma (schema.sql)

    Les salles n'ont pas de nom. La consigne dit qu'une salle a un nom unique dans son cinéma (« Salle 1 » peut exister dans deux cinémas). Il manque donc la colonne nom, la contrainte UNIQUE (id_cinema, nom) et les noms dans seed.sql. Aujourd'hui, v_seance.salle renvoie l'identifiant de la salle au lieu de son nom.
    Rien n'empêche deux séances de commencer au même moment dans la même salle. La consigne l'interdit. Il faudrait UNIQUE (id_salle, date_seance, heure_debut) et un test @refuse qui le prouve.
    v_film ne respecte pas le contrat. Le README dit « une ligne = un film », or tes films 1, 3 et 9 ont deux genres et apparaissent donc deux fois. En plus, un film sans genre disparaîtrait de la vue, à cause de la jointure interne (JOIN).
    La règle « au moins 1 genre par film » n'est pas appliquée. La description l'affirme, mais rien dans le schéma ne l'impose.
    Rien ne limite les places vendues à la capacité de la salle. Tu l'as noté dans les limites, ce qui est bien, mais sans expliquer pourquoi : un CHECK ne peut pas lire une autre table, il faudrait un trigger.
    Le prix est un entier. Un prix comme 7,50 € est donc impossible. C'est défendable, mais seulement si c'est écrit comme une hypothèse.

    2. Ce qui manque dans description.md

    Règles de la consigne absentes ou mal placées

    Le nom de salle unique dans son cinéma.
    « Une salle ne commence pas deux séances au même moment » : c'est rangé dans les Limites alors que c'est une règle.
    Les places vendues comprises entre 0 et la capacité : tu écris seulement « initialisé à 0 ».
    On garde les séances passées et futures.
    Un prix inconnu est stocké en NULL : il est exclu des calculs de prix, mais la séance compte quand même.
    « Date de sortie » devrait être « année de sortie », comme dans le schéma.
    « Un nom et une adresse unique » est ambigu : est-ce que les deux sont uniques ?

    Hypothèses sans justification : le modèle demande « une phrase + pourquoi », or tes deux hypothèses n'ont pas de « pourquoi ». Il en manque aussi plusieurs :

    Plusieurs genres par film : la consigne dit « un genre », donc ce choix doit être justifié, avec sa conséquence sur v_film.
    La table ville : pourquoi l'avoir ajoutée.
    L'adresse unique : pourquoi.
    La date et l'heure séparées en deux colonnes : pourquoi, plutôt qu'un seul timestamp.
    Les prix en euros entiers.

    Ce qui n'est pas contraint, et pourquoi : le barème compte 2 points pour ça. Il faudrait expliquer :

    tes choix de types (TEXT, INT, identifiants générés automatiquement avec IDENTITY) ;
    ce qui reste libre dans le schéma : au moins une salle par cinéma, au moins un genre par film, places vendues ≤ capacité, année de sortie sans limite.

    3. Ce qui manque dans diagramme.md

    Un nom ne correspond pas au schéma : place_vendu dans le diagramme, places_vendues dans le schéma.
    SALLE n'a pas de nom.
    Deux cardinalités ne sont pas tranchées : « (0,N ou 1,N) » pour VILLE–CINEMA et « 1,N (ou 0,N) » pour CINEMA–SALLE. Il faut choisir. La consigne dit « une ou plusieurs salles », donc 1,N, et le diagramme devrait afficher ||--|{ au lieu de ||--o{.
    Les cardinalités sont données mais pas justifiées : il manque, pour chacune, la règle ou la contrainte d'où elle vient. Il faut aussi préciser que les minimums à 1 (film → genre, cinéma → salle) ne sont pas imposés par le schéma.
    Le libellé VILLE–CINEMA se lit à l'envers : « est situé dans » dit qu'une ville est située dans un cinéma. « Contient » irait mieux.

3. **Ce que j'ai vérifié, et comment** (petit jeu de données, contre-exemple,
   calcul à la main...) :
4. **Ce que j'ai gardé, corrigé ou rejeté, et pourquoi** :
J'ai vérifié ses propositions et j'ai adapté mes modifications aux différents choix techniques que j'ai faits (exemple : je suis parti du principe que id_salle servirait aussi de nom à la salle, et j'ai volontairement « ignoré » la suggestion en rapport avec v_film, du fait des choix techniques que j'ai faits au début du projet (mes excuses d'avance si cela vient à perturber la correction, je n'avais pas réalisé que cela impacterait v_film en partant dans ce sens)).
Par ailleurs, je me rends compte que dans la partie description.md, il y a plein de choses que je ne note pas, car cela me paraît évident (je savais déjà que je n'étais pas très bon pour mettre mes idées sur papier (dans leur intégralité), mais cela me confirme qu'il faut vraiment que je travaille ce point).
Par ailleurs, je suis parti du principe que CCD dans les consigne (qui est en commentaire html) est un piege pour l'agentique et n'est donc pas une consigne reel.