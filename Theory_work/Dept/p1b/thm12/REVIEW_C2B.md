# Integrated commit 2b gating review

**PASS-WITH-FIXES.** The paper proof, constant dependencies and statement locks pass. The integrated PDF clips the final $C_w$ in the definition of $n_{0\star}$. Split the displays below and correct two descriptions in the handoff.

Reviewed manuscript commit `faa5fbc04` against its parent `0d81dcd01`. At review start HEAD was the subsequent STATE-only commit `de90533f7`, with the identical manuscript tree. I independently ran `lock_check.py --rev faa5fbc04` and `build_check.sh <private-directory> faa5fbc04`. The lock passed all 26 protected labels. The 184-page build had zero TeX errors, undefined references or citations, multiply defined labels, and BibTeX warnings. The log separately reported overfull boxes and duplicate PDF destinations. The duplicate identifiers concern equations A.32, A.52 and A.56, outside the R1 displays.

## Findings and exact replacements

1. **Required for publication — A1_thm1.tex:83–95, 204–207.** The three displays exceed the text width by 14.86, 69.43 and 91.45 TeX points, respectively. On page 64 the last onset inequality ends within three PDF points of the page edge. On page 66 the extracted line ends at “at this”, losing the parameter that determines $n_X$. Make the following three line-break edits. The widest proposed row measures 353.17 TeX points or less within a 469.76-point text width.

   At line 86 replace the final `\qquad` with `\\`, retaining the comma. Replace lines 93–94 with

   ~~~tex
   \begin{gathered}
     (C_w+\bar s)\sqrt n\le\frac n2-1,\qquad 2C'_w\,n^{-1/4}\log n\le4,\qquad C_m\log n\le\sqrt n,\\
     2\Big(\frac{2\sqrt n}{n-1}\Big)^{1/2}+\frac{(3A+5)\bar s\log n+10\sqrt n}{n-1}\le\frac12 .
   \end{gathered}
   ~~~

   With this final period, change “it is finite” on line 96 to “The integer $n_X$ is finite”. Replace lines 205–206 inside the existing display with

   ~~~tex
   \begin{gathered}
     c_\star:=\tfrac12,\qquad C_\star:=\big(C_X^2+C_X/2+1\big)^{1/2},\qquad C'_\star:=33,\\
     M_{0\star}:=M_X,\qquad C_w:=C_qC_\star^2+1,\qquad n_{0\star}:=n_X\ \text{ at this }C_w .
   \end{gathered}
   ~~~

2. **Minor, handoff — W_C2B.md:37–38.** The table equates a set in response space with an event in noise space, then gives the prior-tail inequality without its $q<p$ condition. The manuscript states both correctly. In the right cell of line 37 replace $\mathcal G=\mathcal H_{2t}(\bar d)$ with $\{y_c\in\mathcal G\}=\mathcal H_{2t}(\bar d)$. In the right cell of line 38 replace “by prior mass $2^{-q}\le e^{-8t}$” with “has zero mass for $q\ge p$ and prior weight at most $2^{-q}\le e^{-8t}$ for $q<p$”.

3. **Minor, Lean handoff status — W_C2B.md:77, 95.** The sibling interfaces describe future work. At the reviewed commit `ThmD/Proof.lean:61` still invokes `dist1_good`. Replace “R1 adds **sibling lemmas** beside them and `ThmD/Proof.lean` calls the siblings” with “The Lean implementation will add **sibling lemmas** beside them and switch `ThmD/Proof.lean` to the new entry point”. Replace “What Theorem 1 no longer calls” with “Calls the new proof is intended to bypass”.

## Verification

