import Mathlib

/-!
# Sub-exponential Chernoff / Bernstein (replaces the old axiom P3; proved)

Sub-Gaussian ⇒ `ζ² - 1` sub-exponential; two-sided Chernoff bounds for i.i.d. sums of squares via
the (extended-real) mgf; used by L-DES (`Design/B1.lean`, B2-core).

Conventions. A *sub-Gaussian mgf bound* is `SubG Y μ v`: `∫⁻ ofReal (exp (t Y)) ≤ ofReal (exp (v t²/2))`
for all real `t` (this is `(SG₁)` of `B1.md` with `v = K²`; the extended-real form carries its own
integrability).  I.i.d. copies are the coordinates of `Measure.pi (fun _ : Fin n => ν)`; every
probability statement is an inequality for the (outer) measure of a set `{ω | …}`.

Contents (sources `Theory_work/Wave3/W3-DIST/work/E_bridges/B1.md`, `B2core.md`).
* `chernoff_ge`, `pi_lintegral_exp_sum`, `pi_chernoff_ge/le`: Chernoff for i.i.d. sums.
* `SubG.tail_abs` = B1.0 (i); `SubG.lintegral_pow_le` = B1.0 (ii); `SubG.lintegral_sq_le` = B1.0 (iii).
* `lintegral_exp_sq_le` (series step) / `lintegral_exp_neg_sq_le`; `B1_1_upper/lower(_centered)` = B1.1
  (`one_le_of_subG_sq` is its claim `K ≥ 1`).
* `B1_lower_tail`, `B1_upper_tail`, `B1_mean_tail` = the three tail bounds in the proof of B1(a).
* `B2_shifted_moments` = B2core (4),(5); `B2_lower_tail`, `B2_upper_tail` = B2core Step 2 tails.

Status: PROVED (CP2, W1); no axioms.
-/

open MeasureTheory ProbabilityTheory Set
open scoped ENNReal NNReal Nat

noncomputable section
namespace SmcBvs


/-- `e^x + e^{-x} ≥ 2 + x²` (i.e. `cosh x ≥ 1 + x²/2`). -/
lemma two_add_sq_le_exp_add_exp_neg (x : ℝ) : 2 + x ^ 2 ≤ Real.exp x + Real.exp (-x) := by
  have key : ∀ a : ℝ, 0 ≤ a → 2 + a ^ 2 ≤ Real.exp a + Real.exp (-a) := by
    intro a ha
    have hP := Real.sum_le_exp_of_nonneg ha 4
    simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial] at hP
    norm_num at hP
    set E := Real.exp a with hE
    have hE0 : 0 < E := Real.exp_pos a
    have hF : Real.exp (-a) = E⁻¹ := by rw [Real.exp_neg]
    rw [hF]
    set P : ℝ := 1 + a + a ^ 2 / 2 + a ^ 3 / 6 with hPdef
    have hP' : P ≤ E := by simpa [hPdef] using hP
    have h1 : 0 ≤ (E - P) * (E + P - (2 + a ^ 2)) := by
      refine mul_nonneg (sub_nonneg.2 hP') ?_
      nlinarith [pow_nonneg ha 3, pow_nonneg ha 2]
    have h2 : 0 ≤ P ^ 2 - (2 + a ^ 2) * P + 1 := by
      have : P ^ 2 - (2 + a ^ 2) * P + 1 = a ^ 4 / 12 + a ^ 6 / 36 := by simp only [hPdef]; ring
      rw [this]; positivity
    have h3 : (2 + a ^ 2) * E ≤ E ^ 2 + 1 := by nlinarith [h1, h2]
    rw [← sub_nonneg]
    have : E + E⁻¹ - (2 + a ^ 2) = (E ^ 2 + 1 - (2 + a ^ 2) * E) / E := by field_simp
    rw [this]
    exact div_nonneg (by linarith) hE0.le
  rcases le_total 0 x with hx | hx
  · have := key x hx
    simpa [sq] using this
  · have := key (-x) (by linarith)
    simpa [neg_neg, sq, add_comm] using this



section Chernoff

variable {Ω : Type*} [MeasurableSpace Ω]

/-- **Sub-Gaussian mgf bound** (extended-real form, so it carries its own integrability):
`E exp (t Y) ≤ exp (v t² / 2)` for all real `t` (sources: `(SG₁)` of B1.md with `v = K²`). -/
def SubG (Y : Ω → ℝ) (μ : Measure Ω) (v : ℝ) : Prop :=
  ∀ t : ℝ, ∫⁻ ω, ENNReal.ofReal (Real.exp (t * Y ω)) ∂μ ≤ ENNReal.ofReal (Real.exp (v * t ^ 2 / 2))

/-- Chernoff / Markov bound for an upper tail, in extended-real form. -/
lemma chernoff_ge {μ : Measure Ω} {f : Ω → ℝ} (hf : Measurable f) {t : ℝ} (ht : 0 ≤ t) (ε : ℝ) :
    μ {ω | ε ≤ f ω} ≤
      ENNReal.ofReal (Real.exp (-(t * ε))) * ∫⁻ ω, ENNReal.ofReal (Real.exp (t * f ω)) ∂μ := by
  have hg : Measurable fun ω => ENNReal.ofReal (Real.exp (t * f ω)) :=
    ENNReal.measurable_ofReal.comp (Real.measurable_exp.comp (hf.const_mul t))
  have hmark := mul_meas_ge_le_lintegral (μ := μ) hg (ENNReal.ofReal (Real.exp (t * ε)))
  have hsub : {ω | ε ≤ f ω} ⊆ {ω | ENNReal.ofReal (Real.exp (t * ε)) ≤
      ENNReal.ofReal (Real.exp (t * f ω))} := by
    intro ω hω
    exact ENNReal.ofReal_le_ofReal (Real.exp_le_exp.2 (mul_le_mul_of_nonneg_left hω ht))
  have hone : ENNReal.ofReal (Real.exp (-(t * ε))) * ENNReal.ofReal (Real.exp (t * ε)) = 1 := by
    rw [← ENNReal.ofReal_mul (Real.exp_pos _).le, ← Real.exp_add]; simp
  calc μ {ω | ε ≤ f ω} ≤ μ {ω | ENNReal.ofReal (Real.exp (t * ε)) ≤
        ENNReal.ofReal (Real.exp (t * f ω))} := measure_mono hsub
    _ = (ENNReal.ofReal (Real.exp (-(t * ε))) * ENNReal.ofReal (Real.exp (t * ε))) *
        μ {ω | ENNReal.ofReal (Real.exp (t * ε)) ≤ ENNReal.ofReal (Real.exp (t * f ω))} := by
        rw [hone, one_mul]
    _ = ENNReal.ofReal (Real.exp (-(t * ε))) * (ENNReal.ofReal (Real.exp (t * ε)) *
        μ {ω | ENNReal.ofReal (Real.exp (t * ε)) ≤ ENNReal.ofReal (Real.exp (t * f ω))}) := by
        rw [mul_assoc]
    _ ≤ _ := by gcongr

end Chernoff

section IID

variable {α : Type*} [MeasurableSpace α] {ν : Measure α} [IsProbabilityMeasure ν]

/-- mgf of an i.i.d. sum is the `n`-th power (extended-real form). -/
lemma pi_lintegral_exp_sum {f : α → ℝ} (hf : Measurable f) (n : ℕ) (t : ℝ) :
    ∫⁻ ω, ENNReal.ofReal (Real.exp (t * ∑ i : Fin n, f (ω i))) ∂(Measure.pi fun _ : Fin n => ν) =
      (∫⁻ a, ENNReal.ofReal (Real.exp (t * f a)) ∂ν) ^ n := by
  have hm : ∀ i : Fin n, Measurable fun a : α => ENNReal.ofReal (Real.exp (t * f a)) :=
    fun i => ENNReal.measurable_ofReal.comp (Real.measurable_exp.comp (hf.const_mul t))
  have hind : iIndepFun (fun (i : Fin n) (ω : Fin n → α) => ENNReal.ofReal (Real.exp (t * f (ω i))))
      (Measure.pi fun _ : Fin n => ν) :=
    iIndepFun_pi (fun i => (hm i).aemeasurable)
  have hpt : ∀ ω : Fin n → α, ENNReal.ofReal (Real.exp (t * ∑ i : Fin n, f (ω i))) =
      ∏ i : Fin n, ENNReal.ofReal (Real.exp (t * f (ω i))) := by
    intro ω
    rw [Finset.mul_sum, Real.exp_sum, ENNReal.ofReal_prod_of_nonneg (fun i _ => (Real.exp_pos _).le)]
  simp_rw [hpt]
  rw [lintegral_prod_eq_prod_lintegral_of_indepFun Finset.univ _ hind
    (fun i => (hm i).comp (measurable_pi_apply i))]
  have : ∀ i : Fin n, ∫⁻ ω, ENNReal.ofReal (Real.exp (t * f (ω i))) ∂(Measure.pi fun _ : Fin n => ν) =
      ∫⁻ a, ENNReal.ofReal (Real.exp (t * f a)) ∂ν := by
    intro i
    exact (measurePreserving_eval (fun _ : Fin n => ν) i).lintegral_comp (hm i)
  simp [this]

/-- **Chernoff for i.i.d. sums, upper tail.** -/
theorem pi_chernoff_ge {f : α → ℝ} (hf : Measurable f) (n : ℕ) {t : ℝ} (ht : 0 ≤ t) (ε : ℝ) :
    (Measure.pi fun _ : Fin n => ν) {ω | ε ≤ ∑ i : Fin n, f (ω i)} ≤
      ENNReal.ofReal (Real.exp (-(t * ε))) * (∫⁻ a, ENNReal.ofReal (Real.exp (t * f a)) ∂ν) ^ n := by
  have hs : Measurable fun ω : Fin n → α => ∑ i : Fin n, f (ω i) :=
    Finset.measurable_sum _ fun i _ => hf.comp (measurable_pi_apply i)
  have := chernoff_ge (μ := Measure.pi fun _ : Fin n => ν) hs ht ε
  rwa [pi_lintegral_exp_sum hf] at this

/-- **Chernoff for i.i.d. sums, lower tail** (`s ≥ 0` is the exponent of `exp (-s f)`). -/
theorem pi_chernoff_le {f : α → ℝ} (hf : Measurable f) (n : ℕ) {s : ℝ} (hs : 0 ≤ s) (ε : ℝ) :
    (Measure.pi fun _ : Fin n => ν) {ω | ∑ i : Fin n, f (ω i) ≤ ε} ≤
      ENNReal.ofReal (Real.exp (s * ε)) * (∫⁻ a, ENNReal.ofReal (Real.exp (-s * f a)) ∂ν) ^ n := by
  have h := pi_chernoff_ge (ν := ν) (f := fun a => - f a) hf.neg n hs (-ε)
  have hset : {ω : Fin n → α | -ε ≤ ∑ i : Fin n, (- f (ω i))} = {ω | ∑ i : Fin n, f (ω i) ≤ ε} := by
    ext ω; simp [Finset.sum_neg_distrib]
  rw [hset] at h
  simpa [neg_mul, mul_neg] using h

end IID



lemma gauss_pow_integrand_eq (v : ℝ) (k : ℕ) (hk : 1 ≤ k) :
    (fun t : ℝ => 2 * Real.exp (-(t ^ 2 / (2 * v))) * (((2 * k : ℕ) : ℝ) * t ^ (2 * k - 1))) =
    fun t : ℝ => (4 * (k : ℝ)) * (t ^ ((2 * (k : ℝ)) - 1) * Real.exp (-(1 / (2 * v)) * t ^ (2 : ℝ))) := by
  funext t
  have h1 : t ^ ((2 * (k : ℝ)) - 1) = t ^ (2 * k - 1) := by
    rw [← Real.rpow_natCast]; congr 1
    rw [Nat.cast_sub (by omega)]; push_cast; ring
  rw [h1, Real.rpow_two]
  have h2 : -(1 / (2 * v)) * t ^ 2 = -(t ^ 2 / (2 * v)) := by ring
  rw [h2]; push_cast; ring

lemma integrableOn_gauss_pow {v : ℝ} (hv : 0 < v) {k : ℕ} (hk : 1 ≤ k) :
    IntegrableOn (fun t : ℝ => 2 * Real.exp (-(t ^ 2 / (2 * v))) *
      (((2 * k : ℕ) : ℝ) * t ^ (2 * k - 1))) (Ioi 0) := by
  rw [gauss_pow_integrand_eq v k hk]
  refine Integrable.const_mul ?_ _
  refine integrableOn_rpow_mul_exp_neg_mul_rpow (p := 2) (s := 2 * (k : ℝ) - 1) ?_ two_pos
    (by positivity)
  have : (1 : ℝ) ≤ k := by exact_mod_cast hk
  linarith

lemma integral_gauss_pow {v : ℝ} (hv : 0 < v) {k : ℕ} (hk : 1 ≤ k) :
    ∫ t in Ioi (0 : ℝ), 2 * Real.exp (-(t ^ 2 / (2 * v))) * (((2 * k : ℕ) : ℝ) * t ^ (2 * k - 1)) =
      2 * (k ! : ℝ) * (2 * v) ^ k := by
  rw [gauss_pow_integrand_eq v k hk, integral_const_mul]
  have hk1 : (1 : ℝ) ≤ k := by exact_mod_cast hk
  rw [integral_rpow_mul_exp_neg_mul_rpow (p := 2) (q := 2 * (k : ℝ) - 1) two_pos (by linarith)
    (by positivity)]
  obtain ⟨m, rfl⟩ : ∃ m, k = m + 1 := ⟨k - 1, by omega⟩
  have e1 : (-((2 * ((m + 1 : ℕ) : ℝ) - 1) + 1) / 2) = -(((m + 1 : ℕ) : ℝ)) := by ring
  have e2 : (((2 * ((m + 1 : ℕ) : ℝ) - 1) + 1) / 2) = (m : ℝ) + 1 := by push_cast; ring
  rw [e1, e2, Real.Gamma_nat_eq_factorial, Real.rpow_neg (by positivity), Real.rpow_natCast]
  rw [one_div, inv_pow, inv_inv, Nat.factorial_succ]
  push_cast
  ring


section Tails

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}

