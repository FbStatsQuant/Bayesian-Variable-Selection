import SmcBvs.Cor2G.Part1.Thresholds

/-!
# Corollary 2G, Part I (Phase 1B, route R1–R3): parameters, sequences and thresholds

Track B groundwork for `A4_cor2g_part1.tex` at commit 2 (§§2.1–2.4, §§3.1, 3.3, 3.5) and
`LEAN_SKETCH_PART1.md` v4 (§§2.4, 2.5, 3, 5; review notes N2, N3). This file is **additive**: it imports only
`Part1/Thresholds` and re-declares, in the namespace `SmcBvs.Cor2G.P1B`, what the frozen `Dist`/`Select` modules
own, so that no frozen file changes.

* §1 New constants `C_W`, `C_R` (restated), `C_𝔮`, `ρ_u` (`p1b_CW`, `p1b_CR`, `p1b_Cq`, `p1b_rhou`) and their bounds.
* §2 The parameter record `P1BPar` and the accessors of the surviving §2.1 constants (no `λ`, `Γ`, `C_A`, `ϰ̄_n`,
  `ω_n`, `λ₂`).
* §3 The reduced §2.2 sequences `q, δ_n, j₁, ϱ_n, ε₁, ε₂, ε₁^*, ε₂^*, ε₃^*, Δ_n, h_n, ς_n, 𝔮_n`. Scale expressions
  use `(n : ℝ) - 1` (N2).
* §4 The threshold `n_I` (`CondI`, (a)–(e)), `ev_CondI`, `exists_nI`, and the scalar consequences used by Lemmas
  2.1, 2.2, the superset lemma and §3: radius, `ν/(2b + Q) ≤ (1 + ε₃^*)/2`, the projection inequality (2.3),
  `x_d ≤ C_R²(log n)²/12`, `𝔮_n^ϰ ≤ C_𝔮 r_{n,ϰ}`, `e^s 𝔮_n ≤ n^{-ϑ/(4ϰ)} ≤ 1/2`, `C_𝔮 r_{n,ϰ} ≤ 1`,
  `n^{-2} ≤ r_{n,ϰ} ≤ 1`.
* §5 The threshold `n_II` (`CondII`), `ev_CondII`, `exists_nII`, and the Lemma U margins retargeted to
  `c = C_β²/16` (N3).
* §6 The `K_{s₀,k}` family, `rpow_sum_le`, and the new-arity witnesses `ThetaEps`, `Keps`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Finset Filter Topology

namespace SmcBvs
namespace Cor2G
namespace P1B

/-! ## §1 New and restated constants (paper §2.1, §2.2; sketch §5) -/

/-- `C_W := 12[(s + 1)(A + 1) + 1]`. -/
def p1b_CW (s : ℕ) (A : ℝ) : ℝ := 12 * (((s : ℝ) + 1) * (A + 1) + 1)

/-- Restated `C_R := {C_W (c_w + s + 1)}^{1/2}`. -/
def p1b_CR (s : ℕ) (A cw : ℝ) : ℝ := Real.sqrt (p1b_CW s A * (cw + (s : ℝ) + 1))

/-- `C_𝔮 := (4 e C_W)^{ϰ/2} / (2 √c_D)`. -/
def p1b_Cq (s : ℕ) (A cψ varkappa : ℝ) : ℝ :=
  (4 * Real.exp 1 * p1b_CW s A) ^ (varkappa / 2) / (2 * Real.sqrt (p1_cD cψ))

/-- `ρ_u := 2 (1 + 1/g₀)(M_E + 1)`. -/
def p1b_rhou (cψ κbar : ℝ) : ℝ := 2 * (1 + 1 / p1_g0 cψ) * (p1_ME κbar + 1)

theorem p1b_CW_pos (s : ℕ) {A : ℝ} (hA : 0 ≤ A) : 0 < p1b_CW s A := by
  unfold p1b_CW
  have hs : (0 : ℝ) ≤ s := Nat.cast_nonneg s
  have : 0 ≤ ((s : ℝ) + 1) * (A + 1) := mul_nonneg (by linarith) (by linarith)
  linarith

theorem p1b_CW_ge_36 (s : ℕ) {A : ℝ} (hA : 1 ≤ A) : 36 ≤ p1b_CW s A := by
  unfold p1b_CW
  have hs : (0 : ℝ) ≤ s := Nat.cast_nonneg s
  have h1 : 0 ≤ (s : ℝ) * (A + 1) := mul_nonneg hs (by linarith)
  have e : ((s : ℝ) + 1) * (A + 1) = (s : ℝ) * (A + 1) + (A + 1) := by ring
  linarith

theorem p1b_CR_pos (s : ℕ) {A cw : ℝ} (hA : 0 ≤ A) (hcw : 0 < cw) : 0 < p1b_CR s A cw := by
  unfold p1b_CR
  have h := p1b_CW_pos s hA
  have hs : (0 : ℝ) ≤ s := Nat.cast_nonneg s
  exact Real.sqrt_pos.2 (mul_pos h (by linarith))

theorem p1b_CR_sq (s : ℕ) {A cw : ℝ} (hA : 0 ≤ A) (hcw : 0 ≤ cw) :
    p1b_CR s A cw ^ 2 = p1b_CW s A * (cw + (s : ℝ) + 1) := by
  unfold p1b_CR
  have h := p1b_CW_pos s hA
  have hs : (0 : ℝ) ≤ s := Nat.cast_nonneg s
  exact Real.sq_sqrt (mul_nonneg h.le (by linarith))

theorem p1b_Cq_pos (s : ℕ) {A cψ varkappa : ℝ} (hA : 0 ≤ A) (hψ : 0 < cψ) :
    0 < p1b_Cq s A cψ varkappa := by
  unfold p1b_Cq
  have hW := p1b_CW_pos s hA
  have hcD := p1_cD_pos hψ
  have hnum : 0 < (4 * Real.exp 1 * p1b_CW s A) ^ (varkappa / 2) :=
    Real.rpow_pos_of_pos (by positivity) _
  have hden : 0 < 2 * Real.sqrt (p1_cD cψ) := by
    have := Real.sqrt_pos.2 hcD; linarith
  exact div_pos hnum hden

/-- `C_𝔮 ≥ 1`: the numerator is at least `(4 · 2 · 36)^{1/2} ≥ 2` and the denominator `2 √c_D < 2`. -/
theorem p1b_Cq_ge_one (s : ℕ) {A cψ varkappa : ℝ} (hA : 1 ≤ A) (hψ : 0 < cψ) (hv : 1 ≤ varkappa) :
    1 ≤ p1b_Cq s A cψ varkappa := by
  have hW := p1b_CW_ge_36 s hA
  have he : 2 ≤ Real.exp 1 := by have := Real.add_one_le_exp (1 : ℝ); linarith
  have hX : 4 ≤ 4 * Real.exp 1 * p1b_CW s A := by
    have := mul_le_mul he hW (by norm_num) (by linarith : (0 : ℝ) ≤ Real.exp 1)
    linarith
  have hX1 : 1 ≤ 4 * Real.exp 1 * p1b_CW s A := by linarith
  have hnum : 2 ≤ (4 * Real.exp 1 * p1b_CW s A) ^ (varkappa / 2) := by
    have h1 : (4 * Real.exp 1 * p1b_CW s A) ^ ((1 : ℝ) / 2) ≤
        (4 * Real.exp 1 * p1b_CW s A) ^ (varkappa / 2) :=
      Real.rpow_le_rpow_of_exponent_le hX1 (by linarith)
    have h2 : 2 ≤ (4 * Real.exp 1 * p1b_CW s A) ^ ((1 : ℝ) / 2) := by
      rw [← Real.sqrt_eq_rpow]
      calc (2 : ℝ) = Real.sqrt (2 ^ 2) := (Real.sqrt_sq (by norm_num)).symm
        _ ≤ Real.sqrt (4 * Real.exp 1 * p1b_CW s A) := Real.sqrt_le_sqrt (by linarith)
    linarith
  have hcD := p1_cD_pos hψ
  have hden0 : 0 < 2 * Real.sqrt (p1_cD cψ) := by have := Real.sqrt_pos.2 hcD; linarith
  have hden : 2 * Real.sqrt (p1_cD cψ) ≤ 2 := by
    have : Real.sqrt (p1_cD cψ) ≤ 1 := by
      calc Real.sqrt (p1_cD cψ) ≤ Real.sqrt 1 := Real.sqrt_le_sqrt (p1_cD_lt_one hψ).le
        _ = 1 := Real.sqrt_one
    linarith
  unfold p1b_Cq
  rw [le_div_iff₀ hden0, one_mul]
  linarith

theorem p1b_rhou_pos {cψ κbar : ℝ} (hψ : 0 < cψ) (hκ : 0 ≤ κbar) : 0 < p1b_rhou cψ κbar := by
  unfold p1b_rhou
  have hg := p1_g0_pos hψ
  have h1 : 0 < 1 + 1 / p1_g0 cψ := by
    have : 0 < 1 / p1_g0 cψ := by positivity
    linarith
  have h2 : 0 < p1_ME κbar + 1 := by unfold p1_ME; linarith
  exact mul_pos (mul_pos two_pos h1) h2

/-- `e⁸ ≥ 256` (from `e ≥ 2`). -/
theorem exp8_ge : (256 : ℝ) ≤ Real.exp 8 := by
  have e : Real.exp 8 = Real.exp 1 ^ 8 := by rw [← Real.exp_nat_mul]; norm_num
  have h2 : (2 : ℝ) ≤ Real.exp 1 := by have := Real.add_one_le_exp (1 : ℝ); linarith
  rw [e]
  calc (256 : ℝ) = 2 ^ 8 := by norm_num
    _ ≤ Real.exp 1 ^ 8 := pow_le_pow_left₀ (by norm_num) h2 8

/-! ## `r_{n,ϰ}`: logarithm and positivity (N3: `log_rN` is kept) -/

