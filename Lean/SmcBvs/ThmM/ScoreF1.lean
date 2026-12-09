import SmcBvs.ThmS.Statement
import SmcBvs.Posterior.ClosedForm
import SmcBvs.Prior.Lemmas
import SmcBvs.LinAlg.Spectral

/-!
# Theorem 3 (`thm:mis`): Lemma `A3:F1` (score algebra for every regular data set) and eq. `A3:rss`

Source: `Manuscript/jrssb_draft/appendix/A3_thm3.tex`, "Sample objects" (l.33–66), eq. `A3:rss`, and
Lemma `A3:F1` (l.203–245).

* `IsRegular D` ("regular index"): `n ≥ max {4, 2k}`, `s_y > 0`, every `d_j > 0`.  Then the data set is not
  exceptional, no candidate is dropped, `p_ret = k`, `K = k` and `Ω = 2^{[k]}`.
* `rssRaw`, `rssStd`: `RSS_S = ‖(I - P_{X_S}) Y_c‖²` and `RSS^std_S = ‖(I - P_{X_S}) ỹ‖²`;
  `rssRaw_eq_sy_sq_mul_rssStd` is eq. `A3:rss`; `rssRaw_eq_proj_Zmat` identifies `RSS_S` with the residual
  sum of squares of the least-squares fit on `Z_S = [1, 𝕏_S]`.
* `lemma_F1_o` (exact posterior over models and the prior-weight ratio bound `c_k = C(2k-1, k)`),
  `lemma_F1_i` (`λ_min(G_S) ≥ 1`), `lemma_F1_ii` (`|S| log((n+1)/2) ≤ log D_S ≤ |S| log(n+1)`),
  `lemma_F1_iii` (`RSS^std_S ≤ Q_S ≤ RSS^std_S + 2`).

All binders are explicit and there are no hidden hypotheses or instances.
-/

noncomputable section
open Matrix

namespace SmcBvs.ThmM

/-! ## Regular index -/

/-- A *regular* data set (paper §A.3, "Regular index"): `n ≥ max {4, 2k}`, `s_y > 0`, every `d̂_j > 0`. -/
def IsRegular {n k : ℕ} (D : Data n k) : Prop :=
  max 4 (2 * k) ≤ n ∧ 0 < sy D ∧ ∀ j : Fin k, 0 < dcol D j