lemma SubG.neg {Y : Ω → ℝ} {v : ℝ} (h : SubG Y μ v) : SubG (fun ω => -Y ω) μ v := by
  intro t
  have := h (-t)
  simpa [neg_mul, mul_neg, neg_sq] using this

lemma SubG.mono {Y : Ω → ℝ} {v w : ℝ} (hvw : v ≤ w) (h : SubG Y μ v) : SubG Y μ w := by
  intro t
  refine (h t).trans (ENNReal.ofReal_le_ofReal (Real.exp_le_exp.2 ?_))
  have : 0 ≤ t ^ 2 / 2 := by positivity
  nlinarith

/-- One-sided sub-Gaussian tail. -/
theorem SubG.tail_ge {Y : Ω → ℝ} {v : ℝ} (h : SubG Y μ v) (hY : Measurable Y) (hv : 0 < v)
    {t : ℝ} (ht : 0 ≤ t) :
    μ {ω | t ≤ Y ω} ≤ ENNReal.ofReal (Real.exp (-(t ^ 2 / (2 * v)))) := by
  have hs : 0 ≤ t / v := by positivity
  refine (chernoff_ge hY hs t).trans ?_
  refine (mul_le_mul' le_rfl (h (t / v))).trans ?_
  rw [← ENNReal.ofReal_mul (Real.exp_pos _).le, ← Real.exp_add]
  refine le_of_eq ?_
  congr 2
  field_simp
  ring

/-- **B1.0 (i)** (`B1.md` Lemma B1.0 (i)), two-sided sub-Gaussian tail
`P(|Y| ≥ t) ≤ 2 exp(-t²/(2v))`, `v = κ²`. -/
theorem SubG.tail_abs {Y : Ω → ℝ} {v : ℝ} (h : SubG Y μ v) (hY : Measurable Y) (hv : 0 < v)
    {t : ℝ} (ht : 0 ≤ t) :
    μ {ω | t ≤ |Y ω|} ≤ ENNReal.ofReal (2 * Real.exp (-(t ^ 2 / (2 * v)))) := by
  have h1 := h.tail_ge hY hv ht
  have h2 := h.neg.tail_ge hY.neg hv ht
  have hsub : {ω | t ≤ |Y ω|} ⊆ {ω | t ≤ Y ω} ∪ {ω | t ≤ -Y ω} := by
    intro ω hω
    rcases le_abs'.1 (show t ≤ |Y ω| from hω) with h | h
    · right; exact (by linarith : t ≤ -Y ω)
    · left; exact (by linarith : t ≤ Y ω)
  calc μ {ω | t ≤ |Y ω|} ≤ μ ({ω | t ≤ Y ω} ∪ {ω | t ≤ -Y ω}) := measure_mono hsub
    _ ≤ μ {ω | t ≤ Y ω} + μ {ω | t ≤ -Y ω} := measure_union_le _ _
    _ ≤ ENNReal.ofReal (Real.exp (-(t ^ 2 / (2 * v)))) + ENNReal.ofReal (Real.exp (-(t ^ 2 / (2 * v)))) :=
        add_le_add h1 h2
    _ = ENNReal.ofReal (2 * Real.exp (-(t ^ 2 / (2 * v)))) := by
        rw [← ENNReal.ofReal_add (Real.exp_pos _).le (Real.exp_pos _).le]; congr 1; ring

end Tails


section Moments

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}

