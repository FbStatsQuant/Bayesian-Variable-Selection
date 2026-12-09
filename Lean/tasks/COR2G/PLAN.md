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

### Phase B — Proof-Route Modules (built to C2G CP-A/CP-B skeleton `dept/theory-c2g-short` @ `c3843ce2`)
- `SmcBvs/Cor2G/Part1/Defs.lean` — §2.1 & §3.1 constants, CP-A gap-fixed `δ_n` (`log(9n^A)`), whitened blocks, `EventE3`, `scoreSum`.
- `SmcBvs/Cor2G/Part1/Thresholds.lean` — positivity/algebra for §2.1 & §3.1 constants, `p1_delta` dominance/decay, `eventually_q_ge_s`, and all asymptotic `n₀` threshold bounds (`A_linecheck_part1.md` §2.2–§2.4 & §6, `LEAN_HANDOFF.md` §5).
- `SmcBvs/Cor2G/Part1/Tools.lean` — §1.2 Lemma E3 (`A4:lemE3`; per HQ Astra CP-B correction at `LEAN_HANDOFF.md:204`, E3(ii) carries explicit `s₀ ≤ q` hypothesis discharged via `eventually_q_ge_s` at each call site), §1.3 Lemma SC (`A4:lemSC` (a), (c), (b)), §1.4 Lemma PR (`A4:lemPR`).
- `SmcBvs/Cor2G/Part1/Dist.lean` — §2.1–§2.8: `ℰ_t`, Lemma 2.1, Lemma 2.2 (`E0`–`E5′`), §2.4 fractional moment, §2.5 far models, §2.6 good models (`D9`), Prop `X^w`, §2.8 window inequality (`D8` + `E_2(q)`) ⇒ Part I(i).
- `SmcBvs/Cor2G/Part1/Select.lean` — §3.1–§3.5: `𝒢_n`, Lemma 3.1 (`S1`–`S6` with `(F_λ)` via `E_2(q)`), Lemma 3.2, Lemma 3.3, `(U2)`, `(U3)`, Lemma 3.5, §3.5 assembly ⇒ Part I(ii).
- `SmcBvs/Cor2G/Part2/Defs.lean` — `gramHn`, `TransferIneqK` (`A4:K`), internal family `FamilyFG`.
- `SmcBvs/Cor2G/Part2/ChiSquareDensity.lean` — explicit Lebesgue density `chiSqPdf` of `χ²_d` for `stdGaussPi`, orthogonal projection `‖P g‖² ~ χ²_d`, block independence, density ratio formula (feeds `lemDens`, `lemLow`, and `FJ` Step 2a).
- `SmcBvs/Cor2G/Part2/FamilyFG.lean` — §5.1–§5.5 Prop 5.1(a): `A4:lemKernel`, `(A4.1)`, `A4:lemDens`, `A4:lemLow`, `A4:lemTail`, clip optimisation ⇒ `(FG) ⇒ (K)`.
- `SmcBvs/Cor2G/Part2/FGReductions.lean` — §5.6 Prop 5.1(b)–(c): `(FG-0) ⇒ (FG)` and `(FG-H) ⇒ (FG)`.
- `SmcBvs/Cor2G/Part2/FamilyFJ.lean` — §5.7 Prop 5.1(d): Step 1 Jacobian, Steps 2a–2e in-house Fourier bound, Step 3 `lemLow`, Step 4 Hoeffding tail, Step 5 clip optimisation ⇒ `(FJ) ⇒ (K)`.
- `SmcBvs/Cor2G/Proof.lean` — final assembly of all 8 main declarations.

## 3. Skeleton ↔ C2G CP-B proof steps (crosswalk, synced to `fc8d246d`)

| C2G skeleton item (`PATH_GRAPH.md` / `W2_RULES.md`) | Lean module | Key declarations |
|---|---|---|
| §0.1 Reduction to unit variance (`lem:B-scale`, `(P0)`) | `Cor2G/CapPosterior.lean` | `postProbCap_affineY`, `CandidateProjection.reduce` |
| §0.2 Contrast coords, `Π^w`, (0.1)–(0.2) | `Cor2G/CapPosterior.lean` | `postModelCap_le_ratio`, `postProbCap_eq_div` |
| §0.4 Deterministic facts (D1)–(D7), (D10)–(D11) | `Cor2G/DetFacts.lean`, `Cor2G/CapPosterior.lean` | `(D1)`, `(D3)` sum=1, `(D5)` two halves, `(D7)` for `Π^w`, `(D10)`, `(D11)` |
| §1.1 Lemma B (`A4:lemB`) & spherical nets | `Cor2G/GenericProb.lean` | `subg_sq_mgf`, `subg_sq_mean_tail`, `subg_mean_tail`, `exists_sphere_net` |
| §1.2–§1.4 Lemmas E3, SC, PR (`A4:lemE3/SC/PR`) | `Cor2G/Part1/Tools.lean` | `lemE3`, `lemSC_cumulant`, `lemSC_trunc_mgf`, `lemSC_tail`, `lemPR` |
| §2.1–§2.8 Core I(i) (`A4:lem2.1/2.2`, `A4:propXw`, `D8`, `D9`) | `Cor2G/Part1/Dist.lean` | `lem2_1`, `lem2_2`, `propXw`, `cor2g_part1_dist_reduced` |
| §3.1–§3.5 Core I(ii) (`A4:lem3.1/3.2/3.3/3.5`, `F_λ` via `E_2(q)`, `U2`, `U3`) | `Cor2G/Part1/Select.lean` | `lem3_1`, `lem3_2`, `lem3_3`, `lem3_5`, `cor2g_part1_select_reduced` |
| §4 Transfer (`A4:lemRef`, `A4:lemMeas`, `A4:K`, `A4:propTransfer`) | `Cor2G/RefAndTransfer.lean` | `toRefGL`, `measurable_psi1/2/3`, `transfer_part2_dist`, `transfer_part2_select` |
| §5.1–§5.5 Prop 5.1(a) `(FG) ⇒ (K)` (`lemKernel/Dens/Low/Tail`, `A4.2`, `lemHoef`) | `Cor2G/GenericProb.lean`, `Cor2G/Part2/FamilyFG.lean` | `gamma_bounds`, `hoeffding_*`, `householderMat`, `prop_family_fg` |
| §5.6 Prop 5.1(b)–(c) `(FG-0), (FG-H) ⇒ (FG)` | `Cor2G/Part2/FGReductions.lean` | `fg0_implies_fg`, `fgh_implies_fg` |
| §5.7 Prop 5.1(d) `(FJ) ⇒ (K)` (Fourier Steps 2a–2e) | `Cor2G/Part2/FamilyFJ.lean` | `prop_family_fj` |
| Final 8 mains (`cor2g_part1_*`, `cor2g_part2_*`) | `Cor2G/Proof.lean` | All 8 `SmcBvs.cor2g_*` mains |

*Note: `δ_n := 51 L² √({q log(9 n^A) + (log n)² + 3} / n)` (`W2_RULES.md` §3.4) is strictly internal to `Part1/Defs.lean` and does not appear in `Statement.lean` or the signed Cor 2G statement. Part 2 l.429–731 (remark proofs & counterexample) are out of Lean scope.*
