# Wave 2 rules for every writer of the shortened Corollary 2G (binding)

Orchestrator: C2G lead Fable. Deadline: owner wants CP-B by 06:00 CST on 2026-12-09. Read this file in full first.

## 1. Owner rule
The shortened proof is the SAME mathematical proof: same assumptions, statements, constants and rates; same
route, skeleton, key ideas, events, model classes, union bounds and lemma roles. You shorten only by cutting
tangents, removing duplicated steps, inlining single-use items, compressing bookkeeping and tighter writing.
You do NOT invent a new argument, change a good event, a decomposition, a union-bound order or an estimate.
If you think a step is wrong or cannot be kept, STOP on that step, keep the old text for it, and report it in
your notes file; do not repair it with new mathematics.

## 2. Sources
- Old proof (frozen, never edit): `Manuscript/jrssb_draft/appendix/A4_cor2g_part1.tex` (P1),
  `A4_cor2g_part2.tex` (P2). Statement: `Manuscript/jrssb_draft/sections/04_main_results.tex` 234-329.
- Plan: `Theory_work/Dept/short/c2g/CP_A.md` (§3 tangent list, §4 step table K0-K35, §5 audit, §6 closures and
  gaps). Wave-1 reports in `Theory_work/Dept/short/c2g/w1/`: `A_linecheck_part1.md` (line check of Part I with the
  closure texts in its §1.3 and the gap list in its §7), `B_audit_s0_s2.md`, `C_audit_s3.md`, `D_audit_part2.md`,
  `N1_part1_internal.md`, `N2_part2_math.md`, `E_ledger.md`.

## 3. Decisions already taken for tonight (do exactly this)
1. **Labels and names are kept.** Every label of the old files keeps its name (`A4:lemB`, `A4:lemE3`, `A4:lemSC`,
   `A4:lemPR`, `A4:lem2.1`, `A4:lem2.2`, `A4:propXw`, `A4:lem3.1`, `A4:lem3.2`, `A4:lem3.3`, `A4:lem3.5`, `A4:eqP0`,
   `A4:eq0.1`, `A4:eq0.2`, `A4:eq2.1`, `A4:eq3.1`, the `\AfourLab` items D1..D11, WF, DG, E, C, Dev, N1p, S, E0,
   E1p, N2p, N3p, E2p, E3p, E4p, E5p, G4p, Flam, S1..S6, U2, U3, section labels `A4:s0` ... `A4:s3.5`, and all
   `A4:` labels of P2). Item letters stay too: Lemma B (a),(b),(c); Lemma SC (a),(b),(c); Lemma 3.3 (a),(b),(c).
   Units are written in parallel and cross-reference each other through these names. Removed: `A4:cor3.4`,
   `A4:remSC`, (U1) (cite (D11) instead), `A4:lemHyp`.
2. **Notation is kept**, with only these changes: the vector $c\in\R^T$ in (F$_\lambda$) becomes $a$; in Part II
   the exponents $\gamma,\eta$ become $\chi,\chi'$ (as in the statement) and the Gaussian law $\gamma_{n\times m}$
   becomes $\mathsf N_{n\times m}$; the proofs of the remarks follow the numbering of the paper's remarks
   (`appendix/B2_result_remarks.tex` 126-200), not "Remark 1-5".
3. **Every named constant keeps its value and formula verbatim**: §2.1 and §3.1 of P1 in full, $c_H$, $M_0$,
   $C_\star$, $M_{0\star}$, $C_5$, $C_N$, $C_d$, $C_P$, $C_x$, $\Lambda$, $C_Q$, $\bar b$, $C_\beta'$, $C_v$, $C_X$,
   $C_j$, $\Gamma$, $\rho_w$, $C_R$, $C_A$, $C_*$, $c_0^\varkappa$, $C_{\rm sel}$, $j_*$, $C_{\mathfrak q}$,
   $K_{s_0,j_1}$, $K_\varepsilon$; in P2: $C_p$, $c_g$, $c_t$, $C_t$, $C_{\mathcal W}$, $c_{\mathcal W}$, $C_K$,
   $c_K$, $n_K$, $M_3$, $I_{\rm FJ}$, $C_p^{\rm FJ}$, $c_t^{\rm FJ}$, 1138. Also every displayed numeric factor
   (640, 51, 29, 44, 9, 12, 5, 10, 3, ...). Intermediate sequences and threshold lists are kept as they are,
   EXCEPT the changes listed in items 4-6.
4. **$\delta_n$ (gap fix):** $\delta_n:=51L^2\sqrt{\{q\log(9n^A)+(\log n)^2+3\}/n}$ (so $\delta_n(q,t)\le\delta_n$ for
   every $2\le p\le n^A$ and $1\le t\le(\log n)^2$). Nothing else in the thresholds changes for this.
