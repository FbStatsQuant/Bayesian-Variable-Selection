import Mathlib
import SmcBvs.Hellinger.Basic

/-!
# L-HELL: Hellinger reduction (`Theory_work/Dept/wave2/shared/L-HELL.md` v1.0; W3-DIST Lemma H, `H.md`)

Proved (all in `namespace SmcBvs`, no `sorry`):
* `phi_eq`, `sqrt_phi_mul_phi`, `lintegral_sqrt_phi_mul`: closed form of the affinity of two univariate normals
  (`H.md` Claim 1): `∫ √(φ(y;m₁,v₁) φ(y;m₂,v₂)) dy = affA v₁ v₂ * affB v₁ v₂ (m₁ - m₂)`,
  `affA = √(2√(v₁v₂)/(v₁+v₂))`, `affB = exp(-d²/(4(v₁+v₂)))`. Proved from the pointwise factorisation
  `√(φ₁φ₂) = affA·affB·φ(y; m̄, w)` and `∫ φ = 1`, no axiom G1 is needed.
* `lintegral_aff_eq`, `hellAff_eq_integral` (`H.md` Claim 2, Tonelli over the common `x`-marginal);
  guard **G-b** `hellAff_mem_Icc` (the affinity `∈ [0,1]`) and `hellinger_sq` (`hellinger² = 1 - affinity`,
  so `toReal` and `√` in the definition of `hellinger` are harmless);
