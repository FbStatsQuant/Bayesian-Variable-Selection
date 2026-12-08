import SmcBvs.Dist.Transfer.Ghost

/-!
# Lemma T, deterministic extension (T.md §T.4 Steps 2–4)

For a fixed sample `X`: if the transfer inequality holds for the rational level sets
`{|a + uᵀx| > r}` (`a ∈ ℚ`, `u ∈ ℚ^P`, `r ∈ ℚ`, `r > 0`), then it holds for the truncated losses
`min{1, (a + uᵀx)²/c}` for all real `a`, `u` (same support bound) and all `c > 0`.
Steps: real thresholds (`step2`), layer cake (`step3`), real `(a, u)` (`step4`).
-/

noncomputable section
open scoped BigOperators ENNReal Topology
open MeasureTheory Filter

namespace SmcBvs.Transfer

/-- `min{1, (a + uᵀx)²/c}`: the same expression as `SmcBvs.gLoss`. -/
def gl {P : ℕ} (a : ℝ) (u : Fin P → ℝ) (c : ℝ) (x : Fin P → ℝ) : ℝ :=
  min 1 ((a + u ⬝ᵥ x) ^ 2 / c)

/-- The level set `{x | r < |a + uᵀx|}`. -/
def lvl {P : ℕ} (a : ℝ) (u : Fin P → ℝ) (r : ℝ) : Set (Fin P → ℝ) :=
  {x | r < |a + u ⬝ᵥ x|}

theorem continuous_dot {P : ℕ} (u : Fin P → ℝ) : Continuous fun x : Fin P → ℝ => u ⬝ᵥ x := by
  unfold dotProduct; fun_prop

theorem measurableSet_lvl {P : ℕ} (a : ℝ) (u : Fin P → ℝ) (r : ℝ) : MeasurableSet (lvl a u r) :=
  measurableSet_lt measurable_const
    ((continuous_const.add (continuous_dot u)).abs.measurable)

theorem continuous_gl {P : ℕ} (a : ℝ) (u : Fin P → ℝ) (c : ℝ) : Continuous (gl a u c) := by
  unfold gl
  have := continuous_dot u
  fun_prop

theorem gl_nonneg {P : ℕ} (a : ℝ) (u : Fin P → ℝ) {c : ℝ} (hc : 0 < c) (x : Fin P → ℝ) :
    0 ≤ gl a u c x := by
  unfold gl
  exact le_min zero_le_one (by positivity)

theorem gl_le_one {P : ℕ} (a : ℝ) (u : Fin P → ℝ) (c : ℝ) (x : Fin P → ℝ) : gl a u c x ≤ 1 :=
  min_le_left _ _

/-- A rational sequence strictly above `x`, converging to `x`. -/
theorem rat_seq_above (x : ℝ) : ∃ q : ℕ → ℚ, (∀ k, x < q k) ∧
    Tendsto (fun k => (q k : ℝ)) atTop (𝓝 x) := by
  have h : ∀ k : ℕ, ∃ q : ℚ, x < q ∧ (q : ℝ) < x + 1 / (k + 1) := fun k =>
    exists_rat_btwn (by have : (0 : ℝ) < 1 / (k + 1) := by positivity
                        linarith)
  choose q hq1 hq2 using h
  refine ⟨q, hq1, ?_⟩
  have hup : Tendsto (fun k : ℕ => x + 1 / ((k : ℝ) + 1)) atTop (𝓝 x) := by
    have := (tendsto_const_nhds (x := x) (f := (atTop : Filter ℕ))).add
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
    simpa using this
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hup
    (fun k => (hq1 k).le) (fun k => (hq2 k).le)

