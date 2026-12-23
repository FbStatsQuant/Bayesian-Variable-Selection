# Plan Council R3 — OPUS (Claude Opus 5.5, high)
Commit reviewed: 0696fb7a
SCORE_STATEMENTS: 8.9 / 10   (bar 8.5)
SCORE_PLAN:       8.8 / 10   (bar 8.0)
OPEN BLOCKING: 0

Scope (R3_BRIEF, owner directive): I had 0 open blocking items after R2. This round checks that my R2 notes (R-1, R-2,
T-14) were handled and that the v0.5 diff (`git diff 7f816186 0696fb7a -- Theory_work/Dept/wave1_plan/`) adds no
regression: no error, no inconsistency, no broken citation. Inputs: `R2_OPUS.md` and `RESPONSE_R2.md`. Line numbers
refer to the files at 0696fb7a.

## Fix verification (OPUS: R2 notes)
| ID | Verdict | Evidence (file:line) | Remaining gap (if any) |
|---|---|---|---|
| R-1 (A8 rationale vs §0) | FIXED | LOCKED_STATEMENTS.md:136–137: "The case \|𝒞\|=1 is outside the proof domain of §0 (the engine runs with a single retained column, but the proofs assume at least two)". This now agrees with §0 at :36–37. The reworded triangular-array sentence at :135–136 ("no rule that consistently excludes x₁ under the null can consistently include it here") is correct: the KL divergence over n observations is 1/(2n) → 0, so the two laws merge, and an always-include rule is no longer a counterexample. | — |
| R-2 (Cor S1 supplement remark) | FIXED | LOCKED_STATEMENTS.md:258–265. It is limited to the design-window conditions, uses the actual window min{p,⌈C_q log n⌉}, computes C_q at s, gives the sufficient condition C_q + 1/log n ≤ 5(A+1)(s₀+1), and makes no claim for the effect conditions. I re-checked each number with C_q = 2(s(A+2)+4)/log 2 (:193). s=s₀=2, A=1: 28.85 + 1/log 3 = 29.76 ≤ 30. Both sides are affine in (A, s) and the right side grows faster, so the condition holds for all s=s₀≥2, A≥1, n≥3. s=s₀=1, A=1.1: slack 21 − 20.49 = 0.513, so log n ≥ 1.95, i.e. n ≥ 8. A=1.03: slack 0.0157, so log n ≥ 64. The necessary condition C_q ≤ 10(A+1) gives A ≥ 1.0278, so "fails at every n for A ≤ 1.027 (when p > ⌈C_q log n⌉)" is correct. | One clause overstates. "…and when s > s₀" (:263–264) reads as "fails whenever s > s₀". That is not true in general: at s₀=10, s=11, A=1, 106.8 + 0.91 ≤ 110. It should say "and it can fail when s > s₀". Non-blocking; the remark is supplement-only and the theorem does not use it. |
| T-14 note (a₀, b₀) | FIXED | TRANSCRIPTION_CHECKLIST.md:21 (T-14): "with the coded hyperparameters fixed at a₀=b₀=0.01, c_H, M₀ depend only on (s,A,L,c_ψ,b̄)". This matches Thm D at :184 and the fixed a₀=b₀ at :9. | — |

## Regressions introduced by v0.5 (if any)
I found none that is an error. I checked each v0.5 edit for consistency with the rest of the package.
- **§0 threshold convention ↔ Thm S note 5 ↔ T-26 ↔ MPP S-1.**
  - LOCKED_STATEMENTS.md:39–42 names n_β and its scope: Thm S(b), Cor S1 and Cor M1(ii)(b).
  - Note 5 (:225–236) defines n_β and splits n⁽ᵃ⁾_ε from n⁽ᵇ⁾_ε. n_β correctly does not enter (a), since J_n is defined row by row and may be empty.
  - Cor M1 (:306) uses the candidate-problem n_c and n_β.
  - T-26 (TRANSCRIPTION_CHECKLIST.md:33) and MASTER_PROOF_PLAN.md:77 agree with this.
  - This does not weaken the R1 OPUS-1 fix.
- **Cor S1 onset (:249–251).** C_β := C_sel + 1 satisfies the strict inequality C_β > C_sel. log(p√n) ≤ (A+½)log n follows from p ≤ n^A. log n/n decreases for n ≥ 3, so A7′(b) holds on a tail {n ≥ n*}, and n_β ≤ max{3, n*} with n* a function of (b̲, φ, A, s). Correct (see note N-2 for the wording).
- **Cor M1 plain English (:308–323), MPP M-5 (:175–176), new T-34 (:41).** These agree with each other and with the math statement. (i) concerns the fitted law only. (ii)(a) claims inclusion only. (ii)(b) claims the exact target. Stand-in and cancellation are attributed to S₀^𝒞 through β^𝒞 = β*_𝒞 + γ, which is the remark after A9′ (:157–158). This keeps OPUS-12 intact.
- **MPP L-DES (:53).**
  - (iv) checks out: ‖μ‖²/n ≤ 2σ*²(Σb_j)² ≤ 2s²b̄²σ*², and ‖θ*‖² ≤ 2σ*²Σb_j² ≤ 2sb̄²σ*².
  - After division by σ*, M_E = 2s²b̄² and M_C = 2sb̄².
  - (i) together with A3 gives p_ret = p ≥ 2.
  - The R1 OPUS-14 items are kept: n ≥ max{3, n_B}, q′ = min(q,p), one event, and q_n(M)/q_n(1).
- **MPP L-SIZE-S (:57).** The cell agrees with the source `W3-DIST/work/C_size/S.md:16–44`, which I opened. It matches on the setting G′ (μ = Cf, ‖μ‖² ≤ nM), on B_T(ϑ) and R_m^T, on c_B = min{1/150, σ*²/(288M)}, on C_S depending on (σ*², M, B), and on the simultaneous-in-m event. The citation range is correct. `W3-POST/lemmas/L1a_size_tail.md` exists.
- **MPP S-4 addition (:100–103), A7′ quantifier (:98–99), LEAN P2(b) (LEAN_PLAN.md:50).** All are consistent, with no conflict with the accepted A-2 "verbatim" text, which is kept.
- Headers are v0.5 throughout, and README lists T-1 … T-34.

## NON-BLOCKING NOTES (new points; outside the verdict)
- **N-1.** LOCKED_STATEMENTS.md:263–264: change "and when s > s₀" to "and it can fail when s > s₀" (counterexample in the R-2 row above).
- **N-2.** LOCKED_STATEMENTS.md:250: "n_β depends only on (b̲, φ, A, s)". Strictly, n_β is *bounded by* such a quantity, because n_β is the least onset index and the law may satisfy A7′(b) earlier. RESPONSE_R2 says "bounds n_β", so the text could say "n_β ≤ n*(b̲, φ, A, s)".
- **N-3.** MASTER_PROOF_PLAN.md:53: L-DES takes "an integer q ≥ 1", but n_B is said to be defined only for q = q_n(M), 1 ≤ M ≤ √n/log n. Since the cell is only used with q_n(M) and q_n(1), it could take q = q_n(M) in that range from the start.
