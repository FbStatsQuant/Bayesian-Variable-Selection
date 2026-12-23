# CP-A: plan for shortening Corollary 2G (Team C2G)

Signed by the C2G orchestrator (Fable 5.2), 2026-12-08 night. Branch `dept/theory-c2g-short`. Charter:
`../C2G_BRIEF.md` (owner rule §0), with HQ's refinement (same proof first; new routes only as owner options) and
overnight mode. Evidence: the seven wave-1 reports in `w1/` (cited by file name) and the orchestrator's own full
reading (`PATH_GRAPH.md`). Lengths are tex lines of `A4_cor2g_part1.tex` (P1) and `A4_cor2g_part2.tex` (P2) and
pages of `main.pdf`. Targets are estimates from block counts (about ±10%), not from a written draft. Nothing has
been rewritten.

## 0. Summary

| | Now | Same-proof target | Change |
|---|---|---|---|
| §A.5, everything | 1,692 lines, 30.2 pp (pp 147-177) | about 1,155 lines, about 20.7 pp | about −31% |
| Corollary proper (Parts I and II as stated) | 1,373 lines, 24.0 pp | about 1,015 lines, about 17.8 pp | about −26% |
| of which Part I (§0-§3) | 951 lines, 17.0 pp | about 720 (690-750), about 12.9 pp | −24% |
| of which Part II, on the path (P2 6-427) | 422 lines, 7.0 pp | about 295 (270-305), about 4.9 pp | −30% |
| Proofs of remark claims and the R2 counterexample (P2 429-731) | 303 lines, 6.2 pp | about 140 lines, about 2.9 pp | −54% |
| Open TODO markers | 27 (11 in P1, 16 in P2) | 0 | |

1. **No mathematical error was found.** A second Fable recomputed all 961 lines of Part I, and a Neon and an Opus
   checked Part II independently. Probabilities ($9e^{-t}$, $12/n$), every numeric step, the chain to $C_\star$ and
   the 17 conditions of $n_{\rm II}$ close.
2. **The weak spots of the 12-06 signature are settled** (§6): (D1)-(D11) line-checked; both good events and both
   threshold lists traced condition by condition; $C_*(5,2,26)=184+3\log27=193.8875$ reproduced.
3. **Three small gaps were found; each has a fix inside the route** (§6.3): the thresholds depend on the sequence
   $p_n$ through $\delta_n$; one missing line for $C_X$; the failure set in the transfer proposition.
4. **Part I is tight mathematics.** Only about 10% of it is tangent. The rest of the saving comes from two
   internal duplicates (§2 against §3), single-use items, and writing.
5. **The largest cuts are outside the corollary proper:** the counterexample restates Appendix B (−48), and the
   size lemma behind the bridge remark re-proves Theorem 1's size clause through a lemma that was never ported
   (−44).
6. **The same-proof floor for Parts I and II is about 18 pp.** That is still long. The only large lever left is a
   route change that touches Theorems 1 and 2 (§9, P2-A). No scouting has started.

## 1. Baseline (`w1/E_ledger.md`)

| Block | Lines | Pages |
|---|---|---|
| Intro and §0 (conventions, reduction, (D1)-(D11)) | 162 | 3.0 |
| §1 four tools (Lemmas B, E3, SC, PR) | 219 | 3.6 |
| §2 Part I(i) | 241 | 4.6 |
| §3 Part I(ii) | 329 | 5.8 |
| Part II: transfer lemma | 108 | 1.7 |
| Part II: family proposition, Steps 1-5, (FG-0), (FG-H), (FJ) | 315 | 5.3 |
| $t_3$ paragraph, the two failures (L1), (L2) | 52 | 1.3 |
| Proofs of Remarks 1-5 (bridge, (SZ)) | 138 | 2.7 |
| Counterexample to dropping R2 | 113 | 2.1 |
| **Total** | **1,692** (with file headers) | **30.2** |

