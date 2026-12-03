# Designer B • experiment definitions frozen before screening

Keep the recorded p-dimensional PIP vector and the frozen v3.1.1 MPM (strict >0.5) as reference. Rule Q selects every j with stored PIP strictly above 0.25, without refitting or rounding. This is the Bayes action for additive FN cost 3 and FP cost 1. Rule H reports the engine's stored HPM, including its native tie handling. No threshold or cell-dependent rule will be fitted.

Variant B changes only the capped exchangeable model prior from BB(1,p) to BB(1,p/4). For a particular support of size k ≤ K its unnormalized weight is B(k+1,p-k+p/4)/B(1,p/4). Normalize by summing these weights times choose(p,k) through the production K. Use this prior in every target, starting distribution, calibration and evidence calculation. Keep preprocessing, g=n, variance prior, ridge, production budgets, escalation, proposal construction algorithm, and strict 0.5 MPM. No simultaneous Q+B arm.

The initial diagnosis uses reps 1–10 per cell, a balanced, predetermined subset of archived fits. Compare MPM, Q and H, and compare F(truth) to the best stored top-50 F under B by adding the exact log-prior difference at each size. Include truth explicitly even if absent from list. A score comparison on this restricted list is a mechanism screen only. As an information diagnostic, regenerate reps 1–5 per cell. Reveal all true coefficients except the location of one, and reveal that coefficient's value. For each true position in turn compare its known-variance Gaussian likelihood to relocating that coefficient to every null column. Record whether *any* replacement beats truth and the fraction of true indices beaten. This diagnostic uses no model prior.

## Specifications for Theory

Reference values are the g=n slab with unit ridge, BB(1,p) per-support prior, K=min(p, floor(n/2)), IG(0.01,0.01) variance prior, deployed v3.1.1 bridge and move kernels, and primary PIP >0.5 MPM. The B variant would use its prior consistently in initialization, scoring, and evidence normalization. Theory can keep the posterior-contraction target for H and Q. B requires a new prior-mass and sieve-tail check.

**Reference MPM**

`slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: unchanged (v3.1.1) | selection rule: unchanged (v3.1.1)`

**HPM for exact recovery**

`slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: unchanged (v3.1.1) | selection rule: return the stored highest-F visited support, using the engine’s native tie handling`

**Q for weighted misses**

`slab: unchanged (v3.1.1) | model prior: unchanged (v3.1.1) | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: unchanged (v3.1.1) | selection rule: select exactly the indices whose unrounded primary PIP is strictly greater than 0.25`

**B, prior candidate deferred**

`slab: unchanged (v3.1.1) | model prior: BB(1,p/4), per-support mass proportional to B(k+1,p−k+p/4) for size k, normalized over all feasible supports | truncation: unchanged (v3.1.1) | σ² prior: unchanged (v3.1.1) | tempering/MCMC kernel: unchanged (v3.1.1) | selection rule: unchanged (v3.1.1)`

**Theory cost ranking.** The existing MPM has zero adaptation cost. HPM and the fixed 0.25 threshold Q are **CHEAP** under Theory’s deterministic summary lemma; the posterior and contraction theorem are identical. B is also **CHEAP** because p/4=c·p for fixed c=1/4. It requires updating prior-tail constants. Among these cheap options, the archived exact outcomes favor HPM; Q costs strong-S1 recoveries and E0 gives little reason to change the prior. Theory separately rates b=p^u with fixed u<1 **MODERATE**, subject to the proposed condition (1−u)A<½ under p≤n^A, and BB(1,1) **ROUTE-BREAKING** because its geometric size tail disappears. BB(1,1) buys only about log 2 nats per small-model addition. Neither alternative enters the pilot. Source: Theory_work/Dept/prep/TH_PREP.md §§2–3, commit edd426a3.

## Completed mechanism check

E0 enumerated every subset of truth on all 136 cells, reps 101–105. BB(1,p/4) added eight within-truth wins across 680 datasets and repaired zero weak-S1 or positively correlated contiguous-S2 cases. Close the prior arm. E0 used 0.024 Owls CPU-h for the enumeration, plus approximately 0.002 CPU-h for scorer checks. It produced no HPM–MPM outcomes. Keep the already specified action pilot, seed ranges, strata, and decision criteria. The pilot overlaps E0 on some generated datasets, so E0 is mechanistic evidence and should not be counted as independent replication of the pilot. [E0 enumeration and scorer checks](../experiments/E0_subset_enum/E0_REPORT.md)

## Sole experiment order under the owner framing

**Decision.** Keep the frozen v3.1.1 MPM as the default unless the stored HPM gives a clear fresh gain for exact recovery on S2 at ν=6 with no observed regression in strong S1. The archive resolves the Q and B decisions for this objective. No new run is requested for either. The former 600- and 560-hour pilot requests are superseded.

| Suite and cells | Fresh reps, inclusive | Fits | Estimated billed CPU-h |
|---|---:|---:|---:|
| S2, ν=6, all 12 combinations of n, beta type and ρ | 101–120 | 240 | 184.26 |
| S1, SNR=2 or 3, p=500, both n (four cells) | 101–110 | 40 | 3.18 |
| S1, SNR=2 or 3, p=5,000, both n (four cells) | 101–102 | 8 | 61.61 |
| **Total** | | **288** | **249.05** |

