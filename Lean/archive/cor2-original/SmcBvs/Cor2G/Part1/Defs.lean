import SmcBvs.Cor2G.Statement

/-!
# Corollary 2G, Part I: shared definitions and constants (`A4_cor2g_part1.tex` §§1–3, `W2_RULES.md` §3)

Shared definitions for Part I proof modules (`Part1/Tools.lean`, `Part1/Dist.lean`, `Part1/Select.lean`):
* §2.1 constants (`c_H, M_0, C_⋆, M_{0⋆}, C_5, C_N, C_d, C_P, C_x, Λ, C_Q, b̄, C_β', C_v, C_X, C_j, Γ, ρ_w`);
* §2.2 sequences, including the CP-A gap-fixed `δ_n := 51 L² √({q log(9 n^A) + (log n)² + 3} / n)` (`W2_RULES.md` §3.4);
* §3.1 constants (`j_*, C_*, c_0^ϰ, C_sel(s, A, ϰ), C_A, C_q, K_{s_0, j_1}`);
* whitened blocks and score sums `W = n^{-1/2} ∑ v_i ε_i`.
-/

noncomputable section
open scoped BigOperators ENNReal Matrix
open MeasureTheory ProbabilityTheory Finset

namespace SmcBvs
namespace Cor2G

/-! ## §2.1 Constants (depend only on `(s, A, c_ψ, κ̄, K, ϰ)`, not on `c_w` or `L`) -/

def p1_ME (κbar : ℝ) : ℝ := 2 * κbar
def p1_MC (cψ κbar : ℝ) : ℝ := 16 * κbar / cψ
def p1_B (cψ κbar : ℝ) : ℝ := p1_ME κbar + p1_MC cψ κbar
def p1_g0 (cψ : ℝ) : ℝ := cψ / 8
def p1_cD (cψ : ℝ) : ℝ := p1_g0 cψ / (1 + p1_g0 cψ)
def p1_rhow (cψ κbar : ℝ) : ℝ := 2 * (p1_ME κbar + 1) / p1_g0 cψ

def p1_lam (A varkappa : ℝ) : ℝ := (1 / 2) * (2 * A / (2 * A + 1) + 1 / varkappa)
def p1_Gamma (A varkappa : ℝ) : ℝ := (4 * A + 2) / thetaKappa A varkappa
def p1_Cj (A varkappa : ℝ) : ℝ := 16 * varkappa / thetaKappa A varkappa

def p1_CN (A : ℝ) : ℝ := 34 + 21 * A
def p1_Cd (A varkappa : ℝ) : ℝ := p1_Cj A varkappa + 2
def p1_CP (A varkappa : ℝ) : ℝ := p1_CN A * (p1_Cd A varkappa + 1)
def p1_Cx (A varkappa : ℝ) : ℝ := p1_CN A * (p1_Cd A varkappa + 2) / 2
def p1_Lambda (A cψ κbar varkappa : ℝ) : ℝ :=
  max (max (32 * p1_Cx A varkappa) (8 * p1_CP A varkappa)) (max (8 * p1_B cψ κbar) (48 / Real.log 2))
def p1_CQ (A cψ κbar varkappa : ℝ) : ℝ :=
  p1_CP A varkappa + 2 * Real.sqrt (2 * p1_Cx A varkappa * p1_Lambda A cψ κbar varkappa) +
    p1_Lambda A cψ κbar varkappa
def p1_bbar (κbar : ℝ) : ℝ := 0.04 * (p1_ME κbar + 1)
def p1_Cbeta' (A cψ κbar K varkappa : ℝ) : ℝ :=
  p1_bbar κbar + 1 + p1_CQ A cψ κbar varkappa + 29 * K ^ 2
