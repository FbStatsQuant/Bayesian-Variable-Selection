# HANDOFF to THM5 lead, unreviewed

Snapshot at the owner's pause, 1 December 2026. The provenance below is recorded. The candidate mathematical condition is exploratory and has not been verified on any reported design. T5_CHECK.md and EXAMPLES.md are preserved as historical inputs. The START_MASS report has since arrived. If the old start-concentration proposition is retained, the judge's rulings at 185b5195 govern its revision.

## What actually scored the truth

For the three successful shuffled million-column fits, the returned highest-scoring model and MPM both equal the truth. For each, the ledger provenance of the winning score is a Gibbs flip. The index-order control has a different provenance. Values come from the existing Engineering records under `_local/engineering/records/p1m_s1/L_p1e6_*/eval.bin.json`, fields `selection.prov_hpm_ev`, `selection.hpm_eq_S0`, `selection.mpm_eq_S0`, and `pip.eq.{min_true,sup_null}`. Posterior mass upper bounds use the list evidence in START_MASS §1. The exact PIPs are unavailable.

| Data | Truth score provenance | Temperature, stage | Upper bound on exact truth mass | Smallest measured true PIP / largest measured null PIP |
|---|---|---|---:|---:|
| SNR 3 shuffled (901) | Pilot, Gibbs flip | 0.11050, 1 | exp(−1.093) ≈ 0.335 | 1.000 / 0.222 |
| SNR 2 shuffled (902) | Final bridge, Gibbs flip | 0.24269, 6 | exp(−0.770) ≈ 0.463 | 1.000 / 0.026 |
| SNR 1.5 shuffled (903) | Pilot, Gibbs flip | 0.81791, 9 | exp(−1.225) ≈ 0.294 | 0.997 / 0.197 |
| SNR 3 index order (901) | Block table | 0, table | exp(−1.093) ≈ 0.335 | 1.000 / 0.221 |

These are the earliest recorded offers in the engine's event-key order. A Gibbs flip scores the alternative before deciding whether to move. It witnesses a particle one flip away, even if the candidate was rejected. A pilot discovery can feed the merged ledger. It does not initialize the final particle population at the truth. At SNR 1 shuffled, the truth was outside the retained store and both reported models were wrong. Absence from a bounded store alone cannot establish that a model was never evaluated. Engineering's START_MASS §§1, 3–4 covers 5 stored 1M setups and 20 regenerated S1/S2 data sets checked against recorded scores.

## Which computation can explain which output?

At temperature ξ the Gibbs log odds for a feasible inclusion are the convex combination of the block log odds and the full posterior log odds. Each random-order sweep tests every predictor against the particle's current model, so a true predictor can become visible after another enters, including across blocks. Uniform and graph-neighbor swaps can also change the support; the latter uses a reverse-proposal correction. The independence move proposes from the block start. Resampling duplicates models already present and can amplify promising lineages. It cannot create a new support. Independent islands give more opportunities for discovery. The four terminal measured sweeps average pre-Gibbs conditional probabilities. The ledger, including table hits and local search, has no direct role in that average. Evidence is fixed at the last bridge reweighting.

Tagged source locations are `method-v3.1.1-listpip:Scripts/SMC_BVS/core/cpp/v3_engine.h:111–131,145–216,283–335,342–365`, and at `e993ece2:Scripts/SMC_BVS/engine_v4/`, `src/island/island_pm.h:33–146`, `island_lm.h:80–95,409–417,468–472,523–535` (same src/island directory), `src/island/island_run.h:678–681,775–799`, and `include/v4/merge.h:5–16,229–235,391–398`. The large fits report label-major mode V. The per-particle order, scoring and recording matter even when execution is batched. This is a mechanism reading, not a complete conformance audit.

The three truth-scoring temperatures span 0.11 to 0.82. Discovery solely at the final temperature cannot account for these records. Neither successful MPMs nor the first scoring events identify the contribution of tempering versus an otherwise identical direct-to-one run.

## Candidate MPM/PIP route at the pause

All three rigorous upper bounds in the shuffled successes are below one half. A finite-data explanation can instead use a signed *marginal* separation: define m as the minimum over truths of exact PIP minus 1/2 and over nulls of 1/2 minus exact PIP. If m>0 the exact MPM is the truth. The reported margins in the table are measured, and using them as if they were exact would be circular.

One possible **terminal-repair certificate** for arbitrary bridge populations uses only the terminal posterior and the design neighbor graph. Fix a uniformly random label order σ for one sweep. Let Aσ be the product of kernels preceding the independence proposal. At ξ=1 these Gibbs and swap kernels are determined by posterior score ratios and the swap graph. Aσ therefore requires no block-start mass. Set
$$b=\sup_{x,y}\mathbb E_\sigma\|A_\sigma(x,\cdot)-A_\sigma(y,\cdot)\|_{\rm TV}.$$
For this shared order, couple the two prefix endpoints maximally, then use common randomness once they coincide. The remaining kernels, including the independence move, cannot split coupled particles. Hence the full round's TV contraction coefficient is at most b. Since each elementary kernel preserves the posterior, the TV distance from any start to stationarity after L terminal burn-in sweeps is at most b to the power L. Applying the same measured-path kernel preserves this bound for the mean of each bounded mark.

Condition on all bridge endpoint populations from independent islands. The RN terminal particle paths are then independent; the four measurements within each path can be dependent. A conditional Hoeffding bound across the RN path averages gives a simultaneous PIP radius of
$$b^L+\sqrt{\log(2p/\alpha)/(2RN)}$$
in the ideal arithmetic experiment. A radius below m suffices for MPM recovery. This is a candidate sufficient criterion, not a finding that the nine burn-in sweeps of the 1M fits satisfy it. Worst-case prefix coupling may be very weak for two distant, dense feasible models. An increasing path alone does not control its probability under a random sweep, competing moves, repeated departures, or the behavior of most particles. A sharper result may need a basin-specific entrance and escape estimate supported by bridge ancestry. Terminal repair cannot certify evidence already accumulated. A finite-data MPM theorem alone also cannot identify the exact HPM without a separate score/discovery argument. The old start result remains a possible restricted preservation proposition subject to the judge's corrections, not a mechanism for these runs.

## Read-only diagnostics to prioritize through the judge

1. Separate first *scored* truth from first *accepted* truth and time spent there. For each island report phase, temperature, mechanism, and support distance immediately before and after the event, if recorded. Identify absent fields. Use the matched index/shuffle 901 pair, shuffled 902/903 successes and 904 failure, then matched S1/S2 successes and failures.
2. At the entry and exit of each late bridge stage, after resampling, after mutation, and at burn-in/measurement boundaries, report fractions of particles by true predictors missing and nulls present. Ancestor counts or identifiers can distinguish amplification from fresh discovery. A single ledger winner cannot represent these distributions.
3. From retained paths where available, report the pre-Gibbs inclusion probabilities of missing signals and the strongest competing nulls, with context size, cap feasibility, temperature and replicate. Report per-island measured margins and match them to paired runs. A sparse set of contexts can suggest a local score condition but cannot certify a maximum over every feasible state.
4. Give evidence increments separately from terminal recovery. Existing runs can identify the time order of events; a causal claim that tempering improves on burn-in alone would need a matched comparison. No new experiments were started for this note.
