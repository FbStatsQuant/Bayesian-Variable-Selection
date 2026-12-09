import Mathlib
import SmcBvs.Probability.Gaussian

/-!
# Corollary 2G, Part II: the `χ²_d` Lebesgue density and Gaussian orthogonal projections

Tools for `A4_cor2g_part2.tex` (`lemDens` l.209–228, `lemLow` l.233–254, Step 2a of the (FJ) Fourier bound):

1. `chiSqPdf d` — the explicit `χ²_d` density, with `chiSqPdf_nonneg`, `chiSqPdf_measurable`, `chiSqPdf_pos`,
   `integral_chiSqPdf_mul_exp` (its mgf `(1 - 2u)^{-d/2}`), `lintegral_chiSqPdf_eq_one`.
2. `stdGaussPi_map_sqNorm_eq_withDensity` — `‖g‖² ∼ χ²_d` for `g ∼ N(0, I_d)`, `d ≥ 1`, as an equality of laws with
   `volume.withDensity (ofReal ∘ chiSqPdf d)`. Route: the two laws have the same mgf on `(-∞, 1/2)`
   (`chiSqMgf_dotProduct_self`, `integral_chiSqPdf_mul_exp`); `measure_eq_of_mgf_eq_Iio` (analytic continuation of the
   complex mgf from the real half-line to the imaginary axis, then `Measure.ext_of_charFun`) identifies them.
3. Projections: `stdGaussPi_map_transpose_mulVec` (`Qᵀ g ∼ N(0, I_d)` when `Qᵀ Q = 1`),
   `stdGaussPi_map_sqNorm_transpose_mulVec`, `stdGaussPi_map_sqNorm_mulVec` (`‖P g‖² ∼ χ²_d` when `P Pᵀ = 1`).
4. Independent orthogonal blocks: `stdGaussPi_map_pair` (`(Q₁ g, Q₂ g) ∼ N(0, I_{d₁}) ⊗ N(0, I_{d₂})` when
   `Q₁ Q₁ᵀ = 1`, `Q₂ Q₂ᵀ = 1`, `Q₁ Q₂ᵀ = 0`) and `lintegral_stdGaussPi_pair_sqNorm` (the Fubini/density form).
5. Ratio helpers: `chiSqPdf_eq_mul_rpow_mul_exp`, `chiSqPdf_div`, `chiSqPdf_eq_at_dim`.

Everything is proved; no hypotheses beyond those stated.
-/

noncomputable section
open scoped BigOperators ENNReal Matrix Topology
open MeasureTheory ProbabilityTheory Real Set Matrix Filter

namespace SmcBvs
namespace Cor2G

/-! ### 1. The `χ²_d` density -/

/-- The Lebesgue density of `χ²_d`: `x^{d/2-1} e^{-x/2} / (2^{d/2} Γ(d/2))` on `x > 0`, and `0` otherwise. -/
def chiSqPdf (d : ℕ) (x : ℝ) : ℝ :=
  if 0 < x then (2 ^ ((d : ℝ) / 2) * Real.Gamma ((d : ℝ) / 2))⁻¹ * x ^ ((d : ℝ) / 2 - 1) * Real.exp (-x / 2)
  else 0

lemma chiSqPdf_of_pos (d : ℕ) {x : ℝ} (hx : 0 < x) :
    chiSqPdf d x =
      (2 ^ ((d : ℝ) / 2) * Real.Gamma ((d : ℝ) / 2))⁻¹ * x ^ ((d : ℝ) / 2 - 1) * Real.exp (-x / 2) :=
  if_pos hx

lemma chiSqPdf_of_nonpos (d : ℕ) {x : ℝ} (hx : x ≤ 0) : chiSqPdf d x = 0 :=
  if_neg (not_lt.mpr hx)

lemma half_dim_pos {d : ℕ} (hd : 1 ≤ d) : (0 : ℝ) < (d : ℝ) / 2 := by
  have : (1 : ℝ) ≤ d := by exact_mod_cast hd
  linarith

/-- The normalising constant `(2^{d/2} Γ(d/2))⁻¹` is positive for `d ≥ 1`. -/
lemma chiSqConst_pos {d : ℕ} (hd : 1 ≤ d) :
    0 < (2 ^ ((d : ℝ) / 2) * Real.Gamma ((d : ℝ) / 2))⁻¹ := by
  have h1 : (0 : ℝ) < 2 ^ ((d : ℝ) / 2) := Real.rpow_pos_of_pos two_pos _
  have h2 : 0 < Real.Gamma ((d : ℝ) / 2) := Real.Gamma_pos_of_pos (half_dim_pos hd)
  exact inv_pos.mpr (mul_pos h1 h2)

