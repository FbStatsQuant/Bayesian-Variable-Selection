import SmcBvs.Thm4.Statement
import SmcBvs.Thm4.AbstractCltCore

/-! # Gaussian, covariance, and independent-island bridges for Theorem 4(d) -/

noncomputable section

open MeasureTheory ProbabilityTheory Filter Finset
open scoped Topology BoundedContinuousFunction BigOperators RealInnerProductSpace MatrixOrder

namespace SmcBvs.Thm4.NormalBridge

theorem normalLaw_eq_abstract_normalLaw {d : ℕ} (Γ : Matrix (Fin d) (Fin d) ℝ) :
    SmcBvs.normalLaw d Γ = AbstractCLT.normalLaw d Γ := rfl

theorem normalLaw_eq_multivariateGaussian {d : ℕ} {Γ : Matrix (Fin d) (Fin d) ℝ}
    (_hΓ : Γ.PosSemidef) :
    SmcBvs.normalLaw d Γ = multivariateGaussian 0 Γ :=
  (normalLaw_eq_abstract_normalLaw Γ).trans (AbstractCLT.normalLaw_eq Γ)

instance isProbabilityMeasure_normalLaw {d : ℕ} (Γ : Matrix (Fin d) (Fin d) ℝ) :
    IsProbabilityMeasure (SmcBvs.normalLaw d Γ) := by
  rw [normalLaw_eq_abstract_normalLaw]
  infer_instance

theorem charFun_normalLaw {d : ℕ} {Γ : Matrix (Fin d) (Fin d) ℝ} (hΓ : Γ.PosSemidef)
    (a : EuclideanSpace ℝ (Fin d)) :
    charFun (SmcBvs.normalLaw d Γ) a = AbstractCLT.gaussianCF Γ a :=
  AbstractCLT.normalLaw_charFun hΓ a

theorem tendsto_integral_bcf_of_tendstoInDistribution {d : ℕ} {Γ : Matrix (Fin d) (Fin d) ℝ}
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {X : ℕ → Ω → EuclideanSpace ℝ (Fin d)}
    (h : TendstoInDistribution X atTop id (fun _ => P) (SmcBvs.normalLaw d Γ)) :
    ∀ F : EuclideanSpace ℝ (Fin d) →ᵇ ℝ, Tendsto (fun k => ∫ ω, F (X k ω) ∂P) atTop
      (𝓝 (∫ y, F y ∂(SmcBvs.normalLaw d Γ))) :=
  (tendstoInDistribution_iff_forall_integral_rclike_tendsto ℝ h.forall_aemeasurable
    h.aemeasurable_limit).mp h

/-- Test the pushforward laws directly, including when the source law varies with the index. -/
theorem tendsto_integral_bcf_of_tendsto_laws {d : ℕ} {Γ : Matrix (Fin d) (Fin d) ℝ}
    {μ : ℕ → Measure (EuclideanSpace ℝ (Fin d))} (hμ : ∀ k, IsProbabilityMeasure (μ k))
    (h : Tendsto (fun k => (⟨μ k, hμ k⟩ : ProbabilityMeasure (EuclideanSpace ℝ (Fin d)))) atTop
      (𝓝 (⟨SmcBvs.normalLaw d Γ, inferInstance⟩ : ProbabilityMeasure (EuclideanSpace ℝ (Fin d))))) :
    ∀ F : EuclideanSpace ℝ (Fin d) →ᵇ ℝ, Tendsto (fun k => ∫ y, F y ∂(μ k)) atTop
      (𝓝 (∫ y, F y ∂(SmcBvs.normalLaw d Γ))) :=
  ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.mp h

/-- Apply the random-vector CLT to a named sequence of pushforwards, such as a conditional law. -/
theorem tendsto_integral_bcf_of_map_eq {d : ℕ} {Γ : Matrix (Fin d) (Fin d) ℝ}
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {X : ℕ → Ω → EuclideanSpace ℝ (Fin d)} {μ : ℕ → Measure (EuclideanSpace ℝ (Fin d))}
    (h : TendstoInDistribution X atTop id (fun _ => P) (SmcBvs.normalLaw d Γ))
    (hμ : ∀ k, μ k = P.map (X k)) :
    ∀ F : EuclideanSpace ℝ (Fin d) →ᵇ ℝ, Tendsto (fun k => ∫ y, F y ∂(μ k)) atTop
      (𝓝 (∫ y, F y ∂(SmcBvs.normalLaw d Γ))) := by
  intro F
  simpa only [hμ, integral_map (h.forall_aemeasurable _) F.continuous.aestronglyMeasurable]
    using tendsto_integral_bcf_of_tendstoInDistribution h F