/-- Passing a transfer inequality to the pointwise limit of bounded functions. -/
theorem limit_ineq {E : Type*} [MeasurableSpace E] (ν : Measure E) [IsProbabilityMeasure ν]
    {n : ℕ} (X : Fin n → E) {f : ℕ → E → ℝ} {g : E → ℝ} (η2 : ℝ)
    (hfm : ∀ k, Measurable (f k)) (hb : ∀ k x, |f k x| ≤ 1)
    (hlim : ∀ x, Tendsto (fun k => f k x) atTop (𝓝 (g x)))
    (h : ∀ k, ∫ x, f k x ∂ν ≤ 2 * ((∑ i, f k (X i)) / n) + η2) :
    ∫ x, g x ∂ν ≤ 2 * ((∑ i, g (X i)) / n) + η2 := by
  have h1 : Tendsto (fun k => ∫ x, f k x ∂ν) atTop (𝓝 (∫ x, g x ∂ν)) := by
    refine tendsto_integral_of_dominated_convergence (fun _ => 1) (fun k => (hfm k).aestronglyMeasurable)
      (integrable_const _) (fun k => Filter.Eventually.of_forall fun x => ?_)
      (Filter.Eventually.of_forall hlim)
    simpa using hb k x
  have h2 : Tendsto (fun k => 2 * ((∑ i, f k (X i)) / n) + η2) atTop
      (𝓝 (2 * ((∑ i, g (X i)) / n) + η2)) := by
    have : Tendsto (fun k => ∑ i, f k (X i)) atTop (𝓝 (∑ i, g (X i))) :=
      tendsto_finsetSum _ fun i _ => hlim (X i)
    exact ((this.div_const _).const_mul 2).add_const _
  exact le_of_tendsto_of_tendsto' h1 h2 h

