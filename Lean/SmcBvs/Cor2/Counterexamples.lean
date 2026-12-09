import SmcBvs.Cor2.Statement
import SmcBvs.ThmD.NonVacuity
import SmcBvs.Probability.Gaussian

/-!
# Corollary 2 (`cor:many`): the two negative claims of Lemma `A3:R`(e)

Manuscript `Manuscript/jrssb_draft/appendix/A3_thm3.tex` l.631–657 (Lemma `A3:R`(e)): the candidate A7′(b) and the
candidate A10 do **not** follow from the full-model assumptions A1–A7′ together with A9′. Both are proved here in
full (no placeholders, no added axioms).

## What is proved (all objects are explicit `TruthSeq`s)
* `cand_betaMin_not_implied` (`A7′ does not follow`). Full model `ce1Full ρ`: `p = 3`, `(x₁, x₂, x₃)` centred jointly
  Gaussian with unit variances, `Corr(x₁, x₂) = ρ ∈ (0, 1)`, `x₃` independent; `y = x₁ + β₂ x₂ + ε`,
  `β₂(n) = -ρ + 1/(n+1)`, `ε ∼ N(0, 1)`. Candidate set `𝒞 = {x₂, x₃}` (`ce1Emb`). The full model satisfies
  `GaussianLinearModel`, `Sparsity 2`, `Dimension 2`, `SubGaussian 1`, `NoNearCollinearity (1 - ρ)`, `BoundedSNR 2`,
  `SmallSetFloor 2 √(1-ρ)`, and `BetaMinAt` (with `φ = √(1-ρ)`) from some index on, for every fixed `C_β > 0`.
  The candidate problem `ce1Cand ρ` (`α_𝒞 = 0`, `β^𝒞 = (1/(n+1), 0)`, `σ_𝒞 = √(2 - ρ²)`) satisfies A9′
  (`CandGaussianResidual`, with `Ω n = Data n 3`, `Pstar n = iidLaw n`, `DnC n = candProjectData ce1Emb`: the
  candidate data are the projection of the full data), yet for every `C_β > 0` and every `φ ∈ (0, 1]`, candidate
  A7′(b) fails at infinitely many `n` (`¬ ∃ nβ, ∀ n ≥ nβ, BetaMinAt (ce1Cand ρ) φ Cβ n`).
* `cand_sparsity_not_implied` (`A10 does not follow`). Full model `ce2Full`: `p_n = n + 2`,
  `x_j = √(1/2) Z₀ + √(1/2) Z_j` with `Z₀, Z₁, …, Z_{p_n}` i.i.d. `N(0, 1)` (unit variances, common correlation
  `1/2`), `y = x₁ + ε`. Candidate set `𝒞_n = {2, …, p_n}` (`ce2Emb n`). The full model satisfies
  `GaussianLinearModel`, `Sparsity 1`, `Dimension 2`, `SubGaussian 1`, `NoNearCollinearity (1/2)`, `BoundedSNR 1`,
  `SmallSetFloor 2 √(1/2)` and `BetaMinAt` from some index on. The candidate problem `ce2Cand`
  (`β^𝒞_j = 1/(n+2)` for every `j`) satisfies A9′ and has `S₀^𝒞 = 𝒞`, `|S₀^𝒞| = n + 1`, so
  `¬ Sparsity ce2Cand sC` for every `sC : ℕ` (candidate A10 fails).

## Method
The designs are Gaussian designs `x = A z`, `z ∼ N(0, I_m)` (`gdes`). The candidate row law is a pushforward of
`(z, ε) ∼ N(0, I_m) ⊗ N(0, 1)` (`candQ`); the residual of the projection is `dᵀz + ε` with `A_𝒞 d = 0`, so it is
independent of `x_𝒞` by Mathlib's "uncorrelated jointly Gaussian ⇒ independent"
(`HasGaussianLaw.indepFun_of_covariance_eval`) and `N(0, ‖d‖² + 1)` by `gaussianReal_conv_gaussianReal`
(`candGR_of_gram`).

## Conventions and deviations (see also the report that accompanies this file)
* Indices are 0-based (`Fin 3`, `Fin (n+2)`): the paper's `x₁, x₂, x₃` are `0, 1, 2`.
* `β*₂(n) = -ρ + 1/(n+1)` (rather than `-ρ + 1/n`), so that it is defined at every `n`; the candidate coefficient
  is accordingly `1/(n+1)`.
* `Dimension (ce1Full ρ) 2` (exponent `A = 2`): with `p = 3` the constraint `3 ≤ n^A` at `n = 2` needs `A ≥ log₂ 3`.
* `BoundedSNR (ce1Full ρ) 2`: `Var(xᵀβ*) = 1 - ρ² + 1/(n+1)² ≤ 2 = κ̄ σ*²`.
-/

noncomputable section
open scoped BigOperators ENNReal Matrix
open MeasureTheory ProbabilityTheory Finset

namespace SmcBvs

namespace Cor2CE


/-! ### Linear functionals of a standard Gaussian vector -/
section LinStd
variable {N : ℕ}

lemma measurable_dot (a : Fin N → ℝ) : Measurable fun z : Fin N → ℝ => a ⬝ᵥ z := by
  unfold dotProduct; fun_prop

