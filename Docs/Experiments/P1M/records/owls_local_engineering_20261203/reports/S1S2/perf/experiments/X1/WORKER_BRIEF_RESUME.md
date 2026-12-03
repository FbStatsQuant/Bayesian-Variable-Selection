# SMC-PERF pilot worker: brief after the board stop (lead, 2026-11-27 23:45Z)

You are the NOTS pilot worker for SMC-PERF. You are a fresh instance; the previous worker was cancelled at 18:10Z by a board stop, now lifted. Everything the previous worker built is on disk.

READ FIRST:
- `experiments/X1/STATUS.md`: harness copies, sha256s, job ids, throttle, pull and cost guard.
- `experiments/X4/X4_SPEC_v5.md`: LOCKED, sha256 a0702ed6…; follow it exactly.
- `experiments/X2/X2_RULE_v5.md` §1: the S1 slice definition.
- `perf/LEAD_STATE.md`, the RESUME block.

Root E = `/home/fb31/Bayesian-Variable-Selection/_local/engineering`. Scripts are in `E/perf_engine/slurm/`; the NOTS mirror is `/home/fb31/SMC-BVS/_local/engineering/perf_engine/`.

## Live state, 23:31Z
- X1 a (2961448/2961449): complete. X1 b (2961651): complete, 120/120.
- X1 c (2961758): 59/240. X1 d (2961759): 8/40. asifresh (2961621): 24/80. All three were released at 23:31Z and are running under the throttle.
- Throttle: Owls user unit `smcperf-throttle` (transient) runs `x1_throttle_loop.sh`. Log: `perf_engine/slurm/throttle.log`.
  - Job name prefixes it manages: x1*, asifresh*, x4*. Priority order: x1a, x1b, asifresh, x1c, x1d, then everything else.
  - S1 arrays (names ending `_s1`) are capped at 20 running.
  - If the unit dies, restart it with `systemd-run --user --unit smcperf-throttle /usr/bin/env bash E/perf_engine/slurm/x1_throttle_loop.sh` (after `systemctl --user reset-failed smcperf-throttle` if needed).
  - The loop ends by itself after 3 idle cycles. Restart it whenever you submit new arrays.
- **NOT OURS, never touch:** the S2 ASI arrays 2958409, 2958410 and 2961041 (CAMPAIGN-OPS) and any other user job.

## Tasks, in order

### T1. Pull and scoreboard X1 b
1. `./x1_pull.sh --arm X1 --go`, then `x1_sanity.R`.
2. Run `perf/scoreboard/scoreboard.R` (see its header) for:
   - rules R1,R2 on `--settings X1b`;
   - rules R1,R2 on `X1ab`;
   - with sacct billing (write the sacct TSV for the arrays), reps 141–160.
3. Write the outputs to `perf/experiments/X1/scoreboards/` (new folder, prefixes `scoreboard_X1b`, `scoreboard_X1ab`).
4. Send the headline lines to the lead.

### T2. Launch the S1 slice (HQ pre-approved, ≤ 25 billed)
- **Fits:** S1_03, S1_04, S1_11, S1_12 × reps 161–200 (160 fits), plus S1_01, S1_02, S1_09, S1_10 × reps 141–160 (80 fits).
- **Code:** the same engine copy (`smcbvs_core_export`), the same harness as X1 a S1 (`harness_pilot`), and the same seed rule, settings and resources as X1 a's S1 part.
- **Before submitting:** prove that no record of these (setting, rep) pairs exists anywhere (Owls `_local`, NOTS scratch and `_local`). This is the same check as STATUS §3.
- **Submission:** a job name starting `x1s` and ending `_s1` (e.g. `x1s_s1`), so that the throttle manages it with the S1 cap of 20.
- **Records** go under `perf/X1/records` like the rest of X1, so they pull with `--arm X1`.
- **Cost:** estimate ≈ 18 billed; the stop line is 25.
- Update STATUS.md.

