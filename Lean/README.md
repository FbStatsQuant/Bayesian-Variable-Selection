# SMC-BVS in Lean 4

Machine-checked proofs of the theory of the SMC-BVS paper (`Manuscript/jrssb_draft`): 50 main theorems, audited together
by `scripts/check.sh`. The state of each main (build, axioms, match with the paper) is in `REVISION_2026-12.md`.

The only unproved inputs are the paper's assumptions, stated as structures and hypotheses of the theorems. No `axiom`,
`sorry`, `admit` or `native_decide`; `#print axioms` of every main shows only `propext`, `Classical.choice`, `Quot.sound`.

## Results

| Paper | Mains (namespace `SmcBvs`) | File (`SmcBvs/…`) | Statement mapped to the paper in |
|---|---|---|---|
| Theorem 1 | `thm_th_dist`, `thm_th_dist_window`, `thm_th_dist_density`, `thm_th_dist_window_density` | `ThmD/Proof.lean` | `CP1.md`, `CP1_v1.1.md`, `CP1_thm1_size.md` |
| Theorem 2, Corollary 1 | `thm_th_select`; `cor_fixed_effects` | `ThmS/Proof.lean` | `CP1_thm2.md` |
| Theorem 3 | `thm_mis` | `ThmM/Proof.lean` | `CP1_thm3.md` |
| Corollary 2 | `cor_many_dist`, `cor_many_dist_window`, `cor_many_select` | `Cor2/Proof.lean` | `CP1_cor2.md` |
| Corollary 2G | `cor2g_part1_*` (2), `cor2g_part2_*` (6) | `Cor2G/Proof.lean` | `CP1_cor2g.md` |
| Corollary 3 | `cor_coef_*` (6) | `Cor3/Proof.lean` | `CP1_cor3.md` |
| Theorem 4 | `thm_smc_*` (9) | `Thm4/Proof.lean` | `CP1_thm4.md` |
| Theorem 5, Corollary 4, Remark `rem:search` | `thm_bridge_*` (13); `cor_visit`; `rem_search*` (3) | `Thm5/Proof.lean` | `CP1_thm5.md` |

The full list of names is the `MAINS` line of `scripts/check.sh`. The `CP1_*.md` files also list every place where the Lean
statement differs from the paper; for Theorems 1 and 2 see `PAPER_DELTA.md`, `PAPER_DELTA_thm2.md` as well.

## Build and check

```bash
cd Lean
lake exe cache get                 # unpack prebuilt Mathlib oleans
lake build
scripts/check.sh                   # build, source audit, axiom audit of every main
scripts/statement_guard.sh         # no statement of a main, or anything it rests on, has changed since the baselines
```

On Owls, builds go only through `scripts/owls_build.sh` (one queue, fixed CPUs, memory cap); its header says how. Toolchain
`leanprover/lean4:v4.35.0-rc2`, Mathlib rev `065356127b1dc0016f66b7283ce0ce2c4055aa55`.

## File map

| Folder (`SmcBvs/…`) | Content |
|---|---|
| `Model/` | data sets, sample moments (divisor n−1), retained columns, exceptional data sets, standardisation; the truth along n |
| `Prior/` | model prior, slab, inverse-gamma prior on the variance |
| `Posterior/` | likelihood, posterior by Bayes' formula (`postProb`), closed forms proved from it |
| `Assumptions/` | the assumptions of Theorem 1, one structure each |
| `Hellinger/`, `Scale/` | Hellinger distance and its reduction; invariance under affine changes of the response |
| `LinAlg/`, `Probability/` | λ_min, projections, determinant ratios, nets; Gaussian, χ² and sub-exponential tails |
| `Design/`, `Frame/` | the design event; the frame for fixed designs shared by Theorems 1 and 2 |
| `Dist/` | the fixed-design contraction result behind Theorem 1 (`Dist1Tests.lean`) |
| `ThmD/`, `ThmS/`, `ThmM/`, `Cor2/`, `Cor2G/`, `Cor3/`, `Thm4/`, `Thm5/` | one folder per result: `Statement.lean` has the definitions the mains use, `Proof.lean` the mains; `NonVacuity.lean`, where there is one, shows that the hypotheses can hold together |

Frozen states are git tags (`ARCHIVE_TAGS.md`). `tasks/` and `plan/` hold the working records of finished tasks. Entry point
for a new maintainer: `HANDOFF.md`.

## Assumptions of Theorem 1

`SmcBvs.thm_th_dist` takes the fixed constants `s A cψ κbar` and `L` (`s : ℕ`, `1 ≤ A`, `1 ≤ L`, `0 < cψ`, `0 < κbar`; `L`
is quantified after the constant `C1`) and, for a sequence `tr : TruthSeq` with data laws `P n`:

| Paper | Lean structure (`SmcBvs/Assumptions/Basic.lean`) | Fields |
|---|---|---|
| A1 Gaussian linear model | `GaussianLinearModel tr P` | `σ_pos`, `law : P n = tr.iidLaw n` |
| A2 Sparsity | `Sparsity tr s` | `card_S0_le` |
| A3 Dimension | `Dimension tr A` | `bounds` (for n ≥ 2; deviation D1) |
| A4 Sub-Gaussian predictors | `SubGaussian tr L` | `memLp_two`, `var_pos`, `mgf_le` |
| A5 No near-exact collinearity | `NoNearCollinearity tr cψ` | `lmin_ge` |
| A6 Bounded signal-to-noise ratio | `BoundedSNR tr κbar` | `var_le : evariance (xᵀβ*) ≤ κ̄ σ*²` |
| model §2, §3 | definitions in `Model/`, `Posterior/`, `Hellinger/` | `TruthSeq.Px_prob` (Pₓ is a probability law) |
| prior §2 | definitions in `Prior/` | a₀ = b₀ = 0.01 |
