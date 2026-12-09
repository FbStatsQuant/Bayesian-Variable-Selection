r"""Label specification for REDIRECTS.md: planned fate of every label (HQ plan CP-A v1.2 + the W5 brief).
Fate codes: KEPT, MOVED, ALIAS, REDIRECT, DEAD.  Each entry: (label, group, code, fate text, target or None)."""

A0F = "A0f_proof_D.tex"
SPEC = [
 # ---- A0f_proof_D.tex: the whole file goes ---------------------------------------------------------------------
 ("sec:B-proof-D", "A0f", "REDIRECT",
  "section removed with A0f; the proof of Theorem 1 is the subsection `app:thm1` (Steps 0-5)", "app:thm1"),
 ("eq:B-D-constants", "A0f", "REDIRECT",
  "display removed with A0f; the same $c_H,M_0$ (plus $C_1$, $n_0$) are the boxed display of the constants of the new §A.2", "A1:eq:consts"),
 ("lem:B-D-exc", "A0f", "DEAD",
  "lemma removed. (a) -> one sentence in Step 4 ($\\pret=p\\ge2$ on the design event); (b) -> the null-constant-response sentence, label `T1s:null` (Step 5); (c1)-(c3) -> the Step 5 inclusion and union bound. Every reference sits in removed text or in A1 text that the rewrite replaces", None),
 ("prop:B-D-explicit", "A0f", "DEAD",
  "proposition removed: it is Theorem 1 with explicit constants, proved once in `A1:sec:proof` (ruling R1)", None),
 ("rem:B-D-as", "A0f", "DEAD",
  "remark removed (0 references): duplicate of the almost-sure form, `A1_thm1.tex` l.412-423 (signed note 8, kept)", None),
 # ---- the older density proposition ----------------------------------------------------------------------------
 ("thm:th-dist", "A0a", "MOVED",
  "the older Proposition (A0a l.73-88) is removed; the LABEL survives, attached to a three-line density consequence in the new §A.2 (note 3). The older misspecification branch (A0h, A0a l.161-245) stays whole and keeps citing it", None),
 # ---- A1_thm1.tex ---------------------------------------------------------------------------------------------
 ("app:thm1", "A1", "KEPT", "section label survives (`sections/04`:41, 232; A3:10, 119, 663; A5:15)", None),
 ("A1:sec:conv", "A1", "KEPT", "conventions paragraph, 26 -> about 14 lines (K0); 0 references, so a missing label would lose nothing", None),
 ("A1:sec:inputs", "A1", "DEAD", "'Results used' (I-1)-(I-7), 105 lines, removed: each result is cited where it is used; 0 references", None),
 ("A1:eq:C2", "A1", "DEAD", "cross-check display of (I-5)(c2): removed with (I-5); 4 references, all inside removed text", None),
 ("A1:sec:const", "A1", "KEPT", "constants paragraph, kept shortened (K17); it now also carries the dependence sentence (see `A1:lem:dep`)", None),
 ("A1:eq:consts", "A1", "KEPT", "boxed display of $c_H,M_0,C_1$ kept (K17); it is also the target of `eq:B-D-constants`", None),
 ("A1:lem:dep", "A1", "REDIRECT",
  "lemma removed; its content is the sentence on the dependence of $c_H,M_0,C_1,n_0^{\\rm A},n_0(M)$ inside `A1:sec:const` (`T1_thm1.tex` {DEPLINES}). One reference is in the MOVED unit (A1 l.462)", "A1:sec:const"),
 ("A1:eq:arith", "A1", "DEAD", "arithmetic display inlined into Steps 3 and 5 (R1); 3 references, all in removed/rewritten text.", None),
 ("A1:sec:support", "A1", "DEAD", "section removed (one sentence replaces the support lemma: $\\abs S>k+x\\Rightarrow\\abs S>r+x$, Astra 2); 0 references", None),
 ("A1:lem:support", "A1", "DEAD", "lemma inlined as that one sentence; 3 references, all in removed or rewritten text", None),
 ("A1:eq:C4", "A1", "DEAD", "inclusion $B_n\\subseteq\\mathrm{Bad}_t$ inlined into Step 3; 2 references, in removed or rewritten text", None),
 ("A1:sec:joint", "A1", "DEAD", "section removed; 0 references", None),
 ("A1:lem:joint", "A1", "DEAD", "named lemma dropped (Astra 2): its two lines go into Step 5; 5 references, all in removed or rewritten text", None),
 ("A1:eq:C5", "A1", "DEAD", "display of the Step 5 inclusion, restated inside Step 5; 0 references", None),
 ("A1:sec:proof", "A1", "KEPT", "proof of Theorem 1, Steps 0-5 (K16); referenced by the kept notes (A1 l.410, 414)", None),
 ("A1:sec:compl", "A1", "KEPT", "complements (signed notes 3, 5, 8), shortened", None),
 ("A1:lem:uniq", "A1", "KEPT", "uniqueness (note 5), shortened, label kept; its other references are the removed assumptions table", None),
 ("A1:sec:cor", "A1", "KEPT", "Corollary 2(i), about 10 lines (K22, R8)", None),
 ("A1:sec:slack", "A1", "MOVED", "moves with its unit to Appendix B (`tex/T1_moved_to_appB.tex`), label unchanged; its one reference is the A1 introduction (rewritten)", None),
 ("A1:lem:super", "A1", "MOVED", "moves to Appendix B with Proposition S, label unchanged; used only by `A1:prop:S`", None),
 ("A1:prop:S", "A1", "MOVED", "moves to Appendix B next to `prop:B-A5`, label unchanged, qualifier $s\\ge1$ kept; 0 \\ref (the B2 sentence is prose)", None),
 ("A1:sec:A5", "A1", "DEAD", "section removed: Proposition C is replaced by `prop:B-A5`; its one reference is the A1 introduction (rewritten)", None),
 ("A1:prop:C", "A1", "REDIRECT", "proposition removed, replaced by `prop:B-A5` (`B_assumptions.tex` l.88); the only reference is the removed assumptions table", "prop:B-A5"),
 # ---- items that move from §A.1 to §A.2 with labels unchanged -------------------------------------------------
 ("lem:B-aux-core", "move", "MOVED", "fixed-design lemma moves A0i l.442-682 -> §A.2 (`T1_core.tex`), label unchanged", None),
 ("lem:B-aux-transfer", "move", "MOVED", "transfer lemma moves A0i l.684-730 -> §A.2 (`T1_contraction.tex`), label unchanged", None),
 ("prop:B-contract", "move", "MOVED", "contraction bound moves A0d l.130-154 (+ proof A0i l.732-814) -> §A.2, label unchanged", None),
 ("eq:B-contract", "move", "MOVED", "display of the contraction bound, label unchanged", None),
 ("eq:B-aux-CX", "move", "MOVED", "constants $C_{X,1..8},C_X,M_X$ of the core, label unchanged", None),
 ("eq:B-aux-nX", "move", "MOVED", "onset $n_X$ of the core, label unchanged", None),
 ("eq:B-aux-sandwich", "move", "MOVED", "sandwich inequality of the core, label unchanged", None),
 ("lem:B-aux-ridge", "move", "MOVED", "ridge lemma moves A0i l.141-160 -> §A.2, label unchanged; Cor 2G cites it (A4p1:32, 116, 127)", None),
 # ---- other §A.1 items the writers touch ------------------------------------------------------------------------
 ("prop:B-conc", "touch", "ALIAS", "statement merged into `lem:B-des` (R6); the label stays as an alias; every `prop:B-conc`(a)-(g) in a surviving text is redirected to the lettering of `lem:B-des`", "lem:B-des"),
 ("lem:B-des", "touch", "KEPT", "one design lemma, items (P), (P$^+$), (i)-(v) lettered as now; consumers A4p1:238, 267; A4p2:510; A5:21, 517-521", None),
 ("lem:B-window", "touch", "KEPT", "kept shortened (24 -> 12 lines), (a),(b) lettering kept", None),
 ("lem:B-aux-subg", "touch", "KEPT", "kept shortened (31 -> 28 lines)", None),
 ("lem:B-scale", "touch", "KEPT", "kept shortened (85 -> 60), (a)-(f) lettering kept; consumers A4p1:31, 51; A4p2:508", None),
 ("lem:B-hell", "touch", "KEPT", "kept shortened (80 -> 62), (a),(b) kept; consumers A4p1:31, 141, 142; A5:20, 135", None),
 ("def:B-fd", "touch", "KEPT", "stays in A0d (l.48-65) as Theorem 2's full definition (`T1_core.notes.md` (d)); the core unit restates (E), (C), (ND) under `T1s:def-fd`. Both must agree item by item; cited by A0e:6, A0g:53, A0b:98, 120, A0d:128, 163 and by A1 l.84-85, 92", None),
 ("def:B-msharp", "touch", "KEPT", "defines $m^\\sharp_n$ (T2's selection cutoff); untouched. ERRATUM: `A1_thm1.tex` l.306 cites it for $m_n(t)$, a wrong pointer; $m_n(t)$ is defined under `T1s:mn`", None),
 ("prop:B-A5", "touch", "KEPT", "Appendix B, `B_assumptions.tex` l.88: replaces `A1:prop:C`", None),
]
FULL_EXTRA = {"prop:B-conc", "def:B-fd", "def:B-msharp", "prop:B-A5"}   # also get sentence-level reference lists