theorem chiSqPdf_nonneg (d : ℕ) (x : ℝ) : 0 ≤ chiSqPdf d x := by
  unfold chiSqPdf
  split_ifs with h
  · have hG : 0 ≤ Real.Gamma ((d : ℝ) / 2) := Real.Gamma_nonneg_of_nonneg (by positivity)
    have h2 : (0 : ℝ) ≤ 2 ^ ((d : ℝ) / 2) := Real.rpow_nonneg (by norm_num) _
    exact mul_nonneg (mul_nonneg (inv_nonneg.mpr (mul_nonneg h2 hG)) (Real.rpow_nonneg h.le _))
      (Real.exp_pos _).le
  · exact le_rfl

theorem chiSqPdf_pos {d : ℕ} (hd : 1 ≤ d) {x : ℝ} (hx : 0 < x) : 0 < chiSqPdf d x := by
  rw [chiSqPdf_of_pos d hx]
  exact mul_pos (mul_pos (chiSqConst_pos hd) (Real.rpow_pos_of_pos hx _)) (Real.exp_pos _)

theorem chiSqPdf_measurable (d : ℕ) : Measurable (chiSqPdf d) := by
  unfold chiSqPdf
  refine Measurable.ite measurableSet_Ioi ?_ measurable_const
  fun_prop

