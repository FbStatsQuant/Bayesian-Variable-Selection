import SmcBvs.Thm4.Statement
import SmcBvs.Thm4.Positive
import SmcBvs.Thm4.AbstractCltCore
import SmcBvs.Thm4.AbstractFeynmanKac

/-!
# Theorem 4, Part 5(d): bridge from the abstract Feynman–Kac and CLT cores

This file connects `AbstractFeynmanKac` (finite-state Feynman–Kac flows and particle runs) and
`AbstractCltCore` (the martingale-array vector CLT `smc_vector_clt`) to the Part 5(d) clauses of
`Proof.lean` (`thm_smc_part5`, lines 136–142, and `thm_smc_random_calib_asymp`, lines 243–262).

## Contents
1. The limit law: `SmcBvs.normalLaw` is definitionally `AbstractCLT.normalLaw`; bounded-continuous tests.
2. The covariance: `covFin` as a centred sum; the stage form of `sigmaMat` and `sigmaMat_posSemidef`.
3. Pooling: `vtilPool_eq_avg` and the pooled CLT under independent island streams.
4. The calibrated model, grid and dynamics on `State D = {S // S ∈ Ω}` (compatible with `Part123Bridge`).
5. Generic run-to-CLT bridge: from `AbstractFK.Flow.Run`s with `N = k + 1` particles we build
   the `Horizon`s, `PredictionModel`s, `CondIID` stage laws and `StageArray`s required by
   `AbstractCLT.smc_vector_clt` (`fk_vector_clt`).
6. Concrete identities: `step`/`back`/`gamma` of the concrete flow against `Qop`/`QopT`/`iterBack`/`Hback`,
   `GammaOp`/`GammaOpT`/`zetaT`; the abstract covariance equals `sigmaMat` (`fk_sigma_eq_sigmaMat`).
7. Part 5(d): the island CLT (`island_clt_of_runs`), the pooled CLT for independent islands, and the
   conditional-law clauses of the random-calibration theorem.

Audit: no placeholder proofs, no kernel-bypassing tactics, no new axioms, no section variables and no `Fact` instances.
-/

noncomputable section

open scoped BigOperators ENNReal Matrix MatrixOrder Topology BoundedContinuousFunction
open MeasureTheory ProbabilityTheory Filter

namespace SmcBvs.Thm4.Part5Bridge

/-! ## 1. The limit law -/

theorem normalLaw_eq_abstract_normalLaw {d : ℕ} (Γ : Matrix (Fin d) (Fin d) ℝ) :
    SmcBvs.normalLaw d Γ = AbstractCLT.normalLaw d Γ := rfl

instance isProbabilityMeasure_normalLaw {d : ℕ} (Γ : Matrix (Fin d) (Fin d) ℝ) :
    IsProbabilityMeasure (SmcBvs.normalLaw d Γ) :=
  inferInstanceAs (IsProbabilityMeasure (AbstractCLT.normalLaw d Γ))

theorem tendsto_integral_bcf_of_tendstoInDistribution {d : ℕ} {Γ : Matrix (Fin d) (Fin d) ℝ}
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {X : ℕ → Ω → EuclideanSpace ℝ (Fin d)}
    (h : TendstoInDistribution X atTop id (fun _ => P) (SmcBvs.normalLaw d Γ)) :
    ∀ F : EuclideanSpace ℝ (Fin d) →ᵇ ℝ, Tendsto (fun k => ∫ ω, F (X k ω) ∂P) atTop
      (𝓝 (∫ y, F y ∂(SmcBvs.normalLaw d Γ))) :=
  (tendstoInDistribution_iff_forall_integral_rclike_tendsto ℝ h.forall_aemeasurable
    h.aemeasurable_limit).mp h

/-! ## 2. The covariance matrix -/

theorem covFin_eq_sum_centered {α : Type} [Fintype α] (μ f h : α → ℝ)
    (hμ : ∑ a, μ a = 1) : covFin μ f h =
      ∑ a, μ a * ((f a - ∑ b, μ b * f b) * (h a - ∑ b, μ b * h b)) := by
  let m := ∑ b, μ b * f b
  let q := ∑ b, μ b * h b
  have expand (a : α) : μ a * ((f a - m) * (h a - q)) =
      μ a * f a * h a - μ a * f a * q - μ a * h a * m + μ a * (m * q) := by ring
  change (∑ a, μ a * f a * h a) - m * q = ∑ a, μ a * ((f a - m) * (h a - q))
  simp only [expand, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.sum_mul, hμ, one_mul]
  dsimp [m, q]
  ring

/-- A stage of the covariance: its finite carrier, weights and observables. -/
structure Stage (p : ℕ) where
  State : Type
  finiteState : Fintype State
  mass : State → ℝ
  observable : Fin (p + 1) → State → ℝ

/-- Stage `t < T` lives on models with weights `μ_t`; stage `T` on terminal records with `π̄`. -/
def stage {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL)
    (t : Fin (glT g + 1)) : Stage p :=
  if t.val < glT g then
    ⟨Finset (Fin p), inferInstance, muT D ss g t.val,
      fun i => Hback D ss g (fVec D ss (glL g) i) t.val⟩
  else
    ⟨TerminalRecord p (mStar p ss.B) (glL g), inferInstance, piBar D ss g,
      fVec D ss (glL g)⟩

def StageState {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL)
    (t : Fin (glT g + 1)) : Type := (stage D ss g t).State

instance {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL)
    (t : Fin (glT g + 1)) : Fintype (StageState D ss g t) := (stage D ss g t).finiteState

def stageMu {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL)
    (t : Fin (glT g + 1)) : StageState D ss g t → ℝ := (stage D ss g t).mass

def stageH {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL)
    (t : Fin (glT g + 1)) : Fin (p + 1) → StageState D ss g t → ℝ :=
  (stage D ss g t).observable

def Stage.covariance {p : ℕ} (s : Stage p) (i j : Fin (p + 1)) : ℝ :=
  letI := s.finiteState
  ∑ x, s.mass x * (AbstractCLT.centered s.mass s.observable x i *
    AbstractCLT.centered s.mass s.observable x j)

theorem stage_covariance_lt {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL)
    (t : Fin (glT g + 1)) (ht : t.val < glT g) (i j : Fin (p + 1))
    (hm : ∑ S, muT D ss g t.val S = 1) :
    covFin (muT D ss g t.val) (Hback D ss g (fVec D ss (glL g) i) t.val)
      (Hback D ss g (fVec D ss (glL g) j) t.val) = (stage D ss g t).covariance i j := by
  dsimp only [stage]
  split_ifs with h
  · exact covFin_eq_sum_centered _ _ _ hm
  all_goals exact absurd ht h

theorem stage_covariance_last {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL)
    (i j : Fin (p + 1)) (hp : ∑ ρ, piBar D ss g ρ = 1) :
    covFin (piBar D ss g) (fVec D ss (glL g) i) (fVec D ss (glL g) j) =
      (stage D ss g (Fin.last (glT g))).covariance i j := by
  dsimp only [stage]
  split_ifs with h
  · exact absurd h (lt_irrefl _)
  · exact covFin_eq_sum_centered _ _ _ hp

theorem sigmaMat_eq_abstract_sigma {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL)
    (hm : ∀ t < glT g, ∑ S, muT D ss g t S = 1) (hp : ∑ ρ, piBar D ss g ρ = 1) :
    sigmaMat D ss g = AbstractCLT.sigma (Mn D ss) (fun t => zetaT D ss g t.val)
      (stageMu D ss g) (stageH D ss g) := by
  ext i j
  rw [AbstractCLT.sigma_apply]
  change _ = Mn D ss ^ 2 * ∑ t, zetaT D ss g t.val ^ 2 * (stage D ss g t).covariance i j
  rw [Fin.sum_univ_castSucc]
  unfold sigmaMat
  simp only [Matrix.of_apply]
  congr 1
  apply congrArg₂ (· + ·)
  · rw [← Fin.sum_univ_eq_sum_range]
    refine Finset.sum_congr rfl fun t _ => ?_
    exact congrArg (zetaT D ss g t.val ^ 2 * ·)
      (stage_covariance_lt D ss g t.castSucc t.isLt i j (hm t.val t.isLt))
  · exact congrArg (zetaT D ss g (glT g) ^ 2 * ·) (stage_covariance_last D ss g i j hp)

theorem sigmaMat_posSemidef {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL)
    (hm : ∀ t < glT g, (∀ S, 0 ≤ muT D ss g t S) ∧ ∑ S, muT D ss g t S = 1)
    (hp : (∀ ρ, 0 ≤ piBar D ss g ρ) ∧ ∑ ρ, piBar D ss g ρ = 1) :
    (sigmaMat D ss g).PosSemidef := by
  rw [sigmaMat_eq_abstract_sigma D ss g (fun t ht => (hm t ht).2) hp.2]
  apply AbstractCLT.sigma_posSemidef
  intro t
  let nonneg (s : Stage p) : Prop := ∀ x, 0 ≤ s.mass x
  change nonneg (stage D ss g t)
  dsimp only [stage]
  split_ifs with ht
  · exact (hm t.val ht).1
  · exact hp.1

/-- The tempered model weights sum to one over all models (they vanish off `Ω`). -/
theorem muT_sum_univ {n p : ℕ} {D : Data n p} (hD : ValidData D) (ss : SamplerSettings p)
    (g : GridL) (t : ℕ) : ∑ S, muT D ss g t S = 1 :=
  (Finset.sum_subset (Finset.subset_univ (Omega D))
    fun S _ hS => Positive.muT_eq_zero_of_not_mem D ss g t hS).symm.trans
    (Positive.muT_sum_eq_one D ss hD g t)

/-- `Σ` is a covariance matrix under condition D and a terminal recording law. -/
theorem sigmaMat_posSemidef_of_valid {n p : ℕ} (D : Data n p) (hD : ValidData D)
    (ss : SamplerSettings p) (g : GridL)
    (hp : (∀ ρ, 0 ≤ piBar D ss g ρ) ∧ ∑ ρ, piBar D ss g ρ = 1) :
    (sigmaMat D ss g).PosSemidef :=
  sigmaMat_posSemidef D ss g
    (fun t _ => ⟨Positive.muT_nonneg D ss hD g t, muT_sum_univ hD ss g t⟩) hp

/-! ## 3. Pooling independent islands -/

theorem centered_average {R : ℕ} (hR : 1 ≤ R) (x : Fin R → ℝ) (b s : ℝ) :
    s * ((∑ r, x r) / R - b) = (1 / (R : ℝ)) * ∑ r, s * (x r - b) := by
  have h : (R : ℝ) ≠ 0 := by exact_mod_cast (show R ≠ 0 by omega)
  have hR' : (R : ℝ)⁻¹ * R = 1 := inv_mul_cancel₀ h
  rw [← Finset.mul_sum, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ,
    Fintype.card_fin, nsmul_eq_mul]
  linear_combination (s * b) * hR'

theorem vtilPool_eq_avg {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib)
    (u : Fin R → ℕ → ℝ) (hR : 1 ≤ R) :
    VtilPool D ss c u = (1 / (R : ℝ)) • ∑ r, Vtil D ss c u r := by
  have hw : Wpool D ss c u = (∑ r, Wr D ss c u r) / R := by
    simp only [Wpool, ZhatPool, Wr, ← Finset.sum_div]
    ring
  apply WithLp.ofLp_injective 2
  funext i
  simp only [WithLp.ofLp_smul, WithLp.ofLp_sum, Pi.smul_apply, Finset.sum_apply, smul_eq_mul,
    Vtil, VtilPool, WithLp.ofLp_toLp]
  refine Fin.cases ?_ (fun j => ?_) i
  · simpa only [Matrix.cons_val_zero, hw] using
      centered_average hR (Wr D ss c u) 1 (Real.sqrt (calN c))
  · simpa only [Matrix.cons_val_succ, pipHatPool] using
      centered_average hR (fun r => pipHatR D ss c u r j) (pipPost D j) (Real.sqrt (calN c))

/-- Pool independent islands using convergence of each island's characteristic functions. -/
theorem pooled_clt_from_island_cf {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p)
    (g : GridL) (hR : 1 ≤ R) (hΓ : (sigmaMat D ss g).PosSemidef)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    (U : ℕ → Ω → Fin R → ℕ → ℝ)
    (hm : ∀ k r, AEMeasurable (fun ω => Vtil D ss (calOf g k) (U k ω) r) P)
    (hi : ∀ k, iIndepFun (fun r ω => Vtil D ss (calOf g k) (U k ω) r) P)
    (h : ∀ r a, Tendsto (fun k => charFun (P.map (fun ω => Vtil D ss (calOf g k) (U k ω) r)) a)
      atTop (𝓝 (AbstractCLT.gaussianCF (sigmaMat D ss g) a))) :
    ∀ F : EuclideanSpace ℝ (Fin (p + 1)) →ᵇ ℝ,
      Tendsto (fun k => ∫ ω, F (VtilPool D ss (calOf g k) (U k ω)) ∂P) atTop
        (𝓝 (∫ y, F y ∂(SmcBvs.normalLaw (p + 1) ((1 / (R : ℝ)) • sigmaMat D ss g)))) := by
  simp_rw [vtilPool_eq_avg D ss _ _ hR]
  apply tendsto_integral_bcf_of_tendstoInDistribution
  exact AbstractCLT.pooled_limit (P := fun _ => P) hR hΓ hm hi h

/-- Pool the island weak limits in the bounded-continuous-test formulation of Part 5(d). -/
theorem pooled_clt_from_island_clt {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p)
    (g : GridL) (hR : 1 ≤ R) (hΓ : (sigmaMat D ss g).PosSemidef)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    (U : ℕ → Ω → Fin R → ℕ → ℝ)
    (hm : ∀ k r, Measurable (fun ω => Vtil D ss (calOf g k) (U k ω) r))
    (hi : ∀ k, iIndepFun (fun r ω => Vtil D ss (calOf g k) (U k ω) r) P)
    (h : ∀ r (F : EuclideanSpace ℝ (Fin (p + 1)) →ᵇ ℝ),
      Tendsto (fun k => ∫ ω, F (Vtil D ss (calOf g k) (U k ω) r) ∂P) atTop
        (𝓝 (∫ y, F y ∂(SmcBvs.normalLaw (p + 1) (sigmaMat D ss g))))) :
    ∀ F : EuclideanSpace ℝ (Fin (p + 1)) →ᵇ ℝ,
      Tendsto (fun k => ∫ ω, F (VtilPool D ss (calOf g k) (U k ω)) ∂P) atTop
        (𝓝 (∫ y, F y ∂(SmcBvs.normalLaw (p + 1) ((1 / (R : ℝ)) • sigmaMat D ss g)))) := by
  apply pooled_clt_from_island_cf D ss g hR hΓ U (fun k r => (hm k r).aemeasurable) hi
  intro r a
  have hd : TendstoInDistribution (fun k ω => Vtil D ss (calOf g k) (U k ω) r)
      atTop id (fun _ => P) (SmcBvs.normalLaw (p + 1) (sigmaMat D ss g)) :=
    (tendstoInDistribution_iff_forall_integral_rclike_tendsto ℝ
      (fun k => (hm k r).aemeasurable) aemeasurable_id).mpr (h r)
  simpa only [Measure.map_id, normalLaw_eq_abstract_normalLaw, AbstractCLT.normalLaw_charFun hΓ]
    using hd.tendsto_charFun a

