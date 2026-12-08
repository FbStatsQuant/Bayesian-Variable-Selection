import SmcBvs.Posterior.ClosedForm

/-!
# Lemma X: the contrast marginal is a probability density in `y_c` ([P1] `lem:num` core)

For `A : Matrix (Fin N) κ ℝ` (the contrast design `X_{c,S} = UᵀX_S`), `a, b > 0`,
`m(y) = (2b)^a Γ(a + N/2) / (π^{N/2} Γ(a)) · D^{-1/2} (2b + Q(y))^{-(a+N/2)}` integrates to `1` over `y ∈ ℝ^N`
(Tonelli on `IG(a,b) ⊗ N(0, nv(G+I)⁻¹) ⊗ N(Aθ, vI)`; `lem_slab_lintegral`, `igDens_integral`).
-/

set_option linter.unusedSectionVars false

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Matrix

namespace SmcBvs.LX

variable {n N : ℕ} {κ : Type*} [Fintype κ] [DecidableEq κ]

/-- The closed form of the contrast marginal. -/
def mgen (n : ℕ) (a b : ℝ) (A : Matrix (Fin N) κ ℝ) (y : Fin N → ℝ) : ℝ :=
  (2 * b) ^ a * Real.Gamma (a + (N : ℝ) / 2) / (Real.pi ^ ((N : ℝ) / 2) * Real.Gamma a)
    * Dfac n A ^ (-(1 : ℝ) / 2) * (2 * b + Qscore n A y) ^ (-(a + (N : ℝ) / 2))

/-- `∫ likG dy = 1`. -/
theorem lintegral_likG (A : Matrix (Fin N) κ ℝ) (θ : κ → ℝ) {v : ℝ} (hv : 0 < v) :
    ∫⁻ y : Fin N → ℝ, ENNReal.ofReal (likG A y v θ) = 1 := by
  have hB : ((v⁻¹ : ℝ) • (1 : Matrix (Fin N) (Fin N) ℝ)).PosDef := by
    have : (1 : Matrix (Fin N) (Fin N) ℝ).PosDef := Matrix.PosDef.one
    exact this.smul (by positivity)
  have h := lintegral_exp_neg_quad_shift hB (A *ᵥ θ)
  have e : ∀ y : Fin N → ℝ, likG A y v θ =
      (2 * Real.pi * v) ^ (-(N : ℝ) / 2) *
        Real.exp (-((y - A *ᵥ θ) ⬝ᵥ ((v⁻¹ : ℝ) • (1 : Matrix (Fin N) (Fin N) ℝ)) *ᵥ (y - A *ᵥ θ) / 2)) := by
    intro y
    unfold likG
    simp only [Fintype.card_fin]
    congr 2
    rw [Matrix.smul_mulVec, Matrix.one_mulVec, dotProduct_smul, smul_eq_mul]
    field_simp
  simp_rw [e]
  have hnn : ∀ y : Fin N → ℝ, 0 ≤ Real.exp (-((y - A *ᵥ θ) ⬝ᵥ ((v⁻¹ : ℝ) • (1 : Matrix (Fin N) (Fin N) ℝ)) *ᵥ (y - A *ᵥ θ) / 2)) := fun y => (Real.exp_pos _).le
  simp_rw [ENNReal.ofReal_mul (by positivity : (0:ℝ) ≤ (2 * Real.pi * v) ^ (-(N : ℝ) / 2))]
  rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, h, ← ENNReal.ofReal_mul (by positivity)]
  rw [Matrix.det_smul, Matrix.det_one, mul_one, Fintype.card_fin]
  have hNk : (v⁻¹) ^ N = v ^ (-(N : ℝ)) := by
    rw [← Real.rpow_natCast, Real.inv_rpow hv.le, ← Real.rpow_neg hv.le]
  have h1 : ((v⁻¹) ^ N) ^ (-(1 : ℝ) / 2) = v ^ ((N : ℝ) / 2) := by
    rw [hNk, ← Real.rpow_mul hv.le]
    congr 1; ring
  rw [h1, Real.mul_rpow (by positivity) hv.le]
  have h2 : (2 * Real.pi) ^ (-(N : ℝ) / 2) * (2 * Real.pi) ^ ((N : ℝ) / 2) = 1 := by
    rw [← Real.rpow_add (by positivity), show -(N : ℝ) / 2 + (N : ℝ) / 2 = 0 by ring, Real.rpow_zero]
  have h3 : v ^ (-(N : ℝ) / 2) * v ^ ((N : ℝ) / 2) = 1 := by
    rw [← Real.rpow_add hv, show -(N : ℝ) / 2 + (N : ℝ) / 2 = 0 by ring, Real.rpow_zero]
  calc ENNReal.ofReal ((2 * Real.pi) ^ (-(N : ℝ) / 2) * v ^ (-(N : ℝ) / 2) *
        ((2 * Real.pi) ^ ((N : ℝ) / 2) * v ^ ((N : ℝ) / 2)))
      = ENNReal.ofReal (((2 * Real.pi) ^ (-(N : ℝ) / 2) * (2 * Real.pi) ^ ((N : ℝ) / 2)) *
        (v ^ (-(N : ℝ) / 2) * v ^ ((N : ℝ) / 2))) := by congr 1; ring
    _ = 1 := by rw [h2, h3]; simp

