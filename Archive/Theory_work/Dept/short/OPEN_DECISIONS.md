# Shortening campaign: open decisions formerly reserved for the owner (now HQ + Fable CP + Astra)

Compiled by the Theory Dept manager, 2026-12-09, at HQ's request (owner rule 12-09: the owner is out of the process).
Excluded, because already decided: O1a (approved), O1b (not approved), the Cor 2G sign wording (narrowed), ST-1 (parked),
Cor 2G n_I (accepted), and lemSZ's new proof (D2, signed). Also excluded: RC-10 / c_1 = 1/6912 (closed for good by HQ)
and RC-7 (extra hypothesis on a shared lemma, declined by HQ's no-extra-hypotheses ruling).

"Rec." = the team's recommendation as written in its files; "Mgr" = my note where it adds something.

## A. Theorem 1 (Team T1). Dossiers: `Theory_work/Dept/short/t1/CPA_PLAN.md` §11 (dept/theory-t1-short), `audit/F2_routes.md`, `audit/N1_routes.md`

| # | Item | Saving | Risk | Rec. |
|---|---|---|---|---|
| T1-R6 | One design statement instead of two (Astra major 3; ruling R6 kept two) | 16–26 lines | low; same proof | Deferred cut; do it with D5. **Mgr: approve as a same-proof follow-up** |
| T1-O2 | One two-sided design event giving E_1, E_0 and the floor | ≈55 lines | medium; Thm 2 needs d_j² ≤ 2Var(x_j) exactly | none (sketch). Mgr: defer |
| T1-O3 | One fixed-design frame for Thms 1 and 2 | ≈80–110 lines, ≈2,000 Lean | high; replacement proof of the core's Step 4; joint rewrite | none. Mgr: reject for now |
| T1-O4 | No (G3), no interface (C) | ≈15–20 lines, ≈300–500 Lean | medium | none. Mgr: defer |
| T1-O5 | Published lower-tail result for E_2 (Oliveira, Thm 3.1) | ≈60 lines | needs c_2 halved (a constant moves); source numbering unverified | none. Mgr: reject unless the constant move is acceptable |
| T1-O6 | From-scratch proof (one design event, no transfer, plain χ² moment) | claims ≈4.3 pp | high; unverified sketch; all Thm 1 Lean rewritten | none. Mgr: reject |
| LEAN-S3 | Lean Step 3: align Lean's denominator sub-lemma to the paper's Γ bound (option ii) vs keep Lean's (option i, HQ-decided, with `Lean/tasks/SHORT/STEP3_NOTE.md`) | ≈50–90 net Lean lines; 6–9 h rebuild | low; touches Thm 2's tree | Lean Dept: keep (i). Pointer: `short/t1/LEAN_HANDOFF.md` §3.2 and l.171 |

## B. Theorem 2 (Team T2). Dossiers: `Theory_work/Dept/short/t2/CP_A.md` §6 and `PRIORITY2_DOSSIER.md` (dept/theory-t2-short)

T2's standing recommendation: no route change is clearly worth it. The proof's same-proof floor is ≈586 lines.

| # | Item | Saving | Risk | Rec. |
|---|---|---|---|---|
| RC-1 | Size tail C.2 by the closed form + a Gamma lower bound | ≈10–14 lines; several hundred Lean | replacement proof of one step (bound checked by 4 seats) | not recommended |
| RC-2 | Good event without (G2) (and without (G4)'s own union bound) | ≈2–8 | altered event | not recommended |
| RC-3 (= dossier P1) | Adopt §A.1's older fixed-design core for Part C | Part C ≈191 → ≈155 lines (≈−0.8 pp) | retires the signed Part C; ≈1.2–1.6k Lean lines rewritten | not recommended |
| RC-4 | One two-sided bound on Q^c_T instead of the η_n corrections | ≈10 | one seat only | not recommended |
| RC-5 | One loss in Theorem FD instead of two | ≈4–9 | changes the Lean black box `FDConclusion` | not recommended |
| RC-6 (= dossier P2; = C2G P2-G) | One concentration statement for the design event (as Cor 2G's Lemma E3) | Part B ≈130 → ≈75 lines; ≈1.2 pp if shared with Cor 2G | different good event and net; new Lean design module | not recommended alone; joint with C2G P2-G |
| RC-8 | Untruncated χ² moment in C.6, removing C.1(b) | ≈6 | one seat only | not recommended |
| RC-9 | Direct sum over U for the inclusion loss | 3 | changes the union-bound order | not recommended |
| RC-11 | Scale and E′ bounds of C.2 on the good event (old D1) | ≈8–16 | changes C.2's decomposition and internal b_+ | not recommended |
| ST-2 | Cite Thm 1's size clause instead of C.2 | ≈65 lines; ≈850 Lean | BLOCKED: needs A4/A5 on a larger window than the frozen n_{C_q+1} | not possible as is |
| T2-16 | Lean: define c′_IG by its explicit lower bound | −20 Lean lines | Lean constant would differ from the paper's minimum | declined by manager; reject |
| T2-OPT2 | Hard wording pass on THM2_SHORT (to ≈540–560 lines) | ≈20–45 lines | clarity loss; re-check needed | T2 and manager advised against; HQ chose the faithful text. Mgr: reject |
| T2-R1 | Retired sharper threshold C_β > C_sel/√(2a+1) for p ≥ n^a (deleted with the selection branch) | n/a (would ADD a remark) | none; unused anywhere | recorded in `short/t2/RETIRED_CLAIMS.md` R1. Mgr: leave retired; recoverable from tag `pre-cut-t2-selection-branch` |

## C. Corollary 2G (Team C2G). Dossier: `Theory_work/Dept/short/c2g/CP_A.md` §9 (dept/theory-c2g-short); no dossiers written yet

C2G's view: the ≈18 pp floor is the mathematics of two cores under a non-Gaussian residual. Only P2-A moves it materially.

| # | Item | Saving | Risk | Rec. |
|---|---|---|---|---|
| P2-A | Noise-agnostic cores for the density and selection arguments, shared by Thms 1, 2 and Cor 2G | ≈110 lines in Cor 2G; net ≈60 in the paper | medium-high; reshapes T1's and T2's core lemmas, their Lean; a C_X/c_H moves unless parametrised | joint decision; a Fable dossier on HQ's word. Mgr: defer to a later pass |
| P2-B | Lemma 3.2 via §2.4 Step 1 with the weak floor (one superset bound) | 10 | low-medium; K_ε and n_II change | cheap, local |
| P2-C | Lemma SC(b) proved directly in its used form (2d+3x) | 8 | low; new proof of a lemma | cheap, local |
| P2-D | Lemma E3 from a published matrix-deviation bound | 20 | medium; the constant 51 in δ_n becomes unspecified | not recommended (constant) |
| P2-E | Fourier steps by Plancherel / R² inversion / Riemann–Lebesgue | 9–14 | low; theorem numbers unverified | possible after citation check |
| P2-F | Remark unit trims (levelled bridge, (L2) via Odlyzko, fourth-moment variant, t_3 paragraph) | up to 58 | changes signed remark text | HQ wording decision |
| P2-G | Lemma E3 as the appendix's single design lemma (= T2 RC-6) | ≈150 in shared tools | high; changes the good events of Thms 1 and 2 | not recommended now |
| SZ-MERGE | lemSZ and lemSZK merge, if Thm 1's size clause transfers under (K) | small | statement-side check needed | HQ note; no dossier. Mgr: defer |
| C2G-M | The two optional merges HQ allowed and C2G did not do (conservative M1 superset lemma; one error sequence) | ≈15–25 lines | low; same proof | already allowed by HQ; open only for scheduling. Mgr: do with D5 if wanted |

## D. Not in this list
- D5 (one copy of each twin tool): REQUIRED follow-up already ordered; T1 commits after its CP-B.
- O1a's Lean gate: pending the Lean Dept's build verdict (job 3163783).
