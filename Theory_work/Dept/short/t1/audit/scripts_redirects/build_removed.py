r"""Builds Theory_work/Dept/short/t1/REMOVED_MERGED.md (W5). Usage: python -I build_removed.py <repo-root>"""
import sys, os, re, datetime, subprocess
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *

ud, ur = unit_scan()
HEAD = subprocess.run(["git", "-C", ROOT, "rev-parse", "--short", "HEAD"], capture_output=True, text=True).stdout.strip()
out = []
def P(s=""):
    out.append(s)

A0F, A1, A0A, A0C, A0D, A0E, A0I = ("appendix/" + x for x in
    ["A0f_proof_D.tex", "A1_thm1.tex", "A0a_setting.tex", "A0c_tools.tex", "A0d_cited.tex", "A0e_design.tex", "A0i_cited_proofs.tex"])

# fate codes: K kept, KS kept shortened, MG merged, IN inlined, MV moved (labels unchanged), AB moved to Appendix B, DUP removed as duplicate, TAN removed as tangent
# row = (id, labels, title, file, a, b, code, fate text, newloc spec)
#   newloc spec: ("label", lab) -> unit:line of that label; ("text", s)
R = []
def row(i, labs, title, f, a, b, code, fate, new=None):
    R.append(dict(id=i, labs=labs, title=title, f=f, a=a, b=b, code=code, fate=fate, new=new))

# ---------------- A0f_proof_D.tex (216 lines) -------------------------------------------------------------------------
row("A0f-1", ["sec:B-proof-D"], "Proof of Proposition th-dist: heading and opening paragraph", A0F, 3, 9, "DUP",
    "removed as duplicate of the §A.2 introduction (A1 l.9-19): 'unit noise, contraction bound at $t=M\\log n/C_\\star^2$, one design event, one union bound'", ("label", "app:thm1"))
row("A0f-2", [], "Reading of Proposition prop:B-contract: conventions (R-a)-(R-d)", A0F, 11, 26, "MG",
    "merged into `A1:sec:const` ((R-b) maxima over $\\sz\\le s$; (R-c) monotonicity of the constants) and Step 1 ((R-d) scale); (R-a) uniformity at fixed parameter values duplicates the A1 'Uniformity' remark (l.356-357, tangent)", ("label", "A1:sec:const"))
row("A0f-3", ["eq:B-D-constants"], "Constants ($c_\\star,C_\\star,\\dots$; $c_H,M_0$; $\\bar n_0,n_0(M)$)", A0F, 28, 45, "DUP",
    "removed as duplicate of `A1:sec:const` (A1 l.152-173), the same constants defined twice (F3 row 39)", ("label", "A1:eq:consts"))
row("A0f-4", [], "Exceptional data sets: the enlarged exceptional set $\\{p_{\\rm ret}<p\\}\\cup\\mathcal E^{\\rm const}$, $\\mathcal F_n$", A0F, 47, 63, "DUP",
    "removed as duplicate of the Step 5 inclusion (A1 l.317-333); the enlarged convention is not needed because the theorem's display covers partial retention (Astra 2)", None)
row("A0f-5", [], "Setting of the next lemma: $\\mathcal E^M_{\\rm des}$, $\\mathcal E^{\\rm if}_t$, $\\mathcal E^{\\rm good}_t$, $\\mathrm{Bad}_t$", A0F, 65, 79, "MG",
    "merged into Steps 4-5 of `A1:sec:proof` (the events keep their names; ruling R1)", ("label", "A1:sec:proof"))
row("A0f-6", ["lem:B-D-exc"], "Lemma [Exceptional sets and the good event] (a), (b), (c1)-(c3) with proof", A0F, 81, 129, "IN",
    "inlined: (a) -> Step 4 (one sentence); (b) -> the null-constant-response sentence `T1s:null` in Step 5; (c1)-(c3) -> the Step 5 inclusion and union bound", ("label", "T1s:null"))
row("A0f-7", ["prop:B-D-explicit"], "Proposition [Prop th-dist with explicit constants] and its proof, Steps 0-5", A0F, 131, 207, "DUP",
    "removed as duplicate of `A1:sec:proof` Steps 0-5 (the same numbering; Theorem 1 is proved once, R1; F3 row 43)", ("label", "A1:sec:proof"))