/-- An island reads only its own stream, so independent streams give independent island vectors. -/
theorem pooled_clt_from_island_clt_of_indep_streams {n p R : ℕ} (D : Data n p)
    (ss : SamplerSettings p) (g : GridL) (hR : 1 ≤ R) (hΓ : (sigmaMat D ss g).PosSemidef)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    (U : ℕ → Ω → Fin R → ℕ → ℝ) (hmU : ∀ k r, Measurable (fun ω => U k ω r))
    (hmV : ∀ k (r : Fin R), Measurable (fun s : ℕ → ℝ => Vtil D ss (calOf g k) (fun _ => s) r))
    (hi : ∀ k, iIndepFun (fun r ω => U k ω r) P)
    (h : ∀ r (F : EuclideanSpace ℝ (Fin (p + 1)) →ᵇ ℝ),
      Tendsto (fun k => ∫ ω, F (Vtil D ss (calOf g k) (U k ω) r) ∂P) atTop
        (𝓝 (∫ y, F y ∂(SmcBvs.normalLaw (p + 1) (sigmaMat D ss g))))) :
    ∀ F : EuclideanSpace ℝ (Fin (p + 1)) →ᵇ ℝ,
      Tendsto (fun k => ∫ ω, F (VtilPool D ss (calOf g k) (U k ω)) ∂P) atTop
        (𝓝 (∫ y, F y ∂(SmcBvs.normalLaw (p + 1) ((1 / (R : ℝ)) • sigmaMat D ss g)))) :=
  pooled_clt_from_island_clt D ss g hR hΓ U
    (fun k r => (hmV k r).comp (hmU k r)) (fun k => (hi k).comp _ (hmV k)) h

/-! ## 4. The calibrated model on admissible models -/

