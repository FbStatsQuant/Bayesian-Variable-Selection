"""Strip the mapped symbols from old and new and compare what is left, line by line.
Usage: python diffcheck.py <old.tex> <new.tex>"""
import re, sys

CANON = [  # every spelling of a mapped symbol -> one token (applied to both versions)
    (r"\\hat s_j|(?<![A-Za-z\\])d_j(?![A-Za-z])", "<SCALE_j>"),
    (r"P\^\\perp_\{\\one\}|(?<![A-Za-z\\_])C(?![A-Za-z_])", "<CENTRE>"),
    (r"\\DX(?![A-Za-z])|D_x(?![A-Za-z])", "<DIAG>"),
    (r"\\vartheta(?![A-Za-z])|\\theta(?![A-Za-z])", "<THETA>"),
    (r"\\sigma\^2|\\tau\^2|(?<![A-Za-z\\])v(?![A-Za-z])", "<VAR>"),
    (r"\$\\tilde y\$|\$y\$", "<STDRESP>"),
    (r"\\mathsf D_|(?<![A-Za-z\\])D_(?![xn])", "<DET_>"),
    (r"\\Pin\{\\cdot\}|\\Pi\(\\cdot\\mid D_n\)", "<PIN>"),
]

def canon(s):
    for p, t in CANON:
        s = re.sub(p, t, s)
    return s

old = open(sys.argv[1], encoding="utf-8").read().split("\n")
new = open(sys.argv[2], encoding="utf-8").read().split("\n")
print(f"lines: old {len(old)}, new {len(new)}")
assert len(old) == len(new), "line count changed"
changed = bad = 0
for i, (a, b) in enumerate(zip(old, new), 1):
    if a == b:
        continue
    changed += 1
    if canon(a) != canon(b):
        bad += 1
        print(f"L{i} DIFFERS BEYOND THE DICTIONARY:\n  old: {a}\n  new: {b}")
print(f"changed lines: {changed}; lines differing beyond mapped symbols: {bad}")
