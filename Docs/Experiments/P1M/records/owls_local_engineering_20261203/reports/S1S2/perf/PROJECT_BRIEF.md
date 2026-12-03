# SMC-PERF — project brief (owner-ordered, 2026-11-27)

Manager: SMC Engineering Department v2 (this brief's author; the experiment manager). You report to the manager only.

## Goal
Run a deep study of SMC-BVS v3.1.1 performance on the S1 and S2 study grids, and work out which options would improve it. The owner wants a clear answer on **what to do next**. The existing S1/S2 results (exact designs, 100 seeds, six methods) are the ground-truth baseline that every option is measured against.

The final deliverable is a short, plain decision memo for the owner, written in `reports/S1S2/perf/`. It covers:
- (a) what limits SMC-BVS on S1/S2 (prior vs posterior vs sampler vs scoring/selection rule), with evidence;
- (b) ranked options, each with expected gain, pilot evidence, cost, theory impact and risk;
- (c) a recommendation;
- (d) the committee scores, and which points were accepted or rejected.

## Process
1. **Phase 1 (now): independent diagnosis.**
   - Two designers (A and B) work independently. Do NOT read the other designer's folder until the manager says so.
   - Write `DIAGNOSIS.md` in your own folder, at most about 4 pages, containing:
     - the diagnosis: which factor limits performance in each regime, with evidence (numbers plus the file or command they came from);
     - candidate options, each with expected gain, how to test it, cost (CPU-h), theory impact and risk;
     - the experiments you would order.
2. **Phase 2:** the manager relays the two diagnoses, and A and B converge on ONE joint plan and experiment list.
3. **Phase 3:** experiments are run by the manager through worker agents, on NOTS or small ones on Owls.
4. **Phase 4:** the joint proposal goes to a committee of three fresh reviewers, one round per proposal version. The designers change only the points that are warranted and list each rejected point with a one-line reason.

## Rules (binding)
- **Writing and editing:**
  - Read-only everywhere except your own folder: `reports/S1S2/perf/designer_A/` or `designer_B/`.
  - Do not edit any git-tracked file, do not commit, do not push.
  - Never touch `/projects/ml75`, the NOTS `~/projects` SMC_BVS_v3 deploy folders, or `~/.ssh` / credentials.
- **Compute:**
  - You may run small analyses on Owls (R 4.6 is available) under `nice -n 19` with at most 8 cores, up to about 2 CPU-h each without asking. Anything larger is an experiment request.
  - Do NOT ssh to NOTS and do NOT submit Slurm jobs. The manager runs every experiment.
- **Experiment requests:**
  - Write them in `EXPERIMENTS_REQUESTED.md` in your folder: purpose, exact settings and seeds, what is run, output, and a CPU-h estimate.
  - Project caps: about 1,500 billed CPU-h soft cap in total; at most 100 concurrent NOTS slots.
  - On NOTS a 1-CPU task is billed as 2 CPUs.
- **No benchmark tuning:**
  - Any option that changes the engine, its prior or its selection rule must be **pre-declared** (written down, with its exact definition) before it is run.
  - It must then be validated on BOTH S1 and S2.
  - Final claims must use **fresh seeds** (reps 101+ from the same generator, `harness/generate.R`), not seeds 1–100, which are diagnosis seeds.
- **Baseline frozen:** the v3.1.1 results stay frozen. Any engine variant lives on a copy or branch. Prefer options whose theory change is localized, so Theory can follow, and flag any option that breaks the Song–Liang-type theorem route (see the theory pointers below).
- **Scope of claims:** no new 100-seed campaign without the owner's signature. Proposals stop at "recommended, plus a pilot on fresh seeds".
- **Effort:** high. Be concrete and quantitative; avoid overblown complexity.

## The method under study (SMC-BVS v3.1.1)
- **Engine source:** `/home/fb31/BVS-wt/P1M/Scripts/SMC_BVS/core/` (R + `cpp/`; `README.md`). Git tag `method-v3.1.1-listpip`; the deployed core used for S1/S2 is at commit 7100bb3b.
- **Methodology:** `Docs/Methodology/METHODOLOGY_v3.md`.
- **Target posterior:** a Bayesian linear model on standardised data, with a g = n slab, a unit ridge, an IG(0.01, 0.01) variance prior and a beta-binomial BB(1, p) model-size prior. Check the exact form in the source and in `Docs/THEORY.md` §1.
- **Selection:** the MPM (PIP > 0.5) is the reported model. The HPM (highest score F among visited models) is also stored.
- **Escalation:** fits escalate through tiers when internal checks fail. E-flags (E1/E2/E3/low empirical ESS) are diagnostics and never failures.
- **Theory:**
  - `Docs/THEORY.md` (status and master table), `Docs/Theory/` (`LOCKED_PROOFS.md`, `STATUS.md`, `RULINGS.md`);
  - `Docs/Experiments/P1M/BRIEF.md`: line 43 gives the Song–Liang (2015) contraction route, line 73 split-and-merge;
  - `Docs/Experiments/P1M/OWNER_DECISIONS.md`.

## Study designs
`Experiments/S1S2/specs/settings.tsv`; generator `Experiments/S1S2/harness/generate.R`; spec `Experiments/S1S2/specs/SPEC.md`.
- **S1** (Griffin 2021 design): n ∈ {500, 1000}, p ∈ {500, 5000}, s0 = 10, ρ = 0.6, SNR ∈ {0.5, 1, 2, 3}; 16 settings × 100 reps.
- **S2:**
  - n ∈ {50 (s = 5), 100 (s = 10)}, p = 1000, AR(1) correlation ρ ∈ {0, 0.35, 0.7}, ν (population SNR) ∈ {0.05 … 6} on 10 levels;
  - beta-type 1 = equally spaced support, beta-type 2 = the first s columns (a contiguous block); all effects = 1;
  - 120 settings × 100 reps.
- **Data:** X and y are NOT stored, but they regenerate exactly from the seeds: `data_seed = 500000000 + 1e6·suite + 1000·cell + rep`. See `gen_data` in `generate.R`. Every record carries `data_md5` to check a regeneration.
- **Benchmarks** (author defaults): lasso_cv, scad, bas_mc3 (BAS MC3), susie (susieR 0.14.2, L = 20) and asi (Griffin's ASI sampler v3.0, run under Octave). S1 ASI is complete for reps 1–25 and running for 26–100; S2 ASI is running.

## Where the evidence is (Owls; root `E = /home/fb31/Bayesian-Variable-Selection/_local/engineering`)
- **Per-fit records:** `E/runs/S1S2/<method>/<setting>/rep_RRR.{json,rds}`, with method ∈ smcbvs, lasso_cv, scad, bas_mc3, susie, asi. Ignore `_superseded/`.
  SMC-BVS rds fields worth knowing:
  - `diag_post`: logpost_S0, logpost_selected (MPM), logpost_hpm, pi_S0, gap_logpost, best_rival, min_true_pip, max_null_pip, sigma_hat, scorer;
  - `diag_data`: beta_min_ratio, lambda_min_S0, max_abs_corr_null_true, snr_realised;
  - `failure_type`: statistical = our own score F prefers the MPM to S0; search = F prefers S0 but the MPM differs;
  - `pip`;
  - `summary`: escalated, tier, log_Z, log_Z_r_sd, min_ess_over_N, eflags, top5, hpm;
  - `extra`: top_models (top 50 by F with weights), log_Z_r (per island), stage_table, ess_per_stage, flags, timings, budgets, list_size_mass.
- **Final SMC-BVS deliverable:** `E/reports/S1S2/final/`:
  - `README.md`;
  - `results_S1_smcbvs.*`, `results_S2_smcbvs.*`, `results_S2_smcbvs_by_nsrhonu.*`: success with Wilson intervals, failure split, π̂(S0), min ESS, core-h, E-flags by type, Hamming/TP/FP/FN/F1;
  - `bas_mc3_S2_failures.md` (BAS at n = 50).
- **Comparisons with paired W/T/L:**
  - `E/reports/S1S2/S1_comparison_*`: 5 methods, reps 1–100;
  - `E/reports/S1S2/S1_comparison_asi_b1_*`: 6 methods, reps 1–25;
  - `E/reports/S1S2/S2_comparison_*`: 5 methods, interim, without ASI.
  - Builders are in `E/reports/S1S2/scripts/`.
- **Diagnostics:**
  - `E/reports/S1S2/diagnostics/bt2_diagnostic.md` (+ tsv): bt2 failures are statistical; the posterior prefers a sparse subset of the correlated block.
  - SuSiE sanity check: `E/reports/S1S2/final/README.md` § benchmark findings, and `E/reports/S1S2/scripts/susie_check/`.
- **Logs:** `E/logs/S1S2_watch_*.log` (per-batch check tables: E-flags, escalation, runtimes, RSS) and `Docs/Experiments/P1M/LOG.md` (decision history).

## Headline facts (from the files above; verify what you rely on)
- **S1 SMC-BVS:** 759/1,600 exact.
  - At SNR 2–3: 92–98/100 per setting. At SNR 0.5–1: 0/100, and every other method also scores 0 there.
  - Failure split: 837 statistical, 4 search, 0 computational.
  - E-flags: 7. Escalated: 240. Cost: 1,934 core-h; p = 5000 fits take 2–3 h each.
- **S2 SMC-BVS:** 606/12,000 exact; 523 at ν = 6, 81 at ν = 3.52, 0 at ν ≤ 1.22.
  - Failure split: 11,253 statistical, 141 search.
  - E-flags: 574 (500 low ESS, 170 E2). Escalated: 4,974, mostly at n = 50.
- **S2 exact recovery, all 12,000 fits per method:** SMC-BVS 606, BAS 556, lasso 94, scad 21, susie 3.
  - Mean F1: SMC-BVS 0.159, lasso 0.198, scad 0.200, BAS 0.196.
  - Mean Hamming: SMC-BVS 6.58, the lowest. Mean FP is very low (0.05) and mean FN high (6.53): SMC-BVS under-selects.
- **S1, 6 methods, reps 1–25:**
  - Exact: SMC-BVS 191 ≈ ASI 192 > BAS 166 > SuSiE 140 > SCAD 47 > lasso 0.
  - ASI beats SMC-BVS on Hamming, 57 wins against 2, almost all at SNR 0.5–1.
- **bt2** (contiguous block, ρ > 0): the posterior under our prior prefers a subset of the block (logpost(S0) − logpost(HPM) ≈ −5 to −35 at ν = 6), and the MPM is smaller than s in 3,988/4,000 fits. This is not a sampler failure.

Questions worth answering with evidence (not a checklist):
- Is SNR ≤ 1 / ν ≤ 2 failure information-theoretic (an oracle limit) or prior-driven?
- How much does the BB(1, p) size prior, together with g = n, cost in under-selection?
- Would a different selection rule (HPM, a PIP threshold, a size-calibrated rule) help F1 and Hamming without hurting exact recovery?
- Is any compute wasted (escalation, runtime at p = 5000) for no gain?
- What do the E-flags and island log Z spreads say?
- Which options can be screened cheaply by **re-scoring** fixed models under an alternative prior, on regenerated data, before any sampler run?

## Owner addition (2026-11-27, after the start)
1. **Analyze ALL available data:** every S1/S2 run, log, diagnostic and runtime record, for SMC-BVS AND all five benchmarks (`E/runs/S1S2/<method>/`, `E/logs/`, `E/runs/S1S2/_logs/sacct/`, `E/reports/S1S2/`). Do not stop at the summaries.
2. **Design your OWN experiments** whenever you need specific data to learn from: targeted settings, traces, ablations, extra outputs.
   - Write them in `EXPERIMENTS_REQUESTED.md`; the manager runs them.
   - Same rules: ≤100 NOTS slots, 1,500 CPU-h soft cap for the whole project, pre-declared definitions, fresh seeds (101+) for any final claim. Diagnostic data-gathering runs may use seeds 1–100.
   - Ask early: a short request in a separate file `REQUEST_NOW.md` is welcome while you are still diagnosing. The manager checks the folder and can start it before your DIAGNOSIS.md is finished.

## Owner priorities (2026-11-27): ASAP, because the memo decides whether the engine changes and Theory starts from it
- **Timeline:** the independent diagnosis is due within HOURS, using the existing data first. The joint memo draft goes to the committee within about 2 days.
- **Experiments:** run only the ones that DECIDE between options; no exploratory sprawl.
- **Option specification:** every option must state exactly which elements change, in a fixed spec block:
  `slab: … | model prior: … | truncation: … | σ² prior: … | tempering/MCMC kernel: … | selection rule: …`
  Write "unchanged (v3.1.1)" where nothing changes. Theory must be able to start on the chosen version immediately.
- **Blockers:** report them to the manager the moment they appear (missing data, unreadable fields, needing NOTS).

## Owner framing (2026-11-27, via HQ, verbatim; applies to designers AND committee)
- Expected gains are modest. Most of S2 is adversarial for every method, so don't chase the impossible cells (S1 SNR ≤ 1, S2 ν ≤ 2.07).
- The goal is to push our performance where improvement is feasible, so that we are on top or close to the top. Perfect performance is not the goal.
- "Keep v3.1.1 as is" is a valid and acceptable outcome if no option gives a clear gain at low complexity and low theory cost.
- Favour simple, principled changes over clever ones. Stop digging once the answer is clear.

## Related data: TH-CHECKS (Theory, post hoc, 2026-11-27)
`E/reports/S1S2/theory_checks/` (in progress) gives, per S1/S2 SMC-BVS fit, on regenerated data:
- E1: the beta-min margin (partial t² of each S0 member vs the per-variable price log((2p−1−s0)/s0) + ½log(n+1); ‖(I−P_S)μ‖²/(σ² log n) for the MPM, HPM and best rival);
- E2: sample eigen floors;
- E3: the list-view π̂(S0) rate.

Use them in the diagnosis. Particle-level outputs (per-island PIPs, particle π̂(S0)) are not in the stored records. If your pilot runs fresh fits, its harness copy can keep `pip_r` and dump the final particles at no extra cost; say so in EXPERIMENTS_REQUESTED.md.

## Theory cost map (HQ, 2026-11-27; source: main edd426a3, Theory_work/Dept/prep/TH_PREP.md §2–§3). Rank options by it.
- CHEAP: g = c·n; BB(1, p^u) with u ≥ 1; truncation cap ≥ c·n; any IG σ² prior; MPM / HPM / other threshold rules; new π-invariant MCMC kernels.
- MODERATE: g = max(n, p²); lighter BB(1, p^u) with u < 1 (needs (1−u)A < ½); in-run adaptive tempering (loses exact unbiasedness).
- ROUTE-BREAKING: BB(1,1); dropping the centring/scaling.
- Theory's note: BB(1,1) changes the per-variable penalty by only ~log 2 for small models, so it breaks the route for little gain against bt2 under-selection.
- S1's β ∝ √(log p/n) sits at the beta-min boundary. The TH-CHECKS E1 margin is the key quantity.

**TH-CHECKS P2 landed (2026-11-27, 10:03; list view):** `../theory_checks/P2.md`.
- **E5:** the cap never binds. Store mass at |S|≥K−2 is 0 in all fits. Max stored |S| is ≤ 6.8% of K on S1 and ≤ 52% of K on S2. Truncation options have no support.
- **E6:** E[σ²|y]/σ² is 0.98 for S1 SNR≥2 and up to 2.8 for S2 ν≈2–3.5 (missed signal absorbed into σ²).
- **E4:** per-model β̂_S and β̄ are in the files.

## Owner direction (HQ, 2026-11-27, about 17:40Z), verbatim and binding
1. NO improvements tailored to S1 or S2. A change qualifies only if:
   - it has a principled reason independent of these two suites;
   - no constant or threshold is tuned on S1/S2;
   - it is pre-declared;
   - it holds on BOTH suites on fresh seeds.
   Anything that helps one suite by hurting the other, or that only works because of a suite's specific structure, is rejected.
2. The goal is MATERIAL accuracy improvements, if such changes exist. "None exist beyond option 1" is an acceptable, honest answer, but it must be argued, not assumed.

Context (HQ's interim S2 build with ASI, reps 1–25, `reports/S1S2/hq_s2asi_b1/`):
- exact recovery, SMC 154, BAS 142, ASI 127 of 3,000;
- at ν=6, 130 / 113 / 98 of 300;
- paired vs ASI 43/2919/16.

The official S2 final is the manager's build when ASI b3 completes.