* `pointwise_bound` (`H.md` H.4 / (H.1)), `hellinger_sq_le`: **(H-pop) for a general target** `(m†, σ†²)`;
  `dH_sq_le`: (H-pop) for the truth `f*` (Lean's `dH`);
* `H_id`: the in-sample identities (H-id) under the model equation.

Not stated: the second inequality of (H-pop), `E_x min{1,·} ≤ E_x Δ²/(4σ*²)` (may be `+∞`; it is the trivial
`min{1,z} ≤ z`), and (H-in).
-/

noncomputable section
open MeasureTheory ProbabilityTheory Real
namespace SmcBvs

lemma phi_eq {μ s y : ℝ} (hs : 0 < s) :
    phi μ s y = (Real.sqrt (2 * Real.pi * s))⁻¹ * Real.exp (-(y - μ) ^ 2 / (2 * s)) := by
  unfold phi gaussianPDFReal
  have : ((s.toNNReal : NNReal) : ℝ) = s := Real.coe_toNNReal _ hs.le
  rw [this]

lemma phi_nonneg (μ s y : ℝ) : 0 ≤ phi μ s y := gaussianPDFReal_nonneg _ _ _

lemma phi_of_nonpos {μ s y : ℝ} (hs : s ≤ 0) : phi μ s y = 0 := by
  unfold phi gaussianPDFReal
  have : s.toNNReal = 0 := Real.toNNReal_of_nonpos hs
  simp [this]

/-- pointwise factorisation of the geometric mean of two normal densities -/
lemma sqrt_phi_mul_phi {m₁ m₂ s₁ s₂ : ℝ} (h₁ : 0 < s₁) (h₂ : 0 < s₂) (y : ℝ) :
    Real.sqrt (phi m₁ s₁ y * phi m₂ s₂ y) =
      Real.sqrt (2 * Real.sqrt (s₁ * s₂) / (s₁ + s₂)) * Real.exp (-(m₁ - m₂) ^ 2 / (4 * (s₁ + s₂)))
        * phi ((m₁ * s₂ + m₂ * s₁) / (s₁ + s₂)) (2 * s₁ * s₂ / (s₁ + s₂)) y := by
  have hw : 0 < 2 * s₁ * s₂ / (s₁ + s₂) := by positivity
  rw [phi_eq h₁, phi_eq h₂, phi_eq hw]
  set t := Real.sqrt (s₁ * s₂) with ht
  have ht0 : 0 < t := Real.sqrt_pos.2 (mul_pos h₁ h₂)
  have ht2 : t ^ 2 = s₁ * s₂ := Real.sq_sqrt (mul_pos h₁ h₂).le
  have hA : 0 < 2 * t / (s₁ + s₂) := by positivity
  set w := 2 * s₁ * s₂ / (s₁ + s₂) with hwdef
  have hsq : (Real.sqrt (2 * Real.sqrt (s₁ * s₂) / (s₁ + s₂)) * Real.exp (-(m₁ - m₂) ^ 2 / (4 * (s₁ + s₂)))
        * ((Real.sqrt (2 * Real.pi * w))⁻¹ * Real.exp (-(y - (m₁ * s₂ + m₂ * s₁) / (s₁ + s₂)) ^ 2 / (2 * w)))) ^ 2
      = (Real.sqrt (2 * Real.pi * s₁))⁻¹ * Real.exp (-(y - m₁) ^ 2 / (2 * s₁)) *
        ((Real.sqrt (2 * Real.pi * s₂))⁻¹ * Real.exp (-(y - m₂) ^ 2 / (2 * s₂))) := by
    have c1 : Real.sqrt (2 * Real.pi * s₁) * Real.sqrt (2 * Real.pi * s₂) = 2 * Real.pi * t := by
      rw [← Real.sqrt_mul (by positivity), ht,
        show 2 * Real.pi * s₁ * (2 * Real.pi * s₂) = (2 * Real.pi) ^ 2 * (s₁ * s₂) by ring,
        Real.sqrt_mul (by positivity), Real.sqrt_sq (by positivity)]
    have c2 : (Real.sqrt (2 * Real.pi * w)) ^ 2 = 2 * Real.pi * w := Real.sq_sqrt (by positivity)
    have c3 : (Real.sqrt (2 * t / (s₁ + s₂))) ^ 2 = 2 * t / (s₁ + s₂) := Real.sq_sqrt hA.le
    have hexp : Real.exp (-(m₁ - m₂) ^ 2 / (4 * (s₁ + s₂))) ^ 2 *
        Real.exp (-(y - (m₁ * s₂ + m₂ * s₁) / (s₁ + s₂)) ^ 2 / (2 * w)) ^ 2
        = Real.exp (-(y - m₁) ^ 2 / (2 * s₁)) * Real.exp (-(y - m₂) ^ 2 / (2 * s₂)) := by
      rw [← Real.exp_nat_mul, ← Real.exp_nat_mul, ← Real.exp_add, ← Real.exp_add]
      congr 1
      rw [hwdef]
      push_cast
      field_simp
      ring
    have hconst : 2 * t / (s₁ + s₂) * ((2 * Real.pi * w))⁻¹ = (2 * Real.pi * t)⁻¹ := by
      rw [hwdef]
      have : t ^ 2 = s₁ * s₂ := ht2
      field_simp
      nlinarith [this]
    calc _ = (Real.sqrt (2 * t / (s₁ + s₂))) ^ 2 * ((Real.sqrt (2 * Real.pi * w))⁻¹) ^ 2 *
          (Real.exp (-(m₁ - m₂) ^ 2 / (4 * (s₁ + s₂))) ^ 2 *
            Real.exp (-(y - (m₁ * s₂ + m₂ * s₁) / (s₁ + s₂)) ^ 2 / (2 * w)) ^ 2) := by ring
      _ = (2 * Real.pi * t)⁻¹ * (Real.exp (-(y - m₁) ^ 2 / (2 * s₁)) * Real.exp (-(y - m₂) ^ 2 / (2 * s₂))) := by
        rw [hexp, c3, inv_pow, c2, ← mul_assoc, hconst, mul_assoc]
      _ = _ := by rw [← c1, mul_inv]; ring
  have hnn : 0 ≤ Real.sqrt (2 * t / (s₁ + s₂)) * Real.exp (-(m₁ - m₂) ^ 2 / (4 * (s₁ + s₂)))
        * ((Real.sqrt (2 * Real.pi * w))⁻¹ * Real.exp (-(y - (m₁ * s₂ + m₂ * s₁) / (s₁ + s₂)) ^ 2 / (2 * w))) := by
    positivity
  rw [← hsq, Real.sqrt_sq hnn]

/-- `A = (2 √(v₁v₂)/(v₁+v₂))^{1/2}` of Claim 1. -/
def affA (v₁ v₂ : ℝ) : ℝ := Real.sqrt (2 * Real.sqrt (v₁ * v₂) / (v₁ + v₂))

/-- `B = exp(-(m₁-m₂)²/(4(v₁+v₂)))` of Claim 1. -/
def affB (v₁ v₂ d : ℝ) : ℝ := Real.exp (-d ^ 2 / (4 * (v₁ + v₂)))

lemma two_sqrt_le {v s : ℝ} (hv : 0 < v) (hs : 0 < s) : 2 * Real.sqrt (v * s) ≤ v + s := by
  have ht2 : Real.sqrt (v * s) ^ 2 = v * s := Real.sq_sqrt (mul_pos hv hs).le
  nlinarith [sq_nonneg (v - s), Real.sqrt_nonneg (v * s)]

lemma affA_pos {v s : ℝ} (hv : 0 < v) (hs : 0 < s) : 0 < affA v s := by
  unfold affA
  have := Real.sqrt_pos.2 (mul_pos hv hs)
  exact Real.sqrt_pos.2 (by positivity)

lemma affA_le_one {v s : ℝ} (hv : 0 < v) (hs : 0 < s) : affA v s ≤ 1 := by
  unfold affA
  rw [Real.sqrt_le_one]
  rw [div_le_one (by positivity)]
  exact two_sqrt_le hv hs

lemma affB_pos (v₁ v₂ d : ℝ) : 0 < affB v₁ v₂ d := Real.exp_pos _

lemma affB_le_one {v₁ v₂ : ℝ} (h₁ : 0 < v₁) (h₂ : 0 < v₂) (d : ℝ) : affB v₁ v₂ d ≤ 1 := by
  unfold affB
  rw [Real.exp_le_one_iff]
  have : 0 < 4 * (v₁ + v₂) := by positivity
  have : 0 ≤ d ^ 2 / (4 * (v₁ + v₂)) := by positivity
  rw [neg_div]; linarith

/-- closed form of the affinity of two normals (`H.md` Claim 1), as a lintegral. -/
lemma lintegral_sqrt_phi_mul {m₁ m₂ s₁ s₂ : ℝ} (h₁ : 0 < s₁) (h₂ : 0 < s₂) :
    ∫⁻ y, ENNReal.ofReal (Real.sqrt (phi m₁ s₁ y * phi m₂ s₂ y))
      = ENNReal.ofReal (affA s₁ s₂ * affB s₁ s₂ (m₁ - m₂)) := by
  have hw : 0 < 2 * s₁ * s₂ / (s₁ + s₂) := by positivity
  simp_rw [sqrt_phi_mul_phi h₁ h₂]
  have hK : 0 ≤ affA s₁ s₂ * affB s₁ s₂ (m₁ - m₂) := (mul_pos (affA_pos h₁ h₂) (affB_pos _ _ _)).le
  have e : ∀ y, ENNReal.ofReal (Real.sqrt (2 * Real.sqrt (s₁ * s₂) / (s₁ + s₂)) *
      Real.exp (-(m₁ - m₂) ^ 2 / (4 * (s₁ + s₂))) *
      phi ((m₁ * s₂ + m₂ * s₁) / (s₁ + s₂)) (2 * s₁ * s₂ / (s₁ + s₂)) y)
      = ENNReal.ofReal (affA s₁ s₂ * affB s₁ s₂ (m₁ - m₂)) *
        ENNReal.ofReal (gaussianPDFReal ((m₁ * s₂ + m₂ * s₁) / (s₁ + s₂))
          (2 * s₁ * s₂ / (s₁ + s₂)).toNNReal y) := by
    intro y
    rw [← ENNReal.ofReal_mul hK]; rfl
  simp_rw [e]
  rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  have hne : (2 * s₁ * s₂ / (s₁ + s₂)).toNNReal ≠ 0 := by
    intro h; rw [Real.toNNReal_eq_zero] at h; linarith
  simp only [lintegral_gaussianPDFReal_eq_one _ hne, mul_one]
  
/-- `H.md` (H.1): the pointwise bound `1 - A B ≤ (v/s - 1)² + min{1, d²/(4s)}`. -/
lemma pointwise_bound {v s : ℝ} (hv : 0 < v) (hs : 0 < s) (d : ℝ) :
    1 - affA v s * affB v s d ≤ (v / s - 1) ^ 2 + min 1 (d ^ 2 / (4 * s)) := by
  set t := Real.sqrt (v * s) with ht
  have ht0 : 0 < t := Real.sqrt_pos.2 (mul_pos hv hs)
  have ht2 : t ^ 2 = v * s := Real.sq_sqrt (mul_pos hv hs).le
  have h2t : 2 * t ≤ v + s := two_sqrt_le hv hs
  have hvs : 0 < v + s := by positivity
  set A := affA v s with hA
  set B := affB v s d with hB
  have hA0 : 0 < A := affA_pos hv hs
  have hA1 : A ≤ 1 := affA_le_one hv hs
  have hB0 : 0 < B := affB_pos _ _ _
  have hB1 : B ≤ 1 := affB_le_one hv hs d
  -- (b)
  have hA2 : A ^ 2 = 2 * t / (v + s) := by
    rw [hA]; unfold affA; rw [Real.sq_sqrt (by positivity)]
  have hb : 1 - A ≤ (v / s - 1) ^ 2 := by
    have h1 : 1 - A ≤ 1 - A ^ 2 := by nlinarith
    refine h1.trans ?_
    rw [hA2]
    have e : (v / s - 1) ^ 2 = (v - s) ^ 2 / s ^ 2 := by field_simp
    rw [e, show 1 - 2 * t / (v + s) = (v + s - 2 * t) / (v + s) by field_simp, div_le_div_iff₀ hvs (by positivity)]
    have hN : (v + s - 2 * t) * (v + s + 2 * t) = (v - s) ^ 2 := by nlinarith
    have hN0 : 0 ≤ v + s - 2 * t := by linarith
    calc (v + s - 2 * t) * s ^ 2 ≤ (v + s - 2 * t) * ((v + s) * (v + s + 2 * t)) := by
          apply mul_le_mul_of_nonneg_left _ hN0
          nlinarith
      _ = (v - s) ^ 2 * (v + s) := by rw [← hN]; ring
  -- (c)
  have hc : 1 - B ≤ min 1 (d ^ 2 / (4 * s)) := by
    apply le_min
    · linarith
    · have hz : d ^ 2 / (4 * (v + s)) ≤ d ^ 2 / (4 * s) := by
        apply div_le_div_of_nonneg_left (sq_nonneg d) (by positivity) (by linarith)
      have := Real.add_one_le_exp (-(d ^ 2 / (4 * (v + s))))
      have e : B = Real.exp (-(d ^ 2 / (4 * (v + s)))) := by rw [hB]; unfold affB; rw [neg_div]
      rw [e]; linarith
  nlinarith [mul_nonneg (sub_nonneg.2 hA1) (sub_nonneg.2 hB1)]

section Hell
variable {q : ℕ}

lemma measurable_phi_comp {m : (Fin q → ℝ) → ℝ} (hm : Measurable m) (v : ℝ) :
    Measurable fun z : (Fin q → ℝ) × ℝ => phi (m z.1) v z.2 := by
  unfold phi gaussianPDFReal
  have h1 : Measurable fun z : (Fin q → ℝ) × ℝ => m z.1 := hm.comp measurable_fst
  have h2 : Measurable fun z : (Fin q → ℝ) × ℝ => z.2 := measurable_snd
  fun_prop

/-- The Hellinger affinity `∫∫ √(f g) Px(dx) dy` (as a real number), the quantity inside `hellinger`. -/
def hellAff (Px : Measure (Fin q → ℝ)) (m₁ : (Fin q → ℝ) → ℝ) (v₁ : ℝ)
    (m₂ : (Fin q → ℝ) → ℝ) (v₂ : ℝ) : ℝ :=
  (∫⁻ z, ENNReal.ofReal (Real.sqrt (phi (m₁ z.1) v₁ z.2 * phi (m₂ z.1) v₂ z.2))
    ∂(Px.prod volume)).toReal

lemma hellinger_eq (Px : Measure (Fin q → ℝ)) (m₁ : (Fin q → ℝ) → ℝ) (v₁ : ℝ)
    (m₂ : (Fin q → ℝ) → ℝ) (v₂ : ℝ) :
    hellinger Px m₁ v₁ m₂ v₂ = Real.sqrt (1 - hellAff Px m₁ v₁ m₂ v₂) := rfl

/-- Claim 2 (Tonelli over the common `x`-marginal), lintegral form. -/
lemma lintegral_aff_eq (Px : Measure (Fin q → ℝ)) [IsProbabilityMeasure Px]
    {m₁ m₂ : (Fin q → ℝ) → ℝ} (h₁ : Measurable m₁) (h₂ : Measurable m₂) {v₁ v₂ : ℝ}
    (hv₁ : 0 < v₁) (hv₂ : 0 < v₂) :
    ∫⁻ z, ENNReal.ofReal (Real.sqrt (phi (m₁ z.1) v₁ z.2 * phi (m₂ z.1) v₂ z.2)) ∂(Px.prod volume)
      = ∫⁻ x, ENNReal.ofReal (affA v₁ v₂ * affB v₁ v₂ (m₁ x - m₂ x)) ∂Px := by
  have hmeas : Measurable fun z : (Fin q → ℝ) × ℝ =>
      ENNReal.ofReal (Real.sqrt (phi (m₁ z.1) v₁ z.2 * phi (m₂ z.1) v₂ z.2)) :=
    ENNReal.measurable_ofReal.comp
      (((measurable_phi_comp h₁ v₁).mul (measurable_phi_comp h₂ v₂)).sqrt)
  rw [lintegral_prod _ hmeas.aemeasurable]
  refine lintegral_congr fun x => ?_
  exact lintegral_sqrt_phi_mul (m₁ := m₁ x) (m₂ := m₂ x) hv₁ hv₂

lemma hellAff_eq_integral (Px : Measure (Fin q → ℝ)) [IsProbabilityMeasure Px]
    {m₁ m₂ : (Fin q → ℝ) → ℝ} (h₁ : Measurable m₁) (h₂ : Measurable m₂) {v₁ v₂ : ℝ}
    (hv₁ : 0 < v₁) (hv₂ : 0 < v₂) :
    hellAff Px m₁ v₁ m₂ v₂ = ∫ x, affA v₁ v₂ * affB v₁ v₂ (m₁ x - m₂ x) ∂Px := by
  unfold hellAff
  rw [lintegral_aff_eq Px h₁ h₂ hv₁ hv₂, integral_eq_lintegral_of_nonneg_ae]
  · exact Filter.Eventually.of_forall fun x => (mul_pos (affA_pos hv₁ hv₂) (affB_pos _ _ _)).le
  · unfold affB
    exact (by fun_prop : Measurable fun x => affA v₁ v₂ * Real.exp (-(m₁ x - m₂ x) ^ 2 / (4 * (v₁ + v₂)))).aestronglyMeasurable

/-- **Guard G-b.** The Hellinger affinity lies in `[0, 1]`; hence `hellinger² = 1 - affinity`. -/
lemma hellAff_mem_Icc (Px : Measure (Fin q → ℝ)) [IsProbabilityMeasure Px]
    {m₁ m₂ : (Fin q → ℝ) → ℝ} (h₁ : Measurable m₁) (h₂ : Measurable m₂) (v₁ v₂ : ℝ) :
    0 ≤ hellAff Px m₁ v₁ m₂ v₂ ∧ hellAff Px m₁ v₁ m₂ v₂ ≤ 1 := by
  refine ⟨ENNReal.toReal_nonneg, ?_⟩
  by_cases hv : 0 < v₁ ∧ 0 < v₂
  · unfold hellAff
    rw [lintegral_aff_eq Px h₁ h₂ hv.1 hv.2]
    have : ∫⁻ x, ENNReal.ofReal (affA v₁ v₂ * affB v₁ v₂ (m₁ x - m₂ x)) ∂Px ≤ 1 := by
      calc _ ≤ ∫⁻ _x, 1 ∂Px := lintegral_mono fun x => by
              rw [← ENNReal.ofReal_one]
              exact ENNReal.ofReal_le_ofReal
                (by nlinarith [affA_le_one hv.1 hv.2, affB_pos v₁ v₂ (m₁ x - m₂ x), affA_pos hv.1 hv.2,
                  affB_le_one hv.1 hv.2 (m₁ x - m₂ x)])
        _ = 1 := by simp
    exact ENNReal.toReal_le_of_le_ofReal zero_le_one (by simpa using this)
  · have h0 : ∀ z : (Fin q → ℝ) × ℝ, phi (m₁ z.1) v₁ z.2 * phi (m₂ z.1) v₂ z.2 = 0 := by
      intro z
      rcases not_and_or.1 hv with h | h
      · rw [phi_of_nonpos (not_lt.1 h)]; simp
      · rw [phi_of_nonpos (not_lt.1 h)]; simp
    unfold hellAff
    simp [h0]

lemma hellinger_sq (Px : Measure (Fin q → ℝ)) [IsProbabilityMeasure Px]
    {m₁ m₂ : (Fin q → ℝ) → ℝ} (h₁ : Measurable m₁) (h₂ : Measurable m₂) (v₁ v₂ : ℝ) :
    hellinger Px m₁ v₁ m₂ v₂ ^ 2 = 1 - hellAff Px m₁ v₁ m₂ v₂ := by
  rw [hellinger_eq, Real.sq_sqrt (by linarith [(hellAff_mem_Icc Px h₁ h₂ v₁ v₂).2])]

lemma integrable_of_unit_bound (Px : Measure (Fin q → ℝ)) [IsProbabilityMeasure Px]
    {f : (Fin q → ℝ) → ℝ} (hf : Measurable f) (h0 : ∀ x, 0 ≤ f x) (h1 : ∀ x, f x ≤ 1) :
    Integrable f Px :=
  Integrable.of_bound hf.aestronglyMeasurable 1 (Filter.Eventually.of_forall fun x => by
    rw [Real.norm_eq_abs, abs_of_nonneg (h0 x)]; exact h1 x)

/-- **(H-pop), general target** (`L-HELL.md` §3; `H.md` H.2–H.5): for any law `Px`, Borel conditional
means `m₁` (fitted) and `m₂` (target `m†`), `v > 0`, `σ†² > 0`,
`d_H² ≤ (v/σ†² - 1)² + E_x min{1, Δ(x)²/(4σ†²)}`, `Δ = m₁ - m₂`. -/
theorem hellinger_sq_le (Px : Measure (Fin q → ℝ)) [IsProbabilityMeasure Px]
    {m₁ m₂ : (Fin q → ℝ) → ℝ} (h₁ : Measurable m₁) (h₂ : Measurable m₂) {v s : ℝ}
    (hv : 0 < v) (hs : 0 < s) :
    hellinger Px m₁ v m₂ s ^ 2 ≤
      (v / s - 1) ^ 2 + ∫ x, min 1 ((m₁ x - m₂ x) ^ 2 / (4 * s)) ∂Px := by
  rw [hellinger_sq Px h₁ h₂, hellAff_eq_integral Px h₁ h₂ hv hs]
  have hABm : Measurable fun x => affA v s * affB v s (m₁ x - m₂ x) := by
    unfold affB; fun_prop
  have hABi : Integrable (fun x => affA v s * affB v s (m₁ x - m₂ x)) Px :=
    integrable_of_unit_bound Px hABm (fun x => (mul_pos (affA_pos hv hs) (affB_pos _ _ _)).le)
      (fun x => by nlinarith [affA_le_one hv hs, affB_pos v s (m₁ x - m₂ x), affA_pos hv hs,
        affB_le_one hv hs (m₁ x - m₂ x)])
  have hminm : Measurable fun x => min 1 ((m₁ x - m₂ x) ^ 2 / (4 * s)) := by fun_prop
  have hmini : Integrable (fun x => min 1 ((m₁ x - m₂ x) ^ 2 / (4 * s))) Px :=
    integrable_of_unit_bound Px hminm (fun x => le_min zero_le_one (by positivity)) (fun x => min_le_left _ _)
  have e1 : 1 - ∫ x, affA v s * affB v s (m₁ x - m₂ x) ∂Px
      = ∫ x, (1 - affA v s * affB v s (m₁ x - m₂ x)) ∂Px := by
    rw [integral_sub (integrable_const _) hABi]; simp
  have e2 : (v / s - 1) ^ 2 + ∫ x, min 1 ((m₁ x - m₂ x) ^ 2 / (4 * s)) ∂Px
      = ∫ x, ((v / s - 1) ^ 2 + min 1 ((m₁ x - m₂ x) ^ 2 / (4 * s))) ∂Px := by
    rw [integral_add (integrable_const _) hmini]; simp
  rw [e1, e2]
  exact integral_mono ((integrable_const _).sub hABi) ((integrable_const _).add hmini)
    (fun x => pointwise_bound hv hs _)

end Hell

section HId
variable {n p : ℕ}

/-- `(C Xʳ c)_i = ∑_j (x_ij - x̄_j) c_j`. -/
def centMean (D : Data n p) (c : Fin p → ℝ) (i : Fin n) : ℝ := ∑ j, (xcol D j i - xbar D j) * c j

/-- `μ̂ = s_y X_S θ` (fitted centred mean, response scale). -/
def fitCent (D : Data n p) (S : Finset (Fin p)) (θ : S → ℝ) (i : Fin n) : ℝ := sy D * XSθ D S θ i

lemma fitCent_eq (D : Data n p) (S : Finset (Fin p)) (θ : S → ℝ) (i : Fin n) :
    fitCent D S θ i = centMean D (betaOrig D S θ) i := by
  unfold fitCent XSθ centMean
  rw [Finset.mul_sum]
  rw [← Finset.sum_subset (Finset.subset_univ S) (fun j _ hj => by simp [betaOrig, hj])]
  rw [← Finset.sum_coe_sort S]
  refine Finset.sum_congr rfl fun j _ => ?_
  simp only [betaOrig, j.2, ↓reduceDIte, Xstd]
  ring

lemma sum_cent_eq_zero (hn : n ≠ 0) (D : Data n p) (c : Fin p → ℝ) :
    ∑ i, centMean D c i = 0 := by
  unfold centMean
  rw [Finset.sum_comm]
  refine Finset.sum_eq_zero fun j _ => ?_
  rw [← Finset.sum_mul]
  have : ∑ i, (xcol D j i - xbar D j) = 0 := by
    rw [Finset.sum_sub_distrib]
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    unfold xbar smean
    have : (n : ℝ) ≠ 0 := by exact_mod_cast hn
    field_simp
    simp
  rw [this, zero_mul]

lemma ybar_model (hn : n ≠ 0) (D : Data n p) (α : ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ)
    (hy : ∀ i, yraw D i = α + ∑ j, xcol D j i * β j + ε i) :
    ybar D = α + ∑ j, xbar D j * β j + smean ε := by
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn
  unfold ybar smean
  simp_rw [hy, Finset.sum_add_distrib]
  rw [Finset.sum_comm]
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, ← Finset.sum_mul]
  unfold xbar smean
  simp_rw [Finset.sum_mul, div_mul_eq_mul_div, ← Finset.sum_div]
  field_simp
  simp only [Finset.sum_mul]

