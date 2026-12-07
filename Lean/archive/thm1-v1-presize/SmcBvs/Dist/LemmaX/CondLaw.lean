import SmcBvs.Dist.LemmaX.Noise

/-!
# Lemma X: conditional laws of the posterior (X.md §6 inputs; Neon CP2b M1)

Per-model slices of the posterior numerator, and the two conditional laws used by the good-model step (§6):
* `v | S, y ∼ IG(ν, b_S)`, `b_S = b₀ + Q_S/2` (already proved: `cond_law_integral`); its tail (F1) is
  `igMeasure_tail` (below), i.e. `b_S / v ∼ Gamma(ν, 1)` (X.md l.133: "Given `(S, y)`, `β_S/v ∼ Gamma(ν, 1)`");
* `θ | v, S, y ∼ N(m_S, n v H_S^{-1})`, `m_S = slabMean`, so `A(θ − m_S) ∼ N(0, v M_S)` and
  `‖A(θ − m_S)‖²/v` is stochastically at most `χ²_{rank M_S}` (X.md l.135); `cond_theta` is its (F2) tail.
-/

set_option linter.unusedSectionVars false

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Matrix

namespace SmcBvs.LX

variable {n p : ℕ}

open Classical in
/-- The slice of the posterior numerator at the model `S`: `∫_{v>0}∫_θ 1_E · joint` (so that
`postNum D E = ∑_{S ∈ Ω} modelMass D S E`, by `rfl`). -/
def modelMass (D : Data n p) (S : Finset (Fin p)) (E : DrawEvent p) : ℝ≥0∞ :=
  ∫⁻ v in Set.Ioi (0 : ℝ), ∫⁻ θ : S → ℝ, if E S θ v then ENNReal.ofReal (joint D S θ v) else 0

theorem postNum_eq_sum (D : Data n p) (E : DrawEvent p) :
    postNum D E = ∑ S ∈ Omega D, modelMass D S E := rfl

section IGTail
open ProbabilityTheory

lemma ig_gamma_pt {ν β g : ℝ} (hβ : 0 < β) (hg : 0 < g) :
    β / g ^ 2 * igDens ν β (β / g) = gammaPDFReal ν 1 g := by
  unfold igDens gammaPDFReal
  have hbg : 0 < β / g := div_pos hβ hg
  rw [if_pos hbg, if_pos hg.le]
  have e1 : -β / (β / g) = -(1 * g) := by field_simp
  rw [e1, Real.div_rpow hβ.le hg.le, Real.one_rpow]
  have e2 : β ^ (-ν - 1) = β ^ (-ν) / β := by
    rw [Real.rpow_sub hβ, Real.rpow_one]
  have e3 : g ^ (-ν - 1) = g ^ (-ν) / g := by
    rw [Real.rpow_sub hg, Real.rpow_one]
  have e4 : β ^ ν * β ^ (-ν) = 1 := by
    rw [← Real.rpow_add hβ]; simp
  have e5 : g ^ (ν - 1) = g ^ ν / g := by rw [Real.rpow_sub hg, Real.rpow_one]
  have e6 : g ^ ν * g ^ (-ν) = 1 := by rw [← Real.rpow_add hg]; simp
  have hgn : 0 < g ^ ν := Real.rpow_pos_of_pos hg _
  have hgm : 0 < g ^ (-ν) := Real.rpow_pos_of_pos hg _
  rw [e2, e3, e5]
  field_simp
  rw [e4, mul_comm (g ^ (-ν)), e6]