/-- Even moments from a tail bound by the layer-cake formula (Tonelli step of `B1.md` B1.0 (ii)). -/
theorem lintegral_pow_le_of_tail {Y : Ω → ℝ} (hY : Measurable Y) {v : ℝ} (hv : 0 < v)
    (h : ∀ t : ℝ, 0 ≤ t → μ {ω | t ≤ |Y ω|} ≤ ENNReal.ofReal (2 * Real.exp (-(t ^ 2 / (2 * v)))))
    {k : ℕ} (hk : 1 ≤ k) :
    ∫⁻ ω, ENNReal.ofReal (Y ω ^ (2 * k)) ∂μ ≤ ENNReal.ofReal (2 * (k ! : ℝ) * (2 * v) ^ k) := by
  set g : ℝ → ℝ := fun t => ((2 * k : ℕ) : ℝ) * t ^ (2 * k - 1) with hg
  have gint : ∀ t > 0, IntervalIntegrable g volume 0 t := fun t _ =>
    (continuous_const.mul (continuous_pow _)).intervalIntegrable 0 t
  have gnn : ∀ᵐ t ∂(volume.restrict (Ioi (0 : ℝ))), 0 ≤ g t := by
    filter_upwards [self_mem_ae_restrict measurableSet_Ioi] with t ht
    have : (0 : ℝ) < t := ht
    simp only [hg]; positivity
  have key := lintegral_comp_eq_lintegral_meas_le_mul μ (f := fun ω => |Y ω|) (g := g)
    (Filter.Eventually.of_forall fun ω => abs_nonneg _) hY.abs.aemeasurable gint gnn
  have hL : ∀ ω, ∫ t in (0 : ℝ)..|Y ω|, g t = Y ω ^ (2 * k) := by
    intro ω
    simp only [hg]
    rw [intervalIntegral.integral_const_mul, integral_pow]
    have h2k : 2 * k - 1 + 1 = 2 * k := by omega
    rw [h2k]
    have hk0 : ((2 * k : ℕ) : ℝ) ≠ 0 := by positivity
    have : (|Y ω|) ^ (2 * k) = Y ω ^ (2 * k) := (even_two_mul k).pow_abs _
    have hden : ((2 * k - 1 : ℕ) : ℝ) + 1 = ((2 * k : ℕ) : ℝ) := by exact_mod_cast h2k
    rw [zero_pow (by omega), this, hden]
    field_simp
    simp
  simp_rw [hL] at key
  rw [key]
  have hint := integrableOn_gauss_pow hv hk
  calc ∫⁻ t in Ioi (0 : ℝ), μ {a | t ≤ |Y a|} * ENNReal.ofReal (g t)
      ≤ ∫⁻ t in Ioi (0 : ℝ), ENNReal.ofReal (2 * Real.exp (-(t ^ 2 / (2 * v)))) *
          ENNReal.ofReal (g t) := by
        refine setLIntegral_mono' measurableSet_Ioi fun t ht => ?_
        exact mul_le_mul' (h t (le_of_lt ht)) le_rfl
    _ = ∫⁻ t in Ioi (0 : ℝ), ENNReal.ofReal (2 * Real.exp (-(t ^ 2 / (2 * v))) * g t) := by
        refine lintegral_congr fun t => ?_
        rw [ENNReal.ofReal_mul (by positivity : (0 : ℝ) ≤ 2 * Real.exp (-(t ^ 2 / (2 * v))))]
    _ = ENNReal.ofReal (∫ t in Ioi (0 : ℝ), 2 * Real.exp (-(t ^ 2 / (2 * v))) * g t) := by
        rw [ofReal_integral_eq_lintegral_ofReal hint]
        filter_upwards [self_mem_ae_restrict measurableSet_Ioi] with t ht
        have : (0 : ℝ) < t := ht
        show 0 ≤ 2 * Real.exp (-(t ^ 2 / (2 * v))) * (((2 * k : ℕ) : ℝ) * t ^ (2 * k - 1))
        positivity
    _ = _ := by rw [integral_gauss_pow hv hk]

end Moments


section SubGMoments

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}

lemma SubG.lintegral_pow_le_pos {Y : Ω → ℝ} {v : ℝ} (h : SubG Y μ v) (hY : Measurable Y)
    (hv : 0 < v) {k : ℕ} (hk : 1 ≤ k) :
    ∫⁻ ω, ENNReal.ofReal (Y ω ^ (2 * k)) ∂μ ≤ ENNReal.ofReal (2 * (k ! : ℝ) * (2 * v) ^ k) :=
  lintegral_pow_le_of_tail hY hv (fun _ ht => h.tail_abs hY hv ht) hk

