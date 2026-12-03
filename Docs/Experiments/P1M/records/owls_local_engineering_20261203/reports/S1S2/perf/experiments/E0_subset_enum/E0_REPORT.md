# E0 — enumerate supports inside the truth (SMC-PERF, Designer B request)

**Status: done, 0.024 CPU-h.** Files: `results.tsv` (1,360 rows = 680 datasets × 2 priors), `summary_*.tsv`, `scorer_check*.tsv`, scripts `e0_*.R`, logs `log_*.txt`, per-dataset cache `cache/*.rds` (all 2^s0 log m values).

## Method
- **Data:** `gen_data` of `Experiments/S1S2/harness/generate.R`, all 136 settings, reps 101–105 (680 datasets). The stored `data_md5` of reps ≤100 differs only because it is an R-4.5.2 serialisation hash (NOTS); regeneration was verified instead by the stored `lambda_min_S0` of 3 records, which matches to 7 digits.
- **Enumeration:** all 2^s0 subsets of S0 (32 at n = 50, 1,024 otherwise), including ∅ and S0. Nothing outside S0 enters.
- **Score F (unchanged v3.1.1):** X, y standardised as `v3_standardise` (÷max|x|, centre, ÷ sample SD). H = (n+1)G_S + I, A = G_S + I (support-only Gram), Q = y'y − n z'H⁻¹z, log m(S) = logC_n − ½(log|H| − log|A|) − ν log(2b₀+Q), a₀ = b₀ = 0.01, ν = a₀ + n/2.
- **Prior:** F = log m + log ϖ(|S|), ϖ(k) = w(k)/W_K with the engine's original n, p and cap K = min(p, ⌊n/2⌋). BB(1,p): w(k) = ½/C(2p−1,k) (engine form). BB(1,p/4): w(k) = B(k+1, p−k+p/4)/B(1,p/4) per the spec. Both are normalised through K (Σ_{k≤K} C(p,k) ϖ(k) = 1 to 4e-16).
- **Outputs per dataset × prior:** the maximising subset (lexicographically smallest on exact ties; there were none), its size, F(S0) − max F split into log-m and log-prior parts, rank of S0 (1 + number strictly above), and the likelihood-only (log m, no prior) rank of S0, its maximiser and gap.

## Scorer check (against the engine's own `v3_score`, core `ext/smcbvs_core@7100bb3b`, scorer files identical to the P1M worktree)
- 30 models (∅, S0, singletons, random subsets) on S1_03, S2_055 (n = 50, bt2, ρ = 0.7) and S2_078 (n = 100, bt1, ρ = 0.35): **max |Δlog m| = 4.5e-13, |ΔF| = 4.7e-13, |Δlog ϖ| = 4.6e-13, |ΔQ| < 4e-13**; standardised X, y columns are identical (diff 0).
- Full 2^s0 enumeration on the same 3 datasets, every subset scored by the engine: **max |ΔF| = 6.8e-13**; the gap F(S0) − max and the rank of S0 agree exactly. The engine's own scorer takes the `chol` route for every subset; the non-negative-Q fallback was never triggered in the full run.
- The BB(1,p/4) prior has no engine counterpart; its code path is the same generic `lbeta` form, which reproduces the engine's BB(1,p) log ϖ to 2.7e-12 when b = p is substituted.

