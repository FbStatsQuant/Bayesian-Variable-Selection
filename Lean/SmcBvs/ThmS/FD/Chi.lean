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
  have h : Real.sqrt (d * x) ≤ (d + x) / 2 :=
    calc Real.sqrt (d * x) ≤ Real.sqrt (((d + x) / 2) ^ 2) :=
          Real.sqrt_le_sqrt (by nlinarith [sq_nonneg (d - x)])
      _ = (d + x) / 2 := Real.sqrt_sq (by linarith)
  linarith

/-- For `P` symmetric idempotent, `zᵀPz = ‖Pz‖²`. -/
theorem quad_eq_dot_proj {N : ℕ} {P : Matrix (Fin N) (Fin N) ℝ} (hs : P.IsHermitian) (hP : P * P = P)
    (z : Fin N → ℝ) : z ⬝ᵥ P *ᵥ z = (P *ᵥ z) ⬝ᵥ (P *ᵥ z) := by
  have hT : Pᵀ = P := (Matrix.isHermitian_iff_isSymm.mp hs).eq
  have h1 : (P *ᵥ z) ᵥ* P = P *ᵥ z := by
    conv_lhs => rw [← hT]
    rw [Matrix.vecMul_transpose, hT, Matrix.mulVec_mulVec, hP]
  conv_rhs => rw [Matrix.dotProduct_mulVec, h1]
  exact dotProduct_comm _ _

/-- `log 3 ≤ 4/3`. -/
theorem log_three_le : Real.log 3 ≤ 4 / 3 := by
  have h1 : (4 / 3 : ℝ) ≤ Real.exp (1 / 3) := by
    have := Real.add_one_le_exp (1 / 3 : ℝ); linarith
  have h2 : (3 : ℝ) ≤ Real.exp (1 / 3) ^ 4 :=
    calc (3 : ℝ) ≤ (4 / 3) ^ 4 := by norm_num
      _ ≤ Real.exp (1 / 3) ^ 4 := pow_le_pow_left₀ (by norm_num) h1 4
  have h3 : Real.exp (1 / 3) ^ 4 = Real.exp (4 / 3) := by
    rw [← Real.exp_nat_mul]; norm_num
  rw [Real.log_le_iff_le_exp (by norm_num), ← h3]
  exact h2

/-- **Lemma C.1(a)** (upper tail, signed constants): for `P` symmetric idempotent with `tr P = r ≤ d` and `x > 0`,
`P(zᵀPz ≥ 2d + 3x) ≤ e^{−x}` under `N_N(0, I)`. -/
theorem chi_upper {N : ℕ} {P : Matrix (Fin N) (Fin N) ℝ} (hs : P.IsHermitian) (hP : P * P = P)
    {r d : ℕ} (htr : P.trace = (r : ℝ)) (hrd : r ≤ d) {x : ℝ} (hx : 0 < x) :
    stdGaussPi N {z | 2 * (d : ℝ) + 3 * x ≤ z ⬝ᵥ P *ᵥ z} ≤ ENNReal.ofReal (Real.exp (-x)) := by
  have hX := chiSqMgf_proj hs hP htr
  apply measure_le_ofReal_of_real
  have hch := measure_ge_le_exp_mul_mgf (μ := stdGaussPi N) (X := fun z => z ⬝ᵥ P *ᵥ z) (t := 1 / 3)
    (2 * (d : ℝ) + 3 * x) (by norm_num) (hX.integrable (by norm_num))
  refine hch.trans ?_
  rw [hX (1 / 3) (by norm_num)]
  have e : (1 - 2 * (1 / 3 : ℝ)) = 1 / 3 := by norm_num
  have h3 : ((1 : ℝ) / 3) ^ (-(r : ℝ) / 2) = Real.exp ((r : ℝ) / 2 * Real.log 3) := by
    rw [Real.rpow_def_of_pos (by norm_num), one_div, Real.log_inv]; congr 1; ring
  rw [e, h3, ← Real.exp_add]
  apply Real.exp_le_exp.mpr
  have hr : (r : ℝ) ≤ d := by exact_mod_cast hrd
  have hr0 : (0 : ℝ) ≤ r := Nat.cast_nonneg r
  have h4 := mul_le_mul_of_nonneg_left log_three_le hr0
  nlinarith

