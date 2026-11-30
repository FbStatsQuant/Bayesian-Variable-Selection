# Lean Department, Theorem 1 task: decisions log

Task lead: Opus 5.5 (Claude Personal, high). Manager rulings and HQ approvals are recorded here when relayed.

| # | Date | Decision | Why | Status |
|---|---|---|---|---|
| L-1 | 2026-11-30 | One Lake project at `Lean/` (library `SmcBvs`); the `Lean/BVSCert` stub is removed (its one smoke lemma dropped). Toolchain v4.35.0-rc2 and Mathlib rev 065356127b1d kept. | Brief: single Lean root; no newer pin needed (Mathlib at this rev has `gaussianReal`, `multivariateGaussian`, `gammaMeasure`, sub-Gaussian/Hoeffding, VC/shatter combinatorics). | lead |
| L-2 | 2026-11-30 | The posterior is **defined by Bayes' formula** from the paper's priors and working likelihood (`Posterior/Basic.lean`), not by the closed forms eqs. `condpost`/`marglik`. | The paper's object is "the exact posterior"; the closed forms are derived claims. Proving conjugacy in Lean (planned `Posterior/Conjugacy.lean`) removes trust in the derivation. Version choice: the Bayes-formula version, pointwise in the data (deviation D3). | for HQ review (CP1) |
| L-3 | 2026-11-30 | Probabilities of data events are **outer measures** (`P n {D | …}` on an arbitrary set). | Avoids a measurability side condition; an outer-measure bound implies the bound for any measurable version. | for HQ review (CP1) |
| L-4 | 2026-11-30 | Expectations that may be infinite (`E exp(t wᵀζ)` in `a:th-subg`, the Hellinger affinity) are lower Lebesgue integrals (`∫⁻`). | Bochner integrals return 0 on non-integrable functions, which would weaken `a:th-subg` silently. | for HQ review (CP1) |
| L-5 | 2026-11-30 | `λ_min` is defined as the infimum of the Rayleigh quotient (`LinAlg/LambdaMin.lean`); its equality with the smallest eigenvalue of a symmetric matrix is a planned lemma. | Equivalent for symmetric matrices (Courant–Fischer); avoids carrying a symmetry proof inside the assumption. | for HQ review (CP1) |
| L-6 | 2026-11-30 | `a:th-dim` is required for `n ≥ 2` only (deviation D1). | Literally, `2 ≤ p ≤ n^A` is false at `n = 1` (`1^A = 1`), which would make every hypothesis set unsatisfiable and the theorem vacuous. Requiring it for `n ≥ 2` is a weaker hypothesis, so the theorem is stronger. | for HQ review (CP1) |
| L-7 | 2026-11-30 | Builds use `nice -n 10 taskset -c 0-7 lake build`. | `lake` has no `-j` flag at this toolchain; `taskset` caps the build at 8 cores as the brief requires. | lead |

## L-8 (11-30) χ²-type variables are characterised by their mgf

`Probability/ChiSquare.lean` states (F1), (F2) (= [P1] lem:chi(a)) and Laurent–Massart for any real variable `X` with
`mgf X μ u = (1 − 2u)^{−r/2}` (`ChiSqMgf`), or with `≤` on `[0, 1/2)` plus `X ≥ 0` (`ChiSqMgfLe`, "stochastically at most
χ²_r"). It does not use a χ² law. The Gaussian module later proves `ChiSqMgf` for `‖P z‖²/σ²` from (F4)/rotation
invariance. This splits the probability work into two independent pieces and avoids building χ² laws as measures. It is
not a deviation: the paper's uses of χ² go through the mgf (Chernoff) only, except lem:chi(b),(c), which Lemma X does not
use.
