r"""Shared helpers for the T1 redirect / removed-list builders (W5). Python >= 3.10, run with -I.
All paths derive from ROOT (the worktree). Nothing in the repo is modified except by the build scripts' explicit outputs."""
import json, os, re, glob, sys

ROOT = sys.argv[1] if len(sys.argv) > 1 else os.getcwd()
SP = os.path.dirname(os.path.abspath(__file__))
DRAFT = os.path.join(ROOT, "Manuscript", "jrssb_draft")
T1 = os.path.join(ROOT, "Theory_work", "Dept", "short", "t1")
TEX = os.path.join(T1, "tex")

SCAN = json.load(open(os.path.join(SP, "scan.json")))
DEFS, REFS = SCAN["defs"], SCAN["refs"]

_cache = {}
def lines_of(rel):
    """Lines of a file under Manuscript/jrssb_draft (rel path with forward slashes)."""
    if rel not in _cache:
        _cache[rel] = open(os.path.join(DRAFT, rel), encoding="utf-8").read().split("\n")
    return _cache[rel]

def short(rel):
    return rel.replace("appendix/", "").replace("sections/", "sections/")

def window(line, col, width=250):
    """Trim a long line to a window around column col."""
    s = line.strip()
    if len(s) <= width:
        return s
    a = max(0, col - width // 2)
    return ("..." if a else "") + s[a:a + width] + ("..." if a + width < len(s) else "")

# ---- where a line sits, with respect to the rewrite (location classes) ----------------------------------------------
A1_RANGES = [  # (first, last, class)  -- from F3_items.tsv rows 81-98 and the plan (CPA_PLAN s5)
    (1, 20, "A1 intro [rewritten]"),
    (21, 46, "A1 conventions [restated, K0]"),
    (47, 151, "A1 'Results used' [REMOVED]"),
    (152, 174, "A1 constants [restated, K17]"),
    (175, 188, "A1:lem:dep [REMOVED]"),
    (189, 197, "A1 arithmetic [inlined]"),
    (198, 221, "A1 support lemma [REMOVED]"),
    (222, 257, "A1 joint lemma [REMOVED]"),
    (258, 355, "A1 Steps 0-5 [restated, K16]"),
    (356, 377, "A1 uniformity remark / assumptions table [REMOVED]"),
    (378, 424, "A1 notes 3,5,8 [kept shortened]"),
    (425, 455, "A1 Cor 2(i) [kept shortened, K22]"),
    (456, 547, "A1 slack unit [MOVED to App B]"),
    (548, 680, "A1 Prop C / commentary [REMOVED]"),
]
def loc_class(rel, line):
    if rel.endswith("A0f_proof_D.tex"):
        return "A0f [REMOVED]"
    if rel.endswith("A1_thm1.tex"):
        for a, b, c in A1_RANGES:
            if a <= line <= b:
                return c
        return "A1 ?"
    return short(rel)

def is_removed_class(c):
    return c.endswith("[REMOVED]") or c.endswith("[inlined]")

def ref_rows(label):
    """All references to label as (file, line, cmd, text, class), ordered by file then line."""
    out = []
    for f, l, cmd, text in REFS.get(label, []):
        lines = lines_of(f)
        raw = lines[l - 1]
        m = re.search(r"\\(ref|eqref|pageref|autoref|cref|Cref|nameref)\*?\{[^}]*" + re.escape(label), raw)
        col = m.start() if m else 0
        out.append((f, l, cmd, window(raw, col), loc_class(f, l)))
    out.sort(key=lambda r: (r[0], r[1]))
    merged = []
    for r in out:
        if merged and merged[-1][0] == r[0] and merged[-1][1] == r[1]:
            n = merged[-1][5] + 1
            merged[-1] = merged[-1][:5] + (n,)
        else:
            merged.append(r + (1,))
    return [(f, l, cmd, t + (" (x%d on this line)" % n if n > 1 else ""), c) for f, l, cmd, t, c, n in merged]

# ---- the units written by the five writers --------------------------------------------------------------------------
def unit_files():
    return sorted(f for f in glob.glob(os.path.join(TEX, "T1_*.tex")) if not f.endswith(".tmp"))

def unit_scan():
    """label defs and refs inside tex/T1_*.tex units (as of now)."""
    d, r = {}, {}
    for f in unit_files():
        name = os.path.basename(f)
        for i, line in enumerate(open(f, encoding="utf-8").read().split("\n"), 1):
            code = re.sub(r"(?<!\\)%.*$", "", line)
            for m in re.finditer(r"\\label\{([^}]*)\}", code):
                d.setdefault(m.group(1), []).append((name, i))
            for m in re.finditer(r"\\(ref|eqref|pageref|autoref|cref|Cref)\*?\{([^}]*)\}", code):
                for lab in [x.strip() for x in m.group(2).split(",")]:
                    r.setdefault(lab, []).append((name, i, line.strip()))
    return d, r

def fmt_refs(rows, indent=""):
    return "\n".join("%s%s:%d  [%s]  %s" % (indent, short(f), l, c, t) for f, l, cmd, t, c in rows)

def fmt_lines(lines):
    """Compress a sorted list of ints into 'a, b-c, d'."""
    lines = sorted(set(lines))
    out, i = [], 0
    while i < len(lines):
        j = i
        while j + 1 < len(lines) and lines[j + 1] <= lines[j] + 1:
            j += 1
        out.append(str(lines[i]) if i == j else "%d-%d" % (lines[i], lines[j]))
        i = j + 1
    return ", ".join(out)
