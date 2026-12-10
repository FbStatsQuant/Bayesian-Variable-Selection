import SmcBvs.Dist.LemmaX.Defs
import SmcBvs.Dist.LemmaX.Asymp

/-!
# Lemma X: the inverse-gamma rate endpoints `b₋`, `b₊` and `κ`

Source: `Theory_work/Wave3/W3-DIST/lemmas/X.md` §0. Unit noise `σ = 1`.
(The old Lemma X parameter bundle `Par`, its constants and the `n₀` conditions were removed with the old
Theorem 1 route, p1b-thm12 DEL-A.)
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory

namespace SmcBvs.LX

/-- The rate endpoints of `𝓑_n`: `b₋ = b₀σ²/2` ([P1] l.58; `σ = 1`). -/
def bminus : ℝ := b0 / 2

/-- `b₊ = b₀(2(σ² + M) + 1)` ([P1] l.58; `σ = 1`). -/
def bplus (M : ℝ) : ℝ := b0 * (2 * (1 + M) + 1)

/-- `κ = (b₊/b₋)^{0.51}` ([P1] l.58). -/
def kappa (M : ℝ) : ℝ := (bplus M / bminus) ^ (a0 + 1 / 2)

theorem bplus_pos {M : ℝ} (hM : 0 ≤ M) : 0 < bplus M := by
  unfold bplus b0; positivity

end SmcBvs.LX
