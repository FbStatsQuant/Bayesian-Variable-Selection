import SmcBvs.Frame.Test
import SmcBvs.Frame.Qlaw
import SmcBvs.Dist.LemmaX.ContrastMarg
import SmcBvs.Dist.LemmaX.NumAux
import SmcBvs.Dist.LemmaX.ModelMass

/-!
# R1 shared frame: the draw-set testing inequality (`A0r:test`(b))

Source: `Manuscript/jrssb_draft/appendix/A0r_frame.tex` (commit `28311bf8`), Lemma `A0r:test`(b);
frozen interface `Lean/tasks/P1B_THM12/SIGNATURES_R1.md` §R1-A1.

For a data-independent draw set `𝒰` and `𝒢 ⊆ {b₋ ≤ b ≤ b₊}` (`b = b₀ s_y²`),
`E[1_𝒢(y_c) Π(𝒰)] ≤ D_n Σ_{S∈Ω} w(|S|) ∫ 1_𝒰(S,θ,v) Q_{S,θ,v}(𝒢) K_{b₋,S}(dθ, dv)`.

Proof.
* Rescaling `(v, θ) ↦ (s_y² v, s_y θ)` (Lebesgue scaling on `(0,∞)` and on `ℝ^S`) turns the slice
  `modelMass D S 𝒰` into `IG(h₀, b) ⊗ N(0, nv(G+I)⁻¹) ⊗ N_{n−1}(y_c; X_{c,S}θ, vI)` up to a factor
  `c₂ / s_y^{n−1}` free of `S, θ, v` (`frD_rescale`); for `S₀` and the full event this is `m^c_b(S₀)`.
* `b₋ ≤ b ≤ b₊`: `IG(h₀, b) ≤ κ IG(h₀, b₋)` in the numerator, `m^c_b(S₀) ≥ κ⁻¹ m^c_{b₊}(S₀)` and
  `evidence_lower` in the denominator (`frD_point`).
* `e = Uᵀε ∼ N(0, I_{n−1})`: `f₀` cancels the Gaussian density, translation to `y_c`, Tonelli, and
  `∫_{y_c} 1_𝒢 N(y_c; X_{c,S}θ, vI) = Q_{S,θ,v}(𝒢)` (`frD_eps_int`, `frD_ylaw`, `frD_gauss_law`).

No `SmcBvs.ThmS.*` import and no import of `Frame.Comp` / `Frame.Noise`.
-/

set_option linter.unusedSectionVars false

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Matrix

namespace SmcBvs.Frame

variable {n p : ℕ}

/-! ## Lebesgue scaling -/