/-- **Tail of the conditional law of `v`** (F1; X.md l.133): with `β/v ∼ Gamma(ν, 1)`,
`IG(ν, β)(β/v ≥ ν + √(2νt) + t  or  β/v ≤ ν − √(2νt)) ≤ 2e^{−t}`. (Push forward `gammaMeasure` by `g ↦ β/g`;
`gammaMeasure_upper`, `gammaMeasure_lower`.) -/
theorem igMeasure_tail {ν β t : ℝ} (hν : 0 < ν) (hβ : 0 < β) (ht : 0 < t) :
    igMeasure ν β {v | ν + Real.sqrt (2 * ν * t) + t ≤ β / v ∨ β / v ≤ ν - Real.sqrt (2 * ν * t)}
      ≤ ENNReal.ofReal (2 * Real.exp (-t)) := by
  set a : ℝ := ν + Real.sqrt (2 * ν * t) + t with ha
  set b : ℝ := ν - Real.sqrt (2 * ν * t) with hb
  set s : Set ℝ := Set.Ioi 0 ∩ ({g | a ≤ g} ∪ {g | g ≤ b}) with hs
  have hsm : MeasurableSet s :=
    measurableSet_Ioi.inter ((measurableSet_le measurable_const measurable_id).union
      (measurableSet_le measurable_id measurable_const))
  set f : ℝ → ℝ := fun g => β / g with hf
  have hinj : Set.InjOn f s := by
    intro x hx y hy hxy
    have hx0 : 0 < x := hx.1
    have hy0 : 0 < y := hy.1
    simp only [hf] at hxy
    field_simp at hxy
    nlinarith
  have hder : ∀ x ∈ s, HasDerivWithinAt f (-β / x ^ 2) s x := by
    intro x hx
    have hx0 : x ≠ 0 := hx.1.ne'
    have := (hasDerivAt_inv hx0).const_mul β
    have h2 : HasDerivAt f (-β / x ^ 2) x := by
      convert this using 1
      · funext y; simp [hf, div_eq_mul_inv]
      · field_simp
    exact h2.hasDerivWithinAt
  have himg := lintegral_image_eq_lintegral_abs_deriv_mul hsm hder hinj
    (fun v => ENNReal.ofReal (igDens ν β v))
  have hsub : {v | a ≤ β / v ∨ β / v ≤ b} ⊆ f '' s ∪ Set.Iic 0 := by
    intro v hv
    by_cases hv0 : 0 < v
    · left
      refine ⟨β / v, ⟨div_pos hβ hv0, ?_⟩, ?_⟩
      · exact hv
      · simp only [hf]; field_simp
    · right; exact not_lt.mp hv0
  have hIic : igMeasure ν β (Set.Iic 0) = 0 := by
    unfold igMeasure
    rw [withDensity_apply _ measurableSet_Iic]
    refine (setLIntegral_congr_fun measurableSet_Iic (g := fun _ => 0) ?_).trans (by simp)
    intro v hv
    have : ¬ (0 < v) := not_lt.mpr hv
    simp [igDens, this]
  have h1 : igMeasure ν β (f '' s) = gammaMeasure ν 1 s := by
    unfold igMeasure gammaMeasure
    rw [withDensity_apply' _ (f '' s), withDensity_apply _ hsm, himg]
    refine setLIntegral_congr_fun hsm ?_
    intro g hg
    have hg0 : 0 < g := hg.1
    have := ig_gamma_pt (ν := ν) hβ hg0
    simp only [hf, gammaPDF]
    rw [← this, abs_div, abs_neg, abs_of_pos hβ, abs_of_pos (by positivity : (0 : ℝ) < g ^ 2),
      ← ENNReal.ofReal_mul (by positivity)]
  have h2 : gammaMeasure ν 1 s ≤ ENNReal.ofReal (2 * Real.exp (-t)) := by
    have hu := gammaMeasure_upper hν ht
    have hl := gammaMeasure_lower hν ht
    calc gammaMeasure ν 1 s ≤ gammaMeasure ν 1 ({g | a ≤ g} ∪ {g | g ≤ b}) :=
          measure_mono Set.inter_subset_right
      _ ≤ gammaMeasure ν 1 {g | a ≤ g} + gammaMeasure ν 1 {g | g ≤ b} := measure_union_le _ _
      _ ≤ ENNReal.ofReal (Real.exp (-t)) + ENNReal.ofReal (Real.exp (-t)) := add_le_add hu hl
      _ = ENNReal.ofReal (2 * Real.exp (-t)) := by
          rw [← ENNReal.ofReal_add (Real.exp_pos _).le (Real.exp_pos _).le]; congr 1; ring
  calc _ ≤ igMeasure ν β (f '' s ∪ Set.Iic 0) := measure_mono hsub
    _ ≤ igMeasure ν β (f '' s) + igMeasure ν β (Set.Iic 0) := measure_union_le _ _
    _ ≤ _ := by rw [hIic, add_zero, h1]; exact h2

end IGTail

section Generic
variable {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ] [DecidableEq ι]

/-- Pointwise Gaussian form of `slabG · likG` in `θ` (the factorisation inside `lem_slab_lintegral`). -/
lemma slabG_mul_likG_eq {n : ℕ} (hn : 1 ≤ n) (A : Matrix ι κ ℝ) (Y : ι → ℝ) {v : ℝ} (hv : 0 < v)
    (θ : κ → ℝ) :
    slabG n A v θ * likG A Y v θ =
      ((2 * Real.pi) ^ (-(Fintype.card κ : ℝ) / 2) * Real.sqrt (Aᵀ * A + 1).det
        * ((n : ℝ) * v) ^ (-(Fintype.card κ : ℝ) / 2)
        * (2 * Real.pi * v) ^ (-(Fintype.card ι : ℝ) / 2) * Real.exp (-(Qscore n A Y) / (2 * v)))
      * Real.exp (-((θ - slabMean n A Y) ⬝ᵥ ((1 / ((n : ℝ) * v)) • Hmat n A) *ᵥ (θ - slabMean n A Y) / 2)) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  set N : ℝ := (n : ℝ) * v with hNdef
  have hN : 0 < N := mul_pos hn' hv
  set m := slabMean n A Y with hm
  set H := Hmat n A with hH
  have hJ := J_eq_Qscore_add hn A Y θ
  set q := (θ - m) ⬝ᵥ H *ᵥ (θ - m) with hq
  have hBq : (θ - m) ⬝ᵥ ((1 / N) • H) *ᵥ (θ - m) = q / N := by
    rw [smul_mulVec, dotProduct_smul, smul_eq_mul]; field_simp; exact hq.symm
  unfold slabG likG
  rw [hBq]
  set t := θ ⬝ᵥ (Aᵀ * A + 1) *ᵥ θ with ht
  set r := (Y - A *ᵥ θ) ⬝ᵥ (Y - A *ᵥ θ) with hr
  have hr' : r = Qscore n A Y + q / n - t / n := by
    have : r + t / n = Qscore n A Y + q / n := hJ
    linarith
  have hexp : Real.exp (-t / (2 * n * v)) * Real.exp (-r / (2 * v))
      = Real.exp (-(Qscore n A Y) / (2 * v)) * Real.exp (-(q / N / 2)) := by
    rw [← Real.exp_add, ← Real.exp_add]
    congr 1
    rw [hr', hNdef]
    field_simp
    ring
  calc _ = (2 * Real.pi) ^ (-(Fintype.card κ : ℝ) / 2) * Real.sqrt (Aᵀ * A + 1).det
        * ((n : ℝ) * v) ^ (-(Fintype.card κ : ℝ) / 2)
        * (2 * Real.pi * v) ^ (-(Fintype.card ι : ℝ) / 2)
        * (Real.exp (-t / (2 * n * v)) * Real.exp (-r / (2 * v))) := by ring
    _ = _ := by rw [hexp]; ring

lemma quad_H_ge {n : ℕ} (A : Matrix ι κ ℝ) (w : κ → ℝ) :
    ((n : ℝ) + 1) * ((A *ᵥ w) ⬝ᵥ (A *ᵥ w)) ≤ w ⬝ᵥ Hmat n A *ᵥ w := by
  have h1 : w ⬝ᵥ (Aᵀ * A) *ᵥ w = (A *ᵥ w) ⬝ᵥ (A *ᵥ w) := by
    rw [← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec, Matrix.vecMul_transpose]
  have h2 : w ⬝ᵥ Hmat n A *ᵥ w = ((n : ℝ) + 1) * (w ⬝ᵥ (Aᵀ * A) *ᵥ w) + w ⬝ᵥ w := by
    unfold Hmat
    rw [Matrix.add_mulVec, Matrix.smul_mulVec, Matrix.one_mulVec, dotProduct_add, dotProduct_smul,
      smul_eq_mul]
  rw [h2, h1]
  have : 0 ≤ w ⬝ᵥ w := by
    unfold dotProduct; exact Finset.sum_nonneg fun i _ => mul_self_nonneg _
  linarith


/-- **(F2) tail of the conditional Gaussian law of `θ`**, generic form: with `w = θ − m`,
`∫ 1{ v(2k log 2 + 4t) < ‖A w‖² } slabG·likG ≤ e^{−t} ∫ slabG·likG`. -/
theorem gauss_tail_generic {n : ℕ} (hn : 1 ≤ n) (A : Matrix ι κ ℝ) (Y : ι → ℝ) {v t : ℝ} (hv : 0 < v)
    (ht : 0 ≤ t) :
    (∫⁻ θ : κ → ℝ,
        if v * (2 * (Fintype.card κ : ℝ) * Real.log 2 + 4 * t) <
            (A *ᵥ (θ - slabMean n A Y)) ⬝ᵥ (A *ᵥ (θ - slabMean n A Y))
          then ENNReal.ofReal (slabG n A v θ * likG A Y v θ) else 0)
      ≤ ENNReal.ofReal (Real.exp (-t)) * ∫⁻ θ : κ → ℝ, ENNReal.ofReal (slabG n A v θ * likG A Y v θ) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  set N : ℝ := (n : ℝ) * v with hNdef
  have hN : 0 < N := mul_pos hn' hv
  set m := slabMean n A Y with hm
  set k : ℝ := (Fintype.card κ : ℝ) with hk
  set c' : ℝ := v * (2 * k * Real.log 2 + 4 * t) with hc'
  set κ₀ : ℝ := (2 * Real.pi) ^ (-(Fintype.card κ : ℝ) / 2) * Real.sqrt (Aᵀ * A + 1).det
        * ((n : ℝ) * v) ^ (-(Fintype.card κ : ℝ) / 2)
        * (2 * Real.pi * v) ^ (-(Fintype.card ι : ℝ) / 2) * Real.exp (-(Qscore n A Y) / (2 * v)) with hκ₀
  have hκ0 : 0 ≤ κ₀ := by positivity
  set B₀ : Matrix κ κ ℝ := (1 / N) • Hmat n A with hB₀
  set B₁ : Matrix κ κ ℝ := (1 / 2 : ℝ) • B₀ with hB₁
  have hB₀pd : B₀.PosDef := (posDef_Hmat n A).smul (by positivity)
  have hB₁pd : B₁.PosDef := hB₀pd.smul (by norm_num)
  -- the full integral
  have hI₀ : ∫⁻ θ : κ → ℝ, ENNReal.ofReal (slabG n A v θ * likG A Y v θ)
      = ENNReal.ofReal κ₀ * ENNReal.ofReal ((2 * Real.pi) ^ ((Fintype.card κ : ℝ) / 2) * B₀.det ^ (-(1 : ℝ) / 2)) := by
    have hmeas : Measurable (fun θ : κ → ℝ =>
        ENNReal.ofReal (Real.exp (-((θ - m) ⬝ᵥ B₀ *ᵥ (θ - m) / 2)))) := by
      refine Measurable.ennreal_ofReal (Real.measurable_exp.comp ?_)
      refine Continuous.measurable ?_
      unfold dotProduct Matrix.mulVec
      fun_prop
    have e : ∀ θ : κ → ℝ, slabG n A v θ * likG A Y v θ =
        κ₀ * Real.exp (-((θ - m) ⬝ᵥ B₀ *ᵥ (θ - m) / 2)) := fun θ => slabG_mul_likG_eq hn A Y hv θ
    simp_rw [e, ENNReal.ofReal_mul hκ0]
    rw [lintegral_const_mul _ hmeas, lintegral_exp_neg_quad_shift hB₀pd m]
  -- the dominating integral
  have hI₁ : ∫⁻ θ : κ → ℝ, ENNReal.ofReal (Real.exp (-((θ - m) ⬝ᵥ B₁ *ᵥ (θ - m) / 2)))
      = ENNReal.ofReal ((2 * Real.pi) ^ ((Fintype.card κ : ℝ) / 2) * B₁.det ^ (-(1 : ℝ) / 2)) :=
    lintegral_exp_neg_quad_shift hB₁pd m
  have hdet : B₁.det = (1 / 2 : ℝ) ^ Fintype.card κ * B₀.det := by
    rw [hB₁, Matrix.det_smul]
  have hdetpos : 0 < B₀.det := hB₀pd.det_pos
  have hrpow : B₁.det ^ (-(1 : ℝ) / 2) = (2 : ℝ) ^ (k / 2) * B₀.det ^ (-(1 : ℝ) / 2) := by
    rw [hdet, Real.mul_rpow (by positivity) hdetpos.le, hk]
    congr 1
    rw [show (1 / 2 : ℝ) = (2 : ℝ)⁻¹ by norm_num, inv_pow, ← Real.rpow_natCast, Real.inv_rpow (by norm_num),
      ← Real.rpow_neg (by norm_num), ← Real.rpow_mul (by norm_num)]
    congr 1
    ring
  have hexp : Real.exp (-(c' / (4 * v))) * (2 : ℝ) ^ (k / 2) = Real.exp (-t) := by
    have h2 : (2 : ℝ) ^ (k / 2) = Real.exp (k / 2 * Real.log 2) := by
      rw [Real.rpow_def_of_pos (by norm_num)]; ring_nf
    rw [h2, ← Real.exp_add]
    congr 1
    rw [hc']
    field_simp
    ring
  -- pointwise domination
  have hpt : ∀ θ : κ → ℝ,
      (if c' < (A *ᵥ (θ - m)) ⬝ᵥ (A *ᵥ (θ - m)) then ENNReal.ofReal (slabG n A v θ * likG A Y v θ) else 0)
        ≤ ENNReal.ofReal (κ₀ * Real.exp (-(c' / (4 * v)))) *
          ENNReal.ofReal (Real.exp (-((θ - m) ⬝ᵥ B₁ *ᵥ (θ - m) / 2))) := by
    intro θ
    split_ifs with hc
    · have e : slabG n A v θ * likG A Y v θ =
          κ₀ * Real.exp (-((θ - m) ⬝ᵥ B₀ *ᵥ (θ - m) / 2)) := slabG_mul_likG_eq hn A Y hv θ
      rw [e, ← ENNReal.ofReal_mul (by positivity)]
      apply ENNReal.ofReal_le_ofReal
      rw [mul_assoc κ₀ (Real.exp _) (Real.exp _), ← Real.exp_add]
      refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ?_) hκ0
      have hH := quad_H_ge (n := n) A (θ - m)
      have hB : (θ - m) ⬝ᵥ B₀ *ᵥ (θ - m) = ((θ - m) ⬝ᵥ Hmat n A *ᵥ (θ - m)) / N := by
        rw [hB₀, smul_mulVec, dotProduct_smul, smul_eq_mul]; field_simp
      have hB1 : (θ - m) ⬝ᵥ B₁ *ᵥ (θ - m) = ((θ - m) ⬝ᵥ B₀ *ᵥ (θ - m)) / 2 := by
        rw [hB₁, smul_mulVec, dotProduct_smul, smul_eq_mul]; ring
      rw [hB1, hB]
      have hq : c' / v ≤ ((θ - m) ⬝ᵥ Hmat n A *ᵥ (θ - m)) / N := by
        rw [div_le_div_iff₀ hv hN]
        have hdd : 0 ≤ (A *ᵥ (θ - m)) ⬝ᵥ (A *ᵥ (θ - m)) := by
          unfold dotProduct; exact Finset.sum_nonneg fun i _ => mul_self_nonneg _
        have h1 : c' * N ≤ ((A *ᵥ (θ - m)) ⬝ᵥ (A *ᵥ (θ - m))) * N :=
          mul_le_mul_of_nonneg_right hc.le hN.le
        have h2 := mul_le_mul_of_nonneg_right hH hv.le
        have h3 : 0 ≤ ((A *ᵥ (θ - m)) ⬝ᵥ (A *ᵥ (θ - m))) * v := mul_nonneg hdd hv.le
        rw [hNdef] at h1 ⊢
        nlinarith
      have h4 : c' / (4 * v) ≤ ((θ - m) ⬝ᵥ Hmat n A *ᵥ (θ - m)) / N / 4 := by
        have : c' / (4 * v) = (c' / v) / 4 := by field_simp
        rw [this]; linarith
      linarith
    · exact zero_le
  calc (∫⁻ θ : κ → ℝ, if c' < (A *ᵥ (θ - m)) ⬝ᵥ (A *ᵥ (θ - m)) then
          ENNReal.ofReal (slabG n A v θ * likG A Y v θ) else 0)
      ≤ ∫⁻ θ : κ → ℝ, ENNReal.ofReal (κ₀ * Real.exp (-(c' / (4 * v)))) *
          ENNReal.ofReal (Real.exp (-((θ - m) ⬝ᵥ B₁ *ᵥ (θ - m) / 2))) := lintegral_mono hpt
    _ = ENNReal.ofReal (κ₀ * Real.exp (-(c' / (4 * v)))) *
          ENNReal.ofReal ((2 * Real.pi) ^ ((Fintype.card κ : ℝ) / 2) * B₁.det ^ (-(1 : ℝ) / 2)) := by
        have hmeas : Measurable (fun θ : κ → ℝ =>
            ENNReal.ofReal (Real.exp (-((θ - m) ⬝ᵥ B₁ *ᵥ (θ - m) / 2)))) := by
          refine Measurable.ennreal_ofReal (Real.measurable_exp.comp ?_)
          refine Continuous.measurable ?_
          unfold dotProduct Matrix.mulVec
          fun_prop
        rw [lintegral_const_mul _ hmeas, hI₁]
    _ = ENNReal.ofReal (Real.exp (-t)) * (ENNReal.ofReal κ₀ *
          ENNReal.ofReal ((2 * Real.pi) ^ ((Fintype.card κ : ℝ) / 2) * B₀.det ^ (-(1 : ℝ) / 2))) := by
        rw [← ENNReal.ofReal_mul hκ0, ← ENNReal.ofReal_mul (by positivity),
          ← ENNReal.ofReal_mul (Real.exp_pos _).le, hrpow]
        congr 1
        rw [← hexp]
        ring
    _ = _ := by rw [hI₀]
end Generic

/-- **Conditional Gaussian law of `θ` given `(S, v, y)`** (Neon CP2b M1; X.md l.135), tail form:
`slab·IG·lik` is, in `θ`, proportional to `N(m_S, n v H_S^{-1})` (`Qscore_eq_J_at_min`-type completion of the
square, `slabMean = m_S`); hence `A(θ − m_S) ∼ N(0, v M_S)` and by (F2) [`lem_chi_a`, `chiSqMgf_proj`, rank
`M_S ≤ |S|`] the set `{‖A(θ − m_S)‖² > v(2|S| log 2 + 4t)}` has conditional mass `≤ e^{−t}`. -/
theorem cond_theta (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p)) {v t : ℝ} (hv : 0 < v) (ht : 0 ≤ t) :
    (∫⁻ θ : S → ℝ,
        if v * (2 * S.card * Real.log 2 + 4 * t) <
            (Aof D S *ᵥ (θ - slabMean n (Aof D S) (ystd D))) ⬝ᵥ
              (Aof D S *ᵥ (θ - slabMean n (Aof D S) (ystd D)))
          then ENNReal.ofReal (joint D S θ v) else 0)
      ≤ ENNReal.ofReal (Real.exp (-t)) * ∫⁻ θ : S → ℝ, ENNReal.ofReal (joint D S θ v) := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hc0 : 0 ≤ modelPrior D S * igDens a0 b0 v :=
    mul_nonneg (modelPrior_nonneg D S) (igDens_nonneg a0_pos b0_pos.le v)
  have hj : ∀ θ : S → ℝ, ENNReal.ofReal (joint D S θ v) =
      ENNReal.ofReal (modelPrior D S * igDens a0 b0 v) *
        ENNReal.ofReal (slabG n (Aof D S) v θ * likG (Aof D S) (ystd D) v θ) := by
    intro θ
    rw [← ENNReal.ofReal_mul hc0]
    congr 1
    unfold joint
    rw [slabDens_eq, lik_eq]; ring
  have hg := gauss_tail_generic (n := n) hn (Aof D S) (ystd D) hv ht
  simp only [Fintype.card_coe] at hg
  have hite : ∀ θ : S → ℝ,
      (if v * (2 * S.card * Real.log 2 + 4 * t) <
            (Aof D S *ᵥ (θ - slabMean n (Aof D S) (ystd D))) ⬝ᵥ
              (Aof D S *ᵥ (θ - slabMean n (Aof D S) (ystd D)))
          then ENNReal.ofReal (joint D S θ v) else 0) =
      ENNReal.ofReal (modelPrior D S * igDens a0 b0 v) *
        (if v * (2 * S.card * Real.log 2 + 4 * t) <
            (Aof D S *ᵥ (θ - slabMean n (Aof D S) (ystd D))) ⬝ᵥ
              (Aof D S *ᵥ (θ - slabMean n (Aof D S) (ystd D)))
          then ENNReal.ofReal (slabG n (Aof D S) v θ * likG (Aof D S) (ystd D) v θ) else 0) := by
    intro θ
    split_ifs <;> simp [hj θ]
  simp_rw [hite, hj]
  rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, lintegral_const_mul' _ _ ENNReal.ofReal_ne_top,
    mul_left_comm]
  exact mul_le_mul_right hg _

end SmcBvs.LX