/-- **(H-id)** (`L-HELL.md` §3; `H.md` H.6): under the model equation `y = α 1 + Xʳ β + ε`,
`Δ_i = ε̄ + (μ̂ - μ)_i`, `1ᵀ(μ̂ - μ) = 0`, `n⁻¹ ∑ Δ_i² = ε̄² + ‖μ̂ - μ‖²/n`, with `μ = C Xʳ β` and
`μ̂ = s_y X_S θ`; no retained-set hypothesis is needed (a dropped column contributes `0` to both sides). -/
theorem H_id (hn : n ≠ 0) (D : Data n p) (α : ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ)
    (hy : ∀ i, yraw D i = α + ∑ j, xcol D j i * β j + ε i) (S : Finset (Fin p)) (θ : S → ℝ) :
    (∀ i, fittedMean D S θ (D i).1 - (α + ∑ j, (D i).1 j * β j)
        = smean ε + (fitCent D S θ i - centMean D β i)) ∧
    ∑ i, (fitCent D S θ i - centMean D β i) = 0 ∧
    (∑ i, (fittedMean D S θ (D i).1 - (α + ∑ j, (D i).1 j * β j)) ^ 2) / n
      = smean ε ^ 2 + (∑ i, (fitCent D S θ i - centMean D β i) ^ 2) / n := by
  have hn' : (n : ℝ) ≠ 0 := by exact_mod_cast hn
  have hΔ : ∀ i, fittedMean D S θ (D i).1 - (α + ∑ j, (D i).1 j * β j)
      = smean ε + (fitCent D S θ i - centMean D β i) := by
    intro i
    rw [fitCent_eq]
    unfold fittedMean centMean
    rw [ybar_model hn D α β ε hy]
    have : ∀ j, (D i).1 j = xcol D j i := fun j => rfl
    simp_rw [this]
    simp only [sub_mul, Finset.sum_sub_distrib]
    ring
  have hsum : ∑ i, (fitCent D S θ i - centMean D β i) = 0 := by
    simp_rw [fitCent_eq]
    rw [Finset.sum_sub_distrib, sum_cent_eq_zero hn, sum_cent_eq_zero hn]; simp
  refine ⟨hΔ, hsum, ?_⟩
  have key : ∑ i, (smean ε + (fitCent D S θ i - centMean D β i)) ^ 2
      = n * smean ε ^ 2 + ∑ i, (fitCent D S θ i - centMean D β i) ^ 2 := by
    have e : ∀ i, (smean ε + (fitCent D S θ i - centMean D β i)) ^ 2
        = smean ε ^ 2 + (2 * smean ε) * (fitCent D S θ i - centMean D β i)
          + (fitCent D S θ i - centMean D β i) ^ 2 := fun i => by ring
    simp_rw [e, Finset.sum_add_distrib, ← Finset.mul_sum, hsum]
    simp
  simp_rw [hΔ]
  rw [key]
  field_simp