/-- `∫ slabG dθ = 1`. -/
theorem lintegral_slabG (hn : 1 ≤ n) (A : Matrix (Fin N) κ ℝ) {v : ℝ} (hv : 0 < v) :
    ∫⁻ θ : κ → ℝ, ENNReal.ofReal (slabG n A v θ) = 1 := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  set Nn : ℝ := (n : ℝ) * v with hNn
  have hN : 0 < Nn := mul_pos hn' hv
  have hGpd : (Aᵀ * A + 1).PosDef := posDef_G1 A
  have hdG : 0 < (Aᵀ * A + 1).det := hGpd.det_pos
  set Bm : Matrix κ κ ℝ := (1 / Nn) • (Aᵀ * A + 1) with hB
  have hBpd : Bm.PosDef := hGpd.smul (by positivity)
  have h := lintegral_exp_neg_quad hBpd
  have e : ∀ θ : κ → ℝ, slabG n A v θ =
      ((2 * Real.pi) ^ (-(Fintype.card κ : ℝ) / 2) * Real.sqrt (Aᵀ * A + 1).det
        * Nn ^ (-(Fintype.card κ : ℝ) / 2)) * Real.exp (-(θ ⬝ᵥ Bm *ᵥ θ / 2)) := by
    intro θ
    unfold slabG
    rw [hB, smul_mulVec, dotProduct_smul, smul_eq_mul]
    congr 2
    field_simp
    rw [hNn]; ring
  simp_rw [e]
  simp_rw [ENNReal.ofReal_mul (by positivity : (0:ℝ) ≤ (2 * Real.pi) ^ (-(Fintype.card κ : ℝ) / 2) * Real.sqrt (Aᵀ * A + 1).det
        * Nn ^ (-(Fintype.card κ : ℝ) / 2))]
  rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, h, ← ENNReal.ofReal_mul (by positivity)]
  have hdetB : Bm.det = (Nn⁻¹) ^ Fintype.card κ * (Aᵀ * A + 1).det := by
    rw [hB, Matrix.det_smul, one_div]
  rw [hdetB]
  have := slab_const (k := Fintype.card κ) (tp := 2 * Real.pi) (N := Nn) (dG := (Aᵀ * A + 1).det)
    (dH := (Aᵀ * A + 1).det) (P := 1) (by positivity) hN hdG hdG
  rw [div_self hdG.ne', Real.one_rpow] at this
  calc _ = ENNReal.ofReal 1 := by congr 1; linarith [this]
    _ = 1 := ENNReal.ofReal_one

/-- The `(v, θ)`-integral of `IG(a,b)(v) · slab · lik` is the closed form `mgen`. -/
theorem inner_gen (hn : 1 ≤ n) {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (A : Matrix (Fin N) κ ℝ)
    (y : Fin N → ℝ) :
    ∫⁻ v in Set.Ioi (0 : ℝ), ∫⁻ θ : κ → ℝ,
        ENNReal.ofReal (igDens a b v * (slabG n A v θ * likG A y v θ))
      = ENNReal.ofReal (mgen n a b A y) := by
  have hQ := Qscore_nonneg hn A y
  set Q := Qscore n A y with hQdef
  set β : ℝ := b + Q / 2 with hβ
  have hβpos : 0 < β := by rw [hβ]; positivity
  set ν : ℝ := a + (N : ℝ) / 2 with hν
  have hνpos : 0 < ν := by rw [hν]; positivity
  set C1 : ℝ := b ^ a / Real.Gamma a * (2 * Real.pi) ^ (-(N : ℝ) / 2) * Dfac n A ^ (-(1 : ℝ) / 2)
    * Real.Gamma ν * β ^ (-ν) with hC1
  have hD : 0 < Dfac n A := by
    unfold Dfac; exact div_pos (posDef_Hmat n A).det_pos (posDef_G1 A).det_pos
  have hC1pos : 0 ≤ C1 := by
    have := Real.Gamma_pos_of_pos ha
    have := Real.Gamma_pos_of_pos hνpos
    rw [hC1]; positivity
  have hmg : mgen n a b A y = C1 := by
    unfold mgen
    have := m_const (a := a) (b0 := b) (nn := (N : ℝ)) (Q := Q) (dd := Dfac n A) hb hQ
    rw [hC1, hβ, hν]
    exact this.symm
  have hpt : ∀ v ∈ Set.Ioi (0 : ℝ), ∫⁻ θ : κ → ℝ,
        ENNReal.ofReal (igDens a b v * (slabG n A v θ * likG A y v θ))
      = ENNReal.ofReal C1 * ENNReal.ofReal (igDens ν β v) := by
    intro v hv
    have hv : 0 < v := hv
    have hign : 0 ≤ igDens a b v := igDens_nonneg ha hb.le v
    simp_rw [ENNReal.ofReal_mul hign]
    rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, lem_slab_lintegral hn A y hv,
      ← ENNReal.ofReal_mul hign, ← ENNReal.ofReal_mul hC1pos]
    congr 1
    simp only [Fintype.card_fin]
    have hig : igDens a b v = b ^ a / Real.Gamma a * v ^ (-a - 1) * Real.exp (-b / v) := by
      simp only [igDens, hv, ↓reduceIte]
    have hig2 : igDens ν β v = β ^ ν / Real.Gamma ν * v ^ (-ν - 1) * Real.exp (-β / v) := by
      simp only [igDens, hv, ↓reduceIte]
    have hΓ : Real.Gamma ν ≠ 0 := (Real.Gamma_pos_of_pos hνpos).ne'
    have hbb : β ^ (-ν) * β ^ ν = 1 := by
      rw [← Real.rpow_add hβpos]; simp
    have hv1 : v ^ (-a - 1) * v ^ (-(N : ℝ) / 2) = v ^ (-ν - 1) := by
      rw [← Real.rpow_add hv]; congr 1; rw [hν]; ring
    have hexp : Real.exp (-b / v) * Real.exp (-Q / (2 * v)) = Real.exp (-β / v) := by
      rw [← Real.exp_add]; congr 1; rw [hβ]; field_simp; ring
    rw [hig, hig2, Real.mul_rpow (by positivity) hv.le]
    calc b ^ a / Real.Gamma a * v ^ (-a - 1) * Real.exp (-b / v) *
          ((2 * Real.pi) ^ (-(N : ℝ) / 2) * v ^ (-(N : ℝ) / 2) * Dfac n A ^ (-(1 : ℝ) / 2)
            * Real.exp (-Q / (2 * v)))
        = (b ^ a / Real.Gamma a * (2 * Real.pi) ^ (-(N : ℝ) / 2) * Dfac n A ^ (-(1 : ℝ) / 2))
            * (v ^ (-a - 1) * v ^ (-(N : ℝ) / 2))
            * (Real.exp (-b / v) * Real.exp (-Q / (2 * v))) := by ring
      _ = (b ^ a / Real.Gamma a * (2 * Real.pi) ^ (-(N : ℝ) / 2) * Dfac n A ^ (-(1 : ℝ) / 2))
            * v ^ (-ν - 1) * Real.exp (-β / v) := by rw [hv1, hexp]
      _ = _ := by
        rw [hC1]
        calc _ = (b ^ a / Real.Gamma a * (2 * Real.pi) ^ (-(N : ℝ) / 2) * Dfac n A ^ (-(1 : ℝ) / 2))
              * (Real.Gamma ν / Real.Gamma ν) * (β ^ (-ν) * β ^ ν)
              * v ^ (-ν - 1) * Real.exp (-β / v) := by
                rw [div_self hΓ, hbb]; ring
          _ = _ := by ring
  rw [setLIntegral_congr_fun measurableSet_Ioi hpt, lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  have := igMeasure_Ioi hνpos hβpos
  unfold igMeasure at this
  rw [withDensity_apply _ measurableSet_Ioi] at this
  rw [this, mul_one, hmg]

theorem measurable_integrand (n : ℕ) (a b : ℝ) (A : Matrix (Fin N) κ ℝ) :
    Measurable (fun q : ((Fin N → ℝ) × ℝ) × (κ → ℝ) =>
      igDens a b q.1.2 * (slabG n A q.1.2 q.2 * likG A q.1.1 q.1.2 q.2)) := by
  have h1 : Measurable (fun q : ((Fin N → ℝ) × ℝ) × (κ → ℝ) => igDens a b q.1.2) := by
    unfold igDens
    refine Measurable.ite ?_ (by fun_prop) measurable_const
    exact measurableSet_lt measurable_const (by fun_prop)
  have h2 : Measurable (fun q : ((Fin N → ℝ) × ℝ) × (κ → ℝ) => slabG n A q.1.2 q.2) := by
    unfold slabG dotProduct Matrix.mulVec
    fun_prop
  have h3 : Measurable (fun q : ((Fin N → ℝ) × ℝ) × (κ → ℝ) => likG A q.1.1 q.1.2 q.2) := by
    unfold likG dotProduct Matrix.mulVec
    fun_prop
  exact h1.mul (h2.mul h3)

/-- **The contrast marginal is a probability density**: `∫ m(y) dy = 1`. -/
theorem lintegral_mgen (hn : 1 ≤ n) {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (A : Matrix (Fin N) κ ℝ) :
    ∫⁻ y : Fin N → ℝ, ENNReal.ofReal (mgen n a b A y) = 1 := by
  set F : (Fin N → ℝ) → ℝ → (κ → ℝ) → ℝ≥0∞ := fun y v θ =>
    ENNReal.ofReal (igDens a b v * (slabG n A v θ * likG A y v θ)) with hF
  have hmeasR := measurable_integrand n a b A
  have hmeas : Measurable (fun q : ((Fin N → ℝ) × ℝ) × (κ → ℝ) => F q.1.1 q.1.2 q.2) :=
    hmeasR.ennreal_ofReal
  have step1 : ∀ y, ENNReal.ofReal (mgen n a b A y) =
      ∫⁻ v in Set.Ioi (0 : ℝ), ∫⁻ θ : κ → ℝ, F y v θ := fun y => (inner_gen hn ha hb A y).symm
  simp_rw [step1]
  have hG : Measurable (fun q : (Fin N → ℝ) × ℝ => ∫⁻ θ : κ → ℝ, F q.1 q.2 θ) :=
    hmeas.lintegral_prod_right'
  rw [lintegral_lintegral_swap (hG.aemeasurable)]
  have step2 : ∀ v ∈ Set.Ioi (0 : ℝ), ∫⁻ y : Fin N → ℝ, ∫⁻ θ : κ → ℝ, F y v θ
      = ENNReal.ofReal (igDens a b v) := by
    intro v hv
    have hv : 0 < v := hv
    have hmv : Measurable (fun q : (Fin N → ℝ) × (κ → ℝ) => F q.1 v q.2) :=
      hmeas.comp (by fun_prop : Measurable (fun q : (Fin N → ℝ) × (κ → ℝ) => ((q.1, v), q.2)))
    rw [lintegral_lintegral_swap hmv.aemeasurable]
    have hign : 0 ≤ igDens a b v := igDens_nonneg ha hb.le v
    have e1 : ∀ θ : κ → ℝ, ∫⁻ y : Fin N → ℝ, F y v θ
        = ENNReal.ofReal (igDens a b v * slabG n A v θ) := by
      intro θ
      simp only [hF]
      have : ∀ y : Fin N → ℝ, igDens a b v * (slabG n A v θ * likG A y v θ)
          = (igDens a b v * slabG n A v θ) * likG A y v θ := fun y => by ring
      simp_rw [this]
      have hnn : 0 ≤ igDens a b v * slabG n A v θ := mul_nonneg hign (slabG_nonneg n A hv θ)
      simp_rw [ENNReal.ofReal_mul hnn]
      rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, lintegral_likG A θ hv, mul_one]
    simp_rw [e1]
    simp_rw [ENNReal.ofReal_mul hign]
    rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, lintegral_slabG hn A hv, mul_one]
  rw [setLIntegral_congr_fun measurableSet_Ioi step2]
  have := igMeasure_Ioi ha hb
  unfold igMeasure at this
  rw [withDensity_apply _ measurableSet_Ioi] at this
  exact this

end SmcBvs.LX
