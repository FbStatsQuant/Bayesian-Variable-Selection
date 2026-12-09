import Mathlib

noncomputable section

open scoped BigOperators RealInnerProductSpace Matrix ENNReal MatrixOrder Matrix.Norms.L2Operator
open MeasureTheory ProbabilityTheory Complex Real Filter Topology

namespace SmcBvs.Thm4.AbstractCLT

/-- The centered backward observables at one stage. The finite state type can
change at each stage, in particular at the terminal recording stage. -/
def centered {ι E : Type*} [Fintype E] (μ : E → ℝ) (H : ι → E → ℝ)
    (x : E) (j : ι) : ℝ := H j x - ∑ y, μ y * H j y

theorem centered_projection {ι E : Type*} [Fintype ι] [Fintype E] (μ : E → ℝ)
    (H : ι → E → ℝ) (a : ι → ℝ) (x : E) :
    a ⬝ᵥ centered μ H x =
      (∑ j, a j * H j x) - ∑ y, μ y * ∑ j, a j * H j y := by
  simp only [dotProduct, centered, mul_sub, Finset.sum_sub_distrib, Finset.mul_sum]
  congr 1
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro y _
  apply Finset.sum_congr rfl
  intro j _
  ring

def sigma {ι : Type*} [Fintype ι] {T : ℕ} {E : Fin (T + 1) → Type*}
    [∀ t, Fintype (E t)] (M : ℝ) (ζ : Fin (T + 1) → ℝ)
    (μ : (t : Fin (T + 1)) → E t → ℝ) (H : (t : Fin (T + 1)) → ι → E t → ℝ) :
    Matrix ι ι ℝ :=
  M ^ 2 • ∑ t, ζ t ^ 2 • ∑ x, μ t x •
    Matrix.vecMulVec (centered (μ t) (H t) x) (centered (μ t) (H t) x)

section Covariance

variable {ι : Type*} [Fintype ι] {T : ℕ} {E : Fin (T + 1) → Type*}
  [∀ t, Fintype (E t)] {M : ℝ} {ζ : Fin (T + 1) → ℝ}
  {μ : (t : Fin (T + 1)) → E t → ℝ} {H : (t : Fin (T + 1)) → ι → E t → ℝ}

theorem sigma_apply (i j : ι) : sigma M ζ μ H i j =
    M ^ 2 * ∑ t, ζ t ^ 2 * ∑ x, μ t x *
      (centered (μ t) (H t) x i * centered (μ t) (H t) x j) := by
  simp [sigma, Matrix.sum_apply, Matrix.smul_apply, Matrix.vecMulVec]

theorem sigma_isSymm : (sigma M ζ μ H).IsSymm := by
  ext i j
  simp only [Matrix.transpose_apply, sigma_apply]
  congr 1
  apply Finset.sum_congr rfl
  intro t _
  congr 1
  apply Finset.sum_congr rfl
  intro x _
  ring

theorem sigma_posSemidef (hμ : ∀ t x, 0 ≤ μ t x) : (sigma M ζ μ H).PosSemidef := by
  unfold sigma
  apply Matrix.PosSemidef.smul _ (sq_nonneg M)
  apply Matrix.posSemidef_sum
  intro t _
  apply Matrix.PosSemidef.smul _ (sq_nonneg _)
  apply Matrix.posSemidef_sum
  intro x _
  apply Matrix.PosSemidef.smul _ (hμ t x)
  simpa using Matrix.posSemidef_vecMulVec_self_star (centered (μ t) (H t) x)

/-- The variance in a Cramér–Wold direction is obtained by applying the
same linear combination to the centered backward functions. -/
theorem sigma_quadratic (a : ι → ℝ) :
    a ⬝ᵥ (sigma M ζ μ H *ᵥ a) = M^2 * ∑ t, ζ t^2 * ∑ x, μ t x *
      (a ⬝ᵥ centered (μ t) (H t) x)^2 := by
  have rankOne (u : ι → ℝ) : a ⬝ᵥ (Matrix.vecMulVec u u *ᵥ a) = (a ⬝ᵥ u)^2 := by
    have hm : Matrix.vecMulVec u u *ᵥ a = (u ⬝ᵥ a) • u := by
      ext i
      simp [Matrix.mulVec, Matrix.vecMulVec, dotProduct, Finset.mul_sum, mul_comm, mul_left_comm]
    rw [hm, dotProduct_smul, dotProduct_comm u a, smul_eq_mul, sq]
  simp only [sigma, Matrix.smul_mulVec, Matrix.sum_mulVec, dotProduct_smul, dotProduct_sum,
    rankOne, smul_eq_mul]

end Covariance

section Consistency

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

omit [IsProbabilityMeasure P] in
/-- Lemma 6(a,c) at a fixed horizon. The statement uses the integrated
orthogonality and the individual second moments, so no choice of filtration
or conditional-expectation versions enters the bound. -/
theorem mean_square {s k : ℕ} {U : Fin (s + 1) → Ω → ℝ} {Z : Ω → ℝ} {γ B : ℝ}
    (decomp : ∀ ω, Z ω - γ = ∑ t, U t ω)
    (hint : ∀ i j, Integrable (fun ω => U i ω * U j ω) P)
    (orth : ∀ i j, i ≠ j → ∫ ω, U i ω * U j ω ∂P = 0)
    (second : ∀ t, ∫ ω, U t ω ^ 2 ∂P ≤ B ^ 2 / (k + 1 : ℝ)) :
    ∫ ω, (Z ω - γ) ^ 2 ∂P ≤ (s + 1 : ℝ) * B ^ 2 / (k + 1 : ℝ) := by
  have diag (i : Fin (s+1)) : (∑ j, ∫ ω, U i ω * U j ω ∂P) = ∫ ω, U i ω ^ 2 ∂P := by
    rw [Finset.sum_eq_single i]
    · simp [pow_two]
    · intro j _ h
      exact orth i j h.symm
    · simp
  calc
    _ = ∑ i, ∑ j, ∫ ω, U i ω * U j ω ∂P := by
      simp_rw [decomp, pow_two, Finset.sum_mul, Finset.mul_sum]
      rw [integral_finsetSum _ (fun i _ => integrable_finsetSum _ fun j _ => hint i j)]
      simp_rw [integral_finsetSum _ (fun j _ => hint _ j)]
    _ = ∑ i, ∫ ω, U i ω ^ 2 ∂P := by simp only [diag]
    _ ≤ ∑ _ : Fin (s+1), B ^ 2 / (k + 1 : ℝ) := Finset.sum_le_sum fun i _ => second i
    _ = _ := by simp; ring

/-- Chebyshev's inequality turns the particle-count bound into consistency
on any common probability space coupling the successive runs. -/
theorem inMeasure_of_mean_square {X : ℕ → Ω → ℝ} {γ C : ℝ}
    (hi : ∀ k, Integrable (fun ω => (X k ω - γ) ^ 2) P)
    (h : ∀ k, ∫ ω, (X k ω - γ) ^ 2 ∂P ≤ C / (k + 1 : ℝ)) :
    TendstoInMeasure P X atTop (fun _ => γ) := by
  rw [tendstoInMeasure_iff_measureReal_norm]
  intro ε hε
  have key (k : ℕ) : ε ^ 2 * P.real {ω | ε ≤ ‖X k ω - γ‖} ≤ C / (k + 1 : ℝ) := by
    have he : {ω | ε ≤ ‖X k ω - γ‖} = {ω | ε ^ 2 ≤ (X k ω - γ) ^ 2} := by
      ext ω
      simp only [Set.mem_ofPred_eq, Real.norm_eq_abs]
      rw [← sq_abs (X k ω - γ)]
      exact (sq_le_sq₀ hε.le (abs_nonneg _)).symm
    rw [he]
    exact (mul_meas_ge_le_integral_of_nonneg (Eventually.of_forall fun ω => sq_nonneg _)
      (hi k) _).trans (h k)
  have ht : Tendsto (fun k : ℕ => C / (k + 1 : ℝ)) atTop (𝓝 0) := by
    simpa [Function.comp_def] using (tendsto_const_div_atTop_nhds_zero_nat C).comp (tendsto_add_atTop_nat 1)
  apply squeeze_zero (fun _ => measureReal_nonneg)
    (fun k => (le_div_iff₀ (sq_pos_of_pos hε)).2 (by simpa [mul_comm] using key k))
  simpa using ht.div_const (ε ^ 2)

theorem inv_inMeasure {z : ℕ → Ω → ℝ} {c : ℝ} (hc : 0 < c)
    (hm : ∀ k, Measurable (z k)) (hz : TendstoInMeasure P z atTop (fun _ => c)) :
    TendstoInMeasure P (fun k ω => 1 / z k ω) atTop (fun _ => 1 / c) := by
  apply (exists_seq_tendstoInMeasure_atTop_iff (fun k => (measurable_const.div (hm k)).aestronglyMeasurable)).2
  intro ns hns
  obtain ⟨v, hv, h⟩ := (hz.comp hns.tendsto_atTop).exists_seq_tendsto_ae
  exact ⟨v, hv, h.mono fun ω hω => tendsto_const_nhds.div hω hc.ne'⟩

end Consistency

section Variances

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

private theorem binary_inMeasure {X Y : ℕ → Ω → ℝ} {x y : ℝ}
    (hX : TendstoInMeasure P X atTop (fun _ => x))
    (hY : TendstoInMeasure P Y atTop (fun _ => y)) (F : ℝ → ℝ → ℝ)
    (hf : Continuous (Function.uncurry F))
    (hm : ∀ k, Measurable (fun ω => F (X k ω) (Y k ω))) :
    TendstoInMeasure P (fun k ω => F (X k ω) (Y k ω)) atTop (fun _ => F x y) := by
  apply (exists_seq_tendstoInMeasure_atTop_iff (fun k => (hm k).aestronglyMeasurable)).2
  intro u hu
  obtain ⟨v, hv, h₁⟩ := (hX.comp hu.tendsto_atTop).exists_seq_tendsto_ae
  obtain ⟨r, hr, h₂⟩ := ((hY.comp hu.tendsto_atTop).comp hv.tendsto_atTop).exists_seq_tendsto_ae
  refine ⟨v ∘ r, hv.comp hr, ?_⟩
  filter_upwards [h₁, h₂] with ω h₁ h₂
  exact hf.continuousAt.tendsto.comp (((h₁.comp hr.tendsto_atTop).prodMk_nhds h₂))

