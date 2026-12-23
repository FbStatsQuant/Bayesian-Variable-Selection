import SmcBvs.Cor2G.Part2.Defs
import SmcBvs.Probability.Gaussian

/-!
# Corollary 2G, Part II: Proposition 5.1(a), `(FG) ⇒ (K)` (`A4_cor2g_part2.tex`, `A4:propFamily`)

This file follows `A4_cor2g_part2.tex`, Steps 1–5 (`A4:step1` to `A4:step5`), with the same constants
`C_p, c_g, c_t, C_t, C_W, c_W, C_K, c_K, γ, n_K`.

## What is proved here
Lean keeps two lemmas, `lemDens` (upper bound on the data density) and `lemLow` (lower bound on the reference density), where the
paper has the one Lemma `A4:lemRatio`; `(A4.1)`, `(A4.2)` are the paper's `A4:comp`, `A4:gam`.
* **(A4.1)** (`comparison_A41`): the measure-level comparison
  `∫∫ K dp_W dμ ≤ M ∫∫ K dg_W dμ + ∫ p_W(𝖱ᶜ) dμ` for any `[0,1]`-valued kernel `K`, whenever `p_W ≤ M g_W` on `𝖱`;
  `dom_of_dens` turns "density of `p_W` ≤ `C_p`" and "density of `g_W` ≥ `c` on `𝖱`" into that domination.
* **Step 3** (`lemLow_core`, `lemLow`): the reference density
  `g(t,v) = φ_{k+1}(t) √(2d) f_d(d + √(2d) v)` is `≥ c_g e^{-5R²}` on `𝖱 = {‖t‖ ∨ |v| ≤ R}`, with
  `c_g = (2π)^{-(k+1)/2} e^{-2}/8`, using the upper Gamma bound of `(A4.2)` and `log(1+u) - u ≥ -u²` (`|u| ≤ 1/2`).
  Exported for `FamilyFJ` (Step 3 at `k = 0`).
* **Step 2 analytic part** (`chiSq_sup_le`, `lemDens_const_le`): `(A4.3)` `sup f_m ≤ e^{1/2}/√m` (`m ≥ 4`) from the lower
  Gamma bound, and the arithmetic `(2π a²)^{-(k+1)/2} · √(2d) a^{-2} e^{1/2}/√(d-1) ≤ C_p`.
* **Step 5** (`step5_clip`): the clip optimisation `R² := log(1/g)/(5 + c_t)` clipped to `[1, n/64]`.
* **Assembly** (`prop_family_fg_implies_K_of_steps`): `(FG)` + `(A4.2)` + the step data below `⇒ (K)` with
  `C_K, c_K, γ, n_K` exactly as in Step 5 (depending only on `(k, C₀, c₀, a₀)`).

## What is packaged as an explicit hypothesis
* `GammaA42` — the two elementary Gamma bounds `(A4.2)` (proved in `GenericProb.lean`).
* `FGStepRep tr P k C₀ c₀ a₀ n` — for each `n ≥ n_K`, the probabilistic content of Steps 1, 2, 4 and the law
  identification of Step 3, in the exact form the proof uses:
  - Step 1 (`A4:lemKernel`): a law `μ_W` of `W`, conditional laws `p_W`, `g_W` of `(t, v)` given `W` (data / `G_n`),
    and a `[0,1]`-valued kernel `𝒦(W, (t, v); B)` with `P_n^H(B) = E ∫ 𝒦 dp_W`, `G_n^H(B) = E ∫ 𝒦 dg_W`;
  - Step 2 (`A4:lemRatio`, probabilistic part): `p_W(A) ≤ C_p · Leb(A)`;
  - Step 3 (law of `(t, v)` under `G_n`): `g_W` has density `φ_{k+1}(t) √(2d) f_d(d + √(2d) v)`, `d = n - (k+1)`;
  - Step 4 (`A4:lemTail`): `E p_W(𝖱ᶜ) ≤ C_t e^{-c_t R²} + C_W e^{-c_W n}` for `1 ≤ R ≤ √n/8`.
  These are proved in `Part2/FGStepRep.lean`, not here. Formalisation choice: `O` is taken `n × (k+1)` with
  orthonormal columns whose span contains `col(H_W)` (equal to it on the event `𝒲` where `rank H_W = k + 1`), so
  `r = k + 1` and `d = n - (k + 1)` are deterministic; the kernel computation of `A4:lemKernel` is unchanged
  (`Q H_W = H_W` still holds), and Step 2 uses `r ≤ k + 1` only through `(2π a_n²)^{-r/2} ≤ max(1, (2π a₀²)^{-(k+1)/2})`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Real Set

namespace SmcBvs
namespace Cor2G

/-! ## Elementary analytic facts -/

/-- `log(1 + u) - u ≥ -u²` for `|u| ≤ 1/2` (`A4:lemLow`). -/
theorem log_one_add_sub_ge_neg_sq {u : ℝ} (hu : |u| ≤ 1 / 2) : -u ^ 2 ≤ Real.log (1 + u) - u := by
  have hu' := abs_le.mp hu
  rcases le_or_gt 0 u with h | h
  · have := log_one_add_ge h
    nlinarith [sq_nonneg u]
  · have hy0 : 0 ≤ -u := by linarith
    have hy1 : -u < 1 := by linarith
    have h2 := neg_log_one_sub_le hy0 hy1
    have e : (1 : ℝ) - -u = 1 + u := by ring
    rw [e, neg_sq] at h2
    have h3 : u ^ 2 / (2 * (1 + u)) ≤ u ^ 2 := div_le_self (sq_nonneg _) (by linarith)
    linarith

/-- The two elementary Gamma bounds `(A4.2)`: for `z ≥ 1`,
`e^{-1/2} √z z^z e^{-z} ≤ Γ(z+1) ≤ 8 √z z^z e^{-z}`. (Proved in `GenericProb.lean`.) -/
def GammaA42 : Prop :=
  ∀ z : ℝ, 1 ≤ z →
    Real.exp (-(1 / 2)) * Real.sqrt z * z ^ z * Real.exp (-z) ≤ Real.Gamma (z + 1) ∧
      Real.Gamma (z + 1) ≤ 8 * Real.sqrt z * z ^ z * Real.exp (-z)

/-- The `χ²_d` density `f_d(x) = x^{d/2-1} e^{-x/2} / (2^{d/2} Γ(d/2))` (`x ≥ 0`). -/
def chiSqPDFReal (d : ℕ) (x : ℝ) : ℝ := gammaPDFReal ((d : ℝ) / 2) (1 / 2) x

/-- Key identity: `Γ`-density with shape `z + 1`, rate `1/2`, at `2z(1+u)`, times `Γ(z+1)`. -/
lemma gammaPDF_half_numer {z u : ℝ} (hz0 : 0 < z) (hu0 : 0 < 1 + u) :
    (1 / 2 : ℝ) ^ (z + 1) * (2 * z * (1 + u)) ^ (z + 1 - 1) * Real.exp (-(1 / 2 * (2 * z * (1 + u))))
      = 1 / 2 * (z ^ z * Real.exp (-z)) * Real.exp (z * (Real.log (1 + u) - u)) := by
  have hx : 0 < 2 * z * (1 + u) := mul_pos (mul_pos two_pos hz0) hu0
  rw [add_sub_cancel_right, Real.rpow_def_of_pos (by norm_num : (0 : ℝ) < 1 / 2),
    Real.rpow_def_of_pos hx, Real.rpow_def_of_pos hz0]
  conv_rhs => rw [← Real.exp_log (show (0 : ℝ) < 1 / 2 by norm_num)]
  simp only [← Real.exp_add]
  congr 1
  rw [Real.log_mul (mul_pos two_pos hz0).ne' hu0.ne', Real.log_mul two_ne_zero hz0.ne', one_div,
    Real.log_inv]
  ring

