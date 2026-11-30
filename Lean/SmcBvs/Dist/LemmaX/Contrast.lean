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

/-- `Qscore` is homogeneous of degree 2 in the response. -/
theorem Qscore_smul {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] [DecidableEq ι]
    (n : ℕ) (A : Matrix ι κ ℝ) (c : ℝ) (Y : ι → ℝ) :
    Qscore n A (c • Y) = c ^ 2 * Qscore n A Y := by
  unfold Qscore
  rw [Matrix.mulVec_smul, dotProduct_smul, smul_dotProduct, Matrix.mulVec_smul, dotProduct_smul,
    smul_dotProduct, smul_eq_mul, smul_eq_mul, smul_eq_mul, smul_eq_mul]
  ring

/-- `s_y² = ‖C yʳ‖²/(n − 1)` ([P1] l.40). -/
theorem sy_sq_eq (hn : 2 ≤ n) (D : Data n p) : sy D ^ 2 = (ycen D ⬝ᵥ ycen D) / ((n : ℝ) - 1) := by
  have hn' : (1 : ℝ) ≤ (n : ℝ) - 1 := by
    have : (2 : ℝ) ≤ n := by exact_mod_cast hn
    linarith
  unfold sy ssd
  rw [Real.sq_sqrt (div_nonneg (Finset.sum_nonneg fun i _ => sq_nonneg _) (by linarith))]
  congr 1
  unfold dotProduct ycen ybar
  exact Finset.sum_congr rfl fun i _ => by ring

