#!/usr/bin/env bash
# Vérifie que la mini factory est prête AVANT la démo.  Usage : bash check.sh
cd "$(dirname "$0")"
ok=1
need() { if [ -e "$1" ]; then echo "  ✓ $1"; else echo "  ✗ MANQUE : $1"; ok=0; fi; }
echo "Fichiers de la mini factory :"
for f in CLAUDE.md constitution.md validate.md validate.py app/index.html \
         .claude/agents/story-agent.md .claude/agents/dev-agent.md .claude/agents/qa-agent.md \
         .claude/skills/mf-story/SKILL.md .claude/skills/mf-ship/SKILL.md .claude/settings.json; do need "$f"; done
echo
echo "Conflits possibles avec tes agents/commandes globaux (~/.claude) :"
clash=0
for n in story-agent dev-agent qa-agent; do
  [ -e "$HOME/.claude/agents/$n.md" ] && { echo "  ⚠ agent global du même nom : ~/.claude/agents/$n.md"; clash=1; }
done
for n in mf-story mf-ship; do
  [ -e "$HOME/.claude/skills/$n" ] && { echo "  ⚠ skill globale du même nom : ~/.claude/skills/$n"; clash=1; }
  [ -e "$HOME/.claude/commands/$n.md" ] && { echo "  ⚠ commande globale du même nom : ~/.claude/commands/$n.md"; clash=1; }
done
[ $clash = 0 ] && echo "  ✓ aucun conflit"
echo
python3 validate.py | tail -1
echo
if [ $ok = 1 ]; then
  echo "Prêt. Lance « claude » DANS ce dossier, puis tape /mf-story … (si la commande n'apparaît pas : /reload-skills)."
else
  echo "Il manque des fichiers : vérifie que le zip a bien été extrait avec le dossier caché .claude/"
fi
