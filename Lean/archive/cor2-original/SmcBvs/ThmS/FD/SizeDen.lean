import SmcBvs.ThmS.FD.Frame

/-!
# Theorem FD: Lemma C.2, the denominator (C.4) with the sign-adapted window (W1, skeleton)

`THM2.md` Lemma C.2 proof, *Denominator*: on `{E′ ≤ 2N}` (`E′ = ‖e_c‖²`),
`m^c_{b₊}(S₀)(y_c)/f₀(y_c) ≥ c_den D_{S₀}^{−1/2} n^{−1/2}` with `c_den = c′_IG e^{−3−ρ̄}`,
`c′_IG = min_{v∈[1/2,2]} IG(v; 0.51, b₊)`, `ρ̄ = M + M/(2φ₀²)`.

Route (THM2): `Q^c_{S₀} ≤ E′ + ρ`, `ρ = (‖μ‖² + ‖θ*‖²)/n ≤ ρ̄` (`LX.Qc_le_den` with `M′ = M/(Nφ₀²) ≤ M/(2φ₀²)`, from `‖θ*‖² ≤ ‖μ‖²/λ_min(G_{S₀})`);
the exponent `≥ F(v) − ρ/(2v)`, `F(v) = −(N/2) log v + (E′/2)(1 − 1/v)`; on the window
`I = [1, 1+n^{−1/2}]` if `E′ ≥ N`, `I = [1 − n^{−1/2}, 1]` otherwise (`I ⊆ [3/4, 5/4]` for `n ≥ 16`),
`F′(1)(v−1) ≥ 0` and `|F″| ≤ 6N`, so `F ≥ −3`. Reusable: `LX.Qc_le_den` (P1Aux), `LX.lintegral_ig_gauss`
(DenAux), the integral form of `mcB` used in `LX.lemDenRho`/`LX.den_analytic` (whose one-sided window is too lossy,
`THM2_REUSE.md` Risk 2).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix
open SmcBvs.LX (eC Qc f0 mcB bplus)

namespace SmcBvs
namespace TS

variable {n p : ℕ}

/-- `c′_IG = min_{v∈[1/2,2]} IG(v; 0.51, b₊)`. -/
def cIGw (M : ℝ) : ℝ := sInf ((fun v => igDens (a0 + 1 / 2) (bplus M) v) '' Set.Icc (1 / 2 : ℝ) 2)

/-- `ρ̄ = M + M/(2φ₀²)`. -/
def rhoBar (M φ0 : ℝ) : ℝ := M + M / (2 * φ0 ^ 2)

/-- `c_den = c′_IG e^{−3−ρ̄}`. -/
def cden (M φ0 : ℝ) : ℝ := cIGw M * Real.exp (-3 - rhoBar M φ0)

private theorem igDens_contW {M : ℝ} (hM : 0 ≤ M) :
    ContinuousOn (fun v => igDens (a0 + 1 / 2) (bplus M) v) (Set.Icc (1 / 2 : ℝ) 2) := by
  have h1 : ContinuousOn (fun v : ℝ => (bplus M) ^ (a0 + 1 / 2) / Real.Gamma (a0 + 1 / 2) *
      v ^ (-(a0 + 1 / 2) - 1) * Real.exp (-(bplus M) / v)) (Set.Icc (1 / 2 : ℝ) 2) := by
    refine ContinuousOn.mul (ContinuousOn.mul continuousOn_const ?_) ?_
    · exact ContinuousOn.rpow_const continuousOn_id fun x hx => Or.inl (by
        have := hx.1; show x ≠ 0; linarith)
    · exact Real.continuous_exp.comp_continuousOn
        (continuousOn_const.div continuousOn_id fun x hx => by
          have := hx.1; show x ≠ 0; linarith)
  refine h1.congr fun v hv => ?_
  have : 0 < v := by have := hv.1; linarith
  simp [igDens, this]

