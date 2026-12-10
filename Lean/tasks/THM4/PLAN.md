# Theorem 4 (`thm:smc`) Lean 4 Architecture & Mathlib Audit (`Lean/SmcBvs/Thm4/`)

> **Note (2026-12-09 post-freeze trim).** `AnalyticHelpers` (named below) is deleted (no module imported it); the versions of its lemmas used by the mains are in `AbstractFeynmanKac` and `ListCatCore`. See `Lean/tasks/TRIM/STATUS.md`.

Branch: `lean/thm4` (base `9ed6ca0c`).

## 1. Existing `SmcBvs` Reuse Map

| Existing module | Reused items | Role in Thm 4 |
|---|---|---|
| `SmcBvs.Model.Data` | `Data`, `xcol`, `yraw`, `IsConstVec`, `retained`, `pret` | Condition D (`ValidData`: `3 ≤ n`, `1 ≤ p`, non-constant `yraw`, non-constant `xcol` for all `j : Fin p`) |
| `SmcBvs.Prior.ModelPrior` | `wPrior`, `capK`, `varpi`, `Omega`, `modelPrior` | Model space `Ω`, size cap `K = min(p, ⌊n/2⌋)`, normalised prior `ϖ` |
| `SmcBvs.Prior.Lemmas` | `wPrior_pos`, `varpi_eq`, `WK_pos`, `modelPrior_empty_pos` | Positivity of `ϖ` on `Ω` (`Lemma A6:lemP`) |
| `SmcBvs.Posterior.Basic` | `postNum`, `postProb`, `DrawEvent` | Exact posterior `π(S) = postProb D (fun S' _ _ => S' = S)` and `PIP_j` |
| `SmcBvs.Posterior.ClosedForm` | `mS`, `mS_pos`, `DS_pos`, `QS_nonneg`, `postNum_univ_eq`, `postNum_univ_pos_lt_top` | Positive marginal likelihood `0 < m(S) < ∞` (`1 ≤ n` only, without needing `¬ Exceptional D`), `Z` |
| `SmcBvs.Probability.Gaussian` | `stdGaussPi` | Standard normal vector `N(0, I_d)` for `normalLaw d Γ` |

*Note on Condition D vs `Exceptional D`:* `Exceptional D` in `Model/Data.lean` requires `pret D ≥ 2`, whereas Theorem 4 Condition D requires `p ≥ 1` retained non-constant predictors (`02_model_method.tex` l.217–222, `tab:smc-rows` D). Therefore `Thm4` defines `ValidData` directly and uses `mS_pos`, `postNum_univ_eq`, `postNum_univ_pos_lt_top` (which only require `1 ≤ n`).

## 2. Verified Mathlib Audit (`leanprover/lean4:v4.35.0-rc2`, Mathlib rev `065356127b1d`)

Inspected directly in Mathlib sources:
- **Characteristic functions:**
  - `MeasureTheory.charFun` in `Mathlib/MeasureTheory/Measure/CharacteristicFunction/Basic.lean` (`charFun μ t = ∫ x, cexp (⟪t, x⟫_ℝ * I) ∂μ`), with `taylor_charFun_two` in `CharacteristicFunction/TaylorExpansion.lean`.
  - `ProbabilityTheory.charFun_gaussianReal` and `isGaussian_iff_gaussian_charFun` in `Mathlib/Probability/Distributions/Gaussian/CharFun.lean`.
- **Lévy's continuity theorem & weak convergence:**
  - `Mathlib/MeasureTheory/Measure/LevyConvergence.lean`: provides `isTightMeasureSet_of_tendsto_charFun`, `ProbabilityMeasure.tendsto_of_tendsto_charFun`, `ProbabilityMeasure.tendsto_iff_tendsto_charFun`, `TendstoInDistribution.of_tendsto_charFun`, and `tendstoInDistribution_iff_tendsto_charFun` for finite-dimensional real inner product spaces (`EuclideanSpace ℝ (Fin d)`).
  - `Mathlib/MeasureTheory/Function/ConvergenceInDistribution.lean`: defines `TendstoInDistribution` (`Tendsto` in `ProbabilityMeasure`) and `tendstoInDistribution_iff_forall_integral_rclike_tendsto` (equivalence with `∫ F(X_n) → ∫ F(X)` for all `F : E →ᵇ ℝ`).
