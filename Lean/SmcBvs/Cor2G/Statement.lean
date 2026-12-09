import SmcBvs.ThmS.Statement
import SmcBvs.Probability.Gaussian

/-!
# Corollary 2G (`cor:manyG`): non-Gaussian residuals — Lean statement (CP1)

Signed text: `Theory_work/Dept/b1/COR2G.md` §A–§B (verbatim from `phase1/PROPOSAL_FINAL.md` §3, SIGNED 2026-12-06 by
HQ under owner delegation), `Theory_work/LEDGER.md` (rows L-03 … L-07, L-10, L-28 … L-33, L-43, and Notes 3, 5, 6, 7),
and manuscript `Manuscript/jrssb_draft/sections/04_main_results.tex` (`\label{cor:manyG}`),
`sections/03_assumptions.tex`, and appendix §A.5 (`appendix/A4_cor2g_part1.tex` + `A4_cor2g_part2.tex`, `\label{app:cor2g}`).

Line-by-line fidelity map and Note 7 non-claims checklist: `Lean/CP1_cor2g.md`.

## Conventions and reuse
* Candidate setting: `tr : TruthSeq` carries the candidate dimension `tr.p n = |𝒞_n|`, the candidate design marginal
  `tr.Px n = P_{x_𝒞}`, and the best linear predictor `(tr.α n, tr.β n, tr.σ n) = (α_𝒞, β^𝒞, σ_𝒞)` of `y` from `x_𝒞`
  under the row law `Q n` (`CandidateProjection`, Assumption A9″ / L-28). Thus:
  - A10 (`|S₀^𝒞| ≤ s_𝒞`) is `Sparsity tr sC`;
  - A3–A6 for the candidate problem are `Dimension tr A`, `SubGaussian tr L`, `NoNearCollinearity tr cψ`, `BoundedSNR tr κbar`;
  - A7′(a), A7′(b), `J_n` are `SmallSetFloor tr A φ`, `BetaMinAt tr φ Cβ n`, `Jsel tr φ Cβ n`;
  - `f₀ = P_{x_𝒞}(dx) φ(y; α_𝒞 + xᵀβ^𝒞, σ_𝒞²)` gives `d_H(f, f₀) = dH tr n D S θ v`;
  - the Gaussian reference experiment `G_n` of Part II is `tr.iidLaw n`.
* Probabilities of data events are outer measures (`P n S`; Decision L-3). Exceptional data sets (`Exceptional D`:
  `p_ret < 2` or constant response) count as failures in every probability statement.
* Expectations of nonnegative quantities in `(R1)` and `(R2)` use lower Lebesgue integrals `∫⁻` (Decision L-4), so
  non-integrability evaluates to `∞` and cannot vacuously satisfy an upper bound.
* No `variable` blocks or hidden instances are used; every hypothesis is explicit in every main theorem.
* Note 7 non-claims (explicitly NOT claimed here):
  1. no model-size clause `|S| > |S₀^𝒞| + C₁ M` in Part I(i) or Part II(i);
  2. no expectation bound `E*{1 - Π(S₀^𝒞 ∣ D_n^𝒞)} ≤ C_E r_n` in Part I(ii)(b) or Part II(ii)(b);
  3. no rate `P*(HPM = MPM = S₀^𝒞) ≥ 1 - 2 C_E r_n` in Part I(ii)(b) or Part II(ii)(b) (only the limit `→ 1`);
  4. Part I concerns only the size-capped posterior `Π^w`, making no claim about the uncapped posterior `Π`.
-/

noncomputable section
open scoped BigOperators ENNReal Matrix
open MeasureTheory ProbabilityTheory Finset

namespace SmcBvs

/-! ## Candidate projection framework (A9″, L-28) -/

/-- Population covariance matrix `Var(x_𝒞)` of the candidate vector under `tr.Px n`. -/
def covMat (tr : TruthSeq) (n : ℕ) : Matrix (Fin (tr.p n)) (Fin (tr.p n)) ℝ :=
  Matrix.of fun j k => ∫ x, (x j - tr.mean n j) * (x k - tr.mean n k) ∂(tr.Px n)

/-- The candidate projection residual `ε_𝒞 = y - α_𝒞 - x_𝒞ᵀ β^𝒞` on a single observation `(x, y)`. -/
def candRes (tr : TruthSeq) (n : ℕ) (z : (Fin (tr.p n) → ℝ) × ℝ) : ℝ :=
  z.2 - tr.trueMean n z.1

/-- The standardised candidate projection residual `ε_𝒞 / σ_𝒞` on a single observation `(x, y)`. -/
def stdRes (tr : TruthSeq) (n : ℕ) (z : (Fin (tr.p n) → ℝ) × ℝ) : ℝ :=
  candRes tr n z / tr.σ n