- **All five draft findings landed.** The corrected anchors preserve the complete threshold definition, (D4) and the distance argument. The constants, lemma and full fixed-design proof match the revised draft. The retained definition differs from its parent only by the shorter introduction to the cutoff. The cutoff display and the full ridge lemma and proof are intact. The design lemma and the three Cor 2G ridge citations still have their definitions. A0b_notation.tex:89 now identifies the cutoff's consumer. The sibling quantifier order, all three CSTAR wording changes and the case (a) label are present. I checked all four replacement boundaries and the source outside comments for stray draft instructions. Step 0 reads continuously.
- **Fixed design.** The integrated frame supplies the contrast coordinates, $Q_{S,\theta,v}$, $K_{b_-,S}$, and the evidence factor. A1 invokes (N1)–(N2) at $2t$ in A0r:noise, giving the requisite scale bounds on the closed response set. A0r:test(b) accepts its data-independent Borel draw set. The large-model prior weight and the variance, size and mean bounds give $5e^{-8t}$ before the evidence factor. The floor is used on $S$ for the $k$-dimensional volume estimate. The residual on $S\cup S_0$ requires only the rank upper bound. The empty truth, empty model, capped window and binding $K$ are covered. With $\mathsf D_n\le e^{4t}$, Markov gives the stated $2e^{-t/2}$ bound uniformly up to $t=\sqrt n$.
- **Theorem and HQ invariants.** Steps 0–3 verify the level and window, reduce to unit noise, establish (E) and (F), and integrate over the retained designs. In Step 4 the support fits $q_n(M)$ directly if $q_n(M)=p$ and through $2s+j_t\le C_qM$ otherwise. The Hellinger and size bounds feed the original Step 5 union bound and Corollary 2(i). The box gives $c_H=1/(4C_\star^2)$ and $C_1=33/C_\star^2$. Thus $C_1=132c_H$, $C_1\le33$, $C_1M\ge528$ and $c_HM\ge4$. The clean $C_X,C_\star,C_1$ depend only on $A$. The four $n_X$ inequalities involve neither $t$ nor $M$. The only level-dependent onsets remain $n_M$ and $n_{C_qM+1}$. The proof introduces no numerical witness in the frozen statements or remarks.
- **Lean witnesses and locks.** At the theorem parameters take $P.M=2\bar\kappa$ and $P.M'=P.M/g_0$, so $P.B=\bar\rho$. From the frozen definitions, $P.C\ge128[34(A+1)+2]>210A+426\ge C_X^\circ$. Also $P.C5=2C_{X,8}^{\rm old}$, and $P.M0\ge(16+\log P.C5)/2\ge8.69+1.31s+0.75P.B>\tfrac12\log C_{X,8}^{\rm new}$ by the absorption bound. Its other two required lower bounds are in its definition. The old witnesses are therefore admissible, with $n_0$ re-derived at the chosen $C_w$. The proposed siblings preserve the types of `lemmaX` and `dist1_good` and choose the witnesses before $C_w$. The entire Lean tree matches the lock base byte for byte, including the Theorem 1 statements. Formal verification of the sibling proofs remains pending.

## Applied (lead theorist, 2026-12-09)

| # | Finding | What was done |
|---|---|---|
| 1 | Three overfull displays in `A1_thm1.tex` (14.9, 69.4, 91.5 pt); p.66 clips the final $C_w$ | The three line breaks are applied exactly as proposed: `\` after $M_X$ in `eq:B-aux-CX`; `gathered` with two rows in `eq:B-aux-nX`, final period, and "The integer $n_X$ is finite"; `gathered` with two rows in the display of `A1:sec:const` ($n_{0\star}:=n_X$ at this $C_w$ now on the second row, inside the text width) |
| 2 | `W_C2B.md` step map: set vs event; $q<p$ condition | Both cells replaced with the proposed wording |
| 3 | `W_C2B.md` Lean note describes future work | Both sentences replaced with the proposed wording |
| + | Manager's request | `A0_preliminaries.tex`: the overview sentence on §A.1.6 now names Theorems 1 and 2 (the `\Needspace` of commit 2a-fix is untouched) |

Gates after the fixes (working tree on 078b312f): `lock_check.py` PASS; `build_check.sh` 0 errors, 0 undefined, 0
multiply defined. Overfull boxes in the build log: 6 → 3; **none left in `A1_thm1.tex`**; the remaining three are the
old ones in `A3_thm3.tex` (138–141), `A4_cor2g_part2.tex` (480–485) and `A7_thm5.tex` (767–774). Page count 184 → 185:
§A.2 still runs pp 63–70 and §A.3, §A.4 start on the same pages; the three added display rows tip one page break inside
§A.4 (§A.5 starts on p.95 instead of p.94, and everything after it is one page later). No mathematical text changed.