def p1_Cv (A cψ κbar K varkappa : ℝ) : ℝ := 2 * (p1_Cbeta' A cψ κbar K varkappa + 6)
def p1_CX (A cψ κbar K varkappa : ℝ) : ℝ :=
  max (4 * (2 * p1_Cd A varkappa + 4 + p1_CP A varkappa + p1_Lambda A cψ κbar varkappa))
      (p1_Cv A cψ κbar K varkappa)
def p1_Cstar (A cψ κbar K varkappa : ℝ) : ℝ :=
  Real.sqrt (p1_CX A cψ κbar K varkappa ^ 2 + K ^ 2 + p1_CX A cψ κbar K varkappa / 2)
def p1_C5 (s : ℕ) (cψ κbar : ℝ) : ℝ := 16 * (4 : ℝ) ^ s * Real.exp (p1_rhow cψ κbar)
def p1_M0star (s : ℕ) (A cψ κbar : ℝ) : ℝ :=
  max 16 (max ((A + 1) * (s : ℝ)) (Real.log (p1_C5 s cψ κbar)))
def p1_cH (A cψ κbar K varkappa : ℝ) : ℝ := 1 / (4 * p1_Cstar A cψ κbar K varkappa ^ 2)
def p1_M0 (s : ℕ) (A cψ κbar K varkappa : ℝ) : ℝ :=
  max 1 (p1_Cstar A cψ κbar K varkappa ^ 2 * p1_M0star s A cψ κbar)

/-! ## §2.2 Window and CP-A gap-fixed `δ_n` (`W2_RULES.md` §3.4) -/

/-- Window size `q := ⌊(c_w + s) log n⌋`. -/
def p1_q (s : ℕ) (cw : ℝ) (n : ℕ) : ℕ := ⌊(cw + (s : ℝ)) * Real.log n⌋₊

/-- Lemma E3 raw delta: `δ_n(q, t) := 51 L² √({q log(9p) + t + 3} / n)`. -/
def deltaE3 (L : ℝ) (n p q : ℕ) (t : ℝ) : ℝ :=
  51 * L ^ 2 * Real.sqrt (((q : ℝ) * Real.log (9 * (p : ℝ)) + t + 3) / (n : ℝ))

/-- CP-A gap-fixed `δ_n := 51 L² √({q log(9 n^A) + (log n)² + 3} / n)` (`W2_RULES.md` §3.4).
Independent of `p_n`, dominating `deltaE3 L n p q t` for all `2 ≤ p ≤ n^A` and `t ≤ (log n)²`. -/
def p1_delta (s : ℕ) (A L cw : ℝ) (n : ℕ) : ℝ :=
  51 * L ^ 2 * Real.sqrt
    (((p1_q s cw n : ℝ) * Real.log (9 * (n : ℝ) ^ A) + (Real.log n) ^ 2 + 3) / (n : ℝ))

/-- `b_SC := 4 L K`. -/
def bSC (L K : ℝ) : ℝ := 4 * L * K

/-- `C_R := √(48 [(c_w + s)(A + 2) + 1])`. -/
def p1_CR (s : ℕ) (A cw : ℝ) : ℝ := Real.sqrt (48 * ((cw + (s : ℝ)) * (A + 2) + 1))

/-- `varkappa_bar_n := ϰ + 24 b_SC³ C_R log n / √n`. -/
def p1_vkbar (s : ℕ) (A L K varkappa cw : ℝ) (n : ℕ) : ℝ :=
  varkappa + 24 * bSC L K ^ 3 * p1_CR s A cw * Real.log n / Real.sqrt n

/-! ## §3.1 Part I(ii) constants (`C_sel(s, A, ϰ)`) -/

def p1_CA (A : ℝ) : ℝ := 8 + 3 * A

def p1_CstarSel (s0 : ℕ) (A varkappa : ℝ) : ℝ :=
  let js := j0kappa A varkappa s0
  2 * (s0 : ℝ) + 3 * (A * (js : ℝ) + (s0 : ℝ) + Real.log ((js : ℝ) + 1) + 1)

def p1_c0Sel (s0 : ℕ) (A varkappa : ℝ) : ℝ :=
  max (4 * varkappa * p1_CstarSel s0 A varkappa) (32 * ((s0 : ℝ) * (A + 1) + 2))

def p1_CselKappa (s : ℕ) (A varkappa : ℝ) : ℝ :=
  4 * Real.sqrt ((Finset.Icc 1 s).fold max 0 fun k => p1_c0Sel k A varkappa)

/-- `C_q := c_D^{-1/2} e^{4 A ϰ + 1}`. -/
def p1_CqSel (A cψ varkappa : ℝ) : ℝ :=
  (p1_cD cψ) ^ (-(1 : ℝ) / 2) * Real.exp (4 * A * varkappa + 1)

/-! ## §1.2–§1.3 Whitened blocks, sparse design event `ℰ₃(q, t)`, and score sums -/

/-- A whitened block `v = Λ ζ_D ∈ ℝ^d` in a candidate set `D_set ⊆ [p]`:
`Λ : Matrix (Fin d) D_set ℝ` such that `Var(v) = I_d` (equivalently `Λ Corr(x_{D_set}) Λᵀ = 1`). -/
def IsWhitenedBlock (tr : TruthSeq) (n d : ℕ) (Dset : Finset (Fin (tr.p n)))
    (Λ : Matrix (Fin d) Dset ℝ) : Prop :=
  Λ * corrMat tr n Dset * Λᵀ = 1

/-- Evaluate a whitened block on a design row `x`. -/
def evalBlock (tr : TruthSeq) (n d : ℕ) (Dset : Finset (Fin (tr.p n)))
    (Λ : Matrix (Fin d) Dset ℝ) (x : Fin (tr.p n) → ℝ) : Fin d → ℝ :=
  Λ *ᵥ fun j : Dset => tr.zeta n j.1 x

/-- Score sum `W := n^{-1/2} ∑_{i=1}^n v_i ε_i ∈ ℝ^d` for a whitened block on data `D`. -/
def scoreSum (tr : TruthSeq) (n d : ℕ) (Dset : Finset (Fin (tr.p n)))
    (Λ : Matrix (Fin d) Dset ℝ) (D : Data n (tr.p n)) : Fin d → ℝ :=
  fun a => (Real.sqrt n)⁻¹ * ∑ i : Fin n, evalBlock tr n d Dset Λ (D i).1 a * candRes tr n (D i)

/-- The sparse design event `ℰ₃(q, δ)` (`A4:lemE3`): for every `w` supported on at most `q` candidates,
`|n⁻¹ ∑_i (wᵀ ζ_i)² - Var(wᵀ ζ)| ≤ δ Var(wᵀ ζ)` and `|n⁻¹ ∑_i wᵀ ζ_i| ≤ δ sd(wᵀ ζ)`. -/
def EventE3 (tr : TruthSeq) (n q : ℕ) (δ : ℝ) (D : Data n (tr.p n)) : Prop :=
  ∀ w : Fin (tr.p n) → ℝ, #{j | w j ≠ 0} ≤ q →
    |((n : ℝ)⁻¹ * ∑ i : Fin n, (tr.wz n w (D i).1) ^ 2) - variance (tr.wz n w) (tr.Px n)|
      ≤ δ * variance (tr.wz n w) (tr.Px n) ∧
    |((n : ℝ)⁻¹ * ∑ i : Fin n, tr.wz n w (D i).1)|
      ≤ δ * Real.sqrt (variance (tr.wz n w) (tr.Px n))

end Cor2G
end SmcBvs
