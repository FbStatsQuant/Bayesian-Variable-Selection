import SmcBvs.Posterior.ClosedForm
import SmcBvs.Hellinger.Reduction
import SmcBvs.Dist.LemmaX.CondLaw
import SmcBvs.LinAlg.LambdaMinEig

/-!
# Theorem 3 (`thm:mis`): Lemma `A3:P` (posterior given a model) and the Hellinger bound of eq. `A3:draw`

Source: `Manuscript/jrssb_draft/appendix/A3_thm3.tex`, Lemma `A3:P`, §`A3:sec-i` Steps 1–4;
`appendix/A0c_tools.tex`, Lemma `lem:B-hell`(a).

* **`A3:P` item 3** (inverse-gamma moments): `ig_moment_one`, `ig_moment_two`, `ig_variance`
  (`E v = B/(ν-1)`, `E v² = B²/((ν-1)(ν-2))`, `Var v = B²/((ν-1)²(ν-2))` for `IG(ν, B)`, `ν > 2`),
  from `lem_IGint` and `Real.Gamma_add_one`.
* **Hellinger bound** (Lemma `lem:B-hell`(a), as used in eq. `A3:draw`): `lemma_H` (`d_H² ≤ (v₁/v₂-1)² + E_xΔ²/(4v₂)`), from `hellinger_sq_le` and `min 1 z ≤ z`.
* **`A3:P` items 1–2, Steps 2–4**: the conditional law of `θ_S` given `(v, S)` is
  `N(m_S, n v H_S⁻¹)` (`slabG_mul_likG_eq`); its spread is controlled by the exact trace bound
  `E‖θ - m_S‖² ≤ |S| / λ` whenever the precision `(1/(nv)) H_S ⪰ λ I`
  (`lintegral_quad_gauss_le`, `lintegral_sqnorm_gauss_le`, `theta_lintegral_le`), with
  `λ = (n+1)g/(nv)` when `g ≤ λ_min(G_S)`.  Step 1 is `ex_delta_sq_le` (`E_xΔ² ≤ e_n + κ_n ‖δ‖²`),
  eq. `A3:cond` (in the form `‖δ‖² ≤ 2‖b̄ - β‖² + 2‖b - b̄‖²`) is `delta_sq_le`, and
  `postProb_slice_hellinger_le` is Markov's inequality applied to the bound `A3:hellmean` on
  `E[d_H² | S, Dₙ]`.
* the formula for `b̄_S` in the proof of (i): `betaBar_eq` (`b̄_S = n/(n+1) (Σ̂_S + D̂_S²/((n+1)(n-1)))⁻¹ ĉ_{Sy}`).

All hypotheses are explicit binders; no `variable` blocks.

Deviations (constants only, same roles as in the paper):
* `A3:cond` is used as the inequality `‖b - β‖² ≤ 2‖b̄ - β‖² + 2‖b - b̄‖²` (no Gaussian first-moment identity is
  needed); this doubles both terms of `A3:cond`, which is harmless for Step 3.
* `λ_max(Σ)` of Step 1 enters through a constant `Lc` with `E_x((x-m)ᵀu)² ≤ Lc ‖u‖²` (hypothesis `hL`).
-/

set_option linter.unusedSectionVars false

noncomputable section
open MeasureTheory Matrix Filter Topology
open scoped ENNReal BigOperators

namespace SmcBvs.ThmM

/-! ## 1. Inverse-gamma moments (`A3:P` item 3) -/

lemma measurable_igDens (a b : ℝ) : Measurable (igDens a b) := by
  unfold igDens
  exact Measurable.ite measurableSet_Ioi
    ((measurable_const.mul (measurable_id.pow_const _)).mul
      (Real.measurable_exp.comp (measurable_const.div measurable_id))) measurable_const

lemma igMeasure_Iic {ν B : ℝ} : igMeasure ν B (Set.Iic 0) = 0 := by
  unfold igMeasure
  rw [withDensity_apply _ measurableSet_Iic]
  refine (setLIntegral_congr_fun measurableSet_Iic (g := fun _ => 0) ?_).trans (by simp)
  intro v hv
  have : ¬ (0 < v) := not_lt.mpr hv
  simp [igDens, this]

lemma igMeasure_univ {ν B : ℝ} (hν : 0 < ν) (hB : 0 < B) : igMeasure ν B Set.univ = 1 := by
  have h1 := igMeasure_Ioi hν hB
  apply le_antisymm
  · calc igMeasure ν B Set.univ ≤ igMeasure ν B (Set.Ioi 0 ∪ Set.Iic 0) := by
          refine measure_mono fun x _ => ?_
          by_cases h : (0 : ℝ) < x
          · exact Set.mem_union_left _ h
          · exact Set.mem_union_right _ (not_lt.mp h)
      _ ≤ igMeasure ν B (Set.Ioi 0) + igMeasure ν B (Set.Iic 0) := measure_union_le _ _
      _ = 1 := by rw [h1, igMeasure_Iic, add_zero]
  · rw [← h1]; exact measure_mono (Set.subset_univ _)

lemma igMeasure_isProb {ν B : ℝ} (hν : 0 < ν) (hB : 0 < B) : IsProbabilityMeasure (igMeasure ν B) :=
  ⟨igMeasure_univ hν hB⟩

lemma ig_ae_pos {ν B : ℝ} : ∀ᵐ v ∂(igMeasure ν B), 0 < v := by
  rw [ae_iff]
  have : {v : ℝ | ¬ 0 < v} = Set.Iic 0 := by
    ext v; simp [not_lt]
  rw [this]
  exact igMeasure_Iic

