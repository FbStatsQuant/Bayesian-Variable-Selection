import SmcBvs.Dist.LemmaX.Constants

/-!
# Lemma X: contrast coordinates ([P1] §1 "Setting", l.40–50; thm:T01i, l.173)

[P1] works with a fixed `U ∈ ℝ^{n×(n−1)}`, `UᵀU = I`, `UUᵀ = C = I − 11ᵀ/n`, `y_c = Uᵀ yʳ`, `X_c = Uᵀ X`,
`e = Uᵀ ε ∼ N_{n−1}(0, I)` (unit noise), and the contrast score `Q^c_S = y_cᵀy_c − n (z^c_S)ᵀ H_S^{-1} z^c_S`.
In this skeleton no statement mentions `U`: every `U`-quantity is written as an `ℝⁿ` quantity of the *centred*
vectors (`‖Uᵀu‖ = ‖Cu‖`, `X_{c,S}ᵀ y_c = X_Sᵀ (C yʳ)`, `Q^c_S = Qscore n (Aof D S) (C yʳ)`), because
`Aof D S` has centred columns.  `U` is needed only inside the proofs (`exists_contrastBasis`).

Response units: `y_c` is the centred raw response `ycen D = yʳ − ȳʳ`, `Q^c_S = s_y² · QS D S`
(Lean's `QS` is the score of the standardised response `ystd = ycen / s_y`).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Matrix

namespace SmcBvs.LX

variable {n p : ℕ}

/-- The centred raw response `C yʳ = yʳ − ȳʳ 1` (response units; `y_c = Uᵀ yʳ` in contrast coordinates). -/
def ycen (D : Data n p) (i : Fin n) : ℝ := yraw D i - ybar D

/-- The centred noise `C ε = ε − ε̄ 1` (`e = Uᵀ ε`, `‖e‖² = ‖C ε‖²`). -/
def eC (ε : Fin n → ℝ) (i : Fin n) : ℝ := ε i - (∑ k, ε k) / n

/-- `Q^c_S` in response units: `Q^c_S = s_y² · Q_S(ystd)` ([P1] l.58). -/
def Qc (D : Data n p) (S : Finset (Fin p)) : ℝ := sy D ^ 2 * QS D S

/-- `f₀(y_c)`: the density of `y_c` under the truth, `N_{n−1}(y_c; X_cθ*, I)`, evaluated at `y_c = μ + e`
(only `‖e‖² = ‖Cε‖²` enters) ([P1] l.267). -/
def f0 (n : ℕ) (ε : Fin n → ℝ) : ℝ :=
  (2 * Real.pi) ^ (-((n : ℝ) - 1) / 2) * Real.exp (-(eC ε ⬝ᵥ eC ε) / 2)

/-- `y_c = μ + C ε` for the noise data (`yʳ = Xʳβ + ε`, no intercept): proved. -/
theorem ycen_noise (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) :
    ycen (noiseData X β ε) = fun i => muVec (DX X) β i + eC ε i := by
  funext i
  unfold ycen ybar muVec eC xbar
  simp only [yraw, smean, xcol, noiseData, DX]
  have h1 : (∑ k, (∑ j, X k j * β j + ε k)) = ∑ j, β j * (∑ k, X k j) + ∑ k, ε k := by
    rw [Finset.sum_add_distrib, Finset.sum_comm]
    congr 1
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun k _ => by ring
  rw [h1, add_div, Finset.sum_div]
  have h2 : ∑ j, β j * (X i j - (∑ k, X k j) / n) = ∑ j, β j * X i j - ∑ j, β j * (∑ k, X k j) / n := by
    rw [← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun j _ => by ring
  rw [h2]
  have h3 : ∑ j, X i j * β j = ∑ j, β j * X i j := Finset.sum_congr rfl fun j _ => by ring
  rw [h3]
  ring

/-- `Q^c_S = Qscore n (X_S) (C yʳ)`: the response-unit score of the centred response (bridge between Lean's
standardised `QS` and [P1]'s `Q^c_S`; homogeneity of `Qscore`). **Sorry** (algebra). -/
theorem Qc_eq_Qscore (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p)) :
    Qc D S = Qscore n (Aof D S) (ycen D) := by
  sorry

/-- `s_y² = ‖C yʳ‖²/(n − 1)` ([P1] l.40). **Sorry** (unfold `ssd`). -/
theorem sy_sq_eq (hn : 2 ≤ n) (D : Data n p) : sy D ^ 2 = (ycen D ⬝ᵥ ycen D) / ((n : ℝ) - 1) := by
  sorry

/-- **Sorry (Gram–Schmidt).** A contrast basis `U` ([P1] l.40): `UᵀU = I_{n−1}`, `UUᵀ = I − 11ᵀ/n`. Used only in
the proofs of `lemNum` (`e = Uᵀε ∼ N_{n−1}(0,I)` via `stdGaussPi_map_mulVec_of_mul_transpose`) and `thmTa`. -/
theorem exists_contrastBasis (hn : 2 ≤ n) :
    ∃ U : Matrix (Fin n) (Fin (n - 1)) ℝ, Uᵀ * U = 1 ∧
      U * Uᵀ = (1 : Matrix (Fin n) (Fin n) ℝ) - (1 / (n : ℝ)) • Matrix.of fun _ _ => (1 : ℝ) := by
  sorry

end SmcBvs.LX