/-- The three consistent unnormalised statistics needed for the conditional
variance are the mass, the weighted second moment and the weighted mean. -/
theorem variance_inMeasure {z a b : ℕ → Ω → ℝ} {ζ m₂ m₁ : ℝ}
    (mz : ∀ k, Measurable (z k)) (ma : ∀ k, Measurable (a k)) (mb : ∀ k, Measurable (b k))
    (hz : TendstoInMeasure P z atTop (fun _ => ζ))
    (ha : TendstoInMeasure P a atTop (fun _ => ζ * m₂))
    (hb : TendstoInMeasure P b atTop (fun _ => ζ * m₁)) :
    TendstoInMeasure P (fun k ω => z k ω * a k ω - (b k ω)^2) atTop
      (fun _ => ζ^2 * (m₂-m₁^2)) := by
  have hp := binary_inMeasure hz ha (· * ·) (by fun_prop) (by intro k; fun_prop)
  convert binary_inMeasure hp hb (fun x y => x-y^2) (by fun_prop) (by intro k; fun_prop)
    using 2
  ring

theorem centered_second_moment {E : Type*} [Fintype E] (q H : E → ℝ)
    (h1 : ∑ x, q x = 1) :
    (∑ x, q x * (H x - ∑ y, q y * H y)^2) =
      (∑ x, q x * H x^2) - (∑ y, q y * H y)^2 := by
  let m := ∑ y, q y * H y
  have term (x : E) : q x * (H x - m)^2 = q x * H x^2 -
      (q x * H x) * (2*m) + q x * m^2 := by ring
  change (∑ x, q x * (H x - m)^2) = _ - m^2
  simp only [term, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.sum_mul, h1]
  change _ - m*(2*m) + 1*m^2 = _
  ring

theorem variance_bounds {E : Type*} [Fintype E] (q H : E → ℝ) {z κ : ℝ}
    (hq : ∀ x, 0 ≤ q x) (h1 : ∑ x, q x = 1) (hz : z ∈ Set.Icc (0:ℝ) 1)
    (hκ : 0 ≤ κ) (hH : ∀ x, |H x| ≤ κ/2) :
    z^2 * ((∑ x, q x * H x ^ 2) - (∑ x, q x * H x)^2) ∈ Set.Icc (0:ℝ) (κ^2) := by
  let m := ∑ x, q x * H x
  have he := centered_second_moment q H h1
  have hv : 0 ≤ (∑ x, q x * H x^2) - m^2 :=
    he ▸ Finset.sum_nonneg fun x _ => mul_nonneg (hq x) (sq_nonneg _)
  have h2 : (∑ x, q x * H x^2) ≤ κ^2 := calc
    _ ≤ ∑ x, q x * κ^2 := Finset.sum_le_sum fun x _ => by
      apply mul_le_mul_of_nonneg_left _ (hq x)
      simpa using pow_le_pow_left₀ (abs_nonneg _) ((hH x).trans (by linarith : κ / 2 ≤ κ)) 2
    _ = _ := by rw [← Finset.sum_mul, h1, one_mul]
  exact ⟨mul_nonneg (sq_nonneg _) hv,
    (mul_le_mul_of_nonneg_right (pow_le_one₀ hz.1 hz.2) hv).trans (by dsimp [m] at *; nlinarith)⟩

end Variances

/-- Data of Lemmas 5 and 6 for one test function and one horizon. Each stage
has its own finite state space. The last row may therefore be a record type.
Both the full particle estimate and its predictable part telescope. -/
structure Horizon {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) (s k : ℕ)
    (E : Fin (s+1) → Type*) [∀ t, Fintype (E t)] (B γ : ℝ) where
  z : Fin (s+1) → Ω → ℝ
  η : (t : Fin (s+1)) → Ω → E t → ℝ
  Φ : (t : Fin (s+1)) → Ω → E t → ℝ
  H : (t : Fin (s+1)) → E t → ℝ
  U : Fin (s+1) → Ω → ℝ
  z_bounds : ∀ t ω, z t ω ∈ Set.Icc (0:ℝ) 1
  weight_nonneg : ∀ t ω x, 0 ≤ Φ t ω x
  weight_sum : ∀ t ω, ∑ x, Φ t ω x = 1
  backward_bound : ∀ t x, |H t x| ≤ B
  increment : ∀ t ω, U t ω = z t ω * ∑ x, (η t ω x - Φ t ω x) * H t x
  telescope : ∀ ω, z (Fin.last s) ω * (∑ x, η (Fin.last s) ω x * H (Fin.last s) x) - γ =
    ∑ t, U t ω
  cross_integrable : ∀ t r, Integrable (fun ω => U t ω * U r ω) P
  orthogonal : ∀ t r, t ≠ r → ∫ ω, U t ω * U r ω ∂P = 0
  moment : ∀ t, (∫ ω, U t ω ^ 2 ∂P) =
    ∫ ω, (z t ω)^2 * ((∑ x, Φ t ω x * (H t x)^2) - (∑ x, Φ t ω x * H t x)^2) /
      (k+1 : ℝ) ∂P

namespace Horizon

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {s k : ℕ} {E : Fin (s+1) → Type*} [∀ t, Fintype (E t)] {B γ : ℝ}

def estimate (D : Horizon P s k E B γ) (ω : Ω) : ℝ :=
  D.z (Fin.last s) ω * ∑ x, D.η (Fin.last s) ω x * D.H (Fin.last s) x

def predicted (D : Horizon P s k E B γ) (ω : Ω) : ℝ :=
  D.z (Fin.last s) ω * ∑ x, D.Φ (Fin.last s) ω x * D.H (Fin.last s) x

theorem second_moment (D : Horizon P s k E B γ) (t : Fin (s+1)) :
    (∫ ω, D.U t ω ^ 2 ∂P) ≤ B^2/(k+1 : ℝ) := by
  rw [D.moment]
  calc
    _ ≤ ∫ _ : Ω, B^2/(k+1 : ℝ) ∂P := by
      refine integral_mono_of_nonneg ?_ (integrable_const _) ?_
      · filter_upwards with ω
        rw [← centered_second_moment _ _ (D.weight_sum t ω)]
        apply div_nonneg _ (by positivity)
        exact mul_nonneg (sq_nonneg _) (Finset.sum_nonneg fun x _ =>
          mul_nonneg (D.weight_nonneg t ω x) (sq_nonneg _))
      · filter_upwards with ω
        apply div_le_div_of_nonneg_right _ (by positivity)
        have h2 : (∑ x, D.Φ t ω x * (D.H t x)^2) ≤ B^2 := calc
          _ ≤ ∑ x, D.Φ t ω x * B^2 := Finset.sum_le_sum fun x _ => by
            apply mul_le_mul_of_nonneg_left _ (D.weight_nonneg t ω x)
            simpa using pow_le_pow_left₀ (abs_nonneg _) (D.backward_bound t x) 2
          _ = _ := by rw [← Finset.sum_mul, D.weight_sum, one_mul]
        calc
          _ ≤ (D.z t ω)^2 * B^2 := by gcongr; nlinarith
          _ ≤ 1 * B^2 := by gcongr; exact pow_le_one₀ (D.z_bounds t ω).1 (D.z_bounds t ω).2
          _ = _ := one_mul _
    _ = _ := by simp

theorem estimate_ms (D : Horizon P s k E B γ) :
    (∫ ω, (D.estimate ω - γ)^2 ∂P) ≤ (s+1 : ℝ)*B^2/(k+1 : ℝ) :=
  mean_square D.telescope D.cross_integrable D.orthogonal D.second_moment

theorem estimate_ms_supNorm (g : E (Fin.last s) → ℝ)
    (D : Horizon P s k E ‖g‖ γ) (horizon : D.H (Fin.last s) = g) :
    (∫ ω, (D.z (Fin.last s) ω*(∑ x, D.η (Fin.last s) ω x*g x) - γ)^2 ∂P) ≤
      (s+1 : ℝ)*‖g‖^2/(k+1 : ℝ) := by
  simpa only [estimate, horizon] using D.estimate_ms

theorem scaled_estimate_ms (D : Horizon P s k E B γ) :
    (∫ ω, (√(k+1 : ℝ)*(D.estimate ω-γ))^2 ∂P) ≤ (s+1 : ℝ)*B^2 := by
  have hn : 0 < (k+1 : ℝ) := by positivity
  simp_rw [mul_pow, Real.sq_sqrt hn.le]
  rw [integral_const_mul]
  calc
    _ ≤ (k+1 : ℝ) * ((s+1 : ℝ)*B^2/(k+1 : ℝ)) :=
      mul_le_mul_of_nonneg_left D.estimate_ms hn.le
    _ = _ := by field_simp

theorem predicted_ms (D : Horizon P s k E B γ) :
    (∫ ω, (D.predicted ω - γ)^2 ∂P) ≤ (s+1 : ℝ)*B^2/(k+1 : ℝ) := by
  classical
  let U := fun t ω => if t = Fin.last s then 0 else D.U t ω
  apply mean_square (U := U)
  · intro ω
    have hi := D.increment (Fin.last s) ω
    simp_rw [sub_mul, Finset.sum_sub_distrib] at hi
    have ht := D.telescope ω
    rw [Fin.sum_univ_castSucc] at ht
    simp [U, Fin.sum_univ_castSucc, predicted]
    linarith
  · intro i j
    by_cases hi : i = Fin.last s <;> by_cases hj : j = Fin.last s <;>
      simp [U, hi, hj, D.cross_integrable]
  · intro i j hij
    by_cases hi : i = Fin.last s <;> by_cases hj : j = Fin.last s <;>
      simp [U, hi, hj, D.orthogonal i j hij]
  · intro t
    by_cases ht : t = Fin.last s
    · simp [U, ht]; positivity
    · simpa [U, ht] using D.second_moment t

theorem predicted_consistent (D : (k : ℕ) → Horizon P s k E B γ) :
    TendstoInMeasure P (fun k => (D k).predicted) atTop (fun _ => γ) := by
  apply inMeasure_of_mean_square _ (fun k => (D k).predicted_ms)
  intro k
  have he (ω : Ω) : (D k).predicted ω - γ = ∑ i : Fin s, (D k).U i.castSucc ω := by
    have hi := (D k).increment (Fin.last s) ω
    simp_rw [sub_mul, Finset.sum_sub_distrib] at hi
    have ht := (D k).telescope ω
    rw [Fin.sum_univ_castSucc] at ht
    dsimp [predicted]
    linarith
  simp_rw [he, pow_two, Finset.sum_mul, Finset.mul_sum]
  exact integrable_finsetSum _ fun i _ => integrable_finsetSum _ fun j _ =>
    (D k).cross_integrable i.castSucc j.castSucc

theorem mass_consistent (D : (k : ℕ) → Horizon P s k E B γ)
    (hone : ∀ k x, (D k).H (Fin.last s) x = 1) :
    TendstoInMeasure P (fun k => (D k).z (Fin.last s)) atTop (fun _ => γ) := by
  have he (k : ℕ) : (D k).predicted = (D k).z (Fin.last s) := by
    funext ω
    simp [predicted, hone, (D k).weight_sum]
  simpa only [he] using predicted_consistent D

end Horizon