/-- Admissible models `Ω` as a finite type. -/
abbrev State {n p : ℕ} (D : Data n p) := {S : Finset (Fin p) // S ∈ Omega D}

instance {n p : ℕ} (D : Data n p) : Nonempty (State D) := ⟨⟨∅, empty_mem_Omega D⟩⟩

/-- A sum over admissible models equals the full sum of a function vanishing off `Ω`. -/
theorem sum_state {n p : ℕ} (D : Data n p) (F : Finset (Fin p) → ℝ)
    (hF : ∀ S, S ∉ Omega D → F S = 0) : ∑ x : State D, F x.val = ∑ S, F S :=
  (Finset.sum_coe_sort (Omega D) F).trans
    (Finset.sum_subset (Finset.subset_univ (Omega D)) fun S _ hS => hF S hS)

def concreteModel {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) :
    AbstractFK.Model (State D) where
  start := {
    mass := fun x => pi0 D ss x
    nonneg := fun x => Positive.pi0_nonneg D ss hD x
    total := (Finset.sum_coe_sort (Omega D) (pi0 D ss)).trans (Positive.pi0_sum_eq_one D ss hD) }
  positive x := Positive.pi0_pos_of_mem_Omega D ss hD x.property
  d x := dFunc D ss x

theorem concrete_b {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) :
    (concreteModel D hD ss).b = dMax D ss := by
  apply le_antisymm
  · exact Finset.sup'_le _ _ fun x _ => Finset.le_sup' (dFunc D ss) x.property
  · exact Finset.sup'_le _ _ fun x hx => (concreteModel D hD ss).le_b ⟨x, hx⟩

theorem concrete_M {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) :
    (concreteModel D hD ss).M = Mn D ss := by
  rw [Positive.Mn_eq_exp_dMax_div D ss hD, AbstractFK.Model.M, concrete_b]
  congr 1
  exact Finset.sum_coe_sort (Omega D) (fun S => pi0 D ss S * Real.exp (dFunc D ss S))

theorem one_div_c {n p : ℕ} {D : Data n p} (hD : ValidData D) (ss : SamplerSettings p) :
    1 / (concreteModel D hD ss).c = Mn D ss := by
  rw [AbstractFK.Model.c, one_div_one_div, concrete_M]

theorem concrete_q {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (s : ℝ) (x : State D) : ((concreteModel D hD ss).q s).mass x = qPhi D ss s x := by
  let F := concreteModel D hD ss
  let k := Real.exp (-(s * F.b)) / Z0bar D ss
  have hk : k ≠ 0 := div_ne_zero (Real.exp_pos _).ne' (Positive.Z0bar_pos D ss hD).ne'
  have weight (y : State D) : F.start.mass y * F.weight s y = gammaPhi D ss s y * k := by
    change pi0 D ss y * Real.exp (s * (dFunc D ss y - F.b)) = _
    rw [pi0, ite_eq_left y.property, gammaPhi, ite_eq_left y.property, mul_sub, Real.exp_sub]
    dsimp only [k]
    rw [Real.exp_neg]
    ring
  have z : F.zeta s = (∑ y ∈ Omega D, gammaPhi D ss s y) * k := by
    simp only [AbstractFK.Model.zeta, AbstractFK.Law.mean, weight, ← Finset.sum_mul]
    congr 1
    exact Finset.sum_coe_sort (Omega D) (gammaPhi D ss s)
  change (F.start.mass x * F.weight s x) / F.zeta s = _
  rw [weight, z, qPhi, mul_div_mul_right _ _ hk]

def concreteGrid (g : GridL) : AbstractFK.Grid (glT g) :=
  ⟨Positive.one_le_glT g, (glGrid g).val, (glGrid g).property.1, (glGrid g).property.2.1,
    (glGrid g).property.2.2⟩

theorem concrete_temp (g : GridL) (t : ℕ) : (concreteGrid g).temp t = gridAt (glGrid g) t := by
  by_cases ht : t ≤ glT g
  · have h1 : t < glT g + 1 := Nat.lt_succ_of_le ht
    rw [gridAt, dite_eq_left h1]
    show (glGrid g).val ⟨min t (glT g), _⟩ = (glGrid g).val ⟨t, h1⟩
    exact congrArg (glGrid g).val (Fin.ext (show min t (glT g) = t by omega))
  · have hlt : ¬ t < glT g + 1 := by omega
    rw [gridAt, dite_eq_right hlt]
    show (glGrid g).val ⟨min t (glT g), _⟩ = 1
    calc
      (glGrid g).val ⟨min t (glT g), Nat.lt_succ_of_le (min_le_right _ _)⟩ =
          (glGrid g).val (Fin.last (glT g)) :=
        congrArg (glGrid g).val (Fin.ext (show min t (glT g) = glT g by omega))
      _ = 1 := (glGrid g).property.2.1

/-- Terminal records of a calibration with grid-and-burn-in `g`. -/
abbrev Record {p : ℕ} (ss : SamplerSettings p) (g : GridL) := TerminalRecord p (mStar p ss.B) (glL g)

/-- Interior kernels restricted to admissible models and the terminal recording law
(the same hypothesis as `Part123Bridge.KernelInvHyp`). -/
structure KernelInvHyp {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL) : Prop where
  support : ∀ φ (x : State D) y, y ∉ Omega D → Kker D ss φ x y = 0
  nonneg : ∀ φ (x y : State D), 0 ≤ Kker D ss φ x y
  total : ∀ φ (x : State D), ∑ y ∈ Omega D, Kker D ss φ x y = 1
  invariant : ∀ φ (y : State D), ∑ x ∈ Omega D, qPhi D ss φ x * Kker D ss φ x y = qPhi D ss φ y
  terminal_nonneg : ∀ (x : State D) ρ, 0 ≤ KTker D ss (glL g) x ρ
  terminal_total : ∀ (x : State D), ∑ ρ, KTker D ss (glL g) x ρ = 1
  recording_mean : ∀ j, ∑ ρ, piBar D ss g ρ * hRec D ss (glL g) j ρ = pipPost D j
  recording_bounds : ∀ j ρ, hRec D ss (glL g) j ρ ∈ Set.Icc 0 1

theorem law_ext {α : Type*} [Fintype α] {a b : AbstractFK.Law α}
    (h : ∀ x, a.mass x = b.mass x) : a = b := by
  obtain ⟨ma, na, ta⟩ := a
  obtain ⟨mb, nb, tb⟩ := b
  have e : ma = mb := funext h
  subst e
  rfl

def concreteDynamics {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (g : GridL) (hK : KernelInvHyp D ss g) :
    AbstractFK.Dynamics (State D) (Record ss g) (concreteModel D hD ss) (concreteGrid g) where
  K i x := {
    mass := fun y => Kker D ss ((concreteGrid g).temp (i.val + 1)) x y
    nonneg := hK.nonneg _ x
    total := (Finset.sum_coe_sort (Omega D) (Kker D ss ((concreteGrid g).temp (i.val + 1)) x)).trans
      (hK.total _ x) }
  invariant i := by
    apply law_ext
    intro y
    simp only [AbstractFK.Law.bind, concrete_q]
    exact (Finset.sum_coe_sort (Omega D) (fun S => qPhi D ss ((concreteGrid g).temp (i.val + 1)) S *
      Kker D ss ((concreteGrid g).temp (i.val + 1)) S y)).trans (hK.invariant _ y)
  KT x := ⟨KTker D ss (glL g) x, hK.terminal_nonneg x, hK.terminal_total x⟩

theorem concrete_terminal_mass {n p : ℕ} {D : Data n p} {ss : SamplerSettings p} {g : GridL}
    (hD : ValidData D) (hK : KernelInvHyp D ss g) (ρ : Record ss g) :
    (concreteDynamics D hD ss g hK).μT.mass ρ = piBar D ss g ρ := by
  change ∑ x : State D, ((concreteModel D hD ss).q 1).mass x * KTker D ss (glL g) x ρ = _
  simp only [concrete_q, Positive.qPhi_one_eq_piPost D ss hD]
  exact Finset.sum_coe_sort (Omega D) (fun S => piPost D S * KTker D ss (glL g) S ρ)

theorem piBar_sum_one {n p : ℕ} {D : Data n p} {ss : SamplerSettings p} {g : GridL}
    (hD : ValidData D) (hK : KernelInvHyp D ss g) : ∑ ρ, piBar D ss g ρ = 1 :=
  (Finset.sum_congr rfl fun ρ _ => (concrete_terminal_mass hD hK ρ).symm).trans
    (concreteDynamics D hD ss g hK).μT.total

theorem concrete_target {n p : ℕ} {D : Data n p} {ss : SamplerSettings p} {g : GridL}
    (hD : ValidData D) (hK : KernelInvHyp D ss g) (j : Fin p) :
    (concreteDynamics D hD ss g hK).μT.mean (hRec D ss (glL g) j) = pipPost D j :=
  (Finset.sum_congr rfl fun ρ _ => by rw [concrete_terminal_mass hD hK ρ]).trans
    (hK.recording_mean j)

/-! ## 5. From particle runs to the abstract CLT data -/

/-- Empirical weight of a value in a particle array. -/
def slotWeight {A : Type} [Fintype A] {N : ℕ} (X : Fin N → A) (x : A) : ℝ := by
  classical exact (∑ i, if X i = x then (1 : ℝ) else 0) / N

theorem sum_slotWeight_mul {A : Type} [Fintype A] {N : ℕ} (X : Fin N → A) (f : A → ℝ) :
    ∑ x, slotWeight X x * f x = AbstractFK.empirical X f := by
  classical
  have h1 : ∀ x, slotWeight X x * f x = (∑ i, if X i = x then f x else 0) / N := by
    intro x
    unfold slotWeight
    rw [div_mul_eq_mul_div, Finset.sum_mul]
    congr 1
    refine Finset.sum_congr rfl fun i _ => ?_
    split_ifs <;> simp
  show _ = (∑ i, f (X i)) / N
  simp only [h1]
  rw [← Finset.sum_div, Finset.sum_comm]
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Finset.sum_eq_single (X i)]
  · exact ite_eq_left rfl
  · intro b _ hb
    exact ite_eq_right (fun h => hb h.symm)
  · intro h
    exact absurd (Finset.mem_univ _) h

theorem sum_slotWeight {A : Type} [Fintype A] {N : ℕ} (hN : 0 < N) (X : Fin N → A) :
    ∑ x, slotWeight X x = 1 := by
  have h := sum_slotWeight_mul X (fun _ => 1)
  simp only [mul_one] at h
  rw [h, AbstractFK.empirical_const hN]

theorem law_center {X : Type} [Fintype X] (L : AbstractFK.Law X) (G : X → ℝ) :
    ∑ x, L.mass x * (G x - ∑ y, L.mass y * G y) = 0 := by
  simp only [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, L.total, one_mul, sub_self]

theorem law_mean_abs_le {X : Type} [Fintype X] (L : AbstractFK.Law X) (G : X → ℝ) (B : ℝ)
    (hG : ∀ y, |G y| ≤ B) : |∑ y, L.mass y * G y| ≤ B :=
  calc |∑ y, L.mass y * G y| ≤ ∑ y, |L.mass y * G y| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ y, L.mass y * B := Finset.sum_le_sum fun y _ => by
        rw [abs_mul, abs_of_nonneg (L.nonneg y)]
        exact mul_le_mul_of_nonneg_left (hG y) (L.nonneg y)
    _ = B := by rw [← Finset.sum_mul, L.total, one_mul]

/-- The backward composition is linear in the terminal test. -/
theorem back_lin {S : ℕ → Type} [∀ t, Fintype (S t)] (F : AbstractFK.Flow S) {ι : Type}
    [Fintype ι] (c : ι → ℝ) (t : ℕ) :
    ∀ (m : ℕ) (f : ι → S (t + m) → ℝ),
      F.back t m (fun x => ∑ j, c j * f j x) = fun x => ∑ j, c j * F.back t m (f j) x
  | 0, _ => rfl
  | m + 1, f => by
    have hs : F.step (t + m) (fun x => ∑ j, c j * f j x) =
        fun y => ∑ j, c j * F.step (t + m) (f j) y := by
      funext y
      show F.G (t + m) y * ∑ z, (F.K (t + m) y).mass z * ∑ j, c j * f j z =
        ∑ j, c j * (F.G (t + m) y * ∑ z, (F.K (t + m) y).mass z * f j z)
      simp only [Finset.mul_sum]
      exact Finset.sum_comm.trans
        (Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun z _ => by ring)
    show F.back t m (F.step (t + m) (fun x => ∑ j, c j * f j x)) =
      fun x => ∑ j, c j * F.back t m (F.step (t + m) (f j)) x
    rw [hs]
    exact back_lin F c t m (fun j => F.step (t + m) (f j))

theorem back_sub_self {E Pterm : Type} [Fintype E] [Nonempty E] [Fintype Pterm] {T : ℕ}
    {Fm : AbstractFK.Model E} {Dg : AbstractFK.Grid T} (A : AbstractFK.Dynamics E Pterm Fm Dg)
    (t : ℕ) (g : E ⊕ Pterm → ℝ) : A.flow.back t (t - t) g = g :=
  (congrArg (fun m => A.flow.back t m g) (Nat.sub_self t)).trans rfl

theorem condIID_congr {Ω X : Type*} {m : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω] [Fintype X]
    {N : ℕ} {P : @Measure Ω mΩ} {Y : Ω → Fin N → X} {q q' : Ω → X → ℝ}
    (h : AbstractCLT.CondIID (mΩ := mΩ) P m Y q) (hq : ∀ ω x, q' ω x = q ω x) :
    AbstractCLT.CondIID (mΩ := mΩ) P m Y q' := by
  have e : q' = q := funext fun ω => funext fun x => hq ω x
  rw [e]
  exact h

/-- The finite-product sampling law of a run is the integrated conditional iid law of `AbstractCLT`. -/
theorem condIID_of_run {S : ℕ → Type} [∀ t, Fintype (S t)] {F : AbstractFK.Flow S} {N T : ℕ}
    {Ω : Type*} [mΩ : MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    (I : AbstractFK.Flow.Run F N T Ω P) {t : ℕ} (ht : t ≤ T) :
    AbstractCLT.CondIID P (I.filtration t) (fun ω => I.particles ω t)
      (fun ω x => (F.proposal I.positiveN t (AbstractFK.Flow.history (I.particles ω) t)).mass x) := by
  classical
  intro G hG hbd
  obtain ⟨C, hC⟩ := hbd
  have hmass : ∀ (L : AbstractFK.Law (S t)) (y : S t), L.mass y ≤ 1 := fun L y =>
    (Finset.single_le_sum (f := L.mass) (fun i _ => L.nonneg i) (Finset.mem_univ y)).trans_eq L.total
  have hGm : ∀ xs, Measurable (fun ω => G ω xs) := fun xs =>
    (hG xs).mono (I.filtration.le t) le_rfl
  have hindm : ∀ xs : Fin N → S t,
      Measurable (fun ω => if I.particles ω t = xs then (1 : ℝ) else 0) := fun xs =>
    (I.measurable_history (t := t + 1) (by omega) (fun h => if h.2 = xs then (1 : ℝ) else 0)).mono
      (I.filtration.le (t + 1)) le_rfl
  have hindi : ∀ xs : Fin N → S t,
      Integrable (fun ω => if I.particles ω t = xs then (1 : ℝ) else 0) P := fun xs =>
    I.integrable_history (t := t + 1) (by omega) (fun h => if h.2 = xs then (1 : ℝ) else 0)
  have hqm : ∀ xs : Fin N → S t, Measurable (fun ω => ∏ i,
      (F.proposal I.positiveN t (AbstractFK.Flow.history (I.particles ω) t)).mass (xs i)) := fun xs =>
    (I.measurable_history (t := t) (by omega)
      (fun h => ∏ i, (F.proposal I.positiveN t h).mass (xs i))).mono (I.filtration.le t) le_rfl
  have hcond : ∀ xs : Fin N → S t,
      P[fun ω => if I.particles ω t = xs then (1 : ℝ) else 0 | I.filtration t] =ᵐ[P]
        fun ω => ∏ i, (F.proposal I.positiveN t (AbstractFK.Flow.history (I.particles ω) t)).mass
          (xs i) := by
    intro xs
    have hs : P[fun ω => if I.particles ω t = xs then (1 : ℝ) else 0 | I.filtration t] =ᵐ[P]
        fun ω => ((F.proposal I.positiveN t (AbstractFK.Flow.history (I.particles ω) t)).iid N).mean
          (fun x => if x = xs then (1 : ℝ) else 0) :=
      I.sample t ht (fun h => if h.2 = xs then (1 : ℝ) else 0)
    refine hs.trans (ae_of_all _ fun ω => ?_)
    show ∑ x, (∏ i, (F.proposal I.positiveN t (AbstractFK.Flow.history (I.particles ω) t)).mass
        (x i)) * (if x = xs then (1 : ℝ) else 0) =
      ∏ i, (F.proposal I.positiveN t (AbstractFK.Flow.history (I.particles ω) t)).mass (xs i)
    rw [Finset.sum_eq_single xs]
    · rw [ite_eq_left rfl, mul_one]
    · intro b _ hb
      rw [ite_eq_right hb, mul_zero]
    · intro h
      exact absurd (Finset.mem_univ xs) h
  have hstep : ∀ xs : Fin N → S t,
      ∫ ω, (((if I.particles ω t = xs then (1 : ℝ) else 0 : ℝ) : ℂ) * G ω xs) ∂P =
        ∫ ω, (((∏ i, (F.proposal I.positiveN t (AbstractFK.Flow.history (I.particles ω) t)).mass
          (xs i) : ℝ) : ℂ) * G ω xs) ∂P := by
    intro xs
    have hfg : Integrable ((fun ω => if I.particles ω t = xs then (1 : ℝ) else 0) •
        fun ω => G ω xs) P := by
      refine Integrable.of_bound ((hindm xs).aestronglyMeasurable.smul
        (hGm xs).aestronglyMeasurable) C (ae_of_all _ fun ω => ?_)
      show ‖(if I.particles ω t = xs then (1 : ℝ) else 0) • G ω xs‖ ≤ C
      rw [norm_smul]
      have h1 : ‖(if I.particles ω t = xs then (1 : ℝ) else 0)‖ ≤ 1 := by split_ifs <;> simp
      exact (mul_le_of_le_one_left (norm_nonneg _) h1).trans (hC ω xs)
    have hc := condExp_smul_of_aestronglyMeasurable_right (m := I.filtration t) (hindi xs) hfg
      (hG xs).stronglyMeasurable.aestronglyMeasurable
    calc ∫ ω, (((if I.particles ω t = xs then (1 : ℝ) else 0 : ℝ) : ℂ) * G ω xs) ∂P
        = ∫ ω, ((fun ω => if I.particles ω t = xs then (1 : ℝ) else 0) •
            fun ω => G ω xs) ω ∂P := by
          refine integral_congr_ae (ae_of_all _ fun ω => ?_)
          show _ = (if I.particles ω t = xs then (1 : ℝ) else 0) • G ω xs
          rw [Complex.real_smul]
      _ = ∫ ω, (P[(fun ω => if I.particles ω t = xs then (1 : ℝ) else 0) •
            fun ω => G ω xs | I.filtration t]) ω ∂P :=
          (integral_condExp (I.filtration.le t)).symm
      _ = ∫ ω, (P[fun ω => if I.particles ω t = xs then (1 : ℝ) else 0 | I.filtration t] •
            fun ω => G ω xs) ω ∂P :=
          integral_congr_ae hc
      _ = ∫ ω, (((∏ i, (F.proposal I.positiveN t (AbstractFK.Flow.history (I.particles ω) t)).mass
            (xs i) : ℝ) : ℂ) * G ω xs) ∂P := by
          refine integral_congr_ae ?_
          filter_upwards [hcond xs] with ω hω
          show P[fun ω => if I.particles ω t = xs then (1 : ℝ) else 0 | I.filtration t] ω •
            G ω xs = _
          rw [hω, Complex.real_smul]
  have hint1 : ∀ xs ∈ (Finset.univ : Finset (Fin N → S t)),
      Integrable (fun ω => (((if I.particles ω t = xs then (1 : ℝ) else 0 : ℝ) : ℂ) * G ω xs)) P := by
    intro xs _
    refine Integrable.of_bound ((Complex.measurable_ofReal.comp (hindm xs)).mul
      (hGm xs)).aestronglyMeasurable C (ae_of_all _ fun ω => ?_)
    show ‖(((if I.particles ω t = xs then (1 : ℝ) else 0 : ℝ) : ℂ) * G ω xs)‖ ≤ C
    rw [norm_mul, Complex.norm_real]
    have h1 : ‖(if I.particles ω t = xs then (1 : ℝ) else 0)‖ ≤ 1 := by split_ifs <;> simp
    exact (mul_le_of_le_one_left (norm_nonneg _) h1).trans (hC ω xs)
  have hint2 : ∀ xs ∈ (Finset.univ : Finset (Fin N → S t)),
      Integrable (fun ω => (((∏ i, (F.proposal I.positiveN t
        (AbstractFK.Flow.history (I.particles ω) t)).mass (xs i) : ℝ) : ℂ) * G ω xs)) P := by
    intro xs _
    refine Integrable.of_bound ((Complex.measurable_ofReal.comp (hqm xs)).mul
      (hGm xs)).aestronglyMeasurable C (ae_of_all _ fun ω => ?_)
    show ‖(((∏ i, (F.proposal I.positiveN t (AbstractFK.Flow.history (I.particles ω) t)).mass
      (xs i) : ℝ) : ℂ) * G ω xs)‖ ≤ C
    rw [norm_mul, Complex.norm_real, Real.norm_eq_abs]
    have h0 : 0 ≤ ∏ i, (F.proposal I.positiveN t (AbstractFK.Flow.history (I.particles ω) t)).mass
        (xs i) := Finset.prod_nonneg fun i _ => AbstractFK.Law.nonneg _ _
    have h1 : ∏ i, (F.proposal I.positiveN t (AbstractFK.Flow.history (I.particles ω) t)).mass
        (xs i) ≤ 1 :=
      Finset.prod_le_one₀ (fun i _ => AbstractFK.Law.nonneg _ _) (fun i _ => hmass _ _)
    rw [abs_of_nonneg h0]
    exact (mul_le_of_le_one_left (norm_nonneg _) h1).trans (hC ω xs)
  calc ∫ ω, G ω (I.particles ω t) ∂P
      = ∫ ω, ∑ xs, (((if I.particles ω t = xs then (1 : ℝ) else 0 : ℝ) : ℂ) * G ω xs) ∂P := by
        refine integral_congr_ae (ae_of_all _ fun ω => ?_)
        show G ω (I.particles ω t) =
          ∑ xs, (((if I.particles ω t = xs then (1 : ℝ) else 0 : ℝ) : ℂ) * G ω xs)
        rw [Finset.sum_eq_single (I.particles ω t)]
        · rw [ite_eq_left rfl, Complex.ofReal_one, one_mul]
        · intro b _ hb
          rw [ite_eq_right (fun h => hb h.symm), Complex.ofReal_zero, zero_mul]
        · intro h
          exact absurd (Finset.mem_univ _) h
    _ = ∑ xs, ∫ ω, (((if I.particles ω t = xs then (1 : ℝ) else 0 : ℝ) : ℂ) * G ω xs) ∂P :=
        integral_finsetSum _ hint1
    _ = ∑ xs, ∫ ω, (((∏ i, (F.proposal I.positiveN t (AbstractFK.Flow.history (I.particles ω) t)).mass
          (xs i) : ℝ) : ℂ) * G ω xs) ∂P :=
        Finset.sum_congr rfl fun xs _ => hstep xs
    _ = ∫ ω, ∑ xs, (((∏ i, (F.proposal I.positiveN t (AbstractFK.Flow.history (I.particles ω) t)).mass
          (xs i) : ℝ) : ℂ) * G ω xs) ∂P :=
        (integral_finsetSum _ hint2).symm
    _ = ∫ ω, ∑ xs, (∏ i, ((F.proposal I.positiveN t (AbstractFK.Flow.history (I.particles ω) t)).mass
          (xs i) : ℂ)) * G ω xs ∂P := by
        simp only [Complex.ofReal_prod]

/-- Lemmas 5 and 6 of one run at one horizon, packaged as an `AbstractCLT.Horizon`. -/
def runHorizon {E Pterm : Type} [Fintype E] [Nonempty E] [Fintype Pterm] {T : ℕ}
    {Fm : AbstractFK.Model E} {Dg : AbstractFK.Grid T} (A : AbstractFK.Dynamics E Pterm Fm Dg)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P] {k : ℕ}
    (I : A.flow.Run (k + 1) T Ω P) (t : ℕ) (ht : t ≤ T) (g : E ⊕ Pterm → ℝ) (B γ : ℝ)
    (hB0 : 0 ≤ B) (hB : ∀ x, |g x| ≤ B) (hγ : A.flow.gamma t g = γ) :
    AbstractCLT.Horizon P t k (fun _ => E ⊕ Pterm) B γ where
  z r ω := A.flow.z (I.particles ω) r.val
  η r ω x := slotWeight (I.particles ω r.val) x
  Φ r ω x := (A.flow.proposal I.positiveN r.val (AbstractFK.Flow.history (I.particles ω) r.val)).mass x
  H r := A.flow.back r.val (t - r.val) g
  U r ω := A.flow.U (I.particles ω) r.val (A.flow.back r.val (t - r.val) g)
  z_bounds r ω := ⟨(A.flow.z_mem I.positiveN (I.particles ω) r.val).1.le,
    (A.flow.z_mem I.positiveN (I.particles ω) r.val).2⟩
  weight_nonneg r ω x :=
    (A.flow.proposal I.positiveN r.val (AbstractFK.Flow.history (I.particles ω) r.val)).nonneg x
  weight_sum r ω :=
    (A.flow.proposal I.positiveN r.val (AbstractFK.Flow.history (I.particles ω) r.val)).total
  backward_bound r x := A.flow.back_abs_le r.val (t - r.val) g B hB0 hB x
  increment r ω := by
    have h1 := sum_slotWeight_mul (I.particles ω r.val) (A.flow.back r.val (t - r.val) g)
    have h2 : ∑ x, (A.flow.proposal I.positiveN r.val
        (AbstractFK.Flow.history (I.particles ω) r.val)).mass x * A.flow.back r.val (t - r.val) g x =
        A.flow.phi (I.particles ω) r.val (A.flow.back r.val (t - r.val) g) :=
      A.flow.proposal_mean I.positiveN (I.particles ω) r.val _
    show A.flow.U (I.particles ω) r.val (A.flow.back r.val (t - r.val) g) =
      A.flow.z (I.particles ω) r.val * ∑ x, (slotWeight (I.particles ω r.val) x -
        (A.flow.proposal I.positiveN r.val (AbstractFK.Flow.history (I.particles ω) r.val)).mass x) *
          A.flow.back r.val (t - r.val) g x
    simp only [sub_mul, Finset.sum_sub_distrib, h1, h2]
    rfl
  telescope ω := by
    have hb : A.flow.back t (t - t) g = g := back_sub_self A t g
    have h1 := A.flow.lem6_telescope I.positiveN (I.particles ω) t g
    rw [AbstractFK.Dynamics.sumU_eq_sum] at h1
    show A.flow.z (I.particles ω) t * ∑ x, slotWeight (I.particles ω t) x * A.flow.back t (t - t) g x -
      γ = ∑ r : Fin (t + 1), A.flow.U (I.particles ω) r.val (A.flow.back r.val (t - r.val) g)
    rw [hb, sum_slotWeight_mul, ← hγ, h1]
    exact (Fin.sum_univ_eq_sum_range
      (fun r => A.flow.U (I.particles ω) r (A.flow.back r (t - r) g)) (t + 1)).symm
  cross_integrable r r' := by
    have hr := r.isLt
    have hr' := r'.isLt
    exact (I.U_memLp (show r.val ≤ T by omega) (A.flow.back r.val (t - r.val) g)).integrable_mul
      (I.U_memLp (show r'.val ≤ T by omega) (A.flow.back r'.val (t - r'.val) g))
  orthogonal r r' hrr := by
    have hne : r.val ≠ r'.val := fun h => hrr (Fin.ext h)
    have hr := r.isLt
    have hr' := r'.isLt
    show ∫ ω, A.flow.U (I.particles ω) r.val (A.flow.back r.val (t - r.val) g) *
      A.flow.U (I.particles ω) r'.val (A.flow.back r'.val (t - r'.val) g) ∂P = 0
    rcases Nat.lt_or_gt_of_ne hne with hlt | hlt
    · exact I.lem6_orthogonal hlt (by omega) _ _
    · calc ∫ ω, A.flow.U (I.particles ω) r.val (A.flow.back r.val (t - r.val) g) *
            A.flow.U (I.particles ω) r'.val (A.flow.back r'.val (t - r'.val) g) ∂P
          = ∫ ω, A.flow.U (I.particles ω) r'.val (A.flow.back r'.val (t - r'.val) g) *
            A.flow.U (I.particles ω) r.val (A.flow.back r.val (t - r.val) g) ∂P :=
            integral_congr_ae (ae_of_all _ fun ω => mul_comm _ _)
        _ = 0 := I.lem6_orthogonal hlt (by omega) _ _
  moment r := by
    have hr := r.isLt
    have hc := I.lem6_condVar (show r.val ≤ T by omega) (A.flow.back r.val (t - r.val) g)
    refine (integral_condExp (I.filtration.le r.val)).symm.trans
      (integral_congr_ae (hc.trans (ae_of_all _ fun ω => ?_)))
    have e1 : A.flow.phi (I.particles ω) r.val (fun a => A.flow.back r.val (t - r.val) g a ^ 2) =
        ∑ x, (A.flow.proposal I.positiveN r.val (AbstractFK.Flow.history (I.particles ω) r.val)).mass x *
          A.flow.back r.val (t - r.val) g x ^ 2 :=
      (A.flow.proposal_mean I.positiveN (I.particles ω) r.val _).symm
    have e2 : A.flow.phi (I.particles ω) r.val (A.flow.back r.val (t - r.val) g) =
        ∑ x, (A.flow.proposal I.positiveN r.val (AbstractFK.Flow.history (I.particles ω) r.val)).mass x *
          A.flow.back r.val (t - r.val) g x :=
      (A.flow.proposal_mean I.positiveN (I.particles ω) r.val _).symm
    show A.flow.z (I.particles ω) r.val ^ 2 / ((k + 1 : ℕ) : ℝ) *
        (A.flow.phi (I.particles ω) r.val (fun a => A.flow.back r.val (t - r.val) g a ^ 2) -
          A.flow.phi (I.particles ω) r.val (A.flow.back r.val (t - r.val) g) ^ 2) =
      A.flow.z (I.particles ω) r.val ^ 2 *
        ((∑ x, (A.flow.proposal I.positiveN r.val
            (AbstractFK.Flow.history (I.particles ω) r.val)).mass x *
            A.flow.back r.val (t - r.val) g x ^ 2) -
          (∑ x, (A.flow.proposal I.positiveN r.val
            (AbstractFK.Flow.history (I.particles ω) r.val)).mass x *
            A.flow.back r.val (t - r.val) g x) ^ 2) / (k + 1 : ℝ)
    rw [e1, e2]
    push_cast
    ring

/-- Lemmas 5 and 6 at stage `t` for every test function, for the family of runs `I k`. -/
def runPredictionModel {E Pterm : Type} [Fintype E] [Nonempty E] [Fintype Pterm] {T : ℕ}
    {Fm : AbstractFK.Model E} {Dg : AbstractFK.Grid T} (A : AbstractFK.Dynamics E Pterm Fm Dg)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    (I : ∀ k, A.flow.Run (k + 1) T Ω P) (t : ℕ) (ht : t ≤ T)
    (z : ℕ → Ω → ℝ) (q : ℕ → Ω → E ⊕ Pterm → ℝ)
    (hz : ∀ k ω, z k ω = A.flow.z ((I k).particles ω) t)
    (hq : ∀ k ω x, q k ω x = (A.flow.proposal (I k).positiveN t
      (AbstractFK.Flow.history ((I k).particles ω) t)).mass x) :
    AbstractCLT.PredictionModel P (fun _ : ℕ => E ⊕ Pterm) t (Fm.zeta (Dg.temp t))
      (A.lawAt t).mass z q where
  horizon g k := runHorizon A (I k) t ht g ‖g‖ (Fm.zeta (Dg.temp t) * ∑ x, (A.lawAt t).mass x * g x)
    (norm_nonneg g) (fun x => (Real.norm_eq_abs (g x)).symm.trans_le (norm_le_pi_norm g x))
    (A.lem5 t ht g)
  predicted_eq g k ω := by
    show A.flow.z ((I k).particles ω) t * ∑ x, (A.flow.proposal (I k).positiveN t
        (AbstractFK.Flow.history ((I k).particles ω) t)).mass x * A.flow.back t (t - t) g x =
      z k ω * ∑ x, q k ω x * g x
    rw [back_sub_self A t g, hz k ω]
    simp only [hq k ω]

/-- The stage law: the proposal of the run up to the horizon, the start law afterwards. -/
def fkLaw {E Pterm : Type} [Fintype E] [Nonempty E] [Fintype Pterm] {T : ℕ}
    {Fm : AbstractFK.Model E} {Dg : AbstractFK.Grid T} (A : AbstractFK.Dynamics E Pterm Fm Dg)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} (I : ∀ k, A.flow.Run (k + 1) T Ω P)
    (t k : ℕ) (ω : Ω) : AbstractFK.Law (E ⊕ Pterm) :=
  if t ≤ T then A.flow.proposal (I k).positiveN t (AbstractFK.Flow.history ((I k).particles ω) t)
  else A.flow.start

/-- The stage mass `z_t` of the run up to the horizon, zero afterwards. -/
def fkZ {E Pterm : Type} [Fintype E] [Nonempty E] [Fintype Pterm] {T : ℕ}
    {Fm : AbstractFK.Model E} {Dg : AbstractFK.Grid T} (A : AbstractFK.Dynamics E Pterm Fm Dg)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} (I : ∀ k, A.flow.Run (k + 1) T Ω P)
    (t k : ℕ) (ω : Ω) : ℝ :=
  if t ≤ T then A.flow.z ((I k).particles ω) t else 0

/-- The backward observables `H_t^j = Q_{t+1} ⋯ Q_T f_j`. -/
def fkH {E Pterm : Type} [Fintype E] [Nonempty E] [Fintype Pterm] {T : ℕ}
    {Fm : AbstractFK.Model E} {Dg : AbstractFK.Grid T} (A : AbstractFK.Dynamics E Pterm Fm Dg)
    {p : ℕ} (f : Fin (p + 1) → E ⊕ Pterm → ℝ) (t : ℕ) (j : Fin (p + 1)) : E ⊕ Pterm → ℝ :=
  A.flow.back t (T - t) (f j)

/-- The martingale increment of the projected backward observable, zero after the horizon. -/
def fkU {E Pterm : Type} [Fintype E] [Nonempty E] [Fintype Pterm] {T : ℕ}
    {Fm : AbstractFK.Model E} {Dg : AbstractFK.Grid T} (A : AbstractFK.Dynamics E Pterm Fm Dg)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} (I : ∀ k, A.flow.Run (k + 1) T Ω P)
    {p : ℕ} (f : Fin (p + 1) → E ⊕ Pterm → ℝ) (a : Fin (p + 1) → ℝ) (t k : ℕ) (ω : Ω) : ℝ :=
  if t ≤ T then A.flow.U ((I k).particles ω) t (fun x => ∑ j, a j * fkH A f t j x) else 0

theorem fkLaw_of_le {E Pterm : Type} [Fintype E] [Nonempty E] [Fintype Pterm] {T : ℕ}
    {Fm : AbstractFK.Model E} {Dg : AbstractFK.Grid T} (A : AbstractFK.Dynamics E Pterm Fm Dg)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} (I : ∀ k, A.flow.Run (k + 1) T Ω P)
    {t : ℕ} (h : t ≤ T) (k : ℕ) (ω : Ω) :
    fkLaw A I t k ω = A.flow.proposal (I k).positiveN t
      (AbstractFK.Flow.history ((I k).particles ω) t) := by
  unfold fkLaw
  exact ite_eq_left h

theorem fkLaw_of_gt {E Pterm : Type} [Fintype E] [Nonempty E] [Fintype Pterm] {T : ℕ}
    {Fm : AbstractFK.Model E} {Dg : AbstractFK.Grid T} (A : AbstractFK.Dynamics E Pterm Fm Dg)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} (I : ∀ k, A.flow.Run (k + 1) T Ω P)
    {t : ℕ} (h : ¬ t ≤ T) (k : ℕ) (ω : Ω) : fkLaw A I t k ω = A.flow.start := by
  unfold fkLaw
  exact ite_eq_right h

theorem fkZ_of_le {E Pterm : Type} [Fintype E] [Nonempty E] [Fintype Pterm] {T : ℕ}
    {Fm : AbstractFK.Model E} {Dg : AbstractFK.Grid T} (A : AbstractFK.Dynamics E Pterm Fm Dg)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} (I : ∀ k, A.flow.Run (k + 1) T Ω P)
    {t : ℕ} (h : t ≤ T) (k : ℕ) (ω : Ω) : fkZ A I t k ω = A.flow.z ((I k).particles ω) t := by
  unfold fkZ
  exact ite_eq_left h

theorem fkZ_of_gt {E Pterm : Type} [Fintype E] [Nonempty E] [Fintype Pterm] {T : ℕ}
    {Fm : AbstractFK.Model E} {Dg : AbstractFK.Grid T} (A : AbstractFK.Dynamics E Pterm Fm Dg)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} (I : ∀ k, A.flow.Run (k + 1) T Ω P)
    {t : ℕ} (h : ¬ t ≤ T) (k : ℕ) (ω : Ω) : fkZ A I t k ω = 0 := by
  unfold fkZ
  exact ite_eq_right h

theorem fkU_of_le {E Pterm : Type} [Fintype E] [Nonempty E] [Fintype Pterm] {T : ℕ}
    {Fm : AbstractFK.Model E} {Dg : AbstractFK.Grid T} (A : AbstractFK.Dynamics E Pterm Fm Dg)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} (I : ∀ k, A.flow.Run (k + 1) T Ω P)
    {p : ℕ} (f : Fin (p + 1) → E ⊕ Pterm → ℝ) (a : Fin (p + 1) → ℝ)
    {t : ℕ} (h : t ≤ T) (k : ℕ) (ω : Ω) :
    fkU A I f a t k ω = A.flow.U ((I k).particles ω) t (fun x => ∑ j, a j * fkH A f t j x) := by
  unfold fkU
  exact ite_eq_left h

theorem fkU_of_gt {E Pterm : Type} [Fintype E] [Nonempty E] [Fintype Pterm] {T : ℕ}
    {Fm : AbstractFK.Model E} {Dg : AbstractFK.Grid T} (A : AbstractFK.Dynamics E Pterm Fm Dg)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} (I : ∀ k, A.flow.Run (k + 1) T Ω P)
    {p : ℕ} (f : Fin (p + 1) → E ⊕ Pterm → ℝ) (a : Fin (p + 1) → ℝ)
    {t : ℕ} (h : ¬ t ≤ T) (k : ℕ) (ω : Ω) : fkU A I f a t k ω = 0 := by
  unfold fkU
  exact ite_eq_right h

theorem fkLaw_meas {E Pterm : Type} [Fintype E] [Nonempty E] [Fintype Pterm] {T : ℕ}
    {Fm : AbstractFK.Model E} {Dg : AbstractFK.Grid T} (A : AbstractFK.Dynamics E Pterm Fm Dg)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} (I : ∀ k, A.flow.Run (k + 1) T Ω P)
    (t k : ℕ) (x : E ⊕ Pterm) :
    Measurable[(I k).filtration t] (fun ω => (fkLaw A I t k ω).mass x) := by
  by_cases h : t ≤ T
  · have e : (fun ω => (fkLaw A I t k ω).mass x) = fun ω => (A.flow.proposal (I k).positiveN t
        (AbstractFK.Flow.history ((I k).particles ω) t)).mass x :=
      funext fun ω => congrArg (fun L : AbstractFK.Law (E ⊕ Pterm) => L.mass x) (fkLaw_of_le A I h k ω)
    rw [e]
    exact (I k).measurable_history (by omega)
      (fun hh => (A.flow.proposal (I k).positiveN t hh).mass x)
  · have e : (fun ω => (fkLaw A I t k ω).mass x) = fun _ => A.flow.start.mass x :=
      funext fun ω => congrArg (fun L : AbstractFK.Law (E ⊕ Pterm) => L.mass x) (fkLaw_of_gt A I h k ω)
    rw [e]
    exact measurable_const