/-- **A9″ (Candidate projection framework, L-28).** For a deterministic candidate set `𝒞 = 𝒞_n` of size `tr.p n`,
the pairs `(x_{𝒞,i}, y_i)` are i.i.d. copies of `Q n`, `E y² < ∞`, `E ‖x_𝒞‖² < ∞`, `Var(x_𝒞)` is nonsingular,
`(tr.α n, tr.β n)` is the unique best linear predictor (characterised by the normal equations `E[ε_𝒞] = 0`,
`E[x_j ε_𝒞] = 0`), and `σ_𝒞² = E[ε_𝒞²] > 0` (`tr.σ n > 0`). -/
structure CandidateProjection (tr : TruthSeq)
    (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
    (P : ∀ n, Measure (Data n (tr.p n))) : Prop where
  Q_prob : ∀ n, IsProbabilityMeasure (Q n)
  law : ∀ n, P n = Measure.pi (fun _ : Fin n => Q n)
  Px_eq : ∀ n, (Q n).map Prod.fst = tr.Px n
  y_memLp : ∀ n, MemLp (fun z : (Fin (tr.p n) → ℝ) × ℝ => z.2) 2 (Q n)
  x_memLp : ∀ n (j : Fin (tr.p n)), MemLp (fun z : (Fin (tr.p n) → ℝ) × ℝ => z.1 j) 2 (Q n)
  cov_nonsing : ∀ n, (covMat tr n).det ≠ 0
  σ_pos : ∀ n, 0 < tr.σ n
  res_mean_zero : ∀ n, ∫ z, candRes tr n z ∂(Q n) = 0
  res_orth : ∀ n (j : Fin (tr.p n)), ∫ z, z.1 j * candRes tr n z ∂(Q n) = 0
  res_var_eq : ∀ n, ∫ z, candRes tr n z ^ 2 ∂(Q n) = tr.σ n ^ 2

/-! ## Size-capped posterior `Π^w` and Part I quantities -/

/-- The size-capped posterior `Π^w(E ∣ D_n) := Π(E ∣ |S| ≤ m, D_n)`. On every non-exceptional data set `∅ ∈ Ω` has
`|∅| = 0 ≤ m`, so the denominator is strictly positive and finite; this equals both conditioning `postProb` on
`|S| ≤ m` and running the method with model-size cap `min(m, K_cap)`. -/
def postProbCap {n p : ℕ} (D : Data n p) (m : ℕ) (E : DrawEvent p) : ℝ :=
  (postNum D (fun S θ v => S.card ≤ m ∧ E S θ v) /
   postNum D (fun S _ _ => S.card ≤ m)).toReal

/-- `Π^w(S ∣ D_n)` for a set `S` of raw candidates (zero outside `Ω` or if `|S| > m`). -/
def postModelCap {n p : ℕ} (D : Data n p) (m : ℕ) (S : Finset (Fin p)) : ℝ :=
  postProbCap D m fun S' _ _ => S' = S

/-- `PIP^w_j = Π^w(j ∈ S ∣ D_n)`. -/
def pipCap {n p : ℕ} (D : Data n p) (m : ℕ) (j : Fin p) : ℝ :=
  postProbCap D m fun S _ _ => j ∈ S

/-- `MPM^w = {j : PIP^w_j > 1/2}`. -/
def mpmCap {n p : ℕ} (D : Data n p) (m : ℕ) : Finset (Fin p) := by
  classical exact univ.filter fun j => 1 / 2 < pipCap D m j

/-- `S` is a highest-probability model under `Π^w`: a maximiser of `Π^w(· ∣ D_n)` over all subsets of raw candidates. -/
def IsHPMCap {n p : ℕ} (D : Data n p) (m : ℕ) (S : Finset (Fin p)) : Prop :=
  ∀ T : Finset (Fin p), postModelCap D m T ≤ postModelCap D m S

/-- `ϑ := 1/2 - A(ϰ - 1)` (Part I setting). -/
def thetaKappa (A varkappa : ℝ) : ℝ := 1 / 2 - A * (varkappa - 1)

/-- `r_{n,ϰ} := p^{ϰ - 1} √((log n)^ϰ / n)` (Part I setting). At `ϰ = 1` (for `n ≥ 1`, `p ≥ 1`), `r_{n,1} = r_n`. -/
def rNKappa (n p : ℕ) (varkappa : ℝ) : ℝ :=
  (p : ℝ) ^ (varkappa - 1) * Real.sqrt ((Real.log n) ^ varkappa / n)

/-- `j₀^ϰ(A, ϰ, k) := ⌈(2A + 1) k / (1 - 2A(ϰ - 1))⌉ + 1` (Part I setting, L-31). At `ϰ = 1`, `j₀^1 = j₀`. -/
def j0kappa (A varkappa : ℝ) (k : ℕ) : ℕ :=
  ⌈(2 * A + 1) * (k : ℝ) / (1 - 2 * A * (varkappa - 1))⌉₊ + 1

/-! ## Part I assumptions: (R1), (R2), A7′^ϰ(a) (L-29, L-30, L-31) -/

/-- **(R1) Sub-Gaussian residual (L-29).** For a fixed `K ≥ 1` (hypothesised on the theorem),
`E exp(t ε_𝒞 / σ_𝒞) ≤ exp(K² t² / 2)` for every `t ∈ ℝ` (lower Lebesgue integral, Decision L-4). -/
structure SubGaussianResidual (tr : TruthSeq)
    (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)) (K : ℝ) : Prop where
  mgf_le : ∀ (n : ℕ) (t : ℝ),
    ∫⁻ z, ENNReal.ofReal (Real.exp (t * stdRes tr n z)) ∂(Q n)
      ≤ ENNReal.ofReal (Real.exp (K ^ 2 * t ^ 2 / 2))

