import SmcBvs.Cor2G.Proof
import SmcBvs.Cor2.NonVacuity
import SmcBvs.ThmD.Proof

/-!
# Corollary 2G (`cor:manyG`): non-vacuity witnesses (`Lean/CP1_cor2g.md` §3)

For each of the eight mains of `Cor2G/Proof.lean`, an explicit law of `(x_𝒞, y)` satisfies ALL its hypotheses together.
Every witness has `p = 2` candidates, one active candidate (`|S₀^𝒞| = 1`), and i.i.d. rows.

* **Part I** (`part1_witness`): `x ∼ N(0, I₂)`, `y = b x₀ + r`, `r = ±1` with probability `1/2` each, independent of `x`
  (`σ_𝒞 = 1`, `K = 1`, `ϰ = 1`), `m̄_n = ⌊c_w log n⌋`.
* **(FG-0)** (`fg0_witness`): `W` uniform on `{-1, 0, 1}`, `X_G ∼ N(0, 1)` independent of `W`,
  `y ∣ (W, X_G) ∼ N(C₀ W² + b X_G, 1)`. The best linear predictor is `2C₀/3 + b X_G`, so the residual
  `C₀ (W² - 2/3) + e` is non-Gaussian for `C₀ > 0`. Given `W`, its mean depends on `W` and its variance is `1`;
  `σ_𝒞² = 1 + 2C₀²/9`.
* **(FG-H)** (`fgh_witness`): `x ∼ N(0, I₂)`, a fair coin `H` independent of `x`, `y ∣ (H, x) ∼ N(±C₀/2 + b x₀, 1)`;
  `σ_𝒞² = 1 + C₀²/4`; the residual is non-Gaussian for `C₀ > 0`.
* **(FJ)** (`fj_witness`): `x ∼ N(0, I₂)`, `y = b x₀ + u` with `u ∼ μU` independent of `x`, for EVERY residual law `μU`
  allowed by (FJ); `isFJResidualLaw_unif`: the uniform law on `[-√3, √3]` is one.

In all four `b = √κ̄ > 0`. The constants are arbitrary in their ranges (`s_𝒞 ≥ 1`, `A, L, K, ϰ ≥ 1`, `c_ψ, κ̄, c_w > 0`,
`φ ∈ (0, 1]`, `C₀ ≥ 0`, every `C_β`), except that (FG-0) is shown for the weights `(1/3, 1/3, 1/3)`.

**A4 for the three-level candidate holds with `L = 1`** (`cosh_three_le`): `(1 + 2 cosh s)/3 ≤ exp(s²/3)`.

`exists_isThm1DistConst`: the constants `(c_H^ref, M₀)` required by Part II(i) exist (Theorem 1).

The last section applies each main to its witness (`*_applies`), so the hypotheses proved here are literally the
hypotheses of the mains.
-/

noncomputable section
open scoped BigOperators ENNReal Matrix
open MeasureTheory ProbabilityTheory Finset

namespace SmcBvs.Cor2GNV

open SmcBvs SmcBvs.Cor2NV

/-! ## 0. Shared facts -/

