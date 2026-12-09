import SmcBvs.Cor2G.Part1.Defs
import SmcBvs.Hellinger.Reduction
import SmcBvs.Posterior.ClosedForm

/-!
# Corollary 2G, Part I(i): the size-capped posterior contracts (`A4_cor2g_part1.tex` §§2.1–2.8)

Core of Part I(i) in the reduced units `α_𝒞 = 0`, `σ_𝒞 = 1` (§0.1), following `A4_cor2g_part1.tex` §§2.1–2.8 with the
CP-A gap fix `δ_n := 51 L² √({q log(9 n^A) + (log n)² + 3} / n)` (`p1_delta`, `W2_RULES.md` §3.4) and the tier-1
overlap of `W2_RULES.md` §3.5 (items (E0), (E1′), (N2′), (N3′), (E3′) clause 1, (E5′) of Lemma 2.2 and Lemma 2.1 need
only `1 ≤ t ≤ (log n)²`; they are exported for `Part1/Select.lean` at `t = log n`).

## Interface (parallel-wave rule)
Waves W1 (CapPosterior, DetFacts, GenericProb) and W8 (Part1/Tools: Lemmas E3, SC, PR) run in parallel. This file
therefore works with the **reduced problem at one sample size `n`** (`RedSetting`): a probability space `(Ω, μ)` of
data sets, the per-data-set quantities of §0.2 (`Q_S`, `D_S`, `s_y²`, `‖e‖²`, `ē`, `‖P_T e‖²`, lack of fit `𝖫_S`,
cross term `eᵀ(I - M_S)μ_c`, score-sum norms `‖𝖶_T‖²`, `‖𝖶_{S₀∪J ∣ S₀}‖²`, …), the size-capped posterior `Π^w`
as a measure on draws, and the posterior weight `ℓ(S) = w(|S|) D_S^{-1/2} (2b + Q_S)^{-ν}` (§0.2, defined here).
The exact statements of the inputs are collected in `P1DistInputs`:
* Lemma B(b),(c) for `ε` (`(N1′)`), Lemma E3 (probability bound and monotonicity in `δ`), Lemma SC(b),(c)
  (`SCbTail`, `SCcMom`), Lemma PR (both displays), the design-event facts (WF)+(D10), (DG), (E), (C), `p_ret = p`;
* the deterministic facts (D1) (as used: monotonicity of `Q`, `Q_S ≥ ‖e‖² - ‖P_S e‖²` for `S ⊇ S₀`, the expansion
  `Q_S = 𝖫_S + 2eᵀ(I-M_S)μ_c + eᵀ(I-M_S)e`, `0 ≤ eᵀM_Se ≤ ‖P_S e‖²`, the (N3′) projection identity, and the centre
  bound), (D2), (D3), (D4), (0.1), the closed form of `π^w` (from which (0.2) and (D11) are *proved* here), (D8) with
  the window inequality `E_2(q)`, and the conditional laws (D9) (as moment generating functions of the Gamma and
  chi-square variables).
Everything else of §§2.1–2.8 is proved here: the two identities for `λ`, the threshold `n_I` with (a)–(f)
(`exists_nI`), Lemma 2.1 (`lem2_1`), Lemma 2.2 (`lem2_2`), the fractional moment Steps 1–5 of §2.4, far models
(§2.5), the Gamma and chi-square tails and good models (§2.6), Proposition `X^w` (`propXw`), the window inequality and
the assembly (`cor2g_part1_dist_reduced`).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Filter Topology

namespace SmcBvs
namespace Cor2G

/-! ## §2.1 Parameters and constants -/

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
/-- `λ = (2A/(2A+1) + 1/ϰ)/2`. -/
def lam : ℝ := p1_lam P.A P.vk
def Gam : ℝ := p1_Gamma P.A P.vk
def Cj : ℝ := p1_Cj P.A P.vk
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
/-- `𝖻 = 4LK`. -/
def bS : ℝ := bSC P.L P.K
def CR : ℝ := p1_CR P.s P.A P.cw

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

/-- **§2.1, first identity:** `1 - λϰ = ϑ / (2A + 1)`. -/
theorem lam_id1 : 1 - P.lam * P.vk = P.th / (2 * P.A + 1) := by
  have hA := P.A_pos
  have hv := P.vk_pos
  unfold lam th p1_lam thetaKappa
  field_simp
  ring

/-- **§2.1, second identity:** `λ/2 - A(1 - λ) = ϑ / (2ϰ)`. -/
theorem lam_id2 : P.lam / 2 - P.A * (1 - P.lam) = P.th / (2 * P.vk) := by
  have hA := P.A_pos
  have hv := P.vk_pos
  unfold lam th p1_lam thetaKappa
  field_simp
  ring

lemma lam_pos : 0 < P.lam := by
  have hA := P.A_pos; have hv := P.vk_pos
  unfold lam p1_lam; positivity

lemma lam_vk_lt_one : P.lam * P.vk < 1 := by
  have h := P.lam_id1
  have : 0 < P.th / (2 * P.A + 1) := div_pos P.th_pos (by linarith [P.A_pos])
  linarith

lemma lam_le_one : P.lam ≤ 1 := by
  have h := P.lam_vk_lt_one
  have : P.lam ≤ P.lam * P.vk := le_mul_of_one_le_right P.lam_pos.le P.hvk1
  linarith

/-- `λ ∈ (2A/(2A+1), 1/ϰ)`. -/
theorem lam_mem : 2 * P.A / (2 * P.A + 1) < P.lam ∧ P.lam < 1 / P.vk := by
  have hA := P.A_pos; have hv := P.vk_pos
  have h2 := P.lam_id2
  have hth := P.th_pos
  constructor
  · -- `λ(A + 1/2) - A = ϑ/(4ϰ) > 0`
    have : 0 < P.th / (2 * P.vk) := div_pos hth (by linarith)
    rw [div_lt_iff₀ (by linarith)]
    nlinarith
  · rw [lt_div_iff₀ hv]; exact P.lam_vk_lt_one

lemma Gam_eq : P.Gam = (4 * P.A + 2) / P.th := rfl

lemma Gam_ge_one : 1 ≤ P.Gam := by
  rw [Gam_eq, le_div_iff₀ P.th_pos]
  have := P.th_le_half; linarith [P.A_pos]

lemma inv_Gam : 1 / P.Gam = P.th / (4 * P.A + 2) := by
  rw [Gam_eq]; have := P.th_pos; field_simp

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
lemma CR_pos : 0 < P.CR := by
  unfold CR p1_CR; apply Real.sqrt_pos.mpr
  have := P.hcw; have := P.A_pos; positivity
lemma CR_sq : P.CR ^ 2 = 48 * ((P.cw + P.s) * (P.A + 2) + 1) := by
  unfold CR p1_CR; rw [Real.sq_sqrt (by have := P.hcw; have := P.A_pos; positivity)]

/-- The theorem constants: `c_H = 1/(4 C_⋆²)`, `M₀ = max{1, C_⋆² M_{0⋆}}`. -/
def cH : ℝ := p1_cH P.A P.cψ P.κbar P.K P.vk
def M0 : ℝ := p1_M0 P.s P.A P.cψ P.κbar P.K P.vk

lemma cH_eq : P.cH = 1 / (4 * P.Cst ^ 2) := rfl
lemma cH_pos : 0 < P.cH := by rw [cH_eq]; have := P.Cst_pos; positivity
lemma M0_eq : P.M0 = max 1 (P.Cst ^ 2 * P.M0s) := rfl
lemma one_le_M0 : 1 ≤ P.M0 := le_max_left _ _

end P1Par

/-! ## §2.2 Level, small sequences, and the threshold `n_I` -/

namespace P1Par

variable (P : P1Par)

/-- The window `q = ⌊(c_w + s) log n⌋`. -/
def q (n : ℕ) : ℕ := p1_q P.s P.cw n
/-- The CP-A gap-fixed `δ_n`. -/
def dn (n : ℕ) : ℝ := p1_delta P.s P.A P.L P.cw n
/-- `ϰ̄_n = ϰ + 24 𝖻³ C_R log n / √n`. -/
def vkn (n : ℕ) : ℝ := p1_vkbar P.s P.A P.L P.K P.vk P.cw n
/-- `j₁ = ⌈C_j t / log n⌉`. -/
def j1 (n : ℕ) (t : ℝ) : ℕ := ⌈P.Cj * t / Real.log n⌉₊
/-- `ε₁ = 44 K² √(t/n)`. -/
def eps1 (n : ℕ) (t : ℝ) : ℝ := 44 * P.K ^ 2 * Real.sqrt (t / n)
/-- `ε₂ = ε₁ + 1.5 C_N (q log n + t)/n`. -/
def eps2 (n : ℕ) (t : ℝ) : ℝ := P.eps1 n t + 1.5 * P.CN * ((P.q n : ℝ) * Real.log n + t) / n
/-- `1 + ε₃ = (n + 0.02)/(N(1 - ε₂))`. -/
def eps3 (n : ℕ) (t : ℝ) : ℝ := ((n : ℝ) + 0.02) / (((n : ℝ) - 1) * (1 - P.eps2 n t)) - 1
/-- `Δ_n = δ_n (3 C_R + 3K) log n`. -/
def Dn (n : ℕ) : ℝ := P.dn n * (3 * P.CR + 3 * P.K) * Real.log n
/-- `ω_n = 2(2 C_R log n Δ_n + Δ_n²)`. -/
def om (n : ℕ) : ℝ := 2 * (2 * P.CR * Real.log n * P.Dn n + P.Dn n ^ 2)
/-- `λ₂ = λ(1 + ε₃)(1 + 5δ_n)`. -/
def lam2 (n : ℕ) (t : ℝ) : ℝ := P.lam * (1 + P.eps3 n t) * (1 + 5 * P.dn n)

lemma vkn_eq (n : ℕ) : P.vkn n = P.vk + 24 * P.bS ^ 3 * P.CR * Real.log n / Real.sqrt n := rfl

lemma dn_nonneg (n : ℕ) : 0 ≤ P.dn n := by
  unfold dn p1_delta; have := P.hL; positivity

/-- Conditions (a)–(c) of §2.2 (they do not refer to `t`). -/
structure CondABC (n : ℕ) : Prop where
  a_exp : Real.exp 8 ≤ n
  a_2s : 2 * P.s ≤ n
  a_cw : (P.s : ℝ) ≤ P.cw * Real.log n
  a_q1 : 1 ≤ P.q n
  a_sq : P.s ≤ P.q n
  b_d : P.dn n ≤ 1 / 8
  b_dK : P.dn n * P.K ≤ 1
  b_640 : 640 * P.K ^ 4 * Real.log n ^ 2 ≤ n
  c_R : P.CR * Real.log n ≤ Real.sqrt n / (6 * P.bS ^ 3)
  c_vk : P.vkn n ≤ 2

/-- Conditions (d)–(f) of §2.2 (for `t` in (2.1)). -/
structure CondDEF (n : ℕ) (t : ℝ) : Prop where
  d1 : P.eps1 n t + 6 * P.CN * t / ((n : ℝ) - 1) ≤ 1 / 2
  d2 : P.eps2 n t ≤ 1 / 2
  d3 : P.bbar + P.B + ((n : ℝ) - 1) * (1 + P.eps1 n t) ≤ 2 * ((n : ℝ) - 1)
  d4 : t ≤ 8 * n / P.Lam
  d5 : P.Cv * Real.sqrt (t / n) ≤ 1
  e1 : P.lam2 n t ≤ 1
  e2 : P.lam2 n t * P.vkn n ≤ 1 - P.th / (4 * P.A + 2)
  e3 : (1 + P.eps3 n t) * (P.rhow + P.om n) ≤ 2 * P.rhow
  f1 : Real.exp P.s * Real.sqrt (P.Gam / P.cD) ≤ (n : ℝ) ^ (P.th / (4 * P.vk))
  f2 : 2 ≤ (n : ℝ) ^ (P.th / (4 * P.vk))

end P1Par

/-! ### Asymptotic helpers -/

namespace P1D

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

/-- `x ≤ √y` from `x² ≤ y` (`x ≥ 0`). -/
lemma le_sqrt_of_sq_le {x y : ℝ} (hx : 0 ≤ x) (h : x ^ 2 ≤ y) : x ≤ Real.sqrt y := by
  calc x = Real.sqrt (x ^ 2) := (Real.sqrt_sq hx).symm
    _ ≤ Real.sqrt y := Real.sqrt_le_sqrt h

/-- `√x ≤ y` from `x ≤ y²` (`y ≥ 0`). -/
lemma sqrt_le_of_le_sq {x y : ℝ} (hy : 0 ≤ y) (h : x ≤ y ^ 2) : Real.sqrt x ≤ y := by
  calc Real.sqrt x ≤ Real.sqrt (y ^ 2) := Real.sqrt_le_sqrt h
    _ = y := Real.sqrt_sq hy

/-- `c · log n / √n ≤ η` eventually (`c ≥ 0`, `η > 0`). -/
lemma ev_log_div_sqrt {c η : ℝ} (hc : 0 ≤ c) (hη : 0 < η) :
    ∀ᶠ n : ℕ in atTop, c * Real.log n ≤ η * Real.sqrt n := by
  filter_upwards [ev_logpow_le 2 (c := η ^ 2 / (c ^ 2 + 1)) (by positivity), ev_log_ge 0,
    ev_nat_ge 1] with n h1 h2 h3
  have hn : (0 : ℝ) ≤ n := by linarith
  have hsq : (c * Real.log n) ^ 2 ≤ (η * Real.sqrt n) ^ 2 := by
    rw [mul_pow, mul_pow, Real.sq_sqrt hn]
    have hc2 : c ^ 2 ≤ c ^ 2 + 1 := by linarith
    have : c ^ 2 * Real.log n ^ 2 ≤ (c ^ 2 + 1) * Real.log n ^ 2 :=
      mul_le_mul_of_nonneg_right hc2 (sq_nonneg _)
    have h4 : (c ^ 2 + 1) * Real.log n ^ 2 ≤ η ^ 2 * n := by
      have := mul_le_mul_of_nonneg_left h1 (by positivity : (0 : ℝ) ≤ c ^ 2 + 1)
      calc (c ^ 2 + 1) * Real.log n ^ 2 ≤ (c ^ 2 + 1) * (η ^ 2 / (c ^ 2 + 1) * n) := this
        _ = η ^ 2 * n := by field_simp
    linarith
  have hcl : 0 ≤ c * Real.log n := mul_nonneg hc h2
  exact (pow_le_pow_iff_left₀ hcl (by positivity) two_ne_zero).mp hsq

/-- `c (log n)^k ≤ η n` eventually (`c ≥ 0`, `η > 0`). -/
lemma ev_c_logpow_le (k : ℕ) {c η : ℝ} (hc : 0 ≤ c) (hη : 0 < η) :
    ∀ᶠ n : ℕ in atTop, c * Real.log n ^ k ≤ η * n := by
  filter_upwards [ev_logpow_le k (c := η / (c + 1)) (by positivity), ev_log_ge 0] with n h1 h2
  have hl : 0 ≤ Real.log n ^ k := pow_nonneg h2 k
  calc c * Real.log n ^ k ≤ (c + 1) * Real.log n ^ k := by nlinarith
    _ ≤ (c + 1) * (η / (c + 1) * n) := mul_le_mul_of_nonneg_left h1 (by linarith)
    _ = η * n := by field_simp

/-- `n^a ≥ c` eventually (`a > 0`). -/
lemma ev_rpow_ge {a : ℝ} (ha : 0 < a) (c : ℝ) : ∀ᶠ n : ℕ in atTop, c ≤ (n : ℝ) ^ a :=
  ((tendsto_rpow_atTop ha).comp tendsto_natCast_atTop_atTop).eventually_ge_atTop c

end P1D

namespace P1Par

variable (P : P1Par)

open P1D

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

