import SmcBvs.ThmS.Reduce
import SmcBvs.Dist.Dist1.Prod
import SmcBvs.Dist.Dist1.Meas
import SmcBvs.Dist.Dist1.Noise
import SmcBvs.Dist.LemmaX.NoiseAux2
import SmcBvs.Design.B2

/-!
# Theorem 5, Lemma `A7:improve`: noise units (C.3) and the noise parts (c), (d) of the good event (C.4)

Paper: `Manuscript/jrssb_draft/appendix/A7_thm5.tex`, step (C.3) "Noise units" (l.485–497), items (c), (d) of
(C.4) "The good event" (l.499–515), fact (E5) (l.368).

**Noise in noise units, read off the data.** For a truth `tr` (Theorem 2's objects) the noise of row `i`, in units of
`σ*`, is `noiseU tr n D i = (yʳᵢ − α* − xᵢᵀβ*)/σ*`, and `η = etaVec tr n D = C (ε/σ*)` is its centred version
(`C` the centring projection). Both are functions of the data set `D` and the truth, so every event of (C.4)
is an event of `D`.

**The data law as design × unit noise** (`law_eq_map`, `law_apply`): under A1 the map
`Ψ (X, e) = rows (Xᵢ, α* + Xᵢᵀβ* + σ* eᵢ)` is a measurable equivalence carrying
`(Pₓ)^{⊗n} ⊗ N(0, I_n)` to the data law, with `designOf (Ψ z) = z.1` and `noiseU (Ψ z) = z.2`. This is
"given the design, `ε/σ*` is a standard Gaussian vector independent of it" (A1), on **all** sets.

* (C.3) `kappa_smul_ystd`: `κ y = μ + η` with `μ = X t` (`X = Xmat D`, `t = tCoef`, supported on `S₀`),
  `tCoef_sq`: `t_j² = b_j² ŝ_j² / Var(x_j)`, `ytilde_dot`: `‖κ y‖² = κ²(n−1)`, `Qscore_ytilde`:
  `Q̃_S = κ² Q_S`; `nonconst_ae`: the response is non-constant almost surely.
* (C.4)(c) `eta_norm_tail`: `P(n + √n log n < ‖η‖²) ≤ 2/log² n` once `log n ≥ 16` (route: `LX.tail_N1` at
  `t = log n`, as noted in `REUSE_INVENTORY.md`, instead of Chebyshev; same event, same bound).
* (C.4)(d) `union_dir_le`: for any finite family of design-measurable directions, each a unit vector `⊥ 𝟙` or
  zero, `P(∃ k, τ < |h_k(X)ᵀη|) ≤ 2 |family| e^{−τ²/2}` (union bound given the design, (E5)).
  The concrete families of the paper: `hDir X S j = unitDir((I − P_S) x_j)`, `gDir tr n X S = unitDir((I − P_S) μ)`
  with `P_S = gramProj (X_S)` the inverse-Gram projection (measurable in the design, `= colProj (X_S)` whenever
  `det (X_Sᵀ X_S) ≠ 0`, `gramProj_eq_colProj`); the index set `Qidx S₀ u` of pairs `(S, j)` with
  `|Qidx| ≤ s 2ˢ (u+1) pᵘ` (`card_Qidx_le`); `dirs_tail` (all `2|𝒬|` directions at `τ_n`, failure `≤ 2/log n`);
  `tauSq_le` (`τ_n² ≤ 2u log(p√n)` for `n` large).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Matrix Finset

namespace SmcBvs
namespace T5

variable {n p : ℕ}

/-! ## Noise units -/

/-- The (raw) design part `(xᵢ)ᵢ` of a data set. -/
def designOf (D : Data n p) : Fin n → Fin p → ℝ := fun i => (D i).1

/-- The noise of the data set in units of `σ*`: `(yʳᵢ − α* − xᵢᵀβ*)/σ*` (paper: `ε/σ*`). -/
def noiseU (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) : Fin n → ℝ :=
  fun i => (yraw D i - tr.α n - ∑ j, (D i).1 j * tr.β n j) / tr.σ n

/-- `η = C ε / σ*`, the centred noise in noise units (paper (C.3)). -/
def etaVec (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) : Fin n → ℝ := LX.eC (noiseU tr n D)

/-- `t_j = ŝ_j β*_j / σ*` (paper (C.3); `ŝ_j = dcol D j`). -/
def tCoef (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) : Fin (tr.p n) → ℝ :=
  fun j => dcol D j * tr.β n j / tr.σ n

/-- `κ = ŝ_y / σ*` (paper (C.3)). -/
def kappa (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) : ℝ := sy D / tr.σ n

/-- `μ = X_{S₀} t = X t` (paper (C.3); `t` vanishes off `S₀`). -/
def muSig (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) : Fin n → ℝ := Xmat D *ᵥ tCoef tr n D

/-! ## The data law as design × unit noise -/

/-- `D ↦ affineY a c D` as a measurable equivalence (`c ≠ 0`). -/
def affEquiv (a c : ℝ) (hc : c ≠ 0) : Data n p ≃ᵐ Data n p where
  toFun := affineY a c
  invFun := scaleY a c
  left_inv D := by
    funext i
    simp only [scaleY, affineY]
    ext <;> simp [hc]
  right_inv D := affineY_scaleY hc a D
  measurable_toFun := by
    show Measurable (affineY (n := n) (p := p) a c)
    unfold affineY; fun_prop
  measurable_invFun := by
    show Measurable (scaleY (n := n) (p := p) a c)
    unfold scaleY; fun_prop

/-- `Ψ (X, e) = rows (Xᵢ, α* + Xᵢᵀβ* + σ* eᵢ)`. -/
def dataEquiv (tr : TruthSeq) (n : ℕ) (hσ : 0 < tr.σ n) :
    ((Fin n → Fin (tr.p n) → ℝ) × (Fin n → ℝ)) ≃ᵐ Data n (tr.p n) :=
  (D1.noiseEquiv (n := n) ((TS.PD.red tr).β n)).trans (affEquiv (tr.α n) (tr.σ n) hσ.ne')

/-- The product law `(Pₓ)^{⊗n} ⊗ N(0, I_n)` of (design, unit noise). -/
abbrev desNoiseLaw (tr : TruthSeq) (n : ℕ) : Measure ((Fin n → Fin (tr.p n) → ℝ) × (Fin n → ℝ)) :=
  (Measure.pi fun _ : Fin n => tr.Px n).prod (stdGaussPi n)

lemma dataEquiv_apply (tr : TruthSeq) (n : ℕ) (hσ : 0 < tr.σ n)
    (z : (Fin n → Fin (tr.p n) → ℝ) × (Fin n → ℝ)) :
    dataEquiv tr n hσ z = affineY (tr.α n) (tr.σ n) (noiseData z.1 ((TS.PD.red tr).β n) z.2) := rfl

lemma designOf_dataEquiv (tr : TruthSeq) (n : ℕ) (hσ : 0 < tr.σ n)
    (z : (Fin n → Fin (tr.p n) → ℝ) × (Fin n → ℝ)) : designOf (dataEquiv tr n hσ z) = z.1 := rfl

lemma noiseU_dataEquiv (tr : TruthSeq) (n : ℕ) (hσ : 0 < tr.σ n)
    (z : (Fin n → Fin (tr.p n) → ℝ) × (Fin n → ℝ)) : noiseU tr n (dataEquiv tr n hσ z) = z.2 := by
  funext i
  have hβ : (TS.PD.red tr).β n = fun j => tr.β n j / tr.σ n := rfl
  rw [dataEquiv_apply, hβ]
  simp only [noiseU, yraw, affineY, noiseData]
  have hs : tr.σ n * ∑ j, z.1 i j * (tr.β n j / tr.σ n) = ∑ j, z.1 i j * tr.β n j := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun j _ => by field_simp
  rw [div_eq_iff hσ.ne']
  linear_combination hs

lemma dataEquiv_symm_apply (tr : TruthSeq) (n : ℕ) (hσ : 0 < tr.σ n) (D : Data n (tr.p n)) :
    (dataEquiv tr n hσ).symm D = (designOf D, noiseU tr n D) := by
  have h := (dataEquiv tr n hσ).apply_symm_apply D
  set z := (dataEquiv tr n hσ).symm D
  rw [← h, designOf_dataEquiv, noiseU_dataEquiv]

/-- **A1 as design × unit noise.** The data law is the image of `(Pₓ)^{⊗n} ⊗ N(0, I_n)` under `Ψ`. -/
theorem law_eq_map {tr : TruthSeq} {P : ∀ n, Measure (Data n (tr.p n))} (hGL : GaussianLinearModel tr P)
    (n : ℕ) : P n = (desNoiseLaw tr n).map (dataEquiv tr n (hGL.σ_pos n)) := by
  have hσ := hGL.σ_pos n
  rw [hGL.law n]
  have hA : Measurable (affineY (n := n) (p := tr.p n) (tr.α n) (tr.σ n)) :=
    (affEquiv (n := n) (p := tr.p n) (tr.α n) (tr.σ n) hσ.ne').measurable
  have h1 := TS.PD.iidLaw_red_eq tr hσ
  have h2 := D1.iidLaw_eq_map (TS.PD.red tr) n (TS.PD.red_α tr n) (TS.PD.red_σ tr hσ)
  have h3 : tr.iidLaw n =
      ((tr.iidLaw n).map (scaleY (tr.α n) (tr.σ n))).map (affineY (tr.α n) (tr.σ n)) := by
    rw [Measure.map_map hA (TS.PD.measurable_scaleY _ _)]
    have : affineY (tr.α n) (tr.σ n) ∘ scaleY (tr.α n) (tr.σ n) = (id : Data n (tr.p n) → Data n (tr.p n)) := by
      funext D; exact affineY_scaleY hσ.ne' _ D
    rw [this, Measure.map_id]
  refine h3.trans ?_
  rw [h1, h2]
  exact Measure.map_map hA (D1.noiseEquiv (n := n) ((TS.PD.red tr).β n)).measurable

/-- **Events of (design, noise in noise units)**, on all sets: `P(D : (X(D), ε(D)/σ*) ∈ E) = (Pₓ^{⊗n} ⊗ N(0,I))(E)`. -/
theorem law_apply {tr : TruthSeq} {P : ∀ n, Measure (Data n (tr.p n))} (hGL : GaussianLinearModel tr P)
    (n : ℕ) (E : Set ((Fin n → Fin (tr.p n) → ℝ) × (Fin n → ℝ))) :
    P n {D | (designOf D, noiseU tr n D) ∈ E} = desNoiseLaw tr n E := by
  rw [law_eq_map hGL n, MeasurableEquiv.map_apply]
  congr 1
  ext z
  simp only [Set.mem_preimage, Set.mem_ofPred_eq, designOf_dataEquiv, noiseU_dataEquiv]

lemma measurable_designOf : Measurable (designOf (n := n) (p := p)) := by
  unfold designOf; fun_prop

lemma measurable_noiseU (tr : TruthSeq) (n : ℕ) : Measurable (noiseU tr n) := by
  refine measurable_pi_iff.mpr fun i => ?_
  refine (((D1.meas_yraw i).sub measurable_const).sub (Finset.measurable_sum _ fun j _ => ?_)).div_const _
  exact (D1.meas_xcol i j).mul_const _

lemma measurable_etaVec (tr : TruthSeq) (n : ℕ) : Measurable (etaVec tr n) := by
  have h := measurable_noiseU tr n
  refine measurable_pi_iff.mpr fun i => ?_
  unfold etaVec LX.eC
  exact ((measurable_pi_apply i).comp h).sub
    ((Finset.measurable_sum _ fun k _ => (measurable_pi_apply k).comp h).div_const _)

/-! ## (C.3) Noise units: deterministic identities -/

lemma tCoef_eq_zero_of_not_mem (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) {j : Fin (tr.p n)}
    (hj : j ∉ tr.S0 n) : tCoef tr n D j = 0 := by
  have hβ : tr.β n j = 0 := by
    by_contra h
    exact hj (by simp [TruthSeq.S0, h])
  simp [tCoef, hβ]

/-- `μ = C Xʳ β* / σ*` when the columns of `S₀` are not constant. -/
lemma muSig_eq (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) (hd : ∀ j ∈ tr.S0 n, dcol D j ≠ 0) :
    muSig tr n D = (tr.σ n)⁻¹ • muVec D (tr.β n) := by
  funext i
  simp only [muSig, Pi.smul_apply, smul_eq_mul, Matrix.mulVec, dotProduct, Xmat, Matrix.of_apply, muVec]
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  by_cases hj : j ∈ tr.S0 n
  · have h0 := hd j hj
    simp only [tCoef, Xstd]
    field_simp
  · have hβ : tr.β n j = 0 := by
      by_contra h
      exact hj (by simp [TruthSeq.S0, h])
    simp [tCoef, hβ]

/-- `∑ᵢ ηᵢ = 0`. -/
lemma sum_eC (ε : Fin n → ℝ) : ∑ i, LX.eC ε i = 0 := by
  rcases Nat.eq_zero_or_pos n with h | h
  · subst h; simp
  · have hn' : (n : ℝ) ≠ 0 := by positivity
    unfold LX.eC
    rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
      mul_div_cancel₀ _ hn', sub_self]

lemma sum_etaVec (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) : ∑ i, etaVec tr n D i = 0 :=
  sum_eC _

/-- `(Cε)ᵀ w = εᵀ w` for `w ⊥ 𝟙`. -/
lemma eC_dot_of_sum (ε w : Fin n → ℝ) (hw : ∑ i, w i = 0) : LX.eC ε ⬝ᵥ w = ε ⬝ᵥ w := by
  have h : LX.eC ε = ε - ((∑ k, ε k) / n) • (fun _ => (1 : ℝ)) := by funext i; simp [LX.eC]
  rw [h, sub_dotProduct, smul_dotProduct]
  have : (fun _ : Fin n => (1 : ℝ)) ⬝ᵥ w = 0 := by simpa [dotProduct] using hw
  rw [this]; simp

/-- **(C.3)** `ỹ := κ y = μ + η`. -/
theorem kappa_smul_ystd (tr : TruthSeq) (n : ℕ) (hn : 1 ≤ n) (hσ : tr.σ n ≠ 0) (D : Data n (tr.p n))
    (hd : ∀ j ∈ tr.S0 n, dcol D j ≠ 0) :
    kappa tr n D • ystd D = muSig tr n D + etaVec tr n D := by
  have hn' : (n : ℝ) ≠ 0 := by have : (1 : ℝ) ≤ n := by exact_mod_cast hn
                               positivity
  have hD : D = noiseData (designOf D) (tr.β n) (fun i => tr.σ n * noiseU tr n D i + tr.α n) := by
    funext i
    refine Prod.ext rfl ?_
    simp only [noiseData, designOf, noiseU, yraw]
    field_simp
    ring
  have hyc : LX.ycen D = fun i => muVec D (tr.β n) i + tr.σ n * etaVec tr n D i := by
    have h := LX.ycen_noise (designOf D) (tr.β n) (fun i => tr.σ n * noiseU tr n D i + tr.α n)
    rw [← hD] at h
    rw [h]
    funext i
    congr 1
    simp only [etaVec, LX.eC]
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      nsmul_eq_mul]
    field_simp
    ring
  have hk : kappa tr n D • ystd D = (tr.σ n)⁻¹ • LX.ycen D := by
    funext i
    simp only [Pi.smul_apply, smul_eq_mul, kappa, ystd, LX.ycen]
    by_cases h0 : sy D = 0
    · have := congrFun (LX.ycen_eq_zero_of_sy hn D h0) i
      simp only [LX.ycen, Pi.zero_apply] at this
      rw [h0, this]; simp
    · field_simp
  rw [hk, hyc, muSig_eq tr n D hd]
  funext i
  simp only [Pi.smul_apply, Pi.add_apply, smul_eq_mul]
  rw [mul_add, ← mul_assoc, inv_mul_cancel₀ hσ, one_mul]

/-- **(C.3)** `t_j² = b_j² ŝ_j² / Var(x_j)` (`Var(x_j) ≠ 0`). -/
theorem tCoef_sq (tr : TruthSeq) (n : ℕ) (hσ : tr.σ n ≠ 0) (D : Data n (tr.p n)) (j : Fin (tr.p n))
    (hvar : tr.var n j ≠ 0) :
    tCoef tr n D j ^ 2 = tr.beff n j ^ 2 * dcol D j ^ 2 / tr.var n j := by
  have hv : 0 ≤ tr.var n j := variance_nonneg _ _
  have hsd : tr.sd n j ^ 2 = tr.var n j := Real.sq_sqrt hv
  have hb : tr.beff n j ^ 2 = tr.β n j ^ 2 * tr.var n j / tr.σ n ^ 2 := by
    unfold TruthSeq.beff
    rw [div_pow, mul_pow, sq_abs, hsd]
  rw [hb]
  unfold tCoef
  field_simp

/-- **(C.3)** `‖ỹ‖² = κ²(n − 1)`. -/
theorem ytilde_dot (tr : TruthSeq) (n : ℕ) (hn : 2 ≤ n) (D : Data n (tr.p n)) :
    (kappa tr n D • ystd D) ⬝ᵥ (kappa tr n D • ystd D) = kappa tr n D ^ 2 * ((n : ℝ) - 1) := by
  have hne : (n : ℝ) - 1 ≠ 0 := by
    have : (2 : ℝ) ≤ n := by exact_mod_cast hn
    linarith
  rw [smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul, ← mul_assoc, ← sq]
  by_cases h0 : sy D = 0
  · simp [kappa, h0]
  · congr 1
    have hy : ystd D = (sy D)⁻¹ • LX.ycen D := by
      funext i; simp [ystd, LX.ycen, div_eq_inv_mul]
    rw [hy, smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul]
    have h2 := LX.sy_sq_eq hn D
    have hc : LX.ycen D ⬝ᵥ LX.ycen D = sy D ^ 2 * ((n : ℝ) - 1) := by
      rw [h2, div_mul_cancel₀ _ hne]
    rw [hc]
    field_simp

/-- **(C.3)** `Q̃_S = κ² Q_S` (scores computed from `ỹ`). -/
theorem Qscore_ytilde (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) :
    Qscore n (Aof D S) (kappa tr n D • ystd D) = kappa tr n D ^ 2 * QS D S :=
  LX.Qscore_smul n (Aof D S) _ (ystd D)

/-- **(C.3)** The response is non-constant almost surely (`n ≥ 2`). -/
theorem const_null {tr : TruthSeq} {P : ∀ n, Measure (Data n (tr.p n))} (hGL : GaussianLinearModel tr P)
    {n : ℕ} (hn : 2 ≤ n) : P n {D | IsConstVec (yraw D)} = 0 := by
  have hσ := hGL.σ_pos n
  rw [law_eq_map hGL n, MeasurableEquiv.map_apply]
  have hpre : (dataEquiv tr n hσ) ⁻¹' {D | IsConstVec (yraw D)} =
      {z : (Fin n → Fin (tr.p n) → ℝ) × (Fin n → ℝ) |
        IsConstVec (yraw (noiseData z.1 ((TS.PD.red tr).β n) z.2))} := by
    ext z
    simp only [Set.mem_preimage, Set.mem_ofPred_eq, dataEquiv_apply, IsConstVec, yraw, affineY]
    refine forall₂_congr fun i k => ?_
    simp only [add_right_inj, mul_right_inj' hσ.ne']
  have hC : MeasurableSet {D : Data n (tr.p n) | IsConstVec (yraw D)} := by
    have : {D : Data n (tr.p n) | IsConstVec (yraw D)} = ⋂ i, ⋂ k, {D | yraw D i = yraw D k} := by
      ext D; simp [IsConstVec]
    rw [this]
    exact MeasurableSet.iInter fun i => MeasurableSet.iInter fun k =>
      measurableSet_eq_fun (D1.meas_yraw i) (D1.meas_yraw k)
  have hm : MeasurableSet {z : (Fin n → Fin (tr.p n) → ℝ) × (Fin n → ℝ) |
      IsConstVec (yraw (noiseData z.1 ((TS.PD.red tr).β n) z.2))} :=
    (D1.noiseEquiv (n := n) ((TS.PD.red tr).β n)).measurable hC
  rw [hpre]
  unfold desNoiseLaw
  rw [Measure.prod_apply hm]
  have h0 : ∀ X : Fin n → Fin (tr.p n) → ℝ, stdGaussPi n (Prod.mk X ⁻¹'
      {z : (Fin n → Fin (tr.p n) → ℝ) × (Fin n → ℝ) |
        IsConstVec (yraw (noiseData z.1 ((TS.PD.red tr).β n) z.2))}) = 0 :=
    fun X => D1.const_y_null hn X ((TS.PD.red tr).β n)
  simp only [h0, lintegral_zero]

theorem nonconst_ae {tr : TruthSeq} {P : ∀ n, Measure (Data n (tr.p n))} (hGL : GaussianLinearModel tr P)
    {n : ℕ} (hn : 2 ≤ n) : ∀ᵐ D ∂(P n), ¬ IsConstVec (yraw D) := by
  rw [ae_iff]
  simpa only [not_not] using const_null hGL hn

/-! ## (C.4)(c) The noise norm -/

/-- `log y ≤ y / e`. -/
lemma log_le_div_e {y : ℝ} (hy : 0 < y) : Real.log y ≤ y / Real.exp 1 := by
  have h := Real.log_le_sub_one_of_pos (div_pos hy (Real.exp_pos 1))
  rw [Real.log_div hy.ne' (Real.exp_pos 1).ne', Real.log_exp] at h
  linarith

/-- `log x ≤ √x`. -/
lemma log_le_sqrt {x : ℝ} (hx : 0 < x) : Real.log x ≤ Real.sqrt x := by
  have hs : 0 < Real.sqrt x := Real.sqrt_pos.2 hx
  have h1 := log_le_div_e hs
  have h2 : Real.log (Real.sqrt x) = Real.log x / 2 := Real.log_sqrt hx.le
  have he : 2 < Real.exp 1 := by have := Real.exp_one_gt_d9; linarith
  have h3 : Real.sqrt x / Real.exp 1 ≤ Real.sqrt x / 2 := div_le_div_of_nonneg_left hs.le two_pos he.le
  linarith

/-- `√L ≤ L/4` for `L ≥ 16`. -/
lemma sqrt_le_quarter {L : ℝ} (hL : 16 ≤ L) : Real.sqrt L ≤ L / 4 := by
  have hL0 : 0 ≤ L := by linarith
  have h4 : 4 ≤ Real.sqrt L := by
    rw [show (4 : ℝ) = Real.sqrt 16 by
      rw [show (16 : ℝ) = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
    exact Real.sqrt_le_sqrt hL
  have := Real.sq_sqrt hL0
  nlinarith

/-- **(C.4)(c)** `P(n + √n log n < ‖η‖²) ≤ 2/log² n` for `log n ≥ 16`. -/
theorem eta_norm_tail {tr : TruthSeq} {P : ∀ n, Measure (Data n (tr.p n))} (hGL : GaussianLinearModel tr P)
    {n : ℕ} (hL : 16 ≤ Real.log n) :
    P n {D | (n : ℝ) + Real.sqrt n * Real.log n < etaVec tr n D ⬝ᵥ etaVec tr n D}
      ≤ ENNReal.ofReal (2 / Real.log n ^ 2) := by
  have hnpos : (0 : ℝ) < n := by
    rcases Nat.eq_zero_or_pos n with h | h
    · subst h; norm_num at hL
    · exact_mod_cast h
  have hn17 : (17 : ℝ) ≤ n := by have := Real.log_le_sub_one_of_pos hnpos; linarith
  have hn2 : 2 ≤ n := by exact_mod_cast (show (2 : ℝ) ≤ n by linarith)
  set L := Real.log n with hLdef
  have hL0 : 0 ≤ L := by linarith
  have hsL := sqrt_le_quarter hL
  have hsn : 4 ≤ Real.sqrt n := by
    rw [show (4 : ℝ) = Real.sqrt 16 by
      rw [show (16 : ℝ) = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
    exact Real.sqrt_le_sqrt (by linarith)
  have h1 : Real.sqrt (((n : ℝ) - 1) * L) ≤ Real.sqrt n * Real.sqrt L := by
    rw [← Real.sqrt_mul hnpos.le]; exact Real.sqrt_le_sqrt (by nlinarith)
  have hthr : 2 * Real.sqrt (((n : ℝ) - 1) * L) + 2 * L ≤ Real.sqrt n * L := by
    nlinarith [mul_nonneg (Real.sqrt_nonneg (n : ℝ)) (sub_nonneg.2 hsL),
      mul_nonneg (sub_nonneg.2 hsn) hL0]
  set B : Set (Fin n → ℝ) := {e | ¬ (|(LX.eC e ⬝ᵥ LX.eC e) - ((n : ℝ) - 1)|
      ≤ 2 * Real.sqrt (((n : ℝ) - 1) * L) + 2 * L)} with hB
  have hsub : {D : Data n (tr.p n) | (n : ℝ) + Real.sqrt n * L < etaVec tr n D ⬝ᵥ etaVec tr n D} ⊆
      {D | (designOf D, noiseU tr n D) ∈ (Set.univ : Set (Fin n → Fin (tr.p n) → ℝ)) ×ˢ B} := by
    intro D hD
    simp only [Set.mem_ofPred_eq] at hD
    simp only [Set.mem_ofPred_eq, Set.mem_prod, Set.mem_univ, true_and, hB, not_le]
    have hη : etaVec tr n D ⬝ᵥ etaVec tr n D = LX.eC (noiseU tr n D) ⬝ᵥ LX.eC (noiseU tr n D) := rfl
    rw [← hη]
    rw [lt_abs]; left; linarith
  have htail := LX.tail_N1 hn2 (t := L) (by linarith)
  have hLn : L ≤ Real.sqrt n := log_le_sqrt hnpos
  have hL2 : L ^ 2 ≤ n := by
    have := pow_le_pow_left₀ hL0 hLn 2
    rwa [Real.sq_sqrt hnpos.le] at this
  have hexp : Real.exp (-L) = (n : ℝ)⁻¹ := by rw [Real.exp_neg, hLdef, Real.exp_log hnpos]
  calc P n {D | (n : ℝ) + Real.sqrt n * L < etaVec tr n D ⬝ᵥ etaVec tr n D}
      ≤ P n {D | (designOf D, noiseU tr n D) ∈ (Set.univ : Set (Fin n → Fin (tr.p n) → ℝ)) ×ˢ B} :=
        measure_mono hsub
    _ = desNoiseLaw tr n ((Set.univ : Set (Fin n → Fin (tr.p n) → ℝ)) ×ˢ B) := law_apply hGL n _
    _ = stdGaussPi n B := by unfold desNoiseLaw; rw [Measure.prod_prod, measure_univ, one_mul]
    _ ≤ ENNReal.ofReal (2 * Real.exp (-L)) := htail
    _ ≤ ENNReal.ofReal (2 / L ^ 2) := by
        refine ENNReal.ofReal_le_ofReal ?_
        rw [hexp]
        have hLp : 0 < L ^ 2 := by positivity
        rw [div_eq_mul_inv]
        exact mul_le_mul_of_nonneg_left (inv_anti₀ hLp hL2) (by norm_num)

/-! ## (C.4)(d) Noise directions: the generic union bound given the design -/

/-- (E5) for a unit vector: `N(0,1)(τ < |·|) ≤ 2 e^{−τ²/2}` for the law of `hᵀe`, `e ∼ N(0, I)`. -/
lemma dir_tail_fixed {h : Fin n → ℝ} (hh : h = 0 ∨ h ⬝ᵥ h = 1) {τ : ℝ} (hτ : 0 ≤ τ) :
    stdGaussPi n {e | τ < |h ⬝ᵥ e|} ≤ ENNReal.ofReal (2 * Real.exp (-(τ ^ 2) / 2)) := by
  rcases hh with h0 | h1
  · subst h0
    have : {e : Fin n → ℝ | τ < |(0 : Fin n → ℝ) ⬝ᵥ e|} = ∅ := by
      ext e
      simp only [zero_dotProduct, abs_zero, Set.mem_ofPred_eq, Set.mem_empty_iff_false, iff_false, not_lt]
      exact hτ
    rw [this, measure_empty]; exact zero_le
  · have hmeas : Measurable (fun z : Fin n → ℝ => h ⬝ᵥ z) := by
      show Measurable fun z : Fin n → ℝ => ∑ i, h i * z i
      exact Finset.measurable_sum _ fun i _ => (measurable_pi_apply i).const_mul _
    have hS : MeasurableSet {x : ℝ | τ ≤ |x|} := measurableSet_le measurable_const continuous_abs.measurable
    have hv : NNReal.mk (h ⬝ᵥ h) (dotProduct_self_nonneg' h) ≠ 0 := by
      intro hc
      have := congrArg (fun r : NNReal => (r : ℝ)) hc
      simp [h1] at this
    calc stdGaussPi n {e | τ < |h ⬝ᵥ e|}
        ≤ stdGaussPi n ((fun z => h ⬝ᵥ z) ⁻¹' {x | τ ≤ |x|}) := measure_mono fun e (he : τ < |h ⬝ᵥ e|) => show τ ≤ |h ⬝ᵥ e| from le_of_lt he
      _ = (stdGaussPi n).map (fun z => h ⬝ᵥ z) {x | τ ≤ |x|} := (Measure.map_apply hmeas hS).symm
      _ = gaussianReal 0 (NNReal.mk (h ⬝ᵥ h) (dotProduct_self_nonneg' h)) {x | τ ≤ |x|} := by
          rw [stdGaussPi_map_dotProduct]
      _ ≤ ENNReal.ofReal (2 * Real.exp (-(τ ^ 2) /
            (2 * ((NNReal.mk (h ⬝ᵥ h) (dotProduct_self_nonneg' h) : NNReal) : ℝ)))) :=
          gaussianReal_abs_ge_le hv hτ
      _ = ENNReal.ofReal (2 * Real.exp (-(τ ^ 2) / 2)) := by simp [h1]

/-- **(C.4)(d), generic.** A finite family `h_k`, `k ∈ K`, of measurable functions of the raw design, each value a
unit vector orthogonal to `𝟙` or zero ("left out"): `P(∃ k ∈ K, τ < |h_k(X)ᵀ η|) ≤ 2 |K| e^{−τ²/2}`. -/
theorem union_dir_le {tr : TruthSeq} {P : ∀ n, Measure (Data n (tr.p n))} (hGL : GaussianLinearModel tr P)
    (n : ℕ) {ι : Type*} (K : Finset ι) (h : ι → (Fin n → Fin (tr.p n) → ℝ) → (Fin n → ℝ))
    (hmeas : ∀ k ∈ K, Measurable (h k))
    (hdir : ∀ k ∈ K, ∀ X, h k X = 0 ∨ (h k X ⬝ᵥ h k X = 1 ∧ ∑ i, h k X i = 0))
    {τ : ℝ} (hτ : 0 ≤ τ) :
    P n {D | ∃ k ∈ K, τ < |h k (designOf D) ⬝ᵥ etaVec tr n D|}
      ≤ ENNReal.ofReal (2 * K.card * Real.exp (-(τ ^ 2) / 2)) := by
  classical
  set B : Set ((Fin n → Fin (tr.p n) → ℝ) × (Fin n → ℝ)) :=
    ⋃ k ∈ K, {z | τ < |h k z.1 ⬝ᵥ z.2|} with hB
  have hsub : {D | ∃ k ∈ K, τ < |h k (designOf D) ⬝ᵥ etaVec tr n D|} ⊆
      {D | (designOf D, noiseU tr n D) ∈ B} := by
    rintro D ⟨k, hk, hlt⟩
    simp only [Set.mem_ofPred_eq, hB, Set.mem_iUnion]
    refine ⟨k, hk, ?_⟩
    rcases hdir k hk (designOf D) with h0 | ⟨_, hs⟩
    · rw [h0] at hlt
      simp only [zero_dotProduct, abs_zero] at hlt
      linarith
    · have : h k (designOf D) ⬝ᵥ etaVec tr n D = h k (designOf D) ⬝ᵥ noiseU tr n D := by
        rw [etaVec, dotProduct_comm, eC_dot_of_sum _ _ hs, dotProduct_comm]
      rw [← this]; exact hlt
  have hBm : ∀ k ∈ K, MeasurableSet {z : (Fin n → Fin (tr.p n) → ℝ) × (Fin n → ℝ) |
      τ < |h k z.1 ⬝ᵥ z.2|} := by
    intro k hk
    have hf : Measurable fun z : (Fin n → Fin (tr.p n) → ℝ) × (Fin n → ℝ) => h k z.1 ⬝ᵥ z.2 := by
      show Measurable fun z : (Fin n → Fin (tr.p n) → ℝ) × (Fin n → ℝ) => ∑ i, h k z.1 i * z.2 i
      exact Finset.measurable_sum _ fun i _ =>
        ((measurable_pi_apply i).comp ((hmeas k hk).comp measurable_fst)).mul
          ((measurable_pi_apply i).comp measurable_snd)
    exact measurableSet_lt measurable_const (continuous_abs.measurable.comp hf)
  refine (measure_mono hsub).trans ?_
  rw [law_apply hGL n B]
  calc desNoiseLaw tr n B
      ≤ ∑ k ∈ K, desNoiseLaw tr n {z | τ < |h k z.1 ⬝ᵥ z.2|} := measure_biUnion_finset_le K _
    _ ≤ ∑ _k ∈ K, ENNReal.ofReal (2 * Real.exp (-(τ ^ 2) / 2)) := by
        refine Finset.sum_le_sum fun k hk => ?_
        unfold desNoiseLaw
        rw [Measure.prod_apply (hBm k hk)]
        calc ∫⁻ X, stdGaussPi n (Prod.mk X ⁻¹' {z : (Fin n → Fin (tr.p n) → ℝ) × (Fin n → ℝ) |
                τ < |h k z.1 ⬝ᵥ z.2|}) ∂(Measure.pi fun _ : Fin n => tr.Px n)
            ≤ ∫⁻ _X, ENNReal.ofReal (2 * Real.exp (-(τ ^ 2) / 2)) ∂(Measure.pi fun _ : Fin n => tr.Px n) :=
              lintegral_mono fun X => dir_tail_fixed ((hdir k hk X).imp_right And.left) hτ
          _ = ENNReal.ofReal (2 * Real.exp (-(τ ^ 2) / 2)) := by simp
    _ = ENNReal.ofReal (2 * K.card * Real.exp (-(τ ^ 2) / 2)) := by
        rw [Finset.sum_const, nsmul_eq_mul, ← ENNReal.ofReal_natCast,
          ← ENNReal.ofReal_mul (Nat.cast_nonneg _)]
        congr 1; ring

/-! ## (C.4)(d) The two concrete direction families -/

/-- `v/‖v‖` (`0` for `v = 0`). -/
def unitDir (v : Fin n → ℝ) : Fin n → ℝ := (Real.sqrt (v ⬝ᵥ v))⁻¹ • v

/-- The inverse-Gram projection `A (AᵀA)⁻¹ Aᵀ` (`= 0` when `AᵀA` is singular). -/
def gramProj {κ : Type*} [Fintype κ] [DecidableEq κ] (A : Matrix (Fin n) κ ℝ) : Matrix (Fin n) (Fin n) ℝ :=
  A * (Aᵀ * A)⁻¹ * Aᵀ

/-- The standardised design `X` of the raw design (`Xmat (DX X)`; `= Xmat D` for `X = designOf D`). -/
abbrev Xs (X : Fin n → Fin p → ℝ) : Matrix (Fin n) (Fin p) ℝ := Xmat (DX X)

/-- `(I − P_S) v` with `P_S = gramProj (X_S)`. -/
def resid (X : Fin n → Fin p → ℝ) (S : Finset (Fin p)) (v : Fin n → ℝ) : Fin n → ℝ :=
  v - gramProj (colSub (Xs X) S) *ᵥ v

/-- `t` as a function of the raw design. -/
def tDes (tr : TruthSeq) (n : ℕ) (X : Fin n → Fin (tr.p n) → ℝ) : Fin (tr.p n) → ℝ :=
  fun j => dcol (DX X) j * tr.β n j / tr.σ n

/-- `μ = X t` as a function of the raw design. -/
def muDes (tr : TruthSeq) (n : ℕ) (X : Fin n → Fin (tr.p n) → ℝ) : Fin n → ℝ := Xs X *ᵥ tDes tr n X

/-- `h_{S,j} = (I − P_S) x_j / ‖(I − P_S) x_j‖` (zero when the residual is zero). -/
def hDir (X : Fin n → Fin p → ℝ) (S : Finset (Fin p)) (j : Fin p) : Fin n → ℝ :=
  unitDir (resid X S (fun i => Xs X i j))

/-- `g_S = (I − P_S) μ / ‖(I − P_S) μ‖` (zero when the residual is zero). -/
def gDir (tr : TruthSeq) (n : ℕ) (X : Fin n → Fin (tr.p n) → ℝ) (S : Finset (Fin (tr.p n))) : Fin n → ℝ :=
  unitDir (resid X S (muDes tr n X))

lemma Xs_designOf (D : Data n p) : Xs (designOf D) = Xmat D := rfl

lemma muDes_designOf (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) :
    muDes tr n (designOf D) = muSig tr n D := rfl

lemma unitDir_cases (v : Fin n → ℝ) : unitDir v = 0 ∨ unitDir v ⬝ᵥ unitDir v = 1 := by
  by_cases hv : v ⬝ᵥ v = 0
  · left
    rw [dotProduct_self_eq_zero.1 hv]
    simp [unitDir]
  · right
    have hpos : 0 < v ⬝ᵥ v := lt_of_le_of_ne (dot_self_nonneg' v) (Ne.symm hv)
    unfold unitDir
    rw [smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul, ← mul_assoc, ← mul_inv,
      Real.mul_self_sqrt hpos.le, inv_mul_cancel₀ hv]

lemma sum_mulVec_centred {κ : Type*} [Fintype κ] (A : Matrix (Fin n) κ ℝ) (hA : ∀ a, ∑ i, A i a = 0)
    (w : κ → ℝ) : ∑ i, (A *ᵥ w) i = 0 := by
  simp only [Matrix.mulVec, dotProduct]
  rw [Finset.sum_comm]
  exact Finset.sum_eq_zero fun a _ => by rw [← Finset.sum_mul, hA a, zero_mul]

lemma sum_unitDir (v : Fin n → ℝ) (hv : ∑ i, v i = 0) : ∑ i, unitDir v i = 0 := by
  simp only [unitDir, Pi.smul_apply, smul_eq_mul, ← Finset.mul_sum, hv, mul_zero]

/-- The standardised columns are centred. -/
lemma Xs_col_sum (X : Fin n → Fin p → ℝ) (j : Fin p) : ∑ i, Xs X i j = 0 := by
  rcases Nat.eq_zero_or_pos n with h | h
  · subst h; simp
  · exact LX.sum_Xstd (DX X) h j

/-- On a nonsingular Gram matrix the inverse-Gram projection is the orthogonal projection `colProj`. -/
theorem gramProj_eq_colProj {κ : Type*} [Fintype κ] [DecidableEq κ] (A : Matrix (Fin n) κ ℝ)
    (h : (Aᵀ * A).det ≠ 0) : gramProj A = colProj A := by
  have hG : (Aᵀ * A) * (Aᵀ * A)⁻¹ = 1 := Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.2 h)
  have key : ∀ y, gramProj A *ᵥ y = colProj A *ᵥ y := by
    intro y
    set θ' : κ → ℝ := ((Aᵀ * A)⁻¹ * Aᵀ) *ᵥ y with hθ'
    have hP : gramProj A *ᵥ y = A *ᵥ θ' := by
      rw [hθ', Matrix.mulVec_mulVec, gramProj, Matrix.mul_assoc]
    have hres : Aᵀ *ᵥ (y - A *ᵥ θ') = 0 := by
      rw [Matrix.mulVec_sub, Matrix.mulVec_mulVec, hθ', Matrix.mulVec_mulVec, ← Matrix.mul_assoc, hG,
        Matrix.one_mul, sub_self]
    have horth : ∀ θ, (y - A *ᵥ θ') ⬝ᵥ (A *ᵥ θ) = 0 := by
      intro θ
      rw [dotProduct_mulVec, ← Matrix.mulVec_transpose, hres, zero_dotProduct]
    obtain ⟨θ'', h''⟩ := colProj_mulVec_mem A y
    have hc : ∀ θ, (y - colProj A *ᵥ y) ⬝ᵥ (A *ᵥ θ) = 0 := colProj_orth A y
    have e1 : colProj A *ᵥ y - gramProj A *ᵥ y = A *ᵥ (θ'' - θ') := by
      rw [Matrix.mulVec_sub, ← h'', ← hP]
    have e2 : colProj A *ᵥ y - gramProj A *ᵥ y = (y - A *ᵥ θ') - (y - colProj A *ᵥ y) := by
      rw [← hP]; abel
    have hdd : (colProj A *ᵥ y - gramProj A *ᵥ y) ⬝ᵥ (colProj A *ᵥ y - gramProj A *ᵥ y) = 0 := by
      calc (colProj A *ᵥ y - gramProj A *ᵥ y) ⬝ᵥ (colProj A *ᵥ y - gramProj A *ᵥ y)
          = (colProj A *ᵥ y - gramProj A *ᵥ y) ⬝ᵥ (A *ᵥ (θ'' - θ')) := by rw [← e1]
        _ = ((y - A *ᵥ θ') - (y - colProj A *ᵥ y)) ⬝ᵥ (A *ᵥ (θ'' - θ')) := by rw [← e2]
        _ = 0 := by rw [sub_dotProduct, horth, hc, sub_zero]
    exact (sub_eq_zero.1 (dotProduct_self_eq_zero.1 hdd)).symm
  ext i k
  have := congrFun (key (Pi.single k 1)) i
  rwa [Matrix.mulVec_single_one, Matrix.mulVec_single_one] at this

lemma sum_resid (X : Fin n → Fin p → ℝ) (S : Finset (Fin p)) (v : Fin n → ℝ) (hv : ∑ i, v i = 0) :
    ∑ i, resid X S v i = 0 := by
  have hA : ∀ a : S, ∑ i, colSub (Xs X) S i a = 0 := fun a => Xs_col_sum X a
  have e : gramProj (colSub (Xs X) S) *ᵥ v = colSub (Xs X) S *ᵥ
      ((((colSub (Xs X) S)ᵀ * colSub (Xs X) S)⁻¹ * (colSub (Xs X) S)ᵀ) *ᵥ v) := by
    rw [gramProj, Matrix.mulVec_mulVec, Matrix.mul_assoc]
  unfold resid
  rw [e]
  simp only [Pi.sub_apply, Finset.sum_sub_distrib, hv, sum_mulVec_centred _ hA, sub_zero]

section Meas

variable {β : Type*} [MeasurableSpace β]

lemma measurable_matMul {l m o : Type*} [Fintype m] {F : β → Matrix l m ℝ} {G : β → Matrix m o ℝ}
    (hF : Measurable F) (hG : Measurable G) : Measurable fun x => F x * G x :=
  Measurable.of_eval_matrix _ fun i k => by
    simp only [Matrix.mul_apply]
    exact Finset.measurable_sum _ fun j _ => hF.eval_matrix.mul hG.eval_matrix

lemma measurable_transpose' {l m : Type*} {F : β → Matrix l m ℝ} (hF : Measurable F) :
    Measurable fun x => (F x)ᵀ :=
  Measurable.of_eval_matrix _ fun i j => by
    simp only [Matrix.transpose_apply]
    exact hF.eval_matrix

lemma measurable_matInv {m : Type*} [Fintype m] [DecidableEq m] :
    Measurable fun M : Matrix m m ℝ => M⁻¹ := by
  have hdet : Measurable fun M : Matrix m m ℝ => M.det := (continuous_id.matrix_det).measurable
  have hadj : Measurable fun M : Matrix m m ℝ => M.adjugate := (continuous_id.matrix_adjugate).measurable
  refine Measurable.of_eval_matrix _ fun i j => ?_
  simp only [Matrix.inv_def, Ring.inverse_eq_inv, Matrix.smul_apply, smul_eq_mul]
  exact (measurable_inv.comp hdet).mul hadj.eval_matrix

lemma measurable_mulVec' {l m : Type*} [Fintype m] {F : β → Matrix l m ℝ} {v : β → m → ℝ}
    (hF : Measurable F) (hv : Measurable v) : Measurable fun x => F x *ᵥ v x := by
  refine measurable_pi_iff.mpr fun i => ?_
  simp only [Matrix.mulVec, dotProduct]
  exact Finset.measurable_sum _ fun j _ => hF.eval_matrix.mul ((measurable_pi_apply j).comp hv)

lemma measurable_unitDir' {v : β → Fin n → ℝ} (hv : Measurable v) : Measurable fun x => unitDir (v x) := by
  refine measurable_pi_iff.mpr fun i => ?_
  simp only [unitDir, Pi.smul_apply, smul_eq_mul, dotProduct]
  refine ((Finset.measurable_sum _ fun k _ => ?_).sqrt.inv).mul ((measurable_pi_apply i).comp hv)
  exact ((measurable_pi_apply k).comp hv).mul ((measurable_pi_apply k).comp hv)

lemma measurable_colSub' {l m : Type*} [Fintype l] [Fintype m] {F : β → Matrix l m ℝ} (hF : Measurable F)
    (S : Finset m) : Measurable fun x => colSub (F x) S :=
  Measurable.of_eval_matrix _ fun i a => by
    simp only [colSub, Matrix.submatrix_apply, id]
    exact hF.eval_matrix

end Meas

lemma measurable_gramProj {κ : Type*} [Fintype κ] [DecidableEq κ] :
    Measurable (fun A : Matrix (Fin n) κ ℝ => gramProj A) := by
  have h1 : Measurable fun A : Matrix (Fin n) κ ℝ => Aᵀ * A :=
    measurable_matMul (measurable_transpose' measurable_id) measurable_id
  have h2 : Measurable fun A : Matrix (Fin n) κ ℝ => (Aᵀ * A)⁻¹ := measurable_matInv.comp h1
  have h3 : Measurable fun A : Matrix (Fin n) κ ℝ => A * (Aᵀ * A)⁻¹ := measurable_matMul measurable_id h2
  exact measurable_matMul h3 (measurable_transpose' measurable_id)

lemma measurable_DX : Measurable (DX : (Fin n → Fin p → ℝ) → Data n p) := by
  unfold DX; fun_prop

lemma measurable_Xs : Measurable (fun X : Fin n → Fin p → ℝ => Xs X) :=
  Measurable.of_eval_matrix _ fun i j => (D1.meas_Xstd i j).comp measurable_DX

lemma measurable_resid {S : Finset (Fin p)} {v : (Fin n → Fin p → ℝ) → Fin n → ℝ} (hv : Measurable v) :
    Measurable fun X => resid X S (v X) := by
  have hA : Measurable fun X : Fin n → Fin p → ℝ => colSub (Xs X) S := measurable_colSub' measurable_Xs S
  have hP : Measurable fun X : Fin n → Fin p → ℝ => gramProj (colSub (Xs X) S) :=
    measurable_gramProj.comp hA
  refine measurable_pi_iff.mpr fun i => ?_
  simp only [resid, Pi.sub_apply]
  exact ((measurable_pi_apply i).comp hv).sub ((measurable_pi_apply i).comp (measurable_mulVec' hP hv))

lemma measurable_hDir (S : Finset (Fin p)) (j : Fin p) : Measurable (fun X : Fin n → Fin p → ℝ => hDir X S j) := by
  have hv : Measurable fun X : Fin n → Fin p → ℝ => (fun i => Xs X i j) :=
    measurable_pi_iff.mpr fun i => measurable_Xs.eval_matrix
  exact measurable_unitDir' (measurable_resid hv)

lemma measurable_tDes (tr : TruthSeq) (n : ℕ) : Measurable (tDes tr n) :=
  measurable_pi_iff.mpr fun j => (((D1.meas_dcol j).comp measurable_DX).mul_const _).div_const _

lemma measurable_muDes (tr : TruthSeq) (n : ℕ) : Measurable (muDes tr n) :=
  measurable_mulVec' measurable_Xs (measurable_tDes tr n)

lemma measurable_gDir (tr : TruthSeq) (n : ℕ) (S : Finset (Fin (tr.p n))) :
    Measurable (fun X : Fin n → Fin (tr.p n) → ℝ => gDir tr n X S) :=
  measurable_unitDir' (measurable_resid (measurable_muDes tr n))

lemma hDir_cases (X : Fin n → Fin p → ℝ) (S : Finset (Fin p)) (j : Fin p) :
    hDir X S j = 0 ∨ (hDir X S j ⬝ᵥ hDir X S j = 1 ∧ ∑ i, hDir X S j i = 0) := by
  rcases unitDir_cases (resid X S (fun i => Xs X i j)) with h | h
  · exact Or.inl h
  · exact Or.inr ⟨h, sum_unitDir _ (sum_resid X S _ (Xs_col_sum X j))⟩

lemma gDir_cases (tr : TruthSeq) (n : ℕ) (X : Fin n → Fin (tr.p n) → ℝ) (S : Finset (Fin (tr.p n))) :
    gDir tr n X S = 0 ∨ (gDir tr n X S ⬝ᵥ gDir tr n X S = 1 ∧ ∑ i, gDir tr n X S i = 0) := by
  rcases unitDir_cases (resid X S (muDes tr n X)) with h | h
  · exact Or.inl h
  · exact Or.inr ⟨h, sum_unitDir _ (sum_resid X S _
      (sum_mulVec_centred (Xs X) (fun a => Xs_col_sum X a) _))⟩

/-! ## (C.4)(d) The index set `𝒬_n` and the union bound at `τ_n` -/

/-- `𝒬 = {(A ∪ J, j) : A ⊊ S₀, J ∩ S₀ = ∅, |J| ≤ u, j ∈ S₀ \ A}`. -/
def Qidx (S0 : Finset (Fin p)) (u : ℕ) : Finset (Finset (Fin p) × Fin p) :=
  ((((S0.powerset.filter fun A => A ≠ S0) ×ˢ ((S0ᶜ).powerset.filter fun J => J.card ≤ u)) ×ˢ S0).filter
    fun x => x.2 ∉ x.1.1).image fun x => (x.1.1 ∪ x.1.2, x.2)

lemma mem_Qidx {S0 : Finset (Fin p)} {u : ℕ} {q : Finset (Fin p) × Fin p} :
    q ∈ Qidx S0 u ↔ ∃ A J : Finset (Fin p), A ⊂ S0 ∧ Disjoint J S0 ∧ J.card ≤ u ∧ q.1 = A ∪ J ∧
      q.2 ∈ S0 ∧ q.2 ∉ A := by
  unfold Qidx
  constructor
  · intro hq
    obtain ⟨⟨⟨A, J⟩, j⟩, hx, hfx⟩ := Finset.mem_image.1 hq
    obtain ⟨hx1, hjA⟩ := Finset.mem_filter.1 hx
    obtain ⟨hAJ, hj⟩ := Finset.mem_product.1 hx1
    obtain ⟨hA, hJ⟩ := Finset.mem_product.1 hAJ
    obtain ⟨hA1, hA2⟩ := Finset.mem_filter.1 hA
    obtain ⟨hJ1, hJ2⟩ := Finset.mem_filter.1 hJ
    rw [← hfx]
    exact ⟨A, J, Finset.ssubset_iff_subset_ne.2 ⟨Finset.mem_powerset.1 hA1, hA2⟩,
      Finset.disjoint_left.2 fun x hx hx0 => Finset.mem_compl.1 (Finset.mem_powerset.1 hJ1 hx) hx0,
      hJ2, rfl, hj, hjA⟩
  · rintro ⟨A, J, hA, hJ, hJu, hq1, hj, hjA⟩
    have hA' := Finset.ssubset_iff_subset_ne.1 hA
    refine Finset.mem_image.2 ⟨((A, J), q.2), Finset.mem_filter.2 ⟨Finset.mem_product.2
      ⟨Finset.mem_product.2 ⟨Finset.mem_filter.2 ⟨Finset.mem_powerset.2 hA'.1, hA'.2⟩,
        Finset.mem_filter.2 ⟨Finset.mem_powerset.2 fun x hx => Finset.mem_compl.2 (Finset.disjoint_left.1 hJ hx),
          hJu⟩⟩, hj⟩, hjA⟩, Prod.ext hq1.symm rfl⟩

/-- `|𝒬| ≤ s 2ˢ (u+1) pᵘ` (`|S₀| ≤ s`, `p ≥ 1`). -/
theorem card_Qidx_le {S0 : Finset (Fin p)} {s : ℕ} (hs : S0.card ≤ s) (u : ℕ) (hp : 1 ≤ p) :
    (Qidx S0 u).card ≤ s * 2 ^ s * (u + 1) * p ^ u := by
  have hA : (S0.powerset.filter fun A => A ≠ S0).card ≤ 2 ^ s :=
    (Finset.card_filter_le _ _).trans (by rw [Finset.card_powerset]; exact Nat.pow_le_pow_right two_pos hs)
  have hJ : ((S0ᶜ).powerset.filter fun J => J.card ≤ u).card ≤ (u + 1) * p ^ u := by
    have hsub : ((S0ᶜ).powerset.filter fun J => J.card ≤ u) ⊆
        (Finset.range (u + 1)).biUnion fun k => (S0ᶜ).powersetCard k := by
      intro J hJ
      obtain ⟨hJ1, hJ2⟩ := Finset.mem_filter.1 hJ
      exact Finset.mem_biUnion.2 ⟨J.card, Finset.mem_range.2 (Nat.lt_succ_of_le hJ2),
        Finset.mem_powersetCard.2 ⟨Finset.mem_powerset.1 hJ1, rfl⟩⟩
    refine (Finset.card_le_card hsub).trans (Finset.card_biUnion_le.trans ?_)
    have hm : (S0ᶜ).card ≤ p := (Finset.card_le_univ _).trans (by simp)
    calc ∑ k ∈ Finset.range (u + 1), ((S0ᶜ).powersetCard k).card
        ≤ ∑ _k ∈ Finset.range (u + 1), p ^ u := by
          refine Finset.sum_le_sum fun k hk => ?_
          rw [Finset.card_powersetCard]
          have hk' : k ≤ u := Nat.lt_succ_iff.1 (Finset.mem_range.1 hk)
          calc ((S0ᶜ).card).choose k ≤ (S0ᶜ).card ^ k := Nat.choose_le_pow _ _
            _ ≤ p ^ k := Nat.pow_le_pow_left hm k
            _ ≤ p ^ u := Nat.pow_le_pow_right hp hk'
      _ = (u + 1) * p ^ u := by simp
  unfold Qidx
  calc _ ≤ _ := Finset.card_image_le
    _ ≤ _ := Finset.card_filter_le _ _
    _ = (S0.powerset.filter fun A => A ≠ S0).card * ((S0ᶜ).powerset.filter fun J => J.card ≤ u).card *
          S0.card := by rw [Finset.card_product, Finset.card_product]
    _ ≤ 2 ^ s * ((u + 1) * p ^ u) * s := Nat.mul_le_mul (Nat.mul_le_mul hA hJ) hs
    _ = s * 2 ^ s * (u + 1) * p ^ u := by ring

/-- `τ_n² = 2 log(2|𝒬|) + 2 log log n`. -/
def tauSq (q : ℕ) (n : ℕ) : ℝ := 2 * Real.log (2 * q) + 2 * Real.log (Real.log n)

/-- **(C.4)(d) for the paper's families.** All `|h_{S,j}ᵀη|` and `|g_Sᵀη|`, `(S, j) ∈ Q`, are at most `τ`
off an event of probability `≤ 4|Q| e^{−τ²/2}`. -/
theorem dirs_union_le {tr : TruthSeq} {P : ∀ n, Measure (Data n (tr.p n))} (hGL : GaussianLinearModel tr P)
    (n : ℕ) (Q : Finset (Finset (Fin (tr.p n)) × Fin (tr.p n))) {τ : ℝ} (hτ : 0 ≤ τ) :
    P n {D | ∃ q ∈ Q, τ < |hDir (designOf D) q.1 q.2 ⬝ᵥ etaVec tr n D| ∨
        τ < |gDir tr n (designOf D) q.1 ⬝ᵥ etaVec tr n D|}
      ≤ ENNReal.ofReal (2 * (2 * Q.card) * Real.exp (-(τ ^ 2) / 2)) := by
  classical
  have key := union_dir_le hGL n (Q ×ˢ (Finset.univ : Finset Bool))
    (fun x X => cond x.2 (hDir X x.1.1 x.1.2) (gDir tr n X x.1.1))
    (fun x _ => by
      rcases x with ⟨⟨S, j⟩, _ | _⟩
      · exact measurable_gDir tr n S
      · exact measurable_hDir S j)
    (fun x _ X => by
      rcases x with ⟨⟨S, j⟩, _ | _⟩
      · exact gDir_cases tr n X S
      · exact hDir_cases X S j) hτ
  refine le_trans (measure_mono ?_) (key.trans (le_of_eq ?_))
  · rintro D ⟨q, hq, hA | hB⟩
    · exact ⟨(q, true), Finset.mem_product.2 ⟨hq, Finset.mem_univ _⟩, hA⟩
    · exact ⟨(q, false), Finset.mem_product.2 ⟨hq, Finset.mem_univ _⟩, hB⟩
  · rw [Finset.card_product, Finset.card_univ, Fintype.card_bool]
    congr 1; push_cast; ring

/-- **(C.4)(d) at `τ_n`.** With `τ_n² = 2 log(2|Q|) + 2 log log n`, the failure probability is `≤ 2/log n`
(`log n ≥ 1`). -/
theorem dirs_tail {tr : TruthSeq} {P : ∀ n, Measure (Data n (tr.p n))} (hGL : GaussianLinearModel tr P)
    {n : ℕ} (hL : 1 ≤ Real.log n) (Q : Finset (Finset (Fin (tr.p n)) × Fin (tr.p n))) :
    P n {D | ∃ q ∈ Q, Real.sqrt (tauSq Q.card n) < |hDir (designOf D) q.1 q.2 ⬝ᵥ etaVec tr n D| ∨
        Real.sqrt (tauSq Q.card n) < |gDir tr n (designOf D) q.1 ⬝ᵥ etaVec tr n D|}
      ≤ ENNReal.ofReal (2 / Real.log n) := by
  classical
  rcases Nat.eq_zero_or_pos Q.card with h0 | hq
  · rw [Finset.card_eq_zero] at h0
    subst h0
    simp
  · have hq' : (0 : ℝ) < Q.card := by exact_mod_cast hq
    have hq'' : (Q.card : ℝ) ≠ 0 := hq'.ne'
    have hL0 : (0 : ℝ) < Real.log n := by linarith
    have hL0' : Real.log n ≠ 0 := hL0.ne'
    have h2q : (1 : ℝ) ≤ 2 * Q.card := by
      have : (1 : ℝ) ≤ Q.card := by exact_mod_cast hq
      linarith
    have hτ2 : 0 ≤ tauSq Q.card n := by
      unfold tauSq
      have := Real.log_nonneg h2q
      have := Real.log_nonneg hL
      linarith
    refine (dirs_union_le hGL n Q (Real.sqrt_nonneg _)).trans (le_of_eq ?_)
    congr 1
    rw [Real.sq_sqrt hτ2]
    unfold tauSq
    have e : -(2 * Real.log (2 * (Q.card : ℝ)) + 2 * Real.log (Real.log n)) / 2 =
        -(Real.log (2 * (Q.card : ℝ)) + Real.log (Real.log n)) := by ring
    rw [e, ← Real.log_mul (by linarith : (0 : ℝ) < 2 * Q.card).ne' hL0', Real.exp_neg,
      Real.exp_log (mul_pos (by linarith) hL0)]
    field_simp

/-- **(C.4)(d), arithmetic.** If `|Q| ≤ s 2ˢ (u+1) pᵘ`, `u ≥ 1`, `p ≥ 1`, `log n ≥ 16` and
`log n ≥ 4 log(2 s 2ˢ (u+1) + 1)`, then `τ_n² ≤ 2u log(p√n)`. -/
theorem tauSq_le {s u q : ℕ} (hu : 1 ≤ u) (hp : 1 ≤ p) (hq : q ≤ s * 2 ^ s * (u + 1) * p ^ u)
    (hL : 16 ≤ Real.log n) (hL2 : 4 * Real.log (2 * (s * 2 ^ s * (u + 1) : ℕ) + 1) ≤ Real.log n) :
    tauSq q n ≤ 2 * u * Real.log (p * Real.sqrt n) := by
  have hnpos : (0 : ℝ) < n := by
    rcases Nat.eq_zero_or_pos n with h | h
    · subst h; norm_num at hL
    · exact_mod_cast h
  set C : ℕ := s * 2 ^ s * (u + 1) with hC
  set L := Real.log n with hLdef
  have hL0 : 0 ≤ L := by linarith
  have hp1 : (1 : ℝ) ≤ p := by exact_mod_cast hp
  have hlogp : 0 ≤ Real.log p := Real.log_nonneg hp1
  have hC0 : (1 : ℝ) ≤ 2 * (C : ℝ) + 1 := by
    have : (0 : ℝ) ≤ C := Nat.cast_nonneg _
    linarith
  have hu1 : (1 : ℝ) ≤ u := by exact_mod_cast hu
  have hq2 : Real.log (2 * q) ≤ Real.log (2 * C + 1) + u * Real.log p := by
    rcases Nat.eq_zero_or_pos q with h0 | hqp
    · subst h0
      simp only [Nat.cast_zero, mul_zero, Real.log_zero]
      have h1 := Real.log_nonneg hC0
      have h2 : 0 ≤ (u : ℝ) * Real.log p := mul_nonneg (Nat.cast_nonneg _) hlogp
      linarith
    · have hqpos : (0 : ℝ) < 2 * q := by
        have : (0 : ℝ) < q := by exact_mod_cast hqp
        linarith
      have hpu : (1 : ℝ) ≤ (p : ℝ) ^ u := one_le_pow₀ hp1
      have hle : (2 * q : ℝ) ≤ (2 * C + 1) * (p : ℝ) ^ u := by
        have : (q : ℝ) ≤ (C : ℝ) * (p : ℝ) ^ u := by exact_mod_cast hq
        nlinarith
      calc Real.log (2 * q) ≤ Real.log ((2 * C + 1) * (p : ℝ) ^ u) := Real.log_le_log hqpos hle
        _ = Real.log (2 * C + 1) + u * Real.log p := by
            rw [Real.log_mul (by linarith) (pow_pos (by linarith) u).ne', Real.log_pow]
  have hlogL : Real.log L ≤ L / 4 := (log_le_sqrt (by linarith)).trans (sqrt_le_quarter hL)
  have hℓ : Real.log (p * Real.sqrt n) = Real.log p + L / 2 := by
    rw [Real.log_mul (by linarith) (Real.sqrt_pos.2 hnpos).ne', Real.log_sqrt hnpos.le]
  unfold tauSq
  rw [hℓ]
  nlinarith [mul_nonneg (sub_nonneg.2 hu1) hL0]

end T5
end SmcBvs
