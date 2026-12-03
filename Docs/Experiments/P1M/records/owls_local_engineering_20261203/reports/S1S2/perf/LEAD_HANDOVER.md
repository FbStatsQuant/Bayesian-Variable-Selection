# SMC-PERF: hand-over to the task lead (Eng v2 manager, 2026-11-27 ~17:50Z)

You are the **LEAD for SMC-PERF**. You own it end to end. You report to the Eng v2 manager, who is HQ's single point of contact. You may spawn your own helpers (Sonnet/Haiku 5.5 on Claude Work `claudeAgent`; Neon overflow `antigravity` / `gemini-4-neon`, `thought_level` high), at effort ≤ high, never xhigh or max. You close with a final report when the memo is delivered.

## Goal and deliverable
Read `PROJECT_BRIEF.md`, all of it: goal, rules, Owner framing, Theory cost map, TH-CHECKS, and the **Owner direction** (no tailoring to S1/S2; MATERIAL gains only; "none beyond option 1" must be argued).

The deliverable is the decision memo in this folder:
- (a) the limiting factor;
- (b) the ranked options, with spec blocks, gain, evidence, cost, theory impact and risk;
- (c) the recommendation;
- (d) the committee scores and the accepted and rejected points.

## Inherited rules (binding)
**Budget and slots**
- ≤ 100 concurrently running NOTS slots for SMC-PERF.
- Soft cap 1,500 billed CPU-h (billed = 2 × core-h).
- Stop and report if any arm's billed cost exceeds its estimate by > 25%.
- HQ approved the minimum, recommended and FULL packages (cumulative ≲ 560 billed) plus fresh-seed ASI on S1 p=500 (80 fits, ~51 billed). Anything beyond that goes through the manager to HQ first.
- No 100-seed campaign without owner sign-off.
- Launch order: X1 a+b, then c, then X4/d.

**Seeds and engines**
- Final claims on FRESH seeds only (X1 uses reps 141–160; reps 101–140 are already used).
- The frozen v3.1.1 (`ext/smcbvs_core@7100bb3b`) and the SMC_BVS_v3 deploy (NOTS ~/projects), plus /projects/ml75, are NEVER touched.
- Engine changes go only on separate copies, verified first.

**Machines**
- NOTS paths only under `/home/fb31/SMC-BVS/_local/engineering/` and `/scratch/fb31/SMC-BVS/`.
- Partitions commons/long/scavenge/debug; never ea14.
- NOTS etiquette: ControlMaster, one stream, nice/ionice, no heavy du. Never `ssh owls` (you are on Owls).
- S2 ASI (campaign-ops lead) keeps its share of NOTS. MaxSubmitPU 5000 is shared, so don't pre-queue more than needed.

**Repo and scope**
- PUBLIC repo: no data, outputs, logs or secrets in git. **Only the manager commits.** Write LOG entries as text in your report and the manager commits them.
- SMC scope only. Never touch other projects, their jobs, ~/.ssh or credentials.

**Reporting**
- Every pilot result goes as a **SCOREBOARD** line to the manager the moment it lands: candidate vs frozen v3.1.1 on the same fresh seeds; exact counts S1 SNR≥2 and S2 ν≥3.52 separately; mean Hamming; median/q90 wall at p=5000; billed CPU-h; the S1 gap to ASI (same-seed once ASI_fresh lands).
- About every 3 h, a **progress line** to the manager: what moved, or "STALLED: reason — doing: action".
- The manager forwards both to HQ unedited. Send them to the manager's thread `mcp:launch:81cb86a5dee3bab7b1224fda192e57da97f15ffbd65a7b15c351bf4bb92291c0` (t3_thread_send, mode queue).

**Designers and workers**
- Keep BOTH designers alive and working through the committee round and the pilot results; when one finishes a step, give it the next.
- Re-arm any worker killed by a usage limit at once. Neon is the overflow for workers; designers stay Fable and Astra, with no third designer.

## Threads you take over
All thread ids are `thread:delegated-task:command%3Amcp%3A<prefix>%3Adelegate-task%3A<id>`.

