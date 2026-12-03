# SMC-PERF lead state (Opus 5.5 lead; updated 2026-11-27 17:35Z)
Lead thread: thread:delegated-task:command%3Amcp%3Aa737611a-3c52-4916-b328-c85c83d0e9b3%3Adelegate-task%3Af10d9d13-26ab-4339-a43b-e92f4dbae0c9
3-hourly check: scheduled-task:4b57f584-f1fa-42c4-89a0-d4062be22fb3 (bound to lead thread; first 20:32Z)

## Rulings
- Committee v4 = 7/7/8 -> draft 5 required; consolidation committee/v4/REQUIRED_v5.md.
- X1 a, b, ASI_fresh, c continue. X1 d (2961759) HELD (scontrol hold, 17:31Z; tasks 1-6 already started). X3/X4 HELD until v5 >= 8.
- M / X6 / G-M -> deferred appendix; u readouts descriptive only.
- BLINDING: designers see no X1 outcome until experiments/X2/X2_RULE_v5.md is frozen (lead records sha256 here).
- Pending HQ request (after v5 specifies): S1 p=500 slice, ~160 SNR2-3 reps 161-200 + 80 SNR<=1 reps 141-160, ~18 billed.

## Log
- 17:31Z throttle loop (died 17:02Z) restarted detached by lead; b throttle 91. Worker re-armed (run 2).
- X2_RULE_v5 sha256: (pending)
- SCOREBOARD lines sent: (none yet)
- 17:4xZ manager: Sol re-report 7/10 = sol.md 11:13 CST, already in REQUIRED_v5 (§A4 suite-independent margins + both suites in decision; §A3 cell-average calibration; §D fix E). v5 reviewers must report to the LEAD thread (put in committee/v5 brief).
- Manager: HQ owner clarification — lead spawns/runs ALL SMC-PERF agents; completions come to lead. Neon-3 COMPLETED (C1 PASS; packages c/d not submitted by Neon — worker's arrays 2961758/2961759 are the live ones, identical task lists). Decision re-confirmed to manager: c GO, d HELD, X3/X4 HELD until v5>=8.
- 17:45Z T3 server restart cancelled A (run 16) and B (run 13); both re-armed (mode auto) ~17:55Z. A's MATERIAL.md exists (17:32Z).
- Throttle loop died again at ~17:35Z; now a user systemd unit `smcperf-throttle` (17:56Z). X1 a complete (squeue empty for x1a). Worker re-armed to pull a, then poll b/ASI/c in a background loop.
- HQ PACE RULE: on "pace down", checkpoint cleanly (designers finish current file write; worker keeps NOTS arrays + throttle unit running unless told otherwise; no new spawns).
- ~18:05Z HQ instruction: don't block runs on committee unless design flagged. X1 d RELEASED (scontrol release). X3/X4 re-targeted: experiments/X4/X4_SPEC_v5.md (lead-frozen ~18:15Z; CS(a)=43 exact from triggers_by_tier; X3 = reseed +5e6 on CS(a,b); upper ~197 billed, expected ~115) -> worker implementing.
- SCOREBOARD sent: X1 a (R1 56/120 vs 54, 3/116/1; R2 56/120, 2/118/0; S1 80/80 all; billed 67.3/69). Files experiments/X1/scoreboards_BLINDED/.
- Q2 (HQ slab question: FLS g=max(n,p^2), hyper-g, hyper-g/n, ZS, g=c n published) sent to A and B independently -> designer_{A,B}/Q2_SLAB.md, reconcile into one §8 paragraph -> forward to manager.

## RESUME after board full stop (new lead, Opus 5.5 claude_third, 2026-11-27 23:28Z)
Lead thread: thread:delegated-task:command%3Amcp%3Aefc5882b-58bc-4d89-a44f-32c79203886e%3Adelegate-task%3Acaf10b01-a398-4390-9b28-a8ceac368d6e
3-hourly check: scheduled-task:6e076518-5c5e-42b3-9750-319c9fe56ab9 (bound to the new lead; first run 02:34Z). The old 4b57f584 is for the manager to delete.

- 23:31Z. Finished during the pause: X1 b 2961651 120/120. X1 c 2961758 59/240. X1 d 2961759 8/40. asifresh 2961621 24/80. Nothing was running.
- 23:31Z. `scontrol release 2961758 2961759 2961621`. The S2 ASI arrays (2958409, 2958410, 2961041) were not touched; they belong to CAMPAIGN-OPS.
- 23:31Z. Throttle restarted with `systemd-run --user --unit smcperf-throttle` running `x1_throttle_loop.sh`. First cycle: x1c 80, asifresh 20, x1d 1.
- 23:31Z. "Lead resumed" line sent to the manager.
- **X2_RULE_v5 LOCKED, 23:35Z.**
  - X2_RULE_v5.md: sha256 5234161eb8d82572a9c5b9ec4610c664f673f7f85c05db0c7cbadf53f46eaef1.
  - X2_RULE_v5_LOCK.md (lead interpretations of B's blind review; no gate changes): sha256 6f098a60a78826bbe84cff364b0c2ba048f74351915741fea949641b1af48c07.
  - Both files are chmod a-w. The designers may now see the scoreboards.
- **X4_SPEC_v5 LOCKED** (frozen ~18:15Z, before any C1 or X3 outcome): sha256 a0702ed64eb19a2f48aad212d50cfa367a975ce2e863eb9b60b107cd2f788e04, chmod a-w.
- **Ruling: S1 slice.** It is specified by locked X2_RULE_v5 §1: 160 fits on S1_03/04/11/12 reps 161–200, plus 80 on S1_01/02/09/10 reps 141–160, about 18 billed. HQ pre-approved it (≤ 25 billed) once draft 5 specifies it, and the locked rule is the draft-5 X2 section. LAUNCH NOW.
- **Ruling: designers.**
  - Fresh Fable A, on claude_third. The old A thread is on claudeAgent (Work), which breaks the account policy.
  - Fresh Astra B. The old B thread has stale queued runs, so it is not revived.
  - Brief: LEAD_BRIEF_RESUME.md.
- Pace: X1 d and X3/X4 are NOT gated on the v5 wording (HQ).
- 23:48Z threads, all with prefix thread:delegated-task:command%3Amcp%3A99a4b724-2956-4d14-9feb-a9fbe1d8496b%3Adelegate-task%3A<id>:
  - Designer A, Fable claude_third, effort high: 4d71e76f-5bea-480c-968d-1b7203c3b1db.
  - Designer B, Astra codex, reasoningEffort high: cf1ca20f-e436-4b1a-b34e-2cfd66b77c78.
  - Worker, Sonnet claude_third, effort high: 97c482e2-9352-488e-93b4-6eade4806689. Brief: experiments/X1/WORKER_BRIEF_RESUME.md (T1 pull/scoreboard b; T2 S1 slice; T3 X3/X4; T4 poll).
- Committee v5 (fresh Opus/Sol/Neon, round 2 of 3) is spawned once "DRAFT 5 READY" lands and B has signed.
- 00:09Z B Q2_SLAB.md written: keep g=n, 0 new billed. FLS trades an S1 gain for a large S2 loss; ZS and hyper-g/n lose on both strata again on reps 101–140; plain hyper-g has no paired evidence. Waiting for A's independent Q2.
- 00:12Z SCOREBOARD sent for X1 b and X1 a+b (R1: S2 ν6 121/240 vs 114, 10/227/3; R2: 119/240, 6/233/1; S1 80/80 all). Billed: b 137.5 (est 121, +14%); a+b 204.8. Worker on T2.
- 00:18Z A Q2 written (new screen, scripts/24, 0.55 CPU-h). A and B converge independently: NO slab arm, keep g=n. Q2 'no' paragraph sent to the manager for HQ. A is now reconciling into §8 and writing draft 5.
- 00:xxZ worker T2+T3 submitted:
  - S1 slice: x1s_s1, job 2965280, 240 tasks. Fresh-seed proof: 0 existing records.
  - X4b: 2965326 (20 tasks).
  - X4a: 2965327 + 2965328 (53).
  - X3: 2965329 + 2965330 (53). Seed offset +5e6 via harness_pilot_r2_rs; identity at offset 0 PASS; 0 seed collisions.
  - X4d: 2965346 + 2965347 (8).
- **Ruling: CS(a) count is 42, not the spec text's "43"** (41 S2 + S1_12). This is a COUNT CORRECTION, not a deviation: the definition is unchanged, and CS_a.tsv (computed 12:09 CT with x4_cs.R, before the lock) already shows 42. The "43" was a tally error in the lead's spec text. CS(b) = 11. The primary set CS(a+b) is 53.
- **X4d cost.** The stored baselines sum to 59 core-h, so C1 at 0.39× is expected to bill about 46 against a 40 upper (+15%, inside the 25% stop at 50). The guard is armed. Reported to the manager.
- 00:26Z B turn completed: Q2 written; D5_FIXE_NOTES.md written for A; waiting for DRAFT 5 READY before review/sign. Note queued to A (fix-E notes, CS 42/11/53, X4d cost).
- 00:31Z DRAFT 5 READY bd28c9bb (A). B is reviewing and signs after A's queued §3 count edit (CS 42/11/53). Ruling: designer_A/scripts/26_x2_rule_v5.R (sha above) becomes the official X2 analysis once VERIFY_26 passes (Sonnet verifier 8ad5f8f3, archive and synthetic data only); experiments/X2/x2_analysis.R (draft-4 gates) is superseded.
- 00:35Z COST: X4b 7.3 billed vs est 3 (spec estimate wrong: tier-1 non-changed fits). Ruling: finish, hard stop 12; report sent to the manager. S1 slice projected 23.5 vs est 18 (+31%), inside the HQ cap of 25: continue, hard stop 25. X4a CS(a) 42/42 done; X3 CS(a) running.
- 00:40Z X1 d complete 40/40, billed 8.6 (est 9). R1 Hamming 4.650 vs 4.675; R2 equal. SCOREBOARD sent. CS(d)=25; X4c job 2966111 (25 tasks).
- 00:43Z S1 slice complete, 240/240, billed 20.9. Strong S1 (240 fits): R1 231 vs 233 (0/238/2); R2 233 vs 233 (0/240/0). Weak S1 Hamming: R1 8.588, R2 8.625, R0 8.613. Locked rule, read mechanically: R1 fails the S1 side (G1, NI); R2 passes the S1 side. SCOREBOARD sent. The X2 decision waits for X1 c and VERIFY_26.
- 00:50Z worker 00:45Z: X4b 19/20, billed 10.8 (final ~11 < hard stop 12). X4a CS(a+b) 53/53 done, 13.2 billed (arm projected ~43 vs 110 upper). X3 40/53, 27.9 billed (projected ~35 vs 36). X4c 25/25, 2.5 billed. X4d 8 running. None above 125%.
- 00:54Z DRAFT 5 FINAL, signed by B: JOINT_PLAN.md = JOINT_PLAN_draft5.md (read-only copy), sha256 a53308e42e0f22b30e1e8159b15fb87f89a0f95b2041b977ef5bb7c67efb481a. A's pre-sign hash was da08095c. Committee v5 (round 2/3) spawned on this hash.
- 00:55Z committee v5 spawned (prefix 478b9a87-db54-461d-93f9-6870f6eca19e): Opus ec38d346 (claude_third high), Sol 724aa2fe (codex high), Neon 5bf26ce2 (antigravity, thought high).
- 01:01Z Worker turn ended. Poll x4_poll.sh (pid 3197492, interval 900) is alive on Owls and should re-invoke the worker on the next event. If it doesn't, re-send to the worker. Pending: X4b last task + identity check, X3 CS(a) interim readout, X1 c (3 tasks left) then X4a CS(c), ASI_fresh, X4d. Designer A turn ended.
- 01:04Z X4b IDENTITY PASS 20/20 (billed ~11). ASI_fresh 80/80, billed ~37: same-seed S1 gap = 0 (all 80/80). X4c 25/25: crit 6 PASS (FP 0 vs 0, Hamming diff 0.000, wall 0.29). SCOREBOARDs sent.
- 01:08Z VERIFY_26 (Sonnet verifier): decision logic PASS, 200/200 synthetic scenarios plus the archive dry run. §9 bootstrap missing, fixed by 26_fix.diff, which changes no gate or decision line.
- **OFFICIAL X2 READER LOCKED:** experiments/X2/x2_rule_v5_official.R = 26_x2_rule_v5.R (fb971590) + 26_fix.diff, sha256 aa9ce524e8511a9866231fc82a12a51da7fc680e007300d5508cf8dc97ef37f2, chmod a-w. It takes a single records root: merge/symlink the X1 a–c and S1-slice records into one root before the read. §10 extras (TP/FP/F1, evidence, R3) come from x2_analysis.R/x5c as reported-only output.
- Committee v5: Opus 8/10, 0 blockers. Non-blocking: pin the reader hash; disclose the scoreboard timing vs B's sign-off; use actual costs; fix-E projection edge; materiality in suite terms.
- 01:12Z Committee v5: Sol 7/10, 2 BLOCKERS. (1) Scope C1 as a harm screen ('did not trigger'), state W/L and seed conditioning, owner ruling on deployment scope. (2) Declare X4 execution deviations: X4b stop 3.75→12; X4d/X4c submitted before the interim stop (X3 at 40/53); interim timing/result; CS 43→42 correction. Non-blocking: X2 wording ('designer-blind', conditional sign-symmetry, verified reader); diagnostic-claim limits. Waiting for Neon.
- 01:16Z Committee v5 result: Opus 8 / Sol 7 (2 blockers) / Neon 9, so draft 6 is needed (round 3, last). committee/v5/REQUIRED_v6.md written; sent to A. Worker told to write experiments/X4/INTERIM_CSa.md.
- 01:18Z X4 INTERIM CS(a) (experiments/X4/INTERIM_CSa.md): stop does NOT fire.
  - Criterion 1: 0 failures in any arm.
  - Criterion 5: C1/X1 median wall 377/1114 = 0.338.
  - C1 vs X3 W/L: R0 0/2 (p 0.25); R1 0/0; R2 0/0.
- X1 c complete, 240/240, billed 103.7. CS(c) = 115; X4a CS(c) is job 2967111. X1 a–c billed 308.6.
- **X2 DECISION (official reader aa9ce524 on perf_runs/X1/records/smcbvs, all 4 strata complete): NO RULE PASSES. KEEP v3.1.1 (option 0).** Output: experiments/X2/X2_RESULT_v5_fresh.txt (read-only).
  - R2 fails only P1: W/L 6/1, Holm-adjusted p 0.0923; Gain +0.0208. All of G2a, G2c, G1, NI, G2b and G2d pass.
  - R1 fails P1, G2c (dHam +0.283 at ν = 3.52), G1 and NI (strong-S1 L = 2).
  - Pre-declared wording applies: "A gain was not shown at this power ... not evidence of no effect."
- 01:26Z DRAFT 6 READY 06bcd2bf (A). Kept A's 3 extras: interim filled, X2 'Read' line, CS(c)=115. X2_READER_LOCK.md written (read-only). Sent to B for sign-off.
- 01:33Z DRAFT 6 FINAL, signed by B: JOINT_PLAN_draft6.md (read-only), sha256 516b54436c730f0012f6ad71db885140b97e8455841252c3ed0a72d4eb2865c7. Committee v6 (round 3/3, FINAL) spawned.
- 01:34Z CORRECTION to the previous line. B signed 516b5443, but A's queued turn (the X2 'Executed' line) wrote 12 s later, so the current file is d5b8694f (B's sign-off text intact); JOINT_PLAN_draft6.md is a copy of d5b8694f. B is asked to confirm on d5b8694f. Committee v6 NOT yet spawned.
- 01:43Z B CONFIRMED draft 6 at d5b8694f54b83965d70f15c79f21ae914920282cf3680633a61d26b1bf9b5e38 (D6_REVIEW.md updated). Committee v6 (round 3/3, FINAL) spawned on JOINT_PLAN_draft6.md.
- 01:45Z committee v6 threads (prefix ab67972e-151c-4add-9c22-62f59c51e700): Opus 9b36b1b7, Sol adbffb5d, Neon c04a6b41.
- 02:07Z Committee v6 Opus: 9/10, 0 blockers. Non-blocking: full §6 wording per rule in the X2 'Executed' line; mark text that is stale after the X2 read (expected R2 / if X2 passes) and give the fresh +2.1 [0, 4.2]; disclose that the P1 inputs (00:12Z) and the S1-side mechanical read (00:43Z) were logged before the reader lock (01:08Z). The memo carries all three.
- 02:13Z Committee v6 Neon: 9/10, 0 blockers. Non-blocking: full §6 wording; mark owner ruling (1) moot after X2 and align tense; harmonize execution-record items 3/4; reconcile 329.4 vs 330 billed and 1,114 vs 1,115 fits. Waiting for Sol.
- 02:16Z COMMITTEE v6 SETTLED: Opus 9, Sol 8, Neon 9, 0 blockers. BAR MET (round 3). Non-blocking points go into the memo (full §6 wording, stale text, execution-record reconciliation, diagnostic scope, disclosure of log timing).
- 02:21Z Tasks: worker → FINAL_X4.md (mechanical, locked spec) when X4 completes, then stop the throttle and poll. A → DECISION_MEMO.md (C1 placeholder until FINAL_X4). B reviews the memo afterwards.
- 02:27Z X4 all done except X4d (5/8 running). Preliminary: criteria 1-4, 6 and X4b PASS; criterion 3 R0 +0.041 (≤0.05); criterion 5 S2 0.317. CORRECTION: ASI_fresh billed 49.7 (not ~37), sent to the manager. Pilot billed ≈495.
- 02:34Z Memo complete except C1/X4d (A, ~3,450 words). A flagged R0 Hamming on 168 changed fits +0.137 vs the 560-fit gate +0.041. Billing mismatch in preliminary FINAL_X4 (c 82.1/d 7.8 vs sacct 103.7/8.6): worker asked to fix.
- 02:36Z 3-hourly check: only X4d left (4/8 done, 4 running), billed 26.7 vs stop 50. Throttle and poll alive. Progress line sent.
- 02:41Z Memo ~3,800 words accepted (1-page summary on top). B asked to review the memo now (MEMO_REVIEW.md); A applies corrections. C1 placeholders wait on the final FINAL_X4.
- 02:46Z Billing fixed. Cause: a window sacct query omitted 32 x1c and 2 x1d tasks finished before the stop. By job id: c 103.7, d 8.6. Cumulative 497.5 (X4d 27.1 so far). FINAL_X4 header NOT FINAL (pending X4d).
- 02:52Z B MEMO_REVIEW: 10 corrections, all accepted; A applying 1-8 and 10 plus the non-X4d part of 9. Fresh X5c PASS 800/800. Slot excursion disclosed to the manager: 106 running at 23:51Z (x1s_s1 submitted with its own %20), back to 81 by 23:55Z.
- 02:55Z Memo sha 3670e7d8: B corrections applied, none declined. Open: 4 X4d/C1 placeholders; designer_B/x5c_fresh/ copy pending (B queued). About 4,400 words.
- 03:00Z designer_B/x5c_fresh copies verified (74fab447, f8629440).
- 04:27Z Manager FYI: Writing Dept PAPER-DRAFT requests (v3.1.1 spec + fix-E fields, results paths, per-fit precision/recall S1/S2) will come via the manager. Answer from existing records only; no new compute without HQ. Priorities unchanged: X4d, then memo.
- 04:46Z X4 FINAL (FINAL_X4.md sha 6a0bb91f): DECISION Recommend C1; criteria 1-6 and X4b PASS. X4d family medians 0.382 / 0.305; S2 0.317. Billed: X4 119.8; cumulative SMC-PERF 507.6. NOTS: no SMC-PERF jobs; throttle and poll stopped. SCOREBOARD sent. A is filling the memo placeholders.
- 04:55Z Memo complete, sha 1b319090 (A). X4d per-fit ratio median is 0.348 (lead's label for 0.363 was wrong; A corrected it: 0.363 is the pooled ratio of medians). Sent to B for final sign-off.
- 05:06Z MEMO RELEASED: DECISION_MEMO.md sha 1b319090dc56793124c6ace09b5e5350f0402db81b7c43ccfc57ca1b5564ccf0, signed by B, chmod a-w. Final report sent to the manager. SMC-PERF CLOSED.