/-- Lemmas 5 and 6 at every test function on stage `t`. The equation
identifies the predictable terminal statistic with the incoming particle law.
The witness includes its own backward recursion and martingale moments. -/
structure PredictionModel {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω)
    (E : ℕ → Type*) [∀ r, Fintype (E r)] (t : ℕ) (ζ : ℝ) (μ : E t → ℝ)
    (z : ℕ → Ω → ℝ) (q : ℕ → Ω → E t → ℝ) where
  horizon : (g : E t → ℝ) → (k : ℕ) →
    Horizon P t k (fun r => E r.val) ‖g‖ (ζ * ∑ x, μ x * g x)
  predicted_eq : ∀ g k ω, (horizon g k).predicted ω = z k ω * ∑ x, q k ω x * g x

namespace PredictionModel

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {E : ℕ → Type*} [∀ r, Fintype (E r)] {t : ℕ} {ζ : ℝ} {μ : E t → ℝ}
  {z : ℕ → Ω → ℝ} {q : ℕ → Ω → E t → ℝ}

theorem test_consistent (D : PredictionModel P E t ζ μ z q) (g : E t → ℝ) :
    TendstoInMeasure P (fun k ω => z k ω * ∑ x, q k ω x * g x) atTop
      (fun _ => ζ * ∑ x, μ x * g x) := by
  apply TendstoInMeasure.congr_left _ (Horizon.predicted_consistent (D.horizon g))
  exact fun k => Eventually.of_forall (D.predicted_eq g k)

theorem mass_consistent (D : PredictionModel P E t ζ μ z q) (hq : ∀ k ω, ∑ x, q k ω x = 1)
    (hμ : ∑ x, μ x = 1) : TendstoInMeasure P z atTop (fun _ => ζ) := by
  simpa only [mul_one, hq, hμ] using D.test_consistent (fun _ => 1)

end PredictionModel

section Stages

/-- Induction over a finite list of stages. At each stage the one-step
characteristic-function error tends to zero. The empty partialSum has CF one. -/
theorem stage_induction (T : ℕ) (F : ℕ → ℕ → ℂ) (v : ℕ → ℝ) (θ : ℝ)
    (h₀ : ∀ k, F 0 k = 1)
    (hstep : ∀ t < T, Tendsto (fun k => F (t+1) k -
      cexp (-((θ ^ 2 / 2 * v t : ℝ) : ℂ)) * F t k) atTop (𝓝 0)) :
    ∀ t ≤ T, Tendsto (F t) atTop (𝓝 (cexp (-((θ ^ 2 / 2 * ∑ r ∈ Finset.range t, v r : ℝ) : ℂ)))) := by
  intro t
  induction t with
  | zero => simp [show F 0 = fun _ => 1 by funext k; exact h₀ k]
  | succ t ih =>
    intro ht
    have h := (hstep t (by omega)).add ((ih (by omega)).const_mul (cexp (-((θ ^ 2 / 2 * v t : ℝ) : ℂ))))
    simp only [sub_add_cancel, zero_add, ← Complex.exp_add, Finset.sum_range_succ]
      at h ⊢
    convert h using 2
    push_cast
    ring_nf

theorem pow_sub_le {a b : ℂ} (ha : ‖a‖ ≤ 1) (hb : ‖b‖ ≤ 1) (n : ℕ) :
    ‖a^n - b^n‖ ≤ n * ‖a - b‖ := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hpow : ‖a ^ n‖ ≤ 1 := by rw [norm_pow]; exact pow_le_one₀ (norm_nonneg _) ha
    calc
      ‖a^(n+1) - b^(n+1)‖ = ‖a^n * (a-b) + (a^n-b^n)*b‖ := by congr 1; ring
      _ ≤ ‖a^n * (a-b)‖ + ‖(a^n-b^n)*b‖ := norm_add_le _ _
      _ ≤ 1 * ‖a-b‖ + (n * ‖a-b‖) * 1 := by
        simp only [norm_mul]
        exact add_le_add (mul_le_mul_of_nonneg_right hpow (norm_nonneg _))
          (mul_le_mul ih hb (norm_nonneg _) (by positivity))
      _ = _ := by push_cast; ring

theorem phase_sub_le (x y : ℝ) :
    ‖cexp (I * x) - cexp (I * y)‖ ≤ min 2 |x-y| := by
  have h1 (u : ℝ) : ‖cexp (I * u)‖ = 1 := by simp [Complex.norm_exp]
  apply le_min
  · exact (norm_sub_le (cexp (I*x)) (cexp (I*y))).trans (by rw [h1, h1]; norm_num)
  · have h : cexp (I * x) - cexp (I * y) =
        cexp (I * y) * (cexp (I * ((x-y : ℝ) : ℂ)) - 1) := by
      rw [mul_sub, ← Complex.exp_add]
      push_cast
      ring_nf
    rw [h, norm_mul, h1, one_mul]
    exact Real.norm_exp_I_mul_ofReal_sub_one_le

