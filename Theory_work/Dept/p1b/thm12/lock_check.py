"""Pod 2 lock check (Thm 1 + Cor 2(i), Thm 2 + Cor 1, shared Sec. A.1 core).

Usage (from anywhere in the repo):  python lock_check.py [BASE] [--rev REV]
  BASE defaults to 611a1545 (commit 2; commit 1 used a504edfa); REV = a commit to check (default: working tree).

PASS requires:
 1. Every file outside the pod scope is an EMPTY diff vs BASE. Pod scope = appendix/A0*.tex, A1_thm1.tex,
    A2_thm2.tex, Theory_work/Dept/p1b/thm12/. This locks the statements and assumptions of Thm 1, Cor 2(i),
    Thm 2, Cor 1 (sections/04_main_results.tex incl. eq:csel / C_sel, 03_assumptions.tex, B_assumptions.tex,
    B2_result_remarks.tex), the other results' proofs, and Lean/ (statement locks). refs.bib: additions only.
 2. Every label defined in a pod-scope .tex at BASE that is referenced from OUTSIDE the pod scope (later results,
    main text) is still defined, and the text of its statement environment (lemma/proposition/definition/
    corollary/remark/equation/align..., proof excluded) is identical up to whitespace.
    Pod 1 (Cor 2G) as-stated list is checked explicitly as well.
 3. No label that is still referenced anywhere has been removed.
 4. The paper's printed theorem statements in 04_main_results.tex are byte-identical (covered by 1, re-stated).
"""
import re
import subprocess
import sys

BASE = "611a1545"  # commit 2 base (main after commit 1+1b merge); commit 1 was checked against a504edfa
REV = None
args = sys.argv[1:]
if "--rev" in args:
    i = args.index("--rev"); REV = args[i + 1]; del args[i:i + 2]
if args:
    BASE = args[0]

D = "Manuscript/jrssb_draft/"
POD_TEX = re.compile(r"^Manuscript/jrssb_draft/appendix/(A0[^/]*|A1_thm1|A2_thm2)\.tex$")
POD_DIR = "Theory_work/Dept/p1b/thm12/"
POD1 = ["A2:slab", "A2:closedform", "A2:smoother", "A0t:condlaw", "A0t:ridgefit", "A2:weights", "A0t:weights",
        "A2:summaries", "A2:chisq", "A2:scalar", "lem:B-des", "lem:B-scale", "lem:B-hell"]
# Pod 3 (Thm 3 + Cor 2) read-only dependencies (Theory manager, 2026-12-09): statements and item letters frozen.
POD3 = ["A2:closedform", "A2:smoother", "A0t:condlaw", "A0t:ridgefit", "A2:summaries", "lem:B-post", "lem:B-hell"]
POD1 = sorted(set(POD1) | set(POD3))


def git(*a):
    return subprocess.run(["git", *a], capture_output=True, text=True, encoding="utf-8", errors="replace").stdout


top = git("rev-parse", "--show-toplevel").strip()
import os
os.chdir(top)


def files_at(rev):
    if rev is None:
        out = git("ls-files", D)
    else:
        out = git("ls-tree", "-r", "--name-only", rev, "--", D)
    return [f for f in out.splitlines() if f.endswith(".tex")]


def read(rev, f):
    if rev is None:
        try:
            with open(f, encoding="utf-8", errors="replace") as h:
                return h.read().replace("\r\n", "\n")
        except FileNotFoundError:
            return None
    r = subprocess.run(["git", "show", f"{rev}:{f}"], capture_output=True, text=True, encoding="utf-8",
                       errors="replace")
    return r.stdout.replace("\r\n", "\n") if r.returncode == 0 else None


def strip_comments(s):
    return re.sub(r"(?<!\\)%.*", "", s)


ENV = r"(lemma|proposition|definition|corollary|remark|theorem|equation\*?|align\*?|gather\*?|multline\*?|enumerate|itemize)"


