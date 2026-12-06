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
