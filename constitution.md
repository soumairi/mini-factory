# Constitution — l'ADN de l'application

## Produit
Task Board : une page pour gérer des tâches d'équipe (ajouter, changer le statut, filtrer, compter).

## Stack
- Une seule page : `app/index.html`
- HTML + CSS + JavaScript vanilla, tout dans le fichier
- Données : localStorage du navigateur

## Conventions
- Textes de l'interface en français
- Garder les ids existants : task-form, task-input, task-error, filters, stats, task-list
- Tout nouvel élément important reçoit un id en kebab-case

## Interdits
- Aucune librairie, aucun CDN, aucune police externe
- Jamais de alert()
- Ne pas casser une fonctionnalité existante
