# PAUSED: board FULL STOP (2026-11-27 ~18:10Z / 12:10 CT)

The board ordered: "stop all agents everywhere, including neons". The order was relayed by BNP Lean HQ, mcp:0a4bc001…, ~11:50 CT. Nothing may be launched until the board lifts the stop.

## Agents: 0 running
These were cancelled:
- LEAD SMC-PERF (f10d9d13) and LEAD CAMPAIGN-OPS (8e8079c7), plus all queued manager→lead turns.
- Designers A/B, the X1 worker, committee v4 (Opus/Sol/Neon) and Neon-1..4. These were already finished, and their tasks are closed.

The thread list shows only the manager thread running.

## Schedules: all DISABLED (not deleted)
- 42bb541f: manager check on the leads.
- 4b57f584: SMC-PERF lead 3-hourly check.
- 647dc671: CAMPAIGN-OPS hourly ASI check.
- 2365bbfb: CAMPAIGN-OPS daily hygiene.

## Owls automation: stopped
- Unit s1s2-defer-s2bm-asi-b3-20261127-074740 stopped. It would have submitted b3 class S2N100P1000 (2,400 tasks), and that class is NOT submitted.
- Unit smcperf-throttle stopped, and the x1_throttle_loop pid was killed.
- Still running: unit s1s2-watch-s2bm-asi-b2. It monitors only and is the budget/STOP guard; nothing else was touched. That includes the riboflavin units, the HQ owls-guard and the crontab.

## NOTS Slurm
- All PENDING SMC tasks are on hold (scontrol hold, which is reversible): 2958409 and 2958410 (S2 ASI b2), 2961041 (S2 ASI b3 S2N50P1000), 2961621 (asifresh_s1), 2961758 (x1c_s2), 2961759 (x1d_s2).
- RUNNING tasks were NOT scancelled. That would lose the compute already done; it is the board's call. At 18:11Z the running tasks were:
  - ASI b2: about 303.
  - ASI b3: about 72.
  - asifresh: 20.
  - x1b: 46.
  - x1c: 33.
  - x1d: 1.
- To kill them as well: `scancel 2958409 2958410 2961041 2961621 2961758 2961759` plus the x1b job.

## Interrupted mid-step
- CAMPAIGN-OPS was running the approved `free_nots_scratch.sh --go` on S1S2_smcbvs_s2b1/2/3 when it was cancelled. The deletion is safe even if it stopped part-way: G1–G4 had passed, and sha-verified copies exist on Owls and the desktop. Re-run the dry run before resuming.
- SMC-PERF was mid-way through the v5 required changes (perf/committee/v4/REQUIRED_v5.md, perf/LEAD_STATE.md).

## Resume (only after the board lifts the stop)
1. `scontrol release` the held jobs.
2. Restart the defer unit and the throttle unit.
3. Re-enable the 4 schedules.
4. Re-launch the leads from LEAD_HANDOVER.md, LEAD_STATE.md and CAMPAIGN_OPS_HANDOVER.md.
