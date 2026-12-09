import SmcBvs.Dist.LemmaX.P1
import SmcBvs.Dist.LemmaX.Retained
import SmcBvs.Dist.LemmaX.NoiseAux2
import SmcBvs.LinAlg.SpectralDet
import SmcBvs.LinAlg.SpectralCore
import SmcBvs.Prior.Lemmas

/-!
# R0 shared frame: evidence lower bound and testing inequality (`A0r:test`)

Source: `Manuscript/jrssb_draft/appendix/A0r_frame.tex` (commit `1e56f9bab`), Lemma `A0r:test`;
frozen interface `Lean/tasks/P1B_THM12/SIGNATURES_R0R2.md` §2C.

* `gamma_lower`: `ν^{-1/2} e^{-1/2} ≤ Γ(ν) e^z z^{-ν}` (`g(u) = ν log u − u`, `g(z) ≤ g(ν)`, and the window
  `[ν, ν + √ν]` in `νΓ(ν) = ∫ t^ν e^{-t}`).
* `evidence_lower` (`A0r:test`(a)): `m_{b₊}(S₀; y_c) ≥ c_den D_{S₀}^{-1/2} ν^{-1/2} f₀(y_c)` for every noise.
* `Dn_le`: last sentence of `A0r:test`.
* `testing_model_set` (`A0r:test`(c)): `E[1_G Π(𝓔)] ≤ D_n Σ_{S∈𝓔} w(|S|)`.
* `prior_tail_window`: prior tail on `|S ∪ S₀| > q`.

No `SmcBvs.ThmS.*` import and no import of `Frame.Comp` / `Frame.Noise`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Set Matrix

namespace SmcBvs.Frame

variable {n p : ℕ}

/-! ## Definitions -/

/-- `b₊ = 3 b₀ (B + 1)`. -/
def bplusF (B : ℝ) : ℝ := 3 * b0 * (B + 1)

lemma bplusF_eq_LX (B : ℝ) : bplusF B = LX.bplus (3 * B / 2) := by
  unfold bplusF LX.bplus; ring

/-- `κ = (b₊/b₋)^{h₀}`. -/
def kappaF (B : ℝ) : ℝ := LX.kappa (3 * B / 2)

/-- `c_den = b₊^{h₀} e^{-b₊ - ρ̄/2 - 1/2} / Γ(h₀)`, `ρ̄ = B (1 + 1/g₀)`. -/
def cdenF (B g0 : ℝ) : ℝ :=
  bplusF B ^ (a0 + 1 / 2) * Real.exp (-bplusF B - B * (1 + 1 / g0) / 2 - 1 / 2) / Real.Gamma (a0 + 1 / 2)

private lemma bplusF_posT {B : ℝ} (hB : 0 ≤ B) : 0 < bplusF B := by
  have := b0_pos
  unfold bplusF; positivity

lemma cdenF_pos {B g0 : ℝ} (hB : 0 ≤ B) (hg0 : 0 < g0) : 0 < cdenF B g0 := by
  have h1 := bplusF_posT hB
  have h2 : (0 : ℝ) < a0 + 1 / 2 := by have := a0_pos; positivity
  have h3 := Real.Gamma_pos_of_pos h2
  unfold cdenF; positivity

/-- `D_n = κ² √n (n+1)^{s₀/2} / (c_den w(s₀))`. -/
def Dn (n p s0 : ℕ) (B g0 : ℝ) : ℝ :=
  kappaF B ^ 2 * Real.sqrt n * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) / (cdenF B g0 * wPrior p s0)

/-! ## The Gamma lower bound -/

/-- `log (1 + s) - s + s²/2` is monotone on `(-1, ∞)` (its derivative is `s²/(1+s)`). -/
private lemma frT_logAux_mono :
    MonotoneOn (fun s : ℝ => Real.log (1 + s) - s + s ^ 2 / 2) (Ioi (-1)) := by
  apply monotoneOn_of_deriv_nonneg (convex_Ioi (-1))
  · intro s hs
    have : (1 + s) ≠ 0 := by have : (-1 : ℝ) < s := hs; linarith
    exact (ContinuousAt.continuousWithinAt (by fun_prop (disch := assumption)))
  · intro s hs
    rw [interior_Ioi] at hs
    have : (1 + s) ≠ 0 := by have : (-1 : ℝ) < s := hs; linarith
    exact (DifferentiableAt.differentiableWithinAt (by fun_prop (disch := assumption)))
  · intro s hs
    rw [interior_Ioi] at hs
    have hs' : (-1 : ℝ) < s := hs
    have h1 : (1 + s) ≠ 0 := by linarith
    have hd : HasDerivAt (fun s : ℝ => Real.log (1 + s) - s + s ^ 2 / 2)
        (1 / (1 + s) - 1 + s) s := by
      have := (((hasDerivAt_id s).const_add 1).log h1).sub (hasDerivAt_id s)
        |>.add ((hasDerivAt_pow 2 s).div_const 2)
      refine HasDerivAt.congr_deriv this ?_
      simp
    rw [hd.deriv]
    have hpos : 0 < 1 + s := by linarith
    have : 1 / (1 + s) - 1 + s = s ^ 2 / (1 + s) := by field_simp <;> ring
    rw [this]
    positivity

/-- For `0 ≤ u`: `u - u²/2 ≤ log (1 + u)`. -/
private lemma frT_log_one_add_ge {u : ℝ} (hu : 0 ≤ u) :
    u - u ^ 2 / 2 ≤ Real.log (1 + u) := by
  have := frT_logAux_mono (mem_Ioi.mpr (by norm_num : (-1 : ℝ) < 0))
    (mem_Ioi.mpr (by linarith : (-1 : ℝ) < u)) hu
  simp only [add_zero, Real.log_one, sub_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true,
    zero_pow, zero_div] at this
  linarith

