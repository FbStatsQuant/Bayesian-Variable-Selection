import SmcBvs.Thm5.ScoreInsert
import SmcBvs.Thm5.Design
import SmcBvs.Thm5.Noise
import SmcBvs.Design.BR
import SmcBvs.Cor2G.DetFacts
import SmcBvs.Cor2G.Part1.Tools

/-!
# Theorem 5, Lemma `A7:improve`: the deterministic core (C.4)(b),(e)–(g), (C.5), (C.6), (C.7)

Source: `Manuscript/jrssb_draft/appendix/A7_thm5.tex`, Lemma `A7:improve` (l.438–646): consequences (b), (e),
(f), (g) of the good event (l.516–534), steps (C.5) "Denominator", (C.6) "Numerator", (C.7) "A missing true predictor
with a large signal amplitude" (l.536–578); elementary facts (E1), (E2), (E4) (l.353–367).

Everything here is a **deterministic** implication for one data set `D : Data n (tr.p n)` satisfying the conditions
`GoodData tr φ s u ε τ κbar n D` (the good event of (C.4) at one `n`: the design event of `A7:design` with window `u`
and level `ε`, the two noise bounds at threshold `τ`, a non-constant response, A2, A6 in the form
`∑_{S₀} b_j² ≤ κ̄/φ²`) and the numerical conditions `NCond s u φ ε n`.

Notation (paper → Lean).  `X = Xmat D`, `x_j = xIns D j`, `X_S = Aof D S`, `P_S = colProj (Aof D S)`,
`(I − P_S) v = rsd (Aof D S) v`; `μ = muSig tr n D`, `η = etaVec tr n D`, `ỹ = κ y = ytl tr D` (`= μ + η`);
`Q̃_S = QT tr D S`, `Δ̃_j = deltaY D S j ỹ`, `β₀ = beta0 tr D = 2 b₀ κ²`; `r(S) = rS tr D S`;
`α_j = alphaIns tr D S j = h_{S,j}ᵀ μ`; `λ_n` is replaced by its lower bound `lam = φ² − (s+u)ε` (`lamD`), which is
what the paper uses in (C.4)(a), (f) and (C.7a); `c_y = cyD s κbar φ`, `ϱ_n = rhoD c_y lam n`,
`ε_d = epsDd lam n`, `1 − ε₁ = oneMinusEps1 φ s u ε n`.

Main exported results (see the report of worker d4 for the exact list):
* A6 → `∑ b_j² ≤ κ̄/φ²`: `sum_beff_sq_le`.
* (b) `GoodData.mu_sq_le`; (e) `GoodData.ytl_sq_le`, `GoodData.beta0_le`; (f) `lamD_ge_half`, `one_le_g`,
  `epsDd_le`, `rhoD_le`; (g) `ell_ge_half`, `ell_le`, `epsD_le_dim`.
* feasibility `GoodData.insert_mem_Omega`.
* (C.5) `GoodData.denom_le`; (C.6) `GoodData.delta_ge`; (C.7) `GoodData.exists_jstar`, `GoodData.exists_jstar_beta`.
* scaling and the fit gain: `GoodData.fitGain_eq`, `GoodData.fitGain_ge`.

Route inside the steps.  (C.6): instead of the eigen-decomposition of `R_S`, the smoother sandwich
`Msmooth_le_scaled_proj` / `Msmooth_ge_proj_of_gram` gives `0 ⪯ R_S ⪯ P_S/((n+1) g)` (`Rm_nonneg`, `Rm_le`) with
`B_S = I − ((n+1)/n) M` (`Bm_eq`), hence the same bound `‖R_S‖ ≤ ε₀/g`, `g = (n−1) λ`.
(C.7): `j*` maximises `|(G̃ t_M)_j| = d_j |α_j|` as in the paper; (C.7a) is obtained from
`r(S) ≤ ‖t_M‖₁ d_{j*} |α_{j*}|`, `r(S) ≥ (n−1)λ ‖t_M‖₂²`, `d_j ≤ √(n−1)` and `‖t_M‖₂² ≥ min|t_j| ‖t_M‖₁`, which
avoids the `√|M|` step but gives the same displayed bound; (C.7b) as in the paper.
-/

set_option linter.unusedSectionVars false

noncomputable section
open Matrix Finset MeasureTheory

namespace SmcBvs

namespace T5

/-! ## Generic linear algebra -/

section Generic

variable {n : ℕ} {κ : Type*} [Fintype κ] [DecidableEq κ]

/-- `(I − P_A) v`. -/
def rsd (A : Matrix (Fin n) κ ℝ) (v : Fin n → ℝ) : Fin n → ℝ := v - colProj A *ᵥ v