/-- `Corr(x_𝒞) = I` gives `λ_min ≥ 1` on every nonempty set. -/
lemma one_le_lambdaMin_of_corr (tr : TruthSeq) (n : ℕ) (hc : ∀ j k, tr.corr n j k = if j = k then 1 else 0)
    (T : Finset (Fin (tr.p n))) (hT : T.Nonempty) : 1 ≤ lambdaMin (corrMat tr n T) := by
  have : Nonempty T := hT.to_subtype
  have h1 : corrMat tr n T = 1 := by
    ext j k
    simp only [corrMat, Matrix.of_apply, Matrix.one_apply, hc]
    by_cases h : j = k
    · subst h; simp only [ite_true]
    · have h' : (j : Fin (tr.p n)) ≠ k := fun e => h (Subtype.ext e)
      simp [h, h']
  rw [h1, le_lambdaMin_iff Matrix.isHermitian_one]
  intro w
  simp

lemma noNearCollinearity_of_corr (tr : TruthSeq) (hc : ∀ n j k, tr.corr n j k = if j = k then 1 else 0)
    (cψ : ℝ) : NoNearCollinearity tr cψ := by
  refine ⟨fun c _ => ⟨⌈cψ⌉₊, fun n hn T hT _ => ?_⟩⟩
  have h1 := one_le_lambdaMin_of_corr tr n (hc n) T hT
  have h2 : cψ ≤ (n : ℝ) := (Nat.le_ceil cψ).trans (by exact_mod_cast hn)
  have h3 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  nlinarith

lemma floor_of_corr (tr : TruthSeq) (hc : ∀ n j k, tr.corr n j k = if j = k then 1 else 0)
    (hs : ∀ n, 1 ≤ (tr.S0 n).card) {φ : ℝ} (hφ0 : 0 ≤ φ) (hφ1 : φ ≤ 1) (n : ℕ) (J : Finset (Fin (tr.p n))) :
    φ ^ 2 ≤ lambdaMin (corrMat tr n (tr.S0 n ∪ J)) := by
  have hne : (tr.S0 n ∪ J).Nonempty := (Finset.card_pos.1 (hs n)).mono Finset.subset_union_left
  have := one_le_lambdaMin_of_corr tr n (hc n) _ hne
  nlinarith

/-- `m̄_n = ⌊c_w log n⌋` is an admissible model-size cap. -/
lemma mbar_ok (sC : ℕ) (cw : ℝ) : ∀ n : ℕ, (sC : ℝ) ≤ cw * Real.log n →
    sC ≤ ⌊cw * Real.log n⌋₊ ∧ (⌊cw * Real.log n⌋₊ : ℝ) ≤ cw * Real.log n := fun _ h =>
  ⟨Nat.le_floor h, Nat.floor_le (le_trans (Nat.cast_nonneg sC) h)⟩

/-- Part II(i) asks for constants of Theorem 1; they exist for every `(s, A, L, c_ψ, κ̄)`. -/
theorem exists_isThm1DistConst (s : ℕ) (A L cψ κbar : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) : ∃ cHref M0 : ℝ, IsThm1DistConst s A L cψ κbar cHref M0 := by
  obtain ⟨cH, hcH, M0, hM0, h⟩ := thm_th_dist_density s A L cψ κbar hA hL hcψ hκ
  exact ⟨cH, M0, hcH, hM0, h⟩

/-! ## 1. `x ∼ N(0, I₂)`, `y = b x₀ + r`, `r ∼ ν` independent of `x` -/

/-- The row `(x, b x₀ + r)`. -/
def rowI (b : ℝ) (q : (Fin 2 → ℝ) × ℝ) : (Fin 2 → ℝ) × ℝ := (q.1, b * q.1 0 + q.2)

/-- The law of the row when `x ∼ N(0, I₂)` and `r ∼ ν` are independent. -/
def QInd (b : ℝ) (ν : Measure ℝ) : Measure ((Fin 2 → ℝ) × ℝ) := ((stdGaussPi 2).prod ν).map (rowI b)

/-- `β^𝒞 = (b, 0)`. -/
def bvec (b : ℝ) : Fin 2 → ℝ := fun j => if j = 0 then b else 0

/-- The candidate truth: `p = 2`, `N(0, I₂)`, `α = 0`, `β = (b, 0)`, `σ = σ0`. -/
def trInd (b σ0 : ℝ) : TruthSeq := trGen (bvec b) σ0

lemma bvec_spec (b : ℝ) : ∀ j, bvec b j = if j = 0 then b else 0 := fun _ => rfl

lemma measurable_rowI (b : ℝ) : Measurable (rowI b) := by unfold rowI; fun_prop

instance (b : ℝ) (ν : Measure ℝ) [IsProbabilityMeasure ν] : IsProbabilityMeasure (QInd b ν) :=
  inferInstanceAs (IsProbabilityMeasure (((stdGaussPi 2).prod ν).map (rowI b)))

lemma resC_rowI (b : ℝ) (q : (Fin 2 → ℝ) × ℝ) : resC b (rowI b q) = q.2 := by simp [resC, rowI]

section Ind
variable (b σ0 : ℝ) (ν : Measure ℝ) [IsProbabilityMeasure ν]

lemma map_fst_QInd : (QInd b ν).map Prod.fst = stdGaussPi 2 := by
  rw [QInd, Measure.map_map measurable_fst (measurable_rowI b)]
  exact measurePreserving_fst.map_eq

/-- **A9″** for `y = b x₀ + r`, `r` independent of `x` with `E r = 0`, `E r² = σ0² > 0`. -/
theorem candidateProjection_ind (hσ0 : 0 < σ0) (h2 : MemLp (fun r : ℝ => r) 2 ν) (h0 : ∫ r, r ∂ν = 0)
    (hv : ∫ r, r ^ 2 ∂ν = σ0 ^ 2) :
    CandidateProjection (trInd b σ0) (fun _ => QInd b ν) (fun n => Measure.pi fun _ : Fin n => QInd b ν) := by
  have hx : ∀ j : Fin 2, MemLp (fun q : (Fin 2 → ℝ) × ℝ => q.1 j) 2 ((stdGaussPi 2).prod ν) := fun j =>
    (memLp_coord j).comp_measurePreserving measurePreserving_fst
  have hr : MemLp (fun q : (Fin 2 → ℝ) × ℝ => q.2) 2 ((stdGaussPi 2).prod ν) :=
    h2.comp_measurePreserving measurePreserving_snd
  have hsnd : ∀ f : ℝ → ℝ, Measurable f →
      ∫ q : (Fin 2 → ℝ) × ℝ, f q.2 ∂((stdGaussPi 2).prod ν) = ∫ r, f r ∂ν := by
    intro f hf
    have hm : ((stdGaussPi 2).prod ν).map Prod.snd = ν := measurePreserving_snd.map_eq
    conv_rhs => rw [← hm]
    rw [integral_map measurable_snd.aemeasurable hf.aestronglyMeasurable]
  refine ⟨fun _ => inferInstanceAs (IsProbabilityMeasure (QInd b ν)), fun _ => rfl, fun _ => map_fst_QInd b ν,
    fun _ => ?_,
    fun _ j => ?_, fun n => ?_, fun _ => hσ0, fun n => ?_, fun n j => ?_, fun n => ?_⟩
  · refine (memLp_map_measure_iff (by fun_prop) (measurable_rowI b).aemeasurable).2 ?_
    exact ((hx 0).const_mul b).add hr
  · refine (memLp_map_measure_iff ?_ (measurable_rowI b).aemeasurable).2 (hx j)
    exact ((measurable_pi_apply (X := fun _ : Fin 2 => ℝ) j).comp measurable_fst).aestronglyMeasurable
  · have h : covMat (trInd b σ0) n = 1 := covMat_gen (bvec b) σ0 n
    rw [h]; simp
  · have h : candRes (trInd b σ0) n = resC b := candRes_gen (bvec b) σ0 b (bvec_spec b) n
    rw [h]
    refine (integral_map (measurable_rowI b).aemeasurable (measurable_resC b).aestronglyMeasurable).trans ?_
    simp_rw [resC_rowI]
    rw [hsnd (fun r => r) measurable_id, h0]
  · have h : candRes (trInd b σ0) n = resC b := candRes_gen (bvec b) σ0 b (bvec_spec b) n
    rw [h]
    have hm : Measurable fun z : (Fin 2 → ℝ) × ℝ => z.1 j * resC b z :=
      ((measurable_pi_apply (X := fun _ : Fin 2 => ℝ) j).comp measurable_fst).mul (measurable_resC b)
    refine (integral_map (measurable_rowI b).aemeasurable hm.aestronglyMeasurable).trans ?_
    simp_rw [resC_rowI]
    refine (integral_prod_mul (μ := stdGaussPi 2) (ν := ν) (fun x : Fin 2 → ℝ => x j) (fun r : ℝ => r)).trans ?_
    rw [h0, mul_zero]
  · have h : candRes (trInd b σ0) n = resC b := candRes_gen (bvec b) σ0 b (bvec_spec b) n
    rw [h]
    refine (integral_map (measurable_rowI b).aemeasurable
      ((measurable_resC b).pow_const 2).aestronglyMeasurable).trans ?_
    simp_rw [resC_rowI]
    rw [hsnd (fun r => r ^ 2) (by fun_prop), hv]
    rfl

end Ind

/-- The candidate assumptions that do not involve the residual, for `trInd b σ0` with `0 < b`, `b² ≤ κ̄ σ0²`: A10,
`|S₀^𝒞| = 1`, A3–A6, both small-set floors, and A7′(b) from some `n_β` for every `C_β`. -/
theorem ind_candidate (sC : ℕ) (A L cψ κbar φ varkappa b σ0 : ℝ) (hs : 1 ≤ sC) (hA : 1 ≤ A) (hL : 1 ≤ L)
    (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hb : 0 < b) (hσ0 : 0 < σ0) (hκ : b ^ 2 ≤ κbar * σ0 ^ 2) :
    Sparsity (trInd b σ0) sC ∧ (∀ n, ((trInd b σ0).S0 n).card = 1) ∧ Dimension (trInd b σ0) A ∧
      SubGaussian (trInd b σ0) L ∧ NoNearCollinearity (trInd b σ0) cψ ∧ BoundedSNR (trInd b σ0) κbar ∧
      SmallSetFloor (trInd b σ0) A φ ∧ SmallSetFloorKappa (trInd b σ0) A varkappa φ ∧
      ∀ Cβ : ℝ, ∃ nβ : ℕ, ∀ n : ℕ, nβ ≤ n → BetaMinAt (trInd b σ0) φ Cβ n := by
  have hcard : ∀ n, ((trInd b σ0).S0 n).card = 1 := card_S0_gen_one (bvec b) σ0 b (bvec_spec b) hb.ne'
  have hfl := floor_of_corr (trInd b σ0) (corr_gen (bvec b) σ0) (fun n => (hcard n).ge) hφ0.le hφ1
  refine ⟨⟨fun n => (hcard n).le.trans hs⟩, hcard, dimension_gen _ _ hA, subGaussian_gen _ _ hL,
    noNearCollinearity_gen _ _, boundedSNR_gen _ _ b (bvec_spec b) hκ, ⟨fun n J _ _ => hfl n J⟩,
    ⟨fun n J _ _ => hfl n J⟩, fun Cβ => ?_⟩
  obtain ⟨nβ, h⟩ := betaMinAt_gen (bvec b) σ0 b (bvec_spec b) hb hσ0 (Cβ / φ)
  refine ⟨nβ, fun n hn j hj => ?_⟩
  have h1 := h n hn j hj
  calc Cβ * tNp n ((trInd b σ0).p n) = φ * (Cβ / φ * tNp n ((trInd b σ0).p n)) := by field_simp
    _ ≤ φ * (1 * (trInd b σ0).beff n j) := mul_le_mul_of_nonneg_left h1 hφ0.le
    _ = φ * (trInd b σ0).beff n j := by ring

/-! ## 2. Part I: a residual `±1` -/

/-- The law of a random sign (Rademacher): mass `1/2` at `-1` and at `1`. -/
def signLaw : Measure ℝ := (2⁻¹ : ℝ≥0∞) • Measure.dirac (-1) + (2⁻¹ : ℝ≥0∞) • Measure.dirac 1

instance : IsProbabilityMeasure signLaw := ⟨by simp [signLaw, ENNReal.inv_two_add_inv_two]⟩

lemma integrable_signLaw (f : ℝ → ℝ) : Integrable f signLaw := by
  unfold signLaw
  exact ((integrable_dirac (by simp)).smul_measure (by simp)).add_measure
    ((integrable_dirac (by simp)).smul_measure (by simp))

lemma integral_signLaw (f : ℝ → ℝ) : ∫ r, f r ∂signLaw = (f (-1) + f 1) / 2 := by
  unfold signLaw
  rw [integral_add_measure ((integrable_dirac (by simp)).smul_measure (by simp))
    ((integrable_dirac (by simp)).smul_measure (by simp)), integral_smul_measure, integral_smul_measure,
    integral_dirac, integral_dirac]
  simp
  ring

lemma lintegral_signLaw (f : ℝ → ℝ≥0∞) (hf : Measurable f) :
    ∫⁻ r, f r ∂signLaw = 2⁻¹ * f (-1) + 2⁻¹ * f 1 := by
  unfold signLaw
  rw [lintegral_add_measure, lintegral_smul_measure, lintegral_smul_measure, lintegral_dirac' _ hf,
    lintegral_dirac' _ hf]
  rfl

/-- **(R1)** for the random-sign residual, `K = 1` and hence every `K ≥ 1`. -/
theorem subGaussianResidual_sign (b : ℝ) {K : ℝ} (hK : 1 ≤ K) :
    SubGaussianResidual (trInd b 1) (fun _ => QInd b signLaw) K := by
  refine ⟨fun n t => ?_⟩
  have h : ∀ z, stdRes (trInd b 1) n z = resC b z := by
    intro z
    have h := candRes_gen (bvec b) 1 b (bvec_spec b) n
    show candRes (trGen (bvec b) 1) n z / 1 = _
    rw [h, div_one]
  simp_rw [h]
  have hm : Measurable fun r : ℝ => ENNReal.ofReal (Real.exp (t * r)) := by fun_prop
  have e : ∫⁻ z, ENNReal.ofReal (Real.exp (t * resC b z)) ∂(QInd b signLaw)
      = ∫⁻ r, ENNReal.ofReal (Real.exp (t * r)) ∂signLaw := by
    unfold QInd
    refine (lintegral_map (hm.comp (measurable_resC b)) (measurable_rowI b)).trans ?_
    simp_rw [Function.comp_apply, resC_rowI]
    exact (measurePreserving_snd (μ := stdGaussPi 2) (ν := signLaw)).lintegral_comp hm
  refine e.le.trans ?_
  rw [lintegral_signLaw _ hm]
  have h2 : (2⁻¹ : ℝ≥0∞) = ENNReal.ofReal (2⁻¹) := by
    rw [ENNReal.ofReal_inv_of_pos (by norm_num)]; norm_num
  rw [h2, ← ENNReal.ofReal_mul (by norm_num), ← ENNReal.ofReal_mul (by norm_num),
    ← ENNReal.ofReal_add (by positivity) (by positivity)]
  refine ENNReal.ofReal_le_ofReal ?_
  have hc : 2⁻¹ * Real.exp (t * -1) + 2⁻¹ * Real.exp (t * 1) = Real.cosh t := by
    rw [Real.cosh_eq]; ring_nf
  rw [hc]
  refine (Real.cosh_le_exp_half_sq t).trans (Real.exp_le_exp.2 ?_)
  have : 1 ≤ K ^ 2 := one_le_pow₀ hK
  nlinarith [mul_le_mul_of_nonneg_right this (sq_nonneg t)]

/-- **(R2)** for the random-sign residual, `ϰ = 1` (equality) and hence every `ϰ ≥ 1`. -/
theorem boundedScoreVar_sign (b : ℝ) {varkappa : ℝ} (hvk : 1 ≤ varkappa) :
    BoundedScoreVar (trInd b 1) (fun _ => QInd b signLaw) varkappa := by
  refine ⟨fun c _ => ⟨0, fun n _ (w : Fin 2 → ℝ) _ => ?_⟩⟩
  have hwz : (trInd b 1).wz n w = fun x => w ⬝ᵥ x := funext (nv_wz n w)
  have hvar : variance (fun x : Fin 2 → ℝ => (w : Fin 2 → ℝ) ⬝ᵥ x) (stdGaussPi 2) = w ⬝ᵥ w := by
    have h := nv_variance_wz n w
    rwa [show nvTruth.wz n w = fun x => w ⬝ᵥ x from funext (nv_wz n w)] at h
  have hres : candRes (trInd b 1) n = resC b := candRes_gen (bvec b) 1 b (bvec_spec b) n
  rw [hwz, hres]
  have hmd : Measurable fun x : Fin 2 → ℝ => (w : Fin 2 → ℝ) ⬝ᵥ x := by unfold dotProduct; fun_prop
  have hml : MemLp (fun x : Fin 2 → ℝ => (w : Fin 2 → ℝ) ⬝ᵥ x) 2 (stdGaussPi 2) := by
    unfold dotProduct
    exact memLp_finsetSum _ fun j _ => (memLp_coord j).const_mul _
  have hmean : ∫ x : Fin 2 → ℝ, (w : Fin 2 → ℝ) ⬝ᵥ x ∂(stdGaussPi 2) = 0 := by
    unfold dotProduct
    rw [integral_finsetSum _ fun j _ => ((memLp_coord j).integrable (by norm_num)).const_mul _]
    simp [integral_const_mul, integral_coord]
  have hF : Measurable fun z : (Fin 2 → ℝ) × ℝ =>
      ENNReal.ofReal (((w : Fin 2 → ℝ) ⬝ᵥ z.1) ^ 2 * resC b z ^ 2) :=
    (((hmd.comp measurable_fst).pow_const 2).mul ((measurable_resC b).pow_const 2)).ennreal_ofReal
  have e : ∫⁻ z, ENNReal.ofReal (((w : Fin 2 → ℝ) ⬝ᵥ z.1) ^ 2 * resC b z ^ 2) ∂(QInd b signLaw)
      = ENNReal.ofReal (w ⬝ᵥ w) := by
    rw [QInd, lintegral_map hF (measurable_rowI b)]
    simp_rw [resC_rowI]
    have hF' : Measurable fun q : (Fin 2 → ℝ) × ℝ => ENNReal.ofReal (((w : Fin 2 → ℝ) ⬝ᵥ q.1) ^ 2 * q.2 ^ 2) :=
      (((hmd.comp measurable_fst).pow_const 2).mul (measurable_snd.pow_const 2)).ennreal_ofReal
    refine (lintegral_prod _ hF'.aemeasurable).trans ?_
    have h1 : ∀ x : Fin 2 → ℝ, ∫⁻ r, ENNReal.ofReal (((w : Fin 2 → ℝ) ⬝ᵥ x) ^ 2 * r ^ 2) ∂signLaw
        = ENNReal.ofReal (((w : Fin 2 → ℝ) ⬝ᵥ x) ^ 2) := by
      intro x
      rw [lintegral_signLaw _ (by fun_prop), show (-1 : ℝ) ^ 2 = 1 by norm_num, one_pow, mul_one, ← add_mul,
        ENNReal.inv_two_add_inv_two, one_mul]
    simp only [h1]
    rw [← ofReal_integral_eq_lintegral_ofReal hml.integrable_sq (Filter.Eventually.of_forall fun _ => sq_nonneg _),
      ← variance_of_integral_eq_zero hmd.aemeasurable hmean, hvar]
  refine e.le.trans (ENNReal.ofReal_le_ofReal ?_)
  show w ⬝ᵥ w ≤ varkappa * (1 : ℝ) ^ 2 * variance (fun x : Fin 2 → ℝ => (w : Fin 2 → ℝ) ⬝ᵥ x) (stdGaussPi 2)
  rw [hvar]
  nlinarith [dotProduct_self_nonneg' w]

/-! ## 3. (FG-H): an omitted fair coin -/

section ProdIntegral
variable {α β : Type*} [MeasurableSpace α] [MeasurableSpace β] {μ : Measure α} {ν : Measure β}
  [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]

lemma integral_fst' (f : α → ℝ) : ∫ q, f q.1 ∂(μ.prod ν) = ∫ x, f x ∂μ := by
  rw [integral_fun_fst]; simp

lemma integral_snd' (f : β → ℝ) : ∫ q, f q.2 ∂(μ.prod ν) = ∫ y, f y ∂ν := by
  rw [integral_fun_snd]; simp

end ProdIntegral

lemma gauss_mean : ∫ e, e ∂(gaussianReal 0 1) = 0 := integral_id_gaussianReal

lemma gauss_sq : ∫ e, e ^ 2 ∂(gaussianReal 0 1) = 1 := by
  rw [← integral_eval_stdGaussPi (N := 1) 0 (f := fun y => y ^ 2) (by fun_prop)]
  exact integral_coord_sq 0

lemma gauss_memLp : MemLp (fun e : ℝ => e) 2 (gaussianReal 0 1) := IsGaussian.memLp_two_id

/-- A fair coin with values in `Fin 2`. -/
def coin : Measure (Fin 2) := (2⁻¹ : ℝ≥0∞) • Measure.dirac 0 + (2⁻¹ : ℝ≥0∞) • Measure.dirac 1

instance : IsProbabilityMeasure coin := ⟨by simp [coin, ENNReal.inv_two_add_inv_two]⟩

lemma integral_coin (f : Fin 2 → ℝ) : ∫ h, f h ∂coin = (f 0 + f 1) / 2 := by
  unfold coin
  rw [integral_add_measure ((Integrable.of_finite (μ := Measure.dirac 0)).smul_measure (by simp))
    ((Integrable.of_finite (μ := Measure.dirac 1)).smul_measure (by simp)), integral_smul_measure,
      integral_smul_measure,
    integral_dirac, integral_dirac]
  simp
  ring

/-- The shift `c(H) = ∓C₀/2`, so that `max c - min c = C₀` (and `τ = 1`). -/
def cH (C0 : ℝ) : Fin 2 → ℝ := ![-(C0 / 2), C0 / 2]

/-- The candidate residual under (FG-H): `c(H) + e`, `e ∼ N(0, 1)` independent of `H` (a two-component mixture). -/
def resH (C0 : ℝ) : Measure ℝ := (coin.prod (gaussianReal 0 1)).map fun q => cH C0 q.1 + q.2

lemma measurable_resH (C0 : ℝ) : Measurable fun q : Fin 2 × ℝ => cH C0 q.1 + q.2 :=
  ((measurable_of_finite (cH C0)).comp measurable_fst).add measurable_snd

instance (C0 : ℝ) : IsProbabilityMeasure (resH C0) :=
  inferInstanceAs (IsProbabilityMeasure ((coin.prod (gaussianReal 0 1)).map fun q => cH C0 q.1 + q.2))

lemma resH_memLp (C0 : ℝ) : MemLp (fun r : ℝ => r) 2 (resH C0) := by
  refine (memLp_map_measure_iff (g := fun r : ℝ => r) (by fun_prop) (measurable_resH C0).aemeasurable).2 ?_
  have h1 : MemLp (cH C0) 2 coin := MemLp.of_discrete
  exact (h1.comp_measurePreserving measurePreserving_fst).add
    (gauss_memLp.comp_measurePreserving measurePreserving_snd)

lemma resH_mean (C0 : ℝ) : ∫ r, r ∂(resH C0) = 0 := by
  have h1 : MemLp (cH C0) 2 coin := MemLp.of_discrete
  have i1 := (h1.comp_measurePreserving (measurePreserving_fst (μ := coin) (ν := gaussianReal 0 1))).integrable
    (by norm_num)
  have i2 := (gauss_memLp.comp_measurePreserving
    (measurePreserving_snd (μ := coin) (ν := gaussianReal 0 1))).integrable (by norm_num)
  rw [resH, integral_map (measurable_resH C0).aemeasurable (by fun_prop)]
  refine (integral_add i1 i2).trans ?_
  have e1 : ∫ q : Fin 2 × ℝ, cH C0 q.1 ∂(coin.prod (gaussianReal 0 1)) = 0 := by
    rw [integral_fst', integral_coin]; simp [cH]
  have e2 : ∫ q : Fin 2 × ℝ, q.2 ∂(coin.prod (gaussianReal 0 1)) = 0 := by
    rw [integral_snd' (fun e : ℝ => e), gauss_mean]
  exact (congrArg₂ (· + ·) e1 e2).trans (add_zero 0)

lemma resH_sq (C0 : ℝ) : ∫ r, r ^ 2 ∂(resH C0) = Real.sqrt (1 + C0 ^ 2 / 4) ^ 2 := by
  rw [Real.sq_sqrt (by positivity)]
  have h1 : MemLp (cH C0) 2 coin := MemLp.of_discrete
  have m1 := h1.comp_measurePreserving (measurePreserving_fst (μ := coin) (ν := gaussianReal 0 1))
  have m2 := gauss_memLp.comp_measurePreserving (measurePreserving_snd (μ := coin) (ν := gaussianReal 0 1))
  rw [resH, integral_map (measurable_resH C0).aemeasurable (by fun_prop)]
  have e : ∀ q : Fin 2 × ℝ, (cH C0 q.1 + q.2) ^ 2 = cH C0 q.1 ^ 2 + 2 * (cH C0 q.1 * q.2) + q.2 ^ 2 := by
    intro q; ring
  simp_rw [e]
  have i1 : Integrable (fun q : Fin 2 × ℝ => cH C0 q.1 ^ 2) (coin.prod (gaussianReal 0 1)) := m1.integrable_sq
  have i2 : Integrable (fun q : Fin 2 × ℝ => 2 * (cH C0 q.1 * q.2)) (coin.prod (gaussianReal 0 1)) :=
    (m1.integrable_mul m2).const_mul 2
  have i3 : Integrable (fun q : Fin 2 × ℝ => q.2 ^ 2) (coin.prod (gaussianReal 0 1)) := m2.integrable_sq
  have i12 : Integrable (fun q : Fin 2 × ℝ => cH C0 q.1 ^ 2 + 2 * (cH C0 q.1 * q.2)) (coin.prod (gaussianReal 0 1)) :=
    i1.add i2
  rw [integral_add i12 i3, integral_add i1 i2, integral_const_mul,
    integral_fst' (fun h => cH C0 h ^ 2), integral_snd' (fun e : ℝ => e ^ 2),
    integral_prod_mul (fun h => cH C0 h) (fun e : ℝ => e), gauss_mean, gauss_sq, integral_coin]
  simp [cH]
  ring

/-- **(FG-H)** holds for the law of `(x, b x₀ + c(H) + e)`: `m_n = 0`, `L_n = I`, two levels, `d = (b, 0)`, `τ = 1`. -/
theorem familyFGH_ind (b σ0 : ℝ) {C0 : ℝ} (hC0 : 0 ≤ C0) :
    FamilyFGH (trInd b σ0) (fun _ => QInd b (resH C0)) 2 C0 := by
  intro n
  refine ⟨(0 : Fin 2 → ℝ), (1 : Matrix (Fin 2) (Fin 2) ℝ), coin, cH C0, bvec b, 1,
    by show (1 : Matrix (Fin 2) (Fin 2) ℝ).det ≠ 0; simp, inferInstance,
    one_pos, fun l₁ l₂ _ _ => ?_, ?_⟩
  · fin_cases l₁ <;> fin_cases l₂ <;> simp [cH] <;> linarith
  have hfun : (fun q : Fin 2 × (Fin 2 → ℝ) × ℝ =>
      (((0 : Fin 2 → ℝ) + (1 : Matrix (Fin 2) (Fin 2) ℝ) *ᵥ q.2.1,
        cH C0 q.1 + bvec b ⬝ᵥ ((0 : Fin 2 → ℝ) + (1 : Matrix (Fin 2) (Fin 2) ℝ) *ᵥ q.2.1) + 1 * q.2.2) :
        (Fin 2 → ℝ) × ℝ)) = fun q => rowI b (q.2.1, cH C0 q.1 + q.2.2) := by
    funext q
    simp [rowI, bvec, dotProduct]
    ring
  show QInd b (resH C0) = (coin.prod ((stdGaussPi 2).prod (gaussianReal 0 1))).map _
  refine Eq.trans ?_ (congrArg (Measure.map · (coin.prod ((stdGaussPi 2).prod (gaussianReal 0 1)))) hfun).symm
  have hc : Measurable (cH C0) := measurable_of_finite _
  have hm : Measurable fun q : Fin 2 × (Fin 2 → ℝ) × ℝ => rowI b (q.2.1, cH C0 q.1 + q.2.2) :=
    (measurable_rowI b).comp ((measurable_fst.comp measurable_snd).prodMk
      ((hc.comp measurable_fst).add (measurable_snd.comp measurable_snd)))
  refine Measure.ext_of_lintegral _ fun f hf => ?_
  have hfr : Measurable fun q : (Fin 2 → ℝ) × ℝ => f (rowI b q) := hf.comp (measurable_rowI b)
  rw [QInd, lintegral_map hf (measurable_rowI b), lintegral_map hf hm, lintegral_prod _ hfr.aemeasurable,
    lintegral_prod (fun q : Fin 2 × (Fin 2 → ℝ) × ℝ => f (rowI b (q.2.1, cH C0 q.1 + q.2.2)))
      (hf.comp hm).aemeasurable]
  have hL : ∀ x : Fin 2 → ℝ, ∫⁻ r, f (rowI b (x, r)) ∂(resH C0)
      = ∫⁻ h, ∫⁻ e, f (rowI b (x, cH C0 h + e)) ∂(gaussianReal 0 1) ∂coin := by
    intro x
    have h1 : Measurable fun r : ℝ => f (rowI b (x, r)) := hfr.comp (measurable_const.prodMk measurable_id)
    rw [resH, lintegral_map h1 (measurable_resH C0),
      lintegral_prod (fun q : Fin 2 × ℝ => f (rowI b (x, cH C0 q.1 + q.2))) (h1.comp (measurable_resH C0)).aemeasurable]
  simp_rw [hL]
  have hR : ∀ h : Fin 2, ∫⁻ y, f (rowI b (y.1, cH C0 h + y.2)) ∂((stdGaussPi 2).prod (gaussianReal 0 1))
      = ∫⁻ x, ∫⁻ e, f (rowI b (x, cH C0 h + e)) ∂(gaussianReal 0 1) ∂(stdGaussPi 2) := by
    intro h
    have h1 : Measurable fun y : (Fin 2 → ℝ) × ℝ => f (rowI b (y.1, cH C0 h + y.2)) :=
      hfr.comp (measurable_fst.prodMk (measurable_const.add measurable_snd))
    rw [lintegral_prod _ h1.aemeasurable]
  simp_rw [hR]
  refine lintegral_lintegral_swap ?_
  have h2 : Measurable fun q : ((Fin 2 → ℝ) × Fin 2) × ℝ => f (rowI b (q.1.1, cH C0 q.1.2 + q.2)) :=
    hfr.comp ((measurable_fst.comp measurable_fst).prodMk
      ((hc.comp (measurable_snd.comp measurable_fst)).add measurable_snd))
  exact h2.lintegral_prod_right'.aemeasurable

/-! ## 4. (FJ): an independent bounded residual -/

lemma fj_memLp {μU : Measure ℝ} (h : IsFJResidualLaw μU) : MemLp (fun u : ℝ => u) 2 μU := by
  have := h.prob
  obtain ⟨cU, _, hc⟩ := h.bdd_supp
  exact MemLp.of_bound (by fun_prop) cU hc

/-- **(FJ)** holds for the law of `(x, b x₀ + u)`, `u ∼ μU`: `m_n = 0`, `L_n = I`, `σ_𝒞 = 1`. -/
theorem familyFJ_ind (b : ℝ) (μU : Measure ℝ) : FamilyFJ (trInd b 1) (fun _ => QInd b μU) μU := by
  intro n
  refine ⟨(0 : Fin 2 → ℝ), (1 : Matrix (Fin 2) (Fin 2) ℝ), by show (1 : Matrix (Fin 2) (Fin 2) ℝ).det ≠ 0; simp, ?_⟩
  show QInd b μU = ((stdGaussPi 2).prod μU).map _
  unfold QInd
  congr 1
  funext q
  have ht : ∀ x : Fin 2 → ℝ, (trInd b 1).trueMean n x = b * x 0 := by
    intro x
    show (0 : ℝ) + ∑ j : Fin 2, x j * bvec b j = b * x 0
    simp [bvec, mul_comm]
  have h2 : ((0 : Fin 2 → ℝ) + (1 : Matrix (Fin 2) (Fin 2) ℝ) *ᵥ q.1) = q.1 := by simp
  show rowI b q = ((0 : Fin 2 → ℝ) + (1 : Matrix (Fin 2) (Fin 2) ℝ) *ᵥ q.1,
    (trInd b 1).trueMean n ((0 : Fin 2 → ℝ) + (1 : Matrix (Fin 2) (Fin 2) ℝ) *ᵥ q.1) + 1 * q.2)
  rw [h2, ht, one_mul]
  rfl

/-- The density of the uniform law on `[-√3, √3]`. -/
def unifDens : ℝ → ℝ := (Set.Icc (-Real.sqrt 3) (Real.sqrt 3)).indicator fun _ => (2 * Real.sqrt 3)⁻¹

/-- The uniform law on `[-√3, √3]` (mean `0`, variance `1`). -/
def unifLaw : Measure ℝ := volume.withDensity fun u => ENNReal.ofReal (unifDens u)

lemma sqrt3_pos : 0 < Real.sqrt 3 := Real.sqrt_pos.2 (by norm_num)

lemma measurable_unifDens : Measurable unifDens := measurable_const.indicator measurableSet_Icc

lemma unifDens_nonneg (u : ℝ) : 0 ≤ unifDens u :=
  Set.indicator_nonneg (fun _ _ => by have := sqrt3_pos; positivity) u

lemma integral_unif (f : ℝ → ℝ) :
    ∫ u, f u ∂unifLaw = (2 * Real.sqrt 3)⁻¹ * ∫ u in (-Real.sqrt 3)..(Real.sqrt 3), f u := by
  unfold unifLaw
  rw [integral_withDensity_eq_integral_toReal_smul measurable_unifDens.ennreal_ofReal
    (Filter.Eventually.of_forall fun _ => ENNReal.ofReal_lt_top)]
  have e : ∀ u, (ENNReal.ofReal (unifDens u)).toReal • f u
      = (Set.Icc (-Real.sqrt 3) (Real.sqrt 3)).indicator (fun u => (2 * Real.sqrt 3)⁻¹ * f u) u := by
    intro u
    rw [ENNReal.toReal_ofReal (unifDens_nonneg u), smul_eq_mul]
    unfold unifDens
    by_cases h : u ∈ Set.Icc (-Real.sqrt 3) (Real.sqrt 3) <;> simp [h]
  simp_rw [e]
  rw [integral_indicator measurableSet_Icc, integral_const_mul, integral_Icc_eq_integral_Ioc,
    intervalIntegral.integral_of_le (by have := sqrt3_pos; linarith)]

lemma isProb_unif : IsProbabilityMeasure unifLaw := by
  refine ⟨?_⟩
  have h3 := sqrt3_pos
  unfold unifLaw
  rw [withDensity_apply _ MeasurableSet.univ, Measure.restrict_univ]
  have e : (fun u => ENNReal.ofReal (unifDens u))
      = (Set.Icc (-Real.sqrt 3) (Real.sqrt 3)).indicator fun _ => ENNReal.ofReal (2 * Real.sqrt 3)⁻¹ := by
    funext u
    unfold unifDens
    by_cases h : u ∈ Set.Icc (-Real.sqrt 3) (Real.sqrt 3) <;> simp [h]
  rw [e, lintegral_indicator measurableSet_Icc, setLIntegral_const, Real.volume_Icc,
    ← ENNReal.ofReal_mul (by positivity)]
  rw [show (2 * Real.sqrt 3)⁻¹ * (Real.sqrt 3 - -Real.sqrt 3) = 1 by field_simp; ring, ENNReal.ofReal_one]

lemma unif_m1 : ∫ u, u ∂unifLaw = 0 := by
  rw [integral_unif, integral_id]; ring

lemma unif_m2 : ∫ u, u ^ 2 ∂unifLaw = 1 := by
  have h3 := sqrt3_pos
  have hs : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  rw [integral_unif, integral_pow]
  have e : Real.sqrt 3 ^ (2 + 1) - (-Real.sqrt 3) ^ (2 + 1) = 6 * Real.sqrt 3 := by
    linear_combination 2 * Real.sqrt 3 * hs
  rw [e]
  push_cast
  field_simp
  norm_num

/-- The uniform law on `[-√3, √3]` is a residual law allowed by (FJ); `det Cov(U, U²) = 4/5`. -/
theorem isFJResidualLaw_unif : IsFJResidualLaw unifLaw := by
  have h3 := sqrt3_pos
  have hs : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  refine ⟨isProb_unif, unif_m1, unif_m2, ⟨unifDens, (2 * Real.sqrt 3)⁻¹, measurable_unifDens, unifDens_nonneg,
    fun u => ?_, rfl⟩, ⟨Real.sqrt 3, h3, ?_⟩, ?_⟩
  · unfold unifDens
    refine Set.indicator_le_self' (fun _ _ => by positivity) u |>.trans_eq rfl
  · have hm : MeasurableSet {u : ℝ | |u| ≤ Real.sqrt 3} := measurableSet_le (by fun_prop) (by fun_prop)
    rw [unifLaw, ae_withDensity_iff measurable_unifDens.ennreal_ofReal]
    refine Filter.Eventually.of_forall fun u hu => ?_
    by_contra hc
    refine hu ?_
    have : u ∉ Set.Icc (-Real.sqrt 3) (Real.sqrt 3) := fun h => hc (abs_le.2 h)
    simp [unifDens, this]
  · have e12 : ∫ u, (u - 0) * (u ^ 2 - 1) ∂unifLaw = 0 := by
      rw [integral_unif]
      have e : ∀ u : ℝ, (u - 0) * (u ^ 2 - 1) = u ^ 3 - u := fun u => by ring
      simp_rw [e]
      rw [intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _), integral_pow, integral_id]
      ring
    have e22 : ∫ u, (u ^ 2 - 1) ^ 2 ∂unifLaw = 4 / 5 := by
      rw [integral_unif]
      have e : ∀ u : ℝ, (u ^ 2 - 1) ^ 2 = u ^ 4 - 2 * u ^ 2 + 1 := fun u => by ring
      simp_rw [e]
      rw [intervalIntegral.integral_add (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _),
        intervalIntegral.integral_sub (Continuous.intervalIntegrable (by fun_prop) _ _)
        (Continuous.intervalIntegrable (by fun_prop) _ _), intervalIntegral.integral_const_mul,
        integral_pow, integral_pow, intervalIntegral.integral_const]
      have e5 : Real.sqrt 3 ^ (4 + 1) - (-Real.sqrt 3) ^ (4 + 1) = 18 * Real.sqrt 3 := by
        linear_combination (2 * Real.sqrt 3 ^ 3 + 6 * Real.sqrt 3) * hs
      have e6 : Real.sqrt 3 ^ (2 + 1) - (-Real.sqrt 3) ^ (2 + 1) = 6 * Real.sqrt 3 := by
        linear_combination 2 * Real.sqrt 3 * hs
      rw [e5, e6, smul_eq_mul]
      push_cast
      field_simp
      ring
    have e11 : ∫ u, (u - 0) ^ 2 ∂unifLaw = 1 := by simp_rw [sub_zero]; exact unif_m2
    unfold covUU2
    simp only [unif_m1, unif_m2]
    rw [e11, e12, e22, Matrix.det_fin_two_of]
    norm_num

/-! ## 5. (FG-0): a three-level candidate and a Gaussian candidate -/

/-- **The constant `L` in A4 for the uniform law on `{-1, 0, 1}`**: with variance `2/3` and `s = t w`,
`E exp(s W) = (1 + 2 cosh s)/3 ≤ exp(s²/3) = exp(1² · s² · Var(W) / 2)`, so `L = 1` works. Termwise comparison of
the power series: `2 · 3ⁿ · n! ≤ 3 · (2n)!` for `n ≥ 1`. -/
theorem cosh_three_le (s : ℝ) : (1 + 2 * Real.cosh s) / 3 ≤ Real.exp (s ^ 2 / 3) := by
  have hfac : ∀ n : ℕ, 2 * 3 ^ (n + 1) * (n + 1).factorial ≤ 3 * (2 * (n + 1)).factorial := by
    intro n
    induction n with
    | zero => decide
    | succ n ih =>
      have e : (2 * (n + 1 + 1)).factorial = (2 * n + 4) * ((2 * n + 3) * (2 * (n + 1)).factorial) := by
        rw [show 2 * (n + 1 + 1) = 2 * (n + 1) + 1 + 1 by ring, Nat.factorial_succ, Nat.factorial_succ]
        ring
      rw [e, Nat.factorial_succ (n + 1), pow_succ]
      calc 2 * (3 ^ (n + 1) * 3) * ((n + 1 + 1) * (n + 1).factorial)
          = 3 * (n + 2) * (2 * 3 ^ (n + 1) * (n + 1).factorial) := by ring
        _ ≤ (2 * n + 4) * (2 * n + 3) * (3 * (2 * (n + 1)).factorial) :=
            Nat.mul_le_mul (by nlinarith) ih
        _ = 3 * ((2 * n + 4) * ((2 * n + 3) * (2 * (n + 1)).factorial)) := by ring
  have h1 : HasSum (fun n : ℕ => (if n = 0 then (1 / 3 : ℝ) else 0) + 2 / 3 * (s ^ (2 * n) / ((2 * n).factorial : ℝ)))
      (1 / 3 + 2 / 3 * Real.cosh s) := (hasSum_ite_eq 0 (1 / 3 : ℝ)).add ((Real.hasSum_cosh s).mul_left _)
  have h2 : HasSum (fun n : ℕ => (s ^ 2 / 3) ^ n / (n.factorial : ℝ)) (Real.exp (s ^ 2 / 3)) := by
    rw [Real.exp_eq_exp_ℝ]
    exact NormedSpace.expSeries_div_hasSum_exp (s ^ 2 / 3)
  have h3 := hasSum_le (fun n => ?_) h1 h2
  · calc (1 + 2 * Real.cosh s) / 3 = 1 / 3 + 2 / 3 * Real.cosh s := by ring
      _ ≤ _ := h3
  · rcases n with _ | n
    · norm_num
    · have hf : (2 * 3 ^ (n + 1) * (n + 1).factorial : ℝ) ≤ 3 * (2 * (n + 1)).factorial := by
        exact_mod_cast hfac n
      have hp1 : (0 : ℝ) < (2 * (n + 1)).factorial := by exact_mod_cast Nat.factorial_pos _
      have hp2 : (0 : ℝ) < (n + 1).factorial := by exact_mod_cast Nat.factorial_pos _
      have hs : 0 ≤ s ^ (2 * (n + 1)) := by rw [pow_mul]; positivity
      rw [ite_eq_right (Nat.succ_ne_zero n), zero_add, div_pow, ← pow_mul, div_div, ← mul_div_assoc,
        div_le_div_iff₀ hp1 (by positivity)]
      nlinarith [mul_le_mul_of_nonneg_left hf hs]

/-- The law of `(W, u)`: `W` uniform on the three cells, `u ∼ N(0, I₂)` independent of `W`. -/
def muF : Measure (Fin 3 × (Fin 2 → ℝ)) := (fg0CellLaw (1 / 3) (1 / 3) (1 / 3)).prod (stdGaussPi 2)

instance : IsProbabilityMeasure (fg0CellLaw (1 / 3) (1 / 3) (1 / 3)) := by
  refine ⟨?_⟩
  simp only [fg0CellLaw, Measure.add_apply, Measure.smul_apply, measure_univ, smul_eq_mul, mul_one]
  rw [← ENNReal.ofReal_add (by norm_num) (by norm_num), ← ENNReal.ofReal_add (by norm_num) (by norm_num)]
  norm_num

instance : IsProbabilityMeasure muF := by unfold muF; infer_instance

/-- Integrals over `(W, u)` are averages over the three cells. -/
lemma integral_muF {F : Fin 3 × (Fin 2 → ℝ) → ℝ} (hF : ∀ i, Integrable (fun u => F (i, u)) (stdGaussPi 2)) :
    Integrable F muF ∧ ∫ q, F q ∂muF = (1 / 3) * ∑ i, ∫ u, F (i, u) ∂(stdGaussPi 2) := by
  have hc : ∀ i : Fin 3, Integrable F ((ENNReal.ofReal (1 / 3)) • (Measure.dirac i).prod (stdGaussPi 2)) ∧
      ∫ q, F q ∂((ENNReal.ofReal (1 / 3)) • (Measure.dirac i).prod (stdGaussPi 2))
        = (1 / 3) * ∫ u, F (i, u) ∂(stdGaussPi 2) := by
    intro i
    have he : MeasurableEmbedding (Prod.mk i : (Fin 2 → ℝ) → Fin 3 × (Fin 2 → ℝ)) :=
      MeasurableEmbedding.prodMk_left i MeasurableEmbedding.id
    refine ⟨Integrable.smul_measure ?_ ENNReal.ofReal_ne_top, ?_⟩
    · rw [Measure.dirac_prod, he.integrable_map_iff]; exact hF i
    · rw [integral_smul_measure, Measure.dirac_prod, he.integral_map,
        ENNReal.toReal_ofReal (by norm_num), smul_eq_mul]
  have hmu : muF = (ENNReal.ofReal (1 / 3)) • (Measure.dirac 0).prod (stdGaussPi 2)
      + (ENNReal.ofReal (1 / 3)) • (Measure.dirac 1).prod (stdGaussPi 2)
      + (ENNReal.ofReal (1 / 3)) • (Measure.dirac 2).prod (stdGaussPi 2) := by
    unfold muF fg0CellLaw
    rw [Measure.add_prod, Measure.add_prod, Measure.prod_smul_left, Measure.prod_smul_left, Measure.prod_smul_left]
  rw [hmu]
  refine ⟨((hc 0).1.add_measure (hc 1).1).add_measure (hc 2).1, ?_⟩
  rw [integral_add_measure ((hc 0).1.add_measure (hc 1).1) (hc 2).1, integral_add_measure (hc 0).1 (hc 1).1,
    (hc 0).2, (hc 1).2, (hc 2).2, Fin.sum_univ_three]
  ring

/-- Gaussian integrals of quadratic polynomials in `(u₀, u₁)`. -/
lemma integral_quad (c c0 c1 d0 d1 e : ℝ) :
    Integrable (fun u : Fin 2 → ℝ => c + c0 * u 0 + c1 * u 1 + d0 * u 0 ^ 2 + d1 * u 1 ^ 2 + e * (u 0 * u 1))
      (stdGaussPi 2) ∧
    ∫ u : Fin 2 → ℝ, (c + c0 * u 0 + c1 * u 1 + d0 * u 0 ^ 2 + d1 * u 1 ^ 2 + e * (u 0 * u 1)) ∂(stdGaussPi 2)
      = c + d0 + d1 := by
  have h0 : Integrable (fun _ : Fin 2 → ℝ => c) (stdGaussPi 2) := integrable_const c
  have l0 : Integrable (fun u : Fin 2 → ℝ => c0 * u 0) (stdGaussPi 2) :=
    ((memLp_coord 0).integrable (by norm_num)).const_mul c0
  have l1 : Integrable (fun u : Fin 2 → ℝ => c1 * u 1) (stdGaussPi 2) :=
    ((memLp_coord 1).integrable (by norm_num)).const_mul c1
  have q0 : Integrable (fun u : Fin 2 → ℝ => d0 * u 0 ^ 2) (stdGaussPi 2) := (memLp_coord 0).integrable_sq.const_mul d0
  have q1 : Integrable (fun u : Fin 2 → ℝ => d1 * u 1 ^ 2) (stdGaussPi 2) := (memLp_coord 1).integrable_sq.const_mul d1
  have q2 : Integrable (fun u : Fin 2 → ℝ => e * (u 0 * u 1)) (stdGaussPi 2) :=
    ((memLp_coord 0).integrable_mul (memLp_coord 1)).const_mul e
  have s1 : Integrable (fun u : Fin 2 → ℝ => c + c0 * u 0) (stdGaussPi 2) := h0.add l0
  have s2 : Integrable (fun u : Fin 2 → ℝ => c + c0 * u 0 + c1 * u 1) (stdGaussPi 2) := s1.add l1
  have s3 : Integrable (fun u : Fin 2 → ℝ => c + c0 * u 0 + c1 * u 1 + d0 * u 0 ^ 2) (stdGaussPi 2) := s2.add q0
  have s4 : Integrable (fun u : Fin 2 → ℝ => c + c0 * u 0 + c1 * u 1 + d0 * u 0 ^ 2 + d1 * u 1 ^ 2) (stdGaussPi 2) :=
    s3.add q1
  refine ⟨s4.add q2, ?_⟩
  rw [integral_add s4 q2, integral_add s3 q1, integral_add s2 q0, integral_add s1 l1, integral_add h0 l0,
    integral_const_mul,
    integral_const_mul, integral_const_mul, integral_const_mul, integral_const_mul, integral_coord, integral_coord,
    integral_coord_sq, integral_coord_sq, integral_coord_mul 0 1 (by decide)]
  simp

/-- Moments of functions that are quadratic in `u` with coefficients depending on the cell. -/
lemma moment (F : Fin 3 × (Fin 2 → ℝ) → ℝ) (c c0 c1 d0 d1 e : Fin 3 → ℝ)
    (hF : ∀ i u, F (i, u) = c i + c0 i * u 0 + c1 i * u 1 + d0 i * u 0 ^ 2 + d1 i * u 1 ^ 2 + e i * (u 0 * u 1)) :
    Integrable F muF ∧ ∫ q, F q ∂muF = (1 / 3) * ∑ i, (c i + d0 i + d1 i) := by
  have hs : ∀ i, (fun u => F (i, u)) = fun u =>
      c i + c0 i * u 0 + c1 i * u 1 + d0 i * u 0 ^ 2 + d1 i * u 1 ^ 2 + e i * (u 0 * u 1) := fun i => funext (hF i)
  have h := integral_muF (F := F) fun i => by
    rw [hs i]; exact (integral_quad (c i) (c0 i) (c1 i) (d0 i) (d1 i) (e i)).1
  refine ⟨h.1, h.2.trans ?_⟩
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [hs i]
  exact (integral_quad (c i) (c0 i) (c1 i) (d0 i) (d1 i) (e i)).2

/-- The candidates `(W, X_G) = (W, u₁)`. -/
def xF (q : Fin 3 × (Fin 2 → ℝ)) : Fin 2 → ℝ := ![fg0Code q.1, q.2 1]

/-- The row `((W, X_G), C₀ W² + b X_G + e)` with `X_G = u₁`, `e = u₀`. -/
def rowF (C0 b : ℝ) (q : Fin 3 × (Fin 2 → ℝ)) : (Fin 2 → ℝ) × ℝ :=
  (xF q, C0 * fg0Code q.1 ^ 2 + q.2 0 + b * q.2 1)

lemma measurable_code : Measurable fun q : Fin 3 × (Fin 2 → ℝ) => fg0Code q.1 :=
  (measurable_of_finite fg0Code).comp measurable_fst

lemma measurable_u (j : Fin 2) : Measurable fun q : Fin 3 × (Fin 2 → ℝ) => q.2 j :=
  (measurable_pi_apply j).comp measurable_snd

lemma measurable_xF : Measurable xF := by
  refine measurable_pi_iff.2 fun j => ?_
  fin_cases j
  · exact measurable_code
  · exact measurable_u 1

lemma measurable_rowF (C0 b : ℝ) : Measurable (rowF C0 b) :=
  measurable_xF.prodMk ((((measurable_code.pow_const 2).const_mul C0).add (measurable_u 0)).add
    ((measurable_u 1).const_mul b))

/-- The law of a candidate row under (FG-0). -/
def QF (C0 b : ℝ) : Measure ((Fin 2 → ℝ) × ℝ) := muF.map (rowF C0 b)

instance (C0 b : ℝ) : IsProbabilityMeasure (QF C0 b) :=
  inferInstanceAs (IsProbabilityMeasure (muF.map (rowF C0 b)))

/-- The candidate marginal: `W` uniform on `{-1, 0, 1}`, `X_G ∼ N(0, 1)` independent. -/
def PxF : Measure (Fin 2 → ℝ) := muF.map xF

instance : IsProbabilityMeasure PxF := inferInstanceAs (IsProbabilityMeasure (muF.map xF))

/-- The candidate truth: `α_𝒞 = 2C₀/3`, `β^𝒞 = (0, b)`, `σ_𝒞² = 1 + 2C₀²/9`. -/
def trF (C0 b : ℝ) : TruthSeq where
  p := fun _ => 2
  Px := fun _ => PxF
  Px_prob := fun _ => inferInstance
  α := fun _ => 2 * C0 / 3
  β := fun _ => ![0, b]
  σ := fun _ => Real.sqrt (1 + 2 * C0 ^ 2 / 9)

lemma integral_PxF {f : (Fin 2 → ℝ) → ℝ} (hf : Measurable f) : ∫ x, f x ∂PxF = ∫ q, f (xF q) ∂muF :=
  integral_map measurable_xF.aemeasurable hf.aestronglyMeasurable

lemma PxF_mean (j : Fin 2) : ∫ x, x j ∂PxF = 0 := by
  rw [integral_PxF (measurable_pi_apply j)]
  fin_cases j
  · show ∫ q, xF q 0 ∂muF = 0
    rw [(moment (fun q => xF q 0) fg0Code 0 0 0 0 0 fun i u => by simp [xF]).2]
    simp [fg0Code, Fin.sum_univ_three]
  · show ∫ q, xF q 1 ∂muF = 0
    rw [(moment (fun q => xF q 1) 0 0 1 0 0 0 fun i u => by simp [xF]).2]
    simp

/-- `Var(W) = 2/3`, `Var(X_G) = 1`. -/
def vF : Fin 2 → ℝ := ![2 / 3, 1]

lemma vF_pos (j : Fin 2) : 0 < vF j := by fin_cases j <;> norm_num [vF]

lemma PxF_cov (j k : Fin 2) : ∫ x, x j * x k ∂PxF = if j = k then vF j else 0 := by
  refine (integral_PxF (f := fun x => x j * x k) ((measurable_pi_apply j).mul (measurable_pi_apply k))).trans ?_
  fin_cases j <;> fin_cases k
  · show ∫ q, xF q 0 * xF q 0 ∂muF = if (0 : Fin 2) = 0 then vF 0 else 0
    rw [(moment (fun q => xF q 0 * xF q 0) (fun i => fg0Code i ^ 2) 0 0 0 0 0 fun i u => by simp [xF, sq]).2]
    norm_num [fg0Code, Fin.sum_univ_three, vF]
  · show ∫ q, xF q 0 * xF q 1 ∂muF = if (0 : Fin 2) = 1 then vF 0 else 0
    rw [(moment (fun q => xF q 0 * xF q 1) 0 0 fg0Code 0 0 0 fun i u => by simp [xF]).2]
    simp
  · show ∫ q, xF q 1 * xF q 0 ∂muF = if (1 : Fin 2) = 0 then vF 1 else 0
    rw [(moment (fun q => xF q 1 * xF q 0) 0 0 fg0Code 0 0 0 fun i u => by simp [xF, mul_comm]).2]
    simp
  · show ∫ q, xF q 1 * xF q 1 ∂muF = if (1 : Fin 2) = 1 then vF 1 else 0
    rw [(moment (fun q => xF q 1 * xF q 1) 0 0 0 0 1 0 fun i u => by simp [xF, sq]).2]
    norm_num [Fin.sum_univ_three, vF]

lemma PxF_memLp (j : Fin 2) : MemLp (fun x : Fin 2 → ℝ => x j) 2 PxF := by
  refine (memLp_two_iff_integrable_sq (measurable_pi_apply j).aestronglyMeasurable).2 ?_
  refine (integrable_map_measure ((measurable_pi_apply j).pow_const 2).aestronglyMeasurable
    measurable_xF.aemeasurable).2 ?_
  fin_cases j
  · exact (moment (fun q => xF q 0 ^ 2) (fun i => fg0Code i ^ 2) 0 0 0 0 0 fun i u => by simp [xF]).1
  · exact (moment (fun q => xF q 1 ^ 2) 0 0 0 0 1 0 fun i u => by simp [xF]).1

section TrF
variable (C0 b : ℝ)

lemma trF_mean (n : ℕ) (j : Fin ((trF C0 b).p n)) : (trF C0 b).mean n j = 0 := PxF_mean j

lemma trF_var (n : ℕ) (j : Fin 2) : (trF C0 b).var n j = vF j := by
  show variance (fun x : Fin 2 → ℝ => x j) PxF = vF j
  rw [variance_of_integral_eq_zero (measurable_pi_apply j).aemeasurable (PxF_mean j)]
  have h := PxF_cov j j
  simpa [sq] using h

lemma trF_sd (n : ℕ) (j : Fin 2) : (trF C0 b).sd n j = Real.sqrt (vF j) := by
  show Real.sqrt ((trF C0 b).var n j) = _
  rw [trF_var]

lemma trF_corr (n : ℕ) (j k : Fin ((trF C0 b).p n)) : (trF C0 b).corr n j k = if j = k then 1 else 0 := by
  have hc : ∫ x, (x j - (trF C0 b).mean n j) * (x k - (trF C0 b).mean n k) ∂((trF C0 b).Px n)
      = if (j : Fin 2) = k then vF j else 0 := by
    simp only [trF_mean, sub_zero]
    exact PxF_cov j k
  have h1 : (trF C0 b).sd n j = Real.sqrt (vF j) := trF_sd C0 b n j
  have h2 : (trF C0 b).sd n k = Real.sqrt (vF k) := trF_sd C0 b n k
  unfold TruthSeq.corr
  rw [hc, h1, h2]
  by_cases h : j = k
  · subst h
    rw [ite_eq_left rfl, ite_eq_left rfl, Real.mul_self_sqrt (vF_pos j).le, div_self (vF_pos j).ne']
  · rw [ite_eq_right h, ite_eq_right h, zero_div]

lemma trF_covMat (n : ℕ) : (covMat (trF C0 b) n).det ≠ 0 := by
  have h : covMat (trF C0 b) n = Matrix.diagonal (vF : Fin 2 → ℝ) := by
    ext j k
    simp only [covMat, Matrix.of_apply, trF_mean, sub_zero]
    exact (PxF_cov j k).trans (Matrix.diagonal_apply vF (j : Fin 2) (k : Fin 2)).symm
  rw [h]
  refine (Matrix.det_diagonal (d := vF)).trans_ne ?_
  rw [Fin.prod_univ_two]
  exact (mul_pos (vF_pos 0) (vF_pos 1)).ne'

lemma trF_trueMean (n : ℕ) (x : Fin 2 → ℝ) : (trF C0 b).trueMean n x = 2 * C0 / 3 + b * x 1 := by
  show 2 * C0 / 3 + ∑ j : Fin 2, x j * (![0, b] : Fin 2 → ℝ) j = _
  simp [mul_comm]

/-- The candidate residual is `C₀ (W² - 2/3) + e`. -/
lemma candRes_rowF (n : ℕ) (q : Fin 3 × (Fin 2 → ℝ)) :
    candRes (trF C0 b) n (rowF C0 b q) = C0 * fg0Code q.1 ^ 2 - 2 * C0 / 3 + q.2 0 := by
  show (rowF C0 b q).2 - (trF C0 b).trueMean n (rowF C0 b q).1 = _
  rw [trF_trueMean]
  simp [rowF, xF]
  ring

lemma measurable_candRes_trF (n : ℕ) : Measurable fun z : (Fin 2 → ℝ) × ℝ => candRes (trF C0 b) n z := by
  have h : (fun z : (Fin 2 → ℝ) × ℝ => candRes (trF C0 b) n z) = fun z => z.2 - (2 * C0 / 3 + b * z.1 1) := by
    funext z
    show z.2 - (trF C0 b).trueMean n z.1 = _
    rw [trF_trueMean]
  rw [h]
  fun_prop

/-- **A9″ for (FG-0).** -/
theorem candidateProjection_F :
    CandidateProjection (trF C0 b) (fun _ => QF C0 b) (fun n => Measure.pi fun _ : Fin n => QF C0 b) := by
  have hσ : 0 < Real.sqrt (1 + 2 * C0 ^ 2 / 9) := Real.sqrt_pos.2 (by positivity)
  have hmap : ∀ f : (Fin 2 → ℝ) × ℝ → ℝ, Measurable f →
      ∫ z, f z ∂(QF C0 b) = ∫ q, f (rowF C0 b q) ∂muF := fun f hf =>
    integral_map (measurable_rowF C0 b).aemeasurable hf.aestronglyMeasurable
  have hfst : (QF C0 b).map Prod.fst = PxF := by
    rw [QF, Measure.map_map measurable_fst (measurable_rowF C0 b)]; rfl
  refine ⟨fun _ => inferInstanceAs (IsProbabilityMeasure (QF C0 b)), fun _ => rfl, fun _ => hfst,
    fun _ => ?_, fun _ j => ?_,
    trF_covMat C0 b, fun _ => hσ, fun n => ?_, fun n j => ?_, fun n => ?_⟩
  · refine (memLp_two_iff_integrable_sq measurable_snd.aestronglyMeasurable).2 ?_
    refine (integrable_map_measure (measurable_snd.pow_const 2).aestronglyMeasurable
      (measurable_rowF C0 b).aemeasurable).2 ?_
    exact (moment (fun q => (rowF C0 b q).2 ^ 2) (fun i => (C0 * fg0Code i ^ 2) ^ 2)
      (fun i => 2 * (C0 * fg0Code i ^ 2)) (fun i => 2 * (C0 * fg0Code i ^ 2) * b) (fun _ => 1) (fun _ => b ^ 2)
      (fun _ => 2 * b) fun i u => by simp only [rowF]; ring).1
  · refine (memLp_map_measure_iff (g := fun x : Fin 2 → ℝ => x j) ?_ measurable_fst.aemeasurable).1 ?_
    · exact (measurable_pi_apply j).aestronglyMeasurable
    · rw [hfst]; exact PxF_memLp j
  · refine (hmap _ (measurable_candRes_trF C0 b n)).trans ?_
    rw [(moment (fun q => candRes (trF C0 b) n (rowF C0 b q)) (fun i => C0 * fg0Code i ^ 2 - 2 * C0 / 3) 1 0 0 0 0
      fun i u => by rw [candRes_rowF]; simp).2]
    simp [fg0Code, Fin.sum_univ_three]
    ring
  · have hm : Measurable fun z : (Fin 2 → ℝ) × ℝ => z.1 j * candRes (trF C0 b) n z :=
      ((measurable_pi_apply (X := fun _ : Fin 2 => ℝ) j).comp measurable_fst).mul (measurable_candRes_trF C0 b n)
    refine (hmap _ hm).trans ?_
    have hj : j = (0 : Fin 2) ∨ j = (1 : Fin 2) := by
      have : ∀ j : Fin 2, j = 0 ∨ j = 1 := by decide
      exact this j
    rcases hj with rfl | rfl
    · refine (moment _ (fun i => fg0Code i * (C0 * fg0Code i ^ 2 - 2 * C0 / 3)) fg0Code 0 0 0 0
        fun i u => ?_).2.trans ?_
      · show (rowF C0 b (i, u)).1 0 * candRes (trF C0 b) n (rowF C0 b (i, u)) = _
        rw [candRes_rowF]; simp [rowF, xF]; ring
      · simp [fg0Code, Fin.sum_univ_three]
    · refine (moment _ 0 0 (fun i => C0 * fg0Code i ^ 2 - 2 * C0 / 3) 0 0 1 fun i u => ?_).2.trans ?_
      · show (rowF C0 b (i, u)).1 1 * candRes (trF C0 b) n (rowF C0 b (i, u)) = _
        rw [candRes_rowF]; simp [rowF, xF]; ring
      · simp
  · refine (hmap _ ((measurable_candRes_trF C0 b n).pow_const 2)).trans ?_
    rw [(moment (fun q => candRes (trF C0 b) n (rowF C0 b q) ^ 2) (fun i => (C0 * fg0Code i ^ 2 - 2 * C0 / 3) ^ 2)
      (fun i => 2 * (C0 * fg0Code i ^ 2 - 2 * C0 / 3)) 0 1 0 0
      fun i u => by rw [candRes_rowF]; simp; ring).2]
    show _ = Real.sqrt (1 + 2 * C0 ^ 2 / 9) ^ 2
    rw [Real.sq_sqrt (by positivity)]
    simp [fg0Code, Fin.sum_univ_three]
    ring

lemma trF_wz (n : ℕ) (w x : Fin 2 → ℝ) :
    (trF C0 b).wz n w x = w 0 / Real.sqrt (2 / 3) * x 0 + w 1 * x 1 := by
  show ∑ j : Fin 2, w j * ((x j - (trF C0 b).mean n j) / (trF C0 b).sd n j) = _
  rw [Fin.sum_univ_two]
  have h0 : (trF C0 b).sd n (0 : Fin 2) = Real.sqrt (2 / 3) := trF_sd C0 b n 0
  have h1 : (trF C0 b).sd n (1 : Fin 2) = 1 := (trF_sd C0 b n 1).trans (by simp [vF])
  have m0 : (trF C0 b).mean n (0 : Fin 2) = 0 := PxF_mean 0
  have m1 : (trF C0 b).mean n (1 : Fin 2) = 0 := PxF_mean 1
  rw [h0, h1, m0, m1]
  ring

lemma trF_var_wz (n : ℕ) (w : Fin 2 → ℝ) :
    variance ((trF C0 b).wz n w) ((trF C0 b).Px n) = w 0 ^ 2 + w 1 ^ 2 := by
  have e : ((trF C0 b).wz n w : (Fin 2 → ℝ) → ℝ) = fun x : Fin 2 → ℝ => w 0 / Real.sqrt (2 / 3) * x 0 + w 1 * x 1 :=
    funext (trF_wz C0 b n w)
  have hs : Real.sqrt (2 / 3) ^ 2 = 2 / 3 := Real.sq_sqrt (by norm_num)
  have hs0 : 0 < Real.sqrt (2 / 3) := Real.sqrt_pos.2 (by norm_num)
  have hm : Measurable fun x : Fin 2 → ℝ => w 0 / Real.sqrt (2 / 3) * x 0 + w 1 * x 1 := by fun_prop
  refine (congrArg (fun f : (Fin 2 → ℝ) → ℝ => variance f PxF) e).trans ?_
  show variance (fun x : Fin 2 → ℝ => w 0 / Real.sqrt (2 / 3) * x 0 + w 1 * x 1) PxF = _
  rw [variance_of_integral_eq_zero hm.aemeasurable]
  · rw [integral_PxF (hm.pow_const 2)]
    rw [(moment (fun q => (w 0 / Real.sqrt (2 / 3) * xF q 0 + w 1 * xF q 1) ^ 2)
      (fun i => (w 0 / Real.sqrt (2 / 3) * fg0Code i) ^ 2) 0
      (fun i => 2 * (w 0 / Real.sqrt (2 / 3) * fg0Code i) * w 1) 0 (fun _ => w 1 ^ 2) 0
      fun i u => by simp [xF]; ring).2]
    have h1 : (w 0 / Real.sqrt (2 / 3)) ^ 2 = w 0 ^ 2 * (3 / 2) := by rw [div_pow, hs]; ring
    simp only [mul_pow, h1]
    simp [fg0Code, Fin.sum_univ_three]
    ring
  · rw [integral_PxF hm]
    rw [(moment (fun q => w 0 / Real.sqrt (2 / 3) * xF q 0 + w 1 * xF q 1)
      (fun i => w 0 / Real.sqrt (2 / 3) * fg0Code i) 0 (fun _ => w 1) 0 0 0 fun i u => by simp [xF]).2]
    simp [fg0Code, Fin.sum_univ_three]

/-- **A4 for (FG-0) with `L = 1`**, hence with every `L ≥ 1`. -/
theorem subGaussian_F {L : ℝ} (hL : 1 ≤ L) : SubGaussian (trF C0 b) L := by
  refine ⟨fun _ j => PxF_memLp j, fun n j => (vF_pos j).trans_eq (trF_var C0 b n j).symm, 
    fun c _ => ⟨0, fun n _ t (w : Fin 2 → ℝ) _ => ?_⟩⟩
  rw [trF_var_wz]
  have hs : Real.sqrt (2 / 3) ^ 2 = 2 / 3 := Real.sq_sqrt (by norm_num)
  set s : ℝ := t * (w 0 / Real.sqrt (2 / 3)) with hsdef
  have hs2 : s ^ 2 / 3 = t ^ 2 * w 0 ^ 2 / 2 := by rw [hsdef, mul_pow, div_pow, hs]; ring
  have hmw : Measurable fun x : Fin 2 → ℝ =>
      ENNReal.ofReal (Real.exp (t * (w 0 / Real.sqrt (2 / 3) * x 0 + w 1 * x 1))) := by fun_prop
  have e : ∫⁻ x, ENNReal.ofReal (Real.exp (t * (trF C0 b).wz n w x)) ∂((trF C0 b).Px n)
      = (∫⁻ i, ENNReal.ofReal (Real.exp (s * fg0Code i)) ∂(fg0CellLaw (1 / 3) (1 / 3) (1 / 3))) *
        ∫⁻ u, ENNReal.ofReal (Real.exp (t * w 1 * u 1)) ∂(stdGaussPi 2) := by
    refine (lintegral_congr (μ := PxF) (g := fun x : Fin 2 → ℝ =>
      ENNReal.ofReal (Real.exp (t * (w 0 / Real.sqrt (2 / 3) * x 0 + w 1 * x 1)))) fun x => ?_).trans ?_
    · exact congrArg (fun r : ℝ => ENNReal.ofReal (Real.exp (t * r))) (trF_wz C0 b n w x)
    show ∫⁻ x, ENNReal.ofReal (Real.exp (t * (w 0 / Real.sqrt (2 / 3) * x 0 + w 1 * x 1))) ∂PxF = _
    have hu : Measurable fun u : Fin 2 → ℝ => ENNReal.ofReal (Real.exp (t * w 1 * u 1)) := by fun_prop
    rw [PxF, lintegral_map hmw measurable_xF, muF,
      ← lintegral_prod_mul (measurable_of_finite _).aemeasurable hu.aemeasurable]
    refine lintegral_congr fun q => ?_
    rw [← ENNReal.ofReal_mul (Real.exp_pos _).le, ← Real.exp_add]
    congr 2
    simp [xF, hsdef]
    ring
  have e1 : ∫⁻ i, ENNReal.ofReal (Real.exp (s * fg0Code i)) ∂(fg0CellLaw (1 / 3) (1 / 3) (1 / 3))
      = ENNReal.ofReal ((1 + 2 * Real.cosh s) / 3) := by
    unfold fg0CellLaw
    rw [lintegral_add_measure, lintegral_add_measure, lintegral_smul_measure, lintegral_smul_measure,
      lintegral_smul_measure, lintegral_dirac, lintegral_dirac, lintegral_dirac]
    simp only [smul_eq_mul]
    rw [← ENNReal.ofReal_mul (by norm_num), ← ENNReal.ofReal_mul (by norm_num), ← ENNReal.ofReal_mul (by norm_num),
      ← ENNReal.ofReal_add (by positivity) (by positivity), ← ENNReal.ofReal_add (by positivity) (by positivity)]
    congr 1
    rw [Real.cosh_eq]
    simp [fg0Code]
    ring
  have e2 : ∫⁻ u, ENNReal.ofReal (Real.exp (t * w 1 * u 1)) ∂(stdGaussPi 2)
      = ENNReal.ofReal (Real.exp (t ^ 2 * w 1 ^ 2 / 2)) := by
    have h := nv_lintegral_mgf 0 t (![0, w 1] : Fin 2 → ℝ)
    have h' : ∫⁻ u : Fin 2 → ℝ, ENNReal.ofReal (Real.exp (t * ((![0, w 1] : Fin 2 → ℝ) ⬝ᵥ u))) ∂(stdGaussPi 2)
        = ENNReal.ofReal (Real.exp (t ^ 2 * ((![0, w 1] : Fin 2 → ℝ) ⬝ᵥ ![0, w 1]) / 2)) :=
      (lintegral_congr fun u => congrArg (fun r : ℝ => ENNReal.ofReal (Real.exp (t * r))) (nv_wz 0 _ u).symm).trans h
    simp only [dotProduct, Fin.sum_univ_two] at h'
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, zero_mul, zero_add] at h'
    simp_rw [mul_assoc]
    rw [h']
    congr 2
    ring
  rw [e, e1, e2, ← ENNReal.ofReal_mul (by have := Real.cosh_pos s; positivity)]
  refine ENNReal.ofReal_le_ofReal ?_
  calc (1 + 2 * Real.cosh s) / 3 * Real.exp (t ^ 2 * w 1 ^ 2 / 2)
      ≤ Real.exp (s ^ 2 / 3) * Real.exp (t ^ 2 * w 1 ^ 2 / 2) :=
        mul_le_mul_of_nonneg_right (cosh_three_le s) (Real.exp_pos _).le
    _ = Real.exp (t ^ 2 * (w 0 ^ 2 + w 1 ^ 2) / 2) := by rw [← Real.exp_add, hs2]; congr 1; ring
    _ ≤ Real.exp (L ^ 2 * t ^ 2 * (w 0 ^ 2 + w 1 ^ 2) / 2) := by
        refine Real.exp_le_exp.2 ?_
        have hL2 : 1 ≤ L ^ 2 := one_le_pow₀ hL
        have h0 : 0 ≤ t ^ 2 * (w 0 ^ 2 + w 1 ^ 2) := by positivity
        nlinarith [mul_le_mul_of_nonneg_right hL2 h0]

/-- **(FG-0)** holds: `j₀ = 0`, `b₀ = b₁ = 0`, `m(W) = C₀ W²`, `L = [[1, b], [0, 1]]`, so `τ = 1`. -/
theorem familyFG0_F (hC0 : 0 ≤ C0) : FamilyFG0 (trF C0 b) (fun _ => QF C0 b) (1 / 3) (1 / 3) (1 / 3) C0 := by
  intro n _
  refine ⟨(0 : Fin 2), (0 : Fin 2 → ℝ), (0 : Fin 2 → ℝ), fun i => C0 * fg0Code i ^ 2,
    (!![1, b; 0, 1] : Matrix (Fin 2) (Fin 2) ℝ), ?_, ?_, ?_⟩
  · show (!![1, b; 0, 1] : Matrix (Fin 2) (Fin 2) ℝ).det ≠ 0
    simp [Matrix.det_fin_two_of]
  · have hinv : ((!![1, b; 0, 1] : Matrix (Fin 2) (Fin 2) ℝ) * (!![1, b; 0, 1] : Matrix (Fin 2) (Fin 2) ℝ)ᵀ)⁻¹
        = !![1, -b; -b, 1 + b ^ 2] := by
      refine Matrix.inv_eq_right_inv ?_
      ext i j
      fin_cases i <;> fin_cases j <;> 
        simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.vecMul, dotProduct] <;> ring
    have h1 : (((!![1, b; 0, 1] : Matrix (Fin 2) (Fin 2) ℝ) *
        (!![1, b; 0, 1] : Matrix (Fin 2) (Fin 2) ℝ)ᵀ)⁻¹) 0 0 = 1 := by rw [hinv]; rfl
    have hgoal : ∀ i j : Fin 3, C0 * fg0Code i ^ 2 - C0 * fg0Code j ^ 2 ≤ C0 * Real.sqrt (1 : ℝ)⁻¹ := by
      intro i j
      rw [inv_one, Real.sqrt_one]
      fin_cases i <;> fin_cases j <;> simp [fg0Code] <;> linarith
    intro i j
    refine (hgoal i j).trans_eq ?_
    exact congrArg (fun r : ℝ => C0 * Real.sqrt r⁻¹) h1.symm
  · show muF.map (rowF C0 b) = muF.map _
    congr 1
    funext q
    refine Prod.ext (funext fun j => ?_) ?_
    · have hj : j = (0 : Fin 2) ∨ j = (1 : Fin 2) := by
        have : ∀ j : Fin 2, j = 0 ∨ j = 1 := by decide
        exact this j
      rcases hj with rfl | rfl
      · show fg0Code q.1 = if (0 : Fin 2) = 0 then fg0Code q.1 else
          (0 : ℝ) + 0 * fg0Code q.1 + ((!![1, b; 0, 1] : Matrix (Fin 2) (Fin 2) ℝ) *ᵥ q.2) 0
        rw [ite_eq_left rfl]
      · show q.2 1 = if (1 : Fin 2) = 0 then fg0Code q.1 else
          (0 : ℝ) + 0 * fg0Code q.1 + ((!![1, b; 0, 1] : Matrix (Fin 2) (Fin 2) ℝ) *ᵥ q.2) 1
        rw [ite_eq_right (by decide)]
        simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]
    · show C0 * fg0Code q.1 ^ 2 + q.2 0 + b * q.2 1
        = C0 * fg0Code q.1 ^ 2 + ((!![1, b; 0, 1] : Matrix (Fin 2) (Fin 2) ℝ) *ᵥ q.2) 0
      simp [Matrix.mulVec, dotProduct, Fin.sum_univ_two]
      ring

lemma trF_S0 (hb : b ≠ 0) (n : ℕ) : (trF C0 b).S0 n = ({1} : Finset (Fin 2)) := by
  classical
  have h : (Finset.univ.filter fun j : Fin 2 => (![0, b] : Fin 2 → ℝ) j ≠ 0) = {1} := by
    ext j
    fin_cases j <;> simp [hb]
  rw [← h]
  exact Finset.ext fun _ => ⟨fun hj => Finset.mem_filter.2 ⟨Finset.mem_univ _, (Finset.mem_filter.1 hj).2⟩,
    fun hj => Finset.mem_filter.2 ⟨Finset.mem_univ _, (Finset.mem_filter.1 hj).2⟩⟩

end TrF

/-- The candidate assumptions that do not involve the residual, for the (FG-0) witness with `0 < b`, `b² ≤ κ̄`. -/
theorem F_candidate (sC : ℕ) (A L cψ κbar φ C0 b : ℝ) (hs : 1 ≤ sC) (hA : 1 ≤ A) (hL : 1 ≤ L)
    (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hb : 0 < b) (hκ : b ^ 2 ≤ κbar) :
    Sparsity (trF C0 b) sC ∧ (∀ n, ((trF C0 b).S0 n).card = 1) ∧ Dimension (trF C0 b) A ∧
      SubGaussian (trF C0 b) L ∧ NoNearCollinearity (trF C0 b) cψ ∧ BoundedSNR (trF C0 b) κbar ∧
      SmallSetFloor (trF C0 b) A φ ∧
      ∀ Cβ : ℝ, ∃ nβ : ℕ, ∀ n : ℕ, nβ ≤ n → BetaMinAt (trF C0 b) φ Cβ n := by
  have hcard : ∀ n, ((trF C0 b).S0 n).card = 1 := fun n => by rw [trF_S0 C0 b hb.ne' n]; rfl
  have hfl := floor_of_corr (trF C0 b) (trF_corr C0 b) (fun n => (hcard n).ge) hφ0.le hφ1
  have hσ : 0 < Real.sqrt (1 + 2 * C0 ^ 2 / 9) := Real.sqrt_pos.2 (by positivity)
  refine ⟨⟨fun n => (hcard n).le.trans hs⟩, hcard, ⟨fun n hn => (nv_dimension hA).bounds n hn⟩,
    subGaussian_F C0 b hL, noNearCollinearity_of_corr _ (trF_corr C0 b) cψ, ⟨fun n => ?_⟩,
    ⟨fun n J _ _ => hfl n J⟩, fun Cβ => ?_⟩
  · have hsig : ((trF C0 b).signal n : (Fin 2 → ℝ) → ℝ) = fun x : Fin 2 → ℝ => b * x 1 := by
      refine funext fun x : Fin 2 → ℝ => ?_
      show ∑ j : Fin 2, x j * (![0, b] : Fin 2 → ℝ) j = b * x 1
      simp [mul_comm]
    have hm : MemLp (fun x : Fin 2 → ℝ => b * x 1) 2 PxF := (PxF_memLp 1).const_mul b
    have hv1 : variance (fun x : Fin 2 → ℝ => x 1) PxF = 1 := (trF_var C0 b n 1).trans (by simp [vF])
    have hv : variance (fun x : Fin 2 → ℝ => b * x 1) PxF = b ^ 2 := by rw [variance_const_mul, hv1, mul_one]
    show evariance ((trF C0 b).signal n : (Fin 2 → ℝ) → ℝ) PxF
      ≤ ENNReal.ofReal (κbar * Real.sqrt (1 + 2 * C0 ^ 2 / 9) ^ 2)
    refine (congrArg (fun f : (Fin 2 → ℝ) → ℝ => evariance f PxF) hsig).trans_le ?_
    show evariance (fun x : Fin 2 → ℝ => b * x 1) PxF ≤ _
    rw [← hm.ofReal_variance_eq, hv, Real.sq_sqrt (by positivity)]
    refine ENNReal.ofReal_le_ofReal ?_
    have hκ0 : 0 ≤ κbar := (sq_nonneg b).trans hκ
    nlinarith [mul_nonneg hκ0 (sq_nonneg C0)]
  · obtain ⟨nβ, h⟩ := tNp_two_small Cβ (φ * (b / Real.sqrt (1 + 2 * C0 ^ 2 / 9))) (by positivity)
    refine ⟨nβ, fun n hn j hj => ?_⟩
    have hj1 : j = (1 : Fin 2) := by
      rw [trF_S0 C0 b hb.ne' n] at hj
      exact Finset.mem_singleton.1 hj
    subst hj1
    have hbeff : (trF C0 b).beff n (1 : Fin 2) = b / Real.sqrt (1 + 2 * C0 ^ 2 / 9) := by
      show |(![0, b] : Fin 2 → ℝ) 1| * (trF C0 b).sd n (1 : Fin 2) / Real.sqrt (1 + 2 * C0 ^ 2 / 9) = _
      have h1 : (trF C0 b).sd n (1 : Fin 2) = 1 := (trF_sd C0 b n 1).trans (by simp [vF])
      rw [h1]
      simp [abs_of_pos hb]
    rw [hbeff]
    exact h n hn

/-! ## 6. The witnesses, one per family, with the hypotheses of the mains -/

/-- **Part I: the hypotheses of `cor2g_part1_dist` and `cor2g_part1_select` hold together**, for all constants in
their ranges and `s_𝒞 ≥ 1`: `x ∼ N(0, I₂)`, `y = √κ̄ x₀ ± 1`, `m̄_n = ⌊c_w log n⌋`. (The first eight items after the
cap condition and the two residual conditions are the list of `cor2g_part1_dist`; `cor2g_part1_select` adds
`|S₀^𝒞| ≥ 1`, the floor, and A7′(b) from `n_β`.) -/
theorem part1_witness (sC : ℕ) (A L cψ κbar K varkappa φ cw : ℝ) (hs : 1 ≤ sC) (hA : 1 ≤ A) (hL : 1 ≤ L)
    (hκ : 0 < κbar) (hK : 1 ≤ K) (hvk : 1 ≤ varkappa) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) :
    ∃ (mbar : ℕ → ℕ) (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
      (P : ∀ n, Measure (Data n (tr.p n))),
      (∀ n : ℕ, (sC : ℝ) ≤ cw * Real.log n → sC ≤ mbar n ∧ (mbar n : ℝ) ≤ cw * Real.log n) ∧
      CandidateProjection tr Q P ∧ Sparsity tr sC ∧ (∀ n, (tr.S0 n).card = 1) ∧ Dimension tr A ∧ SubGaussian tr L ∧
      NoNearCollinearity tr cψ ∧ BoundedSNR tr κbar ∧ SubGaussianResidual tr Q K ∧ BoundedScoreVar tr Q varkappa ∧
      SmallSetFloorKappa tr A varkappa φ ∧
      ∀ Cβ : ℝ, ∃ nβ : ℕ, ∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n := by
  have hb := Real.sqrt_pos.2 hκ
  obtain ⟨h1, h2, h3, h4, h5, h6, -, h8, h9⟩ := ind_candidate sC A L cψ κbar φ varkappa (Real.sqrt κbar) 1 hs hA hL
    hφ0 hφ1 hb one_pos (by rw [Real.sq_sqrt hκ.le]; simp)
  refine ⟨_, _, _, _, mbar_ok sC cw, candidateProjection_ind (Real.sqrt κbar) 1 signLaw one_pos
    ((memLp_two_iff_integrable_sq (by fun_prop)).2 (integrable_signLaw _)) ?_ ?_, h1, h2, h3, h4, h5, h6,
    subGaussianResidual_sign _ hK, boundedScoreVar_sign _ hvk, h8, h9⟩
  · rw [integral_signLaw]; norm_num
  · rw [integral_signLaw]; norm_num

/-- **Part II (FG-0): the hypotheses of `cor2g_part2_dist_fg0` and `cor2g_part2_select_fg0` hold together**, for the
weights `(1/3, 1/3, 1/3)`, every `C₀ ≥ 0` and all other constants in their ranges, `s_𝒞 ≥ 1`. -/
theorem fg0_witness (sC : ℕ) (A L cψ κbar φ C0 : ℝ) (hs : 1 ≤ sC) (hA : 1 ≤ A) (hL : 1 ≤ L)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hC0 : 0 ≤ C0) :
    ∃ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)) (P : ∀ n, Measure (Data n (tr.p n))),
      CandidateProjection tr Q P ∧ Sparsity tr sC ∧ (∀ n, (tr.S0 n).card = 1) ∧ Dimension tr A ∧ SubGaussian tr L ∧
      NoNearCollinearity tr cψ ∧ BoundedSNR tr κbar ∧ SmallSetFloor tr A φ ∧
      FamilyFG0 tr Q (1 / 3) (1 / 3) (1 / 3) C0 ∧
      ∀ Cβ : ℝ, ∃ nβ : ℕ, ∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8⟩ := F_candidate sC A L cψ κbar φ C0 (Real.sqrt κbar) hs hA hL hφ0 hφ1
    (Real.sqrt_pos.2 hκ) (by rw [Real.sq_sqrt hκ.le])
  exact ⟨_, _, _, candidateProjection_F C0 (Real.sqrt κbar), h1, h2, h3, h4, h5, h6, h7,
    familyFG0_F C0 (Real.sqrt κbar) hC0, h8⟩

/-- **Part II (FG-H): the hypotheses of `cor2g_part2_dist_fgh` and `cor2g_part2_select_fgh` hold together**, with
`kH = 2` levels, every `C₀ ≥ 0` and all other constants in their ranges, `s_𝒞 ≥ 1`. -/
theorem fgh_witness (sC : ℕ) (A L cψ κbar φ C0 : ℝ) (hs : 1 ≤ sC) (hA : 1 ≤ A) (hL : 1 ≤ L)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hC0 : 0 ≤ C0) :
    ∃ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)) (P : ∀ n, Measure (Data n (tr.p n))),
      CandidateProjection tr Q P ∧ Sparsity tr sC ∧ (∀ n, (tr.S0 n).card = 1) ∧ Dimension tr A ∧ SubGaussian tr L ∧
      NoNearCollinearity tr cψ ∧ BoundedSNR tr κbar ∧ SmallSetFloor tr A φ ∧ FamilyFGH tr Q 2 C0 ∧
      ∀ Cβ : ℝ, ∃ nβ : ℕ, ∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n := by
  have hσ : 0 < Real.sqrt (1 + C0 ^ 2 / 4) := Real.sqrt_pos.2 (by positivity)
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, -, h9⟩ := ind_candidate sC A L cψ κbar φ 1 (Real.sqrt κbar)
    (Real.sqrt (1 + C0 ^ 2 / 4)) hs hA hL hφ0 hφ1 (Real.sqrt_pos.2 hκ) hσ (by
      rw [Real.sq_sqrt hκ.le, Real.sq_sqrt (by positivity)]
      nlinarith [mul_nonneg hκ.le (sq_nonneg C0)])
  exact ⟨_, _, _, candidateProjection_ind (Real.sqrt κbar) _ (resH C0) hσ (resH_memLp C0) (resH_mean C0) (resH_sq C0),
    h1, h2, h3, h4, h5, h6, h7, familyFGH_ind _ _ hC0, h9⟩

