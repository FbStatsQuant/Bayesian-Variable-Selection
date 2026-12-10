import SmcBvs.Frame.Qlaw
import SmcBvs.Frame.Comp
import SmcBvs.Posterior.ClosedForm
import SmcBvs.Posterior.GaussInt
import SmcBvs.Probability.Gaussian
import SmcBvs.LinAlg.Proj

/-!
# R1-A2: the size of the ball test (`A1_thm1.tex`, Lemma `B-aux-core`, Step 3(c))

* `gamma_add_one_ge`: `z^z e^{-z} ≤ Γ(z+1)` for `z > 0` (restrict `Γ(z+1) = ∫_0^∞ t^z e^{-t} dt` to `(z, ∞)`).
* `test_size_ball`: if every `x ∈ Gy` has `‖P_S(x - m)‖² ≤ R²` (`P_S` the projection onto the columns of
  `X_S`, `|S| = k ≥ 1`, `λ_min(X_Sᵀ X_S) ≥ g₀ > 0`) and `v ≥ 1/2`, then
  `∫ N_k(θ; 0, nv(G+I)⁻¹) Q_{S,θ,v}(Gy) dθ ≤ (2e R² / (k c_D(g₀) n))^{k/2}`.

Route (no Gaussian push-forward needed).  Enlarge `Gy` to the closed set `{x : ‖P(x - m)‖² ≤ R²}`;
by Tonelli on `(θ, z)` the left side is at most `sup_z ∫ slab(θ) 1{‖P(Aθ + √v e_c(z) - m)‖² ≤ R²} dθ`.
For fixed `z`, `P(m - √v e_c z) = Aθ₀` and `P(Aθ) = Aθ`, so the `θ`-set is the ellipsoid
`{θ : (θ-θ₀)ᵀ G (θ-θ₀) ≤ R²} = {θ : ‖B(θ-θ₀)‖² ≤ R²}`, `B = diag(√d) U` (`G = Uᵀ diag(d) U`, `d ≥ g₀`),
of volume `vol(B_k(R)) / |det B| = π^{k/2} R^k / (Γ(k/2+1) √det G)`, while
`slab ≤ (2π)^{-k/2} √det(G+I) (nv)^{-k/2}`.  Finally `det(G+I)/det G = ∏(1 + 1/dᵢ) ≤ c_D(g₀)^{-k}`,
`(2v)^{-k/2} ≤ 1` and `Γ(k/2+1) ≥ (k/2)^{k/2} e^{-k/2}`.
-/

set_option linter.unusedSectionVars false

noncomputable section
open MeasureTheory Matrix
open scoped ENNReal

namespace SmcBvs.DT

variable {n p : ℕ}

