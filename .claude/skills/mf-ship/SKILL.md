---
name: mf-ship
description: Mini factory DevFest — orchestration dev-agent → qa-agent (2 corrections max), rapport, puis GATE 2 humaine.
argument-hint: "<chemin de la story>"
disable-model-invocation: true
---
Tu es l'ORCHESTRATOR. Story to ship : $ARGUMENTS
Lancer /mf-ship vaut validation humaine de la story (GATE 1).

1. Si la story n'existe pas ou n'a pas `Status: READY` : arrête-toi et affiche les questions ouvertes.
2. Délègue au sous-agent `dev-agent` l'implémentation de la story.
3. Délègue au sous-agent `qa-agent` la vérification et le rapport.
4. Si VERDICT : FAIL, renvoie au `dev-agent` uniquement les points à corriger, puis relance `qa-agent`. Maximum 2 corrections ;
   ensuite arrête-toi : « 🧑 Limite atteinte, un humain doit reprendre la main. »
5. Si VERDICT : PASS, résume en 4 lignes : fichiers modifiés, critères ✓, chemin du rapport, résultat de validate.py.
6. Termine par : « 👤 GATE 2 — ouvrez app/index.html, relisez le changement (git diff) et décidez. Aucun commit n'a été fait. »