/-- **Lemma C.1(b)** (truncated exponential moment): for `P` symmetric idempotent with `tr P = r ≤ d`, `1 ≤ d` and
`d ≤ τ`, `E[e^{zᵀPz/2} 1{zᵀPz ≤ τ}] ≤ (eτ/d)^{d/2}`. -/
theorem chi_trunc {N : ℕ} {P : Matrix (Fin N) (Fin N) ℝ} (hs : P.IsHermitian) (hP : P * P = P)
    {r d : ℕ} (htr : P.trace = (r : ℝ)) (hrd : r ≤ d) (hd : 1 ≤ d) {τ : ℝ} (hτ : (d : ℝ) ≤ τ) :
    ∫⁻ z, ENNReal.ofReal (if z ⬝ᵥ P *ᵥ z ≤ τ then Real.exp (z ⬝ᵥ P *ᵥ z / 2) else 0) ∂(stdGaussPi N)
      ≤ ENNReal.ofReal ((Real.exp 1 * τ / d) ^ ((d : ℝ) / 2)) := by
  have hd0 : (0 : ℝ) < d := by exact_mod_cast hd
  have hτ0 : 0 < τ := lt_of_lt_of_le hd0 hτ
  have hdτ : 0 < (d : ℝ) / τ := div_pos hd0 hτ0
  set l : ℝ := 1 - (d : ℝ) / τ with hl
  have h1l : 1 - l = (d : ℝ) / τ := by rw [hl]; ring
  have hl0 : 0 ≤ l := by
    rw [hl, sub_nonneg, div_le_one hτ0]; exact hτ
  have hl1 : l < 1 := by rw [hl]; linarith
  have hPSD : P.PosSemidef := by
    refine Matrix.PosSemidef.of_dotProduct_mulVec_nonneg hs fun z => ?_
    simp only [star_trivial]
    rw [quad_eq_dot_proj hs hP]
    exact dot_self_nonneg' _
  have hzero : (P - P).PosSemidef := by rw [sub_self]; exact Matrix.PosSemidef.zero
  have hmain := lintegral_exp_le_proj hs hP htr hPSD hzero hl0 hl1
  have hpt : ∀ z : Fin N → ℝ,
      ENNReal.ofReal (if z ⬝ᵥ P *ᵥ z ≤ τ then Real.exp (z ⬝ᵥ P *ᵥ z / 2) else 0) ≤
        ENNReal.ofReal (Real.exp (l * (z ⬝ᵥ P *ᵥ z) / 2)) * ENNReal.ofReal (Real.exp ((d : ℝ) / 2)) := by
    intro z
    rw [← ENNReal.ofReal_mul (Real.exp_pos _).le, ← Real.exp_add]
    apply ENNReal.ofReal_le_ofReal
    split_ifs with h
    · apply Real.exp_le_exp.mpr
      have h2 : (d : ℝ) / τ * (z ⬝ᵥ P *ᵥ z) ≤ (d : ℝ) / τ * τ := mul_le_mul_of_nonneg_left h hdτ.le
      rw [div_mul_cancel₀ _ hτ0.ne'] at h2
      have h3 : l * (z ⬝ᵥ P *ᵥ z) = z ⬝ᵥ P *ᵥ z - (d : ℝ) / τ * (z ⬝ᵥ P *ᵥ z) := by rw [hl]; ring
      rw [h3]; linarith
    · exact (Real.exp_pos _).le
  have hreal : (1 - l) ^ (-(r : ℝ) / 2) * Real.exp ((d : ℝ) / 2) ≤
      (Real.exp 1 * τ / d) ^ ((d : ℝ) / 2) := by
    have hge1 : 1 ≤ τ / (d : ℝ) := by rw [le_div_iff₀ hd0]; linarith
    have e1 : (1 - l) ^ (-(r : ℝ) / 2) = (τ / (d : ℝ)) ^ ((r : ℝ) / 2) := by
      rw [h1l, show (-(r : ℝ) / 2) = -((r : ℝ) / 2) by ring, Real.rpow_neg hdτ.le,
        ← Real.inv_rpow hdτ.le, inv_div]
    have hr : (r : ℝ) / 2 ≤ (d : ℝ) / 2 := by
      have : (r : ℝ) ≤ d := by exact_mod_cast hrd
      linarith
    rw [e1, mul_div_assoc, Real.mul_rpow (Real.exp_pos 1).le (by positivity), Real.exp_one_rpow,
      mul_comm (Real.exp _)]
    exact mul_le_mul_of_nonneg_right (Real.rpow_le_rpow_of_exponent_le hge1 hr) (Real.exp_pos _).le
  calc ∫⁻ z, ENNReal.ofReal (if z ⬝ᵥ P *ᵥ z ≤ τ then Real.exp (z ⬝ᵥ P *ᵥ z / 2) else 0) ∂(stdGaussPi N)
      ≤ ∫⁻ z, ENNReal.ofReal (Real.exp (l * (z ⬝ᵥ P *ᵥ z) / 2)) *
          ENNReal.ofReal (Real.exp ((d : ℝ) / 2)) ∂(stdGaussPi N) := lintegral_mono hpt
    _ = (∫⁻ z, ENNReal.ofReal (Real.exp (l * (z ⬝ᵥ P *ᵥ z) / 2)) ∂(stdGaussPi N)) *
          ENNReal.ofReal (Real.exp ((d : ℝ) / 2)) :=
        lintegral_mul_const' _ _ ENNReal.ofReal_ne_top
    _ ≤ ENNReal.ofReal ((1 - l) ^ (-(r : ℝ) / 2)) * ENNReal.ofReal (Real.exp ((d : ℝ) / 2)) :=
        by gcongr
    _ = ENNReal.ofReal ((1 - l) ^ (-(r : ℝ) / 2) * Real.exp ((d : ℝ) / 2)) :=
        (ENNReal.ofReal_mul (Real.rpow_nonneg (by linarith) _)).symm
    _ ≤ ENNReal.ofReal ((Real.exp 1 * τ / d) ^ ((d : ℝ) / 2)) := ENNReal.ofReal_le_ofReal hreal

/-! ## Projection differences -/

section Proj

variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ]

