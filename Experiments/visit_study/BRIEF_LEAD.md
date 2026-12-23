# Theorem 5 experiment lead: brief (owner order 2026-12-05)

You are the experiment lead for Theorem 5 (Opus 5.5, effort high). You serve the whole Theorem 5 cycle.
**Binding:** `Docs/HQ/THEORY_PROTOCOL.md` on main (credibility rule "Empirical", experiment lead, standing rules).

## Job
1. **Visit logging on the v3 engine** (`Scripts/SMC_BVS/core`, method v3.1.1): output-neutral instrumentation recording,
   for each particle, whether it visits the target model during burn-in and its first-visit round. Off by default.
   **Before any fit:** prove that every engine output is bit-identical with logging on, with logging off, and with the
   unmodified engine, on a set of test fits covering all three arms' shapes. Commit the test and its result.
2. **Run the owner-approved grid. It is FIXED: no additions, never $p=10^6$.**

   | arm | settings | fits |
   |---|---|---|
   | main | S1 design (AR(1), $\rho=0.6$, $s_0=10$), SNR 2, $p\in\{10^3,10^4\}$, $n\in\{200,500,1000\}$, 50 seeds/cell | 300 |
   | SNR 1 control | $n=500$, $p\in\{10^3,10^4\}$, 50 seeds | 100 |
   | equicorrelated | $p=n\in\{200,500,1000\}$, one true predictor, effect from the full locked $C_{\rm sel}(1,1)$ as in main `Theory_work/Wave3/ADVISORS/thm5_assumptions/ASTRA_R2.md`, 50 seeds | 150 |

   Total 550 fits. S1 is the existing S1 design exactly as already used in the repo (Griffin 2021 design; reuse the
   repo's generator). Engine settings: the frozen v3.1.1 defaults. Flag plainly any setting that is not published.
3. **Metrics and thresholds** come from the provers (via the manager). Only metrics and thresholds may be refined, never
   the grid. **Do not submit any grid fit until the manager sends you the final metrics and thresholds.** Until then:
   build and validate the logging, write the job and analysis scripts, estimate core-hours, and dry-run locally.
4. **Report:** per cell, $b_n$ (or the provers' metric) with per-cell bounds (state the interval method), and every
   attempt reported, none selected (failed or rerun fits included and explained).

## Where
- Your own branch `dept/theory-t5-exp`, new from `origin/main`, in a new worktree `C:\Users\felip\BVS-wt\T5-EXP`
  (`git -c core.longpaths=true worktree add`). Code and results under `Theory_work/Dept/t5/evidence/`; engine changes
  on that branch only. The manager merges your evidence into `dept/theory-t5`.
- Never touch the 1M engine, `NOTS:/projects/ml75`, or the `SMC_BVS_v3` deploy folder.
- Repo is public: commit small result files only (summaries, per-fit metric tables); raw outputs stay on scratch.

## NOTS rules (BQTF released NOTS to SMC; HQ coordinates)
- **Before each batch:** send HQ a one-line notice (tasks, core-hours, ETA) with `t3_thread_send`, mode queue, to thread
  `mcp:4f1a2e12-7ac4-4619-9128-1469ea92eb2e`, environment `1fde6176-4453-43b0-82cc-70fda5110037`, prefixed
  "Theory T5-exp:". Send the same line to the manager thread
  `mcp:launch:5dbc121f665e7cb72c39a48e09b2c4dd47f4bec1e90e1bfc6edf0b89a7aa718a` (same environment).
- At most 400 Slurm tasks queued or running, at most 468 CPUs at once. No swarming.
- Data on `/scratch/fb31` only (home is 94% full; /projects is full). Copy off (sha-verified) before deleting; clean up
  after each batch.
- **Milestones** (logging validated; each batch submitted and finished; grid complete): one line each to the manager
  thread (above). The manager forwards to HQ.

## Staff
You may spawn Sonnet and Haiku workers (effort at most high) and one Sol code reviewer (Codex `gpt-6.2-sol`, reasoning
high). Accept only important correctness fixes from Sol. No other seats.