S2 at ν=6 contributed 53 of the archived 59 net exact gains. At ν=3.52, MPM and HPM differed by only 0.50 percentage points in exact recovery. Strong S1 supplies a specificity check where MPM is already close to ASI. Full S1 p=5,000 runs are expensive; eight fresh observations there can flag a reversal but cannot establish equivalence. Use equal cell weights for S1 summaries. No suite-wide extrapolation. Historical results for competitors remain the benchmark context.

Run frozen v3.1.1 once per listed dataset using the production harness, original per-cell operational allocations, single-thread settings and at most 100 simultaneous slots. gen_data(row,rep) uses data_seed=500000000+1000000·suite+1000·cell+rep. Use smcbvs method_seed=data_seed+10000000. Reuse any existing fresh fit matching the exact data, engine and seed. Extract the native visited HPM and the strict primary PIP >0.5 MPM from each identical run. Store cell, rep, seeds, data_md5, core fingerprint, both selected sets, exact, FP, FN, Hamming, F1, tier, flags, status, fit time and billed CPU-h. Include terminal failures as empty selections for both actions and give the successful-pair sensitivity. Retain E-flagged fits.

**Theory outputs from these same fits (E3, E5, E7(a)).** In the pilot harness copy, retain the native per-island Rao–Blackwell PIP matrix fit$pip_r with its original predictor IDs, island IDs, and corresponding log_Z_r. Instrument only the pilot core copy to export the terminal population of each production island at φ=1 immediately after the last measured round, before the local population P leaves scope in run_island (core/cpp/v3_engine.h). Preserve every particle’s support in original predictor IDs, including empty supports and duplicate multiplicities. A lossless table of unique supports and counts per island is sufficient. Save the particle count for each island, cap K, tier, data/engine seeds, data_md5 and source fingerprint. Log one scalar maximum support size across all visited models from the scoring/ledger path, including pilot and local-search evaluations, for E5. Capture outputs passively, without RNG draws or additional score calls. Write a compressed per-fit companion file keyed by setting and rep; mark partial outputs explicitly if a fit terminates early.

- **E3.** Compute the fraction of terminal particles equal to S0 per island, the pooled fraction and the evidence-weighted mean of island fractions with weights proportional to exp(log_Z_r). Report the rate diagnostic (1−π̂(S0))/√(log n/n), labeled by pooling convention. Keep the existing list-based estimate alongside it.
- **E5.** Report maximum particle size and mass at size ≥K−2 per island and pooled, plus the separately recorded maximum over all visited models.
- **E7(a).** Deliver the complete pip_r matrix and the between-island SD on S0 ∪ {j: primary PIP_j>0.01}. Native pip_r averages measured rounds; terminal support counts reflect the last round. Check that counts sum to the recorded N in each complete island, support IDs are valid, and the PIP rows align with original columns.

The same 288 fits serve Engineering and Theory. Logging adds storage and I/O within the existing reserve. Use these outputs as secondary diagnostics; the preregistered exact-support comparison governs the pilot decision.

**Fixed pilot decision.** For the 240 fresh S2 pairs let W count HPM-only exact results and L count MPM-only exact results. Recommend HPM for the exact-support objective in the tested regime only if (W−L)/240 ≥0.02 and the prespecified one-sided exact McNemar test for HPM superiority has p≤0.05 (binomial upper tail at W with W+L trials and null probability 0.5; p=1 for zero discordances). Two percentage points corresponds to at least five additional exact recoveries and is under half the archived improvement in the target regime. Also require the mean of the eight cellwise HPM-minus-MPM exact differences on strong S1 to be nonnegative. Show S1 results separately by p and SNR. Report W/L/ties, paired F1 and Hamming differences, and the 12 S2 cell counts. Give a descriptive 95% paired interval using 10,000 within-cell resamples, fixed RNG seed 20261127. Interpret sparse S1 discordances descriptively. A missed criterion or incomplete coverage leaves v3.1.1 as the recommendation. Stop after this comparison.

**Budget.** In the final tables the 100-rep core-hour sums for these three rows are 460.6521, 15.8813 and 1540.1481 respectively. Multiply by 0.20, 0.10 and 0.02 and double for NOTS billing. Request a ceiling of 280 billed CPU-h, including 30.95 for time variability and reporting. Run balanced batches, track actual charges and report any early cap with achieved coverage.

## Owner-required evidence correction

The B reporting patch and validation order are in [evidence_fix/README.md](evidence_fix/README.md). Same-seed output replay is complete on all 13,600 fits. HQ authorizes the two end-to-end checks on S2_080 reps 48 and 80. The 269-fit replay plus those checks suffice for the output correction. Withdraw the 343 billed CPU-h rerun. Fresh validation shares the joint baseline at reps 141+ and adds no fits. These costs are separate from the original rule-only budget. The adjusted reporting point gives up exact unbiasedness; raw Ẑ keeps that guarantee.
