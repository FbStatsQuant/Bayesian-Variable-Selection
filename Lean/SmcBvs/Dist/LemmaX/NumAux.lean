import SmcBvs.Dist.LemmaX.ContrastMarg
import SmcBvs.Dist.LemmaX.GaussDens
import SmcBvs.Dist.LemmaX.NoiseAux2

/-!
# Lemma X, `lemNum` core: `E_ε[m^c_b(S)(μ + Cε)/f₀(Cε)] = 1` ([P1] `lem:num`, one model)

`e = Uᵀε ∼ N(0, I_{n−1})`, `y_c = Uᵀμ + e`; `m^c_b(S)` is a probability density in `y_c` (`lintegral_mgen`) and
`f₀(y_c) = φ_{n−1}(e)` cancels the Gaussian density of `e` (`lintegral_stdGaussPi`).
-/


noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Matrix

namespace SmcBvs.LX

variable {n p : ℕ}

section Lin

variable {κ : Type*} [Fintype κ] [DecidableEq κ]

theorem U_vec {U : Matrix (Fin n) (Fin (n - 1)) ℝ}
    (hU2 : U * Uᵀ = (1 : Matrix (Fin n) (Fin n) ℝ) - (1 / (n : ℝ)) • Matrix.of fun _ _ => (1 : ℝ))
    {w : Fin n → ℝ} (hw : ∑ i, w i = 0) : U *ᵥ (Uᵀ *ᵥ w) = w := by
  rw [Matrix.mulVec_mulVec, hU2]
  funext i
  simp only [Matrix.sub_mulVec, Matrix.one_mulVec, Matrix.smul_mulVec, Pi.sub_apply,
    Pi.smul_apply, smul_eq_mul]
  simp [Matrix.mulVec, dotProduct, hw]

omit [Fintype κ] [DecidableEq κ] in
theorem U_mat {U : Matrix (Fin n) (Fin (n - 1)) ℝ}
    (hU2 : U * Uᵀ = (1 : Matrix (Fin n) (Fin n) ℝ) - (1 / (n : ℝ)) • Matrix.of fun _ _ => (1 : ℝ))
    {A : Matrix (Fin n) κ ℝ} (hA : ∀ j, ∑ i, A i j = 0) : U * Uᵀ * A = A := by
  rw [hU2]
  ext i j
  simp only [Matrix.sub_mul, Matrix.one_mul, Matrix.smul_mul, Matrix.sub_apply, Matrix.smul_apply,
    smul_eq_mul]
  have : ((Matrix.of fun _ _ => (1 : ℝ) : Matrix (Fin n) (Fin n) ℝ)) * A = 0 := by
    ext i j
    simp [Matrix.mul_apply, hA j]
  rw [this]; simp

omit [Fintype κ] [DecidableEq κ] in
theorem gram_contrast {U : Matrix (Fin n) (Fin (n - 1)) ℝ} {A : Matrix (Fin n) κ ℝ}
    (hUA : U * Uᵀ * A = A) : (Uᵀ * A)ᵀ * (Uᵀ * A) = Aᵀ * A := by
  rw [Matrix.transpose_mul, Matrix.transpose_transpose]
  calc Aᵀ * U * (Uᵀ * A) = Aᵀ * (U * Uᵀ * A) := by simp only [Matrix.mul_assoc]
    _ = Aᵀ * A := by rw [hUA]

theorem Qscore_contrast {U : Matrix (Fin n) (Fin (n - 1)) ℝ} (hU1 : Uᵀ * U = 1)
    {A : Matrix (Fin n) κ ℝ} (hUA : U * Uᵀ * A = A) (m : ℕ) (y : Fin (n - 1) → ℝ) :
    Qscore m A (U *ᵥ y) = Qscore m (Uᵀ * A) y := by
  have h1 : (U *ᵥ y) ⬝ᵥ (U *ᵥ y) = y ⬝ᵥ y := by
    rw [← dot_mulVec_transpose, Matrix.mulVec_mulVec, hU1, Matrix.one_mulVec]
  have h2 : Aᵀ *ᵥ (U *ᵥ y) = (Uᵀ * A)ᵀ *ᵥ y := by
    rw [Matrix.transpose_mul, Matrix.transpose_transpose, ← Matrix.mulVec_mulVec]
  unfold Qscore Hmat
  rw [gram_contrast hUA, h1, h2]

end Lin

theorem eC_eq_U {U : Matrix (Fin n) (Fin (n - 1)) ℝ}
    (hU2 : U * Uᵀ = (1 : Matrix (Fin n) (Fin n) ℝ) - (1 / (n : ℝ)) • Matrix.of fun _ _ => (1 : ℝ))
    (ε : Fin n → ℝ) : eC ε = U *ᵥ (Uᵀ *ᵥ ε) := by
  rw [Matrix.mulVec_mulVec, hU2]
  funext i
  simp only [eC, Matrix.sub_mulVec, Matrix.one_mulVec, Matrix.smul_mulVec, Pi.sub_apply,
    Pi.smul_apply, smul_eq_mul]
  simp [Matrix.mulVec, dotProduct]
  ring

theorem measurable_mgen (n : ℕ) (a b : ℝ) {κ : Type*} [Fintype κ] [DecidableEq κ]
    (A : Matrix (Fin (n - 1)) κ ℝ) : Measurable (mgen n a b A) := by
  unfold mgen Qscore
  unfold dotProduct Matrix.mulVec
  fun_prop

