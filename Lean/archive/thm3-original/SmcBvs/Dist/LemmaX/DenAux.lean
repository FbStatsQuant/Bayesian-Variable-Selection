import SmcBvs.Dist.LemmaX.ContrastMarg
import SmcBvs.Dist.LemmaX.Constants

/-!
# Lemma X, `lemDenRho`: the analytic core (window `v ∈ [1, 1 + n^{-1/2}]`)

`c_m(b) (2b + Q)^{−ν} / f₀ ≥ c_IG n^{−1/2} exp(−Λ″)` for `Q ≤ E′ + B` ([P1] `lem:den` proof, `ρ′` version):
`c_m(b)(2b + x)^{−ν} = ∫_{v>0} IG(a,b)(v) (2πv)^{−N/2} e^{−x/(2v)} dv`, restricted to the window
`v ∈ [1, 1 + 1/√n] ⊂ [1,2]` where `IG ≥ c_IG` and
`v^{−N/2} e^{−(E′+B)/(2v)} ≥ e^{−E′/2} e^{−Λ″}` (`log v ≤ v − 1`, `1/v ≥ 2 − v`).
-/

set_option linter.unusedSectionVars false

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Matrix

namespace SmcBvs.LX

/-- the `v`-integral of `IG(a,b)(v) · (2πv)^{−N/2} e^{−x/(2v)}`. -/
theorem lintegral_ig_gauss (N : ℕ) {a b x : ℝ} (ha : 0 < a) (hb : 0 < b) (hx : 0 ≤ x) :
    ∫⁻ v in Set.Ioi (0 : ℝ), ENNReal.ofReal (igDens a b v *
        ((2 * Real.pi * v) ^ (-(N : ℝ) / 2) * Real.exp (-x / (2 * v))))
      = ENNReal.ofReal ((2 * b) ^ a * Real.Gamma (a + (N : ℝ) / 2) /
          (Real.pi ^ ((N : ℝ) / 2) * Real.Gamma a) * (2 * b + x) ^ (-(a + (N : ℝ) / 2))) := by
  set β : ℝ := b + x / 2 with hβ
  have hβpos : 0 < β := by rw [hβ]; positivity
  set ν : ℝ := a + (N : ℝ) / 2 with hν
  have hνpos : 0 < ν := by rw [hν]; positivity
  set C1 : ℝ := b ^ a / Real.Gamma a * (2 * Real.pi) ^ (-(N : ℝ) / 2)
    * Real.Gamma ν * β ^ (-ν) with hC1
  have hC1pos : 0 ≤ C1 := by
    have := Real.Gamma_pos_of_pos ha
    have := Real.Gamma_pos_of_pos hνpos
    rw [hC1]; positivity
  have hmc : C1 = (2 * b) ^ a * Real.Gamma (a + (N : ℝ) / 2) /
          (Real.pi ^ ((N : ℝ) / 2) * Real.Gamma a) * (2 * b + x) ^ (-(a + (N : ℝ) / 2)) := by
    have := m_const (a := a) (b0 := b) (nn := (N : ℝ)) (Q := x) (dd := 1) hb hx
    rw [Real.one_rpow, mul_one, mul_one] at this
    rw [hC1, hβ, hν]
    exact this
  have hpt : ∀ v ∈ Set.Ioi (0 : ℝ), ENNReal.ofReal (igDens a b v *
        ((2 * Real.pi * v) ^ (-(N : ℝ) / 2) * Real.exp (-x / (2 * v))))
      = ENNReal.ofReal C1 * ENNReal.ofReal (igDens ν β v) := by
    intro v hv
    have hv : 0 < v := hv
    rw [← ENNReal.ofReal_mul hC1pos]
    congr 1
    have hig : igDens a b v = b ^ a / Real.Gamma a * v ^ (-a - 1) * Real.exp (-b / v) := by
      simp only [igDens, hv, ↓reduceIte]
    have hig2 : igDens ν β v = β ^ ν / Real.Gamma ν * v ^ (-ν - 1) * Real.exp (-β / v) := by
      simp only [igDens, hv, ↓reduceIte]
    have hΓ : Real.Gamma ν ≠ 0 := (Real.Gamma_pos_of_pos hνpos).ne'
    have hbb : β ^ (-ν) * β ^ ν = 1 := by
      rw [← Real.rpow_add hβpos]; simp
    have hv1 : v ^ (-a - 1) * v ^ (-(N : ℝ) / 2) = v ^ (-ν - 1) := by
      rw [← Real.rpow_add hv]; congr 1; rw [hν]; ring
    have hexp : Real.exp (-b / v) * Real.exp (-x / (2 * v)) = Real.exp (-β / v) := by
      rw [← Real.exp_add]; congr 1; rw [hβ]; field_simp; ring
    rw [hig, hig2, Real.mul_rpow (by positivity) hv.le]
    calc b ^ a / Real.Gamma a * v ^ (-a - 1) * Real.exp (-b / v) *
          ((2 * Real.pi) ^ (-(N : ℝ) / 2) * v ^ (-(N : ℝ) / 2) * Real.exp (-x / (2 * v)))
        = (b ^ a / Real.Gamma a * (2 * Real.pi) ^ (-(N : ℝ) / 2))
            * (v ^ (-a - 1) * v ^ (-(N : ℝ) / 2))
            * (Real.exp (-b / v) * Real.exp (-x / (2 * v))) := by ring
      _ = (b ^ a / Real.Gamma a * (2 * Real.pi) ^ (-(N : ℝ) / 2))
            * v ^ (-ν - 1) * Real.exp (-β / v) := by rw [hv1, hexp]
      _ = _ := by
        rw [hC1]
        calc _ = (b ^ a / Real.Gamma a * (2 * Real.pi) ^ (-(N : ℝ) / 2))
              * (Real.Gamma ν / Real.Gamma ν) * (β ^ (-ν) * β ^ ν)
              * v ^ (-ν - 1) * Real.exp (-β / v) := by
                rw [div_self hΓ, hbb]; ring
          _ = _ := by ring
  rw [setLIntegral_congr_fun measurableSet_Ioi hpt, lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  have := igMeasure_Ioi hνpos hβpos
  unfold igMeasure at this
  rw [withDensity_apply _ measurableSet_Ioi] at this
  rw [this, mul_one, hmc]

/-- The window inequality. -/
theorem window_ineq {n : ℕ} (hn : 1 ≤ n) {E B v : ℝ} (hE : 0 ≤ E) (hB : 0 ≤ B) (hv1 : 1 ≤ v)
    (hv2 : v ≤ 1 + 1 / Real.sqrt n) :
    Real.exp (-(|E - ((n : ℝ) - 1)| / (2 * Real.sqrt n) + E / (2 * n) + B / 2)) * Real.exp (-E / 2)
      ≤ v ^ (-((n : ℝ) - 1) / 2) * Real.exp (-(E + B) / (2 * v)) := by
  have hn' : (1 : ℝ) ≤ n := by exact_mod_cast hn
  have hv0 : 0 < v := by linarith
  have hsq : 0 < Real.sqrt n := Real.sqrt_pos.2 (by linarith)
  set δ : ℝ := 1 / Real.sqrt n with hδ
  have hδ0 : 0 < δ := by positivity
  have hδ2 : δ ^ 2 = 1 / n := by
    rw [hδ, div_pow, Real.sq_sqrt (by linarith)]; simp
  set h : ℝ := v - 1 with hh
  have hh0 : 0 ≤ h := by linarith
  have hhδ : h ≤ δ := by linarith
  have hlog : Real.log v ≤ h := Real.log_le_sub_one_of_pos hv0
  have hN0 : 0 ≤ (n : ℝ) - 1 := by linarith
  -- power part
  have hpow : Real.exp (-(((n : ℝ) - 1) * h) / 2) ≤ v ^ (-((n : ℝ) - 1) / 2) := by
    rw [Real.rpow_def_of_pos hv0]
    apply Real.exp_le_exp.2
    have : ((n : ℝ) - 1) * Real.log v ≤ ((n : ℝ) - 1) * h := mul_le_mul_of_nonneg_left hlog hN0
    have e : Real.log v * (-((n : ℝ) - 1) / 2) = -(((n : ℝ) - 1) * Real.log v) / 2 := by ring
    rw [e]; linarith
  -- exponent part
  have hu : 1 - h ≤ 1 / v := by
    rw [le_div_iff₀ hv0]; nlinarith
  have hu2 : 1 / v ≤ 1 := by rw [div_le_one hv0]; exact hv1
  have e1 : (E + B) / (2 * v) = (E + B) * (1 / v) / 2 := by field_simp
  have h1 : E * h * (1 - h) ≤ E * h * (1 / v) := mul_le_mul_of_nonneg_left hu (mul_nonneg hE hh0)
  have h2 : B * (1 / v) ≤ B := by nlinarith
  have hd : -(|E - ((n : ℝ) - 1)| * δ) ≤ (E - ((n : ℝ) - 1)) * h := by
    have := neg_abs_le (E - ((n : ℝ) - 1))
    have h3 : |E - ((n : ℝ) - 1)| * h ≤ |E - ((n : ℝ) - 1)| * δ :=
      mul_le_mul_of_nonneg_left hhδ (abs_nonneg _)
    nlinarith [mul_nonneg (abs_nonneg (E - ((n : ℝ) - 1))) hh0]
  have h4 : E * h ^ 2 ≤ E * δ ^ 2 := by
    have : h ^ 2 ≤ δ ^ 2 := by nlinarith
    exact mul_le_mul_of_nonneg_left this hE
  have e2 : |E - ((n : ℝ) - 1)| / (2 * Real.sqrt n) = |E - ((n : ℝ) - 1)| * δ / 2 := by
    rw [hδ]; field_simp
  have e3 : E / (2 * n) = E * δ ^ 2 / 2 := by rw [hδ2]; field_simp
  have hexp : -(|E - ((n : ℝ) - 1)| / (2 * Real.sqrt n) + E / (2 * n) + B / 2) + (-E / 2) ≤
      -(((n : ℝ) - 1) * h) / 2 + (-(E + B) / (2 * v)) := by
    rw [e2, e3]
    have : -(E + B) / (2 * v) = -((E + B) * (1 / v)) / 2 := by rw [neg_div, e1]; ring
    rw [this]
    have h5 : 1 / v = 1 - h * (1 / v) := by rw [hh]; field_simp; ring
    have h6 : E * (1 / v) = E - E * h * (1 / v) := by
      calc E * (1 / v) = E * (1 - h * (1 / v)) := by rw [← h5]
        _ = E - E * h * (1 / v) := by ring
    have h7 : (E + B) * (1 / v) = E * (1 / v) + B * (1 / v) := by ring
    rw [h7]
    linarith [h1, h2, h4, hd, h6]
  calc _ = Real.exp (-(|E - ((n : ℝ) - 1)| / (2 * Real.sqrt n) + E / (2 * n) + B / 2) + (-E / 2)) := by
        rw [Real.exp_add]
    _ ≤ Real.exp (-(((n : ℝ) - 1) * h) / 2 + (-(E + B) / (2 * v))) := Real.exp_le_exp.2 hexp
    _ = Real.exp (-(((n : ℝ) - 1) * h) / 2) * Real.exp (-(E + B) / (2 * v)) := Real.exp_add _ _
    _ ≤ _ := mul_le_mul_of_nonneg_right hpow (Real.exp_pos _).le

/-- **The denominator bound, analytic part** ([P1] `lem:den` with `ρ′ ≤ B`). -/
theorem den_analytic {n : ℕ} (hn : 2 ≤ n) {M : ℝ} (hM : 0 ≤ M) {B E Q : ℝ} (hB : 0 ≤ B)
    (hE : 0 ≤ E) (hQ : 0 ≤ Q) (hQE : Q ≤ E + B) :
    cIG M * (n : ℝ) ^ (-(1 : ℝ) / 2) *
        Real.exp (-(|E - ((n : ℝ) - 1)| / (2 * Real.sqrt n) + E / (2 * n) + B / 2)) ≤
      ((2 * bplus M) ^ (a0 + 1 / 2) * Real.Gamma (nuPost n) /
          (Real.pi ^ (((n : ℝ) - 1) / 2) * Real.Gamma (a0 + 1 / 2))
          * (2 * bplus M + Q) ^ (-(nuPost n))) /
        ((2 * Real.pi) ^ (-((n : ℝ) - 1) / 2) * Real.exp (-E / 2)) := by
  have hn1 : 1 ≤ n := by omega
  have hn' : (1 : ℝ) ≤ n := by exact_mod_cast hn1
  have hb := bplus_pos hM
  have ha : 0 < a0 + 1 / 2 := by unfold a0; norm_num
  have hcIG := cIG_pos hM
  have hsq : 0 < Real.sqrt n := Real.sqrt_pos.2 (by linarith)
  have hNc : ((n - 1 : ℕ) : ℝ) = (n : ℝ) - 1 := by rw [Nat.cast_sub hn1, Nat.cast_one]
  have hν : a0 + 1 / 2 + ((n - 1 : ℕ) : ℝ) / 2 = nuPost n := by
    unfold nuPost; rw [hNc]; ring
  set δ : ℝ := 1 / Real.sqrt n with hδ
  have hδ0 : 0 < δ := by positivity
  have hδ1 : δ ≤ 1 := by
    rw [hδ, div_le_one hsq]
    calc (1 : ℝ) = Real.sqrt 1 := Real.sqrt_one.symm
      _ ≤ Real.sqrt n := Real.sqrt_le_sqrt hn'
  set Λ : ℝ := |E - ((n : ℝ) - 1)| / (2 * Real.sqrt n) + E / (2 * n) + B / 2 with hΛ
  set f0' : ℝ := (2 * Real.pi) ^ (-((n : ℝ) - 1) / 2) * Real.exp (-E / 2) with hf0'
  have hf0pos : 0 < f0' := by rw [hf0']; positivity
  set cm : ℝ := (2 * bplus M) ^ (a0 + 1 / 2) * Real.Gamma (nuPost n) /
          (Real.pi ^ (((n : ℝ) - 1) / 2) * Real.Gamma (a0 + 1 / 2)) with hcm
  have hcmpos : 0 < cm := by
    have h3 := Real.Gamma_pos_of_pos (nuPost_pos n)
    have h4 := Real.Gamma_pos_of_pos ha
    rw [hcm]; positivity
  -- the integral identity at `x = E + B`
  have hI := lintegral_ig_gauss (n - 1) ha hb (by linarith : 0 ≤ E + B)
  rw [hν, hNc] at hI
  change ∫⁻ v in Set.Ioi (0 : ℝ), ENNReal.ofReal (igDens (a0 + 1 / 2) (bplus M) v *
        ((2 * Real.pi * v) ^ (-((n : ℝ) - 1) / 2) * Real.exp (-(E + B) / (2 * v))))
      = ENNReal.ofReal (cm * (2 * bplus M + (E + B)) ^ (-(nuPost n))) at hI
  -- window lower bound
  have hwin : ENNReal.ofReal (cIG M * (f0' * Real.exp (-Λ))) * ENNReal.ofReal δ ≤
      ENNReal.ofReal (cm * (2 * bplus M + (E + B)) ^ (-(nuPost n))) := by
    rw [← hI]
    calc ENNReal.ofReal (cIG M * (f0' * Real.exp (-Λ))) * ENNReal.ofReal δ
        = ∫⁻ v in Set.Icc (1 : ℝ) (1 + δ), ENNReal.ofReal (cIG M * (f0' * Real.exp (-Λ))) := by
          rw [setLIntegral_const, Real.volume_Icc]
          congr 2; ring
      _ ≤ ∫⁻ v in Set.Icc (1 : ℝ) (1 + δ), ENNReal.ofReal (igDens (a0 + 1 / 2) (bplus M) v *
            ((2 * Real.pi * v) ^ (-((n : ℝ) - 1) / 2) * Real.exp (-(E + B) / (2 * v)))) := by
          refine setLIntegral_mono' measurableSet_Icc fun v hv => ?_
          apply ENNReal.ofReal_le_ofReal
          have hv1 : 1 ≤ v := hv.1
          have hv2 : v ≤ 1 + δ := hv.2
          have hv0 : 0 < v := by linarith
          have h1 := cIG_le hM (v := v) ⟨hv1, by linarith⟩
          have h2 := window_ineq hn1 hE hB hv1 hv2
          have e : (2 * Real.pi * v) ^ (-((n : ℝ) - 1) / 2)
              = (2 * Real.pi) ^ (-((n : ℝ) - 1) / 2) * v ^ (-((n : ℝ) - 1) / 2) :=
            Real.mul_rpow (by positivity) hv0.le
          have hnn : 0 ≤ igDens (a0 + 1 / 2) (bplus M) v := igDens_nonneg ha hb.le v
          rw [e]
          have h3 : f0' * Real.exp (-Λ) ≤ (2 * Real.pi) ^ (-((n : ℝ) - 1) / 2) * v ^ (-((n : ℝ) - 1) / 2)
              * Real.exp (-(E + B) / (2 * v)) := by
            rw [hf0']
            have := mul_le_mul_of_nonneg_left h2 (by positivity : (0:ℝ) ≤ (2 * Real.pi) ^ (-((n : ℝ) - 1) / 2))
            calc _ = (2 * Real.pi) ^ (-((n : ℝ) - 1) / 2) * (Real.exp (-Λ) * Real.exp (-E / 2)) := by ring
              _ ≤ _ := by rw [hΛ] at *; linarith
          calc cIG M * (f0' * Real.exp (-Λ)) ≤ igDens (a0 + 1 / 2) (bplus M) v *
                ((2 * Real.pi) ^ (-((n : ℝ) - 1) / 2) * v ^ (-((n : ℝ) - 1) / 2)
                  * Real.exp (-(E + B) / (2 * v))) :=
                mul_le_mul h1 h3 (by positivity) hnn
            _ = _ := by ring
      _ ≤ _ := lintegral_mono_set (fun v hv => (show (0 : ℝ) < v from lt_of_lt_of_le one_pos hv.1))
  -- back to reals
  have hL : 0 ≤ cIG M * (f0' * Real.exp (-Λ)) := by positivity
  rw [← ENNReal.ofReal_mul hL, ENNReal.ofReal_le_ofReal_iff (by positivity)] at hwin
  have hmono : cm * (2 * bplus M + (E + B)) ^ (-(nuPost n)) ≤ cm * (2 * bplus M + Q) ^ (-(nuPost n)) := by
    refine mul_le_mul_of_nonneg_left ?_ hcmpos.le
    exact Real.rpow_le_rpow_of_nonpos (by linarith) (by linarith) (by linarith [nuPost_pos n])
  rw [le_div_iff₀ hf0pos]
  have e : (n : ℝ) ^ (-(1 : ℝ) / 2) = δ := by
    rw [hδ, Real.sqrt_eq_rpow, show (-1 : ℝ) / 2 = -(1 / 2) by norm_num,
      Real.rpow_neg (by positivity)]
    simp
  rw [e]
  calc cIG M * δ * Real.exp (-Λ) * f0' = cIG M * (f0' * Real.exp (-Λ)) * δ := by ring
    _ ≤ _ := hwin.trans hmono

end SmcBvs.LX
