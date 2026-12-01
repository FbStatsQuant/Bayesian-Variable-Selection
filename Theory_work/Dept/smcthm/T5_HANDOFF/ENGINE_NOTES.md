HANDOFF to THM5 lead, unreviewed

# Engine reading for the Theorem 5 mechanism (Maker-Fable, 2026-12-01)

State: notes as they stood when SMC-THM was paused. Section 1 is read from the source. Section 2 is read from stored records. Section 3 is my interpretation and has not been checked by anyone.

## 1. What the engine does (v3.1.1, tag method-v3.1.1-listpip, `Scripts/SMC_BVS/core/cpp/v3_engine.h`)

- **Path.** A particle's log target at temperature φ is `lg0 + phi*d` (l.14), with `lg0 = logprior[k] + comp(S)`, `d = (logm − logm0) − comp(S)` (l.95–97). So log γ_φ(S) = log prior(|S|) + (1−φ)·comp(S) + φ·log BF(S): a geometric path from the block composite to the true marginal likelihood. The size prior is the same at every temperature.
- **One round** (l.202–214) is m = p + B + 2 elementary steps in a fresh uniformly random order (l.195–200):
  - p Gibbs updates, one per predictor (l.113–132). Update j draws the inclusion of j from its exact conditional under γ_φ. The recorded value o_j is taken before the draw (l.128). If j is out and |S| = K, the addition is infeasible and o_j = 0 (l.116–117).
  - one uniform swap (l.146–159), B ≤ 16 neighbour swaps (l.162–180), one independence proposal from π₀ (l.182–192), all Metropolis–Hastings at γ_φ.
- **So every particle gets a full Gibbs sweep over all p predictors at every temperature.** A run makes T + L + 4 sweeps per particle. This is not a random-scan chain with one flip per step.
- **One island** (l.274–368): N draws from π₀; then for t = 1..T: reweight by exp{(φ_t − φ_{t−1}) d}, evidence increment, multinomial resampling (l.234–259, at every stage), one round at φ_t; then L burn-in rounds and Hm = 4 measured rounds at φ = 1. PIP_rj is the plain average of the recorded o_j over particles and measured rounds (l.364). The final particles are not weighted.
- **Ledger** (`v3_ledger.h` l.66–114): no per-event archive. It keeps the top models by F and the provenance of the best model: the event (phase, island, stage, round, particle, position, φ, mechanism) at which it was first scored. A Gibbs update scores both configurations, so "first scored" does not mean "first occupied".
- **Local search from the start mode (LS0)** (l.379–419) is part of the method: steepest ascent in F over all single flips and swaps, strict improvements only, and every model it scans is offered to the best-model ledger. So the reported best model can come from LS0 alone, without any particle. The inclusion probabilities, and so the median model, come from the particles only.
- **1M engine** (e993ece2, `Scripts/SMC_BVS/engine_v4/`): `src/island/README.md` states that the algorithm is `core/cpp/v3_engine.h:269-368` with a fixed grid, in a label-major implementation, golden-tested against `v3::Engine::run_island`. I read `include/v4/island/kernel.h` (flip scores and odds, same formulas) and the README. I did not read `island_run.h`, `island_pm.h`, `island_lm.h`.

## 2. What the stored 1M records already say

Source: `_local/engineering/records/p1m_s1/<run>/eval.bin.json` (`selection.prov_hpm_ev`, `fit.meta.ls0`, `pip.eq`) and `island_1.bin.json` (T, L, N). log π₀(S₀) and "mode misses" are from START_MASS §1. Maker-Astra found the first-scoring field independently.

| run | log π₀(S₀) | mode misses / adds | T | best model first scored | LS0 from the start mode | min true PIP / max null PIP |
|---|---|---|---|---|---|---|
| SNR 3 shuffled | −23.0 | 1 / 1 | 34 | pilot, stage 1, φ = 0.111, Gibbs flip | 1 move, reaches S₀ | 1 / 0.222 |
| SNR 2 shuffled | −51.6 | 5 / 0 | 29 | final bridge, stage 6, φ = 0.243, Gibbs flip, island 1 | 5 moves, reaches S₀ | ≈1 / 0.026 |
| SNR 1.5 shuffled | −41.3 | 6 / 0 | 29 | pilot, stage 9, φ = 0.818, Gibbs flip | 2 moves, **stops at F = −696.60; F(S₀) = −681.43** | 0.997 / 0.197 |
| SNR 1 shuffled | −75.6 | 9 / 0 | 6 | best model is not S₀ (F = −697.98 > F(S₀) = −744.34) | 0 moves | fails; statistical |
| SNR 3 index order | −1.0 | 0 / 0 | 12 | start table, φ = 0 | 0 moves, mode = S₀ | 1 / 0.221 |
| p = 1e5 SNR 2 shuffled (R1c) | not in START_MASS | mode size 8 | 24 | final bridge, stage 1, φ = 0.108, Gibbs flip | 2 moves, reaches S₀ | ≈1 / 0.033 |

