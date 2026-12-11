# Mini Agentic Factory : démo 10 minutes (DevFest Kénitra 2026)

3 agents, 2 commandes, 2 gates humaines, sur une petite app « Task Board ».

```
/mf-story <besoin>  →  🟦 story-agent  →  👤 GATE 1
/mf-ship <story>    →  🟦 dev-agent  →  🟩 qa-agent (+ validate.py)  →  👤 GATE 2
```

Les noms commencent par `mf-` (mini factory) ou finissent par `-agent` exprès :
ils ne peuvent pas entrer en conflit avec tes agents et commandes installés globalement
(`~/.claude`). Quand deux commandes ont le même nom, c'est la globale qui gagne.

## Contenu

| Fichier | Rôle |
|---|---|
| `CLAUDE.md` | La carte du projet, lue à chaque session |
| `constitution.md` | L'ADN de l'app : stack, conventions, interdits |
| `validate.md` + `validate.py` | Nos règles pour dire « fini », vérifiées par du code |
| `.claude/agents/story-agent.md` · `dev-agent.md` · `qa-agent.md` | Les 3 agents, un rôle chacun |
| `.claude/skills/mf-story/` · `mf-ship/` | Les 2 commandes ; `/mf-ship` lance l'orchestration |
| `.claude/settings.json` | Garde-fous : commit et push interdits |
| `app/index.html` | L'application de départ |
| `check.sh` | Vérifie que tout est prêt avant la démo |
| `backup/` | Plan B : story, app livrée et rapport déjà prêts |

## Installation (une fois)

1. Dézipper dans un dossier court, par exemple `~/mini-factory`.
   Vérifier que le dossier caché `.claude/` est bien là (`ls -a`).
2. `cd ~/mini-factory && bash check.sh` → tout doit être ✓.
3. `git init && git add . && git commit -m "départ"` (pour montrer le `git diff` à la GATE 2).
4. Lancer `claude` **dans ce dossier** (pas dans un dossier parent).
5. Taper `/mf` : les commandes `/mf-story` et `/mf-ship` doivent apparaître.
   Si elles n'apparaissent pas : `/reload-skills`, ou quitter et relancer `claude`.
6. Demander : « Quels agents sont disponibles ? » → on doit voir story-agent, dev-agent, qa-agent.

## Déroulé (10 min)

| Temps | Action | Ce qu'on montre |
|---|---|---|
| 0:00 – 1:00 | Navigateur : `app/index.html`, on ne peut pas supprimer une tâche | Le besoin |
| 1:00 – 2:30 | Cursor : `constitution.md`, puis `.claude/agents/qa-agent.md` | Une factory = des fichiers texte |
| 2:30 – 4:00 | `/mf-story Je veux pouvoir supprimer une tâche de la liste` | story-agent écrit `stories/…md` |
| 4:00 – 5:00 | 👤 **GATE 1** : ouvrir la story, lire les critères à voix haute | L'humain valide le quoi avant le code |
| 5:00 – 8:00 | `/mf-ship stories/<fichier>.md` | Orchestration : dev-agent → qa-agent |
| 8:00 – 9:30 | 👤 **GATE 2** : `reports/…md`, `git diff`, recharger l'app, supprimer une tâche | L'humain vérifie et décide ; aucun commit |
| 9:30 – 10:00 | Conclusion | Ajouter un agent = ajouter un fichier `.md` |

## Si une commande ne se lance pas (sans slash)

Copier-coller dans `claude` :

- À la place de `/mf-story` :
  `Utilise le sous-agent story-agent pour écrire la story de ce besoin : Je veux pouvoir supprimer une tâche de la liste. Arrête-toi ensuite.`
- À la place de `/mf-ship` :
  `Lis .claude/skills/mf-ship/SKILL.md et applique-le à la story stories/<fichier>.md.`

## Plan B (si c'est lent ou si le réseau lâche)

Ne t'excuse pas. Dis : « On a une démo enregistrée dans `backup/`, c'est exactement le même résultat. »

```bash
bash backup/restore.sh story   # à la place de /mf-story
bash backup/restore.sh ship    # à la place de /mf-ship (affiche aussi validate.py PASS)
bash backup/restore.sh reset   # remettre à zéro après une répétition (+ git checkout .)
```

## Bonus (1 min) : montrer qu'une règle est vérifiée par du code

Ajouter à la main `alert("test")` dans le `<script>` de `app/index.html`, puis `python3 validate.py` → **FAIL**.
Retirer la ligne → **PASS**.
