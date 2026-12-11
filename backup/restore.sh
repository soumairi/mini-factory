#!/usr/bin/env bash
# Plan B de la démo.
#   bash backup/restore.sh reset   → remet l'app de départ et vide stories/ et reports/
#   bash backup/restore.sh story   → pose la story toute prête (après /mf-story)
#   bash backup/restore.sh ship  → pose l'app livrée + le rapport QA (après /mf-ship)
cd "$(dirname "$0")/.."
case "$1" in
  reset)  cp backup/app/index.original.html app/index.html; rm -f stories/*.md reports/*.md; echo "↺ Démo remise à zéro" ;;
  story)  cp backup/stories/*.md stories/; echo "✓ Story posée dans stories/" ;;
  ship) cp backup/app/index.shipped.html app/index.html; cp backup/reports/*.md reports/; python3 validate.py ;;
  *) echo "usage : bash backup/restore.sh reset|story|ship"; exit 1 ;;
esac
