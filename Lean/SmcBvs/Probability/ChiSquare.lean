import Mathlib

/-!
# χ² and Gamma tools (replace the old axioms P1, P2, P4; everything proved)

Planned: Cochran for orthogonal projections with orthogonal ranges (independent χ² laws); Laurent–Massart
tails; [P1] lem:chi(a); Gamma tails for real shape (F1) by Chernoff on the Gamma mgf; inverse-gamma
concentration.

Status: complete for Theorem 1. Proved (all from moment generating functions, no Gaussian vectors): real inequalities
`neg_log_one_sub_le`, `log_one_add_ge`; generic sub-gamma Chernoff tails `subGamma_right`, `subGamma_left`;
`ChiSqMgf`/`ChiSqMgfLe` with [P1] `lem:chi`(a) = X.md (F2) (`lem_chi_a`); Laurent–Massart = X.md (F1) for
`ν = N/2` (`laurentMassart_upper`, `laurentMassart_lower`, needs `1 ≤ N`); the Gamma mgf
`mgf_gammaMeasure`, and Gamma tails (F1) for real shape (`gamma_upper`, `gamma_lower`, with versions for
`gammaMeasure ν 1`). Not needed on the Theorem 1 chain (not proved): Cochran, inverse-gamma concentration, [P1] `lem:chi`(b),(c);
the mgf identity for `‖P z‖²` is `chiSqMgf_proj` in `Probability/Gaussian.lean`.
-/

noncomputable section
open MeasureTheory ProbabilityTheory Real Set

namespace SmcBvs

section Real