lemma rsd_dot_rsd_le (A : Matrix (Fin n) κ ℝ) (v : Fin n → ℝ) : rsd A v ⬝ᵥ rsd A v ≤ v ⬝ᵥ v := by
  sorry

lemma proj_dot_le (A : Matrix (Fin n) κ ℝ) (v : Fin n → ℝ) :
    (colProj A *ᵥ v) ⬝ᵥ (colProj A *ᵥ v) ≤ v ⬝ᵥ v := by
  sorry

/-- `uᵀ(I − P)v = ((I − P)u)ᵀ((I − P)v)`. -/
lemma dot_rsd (A : Matrix (Fin n) κ ℝ) (u v : Fin n → ℝ) : u ⬝ᵥ rsd A v = rsd A u ⬝ᵥ rsd A v := by
  sorry

/-- `((I − P)u)ᵀ v = ((I − P)u)ᵀ((I − P)v)`. -/
lemma rsd_dot (A : Matrix (Fin n) κ ℝ) (u v : Fin n → ℝ) : rsd A u ⬝ᵥ v = rsd A u ⬝ᵥ rsd A v := by
  sorry

lemma rsd_add (A : Matrix (Fin n) κ ℝ) (u v : Fin n → ℝ) : rsd A (u + v) = rsd A u + rsd A v := by
  sorry

lemma rsd_smul (A : Matrix (Fin n) κ ℝ) (c : ℝ) (v : Fin n → ℝ) : rsd A (c • v) = c • rsd A v := by
  sorry

lemma rsd_sum (A : Matrix (Fin n) κ ℝ) {ι : Type*} (s : Finset ι) (v : ι → Fin n → ℝ) :
    rsd A (∑ i ∈ s, v i) = ∑ i ∈ s, rsd A (v i) := by
  sorry

/-- `(I − P_A)(A θ) = 0`. -/
lemma rsd_col (A : Matrix (Fin n) κ ℝ) (θ : κ → ℝ) : rsd A (A *ᵥ θ) = 0 := by
  sorry

/-- A Gram floor `g > 0` makes `AᵀA` nonsingular. -/
lemma det_ne_zero_of_floor {A : Matrix (Fin n) κ ℝ} {g : ℝ} (hg : 0 < g)
    (h : ∀ w : κ → ℝ, g * (w ⬝ᵥ w) ≤ w ⬝ᵥ (Aᵀ * A) *ᵥ w) : (Aᵀ * A).det ≠ 0 := by
  sorry

/-- `X t = ∑_j t_j x_j`. -/
lemma mulVec_eq_sum_col {p : ℕ} (X : Matrix (Fin n) (Fin p) ℝ) (t : Fin p → ℝ) :
    X *ᵥ t = ∑ j, t j • colVecM X j := by
  sorry

/-- **(E2)** For `t` supported on `M`, `M ∩ S = ∅`, `M ∪ S ⊆ W` and the floor `g` on `W`:
`‖(I − P_S) X t‖² ≥ g ‖t‖²`. -/
lemma resid_floor {p : ℕ} (X : Matrix (Fin n) (Fin p) ℝ) {S M W : Finset (Fin p)} {g : ℝ} (hg : 0 ≤ g)
    (hW : GapSupp X W g) (hMS : Disjoint M S) (hsub : M ∪ S ⊆ W) (t : Fin p → ℝ)
    (ht : ∀ j, j ∉ M → t j = 0) :
    g * (t ⬝ᵥ t) ≤ rsd (colSub X S) (X *ᵥ t) ⬝ᵥ rsd (colSub X S) (X *ᵥ t) := by
  sorry

/-- **(E2), one column.** `‖(I − P_S) x_j‖² ≥ g` for `j ∉ S`, `S ∪ {j} ⊆ W`. -/
lemma resid_col_floor {p : ℕ} (X : Matrix (Fin n) (Fin p) ℝ) {S W : Finset (Fin p)} {j : Fin p} {g : ℝ}
    (hg : 0 ≤ g) (hW : GapSupp X W g) (hj : j ∉ S) (hsub : insert j S ⊆ W) :
    g ≤ rsd (colSub X S) (colVecM X j) ⬝ᵥ rsd (colSub X S) (colVecM X j) := by
  sorry

/-- The matrix `B = I − A (AᵀA + ε₀ I)⁻¹ Aᵀ` (`BIns D S = Bm n (Aof D S)`). -/
def Bm (n : ℕ) (A : Matrix (Fin n) κ ℝ) : Matrix (Fin n) (Fin n) ℝ :=
  1 - A * (Aᵀ * A + eps0 n • (1 : Matrix κ κ ℝ))⁻¹ * Aᵀ

/-- `R = B − (I − P_A)`. -/
def Rm (n : ℕ) (A : Matrix (Fin n) κ ℝ) : Matrix (Fin n) (Fin n) ℝ := Bm n A - (1 - colProj A)

