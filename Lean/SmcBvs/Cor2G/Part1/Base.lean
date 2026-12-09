import SmcBvs.Cor2G.Part1.Defs

/-!
# Corollary 2G, Part I: parameter types, sequences and the threshold predicate `n_I`

`LEAN_SKETCH_PART1.md` v5 §§2.2–2.5, §3, §4.1 (file **Base**). This file owns the parameter **types** and the
shared definitions that every later Part I module needs; their proofs live in `Part1/Thresholds.lean`.

* `P1Par` and its constant accessors (no `λ`, `Γ`, `C_A`, `ϰ̄_n`, `ω_n`, `λ₂`); `SelPar`, `SelPar.Valid`, `toP1Par`.
* The §2.2 sequences `q, δ_n, j₁, ϱ_n, ε₁, ε₂, ε₁^*, ε₂^*, ε₃^*, Δ_n, h_n, ς_n, 𝔮_n` (scale expressions use
  `(n : ℝ) - 1`, review note N2).
* The **definition** of the threshold predicate `CondI` ((a)–(e) of §3).
* The `K_{s₀,k}` family (`Ksel`, `sum_tail_le_Ksel`) and `rpow_sum_le`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Filter Topology

namespace SmcBvs
namespace Cor2G

/-! ## §2.1 The parameter record and its constant accessors -/

/-- The fixed parameters of Part I: `(s, A, L, c_ψ, κ̄, K, ϰ)` of the theorem and the window constant `c_w`. -/
structure P1Par where
  s : ℕ
  A : ℝ
  L : ℝ
  cψ : ℝ
  κbar : ℝ
  K : ℝ
  vk : ℝ
  cw : ℝ
  hA : 1 ≤ A
  hL : 1 ≤ L
  hcψ : 0 < cψ
  hκbar : 0 < κbar
  hK : 1 ≤ K
  hvk1 : 1 ≤ vk
  hvk2 : vk < 1 + 1 / (2 * A)
  hcw : 0 < cw

namespace P1Par

variable (P : P1Par)

/-- `ϑ = 1/2 - A(ϰ - 1)`. -/
def th : ℝ := thetaKappa P.A P.vk
def Cj : ℝ := p1_Cj P.A P.vk
/-- `C_W = 12[(s+1)(A+1)+1]`. -/
def CW : ℝ := p1_CW P.s P.A
/-- `C_𝔮 = (4 e C_W)^{ϰ/2}/(2 √c_D)`. -/
def Cq : ℝ := p1_Cq P.s P.A P.cψ P.vk
def CN : ℝ := p1_CN P.A
def Cd : ℝ := p1_Cd P.A P.vk
def CP : ℝ := p1_CP P.A P.vk
def Cx : ℝ := p1_Cx P.A P.vk
def Lam : ℝ := p1_Lambda P.A P.cψ P.κbar P.vk
def CQ : ℝ := p1_CQ P.A P.cψ P.κbar P.vk
def bbar : ℝ := p1_bbar P.κbar
def Cb : ℝ := p1_Cbeta' P.A P.cψ P.κbar P.K P.vk
def Cv : ℝ := p1_Cv P.A P.cψ P.κbar P.K P.vk
def CX : ℝ := p1_CX P.A P.cψ P.κbar P.K P.vk
def Cst : ℝ := p1_Cstar P.A P.cψ P.κbar P.K P.vk
def C5 : ℝ := p1_C5 P.s P.cψ P.κbar
def M0s : ℝ := p1_M0star P.s P.A P.cψ P.κbar
def ME : ℝ := p1_ME P.κbar
def MC : ℝ := p1_MC P.cψ P.κbar
def B : ℝ := p1_B P.cψ P.κbar
def g0 : ℝ := p1_g0 P.cψ
def cD : ℝ := p1_cD P.cψ
def rhow : ℝ := p1_rhow P.cψ P.κbar
/-- `ρ_u = 2(1 + 1/g₀)(M_E + 1)`. -/
def rhou : ℝ := p1_rhou P.cψ P.κbar
/-- `𝖻 = 4LK`. -/
def bS : ℝ := bSC P.L P.K
/-- Restated `C_R = {C_W (c_w + s + 1)}^{1/2}`. -/
def CR : ℝ := p1_CR P.s P.A P.cw
/-- The theorem constants: `c_H = 1/(4 C_⋆²)`, `M₀ = max{1, C_⋆² M_{0⋆}}` (unchanged). -/
def cH : ℝ := p1_cH P.A P.cψ P.κbar P.K P.vk
def M0 : ℝ := p1_M0 P.s P.A P.cψ P.κbar P.K P.vk

