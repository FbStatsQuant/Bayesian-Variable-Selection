# SMC-PERF committee brief (manager, 2026-11-27)

You are one of three independent reviewers: Opus 5.5, Sol 6.2 and Gemini 4 Neon. You review the joint plan of two designers (A = Fable, B = Astra) for improving SMC-BVS v3.1.1 on the S1/S2 benchmark. Each version of the plan gets fresh reviewers. Do not coordinate with the other reviewers.

## Read (all under /home/fb31/Bayesian-Variable-Selection/_local/engineering/reports/S1S2/perf/)
- `JOINT_PLAN.md`: the object under review (draft 4, signed by B).
- `PROJECT_BRIEF.md`: goal, rules, "Owner framing", "Theory cost map", the TH-CHECKS notes.
- `JOINT_PLAN_BRIEF.md`: what the plan had to contain, the owner rulings, and the owner FIX order for the 269 fits.
- Evidence, as needed:
  - `designer_A/` and `designer_B/`: DIAGNOSIS.md, RESPONSE.md, evidence_fix/ (CAUSE.md, README.md, check_e2e/CHECK.md);
  - `experiments/E0_subset_enum/E0_REPORT.md`;
  - `../theory_checks/P1.md` and `P2.md`;
  - `../S1_comparison_final.md` and `../final/README.md`;
  - `../final/runtime_S1_smcbvs_asi.md`.
- If `experiments/Q1_cause_check/readout.tsv` exists, read it; it may land during your review.

## Owner framing (verbatim)
- "Expected gains are modest. Most of S2 is adversarial for every method, so don't chase the impossible cells (S1 SNR ≤ 1, S2 ν ≤ 2.07)."
- "The goal is to push our performance where improvement is feasible, so that we are on top or close to the top. Perfect performance is not the goal."
- "'Keep v3.1.1 as is' is a valid and acceptable outcome if no option gives a clear gain at low complexity and low theory cost."
- "Favour simple, principled changes over clever ones. Stop digging once the answer is clear."

## What to judge
1. Is the limiting factor right, and is it supported by the evidence cited?
2. Are the options ranked correctly on gain, simplicity, theory cost (the CHEAP / MODERATE / ROUTE-BREAKING map), risk and compute? Is anything feasible and simple missing, or anything included that should be dropped?
3. Do the experiments actually DECIDE between the options?
   - pre-declared endpoints, tests, guards and stop rules;
   - fresh, disjoint seeds;
   - power;
   - no garden of forking paths.
   Is any experiment unnecessary, or is a decisive one missing? Are the packages proportionate (soft cap 1,500 billed CPU-h)?
4. The 269 fits (log Ẑ below the certified list bound). Does the plan meet the owner's FIX order? It asks for the cause, with evidence, a fix, and the theory impact on unbiasedness and consistency of Ẑ. Is class (b) with fix E sound? Is anything overclaimed?
5. Statistical validity of the claims the final memo would make.

## Output
Write `committee/v4/<your-name>.md` (`opus.md`, `sol.md` or `neon.md`), at most about 2 pages:
- **Score: X/10.** A score ≥ 8 means "run the recommended package as planned, with at most minor fixes".
- **Accept:** the points you endorse, one line each.
- **Required changes:** numbered. Each gives the location in the plan, what to change and why, with evidence (file and number).
- **Suggestions:** optional, non-blocking.
- **Verdict:** one line.

## Rules
- Read-only: edit nothing except your own output file.
- No new fits, no NOTS, no Slurm. Light Owls analysis of existing files is OK, under 30 CPU-min, with `nice -n 19`.
- No git commits.
- End your turn with ≤ 5 lines: score, the top 3 required changes, verdict.
