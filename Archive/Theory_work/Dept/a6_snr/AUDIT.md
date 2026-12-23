# Dependency audit of A6 — Lead-K consolidation (2026-12-01)

Scope: every use of $\bar b$ / A6 in the accepted proofs and shared lemmas, at baseline `8639d450`. Two independent
passes: Lead-K (grep and reading of `wave2/{D,S,M}/PROOF.md`, `wave2/shared/*`, `Wave3/W3-DIST/{STATEMENT.md, lemmas/X.md,
lemmas/DIST12.md, work/E_bridges/B1.md}`) and the Astra adviser (`AUDIT_ASTRA.md`: 67 grouped uses, with file and line;
constant ledger Q6; event bookkeeping Q7; scope of scalar B1(a) Q8). The two passes agree. This file records the verdict,
the classification, and what the Lead did with each of Astra's points.

## Verdict

**No use of the old A6 resists replacement.** No consumer on the density route uses a per-coordinate bound
$b_j\le\bar b$. The only direct per-coordinate uses are **producers** of the two design inequalities (E) and (C), and
these are replaced (density route) or re-derived from the new A6 and A7′(a) (selection route).

## Classes

| Class | Count (Astra) | What it is | Treatment |
|---|---|---|---|
| (a) | 31 | uses of the energy interface (E; $M$), the coefficient-cost interface (C; $M'$), $B=M+M'$, and constants built from them (Lemma X, DIST-1, T01/T02, T03, L-SIZE, L-RAND, L-T03♯, Appendix B.10–B.12) | unchanged; only the values $M_E$, $M_C$ change |
| (a′) | 9 | selection-route uses that sit under the strong floor A7′(a): L-FLOOR Step 2 (ii) ($\sum_{S_0}b_j\le s\bar b$), Thm S constants, Cor M1(ii), B3, the expectation proof (`W3-POST2/lemmas/C_expectation.md`: $\|\theta^*\|^2\le1.5M/\varphi_0^2$, derived from (E) and (F$_0$)) | unchanged with $\bar b:=\sqrt{\bar\kappa}/\varphi$ (BRIDGE Lemma BS) |
| (b) | 8 | direct uses of the old cap: the producer B1(c) = old L-DES(iv) and its Appendix B transcription (Prop. B.9(b)); the plan rows that quote it; the crosswalk "paper A6 = [DIST] (A5)" and the cross-check §6.4 in `D/PROOF.md`; the reader theorem [DIST] Thm A and the historical `ASSEMBLY.md` (including its separate branch without the weak floor) | producer replaced by BRIDGE Lemma BR = L-DES(iv)′; crosswalk and §6.4 reworded (the reader theorem covers only the bounded-effects sub-class); historical sources left as they are and not cited for the new A6 |
| (n) | 19 | definitions, lower bounds on effects, independent facts, historical mentions | none |

## Answers to the questions of the brief

1. **Density route.** Lemma X and DIST-1 take (E; $M$) and (C; $M'$) abstractly and use (C) only through
   $\rho'=(\|\mu\|^2+\|\theta^*\|^2)/n\le B$ (`X.md:23, 78, 195`; [DIST]:55–58). The slab is $N(0,nv(G_S+I)^{-1})$, so the
   cost of the true coefficient in the denominator bound is exactly $\rho'$, and a bound $\|\theta^*\|^2\le nM'$ of
   order $n$ is what the interface asks for. The old B1(c) gave $\|\theta^*\|^2\le2s\bar b^2\sigma_*^2$, of order one;
   that extra factor $n$ was never used by a consumer on this route.
2. **Selection route.** L-FLOOR Step 2 (ii) does sum the individual effects. It holds under A7′(a), which with the
   new A6 gives $b_j\le\sqrt{\bar\kappa}/\varphi$ (Lemma BS). The fixed-design core (L-T03♯, L-RAND, W3-POST2:C) takes
   (E) and the two floors, and no (C).
3. **A7′(b), $b_{\min}$, $C_{\rm sel}$.** $C_{\rm sel}=4\sqrt{c_0(s,A)}$ depends on $(s,A)$ only; A7′(b), $J_n$,
   $n_\beta$ are defined from $\varphi$, $b_j$, $C_\beta$, $p$, $n$. None depends on A6. $M_E$ enters the selection
   proofs only through multipliers and onsets ($K_\varepsilon$, $n'_\varepsilon$, $C^\circ$, $n''$).
4. **Cor M1.** The candidate A6 is in candidate units and stays a hypothesis of the corollary. Under the new A6 it is
   **inherited** from the full-model A1 and A6 with the same $\bar\kappa$ (the old one was not). This corrects the
   parenthetical in the Cor M1 statement — a **consequential LOCK change**, flagged to the Manager.
5. **Thm M** assumes A8 only; no A6.

## What the Lead did with Astra's points

| Astra's point | Decision |
|---|---|
| The weak floor actually proved is $c_\psi/4$, so $M_C=8\bar\kappa/c_\psi$ is available | KEEP $M_C=M_E/g_0=16\bar\kappa/c_\psi$ with the interface floor $g_0=c_\psi/8$ that the paper and (ND) already use; the sharper value is noted in BRIDGE §2.3 (6). One floor constant in the text is simpler than two. |
| Qualify (iv)′ by $s_0\le q'$ for a general window | DONE: hypothesis of L-DES (P$^+$) and (iv)′; it holds for every $q_n(M)$, $M\ge1$, $n\ge3$ (BRIDGE §2.3 (1)). |
| Do not put the enlarged event into the original $4p$ intermediate bound | DONE: `D/PROOF.md` Step 4 writes $(4p+1)e^{-c_1n/L^4}+e^{-c_2n/L^4}\le5n^Ae^{-c_2n/L^4}$; §6.3 (3) is about $\mathcal E_1$ only and keeps $4p\,e^{-c_1n/L^4}$. |
| The reader theorem [DIST] Thm A(i) assumes the old A6; §6.4 cannot assert equality of hypotheses | DONE: crosswalk row, Step 0 and §6.4 of `D/PROOF.md` reworded. |
| The floor-free branch of `ASSEMBLY.md` is not covered by the bridge | NOT CLAIMED anywhere; the paper's Thm D always has A5. Recorded here only. |
| S Step 0: scaling of A6 is about the signed linear predictor, not the $b_j$ | DONE: one clause added in `S/PROOF.md` Step 0; L-SCALE item 5. |
| Candidate inheritance of A6 | DONE: lock Cor M1 parenthetical, `M/PROOF.md` Lemma R-M1(e) with proof, T-29. |
| Align `MASTER_PROOF_PLAN.md` and `TRANSCRIPTION_CHECKLIST.md` | DONE by one dated note in the plan and three bracketed notes in the checklist (T-14, T-25, T-29); the locked plan text is otherwise untouched. |
| Appendix B: Prop. B.9(b) and its uses | In the paper fragments (`tex/`). |