/-- `B = I − ((n+1)/n) M`. -/
lemma Bm_eq (hn : 1 ≤ n) (A : Matrix (Fin n) κ ℝ) :
    Bm n A = 1 - (((n : ℝ) + 1) / n) • Msmooth n A := by
  sorry

lemma Bm_symm (hn : 1 ≤ n) (A : Matrix (Fin n) κ ℝ) : (Bm n A)ᵀ = Bm n A := by
  sorry

lemma Rm_symm (hn : 1 ≤ n) (A : Matrix (Fin n) κ ℝ) : (Rm n A)ᵀ = Rm n A := by
  sorry

/-- `R ⪰ 0`. -/
lemma Rm_nonneg (hn : 1 ≤ n) (A : Matrix (Fin n) κ ℝ) (v : Fin n → ℝ) : 0 ≤ v ⬝ᵥ Rm n A *ᵥ v := by
  sorry

/-- `R ⪯ P_A/((n+1) g)` under the Gram floor `g`. -/
lemma Rm_le (hn : 1 ≤ n) {g : ℝ} (hg : 0 < g) (A : Matrix (Fin n) κ ℝ)
    (hGg : ∀ w : κ → ℝ, g * (w ⬝ᵥ w) ≤ w ⬝ᵥ (Aᵀ * A) *ᵥ w) (v : Fin n → ℝ) :
    v ⬝ᵥ Rm n A *ᵥ v ≤ 1 / (((n : ℝ) + 1) * g) * ((colProj A *ᵥ v) ⬝ᵥ (colProj A *ᵥ v)) := by
  sorry

/-- `|uᵀ R v| ≤ ‖u‖ ‖v‖/((n+1) g)`. -/
lemma Rm_bilin (hn : 1 ≤ n) {g : ℝ} (hg : 0 < g) (A : Matrix (Fin n) κ ℝ)
    (hGg : ∀ w : κ → ℝ, g * (w ⬝ᵥ w) ≤ w ⬝ᵥ (Aᵀ * A) *ᵥ w) (u v : Fin n → ℝ) :
    |u ⬝ᵥ Rm n A *ᵥ v| ≤ 1 / (((n : ℝ) + 1) * g) * (Real.sqrt (u ⬝ᵥ u) * Real.sqrt (v ⬝ᵥ v)) := by
  sorry

/-- `uᵀ B v = ((I−P)u)ᵀ((I−P)v) + uᵀ R v`. -/
lemma Bm_dot (A : Matrix (Fin n) κ ℝ) (u v : Fin n → ℝ) :
    u ⬝ᵥ Bm n A *ᵥ v = rsd A u ⬝ᵥ rsd A v + u ⬝ᵥ Rm n A *ᵥ v := by
  sorry

/-- **(C.5), least-squares part.** With a Gram floor `g ≥ 1` on `A`:
`Q(Y) ≤ ‖(I − P_A) Y‖² + 2 ‖Y‖²/n`. -/
lemma Qscore_le_rsd (hn : 1 ≤ n) {g : ℝ} (hg : 1 ≤ g) (A : Matrix (Fin n) κ ℝ)
    (hGg : ∀ w : κ → ℝ, g * (w ⬝ᵥ w) ≤ w ⬝ᵥ (Aᵀ * A) *ᵥ w) (Y : Fin n → ℝ) :
    Qscore n A Y ≤ rsd A Y ⬝ᵥ rsd A Y + 2 * (Y ⬝ᵥ Y) / n := by
  sorry

/-- `v/‖v‖ ⬝ w` times `‖v‖` is `v ⬝ w`. -/
lemma dot_eq_sqrt_mul_unitDir (v w : Fin n → ℝ) :
    v ⬝ᵥ w = Real.sqrt (v ⬝ᵥ v) * (unitDir v ⬝ᵥ w) := by
  sorry

/-- **(C.5), residual part.** `‖(I−P)(μ+η)‖² ≤ r + 2 √r τ + ‖η‖²` when `|g_Sᵀ η| ≤ τ`,
`g_S = (I−P)μ/‖(I−P)μ‖`, `r = ‖(I−P)μ‖²`. -/
lemma rsd_sq_le (A : Matrix (Fin n) κ ℝ) (μ η : Fin n → ℝ) {τ : ℝ}
    (hτ : |unitDir (rsd A μ) ⬝ᵥ η| ≤ τ) :
    rsd A (μ + η) ⬝ᵥ rsd A (μ + η)
      ≤ rsd A μ ⬝ᵥ rsd A μ + 2 * Real.sqrt (rsd A μ ⬝ᵥ rsd A μ) * τ + η ⬝ᵥ η := by
  sorry

end Generic

/-! ## Scalar facts -/