/-- **`lemNum`, one model**: `E_ε[m^c_b(S)(μ + Cε)/f₀(Cε)] = 1`. -/
theorem lintegral_num_model (hn : 3 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ)
    (S : Finset (Fin p)) {b : ℝ} (hb : 0 < b) (m : (Fin n → ℝ) → ℝ)
    (hm : ∀ ε, m ε = (2 * b) ^ (a0 + 1 / 2) * Real.Gamma (nuPost n) /
        (Real.pi ^ (((n : ℝ) - 1) / 2) * Real.Gamma (a0 + 1 / 2))
        * Dfac n (Aof (DX X) S) ^ (-(1 : ℝ) / 2)
        * (2 * b + Qscore n (Aof (DX X) S) (ycen (noiseData X β ε))) ^ (-(nuPost n))) :
    Measurable (fun ε => ENNReal.ofReal (m ε / f0 n ε)) ∧
      ∫⁻ ε, ENNReal.ofReal (m ε / f0 n ε) ∂(stdGaussPi n) = 1 := by
  have hn2 : 2 ≤ n := by omega
  have hn1 : 1 ≤ n := by omega
  obtain ⟨U, hU1, hU2⟩ := exists_contrastBasis hn2
  set A := Aof (DX X) S with hAdef
  have hA : ∀ j, ∑ i, A i j = 0 := Aof_col_sum hn1 X S
  have hUA := U_mat hU2 hA
  set μ := muVec (DX X) β with hμdef
  set c0 : Fin (n - 1) → ℝ := Uᵀ *ᵥ μ with hc0
  set Ac := Uᵀ * A with hAc
  have hμ : U *ᵥ c0 = μ := U_vec hU2 (muVec_sum hn1 X β)
  have hNc : ((n - 1 : ℕ) : ℝ) = (n : ℝ) - 1 := by rw [Nat.cast_sub hn1, Nat.cast_one]
  have hycen : ∀ ε, ycen (noiseData X β ε) = U *ᵥ (c0 + Uᵀ *ᵥ ε) := by
    intro ε
    rw [Matrix.mulVec_add, hμ, ← eC_eq_U hU2, ycen_noise]
    rfl
  have hD : Dfac n Ac = Dfac n A := by
    unfold Dfac Hmat; rw [hAc, gram_contrast hUA]
  have hν : a0 + 1 / 2 + ((n - 1 : ℕ) : ℝ) / 2 = nuPost n := by
    unfold nuPost; rw [hNc]; ring
  have hmgen : ∀ ε, m ε = mgen n (a0 + 1 / 2) b Ac (c0 + Uᵀ *ᵥ ε) := by
    intro ε
    rw [hm, hycen, Qscore_contrast hU1 hUA]
    unfold mgen
    rw [hD, hν, hNc]
  set φ : (Fin (n - 1) → ℝ) → ℝ := fun e =>
    (2 * Real.pi) ^ (-((n - 1 : ℕ) : ℝ) / 2) * Real.exp (-(e ⬝ᵥ e) / 2) with hφ
  have hφpos : ∀ e, 0 < φ e := fun e => by rw [hφ]; positivity
  have hf0 : ∀ ε, f0 n ε = φ (Uᵀ *ᵥ ε) := by
    intro ε
    unfold f0
    rw [eC_dot_eq hU1 hU2, hφ]
    simp only [hNc]
  set G : (Fin (n - 1) → ℝ) → ℝ≥0∞ := fun e =>
    ENNReal.ofReal (mgen n (a0 + 1 / 2) b Ac (c0 + e) / φ e) with hG
  have hGm : Measurable G := by
    refine Measurable.ennreal_ofReal (Measurable.div ?_ ?_)
    · exact (measurable_mgen n _ _ Ac).comp (measurable_const_add c0)
    · rw [hφ]; unfold dotProduct; fun_prop
  have hV : Uᵀ * Uᵀᵀ = 1 := by rw [Matrix.transpose_transpose, hU1]
  have e1 : ∀ ε, ENNReal.ofReal (m ε / f0 n ε) = G (Uᵀ *ᵥ ε) := by
    intro ε; rw [hmgen, hf0]
  have hmeas : Measurable (fun ε => ENNReal.ofReal (m ε / f0 n ε)) := by
    simp_rw [e1]
    exact hGm.comp (by fun_prop : Measurable (fun z : Fin n → ℝ => Uᵀ *ᵥ z))
  refine ⟨hmeas, ?_⟩
  simp_rw [e1]
  rw [← lintegral_map hGm (by fun_prop : Measurable (fun z : Fin n → ℝ => Uᵀ *ᵥ z)),
    stdGaussPi_map_mulVec_of_mul_transpose hV, lintegral_stdGaussPi _ _ hGm]
  have e2 : ∀ e : Fin (n - 1) → ℝ, ENNReal.ofReal (φ e) * G e =
      ENNReal.ofReal (mgen n (a0 + 1 / 2) b Ac (c0 + e)) := by
    intro e
    rw [hG, ← ENNReal.ofReal_mul (hφpos e).le]
    congr 1
    field_simp [(hφpos e).ne']
  simp_rw [show (fun e => ENNReal.ofReal ((2 * Real.pi) ^ (-((n - 1 : ℕ) : ℝ) / 2) *
      Real.exp (-(e ⬝ᵥ e) / 2)) * G e) = fun e => ENNReal.ofReal (φ e) * G e from rfl, e2]
  rw [lintegral_add_left_eq_self (fun y => ENNReal.ofReal (mgen n (a0 + 1 / 2) b Ac y)) c0]
  exact lintegral_mgen hn1 (by unfold a0; norm_num) hb Ac

end SmcBvs.LX
