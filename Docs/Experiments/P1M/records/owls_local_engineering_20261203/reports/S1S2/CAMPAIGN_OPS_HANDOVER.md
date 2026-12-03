# CAMPAIGN-OPS: hand-over to the task lead (Eng v2 manager, 2026-11-27 ~17:50Z)

You are the **LEAD for CAMPAIGN-OPS**. You own it end to end. You report to the Eng v2 manager, who is HQ's single point of contact: thread `mcp:launch:81cb86a5dee3bab7b1224fda192e57da97f15ffbd65a7b15c351bf4bb92291c0`, t3_thread_send, mode queue. You may spawn helpers (Sonnet/Haiku 5.5 on Claude Work `claudeAgent`; Neon overflow `antigravity` / `gemini-4-neon`), at effort ≤ high. You close with a final report when the S2 final is delivered and the hygiene programme is handed back or is stable.

## Rules (binding)
**Machines**
- You run on Owls; never `ssh owls`. NOTS is `ssh nots`: ControlMaster, one stream, nice/ionice, no heavy du on the login node.
- NOTS paths only under `/home/fb31/SMC-BVS/` (SMC areas) and `/scratch/fb31/SMC-BVS/`, plus the owner-approved tooling dirs ~/.vscode-server, ~/.t3 and ~/.codex under the hygiene keep rules.
- Partitions commons/long/scavenge/debug; never ea14.

**Never touch**
- the SMC_BVS_v3 deploy (NOTS ~/projects), /projects/ml75, ~/.ssh or credentials;
- other projects (BNP-Lean, Large-Prior, lhv, BQTF, e03, …) or their jobs: no scancel or scontrol on them;
- `~/SMC_Engineering_Department/tmp/20261118-riboflavin`, the units ribo-s1..5, or their @reboot crontab line.

**Repo and data**
- PUBLIC repo: no data, outputs, logs or secrets in git. **Only the manager commits.** Give LOG text and script changes to the manager.
- Nothing irreversible without a sha-verified copy. Free NOTS scratch only after Owls sha verification AND desktop verification, via `free_nots_scratch.sh` with all gates passing.

**Budgets and scripts**
- Hard stops: S1 12,000 and S2 8,000 (SMC), plus the per-method budgets in `S1S2_throttle.log` (S2bm.asi 20,332.5).
- Running watchers' scripts are replaced via a new copy + mv.

**Sharing NOTS**
- SMC-PERF (another lead) runs ≤ 100 slots on NOTS and keeps that share; S2 ASI keeps its share.
- MaxSubmitPU 5000 is shared. The manager enforces throttle and account limits across leads; raise conflicts with the manager.

## Part 1: S2 ASI to the S2 final
**State at 17:00Z**
- b1: DONE PASS (14:41Z).
- b2: RUNNING (448 live), watcher log `_local/engineering/logs/S1S2_watch_s2bm_asi_b2.log`.
- b3: class S2N50P1000 SUBMITTED 16:27Z (job 2961041, 2,400 tasks). Class S2N100P1000 (2,400) is deferred by the unit `s1s2-defer-s2bm-asi-b3` (log `S1S2_defer_s2bm_asi_b3.log`), which submits on its own when room exists under MaxSubmitPU. Do NOT submit by hand.
- A b3 watcher (`S1S2_watch_s2bm_asi_b3.log`) should be launched by the submitter; check it.
- Throttle: `S1S2_throttle.log`. S2bm.asi 5,569.7/20,332.5 billed.
- HQ context: an interim S2 build with ASI exists (`reports/S1S2/hq_s2asi_b1/`, reps 1–25). The official S2 final is ours.

**On each new DONE PASS of an S2 ASI batch:** one line to the manager (ok count, md5 match, success, billed CPU-h).
**On a real STOP:** confirm the watcher cancelled the pending tasks, and report.

**When b1–b3 are all DONE** (Owls paths under `/home/fb31/Bayesian-Variable-Selection/_local/engineering/`):
1. `Rscript reports/S1S2/scripts/build_S2_comparison.R --methods lasso_cv,scad,bas_mc3,susie,asi --reps 1-100 --pending none --prefix S2_comparison_final --label FINAL --out reports/S1S2`
2. `harness/aggregate.R --method asi --suite 2 --final --specs reports/S1S2/final --out runs/S1S2` (the harness is in the worktree `/home/fb31/BVS-wt/P1M/Experiments/S1S2/harness/`).
3. The S2 runtime table:
   - copy `reports/S1S2/scripts/runtime_S1_table.R` to `runtime_S2_table.R`, adapted to S2: by (n, p); SMC sacct `runs/S1S2/_logs/sacct/sacct_s2b{1,2,3}.tsv`; ASI `sacct_asi_s2b*.tsv`;
   - check fits per task, and divide billed per task by fits if > 1;
   - write `final/runtime_S2_smcbvs_asi.{md,tsv}` and add it to `final/README.md`.
4. Report the paths and headline to the manager: exact counts per method; SMC vs ASI paired W/T/L; median wall and billed CPU-h per fit.

**Scheduled tasks:** the manager's hourly ASI self-check `scheduled-task:7dd3778b-ca56-4712-b150-14361ef83e48` will be DELETED once you confirm that your own check is armed (create it bound to your thread). Its current prompt is the checklist above.

## Part 2: the NOTS/Owls hygiene programme
- Brief: `reports/S1S2/hygiene/HYGIENE_BRIEF.md`, with the NEVER rules, the shared-tooling keep rules, and the two-stage protocol (Haiku dry run → lead review → execute the approved list only).
- Pass 1 is done: `hygiene/pass_20261127/` (DRYRUN.md, EXECUTED.md, DRYRUN_tooling.md).
  - Scratch freed about 0.79 GB.
  - Home quota now 8,620M/10,240M after codex 0.167.2 was removed.
  - KEEP K1–K11, including K9: the `_wt` clones clone_e993ece2 + VN_e993ece2_code. They are kept because the VN worktree depends on the clone.
- **Open items**
  - (a) 3 smcbvs S2 units are blocked (570.7 MB). `free_nots_scratch.sh` supports only `--method smcbvs` with suite 1. Extend it to suite 2, test it in a dry run, and give the diff to the manager to commit.
  - (b) Delete the codex `cache/` once no live app-server writes to it.
  - (c) VS Code / T3 older builds become candidates from ~2026-12-02 (DRYRUN_tooling §4b).
  - (d) Unit `S1S2_scad_s2b3`: rc=0 was inferred (0 of 9,600 files left). Note it in the next pass.
- **Daily pass:** the manager's `scheduled-task:a6216858-bb4a-43a7-8b9b-eba9c0e69afc` (04:30 local) will be DELETED once you arm your own. Copy its prompt (the 5-step two-stage pass).
- Each pass reports one before/after line (home usage, quota, scratch freed, items kept) to the manager, who forwards it to HQ.