/-- Step 2: all real thresholds. -/
theorem step2 {P n : ℕ} (ν : Measure (Fin P → ℝ)) [IsProbabilityMeasure ν]
    (X : Fin n → Fin P → ℝ) (η2 : ℝ) (a : ℝ) (u : Fin P → ℝ)
    (H : ∀ r : ℚ, 0 < (r : ℝ) → ν.real (lvl a u r) ≤ 2 * (cnt (lvl a u r) X / n) + η2)
    {r : ℝ} (hr : 0 < r) :
    ν.real (lvl a u r) ≤ 2 * (cnt (lvl a u r) X / n) + η2 := by
  obtain ⟨q, hq1, hq2⟩ := rat_seq_above r
  have hmain := limit_ineq ν X η2 (f := fun k => (lvl a u (q k)).indicator (fun _ => (1 : ℝ)))
    (g := (lvl a u r).indicator (fun _ => (1 : ℝ)))
    (fun k => measurable_const.indicator (measurableSet_lvl _ _ _))
    (fun k x => by by_cases hx : x ∈ lvl a u (q k) <;> simp [hx])
    (fun x => ?_) (fun k => ?_)
  · rw [integral_indicator_const _ (measurableSet_lvl _ _ _), smul_eq_mul, mul_one] at hmain
    exact hmain
  · by_cases hx : r < |a + u ⬝ᵥ x|
    · have hev : ∀ᶠ k in atTop, (q k : ℝ) < |a + u ⬝ᵥ x| :=
        (hq2.eventually (gt_mem_nhds hx))
      have hx' : x ∈ lvl a u r := hx
      rw [Set.indicator_of_mem hx']
      refine tendsto_const_nhds.congr' ?_
      filter_upwards [hev] with k hk
      rw [Set.indicator_of_mem (show x ∈ lvl a u (q k) from hk)]
    · have hx' : x ∉ lvl a u r := hx
      rw [Set.indicator_of_notMem hx']
      have : ∀ k, x ∉ lvl a u (q k) := fun k hk =>
        hx (lt_trans (hq1 k) hk)
      exact tendsto_const_nhds.congr fun k => (Set.indicator_of_notMem (this k) _).symm
  · have hqpos : 0 < ((q k : ℚ) : ℝ) := lt_trans hr (hq1 k)
    have := H (q k) hqpos
    rw [integral_indicator_const _ (measurableSet_lvl _ _ _), smul_eq_mul, mul_one]
    exact this

/-! ### Step 3: layer cake -/

/-- The empirical probability measure `n⁻¹ ∑ᵢ δ_{xᵢ}`. -/
def empM {E : Type*} [MeasurableSpace E] {n : ℕ} (X : Fin n → E) : Measure E :=
  ((n : ℝ≥0∞)⁻¹) • ∑ i, Measure.dirac (X i)

theorem empM_apply {E : Type*} [MeasurableSpace E] {n : ℕ} (hn : 0 < n) (X : Fin n → E)
    {S : Set E} (hS : MeasurableSet S) :
    empM X S = ENNReal.ofReal (cnt S X / n) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  unfold empM cnt
  rw [Measure.smul_apply, Measure.coe_finset_sum, Finset.sum_apply]
  simp only [Measure.dirac_apply' _ hS]
  rw [ENNReal.ofReal_div_of_pos hn', ENNReal.ofReal_sum_of_nonneg (fun i _ =>
    Set.indicator_nonneg (fun _ _ => zero_le_one) _), ENNReal.ofReal_natCast, smul_eq_mul,
    ENNReal.div_eq_inv_mul]
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  by_cases h : X i ∈ S <;> simp [h]

theorem empM_lintegral {E : Type*} [MeasurableSpace E] {n : ℕ} (hn : 0 < n) (X : Fin n → E)
    {g : E → ℝ} (hgm : Measurable g) (hg0 : ∀ x, 0 ≤ g x) :
    ∫⁻ x, ENNReal.ofReal (g x) ∂(empM X) = ENNReal.ofReal ((∑ i, g (X i)) / n) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  unfold empM
  rw [lintegral_smul_measure, lintegral_finset_sum_measure]
  have hd : ∀ i, ∫⁻ x, ENNReal.ofReal (g x) ∂(Measure.dirac (X i)) = ENNReal.ofReal (g (X i)) :=
    fun i => lintegral_dirac' (X i) (ENNReal.measurable_ofReal.comp hgm)
  simp only [hd]
  rw [ENNReal.ofReal_div_of_pos hn', ENNReal.ofReal_sum_of_nonneg (fun i _ => hg0 _),
    ENNReal.ofReal_natCast, ENNReal.div_eq_inv_mul, smul_eq_mul]

theorem isFiniteMeasure_empM {E : Type*} [MeasurableSpace E] {n : ℕ} (hn : 0 < n)
    (X : Fin n → E) : IsFiniteMeasure (empM X) :=
  ⟨by rw [empM_apply hn X MeasurableSet.univ]; exact ENNReal.ofReal_lt_top⟩

theorem level_set_eq {P : ℕ} (a : ℝ) (u : Fin P → ℝ) {c : ℝ} (hc : 0 < c) {t : ℝ} (ht : 0 < t)
    (ht1 : t < 1) : {x : Fin P → ℝ | t < gl a u c x} = lvl a u (Real.sqrt (t * c)) := by
  ext x
  simp only [Set.mem_setOf_eq, lvl, gl, lt_min_iff]
  have hs : 0 < Real.sqrt (t * c) := Real.sqrt_pos.mpr (by positivity)
  constructor
  · rintro ⟨_, h⟩
    rw [lt_div_iff₀ hc] at h
    have h2 : t * c < |a + u ⬝ᵥ x| ^ 2 := by rwa [sq_abs]
    have := Real.sqrt_lt_sqrt (by positivity) h2
    rwa [Real.sqrt_sq (abs_nonneg _)] at this
  · intro h
    refine ⟨ht1, ?_⟩
    rw [lt_div_iff₀ hc, ← sq_abs]
    have : Real.sqrt (t * c) ^ 2 < |a + u ⬝ᵥ x| ^ 2 := by
      exact pow_lt_pow_left₀ h hs.le (by norm_num)
    rwa [Real.sq_sqrt (by positivity)] at this

/-- Step 3: layer cake. -/
theorem step3 {P n : ℕ} (hn : 0 < n) (ν : Measure (Fin P → ℝ)) [IsProbabilityMeasure ν]
    (X : Fin n → Fin P → ℝ) {η2 : ℝ} (hη : 0 ≤ η2) (a : ℝ) (u : Fin P → ℝ)
    (H : ∀ r : ℝ, 0 < r → ν.real (lvl a u r) ≤ 2 * (cnt (lvl a u r) X / n) + η2)
    {c : ℝ} (hc : 0 < c) :
    ∫ x, gl a u c x ∂ν ≤ 2 * ((∑ i, gl a u c (X i)) / n) + η2 := by
  set g := gl a u c with hg
  have hgm : Measurable g := (continuous_gl a u c).measurable
  have hg0 : ∀ x, 0 ≤ g x := gl_nonneg a u hc
  haveI := isFiniteMeasure_empM hn X
  set ρ := empM X with hρ
  have hint : Integrable g ν :=
    Integrable.of_bound hgm.aestronglyMeasurable 1 (Filter.Eventually.of_forall fun x => by
      rw [Real.norm_of_nonneg (hg0 x)]; exact gl_le_one a u c x)
  have hnn : 0 ≤ᵐ[ν] g := Filter.Eventually.of_forall hg0
  have hnnρ : 0 ≤ᵐ[ρ] g := Filter.Eventually.of_forall hg0
  have hL : ENNReal.ofReal (∫ x, g x ∂ν) = ∫⁻ t in Set.Ioi (0 : ℝ), ν {x | t < g x} := by
    rw [ofReal_integral_eq_lintegral_ofReal hint hnn,
      lintegral_eq_lintegral_meas_lt ν hnn hgm.aemeasurable]
  have hR : ∫⁻ t in Set.Ioi (0 : ℝ), ρ {x | t < g x} = ENNReal.ofReal ((∑ i, g (X i)) / n) := by
    rw [← lintegral_eq_lintegral_meas_lt ρ hnnρ hgm.aemeasurable, empM_lintegral hn X hgm hg0]
  have hsum0 : 0 ≤ (∑ i, g (X i)) / n := div_nonneg (Finset.sum_nonneg fun i _ => hg0 _) (by positivity)
  have hpoint : ∀ t ∈ Set.Ioi (0 : ℝ), ν {x | t < g x} ≤
      2 * ρ {x | t < g x} + (Set.Iio (1 : ℝ)).indicator (fun _ => ENNReal.ofReal η2) t := by
    intro t ht
    have ht0 : 0 < t := ht
    rcases lt_or_ge t 1 with h1 | h1
    · rw [Set.indicator_of_mem (show t ∈ Set.Iio (1 : ℝ) from h1), hg, level_set_eq a u hc ht0 h1,
        empM_apply hn X (measurableSet_lvl _ _ _), ← ofReal_measureReal]
      have h := H (Real.sqrt (t * c)) (Real.sqrt_pos.mpr (by positivity))
      have hcn : 0 ≤ cnt (lvl a u (Real.sqrt (t * c))) X / n :=
        div_nonneg (cnt_nonneg _ _) (by positivity)
      calc ENNReal.ofReal (ν.real (lvl a u (Real.sqrt (t * c))))
          ≤ ENNReal.ofReal (2 * (cnt (lvl a u (Real.sqrt (t * c))) X / n) + η2) :=
            ENNReal.ofReal_le_ofReal h
        _ = 2 * ENNReal.ofReal (cnt (lvl a u (Real.sqrt (t * c))) X / n) + ENNReal.ofReal η2 := by
            rw [ENNReal.ofReal_add (by positivity) hη, ENNReal.ofReal_mul (by norm_num)]
            simp
    · have : {x | t < g x} = ∅ := by
        ext x
        simp only [Set.mem_setOf_eq, Set.mem_empty_iff_false, iff_false, not_lt]
        exact (gl_le_one a u c x).trans h1
      rw [this]; simp
  have hbound : ∫⁻ t in Set.Ioi (0 : ℝ), ν {x | t < g x}
      ≤ 2 * (∫⁻ t in Set.Ioi (0 : ℝ), ρ {x | t < g x}) + ENNReal.ofReal η2 := by
    have hind : ∫⁻ t in Set.Ioi (0 : ℝ), (Set.Iio (1 : ℝ)).indicator (fun _ => ENNReal.ofReal η2) t
        = ENNReal.ofReal η2 := by
      rw [lintegral_indicator measurableSet_Iio, setLIntegral_const,
        Measure.restrict_apply measurableSet_Iio]
      have : Set.Iio (1 : ℝ) ∩ Set.Ioi 0 = Set.Ioo 0 1 := by
        ext x; simp [and_comm]
      rw [this, Real.volume_Ioo]; simp
    calc ∫⁻ t in Set.Ioi (0 : ℝ), ν {x | t < g x}
        ≤ ∫⁻ t in Set.Ioi (0 : ℝ), (2 * ρ {x | t < g x} +
            (Set.Iio (1 : ℝ)).indicator (fun _ => ENNReal.ofReal η2) t) :=
          setLIntegral_mono' measurableSet_Ioi hpoint
      _ = (∫⁻ t in Set.Ioi (0 : ℝ), 2 * ρ {x | t < g x}) +
            ∫⁻ t in Set.Ioi (0 : ℝ), (Set.Iio (1 : ℝ)).indicator (fun _ => ENNReal.ofReal η2) t :=
          lintegral_add_right _ (measurable_const.indicator measurableSet_Iio)
      _ = _ := by
          rw [hind, lintegral_const_mul' _ _ (by norm_num)]
  rw [← hL, hR] at hbound
  have : ENNReal.ofReal (∫ x, g x ∂ν) ≤ ENNReal.ofReal (2 * ((∑ i, g (X i)) / n) + η2) := by
    refine hbound.trans (le_of_eq ?_)
    rw [ENNReal.ofReal_add (by positivity) hη, ENNReal.ofReal_mul (by norm_num)]
    simp
  exact (ENNReal.ofReal_le_ofReal_iff (by positivity)).mp this

/-- Step 4: all real `(a, u)`. -/
theorem step4 {P n : ℕ} (ν : Measure (Fin P → ℝ)) [IsProbabilityMeasure ν]
    (X : Fin n → Fin P → ℝ) (η2 : ℝ) (d : ℕ) {c : ℝ} (hc : 0 < c)
    (H : ∀ (a : ℝ) (u : Fin P → ℝ), (∃ aq : ℚ, (aq : ℝ) = a) → (∀ j, ∃ q : ℚ, (q : ℝ) = u j) →
      (Finset.univ.filter fun j => u j ≠ 0).card ≤ d →
      ∫ x, gl a u c x ∂ν ≤ 2 * ((∑ i, gl a u c (X i)) / n) + η2)
    (a : ℝ) (u : Fin P → ℝ) (hu : (Finset.univ.filter fun j => u j ≠ 0).card ≤ d) :
    ∫ x, gl a u c x ∂ν ≤ 2 * ((∑ i, gl a u c (X i)) / n) + η2 := by
  obtain ⟨aq, haq1, haq2⟩ := rat_seq_above a
  have hex : ∀ j, ∃ q : ℕ → ℚ, (u j = 0 → ∀ k, q k = 0) ∧
      Tendsto (fun k => (q k : ℝ)) atTop (𝓝 (u j)) := by
    intro j
    by_cases hj : u j = 0
    · exact ⟨fun _ => 0, fun _ _ => rfl, by simp [hj]⟩
    · obtain ⟨q, _, hq⟩ := rat_seq_above (u j)
      exact ⟨q, fun h => absurd h hj, hq⟩
  choose uq huq0 huq using hex
  refine limit_ineq ν X η2 (f := fun k => gl (aq k : ℝ) (fun j => (uq j k : ℝ)) c) (g := gl a u c)
    (fun k => (continuous_gl _ _ _).measurable)
    (fun k x => by rw [abs_of_nonneg (gl_nonneg _ _ hc x)]; exact gl_le_one _ _ _ x)
    (fun x => ?_) (fun k => ?_)
  · have hs : Tendsto (fun k => (aq k : ℝ) + (fun j => (uq j k : ℝ)) ⬝ᵥ x) atTop
        (𝓝 (a + u ⬝ᵥ x)) := by
      refine haq2.add ?_
      unfold dotProduct
      exact tendsto_finsetSum _ fun j _ => (huq j).mul_const (x j)
    have hc2 : Continuous fun s : ℝ => min 1 (s ^ 2 / c) := by fun_prop
    exact (hc2.tendsto _).comp hs
  · refine H _ _ ⟨aq k, rfl⟩ (fun j => ⟨uq j k, rfl⟩) ?_
    refine le_trans (Finset.card_le_card ?_) hu
    intro j hj
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hj ⊢
    intro h0
    exact hj (by simp [huq0 j h0 k])

/-- Steps 2–4 together: rational level sets control all truncated losses. -/
theorem good_of_rational {P n d : ℕ} (hn : 0 < n) (ν : Measure (Fin P → ℝ))
    [IsProbabilityMeasure ν] (X : Fin n → Fin P → ℝ) {η2 : ℝ} (hη : 0 ≤ η2)
    (H0 : ∀ (a : ℚ) (u : Fin P → ℚ) (r : ℚ), 0 < (r : ℝ) →
      (Finset.univ.filter fun j => ((u j : ℚ) : ℝ) ≠ 0).card ≤ d →
      ν.real (lvl (a : ℝ) (fun j => ((u j : ℚ) : ℝ)) (r : ℝ))
        ≤ 2 * (cnt (lvl (a : ℝ) (fun j => ((u j : ℚ) : ℝ)) (r : ℝ)) X / n) + η2) :
    ∀ (a c : ℝ) (u : Fin P → ℝ), 0 < c → (Finset.univ.filter fun j => u j ≠ 0).card ≤ d →
      ∫ x, gl a u c x ∂ν ≤ 2 * ((∑ i, gl a u c (X i)) / n) + η2 := by
  intro a c u hc hu
  refine step4 ν X η2 d hc ?_ a u hu
  intro a' u' ha' hu'q hsupp
  obtain ⟨aq, haq⟩ := ha'
  choose uq huq using hu'q
  have hu'eq : u' = fun j => (uq j : ℝ) := funext fun j => (huq j).symm
  subst haq
  subst hu'eq
  refine step3 hn ν X hη _ _ ?_ hc
  intro r hr
  refine step2 ν X η2 _ _ ?_ hr
  intro q hq
  exact H0 aq uq q hq hsupp

end SmcBvs.Transfer