/-- `(A_U θ)ᵢ = Σ_{k∈U} A_{ik} θ_k` for `θ` restricted from a function on `κ`. -/
theorem colSub_mulVec_apply (A : Matrix ι κ ℝ) (U : Finset κ) (f : κ → ℝ) (i : ι) :
    (colSub A U *ᵥ fun j : U => f j) i = ∑ k ∈ U, A i k * f k := by
  simp only [Matrix.mulVec, dotProduct, colSub, Matrix.submatrix_apply, id_eq]
  exact Finset.sum_coe_sort U (fun k => A i k * f k)

/-- Extension by zero of `θ : U → ℝ`. -/
def extZ {U : Finset κ} (θ : U → ℝ) (k : κ) : ℝ := if h : k ∈ U then θ ⟨k, h⟩ else 0

theorem colSub_mulVec_extZ (A : Matrix ι κ ℝ) (U : Finset κ) (θ : U → ℝ) :
    colSub A U *ᵥ θ = colSub A U *ᵥ fun j : U => extZ θ j := by
  congr 1; funext j; simp [extZ, j.2]

/-- `col(A_S) ⊆ col(A_T)` for `S ⊆ T`. -/
theorem colSub_mulVec_subset (A : Matrix ι κ ℝ) {S T : Finset κ} (hST : S ⊆ T) (θ : S → ℝ) :
    ∃ θ' : T → ℝ, colSub A S *ᵥ θ = colSub A T *ᵥ θ' := by
  refine ⟨fun j => extZ θ j, ?_⟩
  rw [colSub_mulVec_extZ]
  funext i
  rw [colSub_mulVec_apply, colSub_mulVec_apply]
  refine Finset.sum_subset hST fun k _ hk => ?_
  simp [extZ, hk]

/-- Split `A_T θ = A_S θ₁ + A_{T∖S} θ₂` for `S ⊆ T`. -/
theorem colSub_mulVec_split (A : Matrix ι κ ℝ) {S T : Finset κ} (hST : S ⊆ T) (θ : T → ℝ) :
    colSub A T *ᵥ θ = colSub A S *ᵥ (fun j : S => extZ θ j) +
      colSub A (T \ S) *ᵥ (fun j : (T \ S : Finset κ) => extZ θ j) := by
  rw [colSub_mulVec_extZ]
  funext i
  rw [Pi.add_apply, colSub_mulVec_apply, colSub_mulVec_apply, colSub_mulVec_apply]
  exact (Finset.sum_sdiff hST).symm.trans (add_comm _ _)

