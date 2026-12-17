import json, re, sys, plistlib

src, dst = sys.argv[1], sys.argv[2]
text = open(src, encoding="utf-8").read()
text = re.sub(r"/\*.*?\*/", "", text, flags=re.S)
text = re.sub(r'("(?:[^"\\]|\\.)*")|//[^\n]*', lambda m: m.group(1) or "", text)
text = re.sub(r",(\s*[}\]])", r"\1", text)
scheme = json.loads(text)
vars_ = scheme.get("variables", {})

def resolve(v):
    for _ in range(10):
        m = re.fullmatch(r"var\(([^)]+)\)", v.strip()) if isinstance(v, str) else None
        if not m:
            return v
        v = vars_[m.group(1)]
    return v

def color(v):
    v = resolve(v)
    return v if isinstance(v, str) and v.startswith("#") else None

g = {}
for k, sk in [("background", "background"), ("foreground", "foreground"), ("caret", "caret"),
              ("line_highlight", "lineHighlight"), ("selection", "selection"),
              ("invisibles", "invisibles"), ("gutter", "gutter"),
              ("gutter_foreground", "gutterForeground")]:
    c = color(scheme["globals"].get(k, ""))
    if c:
        g[sk] = c

settings = [{"settings": g}]
for r in scheme.get("rules", []):
    s = {}
    if (c := color(r.get("foreground", ""))): s["foreground"] = c
    if (c := color(r.get("background", ""))): s["background"] = c
    if r.get("font_style"): s["fontStyle"] = r["font_style"]
    if s and r.get("scope"):
        settings.append({"name": r.get("name", ""), "scope": r["scope"], "settings": s})

with open(dst, "wb") as f:
    plistlib.dump({"name": scheme["name"], "settings": settings}, f)
print(len(settings) - 1, "rules;", g)
