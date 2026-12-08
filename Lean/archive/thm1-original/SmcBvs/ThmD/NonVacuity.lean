import Mathlib
import SmcBvs.Assumptions.Basic
import SmcBvs.Probability.Gaussian
import SmcBvs.LinAlg.LambdaMinEig

/-!
# G-d: non-vacuity of the hypotheses of Theorem 1

The hypotheses of `thm_th_dist` (`GaussianLinearModel`, `Sparsity`, `Dimension`, `SubGaussian`,
`NoNearCollinearity`, `BoundedSNR`) are jointly satisfiable for every constant tuple `(s, A, L, c_ψ, κ̄)`
the theorem quantifies over: take `p = 2`, `Pₓ = N(0, I₂)`, `α* = 0`, `β* = 0`, `σ* = 1`
(`nvTruth`, `nonvacuous_general`; the packaged statement is `nonvacuous`). With a nonzero signal (`s ≥ 1`):
`β* = (√κ̄, 0)` (`nvTruthB`, `nonvacuous_signal`) gives `0 < Var(xᵀβ*) = κ̄ σ*²`, so `BoundedSNR` holds with content
(with equality).

Explicit constants: `s₀ = 0`; `p = 2 ≤ n ≤ n^A`; mgf equality for Gaussian linear forms (`n_c = 0`); `Corr = I`,
so `n λ_min = n ≥ c_ψ` for `n ≥ n_c := ⌈c_ψ⌉`; `Var(xᵀβ*) = 0 ≤ κ̄ σ*²` (`a:th-bs`, LOCK v1.1).
-/

noncomputable section
open MeasureTheory ProbabilityTheory Real Finset Matrix

namespace SmcBvs

/-- The non-vacuity instance: `p = 2`, `Pₓ = N(0, I₂)`, `α* = 0`, `β* = 0`, `σ* = 1`. -/
def nvTruth : TruthSeq where
  p := fun _ => 2
  Px := fun _ => stdGaussPi 2
  Px_prob := fun _ => inferInstance
  α := fun _ => 0
  β := fun _ _ => 0
  σ := fun _ => 1

section Coord
variable {N : ℕ}

lemma integral_eval_stdGaussPi (j : Fin N) {f : ℝ → ℝ} (hf : Measurable f) :
    ∫ x, f (x j) ∂(stdGaussPi N) = ∫ y, f y ∂(gaussianReal 0 1) := by
  have h := (measurePreserving_eval (fun _ : Fin N => gaussianReal 0 1) j).map_eq
  rw [← h, integral_map (measurable_pi_apply j).aemeasurable hf.aestronglyMeasurable]
  rfl

lemma integral_coord (j : Fin N) : ∫ x, x j ∂(stdGaussPi N) = 0 := by
  have := integral_eval_stdGaussPi (N := N) j (f := id) measurable_id
  simpa using this.trans integral_id_gaussianReal

lemma integral_coord_sq (j : Fin N) : ∫ x, x j ^ 2 ∂(stdGaussPi N) = 1 := by
  have h := integral_eval_stdGaussPi (N := N) j (f := fun y => y ^ 2) (by fun_prop)
  have h2 : ∫ y, y ^ 2 ∂(gaussianReal 0 (1 : NNReal)) = 1 := by
    have := variance_of_integral_eq_zero (μ := gaussianReal 0 (1 : NNReal)) (X := id) measurable_id.aemeasurable
      (by simpa using integral_id_gaussianReal (μ := 0) (v := 1))
    rw [variance_id_gaussianReal] at this
    simpa using this.symm
  exact h.trans h2

lemma integral_coord_mul (j k : Fin N) (hjk : j ≠ k) : ∫ x, x j * x k ∂(stdGaussPi N) = 0 := by
  have hind := (iIndepFun_pi (μ := fun _ : Fin N => gaussianReal 0 (1 : NNReal))
    (X := fun _ y => y) (fun _ => measurable_id.aemeasurable)).indepFun hjk
  have := hind.integral_mul_eq_mul_integral (measurable_pi_apply j).aestronglyMeasurable
    (measurable_pi_apply k).aestronglyMeasurable
  simp only [Pi.mul_apply] at this
  have h0 : ∫ ω, ω j ∂(Measure.pi fun _ : Fin N => gaussianReal 0 (1 : NNReal)) = 0 := integral_coord j
  rw [stdGaussPi, this, h0, zero_mul]