/-- `ε_d = 4/(n λ²)`. -/
def epsDd (lam : ℝ) (n : ℕ) : ℝ := 4 / ((n : ℝ) * lam ^ 2)

/-- `ϱ_n = √c_y/(λ^{3/2} (n − 1))`. -/
def rhoD (cy lam : ℝ) (n : ℕ) : ℝ := Real.sqrt cy / (lam * Real.sqrt lam * ((n : ℝ) - 1))

/-- `λ = φ² − (s+u) ε`. -/
def lamD (φ : ℝ) (s u : ℕ) (ε : ℝ) : ℝ := φ ^ 2 - ((s : ℝ) + u) * ε

/-- `c_y = 4 s κ̄/φ² + 4`. -/
def cyD (s : ℕ) (κbar φ : ℝ) : ℝ := 4 * s * κbar / φ ^ 2 + 4

/-- `1 − ε₁ = (1 − (s+u)ε/φ²) √(1−ε) √((n−1)/n)`. -/
def oneMinusEps1 (φ : ℝ) (s u : ℕ) (ε : ℝ) (n : ℕ) : ℝ :=
  (1 - ((s : ℝ) + u) * ε / φ ^ 2) * Real.sqrt (1 - ε) * Real.sqrt (((n : ℝ) - 1) / n)

/-- **(C.6), denominator arithmetic.** `(1+1/n)(d² + 1/((n+1)λ)) + 1/n ≤ d²(1 + ε_d)` for `d² ≥ (n−1)λ`,
`0 < λ ≤ 1`, `n ≥ 2`. -/
lemma den_arith {n : ℕ} (hn : 2 ≤ n) {lam d2 : ℝ} (hl : 0 < lam) (hl1 : lam ≤ 1)
    (hd : ((n : ℝ) - 1) * lam ≤ d2) :
    (1 + 1 / (n : ℝ)) * (d2 + 1 / (((n : ℝ) + 1) * lam)) + 1 / n ≤ d2 * (1 + epsDd lam n) := by
  sorry

/-- **(f)** `ε_d ≤ 16/(n φ⁴)` when `λ ≥ φ²/2 > 0`. -/
lemma epsDd_le {n : ℕ} (hn : 1 ≤ n) {φ lam : ℝ} (hφ : 0 < φ) (hl : φ ^ 2 / 2 ≤ lam) :
    epsDd lam n ≤ 16 / ((n : ℝ) * φ ^ 4) := by
  sorry

/-- **(f)** `ϱ_n ≤ 2^{3/2} √c_y/(φ³ (n−1))` when `λ ≥ φ²/2 > 0`, `n ≥ 2`. -/
lemma rhoD_le {n : ℕ} (hn : 2 ≤ n) {φ lam cy : ℝ} (hφ : 0 < φ) (hl : φ ^ 2 / 2 ≤ lam) :
    rhoD cy lam n ≤ 2 * Real.sqrt 2 * Real.sqrt cy / (φ ^ 3 * ((n : ℝ) - 1)) := by
  sorry

/-- **(g)** `½ log n ≤ ℓ_n = log(p √n)` for `p ≥ 1`. -/
lemma ell_ge_half {n p : ℕ} (hn : 1 ≤ n) (hp : 1 ≤ p) :
    Real.log n / 2 ≤ Real.log ((p : ℝ) * Real.sqrt n) := by
  sorry

/-- **(g)** `ℓ_n ≤ (A + ½) log n` for `1 ≤ p ≤ n^A`. -/
lemma ell_le {n p : ℕ} (hn : 1 ≤ n) (hp : 1 ≤ p) {A : ℝ} (hpA : (p : ℝ) ≤ (n : ℝ) ^ A) :
    Real.log ((p : ℝ) * Real.sqrt n) ≤ (A + 1 / 2) * Real.log n := by
  sorry

/-- **(g)** Under A3, `ε_n ≤ C_D L² √((A+1) log n / n)` (`n ≥ 2`). -/
lemma epsD_le_dim {tr : TruthSeq} {A : ℝ} (hA : Dimension tr A) (L : ℝ) {n : ℕ} (hn : 2 ≤ n) :
    epsD tr L n ≤ CD * L ^ 2 * Real.sqrt ((A + 1) * Real.log n / n) := by
  sorry

/-! ## Data-level objects -/

section DataLevel

variable {n p : ℕ}

lemma Aof_eq_colSub (D : Data n p) (S : Finset (Fin p)) : Aof D S = colSub (Xmat D) S := rfl

lemma xIns_eq_colVecM (D : Data n p) (j : Fin p) : xIns D j = colVecM (Xmat D) j := rfl

lemma BIns_eq_Bm (D : Data n p) (S : Finset (Fin p)) : BIns D S = Bm n (Aof D S) := rfl