/-- The `χ²_d` mgf in density form: `∫ f_d(x) e^{ux} dx = (1 - 2u)^{-d/2}` for `u < 1/2`. -/
theorem integral_chiSqPdf_mul_exp {d : ℕ} (hd : 1 ≤ d) {u : ℝ} (hu : u < 1 / 2) :
    ∫ x, chiSqPdf d x * Real.exp (u * x) = (1 - 2 * u) ^ (-(d : ℝ) / 2) := by
  have ha := half_dim_pos hd
  have hz : ∀ x ∈ (Ioi (0 : ℝ))ᶜ, chiSqPdf d x * Real.exp (u * x) = 0 := by
    intro x hx
    have hx' : ¬ (0 < x) := hx
    rw [chiSqPdf_of_nonpos d (not_lt.mp hx'), zero_mul]
  rw [← setIntegral_eq_integral_of_forall_compl_eq_zero hz]
  have e2 : ∀ x ∈ Ioi (0 : ℝ), chiSqPdf d x * Real.exp (u * x)
      = (2 ^ ((d : ℝ) / 2) * Real.Gamma ((d : ℝ) / 2))⁻¹ *
          (x ^ ((d : ℝ) / 2 - 1) * Real.exp (-((1 / 2 - u) * x))) := by
    intro x hx
    rw [chiSqPdf_of_pos d hx]
    have : Real.exp (-x / 2) * Real.exp (u * x) = Real.exp (-((1 / 2 - u) * x)) := by
      rw [← Real.exp_add]; congr 1; ring
    rw [← this]; ring
  have hr : (0 : ℝ) < 1 / 2 - u := by linarith
  have hr2 : (0 : ℝ) < 1 - 2 * u := by linarith
  rw [setIntegral_congr_fun measurableSet_Ioi e2, integral_const_mul,
    Real.integral_rpow_mul_exp_neg_mul_Ioi ha hr]
  have h1 : (1 / (1 / 2 - u)) = 2 * (1 - 2 * u)⁻¹ := by
    rw [show (1 / 2 - u) = (1 - 2 * u) / 2 by ring, one_div_div, div_eq_mul_inv]
  rw [h1, Real.mul_rpow (by norm_num) (inv_nonneg.mpr hr2.le), Real.inv_rpow hr2.le,
    ← Real.rpow_neg hr2.le]
  have hG := (Real.Gamma_pos_of_pos ha).ne'
  have h2 : (2 : ℝ) ^ ((d : ℝ) / 2) ≠ 0 := (Real.rpow_pos_of_pos two_pos _).ne'
  rw [show -(d : ℝ) / 2 = -((d : ℝ) / 2) by ring]
  have e3 : (2 ^ ((d : ℝ) / 2) * Real.Gamma ((d : ℝ) / 2))⁻¹ *
      (2 ^ ((d : ℝ) / 2) * (1 - 2 * u) ^ (-((d : ℝ) / 2)) * Real.Gamma ((d : ℝ) / 2))
      = (1 - 2 * u) ^ (-((d : ℝ) / 2)) *
        ((2 ^ ((d : ℝ) / 2) * Real.Gamma ((d : ℝ) / 2))⁻¹ * (2 ^ ((d : ℝ) / 2) * Real.Gamma ((d : ℝ) / 2))) := by
    ring
  rw [e3, inv_mul_cancel₀ (mul_ne_zero h2 hG), mul_one]

theorem integral_chiSqPdf {d : ℕ} (hd : 1 ≤ d) : ∫ x, chiSqPdf d x = 1 := by
  have := integral_chiSqPdf_mul_exp hd (u := 0) (by norm_num)
  simpa using this

theorem integrable_chiSqPdf {d : ℕ} (hd : 1 ≤ d) : Integrable (chiSqPdf d) :=
  Integrable.of_integral_ne_zero (by rw [integral_chiSqPdf hd]; norm_num)

theorem lintegral_chiSqPdf_eq_one {d : ℕ} (hd : 1 ≤ d) :
    ∫⁻ x, ENNReal.ofReal (chiSqPdf d x) = 1 := by
  rw [← ofReal_integral_eq_lintegral_ofReal (integrable_chiSqPdf hd) (ae_of_all _ (chiSqPdf_nonneg d)),
    integral_chiSqPdf hd, ENNReal.ofReal_one]

theorem isProbabilityMeasure_chiSq {d : ℕ} (hd : 1 ≤ d) :
    IsProbabilityMeasure (volume.withDensity (fun x => ENNReal.ofReal (chiSqPdf d x))) :=
  ⟨by rw [withDensity_apply _ MeasurableSet.univ, Measure.restrict_univ, lintegral_chiSqPdf_eq_one hd]⟩

/-- The mgf of the `χ²_d` law `volume.withDensity (ofReal ∘ chiSqPdf d)`. -/
theorem mgf_chiSq_withDensity {d : ℕ} (hd : 1 ≤ d) {u : ℝ} (hu : u < 1 / 2) :
    mgf id (volume.withDensity (fun x => ENNReal.ofReal (chiSqPdf d x))) u
      = (1 - 2 * u) ^ (-(d : ℝ) / 2) := by
  unfold mgf
  rw [integral_withDensity_eq_integral_toReal_smul (chiSqPdf_measurable d).ennreal_ofReal
    (ae_of_all _ (fun _ => ENNReal.ofReal_lt_top))]
  have e1 : ∀ x, (ENNReal.ofReal (chiSqPdf d x)).toReal • Real.exp (u * id x)
      = chiSqPdf d x * Real.exp (u * x) := by
    intro x
    rw [ENNReal.toReal_ofReal (chiSqPdf_nonneg d x), smul_eq_mul, id_eq]
  simp_rw [e1]
  exact integral_chiSqPdf_mul_exp hd hu

theorem integrable_exp_mul_chiSq {d : ℕ} (hd : 1 ≤ d) {u : ℝ} (hu : u < 1 / 2) :
    Integrable (fun x => Real.exp (u * x)) (volume.withDensity (fun x => ENNReal.ofReal (chiSqPdf d x))) := by
  apply Integrable.of_integral_ne_zero
  have h := mgf_chiSq_withDensity hd hu
  unfold mgf at h
  have : 0 < (1 - 2 * u) ^ (-(d : ℝ) / 2) := Real.rpow_pos_of_pos (by linarith) _
  simp only [id_eq] at h
  rw [h]; exact this.ne'

/-! ### 2. Uniqueness from the mgf on a half-line, and `‖g‖² ∼ χ²_d` -/

/-- Two probability measures on `ℝ` whose mgfs are finite and agree on `(-∞, a)`, `a > 0`, are equal. -/
theorem measure_eq_of_mgf_eq_Iio {μ ν : Measure ℝ} [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
    {a : ℝ} (ha : 0 < a)
    (hμ : ∀ u, u < a → Integrable (fun x => Real.exp (u * x)) μ)
    (hν : ∀ u, u < a → Integrable (fun x => Real.exp (u * x)) ν)
    (h : ∀ u, u < a → mgf id μ u = mgf id ν u) : μ = ν := by
  have hIμ : Iio a ⊆ interior (integrableExpSet id μ) :=
    interior_maximal (fun u hu => hμ u hu) isOpen_Iio
  have hIν : Iio a ⊆ interior (integrableExpSet id ν) :=
    interior_maximal (fun u hu => hν u hu) isOpen_Iio
  have hX : AnalyticOnNhd ℂ (complexMGF id μ) {z : ℂ | z.re < a} :=
    analyticOnNhd_complexMGF.mono (fun z hz => hIμ hz)
  have hY : AnalyticOnNhd ℂ (complexMGF id ν) {z : ℂ | z.re < a} :=
    analyticOnNhd_complexMGF.mono (fun z hz => hIν hz)
  have hS : IsPreconnected {z : ℂ | z.re < a} := (convex_halfSpace_re_lt a).isPreconnected
  have h0 : ((0 : ℝ) : ℂ) ∈ {z : ℂ | z.re < a} := by
    show ((0 : ℝ) : ℂ).re < a
    simpa using ha
  have hfreq : ∃ᶠ z in 𝓝[≠] ((0 : ℝ) : ℂ), complexMGF id μ z = complexMGF id ν z := by
    have h_real : ∃ᶠ (x : ℝ) in 𝓝[≠] (0 : ℝ), complexMGF id μ x = complexMGF id ν x := by
      have hev : ∀ᶠ x : ℝ in 𝓝[≠] (0 : ℝ), x < a := nhdsWithin_le_nhds (Iio_mem_nhds ha)
      refine (hev.mono fun x hx => ?_).frequently
      rw [complexMGF_ofReal, complexMGF_ofReal, h x hx]
    rw [frequently_iff_seq_forall] at h_real ⊢
    obtain ⟨xs, hx_tendsto, hx_eq⟩ := h_real
    refine ⟨fun n ↦ xs n, ?_, fun n ↦ ?_⟩
    · rw [tendsto_nhdsWithin_iff] at hx_tendsto ⊢
      constructor
      · rw [tendsto_ofReal_iff]
        exact hx_tendsto.1
      · simpa using hx_tendsto.2
    · simp [hx_eq]
  have heq := AnalyticOnNhd.eqOn_of_preconnected_of_frequently_eq hX hY hS h0 hfreq
  apply Measure.ext_of_charFun
  funext t
  rw [← complexMGF_id_mul_I, ← complexMGF_id_mul_I]
  exact heq (show ((t : ℂ) * Complex.I).re < a by simpa using ha)

/-- **`‖g‖² ∼ χ²_d`** for `g ∼ N(0, I_d)`, `d ≥ 1`: the law of `∑ gᵢ²` is `volume.withDensity (ofReal ∘ chiSqPdf d)`. -/
theorem stdGaussPi_map_sqNorm_eq_withDensity (d : ℕ) (hd : 1 ≤ d) :
    (stdGaussPi d).map (fun g : Fin d → ℝ => ∑ i : Fin d, (g i) ^ 2) =
      volume.withDensity (fun x => ENNReal.ofReal (chiSqPdf d x)) := by
  have hsq : (fun g : Fin d → ℝ => ∑ i : Fin d, (g i) ^ 2) = fun z => z ⬝ᵥ z := by
    funext g; simp [dotProduct, sq]
  have hmeas : Measurable (fun z : Fin d → ℝ => z ⬝ᵥ z) := by
    rw [← hsq]; fun_prop
  have hX := chiSqMgf_dotProduct_self d
  haveI : IsProbabilityMeasure ((stdGaussPi d).map (fun z : Fin d → ℝ => z ⬝ᵥ z)) :=
    ⟨by rw [Measure.map_apply hmeas MeasurableSet.univ]; simp⟩
  haveI := isProbabilityMeasure_chiSq hd
  rw [hsq]
  refine measure_eq_of_mgf_eq_Iio (a := 1 / 2) (by norm_num) ?_ ?_ ?_
  · intro u hu
    rw [integrable_map_measure (by fun_prop) hmeas.aemeasurable]
    exact hX.integrable hu
  · intro u hu
    exact integrable_exp_mul_chiSq hd hu
  · intro u hu
    rw [mgf_id_map hmeas.aemeasurable, hX u hu, mgf_chiSq_withDensity hd hu]

/-! ### 3. Orthogonal projections -/

/-- `Qᵀ g ∼ N(0, I_d)` for `g ∼ N(0, I_n)` when `Q` (`n × d`) has orthonormal columns. -/
theorem stdGaussPi_map_transpose_mulVec {n d : ℕ} {Q : Matrix (Fin n) (Fin d) ℝ} (hQ : Qᵀ * Q = 1) :
    (stdGaussPi n).map (fun g => Qᵀ *ᵥ g) = stdGaussPi d :=
  stdGaussPi_map_mulVec_of_mul_transpose (V := Qᵀ) (by rw [Matrix.transpose_transpose]; exact hQ)

/-- `‖P g‖² ∼ χ²_d` for `g ∼ N(0, I_n)` when `P` (`d × n`, `d ≥ 1`) has orthonormal rows. -/
theorem stdGaussPi_map_sqNorm_mulVec {n d : ℕ} (hd : 1 ≤ d) {P : Matrix (Fin d) (Fin n) ℝ}
    (hP : P * Pᵀ = 1) :
    (stdGaussPi n).map (fun g => ∑ a : Fin d, (P *ᵥ g) a ^ 2) =
      volume.withDensity (fun x => ENNReal.ofReal (chiSqPdf d x)) := by
  have e : (fun g : Fin n → ℝ => ∑ a : Fin d, (P *ᵥ g) a ^ 2)
      = (fun v : Fin d → ℝ => ∑ a : Fin d, v a ^ 2) ∘ (fun g => P *ᵥ g) := rfl
  rw [e, ← Measure.map_map (by fun_prop) (by fun_prop), stdGaussPi_map_mulVec_of_mul_transpose hP]
  exact stdGaussPi_map_sqNorm_eq_withDensity d hd

/-- `‖Qᵀ g‖² ∼ χ²_d` for `g ∼ N(0, I_n)` when `Q` (`n × d`, `d ≥ 1`) has orthonormal columns. -/
theorem stdGaussPi_map_sqNorm_transpose_mulVec {n d : ℕ} (hd : 1 ≤ d) {Q : Matrix (Fin n) (Fin d) ℝ}
    (hQ : Qᵀ * Q = 1) :
    (stdGaussPi n).map (fun g => ∑ a : Fin d, (Qᵀ *ᵥ g) a ^ 2) =
      volume.withDensity (fun x => ENNReal.ofReal (chiSqPdf d x)) :=
  stdGaussPi_map_sqNorm_mulVec hd (P := Qᵀ) (by rw [Matrix.transpose_transpose]; exact hQ)

/-! ### 4. Independent orthogonal blocks -/

/-- Stack a `d₁ × n` and a `d₂ × n` block into a `(d₁ + d₂) × n` matrix. -/
def stackRows {d₁ d₂ n : ℕ} (Q₁ : Matrix (Fin d₁) (Fin n) ℝ) (Q₂ : Matrix (Fin d₂) (Fin n) ℝ) :
    Matrix (Fin (d₁ + d₂)) (Fin n) ℝ :=
  Matrix.of fun i => Fin.addCases (motive := fun _ => Fin n → ℝ) (fun a => Q₁ a) (fun b => Q₂ b) i

section Stack

variable {d₁ d₂ n : ℕ} {Q₁ : Matrix (Fin d₁) (Fin n) ℝ} {Q₂ : Matrix (Fin d₂) (Fin n) ℝ}

@[simp] lemma stackRows_castAdd (a : Fin d₁) : stackRows Q₁ Q₂ (Fin.castAdd d₂ a) = Q₁ a := by
  funext j; simp [stackRows]

@[simp] lemma stackRows_natAdd (b : Fin d₂) : stackRows Q₁ Q₂ (Fin.natAdd d₁ b) = Q₂ b := by
  funext j; simp [stackRows]

lemma stackRows_mul_transpose (h₁ : Q₁ * Q₁ᵀ = 1) (h₂ : Q₂ * Q₂ᵀ = 1) (h₁₂ : Q₁ * Q₂ᵀ = 0) :
    stackRows Q₁ Q₂ * (stackRows Q₁ Q₂)ᵀ = 1 := by
  have h₂₁ : Q₂ * Q₁ᵀ = 0 := by
    have := congrArg Matrix.transpose h₁₂
    rwa [Matrix.transpose_mul, Matrix.transpose_transpose, Matrix.transpose_zero] at this
  ext i k
  rw [Matrix.mul_apply]
  induction i using Fin.addCases with
  | left a =>
    induction k using Fin.addCases with
    | left a' =>
      have hh := congrFun (congrFun h₁ a) a'
      rw [Matrix.mul_apply] at hh
      simp only [Matrix.transpose_apply] at hh
      simp only [Matrix.transpose_apply, stackRows_castAdd]
      rw [hh]
      simp [Matrix.one_apply, Fin.ext_iff]
    | right b' =>
      have hh := congrFun (congrFun h₁₂ a) b'
      rw [Matrix.mul_apply] at hh
      simp only [Matrix.transpose_apply] at hh
      simp only [Matrix.transpose_apply, stackRows_castAdd, stackRows_natAdd]
      rw [hh, Matrix.one_apply_ne]
      · simp
      · intro h
        have hv := congrArg Fin.val h
        simp only [Fin.coe_castAdd, Fin.coe_natAdd] at hv
        have := a.isLt
        omega
  | right b =>
    induction k using Fin.addCases with
    | left a' =>
      have hh := congrFun (congrFun h₂₁ b) a'
      rw [Matrix.mul_apply] at hh
      simp only [Matrix.transpose_apply] at hh
      simp only [Matrix.transpose_apply, stackRows_castAdd, stackRows_natAdd]
      rw [hh, Matrix.one_apply_ne]
      · simp
      · intro h
        have hv := congrArg Fin.val h
        simp only [Fin.coe_castAdd, Fin.coe_natAdd] at hv
        have := a'.isLt
        omega
    | right b' =>
      have hh := congrFun (congrFun h₂ b) b'
      rw [Matrix.mul_apply] at hh
      simp only [Matrix.transpose_apply] at hh
      simp only [Matrix.transpose_apply, stackRows_natAdd]
      rw [hh]
      simp [Matrix.one_apply, Fin.ext_iff]

end Stack

/-- Split a vector on `Fin (d₁ + d₂)` into its first `d₁` and last `d₂` coordinates. -/
def splitFin (d₁ d₂ : ℕ) (v : Fin (d₁ + d₂) → ℝ) : (Fin d₁ → ℝ) × (Fin d₂ → ℝ) :=
  (fun a => v (Fin.castAdd d₂ a), fun b => v (Fin.natAdd d₁ b))

lemma measurable_splitFin (d₁ d₂ : ℕ) : Measurable (splitFin d₁ d₂) := by
  unfold splitFin; fun_prop

/-- The two coordinate blocks of `N(0, I_{d₁+d₂})` are independent `N(0, I_{d₁})`, `N(0, I_{d₂})`. -/
theorem stdGaussPi_map_splitFin (d₁ d₂ : ℕ) :
    (stdGaussPi (d₁ + d₂)).map (splitFin d₁ d₂) = (stdGaussPi d₁).prod (stdGaussPi d₂) := by
  have e1 := (measurePreserving_piCongrLeft (fun _ : Fin (d₁ + d₂) => gaussianReal 0 1)
    (finSumFinEquiv (m := d₁) (n := d₂))).symm
  have e2 := measurePreserving_sumPiEquivProdPi (fun _ : Fin d₁ ⊕ Fin d₂ => gaussianReal 0 1)
  have e3 := e2.comp e1
  have hf : splitFin d₁ d₂ = (MeasurableEquiv.sumPiEquivProdPi (fun _ : Fin d₁ ⊕ Fin d₂ => ℝ)) ∘
      (MeasurableEquiv.piCongrLeft (fun _ : Fin (d₁ + d₂) => ℝ) (finSumFinEquiv (m := d₁) (n := d₂))).symm := by
    funext v
    rfl
  rw [stdGaussPi, hf, e3.map_eq]
  rfl

/-- **Independent orthogonal Gaussian blocks.** If `Q₁ Q₁ᵀ = 1`, `Q₂ Q₂ᵀ = 1`, `Q₁ Q₂ᵀ = 0`, then for
`g ∼ N(0, I_n)` the pair `(Q₁ g, Q₂ g)` has law `N(0, I_{d₁}) ⊗ N(0, I_{d₂})`. -/
theorem stdGaussPi_map_pair {d₁ d₂ n : ℕ} {Q₁ : Matrix (Fin d₁) (Fin n) ℝ} {Q₂ : Matrix (Fin d₂) (Fin n) ℝ}
    (h₁ : Q₁ * Q₁ᵀ = 1) (h₂ : Q₂ * Q₂ᵀ = 1) (h₁₂ : Q₁ * Q₂ᵀ = 0) :
    (stdGaussPi n).map (fun g => (Q₁ *ᵥ g, Q₂ *ᵥ g)) = (stdGaussPi d₁).prod (stdGaussPi d₂) := by
  have hsplit : (fun g : Fin n → ℝ => (Q₁ *ᵥ g, Q₂ *ᵥ g))
      = splitFin d₁ d₂ ∘ (fun g => stackRows Q₁ Q₂ *ᵥ g) := by
    funext g
    simp only [Function.comp_apply, splitFin, Prod.mk.injEq]
    constructor
    · funext a; simp [Matrix.mulVec]
    · funext b; simp [Matrix.mulVec]
  rw [hsplit, ← Measure.map_map (measurable_splitFin d₁ d₂) (by fun_prop),
    stdGaussPi_map_mulVec_of_mul_transpose (stackRows_mul_transpose h₁ h₂ h₁₂), stdGaussPi_map_splitFin]

/-- **Fubini/density form.** Under the hypotheses of `stdGaussPi_map_pair` and `d₂ ≥ 1`, for measurable
`f : ℝ^{d₁} → ℝ → [0, ∞]`,
`E f(Q₁ g, ‖Q₂ g‖²) = ∫ ∫ f(u, s) f_{d₂}(s) ds dγ_{d₁}(u)`. -/
theorem lintegral_stdGaussPi_pair_sqNorm {d₁ d₂ n : ℕ} (hd₂ : 1 ≤ d₂)
    {Q₁ : Matrix (Fin d₁) (Fin n) ℝ} {Q₂ : Matrix (Fin d₂) (Fin n) ℝ}
    (h₁ : Q₁ * Q₁ᵀ = 1) (h₂ : Q₂ * Q₂ᵀ = 1) (h₁₂ : Q₁ * Q₂ᵀ = 0)
    (f : (Fin d₁ → ℝ) → ℝ → ℝ≥0∞) (hf : Measurable (Function.uncurry f)) :
    ∫⁻ g, f (Q₁ *ᵥ g) (∑ a : Fin d₂, (Q₂ *ᵥ g) a ^ 2) ∂(stdGaussPi n) =
      ∫⁻ u, ∫⁻ s, f u s * ENNReal.ofReal (chiSqPdf d₂ s) ∂volume ∂(stdGaussPi d₁) := by
  have hsq : Measurable (fun p : (Fin d₁ → ℝ) × (Fin d₂ → ℝ) => ∑ a : Fin d₂, p.2 a ^ 2) := by fun_prop
  have hF : Measurable (fun p : (Fin d₁ → ℝ) × (Fin d₂ → ℝ) => f p.1 (∑ a : Fin d₂, p.2 a ^ 2)) :=
    hf.comp (measurable_fst.prodMk hsq)
  have hfu : ∀ u, Measurable (fun s => f u s) := fun u => hf.comp measurable_prodMk_left
  have hsq2 : Measurable (fun w : Fin d₂ → ℝ => ∑ a : Fin d₂, w a ^ 2) := by fun_prop
  calc ∫⁻ g, f (Q₁ *ᵥ g) (∑ a : Fin d₂, (Q₂ *ᵥ g) a ^ 2) ∂(stdGaussPi n)
      = ∫⁻ p, f p.1 (∑ a : Fin d₂, p.2 a ^ 2) ∂((stdGaussPi n).map (fun g => (Q₁ *ᵥ g, Q₂ *ᵥ g))) := by
        rw [lintegral_map hF (by fun_prop)]
    _ = ∫⁻ u, ∫⁻ w, f u (∑ a : Fin d₂, w a ^ 2) ∂(stdGaussPi d₂) ∂(stdGaussPi d₁) := by
        rw [stdGaussPi_map_pair h₁ h₂ h₁₂, lintegral_prod _ hF.aemeasurable]
    _ = ∫⁻ u, ∫⁻ s, f u s ∂((stdGaussPi d₂).map (fun w : Fin d₂ → ℝ => ∑ a : Fin d₂, w a ^ 2))
          ∂(stdGaussPi d₁) := by
        refine lintegral_congr fun u => ?_
        rw [lintegral_map (f := fun s => f u s) (hfu u) hsq2]
    _ = _ := by
        refine lintegral_congr fun u => ?_
        rw [stdGaussPi_map_sqNorm_eq_withDensity d₂ hd₂,
          lintegral_withDensity_eq_lintegral_mul _ (chiSqPdf_measurable d₂).ennreal_ofReal (hfu u)]
        refine lintegral_congr fun s => ?_
        simp only [Pi.mul_apply]
        exact mul_comm _ _

/-! ### 5. Ratio helpers for `lemDens` / `lemLow` -/

/-- `f_d(x) = f_d(y) (x/y)^{d/2-1} e^{-(x-y)/2}` for `x, y > 0`. -/
theorem chiSqPdf_eq_mul_rpow_mul_exp (d : ℕ) {x y : ℝ} (hx : 0 < x) (hy : 0 < y) :
    chiSqPdf d x = chiSqPdf d y * (x / y) ^ ((d : ℝ) / 2 - 1) * Real.exp (-(x - y) / 2) := by
  rw [chiSqPdf_of_pos d hx, chiSqPdf_of_pos d hy, Real.div_rpow hx.le hy.le]
  have hyr : y ^ ((d : ℝ) / 2 - 1) ≠ 0 := (Real.rpow_pos_of_pos hy _).ne'
  have he : Real.exp (-(x - y) / 2) = Real.exp (-x / 2) / Real.exp (-y / 2) := by
    rw [← Real.exp_sub]; congr 1; ring
  have hey : Real.exp (-y / 2) ≠ 0 := (Real.exp_pos _).ne'
  rw [he]
  field_simp
  try ring

/-- **Exact density ratio.** For `d ≥ 1` and `x, y > 0`:
`f_d(x) / f_d(y) = (x/y)^{d/2-1} e^{-(x-y)/2}`. -/
theorem chiSqPdf_div {d : ℕ} (hd : 1 ≤ d) {x y : ℝ} (hx : 0 < x) (hy : 0 < y) :
    chiSqPdf d x / chiSqPdf d y = (x / y) ^ ((d : ℝ) / 2 - 1) * Real.exp (-(x - y) / 2) := by
  have hpy := (chiSqPdf_pos hd hy).ne'
  rw [chiSqPdf_eq_mul_rpow_mul_exp d hx hy]
  field_simp
  try ring

/-- **Density relative to the point `x = d`.** For `d ≥ 1` and `x > 0`:
`f_d(x) = (2^{d/2} Γ(d/2))⁻¹ d^{d/2-1} e^{-d/2} · (x/d)^{d/2-1} e^{(d-x)/2}`. -/
theorem chiSqPdf_eq_at_dim {d : ℕ} (hd : 1 ≤ d) {x : ℝ} (hx : 0 < x) :
    chiSqPdf d x =
      (2 ^ ((d : ℝ) / 2) * Real.Gamma ((d : ℝ) / 2))⁻¹ * (d : ℝ) ^ ((d : ℝ) / 2 - 1) * Real.exp (-(d : ℝ) / 2) *
        ((x / d) ^ ((d : ℝ) / 2 - 1) * Real.exp (((d : ℝ) - x) / 2)) := by
  have hd0 : (0 : ℝ) < d := by exact_mod_cast hd
  rw [chiSqPdf_eq_mul_rpow_mul_exp d hx hd0, chiSqPdf_of_pos d hd0,
    show -(x - (d : ℝ)) / 2 = ((d : ℝ) - x) / 2 by ring]
  ring

/-- **Upper bound via the value at `d`.** For `d ≥ 1`, `x > 0`:
`f_d(x) ≤ (2^{d/2} Γ(d/2))⁻¹ d^{d/2-1} · (x/d)^{d/2-1} e^{(d-x)/2}` (dropping `e^{-d/2} ≤ 1`). -/
theorem chiSqPdf_le_at_dim {d : ℕ} (hd : 1 ≤ d) {x : ℝ} (hx : 0 < x) :
    chiSqPdf d x ≤
      (2 ^ ((d : ℝ) / 2) * Real.Gamma ((d : ℝ) / 2))⁻¹ * (d : ℝ) ^ ((d : ℝ) / 2 - 1) *
        ((x / d) ^ ((d : ℝ) / 2 - 1) * Real.exp (((d : ℝ) - x) / 2)) := by
  have hd0 : (0 : ℝ) < d := by exact_mod_cast hd
  rw [chiSqPdf_eq_at_dim hd hx]
  have hA : 0 ≤ (2 ^ ((d : ℝ) / 2) * Real.Gamma ((d : ℝ) / 2))⁻¹ * (d : ℝ) ^ ((d : ℝ) / 2 - 1) :=
    mul_nonneg (chiSqConst_pos hd).le (Real.rpow_nonneg hd0.le _)
  have hB : 0 ≤ (x / d) ^ ((d : ℝ) / 2 - 1) * Real.exp (((d : ℝ) - x) / 2) :=
    mul_nonneg (Real.rpow_nonneg (div_nonneg hx.le hd0.le) _) (Real.exp_pos _).le
  have hE : Real.exp (-(d : ℝ) / 2) ≤ 1 := by
    rw [Real.exp_le_one_iff]; linarith
  calc (2 ^ ((d : ℝ) / 2) * Real.Gamma ((d : ℝ) / 2))⁻¹ * (d : ℝ) ^ ((d : ℝ) / 2 - 1) * Real.exp (-(d : ℝ) / 2) *
        ((x / d) ^ ((d : ℝ) / 2 - 1) * Real.exp (((d : ℝ) - x) / 2))
      ≤ (2 ^ ((d : ℝ) / 2) * Real.Gamma ((d : ℝ) / 2))⁻¹ * (d : ℝ) ^ ((d : ℝ) / 2 - 1) * 1 *
        ((x / d) ^ ((d : ℝ) / 2 - 1) * Real.exp (((d : ℝ) - x) / 2)) := by
        exact mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hE hA) hB
    _ = _ := by ring

end Cor2G
end SmcBvs