lemma integral_dot_comp (a : Fin N → ℝ) {f : ℝ → ℝ} (hf : Measurable f) :
    ∫ z, f (a ⬝ᵥ z) ∂(stdGaussPi N)
      = ∫ y, f y ∂(gaussianReal 0 (NNReal.mk (a ⬝ᵥ a) (dotProduct_self_nonneg' a))) := by
  rw [← stdGaussPi_map_dotProduct, integral_map (measurable_dot a).aemeasurable hf.aestronglyMeasurable]

lemma memLp_dot (a : Fin N → ℝ) : MemLp (fun z : Fin N → ℝ => a ⬝ᵥ z) 2 (stdGaussPi N) := by
  have h : MemLp (id : ℝ → ℝ) 2 (gaussianReal 0 (NNReal.mk (a ⬝ᵥ a) (dotProduct_self_nonneg' a))) :=
    IsGaussian.memLp_two_id
  rw [← stdGaussPi_map_dotProduct] at h
  exact (memLp_map_measure_iff aestronglyMeasurable_id (measurable_dot a).aemeasurable).1 h

lemma integral_dot (a : Fin N → ℝ) : ∫ z, a ⬝ᵥ z ∂(stdGaussPi N) = 0 := by
  have := integral_dot_comp a (f := id) measurable_id
  simpa using this.trans integral_id_gaussianReal

lemma integral_dot_sq (a : Fin N → ℝ) : ∫ z, (a ⬝ᵥ z) ^ 2 ∂(stdGaussPi N) = a ⬝ᵥ a := by
  have h := integral_dot_comp a (f := fun y => y ^ 2) (by fun_prop)
  rw [h]
  have := variance_of_integral_eq_zero
    (μ := gaussianReal 0 (NNReal.mk (a ⬝ᵥ a) (dotProduct_self_nonneg' a)))
    (X := id) measurable_id.aemeasurable
    (by simpa using integral_id_gaussianReal (μ := 0) (v := NNReal.mk (a ⬝ᵥ a) (dotProduct_self_nonneg' a)))
  rw [variance_id_gaussianReal] at this
  simpa using this.symm

lemma integral_dot_mul (a b : Fin N → ℝ) :
    ∫ z, (a ⬝ᵥ z) * (b ⬝ᵥ z) ∂(stdGaussPi N) = a ⬝ᵥ b := by
  have hi : ∀ c : Fin N → ℝ, Integrable (fun z => (c ⬝ᵥ z) ^ 2) (stdGaussPi N) :=
    fun c => (memLp_dot c).integrable_sq
  have e : ∀ z : Fin N → ℝ, (a ⬝ᵥ z) * (b ⬝ᵥ z)
      = (1 / 2) * (((a + b) ⬝ᵥ z) ^ 2 - (a ⬝ᵥ z) ^ 2 - (b ⬝ᵥ z) ^ 2) := by
    intro z; rw [add_dotProduct]; ring
  simp_rw [e]
  have h1 : Integrable (fun z : Fin N → ℝ => ((a + b) ⬝ᵥ z) ^ 2 - (a ⬝ᵥ z) ^ 2) (stdGaussPi N) :=
    (hi _).sub (hi _)
  rw [integral_const_mul, integral_sub h1 (hi b), integral_sub (hi _) (hi a),
    integral_dot_sq, integral_dot_sq, integral_dot_sq]
  simp only [add_dotProduct, dotProduct_add]
  rw [dotProduct_comm b a]
  ring

lemma lintegral_exp_dot (a : Fin N → ℝ) (t : ℝ) :
    ∫⁻ z, ENNReal.ofReal (Real.exp (t * (a ⬝ᵥ z))) ∂(stdGaussPi N)
      = ENNReal.ofReal (Real.exp (t ^ 2 * (a ⬝ᵥ a) / 2)) := by
  have hmap : (stdGaussPi N).map (fun z => a ⬝ᵥ z)
      = gaussianReal 0 (NNReal.mk (a ⬝ᵥ a) (dotProduct_self_nonneg' a)) := stdGaussPi_map_dotProduct a
  have hm : Measurable fun z : Fin N → ℝ => a ⬝ᵥ z := measurable_dot a
  have hg : Measurable fun y : ℝ => ENNReal.ofReal (Real.exp (t * y)) := by fun_prop
  have h1 : ∫⁻ x, ENNReal.ofReal (Real.exp (t * (a ⬝ᵥ x))) ∂(stdGaussPi N)
      = ∫⁻ y, ENNReal.ofReal (Real.exp (t * y))
          ∂(gaussianReal 0 (NNReal.mk (a ⬝ᵥ a) (dotProduct_self_nonneg' a))) := by
    rw [← hmap, lintegral_map hg hm]
  refine h1.trans ?_
  rw [← ofReal_integral_eq_lintegral_ofReal (integrable_exp_mul_gaussianReal t)
    (Filter.Eventually.of_forall fun y => (Real.exp_pos _).le)]
  congr 1
  have := congrFun (mgf_id_gaussianReal (μ := 0)
    (v := NNReal.mk (a ⬝ᵥ a) (dotProduct_self_nonneg' a))) t
  unfold mgf at this
  simp only [id] at this
  rw [this]
  congr 1
  simp; ring

lemma variance_dot (a : Fin N → ℝ) :
    variance (fun z : Fin N → ℝ => a ⬝ᵥ z) (stdGaussPi N) = a ⬝ᵥ a := by
  have hmap : (stdGaussPi N).map (fun z => a ⬝ᵥ z)
      = gaussianReal 0 (NNReal.mk (a ⬝ᵥ a) (dotProduct_self_nonneg' a)) := stdGaussPi_map_dotProduct a
  have := variance_map (X := id) (μ := stdGaussPi N) (Y := fun z => a ⬝ᵥ z)
    (by rw [hmap]; exact measurable_id.aemeasurable) (measurable_dot a).aemeasurable
  rw [hmap, variance_id_gaussianReal] at this
  exact this.symm

end LinStd

/-! ### Gaussian designs `x = A z` -/
section GDes
variable {m p : ℕ}

/-- The Gaussian design `x = A z`, `z ∼ N(0, I_m)`: a centred Gaussian vector with covariance `A Aᵀ`. -/
def gdes (A : Matrix (Fin p) (Fin m) ℝ) : Measure (Fin p → ℝ) :=
  (stdGaussPi m).map (fun z => A *ᵥ z)

lemma measurable_mulVec' (A : Matrix (Fin p) (Fin m) ℝ) : Measurable fun z : Fin m → ℝ => A *ᵥ z := by
  fun_prop

instance gdes_prob (A : Matrix (Fin p) (Fin m) ℝ) : IsProbabilityMeasure (gdes A) := by
  unfold gdes
  infer_instance

lemma gdes_integral_comp (A : Matrix (Fin p) (Fin m) ℝ) {f : (Fin p → ℝ) → ℝ} (hf : Measurable f) :
    ∫ x, f x ∂(gdes A) = ∫ z, f (A *ᵥ z) ∂(stdGaussPi m) :=
  integral_map (measurable_mulVec' A).aemeasurable hf.aestronglyMeasurable

lemma gdes_integral_coord (A : Matrix (Fin p) (Fin m) ℝ) (j : Fin p) : ∫ x, x j ∂(gdes A) = 0 := by
  rw [gdes_integral_comp A (measurable_pi_apply j)]
  exact integral_dot (A j)

lemma gdes_integral_mul (A : Matrix (Fin p) (Fin m) ℝ) (j k : Fin p) :
    ∫ x, x j * x k ∂(gdes A) = A j ⬝ᵥ A k := by
  rw [gdes_integral_comp A (by fun_prop)]
  exact integral_dot_mul (A j) (A k)

lemma gdes_memLp_dot (A : Matrix (Fin p) (Fin m) ℝ) (w : Fin p → ℝ) :
    MemLp (fun x : Fin p → ℝ => w ⬝ᵥ x) 2 (gdes A) := by
  unfold gdes
  refine (memLp_map_measure_iff (measurable_dot w).aestronglyMeasurable
    (measurable_mulVec' A).aemeasurable).2 ?_
  have e : ((fun x : Fin p → ℝ => w ⬝ᵥ x) ∘ fun z : Fin m → ℝ => A *ᵥ z)
      = fun z => (w ᵥ* A) ⬝ᵥ z := funext fun z => Matrix.dotProduct_mulVec w A z
  rw [e]; exact memLp_dot _

lemma gdes_memLp (A : Matrix (Fin p) (Fin m) ℝ) (j : Fin p) :
    MemLp (fun x : Fin p → ℝ => x j) 2 (gdes A) := by
  unfold gdes
  refine (memLp_map_measure_iff (measurable_pi_apply j).aestronglyMeasurable
    (measurable_mulVec' A).aemeasurable).2 ?_
  exact memLp_dot (A j)

lemma gdes_variance_coord (A : Matrix (Fin p) (Fin m) ℝ) (j : Fin p) :
    variance (fun x : Fin p → ℝ => x j) (gdes A) = A j ⬝ᵥ A j := by
  rw [variance_of_integral_eq_zero (measurable_pi_apply j).aemeasurable (gdes_integral_coord A j)]
  have := gdes_integral_mul A j j
  simpa [sq] using this

lemma gdes_lintegral_exp (A : Matrix (Fin p) (Fin m) ℝ) (w : Fin p → ℝ) (t : ℝ) :
    ∫⁻ x, ENNReal.ofReal (Real.exp (t * (w ⬝ᵥ x))) ∂(gdes A)
      = ENNReal.ofReal (Real.exp (t ^ 2 * ((w ᵥ* A) ⬝ᵥ (w ᵥ* A)) / 2)) := by
  have hg : Measurable fun x : Fin p → ℝ => ENNReal.ofReal (Real.exp (t * (w ⬝ᵥ x))) := by
    have := measurable_dot w
    fun_prop
  unfold gdes
  rw [lintegral_map hg (measurable_mulVec' A)]
  simp_rw [Matrix.dotProduct_mulVec]
  exact lintegral_exp_dot _ t

lemma gdes_variance_dot (A : Matrix (Fin p) (Fin m) ℝ) (w : Fin p → ℝ) :
    variance (fun x : Fin p → ℝ => w ⬝ᵥ x) (gdes A) = (w ᵥ* A) ⬝ᵥ (w ᵥ* A) := by
  unfold gdes
  rw [variance_map ((measurable_dot w).aemeasurable) (measurable_mulVec' A).aemeasurable]
  have e : ((fun x : Fin p → ℝ => w ⬝ᵥ x) ∘ fun z : Fin m → ℝ => A *ᵥ z)
      = fun z => (w ᵥ* A) ⬝ᵥ z := funext fun z => Matrix.dotProduct_mulVec w A z
  rw [e]; exact variance_dot _

end GDes

/-! ### `TruthSeq`s with a Gaussian design -/
section TS

variable {tr : TruthSeq} {n m : ℕ} {B : Matrix (Fin (tr.p n)) (Fin m) ℝ}

lemma ts_mean (hP : tr.Px n = gdes B) (j : Fin (tr.p n)) : tr.mean n j = 0 := by
  unfold TruthSeq.mean; rw [hP]; exact gdes_integral_coord B j

lemma ts_var (hP : tr.Px n = gdes B) (j : Fin (tr.p n)) : tr.var n j = B j ⬝ᵥ B j := by
  unfold TruthSeq.var; rw [hP]; exact gdes_variance_coord B j

lemma ts_sd (hP : tr.Px n = gdes B) (hU : ∀ j, B j ⬝ᵥ B j = 1) (j : Fin (tr.p n)) : tr.sd n j = 1 := by
  unfold TruthSeq.sd; rw [ts_var hP, hU]; simp

lemma ts_zeta (hP : tr.Px n = gdes B) (hU : ∀ j, B j ⬝ᵥ B j = 1) (j : Fin (tr.p n))
    (x : Fin (tr.p n) → ℝ) : tr.zeta n j x = x j := by
  unfold TruthSeq.zeta; rw [ts_mean hP, ts_sd hP hU]; simp

lemma ts_wz (hP : tr.Px n = gdes B) (hU : ∀ j, B j ⬝ᵥ B j = 1) (w x : Fin (tr.p n) → ℝ) :
    tr.wz n w x = w ⬝ᵥ x := by
  unfold TruthSeq.wz; simp [ts_zeta hP hU, dotProduct]

lemma ts_corr (hP : tr.Px n = gdes B) (hU : ∀ j, B j ⬝ᵥ B j = 1) (j k : Fin (tr.p n)) :
    tr.corr n j k = B j ⬝ᵥ B k := by
  unfold TruthSeq.corr
  rw [ts_sd hP hU, ts_sd hP hU]
  simp only [ts_mean hP, sub_zero, mul_one, div_one]
  rw [hP]; exact gdes_integral_mul B j k

lemma ts_cov (hP : tr.Px n = gdes B) (j k : Fin (tr.p n)) :
    ∫ x, (x j - tr.mean n j) * (x k - tr.mean n k) ∂(tr.Px n) = B j ⬝ᵥ B k := by
  simp only [ts_mean hP, sub_zero]
  rw [hP]; exact gdes_integral_mul B j k

lemma ts_signal (n : ℕ) : tr.signal n = fun x => tr.β n ⬝ᵥ x := by
  funext x; simp [TruthSeq.signal, dotProduct, mul_comm]

end TS

lemma gd_subGaussian {tr : TruthSeq} {m : ℕ → ℕ} {B : ∀ n, Matrix (Fin (tr.p n)) (Fin (m n)) ℝ}
    (hP : ∀ n, tr.Px n = gdes (B n)) (hU : ∀ n j, B n j ⬝ᵥ B n j = 1) {L : ℝ} (hL : 1 ≤ L) :
    SubGaussian tr L := by
  refine ⟨fun n j => ?_, fun n j => ?_, fun c _ => ⟨0, ?_⟩⟩
  · rw [hP n]; exact gdes_memLp _ j
  · rw [ts_var (hP n), hU]; exact one_pos
  · intro n _ t w _
    have e : tr.wz n w = fun x => w ⬝ᵥ x := funext (ts_wz (hP n) (hU n) w)
    rw [e, hP n, gdes_lintegral_exp, gdes_variance_dot]
    apply ENNReal.ofReal_le_ofReal
    apply Real.exp_le_exp.2
    have hw : 0 ≤ (w ᵥ* B n) ⬝ᵥ (w ᵥ* B n) := dotProduct_self_nonneg' _
    have h1 : 1 ≤ L ^ 2 := by nlinarith
    have h2 : 0 ≤ t ^ 2 * ((w ᵥ* B n) ⬝ᵥ (w ᵥ* B n)) := by positivity
    nlinarith

lemma gd_boundedSNR {tr : TruthSeq} {m : ℕ → ℕ} {B : ∀ n, Matrix (Fin (tr.p n)) (Fin (m n)) ℝ}
    (hP : ∀ n, tr.Px n = gdes (B n)) {κbar : ℝ}
    (h : ∀ n, ((tr.β n ᵥ* B n) ⬝ᵥ (tr.β n ᵥ* B n)) ≤ κbar * tr.σ n ^ 2) : BoundedSNR tr κbar := by
  refine ⟨fun n => ?_⟩
  have hmem : MemLp (tr.signal n) 2 (tr.Px n) := by
    rw [ts_signal, hP n]; exact gdes_memLp_dot _ _
  rw [← hmem.ofReal_variance_eq]
  apply ENNReal.ofReal_le_ofReal
  rw [ts_signal, hP n, gdes_variance_dot]
  exact h n



instance isGaussian_stdGaussPi (N : ℕ) : IsGaussian (stdGaussPi N) := by
  rw [stdGaussPi_eq_map]
  exact isGaussian_map_equiv (μ := stdGaussian (EuclideanSpace ℝ (Fin N)))
    (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin N => ℝ))

lemma cov_std {N : ℕ} (a b : Fin N → ℝ) :
    cov[(fun z : Fin N → ℝ => a ⬝ᵥ z), (fun z : Fin N → ℝ => b ⬝ᵥ z); stdGaussPi N] = a ⬝ᵥ b := by
  rw [covariance_eq_sub (memLp_dot a) (memLp_dot b)]
  have h1 : (stdGaussPi N)[(fun z : Fin N → ℝ => a ⬝ᵥ z) * (fun z : Fin N → ℝ => b ⬝ᵥ z)] = a ⬝ᵥ b :=
    integral_dot_mul a b
  have h2 : (stdGaussPi N)[fun z : Fin N → ℝ => a ⬝ᵥ z] = 0 := integral_dot a
  rw [h1, h2]; ring

section Cand
variable {m q : ℕ}

/-- The base law of `(z, ε)`: `z ∼ N(0, I_m)`, `ε ∼ N(0, 1)` independent. -/
def mu1 (m : ℕ) : Measure ((Fin m → ℝ) × ℝ) := (stdGaussPi m).prod (gaussianReal 0 1)

instance : IsProbabilityMeasure (mu1 m) := by unfold mu1; infer_instance
instance : IsGaussian (mu1 m) := by unfold mu1; infer_instance

lemma mu1_map_fst : (mu1 m).map Prod.fst = stdGaussPi m := by unfold mu1; simp

/-- The row law of the candidate problem, as a pushforward of `(z, ε)`:
`x_𝒞 = A_𝒞 z`, `y = cᵀz + ε` (with `α = 0`). -/
def candQ (AC : Matrix (Fin q) (Fin m) ℝ) (c : Fin m → ℝ) : Measure ((Fin q → ℝ) × ℝ) :=
  (mu1 m).map (fun w => (AC *ᵥ w.1, c ⬝ᵥ w.1 + w.2))

lemma measurable_candPhi (AC : Matrix (Fin q) (Fin m) ℝ) (c : Fin m → ℝ) :
    Measurable (fun w : (Fin m → ℝ) × ℝ => (AC *ᵥ w.1, c ⬝ᵥ w.1 + w.2)) := by
  have h1 := measurable_mulVec' AC
  have h2 := measurable_dot c
  fun_prop

instance (AC : Matrix (Fin q) (Fin m) ℝ) (c : Fin m → ℝ) : IsProbabilityMeasure (candQ AC c) := by
  unfold candQ; infer_instance

lemma indepFun_map_of {Ω Z X Y : Type*} [MeasurableSpace Ω] [MeasurableSpace Z] [MeasurableSpace X]
    [MeasurableSpace Y] {μ : Measure Ω} [IsProbabilityMeasure μ] {Φ : Ω → Z} (hΦ : Measurable Φ)
    {f : Z → X} {g : Z → Y} (hf : Measurable f) (hg : Measurable g)
    (h : IndepFun (fun ω => f (Φ ω)) (fun ω => g (Φ ω)) μ) : IndepFun f g (μ.map Φ) := by
  rw [indepFun_iff_map_prod_eq_prod_map_map hf.aemeasurable hg.aemeasurable]
  have h' := (indepFun_iff_map_prod_eq_prod_map_map (hf.comp hΦ).aemeasurable (hg.comp hΦ).aemeasurable).1 h
  rw [Measure.map_map (hf.prodMk hg) hΦ, Measure.map_map hf hΦ, Measure.map_map hg hΦ]
  exact h'

lemma cov_mu1 (a b : Fin m → ℝ) :
    cov[(fun w : (Fin m → ℝ) × ℝ => a ⬝ᵥ w.1), (fun w : (Fin m → ℝ) × ℝ => b ⬝ᵥ w.1 + w.2); mu1 m]
      = a ⬝ᵥ b := by
  have hA : MemLp (fun w : (Fin m → ℝ) × ℝ => a ⬝ᵥ w.1) 2 (mu1 m) := (memLp_dot a).comp_fst _
  have hB : MemLp (fun w : (Fin m → ℝ) × ℝ => b ⬝ᵥ w.1) 2 (mu1 m) := (memLp_dot b).comp_fst _
  have hE : MemLp (fun w : (Fin m → ℝ) × ℝ => w.2) 2 (mu1 m) :=
    (IsGaussian.memLp_two_id (μ := gaussianReal 0 1)).comp_snd _
  have e : (fun w : (Fin m → ℝ) × ℝ => b ⬝ᵥ w.1 + w.2)
      = (fun w : (Fin m → ℝ) × ℝ => b ⬝ᵥ w.1) + (fun w : (Fin m → ℝ) × ℝ => w.2) := rfl
  rw [e, covariance_add_right hA hB hE]
  have h0 : cov[(fun w : (Fin m → ℝ) × ℝ => a ⬝ᵥ w.1), (fun w : (Fin m → ℝ) × ℝ => w.2); mu1 m] = 0 :=
    covariance_fst_snd_prod (X := fun z : Fin m → ℝ => a ⬝ᵥ z) (Y := fun y : ℝ => y)
      (μ := stdGaussPi m) (ν := gaussianReal 0 1) (memLp_dot a) IsGaussian.memLp_two_id
  have h1 : cov[(fun w : (Fin m → ℝ) × ℝ => a ⬝ᵥ w.1), (fun w : (Fin m → ℝ) × ℝ => b ⬝ᵥ w.1); mu1 m]
      = a ⬝ᵥ b := by
    have := covariance_map (μ := mu1 m) (Z := Prod.fst) (X := fun z : Fin m → ℝ => a ⬝ᵥ z)
      (Y := fun z : Fin m → ℝ => b ⬝ᵥ z) (measurable_dot a).aestronglyMeasurable
      (measurable_dot b).aestronglyMeasurable measurable_fst.aemeasurable
    rw [mu1_map_fst, cov_std] at this
    exact this.symm
  rw [h0, h1, add_zero]

lemma indep_cand (AC : Matrix (Fin q) (Fin m) ℝ) (d : Fin m → ℝ) (hd : ∀ i, AC i ⬝ᵥ d = 0) :
    IndepFun (fun w : (Fin m → ℝ) × ℝ => AC *ᵥ w.1) (fun w : (Fin m → ℝ) × ℝ => d ⬝ᵥ w.1 + w.2)
      (mu1 m) := by
  let T : ((Fin m → ℝ) × ℝ) →ₗ[ℝ] (Fin q → ℝ) × (Unit → ℝ) :=
    { toFun := fun w => (AC *ᵥ w.1, fun _ => d ⬝ᵥ w.1 + w.2)
      map_add' := by
        intro u v
        ext <;> simp [Matrix.mulVec_add, dotProduct_add] <;> ring
      map_smul' := by
        intro c u
        ext <;> simp [Matrix.mulVec_smul, dotProduct_smul] <;> ring }
  have hG : HasGaussianLaw
      (fun w : (Fin m → ℝ) × ℝ => (fun i : Fin q => AC i ⬝ᵥ w.1, fun _ : Unit => d ⬝ᵥ w.1 + w.2))
      (mu1 m) := by
    have := (IsGaussian.hasGaussianLaw_id (μ := mu1 m)).map_fun (LinearMap.toContinuousLinearMap T)
    exact this
  have hind := hG.indepFun_of_covariance_eval
    (X := fun (i : Fin q) (w : (Fin m → ℝ) × ℝ) => AC i ⬝ᵥ w.1)
    (Y := fun (_ : Unit) (w : (Fin m → ℝ) × ℝ) => d ⬝ᵥ w.1 + w.2)
    (fun i _ => by rw [cov_mu1]; exact hd i)
  have := hind.comp measurable_id (measurable_pi_apply ())
  exact this

/-- Hypotheses on the candidate problem at sample size `n`: its design is `A_𝒞 z`, `α_𝒞 = 0`, `A_𝒞 A_𝒞ᵀ` is
nonsingular, the residual direction `d = c - A_𝒞ᵀ β^𝒞` is orthogonal to the rows of `A_𝒞` and `σ_𝒞² = |d|² + 1`. -/
structure CandSetup (trC : TruthSeq) (n : ℕ) {m : ℕ} (AC : Matrix (Fin (trC.p n)) (Fin m) ℝ)
    (c : Fin m → ℝ) : Prop where
  hP : trC.Px n = gdes AC
  hα : trC.α n = 0
  hdet : (AC * ACᵀ).det ≠ 0
  hperp : ∀ i, AC i ⬝ᵥ (c - trC.β n ᵥ* AC) = 0
  hσ : trC.σ n = Real.sqrt (((c - trC.β n ᵥ* AC) ⬝ᵥ (c - trC.β n ᵥ* AC)) + 1)

section CS
variable {trC : TruthSeq} {n : ℕ} {AC : Matrix (Fin (trC.p n)) (Fin m) ℝ} {c : Fin m → ℝ}

lemma candRes_Phi (hS : CandSetup trC n AC c) (w : (Fin m → ℝ) × ℝ) :
    candRes trC n (AC *ᵥ w.1, c ⬝ᵥ w.1 + w.2) = (c - trC.β n ᵥ* AC) ⬝ᵥ w.1 + w.2 := by
  simp only [candRes, TruthSeq.trueMean, hS.hα, sub_dotProduct]
  have : ∑ j, (AC *ᵥ w.1) j * trC.β n j = (trC.β n ᵥ* AC) ⬝ᵥ w.1 := by
    show (AC *ᵥ w.1) ⬝ᵥ trC.β n = _
    rw [dotProduct_comm, Matrix.dotProduct_mulVec]
  rw [this]; ring

lemma measurable_candRes (trC : TruthSeq) (n : ℕ) : Measurable (candRes trC n) := by
  unfold candRes TruthSeq.trueMean; fun_prop

lemma cs_Px_eq (hS : CandSetup trC n AC c) : (candQ AC c).map Prod.fst = trC.Px n := by
  unfold candQ
  rw [Measure.map_map measurable_fst (measurable_candPhi AC c)]
  have e : (Prod.fst ∘ fun w : (Fin m → ℝ) × ℝ => (AC *ᵥ w.1, c ⬝ᵥ w.1 + w.2))
      = (fun z : Fin m → ℝ => AC *ᵥ z) ∘ Prod.fst := rfl
  rw [e, ← Measure.map_map (measurable_mulVec' AC) measurable_fst, mu1_map_fst, hS.hP]
  rfl

lemma cs_memLp (j : Fin (trC.p n)) :
    MemLp (fun z : (Fin (trC.p n) → ℝ) × ℝ => z.1 j) 2 (candQ AC c) := by
  unfold candQ
  refine (memLp_map_measure_iff (by fun_prop) (measurable_candPhi AC c).aemeasurable).2 ?_
  exact (memLp_dot (AC j)).comp_fst _

lemma cs_covMat (hS : CandSetup trC n AC c) : covMat trC n = AC * ACᵀ := by
  ext j k
  unfold covMat
  simp only [Matrix.of_apply]
  rw [ts_cov hS.hP j k]
  simp [Matrix.mul_apply, dotProduct]

lemma cs_indep (hS : CandSetup trC n AC c) : IndepFun Prod.fst (candRes trC n) (candQ AC c) := by
  unfold candQ
  refine indepFun_map_of (measurable_candPhi AC c) measurable_fst (measurable_candRes trC n) ?_
  have e : (fun w : (Fin m → ℝ) × ℝ => candRes trC n (AC *ᵥ w.1, c ⬝ᵥ w.1 + w.2))
      = fun w => (c - trC.β n ᵥ* AC) ⬝ᵥ w.1 + w.2 := funext (candRes_Phi hS)
  have := indep_cand AC (c - trC.β n ᵥ* AC) hS.hperp
  simp only [e]
  exact this

lemma cs_res_law (hS : CandSetup trC n AC c) :
    (candQ AC c).map (candRes trC n) = gaussianReal 0 (trC.σ n ^ 2).toNNReal := by
  set d : Fin m → ℝ := c - trC.β n ᵥ* AC with hd
  have hσsq : trC.σ n ^ 2 = d ⬝ᵥ d + 1 := by
    rw [hS.hσ, Real.sq_sqrt]
    have := dotProduct_self_nonneg' d
    linarith
  unfold candQ
  rw [Measure.map_map (measurable_candRes trC n) (measurable_candPhi AC c)]
  have e : (candRes trC n ∘ fun w : (Fin m → ℝ) × ℝ => (AC *ᵥ w.1, c ⬝ᵥ w.1 + w.2))
      = (fun p : ℝ × ℝ => p.1 + p.2) ∘ Prod.map (fun z : Fin m → ℝ => d ⬝ᵥ z) id := by
    funext w
    exact candRes_Phi hS w
  rw [e, ← Measure.map_map (by fun_prop) (by have := measurable_dot d; fun_prop)]
  have hp := Measure.map_prod_map (stdGaussPi m) (gaussianReal 0 1) (measurable_dot d)
    (measurable_id : Measurable (id : ℝ → ℝ))
  rw [Measure.map_id, stdGaussPi_map_dotProduct] at hp
  have hmu : (mu1 m).map (Prod.map (fun z : Fin m → ℝ => d ⬝ᵥ z) id)
      = (gaussianReal 0 (NNReal.mk (d ⬝ᵥ d) (dotProduct_self_nonneg' d))).prod (gaussianReal 0 1) := by
    unfold mu1; exact hp.symm
  rw [hmu]
  have hconv := gaussianReal_conv_gaussianReal (m₁ := 0) (m₂ := 0)
    (v₁ := NNReal.mk (d ⬝ᵥ d) (dotProduct_self_nonneg' d)) (v₂ := 1)
  have hv : (trC.σ n ^ 2).toNNReal = NNReal.mk (d ⬝ᵥ d) (dotProduct_self_nonneg' d) + 1 := by
    apply NNReal.eq
    rw [hσsq, Real.coe_toNNReal _ (by have := dotProduct_self_nonneg' d; linarith)]
    simp
  rw [hv]
  simp only [add_zero] at hconv
  rw [← hconv]
  rfl

end CS

lemma rowLaw_cand {trF : TruthSeq} {n m q : ℕ} {A : Matrix (Fin (trF.p n)) (Fin m) ℝ}
    (hP : trF.Px n = gdes A) (hα : trF.α n = 0) (hσ : trF.σ n = 1) (C : Fin q ↪ Fin (trF.p n)) :
    (trF.rowLaw n).map (fun z : (Fin (trF.p n) → ℝ) × ℝ => ((fun j => z.1 (C j)), z.2))
      = candQ (A.submatrix C id) (trF.β n ᵥ* A) := by
  have hN : gaussianReal 0 (trF.σ n ^ 2).toNNReal = gaussianReal 0 1 := by rw [hσ]; simp
  have hp := Measure.map_prod_map (stdGaussPi m) (gaussianReal 0 1) (measurable_mulVec' A)
    (measurable_id : Measurable (id : ℝ → ℝ))
  rw [Measure.map_id] at hp
  unfold TruthSeq.rowLaw candQ
  rw [hP, hN]
  have e1 : (gdes A).prod (gaussianReal 0 1)
      = (mu1 m).map (Prod.map (fun z : Fin m → ℝ => A *ᵥ z) id) := by
    unfold gdes mu1; exact hp
  rw [e1]
  have hm1 : Measurable (Prod.map (fun z : Fin m → ℝ => A *ᵥ z) (id : ℝ → ℝ)) :=
    (measurable_mulVec' A).prodMap measurable_id
  have hm2 : Measurable (fun z : (Fin (trF.p n) → ℝ) × ℝ => (z.1, trF.trueMean n z.1 + z.2)) := by
    unfold TruthSeq.trueMean; fun_prop
  have hm3 : Measurable (fun z : (Fin (trF.p n) → ℝ) × ℝ => ((fun j => z.1 (C j)), z.2)) := by
    fun_prop
  rw [Measure.map_map hm2 hm1, Measure.map_map hm3 (hm2.comp hm1)]
  congr 1
  funext w
  have hs : ∑ j, (A *ᵥ w.1) j * trF.β n j = (trF.β n ᵥ* A) ⬝ᵥ w.1 := by
    show (A *ᵥ w.1) ⬝ᵥ trF.β n = _
    rw [dotProduct_comm, Matrix.dotProduct_mulVec]
  simp only [Function.comp, Prod.map, TruthSeq.trueMean, hα, id, zero_add, hs]
  rfl

theorem candGR_of_gram {trF trC : TruthSeq} {m : ℕ → ℕ}
    (AF : ∀ n, Matrix (Fin (trF.p n)) (Fin (m n)) ℝ) (C : ∀ n, Fin (trC.p n) ↪ Fin (trF.p n))
    (hPF : ∀ n, trF.Px n = gdes (AF n)) (hαF : ∀ n, trF.α n = 0) (hσF : ∀ n, trF.σ n = 1)
    (hS : ∀ n, CandSetup trC n ((AF n).submatrix (C n) id) (trF.β n ᵥ* AF n)) :
    CandGaussianResidual trC
      (fun n => candQ ((AF n).submatrix (C n) id) (trF.β n ᵥ* AF n))
      (fun n => Data n (trF.p n)) (fun n => trF.iidLaw n)
      (fun n D => candProjectData (C n) D) where
  Q_prob := fun n => inferInstance
  DnC_meas := fun n => by unfold candProjectData; fun_prop
  law := fun n => by
    have hg : Measurable (fun z : (Fin (trF.p n) → ℝ) × ℝ => ((fun j => z.1 (C n j)), z.2)) := by
      fun_prop
    have hr := rowLaw_cand (hPF n) (hαF n) (hσF n) (C n)
    haveI : IsProbabilityMeasure ((trF.rowLaw n).map (fun z : (Fin (trF.p n) → ℝ) × ℝ => ((fun j => z.1 (C n j)), z.2))) := by
      rw [hr]; infer_instance
    have h := Measure.pi_map_pi (μ := fun _ : Fin n => trF.rowLaw n)
      (f := fun _ => fun z : (Fin (trF.p n) → ℝ) × ℝ => ((fun j => z.1 (C n j)), z.2))
      (fun _ => hg.aemeasurable)
    rw [hr] at h
    exact h
  Px_eq := fun n => cs_Px_eq (hS n)
  x_memLp := fun n j => cs_memLp j
  cov_nonsing := fun n => by rw [cs_covMat (hS n)]; exact (hS n).hdet
  σ_pos := fun n => by rw [(hS n).hσ]; exact Real.sqrt_pos.2 (by have := dotProduct_self_nonneg' ((trF.β n ᵥ* AF n) - trC.β n ᵥ* (AF n).submatrix (C n) id); linarith)
  res_indep := fun n => cs_indep (hS n)
  res_law := fun n => cs_res_law (hS n)

end Cand



/-! ### Bounds on `t_{n,p}` -/
section Tnp

lemma log_le_five_sqrt {n p : ℕ} (hn : 1 ≤ n) (hp : 1 ≤ p) (hpn : (p : ℝ) ≤ (n : ℝ) ^ 2) :
    Real.log ((p : ℝ) * Real.sqrt n) ≤ 5 * Real.sqrt n := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  have hp0 : (0 : ℝ) < p := by exact_mod_cast hp
  have hsq : 0 < Real.sqrt n := Real.sqrt_pos.2 hn0
  have h1 : Real.log n ≤ 2 * Real.sqrt n := by
    have h := Real.log_le_sub_one_of_pos hsq
    rw [Real.log_sqrt hn0.le] at h
    linarith
  have h2 : Real.log p ≤ 2 * Real.log n := by
    have := Real.log_le_log hp0 hpn
    rw [Real.log_pow] at this
    push_cast at this
    exact this
  rw [Real.log_mul hp0.ne' hsq.ne', Real.log_sqrt hn0.le]
  linarith

/-- `t_{n,p} → 0` uniformly over `1 ≤ p ≤ n²`. -/
lemma tNp_le (ε : ℝ) (hε : 0 < ε) :
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n → ∀ p : ℕ, 1 ≤ p → (p : ℝ) ≤ (n : ℝ) ^ 2 → tNp n p ≤ ε := by
  refine ⟨⌈(5 / ε ^ 2) ^ 2⌉₊ + 1, fun n hn p hp hpn => ?_⟩
  have hn1 : 1 ≤ n := by omega
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn1
  have hsq : 0 < Real.sqrt n := Real.sqrt_pos.2 hn0
  have hN : (5 / ε ^ 2) ^ 2 ≤ (n : ℝ) := by
    have h1 := Nat.le_ceil ((5 / ε ^ 2) ^ 2)
    have h2 : ((⌈(5 / ε ^ 2) ^ 2⌉₊ : ℕ) : ℝ) ≤ n := by
      exact_mod_cast (by omega : ⌈(5 / ε ^ 2) ^ 2⌉₊ ≤ n)
    linarith
  have hs : 5 / ε ^ 2 ≤ Real.sqrt n := by
    have := Real.sqrt_le_sqrt hN
    rwa [Real.sqrt_sq (by positivity)] at this
  have hs' : 5 ≤ ε ^ 2 * Real.sqrt n := by
    rw [div_le_iff₀ (by positivity)] at hs
    linarith
  unfold tNp
  refine Real.sqrt_le_iff.2 ⟨hε.le, ?_⟩
  rw [div_le_iff₀ hn0]
  calc Real.log ((p : ℝ) * Real.sqrt n) ≤ 5 * Real.sqrt n := log_le_five_sqrt hn1 hp hpn
    _ ≤ ε ^ 2 * Real.sqrt n * Real.sqrt n := by nlinarith
    _ = ε ^ 2 * n := by rw [mul_assoc, Real.mul_self_sqrt hn0.le]

/-- `t_{n,2}² ≥ 1/(2n)`: the lower bound used for the candidate β-min failure. -/
lemma tNp_two_sq_ge (n : ℕ) (hn : 1 ≤ n) : 1 / (2 * (n : ℝ)) ≤ tNp n 2 ^ 2 := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  have h1 : (1 : ℝ) ≤ Real.sqrt n := by
    have := Real.sqrt_le_sqrt (show (1 : ℝ) ≤ n by exact_mod_cast hn)
    simpa using this
  have hlog : Real.log 2 ≤ Real.log (((2 : ℕ) : ℝ) * Real.sqrt n) := by
    apply Real.log_le_log (by norm_num)
    push_cast
    linarith
  have hl2 : (1 : ℝ) / 2 ≤ Real.log 2 := by
    have := Real.log_two_gt_d9
    linarith
  have hnn : 0 ≤ Real.log (((2 : ℕ) : ℝ) * Real.sqrt n) / n := by
    apply div_nonneg _ hn0.le
    linarith
  unfold tNp
  rw [Real.sq_sqrt hnn]
  rw [div_le_div_iff₀ (by positivity) hn0]
  nlinarith

end Tnp

/-! ### Quadratic forms, `λ_min` and determinants -/
section Quad

lemma quad_sub {p : ℕ} {G : Matrix (Fin p) (Fin p) ℝ} {g : ℝ}
    (hG : ∀ w : Fin p → ℝ, g * (w ⬝ᵥ w) ≤ w ⬝ᵥ G *ᵥ w) (T : Finset (Fin p)) (w : T → ℝ) :
    g * (w ⬝ᵥ w) ≤ w ⬝ᵥ (Matrix.of fun j k : T => G j k) *ᵥ w := by
  classical
  set w' : Fin p → ℝ := fun j => if h : j ∈ T then w ⟨j, h⟩ else 0 with hw'
  have h := hG w'
  have e1 : w' ⬝ᵥ w' = w ⬝ᵥ w := by
    unfold dotProduct
    rw [← Finset.sum_subset (Finset.subset_univ T)]
    · rw [← Finset.sum_coe_sort T]
      refine Finset.sum_congr rfl fun j _ => ?_
      simp [hw']
    · intro j _ hj
      simp [hw', hj]
  have e2 : w' ⬝ᵥ G *ᵥ w' = w ⬝ᵥ (Matrix.of fun j k : T => G j k) *ᵥ w := by
    unfold dotProduct Matrix.mulVec dotProduct
    rw [← Finset.sum_subset (Finset.subset_univ T)]
    · rw [← Finset.sum_coe_sort T]
      refine Finset.sum_congr rfl fun j _ => ?_
      have : (∑ k, G j k * w' k) = ∑ k : T, G j k * w ⟨k, k.2⟩ := by
        rw [← Finset.sum_subset (Finset.subset_univ T)]
        · rw [← Finset.sum_coe_sort T]
          refine Finset.sum_congr rfl fun k _ => ?_
          simp [hw']
        · intro k _ hk
          simp [hw', hk]
      have hj : w' j = w j := by simp [hw']
      rw [this, hj]
      rfl
    · intro j _ hj
      simp [hw', hj]
  rw [e1, e2] at h
  exact h

lemma det_ne_zero_of_quad {ι : Type*} [Fintype ι] [DecidableEq ι] (M : Matrix ι ι ℝ) {g : ℝ} (hg : 0 < g)
    (h : ∀ w : ι → ℝ, g * (w ⬝ᵥ w) ≤ w ⬝ᵥ M *ᵥ w) : M.det ≠ 0 := by
  intro hdet
  obtain ⟨v, hv, hMv⟩ := Matrix.exists_mulVec_eq_zero_iff.2 hdet
  apply hv
  have := h v
  rw [hMv, dotProduct_zero] at this
  have h0 : v ⬝ᵥ v ≤ 0 := by
    by_contra hne
    have hne' : 0 < v ⬝ᵥ v := not_le.1 hne
    nlinarith
  exact dotProduct_self_eq_zero.1 (le_antisymm h0 (Finset.sum_nonneg fun i _ => mul_self_nonneg _))

/-- The quadratic form of the equicorrelated matrix `1/2 + (1/2) δ`. -/
lemma quad_equicorr (k : ℕ) (w : Fin k → ℝ) :
    (1 / 2) * (w ⬝ᵥ w) ≤ w ⬝ᵥ (Matrix.of fun j j' : Fin k => (1 / 2 : ℝ) + if j = j' then 1 / 2 else 0) *ᵥ w := by
  have h1 : ∀ j, ((Matrix.of fun j j' : Fin k => (1 / 2 : ℝ) + if j = j' then 1 / 2 else 0) *ᵥ w) j
      = (∑ l, w l) / 2 + w j / 2 := by
    intro j
    show ∑ l, ((1 / 2 : ℝ) + if j = l then 1 / 2 else 0) * w l = _
    have e : ∀ l, ((1 / 2 : ℝ) + if j = l then 1 / 2 else 0) * w l
        = (1 / 2) * w l + (if j = l then (1 / 2) * w l else 0) := by
      intro l; split_ifs <;> ring
    simp_rw [e]
    rw [Finset.sum_add_distrib, Finset.sum_ite_eq, ← Finset.mul_sum]
    simp only [Finset.mem_univ, ite_true]
    ring
  have h2 : w ⬝ᵥ (Matrix.of fun j j' : Fin k => (1 / 2 : ℝ) + if j = j' then 1 / 2 else 0) *ᵥ w
      = (∑ l, w l) ^ 2 / 2 + (w ⬝ᵥ w) / 2 := by
    show ∑ j, w j * ((Matrix.of fun j j' : Fin k => (1 / 2 : ℝ) + if j = j' then 1 / 2 else 0) *ᵥ w) j = _
    simp_rw [h1]
    have e : ∀ j, w j * ((∑ l, w l) / 2 + w j / 2) = ((∑ l, w l) / 2) * w j + (1 / 2) * (w j * w j) := by
      intro j; ring
    simp_rw [e]
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum]
    show (∑ l, w l) / 2 * (∑ l, w l) + 1 / 2 * (∑ j, w j * w j) = (∑ l, w l) ^ 2 / 2 + (∑ j, w j * w j) / 2
    ring
  rw [h2]
  have := sq_nonneg (∑ l, w l)
  linarith

end Quad



section Gen

lemma lambdaMin_ge {tr : TruthSeq} {m : ℕ → ℕ} {B : ∀ n, Matrix (Fin (tr.p n)) (Fin (m n)) ℝ}
    (hP : ∀ n, tr.Px n = gdes (B n)) (hU : ∀ n j, B n j ⬝ᵥ B n j = 1)
    (G : ∀ n, Matrix (Fin (tr.p n)) (Fin (tr.p n)) ℝ) (hG : ∀ n j k, B n j ⬝ᵥ B n k = G n j k)
    {g : ℝ} (hq : ∀ n (w : Fin (tr.p n) → ℝ), g * (w ⬝ᵥ w) ≤ w ⬝ᵥ G n *ᵥ w)
    (n : ℕ) (T : Finset (Fin (tr.p n))) (hT : T.Nonempty) : g ≤ lambdaMin (corrMat tr n T) := by
  haveI : Nonempty T := hT.to_subtype
  have hC : corrMat tr n T = Matrix.of fun j k : T => G n j k := by
    ext j k
    simp only [corrMat, Matrix.of_apply]
    rw [ts_corr (hP n) (hU n), hG]
  have hH : (Matrix.of fun j k : T => G n j k).IsHermitian := by
    ext j k
    simp only [Matrix.conjTranspose_apply, Matrix.of_apply, star_trivial]
    rw [← hG, ← hG, dotProduct_comm]
  rw [hC]
  exact (le_lambdaMin_iff hH g).2 (quad_sub (hq n) T)

/-- `NoNearCollinearity` from a uniform eigenvalue floor `g ≥ 0`: `n λ_min ≥ g` for `n ≥ 1`. -/
lemma noNearCollinearity_of_floor {tr : TruthSeq} {cψ g : ℝ} (hg : 0 ≤ g) (hcg : cψ ≤ g)
    (h : ∀ n (T : Finset (Fin (tr.p n))), T.Nonempty → g ≤ lambdaMin (corrMat tr n T)) :
    NoNearCollinearity tr cψ := by
  refine ⟨fun c _ => ⟨1, fun n hn T hT _ => ?_⟩⟩
  have h1 := h n T hT
  have h2 : (1 : ℝ) ≤ n := by exact_mod_cast hn
  nlinarith

end Gen

/-! ## Case 1: A7′(b) does not follow -/
section Case1

/-- `c = √(1 - ρ²)`. -/
def ce1c (ρ : ℝ) : ℝ := Real.sqrt (1 - ρ ^ 2)

lemma ce1c_sq {ρ : ℝ} (h0 : 0 < ρ) (h1 : ρ < 1) : ce1c ρ ^ 2 = 1 - ρ ^ 2 :=
  Real.sq_sqrt (by nlinarith)

/-- Loadings: `x₁ = z₁`, `x₂ = ρ z₁ + c z₂`, `x₃ = z₃`, so `Corr(x₁,x₂) = ρ` and `x₃` is independent. -/
def ce1A (ρ : ℝ) : Matrix (Fin 3) (Fin 3) ℝ := !![1, 0, 0; ρ, ce1c ρ, 0; 0, 0, 1]

/-- The correlation matrix of `(x₁, x₂, x₃)`. -/
def ce1G (ρ : ℝ) : Matrix (Fin 3) (Fin 3) ℝ := !![1, ρ, 0; ρ, 1, 0; 0, 0, 1]

lemma ce1_gram {ρ : ℝ} (h0 : 0 < ρ) (h1 : ρ < 1) (j k : Fin 3) :
    ce1A ρ j ⬝ᵥ ce1A ρ k = ce1G ρ j k := by
  have hc := ce1c_sq h0 h1
  fin_cases j <;> fin_cases k <;> simp [ce1A, ce1G, dotProduct, Fin.sum_univ_three] <;> nlinarith [hc]

lemma ce1_unit {ρ : ℝ} (h0 : 0 < ρ) (h1 : ρ < 1) (j : Fin 3) : ce1A ρ j ⬝ᵥ ce1A ρ j = 1 := by
  rw [ce1_gram h0 h1]; fin_cases j <;> simp [ce1G]

lemma ce1_quad {ρ : ℝ} (h0 : 0 < ρ) (w : Fin 3 → ℝ) :
    (1 - ρ) * (w ⬝ᵥ w) ≤ w ⬝ᵥ ce1G ρ *ᵥ w := by
  simp [ce1G, dotProduct, Matrix.mulVec, Fin.sum_univ_three]
  nlinarith [mul_nonneg h0.le (sq_nonneg (w 0 + w 1)), mul_nonneg h0.le (sq_nonneg (w 2))]

/-- The full problem: `p = 3`, `y = x₁ + β₂ x₂ + ε`, `β₂(n) = -ρ + 1/(n+1)`, `σ* = 1`. -/
def ce1Full (ρ : ℝ) : TruthSeq where
  p := fun _ => 3
  Px := fun _ => gdes (ce1A ρ)
  Px_prob := fun _ => inferInstance
  α := fun _ => 0
  β := fun n => ![1, -ρ + 1 / ((n : ℝ) + 1), 0]
  σ := fun _ => 1

/-- The candidate set `𝒞 = {x₂, x₃}`, as an embedding `Fin 2 ↪ Fin 3`. -/
def ce1Emb : Fin 2 ↪ Fin 3 where
  toFun := ![1, 2]
  inj' := by decide

@[simp] lemma ce1Emb_apply (i : Fin 2) : ce1Emb i = ![1, 2] i := rfl

/-- The candidate problem `(α_𝒞, β^𝒞, σ_𝒞) = (0, (1/(n+1), 0), √(2 - ρ²))`. -/
def ce1Cand (ρ : ℝ) : TruthSeq where
  p := fun _ => 2
  Px := fun _ => gdes ((ce1A ρ).submatrix ce1Emb id)
  Px_prob := fun _ => inferInstance
  α := fun _ => 0
  β := fun n => ![1 / ((n : ℝ) + 1), 0]
  σ := fun _ => Real.sqrt (2 - ρ ^ 2)

instance ce1Full_neZero (ρ : ℝ) (n : ℕ) : NeZero ((ce1Full ρ).p n) := ⟨by show (3 : ℕ) ≠ 0; norm_num⟩

instance ce1Cand_neZero (ρ : ℝ) (n : ℕ) : NeZero ((ce1Cand ρ).p n) := ⟨by show (2 : ℕ) ≠ 0; norm_num⟩

/-- The row law `Q_n` of the candidate pair `(x_𝒞, y)`. -/
def ce1Q (ρ : ℝ) (n : ℕ) : Measure ((Fin ((ce1Cand ρ).p n) → ℝ) × ℝ) :=
  candQ ((ce1A ρ).submatrix ce1Emb id) ((ce1Full ρ).β n ᵥ* ce1A ρ)

lemma ce1_vF' (ρ b2 : ℝ) :
    (![1, b2, 0] : Fin 3 → ℝ) ᵥ* ce1A ρ = ![1 + b2 * ρ, b2 * ce1c ρ, 0] := by
  ext j
  fin_cases j <;> simp [ce1A, Matrix.vecMul, dotProduct, Fin.sum_univ_three]

lemma ce1_vC' (ρ δ : ℝ) :
    (![δ, 0] : Fin 2 → ℝ) ᵥ* (ce1A ρ).submatrix ce1Emb id = ![δ * ρ, δ * ce1c ρ, 0] := by
  ext j
  fin_cases j <;> simp [ce1A, Matrix.vecMul, dotProduct, Fin.sum_univ_two, Matrix.submatrix_apply]

lemma ce1_d {ρ : ℝ} (n : ℕ) :
    (ce1Full ρ).β n ᵥ* ce1A ρ - (ce1Cand ρ).β n ᵥ* (ce1A ρ).submatrix ce1Emb id
      = ![1 - ρ ^ 2, -ρ * ce1c ρ, 0] := by
  have e1 : (ce1Full ρ).β n ᵥ* ce1A ρ
      = ![1 + (-ρ + 1 / ((n : ℝ) + 1)) * ρ, (-ρ + 1 / ((n : ℝ) + 1)) * ce1c ρ, 0] :=
    ce1_vF' ρ _
  have e2 : (ce1Cand ρ).β n ᵥ* (ce1A ρ).submatrix ce1Emb id
      = ![1 / ((n : ℝ) + 1) * ρ, 1 / ((n : ℝ) + 1) * ce1c ρ, 0] := ce1_vC' ρ _
  rw [e1, e2]
  ext j
  fin_cases j <;> simp <;> ring

lemma ce1_gramC {ρ : ℝ} (h0 : 0 < ρ) (h1 : ρ < 1) :
    (ce1A ρ).submatrix ce1Emb id * ((ce1A ρ).submatrix ce1Emb id)ᵀ = (1 : Matrix (Fin 2) (Fin 2) ℝ) := by
  have hc := ce1c_sq h0 h1
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_three, ce1A, Matrix.one_apply, Matrix.submatrix_apply] <;>
    nlinarith [hc]

lemma ce1_perp {ρ : ℝ} (h0 : 0 < ρ) (h1 : ρ < 1) (i : Fin 2) :
    ((ce1A ρ).submatrix ce1Emb id) i ⬝ᵥ (![1 - ρ ^ 2, -ρ * ce1c ρ, 0] : Fin 3 → ℝ) = 0 := by
  have hc := ce1c_sq h0 h1
  have h2 : ρ * ce1c ρ ^ 2 = ρ * (1 - ρ ^ 2) := by rw [hc]
  fin_cases i <;> simp [ce1A, dotProduct, Fin.sum_univ_three, Matrix.submatrix_apply] <;> nlinarith [h2]

lemma ce1_dd {ρ : ℝ} (h0 : 0 < ρ) (h1 : ρ < 1) :
    (![1 - ρ ^ 2, -ρ * ce1c ρ, 0] : Fin 3 → ℝ) ⬝ᵥ ![1 - ρ ^ 2, -ρ * ce1c ρ, 0] + 1 = 2 - ρ ^ 2 := by
  have hc := ce1c_sq h0 h1
  have h2 : ρ ^ 2 * ce1c ρ ^ 2 = ρ ^ 2 * (1 - ρ ^ 2) := by rw [hc]
  simp [dotProduct, Fin.sum_univ_three]
  nlinarith [h2]

lemma ce1_setup {ρ : ℝ} (h0 : 0 < ρ) (h1 : ρ < 1) (n : ℕ) :
    CandSetup (ce1Cand ρ) n ((ce1A ρ).submatrix ce1Emb id) ((ce1Full ρ).β n ᵥ* ce1A ρ) := by
  refine ⟨rfl, rfl, ?_, ?_, ?_⟩
  · show ((ce1A ρ).submatrix ce1Emb id * ((ce1A ρ).submatrix ce1Emb id)ᵀ).det ≠ 0
    rw [ce1_gramC h0 h1, Matrix.det_one]
    exact one_ne_zero
  · intro i
    rw [ce1_d]
    exact ce1_perp h0 h1 i
  · rw [ce1_d, ce1_dd h0 h1]
    rfl

theorem ce1_candGR {ρ : ℝ} (h0 : 0 < ρ) (h1 : ρ < 1) :
    CandGaussianResidual (ce1Cand ρ) (ce1Q ρ) (fun n => Data n ((ce1Full ρ).p n))
      (fun n => (ce1Full ρ).iidLaw n) (fun n D => candProjectData ce1Emb D) :=
  candGR_of_gram (trF := ce1Full ρ) (trC := ce1Cand ρ) (m := fun _ => 3) (fun _ => ce1A ρ)
    (fun _ => ce1Emb) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun n => ce1_setup h0 h1 n)

/-! ### The full model satisfies A1–A6, A7′ -/

lemma ce1_hG {ρ : ℝ} (h0 : 0 < ρ) (h1 : ρ < 1) (n : ℕ) (j k : Fin ((ce1Full ρ).p n)) :
    ce1A ρ j ⬝ᵥ ce1A ρ k = ce1G ρ j k := ce1_gram h0 h1 j k

lemma ce1_lambda {ρ : ℝ} (h0 : 0 < ρ) (h1 : ρ < 1) (n : ℕ) (T : Finset (Fin ((ce1Full ρ).p n)))
    (hT : T.Nonempty) : 1 - ρ ≤ lambdaMin (corrMat (ce1Full ρ) n T) :=
  lambdaMin_ge (tr := ce1Full ρ) (m := fun _ => 3) (B := fun _ => ce1A ρ) (fun _ => rfl)
    (fun _ j => ce1_unit h0 h1 j) (fun _ => ce1G ρ) (fun n j k => ce1_gram h0 h1 j k)
    (fun _ w => ce1_quad h0 w) n T hT

lemma ce1_S0_sub (ρ : ℝ) (n : ℕ) : (ce1Full ρ).S0 n ⊆ {0, 1} := by
  intro j hj
  simp only [TruthSeq.S0, Finset.mem_filter, Finset.mem_univ, true_and] at hj
  fin_cases j <;> simp [ce1Full] at hj ⊢ <;>
    first
    | exact Finset.mem_insert_self _ _
    | exact Finset.mem_insert_of_mem (Finset.mem_singleton_self _)

lemma ce1_zero_mem (ρ : ℝ) (n : ℕ) : (0 : Fin ((ce1Full ρ).p n)) ∈ (ce1Full ρ).S0 n := by
  have : (ce1Full ρ).β n 0 ≠ 0 := by show (1 : ℝ) ≠ 0; norm_num
  simp only [TruthSeq.S0, Finset.mem_filter, Finset.mem_univ, true_and]
  exact this

theorem ce1_full_assumptions {ρ : ℝ} (h0 : 0 < ρ) (h1 : ρ < 1) :
    GaussianLinearModel (ce1Full ρ) (fun n => (ce1Full ρ).iidLaw n) ∧ Sparsity (ce1Full ρ) 2 ∧
    Dimension (ce1Full ρ) 2 ∧ SubGaussian (ce1Full ρ) 1 ∧ NoNearCollinearity (ce1Full ρ) (1 - ρ) ∧
    BoundedSNR (ce1Full ρ) 2 ∧ SmallSetFloor (ce1Full ρ) 2 (Real.sqrt (1 - ρ)) := by
  have hc := ce1c_sq h0 h1
  refine ⟨⟨fun _ => one_pos, fun _ => rfl⟩, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · refine ⟨fun n => ?_⟩
    calc ((ce1Full ρ).S0 n).card ≤ ({0, 1} : Finset (Fin ((ce1Full ρ).p n))).card :=
          Finset.card_le_card (ce1_S0_sub ρ n)
      _ ≤ 2 := Finset.card_le_two
  · refine ⟨fun n hn => ⟨(show (2 : ℕ) ≤ 3 by norm_num), ?_⟩⟩
    have h2 : (2 : ℝ) ≤ n := by exact_mod_cast hn
    show ((3 : ℕ) : ℝ) ≤ (n : ℝ) ^ (2 : ℝ)
    rw [Real.rpow_two]
    push_cast
    nlinarith
  · exact gd_subGaussian (tr := ce1Full ρ) (m := fun _ => 3) (B := fun _ => ce1A ρ) (fun _ => rfl)
      (fun _ j => ce1_unit h0 h1 j) le_rfl
  · exact noNearCollinearity_of_floor (by linarith) le_rfl (fun n T hT => ce1_lambda h0 h1 n T hT)
  · refine gd_boundedSNR (tr := ce1Full ρ) (m := fun _ => 3) (B := fun _ => ce1A ρ) (fun _ => rfl) ?_
    intro n
    have e : (ce1Full ρ).β n ᵥ* ce1A ρ
        = ![1 + (-ρ + 1 / ((n : ℝ) + 1)) * ρ, (-ρ + 1 / ((n : ℝ) + 1)) * ce1c ρ, 0] := ce1_vF' ρ _
    rw [e]
    set δ : ℝ := 1 / ((n : ℝ) + 1) with hδ
    have hδ0 : 0 < δ := by positivity
    have hδ1 : δ ≤ 1 := by
      rw [hδ, div_le_one (by positivity)]
      have : (0 : ℝ) ≤ n := Nat.cast_nonneg n
      linarith
    have h2 : (-ρ + δ) ^ 2 * ce1c ρ ^ 2 = (-ρ + δ) ^ 2 * (1 - ρ ^ 2) := by rw [hc]
    show _ ≤ 2 * (1 : ℝ) ^ 2
    simp [dotProduct, Fin.sum_univ_three]
    nlinarith [h2, sq_nonneg ρ, mul_nonneg hδ0.le hδ0.le]
  · refine ⟨fun n J hJ hJc => ?_⟩
    have hne : ((ce1Full ρ).S0 n ∪ J).Nonempty := ⟨(0 : Fin ((ce1Full ρ).p n)), Finset.mem_union_left _ (ce1_zero_mem ρ n)⟩
    have := ce1_lambda h0 h1 n _ hne
    rw [Real.sq_sqrt (by linarith)]
    exact this

/-- A7′(b) holds in the full model from some index on, for every fixed `C_β`. -/
theorem ce1_full_betaMin {ρ : ℝ} (h0 : 0 < ρ) (h1 : ρ < 1) (Cβ : ℝ) (hCβ : 0 < Cβ) :
    ∃ nβ : ℕ, ∀ n : ℕ, nβ ≤ n → BetaMinAt (ce1Full ρ) (Real.sqrt (1 - ρ)) Cβ n := by
  have hφ : 0 < Real.sqrt (1 - ρ) := Real.sqrt_pos.2 (by linarith)
  set φ : ℝ := Real.sqrt (1 - ρ) with hφdef
  have hε : 0 < φ * (ρ / 2) / Cβ := by positivity
  obtain ⟨N, hN⟩ := tNp_le _ hε
  refine ⟨max (max N 2) ⌈2 / ρ⌉₊, fun n hn j hj => ?_⟩
  have hnN : N ≤ n := le_trans (le_trans (le_max_left _ _) (le_max_left _ _)) hn
  have hn2 : 2 ≤ n := le_trans (le_trans (le_max_right _ _) (le_max_left _ _)) hn
  have hnρ : ⌈2 / ρ⌉₊ ≤ n := le_trans (le_max_right _ _) hn
  have hn2r : (2 : ℝ) ≤ n := by exact_mod_cast hn2
  have hnρr : 2 / ρ ≤ (n : ℝ) := (Nat.le_ceil _).trans (by exact_mod_cast hnρ)
  have hδ : 1 / ((n : ℝ) + 1) ≤ ρ / 2 := by
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]
    have := (div_le_iff₀ h0).1 hnρr
    nlinarith
  have ht : tNp n 3 ≤ φ * (ρ / 2) / Cβ := by
    have := hN n hnN 3 (by norm_num) (by push_cast; nlinarith)
    exact this
  have hsd : (ce1Full ρ).sd n j = 1 := ts_sd (tr := ce1Full ρ) (B := ce1A ρ) rfl (fun j => ce1_unit h0 h1 j) j
  have hb : ρ / 2 ≤ |(ce1Full ρ).β n j| := by
    simp only [TruthSeq.S0, Finset.mem_filter, Finset.mem_univ, true_and] at hj
    fin_cases j
    · simp [ce1Full]; linarith
    · simp only [ce1Full] at hj ⊢
      simp only [Fin.mk_one, Matrix.cons_val_one, Matrix.cons_val_zero] at hj ⊢
      rw [le_abs]; right; linarith
    · simp [ce1Full] at hj
  show Cβ * tNp n 3 ≤ φ * (ce1Full ρ).beff n j
  unfold TruthSeq.beff
  rw [hsd]
  have hσ1 : (ce1Full ρ).σ n = 1 := rfl
  rw [hσ1, mul_one, div_one]
  have h3 : Cβ * tNp n 3 ≤ φ * (ρ / 2) := by
    calc Cβ * tNp n 3 ≤ Cβ * (φ * (ρ / 2) / Cβ) := mul_le_mul_of_nonneg_left ht hCβ.le
      _ = φ * (ρ / 2) := by field_simp
  calc Cβ * tNp n 3 ≤ φ * (ρ / 2) := h3
    _ ≤ φ * |(ce1Full ρ).β n j| := mul_le_mul_of_nonneg_left hb hφ.le

lemma ce1_cand_unit {ρ : ℝ} (h0 : 0 < ρ) (h1 : ρ < 1) (n : ℕ) (j : Fin ((ce1Cand ρ).p n)) :
    ((ce1A ρ).submatrix ce1Emb id) j ⬝ᵥ ((ce1A ρ).submatrix ce1Emb id) j = 1 := by
  exact ce1_unit h0 h1 (ce1Emb j)

/-- Candidate A7′(b) fails: for every `C_β > 0` and `φ > 0`, `β^𝒞`-min fails at infinitely many `n`. -/
theorem ce1_cand_not_betaMin {ρ : ℝ} (h0 : 0 < ρ) (h1 : ρ < 1) (Cβ : ℝ) (hCβ : 0 < Cβ) (φ : ℝ)
    (hφ : 0 < φ) : ¬ ∃ nβ : ℕ, ∀ n : ℕ, nβ ≤ n → BetaMinAt (ce1Cand ρ) φ Cβ n := by
  rintro ⟨nβ, h⟩
  set s : ℝ := Real.sqrt (2 - ρ ^ 2) with hs
  have hs0 : 0 < s := Real.sqrt_pos.2 (by nlinarith)
  set K : ℝ := 2 * φ ^ 2 / (Cβ ^ 2 * s ^ 2) with hK
  set n : ℕ := max nβ (max 1 (⌈K⌉₊ + 1)) with hn
  have hnβ : nβ ≤ n := le_max_left _ _
  have hn1 : 1 ≤ n := le_trans (le_max_left _ _) (le_max_right _ _)
  have hnK : K < n := by
    have h1' : ⌈K⌉₊ + 1 ≤ n := le_trans (le_max_right _ _) (le_max_right _ _)
    have h2' : K ≤ (⌈K⌉₊ : ℝ) := Nat.le_ceil K
    have h3' : ((⌈K⌉₊ + 1 : ℕ) : ℝ) ≤ n := by exact_mod_cast h1'
    push_cast at h3'
    linarith
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn1
  have hne0 : (ce1Cand ρ).β n 0 ≠ 0 := by
    show 1 / ((n : ℝ) + 1) ≠ 0
    positivity
  have hmem : (0 : Fin ((ce1Cand ρ).p n)) ∈ (ce1Cand ρ).S0 n := by
    simp only [TruthSeq.S0, Finset.mem_filter, Finset.mem_univ, true_and]
    exact hne0
  have hbm := h n hnβ (0 : Fin ((ce1Cand ρ).p n)) hmem
  have hsd : (ce1Cand ρ).sd n (0 : Fin ((ce1Cand ρ).p n)) = 1 :=
    ts_sd (tr := ce1Cand ρ) (B := (ce1A ρ).submatrix ce1Emb id) rfl (fun j => ce1_cand_unit h0 h1 n j) 0
  have hbeff : (ce1Cand ρ).beff n (0 : Fin ((ce1Cand ρ).p n)) = 1 / ((n : ℝ) + 1) / s := by
    unfold TruthSeq.beff
    rw [hsd]
    have : (ce1Cand ρ).β n (0 : Fin ((ce1Cand ρ).p n)) = 1 / ((n : ℝ) + 1) := rfl
    rw [this, abs_of_pos (by positivity), mul_one]
    rfl
  change Cβ * tNp n 2 ≤ φ * (ce1Cand ρ).beff n (0 : Fin ((ce1Cand ρ).p n)) at hbm
  rw [hbeff] at hbm
  have ht2 := tNp_two_sq_ge n hn1
  have ht0 : 0 ≤ tNp n 2 := Real.sqrt_nonneg _
  set t : ℝ := tNp n 2 with htdef
  -- from `Cβ t ≤ φ / ((n+1) s)` : `Cβ t s (n+1) ≤ φ`
  have h4 : Cβ * t * (s * ((n : ℝ) + 1)) ≤ φ := by
    have : φ * (1 / ((n : ℝ) + 1) / s) * (s * ((n : ℝ) + 1)) = φ := by field_simp
    calc Cβ * t * (s * ((n : ℝ) + 1)) ≤ φ * (1 / ((n : ℝ) + 1) / s) * (s * ((n : ℝ) + 1)) :=
          mul_le_mul_of_nonneg_right hbm (by positivity)
      _ = φ := this
  have h5 : (Cβ * t * (s * ((n : ℝ) + 1))) ^ 2 ≤ φ ^ 2 := by
    apply pow_le_pow_left₀ (by positivity) h4
  have h6 : Cβ ^ 2 * s ^ 2 * (n : ℝ) ^ 2 * t ^ 2 ≤ φ ^ 2 := by
    have : (n : ℝ) ^ 2 ≤ ((n : ℝ) + 1) ^ 2 := by nlinarith
    have h7 : Cβ ^ 2 * t ^ 2 * s ^ 2 * (n : ℝ) ^ 2 ≤ Cβ ^ 2 * t ^ 2 * s ^ 2 * ((n : ℝ) + 1) ^ 2 :=
      mul_le_mul_of_nonneg_left this (by positivity)
    nlinarith [h5, h7]
  -- `1 ≤ 2 n t²`
  have h8 : 1 ≤ 2 * (n : ℝ) * t ^ 2 := by
    have := ht2
    rw [div_le_iff₀ (by positivity)] at this
    nlinarith
  have h9 : Cβ ^ 2 * s ^ 2 * (n : ℝ) ≤ 2 * φ ^ 2 := by
    have hpos : 0 < Cβ ^ 2 * s ^ 2 * (n : ℝ) := by positivity
    have : Cβ ^ 2 * s ^ 2 * (n : ℝ) * (1) ≤ Cβ ^ 2 * s ^ 2 * (n : ℝ) * (2 * (n : ℝ) * t ^ 2) :=
      mul_le_mul_of_nonneg_left h8 hpos.le
    nlinarith [h6]
  have hKn : K * (Cβ ^ 2 * s ^ 2) < (n : ℝ) * (Cβ ^ 2 * s ^ 2) :=
    mul_lt_mul_of_pos_right hnK (by positivity)
  have : K * (Cβ ^ 2 * s ^ 2) = 2 * φ ^ 2 := by rw [hK]; field_simp
  nlinarith [hKn, this, h9]

/-- **Candidate A7′(b) does not follow from full-model A1–A7′ and A9′** (Lemma `A3:R`(e), first negative claim). -/
theorem _root_.SmcBvs.cand_betaMin_not_implied (ρ : ℝ) (hρ0 : 0 < ρ) (hρ1 : ρ < 1) :
    -- the full model satisfies A1–A6 and A7′(a) ...
    (GaussianLinearModel (ce1Full ρ) (fun n => (ce1Full ρ).iidLaw n) ∧ Sparsity (ce1Full ρ) 2 ∧
      Dimension (ce1Full ρ) 2 ∧ SubGaussian (ce1Full ρ) 1 ∧ NoNearCollinearity (ce1Full ρ) (1 - ρ) ∧
      BoundedSNR (ce1Full ρ) 2 ∧ SmallSetFloor (ce1Full ρ) 2 (Real.sqrt (1 - ρ))) ∧
    -- ... and A7′(b), for every fixed `C_β`, from some index on ...
    (∀ Cβ : ℝ, 0 < Cβ → ∃ nβ : ℕ, ∀ n : ℕ, nβ ≤ n →
      BetaMinAt (ce1Full ρ) (Real.sqrt (1 - ρ)) Cβ n) ∧
    -- ... the candidate problem satisfies A9′ ...
    CandGaussianResidual (ce1Cand ρ) (ce1Q ρ) (fun n => Data n ((ce1Full ρ).p n))
      (fun n => (ce1Full ρ).iidLaw n) (fun n D => candProjectData ce1Emb D) ∧
    -- ... yet candidate A7′(b) fails for every `C_β > 0` and every `φ ∈ (0, 1]`.
    (∀ Cβ : ℝ, 0 < Cβ → ∀ φ : ℝ, 0 < φ → φ ≤ 1 →
      ¬ ∃ nβ : ℕ, ∀ n : ℕ, nβ ≤ n → BetaMinAt (ce1Cand ρ) φ Cβ n) :=
  ⟨ce1_full_assumptions hρ0 hρ1, fun Cβ hCβ => ce1_full_betaMin hρ0 hρ1 Cβ hCβ, ce1_candGR hρ0 hρ1,
    fun Cβ hCβ φ hφ _ => ce1_cand_not_betaMin hρ0 hρ1 Cβ hCβ φ hφ⟩

end Case1



/-! ## Case 2: A10 does not follow -/
section Case2

/-- `a = √(1/2)`. -/
def ce2a : ℝ := Real.sqrt (1 / 2)

lemma ce2a_sq : ce2a ^ 2 = 1 / 2 := Real.sq_sqrt (by norm_num)

/-- Loadings: `x_j = a z₀ + a z_{j+1}`, i.e. `x_j = √(1/2) Z₀ + √(1/2) Z_j` with `Z₀, Z₁, …` i.i.d. `N(0,1)`:
unit variances and common correlation `1/2`. -/
def ce2A (n : ℕ) : Matrix (Fin (n + 2)) (Fin (n + 3)) ℝ :=
  Matrix.of fun j k => ce2a * ((if k = 0 then 1 else 0) + (if k = j.succ then 1 else 0))

lemma zero_ne_succ' {n : ℕ} (j : Fin (n + 2)) : (0 : Fin (n + 3)) ≠ j.succ := (Fin.succ_ne_zero j).symm

lemma ce2_gram (n : ℕ) (j j' : Fin (n + 2)) :
    ce2A n j ⬝ᵥ ce2A n j' = (1 / 2 : ℝ) + if j = j' then 1 / 2 else 0 := by
  have h := ce2a_sq
  unfold dotProduct
  rw [Fin.sum_univ_succ]
  have e0 : ∀ i : Fin (n + 2), ce2A n j i.succ * ce2A n j' i.succ
      = ce2a ^ 2 * ((if i = j then 1 else 0) * (if i = j' then 1 else 0)) := by
    intro i
    simp only [ce2A, Matrix.of_apply, Fin.succ_ne_zero, ite_false, Fin.succ_inj]
    ring
  simp_rw [e0]
  have e1 : ce2A n j 0 * ce2A n j' 0 = ce2a ^ 2 := by
    simp only [ce2A, Matrix.of_apply, zero_ne_succ', ite_false, ite_true]
    ring
  rw [e1, ← Finset.mul_sum]
  by_cases hj : j = j'
  · subst hj
    simp
    nlinarith [h]
  · have : ∀ i : Fin (n + 2), (if i = j then (1:ℝ) else 0) * (if i = j' then 1 else 0) = 0 := by
      intro i
      by_cases h1 : i = j
      · subst h1; simp [hj]
      · simp [h1]
    simp [this, hj]
    nlinarith [h]

lemma ce2_unit (n : ℕ) (j : Fin (n + 2)) : ce2A n j ⬝ᵥ ce2A n j = 1 := by
  rw [ce2_gram]; norm_num

/-- The true coefficient vector `β* = e₁`. -/
def ce2e (n : ℕ) : Fin (n + 2) → ℝ := Pi.single 0 1

lemma ce2e_apply (n : ℕ) (j : Fin (n + 2)) : ce2e n j = if j = 0 then 1 else 0 := by
  unfold ce2e; simp [Pi.single_apply]

/-- The full problem: `p_n = n + 2`, `y = x₁ + ε`, `σ* = 1`. -/
def ce2Full : TruthSeq where
  p := fun n => n + 2
  Px := fun n => gdes (ce2A n)
  Px_prob := fun _ => inferInstance
  α := fun _ => 0
  β := fun n => ce2e n
  σ := fun _ => 1

/-- The candidate set `𝒞 = {2, …, p}`, as an embedding `Fin (n+1) ↪ Fin (n+2)`. -/
def ce2Emb (n : ℕ) : Fin (n + 1) ↪ Fin (n + 2) := ⟨Fin.succ, Fin.succ_injective _⟩

/-- The projection coefficients `β^𝒞_j = ρ / (1 + (|𝒞| - 1) ρ) = 1 / (n + 2)`, the same for every `j ∈ 𝒞`. -/
def ce2βC (n : ℕ) : Fin (n + 1) → ℝ := fun _ => 1 / ((n : ℝ) + 2)

/-- The residual direction `d = (β* ᵀ A) - (β^𝒞 ᵀ A_𝒞)`; the residual of the projection is `dᵀz + ε`. -/
def ce2d (n : ℕ) : Fin (n + 3) → ℝ :=
  (ce2e n ᵥ* ce2A n) - ce2βC n ᵥ* (ce2A n).submatrix (ce2Emb n) id

/-- The candidate problem `(α_𝒞, β^𝒞, σ_𝒞) = (0, (1/(n+2))·𝟙, √(‖d‖² + 1))`. -/
def ce2Cand : TruthSeq where
  p := fun n => n + 1
  Px := fun n => gdes ((ce2A n).submatrix (ce2Emb n) id)
  Px_prob := fun _ => inferInstance
  α := fun _ => 0
  β := fun n => ce2βC n
  σ := fun n => Real.sqrt (ce2d n ⬝ᵥ ce2d n + 1)

instance ce2Full_neZero (n : ℕ) : NeZero (ce2Full.p n) := ⟨by show n + 2 ≠ 0; omega⟩

instance ce2Cand_neZero (n : ℕ) : NeZero (ce2Cand.p n) := ⟨by show n + 1 ≠ 0; omega⟩

/-- The row law `Q_n` of the candidate pair `(x_𝒞, y)`. -/
def ce2Q (n : ℕ) : Measure ((Fin (ce2Cand.p n) → ℝ) × ℝ) :=
  candQ ((ce2A n).submatrix (ce2Emb n) id) (ce2Full.β n ᵥ* ce2A n)

lemma ce2_gramC (n : ℕ) :
    (ce2A n).submatrix (ce2Emb n) id * ((ce2A n).submatrix (ce2Emb n) id)ᵀ
      = (Matrix.of fun i i' : Fin (n + 1) => (1 / 2 : ℝ) + if i = i' then 1 / 2 else 0) := by
  ext i i'
  show ce2A n i.succ ⬝ᵥ ce2A n i'.succ = _
  rw [ce2_gram]
  simp [Fin.succ_inj]

lemma ce2_perp (n : ℕ) (i : Fin (n + 1)) :
    ((ce2A n).submatrix (ce2Emb n) id) i ⬝ᵥ ce2d n = 0 := by
  unfold ce2d
  rw [dotProduct_sub, dotProduct_comm _ (ce2e n ᵥ* ce2A n),
    dotProduct_comm _ (ce2βC n ᵥ* _), ← Matrix.dotProduct_mulVec, ← Matrix.dotProduct_mulVec]
  have h1 : (ce2e n) ⬝ᵥ ((ce2A n) *ᵥ (((ce2A n).submatrix (ce2Emb n) id) i)) = 1 / 2 := by
    unfold ce2e
    rw [single_dotProduct]
    show 1 * (ce2A n 0 ⬝ᵥ ce2A n i.succ) = _
    rw [ce2_gram]
    simp [(Fin.succ_ne_zero i).symm]
  have h2 : ce2βC n ⬝ᵥ (((ce2A n).submatrix (ce2Emb n) id) *ᵥ (((ce2A n).submatrix (ce2Emb n) id) i))
      = ((n : ℝ) + 2) / 2 * (1 / ((n : ℝ) + 2)) := by
    have e : ∀ i' : Fin (n + 1),
        ce2βC n i' * ((((ce2A n).submatrix (ce2Emb n) id) *ᵥ (((ce2A n).submatrix (ce2Emb n) id) i)) i')
          = (1 / ((n : ℝ) + 2)) * (1 / 2) + (if i' = i then (1 / ((n : ℝ) + 2)) * (1 / 2) else 0) := by
      intro i'
      show (1 / ((n : ℝ) + 2)) * (ce2A n i'.succ ⬝ᵥ ce2A n i.succ) = _
      rw [ce2_gram]
      by_cases hi : i' = i <;> simp [hi, Fin.succ_inj] <;> ring
    unfold dotProduct
    simp_rw [e]
    rw [Finset.sum_add_distrib, Finset.sum_const, Finset.sum_ite_eq']
    simp
    field_simp
    ring
  rw [h1, h2]
  have : ((n : ℝ) + 2) ≠ 0 := by positivity
  field_simp
  ring

lemma ce2_setup (n : ℕ) :
    CandSetup ce2Cand n ((ce2A n).submatrix (ce2Emb n) id) (ce2Full.β n ᵥ* ce2A n) := by
  refine ⟨rfl, rfl, ?_, ?_, rfl⟩
  · show ((ce2A n).submatrix (ce2Emb n) id * ((ce2A n).submatrix (ce2Emb n) id)ᵀ).det ≠ 0
    rw [ce2_gramC]
    exact det_ne_zero_of_quad _ (g := 1 / 2) (by norm_num) (quad_equicorr (n + 1))
  · intro i
    exact ce2_perp n i

theorem ce2_candGR :
    CandGaussianResidual ce2Cand ce2Q (fun n => Data n (ce2Full.p n))
      (fun n => ce2Full.iidLaw n) (fun n D => candProjectData (ce2Emb n) D) :=
  candGR_of_gram (trF := ce2Full) (trC := ce2Cand) (m := fun n => n + 3) (fun n => ce2A n)
    (fun n => ce2Emb n) (fun _ => rfl) (fun _ => rfl) (fun _ => rfl) (fun n => ce2_setup n)

/-! ### The full model satisfies A1–A6, A7′ -/

lemma ce2_lambda (n : ℕ) (T : Finset (Fin (ce2Full.p n))) (hT : T.Nonempty) :
    1 / 2 ≤ lambdaMin (corrMat ce2Full n T) :=
  lambdaMin_ge (tr := ce2Full) (m := fun n => n + 3) (B := fun n => ce2A n) (fun _ => rfl)
    (fun n j => ce2_unit n j)
    (fun n => Matrix.of fun j k : Fin (n + 2) => (1 / 2 : ℝ) + if j = k then 1 / 2 else 0)
    (fun n j k => ce2_gram n j k)
    (fun n w => quad_equicorr (n + 2) w) n T hT

lemma ce2_single_vecMul (n : ℕ) : ce2e n ᵥ* ce2A n = ce2A n 0 := by
  ext k
  simp [Matrix.vecMul, dotProduct, ce2e_apply]

lemma ce2_S0_sub (n : ℕ) (j : Fin (ce2Full.p n)) (hj : j ∈ ce2Full.S0 n) : j = 0 := by
  simp only [TruthSeq.S0, Finset.mem_filter, Finset.mem_univ, true_and] at hj
  by_contra hne
  apply hj
  exact (ce2e_apply n j).trans (if_neg hne)

lemma ce2_zero_mem (n : ℕ) : (0 : Fin (ce2Full.p n)) ∈ ce2Full.S0 n := by
  simp only [TruthSeq.S0, Finset.mem_filter, Finset.mem_univ, true_and]
  show ce2e n 0 ≠ 0
  rw [ce2e_apply]
  simp

theorem ce2_full_assumptions :
    GaussianLinearModel ce2Full (fun n => ce2Full.iidLaw n) ∧ Sparsity ce2Full 1 ∧
    Dimension ce2Full 2 ∧ SubGaussian ce2Full 1 ∧ NoNearCollinearity ce2Full (1 / 2) ∧
    BoundedSNR ce2Full 1 ∧ SmallSetFloor ce2Full 2 (Real.sqrt (1 / 2)) := by
  refine ⟨⟨fun _ => one_pos, fun _ => rfl⟩, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · refine ⟨fun n => ?_⟩
    apply Finset.card_le_one.2
    intro a ha b hb
    rw [ce2_S0_sub n a ha, ce2_S0_sub n b hb]
  · refine ⟨fun n hn => ⟨(show (2 : ℕ) ≤ n + 2 by omega), ?_⟩⟩
    have h2 : (2 : ℝ) ≤ n := by exact_mod_cast hn
    show ((n + 2 : ℕ) : ℝ) ≤ (n : ℝ) ^ (2 : ℝ)
    rw [Real.rpow_two]
    push_cast
    nlinarith
  · exact gd_subGaussian (tr := ce2Full) (m := fun n => n + 3) (B := fun n => ce2A n) (fun _ => rfl)
      (fun n j => ce2_unit n j) le_rfl
  · exact noNearCollinearity_of_floor (by norm_num) le_rfl (fun n T hT => ce2_lambda n T hT)
  · refine gd_boundedSNR (tr := ce2Full) (m := fun n => n + 3) (B := fun n => ce2A n) (fun _ => rfl) ?_
    intro n
    show (ce2e n ᵥ* ce2A n) ⬝ᵥ (ce2e n ᵥ* ce2A n) ≤ 1 * (1 : ℝ) ^ 2
    rw [ce2_single_vecMul, ce2_unit]
    norm_num
  · refine ⟨fun n J hJ hJc => ?_⟩
    have hne : (ce2Full.S0 n ∪ J).Nonempty :=
      ⟨(0 : Fin (ce2Full.p n)), Finset.mem_union_left _ (ce2_zero_mem n)⟩
    have := ce2_lambda n _ hne
    rw [Real.sq_sqrt (by norm_num)]
    exact this

theorem ce2_full_betaMin (Cβ : ℝ) (hCβ : 0 < Cβ) :
    ∃ nβ : ℕ, ∀ n : ℕ, nβ ≤ n → BetaMinAt ce2Full (Real.sqrt (1 / 2)) Cβ n := by
  have hφ : 0 < Real.sqrt (1 / 2) := Real.sqrt_pos.2 (by norm_num)
  set φ : ℝ := Real.sqrt (1 / 2) with hφdef
  have hε : 0 < φ / Cβ := by positivity
  obtain ⟨N, hN⟩ := tNp_le _ hε
  refine ⟨max N 2, fun n hn j hj => ?_⟩
  have hnN : N ≤ n := le_trans (le_max_left _ _) hn
  have hn2 : 2 ≤ n := le_trans (le_max_right _ _) hn
  have hn2r : (2 : ℝ) ≤ n := by exact_mod_cast hn2
  have ht : tNp n (n + 2) ≤ φ / Cβ := by
    refine hN n hnN (n + 2) (by omega) ?_
    push_cast
    nlinarith
  have hj0 : j = 0 := ce2_S0_sub n j hj
  subst hj0
  have hsd : ce2Full.sd n 0 = 1 :=
    ts_sd (tr := ce2Full) (B := ce2A n) rfl (fun j => ce2_unit n j) 0
  show Cβ * tNp n (n + 2) ≤ φ * ce2Full.beff n 0
  unfold TruthSeq.beff
  rw [hsd]
  have hb : ce2Full.β n 0 = 1 := by
    show ce2e n 0 = 1
    rw [ce2e_apply]; simp
  have hσ1 : ce2Full.σ n = 1 := rfl
  rw [hb, hσ1]
  simp only [abs_one, mul_one, div_one]
  calc Cβ * tNp n (n + 2) ≤ Cβ * (φ / Cβ) := mul_le_mul_of_nonneg_left ht hCβ.le
    _ = φ := by field_simp

lemma ce2_cand_S0 (n : ℕ) : ce2Cand.S0 n = Finset.univ := by
  apply Finset.eq_univ_of_forall
  intro j
  simp only [TruthSeq.S0, Finset.mem_filter, Finset.mem_univ, true_and]
  show 1 / ((n : ℝ) + 2) ≠ 0
  positivity

/-- **Candidate A10 does not follow from full-model A1–A7′ and A9′** (Lemma `A3:R`(e), second negative claim). -/
theorem _root_.SmcBvs.cand_sparsity_not_implied :
    -- the full model satisfies A1–A6 and A7′(a) ...
    (GaussianLinearModel ce2Full (fun n => ce2Full.iidLaw n) ∧ Sparsity ce2Full 1 ∧
      Dimension ce2Full 2 ∧ SubGaussian ce2Full 1 ∧ NoNearCollinearity ce2Full (1 / 2) ∧
      BoundedSNR ce2Full 1 ∧ SmallSetFloor ce2Full 2 (Real.sqrt (1 / 2))) ∧
    -- ... and A7′(b), for every fixed `C_β`, from some index on ...
    (∀ Cβ : ℝ, 0 < Cβ → ∃ nβ : ℕ, ∀ n : ℕ, nβ ≤ n → BetaMinAt ce2Full (Real.sqrt (1 / 2)) Cβ n) ∧
    -- ... the candidate problem satisfies A9′ ...
    CandGaussianResidual ce2Cand ce2Q (fun n => Data n (ce2Full.p n))
      (fun n => ce2Full.iidLaw n) (fun n D => candProjectData (ce2Emb n) D) ∧
    -- ... yet every candidate is in `S₀^𝒞`, `|S₀^𝒞| = |𝒞| = n + 1 → ∞`, so candidate A10 fails for every `s_𝒞`.
    (∀ n : ℕ, (ce2Cand.S0 n).card = ce2Cand.p n) ∧ (∀ sC : ℕ, ¬ Sparsity ce2Cand sC) := by
  refine ⟨ce2_full_assumptions, ce2_full_betaMin, ce2_candGR, ?_, ?_⟩
  · intro n
    rw [ce2_cand_S0, Finset.card_univ, Fintype.card_fin]
  · rintro sC ⟨h⟩
    have h1 := h sC
    rw [ce2_cand_S0, Finset.card_univ, Fintype.card_fin] at h1
    have : ce2Cand.p sC = sC + 1 := rfl
    omega

end Case2


end Cor2CE

end SmcBvs
