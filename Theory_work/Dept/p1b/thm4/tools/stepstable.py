#!/usr/bin/env python3
"""Step/label stability check for commit A (zero-Lean) of Pod 4.

The conservative Lean-cited list (Theory manager amendment, 2026-12-09) is held until the Lean Dept's own list arrives.
Compared with the base, the A6 of the working tree must satisfy:
  1. every \\label present in the base is still present (a label may be added, none removed);
  2. the theorem-like environments (lemma, AsixDef, ...) appear in the same order with the same labels, so the
     automatic numbering (Lemma A.k) is unchanged, and the body of each one, including its item letters, is
     byte-identical after whitespace normalisation;
  3. the body of every labelled display (equation/align with \\label{A6:...}) is identical after whitespace normalisation;
  4. every name in tools/lean_cited.txt (labels, and paragraph titles in quotes) is still present.

Usage, from the repo root: python Theory_work/Dept/p1b/thm4/tools/stepstable.py [base]
The default base is the merge-base with origin/main.
"""
import re, subprocess, sys, pathlib

A6 = "Manuscript/jrssb_draft/appendix/A6_thm4.tex"
HERE = pathlib.Path(__file__).parent
ENVS = r"(lemma|AsixDef|proposition|corollary|theorem|definition)"
DISP = r"(equation|align|multline|gather)\*?"


def git(*a):
    return subprocess.run(["git", *a], capture_output=True, text=True, check=True).stdout


def norm(s):
    return re.sub(r"\s+", " ", s).strip()


def envs(tex):
    out = []
    for m in re.finditer(r"\\begin\{" + ENVS + r"\}(.*?)\\end\{\1\}", tex, re.S):
        lab = re.search(r"\\label\{([^}]*)\}", m.group(2))
        out.append((m.group(1), lab.group(1) if lab else None, norm(m.group(2))))
    return out


def disps(tex):
    d = {}
    for m in re.finditer(r"\\begin\{(" + DISP + r")\}(.*?)\\end\{\1\}", tex, re.S):
        for lab in re.findall(r"\\label\{([^}]*)\}", m.group(3)):
            d[lab] = norm(m.group(3))
    return d


def main():
    base = sys.argv[1] if len(sys.argv) > 1 else git("merge-base", "HEAD", "origin/main").strip()
    old = git("show", f"{base}:{A6}")
    new = pathlib.Path(A6).read_text(encoding="utf-8")
    fail = []
    ol, nl = re.findall(r"\\label\{([^}]*)\}", old), set(re.findall(r"\\label\{([^}]*)\}", new))
    fail += [f"label removed: {l}" for l in ol if l not in nl]
    oe, ne = envs(old), envs(new)
    if [(k, l) for k, l, _ in oe] != [(k, l) for k, l, _ in ne]:
        fail.append(f"theorem-like environment sequence changed: {[(k, l) for k, l, _ in oe]} -> {[(k, l) for k, l, _ in ne]}")
    else:
        exc = HERE / "stepstable_exceptions.txt"
        allowed = {x.split("#")[0].strip() for x in exc.read_text(encoding="utf-8").splitlines()} if exc.exists() else set()
        fail += [f"environment body changed: {k} {l}" for (k, l, b), (_, _, c) in zip(oe, ne) if b != c and l not in allowed]
    od, nd = disps(old), disps(new)
    fail += [f"labelled display changed or removed: {l}" for l in od if nd.get(l) != od[l]]
    # displays inside an excepted environment are judged with that environment; none exist in A6:lemG at base
    lc = HERE / "lean_cited.txt"
    n = 0
    if lc.exists():
        for line in lc.read_text(encoding="utf-8").splitlines():
            s = line.split("#")[0].strip()
            if not s:
                continue
            n += 1
            if s not in new:
                fail.append(f"Lean/A7-cited name missing: {s}")
    print(f"base {base[:10]}: {len(ol)} labels, {len(oe)} theorem-like envs, {len(od)} labelled displays, {n} cited names checked")
    for f in fail:
        print("FAIL:", f)
    print("STEPSTABLE PASS" if not fail else "STEPSTABLE FAIL")
    sys.exit(1 if fail else 0)


if __name__ == "__main__":
    main()
