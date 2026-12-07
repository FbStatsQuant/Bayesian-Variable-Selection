import SmcBvs.ThmS.FD.Frame

/-!
# Theorem FD: Lemma C.1 (chi-square facts) and projection differences (W1, skeleton)

`THM2.md` §4 Part C, Lemma C.1, in the form Parts C.3 and C.6 consume: quadratic forms `zᵀPz` of a standard Gaussian
vector (`stdGaussPi N`) with `P` symmetric idempotent of trace `r`. A trace bound `r ≤ d` replaces "at most `d`
degrees of freedom" (so no exact-rank or full-rank argument is needed: the χ² variables of (G2)–(G4) and of C.6 are
`zᵀPz` with `tr P ≤ d`).

* `chi_upper`: C.1(a), upper tail in the signed form `P(χ² ≥ 2d + 3x) ≤ e^{−x}` (from `laurentMassart_upper` and
  `d + 2√(dx) + 2x ≤ 2d + 3x`, `lm_le_two_three`; the case `r = 0` is trivial).
* `chi_trunc`: C.1(b), `E[e^{χ²/2} 1{χ² ≤ τ}] ≤ (eτ/d)^{d/2}` for `1 ≤ d ≤ τ` (route: `e^{x/2}1{x≤τ} ≤ e^{lx/2}e^{(1−l)τ/2}`
  with `1 − l = d/τ` and `lintegral_exp_le_proj` (B = P), then `(1−l)^{−r/2} ≤ (1−l)^{−d/2}`; THM2 computes the
  truncated moment from the χ² density instead, which the repo does not have).
* Projections: `P_T − P_S` (`S ⊆ T`) is symmetric idempotent with trace `≤ |T \ S|`; `P_T Cε = P_T ε`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix
open SmcBvs.LX (eC)

namespace SmcBvs
namespace TS

/-! ## Lemma C.1 -/

/-- `d + 2√(dx) + 2x ≤ 2d + 3x` (`2√(dx) ≤ d + x`). -/
theorem lm_le_two_three {d x : ℝ} (hd : 0 ≤ d) (hx : 0 ≤ x) :
    d + 2 * Real.sqrt (d * x) + 2 * x ≤ 2 * d + 3 * x := by
  sorry

/-- **Lemma C.1(a)** (upper tail, signed constants): for `P` symmetric idempotent with `tr P = r ≤ d` and `x > 0`,
`P(zᵀPz ≥ 2d + 3x) ≤ e^{−x}` under `N_N(0, I)`. -/
theorem chi_upper {N : ℕ} {P : Matrix (Fin N) (Fin N) ℝ} (hs : P.IsHermitian) (hP : P * P = P)
    {r d : ℕ} (htr : P.trace = (r : ℝ)) (hrd : r ≤ d) {x : ℝ} (hx : 0 < x) :
    stdGaussPi N {z | 2 * (d : ℝ) + 3 * x ≤ z ⬝ᵥ P *ᵥ z} ≤ ENNReal.ofReal (Real.exp (-x)) := by
  sorry

/-- **Lemma C.1(b)** (truncated exponential moment): for `P` symmetric idempotent with `tr P = r ≤ d`, `1 ≤ d` and
`d ≤ τ`, `E[e^{zᵀPz/2} 1{zᵀPz ≤ τ}] ≤ (eτ/d)^{d/2}`. -/
theorem chi_trunc {N : ℕ} {P : Matrix (Fin N) (Fin N) ℝ} (hs : P.IsHermitian) (hP : P * P = P)
    {r d : ℕ} (htr : P.trace = (r : ℝ)) (hrd : r ≤ d) (hd : 1 ≤ d) {τ : ℝ} (hτ : (d : ℝ) ≤ τ) :
    ∫⁻ z, ENNReal.ofReal (if z ⬝ᵥ P *ᵥ z ≤ τ then Real.exp (z ⬝ᵥ P *ᵥ z / 2) else 0) ∂(stdGaussPi N)
      ≤ ENNReal.ofReal ((Real.exp 1 * τ / d) ^ ((d : ℝ) / 2)) := by
  sorry

/-! ## Projection differences -/

section Proj

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ]

/-- `P_T P_S = P_S` for `S ⊆ T` (`col(A_S) ⊆ col(A_T)`). -/
theorem colProj_mul_of_subset (A : Matrix ι κ ℝ) {S T : Finset κ} (hST : S ⊆ T) :
    colProj (colSub A T) * colProj (colSub A S) = colProj (colSub A S) := by
  sorry

/-- `P_T − P_S` is symmetric for `S ⊆ T`. -/
theorem projDiff_isHermitian (A : Matrix ι κ ℝ) (S T : Finset κ) :
    (colProj (colSub A T) - colProj (colSub A S)).IsHermitian := by
  sorry

/-- `P_T − P_S` is idempotent for `S ⊆ T`. -/
theorem projDiff_idem (A : Matrix ι κ ℝ) {S T : Finset κ} (hST : S ⊆ T) :
    (colProj (colSub A T) - colProj (colSub A S)) * (colProj (colSub A T) - colProj (colSub A S)) =
      colProj (colSub A T) - colProj (colSub A S) := by
  sorry

/-- `tr(P_T − P_S)` is an integer `≤ |T \ S|` for `S ⊆ T` (rank of `P_T − P_S = P_{(I−P_S)A_{T∖S}}`). -/
theorem projDiff_trace (A : Matrix ι κ ℝ) {S T : Finset κ} (hST : S ⊆ T) :
    ∃ r : ℕ, (colProj (colSub A T) - colProj (colSub A S)).trace = (r : ℝ) ∧ r ≤ (T \ S).card := by
  sorry

end Proj

/-- For a symmetric idempotent `P`, `‖Pz‖² = zᵀPz`. -/
theorem sq_proj_eq {n : ℕ} {P : Matrix (Fin n) (Fin n) ℝ} (hs : P.IsHermitian) (hP : P * P = P)
    (z : Fin n → ℝ) : sq (P *ᵥ z) = z ⬝ᵥ P *ᵥ z := by
  sorry

/-- The columns of the standardised design are centred, so `P_T Cε = P_T ε`. -/
theorem PT_eC {n p : ℕ} (X : Fin n → Fin p → ℝ) (T : Finset (Fin p)) (ε : Fin n → ℝ) :
    PT X T *ᵥ eC ε = PT X T *ᵥ ε := by
  sorry

/-- `χ²_J = εᵀ(P_{S₀∪J} − P_{S₀})ε`. -/
theorem chiJ_eq {n p : ℕ} (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) (J : Finset (Fin p)) :
    chiJ X β ε J = ε ⬝ᵥ (PT X (suppF β ∪ J) - PT X (suppF β)) *ᵥ ε := by
  sorry

/-- `N_S = εᵀ(P_{S∪S₀} − P_S)ε`. -/
theorem NS_eq {n p : ℕ} (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) (S : Finset (Fin p)) :
    NS X β ε S = ε ⬝ᵥ (PT X (S ∪ suppF β) - PT X S) *ᵥ ε := by
  sorry

/-- `‖P_T e_c‖² = εᵀ P_T ε`. -/
theorem sqPT_eq {n p : ℕ} (X : Fin n → Fin p → ℝ) (T : Finset (Fin p)) (ε : Fin n → ℝ) :
    sq (PT X T *ᵥ eC ε) = ε ⬝ᵥ PT X T *ᵥ ε := by
  sorry

end TS
end SmcBvs
