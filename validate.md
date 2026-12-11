# Validate — quand c'est vraiment « fini »

Une livraison est READY FOR HUMAN REVIEW seulement si :

1. `python3 validate.py` affiche PASS (règles de la constitution vérifiées par du code)
2. Chaque critère d'acceptation de la story est vérifié, un par un, avec la preuve dans le code
3. Les fonctionnalités existantes sont intactes (ajout, statut, filtres, compteurs, sauvegarde)
4. Un rapport est écrit dans `reports/`
5. 👤 GATE 2 : un humain ouvre l'application, relit le changement et décide
