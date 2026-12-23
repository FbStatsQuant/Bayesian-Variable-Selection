# Plan Council R2: Finding Triage Table (Lead-A → Manager), 2026-11-28

Item: `Theory_work/Dept/wave1_plan/` @ d9db9d92 (v0.4). Round 2 = scoped fix-verification (owner directive).
Bars: STATEMENTS ≥ 8.5, PLAN ≥ 8.0, per seat.

## Scores
| Seat | STATEMENTS | PLAN | Open blocking | R1 → R2 |
|---|---|---|---|---|
| OPUS | **8.7** ✓ | **8.6** ✓ | 0 | 8.1/7.9 → 8.7/8.6 (19/19 FIXED) |
| NEON | **9.2** ✓ | **9.0** ✓ | 0 | 7.8/7.3 → 9.2/9.0 (all FIXED; 11(1) declined by ruling) |
| SOL | 8.3 ✗ | **8.2** ✓ | 4 (PARTLY FIXED) | 7.9/7.6 → 8.3/8.2 (9 FIXED, 5 PARTLY) |

The bar is not yet met: Sol's statements score is 8.3 < 8.5. Round 3 is needed (the last round before the Fable arbiter).

## Findings (all are remaining gaps in R1 fixes or regressions caused by them; no new issues)
| ID | Seat | Sev | Summary | Rec | Rationale / fix |
|---|---|---|---|---|---|
| SOL-3 (rest) | S | BLOCK | Cor M1 plain English still says the method "keeps stand-in candidates and drops cancelled true predictors" with no selection hypotheses | ADOPT | Correct. Describe these as properties of the **target** support $S_0^{\mathcal C}$, and say the method recovers it under the selection hypotheses of (ii). |
| SOL-4 (rest) | S | BLOCK | Thm S note 5: $n_\varepsilon$'s maximum omits the index from which A7′(b) holds (part (b)) | ADOPT | Correct; it is in §0's convention but not in the displayed max. Add $n_{\beta}$ (the start of A7′(b)) to the maximum for (b). |
| SOL-5 (rest) | S | BLOCK | L-DES promises $p_{\rm ret}\ge2$ without $p\ge2$ (p = 1 counterexample); (E)/(C) in (v) need A2/A6 | ADOPT | Add A3 ($2\le p\le n^A$) to the common hypotheses; tie (E), (C) to A2, A6, as in (iv). |
| SOL-8 (rest) | S | BLOCK | L-SIZE-S omits its setting (fixed centred, normalised design, $p\ge2$, noise G′, $\|\mu\|^2\le nM$); in 1a′ the cutoff and normalisation use $t=|T|$, not $s_0$ | ADOPT | Copy the setting from `S.md:16–29` and the $t=|T|$ substitution from W3P l.52–55. |
| SOL-9 (rest) = OPUS R-1 | S, O | NB | A8 rationale still says "With $|\mathcal C|=1$ the coded posterior is undefined" | ADOPT | Use the proof-domain wording of §0. |
| OPUS R-2 = SOL regression = NEON note 1 | O, S, N | NB | The Cor S1 supplement remark "except $s_0=A=1$" is imprecise: $A$ is real ($1<A<1.028$ also fails), and $C_q$ uses $s$, not $s_0$ | ADOPT | State the condition itself: "whenever $C_q+1/\log n\le5(A+1)(s_0+1)$ ($C_q$ computed at $s$); e.g. all $s=s_0\ge2$, and $s=s_0=1$ with $A\ge1.03$". Sol adds: limit the implication to the design-window conditions. |
| NEON note 2 | N | note | P2(b) is derived from the χ² density, not from P2(a) | ADOPT (wording) | Trivial. |
| OPUS note, NEON note 3 | O, N | note | T-14 still lists $a_0,b_0$ | ADOPT (wording) | "($a_0=b_0=0.01$ fixed)". |
| SOL notes 1–2 | S | note | "uniformly over unknown support locations" for the minimax bound; A-2's local sparsity is the actual $s_0$ on each S-0 subsequence | ADOPT (wording) | Both one-line clarifications. |

All items are local wording or hypothesis-list fixes; no theorem or route changes. Round 3 would go to the same three
seats as scoped verification of these items only.