The signed working proof `b1/COR2G.md` (1,828 lines) has the same sections; it is not edited.

## 2. The critical path

Full graph: `PATH_GRAPH.md` §2-§3. In words:

- **Part I(i).** Reduction to unit variance → contrast coordinates and $\ell(S)$ → design event (Lemma E3, then
  `lem:B-des`) → score sums (Lemma SC) and sample projections (Lemma PR) → good event $\mathcal E_t$ (Lemmas 2.1,
  2.2) → three model classes: sizes above $d_t$ (fractional moment, §2.4), far models (§2.5), good models (§2.6) →
  Proposition 2.7 → Hellinger bound through the window inequality (§2.8).
- **Part I(ii).** Same tools → good event $\mathcal G_n=\mathcal E_{\log n}\cap$(G4$'$) with the floor (F$_\lambda$)
  (Lemma 3.1) → supersets at the power $\lambda_n$ (Lemmas 3.2, 3.3) → underfitting models (U2), (U3) → assembling
  (Lemma 3.5) → §3.5.
- **Part II.** Reference experiment and inequality (K) → Lemmas Ref and Meas → transfer proposition (Theorems 1
  and 2 applied to the reference) → family proposition: (FG) ⇒ (K) by Steps 1-5; (FG-0), (FG-H) ⊂ (FG); (FJ) ⇒ (K)
  by the Fourier bound.

Every event, model class, lemma role, union bound and named constant on this path is kept.

## 3. On the path and off it

| Tier | What | Lines now | Fate |
|---|---|---|---|
| ON-PATH | needed for Parts I, II as stated in `04_main_results.tex` 257-319 | about 1,275 | kept, compressed |
| OFF-PATH inside Parts I, II | commentary, provenance, cross-checks, unused items | about 98 | cut |
| REMARK-PATH | proves a claim of the signed "Limits of Part II" / Remarks, or of `B2_result_remarks.tex` 126-200, `B_assumptions.tex`, `03_assumptions.tex` | about 224 | kept as one separate unit, compressed |
| OFF-PATH in P2 429-731 | second derivation, "registered form", "reading", an unclaimed example | about 47 | cut |
| DUPLICATE of Appendix B | the counterexample's law, hypotheses lemma and statement = `prop:B-R2` (`B_assumptions.tex` 475-514) | 36 | cut; the proof stays |

**Tangents cut inside Parts I and II** (each checked to have no use anywhere in `Manuscript/jrssb_draft/`):

| Where | Lines | What |
|---|---|---|
| P1 882-892 | 11 | "Variant (a cross-check, not used by the proof)" |
| P1 824-827 | 4 | Lemma `A4:cor3.4`: cited by nothing (§3.5 uses Lemma 3.3 directly) |
| P1 353-360 | 6 | Remark SC items (3)-(5); items (1), (2) are used and go inline |
| P1 21-25, 390, 414-415, 532, 540-541, 606, 619-620, 737-738, 820-822, 878-880, 919-922 | about 30 | "where the assumptions enter", "where the rate comes from", "where $C_{\rm sel}$ enters", alternative form, the $\varkappa=1$ example, motivation |
| P1 135 | 1 | third claim of (D7): never used |
| P1 394-396, 635-637, 835, 868 | 6 | provenance sentences with markers (every step they name is written out) |
| P2 111, 116, 128, 225, 285, 294, 302, 307-308, 348-349, 378, 394, 400, 415, 423 | about 22 | "This uses ..." annotations; "the size tail is inherited" (misleading: Part II claims no size clause) |

## 4. The same-proof plan, step by step (seed of the old ↔ new correspondence table)

Kinds: T tangent, D duplicate, I inline, B bookkeeping, W writing, C exact citation, X explicitness fix.

| # | Step | Now (lines) | New form (target lines) | Kind |
|---|---|---|---|---|
| K0 | Intro, inputs, symbols | P1 11-48 (38) | 12; $\varkappa\ge1$, $K\ge1$ said once; letter clashes renamed, Part II declares its own letters | T, W, X |
| K1 | Reduction to unit variance, (P0) | P1 50-68 (19) | 13 | W |
| K2 | Contrast coordinates, $\ell(S)$, (0.1), (0.2), capped posterior | P1 70-103 (34) | 24; one sentence on the passage from $\R^n$ to contrast coordinates; cite `lem:B-score`(h) | W, X |
| K3 | Window $q$ | P1 105-109 (5) | 4 | W |
| K4 | (D1)-(D11) | P1 111-171 (61) | about 44: five markers closed (§6.1); (D5) and (D10) one item; (D8), (D9) move to their single use; (D7) third claim cut | D, I, X |
| K5 | Lemma B, nets | P1 175-208 (34) | about 22: (b), (c) from `lem:B-aux-subg`(iv), (i) with 640 kept (if T1 keeps (iv); else as now); (a) inline in SC(a) | D, I |
| K6 | Whitened blocks, Lemma E3, what the design event gives | P1 210-279 (70) | about 56: (WF), (DG), (E), (C) stated in E3(ii) | W, X |
| K7 | Lemma SC (a), (b), (c) | P1 281-360 (80) | about 63: statement in the order of proof; Remark SC (1), (2) inline | T, W |
| K8 | Lemma PR | P1 362-390 (29) | 25 | W |
| K9 | §2.1 constants | P1 399-415 (17) | 15; every value verbatim | T |
| K10 | Level $t$, sequences, $n_{\rm I}$ (a)-(f) | P1 417-453 (37) | about 28: conditions as a table "condition → used at"; $\delta_n$ with $\log(9n^A)$ | B, X |
| K11 | Good event $\mathcal E_t$, Lemmas 2.1, 2.2 | P1 455-519 (65) | about 56: one lemma at level $t$, with (E3$'$) valid for $1\le t\le(\log n)^2$ | W, D |
| K12 | §2.4 sizes above $d_t$, Steps 1-5 | P1 521-564 (44) | about 38 (about 30 with merge M1, §5) | W, D |
| K13-K16 | §2.5 far, §2.6 good, Proposition 2.7, §2.8 Hellinger and proof of I(i) | P1 566-631 (63) | about 66: takes (D8), (D9); the missing line for $C_X$ written | I, X |
| K17 | §3.1 constants, sequences, $n_{\rm II}$ | P1 641-689 (49) | about 36: table "condition → used at"; three redundant conditions dropped; the 193.9 line | B, X |
| K18 | Good event $\mathcal G_n$, Lemma 3.1, (F$_\lambda$), (S1)-(S6) | P1 691-766 (76) | about 48: (S1)-(S3) cite the level-$t$ lemma at $t=\log n$; (3.1) moved here; radius arithmetic written | D, X |
| K19 | Supersets, Lemmas 3.2, 3.3 | P1 768-827 (60) | about 46 | T, I |
| K20 | Underfitting (U1)-(U3), Lemma 3.5 | P1 829-922 (94) | about 62: (U1) is (D11); (U2) and (U3) one item | T, D, I |
| K21 | §3.5 proof of I(ii) | P1 924-960 (37) | about 30 | W |
| K22 | Reference, $H_n$, (K), Lemma Ref | P2 6-34 (27) | 20; $\chi,\chi'$ as in the statement | W |
| K23 | Lemma Meas | P2 36-79 (44) | about 18: the posterior on retained columns is Section 2's definition | D, W |
| K24 | Transfer proposition | P2 81-111 (31) | about 24: (K) applied to the union with the failure set | W, X |
| K25 | (FG), family proposition | P2 114-139 (26) | 21 | W |
| K26-K30 | Steps 1-5 (kernel, densities, tails, optimising $R$) | P2 141-322 (182) | about 130: Hoeffding and the Gamma bounds cited (§7); $n_K=64(k+1)^2$ | C, W |
| K31 | (FG-0), (FG-H) ⊂ (FG) | P2 325-357 (33) | 27; notation of `03_assumptions.tex` | W |
| K32 | (FJ) ⇒ (K), Fourier bound | P2 360-427 (68) | about 54 (in-house smoothing kept) | W |
| K33 | Remark unit: $t_3$, (L1), (L2) | P2 429-478 (50) | about 40 | W |
| K34 | Remark unit: full cap, bridge, (SZ), local departure, fourth-moment variant | P2 481-616 (136) | about 45: (SZ) for the reference from Theorem 1's size clause (§8, D2); numbering of the paper's remarks | D, T |
| K35 | Remark unit: proof of `prop:B-R2`(b), (c) | P2 619-731 (113) | about 56: statement lives once, in Appendix B; markers closed by `lem:B-score`(d), (D1), (D4), (D5) | D, X |

Totals: the step targets sum to about 695 for Part I; the plan quotes about 720, to leave room for the two
threshold tables and the arithmetic that §6 asks to be written out. Part II on the path about 295; remark unit
about 140.

**Deliverable at CP-B.** New tex units under `short/c2g/tex/` (frozen files not edited), compiled locally to
measure pages, and `short/c2g/COR2G_SHORT.md` with the statement verbatim, the correspondence table, the
removed/merged/inlined lemma list, the redirect list, the ledger, Astra's review with responses, and the Lean
handoff note. The proof is written once, in tex.

## 5. Audit table (savings inside the same route)

| # | Where | Item | Action | Saving | Risk | Source |
|---|---|---|---|---|---|---|
| A1 | §3 vs §2 | (S2) clauses 1-2, (S3) clause 1 are exactly (E1$'$), (N2$'$), (E3$'$) at $t=\log n$ ($\tilde\delta_n=\varepsilon_2(\log n)$); (S1) starts as (E0) | cite; nothing else changes ("tier 1") | 8 | none | A §5, C D-4-D-6, N1 §2 |
| A2 | §3 vs §2 | (S4) clause 2 is (E5$'$) with another error sequence ($j\omega^{\rm s}_n$ for $\omega_n$) | use (E5$'$); drop $\Delta^{\rm s}_n,\omega^{\rm s}_n$ ("tier 2") | 7 | low; the value of $n_{\rm II}$ changes | A §5, C A-8 |
| M1 | §2.4 Steps 1-3 vs Lemmas 3.2, 3.3(a) | one computation done twice, with two bookkeeping styles | one lemma with a general power and level (statement in N1 §1.3) | about 25-50 | medium: thresholds and seven intermediate sequences are restated; every named constant is unchanged | N1 §1, B R30, C A-21 |
| A3 | (D5), (D10) | (D10) is the upper half of (D5) with the floor on the smaller set | one item | 4 | none | A §1.2 |
| A4 | Lemma B(b), (c) | consequences of `lem:B-aux-subg`(iv), (i); 640 kept | 2-3 lines of proof | 12-16 | low; shared item must survive | B D-01, D-02 |
| A5 | (F$_\lambda$) | 9-line computation plus a 2-line alternative that reaches the same $N\varphi_0^2$ | keep one form | 2 (cut the alternative) or 10 (keep the alternative, through $\mathcal E_2(q)$) | none / low | C A-3 |
| A6 | Lemma 3.2 → (3.1) | forward reference into (U2) | (3.1) moves into Lemma 3.1 | 2 | none | A G9, C A-12 |
| A7 | (D4), (D6), (D8), (D9) | single use | stated at the point of use | 8 | none | B R09-R12 |
| A8 | Lemma SC, Lemma 3.3 | statement order differs from proof order; Remark SC | reorder; inline | 8 | none | N1 §4 |
| A9 | §2.2, §2.3, §3.1 | "$n\ge\max\{n_{\rm I},n_c\}$" and the range of $t$ stated four times; three redundant $n_{\rm II}$ conditions | one standing sentence; drop the three | 10 | none | B R23, C §4 |
| A10 | Lemma Meas | re-explains Section 2's definition of the method on retained columns | cite | 26 | low | D T-meas, N2 |
| A11 | Steps 1-5 | Householder spelled out; (A4.3) single use; three clip cases; thresholds $\max\{\cdot\}=64(k+1)^2$ | tighten | about 25 | low | D, N2 |
| A12 | Counterexample | law, `A4:lemHyp`, statement, "reading" duplicate `prop:B-R2` | keep the proof under the label `A4:propCounter` | 48 | none | D C-dup |
| A13 | Remark proofs | second derivation of (SZ), "registered form", unclaimed example and "in probability" variants, restatement "what is known" | cut | about 25 | none | D |

M1 and A2 change intermediate sequences and thresholds only. They are adopted only if HQ answers D1 (§8) with yes.
A1, A3-A13 need no ruling.

## 6. The weak spots of §2.4 of the charter, and the TODO markers

### 6.1 Closures (all inside the route; full text in `w1/A_linecheck_part1.md` §1.3)
| Marker | Closure |
|---|---|
| (D1), P1 117 | two lines by eigenvalues: $M_S=\sum m(\lambda_l)u_lu_l^\top$, $m(\lambda)=\frac n{n+1}(1-\frac1{(n+1)\lambda+1})$. The exact form must stay: the weaker form that `lem:B-score`(f) states is not enough for (3.1). If the joint-cell survivor keeps `A2:smoother`(b)-(d), cite it instead |
| (D3), P1 124 | $\sum_k\binom pkw(k)=\int_0^1p(1-q)^{p-1}dq=1$, from the integral form of $w$ in Section 2: one line |
| (D5), P1 130 | two lines from (D1); merged with (D10) |
| (D9) Gamma tails, P1 155 | upper tail: the Chernoff arithmetic already written in the proof of SC(b), at $d=2\nu$ (it never uses that $d$ is an integer); lower tail: one line |
| (D9) chi-square, P1 156 | $\E e^{\chi^2_r/4}=2^{r/2}$ and Markov: one line |
| P1 267 | nothing to reconcile: `lem:B-des`(iii) gives $c_\psi/4\ge g_0=c_\psi/8$. "(iv)$'$" is "(iv)" |
| P1 396, 637, 835, 868 | provenance only; every step named is written out and was checked. Deleted |
| P1 890 | goes with the variant |
| P2 58, 70 | Section 2's definitions with `lem:B-score`(a), (h); `lem:B-scale`(f) |
| P2 515 | a genuinely missing import (fixed-design size tail "L-SIZE-S"). Removed by D2 (§8); otherwise it must be ported (about +25 lines) |
| P2 708, 710-713 | `lem:B-score`(d) at the floor $N/2$; (D1), (D4), (D5) of Part I |
| P2 308, 538-547, 596, 730 | provenance in off-path blocks; deleted with them |

### 6.2 Made explicit and checkable
- **Good events.** One lemma at level $t$: event, probability $9e^{-t}$ with its count $1+4+\frac6{e-1}$, and each
  consequence with the hypotheses of the cited lemma shown at the point of use (radius of SC(b), (c);
  $\delta_n\le\frac18$; window sizes; union counts). Lemma 3.1 keeps only what is new: the $3/n$ of (G4$'$),
  (F$_\lambda$), (S5), (S6).
- **Thresholds.** $n_{\rm I}$ (a)-(f) and $n_{\rm II}$ each as a table "condition → where used"; the converse
  table (26 inequalities → what supplies them) is in `w1/A_linecheck_part1.md` §2.4 and goes to the Lean handoff.
- **Constants.** §2.1 and §3.1 keep every value. $C_*(5,2,26)=10+3(52+5+\log27+1)=184+3\log27=193.8875$, with
  $j_*=\lceil(2A+1)s_0/\{1-2A(\varkappa-1)\}\rceil+1=26$; one line in §3.1 and an 8-line script in the handoff
  (also gives 626, 4716 and 240.4 at $\varkappa=1.24$, matching the remarks).

### 6.3 Gaps found, with their fixes (no statement, named constant or rate changes)
1. **Thresholds depend on the sequence $p_n$.** $\delta_n$ contains $\log(9p)$, so $n_{\rm I}$, $n_{\rm II}$ are not
   functions of the constants and $c_w$ alone, as the statement says. Fix: $\log(9n^A)$ in $\delta_n$.
2. **Transfer proposition (ii).** The loss is set to 1 on data sets with no defined posterior, so those drop out
   of the event when $K_{\varepsilon'}r_n\ge1$. Fix: apply (K) to the union with the failure set (a function of
   $H_n$).
3. **$C_X$.** The line that gives $\lVert\hat\mu-\mu\rVert^2\le C_Xt$ is missing at P1 592. One line.
4. Explicitness only: two radius arithmetics (P1 718, 809); $\varkappa\ge1$, $K\ge1$ used silently;
   `lem:B-score`(h) cited as (g); the proof's "Remark 1-5" follow `COR2G.md`, not the paper's remarks 1-6; the
   statement's $\chi,\chi'$ are $\gamma,\eta$ in the proof.

## 7. Exact citations proposed (charter §0.3)

| Step | Citation | Status | Lines |
|---|---|---|---|
| Hoeffding's lemma and inequality (`A4:lemHoef`) | Hoeffding (1963), eq. (4.16) and Theorem 2; already in `refs.bib` | exact; adopt | −12 to −16 |
| Gamma-function bounds (A4.2) | DLMF 5.6.1 (Abramowitz-Stegun 6.1.38): $1<(2\pi)^{-1/2}x^{1/2-x}e^x\Gamma(x)<e^{1/(12x)}$, real $x>0$ | exact as a weakening; (A4.2) keeps $e^{-1/2}$ and $8$, so $C_p$, $c_g$ do not move. Robbins (1955) is NOT exact (integers only). New bib entry | −8 |
| Chi-square tails | Laurent and Massart (2000), Lemma 1, through `lem:B-aux-chi`(a) | already cited | 0 |
| Odlyzko (1988) in (L2) | already cited | bib title flagged "to be checked" | 0 |
| Gamma tails in (D9) | Boucheron, Lugosi and Massart (2013), §2.4 | NOT adopted: the Gamma example was not read in the book; the in-house lines cost 3 | 0 |
| Net bounds | Vershynin (2018), Cor. 4.2.13, Lemma 4.4.1 | exact for two of the three facts; the third is an exercise there. Not adopted (in-house is 6 lines) | 0 |

Both adopted citations are read against the sources before CP-B (citation desk).

## 8. Decisions asked of HQ and requests through the manager

- **D1 (rule check: thresholds).** Frozen in this plan: assumptions, statements, rates, and every constant the
  statement, a remark or another result names: $c_H$, $M_0$ (so the whole chain of §2.1 to $C_\star$,
  $M_{0\star}$, $C_5$), $C_{\rm sel}$, $c_0^\varkappa$, $C_*$, $j_*$, $C_{\mathfrak q}$, $r_{n,\varkappa}$,
  $\chi=c_t/(5+c_t)$. Thresholds ($n_{\rm I}$, $n_{\rm II}$, $n_0(M)$) are existential in the statement, and the
  vanishing sequences feed only them. **May these be restated?** Gap 6.3(1) needs it in any case (one symbol in
  $\delta_n$). Items A2 and M1 need it. Recommendation: yes. Default without an answer: 6.3(1) only; A2 and M1
  dropped (Part I about 760 instead of about 720).
- **D2 (rule check: (SZ) from Theorem 1).** The size lemma `A4:lemSZ` (remark unit) proves, for the Gaussian
  reference, a bound that Theorem 1's size clause now contains (the clause was added after this proof was
  written), and it rests on a fixed-design lemma that is not in the appendix. Four lines from Theorem 1 and Lemma
  Ref replace 37, close 7 markers, and change only the constant $C_{\rm sz}$, which no statement names.
  Recommendation: yes, as removal of a duplicate against Theorem 1. If no: port the missing lemma (+25).
- **D3 (placement of the remark unit).** Proofs of remark claims leave the proof of the corollary and form one
  unit, with the paper's remark numbering. Where it sits (end of §A.5, or Appendix B next to the remarks and
  `prop:B-R2`) is the Writing Dept's call. No claim loses its proof.
- **Requests to T1 / T2 (shared items; none is needed for the plan above; each is a further saving):**
  1. T1: keep `lem:B-aux-subg`(iv) (Lemma B(b) becomes 2 lines); state `lem:B-hell`(b) for an arbitrary residual
     vector (its proof already does; −4).
  2. Joint cell: the surviving smoother lemma keeps `A2:smoother`(b)-(e) verbatim, with the factor
     $\frac n{n+1}$ and the lower bound (then (D1) is a citation; without them (3.1) of Cor 2G would have to be
     re-derived). Keep `lem:B-aux-tail`(a), (b) if `A2:weights` is the survivor.
  3. T2: identity (B.1) of `A2:design` for a general window $q$ (already sent; −10).
  4. T2, the large one: **Cor 2G §3.4 is Theorem 2 Part C with the noise steps replaced** (C §2). If
     `A2:ongood`(c), (d), `A2:sagainst`(b), `A2:signal`(b) and `A2:assemble` state their inputs as explicit
     hypotheses ((F$_\lambda$) on $S'$, $N\varphi_0^2\ge1$, $\lVert y_c\rVert^2\le4n(M+1)$, $N/2\le E_n\le2N$,
     $N_S\le C\log n$, a window parameter) instead of "on $\mathcal G_n$", Cor 2G cites them: about −45 lines in
     Cor 2G for a few lines in §A.3, no constant of either result changes, and the Lean Dept can reuse the Thm 2
     lemmas for Cor 2G. It also means T2 should not inline `A2:superset` and `A2:signal`. T2's call; time-sensitive.
- **Already settled with the manager:** the `lem:B-floor` redirect breaks no step; Cor 2G will not cite the
  fixed-design lemma `lem:B-aux-core`; the generality Cor 2G needs in §A.1 was sent and relayed to T1.

## 9. Owner options (Priority 2; nothing above rests on them; nothing is carried out)

| # | Option | Saving | Risk | Touches |
|---|---|---|---|---|
| P2-A | One noise-agnostic core each for the density and the selection arguments, stated on abstract noise events; Theorems 1, 2 feed Gaussian inputs, Cor 2G feeds Lemmas SC, PR | about 110 lines in Cor 2G (about 2 pp); net about 60 in the paper | medium-high: changes the shape of T1's and T2's core lemmas; $C_X$ (hence $c_H$) of one result moves unless both constant maps are parameters | Thm 1, Thm 2, their Lean |
| P2-B | Lemma 3.2 through §2.4 Step 1 with the weak floor (one superset bound for both parts) | 10 | low-medium: $K_\varepsilon$ and $n_{\rm II}$ change | Cor 2G only |
| P2-C | Lemma SC(b) proved directly in the only form used ($2d+3x$), Markov at $\lambda\varkappa(R_0)=\frac23$ | 8 | low; a new proof of a lemma | Cor 2G only |
| P2-D | Lemma E3 from a published matrix-deviation bound | 20 | medium: the constant 51 in $\delta_n$ becomes unspecified | Cor 2G only |
| P2-E | Fourier steps of (FJ) by Plancherel, an $\R^2$ inversion theorem, Riemann-Lebesgue | 9-14 | low; each replaces a micro-argument; theorem numbers unverified | Cor 2G only |
| P2-F | Remark unit: drop the levelled bridge (−20), (L2) with Odlyzko (−22), the fourth-moment variant (−7), the $t_3$ paragraph after rewording `03_assumptions.tex` 285 (−9) | up to 58 | changes signed remark text (`COR2G.md` §A "Limits", `B2_result_remarks.tex`) | remarks |
| P2-G | Lemma E3 as the appendix's single design lemma (T2's RC-6 seen from this side) | about 150 in shared tools | high: changes the good events of Theorems 1 and 2 | §A.1, Thm 1, Thm 2 |

Dropping the counterexample is not offered: it is the only proof that the bound of R2 cannot be dropped.
**Orchestrator's view:** the floor of about 18 pp is the mathematics of two cores under a non-Gaussian residual.
Only P2-A moves it materially, and it belongs to a joint decision with T1 and T2. P2-B and P2-C are cheap and
local. No dossier has been written; one Fable can prepare dossiers for P2-A-C on HQ's word.

## 10. LATER list (savings seen in other results; not acted on)
- `A6_thm4.tex` 460-468 (`A6:lemHoeff`) re-proves Hoeffding's lemma: cite Hoeffding (1963), (4.16).
- `prop:B-conc`(a), (c) (design events) are the fixed-deviation case of Lemma E3; see P2-G.
- `B_assumptions.tex` 464-470, 511-514 and the counterexample's "reading" paragraph say the same thing twice.
- `03_assumptions.tex` 285 ("a bounded density ... is not enough") is the only user of the $t_3$ paragraph.
- T2's LATER note that Cor 2G "wants other constants in the chi-square tail" is not so: `lem:B-aux-chi`(a) would
  serve with the same $(2C_d+4)$.

## 11. Lean
*(Updated 2026-12-09: at CP-A there was no Lean for Cor 2G; Cor 2G formalisation is now active in the Lean Department on branch `lean/cor2g`, using `LEAN_HANDOFF.md`.)* The handoff note in CP-B will give: the skeleton of the shortened proof (the graph of
§2 with the new labels); the lemmas used from Theorem 1, Theorem 2 and §A.1 with their lettered items (the list
sent to the manager; 16 outside labels, 57 uses); the deterministic items (D1)-(D11) with their proofs; the
threshold tables; the constants script; and which steps are reusable from the Thm 1 and Thm 2 Lean trees (the
deterministic algebra of §2.5-§2.6 and §3.4; all of them if request 4 of §8 is granted). Part II needs
Theorems 1 and 2 as black boxes plus measure theory (kernels, densities, characteristic functions): the note will
flag it as the heavier half for Lean.

## 12. Risks and checks for CP-B
- **Constants.** A ledger of every named constant, old against new, checked by script and by a second reader.
- **Line check of the new text** against the correspondence table: second Fable (Part I), one Neon per part.
- **Astra** reviews correctness and clarity; responses recorded.
- **Markers:** zero `\todo` in the new units. Labels: every outside reference resolves; the redirect list covers
  every `A4:` label cited elsewhere (`B_assumptions.tex` 508 → `A4:propCounter`; `A4:lemB` from Part II).
- **Pages** measured from a local compile of the new units.
- **Dependence on T1/T2.** The plan cites only items on the manager's "must survive" list; each request of §8 has
  an in-house fallback.

## 13. Execution after HQ signs (waves; no agent above high)
- **Wave 2 (writing).** Orchestrator: §0, §1, integration, correspondence table. Second Fable: §2 and §3. Opus 1:
  transfer and Steps 1-5. Opus 2: (FG-0), (FG-H), (FJ) and the remark unit. Opus 3: counterexample proof, marker
  closures, labels and redirect list. Sonnet: compile, ledger, citation desk.
- **Wave 3 (verification).** Second Fable and two Neon: line check against the table. Astra: review. Fixes.
  Lean handoff note. CP-B to the manager.
