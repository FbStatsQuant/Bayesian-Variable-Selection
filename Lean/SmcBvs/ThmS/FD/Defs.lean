import SmcBvs.ThmS.Statement
import SmcBvs.Dist.LemmaX.Defs

/-!
# Theorem FD (`A2_thm2.tex` Part C): definitions of the class and the losses

Interface frozen in `Lean/tasks/P1B_THM12/SIGNATURES_R0R2.md` §3A (R2 port, `W_C2A.md` §6).

Frame (as Thm 1's Lemma X / DIST-1). A fixed **raw** design `X : Fin n → Fin p → ℝ`, coefficients `β`, unit noise
`ε ∼ N_n(0, I)` (`stdGaussPi n`), data `noiseData X β ε` (row `i` = `(Xᵢ, Xᵢᵀβ + εᵢ)`). The standardised design of
these data is `Xmat (DX X)` (it does not depend on the response); the paper's `θ* = D_x β` is `thetaVec (DX X) β`, its
`μ = X θ*` is `muVec (DX X) β`, its `S₀ = supp θ*` is `suppF β` (when no column is constant).

**The class `𝒳_n(p)`** is the set of `(X, θ*, q, J°)` with a window `q` and a target `J° ⊆ S₀` satisfying
(W) `s₀ ≤ q ≤ min{p, C_w log n}` and (`q = p` or `2^q ≥ n^{s₀(A+1)+1}`); (E; `M`) `‖μ‖² ≤ nM`;
(F; `g₀, q`) `λ_min(G_T) ≥ g₀` for `1 ≤ |T| ≤ q`; (SIG) `min_γ ‖μ − X_S γ‖² ≥ 4c log n` for every `S ⊉ J°` with
`|S \ S₀| ≤ j₀` and `|S ∪ S₀| ≤ q`; it is `FDClassW`.

The earlier class `FDClass` (with `msharp`, `Jsamp`, `BM`) is kept unchanged because Corollary 3 uses it.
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

/-- `L_* = max{4 C_*(s₀,A), 32[s₀(A+1)+2]}` (`A2_thm2.tex` Part C, setting). -/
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

/-- **The class `𝒳_n(p)`** of `A2_thm2.tex` Part C, for the raw design `X`, coefficients `β`, window `q` and target
`J`: every column non-constant, `|S₀| = s₀ ≤ K`, `J ⊆ S₀`, (W), (E; `M`), (F; `g₀, q`) and (SIG). -/
structure FDClassW (n p s0 q : ℕ) (A M g0 c Cw : ℝ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ)
    (J : Finset (Fin p)) : Prop where
  nonconst : ∀ j, ¬ IsConstVec (xcol (DX X) j)
  card_S0 : (suppF β).card = s0
  S0_le_K : s0 ≤ capK n p
  J_sub : J ⊆ suppF β
  /-- (W), lower end: `s₀ ≤ q` -/
  window_lo : s0 ≤ q
  /-- (W), upper end: `q ≤ min{p, C_w log n}` -/
  window_hi : q ≤ p ∧ (q : ℝ) ≤ Cw * Real.log n
  /-- (W), tail: `q = p` or `2^q ≥ n^{s₀(A+1)+1}` -/
  window_tail : q = p ∨ (n : ℝ) ^ ((s0 : ℝ) * (A + 1) + 1) ≤ (2 : ℝ) ^ q
  /-- (E; `M`) `‖μ‖² ≤ n M` -/
  energy : ∑ i, muVec (DX X) β i ^ 2 ≤ n * M
  /-- (F; `g₀, q`) `λ_min(G_T) ≥ g₀` for `1 ≤ |T| ≤ q` -/
  floor : ∀ T : Finset (Fin p), T.Nonempty → T.card ≤ q → g0 ≤ lambdaMin (gramT X T)
  /-- (SIG) `min_γ ‖μ − X_S γ‖² ≥ 4c log n` for `S ⊉ J`, `|S \ S₀| ≤ j₀`, `|S ∪ S₀| ≤ q` -/
  sig : ∀ S : Finset (Fin p), ¬ J ⊆ S → (S \ suppF β).card ≤ j0sel A s0 → (S ∪ suppF β).card ≤ q →
    ∀ γ : S → ℝ, 4 * c * Real.log n ≤
      (muVec (DX X) β - colSub (Xmat (DX X)) S *ᵥ γ) ⬝ᵥ
        (muVec (DX X) β - colSub (Xmat (DX X)) S *ᵥ γ)

/-- `J^samp = {j ∈ S₀ : θ*_j² ≥ c log n / (n φ₀²)}`. -/
def Jsamp (n : ℕ) (c φ0 : ℝ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) : Finset (Fin p) := by
  classical exact (suppF β).filter fun j => c * Real.log n / (n * φ0 ^ 2) ≤ thetaVec (DX X) β j ^ 2

/-- **BM(c)**: `min_{j∈S₀} θ*_j² ≥ c log n/(n φ₀²)`, i.e. `J^samp = S₀`. -/
def BM (n : ℕ) (c φ0 : ℝ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) : Prop :=
  ∀ j ∈ suppF β, c * Real.log n / (n * φ0 ^ 2) ≤ thetaVec (DX X) β j ^ 2

/-- `Z^(iv) = π(S ⊉ J)`, set to 1 when the response is constant (`Cyʳ = 0`). -/
def Ziv (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (J : Finset (Fin p)) (ε : Fin n → ℝ) : ℝ := by
  classical exact if IsConstVec (yraw (noiseData X β ε)) then 1
    else postProb (noiseData X β ε) fun S _ _ => ¬ J ⊆ S

/-- `Z^(i) = 1 − π(S₀)`, set to 1 when the response is constant. -/
def Zi (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) : ℝ := by
  classical exact if IsConstVec (yraw (noiseData X β ε)) then 1
    else 1 - postModel (noiseData X β ε) (suppF β)

end TS
end SmcBvs