/-- **Part II (FJ): the hypotheses of `cor2g_part2_dist_fj` and `cor2g_part2_select_fj` hold together**, for every
residual law `μU` allowed by (FJ) and all constants in their ranges, `s_𝒞 ≥ 1`. -/
theorem fj_witness (sC : ℕ) (A L cψ κbar φ : ℝ) (μU : Measure ℝ) (hs : 1 ≤ sC) (hA : 1 ≤ A) (hL : 1 ≤ L)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hμU : IsFJResidualLaw μU) :
    ∃ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)) (P : ∀ n, Measure (Data n (tr.p n))),
      CandidateProjection tr Q P ∧ Sparsity tr sC ∧ (∀ n, (tr.S0 n).card = 1) ∧ Dimension tr A ∧ SubGaussian tr L ∧
      NoNearCollinearity tr cψ ∧ BoundedSNR tr κbar ∧ SmallSetFloor tr A φ ∧ FamilyFJ tr Q μU ∧
      ∀ Cβ : ℝ, ∃ nβ : ℕ, ∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n := by
  have := hμU.prob
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, -, h9⟩ := ind_candidate sC A L cψ κbar φ 1 (Real.sqrt κbar) 1 hs hA hL
    hφ0 hφ1 (Real.sqrt_pos.2 hκ) one_pos (by rw [Real.sq_sqrt hκ.le]; simp)
  exact ⟨_, _, _, candidateProjection_ind (Real.sqrt κbar) 1 μU one_pos (fj_memLp hμU) hμU.mean_zero
    (by rw [hμU.var_one]; norm_num), h1, h2, h3, h4, h5, h6, h7, familyFJ_ind _ μU, h9⟩