lemma neg_log_one_sub_le {y : ℝ} (h0 : 0 ≤ y) (h1 : y < 1) :
    -Real.log (1 - y) ≤ y + y ^ 2 / (2 * (1 - y)) := by
  have hs := Real.hasSum_pow_div_log_of_abs_lt_one (x := y) (by rw [abs_of_nonneg h0]; exact h1)
  have hg : HasSum (fun n : ℕ => y ^ (n + 1) / 2) (y / (1 - y) / 2) := by
    have := (hasSum_geometric_of_lt_one h0 h1).mul_left y
    have := this.div_const 2
    simpa [pow_succ', div_eq_mul_inv, mul_assoc, mul_comm, mul_left_comm] using this
  have hi : HasSum (fun n : ℕ => if n = 0 then y / 2 else 0) (y / 2) := by
    simpa using hasSum_ite_eq 0 (y / 2)
  have hh := hg.add hi
  have hle : ∀ n : ℕ, y ^ (n + 1) / ((n : ℝ) + 1) ≤ y ^ (n + 1) / 2 + (if n = 0 then y / 2 else 0) := by
    intro n
    rcases Nat.eq_zero_or_pos n with rfl | hn
    · simp
    · have : (2 : ℝ) ≤ (n : ℝ) + 1 := by
        have : (1 : ℝ) ≤ n := by exact_mod_cast hn
        linarith
      simp [hn.ne']
      apply div_le_div_of_nonneg_left (by positivity) (by norm_num) this
  have := hasSum_le hle hs hh
  have e : y / (1 - y) / 2 + y / 2 = y + y ^ 2 / (2 * (1 - y)) := by
    have : (1 - y) ≠ 0 := by linarith
    field_simp; ring
  linarith

lemma log_one_add_ge {t : ℝ} (ht : 0 ≤ t) : t - t ^ 2 / 2 ≤ Real.log (1 + t) := by
  let φ : ℝ → ℝ := fun s => Real.log (1 + s) - s + s ^ 2 / 2
  have hmono : MonotoneOn φ (Ici 0) := by
    apply monotoneOn_of_deriv_nonneg (convex_Ici 0)
    · intro s hs
      have : (1 + s) ≠ 0 := by have : (0:ℝ) ≤ s := hs; linarith
      exact (ContinuousAt.continuousWithinAt (by fun_prop (disch := assumption)))
    · intro s hs
      rw [interior_Ici] at hs
      have : (1 + s) ≠ 0 := by have : (0:ℝ) < s := hs; linarith
      exact (DifferentiableAt.differentiableWithinAt (by fun_prop (disch := assumption)))
    · intro s hs
      rw [interior_Ici] at hs
      have hs' : (0:ℝ) < s := hs
      have h1 : (1 + s) ≠ 0 := by linarith
      have : deriv φ s = 1 / (1 + s) - 1 + s := by
        have hd : HasDerivAt φ (1 / (1 + s) - 1 + s) s := by
          have := (((hasDerivAt_id s).const_add 1).log h1).sub (hasDerivAt_id s)
            |>.add ((hasDerivAt_pow 2 s).div_const 2)
          refine HasDerivAt.congr_deriv this ?_
          simp
        exact hd.deriv
      rw [this]
      have : 1 / (1 + s) - 1 + s = s ^ 2 / (1 + s) := by field_simp; ring
      rw [this]; positivity
  have := hmono (Set.mem_Ici.mpr le_rfl) (Set.mem_Ici.mpr ht) ht
  simp only [φ] at this
  simp at this
  linarith

end Real

section Chernoff

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ] {X : Ω → ℝ}

lemma measure_le_ofReal_of_real {S : Set Ω} {b : ℝ} (h : μ.real S ≤ b) : μ S ≤ ENNReal.ofReal b := by
  rw [← ofReal_measureReal]
  exact ENNReal.ofReal_le_ofReal h

/-- The elementary inequality behind the sub-gamma right tail, at `u = s/(v+cs)`, `s² = 2vx`. -/
lemma subGamma_exp_ineq {v c x s m : ℝ} (hv : 0 < v) (hc : 0 ≤ c) (hs0 : 0 < s) (hs : s ^ 2 = 2 * v * x) :
    -(s / (v + c * s)) * (m + s + c * x)
      + ((s / (v + c * s)) * m + v * (s / (v + c * s)) ^ 2 / (2 * (1 - c * (s / (v + c * s))))) ≤ -x := by
  have hD : 0 < v + c * s := by positivity
  have h1 : 1 - c * (s / (v + c * s)) = v / (v + c * s) := by field_simp; ring
  rw [h1]
  have h2 : v * (s / (v + c * s)) ^ 2 / (2 * (v / (v + c * s))) = s ^ 2 / (2 * (v + c * s)) := by
    field_simp
  rw [h2]
  have h3 : -(s / (v + c * s)) * (m + s + c * x) + (s / (v + c * s) * m + s ^ 2 / (2 * (v + c * s)))
      = (-(s * (s + c * x)) + s ^ 2 / 2) / (v + c * s) := by
    field_simp; ring
  rw [h3, div_le_iff₀ hD]
  nlinarith [hs]

/-- **Sub-gamma right tail** (generic). If `E e^{uX} ≤ exp (u m + v u²/(2(1-cu)))` for `0 < u < 1/c`
then `P(X ≥ m + √(2vx) + cx) ≤ e^{-x}`. -/
theorem subGamma_right {m v c x : ℝ} (hv : 0 < v) (hc : 0 ≤ c) (hx : 0 < x)
    (hint : ∀ u, 0 ≤ u → c * u < 1 → Integrable (fun ω => Real.exp (u * X ω)) μ)
    (hmgf : ∀ u, 0 < u → c * u < 1 → mgf X μ u ≤ Real.exp (u * m + v * u ^ 2 / (2 * (1 - c * u)))) :
    μ.real {ω | m + Real.sqrt (2 * v * x) + c * x ≤ X ω} ≤ Real.exp (-x) := by
  set s := Real.sqrt (2 * v * x) with hsdef
  have hs0 : 0 < s := Real.sqrt_pos.mpr (by positivity)
  have hs : s ^ 2 = 2 * v * x := Real.sq_sqrt (by positivity)
  set u := s / (v + c * s) with hu
  have hD : 0 < v + c * s := by positivity
  have hu0 : 0 < u := by positivity
  have hcu : c * u < 1 := by
    rw [hu, mul_div_assoc', div_lt_one hD]; linarith
  calc μ.real {ω | m + s + c * x ≤ X ω}
      ≤ Real.exp (-u * (m + s + c * x)) * mgf X μ u := measure_ge_le_exp_mul_mgf _ hu0.le (hint u hu0.le hcu)
    _ ≤ Real.exp (-u * (m + s + c * x)) * Real.exp (u * m + v * u ^ 2 / (2 * (1 - c * u))) :=
        mul_le_mul_of_nonneg_left (hmgf u hu0 hcu) (Real.exp_pos _).le
    _ = Real.exp (-u * (m + s + c * x) + (u * m + v * u ^ 2 / (2 * (1 - c * u)))) := (Real.exp_add _ _).symm
    _ ≤ Real.exp (-x) := Real.exp_le_exp.mpr (subGamma_exp_ineq hv hc hs0 hs)

/-- **Sub-gamma left tail** (generic, `c = 0`). If `E e^{uX} ≤ exp (u m + v u²/2)` for `u < 0` then
`P(X ≤ m - √(2vx)) ≤ e^{-x}`. -/
theorem subGamma_left {m v x : ℝ} (hv : 0 < v) (hx : 0 < x)
    (hint : ∀ u, u ≤ 0 → Integrable (fun ω => Real.exp (u * X ω)) μ)
    (hmgf : ∀ u, u < 0 → mgf X μ u ≤ Real.exp (u * m + v * u ^ 2 / 2)) :
    μ.real {ω | X ω ≤ m - Real.sqrt (2 * v * x)} ≤ Real.exp (-x) := by
  set s := Real.sqrt (2 * v * x) with hsdef
  have hs0 : 0 < s := Real.sqrt_pos.mpr (by positivity)
  have hs : s ^ 2 = 2 * v * x := Real.sq_sqrt (by positivity)
  set u := -(s / v) with hu
  have hu0 : u < 0 := by rw [hu]; have : 0 < s / v := by positivity
                         linarith
  calc μ.real {ω | X ω ≤ m - s}
      ≤ Real.exp (-u * (m - s)) * mgf X μ u := measure_le_le_exp_mul_mgf _ hu0.le (hint u hu0.le)
    _ ≤ Real.exp (-u * (m - s)) * Real.exp (u * m + v * u ^ 2 / 2) :=
        mul_le_mul_of_nonneg_left (hmgf u hu0) (Real.exp_pos _).le
    _ = Real.exp (-u * (m - s) + (u * m + v * u ^ 2 / 2)) := (Real.exp_add _ _).symm
    _ ≤ Real.exp (-x) := by
        apply Real.exp_le_exp.mpr
        have : -u * (m - s) + (u * m + v * u ^ 2 / 2) = -(s ^ 2 / (2 * v)) := by
          rw [hu]; field_simp; ring
        rw [this, hs]
        have : 2 * v * x / (2 * v) = x := by field_simp
        rw [this]

theorem subGamma_right_ennreal {m v c x : ℝ} (hv : 0 < v) (hc : 0 ≤ c) (hx : 0 < x)
    (hint : ∀ u, 0 ≤ u → c * u < 1 → Integrable (fun ω => Real.exp (u * X ω)) μ)
    (hmgf : ∀ u, 0 < u → c * u < 1 → mgf X μ u ≤ Real.exp (u * m + v * u ^ 2 / (2 * (1 - c * u)))) :
    μ {ω | m + Real.sqrt (2 * v * x) + c * x ≤ X ω} ≤ ENNReal.ofReal (Real.exp (-x)) :=
  measure_le_ofReal_of_real (subGamma_right hv hc hx hint hmgf)

theorem subGamma_left_ennreal {m v x : ℝ} (hv : 0 < v) (hx : 0 < x)
    (hint : ∀ u, u ≤ 0 → Integrable (fun ω => Real.exp (u * X ω)) μ)
    (hmgf : ∀ u, u < 0 → mgf X μ u ≤ Real.exp (u * m + v * u ^ 2 / 2)) :
    μ {ω | X ω ≤ m - Real.sqrt (2 * v * x)} ≤ ENNReal.ofReal (Real.exp (-x)) :=
  measure_le_ofReal_of_real (subGamma_left hv hx hint hmgf)

end Chernoff

section ChiSq

variable {Ω : Type*} [MeasurableSpace Ω]

/-- `X` has the mgf of a `χ²_r` variable: `E e^{uX} = (1-2u)^{-r/2}` for `u < 1/2`. -/
def ChiSqMgf (X : Ω → ℝ) (μ : Measure Ω) (r : ℕ) : Prop :=
  ∀ u : ℝ, u < 1 / 2 → mgf X μ u = (1 - 2 * u) ^ (-(r : ℝ) / 2)

/-- `X ≥ 0` and `X` is stochastically at most `χ²_r` in the mgf sense: `E e^{uX} ≤ (1-2u)^{-r/2}` for
`0 ≤ u < 1/2` (with `exp (u X)` integrable there). -/
structure ChiSqMgfLe (X : Ω → ℝ) (μ : Measure Ω) (r : ℕ) : Prop where
  nonneg : ∀ᵐ ω ∂μ, 0 ≤ X ω
  integrable : ∀ u : ℝ, 0 ≤ u → u < 1 / 2 → Integrable (fun ω => Real.exp (u * X ω)) μ
  mgf_le : ∀ u : ℝ, 0 ≤ u → u < 1 / 2 → mgf X μ u ≤ (1 - 2 * u) ^ (-(r : ℝ) / 2)

lemma ChiSqMgf.integrable {X : Ω → ℝ} {μ : Measure Ω} {r : ℕ} (h : ChiSqMgf X μ r) {u : ℝ}
    (hu : u < 1 / 2) : Integrable (fun ω => Real.exp (u * X ω)) μ := by
  apply Integrable.of_integral_ne_zero
  have : 0 < (1 - 2 * u) ^ (-(r : ℝ) / 2) := Real.rpow_pos_of_pos (by linarith) _
  have h' := h u hu
  unfold mgf at h'
  rw [h']; exact this.ne'

/-- A `χ²_r` mgf together with `X ≥ 0` a.e. gives `ChiSqMgfLe`. -/
lemma ChiSqMgf.toLe {X : Ω → ℝ} {μ : Measure Ω} {r : ℕ} (h : ChiSqMgf X μ r)
    (hX : ∀ᵐ ω ∂μ, 0 ≤ X ω) : ChiSqMgfLe X μ r where
  nonneg := hX
  integrable u _ hu := h.integrable hu
  mgf_le u _ hu := (h u hu).le

variable {μ : Measure Ω} [IsProbabilityMeasure μ] {X : Ω → ℝ}

/-- [P1] `lem:chi`(a) (= X.md (F2)): `r ≤ d`, `x ≥ 0` ⇒ `P(X ≥ 2d log 2 + 4x) ≤ e^{-x}`. -/
theorem lem_chi_a {r d : ℕ} (h : ChiSqMgfLe X μ r) (hrd : r ≤ d) {x : ℝ} (hx : 0 ≤ x) :
    μ {ω | 2 * (d : ℝ) * Real.log 2 + 4 * x ≤ X ω} ≤ ENNReal.ofReal (Real.exp (-x)) := by
  apply measure_le_ofReal_of_real
  have h1 := h.mgf_le (1 / 4) (by norm_num) (by norm_num)
  have e : (1 - 2 * (1 / 4 : ℝ)) = 1 / 2 := by norm_num
  rw [e] at h1
  have hr : ((1 : ℝ) / 2) ^ (-(r : ℝ) / 2) ≤ ((1 : ℝ) / 2) ^ (-(d : ℝ) / 2) := by
    apply Real.rpow_le_rpow_of_exponent_ge (by norm_num) (by norm_num)
    have : (r : ℝ) ≤ d := by exact_mod_cast hrd
    linarith
  have h2 : ((1 : ℝ) / 2) ^ (-(d : ℝ) / 2) = Real.exp ((d : ℝ) / 2 * Real.log 2) := by
    rw [Real.rpow_def_of_pos (by norm_num), one_div, Real.log_inv]
    congr 1; ring
  have hch := measure_ge_le_exp_mul_mgf (μ := μ) (X := X) (t := 1 / 4)
    (2 * (d : ℝ) * Real.log 2 + 4 * x) (by norm_num) (h.integrable _ (by norm_num) (by norm_num))
  refine hch.trans ?_
  calc Real.exp (-(1 / 4) * (2 * (d : ℝ) * Real.log 2 + 4 * x)) * mgf X μ (1 / 4)
      ≤ Real.exp (-(1 / 4) * (2 * (d : ℝ) * Real.log 2 + 4 * x)) * Real.exp ((d : ℝ) / 2 * Real.log 2) :=
        mul_le_mul_of_nonneg_left (h1.trans (hr.trans h2.le)) (Real.exp_pos _).le
    _ = Real.exp (-x) := by rw [← Real.exp_add]; congr 1; ring

/-- `(1-2u)^{-N/2} ≤ exp (uN + 2N u²/(2(1-2u)))` for `0 < u < 1/2`. -/
lemma chiSq_mgf_bound_right (N : ℕ) {u : ℝ} (hu0 : 0 < u) (hu : 2 * u < 1) :
    (1 - 2 * u) ^ (-(N : ℝ) / 2)
      ≤ Real.exp (u * N + 2 * N * u ^ 2 / (2 * (1 - 2 * u))) := by
  have hpos : 0 < 1 - 2 * u := by linarith
  rw [Real.rpow_def_of_pos hpos]
  apply Real.exp_le_exp.mpr
  have h := neg_log_one_sub_le (y := 2 * u) (by linarith) hu
  have hN : (0 : ℝ) ≤ N := Nat.cast_nonneg N
  have := mul_le_mul_of_nonneg_left h (by linarith : 0 ≤ (N : ℝ) / 2)
  have e : (N : ℝ) / 2 * (2 * u + (2 * u) ^ 2 / (2 * (1 - 2 * u)))
      = u * N + 2 * N * u ^ 2 / (2 * (1 - 2 * u)) := by
    field_simp
  calc Real.log (1 - 2 * u) * (-(N : ℝ) / 2) = (N : ℝ) / 2 * (-Real.log (1 - 2 * u)) := by ring
    _ ≤ _ := this
    _ = _ := e

/-- `(1-2u)^{-N/2} ≤ exp (uN + 2N u²/2)` for `u < 0`. -/
lemma chiSq_mgf_bound_left (N : ℕ) {u : ℝ} (hu : u < 0) :
    (1 - 2 * u) ^ (-(N : ℝ) / 2) ≤ Real.exp (u * N + 2 * N * u ^ 2 / 2) := by
  have hpos : 0 < 1 - 2 * u := by linarith
  rw [Real.rpow_def_of_pos hpos]
  apply Real.exp_le_exp.mpr
  have h := log_one_add_ge (t := -2 * u) (by linarith)
  have hN : (0 : ℝ) ≤ N := Nat.cast_nonneg N
  have e1 : (1 : ℝ) + -2 * u = 1 - 2 * u := by ring
  rw [e1] at h
  have h' : -Real.log (1 - 2 * u) ≤ 2 * u + 2 * u ^ 2 := by nlinarith
  have := mul_le_mul_of_nonneg_left h' (by linarith : 0 ≤ (N : ℝ) / 2)
  calc Real.log (1 - 2 * u) * (-(N : ℝ) / 2) = (N : ℝ) / 2 * (-Real.log (1 - 2 * u)) := by ring
    _ ≤ _ := this
    _ = _ := by ring

lemma sqrt_two_mul_two_mul (N x : ℝ) (hN : 0 ≤ N) (hx : 0 ≤ x) :
    Real.sqrt (2 * (2 * N) * x) = 2 * Real.sqrt (N * x) := by
  rw [show 2 * (2 * N) * x = 2 ^ 2 * (N * x) by ring, Real.sqrt_mul (by positivity),
    Real.sqrt_sq (by norm_num)]

/-- **Laurent–Massart, upper tail** (X.md (F1) with `ν = N/2`; `N ≥ 1`):
`P(X ≥ N + 2√(Nx) + 2x) ≤ e^{-x}`. -/
theorem laurentMassart_upper {N : ℕ} (hN : 1 ≤ N) (h : ChiSqMgf X μ N) {x : ℝ} (hx : 0 < x) :
    μ {ω | (N : ℝ) + 2 * Real.sqrt (N * x) + 2 * x ≤ X ω} ≤ ENNReal.ofReal (Real.exp (-x)) := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have := subGamma_right_ennreal (μ := μ) (X := X) (m := N) (v := 2 * N) (c := 2) (x := x)
    (by positivity) (by norm_num) hx (fun u _ hu => h.integrable (by linarith))
    (fun u hu0 hu => by
      rw [h u (by linarith)]
      exact chiSq_mgf_bound_right N hu0 hu)
  rwa [sqrt_two_mul_two_mul N x hN'.le hx.le] at this

/-- **Laurent–Massart, lower tail** (`N ≥ 1`): `P(X ≤ N - 2√(Nx)) ≤ e^{-x}`. -/
theorem laurentMassart_lower {N : ℕ} (hN : 1 ≤ N) (h : ChiSqMgf X μ N) {x : ℝ} (hx : 0 < x) :
    μ {ω | X ω ≤ (N : ℝ) - 2 * Real.sqrt (N * x)} ≤ ENNReal.ofReal (Real.exp (-x)) := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have := subGamma_left_ennreal (μ := μ) (X := X) (m := N) (v := 2 * N) (x := x)
    (by positivity) hx (fun u hu => h.integrable (by linarith))
    (fun u hu => by
      rw [h u (by linarith)]
      exact chiSq_mgf_bound_left N hu)
  rwa [sqrt_two_mul_two_mul N x hN'.le hx.le] at this

end ChiSq

section Gamma

/-- `G` has the mgf of `Gamma(ν, rate 1)`: `E e^{uG} = (1-u)^{-ν}` for `u < 1`. -/
def GammaMgf {Ω : Type*} [MeasurableSpace Ω] (X : Ω → ℝ) (μ : Measure Ω) (ν : ℝ) : Prop :=
  ∀ u : ℝ, u < 1 → mgf X μ u = (1 - u) ^ (-ν)

/-- Item 4(a): the mgf of `Gamma(ν, 1)`: `E e^{uG} = (1-u)^{-ν}` for `u < 1`. -/
theorem mgf_gammaMeasure {ν u : ℝ} (hν : 0 < ν) (hu : u < 1) :
    mgf id (gammaMeasure ν 1) u = (1 - u) ^ (-ν) := by
  have hmeas : Measurable (gammaPDF ν 1) := (measurable_gammaPDFReal ν 1).ennreal_ofReal
  unfold mgf
  rw [gammaMeasure, integral_withDensity_eq_integral_toReal_smul hmeas
    (ae_of_all _ (fun x => ENNReal.ofReal_lt_top))]
  have e1 : ∀ x, (gammaPDF ν 1 x).toReal • Real.exp (u * id x) = gammaPDFReal ν 1 x * Real.exp (u * x) := by
    intro x
    simp only [gammaPDF, smul_eq_mul, id]
    rw [ENNReal.toReal_ofReal (gammaPDFReal_nonneg hν one_pos x)]
  simp_rw [e1]
  have hz : ∀ x ∈ (Ici (0 : ℝ))ᶜ, gammaPDFReal ν 1 x * Real.exp (u * x) = 0 := by
    intro x hx
    have : ¬ (0 ≤ x) := hx
    simp [gammaPDFReal, this]
  rw [← setIntegral_eq_integral_of_forall_compl_eq_zero hz, integral_Ici_eq_integral_Ioi]
  have e2 : ∀ x ∈ Ioi (0 : ℝ), gammaPDFReal ν 1 x * Real.exp (u * x)
      = 1 / Real.Gamma ν * (x ^ (ν - 1) * Real.exp (-((1 - u) * x))) := by
    intro x hx
    have hx0 : 0 ≤ x := le_of_lt hx
    simp only [gammaPDFReal, hx0, ite_true, Real.one_rpow]
    have : Real.exp (-(1 * x)) * Real.exp (u * x) = Real.exp (-((1 - u) * x)) := by
      rw [← Real.exp_add]; congr 1; ring
    calc 1 / Real.Gamma ν * x ^ (ν - 1) * Real.exp (-(1 * x)) * Real.exp (u * x)
        = 1 / Real.Gamma ν * (x ^ (ν - 1) * (Real.exp (-(1 * x)) * Real.exp (u * x))) := by ring
      _ = _ := by rw [this]
  rw [setIntegral_congr_fun measurableSet_Ioi e2, integral_const_mul,
    Real.integral_rpow_mul_exp_neg_mul_Ioi hν (by linarith)]
  have hG := (Real.Gamma_pos_of_pos hν).ne'
  have e3 : (1 / (1 - u)) ^ ν = (1 - u) ^ (-ν) := by
    rw [one_div, Real.inv_rpow (by linarith), Real.rpow_neg (by linarith)]
  rw [e3]
  field_simp

lemma GammaMgf.integrable {Ω : Type*} [MeasurableSpace Ω] {X : Ω → ℝ} {μ : Measure Ω} {ν : ℝ}
    (h : GammaMgf X μ ν) {u : ℝ} (hu : u < 1) : Integrable (fun ω => Real.exp (u * X ω)) μ := by
  apply Integrable.of_integral_ne_zero
  have : 0 < (1 - u) ^ (-ν) := Real.rpow_pos_of_pos (by linarith) _
  have h' := h u hu
  unfold mgf at h'
  rw [h']; exact this.ne'

/-- If `X` has law `Gamma(ν, 1)` under `μ` then `X` has the `Gamma(ν,1)` mgf. -/
lemma GammaMgf.of_map {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} {X : Ω → ℝ} {ν : ℝ} (hν : 0 < ν)
    (hX : AEMeasurable X μ) (h : μ.map X = gammaMeasure ν 1) : GammaMgf X μ ν := by
  intro u hu
  rw [← mgf_id_map hX, h]
  exact mgf_gammaMeasure hν hu

lemma gamma_mgf_bound_right {ν u : ℝ} (hu0 : 0 < u) (hu : u < 1) (hν : 0 < ν) :
    (1 - u) ^ (-ν) ≤ Real.exp (u * ν + ν * u ^ 2 / (2 * (1 - u))) := by
  have hpos : 0 < 1 - u := by linarith
  rw [Real.rpow_def_of_pos hpos]
  apply Real.exp_le_exp.mpr
  have h := neg_log_one_sub_le (y := u) hu0.le hu
  have := mul_le_mul_of_nonneg_left h hν.le
  calc Real.log (1 - u) * (-ν) = ν * (-Real.log (1 - u)) := by ring
    _ ≤ _ := this
    _ = _ := by ring

lemma gamma_mgf_bound_left {ν u : ℝ} (hu : u < 0) (hν : 0 < ν) :
    (1 - u) ^ (-ν) ≤ Real.exp (u * ν + ν * u ^ 2 / 2) := by
  have hpos : 0 < 1 - u := by linarith
  rw [Real.rpow_def_of_pos hpos]
  apply Real.exp_le_exp.mpr
  have h := log_one_add_ge (t := -u) (by linarith)
  have e1 : (1 : ℝ) + -u = 1 - u := by ring
  rw [e1] at h
  have h' : -Real.log (1 - u) ≤ u + u ^ 2 / 2 := by nlinarith
  have := mul_le_mul_of_nonneg_left h' hν.le
  calc Real.log (1 - u) * (-ν) = ν * (-Real.log (1 - u)) := by ring
    _ ≤ _ := this
    _ = _ := by ring

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} [IsProbabilityMeasure μ] {X : Ω → ℝ}

/-- Item 4(b), X.md (F1): `P(G ≥ ν + √(2νx) + x) ≤ e^{-x}` for `G ~ Gamma(ν, 1)` (mgf form). -/
theorem gamma_upper {ν : ℝ} (hν : 0 < ν) (h : GammaMgf X μ ν) {x : ℝ} (hx : 0 < x) :
    μ {ω | ν + Real.sqrt (2 * ν * x) + x ≤ X ω} ≤ ENNReal.ofReal (Real.exp (-x)) := by
  have := subGamma_right_ennreal (μ := μ) (X := X) (m := ν) (v := ν) (c := 1) (x := x)
    hν zero_le_one hx (fun u _ hu => h.integrable (by linarith))
    (fun u hu0 hu => by
      rw [h u (by linarith)]
      simpa using gamma_mgf_bound_right hu0 (by linarith) hν)
  simpa using this

/-- Item 4(c): `P(G ≤ ν - √(2νx)) ≤ e^{-x}` for `G ~ Gamma(ν, 1)` (mgf form). -/
theorem gamma_lower {ν : ℝ} (hν : 0 < ν) (h : GammaMgf X μ ν) {x : ℝ} (hx : 0 < x) :
    μ {ω | X ω ≤ ν - Real.sqrt (2 * ν * x)} ≤ ENNReal.ofReal (Real.exp (-x)) :=
  subGamma_left_ennreal (μ := μ) (X := X) (m := ν) (v := ν) (x := x) hν hx
    (fun u hu => h.integrable (by linarith))
    (fun u hu => by
      rw [h u (by linarith)]
      exact gamma_mgf_bound_left hu hν)

/-- Item 4(b) for the law `gammaMeasure ν 1` itself. -/
theorem gammaMeasure_upper {ν : ℝ} (hν : 0 < ν) {x : ℝ} (hx : 0 < x) :
    gammaMeasure ν 1 {g | ν + Real.sqrt (2 * ν * x) + x ≤ g} ≤ ENNReal.ofReal (Real.exp (-x)) := by
  have := isProbabilityMeasure_gammaMeasure hν one_pos
  exact gamma_upper (X := id) hν (fun u hu => mgf_gammaMeasure hν hu) hx

/-- Item 4(c) for the law `gammaMeasure ν 1` itself. -/
theorem gammaMeasure_lower {ν : ℝ} (hν : 0 < ν) {x : ℝ} (hx : 0 < x) :
    gammaMeasure ν 1 {g | g ≤ ν - Real.sqrt (2 * ν * x)} ≤ ENNReal.ofReal (Real.exp (-x)) := by
  have := isProbabilityMeasure_gammaMeasure hν one_pos
  exact gamma_lower (X := id) hν (fun u hu => mgf_gammaMeasure hν hu) hx

end Gamma

end SmcBvs