theorem fkZ_meas {E Pterm : Type} [Fintype E] [Nonempty E] [Fintype Pterm] {T : ℕ}
    {Fm : AbstractFK.Model E} {Dg : AbstractFK.Grid T} (A : AbstractFK.Dynamics E Pterm Fm Dg)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} (I : ∀ k, A.flow.Run (k + 1) T Ω P)
    (t k : ℕ) : Measurable[(I k).filtration t] (fkZ A I t k) := by
  by_cases h : t ≤ T
  · have e : fkZ A I t k = fun ω => A.flow.z ((I k).particles ω) t :=
      funext fun ω => fkZ_of_le A I h k ω
    rw [e]
    exact ((I k).lem6_measurable h (fun _ => 0)).1
  · have e : fkZ A I t k = fun _ => 0 := funext fun ω => fkZ_of_gt A I h k ω
    rw [e]
    exact measurable_const

theorem fkU_meas {E Pterm : Type} [Fintype E] [Nonempty E] [Fintype Pterm] {T : ℕ}
    {Fm : AbstractFK.Model E} {Dg : AbstractFK.Grid T} (A : AbstractFK.Dynamics E Pterm Fm Dg)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} (I : ∀ k, A.flow.Run (k + 1) T Ω P)
    {p : ℕ} (f : Fin (p + 1) → E ⊕ Pterm → ℝ) (a : Fin (p + 1) → ℝ) (r k t : ℕ) (hrt : r < t) :
    Measurable[(I k).filtration t] (fkU A I f a r k) := by
  by_cases h : r ≤ T
  · have e : fkU A I f a r k =
        fun ω => A.flow.U ((I k).particles ω) r (fun x => ∑ j, a j * fkH A f r j x) :=
      funext fun ω => fkU_of_le A I f a h k ω
    rw [e]
    exact ((I k).lem6_measurable h _).2.2.mono ((I k).filtration.mono (show r + 1 ≤ t by omega))
      le_rfl
  · have e : fkU A I f a r k = fun _ => 0 := funext fun ω => fkU_of_gt A I f a h k ω
    rw [e]
    exact measurable_const

