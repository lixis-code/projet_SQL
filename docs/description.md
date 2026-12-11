# Description fonctionnelle

## Ce que la base doit permettre
la base de donner permettra a un utilisateur (depuis le site) d'avoir la liste des different cinema ainsi que des sceance et des film proposer
## Entités et règles métier
- une ville a un nom unique
- une ville peut avoir plusieurs cinema
- un cinema a un nom et une adresse unique
- un cinema peut avoir plusieurs salles
- une salle est ratacher a un cinema
- une salle possede une capaciter 
- une seance a une salle, un film, un prix (defini ou a confirmer), une date et une heure de debut
- un film a un titre unique, une duré (en minute), une date de sortie et au moins 1 genre
- un genre est unique
- un prix et une capaciter sont strictement possitif
- un film ne peut pas avoir 2 fois le meme genre
- une seance possede un nombre de place vendu (initialiser a 0)

## Hypothèses
- Une sceance ne projete qu'un film, pas de double programmes
- un film peut avoir plusieurs genre
<!-- Ce que le sujet ne dit pas et que vous avez décidé. Une hypothèse = une
     phrase + pourquoi. Exemple : « Une séance ne projette qu'un film : les
     doubles programmes sont hors sujet. » -->

## Limites connues
- un seul prix, pas de tarif reduit
- deux seance ne peuvent pas etre dans la meme salle en meme temps
- il est possible de vendre plus de place que la capaciter d acceuil de la salle 
<!-- Ce que votre modèle ne gère pas (encore). -->