/-! ## §2.2 The sequences (N2: `(n : ℝ) - 1` throughout) -/

/-- The window `q = ⌊(c_w + s) log n⌋`. -/
def q (n : ℕ) : ℕ := p1_q P.s P.cw n
/-- The CP-A gap-fixed `δ_n`. -/
def dn (n : ℕ) : ℝ := p1_delta P.s P.A P.L P.cw n
/-- `j₁ = ⌈C_j t / log n⌉`. -/
def j1 (n : ℕ) (t : ℝ) : ℕ := ⌈P.Cj * t / Real.log n⌉₊
/-- `ϱ_n = 24 𝖻³ C_R³ (log n)³ / √n`. -/
def rho (n : ℕ) : ℝ := 24 * P.bS ^ 3 * P.CR ^ 3 * (Real.log n) ^ 3 / Real.sqrt n
/-- `ε₁ = 44 K² √(t/n)`. -/
def eps1 (n : ℕ) (t : ℝ) : ℝ := 44 * P.K ^ 2 * Real.sqrt (t / n)
/-- `ε₂ = ε₁ + 1.5 C_N (q log n + t)/n`. -/
def eps2 (n : ℕ) (t : ℝ) : ℝ := P.eps1 n t + 1.5 * P.CN * ((P.q n : ℝ) * Real.log n + t) / n
/-- `ε₁^*`: `ε₁` at `t = (log n)²`. -/
def eps1Star (n : ℕ) : ℝ := P.eps1 n ((Real.log n) ^ 2)
/-- `ε₂^*`: `ε₂` at `t = (log n)²`. -/
def eps2Star (n : ℕ) : ℝ := P.eps2 n ((Real.log n) ^ 2)
/-- `1 + ε₃^* = (n + 0.02)/(N(1 - ε₂^*))`, `N = n - 1`. -/
def eps3Star (n : ℕ) : ℝ := ((n : ℝ) + 0.02) / (((n : ℝ) - 1) * (1 - P.eps2Star n)) - 1
/-- `Δ_n = δ_n (3 C_R + 3K) log n`. -/
def Del (n : ℕ) : ℝ := P.dn n * (3 * P.CR + 3 * P.K) * Real.log n
/-- `h_n = 5 δ_n C_R² (log n)² + 2(2 C_R log n Δ_n + Δ_n²)`. -/
def hn (n : ℕ) : ℝ :=
  5 * P.dn n * P.CR ^ 2 * (Real.log n) ^ 2 + 2 * (2 * P.CR * Real.log n * P.Del n + P.Del n ^ 2)
/-- `ς_n = ½ ε₃^* (ρ_w + C_R² (log n)²) + ½ (1 + ε₃^*) h_n`. -/
def sig (n : ℕ) : ℝ :=
  (1 / 2) * P.eps3Star n * (P.rhow + P.CR ^ 2 * (Real.log n) ^ 2) + (1 / 2) * (1 + P.eps3Star n) * P.hn n
