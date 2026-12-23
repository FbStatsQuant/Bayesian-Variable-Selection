# Plan Council R2 — SOL
Commit reviewed: d9db9d925e48e3c4f4f1e0192564e3a80428b4e0
SCORE_STATEMENTS: 8.3 / 10   (bar 8.5)
SCORE_PLAN:       8.2 / 10   (bar 8.0)
OPEN BLOCKING: 4

## Fix verification

| R1 ID | Verdict | Evidence (file:line) | Remaining gap (if any) |
|---|---|---|---|
| SOL-1 | FIXED | LOCKED_STATEMENTS.md:95–103 calls the displayed beta-min threshold sufficient for this posterior, explicitly treats fixed dimension separately, and keeps the collinearity example. | — |
| SOL-2 | FIXED | LOCKED_STATEMENTS.md:230–233 and TRANSCRIPTION_CHECKLIST.md:34 restore both strict-superset admissibility conditions and the proof domain. | — |
| SOL-3 | PARTLY FIXED | LOCKED_STATEMENTS.md:285–289 and MASTER_PROOF_PLAN.md:165–169 give the strict candidate multiplier and separate inclusion from exact selection. | **Open blocking.** The plain English at LOCKED_STATEMENTS.md:293–296 still says the method “keeps candidates that stand in for missing predictors, and drops true predictors whose effect is cancelled” under Gaussian residuals alone. Qualify both support claims by the selection hypotheses, or describe these as properties of the target support. The new closing sentence qualifies exact recovery but leaves the preceding unqualified support claims intact. |
| SOL-4 | PARTLY FIXED | LOCKED_STATEMENTS.md:39–43, 192–195, 225–230 and TRANSCRIPTION_CHECKLIST.md:30–33 add the sequence-specific A4–A5 threshold and the ceiling slack. | **Open blocking.** Thm S(b) permits eventual A7′(b) by the convention at LOCKED_STATEMENTS.md:39–43, but the explicit maximum at 225–228 omits its starting index. Include that index in the maximum for (b), or state that the displayed threshold applies once A7′(b) holds at the row size under consideration. Otherwise even standard Gaussian designs can have an arbitrarily late row with a below-threshold effect. |
| SOL-5 | PARTLY FIXED | MASTER_PROOF_PLAN.md:53 and 194–199 specify A4–A5 at the current window and supply the clipped-union (ND) output used by D-2. | **Open blocking.** The frozen row now omits A3 or even p≥2 while promising p_ret≥2 in (v). Independent standard normal rows in dimension p=q=1 satisfy its printed concentration hypotheses for large n and have p_ret=1 a.s. The row also attaches A2/A6 only to (iv) but promises (E) and (C) in (v). Require p≥2 for the domain conclusion and tie (E)/(C) to (iv), or state the common hypotheses once for all outputs. |
| SOL-6 | FIXED | MASTER_PROOF_PLAN.md:39–43, 51, 54–56 and 92–109 make the scale/domain explicit and place the transfer on a measurable design-only completion with n≥2s. | — |
| SOL-7 | FIXED | MASTER_PROOF_PLAN.md:39–43, 50 and 143–148 give the coded score and full NIG law, including the response-scale rate and coded shape. The prior and cap are pinned to W3-POST/STATEMENT.md:18–27. | — |
| SOL-8 | PARTLY FIXED | MASTER_PROOF_PLAN.md:57 separates the deterministic, probability and exponential tails, and records the reference/cutoff condition and the exponential bound. | **Open blocking.** L-SIZE-S still omits its setting: a fixed centred, normalised design, p≥2, Gaussian noise G′ and the energy bound ∥μ∥²≤nM used in c_B (W3-DIST/work/C_size/S.md:16–29). In the 1a′ branch, the normalisation and cutoff use the reference size t=∣T∣ instead of s₀ (W3-POST/STATEMENT.md:52–55). Restore these hypotheses and use the reference-size cutoff, or limit 1a′ to T=S₀. |
| SOL-9 | PARTLY FIXED | LOCKED_STATEMENTS.md:36–38, 132–133, 211–215, 239–242 and 266–269 repair the proof domain and limit language. TRANSCRIPTION_CHECKLIST.md:17 agrees. | Non-blocking. LOCKED_STATEMENTS.md:136 still says the coded posterior is undefined for a one-column candidate set. Use the proof-domain wording here too. |
| SOL-10 | FIXED | LOCKED_STATEMENTS.md:73–83 and 140–162 explain the variance floor, the relative signal bound, full rank for a unique target, the data-split conditions and the degenerate omitted-residual case. | — |
| SOL-11 | FIXED | MASTER_PROOF_PLAN.md:58, 124–129 and 143–163 record the log determinant, conditional variance, fresh-x term, raw RSS and s_y² conversion. TRANSCRIPTION_CHECKLIST.md:9 separates the D and M intercept checks. | — |
| SOL-12 | FIXED | MASTER_PROOF_PLAN.md:52, 89–91, 187–193 and 218–223 give the checked H proof and preserve the B3′ recheck and D statement-carrier fidelity check. | — |
| SOL-13 | FIXED | LEAN_PLAN.md:29–39, 48–59 and 65–77 move shared dependencies earlier, specify the probability inputs and require theorem-level discharge under the locked hypotheses. | — |
| SOL-14 | FIXED | TRANSCRIPTION_CHECKLIST.md:21, 27, 31, 34, 37 and 40 cover the constant dependencies, dimension regimes, conditional use of the replacement route, lower-bound hypotheses, score units and comparison unions. | — |
| NEON-11(1), overlapping route preference | DECLINED BY RULING | council/RESPONSE_R1.md:4–6 and MASTER_PROOF_PLAN.md:92–106 retain L-RAND as primary and make the per-n route optional. | Excluded from the scores and blocking count. |

## Regressions introduced by the fixes (if any)

- Non-blocking supplement comparison. LOCKED_STATEMENTS.md:248–250 says the numerical window comparison fails only at s₀=A=1. A is real, and at s=s₀=1, A=1.01, C_q≈20.23 exceeds 5(A+1)(s₀+1)=20.10. Keep the actual clipped-window inequality without the purported exception list. Limit any implication to the design-window conditions unless the old effect assumptions also imply the standardised effect bounds. The main non-nesting statement remains correct.

## NON-BLOCKING NOTES (new points; outside the verdict)

- In LOCKED_STATEMENTS.md:98–99, use “uniformly over unknown support locations” for the √(log p/n) lower bound in the growing-p regime. This states the minimax quantifier behind the comparison.
- In MASTER_PROOF_PLAN.md:97–99, say explicitly that B3 Amendment A-2's local sparsity parameter is the actual s₀ on each S-0 subsequence. The global bound s can exceed p, whereas the completing truth needs exactly s₀ admissible coordinates.
