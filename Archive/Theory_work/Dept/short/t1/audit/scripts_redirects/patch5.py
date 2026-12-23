import os, re
SP = os.path.dirname(os.path.abspath(__file__))
# spec placeholder
p = os.path.join(SP, "spec.py")
s = open(p, encoding="utf-8").read()
s = s.replace("(`T1_thm1.tex` l.78-82)", "(`T1_thm1.tex` {DEPLINES})")
open(p, "w", encoding="utf-8").write(s)

p = os.path.join(SP, "build_redirects.py")
b = open(p, encoding="utf-8").read()
a = b.index("blockers = []")
loop = "for bid, title, body in blockers:\n    P(\"- **%s. %s** %s\" % (bid, title, body))\n"
z = b.index(loop) + len(loop)
new = open(os.path.join(SP, "blockers_new.py"), encoding="utf-8").read()
new += "for b_ in blockers:\n    P(\"- \" + b_)\n"
b = b[:a] + new + b[z:]
old = '''    P("- Fate: **%s**%s. %s" % (code, (" -> `%s`" % tgt) if tgt else "", text))'''
assert old in b
b = b.replace(old, '''    P("- Fate: **%s**%s. %s" % (code, (" -> `%s`" % tgt) if tgt else "", text.replace("{DEPLINES}", DEPLINES)))''')
open(p, "w", encoding="utf-8").write(b)
print("patched 5")