/-- **(R2) Bounded score variance (L-30).** For a fixed `ϰ` with `1 ≤ ϰ < 1 + 1/(2A)` (hypothesised on the theorem),
for every fixed `c > 0` there is `n_c` such that `E[(wᵀ ζ_𝒞)² ε_𝒞²] ≤ ϰ σ_𝒞² Var(wᵀ ζ_𝒞)` for all `n ≥ n_c` and
every `w` supported on at most `c log n` candidates (lower Lebesgue integral on the LHS, Decision L-4). -/
structure BoundedScoreVar (tr : TruthSeq)
    (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ)) (varkappa : ℝ) : Prop where
  score_var_le : ∀ c : ℝ, 0 < c → ∃ nc : ℕ, ∀ n : ℕ, nc ≤ n → ∀ w : Fin (tr.p n) → ℝ,
    (#{j | w j ≠ 0} : ℝ) ≤ c * Real.log n →
    ∫⁻ z, ENNReal.ofReal ((tr.wz n w z.1) ^ 2 * (candRes tr n z) ^ 2) ∂(Q n)
      ≤ ENNReal.ofReal (varkappa * tr.σ n ^ 2 * variance (tr.wz n w) (tr.Px n))

/-- **A7′^ϰ(a) (Small-set floor on the enlarged window, L-31).** `λ_min{Corr(x_{S₀^𝒞 ∪ J})} ≥ φ²` for every set `J`
of at most `j₀^ϰ` candidates outside `S₀^𝒞`. At `ϰ = 1` this is `SmallSetFloor tr A φ` (A7′(a)). -/
structure SmallSetFloorKappa (tr : TruthSeq) (A varkappa φ : ℝ) : Prop where
  floor : ∀ (n : ℕ) (J : Finset (Fin (tr.p n))), Disjoint J (tr.S0 n) →
    J.card ≤ j0kappa A varkappa (tr.S0 n).card → φ ^ 2 ≤ lambdaMin (corrMat tr n (tr.S0 n ∪ J))

/-! ## Part II: Theorem 1 reference-constant predicate and the three families (FG-0), (FG-H), (FJ) -/

/-- `(cHref, M0)` are valid Theorem 1 density-contraction constants for `(s, A, L, c_ψ, κ̄)` (cf. `thm_th_dist_density`
in `ThmD/Proof.lean`). Part II(i) quantifies over every such pair `(cHref, M0)`, so it applies to Theorem 1's own
constants without exposing internal proof definitions. -/
def IsThm1DistConst (s : ℕ) (A L cψ κbar cHref M0 : ℝ) : Prop :=
  0 < cHref ∧ 1 ≤ M0 ∧
  ∀ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))),
    GaussianLinearModel tr P → Sparsity tr s → Dimension tr A →
    SubGaussian tr L → NoNearCollinearity tr cψ → BoundedSNR tr κbar →
    ∀ M : ℝ, M0 ≤ M → ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
      P n {D | Exceptional D ∨
          (n : ℝ) ^ (-(cHref * M)) < postProb D (fun S θ v => epsN M n < dH tr n D S θ v)}
        ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cHref * M)))

/-- The three values `-1, 0, 1` taken by the discrete candidate `W` of `(FG-0)`, indexed by `Fin 3`. -/
def fg0Code : Fin 3 → ℝ := ![-1, 0, 1]

/-- The discrete probability law on `Fin 3` assigning weights `(πm1, π0, π1)` to the cells `-1, 0, 1`. -/
def fg0CellLaw (πm1 π0 π1 : ℝ) : Measure (Fin 3) :=
  ENNReal.ofReal πm1 • Measure.dirac 0 +
  ENNReal.ofReal π0 • Measure.dirac 1 +
  ENNReal.ofReal π1 • Measure.dirac 2

