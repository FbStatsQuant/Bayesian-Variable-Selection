import SmcBvs.Design.LDes
import SmcBvs.Hellinger.Reduction
import SmcBvs.Posterior.ClosedForm
import SmcBvs.Probability.Gaussian

/-!
# Lemma X: in-sample exponential core, fixed design (W3-DIST `lemmas/X.md` v0.4)

Source: `Theory_work/Wave3/W3-DIST/STATEMENT.md` §3 "Lemma X" and its proof `lemmas/X.md` §0–§7 (self-contained
modulo the locked [P1] T01 proof). Fixed design, Gaussian noise; under (E; M), (C; M′), (ND; c_D, m_n(t)) there are
`c, C, C′, M₀` and one `n₀` valid for every `t` in the range such that for `n ≥ n₀`, `M₀ log n ≤ t ≤ n^{1−κ₀}`, with
`d_t = s₀ + ⌈C′t/log n⌉`:
`P_ε[ Π(‖μ̂ − μ‖² > Cσ²t or |v/σ² − 1| > C√(t/n) or |S| > d_t | y) > e^{−ct} ] ≤ 2e^{−ct}`,
with `c = ½`, `C′ = 32` (X.md §7).

Lean form (lead-fixed statement, CP3; DECISIONS L-9):
* the instance used by DIST-1 (PROOF.md (R-d)): unit noise `σ* = 1`, zero intercept `α* = 0`, `κ₀ = ½`
  (so `t ≤ √n`); the data are `noiseData X β ε` (`yʳ = Xʳβ + ε`, `ε ∼ N_n(0, I)` = `stdGaussPi n`);
* no column of the design is constant in the sample (`p_ret = p`), the case DIST-1 uses on the design event;
  then `S₀ = supp θ* = supp β*` and the model space is over all `p` columns;
* a posterior draw is in the Lean standardised coordinates `(S, θ, v)` of `postProb`; in the response units of
  X.md, `μ̂ = s_y X_S θ` (`fitCent`) and the variance is `s_y² v` (`sigma2Orig`);
* constants depend only on `(s, A, M, M′, c_D)` (σ² = 1, κ₀ = ½ fixed), never on the design (uniform over
  designs: the quantifier over `p, X, β` is inside `∃ C M₀ n₀`);
* `P_ε` of the bad set is its outer measure (D3 convention).

Route (X.md): §1 Lemma V(a); §2 X1 noise event (N1)–(N3), consequences (E1)–(E4); §3 X4(b),(c) fractional
moment `λ = (4A+1)/(4A+2)` of the Bayes factors under (ND), Markov; §4 X4(a) sizes above `m_n(t)` ([P1] lem:num,
thm:Ta, proof of lem:den; contrast basis `U`, density `f₀`); §5 X3 small far models; §6 X2 good models (conditional
inverse-gamma law of `v`, conditional Gaussian law of `θ`); §7 assembly.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory

namespace SmcBvs

variable {n p : ℕ}

/-- Fixed-design data with zero intercept and the given noise: row `i` is `(Xᵢ, Xᵢᵀβ + εᵢ)`. -/
def noiseData (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) : Data n p :=
  fun i => (X i, ∑ j, X i j * β j + ε i)

/-- The support `supp β` as a finset. -/
def suppF (β : Fin p → ℝ) : Finset (Fin p) := by classical exact Finset.univ.filter fun j => β j ≠ 0

/-- The bad set of Lemma X (unit noise) for a standardised draw `(S, θ, v)`:
`‖μ̂ − μ‖² > C t`, or `|s_y² v − 1| > C √(t/n)`, or `|S| > s₀ + ⌈C′ t / log n⌉`. -/
def badX (D : Data n p) (β : Fin p → ℝ) (s0 : ℕ) (C C' t : ℝ) : DrawEvent p :=
  fun S θ v => C * t < ∑ i, (fitCent D S θ i - muVec D β i) ^ 2 ∨
    C * Real.sqrt (t / n) < |sigma2Orig D v - 1| ∨
    s0 + ⌈C' * t / Real.log n⌉₊ < S.card

/-- **Lemma X** (`STATEMENT.md` §3; X.md §0–§7), unit-noise instance, `c = ½`, `C′ = 32`. -/
theorem lemmaX (s : ℕ) {A M M' cD : ℝ} (hA : 1 ≤ A) (hM : 0 ≤ M) (hM' : 0 ≤ M') (hcD : 0 < cD) :
    ∃ C M0 : ℝ, 0 < C ∧ 16 ≤ M0 ∧ ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
      ∀ t : ℝ, M0 * Real.log n ≤ t → t ≤ Real.sqrt n →
      ∀ (p : ℕ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ),
        2 ≤ p → (p : ℝ) ≤ (n : ℝ) ^ A → supSize β ≤ s →
        (∀ j, ¬ IsConstVec (xcol (DX X) j)) →
        ∑ i, muVec (DX X) β i ^ 2 ≤ n * M →
        ∑ j, thetaVec (DX X) β j ^ 2 ≤ n * M' →
        NDAvg n (Xmat (DX X)) (suppF β) cD (mcut n p (supSize β) (capK n p) t) →
        stdGaussPi n {ε | Real.exp (-(t / 2)) <
            postProb (noiseData X β ε) (badX (noiseData X β ε) β (supSize β) C 32 t)}
          ≤ ENNReal.ofReal (2 * Real.exp (-(t / 2))) := by
  sorry

end SmcBvs