5. **Overlap of the good events ("tier 1" only):** in Lemma 2.2, the first clause of (E3$'$),
   $Q_S\ge N(1-\varepsilon_2)$, is listed among the items valid for $1\le t\le(\log n)^2$. In §3,
   $\tilde\delta_n$ is DEFINED as $\varepsilon_2$ at $t=\log n$ (same formula), and (S2) clauses 1-2 and (S3)
   clause 1 are obtained by citing (E1$'$), (N2$'$), (E3$'$) at $t=\log n$. Everything else in Lemma 3.1 stays
   ((S2) clause 3, (S3) clause 2, (S4) with $\Delta^{\rm s}_n,\omega^{\rm s}_n$, (S5), (S6)). NOT tonight: the
   merge of §2.4 with §3.3, and replacing $\omega^{\rm s}_n$ by $\omega_n$.
6. **Redundant threshold conditions dropped:** in $n_{\rm II}$: "$n\ge5$", "$\log n\ge2$" (both follow from
   $n\ge n_{\rm I}\ge e^8$). Keep "$(Aj_*+j_*+2s+2)\log n\le(\log n)^2$" and NAME it where it is used (radius of
   (G4$'$)).
7. **Marker closures:** write the closures of `w1/A_linecheck_part1.md` §1.3 (a)-(f) as given there: (D1) by
   eigenvalues (two lines, in-house); $\sum_Sw(|S|)=1$ by the integral (one line); (D5) as one item with the
   two halves under separate hypotheses, and (D10) kept under its name as the stated consequence; chi-square
   bound by Markov (one line); Gamma tails in-house (upper tail by the Chernoff arithmetic of the proof of
   Lemma SC(b) at $d=2\nu$, lower tail one line); `lem:B-des` "(iv)", and no "reconcile" remark.
8. **(D8) and (D9) move** to their single use: (D8) into §2.8, (D9) into §2.6, under the same names and labels.
   So unit `c2g_s0` does not contain them and unit `c2g_s2` does. (D1)-(D7), (D10), (D11) stay in §0.4.
9. **Lemma B** keeps its in-house proof (compressed only). **(F$_\lambda$)** is proved by the form through
   $\mathcal E_2(q)$ (the "alternative form" of P1 737-738, written out in 3-4 lines; $\mathcal E_3\subseteq
   \mathcal E_2(q)$ by Lemma E3(ii)); the longer computation P1 728-736 is dropped. No pointer to `lem:B-floor`.
10. **Explicitness fixes to include** (`w1/A_linecheck_part1.md` §7, G2-G9): the missing line for $C_X$ in §2.6;
    the two radius arithmetics (G4$'$ in Lemma 3.1; Lemma 3.3(a)); "$\varkappa\ge1$ (R2), $K\ge1$ (R1)" said once
    in §0; `lem:B-score`(h) (not (g)) for the conditional laws on the response scale, with one sentence on the
    passage from $\R^n$ to contrast coordinates in §0.2; eq. (3.1) is stated in Lemma 3.1 (not inside (U2)).
11. **Part II:** Hoeffding's lemma and inequality are cited, not proved: `\citet{Hoeffding1963}`, eq. (4.16) and
    Theorem 2 (keep `A4:lemHoef` as a 3-line statement with the citation). The Gamma bounds (A4.2) keep their
    display with $e^{-1/2}$ and $8$ and are justified by `\citet[eq.~5.6.1]{DLMF}` ($1<(2\pi)^{-1/2}x^{1/2-x}e^x
    \Gamma(x)<e^{1/(12x)}$, real $x>0$) in one sentence. The Fourier steps of (FJ) stay in-house (same
    smoothing argument). Transfer proposition (ii): apply (K) to the union of the failure set and
    $\{\Psi_i>K_{\varepsilon'}r_n\}$ (see `w1/N2_part2_math.md`, Block 1). $n_K=64(k+1)^2$ may be written so.
12. **Remark unit:** (SZ) for the reference is proved from the size clause of Theorem 1 applied to $G_n$
    (`w1/D_audit_part2.md` row T-SZ); the counterexample keeps only its proof, as "Proof of
    Proposition~\ref{prop:B-R2}(b),(c)" under `\label{A4:propCounter}`.
13. **Tangents:** cut everything listed in `CP_A.md` §3 and nothing else. Keep the displayed bound
    $5e^{-t}=5n^{-4c_HM}$ in the proof of Part I(i) (the bridge uses it).

## 4. Format
- One tex file per unit in `Theory_work/Dept/short/c2g/tex/`, plain LaTeX in the style of the old files (same
  macros: `\AfourPart`, `\AfourSub`, `\AfourLab`, `\Ar`; they are in `tex/c2g_macros.tex`; do not redefine them).
  No `\todo`, no `\Aimp`, no `\AfourImp`, no provenance notes, no "it can be shown". Lines at most about 120
  characters. Outside labels (`lem:B-*`, `thm:dist`, ...) are referenced as before (they show as ?? in the local
  build; that is expected).
- Compile your unit: from the repo root, `bash Theory_work/Dept/short/c2g/tex/build.sh unit <unitname>` (one
  pdflatex pass; output in `tex/_out/`, git-ignored). It must end with "tex errors: 0".
- Also write `Theory_work/Dept/short/c2g/tex/notes/<unitname>_corr.md` with: (1) a correspondence table, one
  row per step: old lines (P1/P2) ↔ new lines, kind (T tangent, D duplicate, I inline, B bookkeeping, W writing,
  C citation, X explicitness fix), and what changed; (2) a list of every named constant and numeric factor in
  your unit with "identical to old line N"; (3) lemmas removed, merged or inlined, and where each is used;
  (4) anything you were unsure about; (5) old and new line counts.
- Touch only your unit file and your notes file. No git commit, push, stash or branch switch (the orchestrator
  commits). Effort HIGH at most; never xhigh, max or ultrathink. No subagents. No NOTS, nothing heavy on Owls.
- Final message to the orchestrator: old → new line count, pages of the unit build, and the open points (if any).