/-- `𝔮_n = 2^{-1/ϰ} p^{1-1/ϰ} [c_D(n+1)]^{-1/(2ϰ)} (4 e C_W log n)^{1/2}`. -/
def qSup (p n : ℕ) : ℝ :=
  (2 : ℝ) ^ (-(1 / P.vk)) * (p : ℝ) ^ (1 - 1 / P.vk) * (P.cD * ((n : ℝ) + 1)) ^ (-(1 / (2 * P.vk)))
    * Real.sqrt (4 * Real.exp 1 * P.CW * Real.log n)

end P1Par

/-! ## §3 The threshold `n_I`: conditions (a)–(e) -/

/-- Conditions (a)–(e) of §2.2 (sketch §3). None involves `p`, `s₀`, `m̄` or `t`. -/
structure CondI (P : P1Par) (n : ℕ) : Prop where
  a_exp : Real.exp 8 ≤ (n : ℝ)
  a_2s : 2 * P.s ≤ n
  a_cw : (P.s : ℝ) ≤ P.cw * Real.log n
  a_q1 : 1 ≤ P.q n
  a_sq : P.s ≤ P.q n
  b_d : P.dn n ≤ 1 / 8
  b_dK : P.dn n * P.K ≤ 1
  b_640 : 640 * P.K ^ 4 * (Real.log n) ^ 2 ≤ (n : ℝ)
  c_rho : P.rho n ≤ Real.log 2
  d1 : P.eps1Star n + 3 * ((P.s : ℝ) + 1) * P.CN * (Real.log n) ^ 2 / ((n : ℝ) - 1) ≤ 1 / 2
  d2 : P.eps2Star n ≤ 1 / 2
  d3 : P.hn n ≤ 1
  d4 : P.sig n ≤ Real.log 2
  d5 : P.bbar + P.B + ((n : ℝ) - 1) * (1 + P.eps1Star n) ≤ 2 * ((n : ℝ) - 1)
  d6_lam : (Real.log n) ^ 2 ≤ 8 * (n : ℝ) / P.Lam
  d6_Cv : P.Cv * Real.log n ≤ Real.sqrt n
  e_q : Real.exp P.s * P.Cq ^ (1 / P.vk) * (Real.log n) ^ (1 / 2 : ℝ) ≤
    (n : ℝ) ^ (3 * P.th / (4 * P.vk))
  e_two : 2 ≤ (n : ℝ) ^ (P.th / (4 * P.vk))

/-- Dot-notation alias: `P.CondI n` is `CondI P n` (the body is fully qualified so that it does not resolve to the
alias itself). -/
abbrev P1Par.CondI (P : P1Par) (n : ℕ) : Prop := _root_.SmcBvs.Cor2G.CondI P n

/-! ## Part I(ii) parameter types (moved from `Select.lean` 37–62 and `SelResid.lean` 379–395) -/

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

/-- The `P1Par` of a valid `SelPar` (same `s, A, L, c_ψ, κ̄, K, ϰ, c_w`). -/
abbrev toP1Par (pp : SelPar) (hv : pp.Valid) : P1Par where
  s := pp.s
  A := pp.A
  L := pp.L
  cψ := pp.cψ
  κbar := pp.κbar
  K := pp.K
  vk := pp.vk
  cw := pp.cw
  hA := hv.one_le_A
  hL := hv.one_le_L
  hcψ := hv.cψ_pos
  hκbar := hv.κbar_pos
  hK := hv.one_le_K
  hvk1 := hv.one_le_vk
  hvk2 := hv.vk_lt
  hcw := hv.cw_pos

/-! ## The `K_{s₀,k}` family (moved from `Select.lean` 151–253) -/

/-- `K_{s₀,j₁} := ∑_{i ≥ 0} (j₁ + 2 + i)^{s₀} 2^{-i}`. -/
def Ksel (s0 j1 : ℕ) : ℝ := ∑' i : ℕ, ((j1 + 2 + i : ℝ) ^ s0 * (2 : ℝ) ^ (-(i : ℤ)))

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

/-! ## `rpow_sum_le` (moved from `Select.lean` 1864–1880) -/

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

end Cor2G
end SmcBvs