/-- `‖x_j‖² ≤ n − 1` (`= n − 1` for a non-constant column, `0` otherwise). -/
lemma xIns_dot_le (hn : 1 ≤ n) (D : Data n p) (j : Fin p) : xIns D j ⬝ᵥ xIns D j ≤ (n : ℝ) - 1 := by
  sorry

/-- `Δ` computed from a response `Y`: `(x_jᵀ B_S Y)²/((1+1/n) c_j + 1/n)` (`deltaIns D S j = deltaY D S j (ystd D)`). -/
def deltaY (D : Data n p) (S : Finset (Fin p)) (j : Fin p) (Y : Fin n → ℝ) : ℝ :=
  (xIns D j ⬝ᵥ BIns D S *ᵥ Y) ^ 2 / ((1 + 1 / (n : ℝ)) * cIns D S j + 1 / (n : ℝ))

lemma deltaY_ystd (D : Data n p) (S : Finset (Fin p)) (j : Fin p) : deltaY D S j (ystd D) = deltaIns D S j := rfl

lemma deltaY_smul (D : Data n p) (S : Finset (Fin p)) (j : Fin p) (c : ℝ) (Y : Fin n → ℝ) :
    deltaY D S j (c • Y) = c ^ 2 * deltaY D S j Y := by
  sorry

/-- `h_{S,j} = hDir` on a nonsingular `G_S`. -/
lemma hDir_designOf (D : Data n p) (S : Finset (Fin p)) (j : Fin p)
    (hdet : ((Aof D S)ᵀ * Aof D S).det ≠ 0) :
    hDir (designOf D) S j = unitDir (rsd (Aof D S) (xIns D j)) := by
  sorry

/-- `g_S = gDir` on a nonsingular `G_S`. -/
lemma gDir_designOf (tr : TruthSeq) (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n)))
    (hdet : ((Aof D S)ᵀ * Aof D S).det ≠ 0) :
    gDir tr n (designOf D) S = unitDir (rsd (Aof D S) (muSig tr n D)) := by
  sorry

end DataLevel

/-! ## A6 in the form `∑_{S₀} b_j² ≤ κ̄/φ²` ((C.4)(b), first sentence) -/

/-- **(b), first step.** A6 (`Var(xᵀβ*) ≤ κ̄ σ*²`) and the population floor `φ²` at `J = ∅`
(`λ_min Corr(x_{S₀}) ≥ φ²`) give `∑_{j ∈ S₀} b_j² ≤ κ̄/φ²`. -/
theorem sum_beff_sq_le (tr : TruthSeq) {κbar φ : ℝ} (n : ℕ) (hSNR : BoundedSNR tr κbar)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) (hvar : ∀ j, 0 < tr.var n j)
    (hσ : 0 < tr.σ n) (hφ : 0 < φ) (hκ : 0 ≤ κbar) (hne : (tr.S0 n).Nonempty)
    (hfl : φ ^ 2 ≤ lambdaMin (corrMat tr n (tr.S0 n))) :
    ∑ j ∈ tr.S0 n, tr.beff n j ^ 2 ≤ κbar / φ ^ 2 := by
  sorry

/-! ## The good data sets and the numerical conditions -/

/-- `ỹ = κ y`. -/
def ytl (tr : TruthSeq) {n : ℕ} (D : Data n (tr.p n)) : Fin n → ℝ := kappa tr n D • ystd D

/-- `Q̃_S`, the score of `ỹ`. -/
def QT (tr : TruthSeq) {n : ℕ} (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) : ℝ :=
  Qscore n (Aof D S) (ytl tr D)

/-- `β₀ = 2 b₀ κ²`. -/
def beta0 (tr : TruthSeq) {n : ℕ} (D : Data n (tr.p n)) : ℝ := 2 * b0 * kappa tr n D ^ 2

/-- `r(S) = ‖(I − P_S) μ‖²`. -/
def rS (tr : TruthSeq) {n : ℕ} (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) : ℝ :=
  rsd (Aof D S) (muSig tr n D) ⬝ᵥ rsd (Aof D S) (muSig tr n D)

/-- `α_j = h_{S,j}ᵀ μ`. -/
def alphaIns (tr : TruthSeq) {n : ℕ} (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) (j : Fin (tr.p n)) : ℝ :=
  unitDir (rsd (Aof D S) (xIns D j)) ⬝ᵥ muSig tr n D