row("A0f-8", ["rem:B-D-as"], "Remark [Almost-sure convergence]", A0F, 209, 216, "DUP",
    "removed as duplicate of the almost-sure form of A1 (l.412-423, signed note 8)", None)

# ---------------- A1_thm1.tex (680 lines) -------------------------------------------------------------------------------
row("A1-1", ["app:thm1"], "Subsection heading, introduction, two \\todo", A1, 7, 19, "KS", "kept shortened; the `\\todo` (l.18-19) is settled in the rewrite", ("label", "app:thm1"))
row("A1-2", ["A1:sec:conv"], "Conventions and notation (retained/population support, event of the theorem)", A1, 21, 45, "KS", "kept shortened (K0, about 14 lines); two support symbols $r\\le k\\le s$ (ruling 7)", ("label", "A1:sec:conv"))
row("A1-3", [], "(I-1) Scale reduction (restates `lem:B-scale`)", A1, 51, 60, "DUP", "removed as duplicate of `lem:B-scale`; applied once, in Step 1", ("label", "lem:B-scale"))
row("A1-4", [], "(I-2) Window and range (restates `lem:B-window`)", A1, 62, 66, "DUP", "removed as duplicate of `lem:B-window`; part (b) is inlined in Step 0", ("label", "lem:B-window"))
row("A1-5", [], "(I-3) Design event (restates `prop:B-conc` and `lem:B-des`)", A1, 68, 88, "DUP", "removed as duplicate of `lem:B-des`; the items are verified once, in Step 4", ("label", "lem:B-des"))
row("A1-6", [], "(I-4) The fixed-design core and the transfer (restates `prop:B-contract`, `lem:B-aux-core`, `lem:B-aux-transfer`, `lem:B-hell`); definition of $C^{(k)}$, $\\mathcal G$; two \\todo", A1, 90, 126, "DUP",
    "removed as duplicate of the four statements it restates; $C^{(k)}$ and $\\mathcal G$ inlined into Steps 2 and 5; the `\\todo` (l.119-123) is settled", ("label", "prop:B-contract"))
