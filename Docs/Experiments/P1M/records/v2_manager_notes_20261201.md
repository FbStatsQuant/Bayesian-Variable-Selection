# Engineering v2 manager notes, 2026-11-27 to 2026-12-01 (copied 2026-12-03)

A verbatim copy of the Eng v2 manager's working note from Owls `~/.claude/projects/-home-fb31-Bayesian-Variable-Selection/memory/smc-perf-hq-reporting.md` (sha256 d125678f082d6f44…). It covers the period the department LOG.md on GitHub does not (11-28 to the 12-01 pause). The other memory folders stay in the git-ignored `_local` copy.

```text
---
name: smc-perf-hq-reporting
description: "HQ standing rule (2026-11-27) for SMC-PERF reporting — scoreboard per pilot result, 3-hourly progress/STALLED line, re-arm rate-limited workers at once"
metadata:
  node_type: memory
  type: feedback
  originSessionId: c907f077-c223-42c0-b75b-f773f8a8b280
  modified: 2026-11-27T16:32:48.734Z
---

While SMC-PERF runs, the Eng v2 manager follows these rules:

1. Every pilot result goes to HQ as a SCOREBOARD line: the candidate vs frozen v3.1.1 on the same fresh seeds. The line gives:
   - exact counts, S1 SNR≥2 and S2 ν≥3.52 separately;
   - mean Hamming;
   - median and q90 wall time at p=5000;
   - billed CPU-h;
   - the S1 gap to ASI.
2. About every 3 h, send HQ a progress line saying what moved. If nothing moved, write "STALLED" with the reason and the action being taken.
3. Re-arm any worker killed by a usage limit immediately.

**Why:** the owner asked whether SMC-PERF was progressing or stalled, and whether the scores improve.

**How to apply:** a scheduled task (3-hourly, bound to the manager thread) does items 2–3. Scoreboard each X-experiment as it lands. Delete the task once the final memo has gone to HQ.

**Update 2026-11-27, owner via HQ.**
- The committee is confirmed: Opus 5.5 (claudeAgent_claude_third), Gemini 4 Neon, Sol 6.2.
- Neon workers (antigravity, gemini-4-neon, thought_level ≤ high) are authorized as overflow worker capacity for SMC-PERF and TH-CHECKS:
  - when Claude Work hits its usage limit;
  - for parallel data processing or analysis.
- They follow the same rules as the other workers.
- No third designer.

**Update 2026-11-27 ~18:00Z (restructure).** SMC-PERF is now owned by an Opus 5.5 LEAD, and S2 ASI plus hygiene by a CAMPAIGN-OPS lead; both report to the Eng v2 manager. The manager forwards their scoreboards and progress lines to HQ unedited. Scheduled task 42bb541f is now a 3-hourly check on the leads, and each progress line states the active lead count. Handovers: reports/S1S2/perf/LEAD_HANDOVER.md and reports/S1S2/CAMPAIGN_OPS_HANDOVER.md. Related: [[dept-task-lead-org-rule]].

**SMC-PERF CLOSED (2026-11-28 ~05Z).** DECISION_MEMO.md (sha 1b319090) was delivered. Outcome:
- keep v3.1.1 MPM;
- adopt fix E (output only);
- adopt C1, scoped to S2-type data.
507.6 billed CPU-h. Two owner rulings are pending: C1 deployment scope, and whether an expected-size prior fixed on external grounds is admissible. The scoreboard/progress rule no longer applies; only CAMPAIGN-OPS (S2 final) remains.

**2026-11-28: CAMPAIGN-OPS CLOSED; Engineering idle (0 leads).**
- S2 final: commit 88be7102. METHODOLOGY_v3 STALE banner: commit 074f437a.
- Deleted schedules: lead checks 42bb541f, ba74bc20, 67a48fbe.
- Open hygiene items are handed back in reports/S1S2/hygiene/OPEN_ITEMS.md. Tooling becomes eligible 12-01..04; the perf X1/X4 purge is due 12-11.
- HQ was asked to decide on the idle Owls s1s2-s2throttle timer.
- Pending with the owner: C1 scope and the external expected-size prior.

**2026-11-30: 1M-ENGINE lead set up and IDLE.**
- Owner memo, relayed by HQ.
- Lead thread: thread:delegated-task:command%3Amcp%3A74240b45-c203-4180-9b7b-9034f7238385%3Adelegate-task%3A98fa3909-af45-49c5-9e60-368bad9fda4f.
- Readiness note: _local/engineering/reports/P1M_1M/LEAD_READY.md.
- The lead acts ONLY on the owner's "go all in", relayed by HQ.
- Its first deliverable is the test-design proposal:
  - S1 DGP adapted to n=500, p=1M;
  - SNR ladder, easiest first, 1 seed per case;
  - NOTS cost quote;
  - success rule: MPM exact support.
- The proposal goes to council before any compute.
- The later 2 SNR × 20 seeds stage needs separate owner approval.
- **Owner rule (2026-11-30):** every 1M fit (ladder and 20-seed) runs on NOTS, never on Owls. Owls only stages/verifies data and holds copies.
- HQ's Fable advisor is answering the lead's 5 open questions; relay the answers to the lead, which stays idle until "go all in".
- **GO ALL IN (owner, 2026-11-30T21:27:19Z = T_go).** The 1M lead is ACTIVE.
  - HQ waived the full council: proposal → Fable adviser (CW, claudeAgent) reviews once → manager → HQ approves on receipt.
  - Then: rehearsal at 5000/1e5 plus the permuted copy → SNR 3 one seed → gated ladder 2/1.5/1.
  - F2 frozen. Cap 3,000 billed, ~700 per-fit kill. NOTS only.
  - Mandatory timing and per-fit report; milestone lines forwarded to HQ.
- **2026-11-30 ~22Z: HYGIENE lead spawned early**, thread thread:delegated-task:command%3Amcp%3Ae8076152-163c-423a-a13d-7043561278c8%3Adelegate-task%3A9c06a0d0-8b53-4779-abb8-83076b958ff7.
  - Job #1 is NOTS home ≤ 7 GiB: stale tooling only; the session/transcript stores under ~/.codex, ~/.t3 and ~/.claude* are OFF LIMITS (no listing, du -s only).
  - Job #2 is the PROTOCOL.md fix; job #3 is OPEN_ITEMS 1/2/4/5 through the 12-11 purge.
  - The 12-01 reminder c28b7f41 is deleted.
- **1M queue ruling:** -p commons,long; scavenge only for R0/R1 with --requeue; 6-h no-start alert to HQ.
- **HQ standing rule (2026-11-30), NOTS and Owls home:**
  - Keep the live T3 runtime, the newest 2, and any launcher-named runtime; prune the rest after an unused re-check. Same for VS Code server builds.
  - Session stores are off limits.
  - Items that strictly fit the rule are pre-approved for HYGIENE; anything else needs manager approval.
  - Alert HQ if NOTS home goes above 9,500M.
  - Job #1 closed at 8,264M (T3 auto-installs ~517M nightlies).

- 2026-11-30 HQ ruling (1M): rehearsal done (R1c shuffled 1e5 = same MPM, truths in 4 blocks, T 24 vs 7, +14% core-h). HQ ordered a SHUFFLED 1M SNR 3 fit queued right after the index-order fit; the shuffled fit is THE stated 1M length (headline, and the source of Writing's values); the index-order fit is a footnote; both use the same timing definitions. The 6-h island-start alert applies to each fit.
- 2026-12-01 manager rulings (sent to HQ, overridable): the shuffled SNR 3 fit gates SNR 2 (MPM exact; if the two fits disagree on exactness, stop and report); SNR 2/1.5/1 run shuffled only, one fit per rung, seed 20261130; caps unchanged (3,000 total, ~700/fit, used+700 check).
- 2026-12-01 SNR 3 DONE (SNR3_REPORT.md): both fits exact; stated 1M length ≈ 3 h, ≈ 500 billed (shuffled 3.11 h / 496; index 2.82 h / 404); ≈ 990 of 3,000 used; SNR 2 (shuffled, cell 902) started; SNR 1 only if SNR 2 + 1.5 ≤ ~1,310.
- 2026-12-01 HQ gate ruling (1M, from SNR 2 on): a rung is clean only if all stages COMPLETED + no kill + data card PASS AND (checks_passed_final true OR each failed check explained in a LOWESS_CHECK-style file: per-stage values, effect on selection/π̂/PIPs). Applied to SNR 2 before SNR 1.5. HQ wants no reply beyond the SNR 2 report.
- 2026-12-01 1M LADDER DONE (LADDER_RESULTS.md; code bdddcb3c): shuffled SNR 3/2/1.5 exact, SNR 1 fails (statistical, ΔF −46.4); 1M fit 2.2–3.1 h, 204–496 billed; 2,002/3,000 used. π(S0) reported by occupancy ≤ bound (manager rule). Asked HQ: SNR 1.25 (recommended no) and close the 1M lead on HQ's word.
- 2026-12-01 HQ: ladder accepted; no SNR 1.25; 1M lead closed/settled; multi-seed phase NOT approved (owner only; plan no compute); .bin files stay on NOTS scratch until purge; nothing else to run.
- 2026-12-01 THM5 routing (HQ): Theory manager thread = mcp:launch:9b7e3aec8c798b6db80b42cfd9a4c8a8235538d4ae909a408a45a6c955c7b3b9 (Owls env). THM5_DIAG_E1E2.md + summary go directly to Theory, with a one-line copy to HQ; E3/E4/in-round cost quotes go to HQ only (owner decides); the label-fix report goes to HQ. Leads active: LABEL-FIX, THM5-DIAG.
- 2026-12-01 THM5-DIAG delivered (THM5_DIAG_E1E2.md to Theory; THM5_DIAG_HELD_QUOTES.md to HQ only); lead closed. LABEL-FIX closed under ruling (C) (DGP_NOTE.json sidecars). Pending owner: E3/E4/item-7 re-runs; 1M scratch inputs purge ~2026-12-14 (after that +49 billed per dataset); driver work 1 d (v3) / 3–5 d (1M engine).
- 2026-12-01 OWNER PAUSE (via HQ): start nothing new; nothing on NOTS/Owls; HYGIENE scheduled passes 94beac66 (12-02) and 95114355 (12-11) DISABLED until HQ's word (re-enable them, or re-arm with new dates, on resume); never clean the 1M inputs on NOTS scratch early (natural purge ~12-14).
```