# F3 section 6 rows: (label(s), what F3 says, consumers as F3 lists them: {file-short: [lines]})
def L(*a): return list(a)
F3_ROWS = [
 ("prop:B-conc / lem:B-des", ["lem:B-des"], {"A4_cor2g_part1.tex": [238, 267], "A4_cor2g_part2.tex": [510], "A5_cor3.tex": [21, 517, 518, 519, 520, 521]}),
 ("lem:B-score", ["lem:B-score"], {"A4_cor2g_part1.tex": [31, 72, 117, 119, 127, 149], "A5_cor3.tex": [20, 56]}),
 ("lem:B-scale", ["lem:B-scale"], {"A4_cor2g_part1.tex": [31, 51], "A4_cor2g_part2.tex": [508]}),
 ("lem:B-hell", ["lem:B-hell"], {"A4_cor2g_part1.tex": [31, 141, 142], "A5_cor3.tex": [20, 135]}),
 ("lem:B-aux-det/-prior/-tail/-ridge/-chi", ["lem:B-aux-det", "lem:B-aux-prior", "lem:B-aux-tail", "lem:B-aux-ridge", "lem:B-aux-chi"],
  {"A4_cor2g_part1.tex": [31, 32, 116, 119, 123, 124, 127, 133, 156, 349], "A4_cor2g_part2.tex": [437, 524, 681, 707]}),
 ("lem:B-post", ["lem:B-post"], {"A3_thm3.tex": [109], "A4_cor2g_part1.tex": [30, 136], "A4_cor2g_part2.tex": [105, 107, 584]}),
 ("lem:B-pop", ["lem:B-pop"], {"A5_cor3.tex": [21, 32]}),
 ("lem:B-red", ["lem:B-red"], {"A1_thm1.tex": [150, 435], "A5_cor3.tex": [21, 607]}),
 ("lem:B-floor", ["lem:B-floor"], {"A4_cor2g_part1.tex": [726, 760]}),
 ("lem:B-D-exc", ["lem:B-D-exc"], {"A1_thm1.tex": "any"}),
 ("prop:B-contract, lem:B-aux-core, lem:B-aux-transfer", ["prop:B-contract", "lem:B-aux-core", "lem:B-aux-transfer"], {"A1_thm1.tex": "any"}),
 ("eq:th-dens, eq:th-truth, eq:th-pseudo, rem:th-thresholds", ["eq:th-dens", "eq:th-truth", "eq:th-pseudo", "rem:th-thresholds"], {"inside §A.1 only": "any"}),
 ("app:prelim", ["app:prelim"], {"A4_cor2g_part1.tex": [30]}),
 ("app:thm1", ["app:thm1"], {"sections/04_main_results.tex": [41, 232], "A3_thm3.tex": [10, 119, 663], "A5_cor3.tex": [15]}),
 ("A1:prop:C", ["A1:prop:C"], {"none outside §A.2": "any"}),
 ("A1:prop:S", ["A1:prop:S"], {"B2_result_remarks.tex": [21, 22, 23]}),
]