end Coord

section Fields

lemma nv_mean (n : ℕ) (j : Fin (nvTruth.p n)) : nvTruth.mean n j = 0 := integral_coord j

lemma nv_var (n : ℕ) (j : Fin (nvTruth.p n)) : nvTruth.var n j = 1 := by
  unfold TruthSeq.var
  have := variance_of_integral_eq_zero (μ := nvTruth.Px n) (X := fun x : Fin (nvTruth.p n) → ℝ => x j)
    (measurable_pi_apply j).aemeasurable (integral_coord j)
  rw [this]
  exact integral_coord_sq j

lemma nv_sd (n : ℕ) (j : Fin (nvTruth.p n)) : nvTruth.sd n j = 1 := by
  unfold TruthSeq.sd; rw [nv_var]; simp

lemma nv_zeta (n : ℕ) (j : Fin (nvTruth.p n)) (x : Fin (nvTruth.p n) → ℝ) : nvTruth.zeta n j x = x j := by
  unfold TruthSeq.zeta; rw [nv_mean, nv_sd]; simp

lemma nv_wz (n : ℕ) (w x : Fin (nvTruth.p n) → ℝ) : nvTruth.wz n w x = w ⬝ᵥ x := by
  unfold TruthSeq.wz; simp [nv_zeta, dotProduct]

lemma nv_corr (n : ℕ) (j k : Fin (nvTruth.p n)) : nvTruth.corr n j k = if j = k then 1 else 0 := by
  unfold TruthSeq.corr
  simp only [nv_mean, nv_sd, sub_zero, mul_one, div_one]
  split_ifs with h
  · subst h
    have h : ∫ x, x j * x j ∂(stdGaussPi (nvTruth.p n)) = 1 := by
      simpa [sq] using integral_coord_sq (N := nvTruth.p n) j
    exact h
  · exact integral_coord_mul j k h

lemma nv_S0 (n : ℕ) : nvTruth.S0 n = ∅ := by
  classical
  refine Finset.eq_empty_iff_forall_notMem.2 fun j hj => ?_
  simp [TruthSeq.S0, nvTruth] at hj
  exact Finset.notMem_empty _ hj

end Fields

section Structures

lemma nv_gaussianLinearModel : GaussianLinearModel nvTruth (fun n => nvTruth.iidLaw n) :=
  ⟨fun _ => one_pos, fun _ => rfl⟩

lemma nv_sparsity (s : ℕ) : Sparsity nvTruth s :=
  ⟨fun n => by rw [nv_S0]; simp⟩

lemma nv_dimension {A : ℝ} (hA : 1 ≤ A) : Dimension nvTruth A := by
  refine ⟨fun n hn => ⟨le_rfl, ?_⟩⟩
  have h2 : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have h1 : (n : ℝ) ^ (1 : ℝ) ≤ (n : ℝ) ^ A :=
    Real.rpow_le_rpow_of_exponent_le (by linarith) hA
  rw [Real.rpow_one] at h1
  show ((2 : ℕ) : ℝ) ≤ _
  push_cast; linarith