/-! ## 7. The mains applied to the witnesses -/

/-- `cor2g_part1_dist` applies to `part1_witness`. -/
theorem part1_dist_applies (sC : ℕ) (A L cψ κbar K varkappa cw : ℝ) (hs : 1 ≤ sC) (hA : 1 ≤ A) (hL : 1 ≤ L)
    (hcψ : 0 < cψ) (hκ : 0 < κbar) (hK : 1 ≤ K) (hvk1 : 1 ≤ varkappa) (hvk2 : varkappa < 1 + 1 / (2 * A))
    (hcw : 0 < cw) :
    ∃ (cH M0 : ℝ) (mbar : ℕ → ℕ) (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))),
      0 < cH ∧ (∀ n, (tr.S0 n).card = 1) ∧ ∀ M : ℝ, M0 ≤ M → ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
        P n {D | Exceptional D ∨ (n : ℝ) ^ (-(cH * M)) <
            postProbCap D (mbar n) (fun S θ v => epsN M n < dH tr n D S θ v)}
          ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) := by
  obtain ⟨cH, h0, M0, -, H⟩ := cor2g_part1_dist sC A L cψ κbar K varkappa hA hL hcψ hκ hK hvk1 hvk2
  obtain ⟨mbar, tr, Q, P, hm, hCP, hS, h1, hD, hSG, hN, hB, hR, hV, -, -⟩ :=
    part1_witness sC A L cψ κbar K varkappa 1 cw hs hA hL hκ hK hvk1 one_pos le_rfl
  exact ⟨cH, M0, mbar, tr, P, h0, h1, H cw hcw mbar hm tr Q P hCP hS hD hSG hN hB hR hV⟩