/-- `ycen D = 0` when `sy D = 0`. -/
theorem ycen_eq_zero_of_sy (hn : 1 ≤ n) (D : Data n p) (h : sy D = 0) : ycen D = 0 := by
  rcases Nat.eq_or_lt_of_le hn with h1 | h2
  · subst h1
    funext i
    simp only [ycen, ybar, smean, Fin.sum_univ_one, Pi.zero_apply]
    rw [Subsingleton.elim i 0]
    simp
  · have hn2 : (1 : ℝ) < (n : ℝ) := by exact_mod_cast h2
    unfold sy ssd at h
    rw [Real.sqrt_eq_zero'] at h
    have h3 : (∑ i, (yraw D i - smean (yraw D)) ^ 2) ≤ 0 := by
      by_contra hc
      replace hc := not_le.1 hc
      have : 0 < (∑ i, (yraw D i - smean (yraw D)) ^ 2) / ((n : ℝ) - 1) :=
        div_pos hc (by linarith)
      linarith
    have h4 := (Finset.sum_eq_zero_iff_of_nonneg (fun i _ => sq_nonneg (yraw D i - smean (yraw D)))).1
      (le_antisymm h3 (Finset.sum_nonneg fun i _ => sq_nonneg _))
    funext i
    have := h4 i (Finset.mem_univ i)
    simp only [ycen, ybar, Pi.zero_apply]
    exact pow_eq_zero_iff (two_ne_zero) |>.1 this

/-- `Q^c_S = Qscore n (X_S) (C yʳ)`: the response-unit score of the centred response (bridge between Lean's
standardised `QS` and [P1]'s `Q^c_S`; homogeneity of `Qscore`). -/
theorem Qc_eq_Qscore (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p)) :
    Qc D S = Qscore n (Aof D S) (ycen D) := by
  by_cases h0 : sy D = 0
  · have hy := ycen_eq_zero_of_sy hn D h0
    rw [hy]
    unfold Qc
    rw [h0]
    unfold Qscore
    simp
  · have hy : ycen D = sy D • ystd D := by
      funext i
      simp only [ycen, ystd, Pi.smul_apply, smul_eq_mul, ybar]
      field_simp
    rw [hy, Qscore_smul]
    unfold Qc QS
    ring

/-- A contrast basis `U` ([P1] l.40): `UᵀU = I_{n−1}`, `UUᵀ = I − 11ᵀ/n`. Used only in
the proofs of `lemNum` (`e = Uᵀε ∼ N_{n−1}(0,I)` via `stdGaussPi_map_mulVec_of_mul_transpose`) and `thmTa`.
Proof: extend the unit vector `1/√n` to an orthonormal basis of `ℝⁿ` and drop it. -/
theorem exists_contrastBasis (hn : 2 ≤ n) :
    ∃ U : Matrix (Fin n) (Fin (n - 1)) ℝ, Uᵀ * U = 1 ∧
      U * Uᵀ = (1 : Matrix (Fin n) (Fin n) ℝ) - (1 / (n : ℝ)) • Matrix.of fun _ _ => (1 : ℝ) := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have hm : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  let c : ℝ := 1 / Real.sqrt ((m : ℝ) + 1)
  let u : EuclideanSpace ℝ (Fin (m + 1)) := WithLp.toLp 2 (fun _ => c)
  have hc2 : c * c = 1 / ((m : ℝ) + 1) := by
    simp only [c]
    rw [div_mul_div_comm, one_mul, Real.mul_self_sqrt hm.le]
  have hu : ‖u‖ = 1 := by
    rw [EuclideanSpace.norm_eq, Real.sqrt_eq_one]
    simp only [u, Real.norm_eq_abs, sq_abs, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      nsmul_eq_mul]
    have : c ^ 2 = 1 / ((m : ℝ) + 1) := by rw [sq]; exact hc2
    rw [this]
    push_cast
    field_simp
  have hv : Orthonormal ℝ (({(0 : Fin (m + 1))} : Set (Fin (m + 1))).domRestrict (fun _ => u)) := by
    rw [orthonormal_subsingleton_iff]
    intro i
    exact hu
  obtain ⟨b, hb⟩ := Orthonormal.exists_orthonormalBasis_extension_of_card_eq
    (by simp) hv
  have hb0 : b 0 = u := hb 0 (Set.mem_singleton _)
  let B : Matrix (Fin (m + 1)) (Fin (m + 1)) ℝ := Matrix.of fun i k => b k i
  have hBtB : Bᵀ * B = 1 := by
    ext k l
    have h := (orthonormal_iff_ite.1 b.orthonormal) k l
    simp only [PiLp.inner_apply, RCLike.inner_apply, conj_trivial] at h
    simp only [B, Matrix.mul_apply, Matrix.transpose_apply, Matrix.of_apply, Matrix.one_apply]
    rw [show (∑ i, b k i * b l i) = ∑ i, b l i * b k i from
      Finset.sum_congr rfl fun i _ => mul_comm _ _]
    rw [h]
  have hBBt : B * Bᵀ = 1 := mul_eq_one_comm.1 hBtB
  refine ⟨Matrix.of fun i (k : Fin m) => B i k.succ, ?_, ?_⟩
  · ext k l
    have := congrFun (congrFun hBtB k.succ) l.succ
    simp only [Matrix.mul_apply, Matrix.transpose_apply, Matrix.of_apply, Matrix.one_apply,
      Fin.succ_inj] at this ⊢
    exact this
  · ext i j
    have := congrFun (congrFun hBBt i) j
    simp only [Matrix.mul_apply, Matrix.transpose_apply, Matrix.of_apply, Matrix.one_apply,
      Fin.sum_univ_succ] at this ⊢
    have h0 : ∀ i : Fin (m + 1), B i 0 = c := fun i => by
      simp only [B, Matrix.of_apply]
      rw [hb0]
    rw [h0 i, h0 j] at this
    simp only [Matrix.sub_apply, Matrix.smul_apply, Matrix.one_apply, smul_eq_mul]
    push_cast
    have h2 : (Matrix.of fun _ _ => (1 : ℝ)) i j = 1 := rfl
    rw [h2, mul_one, ← hc2]
    exact eq_sub_of_add_eq' this

end SmcBvs.LX
