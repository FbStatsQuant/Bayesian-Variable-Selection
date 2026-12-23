import SmcBvs.Cor3.Statement
import SmcBvs.Hellinger.Reduction
import SmcBvs.Design.LDes
import SmcBvs.Cor2G.DetFacts
import SmcBvs.ThmM.PopM0
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Analysis.Convex.SpecificFunctions.Basic
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# Corollary 3 (`cor:coef`): deterministic Hellinger lemmas

Source: `Manuscript/jrssb_draft/appendix/A5_cor3.tex`, §`A5:hell`.
* `lemma_A5_A`: Lemma `A5:A` (affinity and its two marginal bounds); the variance bound of Lemma `A5:V`.
* `lemma_A5_PZ`: the Paley–Zygmund step in the proof of Lemma `A5:HL`.
* `lemma_A5_SB`: the paragraph "Small ball" in the proof of Lemma `A5:ID`.
* `lemma_A5_ID`: Lemma `A5:ID`, without its conclusion on the intercept, which no main uses.
-/

noncomputable section
open scoped BigOperators ENNReal Matrix Topology
open MeasureTheory ProbabilityTheory Filter
namespace SmcBvs.Cor3

/-- A5:A. Joint affinity and its two marginal lower bounds on squared distance. -/
theorem lemma_A5_A {k : ℕ} (Px : Measure (Fin k → ℝ)) [IsProbabilityMeasure Px]
    {m₁ m₀ : (Fin k → ℝ) → ℝ} (h₁ : Measurable m₁) (h₀ : Measurable m₀)
    {v s : ℝ} (hv : 0 < v) (hs : 0 < s) :
    1 - hellinger Px m₁ v m₀ s ^ 2 = affA v s * ∫ x, affB v s (m₁ x - m₀ x) ∂Px ∧
    1 - affA v s ≤ hellinger Px m₁ v m₀ s ^ 2 ∧
    (∫ x, 1 - affB v s (m₁ x - m₀ x) ∂Px) ≤ hellinger Px m₁ v m₀ s ^ 2 := by
  let B := fun x => affB v s (m₁ x - m₀ x)
  have hi : Integrable B Px := integrable_of_unit_bound Px
    (by dsimp [B, affB]; fun_prop) (fun _ => (affB_pos _ _ _).le) (fun _ => affB_le_one hv hs _)
  have hB : (∫ x, B x ∂Px) ≤ 1 := by
    simpa using integral_mono hi (integrable_const (1 : ℝ)) (fun x => affB_le_one hv hs (m₁ x - m₀ x))
  have hB₀ : 0 ≤ ∫ x, B x ∂Px := integral_nonneg fun x => (affB_pos _ _ _).le
  rw [hellinger_sq Px h₁ h₀, hellAff_eq_integral Px h₁ h₀ hv hs, integral_const_mul]
  change 1 - (1 - affA v s * ∫ x, B x ∂Px) = affA v s * (∫ x, B x ∂Px) ∧
    1 - affA v s ≤ 1 - affA v s * (∫ x, B x ∂Px) ∧
    (∫ x, 1 - B x ∂Px) ≤ 1 - affA v s * (∫ x, B x ∂Px)
  refine ⟨by ring, ?_, ?_⟩
  · linarith [mul_le_mul_of_nonneg_left hB (affA_pos hv hs).le]
  · rw [integral_sub (integrable_const _) hi]
    simp only [integral_const, probReal_univ, one_smul]
    linarith [mul_le_mul_of_nonneg_right (affA_le_one hv hs) hB₀]