/-- `z^z e^{-z} ≤ Γ(z+1)` for `z > 0`. -/
theorem gamma_add_one_ge {z : ℝ} (hz : 0 < z) :
    z ^ z * Real.exp (-z) ≤ Real.Gamma (z + 1) := by
  rw [Real.Gamma_eq_integral (by linarith), add_sub_cancel_right]
  have hint : IntegrableOn (fun x : ℝ => Real.exp (-x) * x ^ z) (Set.Ioi 0) := by
    have := Real.GammaIntegral_convergent (s := z + 1) (by linarith)
    simpa only [add_sub_cancel_right] using this
  have hsub : Set.Ioi z ⊆ Set.Ioi 0 := Set.Ioi_subset_Ioi hz.le
  calc z ^ z * Real.exp (-z) = ∫ x in Set.Ioi z, z ^ z * Real.exp (-x) := by
        rw [integral_const_mul, integral_exp_neg_Ioi]
    _ ≤ ∫ x in Set.Ioi z, Real.exp (-x) * x ^ z := by
        refine setIntegral_mono_on (Integrable.const_mul (integrableOn_exp_neg_Ioi z) (z ^ z))
          (hint.mono_set hsub) measurableSet_Ioi ?_
        intro x hx
        rw [mul_comm (z ^ z)]
        exact mul_le_mul_of_nonneg_left
          (Real.rpow_le_rpow hz.le (le_of_lt hx) hz.le) (Real.exp_pos _).le
    _ ≤ ∫ x in Set.Ioi 0, Real.exp (-x) * x ^ z := by
        refine setIntegral_mono_set hint ?_ hsub.eventuallyLE
        refine (ae_restrict_iff' measurableSet_Ioi).mpr (Filter.Eventually.of_forall fun x hx => ?_)
        exact mul_nonneg (Real.exp_pos _).le (Real.rpow_nonneg (le_of_lt hx) _)

/-- `‖toLp u‖² = u ⬝ᵥ u` in `EuclideanSpace ℝ κ`. -/
private lemma sz_euc_norm_sq {κ : Type*} [Fintype κ] (u : κ → ℝ) :
    ‖(WithLp.toLp 2 u : EuclideanSpace ℝ κ)‖ ^ 2 = u ⬝ᵥ u := by
  rw [EuclideanSpace.norm_eq, Real.sq_sqrt (Finset.sum_nonneg fun i _ => sq_nonneg _)]
  simp only [PiLp.toLp_apply, Real.norm_eq_abs, sq_abs, dotProduct]
  exact Finset.sum_congr rfl fun i _ => sq (u i)

private lemma sz_dist_le {κ : Type*} [Fintype κ] {a b : κ → ℝ} {R : ℝ} (hR : 0 ≤ R)
    (h : (a - b) ⬝ᵥ (a - b) ≤ R ^ 2) :
    dist (WithLp.toLp 2 a : EuclideanSpace ℝ κ) (WithLp.toLp 2 b) ≤ R := by
  have e : (WithLp.toLp 2 a : EuclideanSpace ℝ κ) - WithLp.toLp 2 b = WithLp.toLp 2 (a - b) := rfl
  rw [dist_eq_norm, e]
  have h1 := sz_euc_norm_sq (a - b)
  have h0 := norm_nonneg (WithLp.toLp 2 (a - b) : EuclideanSpace ℝ κ)
  nlinarith [h1, h, h0, hR]

/-- The real-number bookkeeping of the final constant. -/
private lemma sz_arith {k : ℕ} (hk : 0 < k) {N v R c a b Γ : ℝ} (hN : 0 < N) (hv : 1 / 2 ≤ v)
    (hR : 0 ≤ R) (hc : 0 < c) (ha : 0 < a) (hb : 0 ≤ b) (hab : b ≤ (1 / c) ^ k * a ^ 2)
    (hΓ : ((k : ℝ) / 2) ^ ((k : ℝ) / 2) * Real.exp (-((k : ℝ) / 2)) ≤ Γ) :
    (2 * Real.pi) ^ (-(k : ℝ) / 2) * Real.sqrt b * (N * v) ^ (-(k : ℝ) / 2)
        * (a⁻¹ * (R ^ k * (Real.sqrt Real.pi ^ k / Γ)))
      ≤ (2 * Real.exp 1 * R ^ 2 / ((k : ℝ) * c * N)) ^ ((k : ℝ) / 2) := by
  have hkpos : (0 : ℝ) < k := by exact_mod_cast hk
  have hpi := Real.pi_pos
  have hv0 : 0 < v := by linarith
  have hNv : 0 < N * v := mul_pos hN hv0
  have hc1 : 0 < 1 / c := one_div_pos.mpr hc
  have hnegK : -(k : ℝ) / 2 = -((k : ℝ) / 2) := by ring
  rw [hnegK]
  set K : ℝ := (k : ℝ) / 2 with hK
  have hKpos : 0 < K := by rw [hK]; exact div_pos hkpos two_pos
  have hKk : (k : ℝ) = 2 * K := by rw [hK]; ring
  -- rpow conversions
  have eR : R ^ k = (R ^ 2) ^ K := by
    rw [← Real.rpow_natCast R k, hKk, Real.rpow_mul hR, Real.rpow_two]
  have eπ : Real.sqrt Real.pi ^ k = Real.pi ^ K := by
    rw [Real.sqrt_eq_rpow, ← Real.rpow_natCast, ← Real.rpow_mul hpi.le, hKk]
    congr 1; ring
  have eck : Real.sqrt ((1 / c) ^ k) = (1 / c) ^ K := by
    rw [Real.sqrt_eq_rpow, ← Real.rpow_natCast, ← Real.rpow_mul hc1.le, hKk]
    congr 1; ring
  -- `√b / a ≤ c^{-K}`
  have h1 : Real.sqrt b ≤ (1 / c) ^ K * a := by
    calc Real.sqrt b ≤ Real.sqrt ((1 / c) ^ k * a ^ 2) := Real.sqrt_le_sqrt hab
      _ = Real.sqrt ((1 / c) ^ k) * a := by
          rw [Real.sqrt_mul (pow_nonneg hc1.le k), Real.sqrt_sq ha.le]
      _ = (1 / c) ^ K * a := by rw [eck]
  have hsb : Real.sqrt b * a⁻¹ ≤ (1 / c) ^ K := by
    calc Real.sqrt b * a⁻¹ ≤ (1 / c) ^ K * a * a⁻¹ :=
          mul_le_mul_of_nonneg_right h1 (inv_nonneg.mpr ha.le)
      _ = (1 / c) ^ K := by rw [mul_assoc, mul_inv_cancel₀ ha.ne', mul_one]
  -- `1/Γ ≤ (K e^{-1})^{-K}`
  have hKe : 0 < K * Real.exp (-1) := mul_pos hKpos (Real.exp_pos _)
  have hΓ' : (K * Real.exp (-1)) ^ K ≤ Γ := by
    rw [Real.mul_rpow hKpos.le (Real.exp_pos _).le, ← Real.exp_mul,
      show (-1 : ℝ) * K = -K by ring]
    exact hΓ
  have hΓpos : 0 < Γ := lt_of_lt_of_le (Real.rpow_pos_of_pos hKe K) hΓ'
  have hΓinv : Γ⁻¹ ≤ (K * Real.exp (-1))⁻¹ ^ K := by
    rw [Real.inv_rpow hKe.le]
    exact inv_anti₀ (Real.rpow_pos_of_pos hKe K) hΓ'
  -- `(2π)^{-K} (Nv)^{-K} π^K ≤ N^{-K}` (uses `2v ≥ 1`)
  have hNvK : (2 * Real.pi) ^ (-K) * (N * v) ^ (-K) * Real.pi ^ K ≤ N⁻¹ ^ K := by
    have hpK : 0 < Real.pi ^ K := Real.rpow_pos_of_pos hpi K
    have hNK : 0 < N ^ K := Real.rpow_pos_of_pos hN K
    have hle : N ^ K ≤ 2 ^ K * (N * v) ^ K := by
      rw [← Real.mul_rpow zero_le_two hNv.le]
      exact Real.rpow_le_rpow hN.le (by nlinarith [mul_le_mul_of_nonneg_left hv hN.le]) hKpos.le
    rw [Real.rpow_neg (by positivity : (0 : ℝ) ≤ 2 * Real.pi), Real.rpow_neg hNv.le,
      Real.mul_rpow zero_le_two hpi.le, Real.inv_rpow hN.le]
    calc (2 ^ K * Real.pi ^ K)⁻¹ * ((N * v) ^ K)⁻¹ * Real.pi ^ K
        = (2 ^ K * (N * v) ^ K)⁻¹ := by
          rw [mul_inv, mul_inv]
          calc (2 ^ K)⁻¹ * (Real.pi ^ K)⁻¹ * ((N * v) ^ K)⁻¹ * Real.pi ^ K
              = (2 ^ K)⁻¹ * ((N * v) ^ K)⁻¹ * ((Real.pi ^ K)⁻¹ * Real.pi ^ K) := by ring
            _ = (2 ^ K)⁻¹ * ((N * v) ^ K)⁻¹ := by rw [inv_mul_cancel₀ hpK.ne', mul_one]
      _ ≤ (N ^ K)⁻¹ := inv_anti₀ hNK hle
  -- assemble
  rw [eR, eπ]
  have hL : (2 * Real.pi) ^ (-K) * Real.sqrt b * (N * v) ^ (-K)
        * (a⁻¹ * ((R ^ 2) ^ K * (Real.pi ^ K / Γ)))
      = ((2 * Real.pi) ^ (-K) * (N * v) ^ (-K) * Real.pi ^ K) * (Real.sqrt b * a⁻¹)
          * (R ^ 2) ^ K * Γ⁻¹ := by
    ring
  rw [hL]
  have hX2 : 0 ≤ Real.sqrt b * a⁻¹ := mul_nonneg (Real.sqrt_nonneg _) (inv_nonneg.mpr ha.le)
  have hY1 : 0 ≤ N⁻¹ ^ K := Real.rpow_nonneg (inv_nonneg.mpr hN.le) K
  have hY2 : 0 ≤ (1 / c) ^ K := Real.rpow_nonneg hc1.le K
  have hR2 : 0 ≤ (R ^ 2) ^ K := Real.rpow_nonneg (sq_nonneg R) K
  have hN1 : 0 ≤ N⁻¹ := inv_nonneg.mpr hN.le
  calc ((2 * Real.pi) ^ (-K) * (N * v) ^ (-K) * Real.pi ^ K) * (Real.sqrt b * a⁻¹)
          * (R ^ 2) ^ K * Γ⁻¹
      ≤ N⁻¹ ^ K * (1 / c) ^ K * (R ^ 2) ^ K * (K * Real.exp (-1))⁻¹ ^ K :=
        mul_le_mul (mul_le_mul_of_nonneg_right (mul_le_mul hNvK hsb hX2 hY1) hR2) hΓinv
          (inv_nonneg.mpr hΓpos.le) (mul_nonneg (mul_nonneg hY1 hY2) hR2)
    _ = (N⁻¹ * (1 / c) * R ^ 2 * (K * Real.exp (-1))⁻¹) ^ K := by
        rw [Real.mul_rpow (mul_nonneg (mul_nonneg hN1 hc1.le) (sq_nonneg R)) (inv_nonneg.mpr hKe.le),
          Real.mul_rpow (mul_nonneg hN1 hc1.le) (sq_nonneg R), Real.mul_rpow hN1 hc1.le]
    _ = (2 * Real.exp 1 * R ^ 2 / ((k : ℝ) * c * N)) ^ K := by
        congr 1
        have hK0 : K ≠ 0 := hKpos.ne'
        have hc0 : c ≠ 0 := hc.ne'
        have hN0 : N ≠ 0 := hN.ne'
        have he0 : Real.exp 1 ≠ 0 := (Real.exp_pos 1).ne'
        rw [hKk, Real.exp_neg]
        first
          | ring1
          | (field_simp; ring1)
          | field_simp

/-- **Generic core.**  For `A : ℝ^{ι×κ}` (`κ ≠ ∅`) with `λ_min(AᵀA) ≥ g₀ > 0`, any probability measure `μ` and
continuous noise map `ξ`, and a set `Gy` inside the projected ball `{x : ‖P_A(x - m)‖² ≤ R²}`:
`∫ slab(θ) μ{ω : Aθ + ξ ω ∈ Gy} dθ ≤ (2e R² / (|κ| c_D(g₀) N))^{|κ|/2}` for `v ≥ 1/2`. -/
private lemma size_core {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq ι] [DecidableEq κ]
    [Nonempty κ] (μ : Measure (ι → ℝ)) [IsProbabilityMeasure μ]
    {N : ℕ} (hN : 1 ≤ N) (A : Matrix ι κ ℝ) {g0 : ℝ} (hg0 : 0 < g0)
    (hfl : g0 ≤ lambdaMin (Aᵀ * A)) {v : ℝ} (hv : 1 / 2 ≤ v) (m : ι → ℝ) {R : ℝ} (hR : 0 ≤ R)
    (ξ : (ι → ℝ) → ι → ℝ) (hξ : Continuous ξ) (Gy : Set (ι → ℝ))
    (hGy : ∀ x ∈ Gy, (colProj A *ᵥ (x - m)) ⬝ᵥ (colProj A *ᵥ (x - m)) ≤ R ^ 2) :
    ∫⁻ θ : κ → ℝ, ENNReal.ofReal (slabG N A v θ) * μ {ω | A *ᵥ θ + ξ ω ∈ Gy} ≤
      ENNReal.ofReal ((2 * Real.exp 1 * R ^ 2 / ((Fintype.card κ : ℝ) * Frame.cD g0 * N)) ^
        ((Fintype.card κ : ℝ) / 2)) := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hv0 : 0 < v := by linarith
  have hk : 0 < Fintype.card κ := Fintype.card_pos
  -- spectral data of `G = AᵀA`
  have hGh : (Aᵀ * A).IsHermitian := isHermitian_gram A
  have hray : ∀ w : κ → ℝ, g0 * (w ⬝ᵥ w) ≤ w ⬝ᵥ (Aᵀ * A) *ᵥ w := (le_lambdaMin_iff hGh g0).mp hfl
  obtain ⟨U, d, hU, hGeq⟩ := exists_orthDiag' hGh
  have hU' : U * Uᵀ = 1 := mul_eq_one_comm.mp hU
  have hd : ∀ i, g0 ≤ d i := by
    intro i
    set z : κ → ℝ := Uᵀ *ᵥ Pi.single i 1 with hz
    have hUz : U *ᵥ z = Pi.single i 1 := by
      rw [hz, Matrix.mulVec_mulVec, hU', Matrix.one_mulVec]
    have hzz : z ⬝ᵥ z = 1 := by
      rw [hz, Matrix.dotProduct_mulVec, Matrix.vecMul_transpose, Matrix.mulVec_mulVec, hU',
        Matrix.one_mulVec]
      first
        | (simp; done)
        | (simp [dotProduct, Pi.single_apply]; done)
        | simp [dotProduct, Pi.single_apply, Finset.sum_ite_eq']
    have h := hray z
    rw [hzz, mul_one, hGeq, quad_orthDiag', hUz] at h
    simpa [Pi.single_apply] using h
  have hd0 : ∀ i, 0 < d i := fun i => lt_of_lt_of_le hg0 (hd i)
  have hdetU : U.det ^ 2 = 1 := by
    have := congrArg Matrix.det hU
    rw [Matrix.det_mul, Matrix.det_transpose, Matrix.det_one] at this
    rw [sq]; exact this
  have habsU : |U.det| = 1 := by
    have : |U.det| ^ 2 = 1 := by rw [sq_abs]; exact hdetU
    exact (pow_eq_one_iff_of_nonneg (abs_nonneg _) two_ne_zero).mp this
  have hdetconj : ∀ e : κ → ℝ, (Uᵀ * diagonal e * U).det = ∏ i, e i := by
    intro e
    rw [Matrix.det_mul, Matrix.det_mul, Matrix.det_transpose, Matrix.det_diagonal]
    calc U.det * (∏ i, e i) * U.det = (U.det * U.det) * ∏ i, e i := by ring
      _ = ∏ i, e i := by rw [← sq, hdetU, one_mul]
  have hG1 : Aᵀ * A + 1 = Uᵀ * diagonal (fun i => d i + 1) * U := by
    have e : diagonal (fun i => d i + 1) = diagonal d + (1 : Matrix κ κ ℝ) := by
      first
        | (rw [← Matrix.diagonal_one, Matrix.diagonal_add]; done)
        | (ext i j; by_cases h : i = j <;> simp [Matrix.diagonal_apply, Matrix.one_apply, h])
    rw [hGeq, e, Matrix.mul_add, Matrix.add_mul, Matrix.mul_one, hU]
  have hdet1 : (Aᵀ * A + 1).det = ∏ i, (d i + 1) := by rw [hG1, hdetconj]
  -- `B = diag(√d) U`, so `BᵀB = G`
  set B : Matrix κ κ ℝ := diagonal (fun i => Real.sqrt (d i)) * U with hB
  have hBq : ∀ u : κ → ℝ, (B *ᵥ u) ⬝ᵥ (B *ᵥ u) = u ⬝ᵥ (Aᵀ * A) *ᵥ u := by
    intro u
    rw [hGeq, quad_orthDiag', hB, ← Matrix.mulVec_mulVec]
    simp only [dotProduct, Matrix.mulVec_diagonal]
    refine Finset.sum_congr rfl fun i _ => ?_
    have h := Real.mul_self_sqrt (hd0 i).le
    linear_combination (U *ᵥ u) i ^ 2 * h
  have hAq : ∀ u : κ → ℝ, (A *ᵥ u) ⬝ᵥ (A *ᵥ u) = u ⬝ᵥ (Aᵀ * A) *ᵥ u := by
    intro u
    rw [← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec u Aᵀ, Matrix.vecMul_transpose]
  have hdetB : B.det = (∏ i, Real.sqrt (d i)) * U.det := by
    rw [hB, Matrix.det_mul, Matrix.det_diagonal]
  have habsB : |B.det| = ∏ i, Real.sqrt (d i) := by
    rw [hdetB, abs_mul, habsU, mul_one,
      abs_of_nonneg (Finset.prod_nonneg fun i _ => Real.sqrt_nonneg _)]
  have habs_pos : 0 < |B.det| := by
    rw [habsB]; exact Finset.prod_pos fun i _ => Real.sqrt_pos.mpr (hd0 i)
  have hdetB0 : B.det ≠ 0 := abs_pos.mp habs_pos
  have habs_sq : |B.det| ^ 2 = ∏ i, d i := by
    rw [habsB, ← Finset.prod_pow]
    exact Finset.prod_congr rfl fun i _ => Real.sq_sqrt (hd0 i).le
  -- `det(G+I) ≤ c_D^{-k} det G`
  have hab : (Aᵀ * A + 1).det ≤ (1 / Frame.cD g0) ^ Fintype.card κ * |B.det| ^ 2 := by
    rw [hdet1, habs_sq, ← Finset.card_univ, ← Finset.prod_const, ← Finset.prod_mul_distrib]
    refine Finset.prod_le_prod₀ (fun i _ => by linarith [hd0 i]) fun i _ => ?_
    have hc : 1 / Frame.cD g0 = (1 + g0) / g0 := by unfold Frame.cD; rw [one_div_div]
    rw [hc, div_mul_eq_mul_div, le_div_iff₀ hg0]
    nlinarith [hd i]
  -- the slab density is at most `(2π)^{-k/2} √det(G+I) (Nv)^{-k/2}`
  have hq0 : ∀ θ : κ → ℝ, 0 ≤ θ ⬝ᵥ (Aᵀ * A + 1) *ᵥ θ := by
    intro θ
    rw [Matrix.add_mulVec, Matrix.one_mulVec, dotProduct_add]
    have h1 := hray θ
    have h2 : 0 ≤ θ ⬝ᵥ θ := Finset.sum_nonneg fun i _ => mul_self_nonneg (θ i)
    linarith [mul_nonneg hg0.le h2]
  have hS0 : 0 ≤ (2 * Real.pi) ^ (-(Fintype.card κ : ℝ) / 2) * Real.sqrt (Aᵀ * A + 1).det
      * ((N : ℝ) * v) ^ (-(Fintype.card κ : ℝ) / 2) :=
    mul_nonneg (mul_nonneg (Real.rpow_nonneg (by positivity) _) (Real.sqrt_nonneg _))
      (Real.rpow_nonneg (mul_pos hN' hv0).le _)
  have hslab : ∀ θ : κ → ℝ, slabG N A v θ ≤
      (2 * Real.pi) ^ (-(Fintype.card κ : ℝ) / 2) * Real.sqrt (Aᵀ * A + 1).det
        * ((N : ℝ) * v) ^ (-(Fintype.card κ : ℝ) / 2) := by
    intro θ
    unfold slabG
    have hexp : Real.exp (-(θ ⬝ᵥ (Aᵀ * A + 1) *ᵥ θ) / (2 * N * v)) ≤ 1 := by
      rw [Real.exp_le_one_iff, neg_div]
      exact neg_nonpos.mpr (div_nonneg (hq0 θ) (mul_pos (mul_pos two_pos hN') hv0).le)
    calc _ ≤ (2 * Real.pi) ^ (-(Fintype.card κ : ℝ) / 2) * Real.sqrt (Aᵀ * A + 1).det
          * ((N : ℝ) * v) ^ (-(Fintype.card κ : ℝ) / 2) * 1 := mul_le_mul_of_nonneg_left hexp hS0
      _ = _ := mul_one _
  have hslabc : Continuous (fun θ : κ → ℝ => slabG N A v θ) := by
    unfold slabG
    first
      | fun_prop
      | (unfold dotProduct Matrix.mulVec; fun_prop)
  -- the linear change of variables `θ ↦ Bθ`
  have hdetL : LinearMap.det (Matrix.toLin' B) ≠ 0 := by rw [LinearMap.det_toLin']; exact hdetB0
  have hmap := Measure.map_linearMap_addHaar_eq_smul_addHaar (volume : Measure (κ → ℝ)) hdetL
  have e2 : (⇑(Matrix.toLin' B) : (κ → ℝ) → (κ → ℝ)) = fun z => B *ᵥ z := by
    funext z; exact Matrix.toLin'_apply B z
  rw [e2, LinearMap.det_toLin'] at hmap
  have hBm : Measurable (fun z : κ → ℝ => B *ᵥ z) := by fun_prop
  have hvolpre : ∀ s : Set (κ → ℝ), MeasurableSet s →
      volume ((fun z : κ → ℝ => B *ᵥ z) ⁻¹' s) = ENNReal.ofReal |B.det⁻¹| * volume s := by
    intro s hs
    rw [← Measure.map_apply hBm hs, hmap, Measure.smul_apply, smul_eq_mul]
  -- joint continuity of the test statistic
  have hF : Continuous (fun q : (κ → ℝ) × (ι → ℝ) =>
      (colProj A *ᵥ (A *ᵥ q.1 + ξ q.2 - m)) ⬝ᵥ (colProj A *ᵥ (A *ᵥ q.1 + ξ q.2 - m))) := by
    have hin : Continuous (fun q : (κ → ℝ) × (ι → ℝ) => colProj A *ᵥ (A *ᵥ q.1 + ξ q.2 - m)) := by
      first
        | fun_prop
        | exact continuous_const.matrix_mulVec
            (((continuous_const.matrix_mulVec continuous_fst).add (hξ.comp continuous_snd)).sub
              continuous_const)
    exact hin.dotProduct hin
  have hTθ : ∀ θ : κ → ℝ, MeasurableSet {ω : ι → ℝ |
      (colProj A *ᵥ (A *ᵥ θ + ξ ω - m)) ⬝ᵥ (colProj A *ᵥ (A *ᵥ θ + ξ ω - m)) ≤ R ^ 2} := by
    intro θ
    have hc : Continuous (fun ω : ι → ℝ =>
        (colProj A *ᵥ (A *ᵥ θ + ξ ω - m)) ⬝ᵥ (colProj A *ᵥ (A *ᵥ θ + ξ ω - m))) := by
      have h := hF.comp (Continuous.prodMk_right θ)
      exact h
    exact measurableSet_le hc.measurable measurable_const
  have hfm : Measurable (Function.uncurry fun (θ : κ → ℝ) (ω : ι → ℝ) =>
      if (colProj A *ᵥ (A *ᵥ θ + ξ ω - m)) ⬝ᵥ (colProj A *ᵥ (A *ᵥ θ + ξ ω - m)) ≤ R ^ 2
      then ENNReal.ofReal (slabG N A v θ) else 0) := by
    have hset : MeasurableSet {q : (κ → ℝ) × (ι → ℝ) |
        (colProj A *ᵥ (A *ᵥ q.1 + ξ q.2 - m)) ⬝ᵥ (colProj A *ᵥ (A *ᵥ q.1 + ξ q.2 - m)) ≤ R ^ 2} :=
      measurableSet_le hF.measurable measurable_const
    show Measurable (fun q : (κ → ℝ) × (ι → ℝ) =>
      if (colProj A *ᵥ (A *ᵥ q.1 + ξ q.2 - m)) ⬝ᵥ (colProj A *ᵥ (A *ᵥ q.1 + ξ q.2 - m)) ≤ R ^ 2
      then ENNReal.ofReal (slabG N A v q.1) else 0)
    exact Measurable.ite hset ((hslabc.measurable.comp measurable_fst).ennreal_ofReal)
      measurable_const
  -- Step 1: enlarge `Gy` to the (measurable) projected ball
  have hstep1 : ∀ θ : κ → ℝ, ENNReal.ofReal (slabG N A v θ) * μ {ω | A *ᵥ θ + ξ ω ∈ Gy} ≤
      ∫⁻ ω, (if (colProj A *ᵥ (A *ᵥ θ + ξ ω - m)) ⬝ᵥ (colProj A *ᵥ (A *ᵥ θ + ξ ω - m)) ≤ R ^ 2
        then ENNReal.ofReal (slabG N A v θ) else 0) ∂μ := by
    intro θ
    have hrw : ∫⁻ ω, (if (colProj A *ᵥ (A *ᵥ θ + ξ ω - m)) ⬝ᵥ (colProj A *ᵥ (A *ᵥ θ + ξ ω - m))
          ≤ R ^ 2 then ENNReal.ofReal (slabG N A v θ) else 0) ∂μ
        = ∫⁻ ω, {ω : ι → ℝ | (colProj A *ᵥ (A *ᵥ θ + ξ ω - m)) ⬝ᵥ
            (colProj A *ᵥ (A *ᵥ θ + ξ ω - m)) ≤ R ^ 2}.indicator
            (fun _ => ENNReal.ofReal (slabG N A v θ)) ω ∂μ := by
      refine lintegral_congr fun ω => ?_
      by_cases h : (colProj A *ᵥ (A *ᵥ θ + ξ ω - m)) ⬝ᵥ (colProj A *ᵥ (A *ᵥ θ + ξ ω - m)) ≤ R ^ 2
      · simp only [h, Set.indicator_apply, Set.mem_setOf_eq, ↓reduceIte]
      · simp only [h, Set.indicator_apply, Set.mem_setOf_eq, ↓reduceIte]
    rw [hrw, lintegral_indicator_const (hTθ θ)]
    exact mul_le_mul_of_nonneg_left (measure_mono fun ω hω => hGy (A *ᵥ θ + ξ ω) hω) zero_le
  -- Step 3: for each noise value, the `θ`-integral is at most `slab_max · vol(ellipsoid)`
  have hstep3 : ∀ ω : ι → ℝ, ∫⁻ θ : κ → ℝ,
      (if (colProj A *ᵥ (A *ᵥ θ + ξ ω - m)) ⬝ᵥ (colProj A *ᵥ (A *ᵥ θ + ξ ω - m)) ≤ R ^ 2
        then ENNReal.ofReal (slabG N A v θ) else 0) ≤
      ENNReal.ofReal ((2 * Real.pi) ^ (-(Fintype.card κ : ℝ) / 2) * Real.sqrt (Aᵀ * A + 1).det
          * ((N : ℝ) * v) ^ (-(Fintype.card κ : ℝ) / 2)) *
        (ENNReal.ofReal |B.det⁻¹| * (ENNReal.ofReal R ^ Fintype.card κ *
          ENNReal.ofReal (Real.sqrt Real.pi ^ Fintype.card κ /
            Real.Gamma ((Fintype.card κ : ℝ) / 2 + 1)))) := by
    intro ω
    obtain ⟨θ0, hθ0⟩ := colProj_mulVec_mem A (m - ξ ω)
    set Ball : Set (κ → ℝ) := (WithLp.toLp 2 : (κ → ℝ) → EuclideanSpace ℝ κ) ⁻¹'
      Metric.closedBall (WithLp.toLp 2 (B *ᵥ θ0) : EuclideanSpace ℝ κ) R with hBall
    have hBallm : MeasurableSet Ball :=
      (PiLp.volume_preserving_toLp κ).measurable measurableSet_closedBall
    have hvolBall : volume Ball = ENNReal.ofReal R ^ Fintype.card κ *
        ENNReal.ofReal (Real.sqrt Real.pi ^ Fintype.card κ /
          Real.Gamma ((Fintype.card κ : ℝ) / 2 + 1)) := by
      have h1 : volume Ball =
          volume (Metric.closedBall (WithLp.toLp 2 (B *ᵥ θ0) : EuclideanSpace ℝ κ) R) :=
        (PiLp.volume_preserving_toLp κ).measure_preimage measurableSet_closedBall.nullMeasurableSet
      rw [h1]
      exact EuclideanSpace.volume_closedBall κ _ R
    have hpt : ∀ θ : κ → ℝ,
        (if (colProj A *ᵥ (A *ᵥ θ + ξ ω - m)) ⬝ᵥ (colProj A *ᵥ (A *ᵥ θ + ξ ω - m)) ≤ R ^ 2
          then ENNReal.ofReal (slabG N A v θ) else 0) ≤
        ((fun z : κ → ℝ => B *ᵥ z) ⁻¹' Ball).indicator
          (fun _ => ENNReal.ofReal ((2 * Real.pi) ^ (-(Fintype.card κ : ℝ) / 2)
            * Real.sqrt (Aᵀ * A + 1).det * ((N : ℝ) * v) ^ (-(Fintype.card κ : ℝ) / 2))) θ := by
      intro θ
      split_ifs with h
      · have e : colProj A *ᵥ (A *ᵥ θ + ξ ω - m) = A *ᵥ (θ - θ0) := by
          have e1 : A *ᵥ θ + ξ ω - m = A *ᵥ θ - (m - ξ ω) := by abel
          rw [e1, Matrix.mulVec_sub (colProj A), colProj_mulVec_col, hθ0, ← Matrix.mulVec_sub]
        rw [e] at h
        have hmem : θ ∈ (fun z : κ → ℝ => B *ᵥ z) ⁻¹' Ball := by
          show dist (WithLp.toLp 2 (B *ᵥ θ) : EuclideanSpace ℝ κ) (WithLp.toLp 2 (B *ᵥ θ0)) ≤ R
          apply sz_dist_le hR
          rw [← Matrix.mulVec_sub, hBq (θ - θ0), ← hAq (θ - θ0)]
          exact h
        rw [Set.indicator_of_mem hmem]
        exact ENNReal.ofReal_le_ofReal (hslab θ)
      · exact zero_le
    calc ∫⁻ θ : κ → ℝ,
          (if (colProj A *ᵥ (A *ᵥ θ + ξ ω - m)) ⬝ᵥ (colProj A *ᵥ (A *ᵥ θ + ξ ω - m)) ≤ R ^ 2
            then ENNReal.ofReal (slabG N A v θ) else 0)
        ≤ ∫⁻ θ : κ → ℝ, ((fun z : κ → ℝ => B *ᵥ z) ⁻¹' Ball).indicator
          (fun _ => ENNReal.ofReal ((2 * Real.pi) ^ (-(Fintype.card κ : ℝ) / 2)
            * Real.sqrt (Aᵀ * A + 1).det * ((N : ℝ) * v) ^ (-(Fintype.card κ : ℝ) / 2))) θ :=
          lintegral_mono hpt
      _ ≤ ENNReal.ofReal ((2 * Real.pi) ^ (-(Fintype.card κ : ℝ) / 2) * Real.sqrt (Aᵀ * A + 1).det
            * ((N : ℝ) * v) ^ (-(Fintype.card κ : ℝ) / 2)) *
          volume ((fun z : κ → ℝ => B *ᵥ z) ⁻¹' Ball) := lintegral_indicator_const_le _ _
      _ = _ := by rw [hvolpre _ hBallm, hvolBall]
  -- the final constant
  have hfinal : ENNReal.ofReal ((2 * Real.pi) ^ (-(Fintype.card κ : ℝ) / 2)
        * Real.sqrt (Aᵀ * A + 1).det * ((N : ℝ) * v) ^ (-(Fintype.card κ : ℝ) / 2)) *
        (ENNReal.ofReal |B.det⁻¹| * (ENNReal.ofReal R ^ Fintype.card κ *
          ENNReal.ofReal (Real.sqrt Real.pi ^ Fintype.card κ /
            Real.Gamma ((Fintype.card κ : ℝ) / 2 + 1)))) ≤
      ENNReal.ofReal ((2 * Real.exp 1 * R ^ 2 / ((Fintype.card κ : ℝ) * Frame.cD g0 * N)) ^
        ((Fintype.card κ : ℝ) / 2)) := by
    rw [← ENNReal.ofReal_pow hR, ← ENNReal.ofReal_mul (pow_nonneg hR _),
      ← ENNReal.ofReal_mul (abs_nonneg _), ← ENNReal.ofReal_mul hS0]
    apply ENNReal.ofReal_le_ofReal
    rw [abs_inv]
    exact sz_arith hk hN' hv hR (Frame.cD_pos hg0) habs_pos (posDef_G1 A).det_pos.le hab
      (gamma_add_one_ge (div_pos (Nat.cast_pos.mpr hk) two_pos))
  -- Tonelli
  calc ∫⁻ θ : κ → ℝ, ENNReal.ofReal (slabG N A v θ) * μ {ω | A *ᵥ θ + ξ ω ∈ Gy}
      ≤ ∫⁻ θ : κ → ℝ, (∫⁻ ω, (if (colProj A *ᵥ (A *ᵥ θ + ξ ω - m)) ⬝ᵥ
            (colProj A *ᵥ (A *ᵥ θ + ξ ω - m)) ≤ R ^ 2
          then ENNReal.ofReal (slabG N A v θ) else 0) ∂μ) := lintegral_mono hstep1
    _ = ∫⁻ ω, (∫⁻ θ : κ → ℝ, (if (colProj A *ᵥ (A *ᵥ θ + ξ ω - m)) ⬝ᵥ
            (colProj A *ᵥ (A *ᵥ θ + ξ ω - m)) ≤ R ^ 2
          then ENNReal.ofReal (slabG N A v θ) else 0)) ∂μ :=
        lintegral_lintegral_swap hfm.aemeasurable
    _ ≤ ∫⁻ _ω, ENNReal.ofReal ((2 * Real.pi) ^ (-(Fintype.card κ : ℝ) / 2)
          * Real.sqrt (Aᵀ * A + 1).det * ((N : ℝ) * v) ^ (-(Fintype.card κ : ℝ) / 2)) *
        (ENNReal.ofReal |B.det⁻¹| * (ENNReal.ofReal R ^ Fintype.card κ *
          ENNReal.ofReal (Real.sqrt Real.pi ^ Fintype.card κ /
            Real.Gamma ((Fintype.card κ : ℝ) / 2 + 1)))) ∂μ := lintegral_mono hstep3
    _ = ENNReal.ofReal ((2 * Real.pi) ^ (-(Fintype.card κ : ℝ) / 2)
          * Real.sqrt (Aᵀ * A + 1).det * ((N : ℝ) * v) ^ (-(Fintype.card κ : ℝ) / 2)) *
        (ENNReal.ofReal |B.det⁻¹| * (ENNReal.ofReal R ^ Fintype.card κ *
          ENNReal.ofReal (Real.sqrt Real.pi ^ Fintype.card κ /
            Real.Gamma ((Fintype.card κ : ℝ) / 2 + 1)))) := by
        rw [lintegral_const, measure_univ, mul_one]
    _ ≤ _ := hfinal

/-- **R1-A2 (`B-aux-core`, Step 3(c)).**  The prior-weighted test size of a projected ball:
`∫ slab(θ) Q_{S,θ,v}(Gy) dθ ≤ (2e R² / (|S| c_D(g₀) n))^{|S|/2}` when every `x ∈ Gy` has
`‖P_S(x - m)‖² ≤ R²`, `λ_min(G_S) ≥ g₀ > 0` and `v ≥ 1/2`. -/
theorem test_size_ball (hn : 3 ≤ n) {X : Fin n → Fin p → ℝ}
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) {S : Finset (Fin p)} (hSne : S.Nonempty)
    {g0 : ℝ} (hg0 : 0 < g0)
    (hfl : g0 ≤ lambdaMin ((colSub (Xmat (DX X)) S)ᵀ * colSub (Xmat (DX X)) S))
    {v : ℝ} (hv : 1 / 2 ≤ v) (m : Fin n → ℝ) {R : ℝ} (hR : 0 ≤ R)
    (Gy : Set (Fin n → ℝ))
    (hGy : ∀ x ∈ Gy,
      (colProj (colSub (Xmat (DX X)) S) *ᵥ (x - m)) ⬝ᵥ
        (colProj (colSub (Xmat (DX X)) S) *ᵥ (x - m)) ≤ R ^ 2) :
    ∫⁻ θ : S → ℝ, ENNReal.ofReal (slabG n (Aof (DX X) S) v θ) * Frame.Qlaw X S θ v Gy ≤
      ENNReal.ofReal ((2 * Real.exp 1 * R ^ 2 / ((S.card : ℝ) * Frame.cD g0 * n)) ^
        ((S.card : ℝ) / 2)) := by
  have hA : colSub (Xmat (DX X)) S = Aof (DX X) S := rfl
  rw [hA] at hfl hGy
  haveI : Nonempty S := hSne.to_subtype
  have hE : Continuous fun ε : Fin n → ℝ => LX.eC ε := by
    refine continuous_pi fun i => ?_
    simp only [LX.eC]
    exact (continuous_apply i).sub
      ((continuous_finsetSum _ fun k _ => continuous_apply k).div_const _)
  have hξ : Continuous (fun z : Fin n → ℝ => Real.sqrt v • LX.eC z) := by
    first
      | exact hE.const_smul (Real.sqrt v)
      | fun_prop
  have h := size_core (stdGaussPi n) (N := n) (by omega) (Aof (DX X) S) hg0 hfl hv m hR
    (fun z => Real.sqrt v • LX.eC z) hξ Gy hGy
  simp only [Fintype.card_coe] at h
  exact h

end SmcBvs.DT
