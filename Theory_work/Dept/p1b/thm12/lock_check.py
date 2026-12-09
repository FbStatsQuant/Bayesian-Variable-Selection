"""Pod 2 lock check (Thm 1 + Cor 2(i), Thm 2 + Cor 1, shared Sec. A.1 core).

Usage (from anywhere in the repo):  python lock_check.py [BASE] [--rev REV]
  BASE defaults to a504edfa; REV = a commit to check (default: working tree).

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

BASE = "a504edfa"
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
for lab in protected:
    if lab not in defined_new:
        missing.append(lab)
        continue
    a = statement_block(old_txt[defined_old[lab]], lab)
    b = statement_block(new_txt[defined_new[lab]], lab)
    if a != b:
        changed_stmt.append(lab)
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

print("LOCK CHECK PASS" if not fail else "LOCK CHECK FAIL")
sys.exit(1 if fail else 0)
