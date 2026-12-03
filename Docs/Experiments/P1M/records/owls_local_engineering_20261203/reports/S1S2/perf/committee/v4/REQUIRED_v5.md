# Draft 5: changes required by committee v4 (lead's consolidation, 2026-11-27)

Committee v4 scored Opus 7, Sol 7 and Neon 8. The bar is ≥ 8 from every reviewer, so a draft 5 is needed. Sources: `committee/v4/{opus,sol,neon}.md`. Read all three in full; this file only groups their points and records the lead's rulings on the points where they disagree.

**Process**
- A edits `JOINT_PLAN.md` into draft 5. Copy draft 4 to `JOINT_PLAN_draft4.md` first, and do not edit that copy.
- B owns item E, reviews draft 5 and signs it.
- Both write `committee/v4/RESPONSE.md`: for every numbered required change from each reviewer, give accepted / partly / rejected, and a one-line reason with evidence.
- Fresh reviewers then review draft 5 (`committee/v5/`).
- Keep the plan at its current length or shorter. Move detail to appendices or to your own folders.

## BLINDING: freeze X2 before any fresh outcome is seen (Sol 1)
X1 a+b records are landing now.
- Neither designer opens any `perf_runs/X1` record, or any scoreboard, until the X2 decision rule of draft 5 is frozen.
- To freeze it, write `experiments/X2/X2_RULE_v5.md`, which is the complete decision rule, and tell the lead. The lead records its sha256 before the X1 scoreboard goes to the designers.
- Target: within about 90 minutes. The lead will send SCOREBOARD lines to HQ in the meantime, but not to you.

## A. X2 decision rule (Opus 1, 2, 9; Sol 1, 2; Neon 4). Highest priority
1. **Report operating characteristics, not p-values at expected counts.** Give simulated power and decision probabilities under the FINAL gates, for the minimum and recommended packages: P(R2), P(R1), P(R0 kept), P(neither passes).
   - Reviewer figures to reproduce or correct: Opus, R1 0.75 and R2 0.89 before the guards. Neon, recommended package R2 85.7 / R0 14.1 / R1 0.1 %. Sol, with all gates 6 % / 86 %, neither 14 %.
   - Add a winner's-curse note: the archived gains may shrink on fresh seeds.
2. **R1 is not recommendable without tranche c.** G2 at ν = 3.52 is expected to FAIL for R1 (+0.156 on the diagnosis seeds; the coded dry run FAILs it). Tranche c is running, so make it part of the decision package. State that R2 is the expected outcome.
3. **Test calibration (Sol 2).** Either adopt a test stratified by cell for the equal-weight average over the 12 ν = 6 cells, keeping Holm, or justify the pooled exact McNemar against heterogeneous cell effects. A-15 shows R1 W/L at 20/0 in S2_080 and 1/4 in S2_030.
4. **Cross-suite adoption rule, written out (Sol 1; Opus tuning audit).** State exactly what "holds on BOTH suites" means:
   - material gain on S2 plus demonstrated non-inferiority on S1;
   - with a pre-frozen materiality threshold and a loss margin for each suite;
   - justified as practical indifference zones, and labelled as test thresholds chosen after the diagnosis effects were known, not as method constants.
   The tie-break must include both suites' Hamming, not S2 alone.
5. **S1 resolution (Opus 9; Sol 1).** 80 strong-S1 fits hold about 0.4 expected discordant pairs, so G1 is a tripwire and not a test. Either:
   - adopt Opus's slice: S1 p = 500 at SNR 2–3, reps 161–200, 160 fits, about 12 billed; plus S1 p = 500 at SNR ≤ 1, reps 141–160, 80 fits, about 6 billed, as a Hamming harm guard only. Pre-declare "holds on S1" as G1 + G2 on those fits.
   - or argue explicitly why the 1,600 archived S1 fits (R2: 1 win, 0 losses) carry the S1 side.
   The lead leans towards adopting the slice. It is new compute, so the lead asks HQ for it once draft 5 specifies it.
6. **Small items.**
   - Define how an NA `mpm_list` is counted. The engine returns NA when the list is flagged.
   - Pre-declare the memo wording if no rule passes: "not shown at this power", not "no effect".
   - Freeze the ambiguities in `X2_RESULT.md:134–138`: the tie-break excludes tranche d, and the 95 % bootstrap CI is the percentile interval.
   - Update `experiments/X2/x2_analysis.R` to the frozen rule. A owns this; the lead can assign a helper.

## B. Argue "nothing material beyond option 1" (Opus 7, 8; Neon 1; Sol accepts B's MATERIAL.md)
1. Write both `designer_A/MATERIAL.md` (A) and `designer_B/MATERIAL.md` (B, done) into §1/§2/§8 as one argument.
2. Add Opus's decomposition of the remaining failures by d = F(S0) − F(HPM) in the feasible cells (S2 ν = 6 by beta-type, ν = 3.52, strong S1), and the opposite-direction argument for the near-ties: S2 under-selects and S1 over-selects, so no monotone change in the per-variable price helps both.
3. Go through the six spec slots one by one:
   - size prior, including **Bernoulli(2/p) and Bernoulli(5/p), which beat BB(1,p) on exact in BOTH suites in A's own screen** (06_screen_summary.txt:259–287, screen_fresh_101_140.tsv). Reject them on stated grounds (hand-set m, false-positive inflation of 2.7× to 6.8×, theory-map class) or keep them; do not leave them out;
   - the mixture-of-g family: hyper-g, hyper-g/n and Zellner–Siow, which were screened;
   - the σ² prior, IG(0.01, 0.01) (P2 E6);
   - the unit ridge;
   - truncation, which never binds (P2 E5).
