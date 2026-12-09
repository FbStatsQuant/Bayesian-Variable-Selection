blockers = []

def unit_lines(unit, rx):
    f = os.path.join(TEX, unit)
    if not os.path.exists(f):
        return []
    return [i for i, l in enumerate(open(f, encoding="utf-8").read().split("\n"), 1) if re.search(rx, l)]

_dl = unit_lines("T1_thm1.tex", r"depends, beyond these")
DEPLINES = ("l.%d-%d" % (_dl[0] - 2, _dl[0] + 2)) if _dl else "(dependence sentence not found)"
_cs = unit_lines("T1_thm1.tex", r"Section~\\ref\{A1:sec:const\}")
CONSTREFS = ", ".join("l.%d" % x for x in _cs) if _cs else "none yet"

def status(lab):
    return ("defined at `tex/%s:%d`" % ud[lab][0]) if lab in ud else "NOT defined in any unit"

# B1: thm:th-dist
tdist = ref_rows("thm:th-dist")
n_surv = len([r for r in tdist if not is_removed_class(r[4])])
if "thm:th-dist" in ud:
    b1 = ("**B1. `thm:th-dist`: %s (resolved).** The label of the older density proposition is now carried by the density consequence of the new §A.2 (`T1s:density`: %s). "
          "Remaining check: the consequence must state what the kept misspecification branch uses (A0a:219; A0h:541-545): the fitted-density conclusion, with $c_H,M_0$ depending on "
          "$(s,A,L,c_\\psi,\\bar\\kappa)$ and the threshold $n_0(M)$ (section 8). The %d references in §A.1 text are listed in section 2.2." % (status("thm:th-dist"), status("T1s:density"), n_surv))
else:
    b1 = ("**B1. `thm:th-dist` is not yet defined in any unit.** The plan keeps the label on a three-line density consequence in the new §A.2. The unit `T1_thm1.tex` has that "
          "consequence as `T1s:density` (%s) but carries no `\\label{thm:th-dist}`. Without it **%d references** are lost, %d of them in §A.1 text that survives "
          "(section 2.2): `A0_preliminaries.tex`:22, 26, 29, 32; `A0a`:12, 219; `A0b`:70, 99, 128, 176; `A0c`:289; `A0d`:3, 5, 12; `A0e`:14; `A0h`:17, 505, 541, 542. "
          "Fix: add `\\label{thm:th-dist}` to that consequence (second label on the same environment), and make it state what A0h l.541-545 uses: the fitted-density "
          "conclusion with $c_H,M_0$ depending on $(s,A,L,c_\\psi,\\bar\\kappa)$ and the threshold $n_0(M)$ (section 8)." % (status("T1s:density"), len(tdist), n_surv))
blockers.append(b1)
blockers.append("**B2. `A1:lem:dep` is cited by the MOVED unit (A1 l.462) and its target disappears.** `tex/T1_moved_to_appB.tex` l.10 reads `By Lemma~\\ref{A1:lem:dep}`. The lemma is removed; "
 "its content is the dependence sentence of `A1:sec:const` in `T1_thm1.tex` (%s; that unit cites it as \"Section~\\ref{A1:sec:const}\" at %s). The moved text is verbatim, "
 "so the one reference `Lemma~\\ref{A1:lem:dep}` must become `Section~\\ref{A1:sec:const}` at assembly (a one-token edit in Appendix B). Not a gap in the mathematics." % (DEPLINES, CONSTREFS))
blockers.append("**B3. `\\input` lines of removed or replaced files.** `A0_preliminaries.tex`:42 is `\\input{appendix/A0f_proof_D}`: it must go with the file. "
 "`A_proofs.tex`:4 is `\\input{appendix/A1_thm1}`: it must input the new §A.2 units (and the moved unit in Appendix B next to `B_assumptions.tex`:88). Not a reference, "
 "but the compile breaks if they stay.")