/-- **B1.0 (ii)** (`B1.md` Lemma B1.0 (ii)): `E Y^{2k} ≤ 2·k!·(2κ²)^k`, with `v = κ² ≥ 0`
(the case `v = 0` is the limit `v → 0`; it forces `Y = 0` a.e.). -/
theorem SubG.lintegral_pow_le {Y : Ω → ℝ} {v : ℝ} (h : SubG Y μ v) (hY : Measurable Y)
    (hv : 0 ≤ v) {k : ℕ} (hk : 1 ≤ k) :
    ∫⁻ ω, ENNReal.ofReal (Y ω ^ (2 * k)) ∂μ ≤ ENNReal.ofReal (2 * (k ! : ℝ) * (2 * v) ^ k) := by
  rcases hv.eq_or_lt with rfl | hpos
  · have hlim : Filter.Tendsto (fun w : ℝ => ENNReal.ofReal (2 * (k ! : ℝ) * (2 * w) ^ k))
        (nhdsWithin 0 (Ioi 0)) (nhds (ENNReal.ofReal (2 * (k ! : ℝ) * (2 * 0) ^ k))) := by
      refine tendsto_nhdsWithin_of_tendsto_nhds ?_
      exact (ENNReal.continuous_ofReal.tendsto _).comp
        ((by fun_prop : Continuous fun w : ℝ => 2 * (k ! : ℝ) * (2 * w) ^ k).tendsto 0)
    refine ge_of_tendsto hlim ?_
    filter_upwards [self_mem_nhdsWithin] with w hw
    have hw' : (0 : ℝ) < w := hw
    exact (h.mono hw'.le).lintegral_pow_le_pos hY hw' hk
  · exact h.lintegral_pow_le_pos hY hpos hk

/-- **B1.0 (iii)** (`B1.md` Lemma B1.0 (iii)): `E Y² ≤ κ²` (`v = κ²`), via `cosh u ≥ 1 + u²/2`. -/
theorem SubG.lintegral_sq_le [IsProbabilityMeasure μ] {Y : Ω → ℝ} {v : ℝ} (h : SubG Y μ v)
    (hY : Measurable Y) (hv : 0 ≤ v) :
    ∫⁻ ω, ENNReal.ofReal (Y ω ^ 2) ∂μ ≤ ENNReal.ofReal v := by
  have key : ∀ t : ℝ, 0 < t → ∫⁻ ω, ENNReal.ofReal (Y ω ^ 2) ∂μ ≤
      ENNReal.ofReal (v * Real.exp (v * t ^ 2 / 2)) := by
    intro t ht
    set L := ∫⁻ ω, ENNReal.ofReal (Y ω ^ 2) ∂μ with hL
    set E := Real.exp (v * t ^ 2 / 2) with hE
    have hE1 : 1 ≤ E := Real.one_le_exp (by positivity)
    have hm1 : Measurable fun ω => ENNReal.ofReal (Real.exp (t * Y ω)) :=
      ENNReal.measurable_ofReal.comp (Real.measurable_exp.comp (hY.const_mul t))
    have hpt : ∀ ω, ENNReal.ofReal 2 + ENNReal.ofReal (t ^ 2 * Y ω ^ 2) ≤
        ENNReal.ofReal (Real.exp (t * Y ω)) + ENNReal.ofReal (Real.exp (-t * Y ω)) := by
      intro ω
      rw [← ENNReal.ofReal_add (by norm_num) (by positivity),
        ← ENNReal.ofReal_add (Real.exp_pos _).le (Real.exp_pos _).le]
      apply ENNReal.ofReal_le_ofReal
      have := two_add_sq_le_exp_add_exp_neg (t * Y ω)
      rw [neg_mul]
      calc 2 + t ^ 2 * Y ω ^ 2 = 2 + (t * Y ω) ^ 2 := by ring
        _ ≤ _ := this
    have hint := lintegral_mono (μ := μ) hpt
    rw [lintegral_add_left measurable_const, lintegral_add_left hm1, lintegral_const,
      measure_univ, mul_one] at hint
    have hsq : ∫⁻ ω, ENNReal.ofReal (t ^ 2 * Y ω ^ 2) ∂μ = ENNReal.ofReal (t ^ 2) * L := by
      simp_rw [ENNReal.ofReal_mul (by positivity : (0 : ℝ) ≤ t ^ 2)]
      rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    have hA := h t
    have hB := h (-t)
    rw [hsq] at hint
    have hB' : ∫⁻ ω, ENNReal.ofReal (Real.exp (-t * Y ω)) ∂μ ≤ ENNReal.ofReal E := by
      refine hB.trans (le_of_eq ?_); simp [hE]
    have h2 : ENNReal.ofReal 2 + ENNReal.ofReal (t ^ 2) * L ≤ ENNReal.ofReal (2 * E) := by
      refine hint.trans ?_
      refine (add_le_add hA hB').trans ?_
      rw [← ENNReal.ofReal_add (Real.exp_pos _).le (Real.exp_pos _).le]
      exact ENNReal.ofReal_le_ofReal (by linarith)
    have h3 : ENNReal.ofReal (t ^ 2) * L ≤ ENNReal.ofReal (2 * E) - ENNReal.ofReal 2 :=
      ENNReal.le_sub_of_add_le_left ENNReal.ofReal_ne_top h2
    rw [← ENNReal.ofReal_sub _ (by norm_num)] at h3
    have h4 : ENNReal.ofReal (2 * E - 2) = ENNReal.ofReal (t ^ 2) *
        ENNReal.ofReal ((2 * E - 2) / t ^ 2) := by
      rw [← ENNReal.ofReal_mul (by positivity)]
      congr 1; field_simp
    rw [h4] at h3
    have h5 := (ENNReal.mul_le_mul_iff_right (ENNReal.ofReal_pos.2 (by positivity)).ne' ENNReal.ofReal_ne_top).1 h3
    refine h5.trans (ENNReal.ofReal_le_ofReal ?_)
    -- (2E - 2)/t² ≤ v E
    have hx : 1 - v * t ^ 2 / 2 ≤ Real.exp (-(v * t ^ 2 / 2)) := by
      have := Real.add_one_le_exp (-(v * t ^ 2 / 2)); linarith
    have hEm : E * Real.exp (-(v * t ^ 2 / 2)) = 1 := by
      rw [hE, ← Real.exp_add]; simp
    have : 2 * E - 2 ≤ v * t ^ 2 * E := by nlinarith [mul_le_mul_of_nonneg_left hx (Real.exp_pos (v * t ^ 2 / 2)).le]
    rw [div_le_iff₀ (by positivity)]
    nlinarith
  have hlim : Filter.Tendsto (fun t : ℝ => ENNReal.ofReal (v * Real.exp (v * t ^ 2 / 2)))
      (nhdsWithin 0 (Ioi 0)) (nhds (ENNReal.ofReal (v * Real.exp (v * 0 ^ 2 / 2)))) := by
    refine tendsto_nhdsWithin_of_tendsto_nhds ?_
    exact (ENNReal.continuous_ofReal.tendsto _).comp
      ((by fun_prop : Continuous fun t : ℝ => v * Real.exp (v * t ^ 2 / 2)).tendsto 0)
  have := ge_of_tendsto hlim (by
    filter_upwards [self_mem_nhdsWithin] with t ht
    exact key t ht)
  simpa using this

end SubGMoments


section Bernstein

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}

/-- Series expansion of `E exp (l X²)` (monotone convergence; `l ≥ 0`). -/
lemma lintegral_exp_mul_sq_eq {X : Ω → ℝ} (hX : Measurable X) {l : ℝ} (hl : 0 ≤ l) :
    ∫⁻ ω, ENNReal.ofReal (Real.exp (l * X ω ^ 2)) ∂μ =
      ∑' k : ℕ, ENNReal.ofReal (l ^ k / k !) * ∫⁻ ω, ENNReal.ofReal (X ω ^ (2 * k)) ∂μ := by
  have hpt : ∀ ω, ENNReal.ofReal (Real.exp (l * X ω ^ 2)) =
      ∑' k : ℕ, ENNReal.ofReal (l ^ k / k !) * ENNReal.ofReal (X ω ^ (2 * k)) := by
    intro ω
    have h1 : Real.exp (l * X ω ^ 2) = ∑' k : ℕ, (l * X ω ^ 2) ^ k / k ! := by
      rw [Real.exp_eq_exp_ℝ, NormedSpace.exp_eq_tsum_div]
    have hterm : ∀ k : ℕ, (l * X ω ^ 2) ^ k / k ! = (l ^ k / k !) * X ω ^ (2 * k) := by
      intro k; rw [mul_pow, ← pow_mul]; ring
    have hnn : ∀ k : ℕ, 0 ≤ (l * X ω ^ 2) ^ k / k ! := fun k => by positivity
    rw [h1, ENNReal.ofReal_tsum_of_nonneg hnn (Real.summable_pow_div_factorial _)]
    congr 1; funext k
    rw [hterm, ENNReal.ofReal_mul (by positivity)]
  simp_rw [hpt]
  rw [lintegral_tsum (f := fun k ω => ENNReal.ofReal (l ^ k / k !) * ENNReal.ofReal (X ω ^ (2 * k)))
    (fun k => ((ENNReal.measurable_ofReal.comp (hX.pow_const (2 * k))).const_mul _).aemeasurable)]
  congr 1; funext k
  rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]

/-- **Upper mgf bound from moments** (the series step of `B1.md` B1.1, and of `B2core.md` Step 2).
If `E X² = 1` and `E X^{2k} ≤ k!·C·r^k` for `k ≥ 2`, then for `0 ≤ l`, `l r ≤ 1/2`:
`E exp (l X²) ≤ exp (l + 2 C r² l²)`. -/
theorem lintegral_exp_sq_le [IsProbabilityMeasure μ] {X : Ω → ℝ} (hX : Measurable X)
    (h2 : ∫⁻ ω, ENNReal.ofReal (X ω ^ 2) ∂μ = 1) {C r : ℝ} (hC : 0 ≤ C) (hr : 0 < r)
    (hk : ∀ k : ℕ, 2 ≤ k →
      ∫⁻ ω, ENNReal.ofReal (X ω ^ (2 * k)) ∂μ ≤ ENNReal.ofReal ((k ! : ℝ) * (C * r ^ k)))
    {l : ℝ} (hl : 0 ≤ l) (hlr : l * r ≤ 1 / 2) :
    ∫⁻ ω, ENNReal.ofReal (Real.exp (l * X ω ^ 2)) ∂μ ≤
      ENNReal.ofReal (Real.exp (l + 2 * C * r ^ 2 * l ^ 2)) := by
  rw [lintegral_exp_mul_sq_eq hX hl]
  set a : ℕ → ℝ≥0∞ := fun k => ENNReal.ofReal (l ^ k / k !) *
    ∫⁻ ω, ENNReal.ofReal (X ω ^ (2 * k)) ∂μ with ha
  rw [tsum_eq_zero_add' ENNReal.summable, tsum_eq_zero_add' ENNReal.summable]
  have ha0 : a 0 = 1 := by
    simp [ha]
  have ha1 : a 1 = ENNReal.ofReal l := by
    simp [ha, h2]
  have hlr1 : l * r < 1 := by linarith
  have hgeo : ∑' k : ℕ, ENNReal.ofReal (C * (l * r) ^ (k + 1 + 1)) =
      ENNReal.ofReal (C * (l * r) ^ 2 / (1 - l * r)) := by
    have hnn : ∀ k : ℕ, 0 ≤ C * (l * r) ^ (k + 1 + 1) := fun k => by positivity
    have hlr0 : 0 ≤ l * r := by positivity
    have hfun : (fun k : ℕ => C * (l * r) ^ (k + 1 + 1)) =
        fun k : ℕ => (C * (l * r) ^ 2) * (l * r) ^ k := by
      funext k; ring
    have hsum : Summable fun k : ℕ => C * (l * r) ^ (k + 1 + 1) := by
      rw [hfun]; exact (summable_geometric_of_lt_one hlr0 hlr1).mul_left _
    rw [← ENNReal.ofReal_tsum_of_nonneg hnn hsum]
    congr 1
    rw [hfun, tsum_mul_left, tsum_geometric_of_lt_one hlr0 hlr1]
    field_simp
  have htail : ∑' k : ℕ, a (k + 1 + 1) ≤ ENNReal.ofReal (C * (l * r) ^ 2 / (1 - l * r)) := by
    rw [← hgeo]
    refine ENNReal.tsum_le_tsum fun k => ?_
    have := hk (k + 1 + 1) (by omega)
    simp only [ha]
    calc ENNReal.ofReal (l ^ (k + 1 + 1) / (k + 1 + 1)!) *
          ∫⁻ ω, ENNReal.ofReal (X ω ^ (2 * (k + 1 + 1))) ∂μ
        ≤ ENNReal.ofReal (l ^ (k + 1 + 1) / (k + 1 + 1)!) *
          ENNReal.ofReal (((k + 1 + 1)! : ℝ) * (C * r ^ (k + 1 + 1))) := by gcongr
      _ = ENNReal.ofReal (C * (l * r) ^ (k + 1 + 1)) := by
        rw [← ENNReal.ofReal_mul (by positivity)]
        congr 1
        have : ((k + 1 + 1)! : ℝ) ≠ 0 := by positivity
        field_simp
        rw [mul_pow]; ring
  have hden : C * (l * r) ^ 2 / (1 - l * r) ≤ 2 * C * r ^ 2 * l ^ 2 := by
    rw [div_le_iff₀ (by linarith)]
    have : 0 ≤ C * (l * r) ^ 2 := by positivity
    nlinarith
  calc a 0 + (a 1 + ∑' k : ℕ, a (k + 1 + 1))
      ≤ ENNReal.ofReal 1 + (ENNReal.ofReal l + ENNReal.ofReal (2 * C * r ^ 2 * l ^ 2)) := by
        rw [ha0, ha1, ENNReal.ofReal_one]
        gcongr
        exact htail.trans (ENNReal.ofReal_le_ofReal hden)
    _ = ENNReal.ofReal (1 + (l + 2 * C * r ^ 2 * l ^ 2)) := by
        rw [← ENNReal.ofReal_add hl (by positivity), ← ENNReal.ofReal_add (by norm_num)
          (by positivity)]
    _ ≤ _ := by
        refine ENNReal.ofReal_le_ofReal ?_
        have := Real.add_one_le_exp (l + 2 * C * r ^ 2 * l ^ 2)
        linarith

/-- `e^{-u} ≤ 1 - u + u²/2` for `u ≥ 0`. -/
lemma exp_neg_le_quad {u : ℝ} (hu : 0 ≤ u) : Real.exp (-u) ≤ 1 - u + u ^ 2 / 2 := by
  have hP := Real.sum_le_exp_of_nonneg hu 4
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, Nat.factorial] at hP
  norm_num at hP
  have hE0 := Real.exp_pos u
  have hEm : Real.exp u * Real.exp (-u) = 1 := by rw [← Real.exp_add]; simp
  have hq : 0 < 1 - u + u ^ 2 / 2 := by nlinarith [sq_nonneg (u - 1)]
  rw [← sub_nonneg]
  have h1 : 1 ≤ (1 - u + u ^ 2 / 2) * Real.exp u := by
    have : (1 - u + u ^ 2 / 2) * (1 + u + u ^ 2 / 2 + u ^ 3 / 6) ≥ 1 := by
      nlinarith [pow_nonneg hu 3, pow_nonneg hu 4, pow_nonneg hu 5]
    nlinarith [mul_le_mul_of_nonneg_left hP hq.le]
  nlinarith [mul_pos hE0 hq, Real.exp_pos (-u)]


/-- **Lower mgf bound from the fourth moment** (`B1.md` B1.1 lower side; `B2core.md` Step 2 lower
tail): if `E X² = 1` and `E X⁴ ≤ M`, then for `s ≥ 0`: `E exp (-s X²) ≤ exp (-s + s² M/2)`. -/
theorem lintegral_exp_neg_sq_le [IsProbabilityMeasure μ] {X : Ω → ℝ} (hX : Measurable X)
    (h2 : ∫⁻ ω, ENNReal.ofReal (X ω ^ 2) ∂μ = 1) {M : ℝ} (hM : 0 ≤ M)
    (h4 : ∫⁻ ω, ENNReal.ofReal (X ω ^ 4) ∂μ ≤ ENNReal.ofReal M) {s : ℝ} (hs : 0 ≤ s) :
    ∫⁻ ω, ENNReal.ofReal (Real.exp (-s * X ω ^ 2)) ∂μ ≤
      ENNReal.ofReal (Real.exp (-s + s ^ 2 * M / 2)) := by
  have hm1 : Measurable fun ω => ENNReal.ofReal (Real.exp (-s * X ω ^ 2)) :=
    ENNReal.measurable_ofReal.comp (Real.measurable_exp.comp ((hX.pow_const 2).const_mul _))
  have hpt : ∀ ω, ENNReal.ofReal (Real.exp (-s * X ω ^ 2)) + ENNReal.ofReal (s * X ω ^ 2) ≤
      ENNReal.ofReal 1 + ENNReal.ofReal (s ^ 2 / 2 * X ω ^ 4) := by
    intro ω
    rw [← ENNReal.ofReal_add (Real.exp_pos _).le (by positivity),
      ← ENNReal.ofReal_add (by norm_num) (by positivity)]
    refine ENNReal.ofReal_le_ofReal ?_
    have := exp_neg_le_quad (u := s * X ω ^ 2) (by positivity)
    rw [neg_mul]
    nlinarith [this]
  have hint := lintegral_mono (μ := μ) hpt
  rw [lintegral_add_left hm1, lintegral_add_left measurable_const, lintegral_const, measure_univ,
    mul_one] at hint
  have e1 : ∫⁻ ω, ENNReal.ofReal (s * X ω ^ 2) ∂μ = ENNReal.ofReal s := by
    simp_rw [ENNReal.ofReal_mul hs]
    rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, h2, mul_one]
  have e2 : ∫⁻ ω, ENNReal.ofReal (s ^ 2 / 2 * X ω ^ 4) ∂μ ≤ ENNReal.ofReal (s ^ 2 / 2 * M) := by
    simp_rw [ENNReal.ofReal_mul (by positivity : (0 : ℝ) ≤ s ^ 2 / 2)]
    rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    gcongr
  rw [e1] at hint
  have h5 : ∫⁻ ω, ENNReal.ofReal (Real.exp (-s * X ω ^ 2)) ∂μ + ENNReal.ofReal s ≤
      ENNReal.ofReal (1 + s ^ 2 / 2 * M) := by
    refine hint.trans ?_
    rw [ENNReal.ofReal_add (by norm_num) (by positivity), ENNReal.ofReal_one]
    gcongr
  have h6 := ENNReal.le_sub_of_add_le_right ENNReal.ofReal_ne_top h5
  rw [← ENNReal.ofReal_sub _ hs] at h6
  refine h6.trans (ENNReal.ofReal_le_ofReal ?_)
  have := Real.add_one_le_exp (-s + s ^ 2 * M / 2)
  nlinarith [this]