/-- A sample standard deviation that is positive forces the vector to be non-constant. -/
lemma not_isConstVec_of_ssd_pos {n : ℕ} (u : Fin n → ℝ) (h : 0 < ssd u) : ¬ IsConstVec u := by
  intro hc
  have hz : ssd u = 0 := by
    unfold ssd
    have hsum : ∑ i, (u i - smean u) ^ 2 = 0 := by
      refine Finset.sum_eq_zero fun i _ => ?_
      have hn0 : (n : ℝ) ≠ 0 := by
        have : 0 < n := Fin.pos i
        exact_mod_cast this.ne'
      have hs : ∑ j, u j = ∑ _j : Fin n, u i := Finset.sum_congr rfl fun j _ => hc j i
      have hsm : smean u = u i := by
        unfold smean
        rw [hs, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
        exact (div_eq_iff hn0).mpr (by ring)
      rw [hsm]
      simp
    rw [hsum]
    simp
  linarith

/-- Under regularity every candidate column is retained. -/
lemma isRegular_retained {n k : ℕ} {D : Data n k} (h : IsRegular D) : retained D = Finset.univ := by
  classical
  unfold retained
  exact Finset.filter_true_of_mem fun j _ => not_isConstVec_of_ssd_pos (xcol D j) (h.2.2 j)

/-- Under regularity `p_ret = k`. -/
lemma isRegular_pret {n k : ℕ} {D : Data n k} (h : IsRegular D) : pret D = k := by
  unfold pret
  rw [isRegular_retained h]
  simp

/-- Under regularity `K = min (k, ⌊n/2⌋) = k`. -/
lemma isRegular_capK {n k : ℕ} {D : Data n k} (h : IsRegular D) : capK n k = k := by
  have h1 : 2 * k ≤ n := le_trans (le_max_right 4 (2 * k)) h.1
  unfold capK
  omega

/-- Under regularity the model space is all subsets of the `k` candidates. -/
lemma isRegular_Omega {n k : ℕ} {D : Data n k} (h : IsRegular D) :
    Omega D = (Finset.univ : Finset (Fin k)).powerset := by
  classical
  have hr := isRegular_retained h
  have hp := isRegular_pret h
  have hc := isRegular_capK h
  unfold Omega
  rw [hp, hc, hr]
  refine Finset.filter_true_of_mem fun S _ => ?_
  simpa using Finset.card_le_univ S

/-- A regular data set (with at least two candidates) is not exceptional. -/
theorem isRegular_not_exceptional {n k : ℕ} {D : Data n k} (h : IsRegular D) (hk : 2 ≤ k) :
    ¬ Exceptional D := by
  unfold Exceptional
  rintro (h1 | h1)
  · rw [isRegular_pret h] at h1
    omega
  · exact not_isConstVec_of_ssd_pos (yraw D) h.2.1 h1

/-! ## Residual sums of squares and eq. `A3:rss` -/

/-- The centred response `Y_c = (y_i - ȳ)_i`. -/
def ycVec {n k : ℕ} (D : Data n k) : Fin n → ℝ := fun i => yraw D i - ybar D

/-- `RSS_S = ‖(I - P_{X_S}) Y_c‖²`. -/
def rssRaw {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) : ℝ :=
  (ycVec D - colProj (Aof D S) *ᵥ ycVec D) ⬝ᵥ (ycVec D - colProj (Aof D S) *ᵥ ycVec D)

/-- `RSS^std_S = ‖(I - P_{X_S}) ỹ‖²`. -/
def rssStd {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) : ℝ :=
  (ystd D - colProj (Aof D S) *ᵥ ystd D) ⬝ᵥ (ystd D - colProj (Aof D S) *ᵥ ystd D)

lemma ystd_eq_smul {n k : ℕ} (D : Data n k) : ystd D = (sy D)⁻¹ • ycVec D := by
  funext i
  simp only [ystd, ycVec, Pi.smul_apply, smul_eq_mul]
  ring

lemma rssStd_eq {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) :
    rssStd D S = ((sy D)⁻¹) ^ 2 * rssRaw D S := by
  have hv : ystd D - colProj (Aof D S) *ᵥ ystd D
      = (sy D)⁻¹ • (ycVec D - colProj (Aof D S) *ᵥ ycVec D) := by
    rw [ystd_eq_smul, Matrix.mulVec_smul, smul_sub]
  unfold rssStd rssRaw
  rw [hv]
  simp only [smul_dotProduct, dotProduct_smul, smul_eq_mul]
  ring

/-- **Eq. `A3:rss`**: `RSS_S = s_y² RSS^std_S`. -/
theorem rssRaw_eq_sy_sq_mul_rssStd {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) (h : 0 < sy D) :
    rssRaw D S = sy D ^ 2 * rssStd D S := by
  have hs : sy D ≠ 0 := h.ne'
  rw [rssStd_eq, ← mul_assoc, ← mul_pow, mul_inv_cancel₀ hs, one_pow, one_mul]

/-! ## The least-squares design `Z_S = [1, 𝕏_S]` -/

/-- `Z_S = [𝟙, 𝕏_S]`, the raw design with an intercept column (`none`) and the raw columns in `S`. -/
def Zmat {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) : Matrix (Fin n) (Option S) ℝ :=
  Matrix.of fun i o => match o with
    | none => 1
    | some j => xcol D j.1 i

lemma Zmat_mulVec {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) (θ : Option S → ℝ) (i : Fin n) :
    (Zmat D S *ᵥ θ) i = θ none + ∑ j : S, xcol D j.1 i * θ (some j) := by
  simp [Matrix.mulVec, dotProduct, Zmat, Fintype.sum_option]

lemma Aof_mulVec_apply {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) (θ : S → ℝ) (i : Fin n) :
    (Aof D S *ᵥ θ) i = ∑ j : S, Xstd D i j.1 * θ j :=
  congrFun (XSθ_eq D S θ).symm i

lemma sum_sub_smean {n : ℕ} (hn : 1 ≤ n) (u : Fin n → ℝ) : ∑ i, (u i - smean u) = 0 := by
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast (by omega : n ≠ 0)
  have h1 : (n : ℝ) * smean u = ∑ i, u i := by
    unfold smean
    field_simp
  rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, h1]
  ring

lemma sum_xstd {n k : ℕ} (hn : 1 ≤ n) (D : Data n k) (j : Fin k) : ∑ i, Xstd D i j = 0 := by
  unfold Xstd xbar
  rw [← Finset.sum_div, sum_sub_smean hn (xcol D j), zero_div]

lemma sum_ycVec {n k : ℕ} (hn : 1 ≤ n) (D : Data n k) : ∑ i, ycVec D i = 0 :=
  sum_sub_smean hn (yraw D)

