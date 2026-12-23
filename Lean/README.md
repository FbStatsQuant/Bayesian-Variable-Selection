# SMC-BVS Lean: Theorem 1 (consistency of the fitted density)

A machine-checked Lean 4 proof of Theorem 1 (`thm:th-dist`) of the SMC-BVS paper
(`Docs/Writing/paper_smcbvs/sections/03_theory.tex`, branch `writing/main` at 954a81f1, l.225–256).
Brief: `BRIEF.md`. Status: `STATUS.md`. Checkpoint 1 (statement): `CP1.md`.

The only unproved inputs allowed in the final build are the paper's assumptions, stated once each as a `structure`
taken by the main theorem. No `axiom`, no `sorry`, no `admit`, no `native_decide`; `#print axioms
SmcBvs.thm_th_dist` must show only `propext`, `Classical.choice`, `Quot.sound`.

## Build

```bash
cd Lean
lake exe cache get                          # unpack prebuilt Mathlib oleans (shared ~/.cache/mathlib)
nice -n 10 taskset -c 0-7 lake build        # at most 8 cores on Owls (lake has no -j flag)
scripts/check.sh                            # final mode: build + axiom audit + sorry/admit/native_decide/axiom audit
scripts/check.sh --allow-sorry              # checkpoint mode: reports sorries instead of failing
```

Toolchain `leanprover/lean4:v4.35.0-rc2`, Mathlib rev `065356127b1dc0016f66b7283ce0ce2c4055aa55` (unchanged from
the old `Lean/BVSCert` stub, which this project replaces; same pin as the BNP Lean library).

## File map

| File | Content | Paper / proof source |
|---|---|---|
| `SmcBvs/Model/Data.lean` | data sets, sample moments (divisor n−1), retained columns, exceptional data sets, standardisation | §2 eq. `standardise`; §3 "Exceptional data sets" |
| `SmcBvs/Model/Truth.lean` | `TruthSeq` (p, Pₓ, α*, β*, σ* along n), population moments, ζ, Corr, b_j, row law, i.i.d. data law | §3 eq. `th-truth`, `th-beff`; `a:th-gl` |
| `SmcBvs/Prior/ModelPrior.lean` | w(k), K, ϖ(k), Ω, π(S) | §2 eqs. `space`, `modelprior` |
| `SmcBvs/Prior/Slab.lean` | Gram matrix, slab density N(0, nv(G_S+I)⁻¹), IG(a₀,b₀) density, a₀ = b₀ = 0.01 | §2 eq. `slab`, variance prior |
| `SmcBvs/Posterior/Basic.lean` | likelihood, Bayes-formula posterior `postProb`, map to original units, fitted mean | §2 eqs. `lik`, `posterior`; §3 "The posterior" |
| `SmcBvs/Hellinger/Basic.lean` | φ, d_H, `dH` of a draw, εₙ | §3 eqs. `th-dens`, `th-hell`, `th-rates` |
| `SmcBvs/LinAlg/LambdaMin.lean` | λ_min as the infimum of the Rayleigh quotient | `a:th-nec` |
| `SmcBvs/Assumptions/Basic.lean` | the six assumptions as structures | §3.2 |
| `SmcBvs/ThmD/Statement.lean` | **Theorem 1** `SmcBvs.thm_th_dist` | `thm:th-dist` |
| `SmcBvs/Posterior/Conjugacy.lean` | (planned) well-definedness, closed forms, contrast identity | [P1] lem:slab, lem:IGint, prop:closed, T01(i) |
| `SmcBvs/Scale/Basic.lean` | (planned) L-SCALE | `shared/L-SCALE.md` |
| `SmcBvs/Design/{Basic,B1,B2,LDes,BR}.lean` | L-DES v1.1 (B1, B2-core, B2, window lemmas; `BR`: Lemma BR, 𝓔₀, (P⁺), (iv)′) | `shared/L-DES.md` v1.1, `Dept/a6_snr/BRIDGE.md` |
| `SmcBvs/Hellinger/Reduction.lean` | (planned) L-HELL (H-pop), (H-id) | `shared/L-HELL.md` |
| `SmcBvs/Dist/Transfer.lean` | (planned) Lemma T | W3-DIST `T.md` |
| `SmcBvs/Dist/LemmaX.lean` | (planned) Lemma X, Lemma V(a) | W3-DIST `X.md` |
| `SmcBvs/Dist/Dist1.lean` | (planned) DIST-1 (1.1) and its good event | W3-DIST `DIST12.md` |
| `SmcBvs/Size/Tail.lean` | (planned) size tail inside Lemma X, cutoff mₙ(t) | `X.md` X4(a); L-SIZE |
| `SmcBvs/Probability/*.lean` | (planned) Gaussian, χ²/Gamma, sub-exponential tools (replace old axioms G1, P1–P4) | — |
| `SmcBvs/LinAlg/Spectral.lean` | (planned) smoother, determinant ratios, interlacing | [P1] lem:spec; L-SCORE(1) |
| `SmcBvs/ThmD/Proof.lean` | (planned) PROOF.md §3–§6 assembly | `Archive/Theory_work/Dept/wave2/D/PROOF.md` |
| `scripts/check.sh` | build + audits | — |

## Assumption ↔ hypothesis table

The main theorem `SmcBvs.thm_th_dist` takes the fixed constants `s A L cψ κbar` with `1 ≤ A`, `1 ≤ L`, `0 < cψ`,
`0 < κbar` (`s : ℕ`), and, for a sequence `tr : TruthSeq` with data laws `P n`, the hypotheses:

| Paper | Lean structure (`SmcBvs/Assumptions/Basic.lean`) | Fields |
|---|---|---|
| `a:th-gl` Gaussian linear model | `GaussianLinearModel tr P` | `σ_pos`, `law : P n = tr.iidLaw n` |
| `a:th-sparse` Sparsity | `Sparsity tr s` | `card_S0_le` |
| `a:th-dim` Dimension | `Dimension tr A` | `bounds` (for n ≥ 2; deviation D1) |
| `a:th-subg` Sub-Gaussian predictors | `SubGaussian tr L` | `memLp_two`, `var_pos`, `mgf_le` |
| `a:th-nec` No near-exact collinearity | `NoNearCollinearity tr cψ` | `lmin_ge` |
| `a:th-bs` Bounded signal-to-noise ratio (LOCK v1.1; `CP1_v1.1.md`) | `BoundedSNR tr κbar` | `var_le : evariance (xᵀβ*) ≤ κ̄ σ*²` |
| model §2, §3 | definitions in `Model/`, `Posterior/`, `Hellinger/` | `TruthSeq.Px_prob` (Pₓ is a probability law) |
| prior §2 | definitions in `Prior/` | a₀ = b₀ = 0.01 |
