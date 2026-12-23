import os, re
SP = os.path.dirname(os.path.abspath(__file__))

# ---- spec.py: dynamic placeholder for the dependence sentence ---------------------------------------------------------
p = os.path.join(SP, "spec.py")
s = open(p, encoding="utf-8").read()
s = s.replace("(`T1_thm1.tex` l.78-82)", "(`T1_thm1.tex` {DEPLINES})")
open(p, "w", encoding="utf-8").write(s)

# ---- build_redirects.py -------------------------------------------------------------------------------------------------
p = os.path.join(SP, "build_redirects.py")
b = open(p, encoding="utf-8").read()

def rep(old, new):
    global b
    assert old in b, old[:90]
    b = b.replace(old, new, 1)

# helper: find lines of a regex in a unit
rep('''def bylabel(lab):''', '''def unit_lines(unit, rx):
    f = os.path.join(TEX, unit)
    if not os.path.exists(f):
        return []
    return [i for i, l in enumerate(open(f, encoding="utf-8").read().split("\\n"), 1) if re.search(rx, l)]

_dl = unit_lines("T1_thm1.tex", r"depends, beyond these")
DEPLINES = ("l.%d-%d" % (_dl[0] - 2, _dl[0] + 2)) if _dl else "(dependence sentence not found)"
_cs = unit_lines("T1_thm1.tex", r"Section~\\\\ref\\{A1:sec:const\\}")
CONSTREFS = ", ".join("l.%d" % x for x in _cs) if _cs else "none"
_sd = ud.get("T1s:density", [("T1_thm1.tex", 0)])[0][1]

def bylabel(lab):''')
# the label_block uses spec text -> apply placeholder
rep('''    P("- Fate: **%s**%s. %s" % (code, (" -> `%s`" % tgt) if tgt else "", text))''',
    '''    P("- Fate: **%s**%s. %s" % (code, (" -> `%s`" % tgt) if tgt else "", text.replace("{DEPLINES}", DEPLINES)))''')
# B1: dynamic line of T1s:density
rep('''The unit `T1_thm1.tex` has that consequence as `T1s:density` (l.202, "
 "proposition 'Each clause alone') but carries no `\\\\label{thm:th-dist}`.''', '''The unit `T1_thm1.tex` has that consequence as `T1s:density` (l.%d, "
 "proposition 'Each clause alone') but carries no `\\\\label{thm:th-dist}`.''')
rep('''"conclusion with $c_H,M_0$ depending on $(s,A,L,c_\\\\psi,\\\\bar\\\\kappa)$ and the threshold $n_0(M)$ (see section 6)." % (len(tdist),''',
    '''"conclusion with $c_H,M_0$ depending on $(s,A,L,c_\\\\psi,\\\\bar\\\\kappa)$ and the threshold $n_0(M)$ (see section 8)." % (_sd, len(tdist),''')
# B2: dynamic lines
rep('''(l.78-82; that unit already says \\"By Section~\\\\ref{A1:sec:const}\\" at l.197 and l.277)''', '''(%s; that unit already says \\"By Section~\\\\ref{A1:sec:const}\\" at %s)''') if False else None
open(p, "w", encoding="utf-8").write(b)
print("patched 4a")
