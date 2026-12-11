---
name: mf-story
description: Mini factory DevFest — transforme un besoin en user story avec critères d'acceptation, puis s'arrête à la GATE 1 humaine.
argument-hint: "<besoin en une phrase>"
disable-model-invocation: true
---
Délègue au sous-agent `story-agent` le besoin suivant : $ARGUMENTS

Quand il a fini, affiche le chemin de la story et son statut, puis termine par :
« 👤 GATE 1 — relisez la story. Si elle vous convient : /mf-ship <chemin de la story> »
Ne lance aucun autre agent. N'écris aucun code.