/-- **(FG-0) Gaussian candidates and response given one three-level candidate (L-32).**
For each `n ≥ 2` (matching `Dimension` / D1 so `p n ≥ 2`), one candidate `j₀` takes values `-1, 0, 1` with fixed
positive probabilities `(πm1, π0, π1)`. Given `W = x_{j₀}`, the remaining candidates `X_G` and `y` are jointly
Gaussian with a positive-definite common covariance `Σ = L Lᵀ` (`L.det ≠ 0`), `E[X_G ∣ W] = b₀ + b₁ W`,
`E[y ∣ W] = m(W)`, and `{max m - min m} / τ ≤ C₀`, where `τ² = ((L Lᵀ)⁻¹)_{j₀,j₀}⁻¹` is the conditional variance of
`y` given `(W, X_G)` (by Schur complement block inversion). -/
def FamilyFG0 (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
    (πm1 π0 π1 C0 : ℝ) : Prop :=
  ∀ n : ℕ, 2 ≤ n →
    ∃ (j0 : Fin (tr.p n)) (b0 b1 : Fin (tr.p n) → ℝ) (m : Fin 3 → ℝ)
      (L : Matrix (Fin (tr.p n)) (Fin (tr.p n)) ℝ),
      L.det ≠ 0 ∧
      (∀ a b : Fin 3, m a - m b ≤ C0 * Real.sqrt ((((L * Lᵀ)⁻¹) j0 j0)⁻¹)) ∧
      Q n = ((fg0CellLaw πm1 π0 π1).prod (stdGaussPi (tr.p n))).map fun p =>
        (fun j => if j = j0 then fg0Code p.1 else b0 j + b1 j * fg0Code p.1 + (L *ᵥ p.2) j,
         m p.1 + (L *ᵥ p.2) j0)

/-- **(FG-H) Gaussian candidates and response given an omitted factor (L-43, Note 5).**
For each `n`, the candidate vector is `N(m_n, Σ_n)` with `Σ_n = L_n L_nᵀ` nonsingular (`L_n.det ≠ 0`). An omitted
factor `H` with a fixed number `kH` of levels (`Fin kH`, law `μH` which may vary with `n`) is independent of the
candidates; given `(H, x_𝒞)`, `y ~ N(c(H) + dᵀ x_𝒞, τ²)` with `τ > 0` and `{max c - min c} / τ ≤ C₀`, where the
max and min are over the levels of positive probability (Note 5). -/
def FamilyFGH (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
    (kH : ℕ) (C0 : ℝ) : Prop :=
  ∀ n : ℕ,
    ∃ (mn : Fin (tr.p n) → ℝ) (Ln : Matrix (Fin (tr.p n)) (Fin (tr.p n)) ℝ)
      (μH : Measure (Fin kH)) (c : Fin kH → ℝ) (d : Fin (tr.p n) → ℝ) (τ : ℝ),
      Ln.det ≠ 0 ∧
      IsProbabilityMeasure μH ∧
      0 < τ ∧
      (∀ l₁ l₂ : Fin kH, 0 < μH {l₁} → 0 < μH {l₂} → c l₁ - c l₂ ≤ C0 * τ) ∧
      Q n = (μH.prod ((stdGaussPi (tr.p n)).prod (gaussianReal 0 1))).map fun p =>
        let x := mn + Ln *ᵥ p.2.1
        (x, c p.1 + d ⬝ᵥ x + τ * p.2.2)

/-- The `2 × 2` covariance matrix of `(U, U²)` under a measure `μU` on `ℝ`. -/
def covUU2 (μU : Measure ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  let m1 := ∫ u, u ∂μU
  let m2 := ∫ u, u ^ 2 ∂μU
  !![∫ u, (u - m1) ^ 2 ∂μU, ∫ u, (u - m1) * (u ^ 2 - m2) ∂μU;
     ∫ u, (u - m1) * (u ^ 2 - m2) ∂μU, ∫ u, (u ^ 2 - m2) ^ 2 ∂μU]

/-- Residual-law conditions of **(FJ)** (L-33): `μU` is a probability measure on `ℝ` with mean `0`, variance `1`,
a bounded Lebesgue density, bounded support, and a nonsingular covariance matrix of `(U, U²)`. -/
structure IsFJResidualLaw (μU : Measure ℝ) : Prop where
  prob : IsProbabilityMeasure μU
  mean_zero : ∫ u, u ∂μU = 0
  var_one : ∫ u, u ^ 2 ∂μU = 1
  bdd_dens : ∃ (f : ℝ → ℝ) (Mf : ℝ), Measurable f ∧ (∀ u, 0 ≤ f u) ∧ (∀ u, f u ≤ Mf) ∧
    μU = volume.withDensity (fun u => ENNReal.ofReal (f u))
  bdd_supp : ∃ cU : ℝ, 0 < cU ∧ ∀ᵐ u ∂μU, |u| ≤ cU
  cov_nonsing : (covUU2 μU).det ≠ 0

/-- **(FJ) Jointly Gaussian candidates with an independent bounded residual (L-33).**
For each `n`, the candidate rows are `N(m_n, Σ_n)` with `Σ_n = L_n L_nᵀ` nonsingular (`L_n.det ≠ 0`), and
`ε_𝒞 / σ_𝒞` is independent of `x_𝒞` with the fixed law `μU` (independent of `n`). -/
def FamilyFJ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
    (μU : Measure ℝ) : Prop :=
  ∀ n : ℕ,
    ∃ (mn : Fin (tr.p n) → ℝ) (Ln : Matrix (Fin (tr.p n)) (Fin (tr.p n)) ℝ),
      Ln.det ≠ 0 ∧
      Q n = ((stdGaussPi (tr.p n)).prod μU).map fun p =>
        let x := mn + Ln *ᵥ p.1
        (x, tr.trueMean n x + tr.σ n * p.2)

/-! ## Corollary 2G, Part I (primitive conditions; the size-capped posterior `Π^w`) -/

/-- **Corollary 2G, Part I(i):** density contraction of the size-capped posterior `Π^w` under A9″, A10, candidate
A3–A6, (R1), and (R2). Constants `c_H > 0` and `M_0 ≥ 1` depend only on `(s_𝒞, A, L, c_ψ, κ̄, K, ϰ)` and NOT on
`c_w`, `mbar`, or the law; the threshold `n_0(M)` may depend on `M`, `c_w`, and the law. No model-size clause is
claimed (Note 7). -/
theorem cor2g_part1_dist (sC : ℕ) (A L cψ κbar K varkappa : ℝ)
    (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ) (hκbar : 0 < κbar)
    (hK : 1 ≤ K) (hvk1 : 1 ≤ varkappa) (hvk2 : varkappa < 1 + 1 / (2 * A)) :
    ∃ cH : ℝ, 0 < cH ∧ ∃ M0 : ℝ, 1 ≤ M0 ∧
      ∀ (cw : ℝ), 0 < cw →
      ∀ (mbar : ℕ → ℕ),
        (∀ n : ℕ, (sC : ℝ) ≤ cw * Real.log n → sC ≤ mbar n ∧ (mbar n : ℝ) ≤ cw * Real.log n) →
      ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
        (P : ∀ n, Measure (Data n (tr.p n))),
        CandidateProjection tr Q P →
        Sparsity tr sC →
        Dimension tr A →
        SubGaussian tr L →
        NoNearCollinearity tr cψ →
        BoundedSNR tr κbar →
        SubGaussianResidual tr Q K →
        BoundedScoreVar tr Q varkappa →
        ∀ M : ℝ, M0 ≤ M → ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
          P n {D | Exceptional D ∨
              (n : ℝ) ^ (-(cH * M)) <
                postProbCap D (mbar n) (fun S θ v => epsN M n < dH tr n D S θ v)}
            ≤ ENNReal.ofReal ((n : ℝ) ^ (-(cH * M))) := by
  sorry

/-- **Corollary 2G, Part I(ii):** selection consistency of the size-capped posterior `Π^w` under A9″, A10, candidate
A3–A6, `|S₀^𝒞| ≥ 1`, (R1), (R2), and A7′^ϰ(a).
* `CselKappa` depends only on `(s_𝒞, A, ϰ)` and NOT on `c_w`, `L`, `c_ψ`, `κ̄`, `K`, `φ`, or the law.
* For every `C_β > CselKappa`: (a) `Π^w(S ⊇ J_n ∣ D_n^𝒞) = 1 - O_P(r_{n,ϰ})`; (b) under A7′(b) from `n_β` on,
  `1 - Π^w(S₀^𝒞 ∣ D_n^𝒞) = O_P(r_{n,ϰ})` and `P*(HPM^w = MPM^w = S₀^𝒞) → 1` for every tie rule `hpm`.
* Deterministically on every non-exceptional data set: `max_j |PIP^w_j - 1{j ∈ S₀^𝒞}| ≤ 1 - Π^w(S₀^𝒞 ∣ D_n^𝒞)`.
* No expectation bound and no rate for `P*(HPM^w = MPM^w = S₀^𝒞)` are claimed (Note 7). -/
theorem cor2g_part1_select (sC : ℕ) (A varkappa : ℝ)
    (hA : 1 ≤ A) (hvk1 : 1 ≤ varkappa) (hvk2 : varkappa < 1 + 1 / (2 * A)) :
    (∃ CselKappa : ℝ, 0 < CselKappa ∧
      ∀ (L cψ κbar K φ Cβ : ℝ),
        1 ≤ L → 0 < cψ → 0 < κbar → 1 ≤ K → 0 < φ → φ ≤ 1 → CselKappa < Cβ →
        ∀ ε : ℝ, 0 < ε → ∃ Kε : ℝ,
          ∀ (cw : ℝ), 0 < cw →
          ∀ (mbar : ℕ → ℕ),
            (∀ n : ℕ, (sC : ℝ) ≤ cw * Real.log n → sC ≤ mbar n ∧ (mbar n : ℝ) ≤ cw * Real.log n) →
          ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
            (P : ∀ n, Measure (Data n (tr.p n))),
            CandidateProjection tr Q P →
            Sparsity tr sC →
            (∀ n : ℕ, 1 ≤ (tr.S0 n).card) →
            Dimension tr A →
            SubGaussian tr L →
            NoNearCollinearity tr cψ →
            BoundedSNR tr κbar →
            SubGaussianResidual tr Q K →
            BoundedScoreVar tr Q varkappa →
            SmallSetFloorKappa tr A varkappa φ →
            -- (a) inclusion of strong candidates
            (∃ nε : ℕ, ∀ n : ℕ, nε ≤ n →
              P n {D | Exceptional D ∨
                  Kε * rNKappa n (tr.p n) varkappa <
                    1 - postProbCap D (mbar n) (fun S _ _ => Jsel tr φ Cβ n ⊆ S)}
                ≤ ENNReal.ofReal ε) ∧
            -- (b) exact selection in probability and HPM^w = MPM^w = S₀^𝒞 → 1
            (∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) →
              ∃ nε : ℕ, ∀ n : ℕ, nε ≤ n →
                P n {D | Exceptional D ∨
                    Kε * rNKappa n (tr.p n) varkappa < 1 - postModelCap D (mbar n) (tr.S0 n)}
                  ≤ ENNReal.ofReal ε ∧
                ∀ hpm : Data n (tr.p n) → Finset (Fin (tr.p n)),
                  (∀ D, ¬ Exceptional D → IsHPMCap D (mbar n) (hpm D)) →
                  P n {D | Exceptional D ∨ hpm D ≠ tr.S0 n ∨ mpmCap D (mbar n) ≠ tr.S0 n}
                    ≤ ENNReal.ofReal ε)) ∧
    -- (b) deterministic PIP bound on every data set with a defined posterior
    (∀ (tr : TruthSeq) (n m : ℕ) (D : Data n (tr.p n)), ¬ Exceptional D →
      ∀ j : Fin (tr.p n),
        |pipCap D m j - (if j ∈ tr.S0 n then 1 else 0)| ≤ 1 - postModelCap D m (tr.S0 n)) := by
  sorry

/-! ## Corollary 2G, Part II (three families of laws; the method's own posterior `Π`) -/

/-- **Corollary 2G, Part II(i) under (FG-0):** density contraction of `Π(· ∣ D_n^𝒞)` with `c_H = η c_H^ref`.
`γ ∈ (0, 1]` depends ONLY on the three cell probabilities `(πm1, π0, π1)` and `C₀`. No model-size clause (Note 7). -/
theorem cor2g_part2_dist_fg0 (πm1 π0 π1 C0 : ℝ)
    (hπm1 : 0 < πm1) (hπ0 : 0 < π0) (hπ1 : 0 < π1) (hπsum : πm1 + π0 + π1 = 1) (hC0 : 0 ≤ C0) :
    ∃ γ : ℝ, 0 < γ ∧ γ ≤ 1 ∧
      ∀ (sC : ℕ) (A L cψ κbar cHref M0 : ℝ),
        1 ≤ A → 1 ≤ L → 0 < cψ → 0 < κbar →
        IsThm1DistConst sC A L cψ κbar cHref M0 →
        ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
          (P : ∀ n, Measure (Data n (tr.p n))),
          CandidateProjection tr Q P →
          Sparsity tr sC →
          Dimension tr A →
          SubGaussian tr L →
          NoNearCollinearity tr cψ →
          BoundedSNR tr κbar →
          FamilyFG0 tr Q πm1 π0 π1 C0 →
          ∀ η : ℝ, η < γ → ∀ M : ℝ, M0 ≤ M →
            ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
              P n {D | Exceptional D ∨
                  (n : ℝ) ^ (-(η * cHref * M)) <
                    postProb D (fun S θ v => epsN M n < dH tr n D S θ v)}
                ≤ ENNReal.ofReal ((n : ℝ) ^ (-(η * cHref * M))) := by
  sorry

/-- **Corollary 2G, Part II(i) under (FG-H):** density contraction of `Π(· ∣ D_n^𝒞)` with `c_H = η c_H^ref`.
`γ ∈ (0, 1]` depends ONLY on `C₀` (not even on the number of levels `kH`). No model-size clause (Note 7). -/
theorem cor2g_part2_dist_fgh (C0 : ℝ) (hC0 : 0 ≤ C0) :
    ∃ γ : ℝ, 0 < γ ∧ γ ≤ 1 ∧
      ∀ (kH sC : ℕ) (A L cψ κbar cHref M0 : ℝ),
        1 ≤ A → 1 ≤ L → 0 < cψ → 0 < κbar →
        IsThm1DistConst sC A L cψ κbar cHref M0 →
        ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
          (P : ∀ n, Measure (Data n (tr.p n))),
          CandidateProjection tr Q P →
          Sparsity tr sC →
          Dimension tr A →
          SubGaussian tr L →
          NoNearCollinearity tr cψ →
          BoundedSNR tr κbar →
          FamilyFGH tr Q kH C0 →
          ∀ η : ℝ, η < γ → ∀ M : ℝ, M0 ≤ M →
            ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
              P n {D | Exceptional D ∨
                  (n : ℝ) ^ (-(η * cHref * M)) <
                    postProb D (fun S θ v => epsN M n < dH tr n D S θ v)}
                ≤ ENNReal.ofReal ((n : ℝ) ^ (-(η * cHref * M))) := by
  sorry

/-- **Corollary 2G, Part II(i) under (FJ):** density contraction of `Π(· ∣ D_n^𝒞)` with `c_H = η c_H^ref`.
`γ ∈ (0, 1]` depends ONLY on the fixed residual law `μU`. No model-size clause (Note 7). -/
theorem cor2g_part2_dist_fj (μU : Measure ℝ) (hμU : IsFJResidualLaw μU) :
    ∃ γ : ℝ, 0 < γ ∧ γ ≤ 1 ∧
      ∀ (sC : ℕ) (A L cψ κbar cHref M0 : ℝ),
        1 ≤ A → 1 ≤ L → 0 < cψ → 0 < κbar →
        IsThm1DistConst sC A L cψ κbar cHref M0 →
        ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
          (P : ∀ n, Measure (Data n (tr.p n))),
          CandidateProjection tr Q P →
          Sparsity tr sC →
          Dimension tr A →
          SubGaussian tr L →
          NoNearCollinearity tr cψ →
          BoundedSNR tr κbar →
          FamilyFJ tr Q μU →
          ∀ η : ℝ, η < γ → ∀ M : ℝ, M0 ≤ M →
            ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
              P n {D | Exceptional D ∨
                  (n : ℝ) ^ (-(η * cHref * M)) <
                    postProb D (fun S θ v => epsN M n < dH tr n D S θ v)}
                ≤ ENNReal.ofReal ((n : ℝ) ^ (-(η * cHref * M))) := by
  sorry

/-- **Corollary 2G, Part II(ii) under (FG-0):** selection consistency of `Π(· ∣ D_n^𝒞)` with `C_β > C_sel(s_𝒞, A)`.
Delivers Thm 2(a) (`Π(S ⊇ J_n) = 1 - O_P(r_n)`, `max_{j∈J_n}(1 - PIP_j) = O_P(r_n)`, deterministic `J_n = ∅` clause)
and Thm 2(b) in probability (`1 - Π(S₀^𝒞) = O_P(r_n)`, deterministic PIP bound, `P*(HPM = MPM = S₀^𝒞) → 1`).
No expectation bound and no rate for `P*(HPM = MPM = S₀^𝒞)` (Note 7). -/
theorem cor2g_part2_select_fg0 (sC : ℕ) (A L cψ κbar φ Cβ πm1 π0 π1 C0 : ℝ)
    (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ) (hκbar : 0 < κbar)
    (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : Csel sC A < Cβ)
    (hπm1 : 0 < πm1) (hπ0 : 0 < π0) (hπ1 : 0 < π1) (hπsum : πm1 + π0 + π1 = 1) (hC0 : 0 ≤ C0) :
    -- 1. (a) and (b) in probability, with starting indices shown (Remark 4)
    (∀ ε : ℝ, 0 < ε → ∃ Kε : ℝ, ∃ nε : ℕ,
      ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
        (P : ∀ n, Measure (Data n (tr.p n))),
        CandidateProjection tr Q P →
        Sparsity tr sC →
        (∀ n : ℕ, 1 ≤ (tr.S0 n).card) →
        Dimension tr A →
        SubGaussian tr L →
        NoNearCollinearity tr cψ →
        BoundedSNR tr κbar →
        SmallSetFloor tr A φ →
        FamilyFG0 tr Q πm1 π0 π1 C0 →
        (∀ n : ℕ, max (nWindow tr sC A L cψ) nε ≤ n →
          P n {D | Exceptional D ∨ Kε * rN n < 1 - postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S)}
              ≤ ENNReal.ofReal ε ∧
          P n {D | Exceptional D ∨ ∃ j ∈ Jsel tr φ Cβ n, Kε * rN n < 1 - pip D j}
              ≤ ENNReal.ofReal ε) ∧
        (∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) →
          ∀ n : ℕ, max (nWindow tr sC A L cψ) (max nβ nε) ≤ n →
            P n {D | Exceptional D ∨ Kε * rN n < 1 - postModel D (tr.S0 n)} ≤ ENNReal.ofReal ε ∧
            ∀ hpm : Data n (tr.p n) → Finset (Fin (tr.p n)),
              (∀ D, ¬ Exceptional D → IsHPM D (hpm D)) →
              P n {D | Exceptional D ∨ hpm D ≠ tr.S0 n ∨ mpm D ≠ tr.S0 n} ≤ ENNReal.ofReal ε)) ∧
    -- 2. (a): `J_n = ∅` gives posterior probability 1 on every data set with a defined posterior
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), Jsel tr φ Cβ n = ∅ → ¬ Exceptional D →
      postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S) = 1) ∧
    -- 3. (b): inclusion probabilities, on every data set with a defined posterior
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), ¬ Exceptional D →
      ∀ j : Fin (tr.p n), |pip D j - (if j ∈ tr.S0 n then 1 else 0)| ≤ 1 - postModel D (tr.S0 n)) := by
  sorry