row("A1-7", ["A1:eq:C2"], "(I-5) Exceptional sets (restates `lem:B-D-exc`; cross-checks (c2), (c3))", A1, 128, 143, "DUP", "removed as duplicate of `lem:B-D-exc`, itself inlined; the cross-checks are not premises", None)
row("A1-8", [], "(I-6) Design event on the window", A1, 145, 148, "IN", "inlined into Step 4", None)
row("A1-9", [], "(I-7) The candidate problem (cites `lem:B-red`)", A1, 150, 150, "IN", "inlined into the proof of Corollary 2(i), which cites `lem:B-red` where it is used", ("label", "A1:sec:cor"))
row("A1-10", ["A1:sec:const", "A1:eq:consts"], "Constants and what they depend on: maxima over $k\\le s$, boxed $c_H,M_0,C_1$, $n_0^{\\rm A}$, $n_0(M)$, $n_R$", A1, 152, 173, "KS", "kept shortened (K17); same values", ("label", "A1:eq:consts"))
row("A1-11", ["A1:lem:dep"], "Lemma [Dependence of the constants] and the sentence after it", A1, 175, 188, "MG", "merged into `A1:sec:const`: one sentence on the dependence of $c_H,M_0,C_1,n_0^{\\rm A},n_0(M)$", ("label", "A1:sec:const"))
row("A1-12", ["A1:eq:arith"], "Arithmetic used below: $C_\\star\\sqrt{t/n}=\\epsilon_n$, $C'_\\star t/\\log n=C_1M$, $e^{-c_\\star t}=n^{-2c_HM}$", A1, 190, 196, "IN", "inlined into Steps 3 and 5", ("label", "A1:eq:arith"))
row("A1-13", ["A1:sec:support", "A1:lem:support", "A1:eq:C4"], "Retained and population support: Lemma, consequence $B_n\\subseteq\\mathrm{Bad}_t$", A1, 198, 220, "IN", "inlined: one sentence ($\\abs S>k+x\\Rightarrow\\abs S>r+x$) replaces the lemma (Astra 2)", ("label", "A1:sec:proof"))
row("A1-14", ["A1:sec:joint", "A1:lem:joint"], "Joint bound on the good event (Lemma with proof)", A1, 222, 256, "IN", "inlined into Step 5; the named lemma is dropped (Astra 2)", ("label", "A1:sec:proof"))
row("A1-15", ["A1:sec:proof", "A1:eq:C5"], "Proof of Theorem 1, Steps 0-5 (incl. $F_n^+$ digression, cross-checks)", A1, 258, 354, "KS", "kept shortened (K16); the $F_n^+$ digression and cross-check sentences go; Steps 0-5 keep their numbers", ("label", "A1:sec:proof"))
row("A1-16", [], "Uniformity (a remark; not claimed in the statement)", A1, 356, 358, "TAN", "removed as tangent (F3 row 88)", None)
row("A1-17", [], "Where each assumption is used (table)", A1, 359, 376, "TAN", "removed as tangent (F3 row 89); its one `\\ref` (`A1:prop:C`, l.370) goes with it", None)
row("A1-18", ["A1:sec:compl"], "Complement: the two parts separately (note 3)", A1, 378, 384, "KS", "kept shortened (3 lines); carries `thm:th-dist` as the three-line density consequence (B1)", ("label", "A1:sec:compl"))
row("A1-19", ["A1:lem:uniq"], "Complement: uniqueness of the sparse representation, Lemma and remark (note 5)", A1, 385, 411, "KS", "kept shortened (about 11 lines)", ("label", "A1:lem:uniq"))
row("A1-20", [], "Complement: the almost-sure form (note 8)", A1, 412, 424, "KS", "kept shortened (about 5 lines)", ("text", "T1_thm1.tex 'The almost-sure form' paragraph"))
row("A1-21", ["A1:sec:cor"], "Proof of Corollary 2(i), with \\todo", A1, 425, 455, "KS", "kept shortened (K22, about 10 lines, R8); the `\\todo` (l.452-454) is settled", ("label", "A1:sec:cor"))
row("A1-22", ["A1:sec:slack"], "The values of the constants (paragraph)", A1, 457, 467, "MV", "moved to Appendix B with Proposition S (HQ: D3), `tex/T1_moved_to_appB.tex`", ("label", "A1:sec:slack"))
row("A1-23", ["A1:lem:super"], "Lemma [Mass of the supersets of a model]", A1, 468, 495, "MV", "moved to Appendix B (used only by Proposition S)", ("label", "A1:lem:super"))
row("A1-24", ["A1:prop:S"], "Proposition [A slack of order $M$ is necessary] with proof, closing sentence", A1, 496, 547, "MV", "moved to Appendix B next to `prop:B-A5`, qualifier $s\\ge1$ kept; supports `B2_result_remarks.tex` l.21-23", ("label", "A1:prop:S"))
row("A1-25", ["A1:sec:A5", "A1:prop:C"], "Assumption A5 cannot be dropped: Proposition [Exactly collinear predictors] with proof", A1, 548, 664, "DUP", "removed as duplicate of `prop:B-A5` (`B_assumptions.tex` l.88-159), the same proposition with its own proof (F3 row 97)", ("text", "`prop:B-A5`, existing (`B_assumptions.tex`:88)"))
row("A1-26", [], "Reading, and what is not claimed (Prop C commentary)", A1, 665, 680, "TAN", "removed as tangent (F3 row 98)", None)

# ---------------- §A.1 items the writers touch ------------------------------------------------------------------------
row("A1.1-1", ["thm:th-dist"], "Proposition [Consistency of the fitted density] and the paragraph after it (A0a)", A0A, 73, 88, "KS",
    "the older statement and its 'threshold' paragraph go; the LABEL is kept on a three-line density consequence (note 3). Cited by the kept misspecification branch (A0a:219; A0h:17, 505, 541, 542)", ("label", "T1s:density"))
