# Theorem 5 evidence: experiment lead record

Branch `dept/theory-t5-exp` (from `origin/main` df5243f9). Brief: `BRIEF_LEAD.md` (dept/theory-t5 23fa90d0).
Protocol: `Docs/HQ/THEORY_PROTOCOL.md` (credibility rule "Empirical", experiment lead, standing rules).

## 1. Engine instrumentation (visit logging)

Base: `Scripts/SMC_BVS/core` = core tree `61b0a582` = tag `method-v3.1.1-listpip` (the owner-frozen method).
Changes, this branch only (never the 1M engine, never the deploy folder):

| file | change |
|---|---|
| `cpp/v3_visit.h` | new: the observer (`VisitLog`), definitions in its header comment |
| `cpp/v3_engine.h` | +15 lines: two pointers in `Engine`; observer calls after each elementary step, after each scored model, after the initial draws, after each resampling, at the bridge endpoint, after each terminal round, at a guard stop |
| `cpp/v3_core.cpp` | +83 lines: `cpp_visit_config(targets)`, `cpp_visit_take()`, the observer set-up in `cpp_final_run` |

No R file changes. Logging is **off by default** (no target configured: both pointers are null and every hook is a
null test). The observer reads particle states (`h`, `bits`) and the event context only; it never reads a uniform,
the cache, the ledger or the stores, and its log is held outside every returned object (`cpp_visit_take()`), so the
fit object is the same with logging on or off. Final islands only (calibration islands are never instrumented).

**What is recorded**, per target model z (exact support membership: Zobrist hash and full bit vector equal), per final
island r = 1..4, per terminal particle i = 1..N (N = N_e of the frozen tier):

| field | meaning |
|---|---|
| `endpoint` | at z at the bridge endpoint (after the last bridge round) = time 0 |
| `first_round`, `first_pos` | first visit in [endpoint, end of burn-in]: round 0 = endpoint; round l = 1..L, after the elementary step at position `first_pos` (1..m, m = p + B + 2) of burn-in round l; -1 = never. **I_i = 1{first_round >= 0}, b = mean_i (1 - I_i)** |
| `end_burn` | at z at the end of burn-in |
| `burn_steps_at` | number of elementary-step ends at z in burn-in |
| `meas_visit`, `meas_first_round`, `meas_steps_at` | the same for the measured rounds (kept distinct from burn-in) |
| `anc_visit`, `anc_first_stage` | the particle's ancestral line (followed back through every resampling) occupied z at the initial draw (stage 0) or after a step of bridge stage t; first such stage (kept distinct from burn-in visits) |
| `round_end_count` (per island) | particles at z at the endpoint, after each burn-in round, after each measured round |
| `init_count` (per island) | initial pi_0 draws equal to z |
| `offers` (per island) | times z was scored inside a final-island step (proposals and Gibbs flip configurations, accepted or not), by phase bridge / burn-in / measured; the current state is not counted |

Occupancy is checked after **every** elementary step (not only accepted changes); since membership can change only
when the state changes, this equals checking at the endpoint and immediately after every accepted change.

**What it cannot record:** anything inside calibration (pilot, diagnostics); states between the elementary steps of
a step (e.g. the rejected proposal of an MH step is an *offer*, not a visit); per-particle paths beyond these
summaries (no trajectories); targets not fixed before the run (a target is configured before `v3_fit`, so e.g. the
fit's own HPM can only be logged by a rerun with the same seed, which reproduces the path exactly because logging is
output-neutral); exact-branch fits (no SMC run; log absent); a fit that dies without returning (no log).

## 2. Output-neutrality test (before any fit)

`code/t5_neutral_run.sh` + `t5_neutral_worker.R` + `t5_neutral_compare.R`. Per case, four separate R processes on
identical inputs: `ref`, `ref2` (unmodified core, `git archive method-v3.1.1-listpip`), `off`, `on` (instrumented core,
logging off / on with targets {truth, empty model}). The complete fit objects are flattened to leaves (every list node
also contributes its names and attributes) and compared with `identical()`: bit-exact doubles, no tolerance. Only
numeric clock leaves are projected (regex in the comparator: measured seconds, peak memory, guard elapsed time);
structure is never projected. Scope of the claim: the observer adds CPU time, so with a *binding* runtime guard it
could move a guard stop; every T5 fit uses `hours = 1e6` (guard nonbinding; Slurm bounds the wall time), so all
non-clock outputs are unaffected (Sol review, accepted as a documented scope, not a code change). `ref` vs `ref2` identifies the clock leaves empirically (a non-clock difference there
voids the case). The visit log must pass `t5_visit_checks()` (internal consistency) when the SMC final run started.

Results: `logging_validation/` (one report per platform).

## 3. Grid (FIXED by the owner; 550 fits planned; never p = 10^6)

