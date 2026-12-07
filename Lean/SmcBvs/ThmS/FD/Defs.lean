import SmcBvs.ThmS.Statement
import SmcBvs.Dist.LemmaX.Defs
import SmcBvs.Dist.LemmaX.P1

/-!
# Theorem FD (`THM2.md` §4 Part C): lead-fixed definitions and statement

**Lead-fixed** (THM2 lead, 2026-12-07): the definitions in this file and the statement of `thmFD` are fixed by the
task lead; workers fill proofs only. A statement check is a whitespace-normalised diff of the declaration headers
against the fixing commit.

Frame (as Thm 1's Lemma X / DIST-1). A fixed **raw** design `X : Fin n → Fin p → ℝ`, coefficients `β`, unit noise
`ε ∼ N_n(0, I)` (`stdGaussPi n`), data `noiseData X β ε` (row `i` = `(Xᵢ, Xᵢᵀβ + εᵢ)`). The standardised design of
these data is `Xmat (DX X)` (it does not depend on the response); THM2's `θ* = D_x β` is `thetaVec (DX X) β`, its
`μ = X θ* = C Xʳ β` is `muVec (DX X) β`, its `S₀ = supp θ*` is `suppF β` (when no column is constant). THM2 Part C
states the class on the standardised pair `(X, θ*)`; here the same conditions are imposed on the standardised design
of the raw `X`, so that Part D Step 3 ("on `𝒜_n` the posterior is a fixed-design posterior") is definitional.

Cutoff: THM2's `m♯_n` (Lemma A.5(d)) is replaced by `msharp n p s₀ := mcut n p s₀ K 0`
`= min{K, s₀ + ⌈(s₀ log(2p) + ((s₀+2)/2) log(n+1))/log 2⌉}` (proof-route choice R4: it has the two properties the
proof uses, `R_m ≤ n^{-(s₀+2)/2}` and `m ≤ s₀ + C log n`, and Thm 1's window lemma `window_min_le` gives
`min{m + s₀, p} ≤ q_n`).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix

namespace SmcBvs
namespace TS

variable {n p : ℕ}

/-- The Gram matrix `G_T = X_Tᵀ X_T` of the standardised design of the raw design `X`. -/
def gramT (X : Fin n → Fin p → ℝ) (T : Finset (Fin p)) : Matrix T T ℝ :=
  (colSub (Xmat (DX X)) T)ᵀ * colSub (Xmat (DX X)) T

/-- `L_* = max{4 C_*(s₀,A), 32[s₀(A+1)+2]}` (`THM2.md` Part C, setting). -/
def Lstar (s0 : ℕ) (A : ℝ) : ℝ := max (4 * Cstar s0 A) (32 * ((s0 : ℝ) * (A + 1) + 2))

/-- The size cutoff `m♯` (route choice R4, module docstring). -/
def msharp (n p s0 : ℕ) : ℕ := mcut n p s0 (capK n p) 0

/-- **The class `𝒳_n(p)`** of `THM2.md` Part C, for the raw design `X` and coefficients `β`: every column
non-constant (so the standardised design is centred with squared column norms `N = n − 1`), `|S₀| = s₀ ≤ K`,
(E), (F_λ), (F_w). -/
structure FDClass (n p s0 : ℕ) (A M φ0 g0 : ℝ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) : Prop where
  nonconst : ∀ j, ¬ IsConstVec (xcol (DX X) j)
  card_S0 : (suppF β).card = s0
  S0_le_K : s0 ≤ capK n p
  /-- (E) `‖μ‖² ≤ n M` -/
  energy : ∑ i, muVec (DX X) β i ^ 2 ≤ n * M
  /-- (F_λ) `λ_min(G_{S₀∪J}) ≥ N φ₀²` for `J ∩ S₀ = ∅`, `|J| ≤ j₀` (`J = ∅` included) -/
  floor_lam : ∀ J : Finset (Fin p), Disjoint J (suppF β) → J.card ≤ j0sel A s0 →
    ((n : ℝ) - 1) * φ0 ^ 2 ≤ lambdaMin (gramT X (suppF β ∪ J))
  /-- (F_w) `λ_min(G_{S₀∪J}) ≥ g₀` for `J ∩ S₀ = ∅`, `|J| ≤ m♯` -/
  floor_w : ∀ J : Finset (Fin p), Disjoint J (suppF β) → J.card ≤ msharp n p s0 →
    g0 ≤ lambdaMin (gramT X (suppF β ∪ J))

/-- `J^samp = {j ∈ S₀ : θ*_j² ≥ c log n / (n φ₀²)}`. -/
def Jsamp (n : ℕ) (c φ0 : ℝ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) : Finset (Fin p) := by
  classical exact (suppF β).filter fun j => c * Real.log n / (n * φ0 ^ 2) ≤ thetaVec (DX X) β j ^ 2

/-- **BM(c)**: `min_{j∈S₀} θ*_j² ≥ c log n/(n φ₀²)`, i.e. `J^samp = S₀`. -/
def BM (n : ℕ) (c φ0 : ℝ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) : Prop :=
  ∀ j ∈ suppF β, c * Real.log n / (n * φ0 ^ 2) ≤ thetaVec (DX X) β j ^ 2

/-- `Z^(iv) = π(S ⊉ J^samp)`, set to 1 when the response is constant (`Cyʳ = 0`). -/
def Ziv (n : ℕ) (c φ0 : ℝ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) : ℝ := by
  classical exact if IsConstVec (yraw (noiseData X β ε)) then 1
    else postProb (noiseData X β ε) fun S _ _ => ¬ Jsamp n c φ0 X β ⊆ S

/-- `Z^(i) = 1 − π(S₀)`, set to 1 when the response is constant. -/
def Zi (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) : ℝ := by
  classical exact if IsConstVec (yraw (noiseData X β ε)) then 1
    else 1 - postModel (noiseData X β ε) (suppF β)

/-- **Theorem FD** (`THM2.md` Part C). There are `C_FD`, `n_FD` depending only on `(s₀, A, M, φ₀, g₀, c)` such that for
every `n ≥ n_FD`, every `2 ≤ p ≤ n^A` and every pair in the class: `E_e Z^(iv) ≤ C_FD r_n`, and under BM(c)
`E_e Z^(i) ≤ C_FD r_n`. -/
theorem thmFD (s0 : ℕ) (hs0 : 1 ≤ s0) {A M φ0 g0 c : ℝ} (hA : 1 ≤ A) (hM : 0 ≤ M) (hφ0 : 0 < φ0)
    (hφ1 : φ0 ≤ 1) (hg0 : 0 < g0) (hc : Lstar s0 A < c) :
    ∃ CFD : ℝ, ∃ nFD : ℕ, ∀ n : ℕ, nFD ≤ n → ∀ p : ℕ, 2 ≤ p → (p : ℝ) ≤ (n : ℝ) ^ A →
      ∀ (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ), FDClass n p s0 A M φ0 g0 X β →
        ∫⁻ ε, ENNReal.ofReal (Ziv n c φ0 X β ε) ∂(stdGaussPi n) ≤ ENNReal.ofReal (CFD * rN n) ∧
        (BM n c φ0 X β →
          ∫⁻ ε, ENNReal.ofReal (Zi X β ε) ∂(stdGaussPi n) ≤ ENNReal.ofReal (CFD * rN n)) := by
  sorry

end TS
end SmcBvs
