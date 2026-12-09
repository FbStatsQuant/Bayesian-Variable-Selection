import SmcBvs.Scale.Basic
import SmcBvs.Hellinger.Reduction

/-!
# L-SCALE items 2–3: invariance of the Hellinger distance under `y ↦ a + c y` (Theorem 1 only)

Moved verbatim from `Scale/Basic.lean` (SHORT cleanup, T2 handoff item 17): `phi_affine`, `map_volume_affine`,
`hellinger_affine`, `betaOrig_affineY`, `sigma2Orig_affineY`, `fittedMean_affineY`, `dH_affine`. Only Theorem 1
(`ThmD/Proof.lean`) uses them; Theorem 2 imports `Scale/Basic` (posterior invariance, law of the reduced data) but
not this file, nor `Hellinger/Reduction`. Names unchanged.
-/

noncomputable section
open MeasureTheory ProbabilityTheory Real
namespace SmcBvs

/-! ### From `Scale/Basic.lean` -/

section
open MeasureTheory ProbabilityTheory Real
lemma phi_affine {c : ℝ} (hc : 0 < c) (a m s u : ℝ) :
    phi (a + c * m) (c ^ 2 * s) (a + c * u) = c⁻¹ * phi m s u := by
  by_cases hs : 0 < s
  · rw [phi_eq (by positivity), phi_eq hs]
    have h1 : Real.sqrt (2 * Real.pi * (c ^ 2 * s)) = c * Real.sqrt (2 * Real.pi * s) := by
      rw [show 2 * Real.pi * (c ^ 2 * s) = c ^ 2 * (2 * Real.pi * s) by ring,
        Real.sqrt_mul (by positivity), Real.sqrt_sq hc.le]
    have h2 : -(a + c * u - (a + c * m)) ^ 2 / (2 * (c ^ 2 * s)) = -(u - m) ^ 2 / (2 * s) := by
      field_simp; ring
    rw [h1, h2, mul_inv]; ring
  · have : c ^ 2 * s ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by positivity) (not_lt.1 hs)
    rw [phi_of_nonpos this, phi_of_nonpos (not_lt.1 hs)]; simp

