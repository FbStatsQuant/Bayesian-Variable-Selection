import SmcBvs.Prior.ModelPrior

/-!
# The capped `BB(1,p)` prior: [P1] `lem:prior` (a)–(e)

Source: [P1] = `Theory_work/Old_Projects/New_BVS_Headquarters/branch_snapshots/main@c4ef0dc/Docs/Theory/proofs/`
`T01_T02_contrast_dimension/PROOF_v3.tex`, Lemma `lem:prior` (l.113–137), and the line `∑_{k>m} q_k ≤ 2^{-m}`
of its proof of (c), used by W3-DIST `X.md` §4 (re-derived there, v0.3 P2-F4).

Notation: `w = wPrior p`, `q_k = C(p,k) w(k)`, `W_K = ∑_{k ≤ K} q_k`, `ϖ = varpi n p`. Throughout `1 ≤ p`
(at `p = 0`, `2p - 1` truncates to `0` in `ℕ` and (a) fails; the paper has `p ≥ 1`).

Statements written by the lead (fixed); proofs by the worker.
-/

noncomputable section
open scoped BigOperators
open Finset

namespace SmcBvs

/-- `q_k = C(p,k) w(k)`, the prior mass of all models of size `k` before the cap. -/
def qPrior (p k : ℕ) : ℝ := (Nat.choose p k : ℝ) * wPrior p k

/-- `W_K = ∑_{k ≤ K} q_k`, the normaliser of `ϖ`. -/
def WK (n p : ℕ) : ℝ := ∑ k ∈ range (capK n p + 1), qPrior p k

lemma varpi_eq (n p k : ℕ) : varpi n p k = wPrior p k / WK n p := rfl

lemma wPrior_pos (p k : ℕ) (hk : k ≤ 2 * p - 1) : 0 < wPrior p k := by
  sorry

/-- `lem:prior`(a), sum form: `∑_{k=0}^p C(p,k) w(k) = 1`. -/
theorem lem_prior_a_sum {p : ℕ} (hp : 1 ≤ p) : ∑ k ∈ range (p + 1), qPrior p k = 1 := by
  sorry

/-- `lem:prior`(a), consequence: `1/2 = w(0) ≤ W_K ≤ 1`. -/
theorem lem_prior_a_WK {p : ℕ} (n : ℕ) (hp : 1 ≤ p) : wPrior p 0 = 1 / 2 ∧ 1 / 2 ≤ WK n p ∧ WK n p ≤ 1 := by
  sorry

/-- `lem:prior`(b): `w(k+1)/w(k) = (k+1)/(2p-k-1)` for `0 ≤ k ≤ p-1`, written without division. -/
theorem lem_prior_b {p k : ℕ} (hp : 1 ≤ p) (hk : k ≤ p - 1) :
    wPrior p (k + 1) * (2 * (p : ℝ) - k - 1) = wPrior p k * ((k : ℝ) + 1) := by
  sorry

/-- The line in the proof of `lem:prior`(c) used by `X.md` §4: `∑_{k > m} q_k ≤ 2^{-m}` for every `m ≥ 0`. -/
theorem lem_prior_c_tail {p : ℕ} (hp : 1 ≤ p) (m : ℕ) :
    ∑ k ∈ (range (p + 1)).filter (fun k => m < k), qPrior p k ≤ (2 : ℝ)⁻¹ ^ m := by
  sorry

/-- `lem:prior`(c): `ϖ({S ∈ Ω : |S| > m}) ≤ 2^{1-m}` for every integer `m ≥ 0` (for `m < 0` the bound exceeds 1).
The mass of the models of size `k` in `Ω` is `C(p,k) ϖ(k)`. -/
theorem lem_prior_c {p : ℕ} (n : ℕ) (hp : 1 ≤ p) (m : ℕ) :
    ∑ k ∈ (range (capK n p + 1)).filter (fun k => m < k), (Nat.choose p k : ℝ) * varpi n p k
      ≤ 2 * (2 : ℝ)⁻¹ ^ m := by
  sorry

/-- `lem:prior`(d): if `s₀ ≤ K` then `ϖ(s₀) ≥ ½ (2p)^{-s₀}`. -/
theorem lem_prior_d {n p s0 : ℕ} (hp : 1 ≤ p) (hs : s0 ≤ capK n p) :
    1 / (2 * (2 * (p : ℝ)) ^ s0) ≤ varpi n p s0 := by
  sorry

/-- `lem:prior`(e): for `j ≥ 1` with `s₀ + j ≤ p`,
`C(p-s₀, j) w(s₀+j)/w(s₀) ≤ 2 C(s₀+j, j) 2^{-j} ≤ 2 (j+1)^{s₀} 2^{-j}`. -/
theorem lem_prior_e {p s0 j : ℕ} (hj : 1 ≤ j) (hsj : s0 + j ≤ p) :
    (Nat.choose (p - s0) j : ℝ) * (wPrior p (s0 + j) / wPrior p s0)
        ≤ 2 * (Nat.choose (s0 + j) j : ℝ) * (2 : ℝ)⁻¹ ^ j ∧
      2 * (Nat.choose (s0 + j) j : ℝ) * (2 : ℝ)⁻¹ ^ j ≤ 2 * ((j : ℝ) + 1) ^ s0 * (2 : ℝ)⁻¹ ^ j := by
  sorry

/-- Used in `X.md` §3 Step 4: `w(k)/w(k+1) = (2p-1-k)/(k+1) ≤ 2p` for `k + 1 ≤ p`. -/
theorem wPrior_ratio_le {p k : ℕ} (hk : k + 1 ≤ p) : wPrior p k ≤ 2 * p * wPrior p (k + 1) := by
  sorry

end SmcBvs