private lemma frT_gamma_integrable {z : ℝ} (hz : 0 < z) :
    IntegrableOn (fun x : ℝ => Real.exp (-x) * x ^ z) (Ioi 0) := by
  have := Real.GammaIntegral_convergent (s := z + 1) (by linarith)
  simpa only [add_sub_cancel_right] using this

/-- The window `[z, z + √z]` in `Γ(z+1) = ∫ t^z e^{-t}`: `e^{-1/2} √z z^z e^{-z} ≤ Γ(z+1)` for `z > 0`. -/
private lemma frT_gamma_lower {z : ℝ} (hz : 0 < z) :
    Real.exp (-(1 / 2)) * Real.sqrt z * z ^ z * Real.exp (-z) ≤ Real.Gamma (z + 1) := by
  have hz0 : 0 < z := hz
  rw [Real.Gamma_eq_integral (by linarith), add_sub_cancel_right]
  have hint := frT_gamma_integrable hz0
  have hsub : Icc z (z + Real.sqrt z) ⊆ Ioi 0 := fun x hx => lt_of_lt_of_le hz0 hx.1
  have hpt : ∀ x ∈ Icc z (z + Real.sqrt z),
      z ^ z * Real.exp (-z) * Real.exp (-(1 / 2)) ≤ Real.exp (-x) * x ^ z := by
    intro x hx
    have hx0 : 0 < x := hsub hx
    rw [Real.rpow_def_of_pos hx0, Real.rpow_def_of_pos hz0]
    simp only [← Real.exp_add]
    apply Real.exp_le_exp.mpr
    set u := (x - z) / z with hu
    have hu0 : 0 ≤ u := div_nonneg (by linarith [hx.1]) hz0.le
    have hzu : z * u = x - z := by rw [hu]; field_simp
    have hxe : z * (1 + u) = x := by rw [mul_add, mul_one, hzu]; ring
    have hlog : Real.log x = Real.log z + Real.log (1 + u) := by
      rw [← hxe, Real.log_mul hz0.ne' (ne_of_gt (by linarith))]
    have hxz2 : (x - z) ^ 2 ≤ z := by
      have h1 : x - z ≤ Real.sqrt z := by linarith [hx.2]
      have h2 : 0 ≤ x - z := by linarith [hx.1]
      calc (x - z) ^ 2 ≤ (Real.sqrt z) ^ 2 := pow_le_pow_left₀ h2 h1 2
        _ = z := Real.sq_sqrt hz0.le
    have hzu2 : z * u ^ 2 ≤ 1 := by
      have e : z * u ^ 2 * z = (x - z) ^ 2 := by rw [← hzu]; ring
      have : z * u ^ 2 * z ≤ 1 * z := by rw [e, one_mul]; exact hxz2
      exact le_of_mul_le_mul_right this hz0
    have hl := frT_log_one_add_ge hu0
    have hk := mul_le_mul_of_nonneg_left hl hz0.le
    rw [hlog]
    nlinarith [hk, hzu, hzu2]
  have hvol : volume.real (Icc z (z + Real.sqrt z)) = Real.sqrt z := by
    rw [Real.volume_real_Icc, add_sub_cancel_left, max_eq_left (Real.sqrt_nonneg z)]
  calc Real.exp (-(1 / 2)) * Real.sqrt z * z ^ z * Real.exp (-z)
      = volume.real (Icc z (z + Real.sqrt z)) • (z ^ z * Real.exp (-z) * Real.exp (-(1 / 2))) := by
        rw [hvol, smul_eq_mul]; ring
    _ ≤ ∫ x in Icc z (z + Real.sqrt z), Real.exp (-x) * x ^ z :=
        setIntegral_ge_of_const_le measurableSet_Icc measure_Icc_lt_top.ne hpt (hint.mono_set hsub)
    _ ≤ ∫ x in Ioi 0, Real.exp (-x) * x ^ z := by
        refine setIntegral_mono_set hint ?_ hsub.eventuallyLE
        refine (ae_restrict_iff' measurableSet_Ioi).mpr (Filter.Eventually.of_forall fun x hx => ?_)
        exact mul_nonneg (Real.exp_pos _).le (Real.rpow_nonneg (le_of_lt hx) _)

/-- `ν^{-1/2} e^{-1/2} ≤ Γ(ν) e^z z^{-ν}` for `ν > 0, z > 0`. -/
theorem gamma_lower {ν z : ℝ} (hν : 0 < ν) (hz : 0 < z) :
    ν ^ (-(1 : ℝ) / 2) * Real.exp (-1 / 2) ≤ Real.Gamma ν * Real.exp z * z ^ (-ν) := by
  -- `νΓ(ν) = Γ(ν+1) ≥ e^{-1/2} √ν ν^ν e^{-ν}`
  have hG := frT_gamma_lower hν
  rw [Real.Gamma_add_one hν.ne'] at hG
  have hs : 0 < Real.sqrt ν := Real.sqrt_pos.2 hν
  have hss : Real.sqrt ν * Real.sqrt ν = ν := Real.mul_self_sqrt hν.le
  have hA : 0 < ν ^ ν := Real.rpow_pos_of_pos hν ν
  have hΓ : 0 < Real.Gamma ν := Real.Gamma_pos_of_pos hν
  have hE : 0 < Real.exp ν := Real.exp_pos ν
  -- `g(z) ≤ g(ν)` for `g(u) = ν log u − u`, i.e. `e^ν ν^{-ν} ≤ e^z z^{-ν}`
  have hkey : Real.exp ν * ν ^ (-ν) ≤ Real.exp z * z ^ (-ν) := by
    rw [Real.rpow_def_of_pos hν, Real.rpow_def_of_pos hz, ← Real.exp_add, ← Real.exp_add]
    apply Real.exp_le_exp.mpr
    have h1 := Real.log_le_sub_one_of_pos (div_pos hz hν)
    rw [Real.log_div hz.ne' hν.ne'] at h1
    have h2 : ν * (Real.log z - Real.log ν) ≤ ν * (z / ν - 1) := mul_le_mul_of_nonneg_left h1 hν.le
    have h3 : ν * (z / ν - 1) = z - ν := by
      rw [mul_sub, mul_one, mul_div_assoc', mul_comm ν z, mul_div_assoc, div_self hν.ne', mul_one]
    rw [h3] at h2
    nlinarith [h2]
  have hkey' : Real.exp ν * (ν ^ ν)⁻¹ ≤ Real.exp z * z ^ (-ν) := by
    rw [← Real.rpow_neg hν.le]; exact hkey
  -- `e^{-1/2} ν^ν ≤ Γ(ν) e^ν √ν`
  have h1 : Real.exp (-(1 / 2 : ℝ)) * ν ^ ν ≤ Real.Gamma ν * Real.exp ν * Real.sqrt ν := by
    rw [Real.exp_neg ν] at hG
    have h2 := mul_le_mul_of_nonneg_right hG hE.le
    rw [mul_assoc _ (Real.exp ν)⁻¹, inv_mul_cancel₀ hE.ne', mul_one] at h2
    have h3 : Real.sqrt ν * (Real.exp (-(1 / 2 : ℝ)) * ν ^ ν) ≤
        Real.sqrt ν * (Real.Gamma ν * Real.exp ν * Real.sqrt ν) := by
      have e : Real.sqrt ν * (Real.Gamma ν * Real.exp ν * Real.sqrt ν) =
          ν * Real.Gamma ν * Real.exp ν := by
        rw [show Real.sqrt ν * (Real.Gamma ν * Real.exp ν * Real.sqrt ν) =
          (Real.sqrt ν * Real.sqrt ν) * Real.Gamma ν * Real.exp ν by ring, hss]
      rw [e]
      calc Real.sqrt ν * (Real.exp (-(1 / 2 : ℝ)) * ν ^ ν)
          = Real.exp (-(1 / 2 : ℝ)) * Real.sqrt ν * ν ^ ν := by ring
        _ ≤ ν * Real.Gamma ν * Real.exp ν := h2
    exact le_of_mul_le_mul_left h3 hs
  rw [show (-(1 : ℝ) / 2) = -(1 / 2) by norm_num, Real.rpow_neg hν.le, ← Real.sqrt_eq_rpow,
    inv_mul_eq_div, div_le_iff₀ hs]
  calc Real.exp (-(1 / 2 : ℝ)) = (Real.exp (-(1 / 2 : ℝ)) * ν ^ ν) * (ν ^ ν)⁻¹ := by
        rw [mul_assoc, mul_inv_cancel₀ hA.ne', mul_one]
    _ ≤ (Real.Gamma ν * Real.exp ν * Real.sqrt ν) * (ν ^ ν)⁻¹ :=
        mul_le_mul_of_nonneg_right h1 (inv_nonneg.mpr hA.le)
    _ = Real.Gamma ν * (Real.exp ν * (ν ^ ν)⁻¹) * Real.sqrt ν := by ring
    _ ≤ Real.Gamma ν * (Real.exp z * z ^ (-ν)) * Real.sqrt ν :=
        mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hkey' hΓ.le) hs.le
    _ = Real.Gamma ν * Real.exp z * z ^ (-ν) * Real.sqrt ν := by ring

/-! ## `A0r:test`(a): the evidence lower bound -/

/-- `λ_min(AᵀA) ‖w‖² ≤ ‖Aw‖²`. -/
private lemma frT_lambdaMin_gram_mul_le {ι κ : Type*} [Fintype ι] [Fintype κ] (A : Matrix ι κ ℝ)
    (w : κ → ℝ) : lambdaMin (Aᵀ * A) * (w ⬝ᵥ w) ≤ (A *ᵥ w) ⬝ᵥ (A *ᵥ w) := by
  classical
  by_cases hw : w = 0
  · subst hw; simp
  · have hpos : 0 < w ⬝ᵥ w := by
      rcases (dot_self_nonneg' w).lt_or_eq with h | h
      · exact h
      · exact absurd (dotProduct_self_eq_zero.1 h.symm) hw
    have hq : w ⬝ᵥ (Aᵀ * A) *ᵥ w = (A *ᵥ w) ⬝ᵥ (A *ᵥ w) := quad_G A w
    have hbdd : BddBelow (Set.range fun u : {u : κ → ℝ // u ≠ 0} =>
        (u.1 ⬝ᵥ (Aᵀ * A) *ᵥ u.1) / (u.1 ⬝ᵥ u.1)) := by
      refine ⟨0, ?_⟩
      rintro _ ⟨u, rfl⟩
      simp only
      rw [quad_G A u.1]
      exact div_nonneg (dot_self_nonneg' _) (dot_self_nonneg' _)
    have h := ciInf_le hbdd ⟨w, hw⟩
    unfold lambdaMin
    rw [← hq]
    exact (le_div_iff₀ hpos).1 h

/-- `A0r:comp`(d), first part: under (E) and (F) on `S₀`, `‖θ*‖² ≤ n B / g₀` (both sides vanish if `S₀ = ∅`). -/
private lemma frT_theta_sq_le (hn : 2 ≤ n) {X : Fin n → Fin p → ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {β : Fin p → ℝ} {B g0 : ℝ}
    (hB : 0 ≤ B) (hg0 : 0 < g0) (hmu : ∑ i, muVec (DX X) β i ^ 2 ≤ n * B)
    (hfl : (suppF β).Nonempty →
      g0 ≤ lambdaMin ((colSub (Xmat (DX X)) (suppF β))ᵀ * colSub (Xmat (DX X)) (suppF β))) :
    ∑ j, thetaVec (DX X) β j ^ 2 ≤ n * (B / g0) := by
  have hoff : ∀ j, j ∉ suppF β → thetaVec (DX X) β j = 0 := by
    intro j hj
    have : β j = 0 := by
      by_contra hb
      exact hj (by simp [suppF, hb])
    simp [thetaVec, this]
  have hsum : ∑ j, thetaVec (DX X) β j ^ 2 = ∑ j ∈ suppF β, thetaVec (DX X) β j ^ 2 := by
    symm
    apply Finset.sum_subset (Finset.subset_univ _)
    intro j _ hj
    simp [hoff j hj]
  have hR : 0 ≤ (n : ℝ) * (B / g0) := by positivity
  by_cases hne : (suppF β).Nonempty
  · have hmuw := LX.muVec_eq_theta hn (X := X) (β := β) hnc
    set w : suppF β → ℝ := fun j => thetaVec (DX X) β j with hw
    have hww : w ⬝ᵥ w = ∑ j ∈ suppF β, thetaVec (DX X) β j ^ 2 := by
      have : w ⬝ᵥ w = ∑ j : suppF β, thetaVec (DX X) β j ^ 2 := by
        simp [dotProduct, pow_two, hw]
      rw [this, Finset.sum_coe_sort (suppF β) (fun j => thetaVec (DX X) β j ^ 2)]
    have hA : Aof (DX X) (suppF β) = colSub (Xmat (DX X)) (suppF β) := by ext i j; rfl
    have hq := frT_lambdaMin_gram_mul_le (colSub (Xmat (DX X)) (suppF β)) w
    rw [hA] at hmuw
    rw [← hmuw] at hq
    have hmu2 : muVec (DX X) β ⬝ᵥ muVec (DX X) β = ∑ i, muVec (DX X) β i ^ 2 := by
      simp [dotProduct, pow_two]
    rw [hmu2] at hq
    have hlam := mul_le_mul_of_nonneg_right (hfl hne) (dot_self_nonneg' w)
    rw [hsum, ← hww, ← mul_div_assoc, le_div_iff₀ hg0]
    nlinarith [hlam, hq, hmu]
  · have h0 : suppF β = ∅ := Finset.not_nonempty_iff_eq_empty.mp hne
    rw [hsum, h0, Finset.sum_empty]
    exact hR

/-- Pure algebra of `A0r:test`(a): the constants cancel (`2^{h₀} 2^{(n−1)/2} 2^{−ν} = 1`). -/
private lemma frT_evid_alg {bh eE eh ez d' Gh Gν zν νh P R T Y : ℝ}
    (hbh : 0 < bh) (heE : 0 < eE) (hez : 0 < ez) (hd' : 0 < d') (hGh : 0 < Gh)
    (hP : 0 < P) (hR : 0 < R) (hT : 0 < T) (hzν : 0 < zν) (hGν : 0 < Gν)
    (hG : νh * eh ≤ Gν * ez * zν) (hY : (P * R)⁻¹ * zν ≤ Y) :
    bh * (eE * eh / ez) / Gh * d' * νh ≤ P * bh * Gν / (T * Gh) * d' * Y * (R * T * eE) := by
  have hpos1 : 0 ≤ bh * eE * d' / (Gh * ez) := by positivity
  calc bh * (eE * eh / ez) / Gh * d' * νh = bh * eE * d' / (Gh * ez) * (νh * eh) := by ring
    _ ≤ bh * eE * d' / (Gh * ez) * (Gν * ez * zν) := mul_le_mul_of_nonneg_left hG hpos1
    _ = bh * eE * d' * Gν * zν / Gh * (ez * ez⁻¹) := by ring
    _ = P * bh * Gν / (T * Gh) * d' * ((P * R)⁻¹ * zν) * (R * T * eE) := by
        rw [show P * bh * Gν / (T * Gh) * d' * ((P * R)⁻¹ * zν) * (R * T * eE) =
            bh * eE * d' * Gν * zν / Gh * ((P * P⁻¹) * (R * R⁻¹) * (T * T⁻¹)) by ring]
        simp only [mul_inv_cancel₀ hez.ne', mul_inv_cancel₀ hP.ne', mul_inv_cancel₀ hR.ne',
          mul_inv_cancel₀ hT.ne', mul_one]
    _ ≤ P * bh * Gν / (T * Gh) * d' * Y * (R * T * eE) := by
        have h1 : 0 ≤ P * bh * Gν / (T * Gh) * d' := by positivity
        have h2 : 0 ≤ R * T * eE := by positivity
        exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hY h1) h2

/-- Real-variable form of `A0r:test`(a): with `z = b + (E + ρ)/2`, `Q ≤ E + ρ` and `ν = h₀ + M/2`,
`b^{h₀} e^{-b-ρ/2-1/2}/Γ(h₀) · d^{-1/2} ν^{-1/2} ≤ m_b / f₀` in closed form. -/
private lemma frT_evid_core {b ρ E Q d ν h0 M : ℝ} (hb : 0 < b) (hρ : 0 ≤ ρ) (hE : 0 ≤ E)
    (hQ0 : 0 ≤ Q) (hQ : Q ≤ E + ρ) (hd : 0 < d) (hh0 : 0 < h0) (hM : 0 ≤ M)
    (hνeq : ν = h0 + M / 2) :
    b ^ h0 * Real.exp (-b - ρ / 2 - 1 / 2) / Real.Gamma h0 * d ^ (-(1 : ℝ) / 2) *
        ν ^ (-(1 : ℝ) / 2) ≤
      (2 * b) ^ h0 * Real.Gamma ν / (Real.pi ^ (M / 2) * Real.Gamma h0) * d ^ (-(1 : ℝ) / 2) *
          (2 * b + Q) ^ (-ν) / ((2 * Real.pi) ^ (-M / 2) * Real.exp (-E / 2)) := by
  have hν : 0 < ν := by rw [hνeq]; positivity
  obtain ⟨z, hz⟩ : ∃ z : ℝ, z = b + (E + ρ) / 2 := ⟨_, rfl⟩
  have hz0 : 0 < z := by rw [hz]; positivity
  have hG := gamma_lower hν hz0
  have e1 : (2 * b) ^ h0 = (2 : ℝ) ^ h0 * b ^ h0 := Real.mul_rpow (by norm_num) hb.le
  have hden : (2 * Real.pi) ^ (-M / 2) * Real.exp (-E / 2) =
      ((2 : ℝ) ^ (M / 2) * Real.pi ^ (M / 2) * Real.exp (E / 2))⁻¹ := by
    rw [Real.mul_rpow (by norm_num : (0 : ℝ) ≤ 2) Real.pi_pos.le, show -M / 2 = -(M / 2) by ring,
      Real.rpow_neg (by norm_num : (0 : ℝ) ≤ 2), Real.rpow_neg Real.pi_pos.le,
      show -E / 2 = -(E / 2) by ring, Real.exp_neg, mul_inv, mul_inv]
  have e4 : Real.exp (-b - ρ / 2 - 1 / 2) = Real.exp (E / 2) * Real.exp (-1 / 2) / Real.exp z := by
    rw [← Real.exp_add, ← Real.exp_sub, hz]
    congr 1
    ring
  have e5 : (2 * z) ^ (-ν) = ((2 : ℝ) ^ h0 * (2 : ℝ) ^ (M / 2))⁻¹ * z ^ (-ν) := by
    rw [Real.mul_rpow (by norm_num : (0 : ℝ) ≤ 2) hz0.le, Real.rpow_neg (by norm_num : (0 : ℝ) ≤ 2),
      hνeq, Real.rpow_add two_pos]
  have hstep : (2 * z) ^ (-ν) ≤ (2 * b + Q) ^ (-ν) :=
    Real.rpow_le_rpow_of_nonpos (by positivity) (by rw [hz]; linarith) (by linarith)
  have hY : ((2 : ℝ) ^ h0 * (2 : ℝ) ^ (M / 2))⁻¹ * z ^ (-ν) ≤ (2 * b + Q) ^ (-ν) := by
    rw [← e5]; exact hstep
  rw [hden, div_inv_eq_mul, e1, e4]
  exact frT_evid_alg (Real.rpow_pos_of_pos hb h0) (Real.exp_pos _) (Real.exp_pos z)
    (Real.rpow_pos_of_pos hd _) (Real.Gamma_pos_of_pos hh0) (Real.rpow_pos_of_pos two_pos h0)
    (Real.rpow_pos_of_pos two_pos _) (Real.rpow_pos_of_pos Real.pi_pos _)
    (Real.rpow_pos_of_pos hz0 _) (Real.Gamma_pos_of_pos hν) hG hY

/-- `A0r:test`(a): `m_{b₊}(S₀; y_c) ≥ c_den D_{S₀}^{-1/2} ν^{-1/2} f₀(y_c)` for EVERY `ε`. -/
theorem evidence_lower (hn : 3 ≤ n) {X : Fin n → Fin p → ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {β : Fin p → ℝ} {B g0 : ℝ}
    (hB : 0 ≤ B) (hg0 : 0 < g0) (hmu : ∑ i, muVec (DX X) β i ^ 2 ≤ n * B)
    (hfl : (suppF β).Nonempty → g0 ≤ lambdaMin ((colSub (Xmat (DX X)) (suppF β))ᵀ * colSub (Xmat (DX X)) (suppF β)))
    (ε : Fin n → ℝ) :
    cdenF B g0 * DS (noiseData X β ε) (suppF β) ^ (-(1 : ℝ) / 2) * (nuPost n) ^ (-(1 : ℝ) / 2) ≤
      LX.mcB (noiseData X β ε) (bplusF B) (suppF β) / LX.f0 n ε := by
  have hn2 : 2 ≤ n := by omega
  have hn1 : 1 ≤ n := by omega
  have hθ := frT_theta_sq_le hn2 hnc hB hg0 hmu hfl
  have hQ := LX.Qc_le_den hn2 X β hnc hmu hθ ε
  have hρ : B + B / g0 = B * (1 + 1 / g0) := by ring
  rw [hρ] at hQ
  have hE : 0 ≤ LX.eC ε ⬝ᵥ LX.eC ε := dot_self_nonneg' _
  have hQ0 : 0 ≤ LX.Qc (noiseData X β ε) (suppF β) := by
    have := QS_nonneg hn1 (noiseData X β ε) (suppF β); unfold LX.Qc; positivity
  have hh0 : (0 : ℝ) < a0 + 1 / 2 := by have := a0_pos; positivity
  have hνeq : nuPost n = (a0 + 1 / 2) + ((n : ℝ) - 1) / 2 := by unfold nuPost; ring
  have hM : (0 : ℝ) ≤ (n : ℝ) - 1 := by
    have : (1 : ℝ) ≤ n := by exact_mod_cast hn1
    linarith
  have key := frT_evid_core (bplusF_posT hB) (by positivity : (0 : ℝ) ≤ B * (1 + 1 / g0)) hE hQ0 hQ
    (DS_pos (noiseData X β ε) (suppF β)) hh0 hM hνeq
  unfold cdenF LX.mcB LX.cmarg LX.f0
  exact key

/-- Last sentence of `A0r:test`: `D_n ≤ 2 κ² √n (2p)^{s₀} (n+1)^{s₀/2} / c_den`. -/
theorem Dn_le (hp : 1 ≤ p) {s0 : ℕ} (hs0 : s0 ≤ 2 * p - 1) {B g0 : ℝ} (hB : 0 ≤ B) (hg0 : 0 < g0) :
    Dn n p s0 B g0 ≤
      2 * kappaF B ^ 2 * Real.sqrt n * (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) / cdenF B g0 := by
  have hw := wPrior_ge hp hs0
  have hc := cdenF_pos hB hg0
  have hp' : (0 : ℝ) < p := Nat.cast_pos.mpr (by omega)
  have hP : 0 < 2 * (2 * (p : ℝ)) ^ s0 := mul_pos two_pos (pow_pos (mul_pos two_pos hp') s0)
  have hw0 : 0 < wPrior p s0 := wPrior_pos p s0 hs0
  have hinv : 1 / wPrior p s0 ≤ 2 * (2 * (p : ℝ)) ^ s0 := by
    rw [div_le_iff₀ hw0]
    rw [div_le_iff₀ hP] at hw
    nlinarith [hw]
  have hK : 0 ≤ kappaF B ^ 2 * Real.sqrt n * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) / cdenF B g0 := by
    positivity
  calc Dn n p s0 B g0
      = kappaF B ^ 2 * Real.sqrt n * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) / cdenF B g0 *
          (1 / wPrior p s0) := by
        unfold Dn; ring
    _ ≤ kappaF B ^ 2 * Real.sqrt n * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) / cdenF B g0 *
          (2 * (2 * (p : ℝ)) ^ s0) := mul_le_mul_of_nonneg_left hinv hK
    _ = 2 * kappaF B ^ 2 * Real.sqrt n * (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2) /
          cdenF B g0 := by ring

/-! ## `A0r:test`(c): the testing inequality on model sets -/

private lemma frT_mcB_pos (hn : 1 ≤ n) (D : Data n p) {b : ℝ} (hb : 0 < b) (S : Finset (Fin p)) :
    0 < LX.mcB D b S := by
  have h2 := a0_pos
  have h3 := Real.Gamma_pos_of_pos (nuPost_pos n)
  have h4 := Real.Gamma_pos_of_pos (show 0 < a0 + 1 / 2 by positivity)
  have h5 := DS_pos D S
  have hQ : 0 ≤ LX.Qc D S := by
    have := QS_nonneg hn D S; unfold LX.Qc; positivity
  have h6 : 0 < 2 * b + LX.Qc D S := by linarith
  unfold LX.mcB LX.cmarg; positivity

/-- The arithmetic of the pointwise step of `A0r:test`(c). -/
private lemma frT_point_arith {P kap I pi0 m0 f cden a c w WKv : ℝ}
    (hTa : P ≤ kap ^ 2 * I / (pi0 * m0)) (hI : 0 ≤ I) (hf : 0 < f) (hm0 : 0 < m0)
    (hpi0 : pi0 = w / WKv) (hw : 0 < w) (hWK : 0 < WKv) (hcden : 0 < cden) (ha : 0 < a)
    (hc : 0 < c) (hlow : cden * a⁻¹ * c⁻¹ ≤ m0 / f) :
    P ≤ kap ^ 2 * c * a / (cden * w) * WKv * (I / f) := by
  have hpi0p : 0 < pi0 := by rw [hpi0]; exact div_pos hw hWK
  have hL : 0 < cden * a⁻¹ * c⁻¹ := by positivity
  have hfne := hf.ne'
  have hm0ne := hm0.ne'
  have hpine := hpi0p.ne'
  have hwne := hw.ne'
  have hWKne := hWK.ne'
  have hcdne := hcden.ne'
  have hane := ha.ne'
  have hcne := hc.ne'
  calc P ≤ kap ^ 2 * I / (pi0 * m0) := hTa
    _ = kap ^ 2 * (I / f) / (pi0 * (m0 / f)) := by field_simp <;> ring
    _ ≤ kap ^ 2 * (I / f) / (pi0 * (cden * a⁻¹ * c⁻¹)) :=
        div_le_div_of_nonneg_left (by positivity) (mul_pos hpi0p hL)
          (mul_le_mul_of_nonneg_left hlow hpi0p.le)
    _ = kap ^ 2 * c * a / (cden * w) * WKv * (I / f) := by
        rw [hpi0]; field_simp <;> ring

private lemma frT_mul_mul_div_cancel {x y w : ℝ} (hw : w ≠ 0) : x * w * (y / w) = x * y := by
  rw [div_eq_mul_inv, show x * w * (y * w⁻¹) = x * y * (w * w⁻¹) by ring, mul_inv_cancel₀ hw,
    mul_one]

open Classical in
/-- `A0r:test`(c): model-set testing inequality on `G ⊆ {y nonconst} ∩ {b_- ≤ b ≤ b_+}`. -/
theorem testing_model_set (hn : 3 ≤ n) (hp : 1 ≤ p) {X : Fin n → Fin p → ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {β : Fin p → ℝ}
    (hs0K : (suppF β).card ≤ capK n p) {B g0 : ℝ} (hB : 0 ≤ B) (hg0 : 0 < g0)
    (hmu : ∑ i, muVec (DX X) β i ^ 2 ≤ n * B)
    (hfl : (suppF β).Nonempty → g0 ≤ lambdaMin ((colSub (Xmat (DX X)) (suppF β))ᵀ * colSub (Xmat (DX X)) (suppF β)))
    (G : Set (Fin n → ℝ))
    (hG : ∀ ε ∈ G, ¬ IsConstVec (yraw (noiseData X β ε)) ∧ LX.Bev (noiseData X β ε) (3 * B / 2))
    (𝒜 : Finset (Fin p) → Prop) :
    ∫⁻ ε, ENNReal.ofReal (if ε ∈ G then postProb (noiseData X β ε) (fun S _ _ => 𝒜 S) else 0)
        ∂(stdGaussPi n) ≤
      ENNReal.ofReal (Dn n p (suppF β).card B g0 *
        ∑ S ∈ (Omega (DX X)).filter 𝒜, wPrior p S.card) := by
  have hn1 : 1 ≤ n := by omega
  have hn2 : 2 ≤ n := by omega
  have hb0 := b0_pos
  have hbm : 0 < LX.bminus := by unfold LX.bminus; positivity
  have hcden := cdenF_pos hB hg0
  have hs0p : (suppF β).card ≤ 2 * p - 1 := by have := capK_le n p; omega
  have hw0 : 0 < wPrior p (suppF β).card := wPrior_pos p _ hs0p
  have hWK := WK_pos n p
  have hDn : 0 ≤ Dn n p (suppF β).card B g0 := by
    unfold Dn; positivity
  have hC0 : 0 ≤ Dn n p (suppF β).card B g0 * WK n p := mul_nonneg hDn hWK.le
  -- the model prior with all `p` columns retained
  have hπ : ∀ (ε : Fin n → ℝ) (S : Finset (Fin p)),
      modelPrior (noiseData X β ε) S = wPrior p S.card / WK n p := by
    intro ε S
    unfold modelPrior
    rw [LX.pret_eq_of_nonconst (β := β) ε hnc, varpi_eq]
  have hf0 : ∀ ε : Fin n → ℝ, 0 < LX.f0 n ε := fun ε => by unfold LX.f0; positivity
  have hNm : ∀ ε : Fin n → ℝ, 0 ≤ LX.Nm (noiseData X β ε) ε 𝒜 := by
    intro ε
    unfold LX.Nm
    exact div_nonneg (Finset.sum_nonneg fun S _ =>
      mul_nonneg (modelPrior_nonneg _ S) (frT_mcB_pos hn1 _ hbm S).le) (hf0 ε).le
  -- deterministic factors: `D_{S₀}^{-1/2} ≥ (n+1)^{-s₀/2}` and `ν^{-1/2} ≥ n^{-1/2}`
  have hnpos : (0 : ℝ) < n := by exact_mod_cast (show 0 < n by omega)
  have hc : 0 < Real.sqrt (n : ℝ) := Real.sqrt_pos.2 hnpos
  have ha : 0 < ((n : ℝ) + 1) ^ (((suppF β).card : ℝ) / 2) := by positivity
  have hcν : (Real.sqrt n)⁻¹ ≤ nuPost n ^ (-(1 : ℝ) / 2) := by
    have hνn : nuPost n ≤ n := by
      have ha0 : a0 ≤ 1 := by unfold a0; norm_num
      have : (3 : ℝ) ≤ n := by exact_mod_cast hn
      unfold nuPost; linarith
    have hsq : (n : ℝ) ^ (-(1 : ℝ) / 2) = (Real.sqrt n)⁻¹ := by
      rw [show (-(1 : ℝ) / 2) = -(1 / 2) by norm_num, Real.rpow_neg (Nat.cast_nonneg n),
        Real.sqrt_eq_rpow] <;> norm_num
    rw [← hsq]
    exact Real.rpow_le_rpow_of_nonpos (nuPost_pos n) hνn (by norm_num)
  have hn1' : (0 : ℝ) ≤ (n : ℝ) + 1 := by positivity
  have hpow : (((n : ℝ) + 1) ^ (suppF β).card) ^ (-(1 : ℝ) / 2) =
      (((n : ℝ) + 1) ^ (((suppF β).card : ℝ) / 2))⁻¹ := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hn1', ← Real.rpow_neg hn1']
    congr 1
    ring
  have hDSr : ∀ ε : Fin n → ℝ, (((n : ℝ) + 1) ^ (((suppF β).card : ℝ) / 2))⁻¹ ≤
      DS (noiseData X β ε) (suppF β) ^ (-(1 : ℝ) / 2) := by
    intro ε
    have h := Dfac_le_pow_card n (Aof (noiseData X β ε) (suppF β))
    rw [Fintype.card_coe] at h
    rw [← hpow]
    exact Real.rpow_le_rpow_of_nonpos (DS_pos (noiseData X β ε) (suppF β)) h (by norm_num)
  -- pointwise: `1_G Π(𝓔) ≤ D_n W_K N_𝓔`
  have hpt : ∀ ε : Fin n → ℝ,
      ENNReal.ofReal (if ε ∈ G then postProb (noiseData X β ε) (fun S _ _ => 𝒜 S) else 0) ≤
        ENNReal.ofReal (Dn n p (suppF β).card B g0 * WK n p) *
          ENNReal.ofReal (LX.Nm (noiseData X β ε) ε 𝒜) := by
    intro ε
    rw [← ENNReal.ofReal_mul hC0]
    apply ENNReal.ofReal_le_ofReal
    split_ifs with hε
    · obtain ⟨hy, hBev⟩ := hG ε hε
      have hsy : 0 < sy (noiseData X β ε) := LX.ssd_pos_of_nonconst hn2 hy
      have hS0 : suppF β ∈ Omega (noiseData X β ε) := by
        unfold Omega
        rw [Finset.mem_filter, Finset.mem_powerset, LX.retained_eq_univ_of_nonconst (β := β) ε hnc,
          LX.pret_eq_of_nonconst (β := β) ε hnc]
        exact ⟨Finset.subset_univ _, hs0K⟩
      have hTa := LX.thmTa hn (noiseData X β ε) hsy hBev hS0 𝒜
      have hev := evidence_lower hn hnc hB hg0 hmu hfl ε
      rw [bplusF_eq_LX] at hev
      have hlow : cdenF B g0 * (((n : ℝ) + 1) ^ (((suppF β).card : ℝ) / 2))⁻¹ * (Real.sqrt n)⁻¹ ≤
          LX.mcB (noiseData X β ε) (LX.bplus (3 * B / 2)) (suppF β) / LX.f0 n ε :=
        le_trans (mul_le_mul (mul_le_mul_of_nonneg_left (hDSr ε) hcden.le) hcν
          (inv_nonneg.mpr hc.le)
          (mul_nonneg hcden.le (Real.rpow_pos_of_pos (DS_pos (noiseData X β ε) (suppF β)) _).le)) hev
      have hI : 0 ≤ ∑ S ∈ (Omega (noiseData X β ε)).filter 𝒜,
          modelPrior (noiseData X β ε) S * LX.mcB (noiseData X β ε) LX.bminus S :=
        Finset.sum_nonneg fun S _ => mul_nonneg (modelPrior_nonneg _ S) (frT_mcB_pos hn1 _ hbm S).le
      have hm0 := frT_mcB_pos hn1 (noiseData X β ε)
        (LX.bplus_pos (by positivity : (0 : ℝ) ≤ 3 * B / 2)) (suppF β)
      have key := frT_point_arith hTa hI (hf0 ε) hm0 (hπ ε (suppF β)) hw0 hWK hcden ha hc hlow
      exact key
    · exact mul_nonneg hC0 (hNm ε)
  -- integrate: `E[N_𝓔] = ϖ(𝓔)` ([P1] `lem:num`)
  have hΩ : Omega (noiseData X β 0) = Omega (DX X) := rfl
  have hsum : ∑ S ∈ (Omega (noiseData X β 0)).filter 𝒜, modelPrior (noiseData X β 0) S =
      (∑ S ∈ (Omega (DX X)).filter 𝒜, wPrior p S.card) / WK n p := by
    rw [hΩ, Finset.sum_div]
    exact Finset.sum_congr rfl fun S _ => hπ 0 S
  calc ∫⁻ ε, ENNReal.ofReal (if ε ∈ G then postProb (noiseData X β ε) (fun S _ _ => 𝒜 S) else 0)
        ∂(stdGaussPi n)
      ≤ ∫⁻ ε, ENNReal.ofReal (Dn n p (suppF β).card B g0 * WK n p) *
          ENNReal.ofReal (LX.Nm (noiseData X β ε) ε 𝒜) ∂(stdGaussPi n) := lintegral_mono hpt
    _ = ENNReal.ofReal (Dn n p (suppF β).card B g0 * WK n p) *
          ∫⁻ ε, ENNReal.ofReal (LX.Nm (noiseData X β ε) ε 𝒜) ∂(stdGaussPi n) :=
        lintegral_const_mul _ (LX.Nm_measurable hn X β 𝒜)
    _ = ENNReal.ofReal (Dn n p (suppF β).card B g0 * WK n p) *
          ENNReal.ofReal (∑ S ∈ (Omega (noiseData X β 0)).filter 𝒜, modelPrior (noiseData X β 0) S) := by
        rw [LX.lemNum hn X β 𝒜]
    _ = ENNReal.ofReal (Dn n p (suppF β).card B g0 *
          ∑ S ∈ (Omega (DX X)).filter 𝒜, wPrior p S.card) := by
        rw [← ENNReal.ofReal_mul hC0, hsum, frT_mul_mul_div_cancel hWK.ne']

/-! ## Prior tail on `|S ∪ S₀| > q` -/

/-- Lemma 5 of `W_C2A.md` §6: prior tail on `|S ∪ S₀| > q` (`≤ 2^{s₀ - q}`). -/
theorem prior_tail_window (hp : 1 ≤ p) {X : Fin n → Fin p → ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) (S0 : Finset (Fin p)) {q : ℕ} (hq : S0.card ≤ q) :
    ∑ S ∈ (Omega (DX X)).filter (fun S => q < (S ∪ S0).card), wPrior p S.card ≤
      (2 : ℝ)⁻¹ ^ (q - S0.card) := by
  have hsub : (Omega (DX X)).filter (fun S => q < (S ∪ S0).card) ⊆
      (Omega (DX X)).filter (fun S => q - S0.card < S.card) := by
    intro S hS
    rw [Finset.mem_filter] at hS ⊢
    refine ⟨hS.1, ?_⟩
    have := Finset.card_union_le S S0
    have := hS.2
    omega
  calc ∑ S ∈ (Omega (DX X)).filter (fun S => q < (S ∪ S0).card), wPrior p S.card
      ≤ ∑ S ∈ (Omega (DX X)).filter (fun S => q - S0.card < S.card), wPrior p S.card :=
        Finset.sum_le_sum_of_subset_of_nonneg hsub (fun S _ _ => wPrior_nonneg p S.card)
    _ = ∑ k ∈ (Finset.range (capK n p + 1)).filter (fun k => q - S0.card < k), qPrior p k :=
        LX.sum_Omega_filter_card (β := (0 : Fin p → ℝ)) (0 : Fin n → ℝ) hnc (q - S0.card) (wPrior p)
    _ ≤ ∑ k ∈ (Finset.range (p + 1)).filter (fun k => q - S0.card < k), qPrior p k := by
        apply Finset.sum_le_sum_of_subset_of_nonneg
        · intro k hk
          simp only [Finset.mem_filter, Finset.mem_range] at hk ⊢
          have := capK_le n p
          omega
        · intro k _ _
          exact qPrior_nonneg p k
    _ ≤ (2 : ℝ)⁻¹ ^ (q - S0.card) := lem_prior_c_tail hp (q - S0.card)

end SmcBvs.Frame
