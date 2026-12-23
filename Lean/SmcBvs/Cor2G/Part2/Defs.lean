import SmcBvs.Cor2G.Statement

/-!
# Corollary 2G, Part II: shared definitions (`gramHn`, `TransferIneqK`, internal family `FamilyFG`)

Shared interfaces for Part II proof modules (`Part2/FamilyFG.lean`, `Part2/FGReductions.lean`, `Part2/FamilyFJ.lean`),
matching `A4_cor2g_part2.tex` and `Theory_work/Dept/short/c2g/PATH_GRAPH.md` §3.

`FamilyFG` is an internal proof definition (NOT a hypothesis of the corollary; Remark 5(c)).
-/

noncomputable section
open scoped BigOperators ENNReal Matrix
open MeasureTheory ProbabilityTheory Finset

namespace SmcBvs
namespace Cor2G

/-- Row `i` of the augmented data matrix `[1, X, y]`.
Index `0` is the constant column `1`; indices `1 .. p` are the raw candidate columns `X`;
index `p + 1` is the raw response `y`. -/
def rowAug {n p : ℕ} (D : Data n p) (i : Fin n) (a : Fin (p + 2)) : ℝ :=
  if h0 : a.val = 0 then 1
  else if h1 : a.val ≤ p then (D i).1 ⟨a.val - 1, by omega⟩
  else (D i).2

/-- The `(p + 2) × (p + 2)` sample Gram matrix `H_n := n⁻¹ [1, X, y]ᵀ [1, X, y]`. -/
def gramHn {n p : ℕ} (D : Data n p) : Matrix (Fin (p + 2)) (Fin (p + 2)) ℝ :=
  Matrix.of fun a b => ((n : ℝ)⁻¹) * ∑ i : Fin n, rowAug D i a * rowAug D i b

/-- **Inequality (K)** (`A4:K`, `COR2G.md` §4):
`P_n^H(B) ≤ C_K G_n^H(B)^γ + C_K e^{-c_K n}` for every measurable `B` and every `n ≥ n_K`. -/
def TransferIneqK (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n)))
    (CK cK γ : ℝ) (nK : ℕ) : Prop :=
  0 < CK ∧ 0 < cK ∧ 0 < γ ∧ γ ≤ 1 ∧
  ∀ (n : ℕ), nK ≤ n → ∀ B : Set (Matrix (Fin (tr.p n + 2)) (Fin (tr.p n + 2)) ℝ),
    MeasurableSet B →
    (P n).map gramHn B ≤
      ENNReal.ofReal CK * ((tr.iidLaw n).map gramHn B) ^ γ +
      ENNReal.ofReal (CK * Real.exp (-(cK * (n : ℝ))))

/-- `w = (1, W) ∈ ℝ^{k+1}`. -/
def fgWVec {k : ℕ} (W : Fin k → ℝ) : Fin (k + 1) → ℝ :=
  Fin.cons 1 W

/-- `E[w wᵀ]` for `w = (1, W)`. -/
def fgWWMat {k : ℕ} (μWV : Measure ((Fin k → ℝ) × ℝ)) : Matrix (Fin (k + 1)) (Fin (k + 1)) ℝ :=
  Matrix.of fun a b => ∫ p, fgWVec p.1 a * fgWVec p.1 b ∂μWV

/-- **Internal family (FG)** (`A4_cor2g_part2.tex`, subsection `A4:fam`; `COR2G.md` §5):
Gaussian-innovation candidates with a Gaussian-smoothed projection residual.
Fixed integer `k ≥ 0`, constants `C0 ≥ 0`, `c0 > 0`, `a0 ∈ (0, 1]`, none depending on `n`.
For every `n ≥ 2` (matching `Dimension` / D1), there exist:
* a joint probability law `μWV` of `(W, V) ∈ ℝ^k × ℝ` (with `‖W‖ ≤ C0`, `|V| ≤ C0` a.e., `λ_min E[w wᵀ] ≥ c0`
  where `w = (1, W) ∈ ℝ^{k+1}`),
* dimension `m : ℕ` for the standard Gaussian innovation `z ~ N(0, I_m)`,
* deterministic matrices `Bn : Matrix (Fin (k + 1)) (Fin (tr.p n)) ℝ`, `Ln : Matrix (Fin m) (Fin (tr.p n)) ℝ`,
* scalar `an : ℝ` with `a0 ≤ an`,
such that `U = V + an * e` (`e ~ N(0, 1)` independent of `(W, V, z)`) has `E[w U] = 0` and `E[U²] = 1`,
and `Q n` is the law of `(Bnᵀ w + Lnᵀ z, tr.trueMean n (Bnᵀ w + Lnᵀ z) + tr.σ n * U)`. -/
def FamilyFG (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
    (k : ℕ) (C0 c0 a0 : ℝ) : Prop :=
  0 ≤ C0 ∧ 0 < c0 ∧ 0 < a0 ∧ a0 ≤ 1 ∧
  ∀ n : ℕ, 2 ≤ n →
    ∃ (μWV : Measure ((Fin k → ℝ) × ℝ)) (m : ℕ)
      (Bn : Matrix (Fin (k + 1)) (Fin (tr.p n)) ℝ)
      (Ln : Matrix (Fin m) (Fin (tr.p n)) ℝ)
      (an : ℝ),
      IsProbabilityMeasure μWV ∧
      (∀ᵐ p ∂μWV, (∑ j : Fin k, p.1 j ^ 2) ≤ C0 ^ 2 ∧ |p.2| ≤ C0) ∧
      c0 ≤ lambdaMin (fgWWMat μWV) ∧
      a0 ≤ an ∧
      (∀ a : Fin (k + 1), ∫ p, fgWVec p.1 a * p.2 ∂μWV = 0) ∧
      (∫ p, p.2 ^ 2 ∂μWV) + an ^ 2 = 1 ∧
      Q n = (μWV.prod ((stdGaussPi m).prod (gaussianReal 0 1))).map fun q =>
        let w := fgWVec q.1.1
        let x := Bnᵀ *ᵥ w + Lnᵀ *ᵥ q.2.1
        let U := q.1.2 + an * q.2.2
        (x, tr.trueMean n x + tr.σ n * U)

end Cor2G
end SmcBvs