/-- The minimum defining `c′_IG` is attained. -/
theorem cIGw_isLeast {M : ℝ} (hM : 0 ≤ M) :
    IsLeast ((fun v => igDens (a0 + 1 / 2) (bplus M) v) '' Set.Icc (1 / 2 : ℝ) 2) (cIGw M) := by
  obtain ⟨x0, hx0, hmin⟩ := (isCompact_Icc (a := (1 / 2 : ℝ)) (b := 2)).exists_isMinOn
    (Set.nonempty_Icc.mpr (by norm_num)) (igDens_contW hM)
  have hleast : IsLeast ((fun v => igDens (a0 + 1 / 2) (bplus M) v) '' Set.Icc (1 / 2 : ℝ) 2)
      (igDens (a0 + 1 / 2) (bplus M) x0) :=
    ⟨⟨x0, hx0, rfl⟩, by rintro _ ⟨x, hx, rfl⟩; exact hmin hx⟩
  have : cIGw M = igDens (a0 + 1 / 2) (bplus M) x0 := hleast.csInf_eq
  rw [this]; exact hleast

/-- `c′_IG ≤ IG(v; 0.51, b₊)` on `[1/2, 2]`. -/
theorem cIGw_le {M v : ℝ} (hM : 0 ≤ M) (hv : v ∈ Set.Icc (1 / 2 : ℝ) 2) :
    cIGw M ≤ igDens (a0 + 1 / 2) (bplus M) v :=
  (cIGw_isLeast hM).2 ⟨v, hv, rfl⟩

theorem cIGw_pos {M : ℝ} (hM : 0 ≤ M) : 0 < cIGw M := by
  obtain ⟨⟨x0, hx0, hx⟩, _⟩ := cIGw_isLeast hM
  have hb := LX.bplus_pos hM
  have hv : 0 < x0 := by have := hx0.1; linarith
  have ha : 0 < a0 + 1 / 2 := by unfold a0; norm_num
  rw [← hx]
  simp only [igDens, hv, ite_true]
  have := Real.Gamma_pos_of_pos ha
  positivity

theorem cden_pos {M φ0 : ℝ} (hM : 0 ≤ M) : 0 < cden M φ0 := by
  unfold cden
  exact mul_pos (cIGw_pos hM) (Real.exp_pos _)

/-! ## The sign-adapted window -/

/-- Left end of the window `I`: `1` if `E′ ≥ N`, `1 − n^{−1/2}` otherwise (`I = [winLo, winLo + n^{−1/2}]`). -/
def winLo (n : ℕ) (E : ℝ) : ℝ := if (n : ℝ) - 1 ≤ E then 1 else 1 - 1 / Real.sqrt n