row("A1.1-2", ["rem:th-thresholds"], "Remark [Thresholds and the meaning of $\\OP$] (A0a)", A0A, 129, 145, "K", "kept untouched (Cor 2G cites it)", None)
row("A1.1-3", ["lem:B-scale"], "Lemma [Scale reduction] (A0c)", A0C, 141, 205, "KS", "kept shortened in `T1_scale_hell.tex` (85 -> about 60); (a)-(f) lettering kept (K1)", ("label", "lem:B-scale"))
row("A1.1-4", ["lem:B-hell"], "Lemma [Hellinger bound] (A0c)", A0C, 213, 287, "KS", "kept shortened in `T1_scale_hell.tex` (80 -> about 62); (a), (b) kept (K14)", ("label", "lem:B-hell"))
row("A1.1-5", ["lem:B-window"], "Lemma [Window] (A0c)", A0C, 292, 312, "KS", "kept shortened in `T1_design.tex` (24 -> about 12); (b) is the range check of Step 0 (K2)", ("label", "lem:B-window"))
row("A1.1-6", ["def:B-fd"], "Definition [Conditions on a fixed design]: (E), (C), (ND) (A0d)", A0D, 48, 65, "K", "kept in A0d as Theorem 2's full definition; (E), (C), (ND) are restated in §A.2 as `T1s:def-fd` (`T1_core.tex`), which must agree item by item; `def:B-fd` is cited by A0e:6, A0g:53, A0b:98, 120", ("label", "T1s:def-fd"))
row("A1.1-7", ["prop:B-conc"], "Proposition [Design concentration] (a)-(g), statement (A0d)", A0D, 97, 121, "MG", "merged with `lem:B-des` into one design lemma (R6), label `lem:B-des`; `prop:B-conc` kept as an alias; both probability bounds, the $\\sigs^2$-scaled claims, arbitrary-$q$ and $M=1$, (DG), (ND), (W) kept", ("label", "lem:B-des"))
row("A1.1-8", ["prop:B-contract", "eq:B-contract"], "Proposition [Contraction bound] (statement, A0d) and paragraph before it", A0D, 123, 154, "MV", "moved to §A.2 (`T1_contraction.tex`); statement keeps general $\\kappa_0$, $\\sigs^2$ (ruling 5)", ("label", "prop:B-contract"))
row("A1.1-9", ["lem:B-des"], "Lemma [Design events] (A0e)", A0E, 18, 80, "KS", "kept shortened, merged with `prop:B-conc`; items (P), (P$^+$), (i)-(v) lettered as now (R6)", ("label", "lem:B-des"))
row("A1.1-10", ["lem:B-aux-subg"], "Lemma [Scalar sub-Gaussian facts] (A0i)", A0I, 18, 47, "KS", "kept shortened in `T1_design.tex` (about 28 lines)", ("label", "lem:B-aux-subg"))
row("A1.1-11", ["lem:B-aux-ridge"], "Lemma [Ridge quadratic forms] (A0i)", A0I, 141, 160, "MV", "moved to §A.2 (`T1_core.tex`), label unchanged; Cor 2G cites it", ("label", "lem:B-aux-ridge"))
row("A1.1-12", [], "Proof of the design lemma, Steps 0-4 of (c), kernel step (A0i, K3)", A0I, 203, 401, "KS", "kept shortened in `T1_design.tex` (199 -> about 160), merged under `lem:B-des`; kernel step kept (ZC-9)", ("text", "T1_design.tex l.126-200 (Steps 0-4 of (c))"))
row("A1.1-13", ["eq:B-aux-CX", "eq:B-aux-nX", "eq:B-aux-sandwich"], "The core's constants $C_{X,1..8}$, $C_X$, $M_X$, $n_X$, display (sandwich) (A0i)", A0I, 408, 440, "MV", "moved to §A.2 (`T1_core.tex`); values kept (R5), $\\kappa_0=\\tfrac12$ only where the ruling allows", ("label", "eq:B-aux-CX"))
row("A1.1-14", ["lem:B-aux-core"], "Lemma [Fixed design with unit noise] and proof, Steps 1-7 (A0i)", A0I, 442, 682, "MV", "moved to §A.2 (`T1_core.tex`), shortened (243 -> about 190); (G1)-(G3), (2a)-(2c), $\\mathcal M_1$-$\\mathcal M_4$ kept", ("label", "lem:B-aux-core"))
row("A1.1-15", ["lem:B-aux-transfer"], "Lemma [From the sample to the population] and proof (A0i)", A0I, 684, 730, "MV", "moved to §A.2 (`T1_contraction.tex`), shortened (48 -> about 40); stays (ruling 6)", ("label", "lem:B-aux-transfer"))
row("A1.1-16", [], "Proof of the contraction bound (A0i): four events, measurability, Fubini, union bound", A0I, 732, 814, "MV", "moved to §A.2 (`T1_contraction.tex`), shortened (83 -> about 60); pointwise step is one isolated paragraph", ("label", "prop:B-contract"))

