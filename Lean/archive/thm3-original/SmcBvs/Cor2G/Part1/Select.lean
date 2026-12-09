import SmcBvs.Cor2G.Part1.Defs
import SmcBvs.Posterior.ClosedForm

/-!
# Corollary 2G, Part I(ii): selection under the size-capped posterior (`A4_cor2g_part1.tex` §§3.1–3.5)

Core Part I(ii) in reduced units (`α = 0`, `σ = 1`), following `A4_cor2g_part1.tex` §§3.1–3.5 with the binding
changes of `W2_RULES.md` §3:
* §3.1 constants `j_*, C_*, c_0^ϰ, C_sel, C_A, C_q, K_{s₀,j₁}` and the sequences `φ₀, η_n, ρ_n, δ̃_n (= ε₂ at
  t = log n, W2 §3.5), δ''_n, υ_n, Δ^s_n, ω^s_n, ε'_n, ε^♭_n, ι_n, λ_n, q_n`; the threshold `n_II` (`NII`), without the
  redundant `n ≥ 5`, `log n ≥ 2` (W2 §3.6; they follow from `n ≥ e⁸`), keeping the named `(G4′)`-radius condition
  `(A j_* + j_* + 2 s + 2) log n ≤ (log n)²`; `K_{s₀,j₁}` is summable with the closed bound `Ksel_le`.
* §3.2 the good event `𝒢_n = ℰ ∩ (G4′)` and Lemma 3.1 (`lem3_1_prob`: `P(𝒢_nᶜ) ≤ 12/n`; consequences `(S1)` with
  `(F_λ)` proved through `ℰ₂(q)` (`Flam`), `(S2)`, `(S3)`, `(S4)`, `(S5)`, `(S6)`, eq. (3.1)).
* §3.3 Lemma 3.2 (`lem3_2`) and Lemma 3.3 (a), (b), (c) (`lem3_3a`, `lem3_3b`, `lem3_3c`); no `cor3.4` (W2 §3.1).
* §3.4 `(U2)` (`U2`), `(U3)` (`U3`) and Lemma 3.5 (`lem3_5`, `lem3_5_tail`); `(D11)` is cited directly (no `(U1)`).
* §3.5 the assembly `cor2g_part1_select_reduced`.

## Interface (parallel-wave rule)
The prerequisites proved in other modules (Lemmas E3, SC, PR; Lemma 2.1 and the items of Lemma 2.2 at `t = log n`;
(D1)–(D7), (D10)–(D11); (0.2)) enter as the explicit hypothesis structures `P1SelAt` (one `n`) and `P1SelInputs`
(all large `n`), each field stated in the form in which it is cited in §3 (contrast-coordinate quantities are fields
of `P1SelAt`; the Gram matrix `gram D T` and `lambdaMin` are the concrete ones). Everything else in §§3.1–3.5 is proved
here.
-/

noncomputable section
open scoped BigOperators ENNReal Matrix
open MeasureTheory ProbabilityTheory Finset Filter

namespace SmcBvs
namespace Cor2G

/-! ## §3.1 Parameters, constants and sequences -/

/-- The fixed parameters of Part I(ii): `s = s_𝒞`, `A`, `L`, `c_ψ`, `κ̄`, `K`, `ϰ` (`vk`), `φ`, `C_β`, `c_w`. -/
structure SelPar where
  s : ℕ
  A : ℝ
  L : ℝ
  cψ : ℝ
  κbar : ℝ
  K : ℝ
  vk : ℝ
  φ : ℝ
  Cβ : ℝ
  cw : ℝ

/-- Standing hypotheses on the parameters of Part I(ii). -/
structure SelPar.Valid (pp : SelPar) : Prop where
  one_le_s : 1 ≤ pp.s
  one_le_A : 1 ≤ pp.A
  one_le_L : 1 ≤ pp.L
  cψ_pos : 0 < pp.cψ
  κbar_pos : 0 < pp.κbar
  one_le_K : 1 ≤ pp.K
  one_le_vk : 1 ≤ pp.vk
  vk_lt : pp.vk < 1 + 1 / (2 * pp.A)
  φ_pos : 0 < pp.φ
  φ_le : pp.φ ≤ 1
  Csel_lt : p1_CselKappa pp.s pp.A pp.vk < pp.Cβ
  cw_pos : 0 < pp.cw

namespace P1Sel

variable (pp : SelPar)

/-- `j_* := j₀^ϰ(A, ϰ, s₀)`. -/
def js (s0 : ℕ) : ℕ := j0kappa pp.A pp.vk s0
/-- `C_* := C_*(s₀, A, j_*)`. -/
def Cst (s0 : ℕ) : ℝ := p1_CstarSel s0 pp.A pp.vk
/-- `max_{1 ≤ s₀ ≤ s} c_0^ϰ(s₀, A)`. -/
def c0max : ℝ := (Finset.Icc 1 pp.s).fold max 0 fun k => p1_c0Sel k pp.A pp.vk
/-- `c := C_β² / 16`. -/
def cc : ℝ := pp.Cβ ^ 2 / 16
/-- `c' := (c + max_{s₀ ≤ s} c_0^ϰ(s₀, A)) / 2`. -/
def ccp : ℝ := (cc pp + c0max pp) / 2
/-- `C_A := 8 + 3A`. -/
def CA : ℝ := p1_CA pp.A
/-- `C_q := c_D^{-1/2} e^{4Aϰ+1}`. -/
def Cq : ℝ := p1_CqSel pp.A pp.cψ pp.vk
/-- `M_E = 2 κ̄`. -/
def ME : ℝ := p1_ME pp.κbar
/-- `c_D = g₀ / (1 + g₀)`. -/
def cD : ℝ := p1_cD pp.cψ
/-- `C_N = 34 + 21 A`. -/
def CN : ℝ := p1_CN pp.A
/-- `𝖻 = 4 L K`. -/
def bsc : ℝ := bSC pp.L pp.K
/-- `C_R`. -/
def CR : ℝ := p1_CR pp.s pp.A pp.cw
/-- `ϑ = 1/2 - A(ϰ - 1)`. -/
def th : ℝ := thetaKappa pp.A pp.vk
/-- `φ₀ := φ / 2`. -/
def φ0 : ℝ := pp.φ / 2

/-- `log n`. -/
def lg (n : ℕ) : ℝ := Real.log n
/-- `N := n - 1`. -/
def NN (n : ℕ) : ℝ := (n : ℝ) - 1
/-- `η_n := 1/((n+1) N φ₀²)`. -/
def eta (n : ℕ) : ℝ := 1 / (((n : ℝ) + 1) * NN n * φ0 pp ^ 2)
/-- `ρ_n := 8 (M_E + 1) / (N φ₀²)`. -/
def rho (n : ℕ) : ℝ := 8 * (ME pp + 1) / (NN n * φ0 pp ^ 2)
/-- The window `q = ⌊(c_w + s) log n⌋`. -/
def qw (n : ℕ) : ℕ := p1_q pp.s pp.cw n
/-- `δ_n` (CP-A gap-fixed, `W2_RULES.md` §3.4). -/
def del (n : ℕ) : ℝ := p1_delta pp.s pp.A pp.L pp.cw n
/-- `ϰ̄_n`. -/
def vkb (n : ℕ) : ℝ := p1_vkbar pp.s pp.A pp.L pp.K pp.vk pp.cw n
/-- `ε₁` at `t = log n`. -/
def eps1 (n : ℕ) : ℝ := 44 * pp.K ^ 2 * Real.sqrt (lg n / n)
/-- `δ̃_n := ε₂` at `t = log n` (`W2_RULES.md` §3.5): `44K²√(log n/n) + 1.5 C_N (q + 1) log n / n`. -/
def dtil (n : ℕ) : ℝ := eps1 pp n + 1.5 * CN pp * ((qw pp n : ℝ) + 1) * lg n / n
/-- `δ''_n := 44K²√(log n/n) + (12 b₀ + 8)(M_E + 1)/N`. -/
def dpp (n : ℕ) : ℝ := eps1 pp n + (12 * b0 + 8) * (ME pp + 1) / NN n
/-- `υ_n := {1 + (0.02n + 1)/(n² - 1)} / (1 - δ̃_n)`. -/
def ups (n : ℕ) : ℝ := (1 + (0.02 * n + 1) / ((n : ℝ) ^ 2 - 1)) / (1 - dtil pp n)
/-- `Δ^s_n := δ_n {3 √(2 C_A q log n) + 3 K √(log n)}`. -/
def Dels (n : ℕ) : ℝ :=
  del pp n * (3 * Real.sqrt (2 * CA pp * qw pp n * lg n) + 3 * pp.K * Real.sqrt (lg n))
/-- `ω^s_n := 2 (2 √(2 C_A log n) Δ^s_n + (Δ^s_n)²)`. -/
def oms (n : ℕ) : ℝ := 2 * (2 * Real.sqrt (2 * CA pp * lg n) * Dels pp n + Dels pp n ^ 2)
/-- `ε'_n := υ_n (1 + 5 δ_n) - 1`. -/
def epr (n : ℕ) : ℝ := ups pp n * (1 + 5 * del pp n) - 1
/-- `ε^♭_n := ε'_n ϰ̄_n C_A log n / 2 + υ_n ω^s_n / 2`. -/
def efl (n : ℕ) : ℝ := epr pp n * vkb pp n * CA pp * lg n / 2 + ups pp n * oms pp n / 2
/-- `ι_n := (1 + 5 δ_n)(ϰ̄_n/ϰ){1 + Δ^s_n/√(C_* log n)}² - 1`. -/
def iota (s0 n : ℕ) : ℝ :=
  (1 + 5 * del pp n) * (vkb pp n / pp.vk) * (1 + Dels pp n / Real.sqrt (Cst pp s0 * lg n)) ^ 2 - 1
/-- The power `λ_n := (1 - 1/log n) / ϰ̄_n`. -/
def lam (n : ℕ) : ℝ := (1 - 1 / lg n) / vkb pp n
/-- `q_n := 2^{-λ_n} p^{1-λ_n} [c_D (n+1)]^{-λ_n/2} e^{λ_n ε^♭_n} (log n)^{1/2}`. -/
def qn (p n : ℕ) : ℝ :=
  (2 : ℝ) ^ (-lam pp n) * (p : ℝ) ^ (1 - lam pp n) * (cD pp * ((n : ℝ) + 1)) ^ (-lam pp n / 2)
    * Real.exp (lam pp n * efl pp n) * Real.sqrt (lg n)
/-- `τ_j := C_A j log n`. -/
def tau (j n : ℕ) : ℝ := CA pp * j * lg n
/-- `x_G := j_* log p + s₀ log 2 + log(j_* + 1) + log n`. -/
def xG (s0 p n : ℕ) : ℝ :=
  (js pp s0 : ℝ) * Real.log p + s0 * Real.log 2 + Real.log ((js pp s0 : ℝ) + 1) + lg n
/-- `x_d := d (log p + 1) + t` at `t = log n` (§2.3). -/
def xd (_pp : SelPar) (d p n : ℕ) : ℝ := d * (Real.log p + 1) + lg n
/-- `a_j := w(s₀+j)/w(s₀) [c_D(n+1)]^{-j/2} e^{ρ_n + j ε^♭_n}` (Lemma 3.2). -/
def aj (wt : ℕ → ℝ) (s0 j n : ℕ) : ℝ :=
  wt (s0 + j) / wt s0 * (cD pp * ((n : ℝ) + 1)) ^ (-(j : ℝ) / 2) * Real.exp (rho pp n + j * efl pp n)

end P1Sel

/-- `K_{s₀,j₁} := ∑_{i ≥ 0} (j₁ + 2 + i)^{s₀} 2^{-i}`. -/
def Ksel (s0 j1 : ℕ) : ℝ := ∑' i : ℕ, ((j1 + 2 + i : ℝ) ^ s0 * (2 : ℝ) ^ (-(i : ℤ)))

/-! ### `K_{s₀,j₁}`: summability and a closed bound -/

lemma Ksel_term_le (s0 j1 i : ℕ) :
    (j1 + 2 + i : ℝ) ^ s0 * (2 : ℝ) ^ (-(i : ℤ)) ≤
      ((2 * ((j1 : ℝ) + 2)) ^ s0 * s0.factorial * Real.exp (1 / 2)) * (Real.exp (1 / 2) / 2) ^ i := by
  have hi : (0 : ℝ) ≤ i := Nat.cast_nonneg i
  have hj : (0 : ℝ) ≤ j1 := Nat.cast_nonneg j1
  have h1 : (j1 + 2 + i : ℝ) ≤ ((j1 : ℝ) + 2) * (1 + i) := by nlinarith
  have h2 : ((1 + (i : ℝ)) / 2) ^ s0 / s0.factorial ≤ Real.exp ((1 + i) / 2) :=
    Real.pow_div_factorial_le_exp _ (by positivity) s0
  have hf : (0 : ℝ) < s0.factorial := by exact_mod_cast Nat.factorial_pos s0
  have h3 : (1 + (i : ℝ)) ^ s0 ≤ 2 ^ s0 * s0.factorial * Real.exp ((1 + i) / 2) := by
    rw [div_le_iff₀ hf, div_pow] at h2
    have : (1 + (i : ℝ)) ^ s0 = 2 ^ s0 * ((1 + (i : ℝ)) ^ s0 / 2 ^ s0) := by field_simp
    rw [this]; nlinarith [pow_pos (two_pos : (0:ℝ) < 2) s0]
  have h4 : (2 : ℝ) ^ (-(i : ℤ)) = (1 / 2) ^ i := by
    rw [zpow_neg, zpow_natCast, one_div, inv_pow]
  have h5 : Real.exp ((1 + i) / 2) * (1 / 2) ^ i = Real.exp (1 / 2) * (Real.exp (1 / 2) / 2) ^ i := by
    rw [div_pow (Real.exp (1 / 2)), ← Real.exp_nat_mul, show (1 + (i : ℝ)) / 2 = 1 / 2 + i * (1 / 2) by ring,
      Real.exp_add, one_div_pow]
    field_simp
  calc (j1 + 2 + i : ℝ) ^ s0 * (2 : ℝ) ^ (-(i : ℤ))
      ≤ (((j1 : ℝ) + 2) * (1 + i)) ^ s0 * (1 / 2) ^ i := by
        rw [h4]; gcongr
    _ = ((j1 : ℝ) + 2) ^ s0 * (1 + (i : ℝ)) ^ s0 * (1 / 2) ^ i := by rw [mul_pow]
    _ ≤ ((j1 : ℝ) + 2) ^ s0 * (2 ^ s0 * s0.factorial * Real.exp ((1 + i) / 2)) * (1 / 2) ^ i := by
        gcongr
    _ = ((2 * ((j1 : ℝ) + 2)) ^ s0 * s0.factorial) * (Real.exp ((1 + i) / 2) * (1 / 2) ^ i) := by
        rw [mul_pow]; ring
    _ = _ := by rw [h5]; ring

lemma exp_half_lt : Real.exp (1 / 2) < 1.65 := by
  have he : Real.exp 1 < 2.7182818286 := Real.exp_one_lt_d9
  have h : Real.exp (1 / 2) ^ 2 = Real.exp 1 := by rw [← Real.exp_nat_mul]; norm_num
  nlinarith [Real.exp_pos (1 / 2)]

lemma Ksel_term_nonneg (s0 j1 i : ℕ) : 0 ≤ (j1 + 2 + i : ℝ) ^ s0 * (2 : ℝ) ^ (-(i : ℤ)) := by positivity

lemma Ksel_summable (s0 j1 : ℕ) :
    Summable fun i : ℕ => (j1 + 2 + i : ℝ) ^ s0 * (2 : ℝ) ^ (-(i : ℤ)) := by
  have hr : Real.exp (1 / 2) / 2 < 1 := by have := exp_half_lt; linarith
  refine Summable.of_nonneg_of_le (fun i => Ksel_term_nonneg s0 j1 i) (fun i => Ksel_term_le s0 j1 i) ?_
  exact (summable_geometric_of_lt_one (by positivity) hr).mul_left _

/-- Closed bound: `K_{s₀,j₁} ≤ 10 · (2(j₁+2))^{s₀} · s₀!`. -/
lemma Ksel_le (s0 j1 : ℕ) : Ksel s0 j1 ≤ 10 * (2 * ((j1 : ℝ) + 2)) ^ s0 * s0.factorial := by
  have hr0 : 0 ≤ Real.exp (1 / 2) / 2 := by positivity
  have hr : Real.exp (1 / 2) / 2 < 1 := by have := exp_half_lt; linarith
  have hsum := (summable_geometric_of_lt_one hr0 hr).mul_left
    ((2 * ((j1 : ℝ) + 2)) ^ s0 * s0.factorial * Real.exp (1 / 2))
  have hle := Summable.tsum_le_tsum (fun i => Ksel_term_le s0 j1 i) (Ksel_summable s0 j1) hsum
  rw [tsum_mul_left, tsum_geometric_of_lt_one hr0 hr] at hle
  have hC : 0 ≤ (2 * ((j1 : ℝ) + 2)) ^ s0 * s0.factorial := by positivity
  have he := exp_half_lt
  have hkey : Real.exp (1 / 2) * (1 - Real.exp (1 / 2) / 2)⁻¹ ≤ 10 := by
    rw [mul_inv_le_iff₀ (by linarith)]; nlinarith
  calc Ksel s0 j1 ≤ _ := hle
    _ = (2 * ((j1 : ℝ) + 2)) ^ s0 * s0.factorial * (Real.exp (1 / 2) * (1 - Real.exp (1 / 2) / 2)⁻¹) := by ring
    _ ≤ (2 * ((j1 : ℝ) + 2)) ^ s0 * s0.factorial * 10 := by gcongr
    _ = _ := by ring

lemma Ksel_one_le (s0 j1 : ℕ) : 1 ≤ Ksel s0 j1 := by
  have h := (Ksel_summable s0 j1).le_tsum 0 (fun i _ => Ksel_term_nonneg s0 j1 i)
  simp only [Nat.cast_zero, add_zero, neg_zero, zpow_zero, mul_one] at h
  have : (1 : ℝ) ≤ ((j1 : ℝ) + 2) ^ s0 := one_le_pow₀ (by linarith [(Nat.cast_nonneg j1 : (0:ℝ) ≤ j1)])
  unfold Ksel; linarith

lemma Ksel_pos (s0 j1 : ℕ) : 0 < Ksel s0 j1 := lt_of_lt_of_le one_pos (Ksel_one_le s0 j1)

