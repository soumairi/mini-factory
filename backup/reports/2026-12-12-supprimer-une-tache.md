# Rapport QA : supprimer une tâche

| # | Critère | Résultat | Preuve |
|---|---------|----------|--------|
| 1 | Bouton « Supprimer » sur chaque ligne | ✓ | `render()` crée `button.delete-btn`, id `delete-<id>` |
| 2 | La tâche disparaît | ✓ | `tasks = tasks.filter((x) => x.id !== t.id)` puis `render()` |
| 3 | Compteurs mis à jour | ✓ | `render()` recalcule `#stats` après suppression |
| 4 | Pas de bascule de statut | ✓ | `e.stopPropagation()` sur le clic du bouton |
| 5 | Suppression persistée | ✓ | `save()` écrit dans localStorage avant `render()` |

**Existant** : ajout, statut, filtres, compteurs, sauvegarde intacts.
**validate.py** : PASS (9/9)

VERDICT : PASS