## Results (F = unchanged score, both priors; "win" = S0 is rank 1 in its own power set)
| group | ρ | datasets | **win, BB(1,p)** | win, BB(1,p/4) | median F(S0) − max, BB(1,p) | (log m part / log prior part) | win, likelihood only | median best size |
|---|---|---|---|---|---|---|---|---|
| S1 strong (SNR 2–3) | 0.6 | 40 | **1.00** | 1.00 | 0.0 | 0 / 0 | 1.00 | 10 |
| S1 weak (SNR 0.5–1) | 0.6 | 40 | **0.00** | 0.00 | −45.0 | +3.1 / −53.9 | 0.25 | 1 |
| S2 bt1 (spaced) | 0 | 100 | **0.10** | 0.12 | −34.9 | 0 / −33.2 | 0.31 | 0 |
| S2 bt1 | 0.35 | 100 | **0.10** | 0.12 | −36.4 | 0 / −33.2 | 0.33 | 0 |
| S2 bt1 | 0.7 | 100 | **0.10** | 0.13 | −35.6 | 0 / −33.2 | 0.30 | 0 |
| S2 bt2 (contiguous) | 0 | 100 | **0.10** | 0.11 | −33.2 | 0.0 / −33.2 | 0.35 | 0 |
| S2 bt2 | 0.35 | 100 | **0.00** | 0.00 | −35.9 | +1.0 / −33.2 | 0.17 | 0 |
| S2 bt2 | 0.7 | 100 | **0.00** | 0.00 | −39.8 | −3.8 / −33.4 | 0.00 | 1 |

(S2 cells have 10 levels of ν × 2 n × 5 reps; 10 datasets per ν level, so shares at one ν move in steps of 0.1.) At **ν = 6** the win share is 0.8–0.9 (BB(1,p/4): 0.9–1.0) for bt1 at every ρ and for bt2 at ρ = 0; **bt2 at ρ = 0.35 and 0.7 has 0/10 wins at every ν**, even at ν = 6 (median gap −7.1 at ρ = 0.35, −23.1 at ρ = 0.7; median best subset has 4 resp. 3 of the 10 variables). For ν ≤ 1.22 no S2 dataset has S0 as rank 1 (full table: `summary_S2_by_rho_nu.tsv`; S1 per cell: `summary_S1_by_cell.tsv`).

## Findings
1. **S1 strong:** S0 is the best subset of itself in 40/40, so there is no within-power-set obstruction. **S1 weak:** S0 is never rank 1 (0/40); the best subset is ∅ in 17/40 and has ≤ 2 variables in 30/40. Median rank of S0 is 898 of 1,024. The loss is mainly a prior effect: the median prior part is −54 (p = 500) to −77 (p = 5000) nats at SNR 0.5 and −35 to −59 at SNR 1, while the median likelihood part is −5.2 at SNR 0.5 (a subset beats S0 on likelihood alone) and +19.5 at SNR 1. At SNR 1 the likelihood alone ranks S0 first in 0–100% of datasets depending on the cell.
2. **S2 spaced (bt1):** a loss of S0 at ν ≤ 3.5 is almost entirely the prior penalty (−33 nats for k = 5 or 10 at p = 1000 vs ∅); the gap shrinks monotonically with ν and flips to a win at ν = 6.
3. **S2 contiguous (bt2), ρ ≥ 0.35:** a subset of S0 beats S0 with no search over nulls, even at ν = 6. At ρ = 0.7 the likelihood alone already prefers a subset in 81% of datasets, so this is not only a size-prior effect (the log-m part of the gap is −3.8 median, the prior part −33). This reproduces the bt2 diagnostic result as a property of the target.
4. **BB(1,p/4):** the median gap improves by +2.4 nat (+4.2 at S1 weak, +2.6 at bt2 ρ = 0.7; range 0 to +4.7). Win flips: 8 of 680 datasets to win, 0 to lose; S1 strong is unchanged (40/40). Win share: S2 bt1 10.0% → 12.3%, S2 bt2 3.3% → 3.7%, S1 weak 0 → 0. It cannot repair any weak-S1 (|gap| ≈ 41) or contiguous ρ ≥ 0.35 (|gap| ≈ 21–37) dataset; the best subset size is practically unchanged (bt2 ρ = 0.7: median 1 → 1).
5. **Caveat (from the request):** a win here is not a global recovery guarantee, since nulls are not in the enumeration. A loss is conclusive for the target F.

## Timing
Timing check on 5 datasets: 1.0 s. Full run (4 workers, `nice -n 19`): 24 s wall, 98 s user+sys; per-dataset cost 0.0001–0.2 s of enumeration plus data generation (≤ 1 s at n·p = 5e6). **Total 0.024 CPU-h** (limit 4), plus about 0.002 CPU-h for the check scripts. No NOTS, no Slurm, no tracked file touched, no engine change.