/-- **Corollary 2G, Part II(ii) under (FG-H):** selection consistency of `Π(· ∣ D_n^𝒞)` with `C_β > C_sel(s_𝒞, A)`.
`K_ε` and `n_ε` do not depend on the number of levels `kH` or on the law. No expectation bound and no rate for
`P*(HPM = MPM = S₀^𝒞)` (Note 7). -/
theorem cor2g_part2_select_fgh (sC : ℕ) (A L cψ κbar φ Cβ C0 : ℝ)
    (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ) (hκbar : 0 < κbar)
    (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : Csel sC A < Cβ) (hC0 : 0 ≤ C0) :
    -- 1. (a) and (b) in probability, with starting indices shown (Remark 4)
    (∀ ε : ℝ, 0 < ε → ∃ Kε : ℝ, ∃ nε : ℕ,
      ∀ (kH : ℕ) (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
        (P : ∀ n, Measure (Data n (tr.p n))),
        CandidateProjection tr Q P →
        Sparsity tr sC →
        (∀ n : ℕ, 1 ≤ (tr.S0 n).card) →
        Dimension tr A →
        SubGaussian tr L →
        NoNearCollinearity tr cψ →
        BoundedSNR tr κbar →
        SmallSetFloor tr A φ →
        FamilyFGH tr Q kH C0 →
        (∀ n : ℕ, max (nWindow tr sC A L cψ) nε ≤ n →
          P n {D | Exceptional D ∨ Kε * rN n < 1 - postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S)}
              ≤ ENNReal.ofReal ε ∧
          P n {D | Exceptional D ∨ ∃ j ∈ Jsel tr φ Cβ n, Kε * rN n < 1 - pip D j}
              ≤ ENNReal.ofReal ε) ∧
        (∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) →
          ∀ n : ℕ, max (nWindow tr sC A L cψ) (max nβ nε) ≤ n →
            P n {D | Exceptional D ∨ Kε * rN n < 1 - postModel D (tr.S0 n)} ≤ ENNReal.ofReal ε ∧
            ∀ hpm : Data n (tr.p n) → Finset (Fin (tr.p n)),
              (∀ D, ¬ Exceptional D → IsHPM D (hpm D)) →
              P n {D | Exceptional D ∨ hpm D ≠ tr.S0 n ∨ mpm D ≠ tr.S0 n} ≤ ENNReal.ofReal ε)) ∧
    -- 2. (a): `J_n = ∅` gives posterior probability 1 on every data set with a defined posterior
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), Jsel tr φ Cβ n = ∅ → ¬ Exceptional D →
      postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S) = 1) ∧
    -- 3. (b): inclusion probabilities, on every data set with a defined posterior
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), ¬ Exceptional D →
      ∀ j : Fin (tr.p n), |pip D j - (if j ∈ tr.S0 n then 1 else 0)| ≤ 1 - postModel D (tr.S0 n)) := by
  sorry

