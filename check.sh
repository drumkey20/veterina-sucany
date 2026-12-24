#!/bin/bash
cd "$(dirname "$0")" && python3 - <<'PY'
import re, sys, glob
from html.parser import HTMLParser
VOID = set("area base br col embed hr img input link meta source track wbr".split())
errors = []
class Check(HTMLParser):
    stack = []
    def handle_starttag(self, tag, attrs):
        a = dict(attrs)
        line = self.getpos()[0]
        if tag == "script" and a.get("type") != "application/ld+json":
            errors.append(f"riadok {line}: JavaScript <script>")
        for k, v in attrs:
            if k.startswith("on") or (v or "").strip().lower().startswith("javascript:"):
                errors.append(f"riadok {line}: JavaScript v atribúte {k}")
        if tag not in VOID:
            self.stack.append((tag, line))
    def handle_startendtag(self, tag, attrs):
        pass
    def handle_endtag(self, tag):
        if tag in VOID:
            return
        if self.stack and self.stack[-1][0] == tag:
            self.stack.pop()
        else:
            errors.append(f"riadok {self.getpos()[0]}: nečakané </{tag}>")
p = Check()
p.feed(open("index.html", encoding="utf-8").read())
p.close()
errors += [f"riadok {n}: neuzavretý <{t}>" for t, n in p.stack]
css = re.sub(r"/\*.*?\*/", "", open("style.css", encoding="utf-8").read(), flags=re.S)
if css.count("{") != css.count("}"):
    errors.append("style.css: nesedí počet { a }")
errors += [f"súbor JavaScriptu: {f}" for f in glob.glob("**/*.js", recursive=True)]
print("\n".join(errors) if errors else "OK")
sys.exit(1 if errors else 0)
PY