/-- **The good event at one `n`** ((C.4)(a),(c),(d), with the standing conditions). -/
structure GoodData (tr : TruthSeq) (φ : ℝ) (s u : ℕ) (ε τ κbar : ℝ) (n : ℕ) (D : Data n (tr.p n)) : Prop where
  /-- (a) the design event of `A7:design`, window `u`, level `ε` -/
  design : D ∈ designEvent tr φ s u ε n
  /-- (c) `‖η‖² ≤ n + √n log n` -/
  eta_sq : etaVec tr n D ⬝ᵥ etaVec tr n D ≤ (n : ℝ) + Real.sqrt n * Real.log n
  /-- (d) the noise directions -/
  dirs : ∀ q ∈ Qidx (tr.S0 n) u, |hDir (designOf D) q.1 q.2 ⬝ᵥ etaVec tr n D| ≤ τ ∧
    |gDir tr n (designOf D) q.1 ⬝ᵥ etaVec tr n D| ≤ τ
  /-- non-constant response -/
  sy_ne : sy D ≠ 0
  /-- `σ* > 0` -/
  σ_pos : 0 < tr.σ n
  /-- A2 -/
  card_le : (tr.S0 n).card ≤ s
  /-- `1 ≤ s₀` -/
  one_le_card : 1 ≤ (tr.S0 n).card
  /-- A6 with the floor at `J = ∅` (`sum_beff_sq_le`) -/
  snr : ∑ j ∈ tr.S0 n, tr.beff n j ^ 2 ≤ κbar / φ ^ 2
  /-- `φ > 0` -/
  φ_pos : 0 < φ

/-- **The numerical conditions on `n`** used by (b), (e), (f), (C.5)–(C.7) and the feasibility of additions
(paper (C.10), item 1, without the tests on `τ_n`, `ℓ_n`). -/
def NCond (s u : ℕ) (φ ε : ℝ) (n : ℕ) : Prop :=
  3 ≤ n ∧ ε ≤ 1 / 2 ∧ ((s : ℝ) + u) * ε ≤ φ ^ 2 / 2 ∧ 2 * (s + u) ≤ n ∧
    Real.log n ≤ Real.sqrt n ∧ 1 ≤ ((n : ℝ) - 1) * (φ ^ 2 / 2)

/-- **(f)** `λ ≥ φ²/2`. -/
lemma lamD_ge_half {s u : ℕ} {φ ε : ℝ} {n : ℕ} (hN : NCond s u φ ε n) : φ ^ 2 / 2 ≤ lamD φ s u ε := by
  sorry

/-- **(f)** `(n − 1) λ ≥ 1`. -/
lemma one_le_g {s u : ℕ} {φ ε : ℝ} {n : ℕ} (hN : NCond s u φ ε n) : 1 ≤ ((n : ℝ) - 1) * lamD φ s u ε := by
  sorry

namespace GoodData

variable {tr : TruthSeq} {φ : ℝ} {s u : ℕ} {ε τ κbar : ℝ} {n : ℕ} {D : Data n (tr.p n)}

lemma eps_nonneg (hG : GoodData tr φ s u ε τ κbar n D) : 0 ≤ ε := by
  sorry

lemma ratio_ge (hG : GoodData tr φ s u ε τ κbar n D) (j : Fin (tr.p n)) :
    1 - ε ≤ dcol D j ^ 2 / tr.var n j := (designEvent_ratio hG.design j).1

lemma ratio_le (hG : GoodData tr φ s u ε τ κbar n D) (j : Fin (tr.p n)) :
    dcol D j ^ 2 / tr.var n j ≤ 1 + ε := (designEvent_ratio hG.design j).2

lemma var_ne (hG : GoodData tr φ s u ε τ κbar n D) (hε : ε < 1) (j : Fin (tr.p n)) : tr.var n j ≠ 0 := by
  sorry

lemma dcol_ne (hG : GoodData tr φ s u ε τ κbar n D) (hε : ε < 1) (j : Fin (tr.p n)) : dcol D j ≠ 0 := by
  sorry

lemma kappa_ne (hG : GoodData tr φ s u ε τ κbar n D) : kappa tr n D ≠ 0 := by
  sorry

/-- (C.3) `ỹ = μ + η`. -/
lemma ytl_eq (hG : GoodData tr φ s u ε τ κbar n D) (hn : 1 ≤ n) (hε : ε < 1) :
    ytl tr D = muSig tr n D + etaVec tr n D := by
  sorry

/-- `t_j² ≥ b_j² (1 − ε)`. -/
lemma tCoef_sq_ge (hG : GoodData tr φ s u ε τ κbar n D) (hε : ε < 1) (j : Fin (tr.p n)) :
    tr.beff n j ^ 2 * (1 - ε) ≤ tCoef tr n D j ^ 2 := by
  sorry

/-- `t_j² ≤ b_j² (1 + ε)`. -/
lemma tCoef_sq_le (hG : GoodData tr φ s u ε τ κbar n D) (hε : ε < 1) (j : Fin (tr.p n)) :
    tCoef tr n D j ^ 2 ≤ tr.beff n j ^ 2 * (1 + ε) := by
  sorry