/-- `cor2g_part1_select` applies to `part1_witness`; the conclusion shown is the posterior-mass bound of clause (b). -/
theorem part1_select_applies (sC : ℕ) (A L cψ κbar K varkappa φ cw : ℝ) (hs : 1 ≤ sC) (hA : 1 ≤ A) (hL : 1 ≤ L)
    (hcψ : 0 < cψ) (hκ : 0 < κbar) (hK : 1 ≤ K) (hvk1 : 1 ≤ varkappa) (hvk2 : varkappa < 1 + 1 / (2 * A))
    (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hcw : 0 < cw) :
    ∃ (mbar : ℕ → ℕ) (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))),
      (∀ n, (tr.S0 n).card = 1) ∧ ∀ ε : ℝ, 0 < ε → ∃ (Kε : ℝ) (nε : ℕ), ∀ n : ℕ, nε ≤ n →
        P n {D | Exceptional D ∨ Kε * rNKappa n (tr.p n) varkappa < 1 - postModelCap D (mbar n) (tr.S0 n)}
          ≤ ENNReal.ofReal ε := by
  obtain ⟨⟨Cs, -, H⟩, -⟩ := cor2g_part1_select sC A varkappa hA hvk1 hvk2
  obtain ⟨mbar, tr, Q, P, hm, hCP, hS, h1, hD, hSG, hN, hB, hR, hV, hF, hβ⟩ :=
    part1_witness sC A L cψ κbar K varkappa φ cw hs hA hL hκ hK hvk1 hφ0 hφ1
  obtain ⟨nβ, hnβ⟩ := hβ (Cs + 1)
  refine ⟨mbar, tr, P, h1, fun ε hε => ?_⟩
  obtain ⟨Kε, HK⟩ := H L cψ κbar K φ (Cs + 1) hL hcψ hκ hK hφ0 hφ1 (lt_add_one _) ε hε
  obtain ⟨nε, h⟩ := (HK cw hcw mbar hm tr Q P hCP hS (fun n => (h1 n).ge) hD hSG hN hB hR hV hF).2 nβ hnβ
  exact ⟨Kε, nε, fun n hn => (h n hn).1⟩

