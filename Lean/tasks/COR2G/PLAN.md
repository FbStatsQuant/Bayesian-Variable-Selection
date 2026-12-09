# Corollary 2G Lean Module Plan (`Lean/SmcBvs/Cor2G/`)

Status: Pre-CP-B scaffolding plan. Will be updated to include the exact **Skeleton ↔ C2G CP-B proof steps** table as
soon as the Theory C2G shortening team delivers its proof skeleton and CP-B handoff (`dept/theory-c2g-short`).

## 1. Existing Thm 1 / Thm 2 / Cor 1 Lean pieces consumed by Corollary 2G

| Existing Lean module | Consumed items | Role in Cor 2G |
|---|---|---|
| `SmcBvs.Model.Data` | `Data`, `xcol`, `yraw`, `retained`, `pret`, `Exceptional`, `Xstd`, `ystd`, `xbar`, `ybar`, `dcol`, `sy` | Raw data, standardisation, failure convention |
| `SmcBvs.Model.Truth` | `TruthSeq`, `S0`, `mean`, `var`, `sd`, `zeta`, `wz`, `corr`, `beff`, `trueMean`, `iidLaw` | Candidate target `(α_𝒞, β^𝒞, σ_𝒞)`, standardised effects `b^𝒞_j`, Gaussian reference `G_n = tr.iidLaw n` |
| `SmcBvs.Prior.ModelPrior`, `Prior.Lemmas` | `wPrior`, `capK`, `varpi`, `Omega`, `modelPrior`, prior ratio / tail bounds | Deterministic prior inequalities (D3) |
| `SmcBvs.Posterior.Basic`, `Posterior.ClosedForm`, `Posterior.Conjugacy` | `postNum`, `postProb`, `betaOrig`, `sigma2Orig`, `fittedMean`, `post_model_eq`, `margLik` | Definition of `Π` and `Π^w`; closed form in contrast coordinates (§0.2) |
| `SmcBvs.Hellinger.Basic`, `Hellinger.Reduction` | `dH`, `epsN`, `dH_sq_le` / Hellinger general-target bound | Hellinger distance `d_H(f, f₀)` and deterministic bound (D8) |
| `SmcBvs.Scale.Basic` | `TruthSeq.affine`, `scaleY`, `affineY`, `postProb_affineY`, `dH_affine`, `S0_affine`, `exceptional_affineY` | Unit-variance reduction §0.1 (re-packaged for `postProbCap` and `CandidateProjection`) |
| `SmcBvs.Assumptions.Basic`, `ThmD.Companion` | `GaussianLinearModel`, `Sparsity`, `Dimension`, `SubGaussian`, `NoNearCollinearity`, `BoundedSNR`, `corrMat`, `SubGaussianAt`, `NoNearCollinearityAt` | Candidate assumptions A3–A6, A10; reference `G_n` hypotheses |
| `SmcBvs.LinAlg.LambdaMin`, `LinAlg.LambdaMinEig`, `LinAlg.Spectral` | `lambdaMin`, `Msmooth`, `Dfac` spectral/determinant bounds, Schur/Rayleigh bounds | Deterministic facts (D1), (D2), (D4), (D5), (D6), (D10), (D11) |
| `SmcBvs.Probability.Gaussian`, `Probability.ChiSquare`, `Probability.SubExp` | `stdGaussPi`, `stdGaussPi_map_orth`, `stdGaussPi_map_mulVec_of_mul_transpose`, `exists_orthDiag`, `ChiSqMgf`, Gamma/χ² tails | Conditional draw laws (D9); multivariate Gaussian representations and orthogonal invariance in Part II |
| `SmcBvs.ThmD.Proof` | `thm_th_dist`, `thm_th_dist_density` | Part II(i) reference theorem (`IsThm1DistConst` inhabited directly) |
| `SmcBvs.ThmS.Statement`, `ThmS.Proof`, `ThmS.Summaries` | `j0sel`, `Csel`, `rN`, `tNp`, `nWindow`, `SmallSetFloor`, `BetaMinAt`, `Jsel`, `postModel`, `pip`, `mpm`, `IsHPM`, `thm_th_select`, `one_sub_pip_le`, `hpm_mpm_of_half` | Part II(ii) reference theorem; deterministic summaries (D7) extended to `Π^w` |

## 2. Planned modules under `Lean/SmcBvs/Cor2G/`

### Phase A — Statement & Route-Independent Foundations (safe BEFORE C2G CP-B)
1. `SmcBvs/Cor2G/Statement.lean` — **CP1 (written).** Definitions (`covMat`, `candRes`, `stdRes`, `CandidateProjection`,
   `postProbCap`, `postModelCap`, `pipCap`, `mpmCap`, `IsHPMCap`, `thetaKappa`, `rNKappa`, `j0kappa`,
   `SubGaussianResidual`, `BoundedScoreVar`, `SmallSetFloorKappa`, `IsThm1DistConst`, `FamilyFG0`, `FamilyFGH`,
   `IsFJResidualLaw`, `FamilyFJ`) and the 8 main declarations.