lemma map_volume_affine {c : ℝ} (hc : 0 < c) (a : ℝ) :
    Measure.map (fun y : ℝ => a + c * y) volume = ENNReal.ofReal c⁻¹ • volume := by
  have h1 : (fun y : ℝ => a + c * y) = (a + ·) ∘ (c * ·) := rfl
  rw [h1, ← Measure.map_map (measurable_const_add a) (measurable_const_mul c),
    Real.map_volume_mul_left hc.ne', Measure.map_smul]
  · rw [map_add_left_eq_self, abs_of_pos (inv_pos.2 hc)]
  · exact (measurable_const_add a).aemeasurable

/-- Affine invariance of the Hellinger distance (B0.1 / `L-SCALE.md` item 3). -/
theorem hellinger_affine {q : ℕ} (Px : Measure (Fin q → ℝ)) [IsProbabilityMeasure Px]
    (m₁ m₂ : (Fin q → ℝ) → ℝ) (v₁ v₂ a c : ℝ) (hc : 0 < c) :
    hellinger Px (fun x => a + c * m₁ x) (c ^ 2 * v₁) (fun x => a + c * m₂ x) (c ^ 2 * v₂)
      = hellinger Px m₁ v₁ m₂ v₂ := by
  unfold hellinger
  congr 3
  set μ := Px.prod (volume : Measure ℝ) with hμ
  set G : (Fin q → ℝ) × ℝ → ENNReal := fun z =>
    ENNReal.ofReal (Real.sqrt (phi (a + c * m₁ z.1) (c ^ 2 * v₁) z.2 * phi (a + c * m₂ z.1) (c ^ 2 * v₂) z.2)) with hG
  set G₀ : (Fin q → ℝ) × ℝ → ENNReal := fun z =>
    ENNReal.ofReal (Real.sqrt (phi (m₁ z.1) v₁ z.2 * phi (m₂ z.1) v₂ z.2)) with hG₀
  let e : ℝ ≃ᵐ ℝ := (Homeomorph.mulLeft₀ c hc.ne').toMeasurableEquiv.trans (MeasurableEquiv.addLeft a)
  let Φ : (Fin q → ℝ) × ℝ ≃ᵐ (Fin q → ℝ) × ℝ := MeasurableEquiv.prodCongr (MeasurableEquiv.refl _) e
  have hΦ : (Φ : (Fin q → ℝ) × ℝ → _) = Prod.map id (fun y : ℝ => a + c * y) := rfl
  have hmap : μ.map Φ = ENNReal.ofReal c⁻¹ • μ := by
    have hm : Measurable fun y : ℝ => a + c * y := (measurable_const_mul c).const_add a
    have := Measure.map_prod_map Px (volume : Measure ℝ) measurable_id hm
    rw [hΦ, hμ, ← this, Measure.map_id, map_volume_affine hc a, Measure.prod_smul_right]
  have hGΦ : ∀ z, G (Φ z) = ENNReal.ofReal c⁻¹ * G₀ z := by
    rintro ⟨x, u⟩
    have hz : Φ (x, u) = (x, a + c * u) := rfl
    rw [hz, hG, hG₀]
    simp only []
    rw [phi_affine hc, phi_affine hc]
    rw [show c⁻¹ * phi (m₁ x) v₁ u * (c⁻¹ * phi (m₂ x) v₂ u)
        = c⁻¹ ^ 2 * (phi (m₁ x) v₁ u * phi (m₂ x) v₂ u) by ring,
      Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq (inv_pos.2 hc).le,
      ENNReal.ofReal_mul (inv_pos.2 hc).le]
  have key : ∫⁻ z, G z ∂μ = ∫⁻ z, G₀ z ∂μ := by
    have h0 : ENNReal.ofReal c⁻¹ ≠ 0 := by simpa using hc
    refine (ENNReal.mul_right_inj h0 ENNReal.ofReal_ne_top).1 ?_
    calc ENNReal.ofReal c⁻¹ * ∫⁻ z, G z ∂μ = ∫⁻ z, G z ∂(ENNReal.ofReal c⁻¹ • μ) := by
          rw [lintegral_smul_measure, smul_eq_mul]
      _ = ∫⁻ z, G z ∂(μ.map Φ) := by rw [hmap]
      _ = ∫⁻ z, G (Φ z) ∂μ := lintegral_map_equiv G Φ
      _ = ∫⁻ z, ENNReal.ofReal c⁻¹ * G₀ z ∂μ := lintegral_congr hGΦ
      _ = ENNReal.ofReal c⁻¹ * ∫⁻ z, G₀ z ∂μ := lintegral_const_mul' _ _ ENNReal.ofReal_ne_top
  rw [key]


section Posterior
variable {n p : ℕ}
/-- **L-SCALE item 2** (`b(σθ) = σ b(θ)`, original-unit coefficients). -/
lemma betaOrig_affineY (hn : n ≠ 0) {c : ℝ} (hc : 0 < c) (a : ℝ) (D : Data n p) (S : Finset (Fin p))
    (θ : S → ℝ) (j : Fin p) : betaOrig (affineY a c D) S θ j = c * betaOrig D S θ j := by
  unfold betaOrig
  rw [sy_affineY hn hc, dcol_affineY]
  split_ifs <;> ring

lemma sigma2Orig_affineY (hn : n ≠ 0) {c : ℝ} (hc : 0 < c) (a : ℝ) (D : Data n p) (v : ℝ) :
    sigma2Orig (affineY a c D) v = c ^ 2 * sigma2Orig D v := by
  unfold sigma2Orig
  rw [sy_affineY hn hc]; ring

/-- **L-SCALE item 2** (plug-in intercepts transform affinely: `â(σθ; y) = a + σ â(θ; ỹ)`,
in the form of the whole fitted mean `ȳ + (x - x̄)ᵀβ`). -/
lemma fittedMean_affineY (hn : n ≠ 0) {c : ℝ} (hc : 0 < c) (a : ℝ) (D : Data n p) (S : Finset (Fin p))
    (θ : S → ℝ) (x : Fin p → ℝ) :
    fittedMean (affineY a c D) S θ x = a + c * fittedMean D S θ x := by
  unfold fittedMean
  rw [ybar_affineY hn]
  simp_rw [xbar_affineY, betaOrig_affineY hn hc]
  rw [mul_add, Finset.mul_sum]
  rw [add_assoc]
  congr 2
  exact Finset.sum_congr rfl fun j _ => by ring

end Posterior

section Truth
variable (T : TruthSeq) (a c : ℕ → ℝ) (n : ℕ)
/-- **L-SCALE item 3 (distance), draw by draw.** `d_H(f^{y}_{T_σ(S,θ,v)}, f*) = d_H(f^{ỹ}_{S,θ,v}, f̃*)`: with
`D = affineY (a n) (c n) D̃` (that is `y = a + c ỹ`), the draw `(S, θ, v)` of the (common) posterior has the same
`d_H` to the truth `T` at `D` as to the reduced truth `T.affine a c` at `D̃`. -/
theorem dH_affine (hn : n ≠ 0) (hc : 0 < c n) (D : Data n (T.p n)) (S : Finset (Fin (T.p n)))
    (θ : S → ℝ) (v : ℝ) :
    dH T n (affineY (a n) (c n) D) S θ v = dH (T.affine a c) n D S θ v := by
  unfold dH
  have h1 : fittedMean (affineY (a n) (c n) D) S θ = fun x => a n + c n * fittedMean D S θ x :=
    funext fun x => fittedMean_affineY hn hc _ D S θ x
  have h2 : T.trueMean n = fun x => a n + c n * (T.affine a c).trueMean n x :=
    funext fun x => trueMean_affine T a c n hc.ne' x
  have h3 : T.σ n ^ 2 = c n ^ 2 * (T.affine a c).σ n ^ 2 := by
    unfold TruthSeq.affine; simp only []; field_simp
  rw [h1, h2, h3, sigma2Orig_affineY hn hc]
  exact hellinger_affine (T.Px n) _ _ _ _ _ _ hc

end Truth

end
end SmcBvs