/-- **Pointwise bound on the window** (THM2's Taylor bound `F(v) ≥ −3N(v−1)² ≥ −3`, here in elementary form:
`log v ≤ v − 1`; `1/v ≤ 1 − h + h²` for `v = 1 + h`; `1/v ≤ 1 + h + 2h²` for `v = 1 − h`, `h ≤ 1/2`; the
sign condition `F′(1)(v − 1) ≥ 0` is `(E′ − N)h ≥ 0`, resp. `(N − E′)h ≥ 0`). Also `I ⊆ [3/4, 5/4]`. -/
theorem win_pt {n : ℕ} (hn : 16 ≤ n) {E B ρb v : ℝ} (hE : 0 ≤ E) (hE2 : E ≤ 2 * ((n : ℝ) - 1))
    (hB : 0 ≤ B) (hBρ : B ≤ ρb) (hv : v ∈ Set.Icc (winLo n E) (winLo n E + 1 / Real.sqrt n)) :
    (3 / 4 ≤ v ∧ v ≤ 5 / 4) ∧
      Real.exp (-E / 2) * Real.exp (-3 - ρb) ≤
        v ^ (-((n : ℝ) - 1) / 2) * Real.exp (-(E + B) / (2 * v)) := by
  have hn' : (16 : ℝ) ≤ n := by exact_mod_cast hn
  have hsq : 4 ≤ Real.sqrt n := by
    rw [show (4 : ℝ) = Real.sqrt 16 by
      rw [show (16 : ℝ) = 4 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
    exact Real.sqrt_le_sqrt hn'
  have hδ0 : 0 < 1 / Real.sqrt n := by positivity
  have hδ4 : 1 / Real.sqrt n ≤ 1 / 4 :=
    div_le_div_of_nonneg_left (by norm_num) (by norm_num) hsq
  have hδ2 : (1 / Real.sqrt n) ^ 2 = 1 / n := by
    rw [div_pow, Real.sq_sqrt (by linarith)]; simp
  have hNδ : ((n : ℝ) - 1) * (1 / Real.sqrt n) ^ 2 ≤ 1 := by
    rw [hδ2, mul_one_div, div_le_one (by linarith)]; linarith
  have hN0 : 0 ≤ (n : ℝ) - 1 := by linarith
  obtain ⟨hv1, hv2⟩ := hv
  suffices key : 3 / 4 ≤ v ∧ v ≤ 5 / 4 ∧
      -E / 2 + (-3 - ρb) ≤ Real.log v * (-((n : ℝ) - 1) / 2) + -(E + B) / (2 * v) by
    obtain ⟨k1, k2, k3⟩ := key
    refine ⟨⟨k1, k2⟩, ?_⟩
    have hv0 : 0 < v := by linarith
    rw [Real.rpow_def_of_pos hv0, ← Real.exp_add, ← Real.exp_add]
    exact Real.exp_le_exp.2 k3
  have hρ0 : 0 ≤ ρb := le_trans hB hBρ
  unfold winLo at hv1 hv2
  split_ifs at hv1 hv2 with hc
  · -- `E′ ≥ N`: `v = 1 + h`, `0 ≤ h ≤ n^{−1/2}`
    obtain ⟨h, rfl⟩ : ∃ h, v = 1 + h := ⟨v - 1, by ring⟩
    have hh0 : 0 ≤ h := by linarith
    have hhδ : h ≤ 1 / Real.sqrt n := by linarith
    have hv0 : 0 < 1 + h := by linarith
    refine ⟨by linarith, by linarith, ?_⟩
    have hlog : Real.log (1 + h) ≤ h := by
      have := Real.log_le_sub_one_of_pos hv0; linarith
    have hw1 : 1 / (1 + h) ≤ 1 - h + h ^ 2 := by
      rw [div_le_iff₀ hv0]; nlinarith [pow_nonneg hh0 3]
    have hw2 : 1 / (1 + h) ≤ 1 := by rw [div_le_one hv0]; linarith
    have e : -(E + B) / (2 * (1 + h)) = -(E * (1 / (1 + h)) + B * (1 / (1 + h))) / 2 := by
      rw [show (2 : ℝ) * (1 + h) = (1 + h) * 2 by ring, ← div_div]; ring
    rw [e]
    have a : h * (-((n : ℝ) - 1) / 2) ≤ Real.log (1 + h) * (-((n : ℝ) - 1) / 2) := by nlinarith
    have b : E * (1 / (1 + h)) ≤ E * (1 - h + h ^ 2) := mul_le_mul_of_nonneg_left hw1 hE
    have c : B * (1 / (1 + h)) ≤ B := mul_le_of_le_one_right hB hw2
    have d : 0 ≤ (E - ((n : ℝ) - 1)) * h := mul_nonneg (by linarith) hh0
    have hh2 : h ^ 2 ≤ (1 / Real.sqrt n) ^ 2 := pow_le_pow_left₀ hh0 hhδ 2
    have f : E * h ^ 2 ≤ 2 := by
      have := mul_le_mul_of_nonneg_left hh2 hE
      have := mul_le_mul_of_nonneg_right hE2 (sq_nonneg (1 / Real.sqrt n))
      nlinarith
    nlinarith
  · -- `E′ < N`: `v = 1 − h`, `0 ≤ h ≤ n^{−1/2} ≤ 1/4`
    obtain ⟨h, rfl⟩ : ∃ h, v = 1 - h := ⟨1 - v, by ring⟩
    have hh0 : 0 ≤ h := by linarith
    have hhδ : h ≤ 1 / Real.sqrt n := by linarith
    have hh4 : h ≤ 1 / 4 := le_trans hhδ hδ4
    have hv0 : 0 < 1 - h := by linarith
    refine ⟨by linarith, by linarith, ?_⟩
    have hlog : Real.log (1 - h) ≤ -h := by
      have := Real.log_le_sub_one_of_pos hv0; linarith
    have hw1 : 1 / (1 - h) ≤ 1 + h + 2 * h ^ 2 := by
      rw [div_le_iff₀ hv0]
      nlinarith [mul_nonneg (sq_nonneg h) (show (0 : ℝ) ≤ 1 - 2 * h by linarith)]
    have hw2 : 1 / (1 - h) ≤ 2 := by nlinarith
    have e : -(E + B) / (2 * (1 - h)) = -(E * (1 / (1 - h)) + B * (1 / (1 - h))) / 2 := by
      rw [show (2 : ℝ) * (1 - h) = (1 - h) * 2 by ring, ← div_div]; ring
    rw [e]
    have a : -h * (-((n : ℝ) - 1) / 2) ≤ Real.log (1 - h) * (-((n : ℝ) - 1) / 2) := by nlinarith
    have b : E * (1 / (1 - h)) ≤ E * (1 + h + 2 * h ^ 2) := mul_le_mul_of_nonneg_left hw1 hE
    have c : B * (1 / (1 - h)) ≤ B * 2 := mul_le_mul_of_nonneg_left hw2 hB
    have d : 0 ≤ (((n : ℝ) - 1) - E) * h := mul_nonneg (by linarith) hh0
    have hh2 : h ^ 2 ≤ (1 / Real.sqrt n) ^ 2 := pow_le_pow_left₀ hh0 hhδ 2
    have f : E * h ^ 2 ≤ 2 := by
      have := mul_le_mul_of_nonneg_left hh2 hE
      have := mul_le_mul_of_nonneg_right hE2 (sq_nonneg (1 / Real.sqrt n))
      nlinarith
    nlinarith

/-- **The window integral**: for `n ≥ 16`, `0 ≤ B ≤ ρ̄`, `0 ≤ E′ ≤ 2N`, `0 ≤ Q ≤ E′ + B`,
`c′_IG e^{−3−ρ̄} n^{−1/2} ≤ c_m(b₊)(2b₊ + Q)^{−ν} / ((2π)^{−N/2} e^{−E′/2})` (the integral form of the contrast
marginal, `LX.lintegral_ig_gauss`, restricted to the sign-adapted window). -/
theorem den_win {n : ℕ} (hn : 16 ≤ n) {M ρb B E Q : ℝ} (hM : 0 ≤ M) (hB : 0 ≤ B) (hBρ : B ≤ ρb)
    (hE : 0 ≤ E) (hE2 : E ≤ 2 * ((n : ℝ) - 1)) (hQ : 0 ≤ Q) (hQE : Q ≤ E + B) :
    cIGw M * Real.exp (-3 - ρb) * (n : ℝ) ^ (-(1 : ℝ) / 2) ≤
      (LX.cmarg n (bplus M) * (2 * bplus M + Q) ^ (-(nuPost n))) /
        ((2 * Real.pi) ^ (-((n : ℝ) - 1) / 2) * Real.exp (-E / 2)) := by
  unfold LX.cmarg
  have hn1 : 1 ≤ n := by omega
  have hn' : (1 : ℝ) ≤ n := by exact_mod_cast hn1
  have hb := LX.bplus_pos hM
  have ha : 0 < a0 + 1 / 2 := by unfold a0; norm_num
  have hcI := cIGw_pos hM
  have hsq : 0 < Real.sqrt n := Real.sqrt_pos.2 (by linarith)
  have hNc : ((n - 1 : ℕ) : ℝ) = (n : ℝ) - 1 := by rw [Nat.cast_sub hn1, Nat.cast_one]
  have hν : a0 + 1 / 2 + ((n - 1 : ℕ) : ℝ) / 2 = nuPost n := by
    unfold nuPost; rw [hNc]; ring
  have hWpos : ∀ v ∈ Set.Icc (winLo n E) (winLo n E + 1 / Real.sqrt n), (0 : ℝ) < v := fun v hv => by
    have := (win_pt hn hE hE2 hB hBρ hv).1.1; linarith
  set δ : ℝ := 1 / Real.sqrt n with hδ
  have hδ0 : 0 < δ := by positivity
  set lo : ℝ := winLo n E with hlo
  set K : ℝ := Real.exp (-3 - ρb) with hK
  have hKpos : 0 < K := Real.exp_pos _
  set f0' : ℝ := (2 * Real.pi) ^ (-((n : ℝ) - 1) / 2) * Real.exp (-E / 2) with hf0'
  have hf0pos : 0 < f0' := by rw [hf0']; positivity
  set cm : ℝ := (2 * bplus M) ^ (a0 + 1 / 2) * Real.Gamma (nuPost n) /
          (Real.pi ^ (((n : ℝ) - 1) / 2) * Real.Gamma (a0 + 1 / 2)) with hcm
  have hcmpos : 0 < cm := by
    have h3 := Real.Gamma_pos_of_pos (nuPost_pos n)
    have h4 := Real.Gamma_pos_of_pos ha
    rw [hcm]; positivity
  have hI := LX.lintegral_ig_gauss (n - 1) ha hb (by linarith : 0 ≤ E + B)
  rw [hν, hNc] at hI
  change ∫⁻ v in Set.Ioi (0 : ℝ), ENNReal.ofReal (igDens (a0 + 1 / 2) (bplus M) v *
        ((2 * Real.pi * v) ^ (-((n : ℝ) - 1) / 2) * Real.exp (-(E + B) / (2 * v))))
      = ENNReal.ofReal (cm * (2 * bplus M + (E + B)) ^ (-(nuPost n))) at hI
  have hwin : ENNReal.ofReal (cIGw M * (f0' * K)) * ENNReal.ofReal δ ≤
      ENNReal.ofReal (cm * (2 * bplus M + (E + B)) ^ (-(nuPost n))) := by
    rw [← hI]
    calc ENNReal.ofReal (cIGw M * (f0' * K)) * ENNReal.ofReal δ
        = ∫⁻ v in Set.Icc lo (lo + δ), ENNReal.ofReal (cIGw M * (f0' * K)) := by
          rw [setLIntegral_const, Real.volume_Icc]
          congr 2; ring
      _ ≤ ∫⁻ v in Set.Icc lo (lo + δ), ENNReal.ofReal (igDens (a0 + 1 / 2) (bplus M) v *
            ((2 * Real.pi * v) ^ (-((n : ℝ) - 1) / 2) * Real.exp (-(E + B) / (2 * v)))) := by
          refine setLIntegral_mono' measurableSet_Icc fun v hv => ?_
          apply ENNReal.ofReal_le_ofReal
          obtain ⟨⟨hv1, hv2⟩, hpt⟩ := win_pt hn hE hE2 hB hBρ hv
          have hv0 : 0 < v := by linarith
          have h1 := cIGw_le hM (v := v) ⟨by linarith, by linarith⟩
          have e : (2 * Real.pi * v) ^ (-((n : ℝ) - 1) / 2)
              = (2 * Real.pi) ^ (-((n : ℝ) - 1) / 2) * v ^ (-((n : ℝ) - 1) / 2) :=
            Real.mul_rpow (by positivity) hv0.le
          have hnn : 0 ≤ igDens (a0 + 1 / 2) (bplus M) v := igDens_nonneg ha hb.le v
          rw [e]
          have h3 : f0' * K ≤ (2 * Real.pi) ^ (-((n : ℝ) - 1) / 2) * v ^ (-((n : ℝ) - 1) / 2)
              * Real.exp (-(E + B) / (2 * v)) := by
            rw [hf0']
            have := mul_le_mul_of_nonneg_left hpt
              (by positivity : (0:ℝ) ≤ (2 * Real.pi) ^ (-((n : ℝ) - 1) / 2))
            calc _ = (2 * Real.pi) ^ (-((n : ℝ) - 1) / 2) * (Real.exp (-E / 2) * K) := by ring
              _ ≤ _ := by rw [hK] at *; linarith
          calc cIGw M * (f0' * K) ≤ igDens (a0 + 1 / 2) (bplus M) v *
                ((2 * Real.pi) ^ (-((n : ℝ) - 1) / 2) * v ^ (-((n : ℝ) - 1) / 2)
                  * Real.exp (-(E + B) / (2 * v))) :=
                mul_le_mul h1 h3 (by positivity) hnn
            _ = _ := by ring
      _ ≤ _ := lintegral_mono_set (fun v hv => (show (0 : ℝ) < v from hWpos v hv))
  have hL : 0 ≤ cIGw M * (f0' * K) := by positivity
  rw [← ENNReal.ofReal_mul hL, ENNReal.ofReal_le_ofReal_iff (by positivity)] at hwin
  have hmono : cm * (2 * bplus M + (E + B)) ^ (-(nuPost n)) ≤
      cm * (2 * bplus M + Q) ^ (-(nuPost n)) := by
    refine mul_le_mul_of_nonneg_left ?_ hcmpos.le
    exact Real.rpow_le_rpow_of_nonpos (by linarith) (by linarith) (by linarith [nuPost_pos n])
  rw [le_div_iff₀ hf0pos]
  have e : (n : ℝ) ^ (-(1 : ℝ) / 2) = δ := by
    rw [hδ, Real.sqrt_eq_rpow, show (-1 : ℝ) / 2 = -(1 / 2) by norm_num,
      Real.rpow_neg (by positivity)]
    simp
  rw [e]
  calc cIGw M * K * δ * f0' = cIGw M * (f0' * K) * δ := by ring
    _ ≤ _ := hwin.trans hmono

/-- `λ_min(AᵀA) ‖w‖² ≤ ‖Aw‖²`. -/
theorem lambdaMin_gram_mul_le {ι κ : Type*} [Fintype ι] [Fintype κ] (A : Matrix ι κ ℝ) (w : κ → ℝ) :
    lambdaMin (Aᵀ * A) * (w ⬝ᵥ w) ≤ (A *ᵥ w) ⬝ᵥ (A *ᵥ w) := by
  classical
  by_cases hw : w = 0
  · subst hw; simp
  · have hpos : 0 < w ⬝ᵥ w := by
      rcases (dot_self_nonneg' w).lt_or_eq with h | h
      · exact h
      · exact absurd (dotProduct_self_eq_zero.1 h.symm) hw
    have hq : w ⬝ᵥ (Aᵀ * A) *ᵥ w = (A *ᵥ w) ⬝ᵥ (A *ᵥ w) := by
      rw [← mulVec_mulVec, dot_mulVec_transpose]
    have hbdd : BddBelow (Set.range fun u : {u : κ → ℝ // u ≠ 0} =>
        (u.1 ⬝ᵥ (Aᵀ * A) *ᵥ u.1) / (u.1 ⬝ᵥ u.1)) := by
      refine ⟨0, ?_⟩
      rintro _ ⟨u, rfl⟩
      simp only
      rw [← mulVec_mulVec, dot_mulVec_transpose]
      exact div_nonneg (dot_self_nonneg' _) (dot_self_nonneg' _)
    have h := ciInf_le hbdd ⟨w, hw⟩
    unfold lambdaMin
    rw [← hq]
    exact (le_div_iff₀ hpos).1 h

/-- The columns of the standardised design: `Aof D_X T = X_T`. -/
theorem Aof_DX_eq (X : Fin n → Fin p → ℝ) (T : Finset (Fin p)) : Aof (DX X) T = XT X T := by
  ext i j; rfl

/-- **(C.4)** (sign-adapted window): for `n ≥ 16`, no constant column, (E), `λ_min(G_{S₀}) ≥ Nφ₀²`, `s_y > 0` and
`‖e_c‖² ≤ 2N`: `m^c_{b₊}(S₀)(y_c)/f₀(y_c) ≥ c_den D_{S₀}^{−1/2} n^{−1/2}`. -/
theorem den_sign (hn : 16 ≤ n) {X : Fin n → Fin p → ℝ} {β : Fin p → ℝ} {M φ0 : ℝ} (hM : 0 ≤ M)
    (hφ0 : 0 < φ0) (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j))
    (hmu : ∑ i, muVec (DX X) β i ^ 2 ≤ n * M)
    (hlam : ((n : ℝ) - 1) * φ0 ^ 2 ≤ lambdaMin (gramT X (suppF β)))
    (ε : Fin n → ℝ) (hy : ¬ IsConstVec (yraw (noiseData X β ε)))
    (hE : sq (eC ε) ≤ 2 * ((n : ℝ) - 1)) :
    cden M φ0 * Dfac n (XT X (suppF β)) ^ (-(1 : ℝ) / 2) * (n : ℝ) ^ (-(1 : ℝ) / 2) ≤
      mcB (noiseData X β ε) (bplus M) (suppF β) / f0 n ε := by
  have hn2 : 2 ≤ n := by omega
  have hn' : (16 : ℝ) ≤ n := by exact_mod_cast hn
  have hNφ : 0 < ((n : ℝ) - 1) * φ0 ^ 2 := mul_pos (by linarith) (by positivity)
  -- `‖θ*‖² ≤ ‖μ‖²/λ_min(G_{S₀}) ≤ n M′`, `M′ = M/(Nφ₀²)`
  have hmuw := LX.muVec_eq_theta hn2 (X := X) (β := β) hnc
  set w : suppF β → ℝ := fun j => thetaVec (DX X) β j with hw
  have hth : ∑ j, thetaVec (DX X) β j ^ 2 ≤ n * (M / (((n : ℝ) - 1) * φ0 ^ 2)) := by
    have hsum : ∑ j, thetaVec (DX X) β j ^ 2 = w ⬝ᵥ w := by
      have : w ⬝ᵥ w = ∑ j : suppF β, thetaVec (DX X) β j ^ 2 := by
        simp [dotProduct, pow_two, hw]
      rw [this, Finset.sum_coe_sort (suppF β) (fun j => thetaVec (DX X) β j ^ 2)]
      symm
      apply Finset.sum_subset (Finset.subset_univ _)
      intro j _ hj
      have : β j = 0 := by
        by_contra hb
        exact hj (by simp [suppF, hb])
      simp [thetaVec, this]
    have hq := lambdaMin_gram_mul_le (Aof (DX X) (suppF β)) w
    rw [← hmuw, Aof_DX_eq] at hq
    have hmu2 : muVec (DX X) β ⬝ᵥ muVec (DX X) β = ∑ i, muVec (DX X) β i ^ 2 := by
      simp [dotProduct, pow_two]
    have hg : gramT X (suppF β) = (XT X (suppF β))ᵀ * XT X (suppF β) := rfl
    rw [← hg, hmu2] at hq
    rw [hsum, ← mul_div_assoc, le_div_iff₀ hNφ]
    nlinarith [mul_le_mul_of_nonneg_right hlam (dot_self_nonneg' w)]
  have hQE := LX.Qc_le_den hn2 X β hnc hmu hth ε
  have hM' : M / (((n : ℝ) - 1) * φ0 ^ 2) ≤ M / (2 * φ0 ^ 2) :=
    div_le_div_of_nonneg_left hM (by positivity) (by nlinarith [sq_nonneg φ0])
  have hB0 : 0 ≤ M + M / (((n : ℝ) - 1) * φ0 ^ 2) := by positivity
  have hBρ : M + M / (((n : ℝ) - 1) * φ0 ^ 2) ≤ rhoBar M φ0 := by unfold rhoBar; linarith
  have hE0 : 0 ≤ eC ε ⬝ᵥ eC ε := dot_self_nonneg' _
  have hQ0 : 0 ≤ Qc (noiseData X β ε) (suppF β) := by
    have := QS_nonneg (by omega) (noiseData X β ε) (suppF β); unfold Qc; positivity
  have key := den_win hn hM hB0 hBρ hE0 hE hQ0 hQE
  have hD : DS (noiseData X β ε) (suppF β) = Dfac n (XT X (suppF β)) := by
    unfold DS; rw [LX.Aof_noiseData, Aof_DX_eq]
  have hDp : 0 ≤ Dfac n (XT X (suppF β)) ^ (-(1 : ℝ) / 2) := by
    have := DS_pos (noiseData X β ε) (suppF β); rw [hD] at this; positivity
  have e : mcB (noiseData X β ε) (bplus M) (suppF β) / f0 n ε =
      Dfac n (XT X (suppF β)) ^ (-(1 : ℝ) / 2) *
        ((LX.cmarg n (bplus M) * (2 * bplus M + Qc (noiseData X β ε) (suppF β)) ^ (-(nuPost n))) /
          ((2 * Real.pi) ^ (-((n : ℝ) - 1) / 2) * Real.exp (-(eC ε ⬝ᵥ eC ε) / 2))) := by
    unfold mcB f0; rw [hD]; ring
  rw [e]
  calc cden M φ0 * Dfac n (XT X (suppF β)) ^ (-(1 : ℝ) / 2) * (n : ℝ) ^ (-(1 : ℝ) / 2)
      = Dfac n (XT X (suppF β)) ^ (-(1 : ℝ) / 2) *
          (cIGw M * Real.exp (-3 - rhoBar M φ0) * (n : ℝ) ^ (-(1 : ℝ) / 2)) := by
        unfold cden; ring
    _ ≤ _ := mul_le_mul_of_nonneg_left key hDp

end TS
end SmcBvs