/-- Bochner integrals against `IG(ν, B)` are integrals of `igDens · g` over `(0, ∞)`. -/
lemma ig_integral_eq {ν B : ℝ} (hν : 0 < ν) (hB : 0 < B) (g : ℝ → ℝ) :
    ∫ v, g v ∂(igMeasure ν B) = ∫ v in Set.Ioi (0 : ℝ), igDens ν B v * g v := by
  unfold igMeasure
  rw [integral_withDensity_eq_integral_toReal_smul (measurable_igDens ν B).ennreal_ofReal
    (ae_of_all _ (fun _ => ENNReal.ofReal_lt_top))]
  have e : ∀ v, (ENNReal.ofReal (igDens ν B v)).toReal • g v = igDens ν B v * g v := by
    intro v
    rw [ENNReal.toReal_ofReal (igDens_nonneg hν hB.le v), smul_eq_mul]
  simp_rw [e]
  refine (setIntegral_eq_integral_of_forall_compl_eq_zero fun v hv => ?_).symm
  have hv' : ¬ (0 < v) := hv
  simp [igDens, hv']

lemma Gamma_sub_one {ν : ℝ} (hν : 1 < ν) : Real.Gamma ν = (ν - 1) * Real.Gamma (ν - 1) := by
  have h := Real.Gamma_add_one (show ν - 1 ≠ 0 by linarith)
  rwa [sub_add_cancel] at h

/-- **`A3:P` item 3, first moment**: `E v = B/(ν-1)` for `v ∼ IG(ν, B)`. -/
theorem ig_moment_one {ν B : ℝ} (hν : 2 < ν) (hB : 0 < B) :
    ∫ v, v ∂(igMeasure ν B) = B / (ν - 1) := by
  have hν0 : 0 < ν := by linarith
  rw [show (∫ v, v ∂(igMeasure ν B)) = ∫ v in Set.Ioi (0 : ℝ), igDens ν B v * v from
    ig_integral_eq hν0 hB (fun v => v)]
  have e : ∀ v ∈ Set.Ioi (0 : ℝ), igDens ν B v * v
      = B ^ ν / Real.Gamma ν * (v ^ (-(ν - 1) - 1) * Real.exp (-B / v)) := by
    intro v hv
    have hv0 : (0 : ℝ) < v := hv
    simp only [igDens, hv0, ↓reduceIte]
    rw [show -(ν - 1) - 1 = (-ν - 1) + 1 by ring, Real.rpow_add_one hv0.ne']
    ring
  rw [setIntegral_congr_fun measurableSet_Ioi e, integral_const_mul,
    lem_IGint (show 0 < ν - 1 by linarith) hB, Gamma_sub_one (ν := ν) (by linarith)]
  have hG0 : Real.Gamma (ν - 1) ≠ 0 := (Real.Gamma_pos_of_pos (by linarith)).ne'
  have hBB : B ^ ν * B ^ (-(ν - 1)) = B := by
    rw [← Real.rpow_add hB, show ν + -(ν - 1) = 1 by ring, Real.rpow_one]
  calc B ^ ν / ((ν - 1) * Real.Gamma (ν - 1)) * (Real.Gamma (ν - 1) * B ^ (-(ν - 1)))
      = (B ^ ν * B ^ (-(ν - 1))) / (ν - 1) * (Real.Gamma (ν - 1) / Real.Gamma (ν - 1)) := by
        have hν1 : ν - 1 ≠ 0 := by linarith
        field_simp
    _ = B / (ν - 1) := by rw [hBB, div_self hG0, mul_one]

/-- **`A3:P` item 3, second moment**: `E v² = B²/((ν-1)(ν-2))` for `v ∼ IG(ν, B)`. -/
theorem ig_moment_two {ν B : ℝ} (hν : 2 < ν) (hB : 0 < B) :
    ∫ v, v ^ 2 ∂(igMeasure ν B) = B ^ 2 / ((ν - 1) * (ν - 2)) := by
  have hν0 : 0 < ν := by linarith
  rw [show (∫ v, v ^ 2 ∂(igMeasure ν B)) = ∫ v in Set.Ioi (0 : ℝ), igDens ν B v * v ^ 2 from
    ig_integral_eq hν0 hB (fun v => v ^ 2)]
  have e : ∀ v ∈ Set.Ioi (0 : ℝ), igDens ν B v * v ^ 2
      = B ^ ν / Real.Gamma ν * (v ^ (-(ν - 2) - 1) * Real.exp (-B / v)) := by
    intro v hv
    have hv0 : (0 : ℝ) < v := hv
    simp only [igDens, hv0, ↓reduceIte]
    rw [show -(ν - 2) - 1 = (-ν - 1) + 1 + 1 by ring, Real.rpow_add_one hv0.ne',
      Real.rpow_add_one hv0.ne']
    ring
  rw [setIntegral_congr_fun measurableSet_Ioi e, integral_const_mul,
    lem_IGint (show 0 < ν - 2 by linarith) hB]
  have hΓ : Real.Gamma ν = (ν - 1) * ((ν - 2) * Real.Gamma (ν - 2)) := by
    rw [Gamma_sub_one (ν := ν) (by linarith)]
    have h := Gamma_sub_one (ν := ν - 1) (by linarith)
    rw [show ν - 1 - 1 = ν - 2 by ring] at h
    rw [h]
  rw [hΓ]
  have hG0 : Real.Gamma (ν - 2) ≠ 0 := (Real.Gamma_pos_of_pos (by linarith)).ne'
  have hBB : B ^ ν * B ^ (-(ν - 2)) = B ^ 2 := by
    rw [← Real.rpow_add hB, show ν + -(ν - 2) = ((2 : ℕ) : ℝ) by push_cast; ring, Real.rpow_natCast]
  calc B ^ ν / ((ν - 1) * ((ν - 2) * Real.Gamma (ν - 2))) * (Real.Gamma (ν - 2) * B ^ (-(ν - 2)))
      = (B ^ ν * B ^ (-(ν - 2))) / ((ν - 1) * (ν - 2))
          * (Real.Gamma (ν - 2) / Real.Gamma (ν - 2)) := by
        have hν1 : ν - 1 ≠ 0 := by linarith
        have hν2 : ν - 2 ≠ 0 := by linarith
        field_simp
    _ = B ^ 2 / ((ν - 1) * (ν - 2)) := by rw [hBB, div_self hG0, mul_one]

lemma ig_integrable_id {ν B : ℝ} (hν : 2 < ν) (hB : 0 < B) :
    Integrable (fun v : ℝ => v) (igMeasure ν B) := by
  apply Integrable.of_integral_ne_zero
  rw [ig_moment_one hν hB]
  exact (div_pos hB (by linarith)).ne'

lemma ig_integrable_sq {ν B : ℝ} (hν : 2 < ν) (hB : 0 < B) :
    Integrable (fun v : ℝ => v ^ 2) (igMeasure ν B) := by
  apply Integrable.of_integral_ne_zero
  rw [ig_moment_two hν hB]
  have h1 : 0 < ν - 1 := by linarith
  have h2 : 0 < ν - 2 := by linarith
  exact (div_pos (pow_pos hB 2) (mul_pos h1 h2)).ne'

/-- **`A3:P` item 3, variance**: `Var v = B²/((ν-1)²(ν-2))` for `v ∼ IG(ν, B)`. -/
theorem ig_variance {ν B : ℝ} (hν : 2 < ν) (hB : 0 < B) :
    ∫ v, (v - B / (ν - 1)) ^ 2 ∂(igMeasure ν B) = B ^ 2 / ((ν - 1) ^ 2 * (ν - 2)) := by
  have := igMeasure_isProb (ν := ν) (B := B) (by linarith) hB
  have hi1 := ig_integrable_id hν hB
  have hi2 := ig_integrable_sq hν hB
  set M := B / (ν - 1) with hM
  have e : ∀ v : ℝ, (v - M) ^ 2 = (v ^ 2 + (-(2 * M)) * v) + M ^ 2 := fun v => by ring
  have hc : ∫ _v : ℝ, M ^ 2 ∂(igMeasure ν B) = M ^ 2 := by simp
  calc ∫ v, (v - M) ^ 2 ∂(igMeasure ν B)
      = ∫ v, ((v ^ 2 + (-(2 * M)) * v) + M ^ 2) ∂(igMeasure ν B) :=
        integral_congr_ae (ae_of_all _ e)
    _ = (∫ v, v ^ 2 ∂(igMeasure ν B)) + (-(2 * M)) * (∫ v, v ∂(igMeasure ν B)) + M ^ 2 := by
        have hC : Integrable (fun v : ℝ => -(2 * M) * v) (igMeasure ν B) := hi1.const_mul _
        have hA : Integrable (fun v : ℝ => v ^ 2 + -(2 * M) * v) (igMeasure ν B) := hi2.add hC
        rw [integral_add hA (integrable_const _), integral_add hi2 hC, integral_const_mul, hc]
    _ = B ^ 2 / ((ν - 1) ^ 2 * (ν - 2)) := by
        rw [ig_moment_two hν hB, ig_moment_one hν hB, hM]
        have h1 : ν - 1 ≠ 0 := by linarith
        have h2 : ν - 2 ≠ 0 := by linarith
        field_simp
        ring

/-! ## 2. The Hellinger bound of eq. `A3:draw` (without `min`) -/

/-- **Hellinger bound** (Lemma `lem:B-hell`(a)): `d_H²(f₁, f₂) ≤ (v₁/v₂ - 1)² + E_xΔ²/(4v₂)`, `Δ = m₁ - m₂`. -/
lemma lemma_H {k : ℕ} (Px : Measure (Fin k → ℝ)) (hPx : IsProbabilityMeasure Px)
    {m₁ m₂ : (Fin k → ℝ) → ℝ} (hm₁ : Measurable m₁) (hm₂ : Measurable m₂)
    {v₁ v₂ : ℝ} (hv₁ : 0 < v₁) (hv₂ : 0 < v₂)
    (hint : Integrable (fun x => (m₁ x - m₂ x) ^ 2) Px) :
    hellinger Px m₁ v₁ m₂ v₂ ^ 2 ≤
      (v₁ / v₂ - 1) ^ 2 + (∫ x, (m₁ x - m₂ x) ^ 2 ∂Px) / (4 * v₂) := by
  have := hPx
  refine (hellinger_sq_le Px hm₁ hm₂ hv₁ hv₂).trans (add_le_add (le_refl _) ?_)
  have hminm : Measurable fun x => min 1 ((m₁ x - m₂ x) ^ 2 / (4 * v₂)) := by fun_prop
  have hmini : Integrable (fun x => min 1 ((m₁ x - m₂ x) ^ 2 / (4 * v₂))) Px :=
    integrable_of_unit_bound Px hminm (fun x => le_min zero_le_one (by positivity))
      (fun x => min_le_left _ _)
  rw [← integral_div]
  exact integral_mono hmini (hint.div_const _) (fun x => min_le_right _ _)

/-! ## 3. Gaussian spread: `E‖θ - m‖² ≤ |κ|/λ` when the precision is `⪰ λ I` (`A3:sec-i`, Step 3) -/

/-- The pointwise inequality behind the scaling argument: `(s/2) q e^{-q/2} + e^{-q/2} ≤ e^{-(1-s)q/2}`. -/
lemma exp_scale_ineq (s q : ℝ) :
    s / 2 * (q * Real.exp (-(q / 2))) + Real.exp (-(q / 2)) ≤ Real.exp (-((1 - s) * q / 2)) := by
  have h1 := Real.add_one_le_exp (s * q / 2)
  have he := Real.exp_pos (-(q / 2))
  calc s / 2 * (q * Real.exp (-(q / 2))) + Real.exp (-(q / 2))
      = Real.exp (-(q / 2)) * (s * q / 2 + 1) := by ring
    _ ≤ Real.exp (-(q / 2)) * Real.exp (s * q / 2) := mul_le_mul_of_nonneg_left h1 he.le
    _ = Real.exp (-((1 - s) * q / 2)) := by rw [← Real.exp_add]; congr 1; ring

lemma quad_nonneg_of_posDef {κ : Type*} [Fintype κ] {B : Matrix κ κ ℝ} (hB : B.PosDef)
    (w : κ → ℝ) : 0 ≤ w ⬝ᵥ B *ᵥ w := by
  by_cases hw : w = 0
  · simp [hw]
  · have h := hB.dotProduct_mulVec_pos hw
    rw [star_trivial] at h
    exact h.le

lemma continuous_quad {κ : Type*} [Fintype κ] (B : Matrix κ κ ℝ) (m : κ → ℝ) :
    Continuous fun x : κ → ℝ => (x - m) ⬝ᵥ B *ᵥ (x - m) := by
  unfold dotProduct Matrix.mulVec
  fun_prop

/-- The `1-s` slope of `s ↦ (1-s)^{-k/2}` at `0` is `k/2`. -/
lemma tendsto_slope_rpow (k : ℝ) :
    Tendsto (fun t : ℝ => t⁻¹ * ((1 - t) ^ (-k / 2) - 1)) (𝓝[>] 0) (𝓝 (k / 2)) := by
  have h1 : HasDerivAt (fun s : ℝ => 1 - s) (-1) 0 := (hasDerivAt_id (0 : ℝ)).const_sub 1
  have h2 : HasDerivAt (fun s : ℝ => (1 - s) ^ (-k / 2)) (-1 * (-k / 2) * (1 - 0) ^ (-k / 2 - 1)) 0 :=
    h1.rpow_const (Or.inl (by norm_num))
  have hd : HasDerivAt (fun s : ℝ => (1 - s) ^ (-k / 2)) (k / 2) 0 :=
    h2.congr_deriv (by rw [sub_zero, Real.one_rpow]; ring)
  exact hd.tendsto_slope_zero_right.congr (fun t => by simp)

/-- **Exact second moment of a Gaussian quadratic form** (upper bound form):
`∫ q e^{-q/2} ≤ |κ| ∫ e^{-q/2}` for `q(x) = (x-m)ᵀB(x-m)`, `B ≻ 0`, i.e. `E[(θ-m)ᵀB(θ-m)] ≤ |κ|`
under `N(m, B⁻¹)`.  Proof: the scaling family `∫ e^{-(1-s)q/2} = (1-s)^{-|κ|/2} ∫ e^{-q/2}`
(`lintegral_exp_neg_quad_shift`) and `e^{sq/2} ≥ 1 + sq/2`, then `s → 0⁺`. -/
theorem lintegral_quad_gauss_le {κ : Type*} [Fintype κ] [DecidableEq κ] {B : Matrix κ κ ℝ}
    (hB : B.PosDef) (m : κ → ℝ) :
    ∫⁻ x : κ → ℝ, ENNReal.ofReal (((x - m) ⬝ᵥ B *ᵥ (x - m)) * Real.exp (-((x - m) ⬝ᵥ B *ᵥ (x - m) / 2)))
      ≤ ENNReal.ofReal ((Fintype.card κ : ℝ) *
          ((2 * Real.pi) ^ ((Fintype.card κ : ℝ) / 2) * B.det ^ (-(1 : ℝ) / 2))) := by
  have hdet : 0 < B.det := hB.det_pos
  have hIr : 0 < (2 * Real.pi) ^ ((Fintype.card κ : ℝ) / 2) * B.det ^ (-(1 : ℝ) / 2) :=
    mul_pos (Real.rpow_pos_of_pos (by positivity) _) (Real.rpow_pos_of_pos hdet _)
  have hq := continuous_quad B m
  have hXm : Measurable fun x : κ → ℝ => ENNReal.ofReal (((x - m) ⬝ᵥ B *ᵥ (x - m)) *
      Real.exp (-((x - m) ⬝ᵥ B *ᵥ (x - m) / 2))) :=
    (hq.measurable.mul (hq.measurable.div_const 2).neg.exp).ennreal_ofReal
  have hI := lintegral_exp_neg_quad_shift hB m
  -- the scaling step, for every `s ∈ (0, 1)`
  have hstep : ∀ s : ℝ, 0 < s → s < 1 →
      ENNReal.ofReal (s / 2) * (∫⁻ x : κ → ℝ, ENNReal.ofReal (((x - m) ⬝ᵥ B *ᵥ (x - m)) *
          Real.exp (-((x - m) ⬝ᵥ B *ᵥ (x - m) / 2))))
        + ENNReal.ofReal ((2 * Real.pi) ^ ((Fintype.card κ : ℝ) / 2) * B.det ^ (-(1 : ℝ) / 2))
        ≤ ENNReal.ofReal ((1 - s) ^ (-(Fintype.card κ : ℝ) / 2) *
            ((2 * Real.pi) ^ ((Fintype.card κ : ℝ) / 2) * B.det ^ (-(1 : ℝ) / 2))) := by
    intro s hs0 hs1
    have hs : 0 < 1 - s := by linarith
    have hBs : ((1 - s) • B).PosDef := hB.smul hs
    have hIs := lintegral_exp_neg_quad_shift hBs m
    have hdets : ((1 - s) • B).det ^ (-(1 : ℝ) / 2)
        = (1 - s) ^ (-(Fintype.card κ : ℝ) / 2) * B.det ^ (-(1 : ℝ) / 2) := by
      rw [Matrix.det_smul, Real.mul_rpow (pow_pos hs _).le hdet.le]
      congr 1
      rw [← Real.rpow_natCast, ← Real.rpow_mul hs.le]
      congr 1
      ring
    have e1 : ∫⁻ x : κ → ℝ, (ENNReal.ofReal (s / 2) * ENNReal.ofReal (((x - m) ⬝ᵥ B *ᵥ (x - m)) *
          Real.exp (-((x - m) ⬝ᵥ B *ᵥ (x - m) / 2)))
          + ENNReal.ofReal (Real.exp (-((x - m) ⬝ᵥ B *ᵥ (x - m) / 2))))
        = ENNReal.ofReal (s / 2) * (∫⁻ x : κ → ℝ, ENNReal.ofReal (((x - m) ⬝ᵥ B *ᵥ (x - m)) *
            Real.exp (-((x - m) ⬝ᵥ B *ᵥ (x - m) / 2))))
          + ENNReal.ofReal ((2 * Real.pi) ^ ((Fintype.card κ : ℝ) / 2) * B.det ^ (-(1 : ℝ) / 2)) := by
      rw [lintegral_add_left (hXm.const_mul _), lintegral_const_mul _ hXm, hI]
    rw [← e1]
    calc _ ≤ ∫⁻ x : κ → ℝ, ENNReal.ofReal (Real.exp (-((x - m) ⬝ᵥ ((1 - s) • B) *ᵥ (x - m) / 2))) := by
          refine lintegral_mono fun x => ?_
          have hq0 := quad_nonneg_of_posDef hB (x - m)
          rw [← ENNReal.ofReal_mul (by linarith),
            ← ENNReal.ofReal_add (mul_nonneg (by linarith) (mul_nonneg hq0 (Real.exp_pos _).le))
              (Real.exp_pos _).le]
          apply ENNReal.ofReal_le_ofReal
          rw [Matrix.smul_mulVec, dotProduct_smul, smul_eq_mul]
          exact exp_scale_ineq s _
      _ = _ := hIs
      _ = _ := by rw [hdets]; congr 1; ring
  -- extract the real number `x = ∫ q e^{-q/2}` (finite by the step at `s = 1/2`)
  set X := ∫⁻ x : κ → ℝ, ENNReal.ofReal (((x - m) ⬝ᵥ B *ᵥ (x - m)) *
      Real.exp (-((x - m) ⬝ᵥ B *ᵥ (x - m) / 2))) with hXdef
  set Ir := (2 * Real.pi) ^ ((Fintype.card κ : ℝ) / 2) * B.det ^ (-(1 : ℝ) / 2) with hIrdef
  have hXtop : X ≠ ⊤ := by
    intro h
    have h' := hstep (1 / 2) (by norm_num) (by norm_num)
    rw [h, ENNReal.mul_top (ENNReal.ofReal_pos.mpr (by norm_num)).ne', top_add, top_le_iff] at h'
    exact ENNReal.ofReal_ne_top h'
  have hXeq : X = ENNReal.ofReal X.toReal := (ENNReal.ofReal_toReal hXtop).symm
  have hx0 : 0 ≤ X.toReal := ENNReal.toReal_nonneg
  have hreal : ∀ s : ℝ, 0 < s → s < 1 →
      s / 2 * X.toReal + Ir ≤ (1 - s) ^ (-(Fintype.card κ : ℝ) / 2) * Ir := by
    intro s hs0 hs1
    have h := hstep s hs0 hs1
    rw [hXeq, ← ENNReal.ofReal_mul (by linarith),
      ← ENNReal.ofReal_add (mul_nonneg (by linarith) hx0) hIr.le,
      ENNReal.ofReal_le_ofReal_iff (mul_nonneg (Real.rpow_nonneg (by linarith) _) hIr.le)] at h
    exact h
  -- the limit `s → 0⁺`
  have hlim : Tendsto (fun s : ℝ => 2 * Ir * (s⁻¹ * ((1 - s) ^ (-(Fintype.card κ : ℝ) / 2) - 1)))
      (𝓝[>] 0) (𝓝 (2 * Ir * ((Fintype.card κ : ℝ) / 2))) :=
    (tendsto_slope_rpow (Fintype.card κ : ℝ)).const_mul (2 * Ir)
  have hlt1 : ∀ᶠ s in 𝓝[>] (0 : ℝ), s < 1 := nhdsWithin_le_nhds (Iio_mem_nhds one_pos)
  have hle : X.toReal ≤ 2 * Ir * ((Fintype.card κ : ℝ) / 2) := by
    refine ge_of_tendsto hlim ?_
    filter_upwards [self_mem_nhdsWithin, hlt1] with s hs0 hs1
    have hs0' : (0 : ℝ) < s := hs0
    have h := hreal s hs0' hs1
    rw [show 2 * Ir * (s⁻¹ * ((1 - s) ^ (-(Fintype.card κ : ℝ) / 2) - 1))
        = 2 * (((1 - s) ^ (-(Fintype.card κ : ℝ) / 2) - 1) * Ir) / s by ring,
      le_div_iff₀ hs0']
    linarith
  rw [hXeq]
  exact ENNReal.ofReal_le_ofReal (by linarith)

/-- **Spread bound** (`A3:sec-i`, Step 3, "Spread"): if the precision satisfies `B ⪰ λ I`, then
`∫ ‖x - m‖² e^{-q/2} ≤ (|κ|/λ) ∫ e^{-q/2}`, i.e. `E‖θ - m‖² ≤ |κ|/λ` under `N(m, B⁻¹)`. -/
theorem lintegral_sqnorm_gauss_le {κ : Type*} [Fintype κ] [DecidableEq κ] {B : Matrix κ κ ℝ}
    (hB : B.PosDef) (m : κ → ℝ) {lam : ℝ} (hlam : 0 < lam)
    (hBl : ∀ w : κ → ℝ, lam * (w ⬝ᵥ w) ≤ w ⬝ᵥ B *ᵥ w) :
    ∫⁻ x : κ → ℝ, ENNReal.ofReal ((∑ j, (x j - m j) ^ 2) *
        Real.exp (-((x - m) ⬝ᵥ B *ᵥ (x - m) / 2)))
      ≤ ENNReal.ofReal ((Fintype.card κ : ℝ) / lam *
          ((2 * Real.pi) ^ ((Fintype.card κ : ℝ) / 2) * B.det ^ (-(1 : ℝ) / 2))) := by
  have hlam' : lam ≠ 0 := hlam.ne'
  have hpt : ∀ x : κ → ℝ, (∑ j, (x j - m j) ^ 2) * Real.exp (-((x - m) ⬝ᵥ B *ᵥ (x - m) / 2))
      ≤ 1 / lam * (((x - m) ⬝ᵥ B *ᵥ (x - m)) * Real.exp (-((x - m) ⬝ᵥ B *ᵥ (x - m) / 2))) := by
    intro x
    have hdot : (x - m) ⬝ᵥ (x - m) = ∑ j, (x j - m j) ^ 2 := by
      simp only [dotProduct, Pi.sub_apply, sq]
    have h1 : lam * ∑ j, (x j - m j) ^ 2 ≤ (x - m) ⬝ᵥ B *ᵥ (x - m) := by
      have := hBl (x - m); rwa [hdot] at this
    have he := Real.exp_pos (-((x - m) ⬝ᵥ B *ᵥ (x - m) / 2))
    calc (∑ j, (x j - m j) ^ 2) * Real.exp (-((x - m) ⬝ᵥ B *ᵥ (x - m) / 2))
        = 1 / lam * ((lam * ∑ j, (x j - m j) ^ 2) * Real.exp (-((x - m) ⬝ᵥ B *ᵥ (x - m) / 2))) := by
          field_simp
      _ ≤ 1 / lam * (((x - m) ⬝ᵥ B *ᵥ (x - m)) * Real.exp (-((x - m) ⬝ᵥ B *ᵥ (x - m) / 2))) :=
          mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right h1 he.le) (by positivity)
  have hl : 0 ≤ 1 / lam := by positivity
  calc _ ≤ ∫⁻ x : κ → ℝ, ENNReal.ofReal (1 / lam * (((x - m) ⬝ᵥ B *ᵥ (x - m)) *
          Real.exp (-((x - m) ⬝ᵥ B *ᵥ (x - m) / 2)))) :=
        lintegral_mono fun x => ENNReal.ofReal_le_ofReal (hpt x)
    _ = ENNReal.ofReal (1 / lam) * ∫⁻ x : κ → ℝ, ENNReal.ofReal (((x - m) ⬝ᵥ B *ᵥ (x - m)) *
          Real.exp (-((x - m) ⬝ᵥ B *ᵥ (x - m) / 2))) := by
        simp_rw [ENNReal.ofReal_mul hl]
        rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    _ ≤ ENNReal.ofReal (1 / lam) * ENNReal.ofReal ((Fintype.card κ : ℝ) *
          ((2 * Real.pi) ^ ((Fintype.card κ : ℝ) / 2) * B.det ^ (-(1 : ℝ) / 2))) :=
        mul_le_mul_right (lintegral_quad_gauss_le hB m) _
    _ = _ := by
        rw [← ENNReal.ofReal_mul hl]
        congr 1
        ring

/-! ## 4. The posterior given a model (`A3:P` items 1–2) -/

/-- `B_S = s_y² (b₀ + Q_S/2)`, the rate of `v | S ∼ IG(ν, B_S)` on the response scale. -/
def BS {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) : ℝ := sy D ^ 2 * bPost D S

/-- `b̄_S = D̂_S⁻¹ θ̄_S`: the conditional posterior mean of the coefficients (original units), `θ̄_S = s_y m_S`. -/
def betaBar {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) (j : Fin k) : ℝ :=
  if h : j ∈ S then sy D * slabMean n (Aof D S) (ystd D) ⟨j, h⟩ / dcol D j else 0

lemma betaBar_eq_betaOrig {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) :
    betaBar D S = betaOrig D S (slabMean n (Aof D S) (ystd D)) := by
  funext j; rfl

lemma nuPost_gt_two {n : ℕ} (hn : 4 ≤ n) : 2 < nuPost n := by
  unfold nuPost
  have := a0_pos
  have h4 : (4 : ℝ) ≤ n := by exact_mod_cast hn
  linarith

lemma joint_nonneg {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) (θ : S → ℝ) {v : ℝ} (hv : 0 < v) :
    0 ≤ joint D S θ v := by
  unfold joint
  rw [slabDens_eq, lik_eq]
  exact mul_nonneg (mul_nonneg (mul_nonneg (modelPrior_nonneg D S) (slabG_nonneg n _ hv θ))
    (igDens_nonneg a0_pos b0_pos.le v)) (likG_nonneg _ _ hv θ)

/-- The `θ`-marginal of the joint density at fixed `v`: `π(S) m(S) · IG(ν, b_S)(v)` (`A3:P` item 1). -/
lemma lintegral_joint_theta {n k : ℕ} (hn : 1 ≤ n) (D : Data n k) (S : Finset (Fin k)) (v : ℝ) :
    ∫⁻ θ : S → ℝ, ENNReal.ofReal (joint D S θ v)
      = ENNReal.ofReal (modelPrior D S * mS D S) * ENNReal.ofReal (igDens (nuPost n) (bPost D S) v) := by
  simp_rw [joint_eq, ENNReal.ofReal_mul (modelPrior_nonneg D S)]
  rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, inner_u hn D S v, ← mul_assoc,
    ← ENNReal.ofReal_mul (modelPrior_nonneg D S)]

/-- `wᵀ H_S w ≥ (n+1) g wᵀw` when `G_S ⪰ g I`. -/
lemma quad_Hmat_ge {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) {g : ℝ}
    (hG : ∀ u : S → ℝ, g * (u ⬝ᵥ u) ≤ u ⬝ᵥ gram D S *ᵥ u) (w : S → ℝ) :
    ((n : ℝ) + 1) * g * (w ⬝ᵥ w) ≤ w ⬝ᵥ Hmat n (Aof D S) *ᵥ w := by
  have h2 : w ⬝ᵥ Hmat n (Aof D S) *ᵥ w
      = ((n : ℝ) + 1) * (w ⬝ᵥ ((Aof D S)ᵀ * Aof D S) *ᵥ w) + w ⬝ᵥ w := by
    unfold Hmat
    rw [Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, dotProduct_add, dotProduct_smul,
      smul_eq_mul]
  rw [h2, ← gram_eq_Aof]
  have hww : 0 ≤ w ⬝ᵥ w := by
    unfold dotProduct; exact Finset.sum_nonneg fun i _ => mul_self_nonneg _
  have hn1 : (0 : ℝ) ≤ (n : ℝ) + 1 := by positivity
  have := mul_le_mul_of_nonneg_left (hG w) hn1
  nlinarith

/-- **Conditional spread of `θ_S` given `(v, S)`** (`A3:P` item 2 and Step 3 "Spread"): for `P, R ≥ 0`,
`∫ (P + R ‖θ - m_S‖²) joint(θ, v) dθ ≤ (P + R |S| n v / ((n+1) g)) · π(S) m(S) IG(ν, b_S)(v)`,
when `G_S ⪰ g I`, `g > 0`.  (Here `θ | v, S ∼ N(m_S, n v H_S⁻¹)` and `H_S ⪰ (n+1) g I`.) -/
theorem theta_lintegral_le {n k : ℕ} (hn : 1 ≤ n) (D : Data n k) (S : Finset (Fin k)) {v : ℝ}
    (hv : 0 < v) {g : ℝ} (hg : 0 < g) (hG : ∀ u : S → ℝ, g * (u ⬝ᵥ u) ≤ u ⬝ᵥ gram D S *ᵥ u)
    {P R : ℝ} (hP : 0 ≤ P) (hR : 0 ≤ R) :
    ∫⁻ θ : S → ℝ, ENNReal.ofReal ((P + R * ∑ j : S, (θ j - slabMean n (Aof D S) (ystd D) j) ^ 2)
        * joint D S θ v)
      ≤ ENNReal.ofReal (P + R * ((S.card : ℝ) * ((n : ℝ) * v) / (((n : ℝ) + 1) * g)))
        * (ENNReal.ofReal (modelPrior D S * mS D S)
          * ENNReal.ofReal (igDens (nuPost n) (bPost D S) v)) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hN : 0 < (n : ℝ) * v := mul_pos hn' hv
  have hBpd : ((1 / ((n : ℝ) * v)) • Hmat n (Aof D S)).PosDef :=
    (posDef_Hmat n (Aof D S)).smul (one_div_pos.mpr hN)
  -- the Gaussian form of the joint density in `θ`
  obtain ⟨c, hc0, hc⟩ : ∃ c : ℝ, 0 ≤ c ∧ ∀ θ : S → ℝ,
      slabG n (Aof D S) v θ * likG (Aof D S) (ystd D) v θ
        = c * Real.exp (-((θ - slabMean n (Aof D S) (ystd D)) ⬝ᵥ
            ((1 / ((n : ℝ) * v)) • Hmat n (Aof D S)) *ᵥ (θ - slabMean n (Aof D S) (ystd D)) / 2)) := by
    refine ⟨_, ?_, fun θ => SmcBvs.LX.slabG_mul_likG_eq hn (Aof D S) (ystd D) hv θ⟩
    positivity
  have hπ := modelPrior_nonneg D S
  have hig := igDens_nonneg a0_pos b0_pos.le v
  have hK0 : 0 ≤ modelPrior D S * igDens a0 b0 v * c := mul_nonneg (mul_nonneg hπ hig) hc0
  have hjK : ∀ θ : S → ℝ, joint D S θ v = (modelPrior D S * igDens a0 b0 v * c) *
      Real.exp (-((θ - slabMean n (Aof D S) (ystd D)) ⬝ᵥ
        ((1 / ((n : ℝ) * v)) • Hmat n (Aof D S)) *ᵥ (θ - slabMean n (Aof D S) (ystd D)) / 2)) := by
    intro θ
    have h1 : joint D S θ v = (modelPrior D S * igDens a0 b0 v) *
        (slabG n (Aof D S) v θ * likG (Aof D S) (ystd D) v θ) := by
      unfold joint; rw [slabDens_eq, lik_eq]; ring
    rw [h1, hc θ]; ring
  -- the precision `(1/(nv)) H_S ⪰ λ I` with `λ = (n+1) g/(n v)`
  have hlam : 0 < ((n : ℝ) + 1) * g / ((n : ℝ) * v) :=
    div_pos (mul_pos (by positivity) hg) hN
  have hBl : ∀ w : S → ℝ, ((n : ℝ) + 1) * g / ((n : ℝ) * v) * (w ⬝ᵥ w)
      ≤ w ⬝ᵥ ((1 / ((n : ℝ) * v)) • Hmat n (Aof D S)) *ᵥ w := by
    intro w
    rw [Matrix.smul_mulVec, dotProduct_smul, smul_eq_mul]
    have h := quad_Hmat_ge D S hG w
    calc ((n : ℝ) + 1) * g / ((n : ℝ) * v) * (w ⬝ᵥ w)
        = 1 / ((n : ℝ) * v) * (((n : ℝ) + 1) * g * (w ⬝ᵥ w)) := by ring
      _ ≤ 1 / ((n : ℝ) * v) * (w ⬝ᵥ Hmat n (Aof D S) *ᵥ w) :=
          mul_le_mul_of_nonneg_left h (by positivity)
  have hgauss := lintegral_sqnorm_gauss_le hBpd (slabMean n (Aof D S) (ystd D)) hlam hBl
  have hI := lintegral_exp_neg_quad_shift hBpd (slabMean n (Aof D S) (ystd D))
  set m := slabMean n (Aof D S) (ystd D) with hm
  set Bm := (1 / ((n : ℝ) * v)) • Hmat n (Aof D S) with hBm
  set K := modelPrior D S * igDens a0 b0 v * c with hK
  set Ir := (2 * Real.pi) ^ ((Fintype.card S : ℝ) / 2) * Bm.det ^ (-(1 : ℝ) / 2) with hIr
  have hIr0 : 0 ≤ Ir :=
    mul_nonneg (Real.rpow_nonneg (by positivity) _) (Real.rpow_nonneg hBpd.det_pos.le _)
  have hEm : Measurable fun θ : S → ℝ => ENNReal.ofReal (Real.exp (-((θ - m) ⬝ᵥ Bm *ᵥ (θ - m) / 2))) :=
    ((continuous_quad Bm m).measurable.div_const 2).neg.exp.ennreal_ofReal
  have hw0 : ∀ θ : S → ℝ, 0 ≤ ∑ j : S, (θ j - m j) ^ 2 := fun θ =>
    Finset.sum_nonneg fun j _ => sq_nonneg _
  have hpt : ∀ θ : S → ℝ, ENNReal.ofReal ((P + R * ∑ j : S, (θ j - m j) ^ 2) * joint D S θ v)
      = ENNReal.ofReal (K * P) * ENNReal.ofReal (Real.exp (-((θ - m) ⬝ᵥ Bm *ᵥ (θ - m) / 2)))
        + ENNReal.ofReal (K * R) * ENNReal.ofReal ((∑ j : S, (θ j - m j) ^ 2) *
            Real.exp (-((θ - m) ⬝ᵥ Bm *ᵥ (θ - m) / 2))) := by
    intro θ
    have he := (Real.exp_pos (-((θ - m) ⬝ᵥ Bm *ᵥ (θ - m) / 2))).le
    rw [hjK θ, ← ENNReal.ofReal_mul (mul_nonneg hK0 hP), ← ENNReal.ofReal_mul (mul_nonneg hK0 hR),
      ← ENNReal.ofReal_add (mul_nonneg (mul_nonneg hK0 hP) he)
        (mul_nonneg (mul_nonneg hK0 hR) (mul_nonneg (hw0 θ) he))]
    congr 1
    ring
  have hJ : ∫⁻ θ : S → ℝ, ENNReal.ofReal (joint D S θ v) = ENNReal.ofReal (K * Ir) := by
    simp_rw [hjK, ENNReal.ofReal_mul hK0]
    rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, hI, ← ENNReal.ofReal_mul hK0]
  rw [← lintegral_joint_theta hn D S v, hJ]
  simp_rw [hpt]
  rw [lintegral_add_left (hEm.const_mul _), lintegral_const_mul' _ _ ENNReal.ofReal_ne_top,
    lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, hI]
  have hlamdiv : (S.card : ℝ) / (((n : ℝ) + 1) * g / ((n : ℝ) * v))
      = (S.card : ℝ) * ((n : ℝ) * v) / (((n : ℝ) + 1) * g) := by
    rw [div_div_eq_mul_div]
  have hcard : (Fintype.card S : ℝ) = (S.card : ℝ) := by rw [Fintype.card_coe]
  rw [hcard, hlamdiv] at hgauss
  have hT : 0 ≤ (S.card : ℝ) * ((n : ℝ) * v) / (((n : ℝ) + 1) * g) := by positivity
  calc ENNReal.ofReal (K * P) * ENNReal.ofReal Ir
        + ENNReal.ofReal (K * R) * ∫⁻ θ : S → ℝ, ENNReal.ofReal ((∑ j : S, (θ j - m j) ^ 2) *
            Real.exp (-((θ - m) ⬝ᵥ Bm *ᵥ (θ - m) / 2)))
      ≤ ENNReal.ofReal (K * P) * ENNReal.ofReal Ir
        + ENNReal.ofReal (K * R) * ENNReal.ofReal ((S.card : ℝ) * ((n : ℝ) * v) / (((n : ℝ) + 1) * g)
            * Ir) := add_le_add (le_refl _) (mul_le_mul_right hgauss _)
    _ = ENNReal.ofReal (P + R * ((S.card : ℝ) * ((n : ℝ) * v) / (((n : ℝ) + 1) * g)))
          * ENNReal.ofReal (K * Ir) := by
        rw [← ENNReal.ofReal_mul (mul_nonneg hK0 hP), ← ENNReal.ofReal_mul (mul_nonneg hK0 hR),
          ← ENNReal.ofReal_add (mul_nonneg (mul_nonneg hK0 hP) hIr0)
            (mul_nonneg (mul_nonneg hK0 hR) (mul_nonneg hT hIr0)),
          ← ENNReal.ofReal_mul (add_nonneg hP (mul_nonneg hR hT))]
        congr 1
        ring

/-! ## 5. Step 1 (Hellinger reduction with the plug-in intercept) and eq. `A3:cond` -/

/-- `e_n = 2 (ȳ - α - mᵀβ)² + 4 ‖x̄ - m‖² ‖β‖²` (with `α = E y - mᵀβ` this is the paper's
`2(ȳ - E y)² + 4‖x̄ - m‖²‖β‖²`). -/
def eN {n k : ℕ} (D : Data n k) (meanX : Fin k → ℝ) (α : ℝ) (β : Fin k → ℝ) : ℝ :=
  2 * (ybar D - α - ∑ j, meanX j * β j) ^ 2 + 4 * (∑ j, (xbar D j - meanX j) ^ 2) * ∑ j, β j ^ 2

/-- `κ_n = 4 ‖x̄ - m‖² + Lc` (`Lc ≥ λ_max(Σ)`). -/
def kappaN {n k : ℕ} (D : Data n k) (meanX : Fin k → ℝ) (Lc : ℝ) : ℝ :=
  4 * (∑ j, (xbar D j - meanX j) ^ 2) + Lc

/-- `‖b̄_S - β‖²` (the "Mean" term of `A3:cond`). -/
def meanErr {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) (β : Fin k → ℝ) : ℝ :=
  ∑ j, (betaBar D S j - β j) ^ 2

lemma eN_nonneg {n k : ℕ} (D : Data n k) (meanX : Fin k → ℝ) (α : ℝ) (β : Fin k → ℝ) :
    0 ≤ eN D meanX α β := by
  unfold eN
  have h1 : 0 ≤ ∑ j, (xbar D j - meanX j) ^ 2 := Finset.sum_nonneg fun j _ => sq_nonneg _
  have h2 : 0 ≤ ∑ j, β j ^ 2 := Finset.sum_nonneg fun j _ => sq_nonneg _
  positivity

lemma kappaN_nonneg {n k : ℕ} (D : Data n k) (meanX : Fin k → ℝ) {Lc : ℝ} (hLc : 0 ≤ Lc) :
    0 ≤ kappaN D meanX Lc := by
  unfold kappaN
  have h1 : 0 ≤ ∑ j, (xbar D j - meanX j) ^ 2 := Finset.sum_nonneg fun j _ => sq_nonneg _
  linarith

lemma meanErr_nonneg {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) (β : Fin k → ℝ) :
    0 ≤ meanErr D S β :=
  Finset.sum_nonneg fun _ _ => sq_nonneg _

/-- **Step 1** (`A3:sec-i`): with `Δ(x) = (ȳ + (x - x̄)ᵀb) - (α + xᵀβ) = a_Δ + (x - m)ᵀδ`, `δ = b - β`,
`E_xΔ² = a_Δ² + E_x((x-m)ᵀδ)² ≤ e_n + κ_n ‖δ‖²`; `Δ²` is `Px`-integrable. -/
theorem ex_delta_sq_le {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) (θ : S → ℝ)
    (Px : Measure (Fin k → ℝ)) (hPx : IsProbabilityMeasure Px)
    (hX : ∀ j, MemLp (fun x : Fin k → ℝ => x j) 2 Px) (meanX : Fin k → ℝ)
    (hmeanX : ∀ j, meanX j = ∫ x, x j ∂Px) {Lc : ℝ}
    (hL : ∀ u : Fin k → ℝ, ∫ x, (∑ j, (x j - meanX j) * u j) ^ 2 ∂Px ≤ Lc * ∑ j, u j ^ 2)
    (α : ℝ) (β : Fin k → ℝ) :
    Integrable (fun x => (fittedMean D S θ x - (α + ∑ j, x j * β j)) ^ 2) Px ∧
      ∫ x, (fittedMean D S θ x - (α + ∑ j, x j * β j)) ^ 2 ∂Px
        ≤ eN D meanX α β + kappaN D meanX Lc * ∑ j, (betaOrig D S θ j - β j) ^ 2 := by
  have := hPx
  obtain ⟨δ, hδ⟩ : ∃ δ : Fin k → ℝ, δ = fun j => betaOrig D S θ j - β j := ⟨_, rfl⟩
  obtain ⟨a, ha⟩ : ∃ a : ℝ, a = (ybar D - α - ∑ j, meanX j * β j)
      - ∑ j, (xbar D j - meanX j) * betaOrig D S θ j := ⟨_, rfl⟩
  have hΔ : ∀ x : Fin k → ℝ, fittedMean D S θ x - (α + ∑ j, x j * β j)
      = a + ∑ j, (x j - meanX j) * δ j := by
    intro x
    rw [ha, hδ]
    unfold fittedMean
    simp only [Finset.sum_sub_distrib, sub_mul, mul_sub]
    ring
  have hXi : ∀ j, Integrable (fun x : Fin k → ℝ => x j) Px := fun j => (hX j).integrable one_le_two
  have hLm : MemLp (fun x : Fin k → ℝ => ∑ j, (x j - meanX j) * δ j) 2 Px :=
    memLp_finsetSum Finset.univ fun j _ => ((hX j).sub (memLp_const (meanX j))).mul_const (δ j)
  have hLi : Integrable (fun x : Fin k → ℝ => ∑ j, (x j - meanX j) * δ j) Px := hLm.integrable one_le_two
  have hLsq : Integrable (fun x : Fin k → ℝ => (∑ j, (x j - meanX j) * δ j) ^ 2) Px := hLm.integrable_sq
  have hint : ∀ j ∈ (Finset.univ : Finset (Fin k)),
      Integrable (fun x : Fin k → ℝ => (x j - meanX j) * δ j) Px :=
    fun j _ => ((hXi j).sub (integrable_const (meanX j))).mul_const (δ j)
  have hLmean : ∫ x, (∑ j, (x j - meanX j) * δ j) ∂Px = 0 := by
    rw [integral_finsetSum _ hint]
    refine Finset.sum_eq_zero fun j _ => ?_
    rw [integral_mul_const, integral_sub (hXi j) (integrable_const _), ← hmeanX j]
    simp
  have hsq : Integrable (fun x : Fin k → ℝ => (a + ∑ j, (x j - meanX j) * δ j) ^ 2) Px :=
    ((memLp_const a).add hLm).integrable_sq
  have e : (fun x => (fittedMean D S θ x - (α + ∑ j, x j * β j)) ^ 2)
      = fun x => (a + ∑ j, (x j - meanX j) * δ j) ^ 2 := funext fun x => by rw [hΔ x]
  refine ⟨by rw [e]; exact hsq, ?_⟩
  have hC : Integrable (fun x : Fin k → ℝ => 2 * a * ∑ j, (x j - meanX j) * δ j) Px := hLi.const_mul _
  have hA : Integrable (fun x : Fin k → ℝ => a ^ 2 + 2 * a * ∑ j, (x j - meanX j) * δ j) Px :=
    (integrable_const (a ^ 2)).add hC
  have hexp : ∫ x, (a + ∑ j, (x j - meanX j) * δ j) ^ 2 ∂Px
      = a ^ 2 + ∫ x, (∑ j, (x j - meanX j) * δ j) ^ 2 ∂Px := by
    calc ∫ x, (a + ∑ j, (x j - meanX j) * δ j) ^ 2 ∂Px
        = ∫ x, (a ^ 2 + 2 * a * ∑ j, (x j - meanX j) * δ j + (∑ j, (x j - meanX j) * δ j) ^ 2) ∂Px :=
          integral_congr_ae (ae_of_all _ fun x => by ring)
      _ = a ^ 2 + 2 * a * (∫ x, (∑ j, (x j - meanX j) * δ j) ∂Px)
            + ∫ x, (∑ j, (x j - meanX j) * δ j) ^ 2 ∂Px := by
          rw [integral_add hA hLsq, integral_add (integrable_const _) hC, integral_const_mul]
          simp only [integral_const, probReal_univ, smul_eq_mul, one_mul]
      _ = a ^ 2 + ∫ x, (∑ j, (x j - meanX j) * δ j) ^ 2 ∂Px := by rw [hLmean]; ring
  rw [e, hexp]
  have hδ2 : ∑ j, δ j ^ 2 = ∑ j, (betaOrig D S θ j - β j) ^ 2 := by rw [hδ]
  have hLb := hL δ
  rw [hδ2] at hLb
  have hCS : (∑ j, (xbar D j - meanX j) * betaOrig D S θ j) ^ 2
      ≤ (∑ j, (xbar D j - meanX j) ^ 2) * ∑ j, betaOrig D S θ j ^ 2 :=
    Finset.sum_mul_sq_le_sq_mul_sq _ _ _
  have hb2 : ∑ j, betaOrig D S θ j ^ 2
      ≤ 2 * ∑ j, β j ^ 2 + 2 * ∑ j, (betaOrig D S θ j - β j) ^ 2 := by
    rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
    exact Finset.sum_le_sum fun j _ => by nlinarith [sq_nonneg (betaOrig D S θ j - 2 * β j)]
  have hU : 0 ≤ ∑ j, (xbar D j - meanX j) ^ 2 := Finset.sum_nonneg fun j _ => sq_nonneg _
  have h4 := mul_le_mul_of_nonneg_left hb2 hU
  have ha2 : a ^ 2 ≤ 2 * (ybar D - α - ∑ j, meanX j * β j) ^ 2
      + 2 * (∑ j, (xbar D j - meanX j) * betaOrig D S θ j) ^ 2 := by
    rw [ha]
    nlinarith [sq_nonneg ((ybar D - α - ∑ j, meanX j * β j)
      + ∑ j, (xbar D j - meanX j) * betaOrig D S θ j)]
  unfold eN kappaN
  linarith

/-- `‖b - b'‖²` for two draws on the same model only sees the coordinates in `S`. -/
lemma sum_betaOrig_sub_sq {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) (θ θ' : S → ℝ) :
    ∑ j, (betaOrig D S θ j - betaOrig D S θ' j) ^ 2
      = ∑ j : S, (sy D * (θ j - θ' j) / dcol D j) ^ 2 := by
  rw [← Finset.sum_subset (Finset.subset_univ S) (fun j _ hj => by simp [betaOrig, hj])]
  rw [← Finset.sum_coe_sort S]
  refine Finset.sum_congr rfl fun j _ => ?_
  simp only [betaOrig, j.2, ↓reduceDIte]
  ring

/-- **Eq. `A3:cond`** (inequality form): `‖b - β‖² ≤ 2‖b̄_S - β‖² + 2 (s_y²/d_min²) ‖θ - m_S‖²`,
for every `dm > 0` with `dm ≤ d_j²` on `S`. -/
theorem delta_sq_le {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) (θ : S → ℝ) (β : Fin k → ℝ)
    {dm : ℝ} (hdm : 0 < dm) (hdmS : ∀ j ∈ S, dm ≤ dcol D j ^ 2) :
    ∑ j, (betaOrig D S θ j - β j) ^ 2
      ≤ 2 * meanErr D S β
        + 2 * (sy D ^ 2 / dm) * ∑ j : S, (θ j - slabMean n (Aof D S) (ystd D) j) ^ 2 := by
  have h1 : ∑ j, (betaOrig D S θ j - β j) ^ 2
      ≤ 2 * ∑ j, (betaBar D S j - β j) ^ 2 + 2 * ∑ j, (betaOrig D S θ j - betaBar D S j) ^ 2 := by
    rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
    exact Finset.sum_le_sum fun j _ => by
      nlinarith [sq_nonneg (betaOrig D S θ j - 2 * betaBar D S j + β j)]
  have h2 : ∑ j, (betaOrig D S θ j - betaBar D S j) ^ 2
      ≤ sy D ^ 2 / dm * ∑ j : S, (θ j - slabMean n (Aof D S) (ystd D) j) ^ 2 := by
    rw [betaBar_eq_betaOrig, sum_betaOrig_sub_sq, Finset.mul_sum]
    refine Finset.sum_le_sum fun j _ => ?_
    have hdj := hdmS j j.2
    calc (sy D * (θ j - slabMean n (Aof D S) (ystd D) j) / dcol D j) ^ 2
        = sy D ^ 2 * (θ j - slabMean n (Aof D S) (ystd D) j) ^ 2 / dcol D j ^ 2 := by
          rw [div_pow, mul_pow]
      _ ≤ sy D ^ 2 * (θ j - slabMean n (Aof D S) (ystd D) j) ^ 2 / dm :=
          div_le_div_of_nonneg_left (by positivity) hdm hdj
      _ = sy D ^ 2 / dm * (θ j - slabMean n (Aof D S) (ystd D) j) ^ 2 := by ring
  unfold meanErr
  linarith

/-! ## 6. Steps 1 + 3 for one draw, and the closed-form bound `A3:hellmean` -/

/-- **Steps 1 and 3 for one draw** `(S, θ, v)`: by `lemma_H`, Step 1 and `A3:cond`,
`d_H² ≤ (s_y² v/σ² - 1)² + (e_n + 2κ_n ‖b̄_S - β‖²)/(4σ²) + κ_n (2 s_y²/dm)/(4σ²) · ‖θ - m_S‖²`. -/
theorem draw_hell_sq_le {n k : ℕ} (D : Data n k) (hsy : 0 < sy D) (S : Finset (Fin k)) (θ : S → ℝ)
    {v : ℝ} (hv : 0 < v) (Px : Measure (Fin k → ℝ)) (hPx : IsProbabilityMeasure Px)
    (hX : ∀ j, MemLp (fun x : Fin k → ℝ => x j) 2 Px) (meanX : Fin k → ℝ)
    (hmeanX : ∀ j, meanX j = ∫ x, x j ∂Px) {Lc : ℝ} (hLc : 0 ≤ Lc)
    (hL : ∀ u : Fin k → ℝ, ∫ x, (∑ j, (x j - meanX j) * u j) ^ 2 ∂Px ≤ Lc * ∑ j, u j ^ 2)
    (α : ℝ) (β : Fin k → ℝ) {σ2 : ℝ} (hσ2 : 0 < σ2) {dm : ℝ} (hdm : 0 < dm)
    (hdmS : ∀ j ∈ S, dm ≤ dcol D j ^ 2) :
    hellinger Px (fittedMean D S θ) (sigma2Orig D v) (fun x => α + ∑ j, x j * β j) σ2 ^ 2
      ≤ (sy D ^ 2 / σ2 * v - 1) ^ 2
          + (eN D meanX α β + kappaN D meanX Lc * (2 * meanErr D S β)) / (4 * σ2)
        + kappaN D meanX Lc * (2 * (sy D ^ 2 / dm)) / (4 * σ2)
          * ∑ j : S, (θ j - slabMean n (Aof D S) (ystd D) j) ^ 2 := by
  obtain ⟨hint, hE⟩ := ex_delta_sq_le D S θ Px hPx hX meanX hmeanX hL α β
  have hm₂ : Measurable fun x : Fin k → ℝ => α + ∑ j, x j * β j := by fun_prop
  have hv' : 0 < sigma2Orig D v := by unfold sigma2Orig; exact mul_pos (pow_pos hsy 2) hv
  have hH := lemma_H Px hPx (measurable_fittedMean D S θ) hm₂ hv' hσ2 hint
  have hδ := delta_sq_le D S θ β hdm hdmS
  have hκ := kappaN_nonneg D meanX hLc
  have h1 : sigma2Orig D v / σ2 = sy D ^ 2 / σ2 * v := by unfold sigma2Orig; ring
  rw [h1] at hH
  have h2 : (∫ x, (fittedMean D S θ x - (α + ∑ j, x j * β j)) ^ 2 ∂Px) / (4 * σ2)
      ≤ (eN D meanX α β + kappaN D meanX Lc * (2 * meanErr D S β
          + 2 * (sy D ^ 2 / dm) * ∑ j : S, (θ j - slabMean n (Aof D S) (ystd D) j) ^ 2)) / (4 * σ2) := by
    rw [div_eq_mul_inv, div_eq_mul_inv]
    refine mul_le_mul_of_nonneg_right ?_ (by positivity)
    exact hE.trans (add_le_add (le_refl _) (mul_le_mul_of_nonneg_left hδ hκ))
  have h3 : (eN D meanX α β + kappaN D meanX Lc * (2 * meanErr D S β
          + 2 * (sy D ^ 2 / dm) * ∑ j : S, (θ j - slabMean n (Aof D S) (ystd D) j) ^ 2)) / (4 * σ2)
      = (eN D meanX α β + kappaN D meanX Lc * (2 * meanErr D S β)) / (4 * σ2)
        + kappaN D meanX Lc * (2 * (sy D ^ 2 / dm)) / (4 * σ2)
          * ∑ j : S, (θ j - slabMean n (Aof D S) (ystd D) j) ^ 2 := by ring
  linarith

/-- `E[s_y² v | S] = B_S/(ν-1)` (`A3:P` item 3, response scale). -/
def condMeanV {k : ℕ} (n : ℕ) (D : Data n k) (S : Finset (Fin k)) : ℝ := BS D S / (nuPost n - 1)

/-- `Var[s_y² v | S] = B_S²/((ν-1)²(ν-2))` (`A3:P` item 3, response scale). -/
def condVarV {k : ℕ} (n : ℕ) (D : Data n k) (S : Finset (Fin k)) : ℝ :=
  BS D S ^ 2 / ((nuPost n - 1) ^ 2 * (nuPost n - 2))

/-- The bound `A3:hellmean` on `E[d_H² | S, Dₙ]`:
`(Var[v|S] + (E[v|S] - σ²)²)/σ⁴ + (e_n + κ_n (2‖b̄_S - β‖² + 2 E[v|S] n|S|/((n+1) g dm)))/(4σ²)`. -/
def hellMeanBound {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) (g dm Lc σ2 : ℝ)
    (meanX : Fin k → ℝ) (α : ℝ) (β : Fin k → ℝ) : ℝ :=
  (condVarV n D S + (condMeanV n D S - σ2) ^ 2) / σ2 ^ 2
    + (eN D meanX α β + kappaN D meanX Lc * (2 * meanErr D S β
        + 2 * ((S.card : ℝ) * n * condMeanV n D S / (((n : ℝ) + 1) * g * dm)))) / (4 * σ2)

/-- The `v`-integrand obtained after integrating out `θ` (Steps 2–3). -/
def PsiV {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) (g dm Lc σ2 : ℝ)
    (meanX : Fin k → ℝ) (α : ℝ) (β : Fin k → ℝ) (v : ℝ) : ℝ :=
  (sy D ^ 2 / σ2 * v - 1) ^ 2 + (eN D meanX α β + kappaN D meanX Lc * (2 * meanErr D S β)) / (4 * σ2)
    + kappaN D meanX Lc * (2 * (sy D ^ 2 / dm)) / (4 * σ2)
      * ((S.card : ℝ) * ((n : ℝ) * v) / (((n : ℝ) + 1) * g))

lemma bound_alg (sy2 b ν σ2 e κ me card nn g dm : ℝ) (hν1 : ν - 1 ≠ 0) (hν2 : ν - 2 ≠ 0)
    (hσ : σ2 ≠ 0) (hg : g ≠ 0) (hdm : dm ≠ 0) (hn1 : nn + 1 ≠ 0) :
    (sy2 / σ2) ^ 2 * (b ^ 2 / ((ν - 1) * (ν - 2)))
      + (κ * (2 * (sy2 / dm)) / (4 * σ2) * (card * nn / ((nn + 1) * g)) - 2 * (sy2 / σ2)) * (b / (ν - 1))
      + (1 + (e + κ * (2 * me)) / (4 * σ2))
    = ((sy2 * b) ^ 2 / ((ν - 1) ^ 2 * (ν - 2)) + (sy2 * b / (ν - 1) - σ2) ^ 2) / σ2 ^ 2
      + (e + κ * (2 * me + 2 * (card * nn * (sy2 * b / (ν - 1)) / ((nn + 1) * g * dm)))) / (4 * σ2) := by
  field_simp
  ring

lemma PsiV_eq {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) (g dm Lc σ2 : ℝ)
    (meanX : Fin k → ℝ) (α : ℝ) (β : Fin k → ℝ) (v : ℝ) :
    PsiV D S g dm Lc σ2 meanX α β v
      = (sy D ^ 2 / σ2) ^ 2 * v ^ 2
        + (kappaN D meanX Lc * (2 * (sy D ^ 2 / dm)) / (4 * σ2)
            * ((S.card : ℝ) * (n : ℝ) / (((n : ℝ) + 1) * g)) - 2 * (sy D ^ 2 / σ2)) * v
        + (1 + (eN D meanX α β + kappaN D meanX Lc * (2 * meanErr D S β)) / (4 * σ2)) := by
  unfold PsiV
  ring

lemma integrable_PsiV {n k : ℕ} (hn : 4 ≤ n) (D : Data n k) (S : Finset (Fin k)) (g dm Lc σ2 : ℝ)
    (meanX : Fin k → ℝ) (α : ℝ) (β : Fin k → ℝ) :
    Integrable (fun v => PsiV D S g dm Lc σ2 meanX α β v) (igMeasure (nuPost n) (bPost D S)) := by
  have hν := nuPost_gt_two hn
  have hb := bPost_pos (by omega) D S
  have := igMeasure_isProb (ν := nuPost n) (B := bPost D S) (by linarith) hb
  have hi1 := ig_integrable_id hν hb
  have hi2 := ig_integrable_sq hν hb
  have hA : Integrable (fun v : ℝ => (sy D ^ 2 / σ2) ^ 2 * v ^ 2) (igMeasure (nuPost n) (bPost D S)) :=
    hi2.const_mul _
  have hB : Integrable (fun v : ℝ => (kappaN D meanX Lc * (2 * (sy D ^ 2 / dm)) / (4 * σ2)
      * ((S.card : ℝ) * (n : ℝ) / (((n : ℝ) + 1) * g)) - 2 * (sy D ^ 2 / σ2)) * v)
      (igMeasure (nuPost n) (bPost D S)) := hi1.const_mul _
  have hAB : Integrable (fun v : ℝ => (sy D ^ 2 / σ2) ^ 2 * v ^ 2
      + (kappaN D meanX Lc * (2 * (sy D ^ 2 / dm)) / (4 * σ2)
          * ((S.card : ℝ) * (n : ℝ) / (((n : ℝ) + 1) * g)) - 2 * (sy D ^ 2 / σ2)) * v)
      (igMeasure (nuPost n) (bPost D S)) := hA.add hB
  have h : Integrable (fun v : ℝ => (sy D ^ 2 / σ2) ^ 2 * v ^ 2
        + (kappaN D meanX Lc * (2 * (sy D ^ 2 / dm)) / (4 * σ2)
            * ((S.card : ℝ) * (n : ℝ) / (((n : ℝ) + 1) * g)) - 2 * (sy D ^ 2 / σ2)) * v
        + (1 + (eN D meanX α β + kappaN D meanX Lc * (2 * meanErr D S β)) / (4 * σ2)))
      (igMeasure (nuPost n) (bPost D S)) :=
    hAB.add (integrable_const (1 + (eN D meanX α β + kappaN D meanX Lc * (2 * meanErr D S β)) / (4 * σ2)))
  have e : (fun v => PsiV D S g dm Lc σ2 meanX α β v) = fun v : ℝ => (sy D ^ 2 / σ2) ^ 2 * v ^ 2
        + (kappaN D meanX Lc * (2 * (sy D ^ 2 / dm)) / (4 * σ2)
            * ((S.card : ℝ) * (n : ℝ) / (((n : ℝ) + 1) * g)) - 2 * (sy D ^ 2 / σ2)) * v
        + (1 + (eN D meanX α β + kappaN D meanX Lc * (2 * meanErr D S β)) / (4 * σ2)) :=
    funext fun v => PsiV_eq D S g dm Lc σ2 meanX α β v
  rw [e]; exact h

/-- **`A3:hellmean`, exact value of the `v`-integral**: `∫ Ψ dIG(ν, b_S) = hellMeanBound`, by
`ig_moment_one`, `ig_moment_two` (Step 2). -/
theorem integral_PsiV {n k : ℕ} (hn : 4 ≤ n) (D : Data n k) (S : Finset (Fin k)) {g dm σ2 : ℝ}
    (hg : 0 < g) (hdm : 0 < dm) (hσ2 : 0 < σ2) (Lc : ℝ) (meanX : Fin k → ℝ) (α : ℝ)
    (β : Fin k → ℝ) :
    ∫ v, PsiV D S g dm Lc σ2 meanX α β v ∂(igMeasure (nuPost n) (bPost D S))
      = hellMeanBound D S g dm Lc σ2 meanX α β := by
  have hν := nuPost_gt_two hn
  have hb := bPost_pos (by omega) D S
  have := igMeasure_isProb (ν := nuPost n) (B := bPost D S) (by linarith) hb
  have hi1 := ig_integrable_id hν hb
  have hi2 := ig_integrable_sq hν hb
  have hA : Integrable (fun v : ℝ => (sy D ^ 2 / σ2) ^ 2 * v ^ 2) (igMeasure (nuPost n) (bPost D S)) :=
    hi2.const_mul _
  have hB : Integrable (fun v : ℝ => (kappaN D meanX Lc * (2 * (sy D ^ 2 / dm)) / (4 * σ2)
      * ((S.card : ℝ) * (n : ℝ) / (((n : ℝ) + 1) * g)) - 2 * (sy D ^ 2 / σ2)) * v)
      (igMeasure (nuPost n) (bPost D S)) := hi1.const_mul _
  have hAB : Integrable (fun v : ℝ => (sy D ^ 2 / σ2) ^ 2 * v ^ 2
      + (kappaN D meanX Lc * (2 * (sy D ^ 2 / dm)) / (4 * σ2)
          * ((S.card : ℝ) * (n : ℝ) / (((n : ℝ) + 1) * g)) - 2 * (sy D ^ 2 / σ2)) * v)
      (igMeasure (nuPost n) (bPost D S)) := hA.add hB
  rw [integral_congr_ae (ae_of_all _ (PsiV_eq D S g dm Lc σ2 meanX α β)),
    integral_add hAB (integrable_const _), integral_add hA hB, integral_const_mul, integral_const_mul,
    ig_moment_two hν hb, ig_moment_one hν hb]
  simp only [integral_const, probReal_univ, smul_eq_mul, one_mul]
  have hn1 : (n : ℝ) + 1 ≠ 0 := by positivity
  exact bound_alg (sy D ^ 2) (bPost D S) (nuPost n) σ2 (eN D meanX α β) (kappaN D meanX Lc)
    (meanErr D S β) (S.card : ℝ) (n : ℝ) g dm (by linarith) (by linarith) hσ2.ne' hg.ne' hdm.ne' hn1

lemma hellMeanBound_nonneg {n k : ℕ} (hn : 4 ≤ n) (D : Data n k) (S : Finset (Fin k)) {g dm Lc σ2 : ℝ}
    (hg : 0 < g) (hdm : 0 < dm) (hLc : 0 ≤ Lc) (hσ2 : 0 < σ2) (meanX : Fin k → ℝ) (α : ℝ)
    (β : Fin k → ℝ) :
    0 ≤ hellMeanBound D S g dm Lc σ2 meanX α β := by
  have hν := nuPost_gt_two hn
  have hb := bPost_pos (by omega) D S
  have hM : 0 ≤ condMeanV n D S := by
    unfold condMeanV BS
    exact div_nonneg (mul_nonneg (sq_nonneg _) hb.le) (by linarith)
  have hV : 0 ≤ condVarV n D S := by
    unfold condVarV
    exact div_nonneg (sq_nonneg _) (mul_nonneg (sq_nonneg _) (by linarith))
  have he := eN_nonneg D meanX α β
  have hκ := kappaN_nonneg D meanX hLc
  have hme := meanErr_nonneg D S β
  have hden : 0 ≤ ((n : ℝ) + 1) * g * dm := by positivity
  unfold hellMeanBound
  refine add_nonneg (div_nonneg (add_nonneg hV (sq_nonneg _)) (sq_nonneg _))
    (div_nonneg (add_nonneg he (mul_nonneg hκ (add_nonneg (mul_nonneg zero_le_two hme)
      (mul_nonneg zero_le_two (div_nonneg (mul_nonneg (mul_nonneg (Nat.cast_nonneg _)
        (Nat.cast_nonneg _)) hM) hden))))) (by positivity))

/-! ## 7. Markov's inequality on a model slice (`A3:sec-i`, Step 4) -/

lemma PsiV_nonneg {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) {g dm Lc σ2 : ℝ}
    (hg : 0 < g) (hdm : 0 < dm) (hLc : 0 ≤ Lc) (hσ2 : 0 < σ2) (meanX : Fin k → ℝ) (α : ℝ)
    (β : Fin k → ℝ) {v : ℝ} (hv : 0 ≤ v) : 0 ≤ PsiV D S g dm Lc σ2 meanX α β v := by
  have he := eN_nonneg D meanX α β
  have hκ := kappaN_nonneg D meanX hLc
  have hme := meanErr_nonneg D S β
  unfold PsiV
  refine add_nonneg (add_nonneg (sq_nonneg _) (div_nonneg (add_nonneg he
    (mul_nonneg hκ (mul_nonneg zero_le_two hme))) (by positivity))) (mul_nonneg (div_nonneg
      (mul_nonneg hκ (mul_nonneg zero_le_two (div_nonneg (sq_nonneg _) hdm.le))) (by positivity))
      (by positivity))

/-- `∫ ofReal(IG density) · ofReal(Ψ) = ofReal(∫ Ψ dIG)`. -/
lemma lintegral_ig_PsiV {n k : ℕ} (hn : 4 ≤ n) (D : Data n k) (S : Finset (Fin k)) {g dm Lc σ2 : ℝ}
    (hg : 0 < g) (hdm : 0 < dm) (hLc : 0 ≤ Lc) (hσ2 : 0 < σ2) (meanX : Fin k → ℝ) (α : ℝ)
    (β : Fin k → ℝ) :
    ∫⁻ v, ENNReal.ofReal (igDens (nuPost n) (bPost D S) v)
        * ENNReal.ofReal (PsiV D S g dm Lc σ2 meanX α β v)
      = ENNReal.ofReal (∫ v, PsiV D S g dm Lc σ2 meanX α β v ∂(igMeasure (nuPost n) (bPost D S))) := by
  have hnn : 0 ≤ᵐ[igMeasure (nuPost n) (bPost D S)] fun v => PsiV D S g dm Lc σ2 meanX α β v := by
    filter_upwards [ig_ae_pos] with v hv
    exact PsiV_nonneg D S hg hdm hLc hσ2 meanX α β hv.le
  have hm : Measurable fun v => ENNReal.ofReal (PsiV D S g dm Lc σ2 meanX α β v) := by
    refine Measurable.ennreal_ofReal ?_
    unfold PsiV
    fun_prop
  rw [ofReal_integral_eq_lintegral_ofReal (integrable_PsiV hn D S g dm Lc σ2 meanX α β) hnn]
  unfold igMeasure
  rw [lintegral_withDensity_eq_lintegral_mul _ (measurable_igDens _ _).ennreal_ofReal hm]
  rfl

/-- **Markov's inequality on the slice of a model** (eq. `A3:hellmean` and Step 4 of `A3:sec-i`): for every
`ε > 0`, `Π(S, d_H(f, f†) > ε | Dₙ) ≤ ε⁻² E[d_H² | S, Dₙ] Π(S | Dₙ) ≤ ε⁻² · hellMeanBound`, for the
target `f† = Px(dx) φ(y; α + xᵀβ, σ²)`.  It covers `S = ∅` (any `g > 0`, `gram_quad_empty`) and
`S ≠ ∅` with `0 < g ≤ λ_min(G_S)` (`gram_quad_of_le_lambdaMin`). -/
theorem postProb_slice_hellinger_le {n k : ℕ} (hn : 4 ≤ n) (D : Data n k) (hsy : 0 < sy D)
    (S : Finset (Fin k)) {g : ℝ} (hg : 0 < g)
    (hG : ∀ u : S → ℝ, g * (u ⬝ᵥ u) ≤ u ⬝ᵥ gram D S *ᵥ u)
    {dm : ℝ} (hdm : 0 < dm) (hdmS : ∀ j ∈ S, dm ≤ dcol D j ^ 2)
    (Px : Measure (Fin k → ℝ)) (hPx : IsProbabilityMeasure Px)
    (hX : ∀ j, MemLp (fun x : Fin k → ℝ => x j) 2 Px) (meanX : Fin k → ℝ)
    (hmeanX : ∀ j, meanX j = ∫ x, x j ∂Px) {Lc : ℝ} (hLc : 0 ≤ Lc)
    (hL : ∀ u : Fin k → ℝ, ∫ x, (∑ j, (x j - meanX j) * u j) ^ 2 ∂Px ≤ Lc * ∑ j, u j ^ 2)
    (α : ℝ) (β : Fin k → ℝ) {σ2 : ℝ} (hσ2 : 0 < σ2) {ε : ℝ} (hε : 0 < ε) :
    postProb D (fun S' θ v => S' = S ∧
        ε < hellinger Px (fittedMean D S' θ) (sigma2Orig D v) (fun x => α + ∑ j, x j * β j) σ2)
      ≤ hellMeanBound D S g dm Lc σ2 meanX α β / ε ^ 2 := by
  have hn1 : 1 ≤ n := by omega
  have hBnd0 := hellMeanBound_nonneg hn D S hg hdm hLc hσ2 meanX α β
  have hκ := kappaN_nonneg D meanX hLc
  have hK0 : 0 ≤ (eN D meanX α β + kappaN D meanX Lc * (2 * meanErr D S β)) / (4 * σ2) :=
    div_nonneg (add_nonneg (eN_nonneg D meanX α β)
      (mul_nonneg hκ (mul_nonneg zero_le_two (meanErr_nonneg D S β)))) (by positivity)
  have hR : 0 ≤ kappaN D meanX Lc * (2 * (sy D ^ 2 / dm)) / (4 * σ2) :=
    div_nonneg (mul_nonneg hκ (mul_nonneg zero_le_two (div_nonneg (sq_nonneg _) hdm.le))) (by positivity)
  have hπm : 0 ≤ modelPrior D S * mS D S := mul_nonneg (modelPrior_nonneg D S) (mS_pos hn1 D S).le
  have hε2 : 0 ≤ 1 / ε ^ 2 := by positivity
  -- Markov, pointwise in `θ` (for any decidable event that forces `d_H > ε`)
  have hmarkov : ∀ v : ℝ, 0 < v → ∀ θ : S → ℝ, ∀ (P : Prop) (inst : Decidable P),
      (P → ε < hellinger Px (fittedMean D S θ) (sigma2Orig D v) (fun x => α + ∑ j, x j * β j) σ2) →
      @ite _ P inst (ENNReal.ofReal (joint D S θ v)) 0
        ≤ ENNReal.ofReal (1 / ε ^ 2) * ENNReal.ofReal (((sy D ^ 2 / σ2 * v - 1) ^ 2
            + (eN D meanX α β + kappaN D meanX Lc * (2 * meanErr D S β)) / (4 * σ2)
            + kappaN D meanX Lc * (2 * (sy D ^ 2 / dm)) / (4 * σ2)
              * ∑ j : S, (θ j - slabMean n (Aof D S) (ystd D) j) ^ 2) * joint D S θ v) := by
    intro v hv θ P inst hPε
    split_ifs with h
    · have hlt := hPε h
      have hd := draw_hell_sq_le D hsy S θ hv Px hPx hX meanX hmeanX hLc hL α β hσ2 hdm hdmS
      have hjn := joint_nonneg D S θ hv
      have hsq : ε ^ 2 < hellinger Px (fittedMean D S θ) (sigma2Orig D v)
          (fun x => α + ∑ j, x j * β j) σ2 ^ 2 := by
        have h0 := hε.trans hlt
        nlinarith [mul_pos (sub_pos.mpr hlt) (add_pos h0 hε)]
      rw [← ENNReal.ofReal_mul hε2]
      apply ENNReal.ofReal_le_ofReal
      have h1 : 1 ≤ 1 / ε ^ 2 * ((sy D ^ 2 / σ2 * v - 1) ^ 2
            + (eN D meanX α β + kappaN D meanX Lc * (2 * meanErr D S β)) / (4 * σ2)
            + kappaN D meanX Lc * (2 * (sy D ^ 2 / dm)) / (4 * σ2)
              * ∑ j : S, (θ j - slabMean n (Aof D S) (ystd D) j) ^ 2) := by
        rw [div_mul_eq_mul_div, one_mul, le_div_iff₀ (by positivity)]
        linarith
      calc joint D S θ v = 1 * joint D S θ v := (one_mul _).symm
        _ ≤ _ := mul_le_mul_of_nonneg_right h1 hjn
        _ = _ := by ring
    · exact zero_le
  -- the inner (θ) bound, for every `v > 0`
  have hinner : ∀ v : ℝ, 0 < v → ∀ (P : (S → ℝ) → Prop) (inst : ∀ θ, Decidable (P θ)),
      (∀ θ, P θ → ε < hellinger Px (fittedMean D S θ) (sigma2Orig D v)
        (fun x => α + ∑ j, x j * β j) σ2) →
      (∫⁻ θ : S → ℝ, @ite _ (P θ) (inst θ) (ENNReal.ofReal (joint D S θ v)) 0)
        ≤ ENNReal.ofReal (1 / ε ^ 2 * (modelPrior D S * mS D S))
          * (ENNReal.ofReal (igDens (nuPost n) (bPost D S) v)
            * ENNReal.ofReal (PsiV D S g dm Lc σ2 meanX α β v)) := by
    intro v hv P inst hPε
    have hP : 0 ≤ (sy D ^ 2 / σ2 * v - 1) ^ 2
        + (eN D meanX α β + kappaN D meanX Lc * (2 * meanErr D S β)) / (4 * σ2) :=
      add_nonneg (sq_nonneg _) hK0
    calc _ ≤ ∫⁻ θ : S → ℝ, ENNReal.ofReal (1 / ε ^ 2) * ENNReal.ofReal (((sy D ^ 2 / σ2 * v - 1) ^ 2
              + (eN D meanX α β + kappaN D meanX Lc * (2 * meanErr D S β)) / (4 * σ2)
              + kappaN D meanX Lc * (2 * (sy D ^ 2 / dm)) / (4 * σ2)
                * ∑ j : S, (θ j - slabMean n (Aof D S) (ystd D) j) ^ 2) * joint D S θ v) :=
          lintegral_mono fun θ => hmarkov v hv θ (P θ) (inst θ) (hPε θ)
      _ = ENNReal.ofReal (1 / ε ^ 2) * ∫⁻ θ : S → ℝ, ENNReal.ofReal (((sy D ^ 2 / σ2 * v - 1) ^ 2
              + (eN D meanX α β + kappaN D meanX Lc * (2 * meanErr D S β)) / (4 * σ2)
              + kappaN D meanX Lc * (2 * (sy D ^ 2 / dm)) / (4 * σ2)
                * ∑ j : S, (θ j - slabMean n (Aof D S) (ystd D) j) ^ 2) * joint D S θ v) :=
          lintegral_const_mul' _ _ ENNReal.ofReal_ne_top
      _ ≤ ENNReal.ofReal (1 / ε ^ 2) * (ENNReal.ofReal (PsiV D S g dm Lc σ2 meanX α β v)
            * (ENNReal.ofReal (modelPrior D S * mS D S)
              * ENNReal.ofReal (igDens (nuPost n) (bPost D S) v))) :=
          mul_le_mul_right (theta_lintegral_le hn1 D S hv hg hG hP hR) _
      _ = _ := by
          rw [ENNReal.ofReal_mul hε2]
          ring
  -- the slice of the model `S`
  have hslice : SmcBvs.LX.modelMass D S (fun S' θ v => S' = S ∧
        ε < hellinger Px (fittedMean D S' θ) (sigma2Orig D v) (fun x => α + ∑ j, x j * β j) σ2)
      ≤ ENNReal.ofReal (hellMeanBound D S g dm Lc σ2 meanX α β / ε ^ 2)
        * ENNReal.ofReal (modelPrior D S * mS D S) := by
    unfold SmcBvs.LX.modelMass
    calc _ ≤ ∫⁻ v in Set.Ioi (0 : ℝ), ENNReal.ofReal (1 / ε ^ 2 * (modelPrior D S * mS D S))
            * (ENNReal.ofReal (igDens (nuPost n) (bPost D S) v)
              * ENNReal.ofReal (PsiV D S g dm Lc σ2 meanX α β v)) := by
          refine lintegral_mono_ae ?_
          filter_upwards [ae_restrict_mem measurableSet_Ioi] with v hv
          refine hinner v hv _ _ ?_
          intro θ h
          exact h.2
      _ = ENNReal.ofReal (1 / ε ^ 2 * (modelPrior D S * mS D S))
            * ∫⁻ v in Set.Ioi (0 : ℝ), ENNReal.ofReal (igDens (nuPost n) (bPost D S) v)
              * ENNReal.ofReal (PsiV D S g dm Lc σ2 meanX α β v) :=
          lintegral_const_mul' _ _ ENNReal.ofReal_ne_top
      _ ≤ ENNReal.ofReal (1 / ε ^ 2 * (modelPrior D S * mS D S))
            * ∫⁻ v, ENNReal.ofReal (igDens (nuPost n) (bPost D S) v)
              * ENNReal.ofReal (PsiV D S g dm Lc σ2 meanX α β v) :=
          mul_le_mul_right (setLIntegral_le_lintegral _ _) _
      _ = _ := by
          rw [lintegral_ig_PsiV hn D S hg hdm hLc hσ2 meanX α β,
            integral_PsiV hn D S hg hdm hσ2 Lc meanX α β,
            ← ENNReal.ofReal_mul (mul_nonneg hε2 hπm),
            ← ENNReal.ofReal_mul (div_nonneg hBnd0 (sq_nonneg ε))]
          congr 1
          ring
  -- sum over the models
  have hnum : postNum D (fun S' θ v => S' = S ∧
        ε < hellinger Px (fittedMean D S' θ) (sigma2Orig D v) (fun x => α + ∑ j, x j * β j) σ2)
      ≤ ENNReal.ofReal (hellMeanBound D S g dm Lc σ2 meanX α β / ε ^ 2)
        * postNum D (fun _ _ _ => True) := by
    rw [SmcBvs.LX.postNum_eq_sum]
    by_cases hS : S ∈ Omega D
    · have hzero : ∀ S' ∈ Omega D, S' ≠ S → SmcBvs.LX.modelMass D S' (fun S' θ v => S' = S ∧
          ε < hellinger Px (fittedMean D S' θ) (sigma2Orig D v) (fun x => α + ∑ j, x j * β j) σ2) = 0 := by
        intro S' _ hne
        unfold SmcBvs.LX.modelMass
        simp [hne]
      rw [Finset.sum_eq_single_of_mem S hS hzero]
      refine hslice.trans (mul_le_mul_right ?_ _)
      rw [postNum_univ_eq hn1 D]
      exact Finset.single_le_sum (f := fun S => ENNReal.ofReal (modelPrior D S * mS D S))
        (fun _ _ => bot_le) hS
    · have hzero : ∀ S' ∈ Omega D, SmcBvs.LX.modelMass D S' (fun S' θ v => S' = S ∧
          ε < hellinger Px (fittedMean D S' θ) (sigma2Orig D v) (fun x => α + ∑ j, x j * β j) σ2) = 0 := by
        intro S' hS'
        have hne : S' ≠ S := fun h => hS (h ▸ hS')
        unfold SmcBvs.LX.modelMass
        simp [hne]
      rw [Finset.sum_eq_zero hzero]
      exact zero_le
  unfold postProb
  have hdiv := ENNReal.div_le_of_le_mul hnum
  have h := ENNReal.toReal_mono ENNReal.ofReal_ne_top hdiv
  rwa [ENNReal.toReal_ofReal (div_nonneg hBnd0 (sq_nonneg ε))] at h

/-! ## 8. The design condition `G_S ⪰ g I`, and the formula for `b̄_S` -/

/-- For `S = ∅` the condition `G_S ⪰ g I` holds for every `g`. -/
lemma gram_quad_empty {n k : ℕ} (D : Data n k) (g : ℝ) :
    ∀ u : (∅ : Finset (Fin k)) → ℝ, g * (u ⬝ᵥ u) ≤ u ⬝ᵥ gram D ∅ *ᵥ u := by
  intro u
  simp

/-- For `S ≠ ∅`, `0 < g ≤ λ_min(G_S)` gives `G_S ⪰ g I`. -/
lemma gram_quad_of_le_lambdaMin {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) (hS : S.Nonempty)
    {g : ℝ} (hgl : g ≤ lambdaMin (gram D S)) :
    ∀ u : S → ℝ, g * (u ⬝ᵥ u) ≤ u ⬝ᵥ gram D S *ᵥ u := by
  have : Nonempty S := hS.to_subtype
  rw [gram_eq_Aof] at hgl ⊢
  exact (le_lambdaMin_iff (isHermitian_gram _) g).mp hgl

/-- `Σ̂_S`, the sample covariance of the raw columns in `S` (divisor `n - 1`). -/
def hatSigmaS {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) : Matrix S S ℝ :=
  Matrix.of fun j l => (∑ i, (xcol D j i - xbar D j) * (xcol D l i - xbar D l)) / ((n : ℝ) - 1)

/-- `ĉ_{Sy}`, the sample covariance of the raw columns in `S` with the raw response. -/
def hatCSy {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) : S → ℝ :=
  fun j => (∑ i, (xcol D j i - xbar D j) * (yraw D i - ybar D)) / ((n : ℝ) - 1)

/-- `Σ̂_S + D̂_S²/((n+1)(n-1))`, with `D̂_S = diag(d_j)` the sample standard deviations. -/
def KS {n k : ℕ} (D : Data n k) (S : Finset (Fin k)) : Matrix S S ℝ :=
  hatSigmaS D S + (1 / (((n : ℝ) + 1) * ((n : ℝ) - 1))) • Matrix.diagonal (fun j : S => dcol D j ^ 2)

/-- `(Σ̂_S + D̂_S²/((n+1)(n-1))) D̂_S⁻¹ w = D̂_S H_S w / ((n+1)(n-1))`, coordinatewise. -/
lemma KS_mulVec_div {n k : ℕ} (hn : 2 ≤ n) (D : Data n k) (S : Finset (Fin k))
    (hd : ∀ j ∈ S, 0 < dcol D j) (w : S → ℝ) (j : S) :
    (KS D S *ᵥ fun l => w l / dcol D l) j
      = 1 / (((n : ℝ) + 1) * ((n : ℝ) - 1)) * dcol D j * (Hmat n (Aof D S) *ᵥ w) j := by
  have h2 : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hn1 : (n : ℝ) - 1 ≠ 0 := by linarith
  have hn2 : (n : ℝ) + 1 ≠ 0 := by linarith
  have hdj : dcol D j ≠ 0 := (hd j j.2).ne'
  unfold KS Hmat
  rw [Matrix.add_mulVec, Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec]
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.mulVec_diagonal]
  simp only [Matrix.mulVec, dotProduct, Matrix.mul_apply, Matrix.transpose_apply, Aof,
    Matrix.of_apply, Xstd, hatSigmaS]
  rw [mul_add, Finset.mul_sum, Finset.mul_sum]
  congr 1
  · refine Finset.sum_congr rfl fun l _ => ?_
    have hdl : dcol D l ≠ 0 := (hd l l.2).ne'
    rw [Finset.sum_div, Finset.sum_mul, Finset.sum_mul, Finset.mul_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    field_simp
  · field_simp

lemma Hmat_mulVec_slabMean {n : ℕ} {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ]
    (A : Matrix ι κ ℝ) (Y : ι → ℝ) :
    Hmat n A *ᵥ slabMean n A Y = (n : ℝ) • (Aᵀ *ᵥ Y) := by
  classical
  unfold slabMean
  rw [Matrix.mulVec_smul, Matrix.mulVec_mulVec,
    Matrix.mul_nonsing_inv _ ((Matrix.isUnit_iff_isUnit_det _).mp (posDef_Hmat n A).isUnit),
    Matrix.one_mulVec]

/-- **The formula for `b̄_S`, linear-system form**: `(Σ̂_S + D̂_S²/((n+1)(n-1))) b̄_S = n/(n+1) ĉ_{Sy}`. -/
theorem KS_mulVec_betaBar {n k : ℕ} (hn : 4 ≤ n) (D : Data n k) (hsy : 0 < sy D)
    (S : Finset (Fin k)) (hd : ∀ j ∈ S, 0 < dcol D j) :
    KS D S *ᵥ (fun j : S => betaBar D S j) = ((n : ℝ) / ((n : ℝ) + 1)) • hatCSy D S := by
  have h4 : (4 : ℝ) ≤ n := by exact_mod_cast hn
  have hn1 : (n : ℝ) - 1 ≠ 0 := by linarith
  have hn2 : (n : ℝ) + 1 ≠ 0 := by linarith
  have hsy0 : sy D ≠ 0 := hsy.ne'
  have hb : (fun j : S => betaBar D S j)
      = fun l => (sy D • slabMean n (Aof D S) (ystd D)) l / dcol D l := by
    funext l
    simp only [betaBar, l.2, ↓reduceDIte, Pi.smul_apply, smul_eq_mul, Subtype.coe_eta]
  funext j
  have hdj : dcol D j ≠ 0 := (hd j j.2).ne'
  rw [hb, KS_mulVec_div (by omega) D S hd, Matrix.mulVec_smul, Hmat_mulVec_slabMean]
  simp only [Pi.smul_apply, smul_eq_mul, Matrix.mulVec, dotProduct, Matrix.transpose_apply, Aof,
    Matrix.of_apply, Xstd, ystd, hatCSy]
  rw [Finset.mul_sum, Finset.mul_sum, Finset.mul_sum, Finset.sum_div, Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  field_simp

/-- `Σ̂_S + D̂_S²/((n+1)(n-1))` is invertible (it equals `D̂_S H_S D̂_S/((n+1)(n-1))`, `H_S ≻ 0`). -/
theorem KS_det_ne_zero {n k : ℕ} (hn : 2 ≤ n) (D : Data n k) (S : Finset (Fin k))
    (hd : ∀ j ∈ S, 0 < dcol D j) : (KS D S).det ≠ 0 := by
  have h2 : (2 : ℝ) ≤ n := by exact_mod_cast hn
  have hn1 : (n : ℝ) - 1 ≠ 0 := by linarith
  have hn2 : (n : ℝ) + 1 ≠ 0 := by linarith
  intro h0
  obtain ⟨z, hz0, hz⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h0
  have hzw : z = fun l : S => dcol D l * z l / dcol D l := by
    funext l
    rw [eq_div_iff (hd l l.2).ne']
    ring
  have hHw : Hmat n (Aof D S) *ᵥ (fun l : S => dcol D l * z l) = 0 := by
    funext j
    have h1 : (KS D S *ᵥ fun l : S => dcol D l * z l / dcol D l) j
        = 1 / (((n : ℝ) + 1) * ((n : ℝ) - 1)) * dcol D j
          * (Hmat n (Aof D S) *ᵥ fun l : S => dcol D l * z l) j :=
      KS_mulVec_div hn D S hd (fun l : S => dcol D l * z l) j
    rw [← hzw, hz] at h1
    have hc : 1 / (((n : ℝ) + 1) * ((n : ℝ) - 1)) * dcol D j ≠ 0 :=
      mul_ne_zero (one_div_ne_zero (mul_ne_zero hn2 hn1)) (hd j j.2).ne'
    simp only [Pi.zero_apply] at h1 ⊢
    exact (mul_eq_zero.mp h1.symm).resolve_left hc
  have hw0 : (fun l : S => dcol D l * z l) = 0 := by
    by_contra hne
    have hpos := (posDef_Hmat n (Aof D S)).dotProduct_mulVec_pos hne
    rw [star_trivial, hHw, dotProduct_zero] at hpos
    exact lt_irrefl _ hpos
  apply hz0
  funext l
  have h := congrFun hw0 l
  simp only [Pi.zero_apply] at h
  exact (mul_eq_zero.mp h).resolve_left (hd l l.2).ne'

/-- **The formula for `b̄_S`** (proof of (i)): for `n ≥ 4`, `s_y > 0` and `d_j > 0` on `S`,
`b̄_S = n/(n+1) · (Σ̂_S + D̂_S²/((n+1)(n-1)))⁻¹ ĉ_{Sy}`. -/
theorem betaBar_eq {n k : ℕ} (hn : 4 ≤ n) (D : Data n k) (hsy : 0 < sy D) (S : Finset (Fin k))
    (hd : ∀ j ∈ S, 0 < dcol D j) :
    (fun j : S => betaBar D S j) = ((n : ℝ) / ((n : ℝ) + 1)) • ((KS D S)⁻¹ *ᵥ hatCSy D S) := by
  have hu : IsUnit (KS D S).det := isUnit_iff_ne_zero.mpr (KS_det_ne_zero (by omega) D S hd)
  calc (fun j : S => betaBar D S j)
      = (KS D S)⁻¹ *ᵥ (KS D S *ᵥ fun j : S => betaBar D S j) := by
        rw [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul _ hu, Matrix.one_mulVec]
    _ = _ := by rw [KS_mulVec_betaBar hn D hsy S hd, Matrix.mulVec_smul]

end SmcBvs.ThmM