/-- `√(t/n) ≤ log n / √n` for `t ≤ (log n)²`. -/
lemma sqrt_t_le (n : ℕ) (hn : 1 ≤ n) {t : ℝ} (ht : t ≤ Real.log n ^ 2) (hl : 0 ≤ Real.log n) :
    Real.sqrt (t / n) ≤ Real.log n / Real.sqrt n := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
  rw [Real.sqrt_div' _ hn0.le]
  apply div_le_div_of_nonneg_right _ (Real.sqrt_nonneg _)
  exact sqrt_le_of_le_sq hl ht

set_option maxHeartbeats 3200000 in
/-- **Existence of the threshold `n_I`** (§2.2): there is `n_I` such that (a)–(c) hold for every `n ≥ n_I`, and
(d)–(f) hold for every `n ≥ n_I` and every `t` in (2.1), `M_{0⋆} log n ≤ t ≤ (log n)²`. -/
theorem exists_nI : ∃ nI : ℕ, ∀ n : ℕ, nI ≤ n → P.CondABC n ∧
    ∀ t : ℝ, P.M0s * Real.log n ≤ t → t ≤ Real.log n ^ 2 → P.CondDEF n t := by
  have hA := P.A_pos; have hK := P.K_pos; have hcw := P.hcw; have hCN := P.CN_pos
  have hth := P.th_pos; have hvk := P.vk_pos; have hrw := P.rhow_pos; have hlam := P.lam_pos
  have hbS := P.bS_pos; have hCR := P.CR_pos; have hcδ := P.cdel_pos
  have hbb := P.bbar_pos; have hB := P.B_pos; have hLam := P.Lam_pos
  have hCv : 0 < P.Cv := by linarith [P.Cv_ge]
  -- the small number `η` of condition (e)
  obtain ⟨η, hη0, hη1, hη2⟩ : ∃ η : ℝ, 0 < η ∧ η ≤ 1 / 2 ∧
      η ≤ P.th / ((4 * P.A + 2) * P.lam * (3 * P.vk + 4)) :=
    ⟨min (1 / 2) (P.th / ((4 * P.A + 2) * P.lam * (3 * P.vk + 4))),
      lt_min (by norm_num) (by positivity), min_le_left _ _, min_le_right _ _⟩
  -- `ζ` bounds `δ_n (log n)²` so that `ω_n ≤ ρ_w / 3`
  obtain ⟨c2, hc2⟩ : ∃ c2 : ℝ, c2 = 3 * P.CR + 3 * P.K := ⟨_, rfl⟩
  have hc2p : 0 < c2 := by rw [hc2]; positivity
  obtain ⟨ζ, hζ⟩ : ∃ ζ : ℝ, ζ = P.rhow / (6 * (2 * P.CR * c2 + c2 ^ 2) + 1) := ⟨_, rfl⟩
  have hζ0 : 0 < ζ := by rw [hζ]; positivity
  have hs0 : (0 : ℝ) ≤ P.s := Nat.cast_nonneg _
  have hev := (ev_nat_ge (Real.exp 8)).and <| (ev_nat_ge (2 * (P.s : ℝ) + 3)).and <|
    (ev_log_ge (((P.s : ℝ) + 1) / P.cw)).and <| (ev_log_ge 3).and <|
    (ev_c_logpow_le 2 (c := P.cdel) (η := 1 / 64) hcδ.le (by norm_num)).and <|
    (ev_c_logpow_le 2 (c := P.cdel * P.K ^ 2) (η := 1) (by positivity) one_pos).and <|
    (ev_c_logpow_le 2 (c := 640 * P.K ^ 4) (η := 1) (by positivity) one_pos).and <|
    (ev_log_div_sqrt (c := P.CR * (6 * P.bS ^ 3)) (η := 1) (by positivity) one_pos).and <|
    (ev_log_div_sqrt (c := 24 * P.bS ^ 3 * P.CR) (η := min (1 / 2) η) (by positivity)
      (lt_min (by norm_num) hη0)).and <|
    (ev_log_div_sqrt (c := 44 * P.K ^ 2) (η := η / 8) (by positivity) (by positivity)).and <|
    (ev_c_logpow_le 2 (c := 1.5 * P.CN * (P.cw + P.s + 1)) (η := η / 8) (by positivity)
      (by positivity)).and <|
    (ev_c_logpow_le 2 (c := 48 * P.CN) (η := 1) (by positivity) one_pos).and <|
    (ev_nat_ge (2 * (P.bbar + P.B) + 2 + 5 / η)).and <|
    (ev_c_logpow_le 2 (c := P.Lam) (η := 8) hLam.le (by norm_num)).and <|
    (ev_log_div_sqrt (c := P.Cv) (η := 1) hCv.le one_pos).and <|
    (ev_c_logpow_le 2 (c := 25 * P.cdel) (η := η ^ 2) (by positivity) (by positivity)).and <|
    (ev_c_logpow_le 6 (c := P.cdel) (η := ζ ^ 2) hcδ.le (by positivity)).and <|
    (ev_rpow_ge (a := P.th / (4 * P.vk)) (by positivity)
      (max 2 (Real.exp P.s * Real.sqrt (P.Gam / P.cD))))
  obtain ⟨nI, hnI⟩ := eventually_atTop.mp hev
  refine ⟨nI, fun n hn => ?_⟩
  obtain ⟨h8, h2s, hlcw, hl3, hδ8, hδK, h640, hcR, hvkn, he1, he2, h48, hnb, hΛ, hCvn, h5δ, hζn,
    hf⟩ := hnI n hn
  have hn1 : (1 : ℝ) ≤ n := by linarith
  have hn1' : 1 ≤ n := by exact_mod_cast hn1
  have hn0 : (0 : ℝ) < n := by linarith
  have hlp : 0 ≤ Real.log n := by linarith
  have hsqn : 0 < Real.sqrt n := Real.sqrt_pos.mpr hn0
  -- `δ_n` bounds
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
  have hd5 : 5 * P.dn n ≤ η := by
    have := P.dn_logpow_le n 0 (η := η / 5) (by positivity) hn1' hl3 (by
      rw [show 2 + 2 * 0 = 2 from rfl, div_pow]
      have e : (5 : ℝ) ^ 2 = 25 := by norm_num
      rw [e, div_mul_eq_mul_div, le_div_iff₀ (by norm_num)]
      linarith)
    rw [pow_zero, mul_one] at this; linarith
  have hdζ : P.dn n * Real.log n ^ 2 ≤ ζ := P.dn_logpow_le n 2 hζ0.le hn1' hl3 (by
    rw [show 2 + 2 * 2 = 6 from rfl]; exact hζn)
  -- the window
  have hq := P.q_le n hn1'
  have hscw : (P.s : ℝ) + 1 ≤ P.cw * Real.log n := by
    rw [div_le_iff₀ hcw] at hlcw; linarith
  have hsl : 0 ≤ (P.s : ℝ) * Real.log n := mul_nonneg hs0 hlp
  have hsq : P.s ≤ P.q n := by
    unfold q p1_q; apply Nat.le_floor
    rw [add_mul]; linarith
  have hq1 : 1 ≤ P.q n := by
    unfold q p1_q; apply Nat.le_floor
    push_cast; rw [add_mul]; linarith
  have hvkn2 : P.vkn n - P.vk ≤ min (1 / 2) η := by
    rw [vkn_eq]
    have : 24 * P.bS ^ 3 * P.CR * Real.log n / Real.sqrt n ≤ min (1 / 2) η := by
      rw [div_le_iff₀ hsqn]; linarith
    linarith
  have hvkn_ge : P.vk ≤ P.vkn n := by
    rw [vkn_eq]; have : 0 ≤ 24 * P.bS ^ 3 * P.CR * Real.log n / Real.sqrt n := by positivity
    linarith
  refine ⟨⟨h8, by exact_mod_cast (show (2 * (P.s : ℝ)) ≤ n by linarith), by linarith, hq1, hsq,
    hd8, hdK, by linarith, ?_, ?_⟩, ?_⟩
  · rw [le_div_iff₀ (by positivity)]; linarith
  · have := min_le_left (1 / 2 : ℝ) η; linarith [P.vk_lt]
  intro t ht0 ht1
  have hM0s := P.M0s_ge
  have ht0' : 0 ≤ t := le_trans (mul_nonneg (by linarith [hM0s.1]) hlp) ht0
  have hst := sqrt_t_le n hn1' ht1 hlp
  have he1' : P.eps1 n t ≤ η / 8 := by
    unfold eps1
    calc 44 * P.K ^ 2 * Real.sqrt (t / n) ≤ 44 * P.K ^ 2 * (Real.log n / Real.sqrt n) :=
          mul_le_mul_of_nonneg_left hst (by positivity)
      _ ≤ η / 8 := by rw [mul_div_assoc', div_le_iff₀ hsqn]; linarith
  have hε1nn : 0 ≤ P.eps1 n t := by unfold eps1; positivity
  have hqlt : (P.q n : ℝ) * Real.log n + t ≤ (P.cw + P.s + 1) * Real.log n ^ 2 := by
    have hqL := mul_le_mul_of_nonneg_right hq hlp; linarith only [hqL, ht1]
  have hqt : 0 ≤ (P.q n : ℝ) * Real.log n + t := add_nonneg (mul_nonneg (Nat.cast_nonneg _) hlp) ht0'
  have he2' : P.eps2 n t ≤ η / 4 := by
    unfold eps2
    have : 1.5 * P.CN * ((P.q n : ℝ) * Real.log n + t) / n ≤ η / 8 := by
      rw [div_le_iff₀ hn0]
      calc 1.5 * P.CN * ((P.q n : ℝ) * Real.log n + t) ≤
            1.5 * P.CN * ((P.cw + P.s + 1) * Real.log n ^ 2) :=
            mul_le_mul_of_nonneg_left hqlt (by positivity)
        _ ≤ η / 8 * n := by linarith
    linarith
  have hε2nn : 0 ≤ P.eps2 n t := by
    unfold eps2
    exact add_nonneg hε1nn (div_nonneg (mul_nonneg (by positivity) hqt) hn0.le)
  have hNpos : 0 < (n : ℝ) - 1 := by linarith
  -- `ε₃ ≤ η`
  have he3 : P.eps3 n t ≤ η := by
    unfold eps3
    have h1e : 0 < 1 - P.eps2 n t := by linarith
    rw [sub_le_iff_le_add, div_le_iff₀ (mul_pos hNpos h1e)]
    have hnb' : 5 / η ≤ (n : ℝ) - 2 := by linarith
    rw [div_le_iff₀ hη0] at hnb'
    have k1 := mul_le_mul_of_nonneg_left he2' (by positivity : (0 : ℝ) ≤ (1 + η) * ((n : ℝ) - 1))
    have k2 : η * η * ((n : ℝ) - 1) ≤ η * ((n : ℝ) - 1) / 2 := by
      have hk := mul_le_mul_of_nonneg_right hη1 (by positivity : (0 : ℝ) ≤ η * ((n : ℝ) - 1))
      linarith only [hk]
    linarith only [k1, k2, hnb', hη0]
  have he3nn : -1 < P.eps3 n t := by
    unfold eps3
    have : 0 < ((n : ℝ) + 0.02) / (((n : ℝ) - 1) * (1 - P.eps2 n t)) :=
      div_pos (by linarith) (mul_pos hNpos (by linarith))
    linarith
  have hdn0 := P.dn_nonneg n
  -- `λ₂ ϰ̄_n ≤ 1 - ϑ/(4A+2)`
  have hlam2 : P.lam2 n t * P.vkn n ≤ 1 - P.th / (4 * P.A + 2) := by
    unfold lam2
    have hvk' : P.vkn n ≤ P.vk + η := by have := min_le_right (1 / 2 : ℝ) η; linarith
    have hb1 : (1 + P.eps3 n t) ≤ 1 + η := by linarith
    have hb2 : (1 + 5 * P.dn n) ≤ 1 + η := by linarith
    have hprod : (1 + P.eps3 n t) * (1 + 5 * P.dn n) * P.vkn n ≤ (1 + η) * (1 + η) * (P.vk + η) :=
      mul_le_mul (mul_le_mul hb1 hb2 (by linarith) (by linarith)) hvk' (by linarith)
        (by positivity)
    have hpoly : (1 + η) * (1 + η) * (P.vk + η) ≤ P.vk + η * (3 * P.vk + 4) := by
      have q1 : η * η ≤ η := by
        have hq := mul_le_mul_of_nonneg_left hη1 hη0.le
        linarith only [hq, hη0]
      have q2 : η * η * η ≤ η := by
        have hq := mul_le_mul_of_nonneg_right q1 hη0.le
        linarith only [hq, q1]
      have q3 : η * η * P.vk ≤ η * P.vk := mul_le_mul_of_nonneg_right q1 hvk.le
      linarith only [q1, q2, q3]
    have hlid := P.lam_id1
    have hl0 : P.lam ≠ 0 := hlam.ne'
    have hv0 : (3 * P.vk + 4) ≠ 0 := by positivity
    have ha0 : (4 * P.A + 2) ≠ 0 := by positivity
    have ha1 : (2 * P.A + 1) ≠ 0 := by positivity
    have hηl : P.lam * (η * (3 * P.vk + 4)) ≤ P.th / (4 * P.A + 2) := by
      have := mul_le_mul_of_nonneg_left hη2 (by positivity : (0 : ℝ) ≤ P.lam * (3 * P.vk + 4))
      calc P.lam * (η * (3 * P.vk + 4)) = P.lam * (3 * P.vk + 4) * η := by ring
        _ ≤ P.lam * (3 * P.vk + 4) * (P.th / ((4 * P.A + 2) * P.lam * (3 * P.vk + 4))) := this
        _ = P.th / (4 * P.A + 2) := by
          rw [mul_div_assoc', div_eq_div_iff (by positivity) ha0]; ring
    have h2A : P.th / (2 * P.A + 1) = 2 * (P.th / (4 * P.A + 2)) := by
      rw [eq_comm, mul_div_assoc', div_eq_div_iff ha0 ha1]; ring
    calc P.lam * (1 + P.eps3 n t) * (1 + 5 * P.dn n) * P.vkn n
        = P.lam * ((1 + P.eps3 n t) * (1 + 5 * P.dn n) * P.vkn n) := by ring
      _ ≤ P.lam * (P.vk + η * (3 * P.vk + 4)) :=
          mul_le_mul_of_nonneg_left (hprod.trans hpoly) hlam.le
      _ = P.lam * P.vk + P.lam * (η * (3 * P.vk + 4)) := by ring
      _ ≤ 1 - P.th / (4 * P.A + 2) := by linarith
  have hlam2nn : 0 ≤ P.lam2 n t := by
    unfold lam2; have : 0 ≤ 1 + P.eps3 n t := by linarith
    positivity
  refine ⟨?_, by linarith, ?_, ?_, ?_, ?_, hlam2, ?_, ?_, ?_⟩
  · -- (d1)
    have : 6 * P.CN * t / ((n : ℝ) - 1) ≤ 1 / 4 := by
      rw [div_le_iff₀ hNpos]
      have h6 := mul_le_mul_of_nonneg_left ht1 (by positivity : (0 : ℝ) ≤ 6 * P.CN)
      linarith only [h6, h48, h2s, hs0]
    linarith
  · -- (d3)
    have hbB : P.bbar + P.B ≤ ((n : ℝ) - 1) / 2 := by
      have h5 : 0 < 5 / η := by positivity
      linarith only [hnb, h5]
    have hε := mul_le_mul_of_nonneg_left he1' hNpos.le
    have hηn := mul_le_mul_of_nonneg_left hη1 hNpos.le
    linarith only [hbB, hε, hηn, hNpos]
  · -- (d4)
    rw [le_div_iff₀ hLam]
    have := mul_le_mul_of_nonneg_left ht1 hLam.le
    linarith
  · -- (d5)
    calc P.Cv * Real.sqrt (t / n) ≤ P.Cv * (Real.log n / Real.sqrt n) :=
          mul_le_mul_of_nonneg_left hst hCv.le
      _ ≤ 1 := by rw [mul_div_assoc', div_le_iff₀ hsqn]; linarith
  · -- (e1)
    have : P.lam2 n t ≤ P.lam2 n t * P.vkn n :=
      le_mul_of_one_le_right hlam2nn (le_trans P.hvk1 hvkn_ge)
    have : 0 < P.th / (4 * P.A + 2) := by positivity
    linarith
  · -- (e3)
    have hdd : P.dn n ^ 2 * Real.log n ^ 2 ≤ ζ := by
      have : P.dn n ^ 2 ≤ P.dn n := by
        have hq := mul_le_mul_of_nonneg_left hd8 hdn0
        linarith only [hq, hdn0]
      calc P.dn n ^ 2 * Real.log n ^ 2 ≤ P.dn n * Real.log n ^ 2 :=
            mul_le_mul_of_nonneg_right this (sq_nonneg _)
        _ ≤ ζ := hdζ
    have hX : P.om n = 2 * (2 * P.CR * c2 * (P.dn n * Real.log n ^ 2) +
        c2 ^ 2 * (P.dn n ^ 2 * Real.log n ^ 2)) := by
      unfold om Dn; rw [hc2]; ring
    have hom0 : 0 ≤ P.om n := by
      rw [hX]
      have : 0 ≤ P.dn n * Real.log n ^ 2 := mul_nonneg hdn0 (sq_nonneg _)
      positivity
    have hom : P.om n ≤ P.rhow / 3 := by
      rw [hX]
      have h1 := mul_le_mul_of_nonneg_left hdζ (by positivity : (0 : ℝ) ≤ 2 * P.CR * c2)
      have h2 := mul_le_mul_of_nonneg_left hdd (by positivity : (0 : ℝ) ≤ c2 ^ 2)
      have hz : 2 * (2 * P.CR * c2 + c2 ^ 2) * ζ ≤ P.rhow / 3 := by
        rw [hζ, mul_div_assoc', div_le_div_iff₀ (by positivity) (by norm_num)]
        linarith only [hrw]
      linarith only [h1, h2, hz]
    have h32 : (1 + P.eps3 n t) ≤ 3 / 2 := by linarith
    calc (1 + P.eps3 n t) * (P.rhow + P.om n) ≤ 3 / 2 * (P.rhow + P.om n) :=
          mul_le_mul_of_nonneg_right h32 (by linarith)
      _ ≤ 2 * P.rhow := by linarith
  · exact le_trans (le_max_right _ _) hf
  · exact le_trans (le_max_left _ _) hf

end P1Par

namespace P1Par

variable (P : P1Par)

lemma om_nonneg {n : ℕ} (hl : 0 ≤ Real.log n) : 0 ≤ P.om n := by
  unfold om Dn
  have := P.dn_nonneg n; have := P.CR_pos; have := P.K_pos
  have : 0 ≤ P.dn n * (3 * P.CR + 3 * P.K) * Real.log n := by positivity
  positivity

lemma one_add_eps3_pos {n : ℕ} {t : ℝ} (hn : (2 : ℝ) ≤ n) (h2 : P.eps2 n t ≤ 1 / 2) :
    0 < 1 + P.eps3 n t := by
  unfold eps3
  have : 0 < ((n : ℝ) + 0.02) / (((n : ℝ) - 1) * (1 - P.eps2 n t)) :=
    div_pos (by linarith) (mul_pos (by linarith) (by linarith))
  linarith

end P1Par

/-! ## Elementary tools: Chernoff bounds on a slice, two logarithm inequalities, Gamma and chi-square tails -/

namespace P1D

/-- Chernoff's bound on a measurable slice `s`: `ν(s ∩ {c ≤ f}) ≤ e^{-lc} ∫_s e^{lf}`. -/
lemma chernoff_on {α : Type*} [MeasurableSpace α] (ν : Measure α) {s : Set α} (hs : MeasurableSet s)
    {f : α → ℝ} (hf : Measurable f) {l c B : ℝ} (hl : 0 ≤ l)
    (hI : ∫⁻ a in s, ENNReal.ofReal (Real.exp (l * f a)) ∂ν ≤ ENNReal.ofReal B) :
    ν (s ∩ {a | c ≤ f a}) ≤ ENNReal.ofReal (Real.exp (-(l * c)) * B) := by
  have hg : AEMeasurable (fun a => ENNReal.ofReal (Real.exp (l * f a))) (ν.restrict s) :=
    (ENNReal.measurable_ofReal.comp (Real.measurable_exp.comp (hf.const_mul l))).aemeasurable
  have h1 := mul_meas_ge_le_lintegral₀ hg (ENNReal.ofReal (Real.exp (l * c)))
  have hsub : {a | c ≤ f a} ⊆
      {a | ENNReal.ofReal (Real.exp (l * c)) ≤ ENNReal.ofReal (Real.exp (l * f a))} := by
    intro a ha
    exact ENNReal.ofReal_le_ofReal (Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_left ha hl))
  have h2 : ν (s ∩ {a | c ≤ f a}) ≤ (ν.restrict s)
      {a | ENNReal.ofReal (Real.exp (l * c)) ≤ ENNReal.ofReal (Real.exp (l * f a))} := by
    rw [Measure.restrict_apply' hs, Set.inter_comm]
    exact measure_mono (Set.inter_subset_inter_left _ hsub)
  have h3 : ENNReal.ofReal (Real.exp (l * c)) * ν (s ∩ {a | c ≤ f a}) ≤ ENNReal.ofReal B :=
    le_trans (mul_le_mul' le_rfl h2) (h1.trans hI)
  rw [ENNReal.ofReal_mul (Real.exp_pos _).le]
  calc ν (s ∩ {a | c ≤ f a})
      = ENNReal.ofReal (Real.exp (-(l * c))) *
          (ENNReal.ofReal (Real.exp (l * c)) * ν (s ∩ {a | c ≤ f a})) := by
        rw [← mul_assoc, ← ENNReal.ofReal_mul (Real.exp_pos _).le, ← Real.exp_add]
        simp
    _ ≤ ENNReal.ofReal (Real.exp (-(l * c))) * ENNReal.ofReal B := mul_le_mul' le_rfl h3

/-- Nonnegativity from a nonnegative derivative on `[a, ∞)` and `f a = 0`. -/
lemma nonneg_of_deriv {f f' : ℝ → ℝ} {a : ℝ} (hd : ∀ x, a ≤ x → HasDerivAt f (f' x) x)
    (h0 : ∀ x, a < x → 0 ≤ f' x) (ha : f a = 0) {x : ℝ} (hx : a ≤ x) : 0 ≤ f x := by
  have hmono : MonotoneOn f (Set.Ici a) := by
    refine monotoneOn_of_deriv_nonneg (convex_Ici a) ?_ ?_ ?_
    · intro y hy; exact (hd y hy).continuousAt.continuousWithinAt
    · intro y hy
      rw [interior_Ici] at hy
      exact (hd y (Set.mem_Ioi.mp hy).le).differentiableAt.differentiableWithinAt
    · intro y hy
      rw [interior_Ici] at hy
      rw [(hd y (Set.mem_Ioi.mp hy).le).deriv]; exact h0 y (Set.mem_Ioi.mp hy)
  have := hmono (Set.mem_Ici.mpr le_rfl) hx hx
  rwa [ha] at this

/-- `log x ≤ (x - 1/x)/2` for `x ≥ 1`. -/
lemma log_le_half_sub_inv {x : ℝ} (hx : 1 ≤ x) : Real.log x ≤ (x - x⁻¹) / 2 := by
  have key := nonneg_of_deriv (f := fun y => (y - y⁻¹) / 2 - Real.log y)
    (f' := fun y => (1 - -(y ^ 2)⁻¹) / 2 - y⁻¹) (a := 1) (fun y hy => by
      have hy0 : y ≠ 0 := (lt_of_lt_of_le one_pos hy).ne'
      exact (((hasDerivAt_id' y).sub (hasDerivAt_inv hy0)).div_const 2).sub (Real.hasDerivAt_log hy0))
    (fun y hy => by
      show 0 ≤ (1 - -(y ^ 2)⁻¹) / 2 - y⁻¹
      rw [← inv_pow]
      nlinarith [sq_nonneg (1 - y⁻¹)]) (by simp) hx
  have key' : 0 ≤ (x - x⁻¹) / 2 - Real.log x := key
  linarith

/-- `(y - 1/y)/2 ≤ log y` for `0 < y ≤ 1`. -/
lemma log_ge_half_sub_inv {y : ℝ} (h0 : 0 < y) (h1 : y ≤ 1) : (y - y⁻¹) / 2 ≤ Real.log y := by
  have h := log_le_half_sub_inv (x := y⁻¹) (one_le_inv₀ h0 |>.mpr h1)
  rw [Real.log_inv, inv_inv] at h
  linarith

/-- `l - l²/2 ≤ log(1 + l)` for `l ≥ 0`. -/
lemma log_one_add_ge {l : ℝ} (hl : 0 ≤ l) : l - l ^ 2 / 2 ≤ Real.log (1 + l) := by
  have key := nonneg_of_deriv (f := fun y => Real.log (1 + y) - y + y ^ 2 / 2)
    (f' := fun y => 1 / (1 + y) - 1 + (((2 : ℕ) : ℝ) * y ^ (2 - 1)) / 2) (a := 0) (fun y hy => by
      have hy0 : (1 + y) ≠ 0 := by linarith
      exact ((((hasDerivAt_id' y).const_add 1).log hy0).sub (hasDerivAt_id' y)).add
        ((hasDerivAt_pow 2 y).div_const 2))
    (fun y hy => by
      show 0 ≤ 1 / (1 + y) - 1 + (((2 : ℕ) : ℝ) * y ^ (2 - 1)) / 2
      have e : (((2 : ℕ) : ℝ) * y ^ (2 - 1)) / 2 = y := by norm_num
      rw [e, one_div]
      have hu : (1 + y)⁻¹ * (1 + y) = 1 := inv_mul_cancel₀ (by linarith)
      have hu0 : 0 ≤ (1 + y)⁻¹ := inv_nonneg.mpr (by linarith)
      nlinarith [mul_nonneg hu0 (sq_nonneg y)]) (by simp) hl
  have key' : 0 ≤ Real.log (1 + l) - l + l ^ 2 / 2 := key
  linarith

/-- Arithmetic of the upper Gamma tail (the chi-square arithmetic of Lemma SC(b) at `d = 2ν`). -/
lemma gamma_upper_arith {a σ : ℝ} (ha : 0 < a) (hσ : 0 ≤ σ) :
    -((2 * σ / (a + 2 * σ)) * (a ^ 2 / 2 + a * σ + σ ^ 2)) -
      a ^ 2 / 2 * ((1 - 2 * σ / (a + 2 * σ)) - (1 - 2 * σ / (a + 2 * σ))⁻¹) / 2 = -σ ^ 2 := by
  have h : a + 2 * σ ≠ 0 := by positivity
  have h1 : 1 - 2 * σ / (a + 2 * σ) = a / (a + 2 * σ) := by field_simp; ring
  rw [h1]
  field_simp
  ring

/-- **Upper Gamma tail** (D9): if `∫_s e^{l𝖦} ≤ π(1-l)^{-ν}` for `0 ≤ l < 1`, then
`ν(s ∩ {𝖦 ≥ ν + √(2νx) + x}) ≤ e^{-x} π`. -/
lemma gamma_upper {α : Type*} [MeasurableSpace α] (ν : Measure α) {s : Set α} (hs : MeasurableSet s)
    {G : α → ℝ} (hG : Measurable G) {nu π x : ℝ} (hnu : 0 < nu) (hx : 0 ≤ x) (hπ : 0 ≤ π)
    (hmgf : ∀ l : ℝ, 0 ≤ l → l < 1 →
      ∫⁻ a in s, ENNReal.ofReal (Real.exp (l * G a)) ∂ν ≤ ENNReal.ofReal (π * (1 - l) ^ (-nu))) :
    ν (s ∩ {a | nu + Real.sqrt (2 * nu * x) + x ≤ G a}) ≤ ENNReal.ofReal (Real.exp (-x) * π) := by
  set a := Real.sqrt (2 * nu) with ha_def
  set σ := Real.sqrt x with hσ_def
  have ha : 0 < a := Real.sqrt_pos.mpr (by linarith)
  have hσ : 0 ≤ σ := Real.sqrt_nonneg _
  have ha2 : a ^ 2 = 2 * nu := Real.sq_sqrt (by linarith)
  have hσ2 : σ ^ 2 = x := Real.sq_sqrt hx
  have hax : Real.sqrt (2 * nu * x) = a * σ := Real.sqrt_mul (by linarith) x
  set l := 2 * σ / (a + 2 * σ) with hl_def
  have hl0 : 0 ≤ l := by positivity
  have hl1 : l < 1 := by rw [hl_def, div_lt_one (by positivity)]; linarith
  have h1l : 0 < 1 - l := by linarith
  have hb := chernoff_on ν hs hG (c := nu + Real.sqrt (2 * nu * x) + x) hl0 (hmgf l hl0 hl1)
  refine hb.trans (ENNReal.ofReal_le_ofReal ?_)
  have hlog := log_ge_half_sub_inv h1l (by linarith)
  have hnu' : nu = a ^ 2 / 2 := by linarith
  have hc : nu + Real.sqrt (2 * nu * x) + x = a ^ 2 / 2 + a * σ + σ ^ 2 := by
    rw [hax, hσ2, hnu']
  have hid := gamma_upper_arith ha hσ
  rw [← hl_def] at hid
  have h3 : Real.log (1 - l) * -nu ≤ -(nu * ((1 - l) - (1 - l)⁻¹) / 2) := by
    have := mul_le_mul_of_nonneg_left hlog hnu.le
    linarith
  have key : -(l * (nu + Real.sqrt (2 * nu * x) + x)) + Real.log (1 - l) * -nu ≤ -x := by
    rw [hc]
    rw [hnu'] at h3
    have hx' : x = σ ^ 2 := hσ2.symm
    rw [hnu']
    linarith
  calc Real.exp (-(l * (nu + Real.sqrt (2 * nu * x) + x))) * (π * (1 - l) ^ (-nu))
      = π * Real.exp (-(l * (nu + Real.sqrt (2 * nu * x) + x)) + Real.log (1 - l) * -nu) := by
        rw [Real.rpow_def_of_pos h1l, Real.exp_add]; ring
    _ ≤ π * Real.exp (-x) := mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr key) hπ
    _ = Real.exp (-x) * π := mul_comm _ _

/-- **Lower Gamma tail** (D9): if `∫_s e^{-l𝖦} ≤ π(1+l)^{-ν}` for `l ≥ 0`, then
`ν(s ∩ {𝖦 ≤ ν - √(2νx)}) ≤ e^{-x} π`. -/
lemma gamma_lower {α : Type*} [MeasurableSpace α] (ν : Measure α) {s : Set α} (hs : MeasurableSet s)
    {G : α → ℝ} (hG : Measurable G) {nu π x : ℝ} (hnu : 0 < nu) (hx : 0 ≤ x) (hπ : 0 ≤ π)
    (hmgf : ∀ l : ℝ, 0 ≤ l →
      ∫⁻ a in s, ENNReal.ofReal (Real.exp (l * -G a)) ∂ν ≤ ENNReal.ofReal (π * (1 + l) ^ (-nu))) :
    ν (s ∩ {a | G a ≤ nu - Real.sqrt (2 * nu * x)}) ≤ ENNReal.ofReal (Real.exp (-x) * π) := by
  set r := Real.sqrt (2 * nu * x) with hr_def
  have hr : 0 ≤ r := Real.sqrt_nonneg _
  have hr2 : r ^ 2 = 2 * nu * x := Real.sq_sqrt (by positivity)
  set l := r / nu with hl_def
  have hl0 : 0 ≤ l := by positivity
  have hset : s ∩ {a | G a ≤ nu - r} = s ∩ {a | -(nu - r) ≤ -G a} := by
    ext a; simp only [Set.mem_inter_iff, Set.mem_setOf_eq]; constructor <;>
      rintro ⟨h1, h2⟩ <;> exact ⟨h1, by linarith⟩
  rw [hset]
  have hb := chernoff_on ν hs hG.neg (c := -(nu - r)) hl0 (hmgf l hl0)
  refine hb.trans (ENNReal.ofReal_le_ofReal ?_)
  have hlog := log_one_add_ge hl0
  have hnu0 : nu ≠ 0 := hnu.ne'
  have h3 : Real.log (1 + l) * -nu ≤ -(nu * (l - l ^ 2 / 2)) := by
    have := mul_le_mul_of_nonneg_left hlog hnu.le
    linarith
  -- `l(ν - r) - ν(l - l²/2) = -lr + νl²/2 = -r²/(2ν) = -x`
  have e1 : l * r = r ^ 2 / nu := by rw [hl_def]; ring
  have e2 : nu * l ^ 2 = r ^ 2 / nu := by rw [hl_def]; field_simp
  have e3 : r ^ 2 / nu = 2 * x := by rw [hr2]; field_simp
  have hfin : -(l * -(nu - r)) + -(nu * (l - l ^ 2 / 2)) = -x := by
    have : -(l * -(nu - r)) + -(nu * (l - l ^ 2 / 2)) = -(l * r) + (nu * l ^ 2) / 2 := by ring
    rw [this, e1, e2, e3]; ring
  have key : -(l * -(nu - r)) + Real.log (1 + l) * -nu ≤ -x := by linarith
  calc Real.exp (-(l * -(nu - r))) * (π * (1 + l) ^ (-nu))
      = π * Real.exp (-(l * -(nu - r)) + Real.log (1 + l) * -nu) := by
        rw [Real.rpow_def_of_pos (by linarith), Real.exp_add]; ring
    _ ≤ π * Real.exp (-x) := mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr key) hπ
    _ = Real.exp (-x) * π := mul_comm _ _

/-- **Chi-square tail** (D9): if `∫_s e^{χ/4} ≤ π 2^{r/2}` and `r ≤ d`, then
`ν(s ∩ {χ ≥ 2d log 2 + 4x}) ≤ e^{-x} π`. -/
lemma chi_tail {α : Type*} [MeasurableSpace α] (ν : Measure α) {s : Set α} (hs : MeasurableSet s)
    {χ : α → ℝ} (hχ : Measurable χ) {r d π x : ℝ} (hrd : r ≤ d) (hπ : 0 ≤ π)
    (hmgf : ∫⁻ a in s, ENNReal.ofReal (Real.exp (1 / 4 * χ a)) ∂ν ≤ ENNReal.ofReal (π * 2 ^ (r / 2))) :
    ν (s ∩ {a | 2 * d * Real.log 2 + 4 * x ≤ χ a}) ≤ ENNReal.ofReal (Real.exp (-x) * π) := by
  have hb := chernoff_on ν hs hχ (c := 2 * d * Real.log 2 + 4 * x) (by norm_num) hmgf
  refine hb.trans (ENNReal.ofReal_le_ofReal ?_)
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have key : -(1 / 4 * (2 * d * Real.log 2 + 4 * x)) + Real.log 2 * (r / 2) ≤ -x := by
    nlinarith [mul_le_mul_of_nonneg_right hrd hl2.le]
  calc Real.exp (-(1 / 4 * (2 * d * Real.log 2 + 4 * x))) * (π * 2 ^ (r / 2))
      = π * Real.exp (-(1 / 4 * (2 * d * Real.log 2 + 4 * x)) + Real.log 2 * (r / 2)) := by
        rw [Real.rpow_def_of_pos (by norm_num), Real.exp_add]; ring
    _ ≤ π * Real.exp (-x) := mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr key) hπ
    _ = Real.exp (-x) * π := mul_comm _ _

/-- `x^λ ≤ max(1, x)` for `x ≥ 0`, `0 ≤ λ ≤ 1`. -/
lemma rpow_le_max_one {x l : ℝ} (hx : 0 ≤ x) (hl0 : 0 ≤ l) (hl1 : l ≤ 1) : x ^ l ≤ max 1 x := by
  rcases le_or_gt x 1 with h | h
  · exact (Real.rpow_le_one hx h hl0).trans (le_max_left _ _)
  · calc x ^ l ≤ x ^ (1 : ℝ) := Real.rpow_le_rpow_of_exponent_le h.le hl1
      _ = x := Real.rpow_one x
      _ ≤ max 1 x := le_max_right _ _

/-- Subadditivity of `x ↦ x^λ` over a finite sum (`0 < λ ≤ 1`). -/
lemma rpow_sum_le {ι : Type*} (S : Finset ι) (f : ι → ℝ) (hf : ∀ i ∈ S, 0 ≤ f i) {l : ℝ}
    (hl0 : 0 ≤ l) (hl1 : l ≤ 1) (hl : l ≠ 0) :
    (∑ i ∈ S, f i) ^ l ≤ ∑ i ∈ S, f i ^ l := by
  classical
  revert hf
  refine Finset.induction_on S ?_ ?_
  · intro _; simp [Real.zero_rpow hl]
  · intro i S hi ih hf
    rw [Finset.sum_insert hi, Finset.sum_insert hi]
    have hfi : 0 ≤ f i := hf i (Finset.mem_insert_self _ _)
    have hS : 0 ≤ ∑ j ∈ S, f j := Finset.sum_nonneg fun j hj => hf j (Finset.mem_insert_of_mem hj)
    have h1' : (f i + ∑ j ∈ S, f j) ^ l ≤ f i ^ l + (∑ j ∈ S, f j) ^ l :=
      Real.rpow_add_le_add_rpow hfi hS hl0 hl1
    exact h1'.trans (add_le_add le_rfl (ih fun j hj => hf j (Finset.mem_insert_of_mem hj)))

end P1D

/-! ## §0.2 The reduced problem at one sample size and the inputs -/

/-- **Lemma SC(b)** for a nonnegative random variable `W = ‖𝖶‖²` (the squared score sum of a whitened block of
dimension `d`): for `x > 0` and `R₀ = √(16ϰ(2d + x)) ≤ √n/(6𝖻³)`,
`P{‖𝖶‖² > ϰ(R₀)(d + 2√(dx) + 2x)} ≤ 3e^{-x}`, `ϰ(R₀) = ϰ + 24𝖻³R₀/√n`. -/
def SCbTail {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) (vk b : ℝ) (n d : ℕ) (W : Ω → ℝ) : Prop :=
  ∀ x R0 : ℝ, 0 < x → R0 = Real.sqrt (16 * vk * (2 * d + x)) → R0 ≤ Real.sqrt n / (6 * b ^ 3) →
    μ {ω | (vk + 24 * b ^ 3 * R0 / Real.sqrt n) * (d + 2 * Real.sqrt (d * x) + 2 * x) < W ω}
      ≤ ENNReal.ofReal (3 * Real.exp (-x))

/-- **Lemma SC(c)** for `W = ‖𝖶‖²`: for `R₀² ≥ 4d`, `0 ≤ R₀ ≤ √n/(16𝖻)`, `0 < λ ≤ 1`, `λϰ(R₀) < 1`,
`E[e^{λ‖𝖶‖²/2} 1{‖𝖶‖ ≤ R₀}] ≤ {1 - λϰ(R₀)}^{-d/2} + e^{-2R₀²}`. -/
def SCcMom {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) (vk b : ℝ) (n d : ℕ) (W : Ω → ℝ) : Prop :=
  ∀ R0 l : ℝ, 4 * (d : ℝ) ≤ R0 ^ 2 → 0 ≤ R0 → R0 ≤ Real.sqrt n / (16 * b) → 0 < l → l ≤ 1 →
    l * (vk + 24 * b ^ 3 * R0 / Real.sqrt n) < 1 →
    ∫⁻ ω, ENNReal.ofReal (Real.exp (l * W ω / 2) * (if W ω ≤ R0 ^ 2 then 1 else 0)) ∂μ
      ≤ ENNReal.ofReal ((1 - l * (vk + 24 * b ^ 3 * R0 / Real.sqrt n)) ^ (-((d : ℝ) / 2)) +
          Real.exp (-(2 * R0 ^ 2)))

/-- **The reduced problem at sample size `n`** (§0.1–§0.2, reduced units `α = 0`, `σ = 1`): a space `(Ω, μ)` of
data sets, the per-data-set quantities of §0.2 (functions of the data set `ω`), and the size-capped posterior `Π^w`
as a measure on draws `Dr`. Notation: `Q_S` (`Q`), `D_S` (`Dd`), `s_y²` (`sy2`), `‖e‖²` (`e2`), `∑εᵢ²` (`sE`),
`ε̄` (`eb`), `‖P_T e‖²` (`Pe`), `χ²_J = ‖(P_{S₀∪J} - P_{S₀})e‖²` (`chi2`), lack of fit `𝖫_S = μ_cᵀ(I-M_S)μ_c`
(`Lk`), `eᵀ(I-M_S)μ_c` (`cr`), `eᵀM_Se` (`eMe`), `‖M_Sy_c - μ_c‖²` (`ctr`), `‖μ‖²` (`mu2`), `‖θ*‖²` (`th2`),
`‖𝖶_T‖²` (`WT`), `‖𝖶_{S₀∪J ∣ S₀}‖²` (`WJ`), the design event `ℰ₃(q, δ)` (`E3 δ`), the failure set (`exc`); for a
draw: its model (`mdl`), its variance `v` (`vD`), `‖X_{c,S}(θ - θ̂_S)‖²/v` (`chiD`), `‖μ̂ - μ‖²` (`muErr`) and
`d_H(f, f₀)` (`dH`). -/
structure RedSetting (P : P1Par) (n : ℕ) (Ω : Type*) [MeasurableSpace Ω] (Dr : Type*)
    [MeasurableSpace Dr] where
  μ : Measure Ω
  p : ℕ
  S0 : Finset (Fin p)
  mbar : ℕ
  hp2 : 2 ≤ p
  hpA : (p : ℝ) ≤ (n : ℝ) ^ P.A
  hS0 : S0.card ≤ P.s
  hmbar1 : P.s ≤ mbar
  hmbar2 : (mbar : ℝ) ≤ P.cw * Real.log n
  w : ℕ → ℝ
  Dd : Ω → Finset (Fin p) → ℝ
  Q : Ω → Finset (Fin p) → ℝ
  sy2 : Ω → ℝ
  e2 : Ω → ℝ
  sE : Ω → ℝ
  eb : Ω → ℝ
  Pe : Ω → Finset (Fin p) → ℝ
  chi2 : Ω → Finset (Fin p) → ℝ
  Lk : Ω → Finset (Fin p) → ℝ
  cr : Ω → Finset (Fin p) → ℝ
  eMe : Ω → Finset (Fin p) → ℝ
  ctr : Ω → Finset (Fin p) → ℝ
  mu2 : Ω → ℝ
  th2 : Ω → ℝ
  WT : Ω → Finset (Fin p) → ℝ
  WJ : Ω → Finset (Fin p) → ℝ
  E3 : ℝ → Ω → Prop
  exc : Ω → Prop
  post : Ω → Measure Dr
  mdl : Dr → Finset (Fin p)
  vD : Dr → ℝ
  chiD : Ω → Dr → ℝ
  muErr : Ω → Dr → ℝ
  dH : Ω → Dr → ℝ

namespace RedSetting

variable {P : P1Par} {n : ℕ} {Ω : Type*} [MeasurableSpace Ω] {Dr : Type*} [MeasurableSpace Dr]
variable (X : RedSetting P n Ω Dr)

/-- `s₀ = |S₀|`. -/
def s0 : ℕ := X.S0.card
/-- The inverse-gamma rate `b = b₀ s_y²`. -/
def b (ω : Ω) : ℝ := b0 * X.sy2 ω
/-- `ν = a₀ + n/2` (takes the setting explicitly so that `X.nu` works). -/
def nu (_X : RedSetting P n Ω Dr) : ℝ := nuPost n
/-- The posterior weight `ℓ(S) = w(|S|) D_S^{-1/2} (2b + Q_S)^{-ν}` (§0.2). -/
def ell (ω : Ω) (S : Finset (Fin X.p)) : ℝ :=
  X.w S.card * X.Dd ω S ^ (-(1 / 2 : ℝ)) * (2 * X.b ω + X.Q ω S) ^ (-X.nu)
/-- `Ω^w = {S : |S| ≤ min(m̄, K_cap)}`. -/
def Omw : Finset (Finset (Fin X.p)) :=
  (Finset.univ : Finset (Finset (Fin X.p))).filter fun S => S.card ≤ min X.mbar (capK n X.p)
/-- `π^w(S ∣ D_n)`. -/
def piw (ω : Ω) (S : Finset (Fin X.p)) : ℝ := (X.post ω {d | X.mdl d = S}).toReal
/-- `𝖦 = (b + Q_S/2)/v`, `Gamma(ν, 1)` given `(S, y)` (D9). -/
def GS (ω : Ω) (S : Finset (Fin X.p)) (d : Dr) : ℝ := (X.b ω + X.Q ω S / 2) / X.vD d
/-- `x_d = d(log p + 1) + t`. -/
def xd (d : ℕ) (t : ℝ) : ℝ := d * (Real.log X.p + 1) + t
/-- The Bayes factor `BF_J = ℓ(S₀ ∪ J)/ℓ(S₀)`. -/
def BF (ω : Ω) (J : Finset (Fin X.p)) : ℝ := X.ell ω (X.S0 ∪ J) / X.ell ω X.S0
/-- The index set `{J ⊆ [p] ∖ S₀ : j₁ < |J| ≤ m̄}` of §2.4. -/
def Jbig (j1 : ℕ) : Finset (Finset (Fin X.p)) :=
  (Finset.univ \ X.S0).powerset.filter fun J => j1 < J.card ∧ J.card ≤ X.mbar

end RedSetting

/-- Design-event facts used on `ℰ₃(q, δ)`, `δ ≤ 1/8`: the domain (E0), (DG), (WF)+(D10), (E), (C), Lemma PR (both
displays) and (D8) with the window inequality `E₂(q)` (§2.8). -/
structure DesFacts (P : P1Par) (n : ℕ) {Ω : Type*} [MeasurableSpace Ω] {Dr : Type*} [MeasurableSpace Dr]
    (X : RedSetting P n Ω Dr) (δ : ℝ) (ω : Ω) : Prop where
  noexc : 0 < X.sy2 ω → ¬ X.exc ω
  DG : ∀ S J : Finset (Fin X.p), Disjoint S J → (S ∪ J).card ≤ P.q n →
    (P.cD * ((n : ℝ) + 1)) ^ J.card ≤ X.Dd ω (S ∪ J) / X.Dd ω S
  D10 : ∀ J : Finset (Fin X.p), Disjoint J X.S0 → (X.S0 ∪ J).card ≤ P.q n →
    X.Q ω X.S0 - X.Q ω (X.S0 ∪ J) ≤
      n / ((n : ℝ) + 1) * (X.chi2 ω J + ((n : ℝ) - 1) * X.sy2 ω / (((n : ℝ) + 1) * P.g0))
  E : X.mu2 ω ≤ n * P.ME
  C : X.th2 ω ≤ n * P.MC
  PRT : ∀ T : Finset (Fin X.p), 1 ≤ T.card → T.card ≤ P.q n →
    X.Pe ω T ≤ (1 + 5 * δ) * (Real.sqrt (X.WT ω T) + δ * Real.sqrt n * |X.eb ω|) ^ 2
  PRJ : ∀ J : Finset (Fin X.p), Disjoint J X.S0 → 1 ≤ J.card → (X.S0 ∪ J).card ≤ P.q n →
    X.chi2 ω J ≤ (1 + 5 * δ) * (Real.sqrt (X.WJ ω J) + 3 * δ * Real.sqrt (X.WT ω X.S0) +
      2 * δ * Real.sqrt n * |X.eb ω|) ^ 2
  D8 : ∀ d : Dr, X.mdl d ∈ X.Omw →
    X.dH ω d ^ 2 ≤ (X.vD d - 1) ^ 2 + (X.eb ω ^ 2 + X.muErr ω d / n) / 2

/-- **The inputs of Part I(i)** at sample size `n` (exact statements of Lemmas B, E3, SC, PR and of the
deterministic facts (D1)–(D4), (D8)–(D11), (0.1), (0.2), as listed in the module docstring). -/
structure P1DistInputs (P : P1Par) (n : ℕ) {Ω : Type*} [MeasurableSpace Ω] {Dr : Type*}
    [MeasurableSpace Dr] (X : RedSetting P n Ω Dr) : Prop where
  -- Lemma E3
  E3prob : ∀ t : ℝ, 0 < t → deltaE3 P.L n X.p (P.q n) t ≤ 1 / 8 →
    X.μ {ω | ¬ X.E3 (deltaE3 P.L n X.p (P.q n) t) ω} ≤ ENNReal.ofReal (Real.exp (-t))
  E3mono : ∀ (δ δ' : ℝ) (ω : Ω), δ ≤ δ' → X.E3 δ ω → X.E3 δ' ω
  des : ∀ (δ : ℝ) (ω : Ω), δ ≤ 1 / 8 → X.E3 δ ω → DesFacts P n X δ ω
  -- Lemma B(b), (c) for `ε` (constant `K`)
  Bb : ∀ τ : ℝ, 0 < τ → τ ≤ 1 →
    X.μ {ω | τ ≤ |X.sE ω / n - 1|} ≤ ENNReal.ofReal (2 * Real.exp (-(n * τ ^ 2 / (640 * P.K ^ 4))))
  Bc : ∀ τ : ℝ, 0 < τ →
    X.μ {ω | τ ≤ |X.eb ω|} ≤ ENNReal.ofReal (2 * Real.exp (-(n * τ ^ 2 / (2 * P.K ^ 2))))
  -- Lemma SC(b), (c)
  SCbT : ∀ T : Finset (Fin X.p), 1 ≤ T.card → T.card ≤ P.q n →
    SCbTail X.μ P.vk P.bS n T.card fun ω => X.WT ω T
  SCbJ : ∀ J : Finset (Fin X.p), Disjoint J X.S0 → 1 ≤ J.card → J.card ≤ X.mbar →
    SCbTail X.μ P.vk P.bS n J.card fun ω => X.WJ ω J
  SCcJ : ∀ J : Finset (Fin X.p), Disjoint J X.S0 → 1 ≤ J.card → J.card ≤ X.mbar →
    SCcMom X.μ P.vk P.bS n J.card fun ω => X.WJ ω J
  WJmeas : ∀ J : Finset (Fin X.p), Measurable fun ω => X.WJ ω J
  WT_nn : ∀ ω T, 0 ≤ X.WT ω T
  WT_empty : ∀ ω, X.WT ω ∅ = 0
  WJ_nn : ∀ ω J, 0 ≤ X.WJ ω J
  -- (D1) as used, and the (N3′) projection identity
  Qdecomp : ∀ ω S, X.Q ω S = X.Lk ω S + 2 * X.cr ω S + X.e2 ω - X.eMe ω S
  eMe_nn : ∀ ω S, 0 ≤ X.eMe ω S
  eMe_le : ∀ ω S, X.eMe ω S ≤ X.Pe ω S
  Q_nn : ∀ ω S, 0 ≤ X.Q ω S
  Qmono : ∀ ω (S S' : Finset (Fin X.p)), S ⊆ S' → X.Q ω S' ≤ X.Q ω S
  Qsup : ∀ ω (S : Finset (Fin X.p)), X.S0 ⊆ S → X.e2 ω - X.Pe ω S ≤ X.Q ω S
  Lk_nn : ∀ ω S, 0 ≤ X.Lk ω S
  Lk_empty : ∀ ω, X.Lk ω ∅ = X.mu2 ω
  N3 : ∀ ω S, |X.cr ω S| ≤ Real.sqrt (X.Pe ω (S ∪ X.S0)) * Real.sqrt (X.Lk ω S)
  Pe_nn : ∀ ω T, 0 ≤ X.Pe ω T
  Pe_empty : ∀ ω, X.Pe ω ∅ = 0
  chi2_nn : ∀ ω J, 0 ≤ X.chi2 ω J
  ctr_le : ∀ ω S, X.ctr ω S ≤ 2 * X.Pe ω S + 2 * X.Lk ω S
  mu2_nn : ∀ ω, 0 ≤ X.mu2 ω
  th2_nn : ∀ ω, 0 ≤ X.th2 ω
  -- (D2), (D3), (D4), (0.1)
  D2a : ∀ ω S, 1 ≤ X.Dd ω S
  D2b : ∀ ω (S : Finset (Fin X.p)), X.Dd ω S ≤ ((n : ℝ) + 1) ^ S.card
  D2c : ∀ ω (S T : Finset (Fin X.p)), S ⊆ T → X.Dd ω T / X.Dd ω S ≤ ((n : ℝ) + 1) ^ (T.card - S.card)
  w_pos : ∀ k, 0 < X.w k
  D3a : ∀ k k' : ℕ, k < k' → k' ≤ X.p → X.w k / X.w k' ≤ (2 * (X.p : ℝ)) ^ (k' - k)
  D3b : ∀ j : ℕ, 1 ≤ j → X.s0 + j ≤ X.p →
    (Nat.choose (X.p - X.s0) j : ℝ) * (X.w (X.s0 + j) / X.w X.s0) ≤ 2 * ((j : ℝ) + 1) ^ X.s0 * (1 / 2) ^ j
  D3c : 1 / X.w X.s0 ≤ 2 * (2 * (X.p : ℝ)) ^ X.s0
  D3d : ∑ S : Finset (Fin X.p), X.w S.card = 1
  D4 : ∀ ω, X.Q ω X.S0 ≤ X.e2 ω + (X.mu2 ω + X.th2 ω) / n
  e2_eq : ∀ ω, X.e2 ω = X.sE ω - n * X.eb ω ^ 2
  sy2_eq : ∀ ω, ((n : ℝ) - 1) * X.sy2 ω = X.mu2 ω + 2 * X.cr ω ∅ + X.e2 ω
  -- the size-capped posterior: closed form of `π^w` (0.2), and the conditional laws (D9)
  post_out : ∀ ω, ¬ X.exc ω → X.post ω {d | X.mdl d ∉ X.Omw} = 0
  post_model : ∀ ω, ¬ X.exc ω → ∀ S ∈ X.Omw,
    X.post ω {d | X.mdl d = S} = ENNReal.ofReal (X.ell ω S / ∑ S' ∈ X.Omw, X.ell ω S')
  mdl_meas : ∀ S, MeasurableSet {d : Dr | X.mdl d = S}
  vD_meas : Measurable X.vD
  vD_pos : ∀ d, 0 < X.vD d
  chiD_meas : ∀ ω, Measurable (X.chiD ω)
  Gup : ∀ ω, ¬ X.exc ω → ∀ S ∈ X.Omw, ∀ l : ℝ, 0 ≤ l → l < 1 →
    ∫⁻ d in {d | X.mdl d = S}, ENNReal.ofReal (Real.exp (l * X.GS ω S d)) ∂(X.post ω)
      ≤ ENNReal.ofReal (X.piw ω S * (1 - l) ^ (-X.nu))
  Glo : ∀ ω, ¬ X.exc ω → ∀ S ∈ X.Omw, ∀ l : ℝ, 0 ≤ l →
    ∫⁻ d in {d | X.mdl d = S}, ENNReal.ofReal (Real.exp (l * -X.GS ω S d)) ∂(X.post ω)
      ≤ ENNReal.ofReal (X.piw ω S * (1 + l) ^ (-X.nu))
  chiM : ∀ ω, ¬ X.exc ω → ∀ S ∈ X.Omw,
    ∫⁻ d in {d | X.mdl d = S}, ENNReal.ofReal (Real.exp (1 / 4 * X.chiD ω d)) ∂(X.post ω)
      ≤ ENNReal.ofReal (X.piw ω S * 2 ^ ((S.card : ℝ) / 2))
  muErr_le : ∀ ω d, X.muErr ω d ≤ 2 * X.vD d * X.chiD ω d + 2 * X.ctr ω (X.mdl d)
  chiD_nn : ∀ ω d, 0 ≤ X.chiD ω d
  dH_nn : ∀ ω d, 0 ≤ X.dH ω d

/-! ## §2.3 The good event and Lemma 2.1 -/

namespace RedSetting

variable {P : P1Par} {n : ℕ} {Ω : Type*} [MeasurableSpace Ω] {Dr : Type*} [MeasurableSpace Dr]
variable (X : RedSetting P n Ω Dr)

/-- (N1′): `|∑εᵢ² - n| ≤ √(640K⁴nt)` and `nε̄² ≤ 2K²t`. -/
def N1 (t : ℝ) (ω : Ω) : Prop :=
  |X.sE ω - n| ≤ Real.sqrt (640 * P.K ^ 4 * n * t) ∧ (n : ℝ) * X.eb ω ^ 2 ≤ 2 * P.K ^ 2 * t

/-- (S), first family: `‖𝖶_T‖² ≤ ϰ̄_n(2d + 3x_d)` for `1 ≤ |T| = d ≤ q`. -/
def ST (t : ℝ) (ω : Ω) : Prop :=
  ∀ T : Finset (Fin X.p), 1 ≤ T.card → T.card ≤ P.q n →
    X.WT ω T ≤ P.vkn n * (2 * T.card + 3 * X.xd T.card t)

/-- (S), second family: `‖𝖶_{S₀∪J ∣ S₀}‖² ≤ ϰ̄_n(2j + 3x_j)` for `J ⊆ [p] ∖ S₀`, `1 ≤ |J| = j ≤ m̄`. -/
def SJ (t : ℝ) (ω : Ω) : Prop :=
  ∀ J : Finset (Fin X.p), Disjoint J X.S0 → 1 ≤ J.card → J.card ≤ X.mbar →
    X.WJ ω J ≤ P.vkn n * (2 * J.card + 3 * X.xd J.card t)

/-- **The good event** `ℰ_t = (D) ∩ (N1′) ∩ (S)`. -/
def good (t : ℝ) (ω : Ω) : Prop :=
  X.E3 (deltaE3 P.L n X.p (P.q n) t) ω ∧ X.N1 t ω ∧ X.ST t ω ∧ X.SJ t ω

lemma log_p_le (hn : 1 ≤ n) : Real.log X.p ≤ P.A * Real.log n := by
  have hp : (0 : ℝ) < X.p := by have := X.hp2; positivity
  calc Real.log X.p ≤ Real.log ((n : ℝ) ^ P.A) := Real.log_le_log hp X.hpA
    _ = P.A * Real.log n := Real.log_rpow (by exact_mod_cast hn) _

lemma log_p_pos : 0 < Real.log X.p := Real.log_pos (by exact_mod_cast X.hp2)

lemma xd_pos (d : ℕ) {t : ℝ} (ht : 0 < t) : 0 < X.xd d t := by
  unfold xd; have := X.log_p_pos; positivity

end RedSetting

namespace P1Par

variable (P : P1Par)

lemma log_ge_8 {n : ℕ} (h : P.CondABC n) : 8 ≤ Real.log n := by
  have h0 : (0 : ℝ) < n := lt_of_lt_of_le (Real.exp_pos 8) h.a_exp
  rw [Real.le_log_iff_exp_le h0]; exact h.a_exp

lemma n_ge {n : ℕ} (h : P.CondABC n) : (100 : ℝ) ≤ n := by
  have e : Real.exp 8 = Real.exp 1 ^ 8 := by rw [← Real.exp_nat_mul]; norm_num
  have h1 : (2.7 : ℝ) ≤ Real.exp 1 := by linarith [Real.exp_one_gt_d9]
  have h2 : (2.7 : ℝ) ^ 8 ≤ Real.exp 1 ^ 8 := pow_le_pow_left₀ (by norm_num) h1 8
  have := h.a_exp
  norm_num at h2
  linarith

lemma logsq_le_n {n : ℕ} (h : P.CondABC n) : Real.log n ^ 2 ≤ n := by
  have := h.b_640; have hK := P.hK
  have : Real.log n ^ 2 ≤ 640 * P.K ^ 4 * Real.log n ^ 2 := by
    have : (1 : ℝ) ≤ 640 * P.K ^ 4 := by nlinarith [pow_le_pow_left₀ zero_le_one hK 4]
    nlinarith [sq_nonneg (Real.log n)]
  linarith

/-- `q ≥ |S| + |S₀|` for `|S| ≤ m̄`: every `S ∪ S₀` with `S ∈ Ω^w` lies in the window (§0.3). -/
lemma card_le_q {n : ℕ} (h : P.CondABC n) {m s0 : ℕ} (hm : (m : ℝ) ≤ P.cw * Real.log n) (hs : s0 ≤ P.s) :
    m + s0 ≤ P.q n := by
  unfold q p1_q
  apply Nat.le_floor
  have hl := P.log_ge_8 h
  have : (s0 : ℝ) ≤ P.s := by exact_mod_cast hs
  push_cast
  have : (P.s : ℝ) ≤ P.s * Real.log n := le_mul_of_one_le_right (Nat.cast_nonneg _) (by linarith)
  nlinarith

/-- `δ_n(q, t) ≤ δ_n` for `p ≤ n^A` and `t ≤ (log n)²` (the CP-A gap fix). -/
lemma deltaE3_le {n p : ℕ} (hn : 1 ≤ n) (hp : 1 ≤ p) (hpA : (p : ℝ) ≤ (n : ℝ) ^ P.A) {t : ℝ}
    (ht : t ≤ Real.log n ^ 2) : deltaE3 P.L n p (P.q n) t ≤ P.dn n := by
  unfold deltaE3 dn p1_delta q
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  apply Real.sqrt_le_sqrt
  apply div_le_div_of_nonneg_right _ (Nat.cast_nonneg _)
  have h1 : Real.log (9 * (p : ℝ)) ≤ Real.log (9 * (n : ℝ) ^ P.A) :=
    Real.log_le_log (by positivity) (by linarith)
  have := mul_le_mul_of_nonneg_left h1 (Nat.cast_nonneg (p1_q P.s P.cw n))
  linarith

/-- The radius arithmetic of Lemma 2.1: `16ϰ(2d + x_d) ≤ C_R² (log n)²` for `d ≤ q`, `t ≤ (log n)²`. -/
lemma radius_le {n : ℕ} (h : P.CondABC n) {p d : ℕ} (hpA : (p : ℝ) ≤ (n : ℝ) ^ P.A) (hp : 2 ≤ p)
    (hd : d ≤ P.q n) {t : ℝ} (ht0 : 0 ≤ t) (ht : t ≤ Real.log n ^ 2) :
    16 * P.vk * (2 * d + ((d : ℝ) * (Real.log p + 1) + t)) ≤ (P.CR * Real.log n) ^ 2 := by
  have hl := P.log_ge_8 h
  have hn1 : 1 ≤ n := by have := P.n_ge h; exact_mod_cast (by linarith : (1 : ℝ) ≤ n)
  have hlp : Real.log p ≤ P.A * Real.log n := by
    have hp0 : (0 : ℝ) < p := by positivity
    calc Real.log p ≤ Real.log ((n : ℝ) ^ P.A) := Real.log_le_log hp0 hpA
      _ = P.A * Real.log n := Real.log_rpow (by exact_mod_cast hn1) _
  have hlp0 : 0 ≤ Real.log p := Real.log_nonneg (by exact_mod_cast (by omega : 1 ≤ p))
  have hq := P.q_le n hn1
  have hdq : (d : ℝ) ≤ (P.cw + P.s) * Real.log n := le_trans (by exact_mod_cast hd) hq
  have hd0 : (0 : ℝ) ≤ d := Nat.cast_nonneg _
  have hvk := P.vk_lt
  have hA := P.A_pos
  rw [mul_pow, P.CR_sq]
  have h1 : (d : ℝ) * (Real.log p + 3) ≤ (P.cw + P.s) * Real.log n * (P.A * Real.log n + 3) :=
    mul_le_mul hdq (by linarith) (by linarith) (by have := P.hcw; positivity)
  have hcs : (0 : ℝ) ≤ P.cw + P.s := by have := P.hcw; positivity
  have h2 : (P.cw + P.s) * Real.log n * (P.A * Real.log n + 3) ≤
      (P.cw + P.s) * (P.A + 3) * Real.log n ^ 2 := by
    have h3l : 3 * Real.log n ≤ 3 * Real.log n ^ 2 := by nlinarith
    have := mul_le_mul_of_nonneg_left h3l hcs
    nlinarith
  have hx : 2 * (d : ℝ) + ((d : ℝ) * (Real.log p + 1) + t) = (d : ℝ) * (Real.log p + 3) + t := by ring
  rw [hx]
  have h3 : 16 * P.vk * ((d : ℝ) * (Real.log p + 3) + t) ≤ 24 * ((d : ℝ) * (Real.log p + 3) + t) := by
    have : 0 ≤ (d : ℝ) * (Real.log p + 3) + t := by positivity
    nlinarith
  have h4 : (P.cw + P.s) * (P.A + 3) * Real.log n ^ 2 ≤
      2 * ((P.cw + P.s) * (P.A + 2)) * Real.log n ^ 2 := by
    have : 0 ≤ (P.cw + P.s) * Real.log n ^ 2 := by positivity
    nlinarith
  have h5 : 24 * t ≤ 48 * Real.log n ^ 2 := by nlinarith
  nlinarith

/-- One block of (S): `P{ϰ̄_n(2d + 3x_d) < ‖𝖶‖²} ≤ 3e^{-x_d}` from Lemma SC(b). -/
lemma S_block {n : ℕ} (h : P.CondABC n) {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) {p d : ℕ}
    (hpA : (p : ℝ) ≤ (n : ℝ) ^ P.A) (hp : 2 ≤ p) (hd : d ≤ P.q n) {t : ℝ} (ht1 : 1 ≤ t)
    (ht : t ≤ Real.log n ^ 2) {W : Ω → ℝ} (hW : SCbTail μ P.vk P.bS n d W) :
    μ {ω | P.vkn n * (2 * d + 3 * ((d : ℝ) * (Real.log p + 1) + t)) < W ω} ≤
      ENNReal.ofReal (3 * Real.exp (-((d : ℝ) * (Real.log p + 1) + t))) := by
  set x := (d : ℝ) * (Real.log p + 1) + t with hx
  have hlp0 : 0 ≤ Real.log p := Real.log_nonneg (by exact_mod_cast (by omega : 1 ≤ p))
  have hx0 : 0 < x := by rw [hx]; positivity
  have hrad := P.radius_le h hpA hp hd (by linarith) ht
  rw [← hx] at hrad
  set R0 := Real.sqrt (16 * P.vk * (2 * d + x)) with hR0
  have hn0 : (0 : ℝ) < n := by have := P.n_ge h; linarith
  have hsqn : 0 < Real.sqrt n := Real.sqrt_pos.mpr hn0
  have hl := P.log_ge_8 h
  have hRle : R0 ≤ P.CR * Real.log n := P1D.sqrt_le_of_le_sq (by have := P.CR_pos; positivity) hrad
  have hR0n : R0 ≤ Real.sqrt n / (6 * P.bS ^ 3) := hRle.trans h.c_R
  refine le_trans (measure_mono ?_) (hW x R0 hx0 hR0 hR0n)
  intro ω hω
  simp only [Set.mem_setOf_eq] at hω ⊢
  have hb := P.bS_pos
  have hkap : P.vk + 24 * P.bS ^ 3 * R0 / Real.sqrt n ≤ P.vkn n := by
    rw [P.vkn_eq]
    have : 24 * P.bS ^ 3 * R0 / Real.sqrt n ≤ 24 * P.bS ^ 3 * P.CR * Real.log n / Real.sqrt n := by
      apply div_le_div_of_nonneg_right _ hsqn.le
      have := mul_le_mul_of_nonneg_left hRle (by positivity : (0 : ℝ) ≤ 24 * P.bS ^ 3)
      linarith
    linarith
  have hamgm : 2 * Real.sqrt ((d : ℝ) * x) ≤ d + x := by
    rw [Real.sqrt_mul (Nat.cast_nonneg _)]
    nlinarith [sq_nonneg (Real.sqrt (d : ℝ) - Real.sqrt x), Real.sq_sqrt (Nat.cast_nonneg d : (0 : ℝ) ≤ d),
      Real.sq_sqrt hx0.le]
  have hk0 : 0 ≤ P.vk + 24 * P.bS ^ 3 * R0 / Real.sqrt n := by
    have := P.vk_pos; have : 0 ≤ R0 := Real.sqrt_nonneg _; positivity
  have hpos : 0 ≤ (d : ℝ) + 2 * Real.sqrt ((d : ℝ) * x) + 2 * x := by positivity
  calc (P.vk + 24 * P.bS ^ 3 * R0 / Real.sqrt n) * ((d : ℝ) + 2 * Real.sqrt ((d : ℝ) * x) + 2 * x)
      ≤ P.vkn n * ((d : ℝ) + 2 * Real.sqrt ((d : ℝ) * x) + 2 * x) :=
        mul_le_mul_of_nonneg_right hkap hpos
    _ ≤ P.vkn n * (2 * d + 3 * x) :=
        mul_le_mul_of_nonneg_left (by linarith) (by linarith [P.vk_pos, hkap])
    _ < W ω := hω

end P1Par

/-- The geometric sum of Lemma 2.1: `∑_{d=1}^{D} p^d · 3e^{-x_d} ≤ 2e^{-t}`. -/
lemma P1D.geom_S {p : ℕ} (hp : 2 ≤ p) (D : ℕ) (t : ℝ) :
    ∑ d ∈ Finset.Icc 1 D, (p : ℝ) ^ d * (3 * Real.exp (-((d : ℝ) * (Real.log p + 1) + t))) ≤
      2 * Real.exp (-t) := by
  have hp0 : (0 : ℝ) < p := by positivity
  have hterm : ∀ d ∈ Finset.Icc 1 D, (p : ℝ) ^ d * (3 * Real.exp (-((d : ℝ) * (Real.log p + 1) + t)))
      = 3 * Real.exp (-t) * Real.exp (-1) ^ d := by
    intro d _
    have hpd : (p : ℝ) ^ d = Real.exp (d * Real.log p) := by
      rw [Real.exp_nat_mul, Real.exp_log hp0]
    have he1 : Real.exp (-1) ^ d = Real.exp (d * -1) := (Real.exp_nat_mul _ _).symm
    calc (p : ℝ) ^ d * (3 * Real.exp (-((d : ℝ) * (Real.log p + 1) + t)))
        = 3 * (Real.exp (d * Real.log p) * Real.exp (-((d : ℝ) * (Real.log p + 1) + t))) := by
          rw [hpd]; ring
      _ = 3 * Real.exp (d * Real.log p + -((d : ℝ) * (Real.log p + 1) + t)) := by rw [Real.exp_add]
      _ = 3 * Real.exp (-t + d * -1) := by congr 2; ring
      _ = 3 * Real.exp (-t) * Real.exp (-1) ^ d := by rw [Real.exp_add, he1]; ring
  rw [Finset.sum_congr rfl hterm, ← Finset.mul_sum]
  have he : Real.exp (-1) < 1 := Real.exp_lt_one_iff.mpr (by norm_num)
  have he0 : 0 ≤ Real.exp (-1) := (Real.exp_pos _).le
  have hgeom : ∑ d ∈ Finset.Icc 1 D, Real.exp (-1) ^ d ≤ Real.exp (-1) / (1 - Real.exp (-1)) := by
    have hI : Finset.Icc 1 D = Finset.Ico 1 (D + 1) := by
      ext d; simp only [Finset.mem_Icc, Finset.mem_Ico]; omega
    rw [hI]
    calc ∑ d ∈ Finset.Ico 1 (D + 1), Real.exp (-1) ^ d
        ≤ Real.exp (-1) ^ 1 / (1 - Real.exp (-1)) := geom_sum_Ico_le_of_lt_one he0 he
      _ = Real.exp (-1) / (1 - Real.exp (-1)) := by rw [pow_one]
  have hval : Real.exp (-1) / (1 - Real.exp (-1)) ≤ 2 / 3 := by
    have : Real.exp (-1) ≤ 2 / 5 := by
      have e : Real.exp (-1) = (Real.exp 1)⁻¹ := by rw [Real.exp_neg]
      rw [e, inv_le_comm₀ (Real.exp_pos 1) (by norm_num)]
      norm_num
      linarith [Real.exp_one_gt_d9]
    rw [div_le_iff₀ (by linarith)]; linarith
  have h3 : 0 ≤ 3 * Real.exp (-t) := by positivity
  calc 3 * Real.exp (-t) * ∑ d ∈ Finset.Icc 1 D, Real.exp (-1) ^ d
      ≤ 3 * Real.exp (-t) * (2 / 3) := mul_le_mul_of_nonneg_left (hgeom.trans hval) h3
    _ = 2 * Real.exp (-t) := by ring

/-- Union bound over a two-level finite family with a uniform bound in the inner index. -/
lemma P1D.union_bound {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) {ι κ : Type*} (I : Finset ι)
    (F : ι → Finset κ) (B : ι → κ → Set Ω) (c : ι → ℝ) (hc : ∀ i, 0 ≤ c i)
    (hB : ∀ i ∈ I, ∀ k ∈ F i, μ (B i k) ≤ ENNReal.ofReal (c i)) :
    μ (⋃ i ∈ I, ⋃ k ∈ F i, B i k) ≤ ENNReal.ofReal (∑ i ∈ I, ((F i).card : ℝ) * c i) := by
  calc μ (⋃ i ∈ I, ⋃ k ∈ F i, B i k) ≤ ∑ i ∈ I, μ (⋃ k ∈ F i, B i k) := measure_biUnion_finset_le _ _
    _ ≤ ∑ i ∈ I, ∑ k ∈ F i, μ (B i k) := Finset.sum_le_sum fun i _ => measure_biUnion_finset_le _ _
    _ ≤ ∑ i ∈ I, ∑ k ∈ F i, ENNReal.ofReal (c i) :=
        Finset.sum_le_sum fun i hi => Finset.sum_le_sum fun k hk => hB i hi k hk
    _ = ∑ i ∈ I, ENNReal.ofReal (((F i).card : ℝ) * c i) := by
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [Finset.sum_const, nsmul_eq_mul, ENNReal.ofReal_mul (Nat.cast_nonneg _),
          ENNReal.ofReal_natCast]
    _ = ENNReal.ofReal (∑ i ∈ I, ((F i).card : ℝ) * c i) :=
        (ENNReal.ofReal_sum_of_nonneg fun i _ => mul_nonneg (Nat.cast_nonneg _) (hc i)).symm

/-- `n √(a/n) = √(a n)`. -/
lemma P1D.mul_sqrt_div {n a : ℝ} (hn : 0 < n) (ha : 0 ≤ a) : n * Real.sqrt (a / n) = Real.sqrt (a * n) := by
  have : a * n = a / n * n ^ 2 := by field_simp
  rw [this, Real.sqrt_mul (div_nonneg ha hn.le), Real.sqrt_sq hn.le, mul_comm]

namespace RedSetting

variable {P : P1Par} {n : ℕ} {Ω : Type*} [MeasurableSpace Ω] {Dr : Type*} [MeasurableSpace Dr]
variable (X : RedSetting P n Ω Dr)

/-- **Lemma 2.1** (`A4:lem2.1`): for `n ≥ max(n_I, n_c)` and `1 ≤ t ≤ (log n)²`, `P(ℰ_tᶜ) ≤ 9e^{-t}`. -/
theorem lem2_1 (hABC : P.CondABC n) (I : P1DistInputs P n X) {t : ℝ} (ht1 : 1 ≤ t)
    (ht2 : t ≤ Real.log n ^ 2) :
    X.μ {ω | ¬ X.good t ω} ≤ ENNReal.ofReal (9 * Real.exp (-t)) := by
  have hn0 : (0 : ℝ) < n := by have := P.n_ge hABC; linarith
  have hn1 : 1 ≤ n := by exact_mod_cast (show (1 : ℝ) ≤ n by have := P.n_ge hABC; linarith)
  have hK := P.K_pos
  have hp1 : 1 ≤ X.p := by have := X.hp2; omega
  have hδ : deltaE3 P.L n X.p (P.q n) t ≤ 1 / 8 :=
    (P.deltaE3_le hn1 hp1 X.hpA ht2).trans hABC.b_d
  set τ1 := Real.sqrt (640 * P.K ^ 4 * t / n) with hτ1
  set τ2 := P.K * Real.sqrt (2 * t / n) with hτ2
  have hτ1sq : τ1 ^ 2 = 640 * P.K ^ 4 * t / n := Real.sq_sqrt (by positivity)
  have hτ2sq : τ2 ^ 2 = P.K ^ 2 * (2 * t / n) := by
    rw [hτ2, mul_pow, Real.sq_sqrt (by positivity)]
  have hτ1pos : 0 < τ1 := Real.sqrt_pos.mpr (by positivity)
  have hτ2pos : 0 < τ2 := mul_pos hK (Real.sqrt_pos.mpr (by positivity))
  have hτ1le : τ1 ≤ 1 := by
    rw [hτ1]; apply P1D.sqrt_le_of_le_sq zero_le_one
    rw [one_pow, div_le_one hn0]
    have := hABC.b_640
    have : 640 * P.K ^ 4 * t ≤ 640 * P.K ^ 4 * Real.log n ^ 2 :=
      mul_le_mul_of_nonneg_left ht2 (by positivity)
    linarith
  -- the five failure sets
  set A0 := {ω | ¬ X.E3 (deltaE3 P.L n X.p (P.q n) t) ω}
  set A1 := {ω | τ1 ≤ |X.sE ω / n - 1|}
  set A2 := {ω | τ2 ≤ |X.eb ω|}
  set A3 := ⋃ d ∈ Finset.Icc 1 (P.q n), ⋃ T ∈ (Finset.univ : Finset (Fin X.p)).powersetCard d,
    {ω | P.vkn n * (2 * d + 3 * X.xd d t) < X.WT ω T} with hA3
  set A4 := ⋃ j ∈ Finset.Icc 1 X.mbar, ⋃ J ∈ (Finset.univ \ X.S0).powersetCard j,
    {ω | P.vkn n * (2 * j + 3 * X.xd j t) < X.WJ ω J} with hA4
  have hsub : {ω | ¬ X.good t ω} ⊆ A0 ∪ A1 ∪ A2 ∪ A3 ∪ A4 := by
    intro ω hω
    by_contra hc
    simp only [Set.mem_union, not_or] at hc
    obtain ⟨⟨⟨⟨h0, h1⟩, h2⟩, h3⟩, h4⟩ := hc
    have hω' : ¬ X.good t ω := hω
    apply hω'
    unfold RedSetting.good RedSetting.N1 RedSetting.ST RedSetting.SJ
    refine ⟨not_not.mp h0, ⟨?_, ?_⟩, ?_, ?_⟩
    · have h1' : |X.sE ω / n - 1| < τ1 := not_le.mp h1
      have e : |X.sE ω - n| = n * |X.sE ω / n - 1| := by
        rw [show X.sE ω - n = n * (X.sE ω / n - 1) by field_simp, abs_mul, abs_of_pos hn0]
      have e2 : Real.sqrt (640 * P.K ^ 4 * n * t) = n * τ1 := by
        rw [hτ1, P1D.mul_sqrt_div hn0 (by positivity)]; congr 1; ring
      rw [e, e2]
      exact mul_le_mul_of_nonneg_left h1'.le hn0.le
    · have h2' : |X.eb ω| < τ2 := not_le.mp h2
      have hsq : X.eb ω ^ 2 < τ2 ^ 2 := by
        have h := mul_self_lt_mul_self (abs_nonneg (X.eb ω)) h2'
        rw [← sq_abs (X.eb ω)]; nlinarith
      rw [hτ2sq] at hsq
      have : (n : ℝ) * X.eb ω ^ 2 ≤ n * (P.K ^ 2 * (2 * t / n)) :=
        mul_le_mul_of_nonneg_left hsq.le hn0.le
      have e : (n : ℝ) * (P.K ^ 2 * (2 * t / n)) = 2 * P.K ^ 2 * t := by field_simp
      linarith
    · intro T hT1 hTq
      by_contra hlt
      apply h3
      rw [hA3]
      simp only [Set.mem_iUnion]
      exact ⟨T.card, Finset.mem_Icc.mpr ⟨hT1, hTq⟩, T,
        Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _, rfl⟩, not_le.mp hlt⟩
    · intro J hJd hJ1 hJm
      by_contra hlt
      apply h4
      rw [hA4]
      simp only [Set.mem_iUnion]
      exact ⟨J.card, Finset.mem_Icc.mpr ⟨hJ1, hJm⟩, J,
        Finset.mem_powersetCard.mpr ⟨Finset.subset_sdiff.mpr ⟨Finset.subset_univ _, hJd⟩, rfl⟩,
        not_le.mp hlt⟩
  -- the five bounds
  have b0 : X.μ A0 ≤ ENNReal.ofReal (Real.exp (-t)) := I.E3prob t (by linarith) hδ
  have b1 : X.μ A1 ≤ ENNReal.ofReal (2 * Real.exp (-t)) := by
    have := I.Bb τ1 hτ1pos hτ1le
    have e : (n : ℝ) * τ1 ^ 2 / (640 * P.K ^ 4) = t := by rw [hτ1sq]; field_simp
    rwa [e] at this
  have b2 : X.μ A2 ≤ ENNReal.ofReal (2 * Real.exp (-t)) := by
    have := I.Bc τ2 hτ2pos
    have e : (n : ℝ) * τ2 ^ 2 / (2 * P.K ^ 2) = t := by rw [hτ2sq]; field_simp
    rwa [e] at this
  have hfam : ∀ (D : ℕ) (F : ℕ → Finset (Finset (Fin X.p))) (W : Ω → Finset (Fin X.p) → ℝ),
      D ≤ P.q n → (∀ d, ((F d).card : ℝ) ≤ (X.p : ℝ) ^ d) →
      (∀ d ∈ Finset.Icc 1 D, ∀ T ∈ F d, SCbTail X.μ P.vk P.bS n d fun ω => W ω T) →
      X.μ (⋃ d ∈ Finset.Icc 1 D, ⋃ T ∈ F d, {ω | P.vkn n * (2 * d + 3 * X.xd d t) < W ω T})
        ≤ ENNReal.ofReal (2 * Real.exp (-t)) := by
    intro D F W hD hF hW
    refine (P1D.union_bound X.μ (Finset.Icc 1 D) F _ (fun d => 3 * Real.exp (-X.xd d t))
      (fun d => by positivity) ?_).trans (ENNReal.ofReal_le_ofReal ?_)
    · intro d hd T hT
      have hdq : d ≤ P.q n := le_trans (Finset.mem_Icc.mp hd).2 hD
      exact P.S_block hABC X.μ X.hpA X.hp2 hdq ht1 ht2 (hW d hd T hT)
    · refine le_trans (Finset.sum_le_sum fun d _ => mul_le_mul_of_nonneg_right (hF d)
        (by positivity)) ?_
      exact P1D.geom_S X.hp2 D t
  have b3 : X.μ A3 ≤ ENNReal.ofReal (2 * Real.exp (-t)) := by
    refine hfam (P.q n) (fun d => (Finset.univ : Finset (Fin X.p)).powersetCard d) X.WT le_rfl ?_ ?_
    · intro d
      rw [Finset.card_powersetCard, Finset.card_univ, Fintype.card_fin]
      exact_mod_cast Nat.choose_le_pow X.p d
    · intro d hd T hT
      have hT' := Finset.mem_powersetCard.mp hT
      have h1 := (Finset.mem_Icc.mp hd)
      have := I.SCbT T (by rw [hT'.2]; exact h1.1) (by rw [hT'.2]; exact h1.2)
      rwa [hT'.2] at this
  have b4 : X.μ A4 ≤ ENNReal.ofReal (2 * Real.exp (-t)) := by
    have hmq : X.mbar ≤ P.q n := le_trans (Nat.le_add_right _ _)
      (P.card_le_q hABC X.hmbar2 X.hS0 (s0 := X.S0.card))
    refine hfam X.mbar (fun j => (Finset.univ \ X.S0).powersetCard j) X.WJ hmq ?_ ?_
    · intro d
      rw [Finset.card_powersetCard]
      have h1 : (Finset.univ \ X.S0).card ≤ X.p := by
        calc (Finset.univ \ X.S0).card ≤ (Finset.univ : Finset (Fin X.p)).card :=
              Finset.card_le_card Finset.sdiff_subset
          _ = X.p := by rw [Finset.card_univ, Fintype.card_fin]
      calc ((Nat.choose (Finset.univ \ X.S0).card d : ℕ) : ℝ) ≤ ((Finset.univ \ X.S0).card : ℝ) ^ d := by
            exact_mod_cast Nat.choose_le_pow _ d
        _ ≤ (X.p : ℝ) ^ d := pow_le_pow_left₀ (Nat.cast_nonneg _) (by exact_mod_cast h1) d
    · intro j hj J hJ
      have hJ' := Finset.mem_powersetCard.mp hJ
      have h1 := Finset.mem_Icc.mp hj
      have hd : Disjoint J X.S0 := (Finset.subset_sdiff.mp hJ'.1).2
      have := I.SCbJ J hd (by rw [hJ'.2]; exact h1.1) (by rw [hJ'.2]; exact h1.2)
      rwa [hJ'.2] at this
  calc X.μ {ω | ¬ X.good t ω} ≤ X.μ (A0 ∪ A1 ∪ A2 ∪ A3 ∪ A4) := measure_mono hsub
    _ ≤ X.μ A0 + X.μ A1 + X.μ A2 + X.μ A3 + X.μ A4 := by
        refine (measure_union_le _ _).trans (add_le_add ?_ le_rfl)
        refine (measure_union_le _ _).trans (add_le_add ?_ le_rfl)
        refine (measure_union_le _ _).trans (add_le_add ?_ le_rfl)
        exact measure_union_le _ _
    _ ≤ ENNReal.ofReal (Real.exp (-t)) + ENNReal.ofReal (2 * Real.exp (-t)) +
          ENNReal.ofReal (2 * Real.exp (-t)) + ENNReal.ofReal (2 * Real.exp (-t)) +
          ENNReal.ofReal (2 * Real.exp (-t)) := by gcongr
    _ = ENNReal.ofReal (9 * Real.exp (-t)) := by
        have h := Real.exp_pos (-t)
        rw [← ENNReal.ofReal_add (by positivity) (by positivity),
          ← ENNReal.ofReal_add (by positivity) (by positivity),
          ← ENNReal.ofReal_add (by positivity) (by positivity),
          ← ENNReal.ofReal_add (by positivity) (by positivity)]
        congr 1; ring

/-- **Lemma 2.2, tier 1** (`A4:lem2.2`; items valid for `1 ≤ t ≤ (log n)²`, `W2_RULES.md` §3.5):
(E0), (E1′), (N2′), (N3′), (E3′) clause 1 and (E5′). -/
structure Lem22T1 (t : ℝ) (ω : Ω) : Prop where
  E0_E3 : X.E3 (P.dn n) ω
  E0_des : DesFacts P n X (P.dn n) ω
  E0_S0 : X.S0 ∈ X.Omw
  E1a : |X.e2 ω - ((n : ℝ) - 1)| ≤ 29 * P.K ^ 2 * Real.sqrt (n * t)
  E1b : 29 * P.K ^ 2 * Real.sqrt (n * t) ≤ ((n : ℝ) - 1) * P.eps1 n t
  E1c : X.eb ω ^ 2 ≤ 2 * P.K ^ 2 * t / n
  N2 : ∀ T : Finset (Fin X.p), 1 ≤ T.card → T.card ≤ P.q n →
    X.Pe ω T ≤ P.CN * (T.card * Real.log n + t)
  N3 : ∀ S : Finset (Fin X.p), |X.cr ω S| ≤ Real.sqrt (X.Pe ω (S ∪ X.S0)) * Real.sqrt (X.Lk ω S)
  E3a : ∀ S : Finset (Fin X.p), X.S0 ⊆ S → S.card ≤ P.q n →
    ((n : ℝ) - 1) * (1 - P.eps2 n t) ≤ X.Q ω S
  E5 : ∀ J : Finset (Fin X.p), Disjoint J X.S0 → 1 ≤ J.card → J.card ≤ X.mbar →
    X.chi2 ω J ≤ (1 + 5 * P.dn n) * X.WJ ω J + P.om n

/-- **Lemma 2.2, remaining items** (for `t` in (2.1)): (E2′), (E3′) clause 2, (E4′). -/
structure Lem22 (t : ℝ) (ω : Ω) : Prop where
  E2a : 1 / 2 ≤ X.sy2 ω
  E2b : X.sy2 ω ≤ 2 * (P.ME + 1)
  E2c : 0 < X.b ω
  E2d : 2 * X.b ω ≤ P.bbar
  E3b : ∀ S : Finset (Fin X.p), X.S0 ⊆ S → S.card ≤ P.q n →
    0 < X.Q ω S ∧ X.nu / X.Q ω S ≤ (1 + P.eps3 n t) / 2
  E4a : ∀ S ∈ X.Omw, S.card ≤ X.s0 + P.j1 n t → X.Pe ω S ≤ P.CP * t
  E4b : ∀ S ∈ X.Omw, S.card ≤ X.s0 + P.j1 n t →
    |X.cr ω S| ≤ Real.sqrt (2 * P.Cx * t * X.Lk ω S)

lemma s0_le_s : X.s0 ≤ P.s := X.hS0

lemma mem_Omw {S : Finset (Fin X.p)} : S ∈ X.Omw ↔ S.card ≤ min X.mbar (capK n X.p) := by
  unfold Omw; simp

lemma card_le_mbar {S : Finset (Fin X.p)} (hS : S ∈ X.Omw) : S.card ≤ X.mbar :=
  le_trans (X.mem_Omw.mp hS) (min_le_left _ _)

/-- Every `S ∪ S₀` with `|S| ≤ m̄` lies in the window. -/
lemma card_union_le_q (hABC : P.CondABC n) {S : Finset (Fin X.p)} (hS : S.card ≤ X.mbar) :
    (S ∪ X.S0).card ≤ P.q n :=
  le_trans (Finset.card_union_le _ _)
    (le_trans (Nat.add_le_add_right hS _) (P.card_le_q hABC X.hmbar2 X.hS0))

/-- The radius bound used in (E5′) and §2.4: on (S), `‖𝖶‖² ≤ ϰ̄_n(2d + 3x_d) ≤ C_R² (log n)²`. -/
lemma Wbound_le (hABC : P.CondABC n) {d : ℕ} (hd : d ≤ P.q n) {t : ℝ} (ht1 : 1 ≤ t)
    (ht2 : t ≤ Real.log n ^ 2) :
    P.vkn n * (2 * d + 3 * X.xd d t) ≤ (P.CR * Real.log n) ^ 2 := by
  have hrad := P.radius_le hABC X.hpA X.hp2 hd (by linarith) ht2
  have hl := P.log_ge_8 hABC
  have hn1 : 1 ≤ n := by exact_mod_cast (show (1 : ℝ) ≤ n by have := P.n_ge hABC; linarith)
  have hlp := X.log_p_le hn1
  have hlp0 := X.log_p_pos
  have hvk := hABC.c_vk
  have hvk1 : 1 ≤ P.vk := P.hvk1
  have hx0 : 0 ≤ X.xd d t := (X.xd_pos d (by linarith)).le
  have hd0 : (0 : ℝ) ≤ d := Nat.cast_nonneg _
  -- `ϰ̄_n(2d + 3x) ≤ 2(2d + 3x) ≤ 16(2d + x)·(3/8)·… ≤ 16ϰ(2d + x)·3/2`; we use `2(2d + 3x) ≤ 6(2d + x)`
  -- and `6 ≤ 16ϰ`, then the radius arithmetic.
  unfold RedSetting.xd at hx0 ⊢
  have h1 : P.vkn n * (2 * d + 3 * ((d : ℝ) * (Real.log X.p + 1) + t)) ≤
      2 * (2 * d + 3 * ((d : ℝ) * (Real.log X.p + 1) + t)) :=
    mul_le_mul_of_nonneg_right hvk (by positivity)
  have h2 : 2 * (2 * (d : ℝ) + 3 * ((d : ℝ) * (Real.log X.p + 1) + t)) ≤
      16 * P.vk * (2 * d + ((d : ℝ) * (Real.log X.p + 1) + t)) := by
    have := mul_nonneg (sub_nonneg.mpr hvk1) (by positivity : (0 : ℝ) ≤ 2 * d + ((d : ℝ) * (Real.log X.p + 1) + t))
    nlinarith
  linarith

set_option maxHeartbeats 1600000 in
/-- Proof of Lemma 2.2, tier 1. -/
theorem lem2_2_tier1 (hABC : P.CondABC n) (I : P1DistInputs P n X) {t : ℝ} (ht1 : 1 ≤ t)
    (ht2 : t ≤ Real.log n ^ 2) {ω : Ω} (hg : X.good t ω) : X.Lem22T1 t ω := by
  have hn100 := P.n_ge hABC
  have hn0 : (0 : ℝ) < n := by linarith
  have hn1 : 1 ≤ n := by exact_mod_cast (show (1 : ℝ) ≤ n by linarith)
  have hl := P.log_ge_8 hABC
  have hK := P.hK
  have hp1 : 1 ≤ X.p := by have := X.hp2; omega
  have htn : t ≤ n := ht2.trans (P.logsq_le_n hABC)
  obtain ⟨hD, ⟨hN1a, hN1b⟩, hST, hSJ⟩ := hg
  have hE3 : X.E3 (P.dn n) ω := I.E3mono _ _ ω (P.deltaE3_le hn1 hp1 X.hpA ht2) hD
  have hdes := I.des (P.dn n) ω hABC.b_d hE3
  have hδ0 := P.dn_nonneg n
  have hδ8 := hABC.b_d
  have hδK := hABC.b_dK
  -- (E1′)
  set r := Real.sqrt (n * t) with hr
  have hr2 : r ^ 2 = n * t := Real.sq_sqrt (by positivity)
  have ht0 : (0 : ℝ) ≤ t := by linarith only [ht1]
  have hr1 : 1 ≤ r := by
    rw [hr]; apply P1D.le_sqrt_of_sq_le zero_le_one
    have hnt := mul_le_mul hn100 ht1 zero_le_one (by linarith only [hn100])
    linarith only [hnt]
  have htr : t ≤ r := by
    rw [hr]; apply P1D.le_sqrt_of_sq_le ht0
    have htt := mul_le_mul_of_nonneg_right htn ht0
    linarith only [htt]
  have hE1a : |X.e2 ω - ((n : ℝ) - 1)| ≤ 29 * P.K ^ 2 * r := by
    have hs : Real.sqrt (640 * P.K ^ 4 * n * t) ≤ 25.3 * P.K ^ 2 * r := by
      apply P1D.sqrt_le_of_le_sq (by positivity)
      rw [mul_pow, mul_pow, hr2]
      have hK4 : (0 : ℝ) ≤ P.K ^ 4 * (n * t) := by positivity
      linarith only [hK4]
    have he2 := I.e2_eq ω
    have hK2 : 1 ≤ P.K ^ 2 := one_le_pow₀ hK
    have e : X.e2 ω - ((n : ℝ) - 1) = (X.sE ω - n) - n * X.eb ω ^ 2 + 1 := by rw [he2]; ring
    rw [e]
    have hnb : 0 ≤ (n : ℝ) * X.eb ω ^ 2 := by positivity
    have h1 : 2 * P.K ^ 2 * t ≤ 2 * P.K ^ 2 * r :=
      mul_le_mul_of_nonneg_left htr (by positivity)
    have h2 : 1 ≤ P.K ^ 2 * r := by
      have hKr := mul_le_mul hK2 hr1 zero_le_one (by positivity)
      linarith only [hKr]
    rw [abs_le]
    constructor <;> linarith only [neg_abs_le (X.sE ω - n), le_abs_self (X.sE ω - n), hN1a, hs,
      hnb, hN1b, h1, h2]
  have hsq : Real.sqrt (t / n) * n = r := by
    rw [mul_comm, P1D.mul_sqrt_div hn0 (by linarith), hr, mul_comm]
  have hE1b : 29 * P.K ^ 2 * r ≤ ((n : ℝ) - 1) * P.eps1 n t := by
    unfold P1Par.eps1
    have hst : 0 ≤ Real.sqrt (t / n) := Real.sqrt_nonneg _
    have hK2 : 0 ≤ P.K ^ 2 := by positivity
    have h44 : 44 * Real.sqrt (t / n) ≤ 15 * r := by
      rw [← hsq]
      have h4 := mul_le_mul_of_nonneg_left (show (44 : ℝ) ≤ 15 * n by linarith only [hn100]) hst
      linarith only [h4]
    have h1 := mul_le_mul_of_nonneg_left h44 hK2
    have e : 44 * P.K ^ 2 * (Real.sqrt (t / n) * n) = 44 * P.K ^ 2 * r := by rw [hsq]
    linarith only [h1, e]
  have hE1c : X.eb ω ^ 2 ≤ 2 * P.K ^ 2 * t / n := by
    rw [le_div_iff₀ hn0]; linarith only [hN1b]
  -- (N2′)
  have hN2 : ∀ T : Finset (Fin X.p), 1 ≤ T.card → T.card ≤ P.q n →
      X.Pe ω T ≤ P.CN * (T.card * Real.log n + t) := by
    intro T hT1 hTq
    have hPR := hdes.PRT T hT1 hTq
    have hW := hST T hT1 hTq
    have hWnn := I.WT_nn ω T
    obtain ⟨a, ha⟩ : ∃ a, a = Real.sqrt (X.WT ω T) := ⟨_, rfl⟩
    obtain ⟨bb, hbb⟩ : ∃ bb, bb = P.dn n * Real.sqrt n * |X.eb ω| := ⟨_, rfl⟩
    rw [← ha, ← hbb] at hPR
    have ha2 : a ^ 2 = X.WT ω T := by rw [ha]; exact Real.sq_sqrt hWnn
    have hb2 : bb ^ 2 = P.dn n ^ 2 * (n * X.eb ω ^ 2) := by
      rw [hbb, mul_pow, mul_pow, Real.sq_sqrt hn0.le, sq_abs]; ring
    have hb2' : bb ^ 2 ≤ 2 * t := by
      rw [hb2]
      have hdK2 : P.dn n ^ 2 * P.K ^ 2 ≤ 1 := by
        rw [← mul_pow]
        exact pow_le_one₀ (mul_nonneg hδ0 (zero_le_one.trans hK)) hδK
      have h := mul_le_mul_of_nonneg_left hN1b (sq_nonneg (P.dn n))
      have h' := mul_le_mul_of_nonneg_right hdK2 ht0
      linarith only [h, h']
    have hab : (a + bb) ^ 2 ≤ 2 * X.WT ω T + 2 * bb ^ 2 := by
      linarith only [sq_nonneg (a - bb), ha2]
    have hvk2 := hABC.c_vk
    have hlp := X.log_p_le hn1
    have hlp0 := X.log_p_pos
    have hd0 : (0 : ℝ) ≤ T.card := Nat.cast_nonneg _
    have hx := X.xd_pos T.card (by linarith : (0 : ℝ) < t)
    have hW2 : X.WT ω T ≤ 2 * (2 * T.card + 3 * X.xd T.card t) :=
      hW.trans (mul_le_mul_of_nonneg_right hvk2 (by positivity))
    unfold xd at hW2
    have h15 : 1 + 5 * P.dn n ≤ 13 / 8 := by linarith
    have hP : X.Pe ω T ≤ 13 / 8 * (2 * X.WT ω T + 2 * bb ^ 2) :=
      hPR.trans (mul_le_mul h15 hab (sq_nonneg _) (by norm_num))
    have hu : (T.card : ℝ) ≤ T.card * Real.log n := le_mul_of_one_le_right hd0 (by linarith)
    have hv : (T.card : ℝ) * Real.log X.p ≤ P.A * (T.card * Real.log n) := by
      have hc := mul_le_mul_of_nonneg_left hlp hd0; linarith only [hc]
    have hAu : 0 ≤ P.A * (T.card * Real.log n) := by have := P.A_pos; positivity
    have hAt : 0 ≤ P.A * t := by have := P.A_pos; positivity
    unfold P1Par.CN p1_CN
    linarith only [hP, hW2, hb2', hu, hv, hAu, hAt, hd0, ht1]
  -- (E3′), clause 1
  have hE3a : ∀ S : Finset (Fin X.p), X.S0 ⊆ S → S.card ≤ P.q n →
      ((n : ℝ) - 1) * (1 - P.eps2 n t) ≤ X.Q ω S := by
    intro S hS hSq
    have hQ := I.Qsup ω S hS
    have hqt : 0 ≤ P.CN * ((P.q n : ℝ) * Real.log n + t) :=
      mul_nonneg P.CN_pos.le (add_nonneg (mul_nonneg (Nat.cast_nonneg _) (by linarith)) (by linarith))
    have hPe : X.Pe ω S ≤ P.CN * ((P.q n : ℝ) * Real.log n + t) := by
      rcases Nat.eq_zero_or_pos S.card with h0 | h0
      · rw [Finset.card_eq_zero.mp h0, I.Pe_empty]; exact hqt
      · refine (hN2 S h0 hSq).trans (mul_le_mul_of_nonneg_left ?_ P.CN_pos.le)
        have hSq' : (S.card : ℝ) ≤ P.q n := by exact_mod_cast hSq
        have hSL := mul_le_mul_of_nonneg_right hSq' (by linarith only [hl] : (0 : ℝ) ≤ Real.log n)
        linarith only [hSL]
    have he : ((n : ℝ) - 1) - 29 * P.K ^ 2 * r ≤ X.e2 ω := by
      have hlo := (abs_le.mp hE1a).1; linarith only [hlo]
    unfold P1Par.eps2
    have h15 : P.CN * ((P.q n : ℝ) * Real.log n + t) ≤
        ((n : ℝ) - 1) * (1.5 * P.CN * ((P.q n : ℝ) * Real.log n + t) / n) := by
      rw [mul_div_assoc', le_div_iff₀ hn0]
      linarith only [mul_nonneg hqt (show (0 : ℝ) ≤ 0.5 * n - 1.5 by linarith only [hn100])]
    linarith only [hQ, hPe, he, hE1b, h15]
  -- (E5′)
  have hE5 : ∀ J : Finset (Fin X.p), Disjoint J X.S0 → 1 ≤ J.card → J.card ≤ X.mbar →
      X.chi2 ω J ≤ (1 + 5 * P.dn n) * X.WJ ω J + P.om n := by
    intro J hJd hJ1 hJm
    have hJq : (X.S0 ∪ J).card ≤ P.q n := by
      rw [Finset.union_comm]; exact X.card_union_le_q hABC hJm
    have hmq : X.mbar ≤ P.q n := le_trans (Nat.le_add_right _ _) (P.card_le_q hABC X.hmbar2 X.hS0)
    have hPR := hdes.PRJ J hJd hJ1 hJq
    have hCRl : 0 ≤ P.CR * Real.log n := by have := P.CR_pos; positivity
    have hWJ : X.WJ ω J ≤ (P.CR * Real.log n) ^ 2 :=
      (hSJ J hJd hJ1 hJm).trans (X.Wbound_le hABC (le_trans hJm hmq) ht1 ht2)
    have ha_le : Real.sqrt (X.WJ ω J) ≤ P.CR * Real.log n := P1D.sqrt_le_of_le_sq hCRl hWJ
    have hS0W : Real.sqrt (X.WT ω X.S0) ≤ P.CR * Real.log n := by
      rcases Nat.eq_zero_or_pos X.S0.card with h0 | h0
      · rw [Finset.card_eq_zero.mp h0, I.WT_empty, Real.sqrt_zero]; exact hCRl
      · have hs0q : X.S0.card ≤ P.q n :=
          le_trans (X.hS0) (le_trans X.hmbar1 hmq)
        exact P1D.sqrt_le_of_le_sq hCRl ((hST X.S0 h0 hs0q).trans
          (X.Wbound_le hABC hs0q ht1 ht2))
    have heb : Real.sqrt n * |X.eb ω| ≤ P.K * Real.sqrt (2 * t) := by
      have h1 : Real.sqrt n * |X.eb ω| = Real.sqrt (n * X.eb ω ^ 2) := by
        rw [Real.sqrt_mul hn0.le, Real.sqrt_sq_eq_abs]
      have h2 : Real.sqrt (2 * P.K ^ 2 * t) = P.K * Real.sqrt (2 * t) := by
        rw [show 2 * P.K ^ 2 * t = P.K ^ 2 * (2 * t) by ring, Real.sqrt_mul (by positivity),
          Real.sqrt_sq (by linarith)]
      rw [h1, ← h2]; exact Real.sqrt_le_sqrt hN1b
    have h2t : Real.sqrt (2 * t) ≤ 1.5 * Real.log n := by
      apply P1D.sqrt_le_of_le_sq (by linarith only [hl])
      linarith only [ht2, sq_nonneg (Real.log n)]
    have hext : 3 * P.dn n * Real.sqrt (X.WT ω X.S0) + 2 * P.dn n * Real.sqrt n * |X.eb ω| ≤ P.Dn n := by
      unfold P1Par.Dn
      have h1 := mul_le_mul_of_nonneg_left hS0W (by positivity : (0 : ℝ) ≤ 3 * P.dn n)
      have h2 : 2 * P.dn n * Real.sqrt n * |X.eb ω| ≤ 2 * P.dn n * (P.K * (1.5 * Real.log n)) := by
        have := mul_le_mul_of_nonneg_left (heb.trans (mul_le_mul_of_nonneg_left h2t P.K_pos.le))
          (by positivity : (0 : ℝ) ≤ 2 * P.dn n)
        linarith only [this]
      linarith only [h1, h2]
    obtain ⟨a, ha⟩ : ∃ a, a = Real.sqrt (X.WJ ω J) := ⟨_, rfl⟩
    obtain ⟨D, hD⟩ : ∃ D, D = P.Dn n := ⟨_, rfl⟩
    rw [← ha] at hPR
    rw [← ha] at ha_le
    rw [← hD] at hext
    have ha0 : 0 ≤ a := by rw [ha]; exact Real.sqrt_nonneg _
    have hD0 : 0 ≤ D := by
      rw [hD]; unfold P1Par.Dn; have := P.CR_pos; have := P.K_pos
      exact mul_nonneg (mul_nonneg hδ0 (by positivity)) (by linarith)
    have hsum : (a + 3 * P.dn n * Real.sqrt (X.WT ω X.S0) + 2 * P.dn n * Real.sqrt n * |X.eb ω|) ≤
        a + D := by linarith only [hext]
    have hnn : 0 ≤ a + 3 * P.dn n * Real.sqrt (X.WT ω X.S0) + 2 * P.dn n * Real.sqrt n * |X.eb ω| := by
      positivity
    have hsq' : (a + 3 * P.dn n * Real.sqrt (X.WT ω X.S0) + 2 * P.dn n * Real.sqrt n * |X.eb ω|) ^ 2 ≤
        (a + D) ^ 2 := pow_le_pow_left₀ hnn hsum 2
    have ha2 : a ^ 2 = X.WJ ω J := by rw [ha]; exact Real.sq_sqrt (I.WJ_nn ω J)
    have h15 : 1 + 5 * P.dn n ≤ 2 := by linarith
    have h150 : 0 ≤ 1 + 5 * P.dn n := by linarith
    have hom : P.om n = 2 * (2 * P.CR * Real.log n * D + D ^ 2) := by subst hD; rfl
    have hX : 0 ≤ 2 * a * D + D ^ 2 := by positivity
    have h1 := mul_le_mul_of_nonneg_right ha_le hD0
    have h2 := mul_le_mul_of_nonneg_right h15 hX
    calc X.chi2 ω J ≤ (1 + 5 * P.dn n) *
          (a + 3 * P.dn n * Real.sqrt (X.WT ω X.S0) + 2 * P.dn n * Real.sqrt n * |X.eb ω|) ^ 2 := hPR
      _ ≤ (1 + 5 * P.dn n) * (a + D) ^ 2 := mul_le_mul_of_nonneg_left hsq' h150
      _ = (1 + 5 * P.dn n) * X.WJ ω J + (1 + 5 * P.dn n) * (2 * a * D + D ^ 2) := by
          rw [← ha2]; ring
      _ ≤ (1 + 5 * P.dn n) * X.WJ ω J + P.om n := by rw [hom]; linarith only [h1, h2]
  have hS0 : X.S0 ∈ X.Omw := by
    rw [X.mem_Omw]
    refine le_min (le_trans X.hS0 X.hmbar1) ?_
    unfold capK
    refine le_min ?_ ?_
    · calc X.S0.card ≤ (Finset.univ : Finset (Fin X.p)).card := Finset.card_le_univ _
        _ = X.p := by rw [Finset.card_univ, Fintype.card_fin]
    · rw [Nat.le_div_iff_mul_le (by norm_num)]
      have := hABC.a_2s; have := X.hS0; omega
  exact ⟨hE3, hdes, hS0, hE1a, hE1b, hE1c, hN2, I.N3 ω, hE3a, hE5⟩

include X in
/-- Consequences of (2.1): `t ≥ 16 log n`, `s log n ≤ t`, `(s + 1) log n ≤ 2t`. -/
lemma t_facts (hABC : P.CondABC n) {t : ℝ} (ht0 : P.M0s * Real.log n ≤ t) :
    16 * Real.log n ≤ t ∧ (P.s : ℝ) * Real.log n ≤ t ∧ ((P.s : ℝ) + 1) * Real.log n ≤ 2 * t ∧
      1 ≤ t := by
  have hl := P.log_ge_8 hABC
  have hM := P.M0s_ge
  have hA := P.A_pos
  have h1 : 16 * Real.log n ≤ t := le_trans (mul_le_mul_of_nonneg_right hM.1 (by linarith)) ht0
  have h2 : (P.s : ℝ) * Real.log n ≤ t := by
    have : (P.s : ℝ) ≤ (P.A + 1) * P.s := by
      have := Nat.cast_nonneg (α := ℝ) P.s; nlinarith
    exact le_trans (mul_le_mul_of_nonneg_right (this.trans hM.2.1) (by linarith)) ht0
  exact ⟨h1, h2, by nlinarith, by nlinarith⟩

/-- `|S| log n ≤ C_d t` for `|S| ≤ d_t = s₀ + j₁` (§2.2, used in (E4′), §2.5, §2.6). -/
lemma card_log_le (hABC : P.CondABC n) {t : ℝ} (ht0 : P.M0s * Real.log n ≤ t) {S : Finset (Fin X.p)}
    (hS : S.card ≤ X.s0 + P.j1 n t) : (S.card : ℝ) * Real.log n ≤ P.Cd * t := by
  obtain ⟨h16, hst, hs1, ht1⟩ := X.t_facts hABC ht0
  have hl := P.log_ge_8 hABC
  have hj : (P.j1 n t : ℝ) < P.Cj * t / Real.log n + 1 :=
    Nat.ceil_lt_add_one (div_nonneg (mul_nonneg P.Cj_pos.le (by linarith)) (by linarith))
  have hs0 : (X.s0 : ℝ) ≤ P.s := by exact_mod_cast X.hS0
  have hS' : (S.card : ℝ) ≤ X.s0 + P.j1 n t := by exact_mod_cast hS
  have hjl : (P.j1 n t : ℝ) * Real.log n ≤ P.Cj * t + Real.log n := by
    have := mul_le_mul_of_nonneg_right hj.le (by linarith : (0 : ℝ) ≤ Real.log n)
    rw [add_mul, div_mul_cancel₀ _ (by linarith)] at this
    linarith
  rw [P.Cd_eq]
  have := mul_le_mul_of_nonneg_right hS' (by linarith : (0 : ℝ) ≤ Real.log n)
  nlinarith

set_option maxHeartbeats 1600000 in
/-- Proof of Lemma 2.2, remaining items, for `t` in (2.1). -/
theorem lem2_2 (hABC : P.CondABC n) (I : P1DistInputs P n X) {t : ℝ}
    (ht0 : P.M0s * Real.log n ≤ t) (ht2 : t ≤ Real.log n ^ 2) (hDEF : P.CondDEF n t) {ω : Ω}
    (hg : X.good t ω) : X.Lem22 t ω := by
  obtain ⟨h16, hst, hs1, ht1⟩ := X.t_facts hABC ht0
  have T1 := X.lem2_2_tier1 hABC I ht1 ht2 hg
  have hn100 := P.n_ge hABC
  have hn0 : (0 : ℝ) < n := by linarith
  have hN : (0 : ℝ) < (n : ℝ) - 1 := by linarith
  have hl := P.log_ge_8 hABC
  have hCN := P.CN_pos
  have hs0 : (X.s0 : ℝ) ≤ P.s := by exact_mod_cast X.hS0
  have hs0l : (X.s0 : ℝ) * Real.log n ≤ t :=
    le_trans (mul_le_mul_of_nonneg_right hs0 (by linarith)) hst
  have hmq : X.mbar ≤ P.q n := le_trans (Nat.le_add_right _ _) (P.card_le_q hABC X.hmbar2 X.hS0)
  -- `‖P_T e‖² ≤ C_N(|T| log n + t)` also for `T = ∅`
  have hN2' : ∀ T : Finset (Fin X.p), T.card ≤ P.q n → X.Pe ω T ≤ P.CN * (T.card * Real.log n + t) := by
    intro T hT
    rcases Nat.eq_zero_or_pos T.card with h0 | h0
    · rw [Finset.card_eq_zero.mp h0, I.Pe_empty]
      simp only [Finset.card_empty, Nat.cast_zero, zero_mul, zero_add]
      exact mul_nonneg hCN.le (by linarith)
    · exact T1.N2 T h0 hT
  have hd1 : ((n : ℝ) - 1) * P.eps1 n t + 6 * P.CN * t ≤ ((n : ℝ) - 1) / 2 := by
    have := mul_le_mul_of_nonneg_left hDEF.d1 hN.le
    rw [mul_add, mul_div_cancel₀ _ hN.ne'] at this
    linarith
  have hε1 : 0 ≤ P.eps1 n t := by unfold P1Par.eps1; positivity
  -- (E2′)
  have hdes := T1.E0_des
  have hE := hdes.E
  have hsy := I.sy2_eq ω
  have hcr0 := T1.N3 ∅
  rw [Finset.empty_union, I.Lk_empty] at hcr0
  have hPS0 : X.Pe ω X.S0 ≤ 2 * P.CN * t := by
    have h := hN2' X.S0 (le_trans X.hS0 (le_trans X.hmbar1 hmq))
    have hcL : (X.S0.card : ℝ) * Real.log n ≤ t := hs0l
    linarith only [h, mul_le_mul_of_nonneg_left hcL hCN.le]
  obtain ⟨m, hm⟩ : ∃ m, m = Real.sqrt (X.mu2 ω) := ⟨_, rfl⟩
  obtain ⟨r, hr⟩ : ∃ r, r = Real.sqrt (X.Pe ω X.S0) := ⟨_, rfl⟩
  rw [← hm, ← hr] at hcr0
  have hm2 : m ^ 2 = X.mu2 ω := by rw [hm]; exact Real.sq_sqrt (I.mu2_nn ω)
  have hr2 : r ^ 2 = X.Pe ω X.S0 := by rw [hr]; exact Real.sq_sqrt (I.Pe_nn ω _)
  have hm0 : 0 ≤ m := by rw [hm]; exact Real.sqrt_nonneg _
  have hr0 : 0 ≤ r := by rw [hr]; exact Real.sqrt_nonneg _
  have he2lo : ((n : ℝ) - 1) - ((n : ℝ) - 1) * P.eps1 n t ≤ X.e2 ω := by
    have := (abs_le.mp T1.E1a).1; linarith [T1.E1b]
  have he2hi : X.e2 ω ≤ ((n : ℝ) - 1) + ((n : ℝ) - 1) * P.eps1 n t := by
    have := (abs_le.mp T1.E1a).2; linarith [T1.E1b]
  have hcrl := (abs_le.mp hcr0)
  have hE2a : 1 / 2 ≤ X.sy2 ω := by
    have h1 : ((n : ℝ) - 1) / 2 ≤ ((n : ℝ) - 1) * X.sy2 ω := by
      rw [hsy]
      linarith only [sq_nonneg (m - r), hcrl.1, hm2, hr2, hPS0, he2lo, hd1,
        mul_nonneg hCN.le (by linarith only [ht1] : (0 : ℝ) ≤ t)]
    exact le_of_mul_le_mul_left (by linarith : ((n : ℝ) - 1) * (1 / 2) ≤ ((n : ℝ) - 1) * X.sy2 ω) hN
  have hE2b : X.sy2 ω ≤ 2 * (P.ME + 1) := by
    have hME := P.ME_pos
    have h1 : ((n : ℝ) - 1) * X.sy2 ω ≤ ((n : ℝ) - 1) * (2 * (P.ME + 1)) := by
      rw [hsy]
      have h2 : 2 * (r * m) ≤ m ^ 2 / 3 + 3 * r ^ 2 := by
        linarith only [sq_nonneg (m - 3 * r)]
      have h3 : (4 / 3) * (n * P.ME) ≤ 2 * P.ME * ((n : ℝ) - 1) := by
        linarith only [mul_nonneg hME.le (show (0 : ℝ) ≤ 2 / 3 * n - 2 by linarith only [hn100])]
      linarith only [hcrl.2, h2, hm2, hr2, hPS0, hE, he2hi, hd1, h3, hN]
    exact le_of_mul_le_mul_left h1 hN
  have hb0 : (b0 : ℝ) = 0.01 := rfl
  have hE2c : 0 < X.b ω := by
    unfold RedSetting.b; rw [hb0]; linarith
  have hE2d : 2 * X.b ω ≤ P.bbar := by
    unfold RedSetting.b; rw [hb0, P.bbar_eq]; linarith
  -- (E3′), clause 2
  have hE3b : ∀ S : Finset (Fin X.p), X.S0 ⊆ S → S.card ≤ P.q n →
      0 < X.Q ω S ∧ X.nu / X.Q ω S ≤ (1 + P.eps3 n t) / 2 := by
    intro S hS hSq
    have hQ := T1.E3a S hS hSq
    have hd2 := hDEF.d2
    have hpos : 0 < ((n : ℝ) - 1) * (1 - P.eps2 n t) := mul_pos hN (by linarith)
    have hQ0 : 0 < X.Q ω S := lt_of_lt_of_le hpos hQ
    refine ⟨hQ0, ?_⟩
    have hnu : X.nu = ((n : ℝ) + 0.02) / 2 := by
      unfold RedSetting.nu nuPost a0; linarith
    have hnu0 : 0 ≤ X.nu := by rw [hnu]; positivity
    calc X.nu / X.Q ω S ≤ X.nu / (((n : ℝ) - 1) * (1 - P.eps2 n t)) :=
          div_le_div_of_nonneg_left hnu0 hpos hQ
      _ = (1 + P.eps3 n t) / 2 := by
          unfold P1Par.eps3; rw [hnu]; ring
  -- (E4′)
  have hE4a : ∀ S ∈ X.Omw, S.card ≤ X.s0 + P.j1 n t → X.Pe ω S ≤ P.CP * t := by
    intro S hS hSd
    have hc := X.card_log_le hABC ht0 hSd
    have h := hN2' S (le_trans (X.card_le_mbar hS) hmq)
    rw [P.CP_eq]
    linarith only [h, mul_le_mul_of_nonneg_left hc hCN.le]
  have hE4b : ∀ S ∈ X.Omw, S.card ≤ X.s0 + P.j1 n t →
      |X.cr ω S| ≤ Real.sqrt (2 * P.Cx * t * X.Lk ω S) := by
    intro S hS hSd
    have hc := X.card_log_le hABC ht0 hSd
    have hU := X.card_union_le_q hABC (X.card_le_mbar hS)
    have h := hN2' (S ∪ X.S0) hU
    have hcu : ((S ∪ X.S0).card : ℝ) ≤ S.card + X.s0 := by exact_mod_cast Finset.card_union_le _ _
    have hPe : X.Pe ω (S ∪ X.S0) ≤ 2 * P.Cx * t := by
      have e : 2 * P.Cx * t = P.CN * P.Cd * t + 2 * P.CN * t := by rw [P.Cx_eq]; ring
      rw [e]
      have hcu' := mul_le_mul_of_nonneg_right hcu (by linarith only [hl] : (0 : ℝ) ≤ Real.log n)
      have h4 : ((S ∪ X.S0).card : ℝ) * Real.log n ≤ P.Cd * t + t := by
        linarith only [hcu', hc, hs0l]
      linarith only [h, mul_le_mul_of_nonneg_left h4 hCN.le]
    calc |X.cr ω S| ≤ Real.sqrt (X.Pe ω (S ∪ X.S0)) * Real.sqrt (X.Lk ω S) := T1.N3 S
      _ ≤ Real.sqrt (2 * P.Cx * t) * Real.sqrt (X.Lk ω S) :=
          mul_le_mul_of_nonneg_right (Real.sqrt_le_sqrt hPe) (Real.sqrt_nonneg _)
      _ = Real.sqrt (2 * P.Cx * t * X.Lk ω S) :=
          (Real.sqrt_mul (mul_nonneg (mul_nonneg zero_le_two P.Cx_pos.le)
            (le_trans (mul_nonneg (by linarith only [P.M0s_ge_16]) (by linarith only [hl])) ht0)) _).symm
  exact ⟨hE2a, hE2b, hE2c, hE2d, hE3b, hE4a, hE4b⟩

/-! ## §2.4 Sizes in `(d_t, m̄]`: a fractional moment without Gaussianity -/

/-- `(2p)^{s₀} (n+1)^{s₀/2}`, the constant of (D11). -/
def K11 : ℝ := Real.exp (X.s0 * Real.log (2 * X.p) + X.s0 / 2 * Real.log ((n : ℝ) + 1))
/-- `A_n = 1 + 2^{s₀} (2p)^{s₀} (n+1)^{s₀/2}` (§2.4, Step 4). -/
def An : ℝ := 1 + 2 ^ X.s0 * X.K11
/-- `V = ∑_{J : j₁ < |J| ≤ m̄} BF_J`. -/
def V (ω : Ω) (j1 : ℕ) : ℝ := ∑ J ∈ X.Jbig j1, X.BF ω J

lemma K11_pos : 0 < X.K11 := Real.exp_pos _
lemma An_ge_one : 1 ≤ X.An := by
  unfold An; have := X.K11_pos; have : (0 : ℝ) < 2 ^ X.s0 := by positivity
  nlinarith

lemma ell_pos (I : P1DistInputs P n X) {ω : Ω} (hb : 0 < X.b ω) (S : Finset (Fin X.p)) :
    0 < X.ell ω S := by
  have hD : 0 < X.Dd ω S := by linarith [I.D2a ω S]
  have hQ : 0 < 2 * X.b ω + X.Q ω S := by linarith [I.Q_nn ω S]
  exact mul_pos (mul_pos (I.w_pos _) (Real.rpow_pos_of_pos hD _)) (Real.rpow_pos_of_pos hQ _)

lemma log_ell (I : P1DistInputs P n X) {ω : Ω} (hb : 0 < X.b ω) (S : Finset (Fin X.p)) :
    Real.log (X.ell ω S) = Real.log (X.w S.card) - 1 / 2 * Real.log (X.Dd ω S) -
      X.nu * Real.log (2 * X.b ω + X.Q ω S) := by
  have hD : 0 < X.Dd ω S := by linarith [I.D2a ω S]
  have hQ : 0 < 2 * X.b ω + X.Q ω S := by linarith [I.Q_nn ω S]
  have hw := I.w_pos S.card
  unfold ell
  rw [Real.log_mul (mul_pos hw (Real.rpow_pos_of_pos hD _)).ne' (Real.rpow_pos_of_pos hQ _).ne',
    Real.log_mul hw.ne' (Real.rpow_pos_of_pos hD _).ne', Real.log_rpow hD, Real.log_rpow hQ]
  ring

lemma nu_eq : X.nu = ((n : ℝ) + 0.02) / 2 := by unfold nu nuPost a0; linarith

/-- **(D11)** (proved here from (D1)–(D3)): `ℓ(S) ≤ (2p)^{s₀}(n+1)^{s₀/2} ℓ(S ∪ S₀)`. -/
theorem D11 (I : P1DistInputs P n X) {ω : Ω} (hb : 0 < X.b ω) (S : Finset (Fin X.p)) :
    X.ell ω S ≤ X.K11 * X.ell ω (S ∪ X.S0) := by
  have h1 := X.ell_pos I hb S
  have h2 := X.ell_pos I hb (S ∪ X.S0)
  rw [← Real.exp_log h1, ← Real.exp_log h2, K11, ← Real.exp_add]
  apply Real.exp_le_exp.mpr
  rw [X.log_ell I hb, X.log_ell I hb]
  set k := S.card
  set k' := (S ∪ X.S0).card
  have hkk : k ≤ k' := Finset.card_le_card Finset.subset_union_left
  have hk's : k' - k ≤ X.s0 := by
    have := Finset.card_union_le S X.S0; unfold s0; omega
  have hk'p : k' ≤ X.p := by
    calc k' ≤ (Finset.univ : Finset (Fin X.p)).card := Finset.card_le_univ _
      _ = X.p := by rw [Finset.card_univ, Fintype.card_fin]
  have hp2 : (1 : ℝ) ≤ 2 * X.p := by have := X.hp2; exact_mod_cast (by omega : 1 ≤ 2 * X.p)
  have hl2p : 0 ≤ Real.log (2 * X.p) := Real.log_nonneg hp2
  have hln1 : 0 ≤ Real.log ((n : ℝ) + 1) := Real.log_nonneg (by linarith [Nat.cast_nonneg (α := ℝ) n])
  -- the prior factor
  have hw : Real.log (X.w k) - Real.log (X.w k') ≤ ((k' - k : ℕ) : ℝ) * Real.log (2 * X.p) := by
    rcases Nat.eq_or_lt_of_le hkk with he | hlt
    · rw [he]; simp
    · have h := I.D3a k k' hlt hk'p
      have hwk := I.w_pos k; have hwk' := I.w_pos k'
      rw [← Real.log_div hwk.ne' hwk'.ne', ← Real.log_pow]
      exact Real.log_le_log (div_pos hwk hwk') h
  -- the determinant factor
  have hD : Real.log (X.Dd ω (S ∪ X.S0)) - Real.log (X.Dd ω S) ≤
      ((k' - k : ℕ) : ℝ) * Real.log ((n : ℝ) + 1) := by
    have hD1 : 0 < X.Dd ω S := by linarith [I.D2a ω S]
    have hD2 : 0 < X.Dd ω (S ∪ X.S0) := by linarith [I.D2a ω (S ∪ X.S0)]
    have h := I.D2c ω S (S ∪ X.S0) Finset.subset_union_left
    rw [← Real.log_div hD2.ne' hD1.ne', ← Real.log_pow]
    exact Real.log_le_log (div_pos hD2 hD1) h
  -- the residual factor
  have hQ : X.Q ω (S ∪ X.S0) ≤ X.Q ω S := I.Qmono ω S _ Finset.subset_union_left
  have hQl : Real.log (2 * X.b ω + X.Q ω (S ∪ X.S0)) ≤ Real.log (2 * X.b ω + X.Q ω S) :=
    Real.log_le_log (by linarith [I.Q_nn ω (S ∪ X.S0)]) (by linarith)
  have hnu : 0 ≤ X.nu := by rw [X.nu_eq]; positivity
  have hks : ((k' - k : ℕ) : ℝ) ≤ X.s0 := by exact_mod_cast hk's
  have e1 := mul_le_mul_of_nonneg_right hks hl2p
  have e2 := mul_le_mul_of_nonneg_right hks hln1
  have e3 := mul_le_mul_of_nonneg_left hQl hnu
  nlinarith

/-- `BF_J = ℓ(S₀ ∪ J)/ℓ(S₀) > 0`. -/
lemma BF_pos (I : P1DistInputs P n X) {ω : Ω} (hb : 0 < X.b ω) (J : Finset (Fin X.p)) :
    0 < X.BF ω J := div_pos (X.ell_pos I hb _) (X.ell_pos I hb _)

set_option maxHeartbeats 1600000 in
/-- **§2.4, Steps 1–2 (pointwise, on `ℰ_t`)**, in logarithmic form:
`λ log BF_J ≤ λ log(w(s₀+j)/w(s₀)) - (j/2) log c_D - λ(j/2) log n + ρ_w + λ₂‖𝖶_J‖²/2`. -/
theorem step12 (hABC : P.CondABC n) (I : P1DistInputs P n X) {t : ℝ}
    (ht0 : P.M0s * Real.log n ≤ t) (ht2 : t ≤ Real.log n ^ 2) (hDEF : P.CondDEF n t) {ω : Ω}
    (hg : X.good t ω) {J : Finset (Fin X.p)} (hJd : Disjoint J X.S0) (hJ1 : 1 ≤ J.card)
    (hJm : J.card ≤ X.mbar) :
    P.lam * Real.log (X.BF ω J) ≤ P.lam * Real.log (X.w (X.s0 + J.card) / X.w X.s0) -
      (J.card : ℝ) / 2 * Real.log P.cD - P.lam * ((J.card : ℝ) / 2) * Real.log n + P.rhow +
      P.lam2 n t * X.WJ ω J / 2 := by
  obtain ⟨h16, hst, hs1, ht1⟩ := X.t_facts hABC ht0
  have T1 := X.lem2_2_tier1 hABC I ht1 ht2 hg
  have T2 := X.lem2_2 hABC I ht0 ht2 hDEF hg
  have hb := T2.E2c
  have hn100 := P.n_ge hABC
  have hn0 : (0 : ℝ) < n := by linarith
  set j := J.card with hj
  have hcard : (X.S0 ∪ J).card = X.s0 + j := Finset.card_union_of_disjoint hJd.symm
  have hJq : (X.S0 ∪ J).card ≤ P.q n := by
    rw [Finset.union_comm]; exact X.card_union_le_q hABC hJm
  -- the three factors of `BF_J`
  have hBF : Real.log (X.BF ω J) = (Real.log (X.w (X.s0 + j)) - Real.log (X.w X.s0)) -
      1 / 2 * (Real.log (X.Dd ω (X.S0 ∪ J)) - Real.log (X.Dd ω X.S0)) +
      X.nu * (Real.log (2 * X.b ω + X.Q ω X.S0) - Real.log (2 * X.b ω + X.Q ω (X.S0 ∪ J))) := by
    unfold BF
    rw [Real.log_div (X.ell_pos I hb _).ne' (X.ell_pos I hb _).ne', X.log_ell I hb, X.log_ell I hb,
      hcard]
    unfold s0; ring
  have hwr : Real.log (X.w (X.s0 + j)) - Real.log (X.w X.s0) = Real.log (X.w (X.s0 + j) / X.w X.s0) :=
    (Real.log_div (I.w_pos _).ne' (I.w_pos _).ne').symm
  -- (DG)
  have hcD := P.cD_pos
  have hDG : (j : ℝ) * Real.log (P.cD * ((n : ℝ) + 1)) ≤
      Real.log (X.Dd ω (X.S0 ∪ J)) - Real.log (X.Dd ω X.S0) := by
    have h := T1.E0_des.DG X.S0 J hJd.symm hJq
    have hD1 : 0 < X.Dd ω X.S0 := by linarith [I.D2a ω X.S0]
    have hD2 : 0 < X.Dd ω (X.S0 ∪ J) := by linarith [I.D2a ω (X.S0 ∪ J)]
    rw [← Real.log_div hD2.ne' hD1.ne', ← Real.log_pow]
    exact Real.log_le_log (by positivity) h
  -- the residual factor, via (D10), (E2′), (E3′), (E5′)
  have hQJ := T2.E3b (X.S0 ∪ J) Finset.subset_union_left hJq
  have hQ0J : X.Q ω (X.S0 ∪ J) ≤ X.Q ω X.S0 := I.Qmono ω _ _ Finset.subset_union_left
  have hD10 := T1.E0_des.D10 J hJd hJq
  have hchi := I.chi2_nn ω J
  have hρ : X.Q ω X.S0 - X.Q ω (X.S0 ∪ J) ≤ X.chi2 ω J + P.rhow := by
    have hg0 := P.g0_pos
    have hsy := T2.E2b
    have hsy0 : 0 ≤ X.sy2 ω := by linarith [T2.E2a]
    have hfrac : (n : ℝ) / ((n : ℝ) + 1) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
    have hfrac0 : 0 ≤ (n : ℝ) / ((n : ℝ) + 1) := by positivity
    have h2 : ((n : ℝ) - 1) * X.sy2 ω / (((n : ℝ) + 1) * P.g0) ≤ P.rhow := by
      rw [P.rhow_eq, div_le_div_iff₀ (by positivity) hg0]
      have : ((n : ℝ) - 1) * X.sy2 ω ≤ ((n : ℝ) + 1) * (2 * (P.ME + 1)) := by
        have hs1 := mul_le_mul_of_nonneg_left hsy (by linarith only [hn100] : (0 : ℝ) ≤ (n : ℝ) - 1)
        linarith only [hs1, P.ME_pos]
      linarith only [mul_le_mul_of_nonneg_right this hg0.le]
    have h3 : 0 ≤ X.chi2 ω J + ((n : ℝ) - 1) * X.sy2 ω / (((n : ℝ) + 1) * P.g0) := by
      have : 0 ≤ ((n : ℝ) - 1) * X.sy2 ω / (((n : ℝ) + 1) * P.g0) := by
        apply div_nonneg (mul_nonneg (by linarith) hsy0) (by positivity)
      linarith
    calc X.Q ω X.S0 - X.Q ω (X.S0 ∪ J) ≤ (n : ℝ) / ((n : ℝ) + 1) *
          (X.chi2 ω J + ((n : ℝ) - 1) * X.sy2 ω / (((n : ℝ) + 1) * P.g0)) := hD10
      _ ≤ 1 * (X.chi2 ω J + ((n : ℝ) - 1) * X.sy2 ω / (((n : ℝ) + 1) * P.g0)) :=
          mul_le_mul_of_nonneg_right hfrac h3
      _ ≤ X.chi2 ω J + P.rhow := by linarith
  have hE5 := T1.E5 J hJd hJ1 hJm
  have hb0 := hb.le
  have hQ0pos : 0 < X.Q ω (X.S0 ∪ J) := hQJ.1
  have hlogQ : X.nu * (Real.log (2 * X.b ω + X.Q ω X.S0) - Real.log (2 * X.b ω + X.Q ω (X.S0 ∪ J))) ≤
      (1 + P.eps3 n t) / 2 * ((1 + 5 * P.dn n) * X.WJ ω J + P.om n + P.rhow) := by
    have hpos1 : 0 < 2 * X.b ω + X.Q ω (X.S0 ∪ J) := by linarith
    have hpos0 : 0 < 2 * X.b ω + X.Q ω X.S0 := by linarith
    rw [← Real.log_div hpos0.ne' hpos1.ne']
    have hl := Real.log_le_sub_one_of_pos (div_pos hpos0 hpos1)
    have he : (2 * X.b ω + X.Q ω X.S0) / (2 * X.b ω + X.Q ω (X.S0 ∪ J)) - 1 =
        (X.Q ω X.S0 - X.Q ω (X.S0 ∪ J)) / (2 * X.b ω + X.Q ω (X.S0 ∪ J)) := by
      field_simp <;> ring
    have hd0 : 0 ≤ X.Q ω X.S0 - X.Q ω (X.S0 ∪ J) := by linarith
    have hfr : (X.Q ω X.S0 - X.Q ω (X.S0 ∪ J)) / (2 * X.b ω + X.Q ω (X.S0 ∪ J)) ≤
        (X.Q ω X.S0 - X.Q ω (X.S0 ∪ J)) / X.Q ω (X.S0 ∪ J) :=
      div_le_div_of_nonneg_left hd0 hQ0pos (by linarith)
    have hnu0 : 0 ≤ X.nu := by rw [X.nu_eq]; positivity
    have hstep : X.nu * ((X.Q ω X.S0 - X.Q ω (X.S0 ∪ J)) / X.Q ω (X.S0 ∪ J)) ≤
        (1 + P.eps3 n t) / 2 * (X.Q ω X.S0 - X.Q ω (X.S0 ∪ J)) := by
      have e : X.nu * ((X.Q ω X.S0 - X.Q ω (X.S0 ∪ J)) / X.Q ω (X.S0 ∪ J)) =
          (X.nu / X.Q ω (X.S0 ∪ J)) * (X.Q ω X.S0 - X.Q ω (X.S0 ∪ J)) := by ring
      rw [e]; exact mul_le_mul_of_nonneg_right hQJ.2 hd0
    have he3 : 0 ≤ (1 + P.eps3 n t) / 2 :=
      div_nonneg (P.one_add_eps3_pos (by linarith) hDEF.d2).le (by norm_num)
    calc X.nu * Real.log ((2 * X.b ω + X.Q ω X.S0) / (2 * X.b ω + X.Q ω (X.S0 ∪ J)))
        ≤ X.nu * ((X.Q ω X.S0 - X.Q ω (X.S0 ∪ J)) / X.Q ω (X.S0 ∪ J)) := by
          apply mul_le_mul_of_nonneg_left _ hnu0; rw [← he] at hfr; linarith
      _ ≤ (1 + P.eps3 n t) / 2 * (X.Q ω X.S0 - X.Q ω (X.S0 ∪ J)) := hstep
      _ ≤ (1 + P.eps3 n t) / 2 * ((1 + 5 * P.dn n) * X.WJ ω J + P.om n + P.rhow) := by
          apply mul_le_mul_of_nonneg_left _ he3; linarith
  -- assemble, multiply by `λ`
  have hlam := P.lam_pos
  have hlam1 := P.lam_le_one
  have hcD1 : Real.log P.cD < 0 := Real.log_neg hcD P.cD_lt_one
  have hlogn1 : Real.log n ≤ Real.log ((n : ℝ) + 1) := Real.log_le_log hn0 (by linarith)
  have hlogsplit : Real.log (P.cD * ((n : ℝ) + 1)) = Real.log P.cD + Real.log ((n : ℝ) + 1) :=
    Real.log_mul hcD.ne' (by positivity)
  have hj0 : (0 : ℝ) ≤ j := Nat.cast_nonneg _
  have he3 := hDEF.e3
  have hom0 : 0 ≤ P.om n := P.om_nonneg (by linarith [P.log_ge_8 hABC])
  have he30 := P.one_add_eps3_pos (by linarith) hDEF.d2
  have hρw : P.lam * ((1 + P.eps3 n t) / 2 * (P.om n + P.rhow)) ≤ P.rhow := by
    have hX0 : 0 ≤ (1 + P.eps3 n t) / 2 * (P.om n + P.rhow) := by
      have := P.rhow_pos; positivity
    have h1 := mul_le_of_le_one_left hX0 hlam1
    have hX1 : (1 + P.eps3 n t) / 2 * (P.om n + P.rhow) ≤ P.rhow := by
      rw [div_mul_eq_mul_div, div_le_iff₀ (by norm_num : (0 : ℝ) < 2)]
      linarith only [he3]
    exact h1.trans hX1
  have hlam2 : P.lam * ((1 + P.eps3 n t) / 2 * ((1 + 5 * P.dn n) * X.WJ ω J)) =
      P.lam2 n t * X.WJ ω J / 2 := by unfold P1Par.lam2; ring
  have hDj : P.lam * (-(1 / 2) * (Real.log (X.Dd ω (X.S0 ∪ J)) - Real.log (X.Dd ω X.S0))) ≤
      -((j : ℝ) / 2) * Real.log P.cD - P.lam * ((j : ℝ) / 2) * Real.log n := by
    have h1 := mul_le_mul_of_nonneg_left hDG (by positivity : (0 : ℝ) ≤ P.lam / 2)
    rw [hlogsplit] at h1
    have h0 : ((j : ℝ) / 2) * Real.log P.cD ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (by positivity) hcD1.le
    have h2 : ((j : ℝ) / 2) * Real.log P.cD ≤ P.lam * (((j : ℝ) / 2) * Real.log P.cD) := by
      linarith only [mul_nonneg (sub_nonneg.mpr hlam1) (neg_nonneg.mpr h0)]
    have h3 : P.lam * ((j : ℝ) / 2) * Real.log n ≤ P.lam * ((j : ℝ) / 2) * Real.log ((n : ℝ) + 1) :=
      mul_le_mul_of_nonneg_left hlogn1 (by positivity)
    linarith
  have hQl := mul_le_mul_of_nonneg_left hlogQ hlam.le
  rw [hBF, hwr]
  linarith

/-- The deterministic factor `K_j = (w(s₀+j)/w(s₀))^λ c_D^{-j/2} n^{-λj/2} e^{ρ_w}` of Step 2. -/
def Kj (j : ℕ) : ℝ :=
  Real.exp (P.lam * Real.log (X.w (X.s0 + j) / X.w X.s0) - (j : ℝ) / 2 * Real.log P.cD -
    P.lam * ((j : ℝ) / 2) * Real.log n + P.rhow)

/-- **Step 2, pointwise:** on `ℰ_t`, `BF_J^λ ≤ K_j e^{λ₂‖𝖶_J‖²/2}`. -/
theorem BF_rpow_le (hABC : P.CondABC n) (I : P1DistInputs P n X) {t : ℝ}
    (ht0 : P.M0s * Real.log n ≤ t) (ht2 : t ≤ Real.log n ^ 2) (hDEF : P.CondDEF n t) {ω : Ω}
    (hg : X.good t ω) {J : Finset (Fin X.p)} (hJd : Disjoint J X.S0) (hJ1 : 1 ≤ J.card)
    (hJm : J.card ≤ X.mbar) :
    X.BF ω J ^ P.lam ≤ X.Kj J.card * Real.exp (P.lam2 n t * X.WJ ω J / 2) := by
  have h := X.step12 hABC I ht0 ht2 hDEF hg hJd hJ1 hJm
  have hb := (X.lem2_2 hABC I ht0 ht2 hDEF hg).E2c
  rw [Real.rpow_def_of_pos (X.BF_pos I hb J), Kj, ← Real.exp_add]
  apply Real.exp_le_exp.mpr
  linarith

/-- The log-ratio `log r = s₀ + (log Γ - log c_D)/2 - (ϑ/(2ϰ)) log n` of Step 3. -/
def lr : ℝ := X.s0 + (Real.log P.Gam - Real.log P.cD) / 2 - P.th / (2 * P.vk) * Real.log n

lemma lr_le (hABC : P.CondABC n) {t : ℝ} (hDEF : P.CondDEF n t) :
    X.lr ≤ -(P.th / (4 * P.vk) * Real.log n) ∧ X.lr ≤ -Real.log 2 := by
  have hn0 : (0 : ℝ) < n := by have := P.n_ge hABC; linarith
  have hG := lt_of_lt_of_le one_pos P.Gam_ge_one
  have hcD := P.cD_pos
  have hf1 := hDEF.f1
  have hf2 := hDEF.f2
  have hl1 : (P.s : ℝ) + (Real.log P.Gam - Real.log P.cD) / 2 ≤ P.th / (4 * P.vk) * Real.log n := by
    have hpos : 0 < Real.exp P.s * Real.sqrt (P.Gam / P.cD) :=
      mul_pos (Real.exp_pos _) (Real.sqrt_pos.mpr (div_pos hG hcD))
    have := Real.log_le_log hpos hf1
    rw [Real.log_mul (Real.exp_pos _).ne' (Real.sqrt_pos.mpr (div_pos hG hcD)).ne', Real.log_exp,
      Real.log_sqrt (div_pos hG hcD).le, Real.log_div hG.ne' hcD.ne', Real.log_rpow hn0] at this
    linarith
  have hl2 : Real.log 2 ≤ P.th / (4 * P.vk) * Real.log n := by
    have := Real.log_le_log (by norm_num) hf2
    rwa [Real.log_rpow hn0] at this
  have hs0 : (X.s0 : ℝ) ≤ P.s := by exact_mod_cast X.hS0
  have e : P.th / (2 * P.vk) * Real.log n = 2 * (P.th / (4 * P.vk) * Real.log n) := by
    have := P.vk_pos; field_simp <;> ring
  unfold lr
  constructor <;> linarith

set_option maxHeartbeats 1600000 in
/-- **Step 3 (sum over `|J| = j`, and over `j > j₁`):**
`∑_{J : j₁ < |J| ≤ m̄} 2 K_j Γ^{j/2} ≤ 8 e^{ρ_w} e^{-4t}`. -/
theorem step3 (hABC : P.CondABC n) (I : P1DistInputs P n X) {t : ℝ}
    (ht0 : P.M0s * Real.log n ≤ t) (hDEF : P.CondDEF n t) :
    ∑ J ∈ X.Jbig (P.j1 n t), 2 * X.Kj J.card * Real.exp ((J.card : ℝ) / 2 * Real.log P.Gam) ≤
      8 * Real.exp P.rhow * Real.exp (-(4 * t)) := by
  obtain ⟨h16, hst, hs1, ht1⟩ := X.t_facts hABC ht0
  have hn0 : (0 : ℝ) < n := by have := P.n_ge hABC; linarith
  have hn1 : 1 ≤ n := by have := P.n_ge hABC; exact_mod_cast (show (1 : ℝ) ≤ n by linarith)
  have hl := P.log_ge_8 hABC
  have hlam := P.lam_pos; have hlam1 := P.lam_le_one
  obtain ⟨hlr1, hlr2⟩ := X.lr_le hABC hDEF
  obtain ⟨r, hr⟩ : ∃ r, r = Real.exp X.lr := ⟨_, rfl⟩
  have hr0 : 0 ≤ r := by rw [hr]; exact (Real.exp_pos _).le
  have hr2 : r ≤ 1 / 2 := by
    rw [hr]
    calc Real.exp X.lr ≤ Real.exp (-Real.log 2) := Real.exp_le_exp.mpr hlr2
      _ = 1 / 2 := by rw [Real.exp_neg, Real.exp_log (by norm_num)]; norm_num
  obtain ⟨N, hN⟩ : ∃ N, N = (Finset.univ \ X.S0).card := ⟨_, rfl⟩
  have hS0p : X.S0.card ≤ X.p := by
    calc X.S0.card ≤ (Finset.univ : Finset (Fin X.p)).card := Finset.card_le_univ _
      _ = X.p := by rw [Finset.card_univ, Fintype.card_fin]
  have hNp : N + X.s0 = X.p := by
    have h := Finset.card_sdiff_add_card_eq_card (Finset.subset_univ X.S0)
    rw [Finset.card_univ, Fintype.card_fin, ← hN] at h
    exact h
  have hNeq : X.p - X.s0 = N := by omega
  -- group by cardinality
  have hgroup : ∑ J ∈ X.Jbig (P.j1 n t), 2 * X.Kj J.card * Real.exp ((J.card : ℝ) / 2 * Real.log P.Gam)
      = ∑ m ∈ Finset.range (N + 1), (N.choose m : ℝ) *
          (if P.j1 n t < m ∧ m ≤ X.mbar then 2 * X.Kj m * Real.exp ((m : ℝ) / 2 * Real.log P.Gam)
            else 0) := by
    have h := Finset.sum_powerset_apply_card (fun m => if P.j1 n t < m ∧ m ≤ X.mbar then
      2 * X.Kj m * Real.exp ((m : ℝ) / 2 * Real.log P.Gam) else (0 : ℝ)) (x := Finset.univ \ X.S0)
    simp only [nsmul_eq_mul] at h
    rw [← hN] at h
    unfold Jbig
    rw [Finset.sum_filter, h]
  rw [hgroup]
  -- the term bound
  have hterm : ∀ m ∈ Finset.range (N + 1), (N.choose m : ℝ) *
      (if P.j1 n t < m ∧ m ≤ X.mbar then 2 * X.Kj m * Real.exp ((m : ℝ) / 2 * Real.log P.Gam) else 0)
      ≤ if P.j1 n t < m then 4 * Real.exp P.rhow * r ^ m else 0 := by
    intro m hm
    have hmN : m ≤ N := Nat.lt_succ_iff.mp (Finset.mem_range.mp hm)
    by_cases hA : P.j1 n t < m ∧ m ≤ X.mbar
    · rw [if_pos hA, if_pos hA.1]
      have hm1 : 1 ≤ m := by omega
      have hsm : X.s0 + m ≤ X.p := by omega
      have hC1 : (1 : ℝ) ≤ N.choose m := by exact_mod_cast Nat.choose_pos hmN
      have hCpos : (0 : ℝ) < N.choose m := by linarith
      have hw0 := I.w_pos X.s0; have hwm := I.w_pos (X.s0 + m)
      have hwr0 : 0 < X.w (X.s0 + m) / X.w X.s0 := div_pos hwm hw0
      have hD3 := I.D3b m hm1 hsm
      rw [hNeq] at hD3
      -- `log(C wr) ≤ log 2 + s₀ m`
      have hCw : Real.log ((N.choose m : ℝ) * (X.w (X.s0 + m) / X.w X.s0)) ≤ Real.log 2 + X.s0 * m := by
        have h1' : (N.choose m : ℝ) * (X.w (X.s0 + m) / X.w X.s0) ≤ 2 * ((m : ℝ) + 1) ^ X.s0 := by
          have : (1 / 2 : ℝ) ^ m ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
          have hpos : 0 ≤ 2 * ((m : ℝ) + 1) ^ X.s0 := by positivity
          exact hD3.trans (mul_le_of_le_one_right hpos this)
        have h2' : Real.log (2 * ((m : ℝ) + 1) ^ X.s0) ≤ Real.log 2 + X.s0 * m := by
          rw [Real.log_mul (by norm_num) (by positivity), Real.log_pow]
          have : Real.log ((m : ℝ) + 1) ≤ m := by
            have := Real.log_le_sub_one_of_pos (show (0 : ℝ) < (m : ℝ) + 1 by positivity)
            linarith
          have := mul_le_mul_of_nonneg_left this (Nat.cast_nonneg (α := ℝ) X.s0)
          linarith
        exact (Real.log_le_log (by positivity) h1').trans h2'
      -- `log C ≤ A m log n`
      have hClog : Real.log (N.choose m : ℝ) ≤ P.A * m * Real.log n := by
        have hNle : (N : ℝ) ≤ X.p := by exact_mod_cast (by omega : N ≤ X.p)
        have h1' : (N.choose m : ℝ) ≤ (X.p : ℝ) ^ m :=
          (by exact_mod_cast Nat.choose_le_pow N m : (N.choose m : ℝ) ≤ (N : ℝ) ^ m).trans
            (pow_le_pow_left₀ (Nat.cast_nonneg _) hNle m)
        have h2' := Real.log_le_log hCpos h1'
        rw [Real.log_pow] at h2'
        have h3 := X.log_p_le hn1
        have h4 := mul_le_mul_of_nonneg_left h3 (Nat.cast_nonneg (α := ℝ) m)
        linarith only [h2', h4]
      have hsplit : Real.log ((N.choose m : ℝ) * (X.w (X.s0 + m) / X.w X.s0)) =
          Real.log (N.choose m : ℝ) + Real.log (X.w (X.s0 + m) / X.w X.s0) :=
        Real.log_mul hCpos.ne' hwr0.ne'
      have hlamCw : P.lam * Real.log ((N.choose m : ℝ) * (X.w (X.s0 + m) / X.w X.s0)) ≤
          Real.log 2 + X.s0 * m := by
        have hl2 : 0 ≤ Real.log 2 + X.s0 * m := by
          have := Real.log_nonneg (by norm_num : (1 : ℝ) ≤ 2); positivity
        rcases le_or_gt 0 (Real.log ((N.choose m : ℝ) * (X.w (X.s0 + m) / X.w X.s0))) with h | h
        · linarith only [mul_le_mul_of_nonneg_right hlam1 h, hCw]
        · linarith only [mul_nonpos_of_nonneg_of_nonpos hlam.le h.le, hl2]
      rw [hsplit] at hlamCw
      have hth : P.th / (2 * P.vk) = P.lam / 2 - P.A * (1 - P.lam) := P.lam_id2.symm
      have hexp : (N.choose m : ℝ) * (2 * X.Kj m * Real.exp ((m : ℝ) / 2 * Real.log P.Gam)) =
          2 * Real.exp (Real.log (N.choose m : ℝ) + (P.lam * Real.log (X.w (X.s0 + m) / X.w X.s0) -
            (m : ℝ) / 2 * Real.log P.cD - P.lam * ((m : ℝ) / 2) * Real.log n + P.rhow) +
            (m : ℝ) / 2 * Real.log P.Gam) := by
        rw [Real.exp_add, Real.exp_add, Real.exp_log hCpos]; unfold Kj; ring
      have hrm : 4 * Real.exp P.rhow * r ^ m = 2 * Real.exp (Real.log 2 + P.rhow + m * X.lr) := by
        rw [hr, ← Real.exp_nat_mul, Real.exp_add, Real.exp_add, Real.exp_log (by norm_num)]; ring
      rw [hexp, hrm]
      apply mul_le_mul_of_nonneg_left _ (by norm_num)
      apply Real.exp_le_exp.mpr
      unfold lr
      rw [hth]
      have h1l : (1 - P.lam) * Real.log (N.choose m : ℝ) ≤ (1 - P.lam) * (P.A * m * Real.log n) :=
        mul_le_mul_of_nonneg_left hClog (by linarith only [hlam1])
      linarith only [hlamCw, h1l]
    · rw [if_neg hA, mul_zero]
      split_ifs
      · positivity
      · exact le_rfl
  refine (Finset.sum_le_sum hterm).trans ?_
  rw [← Finset.sum_filter]
  have hsub : (Finset.range (N + 1)).filter (fun m => P.j1 n t < m) ⊆
      Finset.Ico (P.j1 n t + 1) (N + 1) := by
    intro m hm
    simp only [Finset.mem_filter, Finset.mem_range] at hm
    exact Finset.mem_Ico.mpr ⟨hm.2, hm.1⟩
  have hgeom := geom_sum_Ico_le_of_lt_one (m := P.j1 n t + 1) (n := N + 1) hr0
    (by linarith only [hr2])
  have h4 : 0 ≤ 4 * Real.exp P.rhow := by positivity
  have hrj : r ^ (P.j1 n t + 1) ≤ Real.exp (-(4 * t)) := by
    rw [hr, ← Real.exp_nat_mul]
    apply Real.exp_le_exp.mpr
    have hj : P.Cj * t / Real.log n ≤ P.j1 n t := Nat.le_ceil _
    rw [div_le_iff₀ (by linarith)] at hj
    have hθ : 0 < P.th / (4 * P.vk) := by have := P.th_pos; have := P.vk_pos; positivity
    have hθl : 0 ≤ P.th / (4 * P.vk) * Real.log n := by positivity
    have h1 : ((P.j1 n t + 1 : ℕ) : ℝ) * X.lr ≤
        ((P.j1 n t + 1 : ℕ) : ℝ) * -(P.th / (4 * P.vk) * Real.log n) :=
      mul_le_mul_of_nonneg_left hlr1 (Nat.cast_nonneg _)
    push_cast at h1 ⊢
    have h2 : P.Cj * t * (P.th / (4 * P.vk)) ≤ (P.j1 n t : ℝ) * Real.log n * (P.th / (4 * P.vk)) :=
      mul_le_mul_of_nonneg_right hj hθ.le
    have h3 : P.Cj * t * (P.th / (4 * P.vk)) = 4 * t := by
      calc P.Cj * t * (P.th / (4 * P.vk)) = P.Cj * P.th / (4 * P.vk) * t := by ring
        _ = 4 * t := by rw [P.Cj_th]
    linarith only [h1, h2, h3, hθl]
  calc ∑ m ∈ (Finset.range (N + 1)).filter (fun m => P.j1 n t < m), 4 * Real.exp P.rhow * r ^ m
      ≤ ∑ m ∈ Finset.Ico (P.j1 n t + 1) (N + 1), 4 * Real.exp P.rhow * r ^ m :=
        Finset.sum_le_sum_of_subset_of_nonneg hsub (fun _ _ _ => by positivity)
    _ = 4 * Real.exp P.rhow * ∑ m ∈ Finset.Ico (P.j1 n t + 1) (N + 1), r ^ m := by
        rw [Finset.mul_sum]
    _ ≤ 4 * Real.exp P.rhow * (r ^ (P.j1 n t + 1) / (1 - r)) := mul_le_mul_of_nonneg_left hgeom h4
    _ ≤ 4 * Real.exp P.rhow * (2 * r ^ (P.j1 n t + 1)) := by
        apply mul_le_mul_of_nonneg_left _ h4
        rw [div_le_iff₀ (by linarith only [hr2])]
        have : 0 ≤ r ^ (P.j1 n t + 1) := pow_nonneg hr0 _
        linarith only [mul_nonneg this (by linarith only [hr2] : (0 : ℝ) ≤ 1 / 2 - r)]
    _ ≤ 8 * Real.exp P.rhow * Real.exp (-(4 * t)) := by
        linarith only [mul_le_mul_of_nonneg_left hrj (Real.exp_pos P.rhow).le]

/-- `π^w(S) = ℓ(S)/∑_{Ω^w} ℓ` off the failure set (§0.2). -/
lemma piw_eq (I : P1DistInputs P n X) {ω : Ω} (hexc : ¬ X.exc ω) (hb : 0 < X.b ω) {S : Finset (Fin X.p)}
    (hS : S ∈ X.Omw) : X.piw ω S = X.ell ω S / ∑ S' ∈ X.Omw, X.ell ω S' := by
  unfold piw
  rw [I.post_model ω hexc S hS, ENNReal.toReal_ofReal]
  exact div_nonneg (X.ell_pos I hb S).le (Finset.sum_nonneg fun S' _ => (X.ell_pos I hb S').le)

lemma piw_nn (ω : Ω) (S : Finset (Fin X.p)) : 0 ≤ X.piw ω S := ENNReal.toReal_nonneg

/-- **(0.2)**: `π^w(S) ≤ ℓ(S)/ℓ(S₀)` when `S₀ ∈ Ω^w`. -/
lemma piw_le (I : P1DistInputs P n X) {ω : Ω} (hexc : ¬ X.exc ω) (hb : 0 < X.b ω) (hS0 : X.S0 ∈ X.Omw)
    {S : Finset (Fin X.p)} (hS : S ∈ X.Omw) : X.piw ω S ≤ X.ell ω S / X.ell ω X.S0 := by
  rw [X.piw_eq I hexc hb hS]
  exact div_le_div_of_nonneg_left (X.ell_pos I hb S).le (X.ell_pos I hb _)
    (Finset.single_le_sum (fun S' _ => (X.ell_pos I hb S').le) hS0)

lemma sum_piw_le (I : P1DistInputs P n X) {ω : Ω} (hexc : ¬ X.exc ω) (hb : 0 < X.b ω) :
    ∑ S ∈ X.Omw, X.piw ω S ≤ 1 := by
  rw [Finset.sum_congr rfl fun S hS => X.piw_eq I hexc hb hS, ← Finset.sum_div]
  exact div_self_le_one _

/-- **§2.4, Step 4 (deterministic):** `π^w(|S| > d_t) ≤ A_n V`. -/
theorem step4 (I : P1DistInputs P n X) {ω : Ω} (hexc : ¬ X.exc ω) (hb : 0 < X.b ω)
    (hS0 : X.S0 ∈ X.Omw) (j1 : ℕ) :
    ∑ S ∈ X.Omw.filter (fun S => X.s0 + j1 < S.card), X.piw ω S ≤ X.An * X.V ω j1 := by
  classical
  obtain ⟨big, hbig⟩ : ∃ b, b = X.Omw.filter (fun S => X.s0 + j1 < S.card) := ⟨_, rfl⟩
  rw [← hbig]
  have hmaps : ∀ S ∈ big, S \ X.S0 ∈ X.Jbig j1 := by
    intro S hS
    rw [hbig, Finset.mem_filter] at hS
    unfold Jbig
    rw [Finset.mem_filter, Finset.mem_powerset]
    have h1 := Finset.card_sdiff_add_card_inter S X.S0
    have h2 : (S ∩ X.S0).card ≤ X.s0 := Finset.card_le_card Finset.inter_subset_right
    have h3 : (S \ X.S0).card ≤ S.card := Finset.card_le_card Finset.sdiff_subset
    exact ⟨Finset.sdiff_subset_sdiff (Finset.subset_univ _) le_rfl, by omega,
      le_trans h3 (X.card_le_mbar hS.1)⟩
  -- each term: `π^w(S) ≤ K₁₁ BF_{S∖S₀}`
  have hterm : ∀ S ∈ big, X.piw ω S ≤ X.K11 * X.BF ω (S \ X.S0) := by
    intro S hS
    have hSO : S ∈ X.Omw := by rw [hbig, Finset.mem_filter] at hS; exact hS.1
    have e : S ∪ X.S0 = X.S0 ∪ (S \ X.S0) := by
      rw [Finset.union_sdiff_self_eq_union, Finset.union_comm]
    calc X.piw ω S ≤ X.ell ω S / X.ell ω X.S0 := X.piw_le I hexc hb hS0 hSO
      _ ≤ X.K11 * X.ell ω (S ∪ X.S0) / X.ell ω X.S0 :=
          div_le_div_of_nonneg_right (X.D11 I hb S) (X.ell_pos I hb _).le
      _ = X.K11 * X.BF ω (S \ X.S0) := by rw [e, BF, mul_div_assoc]
  have hfib : ∀ J ∈ X.Jbig j1, (big.filter fun S => S \ X.S0 = J).card ≤ 2 ^ X.s0 := by
    intro J _
    have hsub : big.filter (fun S => S \ X.S0 = J) ⊆ X.S0.powerset.image (fun R => J ∪ R) := by
      intro S hS
      rw [Finset.mem_filter] at hS
      rw [Finset.mem_image]
      refine ⟨S ∩ X.S0, Finset.mem_powerset.mpr Finset.inter_subset_right, ?_⟩
      rw [← hS.2, Finset.sdiff_union_inter]
    calc (big.filter fun S => S \ X.S0 = J).card ≤ (X.S0.powerset.image (fun R => J ∪ R)).card :=
          Finset.card_le_card hsub
      _ ≤ X.S0.powerset.card := Finset.card_image_le
      _ = 2 ^ X.s0 := Finset.card_powerset X.S0
  have hBF0 : ∀ J, 0 ≤ X.BF ω J := fun J => (X.BF_pos I hb J).le
  calc ∑ S ∈ big, X.piw ω S ≤ ∑ S ∈ big, X.K11 * X.BF ω (S \ X.S0) := Finset.sum_le_sum hterm
    _ = ∑ J ∈ X.Jbig j1, ∑ S ∈ big.filter (fun S => S \ X.S0 = J), X.K11 * X.BF ω (S \ X.S0) :=
        (Finset.sum_fiberwise_of_maps_to hmaps _).symm
    _ = ∑ J ∈ X.Jbig j1, ((big.filter fun S => S \ X.S0 = J).card : ℝ) * (X.K11 * X.BF ω J) := by
        refine Finset.sum_congr rfl fun J _ => ?_
        have hc : ∀ S ∈ big.filter (fun S => S \ X.S0 = J),
            X.K11 * X.BF ω (S \ X.S0) = X.K11 * X.BF ω J := fun S hS => by
          rw [(Finset.mem_filter.mp hS).2]
        rw [Finset.sum_congr rfl hc, Finset.sum_const, nsmul_eq_mul]
    _ ≤ ∑ J ∈ X.Jbig j1, (2 : ℝ) ^ X.s0 * (X.K11 * X.BF ω J) := by
        refine Finset.sum_le_sum fun J hJ => mul_le_mul_of_nonneg_right ?_ ?_
        · exact_mod_cast hfib J hJ
        · exact mul_nonneg X.K11_pos.le (hBF0 J)
    _ = 2 ^ X.s0 * X.K11 * X.V ω j1 := by
        unfold V; rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun J _ => by ring
    _ ≤ X.An * X.V ω j1 := by
        apply mul_le_mul_of_nonneg_right _ (Finset.sum_nonneg fun J _ => hBF0 J)
        unfold An; linarith

/-- `s₀ log(2p) + (s₀/2) log(n+1) ≤ s₀ log 2 + t` for `t` in (2.1). -/
lemma K11_log (hABC : P.CondABC n) {t : ℝ} (ht0 : P.M0s * Real.log n ≤ t) :
    X.s0 * Real.log (2 * X.p) + X.s0 / 2 * Real.log ((n : ℝ) + 1) ≤ X.s0 * Real.log 2 + t := by
  have hn100 := P.n_ge hABC
  have hn0 : (0 : ℝ) < n := by linarith
  have hn1 : 1 ≤ n := by exact_mod_cast (show (1 : ℝ) ≤ n by linarith)
  have hl := P.log_ge_8 hABC
  have hp0 : (0 : ℝ) < X.p := by have := X.hp2; positivity
  have h2p : Real.log (2 * X.p) = Real.log 2 + Real.log X.p := Real.log_mul (by norm_num) hp0.ne'
  have hlp := X.log_p_le hn1
  have hln1 : Real.log ((n : ℝ) + 1) ≤ 2 * Real.log n := by
    rw [← Real.log_rpow hn0]
    apply Real.log_le_log (by positivity)
    rw [show (2 : ℝ) = ((2 : ℕ) : ℝ) by norm_num, Real.rpow_natCast]
    nlinarith
  have hs0 : (X.s0 : ℝ) ≤ P.s := by exact_mod_cast X.hS0
  have hM := P.M0s_ge
  have hA := P.A_pos
  have hst : (P.A + 1) * X.s0 * Real.log n ≤ t := by
    have h1 : (P.A + 1) * (X.s0 : ℝ) ≤ P.M0s := by
      have := mul_le_mul_of_nonneg_left hs0 (by linarith : (0 : ℝ) ≤ P.A + 1)
      linarith [hM.2.1]
    have := mul_le_mul_of_nonneg_right h1 (by linarith : (0 : ℝ) ≤ Real.log n)
    linarith
  have hs00 : (0 : ℝ) ≤ X.s0 := Nat.cast_nonneg _
  rw [h2p]
  have e1 := mul_le_mul_of_nonneg_left hlp hs00
  have e2 := mul_le_mul_of_nonneg_left hln1 hs00
  nlinarith

lemma An_le (hABC : P.CondABC n) {t : ℝ} (ht0 : P.M0s * Real.log n ≤ t) :
    X.An ≤ 2 * 4 ^ X.s0 * Real.exp t := by
  have h := X.K11_log hABC ht0
  have h1 : 2 ^ X.s0 * X.K11 ≤ 4 ^ X.s0 * Real.exp t := by
    have p2 : (2 : ℝ) ^ X.s0 = Real.exp (X.s0 * Real.log 2) := by
      rw [← Real.log_pow, Real.exp_log (by positivity)]
    have p4 : (4 : ℝ) ^ X.s0 = Real.exp (X.s0 * Real.log 4) := by
      rw [← Real.log_pow, Real.exp_log (by positivity)]
    have e1 : (2 : ℝ) ^ X.s0 * X.K11 =
        Real.exp (X.s0 * Real.log 2 + (X.s0 * Real.log (2 * X.p) + X.s0 / 2 * Real.log ((n : ℝ) + 1))) := by
      rw [Real.exp_add, ← p2, K11]
    have e2 : (4 : ℝ) ^ X.s0 * Real.exp t = Real.exp (X.s0 * Real.log 4 + t) := by
      rw [Real.exp_add, ← p4]
    rw [e1, e2]
    apply Real.exp_le_exp.mpr
    have : Real.log 4 = 2 * Real.log 2 := by
      rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.log_pow]; norm_num
    nlinarith
  have h2 : 1 ≤ (4 : ℝ) ^ X.s0 * Real.exp t := by
    have := one_le_pow₀ (by norm_num : (1 : ℝ) ≤ 4) (n := X.s0)
    have : 1 ≤ Real.exp t := Real.one_le_exp (by
      obtain ⟨_, _, _, h⟩ := X.t_facts hABC ht0; linarith)
    nlinarith
  unfold An; linarith

/-- The event `𝓕₂ = {A_n V ≤ e^{-t}}` of Step 5. -/
def F2 (t : ℝ) (ω : Ω) : Prop := X.An * X.V ω (P.j1 n t) ≤ Real.exp (-t)

/-- The radius `R_{0,j} = {ϰ̄_n(2j + 3x_j)}^{1/2}` of Step 2. -/
def R0j (j : ℕ) (t : ℝ) : ℝ := Real.sqrt (P.vkn n * (2 * j + 3 * X.xd j t))

set_option maxHeartbeats 1600000 in
/-- **§2.4, Step 5 (Markov at power `λ`):** `P(ℰ_t ∩ 𝓕₂ᶜ) ≤ e^{-t}`. -/
theorem step5 (hABC : P.CondABC n) (I : P1DistInputs P n X) {t : ℝ}
    (ht0 : P.M0s * Real.log n ≤ t) (ht2 : t ≤ Real.log n ^ 2) (hDEF : P.CondDEF n t) :
    X.μ {ω | X.good t ω ∧ ¬ X.F2 t ω} ≤ ENNReal.ofReal (Real.exp (-t)) := by
  obtain ⟨h16, hst, hs1, ht1⟩ := X.t_facts hABC ht0
  have hn100 := P.n_ge hABC
  have hn0 : (0 : ℝ) < n := by linarith
  have hl := P.log_ge_8 hABC
  have hlam := P.lam_pos; have hlam1 := P.lam_le_one
  have hmq : X.mbar ≤ P.q n := le_trans (Nat.le_add_right _ _) (P.card_le_q hABC X.hmbar2 X.hS0)
  set l2 := P.lam2 n t with hl2
  have he30 := P.one_add_eps3_pos (n := n) (t := t) (by linarith) hDEF.d2
  have hl2pos : 0 < l2 := by
    rw [hl2]; unfold P1Par.lam2; have := P.dn_nonneg n; positivity
  -- the dominating function
  obtain ⟨h, hh⟩ : ∃ h : Finset (Fin X.p) → Ω → ℝ, h = fun J ω =>
      X.Kj J.card * (Real.exp (l2 * X.WJ ω J / 2) * (if X.WJ ω J ≤ X.R0j J.card t ^ 2 then 1 else 0)) :=
    ⟨_, rfl⟩
  have hh0 : ∀ J ω, 0 ≤ h J ω := fun J ω => by
    rw [hh]; apply mul_nonneg (Real.exp_pos _).le
    apply mul_nonneg (Real.exp_pos _).le; split_ifs <;> norm_num
  obtain ⟨g, hgdef⟩ : ∃ g : Ω → ℝ≥0∞, g = fun ω => ∑ J ∈ X.Jbig (P.j1 n t), ENNReal.ofReal (h J ω) :=
    ⟨_, rfl⟩
  have hhm : ∀ J, Measurable (h J) := by
    intro J
    have hW := I.WJmeas J
    rw [hh]
    refine measurable_const.mul (Measurable.mul ?_ ?_)
    · exact ((hW.const_mul l2).div_const 2).exp
    · exact Measurable.ite (measurableSet_le hW measurable_const) measurable_const measurable_const
  have hgm : Measurable g := by
    rw [hgdef]; exact Finset.measurable_sum _ fun J _ => (hhm J).ennreal_ofReal
  set c := Real.exp (-(P.lam * t)) / X.An ^ P.lam with hc
  have hAn := X.An_ge_one
  have hAnl : 0 < X.An ^ P.lam := Real.rpow_pos_of_pos (by linarith) _
  have hc0 : 0 < c := div_pos (Real.exp_pos _) hAnl
  -- (i) inclusion
  have hsub : {ω | X.good t ω ∧ ¬ X.F2 t ω} ⊆ {ω | ENNReal.ofReal c ≤ g ω} := by
    intro ω ⟨hg, hF⟩
    simp only [Set.mem_setOf_eq]
    have hb := (X.lem2_2 hABC I ht0 ht2 hDEF hg).E2c
    have hV0 : 0 ≤ X.V ω (P.j1 n t) := Finset.sum_nonneg fun J _ => (X.BF_pos I hb J).le
    unfold F2 at hF
    push_neg at hF
    have hpow : Real.exp (-t) ^ P.lam < (X.An * X.V ω (P.j1 n t)) ^ P.lam :=
      Real.rpow_lt_rpow (Real.exp_pos _).le hF hlam
    rw [← Real.exp_mul, Real.mul_rpow (by linarith) hV0] at hpow
    have hVl : X.V ω (P.j1 n t) ^ P.lam ≤ ∑ J ∈ X.Jbig (P.j1 n t), X.BF ω J ^ P.lam :=
      P1D.rpow_sum_le _ _ (fun J _ => (X.BF_pos I hb J).le) hlam.le hlam1 hlam.ne'
    have hBFh : ∀ J ∈ X.Jbig (P.j1 n t), X.BF ω J ^ P.lam ≤ h J ω := by
      intro J hJ
      unfold Jbig at hJ
      rw [Finset.mem_filter, Finset.mem_powerset] at hJ
      have hJd : Disjoint J X.S0 := (Finset.subset_sdiff.mp hJ.1).2
      have hJ1 : 1 ≤ J.card := by omega
      have hJm := hJ.2.2
      have hW := hg.2.2.2 J hJd hJ1 hJm
      have hR : X.WJ ω J ≤ X.R0j J.card t ^ 2 := by
        unfold R0j
        rw [Real.sq_sqrt (le_trans (I.WJ_nn ω J) hW)]; exact hW
      rw [hh]
      simp only [if_pos hR, mul_one]
      exact X.BF_rpow_le hABC I ht0 ht2 hDEF hg hJd hJ1 hJm
    have hsum : X.V ω (P.j1 n t) ^ P.lam ≤ ∑ J ∈ X.Jbig (P.j1 n t), h J ω :=
      hVl.trans (Finset.sum_le_sum hBFh)
    have hlt : c < ∑ J ∈ X.Jbig (P.j1 n t), h J ω := by
      rw [hc, div_lt_iff₀ hAnl]
      have : Real.exp (-t * P.lam) = Real.exp (-(P.lam * t)) := by ring_nf
      rw [← this]
      calc Real.exp (-t * P.lam) < X.An ^ P.lam * X.V ω (P.j1 n t) ^ P.lam := hpow
        _ ≤ X.An ^ P.lam * ∑ J ∈ X.Jbig (P.j1 n t), h J ω := mul_le_mul_of_nonneg_left hsum hAnl.le
        _ = (∑ J ∈ X.Jbig (P.j1 n t), h J ω) * X.An ^ P.lam := mul_comm _ _
    calc ENNReal.ofReal c ≤ ENNReal.ofReal (∑ J ∈ X.Jbig (P.j1 n t), h J ω) :=
          ENNReal.ofReal_le_ofReal hlt.le
      _ = g ω := by rw [hgdef]; exact ENNReal.ofReal_sum_of_nonneg fun J _ => hh0 J ω
  -- (ii) the integral
  have hint : ∫⁻ ω, g ω ∂X.μ ≤ ENNReal.ofReal (8 * Real.exp P.rhow * Real.exp (-(4 * t))) := by
    rw [hgdef]
    beta_reduce
    rw [lintegral_finset_sum _ fun J _ => (hhm J).ennreal_ofReal]
    have hJb : ∀ J ∈ X.Jbig (P.j1 n t), ∫⁻ ω, ENNReal.ofReal (h J ω) ∂X.μ ≤
        ENNReal.ofReal (2 * X.Kj J.card * Real.exp ((J.card : ℝ) / 2 * Real.log P.Gam)) := by
      intro J hJ
      unfold Jbig at hJ
      rw [Finset.mem_filter, Finset.mem_powerset] at hJ
      have hJd : Disjoint J X.S0 := (Finset.subset_sdiff.mp hJ.1).2
      have hJ1 : 1 ≤ J.card := by omega
      have hJm := hJ.2.2
      set j := J.card with hj
      have hj0 : (0 : ℝ) ≤ j := Nat.cast_nonneg _
      have hjq : j ≤ P.q n := le_trans hJm hmq
      have hKj : 0 ≤ X.Kj j := (Real.exp_pos _).le
      -- the SC(c) radius conditions
      have hx := X.xd_pos j (by linarith : (0 : ℝ) < t)
      have hvkn1 : 1 ≤ P.vkn n := by
        rw [P.vkn_eq]; have := P.bS_pos; have := P.CR_pos
        have : 0 ≤ 24 * P.bS ^ 3 * P.CR * Real.log n / Real.sqrt n := by positivity
        linarith only [this, P.hvk1]
      have hR2 : X.R0j j t ^ 2 = P.vkn n * (2 * j + 3 * X.xd j t) := by
        unfold R0j; rw [Real.sq_sqrt (by positivity)]
      have hR4 : 4 * (j : ℝ) ≤ X.R0j j t ^ 2 := by
        rw [hR2]
        have hjx : (j : ℝ) ≤ X.xd j t := by
          unfold xd; have hlp := X.log_p_pos
          linarith only [mul_nonneg hj0 hlp.le, ht1]
        have hY : (0 : ℝ) ≤ 2 * (j : ℝ) + 3 * X.xd j t := by linarith only [hj0, hx]
        linarith only [mul_le_mul_of_nonneg_right hvkn1 hY, hjx, hj0]
      have hR0 : 0 ≤ X.R0j j t := Real.sqrt_nonneg _
      have hRCR : X.R0j j t ≤ P.CR * Real.log n :=
        P1D.sqrt_le_of_le_sq (by have := P.CR_pos; positivity) (X.Wbound_le hABC hjq ht1 ht2)
      have hb6 : Real.sqrt n / (6 * P.bS ^ 3) ≤ Real.sqrt n / (16 * P.bS) := by
        have hb := P.bS_ge
        apply div_le_div_of_nonneg_left (Real.sqrt_nonneg _) (by positivity)
        have h16 : (4 : ℝ) * 4 ≤ P.bS * P.bS := mul_le_mul hb hb (by norm_num) (by linarith)
        have h96 : 6 * P.bS * (4 * 4) ≤ 6 * P.bS * (P.bS * P.bS) :=
          mul_le_mul_of_nonneg_left h16 (by linarith)
        linarith only [h96, hb]
      have hR16 : X.R0j j t ≤ Real.sqrt n / (16 * P.bS) := (hRCR.trans hABC.c_R).trans hb6
      have hsqn : 0 < Real.sqrt n := Real.sqrt_pos.mpr hn0
      have hkR : P.vk + 24 * P.bS ^ 3 * X.R0j j t / Real.sqrt n ≤ P.vkn n := by
        rw [P.vkn_eq]
        have : 24 * P.bS ^ 3 * X.R0j j t / Real.sqrt n ≤ 24 * P.bS ^ 3 * P.CR * Real.log n / Real.sqrt n := by
          apply div_le_div_of_nonneg_right _ hsqn.le
          have h24 := mul_le_mul_of_nonneg_left hRCR (by have := P.bS_pos; positivity : (0 : ℝ) ≤ 24 * P.bS ^ 3)
          linarith only [h24]
        linarith only [this]
      have he2 := hDEF.e2
      have hth := P.th_pos
      have hthA : 0 < P.th / (4 * P.A + 2) := by have := P.A_pos; positivity
      have hlk : l2 * (P.vk + 24 * P.bS ^ 3 * X.R0j j t / Real.sqrt n) ≤ 1 - P.th / (4 * P.A + 2) :=
        (mul_le_mul_of_nonneg_left hkR hl2pos.le).trans he2
      have hSC := I.SCcJ J hJd hJ1 hJm (X.R0j j t) l2 hR4 hR0 hR16 hl2pos hDEF.e1 (by linarith)
      -- bound the SC(c) value by `2 Γ^{j/2}`
      have hval : (1 - l2 * (P.vk + 24 * P.bS ^ 3 * X.R0j j t / Real.sqrt n)) ^ (-((j : ℝ) / 2)) +
          Real.exp (-(2 * X.R0j j t ^ 2)) ≤ 2 * Real.exp ((j : ℝ) / 2 * Real.log P.Gam) := by
        have hG1 := P.Gam_ge_one
        have hlG : 0 ≤ Real.log P.Gam := Real.log_nonneg hG1
        have hbase : P.th / (4 * P.A + 2) ≤ 1 - l2 * (P.vk + 24 * P.bS ^ 3 * X.R0j j t / Real.sqrt n) := by
          linarith only [hlk]
        have hbpos : 0 < 1 - l2 * (P.vk + 24 * P.bS ^ 3 * X.R0j j t / Real.sqrt n) := by
          linarith only [hbase, hthA]
        have h1 : (1 - l2 * (P.vk + 24 * P.bS ^ 3 * X.R0j j t / Real.sqrt n)) ^ (-((j : ℝ) / 2)) ≤
            Real.exp ((j : ℝ) / 2 * Real.log P.Gam) := by
          rw [Real.rpow_def_of_pos hbpos]
          apply Real.exp_le_exp.mpr
          have hlb : -Real.log P.Gam ≤ Real.log (1 - l2 * (P.vk + 24 * P.bS ^ 3 * X.R0j j t / Real.sqrt n)) := by
            have : Real.log (P.th / (4 * P.A + 2)) = -Real.log P.Gam := by
              rw [← P.inv_Gam, one_div, Real.log_inv]
            rw [← this]; exact Real.log_le_log hthA hbase
          linarith only [mul_nonneg hj0 (by linarith only [hlb] : (0 : ℝ) ≤
            Real.log (1 - l2 * (P.vk + 24 * P.bS ^ 3 * X.R0j j t / Real.sqrt n)) + Real.log P.Gam)]
        have h2 : Real.exp (-(2 * X.R0j j t ^ 2)) ≤ Real.exp ((j : ℝ) / 2 * Real.log P.Gam) :=
          Real.exp_le_exp.mpr (by linarith only [sq_nonneg (X.R0j j t), mul_nonneg hj0 hlG])
        linarith only [h1, h2]
      calc ∫⁻ ω, ENNReal.ofReal (h J ω) ∂X.μ
          = ∫⁻ ω, ENNReal.ofReal (X.Kj j) * ENNReal.ofReal (Real.exp (l2 * X.WJ ω J / 2) *
              (if X.WJ ω J ≤ X.R0j j t ^ 2 then 1 else 0)) ∂X.μ := by
            refine lintegral_congr fun ω => ?_
            rw [hh]; simp only; rw [ENNReal.ofReal_mul hKj]
        _ = ENNReal.ofReal (X.Kj j) * ∫⁻ ω, ENNReal.ofReal (Real.exp (l2 * X.WJ ω J / 2) *
              (if X.WJ ω J ≤ X.R0j j t ^ 2 then 1 else 0)) ∂X.μ := by
            rw [lintegral_const_mul]
            have hW := I.WJmeas J
            exact (((hW.const_mul l2).div_const 2).exp.mul (Measurable.ite
              (measurableSet_le hW measurable_const) measurable_const measurable_const)).ennreal_ofReal
        _ ≤ ENNReal.ofReal (X.Kj j) * ENNReal.ofReal (2 * Real.exp ((j : ℝ) / 2 * Real.log P.Gam)) :=
            mul_le_mul' le_rfl (hSC.trans (ENNReal.ofReal_le_ofReal hval))
        _ = ENNReal.ofReal (2 * X.Kj j * Real.exp ((j : ℝ) / 2 * Real.log P.Gam)) := by
            rw [← ENNReal.ofReal_mul hKj]; ring_nf
    calc ∑ J ∈ X.Jbig (P.j1 n t), ∫⁻ ω, ENNReal.ofReal (h J ω) ∂X.μ
        ≤ ∑ J ∈ X.Jbig (P.j1 n t),
            ENNReal.ofReal (2 * X.Kj J.card * Real.exp ((J.card : ℝ) / 2 * Real.log P.Gam)) :=
          Finset.sum_le_sum hJb
      _ = ENNReal.ofReal (∑ J ∈ X.Jbig (P.j1 n t),
            2 * X.Kj J.card * Real.exp ((J.card : ℝ) / 2 * Real.log P.Gam)) :=
          (ENNReal.ofReal_sum_of_nonneg fun J _ => by
            have : 0 ≤ X.Kj J.card := (Real.exp_pos _).le; positivity).symm
      _ ≤ ENNReal.ofReal (8 * Real.exp P.rhow * Real.exp (-(4 * t))) :=
          ENNReal.ofReal_le_ofReal (X.step3 hABC I ht0 hDEF)
  -- (iii) Markov and the final arithmetic
  have hM := meas_ge_le_lintegral_div hgm.aemeasurable (ENNReal.ofReal_pos.mpr hc0).ne'
    ENNReal.ofReal_ne_top (μ := X.μ)
  calc X.μ {ω | X.good t ω ∧ ¬ X.F2 t ω} ≤ X.μ {ω | ENNReal.ofReal c ≤ g ω} := measure_mono hsub
    _ ≤ (∫⁻ ω, g ω ∂X.μ) / ENNReal.ofReal c := hM
    _ ≤ ENNReal.ofReal (8 * Real.exp P.rhow * Real.exp (-(4 * t))) / ENNReal.ofReal c :=
        ENNReal.div_le_div_right hint _
    _ = ENNReal.ofReal (8 * Real.exp P.rhow * Real.exp (-(4 * t)) / c) :=
        (ENNReal.ofReal_div_of_pos hc0).symm
    _ ≤ ENNReal.ofReal (Real.exp (-t)) := by
        apply ENNReal.ofReal_le_ofReal
        rw [hc, div_div_eq_mul_div, div_le_iff₀ (Real.exp_pos _)]
        have hAl : X.An ^ P.lam ≤ X.An := by
          calc X.An ^ P.lam ≤ X.An ^ (1 : ℝ) := Real.rpow_le_rpow_of_exponent_le hAn hlam1
            _ = X.An := Real.rpow_one _
        have hAn2 := X.An_le hABC ht0
        have hs04 : (4 : ℝ) ^ X.s0 ≤ 4 ^ P.s := pow_le_pow_right₀ (by norm_num) X.hS0
        have hC5 : 16 * (4 : ℝ) ^ P.s * Real.exp P.rhow ≤ Real.exp t := by
          rw [← P.C5_eq]
          have hC5pos : 0 < P.C5 := by rw [P.C5_eq]; positivity
          rw [← Real.exp_log hC5pos]
          apply Real.exp_le_exp.mpr
          have hC5M := P.M0s_ge.2.2
          have hM1 := mul_le_mul_of_nonneg_left (show (1 : ℝ) ≤ Real.log n by linarith only [hl])
            (by linarith only [P.M0s_ge.1] : (0 : ℝ) ≤ P.M0s)
          linarith only [hC5M, hM1, ht0]
        -- `8 e^{ρ} e^{-4t} A^λ ≤ e^{-t} e^{-λt}`
        have ht' : Real.exp (-t) * Real.exp (-(P.lam * t)) = Real.exp (-t - P.lam * t) := by
          rw [← Real.exp_add]; ring_nf
        rw [ht']
        have key : 8 * Real.exp P.rhow * Real.exp (-(4 * t)) * X.An ^ P.lam ≤
            8 * Real.exp P.rhow * Real.exp (-(4 * t)) * (2 * 4 ^ X.s0 * Real.exp t) := by
          apply mul_le_mul_of_nonneg_left (hAl.trans hAn2); positivity
        have key2 : 8 * Real.exp P.rhow * Real.exp (-(4 * t)) * (2 * 4 ^ X.s0 * Real.exp t) ≤
            Real.exp (-t - P.lam * t) := by
          have e2 : Real.exp (-(4 * t)) * Real.exp t = Real.exp (-t - t) * Real.exp (-t) := by
            rw [← Real.exp_add, ← Real.exp_add]; ring_nf
          have e3 : Real.exp (-t - t) ≤ Real.exp (-t - P.lam * t) :=
            Real.exp_le_exp.mpr (by
              linarith only [mul_le_mul_of_nonneg_right hlam1 (by linarith only [ht1] : (0 : ℝ) ≤ t)])
          have e4 : 16 * (4 : ℝ) ^ X.s0 * Real.exp P.rhow * Real.exp (-t) ≤ 1 := by
            have := mul_le_mul_of_nonneg_right
              (show 16 * (4 : ℝ) ^ X.s0 * Real.exp P.rhow ≤ Real.exp t by
                linarith only [mul_le_mul_of_nonneg_right hs04
                  (by positivity : (0 : ℝ) ≤ 16 * Real.exp P.rhow), hC5]) (Real.exp_pos (-t)).le
            rwa [← Real.exp_add, add_neg_cancel, Real.exp_zero] at this
          calc 8 * Real.exp P.rhow * Real.exp (-(4 * t)) * (2 * 4 ^ X.s0 * Real.exp t)
              = (16 * 4 ^ X.s0 * Real.exp P.rhow * Real.exp (-t)) * Real.exp (-t - t) := by
                rw [show 8 * Real.exp P.rhow * Real.exp (-(4 * t)) * (2 * 4 ^ X.s0 * Real.exp t) =
                  16 * 4 ^ X.s0 * Real.exp P.rhow * (Real.exp (-(4 * t)) * Real.exp t) by ring, e2]; ring
            _ ≤ 1 * Real.exp (-t - t) := mul_le_mul_of_nonneg_right e4 (Real.exp_pos _).le
            _ ≤ Real.exp (-t - P.lam * t) := by rw [one_mul]; exact e3
        linarith only [key, key2]

/-! ## §2.5 Small far models (deterministic on `ℰ_t`) -/

set_option maxHeartbeats 1600000 in
/-- The core of §2.5: `ν log((2b + Q_S)/(2b + Q_{S₀})) ≥ 3t` for far `S`. -/
theorem far_core (hABC : P.CondABC n) (I : P1DistInputs P n X) {t : ℝ}
    (ht0 : P.M0s * Real.log n ≤ t) (ht2 : t ≤ Real.log n ^ 2) (hDEF : P.CondDEF n t) {ω : Ω}
    (hg : X.good t ω) {S : Finset (Fin X.p)} (hS : S ∈ X.Omw) (hSd : S.card ≤ X.s0 + P.j1 n t)
    (hL : P.Lam * t < X.Lk ω S) :
    3 * t ≤ X.nu * (Real.log (2 * X.b ω + X.Q ω S) - Real.log (2 * X.b ω + X.Q ω X.S0)) := by
  obtain ⟨h16, hst, hs1, ht1⟩ := X.t_facts hABC ht0
  have T1 := X.lem2_2_tier1 hABC I ht1 ht2 hg
  have T2 := X.lem2_2 hABC I ht0 ht2 hDEF hg
  have hn100 := P.n_ge hABC
  have hN : (0 : ℝ) < (n : ℝ) - 1 := by linarith
  obtain ⟨hL32, hL8P, hL8B, hL48⟩ := P.Lam_ge
  have hLam := P.Lam_pos
  have hCx := P.Cx_pos; have hCP := P.CP_pos; have hB := P.B_pos
  have hLt : 0 < P.Lam * t := mul_pos hLam (by linarith)
  have hL0 : 0 ≤ X.Lk ω S := by linarith
  -- `Q_S - Q_{S₀} ≥ 𝖫_S/4 ≥ Λt/4`
  have hcr := T2.E4b S hS hSd
  have hPe := T2.E4a S hS hSd
  have hsq : Real.sqrt (2 * P.Cx * t * X.Lk ω S) ≤ X.Lk ω S / 4 := by
    apply P1D.sqrt_le_of_le_sq (by linarith only [hL0])
    have h32 : 32 * P.Cx * t ≤ X.Lk ω S := by
      linarith only [mul_le_mul_of_nonneg_right hL32 (by linarith only [ht1] : (0 : ℝ) ≤ t), hL]
    have h32' := mul_le_mul_of_nonneg_left h32 hL0
    linarith only [h32']
  have hQS : X.Lk ω S - 2 * (X.Lk ω S / 4) + X.e2 ω - P.CP * t ≤ X.Q ω S := by
    rw [I.Qdecomp ω S]
    have := (abs_le.mp (hcr.trans hsq)).1
    have := I.eMe_le ω S
    linarith
  have hQ0 : X.Q ω X.S0 ≤ X.e2 ω + P.B := by
    have h := I.D4 ω
    have hE := T1.E0_des.E; have hC := T1.E0_des.C
    have hmt : (X.mu2 ω + X.th2 ω) / n ≤ P.B := by
      rw [div_le_iff₀ (by linarith), P.B_eq]; linarith only [hE, hC]
    linarith
  have hD : P.Lam * t / 4 ≤ X.Q ω S - X.Q ω X.S0 := by
    have h1 : P.CP * t ≤ X.Lk ω S / 8 := by
      linarith only [mul_le_mul_of_nonneg_right hL8P (by linarith only [ht1] : (0 : ℝ) ≤ t), hL]
    have h2 : P.B ≤ X.Lk ω S / 8 := by
      linarith only [hL8B, mul_le_mul_of_nonneg_left ht1 hLam.le, hL]
    linarith only [hQS, hQ0, h1, h2, hL]
  -- `0 < 2b + Q_{S₀} ≤ 2N`
  have hb := T2.E2c
  have hQ0nn := I.Q_nn ω X.S0
  have hden0 : 0 < 2 * X.b ω + X.Q ω X.S0 := by linarith
  have he2 : X.e2 ω ≤ ((n : ℝ) - 1) * (1 + P.eps1 n t) := by
    have he1 := (abs_le.mp T1.E1a).2; have he2 := T1.E1b; linarith only [he1, he2]
  have hden : 2 * X.b ω + X.Q ω X.S0 ≤ 2 * ((n : ℝ) - 1) := by
    have := T2.E2d; have := hDEF.d3; linarith
  -- the ratio
  obtain ⟨u0, hu0⟩ : ∃ u0, u0 = P.Lam * t / (8 * ((n : ℝ) - 1)) := ⟨_, rfl⟩
  have hu00 : 0 ≤ u0 := by rw [hu0]; positivity
  have hu2 : u0 * (2 * ((n : ℝ) - 1)) = P.Lam * t / 4 := by rw [hu0]; field_simp <;> ring
  have hratio : 1 + u0 ≤ (2 * X.b ω + X.Q ω S) / (2 * X.b ω + X.Q ω X.S0) := by
    rw [le_div_iff₀ hden0]
    have hu := mul_le_mul_of_nonneg_left hden hu00
    linarith only [hu, hu2, hD]
  have hQSpos : 0 < 2 * X.b ω + X.Q ω S := by linarith [I.Q_nn ω S]
  have hlog : Real.log (1 + u0) ≤
      Real.log (2 * X.b ω + X.Q ω S) - Real.log (2 * X.b ω + X.Q ω X.S0) := by
    rw [← Real.log_div hQSpos.ne' hden0.ne']
    exact Real.log_le_log (by linarith) hratio
  have hnu1 : (n : ℝ) / 2 ≤ X.nu := by rw [X.nu_eq]; linarith
  have hnu2 : ((n : ℝ) - 1) / 2 ≤ X.nu := by linarith
  have hl2 : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hL48' : 48 ≤ P.Lam * Real.log 2 := by
    rw [div_le_iff₀ hl2] at hL48; linarith
  have hlog1 : 0 ≤ Real.log (1 + u0) := Real.log_nonneg (by linarith)
  have hnu0 : 0 ≤ X.nu := by linarith
  rcases le_or_gt 1 u0 with hu | hu
  · -- `u₀ ≥ 1`: `ν log 2 ≥ (n/2) log 2 ≥ 3t`, by `t ≤ 8n/Λ` and `Λ ≥ 48/log 2`
    have h1 : Real.log 2 ≤ Real.log (1 + u0) := Real.log_le_log (by norm_num) (by linarith)
    have hd4 := hDEF.d4
    rw [le_div_iff₀ hLam] at hd4
    have h6 : 3 * t ≤ (n : ℝ) / 2 * Real.log 2 := by
      have k1 := mul_le_mul_of_nonneg_right hd4 hl2.le
      have k2 := mul_le_mul_of_nonneg_left hL48' (by linarith : (0 : ℝ) ≤ t)
      linarith only [k1, k2]
    calc 3 * t ≤ (n : ℝ) / 2 * Real.log 2 := h6
      _ ≤ X.nu * Real.log (1 + u0) := mul_le_mul hnu1 h1 hl2.le hnu0
      _ ≤ _ := mul_le_mul_of_nonneg_left hlog hnu0
  · -- `u₀ < 1`: `log(1 + u₀) ≥ u₀ log 2`
    have h2u : (2 : ℝ) ^ u0 ≤ 1 + u0 := by
      have := rpow_one_add_le_one_add_mul_self (s := 1) (by norm_num) hu00 hu.le
      norm_num at this; linarith
    have h1 : u0 * Real.log 2 ≤ Real.log (1 + u0) := by
      rw [← Real.log_rpow (by norm_num)]; exact Real.log_le_log (by positivity) h2u
    have hnuu : ((n : ℝ) - 1) / 2 * u0 = P.Lam * t / 16 := by rw [hu0]; field_simp <;> ring
    have h3 : 3 * t ≤ ((n : ℝ) - 1) / 2 * u0 * Real.log 2 := by
      rw [hnuu]
      have k2 := mul_le_mul_of_nonneg_left hL48' (by linarith : (0 : ℝ) ≤ t)
      linarith only [k2]
    calc 3 * t ≤ ((n : ℝ) - 1) / 2 * u0 * Real.log 2 := h3
      _ = ((n : ℝ) - 1) / 2 * (u0 * Real.log 2) := by ring
      _ ≤ X.nu * Real.log (1 + u0) := mul_le_mul hnu2 h1 (by positivity) hnu0
      _ ≤ _ := mul_le_mul_of_nonneg_left hlog hnu0

/-- **§2.5 (far models):** on `ℰ_t`, `π^w(Far) ≤ e^{-t}`. -/
theorem far (hABC : P.CondABC n) (I : P1DistInputs P n X) {t : ℝ}
    (ht0 : P.M0s * Real.log n ≤ t) (ht2 : t ≤ Real.log n ^ 2) (hDEF : P.CondDEF n t) {ω : Ω}
    (hg : X.good t ω) :
    ∑ S ∈ X.Omw.filter (fun S => S.card ≤ X.s0 + P.j1 n t ∧ P.Lam * t < X.Lk ω S), X.piw ω S ≤
      Real.exp (-t) := by
  obtain ⟨h16, hst, hs1, ht1⟩ := X.t_facts hABC ht0
  have T1 := X.lem2_2_tier1 hABC I ht1 ht2 hg
  have T2 := X.lem2_2 hABC I ht0 ht2 hDEF hg
  have hb := T2.E2c
  have hexc : ¬ X.exc ω := T1.E0_des.noexc (by linarith [T2.E2a])
  have hS0 := T1.E0_S0
  have hn100 := P.n_ge hABC
  have hw0 := I.w_pos X.s0
  obtain ⟨E, hE⟩ : ∃ E, E = Real.exp (X.s0 / 2 * Real.log ((n : ℝ) + 1) - 3 * t) := ⟨_, rfl⟩
  have hterm : ∀ S ∈ X.Omw.filter (fun S => S.card ≤ X.s0 + P.j1 n t ∧ P.Lam * t < X.Lk ω S),
      X.piw ω S ≤ X.w S.card / X.w X.s0 * E := by
    intro S hS
    rw [Finset.mem_filter] at hS
    have hcore := X.far_core hABC I ht0 ht2 hDEF hg hS.1 hS.2.1 hS.2.2
    refine (X.piw_le I hexc hb hS0 hS.1).trans ?_
    have h1 := X.ell_pos I hb S
    have h2 := X.ell_pos I hb X.S0
    have hwr := div_pos (I.w_pos S.card) hw0
    rw [div_le_iff₀ h2, ← Real.exp_log h1, ← Real.exp_log h2, ← Real.exp_log hwr, hE,
      ← Real.exp_add, ← Real.exp_add]
    apply Real.exp_le_exp.mpr
    rw [X.log_ell I hb, X.log_ell I hb, Real.log_div (I.w_pos _).ne' hw0.ne']
    have hD0 : Real.log (X.Dd ω X.S0) ≤ X.s0 * Real.log ((n : ℝ) + 1) := by
      have := Real.log_le_log (by linarith [I.D2a ω X.S0]) (I.D2b ω X.S0)
      rwa [Real.log_pow] at this
    have hDS : 0 ≤ Real.log (X.Dd ω S) := Real.log_nonneg (I.D2a ω S)
    unfold RedSetting.s0 at hD0 ⊢
    linarith
  have hsumw : ∑ S ∈ X.Omw.filter (fun S => S.card ≤ X.s0 + P.j1 n t ∧ P.Lam * t < X.Lk ω S),
      X.w S.card ≤ 1 := by
    rw [← I.D3d]
    exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) fun S _ _ => (I.w_pos _).le
  have hE0 : 0 ≤ E := by rw [hE]; exact (Real.exp_pos _).le
  have hp0 : (0 : ℝ) < 2 * X.p := by have := X.hp2; positivity
  have h2p : (2 * (X.p : ℝ)) ^ X.s0 = Real.exp (X.s0 * Real.log (2 * X.p)) := by
    rw [← Real.log_pow, Real.exp_log (by positivity)]
  have hlast : 1 / X.w X.s0 * E ≤ Real.exp (-t) := by
    calc 1 / X.w X.s0 * E ≤ 2 * (2 * (X.p : ℝ)) ^ X.s0 * E := mul_le_mul_of_nonneg_right I.D3c hE0
      _ = 2 * Real.exp (X.s0 * Real.log (2 * X.p) + (X.s0 / 2 * Real.log ((n : ℝ) + 1) - 3 * t)) := by
          rw [h2p, hE, mul_assoc, ← Real.exp_add]
      _ ≤ 2 * Real.exp (X.s0 * Real.log 2 - 2 * t) := by
          apply mul_le_mul_of_nonneg_left _ (by norm_num)
          apply Real.exp_le_exp.mpr
          have := X.K11_log hABC ht0; linarith
      _ = Real.exp (Real.log 2 + (X.s0 * Real.log 2 - 2 * t)) := by
          rw [Real.exp_add, Real.exp_log (by norm_num)]
      _ ≤ Real.exp (-t) := by
          apply Real.exp_le_exp.mpr
          have hl2 : Real.log 2 ≤ 1 := by
            have := Real.log_le_sub_one_of_pos (show (0 : ℝ) < 2 by norm_num); linarith
          have hl20 : 0 < Real.log 2 := Real.log_pos (by norm_num)
          have hs0 : (X.s0 : ℝ) ≤ P.s := by exact_mod_cast X.hS0
          have hs8 : 8 * (P.s : ℝ) ≤ t := by
            have hl := P.log_ge_8 hABC
            have := mul_le_mul_of_nonneg_left hl (Nat.cast_nonneg (α := ℝ) P.s)
            linarith
          have h2s := mul_le_mul_of_nonneg_left hl2 (by positivity : (0 : ℝ) ≤ X.s0 + 1)
          have hl8 := P.log_ge_8 hABC
          linarith only [h2s, hs0, hs8, h16, hl8]
  calc _ ≤ ∑ S ∈ X.Omw.filter (fun S => S.card ≤ X.s0 + P.j1 n t ∧ P.Lam * t < X.Lk ω S),
        X.w S.card / X.w X.s0 * E := Finset.sum_le_sum hterm
    _ = (∑ S ∈ X.Omw.filter (fun S => S.card ≤ X.s0 + P.j1 n t ∧ P.Lam * t < X.Lk ω S),
          X.w S.card) * (1 / X.w X.s0 * E) := by
        rw [Finset.sum_mul]; exact Finset.sum_congr rfl fun S _ => by ring
    _ ≤ 1 * (1 / X.w X.s0 * E) :=
        mul_le_mul_of_nonneg_right hsumw (mul_nonneg (div_nonneg zero_le_one hw0.le) hE0)
    _ ≤ Real.exp (-t) := by rw [one_mul]; exact hlast

/-! ## §2.6 Good models (deterministic on `ℰ_t`, plus conditional laws of draws) -/

set_option maxHeartbeats 1600000 in
/-- **§2.6:** for every good `S` (`|S| ≤ d_t`, `𝖫_S ≤ Λt`), on `ℰ_t`,
`Π^w(‖μ̂ - μ‖² > C_X t or |v - 1| > C_X √(t/n), S ∣ y) ≤ 3e^{-t} π^w(S)`. -/
theorem good_slice (hABC : P.CondABC n) (I : P1DistInputs P n X) {t : ℝ}
    (ht0 : P.M0s * Real.log n ≤ t) (ht2 : t ≤ Real.log n ^ 2) (hDEF : P.CondDEF n t) {ω : Ω}
    (hg : X.good t ω) {S : Finset (Fin X.p)} (hS : S ∈ X.Omw) (hSd : S.card ≤ X.s0 + P.j1 n t)
    (hL : X.Lk ω S ≤ P.Lam * t) :
    X.post ω ({d | X.mdl d = S} ∩
        {d | P.CX * t < X.muErr ω d ∨ P.CX * Real.sqrt (t / n) < |X.vD d - 1|}) ≤
      ENNReal.ofReal (3 * Real.exp (-t) * X.piw ω S) := by
  obtain ⟨h16, hst, hs1, ht1⟩ := X.t_facts hABC ht0
  have T1 := X.lem2_2_tier1 hABC I ht1 ht2 hg
  have T2 := X.lem2_2 hABC I ht0 ht2 hDEF hg
  have hb := T2.E2c
  have hexc : ¬ X.exc ω := T1.E0_des.noexc (by linarith [T2.E2a])
  have hn100 := P.n_ge hABC
  have hn0 : (0 : ℝ) < n := by linarith
  have hl := P.log_ge_8 hABC
  have htn : t ≤ n := ht2.trans (P.logsq_le_n hABC)
  have hsl := I.mdl_meas S
  have hπ := X.piw_nn ω S
  have hnu : 0 < X.nu := by rw [X.nu_eq]; positivity
  have hGm : Measurable (X.GS ω S) := measurable_const.div I.vD_meas
  -- the three tail events
  obtain ⟨A1, hA1⟩ : ∃ A : Set Dr, A = {d | X.mdl d = S} ∩
      {d | X.nu + Real.sqrt (2 * X.nu * t) + t ≤ X.GS ω S d} := ⟨_, rfl⟩
  obtain ⟨A2, hA2⟩ : ∃ A : Set Dr, A = {d | X.mdl d = S} ∩
      {d | X.GS ω S d ≤ X.nu - Real.sqrt (2 * X.nu * t)} := ⟨_, rfl⟩
  obtain ⟨A3, hA3⟩ : ∃ A : Set Dr, A = {d | X.mdl d = S} ∩
      {d | 2 * (S.card : ℝ) * Real.log 2 + 4 * t ≤ X.chiD ω d} := ⟨_, rfl⟩
  have b1 : X.post ω A1 ≤ ENNReal.ofReal (Real.exp (-t) * X.piw ω S) := by
    rw [hA1]; exact P1D.gamma_upper _ hsl hGm hnu (by linarith) hπ (I.Gup ω hexc S hS)
  have b2 : X.post ω A2 ≤ ENNReal.ofReal (Real.exp (-t) * X.piw ω S) := by
    rw [hA2]; exact P1D.gamma_lower _ hsl hGm hnu (by linarith) hπ (I.Glo ω hexc S hS)
  have b3 : X.post ω A3 ≤ ENNReal.ofReal (Real.exp (-t) * X.piw ω S) := by
    rw [hA3]; exact P1D.chi_tail _ hsl (I.chiD_meas ω) le_rfl hπ (I.chiM ω hexc S hS)
  -- deterministic facts for this `S`
  have hQS := I.Q_nn ω S
  obtain ⟨β, hβ⟩ : ∃ β, β = X.b ω + X.Q ω S / 2 := ⟨_, rfl⟩
  have hβ0 : 0 < β := by rw [hβ]; linarith
  obtain ⟨y, hy⟩ : ∃ y, y = Real.sqrt (t / n) := ⟨_, rfl⟩
  have hy0 : 0 ≤ y := by rw [hy]; exact Real.sqrt_nonneg _
  obtain ⟨r, hr⟩ : ∃ r, r = Real.sqrt (n * t) := ⟨_, rfl⟩
  have hr2 : r ^ 2 = n * t := by rw [hr]; exact Real.sq_sqrt (by positivity)
  have hr1 : 1 ≤ r := by
    rw [hr]; apply P1D.le_sqrt_of_sq_le zero_le_one
    have hnt := mul_le_mul hn100 ht1 zero_le_one (by linarith only [hn100])
    linarith only [hnt]
  have htr : t ≤ r := by
    rw [hr]; apply P1D.le_sqrt_of_sq_le (by linarith only [ht1])
    linarith only [mul_le_mul_of_nonneg_right htn (by linarith only [ht1] : (0 : ℝ) ≤ t)]
  have hyr : y * n = r := by
    rw [hy, hr, mul_comm, P1D.mul_sqrt_div hn0 (by linarith), mul_comm]
  have hCv := hDEF.d5
  rw [← hy] at hCv
  have hCv12 := P.Cv_ge
  have hy6 : 6 * y ≤ 1 / 2 := by
    linarith only [mul_le_mul_of_nonneg_right hCv12 hy0, hCv]
  -- scale: `|2β/n - 1| ≤ C_β' √(t/n)`
  have hL0 := I.Lk_nn ω S
  have hcr := T2.E4b S hS hSd
  have hPe := T2.E4a S hS hSd
  have hsqrt : Real.sqrt (2 * P.Cx * t * X.Lk ω S) ≤ Real.sqrt (2 * P.Cx * P.Lam) * t := by
    have hCx := P.Cx_pos
    have hLam := P.Lam_pos
    apply P1D.sqrt_le_of_le_sq (by positivity)
    rw [mul_pow, Real.sq_sqrt (by positivity)]
    have hcl := mul_le_mul_of_nonneg_left hL (by positivity : (0 : ℝ) ≤ 2 * P.Cx * t)
    linarith only [hcl]
  have hQe : |X.Q ω S - X.e2 ω| ≤ P.CQ * t := by
    rw [I.Qdecomp ω S, P.CQ_eq]
    have h1 := abs_le.mp (hcr.trans hsqrt)
    have h2 := I.eMe_nn ω S; have h3 := I.eMe_le ω S
    rw [abs_le]; constructor <;> linarith only [h1.1, h1.2, h2, h3, hPe, hL0, hL]
  have hE1 := abs_le.mp T1.E1a
  rw [← hr] at hE1
  have h2b := T2.E2d
  have ha : |2 * β / n - 1| ≤ P.Cb * y := by
    rw [show 2 * β / n - 1 = (2 * β - n) / n by field_simp, abs_div, abs_of_pos hn0,
      div_le_iff₀ hn0, mul_assoc, hyr, P.Cb_eq]
    have hQe' := abs_le.mp hQe
    have hK2 : 0 ≤ P.K ^ 2 := by positivity
    have hCQ := P.CQ_pos
    have hbb := P.bbar_pos
    have k1 := mul_le_mul_of_nonneg_left htr hCQ.le
    have k2 := mul_le_mul_of_nonneg_left hr1 hbb.le
    rw [hβ, abs_le]
    constructor <;> linarith only [hQe'.1, hQe'.2, hE1.1, hE1.2, h2b, hb, k1, k2, hr1, hbb]
  -- the window for `v`, from the two Gamma tails
  have hvwin : ∀ d, X.mdl d = S → d ∉ A1 → d ∉ A2 → |X.vD d - 1| ≤ P.Cv * y := by
    intro d hd h1 h2
    have hv := I.vD_pos d
    have hG1 : X.GS ω S d < X.nu + Real.sqrt (2 * X.nu * t) + t := by
      by_contra hc; apply h1; rw [hA1]; exact ⟨hd, not_lt.mp hc⟩
    have hG2 : X.nu - Real.sqrt (2 * X.nu * t) < X.GS ω S d := by
      by_contra hc; apply h2; rw [hA2]; exact ⟨hd, not_lt.mp hc⟩
    have hGeq : X.GS ω S d * X.vD d = β := by
      unfold GS; rw [← hβ]; exact div_mul_cancel₀ β hv.ne'
    have hs2 : Real.sqrt (2 * X.nu * t) ≤ 1.5 * r := by
      apply P1D.sqrt_le_of_le_sq (by linarith only [hr1])
      rw [mul_pow, hr2, X.nu_eq]
      linarith only [mul_le_mul_of_nonneg_right hn100 (by linarith only [ht1] : (0 : ℝ) ≤ t), ht1]
    have h2nu : 2 * X.nu = n + 0.02 := by rw [X.nu_eq]; ring
    have hg : |2 * X.GS ω S d / n - 1| ≤ 6 * y := by
      rw [show 2 * X.GS ω S d / n - 1 = (2 * X.GS ω S d - n) / n by field_simp, abs_div,
        abs_of_pos hn0, div_le_iff₀ hn0, mul_assoc, hyr]
      rw [abs_le]; constructor <;> linarith only [hG1, hG2, hs2, h2nu, htr, hr1]
    -- `(v - 1)(2𝖦/n) = (2β/n - 1) - (2𝖦/n - 1)`
    have hkey : (X.vD d - 1) * (2 * X.GS ω S d / n) =
        (2 * β / n - 1) - (2 * X.GS ω S d / n - 1) := by
      rw [← hGeq]; ring
    have hgpos : 1 / 2 ≤ 2 * X.GS ω S d / n := by
      have hg1 := (abs_le.mp hg).1; linarith only [hg1, hy6]
    have habs : |X.vD d - 1| * (2 * X.GS ω S d / n) ≤ (P.Cb + 6) * y := by
      rw [← abs_of_pos (by linarith : (0 : ℝ) < 2 * X.GS ω S d / n), ← abs_mul, hkey]
      have ha' := abs_le.mp ha; have hg' := abs_le.mp hg
      rw [abs_le]; constructor <;> linarith only [ha'.1, ha'.2, hg'.1, hg'.2]
    rw [P.Cv_eq]
    linarith only [mul_le_mul_of_nonneg_left hgpos (abs_nonneg (X.vD d - 1)), habs]
  -- inclusion
  have hsub : {d | X.mdl d = S} ∩
      {d | P.CX * t < X.muErr ω d ∨ P.CX * Real.sqrt (t / n) < |X.vD d - 1|} ⊆ A1 ∪ A2 ∪ A3 := by
    intro d hdd
    obtain ⟨hd, hbad⟩ := hdd
    simp only [Set.mem_setOf_eq] at hd hbad
    by_contra hc
    simp only [Set.mem_union, not_or] at hc
    obtain ⟨⟨h1, h2⟩, h3⟩ := hc
    have hvw := hvwin d hd h1 h2
    have hvle : |X.vD d - 1| ≤ P.CX * y :=
      hvw.trans (mul_le_mul_of_nonneg_right P.CX_ge.2 hy0)
    have hv2 : X.vD d ≤ 2 := by
      have hv1 := (abs_le.mp hvw).2; linarith only [hv1, hCv]
    have hchi : X.chiD ω d < 2 * (S.card : ℝ) * Real.log 2 + 4 * t := by
      by_contra hc; apply h3; rw [hA3]; exact ⟨hd, not_lt.mp hc⟩
    have hcard := X.card_log_le hABC ht0 hSd
    have hl2 : Real.log 2 ≤ Real.log n := Real.log_le_log (by norm_num) (by linarith)
    have hchi' : X.chiD ω d ≤ (2 * P.Cd + 4) * t := by
      have hcl : (S.card : ℝ) * Real.log 2 ≤ (S.card : ℝ) * Real.log n :=
        mul_le_mul_of_nonneg_left hl2 (Nat.cast_nonneg _)
      linarith only [hchi, hcl, hcard]
    have hmu := I.muErr_le ω d
    rw [hd] at hmu
    have hctr := I.ctr_le ω S
    have hchi0 := I.chiD_nn ω d
    have hvc : X.vD d * X.chiD ω d ≤ 2 * ((2 * P.Cd + 4) * t) :=
      mul_le_mul hv2 hchi' hchi0 (by norm_num)
    have hmuX : X.muErr ω d ≤ P.CX * t := by
      have hcx := mul_le_mul_of_nonneg_right P.CX_ge.1 (by linarith only [ht1] : (0 : ℝ) ≤ t)
      linarith only [hcx, hmu, hvc, hctr, hPe, hL]
    rcases hbad with hb1 | hb2
    · linarith only [hb1, hmuX]
    · rw [← hy] at hb2; linarith only [hb2, hvle]
  calc X.post ω ({d | X.mdl d = S} ∩
        {d | P.CX * t < X.muErr ω d ∨ P.CX * Real.sqrt (t / n) < |X.vD d - 1|})
      ≤ X.post ω (A1 ∪ A2 ∪ A3) := measure_mono hsub
    _ ≤ X.post ω A1 + X.post ω A2 + X.post ω A3 :=
        (measure_union_le _ _).trans (add_le_add (measure_union_le _ _) le_rfl)
    _ ≤ ENNReal.ofReal (Real.exp (-t) * X.piw ω S) + ENNReal.ofReal (Real.exp (-t) * X.piw ω S) +
          ENNReal.ofReal (Real.exp (-t) * X.piw ω S) := by gcongr
    _ = ENNReal.ofReal (3 * Real.exp (-t) * X.piw ω S) := by
        have h0 : 0 ≤ Real.exp (-t) * X.piw ω S := mul_nonneg (Real.exp_pos _).le hπ
        rw [← ENNReal.ofReal_add h0 h0, ← ENNReal.ofReal_add (by positivity) h0]; ring_nf

/-! ## §2.7 Proposition `X^w` (the in-sample core for the size-capped posterior) -/

/-- `Bad_X = {‖μ̂ - μ‖² > C_X t} ∪ {|v - 1| > C_X √(t/n)} ∪ {|S| > d_t}`. -/
def BadX (t : ℝ) (ω : Ω) : Set Dr :=
  {d | P.CX * t < X.muErr ω d ∨ P.CX * Real.sqrt (t / n) < |X.vD d - 1| ∨
    X.s0 + P.j1 n t < (X.mdl d).card}

/-- **Proposition `X^w`** (`A4:propXw`): for `n ≥ max(n_I, n_c)` and `t` in (2.1), on `ℰ_t ∩ 𝓕₂` the data set
is not a failure and `Π^w(Bad_X ∣ D_n) ≤ 5e^{-t}`; and `P{(ℰ_t ∩ 𝓕₂)ᶜ} ≤ 10e^{-t}`. -/
theorem propXw (hABC : P.CondABC n) (I : P1DistInputs P n X) {t : ℝ}
    (ht0 : P.M0s * Real.log n ≤ t) (ht2 : t ≤ Real.log n ^ 2) (hDEF : P.CondDEF n t) :
    (∀ ω, X.good t ω → X.F2 t ω →
      ¬ X.exc ω ∧ X.post ω (X.BadX t ω) ≤ ENNReal.ofReal (5 * Real.exp (-t))) ∧
    X.μ {ω | ¬ (X.good t ω ∧ X.F2 t ω)} ≤ ENNReal.ofReal (10 * Real.exp (-t)) := by
  obtain ⟨h16, hst, hs1, ht1⟩ := X.t_facts hABC ht0
  refine ⟨fun ω hg hF => ?_, ?_⟩
  · have T1 := X.lem2_2_tier1 hABC I ht1 ht2 hg
    have T2 := X.lem2_2 hABC I ht0 ht2 hDEF hg
    have hb := T2.E2c
    have hexc : ¬ X.exc ω := T1.E0_des.noexc (by linarith [T2.E2a])
    have hS0 := T1.E0_S0
    refine ⟨hexc, ?_⟩
    have het : 0 ≤ Real.exp (-t) := (Real.exp_pos _).le
    -- per-model bound
    obtain ⟨φ, hφ⟩ : ∃ φ : Finset (Fin X.p) → ℝ, φ = fun S =>
        if X.s0 + P.j1 n t < S.card then X.piw ω S else if P.Lam * t < X.Lk ω S then X.piw ω S
        else 3 * Real.exp (-t) * X.piw ω S := ⟨_, rfl⟩
    have hslice : ∀ S ∈ X.Omw,
        X.post ω ({d | X.mdl d = S} ∩ X.BadX t ω) ≤ ENNReal.ofReal (φ S) := by
      intro S hS
      have hpS : X.post ω {d | X.mdl d = S} = ENNReal.ofReal (X.piw ω S) := by
        unfold piw; rw [I.post_model ω hexc S hS, ENNReal.toReal_ofReal]
        exact div_nonneg (X.ell_pos I hb S).le (Finset.sum_nonneg fun S' _ => (X.ell_pos I hb S').le)
      rw [hφ]
      simp only
      split_ifs with h1 h2
      · exact (measure_mono Set.inter_subset_left).trans hpS.le
      · exact (measure_mono Set.inter_subset_left).trans hpS.le
      · refine le_trans (measure_mono ?_) (X.good_slice hABC I ht0 ht2 hDEF hg hS (not_lt.mp h1)
          (not_lt.mp h2))
        intro d hdd
        obtain ⟨hd, hbad⟩ := hdd
        simp only [Set.mem_setOf_eq] at hd
        simp only [BadX, Set.mem_setOf_eq] at hbad
        refine ⟨hd, ?_⟩
        rcases hbad with hb1 | hb2 | hb3
        · exact Or.inl hb1
        · exact Or.inr hb2
        · exfalso; rw [hd] at hb3; exact h1 hb3
    -- the sum of `φ`
    have hpt : ∀ S ∈ X.Omw, φ S ≤ (if X.s0 + P.j1 n t < S.card then X.piw ω S else 0) +
        (if S.card ≤ X.s0 + P.j1 n t ∧ P.Lam * t < X.Lk ω S then X.piw ω S else 0) +
        3 * Real.exp (-t) * X.piw ω S := by
      intro S _
      have hπ := X.piw_nn ω S
      have h3 : 0 ≤ 3 * Real.exp (-t) * X.piw ω S := by positivity
      rw [hφ]
      by_cases h1 : X.s0 + P.j1 n t < S.card
      · have h1' : ¬ (S.card ≤ X.s0 + P.j1 n t ∧ P.Lam * t < X.Lk ω S) := fun h => by omega
        simp only [if_pos h1, if_neg h1']
        linarith
      · by_cases h2 : P.Lam * t < X.Lk ω S
        · have h2' : S.card ≤ X.s0 + P.j1 n t ∧ P.Lam * t < X.Lk ω S := ⟨not_lt.mp h1, h2⟩
          simp only [if_neg h1, if_pos h2, if_pos h2']
          linarith
        · have h2' : ¬ (S.card ≤ X.s0 + P.j1 n t ∧ P.Lam * t < X.Lk ω S) := fun h => h2 h.2
          simp only [if_neg h1, if_neg h2, if_neg h2']
          linarith
    have hbig := X.step4 I hexc hb hS0 (P.j1 n t)
    have hfar := X.far hABC I ht0 ht2 hDEF hg
    have hall := X.sum_piw_le I hexc hb
    unfold F2 at hF
    have hφsum : ∑ S ∈ X.Omw, φ S ≤ 5 * Real.exp (-t) := by
      have hsplit : ∑ S ∈ X.Omw, ((if X.s0 + P.j1 n t < S.card then X.piw ω S else 0) +
            (if S.card ≤ X.s0 + P.j1 n t ∧ P.Lam * t < X.Lk ω S then X.piw ω S else 0) +
            3 * Real.exp (-t) * X.piw ω S) =
          ∑ S ∈ X.Omw.filter (fun S => X.s0 + P.j1 n t < S.card), X.piw ω S +
          ∑ S ∈ X.Omw.filter (fun S => S.card ≤ X.s0 + P.j1 n t ∧ P.Lam * t < X.Lk ω S), X.piw ω S +
          3 * Real.exp (-t) * ∑ S ∈ X.Omw, X.piw ω S := by
        rw [Finset.sum_add_distrib, Finset.sum_add_distrib, Finset.sum_filter, Finset.sum_filter,
          Finset.mul_sum]
      have h3 := mul_le_mul_of_nonneg_left hall (by positivity : (0 : ℝ) ≤ 3 * Real.exp (-t))
      calc ∑ S ∈ X.Omw, φ S ≤ _ := Finset.sum_le_sum hpt
        _ = _ := hsplit
        _ ≤ 5 * Real.exp (-t) := by linarith [hbig.trans hF]
    have hφ0 : ∀ S, 0 ≤ φ S := by
      intro S; have hπ := X.piw_nn ω S; rw [hφ]; simp only
      split_ifs <;> positivity
    have hcover : X.BadX t ω ⊆ {d | X.mdl d ∉ X.Omw} ∪
        ⋃ S ∈ X.Omw, ({d | X.mdl d = S} ∩ X.BadX t ω) := by
      intro d hd
      by_cases hm : X.mdl d ∈ X.Omw
      · right; simp only [Set.mem_iUnion]; exact ⟨X.mdl d, hm, rfl, hd⟩
      · left; exact hm
    calc X.post ω (X.BadX t ω) ≤ X.post ω {d | X.mdl d ∉ X.Omw} +
          X.post ω (⋃ S ∈ X.Omw, ({d | X.mdl d = S} ∩ X.BadX t ω)) :=
          (measure_mono hcover).trans (measure_union_le _ _)
      _ ≤ 0 + ∑ S ∈ X.Omw, X.post ω ({d | X.mdl d = S} ∩ X.BadX t ω) := by
          rw [I.post_out ω hexc]; exact add_le_add le_rfl (measure_biUnion_finset_le _ _)
      _ ≤ 0 + ∑ S ∈ X.Omw, ENNReal.ofReal (φ S) := add_le_add le_rfl (Finset.sum_le_sum hslice)
      _ = ENNReal.ofReal (∑ S ∈ X.Omw, φ S) := by
          rw [zero_add, ENNReal.ofReal_sum_of_nonneg fun S _ => hφ0 S]
      _ ≤ ENNReal.ofReal (5 * Real.exp (-t)) := ENNReal.ofReal_le_ofReal hφsum
  · have h1 := X.lem2_1 hABC I ht1 ht2
    have h2 := X.step5 hABC I ht0 ht2 hDEF
    have hsub : {ω | ¬ (X.good t ω ∧ X.F2 t ω)} ⊆
        {ω | ¬ X.good t ω} ∪ {ω | X.good t ω ∧ ¬ X.F2 t ω} := by
      intro ω hω
      simp only [Set.mem_setOf_eq, not_and] at hω
      by_cases hg : X.good t ω
      · right; exact ⟨hg, hω hg⟩
      · left; exact hg
    calc X.μ {ω | ¬ (X.good t ω ∧ X.F2 t ω)}
        ≤ X.μ {ω | ¬ X.good t ω} + X.μ {ω | X.good t ω ∧ ¬ X.F2 t ω} :=
          (measure_mono hsub).trans (measure_union_le _ _)
      _ ≤ ENNReal.ofReal (9 * Real.exp (-t)) + ENNReal.ofReal (Real.exp (-t)) := add_le_add h1 h2
      _ = ENNReal.ofReal (10 * Real.exp (-t)) := by
          rw [← ENNReal.ofReal_add (by positivity) (by positivity)]; ring_nf

/-! ## §2.8 The window inequality and the proof of Part I(i) -/

/-- **The window inequality** (D8 + `E₂(q)`): on `ℰ_t`, a draw in `Ω^w` outside `Bad_X` has
`d_H(f, f₀) ≤ C_⋆ √(t/n)`; that is, `{d_H(f, f₀) > C_⋆√(t/n)} ⊆ Bad_X`. -/
theorem window (hABC : P.CondABC n) (I : P1DistInputs P n X) {t : ℝ} (ht1 : 1 ≤ t)
    (ht2 : t ≤ Real.log n ^ 2) {ω : Ω} (hg : X.good t ω) {d : Dr} (hd : X.mdl d ∈ X.Omw)
    (hbad : d ∉ X.BadX t ω) : X.dH ω d ≤ P.Cst * Real.sqrt (t / n) := by
  have T1 := X.lem2_2_tier1 hABC I ht1 ht2 hg
  have hn0 : (0 : ℝ) < n := by have := P.n_ge hABC; linarith
  have hD8 := T1.E0_des.D8 d hd
  simp only [BadX, Set.mem_setOf_eq, not_or, not_lt] at hbad
  obtain ⟨hmu, hv, -⟩ := hbad
  have hCX := P.CX_pos
  have hy2 : Real.sqrt (t / n) ^ 2 = t / n := Real.sq_sqrt (by positivity)
  have hv2 : (X.vD d - 1) ^ 2 ≤ P.CX ^ 2 * (t / n) := by
    rw [← sq_abs, ← hy2, ← mul_pow]
    exact pow_le_pow_left₀ (abs_nonneg _) hv 2
  have heb := T1.E1c
  have hmun : X.muErr ω d / n ≤ P.CX * t / n := div_le_div_of_nonneg_right hmu hn0.le
  have hsq : X.dH ω d ^ 2 ≤ P.Cst ^ 2 * (t / n) := by
    rw [P.Cst_sq]
    have e1 : 2 * P.K ^ 2 * t / n = 2 * P.K ^ 2 * (t / n) := by ring
    have e2 : P.CX * t / n = P.CX * (t / n) := by ring
    rw [e1] at heb; rw [e2] at hmun
    nlinarith
  calc X.dH ω d = Real.sqrt (X.dH ω d ^ 2) := (Real.sqrt_sq (I.dH_nn ω d)).symm
    _ ≤ Real.sqrt (P.Cst ^ 2 * (t / n)) := Real.sqrt_le_sqrt hsq
    _ = P.Cst * Real.sqrt (t / n) := by
        rw [Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq P.Cst_pos.le]

end RedSetting

/-- **Corollary 2G, Part I(i) in reduced units** (`A4_cor2g_part1.tex` §2.8): with `c_H = p1_cH` and
`M₀ = p1_M0`, for every `M ≥ M₀` there is `n₀(M)` such that for every `n ≥ n₀(M)` and every reduced problem at `n`
satisfying the inputs (Lemmas B, E3, SC, PR and the deterministic facts),
`P*[Π^w{d_H(f, f₀) > ε_n ∣ D_n} > n^{-c_H M}] ≤ n^{-c_H M}` (failures counted as failures). `n₀(M)` depends only
on `M` and the parameters `(s, A, L, c_ψ, κ̄, K, ϰ, c_w)`; the onset `n_c` of A4, A5, (R2) at the window enters
through the inputs. -/
theorem cor2g_part1_dist_reduced (P : P1Par) :
    0 < P.cH ∧ 1 ≤ P.M0 ∧ P.cH = p1_cH P.A P.cψ P.κbar P.K P.vk ∧
      P.M0 = p1_M0 P.s P.A P.cψ P.κbar P.K P.vk ∧
    ∀ M : ℝ, P.M0 ≤ M → ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
      ∀ {Ω : Type*} [MeasurableSpace Ω] {Dr : Type*} [MeasurableSpace Dr]
        (X : RedSetting P n Ω Dr), P1DistInputs P n X →
        X.μ {ω | X.exc ω ∨
            (n : ℝ) ^ (-(P.cH * M)) < (X.post ω {d | epsN M n < X.dH ω d}).toReal}
          ≤ ENNReal.ofReal ((n : ℝ) ^ (-(P.cH * M))) := by
  refine ⟨P.cH_pos, P.one_le_M0, rfl, rfl, fun M hM => ?_⟩
  obtain ⟨nI, hnI⟩ := P.exists_nI
  have hCst := P.Cst_pos
  have hcH := P.cH_pos
  have hM1 : 1 ≤ M := P.one_le_M0.trans hM
  refine ⟨max nI (max ⌈Real.exp (M / P.Cst ^ 2)⌉₊ ⌈(10 : ℝ) ^ (1 / (3 * P.cH))⌉₊), ?_⟩
  intro n hn Ω _ Dr _ X I
  have hnI' : nI ≤ n := le_trans (le_max_left _ _) hn
  have hn2 : ⌈Real.exp (M / P.Cst ^ 2)⌉₊ ≤ n :=
    le_trans (le_trans (le_max_left _ _) (le_max_right _ _)) hn
  have hn3 : ⌈(10 : ℝ) ^ (1 / (3 * P.cH))⌉₊ ≤ n :=
    le_trans (le_trans (le_max_right _ _) (le_max_right _ _)) hn
  obtain ⟨hABC, hDEFall⟩ := hnI n hnI'
  have hn100 := P.n_ge hABC
  have hn0 : (0 : ℝ) < n := by linarith
  have hl := P.log_ge_8 hABC
  have hCst2 : 0 < P.Cst ^ 2 := by positivity
  obtain ⟨t, ht⟩ : ∃ t, t = M * Real.log n / P.Cst ^ 2 := ⟨_, rfl⟩
  have hlogM : M / P.Cst ^ 2 ≤ Real.log n := by
    have h1 : Real.exp (M / P.Cst ^ 2) ≤ n := le_trans (Nat.le_ceil _) (by exact_mod_cast hn2)
    have := Real.log_le_log (Real.exp_pos _) h1
    rwa [Real.log_exp] at this
  have ht0 : P.M0s * Real.log n ≤ t := by
    have h1 : P.Cst ^ 2 * P.M0s ≤ M := le_trans (le_max_right _ _) hM
    rw [ht, le_div_iff₀ hCst2]
    have := mul_le_mul_of_nonneg_right h1 (by linarith : (0 : ℝ) ≤ Real.log n)
    nlinarith
  have ht2 : t ≤ Real.log n ^ 2 := by
    rw [ht, show M * Real.log n / P.Cst ^ 2 = M / P.Cst ^ 2 * Real.log n by ring,
      show Real.log n ^ 2 = Real.log n * Real.log n by ring]
    exact mul_le_mul_of_nonneg_right hlogM (by linarith)
  have hDEF := hDEFall t ht0 ht2
  obtain ⟨hprop, hμ⟩ := X.propXw hABC I ht0 ht2 hDEF
  obtain ⟨h16, hst, hs1, ht1⟩ := X.t_facts hABC ht0
  -- `e^{-t} = n^{-4 c_H M}` and `10 n^{-4c_H M} ≤ n^{-c_H M}`
  have hexpt : Real.exp (-t) = (n : ℝ) ^ (-(4 * P.cH * M)) := by
    rw [Real.rpow_def_of_pos hn0, ht, P.cH_eq]
    congr 1; field_simp <;> ring
  have hlog10 : Real.log 10 ≤ 3 * P.cH * M * Real.log n := by
    have h1 : (10 : ℝ) ^ (1 / (3 * P.cH)) ≤ n := le_trans (Nat.le_ceil _) (by exact_mod_cast hn3)
    have h2 := Real.log_le_log (by positivity) h1
    rw [Real.log_rpow (by norm_num)] at h2
    have h3 : Real.log 10 ≤ 3 * P.cH * Real.log n := by
      rw [div_mul_eq_mul_div, one_mul, div_le_iff₀ (by positivity)] at h2; linarith
    have h4 : 3 * P.cH * Real.log n ≤ 3 * P.cH * M * Real.log n := by
      have : 0 ≤ 3 * P.cH * Real.log n := by positivity
      nlinarith
    linarith
  have h10 : 10 * Real.exp (-t) ≤ (n : ℝ) ^ (-(P.cH * M)) := by
    rw [hexpt, Real.rpow_def_of_pos hn0, Real.rpow_def_of_pos hn0]
    have e10 : (10 : ℝ) * Real.exp (Real.log n * -(4 * P.cH * M)) =
        Real.exp (Real.log 10 + Real.log n * -(4 * P.cH * M)) := by
      rw [Real.exp_add, Real.exp_log (by norm_num)]
    rw [e10]
    apply Real.exp_le_exp.mpr
    nlinarith
  have h5 : 5 * Real.exp (-t) ≤ (n : ℝ) ^ (-(P.cH * M)) := by
    have := Real.exp_pos (-t); linarith
  -- the bad set is inside `(ℰ_t ∩ 𝓕₂)ᶜ`
  have heps : P.Cst * Real.sqrt (t / n) = epsN M n := by
    unfold epsN
    have e : M * Real.log n / n = P.Cst ^ 2 * (t / n) := by rw [ht]; field_simp
    rw [e, Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq hCst.le]
  have hsub : {ω | X.exc ω ∨
      (n : ℝ) ^ (-(P.cH * M)) < (X.post ω {d | epsN M n < X.dH ω d}).toReal} ⊆
      {ω | ¬ (X.good t ω ∧ X.F2 t ω)} := by
    intro ω hω
    simp only [Set.mem_setOf_eq] at hω ⊢
    rintro ⟨hg, hF⟩
    obtain ⟨hexc, hbad⟩ := hprop ω hg hF
    have hcov : {d | epsN M n < X.dH ω d} ⊆ {d | X.mdl d ∉ X.Omw} ∪ X.BadX t ω := by
      intro d hd
      simp only [Set.mem_setOf_eq] at hd
      by_contra hc
      simp only [Set.mem_union, not_or, Set.mem_setOf_eq, not_not] at hc
      have := X.window hABC I ht1 ht2 hg hc.1 hc.2
      rw [heps] at this
      exact absurd hd (not_lt.mpr this)
    have hpost : X.post ω {d | epsN M n < X.dH ω d} ≤ ENNReal.ofReal (5 * Real.exp (-t)) := by
      calc X.post ω {d | epsN M n < X.dH ω d} ≤ X.post ω ({d | X.mdl d ∉ X.Omw} ∪ X.BadX t ω) :=
            measure_mono hcov
        _ ≤ X.post ω {d | X.mdl d ∉ X.Omw} + X.post ω (X.BadX t ω) := measure_union_le _ _
        _ ≤ 0 + ENNReal.ofReal (5 * Real.exp (-t)) := by
            rw [I.post_out ω hexc]; exact add_le_add le_rfl hbad
        _ = ENNReal.ofReal (5 * Real.exp (-t)) := zero_add _
    have hreal : (X.post ω {d | epsN M n < X.dH ω d}).toReal ≤ 5 * Real.exp (-t) :=
      ENNReal.toReal_le_of_le_ofReal (by positivity) hpost
    rcases hω with h | h
    · exact hexc h
    · linarith
  calc X.μ {ω | X.exc ω ∨
        (n : ℝ) ^ (-(P.cH * M)) < (X.post ω {d | epsN M n < X.dH ω d}).toReal}
      ≤ X.μ {ω | ¬ (X.good t ω ∧ X.F2 t ω)} := measure_mono hsub
    _ ≤ ENNReal.ofReal (10 * Real.exp (-t)) := hμ
    _ ≤ ENNReal.ofReal ((n : ℝ) ^ (-(P.cH * M))) := ENNReal.ofReal_le_ofReal h10

end Cor2G
end SmcBvs