end HId

section DH
variable {n : ℕ}

lemma measurable_fittedMean {p : ℕ} (D : Data n p) (S : Finset (Fin p)) (θ : S → ℝ) :
    Measurable (fittedMean D S θ) := by
  unfold fittedMean
  fun_prop

lemma measurable_trueMean (tr : TruthSeq) (n : ℕ) : Measurable (tr.trueMean n) := by
  unfold TruthSeq.trueMean
  fun_prop

/-- **(H-pop) for the truth** `f*` (`L-HELL.md` §3, first bullet; `H.md` H.1): for every data set, every
draw `(S, θ, v)` (standardised scale) with positive original-unit variance `s_y² v > 0`, and `σ* ≠ 0`,
`d_H(f, f*)² ≤ (s_y² v/σ*² - 1)² + E_x min{1, Δ(x)²/(4σ*²)}`, `Δ = fittedMean - α* - xᵀβ*`.
The `(v/σ*² - 1)²` term needs no side condition: the source has none either (`H.md:35–40`). -/
theorem dH_sq_le (tr : TruthSeq) (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) (θ : S → ℝ) (v : ℝ)
    (hv : 0 < sigma2Orig D v) (hσ : tr.σ n ≠ 0) :
    dH tr n D S θ v ^ 2 ≤ (sigma2Orig D v / tr.σ n ^ 2 - 1) ^ 2 +
      ∫ x, min 1 ((fittedMean D S θ x - tr.trueMean n x) ^ 2 / (4 * tr.σ n ^ 2)) ∂(tr.Px n) :=
  hellinger_sq_le (tr.Px n) (measurable_fittedMean D S θ) (measurable_trueMean tr n) hv
    (by positivity)

end DH

end SmcBvs