- **Central Limit Theorem:**
  - `Mathlib/Probability/CentralLimitTheorem.lean`: contains only the univariate i.i.d. CLT (`tendstoInDistribution_inv_sqrt_mul_sum` etc.). It does **not** have Lindeberg's CLT or a martingale-difference / SMC CLT.
  - The paper proof (`A6_thm4.tex` §A.7.10, Part 5(d)) does **not** use Lindeberg either: it proves the multivariate CLT directly via a characteristic-function induction over stages `t = 0, …, T` (Steps 1–5) plus a Gaussian limit criterion `A6:lemGauss`.
- **Hoeffding's lemma (`A6:lemHoeff`):**
  - `Mathlib/Probability/Moments/SubGaussian.lean` provides `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc` (Hoeffding's lemma for bounded random variables on `[a, b]`), needing only a ~15-LOC wrapper to extract the exact MGF bound of `A6:lemHoeff`.
- **Positive semidefinite matrix square root:**
  - `Mathlib/Analysis/Matrix/Order.lean` provides `CFC.sqrt` (via `Matrix.PosSemidef`) with `CFC.sq_sqrt`, supporting `Γ^{1/2}` even when `Γ` is singular.

### What must be built in-house and sizing (Option A APPROVED by HQ)
1. **Martingale CF CLT (Steps 1–5) + `A6:lemGauss` (Option A APPROVED, ~480 LOC total):**
   - `GaussianLimit.lean`: imports `SmcBvs.Thm4.Statement` (keeps ONLY one `normalLaw`, defined in `Statement.lean` via `CFC.sqrt` directly), proves `normalLaw d Γ = multivariateGaussian 0 Γ` (`map_pi_eq_stdGaussian`, `CFC.sqrt`), derives `A6:lemGauss` via Mathlib's `ProbabilityMeasure.tendsto_of_tendsto_charFun` + `charFun_multivariateGaussian` + `tendstoInDistribution_iff_forall_integral_rclike_tendsto` (~40 LOC). Unused `A6:lemG` smoothing/density steps (`G2`, `G4`, Steps A–E) and intermediate uniform `L²` bound are dropped.
   - `AbstractCltCore.lean` / Part 5(d) Steps 1–5 (mean-square convergence, conditional variances, complex Taylor bound `|e^{ix} - 1 - ix + x^2/2| ≤ |x|^3/6`, telescoping stage induction, $1/z_T \to 1/c$ perturbation, pooled independent-island CF product): ~420 LOC.
2. **SMC Kernel / Island / Stream Architecture (~2,000–2,500 LOC):**
   - Finite-state posterior/prior/block/graph/order $\succ$ & backward sampler (`Lemma P`, `Lemma 0`): ~350 LOC (`FTable` identities restricted to `k ≤ K` and reachable residuals).
   - Categorical stream machine `(M1)–(M3)`, stopping-index fresh variates & freezing (`Lemma 1(a)–(c)`), joint Borel measurability on $\mathfrak C \times ([0,1)^{\mathbb N})^R$ (`Lemma 12`): ~650 LOC.
   - Island structure `(P1)–(P3)` (`Lemma 2`), reversibility of Gibbs, uniform swap, neighbour swap, independence proposal & stationary recording (`Lemmas 3–4`): ~550 LOC.
   - Feynman–Kac rescaling, backward operators $H_t^g$, exact values & telescoping martingale decomposition (`Lemmas 5–6`): ~350 LOC (at `WorstCaseInstance` class generality from the start).
3. **Finite-$N$ & Asymptotic Bounds, Random Calibration, Guarded Delivery, Worst Case (~1,200–1,500 LOC):**
   - Parts 1–2 (unbiasedness, variance recursion, Hoeffding tails `Lem 8`, triangle convexity & iterated $\psi_+,\psi_-$ `Lem 9`, upper/lower tails, pooled & any-dependence): ~450 LOC.
   - Parts 3–4 (`Lem 10`, simultaneous $\varepsilon_*$ & MPM, layer-cake MSE & bias, $\HPM \in \Sc$): ~350 LOC.
   - Part 5(a)–(c) (Borel–Cantelli & $O_P(N^{-1/2})$), §A.7.12 Random calibration, §A.7.13 Guarded delivery (including `Sc`/`ScG`), §A.7.14 Worst-case sharpness & class-wide tail (`D-T4-13`): ~570 LOC.

Total estimated in-house code: **~4,000–4,500 LOC** (Option A) across the modules below.

## 3. Module Architecture under `Lean/SmcBvs/Thm4/`

| Wave | Module | Paper sections / lemmas | Status |
|---|---|---|---|
| 1 | `Thm4/Statement.lean` | §4.4 (`thm:smc`) defs & structures ONLY (100% sorry-free, sole `normalLaw`) | Signed/CP1 definitions |
| 1 | `Thm4/GaussianLimit.lean` | `normalLaw = multivariateGaussian 0 Γ`, `A6:lemGauss` (Option A via `LevyConvergence`), CLT Taylor bounds (imports `Statement.lean` at integration, single `normalLaw`) | Wave 1 (Worker 1B) |
| 1 | `Thm4/AnalyticHelpers.lean` | `A6:lemHoeff`, `Lem 9` triangle/iterates, `Part 2/Lem 10(B)` algebra, `Part 3` layer-cake, `Lem 1(a)–(b)` | Integrated (`df86f2c5`, 614 LOC) |
| 1.5 | `Thm4/AbstractFeynmanKac.lean` | Standalone abstract finite-state FK engine (`Lem 5`, `Lem 6`, `Part 1`, `Part 2`, `Lem 8–10`, `Part 3`, designed at `WorstCaseInstance` class generality from the start) | Integrated (`07bb13a9`, 2,512 LOC) |
| 1.5 | `Thm4/AbstractStreamCore.lean` | Standalone adaptive categorical stream machine (`(M1)–(M3)`, `Lem 1(a)–(c)`, `Lem 12` Borel measurability) | Integrated (`053685bd`, 616 LOC) |
| 1.5 | `Thm4/AbstractCltCore.lean` | Standalone SMC martingale CF CLT engine (`A6:e-Sigma`, Steps 1–5, pooled CLT, `LevyConvergence`) | Integrated (`2051ec5b`, 1,242 LOC) |
| 2A | `Thm4/WorstCaseCore.lean` | Standalone §A.7.14 worst-case 2-state family, coalescence `(1-1/N)^T`, sharpness & `T=1` lower bound | Integrated (`224fa08c`, 1,063 LOC) |
| 2A | `Thm4/ReversibilityCore.lean` | Standalone `Lemma 0` (backward sampler) + `Lemma 3` (reversibility) + `Lemma 4` (stationary recording) | Wave 2A (CP Opus 2E) |
| 2B | `Thm4/RandomCalibCore.lean` | Standalone §A.7.12 disintegration & conditional law kernel, Part 5(a)–(c) fixed/random Borel–Cantelli, §A.7.13 guarded delivery | Integrated (`2be7852e`, 256 LOC) |
| 2B | `Thm4/PosteriorOrderCore.lean` | Standalone §A.7.2 Lemma P bridge (`SmcBvs.Posterior.ClosedForm`) + `lexLT`/`modelGt` strict total order & `IsSuccMax` | Integrated (`4384daa9`, 369 LOC) |
| 2B | `Thm4/ListCatCore.lean` | Standalone `List`-based `catIndex`/`catDraw`/`seqMap`/`drawOrder` uniform `1/m!` bijection law & joint Borel measurability | Wave 2B (Astra 2H) |
| 3A | `Thm4/Positive.lean` | §A.7.2 `Lemma P`, `hpmPost`, `Gbar`/`muT`/`GridSpace` bridge to `Statement.lean` | Integrated (`02dc650c`, 336 LOC, 68 theorems) |
| 3A | `Thm4/NormalBridge.lean` | Option A `normalLaw = multivariateGaussian`, `A6:lemGauss`, `sigmaMat = AbstractCLT.sigma`, pooled CLT bridge | Wave 3A (Astra 3B) |
| 3A | `Thm4/RandomGuardBridge.lean` | Complete `thm_smc_guarded`, `Part 5(a)–(c)`, `thm_smc_random_calib_fixedN`, and `thm_smc_random_calib_asymp` reductions | Wave 3A (Astra 3C) |
| 3B | `Thm4/WorstCase.lean` | Complete 6-conjunct proof of `thm_smc_worst_case` (`WorstCaseCore` + `AbstractFeynmanKac`, including `D-T4-13`) | Wave 3B (Astra 3D) |
| 3B | `Thm4/Part123Bridge.lean` | Parts 1–3 & Part 5(a) rates bridge via concrete `AbstractFeynmanKac` instance & `Positive` | Wave 3B (Astra 3E) |
| 2 | `Thm4/StreamMachine.lean` | §A.7.1 `(M1)–(M3)`, §A.7.4 `Lemma 1(c)`, §A.7.12 `Lemma 12` measurability | Planned |
| 2 | `Thm4/Structure.lean` | §A.7.5 `Lemma 2` (`P1`, `P2`, `P3`) | Planned |
| 2 | `Thm4/Invariance.lean` | §A.7.6 `Lemma 3` (reversibility) & `Lemma 4` (stationary rounds & recording) | Planned |
| 2 | `Thm4/Martingale.lean` | §A.7.7 `Lemma 5` (exact values) & `Lemma 6` (martingale decomposition) | Planned |
| 3 | `Thm4/Part12.lean` | §A.7.8–§A.7.9 Parts 1–2 (`Lem 8`, `Lem 9`, variance, tails, pooled, any dependence) | Planned |
| 3 | `Thm4/Part34.lean` | §A.7.10–§A.7.11 `Lem 10`, Part 3 (simultaneous, MPM, MSE, bias), Part 4 (best model, $\succ$) | Planned |
| 3 | `Thm4/Part5.lean` | §A.7.12 Part 5(a)–(c) + Part 5(d) CLT Steps 1–5 & pooled | Planned |
| 3 | `Thm4/RandomGuardWorst.lean` | §A.7.12 Random calibration, §A.7.13 Guarded delivery, §A.7.14 Worst case | Planned |
| 4 | `Thm4/Proof.lean` | The 9 main `thm_smc_*` statements (`sorry` at CP1; proved in Wave 4 via `Part12`, `Part34`, `Part5`, `RandomGuardWorst`) | CP1 stubs → Wave 4 final |

### 3.1 Standalone-Core → `Statement.lean` Bridge Target Map

| Core module | Standalone objects / theorems | Target `Statement.lean` objects |
|---|---|---|
| `Thm4/GaussianLimit.lean` | `multivariateGaussian`, `lemGauss_tendsto`, CF Taylor bounds | `normalLaw`, `Vtil`, `VtilPool`, `thm_smc_part5(d)` |
| `Thm4/AnalyticHelpers.lean` | Hoeffding MGF (`Lem 8`), `ψ₊`/`ψ₋` iterates (`Lem 9`), `Lem 10(B)`/layer-cake | `Vbound`, `E2bound`, `epsH`, `epsB`, `epsStar`, `ellA` |
| `Thm4/AbstractFeynmanKac.lean` | `FKModel` (`(P1)–(P2)`, `T_t` invariant on `q_t`), `Lem 5–6`, `Part 1–3`, class tail | Both `islandRun` (`Part 1–3`) AND `WorstCaseInstance`/`wcPmf`/`wcW`/`wcProbAbsGt` (`D-T4-13`) |
| `Thm4/AbstractStreamCore.lean` | `CatProgram`, adaptive stopping-index decomposition (`Lem 1`), Borel measurability (`Lem 12`) | `islandRun`, `stageStep`, `termStep`, `drawBackward`, `drawOrder`, `drawStep`, `(P1)–(P3)` |
| `Thm4/ListCatCore.lean` | `List`-based `catIndex`/`catDraw`/`seqMap`/`drawOrder` (`1/m!` law) + joint measurability | Literal (`rfl`) definitions in `Statement.lean` §4–5; supports `StreamMachine` & `Lem 12` |
| `Thm4/AbstractCltCore.lean` | Martingale CF CLT Steps 1–5 + pooled limit + `LevyConvergence` | `sigmaMat`, `Hback`, `zetaT`, `muT`, `piBar`, `fVec`, `Vtil`, `VtilPool`, `thm_smc_part5(d)` |
| `Thm4/ReversibilityCore.lean` | `ModelSpec`, `Lem 0` (`FTable` for `k ≤ K`), `Lem 3` reversibility, `Lem 4` stationary `hRec` | `drawBackward`, `stepProb`, `Rker`, `Kker`, `KTker`, `piBar`, `hRec` |
| `Thm4/WorstCaseCore.lean` | 2-state family (`M = 1` vs `M > 1` collapsed grid), coalescence `(1-1/N)^T`, `T=1` lower bound | `WorstCaseInstance`, `wcPmf`, `wcW`, `wcMean`, `wcVar`, `wcProbLE`, `wcProbAbsGt`, `wcM` |
| `Thm4/RandomCalibCore.lean` | `IndepFun` disintegration, `condLaw` kernel, fixed/random Borel–Cantelli, guarded inequalities | `CondProbLE`, `CondMeanEq`, `CondMeanLE`, `CondAbsMeanLE`, `condLawIsland`, `condLawPool`, `GuardedSpec`, `ScoredSpec` |
| `Thm4/PosteriorOrderCore.lean` | `ValidData` → `ClosedForm` (`Lem P`), `lexLT`/`modelGt` strict total order, `IsSuccMax` | `ValidData`, `Zev`, `piPost`, `pipPost`, `modelGt`, `IsSuccMax`, `hpmPost`, `pi0`, `dFunc`, `qPhi`, `Mn` |

### 3.2 Key Technical Invariants & Stream / Measurability Plan

1. **Countable-disjoint-union measurability on `Calib × streams` (`Lem 12`):** `Calib = (Σ T, GridSpace T × ℕ) × {N // 1 ≤ N}` is a countable disjoint union over `(T, N, L)`. Prove measurability on each fiber `(GridSpace T × {N} × {L}) × streams` (where the operation count `κ̄(T, N, L, p, B)` is fixed and only finitely many stream coordinates `[0, κ̄)` are read, with fixed outcome labels per draw kind & input), then assemble on `Calib × streams` and `GridL × streams`.
2. **`IsIIDUniformStream` → finite-window product law:** For any fixed horizon `κ̄`, push `(fun ω (i : Fin κ̄) => U ω i)` to `Measure.pi (fun _ : Fin κ̄ => volume.restrict (Ico 0 1))` using `iIndepFun` and coordinate marginals, giving explicit Fubini integration and freezing (`Lem 1(a)–(b)`).
3. **Per-step cursor-threading law & measurability in `islandRun`:** Establish law + joint measurability at every atomic constructor (`catDraw`, `drawBackward`, `drawBlockSizes`, `drawSubsets`, `drawOrder`, `drawStep`, `runSteps`, `drawRound`, `stageStep`, `termStep`) so `islandRun` satisfies both `Lem 1(c)` and `(P1)–(P3)`.
4. **Lemma 0 (`FTable`):** Restrict `FTable` / backward-sampler normalization identities to `k ≤ K` and reachable non-zero residuals `(S_b)` in `drawBlockSizes` and `drawSubsets`.
5. **Lemmas 3–6 invariants:**
   - Prove support on `Ω` for `pi0`, `gammaPhi`, `stepProb`, `Rker`, `Kker`, and `KTker` (paths on `[0,1)^ℕ` stay in `Ω`).
   - In `stepProb .indep`, **marginalize out the auxiliary proposal `ξ`** first (`∑ ξ, stepProb .indep S S' ξ = q_0 → MH kernel`), yielding a binary state kernel reversible w.r.t. `q_φ`.
   - Keep `TerminalRecord p (mStar p ss.B) L` (stage `T`) strictly distinct from model states `Finset (Fin p)` (stages `t < T`) in `Qop`, `QopT`, `Hback`, and `covFin`.
   - Account for **`(P3)`'s particle-vs-round permutation**: `termStep` loops over rounds outer and particles inner (`seqMap` sequentially per round `L + 4`), whereas `KTker` factors per-particle over `L + 5` rounds; bridge via freezing / `Lem 1(c)` (independent streams per particle move inside each round factor across particles!).
6. **`CondProbLE` outer measure & `D-T4-5`:** `CondProbLE` uses outer-measure monotonicity on nonmeasurable sets (`{S ∉ Sc}`, `{HPMhat ≠ HPM}`) dominated by the measurable `B_S^r`; `D-T4-5` gives marginal-only law invariance across fixed list permutations (pointwise values on streams differ).

## 4. Paper Delta / Proof-Prose Fixes (`CP1_thm4.md` §1.4)

- **`PD-T4-1` (Part 3 case split at `A6_thm4.tex` l.633, spotted by Astra 2A):** `04_main_results.tex` l.472–473 defines $\varepsilon_* := \min\{\varepsilon_H, \varepsilon_B\}$ if $\varepsilon_B \le 1$, and $\varepsilon_* := \varepsilon_H$ otherwise. In `A6_thm4.tex` l.633, the proof writes "If $\varepsilon_* = \varepsilon_B$, then $\varepsilon_B \le 1$ by the definition of $\varepsilon_*$", which fails in **abstract weights** when $M = 8$ and $\varepsilon_H = \varepsilon_B > 1$ (e.g., two-state $\pi_0 = (1/16, 15/16)$, $e^d = (1, 1/15)$, $T = N = R = p = 1$, $\alpha = 1/2$, giving $M = 8$ and $\varepsilon_H = \varepsilon_B = 8\sqrt{\log 8} > 1$, where the definition picks the "otherwise" branch $\varepsilon_* = \varepsilon_H$, which numerically equals $\varepsilon_B$). The Part 3 statement is unaffected: splitting instead on `if ε_B ≤ 1 ∧ ε_B ≤ ε_H` (giving `ε_* = ε_B ≤ 1`, apply Lemma 10(B)) vs `else` (giving `ε_* = ε_H`, apply Lemma 10(H)) proves the exact statement via the same route.
- **`PD-T4-2` (Scoring vs compulsory $\pi_0$-draws at `A6_thm4.tex` l.135, spotted by Astra 2B):** `A6_thm4.tex` l.135 informally writes "The recording (S4) and the scoring (S5) are deterministic functions of the results", whereas (S5) (`03_assumptions.tex` l.343–346) allows $\mathcal S$ to include models inherited from the calibration. As `A6_thm4.tex` itself explicitly notes at l.904–908 (and Lemma 12 at l.875), the deterministic function of the island draw results is the **compulsory scoring of start draws and independence proposals** (the event $B_S^r$: "no draw from $\pi_0$ of island $r$ equals $S$"), which satisfies $\{S \notin \mathcal S\} \subseteq B_S^r$ and is jointly Borel measurable on $\mathfrak C \times ([0,1)^{\mathbb N})^R$. No change to Lemma 1, Lemma 12, or Part 4.
- **`PD-T4-3` (`A6:lemGauss` via Mathlib `LevyConvergence.lean` — HQ Decision 1, Option A APPROVED):** Replace the paper's Gaussian-smoothing inversion (`A6` l.773–860, `A6:lemG` `(G2)`/`(G4)` + Steps A–E) and unused intermediate uniform $L^2$ bound (`A6` l.757–758) with Mathlib's `ProbabilityMeasure.tendsto_of_tendsto_charFun`, `charFun_multivariateGaussian`, and `normalLaw d Γ = multivariateGaussian 0 Γ` (singular PSD $\Sigma$ covered) plus Lemma 12 measurability of `Vtil`/`VtilPool`.
