import Mathlib

/-!
# Thm 4 (`thm:smc`): analytic helper lemmas

Self-contained analytic facts used in Appendix A6 of the manuscript (`A6_thm4.tex`):

* `hoeffding_mgf_le`            -- Lemma `A6:lemHoeff` (Hoeffding's lemma);
* `exp_convex_triangle_le`      -- Lemma `A6:lem9`(a), triangle convexity;
* `psiPlus`, `psiMinus`, and their iterates (`A6:e-psi`), Lemma `A6:lem9`(b);
* `one_sub_pow_le_min`, `upper_tail_opt_identity`, `lower_tail_opt_identity`,
  `inv_one_sub_half_le`, `inv_one_add_ge`, `sqrt_one_add_sub_one_ge`,
  `one_add_sqrt_two_sq_lt_eight`, `one_sub_sqrt_one_sub_ge`, `sqrt_eight_bound`
  -- the algebraic identities and inequalities of Parts 2 and 3 and Lemma `A6:lem10`(B);
* `integral_four_mul_exp_neg_sq_div`, `integral_sq_eq_layer_cake` -- the mean-square integral of Part 3;
* `fresh_variates` (Lemma `A6:lem1`(a)) and `freezing` (Lemma `A6:lem1`(b)).
-/

noncomputable section

open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Real Set Filter

namespace SmcBvs

/-! ## Hoeffding's lemma (`A6:lemHoeff`) -/

/-- Hoeffding's lemma: a bounded random variable has sub-Gaussian centred MGF. -/
theorem hoeffding_mgf_le {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) [IsProbabilityMeasure P]
    {Y : Ω → ℝ} {l u : ℝ} (hY : AEMeasurable Y P) (hb : ∀ᵐ ω ∂P, Y ω ∈ Set.Icc l u) (lam : ℝ) :
    Integrable (fun ω => Real.exp (lam * (Y ω - ∫ ω', Y ω' ∂P))) P ∧
      ∫ ω, Real.exp (lam * (Y ω - ∫ ω', Y ω' ∂P)) ∂P ≤ Real.exp (lam ^ 2 * (u - l) ^ 2 / 8) := by
  have h := hasSubgaussianMGF_of_mem_Icc hY hb
  refine ⟨h.integrable_exp_mul lam, ?_⟩
  have h2 := h.mgf_le lam
  have h3 : ((((‖u - l‖₊ / 2) ^ 2 : NNReal)) : ℝ) = (u - l) ^ 2 / 4 := by
    push_cast
    rw [Real.norm_eq_abs, div_pow, sq_abs]
    ring
  rw [mgf, h3] at h2
  refine h2.trans (le_of_eq ?_)
  congr 1
  ring

/-! ## Triangle convexity (`A6:lem9`(a)) -/

theorem exp_convex_triangle_le {x y z u v : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) (hxy : x + y ≤ 1)
    (hz0 : 0 ≤ z) (hz1 : z ≤ 1) (_hu : 0 ≤ u) (_hv : 0 ≤ v) :
    Real.exp (z * (u * x - v * y)) ≤
      1 + z * (x * (Real.exp u - 1) - y * (1 - Real.exp (-v))) := by
  -- three-point convexity of `exp` at the points `0`, `z u`, `-z v`
  have h3 : Real.exp (z * (u * x - v * y)) ≤
      (1 - x - y) + x * Real.exp (z * u) + y * Real.exp (-(z * v)) := by
    have hw : ∀ i : Fin 3, 0 ≤ (![1 - x - y, x, y] : Fin 3 → ℝ) i := by
      intro i; fin_cases i <;> simp <;> linarith
    have hs : ∑ i : Fin 3, (![1 - x - y, x, y] : Fin 3 → ℝ) i = 1 := by
      simp [Fin.sum_univ_three]
      ring
    have := convexOn_exp.map_sum_le (t := Finset.univ) (w := ![1 - x - y, x, y])
      (p := ![0, z * u, -(z * v)]) (fun i _ => hw i) hs (fun i _ => Set.mem_univ _)
    simp only [Fin.sum_univ_three, smul_eq_mul] at this
    simp at this
    have e : z * (u * x - v * y) = x * (z * u) + -(y * (z * v)) := by ring
    rw [e]
    linarith
  -- convexity of exp on the segments from `0` to `u` and `0` to `-v`
  have h1 : Real.exp (z * u) ≤ (1 - z) + z * Real.exp u := by
    have := convexOn_exp.2 (Set.mem_univ (0 : ℝ)) (Set.mem_univ u) (sub_nonneg.2 hz1) hz0
      (by ring)
    simpa [smul_eq_mul] using this
  have h2 : Real.exp (-(z * v)) ≤ (1 - z) + z * Real.exp (-v) := by
    have := convexOn_exp.2 (Set.mem_univ (0 : ℝ)) (Set.mem_univ (-v)) (sub_nonneg.2 hz1) hz0
      (by ring)
    simpa [smul_eq_mul] using this
  have := mul_le_mul_of_nonneg_left h1 hx
  have := mul_le_mul_of_nonneg_left h2 hy
  nlinarith

/-! ## Iterates of `psiPlus`, `psiMinus` (`A6:lem9`(b), `A6:e-psi`) -/

/-- `ψ₊(u) = eᵘ − 1`. -/
def psiPlus (u : ℝ) : ℝ := Real.exp u - 1

/-- `ψ₋(v) = 1 − e^{−v}`. -/
def psiMinus (v : ℝ) : ℝ := 1 - Real.exp (-v)

theorem psiPlus_mono : Monotone psiPlus := fun _ _ h => by
  unfold psiPlus; linarith [Real.exp_le_exp.2 h]

theorem psiMinus_mono : Monotone psiMinus := fun a b h => by
  unfold psiMinus; linarith [Real.exp_le_exp.2 (neg_le_neg h)]

theorem psiPlus_nonneg {u : ℝ} (hu : 0 ≤ u) : 0 ≤ psiPlus u := by
  unfold psiPlus; linarith [Real.add_one_le_exp u]

theorem psiMinus_nonneg {v : ℝ} (hv : 0 ≤ v) : 0 ≤ psiMinus v := by
  unfold psiMinus
  have : Real.exp (-v) ≤ 1 := Real.exp_le_one_iff.2 (by linarith)
  linarith

/-- `(2 - u) eᵘ ≤ 2 + u` for `u ≥ 0`. -/
theorem two_sub_mul_exp_le {u : ℝ} (hu : 0 ≤ u) : (2 - u) * Real.exp u ≤ 2 + u := by
  let g : ℝ → ℝ := fun t => (2 - t) * Real.exp t - 2 - t
  have hd : ∀ t, HasDerivAt g ((1 - t) * Real.exp t - 1) t := by
    intro t
    have h1 : HasDerivAt (fun t : ℝ => 2 - t) (-1) t := by
      simpa using (hasDerivAt_id t).const_sub 2
    have h2 := h1.mul (Real.hasDerivAt_exp t)
    have h3 := (h2.sub_const 2).sub (hasDerivAt_id t)
    exact HasDerivAt.congr_deriv h3 (by ring)
  have hanti : AntitoneOn g (Set.Ici 0) := by
    apply antitoneOn_of_deriv_nonpos (convex_Ici 0)
    · exact fun t _ => (hd t).continuousAt.continuousWithinAt
    · exact fun t _ => (hd t).differentiableAt.differentiableWithinAt
    · intro t ht
      rw [(hd t).deriv]
      have ht0 : 0 ≤ t := le_of_lt (by simpa using ht)
      have : (1 - t) ≤ Real.exp (-t) := by linarith [Real.add_one_le_exp (-t)]
      have h4 : (1 - t) * Real.exp t ≤ Real.exp (-t) * Real.exp t :=
        mul_le_mul_of_nonneg_right this (Real.exp_pos t).le
      rw [← Real.exp_add] at h4
      simp at h4
      linarith
  have := hanti (Set.mem_Ici.2 le_rfl) (Set.mem_Ici.2 hu) hu
  simp only [g] at this
  simp at this
  linarith

theorem psiPlus_le_div {u : ℝ} (hu0 : 0 ≤ u) (hu2 : u < 2) : psiPlus u ≤ u / (1 - u / 2) := by
  have h := two_sub_mul_exp_le hu0
  have hpos : 0 < 1 - u / 2 := by linarith
  rw [le_div_iff₀ hpos]
  unfold psiPlus
  nlinarith

theorem le_psiMinus {v : ℝ} (hv : 0 ≤ v) : v / (1 + v) ≤ psiMinus v := by
  unfold psiMinus
  have h1 : 1 + v ≤ Real.exp v := by linarith [Real.add_one_le_exp v]
  have hpos : 0 < 1 + v := by linarith
  have h2 : Real.exp (-v) ≤ 1 / (1 + v) := by
    rw [Real.exp_neg, inv_eq_one_div]
    exact one_div_le_one_div_of_le hpos h1
  have h3 : v / (1 + v) = 1 - 1 / (1 + v) := by field_simp; ring
  rw [h3]; linarith

/-- Iterates of `ψ₊`: `ψ₊^{(j)}(u) ≤ u / (1 - j u / 2)` whenever `j u < 2`. -/
theorem psiPlus_iter_le (j : ℕ) {u : ℝ} (hu : 0 ≤ u) (hju : (j : ℝ) * u < 2) :
    (psiPlus^[j]) u ≤ u / (1 - (j : ℝ) * u / 2) := by
  induction j with
  | zero => simp
  | succ j ih =>
    have hju' : (j : ℝ) * u < 2 := by
      push_cast at hju
      nlinarith
    have ih' := ih hju'
    have hden : 0 < 1 - (j : ℝ) * u / 2 := by linarith
    set w := u / (1 - (j : ℝ) * u / 2) with hw
    have hw0 : 0 ≤ w := div_nonneg hu hden.le
    have hw2 : w < 2 := by
      rw [hw, div_lt_iff₀ hden]
      push_cast at hju
      nlinarith
    rw [Function.iterate_succ_apply']
    calc psiPlus ((psiPlus^[j]) u) ≤ psiPlus w := psiPlus_mono ih'
      _ ≤ w / (1 - w / 2) := psiPlus_le_div hw0 hw2
      _ = u / (1 - ((j + 1 : ℕ) : ℝ) * u / 2) := by
        have hc : ((j + 1 : ℕ) : ℝ) = (j : ℝ) + 1 := by push_cast; ring
        rw [hc]
        push_cast at hju
        have hwd : w * (1 - (j : ℝ) * u / 2) = u := by
          rw [hw, div_mul_eq_mul_div, mul_div_assoc, div_self hden.ne', mul_one]
        have h1 : 1 - w / 2 ≠ 0 := (by linarith : 0 < 1 - w / 2).ne'
        have h2 : 1 - ((j : ℝ) + 1) * u / 2 ≠ 0 := (by linarith : 0 < 1 - ((j : ℝ) + 1) * u / 2).ne'
        rw [div_eq_div_iff h1 h2]
        linear_combination hwd

/-- Iterates of `ψ₋`: `v / (1 + j v) ≤ ψ₋^{(j)}(v)`. -/
theorem psiMinus_iter_ge (j : ℕ) {v : ℝ} (hv : 0 ≤ v) :
    v / (1 + (j : ℝ) * v) ≤ (psiMinus^[j]) v := by
  induction j with
  | zero => simp
  | succ j ih =>
    have hden : 0 < 1 + (j : ℝ) * v := by positivity
    set w := v / (1 + (j : ℝ) * v) with hw
    have hw0 : 0 ≤ w := div_nonneg hv hden.le
    rw [Function.iterate_succ_apply']
    calc v / (1 + ((j + 1 : ℕ) : ℝ) * v) = w / (1 + w) := by
          rw [hw]
          push_cast
          have h2 : 1 + ((j : ℝ) + 1) * v ≠ 0 := by positivity
          have h3 : 1 + (j : ℝ) * v + v ≠ 0 := by positivity
          field_simp
          ring
      _ ≤ psiMinus w := le_psiMinus hw0
      _ ≤ psiMinus ((psiMinus^[j]) v) := psiMinus_mono ih

/-! ## Algebraic identities and inequalities of Parts 2, 3 and Lemma 10(B) -/

theorem one_sub_pow_le_min (N T : ℕ) (hN : 1 ≤ N) :
    1 - (1 - 1 / (N : ℝ)) ^ T ≤ min 1 ((T : ℝ) / N) := by
  have hN' : (1 : ℝ) ≤ N := by exact_mod_cast hN
  have hNpos : (0 : ℝ) < N := by linarith
  have hq0 : 0 ≤ 1 - 1 / (N : ℝ) := by
    have : 1 / (N : ℝ) ≤ 1 := by rw [div_le_one hNpos]; exact hN'
    linarith
  apply le_min
  · have : 0 ≤ (1 - 1 / (N : ℝ)) ^ T := pow_nonneg hq0 T
    linarith
  · have hb := one_add_mul_le_pow (a := -(1 / (N : ℝ))) (by
      have : 1 / (N : ℝ) ≤ 1 := by rw [div_le_one hNpos]; exact hN'
      linarith) T
    have e : (1 : ℝ) + -(1 / (N : ℝ)) = 1 - 1 / N := by ring
    rw [e] at hb
    have : (T : ℝ) / N = T * (1 / N) := by ring
    rw [this]
    linarith

theorem upper_tail_opt_identity {δ : ℝ} (hδ : 0 < δ) :
    let σ := 1 - 1 / Real.sqrt (1 + δ)
    0 < σ ∧ σ < 1 ∧ σ * (1 + δ) - σ / (1 - σ) = (Real.sqrt (1 + δ) - 1) ^ 2 := by
  intro σ
  set β := Real.sqrt (1 + δ) with hβ
  have hβ2 : β ^ 2 = 1 + δ := Real.sq_sqrt (by linarith)
  have hβ1 : 1 < β := by
    rw [hβ]
    calc (1 : ℝ) = Real.sqrt 1 := Real.sqrt_one.symm
      _ < Real.sqrt (1 + δ) := Real.sqrt_lt_sqrt (by norm_num) (by linarith)
  have hβpos : 0 < β := by linarith
  have hinv : 1 / β < 1 := by rw [div_lt_one hβpos]; exact hβ1
  suffices h : 0 < 1 - 1 / β ∧ 1 - 1 / β < 1 ∧
      (1 - 1 / β) * (1 + δ) - (1 - 1 / β) / (1 - (1 - 1 / β)) = (β - 1) ^ 2 from h
  refine ⟨?_, ?_, ?_⟩
  · linarith
  · have : 0 < 1 / β := by positivity
    linarith
  · rw [← hβ2]
    have : 1 - (1 - 1 / β) = 1 / β := by ring
    rw [this]
    field_simp

theorem lower_tail_opt_identity {a : ℝ} (ha0 : 0 < a) (ha1 : a < 1) {T : ℕ} (hT : 1 ≤ T) :
    let v := (1 / Real.sqrt a - 1) / T
    0 < v ∧ v / (1 + (T : ℝ) * v) - v * a = (1 - Real.sqrt a) ^ 2 / T := by
  intro v
  set s := Real.sqrt a with hs
  have hs2 : s ^ 2 = a := Real.sq_sqrt ha0.le
  have hs0 : 0 < s := Real.sqrt_pos.2 ha0
  have hs1 : s < 1 := by
    rw [hs]
    calc Real.sqrt a < Real.sqrt 1 := Real.sqrt_lt_sqrt ha0.le ha1
      _ = 1 := Real.sqrt_one
  have hTpos : (0 : ℝ) < T := by exact_mod_cast hT
  have hv0 : 0 < v := by
    simp only [v]
    apply div_pos _ hTpos
    have : 1 < 1 / s := by rw [lt_div_iff₀ hs0]; linarith
    linarith
  refine ⟨hv0, ?_⟩
  suffices h : (1 / s - 1) / T / (1 + (T : ℝ) * ((1 / s - 1) / T)) - (1 / s - 1) / T * a =
      (1 - s) ^ 2 / T from h
  have hTne : (T : ℝ) ≠ 0 := hTpos.ne'
  have hm : (T : ℝ) * ((1 / s - 1) / T) = 1 / s - 1 := by field_simp
  rw [hm, show (1 : ℝ) + (1 / s - 1) = 1 / s by ring, ← hs2]
  field_simp

theorem inv_one_sub_half_le {x : ℝ} (hx0 : 0 ≤ x) (hx1 : x ≤ 1) : 1 / (1 - x / 2) ≤ 1 + x := by
  have hpos : 0 < 1 - x / 2 := by linarith
  rw [div_le_iff₀ hpos]
  nlinarith

theorem inv_one_add_ge {x : ℝ} (hx0 : 0 ≤ x) : 1 - x ≤ 1 / (1 + x) := by
  have hpos : 0 < 1 + x := by linarith
  rw [le_div_iff₀ hpos]
  nlinarith

theorem sqrt_one_add_sub_one_ge {s : ℝ} (hs0 : 0 ≤ s) (hs1 : s ≤ 1) :
    s / (1 + Real.sqrt 2) ≤ Real.sqrt (1 + s) - 1 := by
  have h2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hs2pos : 0 < Real.sqrt 2 := Real.sqrt_pos.2 (by norm_num)
  have hq : Real.sqrt (1 + s) ^ 2 = 1 + s := Real.sq_sqrt (by linarith)
  have hq1 : 1 ≤ Real.sqrt (1 + s) := by
    have := Real.sqrt_le_sqrt (show (1 : ℝ) ≤ 1 + s by linarith)
    rwa [Real.sqrt_one] at this
  have hle : Real.sqrt (1 + s) ≤ Real.sqrt 2 := Real.sqrt_le_sqrt (by linarith)
  rw [div_le_iff₀ (by linarith)]
  nlinarith [mul_nonneg (sub_nonneg.2 hq1) (sub_nonneg.2 hle)]

theorem one_add_sqrt_two_sq_lt_eight : (1 + Real.sqrt 2) ^ 2 < 8 := by
  have h2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have : Real.sqrt 2 < 5 / 2 := by
    rw [Real.sqrt_lt' (by norm_num)]; norm_num
  nlinarith

theorem one_sub_sqrt_one_sub_ge {s : ℝ} (hs0 : 0 ≤ s) (hs1 : s ≤ 1) :
    s / 2 ≤ 1 - Real.sqrt (1 - s) := by
  have hq : Real.sqrt (1 - s) ^ 2 = 1 - s := Real.sq_sqrt (by linarith)
  have hq0 : 0 ≤ Real.sqrt (1 - s) := Real.sqrt_nonneg _
  have hq1 : Real.sqrt (1 - s) ≤ 1 := by
    have := Real.sqrt_le_sqrt (show 1 - s ≤ (1 : ℝ) by linarith)
    rwa [Real.sqrt_one] at this
  nlinarith [sq_nonneg (1 - Real.sqrt (1 - s))]

theorem sqrt_eight_bound {T : ℕ} {M : ℝ} (hM : 1 ≤ M) :
    Real.sqrt (8 * (T : ℝ) * ((T : ℝ) + 1) * M * (M - 1)) ≤ 3 * ((T : ℝ) + 1) * M := by
  have hT : (0 : ℝ) ≤ T := Nat.cast_nonneg T
  rw [Real.sqrt_le_left (by positivity)]
  have h1 : (T : ℝ) ≤ T + 1 := by linarith
  have h2 : M - 1 ≤ M := by linarith
  have h3 : 0 ≤ M - 1 := by linarith
  have h4 : (T : ℝ) * (M - 1) ≤ ((T : ℝ) + 1) * M :=
    mul_le_mul h1 h2 h3 (by linarith)
  have h5 : 0 ≤ ((T : ℝ) + 1) * M := by positivity
  nlinarith [mul_nonneg h5 h5, mul_nonneg h5 (sub_nonneg.2 h4)]

/-! ## Part 3: the mean-square integral -/

theorem integral_four_mul_exp_neg_sq_div {θ : ℝ} (hθ : 0 < θ) :
    ∫ s in Set.Ioi (0 : ℝ), 4 * s * Real.exp (-(s ^ 2) / θ) = 2 * θ := by
  have hb : 0 < 1 / θ := by positivity
  have e : (fun s : ℝ => 4 * s * Real.exp (-(s ^ 2) / θ)) =
      fun s : ℝ => 4 * (s * Real.exp (-(1 / θ) * s ^ 2)) := by
    funext s
    have : -(s ^ 2) / θ = -(1 / θ) * s ^ 2 := by ring
    rw [this]; ring
  have hint : IntegrableOn (fun s : ℝ => 4 * s * Real.exp (-(s ^ 2) / θ)) (Set.Ioi 0) := by
    rw [e]
    exact ((integrable_mul_exp_neg_mul_sq hb).const_mul 4).integrableOn
  have hderiv : ∀ x ∈ Set.Ici (0 : ℝ),
      HasDerivAt (fun s : ℝ => -(2 * θ) * Real.exp (-(s ^ 2) / θ))
        (4 * x * Real.exp (-(x ^ 2) / θ)) x := by
    intro x _
    have h1 : HasDerivAt (fun s : ℝ => -(s ^ 2) / θ) (-(2 * x) / θ) x := by
      have := ((hasDerivAt_pow 2 x).neg).div_const θ
      simpa using this
    have h2 := (h1.exp).const_mul (-(2 * θ))
    convert h2 using 1
    field_simp
    ring
  have hlim : Tendsto (fun s : ℝ => -(2 * θ) * Real.exp (-(s ^ 2) / θ)) atTop (nhds 0) := by
    have h1 : Tendsto (fun s : ℝ => s ^ 2 / θ) atTop atTop :=
      (tendsto_pow_atTop two_ne_zero).atTop_div_const hθ
    have h2 : Tendsto (fun s : ℝ => -(s ^ 2) / θ) atTop atBot := by
      have := tendsto_neg_atTop_atBot.comp h1
      refine this.congr (fun s => ?_)
      simp [neg_div]
    have h3 := (Real.tendsto_exp_atBot.comp h2).const_mul (-(2 * θ))
    simpa using h3
  have := integral_Ioi_of_hasDerivAt_of_tendsto' hderiv hint hlim
  rw [this]
  simp

theorem integral_sq_eq_layer_cake {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
    [IsProbabilityMeasure P] (δ : Ω → ℝ) (hδm : Measurable δ) (hδb : ∃ C, ∀ ω, |δ ω| ≤ C) :
    ∫ ω, (δ ω) ^ 2 ∂P = ∫ s in Set.Ioi (0 : ℝ), 2 * s * (P {ω | s < |δ ω|}).toReal := by
  obtain ⟨C, hC⟩ := hδb
  have hf : Measurable (fun ω => |δ ω|) := hδm.abs
  have hint2 : ∀ ω, ∫ t in (0 : ℝ)..|δ ω|, 2 * t = δ ω ^ 2 := by
    intro ω
    rw [intervalIntegral.integral_const_mul, integral_id, sq_abs]
    ring
  have key := lintegral_comp_eq_lintegral_meas_lt_mul P (f := fun ω => |δ ω|)
    (g := fun t : ℝ => 2 * t)
    (Filter.Eventually.of_forall fun ω => abs_nonneg _) hf.aemeasurable
    (fun t _ => (continuous_const.mul continuous_id).intervalIntegrable _ _)
    (by
      filter_upwards [ae_restrict_mem measurableSet_Ioi] with t ht
      have : (0 : ℝ) < t := ht
      linarith)
  simp only [hint2] at key
  -- convert both sides to real integrals
  have hanti : Antitone (fun s : ℝ => (P {ω | s < |δ ω|}).toReal) := by
    intro s s' hss'
    apply ENNReal.toReal_mono (measure_ne_top _ _)
    apply measure_mono
    intro ω hω
    exact lt_of_le_of_lt hss' hω
  have hmeas : Measurable (fun s : ℝ => 2 * s * (P {ω | s < |δ ω|}).toReal) :=
    (measurable_const.mul measurable_id).mul hanti.measurable
  have hL : ∫ ω, (δ ω) ^ 2 ∂P = (∫⁻ ω, ENNReal.ofReal (δ ω ^ 2) ∂P).toReal :=
    integral_eq_lintegral_of_nonneg_ae (Filter.Eventually.of_forall fun ω => sq_nonneg _)
      ((hδm.pow_const 2).aestronglyMeasurable)
  have hR : ∫ s in Set.Ioi (0 : ℝ), 2 * s * (P {ω | s < |δ ω|}).toReal =
      (∫⁻ s in Set.Ioi (0 : ℝ), ENNReal.ofReal (2 * s * (P {ω | s < |δ ω|}).toReal)).toReal := by
    apply integral_eq_lintegral_of_nonneg_ae
    · filter_upwards [ae_restrict_mem measurableSet_Ioi] with s hs
      have : (0 : ℝ) < s := hs
      have := ENNReal.toReal_nonneg (a := P {ω | s < |δ ω|})
      positivity
    · exact hmeas.aestronglyMeasurable
  rw [hL, hR, key]
  congr 1
  apply setLIntegral_congr_fun measurableSet_Ioi
  intro s hs
  have hs0 : (0 : ℝ) ≤ 2 * s := by
    have : (0 : ℝ) < s := hs
    linarith
  beta_reduce
  rw [ENNReal.ofReal_mul hs0, ENNReal.ofReal_toReal (measure_ne_top _ _)]
  exact mul_comm _ _

/-! ## Freezing (`A6:lem1`(b)) -/

/-- `ḡ(x) = E g(x, Y)`. -/
def gbar {Ω α β : Type*} [MeasurableSpace Ω] (P : Measure Ω) (Y : Ω → β) (g : α × β → ℝ)
    (x : α) : ℝ := ∫ ω, g (x, Y ω) ∂P

theorem freezing {Ω α β : Type*} [MeasurableSpace Ω] [MeasurableSpace α] [MeasurableSpace β]
    (P : Measure Ω) [IsProbabilityMeasure P] {X : Ω → α} {Y : Ω → β}
    (hX : Measurable X) (hY : Measurable Y) (hind : IndepFun X Y P)
    {g : α × β → ℝ} (hg : Measurable g) (hgb : ∃ C, ∀ z, |g z| ≤ C) :
    Measurable (gbar P Y g) ∧
      ∀ {C : Set α}, MeasurableSet C →
        ∫ ω in X ⁻¹' C, g (X ω, Y ω) ∂P = ∫ ω in X ⁻¹' C, gbar P Y g (X ω) ∂P := by
  obtain ⟨K, hK⟩ := hgb
  have hh : Measurable (fun p : α × Ω => g (p.1, Y p.2)) :=
    hg.comp (measurable_fst.prodMk (hY.comp measurable_snd))
  have hgm : Measurable (gbar P Y g) :=
    (hh.stronglyMeasurable.integral_prod_right' (ν := P)).measurable
  refine ⟨hgm, ?_⟩
  intro C hC
  have hjoint : P.map (fun ω => (X ω, Y ω)) = (P.map X).prod (P.map Y) :=
    (indepFun_iff_map_prod_eq_prod_map_map hX.aemeasurable hY.aemeasurable).1 hind
  have hXY : Measurable (fun ω => (X ω, Y ω)) := hX.prodMk hY
  set c : α → ℝ := C.indicator (fun _ => (1 : ℝ)) with hc
  have hcm : Measurable c := measurable_const.indicator hC
  set F : α × β → ℝ := fun z => c z.1 * g z with hF
  have hFm : Measurable F := (hcm.comp measurable_fst).mul hg
  have hcb : ∀ x, |c x| ≤ 1 := by
    intro x; simp only [hc, Set.indicator]; split_ifs <;> simp
  have hFb : ∀ z, ‖F z‖ ≤ K := by
    intro z
    simp only [hF, Real.norm_eq_abs, abs_mul]
    have h1 := hcb z.1
    have h2 := hK z
    have h3 : 0 ≤ |g z| := abs_nonneg _
    calc |c z.1| * |g z| ≤ 1 * |g z| := by gcongr
      _ ≤ K := by linarith
  have hFint : Integrable F ((P.map X).prod (P.map Y)) := by
    exact Integrable.of_bound hFm.aestronglyMeasurable K (Filter.Eventually.of_forall hFb)
  -- left side
  have hL : ∫ ω in X ⁻¹' C, g (X ω, Y ω) ∂P = ∫ ω, F (X ω, Y ω) ∂P := by
    rw [← integral_indicator (hX hC)]
    congr 1
    funext ω
    by_cases h : X ω ∈ C
    · simp [hF, hc, Set.indicator, h]
    · simp [hF, hc, Set.indicator, h]
  have hL2 : ∫ ω, F (X ω, Y ω) ∂P = ∫ z, F z ∂((P.map X).prod (P.map Y)) := by
    rw [← hjoint, integral_map hXY.aemeasurable hFm.aestronglyMeasurable]
  have hL3 : ∫ z, F z ∂((P.map X).prod (P.map Y)) = ∫ x, c x * gbar P Y g x ∂(P.map X) := by
    rw [integral_prod F hFint]
    congr 1
    funext x
    simp only [hF]
    rw [integral_const_mul]
    congr 1
    unfold gbar
    rw [integral_map hY.aemeasurable]
    exact (hg.comp (measurable_const.prodMk measurable_id)).aestronglyMeasurable
  -- right side
  have hR : ∫ ω in X ⁻¹' C, gbar P Y g (X ω) ∂P = ∫ x, c x * gbar P Y g x ∂(P.map X) := by
    rw [← integral_indicator (hX hC)]
    rw [integral_map (f := fun x => c x * gbar P Y g x) hX.aemeasurable
      (hcm.mul hgm).aestronglyMeasurable]
    congr 1
    funext ω
    by_cases h : X ω ∈ C
    · simp [hc, Set.indicator, h]
    · simp [hc, Set.indicator, h]
  rw [hL, hL2, hL3, hR]

/-! ## Fresh variates at a stopping index (`A6:lem1`(a)) -/

set_option warn.classDefReducibility false in
/-- `G n = σ(U_0, …, U_{n-1})`. -/
def stopFiltration {Ω : Type*} (U : Ω → ℕ → ℝ) (n : ℕ) : MeasurableSpace Ω :=
  MeasurableSpace.comap (fun ω (j : Fin n) => U ω j.1) inferInstance

/-- The `k` variates `U_τ, …, U_{τ+k-1}` read after `τ` entries have been consumed. -/
def freshVariates {Ω : Type*} (U : Ω → ℕ → ℝ) (τ : Ω → ℕ) (k : ℕ) : Ω → Fin k → ℝ :=
  fun ω j => U ω (τ ω + j.1)

/-- Blocks `(U_0..U_{n-1})` and `(U_n..U_{n+k-1})` of an independent family are independent. -/
theorem indep_blocks {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {U : Ω → ℕ → ℝ} (hUm : ∀ i, Measurable (fun ω => U ω i))
    (hind : iIndepFun (fun i ω => U ω i) P) (n k : ℕ) :
    IndepFun (fun ω (j : Fin n) => U ω j.1) (fun ω (j : Fin k) => U ω (n + j.1)) P := by
  have hdisj : Disjoint (Finset.range n) ((Finset.range k).map (addLeftEmbedding n)) := by
    rw [Finset.disjoint_left]
    intro a ha hb
    simp only [Finset.mem_range, Finset.mem_map, addLeftEmbedding_apply] at ha hb
    obtain ⟨c, _, rfl⟩ := hb
    omega
  have h := hind.indepFun_finset (Finset.range n) ((Finset.range k).map (addLeftEmbedding n))
    hdisj hUm
  have m1 : Measurable (fun (w : (Finset.range n) → ℝ) (j : Fin n) =>
      w ⟨j.1, by simp⟩) := measurable_pi_iff.2 (fun j => measurable_pi_apply _)
  have m2 : Measurable (fun (w : ((Finset.range k).map (addLeftEmbedding n)) → ℝ)
      (j : Fin k) => w ⟨n + j.1, by simp⟩) :=
    measurable_pi_iff.2 (fun j => measurable_pi_apply _)
  exact h.comp m1 m2

theorem fresh_variates {Ω : Type*} [mΩ : MeasurableSpace Ω] (P : Measure Ω)
    [IsProbabilityMeasure P] (U : Ω → ℕ → ℝ) (hUm : ∀ i, Measurable (fun ω => U ω i))
    (hind : iIndepFun (fun i ω => U ω i) P)
    (hlaw : ∀ i, P.map (fun ω => U ω i) = volume.restrict (Set.Ico (0 : ℝ) 1))
    (τ : Ω → ℕ) (hτ : ∀ n, MeasurableSet[stopFiltration U n] {ω | τ ω = n}) (k : ℕ) :
    Measurable (freshVariates U τ k) ∧
      P.map (freshVariates U τ k) =
        Measure.pi (fun _ : Fin k => volume.restrict (Set.Ico (0 : ℝ) 1)) ∧
      ∀ A : Set Ω, (∀ n, MeasurableSet[stopFiltration U n] (A ∩ {ω | τ ω = n})) →
        ∀ {E : Set (Fin k → ℝ)}, MeasurableSet E →
          P (A ∩ freshVariates U τ k ⁻¹' E) =
            P A * (Measure.pi (fun _ : Fin k => volume.restrict (Set.Ico (0 : ℝ) 1))) E := by
  have hGle : ∀ n, stopFiltration U n ≤ mΩ := fun n =>
    (measurable_pi_iff.2 (fun j : Fin n => hUm j.1)).comap_le
  have hτm : ∀ n, MeasurableSet {ω | τ ω = n} := fun n => hGle n _ (hτ n)
  have hXm : Measurable (freshVariates U τ k) := by
    refine measurable_pi_iff.2 (fun j => ?_)
    intro s hs
    have : (fun ω => freshVariates U τ k ω j) ⁻¹' s =
        ⋃ n, {ω | τ ω = n} ∩ (fun ω => U ω (n + j.1)) ⁻¹' s := by
      ext ω
      simp only [Set.mem_preimage, Set.mem_iUnion, Set.mem_inter_iff, Set.mem_ofPred_eq,
        freshVariates]
      constructor
      · intro h; exact ⟨τ ω, rfl, h⟩
      · rintro ⟨n, hn, h⟩; rw [hn]; exact h
    rw [this]
    exact MeasurableSet.iUnion fun n => (hτm n).inter (hUm (n + j.1) hs)
  -- the law of a block of `k` consecutive variates
  have hblock : ∀ n, P.map (fun ω (j : Fin k) => U ω (n + j.1)) =
      Measure.pi (fun _ : Fin k => volume.restrict (Set.Ico (0 : ℝ) 1)) := by
    intro n
    have hp := hind.precomp (g := fun j : Fin k => n + j.1)
      (fun a b h => Fin.ext (by simpa using h))
    have := (iIndepFun_iff_map_fun_eq_pi_map
      (fun j : Fin k => (hUm (n + j.1)).aemeasurable)).1 hp
    rw [this]
    congr 1
    funext j
    exact hlaw _
  -- one block
  have step : ∀ n, ∀ A : Set Ω, MeasurableSet[stopFiltration U n] (A ∩ {ω | τ ω = n}) →
      ∀ {E : Set (Fin k → ℝ)}, MeasurableSet E →
      P (A ∩ {ω | τ ω = n} ∩ freshVariates U τ k ⁻¹' E) =
        P (A ∩ {ω | τ ω = n}) *
          (Measure.pi (fun _ : Fin k => volume.restrict (Set.Ico (0 : ℝ) 1))) E := by
    intro n A hAn E hE
    obtain ⟨B, hB, hBeq⟩ := hAn
    have hset : A ∩ {ω | τ ω = n} ∩ freshVariates U τ k ⁻¹' E =
        (fun ω (j : Fin n) => U ω j.1) ⁻¹' B ∩ (fun ω (j : Fin k) => U ω (n + j.1)) ⁻¹' E := by
      ext ω
      constructor
      · rintro ⟨hω, hE'⟩
        refine ⟨?_, ?_⟩
        · show ω ∈ (fun ω (j : Fin n) => U ω j.1) ⁻¹' B
          rw [hBeq]; exact hω
        · have hτω : τ ω = n := hω.2
          have hfv : freshVariates U τ k ω = fun j : Fin k => U ω (n + j.1) := by
            funext j; simp [freshVariates, hτω]
          have hE'' : freshVariates U τ k ω ∈ E := hE'
          rw [hfv] at hE''
          exact hE''
      · rintro ⟨hω, hE'⟩
        have hω' : ω ∈ A ∩ {ω | τ ω = n} := by rw [← hBeq]; exact hω
        refine ⟨hω', ?_⟩
        have hτω : τ ω = n := hω'.2
        have hfv : freshVariates U τ k ω = fun j : Fin k => U ω (n + j.1) := by
          funext j; simp [freshVariates, hτω]
        show freshVariates U τ k ω ∈ E
        rw [hfv]
        exact hE'
    rw [hset, (indep_blocks hUm hind n k).measure_inter_preimage_eq_mul B E hB hE, hBeq,
      ← Measure.map_apply (measurable_pi_iff.2 (fun j : Fin k => hUm (n + j.1))) hE,
      hblock n]
  -- sum over the values of `τ`
  have hmain : ∀ A : Set Ω, (∀ n, MeasurableSet[stopFiltration U n] (A ∩ {ω | τ ω = n})) →
      ∀ {E : Set (Fin k → ℝ)}, MeasurableSet E →
        P (A ∩ freshVariates U τ k ⁻¹' E) =
          P A * (Measure.pi (fun _ : Fin k => volume.restrict (Set.Ico (0 : ℝ) 1))) E := by
    intro A hA E hE
    have hAn : ∀ n, MeasurableSet (A ∩ {ω | τ ω = n}) := fun n => hGle n _ (hA n)
    have hdisj : ∀ S : ℕ → Set Ω, (∀ n, S n ⊆ {ω | τ ω = n}) → Pairwise (Function.onFun Disjoint S) := by
      intro S hS i j hij
      refine Set.disjoint_left.2 fun ω hi hj => hij ?_
      exact ((hS i hi).symm.trans (hS j hj))
    have hU1 : A ∩ freshVariates U τ k ⁻¹' E =
        ⋃ n, A ∩ {ω | τ ω = n} ∩ freshVariates U τ k ⁻¹' E := by
      ext ω
      simp only [Set.mem_inter_iff, Set.mem_iUnion, Set.mem_preimage, Set.mem_ofPred_eq]
      constructor
      · rintro ⟨hA', hE'⟩; exact ⟨τ ω, ⟨hA', rfl⟩, hE'⟩
      · rintro ⟨n, ⟨hA', _⟩, hE'⟩; exact ⟨hA', hE'⟩
    have hU2 : A = ⋃ n, A ∩ {ω | τ ω = n} := by
      ext ω
      simp only [Set.mem_inter_iff, Set.mem_iUnion, Set.mem_ofPred_eq]
      constructor
      · intro h; exact ⟨τ ω, h, rfl⟩
      · rintro ⟨n, h, _⟩; exact h
    rw [hU1, measure_iUnion
      (hdisj _ (fun n ω hω => hω.1.2))
      (fun n => (hAn n).inter (hXm hE))]
    simp_rw [step _ _ (hA _) hE]
    rw [ENNReal.tsum_mul_right, ← measure_iUnion (hdisj _ (fun n ω hω => hω.2)) hAn, ← hU2]
  refine ⟨hXm, ?_, hmain⟩
  ext E hE
  rw [Measure.map_apply hXm hE]
  have := hmain Set.univ (fun n => by simpa using hτ n) hE
  simpa using this

end SmcBvs

end