/-- `cor2g_part2_dist_fg0` applies to `fg0_witness`. -/
theorem fg0_dist_applies (sC : ℕ) (A L cψ κbar C0 : ℝ) (hs : 1 ≤ sC) (hA : 1 ≤ A) (hL : 1 ≤ L)
    (hcψ : 0 < cψ) (hκ : 0 < κbar) (hC0 : 0 ≤ C0) :
    ∃ (c M0 : ℝ) (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))),
      0 < c ∧ (∀ n, (tr.S0 n).card = 1) ∧ ∀ M : ℝ, M0 ≤ M → ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
        P n {D | Exceptional D ∨ (n : ℝ) ^ (-(c * M)) <
            postProb D (fun S θ v => epsN M n < dH tr n D S θ v)}
          ≤ ENNReal.ofReal ((n : ℝ) ^ (-(c * M))) := by
  obtain ⟨γ, hγ, -, H⟩ := cor2g_part2_dist_fg0 (1 / 3) (1 / 3) (1 / 3) C0
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) hC0
  obtain ⟨cH, M0, hc⟩ := exists_isThm1DistConst sC A L cψ κbar hA hL hcψ hκ
  obtain ⟨tr, Q, P, hCP, hS, h1, hD, hSG, hN, hB, -, hF, -⟩ :=
    fg0_witness sC A L cψ κbar 1 C0 hs hA hL hκ one_pos le_rfl hC0
  exact ⟨γ / 2 * cH, M0, tr, P, mul_pos (half_pos hγ) hc.1, h1,
    H sC A L cψ κbar cH M0 hA hL hcψ hκ hc tr Q P hCP hS hD hSG hN hB hF (γ / 2) (half_lt_self hγ)⟩