/-- `z (N⁻¹ ∑ Y - m) = z N⁻¹ ∑ (Y - m)` for `N = k + 1` slots. -/
theorem mul_avg_sub {N : ℕ} (z m : ℝ) (Y : Fin (N + 1) → ℝ) :
    z * ((∑ i, Y i) / ((N + 1 : ℕ) : ℝ) - m) = z / ((N : ℝ) + 1) * ∑ i, (Y i - m) := by
  have hk : ((N : ℝ) + 1)⁻¹ * ((N : ℝ) + 1) = 1 := inv_mul_cancel₀ (by positivity)
  rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  push_cast
  linear_combination (z * m) * hk

theorem fkH_abs_le {E Pterm : Type} [Fintype E] [Nonempty E] [Fintype Pterm] {T : ℕ}
    {Fm : AbstractFK.Model E} {Dg : AbstractFK.Grid T} (A : AbstractFK.Dynamics E Pterm Fm Dg)
    {p : ℕ} (f : Fin (p + 1) → E ⊕ Pterm → ℝ) (hf : ∀ j x, |f j x| ≤ 1) (t : ℕ)
    (j : Fin (p + 1)) (x : E ⊕ Pterm) : |fkH A f t j x| ≤ 1 :=
  A.flow.back_abs_le t (T - t) (f j) 1 zero_le_one (fun y => hf j y) x

/-- The scalar martingale array of one Cramér–Wold direction `a`, built from the runs `I k`. -/
def runStageArray {E Pterm : Type} [Fintype E] [Nonempty E] [Fintype Pterm] {T : ℕ}
    {Fm : AbstractFK.Model E} {Dg : AbstractFK.Grid T} (A : AbstractFK.Dynamics E Pterm Fm Dg)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    (I : ∀ k, A.flow.Run (k + 1) T Ω P) {p : ℕ} (f : Fin (p + 1) → E ⊕ Pterm → ℝ)
    (hf : ∀ j x, |f j x| ≤ 1) (a : AbstractCLT.Vector (p + 1)) :
    AbstractCLT.StageArray P (fun _ : ℕ => E ⊕ Pterm) (T + 1) (2 * ∑ j, |a j|) where
  past t k := (I k).filtration t
  past_le t k := (I k).filtration.le t
  X t k ω := (I k).particles ω t
  q t k ω x := (fkLaw A I t k ω).mass x
  Y t k ω x := (∑ j, a j * fkH A f t j x) - ∑ y, (fkLaw A I t k ω).mass y * ∑ j, a j * fkH A f t j y
  z := fkZ A I
  U := fkU A I f (WithLp.ofLp a)
  iid t ht k := condIID_congr (condIID_of_run (I k) (show t ≤ T by omega))
    (fun ω x => congrArg (fun L : AbstractFK.Law (E ⊕ Pterm) => L.mass x)
      (fkLaw_of_le A I (show t ≤ T by omega) k ω))
  q_meas t k x := fkLaw_meas A I t k x
  Y_meas t k x := measurable_const.sub
    (Finset.measurable_sum _ fun y _ => (fkLaw_meas A I t k y).mul measurable_const)
  z_meas t k := fkZ_meas A I t k
  U_meas t k := (fkU_meas A I f (WithLp.ofLp a) t k (t + 1) (Nat.lt_succ_self t)).mono
    ((I k).filtration.le _) le_rfl
  predictable_sum t k := Finset.measurable_sum _ fun r hr =>
    fkU_meas A I f (WithLp.ofLp a) r k t (Finset.mem_range.mp hr)
  q_nonnegative t k ω x := (fkLaw A I t k ω).nonneg x
  mass_one t k ω := (fkLaw A I t k ω).total
  center t k ω := law_center (fkLaw A I t k ω) (fun x => ∑ j, a j * fkH A f t j x)
  bound t k ω x := by
    have hG : ∀ y, |∑ j, a j * fkH A f t j y| ≤ ∑ j, |a j| := fun y =>
      AbstractCLT.projection_bound (fkH A f t) (fun j y => fkH_abs_le A f hf t j y) (WithLp.ofLp a) y
    have hm := law_mean_abs_le (fkLaw A I t k ω) (fun y => ∑ j, a j * fkH A f t j y) _ hG
    have h1 := abs_le.mp (hG x)
    have h2 := abs_le.mp hm
    show |(∑ j, a j * fkH A f t j x) -
      ∑ y, (fkLaw A I t k ω).mass y * ∑ j, a j * fkH A f t j y| ≤ 2 * ∑ j, |a j|
    rw [abs_le]
    constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]
  weight t k ω := by
    show fkZ A I t k ω ∈ Set.Icc (0 : ℝ) 1
    by_cases h : t ≤ T
    · rw [fkZ_of_le A I h k ω]
      exact ⟨(A.flow.z_mem (I k).positiveN ((I k).particles ω) t).1.le,
        (A.flow.z_mem (I k).positiveN ((I k).particles ω) t).2⟩
    · rw [fkZ_of_gt A I h k ω]
      exact ⟨le_rfl, zero_le_one⟩
  empirical t ht k ω := by
    have h : t ≤ T := by omega
    show fkU A I f (WithLp.ofLp a) t k ω = fkZ A I t k ω / (k + 1 : ℝ) *
      ∑ i, ((∑ j, a j * fkH A f t j ((I k).particles ω t i)) -
        ∑ y, (fkLaw A I t k ω).mass y * ∑ j, a j * fkH A f t j y)
    rw [fkU_of_le A I f _ h, fkZ_of_le A I h, fkLaw_of_le A I h, AbstractFK.Flow.U,
      ← A.flow.proposal_mean (I k).positiveN ((I k).particles ω) t]
    exact mul_avg_sub _ _ _

/-- The terminal tests `f_0 = 1`, `f_j = h_j - PIP_j` on tagged records (zero `h_j` off records). -/
def fkTestG {E Pterm : Type} {p : ℕ} (h : Fin p → Pterm → ℝ) (pip : Fin p → ℝ) :
    Fin (p + 1) → E ⊕ Pterm → ℝ :=
  AbstractCLT.terminalTest (fun j => AbstractFK.terminalTest (E := E) (h j)) pip

theorem fkTestG_abs_le {E Pterm : Type} {p : ℕ} (h : Fin p → Pterm → ℝ) (pip : Fin p → ℝ)
    (hh : ∀ j b, h j b ∈ Set.Icc (0 : ℝ) 1) (hpip : ∀ j, pip j ∈ Set.Icc (0 : ℝ) 1)
    (j : Fin (p + 1)) (x : E ⊕ Pterm) : |fkTestG (E := E) h pip j x| ≤ 1 := by
  refine AbstractCLT.terminalTest_bound (fun i y => ?_) hpip j x
  cases y with
  | inl e => exact ⟨le_rfl, zero_le_one⟩
  | inr b => exact hh i b

/-- The PIP estimates of the run (empirical means of the records). -/
def fkEst {E Pterm : Type} [Fintype E] [Nonempty E] [Fintype Pterm] {T : ℕ}
    {Fm : AbstractFK.Model E} {Dg : AbstractFK.Grid T} (A : AbstractFK.Dynamics E Pterm Fm Dg)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} (I : ∀ k, A.flow.Run (k + 1) T Ω P)
    {p : ℕ} (h : Fin p → Pterm → ℝ) (k : ℕ) (ω : Ω) (j : Fin p) : ℝ :=
  ∑ x, slotWeight ((I k).particles ω T) x * AbstractFK.terminalTest (E := E) (h j) x

/-- The unnormalised particle vector of `AbstractCLT.particleVector`. -/
def fkVec {E Pterm : Type} [Fintype E] [Nonempty E] [Fintype Pterm] {T : ℕ}
    {Fm : AbstractFK.Model E} {Dg : AbstractFK.Grid T} (A : AbstractFK.Dynamics E Pterm Fm Dg)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} (I : ∀ k, A.flow.Run (k + 1) T Ω P)
    {p : ℕ} (h : Fin p → Pterm → ℝ) (pip : Fin p → ℝ) (k : ℕ) (ω : Ω) :
    AbstractCLT.Vector (p + 1) :=
  AbstractCLT.particleVector k Fm.c (A.flow.z ((I k).particles ω) T) (fkEst A I h k ω) pip

theorem measurable_particleVector {Ω : Type*} [MeasurableSpace Ω] {p : ℕ} (k : ℕ) (c : ℝ)
    {z : Ω → ℝ} {est : Ω → Fin p → ℝ} (pip : Fin p → ℝ) (hz : Measurable z)
    (he : ∀ j, Measurable fun ω => est ω j) :
    Measurable fun ω => AbstractCLT.particleVector k c (z ω) (est ω) pip := by
  have h : Measurable fun ω => (Fin.cases (Real.sqrt (k + 1 : ℝ) * (z ω - c))
      (fun j => Real.sqrt (k + 1 : ℝ) * z ω * (est ω j - pip j)) : Fin (p + 1) → ℝ) := by
    rw [measurable_pi_iff]
    intro i
    refine Fin.cases ?_ (fun j => ?_) i
    · simp only [Fin.cases_zero]
      exact measurable_const.mul (hz.sub measurable_const)
    · simp only [Fin.cases_succ]
      exact (measurable_const.mul hz).mul ((he j).sub measurable_const)
  exact (PiLp.continuous_toLp 2 (fun _ : Fin (p + 1) => ℝ)).measurable.comp h

theorem fkZT_meas {E Pterm : Type} [Fintype E] [Nonempty E] [Fintype Pterm] {T : ℕ}
    {Fm : AbstractFK.Model E} {Dg : AbstractFK.Grid T} (A : AbstractFK.Dynamics E Pterm Fm Dg)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} (I : ∀ k, A.flow.Run (k + 1) T Ω P) (k : ℕ) :
    Measurable (fun ω => A.flow.z ((I k).particles ω) T) :=
  ((I k).lem6_measurable le_rfl (fun _ => 0)).1.mono ((I k).filtration.le T) le_rfl

theorem fkVec_meas {E Pterm : Type} [Fintype E] [Nonempty E] [Fintype Pterm] {T : ℕ}
    {Fm : AbstractFK.Model E} {Dg : AbstractFK.Grid T} (A : AbstractFK.Dynamics E Pterm Fm Dg)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} (I : ∀ k, A.flow.Run (k + 1) T Ω P)
    {p : ℕ} (h : Fin p → Pterm → ℝ) (pip : Fin p → ℝ) (k : ℕ) :
    Measurable (fkVec A I h pip k) := by
  have he : ∀ j, Measurable fun ω => fkEst A I h k ω j := fun j =>
    ((I k).measurable_history (t := T + 1) le_rfl
      (fun hh => ∑ x, slotWeight hh.2 x * AbstractFK.terminalTest (E := E) (h j) x)).mono
      ((I k).filtration.le _) le_rfl
  exact measurable_particleVector k Fm.c pip (fkZT_meas A I k) he