end Bernstein

section IIDTails

variable {α : Type*} [MeasurableSpace α] {ν : Measure α} [IsProbabilityMeasure ν]

/-- Generic lower tail of `∑ X_i²` from an mgf bound. -/
theorem pi_sq_lower_tail_gen {X : α → ℝ} (hX : Measurable X) (n : ℕ) {s M : ℝ} (hs : 0 ≤ s)
    (hmgf : ∫⁻ a, ENNReal.ofReal (Real.exp (-s * X a ^ 2)) ∂ν ≤
      ENNReal.ofReal (Real.exp (-s + s ^ 2 * M / 2))) (c : ℝ) :
    (Measure.pi fun _ : Fin n => ν) {ω | ∑ i : Fin n, X (ω i) ^ 2 ≤ c * n} ≤
      ENNReal.ofReal (Real.exp (n * (s * c - s + s ^ 2 * M / 2))) := by
  have := pi_chernoff_le (ν := ν) (f := fun a => X a ^ 2) (hX.pow_const 2) n hs (c * n)
  refine this.trans ?_
  have h2 : (∫⁻ a, ENNReal.ofReal (Real.exp (-s * X a ^ 2)) ∂ν) ^ n ≤
      ENNReal.ofReal (Real.exp (-s + s ^ 2 * M / 2)) ^ n := by gcongr
  refine (mul_le_mul' le_rfl h2).trans (le_of_eq ?_)
  rw [← ENNReal.ofReal_pow (Real.exp_pos _).le, ← ENNReal.ofReal_mul (Real.exp_pos _).le,
    ← Real.exp_nat_mul, ← Real.exp_add]
  congr 2; ring

/-- Generic upper tail of `∑ X_i²` from an mgf bound. -/
theorem pi_sq_upper_tail_gen {X : α → ℝ} (hX : Measurable X) (n : ℕ) {l B : ℝ} (hl : 0 ≤ l)
    (hmgf : ∫⁻ a, ENNReal.ofReal (Real.exp (l * X a ^ 2)) ∂ν ≤
      ENNReal.ofReal (Real.exp (l + B * l ^ 2))) (c : ℝ) :
    (Measure.pi fun _ : Fin n => ν) {ω | c * n ≤ ∑ i : Fin n, X (ω i) ^ 2} ≤
      ENNReal.ofReal (Real.exp (n * (-(l * c) + l + B * l ^ 2))) := by
  have := pi_chernoff_ge (ν := ν) (f := fun a => X a ^ 2) (hX.pow_const 2) n hl (c * n)
  refine this.trans ?_
  have h2 : (∫⁻ a, ENNReal.ofReal (Real.exp (l * X a ^ 2)) ∂ν) ^ n ≤
      ENNReal.ofReal (Real.exp (l + B * l ^ 2)) ^ n := by gcongr
  refine (mul_le_mul' le_rfl h2).trans (le_of_eq ?_)
  rw [← ENNReal.ofReal_pow (Real.exp_pos _).le, ← ENNReal.ofReal_mul (Real.exp_pos _).le,
    ← Real.exp_nat_mul, ← Real.exp_add]
  congr 2; ring

end IIDTails


section B1Lemmas

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ]

omit [IsProbabilityMeasure μ] in
/-- `E Z² = 1` (real form) gives the extended-real form. -/
lemma lintegral_sq_eq_one_of_integral {Z : Ω → ℝ} (h : ∫ ω, Z ω ^ 2 ∂μ = 1) :
    ∫⁻ ω, ENNReal.ofReal (Z ω ^ 2) ∂μ = 1 := by
  have hint : Integrable (fun ω => Z ω ^ 2) μ :=
    Integrable.of_integral_ne_zero (by rw [h]; norm_num)
  rw [← ofReal_integral_eq_lintegral_ofReal hint (Filter.Eventually.of_forall fun ω => sq_nonneg _), h]
  simp

/-- **B1.1, `K ≥ 1`** (`B1.md` Lemma B1.1, first claim): `E Z² = 1` and `(SG₁)` force `K ≥ 1`;
this is B1.0 (iii) applied to `Z`. -/
theorem one_le_of_subG_sq {Z : Ω → ℝ} {K : ℝ} (hK : 0 < K) (hZ : SubG Z μ (K ^ 2))
    (hZm : Measurable Z) (h2 : ∫ ω, Z ω ^ 2 ∂μ = 1) : 1 ≤ K := by
  have h := hZ.lintegral_sq_le hZm (by positivity)
  rw [lintegral_sq_eq_one_of_integral h2] at h
  have : (1 : ℝ) ≤ K ^ 2 := by simpa using (ENNReal.one_le_ofReal.1 h)
  nlinarith

omit [IsProbabilityMeasure μ] in
lemma subG_moment_hyp {Z : Ω → ℝ} {K : ℝ} (hZ : SubG Z μ (K ^ 2)) (hZm : Measurable Z) {k : ℕ}
    (hk : 1 ≤ k) :
    ∫⁻ ω, ENNReal.ofReal (Z ω ^ (2 * k)) ∂μ ≤
      ENNReal.ofReal ((k ! : ℝ) * (2 * (2 * K ^ 2) ^ k)) := by
  refine (hZ.lintegral_pow_le hZm (by positivity) hk).trans (le_of_eq ?_)
  congr 1; ring

/-- **B1.1 upper side** (`B1.md` Lemma B1.1): `E exp(λ Z²) ≤ exp(λ + 16 λ² K⁴)` for `0 ≤ λ ≤ 1/(4K²)`;
equivalently `E exp(λ(Z²-1)) ≤ exp(16 λ² K⁴)` (see `B1_1_upper_centered`). -/
theorem B1_1_upper {Z : Ω → ℝ} {K : ℝ} (hK : 0 < K) (hZ : SubG Z μ (K ^ 2)) (hZm : Measurable Z)
    (h2 : ∫ ω, Z ω ^ 2 ∂μ = 1) {l : ℝ} (hl : 0 ≤ l) (hlK : l ≤ 1 / (4 * K ^ 2)) :
    ∫⁻ ω, ENNReal.ofReal (Real.exp (l * Z ω ^ 2)) ∂μ ≤
      ENNReal.ofReal (Real.exp (l + 16 * K ^ 4 * l ^ 2)) := by
  have hr : 0 < 2 * K ^ 2 := by positivity
  have hlr : l * (2 * K ^ 2) ≤ 1 / 2 := by
    have : l * (2 * K ^ 2) ≤ 1 / (4 * K ^ 2) * (2 * K ^ 2) :=
      mul_le_mul_of_nonneg_right hlK (by positivity)
    refine this.trans (le_of_eq ?_)
    field_simp; norm_num
  have := lintegral_exp_sq_le hZm (lintegral_sq_eq_one_of_integral h2) (C := 2) (r := 2 * K ^ 2)
    (by norm_num) hr (fun k hk => subG_moment_hyp hZ hZm (by omega)) hl hlr
  refine this.trans (le_of_eq ?_)
  congr 2; ring

/-- **B1.1 lower side** (`B1.md` Lemma B1.1): `E exp(-μ Z²) ≤ exp(-μ + 8 μ² K⁴)` for `μ ≥ 0`. -/
theorem B1_1_lower {Z : Ω → ℝ} {K : ℝ} (hK : 0 < K) (hZ : SubG Z μ (K ^ 2)) (hZm : Measurable Z)
    (h2 : ∫ ω, Z ω ^ 2 ∂μ = 1) {s : ℝ} (hs : 0 ≤ s) :
    ∫⁻ ω, ENNReal.ofReal (Real.exp (-s * Z ω ^ 2)) ∂μ ≤
      ENNReal.ofReal (Real.exp (-s + 8 * K ^ 4 * s ^ 2)) := by
  have h4 : ∫⁻ ω, ENNReal.ofReal (Z ω ^ 4) ∂μ ≤ ENNReal.ofReal (16 * K ^ 4) := by
    have := hZ.lintegral_pow_le hZm (by positivity) (k := 2) (by norm_num)
    have e : (2 : ℝ) * ((2 : ℕ)! : ℝ) * (2 * K ^ 2) ^ 2 = 16 * K ^ 4 := by
      norm_num [Nat.factorial]; ring
    rw [e] at this
    simpa using this
  have := lintegral_exp_neg_sq_le hZm (lintegral_sq_eq_one_of_integral h2) (M := 16 * K ^ 4)
    (by positivity) h4 hs
  refine this.trans (le_of_eq ?_)
  congr 2; ring

/-- **B1.1 upper side, centred form**: `E exp(λ(Z²-1)) ≤ exp(16 λ² K⁴)` for `0 ≤ λ ≤ 1/(4K²)`. -/
theorem B1_1_upper_centered {Z : Ω → ℝ} {K : ℝ} (hK : 0 < K) (hZ : SubG Z μ (K ^ 2))
    (hZm : Measurable Z) (h2 : ∫ ω, Z ω ^ 2 ∂μ = 1) {l : ℝ} (hl : 0 ≤ l)
    (hlK : l ≤ 1 / (4 * K ^ 2)) :
    ∫⁻ ω, ENNReal.ofReal (Real.exp (l * (Z ω ^ 2 - 1))) ∂μ ≤
      ENNReal.ofReal (Real.exp (16 * K ^ 4 * l ^ 2)) := by
  have hpt : ∀ ω, ENNReal.ofReal (Real.exp (l * (Z ω ^ 2 - 1))) =
      ENNReal.ofReal (Real.exp (l * Z ω ^ 2)) * ENNReal.ofReal (Real.exp (-l)) := by
    intro ω
    rw [← ENNReal.ofReal_mul (Real.exp_pos _).le, ← Real.exp_add]; congr 2; ring
  simp_rw [hpt]
  rw [lintegral_mul_const' _ _ ENNReal.ofReal_ne_top]
  refine (mul_le_mul' (B1_1_upper hK hZ hZm h2 hl hlK) le_rfl).trans (le_of_eq ?_)
  rw [← ENNReal.ofReal_mul (Real.exp_pos _).le, ← Real.exp_add]; congr 2; ring

/-- **B1.1 lower side, centred form**: `E exp(-μ(Z²-1)) ≤ exp(8 μ² K⁴)` for `μ ≥ 0`. -/
theorem B1_1_lower_centered {Z : Ω → ℝ} {K : ℝ} (hK : 0 < K) (hZ : SubG Z μ (K ^ 2))
    (hZm : Measurable Z) (h2 : ∫ ω, Z ω ^ 2 ∂μ = 1) {s : ℝ} (hs : 0 ≤ s) :
    ∫⁻ ω, ENNReal.ofReal (Real.exp (-s * (Z ω ^ 2 - 1))) ∂μ ≤
      ENNReal.ofReal (Real.exp (8 * K ^ 4 * s ^ 2)) := by
  have hpt : ∀ ω, ENNReal.ofReal (Real.exp (-s * (Z ω ^ 2 - 1))) =
      ENNReal.ofReal (Real.exp (-s * Z ω ^ 2)) * ENNReal.ofReal (Real.exp s) := by
    intro ω
    rw [← ENNReal.ofReal_mul (Real.exp_pos _).le, ← Real.exp_add]; congr 2; ring
  simp_rw [hpt]
  rw [lintegral_mul_const' _ _ ENNReal.ofReal_ne_top]
  refine (mul_le_mul' (B1_1_lower hK hZ hZm h2 hs) le_rfl).trans (le_of_eq ?_)
  rw [← ENNReal.ofReal_mul (Real.exp_pos _).le, ← Real.exp_add]; congr 2; ring

end B1Lemmas


section B1Tails

variable {α : Type*} [MeasurableSpace α] {ν : Measure α} [IsProbabilityMeasure ν]
  {Z : α → ℝ} {K : ℝ}

/-- **B1(a), tail (1)** (`B1.md` proof of (a), first tail bound): for i.i.d. copies `Z_i` of `Z`
(`E Z² = 1`, `(SG₁)` with constant `K`),
`P(n⁻¹ΣZ_i² ≤ ¾) ≤ exp(−n/(512 K⁴))`, stated as `P(Σ Z_i² ≤ (3/4) n)`. -/
theorem B1_lower_tail (hK : 0 < K) (hZ : SubG Z ν (K ^ 2)) (hZm : Measurable Z)
    (h2 : ∫ a, Z a ^ 2 ∂ν = 1) (n : ℕ) :
    (Measure.pi fun _ : Fin n => ν) {ω | ∑ i : Fin n, Z (ω i) ^ 2 ≤ 3 / 4 * n} ≤
      ENNReal.ofReal (Real.exp (-(n / (512 * K ^ 4)))) := by
  have hs : (0 : ℝ) ≤ 1 / (64 * K ^ 4) := by positivity
  have hm := B1_1_lower hK hZ hZm h2 hs
  have hm' : ∫⁻ a, ENNReal.ofReal (Real.exp (-(1 / (64 * K ^ 4)) * Z a ^ 2)) ∂ν ≤
      ENNReal.ofReal (Real.exp (-(1 / (64 * K ^ 4)) + (1 / (64 * K ^ 4)) ^ 2 * (16 * K ^ 4) / 2)) :=
    hm.trans (le_of_eq (by congr 2; ring))
  refine (pi_sq_lower_tail_gen hZm n hs hm' (3 / 4)).trans (le_of_eq ?_)
  congr 2
  field_simp
  ring

/-- **B1(a), tail (2)** (`B1.md` proof of (a), second tail bound): `P(Σ Z_i² ≥ (4/3) n) ≤
exp(−n/(576 K⁴))`. -/
theorem B1_upper_tail (hK : 0 < K) (hZ : SubG Z ν (K ^ 2)) (hZm : Measurable Z)
    (h2 : ∫ a, Z a ^ 2 ∂ν = 1) (n : ℕ) :
    (Measure.pi fun _ : Fin n => ν) {ω | 4 / 3 * n ≤ ∑ i : Fin n, Z (ω i) ^ 2} ≤
      ENNReal.ofReal (Real.exp (-(n / (576 * K ^ 4)))) := by
  have hK1 := one_le_of_subG_sq hK hZ hZm h2
  have hl : (0 : ℝ) ≤ 1 / (96 * K ^ 4) := by positivity
  have hlK : 1 / (96 * K ^ 4) ≤ 1 / (4 * K ^ 2) := by
    apply one_div_le_one_div_of_le (by positivity)
    have : (1 : ℝ) ≤ K ^ 2 := by nlinarith
    nlinarith [sq_nonneg K, mul_nonneg (sq_nonneg K) (sub_nonneg.2 this)]
  have hm := B1_1_upper hK hZ hZm h2 hl hlK
  refine (pi_sq_upper_tail_gen hZm n hl (B := 16 * K ^ 4) hm (4 / 3)).trans (le_of_eq ?_)
  congr 2
  field_simp
  ring

/-- Sum of i.i.d. sub-Gaussians is sub-Gaussian with `v ↦ n v` (`B1.md` tail (3): `E e^{λ Z̄}`). -/
theorem pi_sum_subG {v : ℝ} (hZ : SubG Z ν v) (hZm : Measurable Z) (n : ℕ) :
    SubG (fun ω : Fin n → α => ∑ i : Fin n, Z (ω i)) (Measure.pi fun _ : Fin n => ν) (n * v) := by
  intro t
  rw [pi_lintegral_exp_sum hZm n t]
  calc (∫⁻ a, ENNReal.ofReal (Real.exp (t * Z a)) ∂ν) ^ n
      ≤ (ENNReal.ofReal (Real.exp (v * t ^ 2 / 2))) ^ n := by gcongr; exact hZ t
    _ = _ := by
        rw [← ENNReal.ofReal_pow (Real.exp_pos _).le, ← Real.exp_nat_mul]
        congr 2; ring

/-- **B1(a), tail (3)** (`B1.md` proof of (a), third tail bound): `P(|Z̄| ≥ ½) ≤ 2 exp(−n/(8K²))`,
stated as `P(|Σ Z_i| ≥ n/2)`, for `n ≥ 1`. -/
theorem B1_mean_tail (hK : 0 < K) (hZ : SubG Z ν (K ^ 2)) (hZm : Measurable Z) {n : ℕ}
    (hn : 1 ≤ n) :
    (Measure.pi fun _ : Fin n => ν) {ω | (n : ℝ) / 2 ≤ |∑ i : Fin n, Z (ω i)|} ≤
      ENNReal.ofReal (2 * Real.exp (-(n / (8 * K ^ 2)))) := by
  have hn' : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have hsum := pi_sum_subG hZ hZm n
  have hmeas : Measurable fun ω : Fin n → α => ∑ i : Fin n, Z (ω i) :=
    Finset.measurable_sum _ fun i _ => hZm.comp (measurable_pi_apply i)
  have := hsum.tail_abs hmeas (by positivity : 0 < (n : ℝ) * K ^ 2) (t := (n : ℝ) / 2) (by positivity)
  refine this.trans (le_of_eq ?_)
  congr 3
  field_simp
  ring

end B1Tails


section B2Tails

variable {α : Type*} [MeasurableSpace α] {ν : Measure α} [IsProbabilityMeasure ν]

/-- **B2-core, Step 2 lower tail** (`B2core.md` l.57–61): if `E X² = 1`, `E X⁴ ≤ 128 K⁴`, `K ≥ 1`,
then `P(n⁻¹ΣX_i² ≤ 4/5) ≤ exp(−n/(6400 K⁴))` (i.i.d. copies `X_i`). -/
theorem B2_lower_tail {X : α → ℝ} {K : ℝ} (hK : 1 ≤ K) (hXm : Measurable X)
    (h2 : ∫ a, X a ^ 2 ∂ν = 1) (h4 : ∫⁻ a, ENNReal.ofReal (X a ^ 4) ∂ν ≤ ENNReal.ofReal (128 * K ^ 4))
    (n : ℕ) :
    (Measure.pi fun _ : Fin n => ν) {ω | ∑ i : Fin n, X (ω i) ^ 2 ≤ 4 / 5 * n} ≤
      ENNReal.ofReal (Real.exp (-(n / (6400 * K ^ 4)))) := by
  have hK0 : 0 < K := by linarith
  have hs : (0 : ℝ) ≤ 1 / (640 * K ^ 4) := by positivity
  have hm := lintegral_exp_neg_sq_le hXm (lintegral_sq_eq_one_of_integral h2) (M := 128 * K ^ 4)
    (by positivity) h4 hs
  refine (pi_sq_lower_tail_gen hXm n hs hm (4 / 5)).trans (le_of_eq ?_)
  congr 2
  field_simp
  ring

/-- **B2-core, Step 2 upper tail** (`B2core.md` l.62–66): if `E X² = 1` and `E X^{2k} ≤ k!·(3/2)(8K²)^k`
for `k ≥ 2`, `K ≥ 1`, then `P(n⁻¹ΣX_i² ≥ 2) ≤ exp(−n/(768 K⁴))`. -/
theorem B2_upper_tail {X : α → ℝ} {K : ℝ} (hK : 1 ≤ K) (hXm : Measurable X)
    (h2 : ∫ a, X a ^ 2 ∂ν = 1)
    (hk : ∀ k : ℕ, 2 ≤ k → ∫⁻ a, ENNReal.ofReal (X a ^ (2 * k)) ∂ν ≤
      ENNReal.ofReal ((k ! : ℝ) * ((3 / 2) * (8 * K ^ 2) ^ k))) (n : ℕ) :
    (Measure.pi fun _ : Fin n => ν) {ω | 2 * n ≤ ∑ i : Fin n, X (ω i) ^ 2} ≤
      ENNReal.ofReal (Real.exp (-(n / (768 * K ^ 4)))) := by
  have hK0 : 0 < K := by linarith
  have hl : (0 : ℝ) ≤ 1 / (384 * K ^ 4) := by positivity
  have hlr : 1 / (384 * K ^ 4) * (8 * K ^ 2) ≤ 1 / 2 := by
    have hK2 : (1 : ℝ) ≤ K ^ 2 := by nlinarith
    rw [show 1 / (384 * K ^ 4) * (8 * K ^ 2) = 1 / (48 * K ^ 2) by field_simp; ring]
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]
    nlinarith
  have hm := lintegral_exp_sq_le hXm (lintegral_sq_eq_one_of_integral h2) (C := 3 / 2)
    (r := 8 * K ^ 2) (by norm_num) (by positivity) hk hl hlr
  refine (pi_sq_upper_tail_gen hXm n hl (B := 2 * (3 / 2) * (8 * K ^ 2) ^ 2) hm 2).trans
    (le_of_eq ?_)
  congr 2
  field_simp
  ring

/-- **B2-core, Step 2 moment bounds (4), (5)** (`B2core.md` l.50–55): for `X = a + Y` with
`E Y = 0`, `E Y² = σ²`, `a² + σ² = 1`, `K ≥ 1` and `Y` sub-Gaussian with proxy `K²σ²`:
`E X² = 1`, `E X⁴ ≤ 128 K⁴` and `E X^{2k} ≤ k!·(3/2)(8K²)^k` for `k ≥ 2`. -/
theorem B2_shifted_moments {Y : α → ℝ} {a σ K : ℝ} (hK : 1 ≤ K)
    (hYm : Measurable Y) (hsg : SubG Y ν (K ^ 2 * σ ^ 2)) (hmean : ∫ x, Y x ∂ν = 0)
    (hvar : ∫ x, Y x ^ 2 ∂ν = σ ^ 2) (ha : a ^ 2 + σ ^ 2 = 1) :
    (∫ x, (a + Y x) ^ 2 ∂ν = 1) ∧
    (∫⁻ x, ENNReal.ofReal ((a + Y x) ^ 4) ∂ν ≤ ENNReal.ofReal (128 * K ^ 4)) ∧
    (∀ k : ℕ, 2 ≤ k → ∫⁻ x, ENNReal.ofReal ((a + Y x) ^ (2 * k)) ∂ν ≤
      ENNReal.ofReal ((k ! : ℝ) * ((3 / 2) * (8 * K ^ 2) ^ k))) := by
  have hK0 : 0 < K := by linarith
  have hσ1 : σ ^ 2 ≤ 1 := by nlinarith [sq_nonneg a]
  have ha1 : a ^ 2 ≤ 1 := by nlinarith [sq_nonneg σ]
  -- pointwise even-power bound and its integrated form
  have hmom : ∀ k : ℕ, 1 ≤ k → ∫⁻ x, ENNReal.ofReal ((a + Y x) ^ (2 * k)) ∂ν ≤
      ENNReal.ofReal (2 ^ (2 * k - 1)) * (ENNReal.ofReal (a ^ (2 * k)) +
        ENNReal.ofReal (2 * (k ! : ℝ) * (2 * (K ^ 2 * σ ^ 2)) ^ k)) := by
    intro k hk
    have hpt : ∀ x, ENNReal.ofReal ((a + Y x) ^ (2 * k)) ≤
        ENNReal.ofReal (2 ^ (2 * k - 1)) * (ENNReal.ofReal (a ^ (2 * k)) +
          ENNReal.ofReal (Y x ^ (2 * k))) := by
      intro x
      rw [← ENNReal.ofReal_add (by exact (even_two_mul k).pow_nonneg _)
        (by exact (even_two_mul k).pow_nonneg _),
        ← ENNReal.ofReal_mul (by positivity)]
      exact ENNReal.ofReal_le_ofReal ((even_two_mul k).add_pow_le)
    calc ∫⁻ x, ENNReal.ofReal ((a + Y x) ^ (2 * k)) ∂ν
        ≤ ∫⁻ x, ENNReal.ofReal (2 ^ (2 * k - 1)) * (ENNReal.ofReal (a ^ (2 * k)) +
          ENNReal.ofReal (Y x ^ (2 * k))) ∂ν := lintegral_mono hpt
      _ = ENNReal.ofReal (2 ^ (2 * k - 1)) * (ENNReal.ofReal (a ^ (2 * k)) +
          ∫⁻ x, ENNReal.ofReal (Y x ^ (2 * k)) ∂ν) := by
        rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top,
          lintegral_add_left measurable_const, lintegral_const, measure_univ, mul_one]
      _ ≤ _ := by
        gcongr
        exact hsg.lintegral_pow_le hYm (by positivity) hk
  have hY2i : Integrable (fun x => Y x ^ 2) ν := by
    have hfin : ∫⁻ x, ENNReal.ofReal (Y x ^ 2) ∂ν ≠ ∞ :=
      ne_top_of_le_ne_top ENNReal.ofReal_ne_top (hsg.lintegral_sq_le hYm (by positivity))
    exact (lintegral_ofReal_ne_top_iff_integrable (hYm.pow_const 2).aestronglyMeasurable
      (Filter.Eventually.of_forall fun x => sq_nonneg _)).1 hfin
  have hYi : Integrable Y ν :=
    ((memLp_two_iff_integrable_sq hYm.aestronglyMeasurable).2 hY2i).integrable one_le_two
  refine ⟨?_, ?_, ?_⟩
  · have hfun : (fun x => (a + Y x) ^ 2) = fun x => a ^ 2 + (2 * a) * Y x + Y x ^ 2 := by
      funext x; ring
    have hi1 : Integrable (fun x => a ^ 2 + (2 * a) * Y x) ν :=
      (integrable_const _).add (hYi.const_mul _)
    rw [hfun, integral_add hi1 hY2i,
      integral_add (integrable_const _) (hYi.const_mul _), integral_const, integral_const_mul,
      hmean, hvar]
    simp [ha]
  · have h := hmom 2 (by norm_num)
    have e : ENNReal.ofReal (2 ^ (2 * 2 - 1)) * (ENNReal.ofReal (a ^ (2 * 2)) +
        ENNReal.ofReal (2 * ((2 : ℕ)! : ℝ) * (2 * (K ^ 2 * σ ^ 2)) ^ 2)) =
        ENNReal.ofReal (8 * (a ^ 4 + 16 * K ^ 4 * σ ^ 4)) := by
      rw [← ENNReal.ofReal_add ((even_two_mul 2).pow_nonneg a) (by positivity),
        ← ENNReal.ofReal_mul (by positivity)]
      congr 1; norm_num [Nat.factorial]; ring
    rw [e] at h
    refine (le_of_eq_of_le (by simp) h).trans (ENNReal.ofReal_le_ofReal ?_)
    have hK4 : (1 : ℝ) ≤ K ^ 4 := one_le_pow₀ hK
    have hP : 0 ≤ a ^ 2 := sq_nonneg a
    have hQ : 0 ≤ σ ^ 2 := sq_nonneg σ
    have : a ^ 4 + σ ^ 4 ≤ 1 := by nlinarith [mul_nonneg hP hQ]
    nlinarith [mul_nonneg (sub_nonneg.2 hK4) (sq_nonneg (a ^ 2)),
      mul_nonneg (sub_nonneg.2 hK4) (sq_nonneg (σ ^ 2)), pow_nonneg hK0.le 4]
  · intro k hk
    refine (hmom k (by omega)).trans ?_
    rw [← ENNReal.ofReal_add (by exact (even_two_mul k).pow_nonneg _) (by positivity),
      ← ENNReal.ofReal_mul (by positivity)]
    refine ENNReal.ofReal_le_ofReal ?_
    have hk1 : (1 : ℝ) ≤ (k ! : ℝ) := by exact_mod_cast Nat.factorial_pos k
    have hK2 : (1 : ℝ) ≤ 2 * K ^ 2 := by nlinarith
    have hc : (1 : ℝ) ≤ (2 * K ^ 2) ^ k := one_le_pow₀ hK2
    have h1 : a ^ (2 * k) ≤ 1 := by rw [pow_mul]; exact pow_le_one₀ (sq_nonneg a) ha1
    have h2' : (2 * (K ^ 2 * σ ^ 2)) ^ k ≤ (2 * K ^ 2) ^ k :=
      pow_le_pow_left₀ (by positivity) (by nlinarith [sq_nonneg K, sq_nonneg σ]) k
    have h3 : a ^ (2 * k) ≤ (k ! : ℝ) * (2 * K ^ 2) ^ k := by nlinarith
    have hpow : (2 : ℝ) ^ (2 * k - 1) * 2 = 4 ^ k := by
      obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
      have : 2 * (j + 1) - 1 = 2 * j + 1 := by omega
      rw [this, pow_succ, pow_mul]; norm_num
      rw [pow_succ]; ring
    have h8 : (8 * K ^ 2) ^ k = 4 ^ k * (2 * K ^ 2) ^ k := by
      rw [← mul_pow]; congr 1; ring
    calc (2 : ℝ) ^ (2 * k - 1) * (a ^ (2 * k) + 2 * (k ! : ℝ) * (2 * (K ^ 2 * σ ^ 2)) ^ k)
        ≤ 2 ^ (2 * k - 1) * ((k ! : ℝ) * (2 * K ^ 2) ^ k + 2 * (k ! : ℝ) * (2 * K ^ 2) ^ k) := by
          gcongr
      _ = ((2 : ℝ) ^ (2 * k - 1) * 2) * (3 / 2) * ((k ! : ℝ) * (2 * K ^ 2) ^ k) := by ring
      _ = _ := by rw [hpow, h8]; ring

end B2Tails

end SmcBvs