/-- `cor2g_part2_select_fg0` applies to `fg0_witness`; the conclusion shown is the posterior-mass bound of clause
(b). -/
theorem fg0_select_applies (sC : ℕ) (A L cψ κbar φ Cβ C0 : ℝ) (hs : 1 ≤ sC) (hA : 1 ≤ A)
    (hL : 1 ≤ L) (hcψ : 0 < cψ) (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : Csel sC A < Cβ) (hC0 : 0 ≤ C0) :
    ∃ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))),
      (∀ n, (tr.S0 n).card = 1) ∧ ∀ ε : ℝ, 0 < ε → ∃ (Kε : ℝ) (nε : ℕ), ∀ n : ℕ, nε ≤ n →
        P n {D | Exceptional D ∨ Kε * rN n < 1 - postModel D (tr.S0 n)} ≤ ENNReal.ofReal ε := by
  obtain ⟨tr, Q, P, hCP, hS, h1, hD, hSG, hN, hB, hfl, hF, hβ⟩ :=
    fg0_witness sC A L cψ κbar φ C0 hs hA hL hκ hφ0 hφ1 hC0
  obtain ⟨nβ, hnβ⟩ := hβ Cβ
  refine ⟨tr, P, h1, fun ε hε => ?_⟩
  obtain ⟨Kε, nε, HK⟩ := (cor2g_part2_select_fg0 sC A L cψ κbar φ Cβ (1 / 3) (1 / 3) (1 / 3) C0
    hA hL hcψ hκ hφ0 hφ1 hCβ (by norm_num) (by norm_num) (by norm_num) (by norm_num) hC0).1 ε hε
  exact ⟨Kε, _, fun n hn =>
    ((HK tr Q P hCP hS (fun n => (h1 n).ge) hD hSG hN hB hfl hF).2 nβ hnβ n hn).1⟩