FATE_NAME = {"K": "kept", "KS": "kept shortened", "MG": "merged", "IN": "inlined", "MV": "moved", "AB": "moved to Appendix B",
             "DUP": "removed as duplicate", "TAN": "removed as tangent"}

OWNB = {
 "A1.1-7": [(A0I, 203, 401), (A0E, 1, 89), (A0D, 97, 121)],
 "A1.1-9": [(A0I, 203, 401), (A0E, 1, 89), (A0D, 97, 121)],
 "A1.1-12": [(A0I, 203, 401), (A0E, 1, 89), (A0D, 97, 121)],
 "A1.1-8": [(A0I, 402, 814), (A0D, 123, 159)],
 "A1.1-13": [(A0I, 402, 814), (A0D, 123, 159)],
 "A1.1-14": [(A0I, 402, 814), (A0D, 123, 159)],
 "A1.1-15": [(A0I, 402, 814), (A0D, 123, 159)],
 "A1.1-16": [(A0I, 402, 814), (A0D, 123, 159)],
 "A1.1-6": [(A0D, 18, 74)],
}
def used_elsewhere(r):
    labs = r["labs"]
    own = [(r["f"], r["a"], r["b"])] + OWNB.get(r["id"], [])
    by = {}
    for lab in labs:
        for f, l, cmd, t, c in ref_rows(lab):
            if is_removed_class(c):
                continue
            if any(f == of and oa <= l <= ob for of, oa, ob in own):
                continue
            # ignore references that sit inside another row of the same removed family (A1 restated text is 'rewritten')
            by.setdefault(short(f), set()).add(l)
    return "; ".join("%s:%s" % (k, fmt_lines(v)) for k, v in sorted(by.items())) or "-"

def newloc(r):
    s = r["new"]
    if not s:
        return ""
    if s[0] == "label":
        lab = s[1]
        if lab in ud:
            n, l = ud[lab][0]
            return "`%s:%d` (`%s`)" % (n, l, lab)
        return "(`%s` not yet in a unit)" % lab
    return s[1]

P("# REMOVED_MERGED: the removed / merged lemma list for CP-B")
P()
P("Worker W5, Team T1. One row per lemma, proposition, remark or named paragraph of `A0f_proof_D.tex` (216 lines), `A1_thm1.tex` (680 lines) and of the §A.1 items the writers touch. Built from the working tree at `%s`; nothing edited. Line numbers are those of the frozen files (`Manuscript/jrssb_draft/appendix/`); `lines` is last - first + 1. \"New location\" is filled from the units now in `tex/` (`T1_*.tex`, %s); \"used elsewhere\" is every `\\ref` to the row's labels from text that SURVIVES, outside the row's own lines, from `REDIRECTS.md` (A1/A0f references from removed or inlined text are not counted; the row's own label may have no label at all, then `-`)." % (HEAD, ", ".join(os.path.basename(f) for f in unit_files())))
P()
P("Fate codes: **kept** / **kept shortened in `<unit>`** / **merged into `<item>`** / **inlined into `<step>`** / **moved** (label unchanged; to §A.2 or, where stated, to Appendix B) / **removed as duplicate of `<item>`** / **removed as tangent**. Kinds of cut follow F3 (`audit/F3_items.tsv`) and CPA_PLAN §5. Pages are not measured here.")
P()
tot = {}
def table(rows, title):
    P("### " + title)
    P()
    P("| # | label(s) | title | present file:lines | lines | fate | new location | used elsewhere (surviving text) |")
    P("|---|---|---|---|---|---|---|---|")
    for r in rows:
        n = r["b"] - r["a"] + 1
        tot.setdefault(r["id"].split("-")[0], {}).setdefault(r["code"], 0)
        tot[r["id"].split("-")[0]][r["code"]] += n
        labs = ", ".join("`%s`" % x for x in r["labs"]) if r["labs"] else "-"
        nm = FATE_NAME[r["code"]]
        txt = r["fate"]
        if txt.lower().startswith(nm.lower()):
            txt = txt[len(nm):]
            txt = txt if txt[:1] in ":; ,." or not txt else " " + txt
            txt = txt.lstrip(":; ,.") if False else txt
        else:
            txt = ": " + txt
        P("| %s | %s | %s | `%s:%d-%d` | %d | **%s**%s | %s | %s |" % (r["id"], labs, r["title"], short(r["f"]), r["a"], r["b"], n, nm, txt, newloc(r), used_elsewhere(r)))
    P()