def statement_block(text, label):
    """Text of the innermost statement-type environment containing \\label{label} (proof excluded)."""
    t = strip_comments(text)
    pos = t.find("\\label{" + label + "}")
    if pos < 0:
        return None
    # walk back to the nearest unmatched \begin{env} of a statement type
    best = None
    for m in re.finditer(r"\\begin\{" + ENV + r"\}", t[:pos]):
        env = m.group(1)
        end = t.find("\\end{" + env + "}", m.end())
        if end >= pos:
            best = (m.start(), end + len("\\end{" + env + "}"), env)
    if best is None:
        # section labels etc.: compare the heading line only
        ls = t.rfind("\n", 0, pos) + 1
        le = t.find("\n", pos)
        return " ".join(t[ls:le].split())
    s, e, env = best
    # prefer the outermost theorem-like env (lemma etc.) over enumerate/equation if one encloses the label
    for m in re.finditer(r"\\begin\{(lemma|proposition|definition|corollary|remark|theorem)\}", t[:pos]):
        env2 = m.group(1)
        end2 = t.find("\\end{" + env2 + "}", m.end())
        if end2 >= pos:
            s, e = m.start(), end2 + len("\\end{" + env2 + "}")
    return " ".join(t[s:e].split())


LABEL = re.compile(r"\\label\{([^}]*)\}")
REF = re.compile(r"\\(?:ref|eqref|cref|Cref|autoref|pageref)\{([^}]*)\}")

fail = False

# 1. out-of-scope files
cmd = ["diff", "--name-only", BASE] + ([REV] if REV else []) + ["--", "."]
changed = [f for f in git(*cmd).splitlines() if f]
bad = [f for f in changed if not (POD_TEX.match(f) or f.startswith(POD_DIR) or f == D + "refs.bib")]
if bad:
    fail = True
    print("FAIL 1: files outside the pod scope changed vs", BASE)
    for f in bad:
        print("   ", f)
else:
    print(f"OK 1: no file outside A0*.tex, A1_thm1.tex, A2_thm2.tex, p1b/thm12 changed vs {BASE} "
          "(statements, assumptions, eq:csel/C_sel, remarks, other proofs, Lean/ locks)")
bibdiff = git("diff", BASE, *([REV] if REV else []), "--", D + "refs.bib")
dels = [l for l in bibdiff.splitlines() if l.startswith("-") and not l.startswith("---")]
if dels:
    fail = True
    print(f"FAIL 1b: refs.bib has {len(dels)} deleted/changed lines")
else:
    newkeys = [l[1:].strip() for l in bibdiff.splitlines() if l.startswith("+@")]
    print("OK 1b: refs.bib additions only; new entries:", newkeys or "none")

# 2./3. labels
old_files = files_at(BASE)
new_files = files_at(REV) if REV else [f for f in files_at(None)]
old_txt = {f: read(BASE, f) for f in old_files}
new_txt = {f: read(REV, f) for f in new_files}
new_txt = {f: t for f, t in new_txt.items() if t is not None}

pod_old = {f for f in old_files if POD_TEX.match(f)}
defined_old = {}
for f in pod_old:
    for m in LABEL.finditer(strip_comments(old_txt[f])):
        defined_old[m.group(1)] = f

defined_new = {}
for f, t in new_txt.items():
    for m in LABEL.finditer(strip_comments(t)):
        defined_new.setdefault(m.group(1), f)

ext_refs = set()
for f, t in new_txt.items():
    if POD_TEX.match(f):
        continue
    for m in REF.finditer(strip_comments(t)):
        for lab in m.group(1).split(","):
            ext_refs.add(lab.strip())
all_refs = set()
for f, t in new_txt.items():
    for m in REF.finditer(strip_comments(t)):
        for lab in m.group(1).split(","):
            all_refs.add(lab.strip())

protected = sorted((set(defined_old) & ext_refs) | (set(POD1) & set(defined_old)))
changed_stmt = []
missing = []
# Item-level lock on lem:B-des (Theory manager, 2026-12-09): the events, (P), (P+), (i)-(v) stay verbatim up to their
# internal letter references to the estimates (a)-(g), which may be dissolved into the proofs. Compared: the text from
# "\emph{Design event.}" to the end of the lemma, word by word; allowed differences are letter references (a)-(g)
# and the connective words listed in DES_OK.
import difflib
DES_OK = re.compile(r"^(~?\(?[a-g]\)[,.;:]?|\(?[a-g]\)|of|of~?\([a-g]\)[,.;:]?|by|by~?\([a-g]\)[,.;:]?|from|gives|see|"
                    r"the|and|in|as|with|(?:\\eqref|\\ref)\{[^}]*\}[,.;:]?|Lemma~?\\ref\{[^}]*\}[,.;:]?)$")
des_report = []


def des_part(block):
    i = block.find("\\emph{Design event.}")
    return block[i:] if i >= 0 else None


