# Story : supprimer une tâche

**Qui** : un membre de l'équipe
**Quoi** : supprimer une tâche de la liste
**Pourquoi** : retirer les tâches créées par erreur ou devenues inutiles

## Critères d'acceptation
1. **Étant donné** une tâche dans la liste, **quand** je regarde la ligne, **alors** je vois un bouton « Supprimer ».
2. **Étant donné** une tâche, **quand** je clique sur « Supprimer », **alors** elle disparaît de la liste.
3. **Étant donné** une suppression, **quand** elle est faite, **alors** les compteurs (Total, À faire, Terminées) sont mis à jour.
4. **Étant donné** un clic sur « Supprimer », **quand** il est fait, **alors** le statut de la tâche ne change pas avant la suppression (pas de bascule).
5. **Étant donné** une suppression, **quand** je recharge la page, **alors** la tâche n'est pas revenue (localStorage).

## Hors périmètre
Confirmation avant suppression, corbeille, annulation.

Status: READY
