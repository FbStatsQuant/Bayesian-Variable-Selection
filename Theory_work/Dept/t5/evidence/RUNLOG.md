# T5 evidence: run log (every batch, every event)

| when (2026-12-05, CST) | event |
|---|---|
| ~17:30 | Worktree `dept/theory-t5-exp` from origin/main df5243f9; logger written (c6b3db4f). |
| ~17:50 | Sol review (gpt-6.2-sol, high): 6 remarks; accepted the summary-side correctness fixes (fixed schema, NA for unobserved phases, measured-round index, ancestry check); guard-timing remark documented as scope (allocation hours = 1e6 keeps the guard nonbinding). |
| ~18:00 | Final metrics (MERGED.md §5, d529b1a8) received; analysis rewritten (gates E1/E2a/E2b/C0); fixture test added. Equi constants verified (C_sel(1,1) = 45.2548, b* = 13.0398). |
| ~18:00 | NOTS validation batch (HQ GO): neutrality array 3111968 (4 cases × 4 CPUs) + fixture 3111969. |
| 18:00 | Fixture PASS on NOTS (and Windows). |
| ~19:30 | Comparator was quadratic; tasks 3111968_0 and _2 (their fits finished) cancelled and compared by job 3113658 with the linear comparator: main n200 p1e3 PASS, SNR1 n500 p1e3 PASS. |
| ~19:40 | Grid batch A submitted: job 3113731, tasks 1-150, 301-350 (main + SNR1, p = 1e3), commons, 4 GB, 24 h. |
| ~19:40 | Grid batch B submitted: job 3113732, tasks 151-300, 351-398 (main + SNR1, p = 1e4), long, 12 GB, 3 d. Tasks 399-400 held back for the 400-task cap while 2 validation tasks run. |
| ~19:50 | HQ: B should have waited for the p = 1e4 bit-identity task (3111968_3, still running). B pending tasks held, then released on HQ's follow-up order: **B is QUARANTINED** — no B result enters analysis or commits until 3111968_3 passes; if it fails, B is cancelled at once. Rule from now on: no batch is submitted ahead of its validation (equi waits for 3111968_1). |
| ~20:00 | HQ: keep running B tasks (quarantined), hold the rest until the p = 1e4 test passes. Re-held; 55 B tasks had started in the released interval; 143 held. |
| ~20:05 | HQ (messages had crossed): leave B fully running, quarantined. Hold released. Quarantine rule unchanged. |
| ~21:30 | Batch A finished: 200/200 completed on the first attempt, 0 reruns, 0 logger consistency failures. Rows (no fits/logs) copied to `results/rows/`. |
| ~21:40 | **Bug found (job script, not engine/logger):** `t5_fit_one.R` computed F(S0), pi_ub, g only when `length(fit$hpm) > 0`, so fits whose HPM is the empty model got NA (2 SNR1 p=1e3 fits, reps 12 and 34). **Fix:** `t5_target_scores()` (t5_metrics.R) handles every completed SMC fit; `t5_rescore.R` recomputes these deterministic post-fit scores (regenerated data, md5-checked against the stored data hash; saved fit; no random numbers; no sampler rerun) for **every** fit into `rescore.tsv` and cross-checks each value the job script already stored (numeric to 1e-12 relative, logicals exact). The analyzer uses rescore.tsv values and keeps the job-script values as `row_*`. Job 3115123 (batch A cells). `code/` on NOTS left unchanged while batch B runs; post-processing runs from `code_post/`. |
| ~21:45 | Manager: final report lists every pass condition separately per cell; only process milestones until the grid is complete. |
| ~22:00 | Rescoring job 3115123 done: 200/200 `rescore.tsv`; cross-check vs job-script values: 198 fits agree on every quantity (F(S0), F(HPM), pi_ub, g, store membership, log Zhat_r - F(S0), HPM bit-match); 2 fits had no stored values (the empty-HPM fits) and now have them. |
| ~22:30 | B concurrency capped at 85 by the long-QOS per-user memory limit (85 x 12 GB). Running B tasks: MaxRSS max 2.59 GB, median 2.40 GB. Pending B tasks lowered to 8 GB (scontrol update; resources only, no effect on any fit). |
| ~22:45 | Manager (owner order 12-05): T5 proof work paused; the experiment continues to completion under the same rules and gates; results committed on this branch; no council until further notice. |
