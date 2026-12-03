# SMC-PERF committee v6 brief (lead, 2026-11-28). Round 3 of 3 (FINAL)

You are one of three independent, FRESH reviewers: Opus 5.5, Sol 6.2 and Gemini 4 Neon. You review draft 6 of the joint plan by Designer A (Fable) and Designer B (Astra) for improving SMC-BVS v3.1.1 on the S1/S2 benchmark. Do not coordinate with the other reviewers. You report to the SMC-PERF LEAD.

## Read (all under /home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/)
**The object under review**
- `JOINT_PLAN_draft6.md` (a read-only copy of JOINT_PLAN.md), draft 6, signed by B. The sha256 is given in your task.
- `JOINT_PLAN_draft5.md` is the previous version.

**What draft 6 had to fix**
- `committee/v5/{opus,sol,neon}.md`: the round-2 reviews, scored Opus 8, Sol 7 (2 BLOCKERS), Neon 9.
- `committee/v5/REQUIRED_v6.md`: the lead’s consolidation (round 1: committee/v4/ and REQUIRED_v5.md).
- `committee/v4/RESPONSE.md`, section "Committee v5": the designers’ disposition of every v5 item.

**Locked pre-declared rules.** Each was hashed before any relevant outcome was seen, and none may change:
- `experiments/X2/X2_RULE_v5.md` + `X2_RULE_v5_LOCK.md`;
- `experiments/X4/X4_SPEC_v5.md`.
- Check the hashes against `LEAD_STATE.md`. Judge whether the rules are sound. If you find a flaw, say so as a required change; the lead then decides between a declared deviation and a note in the memo.

**Background**
- `PROJECT_BRIEF.md`: the goal, the rules, the **Owner direction** (binding: no tailoring to S1/S2; MATERIAL gains only; "none beyond option 1" must be argued), the owner framing and the theory cost map.
- Evidence as needed:
  - `designer_A/`, `designer_B/` (MATERIAL.md, Q2_SLAB.md, evidence_fix/);
  - `experiments/` (Q1_cause_check, S1_asi_gap, E0_subset_enum, X1/STATUS.md and the scoreboards);
  - `../theory_checks/P1.md` and `P2.md`.

## Owner framing (verbatim)
- "Expected gains are modest. Most of S2 is adversarial for every method, so don't chase the impossible cells (S1 SNR ≤ 1, S2 ν ≤ 2.07)."
- "The goal is to push our performance where improvement is feasible, so that we are on top or close to the top. Perfect performance is not the goal."
- "'Keep v3.1.1 as is' is a valid and acceptable outcome if no option gives a clear gain at low complexity and low theory cost."
- "Favour simple, principled changes over clever ones. Stop digging once the answer is clear."

## What to judge
1. Were the round-2 required changes (above all Sol’s two BLOCKERS) resolved? Is each rejection in RESPONSE.md justified?
2. Limiting factor and option ranking:
   - Is the evidence right?
   - Is "nothing material beyond option 1" argued, not assumed? This includes the Q2 slab/g answer: FLS g = max(n, p²), hyper-g, hyper-g/n, Zellner–Siow, published g = c·n.
3. Do the experiments DECIDE?
   - pre-declared and locked rules;
   - fresh, disjoint seeds;
   - honest operating characteristics;
   - no forking paths;
   - both suites, with the cross-suite rule written out.
4. The 269 fits (class (b), fix E): are code and text consistent, and is anything overclaimed?
5. Statistical validity, and the scope of every claim the memo would make.

## Bar
- Score ≥ 8 means "run as planned, with at most minor fixes".
- The plan passes only with ≥ 8 from EACH reviewer and no open BLOCKER.
- Mark each required change **BLOCKER** or **non-blocking**. The designers may decline a non-blocking nitpick with a one-line reason.
- This is round 3 of 3, the LAST. After it, the lead escalates any unresolved disagreement to the manager. Be precise about what, if anything, still blocks.

## Output
Write `committee/v6/<your-name>.md` (`opus.md`, `sol.md` or `neon.md`), at most about 2 pages:
- **Score: X/10.**
- **Round-2 items:** resolved / partly / not, one line each, for the items that matter.
- **Accept:** one line each.
- **Required changes:** numbered and tagged BLOCKER or non-blocking. Each gives the location in the plan, the change, and the evidence (file and number).
- **Suggestions:** optional.
- **Verdict:** one line.

## Rules
- Read-only: edit nothing except your own output file.
- No new fits, no NOTS, no Slurm, no git.
- Light Owls analysis of existing files is OK: under 30 CPU-min, with `nice -n 19`.
- Codex reviewers: never delete any file. Put scratch in `/home/fb31/BVS-wt/P1M/.rc_tmp/`.
- When done, send ONE line to the lead thread with t3_thread_send, mode queue:
  `thread:delegated-task:command%3Amcp%3Aefc5882b-58bc-4d89-a44f-32c79203886e%3Adelegate-task%3Acaf10b01-a398-4390-9b28-a8ceac368d6e`
  The line gives: score, number of blockers, top 3 required changes.
- End your turn with the same ≤ 5 lines.

## Executed results (new since draft 5). Judge the reporting, not just the plan
- **X2:** read with the official reader. See `experiments/X2/X2_READER_LOCK.md`, `VERIFY_26.md` and `X2_RESULT_v5_fresh.txt`. Decision: no rule passes, keep v3.1.1.
  - Check that the read follows the locked rule.
  - Check that the plan and memo wording is the pre-declared wording.
- **X4 interim:** `experiments/X4/INTERIM_CSa.md`. The stop did not fire.
  - X4 is still running: X4a CS(c), X3 CS(b), X4d.
  - Check that the Execution record declares every deviation honestly.
- Do not request new fits. The question is whether the plan, its execution record and its claims are sound.