/-- Lower bound for the `Γ(z+1, 1/2)` density at `2z(1+u)` from the upper bound in `(A4.2)`:
`f ≥ exp{z [log(1+u) - u]} / (16 √z)`. -/
theorem gammaPDF_half_lower (hG : GammaA42) {z u : ℝ} (hz : 1 ≤ z) (hu : -1 < u) :
    Real.exp (z * (Real.log (1 + u) - u)) / (16 * Real.sqrt z) ≤
      gammaPDFReal (z + 1) (1 / 2) (2 * z * (1 + u)) := by
  have hz0 : 0 < z := by linarith
  have hu0 : 0 < 1 + u := by linarith
  have hx : 0 < 2 * z * (1 + u) := mul_pos (mul_pos two_pos hz0) hu0
  have hup := (hG z hz).2
  have hΓ : 0 < Real.Gamma (z + 1) := Real.Gamma_pos_of_pos (by linarith)
  have hsz : 0 < Real.sqrt z := Real.sqrt_pos.mpr hz0
  rw [gammaPDFReal, if_pos hx.le]
  rw [show (1 / 2 : ℝ) ^ (z + 1) / Real.Gamma (z + 1) * (2 * z * (1 + u)) ^ (z + 1 - 1) *
      Real.exp (-(1 / 2 * (2 * z * (1 + u)))) =
      ((1 / 2 : ℝ) ^ (z + 1) * (2 * z * (1 + u)) ^ (z + 1 - 1) *
        Real.exp (-(1 / 2 * (2 * z * (1 + u))))) / Real.Gamma (z + 1) by ring,
    gammaPDF_half_numer hz0 hu0, le_div_iff₀ hΓ]
  have hE : 0 < Real.exp (z * (Real.log (1 + u) - u)) := Real.exp_pos _
  calc Real.exp (z * (Real.log (1 + u) - u)) / (16 * Real.sqrt z) * Real.Gamma (z + 1)
      ≤ Real.exp (z * (Real.log (1 + u) - u)) / (16 * Real.sqrt z) *
          (8 * Real.sqrt z * z ^ z * Real.exp (-z)) :=
        mul_le_mul_of_nonneg_left hup (by positivity)
    _ = 1 / 2 * (z ^ z * Real.exp (-z)) * Real.exp (z * (Real.log (1 + u) - u)) := by
        rw [div_mul_eq_mul_div, div_eq_iff (mul_pos (by norm_num) hsz).ne']
        ring

/-- **`(A4.3)`**: for `m ≥ 4`, `f_m(x) ≤ e^{1/2}/√m` for every `x` (from the lower bound in `(A4.2)`). -/
theorem chiSq_sup_le (hG : GammaA42) {m : ℕ} (hm : 4 ≤ m) (x : ℝ) :
    chiSqPDFReal m x ≤ Real.exp (1 / 2) / Real.sqrt m := by
  have hmR : (4 : ℝ) ≤ m := by exact_mod_cast hm
  set z : ℝ := (m : ℝ) / 2 - 1 with hz_def
  have hz1 : 1 ≤ z := by linarith
  have hz0 : 0 < z := by linarith
  have hsz : 0 < Real.sqrt z := Real.sqrt_pos.mpr hz0
  have hsm : 0 < Real.sqrt m := Real.sqrt_pos.mpr (by linarith)
  have hlow := (hG z hz1).1
  have hΓ : 0 < Real.Gamma (z + 1) := Real.Gamma_pos_of_pos (by linarith)
  rw [chiSqPDFReal, show (m : ℝ) / 2 = z + 1 by rw [hz_def]; ring, gammaPDFReal]
  split_ifs with hx
  swap
  · positivity
  rcases hx.eq_or_lt with hx0 | hx0
  · -- `x = 0`: the density vanishes since `z > 0`
    rw [← hx0, add_sub_cancel_right, Real.zero_rpow hz0.ne']
    simp only [mul_zero, zero_mul]
    positivity
  · -- write `x = 2z(1+u)`
    set u : ℝ := x / (2 * z) - 1 with hu_def
    have hz0' : z ≠ 0 := hz0.ne'
    have hu0 : 0 < 1 + u := by
      have : 0 < x / (2 * z) := div_pos hx0 (mul_pos two_pos hz0)
      rw [hu_def]; linarith
    have hxu : x = 2 * z * (1 + u) := by rw [hu_def]; field_simp; ring
    rw [hxu]
    rw [show (1 / 2 : ℝ) ^ (z + 1) / Real.Gamma (z + 1) * (2 * z * (1 + u)) ^ (z + 1 - 1) *
        Real.exp (-(1 / 2 * (2 * z * (1 + u)))) =
        ((1 / 2 : ℝ) ^ (z + 1) * (2 * z * (1 + u)) ^ (z + 1 - 1) *
          Real.exp (-(1 / 2 * (2 * z * (1 + u))))) / Real.Gamma (z + 1) by ring,
      gammaPDF_half_numer hz0 hu0, div_le_iff₀ hΓ]
    -- `log(1+u) - u ≤ 0`
    have hlog : Real.log (1 + u) - u ≤ 0 := by
      have := Real.log_le_sub_one_of_pos hu0
      linarith
    have hE : Real.exp (z * (Real.log (1 + u) - u)) ≤ 1 :=
      Real.exp_le_one_iff.mpr (mul_nonpos_of_nonneg_of_nonpos hz0.le hlog)
    have hZ : 0 < 1 / 2 * (z ^ z * Real.exp (-z)) :=
      mul_pos (by norm_num) (mul_pos (Real.rpow_pos_of_pos hz0 z) (Real.exp_pos _))
    have hsm' : Real.sqrt m ≠ 0 := hsm.ne'
    -- `√m ≤ 2√z`, since `m = 2z + 2 ≤ 4z`
    have hm2 : Real.sqrt m ≤ 2 * Real.sqrt z := by
      rw [show (2 : ℝ) * Real.sqrt z = Real.sqrt (4 * z) by
        rw [Real.sqrt_mul (by norm_num), show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
      exact Real.sqrt_le_sqrt (by rw [hz_def]; linarith)
    calc 1 / 2 * (z ^ z * Real.exp (-z)) * Real.exp (z * (Real.log (1 + u) - u))
        ≤ 1 / 2 * (z ^ z * Real.exp (-z)) * 1 := mul_le_mul_of_nonneg_left hE hZ.le
      _ = Real.exp (1 / 2) / Real.sqrt m *
            (Real.exp (-(1 / 2)) * (Real.sqrt m / 2) * z ^ z * Real.exp (-z)) := by
          rw [show Real.exp (1 / 2) / Real.sqrt m *
              (Real.exp (-(1 / 2)) * (Real.sqrt m / 2) * z ^ z * Real.exp (-z)) =
              (Real.exp (1 / 2) * Real.exp (-(1 / 2))) * (Real.sqrt m / Real.sqrt m) *
                (1 / 2 * (z ^ z * Real.exp (-z))) by ring, ← Real.exp_add, div_self hsm']
          norm_num
      _ ≤ Real.exp (1 / 2) / Real.sqrt m *
            (Real.exp (-(1 / 2)) * Real.sqrt z * z ^ z * Real.exp (-z)) :=
          mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right
            (mul_le_mul_of_nonneg_left (by linarith) (Real.exp_pos _).le)
            (Real.rpow_pos_of_pos hz0 z).le) (Real.exp_pos _).le) (by positivity)
      _ ≤ Real.exp (1 / 2) / Real.sqrt m * Real.Gamma (z + 1) :=
          mul_le_mul_of_nonneg_left hlow (by positivity)

/-! ## Constants (all depending only on `(k, C₀, c₀, a₀)`) -/

/-- `C_p := 2 e^{1/2} a₀^{-2} max{1, (2π a₀²)^{-(k+1)/2}}` (`A4:lemDens`). -/
def fgCp (k : ℕ) (a0 : ℝ) : ℝ :=
  2 * Real.exp (1 / 2) * (a0 ^ 2)⁻¹ * max 1 ((2 * π * a0 ^ 2) ^ (-((k : ℝ) + 1) / 2))

/-- `c_g := (2π)^{-(k+1)/2} e^{-2} / 8` (`A4:lemLow`). -/
def fgcg (k : ℕ) : ℝ := (2 * π) ^ (-((k : ℝ) + 1) / 2) * Real.exp (-2) / 8

/-- `C₁ := max{1, C₀}` (`A4:lemTail`). -/
def fgC1 (C0 : ℝ) : ℝ := max 1 C0

/-- `c_t := min{c₀ / (4(k+1) C₁² (1+C₀²)), 1/(1138 (1+C₀²)²)}` (`A4:lemTail`). -/
def fgct (k : ℕ) (C0 c0 : ℝ) : ℝ :=
  min (c0 / (4 * ((k : ℝ) + 1) * fgC1 C0 ^ 2 * (1 + C0 ^ 2))) (1 / (1138 * (1 + C0 ^ 2) ^ 2))

/-- `C_t := 2(k+1) + 2` (`A4:lemTail`). -/
def fgCt (k : ℕ) : ℝ := 2 * ((k : ℝ) + 1) + 2

/-- `C_𝒲 := 2(k+1)²` (`A4:lemTail`). -/
def fgCW (k : ℕ) : ℝ := 2 * ((k : ℝ) + 1) ^ 2

/-- `c_𝒲 := c₀² / (8 (k+1)² (1+C₀²)²)` (`A4:lemTail`). -/
def fgcW (k : ℕ) (C0 c0 : ℝ) : ℝ := c0 ^ 2 / (8 * ((k : ℝ) + 1) ^ 2 * (1 + C0 ^ 2) ^ 2)

/-- `γ := c_t / (5 + c_t)` (Step 5). -/
def fgγ (k : ℕ) (C0 c0 : ℝ) : ℝ := fgct k C0 c0 / (5 + fgct k C0 c0)

/-- `C_K := max{C_p/c_g + C_t, e^{c_t}, C_t + C_𝒲}` (Step 5). -/
def fgCK (k : ℕ) (C0 c0 a0 : ℝ) : ℝ :=
  max (fgCp k a0 / fgcg k + fgCt k) (max (Real.exp (fgct k C0 c0)) (fgCt k + fgCW k))

/-- `c_K := min{c_𝒲, c_t/64}` (Step 5). -/
def fgcK (k : ℕ) (C0 c0 : ℝ) : ℝ := min (fgcW k C0 c0) (fgct k C0 c0 / 64)

/-- `n_K := max{k+6, 24, 64(k+1)²}` (Step 5). -/
def fgnK (k : ℕ) : ℕ := max (k + 6) (max 24 (64 * (k + 1) ^ 2))

lemma fgcg_pos (k : ℕ) : 0 < fgcg k := by unfold fgcg; positivity

lemma fgCp_nonneg (k : ℕ) (a0 : ℝ) : 0 ≤ fgCp k a0 := by
  unfold fgCp
  have : (0 : ℝ) ≤ max 1 ((2 * π * a0 ^ 2) ^ (-((k : ℝ) + 1) / 2)) := le_trans zero_le_one (le_max_left _ _)
  exact mul_nonneg (by positivity) this

lemma fgCt_pos (k : ℕ) : 0 < fgCt k := by unfold fgCt; positivity

lemma fgCW_pos (k : ℕ) : 0 < fgCW k := by unfold fgCW; positivity

lemma fgct_pos (k : ℕ) {C0 c0 : ℝ} (hc0 : 0 < c0) : 0 < fgct k C0 c0 := by
  unfold fgct fgC1
  have hm : (0 : ℝ) < max 1 C0 := lt_of_lt_of_le zero_lt_one (le_max_left _ _)
  exact lt_min (div_pos hc0 (mul_pos (mul_pos (by positivity) (pow_pos hm 2)) (by positivity)))
    (by positivity)

lemma fgcW_pos (k : ℕ) {C0 c0 : ℝ} (hc0 : 0 < c0) : 0 < fgcW k C0 c0 := by
  unfold fgcW; exact div_pos (pow_pos hc0 2) (by positivity)

/-- **Step 2, arithmetic part** (`A4:lemDens`): for `a₀ ≤ a ≤ 1`, `d ≥ 5`,
`(2π a²)^{-(k+1)/2} · (√(2d) a^{-2} e^{1/2} / √(d-1)) ≤ C_p`. -/
theorem lemDens_const_le (k : ℕ) {a0 a : ℝ} (ha0 : 0 < a0) (ha : a0 ≤ a) (ha1 : a ≤ 1) {d : ℝ} (hd : 5 ≤ d) :
    (2 * π * a ^ 2) ^ (-((k : ℝ) + 1) / 2) *
        (Real.sqrt (2 * d) * (a ^ 2)⁻¹ * Real.exp (1 / 2) / Real.sqrt (d - 1)) ≤ fgCp k a0 := by
  have ha' : 0 < a := lt_of_lt_of_le ha0 ha
  have hexp : -((k : ℝ) + 1) / 2 ≤ 0 := by
    have : (0 : ℝ) ≤ k := Nat.cast_nonneg k
    linarith
  -- Gaussian factor: `(2π a²)^{-(k+1)/2} ≤ max{1, (2π a₀²)^{-(k+1)/2}}`
  have hG : (2 * π * a ^ 2) ^ (-((k : ℝ) + 1) / 2) ≤
      max 1 ((2 * π * a0 ^ 2) ^ (-((k : ℝ) + 1) / 2)) :=
    le_trans (Real.rpow_le_rpow_of_nonpos (mul_pos (mul_pos two_pos Real.pi_pos) (pow_pos ha0 2))
      (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ ha0.le ha 2) (by positivity)) hexp) (le_max_right _ _)
  -- `√(2d)/√(d-1) ≤ 2`
  have hd1 : 0 < Real.sqrt (d - 1) := Real.sqrt_pos.mpr (by linarith)
  have hsq : Real.sqrt (2 * d) ≤ 2 * Real.sqrt (d - 1) := by
    rw [show (2 : ℝ) * Real.sqrt (d - 1) = Real.sqrt (4 * (d - 1)) by
      rw [Real.sqrt_mul (by norm_num), show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
    exact Real.sqrt_le_sqrt (by linarith)
  have hainv : (a ^ 2)⁻¹ ≤ (a0 ^ 2)⁻¹ := inv_anti₀ (pow_pos ha0 2) (pow_le_pow_left₀ ha0.le ha 2)
  have hX : Real.sqrt (2 * d) * (a ^ 2)⁻¹ * Real.exp (1 / 2) / Real.sqrt (d - 1) ≤
      2 * Real.exp (1 / 2) * (a0 ^ 2)⁻¹ := by
    rw [div_le_iff₀ hd1]
    calc Real.sqrt (2 * d) * (a ^ 2)⁻¹ * Real.exp (1 / 2)
        ≤ (2 * Real.sqrt (d - 1)) * (a0 ^ 2)⁻¹ * Real.exp (1 / 2) := by gcongr
      _ = 2 * Real.exp (1 / 2) * (a0 ^ 2)⁻¹ * Real.sqrt (d - 1) := by ring
  have hM0 : (0 : ℝ) ≤ max 1 ((2 * π * a0 ^ 2) ^ (-((k : ℝ) + 1) / 2)) :=
    le_trans zero_le_one (le_max_left _ _)
  unfold fgCp
  calc (2 * π * a ^ 2) ^ (-((k : ℝ) + 1) / 2) *
        (Real.sqrt (2 * d) * (a ^ 2)⁻¹ * Real.exp (1 / 2) / Real.sqrt (d - 1))
      ≤ max 1 ((2 * π * a0 ^ 2) ^ (-((k : ℝ) + 1) / 2)) * (2 * Real.exp (1 / 2) * (a0 ^ 2)⁻¹) :=
        mul_le_mul hG hX (by positivity) hM0
    _ = _ := by ring

/-! ## Step 3: the reference density bounded below (`A4:lemLow`) -/

/-- Standard Gaussian density on `ℝ^r`. -/
def gaussPDFPi (r : ℕ) (t : Fin r → ℝ) : ℝ :=
  (2 * π) ^ (-(r : ℝ) / 2) * Real.exp (-(∑ a, t a ^ 2) / 2)

lemma gaussPDFPi_nonneg (r : ℕ) (t : Fin r → ℝ) : 0 ≤ gaussPDFPi r t := by
  unfold gaussPDFPi; positivity

/-- The density of `(t, v)` under `G_n` given `W`: `g(t, v) = φ_r(t) √(2d) f_d(d + √(2d) v)`
(`t ~ N(0, I_r)` independent of `ℓ ~ χ²_d`, `v = (ℓ - d)/√(2d)`). -/
def refDensTV (r d : ℕ) (y : (Fin r → ℝ) × ℝ) : ℝ :=
  gaussPDFPi r y.1 * (Real.sqrt (2 * (d : ℝ)) * chiSqPDFReal d ((d : ℝ) + Real.sqrt (2 * (d : ℝ)) * y.2))

/-- The box `𝖱 = {‖t‖ ∨ |v| ≤ R}`. -/
def boxR (r : ℕ) (R : ℝ) : Set ((Fin r → ℝ) × ℝ) := {y | (∑ a, y.1 a ^ 2) ≤ R ^ 2 ∧ |y.2| ≤ R}

lemma measurableSet_boxR (r : ℕ) (R : ℝ) : MeasurableSet (boxR r R) := by
  have h1 : Measurable fun y : (Fin r → ℝ) × ℝ => ∑ a, y.1 a ^ 2 :=
    (continuous_finset_sum _ fun a _ => ((continuous_apply a).comp continuous_fst).pow 2).measurable
  have h2 : Measurable fun y : (Fin r → ℝ) × ℝ => |y.2| := (continuous_abs.comp continuous_snd).measurable
  rw [boxR, Set.setOf_and]
  exact (measurableSet_le h1 measurable_const).inter (measurableSet_le h2 measurable_const)

/-- **`A4:lemLow`, core form** (any `d ≥ 12`, `R ≥ 0`, `32 R² ≤ d`): on `𝖱`,
`g(t, v) ≥ c_g e^{-5R²}` with `c_g = (2π)^{-(k+1)/2} e^{-2}/8`. -/
theorem lemLow_core (hG : GammaA42) {k d : ℕ} (hd : 12 ≤ d) {R : ℝ} (hR0 : 0 ≤ R)
    (hRd : 32 * R ^ 2 ≤ d) {y : (Fin (k + 1) → ℝ) × ℝ} (hy : y ∈ boxR (k + 1) R) :
    fgcg k * Real.exp (-(5 * R ^ 2)) ≤ refDensTV (k + 1) d y := by
  obtain ⟨ht, hv⟩ := hy
  unfold refDensTV
  have hdR : (12 : ℝ) ≤ d := by exact_mod_cast hd
  set v := y.2 with hv_def
  set s := Real.sqrt (2 * (d : ℝ)) with hs_def
  have hs0 : 0 ≤ s := Real.sqrt_nonneg _
  have hs2 : s ^ 2 = 2 * d := Real.sq_sqrt (by positivity)
  set z : ℝ := (d : ℝ) / 2 - 1 with hz_def
  have hz1 : 1 ≤ z := by linarith
  have hd2pos : (0 : ℝ) < d - 2 := by linarith
  have hd2ne : (d : ℝ) - 2 ≠ 0 := hd2pos.ne'
  set u : ℝ := (s * v + 2) / (d - 2) with hu_def
  have hx : (d : ℝ) + s * v = 2 * z * (1 + u) := by
    rw [hu_def, hz_def]; field_simp; ring
  have hsR : s * R ≤ d / 4 := by
    have h1 : (s * R) ^ 2 ≤ (d / 4) ^ 2 := by
      rw [mul_pow, hs2]
      nlinarith [mul_le_mul_of_nonneg_left hRd (by positivity : (0 : ℝ) ≤ d)]
    have := Real.sqrt_le_sqrt h1
    rwa [Real.sqrt_sq (mul_nonneg hs0 hR0), Real.sqrt_sq (by positivity)] at this
  have hv' := abs_le.mp hv
  have hsv1 : s * v ≤ s * R := mul_le_mul_of_nonneg_left hv'.2 hs0
  have hsv2 : -(s * R) ≤ s * v := by nlinarith [mul_le_mul_of_nonneg_left hv'.1 hs0]
  have hu : |u| ≤ 1 / 2 := by
    rw [hu_def, abs_div, abs_of_pos hd2pos, div_le_iff₀ hd2pos, abs_le]
    constructor <;> linarith
  have hu1 : -1 < u := by linarith [(abs_le.mp hu).1]
  have hchi := gammaPDF_half_lower hG hz1 hu1
  have hchi' : chiSqPDFReal d ((d : ℝ) + s * v) = gammaPDFReal (z + 1) (1 / 2) (2 * z * (1 + u)) := by
    rw [chiSqPDFReal, hx, show (d : ℝ) / 2 = z + 1 by rw [hz_def]; ring]
  have hzu : z * u ^ 2 ≤ 4 * v ^ 2 + 1 := by
    have e : z * u ^ 2 = (s * v + 2) ^ 2 / (2 * (d - 2)) := by
      rw [hu_def, hz_def]; field_simp
    rw [e, div_le_iff₀ (by linarith)]
    have hsv : (s * v) ^ 2 = 2 * d * v ^ 2 := by rw [mul_pow, hs2]
    nlinarith [sq_nonneg (s * v - 2), mul_nonneg (by linarith : (0 : ℝ) ≤ d - 4) (sq_nonneg v)]
  have hexp : -(4 * v ^ 2 + 1) ≤ z * (Real.log (1 + u) - u) := by
    have h1 := log_one_add_sub_ge_neg_sq hu
    have := mul_le_mul_of_nonneg_left h1 (by linarith : (0 : ℝ) ≤ z)
    nlinarith
  have hsz : 2 * Real.sqrt z ≤ s := by
    rw [show (2 : ℝ) * Real.sqrt z = Real.sqrt (4 * z) by
      rw [Real.sqrt_mul (by norm_num), show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
    exact Real.sqrt_le_sqrt (by rw [hz_def]; linarith)
  have hvR : v ^ 2 ≤ R ^ 2 := by nlinarith
  have hchi_final : Real.exp (-1) / 8 * Real.exp (-(4 * R ^ 2)) ≤
      s * chiSqPDFReal d ((d : ℝ) + s * v) := by
    rw [hchi']
    have hsq : 0 < Real.sqrt z := Real.sqrt_pos.mpr (by linarith)
    calc Real.exp (-1) / 8 * Real.exp (-(4 * R ^ 2))
        ≤ Real.exp (-(4 * v ^ 2 + 1)) / 8 := by
          rw [div_mul_eq_mul_div, ← Real.exp_add]
          gcongr
          linarith
      _ ≤ s * (Real.exp (z * (Real.log (1 + u) - u)) / (16 * Real.sqrt z)) := by
          rw [mul_div_assoc', le_div_iff₀ (mul_pos (by norm_num) hsq)]
          have hE : Real.exp (-(4 * v ^ 2 + 1)) ≤ Real.exp (z * (Real.log (1 + u) - u)) :=
            Real.exp_le_exp.mpr hexp
          calc Real.exp (-(4 * v ^ 2 + 1)) / 8 * (16 * Real.sqrt z)
              = (2 * Real.sqrt z) * Real.exp (-(4 * v ^ 2 + 1)) := by ring
            _ ≤ s * Real.exp (z * (Real.log (1 + u) - u)) :=
                mul_le_mul hsz hE (Real.exp_pos _).le hs0
      _ ≤ s * gammaPDFReal (z + 1) (1 / 2) (2 * z * (1 + u)) := mul_le_mul_of_nonneg_left hchi hs0
  have hgauss : (2 * π) ^ (-((k : ℝ) + 1) / 2) * Real.exp (-(R ^ 2) / 2) ≤ gaussPDFPi (k + 1) y.1 := by
    unfold gaussPDFPi
    push_cast
    gcongr
  have hA : 0 < (2 * π) ^ (-((k : ℝ) + 1) / 2) := by positivity
  calc fgcg k * Real.exp (-(5 * R ^ 2))
      = (2 * π) ^ (-((k : ℝ) + 1) / 2) / 8 * Real.exp (-2 + -(5 * R ^ 2)) := by
        unfold fgcg; rw [Real.exp_add]; ring
    _ ≤ (2 * π) ^ (-((k : ℝ) + 1) / 2) / 8 * Real.exp (-(R ^ 2) / 2 + (-1 + -(4 * R ^ 2))) := by
        exact mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (by nlinarith [sq_nonneg R])) (by positivity)
    _ = ((2 * π) ^ (-((k : ℝ) + 1) / 2) * Real.exp (-(R ^ 2) / 2)) *
          (Real.exp (-1) / 8 * Real.exp (-(4 * R ^ 2))) := by
        rw [Real.exp_add, Real.exp_add]; ring
    _ ≤ gaussPDFPi (k + 1) y.1 * (s * chiSqPDFReal d ((d : ℝ) + s * v)) :=
        mul_le_mul hgauss hchi_final (by positivity) (gaussPDFPi_nonneg _ _)

/-- **`A4:lemLow`** (paper form): for `n ≥ max{2(k+1), 24}` and `1 ≤ R ≤ √n/8`, on `𝖱`,
`g(t, v) ≥ c_g e^{-5R²}` with `d = n - (k + 1)`. -/
theorem lemLow (hG : GammaA42) {k n : ℕ} (hn1 : 2 * (k + 1) ≤ n) (hn2 : 24 ≤ n) {R : ℝ}
    (hR1 : 1 ≤ R) (hR2 : R ≤ Real.sqrt n / 8) {y : (Fin (k + 1) → ℝ) × ℝ} (hy : y ∈ boxR (k + 1) R) :
    fgcg k * Real.exp (-(5 * R ^ 2)) ≤ refDensTV (k + 1) (n - (k + 1)) y := by
  have hR0 : 0 ≤ R := by linarith
  have hdR : ((n - (k + 1) : ℕ) : ℝ) = n - (k + 1) := by
    rw [Nat.cast_sub (by omega)]; push_cast; ring
  have hn1' : (2 * ((k : ℝ) + 1)) ≤ n := by exact_mod_cast hn1
  have hn2' : (24 : ℝ) ≤ n := by exact_mod_cast hn2
  have hRsq : R ^ 2 ≤ n / 64 := by
    have := pow_le_pow_left₀ hR0 hR2 2
    rwa [div_pow, Real.sq_sqrt (Nat.cast_nonneg _), show (8 : ℝ) ^ 2 = 64 by norm_num] at this
  refine lemLow_core hG (by omega) hR0 ?_ hy
  rw [hdR]
  linarith

/-! ## (A4.1): the comparison, measure-theoretic form -/

/-- **(A4.1)**: if `K ∈ [0,1]` and `p_W ≤ M g_W` on `𝖱` for every `W`, then
`E ∫ K dp_W ≤ M · E ∫ K dg_W + E p_W(𝖱ᶜ)`. -/
theorem comparison_A41 {Ω Y : Type*} [MeasurableSpace Ω] [MeasurableSpace Y]
    (μ : Measure Ω) (p g : Kernel Ω Y) (F : Ω → Y → ℝ≥0∞) (hF : ∀ w y, F w y ≤ 1)
    {S : Set Y} (hS : MeasurableSet S) {M : ℝ≥0∞} (hM : M ≠ ∞)
    (hdom : ∀ w (A : Set Y), MeasurableSet A → A ⊆ S → p w A ≤ M * g w A) :
    ∫⁻ w, ∫⁻ y, F w y ∂(p w) ∂μ ≤ M * ∫⁻ w, ∫⁻ y, F w y ∂(g w) ∂μ + ∫⁻ w, p w Sᶜ ∂μ := by
  have hpt : ∀ w, ∫⁻ y, F w y ∂(p w) ≤ M * ∫⁻ y, F w y ∂(g w) + p w Sᶜ := by
    intro w
    rw [← lintegral_add_compl (F w) hS]
    refine add_le_add ?_ ?_
    · have hle : (p w).restrict S ≤ M • (g w).restrict S := by
        rw [Measure.le_iff]
        intro A hA
        rw [Measure.restrict_apply hA, Measure.smul_apply, Measure.restrict_apply hA, smul_eq_mul]
        exact hdom w _ (hA.inter hS) Set.inter_subset_right
      calc ∫⁻ y in S, F w y ∂(p w) ≤ ∫⁻ y, F w y ∂(M • (g w).restrict S) := lintegral_mono' hle le_rfl
        _ = M * ∫⁻ y in S, F w y ∂(g w) := by rw [lintegral_smul_measure, smul_eq_mul]
        _ ≤ M * ∫⁻ y, F w y ∂(g w) := mul_le_mul' le_rfl (setLIntegral_le_lintegral _ _)
    · calc ∫⁻ y in Sᶜ, F w y ∂(p w) ≤ ∫⁻ _ in Sᶜ, 1 ∂(p w) := lintegral_mono fun y => hF w y
        _ = p w Sᶜ := by rw [setLIntegral_const, one_mul]
  calc ∫⁻ w, ∫⁻ y, F w y ∂(p w) ∂μ ≤ ∫⁻ w, (M * ∫⁻ y, F w y ∂(g w) + p w Sᶜ) ∂μ := lintegral_mono hpt
    _ = ∫⁻ w, M * ∫⁻ y, F w y ∂(g w) ∂μ + ∫⁻ w, p w Sᶜ ∂μ :=
        lintegral_add_right _ (p.measurable_coe hS.compl)
    _ = M * ∫⁻ w, ∫⁻ y, F w y ∂(g w) ∂μ + ∫⁻ w, p w Sᶜ ∂μ := by rw [lintegral_const_mul' _ _ hM]

/-- From densities to domination: if `p(A) ≤ C_p Leb(A)` and `g` has a density `≥ c > 0` on `S`, then
`p(A) ≤ (C_p/c) g(A)` for measurable `A ⊆ S`. -/
theorem dom_of_dens {Y : Type*} [MeasureSpace Y] {p g : Measure Y} {Cp c : ℝ} (hc : 0 < c) (hCp : 0 ≤ Cp)
    (hp : ∀ A, MeasurableSet A → p A ≤ ENNReal.ofReal Cp * volume A)
    {f : Y → ℝ} (hg : g = volume.withDensity (fun y => ENNReal.ofReal (f y)))
    {S : Set Y} (hf : ∀ y ∈ S, c ≤ f y) :
    ∀ A, MeasurableSet A → A ⊆ S → p A ≤ ENNReal.ofReal (Cp / c) * g A := by
  intro A hA hAS
  have hgA : ENNReal.ofReal c * volume A ≤ g A := by
    rw [hg, withDensity_apply _ hA, ← setLIntegral_const]
    exact setLIntegral_mono' hA fun y hy => ENNReal.ofReal_le_ofReal (hf y (hAS hy))
  calc p A ≤ ENNReal.ofReal Cp * volume A := hp A hA
    _ = ENNReal.ofReal (Cp / c) * (ENNReal.ofReal c * volume A) := by
        rw [← mul_assoc, ← ENNReal.ofReal_mul (div_nonneg hCp hc.le), div_mul_cancel₀ _ hc.ne']
    _ ≤ ENNReal.ofReal (Cp / c) * g A := by gcongr

/-! ## Step 5: the clip optimisation -/

/-- **Step 5**: if `p ≤ M e^{5R²} g + C_t e^{-c_t R²} + C_W e^{-c_W n}` for every `1 ≤ R ≤ √n/8`, then with
`γ = c_t/(5 + c_t)`, `C_K = max{M + C_t, e^{c_t}, C_t + C_W}`, `c_K = min{c_W, c_t/64}`:
`p ≤ C_K g^γ + C_K e^{-c_K n}`. -/
theorem step5_clip {M Ct ct CW cW nr p g : ℝ} (hM : 0 ≤ M) (hCt : 0 ≤ Ct) (hct : 0 < ct) (hCW : 0 ≤ CW)
    (hn : 64 ≤ nr) (hp1 : p ≤ 1) (hg0 : 0 ≤ g)
    (h : ∀ R : ℝ, 1 ≤ R → R ≤ Real.sqrt nr / 8 →
      p ≤ M * Real.exp (5 * R ^ 2) * g + Ct * Real.exp (-(ct * R ^ 2)) + CW * Real.exp (-(cW * nr))) :
    p ≤ max (M + Ct) (max (Real.exp ct) (Ct + CW)) * g ^ (ct / (5 + ct)) +
        max (M + Ct) (max (Real.exp ct) (Ct + CW)) * Real.exp (-(min cW (ct / 64) * nr)) := by
  have hCK1 : M + Ct ≤ max (M + Ct) (max (Real.exp ct) (Ct + CW)) := le_max_left _ _
  have hCK2 : Real.exp ct ≤ max (M + Ct) (max (Real.exp ct) (Ct + CW)) :=
    le_trans (le_max_left _ _) (le_max_right _ _)
  have hCK3 : Ct + CW ≤ max (M + Ct) (max (Real.exp ct) (Ct + CW)) :=
    le_trans (le_max_right _ _) (le_max_right _ _)
  have hcK1 : min cW (ct / 64) ≤ cW := min_le_left _ _
  have hcK2 : min cW (ct / 64) ≤ ct / 64 := min_le_right _ _
  set CK := max (M + Ct) (max (Real.exp ct) (Ct + CW)) with hCK
  set cK := min cW (ct / 64) with hcK
  have hCK0 : 0 ≤ CK := le_trans (Real.exp_pos _).le hCK2
  have hn0 : 0 ≤ nr := by linarith
  have hEK : Real.exp (-(cW * nr)) ≤ Real.exp (-(cK * nr)) :=
    Real.exp_le_exp.mpr (by nlinarith)
  have hEt : Real.exp (-(ct * (nr / 64))) ≤ Real.exp (-(cK * nr)) :=
    Real.exp_le_exp.mpr (by nlinarith)
  have hgγ0 : 0 ≤ g ^ (ct / (5 + ct)) := Real.rpow_nonneg hg0 _
  have hE0 : 0 ≤ Real.exp (-(cK * nr)) := (Real.exp_pos _).le
  have hsqn : 1 ≤ Real.sqrt nr / 8 := by
    have : (8 : ℝ) ≤ Real.sqrt nr := by
      rw [show (8 : ℝ) = Real.sqrt 64 by
        rw [show (64 : ℝ) = 8 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
      exact Real.sqrt_le_sqrt hn
    linarith
  have hR0sq : (Real.sqrt nr / 8) ^ 2 = nr / 64 := by
    rw [div_pow, Real.sq_sqrt hn0]; norm_num
  rcases hg0.eq_or_lt with hg | hg
  · -- `g = 0`: take `R² = n/64`
    have hb := h _ hsqn le_rfl
    rw [hR0sq, ← hg, mul_zero, zero_add] at hb
    calc p ≤ Ct * Real.exp (-(ct * (nr / 64))) + CW * Real.exp (-(cW * nr)) := hb
      _ ≤ Ct * Real.exp (-(cK * nr)) + CW * Real.exp (-(cK * nr)) := by gcongr
      _ = (Ct + CW) * Real.exp (-(cK * nr)) := by ring
      _ ≤ CK * Real.exp (-(cK * nr)) := mul_le_mul_of_nonneg_right hCK3 hE0
      _ ≤ CK * g ^ (ct / (5 + ct)) + CK * Real.exp (-(cK * nr)) :=
          le_add_of_nonneg_left (mul_nonneg hCK0 hgγ0)
  · -- `g > 0`
    have h5ct : 0 < 5 + ct := by linarith
    have h5ne : 5 + ct ≠ 0 := h5ct.ne'
    set L := -Real.log g with hLdef
    set s := L / (5 + ct) with hs
    have hL : L = (5 + ct) * s := by rw [hs]; field_simp
    have hgγ : g ^ (ct / (5 + ct)) = Real.exp (-(ct * s)) := by
      rw [Real.rpow_def_of_pos hg, hs, hLdef]; congr 1; ring
    have hexpg : g = Real.exp (-L) := by rw [hLdef, neg_neg, Real.exp_log hg]
    rcases lt_or_ge s 1 with hs1 | hs1
    · -- lower clip: `p ≤ 1 ≤ e^{c_t} g^γ`
      have h1 : 1 ≤ Real.exp ct * g ^ (ct / (5 + ct)) := by
        rw [hgγ, ← Real.exp_add]; exact Real.one_le_exp (by nlinarith)
      calc p ≤ 1 := hp1
        _ ≤ Real.exp ct * g ^ (ct / (5 + ct)) := h1
        _ ≤ CK * g ^ (ct / (5 + ct)) := mul_le_mul_of_nonneg_right hCK2 hgγ0
        _ ≤ _ := le_add_of_nonneg_right (mul_nonneg hCK0 hE0)
    rcases le_or_gt s (nr / 64) with hs2 | hs2
    · -- no clip: `R = √s`
      have hR1 : 1 ≤ Real.sqrt s := by
        rw [show (1 : ℝ) = Real.sqrt 1 by simp]; exact Real.sqrt_le_sqrt hs1
      have hR2 : Real.sqrt s ≤ Real.sqrt nr / 8 := by
        rw [show Real.sqrt nr / 8 = Real.sqrt (nr / 64) by
          rw [Real.sqrt_div' _ (by norm_num : (0 : ℝ) ≤ 64), show (64 : ℝ) = 8 ^ 2 by norm_num,
            Real.sqrt_sq (by norm_num)]]
        exact Real.sqrt_le_sqrt hs2
      have hRs : Real.sqrt s ^ 2 = s := Real.sq_sqrt (by linarith)
      have hb := h _ hR1 hR2
      rw [hRs] at hb
      have e1 : Real.exp (5 * s) * g = g ^ (ct / (5 + ct)) := by
        rw [hgγ]; conv_lhs => rw [hexpg]
        rw [← Real.exp_add, hL]; congr 1; ring
      calc p ≤ M * Real.exp (5 * s) * g + Ct * Real.exp (-(ct * s)) + CW * Real.exp (-(cW * nr)) := hb
        _ = (M + Ct) * g ^ (ct / (5 + ct)) + CW * Real.exp (-(cW * nr)) := by
            rw [show M * Real.exp (5 * s) * g = M * (Real.exp (5 * s) * g) by ring, e1, hgγ]; ring
        _ ≤ CK * g ^ (ct / (5 + ct)) + CK * Real.exp (-(cK * nr)) :=
            add_le_add (mul_le_mul_of_nonneg_right hCK1 hgγ0)
              (mul_le_mul (by linarith) hEK (Real.exp_pos _).le hCK0)
    · -- upper clip: `R² = n/64 < s`
      have hb := h _ hsqn le_rfl
      rw [hR0sq] at hb
      have e2 : Real.exp (5 * (nr / 64)) * g ≤ g ^ (ct / (5 + ct)) := by
        rw [hgγ]; conv_lhs => rw [hexpg]
        rw [← Real.exp_add]; apply Real.exp_le_exp.mpr; rw [hL]; nlinarith
      calc p ≤ M * Real.exp (5 * (nr / 64)) * g + Ct * Real.exp (-(ct * (nr / 64))) +
            CW * Real.exp (-(cW * nr)) := hb
        _ ≤ M * g ^ (ct / (5 + ct)) + Ct * Real.exp (-(cK * nr)) + CW * Real.exp (-(cK * nr)) := by
            rw [show M * Real.exp (5 * (nr / 64)) * g = M * (Real.exp (5 * (nr / 64)) * g) by ring]
            exact add_le_add (add_le_add (mul_le_mul_of_nonneg_left e2 hM)
              (mul_le_mul_of_nonneg_left hEt hCt)) (mul_le_mul_of_nonneg_left hEK hCW)
        _ = M * g ^ (ct / (5 + ct)) + (Ct + CW) * Real.exp (-(cK * nr)) := by ring
        _ ≤ CK * g ^ (ct / (5 + ct)) + CK * Real.exp (-(cK * nr)) :=
            add_le_add (mul_le_mul_of_nonneg_right (by linarith) hgγ0)
              (mul_le_mul_of_nonneg_right hCK3 hE0)

/-! ## The step data (Steps 1, 2, 3-law, 4) and the assembly -/

/-- The `(t, v)`-space `ℝ^{k+1} × ℝ`. -/
abbrev TVSpace (k : ℕ) := (Fin (k + 1) → ℝ) × ℝ

/-- **Probabilistic content of Steps 1, 2, 4 and of the law of `(t, v)` under `G_n` (Step 3)** at sample size
`n`, in the exact form used by (A4.1) and Step 5. (Not proved in this file; see the module docstring.)
* `ΩW, μW`: the law of `W` (the same in both experiments);
* `pW, gW`: the conditional laws of `(t, v)` given `W` under the data and under `G_n`;
* `K`: the common kernel of `A4:lemKernel`, `K W (t, v) B = 𝒦(H_W, t, ℓ; B)` with `ℓ = d + √(2d) v`. -/
structure FGStepRep (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))) (k : ℕ) (C0 c0 a0 : ℝ)
    (n : ℕ) where
  ΩW : Type
  [mΩ : MeasurableSpace ΩW]
  μW : Measure ΩW
  μW_prob : IsProbabilityMeasure μW
  pW : Kernel ΩW (TVSpace k)
  gW : Kernel ΩW (TVSpace k)
  pW_markov : IsMarkovKernel pW
  gW_markov : IsMarkovKernel gW
  K : ΩW → TVSpace k → Set (Matrix (Fin (tr.p n + 2)) (Fin (tr.p n + 2)) ℝ) → ℝ≥0∞
  K_le_one : ∀ w y B, K w y B ≤ 1
  /-- Step 1 (`A4:lemKernel`), data side. -/
  repr_P : ∀ B, MeasurableSet B → (P n).map gramHn B = ∫⁻ w, ∫⁻ y, K w y B ∂(pW w) ∂μW
  /-- Step 1 (`A4:lemKernel`), reference side. -/
  repr_G : ∀ B, MeasurableSet B → (tr.iidLaw n).map gramHn B = ∫⁻ w, ∫⁻ y, K w y B ∂(gW w) ∂μW
  /-- Step 2 (`A4:lemDens`): the density of `(t, v)` given `W` is at most `C_p`. -/
  dens_P : ∀ w (A : Set (TVSpace k)), MeasurableSet A → pW w A ≤ ENNReal.ofReal (fgCp k a0) * volume A
  /-- Step 3 (law under `G_n`): `t ~ N(0, I_{k+1})` independent of `ℓ ~ χ²_d`, `d = n - (k+1)`. -/
  dens_G : ∀ w, gW w = volume.withDensity (fun y => ENNReal.ofReal (refDensTV (k + 1) (n - (k + 1)) y))
  /-- Step 4 (`A4:lemTail`). -/
  tail : ∀ R : ℝ, 1 ≤ R → R ≤ Real.sqrt n / 8 →
    ∫⁻ w, pW w (boxR (k + 1) R)ᶜ ∂μW ≤
      ENNReal.ofReal (fgCt k * Real.exp (-(fgct k C0 c0 * R ^ 2)) +
        fgCW k * Real.exp (-(fgcW k C0 c0 * n)))

attribute [instance] FGStepRep.mΩ

/-- `E ∫ K dκ_W ≤ 1` for a Markov kernel `κ` and `K ≤ 1`. -/
lemma lintegral_kernel_le_one {Ω Y : Type*} [MeasurableSpace Ω] [MeasurableSpace Y] (μ : Measure Ω)
    [IsProbabilityMeasure μ] (κ : Kernel Ω Y) [IsMarkovKernel κ] (F : Ω → Y → ℝ≥0∞)
    (hF : ∀ w y, F w y ≤ 1) : ∫⁻ w, ∫⁻ y, F w y ∂(κ w) ∂μ ≤ 1 := by
  calc ∫⁻ w, ∫⁻ y, F w y ∂(κ w) ∂μ ≤ ∫⁻ _, (1 : ℝ≥0∞) ∂μ := by
        refine lintegral_mono fun w => ?_
        calc ∫⁻ y, F w y ∂(κ w) ≤ ∫⁻ _, (1 : ℝ≥0∞) ∂(κ w) := lintegral_mono fun y => hF w y
          _ = 1 := by simp
    _ = 1 := by simp

/-- **Proposition 5.1(a), assembled** (`A4_cor2g_part2.tex` Steps 1–5): `(FG)`, the Gamma bounds `(A4.2)` and
the step data `FGStepRep` (Steps 1, 2, 3-law, 4) for every `n ≥ n_K` give inequality `(K)` with
`C_K = max{C_p/c_g + C_t, e^{c_t}, C_t + C_W}`, `c_K = min{c_W, c_t/64}`, `γ = c_t/(5 + c_t)`,
`n_K = max{k + 6, 24, 64(k+1)²}`, all depending only on `(k, C₀, c₀, a₀)`. -/
theorem prop_family_fg_implies_K_of_steps (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
    (P : ∀ n, Measure (Data n (tr.p n))) (k : ℕ) (C0 c0 a0 : ℝ)
    (hFG : FamilyFG tr Q k C0 c0 a0) (hGam : GammaA42)
    (hrep : ∀ n, fgnK k ≤ n → Nonempty (FGStepRep tr P k C0 c0 a0 n)) :
    TransferIneqK tr P (fgCK k C0 c0 a0) (fgcK k C0 c0) (fgγ k C0 c0) (fgnK k) := by
  obtain ⟨-, hc0, -, -, -⟩ := hFG
  have hct := fgct_pos k (C0 := C0) hc0
  have hcW := fgcW_pos k (C0 := C0) hc0
  have hcg := fgcg_pos k
  have hCp := fgCp_nonneg k a0
  have hCt := fgCt_pos k
  have hCW := fgCW_pos k
  have hCKpos : 0 < fgCK k C0 c0 a0 :=
    lt_of_lt_of_le (Real.exp_pos _) (le_trans (le_max_left _ _) (le_max_right _ _))
  have h5ct : (0 : ℝ) < 5 + fgct k C0 c0 := by linarith
  have hγpos : 0 < fgγ k C0 c0 := div_pos hct h5ct
  have hcg' : fgcg k ≠ 0 := hcg.ne'
  refine ⟨hCKpos, lt_min hcW (div_pos hct (by norm_num)), hγpos,
    (div_le_one h5ct).mpr (by linarith), ?_⟩
  intro n hn B hB
  obtain ⟨rep⟩ := hrep n hn
  haveI := rep.μW_prob
  haveI := rep.pW_markov
  haveI := rep.gW_markov
  have hnK : k + 6 ≤ n ∧ 24 ≤ n ∧ 64 * (k + 1) ^ 2 ≤ n := by
    unfold fgnK at hn
    obtain ⟨h1, h2⟩ := max_le_iff.mp hn
    obtain ⟨h3, h4⟩ := max_le_iff.mp h2
    exact ⟨h1, h3, h4⟩
  have hn2k : 2 * (k + 1) ≤ n := by nlinarith [hnK.2.2]
  have hn64 : (64 : ℝ) ≤ n := by
    have : 64 ≤ n := by nlinarith [hnK.2.2]
    exact_mod_cast this
  set pB := (P n).map gramHn B with hpB
  set gB := (tr.iidLaw n).map gramHn B with hgB
  have hpB1 : pB ≤ 1 := by
    rw [hpB, rep.repr_P B hB]
    exact lintegral_kernel_le_one _ _ _ fun w y => rep.K_le_one w y B
  have hgB1 : gB ≤ 1 := by
    rw [hgB, rep.repr_G B hB]
    exact lintegral_kernel_le_one _ _ _ fun w y => rep.K_le_one w y B
  have hpne : pB ≠ ∞ := ne_top_of_le_ne_top ENNReal.one_ne_top hpB1
  have hgne : gB ≠ ∞ := ne_top_of_le_ne_top ENNReal.one_ne_top hgB1
  -- (A4.1) + Lemmas Dens, Low, Tail, for every admissible `R`
  have hcmp : ∀ R : ℝ, 1 ≤ R → R ≤ Real.sqrt n / 8 →
      pB.toReal ≤ fgCp k a0 / fgcg k * Real.exp (5 * R ^ 2) * gB.toReal +
        fgCt k * Real.exp (-(fgct k C0 c0 * R ^ 2)) + fgCW k * Real.exp (-(fgcW k C0 c0 * n)) := by
    intro R hR1 hR2
    have hc : 0 < fgcg k * Real.exp (-(5 * R ^ 2)) := mul_pos hcg (Real.exp_pos _)
    have hdom : ∀ w (A : Set (TVSpace k)), MeasurableSet A → A ⊆ boxR (k + 1) R →
        rep.pW w A ≤ ENNReal.ofReal (fgCp k a0 / (fgcg k * Real.exp (-(5 * R ^ 2)))) * rep.gW w A :=
      fun w => dom_of_dens hc hCp (rep.dens_P w) (rep.dens_G w)
        (fun y hy => lemLow hGam hn2k hnK.2.1 hR1 hR2 hy)
    have h1 := comparison_A41 rep.μW rep.pW rep.gW (fun w y => rep.K w y B)
      (fun w y => rep.K_le_one w y B) (measurableSet_boxR (k + 1) R) ENNReal.ofReal_ne_top hdom
    beta_reduce at h1
    rw [← rep.repr_P B hB, ← rep.repr_G B hB, ← hpB, ← hgB] at h1
    have h2 := h1.trans (add_le_add le_rfl (rep.tail R hR1 hR2))
    have hM : fgCp k a0 / (fgcg k * Real.exp (-(5 * R ^ 2))) = fgCp k a0 / fgcg k * Real.exp (5 * R ^ 2) := by
      rw [Real.exp_neg]; field_simp
    have hMnn : 0 ≤ fgCp k a0 / fgcg k * Real.exp (5 * R ^ 2) :=
      mul_nonneg (div_nonneg hCp hcg.le) (Real.exp_pos _).le
    have hTnn : 0 ≤ fgCt k * Real.exp (-(fgct k C0 c0 * R ^ 2)) + fgCW k * Real.exp (-(fgcW k C0 c0 * n)) :=
      add_nonneg (mul_nonneg hCt.le (Real.exp_pos _).le) (mul_nonneg hCW.le (Real.exp_pos _).le)
    have hAnn : 0 ≤ fgCp k a0 / fgcg k * Real.exp (5 * R ^ 2) * gB.toReal :=
      mul_nonneg hMnn ENNReal.toReal_nonneg
    rw [hM, ← ENNReal.ofReal_toReal hgne, ← ENNReal.ofReal_mul hMnn,
      ← ENNReal.ofReal_add hAnn hTnn] at h2
    have h3 := ENNReal.toReal_mono ENNReal.ofReal_ne_top h2
    rw [ENNReal.toReal_ofReal (add_nonneg hAnn hTnn)] at h3
    linarith
  have hp1 : pB.toReal ≤ 1 := by
    have := ENNReal.toReal_mono ENNReal.one_ne_top hpB1
    simpa using this
  have hstep := step5_clip (div_nonneg hCp hcg.le) hCt.le hct hCW.le hn64 hp1 ENNReal.toReal_nonneg hcmp
  -- back to `ℝ≥0∞`
  have hγ0 : 0 ≤ fgγ k C0 c0 := hγpos.le
  calc pB = ENNReal.ofReal pB.toReal := (ENNReal.ofReal_toReal hpne).symm
    _ ≤ ENNReal.ofReal (fgCK k C0 c0 a0 * gB.toReal ^ fgγ k C0 c0 +
          fgCK k C0 c0 a0 * Real.exp (-(fgcK k C0 c0 * n))) := ENNReal.ofReal_le_ofReal hstep
    _ = ENNReal.ofReal (fgCK k C0 c0 a0) * gB ^ fgγ k C0 c0 +
          ENNReal.ofReal (fgCK k C0 c0 a0 * Real.exp (-(fgcK k C0 c0 * n))) := by
        rw [ENNReal.ofReal_add (mul_nonneg hCKpos.le (Real.rpow_nonneg ENNReal.toReal_nonneg _))
            (mul_nonneg hCKpos.le (Real.exp_pos _).le), ENNReal.ofReal_mul hCKpos.le,
          ← ENNReal.ofReal_rpow_of_nonneg ENNReal.toReal_nonneg hγ0, ENNReal.ofReal_toReal hgne]

end Cor2G
end SmcBvs
