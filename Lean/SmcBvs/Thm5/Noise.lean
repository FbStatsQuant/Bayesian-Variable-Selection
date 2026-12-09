import SmcBvs.ThmS.Reduce
import SmcBvs.Dist.Dist1.Prod
import SmcBvs.Dist.Dist1.Meas
import SmcBvs.Dist.Dist1.Noise
import SmcBvs.Dist.LemmaX.NoiseAux2
import SmcBvs.Design.B2

/-!
# Theorem 5, Lemma `A7:improve`: noise units (C.3) and the noise parts (c), (d) of the good event (C.4)

Paper: `Manuscript/jrssb_draft/appendix/A7_thm5.tex`, step (C.3) "Noise units" (l.485–497), items (c), (d) of
(C.4) "The good event" (l.499–515), fact (E5) (l.368).

**Noise in noise units, read off the data.** For a truth `tr` (Theorem 2's objects) the noise of row `i`, in units of
`σ*`, is `noiseU tr n D i = (yʳᵢ − α* − xᵢᵀβ*)/σ*`, and `η = etaVec tr n D = C (ε/σ*)` is its centred version
(`C` the centring projection). Both are functions of the data set `D` and the truth, so every event of (C.4)
is an event of `D`.

**The data law as design × unit noise** (`law_eq_map`, `law_apply`): under A1 the map
`Ψ (X, e) = rows (Xᵢ, α* + Xᵢᵀβ* + σ* eᵢ)` is a measurable equivalence carrying
`(Pₓ)^{⊗n} ⊗ N(0, I_n)` to the data law, with `designOf (Ψ z) = z.1` and `noiseU (Ψ z) = z.2`. This is
"given the design, `ε/σ*` is a standard Gaussian vector independent of it" (A1), on **all** sets.

* (C.3) `kappa_smul_ystd`: `κ y = μ + η` with `μ = X t` (`X = Xmat D`, `t = tCoef`, supported on `S₀`),
  `tCoef_sq`: `t_j² = b_j² ŝ_j² / Var(x_j)`, `ytilde_dot`: `‖κ y‖² = κ²(n−1)`, `Qscore_ytilde`:
  `Q̃_S = κ² Q_S`; `nonconst_ae`: the response is non-constant almost surely.
* (C.4)(c) `eta_norm_tail`: `P(n + √n log n < ‖η‖²) ≤ 2/log² n` once `log n ≥ 16` (route: `LX.tail_N1` at
  `t = log n`, as noted in `REUSE_INVENTORY.md`, instead of Chebyshev; same event, same bound).
* (C.4)(d) `union_dir_le`: for any finite family of design-measurable directions, each a unit vector `⊥ 𝟙` or
  zero, `P(∃ k, τ < |h_k(X)ᵀη|) ≤ 2 |family| e^{−τ²/2}` (union bound given the design, (E5)).
  The concrete families of the paper: `hDir X S j = unitDir((I − P_S) x_j)`, `gDir tr n X S = unitDir((I − P_S) μ)`
  with `P_S = gramProj (X_S)` the inverse-Gram projection (measurable in the design, `= colProj (X_S)` whenever
  `det (X_Sᵀ X_S) ≠ 0`, `gramProj_eq_colProj`); the index set `Qidx S₀ u` of pairs `(S, j)` with
  `|Qidx| ≤ s 2ˢ (u+1) pᵘ` (`card_Qidx_le`); `dirs_tail` (all `2|𝒬|` directions at `τ_n`, failure `≤ 2/log n`);
  `tauSq_le` (`τ_n² ≤ 2u log(p√n)` for `n` large).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Matrix Finset

namespace SmcBvs
namespace T5

variable {n p : ℕ}

/-! ## Noise units -/

/-- The (raw) design part `(xᵢ)ᵢ` of a data set. -/
def designOf (D : Data n p) : Fin n → Fin p → ℝ := fun i => (D i).1

/-- The noise of the data set in units of `σ*`: `(yʳᵢ − α* − xᵢᵀβ*)/σ*` (paper: `ε/σ*`). -/
def noiseU (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) : Fin n → ℝ :=
  fun i => (yraw D i - tr.α n - ∑ j, (D i).1 j * tr.β n j) / tr.σ n

/-- `η = C ε / σ*`, the centred noise in noise units (paper (C.3)). -/
def etaVec (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) : Fin n → ℝ := LX.eC (noiseU tr n D)

/-- `t_j = ŝ_j β*_j / σ*` (paper (C.3); `ŝ_j = dcol D j`). -/
def tCoef (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) : Fin (tr.p n) → ℝ :=
  fun j => dcol D j * tr.β n j / tr.σ n

/-- `κ = ŝ_y / σ*` (paper (C.3)). -/
def kappa (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) : ℝ := sy D / tr.σ n

/-- `μ = X_{S₀} t = X t` (paper (C.3); `t` vanishes off `S₀`). -/
def muSig (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) : Fin n → ℝ := Xmat D *ᵥ tCoef tr n D

/-! ## The data law as design × unit noise -/

/-- `D ↦ affineY a c D` as a measurable equivalence (`c ≠ 0`). -/
def affEquiv (a c : ℝ) (hc : c ≠ 0) : Data n p ≃ᵐ Data n p where
  toFun := affineY a c
  invFun := scaleY a c
  left_inv D := by
    funext i
    simp only [scaleY, affineY]
    ext <;> simp [hc]
  right_inv D := affineY_scaleY hc a D
  measurable_toFun := by
    show Measurable (affineY (n := n) (p := p) a c)
    unfold affineY; fun_prop
  measurable_invFun := by
    show Measurable (scaleY (n := n) (p := p) a c)
    unfold scaleY; fun_prop

/-- `Ψ (X, e) = rows (Xᵢ, α* + Xᵢᵀβ* + σ* eᵢ)`. -/
def dataEquiv (tr : TruthSeq) (n : ℕ) (hσ : 0 < tr.σ n) :
    ((Fin n → Fin (tr.p n) → ℝ) × (Fin n → ℝ)) ≃ᵐ Data n (tr.p n) :=
  (D1.noiseEquiv (n := n) ((TS.PD.red tr).β n)).trans (affEquiv (tr.α n) (tr.σ n) hσ.ne')

/-- The product law `(Pₓ)^{⊗n} ⊗ N(0, I_n)` of (design, unit noise). -/
abbrev desNoiseLaw (tr : TruthSeq) (n : ℕ) : Measure ((Fin n → Fin (tr.p n) → ℝ) × (Fin n → ℝ)) :=
  (Measure.pi fun _ : Fin n => tr.Px n).prod (stdGaussPi n)

lemma designOf_dataEquiv (tr : TruthSeq) (n : ℕ) (hσ : 0 < tr.σ n)
    (z : (Fin n → Fin (tr.p n) → ℝ) × (Fin n → ℝ)) : designOf (dataEquiv tr n hσ z) = z.1 := by
  sorry

lemma noiseU_dataEquiv (tr : TruthSeq) (n : ℕ) (hσ : 0 < tr.σ n)
    (z : (Fin n → Fin (tr.p n) → ℝ) × (Fin n → ℝ)) : noiseU tr n (dataEquiv tr n hσ z) = z.2 := by
  sorry

lemma dataEquiv_symm_apply (tr : TruthSeq) (n : ℕ) (hσ : 0 < tr.σ n) (D : Data n (tr.p n)) :
    (dataEquiv tr n hσ).symm D = (designOf D, noiseU tr n D) := by
  sorry

/-- **A1 as design × unit noise.** The data law is the image of `(Pₓ)^{⊗n} ⊗ N(0, I_n)` under `Ψ`. -/
theorem law_eq_map {tr : TruthSeq} {P : ∀ n, Measure (Data n (tr.p n))} (hGL : GaussianLinearModel tr P)
    (n : ℕ) : P n = (desNoiseLaw tr n).map (dataEquiv tr n (hGL.σ_pos n)) := by
  sorry

/-- **Events of (design, noise in noise units)**, on all sets: `P(D : (X(D), ε(D)/σ*) ∈ E) = (Pₓ^{⊗n} ⊗ N(0,I))(E)`. -/
theorem law_apply {tr : TruthSeq} {P : ∀ n, Measure (Data n (tr.p n))} (hGL : GaussianLinearModel tr P)
    (n : ℕ) (E : Set ((Fin n → Fin (tr.p n) → ℝ) × (Fin n → ℝ))) :
    P n {D | (designOf D, noiseU tr n D) ∈ E} = desNoiseLaw tr n E := by
  sorry

lemma measurable_designOf : Measurable (designOf (n := n) (p := p)) := by
  unfold designOf; fun_prop

lemma measurable_noiseU (tr : TruthSeq) (n : ℕ) : Measurable (noiseU tr n) := by
  sorry

lemma measurable_etaVec (tr : TruthSeq) (n : ℕ) : Measurable (etaVec tr n) := by
  sorry

/-! ## (C.3) Noise units: deterministic identities -/

lemma tCoef_eq_zero_of_not_mem (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) {j : Fin (tr.p n)}
    (hj : j ∉ tr.S0 n) : tCoef tr n D j = 0 := by
  sorry

/-- `μ = C Xʳ β* / σ*` when the columns of `S₀` are not constant. -/
lemma muSig_eq (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) (hd : ∀ j ∈ tr.S0 n, dcol D j ≠ 0) :
    muSig tr n D = (tr.σ n)⁻¹ • muVec D (tr.β n) := by
  sorry

/-- `∑ᵢ ηᵢ = 0`. -/
lemma sum_etaVec (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) : ∑ i, etaVec tr n D i = 0 := by
  sorry

/-- **(C.3)** `ỹ := κ y = μ + η`. -/
theorem kappa_smul_ystd (tr : TruthSeq) (n : ℕ) (hn : 1 ≤ n) (hσ : tr.σ n ≠ 0) (D : Data n (tr.p n))
    (hd : ∀ j ∈ tr.S0 n, dcol D j ≠ 0) :
    kappa tr n D • ystd D = muSig tr n D + etaVec tr n D := by
  sorry

/-- **(C.3)** `t_j² = b_j² ŝ_j² / Var(x_j)` (`Var(x_j) ≠ 0`). -/
theorem tCoef_sq (tr : TruthSeq) (n : ℕ) (hσ : tr.σ n ≠ 0) (D : Data n (tr.p n)) (j : Fin (tr.p n))
    (hvar : tr.var n j ≠ 0) :
    tCoef tr n D j ^ 2 = tr.beff n j ^ 2 * dcol D j ^ 2 / tr.var n j := by
  sorry

/-- **(C.3)** `‖ỹ‖² = κ²(n − 1)`. -/
theorem ytilde_dot (tr : TruthSeq) (n : ℕ) (hn : 2 ≤ n) (D : Data n (tr.p n)) :
    (kappa tr n D • ystd D) ⬝ᵥ (kappa tr n D • ystd D) = kappa tr n D ^ 2 * ((n : ℝ) - 1) := by
  sorry

/-- **(C.3)** `Q̃_S = κ² Q_S` (scores computed from `ỹ`). -/
theorem Qscore_ytilde (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) :
    Qscore n (Aof D S) (kappa tr n D • ystd D) = kappa tr n D ^ 2 * QS D S := by
  sorry

/-- **(C.3)** The response is non-constant almost surely (`n ≥ 2`). -/
theorem const_null {tr : TruthSeq} {P : ∀ n, Measure (Data n (tr.p n))} (hGL : GaussianLinearModel tr P)
    {n : ℕ} (hn : 2 ≤ n) : P n {D | IsConstVec (yraw D)} = 0 := by
  sorry

theorem nonconst_ae {tr : TruthSeq} {P : ∀ n, Measure (Data n (tr.p n))} (hGL : GaussianLinearModel tr P)
    {n : ℕ} (hn : 2 ≤ n) : ∀ᵐ D ∂(P n), ¬ IsConstVec (yraw D) := by
  sorry

/-! ## (C.4)(c) The noise norm -/

/-- **(C.4)(c)** `P(n + √n log n < ‖η‖²) ≤ 2/log² n` for `log n ≥ 16`. -/
theorem eta_norm_tail {tr : TruthSeq} {P : ∀ n, Measure (Data n (tr.p n))} (hGL : GaussianLinearModel tr P)
    {n : ℕ} (hL : 16 ≤ Real.log n) :
    P n {D | (n : ℝ) + Real.sqrt n * Real.log n < etaVec tr n D ⬝ᵥ etaVec tr n D}
      ≤ ENNReal.ofReal (2 / Real.log n ^ 2) := by
  sorry

/-! ## (C.4)(d) Noise directions: the generic union bound given the design -/

/-- (E5) for a unit vector: `N(0,1)(τ < |·|) ≤ 2 e^{−τ²/2}` for the law of `hᵀe`, `e ∼ N(0, I)`. -/
lemma dir_tail_fixed {h : Fin n → ℝ} (hh : h = 0 ∨ h ⬝ᵥ h = 1) {τ : ℝ} (hτ : 0 ≤ τ) :
    stdGaussPi n {e | τ < |h ⬝ᵥ e|} ≤ ENNReal.ofReal (2 * Real.exp (-(τ ^ 2) / 2)) := by
  sorry

/-- **(C.4)(d), generic.** A finite family `h_k`, `k ∈ K`, of measurable functions of the raw design, each value a
unit vector orthogonal to `𝟙` or zero ("left out"): `P(∃ k ∈ K, τ < |h_k(X)ᵀ η|) ≤ 2 |K| e^{−τ²/2}`. -/
theorem union_dir_le {tr : TruthSeq} {P : ∀ n, Measure (Data n (tr.p n))} (hGL : GaussianLinearModel tr P)
    (n : ℕ) {ι : Type*} (K : Finset ι) (h : ι → (Fin n → Fin (tr.p n) → ℝ) → (Fin n → ℝ))
    (hmeas : ∀ k ∈ K, Measurable (h k))
    (hdir : ∀ k ∈ K, ∀ X, h k X = 0 ∨ (h k X ⬝ᵥ h k X = 1 ∧ ∑ i, h k X i = 0))
    {τ : ℝ} (hτ : 0 ≤ τ) :
    P n {D | ∃ k ∈ K, τ < |h k (designOf D) ⬝ᵥ etaVec tr n D|}
      ≤ ENNReal.ofReal (2 * K.card * Real.exp (-(τ ^ 2) / 2)) := by
  sorry

/-! ## (C.4)(d) The two concrete direction families -/

/-- `v/‖v‖` (`0` for `v = 0`). -/
def unitDir (v : Fin n → ℝ) : Fin n → ℝ := (Real.sqrt (v ⬝ᵥ v))⁻¹ • v

/-- The inverse-Gram projection `A (AᵀA)⁻¹ Aᵀ` (`= 0` when `AᵀA` is singular). -/
def gramProj {κ : Type*} [Fintype κ] [DecidableEq κ] (A : Matrix (Fin n) κ ℝ) : Matrix (Fin n) (Fin n) ℝ :=
  A * (Aᵀ * A)⁻¹ * Aᵀ

/-- The standardised design `X` of the raw design (`Xmat (DX X)`; `= Xmat D` for `X = designOf D`). -/
abbrev Xs (X : Fin n → Fin p → ℝ) : Matrix (Fin n) (Fin p) ℝ := Xmat (DX X)

/-- `(I − P_S) v` with `P_S = gramProj (X_S)`. -/
def resid (X : Fin n → Fin p → ℝ) (S : Finset (Fin p)) (v : Fin n → ℝ) : Fin n → ℝ :=
  v - gramProj (colSub (Xs X) S) *ᵥ v

/-- `t` as a function of the raw design. -/
def tDes (tr : TruthSeq) (n : ℕ) (X : Fin n → Fin (tr.p n) → ℝ) : Fin (tr.p n) → ℝ :=
  fun j => dcol (DX X) j * tr.β n j / tr.σ n

/-- `μ = X t` as a function of the raw design. -/
def muDes (tr : TruthSeq) (n : ℕ) (X : Fin n → Fin (tr.p n) → ℝ) : Fin n → ℝ := Xs X *ᵥ tDes tr n X

/-- `h_{S,j} = (I − P_S) x_j / ‖(I − P_S) x_j‖` (zero when the residual is zero). -/
def hDir (X : Fin n → Fin p → ℝ) (S : Finset (Fin p)) (j : Fin p) : Fin n → ℝ :=
  unitDir (resid X S (fun i => Xs X i j))

/-- `g_S = (I − P_S) μ / ‖(I − P_S) μ‖` (zero when the residual is zero). -/
def gDir (tr : TruthSeq) (n : ℕ) (X : Fin n → Fin (tr.p n) → ℝ) (S : Finset (Fin (tr.p n))) : Fin n → ℝ :=
  unitDir (resid X S (muDes tr n X))

lemma Xs_designOf (D : Data n p) : Xs (designOf D) = Xmat D := rfl

lemma muDes_designOf (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) :
    muDes tr n (designOf D) = muSig tr n D := rfl

lemma unitDir_cases (v : Fin n → ℝ) : unitDir v = 0 ∨ unitDir v ⬝ᵥ unitDir v = 1 := by
  sorry

/-- On a nonsingular Gram matrix the inverse-Gram projection is the orthogonal projection `colProj`. -/
theorem gramProj_eq_colProj {κ : Type*} [Fintype κ] [DecidableEq κ] (A : Matrix (Fin n) κ ℝ)
    (h : (Aᵀ * A).det ≠ 0) : gramProj A = colProj A := by
  sorry

lemma sum_resid (X : Fin n → Fin p → ℝ) (S : Finset (Fin p)) (v : Fin n → ℝ) (hv : ∑ i, v i = 0) :
    ∑ i, resid X S v i = 0 := by
  sorry

lemma measurable_gramProj {κ : Type*} [Fintype κ] [DecidableEq κ] :
    Measurable (fun A : Matrix (Fin n) κ ℝ => gramProj A) := by
  sorry

lemma measurable_Xs : Measurable (fun X : Fin n → Fin p → ℝ => Xs X) := by
  sorry

lemma measurable_hDir (S : Finset (Fin p)) (j : Fin p) : Measurable (fun X : Fin n → Fin p → ℝ => hDir X S j) := by
  sorry

lemma measurable_gDir (tr : TruthSeq) (n : ℕ) (S : Finset (Fin (tr.p n))) :
    Measurable (fun X : Fin n → Fin (tr.p n) → ℝ => gDir tr n X S) := by
  sorry

lemma hDir_cases (X : Fin n → Fin p → ℝ) (S : Finset (Fin p)) (j : Fin p) :
    hDir X S j = 0 ∨ (hDir X S j ⬝ᵥ hDir X S j = 1 ∧ ∑ i, hDir X S j i = 0) := by
  sorry

lemma gDir_cases (tr : TruthSeq) (n : ℕ) (X : Fin n → Fin (tr.p n) → ℝ) (S : Finset (Fin (tr.p n))) :
    gDir tr n X S = 0 ∨ (gDir tr n X S ⬝ᵥ gDir tr n X S = 1 ∧ ∑ i, gDir tr n X S i = 0) := by
  sorry

/-! ## (C.4)(d) The index set `𝒬_n` and the union bound at `τ_n` -/

/-- `𝒬 = {(A ∪ J, j) : A ⊊ S₀, J ∩ S₀ = ∅, |J| ≤ u, j ∈ S₀ \ A}`. -/
def Qidx (S0 : Finset (Fin p)) (u : ℕ) : Finset (Finset (Fin p) × Fin p) :=
  ((((S0.powerset.filter fun A => A ≠ S0) ×ˢ ((S0ᶜ).powerset.filter fun J => J.card ≤ u)) ×ˢ S0).filter
    fun x => x.2 ∉ x.1.1).image fun x => (x.1.1 ∪ x.1.2, x.2)

lemma mem_Qidx {S0 : Finset (Fin p)} {u : ℕ} {q : Finset (Fin p) × Fin p} :
    q ∈ Qidx S0 u ↔ ∃ A J : Finset (Fin p), A ⊂ S0 ∧ Disjoint J S0 ∧ J.card ≤ u ∧ q.1 = A ∪ J ∧
      q.2 ∈ S0 ∧ q.2 ∉ A := by
  sorry

/-- `|𝒬| ≤ s 2ˢ (u+1) pᵘ` (`|S₀| ≤ s`, `p ≥ 1`). -/
theorem card_Qidx_le {S0 : Finset (Fin p)} {s : ℕ} (hs : S0.card ≤ s) (u : ℕ) (hp : 1 ≤ p) :
    (Qidx S0 u).card ≤ s * 2 ^ s * (u + 1) * p ^ u := by
  sorry

/-- `τ_n² = 2 log(2|𝒬|) + 2 log log n`. -/
def tauSq (q : ℕ) (n : ℕ) : ℝ := 2 * Real.log (2 * q) + 2 * Real.log (Real.log n)

/-- **(C.4)(d) for the paper's families.** All `|h_{S,j}ᵀη|` and `|g_Sᵀη|`, `(S, j) ∈ Q`, are at most `τ`
off an event of probability `≤ 4|Q| e^{−τ²/2}`. -/
theorem dirs_union_le {tr : TruthSeq} {P : ∀ n, Measure (Data n (tr.p n))} (hGL : GaussianLinearModel tr P)
    (n : ℕ) (Q : Finset (Finset (Fin (tr.p n)) × Fin (tr.p n))) {τ : ℝ} (hτ : 0 ≤ τ) :
    P n {D | ∃ q ∈ Q, τ < |hDir (designOf D) q.1 q.2 ⬝ᵥ etaVec tr n D| ∨
        τ < |gDir tr n (designOf D) q.1 ⬝ᵥ etaVec tr n D|}
      ≤ ENNReal.ofReal (2 * (2 * Q.card) * Real.exp (-(τ ^ 2) / 2)) := by
  sorry

/-- **(C.4)(d) at `τ_n`.** With `τ_n² = 2 log(2|Q|) + 2 log log n`, the failure probability is `≤ 2/log n`
(`log n ≥ 1`). -/
theorem dirs_tail {tr : TruthSeq} {P : ∀ n, Measure (Data n (tr.p n))} (hGL : GaussianLinearModel tr P)
    {n : ℕ} (hL : 1 ≤ Real.log n) (Q : Finset (Finset (Fin (tr.p n)) × Fin (tr.p n))) :
    P n {D | ∃ q ∈ Q, Real.sqrt (tauSq Q.card n) < |hDir (designOf D) q.1 q.2 ⬝ᵥ etaVec tr n D| ∨
        Real.sqrt (tauSq Q.card n) < |gDir tr n (designOf D) q.1 ⬝ᵥ etaVec tr n D|}
      ≤ ENNReal.ofReal (2 / Real.log n) := by
  sorry

/-- **(C.4)(d), arithmetic.** If `|Q| ≤ s 2ˢ (u+1) pᵘ`, `u ≥ 1`, `p ≥ 1`, `log n ≥ 16` and
`log n ≥ 4 log(2 s 2ˢ (u+1) + 1)`, then `τ_n² ≤ 2u log(p√n)`. -/
theorem tauSq_le {s u q : ℕ} (hu : 1 ≤ u) (hp : 1 ≤ p) (hq : q ≤ s * 2 ^ s * (u + 1) * p ^ u)
    (hL : 16 ≤ Real.log n) (hL2 : 4 * Real.log (2 * (s * 2 ^ s * (u + 1) : ℕ) + 1) ≤ Real.log n) :
    tauSq q n ≤ 2 * u * Real.log (p * Real.sqrt n) := by
  sorry

end T5
end SmcBvs