/-- `cor2g_part2_dist_fgh` applies to `fgh_witness`. -/
theorem fgh_dist_applies (sC : ℕ) (A L cψ κbar C0 : ℝ) (hs : 1 ≤ sC) (hA : 1 ≤ A) (hL : 1 ≤ L)
    (hcψ : 0 < cψ) (hκ : 0 < κbar) (hC0 : 0 ≤ C0) :
    ∃ (c M0 : ℝ) (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))),
      0 < c ∧ (∀ n, (tr.S0 n).card = 1) ∧ ∀ M : ℝ, M0 ≤ M → ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
        P n {D | Exceptional D ∨ (n : ℝ) ^ (-(c * M)) <
            postProb D (fun S θ v => epsN M n < dH tr n D S θ v)}
          ≤ ENNReal.ofReal ((n : ℝ) ^ (-(c * M))) := by
  obtain ⟨γ, hγ, -, H⟩ := cor2g_part2_dist_fgh C0 hC0
  obtain ⟨cH, M0, hc⟩ := exists_isThm1DistConst sC A L cψ κbar hA hL hcψ hκ
  obtain ⟨tr, Q, P, hCP, hS, h1, hD, hSG, hN, hB, -, hF, -⟩ :=
    fgh_witness sC A L cψ κbar 1 C0 hs hA hL hκ one_pos le_rfl hC0
  exact ⟨γ / 2 * cH, M0, tr, P, mul_pos (half_pos hγ) hc.1, h1,
    H 2 sC A L cψ κbar cH M0 hA hL hcψ hκ hc tr Q P hCP hS hD hSG hN hB hF (γ / 2) (half_lt_self hγ)⟩

/-- `cor2g_part2_select_fgh` applies to `fgh_witness`; the conclusion shown is the posterior-mass bound of clause
(b). -/
theorem fgh_select_applies (sC : ℕ) (A L cψ κbar φ Cβ C0 : ℝ) (hs : 1 ≤ sC) (hA : 1 ≤ A)
    (hL : 1 ≤ L) (hcψ : 0 < cψ) (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : Csel sC A < Cβ) (hC0 : 0 ≤ C0) :
    ∃ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))),
      (∀ n, (tr.S0 n).card = 1) ∧ ∀ ε : ℝ, 0 < ε → ∃ (Kε : ℝ) (nε : ℕ), ∀ n : ℕ, nε ≤ n →
        P n {D | Exceptional D ∨ Kε * rN n < 1 - postModel D (tr.S0 n)} ≤ ENNReal.ofReal ε := by
  obtain ⟨tr, Q, P, hCP, hS, h1, hD, hSG, hN, hB, hfl, hF, hβ⟩ :=
    fgh_witness sC A L cψ κbar φ C0 hs hA hL hκ hφ0 hφ1 hC0
  obtain ⟨nβ, hnβ⟩ := hβ Cβ
  refine ⟨tr, P, h1, fun ε hε => ?_⟩
  obtain ⟨Kε, nε, HK⟩ := (cor2g_part2_select_fgh sC A L cψ κbar φ Cβ C0
    hA hL hcψ hκ hφ0 hφ1 hCβ hC0).1 ε hε
  exact ⟨Kε, _, fun n hn =>
    ((HK 2 tr Q P hCP hS (fun n => (h1 n).ge) hD hSG hN hB hfl hF).2 nβ hnβ n hn).1⟩

/-- `cor2g_part2_dist_fj` applies to `fj_witness`. -/
theorem fj_dist_applies (sC : ℕ) (A L cψ κbar : ℝ) (μU : Measure ℝ) (hs : 1 ≤ sC) (hA : 1 ≤ A) (hL : 1 ≤ L)
    (hcψ : 0 < cψ) (hκ : 0 < κbar) (hμU : IsFJResidualLaw μU) :
    ∃ (c M0 : ℝ) (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))),
      0 < c ∧ (∀ n, (tr.S0 n).card = 1) ∧ ∀ M : ℝ, M0 ≤ M → ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
        P n {D | Exceptional D ∨ (n : ℝ) ^ (-(c * M)) <
            postProb D (fun S θ v => epsN M n < dH tr n D S θ v)}
          ≤ ENNReal.ofReal ((n : ℝ) ^ (-(c * M))) := by
  obtain ⟨γ, hγ, -, H⟩ := cor2g_part2_dist_fj μU hμU
  obtain ⟨cH, M0, hc⟩ := exists_isThm1DistConst sC A L cψ κbar hA hL hcψ hκ
  obtain ⟨tr, Q, P, hCP, hS, h1, hD, hSG, hN, hB, -, hF, -⟩ :=
    fj_witness sC A L cψ κbar 1 μU hs hA hL hκ one_pos le_rfl hμU
  exact ⟨γ / 2 * cH, M0, tr, P, mul_pos (half_pos hγ) hc.1, h1,
    H sC A L cψ κbar cH M0 hA hL hcψ hκ hc tr Q P hCP hS hD hSG hN hB hF (γ / 2) (half_lt_self hγ)⟩

/-- `cor2g_part2_select_fj` applies to `fj_witness`; the conclusion shown is the posterior-mass bound of clause (b). -/
theorem fj_select_applies (sC : ℕ) (A L cψ κbar φ Cβ : ℝ) (μU : Measure ℝ) (hs : 1 ≤ sC) (hA : 1 ≤ A)
    (hL : 1 ≤ L) (hcψ : 0 < cψ) (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : Csel sC A < Cβ)
      (hμU : IsFJResidualLaw μU) :
    ∃ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))),
      (∀ n, (tr.S0 n).card = 1) ∧ ∀ ε : ℝ, 0 < ε → ∃ (Kε : ℝ) (nε : ℕ), ∀ n : ℕ, nε ≤ n →
        P n {D | Exceptional D ∨ Kε * rN n < 1 - postModel D (tr.S0 n)} ≤ ENNReal.ofReal ε := by
  obtain ⟨tr, Q, P, hCP, hS, h1, hD, hSG, hN, hB, hfl, hF, hβ⟩ :=
    fj_witness sC A L cψ κbar φ μU hs hA hL hκ hφ0 hφ1 hμU
  obtain ⟨nβ, hnβ⟩ := hβ Cβ
  refine ⟨tr, P, h1, fun ε hε => ?_⟩
  obtain ⟨Kε, nε, HK⟩ := (cor2g_part2_select_fj sC A L cψ κbar φ Cβ μU
    hA hL hcψ hκ hφ0 hφ1 hCβ hμU).1 ε hε
  exact ⟨Kε, _, fun n hn =>
    ((HK tr Q P hCP hS (fun n => (h1 n).ge) hD hSG hN hB hfl hF).2 nβ hnβ n hn).1⟩

/-- `fj_dist_applies` at the uniform residual law, so with no assumption on `μU`. -/
theorem fj_dist_unif (sC : ℕ) (A L cψ κbar : ℝ) (hs : 1 ≤ sC) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) :
    ∃ (c M0 : ℝ) (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))),
      0 < c ∧ (∀ n, (tr.S0 n).card = 1) ∧ ∀ M : ℝ, M0 ≤ M → ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
        P n {D | Exceptional D ∨ (n : ℝ) ^ (-(c * M)) <
            postProb D (fun S θ v => epsN M n < dH tr n D S θ v)}
          ≤ ENNReal.ofReal ((n : ℝ) ^ (-(c * M))) :=
  fj_dist_applies sC A L cψ κbar unifLaw hs hA hL hcψ hκ isFJResidualLaw_unif

/-- `fj_select_applies` at the uniform residual law, so with no assumption on `μU`. -/
theorem fj_select_unif (sC : ℕ) (A L cψ κbar φ Cβ : ℝ) (hs : 1 ≤ sC) (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : Csel sC A < Cβ) :
    ∃ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))),
      (∀ n, (tr.S0 n).card = 1) ∧ ∀ ε : ℝ, 0 < ε → ∃ (Kε : ℝ) (nε : ℕ), ∀ n : ℕ, nε ≤ n →
        P n {D | Exceptional D ∨ Kε * rN n < 1 - postModel D (tr.S0 n)} ≤ ENNReal.ofReal ε :=
  fj_select_applies sC A L cψ κbar φ Cβ unifLaw hs hA hL hcψ hκ hφ0 hφ1 hCβ isFJResidualLaw_unif

end SmcBvs.Cor2GNV