for lab in protected:
    if lab not in defined_new:
        missing.append(lab)
        continue
    a = statement_block(old_txt[defined_old[lab]], lab)
    b = statement_block(new_txt[defined_new[lab]], lab)
    if a != b and lab == "lem:B-gram":
        # Theory manager ruling 2026-12-09 (Cor 3 cites the floor): lem:B-gram may change ONLY by adding the
        # quadratic-form inequality; the floor clause stays verbatim, same hypotheses and event.
        old_eq = (r"u^\top G_Tu\ \ge\ \tfrac n4\,\lmin\{\Corr(x_T)\}\,\norm u^2 ,\qquad\text{that is,}\qquad "
                  r"\lmin(G_T)\ge\tfrac n4\,\lmin\{\Corr(x_T)\}. \end{equation}")
        new_eq = (r"u^\top G_Tu\ \ge\ \tfrac n2\,(\Theta_Tu)^\top\Corr(x_T)\,(\Theta_Tu)\ \ge\ "
                  r"\tfrac n4\,\lmin\{\Corr(x_T)\}\,\norm u^2 . \end{equation} "
                  r"In particular $\lmin(G_T)\ge\tfrac n4\,\lmin\{\Corr(x_T)\}$.")
        if old_eq in a and a.replace(old_eq, new_eq, 1) == b:
            print("NOTE 2g: lem:B-gram strengthened by the quadratic form only (ruling); floor clause verbatim")
            continue
    if a != b and lab == "A2:weights":
        # Theory manager 2026-12-09: item (d) may be removed in commit 2 (cited only by the superseded signed
        # THM2.md Part C); the label, the opening and (a)-(c) must stay verbatim.
        a_wo_d = re.sub(r"\\item\[\(d\)\].*?(?=\\end\{itemize\})", "", a)
        if " ".join(a_wo_d.split()) == " ".join(b.split()):
            print("NOTE 2d: A2:weights item (d) removed as approved; label, opening and (a)-(c) verbatim")
            continue
    if a != b and lab in ("lem:B-des", "prop:B-conc"):
        # R3 (approved coordination with Pod 1, 2026-12-09): item (v) is cut to its first clause, (DG) only; the (ND)
        # clause and the sub-item (W) go. Nothing else may change.
        a_r3 = re.sub(r"(\\abs\{S\\cup J\}\\le q'\$); \(ND\) is the condition.*?\\end\{itemize\}", r"\1.", a, count=1)
        if a_r3 != a and a_r3 == b:
            print("NOTE 2f: lem:B-des(v) cut to (DG) only as approved (R3); rest of the statement verbatim")
            continue
        if a_r3 != a:
            a = a_r3
        pa, pb = des_part(a), des_part(b)
        if pa is not None and pb is not None:
            ta, tb = pa.split(), pb.split()
            bad_tok = []
            for op, i1, i2, j1, j2 in difflib.SequenceMatcher(None, ta, tb, autojunk=False).get_opcodes():
                if op == "equal":
                    continue
                des_report.append(f"{op}: -[{' '.join(ta[i1:i2])}] +[{' '.join(tb[j1:j2])}]")
                bad_tok += [t for t in ta[i1:i2] + tb[j1:j2] if not DES_OK.match(t)]
            if not bad_tok:
                continue
            des_report.append("   disallowed tokens: " + " ".join(bad_tok[:30]))
    if a != b:
        changed_stmt.append(lab)
if des_report:
    print("NOTE 2c: lem:B-des item-level lock, word diff of the design-event part (letter refs / connectives allowed):")
    for r in des_report:
        print("   ", r[:300])
if missing:
    fail = True
    print("FAIL 2a: protected labels no longer defined:", missing)
if changed_stmt:
    fail = True
    print("FAIL 2b: statement text changed for protected labels:", changed_stmt)
if not missing and not changed_stmt:
    print(f"OK 2: {len(protected)} protected labels (cited outside the pod scope, or Pod 1 as-stated) are defined "
          "with identical statement text")
print("   protected:", " ".join(protected))

removed = sorted(set(defined_old) - set(defined_new))
dangling = sorted(l for l in removed if l in all_refs)
undefined_any = sorted(l for l in all_refs if l not in defined_new and l in defined_old)
if dangling or undefined_any:
    fail = True
    print("FAIL 3: removed labels still referenced:", sorted(set(dangling) | set(undefined_any)))
