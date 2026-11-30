import SmcBvs.Assumptions.Basic
import SmcBvs.Hellinger.Basic

/-!
# Theorem 1 (`thm:th-dist`): consistency of the fitted density

Paper `03_theory.tex` (954a81f1) l.229–237:

> Assume `a:th-gl`–`a:th-bs`. There are fixed constants `c_H > 0` and `M₀`, depending only on
> `s, A, L, c_ψ, b̄` (with `a₀ = b₀ = 0.01` fixed), such that, for every fixed `M ≥ M₀` and all `n ≥ n₀(M)`,
> `P*[ Π{d_H(f, f*) > εₙ | Dₙ} > n^{-c_H M} ] ≤ n^{-c_H M}`, `εₙ = √(M log n / n)`.

"Depending only on `s, A, L, c_ψ, b̄`" is the quantifier order: `c_H` and `M₀` are chosen after the constants
and before the sequence of laws. Exceptional data sets (`Exceptional`) count as failures (paper §3). `P n` of a
set is its outer measure, so no measurability side condition is needed.
-/

noncomputable section
open scoped ENNReal
open MeasureTheory

namespace SmcBvs

/-- **Theorem 1 (`thm:th-dist`), consistency of the fitted density.** -/
theorem thm_th_dist (s : ℕ) (A L cψ bbar : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hbbar : 0 < bbar) :
    ∃ cH : ℝ, 0 < cH ∧ ∃ M0 : ℝ, 1 ≤ M0 ∧
      ∀ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))),
        GaussianLinearModel tr P → Sparsity tr s → Dimension tr A → SubGaussian tr L →
        NoNearCollinearity tr cψ → BoundedEffects tr bbar →
        ∀ M : ℝ, M0 ≤ M → ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
          P n {D | Exceptional D ∨
              (n : ℝ) ^ (-(cH * M)) < postProb D (fun S θ v => epsN M n < dH tr n D S θ v)}
            ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) := by
  sorry

end SmcBvs
