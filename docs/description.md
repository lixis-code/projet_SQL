# Description fonctionnelle

## Ce que la base doit permettre
La base de données permettra à un utilisateur (depuis le site) d'avoir la liste des différents cinémas, ainsi que des séances et des films proposés.
Elle doit aussi répondre à des questions sur la programmation, par exemple : « quelle séance a fait salle comble cette semaine ? » ou « quels films peut-on voir à moins de 7 € ? ».

## Entités et règles métier
- Une ville a un nom unique
- Une ville peut avoir plusieurs cinémas
- Un cinéma a un nom unique et une adresse unique
- Un cinéma peut avoir plusieurs salles
- Un cinéma peut n'avoir aucune séance programmée
- Une salle est rattachée à un cinéma
- Une salle possède une capacité (en nombre de places)
- Une séance a une salle, un film, un prix (défini ou à confirmer), une date et une heure de début
- Un film a un titre unique, une durée (en minutes), une année de sortie et au moins 1 genre (règle non imposée par le schéma, voir les limites)
- Un genre est unique
- Un prix, une capacité et une durée sont strictement positifs
- Un film ne peut pas avoir 2 fois le même genre
- Une séance possède un nombre de places vendues (initialisé à 0), compris entre 0 et la capacité de la salle (la borne maximale n'est pas imposée par le schéma, voir les limites)
- Une salle ne commence pas deux séances au même moment (même salle, même date, même heure de début)
- Une séance à prix inconnu reste programmée
- On garde les séances passées et on enregistre les séances futures : aucune séance n'est supprimée une fois passée

## Définitions utilisées par les requêtes
- **Semaine de référence** : du lundi 11 janvier 2027 à 00:00 (inclus) au lundi 18 janvier 2027 à 00:00 (exclu). Comparer sur cet intervalle évite d'oublier les séances du dimanche 17 au soir, puisque le début d'une séance contient une heure.
- **Taux de remplissage** : `places_vendues * 100 / capacite`, en %, calculé avec des décimales (pas de division entière).
- **Prix inconnu** : exclu des calculs de prix (moyenne, comparaison à 7 €), mais la séance compte quand même comme programmée.

## Hypothèses
- Une séance ne projette qu'un film, pas de doubles programmes
- Un film peut avoir plusieurs genres (ex. comédie et drame) : un seul genre par film ne décrit pas bien beaucoup de films. Les genres sont donc dans une table d'association `film_genre`.
  Conséquence sur la vue imposée `v_film` : elle renvoie **une ligne par couple (film, genre)**. Un film à deux genres y apparaît donc deux fois, au lieu d'« une ligne = un film » comme dans le contrat. Les requêtes qui partent de `v_film` utilisent `DISTINCT` pour ne compter chaque film qu'une fois (voir Q4).
  De plus, `v_film` fait une jointure interne avec les genres : un film sans genre n'y apparaîtrait pas.
- L'identifiant d'une salle (`id_salle`) lui sert de nom : il est unique dans toute la base, donc a fortiori dans son cinéma, et évite d'ajouter une colonne `nom` que le site n'exploite pas. C'est cet identifiant que renvoie la colonne `salle` de `v_seance`.
- Un prix est en euros avec au plus 2 décimales (`NUMERIC(6,2)`, ex. 7,50 €) : les tarifs de cinéma ne sont pas toujours ronds, et `NUMERIC` évite les erreurs d'arrondi des nombres à virgule flottante. Un prix doit être strictement positif ; un prix inconnu est NULL.
- Les villes sont dans une table à part (`ville`) : le site regroupe des cinémas de Dijon et de son agglomération (Quetigny, Chenôve...), et une table évite d'écrire la même ville de plusieurs façons.
- L'adresse d'un cinéma est unique : deux cinémas différents ne peuvent pas se trouver à la même adresse.
- La date et l'heure de début d'une séance sont stockées dans deux colonnes (`date_seance` et `heure_debut`) pour pouvoir chercher facilement les séances d'un jour donné. La vue `v_seance` les recombine en un seul `debut` (date avec heure), comme le demande le contrat.
- Une séance qui vient d'être créée n'a encore vendu aucune place : `places_vendues` vaut 0 par défaut.
<!-- Ce que le sujet ne dit pas et que vous avez décidé. Une hypothèse = une
     phrase + pourquoi. Exemple : « Une séance ne projette qu'un film : les
     doubles programmes sont hors sujet. » -->

## Choix du schéma
- **Clés primaires** : un identifiant entier généré automatiquement (`INT GENERATED ALWAYS AS IDENTITY`) dans chaque table, sauf `film_genre`, dont la clé primaire est le couple `(id_film, id_genre)`. Les noms et les titres peuvent changer : un identifiant technique évite de modifier toutes les tables qui y font référence.
- **Types** :
  - `TEXT` pour les noms, titres, adresses et genres : PostgreSQL n'impose pas de longueur maximale, et le sujet n'en donne aucune.
  - `INT` pour la capacité, la durée, l'année de sortie et les places vendues : ce sont des nombres entiers.
  - `NUMERIC(6,2)` pour le prix (voir les hypothèses).
  - `DATE` et `TIME` pour le début d'une séance (voir les hypothèses).
- **Contraintes** :
  - `NOT NULL` sur toutes les colonnes obligatoires. Seul le prix peut être NULL (prix à confirmer).
  - `UNIQUE` sur le nom d'une ville, le nom et l'adresse d'un cinéma, le titre d'un film, le libellé d'un genre, et sur le couple (salle, date, heure de début) d'une séance.
  - `CHECK` : capacité, durée et prix strictement positifs, places vendues positives ou nulles.
  - Clés étrangères : chaque cinéma a une ville, chaque salle un cinéma, chaque séance une salle et un film, et `film_genre` relie des films et des genres qui existent.
- **Ce qui n'est pas contraint, et pourquoi** : voir les limites ci-dessous. Ce sont toutes des règles qui demandent de comparer avec une autre table ou une autre ligne : un `CHECK` ne peut lire que la ligne en cours, il faudrait un trigger.

## Limites connues
- Un seul prix, pas de tarif réduit
- Seul le début identique est interdit : deux séances qui se chevauchent dans la même salle (ex. 20:00 et 21:00 pour un film de 2 h) restent possibles, car le vérifier demanderait de comparer avec la durée du film (contrainte d'exclusion ou trigger)
- Il est possible de vendre plus de places que la capacité d'accueil de la salle : la capacité est dans la table `salle` et les places vendues dans la table `seance`, or un `CHECK` ne peut pas comparer deux tables. Il faudrait un trigger.
- Rien n'oblige un film à avoir au moins un genre : les genres sont dans une autre table (`film_genre`), et ni un `CHECK` ni une clé étrangère ne peuvent exiger qu'une ligne de `film` ait une ligne correspondante ailleurs. Il faudrait un trigger vérifié en fin de transaction, ce qui obligerait à insérer chaque film et ses genres dans la même transaction. La règle est donc respectée par les données insérées (tous les films du seed ont au moins un genre), pas par la base. Un film sans genre n'apparaîtrait pas dans `v_film`.
- Rien n'oblige un cinéma à avoir au moins une salle, pour la même raison (il faudrait un trigger). Tous les cinémas du seed en ont au moins une.
- L'année de sortie n'est pas bornée : une année absurde (ex. 1500 ou 3000) serait acceptée. On aurait pu ajouter un `CHECK`, mais choisir des bornes fixes est arbitraire (une année future peut être légitime pour un film annoncé).
<!-- Ce que votre modèle ne gère pas (encore). -->