else:
    print(f"OK 3: removed labels ({len(removed)}) are referenced nowhere:", " ".join(removed) or "none")

# 5. HQ's C_star invariants (ruling 2026-12-09) for R1: (a) C_star>=1, M_{0star}>=16 stated, printed forms
# C_1=33/C_star^2, c_H=1/(4C_star^2), C_1/c_H=132 exact, B_assumptions.tex untouched; (b) C_1 depends only on
# (s,A,c_psi,kappa-bar), not on L; (c) no numeric value of C_star, c_H, M_0, C_1 in a printed statement or remark;
# (d) Lean statements byte-identical. (c), (d) and the B_assumptions part of (a) are implied by check 1.
a1 = new_txt.get(D + "appendix/A1_thm1.tex", "")
a1n = " ".join(strip_comments(a1).split())
inv_fail = []
for pat, name in [(r"C_\\star\s*\\ge\s*1", "C_star >= 1"), (r"M_\{0\\star\}\s*\\ge\s*16", "M_{0star} >= 16"),
                  (r"\\frac\{?1\}?\{4C_\\star\^2\}", "c_H = 1/(4C_star^2)"),
                  (r"\\frac\{33\}\{C_\\star\^2\}", "C_1 = 33/C_star^2")]:
    if not re.search(pat, a1n):
        inv_fail.append(name)
# (b) heuristic: every defining line of C_star / C_X / C_ct / C'_star in the pod files must not contain the symbol L
Lsym = re.compile(r"(?<![A-Za-z\\{])L(?![A-Za-z])")
deflines = []
for f, t in new_txt.items():
    if not POD_TEX.match(f):
        continue
    for i, line in enumerate(strip_comments(t).splitlines(), 1):
        if re.search(r"(C_\\star|C_X|C_\{\\rm ct\}|C'_\\star)\s*(:=|=)", line) and Lsym.search(line):
            deflines.append(f"{f}:{i}: {line.strip()[:160]}")
if inv_fail or deflines:
    fail = True
    if inv_fail:
        print("FAIL 5a: A1_thm1.tex no longer states:", inv_fail)
    for d in deflines:
        print("FAIL 5b: a definition of C_star/C_X mentions L (C_1 must not depend on L):", d)
else:
    print("OK 5: C_star >= 1, M_0star >= 16, c_H = 1/(4C_star^2), C_1 = 33/C_star^2 stated in A1_thm1.tex; no definition "
          "of C_star/C_X/C_ct mentions L (heuristic for (b)); (c), (d) and B_assumptions untouched follow from check 1")

# 2e. Pod 3 relies on the notation of sec:B-posttools: the text from its heading to the first lemma is frozen.
def posttools_intro(t):
    t = strip_comments(t)
    i = t.find("\\label{sec:B-posttools}")
    if i < 0:
        return None
    j = t.find("\\begin{lemma}", i)
    return " ".join(t[i:j].split())


f_pt = D + "appendix/A0t_tools.tex"
pa, pb = posttools_intro(old_txt.get(f_pt, "")), posttools_intro(new_txt.get(f_pt, ""))
if pa is None or pa != pb:
    fail = True
    print("FAIL 2e: the sec:B-posttools notation (heading to first lemma) changed (Pod 3 depends on it)")
else:
    print("OK 2e: sec:B-posttools notation unchanged (Pod 3); Pod 3's 7 items are in the protected list")

# 6. C_E under R2 (Theory manager, 2026-12-09; same rule as C_star): its printed dependence list stays as printed
# (statements/remarks locked by check 1), no numeric value of C_E is printed anywhere, Lean statements byte-identical
# (check 1). Here: no line of any .tex assigns C_E a numeric value.
ce_bad = []
for f, t in new_txt.items():
    for i, line in enumerate(strip_comments(t).splitlines(), 1):
        if re.search(r"C_E\s*(:=|=|\\le|\\ge)\s*[0-9]", line):
            ce_bad.append(f"{f}:{i}: {line.strip()[:160]}")
if ce_bad:
    fail = True
    for d in ce_bad:
        print("FAIL 6: numeric value of C_E printed:", d)
else:
    print("OK 6: no numeric value of C_E printed; its dependence list and the Lean statements are locked by check 1")

print("LOCK CHECK PASS" if not fail else "LOCK CHECK FAIL")
sys.exit(1 if fail else 0)
