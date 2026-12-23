"""List every \ref/\eqref/\cite in A1_thm1.tex lines 456-547 (the unit that moves to Appendix B) and where each target is defined.
Usage: python -I moved_refs.py <repo-root> <scan.json>"""
import json, re, sys
root, scan = sys.argv[1], sys.argv[2]
d = json.load(open(scan))
defs = d["defs"]
src = open(root + "/Manuscript/jrssb_draft/appendix/A1_thm1.tex", encoding="utf-8").read().split("\n")
ref = re.compile(r"\\(ref|eqref)\{([^}]*)\}")
cite = re.compile(r"\\cite[a-z]*\{[^}]*\}")
out = {}
for i in range(455, 547):
    code = re.sub(r"(?<!\\)%.*$", "", src[i])
    for m in ref.finditer(code):
        out.setdefault(m.group(2), []).append(i + 1)
    for m in cite.finditer(code):
        print("CITE", i + 1, m.group(0))
for k, v in sorted(out.items(), key=lambda kv: kv[1][0]):
    print(k, v, defs.get(k))