| role | model | prefix | id | state |
|---|---|---|---|---|
| Designer A | Fable 5.2, claudeAgent | 84bf973b-8fcf-45ea-857a-58af464d7d3a | e22831fb-b714-4b96-967b-d8d42421606f | RUNNING. The OWNER DIRECTION + MATERIAL.md message FAILED to deliver (session error); re-send it (text below). |
| Designer B | Astra 6.2, codex | 84bf973b-8fcf-45ea-857a-58af464d7d3a | 8e9363c6-1492-489e-bb24-0adb99961dda | Working on designer_B/MATERIAL.md (owner direction delivered). |
| X1/X4 pilot worker | Sonnet 5.5 | a737611a-3c52-4916-b328-c85c83d0e9b3 | 96cb14d2-c150-43ba-9dbf-be1da5352ead | NOTS: deploying, then X1 a+b, then ASI_fresh, then c, then d + X4. Keeps `.top_store` for c/d/X4. Writes `experiments/X1/STATUS.md`; records go to `_local/engineering/perf_runs/{X1,X4,ASI_fresh}/`. |
| Neon-1, scoreboard | Neon | a737611a-3c52-4916-b328-c85c83d0e9b3 | 2d74e047-da29-4b4e-a916-1eb427ffdf35 | DONE: `scoreboard/scoreboard.R` (TEST.md PASS). |
| Neon-2, X2/X5c | Neon | a737611a-3c52-4916-b328-c85c83d0e9b3 | 63560065-9758-411a-bcdd-abfdb7ef863a | DONE: `experiments/X2/x2_analysis.R`, `x5c_evidence.R` (TEST.md). |
| Neon-3, tranche c + C1 copy | Neon | a737611a-3c52-4916-b328-c85c83d0e9b3 | 198a0da1-dd4a-482c-945e-ca9ab2464aec | RUNNING: `experiments/X1/tranche_c/`, `_local/engineering/perf_engine_c1/` (VERIFY.md PASS/FAIL line); X4 waits on it. |
| Neon-4, S1 gap to ASI | Neon | a737611a-3c52-4916-b328-c85c83d0e9b3 | 3b26e6bc-e25d-48db-a310-984374fe5f36 | DONE: `experiments/S1_asi_gap/REPORT.md`. |
| Committee, Opus | Opus 5.5, claudeAgent_claude_third | a737611a-3c52-4916-b328-c85c83d0e9b3 | c8a53c13-71df-45c2-9949-c515e06b89b2 | reviewing draft 4 → `committee/v4/opus.md` (owner direction delivered) |
| Committee, Sol | gpt-6.2-sol, codex | a737611a-3c52-4916-b328-c85c83d0e9b3 | 5ab2ff60-379a-4d4c-b005-767dd201a4a4 | → `committee/v4/sol.md` |
| Committee, Neon | Neon | a737611a-3c52-4916-b328-c85c83d0e9b3 | fc9b311f-2d18-4ef2-8f46-4dcf7880ae45 | → `committee/v4/neon.md` |

Committee rules:
- FRESH reviewer threads per plan version; brief in `committee/BRIEF.md`.
- A score ≥ 8 means "run as planned".
- Settle the committee result into the memo's section (d).

## State at hand-over
**Joint plan:** `JOINT_PLAN.md` draft 4. B signed, with a condition: X6b needs pre-declared decision and stop rules and an independent baseline.
- Ranked: (1) HPM / list-PIP MPM; (2) keep v3.1.1; (3) C1 (compute).
- 269 low-Ẑ fits: class (b); fix E reports max(log Ẑ, list bound), raw kept. Replay PASS; e2e PASS (`designer_B/evidence_fix/check_e2e/`).
- Fix M and X6 are in no package.

**Q1** (same-seed cause check, 8 fits, done 17:12Z; `experiments/Q1_cause_check/readout.tsv`). All 8 reproduce the stored gaps.
- In the 6 "differ" fits, u is 0.81–1.00 (6/6 ≥ 0.5).
- In the 2 "agree" contrasts, u is 0.45 and 0.63, i.e. NOT < 0.2.
- By A's declared rule this is "in between": no plan change, and gate G-M on X1 decides.
- Note for the designers and the committee: particles under-weight list mass broadly, even in the contrasts. In 2 tier-1 fits the HPM is held by 0% of the particles, and the HPM was in the inherited calibration list in 8/8.