2. `SmcBvs/Cor2G/CapPosterior.lean` — **Thm 1/2 packaging (pre-CP-B).** Basic properties of `postProbCap`
   (positivity/finiteness of denominator on `¬ Exceptional D`, probability axioms, monotonicity, closed-form ratio
   `postModelCap D m S ≤ ℓ(S) / ℓ(S₀)`, equivalence with `postProb` when `capK ≤ m`), deterministic summaries (D7) for
   `Π^w` (immediately discharging the deterministic `pipCap` clause of `cor2g_part1_select` and `hpmCap_mpmCap_of_half`),
   and scale-invariance `postProbCap_affineY` + `CandidateProjection` unit-variance reduction (§0.1).
3. `SmcBvs/Cor2G/RefAndTransfer.lean` — **Thm 1/2 packaging (pre-CP-B).**
   - `CandidateProjection.toRefGL`: constructs `GaussianLinearModel tr (fun n => tr.iidLaw n)` and verifies A1–A6, A7′
     transfer to the reference `G_n = tr.iidLaw n` (Lemma 4.1).
   - `Hn` statistic `n⁻¹ [1, X, y]ᵀ [1, X, y]` and measurability/factorisation of `Ψ₁, Ψ₂, Ψ₃` through `H_n` (Lemma 4.2,
     using `Posterior.ClosedForm` + `Hellinger`).
   - Abstract transfer proposition from inequality `(K)` + `thm_th_dist_density` / `thm_th_select` to Part II(i) and
     Part II(ii) conclusions (Proposition 4.3).
4. `SmcBvs/Cor2G/GenericProb.lean` — **Generic Mathlib-style helpers (pre-CP-B).** Route-independent probability &
   analysis lemmas needed by any proof:
   - Sub-Gaussian squared-mean & Bernstein bounds (Lemma B: MGF of `x²`, tail of `n⁻¹ ∑ (x_i² - 1)` and `n⁻¹ ∑ x_i`).
   - Spherical ε-nets on `ℝ^d` (`(1 + 2/ρ)^d` covering bound, operator-norm net bound for symmetric matrices and vectors).
   - Hoeffding's lemma & inequality for bounded zero-mean i.i.d. variables.
   - Elementary Gamma bounds (`e^{-1/2} √z z^z e^{-z} ≤ Γ(z+1) ≤ 8 √z z^z e^{-z}` for `z ≥ 1`) and `χ²_m` density
     upper/lower bounds.
   - Householder reflection & measurable Gram-Schmidt orthogonal basis completion (`O, O_⊥` from `H_W`).
   - Multivariate Gaussian Schur-complement representation (linking `FamilyFG0` and `FamilyFGH` to a clean Gaussian-innovation
     representation, plus verifying `covMat` positive definiteness from `CandidateProjection`).
5. `SmcBvs/Cor2G/DetFacts.lean` — **Thm 1/2 packaging (pre-CP-B).** Any deterministic matrix/smoother/prior facts
   (D1)–(D6), (D8)–(D11) not already exported in the exact signature needed (e.g., `(D5)` difference of smoothers,
   `(D10)` `Q_{S₀} - Q_S`, `(D11)` `ℓ(S)/ℓ(S')`, `∑_{S ⊆ [p]} w(|S|) = 1`).

### Phase B — Proof-Route Modules (built ONLY after C2G skeleton / CP-B handoff)
*To be populated verbatim from `dept/theory-c2g-short`'s CP-B skeleton as soon as it arrives:*
- Part I proof modules (`SmcBvs/Cor2G/Part1/*`): design event, score sums, sample projections, Part I(i) density
  contraction, Part I(ii) selection.
- Part II proof modules (`SmcBvs/Cor2G/Part2/*`): common kernel, density upper/lower bounds, tail bounds, `(FG)` /
  `(FG-0)` / `(FG-H)` / `(FJ)` ⇒ `(K)`, assembling `cor2g_part2_*`.
- `SmcBvs/Cor2G/Proof.lean`: final theorem proofs (moving the 8 main declarations verbatim from `Statement.lean` or
  keeping them in `Statement.lean` / `Proof.lean` per repo convention; `Statement.lean` guarded by `statement_guard.sh`).

## 3. Skeleton ↔ C2G CP-B proof steps (crosswalk)

*Placeholder — will be filled in line-by-line immediately upon receiving the Theory C2G shortening team's skeleton and
CP-B handoff note, so the independent Neon and Fable verifiers can audit 1-to-1 correspondence.*
