# Description fonctionnelle

## Ce que la base doit permettre
La base de données permettra à un utilisateur (depuis le site) d'avoir la liste des différents cinémas ainsi que des séances et des films proposés.

## Entités et règles métier
- Une ville a un nom unique
- Une ville peut avoir plusieurs cinémas
- Un cinéma a un nom et une adresse unique
- Un cinéma peut avoir plusieurs salles
- Une salle est rattachée à un cinéma
- Une salle possède une capacité
- Une séance a une salle, un film, un prix (défini ou à confirmer), une date et une heure de début
- Un film a un titre unique, une durée (en minutes), une date de sortie et au moins 1 genre
- Un genre est unique
- Un prix et une capacité sont strictement positifs
- Un film ne peut pas avoir 2 fois le même genre
- Une séance possède un nombre de places vendues (initialisé à 0)

## Hypothèses
- Une séance ne projette qu'un film, pas de doubles programmes
- Un film peut avoir plusieurs genres
<!-- Ce que le sujet ne dit pas et que vous avez décidé. Une hypothèse = une
     phrase + pourquoi. Exemple : « Une séance ne projette qu'un film : les
     doubles programmes sont hors sujet. » -->

## Limites connues
- Un seul prix, pas de tarif réduit
- Deux séances ne peuvent pas être dans la même salle en même temps
- Il est possible de vendre plus de places que la capacité d'accueil de la salle
<!-- Ce que votre modèle ne gère pas (encore). -->