/-- Partial tail sums: `∑_{j ∈ T, j > j₁} (j+1)^{s₀} x^j ≤ K_{s₀,j₁} x^{j₁+1}` for `0 ≤ x ≤ 1/2`. -/
lemma sum_tail_le_Ksel (s0 j1 : ℕ) (T : Finset ℕ) (hT : ∀ j ∈ T, j1 < j) {x : ℝ} (hx0 : 0 ≤ x)
    (hx : x ≤ 1 / 2) :
    ∑ j ∈ T, ((j : ℝ) + 1) ^ s0 * x ^ j ≤ Ksel s0 j1 * x ^ (j1 + 1) := by
  set f : ℕ → ℝ := fun i => (j1 + 2 + i : ℝ) ^ s0 * (2 : ℝ) ^ (-(i : ℤ))
  have hinj : Set.InjOn (fun j => j - (j1 + 1)) T := by
    intro a ha b hb hab; have := hT a ha; have := hT b hb; simp only at hab; omega
  have hterm : ∀ j ∈ T, ((j : ℝ) + 1) ^ s0 * x ^ j ≤ x ^ (j1 + 1) * f (j - (j1 + 1)) := by
    intro j hj
    have hlt := hT j hj
    have hj' : j = (j1 + 1) + (j - (j1 + 1)) := by omega
    have hcast : ((j : ℝ) + 1) = (j1 + 2 + ((j - (j1 + 1) : ℕ) : ℝ)) := by
      rw [Nat.cast_sub (by omega)]; push_cast; ring
    have hxi : x ^ (j - (j1 + 1)) ≤ (2 : ℝ) ^ (-((j - (j1 + 1) : ℕ) : ℤ)) := by
      rw [zpow_neg, zpow_natCast, ← inv_pow]
      exact pow_le_pow_left₀ hx0 (by rw [show (2 : ℝ)⁻¹ = 1 / 2 by norm_num]; exact hx) _
    simp only [f]
    rw [hcast, show x ^ j = x ^ (j1 + 1) * x ^ (j - (j1 + 1)) by rw [← pow_add, ← hj']]
    have : 0 ≤ (j1 + 2 + ((j - (j1 + 1) : ℕ) : ℝ)) ^ s0 := by positivity
    have : 0 ≤ x ^ (j1 + 1) := by positivity
    calc (j1 + 2 + ((j - (j1 + 1) : ℕ) : ℝ)) ^ s0 * (x ^ (j1 + 1) * x ^ (j - (j1 + 1)))
        = x ^ (j1 + 1) * ((j1 + 2 + ((j - (j1 + 1) : ℕ) : ℝ)) ^ s0 * x ^ (j - (j1 + 1))) := by ring
      _ ≤ _ := by gcongr
  calc ∑ j ∈ T, ((j : ℝ) + 1) ^ s0 * x ^ j ≤ ∑ j ∈ T, x ^ (j1 + 1) * f (j - (j1 + 1)) :=
        Finset.sum_le_sum hterm
    _ = x ^ (j1 + 1) * ∑ i ∈ T.image (fun j => j - (j1 + 1)), f i := by
        rw [Finset.sum_image hinj, Finset.mul_sum]
    _ ≤ x ^ (j1 + 1) * Ksel s0 j1 := by
        gcongr
        exact (Ksel_summable s0 j1).sum_le_tsum _ (fun i _ => Ksel_term_nonneg s0 j1 i)
    _ = _ := by ring

/-! ### Elementary facts on the constants

Stated in the namespace `SelPar.Valid` (so that `hv.A_pos` etc. resolve by dot notation on `hv : pp.Valid`), with
the historical names `P1Sel.Valid.*` kept as aliases below. -/

namespace SelPar.Valid

variable {pp : SelPar}
open P1Sel

lemma A_pos (hv : pp.Valid) : 0 < pp.A := by linarith [hv.one_le_A]

lemma vk_le (hv : pp.Valid) : pp.vk ≤ 3 / 2 := by
  have hA := hv.one_le_A
  have : 1 / (2 * pp.A) ≤ 1 / 2 := by
    rw [div_le_div_iff₀ (by linarith) (by norm_num)]; linarith
  linarith [hv.vk_lt]

lemma th_pos (hv : pp.Valid) : 0 < th pp := by
  have hA := hv.A_pos
  have h := hv.vk_lt
  have h2 : pp.A * (pp.vk - 1) < 1 / 2 := by
    have : pp.vk - 1 < 1 / (2 * pp.A) := by linarith
    calc pp.A * (pp.vk - 1) < pp.A * (1 / (2 * pp.A)) := by gcongr
      _ = 1 / 2 := by field_simp <;> ring
  unfold th thetaKappa; linarith

lemma th_le (hv : pp.Valid) : th pp ≤ 1 / 2 := by
  have := hv.one_le_vk; have := hv.A_pos
  unfold th thetaKappa; nlinarith

lemma cD_pos (hv : pp.Valid) : 0 < P1Sel.cD pp := by
  have := hv.cψ_pos; unfold P1Sel.cD p1_cD p1_g0; positivity

lemma cD_lt_one (hv : pp.Valid) : P1Sel.cD pp < 1 := by
  have := hv.cψ_pos; unfold P1Sel.cD p1_cD p1_g0
  rw [div_lt_one (by positivity)]; linarith

lemma ME_nonneg (hv : pp.Valid) : 0 ≤ ME pp := by
  have := hv.κbar_pos; unfold ME p1_ME; linarith

lemma CA_pos (hv : pp.Valid) : 0 < CA pp := by
  have := hv.one_le_A; unfold CA p1_CA; linarith

lemma Cq_ge_one (hv : pp.Valid) : 1 ≤ P1Sel.Cq pp := by
  have hcD := hv.cD_pos; have hcD1 := hv.cD_lt_one
  unfold P1Sel.Cq p1_CqSel
  unfold P1Sel.cD at hcD hcD1
  have h1 : 1 ≤ (p1_cD pp.cψ) ^ (-(1 : ℝ) / 2) := by
    apply Real.one_le_rpow_of_pos_of_le_one_of_nonpos hcD hcD1.le; norm_num
  have h2 : 1 ≤ Real.exp (4 * pp.A * pp.vk + 1) := by
    apply Real.one_le_exp; have := hv.A_pos; have := hv.one_le_vk; positivity
  nlinarith

lemma Cq_pos (hv : pp.Valid) : 0 < P1Sel.Cq pp := lt_of_lt_of_le one_pos hv.Cq_ge_one

lemma bsc_ge (hv : pp.Valid) : 4 ≤ bsc pp := by
  have := hv.one_le_L; have := hv.one_le_K; unfold bsc bSC; nlinarith

lemma CR_pos (hv : pp.Valid) : 0 < CR pp := by
  have := hv.cw_pos; have := hv.one_le_A
  unfold CR p1_CR; apply Real.sqrt_pos.mpr; positivity


end SelPar.Valid

namespace P1Sel

variable {pp : SelPar}

lemma Valid.A_pos (hv : pp.Valid) : 0 < pp.A := hv.A_pos
lemma Valid.vk_le (hv : pp.Valid) : pp.vk ≤ 3 / 2 := hv.vk_le
lemma Valid.th_pos (hv : pp.Valid) : 0 < th pp := hv.th_pos
lemma Valid.th_le (hv : pp.Valid) : th pp ≤ 1 / 2 := hv.th_le
lemma Valid.cD_pos (hv : pp.Valid) : 0 < cD pp := hv.cD_pos
lemma Valid.cD_lt_one (hv : pp.Valid) : cD pp < 1 := hv.cD_lt_one
lemma Valid.ME_nonneg (hv : pp.Valid) : 0 ≤ ME pp := hv.ME_nonneg
lemma Valid.CA_pos (hv : pp.Valid) : 0 < CA pp := hv.CA_pos
lemma Valid.Cq_ge_one (hv : pp.Valid) : 1 ≤ Cq pp := hv.Cq_ge_one
lemma Valid.Cq_pos (hv : pp.Valid) : 0 < Cq pp := hv.Cq_pos
lemma Valid.bsc_ge (hv : pp.Valid) : 4 ≤ bsc pp := hv.bsc_ge
lemma Valid.CR_pos (hv : pp.Valid) : 0 < CR pp := hv.CR_pos

lemma js_ge (hv : pp.Valid) (s0 : ℕ) :
    (pp.A + 1 / 2) * s0 / th pp + 1 ≤ (js pp s0 : ℝ) := by
  have hth := hv.th_pos
  unfold js j0kappa
  have he : (2 * pp.A + 1) * (s0 : ℝ) / (1 - 2 * pp.A * (pp.vk - 1)) = (pp.A + 1 / 2) * s0 / th pp := by
    have hth' : (1 / 2 - pp.A * (pp.vk - 1)) ≠ 0 := by
      have := hth; unfold th thetaKappa at this; exact this.ne'
    unfold th thetaKappa
    have : (1 - 2 * pp.A * (pp.vk - 1)) = 2 * (1 / 2 - pp.A * (pp.vk - 1)) := by ring
    rw [this, div_eq_div_iff (mul_ne_zero two_ne_zero hth') hth']; ring
  push_cast
  rw [he] at *
  linarith [Nat.le_ceil ((pp.A + 1 / 2) * s0 / th pp)]

lemma Cst_pos (hv : pp.Valid) (s0 : ℕ) : 0 < Cst pp s0 := by
  have hA := hv.A_pos
  have hj : (0 : ℝ) ≤ (j0kappa pp.A pp.vk s0 : ℝ) := Nat.cast_nonneg _
  have : 0 ≤ Real.log ((j0kappa pp.A pp.vk s0 : ℝ) + 1) := Real.log_nonneg (by linarith)
  show 0 < 2 * (s0 : ℝ) + 3 * (pp.A * (j0kappa pp.A pp.vk s0 : ℝ) + (s0 : ℝ)
    + Real.log ((j0kappa pp.A pp.vk s0 : ℝ) + 1) + 1)
  positivity

lemma c0_le_c0max (s0 : ℕ) (h1 : 1 ≤ s0) (hs : s0 ≤ pp.s) : p1_c0Sel s0 pp.A pp.vk ≤ c0max pp := by
  unfold c0max
  rw [Finset.le_fold_max]
  exact Or.inr ⟨s0, Finset.mem_Icc.mpr ⟨h1, hs⟩, le_rfl⟩

lemma c0Sel_pos (hv : pp.Valid) (s0 : ℕ) : 0 < p1_c0Sel s0 pp.A pp.vk := by
  have := hv.A_pos
  unfold p1_c0Sel
  exact lt_of_lt_of_le (by positivity) (le_max_right _ _)

lemma c0max_pos (hv : pp.Valid) : 0 < c0max pp :=
  lt_of_lt_of_le (c0Sel_pos hv 1) (c0_le_c0max 1 le_rfl hv.one_le_s)

/-- `C_sel(s, A, ϰ) > 0` for `s ≥ 1` (it depends only on `(s, A, ϰ)`). -/
lemma CselKappa_pos (s : ℕ) (hs : 1 ≤ s) (A varkappa : ℝ) (hA : 0 ≤ A) :
    0 < p1_CselKappa s A varkappa := by
  unfold p1_CselKappa
  have h : p1_c0Sel 1 A varkappa ≤ (Finset.Icc 1 s).fold max 0 fun k => p1_c0Sel k A varkappa := by
    rw [Finset.le_fold_max]; exact Or.inr ⟨1, Finset.mem_Icc.mpr ⟨le_rfl, hs⟩, le_rfl⟩
  have h0 : 0 < p1_c0Sel 1 A varkappa := by
    unfold p1_c0Sel; exact lt_of_lt_of_le (by positivity) (le_max_right _ _)
  have := Real.sqrt_pos.mpr (lt_of_lt_of_le h0 h)
  linarith

lemma c0max_lt_cc (hv : pp.Valid) : c0max pp < cc pp := by
  have h := hv.Csel_lt
  unfold p1_CselKappa at h
  have h0 := c0max_pos hv
  have hs : 0 ≤ Real.sqrt (c0max pp) := Real.sqrt_nonneg _
  have hsq := Real.sq_sqrt h0.le
  unfold cc
  have h4 : 4 * Real.sqrt (c0max pp) < pp.Cβ := h
  nlinarith

lemma ccp_lt_cc (hv : pp.Valid) : ccp pp < cc pp := by
  have := c0max_lt_cc hv; unfold ccp; linarith

lemma c0max_lt_ccp (hv : pp.Valid) : c0max pp < ccp pp := by
  have := c0max_lt_cc hv; unfold ccp; linarith

lemma c0_lt_ccp (hv : pp.Valid) (s0 : ℕ) (h1 : 1 ≤ s0) (hs : s0 ≤ pp.s) :
    p1_c0Sel s0 pp.A pp.vk < ccp pp :=
  lt_of_le_of_lt (c0_le_c0max s0 h1 hs) (c0max_lt_ccp hv)

lemma four_vk_Cst_lt (hv : pp.Valid) (s0 : ℕ) (h1 : 1 ≤ s0) (hs : s0 ≤ pp.s) :
    4 * pp.vk * Cst pp s0 < ccp pp :=
  lt_of_le_of_lt (le_max_left _ _) (c0_lt_ccp hv s0 h1 hs)

lemma signal_const_lt (hv : pp.Valid) (s0 : ℕ) (h1 : 1 ≤ s0) (hs : s0 ≤ pp.s) :
    32 * ((s0 : ℝ) * (pp.A + 1) + 2) < ccp pp :=
  lt_of_le_of_lt (le_max_right _ _) (c0_lt_ccp hv s0 h1 hs)

/-! ### Asymptotic tools -/

lemma tendsto_lg : Tendsto (fun n : ℕ => lg n) atTop atTop :=
  Real.tendsto_log_atTop.comp tendsto_natCast_atTop_atTop

lemma ev_lg_ge (c : ℝ) : ∀ᶠ n : ℕ in atTop, c ≤ lg n :=
  tendsto_lg.eventually_ge_atTop c

lemma ev_nat_ge (c : ℝ) : ∀ᶠ n : ℕ in atTop, c ≤ (n : ℝ) :=
  tendsto_natCast_atTop_atTop.eventually_ge_atTop c

/-- `(log n)^a ≤ c n^b` eventually (`b > 0`, `c > 0`). -/
lemma ev_lg_rpow_le (a b c : ℝ) (hb : 0 < b) (hc : 0 < c) :
    ∀ᶠ n : ℕ in atTop, lg n ^ a ≤ c * (n : ℝ) ^ b := by
  have h := (isLittleO_log_rpow_rpow_atTop a hb).bound hc
  have h2 : ∀ᶠ x : ℝ in atTop, Real.log x ^ a ≤ c * x ^ b := by
    filter_upwards [h, eventually_ge_atTop (1 : ℝ)] with x hx hx1
    have hl : 0 ≤ Real.log x := Real.log_nonneg hx1
    rwa [Real.norm_of_nonneg (Real.rpow_nonneg hl a),
      Real.norm_of_nonneg (Real.rpow_nonneg (by linarith) b)] at hx
  exact tendsto_natCast_atTop_atTop.eventually h2

lemma ev_lg_pow_le_sqrt (k : ℕ) (c : ℝ) (hc : 0 < c) :
    ∀ᶠ n : ℕ in atTop, lg n ^ k ≤ c * Real.sqrt n := by
  filter_upwards [ev_lg_rpow_le (k : ℝ) (1 / 2) c (by norm_num) hc] with n h
  rwa [Real.rpow_natCast, ← Real.sqrt_eq_rpow] at h

/-- `C (log n)^k / √n ≤ ε` eventually. -/
lemma ev_env_le (k : ℕ) (C ε : ℝ) (hε : 0 < ε) :
    ∀ᶠ n : ℕ in atTop, C * (lg n ^ k / Real.sqrt n) ≤ ε := by
  rcases le_or_gt C 0 with hC | hC
  · filter_upwards [ev_lg_ge 0] with n h0
    have : 0 ≤ lg n ^ k / Real.sqrt n := by positivity
    nlinarith
  · filter_upwards [ev_lg_pow_le_sqrt k (ε / C) (by positivity), ev_nat_ge 1] with n h h1
    have hs : 0 < Real.sqrt n := Real.sqrt_pos.mpr (by linarith)
    calc C * (lg n ^ k / Real.sqrt n) ≤ C * (ε / C * Real.sqrt n / Real.sqrt n) := by
          gcongr
      _ = ε := by field_simp <;> ring

lemma sqrt_le_self_of_one_le {x : ℝ} (hx : 1 ≤ x) : Real.sqrt x ≤ x := by
  have h0 : 0 ≤ Real.sqrt x := Real.sqrt_nonneg x
  have h1 : 1 ≤ Real.sqrt x := by rw [Real.le_sqrt (by norm_num) (by linarith)]; simpa using hx
  have := Real.sq_sqrt (show 0 ≤ x by linarith)
  nlinarith

lemma sqrt_le_nat {n : ℕ} (hn : 1 ≤ (n : ℝ)) : Real.sqrt n ≤ n := sqrt_le_self_of_one_le hn

lemma pow_le_pow_of_one_le' {x : ℝ} (hx : 1 ≤ x) {a b : ℕ} (hab : a ≤ b) : x ^ a ≤ x ^ b :=
  pow_le_pow_right₀ hx hab

/-! ### Envelope bounds for the sequences (each `≤ C (log n)^k / √n`) -/

lemma qw_le (hv : pp.Valid) {n : ℕ} (hl : 0 ≤ lg n) : (qw pp n : ℝ) ≤ (pp.cw + pp.s) * lg n := by
  unfold qw p1_q
  have : 0 ≤ (pp.cw + (pp.s : ℝ)) * Real.log n := by have := hv.cw_pos; unfold lg at hl; positivity
  exact Nat.floor_le this

lemma qw_gt (n : ℕ) : (pp.cw + pp.s) * lg n - 1 < (qw pp n : ℝ) := by
  unfold qw p1_q lg
  have := Nat.lt_floor_add_one ((pp.cw + (pp.s : ℝ)) * Real.log n)
  linarith

lemma le_qw (hv : pp.Valid) {n : ℕ} (k : ℕ) (hk : (k : ℝ) ≤ (pp.cw + pp.s) * lg n) : k ≤ qw pp n := by
  unfold qw p1_q; exact Nat.le_floor (by unfold lg at hk; exact hk)

/-- `δ_n ≤ C_δ log n / √n`. -/
def Cdel (pp : SelPar) : ℝ := 51 * pp.L ^ 2 * Real.sqrt ((pp.cw + pp.s) * (8 + pp.A) + 4)

lemma del_le_env (hv : pp.Valid) {n : ℕ} (hl : 1 ≤ lg n) (hn : 1 ≤ (n : ℝ)) :
    del pp n ≤ Cdel pp * (lg n / Real.sqrt n) := by
  have hA := hv.A_pos
  have hcw := hv.cw_pos
  have hq := qw_le hv (by linarith : 0 ≤ lg n)
  have hq0 : (0 : ℝ) ≤ qw pp n := Nat.cast_nonneg _
  have hlog9 : Real.log (9 * (n : ℝ) ^ pp.A) = Real.log 9 + pp.A * lg n := by
    rw [Real.log_mul (by norm_num) (by positivity), Real.log_rpow (by linarith)]; rfl
  have h9 : Real.log 9 ≤ 8 := by
    have := Real.log_le_sub_one_of_pos (show (0:ℝ) < 9 by norm_num); linarith
  have h9' : 0 ≤ Real.log 9 := Real.log_nonneg (by norm_num)
  set c := (pp.cw + pp.s) * (8 + pp.A) + 4 with hc
  have hs0 : (0 : ℝ) ≤ pp.s := Nat.cast_nonneg _
  have hX : (qw pp n : ℝ) * Real.log (9 * (n : ℝ) ^ pp.A) + (Real.log n) ^ 2 + 3 ≤ c * lg n ^ 2 := by
    rw [hlog9]
    have h1 : (qw pp n : ℝ) * (Real.log 9 + pp.A * lg n) ≤ (pp.cw + pp.s) * lg n * (8 + pp.A * lg n) := by
      have : 0 ≤ Real.log 9 + pp.A * lg n := by positivity
      calc (qw pp n : ℝ) * (Real.log 9 + pp.A * lg n) ≤ (pp.cw + pp.s) * lg n * (Real.log 9 + pp.A * lg n) := by
            gcongr
        _ ≤ (pp.cw + pp.s) * lg n * (8 + pp.A * lg n) := by gcongr
    have hl2 : lg n ≤ lg n ^ 2 := by nlinarith
    change _ + lg n ^ 2 + 3 ≤ _
    have hcs : 0 ≤ (pp.cw + pp.s) := by positivity
    have hl2' : 1 ≤ lg n ^ 2 := by nlinarith
    have hcl := mul_le_mul_of_nonneg_left hl2 hcs
    rw [hc]
    nlinarith
  unfold del p1_delta Cdel
  have hsn : 0 < Real.sqrt n := Real.sqrt_pos.mpr (by linarith)
  have hL : 0 ≤ 51 * pp.L ^ 2 := by positivity
  rw [← hc]
  have hkey : Real.sqrt (((qw pp n : ℝ) * Real.log (9 * (n : ℝ) ^ pp.A) + (Real.log n) ^ 2 + 3) / n)
      ≤ Real.sqrt c * (lg n / Real.sqrt n) := by
    have hcpos : 0 ≤ c := by rw [hc]; positivity
    calc Real.sqrt (((qw pp n : ℝ) * Real.log (9 * (n : ℝ) ^ pp.A) + (Real.log n) ^ 2 + 3) / n)
        ≤ Real.sqrt (c * lg n ^ 2 / n) := by
          apply Real.sqrt_le_sqrt; gcongr
      _ = Real.sqrt c * (lg n / Real.sqrt n) := by
          rw [Real.sqrt_div' _ (by linarith : (0:ℝ) ≤ n), Real.sqrt_mul hcpos, Real.sqrt_sq (by linarith)]
          ring
  calc 51 * pp.L ^ 2 * Real.sqrt (((qw pp n : ℝ) * Real.log (9 * (n : ℝ) ^ pp.A) + (Real.log n) ^ 2 + 3) / n)
      ≤ 51 * pp.L ^ 2 * (Real.sqrt c * (lg n / Real.sqrt n)) := mul_le_mul_of_nonneg_left hkey hL
    _ = _ := by ring

lemma del_nonneg (n : ℕ) : 0 ≤ del pp n := by unfold del p1_delta; positivity

/-- `δ̃_n ≤ C_t (log n)² / √n`. -/
def Cdt (pp : SelPar) : ℝ := 44 * pp.K ^ 2 + 1.5 * CN pp * (pp.cw + pp.s + 1)

lemma eps1_le_env {n : ℕ} (hl : 1 ≤ lg n) (hn : 1 ≤ (n : ℝ)) :
    eps1 pp n ≤ 44 * pp.K ^ 2 * (lg n ^ 2 / Real.sqrt n) := by
  unfold eps1
  have hsn : 0 < Real.sqrt n := Real.sqrt_pos.mpr (by linarith)
  rw [Real.sqrt_div' _ (by linarith : (0:ℝ) ≤ n)]
  have : Real.sqrt (lg n) ≤ lg n ^ 2 := by
    have := sqrt_le_self_of_one_le hl; nlinarith
  gcongr

lemma eps1_nonneg (n : ℕ) : 0 ≤ eps1 pp n := by unfold eps1; positivity

lemma dtil_le_env (hv : pp.Valid) {n : ℕ} (hl : 1 ≤ lg n) (hn : 1 ≤ (n : ℝ)) :
    dtil pp n ≤ Cdt pp * (lg n ^ 2 / Real.sqrt n) := by
  have hq := qw_le hv (by linarith : 0 ≤ lg n)
  have hCN : 0 ≤ CN pp := by have := hv.one_le_A; unfold CN p1_CN; linarith
  have hsn : 0 < Real.sqrt n := Real.sqrt_pos.mpr (by linarith)
  have hsn' : Real.sqrt n ≤ n := sqrt_le_nat hn
  have h1 := eps1_le_env (pp := pp) hl hn
  have hcw := hv.cw_pos
  have h2 : 1.5 * CN pp * ((qw pp n : ℝ) + 1) * lg n / n ≤
      1.5 * CN pp * (pp.cw + pp.s + 1) * (lg n ^ 2 / Real.sqrt n) := by
    have hq1 : ((qw pp n : ℝ) + 1) * lg n ≤ (pp.cw + pp.s + 1) * lg n ^ 2 := by
      nlinarith [mul_le_mul_of_nonneg_right hq (by linarith : (0:ℝ) ≤ lg n)]
    calc 1.5 * CN pp * ((qw pp n : ℝ) + 1) * lg n / n = 1.5 * CN pp * (((qw pp n : ℝ) + 1) * lg n) / n := by ring
      _ ≤ 1.5 * CN pp * ((pp.cw + pp.s + 1) * lg n ^ 2) / n := by gcongr
      _ ≤ 1.5 * CN pp * ((pp.cw + pp.s + 1) * lg n ^ 2) / Real.sqrt n := by
          apply div_le_div_of_nonneg_left (by positivity) hsn hsn'
      _ = _ := by ring
  unfold dtil Cdt; nlinarith

lemma dtil_nonneg (hv : pp.Valid) (n : ℕ) : 0 ≤ dtil pp n := by
  have hCN : 0 ≤ CN pp := by have := hv.one_le_A; unfold CN p1_CN; linarith
  have := eps1_nonneg (pp := pp) n
  unfold dtil
  rcases Nat.eq_zero_or_pos n with h | h
  · subst h; simp [lg]; linarith
  · have : 0 ≤ lg n := Real.log_natCast_nonneg n
    positivity

/-- `Δ^s_n ≤ C_Δ (log n)² / √n`. -/
def CDs (pp : SelPar) : ℝ := Cdel pp * (3 * Real.sqrt (2 * CA pp * (pp.cw + pp.s)) + 3 * pp.K)

lemma Dels_nonneg (hv : pp.Valid) (n : ℕ) : 0 ≤ Dels pp n := by
  have := del_nonneg (pp := pp) n; have := hv.one_le_K
  unfold Dels; positivity

lemma Dels_le_env (hv : pp.Valid) {n : ℕ} (hl : 1 ≤ lg n) (hn : 1 ≤ (n : ℝ)) :
    Dels pp n ≤ CDs pp * (lg n ^ 2 / Real.sqrt n) := by
  have hq := qw_le hv (by linarith : 0 ≤ lg n)
  have hCA := hv.CA_pos
  have hcw := hv.cw_pos
  have hK := hv.one_le_K
  have hd := del_le_env hv hl hn
  have hd0 := del_nonneg (pp := pp) n
  have hsl : Real.sqrt (lg n) ≤ lg n := sqrt_le_self_of_one_le hl
  have h1 : Real.sqrt (2 * CA pp * qw pp n * lg n) ≤ Real.sqrt (2 * CA pp * (pp.cw + pp.s)) * lg n := by
    have hl0 : 0 ≤ lg n := by linarith
    calc Real.sqrt (2 * CA pp * qw pp n * lg n) ≤ Real.sqrt (2 * CA pp * (pp.cw + pp.s) * lg n ^ 2) := by
          apply Real.sqrt_le_sqrt
          have h' : (qw pp n : ℝ) * lg n ≤ (pp.cw + pp.s) * lg n * lg n := mul_le_mul_of_nonneg_right hq hl0
          have h'' := mul_le_mul_of_nonneg_left h' (by positivity : (0:ℝ) ≤ 2 * CA pp)
          nlinarith
      _ = Real.sqrt (2 * CA pp * (pp.cw + pp.s)) * lg n := by
          rw [Real.sqrt_mul (by positivity), Real.sqrt_sq hl0]
  have hB : 3 * Real.sqrt (2 * CA pp * qw pp n * lg n) + 3 * pp.K * Real.sqrt (lg n) ≤
      (3 * Real.sqrt (2 * CA pp * (pp.cw + pp.s)) + 3 * pp.K) * lg n := by
    nlinarith [mul_le_mul_of_nonneg_left hsl (by linarith : (0:ℝ) ≤ pp.K)]
  have hsn : 0 < Real.sqrt n := Real.sqrt_pos.mpr (by linarith)
  have hB0 : 0 ≤ 3 * Real.sqrt (2 * CA pp * qw pp n * lg n) + 3 * pp.K * Real.sqrt (lg n) := by positivity
  unfold Dels CDs
  calc del pp n * (3 * Real.sqrt (2 * CA pp * qw pp n * lg n) + 3 * pp.K * Real.sqrt (lg n))
      ≤ Cdel pp * (lg n / Real.sqrt n) * ((3 * Real.sqrt (2 * CA pp * (pp.cw + pp.s)) + 3 * pp.K) * lg n) := by
        apply mul_le_mul hd hB hB0; exact le_trans hd0 hd
    _ = _ := by ring

/-- `ω^s_n ≤ C_ω (log n)⁴ / √n`. -/
def Coms (pp : SelPar) : ℝ := 2 * (2 * Real.sqrt (2 * CA pp) * CDs pp + CDs pp ^ 2)

lemma oms_nonneg (hv : pp.Valid) (n : ℕ) : 0 ≤ oms pp n := by
  have := Dels_nonneg hv n; unfold oms; positivity

lemma oms_le_env (hv : pp.Valid) {n : ℕ} (hl : 1 ≤ lg n) (hn : 1 ≤ (n : ℝ)) :
    oms pp n ≤ Coms pp * (lg n ^ 4 / Real.sqrt n) := by
  have hD := Dels_le_env hv hl hn
  have hD0 := Dels_nonneg hv n
  have hCA := hv.CA_pos
  have hsn : 0 < Real.sqrt n := Real.sqrt_pos.mpr (by linarith)
  have hsn' : Real.sqrt n ≤ n := sqrt_le_nat hn
  have hsl : Real.sqrt (lg n) ≤ lg n := sqrt_le_self_of_one_le hl
  have hCD : 0 ≤ CDs pp := by unfold CDs Cdel; have := hv.one_le_K; positivity
  have e1 : Real.sqrt (2 * CA pp * lg n) ≤ Real.sqrt (2 * CA pp) * lg n := by
    rw [Real.sqrt_mul (by positivity)]; gcongr
  set E := lg n ^ 2 / Real.sqrt n with hE
  have hE0 : 0 ≤ E := by rw [hE]; positivity
  have hEsq : E ^ 2 ≤ lg n ^ 4 / Real.sqrt n := by
    rw [hE, div_pow, Real.sq_sqrt (by linarith)]
    rw [← pow_mul]
    apply div_le_div_of_nonneg_left (by positivity) hsn hsn'
  have hlE : lg n * E ≤ lg n ^ 4 / Real.sqrt n := by
    rw [hE, ← mul_div_assoc]
    apply div_le_div_of_nonneg_right _ hsn.le
    have : lg n ^ 3 ≤ lg n ^ 4 := pow_le_pow_right₀ hl (by norm_num)
    nlinarith
  unfold oms Coms
  have hA1 : 2 * Real.sqrt (2 * CA pp * lg n) * Dels pp n ≤ 2 * Real.sqrt (2 * CA pp) * CDs pp * (lg n * E) := by
    have : Real.sqrt (2 * CA pp * lg n) * Dels pp n ≤ (Real.sqrt (2 * CA pp) * lg n) * (CDs pp * E) :=
      mul_le_mul e1 hD hD0 (by positivity)
    nlinarith
  have hA2 : Dels pp n ^ 2 ≤ CDs pp ^ 2 * E ^ 2 := by
    rw [← mul_pow]; exact pow_le_pow_left₀ hD0 hD 2
  have hsq : 0 ≤ Real.sqrt (2 * CA pp) := Real.sqrt_nonneg _
  have : 2 * Real.sqrt (2 * CA pp) * CDs pp * (lg n * E) ≤ 2 * Real.sqrt (2 * CA pp) * CDs pp * (lg n ^ 4 / Real.sqrt n) := by
    gcongr
  have : CDs pp ^ 2 * E ^ 2 ≤ CDs pp ^ 2 * (lg n ^ 4 / Real.sqrt n) := by gcongr
  nlinarith

lemma vkb_sub (n : ℕ) : vkb pp n - pp.vk = 24 * bsc pp ^ 3 * CR pp * (lg n / Real.sqrt n) := by
  unfold vkb p1_vkbar bsc CR lg; ring

lemma vk_le_vkb (hv : pp.Valid) (n : ℕ) : pp.vk ≤ vkb pp n := by
  have h := vkb_sub (pp := pp) n
  have hb := hv.bsc_ge; have hc := hv.CR_pos
  have : 0 ≤ lg n / Real.sqrt n := by
    unfold lg; have := Real.log_natCast_nonneg n; positivity
  have : 0 ≤ 24 * bsc pp ^ 3 * CR pp * (lg n / Real.sqrt n) := by positivity
  linarith

lemma one_le_vkb (hv : pp.Valid) (n : ℕ) : 1 ≤ vkb pp n := le_trans hv.one_le_vk (vk_le_vkb hv n)

/-- Bounds on `υ_n` and `ε'_n` (for `n ≥ 2`, `0 ≤ δ̃_n ≤ 1/2`, `δ_n ≤ 1/8`). -/
lemma ups_bounds (hv : pp.Valid) {n : ℕ} (hn : 2 ≤ (n : ℝ)) (hd : dtil pp n ≤ 1 / 2) :
    1 ≤ ups pp n ∧ ups pp n ≤ 1 + 1 / n + 4 * dtil pp n := by
  have hd0 := dtil_nonneg hv n
  have hn2 : 0 < (n : ℝ) ^ 2 - 1 := by nlinarith
  have hu0 : 0 ≤ (0.02 * n + 1) / ((n : ℝ) ^ 2 - 1) := by positivity
  have hu1 : (0.02 * n + 1) / ((n : ℝ) ^ 2 - 1) ≤ 1 / n := by
    rw [div_le_div_iff₀ hn2 (by linarith)]; nlinarith
  have h1d : 0 < 1 - dtil pp n := by linarith
  unfold ups
  constructor
  · rw [le_div_iff₀ h1d]; linarith
  · rw [div_le_iff₀ h1d]
    have : 1 / (n : ℝ) ≤ 1 / 2 := by gcongr
    have : 0 ≤ 1 / (n : ℝ) := by positivity
    nlinarith

lemma epr_bounds (hv : pp.Valid) {n : ℕ} (hn : 2 ≤ (n : ℝ)) (hd : dtil pp n ≤ 1 / 2)
    (hδ : del pp n ≤ 1 / 8) :
    0 ≤ epr pp n ∧ epr pp n ≤ 1 / n + 4 * dtil pp n + 20 * del pp n := by
  obtain ⟨h1, h2⟩ := ups_bounds hv hn hd
  have hδ0 := del_nonneg (pp := pp) n
  have hd0 := dtil_nonneg hv n
  have : 1 / (n : ℝ) ≤ 1 / 2 := by gcongr
  have : 0 ≤ 1 / (n : ℝ) := by positivity
  unfold epr
  constructor
  · nlinarith
  · nlinarith

/-- `ε^♭_n ≤ C_♭ (log n)⁴ / √n`. -/
def Cfl (pp : SelPar) : ℝ := CA pp * (1 + 4 * Cdt pp + 20 * Cdel pp) + 2 * Coms pp

lemma efl_le_env (hv : pp.Valid) {n : ℕ} (hl : 1 ≤ lg n) (hn : 2 ≤ (n : ℝ)) (hd : dtil pp n ≤ 1 / 2)
    (hδ : del pp n ≤ 1 / 8) (hvk : vkb pp n ≤ 2) :
    efl pp n ≤ Cfl pp * (lg n ^ 4 / Real.sqrt n) := by
  have hn1 : (1 : ℝ) ≤ n := by linarith
  obtain ⟨hu1, hu2⟩ := ups_bounds hv hn hd
  obtain ⟨he0, he1⟩ := epr_bounds hv hn hd hδ
  have hδ0 := del_nonneg (pp := pp) n
  have hd0 := dtil_nonneg hv n
  have hCA := hv.CA_pos
  have hsn : 0 < Real.sqrt n := Real.sqrt_pos.mpr (by linarith)
  have hsn' : Real.sqrt n ≤ n := sqrt_le_nat hn1
  set E := lg n ^ 4 / Real.sqrt n with hE
  have hl0 : 0 ≤ lg n := by linarith
  have hp2 : lg n ^ 2 ≤ lg n ^ 4 := pow_le_pow_right₀ hl (by norm_num)
  have hp3 : lg n ^ 3 ≤ lg n ^ 4 := pow_le_pow_right₀ hl (by norm_num)
  have hp1 : lg n ≤ lg n ^ 4 := by
    have := pow_le_pow_right₀ hl (show 1 ≤ 4 by norm_num); rwa [pow_one] at this
  -- `ε'_n log n ≤ (1 + 4 C_t + 20 C_δ) E`
  have hA : lg n / n ≤ E := by
    rw [hE]; calc lg n / n ≤ lg n ^ 4 / n := by gcongr
      _ ≤ lg n ^ 4 / Real.sqrt n := div_le_div_of_nonneg_left (by positivity) hsn hsn'
  have hB : dtil pp n * lg n ≤ Cdt pp * E := by
    have h := dtil_le_env hv hl hn1
    have hCdt : 0 ≤ Cdt pp := by
      have := hv.one_le_A; have := hv.cw_pos; unfold Cdt CN p1_CN; positivity
    calc dtil pp n * lg n ≤ Cdt pp * (lg n ^ 2 / Real.sqrt n) * lg n := by gcongr
      _ = Cdt pp * (lg n ^ 3 / Real.sqrt n) := by ring
      _ ≤ Cdt pp * E := by rw [hE]; gcongr
  have hC : del pp n * lg n ≤ Cdel pp * E := by
    have h := del_le_env hv hl hn1
    have hCd : 0 ≤ Cdel pp := by unfold Cdel; positivity
    calc del pp n * lg n ≤ Cdel pp * (lg n / Real.sqrt n) * lg n := by gcongr
      _ = Cdel pp * (lg n ^ 2 / Real.sqrt n) := by ring
      _ ≤ Cdel pp * E := by rw [hE]; gcongr
  have heps : epr pp n * lg n ≤ (1 + 4 * Cdt pp + 20 * Cdel pp) * E := by
    have : epr pp n * lg n ≤ (1 / n + 4 * dtil pp n + 20 * del pp n) * lg n := by gcongr
    have : (1 / (n : ℝ)) * lg n = lg n / n := by ring
    nlinarith
  have hom := oms_le_env hv hl hn1
  rw [← hE] at hom
  have hom0 := oms_nonneg hv n
  have hups4 : ups pp n ≤ 4 := by
    have : 1 / (n : ℝ) ≤ 1 / 2 := by gcongr
    linarith
  unfold efl Cfl
  have t1 : epr pp n * vkb pp n * CA pp * lg n / 2 ≤ CA pp * (epr pp n * lg n) := by
    have : epr pp n * vkb pp n * CA pp * lg n / 2 = (CA pp * (epr pp n * lg n)) * (vkb pp n / 2) := by ring
    rw [this]
    have : 0 ≤ CA pp * (epr pp n * lg n) := by positivity
    calc (CA pp * (epr pp n * lg n)) * (vkb pp n / 2) ≤ (CA pp * (epr pp n * lg n)) * 1 := by
          gcongr; linarith
      _ = _ := by ring
  have t2 : ups pp n * oms pp n / 2 ≤ 2 * oms pp n := by nlinarith
  have t3 : CA pp * (epr pp n * lg n) ≤ CA pp * ((1 + 4 * Cdt pp + 20 * Cdel pp) * E) := by gcongr
  nlinarith

/-! ### The threshold `n_II` (§3.1; `W2_RULES.md` §3.6) -/

/-- The conditions defining `n_II` (§3.1), for every `1 ≤ s₀ ≤ s`. `n ≥ e⁸` replaces the dropped redundant
`n ≥ 5`, `log n ≥ 2` (W2 §3.6); `(A j_* + j_* + 2s + 2) log n ≤ (log n)²` is kept and named (`radius_G4`, the radius
of `(G4′)`); `ϰ̄_n ≤ ϰ + 1/4` gives `ϰ̄_n ≤ 2` (`n_I` (c)) and, with `log n ≥ 8`, `λ_n ≥ 1/2`. -/
structure NII (pp : SelPar) (n : ℕ) : Prop where
  e8 : Real.exp 8 ≤ (n : ℝ)
  cw_log : (pp.s : ℝ) ≤ pp.cw * lg n
  del_le : del pp n ≤ 1 / 8
  CR_le : CR pp * lg n ≤ Real.sqrt n / (6 * bsc pp ^ 3)
  vkb_le : vkb pp n ≤ pp.vk + 1 / 4
  sj_le : ∀ s0 ∈ Finset.Icc 1 pp.s, pp.s + js pp s0 ≤ qw pp n
  radius_G4 : ∀ s0 ∈ Finset.Icc 1 pp.s,
    (pp.A * js pp s0 + js pp s0 + 2 * pp.s + 2) * lg n ≤ lg n ^ 2
  dtil_le : dtil pp n ≤ 1 / 2
  dpp_le : dpp pp n ≤ 1
  Nφ_ge : 1 ≤ NN n * φ0 pp ^ 2
  rho_le : rho pp n ≤ 1
  n5 : ccp pp / 32 * lg n ≤ n / 5
  vkb_log : (vkb pp n / pp.vk - 1) * lg n ≤ 1
  efl_le : efl pp n ≤ 0.1
  iota_le : ∀ s0 ∈ Finset.Icc 1 pp.s, (1 + iota pp s0 n) * (4 * pp.vk * Cst pp s0) ≤ ccp pp
  c_ge : ccp pp ≤ (1 - 1 / (n : ℝ)) * cc pp
  Cq1 : Cq pp * (n : ℝ) ^ (-th pp) * lg n ^ (pp.vk / 2) ≤ 1 / 4
  Cq2 : ∀ s0 ∈ Finset.Icc 1 pp.s,
    (2 : ℝ) ^ (1.5 * (pp.s : ℝ)) * Cq pp ^ (js pp s0 + 1) * (n : ℝ) ^ (-th pp)
      * lg n ^ (pp.vk * js pp s0 / 2) ≤ 1

lemma ev_rpow_small (a θ C ε : ℝ) (hθ : 0 < θ) (hC : 0 < C) (hε : 0 < ε) :
    ∀ᶠ n : ℕ in atTop, C * (n : ℝ) ^ (-θ) * lg n ^ a ≤ ε := by
  filter_upwards [ev_lg_rpow_le a θ (ε / C) hθ (by positivity), ev_nat_ge 1] with n h h1
  have hp : 0 < (n : ℝ) ^ θ := Real.rpow_pos_of_pos (by linarith) θ
  rw [Real.rpow_neg (by linarith)]
  calc C * ((n : ℝ) ^ θ)⁻¹ * lg n ^ a ≤ C * ((n : ℝ) ^ θ)⁻¹ * (ε / C * (n : ℝ) ^ θ) := by gcongr
    _ = ε := by field_simp

set_option maxHeartbeats 1000000 in
lemma ev_NII (hv : pp.Valid) : ∀ᶠ n : ℕ in atTop, NII pp n := by
  have hA := hv.A_pos
  have hcw := hv.cw_pos
  have hvk := hv.one_le_vk
  have hvk32 := hv.vk_le
  have hb := hv.bsc_ge
  have hCR := hv.CR_pos
  have hth := hv.th_pos
  have hCq := hv.Cq_pos
  have hφ0 : 0 < φ0 pp := by unfold φ0; linarith [hv.φ_pos]
  have hME := hv.ME_nonneg
  have hccp : 0 < ccp pp := lt_trans (c0max_pos hv) (c0max_lt_ccp hv)
  have hcc : ccp pp < cc pp := ccp_lt_cc hv
  have hs0 : (0 : ℝ) ≤ pp.s := Nat.cast_nonneg _
  -- basic eventualities
  have eL1 := ev_lg_ge 8
  have eN := ev_nat_ge (Real.exp 8)
  have eN2 := ev_nat_ge 2
  have eDel := ev_env_le 1 (Cdel pp) (1 / 8) (by norm_num)
  have eDt := ev_env_le 2 (Cdt pp) (1 / 2) (by norm_num)
  have eVk := ev_env_le 1 (24 * bsc pp ^ 3 * CR pp) (1 / 4) (by norm_num)
  have eVkl := ev_env_le 2 (24 * bsc pp ^ 3 * CR pp) 1 (by norm_num)
  have eE1 := ev_env_le 2 (44 * pp.K ^ 2) (1 / 2) (by norm_num)
  have eFl := ev_env_le 4 (Cfl pp) 0.1 (by norm_num)
  have eCR := ev_lg_pow_le_sqrt 1 (1 / (6 * bsc pp ^ 3 * CR pp)) (by positivity)
  have eLcw := ev_lg_ge (pp.s / pp.cw)
  have eN5 := ev_lg_rpow_le 1 1 (32 / (5 * ccp pp)) one_pos (by positivity)
  have eNd := ev_nat_ge (1 + 2 * ((12 * b0 + 8) * (ME pp + 1)))
  have eNφ := ev_nat_ge (1 + 1 / φ0 pp ^ 2 + 8 * (ME pp + 1) / φ0 pp ^ 2)
  have eNc := ev_nat_ge (cc pp / (cc pp - ccp pp))
  have eCq1 := ev_rpow_small (pp.vk / 2) (th pp) (Cq pp) (1 / 4) hth hCq (by norm_num)
  have eSj : ∀ᶠ n : ℕ in atTop, ∀ s0 ∈ Finset.Icc 1 pp.s, pp.s + js pp s0 ≤ qw pp n := by
    rw [Filter.eventually_all_finset]
    intro s0 _
    filter_upwards [ev_lg_ge ((pp.s + js pp s0 : ℝ) / (pp.cw + pp.s))] with n h
    apply le_qw hv
    rw [div_le_iff₀ (by positivity)] at h
    push_cast; linarith
  have eRad : ∀ᶠ n : ℕ in atTop, ∀ s0 ∈ Finset.Icc 1 pp.s,
      (pp.A * js pp s0 + js pp s0 + 2 * pp.s + 2) * lg n ≤ lg n ^ 2 := by
    rw [Filter.eventually_all_finset]
    intro s0 _
    filter_upwards [ev_lg_ge (pp.A * js pp s0 + js pp s0 + 2 * pp.s + 2), ev_lg_ge 0]
      with n h h0
    nlinarith
  have eCq2 : ∀ᶠ n : ℕ in atTop, ∀ s0 ∈ Finset.Icc 1 pp.s,
      (2 : ℝ) ^ (1.5 * (pp.s : ℝ)) * Cq pp ^ (js pp s0 + 1) * (n : ℝ) ^ (-th pp)
        * lg n ^ (pp.vk * js pp s0 / 2) ≤ 1 := by
    rw [Filter.eventually_all_finset]
    intro s0 _
    exact ev_rpow_small _ (th pp) _ 1 hth (by positivity) one_pos
  have eIota : ∀ᶠ n : ℕ in atTop, ∀ s0 ∈ Finset.Icc 1 pp.s,
      (1 + iota pp s0 n) * (4 * pp.vk * Cst pp s0) ≤ ccp pp := by
    rw [Filter.eventually_all_finset]
    intro s0 hs0'
    obtain ⟨h1, hs⟩ := Finset.mem_Icc.mp hs0'
    have hC := Cst_pos hv s0
    have hlt := four_vk_Cst_lt hv s0 h1 hs
    set γ := ccp pp / (4 * pp.vk * Cst pp s0) - 1 with hγ
    have hγ0 : 0 < γ := by
      rw [hγ, sub_pos, one_lt_div (by positivity)]; exact hlt
    set g := min 1 γ / 7 with hg
    have hg0 : 0 < g := by rw [hg]; exact div_pos (lt_min one_pos hγ0) (by norm_num)
    have hg1 : g ≤ 1 / 7 := by rw [hg]; gcongr; exact min_le_left _ _
    have hgγ : 7 * g ≤ γ := by rw [hg]; have := min_le_right 1 γ; linarith
    filter_upwards [ev_env_le 1 (5 * Cdel pp) g hg0, ev_env_le 1 (24 * bsc pp ^ 3 * CR pp) g hg0,
      ev_env_le 2 (CDs pp) (g / 3 * Real.sqrt (Cst pp s0)) (by positivity), eL1, eN2] with n e1 e2 e3 hl hn
    have hl1 : 1 ≤ lg n := by linarith
    have hn1 : (1 : ℝ) ≤ n := by linarith
    rw [pow_one] at e1 e2
    have hδ : 5 * del pp n ≤ g := by
      have := del_le_env hv hl1 hn1; nlinarith
    have hvkb : vkb pp n / pp.vk ≤ 1 + g := by
      have hs := vkb_sub (pp := pp) n
      rw [div_le_iff₀ (by linarith)]; nlinarith
    have hvkb0 : 0 ≤ vkb pp n / pp.vk := by have := one_le_vkb hv n; positivity
    have hD : Dels pp n / Real.sqrt (Cst pp s0 * lg n) ≤ g / 3 := by
      have hD1 := Dels_le_env hv hl1 hn1
      have hsC : 0 < Real.sqrt (Cst pp s0) := Real.sqrt_pos.mpr hC
      have hsCl : Real.sqrt (Cst pp s0) ≤ Real.sqrt (Cst pp s0 * lg n) := by
        apply Real.sqrt_le_sqrt; nlinarith
      rw [div_le_iff₀ (lt_of_lt_of_le hsC hsCl)]
      have : g / 3 * Real.sqrt (Cst pp s0) ≤ g / 3 * Real.sqrt (Cst pp s0 * lg n) := by gcongr
      linarith
    have hD0 : 0 ≤ Dels pp n / Real.sqrt (Cst pp s0 * lg n) := by
      have := Dels_nonneg hv n; positivity
    have hsq : (1 + Dels pp n / Real.sqrt (Cst pp s0 * lg n)) ^ 2 ≤ 1 + g := by
      linarith [mul_le_mul hD hD hD0 (by linarith), mul_le_mul_of_nonneg_left hg1 hg0.le]
    have hprod : (1 + 5 * del pp n) * (vkb pp n / pp.vk) * (1 + Dels pp n / Real.sqrt (Cst pp s0 * lg n)) ^ 2
        ≤ 1 + γ := by
      have hδ0 : 0 ≤ 5 * del pp n := by have := del_nonneg (pp := pp) n; linarith
      calc (1 + 5 * del pp n) * (vkb pp n / pp.vk) * (1 + Dels pp n / Real.sqrt (Cst pp s0 * lg n)) ^ 2
          ≤ (1 + g) * (1 + g) * (1 + g) :=
            mul_le_mul (mul_le_mul (by linarith) hvkb hvkb0 (by linarith)) hsq (by positivity) (by positivity)
        _ ≤ 1 + 7 * g := by
            have h2 : g * g ≤ g / 7 := by linarith [mul_le_mul_of_nonneg_left hg1 hg0.le]
            have h3 : g * g * g ≤ g / 49 := by
              have := mul_le_mul_of_nonneg_right h2 hg0.le; linarith
            linarith
        _ ≤ 1 + γ := by linarith
    unfold iota
    have h4 : 0 < 4 * pp.vk * Cst pp s0 := by positivity
    calc (1 + ((1 + 5 * del pp n) * (vkb pp n / pp.vk) * (1 + Dels pp n / Real.sqrt (Cst pp s0 * lg n)) ^ 2 - 1))
          * (4 * pp.vk * Cst pp s0)
        ≤ (1 + γ) * (4 * pp.vk * Cst pp s0) := by gcongr; linarith
      _ = ccp pp := by rw [hγ]; field_simp <;> ring
  filter_upwards [eL1, eN, eN2, eDel, eDt, eVk, eVkl, eE1, eFl, eCR, eLcw, eN5, eNd, eNφ, eNc, eCq1, eSj,
    eRad, eCq2, eIota] with n hl hN hn2 hDel hDt hVk hVkl hE1 hFl hCR' hLcw hN5 hNd hNφ hNc hCq1 hSj hRad hCq2 hIo
  have hl1 : 1 ≤ lg n := by linarith
  have hn1 : (1 : ℝ) ≤ n := by linarith
  have hsn : 0 < Real.sqrt n := Real.sqrt_pos.mpr (by linarith)
  rw [pow_one] at hDel hVk hCR'
  have hdel : del pp n ≤ 1 / 8 := le_trans (del_le_env hv hl1 hn1) hDel
  have hdt : dtil pp n ≤ 1 / 2 := le_trans (dtil_le_env hv hl1 hn1) hDt
  have hvkb : vkb pp n ≤ pp.vk + 1 / 4 := by have := vkb_sub (pp := pp) n; linarith
  have hNN : 0 < NN n := by unfold NN; linarith
  refine ⟨hN, ?_, hdel, ?_, hvkb, hSj, hRad, hdt, ?_, ?_, ?_, ?_, ?_, ?_, hIo, ?_, hCq1, hCq2⟩
  · rw [div_le_iff₀ hcw] at hLcw; linarith
  · rw [le_div_iff₀ (by positivity)]
    have : 1 / (6 * bsc pp ^ 3 * CR pp) * Real.sqrt n * (6 * bsc pp ^ 3 * CR pp) = Real.sqrt n := by
      field_simp <;> ring
    nlinarith [mul_le_mul_of_nonneg_right hCR' (by positivity : (0:ℝ) ≤ 6 * bsc pp ^ 3 * CR pp)]
  · unfold dpp
    have h1 := le_trans (eps1_le_env (pp := pp) hl1 hn1) hE1
    have h2 : (12 * b0 + 8) * (ME pp + 1) / NN n ≤ 1 / 2 := by
      rw [div_le_iff₀ hNN]; unfold NN; linarith
    linarith
  · unfold NN
    have : 1 / φ0 pp ^ 2 ≤ (n : ℝ) - 1 := by
      have : 0 ≤ 8 * (ME pp + 1) / φ0 pp ^ 2 := by positivity
      linarith
    rw [div_le_iff₀ (by positivity)] at this; linarith
  · unfold rho
    rw [div_le_iff₀ (by positivity)]
    have : 8 * (ME pp + 1) / φ0 pp ^ 2 ≤ NN n := by
      unfold NN; have : 0 ≤ 1 / φ0 pp ^ 2 := by positivity
      linarith
    rw [div_le_iff₀ (by positivity)] at this; linarith
  · rw [Real.rpow_one, Real.rpow_one] at hN5
    have : ccp pp / 32 * lg n ≤ ccp pp / 32 * (32 / (5 * ccp pp) * n) := by gcongr
    calc ccp pp / 32 * lg n ≤ ccp pp / 32 * (32 / (5 * ccp pp) * n) := this
      _ = n / 5 := by field_simp <;> ring
  · have hs := vkb_sub (pp := pp) n
    have h0 : 0 ≤ vkb pp n - pp.vk := by have := vk_le_vkb hv n; linarith
    have : (vkb pp n / pp.vk - 1) * lg n = (vkb pp n - pp.vk) * lg n / pp.vk := by field_simp <;> ring
    rw [this, div_le_iff₀ (by linarith)]
    have : (vkb pp n - pp.vk) * lg n = 24 * bsc pp ^ 3 * CR pp * (lg n ^ 2 / Real.sqrt n) := by
      rw [hs]; ring
    nlinarith
  · exact le_trans (efl_le_env hv hl1 (by linarith) hdt hdel (by linarith)) hFl
  · have hcpos : 0 < cc pp := lt_trans hccp hcc
    have : 1 / (n : ℝ) ≤ (cc pp - ccp pp) / cc pp := by
      rw [div_le_div_iff₀ (by linarith) hcpos]
      rw [div_le_iff₀ (by linarith)] at hNc; linarith
    have : (1 - 1 / (n : ℝ)) * cc pp ≥ (1 - (cc pp - ccp pp) / cc pp) * cc pp := by gcongr
    have e : (1 - (cc pp - ccp pp) / cc pp) * cc pp = ccp pp := by field_simp <;> ring
    linarith

lemma exists_nII (hv : pp.Valid) : ∃ nII : ℕ, ∀ n, nII ≤ n → NII pp n :=
  Filter.eventually_atTop.mp (ev_NII hv)

/-! ### Consequences of `n ≥ n_II` -/

section NIIfacts
variable {n : ℕ} (hv : pp.Valid) (hN : NII pp n)
include hv hN

lemma NII.lg_ge : 8 ≤ lg n := by
  have h := Real.log_le_log (Real.exp_pos 8) hN.e8
  rw [Real.log_exp] at h; exact h

lemma NII.n_ge : 9 ≤ (n : ℝ) := by
  have := Real.add_one_le_exp 8; linarith [hN.e8]

lemma NII.vkb_le_two : vkb pp n ≤ 2 := by linarith [hN.vkb_le, hv.vk_le]

lemma NII.lam_pos : 0 < lam pp n := by
  have := hN.lg_ge hv; have := one_le_vkb hv n
  unfold lam; apply div_pos _ (by linarith)
  rw [sub_pos, div_lt_one (by linarith)]; linarith

lemma NII.lam_le_one : lam pp n ≤ 1 := by
  have := hN.lg_ge hv; have := one_le_vkb hv n
  unfold lam; rw [div_le_one (by linarith)]
  have : 0 ≤ 1 / lg n := by positivity
  linarith

lemma NII.lam_ge_half : 1 / 2 ≤ lam pp n := by
  have hl := hN.lg_ge hv; have h1 := one_le_vkb hv n
  have hv2 := hN.vkb_le; have hv32 := hv.vk_le
  unfold lam; rw [le_div_iff₀ (by linarith)]
  have : 1 / lg n ≤ 1 / 8 := by gcongr
  linarith

/-- `λ_n ϰ̄_n = 1 - 1/log n`. -/
lemma NII.lam_vkb : lam pp n * vkb pp n = 1 - 1 / lg n := by
  have := one_le_vkb hv n; unfold lam; field_simp

lemma NII.NN_pos : 0 < NN n := by have := hN.n_ge hv; unfold NN; linarith

end NIIfacts

/-! ## Model classes -/

/-- The size-capped model space `Ω^w = {S : |S| ≤ m}` (on `p_ret = p`). -/
def Omw (p m : ℕ) : Finset (Finset (Fin p)) := univ.filter fun S => S.card ≤ m

/-- Superset increments `J ⊆ [p] \ S₀` with `j₁ < |J| ≤ m` (so `|J| ≤ j̄ = min(m, p - s₀)`). -/
def supJ (p : ℕ) (S0 : Finset (Fin p)) (m j1 : ℕ) : Finset (Finset (Fin p)) :=
  (univ \ S0).powerset.filter fun J => j1 < J.card ∧ J.card ≤ m

/-- Underfitting models (`J(S) = S₀ \ S ≠ ∅`) with `|J'(S)| = |S \ S₀| ≤ j`. -/
def undJ (p : ℕ) (S0 : Finset (Fin p)) (j : ℕ) : Finset (Finset (Fin p)) :=
  univ.filter fun S => (S0 \ S).Nonempty ∧ (S \ S0).card ≤ j

lemma mem_supJ {p : ℕ} {S0 : Finset (Fin p)} {m j1 : ℕ} {J : Finset (Fin p)} :
    J ∈ supJ p S0 m j1 ↔ Disjoint J S0 ∧ j1 < J.card ∧ J.card ≤ m := by
  unfold supJ
  simp only [mem_filter, mem_powerset]
  constructor
  · rintro ⟨h1, h2⟩; exact ⟨by rw [Finset.subset_sdiff] at h1; exact h1.2, h2⟩
  · rintro ⟨h1, h2⟩; exact ⟨by rw [Finset.subset_sdiff]; exact ⟨subset_univ _, h1⟩, h2⟩

lemma mem_undJ {p : ℕ} {S0 : Finset (Fin p)} {j : ℕ} {S : Finset (Fin p)} :
    S ∈ undJ p S0 j ↔ (S0 \ S).Nonempty ∧ (S \ S0).card ≤ j := by
  unfold undJ; simp

/-- `#{T ⊆ [p] : |T| ≤ j} ≤ (j + 1) p^j`. -/
lemma card_small_sets (p j : ℕ) (hp : 1 ≤ p) :
    ((univ : Finset (Finset (Fin p))).filter fun T => T.card ≤ j).card ≤ (j + 1) * p ^ j := by
  have hsub : ((univ : Finset (Finset (Fin p))).filter fun T => T.card ≤ j) ⊆
      (range (j + 1)).biUnion fun k => powersetCard k (univ : Finset (Fin p)) := by
    intro T hT
    simp only [mem_filter, mem_univ, true_and] at hT
    simp only [mem_biUnion, mem_range, mem_powersetCard]
    exact ⟨T.card, by omega, subset_univ _, rfl⟩
  refine le_trans (card_le_card hsub) (le_trans card_biUnion_le ?_)
  calc ∑ k ∈ range (j + 1), (powersetCard k (univ : Finset (Fin p))).card
      ≤ ∑ _k ∈ range (j + 1), p ^ j := by
        apply sum_le_sum; intro k hk
        rw [card_powersetCard, card_univ, Fintype.card_fin]
        exact le_trans (Nat.choose_le_pow p k) (Nat.pow_le_pow_right hp (by simp at hk; omega))
    _ = (j + 1) * p ^ j := by simp

/-- `#undJ ≤ (j + 1) p^j 2^{s₀}`: an underfitting `S` is determined by `J'(S)` and `S ∩ S₀`. -/
lemma card_undJ (p : ℕ) (hp : 1 ≤ p) (S0 : Finset (Fin p)) (j : ℕ) :
    (undJ p S0 j).card ≤ (j + 1) * p ^ j * 2 ^ S0.card := by
  classical
  have hmap : ∀ S ∈ undJ p S0 j, (S \ S0, S ∩ S0) ∈
      ((univ : Finset (Finset (Fin p))).filter fun T => T.card ≤ j) ×ˢ S0.powerset := by
    intro S hS
    rw [mem_undJ] at hS
    simp only [mem_product, mem_filter, mem_univ, true_and, mem_powerset]
    exact ⟨hS.2, inter_subset_right⟩
  have hinj : Set.InjOn (fun S => (S \ S0, S ∩ S0)) (undJ p S0 j) := by
    intro S _ T _ h
    simp only [Prod.mk.injEq] at h
    rw [← sdiff_union_inter S S0, ← sdiff_union_inter T S0, h.1, h.2]
  calc (undJ p S0 j).card ≤ (((univ : Finset (Finset (Fin p))).filter fun T => T.card ≤ j) ×ˢ S0.powerset).card :=
        card_le_card_of_injOn _ hmap hinj
    _ = _ := by rw [card_product, card_powerset]
    _ ≤ (j + 1) * p ^ j * 2 ^ S0.card := by gcongr; exact card_small_sets p j hp

/-! ## The prerequisites (interface structures) -/

/-- **Part I(ii) prerequisites at one `n`** (contrast coordinates, reduced units). Quantities (functions of the data
`D`): `ℓ(S)` (`ell`), `w(k)` (`wt`), `D_S` (`DS`), `Q_S` (`QS`), `b` (`bb`), `‖y_c‖²` (`yc2`), `‖e‖²` (`e2`), `‖μ‖²`
(`mu2`), `n ε̄²` (`nebar2`), `‖(I - P_S) y_c‖²` (`RS`), `V_S`, `N_S`, `Δ_S` (`DelS`), `χ²_J` (`chi2`),
`‖W_J‖² = ‖W_{S₀∪J∣S₀}‖²` (`WJ`), `‖W_T‖²` (`WT`), `‖W_{S'∣S}‖²` (`WG`), `θ*_j²` (`th2`); the event
`ℰ = (D) ∩ (N1′) ∩ (S)` at `t = log n` (`Ecal`). Every field is a cited prerequisite, in the form used in §3. -/
structure P1SelAt (pp : SelPar) (n p : ℕ) (S0 : Finset (Fin p)) (m : ℕ) (μ : Measure (Data n p))
    (bj : Fin p → ℝ) (varw : (Fin p → ℝ) → ℝ) where
  Ecal : Set (Data n p)
  ell : Data n p → Finset (Fin p) → ℝ
  wt : ℕ → ℝ
  DS : Data n p → Finset (Fin p) → ℝ
  QS : Data n p → Finset (Fin p) → ℝ
  bb : Data n p → ℝ
  yc2 : Data n p → ℝ
  e2 : Data n p → ℝ
  mu2 : Data n p → ℝ
  nebar2 : Data n p → ℝ
  RS : Data n p → Finset (Fin p) → ℝ
  VS : Data n p → Finset (Fin p) → ℝ
  NS : Data n p → Finset (Fin p) → ℝ
  DelS : Data n p → Finset (Fin p) → ℝ
  chi2 : Data n p → Finset (Fin p) → ℝ
  WJ : Data n p → Finset (Fin p) → ℝ
  WT : Data n p → Finset (Fin p) → ℝ
  WG : Data n p → Finset (Fin p) → ℝ
  th2 : Data n p → Fin p → ℝ
  /-- Lemma 2.1 at `t = log n`: `P(ℰᶜ) ≤ 9 e^{-t} = 9/n`. -/
  prob_Ecal : μ Ecalᶜ ≤ ENNReal.ofReal (9 / n)
  /-- (E0), (E2′): the data set is in the proof domain. -/
  notExc : ∀ D ∈ Ecal, ¬ Exceptional D
  /-- §0.2: `ℓ(S) = w(|S|) D_S^{-1/2} (2b + Q_S)^{-ν}` and `ℓ > 0`. -/
  ell_pos : ∀ D ∈ Ecal, ∀ S, 0 < ell D S
  ell_def : ∀ D ∈ Ecal, ∀ S, ell D S = wt S.card * DS D S ^ (-(1 / 2 : ℝ)) * (2 * bb D + QS D S) ^ (-nuPost n)
  /-- (0.2): `1 - Π^w(E ∣ D) = ∑_{S ∈ Ω^w, ¬E} π^w(S) ≤ ∑_{S ∈ U} ℓ(S)/ℓ(S₀)` for every `U ⊇ {S ∈ Ω^w : ¬E S}`. -/
  post_le : ∀ D ∈ Ecal, ∀ (E : Finset (Fin p) → Prop) (U : Finset (Finset (Fin p))),
    (∀ S ∈ Omw p m, ¬ E S → S ∈ U) → 1 - postProbCap D m (fun S _ _ => E S) ≤ ∑ S ∈ U, ell D S / ell D S0
  wt_pos : ∀ k, 0 < wt k
  DS_pos : ∀ D ∈ Ecal, ∀ S, 0 < DS D S
  QS_nonneg : ∀ D ∈ Ecal, ∀ S, 0 ≤ QS D S
  /-- (D2). -/
  D2 : ∀ D ∈ Ecal, ∀ S T, S ⊆ T → DS D T / DS D S ≤ ((n : ℝ) + 1) ^ (T.card - S.card)
  /-- (D3), first and second items. -/
  D3a : ∀ k k', k < k' → k' ≤ p → wt k / wt k' ≤ (2 * (p : ℝ)) ^ (k' - k)
  D3b : ∀ j, 1 ≤ j → S0.card + j ≤ p →
    ((p - S0.card).choose j : ℝ) * (wt (S0.card + j) / wt S0.card) ≤ 2 * ((j : ℝ) + 1) ^ S0.card * (2 : ℝ) ^ (-(j : ℤ))
  /-- (D11), cited directly (no `(U1)`). -/
  D11 : ∀ D ∈ Ecal, ∀ S, ell D S / ell D (S ∪ S0) ≤ (2 * (p : ℝ)) ^ S0.card * ((n : ℝ) + 1) ^ ((S0.card : ℝ) / 2)
  /-- (DG). -/
  DG : ∀ D ∈ Ecal, ∀ S J, Disjoint S J → (S ∪ J).card ≤ qw pp n →
    (cD pp * ((n : ℝ) + 1)) ^ J.card ≤ DS D (S ∪ J) / DS D S
  /-- `ℰ₂(q)` through Lemma E3(ii) and `c^⊤ G_T c = n min_a n^{-1} ∑ (a + wᵀζ_i)²` with `w_j = c_j sd(x_j)/ŝ_j`. -/
  gram_E2 : ∀ D ∈ Ecal, ∀ T : Finset (Fin p), T.card ≤ qw pp n → ∀ c : T → ℝ, ∃ w : Fin p → ℝ,
    (∀ j, j ∉ T → w j = 0) ∧ (∑ i, c i ^ 2) / 2 ≤ ∑ j, w j ^ 2 ∧ (n : ℝ) / 2 * varw w ≤ c ⬝ᵥ (gram D T *ᵥ c)
  /-- A7′^ϰ(a): `Var(wᵀζ) ≥ φ² ‖w‖²` for `w` supported on `S₀ ∪ J`, `|J| ≤ j_*`. -/
  floor : ∀ J : Finset (Fin p), Disjoint J S0 → J.card ≤ j0kappa pp.A pp.vk S0.card →
    ∀ w : Fin p → ℝ, (∀ j, j ∉ S0 ∪ J → w j = 0) → pp.φ ^ 2 * ∑ j, w j ^ 2 ≤ varw w
  /-- (S1): `θ*_j² ≥ (b_j)²/2`. -/
  th2_ge : ∀ D ∈ Ecal, ∀ j, bj j ^ 2 / 2 ≤ th2 D j
  /-- (E1′) at `t = log n`. -/
  E1 : ∀ D ∈ Ecal, |e2 D - NN n| ≤ 29 * pp.K ^ 2 * Real.sqrt (n * lg n)
  /-- (E). -/
  E_mu : ∀ D ∈ Ecal, mu2 D ≤ n * ME pp
  /-- (0.1): `‖y_c‖² ≤ 2‖μ_c‖² + 2‖e‖²`, `‖μ_c‖ = ‖μ‖`. -/
  yc_le : ∀ D ∈ Ecal, yc2 D ≤ 2 * mu2 D + 2 * e2 D
  bb_eq : ∀ D ∈ Ecal, bb D = b0 * yc2 D / NN n
  bb_pos : ∀ D ∈ Ecal, 0 < bb D
  /-- (E3′) at `t = log n` (`δ̃_n = ε₂`). -/
  E3 : ∀ D ∈ Ecal, ∀ S, S0 ⊆ S → S.card ≤ qw pp n → NN n * (1 - dtil pp n) ≤ QS D S
  /-- (S), first clause. -/
  S_T : ∀ D ∈ Ecal, ∀ T : Finset (Fin p), 1 ≤ T.card → T.card ≤ qw pp n →
    WT D T ≤ vkb pp n * (2 * T.card + 3 * xd pp T.card p n)
  /-- (S), second clause. -/
  S_J : ∀ D ∈ Ecal, ∀ J ∈ supJ p S0 m 0, WJ D J ≤ vkb pp n * (2 * J.card + 3 * xd pp J.card p n)
  /-- (N1′): `n ε̄² ≤ 2 K² t`. -/
  N1 : ∀ D ∈ Ecal, nebar2 D ≤ 2 * pp.K ^ 2 * lg n
  /-- Lemma PR with `(𝖠, 𝖣) = (S₀, S₀ ∪ J)`. -/
  PR_J : ∀ D ∈ Ecal, ∀ J ∈ supJ p S0 m 0, chi2 D J ≤ (1 + 5 * del pp n) *
    (Real.sqrt (WJ D J) + 3 * del pp n * Real.sqrt (WT D S0) + 2 * del pp n * Real.sqrt (nebar2 D)) ^ 2
  /-- Lemma PR with `(𝖠, 𝖣) = (S, S')`. -/
  PR_S : ∀ D ∈ Ecal, ∀ S ∈ undJ p S0 (j0kappa pp.A pp.vk S0.card), NS D S ≤ (1 + 5 * del pp n) *
    (Real.sqrt (WG D S) + 3 * del pp n * Real.sqrt (WT D S) + 2 * del pp n * Real.sqrt (nebar2 D)) ^ 2
  WT_empty : ∀ D, WT D ∅ = 0
  /-- (D10) for `S_J = S₀ ∪ J`. -/
  D10 : ∀ D ∈ Ecal, ∀ J ∈ supJ p S0 m 0, ∀ g : ℝ, 0 < g → g ≤ lambdaMin (gram D S0) →
    QS D S0 - QS D (S0 ∪ J) ≤ (n : ℝ) / (n + 1) * (chi2 D J + yc2 D / (((n : ℝ) + 1) * g))
  /-- (D1) with `g ≥ 1`: `Q_S ≤ ‖(I - P_S) y_c‖² + 2‖y_c‖²/(n+1)`. -/
  D1Q : ∀ D ∈ Ecal, ∀ S, (S = ∅ ∨ 1 ≤ lambdaMin (gram D S)) → QS D S ≤ RS D S + 2 / ((n : ℝ) + 1) * yc2 D
  /-- (D1): `M_S ⪯ M_T` for `S ⊆ T`. -/
  Q_mono : ∀ D ∈ Ecal, ∀ S T, S ⊆ T → QS D T ≤ QS D S
  /-- `‖(I - P_S) y_c‖² = ‖(I - P_{S'}) y_c‖² + V_S`. -/
  pyth : ∀ D ∈ Ecal, ∀ S, RS D S = RS D (S ∪ S0) + VS D S
  /-- `(I - P_T) y_c = (I - P_T) e` for `T ⊇ S₀` (0.1). -/
  RS_le : ∀ D ∈ Ecal, ∀ T, S0 ⊆ T → RS D T ≤ e2 D
  /-- (D5) for `S ⊆ S'` with `u = y_c`, and `‖P_{S'} y_c‖ ≤ ‖y_c‖`. -/
  D5 : ∀ D ∈ Ecal, ∀ S, (S ∪ S0).Nonempty → NN n * φ0 pp ^ 2 ≤ lambdaMin (gram D (S ∪ S0)) →
    (n : ℝ) / (n + 1) * (VS D S - eta pp n * yc2 D) ≤ QS D S - QS D (S ∪ S0)
  /-- (D6). -/
  D6 : ∀ D ∈ Ecal, ∀ S, NN n * φ0 pp ^ 2 ≤ lambdaMin (gram D (S ∪ S0)) →
    ∀ j ∈ S0 \ S, NN n * φ0 pp ^ 2 * th2 D j ≤ DelS D S
  /-- `(P_{S'} - P_S) y_c = (I - P_S) μ_c + (P_{S'} - P_S) e`. -/
  sqrtV : ∀ D ∈ Ecal, ∀ S, Real.sqrt (DelS D S) - Real.sqrt (NS D S) ≤ Real.sqrt (VS D S)
  yc2_nonneg : ∀ D ∈ Ecal, 0 ≤ yc2 D
  e2_nonneg : ∀ D ∈ Ecal, 0 ≤ e2 D
  VS_nonneg : ∀ D ∈ Ecal, ∀ S, 0 ≤ VS D S
  NS_nonneg : ∀ D ∈ Ecal, ∀ S, 0 ≤ NS D S
  DelS_nonneg : ∀ D ∈ Ecal, ∀ S, 0 ≤ DelS D S
  chi2_nonneg : ∀ D ∈ Ecal, ∀ J, 0 ≤ chi2 D J
  WT_nonneg : ∀ D ∈ Ecal, ∀ T, 0 ≤ WT D T
  nebar2_nonneg : ∀ D ∈ Ecal, 0 ≤ nebar2 D
  WJ_nonneg : ∀ D ∈ Ecal, ∀ J, 0 ≤ WJ D J
  WG_nonneg : ∀ D ∈ Ecal, ∀ S, 0 ≤ WG D S
  /-- Lemma SC(b) for the whitened block `u_{S'∣S}` (dimension `|J(S)|`). -/
  SCb : ∀ S ∈ undJ p S0 (j0kappa pp.A pp.vk S0.card), ∀ x : ℝ, 0 < x →
    16 * pp.vk * (2 * ((S0 \ S).card : ℝ) + x) ≤ (Real.sqrt n / (6 * bsc pp ^ 3)) ^ 2 →
    μ {D | (pp.vk + 24 * bsc pp ^ 3 * Real.sqrt (16 * pp.vk * (2 * ((S0 \ S).card : ℝ) + x)) / Real.sqrt n) *
        (((S0 \ S).card : ℝ) + 2 * Real.sqrt (((S0 \ S).card : ℝ) * x) + 2 * x) < WG D S}
      ≤ ENNReal.ofReal (3 * Real.exp (-x))
  /-- Lemma SC(c) for the whitened block `u_{S₀∪J∣S₀}` (dimension `|J|`). -/
  SCc : ∀ J ∈ supJ p S0 m 0, ∀ R0 lm : ℝ, 0 < R0 → 4 * (J.card : ℝ) ≤ R0 ^ 2 → R0 ≤ Real.sqrt n / (16 * bsc pp) →
    0 < lm → lm ≤ 1 → lm * (pp.vk + 24 * bsc pp ^ 3 * R0 / Real.sqrt n) < 1 →
    ∫⁻ D, ENNReal.ofReal (if WJ D J ≤ R0 ^ 2 then Real.exp (lm * WJ D J / 2) else 0) ∂μ
      ≤ ENNReal.ofReal ((1 - lm * (pp.vk + 24 * bsc pp ^ 3 * R0 / Real.sqrt n)) ^ (-(J.card : ℝ) / 2)
          + Real.exp (-2 * R0 ^ 2))
  WJ_meas : ∀ J, Measurable fun D => WJ D J

/-- **Part I(ii) prerequisites for all large `n`** (the parallel-wave interface), plus (D7) for `Π^w`. -/
structure P1SelInputs (pp : SelPar) (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))) (mbar : ℕ → ℕ) where
  nIn : ℕ
  at_n : ∀ n, nIn ≤ n → P1SelAt pp n (tr.p n) (tr.S0 n) (mbar n) (P n) (fun j => tr.beff n j)
    (fun w => variance (tr.wz n w) (tr.Px n))
  /-- (D7) for `Π^w`: `Π^w(S₀) > 1/2` gives `MPM^w = S₀` and every `HPM^w` equals `S₀`. -/
  D7 : ∀ n (D : Data n (tr.p n)), ¬ Exceptional D → 1 / 2 < postModelCap D (mbar n) (tr.S0 n) →
    mpmCap D (mbar n) = tr.S0 n ∧ ∀ T, IsHPMCap D (mbar n) T → T = tr.S0 n

/-! ## §3.2 The good event `𝒢_n` and Lemma 3.1 -/

section GoodEvent

variable {n p : ℕ} {S0 : Finset (Fin p)} {m : ℕ} {μ : Measure (Data n p)} {bj : Fin p → ℝ}
  {varw : (Fin p → ℝ) → ℝ}

/-- `(G4′)`: `‖W_{S'∣S}‖² ≤ ϰ̄_n (2 s₀ + 3 x_G)` for every underfitting `S` with `|J'(S)| ≤ j_*`. -/
def G4 (I : P1SelAt pp n p S0 m μ bj varw) : Set (Data n p) :=
  {D | ∀ S ∈ undJ p S0 (js pp S0.card), I.WG D S ≤ vkb pp n * (2 * S0.card + 3 * xG pp S0.card p n)}

/-- The good event `𝒢_n := ℰ ∩ (G4′)`. -/
def Gn (I : P1SelAt pp n p S0 m μ bj varw) : Set (Data n p) := I.Ecal ∩ G4 I

/-- Standing hypotheses at `n`: `n ≥ n_II`, `2 ≤ p ≤ n^A`, `1 ≤ s₀ ≤ s`, `s ≤ m ≤ c_w log n`. -/
structure Stand (pp : SelPar) (n p : ℕ) (S0 : Finset (Fin p)) (m : ℕ) : Prop where
  nII : NII pp n
  p_ge : 2 ≤ p
  p_le : (p : ℝ) ≤ (n : ℝ) ^ pp.A
  s0_ge : 1 ≤ S0.card
  s0_le : S0.card ≤ pp.s
  m_ge : pp.s ≤ m
  m_le : (m : ℝ) ≤ pp.cw * lg n

section StandFacts
variable (hv : pp.Valid) (hS : Stand pp n p S0 m)
include hv hS

lemma Stand.lg_pos : 0 < lg n := by have := hS.nII.lg_ge hv; linarith

lemma Stand.logp_le : Real.log p ≤ pp.A * lg n := by
  have hn : (0 : ℝ) < n := by have := hS.nII.n_ge hv; linarith
  have hp : (0 : ℝ) < p := by have := hS.p_ge; positivity
  have := Real.log_le_log hp hS.p_le
  rwa [Real.log_rpow hn] at this

lemma Stand.logp_pos : 0 < Real.log p := by
  apply Real.log_pos; exact_mod_cast (lt_of_lt_of_le one_lt_two hS.p_ge)

lemma Stand.s0_mem : S0.card ∈ Finset.Icc 1 pp.s := Finset.mem_Icc.mpr ⟨hS.s0_ge, hS.s0_le⟩

/-- Every union `S ∪ S₀` with `|S| ≤ m` has at most `q` elements. -/
lemma Stand.card_le_q (k : ℕ) (hk : k ≤ m) : S0.card + k ≤ qw pp n := by
  apply le_qw hv
  have hl := hS.nII.lg_ge hv
  have h1 : (S0.card : ℝ) ≤ pp.s := by exact_mod_cast hS.s0_le
  have h2 : (k : ℝ) ≤ m := by exact_mod_cast hk
  have hs : (pp.s : ℝ) ≤ pp.s * lg n := by
    have : (0 : ℝ) ≤ pp.s := Nat.cast_nonneg _; nlinarith
  push_cast; nlinarith [hS.m_le]

lemma Stand.s_js_le_q : S0.card + js pp S0.card ≤ qw pp n :=
  le_trans (by have := hS.s0_le; omega) (hS.nII.sj_le _ (hS.s0_mem hv))

/-- `x_G ≤ (A j_* + s₀ + log(j_* + 1) + 1) log n`, hence `2 s₀ + 3 x_G ≤ C_* log n`. -/
lemma Stand.xG_le : xG pp S0.card p n ≤
    (pp.A * js pp S0.card + S0.card + Real.log ((js pp S0.card : ℝ) + 1) + 1) * lg n := by
  have hl := hS.nII.lg_ge hv
  have hlp := hS.logp_le hv
  have hl2 : Real.log 2 ≤ 1 := by
    have := Real.log_le_sub_one_of_pos (show (0:ℝ) < 2 by norm_num); linarith
  have hlj : 0 ≤ Real.log ((js pp S0.card : ℝ) + 1) := Real.log_nonneg (by linarith [(Nat.cast_nonneg _ : (0:ℝ) ≤ js pp S0.card)])
  have hj : (0 : ℝ) ≤ js pp S0.card := Nat.cast_nonneg _
  have hs0 : (0 : ℝ) ≤ S0.card := Nat.cast_nonneg _
  unfold xG
  have : (js pp S0.card : ℝ) * Real.log p ≤ js pp S0.card * (pp.A * lg n) := by gcongr
  have : (S0.card : ℝ) * Real.log 2 ≤ S0.card * lg n := by gcongr; linarith
  nlinarith

lemma Stand.xG_pos : 0 < xG pp S0.card p n := by
  have := hS.logp_pos hv; have := hS.lg_pos hv
  have : 0 ≤ Real.log ((js pp S0.card : ℝ) + 1) := Real.log_nonneg (by linarith [(Nat.cast_nonneg _ : (0:ℝ) ≤ js pp S0.card)])
  unfold xG; positivity

lemma Stand.two_s0_xG : 2 * (S0.card : ℝ) + 3 * xG pp S0.card p n ≤ Cst pp S0.card * lg n := by
  have h := hS.xG_le hv
  have hl := hS.nII.lg_ge hv
  have hs0 : (0 : ℝ) ≤ S0.card := Nat.cast_nonneg _
  unfold Cst p1_CstarSel
  have : 2 * (S0.card : ℝ) ≤ 2 * S0.card * lg n := by nlinarith
  change _ ≤ (2 * (S0.card : ℝ) + 3 * (pp.A * (js pp S0.card : ℝ) + S0.card + Real.log ((js pp S0.card : ℝ) + 1) + 1)) * lg n
  nlinarith

/-- The radius of `(G4′)`: `48 (s₀ + x_G) ≤ C_R² (log n)²`. -/
lemma Stand.G4_radius : 48 * ((S0.card : ℝ) + xG pp S0.card p n) ≤ (CR pp * lg n) ^ 2 := by
  have h := hS.xG_le hv
  have hl := hS.nII.lg_ge hv
  have hrad := hS.nII.radius_G4 _ (hS.s0_mem hv)
  have hj : (0 : ℝ) ≤ js pp S0.card := Nat.cast_nonneg _
  have hlj : Real.log ((js pp S0.card : ℝ) + 1) ≤ js pp S0.card := by
    have := Real.log_le_sub_one_of_pos (show (0:ℝ) < (js pp S0.card : ℝ) + 1 by linarith); linarith
  have hs0 : (S0.card : ℝ) ≤ pp.s := by exact_mod_cast hS.s0_le
  have hs0' : (0 : ℝ) ≤ S0.card := Nat.cast_nonneg _
  have hA := hv.A_pos
  have hcw := hv.cw_pos
  have h1 : (S0.card : ℝ) + xG pp S0.card p n ≤ (pp.A * js pp S0.card + js pp S0.card + 2 * pp.s + 2) * lg n := by
    have : (S0.card : ℝ) ≤ pp.s * lg n := by
      have hsn : (0 : ℝ) ≤ pp.s := Nat.cast_nonneg _
      nlinarith [mul_le_mul_of_nonneg_left hl hsn]
    have : (pp.A * js pp S0.card + S0.card + Real.log ((js pp S0.card : ℝ) + 1) + 1) * lg n ≤
        (pp.A * js pp S0.card + pp.s + js pp S0.card + 1) * lg n := by gcongr
    nlinarith
  have hCR2 : (CR pp) ^ 2 = 48 * ((pp.cw + pp.s) * (pp.A + 2) + 1) := by
    unfold CR p1_CR; rw [Real.sq_sqrt (by positivity)]
  rw [mul_pow, hCR2]
  have hk : 1 ≤ (pp.cw + pp.s) * (pp.A + 2) + 1 := by
    have : (0:ℝ) ≤ pp.s := Nat.cast_nonneg _; nlinarith
  have hl2 : 0 ≤ lg n ^ 2 := by positivity
  nlinarith [mul_le_mul_of_nonneg_right hk hl2]

end StandFacts

/-- **Lemma 3.1, probability.** `P(𝒢_nᶜ) ≤ 12/n`. -/
lemma lem3_1_prob (hv : pp.Valid) (hS : Stand pp n p S0 m) (I : P1SelAt pp n p S0 m μ bj varw) :
    μ (Gn I)ᶜ ≤ ENNReal.ofReal (12 / n) := by
  have hn9 := hS.nII.n_ge hv
  have hl := hS.nII.lg_ge hv
  have hp1 : 1 ≤ p := le_trans one_le_two hS.p_ge
  have hxG := hS.xG_pos hv
  set B := vkb pp n * (2 * S0.card + 3 * xG pp S0.card p n) with hB
  set x := xG pp S0.card p n with hx
  -- each underfitting `S`: `P{‖W_{S'∣S}‖² > B} ≤ 3 e^{-x_G}` by Lemma SC(b) and Remark SC(1)
  have hone : ∀ S ∈ undJ p S0 (js pp S0.card), μ {D | B < I.WG D S} ≤ ENNReal.ofReal (3 * Real.exp (-x)) := by
    intro S hSm
    set d : ℝ := ((S0 \ S).card : ℝ) with hd
    have hd0 : 0 ≤ d := Nat.cast_nonneg _
    have hds : d ≤ S0.card := by rw [hd]; exact_mod_cast card_le_card sdiff_subset
    have hvk := hv.one_le_vk
    have hvk32 := hv.vk_le
    have hrad := hS.G4_radius hv
    rw [← hx] at hrad
    have hCRle := hS.nII.CR_le
    have hb := hv.bsc_ge
    have hsn : 0 < Real.sqrt n := Real.sqrt_pos.mpr (by linarith)
    have hR2 : 16 * pp.vk * (2 * d + x) ≤ (CR pp * lg n) ^ 2 := by nlinarith
    have hCRl0 : 0 ≤ CR pp * lg n := by have := hv.CR_pos; positivity
    have hRle : Real.sqrt (16 * pp.vk * (2 * d + x)) ≤ CR pp * lg n := by
      rw [← Real.sqrt_sq hCRl0]; exact Real.sqrt_le_sqrt hR2
    have hrad' : 16 * pp.vk * (2 * d + x) ≤ (Real.sqrt n / (6 * bsc pp ^ 3)) ^ 2 := by
      calc 16 * pp.vk * (2 * d + x) ≤ (CR pp * lg n) ^ 2 := hR2
        _ ≤ _ := by gcongr
    refine le_trans (measure_mono ?_) (I.SCb S hSm x hxG hrad')
    intro D hD
    simp only [Set.mem_setOf_eq] at hD ⊢
    refine lt_of_le_of_lt ?_ hD
    have hk : pp.vk + 24 * bsc pp ^ 3 * Real.sqrt (16 * pp.vk * (2 * d + x)) / Real.sqrt n ≤ vkb pp n := by
      have := vkb_sub (pp := pp) n
      have : 24 * bsc pp ^ 3 * Real.sqrt (16 * pp.vk * (2 * d + x)) / Real.sqrt n ≤
          24 * bsc pp ^ 3 * CR pp * (lg n / Real.sqrt n) := by
        rw [mul_div_assoc', div_le_div_iff_of_pos_right hsn]; nlinarith [pow_pos (by linarith : (0:ℝ) < bsc pp) 3]
      linarith
    have hk0 : 0 ≤ pp.vk + 24 * bsc pp ^ 3 * Real.sqrt (16 * pp.vk * (2 * d + x)) / Real.sqrt n := by positivity
    have hsq : 2 * Real.sqrt (d * x) ≤ d + x := by
      rw [Real.sqrt_mul hd0]
      nlinarith [sq_nonneg (Real.sqrt d - Real.sqrt x), Real.sq_sqrt hd0, Real.sq_sqrt hxG.le]
    have hlin : d + 2 * Real.sqrt (d * x) + 2 * x ≤ 2 * S0.card + 3 * x := by linarith
    have hlin0 : 0 ≤ d + 2 * Real.sqrt (d * x) + 2 * x := by positivity
    calc (pp.vk + 24 * bsc pp ^ 3 * Real.sqrt (16 * pp.vk * (2 * d + x)) / Real.sqrt n) *
          (d + 2 * Real.sqrt (d * x) + 2 * x) ≤ vkb pp n * (2 * S0.card + 3 * x) :=
          mul_le_mul hk hlin hlin0 (le_trans hk0 hk)
      _ = B := rfl
  -- union bound over at most `(j_* + 1) p^{j_*} 2^{s₀}` models
  have hG4 : μ (G4 I)ᶜ ≤ ENNReal.ofReal (3 / n) := by
    have hsub : (G4 I)ᶜ ⊆ ⋃ S ∈ undJ p S0 (js pp S0.card), {D | B < I.WG D S} := by
      intro D hD
      simp only [G4, Set.mem_compl_iff, Set.mem_setOf_eq, not_forall, not_le] at hD
      obtain ⟨S, hS', h⟩ := hD
      exact Set.mem_biUnion hS' h
    refine le_trans (measure_mono hsub) (le_trans (measure_biUnion_finset_le _ _) ?_)
    refine le_trans (sum_le_sum hone) ?_
    rw [sum_const, nsmul_eq_mul, ← ENNReal.ofReal_natCast, ← ENNReal.ofReal_mul (by positivity)]
    apply ENNReal.ofReal_le_ofReal
    have hcard := card_undJ p hp1 S0 (js pp S0.card)
    have hcardR : ((undJ p S0 (js pp S0.card)).card : ℝ) ≤ ((js pp S0.card : ℝ) + 1) * (p : ℝ) ^ js pp S0.card * 2 ^ S0.card := by
      exact_mod_cast hcard
    have hpos : (0 : ℝ) < p := by exact_mod_cast (lt_of_lt_of_le two_pos hS.p_ge)
    have hexp : Real.exp x = (p : ℝ) ^ js pp S0.card * 2 ^ S0.card * ((js pp S0.card : ℝ) + 1) * n := by
      rw [hx]; unfold xG lg
      rw [Real.exp_add, Real.exp_add, Real.exp_add, Real.exp_log (by positivity),
        Real.exp_log (by linarith), Real.exp_nat_mul, Real.exp_nat_mul, Real.exp_log hpos,
        Real.exp_log (by norm_num)]
    rw [Real.exp_neg, hexp]
    have hn0 : (0 : ℝ) < n := by linarith
    have hP : 0 < (p : ℝ) ^ js pp S0.card * 2 ^ S0.card * ((js pp S0.card : ℝ) + 1) * n := by positivity
    calc ((undJ p S0 (js pp S0.card)).card : ℝ) * (3 * ((p : ℝ) ^ js pp S0.card * 2 ^ S0.card * ((js pp S0.card : ℝ) + 1) * n)⁻¹)
        ≤ (((js pp S0.card : ℝ) + 1) * (p : ℝ) ^ js pp S0.card * 2 ^ S0.card) *
            (3 * ((p : ℝ) ^ js pp S0.card * 2 ^ S0.card * ((js pp S0.card : ℝ) + 1) * n)⁻¹) := by
          gcongr
      _ = 3 / n := by field_simp
  calc μ (Gn I)ᶜ = μ (I.Ecalᶜ ∪ (G4 I)ᶜ) := by rw [Gn, Set.compl_inter]
    _ ≤ μ I.Ecalᶜ + μ (G4 I)ᶜ := measure_union_le _ _
    _ ≤ ENNReal.ofReal (9 / n) + ENNReal.ofReal (3 / n) := add_le_add I.prob_Ecal hG4
    _ = ENNReal.ofReal (12 / n) := by
        rw [← ENNReal.ofReal_add (by positivity) (by positivity)]; congr 1; ring

/-! ### Lemma 3.1, consequences on `𝒢_n` -/

section Consequences
variable (hv : pp.Valid) (hS : Stand pp n p S0 m) (I : P1SelAt pp n p S0 m μ bj varw)
include hv hS

/-- **`(F_λ)`** through `ℰ₂(q)` (`W2_RULES.md` §3.9): `λ_min(G_T) ≥ N φ₀²` for every nonempty `T ⊆ S₀ ∪ J`,
`J ∩ S₀ = ∅`, `|J| ≤ j_*`: `cᵀ G_T c ≥ (n/2) Var(wᵀζ) ≥ (n/2) φ² ‖w‖² ≥ (n/4) φ² ‖c‖² ≥ N φ₀² ‖c‖²`. -/
lemma Flam {D : Data n p} (hD : D ∈ I.Ecal) {J : Finset (Fin p)} (hJd : Disjoint J S0)
    (hJ : J.card ≤ js pp S0.card) {T : Finset (Fin p)} (hT : T ⊆ S0 ∪ J) (hTne : T.Nonempty) :
    NN n * φ0 pp ^ 2 ≤ lambdaMin (gram D T) := by
  have hTq : T.card ≤ qw pp n :=
    le_trans (card_le_card hT) (le_trans (card_union_le _ _) (le_trans (by omega) (hS.s_js_le_q hv)))
  obtain ⟨t, ht⟩ := hTne
  haveI : Nonempty {w : T → ℝ // w ≠ 0} :=
    ⟨⟨fun _ => 1, fun h => by have := congrFun h ⟨t, ht⟩; simp at this⟩⟩
  unfold lambdaMin
  apply le_ciInf
  rintro ⟨c, hc⟩
  have hdot : c ⬝ᵥ c = ∑ i, c i ^ 2 := by simp [dotProduct, sq]
  have hcc : 0 < c ⬝ᵥ c := by
    rw [hdot]
    obtain ⟨i, hi⟩ := Function.ne_iff.mp hc
    have hi' : c i ≠ 0 := hi
    have : 0 < c i ^ 2 := lt_of_le_of_ne (sq_nonneg _) (Ne.symm (pow_ne_zero 2 hi'))
    exact lt_of_lt_of_le this (Finset.single_le_sum (f := fun i => c i ^ 2) (fun j _ => sq_nonneg _) (mem_univ i))
  rw [le_div_iff₀ hcc]
  obtain ⟨w, hw0, hwc, hvar⟩ := I.gram_E2 D hD T hTq c
  have hfl := I.floor J hJd hJ w (fun j hj => hw0 j (fun hjT => hj (hT hjT)))
  have hn9 := hS.nII.n_ge hv
  have hφ := hv.φ_pos
  have hsc : 0 ≤ ∑ i, c i ^ 2 := by positivity
  have hN : NN n ≤ n := by unfold NN; linarith
  rw [hdot]
  unfold φ0
  calc NN n * (pp.φ / 2) ^ 2 * ∑ i, c i ^ 2 ≤ (n : ℝ) / 2 * (pp.φ ^ 2 * ((∑ i, c i ^ 2) / 2)) := by
        have : NN n * (pp.φ / 2) ^ 2 * ∑ i, c i ^ 2 = NN n * (pp.φ ^ 2 * ((∑ i, c i ^ 2) / 2)) / 2 := by ring
        rw [this]
        have : 0 ≤ pp.φ ^ 2 * ((∑ i, c i ^ 2) / 2) := by positivity
        have := mul_le_mul_of_nonneg_right hN this
        linarith
    _ ≤ (n : ℝ) / 2 * (pp.φ ^ 2 * ∑ j, w j ^ 2) := by gcongr
    _ ≤ (n : ℝ) / 2 * varw w := by gcongr
    _ ≤ _ := hvar

/-- `(F_λ)` at `J = ∅`, `T = S₀`. -/
lemma Flam_S0 {D : Data n p} (hD : D ∈ I.Ecal) : NN n * φ0 pp ^ 2 ≤ lambdaMin (gram D S0) := by
  have hne : S0.Nonempty := Finset.card_pos.mp (by have := hS.s0_ge; omega)
  exact Flam hv hS I hD (J := ∅) (disjoint_empty_left _) (by simp) (by simp) hne

/-- `(F_λ)` for `S' = S ∪ S₀` and its nonempty subsets, when `|S \ S₀| ≤ j_*`. -/
lemma Flam_union {D : Data n p} (hD : D ∈ I.Ecal) {S : Finset (Fin p)} (hS' : (S \ S0).card ≤ js pp S0.card)
    {T : Finset (Fin p)} (hT : T ⊆ S ∪ S0) (hTne : T.Nonempty) : NN n * φ0 pp ^ 2 ≤ lambdaMin (gram D T) := by
  refine Flam hv hS I hD (J := S \ S0) sdiff_disjoint hS' ?_ hTne
  intro x hx
  rcases mem_union.mp (hT hx) with h | h
  · by_cases h0 : x ∈ S0
    · exact mem_union_left _ h0
    · exact mem_union_right _ (mem_sdiff.mpr ⟨h, h0⟩)
  · exact mem_union_left _ h

lemma eps1_le_NN : 29 * pp.K ^ 2 * Real.sqrt (n * lg n) ≤ NN n * eps1 pp n := by
  have hn9 := hS.nII.n_ge hv
  have hl := hS.lg_pos hv
  have hn0 : (0 : ℝ) < n := by linarith
  have hsq : Real.sqrt (n * lg n) = n * Real.sqrt (lg n / n) := by
    rw [show (n : ℝ) * lg n = n ^ 2 * (lg n / n) by field_simp, Real.sqrt_mul (by positivity),
      Real.sqrt_sq hn0.le]
  rw [hsq]; unfold eps1 NN
  have : 0 ≤ pp.K ^ 2 * Real.sqrt (lg n / n) := by positivity
  nlinarith

lemma eps1_le_dtil : eps1 pp n ≤ dtil pp n := by
  have hCN : 0 ≤ CN pp := by have := hv.one_le_A; unfold CN p1_CN; linarith
  have hl := hS.lg_pos hv
  have hn9 := hS.nII.n_ge hv
  unfold dtil
  have : 0 ≤ 1.5 * CN pp * ((qw pp n : ℝ) + 1) * lg n / n := by positivity
  linarith

/-- **(S2)**, third clause: `‖y_c‖² ≤ 4n(M_E + 1)` and `b ≤ 6 b₀ (M_E + 1)`. -/
lemma S2c {D : Data n p} (hD : D ∈ I.Ecal) :
    I.yc2 D ≤ 4 * n * (ME pp + 1) ∧ I.bb D ≤ 6 * b0 * (ME pp + 1) := by
  have hn9 := hS.nII.n_ge hv
  have hE := I.E1 D hD
  have h1 := eps1_le_NN hv hS
  have h2 := eps1_le_dtil hv hS
  have hdt := hS.nII.dtil_le
  have hNN := hS.nII.NN_pos hv
  have he2 : I.e2 D ≤ 1.5 * NN n := by
    have := (abs_le.mp hE).2
    have : NN n * eps1 pp n ≤ NN n * (1 / 2) := by gcongr; linarith
    linarith
  have hME := hv.ME_nonneg
  have hmu := I.E_mu D hD
  have hyc := I.yc_le D hD
  have hy : I.yc2 D ≤ 4 * n * (ME pp + 1) := by unfold NN at he2; nlinarith
  refine ⟨hy, ?_⟩
  rw [I.bb_eq D hD, div_le_iff₀ hNN]
  have hb0 : (0 : ℝ) < b0 := b0_pos
  have : b0 * I.yc2 D ≤ b0 * (4 * n * (ME pp + 1)) := by gcongr
  unfold NN at hNN ⊢
  have hk : 0 ≤ b0 * (ME pp + 1) := by positivity
  nlinarith [mul_le_mul_of_nonneg_left (show (4 : ℝ) * n ≤ 6 * ((n : ℝ) - 1) by linarith) hk]

/-- **Eq. (3.1)**: `ν (n/(n+1)) η_n ‖y_c‖² / (N/2) ≤ ρ_n`, from `ν ≤ n` and `(S2)`. -/
lemma eq3_1 {D : Data n p} (hD : D ∈ I.Ecal) :
    nuPost n * ((n : ℝ) / (n + 1)) * (eta pp n * I.yc2 D) / (NN n / 2) ≤ rho pp n := by
  have hn9 := hS.nII.n_ge hv
  have hyc := (S2c hv hS I hD).1
  have hy0 := I.yc2_nonneg D hD
  have hNN := hS.nII.NN_pos hv
  have hφ0 : 0 < φ0 pp := by unfold φ0; linarith [hv.φ_pos]
  have hME := hv.ME_nonneg
  have hν : nuPost n ≤ n := by unfold nuPost a0; linarith
  have hν0 : 0 ≤ nuPost n := (nuPost_pos n).le
  have hn0 : (0 : ℝ) < n := by linarith
  have key : nuPost n * ((n : ℝ) / (n + 1)) * (eta pp n * I.yc2 D) / (NN n / 2) =
      2 * nuPost n * n * I.yc2 D / (((n : ℝ) + 1) ^ 2 * NN n ^ 2 * φ0 pp ^ 2) := by
    unfold eta; field_simp <;> ring
  rw [key]
  have hden : 0 < ((n : ℝ) + 1) ^ 2 * NN n ^ 2 * φ0 pp ^ 2 := by positivity
  calc 2 * nuPost n * n * I.yc2 D / (((n : ℝ) + 1) ^ 2 * NN n ^ 2 * φ0 pp ^ 2)
      ≤ 2 * n * n * (4 * n * (ME pp + 1)) / (((n : ℝ) + 1) ^ 2 * NN n ^ 2 * φ0 pp ^ 2) := by
        gcongr
    _ ≤ rho pp n := by
        unfold rho
        rw [div_le_div_iff₀ hden (by positivity)]
        have hc : (n : ℝ) ^ 3 ≤ ((n : ℝ) + 1) ^ 2 * NN n := by unfold NN; nlinarith
        have hpos : 0 ≤ 8 * (ME pp + 1) * NN n * φ0 pp ^ 2 := by positivity
        have : 2 * n * n * (4 * n * (ME pp + 1)) * (NN n * φ0 pp ^ 2) =
            (n : ℝ) ^ 3 * (8 * (ME pp + 1) * NN n * φ0 pp ^ 2) := by ring
        rw [this]
        have : 8 * (ME pp + 1) * (((n : ℝ) + 1) ^ 2 * NN n ^ 2 * φ0 pp ^ 2) =
            (((n : ℝ) + 1) ^ 2 * NN n) * (8 * (ME pp + 1) * NN n * φ0 pp ^ 2) := by ring
        rw [this]
        exact mul_le_mul_of_nonneg_right hc hpos

/-- `2d + 3 x_d ≤ C_A d log n` for `d ≥ 1`. -/
lemma two_xd_le (d : ℕ) (hd : 1 ≤ d) : 2 * (d : ℝ) + 3 * xd pp d p n ≤ CA pp * d * lg n := by
  have hl := hS.nII.lg_ge hv
  have hlp := hS.logp_le hv
  have hd1 : (1 : ℝ) ≤ d := by exact_mod_cast hd
  unfold xd CA p1_CA
  nlinarith [mul_le_mul_of_nonneg_left hlp (by linarith : (0:ℝ) ≤ d),
    mul_le_mul_of_nonneg_left hl (by linarith : (0:ℝ) ≤ d),
    mul_le_mul_of_nonneg_right hd1 (by linarith : (0:ℝ) ≤ lg n)]

/-- The additive term of Lemma PR: `3δ‖W_T‖ + 2δ√n|ε̄| ≤ Δ^s_n` for `T = ∅` or `1 ≤ |T| ≤ q`. -/
lemma PR_add_le {D : Data n p} (hD : D ∈ I.Ecal) (T : Finset (Fin p)) (hT : T.card ≤ qw pp n) :
    3 * del pp n * Real.sqrt (I.WT D T) + 2 * del pp n * Real.sqrt (I.nebar2 D) ≤ Dels pp n := by
  have hl := hS.nII.lg_ge hv
  have hδ := del_nonneg (pp := pp) n
  have hK := hv.one_le_K
  have hCA := hv.CA_pos
  have hvk2 := hS.nII.vkb_le_two hv
  have hW : Real.sqrt (I.WT D T) ≤ Real.sqrt (2 * CA pp * qw pp n * lg n) := by
    apply Real.sqrt_le_sqrt
    rcases Nat.eq_zero_or_pos T.card with h0 | h0
    · rw [Finset.card_eq_zero.mp h0, I.WT_empty]; positivity
    · have h1 := I.S_T D hD T h0 hT
      have h2 := two_xd_le hv hS T.card h0
      have hq : (T.card : ℝ) ≤ qw pp n := by exact_mod_cast hT
      have h3 : CA pp * T.card * lg n ≤ CA pp * qw pp n * lg n := by gcongr
      have hx0 : 0 ≤ 2 * (T.card : ℝ) + 3 * xd pp T.card p n := by
        have := hS.logp_pos hv; unfold xd; positivity
      have := one_le_vkb hv n
      calc I.WT D T ≤ vkb pp n * (2 * T.card + 3 * xd pp T.card p n) := h1
        _ ≤ 2 * (CA pp * qw pp n * lg n) := by
            apply mul_le_mul hvk2 (le_trans h2 h3) hx0 (by norm_num)
        _ = _ := by ring
  have hE : Real.sqrt (I.nebar2 D) ≤ Real.sqrt 2 * pp.K * Real.sqrt (lg n) := by
    rw [← Real.sqrt_sq (by linarith : (0 : ℝ) ≤ pp.K), ← Real.sqrt_mul (by norm_num), ← Real.sqrt_mul (by positivity)]
    apply Real.sqrt_le_sqrt; have := I.N1 D hD; nlinarith
  have hs2 : Real.sqrt 2 ≤ 1.5 := by
    rw [Real.sqrt_le_left (by norm_num)]; norm_num
  unfold Dels
  have hsl : 0 ≤ Real.sqrt (lg n) := Real.sqrt_nonneg _
  have : 2 * del pp n * Real.sqrt (I.nebar2 D) ≤ del pp n * (3 * pp.K * Real.sqrt (lg n)) := by
    have : 2 * Real.sqrt (I.nebar2 D) ≤ 3 * pp.K * Real.sqrt (lg n) := by
      nlinarith [mul_le_mul_of_nonneg_right hs2 (by positivity : (0:ℝ) ≤ pp.K * Real.sqrt (lg n))]
    nlinarith
  have : 3 * del pp n * Real.sqrt (I.WT D T) ≤ del pp n * (3 * Real.sqrt (2 * CA pp * qw pp n * lg n)) := by
    nlinarith
  linarith

/-- **(S4)**: `‖W_J‖² ≤ ϰ̄_n τ_j` and `χ²_J ≤ (1 + 5δ_n)‖W_J‖² + j ω^s_n` for `1 ≤ |J| = j ≤ j̄`. -/
lemma S4 {D : Data n p} (hD : D ∈ I.Ecal) {J : Finset (Fin p)} (hJ : J ∈ supJ p S0 m 0) :
    I.WJ D J ≤ vkb pp n * tau pp J.card n ∧
      I.chi2 D J ≤ (1 + 5 * del pp n) * I.WJ D J + J.card * oms pp n := by
  obtain ⟨hJd, hJ1, hJm⟩ := mem_supJ.mp hJ
  have hl := hS.nII.lg_ge hv
  have hvk1 := one_le_vkb hv n
  have hvk2 := hS.nII.vkb_le_two hv
  have hCA := hv.CA_pos
  have hδ := del_nonneg (pp := pp) n
  have hδ8 := hS.nII.del_le
  have hW := I.S_J D hD J hJ
  have hx := two_xd_le hv hS J.card hJ1
  have hWJ0 := I.WJ_nonneg D hD J
  have ha : I.WJ D J ≤ vkb pp n * tau pp J.card n := by
    unfold tau; calc I.WJ D J ≤ _ := hW
      _ ≤ vkb pp n * (CA pp * J.card * lg n) := by gcongr
  refine ⟨ha, ?_⟩
  have hS0q : S0.card ≤ qw pp n := le_trans (Nat.le_add_right _ _) (hS.s_js_le_q hv)
  have hadd := PR_add_le hv hS I hD S0 hS0q
  have hPR := I.PR_J D hD J hJ
  set a := Real.sqrt (I.WJ D J) with ha_def
  set Δ := Dels pp n with hΔd
  have ha0 : 0 ≤ a := Real.sqrt_nonneg _
  have hΔ0 := Dels_nonneg hv n
  have hΔ0' : 0 ≤ Δ := hΔ0
  have hsum0 : 0 ≤ a + 3 * del pp n * Real.sqrt (I.WT D S0) + 2 * del pp n * Real.sqrt (I.nebar2 D) := by
    positivity
  have h1 : I.chi2 D J ≤ (1 + 5 * del pp n) * (a + Δ) ^ 2 := by
    refine le_trans hPR ?_
    have hle : a + 3 * del pp n * Real.sqrt (I.WT D S0) + 2 * del pp n * Real.sqrt (I.nebar2 D) ≤ a + Δ := by
      linarith
    exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hsum0 hle 2) (by linarith)
  have hasq : a ^ 2 = I.WJ D J := Real.sq_sqrt hWJ0
  have hj1 : (1 : ℝ) ≤ J.card := by exact_mod_cast hJ1
  have haj : a ≤ Real.sqrt (J.card : ℝ) * Real.sqrt (2 * CA pp * lg n) := by
    rw [ha_def, ← Real.sqrt_mul (by positivity)]
    apply Real.sqrt_le_sqrt
    unfold tau at ha
    nlinarith [mul_le_mul_of_nonneg_right hvk2 (by positivity : (0:ℝ) ≤ CA pp * J.card * lg n)]
  have hsj : Real.sqrt (J.card : ℝ) ≤ J.card := sqrt_le_self_of_one_le hj1
  have hsq0 : 0 ≤ Real.sqrt (2 * CA pp * lg n) := Real.sqrt_nonneg _
  have haj' : a ≤ J.card * Real.sqrt (2 * CA pp * lg n) :=
    le_trans haj (mul_le_mul_of_nonneg_right hsj hsq0)
  unfold oms
  rw [← hΔd]
  have h5 : 1 + 5 * del pp n ≤ 2 := by linarith
  have : (1 + 5 * del pp n) * (a + Δ) ^ 2 = (1 + 5 * del pp n) * a ^ 2 + (1 + 5 * del pp n) * (2 * a * Δ + Δ ^ 2) := by ring
  have h2 : (1 + 5 * del pp n) * (2 * a * Δ + Δ ^ 2) ≤ 2 * (2 * a * Δ + Δ ^ 2) := by
    have : 0 ≤ 2 * a * Δ + Δ ^ 2 := by positivity
    nlinarith
  have h3 : 2 * (2 * a * Δ + Δ ^ 2) ≤ J.card * (2 * (2 * Real.sqrt (2 * CA pp * lg n) * Δ + Δ ^ 2)) := by
    have : a * Δ ≤ J.card * Real.sqrt (2 * CA pp * lg n) * Δ := mul_le_mul_of_nonneg_right haj' hΔ0'
    have : Δ ^ 2 ≤ J.card * Δ ^ 2 := by nlinarith [sq_nonneg Δ]
    nlinarith
  rw [hasq] at this
  linarith

/-- **(S5)**: `N_S ≤ ϰ (1 + ι_n) C_* log n` for every underfitting `S` with `|J'(S)| ≤ j_*`, on `𝒢_n`. -/
lemma S5 {D : Data n p} (hD : D ∈ Gn I) {S : Finset (Fin p)} (hSu : S ∈ undJ p S0 (js pp S0.card)) :
    I.NS D S ≤ pp.vk * (1 + iota pp S0.card n) * Cst pp S0.card * lg n := by
  have hE := hD.1
  have hG := hD.2 S hSu
  have hl := hS.lg_pos hv
  have hδ := del_nonneg (pp := pp) n
  have hvk1 := one_le_vkb hv n
  have hvk := hv.one_le_vk
  have hC := Cst_pos hv S0.card
  obtain ⟨_, hSj⟩ := mem_undJ.mp hSu
  have hSq : S.card ≤ qw pp n := by
    have : S.card ≤ (S \ S0).card + S0.card := by
      calc S.card ≤ (S \ S0 ∪ S0).card := card_le_card (by intro x hx; by_cases h : x ∈ S0 <;> simp [hx, h])
        _ ≤ _ := card_union_le _ _
    have := hS.s_js_le_q hv; omega
  have hadd := PR_add_le hv hS I hE S hSq
  have hPR := I.PR_S D hE S hSu
  have hWG0 := I.WG_nonneg D hE S
  have hWG : I.WG D S ≤ vkb pp n * (Cst pp S0.card * lg n) := by
    have := hS.two_s0_xG hv
    calc I.WG D S ≤ _ := hG
      _ ≤ _ := by gcongr
  set u := Real.sqrt (Cst pp S0.card * lg n) with hu
  set v := Real.sqrt (vkb pp n) with hvv
  set Δ := Dels pp n
  have hu0 : 0 < u := Real.sqrt_pos.mpr (by positivity)
  have hv1 : 1 ≤ v := by rw [hvv, Real.le_sqrt (by norm_num) (by linarith)]; simpa using hvk1
  have hΔ0 := Dels_nonneg hv n
  have hsW : Real.sqrt (I.WG D S) ≤ v * u := by
    rw [hvv, hu, ← Real.sqrt_mul (by linarith)]; exact Real.sqrt_le_sqrt hWG
  have h1 : I.NS D S ≤ (1 + 5 * del pp n) * (v * u + v * Δ) ^ 2 := by
    refine le_trans hPR ?_
    have h0 : 0 ≤ Real.sqrt (I.WG D S) + 3 * del pp n * Real.sqrt (I.WT D S) + 2 * del pp n * Real.sqrt (I.nebar2 D) := by
      positivity
    have hΔ0' : 0 ≤ Δ := hΔ0
    have hΔv : Δ ≤ v * Δ := le_mul_of_one_le_left hΔ0' hv1
    have hle : Real.sqrt (I.WG D S) + 3 * del pp n * Real.sqrt (I.WT D S) + 2 * del pp n * Real.sqrt (I.nebar2 D)
        ≤ v * u + v * Δ := by linarith
    exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ h0 hle 2) (by linarith)
  have hv2 : v ^ 2 = vkb pp n := Real.sq_sqrt (by linarith)
  have hu2 : u ^ 2 = Cst pp S0.card * lg n := Real.sq_sqrt (by positivity)
  have hu0' : u ≠ 0 := hu0.ne'
  have hvk0 : pp.vk ≠ 0 := by linarith
  have hfin : (1 + 5 * del pp n) * (v * u + v * Δ) ^ 2 = pp.vk * (1 + iota pp S0.card n) * Cst pp S0.card * lg n := by
    unfold iota
    rw [← hu]
    have : (v * u + v * Δ) ^ 2 = v ^ 2 * u ^ 2 * (1 + Δ / u) ^ 2 := by field_simp
    rw [this, hv2, hu2]
    field_simp
    ring
  linarith

/-- The sample signal set `J^samp_n = {j ∈ S₀ : θ*_j² ≥ c log n/(n φ₀²)}`. -/
def Jsamp (D : Data n p) : Finset (Fin p) :=
  S0.filter fun j => cc pp * lg n / (n * φ0 pp ^ 2) ≤ I.th2 D j

omit hS in
/-- **(S6)**: `J_n ⊆ J^samp_n` (for any `J_n ⊆ S₀` with `φ b_j ≥ C_β t_{n,p}` on `J_n`). -/
lemma S6 (hn : 3 ≤ n) (hp : 1 ≤ p) {D : Data n p} (hD : D ∈ I.Ecal) {Jn : Finset (Fin p)} (hJn : Jn ⊆ S0)
    (hsel : ∀ j ∈ Jn, pp.Cβ * tNp n p ≤ pp.φ * bj j) : Jn ⊆ Jsamp I D := by
  intro j hj
  unfold Jsamp
  rw [mem_filter]
  refine ⟨hJn hj, ?_⟩
  have hsel' := hsel j hj
  have hn0 : (3 : ℝ) ≤ n := by exact_mod_cast hn
  have hl : 0 < lg n := by unfold lg; exact Real.log_pos (by linarith)
  have hφ := hv.φ_pos
  have hCβ : 0 ≤ pp.Cβ := by
    have := hv.Csel_lt
    have : 0 ≤ p1_CselKappa pp.s pp.A pp.vk := by unfold p1_CselKappa; positivity
    linarith
  have hlogp : lg n / 2 ≤ Real.log ((p : ℝ) * Real.sqrt n) := by
    have hp' : (1 : ℝ) ≤ p := by exact_mod_cast hp
    rw [Real.log_mul (by positivity) (by positivity), Real.log_sqrt (by linarith)]
    have := Real.log_nonneg hp'; unfold lg; linarith
  have ht : tNp n p ^ 2 = Real.log ((p : ℝ) * Real.sqrt n) / n := by
    unfold tNp
    rw [Real.sq_sqrt (div_nonneg (by linarith : (0:ℝ) ≤ Real.log ((p : ℝ) * Real.sqrt n)) (Nat.cast_nonneg n))]
  have ht0 : 0 ≤ tNp n p := Real.sqrt_nonneg _
  have hsq : pp.Cβ ^ 2 * tNp n p ^ 2 ≤ pp.φ ^ 2 * bj j ^ 2 := by
    have h0 : 0 ≤ pp.Cβ * tNp n p := by positivity
    have := mul_le_mul hsel' hsel' h0 (le_trans h0 hsel')
    nlinarith
  have hth := I.th2_ge D hD j
  rw [div_le_iff₀ (by unfold φ0; positivity)]
  unfold cc φ0
  rw [ht] at hsq
  have hn0' : (0 : ℝ) < n := by linarith
  have h1 : pp.Cβ ^ 2 * (lg n / 2) / n ≤ pp.φ ^ 2 * bj j ^ 2 := by
    calc pp.Cβ ^ 2 * (lg n / 2) / n ≤ pp.Cβ ^ 2 * (Real.log ((p : ℝ) * Real.sqrt n) / n) := by
          rw [mul_div_assoc]; gcongr
      _ ≤ _ := hsq
  rw [div_le_iff₀ hn0'] at h1
  have hm := mul_le_mul_of_nonneg_right hth (by positivity : (0:ℝ) ≤ (n : ℝ) * (pp.φ / 2) ^ 2)
  nlinarith

end Consequences

/-! ## §3.3 Supersets: Lemma 3.2 -/

/-- The summand of `Υ_n^{>j₁}`: `a_j e^{‖W_J‖²/2} 1{‖W_J‖² ≤ ϰ̄_n τ_j}`. -/
def upsTerm (I : P1SelAt pp n p S0 m μ bj varw) (D : Data n p) (J : Finset (Fin p)) : ℝ :=
  if I.WJ D J ≤ vkb pp n * tau pp J.card n then aj pp I.wt S0.card J.card n * Real.exp (I.WJ D J / 2) else 0

/-- `Υ_n^{>j₁} := ∑_{j₁ < |J| ≤ j̄} a_j e^{‖W_J‖²/2} 1{‖W_J‖² ≤ ϰ̄_n τ_j}`. -/
def Ups (I : P1SelAt pp n p S0 m μ bj varw) (j1 : ℕ) (D : Data n p) : ℝ :=
  ∑ J ∈ supJ p S0 m j1, upsTerm I D J

lemma aj_nonneg (I : P1SelAt pp n p S0 m μ bj varw) (hv : pp.Valid) (j : ℕ) :
    0 ≤ aj pp I.wt S0.card j n := by
  have := I.wt_pos (S0.card + j); have := I.wt_pos S0.card; have := hv.cD_pos
  unfold aj; positivity

lemma upsTerm_nonneg (I : P1SelAt pp n p S0 m μ bj varw) (hv : pp.Valid) (D : Data n p) (J : Finset (Fin p)) :
    0 ≤ upsTerm I D J := by
  unfold upsTerm; split_ifs
  · exact mul_nonneg (aj_nonneg I hv _) (Real.exp_pos _).le
  · exact le_refl 0

lemma Ups_nonneg (I : P1SelAt pp n p S0 m μ bj varw) (hv : pp.Valid) (j1 : ℕ) (D : Data n p) :
    0 ≤ Ups I j1 D := sum_nonneg fun J _ => upsTerm_nonneg I hv D J

set_option maxHeartbeats 800000 in
/-- **Lemma 3.2 (one superset).** On `𝒢_n`, for `1 ≤ |J| = j ≤ j̄`:
`BF_J = ℓ(S₀ ∪ J)/ℓ(S₀) ≤ a_j e^{‖W_J‖²/2} 1{‖W_J‖² ≤ ϰ̄_n τ_j}`. -/
lemma lem3_2 (hv : pp.Valid) (hS : Stand pp n p S0 m) (I : P1SelAt pp n p S0 m μ bj varw)
    {D : Data n p} (hD : D ∈ Gn I) {J : Finset (Fin p)} (hJ : J ∈ supJ p S0 m 0) :
    I.ell D (S0 ∪ J) / I.ell D S0 ≤ upsTerm I D J := by
  have hE := hD.1
  obtain ⟨hJd, hJ1, hJm⟩ := mem_supJ.mp hJ
  obtain ⟨hS4a, hS4b⟩ := S4 hv hS I hE hJ
  unfold upsTerm; rw [if_pos hS4a]
  have hn9 := hS.nII.n_ge hv
  have hn0 : (0 : ℝ) < n := by linarith
  have hNN := hS.nII.NN_pos hv
  have hcard : (S0 ∪ J).card = S0.card + J.card := card_union_of_disjoint hJd.symm
  have hSJq : (S0 ∪ J).card ≤ qw pp n := by rw [hcard]; exact hS.card_le_q hv _ hJm
  -- denominators
  have hb := I.bb_pos D hE
  have hdt := hS.nII.dtil_le
  have hX : NN n * (1 - dtil pp n) ≤ 2 * I.bb D + I.QS D (S0 ∪ J) := by
    have := I.E3 D hE (S0 ∪ J) subset_union_left hSJq; linarith
  have hX0 : 0 < 2 * I.bb D + I.QS D (S0 ∪ J) := by
    have : 0 < NN n * (1 - dtil pp n) := by apply mul_pos hNN; linarith
    linarith
  have hY0 : 0 < 2 * I.bb D + I.QS D S0 := by have := I.QS_nonneg D hE S0; linarith
  set X := 2 * I.bb D + I.QS D (S0 ∪ J) with hXd
  set Y := 2 * I.bb D + I.QS D S0 with hYd
  set j : ℝ := (J.card : ℝ) with hj
  have hj1 : (1 : ℝ) ≤ j := by rw [hj]; exact_mod_cast hJ1
  -- the determinant factor, by (DG)
  have hcD := hv.cD_pos
  have hcDn : 0 < cD pp * ((n : ℝ) + 1) := by positivity
  have hDS0 := I.DS_pos D hE S0
  have hDSJ := I.DS_pos D hE (S0 ∪ J)
  have hdet : j * Real.log (cD pp * ((n : ℝ) + 1)) ≤ Real.log (I.DS D (S0 ∪ J)) - Real.log (I.DS D S0) := by
    have h := I.DG D hE S0 J hJd.symm hSJq
    have h2 := Real.log_le_log (by positivity) h
    rw [Real.log_pow, Real.log_div hDSJ.ne' hDS0.ne'] at h2
    rw [hj]; linarith
  -- the residual factor: `ν log(Y/X) ≤ ‖W_J‖²/2 + ρ_n + j ε^♭_n`
  have hg : 0 < NN n * φ0 pp ^ 2 := by have := hv.φ_pos; unfold φ0; positivity
  have hφ0 : 0 < φ0 pp := by unfold φ0; linarith [hv.φ_pos]
  have hD10 := I.D10 D hE J hJ (NN n * φ0 pp ^ 2) hg (Flam_S0 hv hS I hE)
  have hchi0 := I.chi2_nonneg D hE J
  have hyc0 := I.yc2_nonneg D hE
  have heta : I.yc2 D / (((n : ℝ) + 1) * (NN n * φ0 pp ^ 2)) = eta pp n * I.yc2 D := by
    unfold eta; field_simp <;> ring
  rw [heta] at hD10
  set M := (n : ℝ) / (n + 1) * (I.chi2 D J + eta pp n * I.yc2 D) with hM
  have hη0 : 0 ≤ eta pp n := by unfold eta; positivity
  have hM0 : 0 ≤ M := by rw [hM]; positivity
  have hν0 := nuPost_pos n
  have hlogYX : Real.log Y - Real.log X ≤ M / (NN n * (1 - dtil pp n)) := by
    rw [← Real.log_div hY0.ne' hX0.ne']
    have h1 := Real.log_le_sub_one_of_pos (div_pos hY0 hX0)
    have h2 : Y / X - 1 = (I.QS D S0 - I.QS D (S0 ∪ J)) / X := by
      rw [div_sub_one hX0.ne', hYd, hXd]; ring
    have h3 : (I.QS D S0 - I.QS D (S0 ∪ J)) / X ≤ M / X := by
      apply div_le_div_of_nonneg_right _ hX0.le; rw [hM]; exact hD10
    have h4 : M / X ≤ M / (NN n * (1 - dtil pp n)) := by
      apply div_le_div_of_nonneg_left hM0 (by apply mul_pos hNN; linarith) hX
    linarith
  have hυ : nuPost n * ((n : ℝ) / (n + 1)) / NN n / (1 - dtil pp n) = ups pp n / 2 := by
    unfold ups nuPost a0 NN
    have : (n : ℝ) ^ 2 - 1 ≠ 0 := by nlinarith
    have : (n : ℝ) - 1 ≠ 0 := by linarith
    have : 1 - dtil pp n ≠ 0 := by linarith
    field_simp <;> ring
  have hρ := eq3_1 hv hS I hE
  have hrest : nuPost n * ((n : ℝ) / (n + 1)) * (eta pp n * I.yc2 D) / (NN n * (1 - dtil pp n)) ≤ rho pp n := by
    refine le_trans ?_ hρ
    apply div_le_div_of_nonneg_left (by positivity) (by positivity)
    nlinarith
  have hνM : nuPost n * (M / (NN n * (1 - dtil pp n))) =
      ups pp n / 2 * I.chi2 D J + nuPost n * ((n : ℝ) / (n + 1)) * (eta pp n * I.yc2 D) / (NN n * (1 - dtil pp n)) := by
    rw [← hυ, hM]
    have : 1 - dtil pp n ≠ 0 := by linarith
    field_simp <;> ring
  obtain ⟨hu1, _⟩ := ups_bounds hv (by linarith) hdt
  obtain ⟨he0, _⟩ := epr_bounds hv (by linarith) hdt hS.nII.del_le
  have hW0 := I.WJ_nonneg D hE J
  have hchi : ups pp n / 2 * I.chi2 D J ≤ I.WJ D J / 2 + j * efl pp n := by
    have h1 : ups pp n / 2 * I.chi2 D J ≤ ups pp n / 2 * ((1 + 5 * del pp n) * I.WJ D J + j * oms pp n) := by
      gcongr
    have h2 : ups pp n * (1 + 5 * del pp n) = 1 + epr pp n := by unfold epr; ring
    have h2' : ups pp n * (1 + 5 * del pp n) * I.WJ D J = (1 + epr pp n) * I.WJ D J := by rw [h2]
    have h3 : epr pp n * I.WJ D J ≤ epr pp n * (vkb pp n * (CA pp * j * lg n)) := by
      gcongr; unfold tau at hS4a; rw [hj]; exact hS4a
    unfold efl
    linarith [h1, h2', h3]
  have hres : nuPost n * (Real.log Y - Real.log X) ≤ I.WJ D J / 2 + rho pp n + j * efl pp n := by
    have := mul_le_mul_of_nonneg_left hlogYX hν0.le
    rw [hνM] at this
    linarith
  -- assemble
  have hell0 := I.ell_pos D hE S0
  rw [div_le_iff₀ hell0, I.ell_def D hE (S0 ∪ J), I.ell_def D hE S0, hcard]
  unfold aj
  rw [Real.rpow_def_of_pos hDSJ, Real.rpow_def_of_pos hX0, Real.rpow_def_of_pos hDS0, Real.rpow_def_of_pos hY0,
    Real.rpow_def_of_pos hcDn]
  have hw1 := I.wt_pos (S0.card + J.card)
  have hw0 := I.wt_pos S0.card
  have hL : I.wt (S0.card + J.card) * Real.exp (Real.log (I.DS D (S0 ∪ J)) * -(1 / 2)) * Real.exp (Real.log X * -nuPost n)
      = I.wt (S0.card + J.card) * Real.exp (Real.log (I.DS D (S0 ∪ J)) * -(1 / 2) + Real.log X * -nuPost n) := by
    rw [Real.exp_add]; ring
  have hR : I.wt (S0.card + J.card) / I.wt S0.card * Real.exp (Real.log (cD pp * ((n : ℝ) + 1)) * (-(J.card : ℝ) / 2))
      * Real.exp (rho pp n + J.card * efl pp n) * Real.exp (I.WJ D J / 2)
      * (I.wt S0.card * Real.exp (Real.log (I.DS D S0) * -(1 / 2)) * Real.exp (Real.log Y * -nuPost n))
      = I.wt (S0.card + J.card) * Real.exp (Real.log (cD pp * ((n : ℝ) + 1)) * (-(J.card : ℝ) / 2)
          + (rho pp n + J.card * efl pp n) + I.WJ D J / 2 + Real.log (I.DS D S0) * -(1 / 2)
          + Real.log Y * -nuPost n) := by
    simp only [Real.exp_add]; field_simp <;> ring
  rw [hL, hR]
  apply mul_le_mul_of_nonneg_left _ hw1.le
  apply Real.exp_le_exp.mpr
  rw [← hj]
  nlinarith

/-! ## §3.3 Lemma 3.3 -/

lemma rpow_add_le_add_rpow' {a b l : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (h0 : 0 ≤ l) (h1 : l ≤ 1) :
    (a + b) ^ l ≤ a ^ l + b ^ l :=
  Real.rpow_add_le_add_rpow ha hb h0 h1

/-- `(∑ a_i)^λ ≤ ∑ a_i^λ` for `0 < λ ≤ 1`, `a_i ≥ 0`. -/
lemma rpow_sum_le {ι : Type*} (s : Finset ι) (f : ι → ℝ) (hf : ∀ i ∈ s, 0 ≤ f i) {l : ℝ} (h0 : 0 < l)
    (h1 : l ≤ 1) : (∑ i ∈ s, f i) ^ l ≤ ∑ i ∈ s, f i ^ l := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [Real.zero_rpow h0.ne']
  | @insert a s ha ih =>
    rw [sum_insert ha, sum_insert ha]
    have hfa := hf a (mem_insert_self a s)
    have hs : ∀ i ∈ s, 0 ≤ f i := fun i hi => hf i (mem_insert_of_mem hi)
    calc (f a + ∑ i ∈ s, f i) ^ l ≤ f a ^ l + (∑ i ∈ s, f i) ^ l :=
          rpow_add_le_add_rpow' hfa (sum_nonneg hs) h0.le h1
      _ ≤ _ := by gcongr; exact ih hs

/-- The per-size bound of Lemma 3.3(a): with `X = C(p - s₀, j)` and (D3),
`X a_j^λ ((log n)^{j/2} + 1) ≤ 4 e^{λρ} (j+1)^{s₀} q^j`. -/
lemma term_bound {X r c lg P ρ ε l : ℝ} {j s0 : ℕ} (hX1 : 1 ≤ X) (hXP : X ≤ P ^ j) (hP : 1 ≤ P) (hr : 0 < r)
    (hD3 : X * r ≤ 2 * ((j : ℝ) + 1) ^ s0 * (2 : ℝ) ^ (-(j : ℤ))) (hc : 0 < c) (hlg : 1 ≤ lg)
    (h0 : 0 < l) (h1 : l ≤ 1) :
    X * (r * c ^ (-(j : ℝ) / 2) * Real.exp (ρ + j * ε)) ^ l * (lg ^ ((j : ℝ) / 2) + 1)
      ≤ 4 * Real.exp (l * ρ) * ((j : ℝ) + 1) ^ s0 *
        ((2 : ℝ) ^ (-l) * P ^ (1 - l) * c ^ (-l / 2) * Real.exp (l * ε) * Real.sqrt lg) ^ j := by
  have hX0 : 0 < X := by linarith
  have hP0 : 0 < P := by linarith
  have hl0 : 0 < lg := by linarith
  have hj1 : (0 : ℝ) < (j : ℝ) + 1 := by positivity
  have hA : 0 < r * c ^ (-(j : ℝ) / 2) * Real.exp (ρ + j * ε) := by positivity
  have hB : 0 < lg ^ ((j : ℝ) / 2) + 1 := by positivity
  have hQ : 0 < (2 : ℝ) ^ (-l) * P ^ (1 - l) * c ^ (-l / 2) * Real.exp (l * ε) * Real.sqrt lg := by
    have : 0 < Real.sqrt lg := Real.sqrt_pos.mpr hl0
    positivity
  rw [← Real.log_le_log_iff (by positivity) (by positivity)]
  have hlogB : Real.log (lg ^ ((j : ℝ) / 2) + 1) ≤ Real.log 2 + (j : ℝ) / 2 * Real.log lg := by
    have h1' : 1 ≤ lg ^ ((j : ℝ) / 2) := Real.one_le_rpow hlg (by positivity)
    have : lg ^ ((j : ℝ) / 2) + 1 ≤ 2 * lg ^ ((j : ℝ) / 2) := by linarith
    calc Real.log (lg ^ ((j : ℝ) / 2) + 1) ≤ Real.log (2 * lg ^ ((j : ℝ) / 2)) := Real.log_le_log hB this
      _ = _ := by rw [Real.log_mul (by norm_num) (by positivity), Real.log_rpow hl0]
  have hD3' : Real.log X + Real.log r ≤ Real.log 2 + s0 * Real.log ((j : ℝ) + 1) - j * Real.log 2 := by
    have h := Real.log_le_log (by positivity) hD3
    rw [Real.log_mul hX0.ne' hr.ne', Real.log_mul (by positivity) (by positivity), Real.log_mul (by norm_num) (by positivity),
      Real.log_pow, Real.log_zpow] at h
    push_cast at h; linarith
  have hXP' : Real.log X ≤ j * Real.log P := by
    have h := Real.log_le_log hX0 hXP; rwa [Real.log_pow] at h
  have hlogA : Real.log (r * c ^ (-(j : ℝ) / 2) * Real.exp (ρ + j * ε)) =
      Real.log r + (-(j : ℝ) / 2) * Real.log c + (ρ + j * ε) := by
    rw [Real.log_mul (by positivity) (by positivity), Real.log_mul hr.ne' (by positivity), Real.log_rpow hc,
      Real.log_exp]
  have hlogQ : Real.log ((2 : ℝ) ^ (-l) * P ^ (1 - l) * c ^ (-l / 2) * Real.exp (l * ε) * Real.sqrt lg) =
      -l * Real.log 2 + (1 - l) * Real.log P + (-l / 2) * Real.log c + l * ε + Real.log lg / 2 := by
    have : 0 < Real.sqrt lg := Real.sqrt_pos.mpr hl0
    rw [Real.log_mul (by positivity) this.ne', Real.log_mul (by positivity) (by positivity),
      Real.log_mul (by positivity) (by positivity), Real.log_mul (by positivity) (by positivity),
      Real.log_rpow (by norm_num), Real.log_rpow hP0, Real.log_rpow hc, Real.log_exp, Real.log_sqrt hl0.le]
  rw [Real.log_mul (by positivity) hB.ne', Real.log_mul hX0.ne' (by positivity), Real.log_rpow hA, hlogA,
    Real.log_mul (by positivity) (by positivity), Real.log_mul (by positivity) (by positivity),
    Real.log_mul (by norm_num) (by positivity), Real.log_exp, Real.log_pow, Real.log_pow, hlogQ]
  have h4 : Real.log 4 = 2 * Real.log 2 := by
    rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.log_pow]; norm_num
  rw [h4]
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hlj : 0 ≤ Real.log ((j : ℝ) + 1) := Real.log_nonneg (by linarith [(Nat.cast_nonneg j : (0:ℝ) ≤ j)])
  have k1 : l * (Real.log X + Real.log r) ≤ l * (Real.log 2 + s0 * Real.log ((j : ℝ) + 1) - j * Real.log 2) :=
    mul_le_mul_of_nonneg_left hD3' h0.le
  have k2 : (1 - l) * Real.log X ≤ (1 - l) * (j * Real.log P) := mul_le_mul_of_nonneg_left hXP' (by linarith)
  have k3 : 0 ≤ (1 - l) * Real.log 2 := mul_nonneg (by linarith) hl2.le
  have k4 : 0 ≤ (1 - l) * (s0 * Real.log ((j : ℝ) + 1)) := mul_nonneg (by linarith) (by positivity)
  nlinarith

/-- `log r_{n,ϰ} = (ϰ - 1) log p + (ϰ/2) log log n - (1/2) log n`. -/
lemma log_rN {n p : ℕ} (vk : ℝ) (hn : 1 < lg n) (hp : 1 ≤ p) :
    Real.log (rNKappa n p vk) = (vk - 1) * Real.log p + vk / 2 * Real.log (lg n) - lg n / 2 := by
  have hl0 : 0 < lg n := by linarith
  have hn0 : (0 : ℝ) < n := by
    by_contra h; push_neg at h
    have : (n : ℝ) = 0 := le_antisymm h (Nat.cast_nonneg n)
    unfold lg at hn; rw [this, Real.log_zero] at hn; linarith
  have hp0 : (0 : ℝ) < p := by exact_mod_cast hp
  unfold rNKappa
  have hx : 0 < Real.log n ^ vk / n := by
    have : 0 < Real.log n := hl0
    positivity
  rw [Real.log_mul (by positivity) (Real.sqrt_pos.mpr hx).ne', Real.log_rpow hp0, Real.log_sqrt hx.le,
    Real.log_div (by positivity) hn0.ne', Real.log_rpow (show (0 : ℝ) < Real.log n from hl0)]
  unfold lg; ring

lemma rN_pos {n p : ℕ} (vk : ℝ) (hn : 1 < lg n) (hp : 1 ≤ p) : 0 < rNKappa n p vk := by
  have hl0 : 0 < lg n := by linarith
  have hn0 : (0 : ℝ) < n := by
    by_contra h; push_neg at h
    have : (n : ℝ) = 0 := le_antisymm h (Nat.cast_nonneg n)
    unfold lg at hn; rw [this, Real.log_zero] at hn; linarith
  have hp0 : (0 : ℝ) < p := by exact_mod_cast hp
  unfold rNKappa
  have : 0 < Real.log n := hl0
  have : 0 < Real.log n ^ vk / n := by positivity
  exact mul_pos (Real.rpow_pos_of_pos hp0 _) (Real.sqrt_pos.mpr this)

lemma log_le_div_e {x : ℝ} (hx : 0 < x) : Real.log x ≤ x / Real.exp 1 := by
  have he := Real.exp_pos 1
  have h := Real.log_le_sub_one_of_pos (show 0 < x / Real.exp 1 by positivity)
  rw [Real.log_div hx.ne' he.ne', Real.log_exp] at h
  linarith

section Lem33
variable (hv : pp.Valid) (hS : Stand pp n p S0 m)
include hv hS

lemma qn_pos : 0 < qn pp p n := by
  have hp0 : (0 : ℝ) < p := by exact_mod_cast (lt_of_lt_of_le two_pos hS.p_ge)
  have := hv.cD_pos
  have hl := hS.lg_pos hv
  unfold qn; have : 0 < Real.sqrt (lg n) := Real.sqrt_pos.mpr hl
  positivity

lemma log_qn : Real.log (qn pp p n) = -lam pp n * Real.log 2 + (1 - lam pp n) * Real.log p
    + (-lam pp n / 2) * Real.log (cD pp * ((n : ℝ) + 1)) + lam pp n * efl pp n + Real.log (lg n) / 2 := by
  have hp0 : (0 : ℝ) < p := by exact_mod_cast (lt_of_lt_of_le two_pos hS.p_ge)
  have hcD := hv.cD_pos
  have hl := hS.lg_pos hv
  have hs : 0 < Real.sqrt (lg n) := Real.sqrt_pos.mpr hl
  unfold qn
  rw [Real.log_mul (by positivity) hs.ne', Real.log_mul (by positivity) (by positivity),
    Real.log_mul (by positivity) (by positivity), Real.log_mul (by positivity) (by positivity),
    Real.log_rpow (by norm_num), Real.log_rpow hp0, Real.log_rpow (by positivity), Real.log_exp,
    Real.log_sqrt hl.le]

lemma log_Cq : Real.log (Cq pp) = -(1 / 2) * Real.log (cD pp) + (4 * pp.A * pp.vk + 1) := by
  have hcD := hv.cD_pos
  unfold Cq p1_CqSel
  rw [Real.log_mul (by unfold cD at hcD; positivity) (Real.exp_pos _).ne', Real.log_rpow (by unfold cD at hcD; exact hcD),
    Real.log_exp]
  unfold cD; ring

/-- `r_{n,ϰ} ≤ n^{-ϑ} (log n)^{ϰ/2}` in log form, and `C_q r_{n,ϰ} ≤ 1/4`. -/
lemma log_CqrN_le : Real.log (Cq pp * rNKappa n p pp.vk) ≤ Real.log (1 / 4) := by
  have hl := hS.nII.lg_ge hv
  have hp1 : 1 ≤ p := le_trans one_le_two hS.p_ge
  have hrN := rN_pos pp.vk (by linarith) hp1
  have hCq := hv.Cq_pos
  have hn0 : (0 : ℝ) < n := by have := hS.nII.n_ge hv; linarith
  have h1 := hS.nII.Cq1
  have hll : 0 < Real.log (lg n) := Real.log_pos (by linarith)
  have hpos : 0 < Cq pp * (n : ℝ) ^ (-th pp) * lg n ^ (pp.vk / 2) := by positivity
  have h2 := Real.log_le_log hpos h1
  rw [Real.log_mul (by positivity) (by positivity), Real.log_mul hCq.ne' (by positivity), Real.log_rpow hn0,
    Real.log_rpow (by linarith)] at h2
  rw [Real.log_mul hCq.ne' hrN.ne', log_rN pp.vk (by linarith) hp1]
  have hlp := hS.logp_le hv
  have hvk := hv.one_le_vk
  have : (pp.vk - 1) * Real.log p ≤ (pp.vk - 1) * (pp.A * lg n) := mul_le_mul_of_nonneg_left hlp (by linarith)
  unfold th thetaKappa at h2
  change Real.log (Cq pp) + (-(1 / 2 - pp.A * (pp.vk - 1)) * Real.log n) + pp.vk / 2 * Real.log (lg n) ≤ _ at h2
  have hln : Real.log n = lg n := rfl
  rw [hln] at h2
  nlinarith

set_option maxHeartbeats 1600000 in
/-- **Lemma 3.3(b).** `q_n^{1/λ_n} ≤ C_q r_{n,ϰ}` and `q_n ≤ 1/2` (keeping `p` general, `2 ≤ p ≤ n^A`). -/
lemma lem3_3b : qn pp p n ^ (1 / lam pp n) ≤ Cq pp * rNKappa n p pp.vk ∧ qn pp p n ≤ 1 / 2 := by
  have hN := hS.nII
  have hl := hN.lg_ge hv
  have hp1 : 1 ≤ p := le_trans one_le_two hS.p_ge
  have hrN := rN_pos pp.vk (by linarith) hp1
  have hCq := hv.Cq_pos
  have hq := qn_pos hv hS
  have hlam0 := hN.lam_pos hv
  have hlam1 := hN.lam_le_one hv
  have hlamh := hN.lam_ge_half hv
  have hvk := hv.one_le_vk
  have hvk32 := hv.vk_le
  have hvkb := vk_le_vkb hv n
  have hlp := hS.logp_le hv
  have hlp0 := (hS.logp_pos hv).le
  have hcD := hv.cD_pos
  have hn0 : (0 : ℝ) < n := by have := hN.n_ge hv; linarith
  have hll : 0 < Real.log (lg n) := Real.log_pos (by linarith)
  -- `σ := 1/λ_n - ϰ ∈ [0, 4ϰ/log n]`
  set σ := 1 / lam pp n - pp.vk with hσ
  have hinv : 1 / lam pp n = vkb pp n / (1 - 1 / lg n) := by
    unfold lam; have : 1 - 1 / lg n ≠ 0 := by
      have : 1 / lg n ≤ 1 / 8 := by gcongr
      linarith
    field_simp <;> ring
  have hy : 1 / lg n ≤ 1 / 8 := by gcongr
  have hy0 : 0 < 1 / lg n := by positivity
  have hσ0 : 0 ≤ σ := by
    rw [hσ, hinv, sub_nonneg, le_div_iff₀ (by linarith)]
    nlinarith
  have hσl : σ * lg n ≤ 4 * pp.vk := by
    have hvl := hN.vkb_log
    have hb : vkb pp n ≤ pp.vk * (1 + 1 / lg n) := by
      have : vkb pp n / pp.vk - 1 ≤ 1 / lg n := by
        rw [le_div_iff₀ (by linarith)]; linarith
      rw [div_sub_one (by linarith), div_le_iff₀ (by linarith)] at this
      nlinarith
    have : vkb pp n / (1 - 1 / lg n) ≤ pp.vk * (1 + 4 * (1 / lg n)) := by
      rw [div_le_iff₀ (by linarith)]
      have hy2 : 4 * (1 / lg n) ^ 2 ≤ 2 * (1 / lg n) := by nlinarith
      nlinarith [mul_le_mul_of_nonneg_left hy2 (by linarith : (0:ℝ) ≤ pp.vk)]
    rw [hσ, hinv]
    have : (vkb pp n / (1 - 1 / lg n) - pp.vk) * lg n ≤ pp.vk * (4 * (1 / lg n)) * lg n := by
      gcongr; linarith
    calc (vkb pp n / (1 - 1 / lg n) - pp.vk) * lg n ≤ pp.vk * (4 * (1 / lg n)) * lg n := this
      _ = 4 * pp.vk := by field_simp <;> ring
  -- the exponent of `q_n^{1/λ_n}`
  have hlq := log_qn hv hS
  have hlogcDn : Real.log (cD pp * ((n : ℝ) + 1)) ≥ Real.log (cD pp) + lg n := by
    rw [Real.log_mul hcD.ne' (by positivity)]
    have := Real.log_le_log hn0 (by linarith : (n : ℝ) ≤ n + 1)
    unfold lg; linarith
  have hlogq1 : 1 / lam pp n * Real.log (qn pp p n) =
      -Real.log 2 + (1 / lam pp n - 1) * Real.log p - (1 / 2) * Real.log (cD pp * ((n : ℝ) + 1)) + efl pp n
        + (1 / lam pp n) * (Real.log (lg n) / 2) := by
    rw [hlq]; field_simp <;> ring
  have hloglog : σ * Real.log (lg n) ≤ 1.2 * 2 := by
    have h1 := log_le_div_e (show 0 < lg n by linarith)
    have he := Real.exp_one_gt_d9
    have : σ * Real.log (lg n) ≤ σ * (lg n / Real.exp 1) := mul_le_mul_of_nonneg_left h1 hσ0
    have : σ * (lg n / Real.exp 1) = σ * lg n / Real.exp 1 := by ring
    have : σ * lg n / Real.exp 1 ≤ 4 * pp.vk / Real.exp 1 := by gcongr
    have : 4 * pp.vk / Real.exp 1 ≤ 2.4 := by rw [div_le_iff₀ (by positivity)]; nlinarith
    linarith
  have hσp : σ * Real.log p ≤ 4 * pp.A * pp.vk := by
    have : σ * Real.log p ≤ σ * (pp.A * lg n) := mul_le_mul_of_nonneg_left hlp hσ0
    have hA := hv.A_pos
    nlinarith
  have hefl := hN.efl_le
  have hl2 := Real.log_two_gt_d9
  have hb1 : 1 / lam pp n * Real.log (qn pp p n) ≤ Real.log (Cq pp * rNKappa n p pp.vk) := by
    rw [hlogq1, Real.log_mul hCq.ne' hrN.ne', log_Cq hv hS, log_rN pp.vk (by linarith) hp1]
    have e1 : 1 / lam pp n = pp.vk + σ := by rw [hσ]; ring
    rw [e1]
    nlinarith
  have hq1 : qn pp p n ^ (1 / lam pp n) ≤ Cq pp * rNKappa n p pp.vk := by
    rw [← Real.log_le_log_iff (by positivity) (by positivity), Real.log_rpow hq]
    exact hb1
  refine ⟨hq1, ?_⟩
  -- `q_n = (q_n^{1/λ})^λ ≤ (C_q r)^λ ≤ (1/4)^{1/2}`
  have hc4 := log_CqrN_le hv hS
  have hlog4 : Real.log (1 / 4) = -2 * Real.log 2 := by
    rw [one_div, Real.log_inv, show (4 : ℝ) = 2 ^ 2 by norm_num, Real.log_pow]; norm_num
  have hlq2 : Real.log (qn pp p n) ≤ Real.log (1 / 2) := by
    rw [one_div, Real.log_inv]
    have hb2 : Real.log (qn pp p n) = lam pp n * (1 / lam pp n * Real.log (qn pp p n)) := by field_simp <;> ring
    rw [hb2]
    have hs1 : lam pp n * (1 / lam pp n * Real.log (qn pp p n)) ≤ lam pp n * Real.log (Cq pp * rNKappa n p pp.vk) :=
      mul_le_mul_of_nonneg_left hb1 hlam0.le
    rw [hlog4] at hc4
    have hs2 : lam pp n * Real.log (Cq pp * rNKappa n p pp.vk) ≤ lam pp n * (-2 * Real.log 2) :=
      mul_le_mul_of_nonneg_left hc4 hlam0.le
    have hlog2pos : 0 < Real.log 2 := Real.log_pos (by norm_num)
    have hs3 : lam pp n * (-2 * Real.log 2) ≤ -Real.log 2 := by
      have hm : 0 ≤ (lam pp n - 1 / 2) * Real.log 2 :=
        mul_nonneg (sub_nonneg.2 hlamh) hlog2pos.le
      have hexp : lam pp n * (-2 * Real.log 2) = -2 * ((lam pp n - 1 / 2) * Real.log 2) - Real.log 2 := by ring
      rw [hexp]; linarith
    exact le_trans (le_trans hs1 hs2) hs3
  exact (Real.log_le_log_iff hq (by norm_num)).mp hlq2

lemma CqrN_le : Cq pp * rNKappa n p pp.vk ≤ 1 / 4 := by
  have hp1 : 1 ≤ p := le_trans one_le_two hS.p_ge
  have hl := hS.nII.lg_ge hv
  have := rN_pos pp.vk (by linarith) hp1
  have := hv.Cq_pos
  exact (Real.log_le_log_iff (by positivity) (by norm_num)).mp (log_CqrN_le hv hS)

lemma rN_le_one : rNKappa n p pp.vk ≤ 1 := by
  have h := CqrN_le hv hS
  have hC := hv.Cq_ge_one
  have hp1 : 1 ≤ p := le_trans one_le_two hS.p_ge
  have hl := hS.nII.lg_ge hv
  have := rN_pos pp.vk (by linarith) hp1
  nlinarith

lemma inv_sq_le_rN : (n : ℝ) ^ (-(2 : ℝ)) ≤ rNKappa n p pp.vk := by
  have hp1 : 1 ≤ p := le_trans one_le_two hS.p_ge
  have hl := hS.nII.lg_ge hv
  have hn0 : (0 : ℝ) < n := by have := hS.nII.n_ge hv; linarith
  have hrN := rN_pos pp.vk (by linarith) hp1
  rw [← Real.log_le_log_iff (by positivity) hrN, Real.log_rpow hn0, log_rN pp.vk (by linarith) hp1]
  have hvk := hv.one_le_vk
  have : 0 ≤ (pp.vk - 1) * Real.log p := mul_nonneg (by linarith) (hS.logp_pos hv).le
  have : 0 ≤ pp.vk / 2 * Real.log (lg n) := mul_nonneg (by linarith) (Real.log_nonneg (by linarith))
  change -2 * lg n ≤ _
  linarith

end Lem33

/-- Measurability of `Υ_n^{>j₁}`. -/
lemma Ups_measurable (I : P1SelAt pp n p S0 m μ bj varw) (j1 : ℕ) : Measurable (Ups I j1) := by
  unfold Ups
  apply Finset.measurable_sum
  intro J _
  unfold upsTerm
  exact Measurable.ite (measurableSet_le (I.WJ_meas J) measurable_const)
    (measurable_const.mul ((I.WJ_meas J).div_const 2).exp) measurable_const

/-- **Lemma 3.3(a).** `E[(Υ_n^{>j₁})^{λ_n}] ≤ 4 e K_{s₀,j₁} q_n^{j₁+1}` (lower Lebesgue integral). -/
lemma lem3_3a (hv : pp.Valid) (hS : Stand pp n p S0 m) (I : P1SelAt pp n p S0 m μ bj varw) (j1 : ℕ) :
    ∫⁻ D, ENNReal.ofReal (Ups I j1 D ^ lam pp n) ∂μ ≤
      ENNReal.ofReal (4 * Real.exp 1 * Ksel S0.card j1 * qn pp p n ^ (j1 + 1)) := by
  have hN := hS.nII
  have hl := hN.lg_ge hv
  have hlam0 := hN.lam_pos hv
  have hlam1 := hN.lam_le_one hv
  have hvk1 := one_le_vkb hv n
  have hCA := hv.CA_pos
  have hb := hv.bsc_ge
  have hCR := hv.CR_pos
  have hn0 : (0 : ℝ) < n := by have := hN.n_ge hv; linarith
  have hsn : 0 < Real.sqrt n := Real.sqrt_pos.mpr hn0
  set lamn := lam pp n with hlamn
  -- the per-`J` function after the power
  set g : Finset (Fin p) → Data n p → ℝ := fun J D =>
    aj pp I.wt S0.card J.card n ^ lamn *
      (if I.WJ D J ≤ vkb pp n * tau pp J.card n then Real.exp (lamn * I.WJ D J / 2) else 0) with hg
  have hpow : ∀ D J, upsTerm I D J ^ lamn = g J D := by
    intro D J
    simp only [hg, upsTerm]
    split_ifs
    · rw [Real.mul_rpow (aj_nonneg I hv _) (Real.exp_pos _).le, ← Real.exp_mul]; congr 2; ring
    · rw [Real.zero_rpow hlam0.ne', mul_zero]
  have hg0 : ∀ J D, 0 ≤ g J D := by
    intro J D; simp only [hg]
    have := aj_nonneg I hv (n := n) J.card
    split_ifs <;> positivity
  -- pointwise: `Υ^λ ≤ ∑_J g_J`
  have hpt : ∀ D, ENNReal.ofReal (Ups I j1 D ^ lamn) ≤ ∑ J ∈ supJ p S0 m j1, ENNReal.ofReal (g J D) := by
    intro D
    rw [← ENNReal.ofReal_sum_of_nonneg (fun J _ => hg0 J D)]
    apply ENNReal.ofReal_le_ofReal
    unfold Ups
    refine le_trans (rpow_sum_le _ _ (fun J _ => upsTerm_nonneg I hv D J) hlam0 hlam1) (le_of_eq ?_)
    exact sum_congr rfl fun J _ => hpow D J
  have hmeas : ∀ J ∈ supJ p S0 m j1, AEMeasurable (fun D => ENNReal.ofReal (g J D)) μ := by
    intro J _
    apply Measurable.aemeasurable
    apply ENNReal.measurable_ofReal.comp
    simp only [hg]
    exact measurable_const.mul (Measurable.ite (measurableSet_le (I.WJ_meas J) measurable_const)
      ((measurable_const.mul (I.WJ_meas J)).div_const 2).exp measurable_const)
  -- each `J`: Lemma SC(c) with radius `(ϰ̄_n τ_j)^{1/2}` and power `λ_n`
  have hJ : ∀ J ∈ supJ p S0 m j1, ∫⁻ D, ENNReal.ofReal (g J D) ∂μ ≤
      ENNReal.ofReal (aj pp I.wt S0.card J.card n ^ lamn * (lg n ^ ((J.card : ℝ) / 2) + 1)) := by
    intro J hJm
    obtain ⟨hJd, hJ1, hJmm⟩ := mem_supJ.mp hJm
    have hJ0 : J ∈ supJ p S0 m 0 := mem_supJ.mpr ⟨hJd, by omega, hJmm⟩
    have hj1 : (1 : ℝ) ≤ J.card := by exact_mod_cast (show 1 ≤ J.card by omega)
    set R2 := vkb pp n * tau pp J.card n with hR2
    have hR2pos : 0 < R2 := by rw [hR2]; unfold tau; positivity
    set R0 := Real.sqrt R2 with hR0
    have hR0pos : 0 < R0 := Real.sqrt_pos.mpr hR2pos
    have hR0sq : R0 ^ 2 = R2 := Real.sq_sqrt hR2pos.le
    have h4 : 4 * (J.card : ℝ) ≤ R0 ^ 2 := by
      rw [hR0sq, hR2]; unfold tau CA p1_CA
      have hA := hv.one_le_A
      have h8 : (4 : ℝ) ≤ (8 + 3 * pp.A) * lg n := by nlinarith
      have h1 : (4 : ℝ) * J.card ≤ (8 + 3 * pp.A) * J.card * lg n := by
        nlinarith [mul_le_mul_of_nonneg_right h8 (by linarith : (0:ℝ) ≤ J.card)]
      calc 4 * (J.card : ℝ) ≤ (8 + 3 * pp.A) * J.card * lg n := h1
        _ ≤ vkb pp n * ((8 + 3 * pp.A) * J.card * lg n) := le_mul_of_one_le_left (by positivity) hvk1
    -- radius `≤ C_R log n ≤ √n/(6𝖻³) ≤ √n/(16𝖻)`
    have hR2le : R2 ≤ (CR pp * lg n) ^ 2 := by
      have hm : (J.card : ℝ) ≤ pp.cw * lg n := le_trans (by exact_mod_cast hJmm) hS.m_le
      have hCR2 : (CR pp) ^ 2 = 48 * ((pp.cw + pp.s) * (pp.A + 2) + 1) := by
        have := hv.cw_pos; have := hv.one_le_A
        unfold CR p1_CR; rw [Real.sq_sqrt (by positivity)]
      rw [hR2, mul_pow, hCR2]; unfold tau CA p1_CA
      have hvk2 := hN.vkb_le_two hv
      have hA := hv.one_le_A; have hcw := hv.cw_pos
      have hs : (0 : ℝ) ≤ pp.s := Nat.cast_nonneg _
      have h1 : vkb pp n * ((8 + 3 * pp.A) * J.card * lg n) ≤ 2 * ((8 + 3 * pp.A) * (pp.cw * lg n) * lg n) := by
        have : (8 + 3 * pp.A) * J.card * lg n ≤ (8 + 3 * pp.A) * (pp.cw * lg n) * lg n := by gcongr
        have : 0 ≤ (8 + 3 * pp.A) * J.card * lg n := by positivity
        nlinarith
      have h2 : 2 * ((8 + 3 * pp.A) * (pp.cw * lg n) * lg n) ≤ 48 * ((pp.cw + pp.s) * (pp.A + 2) + 1) * lg n ^ 2 := by
        have hk : 2 * (8 + 3 * pp.A) * pp.cw ≤ 48 * ((pp.cw + pp.s) * (pp.A + 2) + 1) := by nlinarith
        have := mul_le_mul_of_nonneg_right hk (by positivity : (0:ℝ) ≤ lg n ^ 2)
        nlinarith
      linarith
    have hR0le : R0 ≤ CR pp * lg n := by
      rw [hR0, ← Real.sqrt_sq (by positivity : 0 ≤ CR pp * lg n)]; exact Real.sqrt_le_sqrt hR2le
    have hR0n : R0 ≤ Real.sqrt n / (16 * bsc pp) := by
      have h := hN.CR_le
      have : Real.sqrt n / (6 * bsc pp ^ 3) ≤ Real.sqrt n / (16 * bsc pp) := by
        apply div_le_div_of_nonneg_left hsn.le (by positivity)
        have h16 : (16 : ℝ) ≤ 6 * bsc pp ^ 2 := by nlinarith
        nlinarith [mul_le_mul_of_nonneg_left h16 (by linarith : (0:ℝ) ≤ bsc pp)]
      linarith
    have hκ : pp.vk + 24 * bsc pp ^ 3 * R0 / Real.sqrt n ≤ vkb pp n := by
      have := vkb_sub (pp := pp) n
      have : 24 * bsc pp ^ 3 * R0 / Real.sqrt n ≤ 24 * bsc pp ^ 3 * CR pp * (lg n / Real.sqrt n) := by
        rw [mul_div_assoc', div_le_div_iff_of_pos_right hsn]; nlinarith [pow_pos (by linarith : (0:ℝ) < bsc pp) 3]
      linarith
    have hlamκ : lamn * (pp.vk + 24 * bsc pp ^ 3 * R0 / Real.sqrt n) ≤ 1 - 1 / lg n := by
      rw [← hN.lam_vkb hv]; exact mul_le_mul_of_nonneg_left hκ hlam0.le
    have hlamκ1 : lamn * (pp.vk + 24 * bsc pp ^ 3 * R0 / Real.sqrt n) < 1 := by
      have : 0 < 1 / lg n := by positivity
      linarith
    have hSC := I.SCc J hJ0 R0 lamn hR0pos h4 hR0n hlam0 hlam1 hlamκ1
    rw [hR0sq] at hSC
    -- `(1 - λκ)^{-j/2} ≤ (log n)^{j/2}` and `e^{-2R₀²} ≤ 1`
    have hb1 : (1 - lamn * (pp.vk + 24 * bsc pp ^ 3 * R0 / Real.sqrt n)) ^ (-(J.card : ℝ) / 2)
        + Real.exp (-2 * R2) ≤ lg n ^ ((J.card : ℝ) / 2) + 1 := by
      have hy : 1 / lg n ≤ 1 - lamn * (pp.vk + 24 * bsc pp ^ 3 * R0 / Real.sqrt n) := by linarith
      have hy0 : 0 < 1 / lg n := by positivity
      have e1 : (1 - lamn * (pp.vk + 24 * bsc pp ^ 3 * R0 / Real.sqrt n)) ^ (-(J.card : ℝ) / 2) ≤
          lg n ^ ((J.card : ℝ) / 2) := by
        rw [show -(J.card : ℝ) / 2 = -((J.card : ℝ) / 2) by ring, Real.rpow_neg (by linarith)]
        have : (1 / lg n) ^ ((J.card : ℝ) / 2) ≤
            (1 - lamn * (pp.vk + 24 * bsc pp ^ 3 * R0 / Real.sqrt n)) ^ ((J.card : ℝ) / 2) :=
          Real.rpow_le_rpow hy0.le hy (by positivity)
        rw [one_div, Real.inv_rpow (by linarith)] at this
        have hp : 0 < lg n ^ ((J.card : ℝ) / 2) := Real.rpow_pos_of_pos (by linarith) _
        calc ((1 - lamn * (pp.vk + 24 * bsc pp ^ 3 * R0 / Real.sqrt n)) ^ ((J.card : ℝ) / 2))⁻¹
            ≤ ((lg n ^ ((J.card : ℝ) / 2))⁻¹)⁻¹ := inv_anti₀ (by positivity) this
          _ = _ := inv_inv _
      have e2 : Real.exp (-2 * R2) ≤ 1 := Real.exp_le_one_iff.mpr (by linarith)
      linarith
    have hmul : ∀ D, ENNReal.ofReal (g J D) = ENNReal.ofReal (aj pp I.wt S0.card J.card n ^ lamn) *
        ENNReal.ofReal (if I.WJ D J ≤ R2 then Real.exp (lamn * I.WJ D J / 2) else 0) := by
      intro D
      simp only [hg, hR2]
      rw [← ENNReal.ofReal_mul (by have := aj_nonneg I hv (n := n) J.card; positivity)]
    simp_rw [hmul]
    rw [lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    calc ENNReal.ofReal (aj pp I.wt S0.card J.card n ^ lamn) *
          ∫⁻ D, ENNReal.ofReal (if I.WJ D J ≤ R2 then Real.exp (lamn * I.WJ D J / 2) else 0) ∂μ
        ≤ ENNReal.ofReal (aj pp I.wt S0.card J.card n ^ lamn) * ENNReal.ofReal (lg n ^ ((J.card : ℝ) / 2) + 1) := by
          gcongr
          exact le_trans hSC (ENNReal.ofReal_le_ofReal hb1)
      _ = _ := by rw [← ENNReal.ofReal_mul (by have := aj_nonneg I hv (n := n) J.card; positivity)]
  -- sum over `J`, grouped by size
  have hlint : ∫⁻ D, ENNReal.ofReal (Ups I j1 D ^ lamn) ∂μ ≤
      ENNReal.ofReal (∑ J ∈ supJ p S0 m j1, aj pp I.wt S0.card J.card n ^ lamn * (lg n ^ ((J.card : ℝ) / 2) + 1)) := by
    calc ∫⁻ D, ENNReal.ofReal (Ups I j1 D ^ lamn) ∂μ ≤ ∫⁻ D, ∑ J ∈ supJ p S0 m j1, ENNReal.ofReal (g J D) ∂μ :=
          lintegral_mono hpt
      _ = ∑ J ∈ supJ p S0 m j1, ∫⁻ D, ENNReal.ofReal (g J D) ∂μ := lintegral_finsetSum' _ hmeas
      _ ≤ ∑ J ∈ supJ p S0 m j1, ENNReal.ofReal (aj pp I.wt S0.card J.card n ^ lamn * (lg n ^ ((J.card : ℝ) / 2) + 1)) :=
          sum_le_sum hJ
      _ = _ := by
          rw [ENNReal.ofReal_sum_of_nonneg]
          intro J _
          have := aj_nonneg I hv (n := n) J.card
          positivity
  refine le_trans hlint (ENNReal.ofReal_le_ofReal ?_)
  -- the real sum
  set F : ℕ → ℝ := fun j => aj pp I.wt S0.card j n ^ lamn * (lg n ^ ((j : ℝ) / 2) + 1) with hF
  set M := (univ \ S0).card with hM
  have hMp : M = p - S0.card := by
    rw [hM, card_sdiff_of_subset (subset_univ _), card_univ, Fintype.card_fin]
  have hsum1 : ∑ J ∈ supJ p S0 m j1, F J.card =
      ∑ j ∈ range (M + 1), (M.choose j : ℝ) * (if j1 < j ∧ j ≤ m then F j else 0) := by
    unfold supJ
    rw [sum_filter]
    have := sum_powerset_apply_card (fun j => if j1 < j ∧ j ≤ m then F j else 0) (x := univ \ S0)
    simp only [nsmul_eq_mul] at this
    rw [hM]; exact this
  have hq := lem3_3b hv hS
  have hq0 := qn_pos hv hS
  set q := qn pp p n with hqd
  have hterm : ∀ j ∈ range (M + 1), (M.choose j : ℝ) * (if j1 < j ∧ j ≤ m then F j else 0) ≤
      (if j1 < j then 4 * Real.exp (lamn * rho pp n) * ((j : ℝ) + 1) ^ S0.card * q ^ j else 0) := by
    intro j hj
    have hjM : j ≤ M := by simp at hj; omega
    split_ifs with h1 h2 h2
    · -- the D3-bound per size
      have hj1 : 1 ≤ j := by omega
      have hpj : S0.card + j ≤ p := by
        have : S0.card ≤ p := by
          calc S0.card ≤ (univ : Finset (Fin p)).card := card_le_card (subset_univ _)
            _ = p := by simp
        rw [hMp] at hjM; omega
      have hX1 : (1 : ℝ) ≤ (M.choose j : ℝ) := by exact_mod_cast Nat.choose_pos hjM
      have hXP : (M.choose j : ℝ) ≤ (p : ℝ) ^ j := by
        have : M.choose j ≤ p ^ j := le_trans (Nat.choose_le_pow M j) (Nat.pow_le_pow_left (by omega) j)
        exact_mod_cast this
      have hD3 := I.D3b j hj1 hpj
      rw [← hMp] at hD3
      have hr : 0 < I.wt (S0.card + j) / I.wt S0.card := div_pos (I.wt_pos _) (I.wt_pos _)
      have hT := term_bound (X := (M.choose j : ℝ)) (r := I.wt (S0.card + j) / I.wt S0.card)
        (c := cD pp * ((n : ℝ) + 1)) (lg := lg n) (P := p) (ρ := rho pp n) (ε := efl pp n) (l := lamn) (s0 := S0.card)
        hX1 hXP (by exact_mod_cast (le_trans one_le_two hS.p_ge)) hr hD3 (by have := hv.cD_pos; positivity)
        (by linarith) hlam0 hlam1
      simp only [hF]
      unfold aj
      exact le_trans (le_of_eq (by ring)) hT
    · exact absurd h1.1 h2
    · rw [mul_zero]; positivity
    · rw [mul_zero]
  have hsum2 : ∑ j ∈ range (M + 1), (if j1 < j then 4 * Real.exp (lamn * rho pp n) * ((j : ℝ) + 1) ^ S0.card * q ^ j else 0)
      = 4 * Real.exp (lamn * rho pp n) * ∑ j ∈ (range (M + 1)).filter (fun j => j1 < j), ((j : ℝ) + 1) ^ S0.card * q ^ j := by
    rw [← sum_filter, mul_sum]; apply sum_congr rfl; intro j _; ring
  have htail := sum_tail_le_Ksel S0.card j1 ((range (M + 1)).filter (fun j => j1 < j))
    (fun j hj => (mem_filter.mp hj).2) hq0.le hq.2
  have hρ : Real.exp (lamn * rho pp n) ≤ Real.exp 1 := by
    apply Real.exp_le_exp.mpr
    have := hN.rho_le
    have hρ0 : 0 ≤ rho pp n := by
      have := hv.ME_nonneg; have := hN.NN_pos hv; have := hv.φ_pos
      unfold rho φ0; positivity
    nlinarith
  have hK0 : 0 ≤ Ksel S0.card j1 * q ^ (j1 + 1) := by have := Ksel_pos S0.card j1; positivity
  calc ∑ J ∈ supJ p S0 m j1, aj pp I.wt S0.card J.card n ^ lamn * (lg n ^ ((J.card : ℝ) / 2) + 1)
      = ∑ J ∈ supJ p S0 m j1, F J.card := rfl
    _ = _ := hsum1
    _ ≤ _ := sum_le_sum hterm
    _ = _ := hsum2
    _ ≤ 4 * Real.exp (lamn * rho pp n) * (Ksel S0.card j1 * q ^ (j1 + 1)) := by gcongr
    _ ≤ 4 * Real.exp 1 * (Ksel S0.card j1 * q ^ (j1 + 1)) := by gcongr
    _ = _ := by ring

/-- **Lemma 3.3(c).** Markov at the power `λ_n ≥ 1/2`:
`P{Υ_n^{>j₁} > Θ q_n^{(j₁+1)/λ_n}} ≤ 4 e K_{s₀,j₁} Θ^{-1/2}` for `Θ ≥ 1`. -/
lemma lem3_3c (hv : pp.Valid) (hS : Stand pp n p S0 m) (I : P1SelAt pp n p S0 m μ bj varw) (j1 : ℕ)
    {Θ : ℝ} (hΘ : 1 ≤ Θ) :
    μ {D | Θ * qn pp p n ^ (((j1 : ℝ) + 1) / lam pp n) < Ups I j1 D} ≤
      ENNReal.ofReal (4 * Real.exp 1 * Ksel S0.card j1 * Θ ^ (-(1 / 2 : ℝ))) := by
  have hN := hS.nII
  have hlam0 := hN.lam_pos hv
  have hlamh := hN.lam_ge_half hv
  have hq0 := qn_pos hv hS
  set lamn := lam pp n
  set c := Θ ^ lamn * qn pp p n ^ (j1 + 1) with hc
  have hc0 : 0 < c := by rw [hc]; positivity
  have hsub : {D | Θ * qn pp p n ^ (((j1 : ℝ) + 1) / lamn) < Ups I j1 D} ⊆
      {D | ENNReal.ofReal c ≤ ENNReal.ofReal (Ups I j1 D ^ lamn)} := by
    intro D hD
    simp only [Set.mem_setOf_eq] at hD ⊢
    apply ENNReal.ofReal_le_ofReal
    have h0 : 0 ≤ Θ * qn pp p n ^ (((j1 : ℝ) + 1) / lamn) := by positivity
    have := Real.rpow_le_rpow h0 hD.le hlam0.le
    rw [Real.mul_rpow (by linarith) (by positivity), ← Real.rpow_mul hq0.le,
      div_mul_cancel₀ _ hlam0.ne', show ((j1 : ℝ) + 1) = ((j1 + 1 : ℕ) : ℝ) by norm_num,
      Real.rpow_natCast] at this
    exact this
  have hmeas : AEMeasurable (fun D => ENNReal.ofReal (Ups I j1 D ^ lamn)) μ :=
    (ENNReal.measurable_ofReal.comp ((Ups_measurable I j1).pow_const lamn)).aemeasurable
  refine le_trans (measure_mono hsub) (le_trans (meas_ge_le_lintegral_div hmeas
    (by simpa using hc0) ENNReal.ofReal_ne_top) ?_)
  refine le_trans (ENNReal.div_le_div_right (lem3_3a hv hS I j1) _) ?_
  rw [← ENNReal.ofReal_div_of_pos hc0]
  apply ENNReal.ofReal_le_ofReal
  have hK := Ksel_pos S0.card j1
  have hΘl : (Θ ^ lamn)⁻¹ ≤ Θ ^ (-(1 / 2 : ℝ)) := by
    rw [← Real.rpow_neg (by linarith)]; exact Real.rpow_le_rpow_of_exponent_le hΘ (by linarith)
  have hΘp : 0 < Θ ^ lamn := by positivity
  have hqp : 0 < qn pp p n ^ (j1 + 1) := by positivity
  have : 4 * Real.exp 1 * Ksel S0.card j1 * qn pp p n ^ (j1 + 1) / c =
      4 * Real.exp 1 * Ksel S0.card j1 * (Θ ^ lamn)⁻¹ := by
    rw [hc]; field_simp <;> ring
  rw [this]
  gcongr

/-! ## §3.4 Underfitting models: `(U2)`, `(U3)`, Lemma 3.5 -/

lemma card_union_sdiff (S S0 : Finset (Fin p)) : (S ∪ S0).card = S.card + (S0 \ S).card := by
  rw [← union_sdiff_self_eq_union, card_union_of_disjoint disjoint_sdiff]

set_option maxHeartbeats 400000 in
/-- **(U2)** (sharp bound when `|J'(S)| ≤ j_*`), on `ℰ`, `n ≥ n_II`:
`ℓ(S)/ℓ(S') ≤ (2p)^{|J(S)|} (n+1)^{|J(S)|/2} exp{-min(V_S/8, n/5) + ρ_n}`. -/
lemma U2 (hv : pp.Valid) (hS : Stand pp n p S0 m) (I : P1SelAt pp n p S0 m μ bj varw)
    {D : Data n p} (hE : D ∈ I.Ecal) {S : Finset (Fin p)} (hSu : S ∈ undJ p S0 (js pp S0.card)) :
    I.ell D S / I.ell D (S ∪ S0) ≤ (2 * (p : ℝ)) ^ (S0 \ S).card * ((n : ℝ) + 1) ^ (((S0 \ S).card : ℝ) / 2)
      * Real.exp (-min (I.VS D S / 8) (n / 5) + rho pp n) := by
  obtain ⟨hJne, hSj⟩ := mem_undJ.mp hSu
  have hN := hS.nII
  have hn9 := hN.n_ge hv
  have hn0 : (0 : ℝ) < n := by linarith
  have hNN := hN.NN_pos hv
  have hNφ := hN.Nφ_ge
  set d := (S0 \ S).card with hd
  have hd1 : 1 ≤ d := Finset.card_pos.mpr hJne
  have hcardS' : (S ∪ S0).card = S.card + d := card_union_sdiff S S0
  -- `(F_λ)` on `S'` and on `S`
  have hS0ne : S0.Nonempty := Finset.card_pos.mp (by have := hS.s0_ge; omega)
  have hS'ne : (S ∪ S0).Nonempty := hS0ne.mono subset_union_right
  have hFS' := Flam_union hv hS I hE hSj (subset_refl _) hS'ne
  have hFS : S = ∅ ∨ 1 ≤ lambdaMin (gram D S) := by
    rcases S.eq_empty_or_nonempty with h | h
    · exact Or.inl h
    · exact Or.inr (le_trans hNφ (Flam_union hv hS I hE hSj subset_union_left h))
  -- (i), (ii)
  obtain ⟨hyc, hbb⟩ := S2c hv hS I hE
  have hb := I.bb_pos D hE
  have hyc0 := I.yc2_nonneg D hE
  have hV0 := I.VS_nonneg D hE S
  set En := 2 * I.bb D + I.e2 D + 2 / ((n : ℝ) + 1) * I.yc2 D with hEn
  have hi : 2 * I.bb D + I.QS D S ≤ En + I.VS D S := by
    have h1 := I.D1Q D hE S hFS
    have h2 := I.pyth D hE S
    have h3 := I.RS_le D hE (S ∪ S0) subset_union_right
    rw [hEn]; linarith
  have hE1 := I.E1 D hE
  have he1 := eps1_le_NN hv hS
  have he2 := eps1_le_dtil hv hS
  have hdt := hN.dtil_le
  have hdpp := hN.dpp_le
  have hii1 : NN n * (1 - dtil pp n) ≤ En := by
    have := (abs_le.mp hE1).1
    have : 0 ≤ 2 / ((n : ℝ) + 1) * I.yc2 D := by positivity
    have : NN n * eps1 pp n ≤ NN n * dtil pp n := mul_le_mul_of_nonneg_left he2 hNN.le
    rw [hEn]; nlinarith
  have hii2 : En ≤ NN n * (1 + dpp pp n) := by
    have := (abs_le.mp hE1).2
    have hME := hv.ME_nonneg
    have h2y : 2 / ((n : ℝ) + 1) * I.yc2 D ≤ 8 * (ME pp + 1) := by
      rw [div_mul_eq_mul_div, div_le_iff₀ (by positivity)]; nlinarith
    have : NN n * (1 + dpp pp n) = NN n + NN n * eps1 pp n + (12 * b0 + 8) * (ME pp + 1) := by
      unfold dpp; field_simp <;> ring
    rw [this, hEn]; nlinarith
  have hEn_lo : NN n / 2 ≤ En := by nlinarith
  have hEn_hi : En ≤ 2 * NN n := by nlinarith
  have hEn0 : 0 < En := by linarith
  -- (iii)
  have hcardlt : S.card < (S ∪ S0).card := by omega
  have hcardp : (S ∪ S0).card ≤ p := by
    calc (S ∪ S0).card ≤ (univ : Finset (Fin p)).card := card_le_card (subset_univ _)
      _ = p := by simp
  have hw := I.D3a S.card (S ∪ S0).card hcardlt hcardp
  rw [hcardS', Nat.add_sub_cancel_left] at hw
  have hDS := I.D2 D hE S (S ∪ S0) subset_union_left
  rw [hcardS', Nat.add_sub_cancel_left] at hDS
  have hDS0 := I.DS_pos D hE S
  have hDS'0 := I.DS_pos D hE (S ∪ S0)
  have hQm := I.Q_mono D hE S (S ∪ S0) subset_union_left
  have hQ0 := I.QS_nonneg D hE (S ∪ S0)
  set Z := 2 * I.bb D + I.QS D S with hZ
  set Z' := 2 * I.bb D + I.QS D (S ∪ S0) with hZ'
  have hZ'0 : 0 < Z' := by rw [hZ']; linarith
  have hZ0 : 0 < Z := by rw [hZ]; linarith
  have hν := nuPost_pos n
  have hνn : nuPost n ≤ n := by unfold nuPost a0; linarith
  have hνn2 : (n : ℝ) / 2 ≤ nuPost n := by unfold nuPost a0; linarith
  set α := nuPost n * ((n : ℝ) / (n + 1)) with hα
  have hα0 : 0 < α := by rw [hα]; positivity
  have hD5 := I.D5 D hE S hS'ne hFS'
  -- `ν x ≥ min(V/8, n/5) - ρ`
  have hνx : min (I.VS D S / 8) (n / 5) - rho pp n ≤ nuPost n * ((I.QS D S - I.QS D (S ∪ S0)) / Z) := by
    have hη0 : 0 ≤ eta pp n := by unfold eta; have := hv.φ_pos; unfold φ0; positivity
    have step1 : α * (I.VS D S - eta pp n * I.yc2 D) / (En + I.VS D S) ≤
        nuPost n * ((I.QS D S - I.QS D (S ∪ S0)) / Z) := by
      have hx0 : 0 ≤ (I.QS D S - I.QS D (S ∪ S0)) / Z := div_nonneg (by linarith) hZ0.le
      by_cases hc : eta pp n * I.yc2 D ≤ I.VS D S
      · have : α * (I.VS D S - eta pp n * I.yc2 D) / (En + I.VS D S) ≤ α * (I.VS D S - eta pp n * I.yc2 D) / Z :=
          div_le_div_of_nonneg_left (mul_nonneg hα0.le (by linarith)) hZ0 hi
        have : α * (I.VS D S - eta pp n * I.yc2 D) / Z ≤ nuPost n * ((I.QS D S - I.QS D (S ∪ S0)) / Z) := by
          rw [mul_div_assoc']
          apply div_le_div_of_nonneg_right _ hZ0.le
          rw [hα, mul_assoc]; exact mul_le_mul_of_nonneg_left hD5 hν.le
        linarith
      · push_neg at hc
        have : α * (I.VS D S - eta pp n * I.yc2 D) / (En + I.VS D S) ≤ 0 :=
          div_nonpos_of_nonpos_of_nonneg (mul_nonpos_of_nonneg_of_nonpos hα0.le (by linarith)) (by linarith)
        have : 0 ≤ nuPost n * ((I.QS D S - I.QS D (S ∪ S0)) / Z) := mul_nonneg hν.le hx0
        linarith
    have step2 : α * (eta pp n * I.yc2 D) / (En + I.VS D S) ≤ rho pp n := by
      have h31 := eq3_1 hv hS I hE
      have : α * (eta pp n * I.yc2 D) / (En + I.VS D S) ≤ α * (eta pp n * I.yc2 D) / (NN n / 2) := by
        apply div_le_div_of_nonneg_left (by positivity) (by positivity); linarith
      rw [hα] at this ⊢; linarith
    have step3 : min (I.VS D S / 8) (n / 5) ≤ α * I.VS D S / (En + I.VS D S) := by
      rcases le_or_gt (I.VS D S) En with hc | hc
      · have : I.VS D S / 8 ≤ α * I.VS D S / (En + I.VS D S) := by
          rw [le_div_iff₀ (by linarith)]
          have hαE : En + I.VS D S ≤ 4 * NN n := by linarith
          have hα8 : NN n / 2 ≤ α := by
            have h1 : (n : ℝ) / 2 * ((n : ℝ) / (n + 1)) ≤ α := by rw [hα]; gcongr
            have h2 : NN n / 2 ≤ (n : ℝ) / 2 * ((n : ℝ) / (n + 1)) := by
              unfold NN; rw [div_mul_div_comm, le_div_iff₀ (by positivity)]; nlinarith
            linarith
          calc I.VS D S / 8 * (En + I.VS D S) ≤ I.VS D S / 8 * (4 * NN n) :=
                mul_le_mul_of_nonneg_left hαE (by linarith)
            _ = NN n / 2 * I.VS D S := by ring
            _ ≤ α * I.VS D S := mul_le_mul_of_nonneg_right hα8 hV0
        exact le_trans (min_le_left _ _) this
      · have : (n : ℝ) / 5 ≤ α * I.VS D S / (En + I.VS D S) := by
          rw [le_div_iff₀ (by linarith)]
          have hα5 : (n : ℝ) / 5 * 2 ≤ α := by
            rw [hα]
            have : (n : ℝ) / 2 * ((n : ℝ) / (n + 1)) ≤ nuPost n * ((n : ℝ) / (n + 1)) := by gcongr
            have : (n : ℝ) / 5 * 2 ≤ (n : ℝ) / 2 * ((n : ℝ) / (n + 1)) := by
              rw [div_mul_div_comm, le_div_iff₀ (by positivity)]; nlinarith
            linarith
          calc (n : ℝ) / 5 * (En + I.VS D S) ≤ (n : ℝ) / 5 * (2 * I.VS D S) :=
                mul_le_mul_of_nonneg_left (by linarith) (by positivity)
            _ = (n : ℝ) / 5 * 2 * I.VS D S := by ring
            _ ≤ α * I.VS D S := mul_le_mul_of_nonneg_right hα5 hV0
        exact le_trans (min_le_right _ _) this
    have : α * (I.VS D S - eta pp n * I.yc2 D) / (En + I.VS D S) =
        α * I.VS D S / (En + I.VS D S) - α * (eta pp n * I.yc2 D) / (En + I.VS D S) := by
      rw [mul_sub, sub_div]
    linarith
  -- assemble via logarithms
  have hell := I.ell_pos D hE (S ∪ S0)
  rw [div_le_iff₀ hell, I.ell_def D hE S, I.ell_def D hE (S ∪ S0), hcardS']
  rw [Real.rpow_def_of_pos hDS0, Real.rpow_def_of_pos hZ0, Real.rpow_def_of_pos hDS'0, Real.rpow_def_of_pos hZ'0,
    Real.rpow_def_of_pos (by positivity : (0 : ℝ) < (n : ℝ) + 1)]
  have hw0 := I.wt_pos S.card
  have hw1 := I.wt_pos (S.card + d)
  have hlogDS : Real.log (I.DS D (S ∪ S0)) - Real.log (I.DS D S) ≤ d * Real.log ((n : ℝ) + 1) := by
    have h := Real.log_le_log (div_pos hDS'0 hDS0) hDS
    rw [Real.log_div hDS'0.ne' hDS0.ne', Real.log_pow] at h; exact h
  have hlogZ : nuPost n * (Real.log Z' - Real.log Z) ≤ -(nuPost n * ((I.QS D S - I.QS D (S ∪ S0)) / Z)) := by
    rw [← Real.log_div hZ'0.ne' hZ0.ne']
    have h := Real.log_le_sub_one_of_pos (div_pos hZ'0 hZ0)
    have : Z' / Z - 1 = -((I.QS D S - I.QS D (S ∪ S0)) / Z) := by
      rw [div_sub_one hZ0.ne', hZ, hZ']; ring
    rw [this] at h
    have := mul_le_mul_of_nonneg_left h hν.le
    linarith
  have hwq : I.wt S.card ≤ (2 * (p : ℝ)) ^ d * I.wt (S.card + d) := by
    rw [div_le_iff₀ hw1] at hw; linarith
  have hR : (2 * (p : ℝ)) ^ d * Real.exp (Real.log ((n : ℝ) + 1) * ((d : ℝ) / 2))
      * Real.exp (-min (I.VS D S / 8) (n / 5) + rho pp n)
      * (I.wt (S.card + d) * Real.exp (Real.log (I.DS D (S ∪ S0)) * -(1 / 2)) * Real.exp (Real.log Z' * -nuPost n))
      = (2 * (p : ℝ)) ^ d * I.wt (S.card + d) * Real.exp (Real.log ((n : ℝ) + 1) * ((d : ℝ) / 2)
          + (-min (I.VS D S / 8) (n / 5) + rho pp n) + Real.log (I.DS D (S ∪ S0)) * -(1 / 2) + Real.log Z' * -nuPost n) := by
    simp only [Real.exp_add]; ring
  have hL : I.wt S.card * Real.exp (Real.log (I.DS D S) * -(1 / 2)) * Real.exp (Real.log Z * -nuPost n)
      = I.wt S.card * Real.exp (Real.log (I.DS D S) * -(1 / 2) + Real.log Z * -nuPost n) := by
    rw [Real.exp_add]; ring
  rw [hR, hL]
  apply mul_le_mul hwq _ (Real.exp_pos _).le (by positivity)
  apply Real.exp_le_exp.mpr
  linarith

/-- **(U3)** (signal): if `|J'(S)| ≤ j_*` and `J(S)` meets `J^samp_n`, then `ℓ(S)/ℓ(S') ≤ e^{ρ_n} n^{-2}` on `𝒢_n`. -/
lemma U3 (hv : pp.Valid) (hS : Stand pp n p S0 m) (I : P1SelAt pp n p S0 m μ bj varw)
    {D : Data n p} (hD : D ∈ Gn I) {S : Finset (Fin p)} (hSu : S ∈ undJ p S0 (js pp S0.card))
    {j : Fin p} (hj : j ∈ S0 \ S) (hjs : j ∈ Jsamp I D) :
    I.ell D S / I.ell D (S ∪ S0) ≤ Real.exp (rho pp n) * (n : ℝ) ^ (-(2 : ℝ)) := by
  have hE := hD.1
  have hN := hS.nII
  have hn9 := hN.n_ge hv
  have hn0 : (0 : ℝ) < n := by linarith
  have hl := hN.lg_ge hv
  have hNN := hN.NN_pos hv
  have hφ0 : 0 < φ0 pp := by unfold φ0; linarith [hv.φ_pos]
  obtain ⟨hJne, hSj⟩ := mem_undJ.mp hSu
  have hS0ne : S0.Nonempty := Finset.card_pos.mp (by have := hS.s0_ge; omega)
  have hFS' := Flam_union hv hS I hE hSj (subset_refl _) (hS0ne.mono subset_union_right)
  -- `Δ_S ≥ c' log n`
  have hD6 := I.D6 D hE S hFS' j hj
  have hth : cc pp * lg n / (n * φ0 pp ^ 2) ≤ I.th2 D j := (mem_filter.mp hjs).2
  have hcc := ccp_lt_cc hv
  have hccp0 : 0 < ccp pp := lt_trans (c0max_pos hv) (c0max_lt_ccp hv)
  have hcpos : 0 < cc pp := lt_trans hccp0 hcc
  have hΔ : ccp pp * lg n ≤ I.DelS D S := by
    have h1 : NN n * φ0 pp ^ 2 * (cc pp * lg n / (n * φ0 pp ^ 2)) ≤ I.DelS D S :=
      le_trans (mul_le_mul_of_nonneg_left hth (by positivity)) hD6
    have h2 : NN n * φ0 pp ^ 2 * (cc pp * lg n / (n * φ0 pp ^ 2)) = (1 - 1 / (n : ℝ)) * cc pp * lg n := by
      unfold NN; field_simp
    have h3 := hN.c_ge
    have : ccp pp * lg n ≤ (1 - 1 / (n : ℝ)) * cc pp * lg n := by
      have := mul_le_mul_of_nonneg_right h3 (by linarith : (0 : ℝ) ≤ lg n); linarith
    linarith
  -- `N_S ≤ Δ_S / 4`
  have hS5 := S5 hv hS I hD hSu
  have hio := hN.iota_le _ (hS.s0_mem hv)
  have hNS : I.NS D S ≤ I.DelS D S / 4 := by
    have : pp.vk * (1 + iota pp S0.card n) * Cst pp S0.card * lg n ≤ ccp pp / 4 * lg n := by
      have : pp.vk * (1 + iota pp S0.card n) * Cst pp S0.card = (1 + iota pp S0.card n) * (4 * pp.vk * Cst pp S0.card) / 4 := by
        ring
      rw [this]; gcongr
    linarith
  -- `V_S / 8 ≥ c' log n / 32`
  have hV0 := I.VS_nonneg D hE S
  have hΔ0 := I.DelS_nonneg D hE S
  have hNS0 := I.NS_nonneg D hE S
  have hsq := I.sqrtV D hE S
  have hsN : Real.sqrt (I.NS D S) ≤ Real.sqrt (I.DelS D S) / 2 := by
    rw [show Real.sqrt (I.DelS D S) / 2 = Real.sqrt (I.DelS D S / 4) by
      rw [Real.sqrt_div' _ (by norm_num : (0:ℝ) ≤ 4), show Real.sqrt 4 = 2 by
        rw [show (4:ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]]
    exact Real.sqrt_le_sqrt hNS
  have hsV : Real.sqrt (I.DelS D S) / 2 ≤ Real.sqrt (I.VS D S) := by linarith
  have hV : I.DelS D S / 4 ≤ I.VS D S := by
    have h0 : 0 ≤ Real.sqrt (I.DelS D S) / 2 := by positivity
    have := mul_le_mul hsV hsV h0 (le_trans h0 hsV)
    rw [Real.mul_self_sqrt hV0] at this
    have e : Real.sqrt (I.DelS D S) / 2 * (Real.sqrt (I.DelS D S) / 2) = I.DelS D S / 4 := by
      rw [div_mul_div_comm, Real.mul_self_sqrt hΔ0]; norm_num
    linarith
  have hmin : ccp pp / 32 * lg n ≤ min (I.VS D S / 8) (n / 5) :=
    le_min (by linarith) hN.n5
  -- the factor `(2p)^{|J|} (n+1)^{|J|/2} ≤ n^{s₀(A+1)}` and `c'/32 > s₀(A+1) + 2`
  have hU2 := U2 hv hS I hE hSu
  set d := (S0 \ S).card with hd
  have hdS : (d : ℝ) ≤ S0.card := by exact_mod_cast card_le_card sdiff_subset
  have hd0 : (0 : ℝ) ≤ d := Nat.cast_nonneg _
  have hp0 : (0 : ℝ) < p := by exact_mod_cast (lt_of_lt_of_le two_pos hS.p_ge)
  have hlp := hS.logp_le hv
  have hsig := signal_const_lt hv S0.card hS.s0_ge hS.s0_le
  have h2n : Real.log 2 + Real.log ((n : ℝ) + 1) / 2 ≤ lg n := by
    have h := Real.log_le_log (by positivity) (show (4 : ℝ) * (n + 1) ≤ (n : ℝ) ^ 2 by nlinarith)
    rw [Real.log_mul (by norm_num) (by positivity), Real.log_pow, show (4 : ℝ) = 2 ^ 2 by norm_num,
      Real.log_pow] at h
    unfold lg; push_cast at h; linarith
  have hfac : (2 * (p : ℝ)) ^ d * ((n : ℝ) + 1) ^ ((d : ℝ) / 2) ≤
      Real.exp (S0.card * (pp.A + 1) * lg n) := by
    rw [← Real.exp_log (by positivity : 0 < (2 * (p : ℝ)) ^ d * ((n : ℝ) + 1) ^ ((d : ℝ) / 2))]
    apply Real.exp_le_exp.mpr
    rw [Real.log_mul (by positivity) (by positivity), Real.log_pow, Real.log_rpow (by positivity),
      Real.log_mul (by norm_num) hp0.ne']
    have hA := hv.A_pos
    have : (d : ℝ) * (Real.log 2 + Real.log p) + d / 2 * Real.log ((n : ℝ) + 1) ≤ d * ((pp.A + 1) * lg n) := by
      have : Real.log 2 + Real.log p + Real.log ((n : ℝ) + 1) / 2 ≤ (pp.A + 1) * lg n := by linarith
      nlinarith
    have : (d : ℝ) * ((pp.A + 1) * lg n) ≤ S0.card * ((pp.A + 1) * lg n) :=
      mul_le_mul_of_nonneg_right hdS (by have := hS.lg_pos hv; positivity)
    nlinarith
  calc I.ell D S / I.ell D (S ∪ S0) ≤ (2 * (p : ℝ)) ^ d * ((n : ℝ) + 1) ^ ((d : ℝ) / 2)
        * Real.exp (-min (I.VS D S / 8) (n / 5) + rho pp n) := hU2
    _ ≤ Real.exp (S0.card * (pp.A + 1) * lg n) * Real.exp (-(ccp pp / 32 * lg n) + rho pp n) := by
        gcongr
    _ ≤ Real.exp (rho pp n + lg n * (-2)) := by
        rw [← Real.exp_add]; apply Real.exp_le_exp.mpr
        have hl0 : 0 < lg n := by linarith
        have : ((S0.card : ℝ) * (pp.A + 1) + 2) * lg n ≤ ccp pp / 32 * lg n := by
          apply mul_le_mul_of_nonneg_right _ hl0.le; linarith
        nlinarith
    _ = Real.exp (rho pp n) * (n : ℝ) ^ (-(2 : ℝ)) := by
        rw [Real.exp_add, Real.rpow_def_of_pos hn0]; rfl

/-- `BF_J := ℓ(S₀ ∪ J)/ℓ(S₀)`. -/
def BF (I : P1SelAt pp n p S0 m μ bj varw) (D : Data n p) (J : Finset (Fin p)) : ℝ :=
  I.ell D (S0 ∪ J) / I.ell D S0

/-- `(2p)^{s₀} (n+1)^{s₀/2}` (the constant of (D11)). -/
def D11c (n p s0 : ℕ) : ℝ := (2 * (p : ℝ)) ^ s0 * ((n : ℝ) + 1) ^ ((s0 : ℝ) / 2)

/-- `Z_n := (2p)^{s₀} (n+1)^{s₀/2} Υ_n^{>j_*}`. -/
def Zn (I : P1SelAt pp n p S0 m μ bj varw) (D : Data n p) : ℝ :=
  D11c n p S0.card * Ups I (js pp S0.card) D

/-- **Lemma 3.5 (assembling).** If `ℓ(S)/ℓ(S') ≤ κ_n` for every `S ∈ 𝒰` with `|J'(S)| ≤ j_*`, then on `𝒢_n`
`∑_{S ∈ 𝒰} ℓ(S)/ℓ(S₀) ≤ 2^{s₀} κ_n (1 + Υ_n^{>0}) + 2^{s₀} Z_n`. -/
lemma lem3_5 (hv : pp.Valid) (hS : Stand pp n p S0 m) (I : P1SelAt pp n p S0 m μ bj varw)
    {D : Data n p} (hD : D ∈ Gn I) (U : Finset (Finset (Fin p))) (hU : ∀ S ∈ U, S ∈ Omw p m)
    {κ : ℝ} (hκ0 : 0 ≤ κ) (hκ : ∀ S ∈ U, (S \ S0).card ≤ js pp S0.card → I.ell D S / I.ell D (S ∪ S0) ≤ κ) :
    ∑ S ∈ U, I.ell D S / I.ell D S0 ≤
      2 ^ S0.card * κ * (1 + Ups I 0 D) + 2 ^ S0.card * Zn I D := by
  classical
  have hE := hD.1
  have hBF0 : ∀ J, 0 ≤ BF I D J := fun J => div_nonneg (I.ell_pos D hE _).le (I.ell_pos D hE _).le
  have hD11 : ∀ S, I.ell D S / I.ell D (S ∪ S0) ≤ D11c n p S0.card := fun S => I.D11 D hE S
  have hD11c0 : 0 ≤ D11c n p S0.card := by unfold D11c; positivity
  set h : Finset (Fin p) → ℝ := fun J =>
    if J.card ≤ js pp S0.card then κ * BF I D J else D11c n p S0.card * BF I D J with hh
  have hh0 : ∀ J, 0 ≤ h J := by intro J; simp only [hh]; split_ifs <;> exact mul_nonneg (by assumption) (hBF0 J)
  -- pointwise: `ℓ(S)/ℓ(S₀) = ℓ(S)/ℓ(S') · BF_{J'(S)} ≤ h(J'(S))`
  have hpt : ∀ S ∈ U, I.ell D S / I.ell D S0 ≤ h (S \ S0) := by
    intro S hSU
    have hS' : S0 ∪ (S \ S0) = S ∪ S0 := by rw [union_sdiff_self_eq_union, union_comm]
    have heq : I.ell D S / I.ell D S0 = (I.ell D S / I.ell D (S ∪ S0)) * BF I D (S \ S0) := by
      unfold BF; rw [hS']; have := I.ell_pos D hE (S ∪ S0); field_simp
    rw [heq]; simp only [hh]
    split_ifs with hc
    · exact mul_le_mul_of_nonneg_right (hκ S hSU hc) (hBF0 _)
    · exact mul_le_mul_of_nonneg_right (hD11 S) (hBF0 _)
  -- fibres of `S ↦ J'(S)` have at most `2^{s₀}` elements
  have hfib : ∀ J, (U.filter fun S => S \ S0 = J).card ≤ 2 ^ S0.card := by
    intro J
    have hinj : Set.InjOn (fun S => S ∩ S0) (U.filter fun S => S \ S0 = J) := by
      intro S hS1 T hT1 hST
      simp only [coe_filter, Set.mem_setOf_eq] at hS1 hT1
      simp only at hST
      rw [← sdiff_union_inter S S0, ← sdiff_union_inter T S0, hS1.2, hT1.2, hST]
    calc (U.filter fun S => S \ S0 = J).card ≤ S0.powerset.card :=
          card_le_card_of_injOn _ (fun S _ => mem_powerset.mpr inter_subset_right) hinj
      _ = 2 ^ S0.card := card_powerset _
  set A := (univ \ S0).powerset.filter fun J => J.card ≤ m with hA
  have himg : U.image (fun S => S \ S0) ⊆ A := by
    intro J hJ
    obtain ⟨S, hSU, rfl⟩ := mem_image.mp hJ
    have hm : S.card ≤ m := (mem_filter.mp (hU S hSU)).2
    simp only [hA, mem_filter, mem_powerset]
    exact ⟨sdiff_subset_sdiff (subset_univ _) (subset_refl _), le_trans (card_le_card sdiff_subset) hm⟩
  have hstep1 : ∑ S ∈ U, I.ell D S / I.ell D S0 ≤ 2 ^ S0.card * ∑ J ∈ A, h J := by
    calc ∑ S ∈ U, I.ell D S / I.ell D S0 ≤ ∑ S ∈ U, h (S \ S0) := sum_le_sum hpt
      _ = ∑ J ∈ U.image (fun S => S \ S0), (U.filter fun S => S \ S0 = J).card • h J := sum_comp _ _
      _ ≤ ∑ J ∈ U.image (fun S => S \ S0), 2 ^ S0.card * h J := by
          apply sum_le_sum; intro J _; rw [nsmul_eq_mul]
          exact mul_le_mul_of_nonneg_right (by exact_mod_cast hfib J) (hh0 J)
      _ = 2 ^ S0.card * ∑ J ∈ U.image (fun S => S \ S0), h J := by rw [mul_sum]
      _ ≤ 2 ^ S0.card * ∑ J ∈ A, h J := by
          exact mul_le_mul_of_nonneg_left (sum_le_sum_of_subset_of_nonneg himg (fun J _ _ => hh0 J)) (by positivity)
  -- split `A` by `|J| ≤ j_*`
  have hsplit : ∑ J ∈ A, h J = κ * ∑ J ∈ A.filter (fun J => J.card ≤ js pp S0.card), BF I D J
      + D11c n p S0.card * ∑ J ∈ A.filter (fun J => ¬ J.card ≤ js pp S0.card), BF I D J := by
    simp only [hh]; rw [sum_ite, mul_sum, mul_sum]
  -- small `J`: `∑ BF_J ≤ 1 + Υ^{>0}` (Lemma 3.2; `BF_∅ = 1`)
  have hsmall : ∑ J ∈ A.filter (fun J => J.card ≤ js pp S0.card), BF I D J ≤ 1 + Ups I 0 D := by
    have hterm : ∀ J ∈ A.filter (fun J => J.card ≤ js pp S0.card),
        BF I D J ≤ (if J = ∅ then 1 else 0) + (if J ∈ supJ p S0 m 0 then upsTerm I D J else 0) := by
      intro J hJ
      have hJA := (mem_filter.mp hJ).1
      simp only [hA, mem_filter, mem_powerset] at hJA
      by_cases h0 : J = ∅
      · subst h0; unfold BF; simp only [union_empty, if_true]
        rw [div_self (I.ell_pos D hE S0).ne']
        have : (∅ : Finset (Fin p)) ∉ supJ p S0 m 0 := by rw [mem_supJ]; simp
        simp [this]
      · have hJs : J ∈ supJ p S0 m 0 := by
          rw [mem_supJ]
          refine ⟨?_, Finset.card_pos.mpr (Finset.nonempty_iff_ne_empty.mpr h0), hJA.2⟩
          rw [Finset.subset_sdiff] at hJA; exact hJA.1.2
        rw [if_neg h0, if_pos hJs, zero_add]
        exact lem3_2 hv hS I hD hJs
    calc ∑ J ∈ A.filter (fun J => J.card ≤ js pp S0.card), BF I D J
        ≤ ∑ J ∈ A.filter (fun J => J.card ≤ js pp S0.card),
            ((if J = ∅ then 1 else 0) + (if J ∈ supJ p S0 m 0 then upsTerm I D J else 0)) := sum_le_sum hterm
      _ = (∑ J ∈ A.filter (fun J => J.card ≤ js pp S0.card), (if J = ∅ then (1 : ℝ) else 0))
          + ∑ J ∈ A.filter (fun J => J.card ≤ js pp S0.card), (if J ∈ supJ p S0 m 0 then upsTerm I D J else 0) :=
          sum_add_distrib
      _ ≤ 1 + Ups I 0 D := by
          gcongr
          · rw [sum_ite_eq']; split_ifs <;> norm_num
          · rw [sum_ite_mem]; unfold Ups
            exact sum_le_sum_of_subset_of_nonneg inter_subset_right (fun J _ _ => upsTerm_nonneg I hv D J)
  -- large `J`: `∑ BF_J ≤ Υ^{>j_*}`
  have hlarge : ∑ J ∈ A.filter (fun J => ¬ J.card ≤ js pp S0.card), BF I D J ≤ Ups I (js pp S0.card) D := by
    unfold Ups
    have hsub : A.filter (fun J => ¬ J.card ≤ js pp S0.card) ⊆ supJ p S0 m (js pp S0.card) := by
      intro J hJ
      obtain ⟨hJA, hJc⟩ := mem_filter.mp hJ
      simp only [hA, mem_filter, mem_powerset] at hJA
      rw [mem_supJ]
      refine ⟨?_, by omega, hJA.2⟩
      rw [Finset.subset_sdiff] at hJA; exact hJA.1.2
    calc ∑ J ∈ A.filter (fun J => ¬ J.card ≤ js pp S0.card), BF I D J
        ≤ ∑ J ∈ A.filter (fun J => ¬ J.card ≤ js pp S0.card), upsTerm I D J := by
          apply sum_le_sum; intro J hJ
          have := hsub hJ
          obtain ⟨h1, h2, h3⟩ := mem_supJ.mp this
          exact lem3_2 hv hS I hD (mem_supJ.mpr ⟨h1, by omega, h3⟩)
      _ ≤ _ := sum_le_sum_of_subset_of_nonneg hsub (fun J _ _ => upsTerm_nonneg I hv D J)
  calc ∑ S ∈ U, I.ell D S / I.ell D S0 ≤ 2 ^ S0.card * ∑ J ∈ A, h J := hstep1
    _ = 2 ^ S0.card * (κ * ∑ J ∈ A.filter (fun J => J.card ≤ js pp S0.card), BF I D J
          + D11c n p S0.card * ∑ J ∈ A.filter (fun J => ¬ J.card ≤ js pp S0.card), BF I D J) := by rw [hsplit]
    _ ≤ 2 ^ S0.card * (κ * (1 + Ups I 0 D) + D11c n p S0.card * Ups I (js pp S0.card) D) := by gcongr
    _ = _ := by unfold Zn; ring

/-- **Lemma 3.5, tail.** `P{Z_n > Θ r_{n,ϰ}} ≤ 4 e K_{s₀,j_*} Θ^{-1/2}` for `Θ ≥ 1` (with `p = n^a`, `a ≤ A`, kept
general: the comparison holds for every `2 ≤ p ≤ n^A`). -/
lemma lem3_5_tail (hv : pp.Valid) (hS : Stand pp n p S0 m) (I : P1SelAt pp n p S0 m μ bj varw)
    {Θ : ℝ} (hΘ : 1 ≤ Θ) :
    μ {D | Θ * rNKappa n p pp.vk < Zn I D} ≤
      ENNReal.ofReal (4 * Real.exp 1 * Ksel S0.card (js pp S0.card) * Θ ^ (-(1 / 2 : ℝ))) := by
  have hN := hS.nII
  have hl := hN.lg_ge hv
  have hn0 : (0 : ℝ) < n := by have := hN.n_ge hv; linarith
  have hp1 : 1 ≤ p := le_trans one_le_two hS.p_ge
  have hp0 : (0 : ℝ) < p := by exact_mod_cast (lt_of_lt_of_le two_pos hS.p_ge)
  have hrN := rN_pos pp.vk (by linarith) hp1
  have hq0 := qn_pos hv hS
  have hlam0 := hN.lam_pos hv
  have hCq := hv.Cq_pos
  set js0 := js pp S0.card with hjs0
  have hD11c : 0 < D11c n p S0.card := by unfold D11c; positivity
  -- `(2p)^{s₀}(n+1)^{s₀/2} q_n^{(j_*+1)/λ_n} ≤ r_{n,ϰ}`
  have hkey : D11c n p S0.card * qn pp p n ^ (((js0 : ℝ) + 1) / lam pp n) ≤ rNKappa n p pp.vk := by
    have hqq : qn pp p n ^ (((js0 : ℝ) + 1) / lam pp n) ≤ (Cq pp * rNKappa n p pp.vk) ^ (js0 + 1) := by
      rw [show ((js0 : ℝ) + 1) / lam pp n = 1 / lam pp n * ((js0 + 1 : ℕ) : ℝ) by push_cast; ring,
        Real.rpow_mul hq0.le, Real.rpow_natCast]
      exact pow_le_pow_left₀ (by positivity) (lem3_3b hv hS).1 _
    refine le_trans (mul_le_mul_of_nonneg_left hqq hD11c.le) ?_
    rw [← Real.log_le_log_iff (by positivity) hrN, Real.log_mul hD11c.ne' (by positivity), Real.log_pow,
      Real.log_mul hCq.ne' hrN.ne']
    -- the exponent of `n`: `𝖾(a) ≤ -ϑ`
    have hlp := hS.logp_le hv
    have hlp0 := (hS.logp_pos hv).le
    have hvk := hv.one_le_vk
    have hth := hv.th_pos
    have hjs : (pp.A + 1 / 2) * S0.card / th pp + 1 ≤ (js0 : ℝ) := js_ge hv S0.card
    have hs0 : (0 : ℝ) ≤ S0.card := Nat.cast_nonneg _
    set L := Real.log p with hL
    set u := lg n / 2 - (pp.vk - 1) * L with hu
    have hu1 : th pp * lg n ≤ u := by
      have : (pp.vk - 1) * L ≤ (pp.vk - 1) * (pp.A * lg n) := mul_le_mul_of_nonneg_left hlp (by linarith)
      rw [hu]; unfold th thetaKappa; nlinarith
    have hu0 : 0 < u := lt_of_lt_of_le (by have := hS.lg_pos hv; positivity) hu1
    have hid : (S0.card : ℝ) * (L + lg n / 2) * th pp ≤ (pp.A + 1 / 2) * S0.card * u := by
      have : (pp.A + 1 / 2) * u - th pp * (L + lg n / 2) = pp.vk * (pp.A * lg n - L) / 2 := by
        rw [hu]; unfold th thetaKappa; ring
      have : 0 ≤ pp.vk * (pp.A * lg n - L) / 2 := by
        apply div_nonneg _ (by norm_num); apply mul_nonneg (by linarith); linarith
      have h3 : 0 ≤ (pp.A + 1 / 2) * u - th pp * (L + lg n / 2) := by linarith
      nlinarith [mul_nonneg hs0 h3]
    have hexp : (S0.card : ℝ) * (L + lg n / 2) + th pp * lg n ≤ js0 * u := by
      have h1 : ((pp.A + 1 / 2) * S0.card / th pp + 1) * u ≤ js0 * u := mul_le_mul_of_nonneg_right hjs hu0.le
      have h2 : (S0.card : ℝ) * (L + lg n / 2) ≤ (pp.A + 1 / 2) * S0.card / th pp * u := by
        rw [div_mul_eq_mul_div, le_div_iff₀ hth]; linarith
      nlinarith
    -- the remaining factors: `2^{1.5 s₀} C_q^{j_*+1} (log n)^{ϰ j_*/2} n^{-ϑ} ≤ 1`
    have hc2 := hN.Cq2 _ (hS.s0_mem hv)
    have hpos2 : 0 < (2 : ℝ) ^ (1.5 * (pp.s : ℝ)) * Cq pp ^ (js0 + 1) * (n : ℝ) ^ (-th pp)
        * lg n ^ (pp.vk * js0 / 2) := by
      have := hS.lg_pos hv; positivity
    have hlc2 := Real.log_le_log hpos2 hc2
    rw [Real.log_one, Real.log_mul (by positivity) (by have := hS.lg_pos hv; positivity),
      Real.log_mul (by positivity) (by positivity), Real.log_mul (by positivity) (by positivity),
      Real.log_rpow (by norm_num), Real.log_pow, Real.log_rpow hn0, Real.log_rpow (by linarith)] at hlc2
    have hD11log : Real.log (D11c n p S0.card) ≤ 1.5 * S0.card * Real.log 2 + S0.card * L + S0.card / 2 * lg n := by
      unfold D11c
      rw [Real.log_mul (by positivity) (by positivity), Real.log_pow, Real.log_rpow (by positivity),
        Real.log_mul (by norm_num) hp0.ne', ← hL]
      have : Real.log ((n : ℝ) + 1) ≤ Real.log 2 + lg n := by
        unfold lg
        rw [← Real.log_mul (by norm_num) hn0.ne']
        exact Real.log_le_log (by positivity) (by have := hN.n_ge hv; linarith)
      nlinarith [mul_le_mul_of_nonneg_left this hs0]
    have hs : (S0.card : ℝ) ≤ pp.s := by exact_mod_cast hS.s0_le
    have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
    rw [log_rN pp.vk (by linarith) hp1, ← hL]
    have : 1.5 * (S0.card : ℝ) * Real.log 2 ≤ 1.5 * (pp.s : ℝ) * Real.log 2 := by gcongr
    change _ ≤ _ at hlc2
    have hll : Real.log n = lg n := rfl
    rw [hll] at hlc2
    have hju : (js0 : ℝ) * u = js0 * (lg n / 2 - (pp.vk - 1) * L) := by rw [hu]
    push_cast at hlc2 ⊢
    linarith
  have hsub : {D | Θ * rNKappa n p pp.vk < Zn I D} ⊆
      {D | Θ * qn pp p n ^ (((js0 : ℝ) + 1) / lam pp n) < Ups I js0 D} := by
    intro D hD
    simp only [Set.mem_setOf_eq, Zn] at hD ⊢
    rw [← hjs0] at hD
    have : Θ * (D11c n p S0.card * qn pp p n ^ (((js0 : ℝ) + 1) / lam pp n)) ≤ Θ * rNKappa n p pp.vk :=
      mul_le_mul_of_nonneg_left hkey (by linarith)
    by_contra hc; push_neg at hc
    have := mul_le_mul_of_nonneg_left hc hD11c.le
    nlinarith
  exact le_trans (measure_mono hsub) (lem3_3c hv hS I js0 hΘ)

/-- `log r_{n,ϰ} ≤ -ϑ log n + (ϰ/2) log log n`. -/
lemma rN_le_env (hv : pp.Valid) (hS : Stand pp n p S0 m) :
    rNKappa n p pp.vk ≤ (n : ℝ) ^ (-th pp) * lg n ^ (pp.vk / 2) := by
  have hl := hS.nII.lg_ge hv
  have hp1 : 1 ≤ p := le_trans one_le_two hS.p_ge
  have hn0 : (0 : ℝ) < n := by have := hS.nII.n_ge hv; linarith
  have hrN := rN_pos pp.vk (by linarith) hp1
  rw [← Real.log_le_log_iff hrN (by positivity), log_rN pp.vk (by linarith) hp1,
    Real.log_mul (by positivity) (by positivity), Real.log_rpow hn0, Real.log_rpow (by linarith)]
  have hlp := hS.logp_le hv
  have hvk := hv.one_le_vk
  have : (pp.vk - 1) * Real.log p ≤ (pp.vk - 1) * (pp.A * lg n) := mul_le_mul_of_nonneg_left hlp (by linarith)
  unfold th thetaKappa
  change _ ≤ -(1 / 2 - pp.A * (pp.vk - 1)) * lg n + _
  nlinarith

end GoodEvent

/-! ## §3.5 Proof of Part I(ii) -/

/-- `max_{1 ≤ s₀ ≤ s} max{K_{s₀,0}, K_{s₀,j_*(s₀)}}`. -/
def KselMax (s : ℕ) (A varkappa : ℝ) : ℝ :=
  (Finset.Icc 1 s).fold max 0 fun k => max (Ksel k 0) (Ksel k (j0kappa A varkappa k))

/-- `Θ_ε := max{1, (12 e K_max / ε)²}`, so that `4 e K_{s₀,j₁} Θ_ε^{-1/2} ≤ ε/3`. -/
def ThetaEps (ε : ℝ) (s : ℕ) (A varkappa : ℝ) : ℝ :=
  max 1 ((12 * Real.exp 1 * KselMax s A varkappa / ε) ^ 2)

/-- `K_ε := 2^s e (1 + Θ_ε C_q) + 2^s Θ_ε + Θ_ε C_q`; it depends only on `(ε, s, A, c_ψ, ϰ)`. -/
def Keps (ε : ℝ) (s : ℕ) (A cψ varkappa : ℝ) : ℝ :=
  2 ^ s * Real.exp 1 * (1 + ThetaEps ε s A varkappa * p1_CqSel A cψ varkappa)
    + 2 ^ s * ThetaEps ε s A varkappa + ThetaEps ε s A varkappa * p1_CqSel A cψ varkappa

lemma Ksel_le_max {s s0 : ℕ} (h1 : 1 ≤ s0) (hs : s0 ≤ s) (A varkappa : ℝ) :
    Ksel s0 0 ≤ KselMax s A varkappa ∧ Ksel s0 (j0kappa A varkappa s0) ≤ KselMax s A varkappa := by
  have h : max (Ksel s0 0) (Ksel s0 (j0kappa A varkappa s0)) ≤ KselMax s A varkappa := by
    unfold KselMax; rw [Finset.le_fold_max]; exact Or.inr ⟨s0, Finset.mem_Icc.mpr ⟨h1, hs⟩, le_rfl⟩
  exact ⟨le_trans (le_max_left _ _) h, le_trans (le_max_right _ _) h⟩

lemma tail_le_third {ε K Kmax : ℝ} (hε : 0 < ε) (hK : 0 < K) (hKm : K ≤ Kmax) {Θ : ℝ}
    (hΘ : (12 * Real.exp 1 * Kmax / ε) ^ 2 ≤ Θ) (hΘ1 : 1 ≤ Θ) :
    4 * Real.exp 1 * K * Θ ^ (-(1 / 2 : ℝ)) ≤ ε / 3 := by
  have he := Real.exp_pos 1
  have hKm0 : 0 < Kmax := lt_of_lt_of_le hK hKm
  have hs : 12 * Real.exp 1 * Kmax / ε ≤ Θ ^ (1 / 2 : ℝ) := by
    rw [← Real.sqrt_eq_rpow, ← Real.sqrt_sq (by positivity : 0 ≤ 12 * Real.exp 1 * Kmax / ε)]
    exact Real.sqrt_le_sqrt hΘ
  rw [Real.rpow_neg (by linarith)]
  have hp : 0 < Θ ^ (1 / 2 : ℝ) := by positivity
  rw [← div_eq_mul_inv, div_le_iff₀ hp]
  have : ε / 3 * (12 * Real.exp 1 * Kmax / ε) = 4 * Real.exp 1 * Kmax := by field_simp; ring
  calc 4 * Real.exp 1 * K ≤ 4 * Real.exp 1 * Kmax := by gcongr
    _ = ε / 3 * (12 * Real.exp 1 * Kmax / ε) := this.symm
    _ ≤ ε / 3 * Θ ^ (1 / 2 : ℝ) := by gcongr


section Assembly

variable {n p : ℕ} {S0 : Finset (Fin p)} {m : ℕ} {μ : Measure (Data n p)} {bj : Fin p → ℝ}
  {varw : (Fin p → ℝ) → ℝ}

/-- The two tail events of §3.5: `{Υ_n^{>0} > Θ q_n^{1/λ_n}}` and `{Z_n > Θ r_{n,ϰ}}`. -/
def tailEv (I : P1SelAt pp n p S0 m μ bj varw) (Θ : ℝ) : Set (Data n p) :=
  {D | Θ * qn pp p n ^ ((((0 : ℕ) : ℝ) + 1) / lam pp n) < Ups I 0 D} ∪
    {D | Θ * rNKappa n p pp.vk < Zn I D}

/-- `P(𝒢_nᶜ ∪ tails) ≤ 12/n + 2 · 4 e K Θ_ε^{-1/2} ≤ ε` for `n ≥ 36/ε`. -/
lemma bad_prob (hv : pp.Valid) (hS : Stand pp n p S0 m) (I : P1SelAt pp n p S0 m μ bj varw)
    {ε : ℝ} (hε : 0 < ε) (hn : 36 / ε ≤ n) :
    μ ((Gn I)ᶜ ∪ tailEv I (ThetaEps ε pp.s pp.A pp.vk)) ≤ ENNReal.ofReal ε := by
  set Θ := ThetaEps ε pp.s pp.A pp.vk
  have hΘ1 : 1 ≤ Θ := le_max_left _ _
  have hΘ2 : (12 * Real.exp 1 * KselMax pp.s pp.A pp.vk / ε) ^ 2 ≤ Θ := le_max_right _ _
  obtain ⟨hK0, hKj⟩ := Ksel_le_max hS.s0_ge hS.s0_le pp.A pp.vk
  have h1 := lem3_1_prob hv hS I
  have h2 := lem3_3c hv hS I 0 hΘ1
  have h3 := lem3_5_tail hv hS I hΘ1
  have hn0 : (0 : ℝ) < n := lt_of_lt_of_le (by positivity) hn
  have e1 : 12 / (n : ℝ) ≤ ε / 3 := by
    rw [div_le_iff₀ hn0]; rw [div_le_iff₀ hε] at hn; linarith
  have e2 := tail_le_third hε (Ksel_pos _ _) hK0 hΘ2 hΘ1
  have e3 := tail_le_third hε (Ksel_pos _ _) hKj hΘ2 hΘ1
  calc μ ((Gn I)ᶜ ∪ tailEv I Θ)
      ≤ μ (Gn I)ᶜ + (μ {D | Θ * qn pp p n ^ ((((0 : ℕ) : ℝ) + 1) / lam pp n) < Ups I 0 D}
          + μ {D | Θ * rNKappa n p pp.vk < Zn I D}) :=
        le_trans (measure_union_le _ _) (add_le_add le_rfl (measure_union_le _ _))
    _ ≤ ENNReal.ofReal (12 / n) + (ENNReal.ofReal (4 * Real.exp 1 * Ksel S0.card 0 * Θ ^ (-(1 / 2 : ℝ)))
          + ENNReal.ofReal (4 * Real.exp 1 * Ksel S0.card (js pp S0.card) * Θ ^ (-(1 / 2 : ℝ)))) :=
        add_le_add h1 (add_le_add h2 h3)
    _ ≤ ENNReal.ofReal (ε / 3) + (ENNReal.ofReal (ε / 3) + ENNReal.ofReal (ε / 3)) :=
        add_le_add (ENNReal.ofReal_le_ofReal e1)
          (add_le_add (ENNReal.ofReal_le_ofReal e2) (ENNReal.ofReal_le_ofReal e3))
    _ = ENNReal.ofReal ε := by
        rw [← ENNReal.ofReal_add (by positivity) (by positivity), ← ENNReal.ofReal_add (by positivity) (by positivity)]
        congr 1; ring

/-- Off the tail events: `Υ^{>0} ≤ Θ C_q r_{n,ϰ}` and
`2^{s₀} e^{ρ_n} n^{-2} (1 + Υ^{>0}) + 2^{s₀} Z_n ≤ (2^s e (1 + Θ C_q) + 2^s Θ) r_{n,ϰ}`. -/
lemma good_bound (hv : pp.Valid) (hS : Stand pp n p S0 m) (I : P1SelAt pp n p S0 m μ bj varw)
    {Θ : ℝ} (hΘ1 : 1 ≤ Θ) {D : Data n p} (hD : D ∈ I.Ecal) (hT : D ∉ tailEv I Θ) :
    Ups I 0 D ≤ Θ * Cq pp * rNKappa n p pp.vk ∧
      2 ^ S0.card * (Real.exp (rho pp n) * (n : ℝ) ^ (-(2 : ℝ))) * (1 + Ups I 0 D) + 2 ^ S0.card * Zn I D ≤
        (2 ^ pp.s * Real.exp 1 * (1 + Θ * Cq pp) + 2 ^ pp.s * Θ) * rNKappa n p pp.vk := by
  simp only [tailEv, Set.mem_union, Set.mem_setOf_eq, not_or, not_lt] at hT
  obtain ⟨h2, h3⟩ := hT
  have hb := (lem3_3b hv hS).1
  have hq0 := qn_pos hv hS
  have hp1 : 1 ≤ p := le_trans one_le_two hS.p_ge
  have hl := hS.nII.lg_ge hv
  have hr0 := rN_pos pp.vk (by linarith) hp1
  have hr1 := rN_le_one hv hS
  have hn2 := inv_sq_le_rN hv hS
  have hCq := hv.Cq_pos
  have hU0 := Ups_nonneg I hv 0 D
  have hU : Ups I 0 D ≤ Θ * Cq pp * rNKappa n p pp.vk := by
    rw [Nat.cast_zero, zero_add] at h2
    calc Ups I 0 D ≤ Θ * qn pp p n ^ (1 / lam pp n) := h2
      _ ≤ Θ * (Cq pp * rNKappa n p pp.vk) := by gcongr
      _ = _ := by ring
  refine ⟨hU, ?_⟩
  have hρ : Real.exp (rho pp n) ≤ Real.exp 1 := Real.exp_le_exp.mpr hS.nII.rho_le
  have hn0 : (0 : ℝ) < n := by have := hS.nII.n_ge hv; linarith
  have h2s : (2 : ℝ) ^ S0.card ≤ 2 ^ pp.s := pow_le_pow_right₀ one_le_two hS.s0_le
  have hκ : Real.exp (rho pp n) * (n : ℝ) ^ (-(2 : ℝ)) ≤ Real.exp 1 * rNKappa n p pp.vk :=
    mul_le_mul hρ hn2 (by positivity) (Real.exp_pos 1).le
  have h1U : 1 + Ups I 0 D ≤ 1 + Θ * Cq pp := by
    have : Θ * Cq pp * rNKappa n p pp.vk ≤ Θ * Cq pp := by
      have : 0 ≤ Θ * Cq pp := by positivity
      nlinarith
    linarith
  have hZ : Zn I D ≤ Θ * rNKappa n p pp.vk := h3
  have t1 : 2 ^ S0.card * (Real.exp (rho pp n) * (n : ℝ) ^ (-(2 : ℝ))) * (1 + Ups I 0 D) ≤
      2 ^ pp.s * (Real.exp 1 * rNKappa n p pp.vk) * (1 + Θ * Cq pp) := by
    apply mul_le_mul (mul_le_mul h2s hκ (by positivity) (by positivity)) h1U (by linarith) (by positivity)
  have t2 : 2 ^ S0.card * Zn I D ≤ 2 ^ pp.s * (Θ * rNKappa n p pp.vk) := by
    have hZ0 : 0 ≤ Zn I D := by
      unfold Zn D11c; have := Ups_nonneg I hv (js pp S0.card) D
      have : (0 : ℝ) < p := by exact_mod_cast hp1
      positivity
    exact mul_le_mul h2s hZ hZ0 (by positivity)
  nlinarith

/-- The underfitting sum through Lemma 3.5 with `κ_n = e^{ρ_n} n^{-2}` from `(U3)`. -/
lemma under_bound (hv : pp.Valid) (hS : Stand pp n p S0 m) (I : P1SelAt pp n p S0 m μ bj varw)
    {D : Data n p} (hD : D ∈ Gn I) (U : Finset (Finset (Fin p))) (hU : ∀ S ∈ U, S ∈ Omw p m)
    (hUj : ∀ S ∈ U, ∃ j ∈ S0 \ S, j ∈ Jsamp I D) :
    ∑ S ∈ U, I.ell D S / I.ell D S0 ≤
      2 ^ S0.card * (Real.exp (rho pp n) * (n : ℝ) ^ (-(2 : ℝ))) * (1 + Ups I 0 D) + 2 ^ S0.card * Zn I D := by
  have hn0 : (0 : ℝ) < n := by have := hS.nII.n_ge hv; linarith
  refine lem3_5 hv hS I hD U hU (by positivity) ?_
  intro S hSU hSj
  obtain ⟨j, hj, hjs⟩ := hUj S hSU
  exact U3 hv hS I hD (mem_undJ.mpr ⟨⟨j, hj⟩, hSj⟩) hj hjs

/-- Supersets: `∑_{S ∈ Ω^w, S ⊋ S₀} ℓ(S)/ℓ(S₀) ≤ Υ_n^{>0}` (Lemma 3.2). -/
lemma super_bound (hv : pp.Valid) (hS : Stand pp n p S0 m) (I : P1SelAt pp n p S0 m μ bj varw)
    {D : Data n p} (hD : D ∈ Gn I) :
    ∑ S ∈ (Omw p m).filter (fun S => S0 ⊆ S ∧ S ≠ S0), I.ell D S / I.ell D S0 ≤ Ups I 0 D := by
  classical
  set U := (Omw p m).filter (fun S => S0 ⊆ S ∧ S ≠ S0)
  have hmem : ∀ S ∈ U, S \ S0 ∈ supJ p S0 m 0 := by
    intro S hS'
    obtain ⟨hSO, h0, hne⟩ := by simpa [U, Omw] using hS'
    rw [mem_supJ]
    refine ⟨sdiff_disjoint, ?_, le_trans (card_le_card sdiff_subset) hSO⟩
    apply Finset.card_pos.mpr
    rw [Finset.sdiff_nonempty]
    intro hSS; exact hne (subset_antisymm hSS h0)
  have hinj : Set.InjOn (fun S => S \ S0) U := by
    intro S hS1 T hT1 hST
    have h1 : S0 ⊆ S := (mem_filter.mp hS1).2.1
    have h2 : S0 ⊆ T := (mem_filter.mp hT1).2.1
    simp only at hST
    rw [← union_sdiff_of_subset h1, ← union_sdiff_of_subset h2, hST]
  calc ∑ S ∈ U, I.ell D S / I.ell D S0 = ∑ S ∈ U, BF I D (S \ S0) := by
        apply sum_congr rfl; intro S hS'
        unfold BF; rw [union_sdiff_of_subset (mem_filter.mp hS').2.1]
    _ ≤ ∑ S ∈ U, upsTerm I D (S \ S0) := sum_le_sum fun S hS' => lem3_2 hv hS I hD (hmem S hS')
    _ = ∑ J ∈ U.image (fun S => S \ S0), upsTerm I D J := (sum_image hinj).symm
    _ ≤ ∑ J ∈ supJ p S0 m 0, upsTerm I D J := by
        apply sum_le_sum_of_subset_of_nonneg _ (fun J _ _ => upsTerm_nonneg I hv D J)
        intro J hJ; obtain ⟨S, hS', rfl⟩ := mem_image.mp hJ; exact hmem S hS'
    _ = Ups I 0 D := rfl

end Assembly

/-- **Corollary 2G, Part I(ii), core in reduced units (`α = 0`, `σ = 1`; `A4_cor2g_part1.tex` §3.5).**
For every `ε > 0`, with `K_ε := Keps ε s A c_ψ ϰ` (depending only on `(ε, s, A, c_ψ, ϰ)`, not on `c_w`, `mbar`, or
the law): (a) `P{Exceptional ∨ K_ε r_{n,ϰ} < 1 - Π^w(S ⊇ J_n ∣ D)} ≤ ε` from some `n_ε` on; (b) under A7′(b) from
`n_β` on, `P{Exceptional ∨ K_ε r_{n,ϰ} < 1 - Π^w(S₀ ∣ D)} ≤ ε` and, for every tie rule `hpm`,
`P{Exceptional ∨ HPM^w ≠ S₀ ∨ MPM^w ≠ S₀} ≤ ε`, from some `n_ε` on. The prerequisites are the explicit structure
`P1SelInputs`. -/
theorem cor2g_part1_select_reduced (pp : SelPar) (hv : pp.Valid) (tr : TruthSeq)
    (P : ∀ n, Measure (Data n (tr.p n))) (mbar : ℕ → ℕ)
    (hmbar : ∀ n : ℕ, (pp.s : ℝ) ≤ pp.cw * Real.log n → pp.s ≤ mbar n ∧ (mbar n : ℝ) ≤ pp.cw * Real.log n)
    (hsp : Sparsity tr pp.s) (hs1 : ∀ n : ℕ, 1 ≤ (tr.S0 n).card) (hdim : Dimension tr pp.A)
    (I : P1SelInputs pp tr P mbar) (ε : ℝ) (hε : 0 < ε) :
    (∃ nε : ℕ, ∀ n : ℕ, nε ≤ n →
      P n {D | Exceptional D ∨
          Keps ε pp.s pp.A pp.cψ pp.vk * rNKappa n (tr.p n) pp.vk <
            1 - postProbCap D (mbar n) (fun S _ _ => Jsel tr pp.φ pp.Cβ n ⊆ S)} ≤ ENNReal.ofReal ε) ∧
    (∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr pp.φ pp.Cβ n) →
      ∃ nε : ℕ, ∀ n : ℕ, nε ≤ n →
        P n {D | Exceptional D ∨
            Keps ε pp.s pp.A pp.cψ pp.vk * rNKappa n (tr.p n) pp.vk < 1 - postModelCap D (mbar n) (tr.S0 n)}
          ≤ ENNReal.ofReal ε ∧
        ∀ hpm : Data n (tr.p n) → Finset (Fin (tr.p n)),
          (∀ D, ¬ Exceptional D → IsHPMCap D (mbar n) (hpm D)) →
          P n {D | Exceptional D ∨ hpm D ≠ tr.S0 n ∨ mpmCap D (mbar n) ≠ tr.S0 n} ≤ ENNReal.ofReal ε) := by
  classical
  obtain ⟨nII, hII⟩ := exists_nII hv
  set Θ := ThetaEps ε pp.s pp.A pp.vk with hΘd
  set Kε := Keps ε pp.s pp.A pp.cψ pp.vk with hKε
  have hΘ1 : 1 ≤ Θ := le_max_left _ _
  have hCq := hv.Cq_pos
  have hKε_eq : Kε = (2 ^ pp.s * Real.exp 1 * (1 + Θ * Cq pp) + 2 ^ pp.s * Θ) + Θ * Cq pp := rfl
  have hKε0 : 0 < Kε := by rw [hKε_eq]; positivity
  set N0 := max (max nII I.nIn) ⌈36 / ε⌉₊ with hN0
  have hStand : ∀ n, N0 ≤ n → Stand pp n (tr.p n) (tr.S0 n) (mbar n) := by
    intro n hn
    have hN := hII n (le_trans (le_trans (le_max_left _ _) (le_max_left _ _)) hn)
    have hn2 : 2 ≤ n := by
      have h := hN.n_ge hv
      exact_mod_cast (show (2 : ℝ) ≤ n by linarith)
    obtain ⟨hp2, hpA⟩ := hdim.bounds n hn2
    obtain ⟨hm1, hm2⟩ := hmbar n hN.cw_log
    exact ⟨hN, hp2, hpA, hs1 n, hsp.card_S0_le n, hm1, hm2⟩
  have hIn : ∀ n, N0 ≤ n → I.nIn ≤ n := fun n hn => le_trans (le_trans (le_max_right _ _) (le_max_left _ _)) hn
  have hεn : ∀ n, N0 ≤ n → 36 / ε ≤ (n : ℝ) := fun n hn =>
    le_trans (Nat.le_ceil _) (by exact_mod_cast le_trans (le_max_right _ _) hn)
  -- common: on `𝒢_n` off the tails, every underfitting family with a signal is small
  have hJsel : ∀ n, N0 ≤ n → ∀ (In : P1SelAt pp n (tr.p n) (tr.S0 n) (mbar n) (P n) (fun j => tr.beff n j)
      (fun w => variance (tr.wz n w) (tr.Px n))) (D : Data n (tr.p n)), D ∈ In.Ecal →
      Jsel tr pp.φ pp.Cβ n ⊆ Jsamp In D := by
    intro n hn In D hD
    have hS := hStand n hn
    have h3 : 3 ≤ n := by
      have h := hS.nII.n_ge hv
      exact_mod_cast (show (3 : ℝ) ≤ n by linarith)
    refine S6 hv In h3 (le_trans one_le_two hS.p_ge) hD (Finset.filter_subset _ _) ?_
    intro j hj
    unfold Jsel at hj
    exact (Finset.mem_filter.mp hj).2
  constructor
  · -- (a)
    refine ⟨N0, fun n hn => ?_⟩
    have hS := hStand n hn
    set In := I.at_n n (hIn n hn)
    refine le_trans (measure_mono ?_) (bad_prob hv hS In hε (hεn n hn))
    intro D hD
    by_contra hbad
    simp only [Set.mem_union, Set.mem_compl_iff, not_or, not_not] at hbad
    obtain ⟨hG, hT⟩ := hbad
    have hE := hG.1
    obtain ⟨_, hgood⟩ := good_bound hv hS In hΘ1 hE hT
    rcases hD with hD | hD
    · exact In.notExc D hE hD
    · set U := (Omw (tr.p n) (mbar n)).filter (fun S => ¬ Jsel tr pp.φ pp.Cβ n ⊆ S)
      have hpost := In.post_le D hE (fun S => Jsel tr pp.φ pp.Cβ n ⊆ S) U
        (fun S hS' hE' => mem_filter.mpr ⟨hS', hE'⟩)
      have hund := under_bound hv hS In hG U (fun S hS' => (mem_filter.mp hS').1) (by
        intro S hS'
        have hns := (mem_filter.mp hS').2
        obtain ⟨j, hjJ, hjS⟩ := Finset.not_subset.mp hns
        have hj0 : j ∈ tr.S0 n := Finset.filter_subset _ _ (by unfold Jsel at hjJ; exact hjJ)
        exact ⟨j, mem_sdiff.mpr ⟨hj0, hjS⟩, hJsel n hn In D hE hjJ⟩)
      have hr0 : 0 ≤ rNKappa n (tr.p n) pp.vk :=
        (rN_pos pp.vk (by have := hS.nII.lg_ge hv; linarith) (le_trans one_le_two hS.p_ge)).le
      have : Kε * rNKappa n (tr.p n) pp.vk ≥
          (2 ^ pp.s * Real.exp 1 * (1 + Θ * Cq pp) + 2 ^ pp.s * Θ) * rNKappa n (tr.p n) pp.vk := by
        rw [hKε_eq]; have : 0 ≤ Θ * Cq pp := by positivity
        nlinarith
      linarith
  · -- (b)
    intro nβ hβ
    obtain ⟨nh, hnh⟩ := Filter.eventually_atTop.mp
      (ev_rpow_small (pp.vk / 2) (th pp) Kε (1 / 4) hv.th_pos hKε0 (by norm_num))
    refine ⟨max (max N0 nβ) nh, fun n hn => ?_⟩
    have hn0 : N0 ≤ n := le_trans (le_trans (le_max_left _ _) (le_max_left _ _)) hn
    have hnβ : nβ ≤ n := le_trans (le_trans (le_max_right _ _) (le_max_left _ _)) hn
    have hnh' : nh ≤ n := le_trans (le_max_right _ _) hn
    have hS := hStand n hn0
    set In := I.at_n n (hIn n hn0)
    have hJS0 : Jsel tr pp.φ pp.Cβ n = tr.S0 n := by
      unfold Jsel; exact Finset.filter_true_of_mem (hβ n hnβ)
    -- on `𝒢_n` off the tails: `1 - Π^w(S₀) ≤ K_ε r_{n,ϰ}`
    have hmain : ∀ D, D ∈ Gn In → D ∉ tailEv In Θ →
        1 - postModelCap D (mbar n) (tr.S0 n) ≤ Kε * rNKappa n (tr.p n) pp.vk := by
      intro D hG hT
      have hE := hG.1
      obtain ⟨hU, hgood⟩ := good_bound hv hS In hΘ1 hE hT
      set Us := (Omw (tr.p n) (mbar n)).filter (fun S => tr.S0 n ⊆ S ∧ S ≠ tr.S0 n)
      set Uu := (Omw (tr.p n) (mbar n)).filter (fun S => ¬ tr.S0 n ⊆ S)
      have hpost := In.post_le D hE (fun S => S = tr.S0 n) (Us ∪ Uu) (by
        intro S hS' hne
        by_cases h : tr.S0 n ⊆ S
        · exact mem_union_left _ (mem_filter.mpr ⟨hS', h, hne⟩)
        · exact mem_union_right _ (mem_filter.mpr ⟨hS', h⟩))
      have hdisj : Disjoint Us Uu := Finset.disjoint_filter.mpr fun S _ h1 h2 => h2 h1.1
      rw [sum_union hdisj] at hpost
      have hsup : ∑ S ∈ Us, In.ell D S / In.ell D (tr.S0 n) ≤ Ups In 0 D := super_bound hv hS In hG
      have hund := under_bound hv hS In hG Uu (fun S hS' => (mem_filter.mp hS').1) (by
        intro S hS'
        have hns := (mem_filter.mp hS').2
        obtain ⟨j, hj0, hjS⟩ := Finset.not_subset.mp hns
        refine ⟨j, mem_sdiff.mpr ⟨hj0, hjS⟩, hJsel n hn0 In D hE ?_⟩
        rw [hJS0]; exact hj0)
      have hpm : postModelCap D (mbar n) (tr.S0 n) = postProbCap D (mbar n) (fun S _ _ => S = tr.S0 n) := rfl
      rw [hpm]
      rw [hKε_eq]
      linarith
    constructor
    · refine le_trans (measure_mono ?_) (bad_prob hv hS In hε (hεn n hn0))
      intro D hD
      by_contra hbad
      simp only [Set.mem_union, Set.mem_compl_iff, not_or, not_not] at hbad
      obtain ⟨hG, hT⟩ := hbad
      rcases hD with hD | hD
      · exact In.notExc D hG.1 hD
      · linarith [hmain D hG hT]
    · intro hpm hhpm
      refine le_trans (measure_mono ?_) (bad_prob hv hS In hε (hεn n hn0))
      intro D hD
      by_contra hbad
      simp only [Set.mem_union, Set.mem_compl_iff, not_or, not_not] at hbad
      obtain ⟨hG, hT⟩ := hbad
      have hE := hG.1
      have hnex := In.notExc D hE
      have h1 := hmain D hG hT
      have hsmall : Kε * rNKappa n (tr.p n) pp.vk ≤ 1 / 4 := by
        have h := hnh n hnh'
        have hr := rN_le_env hv hS
        calc Kε * rNKappa n (tr.p n) pp.vk ≤ Kε * ((n : ℝ) ^ (-th pp) * lg n ^ (pp.vk / 2)) := by gcongr
          _ = Kε * (n : ℝ) ^ (-th pp) * lg n ^ (pp.vk / 2) := by ring
          _ ≤ 1 / 4 := h
      have hhalf : 1 / 2 < postModelCap D (mbar n) (tr.S0 n) := by linarith
      obtain ⟨hmpm, hhpm'⟩ := I.D7 n D hnex hhalf
      have hh := hhpm' (hpm D) (hhpm D hnex)
      rcases hD with hD | hD | hD
      · exact hnex hD
      · exact hD hh
      · exact hD hmpm

end P1Sel

end Cor2G
end SmcBvs