/-- `P_T P_S = P_S` for `S ⊆ T` (`col(A_S) ⊆ col(A_T)`). -/
theorem colProj_mul_of_subset (A : Matrix ι κ ℝ) {S T : Finset κ} (hST : S ⊆ T) :
    colProj (colSub A T) * colProj (colSub A S) = colProj (colSub A S) := by
  rw [Matrix.ext_iff_mulVec]
  intro y
  obtain ⟨θ, hθ⟩ := colProj_mulVec_mem (colSub A S) y
  obtain ⟨θ', hθ'⟩ := colSub_mulVec_subset A hST θ
  rw [← Matrix.mulVec_mulVec, hθ, hθ', colProj_mulVec_col]

/-- `P_S P_T = P_S` for `S ⊆ T` (transpose of `colProj_mul_of_subset`). -/
theorem colProj_mul_of_subset' (A : Matrix ι κ ℝ) {S T : Finset κ} (hST : S ⊆ T) :
    colProj (colSub A S) * colProj (colSub A T) = colProj (colSub A S) := by
  have h := congrArg Matrix.transpose (colProj_mul_of_subset A hST)
  rwa [Matrix.transpose_mul, colProj_symm, colProj_symm] at h

/-- `P_T − P_S` is symmetric for `S ⊆ T`. -/
theorem projDiff_isHermitian (A : Matrix ι κ ℝ) (S T : Finset κ) :
    (colProj (colSub A T) - colProj (colSub A S)).IsHermitian := by
  exact (colProj_isHermitian _).sub (colProj_isHermitian _)

/-- `P_T − P_S` is idempotent for `S ⊆ T`. -/
theorem projDiff_idem (A : Matrix ι κ ℝ) {S T : Finset κ} (hST : S ⊆ T) :
    (colProj (colSub A T) - colProj (colSub A S)) * (colProj (colSub A T) - colProj (colSub A S)) =
      colProj (colSub A T) - colProj (colSub A S) := by
  rw [Matrix.sub_mul, Matrix.mul_sub, Matrix.mul_sub, colProj_idem, colProj_idem,
    colProj_mul_of_subset A hST, colProj_mul_of_subset' A hST]
  abel

/-- `tr(P_T − P_S)` is an integer `≤ |T \ S|` for `S ⊆ T` (rank of `P_T − P_S = P_{(I−P_S)A_{T∖S}}`). -/
theorem projDiff_trace (A : Matrix ι κ ℝ) {S T : Finset κ} (hST : S ⊆ T) :
    ∃ r : ℕ, (colProj (colSub A T) - colProj (colSub A S)).trace = (r : ℝ) ∧ r ≤ (T \ S).card := by
  classical
  set f : (ι → ℝ) →ₗ[ℝ] (ι → ℝ) := Matrix.toLin' (colProj (colSub A T) - colProj (colSub A S)) with hf
  have hidem : IsIdempotentElem f := by
    show f * f = f
    rw [Module.End.mul_eq_comp, hf, ← Matrix.toLin'_mul, projDiff_idem A hST]
  have hproj := (LinearMap.isProj_range_iff_isIdempotentElem f).mpr hidem
  have htr : LinearMap.trace ℝ (ι → ℝ) f = (Module.finrank ℝ (LinearMap.range f) : ℝ) :=
    hproj.trace
  refine ⟨Module.finrank ℝ (LinearMap.range f), ?_, ?_⟩
  · rw [← htr, hf, Matrix.trace_toLin'_eq]
  · have hle : LinearMap.range f ≤ LinearMap.range (Matrix.toLin' ((1 - colProj (colSub A S)) * colSub A (T \ S))) := by
      rintro _ ⟨y, rfl⟩
      obtain ⟨θ, hθ⟩ := colProj_mulVec_mem (colSub A T) y
      refine ⟨fun j : (T \ S : Finset κ) => extZ θ j, ?_⟩
      have hPS0 : colProj (colSub A S) *ᵥ ((colProj (colSub A T) - colProj (colSub A S)) *ᵥ y) = 0 := by
        rw [Matrix.mulVec_mulVec, Matrix.mul_sub, colProj_mul_of_subset' A hST, colProj_idem, sub_self,
          Matrix.zero_mulVec]
      have hfix : ∀ w : ι → ℝ, colProj (colSub A S) *ᵥ w = 0 → (1 - colProj (colSub A S)) *ᵥ w = w :=
        fun w hw => by rw [Matrix.sub_mulVec, Matrix.one_mulVec, hw, sub_zero]
      have hPSA : (1 - colProj (colSub A S)) *ᵥ (colSub A S *ᵥ fun j : S => extZ θ j) = 0 := by
        rw [Matrix.sub_mulVec, Matrix.one_mulVec, colProj_mulVec_col, sub_self]
      have hPSy : (1 - colProj (colSub A S)) *ᵥ (colProj (colSub A S) *ᵥ y) = 0 := by
        rw [Matrix.sub_mulVec, Matrix.one_mulVec, Matrix.mulVec_mulVec, colProj_idem, sub_self]
      rw [hf]
      simp only [Matrix.toLin'_apply]
      rw [← hfix _ hPS0, Matrix.sub_mulVec (colProj (colSub A T)) (colProj (colSub A S)) y, hθ, colSub_mulVec_split A hST θ, Matrix.mulVec_sub,
        Matrix.mulVec_add, hPSA, hPSy, zero_add, sub_zero, Matrix.mulVec_mulVec]
    calc Module.finrank ℝ (LinearMap.range f)
        ≤ Module.finrank ℝ (LinearMap.range (Matrix.toLin' ((1 - colProj (colSub A S)) * colSub A (T \ S)))) := Submodule.finrank_mono hle
      _ ≤ Module.finrank ℝ ((T \ S : Finset κ) → ℝ) := LinearMap.finrank_range_le _
      _ = (T \ S).card := by rw [Module.finrank_fintype_fun_eq_card, Fintype.card_coe]

end Proj

/-- For a symmetric idempotent `P`, `‖Pz‖² = zᵀPz`. -/
theorem sq_proj_eq {n : ℕ} {P : Matrix (Fin n) (Fin n) ℝ} (hs : P.IsHermitian) (hP : P * P = P)
    (z : Fin n → ℝ) : sq (P *ᵥ z) = z ⬝ᵥ P *ᵥ z := by
  unfold sq
  exact (quad_eq_dot_proj hs hP z).symm

/-- The columns of the standardised design are centred, so `P_T Cε = P_T ε`. -/
theorem PT_eC {n p : ℕ} (X : Fin n → Fin p → ℝ) (T : Finset (Fin p)) (ε : Fin n → ℝ) :
    PT X T *ᵥ eC ε = PT X T *ᵥ ε := by
  rcases Nat.eq_zero_or_pos n with h | h
  · subst h; funext i; exact i.elim0
  · exact LX.colProj_eC (XT X T) (fun j => LX.sum_Xstd (DX X) h j) ε

/-- `χ²_J = εᵀ(P_{S₀∪J} − P_{S₀})ε`. -/
theorem chiJ_eq {n p : ℕ} (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) (J : Finset (Fin p)) :
    chiJ X β ε J = ε ⬝ᵥ (PT X (suppF β ∪ J) - PT X (suppF β)) *ᵥ ε := by
  unfold chiJ
  rw [Matrix.sub_mulVec, PT_eC, PT_eC, ← Matrix.sub_mulVec]
  exact sq_proj_eq (projDiff_isHermitian (Xmat (DX X)) _ _) (projDiff_idem (Xmat (DX X)) Finset.subset_union_left) ε

/-- `N_S = εᵀ(P_{S∪S₀} − P_S)ε`. -/
theorem NS_eq {n p : ℕ} (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) (S : Finset (Fin p)) :
    NS X β ε S = ε ⬝ᵥ (PT X (S ∪ suppF β) - PT X S) *ᵥ ε := by
  unfold NS
  rw [Matrix.sub_mulVec, PT_eC, PT_eC, ← Matrix.sub_mulVec]
  exact sq_proj_eq (projDiff_isHermitian (Xmat (DX X)) _ _) (projDiff_idem (Xmat (DX X)) Finset.subset_union_left) ε

/-- `‖P_T e_c‖² = εᵀ P_T ε`. -/
theorem sqPT_eq {n p : ℕ} (X : Fin n → Fin p → ℝ) (T : Finset (Fin p)) (ε : Fin n → ℝ) :
    sq (PT X T *ᵥ eC ε) = ε ⬝ᵥ PT X T *ᵥ ε := by
  rw [PT_eC]
  exact sq_proj_eq (colProj_isHermitian _) (colProj_idem _) ε

end TS
end SmcBvs