/-- The window floor in the `GapSupp` form, `g = (n − 1) λ`. -/
lemma gapSupp (hG : GoodData tr φ s u ε τ κbar n D) (hn : 2 ≤ n) {J : Finset (Fin (tr.p n))}
    (hJ : Disjoint J (tr.S0 n)) (hJu : J.card ≤ u) :
    GapSupp (Xmat D) (tr.S0 n ∪ J) (((n : ℝ) - 1) * lamD φ s u ε) := by
  sorry

/-- **(b)** `‖μ‖² ≤ 2 s κ̄ n/φ²`. -/
theorem mu_sq_le (hG : GoodData tr φ s u ε τ κbar n D) (hn : 2 ≤ n) (hε : ε ≤ 1) :
    muSig tr n D ⬝ᵥ muSig tr n D ≤ 2 * s * κbar * n / φ ^ 2 := by
  sorry

/-- **(e)** `‖ỹ‖² ≤ c_y n`. -/
theorem ytl_sq_le (hG : GoodData tr φ s u ε τ κbar n D) (hN : NCond s u φ ε n) :
    ytl tr D ⬝ᵥ ytl tr D ≤ cyD s κbar φ * n := by
  sorry

/-- **(e)** `β₀ ≤ 0.04 c_y`. -/
theorem beta0_le (hG : GoodData tr φ s u ε τ κbar n D) (hN : NCond s u φ ε n) :
    beta0 tr D ≤ 0.04 * cyD s κbar φ := by
  sorry

lemma cyD_pos (hG : GoodData tr φ s u ε τ κbar n D) : 0 < cyD s κbar φ := by
  sorry

/-- **Feasibility.** Every addition `S ∪ {j}`, `j ∈ S₀ \ S`, stays in `Ω` (`n ≥ 2(s+u)`, all columns
retained). -/
theorem insert_mem_Omega (hG : GoodData tr φ s u ε τ κbar n D) (hN : NCond s u φ ε n)
    {S : Finset (Fin (tr.p n))} (hSu : (S \ tr.S0 n).card ≤ u) {j : Fin (tr.p n)} (hj : j ∈ tr.S0 n)
    (hjS : j ∉ S) : insert j S ∈ Omega D := by
  sorry

/-- `(S, j) ∈ 𝒬` for `j ∈ S₀ \ S`, `|S \ S₀| ≤ u`. -/
lemma mem_Qidx_of {S : Finset (Fin (tr.p n))} (hSu : (S \ tr.S0 n).card ≤ u) {j : Fin (tr.p n)}
    (hj : j ∈ tr.S0 n) (hjS : j ∉ S) : (S, j) ∈ Qidx (tr.S0 n) u := by
  sorry

/-- **(C.5) Denominator.** `β₀ + Q̃_S ≤ n + r(S) + √n log n + 2 √r(S) τ + 3 c_y`. -/
theorem denom_le (hG : GoodData tr φ s u ε τ κbar n D) (hN : NCond s u φ ε n)
    {S : Finset (Fin (tr.p n))} (hSu : (S \ tr.S0 n).card ≤ u) (hS0 : ¬ tr.S0 n ⊆ S) :
    beta0 tr D + QT tr D S ≤ (n : ℝ) + rS tr D S + Real.sqrt n * Real.log n
      + 2 * Real.sqrt (rS tr D S) * τ + 3 * cyD s κbar φ := by
  sorry

/-- **(C.6) Numerator.** For `j ∈ S₀ \ S`: `Δ̃_j ≥ (|α_j| − τ − ϱ_n)₊²/(1 + ε_d)`. -/
theorem delta_ge (hG : GoodData tr φ s u ε τ κbar n D) (hN : NCond s u φ ε n)
    {S : Finset (Fin (tr.p n))} (hSu : (S \ tr.S0 n).card ≤ u) {j : Fin (tr.p n)} (hj : j ∈ tr.S0 n)
    (hjS : j ∉ S) :
    max 0 (|alphaIns tr D S j| - τ - rhoD (cyD s κbar φ) (lamD φ s u ε) n) ^ 2
        / (1 + epsDd (lamD φ s u ε) n)
      ≤ deltaY D S j (ytl tr D) := by
  sorry