All runs: N = 2,500, L = 9, 16 islands. In every successful shuffled run the best model is S₀.

Facts that follow:
1. S₀ is first scored by a **Gibbs flip, early in the path** (φ from 0.11 to 0.82), in the pilot or the first stages of the final bridge. It does not wait for φ = 1.
2. At SNR 3 and SNR 2, **steepest ascent from the start mode reaches S₀ by single moves** (1 and 5). There is an increasing single-move path from the start mode to S₀.
3. At SNR 1.5, **steepest ascent from the start mode stops at a local maximum 15.2 log units below S₀**, and the sampler still finds S₀. An "increasing path from the start mode" assumption does not cover this run.
4. The posterior mass of S₀ is below 1/2 in the successful shuffled runs (START_MASS §1 bounds). The median model equals S₀ because the inclusion probabilities are on the right side of 1/2, not because the posterior concentrates on S₀.

The S1/S2 records (`_local/engineering/runs/S1S2/smcbvs/<setting>/rep_<rrr>.rds`) hold `extra$stage_table` (30 columns per stage) and `extra$top_models`. I opened one (S2_090 rep 1) and did not analyse the stage table. `extra$stage_fields_missing` says the mean model size per stage is not recorded.

## 3. Interpretation (mine, unchecked)

- **Which part does the work.** The Gibbs sweeps. Each sweep offers every missing true predictor once, at its exact conditional odds under γ_φ. Resampling then multiplies the particles that have gained true predictors, because d rises. The independence proposals cannot matter when π₀(S₀) is 1e−10 or less. I have no evidence yet on how much the temperature path adds to sweeps at φ = 1 alone.
- **Why a poor start is repaired.** π₀ scores each block against the response alone, so a true predictor is judged against a noise level that still contains the signal of the other blocks. Under the full likelihood, each true predictor added lowers the residual variance and makes the remaining ones easier to add. This is a cascade. Fact 3 says the first steps of the cascade can be downhill at low signal; then a rare uphill Gibbs flip in a population of 40,000 particles, followed by resampling, would be needed. This is a hypothesis.
- **A statement that is too strong but easy.** If at every state of the capped model space the conditional inclusion probability at φ = 1 is above 1/2 for every true predictor and below 1/2 for every null, then every recorded o_j is on the right side of 1/2 and the median model equals S₀ for every run, with no probability involved (the size cap aside). Fact 3 shows this fails on our data at the start mode. A usable assumption has to be this condition on a region, plus an argument that the particles are in the region during the measured rounds.
- **Candidate direction.** Assume (i) correct conditional odds at φ = 1 on a region G, for example all models with at most k̄ predictors; (ii) the particles are in G at the end of the bridge, which for a size-defined G is a condition on model sizes under π₀ and along the path, and the size distribution of π₀ is computable; (iii) G is left with small probability in a sweep. Then L + 4 sweeps at φ = 1 put the recorded probabilities on the right side, for any N. This would use the moves at φ = 1 only and would not explain fact 1 or fact 3.
- **What standard assumptions give.** Under a sparse eigenvalue bound and a minimum signal, the usual argument gives that from every underfitted model some missing true predictor has favourable odds (the best one), not every one (Yang, Wainwright and Jordan 2016 use this; not yet through the citation check). Their mixing bound counts single flips, in numbers far above our T + L + 4 sweeps. With masking (correlated true predictors with opposing effects) a single true predictor can have unfavourable odds. A condition that every missing true predictor is detectable given any small model is stronger than Theorem 2(b)'s hypotheses.
- **Evidence.** None of the above controls the evidence estimate. Theorem 4 keeps it unbiased; the stored runs show it can be too low.