/-- A5:V. A small variance-affinity deficit controls the original variance ratio. -/
theorem lemma_A5_V {v s ε : ℝ} (hv : 0 < v) (hs : 0 < s) (he : 0 ≤ ε)
    (he' : ε ≤ 1 / 4) (ha : 1 - affA v s ≤ ε ^ 2) :
    |v / s - 1| ≤ 8 * ε ∧ v + s ≤ 4 * s := by
  let r := Real.sqrt (v / s)
  have hr : 0 ≤ r := Real.sqrt_nonneg _
  have hr2 : r ^ 2 = v / s := Real.sq_sqrt (by positivity)
  have hvs : r ^ 2 * s = v := (eq_div_iff hs.ne').mp hr2
  have hroot : Real.sqrt (v * s) = r * s := by
    have hsq : (r * s) ^ 2 = v * s := by rw [← hvs]; ring
    rw [← hsq, Real.sqrt_sq (mul_nonneg hr hs.le)]
  have hA : affA v s ^ 2 * (1 + r ^ 2) = 2 * r := by
    unfold affA
    rw [Real.sq_sqrt (by positivity), hroot, ← hvs]
    field_simp [hs.ne', show r ^ 2 * s + s ≠ 0 by positivity]
    ring
  have hdef : 1 - affA v s ^ 2 ≤ 2 * ε ^ 2 := by
    nlinarith [sq_nonneg (1 - affA v s)]
  have hquad : (1 - r) ^ 2 ≤ 2 * ε ^ 2 * (1 + r ^ 2) := by
    nlinarith only [hA, mul_le_mul_of_nonneg_right hdef (show 0 ≤ 1 + r ^ 2 by positivity)]
  have hsmall : 2 * ε ^ 2 ≤ 1 / 8 := by nlinarith [mul_self_le_mul_self he he']
  have hb : 7 * r ^ 2 - 16 * r + 7 ≤ 0 := by
    nlinarith only [hquad, mul_le_mul_of_nonneg_right hsmall (show 0 ≤ 1 + r ^ 2 by positivity)]
  have hr' : r ≤ 17 / 10 := by
    by_contra! h
    nlinarith [sq_nonneg (r - 17 / 10)]
  have hsum : 1 + r ^ 2 ≤ 4 := by nlinarith [mul_self_le_mul_self hr hr']
  have hdiff : |r - 1| ≤ (29 / 10) * ε := by
    have hsq : (r - 1) ^ 2 ≤ 8 * ε ^ 2 := by
      nlinarith only [hquad, mul_le_mul_of_nonneg_left hsum (show 0 ≤ 2 * ε ^ 2 by positivity)]
    exact abs_le_of_sq_le_sq (by nlinarith only [hsq, sq_nonneg ε]) (by positivity)
  constructor
  · rw [← hr2, show r ^ 2 - 1 = (r - 1) * (r + 1) by ring, abs_mul, abs_of_nonneg (by linarith : 0 ≤ r + 1)]
    calc |r - 1| * (r + 1) ≤ (29 / 10 * ε) * (27 / 10) :=
          mul_le_mul hdiff (by linarith) (by linarith) (by positivity)
      _ ≤ _ := by linarith
  · nlinarith only [hvs, mul_le_mul_of_nonneg_right hsum hs.le]

/-- The Paley–Zygmund step in the proof of `A5:HL`, including non-Borel representatives in L². The measurable hull of
the upper event has exactly its outer probability. -/
theorem lemma_A5_PZ {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ]
    (Y : Ω → ℝ) (h₀ : ∀ x, 0 ≤ Y x) (hY : MemLp Y 2 μ) (h₂ : 0 < ∫ x, Y x ^ 2 ∂μ) :
    (∫ x, Y x ∂μ) ^ 2 / (4 * ∫ x, Y x ^ 2 ∂μ) ≤
      (μ {x | (1 / 2) * (∫ y, Y y ∂μ) < Y x}).toReal := by
  classical
  let m := ∫ x, Y x ∂μ
  let q := ∫ x, Y x ^ 2 ∂μ
  let S := {x | (1 / 2) * m < Y x}
  let T := toMeasurable μ S
  have ht : MeasurableSet T := measurableSet_toMeasurable μ S
  have hm : 0 ≤ m := integral_nonneg h₀
  have hq : 0 < q := h₂
  have hind := (integrable_const (μ := μ) (4 * q ^ 2)).indicator ht
  -- On the upper event, complete the square (m Y - 2 q)².
  -- Outside its measurable hull, Y ≤ m / 2 already gives the bound.
  have h := integral_mono ((hY.integrable one_le_two).const_mul (4 * m * q))
    (((integrable_const (2 * m ^ 2 * q)).add (hY.integrable_sq.const_mul (m ^ 2))).add hind)
    (show ∀ x, 4 * m * q * Y x ≤ 2 * m ^ 2 * q + m ^ 2 * Y x ^ 2 +
      T.indicator (fun _ => 4 * q ^ 2) x by
      intro x
      by_cases hx : x ∈ T
      · rw [Set.indicator_of_mem hx]
        nlinarith only [sq_nonneg (m * Y x - 2 * q), mul_nonneg (sq_nonneg m) hq.le]
      · rw [Set.indicator_of_notMem hx]
        have hy : Y x ≤ (1 / 2) * m := le_of_not_gt fun hy => hx (subset_toMeasurable μ S hy)
        nlinarith only [mul_le_mul_of_nonneg_left hy (show 0 ≤ 4 * m * q by positivity),
          mul_nonneg (sq_nonneg m) (sq_nonneg (Y x))])
  change (∫ x, 4 * m * q * Y x ∂μ) ≤ ∫ x, 2 * m ^ 2 * q + m ^ 2 * Y x ^ 2 +
    T.indicator (fun _ => 4 * q ^ 2) x ∂μ at h
  have hA : Integrable (fun x => 2 * m ^ 2 * q + m ^ 2 * Y x ^ 2) μ :=
    (integrable_const (2 * m ^ 2 * q)).add (hY.integrable_sq.const_mul (m ^ 2))
  have e1 : (∫ x, 2 * m ^ 2 * q + m ^ 2 * Y x ^ 2 + T.indicator (fun _ => 4 * q ^ 2) x ∂μ) =
      (∫ x, 2 * m ^ 2 * q + m ^ 2 * Y x ^ 2 ∂μ) + ∫ x, T.indicator (fun _ => 4 * q ^ 2) x ∂μ :=
    integral_add hA hind
  have e2 : (∫ x, 2 * m ^ 2 * q + m ^ 2 * Y x ^ 2 ∂μ) =
      (∫ _x, 2 * m ^ 2 * q ∂μ) + ∫ x, m ^ 2 * Y x ^ 2 ∂μ :=
    integral_add (integrable_const (2 * m ^ 2 * q)) (hY.integrable_sq.const_mul (m ^ 2))
  have e3 : (∫ x, m ^ 2 * Y x ^ 2 ∂μ) = m ^ 2 * q := integral_const_mul (m ^ 2) (fun x => Y x ^ 2)
  have e4 : (∫ x, 4 * m * q * Y x ∂μ) = 4 * m * q * m := integral_const_mul (4 * m * q) Y
  have e5 : (∫ _x : Ω, 2 * m ^ 2 * q ∂μ) = 2 * m ^ 2 * q := by
    simp only [integral_const, probReal_univ, one_smul]
  have e6 : (∫ x, T.indicator (fun _ => 4 * q ^ 2) x ∂μ) = μ.real T * (4 * q ^ 2) := by
    rw [integral_indicator_const _ ht, smul_eq_mul]
  have h' : 4 * m * q * m ≤ 2 * m ^ 2 * q + m ^ 2 * q + μ.real T * (4 * q ^ 2) := by
    linarith [h, e1, e2, e3, e4, e5, e6]
  have hcancel : m ^ 2 * q ≤ (μ.real T * (4 * q)) * q := by nlinarith only [h']
  have hbound : m ^ 2 ≤ μ.real T * (4 * q) := le_of_mul_le_mul_right hcancel hq
  have hT : μ.real T = (μ S).toReal := by
    show (μ (toMeasurable μ S)).toReal = (μ S).toReal
    rw [measure_toMeasurable]
  change m ^ 2 / (4 * q) ≤ (μ S).toReal
  rw [← hT]
  exact (div_le_iff₀ (by positivity : (0 : ℝ) < 4 * q)).2 hbound

/-- The centered fourth-moment estimate, including the degenerate variance case. -/
theorem subG_fourth {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    {ξ : Ω → ℝ} (hm : Measurable ξ) {L σ : ℝ} (hsg : SubG ξ μ (L ^ 2 * σ ^ 2)) :
    Integrable (fun x => ξ x ^ 4) μ ∧ (∫ x, ξ x ^ 4 ∂μ) ≤ 16 * L ^ 4 * σ ^ 4 := by
  have h := hsg.lintegral_pow_le hm (by positivity) (k := 2) (by decide)
  have hb : (∫⁻ x, ENNReal.ofReal (ξ x ^ 4) ∂μ) ≤ ENNReal.ofReal (16 * L ^ 4 * σ ^ 4) := by
    calc _ ≤ ENNReal.ofReal (2 * ((2 : ℕ).factorial : ℝ) * (2 * (L ^ 2 * σ ^ 2)) ^ 2) := h
         _ = _ := by congr 1; norm_num [Nat.factorial]; ring
  have hnn : ∀ᵐ x ∂μ, 0 ≤ ξ x ^ 4 := Eventually.of_forall fun x => by positivity
  have hmeas : AEStronglyMeasurable (fun x => ξ x ^ 4) μ := (hm.pow_const 4).aestronglyMeasurable
  refine ⟨(lintegral_ofReal_ne_top_iff_integrable hmeas hnn).1
    (ne_top_of_le_ne_top ENNReal.ofReal_ne_top hb), ?_⟩
  rw [integral_eq_lintegral_of_nonneg_ae hnn hmeas]
  exact ENNReal.toReal_le_of_le_ofReal (by positivity) hb

/-- A5:M4. Second and fourth moments of an arbitrary shift of a centered
sub-Gaussian law, with square integrability of the squared shift. -/
theorem lemma_A5_M4 {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) [IsProbabilityMeasure μ]
    {ξ : Ω → ℝ} (hm : Measurable ξ) {L σ : ℝ} (hL : 1 ≤ L)
    (hsg : SubG ξ μ (L ^ 2 * σ ^ 2)) (hm₁ : ∫ x, ξ x ∂μ = 0)
    (hm₂ : ∫ x, ξ x ^ 2 ∂μ = σ ^ 2) (a : ℝ) :
    (∫ x, (a + ξ x) ^ 2 ∂μ) = a ^ 2 + σ ^ 2 ∧
    MemLp (fun x => (a + ξ x) ^ 2) 2 μ ∧
    (∫ x, (a + ξ x) ^ 4 ∂μ) ≤ 128 * L ^ 4 * (∫ x, (a + ξ x) ^ 2 ∂μ) ^ 2 := by
  obtain ⟨hi₄, hb₄⟩ := subG_fourth μ hm hsg
  have hi₂ : Integrable (fun x => ξ x ^ 2) μ :=
    (lintegral_ofReal_ne_top_iff_integrable (hm.pow_const 2).aestronglyMeasurable
      (Eventually.of_forall fun x => sq_nonneg _)).1
        (ne_top_of_le_ne_top ENNReal.ofReal_ne_top (hsg.lintegral_sq_le hm (by positivity)))
  have hi₁ := ((memLp_two_iff_integrable_sq hm.aestronglyMeasurable).2 hi₂).integrable one_le_two
  have shift : (∫ x, (a + ξ x) ^ 2 ∂μ) = a ^ 2 + σ ^ 2 := by
    have e0 : (fun x => (a + ξ x) ^ 2) = fun x => a ^ 2 + 2 * a * ξ x + ξ x ^ 2 := by
      funext x; ring
    have hA : Integrable (fun x => a ^ 2 + 2 * a * ξ x) μ :=
      (integrable_const (a ^ 2)).add (hi₁.const_mul (2 * a))
    have e1 : (∫ x, a ^ 2 + 2 * a * ξ x + ξ x ^ 2 ∂μ) =
        (∫ x, a ^ 2 + 2 * a * ξ x ∂μ) + ∫ x, ξ x ^ 2 ∂μ := integral_add hA hi₂
    have e2 : (∫ x, a ^ 2 + 2 * a * ξ x ∂μ) = (∫ _x, a ^ 2 ∂μ) + ∫ x, 2 * a * ξ x ∂μ :=
      integral_add (integrable_const (a ^ 2)) (hi₁.const_mul (2 * a))
    have e3 : (∫ x, 2 * a * ξ x ∂μ) = 2 * a * ∫ x, ξ x ∂μ := integral_const_mul (2 * a) ξ
    have e4 : (∫ _x : Ω, a ^ 2 ∂μ) = a ^ 2 := by
      simp only [integral_const, probReal_univ, one_smul]
    rw [e0, e1, e2, e3, e4, hm₁, hm₂, mul_zero, add_zero]
  have hpt (x : Ω) : (a + ξ x) ^ 4 ≤ 8 * (a ^ 4 + ξ x ^ 4) := by
    nlinarith only [mul_nonneg (sq_nonneg (a - ξ x)) (sq_nonneg (a + ξ x)),
      mul_nonneg (sq_nonneg (a - ξ x)) (add_nonneg (sq_nonneg a) (sq_nonneg (ξ x)))]
  have hi₀ : Integrable (fun x => a ^ 4 + ξ x ^ 4) μ := (integrable_const (a ^ 4)).add hi₄
  have hdom : Integrable (fun x => 8 * (a ^ 4 + ξ x ^ 4)) μ := hi₀.const_mul 8
  have hi : Integrable (fun x => (a + ξ x) ^ 4) μ :=
    hdom.mono' (by fun_prop : Measurable fun x => (a + ξ x) ^ 4).aestronglyMeasurable
      (Eventually.of_forall fun x => by
        rw [Real.norm_eq_abs, abs_of_nonneg (by positivity : (0 : ℝ) ≤ (a + ξ x) ^ 4)]
        exact hpt x)
  refine ⟨shift, (memLp_two_iff_integrable_sq
    (by fun_prop : Measurable fun x => (a + ξ x) ^ 2).aestronglyMeasurable).2 ?_, ?_⟩
  · have e : (fun x => ((a + ξ x) ^ 2) ^ 2) = fun x => (a + ξ x) ^ 4 := by
      funext x; ring
    show Integrable (fun x => ((a + ξ x) ^ 2) ^ 2) μ
    rw [e]; exact hi
  · have hh := integral_mono hi hdom hpt
    have e1 : (∫ x, 8 * (a ^ 4 + ξ x ^ 4) ∂μ) = 8 * ∫ x, a ^ 4 + ξ x ^ 4 ∂μ :=
      integral_const_mul 8 (fun x => a ^ 4 + ξ x ^ 4)
    have e2 : (∫ x, a ^ 4 + ξ x ^ 4 ∂μ) = (∫ _x, a ^ 4 ∂μ) + ∫ x, ξ x ^ 4 ∂μ :=
      integral_add (integrable_const (a ^ 4)) hi₄
    have e3 : (∫ _x : Ω, a ^ 4 ∂μ) = a ^ 4 := by
      simp only [integral_const, probReal_univ, one_smul]
    rw [e1, e2, e3] at hh
    rw [shift]
    have hL₄ : 1 ≤ L ^ 4 := one_le_pow₀ hL
    nlinarith only [hh, hb₄, mul_nonneg (sub_nonneg.mpr hL₄) (show 0 ≤ a ^ 4 by positivity),
      show 0 ≤ a ^ 4 by positivity, show 0 ≤ L ^ 4 * a ^ 2 * σ ^ 2 by positivity]

/-- The rational chord slope suffices for the sharp cutoff in A5:HL. -/
private lemma exp_deficit {u : ℝ} (hu : 0 ≤ u) :
    (512 / 810 : ℝ) * min 1 u ≤ 1 - Real.exp (-u) := by
  have hc : (512 / 810 : ℝ) ≤ 1 - Real.exp (-1) := by
    rw [Real.exp_neg]
    have h : (Real.exp 1)⁻¹ ≤ 298 / 810 := by
      rw [inv_eq_one_div, div_le_iff₀ (Real.exp_pos _)]
      linarith [Real.exp_one_gt_d9]
    linarith
  by_cases h : u ≤ 1
  · rw [min_eq_right h]
    have hh : Real.exp ((1 - u) * 0 + u * (-1)) ≤
        (1 - u) * Real.exp 0 + u * Real.exp (-1) :=
      convexOn_exp.2 (Set.mem_univ _) (Set.mem_univ _) (sub_nonneg.mpr h) hu (by ring)
    simp only [mul_zero, zero_add, mul_neg, mul_one, Real.exp_zero] at hh
    linarith [mul_le_mul_of_nonneg_right hc hu]
  · rw [min_eq_left (le_of_not_ge h), mul_one]
    linarith [Real.exp_le_exp.mpr (show -u ≤ -1 by linarith)]

/-- Integrate a constant lower bound on the mean-affinity deficit over an event. -/
private lemma deficit_on_event {k : ℕ} (Px : Measure (Fin k → ℝ)) [IsProbabilityMeasure Px]
    {m₁ m₀ : (Fin k → ℝ) → ℝ} (h₁ : Measurable m₁) (h₀ : Measurable m₀)
    {v s : ℝ} (hv : 0 < v) (hs : 0 < s) (S : Set (Fin k → ℝ)) (hS : MeasurableSet S)
    {u : ℝ} (hu : 0 ≤ u) (hcut : ∀ x ∈ S, u ≤ (m₁ x - m₀ x) ^ 2 / (4 * (v + s))) :
    Px.real S * ((512 / 810 : ℝ) * min 1 u) ≤ hellinger Px m₁ v m₀ s ^ 2 := by
  classical
  let c := (512 / 810 : ℝ) * min 1 u
  have hi := integrable_of_unit_bound Px
    (show Measurable (fun x => affB v s (m₁ x - m₀ x)) by unfold affB; fun_prop)
    (fun _ => (affB_pos _ _ _).le) (fun _ => affB_le_one hv hs _)
  have hpt (x) : S.indicator (fun _ => c) x ≤ 1 - affB v s (m₁ x - m₀ x) := by
    by_cases hx : x ∈ S
    · rw [Set.indicator_of_mem hx, affB, neg_div]
      exact (exp_deficit hu).trans (sub_le_sub_left (Real.exp_le_exp.mpr (neg_le_neg (hcut x hx))) 1)
    · rw [Set.indicator_of_notMem hx]
      exact sub_nonneg.mpr (affB_le_one hv hs _)
  have hh := integral_mono ((integrable_const c).indicator hS) ((integrable_const _).sub hi) hpt
  rw [integral_indicator_const c hS, smul_eq_mul] at hh
  exact hh.trans (lemma_A5_A Px h₁ h₀ hv hs).2.2

/-- Convert a fourth-moment bound for a mean difference into the quantitative
fit bound. Work with the unscaled second moment so the zero case is immediate. -/
private lemma fit_of_fourth {k : ℕ} (Px : Measure (Fin k → ℝ)) [IsProbabilityMeasure Px]
    {m₁ m₀ : (Fin k → ℝ) → ℝ} (h₁ : Measurable m₁) (h₀ : Measurable m₀)
    {v σ L ε : ℝ} (hv : 0 < v) (hσ : 0 < σ) (hL : 1 ≤ L)
    (he : 0 ≤ ε) (he' : ε ≤ 1 / (29 * L ^ 2))
    (hd : hellinger Px m₁ v m₀ (σ ^ 2) ≤ ε)
    (hY : MemLp (fun x => (m₁ x - m₀ x) ^ 2) 2 Px)
    (h₄ : (∫ x, (m₁ x - m₀ x) ^ 4 ∂Px) ≤
      128 * L ^ 4 * (∫ x, (m₁ x - m₀ x) ^ 2 ∂Px) ^ 2) :
    (∫ x, (m₁ x - m₀ x) ^ 2 ∂Px) ≤ (CL L * σ * ε) ^ 2 ∧ |v / σ ^ 2 - 1| ≤ 8 * ε := by
  let Y := fun x => (m₁ x - m₀ x) ^ 2
  let q := ∫ x, Y x ∂Px
  have hL₀ : 0 < L := by linarith
  have hL₂ : 1 ≤ L ^ 2 := one_le_pow₀ hL
  have heL := (le_div_iff₀ (by positivity : 0 < 29 * L ^ 2)).mp he'
  have he₄ : ε ≤ 1 / 4 := by nlinarith [mul_le_mul_of_nonneg_left hL₂ he]
  have hd₂ := pow_le_pow_left₀ (show 0 ≤ hellinger Px m₁ v m₀ (σ ^ 2) from Real.sqrt_nonneg _) hd 2
  have hσ₂ : 0 < σ ^ 2 := by positivity
  obtain ⟨hvar, hvsum⟩ := lemma_A5_V hv hσ₂ he he₄ ((lemma_A5_A Px h₁ h₀ hv hσ₂).2.1.trans hd₂)
  refine ⟨?_, hvar⟩
  change q ≤ _
  by_cases hq : 0 < q
  case neg => exact (le_of_not_gt hq).trans (sq_nonneg _)
  let r := ∫ x, Y x ^ 2 ∂Px
  have hr : 0 < r := by
    have hh := ThmM.integral_sq_eq Px inferInstance hY
    change r = q ^ 2 + ∫ x, (Y x - q) ^ 2 ∂Px at hh
    have hnn : 0 ≤ ∫ x, (Y x - q) ^ 2 ∂Px := integral_nonneg fun x => sq_nonneg (Y x - q)
    linarith [hnn, pow_pos hq 2]
  have hr' : r ≤ 128 * L ^ 4 * q ^ 2 := by
    have e : (fun x => ((m₁ x - m₀ x) ^ 2) ^ 2) = fun x => (m₁ x - m₀ x) ^ 4 := by
      funext x; ring
    show (∫ x, ((m₁ x - m₀ x) ^ 2) ^ 2 ∂Px) ≤ 128 * L ^ 4 * (∫ x, (m₁ x - m₀ x) ^ 2 ∂Px) ^ 2
    rw [e]; exact h₄
  let S := {x | (1 / 2) * q < Y x}
  have hS : MeasurableSet S := measurableSet_lt measurable_const ((h₁.sub h₀).pow_const 2)
  have hp : 1 / (512 * L ^ 4) ≤ Px.real S := by
    have hpz := lemma_A5_PZ Px Y (fun x => sq_nonneg _) hY hr
    change q ^ 2 / (4 * r) ≤ Px.real S at hpz
    refine le_trans ?_ hpz
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith only [hr']
  let u := q / (32 * σ ^ 2)
  have hu : 0 ≤ u := by dsimp [u]; positivity
  have hcut (x) (hx : x ∈ S) : u ≤ (m₁ x - m₀ x) ^ 2 / (4 * (v + σ ^ 2)) := by
    have hy : q / 2 ≤ Y x := by change (1 / 2) * q < Y x at hx; linarith
    calc u = (q / 2) / (16 * σ ^ 2) := by dsimp [u]; field_simp [hσ.ne'] <;> ring
         _ ≤ Y x / (16 * σ ^ 2) := div_le_div_of_nonneg_right hy (by positivity)
         _ ≤ Y x / (4 * (v + σ ^ 2)) :=
           div_le_div_of_nonneg_left (sq_nonneg _) (by positivity) (by linarith)
  have hdef := (deficit_on_event Px h₁ h₀ hv hσ₂ S hS hu hcut).trans hd₂
  have hmin₀ : 0 ≤ min 1 u := le_min zero_le_one hu
  have hh := (mul_le_mul_of_nonneg_right hp (mul_nonneg (by norm_num : (0 : ℝ) ≤ 512 / 810) hmin₀)).trans hdef
  have hmin : min 1 u ≤ 810 * L ^ 4 * ε ^ 2 := by
    have hid : 1 / (512 * L ^ 4) * (512 / 810 * min 1 u) = min 1 u / (810 * L ^ 4) := by
      field_simp [hL₀.ne'] <;> ring
    rw [hid] at hh
    nlinarith only [(div_le_iff₀ (by positivity : 0 < 810 * L ^ 4)).mp hh]
  have hcap : 810 * L ^ 4 * ε ^ 2 < 1 := by
    have hsq := pow_le_pow_left₀ (show 0 ≤ ε * (29 * L ^ 2) by positivity) heL 2
    nlinarith only [hsq, show 0 ≤ L ^ 4 * ε ^ 2 by positivity]
  have hu' : u ≤ 810 * L ^ 4 * ε ^ 2 := by
    rcases le_total u 1 with h | h
    · simpa [min_eq_right h] using hmin
    · rw [min_eq_left h] at hmin
      linarith
  have hfit := (div_le_iff₀ (by positivity : 0 < 32 * σ ^ 2)).mp hu'
  unfold CL
  nlinarith only [hfit, show 0 ≤ L ^ 4 * σ ^ 2 * ε ^ 2 by positivity]

/-- A5:HL (A5:fit). The design MGF is required only for directions on the
specified support. Both the intercept-adjusted and prediction bounds are returned. -/
theorem lemma_A5_HL (tr : TruthSeq) (n : ℕ)
    (hL₂ : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n))
    (hvar : ∀ j, 0 < tr.var n j) (L : ℝ) (hL : 1 ≤ L) (U : Finset (Fin (tr.p n)))
    (hSG : ∀ (t : ℝ) (w : Fin (tr.p n) → ℝ), (∀ j, j ∉ U → w j = 0) →
      (∫⁻ x, ENNReal.ofReal (Real.exp (t * tr.wz n w x)) ∂(tr.Px n)) ≤
        ENNReal.ofReal (Real.exp (L ^ 2 * t ^ 2 * variance (tr.wz n w) (tr.Px n) / 2)))
    (a : ℝ) (b : Fin (tr.p n) → ℝ) {v ε : ℝ} (hv : 0 < v) (hσ : 0 < tr.σ n)
    (hsupp : ∀ j, j ∉ U → b j - tr.β n j = 0) (he : 0 ≤ ε) (he' : ε ≤ 1 / (29 * L ^ 2))
    (hd : hellinger (tr.Px n) (fun x => a + ∑ j, x j * b j) v (tr.trueMean n) (tr.σ n ^ 2) ≤ ε) :
    (a - tr.α n + ∑ j, tr.mean n j * (b j - tr.β n j)) ^ 2 +
        predNorm tr n (fun j => b j - tr.β n j) ^ 2 ≤ (CL L * tr.σ n * ε) ^ 2 ∧
    predNorm tr n (fun j => b j - tr.β n j) ≤ CL L * tr.σ n * ε ∧
    |v / tr.σ n ^ 2 - 1| ≤ 8 * ε := by
  let δ := fun j => b j - tr.β n j
  let w := fun j => tr.sd n j * δ j
  let ξ := tr.wz n w
  let c := a - tr.α n + ∑ j, tr.mean n j * δ j
  let s := predNorm tr n δ
  have hw (x) : ξ x = ∑ j, δ j * (x j - tr.mean n j) := by
    change (∑ j, w j * tr.zeta n j x) = _
    apply Finset.sum_congr rfl
    intro j _
    have hsd : tr.sd n j ≠ 0 := (Real.sqrt_pos.mpr (hvar j)).ne'
    dsimp [w, TruthSeq.zeta]
    field_simp [hsd] <;> ring
  have hξ : Measurable ξ := by
    show Measurable fun x : Fin (tr.p n) → ℝ => ∑ j, w j * ((x j - tr.mean n j) / tr.sd n j)
    fun_prop
  have hmean : ∫ x, ξ x ∂(tr.Px n) = 0 := integral_wzs hL₂ w
  have hcov : δ ⬝ᵥ covMat tr n *ᵥ δ = ∫ x, ξ x ^ 2 ∂(tr.Px n) := by
    simp_rw [hw]
    exact covMat_quad tr n hL₂ δ
  have hnn : 0 ≤ ∫ x, ξ x ^ 2 ∂(tr.Px n) := integral_nonneg fun x => sq_nonneg (ξ x)
  have hs : s ^ 2 = ∫ x, ξ x ^ 2 ∂(tr.Px n) := by
    show Real.sqrt (δ ⬝ᵥ covMat tr n *ᵥ δ) ^ 2 = _
    rw [hcov]
    exact Real.sq_sqrt hnn
  have hvs : variance ξ (tr.Px n) = s ^ 2 :=
    (variance_of_integral_eq_zero hξ.aemeasurable hmean).trans hs.symm
  have hsg : SubG ξ (tr.Px n) (L ^ 2 * s ^ 2) := by
    intro t
    have hh := hSG t w (fun j hj => by
      show tr.sd n j * (b j - tr.β n j) = 0
      rw [hsupp j hj, mul_zero])
    change _ ≤ ENNReal.ofReal (Real.exp (L ^ 2 * t ^ 2 * variance ξ (tr.Px n) / 2)) at hh
    rw [hvs, show L ^ 2 * t ^ 2 * s ^ 2 / 2 = L ^ 2 * s ^ 2 * t ^ 2 / 2 by ring] at hh
    exact hh
  have hdiff (x) : (a + ∑ j, x j * b j) - tr.trueMean n x = c + ξ x := by
    have e1 : ξ x = ∑ j, x j * b j - ∑ j, x j * tr.β n j - ∑ j, tr.mean n j * δ j := by
      rw [hw x, ← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun j _ => by simp only [δ]; ring
    rw [e1]
    simp only [c, TruthSeq.trueMean]
    ring
  obtain ⟨hsecond, hmem, hfourth⟩ := lemma_A5_M4 (tr.Px n) hξ hL hsg hmean hs.symm c
  have hh := fit_of_fourth (tr.Px n) (m₁ := fun x => a + ∑ j, x j * b j)
    (m₀ := tr.trueMean n) (by fun_prop) (measurable_trueMean tr n) hv hσ hL he he' hd
    (by simpa only [hdiff] using hmem) (by simpa only [hdiff] using hfourth)
  simp only [hdiff, hsecond] at hh
  refine ⟨hh.1, ?_, hh.2⟩
  refine le_of_sq_le_sq ?_ (show 0 ≤ CL L * tr.σ n * ε by unfold CL; positivity)
  change s ^ 2 ≤ _
  linarith [hh.1, sq_nonneg c]

open ThmM

/-- Squared Euclidean length of the augmented design row. -/
def augmentedEnergy {k : ℕ} (z : (Fin k → ℝ) × ℝ) : ℝ := ∑ o, popZ z.1 o ^ 2

private lemma measurable_popZ {k : ℕ} (o : Option (Fin k)) :
    Measurable (fun z : (Fin k → ℝ) × ℝ => popZ z.1 o) := by
  cases o with
  | none => exact measurable_const
  | some j => exact (measurable_pi_apply j).comp measurable_fst

private lemma energy_measurable {k : ℕ} : Measurable (@augmentedEnergy k) :=
  Finset.measurable_sum _ fun o _ => (measurable_popZ o).pow_const 2

private lemma energy_integrable {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopMoments Q) :
    Integrable augmentedEnergy Q :=
  integrable_finsetSum _ fun o _ => (memLp_popZ Q h o).integrable_sq

/-- The Gram matrix in A5:SB is positive definite, including an intercept-only design. -/
theorem augmented_gram_posDef {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) :
    (popGamma Q).PosDef ∧ 0 < lambdaMin (popGamma Q) :=
  ⟨popGamma_posDef Q h, lambdaMin_popGamma_pos Q h⟩

/-- A single truncation radius controls every direction, using only design second moments. -/
theorem exists_energy_tail_radius {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) :
    ∃ R : ℝ, 0 < R ∧
      (∫ z, augmentedEnergy z * (if R ^ 2 < augmentedEnergy z then 1 else 0) ∂Q) ≤
        lambdaMin (popGamma Q) / 4 := by
  classical
  let F (n : ℕ) := {z : (Fin k → ℝ) × ℝ | (n : ℝ) + 1 < augmentedEnergy z}.indicator augmentedEnergy
  have hlim : Tendsto (fun n => ∫ z, F n z ∂Q) atTop (𝓝 0) := by
    have hD := tendsto_integral_of_dominated_convergence (μ := Q) (F := F)
      (f := fun _ => (0 : ℝ)) augmentedEnergy
      (fun n => (energy_measurable.indicator (measurableSet_lt measurable_const energy_measurable)).aestronglyMeasurable)
      (energy_integrable Q h.toPopMoments)
      (fun n => Eventually.of_forall fun z => by
        have hE : 0 ≤ augmentedEnergy z := Finset.sum_nonneg fun _ _ => sq_nonneg _
        by_cases hz : (n : ℝ) + 1 < augmentedEnergy z <;>
          simp [F, hz, Real.norm_eq_abs, abs_of_nonneg hE, hE])
      (Eventually.of_forall fun z => by
        refine tendsto_const_nhds.congr' ?_
        obtain ⟨N, hN⟩ := exists_nat_gt (augmentedEnergy z)
        filter_upwards [eventually_ge_atTop N] with n hn
        have hn' : (N : ℝ) ≤ n := by exact_mod_cast hn
        simp [F, show ¬(n : ℝ) + 1 < augmentedEnergy z by linarith])
    simpa using hD
  have hg : 0 < lambdaMin (popGamma Q) / 4 := div_pos (lambdaMin_popGamma_pos Q h) (by norm_num)
  obtain ⟨n, hn⟩ := (hlim.eventually (gt_mem_nhds hg)).exists
  refine ⟨Real.sqrt ((n : ℝ) + 1), Real.sqrt_pos.mpr (by positivity), ?_⟩
  rw [Real.sq_sqrt (by positivity)]
  refine le_trans (le_of_eq (integral_congr_pt (fun z => ?_))) hn.le
  by_cases hz : (n : ℝ) + 1 < augmentedEnergy z <;> simp [F, hz]

/-- "Small ball" (proof of `A5:ID`). Uniform small-ball probability for all augmented coefficient vectors. -/
theorem lemma_A5_SB {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) :
    ∃ t : ℝ, 0 < t ∧ ∃ p : ℝ, 0 < p ∧ p ≤ 1 ∧ ∀ b : Option (Fin k) → ℝ,
      ENNReal.ofReal p ≤ Q {z | t ^ 2 * (∑ o, b o ^ 2) ≤ (∑ o, b o * popZ z.1 o) ^ 2} := by
  classical
  have : IsProbabilityMeasure Q := h.prob
  let g := lambdaMin (popGamma Q)
  have hg : 0 < g := lambdaMin_popGamma_pos Q h
  obtain ⟨R, hR, htail⟩ := exists_energy_tail_radius Q h
  let t := Real.sqrt (g / 4)
  have ht : 0 < t := Real.sqrt_pos.mpr (by positivity)
  have ht₂ : t ^ 2 = g / 4 := Real.sq_sqrt (by positivity)
  let p := min 1 (g / (2 * R ^ 2))
  have hp : 0 < p := lt_min zero_lt_one (by positivity)
  have hp₁ : p ≤ 1 := min_le_left _ _
  refine ⟨t, ht, p, hp, hp₁, ?_⟩
  intro b
  let N := ∑ o, b o ^ 2
  let D := fun z : (Fin k → ℝ) × ℝ => ∑ o, b o * popZ z.1 o
  let S := {z | t ^ 2 * N ≤ D z ^ 2}
  have hDm : Measurable D := Finset.measurable_sum _ fun o _ => (measurable_popZ o).const_mul _
  have hSm : MeasurableSet S := measurableSet_le measurable_const (hDm.pow_const 2)
  have hN : 0 ≤ N := Finset.sum_nonneg fun _ _ => sq_nonneg _
  change ENNReal.ofReal p ≤ Q S
  rw [ENNReal.ofReal_le_iff_le_toReal (measure_ne_top Q S)]
  change p ≤ Q.real S
  rcases hN.eq_or_lt with hzero | hpos
  · have hS : S = Set.univ := Set.eq_univ_of_forall fun z => by
      change t ^ 2 * N ≤ D z ^ 2
      rw [← hzero, mul_zero]; exact sq_nonneg _
    simpa [hS] using hp₁
  let tail := {z : (Fin k → ℝ) × ℝ | R ^ 2 < augmentedEnergy z}.indicator augmentedEnergy
  have htail_i : Integrable tail Q := (energy_integrable Q h.toPopMoments).indicator
    (measurableSet_lt measurable_const energy_measurable)
  have htail_g : (∫ z, tail z ∂Q) ≤ g / 4 := by
    refine le_trans (le_of_eq (integral_congr_pt (fun z => ?_))) htail
    by_cases hz : R ^ 2 < augmentedEnergy z <;> simp [tail, hz]
  have hcs (z) : D z ^ 2 ≤ N * augmentedEnergy z :=
    Finset.sum_mul_sq_le_sq_mul_sq _ _ _
  -- Charge large design rows to the common tail. On bounded rows only the
  -- small-ball event can contribute more than N t².
  have hpt (z) : D z ^ 2 ≤ N * (tail z + t ^ 2 + S.indicator (fun _ => R ^ 2) z) := by
    have htail₀ : 0 ≤ tail z := Set.indicator_nonneg (fun x _ => Finset.sum_nonneg fun _ _ => sq_nonneg _) _
    by_cases hz : z ∈ S
    · rw [Set.indicator_of_mem hz]
      apply (hcs z).trans
      apply mul_le_mul_of_nonneg_left _ hpos.le
      by_cases big : R ^ 2 < augmentedEnergy z
      · have heq : tail z = augmentedEnergy z := by simp [tail, big]
        rw [heq]
        linarith [sq_nonneg t, sq_nonneg R]
      · linarith [le_of_not_gt big, sq_nonneg t]
    · rw [Set.indicator_of_notMem hz, add_zero]
      have hlt : D z ^ 2 < t ^ 2 * N := lt_of_not_ge hz
      nlinarith only [hlt, mul_nonneg hpos.le htail₀]
  have hI := (integrable_const (μ := Q) (R ^ 2)).indicator hSm
  have hh := integral_mono_of_nonneg (Eventually.of_forall (fun z => sq_nonneg (D z)))
    (((htail_i.add (integrable_const (t ^ 2))).add hI).const_mul N) (Eventually.of_forall hpt)
  change (∫ z, D z ^ 2 ∂Q) ≤ ∫ z, N * (tail z + t ^ 2 + S.indicator (fun _ => R ^ 2) z) ∂Q at hh
  have hA : Integrable (fun z => tail z + t ^ 2) Q := htail_i.add (integrable_const (t ^ 2))
  have e1 : (∫ z, N * (tail z + t ^ 2 + S.indicator (fun _ => R ^ 2) z) ∂Q) =
      N * ∫ z, tail z + t ^ 2 + S.indicator (fun _ => R ^ 2) z ∂Q :=
    integral_const_mul N (fun z => tail z + t ^ 2 + S.indicator (fun _ => R ^ 2) z)
  have e2 : (∫ z, tail z + t ^ 2 + S.indicator (fun _ => R ^ 2) z ∂Q) =
      (∫ z, tail z + t ^ 2 ∂Q) + ∫ z, S.indicator (fun _ => R ^ 2) z ∂Q := integral_add hA hI
  have e3 : (∫ z, tail z + t ^ 2 ∂Q) = (∫ z, tail z ∂Q) + ∫ _z, t ^ 2 ∂Q :=
    integral_add htail_i (integrable_const (t ^ 2))
  have e4 : (∫ _z : (Fin k → ℝ) × ℝ, t ^ 2 ∂Q) = t ^ 2 := by
    simp only [integral_const, probReal_univ, one_smul]
  have e5 : (∫ z, S.indicator (fun _ => R ^ 2) z ∂Q) = Q.real S * R ^ 2 := by
    rw [integral_indicator_const _ hSm, smul_eq_mul]
  rw [e1, e2, e3, e4, e5] at hh
  have hquad : b ⬝ᵥ popGamma Q *ᵥ b = ∫ z, D z ^ 2 ∂Q :=
    quad_gram Q (fun o z => popZ z.1 o)
      (fun i j => integrable_mul_of_memLp_two (memLp_popZ Q h.toPopMoments i) (memLp_popZ Q h.toPopMoments j)) b
  have hlow := (le_lambdaMin_iff (popGamma_symm Q) g).mp le_rfl b
  rw [hquad] at hlow
  have hlow' : g * N ≤ ∫ z, D z ^ 2 ∂Q := by simpa only [N, dotProduct, sq] using hlow
  have hprod := hlow'.trans hh
  rw [mul_comm g N] at hprod
  have hcan := le_of_mul_le_mul_left hprod hpos
  apply (min_le_right _ _).trans
  apply (div_le_iff₀ (by positivity : 0 < 2 * R ^ 2)).2
  nlinarith only [hcan, htail_g, ht₂]

/-- A5:ID. For a fixed law, one Hellinger radius works for all candidate
intercepts, slopes, and positive variances. The paper's third conclusion, `|a - α_𝒞| ≤ ε`, is not stated here. -/
theorem lemma_A5_ID {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q)
    (ε : ℝ) (he : 0 < ε) :
    ∃ η : ℝ, 0 < η ∧ ∀ (a : ℝ) (b : Fin k → ℝ) (v : ℝ), 0 < v →
      hellinger (Q.map Prod.fst) (fun x => a + ∑ j, x j * b j) v
        (fun x => alphaC Q + ∑ j, x j * betaC Q j) (sigma2C Q) ≤ η →
      euclidNorm (fun j => b j - betaC Q j) ≤ ε ∧ |v - sigma2C Q| ≤ ε := by
  classical
  let Px := Q.map Prod.fst
  have : IsProbabilityMeasure Px :=
    (Measure.isProbabilityMeasure_map_iff measurable_fst.aemeasurable).mpr h.prob
  let s := sigma2C Q
  have hs : 0 < s := sigma2C_pos Q h
  obtain ⟨t, ht, p, hp, _, hball⟩ := lemma_A5_SB Q h
  let u := t ^ 2 * ε ^ 2 / (16 * s)
  have hu : 0 < u := by dsimp [u]; positivity
  let c := (512 / 810 : ℝ) * min 1 u
  have hc : 0 < c := mul_pos (by norm_num) (lt_min zero_lt_one hu)
  let η := min (1 / 4 : ℝ) (min (ε / (8 * s)) (Real.sqrt (p * c) / 2))
  have hη : 0 < η := lt_min (by norm_num) (lt_min (by positivity) (by positivity))
  have hη₄ : η ≤ 1 / 4 := min_le_left _ _
  have hηv : η ≤ ε / (8 * s) := (min_le_right _ _).trans (min_le_left _ _)
  have hηc : η ^ 2 < p * c := by
    have hle : η ≤ Real.sqrt (p * c) / 2 := (min_le_right _ _).trans (min_le_right _ _)
    nlinarith [pow_le_pow_left₀ hη.le hle 2, Real.sq_sqrt (mul_pos hp hc).le, mul_pos hp hc]
  refine ⟨η, hη, ?_⟩
  intro a b v hv hd
  let m₁ := fun x : Fin k → ℝ => a + ∑ j, x j * b j
  let m₀ := fun x : Fin k → ℝ => alphaC Q + ∑ j, x j * betaC Q j
  have h₁ : Measurable m₁ := by dsimp [m₁]; fun_prop
  have h₀ : Measurable m₀ := by dsimp [m₀]; fun_prop
  change hellinger Px m₁ v m₀ s ≤ η at hd
  have hd₂ := pow_le_pow_left₀ (show 0 ≤ hellinger Px m₁ v m₀ s from Real.sqrt_nonneg _) hd 2
  obtain ⟨hvar, hsum⟩ := lemma_A5_V hv hs hη.le hη₄ ((lemma_A5_A Px h₁ h₀ hv hs).2.1.trans hd₂)
  constructor
  · let b' : Option (Fin k) → ℝ := fun o =>
      match o with
      | none => a - alphaC Q
      | some j => b j - betaC Q j
    let N := ∑ o, b' o ^ 2
    let S := {x | t ^ 2 * N ≤ (m₁ x - m₀ x) ^ 2}
    have hS : MeasurableSet S := measurableSet_le measurable_const ((h₁.sub h₀).pow_const 2)
    have hdiff (x : Fin k → ℝ) : ∑ o, b' o * popZ x o = m₁ x - m₀ x := by
      simp only [Fintype.sum_option, popZ, b', mul_one, m₁, m₀, mul_sub,
        Finset.sum_sub_distrib, mul_comm]
      ring
    have hmass : p ≤ Px.real S := by
      apply (ENNReal.ofReal_le_iff_le_toReal (measure_ne_top Px S)).mp
      change ENNReal.ofReal p ≤ (Q.map Prod.fst) S
      rw [Measure.map_apply measurable_fst hS]
      simpa only [Set.preimage_ofPred_eq, S, hdiff, N] using hball b'
    by_contra! hbad
    have hn : ε ^ 2 ≤ N := by
      have hsq := pow_le_pow_left₀ he.le hbad.le 2
      have hsum₀ : 0 ≤ ∑ j, (b j - betaC Q j) ^ 2 := Finset.sum_nonneg fun _ _ => sq_nonneg _
      rw [euclidNorm, Real.sq_sqrt hsum₀] at hsq
      simp only [N, Fintype.sum_option, b']
      linarith only [hsq, sq_nonneg (a - alphaC Q)]
    have hcut (x) (hx : x ∈ S) : u ≤ (m₁ x - m₀ x) ^ 2 / (4 * (v + s)) := by
      change t ^ 2 * N ≤ (m₁ x - m₀ x) ^ 2 at hx
      calc u ≤ (m₁ x - m₀ x) ^ 2 / (16 * s) :=
             div_le_div_of_nonneg_right ((mul_le_mul_of_nonneg_left hn (sq_nonneg t)).trans hx) (by positivity)
           _ ≤ _ := div_le_div_of_nonneg_left (sq_nonneg _) (by positivity) (by linarith)
    have hh := (deficit_on_event Px h₁ h₀ hv hs S hS hu.le hcut).trans hd₂
    exact (not_le_of_gt hηc) ((mul_le_mul_of_nonneg_right hmass hc.le).trans hh)
  · change |v - s| ≤ ε
    have hvabs : |v - s| = |v / s - 1| * s := by
      calc |v - s| = |(v / s - 1) * s| := by congr 1; field_simp [hs.ne']
           _ = _ := by rw [abs_mul, abs_of_pos hs]
    rw [hvabs]
    nlinarith only [mul_le_mul_of_nonneg_right hvar hs.le, (le_div_iff₀ (by positivity : 0 < 8 * s)).mp hηv]

end SmcBvs.Cor3