/-- Lebesgue scaling: `∫ f = r^d ∫ f(r •)` for `r > 0`. -/
private lemma frD_lintegral_smul {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [MeasurableSpace E] [BorelSpace E] [FiniteDimensional ℝ E] (μ : Measure E)
    [μ.IsAddHaarMeasure] (f : E → ℝ≥0∞) {r : ℝ} (hr : 0 < r) :
    ∫⁻ x, f x ∂μ = ENNReal.ofReal (r ^ Module.finrank ℝ E) * ∫⁻ x, f (r • x) ∂μ := by
  have hd : 0 < r ^ Module.finrank ℝ E := pow_pos hr _
  have h1 : ∫⁻ x, f (r • x) ∂μ = ∫⁻ y, f y ∂(Measure.map (fun x => r • x) μ) :=
    (lintegral_map_equiv f
      (Homeomorph.smul (isUnit_iff_ne_zero.2 hr.ne').unit).toMeasurableEquiv).symm
  rw [h1, Measure.map_addHaar_smul μ hr.ne', lintegral_smul_measure, smul_eq_mul, ← mul_assoc,
    ← ENNReal.ofReal_mul hd.le, abs_of_pos (inv_pos.2 hd), mul_inv_cancel₀ hd.ne',
    ENNReal.ofReal_one, one_mul]

/-- Scaling on `(0, ∞)`: `∫_{v>0} g(v) dv = r ∫_{v>0} g(r v) dv` for `r > 0`. -/
private lemma frD_setLIntegral_Ioi_mul (g : ℝ → ℝ≥0∞) {r : ℝ} (hr : 0 < r) :
    ∫⁻ v in Set.Ioi (0 : ℝ), g v = ENNReal.ofReal r * ∫⁻ v in Set.Ioi (0 : ℝ), g (r * v) := by
  have hI : MeasurableSet (Set.Ioi (0 : ℝ)) := measurableSet_Ioi
  rw [← lintegral_indicator hI, ← lintegral_indicator hI,
    frD_lintegral_smul (volume : Measure ℝ) _ hr, Module.finrank_self, pow_one]
  congr 1
  refine lintegral_congr fun v => ?_
  rw [smul_eq_mul]
  by_cases hv : 0 < v
  · have hrv : 0 < r * v := mul_pos hr hv
    rw [Set.indicator_of_mem (Set.mem_Ioi.mpr hrv), Set.indicator_of_mem (Set.mem_Ioi.mpr hv)]
  · have hrv : ¬ 0 < r * v := by
      intro h
      apply hv
      by_contra h'
      push Not at h'
      nlinarith
    rw [Set.indicator_of_notMem (fun h => hrv (Set.mem_Ioi.mp h)),
      Set.indicator_of_notMem (fun h => hv (Set.mem_Ioi.mp h))]

/-- Scaling on `ℝ^S`. -/
private lemma frD_lintegral_pi_smul {S : Finset (Fin p)} (f : (S → ℝ) → ℝ≥0∞) {r : ℝ}
    (hr : 0 < r) :
    ∫⁻ x, f x = ENNReal.ofReal (r ^ S.card) * ∫⁻ θ, f (r • θ) := by
  rw [frD_lintegral_smul volume f hr, Module.finrank_fintype_fun_eq_card, Fintype.card_coe]

/-! ## Pointwise rescaling identities -/

/-- `(s²)^{-k/2} s^k = 1`. -/
private lemma frD_sq_rpow {s : ℝ} (hs : 0 < s) (k : ℕ) : (s ^ 2) ^ (-(k : ℝ) / 2) * s ^ k = 1 := by
  rw [← Real.rpow_natCast s 2, ← Real.rpow_mul hs.le, ← Real.rpow_natCast s k, ← Real.rpow_add hs]
  have h : ((2 : ℕ) : ℝ) * (-(k : ℝ) / 2) + (k : ℝ) = 0 := by push_cast; ring
  rw [h, Real.rpow_zero]

/-- `√v^k v^{-k/2} = 1`. -/
private lemma frD_sqrt_pow {v : ℝ} (hv : 0 < v) (k : ℕ) :
    Real.sqrt v ^ k * v ^ (-(k : ℝ) / 2) = 1 := by
  rw [Real.sqrt_eq_rpow, ← Real.rpow_natCast, ← Real.rpow_mul hv.le, ← Real.rpow_add hv]
  have h : 1 / (2 : ℝ) * (k : ℝ) + -(k : ℝ) / 2 = 0 := by ring
  rw [h, Real.rpow_zero]

/-- `IG(h₀, b₀x)(xv) · x = b₀^{1/2} Γ(a₀)/Γ(h₀) v^{-1/2} IG(a₀, b₀)(v)`. -/
private lemma frD_ig_scale {x v : ℝ} (hx : 0 < x) (hv : 0 < v) :
    igDens (a0 + 1 / 2) (b0 * x) (x * v) * x =
      b0 ^ (1 / 2 : ℝ) * (Real.Gamma a0 / Real.Gamma (a0 + 1 / 2)) * v ^ (-(1 : ℝ) / 2) *
        igDens a0 b0 v := by
  have hb0 := b0_pos
  have hxv : 0 < x * v := mul_pos hx hv
  have hΓ : Real.Gamma a0 ≠ 0 := (Real.Gamma_pos_of_pos a0_pos).ne'
  simp only [igDens, hxv, hv, ↓reduceIte]
  have e1 : (b0 * x) ^ (a0 + 1 / 2) = b0 ^ a0 * b0 ^ (1 / 2 : ℝ) * x ^ (a0 + 1 / 2) := by
    rw [Real.mul_rpow hb0.le hx.le, Real.rpow_add hb0]
  have e2 : (x * v) ^ (-(a0 + 1 / 2) - 1) =
      x ^ (-(a0 + 1 / 2) - 1) * (v ^ (-a0 - 1) * v ^ (-(1 : ℝ) / 2)) := by
    rw [Real.mul_rpow hx.le hv.le, ← Real.rpow_add hv,
      show -a0 - 1 + -(1 : ℝ) / 2 = -(a0 + 1 / 2) - 1 by ring]
  have e3 : -(b0 * x) / (x * v) = -b0 / v := by
    rw [neg_div, neg_div, mul_comm b0 x, mul_div_mul_left b0 v hx.ne']
  have e4 : x ^ (a0 + 1 / 2) * x ^ (-(a0 + 1 / 2) - 1) * x = 1 := by
    rw [← Real.rpow_add hx, show a0 + 1 / 2 + (-(a0 + 1 / 2) - 1) = -1 by ring, Real.rpow_neg_one,
      inv_mul_cancel₀ hx.ne']
  rw [e1, e2, e3]
  calc _ = (x ^ (a0 + 1 / 2) * x ^ (-(a0 + 1 / 2) - 1) * x) *
        (b0 ^ a0 * b0 ^ (1 / 2 : ℝ) / Real.Gamma (a0 + 1 / 2) * v ^ (-a0 - 1) *
          v ^ (-(1 : ℝ) / 2) * Real.exp (-b0 / v)) := by ring
    _ = (Real.Gamma a0 * (Real.Gamma a0)⁻¹) *
        (b0 ^ a0 * b0 ^ (1 / 2 : ℝ) / Real.Gamma (a0 + 1 / 2) * v ^ (-a0 - 1) *
          v ^ (-(1 : ℝ) / 2) * Real.exp (-b0 / v)) := by rw [e4, mul_inv_cancel₀ hΓ]
    _ = _ := by ring

/-- `slabG(s²v, sθ) s^k = slabG(v, θ)`. -/
private lemma frD_slab_scale {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ]
    (hn : 1 ≤ n) (A : Matrix ι κ ℝ) {s v : ℝ} (hs : 0 < s) (hv : 0 < v) (θ : κ → ℝ) :
    slabG n A (s ^ 2 * v) (s • θ) * s ^ (Fintype.card κ) = slabG n A v θ := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hs2 : 0 < s ^ 2 := pow_pos hs 2
  unfold slabG
  have e1 : (s • θ) ⬝ᵥ (Aᵀ * A + 1) *ᵥ (s • θ) = s ^ 2 * (θ ⬝ᵥ (Aᵀ * A + 1) *ᵥ θ) := by
    rw [Matrix.mulVec_smul, dotProduct_smul, smul_dotProduct, smul_eq_mul, smul_eq_mul]
    ring
  have e2 : -(s ^ 2 * (θ ⬝ᵥ (Aᵀ * A + 1) *ᵥ θ)) / (2 * (n : ℝ) * (s ^ 2 * v)) =
      -(θ ⬝ᵥ (Aᵀ * A + 1) *ᵥ θ) / (2 * (n : ℝ) * v) := by
    rw [show 2 * (n : ℝ) * (s ^ 2 * v) = s ^ 2 * (2 * (n : ℝ) * v) by ring, neg_div, neg_div,
      mul_div_mul_left _ _ hs2.ne']
  have e3 : ((n : ℝ) * (s ^ 2 * v)) ^ (-(Fintype.card κ : ℝ) / 2) * s ^ (Fintype.card κ) =
      ((n : ℝ) * v) ^ (-(Fintype.card κ : ℝ) / 2) := by
    rw [show (n : ℝ) * (s ^ 2 * v) = s ^ 2 * ((n : ℝ) * v) by ring,
      Real.mul_rpow hs2.le (mul_pos hn' hv).le]
    calc (s ^ 2) ^ (-(Fintype.card κ : ℝ) / 2) * ((n : ℝ) * v) ^ (-(Fintype.card κ : ℝ) / 2) *
          s ^ (Fintype.card κ)
        = ((s ^ 2) ^ (-(Fintype.card κ : ℝ) / 2) * s ^ (Fintype.card κ)) *
            ((n : ℝ) * v) ^ (-(Fintype.card κ : ℝ) / 2) := by ring
      _ = _ := by rw [frD_sq_rpow hs, one_mul]
  rw [e1, e2]
  calc _ = (2 * Real.pi) ^ (-(Fintype.card κ : ℝ) / 2) * Real.sqrt (Aᵀ * A + 1).det *
        (((n : ℝ) * (s ^ 2 * v)) ^ (-(Fintype.card κ : ℝ) / 2) * s ^ (Fintype.card κ)) *
        Real.exp (-(θ ⬝ᵥ (Aᵀ * A + 1) *ᵥ θ) / (2 * (n : ℝ) * v)) := by ring
    _ = _ := by rw [e3]

/-- `‖Vw‖² = ‖w‖²` for `VᵀV = 1`. -/
private lemma frD_dot_isom {N M : ℕ} {V : Matrix (Fin N) (Fin M) ℝ} (hV1 : Vᵀ * V = 1)
    (w : Fin M → ℝ) : (V *ᵥ w) ⬝ᵥ (V *ᵥ w) = w ⬝ᵥ w := by
  rw [← dot_mulVec_transpose, Matrix.mulVec_mulVec, hV1, Matrix.one_mulVec]

/-- Contrast form and rescaling of the likelihood:
`N_M(y; X_cθ_r, v_r I) s^M = (2πv)^{1/2} N_N(Y; Aθ, vI)` for `Vy = sY`, `(v_r, θ_r) = (s²v, sθ)`. -/
private lemma frD_lik_scale {N M : ℕ} {κ : Type*} [Fintype κ] [DecidableEq κ]
    {V : Matrix (Fin N) (Fin M) ℝ} (hV1 : Vᵀ * V = 1) (hNM : (M : ℝ) + 1 = N)
    {A : Matrix (Fin N) κ ℝ} (hVA : V * Vᵀ * A = A) {s v : ℝ} (hs : 0 < s) (hv : 0 < v)
    (Y : Fin N → ℝ) (y : Fin M → ℝ) (hy : V *ᵥ y = s • Y) (θ : κ → ℝ) :
    likG (Vᵀ * A) y (s ^ 2 * v) (s • θ) * s ^ M =
      (2 * Real.pi * v) ^ ((1 : ℝ) / 2) * likG A Y v θ := by
  have hs2 : 0 < s ^ 2 := pow_pos hs 2
  have hpv : 0 < 2 * Real.pi * v := by positivity
  have hres : V *ᵥ (y - (Vᵀ * A) *ᵥ (s • θ)) = s • (Y - A *ᵥ θ) := by
    rw [Matrix.mulVec_sub, hy, Matrix.mulVec_mulVec, ← Matrix.mul_assoc, hVA, Matrix.mulVec_smul,
      smul_sub]
  have hnorm : (y - (Vᵀ * A) *ᵥ (s • θ)) ⬝ᵥ (y - (Vᵀ * A) *ᵥ (s • θ)) =
      s ^ 2 * ((Y - A *ᵥ θ) ⬝ᵥ (Y - A *ᵥ θ)) := by
    rw [← frD_dot_isom hV1 (y - (Vᵀ * A) *ᵥ (s • θ)), hres, smul_dotProduct, dotProduct_smul,
      smul_eq_mul, smul_eq_mul]
    ring
  unfold likG
  simp only [Fintype.card_fin]
  rw [hnorm]
  have e1 : -(s ^ 2 * ((Y - A *ᵥ θ) ⬝ᵥ (Y - A *ᵥ θ))) / (2 * (s ^ 2 * v)) =
      -((Y - A *ᵥ θ) ⬝ᵥ (Y - A *ᵥ θ)) / (2 * v) := by
    rw [show 2 * (s ^ 2 * v) = s ^ 2 * (2 * v) by ring, neg_div, neg_div,
      mul_div_mul_left _ _ hs2.ne']
  have e2 : (2 * Real.pi * (s ^ 2 * v)) ^ (-(M : ℝ) / 2) * s ^ M =
      (2 * Real.pi * v) ^ (-(M : ℝ) / 2) := by
    rw [show 2 * Real.pi * (s ^ 2 * v) = s ^ 2 * (2 * Real.pi * v) by ring,
      Real.mul_rpow hs2.le hpv.le]
    calc (s ^ 2) ^ (-(M : ℝ) / 2) * (2 * Real.pi * v) ^ (-(M : ℝ) / 2) * s ^ M
        = ((s ^ 2) ^ (-(M : ℝ) / 2) * s ^ M) * (2 * Real.pi * v) ^ (-(M : ℝ) / 2) := by ring
      _ = _ := by rw [frD_sq_rpow hs, one_mul]
  have e3 : (2 * Real.pi * v) ^ ((1 : ℝ) / 2) * (2 * Real.pi * v) ^ (-(N : ℝ) / 2) =
      (2 * Real.pi * v) ^ (-(M : ℝ) / 2) := by
    rw [← Real.rpow_add hpv, ← hNM]
    congr 1
    ring
  rw [e1]
  calc _ = ((2 * Real.pi * (s ^ 2 * v)) ^ (-(M : ℝ) / 2) * s ^ M) *
        Real.exp (-((Y - A *ᵥ θ) ⬝ᵥ (Y - A *ᵥ θ)) / (2 * v)) := by ring
    _ = _ := by rw [e2, ← e3]; ring

/-- `slabG` only sees the Gram matrix: `slabG(X_c) = slabG(X)` when `UUᵀX = X`. -/
private lemma frD_slabG_contrast {κ : Type*} [Fintype κ] [DecidableEq κ]
    {V : Matrix (Fin n) (Fin (n - 1)) ℝ} {A : Matrix (Fin n) κ ℝ} (hVA : V * Vᵀ * A = A)
    (v : ℝ) (θ : κ → ℝ) : slabG n (Vᵀ * A) v θ = slabG n A v θ := by
  unfold slabG
  rw [LX.gram_contrast hVA]

/-! ## The rescaled slices -/

/-- The rescaled integrand `IG(h₀, b)(v) · N(θ; 0, nv(G+I)⁻¹) · N(y; X_cθ, vI)`. -/
private def frD_F (n : ℕ) {κ : Type*} [Fintype κ] [DecidableEq κ] (Ac : Matrix (Fin (n - 1)) κ ℝ)
    (b : ℝ) (y : Fin (n - 1) → ℝ) (v : ℝ) (θ : κ → ℝ) : ℝ :=
  igDens (a0 + 1 / 2) b v * (slabG n Ac v θ * likG Ac y v θ)

open Classical in
/-- `∫∫ 1_P(θ, v) IG(h₀, b) N(0, nv(G+I)⁻¹) N(y; X_cθ, vI) dθ dv`. -/
private def frD_J (n : ℕ) {κ : Type*} [Fintype κ] [DecidableEq κ] (Ac : Matrix (Fin (n - 1)) κ ℝ)
    (b : ℝ) (P : (κ → ℝ) → ℝ → Prop) (y : Fin (n - 1) → ℝ) : ℝ≥0∞ :=
  ∫⁻ v in Set.Ioi (0 : ℝ), ∫⁻ θ : κ → ℝ,
    if P θ v then ENNReal.ofReal (frD_F n Ac b y v θ) else 0

/-- The constant `c₂ = b₀^{1/2} Γ(a₀)/Γ(h₀) (2π)^{1/2}` of the rescaling (free of `S, θ, v, s_y`). -/
private def frD_c2 : ℝ :=
  b0 ^ (1 / 2 : ℝ) * (Real.Gamma a0 / Real.Gamma (a0 + 1 / 2)) * (2 * Real.pi) ^ (1 / 2 : ℝ)

private lemma frD_c2_pos : 0 < frD_c2 := by
  have h1 := b0_pos
  have h2 := Real.Gamma_pos_of_pos a0_pos
  have h3 := Real.Gamma_pos_of_pos (show (0 : ℝ) < a0 + 1 / 2 by have := a0_pos; positivity)
  unfold frD_c2
  positivity

open Classical in
/-- **Rescaling** `(v, θ) ↦ (s_y² v, s_y θ)`: `c₂ · modelMass D S 𝒰 = π(S) s_y^{n−1} J_S(b₀ s_y², y_c)`. -/
private lemma frD_rescale (hn : 3 ≤ n) (D : Data n p) (hs : 0 < sy D) (S : Finset (Fin p))
    {A : Matrix (Fin n) S ℝ} (hAD : Aof D S = A) {V : Matrix (Fin n) (Fin (n - 1)) ℝ}
    (hV1 : Vᵀ * V = 1) (hVA : V * Vᵀ * A = A) {yc : Fin (n - 1) → ℝ}
    (hyc : V *ᵥ yc = LX.ycen D) (U : DrawEvent p) :
    ENNReal.ofReal frD_c2 * LX.modelMass D S (fun S θ v => U S (sy D • θ) (sy D ^ 2 * v)) =
      ENNReal.ofReal (modelPrior D S * sy D ^ (n - 1)) *
        frD_J n (Vᵀ * A) (b0 * sy D ^ 2) (U S) yc := by
  have hn1 : 1 ≤ n := by omega
  have hc2 := frD_c2_pos
  have hs2 : 0 < sy D ^ 2 := pow_pos hs 2
  have hπ := modelPrior_nonneg D S
  have hP : 0 ≤ modelPrior D S * sy D ^ (n - 1) := mul_nonneg hπ (pow_pos hs _).le
  have hm : ((n - 1 : ℕ) : ℝ) + 1 = n := by rw [Nat.cast_sub hn1, Nat.cast_one]; ring
  -- `V y_c = s_y · ystd`
  have hYs : V *ᵥ yc = sy D • ystd D := by
    rw [hyc]
    have h0 : ¬ sy D = 0 := hs.ne'
    funext i
    simp only [LX.ycen, ystd, Pi.smul_apply, smul_eq_mul, ybar]
    field_simp
  -- the pointwise identity
  have hpt : ∀ v : ℝ, 0 < v → ∀ θ : S → ℝ,
      sy D ^ (n - 1) * (sy D ^ 2 * (sy D ^ S.card *
        frD_F n (Vᵀ * A) (b0 * sy D ^ 2) yc (sy D ^ 2 * v) (sy D • θ))) =
      frD_c2 * uInt D S θ v := by
    intro v hv θ
    have hI := frD_ig_scale hs2 hv
    have hII := frD_slab_scale hn1 (Vᵀ * A) hs hv θ
    have hIII := frD_lik_scale hV1 hm hVA hs hv (ystd D) yc hYs θ
    rw [Fintype.card_coe] at hII
    have hslab : slabG n (Vᵀ * A) v θ = slabDens D S v θ := by
      rw [slabDens_eq, hAD, frD_slabG_contrast hVA v θ]
    have hlik : likG A (ystd D) v θ = lik D S θ v := by rw [lik_eq, hAD]
    unfold frD_F uInt frD_c2
    rw [← hslab, ← hlik]
    calc _ = (igDens (a0 + 1 / 2) (b0 * sy D ^ 2) (sy D ^ 2 * v) * sy D ^ 2) *
          (slabG n (Vᵀ * A) (sy D ^ 2 * v) (sy D • θ) * sy D ^ S.card) *
          (likG (Vᵀ * A) yc (sy D ^ 2 * v) (sy D • θ) * sy D ^ (n - 1)) := by ring
      _ = (b0 ^ (1 / 2 : ℝ) * (Real.Gamma a0 / Real.Gamma (a0 + 1 / 2)) * v ^ (-(1 : ℝ) / 2) *
            igDens a0 b0 v) * slabG n (Vᵀ * A) v θ *
          ((2 * Real.pi * v) ^ ((1 : ℝ) / 2) * likG A (ystd D) v θ) := by rw [hI, hII, hIII]
      _ = b0 ^ (1 / 2 : ℝ) * (Real.Gamma a0 / Real.Gamma (a0 + 1 / 2)) *
            (2 * Real.pi) ^ (1 / 2 : ℝ) * (v ^ (-(1 : ℝ) / 2) * v ^ ((1 : ℝ) / 2)) *
            (slabG n (Vᵀ * A) v θ * igDens a0 b0 v * likG A (ystd D) v θ) := by
          rw [Real.mul_rpow (by positivity : (0 : ℝ) ≤ 2 * Real.pi) hv.le]
          ring
      _ = _ := by
          rw [← Real.rpow_add hv, show -(1 : ℝ) / 2 + 1 / 2 = 0 by norm_num, Real.rpow_zero,
            mul_one]
  -- the change of variables in `θ`
  have hθ : ∀ v : ℝ, (∫⁻ x : S → ℝ, if U S x (sy D ^ 2 * v) then
        ENNReal.ofReal (frD_F n (Vᵀ * A) (b0 * sy D ^ 2) yc (sy D ^ 2 * v) x) else 0) =
      ENNReal.ofReal (sy D ^ S.card) * ∫⁻ θ : S → ℝ, if U S (sy D • θ) (sy D ^ 2 * v) then
        ENNReal.ofReal (frD_F n (Vᵀ * A) (b0 * sy D ^ 2) yc (sy D ^ 2 * v) (sy D • θ)) else 0 :=
    fun v => frD_lintegral_pi_smul _ hs
  calc ENNReal.ofReal frD_c2 * LX.modelMass D S (fun S θ v => U S (sy D • θ) (sy D ^ 2 * v))
      = ∫⁻ v in Set.Ioi (0 : ℝ), ∫⁻ θ : S → ℝ, if U S (sy D • θ) (sy D ^ 2 * v) then
          ENNReal.ofReal (frD_c2 * joint D S θ v) else 0 := by
        show ENNReal.ofReal frD_c2 * (∫⁻ v in Set.Ioi (0 : ℝ), ∫⁻ θ : S → ℝ,
          if U S (sy D • θ) (sy D ^ 2 * v) then ENNReal.ofReal (joint D S θ v) else 0) = _
        rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
        refine lintegral_congr fun v => ?_
        rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
        refine lintegral_congr fun θ => ?_
        split_ifs
        · rw [ENNReal.ofReal_mul hc2.le]
        · rw [mul_zero]
    _ = ∫⁻ v in Set.Ioi (0 : ℝ), ∫⁻ θ : S → ℝ, if U S (sy D • θ) (sy D ^ 2 * v) then
          ENNReal.ofReal (modelPrior D S * sy D ^ (n - 1) * (sy D ^ 2 * (sy D ^ S.card *
            frD_F n (Vᵀ * A) (b0 * sy D ^ 2) yc (sy D ^ 2 * v) (sy D • θ)))) else 0 := by
        refine setLIntegral_congr_fun measurableSet_Ioi fun v hv => ?_
        refine lintegral_congr fun θ => ?_
        split_ifs
        · congr 1
          rw [joint_eq, mul_assoc (modelPrior D S), hpt v (Set.mem_Ioi.mp hv) θ]
          ring
        · rfl
    _ = ENNReal.ofReal (modelPrior D S * sy D ^ (n - 1)) * (ENNReal.ofReal (sy D ^ 2) *
          ∫⁻ v in Set.Ioi (0 : ℝ), ENNReal.ofReal (sy D ^ S.card) * ∫⁻ θ : S → ℝ,
            if U S (sy D • θ) (sy D ^ 2 * v) then
              ENNReal.ofReal (frD_F n (Vᵀ * A) (b0 * sy D ^ 2) yc (sy D ^ 2 * v) (sy D • θ))
            else 0) := by
        rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top,
          ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
        refine lintegral_congr fun v => ?_
        rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top,
          ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top,
          ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
        refine lintegral_congr fun θ => ?_
        split_ifs
        · rw [ENNReal.ofReal_mul hP, ENNReal.ofReal_mul hs2.le,
            ENNReal.ofReal_mul (pow_pos hs S.card).le]
        · simp
    _ = ENNReal.ofReal (modelPrior D S * sy D ^ (n - 1)) * (ENNReal.ofReal (sy D ^ 2) *
          ∫⁻ v in Set.Ioi (0 : ℝ), ∫⁻ x : S → ℝ, if U S x (sy D ^ 2 * v) then
            ENNReal.ofReal (frD_F n (Vᵀ * A) (b0 * sy D ^ 2) yc (sy D ^ 2 * v) x) else 0) :=
        congrArg (ENNReal.ofReal (modelPrior D S * sy D ^ (n - 1)) * ·)
          (congrArg (ENNReal.ofReal (sy D ^ 2) * ·) (lintegral_congr fun v => (hθ v).symm))
    _ = ENNReal.ofReal (modelPrior D S * sy D ^ (n - 1)) *
          frD_J n (Vᵀ * A) (b0 * sy D ^ 2) (U S) yc := by
        rw [frD_J, frD_setLIntegral_Ioi_mul (fun w => ∫⁻ θ : S → ℝ, if U S θ w then
          ENNReal.ofReal (frD_F n (Vᵀ * A) (b0 * sy D ^ 2) yc w θ) else 0) hs2]

open Classical in
/-- For the full event, `J` is the contrast marginal `m^c_b` (`inner_gen`). -/
private lemma frD_J_true (hn : 1 ≤ n) {κ : Type*} [Fintype κ] [DecidableEq κ]
    (Ac : Matrix (Fin (n - 1)) κ ℝ) {b : ℝ} (hb : 0 < b) (y : Fin (n - 1) → ℝ) :
    frD_J n Ac b (fun _ _ => True) y = ENNReal.ofReal (LX.mgen n (a0 + 1 / 2) b Ac y) := by
  have hh0 : (0 : ℝ) < a0 + 1 / 2 := by have := a0_pos; positivity
  unfold frD_J frD_F
  simp only [↓reduceIte]
  exact LX.inner_gen hn hh0 hb Ac y

/-- `m^c_b(S)` is the closed form `mgen` of the contrast design. -/
private lemma frD_mcB_eq (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p))
    {A : Matrix (Fin n) S ℝ} (hAD : Aof D S = A) {V : Matrix (Fin n) (Fin (n - 1)) ℝ}
    (hV1 : Vᵀ * V = 1) (hVA : V * Vᵀ * A = A) {yc : Fin (n - 1) → ℝ}
    (hyc : V *ᵥ yc = LX.ycen D) (b : ℝ) :
    LX.mcB D b S = LX.mgen n (a0 + 1 / 2) b (Vᵀ * A) yc := by
  have hNc : ((n - 1 : ℕ) : ℝ) = (n : ℝ) - 1 := by rw [Nat.cast_sub hn, Nat.cast_one]
  have hν : a0 + 1 / 2 + ((n - 1 : ℕ) : ℝ) / 2 = nuPost n := by
    unfold nuPost; rw [hNc]; ring
  have hQ : LX.Qc D S = Qscore n (Vᵀ * A) yc := by
    rw [LX.Qc_eq_Qscore hn, hAD, ← hyc, LX.Qscore_contrast hV1 hVA]
  have hDS : DS D S = Dfac n (Vᵀ * A) := by
    unfold DS Dfac Hmat
    rw [hAD, LX.gram_contrast hVA]
  unfold LX.mcB LX.cmarg LX.mgen
  rw [hQ, hDS, hν, hNc]

/-! ## Monotonicity in the scale `b` -/

/-- `IG(h₀, b) ≤ (b₊/b₋)^{h₀} IG(h₀, b₋)` for `b₋ ≤ b ≤ b₊`. -/
private lemma frD_ig_mono {b bm bp v : ℝ} (hbm : 0 < bm) (hb1 : bm ≤ b) (hb2 : b ≤ bp) :
    igDens (a0 + 1 / 2) b v ≤ (bp / bm) ^ (a0 + 1 / 2) * igDens (a0 + 1 / 2) bm v := by
  have hh0 : (0 : ℝ) < a0 + 1 / 2 := by have := a0_pos; positivity
  have hb : 0 < b := lt_of_lt_of_le hbm hb1
  have hbp : 0 < bp := lt_of_lt_of_le hb hb2
  by_cases hv : 0 < v
  · simp only [igDens, hv, ↓reduceIte]
    have hΓ := Real.Gamma_pos_of_pos hh0
    have h1 : b ^ (a0 + 1 / 2) ≤ bp ^ (a0 + 1 / 2) := Real.rpow_le_rpow hb.le hb2 hh0.le
    have h2 : Real.exp (-b / v) ≤ Real.exp (-bm / v) := by
      apply Real.exp_le_exp.mpr
      rw [neg_div, neg_div, neg_le_neg_iff]
      exact div_le_div_of_nonneg_right hb1 hv.le
    have hbmh : 0 < bm ^ (a0 + 1 / 2) := Real.rpow_pos_of_pos hbm _
    have hvp : 0 < v ^ (-(a0 + 1 / 2) - 1) := Real.rpow_pos_of_pos hv _
    calc b ^ (a0 + 1 / 2) / Real.Gamma (a0 + 1 / 2) * v ^ (-(a0 + 1 / 2) - 1) *
          Real.exp (-b / v)
        ≤ bp ^ (a0 + 1 / 2) / Real.Gamma (a0 + 1 / 2) * v ^ (-(a0 + 1 / 2) - 1) *
          Real.exp (-bm / v) :=
          mul_le_mul (mul_le_mul_of_nonneg_right (div_le_div_of_nonneg_right h1 hΓ.le) hvp.le) h2
            (Real.exp_pos _).le (by positivity)
      _ = bp ^ (a0 + 1 / 2) * (bm ^ (a0 + 1 / 2) * (bm ^ (a0 + 1 / 2))⁻¹) /
            Real.Gamma (a0 + 1 / 2) * v ^ (-(a0 + 1 / 2) - 1) * Real.exp (-bm / v) := by
          rw [mul_inv_cancel₀ hbmh.ne', mul_one]
      _ = (bp / bm) ^ (a0 + 1 / 2) * (bm ^ (a0 + 1 / 2) / Real.Gamma (a0 + 1 / 2) *
            v ^ (-(a0 + 1 / 2) - 1) * Real.exp (-bm / v)) := by
          rw [Real.div_rpow hbp.le hbm.le]
          ring
  · simp only [igDens, hv, ↓reduceIte, mul_zero, le_refl]

/-- `m^c_{b₊}(S) ≤ (b₊/b₋)^{h₀} m^c_b(S)` for `b₋ ≤ b ≤ b₊`. -/
private lemma frD_mcB_mono (hn : 1 ≤ n) (D : Data n p) (S : Finset (Fin p)) {b bm bp : ℝ}
    (hbm : 0 < bm) (hb1 : bm ≤ b) (hb2 : b ≤ bp) :
    LX.mcB D bp S ≤ (bp / bm) ^ (a0 + 1 / 2) * LX.mcB D b S := by
  have hh0 : (0 : ℝ) < a0 + 1 / 2 := by have := a0_pos; positivity
  have hb : 0 < b := lt_of_lt_of_le hbm hb1
  have hbp : 0 < bp := lt_of_lt_of_le hb hb2
  have hQ : 0 ≤ LX.Qc D S := by have := QS_nonneg hn D S; unfold LX.Qc; positivity
  have hD := DS_pos D S
  have hΓν := Real.Gamma_pos_of_pos (nuPost_pos n)
  have hΓh := Real.Gamma_pos_of_pos hh0
  have hν := nuPost_pos n
  have h1 : 2 * bp ≤ bp / bm * (2 * b) := by
    rw [div_mul_eq_mul_div, le_div_iff₀ hbm]
    nlinarith [mul_le_mul_of_nonneg_left hb1 hbp.le]
  have h2 : (2 * bp) ^ (a0 + 1 / 2) ≤ (bp / bm) ^ (a0 + 1 / 2) * (2 * b) ^ (a0 + 1 / 2) := by
    rw [← Real.mul_rpow (div_pos hbp hbm).le (by positivity : (0 : ℝ) ≤ 2 * b)]
    exact Real.rpow_le_rpow (by positivity) h1 hh0.le
  have h3 : (2 * bp + LX.Qc D S) ^ (-(nuPost n)) ≤ (2 * b + LX.Qc D S) ^ (-(nuPost n)) :=
    Real.rpow_le_rpow_of_nonpos (by positivity) (by linarith) (by linarith)
  have hK : 0 ≤ Real.Gamma (nuPost n) / (Real.pi ^ (((n : ℝ) - 1) / 2) * Real.Gamma (a0 + 1 / 2)) *
      DS D S ^ (-(1 : ℝ) / 2) := by positivity
  unfold LX.mcB LX.cmarg
  calc _ = (2 * bp) ^ (a0 + 1 / 2) * (Real.Gamma (nuPost n) /
        (Real.pi ^ (((n : ℝ) - 1) / 2) * Real.Gamma (a0 + 1 / 2)) * DS D S ^ (-(1 : ℝ) / 2)) *
        (2 * bp + LX.Qc D S) ^ (-(nuPost n)) := by ring
    _ ≤ ((bp / bm) ^ (a0 + 1 / 2) * (2 * b) ^ (a0 + 1 / 2)) * (Real.Gamma (nuPost n) /
        (Real.pi ^ (((n : ℝ) - 1) / 2) * Real.Gamma (a0 + 1 / 2)) * DS D S ^ (-(1 : ℝ) / 2)) *
        (2 * b + LX.Qc D S) ^ (-(nuPost n)) :=
        mul_le_mul (mul_le_mul_of_nonneg_right h2 hK) h3 (by positivity) (by positivity)
    _ = _ := by ring

open Classical in
/-- `J_S(b) ≤ (b₊/b₋)^{h₀} J_S(b₋)` for `b₋ ≤ b ≤ b₊`. -/
private lemma frD_J_mono {κ : Type*} [Fintype κ] [DecidableEq κ]
    (Ac : Matrix (Fin (n - 1)) κ ℝ) {b bm bp : ℝ} (hbm : 0 < bm) (hb1 : bm ≤ b) (hb2 : b ≤ bp)
    (P : (κ → ℝ) → ℝ → Prop) (y : Fin (n - 1) → ℝ) :
    frD_J n Ac b P y ≤ ENNReal.ofReal ((bp / bm) ^ (a0 + 1 / 2)) * frD_J n Ac bm P y := by
  have hbp : 0 < bp := by linarith
  have hκ : 0 ≤ (bp / bm) ^ (a0 + 1 / 2) := by positivity
  unfold frD_J
  rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  refine lintegral_mono fun v => ?_
  rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  refine lintegral_mono fun θ => ?_
  split_ifs
  · rw [← ENNReal.ofReal_mul hκ]
    apply ENNReal.ofReal_le_ofReal
    unfold frD_F
    by_cases hv : 0 < v
    · have hX : 0 ≤ slabG n Ac v θ * likG Ac y v θ :=
        mul_nonneg (slabG_nonneg n Ac hv θ) (likG_nonneg Ac y hv θ)
      calc igDens (a0 + 1 / 2) b v * (slabG n Ac v θ * likG Ac y v θ)
          ≤ ((bp / bm) ^ (a0 + 1 / 2) * igDens (a0 + 1 / 2) bm v) *
              (slabG n Ac v θ * likG Ac y v θ) :=
            mul_le_mul_of_nonneg_right (frD_ig_mono hbm hb1 hb2) hX
        _ = _ := by ring
    · have h0 : ∀ c : ℝ, igDens (a0 + 1 / 2) c v = 0 := fun c => by simp [igDens, hv]
      rw [h0, h0]
      simp
  · simp

/-! ## Measurability -/

open Classical in
private lemma frD_J_meas {κ : Type*} [Fintype κ] [DecidableEq κ] (Ac : Matrix (Fin (n - 1)) κ ℝ)
    (b : ℝ) (P : (κ → ℝ) → ℝ → Prop) (hP : MeasurableSet {q : ℝ × (κ → ℝ) | P q.2 q.1}) :
    Measurable (fun y => frD_J n Ac b P y) := by
  have hf : Measurable (fun q : ((Fin (n - 1) → ℝ) × ℝ) × (κ → ℝ) => (q.1.2, q.2)) := by fun_prop
  have hF : Measurable (fun q : ((Fin (n - 1) → ℝ) × ℝ) × (κ → ℝ) =>
      if P q.2 q.1.2 then ENNReal.ofReal (frD_F n Ac b q.1.1 q.1.2 q.2) else 0) :=
    Measurable.ite (hP.preimage hf) (LX.measurable_integrand n (a0 + 1 / 2) b Ac).ennreal_ofReal
      measurable_const
  have hG : Measurable (fun q : (Fin (n - 1) → ℝ) × ℝ => ∫⁻ θ : κ → ℝ,
      if P θ q.2 then ENNReal.ofReal (frD_F n Ac b q.1 q.2 θ) else 0) := hF.lintegral_prod_right'
  unfold frD_J
  exact hG.lintegral_prod_right'

/-! ## The law of the response: `Q_{S,θ,v}` -/

open Classical in
/-- `∫_{y_c} 1_𝒢(V y_c) N(y_c; X_cθ, vI) dy_c = P_z(Aθ + √v · C z ∈ 𝒢)`. -/
private lemma frD_gauss_law {κ : Type*} [Fintype κ] [DecidableEq κ]
    {V : Matrix (Fin n) (Fin (n - 1)) ℝ} (hV1 : Vᵀ * V = 1)
    (hV2 : V * Vᵀ = (1 : Matrix (Fin n) (Fin n) ℝ) - (1 / (n : ℝ)) • Matrix.of fun _ _ => (1 : ℝ))
    {A : Matrix (Fin n) κ ℝ} (hVA : V * Vᵀ * A = A) {Gy : Set (Fin n → ℝ)}
    (hGy : MeasurableSet Gy) {v : ℝ} (hv : 0 < v) (θ : κ → ℝ) :
    ∫⁻ y : Fin (n - 1) → ℝ, (if V *ᵥ y ∈ Gy then ENNReal.ofReal (likG (Vᵀ * A) y v θ) else 0) =
      stdGaussPi n {z | A *ᵥ θ + Real.sqrt v • LX.eC z ∈ Gy} := by
  have hsv : 0 < Real.sqrt v := Real.sqrt_pos.2 hv
  have hT : Measurable (fun g : Fin (n - 1) → ℝ => A *ᵥ θ + Real.sqrt v • (V *ᵥ g)) := by fun_prop
  have hTm : MeasurableSet ((fun g : Fin (n - 1) → ℝ => A *ᵥ θ + Real.sqrt v • (V *ᵥ g)) ⁻¹' Gy) :=
    hGy.preimage hT
  have hVm : Measurable (fun z : Fin n → ℝ => Vᵀ *ᵥ z) := by fun_prop
  have hV' : Vᵀ * Vᵀᵀ = 1 := by rw [Matrix.transpose_transpose, hV1]
  have hVy : ∀ g : Fin (n - 1) → ℝ, V *ᵥ ((Vᵀ * A) *ᵥ θ + Real.sqrt v • g) =
      A *ᵥ θ + Real.sqrt v • (V *ᵥ g) := by
    intro g
    rw [Matrix.mulVec_add, Matrix.mulVec_mulVec, ← Matrix.mul_assoc, hVA, Matrix.mulVec_smul]
  have hpt : ∀ g : Fin (n - 1) → ℝ,
      ENNReal.ofReal (Real.sqrt v ^ (n - 1)) *
        (if V *ᵥ ((Vᵀ * A) *ᵥ θ + Real.sqrt v • g) ∈ Gy then
          ENNReal.ofReal (likG (Vᵀ * A) ((Vᵀ * A) *ᵥ θ + Real.sqrt v • g) v θ) else 0) =
      ENNReal.ofReal ((2 * Real.pi) ^ (-((n - 1 : ℕ) : ℝ) / 2) * Real.exp (-(g ⬝ᵥ g) / 2)) *
        ((fun g : Fin (n - 1) → ℝ => A *ᵥ θ + Real.sqrt v • (V *ᵥ g)) ⁻¹' Gy).indicator 1 g := by
    intro g
    rw [hVy g]
    by_cases hg : A *ᵥ θ + Real.sqrt v • (V *ᵥ g) ∈ Gy
    · rw [ite_eq_left hg, Set.indicator_of_mem (show g ∈ (fun g : Fin (n - 1) → ℝ =>
          A *ᵥ θ + Real.sqrt v • (V *ᵥ g)) ⁻¹' Gy from hg), Pi.one_apply, mul_one,
        ← ENNReal.ofReal_mul (pow_nonneg (Real.sqrt_nonneg v) (n - 1))]
      congr 1
      unfold likG
      simp only [Fintype.card_fin, add_sub_cancel_left, smul_dotProduct, dotProduct_smul,
        smul_eq_mul]
      have e1 : Real.sqrt v * (Real.sqrt v * (g ⬝ᵥ g)) = v * (g ⬝ᵥ g) := by
        rw [← mul_assoc, Real.mul_self_sqrt hv.le]
      have e2 : -(v * (g ⬝ᵥ g)) / (2 * v) = -(g ⬝ᵥ g) / 2 := by
        rw [mul_comm 2 v, neg_div, neg_div, mul_div_mul_left _ _ hv.ne']
      rw [e1, e2, Real.mul_rpow (by positivity : (0 : ℝ) ≤ 2 * Real.pi) hv.le]
      calc Real.sqrt v ^ (n - 1) * ((2 * Real.pi) ^ (-((n - 1 : ℕ) : ℝ) / 2) *
            v ^ (-((n - 1 : ℕ) : ℝ) / 2) * Real.exp (-(g ⬝ᵥ g) / 2))
          = (Real.sqrt v ^ (n - 1) * v ^ (-((n - 1 : ℕ) : ℝ) / 2)) *
              ((2 * Real.pi) ^ (-((n - 1 : ℕ) : ℝ) / 2) * Real.exp (-(g ⬝ᵥ g) / 2)) := by ring
        _ = _ := by rw [frD_sqrt_pow hv, one_mul]
    · rw [ite_eq_right hg, Set.indicator_of_notMem (show g ∉ (fun g : Fin (n - 1) → ℝ =>
          A *ᵥ θ + Real.sqrt v • (V *ᵥ g)) ⁻¹' Gy from hg), mul_zero, mul_zero]
  calc ∫⁻ y : Fin (n - 1) → ℝ, (if V *ᵥ y ∈ Gy then ENNReal.ofReal (likG (Vᵀ * A) y v θ) else 0)
      = ∫⁻ y : Fin (n - 1) → ℝ, (if V *ᵥ ((Vᵀ * A) *ᵥ θ + y) ∈ Gy then
          ENNReal.ofReal (likG (Vᵀ * A) ((Vᵀ * A) *ᵥ θ + y) v θ) else 0) :=
        (lintegral_add_left_eq_self (fun y : Fin (n - 1) → ℝ =>
          if V *ᵥ y ∈ Gy then ENNReal.ofReal (likG (Vᵀ * A) y v θ) else 0) ((Vᵀ * A) *ᵥ θ)).symm
    _ = ENNReal.ofReal (Real.sqrt v ^ (n - 1)) * ∫⁻ g : Fin (n - 1) → ℝ,
          (if V *ᵥ ((Vᵀ * A) *ᵥ θ + Real.sqrt v • g) ∈ Gy then
            ENNReal.ofReal (likG (Vᵀ * A) ((Vᵀ * A) *ᵥ θ + Real.sqrt v • g) v θ) else 0) := by
        rw [frD_lintegral_smul (volume : Measure (Fin (n - 1) → ℝ)) _ hsv,
          Module.finrank_fintype_fun_eq_card, Fintype.card_fin]
    _ = ∫⁻ g : Fin (n - 1) → ℝ, ENNReal.ofReal ((2 * Real.pi) ^ (-((n - 1 : ℕ) : ℝ) / 2) *
          Real.exp (-(g ⬝ᵥ g) / 2)) *
          ((fun g : Fin (n - 1) → ℝ => A *ᵥ θ + Real.sqrt v • (V *ᵥ g)) ⁻¹' Gy).indicator 1 g := by
        rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
        exact lintegral_congr hpt
    _ = ∫⁻ g, ((fun g : Fin (n - 1) → ℝ => A *ᵥ θ + Real.sqrt v • (V *ᵥ g)) ⁻¹' Gy).indicator 1 g
          ∂(stdGaussPi (n - 1)) :=
        (LX.lintegral_stdGaussPi (n - 1) _ (measurable_one.indicator hTm)).symm
    _ = stdGaussPi (n - 1)
          ((fun g : Fin (n - 1) → ℝ => A *ᵥ θ + Real.sqrt v • (V *ᵥ g)) ⁻¹' Gy) :=
        lintegral_indicator_one hTm
    _ = (stdGaussPi n).map (fun z => Vᵀ *ᵥ z)
          ((fun g : Fin (n - 1) → ℝ => A *ᵥ θ + Real.sqrt v • (V *ᵥ g)) ⁻¹' Gy) := by
        rw [stdGaussPi_map_mulVec_of_mul_transpose hV']
    _ = stdGaussPi n ((fun z => Vᵀ *ᵥ z) ⁻¹'
          ((fun g : Fin (n - 1) → ℝ => A *ᵥ θ + Real.sqrt v • (V *ᵥ g)) ⁻¹' Gy)) :=
        Measure.map_apply hVm hTm
    _ = stdGaussPi n {z | A *ᵥ θ + Real.sqrt v • LX.eC z ∈ Gy} := by
        congr 1
        ext z
        simp only [Set.mem_preimage, Set.mem_ofPred_eq]
        rw [LX.eC_eq_U hV2 z]

open Classical in
private lemma frD_Qlaw {X : Fin n → Fin p → ℝ} {S : Finset (Fin p)}
    {V : Matrix (Fin n) (Fin (n - 1)) ℝ} (hV1 : Vᵀ * V = 1)
    (hV2 : V * Vᵀ = (1 : Matrix (Fin n) (Fin n) ℝ) - (1 / (n : ℝ)) • Matrix.of fun _ _ => (1 : ℝ))
    (hVA : V * Vᵀ * Aof (DX X) S = Aof (DX X) S) {Gy : Set (Fin n → ℝ)} (hGy : MeasurableSet Gy)
    {v : ℝ} (hv : 0 < v) (θ : S → ℝ) :
    ∫⁻ y : Fin (n - 1) → ℝ,
        (if V *ᵥ y ∈ Gy then ENNReal.ofReal (likG (Vᵀ * Aof (DX X) S) y v θ) else 0) =
      Qlaw X S θ v Gy := by
  unfold Qlaw
  exact frD_gauss_law hV1 hV2 hVA hGy hv θ

open Classical in
/-- Tonelli in `(y_c, v, θ)`: `∫_{y_c} 1_𝒢 J_S(b₋, y_c) = ∫∫ 1_P IG(h₀, b₋) N(0, nv(G+I)⁻¹) Q(𝒢)`. -/
private lemma frD_ylaw {X : Fin n → Fin p → ℝ} {S : Finset (Fin p)}
    {V : Matrix (Fin n) (Fin (n - 1)) ℝ} (hV1 : Vᵀ * V = 1)
    (hV2 : V * Vᵀ = (1 : Matrix (Fin n) (Fin n) ℝ) - (1 / (n : ℝ)) • Matrix.of fun _ _ => (1 : ℝ))
    (hVA : V * Vᵀ * Aof (DX X) S = Aof (DX X) S) {Gy : Set (Fin n → ℝ)} (hGy : MeasurableSet Gy)
    (P : (S → ℝ) → ℝ → Prop) (hP : MeasurableSet {q : ℝ × (S → ℝ) | P q.2 q.1}) :
    ∫⁻ y, (if V *ᵥ y ∈ Gy then frD_J n (Vᵀ * Aof (DX X) S) LX.bminus P y else 0) =
      ∫⁻ v in Set.Ioi (0 : ℝ), ENNReal.ofReal (igDens (a0 + 1 / 2) LX.bminus v) *
        ∫⁻ θ : S → ℝ, if P θ v then
          ENNReal.ofReal (slabG n (Aof (DX X) S) v θ) * Qlaw X S θ v Gy else 0 := by
  have hb0 := b0_pos
  have hbm : 0 < LX.bminus := by unfold LX.bminus; positivity
  have hh0 : (0 : ℝ) < a0 + 1 / 2 := by have := a0_pos; positivity
  obtain ⟨Fg, hFg⟩ : ∃ Fg : (Fin (n - 1) → ℝ) → ℝ → (S → ℝ) → ℝ≥0∞, Fg = fun y v θ =>
      if V *ᵥ y ∈ Gy then (if P θ v then
        ENNReal.ofReal (frD_F n (Vᵀ * Aof (DX X) S) LX.bminus y v θ) else 0) else 0 := ⟨_, rfl⟩
  have hFm : Measurable (fun q : ((Fin (n - 1) → ℝ) × ℝ) × (S → ℝ) => Fg q.1.1 q.1.2 q.2) := by
    have hf1 : Measurable (fun q : ((Fin (n - 1) → ℝ) × ℝ) × (S → ℝ) => V *ᵥ q.1.1) := by fun_prop
    have hf2 : Measurable (fun q : ((Fin (n - 1) → ℝ) × ℝ) × (S → ℝ) => (q.1.2, q.2)) := by
      fun_prop
    simp only [hFg]
    exact Measurable.ite (hGy.preimage hf1)
      (Measurable.ite (hP.preimage hf2)
        (LX.measurable_integrand n (a0 + 1 / 2) LX.bminus (Vᵀ * Aof (DX X) S)).ennreal_ofReal
        measurable_const) measurable_const
  have hJ : ∀ y : Fin (n - 1) → ℝ,
      (if V *ᵥ y ∈ Gy then frD_J n (Vᵀ * Aof (DX X) S) LX.bminus P y else 0) =
        ∫⁻ v in Set.Ioi (0 : ℝ), ∫⁻ θ : S → ℝ, Fg y v θ := by
    intro y
    rw [hFg]
    by_cases hy : V *ᵥ y ∈ Gy
    · simp only [hy, ↓reduceIte, frD_J]
    · simp only [hy, ↓reduceIte, lintegral_zero]
  have hG2 : Measurable (fun q : (Fin (n - 1) → ℝ) × ℝ => ∫⁻ θ : S → ℝ, Fg q.1 q.2 θ) :=
    hFm.lintegral_prod_right'
  have hFv : ∀ v : ℝ, Measurable (fun q : (Fin (n - 1) → ℝ) × (S → ℝ) => Fg q.1 v q.2) :=
    fun v => hFm.comp (by fun_prop :
      Measurable (fun q : (Fin (n - 1) → ℝ) × (S → ℝ) => ((q.1, v), q.2)))
  have hpt : ∀ v ∈ Set.Ioi (0 : ℝ), ∫⁻ θ : S → ℝ, ∫⁻ y, Fg y v θ =
      ENNReal.ofReal (igDens (a0 + 1 / 2) LX.bminus v) *
        ∫⁻ θ : S → ℝ, if P θ v then
          ENNReal.ofReal (slabG n (Aof (DX X) S) v θ) * Qlaw X S θ v Gy else 0 := by
    intro v hv
    have hv : 0 < v := hv
    have hig : 0 ≤ igDens (a0 + 1 / 2) LX.bminus v := igDens_nonneg hh0 hbm.le v
    rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    refine lintegral_congr fun θ => ?_
    by_cases hθ : P θ v
    · have hslab := slabG_nonneg n (Vᵀ * Aof (DX X) S) hv θ
      have e : ∀ y : Fin (n - 1) → ℝ, Fg y v θ =
          ENNReal.ofReal (igDens (a0 + 1 / 2) LX.bminus v * slabG n (Vᵀ * Aof (DX X) S) v θ) *
            (if V *ᵥ y ∈ Gy then ENNReal.ofReal (likG (Vᵀ * Aof (DX X) S) y v θ) else 0) := by
        intro y
        rw [hFg]
        by_cases hy : V *ᵥ y ∈ Gy
        · simp only [hy, hθ, ↓reduceIte]
          rw [← ENNReal.ofReal_mul (mul_nonneg hig hslab)]
          unfold frD_F
          congr 1
          ring
        · simp only [hy, ↓reduceIte, mul_zero]
      rw [lintegral_congr e, lintegral_const_mul' _ _ ENNReal.ofReal_ne_top,
        frD_Qlaw hV1 hV2 hVA hGy hv θ, ite_eq_left hθ, frD_slabG_contrast hVA v θ,
        ENNReal.ofReal_mul hig, mul_assoc]
    · have e : ∀ y : Fin (n - 1) → ℝ, Fg y v θ = 0 := by
        intro y
        rw [hFg]
        simp only [hθ, ↓reduceIte, ite_self]
      simp only [e, lintegral_zero, hθ, ↓reduceIte, mul_zero]
  calc ∫⁻ y, (if V *ᵥ y ∈ Gy then frD_J n (Vᵀ * Aof (DX X) S) LX.bminus P y else 0)
      = ∫⁻ y, ∫⁻ v in Set.Ioi (0 : ℝ), ∫⁻ θ : S → ℝ, Fg y v θ := lintegral_congr hJ
    _ = ∫⁻ v in Set.Ioi (0 : ℝ), ∫⁻ y, ∫⁻ θ : S → ℝ, Fg y v θ :=
        lintegral_lintegral_swap hG2.aemeasurable
    _ = ∫⁻ v in Set.Ioi (0 : ℝ), ∫⁻ θ : S → ℝ, ∫⁻ y, Fg y v θ :=
        lintegral_congr fun v => lintegral_lintegral_swap (hFv v).aemeasurable
    _ = _ := setLIntegral_congr_fun measurableSet_Ioi hpt

/-! ## The noise integral: `e = Uᵀε`, density cancellation, translation -/

/-- `E_ε[K(c₀ + Uᵀε) / φ_{n−1}(Uᵀε)] = ∫ K` (`e = Uᵀε ∼ N(0, I_{n−1})`). -/
private lemma frD_eps_int {V : Matrix (Fin n) (Fin (n - 1)) ℝ} (hV1 : Vᵀ * V = 1)
    (c0 : Fin (n - 1) → ℝ) (K : (Fin (n - 1) → ℝ) → ℝ≥0∞) (hK : Measurable K) :
    ∫⁻ ε, ENNReal.ofReal (((2 * Real.pi) ^ (-((n - 1 : ℕ) : ℝ) / 2) *
        Real.exp (-((Vᵀ *ᵥ ε) ⬝ᵥ (Vᵀ *ᵥ ε)) / 2))⁻¹) * K (c0 + Vᵀ *ᵥ ε) ∂(stdGaussPi n) =
      ∫⁻ y, K y := by
  obtain ⟨G, hG⟩ : ∃ G : (Fin (n - 1) → ℝ) → ℝ≥0∞, G = fun e => ENNReal.ofReal
      (((2 * Real.pi) ^ (-((n - 1 : ℕ) : ℝ) / 2) * Real.exp (-(e ⬝ᵥ e) / 2))⁻¹) * K (c0 + e) :=
    ⟨_, rfl⟩
  have hGm : Measurable G := by
    rw [hG]
    refine Measurable.mul (Measurable.ennreal_ofReal ?_) (hK.comp (measurable_const_add c0))
    unfold dotProduct
    fun_prop
  have hV' : Vᵀ * Vᵀᵀ = 1 := by rw [Matrix.transpose_transpose, hV1]
  have hVm : Measurable (fun z : Fin n → ℝ => Vᵀ *ᵥ z) := by fun_prop
  have e1 : ∀ ε : Fin n → ℝ, ENNReal.ofReal (((2 * Real.pi) ^ (-((n - 1 : ℕ) : ℝ) / 2) *
        Real.exp (-((Vᵀ *ᵥ ε) ⬝ᵥ (Vᵀ *ᵥ ε)) / 2))⁻¹) * K (c0 + Vᵀ *ᵥ ε) = G (Vᵀ *ᵥ ε) := by
    intro ε
    rw [hG]
  rw [lintegral_congr e1, ← lintegral_map hGm hVm, stdGaussPi_map_mulVec_of_mul_transpose hV',
    LX.lintegral_stdGaussPi _ _ hGm]
  have e2 : ∀ e : Fin (n - 1) → ℝ, ENNReal.ofReal ((2 * Real.pi) ^ (-((n - 1 : ℕ) : ℝ) / 2) *
      Real.exp (-(e ⬝ᵥ e) / 2)) * G e = K (c0 + e) := by
    intro e
    have hφ : 0 < (2 * Real.pi) ^ (-((n - 1 : ℕ) : ℝ) / 2) * Real.exp (-(e ⬝ᵥ e) / 2) := by
      positivity
    simp only [hG]
    rw [← mul_assoc, ← ENNReal.ofReal_mul hφ.le, mul_inv_cancel₀ hφ.ne', ENNReal.ofReal_one,
      one_mul]
  rw [lintegral_congr e2]
  exact lintegral_add_left_eq_self K c0

/-! ## The pointwise bound on `𝒢` -/

/-- Pure algebra of the constants: `π(S) s κ ≤ D_n w(S) f⁻¹ π(S₀) s m₀` given `m₀ ≥ κ⁻¹ c_den a⁻¹ c⁻¹ f`. -/
private lemma frD_const_alg {k c a cden w0 wS WK f m0 t : ℝ} (hk : 0 < k) (hc : 0 < c)
    (ha : 0 < a) (hcden : 0 < cden) (hw0 : 0 < w0) (hwS : 0 ≤ wS) (hWK : 0 < WK) (hf : 0 < f)
    (ht : 0 < t) (hm0 : k⁻¹ * (cden * a⁻¹ * c⁻¹) * f ≤ m0) :
    wS / WK * t * k ≤ k ^ 2 * c * a / (cden * w0) * wS * f⁻¹ * (w0 / WK * t * m0) := by
  have e : k ^ 2 * c * a / (cden * w0) * wS * f⁻¹ *
      (w0 / WK * t * (k⁻¹ * (cden * a⁻¹ * c⁻¹) * f)) =
      wS / WK * t * k * ((k * k⁻¹) * (c * c⁻¹) * (a * a⁻¹) * (cden * cden⁻¹) * (w0 * w0⁻¹) *
        (f * f⁻¹)) := by ring
  have hle : k ^ 2 * c * a / (cden * w0) * wS * f⁻¹ *
      (w0 / WK * t * (k⁻¹ * (cden * a⁻¹ * c⁻¹) * f)) ≤
      k ^ 2 * c * a / (cden * w0) * wS * f⁻¹ * (w0 / WK * t * m0) :=
    mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hm0 (by positivity)) (by positivity)
  rw [e, mul_inv_cancel₀ hk.ne', mul_inv_cancel₀ hc.ne', mul_inv_cancel₀ ha.ne',
    mul_inv_cancel₀ hcden.ne', mul_inv_cancel₀ hw0.ne', mul_inv_cancel₀ hf.ne'] at hle
  simp only [mul_one] at hle
  exact hle

/-- **Pointwise step of `A0r:test`(b)** on `𝒢`: `Π(𝒰 | y) ≤ Σ_S D_n w(S) f₀⁻¹ J_S(b₋, y_c)`. -/
private lemma frD_point (hn : 3 ≤ n) (D : Data n p) (hs : 0 < sy D) {X : Fin n → Fin p → ℝ}
    (hAD : ∀ S : Finset (Fin p), Aof D S = Aof (DX X) S) (hΩ : Omega D = Omega (DX X))
    {V : Matrix (Fin n) (Fin (n - 1)) ℝ} (hV1 : Vᵀ * V = 1)
    (hVA : ∀ S : Finset (Fin p), V * Vᵀ * Aof (DX X) S = Aof (DX X) S)
    {yc : Fin (n - 1) → ℝ} (hyc : V *ᵥ yc = LX.ycen D)
    {S0 : Finset (Fin p)} (hS0 : S0 ∈ Omega D)
    (hπ : ∀ S : Finset (Fin p), modelPrior D S = wPrior p S.card / WK n p)
    (hw0 : 0 < wPrior p S0.card) {B g0 : ℝ} (hB : 0 ≤ B) (hg0 : 0 < g0)
    (hb1 : LX.bminus ≤ b0 * sy D ^ 2) (hb2 : b0 * sy D ^ 2 ≤ LX.bplus (3 * B / 2))
    {f : ℝ} (hf : 0 < f)
    (hlow : cdenF B g0 * (((n : ℝ) + 1) ^ ((S0.card : ℝ) / 2))⁻¹ * (Real.sqrt n)⁻¹ ≤
      LX.mcB D (LX.bplus (3 * B / 2)) S0 / f)
    (U : DrawEvent p) :
    ENNReal.ofReal (postProb D (fun S θ v => U S (sy D • θ) (sy D ^ 2 * v))) ≤
      ∑ S ∈ Omega (DX X), ENNReal.ofReal (Dn n p S0.card B g0 * wPrior p S.card * f⁻¹) *
        frD_J n (Vᵀ * Aof (DX X) S) LX.bminus (U S) yc := by
  have hn1 : 1 ≤ n := by omega
  have hb0 := b0_pos
  have hbm : 0 < LX.bminus := by unfold LX.bminus; positivity
  have hc2 := frD_c2_pos
  have hcden := cdenF_pos hB hg0
  have hWK := WK_pos n p
  have hb : 0 < b0 * sy D ^ 2 := lt_of_lt_of_le hbm hb1
  have hnpos : (0 : ℝ) < n := by exact_mod_cast (show 0 < n by omega)
  have hκ : kappaF B = (LX.bplus (3 * B / 2) / LX.bminus) ^ (a0 + 1 / 2) := rfl
  have hκpos : 0 < kappaF B := by
    have hbp : 0 < LX.bplus (3 * B / 2) := lt_of_lt_of_le hb hb2
    rw [hκ]
    positivity
  have hπ0 : 0 < modelPrior D S0 := LX.modelPrior_pos_of_mem hS0
  have hDn : 0 ≤ Dn n p S0.card B g0 := by unfold Dn; positivity
  -- the rescaled slices
  have hres : ∀ (W : DrawEvent p) (S : Finset (Fin p)),
      ENNReal.ofReal frD_c2 * LX.modelMass D S (fun S θ v => W S (sy D • θ) (sy D ^ 2 * v)) =
        ENNReal.ofReal (modelPrior D S * sy D ^ (n - 1)) *
          frD_J n (Vᵀ * Aof (DX X) S) (b0 * sy D ^ 2) (W S) yc :=
    fun W S => frD_rescale hn D hs S (hAD S) hV1 (hVA S) hyc W
  -- the true-model slice of the evidence
  have hm0 : LX.mcB D (b0 * sy D ^ 2) S0 =
      LX.mgen n (a0 + 1 / 2) (b0 * sy D ^ 2) (Vᵀ * Aof (DX X) S0) yc :=
    frD_mcB_eq hn1 D S0 (hAD S0) hV1 (hVA S0) hyc _
  have hT0 : ENNReal.ofReal frD_c2 * LX.modelMass D S0 (fun _ _ _ => True) =
      ENNReal.ofReal (modelPrior D S0 * sy D ^ (n - 1) * LX.mcB D (b0 * sy D ^ 2) S0) := by
    have h := hres (fun _ _ _ => True) S0
    rw [frD_J_true hn1 _ hb _, ← hm0,
      ← ENNReal.ofReal_mul (mul_nonneg hπ0.le (pow_pos hs _).le)] at h
    exact h
  -- `m^c_b(S₀) ≥ κ⁻¹ c_den (n+1)^{-s₀/2} n^{-1/2} f₀`
  have hlow2 : (kappaF B)⁻¹ * (cdenF B g0 * (((n : ℝ) + 1) ^ ((S0.card : ℝ) / 2))⁻¹ *
      (Real.sqrt n)⁻¹) * f ≤ LX.mcB D (b0 * sy D ^ 2) S0 := by
    have h1 := frD_mcB_mono hn1 D S0 hbm hb1 hb2
    rw [← hκ] at h1
    have h2 := (le_div_iff₀ hf).mp hlow
    calc (kappaF B)⁻¹ * (cdenF B g0 * (((n : ℝ) + 1) ^ ((S0.card : ℝ) / 2))⁻¹ *
          (Real.sqrt n)⁻¹) * f
        = (kappaF B)⁻¹ * (cdenF B g0 * (((n : ℝ) + 1) ^ ((S0.card : ℝ) / 2))⁻¹ *
          (Real.sqrt n)⁻¹ * f) := by ring
      _ ≤ (kappaF B)⁻¹ * (kappaF B * LX.mcB D (b0 * sy D ^ 2) S0) :=
          mul_le_mul_of_nonneg_left (h2.trans h1) (inv_nonneg.2 hκpos.le)
      _ = LX.mcB D (b0 * sy D ^ 2) S0 := by
          rw [← mul_assoc, inv_mul_cancel₀ hκpos.ne', one_mul]
  -- the numerator
  have hN : ENNReal.ofReal frD_c2 * postNum D (fun S θ v => U S (sy D • θ) (sy D ^ 2 * v)) =
      ∑ S ∈ Omega (DX X), ENNReal.ofReal (modelPrior D S * sy D ^ (n - 1)) *
        frD_J n (Vᵀ * Aof (DX X) S) (b0 * sy D ^ 2) (U S) yc := by
    rw [LX.postNum_eq_sum, Finset.mul_sum, hΩ]
    exact Finset.sum_congr rfl fun S _ => hres U S
  -- `Π(𝒰) ≤ N / (S₀ slice)`
  have hpost : ENNReal.ofReal (postProb D (fun S θ v => U S (sy D • θ) (sy D ^ 2 * v))) ≤
      postNum D (fun S θ v => U S (sy D • θ) (sy D ^ 2 * v)) /
        LX.modelMass D S0 (fun _ _ _ => True) := by
    unfold postProb
    refine ENNReal.ofReal_toReal_le.trans ?_
    apply ENNReal.div_le_div_left
    rw [LX.postNum_eq_sum]
    exact Finset.single_le_sum (f := fun S => LX.modelMass D S (fun _ _ _ => True))
      (fun _ _ => zero_le) hS0
  -- the key inequality `N ≤ Z · (S₀ slice)`
  have hkey : postNum D (fun S θ v => U S (sy D • θ) (sy D ^ 2 * v)) ≤
      (∑ S ∈ Omega (DX X), ENNReal.ofReal (Dn n p S0.card B g0 * wPrior p S.card * f⁻¹) *
        frD_J n (Vᵀ * Aof (DX X) S) LX.bminus (U S) yc) *
        LX.modelMass D S0 (fun _ _ _ => True) := by
    rw [← ENNReal.mul_le_mul_iff_right (ENNReal.ofReal_pos.2 hc2).ne' ENNReal.ofReal_ne_top, hN,
      mul_left_comm, hT0, Finset.sum_mul]
    refine Finset.sum_le_sum fun S _ => ?_
    have hJ := frD_J_mono (Vᵀ * Aof (DX X) S) hbm hb1 hb2 (U S) yc
    rw [← hκ] at hJ
    have hPS : 0 ≤ modelPrior D S * sy D ^ (n - 1) :=
      mul_nonneg (modelPrior_nonneg D S) (pow_pos hs _).le
    have hcoef : 0 ≤ Dn n p S0.card B g0 * wPrior p S.card * f⁻¹ :=
      mul_nonneg (mul_nonneg hDn (wPrior_nonneg _ _)) (inv_nonneg.2 hf.le)
    have hreal : modelPrior D S * sy D ^ (n - 1) * kappaF B ≤
        Dn n p S0.card B g0 * wPrior p S.card * f⁻¹ *
          (modelPrior D S0 * sy D ^ (n - 1) * LX.mcB D (b0 * sy D ^ 2) S0) := by
      rw [hπ S, hπ S0]
      unfold Dn
      exact frD_const_alg hκpos (Real.sqrt_pos.2 hnpos) (by positivity) hcden hw0
        (wPrior_nonneg _ _) hWK hf (pow_pos hs _) hlow2
    calc ENNReal.ofReal (modelPrior D S * sy D ^ (n - 1)) *
          frD_J n (Vᵀ * Aof (DX X) S) (b0 * sy D ^ 2) (U S) yc
        ≤ ENNReal.ofReal (modelPrior D S * sy D ^ (n - 1)) *
          (ENNReal.ofReal (kappaF B) * frD_J n (Vᵀ * Aof (DX X) S) LX.bminus (U S) yc) :=
          mul_le_mul_right hJ _
      _ = ENNReal.ofReal (modelPrior D S * sy D ^ (n - 1) * kappaF B) *
          frD_J n (Vᵀ * Aof (DX X) S) LX.bminus (U S) yc := by
          rw [ENNReal.ofReal_mul hPS]
          ring
      _ ≤ ENNReal.ofReal (Dn n p S0.card B g0 * wPrior p S.card * f⁻¹ *
            (modelPrior D S0 * sy D ^ (n - 1) * LX.mcB D (b0 * sy D ^ 2) S0)) *
          frD_J n (Vᵀ * Aof (DX X) S) LX.bminus (U S) yc :=
          mul_le_mul_left (ENNReal.ofReal_le_ofReal hreal) _
      _ = ENNReal.ofReal (Dn n p S0.card B g0 * wPrior p S.card * f⁻¹) *
          frD_J n (Vᵀ * Aof (DX X) S) LX.bminus (U S) yc *
          ENNReal.ofReal (modelPrior D S0 * sy D ^ (n - 1) * LX.mcB D (b0 * sy D ^ 2) S0) := by
          rw [ENNReal.ofReal_mul hcoef]
          ring
  exact hpost.trans (ENNReal.div_le_of_le_mul hkey)

/-! ## `A0r:test`(b) -/

open Classical in
/-- `A0r:test`(b): draw-set testing inequality on `Gy` (where `ε ∈ G ↔ ycen (noiseData X β ε) ∈ Gy`). -/
theorem testing_draw_set (hn : 3 ≤ n) (hp : 1 ≤ p) {X : Fin n → Fin p → ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {β : Fin p → ℝ}
    (hs0K : (suppF β).card ≤ capK n p) {B g0 : ℝ} (hB : 0 ≤ B) (hg0 : 0 < g0)
    (hmu : ∑ i, muVec (DX X) β i ^ 2 ≤ n * B)
    (hfl : (suppF β).Nonempty →
      g0 ≤ lambdaMin ((colSub (Xmat (DX X)) (suppF β))ᵀ * colSub (Xmat (DX X)) (suppF β)))
    (Gy : Set (Fin n → ℝ)) (hGy_meas : MeasurableSet Gy)
    (hGy : ∀ ε, LX.ycen (noiseData X β ε) ∈ Gy →
      ¬ IsConstVec (yraw (noiseData X β ε)) ∧ LX.Bev (noiseData X β ε) (3 * B / 2))
    (U : DrawEvent p)
    (hU_meas : ∀ S : Finset (Fin p), MeasurableSet {q : ℝ × (S → ℝ) | U S q.2 q.1}) :
    ∫⁻ ε, ENNReal.ofReal
        (if LX.ycen (noiseData X β ε) ∈ Gy then
           postProb (noiseData X β ε) (fun S θ v =>
             U S (sy (noiseData X β ε) • θ) (sy (noiseData X β ε) ^ 2 * v))
         else 0) ∂(stdGaussPi n) ≤
      ENNReal.ofReal (Dn n p (suppF β).card B g0) *
        ∑ S ∈ Omega (DX X), ENNReal.ofReal (wPrior p S.card) *
          ∫⁻ v in Set.Ioi (0 : ℝ), ENNReal.ofReal (igDens (a0 + 1 / 2) LX.bminus v) *
            ∫⁻ θ : S → ℝ,
              if U S θ v then
                ENNReal.ofReal (slabG n (Aof (DX X) S) v θ) * Qlaw X S θ v Gy
              else 0 := by
  have hn1 : 1 ≤ n := by omega
  have hn2 : 2 ≤ n := by omega
  obtain ⟨V, hV1, hV2⟩ := LX.exists_contrastBasis hn2
  have hb0 := b0_pos
  have hcden := cdenF_pos hB hg0
  have hs0p : (suppF β).card ≤ 2 * p - 1 := by have := capK_le n p; omega
  have hw0 : 0 < wPrior p (suppF β).card := wPrior_pos p _ hs0p
  have hWK := WK_pos n p
  have hDn : 0 ≤ Dn n p (suppF β).card B g0 := by unfold Dn; positivity
  have hVA : ∀ S : Finset (Fin p), V * Vᵀ * Aof (DX X) S = Aof (DX X) S :=
    fun S => LX.U_mat hV2 (LX.Aof_col_sum hn1 X S)
  -- contrast coordinates: `y_c = Vᵀμ + Vᵀε`, `ycen = V y_c`, `f₀(ε) = φ_{n−1}(Vᵀε)`
  have hNc : ((n - 1 : ℕ) : ℝ) = (n : ℝ) - 1 := by rw [Nat.cast_sub hn1, Nat.cast_one]
  have hμ : V *ᵥ (Vᵀ *ᵥ muVec (DX X) β) = muVec (DX X) β :=
    LX.U_vec hV2 (LX.muVec_sum hn1 X β)
  have hycen : ∀ ε : Fin n → ℝ,
      LX.ycen (noiseData X β ε) = V *ᵥ (Vᵀ *ᵥ muVec (DX X) β + Vᵀ *ᵥ ε) := by
    intro ε
    rw [Matrix.mulVec_add, hμ, ← LX.eC_eq_U hV2, LX.ycen_noise]
    rfl
  have hf0 : ∀ ε : Fin n → ℝ, LX.f0 n ε = (2 * Real.pi) ^ (-((n - 1 : ℕ) : ℝ) / 2) *
      Real.exp (-((Vᵀ *ᵥ ε) ⬝ᵥ (Vᵀ *ᵥ ε)) / 2) := by
    intro ε
    unfold LX.f0
    rw [LX.eC_dot_eq hV1 hV2, hNc]
  -- deterministic factors: `D_{S₀}^{-1/2} ≥ (n+1)^{-s₀/2}` and `ν^{-1/2} ≥ n^{-1/2}`
  have hnpos : (0 : ℝ) < n := by exact_mod_cast (show 0 < n by omega)
  have hc : 0 < Real.sqrt (n : ℝ) := Real.sqrt_pos.2 hnpos
  have hcν : (Real.sqrt n)⁻¹ ≤ nuPost n ^ (-(1 : ℝ) / 2) := by
    have hνn : nuPost n ≤ n := by
      have ha0 : a0 ≤ 1 := by unfold a0; norm_num
      have : (3 : ℝ) ≤ n := by exact_mod_cast hn
      unfold nuPost; linarith
    have hsq : (n : ℝ) ^ (-(1 : ℝ) / 2) = (Real.sqrt n)⁻¹ := by
      rw [show (-(1 : ℝ) / 2) = -(1 / 2) by norm_num, Real.rpow_neg (Nat.cast_nonneg n),
        Real.sqrt_eq_rpow]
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
  -- the per-model integrands in `ε`
  obtain ⟨H, hH⟩ : ∃ H : Finset (Fin p) → (Fin n → ℝ) → ℝ≥0∞, H = fun S ε =>
      ENNReal.ofReal (((2 * Real.pi) ^ (-((n - 1 : ℕ) : ℝ) / 2) *
        Real.exp (-((Vᵀ *ᵥ ε) ⬝ᵥ (Vᵀ *ᵥ ε)) / 2))⁻¹) *
        (if V *ᵥ (Vᵀ *ᵥ muVec (DX X) β + Vᵀ *ᵥ ε) ∈ Gy then
          frD_J n (Vᵀ * Aof (DX X) S) LX.bminus (U S) (Vᵀ *ᵥ muVec (DX X) β + Vᵀ *ᵥ ε)
        else 0) := ⟨_, rfl⟩
  have hVm' : Measurable (fun y : Fin (n - 1) → ℝ => V *ᵥ y) := by fun_prop
  have hK : ∀ S : Finset (Fin p), Measurable (fun y : Fin (n - 1) → ℝ =>
      if V *ᵥ y ∈ Gy then frD_J n (Vᵀ * Aof (DX X) S) LX.bminus (U S) y else 0) := fun S =>
    Measurable.ite (hGy_meas.preimage hVm')
      (frD_J_meas (Vᵀ * Aof (DX X) S) LX.bminus (U S) (hU_meas S)) measurable_const
  have hφm : Measurable (fun e : Fin (n - 1) → ℝ =>
      ((2 * Real.pi) ^ (-((n - 1 : ℕ) : ℝ) / 2) * Real.exp (-(e ⬝ᵥ e) / 2))⁻¹) := by
    unfold dotProduct
    fun_prop
  have hVt : Measurable (fun ε : Fin n → ℝ => Vᵀ *ᵥ ε) := by fun_prop
  have hHm : ∀ S : Finset (Fin p), Measurable (H S) := by
    intro S
    simp only [hH]
    exact Measurable.mul (Measurable.ennreal_ofReal (hφm.comp hVt))
      ((hK S).comp ((measurable_const_add (Vᵀ *ᵥ muVec (DX X) β)).comp hVt))
  -- the pointwise bound
  have hpt : ∀ ε : Fin n → ℝ, ENNReal.ofReal
        (if LX.ycen (noiseData X β ε) ∈ Gy then
           postProb (noiseData X β ε) (fun S θ v =>
             U S (sy (noiseData X β ε) • θ) (sy (noiseData X β ε) ^ 2 * v))
         else 0) ≤
      ENNReal.ofReal (Dn n p (suppF β).card B g0) *
        ∑ S ∈ Omega (DX X), ENNReal.ofReal (wPrior p S.card) * H S ε := by
    intro ε
    by_cases hε : LX.ycen (noiseData X β ε) ∈ Gy
    · rw [ite_eq_left hε]
      have hε' : V *ᵥ (Vᵀ *ᵥ muVec (DX X) β + Vᵀ *ᵥ ε) ∈ Gy := by rw [← hycen ε]; exact hε
      obtain ⟨hy, hBev⟩ := hGy ε hε
      obtain ⟨hb1, hb2⟩ : LX.bminus ≤ b0 * sy (noiseData X β ε) ^ 2 ∧
          b0 * sy (noiseData X β ε) ^ 2 ≤ LX.bplus (3 * B / 2) := hBev
      have hsy : 0 < sy (noiseData X β ε) := LX.ssd_pos_of_nonconst hn2 hy
      have hS0 : suppF β ∈ Omega (noiseData X β ε) := by
        unfold Omega
        rw [Finset.mem_filter, Finset.mem_powerset, LX.retained_eq_univ_of_nonconst (β := β) ε hnc,
          LX.pret_eq_of_nonconst (β := β) ε hnc]
        exact ⟨Finset.subset_univ _, hs0K⟩
      have hπ : ∀ S : Finset (Fin p),
          modelPrior (noiseData X β ε) S = wPrior p S.card / WK n p := by
        intro S
        unfold modelPrior
        rw [LX.pret_eq_of_nonconst (β := β) ε hnc, varpi_eq]
      have hf0pos : 0 < LX.f0 n ε := by unfold LX.f0; positivity
      have hev := evidence_lower hn hnc hB hg0 hmu hfl ε
      rw [bplusF_eq_LX] at hev
      have hlow : cdenF B g0 * (((n : ℝ) + 1) ^ (((suppF β).card : ℝ) / 2))⁻¹ *
          (Real.sqrt n)⁻¹ ≤
          LX.mcB (noiseData X β ε) (LX.bplus (3 * B / 2)) (suppF β) / LX.f0 n ε :=
        le_trans (mul_le_mul (mul_le_mul_of_nonneg_left (hDSr ε) hcden.le) hcν
          (inv_nonneg.mpr hc.le)
          (mul_nonneg hcden.le
            (Real.rpow_pos_of_pos (DS_pos (noiseData X β ε) (suppF β)) _).le)) hev
      have hbound := frD_point hn (noiseData X β ε) hsy (X := X)
        (fun S => LX.Aof_noiseData X β ε S) rfl hV1 hVA (hycen ε).symm hS0 hπ hw0 hB hg0
        hb1 hb2 hf0pos hlow U
      refine hbound.trans (le_of_eq ?_)
      simp only [hH]
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun S _ => ?_
      rw [ite_eq_left hε', ← hf0 ε, ENNReal.ofReal_mul (mul_nonneg hDn (wPrior_nonneg _ _)),
        ENNReal.ofReal_mul hDn]
      ring
    · rw [ite_eq_right hε, ENNReal.ofReal_zero]
      exact zero_le
  -- integrate
  have hsum : ∫⁻ ε, ∑ S ∈ Omega (DX X), ENNReal.ofReal (wPrior p S.card) * H S ε
      ∂(stdGaussPi n) =
      ∑ S ∈ Omega (DX X), ∫⁻ ε, ENNReal.ofReal (wPrior p S.card) * H S ε ∂(stdGaussPi n) :=
    lintegral_finsetSum _ fun S _ => (hHm S).const_mul _
  have heps : ∀ S : Finset (Fin p), ∫⁻ ε, H S ε ∂(stdGaussPi n) =
      ∫⁻ v in Set.Ioi (0 : ℝ), ENNReal.ofReal (igDens (a0 + 1 / 2) LX.bminus v) *
        ∫⁻ θ : S → ℝ, if U S θ v then
          ENNReal.ofReal (slabG n (Aof (DX X) S) v θ) * Qlaw X S θ v Gy else 0 := by
    intro S
    simp only [hH]
    exact (frD_eps_int hV1 (Vᵀ *ᵥ muVec (DX X) β) _ (hK S)).trans
      (frD_ylaw hV1 hV2 (hVA S) hGy_meas (U S) (hU_meas S))
  calc _ ≤ ∫⁻ ε, ENNReal.ofReal (Dn n p (suppF β).card B g0) *
          ∑ S ∈ Omega (DX X), ENNReal.ofReal (wPrior p S.card) * H S ε ∂(stdGaussPi n) :=
        lintegral_mono hpt
    _ = ENNReal.ofReal (Dn n p (suppF β).card B g0) *
          ∑ S ∈ Omega (DX X), ENNReal.ofReal (wPrior p S.card) *
            ∫⁻ ε, H S ε ∂(stdGaussPi n) := by
        rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, hsum]
        congr 1
        exact Finset.sum_congr rfl fun S _ => lintegral_const_mul' _ _ ENNReal.ofReal_ne_top
    _ = _ := by
        congr 1
        exact Finset.sum_congr rfl fun S _ => by rw [heps S]

end SmcBvs.Frame