4. State what option 1 is worth: S2 ν = 6 goes from 523 to 576/577 of 1,200; S1 gains nothing material (759 against ASI's 773 remains).

## C. §4 cause wording (Opus 3, 4; Sol 3; Neon 2)
1. Report both of A's bounds side by side: PIP difference ≥ 0.5 in 59 fits; D50 > 0.5 in 2 of 269.
2. Replace "finite-N underestimate" with "estimator property: pre-asymptotic missed mass, not reduced by 4× N (median gap 2.32 → 2.47; worst fit 13.165 / 13.163 / 13.163)". Keep class (b), and say why fix E still meets the manager's rule "if (a), fix the engine".
3. Insert the final Q1 readout. The result is intermediate:
   - u = 0.81–1.00 in 6 of 6;
   - the contrasts are 0.447 and 0.627;
   - absent mass is > 0.5 in only 2 of 6;
   - the HPM is in the inherited list in 8 of 8 (w_calib_list 0.982–1.000).
   Separate mode discovery (the ledger, 1 miss in 13,600) from final-particle occupancy.
4. Sol's wording points:
   - scope the bias and coverage formulas to the uninterrupted run given the frozen calibration;
   - write "best stored model";
   - describe 0.44 nat as the contrast between two full targets;
   - say the effect of g alone is unmeasured;
   - cite T12 and T31(i) instead of `prop:unbiased`.

## D. Fix E: code and text must match (Sol 3; Neon 3). Owner: B
- Either drop the reported-lower-limit claim from §2, §4 and §9, or implement `log_Z_lower95_report = max(log_Z_lower95, log_Z_list)` in `designer_B/evidence_fix/core/v3_run.R` and re-run X5a and X5b. X5b runs on Owls with 2 fits, 0.34 CPU-h, within your limit.
- Add the `log_Z_report*` fields to `V3_ESTIMATE_FIELDS`.
- Report what was done in `evidence_fix/README.md`.

## E. Fix M / X6 / G-M (all three reviewers). LEAD RULING
- **Remove M, X6a, X6b and gate G-M from draft 5's plan and packages.** Move them to a short appendix, "Deferred: list-informed kernel".
- Keep these as DESCRIPTIVE readouts on the fresh X1 exports, with no gate and no decision: the top-50 u, the whole-list u, absent mass, `raw_gap > 0`, and the particle share on the HPM.
- If the fresh data show broad form (a), M returns as its own plan version, with:
  - a re-seeded v3.1.1 control;
  - an outcome-independent dual-suite test (S2 n = 100 ν = 6 plus strong S1);
  - normalised proposal densities;
  - the theory notes T11(iii) and T09 (Neon 6).
- Reasons: Opus asks for removal, Neon blocks, and Sol calls it a mechanism study. Q1 is intermediate. The owner said to "stop digging".

## F. C1: X3/X4 (Opus 5, 10; Sol 4; Neon 5). Full package only; X4 is ON HOLD until draft 5 passes
1. Retarget X3 to the C1-changed fits, at about the same 46 billed: a re-seeded baseline on the same fits (`tier_baseline == 1 & tier_C1 == 0`). Express criteria 2 and 3 relative to the baseline-vs-baseline discordance measured on those same fits.
2. Use the exact changed set. The X1 harness now exports `triggers_by_tier` for all tranches (`experiments/X1/STATUS.md` §1, step 1), and c/d also keep `top_store`.
3. Fix the tranche-a stop rule: about 48 changed fits means one net loss halts X4. Use a real futility bound.
4. Match node types (NOTS Platinum 8468 vs Gold 6230) for criterion 5 and X4d. State the S1 limit: about 1.8 expected C1-changed S1 fits in tranche a. Optionally add 2 S1 p = 5000 SNR-1 fits to X4d.
5. Give the low-signal guard pass/fail tolerances.
6. Give a suite-independent reason for C1: exactness of the final run does not depend on whether the calibration grid converged, so an unconverged grid alone is a quality warning, not a validity failure. If the fallback trigger "1 nat" is ever used, it must come from the existing flag convention.

## G. Claims (Neon 7; Opus suggestion)
- No fresh-seed ranking claims against BAS / SuSiE / lasso / SCAD.
- ASI_fresh covers only S1 p = 500 SNR 2–3, reps 141–160.
- Bound the fresh strong-S1 claims to p = 500.
- Cite that ASI is not in the "first at S2 ν = 6" comparison, with the interim 130 / 113 / 98.

## Non-blocking (adopt if cheap)
- G1 is a tripwire.
- §4.6: the bootstrap of a ratio is descriptive only.
- Fix E "becomes the list lower bound", not "Z".
- Put the X4 "changed" definition in the plan.
- Neon: `hpm_provenance` is not in the harness. It will not be added mid-run.