lemma nv_lintegral_mgf (n : ℕ) (t : ℝ) (w : Fin (nvTruth.p n) → ℝ) :
    ∫⁻ x, ENNReal.ofReal (Real.exp (t * nvTruth.wz n w x)) ∂(nvTruth.Px n)
      = ENNReal.ofReal (Real.exp (t ^ 2 * (w ⬝ᵥ w) / 2)) := by
  simp_rw [nv_wz]
  have hmap : (stdGaussPi (nvTruth.p n)).map (fun z => w ⬝ᵥ z)
      = gaussianReal 0 (NNReal.mk (w ⬝ᵥ w) (dotProduct_self_nonneg' w)) := stdGaussPi_map_dotProduct w
  have hm : Measurable fun z : Fin (nvTruth.p n) → ℝ => w ⬝ᵥ z := by
    unfold dotProduct; fun_prop
  have hg : Measurable fun y : ℝ => ENNReal.ofReal (Real.exp (t * y)) := by fun_prop
  have h1 : ∫⁻ x, ENNReal.ofReal (Real.exp (t * (w ⬝ᵥ x))) ∂(stdGaussPi (nvTruth.p n))
      = ∫⁻ y, ENNReal.ofReal (Real.exp (t * y))
          ∂(gaussianReal 0 (NNReal.mk (w ⬝ᵥ w) (dotProduct_self_nonneg' w))) := by
    rw [← hmap, lintegral_map hg hm]
  refine h1.trans ?_
  rw [← ofReal_integral_eq_lintegral_ofReal (integrable_exp_mul_gaussianReal t)
    (Filter.Eventually.of_forall fun y => (Real.exp_pos _).le)]
  congr 1
  have := congrFun (mgf_id_gaussianReal (μ := 0) (v := NNReal.mk (w ⬝ᵥ w) (dotProduct_self_nonneg' w))) t
  unfold mgf at this
  simp only [id] at this
  rw [this]
  congr 1
  simp; ring

lemma nv_variance_wz (n : ℕ) (w : Fin (nvTruth.p n) → ℝ) :
    variance (nvTruth.wz n w) (nvTruth.Px n) = w ⬝ᵥ w := by
  have hmap : (stdGaussPi (nvTruth.p n)).map (fun z => w ⬝ᵥ z)
      = gaussianReal 0 (NNReal.mk (w ⬝ᵥ w) (dotProduct_self_nonneg' w)) := stdGaussPi_map_dotProduct w
  have hm : Measurable fun z : Fin (nvTruth.p n) → ℝ => w ⬝ᵥ z := by
    unfold dotProduct; fun_prop
  have e : nvTruth.wz n w = fun z => w ⬝ᵥ z := funext (nv_wz n w)
  have := variance_map (X := id) (μ := stdGaussPi (nvTruth.p n)) (Y := fun z => w ⬝ᵥ z)
    (by rw [hmap]; exact measurable_id.aemeasurable) hm.aemeasurable
  rw [hmap, variance_id_gaussianReal] at this
  rw [e]
  exact this.symm

lemma nv_subGaussian {L : ℝ} (hL : 1 ≤ L) : SubGaussian nvTruth L := by
  refine ⟨fun n j => ?_, fun n j => by rw [nv_var]; exact one_pos, fun c _ => ⟨0, ?_⟩⟩
  · -- `x_j ∼ N(0,1)` has finite second moment
    have h := (measurePreserving_eval (fun _ : Fin (nvTruth.p n) => gaussianReal 0 (1 : NNReal)) j)
    have : MemLp (id : ℝ → ℝ) 2 (gaussianReal 0 (1 : NNReal)) := IsGaussian.memLp_two_id
    exact this.comp_measurePreserving h
  · intro n _ t w _
    rw [nv_lintegral_mgf, nv_variance_wz]
    apply ENNReal.ofReal_le_ofReal
    apply Real.exp_le_exp.2
    have hw : 0 ≤ w ⬝ᵥ w := dotProduct_self_nonneg' w
    have : 1 ≤ L ^ 2 := by nlinarith
    have h2 : 0 ≤ t ^ 2 * (w ⬝ᵥ w) := by positivity
    nlinarith

lemma nv_corrMat (n : ℕ) (T : Finset (Fin (nvTruth.p n))) : corrMat nvTruth n T = 1 := by
  ext j k
  simp only [corrMat, Matrix.of_apply, Matrix.one_apply, nv_corr]
  by_cases h : j = k
  · subst h; simp only [ite_true]
  · have h' : (j : Fin (nvTruth.p n)) ≠ k := fun e => h (Subtype.ext e)
    simp [h, h']

lemma nv_one_le_lambdaMin (n : ℕ) (T : Finset (Fin (nvTruth.p n))) (hT : T.Nonempty) :
    1 ≤ lambdaMin (corrMat nvTruth n T) := by
  have : Nonempty T := hT.to_subtype
  rw [nv_corrMat, le_lambdaMin_iff Matrix.isHermitian_one]
  intro w
  simp

lemma nv_noNearCollinearity {cψ : ℝ} : NoNearCollinearity nvTruth cψ := by
  refine ⟨fun c _ => ⟨⌈cψ⌉₊, fun n hn T hT _ => ?_⟩⟩
  have h1 := nv_one_le_lambdaMin n T hT
  have h2 : cψ ≤ (n : ℝ) := (Nat.le_ceil cψ).trans (by exact_mod_cast hn)
  have h3 : (0 : ℝ) ≤ n := Nat.cast_nonneg n
  nlinarith

lemma nv_signal (n : ℕ) : nvTruth.signal n = 0 := by
  funext x; simp [TruthSeq.signal, nvTruth]

/-- `a:th-bs` (LOCK v1.1): `Var(xᵀβ*) = Var(0) = 0 ≤ κ̄ σ*²`. -/
lemma nv_boundedSNR {κbar : ℝ} : BoundedSNR nvTruth κbar :=
  ⟨fun n => by rw [nv_signal, evariance_zero]; exact bot_le⟩

end Structures

/-- **G-d, general constants.** For every constant tuple `(s, A, L, c_ψ, κ̄)` quantified over by `thm_th_dist`
(`A, L ≥ 1`, `c_ψ, κ̄ > 0`), the instance `nvTruth` (`p = 2`, `Pₓ = N(0, I₂)`, `α* = β* = 0`, `σ* = 1`) with
`P n = tr.iidLaw n` satisfies all six assumption structures. -/
theorem nonvacuous_general (s : ℕ) (A L cψ κbar : ℝ) (hA : 1 ≤ A) (hL : 1 ≤ L) (_hcψ : 0 < cψ)
    (_hκ : 0 < κbar) :
    GaussianLinearModel nvTruth (fun n => nvTruth.iidLaw n) ∧ Sparsity nvTruth s ∧ Dimension nvTruth A ∧
      SubGaussian nvTruth L ∧ NoNearCollinearity nvTruth cψ ∧ BoundedSNR nvTruth κbar :=
  ⟨nv_gaussianLinearModel, nv_sparsity s, nv_dimension hA, nv_subGaussian hL, nv_noNearCollinearity,
    nv_boundedSNR⟩

/-- **G-d (non-vacuity of the hypotheses of Theorem 1).** -/
theorem nonvacuous :
    ∃ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))),
      GaussianLinearModel tr P ∧ Sparsity tr 0 ∧ Dimension tr 1 ∧ SubGaussian tr 1 ∧
        NoNearCollinearity tr 1 ∧ BoundedSNR tr 1 :=
  ⟨nvTruth, fun n => nvTruth.iidLaw n, nonvacuous_general 0 1 1 1 1 le_rfl le_rfl one_pos one_pos⟩

/-! ## G-d with a nonzero signal: `BoundedSNR` with content

Same design and noise as `nvTruth` (`p = 2`, `Pₓ = N(0, I₂)`, `α* = 0`, `σ* = 1`), with `β* = (b, 0)`. Then
`Var(xᵀβ*) = b²`; at `b = √κ̄` this is `κ̄ = κ̄ σ*²`, so `a:th-bs` holds with equality and `0 < Var(xᵀβ*)`. -/

/-- The instance with one nonzero coefficient: `β* = (b, 0)`. -/
def nvTruthB (b : ℝ) : TruthSeq where
  p := fun _ => 2
  Px := fun _ => stdGaussPi 2
  Px_prob := fun _ => inferInstance
  α := fun _ => 0
  β := fun _ j => if j = 0 then b else 0
  σ := fun _ => 1

section Signal

variable (b : ℝ)

lemma nvB_signal (n : ℕ) :
    (nvTruthB b).signal n = fun x => b * x (0 : Fin 2) := by
  funext x
  change ∑ j : Fin 2, x j * (if j = 0 then b else 0) = b * x (0 : Fin 2)
  simp [mul_comm]

lemma nvB_variance_signal (n : ℕ) : variance ((nvTruthB b).signal n) ((nvTruthB b).Px n) = b ^ 2 := by
  rw [nvB_signal]
  have h1 : variance (fun x : Fin 2 → ℝ => x 0) (stdGaussPi 2) = 1 := nv_var 0 (0 : Fin 2)
  change variance (fun x : Fin 2 → ℝ => b * x 0) (stdGaussPi 2) = b ^ 2
  rw [variance_const_mul, h1, mul_one]

lemma nvB_memLp_signal (n : ℕ) : MemLp ((nvTruthB b).signal n) 2 ((nvTruthB b).Px n) := by
  rw [nvB_signal]
  have h := (measurePreserving_eval (fun _ : Fin 2 => gaussianReal 0 (1 : NNReal)) 0)
  have : MemLp (id : ℝ → ℝ) 2 (gaussianReal 0 (1 : NNReal)) := IsGaussian.memLp_two_id
  exact (this.comp_measurePreserving h).const_mul b

lemma nvB_gaussianLinearModel : GaussianLinearModel (nvTruthB b) (fun n => (nvTruthB b).iidLaw n) :=
  ⟨fun _ => one_pos, fun _ => rfl⟩

lemma nvB_sparsity {s : ℕ} (hs : 1 ≤ s) : Sparsity (nvTruthB b) s := by
  classical
  refine ⟨fun n => le_trans ?_ hs⟩
  change (Finset.univ.filter fun j : Fin 2 => (if j = 0 then b else 0) ≠ 0).card ≤ 1
  have : (Finset.univ.filter fun j : Fin 2 => (if j = 0 then b else 0) ≠ 0) ⊆ {0} := by
    intro j hj
    by_cases h : j = 0
    · simp [h]
    · simp [h] at hj
  simpa using Finset.card_le_card this

lemma nvB_dimension {A : ℝ} (hA : 1 ≤ A) : Dimension (nvTruthB b) A :=
  ⟨fun n hn => (nv_dimension hA).bounds n hn⟩

lemma nvB_subGaussian {L : ℝ} (hL : 1 ≤ L) : SubGaussian (nvTruthB b) L :=
  let h := nv_subGaussian hL
  ⟨h.memLp_two, h.var_pos, h.mgf_le⟩

lemma nvB_noNearCollinearity {cψ : ℝ} : NoNearCollinearity (nvTruthB b) cψ :=
  ⟨(nv_noNearCollinearity (cψ := cψ)).lmin_ge⟩

/-- `a:th-bs` for `β* = (b, 0)`: `Var(xᵀβ*) = b² ≤ κ̄ σ*²` whenever `b² ≤ κ̄`. -/
lemma nvB_boundedSNR {κbar : ℝ} (hb : b ^ 2 ≤ κbar) : BoundedSNR (nvTruthB b) κbar := by
  refine ⟨fun n => ?_⟩
  rw [← (nvB_memLp_signal b n).ofReal_variance_eq, nvB_variance_signal]
  apply ENNReal.ofReal_le_ofReal
  simpa [nvTruthB] using hb

end Signal

/-- **G-d with a nonzero signal.** For every constant tuple with `s ≥ 1` (`A, L ≥ 1`, `c_ψ, κ̄ > 0`), the instance
`nvTruthB (√κ̄)` (`p = 2`, `Pₓ = N(0, I₂)`, `α* = 0`, `β* = (√κ̄, 0)`, `σ* = 1`) satisfies all six assumption
structures, and its signal has `0 < Var(xᵀβ*) = κ̄ σ*²`: `a:th-bs` holds with equality, so `BoundedSNR` is not
satisfied vacuously. (`s ≥ 1` is needed: `s₀ = 1`.) -/
theorem nonvacuous_signal (s : ℕ) (A L cψ κbar : ℝ) (hs : 1 ≤ s) (hA : 1 ≤ A) (hL : 1 ≤ L) (_hcψ : 0 < cψ)
    (hκ : 0 < κbar) :
    GaussianLinearModel (nvTruthB √κbar) (fun n => (nvTruthB √κbar).iidLaw n) ∧
      Sparsity (nvTruthB √κbar) s ∧ Dimension (nvTruthB √κbar) A ∧ SubGaussian (nvTruthB √κbar) L ∧
      NoNearCollinearity (nvTruthB √κbar) cψ ∧ BoundedSNR (nvTruthB √κbar) κbar ∧
      ∀ n, 0 < variance ((nvTruthB √κbar).signal n) ((nvTruthB √κbar).Px n) ∧
        variance ((nvTruthB √κbar).signal n) ((nvTruthB √κbar).Px n) = κbar * (nvTruthB √κbar).σ n ^ 2 := by
  have hsq : (√κbar) ^ 2 = κbar := Real.sq_sqrt hκ.le
  refine ⟨nvB_gaussianLinearModel _, nvB_sparsity _ hs, nvB_dimension _ hA, nvB_subGaussian _ hL,
    nvB_noNearCollinearity _, nvB_boundedSNR _ hsq.le, fun n => ?_⟩
  rw [nvB_variance_signal, hsq]
  exact ⟨hκ, by simp [nvTruthB]⟩

end SmcBvs