**S1 gap to ASI** (Neon-4, archived reps 1–100; already forwarded to HQ by the manager):
- Of the 15 exact losses: R=4, S=0, P=11. All are S0+1 noise variable, driven by the g=n slab's weaker Occam penalty vs ASI's V=9I (net +0.44 nat).
- Hamming 200: R=19, S=0, P=181. The low-SNR misses are driven by BB(1,p) vs h=10/p.
- Option 1: HPM closes 4/15 (net +3/1600); mpm_list 1/15.
- Designer A must add the paragraph to JOINT_PLAN.md (asked; A was waiting on this report).

**HQ context:** interim S2 with ASI (reps 1–25): SMC 154, BAS 142, ASI 127 of 3,000; at ν=6, 130/113/98 of 300.

**TH-CHECKS:**
- P1 and P2 are done (`../theory_checks/`). The list-view E3/E5 went to HQ and Theory.
- Particle-level E3/E5 follow-up: from X1's exported `final_models` / `max_size_visited` / `pip_r` (export copy `perf_engine/`, VERIFY.md 30/30). Deliver one line to HQ (via the manager) and to Theory: thread `mcp:launch:9b7e3aec8c798b6db80b42cfd9a4c8a8235538d4ae909a408a45a6c955c7b3b9`, environment `b18966a3-98dd-4510-a488-d5dfb1650daa`.
- E7 is dropped; E8 is not authorized.

## Committee v4 results (all three DONE at hand-over, ~17:55Z)
Committee v4 scored **Opus 7, Sol 7, Neon 8**. The threshold is ≥ 8 to run as planned, so a v5 revision is needed. Files: `committee/v4/{opus,sol,neon}.md`.

Points they agree on:
- **Fix E.** The code and the text do not match: `log_Z_lower95` is still raw, and `log_Z_report*` is missing from `V3_ESTIMATE_FIELDS`. Reconcile them (Sol, Neon).
- **X2.** Lock the rule using SIMULATED power: R2 ~0.86–0.89, R1 ~0.75 (Opus) or ~0 (Neon), R0 0.14. Report the probability of passing all guards. R1 already fails the ν=3.52 Hamming guard on the diagnosis seeds, so R1 must not be recommendable without tranche c (Opus, Sol).
- **§4 cause wording.** Keep class (b), but report both of A's bounds (2/269 vs 59/269 above 0.5). Four times the particles leaves the median gap unchanged, so reword "finite-N". Qualify the particle-cause claims with the Q1 readout (all three).
- **X3/X4.** X3 has about 14 expected C1-changed fits and is compared against an all-60 baseline. Re-target it to the fits C1 changes (`tier_C1 == 0`), with a matched noise baseline and NOTS node-type matching. Fix tranche a's stop rule, which halts on a single net loss (Opus, Neon).
- **M and X6.** Drop them from this version or fix them: add a re-seeded baseline, an outcome-independent stratum, and `raw_gap > 0` in G-M (all three).

Verdicts:
- Opus: the minimum package plus tranche c.
- Sol: the recommended package, once X2 is locked and E reconciled.
- Neon: the recommended package (X1 a–c, X2, X5); hold X3/X4/X6.

Note: HQ has ALREADY approved the full package, and X1 a+b is running. **Your call:** have the designers produce v5 (fresh committee threads), and decide whether to hold c/X4/d until v5 scores ≥ 8. Tell the manager either way, and the manager will tell HQ.

## Message to re-send to Designer A (it failed)
Owner direction, verbatim (PROJECT_BRIEF "Owner direction"). Then:
- (1) the S1-ASI paragraph in JOINT_PLAN.md from `experiments/S1_asi_gap/REPORT.md`;
- (2) `designer_A/MATERIAL.md`: for g=c·n, BB(1,p^u) u≥1, new π-invariant kernels and selection rules beyond option 1, give:
  - the principled suite-independent case;
  - the expected gain from existing evidence, split S1/S2;
  - whether it is material;
  - a pre-declared fresh-seed arm on both suites with its cost, if worth testing.
  B does the same independently; they then reconcile in §2.
- (3) the Q1 final readout (above);
- (4) read the scoreboards as they land.
