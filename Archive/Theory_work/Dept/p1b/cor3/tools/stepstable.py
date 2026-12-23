#!/usr/bin/env python3
"""Step/label stability check for commit A (zero-Lean) of Pod 5 (Cor 3, A5_cor3.tex).

Lock source: Lean/tasks/COR3/THEORY_LOCKS.md @ b38e2203b (origin/lean/cor3), written against A5 @ 0e292af7a.
Compared with the base, the working-tree A5 must satisfy:
  1. every \\label of the base is still present (labels may be added, none removed);
  2. theorem-like environments (lemma, proposition, remark, ...) appear in the same order with the same labels (so
     Lemma A.k numbers are unchanged), and each body, including item letters, is byte-identical after whitespace
     normalisation;
  3. the body of every labelled display is identical after whitespace normalisation;
  4. the proof skeleton is unchanged: the ordered list of \\subsubsection titles, \\paragraph titles, \\emph{Step k (...)}
     every other \\emph{...} head ending in '.', the "\\noindent(x)" item letters ((a)-(f) of (II-b) Step 2, lock I23),
     and \\item[...] tags ((P1)-(P4)); matching ignores line breaks, so reflowing a paragraph is safe;
  5. every span of tools/lockspans.txt (LaTeX source, one per line, '#' comments) is present after whitespace
     normalisation (the Thresholds/Step-1 lock, the constants of THEORY_LOCKS §1.3, ...).
Allowlist X1-X3 (Theory manager, 2026-12-09; conditions checked in STATE.md): the label A5:conv-rem and its remark,
the unlabelled remark [What the size clause says], and the four heads Part I. / Part II, (II-a). / Part II, (II-b). /
The scale of the radius in (II-a). may be deleted. Nothing else is relaxed.
Usage (repo root): python Theory_work/Dept/p1b/cor3/tools/stepstable.py [base]   (default base: merge-base with origin/main)
"""
import os, re, subprocess, sys, pathlib

A5 = "Manuscript/jrssb_draft/appendix/A5_cor3.tex"
HERE = pathlib.Path(__file__).parent
ENVS = r"(lemma|proposition|remark|corollary|theorem|definition|AsixDef)"
DISP = r"(equation|align|multline|gather)\*?"


def git(*a):
    return subprocess.run(["git", *a], capture_output=True, text=True, check=True, encoding="utf-8").stdout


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


def skeleton(tex):
    # Reflow-robust (no dependence on line starts). Heads = every \emph{...} whose text ends in '.', the item letters
    # "\noindent(a)" ((II-b) Step 2 items (a)-(f), lock I23), \item[...] tags, subsubsection and paragraph titles.
    pat = (r"\\subsubsection\{[^}]*\}|\\paragraph\{[^}]*\}|\\item\[[^\]]*\]"
           r"|\\emph\{[^{}]*(?:\{[^{}]*\}[^{}]*)*\.\}|\\noindent\s*\([a-z]\)")
    return [norm(m.group(0)) for m in re.finditer(pat, tex)]


def main():
    base = sys.argv[1] if len(sys.argv) > 1 else git("merge-base", "HEAD", "origin/main").strip()
    old = git("show", f"{base}:{A5}")
    new = pathlib.Path(os.environ.get("A5_NEW", A5)).read_text(encoding="utf-8")  # A5_NEW: test copy only
    fail = []
    # X1-X3 allowlist (Theory manager ruling 2026-12-09): these items MAY be deleted, nothing else.
    allow_labels = {"A5:conv-rem"}
    allow_remarks = ("[The converse; not needed for (I-a)]", "[What the size clause says]")
    allow_heads = {r"\emph{Part I.}", r"\emph{Part II, (II-a).}", r"\emph{Part II, (II-b).}",
                   r"\emph{The scale of the radius in (II-a).}"}
    ol, nl = re.findall(r"\\label\{([^}]*)\}", old), set(re.findall(r"\\label\{([^}]*)\}", new))
    fail += [f"label removed: {l}" for l in ol if l not in nl and l not in allow_labels]
    keep = lambda es: [e for e in es if not (e[0] == "remark" and e[2].startswith(allow_remarks))]
    oe, ne = keep(envs(old)), keep(envs(new))
    if [(k, l) for k, l, _ in oe] != [(k, l) for k, l, _ in ne]:
        fail.append(f"theorem-like environment sequence changed: {[(k, l) for k, l, _ in oe]} -> {[(k, l) for k, l, _ in ne]}")
    else:
        fail += [f"environment body changed: {k} {l}" for (k, l, b), (_, _, c) in zip(oe, ne) if b != c]
    od, nd = disps(old), disps(new)
    fail += [f"labelled display changed or removed: {l}" for l in od if nd.get(l) != od[l]]
    osk = [h for h in skeleton(old) if h not in allow_heads]
    nsk = [h for h in skeleton(new) if h not in allow_heads]
    if osk != nsk:
        import difflib
        d = [x for x in difflib.unified_diff(osk, nsk, lineterm="", n=0) if not x.startswith(("---", "+++", "@@"))]
        fail.append("proof skeleton (subsubsections/paragraphs/steps/item tags) changed: " + " | ".join(d[:12]))
    nn = norm(new)
    sp = HERE / "lockspans.txt"
    n = 0
    if sp.exists():
        for line in sp.read_text(encoding="utf-8").splitlines():
            if not line.strip() or line.lstrip().startswith("#"):
                continue
            n += 1
            if norm(line) not in nn:
                fail.append(f"locked span missing: {line.strip()}")
    print(f"base {base[:10]}: {len(ol)} labels, {len(oe)} theorem-like envs, {len(od)} labelled displays, "
          f"{len(osk)} skeleton marks, {n} locked spans checked")
    for f in fail:
        print("FAIL:", f)
    print("STEPSTABLE PASS" if not fail else "STEPSTABLE FAIL")
    sys.exit(1 if fail else 0)


if __name__ == "__main__":
    main()