/-- **Corollary 2G, Part II(ii) under (FJ):** selection consistency of `Π(· ∣ D_n^𝒞)` with `C_β > C_sel(s_𝒞, A)`.
No expectation bound and no rate for `P*(HPM = MPM = S₀^𝒞)` (Note 7). -/
theorem cor2g_part2_select_fj (sC : ℕ) (A L cψ κbar φ Cβ : ℝ) (μU : Measure ℝ)
    (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ) (hκbar : 0 < κbar)
    (hφ0 : 0 < φ) (hφ1 : φ ≤ 1) (hCβ : Csel sC A < Cβ) (hμU : IsFJResidualLaw μU) :
    -- 1. (a) and (b) in probability, with starting indices shown (Remark 4)
    (∀ ε : ℝ, 0 < ε → ∃ Kε : ℝ, ∃ nε : ℕ,
      ∀ (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
        (P : ∀ n, Measure (Data n (tr.p n))),
        CandidateProjection tr Q P →
        Sparsity tr sC →
        (∀ n : ℕ, 1 ≤ (tr.S0 n).card) →
        Dimension tr A →
        SubGaussian tr L →
        NoNearCollinearity tr cψ →
        BoundedSNR tr κbar →
        SmallSetFloor tr A φ →
        FamilyFJ tr Q μU →
        (∀ n : ℕ, max (nWindow tr sC A L cψ) nε ≤ n →
          P n {D | Exceptional D ∨ Kε * rN n < 1 - postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S)}
              ≤ ENNReal.ofReal ε ∧
          P n {D | Exceptional D ∨ ∃ j ∈ Jsel tr φ Cβ n, Kε * rN n < 1 - pip D j}
              ≤ ENNReal.ofReal ε) ∧
        (∀ nβ : ℕ, (∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) →
          ∀ n : ℕ, max (nWindow tr sC A L cψ) (max nβ nε) ≤ n →
            P n {D | Exceptional D ∨ Kε * rN n < 1 - postModel D (tr.S0 n)} ≤ ENNReal.ofReal ε ∧
            ∀ hpm : Data n (tr.p n) → Finset (Fin (tr.p n)),
              (∀ D, ¬ Exceptional D → IsHPM D (hpm D)) →
              P n {D | Exceptional D ∨ hpm D ≠ tr.S0 n ∨ mpm D ≠ tr.S0 n} ≤ ENNReal.ofReal ε)) ∧
    -- 2. (a): `J_n = ∅` gives posterior probability 1 on every data set with a defined posterior
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), Jsel tr φ Cβ n = ∅ → ¬ Exceptional D →
      postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S) = 1) ∧
    -- 3. (b): inclusion probabilities, on every data set with a defined posterior
    (∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), ¬ Exceptional D →
      ∀ j : Fin (tr.p n), |pip D j - (if j ∈ tr.S0 n then 1 else 0)| ≤ 1 - postModel D (tr.S0 n)) := by
  sorry

end SmcBvs
