"""Contrôles automatiques de validate.md — du code, pas de l'IA.
Usage : python3 validate.py   (code de sortie 0 = PASS, 1 = FAIL)"""
import pathlib, sys
from html.parser import HTMLParser

APP = pathlib.Path(__file__).parent / "app" / "index.html"
REQUIRED_IDS = ["task-form", "task-input", "task-error", "filters", "stats", "task-list"]

class P(HTMLParser):
    def __init__(s):
        super().__init__(); s.ids=set(); s.ext=[]; s.js=""; s._js=False
    def handle_starttag(s, tag, attrs):
        a = dict(attrs)
        if a.get("id"): s.ids.add(a["id"])
        for k in ("src", "href"):
            if (a.get(k) or "").startswith(("http://", "https://", "//")): s.ext.append(a[k])
        s._js = tag == "script"
    def handle_endtag(s, tag):
        if tag == "script": s._js = False
    def handle_data(s, d):
        if s._js: s.js += d

html = APP.read_text(encoding="utf-8")
p = P(); p.feed(html)
checks = [(f"id #{i} présent", i in p.ids) for i in REQUIRED_IDS]
checks += [("aucune ressource externe", not p.ext and "@import" not in html),
           ("pas de alert()", "alert(" not in p.js),
           ("sauvegarde localStorage", "localStorage" in p.js)]
for label, ok in checks:
    print(("  ✓ " if ok else "  ✗ ") + label)
ok = all(v for _, v in checks)
print(f"VALIDATE {'PASS ✅' if ok else 'FAIL ❌'} ({sum(v for _, v in checks)}/{len(checks)})")
sys.exit(0 if ok else 1)