**Owner decision 12-06: the equicorrelated arm is dropped** ("equi arm not run: infeasible under the shipped start law (probe 3120679: n=200 ≈20 h/fit, n=500 >100 h, n=1000 weeks); method limitation on strongly correlated designs, for the paper"). The run grid is main + SNR1: 400 fits (tasks 1-400).

`code/tasks.tsv` (task id = Slurm array index), from `code/t5_make_tasks.R`.

| arm | cells | tasks |
|---|---|---|
| main (S1, SNR 2) | n 200/500/1000 x p 1e3: tasks 1-150; x p 1e4: 151-300 | 300 |
| snr1 (S1, SNR 1, n 500) | p 1e3: 301-350; p 1e4: 351-400 | 100 |
| equi (p = n) | 200: 401-450; 500: 451-500; 1000: 501-550 | 150 |

Seeds: 50 per cell, reps 1..50. Data seed = 5e8 + 1e6 suite + 1e3 cell + rep (suite 1 = S1, suite 9 = equi; T5
cells 501-508 / 501-503, fresh: S1S2 used cells 1-16, the 1M work 901-907). Method seed = data seed + 1e7 (S1 harness
rule). Dry runs and tests use reps > 50 only.

### Settings: published vs not

| item | value | status |
|---|---|---|
| engine | v3_fit defaults, method v3.1.1 (`method-v3.1.1-listpip`, ls0 on), visit logging on | frozen method |
| S1 generator | `code/s1_generate.R` = `Experiments/S1S2/harness/generate.R` @ d97eecba (origin/exp/P1M), byte-identical (sha256 pinned in `t5_design.R`); original column order (truth = columns 1..10), raw X | repo S1 design, as used by the S1S2 campaign |
| allocation | `hours = 1e6` (all fits), `mem_gb = 8`, or 16 for p = 1e4 with n >= 500 | **OURS, operational guard** (S1 adapter precedent for hours; see `t5_allocation()`) |
| equicorrelation rho, noise variance 1 | 0.5, 1 | **not in the order; manager decision 2026-12-05 (MERGED.md §5.1)** |
| equi generator, seeds, true column 1, n_* = 200 | `t5_design.R::gen_equi` | **T5-specific (flagged)** |
| equi effect | b_* = (C_sel(1,1)+1) sqrt(1.5 log 200 / 200) / sqrt(1 - rho); C_sel(1,1) = 32 sqrt 2 = 45.2548 (c_0(1,1) = 128) | ASTRA_R2 §3 formula; value 13.04 at rho = 0.5 |

Note (flag): the 1M work used a shuffled column order for S1 (start mass changes by orders of magnitude). This grid uses
the S1 harness's original order, as the S1S2 campaign did.

## 4. Runs, attempts, analysis

- `code/t5_fit_one.R`: one fit; writes `runs/<cell>/rep_RRR/attempt_A/{fit.rds, visit.rds, row.tsv, checks.txt, DONE}`
  on NOTS scratch. Attempts are never overwritten.
- `code/slurm/t5_grid.sbatch`: one array task per grid task.
- `code/t5_analyze.R`: every attempt listed; the first attempt with DONE is used; reruns only for attempts without
  output (reason recorded); every engine status is a result (never rerun, never dropped). Per-cell intervals: Clopper-
  Pearson (fractions), Hoeffding and t (mean b), order-statistic (quantiles). Metrics and thresholds are PROVISIONAL
  until the provers' final versions arrive via the manager.
- Committed: `code/`, `tasks.tsv`, logging validation, and after the grid the per-fit `fits.tsv`, `attempts.tsv`,
  `per_cell.tsv`. Raw fits and per-particle logs stay on NOTS scratch (copied off sha-verified before deletion).

## 5. Engine memory note (report item; no correctness meaning)

Batch-B task 161 (main n = 200, p = 1e4, rep 11) was killed by Slurm OUT_OF_MEMORY at 38.7 h under a 12 GB request
while the sampled MaxRSS was 3.2 GB: the v3.1.1 engine's true peak exceeded 12 GB at least once in a short spike that
accounting sampling missed. Rerun once with the same seed and 32 GB (manager ruling 12-07; DECISIONS D11 precedent).
The final report lists every OOM attempt and the number of B tasks that needed an OOM rerun.

Output-neutrality job 3122874 (p = 1e4 case, rep 61; four concurrent fits on 4 CPUs) was killed OUT_OF_MEMORY at
61.9 h with MaxRSS 12.58 GB under a 12 GB request. Cause: the lead lowered the request from 24 GB to 12 GB on 12-06 to
pass the per-user memory queue limit, which was too little for four concurrent p = 1e4 fits. The "off" process was
killed, so there was no verdict (not a FAIL). The ref, ref2 and on outputs are kept on scratch. The hedge 3157634
(rep 42, 24 GB) decides the batch-B quarantine. No partial comparison (manager ruling 12-09).