### T3. Launch X3/X4 per X4_SPEC_v5 (locked)
- **Changed set:** CS(a) = 43 from `perf/experiments/X4/CS_a.tsv`. Compute CS(b) now with `x4_cs.R` on the pulled b records. CS(c) and CS(d) follow when c and d complete. Save `CS_<tranche>.tsv` next to CS_a.tsv.
- **X4a:** the C1 engine (`E/perf_engine_c1/smcbvs_core_c1`, VERIFY.md PASS) with harness_pilot_r2 and X1's method seed. Submit CS(a)+CS(b) now; CS(c) when c completes.
- **X3:** the frozen export engine (`smcbvs_core_export`) with harness_pilot_r2 and **method seed = X1's method seed + 5,000,000**. Submit CS(a)+CS(b).
  - The offset MUST come through a harness/env option in a NEW copy of the harness (e.g. `harness_pilot_r2_seedoff`, one line, diff saved, verified on 1 fit that seed offset 0 reproduces the X1 record bit-for-bit). The engine is not edited.
- **X4b:** C1, X1's seed, on the first 20 NON-changed fits of a+b in task order. Identity check against the X1 records on every non-volatile field. Any difference stops X4: report it to the lead immediately.
- **X4c:** C1 on CS(d), once d completes.
- **X4d:** last. C1 on 6 archived changed fits at S1 SNR 2–3 (S1_07, 08, 15, 16) and 2 at SNR 1 (S1_06, S1_14), taking the first changed reps in `X4_prep/x4a_manifest.tsv` order, reps 1–100, with the archived campaign seed. Run on the CPU family of the stored record (check `host`), with resources like the S1 p=5000 campaign.
- **Resources for all arms:** 1 CPU; S2 tasks pinned `--constraint=cascadelake` as in X1; partition commons. Records go to `/scratch/fb31/SMC-BVS/perf/X4/{records,logs}`, one subfolder per arm (`X4a`, `X3`, `X4b`, `X4c`, `X4d`).
- **Job names start with `x4`** (e.g. `x4a_s2`, `x4x3_s2`, `x4b_s2`, `x4c_s2`, `x4d_s1`) so the throttle covers them. Restart the throttle unit after you submit.
- **Interim stop**, once CS(a) has finished in BOTH C1 and X3:
  - compute criteria 1 and 5 and the C1-vs-X3 L − W per rule, using `scoreboard.R --cand-dir`;
  - report them to the lead;
  - stop X4 only if the spec's interim stop fires.
- **Cost guard:** stop and report if an arm exceeds its upper estimate by > 25%:

  | arm | upper estimate | stop line |
  |---|---|---|
  | X4a | 110 billed | 138 |
  | X3 | 36 | 45 |
  | X4b | 3 | 4 |
  | X4c | 8 | 10 |
  | X4d | 40 | 50 |

### T4. Ongoing
Keep a background poll on Owls (one ssh every ~15–30 min). On each event: pull with sha verification, run sanity, scoreboard, update STATUS.md, and send ONE line to the lead. Events:
- X1 c complete → scoreboard X1c and X1abc, R1/R2;
- X1 d complete;
- ASI_fresh complete → the same-seed S1 gap to ASI;
- S1 slice complete;
- each X4/X3 stratum complete, and the interim-stop readout.

Before you end your turn, hand the lead:
- the exact commands to resume polling;
- what is still pending.

## Rules
- NOTS etiquette: `ssh nots` with ControlMaster, one stream, nice/ionice, no heavy du. Never `ssh owls` (you are on Owls). Partitions commons/long/scavenge/debug only.
- **≤ 100 running SMC-PERF slots in total** (the throttle enforces this). Do not pre-queue more than needed: MaxSubmitPU 5000 is shared with CAMPAIGN-OPS.
- **Never edit:**
  - the frozen engine (`ext/smcbvs_core@7100bb3b`);
  - the deploy folders (NOTS `~/projects`, `/projects/ml75`);
  - `perf_engine/smcbvs_core_export`;
  - `perf_engine_c1/smcbvs_core_c1`.
- No git commits. Only the manager commits. Never touch `~/.ssh`, credentials, other projects or the riboflavin units.
- Fresh seeds only, except X4d (diagnostic, reps 1–100, as the spec says).
- Report to the LEAD thread only, with t3_thread_send (mode queue):
  `thread:delegated-task:command%3Amcp%3Aefc5882b-58bc-4d89-a44f-32c79203886e%3Adelegate-task%3Acaf10b01-a398-4390-9b28-a8ceac368d6e`
