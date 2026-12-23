"""Compare statement environments (lemma/proposition/theorem/corollary/definition) and labelled equation displays
between two revisions of the Cor 2G proof files.
Usage: python stmt_check.py OLDREV [NEWREV]   (no NEWREV = working tree)"""
import re
import subprocess
import sys

old = sys.argv[1]
new = sys.argv[2] if len(sys.argv) > 2 else None
files = ["Manuscript/jrssb_draft/appendix/A4_cor2g_part1.tex",
         "Manuscript/jrssb_draft/appendix/A4_cor2g_part2.tex"]
BS = "\\\\"  # regex for one literal backslash
env_pat = re.compile(BS + r"begin\{(lemma|proposition|theorem|corollary|definition)\}(.*?)" + BS + r"end\{\1\}", re.S)
eq_pat = re.compile(BS + r"begin\{(equation|align)\*?\}(.*?)" + BS + r"end\{\1\*?\}", re.S)
lab_pat = re.compile(BS + r"label\{([^}]*)\}")


def src(rev, f):
    if rev is None:
        return open(f, encoding="utf-8").read()
    return subprocess.run(["git", "show", f"{rev}:{f}"], capture_output=True, text=True, encoding="utf-8").stdout


def stmts(t):
    out = {}
    for m in env_pat.finditer(t):
        body = m.group(2)
        lab = lab_pat.search(body)
        key = lab.group(1) if lab else f"{m.group(1)}@{' '.join(body.split())[:50]!r}"
        out[key] = " ".join(body.split())
    for m in eq_pat.finditer(t):
        for lab in lab_pat.findall(m.group(2)):
            out["eq:" + lab] = " ".join(m.group(2).split())
    return out


bad = 0
for f in files:
    name = f.split("/")[-1]
    a, b = stmts(src(old, f)), stmts(src(new, f))
    for k in a:
        if k not in b:
            print(f"REMOVED  {name}: {k}")
            bad += 1
        elif a[k] != b[k]:
            print(f"CHANGED  {name}: {k}")
            bad += 1
    for k in b:
        if k not in a:
            print(f"ADDED    {name}: {k}")
    print(f"{name}: {len(a)} statements/labelled displays at {old}, {len(b)} now")
print("STATEMENTS IDENTICAL" if bad == 0 else f"{bad} statement(s) changed or removed")
sys.exit(1 if bad else 0)
