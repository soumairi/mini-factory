# Mini Factory — démo DevFest Kénitra 2026

Une petite factory d'agents sur une application simple : `app/index.html` (Task Board).

## Workflow
/mf-story <besoin>  →  story-agent  →  👤 GATE 1 (l'humain relit la story)
/mf-ship <story>  →  dev-agent  →  qa-agent (+ validate.py)  →  👤 GATE 2 (l'humain relit et décide)

## Règles pour toute la session
- Lire `constitution.md` avant toute modification. Respecter `validate.md` pour dire « fini ».
- On ne modifie que `app/`, `stories/` et `reports/`. Jamais `constitution.md`, `validate.md`, `validate.py`, `backup/`, `.claude/`.
- Pas de commit, pas de push : c'est l'humain qui décide à la GATE 2.
- Réponses courtes : le public lit le terminal en direct.