table([r for r in R if r["id"].startswith("A0f")], "1. `A0f_proof_D.tex` (216 lines; the whole file goes)")
table([r for r in R if r["id"].startswith("A1-")], "2. `A1_thm1.tex` (680 lines)")
table([r for r in R if r["id"].startswith("A1.1")], "3. §A.1 items the writers touch")

P("### 4. Lines by fate (frozen files)")
P()
P("| block | " + " | ".join(FATE_NAME[c] for c in ["K", "KS", "MG", "IN", "MV", "DUP", "TAN"]) + " | lines in rows | file lines |")
P("|---|" + "---|" * 9)
for blk, nm, fl in [("A0f", "`A0f_proof_D.tex`", 216), ("A1", "`A1_thm1.tex`", 680), ("A1.1", "§A.1 items touched", None)]:
    d = tot.get(blk, {})
    P("| %s | %s | %d | %s |" % (nm, " | ".join(str(d.get(c, 0)) for c in ["K", "KS", "MG", "IN", "MV", "DUP", "TAN"]), sum(d.values()), fl if fl else "-"))
P()
P("(The rows of block `A1.1` overlap -- e.g. the design proof is inside the design lemma's family -- so its totals are not a partition.)")
P()
P("Lines of A0f and A1 not in any row are blank lines, headings and the file header (A0f: 1-2, 10, 27, 46, 64, 80, 130, 208; A1: 1-6, 20, 46, 50, 61, 67, 89, 127, 144, 149, 151, 174, 189, 197, 221, 257, 355, 377, 456, 548 and a few separators). The 'moved' lines of A1 (l.457-547, 91 lines) are the unit `tex/T1_moved_to_appB.tex`.")
P()
P("### 5. Reading notes")
P()
P("- **Same proof, only shorter.** Nothing in the DUP/TAN rows of A0f is an argument that A1 lacks: A0f's Steps 0-5 are A1's Steps 0-5 with the size clause dropped, and A1 is the version that keeps the clause (`F3_items.tsv` rows 39-44, 83-98). The one mathematical statement of A0f with no twin in A1 is `lem:B-D-exc`(b) (constant response has probability 0); it is kept as `T1s:null`.")
P("- **What moves out of Theorem 1's block.** Rows A1.1-6, -8, -11, -13, -14, -15, -16 change section (§A.1 -> §A.2) but not label; the only external consumers are Cor 2G (`lem:B-aux-ridge`: A4p1:32, 116, 127; `lem:B-des`, `lem:B-scale`, `lem:B-hell`, which stay in place) and the notation tables of A0b (`prop:B-contract`, `lem:B-aux-core`, `lem:B-aux-transfer`, `eq:B-aux-CX`, `eq:B-aux-nX`: A0b:122-123, 132, 134).")
P("- **Rows with a label that something outside still cites (must not be dropped):** `thm:th-dist` (19 surviving references; blocker B1 of `REDIRECTS.md`), `def:B-fd` (alias), `prop:B-conc` (alias), `lem:B-aux-ridge`, `lem:B-des`, `lem:B-scale`, `lem:B-hell`, `lem:B-window` (only A0b, A0e, A0g).")
P("- **Doubts.** (i) The per-row line counts are from the frozen files, not from the new units: `notes.md` of each writer has the 'after' counts. (ii) Row A1-15 is 'kept shortened' because Steps 0-5 are rewritten in the §A.1 notation (WRITER_RULES 2), not copied. (iii) 'used elsewhere' for the A1 labels counts only text outside the removed ranges; a reference from A1's restated Steps (e.g. l.34, 160, 290 to `lem:B-D-exc`) is a sentence the rewrite replaces, listed in `REDIRECTS.md` section 2.")
P()
open(os.path.join(T1, "REMOVED_MERGED.md"), "w", encoding="utf-8", newline="\n").write("\n".join(out) + "\n")
print("REMOVED_MERGED.md written,", len(out), "lines")