theorem lemGauss_optionA {d : ℕ} {Γ : Matrix (Fin d) (Fin d) ℝ} (hΓ : Γ.PosSemidef)
    {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {X : ℕ → Ω → EuclideanSpace ℝ (Fin d)} (hm : ∀ k, AEMeasurable (X k) P)
    (h : ∀ a, Tendsto (fun k => ∫ ω, Complex.exp ((inner ℝ a (X k ω) : ℂ) * Complex.I) ∂P)
      atTop (𝓝 (AbstractCLT.gaussianCF Γ a))) :
    ∀ F : EuclideanSpace ℝ (Fin d) →ᵇ ℝ, Tendsto (fun k => ∫ ω, F (X k ω) ∂P) atTop
      (𝓝 (∫ y, F y ∂(SmcBvs.normalLaw d Γ))) := by
  apply tendsto_integral_bcf_of_tendstoInDistribution
  apply AbstractCLT.gaussian_limit (P := fun _ => P) hΓ hm
  intro a
  simpa only [AbstractCLT.charFun_map_integral (hm _)] using h a

theorem covFin_eq_sum_centered {α : Type} [Fintype α] (μ f h : α → ℝ)
    (hμ : ∑ a, μ a = 1) : covFin μ f h =
      ∑ a, μ a * ((f a - ∑ b, μ b * f b) * (h a - ∑ b, μ b * h b)) := by
  let m := ∑ b, μ b * f b
  let q := ∑ b, μ b * h b
  have expand (a : α) : μ a * ((f a - m) * (h a - q)) =
      μ a * f a * h a - μ a * f a * q - μ a * h a * m + μ a * (m * q) := by ring
  change (∑ a, μ a * f a * h a) - m * q = ∑ a, μ a * ((f a - m) * (h a - q))
  simp only [expand, sum_add_distrib, sum_sub_distrib, ← sum_mul, hμ, one_mul]
  dsimp [m, q]
  ring

/-- Keep the finite carrier and its observables together when switching to terminal records. -/
private structure Stage (p : ℕ) where
  State : Type
  finiteState : Fintype State
  mass : State → ℝ
  observable : Fin (p + 1) → State → ℝ

private def stage {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (g : GridL)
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

private def Stage.covariance {p : ℕ} (s : Stage p) (i j : Fin (p + 1)) : ℝ :=
  letI := s.finiteState
  ∑ x, s.mass x * (AbstractCLT.centered s.mass s.observable x i *
    AbstractCLT.centered s.mass s.observable x j)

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
    apply sum_congr rfl
    intro t _
    simp only [Fin.val_castSucc, stage, ite_eq_left t.isLt]
    exact congrArg (_ * ·) (covFin_eq_sum_centered _ _ _ (hm t.val t.isLt))
  · simp only [stage, Fin.val_last, lt_irrefl, ite_false]
    exact congrArg (_ * ·) (covFin_eq_sum_centered _ _ _ hp)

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

private theorem centered_average {R : ℕ} (hR : 1 ≤ R) (x : Fin R → ℝ) (b s : ℝ) :
    s * ((∑ r, x r) / R - b) = (1 / (R : ℝ)) * ∑ r, s * (x r - b) := by
  have h : (R : ℝ) ≠ 0 := by exact_mod_cast (by omega : R ≠ 0)
  rw [← mul_sum, sum_sub_distrib]
  simp only [sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]
  field_simp

theorem vtilPool_eq_avg {n p R : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib)
    (u : Fin R → ℕ → ℝ) (hR : 1 ≤ R) :
    VtilPool D ss c u = (1 / (R : ℝ)) • ∑ r, Vtil D ss c u r := by
  have hw : Wpool D ss c u = (∑ r, Wr D ss c u r) / R := by
    simp only [Wpool, ZhatPool, Wr, ← sum_div]
    ring
  apply WithLp.ofLp_injective 2
  funext i
  simp only [WithLp.ofLp_smul, WithLp.ofLp_sum, Pi.smul_apply, Finset.sum_apply, smul_eq_mul,
    Vtil, VtilPool, WithLp.ofLp_toLp]
  refine Fin.cases ?_ (fun j => ?_) i
  · simpa only [Matrix.cons_val_zero, hw] using centered_average hR (Wr D ss c u) 1 (√(calN c))
  · simpa only [Matrix.cons_val_succ, pipHatPool] using
      centered_average hR (fun r => pipHatR D ss c u r j) (pipPost D j) (√(calN c))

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
  simpa only [Measure.map_id, charFun_normalLaw hΓ] using hd.tendsto_charFun a

/-- An island reads only its own stream. Composing independent streams with the fixed-calibration
island statistic therefore gives independent error vectors. -/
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
        (𝓝 (∫ y, F y ∂(SmcBvs.normalLaw (p + 1) ((1 / (R : ℝ)) • sigmaMat D ss g)))) := by
  exact pooled_clt_from_island_clt D ss g hR hΓ U
    (fun k r => (hmV k r).comp (hmU k r)) (fun k => (hi k).comp _ (hmV k)) h

end SmcBvs.Thm4.NormalBridge