/-- **(C.7) A missing true predictor with a large signal amplitude.** One `j* ∈ S₀ \ S` satisfies both
(C.7a) `|α_{j*}| ≥ √(n−1) λ m` for every lower bound `m` of `|t_j|` on `S₀ \ S`, and
(C.7b) `|α_{j*}| ≥ √(λ r(S)/s)`. -/
theorem exists_jstar (hG : GoodData tr φ s u ε τ κbar n D) (hN : NCond s u φ ε n)
    {S : Finset (Fin (tr.p n))} (hSu : (S \ tr.S0 n).card ≤ u) (hS0 : ¬ tr.S0 n ⊆ S) :
    ∃ j ∈ tr.S0 n, j ∉ S ∧
      (∀ m : ℝ, (∀ k ∈ tr.S0 n, k ∉ S → m ≤ |tCoef tr n D k|) →
        Real.sqrt ((n : ℝ) - 1) * lamD φ s u ε * m ≤ |alphaIns tr D S j|) ∧
      Real.sqrt (lamD φ s u ε * rS tr D S / s) ≤ |alphaIns tr D S j| := by
  sorry

/-- Under A7′(b) at `n` (`BetaMinAt tr φ Cβ n`): `|t_j| ≥ C_β t_{n,p} √(1−ε)/φ` on `S₀`. -/
lemma tCoef_ge_betaMin (hG : GoodData tr φ s u ε τ κbar n D) (hε : ε < 1) {Cβ : ℝ}
    (hβ : BetaMinAt tr φ Cβ n) {k : Fin (tr.p n)} (hk : k ∈ tr.S0 n) :
    Cβ * tNp n (tr.p n) * Real.sqrt (1 - ε) / φ ≤ |tCoef tr n D k| := by
  sorry

/-- `√(n−1) λ C_β t_{n,p} √(1−ε)/φ = (1 − ε₁) φ C_β √ℓ_n`. -/
lemma amp_identity {φ : ℝ} (hφ : φ ≠ 0) {s u : ℕ} {ε Cβ : ℝ} {n p : ℕ} (hn : 1 ≤ n) :
    Real.sqrt ((n : ℝ) - 1) * lamD φ s u ε * (Cβ * tNp n p * Real.sqrt (1 - ε) / φ)
      = oneMinusEps1 φ s u ε n * (φ * Cβ * Real.sqrt (Real.log ((p : ℝ) * Real.sqrt n))) := by
  sorry

/-- **(C.7a) with A7′(b)**, and (C.7b), for the same `j*`. -/
theorem exists_jstar_beta (hG : GoodData tr φ s u ε τ κbar n D) (hN : NCond s u φ ε n) {Cβ : ℝ}
    (hβ : BetaMinAt tr φ Cβ n) {S : Finset (Fin (tr.p n))} (hSu : (S \ tr.S0 n).card ≤ u)
    (hS0 : ¬ tr.S0 n ⊆ S) :
    ∃ j ∈ tr.S0 n, j ∉ S ∧
      oneMinusEps1 φ s u ε n * (φ * Cβ * Real.sqrt (Real.log ((tr.p n : ℝ) * Real.sqrt n)))
        ≤ |alphaIns tr D S j| ∧
      Real.sqrt (lamD φ s u ε * rS tr D S / s) ≤ |alphaIns tr D S j| := by
  sorry

/-- **(C.3) scaling.** `(n/2) Δ_j/(2b₀ + Q_S) = (n/2) Δ̃_j/(β₀ + Q̃_S)`. -/
theorem fitGain_eq (hG : GoodData tr φ s u ε τ κbar n D) (S : Finset (Fin (tr.p n))) (j : Fin (tr.p n)) :
    (n : ℝ) / 2 * (deltaIns D S j / (2 * b0 + QS D S))
      = (n : ℝ) / 2 * (deltaY D S j (ytl tr D) / (beta0 tr D + QT tr D S)) := by
  sorry

/-- **The fit gain, (C.5) + (C.6).** For `j ∈ S₀ \ S`:
`(n/2) Δ_j/(2b₀ + Q_S) ≥ (n/2) [(|α_j| − τ − ϱ_n)₊²/(1 + ε_d)] / [n + r + √n log n + 2√r τ + 3 c_y]`. -/
theorem fitGain_ge (hG : GoodData tr φ s u ε τ κbar n D) (hN : NCond s u φ ε n)
    {S : Finset (Fin (tr.p n))} (hSu : (S \ tr.S0 n).card ≤ u) (hS0 : ¬ tr.S0 n ⊆ S) {j : Fin (tr.p n)}
    (hj : j ∈ tr.S0 n) (hjS : j ∉ S) :
    (n : ℝ) / 2 * (max 0 (|alphaIns tr D S j| - τ - rhoD (cyD s κbar φ) (lamD φ s u ε) n) ^ 2
        / (1 + epsDd (lamD φ s u ε) n)
        / ((n : ℝ) + rS tr D S + Real.sqrt n * Real.log n + 2 * Real.sqrt (rS tr D S) * τ
          + 3 * cyD s κbar φ))
      ≤ (n : ℝ) / 2 * (deltaIns D S j / (2 * b0 + QS D S)) := by
  sorry

end GoodData

end T5

end SmcBvs