lemma sum_Aof_mulVec {n k : ℕ} (hn : 1 ≤ n) (D : Data n k) (S : Finset (Fin k)) (θ : S → ℝ) :
    ∑ i, (Aof D S *ᵥ θ) i = 0 := by
  simp only [Matrix.mulVec, dotProduct]
  rw [Finset.sum_comm]
  refine Finset.sum_eq_zero fun j _ => ?_
  rw [← Finset.sum_mul]
  have h0 : ∑ i, Aof D S i j = 0 := sum_xstd hn D j.1
  rw [h0, zero_mul]

/-- A vector `w = A θ₀` in the column span with `y - w` orthogonal to the span is `P_A y`. -/
lemma colProj_mulVec_eq_of_orth {ι κ : Type*} [Fintype ι] [Fintype κ] (A : Matrix ι κ ℝ)
    (y : ι → ℝ) (θ₀ : κ → ℝ) (horth : ∀ θ, (y - A *ᵥ θ₀) ⬝ᵥ (A *ᵥ θ) = 0) :
    colProj A *ᵥ y = A *ᵥ θ₀ := by
  obtain ⟨θ₁, h₁⟩ := colProj_mulVec_mem A y
  have e1 := horth (θ₁ - θ₀)
  have e2 := colProj_orth A y (θ₁ - θ₀)
  have hd : colProj A *ᵥ y - A *ᵥ θ₀ = A *ᵥ (θ₁ - θ₀) := by
    rw [h₁, Matrix.mulVec_sub]
  have h3 : (colProj A *ᵥ y - A *ᵥ θ₀) ⬝ᵥ (colProj A *ᵥ y - A *ᵥ θ₀) = 0 := by
    have h4 := sub_dotProduct (y - A *ᵥ θ₀) (y - colProj A *ᵥ y) (A *ᵥ (θ₁ - θ₀))
    rw [e1, e2, sub_zero] at h4
    have h5 : (y - A *ᵥ θ₀) - (y - colProj A *ᵥ y) = colProj A *ᵥ y - A *ᵥ θ₀ := by abel
    rw [h5, hd] at h4
    rw [hd]
    exact h4
  exact sub_eq_zero.mp (dot_self_eq_zero_iff'.mp h3)

/-- The least-squares coefficient vector of the fitted regression `ȳ + (Aof φ)` in terms of raw columns. -/
def theta0 {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) (φ : S → ℝ) : Option S → ℝ
  | none => ybar D - ∑ j : S, φ j * xbar D j.1 / dcol D j.1
  | some j => φ j / dcol D j.1

lemma Zmat_theta0 {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) (φ : S → ℝ) (i : Fin n) :
    (Zmat D S *ᵥ theta0 D S φ) i = ybar D + (Aof D S *ᵥ φ) i := by
  rw [Zmat_mulVec, Aof_mulVec_apply]
  simp only [theta0]
  have h2 : ∑ j : S, xcol D j.1 i * (φ j / dcol D j.1)
      = ∑ j : S, Xstd D i j.1 * φ j + ∑ j : S, φ j * xbar D j.1 / dcol D j.1 := by
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    unfold Xstd
    ring
  rw [h2]
  ring

lemma dot_Zmat_eq_zero {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) (hd : ∀ j ∈ S, 0 < dcol D j)
    (r : Fin n → ℝ) (hr1 : ∑ i, r i = 0) (hr2 : ∀ θ' : S → ℝ, r ⬝ᵥ (Aof D S *ᵥ θ') = 0)
    (θ : Option S → ℝ) : r ⬝ᵥ (Zmat D S *ᵥ θ) = 0 := by
  have hZ : ∀ i, (Zmat D S *ᵥ θ) i = (θ none + ∑ j : S, xbar D j.1 * θ (some j)) +
      (Aof D S *ᵥ (fun j : S => dcol D j.1 * θ (some j))) i := by
    intro i
    rw [Zmat_mulVec, Aof_mulVec_apply]
    have h2 : ∑ j : S, xcol D j.1 i * θ (some j)
        = ∑ j : S, xbar D j.1 * θ (some j) + ∑ j : S, Xstd D i j.1 * (dcol D j.1 * θ (some j)) := by
      rw [← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun j _ => ?_
      have hj := (hd j.1 j.2).ne'
      unfold Xstd
      field_simp
      try ring
    rw [h2]
    ring
  have h3 : r ⬝ᵥ (Zmat D S *ᵥ θ)
      = (θ none + ∑ j : S, xbar D j.1 * θ (some j)) * (∑ i, r i)
        + r ⬝ᵥ (Aof D S *ᵥ (fun j : S => dcol D j.1 * θ (some j))) := by
    simp only [dotProduct]
    rw [Finset.mul_sum, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [hZ i]
    ring
  rw [h3, hr1, hr2, mul_zero, add_zero]

/-- The residual sum of squares of the least-squares fit of `y` on `Z_S = [1, 𝕏_S]` is `RSS_S`. -/
theorem rssRaw_eq_proj_Zmat {n k : ℕ} (hn : 1 ≤ n) (D : Data n k) (S : Finset (Fin k))
    (hd : ∀ j ∈ S, 0 < dcol D j) :
    (yraw D - colProj (Zmat D S) *ᵥ yraw D) ⬝ᵥ (yraw D - colProj (Zmat D S) *ᵥ yraw D)
      = rssRaw D S := by
  obtain ⟨φ, hφ⟩ := colProj_mulVec_mem (Aof D S) (ycVec D)
  have hres : yraw D - Zmat D S *ᵥ theta0 D S φ = ycVec D - colProj (Aof D S) *ᵥ ycVec D := by
    funext i
    rw [hφ]
    simp only [Pi.sub_apply, ycVec]
    rw [Zmat_theta0]
    ring
  have hr1 : ∑ i, (ycVec D - colProj (Aof D S) *ᵥ ycVec D) i = 0 := by
    simp only [Pi.sub_apply, Finset.sum_sub_distrib]
    rw [sum_ycVec hn D, hφ, sum_Aof_mulVec hn D S φ, sub_zero]
  have hproj : colProj (Zmat D S) *ᵥ yraw D = Zmat D S *ᵥ theta0 D S φ := by
    apply colProj_mulVec_eq_of_orth
    intro θ
    rw [hres]
    exact dot_Zmat_eq_zero D S hd _ hr1 (colProj_orth (Aof D S) (ycVec D)) θ
  unfold rssRaw
  rw [hproj, hres]

/-- `RSS_T ≤ RSS_S` for `S ⊆ T`. -/
theorem rssRaw_antitone {n k : ℕ} (hn : 1 ≤ n) (D : Data n k) {S T : Finset (Fin k)} (hST : S ⊆ T)
    (hd : ∀ j ∈ T, 0 < dcol D j) : rssRaw D T ≤ rssRaw D S := by
  have hdS : ∀ j ∈ S, 0 < dcol D j := fun j hj => hd j (hST hj)
  rw [← rssRaw_eq_proj_Zmat hn D S hdS, ← rssRaw_eq_proj_Zmat hn D T hd]
  obtain ⟨θ, hθ⟩ := colProj_mulVec_mem (Zmat D S) (yraw D)
  have he : Function.Injective (Option.map (inclSub hST)) :=
    Option.map_injective (inclSub_injective hST)
  have hsub : (Zmat D T).submatrix id (Option.map (inclSub hST)) = Zmat D S := by
    ext i o
    cases o <;> rfl
  have h := colProj_least_squares (Zmat D T) (yraw D) (padVec (Option.map (inclSub hST)) θ)
  rw [pad_mulVec he, hsub, ← hθ] at h
  exact h

/-- `RSS_S - RSS_T ≤ uᵀ P_{Z_T} u` whenever `y = Z_S c + u` and `S ⊆ T`. -/
theorem rssRaw_sub_le_proj_Zmat {n k : ℕ} (hn : 1 ≤ n) (D : Data n k) {S T : Finset (Fin k)}
    (hST : S ⊆ T) (hd : ∀ j ∈ T, 0 < dcol D j) (c : Option S → ℝ) (u : Fin n → ℝ)
    (hy : yraw D = Zmat D S *ᵥ c + u) :
    rssRaw D S - rssRaw D T ≤ u ⬝ᵥ (colProj (Zmat D T) *ᵥ u) := by
  have hdS : ∀ j ∈ S, 0 < dcol D j := fun j hj => hd j (hST hj)
  rw [← rssRaw_eq_proj_Zmat hn D S hdS, ← rssRaw_eq_proj_Zmat hn D T hd]
  have h1 := colProj_least_squares (Zmat D S) (yraw D) c
  have hu : yraw D - Zmat D S *ᵥ c = u := by
    rw [hy]
    abel
  rw [hu] at h1
  have he : Function.Injective (Option.map (inclSub hST)) :=
    Option.map_injective (inclSub_injective hST)
  have hsub : (Zmat D T).submatrix id (Option.map (inclSub hST)) = Zmat D S := by
    ext i o
    cases o <;> rfl
  have hy2 : yraw D = Zmat D T *ᵥ padVec (Option.map (inclSub hST)) c + u := by
    rw [pad_mulVec he, hsub]
    exact hy
  have hPy : colProj (Zmat D T) *ᵥ yraw D
      = Zmat D T *ᵥ padVec (Option.map (inclSub hST)) c + colProj (Zmat D T) *ᵥ u := by
    rw [hy2, Matrix.mulVec_add, colProj_mulVec_col]
  have hres : yraw D - colProj (Zmat D T) *ᵥ yraw D = u - colProj (Zmat D T) *ᵥ u := by
    rw [hPy, hy2]
    abel
  rw [hres]
  have hs := dot_self_split (Zmat D T) u
  have hp := dot_colProj (Zmat D T) u
  linarith

/-! ## Part (o): the posterior over models and the prior-weight ratio -/

/-- The constant `(2b₀)^{a₀} Γ(ν) / (π^{n/2} Γ(a₀))` of the marginal likelihood `m(S)`. -/
def mConst (n : ℕ) : ℝ :=
  (2 * b0) ^ a0 * Real.Gamma (nuPost n) / (Real.pi ^ ((n : ℝ) / 2) * Real.Gamma a0)

lemma mConst_pos (n : ℕ) : 0 < mConst n := by
  have h1 := b0_pos
  have h2 := a0_pos
  have h3 := Real.Gamma_pos_of_pos (nuPost_pos n)
  have h4 := Real.Gamma_pos_of_pos h2
  unfold mConst
  positivity

lemma mS_eq_mConst {n p : ℕ} (D : Data n p) (S : Finset (Fin p)) :
    mS D S = mConst n * (DS D S ^ (-(1 : ℝ) / 2) * (2 * b0 + QS D S) ^ (-(nuPost n))) := by
  unfold mS mConst
  ring

/-- The unnormalised model score `w(|S|) D_S^{-1/2} (2b₀ + Q_S)^{-ν}` of eq. `A3:post`. -/
def scoreW {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) : ℝ :=
  wPrior k S.card * DS D S ^ (-(1 : ℝ) / 2) * (2 * b0 + QS D S) ^ (-(nuPost n))

lemma postNum_model_eq {n p : ℕ} (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p))
    (hS : S ∈ Omega D) :
    postNum D (fun S' _ _ => S' = S) = ENNReal.ofReal (modelPrior D S * mS D S) := by
  classical
  unfold postNum
  rw [Finset.sum_eq_single S]
  · rw [← joint_lintegral hn D S]
    simp
  · intro S' _ hS'
    simp [hS']
  · intro h
    exact absurd hS h

lemma postModel_eq_general {n p : ℕ} (hn : 1 ≤ n) (D : Data n p) {S : Finset (Fin p)}
    (hS : S ∈ Omega D) :
    postModel D S = (modelPrior D S * mS D S) / ∑ S' ∈ Omega D, modelPrior D S' * mS D S' := by
  have hnn : ∀ S' : Finset (Fin p), 0 ≤ modelPrior D S' * mS D S' :=
    fun S' => mul_nonneg (modelPrior_nonneg D S') (mS_pos hn D S').le
  unfold postModel postProb
  rw [postNum_model_eq hn D S hS, postNum_univ_eq hn D,
    ← ENNReal.ofReal_sum_of_nonneg (fun S' _ => hnn S'), ENNReal.toReal_div,
    ENNReal.toReal_ofReal (hnn S), ENNReal.toReal_ofReal (Finset.sum_nonneg fun S' _ => hnn S')]

/-- **Eq. `A3:post`** (ratio form): for a regular data set,
`Π(S | Dₙ) = w(|S|) D_S^{-1/2}(2b₀+Q_S)^{-ν} / ∑_{S' ⊆ [k]} w(|S'|) D_{S'}^{-1/2}(2b₀+Q_{S'})^{-ν}`. -/
theorem postModel_eq_ratio {n k : ℕ} {D : Data n k} (h : IsRegular D) (S : Finset (Fin k)) :
    postModel D S = scoreW D S / ∑ S' : Finset (Fin k), scoreW D S' := by
  have hn : 1 ≤ n := by
    have := h.1
    omega
  have hΩ := isRegular_Omega h
  have hS : S ∈ Omega D := by
    rw [hΩ]
    exact Finset.mem_powerset.mpr (Finset.subset_univ S)
  have hK : 0 < mConst n / WK n k := div_pos (mConst_pos n) (WK_pos n k)
  have hfac : ∀ S' : Finset (Fin k),
      modelPrior D S' * mS D S' = (mConst n / WK n k) * scoreW D S' := by
    intro S'
    have hp : modelPrior D S' = wPrior k S'.card / WK n k := by
      unfold modelPrior
      rw [varpi_eq, isRegular_pret h]
    rw [hp, mS_eq_mConst]
    unfold scoreW
    ring
  rw [postModel_eq_general hn D hS, hΩ, Finset.powerset_univ]
  simp_rw [hfac]
  rw [← Finset.mul_sum, mul_div_mul_left _ _ hK.ne']

/-- `w(a)/w(b) ≤ C(2k-1, k)` for `a, b ≤ k` (numeric form). -/
lemma wPrior_ratio_le_choose_nat {k a b : ℕ} (hk : 1 ≤ k) (ha : a ≤ k) (hb : b ≤ k) :
    wPrior k a / wPrior k b ≤ (Nat.choose (2 * k - 1) k : ℝ) := by
  have hCa : (1 : ℝ) ≤ (Nat.choose (2 * k - 1) a : ℝ) := by
    have h1 : 1 ≤ Nat.choose (2 * k - 1) a := Nat.choose_pos (by omega : a ≤ 2 * k - 1)
    exact_mod_cast h1
  have hCbpos : (0 : ℝ) < (Nat.choose (2 * k - 1) b : ℝ) := by
    exact_mod_cast Nat.choose_pos (by omega : b ≤ 2 * k - 1)
  have hmid : Nat.choose (2 * k - 1) b ≤ Nat.choose (2 * k - 1) ((2 * k - 1) / 2) :=
    Nat.choose_le_middle b (2 * k - 1)
  have hsymm : Nat.choose (2 * k - 1) ((2 * k - 1) / 2) = Nat.choose (2 * k - 1) k := by
    have h1 : (2 * k - 1) / 2 = k - 1 := by omega
    rw [h1]
    exact Nat.choose_symm_of_eq_add (by omega)
  have hCb : (Nat.choose (2 * k - 1) b : ℝ) ≤ (Nat.choose (2 * k - 1) k : ℝ) := by
    exact_mod_cast hmid.trans hsymm.le
  have hCa0 : (Nat.choose (2 * k - 1) a : ℝ) ≠ 0 := (lt_of_lt_of_le one_pos hCa).ne'
  have hCb0 : (Nat.choose (2 * k - 1) b : ℝ) ≠ 0 := hCbpos.ne'
  have e : wPrior k a / wPrior k b
      = (Nat.choose (2 * k - 1) b : ℝ) / (Nat.choose (2 * k - 1) a : ℝ) := by
    unfold wPrior
    field_simp
  rw [e]
  exact (div_le_self hCbpos.le hCa).trans hCb

/-- `w(|S|)/w(|S'|) ≤ c_k := C(2k-1, k)` for `S, S' ⊆ [k]` (paper, Lemma `A3:F1`(o)). -/
theorem wPrior_ratio_le_choose {k : ℕ} (hk : 1 ≤ k) (S S' : Finset (Fin k)) :
    wPrior k S.card / wPrior k S'.card ≤ (Nat.choose (2 * k - 1) k : ℝ) := by
  have h1 : S.card ≤ k := by simpa using Finset.card_le_univ S
  have h2 : S'.card ≤ k := by simpa using Finset.card_le_univ S'
  exact wPrior_ratio_le_choose_nat hk h1 h2

/-- **Lemma `A3:F1`(o)**: exact ratio form of the posterior over models, and the bound `c_k` on prior-weight
ratios. -/
theorem lemma_F1_o {n k : ℕ} {D : Data n k} (h : IsRegular D) (hk : 2 ≤ k) :
    (∀ S : Finset (Fin k), postModel D S = scoreW D S / ∑ S' : Finset (Fin k), scoreW D S') ∧
    (∀ S S' : Finset (Fin k),
      wPrior k S.card / wPrior k S'.card ≤ (Nat.choose (2 * k - 1) k : ℝ)) :=
  ⟨postModel_eq_ratio h, wPrior_ratio_le_choose (by omega)⟩

/-! ## Part (i): `λ_min(G_S) ≥ 1` -/

/-- Rayleigh form of `G_S ⪰ I` for every `S ⊆ [k]`, from `λ_min(G_{[k]}) ≥ 1` by zero-padding. -/
lemma gram_rayleigh {n k : ℕ} (D : Data n k) (hk : 1 ≤ k)
    (hl : 1 ≤ lambdaMin (gram D Finset.univ)) (S : Finset (Fin k)) (w : S → ℝ) :
    1 * (w ⬝ᵥ w) ≤ w ⬝ᵥ (gram D S) *ᵥ w := by
  have : Nonempty (↥(Finset.univ : Finset (Fin k))) :=
    ⟨⟨⟨0, by omega⟩, Finset.mem_univ _⟩⟩
  have hHerm : (gram D Finset.univ).IsHermitian := by
    rw [gram_eq_Aof]
    exact isHermitian_gram _
  have hU := (le_lambdaMin_iff hHerm 1).mp hl
  have e := inclSub_injective (Finset.subset_univ S)
  have h := hU (padVec (inclSub (Finset.subset_univ S)) w)
  rw [pad_dot e, gram_eq_Aof, quad_G, pad_mulVec e] at h
  have hsub : (Aof D Finset.univ).submatrix id (inclSub (Finset.subset_univ S)) = Aof D S := rfl
  rw [hsub] at h
  rw [gram_eq_Aof, quad_G]
  exact h

/-- **Lemma `A3:F1`(i)**: `λ_min(G_S) ≥ 1` for every nonempty `S ⊆ [k]`. -/
theorem lemma_F1_i {n k : ℕ} {D : Data n k} (_h : IsRegular D) (hk : 2 ≤ k)
    (hl : 1 ≤ lambdaMin (gram D Finset.univ)) {S : Finset (Fin k)} (hS : S.Nonempty) :
    1 ≤ lambdaMin (gram D S) := by
  obtain ⟨x, hx⟩ := hS
  have : Nonempty ↥S := ⟨⟨x, hx⟩⟩
  have hHerm : (gram D S).IsHermitian := by
    rw [gram_eq_Aof]
    exact isHermitian_gram _
  exact (le_lambdaMin_iff hHerm 1).mpr (gram_rayleigh D (by omega) hl S)

/-! ## Part (ii): `log D_S` -/

lemma F1_half_le_f (n : ℕ) {l : ℝ} (hl : 1 ≤ l) :
    ((n : ℝ) + 1) / 2 ≤ (((n : ℝ) + 1) * l + 1) / (l + 1) := by
  rw [le_div_iff₀ (by linarith)]
  have h0 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  nlinarith [mul_nonneg (by linarith : (0 : ℝ) ≤ (n : ℝ) + 1) (sub_nonneg.mpr hl)]

lemma lemma_F1_ii_upper {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) :
    Real.log (DS D S) ≤ (S.card : ℝ) * Real.log ((n : ℝ) + 1) := by
  have hu : DS D S ≤ ((n : ℝ) + 1) ^ S.card := by
    have h := Dfac_le_pow_card n (Aof D S)
    rw [Fintype.card_coe] at h
    exact h
  have h2 := Real.log_le_log (DS_pos D S) hu
  rwa [Real.log_pow] at h2

lemma lemma_F1_ii_lower {n k : ℕ} (D : Data n k) (hk : 1 ≤ k)
    (hl : 1 ≤ lambdaMin (gram D Finset.univ)) (S : Finset (Fin k)) :
    (S.card : ℝ) * Real.log (((n : ℝ) + 1) / 2) ≤ Real.log (DS D S) := by
  have hr : ∀ w : S → ℝ, 1 * (w ⬝ᵥ w) ≤ w ⬝ᵥ ((Aof D S)ᵀ * Aof D S) *ᵥ w := by
    intro w
    rw [← gram_eq_Aof]
    exact gram_rayleigh D hk hl S w
  have hev : ∀ i, (1 : ℝ) ≤ (isHermitian_gram (Aof D S)).eigenvalues i :=
    le_eigenvalue_of_rayleigh (isHermitian_gram (Aof D S)) hr
  have hpos : (0 : ℝ) < ((n : ℝ) + 1) / 2 := by positivity
  have hprod : (((n : ℝ) + 1) / 2) ^ S.card ≤ DS D S := by
    unfold DS
    rw [Dfac_eq_prod]
    calc (((n : ℝ) + 1) / 2) ^ S.card = ∏ _i : S, (((n : ℝ) + 1) / 2) := by
          rw [Finset.prod_const, Finset.card_univ, Fintype.card_coe]
      _ ≤ _ := Finset.prod_le_prod₀ (fun i _ => hpos.le) (fun i _ => F1_half_le_f n (hev i))
  have h2 := Real.log_le_log (pow_pos hpos _) hprod
  rwa [Real.log_pow] at h2

/-- **Lemma `A3:F1`(ii)**: `|S| log((n+1)/2) ≤ log D_S ≤ |S| log(n+1)` for every `S ⊆ [k]`. -/
theorem lemma_F1_ii {n k : ℕ} {D : Data n k} (_h : IsRegular D) (hk : 2 ≤ k)
    (hl : 1 ≤ lambdaMin (gram D Finset.univ)) (S : Finset (Fin k)) :
    (S.card : ℝ) * Real.log (((n : ℝ) + 1) / 2) ≤ Real.log (DS D S) ∧
      Real.log (DS D S) ≤ (S.card : ℝ) * Real.log ((n : ℝ) + 1) :=
  ⟨lemma_F1_ii_lower D (by omega) hl S, lemma_F1_ii_upper D S⟩

/-! ## Part (iii): `RSS^std_S ≤ Q_S ≤ RSS^std_S + 2` -/

/-- `ỹᵀỹ = n - 1` when `s_y > 0` and `n ≥ 2`. -/
lemma ystd_dot_self {n k : ℕ} (D : Data n k) (hn : 2 ≤ n) (hs : 0 < sy D) :
    ystd D ⬝ᵥ ystd D = (n : ℝ) - 1 := by
  have hn1 : (0 : ℝ) < (n : ℝ) - 1 := by
    have : (2 : ℝ) ≤ n := by exact_mod_cast hn
    linarith
  have hn1' : (n : ℝ) - 1 ≠ 0 := hn1.ne'
  have hpos : 0 < (∑ i, (yraw D i - smean (yraw D)) ^ 2) / ((n : ℝ) - 1) := by
    have h0 : 0 < Real.sqrt ((∑ i, (yraw D i - smean (yraw D)) ^ 2) / ((n : ℝ) - 1)) := hs
    exact Real.sqrt_pos.mp h0
  have hsq : sy D ^ 2 = (∑ i, (yraw D i - smean (yraw D)) ^ 2) / ((n : ℝ) - 1) := by
    unfold sy ssd
    exact Real.sq_sqrt hpos.le
  have hs0 : (∑ i, (yraw D i - smean (yraw D)) ^ 2) ≠ 0 := by
    intro h0
    rw [h0, zero_div] at hpos
    exact lt_irrefl _ hpos
  have hsum : ystd D ⬝ᵥ ystd D = (∑ i, (yraw D i - smean (yraw D)) ^ 2) / sy D ^ 2 := by
    simp only [dotProduct, ystd, ybar]
    rw [Finset.sum_div]
    refine Finset.sum_congr rfl fun i _ => ?_
    ring
  rw [hsum, hsq]
  field_simp

/-- **Lemma `A3:F1`(iii)**: `RSS^std_S ≤ Q_S ≤ RSS^std_S + 2` for every `S ⊆ [k]`. -/
theorem lemma_F1_iii {n k : ℕ} {D : Data n k} (h : IsRegular D) (hk : 2 ≤ k)
    (hl : 1 ≤ lambdaMin (gram D Finset.univ)) (S : Finset (Fin k)) :
    rssStd D S ≤ QS D S ∧ QS D S ≤ rssStd D S + 2 := by
  have hn : 1 ≤ n := by
    have := h.1
    omega
  have hn2 : 2 ≤ n := by
    have := h.1
    omega
  have hY := ystd_dot_self D hn2 h.2.1
  unfold rssStd QS
  refine ⟨Qscore_ge_proj hn (Aof D S) (ystd D), ?_⟩
  have hGg : ∀ w : S → ℝ, (1 : ℝ) * (w ⬝ᵥ w) ≤ w ⬝ᵥ ((Aof D S)ᵀ * Aof D S) *ᵥ w := by
    intro w
    rw [← gram_eq_Aof]
    exact gram_rayleigh D (by omega) hl S w
  have hq := forms_of_loewner (one_sub_Msmooth_le_of_gram hn one_pos (Aof D S) hGg) (ystd D)
  rw [← Qscore_eq_dot] at hq
  simp only [add_mulVec, smul_mulVec, dotProduct_add, dotProduct_smul, sub_mulVec, one_mulVec,
    dotProduct_sub, smul_eq_mul] at hq
  have hs := dot_self_split (Aof D S) (ystd D)
  have hP := dot_colProj (Aof D S) (ystd D)
  have h0 := dot_self_nonneg' (ystd D - colProj (Aof D S) *ᵥ ystd D)
  rw [hP] at hq
  have hqle : (colProj (Aof D S) *ᵥ ystd D) ⬝ᵥ (colProj (Aof D S) *ᵥ ystd D) ≤ (n : ℝ) - 1 := by
    linarith
  have hn1 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  have hγ : 1 / ((n : ℝ) + 1) * (1 + 1 / 1)
      * ((colProj (Aof D S) *ᵥ ystd D) ⬝ᵥ (colProj (Aof D S) *ᵥ ystd D)) ≤ 2 := by
    have e : 1 / ((n : ℝ) + 1) * (1 + 1 / 1)
        * ((colProj (Aof D S) *ᵥ ystd D) ⬝ᵥ (colProj (Aof D S) *ᵥ ystd D))
        = 2 * ((colProj (Aof D S) *ᵥ ystd D) ⬝ᵥ (colProj (Aof D S) *ᵥ ystd D)) / ((n : ℝ) + 1) := by
      ring
    rw [e, div_le_iff₀ hn1]
    linarith
  linarith

end SmcBvs.ThmM