/-- `log r_{n,ϰ} = (ϰ - 1) log p + (ϰ/2) log log n - (1/2) log n`. -/
theorem log_rNKappa {n p : ℕ} (vk : ℝ) (hn : 1 < Real.log n) (hp : 1 ≤ p) :
    Real.log (rNKappa n p vk) =
      (vk - 1) * Real.log p + vk / 2 * Real.log (Real.log n) - Real.log n / 2 := by
  have hl0 : 0 < Real.log n := by linarith
  have hn0 : (0 : ℝ) < n := by
    by_contra h
    push_neg at h
    have : (n : ℝ) = 0 := le_antisymm h (Nat.cast_nonneg n)
    rw [this, Real.log_zero] at hn
    linarith
  have hp0 : (0 : ℝ) < p := by exact_mod_cast hp
  unfold rNKappa
  have hx : 0 < Real.log n ^ vk / n := by positivity
  rw [Real.log_mul (by positivity) (Real.sqrt_pos.mpr hx).ne', Real.log_rpow hp0, Real.log_sqrt hx.le,
    Real.log_div (by positivity) hn0.ne', Real.log_rpow hl0]
  ring

theorem rNKappa_pos {n p : ℕ} (vk : ℝ) (hn : 1 < Real.log n) (hp : 1 ≤ p) : 0 < rNKappa n p vk := by
  have hl0 : 0 < Real.log n := by linarith
  have hn0 : (0 : ℝ) < n := by
    by_contra h
    push_neg at h
    have : (n : ℝ) = 0 := le_antisymm h (Nat.cast_nonneg n)
    rw [this, Real.log_zero] at hn
    linarith
  have hp0 : (0 : ℝ) < p := by exact_mod_cast hp
  unfold rNKappa
  have : 0 < Real.log n ^ vk / n := by positivity
  exact mul_pos (Real.rpow_pos_of_pos hp0 _) (Real.sqrt_pos.mpr this)

theorem rNKappa_nonneg (n p : ℕ) (vk : ℝ) : 0 ≤ rNKappa n p vk := by
  unfold rNKappa
  exact mul_nonneg (Real.rpow_nonneg (Nat.cast_nonneg _) _) (Real.sqrt_nonneg _)

/-! ## §3.1 margins retargeted to `c = C_β²/16` (N3) -/

/-- `c_0^ϰ(s₀, A) < C_β²/16` for `1 ≤ s₀ ≤ s` when `C_sel(s, A, ϰ) < C_β`. -/
theorem c0Sel_lt_cc {s s0 : ℕ} {A vk Cβ : ℝ} (hC : p1_CselKappa s A vk < Cβ) (h1 : 1 ≤ s0)
    (hs : s0 ≤ s) : p1_c0Sel s0 A vk < Cβ ^ 2 / 16 := by
  have h4 := p1_CselKappa_ge_c0Sel (A := A) (varkappa := vk) h1 hs
  have hlt : 4 * Real.sqrt (p1_c0Sel s0 A vk) < Cβ := lt_of_le_of_lt h4 hC
  rcases le_or_lt 0 (p1_c0Sel s0 A vk) with hc | hc
  · have hsq := Real.sq_sqrt hc
    have hs0 := Real.sqrt_nonneg (p1_c0Sel s0 A vk)
    have hpos : 0 < Cβ + 4 * Real.sqrt (p1_c0Sel s0 A vk) := by linarith
    nlinarith [mul_pos (sub_pos.2 hlt) hpos]
  · have : 0 ≤ Cβ ^ 2 / 16 := by positivity
    linarith

theorem four_vk_Cst_lt_cc {s s0 : ℕ} {A vk Cβ : ℝ} (hC : p1_CselKappa s A vk < Cβ) (h1 : 1 ≤ s0)
    (hs : s0 ≤ s) : 4 * vk * p1_CstarSel s0 A vk < Cβ ^ 2 / 16 :=
  lt_of_le_of_lt (le_max_left _ _) (c0Sel_lt_cc hC h1 hs)

theorem thirtytwo_margin_lt_cc {s s0 : ℕ} {A vk Cβ : ℝ} (hC : p1_CselKappa s A vk < Cβ)
    (h1 : 1 ≤ s0) (hs : s0 ≤ s) : 32 * ((s0 : ℝ) * (A + 1) + 2) < Cβ ^ 2 / 16 :=
  lt_of_le_of_lt (le_max_right _ _) (c0Sel_lt_cc hC h1 hs)

/-! ## Asymptotic helpers (copies of the frozen `P1D` / `P1Sel` helpers, local to this namespace) -/

lemma tendsto_log_nat : Tendsto (fun n : ℕ => Real.log n) atTop atTop :=
  Real.tendsto_log_atTop.comp tendsto_natCast_atTop_atTop

lemma ev_log_ge (c : ℝ) : ∀ᶠ n : ℕ in atTop, c ≤ Real.log n :=
  tendsto_log_nat.eventually_ge_atTop c

lemma ev_nat_ge (c : ℝ) : ∀ᶠ n : ℕ in atTop, c ≤ (n : ℝ) :=
  tendsto_natCast_atTop_atTop.eventually_ge_atTop c

/-- `(log n)^k ≤ c n` eventually, for every `c > 0`. -/
lemma ev_logpow_le (k : ℕ) {c : ℝ} (hc : 0 < c) :
    ∀ᶠ n : ℕ in atTop, Real.log n ^ k ≤ c * n := by
  have h := (Real.tendsto_pow_log_div_mul_add_atTop 1 0 k one_ne_zero).comp
    tendsto_natCast_atTop_atTop
  have h2 := h.eventually (gt_mem_nhds hc)
  filter_upwards [h2, ev_nat_ge 1] with n hn hn1
  simp only [Function.comp, one_mul, add_zero] at hn
  have hpos : (0 : ℝ) < n := by linarith
  rw [div_lt_iff₀ hpos] at hn
  linarith

/-- `c (log n)^k ≤ η n` eventually (`c ≥ 0`, `η > 0`). -/
lemma ev_c_logpow_le (k : ℕ) {c η : ℝ} (hc : 0 ≤ c) (hη : 0 < η) :
    ∀ᶠ n : ℕ in atTop, c * Real.log n ^ k ≤ η * n := by
  filter_upwards [ev_logpow_le k (c := η / (c + 1)) (by positivity), ev_log_ge 0] with n h1 h2
  have hl : 0 ≤ Real.log n ^ k := pow_nonneg h2 k
  calc c * Real.log n ^ k ≤ (c + 1) * Real.log n ^ k := by nlinarith
    _ ≤ (c + 1) * (η / (c + 1) * n) := mul_le_mul_of_nonneg_left h1 (by linarith)
    _ = η * n := by field_simp

/-- `(log n)^a ≤ c n^b` eventually (`b > 0`, `c > 0`). -/
lemma ev_log_rpow_le (a b c : ℝ) (hb : 0 < b) (hc : 0 < c) :
    ∀ᶠ n : ℕ in atTop, Real.log n ^ a ≤ c * (n : ℝ) ^ b := by
  have h := (isLittleO_log_rpow_rpow_atTop a hb).bound hc
  have h2 : ∀ᶠ x : ℝ in atTop, Real.log x ^ a ≤ c * x ^ b := by
    filter_upwards [h, eventually_ge_atTop (1 : ℝ)] with x hx hx1
    have hl : 0 ≤ Real.log x := Real.log_nonneg hx1
    rwa [Real.norm_of_nonneg (Real.rpow_nonneg hl a),
      Real.norm_of_nonneg (Real.rpow_nonneg (by linarith) b)] at hx
  exact tendsto_natCast_atTop_atTop.eventually h2

/-- `c (log n)^k ≤ η √n` eventually (`c ≥ 0`, `η > 0`). -/
lemma ev_c_logpow_le_sqrt (k : ℕ) {c η : ℝ} (hc : 0 ≤ c) (hη : 0 < η) :
    ∀ᶠ n : ℕ in atTop, c * Real.log n ^ k ≤ η * Real.sqrt n := by
  filter_upwards [ev_log_rpow_le (k : ℝ) (1 / 2) (η / (c + 1)) (by norm_num) (by positivity),
    ev_log_ge 0] with n h h0
  rw [Real.rpow_natCast, ← Real.sqrt_eq_rpow] at h
  have hl : 0 ≤ Real.log n ^ k := pow_nonneg h0 k
  calc c * Real.log n ^ k ≤ (c + 1) * Real.log n ^ k := by nlinarith
    _ ≤ (c + 1) * (η / (c + 1) * Real.sqrt n) := mul_le_mul_of_nonneg_left h (by linarith)
    _ = η * Real.sqrt n := by field_simp

/-- `n^a ≥ c` eventually (`a > 0`). -/
lemma ev_rpow_ge {a : ℝ} (ha : 0 < a) (c : ℝ) : ∀ᶠ n : ℕ in atTop, c ≤ (n : ℝ) ^ a :=
  ((tendsto_rpow_atTop ha).comp tendsto_natCast_atTop_atTop).eventually_ge_atTop c

/-- `C (log n)^a n^{-θ} ≤ ε` eventually (`θ, C, ε > 0`). -/
lemma ev_logrpow_mul_rpow_neg_le (a θ C ε : ℝ) (hθ : 0 < θ) (hC : 0 < C) (hε : 0 < ε) :
    ∀ᶠ n : ℕ in atTop, C * Real.log n ^ a * (n : ℝ) ^ (-θ) ≤ ε := by
  filter_upwards [ev_log_rpow_le a θ (ε / C) hθ (by positivity), ev_nat_ge 1] with n h h1
  have hp : 0 < (n : ℝ) ^ θ := Real.rpow_pos_of_pos (by linarith) θ
  rw [mul_right_comm, Real.rpow_neg (by linarith)]
  calc C * ((n : ℝ) ^ θ)⁻¹ * Real.log n ^ a ≤ C * ((n : ℝ) ^ θ)⁻¹ * (ε / C * (n : ℝ) ^ θ) := by
        gcongr
    _ = ε := by field_simp

/-! ## §2 The parameter record and the surviving §2.1 constants -/

/-- The fixed parameters of Part I (route R1–R3): `(s, A, L, c_ψ, κ̄, K, ϰ)` and the window constant `c_w`. -/
structure P1BPar where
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

namespace P1BPar

variable (P : P1BPar)

/-- `ϑ = 1/2 - A(ϰ - 1)`. -/
def th : ℝ := thetaKappa P.A P.vk
def Cj : ℝ := p1_Cj P.A P.vk
/-- `C_W = 12[(s+1)(A+1)+1]`. -/
def CW : ℝ := p1b_CW P.s P.A
/-- `C_𝔮 = (4 e C_W)^{ϰ/2}/(2 √c_D)`. -/
def Cq : ℝ := p1b_Cq P.s P.A P.cψ P.vk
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
def rhou : ℝ := p1b_rhou P.cψ P.κbar
/-- `𝖻 = 4LK`. -/
def bS : ℝ := bSC P.L P.K
/-- Restated `C_R = {C_W (c_w + s + 1)}^{1/2}`. -/
def CR : ℝ := p1b_CR P.s P.A P.cw
/-- The theorem constants: `c_H = 1/(4 C_⋆²)`, `M₀ = max{1, C_⋆² M_{0⋆}}` (unchanged). -/
def cH : ℝ := p1_cH P.A P.cψ P.κbar P.K P.vk
def M0 : ℝ := p1_M0 P.s P.A P.cψ P.κbar P.K P.vk

lemma A_pos : 0 < P.A := lt_of_lt_of_le one_pos P.hA
lemma vk_pos : 0 < P.vk := lt_of_lt_of_le one_pos P.hvk1
lemma K_pos : 0 < P.K := lt_of_lt_of_le one_pos P.hK

lemma th_pos : 0 < P.th := by
  have hA := P.A_pos
  have h2 := P.hvk2
  unfold th thetaKappa
  have : P.A * (P.vk - 1) < P.A * (1 / (2 * P.A)) := mul_lt_mul_of_pos_left (by linarith) hA
  have e : P.A * (1 / (2 * P.A)) = 1 / 2 := by field_simp
  linarith

lemma th_le_half : P.th ≤ 1 / 2 := by
  unfold th thetaKappa
  have := mul_nonneg P.A_pos.le (sub_nonneg.mpr P.hvk1)
  linarith

lemma vk_lt : P.vk < 3 / 2 := by
  have hA := P.A_pos
  have : 1 / (2 * P.A) ≤ 1 / 2 := by
    rw [div_le_div_iff₀ (by positivity) (by norm_num)]; linarith [P.hA]
  linarith [P.hvk2]

/-- `C_j ϑ / (4ϰ) = 4`. -/
lemma Cj_th : P.Cj * P.th / (4 * P.vk) = 4 := by
  have h1 := P.th_pos; have h2 := P.vk_pos
  unfold Cj p1_Cj
  have hth : thetaKappa P.A P.vk = P.th := rfl
  rw [hth, div_mul_cancel₀ _ h1.ne', div_eq_iff (by positivity)]
  ring

lemma Cj_pos : 0 < P.Cj := by
  unfold Cj p1_Cj; have := P.th_pos; have := P.vk_pos; positivity

lemma CN_pos : 0 < P.CN := by unfold CN p1_CN; linarith [P.A_pos]
lemma Cd_eq : P.Cd = P.Cj + 2 := rfl
lemma Cd_pos : 0 < P.Cd := by rw [Cd_eq]; linarith [P.Cj_pos]
lemma CP_eq : P.CP = P.CN * (P.Cd + 1) := rfl
lemma Cx_eq : P.Cx = P.CN * (P.Cd + 2) / 2 := rfl
lemma CP_pos : 0 < P.CP := by rw [CP_eq]; exact mul_pos P.CN_pos (by linarith [P.Cd_pos])
lemma Cx_pos : 0 < P.Cx := by rw [Cx_eq]; have := P.CN_pos; have := P.Cd_pos; positivity
lemma ME_pos : 0 < P.ME := by unfold ME p1_ME; linarith [P.hκbar]
lemma MC_pos : 0 < P.MC := by unfold MC p1_MC; have := P.hcψ; have := P.hκbar; positivity
lemma B_eq : P.B = P.ME + P.MC := rfl
lemma B_pos : 0 < P.B := by rw [B_eq]; linarith [P.ME_pos, P.MC_pos]
lemma g0_pos : 0 < P.g0 := by unfold g0 p1_g0; linarith [P.hcψ]
lemma cD_eq : P.cD = P.g0 / (1 + P.g0) := rfl
lemma cD_pos : 0 < P.cD := by rw [cD_eq]; have := P.g0_pos; positivity
lemma cD_lt_one : P.cD < 1 := by
  rw [cD_eq, div_lt_one (by linarith [P.g0_pos])]; linarith
lemma rhow_eq : P.rhow = 2 * (P.ME + 1) / P.g0 := rfl
lemma rhow_pos : 0 < P.rhow := by rw [rhow_eq]; have := P.ME_pos; have := P.g0_pos; positivity

lemma Lam_ge : 32 * P.Cx ≤ P.Lam ∧ 8 * P.CP ≤ P.Lam ∧ 8 * P.B ≤ P.Lam ∧ 48 / Real.log 2 ≤ P.Lam := by
  unfold Lam p1_Lambda
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact le_trans (le_max_left _ _) (le_max_left _ _)
  · exact le_trans (le_max_right _ _) (le_max_left _ _)
  · exact le_trans (le_max_left _ _) (le_max_right _ _)
  · exact le_trans (le_max_right _ _) (le_max_right _ _)

lemma Lam_pos : 0 < P.Lam := lt_of_lt_of_le (by have := P.Cx_pos; linarith) P.Lam_ge.1

lemma CQ_eq : P.CQ = P.CP + 2 * Real.sqrt (2 * P.Cx * P.Lam) + P.Lam := rfl
lemma bbar_eq : P.bbar = 0.04 * (P.ME + 1) := rfl
lemma Cb_eq : P.Cb = P.bbar + 1 + P.CQ + 29 * P.K ^ 2 := rfl
lemma Cv_eq : P.Cv = 2 * (P.Cb + 6) := rfl
lemma CQ_pos : 0 < P.CQ := by
  rw [CQ_eq]; have := P.CP_pos; have := P.Lam_pos; positivity
lemma bbar_pos : 0 < P.bbar := by rw [bbar_eq]; have := P.ME_pos; positivity
lemma Cb_pos : 0 < P.Cb := by
  rw [Cb_eq]; have := P.bbar_pos; have := P.CQ_pos; positivity
lemma Cv_ge : 12 ≤ P.Cv := by rw [Cv_eq]; linarith [P.Cb_pos]
lemma CX_ge : 4 * (2 * P.Cd + 4 + P.CP + P.Lam) ≤ P.CX ∧ P.Cv ≤ P.CX := by
  unfold CX p1_CX; exact ⟨le_max_left _ _, le_max_right _ _⟩
lemma CX_pos : 0 < P.CX := lt_of_lt_of_le (by linarith [P.Cv_ge]) P.CX_ge.2
lemma Cst_sq : P.Cst ^ 2 = P.CX ^ 2 + P.K ^ 2 + P.CX / 2 := by
  unfold Cst p1_Cstar
  rw [Real.sq_sqrt (by have := P.CX_pos; positivity)]
  rfl
lemma Cst_pos : 0 < P.Cst := by
  unfold Cst p1_Cstar; apply Real.sqrt_pos.mpr; have := P.CX_pos; positivity
lemma M0s_ge : 16 ≤ P.M0s ∧ (P.A + 1) * (P.s : ℝ) ≤ P.M0s ∧ Real.log P.C5 ≤ P.M0s := by
  unfold M0s p1_M0star
  exact ⟨le_max_left _ _, le_trans (le_max_left _ _) (le_max_right _ _),
    le_trans (le_max_right _ _) (le_max_right _ _)⟩
lemma C5_eq : P.C5 = 16 * (4 : ℝ) ^ P.s * Real.exp P.rhow := rfl
lemma bS_ge : 4 ≤ P.bS := by
  unfold bS bSC; nlinarith [P.hL, P.hK]
lemma bS_pos : 0 < P.bS := by linarith [P.bS_ge]

lemma CW_eq : P.CW = 12 * (((P.s : ℝ) + 1) * (P.A + 1) + 1) := rfl
lemma CW_pos : 0 < P.CW := p1b_CW_pos P.s P.A_pos.le
lemma CW_ge : 36 ≤ P.CW := p1b_CW_ge_36 P.s P.hA
lemma Cq_eq : P.Cq = (4 * Real.exp 1 * P.CW) ^ (P.vk / 2) / (2 * Real.sqrt P.cD) := rfl
lemma Cq_pos : 0 < P.Cq := p1b_Cq_pos P.s P.A_pos.le P.hcψ
lemma Cq_ge_one : 1 ≤ P.Cq := p1b_Cq_ge_one P.s P.hA P.hcψ P.hvk1
lemma CR_pos : 0 < P.CR := p1b_CR_pos P.s P.A_pos.le P.hcw
lemma CR_sq : P.CR ^ 2 = P.CW * (P.cw + P.s + 1) := p1b_CR_sq P.s P.A_pos.le P.hcw.le
lemma CR_sq' : P.CR ^ 2 = 12 * (((P.s : ℝ) + 1) * (P.A + 1) + 1) * (P.cw + P.s + 1) := by
  rw [P.CR_sq, P.CW_eq]
lemma rhou_eq : P.rhou = 2 * (1 + 1 / P.g0) * (P.ME + 1) := rfl
lemma rhou_pos : 0 < P.rhou := p1b_rhou_pos P.hcψ P.hκbar.le

lemma cH_eq : P.cH = 1 / (4 * P.Cst ^ 2) := rfl
lemma cH_pos : 0 < P.cH := by rw [cH_eq]; have := P.Cst_pos; positivity
lemma M0_eq : P.M0 = max 1 (P.Cst ^ 2 * P.M0s) := rfl
lemma one_le_M0 : 1 ≤ P.M0 := le_max_left _ _

/-! ## §3 The reduced §2.2 sequences (N2: `(n : ℝ) - 1` throughout) -/

/-- The window `q = ⌊(c_w + s) log n⌋`. -/
def q (n : ℕ) : ℕ := p1_q P.s P.cw n
/-- The CP-A gap-fixed `δ_n`. -/
def dn (n : ℕ) : ℝ := p1_delta P.s P.A P.L P.cw n
/-- `j₁ = ⌈C_j t / log n⌉`. -/
def j1 (n : ℕ) (t : ℝ) : ℕ := ⌈P.Cj * t / Real.log n⌉₊
/-- `ϱ_n = 24 𝖻³ C_R³ (log n)³ / √n`. -/
def rhon (n : ℕ) : ℝ := 24 * P.bS ^ 3 * P.CR ^ 3 * (Real.log n) ^ 3 / Real.sqrt n
/-- `ε₁ = 44 K² √(t/n)`. -/
def eps1 (n : ℕ) (t : ℝ) : ℝ := 44 * P.K ^ 2 * Real.sqrt (t / n)
/-- `ε₂ = ε₁ + 1.5 C_N (q log n + t)/n`. -/
def eps2 (n : ℕ) (t : ℝ) : ℝ := P.eps1 n t + 1.5 * P.CN * ((P.q n : ℝ) * Real.log n + t) / n
/-- `ε₁^*`: `ε₁` at `t = (log n)²`. -/
def eps1Star (n : ℕ) : ℝ := P.eps1 n ((Real.log n) ^ 2)
/-- `ε₂^*`: `ε₂` at `t = (log n)²`. -/
def eps2Star (n : ℕ) : ℝ := P.eps2 n ((Real.log n) ^ 2)
/-- `1 + ε₃ = (n + 0.02)/(N(1 - ε₂^*))`, `N = n - 1`. -/
def eps3Star (n : ℕ) : ℝ := ((n : ℝ) + 0.02) / (((n : ℝ) - 1) * (1 - P.eps2Star n)) - 1
/-- `Δ_n = δ_n (3 C_R + 3K) log n`. -/
def Dn (n : ℕ) : ℝ := P.dn n * (3 * P.CR + 3 * P.K) * Real.log n
/-- `h_n = 5 δ_n C_R² (log n)² + 2(2 C_R log n Δ_n + Δ_n²)`. -/
def hnSeq (n : ℕ) : ℝ :=
  5 * P.dn n * P.CR ^ 2 * (Real.log n) ^ 2 + 2 * (2 * P.CR * Real.log n * P.Dn n + P.Dn n ^ 2)
/-- `ς_n = ½ ε₃ (ρ_w + C_R² (log n)²) + ½ (1 + ε₃) h_n`. -/
def sign (n : ℕ) : ℝ :=
  (1 / 2) * P.eps3Star n * (P.rhow + P.CR ^ 2 * (Real.log n) ^ 2) + (1 / 2) * (1 + P.eps3Star n) * P.hnSeq n
/-- `𝔮_n = 2^{-1/ϰ} p^{1-1/ϰ} [c_D(n+1)]^{-1/(2ϰ)} (4 e C_W log n)^{1/2}`. -/
def qSup (p n : ℕ) : ℝ :=
  (2 : ℝ) ^ (-(1 / P.vk)) * (p : ℝ) ^ (1 - 1 / P.vk) * (P.cD * ((n : ℝ) + 1)) ^ (-(1 / (2 * P.vk)))
    * Real.sqrt (4 * Real.exp 1 * P.CW * Real.log n)

lemma sign_eq (n : ℕ) : P.sign n = (1 / 2) * P.eps3Star n * (P.rhow + P.CR ^ 2 * (Real.log n) ^ 2) +
    (1 / 2) * (1 + P.eps3Star n) * P.hnSeq n := rfl

lemma dn_nonneg (n : ℕ) : 0 ≤ P.dn n := by
  unfold dn p1_delta; have := P.hL; positivity

lemma Dn_nonneg (n : ℕ) : 0 ≤ P.Dn n := by
  unfold Dn
  have := P.dn_nonneg n; have := P.CR_pos; have := P.K_pos
  have hl : 0 ≤ Real.log n := Real.log_natCast_nonneg n
  positivity

lemma hnSeq_nonneg (n : ℕ) : 0 ≤ P.hnSeq n := by
  unfold hnSeq
  have := P.dn_nonneg n; have := P.CR_pos; have := P.Dn_nonneg n
  have hl : 0 ≤ Real.log n := Real.log_natCast_nonneg n
  positivity

lemma eps1Star_nonneg (n : ℕ) : 0 ≤ P.eps1Star n := by
  unfold eps1Star eps1; positivity

lemma eps2Star_nonneg (n : ℕ) : 0 ≤ P.eps2Star n := by
  have := P.CN_pos
  have hl : 0 ≤ Real.log n := Real.log_natCast_nonneg n
  unfold eps2Star eps2 eps1
  positivity

lemma qSup_nonneg (p n : ℕ) : 0 ≤ P.qSup p n := by
  unfold qSup
  have := P.cD_pos
  positivity

/-- `ε₁ ≤ ε₁^*` for `t ≤ (log n)²`. -/
lemma eps1_le_eps1Star {n : ℕ} {t : ℝ} (ht : t ≤ (Real.log n) ^ 2) : P.eps1 n t ≤ P.eps1Star n := by
  unfold eps1Star eps1
  exact mul_le_mul_of_nonneg_left
    (Real.sqrt_le_sqrt (div_le_div_of_nonneg_right ht (Nat.cast_nonneg n))) (by positivity)

/-- `ε₂ ≤ ε₂^*` for `t ≤ (log n)²`. -/
lemma eps2_le_eps2Star {n : ℕ} {t : ℝ} (ht : t ≤ (Real.log n) ^ 2) : P.eps2 n t ≤ P.eps2Star n := by
  have h1 := P.eps1_le_eps1Star ht
  have hCN := P.CN_pos
  have h2 : 1.5 * P.CN * ((P.q n : ℝ) * Real.log n + t) / n ≤
      1.5 * P.CN * ((P.q n : ℝ) * Real.log n + (Real.log n) ^ 2) / n := by
    apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg n)
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    linarith
  have e1 : P.eps2Star n = P.eps1Star n + 1.5 * P.CN * ((P.q n : ℝ) * Real.log n + (Real.log n) ^ 2) / n :=
    rfl
  unfold eps2
  rw [e1]
  linarith


/-- `q ≤ (c_w + s) log n` for `n ≥ 1`. -/
lemma q_le (n : ℕ) (hn : 1 ≤ n) : (P.q n : ℝ) ≤ (P.cw + P.s) * Real.log n := by
  unfold q p1_q
  apply Nat.floor_le
  have := Real.log_nonneg (by exact_mod_cast hn : (1 : ℝ) ≤ n)
  have := P.hcw
  positivity

/-- `c_X := (c_w + s)(A + 3) + 4`: `q log(9 n^A) + (log n)² + 3 ≤ c_X (log n)²` for `log n ≥ 3`. -/
def cXd : ℝ := (P.cw + P.s) * (P.A + 3) + 4

lemma cXd_pos : 0 < P.cXd := by unfold cXd; have := P.hcw; have := P.A_pos; positivity

/-- `c_δ := (51 L²)² c_X`. -/
def cdel : ℝ := (51 * P.L ^ 2) ^ 2 * P.cXd

lemma cdel_pos : 0 < P.cdel := by unfold cdel; have := P.cXd_pos; have := P.hL; positivity

lemma inner_le (n : ℕ) (hn : 1 ≤ n) (hl : 3 ≤ Real.log n) :
    (P.q n : ℝ) * Real.log (9 * (n : ℝ) ^ P.A) + Real.log n ^ 2 + 3 ≤ P.cXd * Real.log n ^ 2 := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  have hlog9 : Real.log (9 * (n : ℝ) ^ P.A) = Real.log 9 + P.A * Real.log n := by
    rw [Real.log_mul (by norm_num) (by positivity), Real.log_rpow hn0]
  have h9 : Real.log 9 ≤ 3 := by
    have h3 : Real.log 3 ≤ 3 / 2 := by
      have := Real.log_le_sub_one_of_pos (show (0 : ℝ) < 3 / Real.exp 1 by positivity)
      rw [Real.log_div (by norm_num) (Real.exp_pos 1).ne', Real.log_exp] at this
      have he : 2.7 ≤ Real.exp 1 := by have := Real.exp_one_gt_d9; linarith
      have : 3 / Real.exp 1 ≤ 3 / 2.7 := div_le_div_of_nonneg_left (by norm_num) (by norm_num) he
      linarith
    have e9 : Real.log 9 = 2 * Real.log 3 := by
      rw [show (9 : ℝ) = 3 ^ 2 by norm_num, Real.log_pow]; norm_num
    linarith
  have hq := P.q_le n hn
  have hql : 0 ≤ (P.q n : ℝ) := Nat.cast_nonneg _
  have hlogpos : 0 ≤ Real.log n := by linarith
  have h1 : Real.log (9 * (n : ℝ) ^ P.A) ≤ (P.A + 3) * Real.log n := by
    rw [hlog9]; nlinarith
  have h2 : (P.q n : ℝ) * Real.log (9 * (n : ℝ) ^ P.A) ≤
      (P.cw + P.s) * Real.log n * ((P.A + 3) * Real.log n) := by
    have hl9 : 0 ≤ Real.log (9 * (n : ℝ) ^ P.A) := by rw [hlog9]; have := P.A_pos; positivity
    exact mul_le_mul hq h1 hl9 (by have := P.hcw; positivity)
  have h3 : (3 : ℝ) ≤ 3 * Real.log n ^ 2 := by nlinarith
  unfold cXd
  nlinarith

/-- `δ_n ≤ √(c_δ (log n)² / n)` with `c_δ = (51 L²)² c_X`. -/
lemma dn_le (n : ℕ) (hn : 1 ≤ n) (hl : 3 ≤ Real.log n) :
    P.dn n ≤ Real.sqrt (P.cdel * Real.log n ^ 2 / n) := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  have := P.cXd_pos
  unfold dn p1_delta cdel
  rw [show (51 * P.L ^ 2) ^ 2 * P.cXd * Real.log n ^ 2 / n =
      (51 * P.L ^ 2) ^ 2 * (P.cXd * Real.log n ^ 2 / n) by ring,
    Real.sqrt_mul (by positivity), Real.sqrt_sq (by positivity)]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply Real.sqrt_le_sqrt
  apply div_le_div_of_nonneg_right _ hn0.le
  exact P.inner_le n hn hl

/-- If `c_δ (log n)^{2+2k} ≤ η² n` then `δ_n (log n)^k ≤ η`. -/
lemma dn_logpow_le (n : ℕ) (k : ℕ) {η : ℝ} (hη : 0 ≤ η) (hn : 1 ≤ n) (hl : 3 ≤ Real.log n)
    (h : P.cdel * Real.log n ^ (2 + 2 * k) ≤ η ^ 2 * n) :
    P.dn n * Real.log n ^ k ≤ η := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  have hlp : 0 ≤ Real.log n := by linarith
  have hc := P.cdel_pos
  have hX : 0 ≤ P.cdel * Real.log n ^ 2 / n := by positivity
  have hlhs : 0 ≤ Real.sqrt (P.cdel * Real.log n ^ 2 / n) * Real.log n ^ k := by positivity
  refine (mul_le_mul_of_nonneg_right (P.dn_le n hn hl) (pow_nonneg hlp k)).trans ?_
  rw [← pow_le_pow_iff_left₀ hlhs hη two_ne_zero, mul_pow, Real.sq_sqrt hX,
    div_mul_eq_mul_div, div_le_iff₀ hn0]
  calc P.cdel * Real.log n ^ 2 * (Real.log n ^ k) ^ 2 = P.cdel * Real.log n ^ (2 + 2 * k) := by ring
    _ ≤ η ^ 2 * n := h


/-- `ε₁^* ≤ 44 K² log n / √n`. -/
lemma eps1Star_le {n : ℕ} (hn : 1 ≤ n) : P.eps1Star n ≤ 44 * P.K ^ 2 * Real.log n / Real.sqrt n := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  have hl : 0 ≤ Real.log n := Real.log_natCast_nonneg n
  have h : Real.sqrt ((Real.log n) ^ 2 / n) ≤ Real.log n / Real.sqrt n := by
    rw [Real.sqrt_div' _ hn0.le]
    exact div_le_div_of_nonneg_right (le_of_eq (Real.sqrt_sq hl)) (Real.sqrt_nonneg _)
  unfold eps1Star eps1
  calc 44 * P.K ^ 2 * Real.sqrt ((Real.log n) ^ 2 / n) ≤ 44 * P.K ^ 2 * (Real.log n / Real.sqrt n) :=
        mul_le_mul_of_nonneg_left h (by positivity)
    _ = 44 * P.K ^ 2 * Real.log n / Real.sqrt n := by ring

/-- `1.5 C_N (q log n + (log n)²)/n ≤ 1.5 C_N (c_w + s + 1)(log n)²/n`. -/
lemma eps2_part_le {n : ℕ} (hn : 1 ≤ n) :
    1.5 * P.CN * ((P.q n : ℝ) * Real.log n + Real.log n ^ 2) / n ≤
      1.5 * P.CN * (P.cw + P.s + 1) * Real.log n ^ 2 / n := by
  have hl : 0 ≤ Real.log n := Real.log_natCast_nonneg n
  have hq := P.q_le n hn
  have hCN := P.CN_pos
  have h1 : (P.q n : ℝ) * Real.log n ≤ (P.cw + P.s) * Real.log n * Real.log n :=
    mul_le_mul_of_nonneg_right hq hl
  have h3 : (P.q n : ℝ) * Real.log n + Real.log n ^ 2 ≤ (P.cw + P.s + 1) * Real.log n ^ 2 := by
    nlinarith
  have h2 : 1.5 * P.CN * ((P.q n : ℝ) * Real.log n + Real.log n ^ 2) ≤
      1.5 * P.CN * (P.cw + P.s + 1) * Real.log n ^ 2 := by
    calc 1.5 * P.CN * ((P.q n : ℝ) * Real.log n + Real.log n ^ 2)
        ≤ 1.5 * P.CN * ((P.cw + P.s + 1) * Real.log n ^ 2) :=
          mul_le_mul_of_nonneg_left h3 (by positivity)
      _ = 1.5 * P.CN * (P.cw + P.s + 1) * Real.log n ^ 2 := by ring
  exact div_le_div_of_nonneg_right h2 (Nat.cast_nonneg n)

/-- `ε₂^* ≤ 44 K² log n/√n + 1.5 C_N (c_w + s + 1)(log n)²/n`. -/
lemma eps2Star_le {n : ℕ} (hn : 1 ≤ n) :
    P.eps2Star n ≤ 44 * P.K ^ 2 * Real.log n / Real.sqrt n +
      1.5 * P.CN * (P.cw + P.s + 1) * Real.log n ^ 2 / n := by
  have h1 := P.eps1Star_le hn
  have h2 := P.eps2_part_le hn
  have e : P.eps2Star n =
      P.eps1Star n + 1.5 * P.CN * ((P.q n : ℝ) * Real.log n + Real.log n ^ 2) / n := rfl
  rw [e]
  linarith

/-- `ε₃^* ≤ 2.04/(n - 1) + 2 ε₂^*` when `n ≥ 2` and `0 ≤ ε₂^* ≤ 1/2`. -/
lemma eps3Star_le {n : ℕ} (hn : (2 : ℝ) ≤ n) (h0 : 0 ≤ P.eps2Star n) (h2 : P.eps2Star n ≤ 1 / 2) :
    P.eps3Star n ≤ 2.04 / ((n : ℝ) - 1) + 2 * P.eps2Star n := by
  have hN : 0 < (n : ℝ) - 1 := by linarith
  have h1x : 0 < 1 - P.eps2Star n := by linarith
  have hy : 2.04 / ((n : ℝ) - 1) * ((n : ℝ) - 1) = 2.04 := div_mul_cancel₀ _ hN.ne'
  have k1 : 0 ≤ ((n : ℝ) - 1) * P.eps2Star n * (1 - 2 * P.eps2Star n) :=
    mul_nonneg (mul_nonneg hN.le h0) (by linarith)
  have k2 : 2.04 / ((n : ℝ) - 1) * ((n : ℝ) - 1) * P.eps2Star n = 2.04 * P.eps2Star n := by
    rw [hy]
  unfold eps3Star
  rw [sub_le_iff_le_add, div_le_iff₀ (mul_pos hN h1x)]
  nlinarith [k1, k2, hy]

/-! ## §4 The threshold `n_I` (paper §2.2 (a)–(e); sketch §3) -/

/-- Conditions (a)–(e) of §2.2. None involves `p`, `s₀`, `m̄` or `t`. -/
structure CondI (n : ℕ) : Prop where
  a_exp : Real.exp 8 ≤ (n : ℝ)
  a_2s : 2 * P.s ≤ n
  a_cw : (P.s : ℝ) ≤ P.cw * Real.log n
  a_q1 : 1 ≤ P.q n
  a_sq : P.s ≤ P.q n
  b_d : P.dn n ≤ 1 / 8
  b_dK : P.dn n * P.K ≤ 1
  b_640 : 640 * P.K ^ 4 * (Real.log n) ^ 2 ≤ (n : ℝ)
  c_rho : P.rhon n ≤ Real.log 2
  d1 : P.eps1Star n + 3 * ((P.s : ℝ) + 1) * P.CN * (Real.log n) ^ 2 / ((n : ℝ) - 1) ≤ 1 / 2
  d2 : P.eps2Star n ≤ 1 / 2
  d3 : P.hnSeq n ≤ 1
  d4 : P.sign n ≤ Real.log 2
  d5 : P.bbar + P.B + ((n : ℝ) - 1) * (1 + P.eps1Star n) ≤ 2 * ((n : ℝ) - 1)
  d6_lam : (Real.log n) ^ 2 ≤ 8 * (n : ℝ) / P.Lam
  d6_Cv : P.Cv * Real.log n ≤ Real.sqrt n
  e_q : Real.exp P.s * P.Cq ^ (1 / P.vk) * (Real.log n) ^ (1 / 2 : ℝ) ≤
    (n : ℝ) ^ (3 * P.th / (4 * P.vk))
  e_two : 2 ≤ (n : ℝ) ^ (P.th / (4 * P.vk))

set_option maxHeartbeats 1600000 in
/-- **Existence of `n_I`**: (a)–(e) hold for all large `n`. -/
theorem ev_CondI : ∀ᶠ n : ℕ in atTop, P.CondI n := by
  have hA := P.A_pos; have hK := P.K_pos; have hcw := P.hcw; have hCN := P.CN_pos
  have hth := P.th_pos; have hvk := P.vk_pos; have hrw := P.rhow_pos
  have hbS := P.bS_pos; have hCR := P.CR_pos; have hcδ := P.cdel_pos
  have hbb := P.bbar_pos; have hB := P.B_pos; have hLam := P.Lam_pos; have hCq := P.Cq_pos
  have hCv : 0 < P.Cv := by linarith [P.Cv_ge]
  have hs0 : (0 : ℝ) ≤ P.s := Nat.cast_nonneg _
  obtain ⟨c2, hc2⟩ : ∃ c2 : ℝ, c2 = 3 * P.CR + 3 * P.K := ⟨_, rfl⟩
  have hc2p : 0 < c2 := by rw [hc2]; positivity
  obtain ⟨W, hW⟩ : ∃ W : ℝ, W = 5 * P.CR ^ 2 + 4 * P.CR * c2 + 2 * c2 ^ 2 := ⟨_, rfl⟩
  have hW0 : 0 ≤ W := by rw [hW]; positivity
  obtain ⟨ζ, hζ⟩ : ∃ ζ : ℝ, ζ = 1 / (8 * W + 8) := ⟨_, rfl⟩
  have hζ0 : 0 < ζ := by rw [hζ]; positivity
  obtain ⟨M, hM⟩ : ∃ M : ℝ, M = P.rhow + P.CR ^ 2 := ⟨_, rfl⟩
  have hM0 : 0 < M := by rw [hM]; positivity
  obtain ⟨C0, hC0⟩ : ∃ C0 : ℝ, C0 = Real.exp P.s * P.Cq ^ (1 / P.vk) := ⟨_, rfl⟩
  have hC00 : 0 < C0 := by rw [hC0]; positivity
  filter_upwards [ev_nat_ge (Real.exp 8), ev_nat_ge (2 * (P.s : ℝ) + 3),
    ev_log_ge (((P.s : ℝ) + 1) / P.cw), ev_log_ge 8,
    ev_c_logpow_le 2 (c := P.cdel) (η := 1 / 64) hcδ.le (by norm_num),
    ev_c_logpow_le 2 (c := P.cdel * P.K ^ 2) (η := 1) (by positivity) one_pos,
    ev_c_logpow_le 2 (c := 640 * P.K ^ 4) (η := 1) (by positivity) one_pos,
    ev_c_logpow_le_sqrt 3 (c := 24 * P.bS ^ 3 * P.CR ^ 3) (η := Real.log 2) (by positivity)
      (Real.log_pos (by norm_num)),
    ev_c_logpow_le_sqrt 1 (c := 44 * P.K ^ 2) (η := 1 / 8) (by positivity) (by norm_num),
    ev_c_logpow_le 2 (c := 24 * ((P.s : ℝ) + 1) * P.CN) (η := 1) (by positivity) one_pos,
    ev_c_logpow_le 2 (c := 6 * P.CN * (P.cw + P.s + 1)) (η := 1) (by positivity) one_pos,
    ev_nat_ge (2 * (P.bbar + P.B) + 2),
    ev_c_logpow_le 2 (c := P.Lam) (η := 8) hLam.le (by norm_num),
    ev_c_logpow_le_sqrt 1 (c := P.Cv) (η := 1) hCv.le one_pos,
    ev_c_logpow_le 6 (c := P.cdel) (η := ζ ^ 2) hcδ.le (by positivity),
    ev_c_logpow_le 2 (c := 20 * M) (η := 1) (by positivity) one_pos,
    ev_c_logpow_le_sqrt 3 (c := 44 * P.K ^ 2 * M) (η := 1 / 16) (by positivity) (by norm_num),
    ev_c_logpow_le 4 (c := 24 * P.CN * (P.cw + P.s + 1) * M) (η := 1) (by positivity) one_pos,
    ev_log_rpow_le (1 / 2) (3 * P.th / (4 * P.vk)) (1 / C0) (by positivity) (by positivity),
    ev_rpow_ge (a := P.th / (4 * P.vk)) (by positivity) 2]
    with n h8 h2s hlcw hl8 hδ8 hδK h640 hρ hE1 hd1 hF1 hnb hΛ hCvn hζn hM20 hE3 hF2 heq he2
  have h256 : (256 : ℝ) ≤ n := le_trans exp8_ge h8
  have hn1 : (1 : ℝ) ≤ n := by linarith
  have hn1' : 1 ≤ n := by exact_mod_cast hn1
  have hn0 : (0 : ℝ) < n := by linarith
  have hn2 : (2 : ℝ) ≤ n := by linarith
  have hl0 : 0 ≤ Real.log n := by linarith
  have hl3 : 3 ≤ Real.log n := by linarith
  have hsqn : 0 < Real.sqrt n := Real.sqrt_pos.mpr hn0
  have hNpos : 0 < (n : ℝ) - 1 := by linarith
  -- `δ_n` bounds
  have hd0 := P.dn_nonneg n
  have hd8 : P.dn n ≤ 1 / 8 := by
    have := P.dn_logpow_le n 0 (η := 1 / 8) (by norm_num) hn1' hl3 (by
      rw [show 2 + 2 * 0 = 2 from rfl]; linarith)
    simpa using this
  have hdK : P.dn n * P.K ≤ 1 := by
    have h := P.dn_logpow_le n 0 (η := 1 / P.K) (by positivity) hn1' hl3 (by
      rw [show 2 + 2 * 0 = 2 from rfl, div_pow, one_pow, one_div, ← div_eq_inv_mul,
        le_div_iff₀ (by positivity)]
      linarith)
    rw [pow_zero, mul_one, le_div_iff₀ hK] at h
    exact h
  have hdζ : P.dn n * Real.log n ^ 2 ≤ ζ := P.dn_logpow_le n 2 hζ0.le hn1' hl3 (by
    rw [show 2 + 2 * 2 = 6 from rfl]; exact hζn)
  -- the window
  have hscw : (P.s : ℝ) + 1 ≤ P.cw * Real.log n := by
    rw [div_le_iff₀ hcw] at hlcw; linarith
  have hsl : 0 ≤ (P.s : ℝ) * Real.log n := mul_nonneg hs0 hl0
  have hsq : P.s ≤ P.q n := by
    unfold q p1_q; apply Nat.le_floor
    rw [add_mul]; linarith
  have hq1 : 1 ≤ P.q n := by
    unfold q p1_q; apply Nat.le_floor
    push_cast; rw [add_mul]; linarith
  -- `h_n ≤ 1/8`
  have hdd : P.dn n ^ 2 * Real.log n ^ 2 ≤ ζ := by
    have : P.dn n ^ 2 ≤ P.dn n := by nlinarith
    calc P.dn n ^ 2 * Real.log n ^ 2 ≤ P.dn n * Real.log n ^ 2 :=
          mul_le_mul_of_nonneg_right this (sq_nonneg _)
      _ ≤ ζ := hdζ
  have hhnX : P.hnSeq n = 5 * P.CR ^ 2 * (P.dn n * Real.log n ^ 2) +
      4 * P.CR * c2 * (P.dn n * Real.log n ^ 2) + 2 * c2 ^ 2 * (P.dn n ^ 2 * Real.log n ^ 2) := by
    unfold hnSeq Dn; rw [hc2]; ring
  have hhn8 : P.hnSeq n ≤ 1 / 8 := by
    rw [hhnX]
    have k1 := mul_le_mul_of_nonneg_left hdζ (by positivity : (0 : ℝ) ≤ 5 * P.CR ^ 2)
    have k2 := mul_le_mul_of_nonneg_left hdζ (by positivity : (0 : ℝ) ≤ 4 * P.CR * c2)
    have k3 := mul_le_mul_of_nonneg_left hdd (by positivity : (0 : ℝ) ≤ 2 * c2 ^ 2)
    have hWζ : W * ζ ≤ 1 / 8 := by
      rw [hζ, mul_one_div, div_le_iff₀ (by positivity)]; linarith
    have hWe : 5 * P.CR ^ 2 * ζ + 4 * P.CR * c2 * ζ + 2 * c2 ^ 2 * ζ = W * ζ := by rw [hW]; ring
    linarith
  have hhn0 : 0 ≤ P.hnSeq n := P.hnSeq_nonneg n
  -- `ε₁^*, ε₂^*`
  rw [pow_one] at hE1 hCvn
  have hE : 44 * P.K ^ 2 * Real.log n / Real.sqrt n ≤ 1 / 8 := by
    rw [div_le_iff₀ hsqn]; linarith
  have he1s : P.eps1Star n ≤ 1 / 8 := le_trans (P.eps1Star_le hn1') hE
  have hFs : 1.5 * P.CN * (P.cw + P.s + 1) * Real.log n ^ 2 / n ≤ 1 / 4 := by
    rw [div_le_iff₀ hn0]; linarith
  have he2s : P.eps2Star n ≤ 3 / 8 := by linarith [P.eps2Star_le hn1']
  have he2nn : 0 ≤ P.eps2Star n := P.eps2Star_nonneg n
  -- `ε₃^*` and `ς_n`
  have he3 := P.eps3Star_le hn2 he2nn (by linarith)
  have hU1 : 2.04 / ((n : ℝ) - 1) * M * Real.log n ^ 2 ≤ 1 / 8 := by
    rw [div_mul_eq_mul_div, div_mul_eq_mul_div, div_le_iff₀ hNpos]
    linarith
  have hU2 : P.eps2Star n * (M * Real.log n ^ 2) ≤ 1 / 8 := by
    have h1 : 44 * P.K ^ 2 * Real.log n / Real.sqrt n * (M * Real.log n ^ 2) ≤ 1 / 16 := by
      rw [div_mul_eq_mul_div, div_le_iff₀ hsqn]
      have e : 44 * P.K ^ 2 * Real.log n * (M * Real.log n ^ 2) =
          44 * P.K ^ 2 * M * Real.log n ^ 3 := by ring
      rw [e]; exact hE3
    have h2 : 1.5 * P.CN * (P.cw + P.s + 1) * Real.log n ^ 2 / n * (M * Real.log n ^ 2) ≤ 1 / 16 := by
      rw [div_mul_eq_mul_div, div_le_iff₀ hn0]
      linarith
    have hML : 0 ≤ M * Real.log n ^ 2 := by positivity
    have h3 := mul_le_mul_of_nonneg_right (P.eps2Star_le hn1') hML
    nlinarith [h1, h2, h3]
  have hl2 : 1 ≤ Real.log n ^ 2 := by nlinarith
  have hR0 : 0 ≤ P.rhow + P.CR ^ 2 * Real.log n ^ 2 := by positivity
  have hRM : P.rhow + P.CR ^ 2 * Real.log n ^ 2 ≤ M * Real.log n ^ 2 := by
    rw [hM]; nlinarith [mul_le_mul_of_nonneg_left hl2 hrw.le]
  have h204 : 2.04 / ((n : ℝ) - 1) ≤ 1 / 4 := by rw [div_le_iff₀ hNpos]; linarith
  have h204nn : 0 ≤ 2.04 / ((n : ℝ) - 1) := div_nonneg (by norm_num) hNpos.le
  have hUnn : 0 ≤ 2.04 / ((n : ℝ) - 1) + 2 * P.eps2Star n := by linarith
  have he3U : P.eps3Star n * (P.rhow + P.CR ^ 2 * Real.log n ^ 2) ≤ 1 / 2 := by
    have k1 := mul_le_mul_of_nonneg_right he3 hR0
    have k2 := mul_le_mul_of_nonneg_left hRM hUnn
    nlinarith [hU1, hU2, k1, k2]
  have he31 : P.eps3Star n ≤ 1 := by linarith
  have hsign : P.sign n ≤ 3 / 8 := by
    have k3 : (1 + P.eps3Star n) * P.hnSeq n ≤ 2 * (1 / 8) :=
      mul_le_mul (by linarith) hhn8 hhn0 (by norm_num)
    rw [P.sign_eq]
    nlinarith [he3U, k3]
  have hlog2 := Real.log_two_gt_d9
  exact
    { a_exp := h8
      a_2s := by exact_mod_cast (show (2 * (P.s : ℝ)) ≤ n by linarith)
      a_cw := by linarith
      a_q1 := hq1
      a_sq := hsq
      b_d := hd8
      b_dK := hdK
      b_640 := by linarith
      c_rho := by unfold rhon; rw [div_le_iff₀ hsqn]; linarith
      d1 := by
        have : 3 * ((P.s : ℝ) + 1) * P.CN * (Real.log n) ^ 2 / ((n : ℝ) - 1) ≤ 1 / 4 := by
          rw [div_le_iff₀ hNpos]; linarith
        linarith
      d2 := by linarith
      d3 := by linarith
      d4 := by linarith
      d5 := by
        have := mul_le_mul_of_nonneg_left he1s hNpos.le
        linarith
      d6_lam := by rw [le_div_iff₀ hLam]; linarith
      d6_Cv := by linarith
      e_q := by
        rw [← hC0]
        calc C0 * Real.log n ^ (1 / 2 : ℝ) ≤ C0 * (1 / C0 * (n : ℝ) ^ (3 * P.th / (4 * P.vk))) :=
              mul_le_mul_of_nonneg_left heq hC00.le
          _ = (n : ℝ) ^ (3 * P.th / (4 * P.vk)) := by
              rw [← mul_assoc, mul_one_div_cancel hC00.ne', one_mul]
      e_two := he2 }

/-- `n_I` (paper §2.2). -/
theorem exists_nI : ∃ nI : ℕ, ∀ n ≥ nI, P.CondI n :=
  Filter.eventually_atTop.mp P.ev_CondI


/-! ### The superset base `𝔮_n`: the power-`ϰ` identity (no threshold needed) -/

/-- `𝔮_n^ϰ = ½ p^{ϰ-1} [c_D(n+1)]^{-1/2} (4 e C_W log n)^{ϰ/2}`. -/
lemma qSup_rpow_vk (p n : ℕ) :
    P.qSup p n ^ P.vk = 2⁻¹ * (p : ℝ) ^ (P.vk - 1) * (P.cD * ((n : ℝ) + 1)) ^ (-(1 / 2 : ℝ)) *
      (4 * Real.exp 1 * P.CW * Real.log n) ^ (P.vk / 2) := by
  have hv := P.vk_pos
  have hv0 : P.vk ≠ 0 := hv.ne'
  have hl : 0 ≤ Real.log n := Real.log_natCast_nonneg n
  have hcD := P.cD_pos
  have hCW := P.CW_pos
  have h2 : (0 : ℝ) ≤ 2 := by norm_num
  have hp0 : (0 : ℝ) ≤ p := Nat.cast_nonneg p
  have hc0 : 0 ≤ P.cD * ((n : ℝ) + 1) := by positivity
  have hX0 : 0 ≤ 4 * Real.exp 1 * P.CW * Real.log n := by positivity
  have ha : (0 : ℝ) ≤ (2 : ℝ) ^ (-(1 / P.vk)) := Real.rpow_nonneg h2 _
  have hb : (0 : ℝ) ≤ (p : ℝ) ^ (1 - 1 / P.vk) := Real.rpow_nonneg hp0 _
  have hc : (0 : ℝ) ≤ (P.cD * ((n : ℝ) + 1)) ^ (-(1 / (2 * P.vk))) := Real.rpow_nonneg hc0 _
  have hd : (0 : ℝ) ≤ Real.sqrt (4 * Real.exp 1 * P.CW * Real.log n) := Real.sqrt_nonneg _
  have e3 : 1 / (2 * P.vk) * P.vk = 1 / 2 := by
    rw [div_mul_eq_mul_div, one_mul, div_eq_div_iff (by positivity) (by norm_num)]; ring
  have ea : ((2 : ℝ) ^ (-(1 / P.vk))) ^ P.vk = 2⁻¹ := by
    rw [← Real.rpow_mul h2, neg_mul, div_mul_cancel₀ (1 : ℝ) hv0, Real.rpow_neg_one]
  have eb : ((p : ℝ) ^ (1 - 1 / P.vk)) ^ P.vk = (p : ℝ) ^ (P.vk - 1) := by
    rw [← Real.rpow_mul hp0, sub_mul, one_mul, div_mul_cancel₀ (1 : ℝ) hv0]
  have ec : ((P.cD * ((n : ℝ) + 1)) ^ (-(1 / (2 * P.vk)))) ^ P.vk =
      (P.cD * ((n : ℝ) + 1)) ^ (-(1 / 2 : ℝ)) := by
    rw [← Real.rpow_mul hc0, neg_mul, e3]
  have ed : (Real.sqrt (4 * Real.exp 1 * P.CW * Real.log n)) ^ P.vk =
      (4 * Real.exp 1 * P.CW * Real.log n) ^ (P.vk / 2) := by
    rw [Real.sqrt_eq_rpow, ← Real.rpow_mul hX0, show (1 : ℝ) / 2 * P.vk = P.vk / 2 by ring]
  unfold qSup
  rw [Real.mul_rpow (mul_nonneg (mul_nonneg ha hb) hc) hd, Real.mul_rpow (mul_nonneg ha hb) hc,
    Real.mul_rpow ha hb, ea, eb, ec, ed]

/-- `𝔮_n^ϰ ≤ C_𝔮 r_{n,ϰ}` for `n ≥ 1` and every `p` (the factor `2^{-1}` of `𝔮_n^ϰ` matches the `2` in
`C_𝔮 = (4eC_W)^{ϰ/2}/(2√c_D)`; the only loss is `(n+1)^{-1/2} ≤ n^{-1/2}`). -/
lemma qSup_rpow_vk_le (p : ℕ) {n : ℕ} (hn : 1 ≤ n) :
    P.qSup p n ^ P.vk ≤ P.Cq * rNKappa n p P.vk := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  have hl : 0 ≤ Real.log n := Real.log_natCast_nonneg n
  have hv := P.vk_pos
  have hcD := P.cD_pos
  have hCW := P.CW_pos
  have hp0 : (0 : ℝ) ≤ p := Nat.cast_nonneg p
  have hsn : 0 < Real.sqrt n := Real.sqrt_pos.2 hn0
  have hsc : 0 < Real.sqrt P.cD := Real.sqrt_pos.2 hcD
  have hc0 : 0 ≤ P.cD * ((n : ℝ) + 1) := by positivity
  have hE0 : 0 ≤ 4 * Real.exp 1 * P.CW := by positivity
  have hc : (P.cD * ((n : ℝ) + 1)) ^ (-(1 / 2 : ℝ)) ≤ 1 / (Real.sqrt P.cD * Real.sqrt n) := by
    rw [Real.rpow_neg hc0, ← Real.sqrt_eq_rpow, inv_eq_one_div, ← Real.sqrt_mul hcD.le]
    apply div_le_div_of_nonneg_left zero_le_one (Real.sqrt_pos.2 (mul_pos hcD hn0))
    exact Real.sqrt_le_sqrt (by nlinarith)
  have hs : Real.sqrt (Real.log n ^ P.vk) = Real.log n ^ (P.vk / 2) := by
    rw [Real.sqrt_eq_rpow, ← Real.rpow_mul hl, show P.vk * (1 / 2) = P.vk / 2 by ring]
  have hr : rNKappa n p P.vk = (p : ℝ) ^ (P.vk - 1) * (Real.log n ^ (P.vk / 2) / Real.sqrt n) := by
    unfold rNKappa
    rw [Real.sqrt_div (Real.rpow_nonneg hl _), hs]
  rw [P.qSup_rpow_vk p n, Real.mul_rpow hE0 hl, hr, P.Cq_eq]
  calc 2⁻¹ * (p : ℝ) ^ (P.vk - 1) * (P.cD * ((n : ℝ) + 1)) ^ (-(1 / 2 : ℝ)) *
        ((4 * Real.exp 1 * P.CW) ^ (P.vk / 2) * Real.log n ^ (P.vk / 2))
      ≤ 2⁻¹ * (p : ℝ) ^ (P.vk - 1) * (1 / (Real.sqrt P.cD * Real.sqrt n)) *
        ((4 * Real.exp 1 * P.CW) ^ (P.vk / 2) * Real.log n ^ (P.vk / 2)) := by
        gcongr
    _ = (4 * Real.exp 1 * P.CW) ^ (P.vk / 2) / (2 * Real.sqrt P.cD) *
        ((p : ℝ) ^ (P.vk - 1) * (Real.log n ^ (P.vk / 2) / Real.sqrt n)) := by
        ring

/-! ### Scalar consequences of `n ≥ n_I` -/

section CondIFacts

variable {P} {n : ℕ}

theorem CondI.n_ge_256 (hI : P.CondI n) : (256 : ℝ) ≤ n := le_trans exp8_ge hI.a_exp

theorem CondI.one_le_n (hI : P.CondI n) : 1 ≤ n := by
  have := hI.n_ge_256
  exact_mod_cast (show (1 : ℝ) ≤ n by linarith)

theorem CondI.three_le_n (hI : P.CondI n) : (3 : ℝ) ≤ n := by
  have := hI.n_ge_256; linarith

theorem CondI.log_ge_8 (hI : P.CondI n) : 8 ≤ Real.log n := by
  have h := Real.log_le_log (Real.exp_pos 8) hI.a_exp
  rwa [Real.log_exp] at h

/-- Radius from (c) and `n ≥ e⁸`: `16 𝖻 C_R log n ≤ √n` (as `(16 𝖻 C_R log n)³ = (4096/24) ϱ_n √n`). -/
theorem CondI.radius_16b (hI : P.CondI n) : 16 * P.bS * P.CR * Real.log n ≤ Real.sqrt n := by
  have hn := hI.n_ge_256
  have hn0 : (0 : ℝ) < n := by linarith
  have hr := Real.sqrt_pos.2 hn0
  have hr2 : Real.sqrt n ^ 2 = n := Real.sq_sqrt hn0.le
  have hl : 0 ≤ Real.log n := by linarith [hI.log_ge_8]
  have hc := hI.c_rho
  unfold rhon at hc
  rw [div_le_iff₀ hr] at hc
  have hl2 : Real.log 2 ≤ 1 := by have := Real.log_two_lt_d9; linarith
  have hb := P.bS_pos
  have hC := P.CR_pos
  have hy0 : 0 ≤ 16 * P.bS * P.CR * Real.log n := by positivity
  have hcube : (16 * P.bS * P.CR * Real.log n) ^ 3 ≤ Real.sqrt n ^ 3 := by
    have e : (16 * P.bS * P.CR * Real.log n) ^ 3 =
        (4096 / 24) * (24 * P.bS ^ 3 * P.CR ^ 3 * Real.log n ^ 3) := by ring
    have e2 : Real.sqrt n ^ 3 = Real.sqrt n * Real.sqrt n ^ 2 := by ring
    rw [e, e2, hr2]
    have h1 : 24 * P.bS ^ 3 * P.CR ^ 3 * Real.log n ^ 3 ≤ Real.sqrt n := by
      calc 24 * P.bS ^ 3 * P.CR ^ 3 * Real.log n ^ 3 ≤ Real.log 2 * Real.sqrt n := hc
        _ ≤ 1 * Real.sqrt n := mul_le_mul_of_nonneg_right hl2 hr.le
        _ = Real.sqrt n := one_mul _
    nlinarith [mul_le_mul_of_nonneg_right hn hr.le]
  exact (pow_le_pow_iff_left₀ hy0 hr.le (by norm_num)).1 hcube

theorem CondI.radius_4b (hI : P.CondI n) : P.CR * Real.log n ≤ Real.sqrt n / (4 * P.bS) := by
  have h := hI.radius_16b
  have hb := P.bS_pos
  have hC := P.CR_pos
  have hl : 0 ≤ Real.log n := by linarith [hI.log_ge_8]
  have hx : 0 ≤ P.bS * P.CR * Real.log n := by positivity
  rw [le_div_iff₀ (by positivity)]
  nlinarith

theorem CondI.eps3Star_nonneg (hI : P.CondI n) : 0 ≤ P.eps3Star n := by
  have hn := hI.n_ge_256
  have hN : 0 < (n : ℝ) - 1 := by linarith
  have hx0 := P.eps2Star_nonneg n
  have hx2 := hI.d2
  have h1x : 0 < 1 - P.eps2Star n := by linarith
  unfold eps3Star
  rw [sub_nonneg, le_div_iff₀ (mul_pos hN h1x), one_mul]
  have := mul_nonneg hN.le hx0
  nlinarith

/-- `ν/(2b + Q) ≤ (1 + ε₃^*)/2` with `ν = (n + 0.02)/2`, for `b ≥ 0` and `Q ≥ N(1 - ε₂^*)`. -/
theorem CondI.nu_div_le_half_one_add_eps3Star (hI : P.CondI n) {b Q : ℝ} (hb : 0 ≤ b)
    (hQ : ((n : ℝ) - 1) * (1 - P.eps2Star n) ≤ Q) :
    ((n : ℝ) + 0.02) / 2 / (2 * b + Q) ≤ (1 + P.eps3Star n) / 2 := by
  have hn := hI.n_ge_256
  have hN : 0 < (n : ℝ) - 1 := by linarith
  have hD : 0 < ((n : ℝ) - 1) * (1 - P.eps2Star n) := mul_pos hN (by linarith [hI.d2])
  have h1 : 1 + P.eps3Star n = ((n : ℝ) + 0.02) / (((n : ℝ) - 1) * (1 - P.eps2Star n)) := by
    unfold eps3Star; ring
  rw [h1]
  have hden : ((n : ℝ) - 1) * (1 - P.eps2Star n) ≤ 2 * b + Q := by linarith
  calc ((n : ℝ) + 0.02) / 2 / (2 * b + Q)
      ≤ ((n : ℝ) + 0.02) / 2 / (((n : ℝ) - 1) * (1 - P.eps2Star n)) :=
        div_le_div_of_nonneg_left (by positivity) hD hden
    _ = ((n : ℝ) + 0.02) / (((n : ℝ) - 1) * (1 - P.eps2Star n)) / 2 := by ring

/-- The scalar inequality (2.3): `(1 + 5δ_n)(w + a)² ≤ w² + h_n` for `0 ≤ w ≤ C_R log n`, `0 ≤ a ≤ Δ_n`. -/
theorem CondI.sq_add_le_add_hn (hI : P.CondI n) {w a : ℝ} (hw0 : 0 ≤ w)
    (hw : w ≤ P.CR * Real.log n) (ha0 : 0 ≤ a) (ha : a ≤ P.Dn n) :
    (1 + 5 * P.dn n) * (w + a) ^ 2 ≤ w ^ 2 + P.hnSeq n := by
  have hd0 := P.dn_nonneg n
  have hd8 := hI.b_d
  have hR0 : 0 ≤ P.CR * Real.log n := le_trans hw0 hw
  have hΔ0 : 0 ≤ P.Dn n := le_trans ha0 ha
  have h5 : 5 * P.dn n ≤ 1 := by linarith
  have hsq : (w + a) ^ 2 ≤ (P.CR * Real.log n + P.Dn n) ^ 2 :=
    pow_le_pow_left₀ (by positivity) (by linarith) 2
  have hcross : 2 * w * a + a ^ 2 ≤ 2 * (P.CR * Real.log n) * P.Dn n + P.Dn n ^ 2 := by
    have h1 : w * a ≤ (P.CR * Real.log n) * P.Dn n := mul_le_mul hw ha ha0 hR0
    have h2 : a ^ 2 ≤ P.Dn n ^ 2 := pow_le_pow_left₀ ha0 ha 2
    linarith
  have hhn : P.hnSeq n = 5 * P.dn n * (P.CR * Real.log n) ^ 2 +
      2 * (2 * (P.CR * Real.log n) * P.Dn n + P.Dn n ^ 2) := by
    unfold hnSeq; ring
  rw [hhn]
  have h3 : 5 * P.dn n * (w + a) ^ 2 ≤ 5 * P.dn n * (P.CR * Real.log n + P.Dn n) ^ 2 :=
    mul_le_mul_of_nonneg_left hsq (by linarith)
  have hY : 0 ≤ 2 * (P.CR * Real.log n) * P.Dn n + P.Dn n ^ 2 :=
    add_nonneg (mul_nonneg (mul_nonneg (by norm_num) hR0) hΔ0) (sq_nonneg _)
  have h4 : 5 * P.dn n * (2 * (P.CR * Real.log n) * P.Dn n + P.Dn n ^ 2) ≤
      2 * (P.CR * Real.log n) * P.Dn n + P.Dn n ^ 2 := mul_le_of_le_one_left hY h5
  nlinarith [h3, h4, hcross]

/-- `x_d = d{log(5p) + 1} + t ≤ C_R² (log n)²/12` for `d ≤ q`, `t ≤ (log n)²`, `2 ≤ p ≤ n^A`. -/
theorem CondI.xd_le_CR_sq (hI : P.CondI n) {d p : ℕ} {t : ℝ} (hd : d ≤ P.q n) (_ht1 : 1 ≤ t)
    (ht : t ≤ (Real.log n) ^ 2) (hp : 2 ≤ p) (hpA : (p : ℝ) ≤ (n : ℝ) ^ P.A) :
    (d : ℝ) * (Real.log (5 * (p : ℝ)) + 1) + t ≤ P.CR ^ 2 * (Real.log n) ^ 2 / 12 := by
  have hl8 := hI.log_ge_8
  have hn1 := hI.one_le_n
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn1
  have hp1 : (1 : ℝ) ≤ p := by exact_mod_cast (show 1 ≤ p by omega)
  have hp0 : (0 : ℝ) < p := by linarith
  have hA := P.A_pos
  have hcw := P.hcw
  have hs0 : (0 : ℝ) ≤ P.s := Nat.cast_nonneg _
  have h5 : Real.log 5 + 1 ≤ Real.log n := by
    have := Real.log_le_sub_one_of_pos (show (0 : ℝ) < 5 by norm_num)
    linarith
  have hlogp : Real.log (p : ℝ) ≤ P.A * Real.log n := by
    have := Real.log_le_log hp0 hpA
    rwa [Real.log_rpow hn0] at this
  have hlog5p : Real.log (5 * (p : ℝ)) = Real.log 5 + Real.log p :=
    Real.log_mul (by norm_num) hp0.ne'
  have hX0 : 0 ≤ Real.log (5 * (p : ℝ)) + 1 := by
    have : 0 ≤ Real.log (5 * (p : ℝ)) := Real.log_nonneg (by linarith)
    linarith
  have hX : Real.log (5 * (p : ℝ)) + 1 ≤ (P.A + 1) * Real.log n := by
    rw [hlog5p]; linarith
  have hdq : (d : ℝ) ≤ (P.cw + P.s) * Real.log n :=
    le_trans (by exact_mod_cast hd) (P.q_le n hn1)
  have hl0 : 0 ≤ Real.log n := by linarith
  have h1 : (d : ℝ) * (Real.log (5 * (p : ℝ)) + 1) ≤
      (P.cw + P.s) * Real.log n * ((P.A + 1) * Real.log n) :=
    mul_le_mul hdq hX hX0 (by positivity)
  have hcoef : (P.cw + P.s) * (P.A + 1) + 1 ≤
      (((P.s : ℝ) + 1) * (P.A + 1) + 1) * (P.cw + P.s + 1) := by
    have : 0 ≤ (P.A + 1) * ((P.s : ℝ) * (P.cw + P.s + 1) + 1) := by positivity
    nlinarith
  have h2 := mul_le_mul_of_nonneg_right hcoef (sq_nonneg (Real.log n))
  rw [P.CR_sq']
  nlinarith [h1, h2, ht]

/-! ### The superset base `𝔮_n` (Lemma Sup(b)) -/

/-- `𝔮_n^ϰ ≤ C_𝔮 r_{n,ϰ}` (for every `p`; uses only `(n + 1)^{-1/2} ≤ n^{-1/2}`). -/
theorem CondI.qSup_rpow_vk_le (hI : P.CondI n) (p : ℕ) :
    P.qSup p n ^ P.vk ≤ P.Cq * rNKappa n p P.vk :=
  P.qSup_rpow_vk_le p hI.one_le_n

/-- `𝔮_n ≤ C_𝔮^{1/ϰ} (log n)^{1/2} n^{-ϑ/ϰ}` for `2 ≤ p ≤ n^A`. -/
theorem CondI.qSup_le_env (hI : P.CondI n) {p : ℕ} (hp2 : 2 ≤ p) (hpA : (p : ℝ) ≤ (n : ℝ) ^ P.A) :
    P.qSup p n ≤ P.Cq ^ (1 / P.vk) * (Real.log n ^ (1 / 2 : ℝ) / (n : ℝ) ^ (P.th / P.vk)) := by
  have hn1 := hI.one_le_n
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn1
  have hl : 0 ≤ Real.log n := by linarith [hI.log_ge_8]
  have hv := P.vk_pos
  have hq0 := P.qSup_nonneg p n
  have hCq := P.Cq_pos
  have hθ : 0 < (n : ℝ) ^ P.th := Real.rpow_pos_of_pos hn0 _
  have hB : P.qSup p n ^ P.vk ≤ P.Cq * (Real.log n ^ (P.vk / 2) / (n : ℝ) ^ P.th) :=
    le_trans (hI.qSup_rpow_vk_le p)
      (mul_le_mul_of_nonneg_left (rNKappa_le_envelope hn1 P.hvk1 hp2 hpA) hCq.le)
  have h1 : P.qSup p n ≤ (P.Cq * (Real.log n ^ (P.vk / 2) / (n : ℝ) ^ P.th)) ^ (1 / P.vk) := by
    have h := Real.rpow_le_rpow (Real.rpow_nonneg hq0 P.vk) hB (by positivity : (0 : ℝ) ≤ 1 / P.vk)
    rwa [← Real.rpow_mul hq0, mul_one_div_cancel hv.ne', Real.rpow_one] at h
  have h2 : (P.Cq * (Real.log n ^ (P.vk / 2) / (n : ℝ) ^ P.th)) ^ (1 / P.vk) =
      P.Cq ^ (1 / P.vk) * (Real.log n ^ (1 / 2 : ℝ) / (n : ℝ) ^ (P.th / P.vk)) := by
    rw [Real.mul_rpow hCq.le (div_nonneg (Real.rpow_nonneg hl _) hθ.le),
      Real.div_rpow (Real.rpow_nonneg hl _) hθ.le, ← Real.rpow_mul hl, ← Real.rpow_mul hn0.le,
      div_mul_eq_mul_div, mul_one_div_cancel hv.ne', mul_one_div]
  rw [← h2]
  exact h1

/-- `e^s 𝔮_n ≤ n^{-ϑ/(4ϰ)}` (condition (e), `2 ≤ p ≤ n^A`). -/
theorem CondI.exp_s_mul_qSup_le (hI : P.CondI n) {p : ℕ} (hp2 : 2 ≤ p)
    (hpA : (p : ℝ) ≤ (n : ℝ) ^ P.A) :
    Real.exp P.s * P.qSup p n ≤ (n : ℝ) ^ (-(P.th / (4 * P.vk))) := by
  have hn0 : (0 : ℝ) < n := by have := hI.n_ge_256; linarith
  have h := hI.qSup_le_env hp2 hpA
  have he := hI.e_q
  calc Real.exp P.s * P.qSup p n
      ≤ Real.exp P.s * (P.Cq ^ (1 / P.vk) * (Real.log n ^ (1 / 2 : ℝ) / (n : ℝ) ^ (P.th / P.vk))) :=
        mul_le_mul_of_nonneg_left h (Real.exp_pos _).le
    _ = Real.exp P.s * P.Cq ^ (1 / P.vk) * Real.log n ^ (1 / 2 : ℝ) / (n : ℝ) ^ (P.th / P.vk) := by
        ring
    _ ≤ (n : ℝ) ^ (3 * P.th / (4 * P.vk)) / (n : ℝ) ^ (P.th / P.vk) :=
        div_le_div_of_nonneg_right he (Real.rpow_nonneg hn0.le _)
    _ = (n : ℝ) ^ (-(P.th / (4 * P.vk))) := by
        rw [← Real.rpow_sub hn0]
        congr 1
        ring

/-- `e^s 𝔮_n ≤ 1/2`. -/
theorem CondI.exp_s_mul_qSup_le_half (hI : P.CondI n) {p : ℕ} (hp2 : 2 ≤ p)
    (hpA : (p : ℝ) ≤ (n : ℝ) ^ P.A) : Real.exp P.s * P.qSup p n ≤ 1 / 2 := by
  have hn0 : (0 : ℝ) < n := by have := hI.n_ge_256; linarith
  refine le_trans (hI.exp_s_mul_qSup_le hp2 hpA) ?_
  rw [Real.rpow_neg hn0.le, inv_eq_one_div]
  exact div_le_div_of_nonneg_left zero_le_one two_pos hI.e_two

/-- `𝔮_n ≤ 1/2`. -/
theorem CondI.qSup_le_half (hI : P.CondI n) {p : ℕ} (hp2 : 2 ≤ p)
    (hpA : (p : ℝ) ≤ (n : ℝ) ^ P.A) : P.qSup p n ≤ 1 / 2 := by
  have h := hI.exp_s_mul_qSup_le_half hp2 hpA
  have h1 : 1 ≤ Real.exp (P.s : ℝ) := Real.one_le_exp (Nat.cast_nonneg _)
  have := le_mul_of_one_le_left (P.qSup_nonneg p n) h1
  linarith

/-- `C_𝔮 r_{n,ϰ} ≤ 1`, directly from (e) and `C_𝔮 ≥ 1` (sketch §2.4). -/
theorem CondI.Cq_mul_rNKappa_le_one (hI : P.CondI n) {p : ℕ} (hp2 : 2 ≤ p)
    (hpA : (p : ℝ) ≤ (n : ℝ) ^ P.A) : P.Cq * rNKappa n p P.vk ≤ 1 := by
  have hn1 := hI.one_le_n
  have hn1' : (1 : ℝ) ≤ n := by exact_mod_cast hn1
  have hn0 : (0 : ℝ) < n := by linarith
  have hl : 0 ≤ Real.log n := by linarith [hI.log_ge_8]
  have hv := P.vk_pos
  have hCq := P.Cq_pos
  have hth := P.th_pos
  have hZ0 : 0 ≤ P.Cq ^ (1 / P.vk) * Real.log n ^ (1 / 2 : ℝ) := by positivity
  have hZ : P.Cq ^ (1 / P.vk) * Real.log n ^ (1 / 2 : ℝ) ≤ (n : ℝ) ^ (3 * P.th / (4 * P.vk)) := by
    have he := hI.e_q
    have h1 : 1 ≤ Real.exp (P.s : ℝ) := Real.one_le_exp (Nat.cast_nonneg _)
    have : P.Cq ^ (1 / P.vk) * Real.log n ^ (1 / 2 : ℝ) ≤
        Real.exp P.s * P.Cq ^ (1 / P.vk) * Real.log n ^ (1 / 2 : ℝ) := by
      rw [mul_assoc]; exact le_mul_of_one_le_left hZ0 h1
    linarith
  have e1 : (1 / 2 : ℝ) * P.vk = P.vk / 2 := by ring
  have e2 : 3 * P.th / (4 * P.vk) * P.vk = 3 * P.th / 4 := by
    rw [div_mul_eq_mul_div, div_eq_div_iff (by positivity) (by norm_num)]; ring
  have hZv : P.Cq * Real.log n ^ (P.vk / 2) ≤ (n : ℝ) ^ (3 * P.th / 4) := by
    have h := Real.rpow_le_rpow hZ0 hZ hv.le
    rw [Real.mul_rpow (by positivity) (by positivity), ← Real.rpow_mul hCq.le, ← Real.rpow_mul hl,
      ← Real.rpow_mul hn0.le, one_div_mul_cancel hv.ne', Real.rpow_one, e1, e2] at h
    exact h
  have hr := rNKappa_le_envelope hn1 P.hvk1 hp2 hpA
  calc P.Cq * rNKappa n p P.vk ≤ P.Cq * (Real.log n ^ (P.vk / 2) / (n : ℝ) ^ P.th) :=
        mul_le_mul_of_nonneg_left hr hCq.le
    _ = P.Cq * Real.log n ^ (P.vk / 2) / (n : ℝ) ^ P.th := by ring
    _ ≤ (n : ℝ) ^ (3 * P.th / 4) / (n : ℝ) ^ P.th :=
        div_le_div_of_nonneg_right hZv (Real.rpow_nonneg hn0.le _)
    _ ≤ 1 := by
        rw [div_le_one (Real.rpow_pos_of_pos hn0 _)]
        exact Real.rpow_le_rpow_of_exponent_le hn1' (by linarith)

/-- `r_{n,ϰ} ≤ 1`. -/
theorem CondI.rNKappa_le_one (hI : P.CondI n) {p : ℕ} (hp2 : 2 ≤ p)
    (hpA : (p : ℝ) ≤ (n : ℝ) ^ P.A) : rNKappa n p P.vk ≤ 1 := by
  have h := hI.Cq_mul_rNKappa_le_one hp2 hpA
  have := le_mul_of_one_le_left (rNKappa_nonneg n p P.vk) P.Cq_ge_one
  linarith

/-- `n^{-2} ≤ r_{n,ϰ}` (for `p ≥ 1`). -/
theorem CondI.inv_sq_le_rNKappa (hI : P.CondI n) {p : ℕ} (hp : 1 ≤ p) :
    (n : ℝ) ^ (-(2 : ℝ)) ≤ rNKappa n p P.vk := by
  have hl := hI.log_ge_8
  have hn0 : (0 : ℝ) < n := by have := hI.n_ge_256; linarith
  have hrN := rNKappa_pos P.vk (by linarith) hp
  rw [← Real.log_le_log_iff (by positivity) hrN, Real.log_rpow hn0, log_rNKappa P.vk (by linarith) hp]
  have h1 : 0 ≤ (P.vk - 1) * Real.log p :=
    mul_nonneg (by linarith [P.hvk1]) (Real.log_natCast_nonneg p)
  have h2 : 0 ≤ P.vk / 2 * Real.log (Real.log n) :=
    mul_nonneg (by linarith [P.vk_pos]) (Real.log_nonneg (by linarith))
  linarith

end CondIFacts

/-! ## §5 The threshold `n_II` (sketch §3, (II-1), (II-2)) and the Lemma U scalars (N3) -/

/-- `n_II`: `CondI` plus (II-1) and (II-2); it no longer depends on `φ` or `C_β`. -/
structure CondII (n : ℕ) : Prop where
  condI : P.CondI n
  log_ge_9 : 9 ≤ Real.log n
  rhou_le : P.rhou ≤ 48 * Real.log n
  n_div_4 : ((P.s : ℝ) * (P.A + 1) + 2) * Real.log n ≤ (n : ℝ) / 4
  tail_bound : ∀ s0 ∈ Finset.Icc 1 P.s,
    (2 : ℝ) ^ ((3 / 2 : ℝ) * (P.s : ℝ)) * P.Cq ^ (j0kappa P.A P.vk s0 + 1) *
      (Real.log n) ^ (P.vk * (j0kappa P.A P.vk s0 : ℝ) / 2) * (n : ℝ) ^ (-P.th) ≤ 1

theorem ev_CondII : ∀ᶠ n : ℕ in atTop, P.CondII n := by
  have hCq := P.Cq_pos
  have hθ := P.th_pos
  have eT : ∀ᶠ n : ℕ in atTop, ∀ s0 ∈ Finset.Icc 1 P.s,
      (2 : ℝ) ^ ((3 / 2 : ℝ) * (P.s : ℝ)) * P.Cq ^ (j0kappa P.A P.vk s0 + 1) *
        (Real.log n) ^ (P.vk * (j0kappa P.A P.vk s0 : ℝ) / 2) * (n : ℝ) ^ (-P.th) ≤ 1 := by
    rw [Filter.eventually_all_finset]
    intro s0 _
    exact ev_logrpow_mul_rpow_neg_le _ P.th _ 1 hθ (by positivity) one_pos
  have h4 : 0 ≤ 4 * ((P.s : ℝ) * (P.A + 1) + 2) := by have := P.A_pos; positivity
  filter_upwards [P.ev_CondI, ev_log_ge 9, ev_log_ge (P.rhou / 48),
    ev_c_logpow_le 1 (c := 4 * ((P.s : ℝ) * (P.A + 1) + 2)) (η := 1) h4 one_pos, eT]
    with n hI h9 hρ hq hT
  rw [pow_one] at hq
  exact
    { condI := hI
      log_ge_9 := h9
      rhou_le := by linarith
      n_div_4 := by linarith
      tail_bound := hT }

/-- `n_II`. -/
theorem exists_nII : ∃ nII : ℕ, ∀ n ≥ nII, P.CondII n :=
  Filter.eventually_atTop.mp P.ev_CondII

/-- Lemma U, noise side: `8ϰ(A(s₀ + j_*) + 1) log n + 32(s₀ + j_*) + 1 ≤ 4ϰ C_* log n`
(`4C_* - 8(A(s₀+j_*)+1) ≥ 4(s₀ + j_*)` from `j_* ≥ (2A+1)s₀`; `log n ≥ 9`). -/
theorem lemU_noise_le {n s0 : ℕ} (hl : 9 ≤ Real.log n) (h1 : 1 ≤ s0) :
    8 * P.vk * (P.A * ((s0 : ℝ) + (j0kappa P.A P.vk s0 : ℝ)) + 1) * Real.log n
      + 32 * ((s0 : ℝ) + (j0kappa P.A P.vk s0 : ℝ)) + 1
      ≤ 4 * P.vk * p1_CstarSel s0 P.A P.vk * Real.log n := by
  have hA := P.hA
  have hv := P.hvk1
  have hθ : 0 < thetaKappa P.A P.vk := P.th_pos
  have hθ2 : thetaKappa P.A P.vk ≤ 1 / 2 := P.th_le_half
  have hs : (1 : ℝ) ≤ s0 := by exact_mod_cast h1
  have hj0 : (0 : ℝ) ≤ (j0kappa P.A P.vk s0 : ℝ) := Nat.cast_nonneg _
  have hjlow : (2 * P.A + 1) * (s0 : ℝ) ≤ (j0kappa P.A P.vk s0 : ℝ) := by
    have hlb := j0kappa_lower_bound P.A P.vk s0
    have h2θ : 0 < 2 * thetaKappa P.A P.vk := by linarith
    have hge : (2 * P.A + 1) * (s0 : ℝ) ≤ (2 * P.A + 1) * s0 / (2 * thetaKappa P.A P.vk) := by
      rw [le_div_iff₀ h2θ]
      exact mul_le_of_le_one_right (by have := P.A_pos; positivity) (by linarith)
    linarith
  have hlogj : 0 ≤ Real.log ((j0kappa P.A P.vk s0 : ℝ) + 1) := Real.log_nonneg (by linarith)
  have hCst : p1_CstarSel s0 P.A P.vk = 2 * (s0 : ℝ) + 3 * (P.A * (j0kappa P.A P.vk s0 : ℝ) +
      (s0 : ℝ) + Real.log ((j0kappa P.A P.vk s0 : ℝ) + 1) + 1) := rfl
  rw [hCst]
  have hq : 0 ≤ 2 * P.A ^ 2 - 3 * P.A + 3 := by nlinarith [sq_nonneg (P.A - 3 / 4)]
  have hm1 := mul_le_mul_of_nonneg_left hjlow (by linarith : (0 : ℝ) ≤ P.A - 1)
  have hm2 := mul_nonneg hq (by linarith : (0 : ℝ) ≤ (s0 : ℝ))
  have hkey : (s0 : ℝ) + (j0kappa P.A P.vk s0 : ℝ) ≤
      2 * (s0 : ℝ) + 3 * (P.A * (j0kappa P.A P.vk s0 : ℝ) + (s0 : ℝ) +
        Real.log ((j0kappa P.A P.vk s0 : ℝ) + 1) + 1) -
        2 * (P.A * ((s0 : ℝ) + (j0kappa P.A P.vk s0 : ℝ)) + 1) := by
    nlinarith [hm1, hm2, hlogj]
  have hl0 : 0 ≤ Real.log n := by linarith
  have hvp := P.vk_pos
  have h4 := mul_le_mul_of_nonneg_left hkey (by positivity : (0 : ℝ) ≤ 4 * P.vk * Real.log n)
  have h36 : 36 ≤ 4 * P.vk * Real.log n := by nlinarith
  have hsj : (0 : ℝ) ≤ (s0 : ℝ) + (j0kappa P.A P.vk s0 : ℝ) := by linarith
  have h5 := mul_le_mul_of_nonneg_right h36 hsj
  nlinarith [h4, h5]

section CondIIFacts

variable {P} {n : ℕ}

/-- Lemma U, rate side: `(s₀(A+1) + 2) log n ≤ min((c log n - ρ_u)/8, n/4)` with `c = C_β²/16`. -/
theorem CondII.lemU_rate_min_ge (hII : P.CondII n) {s0 : ℕ} {Cβ : ℝ}
    (hC : p1_CselKappa P.s P.A P.vk < Cβ) (h1 : 1 ≤ s0) (hs : s0 ≤ P.s) :
    ((s0 : ℝ) * (P.A + 1) + 2) * Real.log n ≤
      min ((Cβ ^ 2 / 16 * Real.log n - P.rhou) / 8) ((n : ℝ) / 4) := by
  have hl : 9 ≤ Real.log n := hII.log_ge_9
  have hl0 : 0 ≤ Real.log n := by linarith
  have hA := P.hA
  have hs0 : (1 : ℝ) ≤ s0 := by exact_mod_cast h1
  have hss : (s0 : ℝ) ≤ P.s := by exact_mod_cast hs
  have hX : (s0 : ℝ) * (P.A + 1) + 2 ≤ (P.s : ℝ) * (P.A + 1) + 2 := by
    have := mul_le_mul_of_nonneg_right hss (by linarith : (0 : ℝ) ≤ P.A + 1)
    linarith
  have hX4 : 4 ≤ (s0 : ℝ) * (P.A + 1) + 2 := by
    have := mul_le_mul hs0 (by linarith : (2 : ℝ) ≤ P.A + 1) (by norm_num) (by linarith)
    linarith
  have hcc := thirtytwo_margin_lt_cc hC h1 hs
  refine le_min ?_ ?_
  · rw [le_div_iff₀ (by norm_num)]
    have hρ := hII.rhou_le
    have k1 := mul_le_mul_of_nonneg_right hcc.le hl0
    have k2 := mul_le_mul_of_nonneg_right hX4 hl0
    nlinarith [k1, k2, hρ]
  · calc ((s0 : ℝ) * (P.A + 1) + 2) * Real.log n ≤ ((P.s : ℝ) * (P.A + 1) + 2) * Real.log n :=
          mul_le_mul_of_nonneg_right hX hl0
      _ ≤ (n : ℝ) / 4 := hII.n_div_4

end CondIIFacts

end P1BPar

/-! ## §6 The `K_{s₀,k}` family, `rpow_sum_le`, and the common selection witnesses (memo §3, sketch §2.5) -/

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

/-- `max_{1 ≤ s₀ ≤ s} max{K_{s₀,0}, K_{s₀,j_*(s₀)}}`. -/
def KselMax (s : ℕ) (A varkappa : ℝ) : ℝ :=
  (Finset.Icc 1 s).fold max 0 fun k => max (Ksel k 0) (Ksel k (j0kappa A varkappa k))

lemma Ksel_le_max {s s0 : ℕ} (h1 : 1 ≤ s0) (hs : s0 ≤ s) (A varkappa : ℝ) :
    Ksel s0 0 ≤ KselMax s A varkappa ∧ Ksel s0 (j0kappa A varkappa s0) ≤ KselMax s A varkappa := by
  have h : max (Ksel s0 0) (Ksel s0 (j0kappa A varkappa s0)) ≤ KselMax s A varkappa := by
    unfold KselMax; rw [Finset.le_fold_max]; exact Or.inr ⟨s0, Finset.mem_Icc.mpr ⟨h1, hs⟩, le_rfl⟩
  exact ⟨le_trans (le_max_left _ _) h, le_trans (le_max_right _ _) h⟩

/-- `Θ_ε := max{1, (48 e^{ρ_w} K_max / ε)^{3/2}}` (new arity: `κ̄`, `c_ψ` through `ρ_w`; independent of `c_w`). -/
def ThetaEps (ε : ℝ) (s : ℕ) (A cψ κbar varkappa : ℝ) : ℝ :=
  max 1 ((48 * Real.exp (p1_rhow cψ κbar) * KselMax s A varkappa / ε) ^ ((3 / 2 : ℝ)))

/-- `K_ε := 2^s (1 + Θ_ε C_𝔮 + Θ_ε) + Θ_ε C_𝔮` (one witness for both clauses; independent of `c_w`). -/
def Keps (ε : ℝ) (s : ℕ) (A cψ κbar varkappa : ℝ) : ℝ :=
  let Θ := ThetaEps ε s A cψ κbar varkappa
  let Cq := p1b_Cq s A cψ varkappa
  (2 : ℝ) ^ s * (1 + Θ * Cq + Θ) + Θ * Cq

lemma one_le_ThetaEps (ε : ℝ) (s : ℕ) (A cψ κbar varkappa : ℝ) :
    1 ≤ ThetaEps ε s A cψ κbar varkappa := le_max_left _ _

lemma ThetaEps_ge_pow (ε : ℝ) (s : ℕ) (A cψ κbar varkappa : ℝ) :
    (48 * Real.exp (p1_rhow cψ κbar) * KselMax s A varkappa / ε) ^ ((3 / 2 : ℝ)) ≤
      ThetaEps ε s A cψ κbar varkappa := le_max_right _ _

/-- `16 e^ρ K Θ^{-2/3} ≤ ε/3` whenever `Θ ≥ max{1, (48 e^ρ K_max/ε)^{3/2}}` and `K ≤ K_max`. -/
theorem tail_le_third {ε K Kmax ρ Θ : ℝ} (hε : 0 < ε) (hK : 0 < K) (hKm : K ≤ Kmax)
    (hΘ : (48 * Real.exp ρ * Kmax / ε) ^ ((3 / 2 : ℝ)) ≤ Θ) (hΘ1 : 1 ≤ Θ) :
    16 * Real.exp ρ * K * Θ ^ (-(2 / 3 : ℝ)) ≤ ε / 3 := by
  have he := Real.exp_pos ρ
  have hKm0 : 0 < Kmax := lt_of_lt_of_le hK hKm
  have hY : 0 < 48 * Real.exp ρ * Kmax / ε := by positivity
  have hΘ0 : 0 < Θ := by linarith
  have hs : 48 * Real.exp ρ * Kmax / ε ≤ Θ ^ (2 / 3 : ℝ) := by
    have h := Real.rpow_le_rpow (Real.rpow_nonneg hY.le _) hΘ (by norm_num : (0 : ℝ) ≤ 2 / 3)
    rwa [← Real.rpow_mul hY.le, show (3 / 2 : ℝ) * (2 / 3) = 1 by norm_num, Real.rpow_one] at h
  have hp : 0 < Θ ^ (2 / 3 : ℝ) := Real.rpow_pos_of_pos hΘ0 _
  rw [Real.rpow_neg hΘ0.le, ← div_eq_mul_inv, div_le_iff₀ hp]
  have e : ε / 3 * (48 * Real.exp ρ * Kmax / ε) = 16 * Real.exp ρ * Kmax := by
    field_simp
    ring
  calc 16 * Real.exp ρ * K ≤ 16 * Real.exp ρ * Kmax := by gcongr
    _ = ε / 3 * (48 * Real.exp ρ * Kmax / ε) := e.symm
    _ ≤ ε / 3 * Θ ^ (2 / 3 : ℝ) := by gcongr

/-- The tail bound at the witness: `16 e^{ρ_w} K Θ_ε^{-2/3} ≤ ε/3` for `K ≤ K_max(s, A, ϰ)`. -/
theorem tail_le_third_ThetaEps {ε K : ℝ} {s : ℕ} {A cψ κbar varkappa : ℝ} (hε : 0 < ε) (hK : 0 < K)
    (hKm : K ≤ KselMax s A varkappa) :
    16 * Real.exp (p1_rhow cψ κbar) * K * ThetaEps ε s A cψ κbar varkappa ^ (-(2 / 3 : ℝ)) ≤ ε / 3 :=
  tail_le_third hε hK hKm (ThetaEps_ge_pow ε s A cψ κbar varkappa) (one_le_ThetaEps ε s A cψ κbar varkappa)

theorem Keps_pos (ε : ℝ) (s : ℕ) {A cψ : ℝ} (κbar varkappa : ℝ) (hA : 0 ≤ A) (hψ : 0 < cψ) :
    0 < Keps ε s A cψ κbar varkappa := by
  have hΘ : 1 ≤ ThetaEps ε s A cψ κbar varkappa := one_le_ThetaEps ε s A cψ κbar varkappa
  have hC : 0 < p1b_Cq s A cψ varkappa := p1b_Cq_pos s hA hψ
  have h1 : 0 < ThetaEps ε s A cψ κbar varkappa := by linarith
  show 0 < (2 : ℝ) ^ s * (1 + ThetaEps ε s A cψ κbar varkappa * p1b_Cq s A cψ varkappa +
      ThetaEps ε s A cψ κbar varkappa) + ThetaEps ε s A cψ κbar varkappa * p1b_Cq s A cψ varkappa
  positivity

end P1B
end Cor2G
end SmcBvs