/-- Bound a function on the unit interval by integrating a polynomial
majorant of the norm of its derivative. -/
private theorem norm_endpoint {F : ℝ → ℂ} {D : ℝ → ℂ} {b b' : ℝ → ℝ}
    (hF : ∀ t, HasDerivAt F (D t) t) (hb : ∀ t, HasDerivAt b (b' t) t)
    (hzero : ‖F 0‖ ≤ b 0) (hD : ∀ t ∈ Set.Ico (0 : ℝ) 1, ‖D t‖ ≤ b' t) :
    ‖F 1‖ ≤ b 1 :=
  image_norm_le_of_norm_deriv_right_le_deriv_boundary
    (fun t _ => (hF t).continuousAt.continuousWithinAt)
    (fun t _ => (hF t).hasDerivWithinAt) hzero hb hD ⟨zero_le_one, le_rfl⟩

private theorem exp_taylor_two {z : ℂ} (hz : z.re ≤ 0) :
    ‖cexp z - 1 - z - z ^ 2 / 2‖ ≤ ‖z‖ ^ 3 / 6 := by
  let F := fun t : ℝ => cexp (t * z) *
    (1 + (1 - (t : ℂ)) * z + ((1 - (t : ℂ)) * z) ^ 2 / 2) - (1 + z + z^2/2)
  have hd (t : ℝ) : HasDerivAt F (cexp (t*z) * z^3 * (1-(t:ℂ))^2/2) t := by
    have h := ((hasDerivAt_id (t : ℂ)).mul_const z)
    have g := ((hasDerivAt_id (t : ℂ)).const_sub 1).mul_const z
    convert (((h.cexp.mul ((g.const_add 1).add ((g.pow 2).div_const 2))).sub_const
      (1 + z + z^2/2)).comp_ofReal) using 1 <;> dsimp [F, id]
    ring
  have hb (t : ℝ) : HasDerivAt (fun t : ℝ => ‖z‖^3 * (1-(1-t)^3)/6)
      (‖z‖^3 * (1-t)^2/2) t := by
    convert (((((hasDerivAt_id t).const_sub 1).pow 3).const_sub 1).const_mul (‖z‖^3)).div_const 6
      using 1 <;> dsimp
    ring
  have hh := norm_endpoint hd hb (by simp [F]) (by
    intro t ht
    have he : ‖cexp ((t:ℂ)*z)‖ ≤ 1 := by
      rw [Complex.norm_exp, Real.exp_le_one_iff]
      simpa using mul_nonpos_of_nonneg_of_nonpos ht.1 hz
    have hid : (1-(t:ℂ)) = ((1-t : ℝ) : ℂ) := by push_cast; rfl
    simp only [norm_div, norm_mul, norm_pow, hid, Complex.norm_real, Real.norm_eq_abs,
      abs_of_nonneg (sub_nonneg.mpr ht.2.le), Complex.norm_ofNat]
    calc
      _ ≤ 1 * ‖z‖^3 * (1-t)^2 / 2 := by gcongr
      _ = _ := by ring)
  convert hh using 1 <;> simp [F]
  congr 1
  ring

theorem phase_taylor_three (x : ℝ) :
    ‖cexp ((x:ℂ)*I) - 1 - (x:ℂ)*I + (x:ℂ)^2/2‖ ≤ |x|^3/6 := by
  simpa [mul_pow, Complex.I_sq, norm_mul, neg_div] using
    (exp_taylor_two (z := (x:ℂ)*I) (by simp))

theorem exp_neg_taylor {y : ℝ} (hy : 0 ≤ y) : |Real.exp (-y)-1+y| ≤ y^2/2 := by
  have ht := Real.add_one_le_exp (-y)
  rw [abs_of_nonneg (by linarith)]
  have h := image_le_of_deriv_right_le_deriv_boundary
    (f := fun t : ℝ => Real.exp (-t)-1+t) (f' := fun t => 1-Real.exp (-t))
    (B := fun t : ℝ => t^2/2) (B' := fun t => t) (a := 0) (b := y)
  apply h (by fun_prop) _ (by simp) (by fun_prop) _ _ ⟨hy, le_rfl⟩
  · intro t _
    apply HasDerivAt.hasDerivWithinAt
    convert (((hasDerivAt_id t).neg.exp.sub_const 1).add (hasDerivAt_id t)) using 1 <;> simp
    all_goals ring_nf
    funext u
    simp
    ring
  · intro t _
    apply HasDerivAt.hasDerivWithinAt
    convert ((hasDerivAt_id t).pow 2).div_const 2 using 1 <;> simp
  · intro t _
    linarith [Real.add_one_le_exp (-t)]

end Stages

section FrozenLaw

variable {E : Type*} [Fintype E]

/-- Characteristic function of a single particle with the past held fixed. -/
def particleCF (q Y : E → ℝ) (w : ℝ) : ℂ :=
  ∑ x, (q x : ℂ) * cexp (((w * Y x : ℝ) : ℂ) * I)

theorem particleCF_norm (q Y : E → ℝ) (w : ℝ) (hq : ∀ x, 0 ≤ q x) (h1 : ∑ x, q x = 1) :
    ‖particleCF q Y w‖ ≤ 1 := by
  unfold particleCF
  refine (norm_sum_le _ _).trans ?_
  simp only [norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one, Complex.norm_real, Real.norm_eq_abs,
    abs_of_nonneg (hq _)]
  exact h1.le

theorem particleCF_error (q Y : E → ℝ) (w κ : ℝ) (hq : ∀ x, 0 ≤ q x)
    (h1 : ∑ x, q x = 1) (hm : ∑ x, q x * Y x = 0)
    (_hκ : 0 ≤ κ) (hb : ∀ x, |Y x| ≤ κ) :
    ‖particleCF q Y w - cexp (-((w ^ 2 * (∑ x, q x * Y x ^ 2) / 2 : ℝ) : ℂ))‖ ≤
      |w| ^ 3 * κ ^ 3 / 6 + w ^ 4 * κ ^ 4 / 8 := by
  let v := ∑ x, q x * Y x ^ 2
  have hv : 0 ≤ v := Finset.sum_nonneg fun x _ => mul_nonneg (hq x) (sq_nonneg _)
  have hv' : v ≤ κ ^ 2 := calc
    _ ≤ ∑ x, q x * κ ^ 2 := Finset.sum_le_sum fun x _ => by
      apply mul_le_mul_of_nonneg_left _ (hq x)
      simpa only [sq_abs] using pow_le_pow_left₀ (abs_nonneg (Y x)) (hb x) 2
    _ = _ := by rw [← Finset.sum_mul, h1, one_mul]
  let y := w^2*v/2
  have hy : 0 ≤ y := by dsimp [y]; positivity
  have h1c : ∑ x, (q x : ℂ) = 1 := by exact_mod_cast h1
  have hmc : ∑ x, (q x : ℂ) * Y x = 0 := by exact_mod_cast hm
  have hvc : ∑ x, (q x : ℂ) * (Y x : ℂ)^2 = (v : ℂ) := by simp [v]
  let rem := fun x => cexp (((w*Y x : ℝ):ℂ)*I) - 1 - ((w*Y x : ℝ):ℂ)*I + ((w*Y x : ℝ):ℂ)^2/2
  have heq : particleCF q Y w - (1 - (y:ℂ)) = ∑ x, (q x : ℂ) * rem x := by
    have term (x : E) : (q x : ℂ) * rem x =
        (q x : ℂ) * cexp (((w*Y x : ℝ):ℂ)*I) - q x -
        ((q x : ℂ)*Y x) * ((w : ℂ)*I) +
        ((q x : ℂ)*(Y x : ℂ)^2) * ((w : ℂ)^2/2) := by dsimp [rem]; push_cast; ring
    simp only [term, Finset.sum_add_distrib, Finset.sum_sub_distrib,
      ← Finset.sum_mul, h1c, hmc, hvc, particleCF, y]
    push_cast
    ring
  have bound : ‖particleCF q Y w - (1 - (y : ℂ))‖ ≤ |w| ^ 3 * κ ^ 3 / 6 := by
    rw [heq]
    calc
      _ ≤ ∑ x, ‖(q x : ℂ) * rem x‖ := norm_sum_le _ _
      _ ≤ ∑ x, q x * (|w|^3 * κ^3 / 6) := by
        apply Finset.sum_le_sum
        intro x _
        rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (hq x)]
        apply mul_le_mul_of_nonneg_left _ (hq x)
        refine (phase_taylor_three (w*Y x)).trans ?_
        rw [abs_mul, mul_pow]
        gcongr
        exact hb x
      _ = _ := by rw [← Finset.sum_mul, h1, one_mul]
  have gauss : ‖(1-(y:ℂ)) - cexp (-(y:ℂ))‖ ≤ w^4 * κ^4 / 8 := by
    have e : (1-(y:ℂ)) - cexp (-(y:ℂ)) = -((Real.exp (-y) - 1 + y : ℝ) : ℂ) := by
      push_cast
      ring
    rw [e, norm_neg, Complex.norm_real, Real.norm_eq_abs]
    refine (exp_neg_taylor hy).trans ?_
    calc
      y^2/2 = w^4*v^2/8 := by dsimp [y]; ring
      _ ≤ w^4*(κ^2)^2/8 := by gcongr
      _ = _ := by ring
  exact (norm_sub_le_norm_sub_add_norm_sub _ (1-(y:ℂ)) _).trans (add_le_add bound gauss)

/-- Freezing the past gives a product law. This finite identity turns its
joint characteristic function into the power of a one-particle CF. -/
theorem iid_particleCF (N : ℕ) (q Y : E → ℝ) (w : ℝ) :
    (∑ xs : Fin N → E, (∏ i, (q (xs i) : ℂ)) *
      cexp (((∑ i, w * Y (xs i) : ℝ) : ℂ) * I)) = (particleCF q Y w)^N := by
  classical
  simp only [Complex.ofReal_sum, Finset.sum_mul, Complex.exp_sum, ← Finset.prod_mul_distrib]
  simpa [particleCF] using (Fintype.prod_sum (fun (_ : Fin N) (x : E) =>
    (q x : ℂ) * cexp (((w * Y x : ℝ) : ℂ) * I))).symm

end FrozenLaw

section OneStage

theorem stage_rate {N : ℕ} (hN : 0 < N) {z κ θ : ℝ} (hz : 0 ≤ z) (hz' : z ≤ 1)
    (hκ : 0 ≤ κ) :
    N * (|θ*z/√N|^3 * κ^3/6 + (θ*z/√N)^4 * κ^4/8) ≤
      |θ|^3 * κ^3/(6*√N) + θ^4 * κ^4/(8*N) := by
  have hn : 0 < (N:ℝ) := by exact_mod_cast hN
  have hs := Real.sqrt_pos.2 hn
  have he := Real.sq_sqrt hn.le
  rw [abs_div, abs_mul, abs_of_nonneg hz, abs_of_pos hs, div_pow, mul_pow, div_pow, mul_pow]
  have h3 := pow_le_one₀ hz hz' (n := 3)
  have h4 := pow_le_one₀ hz hz' (n := 4)
  calc
    _ ≤ (N:ℝ) * (|θ|^3 * 1 / (√N)^3 * κ^3/6 + θ^4 * 1 / (√N)^4 * κ^4/8) := by gcongr
    _ = _ := by
      generalize hr : √(N:ℝ) = r at *
      rw [← he]
      field_simp

/-- Integrated formulation of the conditional iid law on the finite state
space. A test may depend on the entire past, including its random weights. -/
def CondIID {Ω E : Type*} [mΩ : MeasurableSpace Ω] [Fintype E] {N : ℕ}
    (P : Measure Ω) (past : MeasurableSpace Ω) (X : Ω → Fin N → E)
    (q : Ω → E → ℝ) : Prop :=
  ∀ G : Ω → (Fin N → E) → ℂ, (∀ xs, Measurable[past] (fun ω => G ω xs)) →
    (∃ C : ℝ, ∀ ω xs, ‖G ω xs‖ ≤ C) →
    (∫ ω, G ω (X ω) ∂P) =
      ∫ ω, ∑ xs : Fin N → E, (∏ i, (q ω (xs i) : ℂ)) * G ω xs ∂P

theorem frozen_stage {E : Type*} [Fintype E] {N : ℕ} (hN : 0 < N)
    (q Y : E → ℝ) {θ z κ : ℝ} (hq : ∀ x, 0 ≤ q x) (h1 : ∑ x, q x = 1)
    (hm : ∑ x, q x * Y x = 0) (hb : ∀ x, |Y x| ≤ κ) (hκ : 0 ≤ κ)
    (hz : 0 ≤ z) (hz' : z ≤ 1) :
    ‖(particleCF q Y (θ*z/√N))^N -
      cexp (-((θ^2 * (z^2 * ∑ x, q x * Y x^2) / 2 : ℝ) : ℂ))‖ ≤
      |θ|^3 * κ^3/(6*√N) + θ^4 * κ^4/(8*N) := by
  let w := θ*z/√N
  let v := ∑ x, q x * Y x^2
  have hv : 0 ≤ v := Finset.sum_nonneg fun x _ => mul_nonneg (hq x) (sq_nonneg _)
  have hn : 0 < (N : ℝ) := by exact_mod_cast hN
  have he : cexp (-((θ^2 * (z^2 * v) / 2 : ℝ) : ℂ)) =
      cexp (-((w^2 * v / 2 : ℝ) : ℂ)) ^ N := by
    rw [← Complex.exp_nat_mul]
    congr 1
    norm_cast
    dsimp [w]
    rw [div_pow, Real.sq_sqrt hn.le]
    field_simp
  change ‖(particleCF q Y w)^N - cexp (-((θ^2 * (z^2 * v) / 2 : ℝ) : ℂ))‖ ≤ _
  rw [he]
  have hG : ‖cexp (-((w^2 * v / 2 : ℝ) : ℂ))‖ ≤ 1 := by
    rw [Complex.norm_exp, Real.exp_le_one_iff]
    simp only [Complex.neg_re, Complex.ofReal_re, neg_nonpos]
    positivity
  exact (pow_sub_le (particleCF_norm q Y w hq h1) hG N).trans
    ((mul_le_mul_of_nonneg_left (particleCF_error q Y w κ hq h1 hm hκ hb) hn.le).trans
      (stage_rate hN hz hz' hκ))

end OneStage

section Integrated

variable {Ω E : Type*} [m : MeasurableSpace Ω] [Fintype E] {P : Measure Ω}
  [IsProbabilityMeasure P] {N : ℕ}

private lemma bounded_integrable {F : Ω → ℂ} (hm : Measurable F) {C : ℝ}
    (h : ∀ ω, ‖F ω‖ ≤ C) : Integrable F P :=
  (integrable_const C).mono' hm.aestronglyMeasurable (Eventually.of_forall h)

theorem integrated_stage {past : MeasurableSpace Ω} (hN : 0 < N) (hle : past ≤ m)
    {X : Ω → Fin N → E} {q Y : Ω → E → ℝ} (law : CondIID (mΩ := m) P past X q)
    {z S : Ω → ℝ} (hmq : ∀ x, Measurable[past] (fun ω => q ω x))
    (hmY : ∀ x, Measurable[past] (fun ω => Y ω x)) (hmz : Measurable[past] z)
    (hmS : Measurable[past] S) (θ κ : ℝ) (hκ : 0 ≤ κ)
    (hq : ∀ ω x, 0 ≤ q ω x) (h1 : ∀ ω, ∑ x, q ω x = 1)
    (hcent : ∀ ω, ∑ x, q ω x * Y ω x = 0) (hY : ∀ ω x, |Y ω x| ≤ κ)
    (hz : ∀ ω, 0 ≤ z ω) (hz' : ∀ ω, z ω ≤ 1) :
    let U := fun ω => z ω / N * ∑ i, Y ω (X ω i)
    let v := fun ω => z ω ^ 2 * ∑ x, q ω x * Y ω x ^ 2
    ‖(∫ ω, cexp (((θ*(S ω + √N*U ω) : ℝ):ℂ)*I) ∂P) -
      ∫ ω, cexp (((θ*S ω : ℝ):ℂ)*I) * cexp (-((θ^2*v ω/2 : ℝ):ℂ)) ∂P‖ ≤
      |θ|^3*κ^3/(6*√N) + θ^4*κ^4/(8*N) := by
  classical
  let _ : MeasurableSpace Ω := m
  dsimp only
  let w := fun ω => θ*z ω/√N
  let A := fun ω => cexp (((θ*S ω : ℝ):ℂ)*I)
  let B := fun ω => (particleCF (q ω) (Y ω) (w ω))^N
  let D := fun ω => cexp (-((θ^2*(z ω^2*∑ x, q ω x * Y ω x^2)/2 : ℝ):ℂ))
  let G := fun ω (xs : Fin N → E) => A ω * cexp (((∑ i, w ω * Y ω (xs i) : ℝ):ℂ)*I)
  have hn : 0 < (N : ℝ) := by exact_mod_cast hN
  have hA (ω) : ‖A ω‖ = 1 := by simp [A, Complex.norm_exp]
  have hf := law G (by
    intro xs
    dsimp [G, A, w]
    fun_prop) ⟨1, fun ω xs => by simp [G, hA, Complex.norm_exp]⟩
  have hreal (ω) : θ*(S ω + √N*(z ω / N * ∑ i, Y ω (X ω i))) =
      θ*S ω + ∑ i, w ω * Y ω (X ω i) := by
    dsimp [w]
    rw [← Finset.mul_sum]
    have hs := Real.sq_sqrt hn.le
    generalize he : √(N:ℝ) = r at *
    rw [← hs]
    have hr : r ≠ 0 := by intro h; simp [h] at hs; linarith
    field_simp
  have hf' (ω) : (∑ xs, (∏ i, (q ω (xs i) : ℂ)) * G ω xs) = A ω * B ω := by
    dsimp [G, B]
    rw [← iid_particleCF, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro xs _
    ring
  simp_rw [hf'] at hf
  have hmS' : Measurable[m] S := hmS.mono hle le_rfl
  have hmA : Measurable A := by dsimp [A]; fun_prop
  have hmz' := hmz.mono hle le_rfl
  have hmq' (x) := (hmq x).mono hle le_rfl
  have hmY' (x) := (hmY x).mono hle le_rfl
  have hmB : Measurable B := by dsimp [B, particleCF, w]; fun_prop
  have hmD : Measurable D := by dsimp [D]; fun_prop
  have hB (ω) : ‖B ω‖ ≤ 1 := by
    dsimp [B]
    rw [norm_pow]
    exact pow_le_one₀ (norm_nonneg _) (particleCF_norm _ _ _ (hq ω) (h1 ω))
  have hD (ω) : ‖D ω‖ ≤ 1 := by
    dsimp [D]
    rw [Complex.norm_exp, Real.exp_le_one_iff]
    simp only [Complex.neg_re, Complex.ofReal_re, neg_nonpos]
    exact div_nonneg (mul_nonneg (sq_nonneg _) (mul_nonneg (sq_nonneg _)
      (Finset.sum_nonneg fun x _ => mul_nonneg (hq ω x) (sq_nonneg _)))) (by norm_num)
  change ‖_ - ∫ ω, A ω * D ω ∂P‖ ≤ _
  have eqG (ω) : cexp (((θ*(S ω + √N*(z ω/N*∑ i, Y ω (X ω i))) : ℝ):ℂ)*I) =
      G ω (X ω) := by simp [G, A, hreal, add_mul, Complex.exp_add]
  simp_rw [eqG]
  rw [hf, ← integral_sub (μ := P) (f := fun ω => A ω * B ω) (g := fun ω => A ω * D ω)
    (bounded_integrable (F := fun ω => A ω * B ω) (hmA.mul hmB)
      (fun ω => by simpa [norm_mul, hA] using hB ω))
    (bounded_integrable (F := fun ω => A ω * D ω) (hmA.mul hmD)
      (fun ω => by simpa [norm_mul, hA] using hD ω))]
  apply (norm_integral_le_of_norm_le_const (C := |θ|^3*κ^3/(6*√N) + θ^4*κ^4/(8*N)) ?_).trans
  · simp
  · filter_upwards with ω
    rw [← mul_sub, norm_mul, hA, one_mul]
    exact frozen_stage hN _ _ (hq ω) (h1 ω) (hcent ω) (hY ω) hκ (hz ω) (hz' ω)

end Integrated

/-- The truncation estimate of Step 5. On the exceptional set use the
diameter of the unit circle. On its complement use the phase difference
and the uniform second moment. -/
theorem phase_perturbation {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {s : Set Ω} (hs : MeasurableSet s)
    {x y b : Ω → ℝ} (hx : Measurable x) (hy : Measurable y) (hb : MemLp b 2 P)
    {δ C : ℝ} (hδ : 0 ≤ δ) (hC : (∫ ω, b ω ^ 2 ∂P) ≤ C)
    (hxy : ∀ ω ∉ s, |x ω - y ω| ≤ δ*b ω) (hn : ∀ ω, 0 ≤ b ω) :
    ‖(∫ ω, cexp (I*x ω) ∂P) - ∫ ω, cexp (I*y ω) ∂P‖ ≤ 2 * P.real s + δ * √C := by
  have hi {f : Ω → ℝ} (hf : Measurable f) : Integrable (fun ω => cexp (I*f ω)) P :=
    bounded_integrable (by fun_prop) (C := 1) (fun ω => (Complex.norm_exp_I_mul_ofReal _).le)
  have he : (∫ ω, b ω ∂P) ≤ √C := by
    apply Real.le_sqrt_of_sq_le
    have hv := variance_nonneg b P
    rw [variance_eq_sub hb] at hv
    simp only [Pi.pow_apply] at hv
    linarith
  have hmaj : Integrable (fun ω => s.indicator (fun _ : Ω => (2:ℝ)) ω + δ*b ω) P :=
    ((integrable_const _).indicator hs).add ((hb.integrable (by norm_num)).const_mul _)
  rw [← integral_sub (hi hx) (hi hy)]
  calc
    _ ≤ ∫ ω, s.indicator (fun _ : Ω => (2:ℝ)) ω + δ*b ω ∂P := by
      apply norm_integral_le_of_norm_le hmaj
      filter_upwards with ω
      have h := phase_sub_le (x ω) (y ω)
      by_cases hw : ω ∈ s
      · rw [Set.indicator_of_mem hw]
        exact (h.trans (min_le_left _ _)).trans (le_add_of_nonneg_right (mul_nonneg hδ (hn ω)))
      · rw [Set.indicator_of_notMem hw, zero_add]
        exact (h.trans (min_le_right _ _)).trans (hxy ω hw)
    _ = 2 * P.real s + δ * ∫ ω, b ω ∂P := by
      rw [integral_add ((integrable_const _).indicator hs) ((hb.integrable (by norm_num)).const_mul _),
        integral_indicator hs, setIntegral_const, integral_const_mul]
      simp [mul_comm]
    _ ≤ _ := add_le_add le_rfl (mul_le_mul_of_nonneg_left he hδ)

section VarianceReplacement

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

private theorem exp_neg_sub_le_aux {x y : ℝ} (hx : 0 ≤ x) (hxy : x ≤ y) :
    |Real.exp (-x) - Real.exp (-y)| ≤ min 1 |x-y| := by
  have hdiff := Real.exp_le_exp.mpr (neg_le_neg hxy)
  have hx' := Real.exp_le_one_iff.mpr (neg_nonpos.mpr hx)
  rw [abs_of_nonneg (sub_nonneg.mpr hdiff), abs_of_nonpos (sub_nonpos.mpr hxy)]
  apply le_min
  · linarith [Real.exp_pos (-y)]
  · have hp := Real.one_sub_le_exp_neg (y-x)
    have h := mul_le_mul_of_nonneg_left hp (Real.exp_nonneg (-x))
    rw [← Real.exp_add, show -x + -(y-x) = -y by ring] at h
    nlinarith [mul_le_mul_of_nonneg_right hx' (sub_nonneg.mpr hxy)]

theorem exp_neg_sub_le {x y : ℝ} (hx : 0 ≤ x) (hy : 0 ≤ y) :
    |Real.exp (-x) - Real.exp (-y)| ≤ min 1 |x-y| := by
  rcases le_total x y with h | h
  · exact exp_neg_sub_le_aux hx h
  · simpa only [abs_sub_comm (Real.exp (-y)), abs_sub_comm y] using exp_neg_sub_le_aux hy h

def damping (θ v : ℝ) : ℂ := cexp (-((θ^2/2*v : ℝ):ℂ))

private theorem norm_damping_le (θ : ℝ) {v : ℝ} (hv : 0 ≤ v) : ‖damping θ v‖ ≤ 1 := by
  rw [damping, Complex.norm_exp, Real.exp_le_one_iff]
  simp only [Complex.neg_re, Complex.ofReal_re, neg_nonpos]
  positivity

/-- A bounded predictable multiplier can vary arbitrarily with the particle
count. Only the conditional variance needs to converge in probability. -/
theorem replace_variance {v : ℕ → Ω → ℝ} {v₀ θ : ℝ} {A : ℕ → Ω → ℂ}
    (hm : ∀ k, Measurable (v k)) (hA : ∀ k, Measurable (A k)) (hb : ∀ k ω, ‖A k ω‖ ≤ 1)
    (hv : ∀ k ω, 0 ≤ v k ω) (hv₀ : 0 ≤ v₀)
    (h : TendstoInMeasure P v atTop (fun _ => v₀)) :
    Tendsto (fun k => (∫ ω, A k ω * damping θ (v k ω) ∂P) -
      damping θ v₀ * ∫ ω, A k ω ∂P) atTop (𝓝 0) := by
  have hmeas (k) : Measurable (fun ω => damping θ (v k ω)) := by unfold damping; fun_prop
  have hi (k) : Integrable (fun ω => A k ω * damping θ (v k ω)) P := by
    apply bounded_integrable ((hA k).mul (hmeas k)) (C := 1)
    intro ω
    change ‖A k ω * damping θ (v k ω)‖ ≤ 1
    rw [norm_mul]
    exact (mul_le_of_le_one_right (norm_nonneg _) (norm_damping_le θ (hv k ω))).trans (hb k ω)
  have hAint (k) := bounded_integrable (P := P) (hA k) (hb k)
  simp_rw [mul_comm (damping θ v₀) (∫ _, _ ∂P), ← integral_mul_const,
    ← integral_sub (hi _) ((hAint _).mul_const _), ← mul_sub]
  apply tendsto_of_subseq_tendsto
  intro u hu
  obtain ⟨r, _, hr⟩ := (h.comp hu).exists_seq_tendsto_ae
  refine ⟨r, ?_⟩
  convert tendsto_integral_of_dominated_convergence (μ := P) (fun _ => (2:ℝ))
    (F := fun n ω => A (u (r n)) ω * (damping θ (v (u (r n)) ω) - damping θ v₀))
    (f := fun _ => (0:ℂ)) (by intro n; fun_prop) (integrable_const _) ?_ ?_ using 1
  · simp
  · intro n
    filter_upwards with ω
    rw [norm_mul]
    have H := norm_sub_le (damping θ (v (u (r n)) ω)) (damping θ v₀)
    exact (mul_le_mul_of_nonneg_right (hb _ _) (norm_nonneg _)).trans (by
      linarith [norm_damping_le θ (hv (u (r n)) ω), norm_damping_le θ hv₀])
  · filter_upwards [hr] with ω hω
    have hd : Continuous (damping θ) := by unfold damping; fun_prop
    have hz := ((hd.continuousAt.tendsto.comp hω).sub_const (damping θ v₀))
    simp only [sub_self] at hz
    apply tendsto_zero_iff_norm_tendsto_zero.mpr
    simp only [norm_mul]
    exact squeeze_zero (fun _ => by positivity)
      (fun n => (mul_le_mul_of_nonneg_right (hb _ _) (norm_nonneg _)).trans_eq (one_mul _))
      (tendsto_zero_iff_norm_tendsto_zero.mp hz)

end VarianceReplacement

section ScalarLimit

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

private theorem rate_tendsto (θ κ : ℝ) :
    Tendsto (fun k : ℕ => |θ|^3*κ^3 / (6*√(k+1 : ℝ)) +
      θ^4*κ^4 / (8*(k+1 : ℝ))) atTop (𝓝 0) := by
  have hn : Tendsto (fun k : ℕ => (k+1 : ℝ)) atTop atTop := by
    simpa [Function.comp_def] using (tendsto_natCast_atTop_atTop (R := ℝ)).comp (tendsto_add_atTop_nat 1)
  have h := ((tendsto_const_nhds (x := |θ|^3*κ^3/6)).div_atTop
    (Real.tendsto_sqrt_atTop.comp hn)).add ((tendsto_const_nhds (x := θ^4*κ^4/8)).div_atTop hn)
  simpa [div_div, mul_comm] using h

/-- The integrated estimate and stability of the predictable variances
give convergence for every partialSum, starting with the trivial past. -/
theorem scalar_clt (n : ℕ) (S v : ℕ → ℕ → Ω → ℝ) (v₀ : ℕ → ℝ) (θ κ : ℝ)
    (hmS : ∀ t k, Measurable (S t k)) (hmv : ∀ t k, Measurable (v t k))
    (hS₀ : ∀ k ω, S 0 k ω = 0)
    (hnn : ∀ t < n, ∀ k ω, 0 ≤ v t k ω) (hv₀ : ∀ t < n, 0 ≤ v₀ t)
    (hv : ∀ t < n, TendstoInMeasure P (v t) atTop (fun _ => v₀ t))
    (oneStage : ∀ t < n, ∀ k : ℕ,
      ‖(∫ ω, cexp (((θ*S (t+1) k ω : ℝ):ℂ)*I) ∂P) -
        ∫ ω, cexp (((θ*S t k ω : ℝ):ℂ)*I)*damping θ (v t k ω) ∂P‖ ≤
          |θ|^3*κ^3/(6*√(k+1:ℝ)) + θ^4*κ^4/(8*(k+1:ℝ))) :
    ∀ t ≤ n, Tendsto (fun k => ∫ ω, cexp (((θ*S t k ω : ℝ):ℂ)*I) ∂P) atTop
      (𝓝 (damping θ (∑ r ∈ Finset.range t, v₀ r))) := by
  apply stage_induction
  · intro k
    simp [hS₀]
  · intro t ht
    let A := fun k ω => cexp (((θ*S t k ω : ℝ):ℂ)*I)
    have hA : ∀ k, Measurable (A k) := by intro k; dsimp [A]; fun_prop
    have hB : ∀ k ω, ‖A k ω‖ ≤ 1 := by simp [A, Complex.norm_exp]
    have hr := replace_variance (θ := θ) (hmv t) hA hB (hnn t ht) (hv₀ t ht) (hv t ht)
    have hs := tendsto_zero_iff_norm_tendsto_zero.mpr (squeeze_zero
      (fun k => norm_nonneg _) (oneStage t ht) (rate_tendsto θ κ))
    simpa [A, damping] using hs.add hr

end ScalarLimit

/-- A scalar projection of the martingale array. Index `t` names the stage
and `k` names a run with `k+1` particles. `past t k` is the information
immediately before this stage (trivial at the initial sampling stage). -/
structure StageArray {Ω : Type*} [m : MeasurableSpace Ω] (P : Measure Ω)
    (E : ℕ → Type*) [∀ t, Fintype (E t)] (n : ℕ) (κ : ℝ) where
  past : ℕ → ℕ → MeasurableSpace Ω
  past_le : ∀ t k, past t k ≤ m
  X : (t k : ℕ) → Ω → Fin (k+1) → E t
  q : (t : ℕ) → ℕ → Ω → E t → ℝ
  Y : (t : ℕ) → ℕ → Ω → E t → ℝ
  z : ℕ → ℕ → Ω → ℝ
  U : ℕ → ℕ → Ω → ℝ
  iid : ∀ t < n, ∀ k, CondIID P (past t k) (X t k) (q t k)
  q_meas : ∀ t k x, Measurable[past t k] (fun ω => q t k ω x)
  Y_meas : ∀ t k x, Measurable[past t k] (fun ω => Y t k ω x)
  z_meas : ∀ t k, Measurable[past t k] (z t k)
  U_meas : ∀ t k, Measurable (U t k)
  predictable_sum : ∀ t k, Measurable[past t k] (fun ω => ∑ r ∈ Finset.range t, U r k ω)
  q_nonnegative : ∀ t k ω x, 0 ≤ q t k ω x
  mass_one : ∀ t k ω, ∑ x, q t k ω x = 1
  center : ∀ t k ω, ∑ x, q t k ω x * Y t k ω x = 0
  bound : ∀ t k ω x, |Y t k ω x| ≤ κ
  weight : ∀ t k ω, z t k ω ∈ Set.Icc (0:ℝ) 1
  empirical : ∀ t < n, ∀ k ω, U t k ω = z t k ω / (k+1 : ℝ) * ∑ i, Y t k ω (X t k ω i)

namespace StageArray

variable {Ω : Type*} [m : MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
  {E : ℕ → Type*} [∀ t, Fintype (E t)] {n : ℕ} {κ : ℝ}

def partialSum (D : StageArray P E n κ) (t k : ℕ) (ω : Ω) : ℝ :=
  √(k+1 : ℝ) * ∑ r ∈ Finset.range t, D.U r k ω

def variance (D : StageArray P E n κ) (t k : ℕ) (ω : Ω) : ℝ :=
  D.z t k ω ^ 2 * ∑ x, D.q t k ω x * D.Y t k ω x ^ 2

/-- Step 2 applied to a backward observable and its square. The centered
particles in `D` need only agree with the corresponding finite-law means. -/
theorem variance_limit (D : StageArray P E n κ) (t : ℕ) (H : E t → ℝ)
    (ζ m₁ m₂ : ℝ)
    (centeredY : ∀ k ω x, D.Y t k ω x = H x - ∑ y, D.q t k ω y * H y)
    (hz : TendstoInMeasure P (D.z t) atTop (fun _ => ζ))
    (h₁ : TendstoInMeasure P (fun k ω => D.z t k ω * ∑ x, D.q t k ω x * H x)
      atTop (fun _ => ζ*m₁))
    (h₂ : TendstoInMeasure P (fun k ω => D.z t k ω * ∑ x, D.q t k ω x * H x^2)
      atTop (fun _ => ζ*m₂)) :
    TendstoInMeasure P (D.variance t) atTop (fun _ => ζ^2*(m₂-m₁^2)) := by
  have mz (k) := (D.z_meas t k).mono (D.past_le t k) le_rfl
  have mq (k) (x) := (D.q_meas t k x).mono (D.past_le t k) le_rfl
  have h := variance_inMeasure mz (a := fun k ω => D.z t k ω * ∑ x, D.q t k ω x * H x^2)
    (b := fun k ω => D.z t k ω * ∑ x, D.q t k ω x * H x)
    (by intro k; fun_prop) (by intro k; fun_prop) hz h₂ h₁
  apply TendstoInMeasure.congr_left _ h
  intro k
  filter_upwards with ω
  dsimp [variance]
  simp only [centeredY, centered_second_moment _ _ (D.mass_one t k ω)]
  ring

theorem projected_variance_consistent {ι : Type*} [Fintype ι] (D : StageArray P E n κ)
    (t : ℕ) (ζ : ℝ) (μ : E t → ℝ) (hμ : ∑ x, μ x = 1) (H : ι → E t → ℝ) (a : ι → ℝ)
    (model : PredictionModel P E t ζ μ (D.z t) (D.q t))
    (centeredY : ∀ k ω x, D.Y t k ω x = (∑ j, a j * H j x) -
        ∑ y, D.q t k ω y * ∑ j, a j * H j y) :
    TendstoInMeasure P (D.variance t) atTop
      (fun _ => ζ^2 * ∑ x, μ x * (a ⬝ᵥ centered μ H x)^2) := by
  let f := fun x => ∑ j, a j * H j x
  have h := D.variance_limit t f ζ _ _ centeredY (model.mass_consistent (D.mass_one t) hμ)
    (model.test_consistent f) (model.test_consistent (fun x => f x^2))
  simpa only [centered_projection, ← centered_second_moment μ f hμ] using h

theorem prefix_clt (D : StageArray P E n κ) (hκ : 0 ≤ κ) (θ : ℝ) (v : ℕ → ℝ)
    (hv : ∀ t < n, TendstoInMeasure P (D.variance t) atTop (fun _ => v t))
    (hv₀ : ∀ t < n, 0 ≤ v t) :
    ∀ t ≤ n, Tendsto (fun k => ∫ ω, cexp (((θ * D.partialSum t k ω : ℝ):ℂ)*I) ∂P) atTop
      (𝓝 (damping θ (∑ r ∈ Finset.range t, v r))) := by
  refine scalar_clt n D.partialSum D.variance v θ κ ?_ ?_ ?_ ?_ hv₀ hv ?_
  · intro t k
    exact measurable_const.mul ((D.predictable_sum t k).mono (D.past_le t k) le_rfl)
  · intro t k
    have mz := (D.z_meas t k).mono (D.past_le t k) le_rfl
    have mq (x) := (D.q_meas t k x).mono (D.past_le t k) le_rfl
    have my (x) := (D.Y_meas t k x).mono (D.past_le t k) le_rfl
    change Measurable (fun ω => D.z t k ω ^ 2 * ∑ x, D.q t k ω x * D.Y t k ω x ^ 2)
    fun_prop
  · simp [partialSum]
  · intro t _ k ω
    exact mul_nonneg (sq_nonneg _) (Finset.sum_nonneg fun x _ =>
      mul_nonneg (D.q_nonnegative t k ω x) (sq_nonneg _))
  · intro t ht k
    have hs : Measurable[D.past t k] (D.partialSum t k) :=
      measurable_const.mul (D.predictable_sum t k)
    have hi := integrated_stage (Nat.zero_lt_succ k) (D.past_le t k) (D.iid t ht k)
      (D.q_meas t k) (D.Y_meas t k) (D.z_meas t k) hs θ κ hκ
      (D.q_nonnegative t k) (D.mass_one t k) (D.center t k) (D.bound t k)
      (fun ω => (D.weight t k ω).1) (fun ω => (D.weight t k ω).2)
    have hnext (ω) : D.partialSum (t+1) k ω = D.partialSum t k ω +
        √(k+1 : ℝ)*(D.z t k ω/(k+1 : ℝ) * ∑ i, D.Y t k ω (D.X t k ω i)) := by
      simp [partialSum, Finset.sum_range_succ, mul_add, D.empirical t ht]
    simpa [hnext, damping, variance, div_mul_eq_mul_div] using hi

end StageArray

abbrev Vector (d : ℕ) := EuclideanSpace ℝ (Fin d)

/-- Coordinate zero is the evidence error. The PIP errors are multiplied
by the unnormalised terminal mass before applying the martingale CLT. -/
def particleVector {p : ℕ} (k : ℕ) (c z : ℝ) (estimate pip : Fin p → ℝ) : Vector (p+1) :=
  WithLp.toLp 2 (Fin.cases (√(k+1 : ℝ)*(z-c))
    (fun j => √(k+1 : ℝ)*z*(estimate j-pip j)))

def terminalTest {p : ℕ} {E : Type*} (h : Fin p → E → ℝ) (pip : Fin p → ℝ) :
    Fin (p+1) → E → ℝ := Fin.cases (fun _ => 1) (fun j x => h j x - pip j)

theorem terminalTest_bound {p : ℕ} {E : Type*} {h : Fin p → E → ℝ} {pip : Fin p → ℝ}
    (hh : ∀ j x, h j x ∈ Set.Icc (0:ℝ) 1) (hp : ∀ j, pip j ∈ Set.Icc (0:ℝ) 1)
    (j : Fin (p+1)) (x : E) : |terminalTest h pip j x| ≤ 1 := by
  refine Fin.cases ?_ (fun i => ?_) j
  · simp [terminalTest]
  · simp only [terminalTest, Fin.cases_succ, abs_le]
    constructor <;> linarith [(hh i x).1, (hh i x).2, (hp i).1, (hp i).2]

theorem projection_bound {ι E : Type*} [Fintype ι] (H : ι → E → ℝ)
    (hH : ∀ j x, |H j x| ≤ 1) (a : ι → ℝ) (x : E) :
    |∑ j, a j * H j x| ≤ ∑ j, |a j| := by
  calc
    _ ≤ ∑ j, |a j * H j x| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ _ := Finset.sum_le_sum fun j _ => by
      rw [abs_mul]
      exact mul_le_of_le_one_right (abs_nonneg _) (hH j x)

theorem terminal_projection {p : ℕ} {E : Type*} [Fintype E]
    (k : ℕ) (c z : ℝ) (q : E → ℝ) (hq : ∑ x, q x = 1)
    (h : Fin p → E → ℝ) (pip : Fin p → ℝ) (a : Vector (p+1)) :
    √(k+1 : ℝ) * (z * (∑ x, q x * ∑ j, a j * terminalTest h pip j x) - a 0*c) =
      inner ℝ a (particleVector k c z (fun j => ∑ x, q x*h j x) pip) := by
  have hm (j : Fin p) : (∑ x, q x * (h j x - pip j)) = (∑ x, q x * h j x) - pip j := by
    simp [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul, hq]
  have he : (∑ x, q x * ∑ j, a j * terminalTest h pip j x) =
      a 0 + ∑ j : Fin p, a j.succ * ((∑ x, q x*h j x) - pip j) := by
    simp_rw [Finset.mul_sum]
    rw [Finset.sum_comm, Fin.sum_univ_succ]
    simp only [terminalTest, Fin.cases_zero, Fin.cases_succ, mul_one, ← Finset.sum_mul, hq, one_mul]
    congr 1
    apply Finset.sum_congr rfl
    intro j _
    rw [← hm, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro x _
    ring
  rw [he, PiLp.inner_apply, Fin.sum_univ_succ]
  simp only [particleVector, PiLp.toLp_apply, Fin.cases_zero, Fin.cases_succ,
    RCLike.inner_apply, conj_trivial]
  simp only [mul_add, mul_sub, Finset.mul_sum]
  ring_nf
  try congr 1
  all_goals try apply Finset.sum_congr rfl
  all_goals intros
  all_goals ring_nf
  simp only [Finset.mul_sum]
  congr 1
  apply Finset.sum_congr rfl
  intros
  ring

theorem vector_second_moment {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {p T : ℕ} (V : Ω → Vector (p+1))
    (hi : ∀ j, Integrable (fun ω => (V ω j)^2) P)
    (h : ∀ j, (∫ ω, (V ω j)^2 ∂P) ≤ T+1) :
    (∫ ω, ‖V ω‖^2 ∂P) ≤ (p+1 : ℝ)*(T+1) := by
  simp_rw [EuclideanSpace.real_norm_sq_eq]
  rw [integral_finsetSum _ (fun i _ => hi i)]
  simpa [mul_add] using (Finset.sum_le_sum (s := Finset.univ) (fun j _ => h j))

theorem vector_second_moment_of_horizons {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {p T k : ℕ} {E : Fin (T+1) → Type*} [∀ t, Fintype (E t)]
    {γ : Fin (p+1) → ℝ} (D : (j : Fin (p+1)) → Horizon P T k E 1 (γ j))
    (V : Ω → Vector (p+1)) (coord : ∀ ω j, V ω j = √(k+1 : ℝ)*((D j).estimate ω-γ j)) :
    (∫ ω, ‖V ω‖^2 ∂P) ≤ (p+1 : ℝ)*(T+1) := by
  apply vector_second_moment V
  · intro j
    simp_rw [coord, mul_pow, show ∀ ω, (D j).estimate ω - γ j = ∑ i, (D j).U i ω from
      (D j).telescope, pow_two, Finset.sum_mul, Finset.mul_sum]
    exact integrable_finsetSum _ fun i _ => integrable_finsetSum _ fun r _ =>
      ((D j).cross_integrable i r).const_mul _
  · intro j
    simpa only [coord, one_pow, mul_one] using (D j).scaled_estimate_ms

/-- Preserve the evidence coordinate and apply the random reciprocal only to
the PIP coordinates. The input vector has already been divided by `c`. -/
def rescalePips {p : ℕ} (c : ℝ) (u : Vector (p+1) × ℝ) : Vector (p+1) :=
  WithLp.toLp 2 (fun j => if j = 0 then u.1 j else (c*u.2)*u.1 j)

theorem continuous_rescalePips {p : ℕ} (c : ℝ) : Continuous (rescalePips (p := p) c) := by
  apply (PiLp.continuous_toLp 2 (fun _ : Fin (p+1) => ℝ)).comp
  apply continuous_pi
  intro j
  by_cases hj : j = 0 <;> simp [hj] <;> fun_prop

@[simp] theorem rescalePips_inv {p : ℕ} {c : ℝ} (hc : c ≠ 0) (v : Vector (p+1)) :
    rescalePips c (v, 1/c) = v := by
  ext j
  by_cases hj : j = 0 <;> simp [rescalePips, hc, hj]

theorem rescale_particleVector {p : ℕ} (k : ℕ) {c z : ℝ} (hc : 0 < c) (hz : 0 < z)
    (estimate pip : Fin p → ℝ) :
    rescalePips c ((1/c) • particleVector k c z estimate pip, 1/z) =
    WithLp.toLp 2 (Fin.cases (√(k+1 : ℝ)*(z/c-1)) (fun j => √(k+1 : ℝ)*(estimate j-pip j))) := by
  ext j
  refine Fin.cases ?_ (fun i => ?_) j <;> simp [rescalePips, particleVector] <;>
    field_simp

/-- This also defines the limit when the covariance is singular. -/
def normalLaw (d : ℕ) (Γ : Matrix (Fin d) (Fin d) ℝ) : Measure (Vector d) :=
  (Measure.pi fun _ : Fin d => gaussianReal 0 1).map
    (fun g => WithLp.toLp 2 (CFC.sqrt Γ *ᵥ g))

theorem normalLaw_eq {d : ℕ} (Γ : Matrix (Fin d) (Fin d) ℝ) :
    normalLaw d Γ = multivariateGaussian 0 Γ := by
  rw [multivariateGaussian, ← map_pi_eq_stdGaussian, Measure.map_map (by fun_prop) (by fun_prop)]
  simp [normalLaw, Function.comp_def, Matrix.toEuclideanCLM_toLp]

instance {d : ℕ} (Γ : Matrix (Fin d) (Fin d) ℝ) : IsProbabilityMeasure (normalLaw d Γ) := by
  rw [normalLaw_eq]
  infer_instance

def gaussianCF {d : ℕ} (Γ : Matrix (Fin d) (Fin d) ℝ) (a : Vector d) : ℂ :=
  cexp (-((WithLp.ofLp a ⬝ᵥ (Γ *ᵥ WithLp.ofLp a) : ℝ) : ℂ) / 2)

theorem normalLaw_charFun {d : ℕ} {Γ : Matrix (Fin d) (Fin d) ℝ} (hΓ : Γ.PosSemidef)
    (a : Vector d) : charFun (normalLaw d Γ) a = gaussianCF Γ a := by
  simp [normalLaw_eq, charFun_multivariateGaussian hΓ, gaussianCF, neg_div]

section Limits

variable {d : ℕ} {Ω : ℕ → Type*} [∀ k, MeasurableSpace (Ω k)]
  {P : (k : ℕ) → Measure (Ω k)} [∀ k, IsProbabilityMeasure (P k)]
  {Γ : Matrix (Fin d) (Fin d) ℝ}

theorem gaussian_limit {X : (k : ℕ) → Ω k → Vector d} (hΓ : Γ.PosSemidef)
    (hm : ∀ k, AEMeasurable (X k) (P k))
    (h : ∀ a, Tendsto (fun k => charFun ((P k).map (X k)) a) atTop (𝓝 (gaussianCF Γ a))) :
    TendstoInDistribution X atTop id P (normalLaw d Γ) := by
  apply TendstoInDistribution.of_tendsto_charFun hm aemeasurable_id
  simpa only [Measure.map_id, normalLaw_charFun hΓ] using h

theorem charFun_map_integral {Ω₀ : Type*} [MeasurableSpace Ω₀] {P₀ : Measure Ω₀}
    {X : Ω₀ → Vector d} (hX : AEMeasurable X P₀) (a : Vector d) :
    charFun (P₀.map X) a = ∫ ω, cexp ((inner ℝ a (X ω) : ℂ)*I) ∂P₀ := by
  rw [charFun_apply, integral_map hX (by fun_prop)]
  simp only [real_inner_comm a]

theorem scaled_vector_charFun {Ω₀ : Type*} [MeasurableSpace Ω₀] {P₀ : Measure Ω₀}
    {V : ℕ → Ω₀ → Vector d} {c : ℝ} (hc : 0 < c) (hm : ∀ k, Measurable (V k))
    (h : ∀ a : Vector d,
      Tendsto (fun k => ∫ ω, cexp ((inner ℝ a (V k ω) : ℂ)*I) ∂P₀) atTop
        (𝓝 (cexp (-((c^2*(WithLp.ofLp a ⬝ᵥ (Γ *ᵥ WithLp.ofLp a)) : ℝ):ℂ)/2)))) :
    ∀ a, Tendsto (fun k => charFun (P₀.map (fun ω => (1/c) • V k ω)) a) atTop
      (𝓝 (gaussianCF Γ a)) := by
  intro a
  simp_rw [charFun_map_smul_comp ((hm _).aemeasurable), charFun_map_integral ((hm _).aemeasurable)]
  convert h ((1/c) • a) using 2
  simp only [gaussianCF, WithLp.ofLp_smul, Matrix.mulVec_smul, smul_dotProduct, dotProduct_smul,
    smul_eq_mul]
  congr 1
  push_cast
  have hcc : (c : ℂ) ≠ 0 := by exact_mod_cast hc.ne'
  field_simp [hcc]

/-- Slutsky's theorem applies on the common coupling of the particle runs.
The limit law and its characteristic function are defined even when the
evidence coordinate or any PIP coordinate is deterministic. -/
theorem normalized_charFun {Ω₀ : Type*} [MeasurableSpace Ω₀] {P₀ : Measure Ω₀}
    [IsProbabilityMeasure P₀] {p : ℕ} {c : ℝ} (hc : 0 < c)
    {CovMat : Matrix (Fin (p+1)) (Fin (p+1)) ℝ} (hCov : CovMat.PosSemidef)
    {X : ℕ → Ω₀ → Vector (p+1)} {z : ℕ → Ω₀ → ℝ}
    (hm : ∀ k, Measurable (X k)) (hmz : ∀ k, Measurable (z k))
    (hz : TendstoInMeasure P₀ z atTop (fun _ => c))
    (h : ∀ a, Tendsto (fun k => charFun (P₀.map (X k)) a) atTop (𝓝 (gaussianCF CovMat a)))
    (a : Vector (p+1)) :
    Tendsto (fun k => ∫ ω, cexp ((inner ℝ a (rescalePips c (X k ω, 1/z k ω)) : ℂ)*I) ∂P₀)
      atTop (𝓝 (gaussianCF CovMat a)) := by
  have hd := gaussian_limit (P := fun _ => P₀) hCov (fun k => (hm k).aemeasurable) h
  have hn := hd.continuous_comp_prodMk_of_tendstoInMeasure_const (continuous_rescalePips c)
    (inv_inMeasure hc hmz hz) (fun k => (measurable_const.div (hmz k)).aemeasurable)
  have ht := hn.tendsto_charFun a
  have he : (fun ω : Vector (p+1) => rescalePips c (id ω, 1/c)) = id := by
    funext ω
    exact rescalePips_inv hc.ne' ω
  rw [he, Measure.map_id, normalLaw_charFun hCov] at ht
  simpa only [charFun_map_integral (hn.forall_aemeasurable _)] using ht

/-- Project the scalar particle arrays in every real direction, undo the
terminal normalisation, and apply Lévy's theorem to the resulting vector. -/
theorem smc_vector_clt {Ω₀ : Type*} [MeasurableSpace Ω₀] {P₀ : Measure Ω₀}
    [IsProbabilityMeasure P₀] {p T : ℕ} {E : ℕ → Type*} [∀ t, Fintype (E t)]
    {c : ℝ} (hc : c ∈ Set.Ioc (0:ℝ) 1) (ζ : ℕ → ℝ) (μ : (t : ℕ) → E t → ℝ)
    (H : (t : ℕ) → Fin (p+1) → E t → ℝ) (hμ : ∀ t x, 0 ≤ μ t x)
    (hμ₁ : ∀ t, ∑ x, μ t x = 1) (hζ : ζ T = c)
    (κ : Vector (p+1) → ℝ) (hκ : ∀ a, 0 ≤ κ a)
    (D : (a : Vector (p+1)) → StageArray P₀ E (T+1) (κ a))
    (V : ℕ → Ω₀ → Vector (p+1)) (z : ℕ → Ω₀ → ℝ)
    (hmV : ∀ k, Measurable (V k)) (hmz : ∀ k, Measurable (z k))
    (same_mass : (D 0).z T = z)
    (projection : ∀ a k ω, (D a).partialSum (T+1) k ω = inner ℝ a (V k ω))
    (model : ∀ a t, t ≤ T → PredictionModel P₀ E t (ζ t) (μ t) ((D a).z t) ((D a).q t))
    (centeredY : ∀ a t, t ≤ T → ∀ k ω x, (D a).Y t k ω x = (∑ j, a j * H t j x) -
      ∑ y, (D a).q t k ω y * ∑ j, a j * H t j y) :
    let CovMat := sigma (T := T) (E := fun t => E t.val) (1/c) (fun t => ζ t.val)
      (fun t => μ t.val) (fun t => H t.val)
    let X := fun k ω => rescalePips c ((1/c) • V k ω, 1/z k ω)
    (∀ a, Tendsto (fun k => ∫ ω, cexp ((inner ℝ a (X k ω) : ℂ)*I) ∂P₀) atTop
      (𝓝 (gaussianCF CovMat a))) ∧ TendstoInDistribution X atTop id (fun _ => P₀) (normalLaw (p+1) CovMat) := by
  dsimp only
  let CovMat := sigma (T := T) (E := fun t => E t.val) (1/c) (fun t => ζ t.val)
    (fun t => μ t.val) (fun t => H t.val)
  have hs : CovMat.PosSemidef := sigma_posSemidef fun t => hμ t.val
  have hz : TendstoInMeasure P₀ z atTop (fun _ => c) := by
    simpa only [same_mass, hζ] using
      (model 0 T le_rfl).mass_consistent ((D 0).mass_one T) (hμ₁ T)
  have raw (a : Vector (p+1)) := (D a).prefix_clt (hκ a) 1 _
    (fun t ht => (D a).projected_variance_consistent t (ζ t) (μ t) (hμ₁ t) (H t) (WithLp.ofLp a)
      (model a t (by omega)) (centeredY a t (by omega)))
    (fun t _ => mul_nonneg (sq_nonneg _) (Finset.sum_nonneg fun x _ =>
      mul_nonneg (hμ t x) (sq_nonneg _))) (T+1) le_rfl
  have hcf := scaled_vector_charFun (Γ := CovMat) hc.1 hmV (by
    intro a
    have h := raw a
    simp only [projection, one_mul] at h
    convert h using 2
    dsimp [damping, CovMat]
    rw [sigma_quadratic, Fin.sum_univ_eq_sum_range
      (fun t => ζ t^2 * ∑ x, μ t x * (WithLp.ofLp a ⬝ᵥ centered (μ t) (H t) x)^2)]
    congr 1
    push_cast
    have hcc : (c:ℂ) ≠ 0 := by exact_mod_cast hc.1.ne'
    field_simp [hcc])
  have hn := normalized_charFun hc.1 hs (fun k => (hmV k).const_smul (1/c)) hmz hz hcf
  have hX (k : ℕ) : AEMeasurable (fun ω => rescalePips c ((1/c) • V k ω, 1/z k ω)) P₀ :=
    ((continuous_rescalePips c).measurable.comp
      (((hmV k).const_smul (1/c)).prodMk (measurable_const.div (hmz k)))).aemeasurable
  refine ⟨hn, gaussian_limit hs hX ?_⟩
  intro a
  simpa only [charFun_map_integral (hX _), Pi.smul_apply, CovMat] using hn a

omit [∀ k, IsProbabilityMeasure (P k)] in
theorem pooled_charFun {R : ℕ} (_hR : 0 < R)
    {X : (k : ℕ) → Fin R → Ω k → Vector d}
    (hm : ∀ k r, AEMeasurable (X k r) (P k))
    (hi : ∀ k, iIndepFun (X k) (P k))
    (h : ∀ r a, Tendsto (fun k => charFun ((P k).map (X k r)) a) atTop (𝓝 (gaussianCF Γ a)))
    (a : Vector d) :
    Tendsto (fun k => charFun ((P k).map (fun ω => (1 / (R : ℝ)) • ∑ r, X k r ω)) a)
      atTop (𝓝 (gaussianCF ((1 / (R : ℝ)) • Γ) a)) := by
  have hm' (k) : AEMeasurable (fun ω => ∑ r, X k r ω) (P k) :=
    Finset.aemeasurable_fun_sum _ fun r _ => hm k r
  simp_rw [charFun_map_smul_comp (hm' _) ,
    (hi _).charFun_map_fun_sum_eq_prod (hm _), Finset.prod_apply]
  convert tendsto_finsetProd Finset.univ (fun r _ => h r ((1 / (R : ℝ)) • a)) using 2
  simp only [Finset.prod_const, Finset.card_univ, Fintype.card_fin, gaussianCF,
    WithLp.ofLp_smul, Matrix.smul_mulVec, Matrix.mulVec_smul,
    dotProduct_smul, smul_dotProduct, smul_eq_mul, ← Complex.exp_nat_mul]
  congr 1
  push_cast
  field_simp

theorem pooled_limit {R : ℕ} (hR : 0 < R) (hΓ : Γ.PosSemidef)
    {X : (k : ℕ) → Fin R → Ω k → Vector d}
    (hm : ∀ k r, AEMeasurable (X k r) (P k)) (hi : ∀ k, iIndepFun (X k) (P k))
    (h : ∀ r a, Tendsto (fun k => charFun ((P k).map (X k r)) a) atTop (𝓝 (gaussianCF Γ a))) :
    TendstoInDistribution (fun k ω => (1 / (R : ℝ)) • ∑ r, X k r ω)
      atTop id P (normalLaw d ((1 / (R : ℝ)) • Γ)) := by
  apply gaussian_limit (hΓ.smul (by positivity)) _ (pooled_charFun hR hm hi h)
  intro k
  exact (Finset.aemeasurable_fun_sum _ fun r _ => hm k r).const_smul (1/(R : ℝ))

theorem independent_copies_limit {R : ℕ} (hR : 0 < R) (hΓ : Γ.PosSemidef)
    {single : (k : ℕ) → Ω k → Vector d} {X : (k : ℕ) → Fin R → Ω k → Vector d}
    (copies : ∀ k r, IdentDistrib (X k r) (single k) (P k) (P k))
    (hi : ∀ k, iIndepFun (X k) (P k))
    (h : TendstoInDistribution single atTop id P (normalLaw d Γ)) :
    TendstoInDistribution (fun k ω => (1/(R:ℝ)) • ∑ r, X k r ω) atTop id P
      (normalLaw d ((1/(R:ℝ)) • Γ)) := by
  apply pooled_limit hR hΓ (fun k r => (copies k r).aemeasurable_fst) hi
  intro r a
  simpa only [(copies _ r).map_eq, Measure.map_id, normalLaw_charFun hΓ] using h.tendsto_charFun a

end Limits

end SmcBvs.Thm4.AbstractCLT
