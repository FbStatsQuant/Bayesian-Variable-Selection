# Lead-M Proof Council R1 — triage (2026-11-28; reviewed commit 2b76d181, PROOF.md v0.3)

| Seat | SCORE_THM_M | SCORE_COR_M1 | PROMISING (Cor M1) | BLOCKING |
|---|---|---|---|---|
| OPUS (claude-opus-5-5, high) | 9.2 | 8.9 | yes | 0 |
| SOL (gpt-6.2-sol, high) | 9.5 | 9.6 | yes | 0 |
| NEON (gemini-4-neon, high; provider reported gemini-4-neon-high) | 9.4 | 9.3 | yes | 0 |

Bar met by every seat (≥ 8.5), 0 open blockers. **Lead-M recommendation: PASS.** Adopted fixes are applied jointly
with Fable and Astra after the ruling; no further round is needed.

## Findings (all NON-BLOCKING)

| ID | Tag | Finding (short) | Recommendation | Proposed fix owner |
|---|---|---|---|---|
| SOL-1 | SUBSTANTIVE (minor) | T-24 row says "inherited from Thm S primary route"; Lead-S's S-4 route change is pending a Manager ruling | ADOPT: mark T-24 conditional on Lead-S's final route | Astra (check) |
| SOL-2 = NEON-2 | SUBSTANTIVE (minor; Lean hand-off accuracy) | IG moments filed under axiom G1 (Gaussian only); they follow from [P1] `lem:IGint` + the Gamma recurrence (P4 in LEAN_PLAN) | ADOPT: correct the §6 and §10 Lean notes | Astra |
| SOL-2 = NEON-1 | SUBSTANTIVE (minor; Lean hand-off accuracy) | (4.1) uses the exact limsup; LEAN_PLAN P6 is registered as an O(·) bound, giving a pathwise constant C(ω) | ADOPT: one Lean note in §4/§10 (with P6 as registered, the constants in (4.1), (7.2) become pathwise; §7 is unchanged) | Astra |
| SOL-3 | SUBSTANTIVE (citation, T-18) | §0a merges registry rows 11 and 483; the package status belongs to row 483, the checked P1 steps to LC-A | ADOPT | Astra |
| OPUS-1 | SUBSTANTIVE (dependency pin) | §7 Step 3 consumes the DRAFT L-POST@1.0 | ADOPT (already planned): cite SL0 (iii)/(iv) as primary, L-POST as restatement; pin final L-POST before delivery | Astra |
| OPUS-3 | SUBSTANTIVE (minor) | R-M1(d): events are σ(D_n^C)-measurable, so P*-probabilities equal candidate-law probabilities | ADOPT (half a sentence) | Fable |
| NEON-3 | NITPICK | §0a quote of `lem:spec` omits (a) Q = Yᵀ(I−M)Y | ADOPT as a 1-token citation completion (zero cost), or DECLINE per owner rule — Manager's call | Astra |
| OPUS-2 | NITPICK/COMPLEXITY | optional Lean route for λ_min continuity (Rayleigh perturbation bound) | DECLINE (Lean-phase detail for Lead-L) | — |

Regressions: none (all three seats checked the v0.2/v0.3 pre-council fixes).
Out of scope: Cor M1 status capped by Thm D / Thm S (Lead-D, Lead-S councils); SOL-1 depends on the Manager's ruling on Lead-S S-4.

## Lead-M housekeeping to fold into the same correction commit (not council findings)
1. Lead-D confirmed (I-1)–(I-3) (`dept/theory-w2-D` 9077fbea): record in §8.3/§11; add n_M = min{N ≥ 8 : √N/log N ≥ M} to (I-3).
2. Cite L-HELL@0.1 (Lead-D, §3 general target, §4 proof) next to H.md in §0a.
3. Astra's cross-check of Fable's v0.3 edits: 11 AGREE, FB-3 OBJECT (NIT) — §5 wording "exponentiating (5.2) gives π(S) ≤ c_k(n+1)^{k/2}(1+η_S/2)^{−n/2} for n ≥ N_S(ω)"; to settle with Fable in one exchange.