fd_alias = "def:B-fd" in ud
blockers.append("**B4. `def:B-fd` and `prop:B-conc` are cited from outside Theorem 1's block.** The conditions (E), (C), (ND) now sit under `T1s:def-fd` (%s). `def:B-fd` is "
 "%s; it is cited by `A0e`:6, `A0g_proof_S.tex`:53 (T2's selection proof), `A0b`:98, 120, `A0d`:128, 163. Keep `def:B-fd` as an alias label on the moved definition, "
 "or T2 must be told. `prop:B-conc` (21 references: 14 inside `A0e`, 2 in `A0b`:98, `A0d`:11, `A0f`:37, `A0i`:5, 203, `A1`:68) is %s; per R6 it should be the alias of `lem:B-des`, "
 "and the lettering (a)-(g) cited from `A0e`:58-78, 136-141, 192, 207 and `A0i`:203 must be redirected to the merged lemma's items."
 % (status("T1s:def-fd"), status("def:B-fd"), status("prop:B-conc")))
blockers.append("**B5. Surviving references to `sec:B-proof-D` and `eq:B-D-constants` (11, all in §A.1 text that the plan rewrites).** `sec:B-proof-D` (9): `A0_preliminaries`:28, `A0a`:13, 87, "
 "`A0b`:70, 95 (twice), 122, 128, `A0d`:13. `eq:B-D-constants` (2): `A0b`:70, 127. Targets: `app:thm1` (%s) and `A1:eq:consts` (%s). These lines are in the roadmap, the restated "
 "setting, the notation tables and the 'results used' paragraph of A0d; each must be rewritten by whoever owns the file (A0_prel, A0a l.1-88, A0b: T1 joint; A0d: T1). "
 "If a file is left as it is, the label is undefined." % (status("app:thm1"), status("A1:eq:consts")))
blockers.append("**B6. `eq:th-dens`, `eq:th-truth`, `eq:th-pseudo` (F3's row: 'point to Section 2').** A0a l.1-88 becomes a pointer to Section 2 (plan §4), so `eq:th-dens` (A0a:45) and "
 "`eq:th-truth` (A0a:21) disappear unless kept. Referenced from `A0a`:180, `A0b`:28-29, 50-51, 88-89, `A0c`:135, 159, 203, `A0h`:93, `A0i`:796. Targets in Section 2: "
 "`eq:dens` (`sections/02_model_method.tex`:168), `eq:truth` (:24), `eq:pseudo` (:185). `eq:th-pseudo` (A0a:169) lies in l.161-245, whose fate is D4; it stays while D4 = 'branch stays'.")
blockers.append("**B7 (watch, no label lost). Two prose pointers into the moved core.** `A0i_cited_proofs.tex`:12-15 (the intro of the auxiliary-lemma paragraph) says Lemmas "
 "`lem:B-aux-core` and `lem:B-aux-transfer` are \"stated inside the proofs they serve ... in that of Proposition `prop:B-contract`\", and `A0i`:1004 (T2's selection proof) says "
 "\"formed here with $P_S$, not with $\\mathsf M_S$ as in the proof of Lemma `lem:B-aux-core`\". Both remain true only if the core's proof keeps $\\mathsf M_S$ and the two lemmas stay "
 "inside the proof of the contraction bound; after the move they sit in §A.2 (`T1_core.tex`, `T1_contraction.tex`). The intro sentence must be rewritten with A0i.")
blockers.append("**B8 (new find, not in F3 or Astra). Prose pointers to the null-response fact without `\\ref`.** `A0e_design.tex`:86 (inside the text of the merged `lem:B-des`), "
 "`A4_cor2g_part2.tex`:533 and `A5_cor3.tex`:529-530 state that the response is non-constant almost surely under A1 / A9$'$; the paper proof of that fact is `lem:B-D-exc`(b), "
 "which is removed. The anchor is `T1s:null` (%s); section 4(e)." % status("T1s:null"))