/-- The partial sum of the scalar array in direction `a` is the projection of the particle vector
(Lemmas 5 and 6 at the terminal horizon). -/
theorem fk_projection {E Pterm : Type} [Fintype E] [Nonempty E] [Fintype Pterm] {T : ℕ}
    {Fm : AbstractFK.Model E} {Dg : AbstractFK.Grid T} (A : AbstractFK.Dynamics E Pterm Fm Dg)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    (I : ∀ k, A.flow.Run (k + 1) T Ω P) {p : ℕ} (h : Fin p → Pterm → ℝ) (pip : Fin p → ℝ)
    (hf : ∀ j x, |fkTestG (E := E) h pip j x| ≤ 1)
    (htarget : ∀ j, A.μT.mean (h j) = pip j) (a : AbstractCLT.Vector (p + 1)) (k : ℕ) (ω : Ω) :
    (runStageArray A I (fkTestG h pip) hf a).partialSum (T + 1) k ω =
      inner ℝ a (fkVec A I h pip k ω) := by
  have h1 : ∑ r ∈ Finset.range (T + 1), fkU A I (fkTestG h pip) (WithLp.ofLp a) r k ω =
      A.flow.sumU ((I k).particles ω) T (fun x => ∑ j, a j * fkTestG (E := E) h pip j x) := by
    rw [AbstractFK.Dynamics.sumU_eq_sum]
    refine Finset.sum_congr rfl fun r hr => ?_
    have hrT : r ≤ T := by have := Finset.mem_range.mp hr; omega
    rw [fkU_of_le A I _ _ hrT]
    exact congrArg (A.flow.U ((I k).particles ω) r)
      (back_lin A.flow (WithLp.ofLp a) r (T - r) (fkTestG h pip)).symm
  have hzero : ∀ i : Fin p, A.μT.mean (fun b => fkTestG (E := E) h pip i.succ (Sum.inr b)) = 0 := by
    intro i
    have e : (fun b => fkTestG (E := E) h pip i.succ (Sum.inr b)) = fun b => h i b - pip i :=
      funext fun b => by simp [fkTestG, AbstractCLT.terminalTest, AbstractFK.terminalTest]
    rw [e, AbstractFK.Law.mean_sub, AbstractFK.Law.mean_const]
    have e' : A.μT.mean (fun b => h i b) = pip i := htarget i
    rw [e', sub_self]
  have hone : A.μT.mean (fun b => fkTestG (E := E) h pip 0 (Sum.inr b)) = 1 := by
    have e : (fun b => fkTestG (E := E) h pip 0 (Sum.inr b)) = fun _ => (1 : ℝ) :=
      funext fun b => by simp [fkTestG, AbstractCLT.terminalTest]
    rw [e, AbstractFK.Law.mean_const]
  have h4 : A.μT.mean (fun b => ∑ j, a j * fkTestG (E := E) h pip j (Sum.inr b)) = a 0 := by
    rw [AbstractFK.Law.mean_sum]
    simp only [AbstractFK.Law.mean_mul_left]
    rw [Fin.sum_univ_succ, hone, mul_one]
    simp only [hzero, mul_zero, Finset.sum_const_zero, add_zero]
  refine Eq.trans ?_ (AbstractCLT.terminal_projection k Fm.c (A.flow.z ((I k).particles ω) T)
    (slotWeight ((I k).particles ω T)) (sum_slotWeight (Nat.succ_pos k) _)
    (fun j => AbstractFK.terminalTest (E := E) (h j)) pip a)
  have h5 : ∑ x, slotWeight ((I k).particles ω T) x * ∑ j, a j *
      AbstractCLT.terminalTest (fun j => AbstractFK.terminalTest (E := E) (h j)) pip j x =
      AbstractFK.empirical ((I k).particles ω T) (fun x => ∑ j, a j * fkTestG (E := E) h pip j x) :=
    sum_slotWeight_mul _ _
  rw [h5]
  show Real.sqrt (k + 1 : ℝ) * ∑ r ∈ Finset.range (T + 1), fkU A I (fkTestG h pip) (WithLp.ofLp a) r k ω = _
  rw [h1, ← A.flow.lem6_telescope (I k).positiveN ((I k).particles ω) T, A.lem5_terminal, h4]
  ring

/-- **Run-level vector CLT.** For runs `I k` of a Feynman–Kac dynamics with `k + 1` particles,
the normalised island vector converges to the Gaussian with the abstract covariance. -/
theorem fk_vector_clt {E Pterm : Type} [Fintype E] [Nonempty E] [Fintype Pterm] {T : ℕ}
    {Fm : AbstractFK.Model E} {Dg : AbstractFK.Grid T} (A : AbstractFK.Dynamics E Pterm Fm Dg)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    (I : ∀ k, A.flow.Run (k + 1) T Ω P) {p : ℕ} (h : Fin p → Pterm → ℝ) (pip : Fin p → ℝ)
    (hh : ∀ j b, h j b ∈ Set.Icc (0 : ℝ) 1) (hpip : ∀ j, pip j ∈ Set.Icc (0 : ℝ) 1)
    (htarget : ∀ j, A.μT.mean (h j) = pip j) :
    TendstoInDistribution
      (fun k ω => AbstractCLT.rescalePips Fm.c
        ((1 / Fm.c) • fkVec A I h pip k ω, 1 / A.flow.z ((I k).particles ω) T))
      atTop id (fun _ => P)
      (AbstractCLT.normalLaw (p + 1) (AbstractCLT.sigma (T := T) (E := fun _ => E ⊕ Pterm)
        (1 / Fm.c) (fun t => Fm.zeta (Dg.temp t.val)) (fun t => (A.lawAt t.val).mass)
        (fun t => fkH A (fkTestG h pip) t.val))) := by
  have hf : ∀ j x, |fkTestG (E := E) h pip j x| ≤ 1 := fkTestG_abs_le h pip hh hpip
  obtain ⟨-, hd⟩ := AbstractCLT.smc_vector_clt (P₀ := P) (p := p) (T := T)
    (E := fun _ : ℕ => E ⊕ Pterm) Fm.c_mem
    (fun t => Fm.zeta (Dg.temp t)) (fun t => (A.lawAt t).mass) (fkH A (fkTestG h pip))
    (fun t x => (A.lawAt t).nonneg x) (fun t => (A.lawAt t).total)
    (by
      show Fm.zeta (Dg.temp T) = Fm.c
      rw [AbstractFK.Grid.temp_last, AbstractFK.Model.zeta_one])
    (fun a => 2 * ∑ j, |a j|)
    (fun a => mul_nonneg zero_le_two (Finset.sum_nonneg fun j _ => abs_nonneg _))
    (fun a => runStageArray A I (fkTestG h pip) hf a)
    (fkVec A I h pip) (fun k ω => A.flow.z ((I k).particles ω) T)
    (fun k => fkVec_meas A I h pip k) (fun k => fkZT_meas A I k)
    (funext fun k => funext fun ω => fkZ_of_le A I le_rfl k ω)
    (fun a k ω => fk_projection A I h pip hf htarget a k ω)
    (fun a t ht => runPredictionModel A I t ht (fkZ A I t) (fun k ω x => (fkLaw A I t k ω).mass x)
      (fun k ω => fkZ_of_le A I ht k ω)
      (fun k ω x => congrArg (fun L : AbstractFK.Law (E ⊕ Pterm) => L.mass x)
        (fkLaw_of_le A I ht k ω)))
    (fun a t _ k ω x => rfl)
  exact hd

/-! ## 6. The concrete flow against the backward operators of `Statement.lean` -/

theorem flowG_inl {n p : ℕ} {D : Data n p} (hD : ValidData D) {ss : SamplerSettings p} {g : GridL}
    (hK : KernelInvHyp D ss g) (t : ℕ) (x : State D) :
    (concreteDynamics D hD ss g hK).flow.G t (Sum.inl x) = Gbar D ss g (t + 1) x.val := by
  show Real.exp (((concreteGrid g).temp (t + 1) - (concreteGrid g).temp t) *
      (dFunc D ss x.val - (concreteModel D hD ss).b)) =
    Real.exp ((gridAt (glGrid g) (t + 1) - gridAt (glGrid g) (t + 1 - 1)) *
      (dFunc D ss x.val - dMax D ss))
  rw [concrete_temp, concrete_temp, concrete_b, Nat.add_sub_cancel]

/-- An interior step of the concrete flow is `Q_{t+1}` of `Statement.lean`. -/
theorem step_inl_interior {n p : ℕ} {D : Data n p} (hD : ValidData D) {ss : SamplerSettings p}
    {g : GridL} (hK : KernelInvHyp D ss g) {t : ℕ} (ht : t < glT g - 1)
    (Φ : State D ⊕ Record ss g → ℝ) (x : State D) :
    (concreteDynamics D hD ss g hK).flow.step t Φ (Sum.inl x) =
      Gbar D ss g (t + 1) x.val *
        ∑ y : State D, Kker D ss (gridAt (glGrid g) (t + 1)) x.val y.val * Φ (Sum.inl y) := by
  have hK' : (concreteDynamics D hD ss g hK).flow.K t (Sum.inl x) =
      (((concreteDynamics D hD ss g hK).K ⟨t, ht⟩) x).map Sum.inl := by
    show (if hi : t < glT g - 1 then (((concreteDynamics D hD ss g hK).K ⟨t, hi⟩) x).map Sum.inl
      else ((concreteDynamics D hD ss g hK).KT x).map Sum.inr) = _
    exact dite_eq_left ht
  show (concreteDynamics D hD ss g hK).flow.G t (Sum.inl x) *
    ((concreteDynamics D hD ss g hK).flow.K t (Sum.inl x)).mean Φ = _
  rw [hK', AbstractFK.Law.mean_map, flowG_inl hD hK t x]
  show Gbar D ss g (t + 1) x.val *
      ∑ y : State D, Kker D ss ((concreteGrid g).temp (t + 1)) x.val y.val * Φ (Sum.inl y) = _
  rw [concrete_temp]

/-- The last step of the concrete flow is `Q_T` of `Statement.lean`. -/
theorem step_inl_last {n p : ℕ} {D : Data n p} (hD : ValidData D) {ss : SamplerSettings p}
    {g : GridL} (hK : KernelInvHyp D ss g) {t : ℕ} (ht : ¬ t < glT g - 1)
    (Φ : State D ⊕ Record ss g → ℝ) (x : State D) :
    (concreteDynamics D hD ss g hK).flow.step t Φ (Sum.inl x) =
      Gbar D ss g (t + 1) x.val * ∑ ρ, KTker D ss (glL g) x.val ρ * Φ (Sum.inr ρ) := by
  have hK' : (concreteDynamics D hD ss g hK).flow.K t (Sum.inl x) =
      ((concreteDynamics D hD ss g hK).KT x).map Sum.inr := by
    show (if hi : t < glT g - 1 then (((concreteDynamics D hD ss g hK).K ⟨t, hi⟩) x).map Sum.inl
      else ((concreteDynamics D hD ss g hK).KT x).map Sum.inr) = _
    exact dite_eq_right ht
  show (concreteDynamics D hD ss g hK).flow.G t (Sum.inl x) *
    ((concreteDynamics D hD ss g hK).flow.K t (Sum.inl x)).mean Φ = _
  rw [hK', AbstractFK.Law.mean_map, flowG_inl hD hK t x]
  rfl

/-- Interior backward composition equals `iterBack` (`Q_{t+1} ⋯ Q_s h`). -/
theorem back_inl_interior {n p : ℕ} {D : Data n p} (hD : ValidData D) {ss : SamplerSettings p}
    {g : GridL} (hK : KernelInvHyp D ss g) (G : State D ⊕ Record ss g → ℝ)
    (h : Finset (Fin p) → ℝ) (hG : ∀ y : State D, G (Sum.inl y) = h y.val) {s : ℕ}
    (hs : s < glT g) :
    ∀ (m t : ℕ), t + m = s → ∀ x : State D,
      (concreteDynamics D hD ss g hK).flow.back t m G (Sum.inl x) = iterBack D ss g h s m x.val := by
  intro m
  induction m with
  | zero =>
    intro t _ x
    exact hG x
  | succ m ih =>
    intro t ht x
    rw [AbstractFK.Dynamics.back_step, step_inl_interior (t := t) hD hK (by omega) _ x]
    simp only [ih (t + 1) (by omega)]
    rw [sum_state D (fun S => Kker D ss (gridAt (glGrid g) (t + 1)) x.val S *
      iterBack D ss g h s m S) (fun S hS => by simp only [hK.support (gridAt (glGrid g) (t + 1)) x S hS, zero_mul])]
    have h2 : s - m = t + 1 := by omega
    show _ = Qop D ss g (s - m) (iterBack D ss g h s m) x.val
    rw [h2]
    rfl

/-- Backward composition up to the terminal recording equals `iterBack` of `Q_T f`. -/
theorem back_inl_terminal {n p : ℕ} {D : Data n p} (hD : ValidData D) {ss : SamplerSettings p}
    {g : GridL} (hK : KernelInvHyp D ss g) (G : State D ⊕ Record ss g → ℝ)
    (f' : Record ss g → ℝ) (hG : ∀ ρ, G (Sum.inr ρ) = f' ρ) :
    ∀ (m t : ℕ), t + m + 1 = glT g → ∀ x : State D,
      (concreteDynamics D hD ss g hK).flow.back t (m + 1) G (Sum.inl x) =
        iterBack D ss g (QopT D ss g f') (glT g - 1) m x.val := by
  intro m
  induction m with
  | zero =>
    intro t ht x
    show (concreteDynamics D hD ss g hK).flow.step t G (Sum.inl x) = QopT D ss g f' x.val
    rw [step_inl_last (t := t) hD hK (by omega) G x]
    have h1 : t + 1 = glT g := by omega
    simp only [QopT, hG, h1]
  | succ m ih =>
    intro t ht x
    rw [AbstractFK.Dynamics.back_step, step_inl_interior (t := t) hD hK (by omega) _ x]
    simp only [ih (t + 1) (by omega)]
    rw [sum_state D (fun S => Kker D ss (gridAt (glGrid g) (t + 1)) x.val S *
      iterBack D ss g (QopT D ss g f') (glT g - 1) m S)
      (fun S hS => by simp only [hK.support (gridAt (glGrid g) (t + 1)) x S hS, zero_mul])]
    have h2 : glT g - 1 - m = t + 1 := by omega
    show _ = Qop D ss g (glT g - 1 - m) (iterBack D ss g (QopT D ss g f') (glT g - 1) m) x.val
    rw [h2]
    rfl

/-- `AbstractFK.Flow.back` of the concrete flow equals `Hback` of `Statement.lean`. -/
theorem back_inl_hback {n p : ℕ} {D : Data n p} (hD : ValidData D) {ss : SamplerSettings p}
    {g : GridL} (hK : KernelInvHyp D ss g) (G : State D ⊕ Record ss g → ℝ)
    (f' : Record ss g → ℝ) (hG : ∀ ρ, G (Sum.inr ρ) = f' ρ) (t : ℕ) (ht : t < glT g)
    (x : State D) :
    (concreteDynamics D hD ss g hK).flow.back t (glT g - t) G (Sum.inl x) =
      Hback D ss g f' t x.val := by
  have e1 : glT g - t = glT g - t - 1 + 1 := by omega
  have e2 : glT g - 1 - t = glT g - t - 1 := by omega
  rw [e1, back_inl_terminal hD hK G f' hG (glT g - t - 1) t (by omega) x, Hback, e2]

/-- `ζ_t` of the abstract flow is `zetaT` of `Statement.lean` (via `GammaOp`/`GammaOpT`). -/
theorem zeta_fk {n p : ℕ} {D : Data n p} (hD : ValidData D) {ss : SamplerSettings p} {g : GridL}
    (hK : KernelInvHyp D ss g) (t : ℕ) (ht : t ≤ glT g) :
    (concreteModel D hD ss).zeta ((concreteGrid g).temp t) = zetaT D ss g t := by
  have h5 := (concreteDynamics D hD ss g hK).lem5 t ht (fun _ => 1)
  rw [AbstractFK.Law.mean_const, mul_one] at h5
  have hb := (concreteDynamics D hD ss g hK).flow.gamma_back 0 t (fun _ => 1)
  rw [Nat.zero_add] at hb
  rw [← h5, ← hb]
  show ((concreteModel D hD ss).start.map Sum.inl).mean
    ((concreteDynamics D hD ss g hK).flow.back 0 t (fun _ => 1)) = zetaT D ss g t
  rw [AbstractFK.Law.mean_map]
  by_cases hlt : t < glT g
  · rw [zetaT, ite_eq_left hlt, GammaOp]
    show ∑ x : State D, pi0 D ss x.val *
      (concreteDynamics D hD ss g hK).flow.back 0 t (fun _ => 1) (Sum.inl x) = _
    rw [← sum_state D (fun S => pi0 D ss S * iterBack D ss g (fun _ => 1) t t S)
      (fun S hS => by simp only [Positive.pi0_eq_zero_of_not_mem D ss hS, zero_mul])]
    exact Finset.sum_congr rfl fun x _ => congrArg (pi0 D ss x.val * ·)
      (back_inl_interior hD hK (fun _ => 1) (fun _ => 1) (fun _ => rfl) hlt t 0 (Nat.zero_add t) x)
  · have hT : t = glT g := le_antisymm ht (not_lt.mp hlt)
    subst hT
    rw [zetaT, ite_eq_right hlt, GammaOpT]
    show ∑ x : State D, pi0 D ss x.val *
      (concreteDynamics D hD ss g hK).flow.back 0 (glT g) (fun _ => 1) (Sum.inl x) = _
    rw [← sum_state D (fun S => pi0 D ss S * Hback D ss g (fun _ => 1) 0 S)
      (fun S hS => by simp only [Positive.pi0_eq_zero_of_not_mem D ss hS, zero_mul])]
    exact Finset.sum_congr rfl fun x _ => congrArg (pi0 D ss x.val * ·)
      (back_inl_hback hD hK (fun _ => 1) (fun _ => 1) (fun _ => rfl) 0 (Positive.one_le_glT g) x)

theorem fkTestG_inr {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL)
    (k : Fin (p + 1)) (ρ : Record ss g) :
    fkTestG (E := State D) (hRec D ss (glL g)) (pipPost D) k (Sum.inr ρ) =
      fVec D ss (glL g) k ρ := by
  refine Fin.cases ?_ (fun j => ?_) k
  · simp [fkTestG, fVec, AbstractCLT.terminalTest]
  · simp [fkTestG, fVec, AbstractCLT.terminalTest, AbstractFK.terminalTest]

/-- The covariance of a law mapped into the left summand, as `covFin` on all models. -/
theorem cov_map_inl {n p : ℕ} (D : Data n p) {R : Type} [Fintype R]
    (ν : AbstractFK.Law (State D)) (w : Finset (Fin p) → ℝ)
    (hw : ∀ a : State D, ν.mass a = w a.val) (hw0 : ∀ S, S ∉ Omega D → w S = 0)
    (hw1 : ∑ S, w S = 1) (Φ Ψ : State D ⊕ R → ℝ) (φ ψ : Finset (Fin p) → ℝ)
    (hΦ : ∀ a : State D, Φ (Sum.inl a) = φ a.val) (hΨ : ∀ a : State D, Ψ (Sum.inl a) = ψ a.val) :
    (ν.map Sum.inl).mean (fun x => (Φ x - (ν.map Sum.inl).mean Φ) * (Ψ x - (ν.map Sum.inl).mean Ψ)) =
      covFin w φ ψ := by
  have hm : ∀ (Φ' : State D ⊕ R → ℝ) (φ' : Finset (Fin p) → ℝ),
      (∀ a : State D, Φ' (Sum.inl a) = φ' a.val) → (ν.map Sum.inl).mean Φ' = ∑ S, w S * φ' S := by
    intro Φ' φ' hΦ'
    rw [AbstractFK.Law.mean_map]
    show ∑ a, ν.mass a * Φ' (Sum.inl a) = _
    rw [← sum_state D (fun S => w S * φ' S) (fun S hS => by simp only [hw0 S hS, zero_mul])]
    exact Finset.sum_congr rfl fun a _ => by rw [hw a, hΦ' a]
  rw [hm Φ φ hΦ, hm Ψ ψ hΨ, covFin_eq_sum_centered w φ ψ hw1, AbstractFK.Law.mean_map]
  show ∑ a, ν.mass a * ((Φ (Sum.inl a) - ∑ y, w y * φ y) * (Ψ (Sum.inl a) - ∑ y, w y * ψ y)) = _
  rw [← sum_state D (fun S => w S * ((φ S - ∑ y, w y * φ y) * (ψ S - ∑ y, w y * ψ y)))
    (fun S hS => by simp only [hw0 S hS, zero_mul])]
  exact Finset.sum_congr rfl fun a _ => by rw [hw a, hΦ a, hΨ a]

/-- The covariance of a law mapped into the right summand, as `covFin`. -/
theorem cov_map_inr {E R : Type} [Fintype E] [Fintype R] (ν : AbstractFK.Law R) (w : R → ℝ)
    (hw : ∀ ρ, ν.mass ρ = w ρ) (hw1 : ∑ ρ, w ρ = 1) (Φ Ψ : E ⊕ R → ℝ) (φ ψ : R → ℝ)
    (hΦ : ∀ ρ, Φ (Sum.inr ρ) = φ ρ) (hΨ : ∀ ρ, Ψ (Sum.inr ρ) = ψ ρ) :
    (ν.map Sum.inr).mean (fun x => (Φ x - (ν.map Sum.inr).mean Φ) * (Ψ x - (ν.map Sum.inr).mean Ψ)) =
      covFin w φ ψ := by
  have hm : ∀ (Φ' : E ⊕ R → ℝ) (φ' : R → ℝ), (∀ ρ, Φ' (Sum.inr ρ) = φ' ρ) →
      (ν.map Sum.inr).mean Φ' = ∑ ρ, w ρ * φ' ρ := by
    intro Φ' φ' hΦ'
    rw [AbstractFK.Law.mean_map]
    show ∑ ρ, ν.mass ρ * Φ' (Sum.inr ρ) = _
    exact Finset.sum_congr rfl fun ρ _ => by rw [hw ρ, hΦ' ρ]
  rw [hm Φ φ hΦ, hm Ψ ψ hΨ, covFin_eq_sum_centered w φ ψ hw1, AbstractFK.Law.mean_map]
  show ∑ ρ, ν.mass ρ * ((Φ (Sum.inr ρ) - ∑ y, w y * φ y) * (Ψ (Sum.inr ρ) - ∑ y, w y * ψ y)) = _
  exact Finset.sum_congr rfl fun ρ _ => by rw [hw ρ, hΦ ρ, hΨ ρ]

theorem stage_fk_interior {n p : ℕ} {D : Data n p} (hD : ValidData D) {ss : SamplerSettings p}
    {g : GridL} (hK : KernelInvHyp D ss g) (t : ℕ) (ht : t < glT g) (i j : Fin (p + 1)) :
    ∑ x, ((concreteDynamics D hD ss g hK).lawAt t).mass x *
      (AbstractCLT.centered ((concreteDynamics D hD ss g hK).lawAt t).mass
          (fkH (concreteDynamics D hD ss g hK) (fkTestG (hRec D ss (glL g)) (pipPost D)) t) x i *
        AbstractCLT.centered ((concreteDynamics D hD ss g hK).lawAt t).mass
          (fkH (concreteDynamics D hD ss g hK) (fkTestG (hRec D ss (glL g)) (pipPost D)) t) x j) =
    covFin (muT D ss g t) (Hback D ss g (fVec D ss (glL g) i) t)
      (Hback D ss g (fVec D ss (glL g) j) t) := by
  have hlaw : (concreteDynamics D hD ss g hK).lawAt t =
      ((concreteModel D hD ss).q ((concreteGrid g).temp t)).map Sum.inl := by
    rw [AbstractFK.Dynamics.lawAt, ite_eq_left ht]
  have key := cov_map_inl D ((concreteModel D hD ss).q ((concreteGrid g).temp t)) (muT D ss g t)
    (fun a => by rw [concrete_q, concrete_temp, muT])
    (fun S hS => Positive.muT_eq_zero_of_not_mem D ss g t hS) (muT_sum_univ hD ss g t)
    (fkH (concreteDynamics D hD ss g hK) (fkTestG (hRec D ss (glL g)) (pipPost D)) t i)
    (fkH (concreteDynamics D hD ss g hK) (fkTestG (hRec D ss (glL g)) (pipPost D)) t j)
    (Hback D ss g (fVec D ss (glL g) i) t) (Hback D ss g (fVec D ss (glL g) j) t)
    (fun a => back_inl_hback hD hK _ _ (fkTestG_inr D ss g i) t ht a)
    (fun a => back_inl_hback hD hK _ _ (fkTestG_inr D ss g j) t ht a)
  rw [← hlaw] at key
  exact key

theorem stage_fk_last {n p : ℕ} {D : Data n p} (hD : ValidData D) {ss : SamplerSettings p}
    {g : GridL} (hK : KernelInvHyp D ss g) (i j : Fin (p + 1)) :
    ∑ x, ((concreteDynamics D hD ss g hK).lawAt (glT g)).mass x *
      (AbstractCLT.centered ((concreteDynamics D hD ss g hK).lawAt (glT g)).mass
          (fkH (concreteDynamics D hD ss g hK) (fkTestG (hRec D ss (glL g)) (pipPost D)) (glT g)) x i *
        AbstractCLT.centered ((concreteDynamics D hD ss g hK).lawAt (glT g)).mass
          (fkH (concreteDynamics D hD ss g hK) (fkTestG (hRec D ss (glL g)) (pipPost D)) (glT g)) x j) =
    covFin (piBar D ss g) (fVec D ss (glL g) i) (fVec D ss (glL g) j) := by
  have hlaw : (concreteDynamics D hD ss g hK).lawAt (glT g) =
      (concreteDynamics D hD ss g hK).μT.map Sum.inr := by
    rw [AbstractFK.Dynamics.lawAt, ite_eq_right (lt_irrefl _)]
  have hH : ∀ k : Fin (p + 1), ∀ ρ : Record ss g,
      fkH (concreteDynamics D hD ss g hK) (fkTestG (hRec D ss (glL g)) (pipPost D)) (glT g) k
        (Sum.inr ρ) = fVec D ss (glL g) k ρ := fun k ρ =>
    (congrArg (fun m => (concreteDynamics D hD ss g hK).flow.back (glT g) m
      (fkTestG (E := State D) (hRec D ss (glL g)) (pipPost D) k) (Sum.inr ρ))
      (Nat.sub_self (glT g))).trans (fkTestG_inr D ss g k ρ)
  have key := cov_map_inr (concreteDynamics D hD ss g hK).μT (piBar D ss g)
    (concrete_terminal_mass hD hK) (piBar_sum_one hD hK)
    (fkH (concreteDynamics D hD ss g hK) (fkTestG (hRec D ss (glL g)) (pipPost D)) (glT g) i)
    (fkH (concreteDynamics D hD ss g hK) (fkTestG (hRec D ss (glL g)) (pipPost D)) (glT g) j)
    (fVec D ss (glL g) i) (fVec D ss (glL g) j) (hH i) (hH j)
  rw [← hlaw] at key
  exact key

/-- **The CLT covariance of the abstract flow is `sigmaMat`.** -/
theorem fk_sigma_eq_sigmaMat {n p : ℕ} {D : Data n p} (hD : ValidData D) {ss : SamplerSettings p}
    {g : GridL} (hK : KernelInvHyp D ss g) :
    AbstractCLT.sigma (T := glT g) (E := fun _ => State D ⊕ Record ss g)
      (1 / (concreteModel D hD ss).c)
      (fun t => (concreteModel D hD ss).zeta ((concreteGrid g).temp t.val))
      (fun t => ((concreteDynamics D hD ss g hK).lawAt t.val).mass)
      (fun t => fkH (concreteDynamics D hD ss g hK) (fkTestG (hRec D ss (glL g)) (pipPost D)) t.val) =
    sigmaMat D ss g := by
  ext i j
  rw [AbstractCLT.sigma_apply, Fin.sum_univ_castSucc]
  unfold sigmaMat
  simp only [Matrix.of_apply]
  refine congrArg₂ (fun a b => a ^ 2 * b) (one_div_c hD ss) (congrArg₂ (· + ·) ?_ ?_)
  · rw [← Fin.sum_univ_eq_sum_range]
    refine Finset.sum_congr rfl fun t _ => ?_
    exact congrArg₂ (fun a b => a ^ 2 * b) (zeta_fk hD hK (Fin.castSucc t).val (Nat.le_of_lt t.isLt))
      (stage_fk_interior hD hK (Fin.castSucc t).val t.isLt i j)
  · exact congrArg₂ (fun a b => a ^ 2 * b) (zeta_fk hD hK (glT g) le_rfl) (stage_fk_last hD hK i j)

/-- `Σ` is positive semidefinite (it is the abstract martingale covariance). -/
theorem sigmaMat_posSemidef_of_kernel {n p : ℕ} {D : Data n p} (hD : ValidData D)
    {ss : SamplerSettings p} {g : GridL} (hK : KernelInvHyp D ss g) :
    (sigmaMat D ss g).PosSemidef := by
  rw [← fk_sigma_eq_sigmaMat hD hK]
  exact AbstractCLT.sigma_posSemidef fun t x => ((concreteDynamics D hD ss g hK).lawAt t.val).nonneg x

/-! ## 7. Part 5(d) -/

theorem calN_calOf (g : GridL) (k : ℕ) : (calN (calOf g k) : ℝ) = (k : ℝ) + 1 :=
  Nat.cast_succ k

/-- On agreement of the run with the stream outputs, the normalised particle vector is `Vtil`. -/
theorem fk_vtil_eq {n p : ℕ} {D : Data n p} (hD : ValidData D) {ss : SamplerSettings p}
    {g : GridL} (hK : KernelInvHyp D ss g) {Ω' : Type*} [MeasurableSpace Ω'] {P : Measure Ω'}
    (I : ∀ k, (concreteDynamics D hD ss g hK).flow.Run (k + 1) (glT g) Ω' P) (k : ℕ) (ω : Ω')
    {R : ℕ} (u : Fin R → ℕ → ℝ) (r : Fin R)
    (hw : (concreteDynamics D hD ss g hK).W ((I k).particles ω) = Wr D ss (calOf g k) u r)
    (he : ∀ j, AbstractFK.empirical ((I k).particles ω (glT g))
      (AbstractFK.terminalTest (E := State D) (hRec D ss (glL g) j)) = pipHatR D ss (calOf g k) u r j) :
    AbstractCLT.rescalePips (concreteModel D hD ss).c
      ((1 / (concreteModel D hD ss).c) • fkVec (concreteDynamics D hD ss g hK) I
        (hRec D ss (glL g)) (pipPost D) k ω,
        1 / (concreteDynamics D hD ss g hK).flow.z ((I k).particles ω) (glT g)) =
      Vtil D ss (calOf g k) u r := by
  have hc : 0 < (concreteModel D hD ss).c := (concreteModel D hD ss).c_mem.1
  have hz : 0 < (concreteDynamics D hD ss g hK).flow.z ((I k).particles ω) (glT g) :=
    ((concreteDynamics D hD ss g hK).flow.z_mem (I k).positiveN _ _).1
  rw [fkVec, AbstractCLT.rescale_particleVector k hc hz]
  unfold Vtil
  congr 1
  funext i
  refine Fin.cases ?_ (fun j => ?_) i
  · simp only [Fin.cases_zero, Matrix.cons_val_zero]
    rw [calN_calOf, ← hw, AbstractFK.Dynamics.W_eq_div]
  · simp only [Fin.cases_succ, Matrix.cons_val_succ]
    rw [calN_calOf, ← he j, fkEst, sum_slotWeight_mul]

/-- **Part 5(d), island CLT** (`Proof.lean` l.137–139): runs of the concrete Feynman–Kac dynamics with
`N = k + 1` particles, agreeing almost surely with the stream outputs `W_r` and `PIP̂_{r,j}` of island
`r`, give `Ṽ_r ⇒ 𝒩_{p+1}(0, Σ)`. -/
theorem island_clt_of_runs {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (g : GridL) (hK : KernelInvHyp D ss g) {R : ℕ} {Ω' : Type*} [MeasurableSpace Ω']
    (P : Measure Ω') (hP : IsProbabilityMeasure P) (U : ℕ → Ω' → Fin R → ℕ → ℝ) (r : Fin R)
    (I : ∀ k, (concreteDynamics D hD ss g hK).flow.Run (k + 1) (glT g) Ω' P)
    (hW : ∀ k, ∀ᵐ ω ∂P, (concreteDynamics D hD ss g hK).W ((I k).particles ω) =
      Wr D ss (calOf g k) (U k ω) r)
    (hE : ∀ k j, ∀ᵐ ω ∂P, AbstractFK.empirical ((I k).particles ω (glT g))
      (AbstractFK.terminalTest (E := State D) (hRec D ss (glL g) j)) =
        pipHatR D ss (calOf g k) (U k ω) r j) :
    ∀ F : EuclideanSpace ℝ (Fin (p + 1)) →ᵇ ℝ,
      Tendsto (fun k => ∫ ω, F (Vtil D ss (calOf g k) (U k ω) r) ∂P) atTop
        (𝓝 (∫ y, F y ∂(SmcBvs.normalLaw (p + 1) (sigmaMat D ss g)))) := by
  haveI := hP
  have hd := fk_vector_clt (concreteDynamics D hD ss g hK) I (hRec D ss (glL g)) (pipPost D)
    hK.recording_bounds (fun j => Positive.pipPost_mem_Icc D hD j) (concrete_target hD hK)
  rw [fk_sigma_eq_sigmaMat hD hK] at hd
  intro F
  rw [normalLaw_eq_abstract_normalLaw]
  have hconv := (tendstoInDistribution_iff_forall_integral_rclike_tendsto ℝ hd.forall_aemeasurable
    hd.aemeasurable_limit).mp hd F
  refine hconv.congr (fun k => integral_congr_ae ?_)
  filter_upwards [hW k, ae_all_iff.mpr (hE k)] with ω hw he
  exact congrArg F (fk_vtil_eq hD hK I k ω (U k ω) r hw he)

/-- **Part 5(d)** (`Proof.lean` l.136–142): `Σ ⪰ 0`, the island CLT for every island, and the pooled CLT
`Ṽ ⇒ 𝒩_{p+1}(0, Σ/R)` for independent island streams. -/
theorem part5d_of_runs {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (g : GridL) (hK : KernelInvHyp D ss g) {R : ℕ} (hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω']
    (P : Measure Ω') (hP : IsProbabilityMeasure P) (U : ℕ → Ω' → Fin R → ℕ → ℝ)
    (hU : ∀ k r, IsIIDUniformStream P fun ω => U k ω r)
    (I : Fin R → ∀ k, (concreteDynamics D hD ss g hK).flow.Run (k + 1) (glT g) Ω' P)
    (hW : ∀ r k, ∀ᵐ ω ∂P, (concreteDynamics D hD ss g hK).W ((I r k).particles ω) =
      Wr D ss (calOf g k) (U k ω) r)
    (hE : ∀ r k j, ∀ᵐ ω ∂P, AbstractFK.empirical ((I r k).particles ω (glT g))
      (AbstractFK.terminalTest (E := State D) (hRec D ss (glL g) j)) =
        pipHatR D ss (calOf g k) (U k ω) r j)
    (hmV : ∀ k (r : Fin R), Measurable (fun s : ℕ → ℝ => Vtil D ss (calOf g k) (fun _ => s) r)) :
    (sigmaMat D ss g).PosSemidef ∧
    (∀ r (F : EuclideanSpace ℝ (Fin (p + 1)) →ᵇ ℝ),
      Tendsto (fun k => ∫ ω, F (Vtil D ss (calOf g k) (U k ω) r) ∂P) atTop
        (𝓝 (∫ y, F y ∂(normalLaw (p + 1) (sigmaMat D ss g))))) ∧
    ((∀ k, iIndepFun (fun r ω => U k ω r) P) → ∀ F : EuclideanSpace ℝ (Fin (p + 1)) →ᵇ ℝ,
      Tendsto (fun k => ∫ ω, F (VtilPool D ss (calOf g k) (U k ω)) ∂P) atTop
        (𝓝 (∫ y, F y ∂(normalLaw (p + 1) ((1 / (R : ℝ)) • sigmaMat D ss g))))) := by
  haveI := hP
  have hpsd := sigmaMat_posSemidef_of_kernel hD hK
  have hisl : ∀ r (F : EuclideanSpace ℝ (Fin (p + 1)) →ᵇ ℝ),
      Tendsto (fun k => ∫ ω, F (Vtil D ss (calOf g k) (U k ω) r) ∂P) atTop
        (𝓝 (∫ y, F y ∂(normalLaw (p + 1) (sigmaMat D ss g)))) := fun r =>
    island_clt_of_runs D hD ss g hK P hP U r (I r) (hW r) (hE r)
  refine ⟨hpsd, hisl, fun hi => ?_⟩
  exact pooled_clt_from_island_clt_of_indep_streams D ss g hR hpsd U
    (fun k r => measurable_pi_iff.mpr (hU k r).1) hmV hi hisl

/-! ### Conditional-law clauses of `thm_smc_random_calib_asymp` (`Proof.lean` l.249–251, 259–261) -/

theorem measurable_streams {R : ℕ} {Ω' : Type*} [MeasurableSpace Ω'] {P : Measure Ω'}
    {U : Ω' → Fin R → ℕ → ℝ} (hU : ∀ r, IsIIDUniformStream P fun ω => U ω r) : Measurable U :=
  measurable_pi_iff.mpr fun r => measurable_pi_iff.mpr fun i => (hU r).1 i

theorem condLawIsland_eq_map {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p) {Ω' : Type*}
    [MeasurableSpace Ω'] (P : Measure Ω') (U : Ω' → Fin R → ℕ → ℝ) (r : Fin R) (c : Calib)
    (hU : Measurable U) (hV : Measurable fun u : Fin R → ℕ → ℝ => Vtil D ss c u r) :
    condLawIsland D ss (P.map U) r c = P.map (fun ω => Vtil D ss c (U ω) r) :=
  Measure.map_map hV hU

theorem condLawPool_eq_map {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p) {Ω' : Type*}
    [MeasurableSpace Ω'] (P : Measure Ω') (U : Ω' → Fin R → ℕ → ℝ) (c : Calib)
    (hU : Measurable U) (hV : Measurable fun u : Fin R → ℕ → ℝ => VtilPool D ss c u) :
    condLawPool D ss (P.map U) c = P.map (fun ω => VtilPool D ss c (U ω)) :=
  Measure.map_map hV hU

/-- The law `Q_N^g` of the island vector converges at a fixed grid as soon as the island vector does. -/
theorem condLawIsland_clt {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL)
    {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (U : ℕ → Ω' → Fin R → ℕ → ℝ) (r : Fin R)
    (Γ : Matrix (Fin (p + 1)) (Fin (p + 1)) ℝ) (hU : ∀ k, Measurable (U k))
    (hV : ∀ k, Measurable fun u : Fin R → ℕ → ℝ => Vtil D ss (calOf g k) u r)
    (h : ∀ F : EuclideanSpace ℝ (Fin (p + 1)) →ᵇ ℝ,
      Tendsto (fun k => ∫ ω, F (Vtil D ss (calOf g k) (U k ω) r) ∂P) atTop
        (𝓝 (∫ y, F y ∂(normalLaw (p + 1) Γ)))) :
    ∀ F : EuclideanSpace ℝ (Fin (p + 1)) →ᵇ ℝ,
      Tendsto (fun k => ∫ y, F y ∂(condLawIsland D ss (P.map (U k)) r (calOf g k))) atTop
        (𝓝 (∫ y, F y ∂(normalLaw (p + 1) Γ))) := by
  intro F
  refine (h F).congr (fun k => ?_)
  rw [condLawIsland_eq_map D ss P (U k) r _ (hU k) (hV k)]
  exact (integral_map ((hV k).comp (hU k)).aemeasurable F.continuous.aestronglyMeasurable).symm

/-- The law of the pooled vector converges at a fixed grid as soon as the pooled vector does. -/
theorem condLawPool_clt {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL)
    {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω') (U : ℕ → Ω' → Fin R → ℕ → ℝ)
    (Γ : Matrix (Fin (p + 1)) (Fin (p + 1)) ℝ) (hU : ∀ k, Measurable (U k))
    (hV : ∀ k, Measurable fun u : Fin R → ℕ → ℝ => VtilPool D ss (calOf g k) u)
    (h : ∀ F : EuclideanSpace ℝ (Fin (p + 1)) →ᵇ ℝ,
      Tendsto (fun k => ∫ ω, F (VtilPool D ss (calOf g k) (U k ω)) ∂P) atTop
        (𝓝 (∫ y, F y ∂(normalLaw (p + 1) Γ)))) :
    ∀ F : EuclideanSpace ℝ (Fin (p + 1)) →ᵇ ℝ,
      Tendsto (fun k => ∫ y, F y ∂(condLawPool D ss (P.map (U k)) (calOf g k))) atTop
        (𝓝 (∫ y, F y ∂(normalLaw (p + 1) Γ))) := by
  intro F
  refine (h F).congr (fun k => ?_)
  rw [condLawPool_eq_map D ss P (U k) _ (hU k) (hV k)]
  exact (integral_map ((hV k).comp (hU k)).aemeasurable F.continuous.aestronglyMeasurable).symm

/-- **Random calibration, Part 5(d), CLT clauses** (`Proof.lean` l.249–251 and 259–261): at every
grid-and-burn-in `g`, runs agreeing with the island outputs give convergence of `Q_N^g` of every island,
and, for independent islands, of the pooled law. -/
theorem random_calib_part5d_clt {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    {R : ℕ} (hR : 1 ≤ R) {Ω' : Type*} [MeasurableSpace Ω'] (P : Measure Ω')
    (hP : IsProbabilityMeasure P) (U : ℕ → Ω' → Fin R → ℕ → ℝ)
    (hU : ∀ k r, IsIIDUniformStream P fun ω => U k ω r)
    (hK : ∀ g : GridL, KernelInvHyp D ss g)
    (I : ∀ g : GridL, Fin R → ∀ k,
      (concreteDynamics D hD ss g (hK g)).flow.Run (k + 1) (glT g) Ω' P)
    (hW : ∀ g r k, ∀ᵐ ω ∂P, (concreteDynamics D hD ss g (hK g)).W ((I g r k).particles ω) =
      Wr D ss (calOf g k) (U k ω) r)
    (hE : ∀ g r k j, ∀ᵐ ω ∂P, AbstractFK.empirical ((I g r k).particles ω (glT g))
      (AbstractFK.terminalTest (E := State D) (hRec D ss (glL g) j)) =
        pipHatR D ss (calOf g k) (U k ω) r j)
    (hmV : ∀ g k (r : Fin R), Measurable (fun s : ℕ → ℝ => Vtil D ss (calOf g k) (fun _ => s) r))
    (hmVu : ∀ g k (r : Fin R), Measurable fun u : Fin R → ℕ → ℝ => Vtil D ss (calOf g k) u r)
    (hmP : ∀ g k, Measurable fun u : Fin R → ℕ → ℝ => VtilPool D ss (calOf g k) u) :
    (∀ r : Fin R, ∀ (g : GridL) (F : EuclideanSpace ℝ (Fin (p + 1)) →ᵇ ℝ),
      Tendsto (fun k => ∫ y, F y ∂(condLawIsland D ss (P.map (U k)) r (calOf g k))) atTop
        (𝓝 (∫ y, F y ∂(normalLaw (p + 1) (sigmaMat D ss g))))) ∧
    ((∀ k, iIndepFun (fun r ω => U k ω r) P) →
      ∀ (g : GridL) (F : EuclideanSpace ℝ (Fin (p + 1)) →ᵇ ℝ),
        Tendsto (fun k => ∫ y, F y ∂(condLawPool D ss (P.map (U k)) (calOf g k))) atTop
          (𝓝 (∫ y, F y ∂(normalLaw (p + 1) ((1 / (R : ℝ)) • sigmaMat D ss g))))) := by
  have hUm : ∀ k, Measurable (U k) := fun k => measurable_streams (hU k)
  have h5 := fun g => part5d_of_runs D hD ss g (hK g) hR P hP U hU (I g) (hW g) (hE g) (hmV g)
  refine ⟨fun r g => condLawIsland_clt D ss g P U r _ hUm (fun k => hmVu g k r) ((h5 g).2.1 r),
    fun hi g => condLawPool_clt D ss g P U _ hUm (hmP g) ((h5 g).2.2 hi)⟩

end SmcBvs.Thm4.Part5Bridge
