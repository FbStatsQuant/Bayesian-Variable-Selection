import SmcBvs.ThmD.Statement
import SmcBvs.Design.B2

/-!
# Companion to Theorem 1: the threshold `n₀(M)` (HQ ruling Q1, 11-30; PAPER_DELTA S1)

Paper `03_theory.tex` (954a81f1) l.84–92 ("Sparse sets and thresholds") and l.241–244:

> The level `M` is fixed first, and the threshold `n₀(M)` may depend on it: `n₀(M)` depends on `M`, the fixed
> constants and the threshold of Assumptions `a:th-subg`–`a:th-nec` at the window `c = C_q M + 1`, with `C_q` as in
> the display `eq:csel` of the main text, and it also ensures `n ≥ 3` and `√n / log n ≥ M`.

`thm_th_dist` leaves `n₀` existential (it matches the displayed theorem). This companion states the remark (signed
Theorem 1, `THM1.md` §1.2 last sentence and note 2: "The size clause does not move `n₀(M)`"):
there is `N(M)`, chosen from the fixed constants and `M` before the sequence of laws, such that the bound of
Theorem 1 (joint event: distance or size, with the size witness `C₁` bound before `L`) holds at every `n ≥ N(M)` at which `a:th-subg` and `a:th-nec` hold on the one window `c = C_q M + 1`
(`C_q = 2(s(A+2)+4)/log 2`, `Cq` in `Design/B2.lean`). The other assumptions are those of Theorem 1; the
first sentence of `a:th-subg` (positive finite variances) is kept as the hypotheses `hL2`, `hvar`.
So `n₀(M) = max{N(M), n_{C_q M + 1}}`, which is the remark. `thm_th_dist` follows from it (`ThmD/Proof.lean`).

This file keeps the window predicates `SubGaussianAt`, `NoNearCollinearityAt`; the companion theorem
`SmcBvs.thm_th_dist_window` is stated and proved in `ThmD/Proof.lean` (size clause added by THM1_SIZE, 2026-12-07;
the density-only form is `thm_th_dist_window_density`).
-/

noncomputable section
open scoped ENNReal
open MeasureTheory ProbabilityTheory Finset

namespace SmcBvs

/-- `a:th-subg` at sample size `n` on the window `c`: the mgf bound for every `w` supported on at most
`c log n` predictors (the body of `SubGaussian.mgf_le` at this `n`). -/
def SubGaussianAt (tr : TruthSeq) (L c : ℝ) (n : ℕ) : Prop :=
  ∀ (t : ℝ) (w : Fin (tr.p n) → ℝ), (#{j | w j ≠ 0} : ℝ) ≤ c * Real.log n →
    ∫⁻ x, ENNReal.ofReal (Real.exp (t * tr.wz n w x)) ∂(tr.Px n)
      ≤ ENNReal.ofReal (Real.exp (L ^ 2 * t ^ 2 * variance (tr.wz n w) (tr.Px n) / 2))

/-- `a:th-nec` at sample size `n` on the window `c` (the body of `NoNearCollinearity.lmin_ge` at this `n`). -/
def NoNearCollinearityAt (tr : TruthSeq) (cψ c : ℝ) (n : ℕ) : Prop :=
  ∀ T : Finset (Fin (tr.p n)), T.Nonempty → (T.card : ℝ) ≤ c * Real.log n →
    cψ ≤ n * lambdaMin (corrMat tr n T)

end SmcBvs
