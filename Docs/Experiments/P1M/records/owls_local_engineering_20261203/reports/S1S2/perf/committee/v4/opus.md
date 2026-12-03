# Committee review, JOINT_PLAN.md draft 4: Opus 5.5

2026-11-27. Read: JOINT_PLAN, PROJECT_BRIEF, JOINT_PLAN_BRIEF, designer_A/out/15, 17 and 18, designer_B/evidence_fix (README, check_e2e/CHECK.md), experiments/X2 (script and archived dry run), X4_prep, and the v3_list_fields code at tag method-v3.1.1-listpip. Q1 had not landed: `experiments/Q1_cause_check/` held 1 of 8 rds files and no readout.tsv. The analysis below is light: a power simulation of 20,000 draws at the diagnosis rates, and a count of the S2 ASI records for reps 1–25.

**Score: 7/10.** The core is sound and cheap: option 1 decided by X2, plus fix E. The decision rules need a few zero-cost corrections before the result is read. §4 overstates the cause evidence. The C1 criteria would often reject a neutral C1 by noise alone.

## Accept
- Limiting factor. The data and the size-prior price set the limit, not the search: 1 fit in 13,600 has a better known model [A-11]; E0 finds S0 beaten by a proper subset in 200 of 200 contiguous ρ ≥ 0.35 cases.
- The one loss that is ours is the reported model. R0's misses at ν = 6 sit where the particle PIPs and the list disagree (A-18 §4: 42 of 42 R1 wins and 43 of 43 R2 wins come from the 57 flagged fits with PIP difference ≥ 0.5, with 0 losses).
- The ranking. Option 1 is CHEAP and has zero compute; option 0 is a valid fallback; C1 is compute only; every prior or slab lever is rightly rejected (§8).
- One shared fresh arm, reps 141–160, disjoint from 1–140; method seeds paired by fit.
- X2 has a fixed sample, is pre-declared, has Holm over two rules, and its analysis is already coded. The coded dry run on the archive reproduces the §2 table (`experiments/X2/test_archived_abc/X2_RESULT.md`).
- Fix E as a reporting fix:
  - log Z_report = max(log Ẑ, log Z_list) is never farther from Z than the raw point, so consistency carries over.
  - The lower limit max(log 0.05 + log Ẑ, log Z_list) exceeds log Z exactly when the Markov limit does, so its 95% level is unchanged.
  - The raw Ẑ, which stays unbiased, is kept.
  - The replay and the two end-to-end fits suffice for an output-only change. Refusing the 269 refits is correct.
- The 1b theory note is correct. π_T(S0) = π(S0)/π(T) ≥ π(S0), so S0 ∈ T and π(S0|y) > ½ give R2 = S0. The list weights are the exact scores F (v3_list_fields).
- The packages are proportionate: 190 / 294 / ≤ 502 billed, against the 1,500 cap.

## Required changes

1. **§3 X2, decision rule: R1 is already expected to fail a pre-declared guard, so the minimum package must not be able to recommend it.**
   - On the diagnosis seeds, R1 − R0 Hamming at ν = 3.52 is +0.156 (sd 1.19, n = 1,200, SE 0.034) [A-15]. That is 3 SE above the G2 margin of +0.05. The coded dry run marks R1 as **FAIL** on G2c.
   - On 240 fresh fits, R1 passes G2c with probability about 0.08.
   - Under the minimum package (no tranche c), G2c is untested. R1 could then "pass" and be recommended against evidence already in hand. The tie rule also depends on which fits were run (a forking path).
   - Change: no rule is recommended unless tranche c has run (make X1 c part of the decision package, 104 billed). Or state now that R1 is recommended only if G2c is tested and passes.
   - Say plainly that R2 is the expected outcome: P(R2 passes everything) ≈ 0.89.

2. **§3 X2, "Power": the reported figure is a p-value at the expected counts, not power.**
   - Simulated at the diagnosis discordance rates (240 fits, Holm 0.05, P2):
     - power for R1 ≈ 0.75 and for R2 ≈ 0.89, before the G2 guards;
     - both figures fall further if the archived gains shrink on fresh seeds (winner's curse).
   - Replace "both clear Holm" with these probabilities.
   - Pre-declare what the memo says if no rule passes. The outcome then means "not shown at this power", not "no effect".
   - Also say how an NA `mpm_list` is counted. The engine returns NA when the list is flagged (v3_list_fields), and the plan defines only terminal failures.

3. **§4 item 3 and §1, overclaim on form (a).**
   - "In the 59 fits at least half of the list's mass lies where the particles are not" is not established.
   - The PIP difference uses the engine's PIP estimator. As B notes, that estimator is not the particle frequency marginal, so max_j |Δpip| is not a strict bound on total variation.
   - A's own second bound, D50, puts only **2** of the 269 above 0.5, and 236 at ≤ 0.05 (`designer_A/out/18_evidence_cause.txt`, section (1)). The plan cites only the bound that gives 59.
   - Change: report both bounds side by side. Write "particle and list PIPs disagree by ≥ 0.5 in 59 fits (D50 > 0.5 in 2)". Let Q1 settle the question.

4. **§4 class (b) wording: "finite-N underestimate" understates what the evidence shows.**
   - Four times the particles closes only 63 of 250 tier-0 gaps.
   - The median gap does not shrink from tier 0 to tier 1 (2.32 → 2.47).
   - The worst fit gives the same estimate at three tiers (13.165 / 13.163 / 13.163).
   - An asymptotic O(1/N) bias would fall roughly fourfold. This looks like mass the particle system misses (metastability) that more N does not cure.
   - Keep class (b), since there is no coding error. But call it "an estimator property: pre-asymptotic missed mass, not reduced by 4× N, visible because the list retains models the particles do not weight".
   - Say explicitly why fix E still satisfies the manager's rule "if (a), fix the engine": no coding error, and the engine route M is gated on a measurement.
   - Without this, the memo could tell the owner that the issue fades with N. The data say otherwise.

5. **§3 X3/X4, C1 criteria: a neutral C1 is often rejected by noise.**
   - Criterion 2, (W − L)/changed ≥ −0.02 on about 171 fits, is a point threshold with no test. If seed-level discordance is d = 0.10, a C1 with no effect fails it with probability ≈ 0.20 per rule. The three rules are correlated, and criteria 3–5 come on top.
   - Criterion 3 compares about 15 changed fits among the 60 X3 fits with r0 − 0.10, where SE ≈ 0.12. It decides nothing.
   - Change: re-target X3 at the same cost.
     - Run the reseeded baseline on the C1-changed fits of tranche a (about 50 fits, about 40 billed) instead of reps 141–145 of every ν = 6 setting.
     - Then define criteria 2 and 3 relative to the baseline-vs-baseline discordance measured on those same fits. For example, C1's (L − W) must not exceed the reseeded baseline's |W − L| plus a pre-declared margin.

6. **§3 X6 and §2 fix M: remove them from this plan; Q1 is the only part to keep.**
   - M is unreviewed by B, Theory and HQ. Its recovery value is already captured by option 1: R1 and R2 recover 42–43 of the 59.
   - X6a selects extreme fits with no reseeded v3.1.1 control, so regression to the mean is not separated from an M effect (B's objection, not addressed).
   - X6b has no frozen criteria.
   - Under "stop digging once the answer is clear":
     - keep Q1 (running, 0 billed) as the cause measurement for the memo;
     - delete G-M, X6a and X6b here;
     - if Q1 confirms form (a), bring M back as its own version, with a reseeded control arm.

## Owner direction (2026-11-27): no S1/S2-tailored changes; material gains must be argued

**Tuning audit.** No method constant in options 1, C1 or E is fitted to S1 or S2.
- R1 is the posterior mode among visited models (MAP).
- R2 applies the median-model threshold of ½ (Barbieri–Berger) to PIPs from the exact scores F, renormalised over the engine's store. The store held 40,001 models in S2_080 rep 1.
- The reason behind R2 does not depend on either suite: when the particle system under-weights mass the engine has already scored, the list gives the better PIP estimate. Its gains sit where the particles and the list disagree [A-18], not in any suite-specific structure.
- E has no constant.
- C1 removes a trigger. Its stated reason, though, is campaign compute [A-08], which is suite evidence.
- Two caveats on the selection steps:
  - R2 was preferred over R1 on S2 diagnosis Hamming. That is a choice between two principled rules on diagnosis seeds, and it is allowed only because the fresh test decides.
  - X2's margins (0.02 and 0.05) were set after the diagnosis effects were known. They are test thresholds, not method constants, so this is acceptable, but the plan should say so.
- The rejections in §8 follow the owner's rule: every prior or slab lever helps one suite and hurts the other.

**Is "nothing material beyond option 1" argued?** Partly. §1 and §8 give the pieces: the A-14 price threshold, the E0 subset preference and the A-16 margin. They never decompose the remaining failures in the feasible cells. My count from the stored records (S2, reps 1–100; d = F(S0) − F(HPM) over the failed fits) does that:

| Stratum | Fits | R0 exact | Failures with d ≥ 0 (selection or weighting) | −1 < d < 0 (near-tie) | d ≤ −1 (the posterior prefers another model) |
|---|---|---|---|---|---|
| ν = 6, beta-type 1 (n = 50 / 100) | 600 | 383 | 56 (11 / 45) | 57 | 104 |
| ν = 6, beta-type 2 | 600 | 140 | 17 | 19 | 424, of which 380 at d ≤ −3 |
| ν = 3.52, all | 1,200 | 81 | 14 | 36 | 1,069 |

- Option 1 targets the d ≥ 0 column (73 fits at ν = 6) and recovers 53–54 net.
- What remains is driven by the posterior, by more than 1 nat in 1,597 of the 1,709 failures that remain after the d ≥ 0 cases. Only a change to the posterior can move it.
- The near-ties are the only posterior cases a small principled change could flip. They point in opposite directions in the two suites:
  - in S2 the posterior under-selects (S0 loses to a subset);
  - in S1 it over-selects (all 15 losses to ASI are S0 plus one null variable, with 11 of them scoring higher than S0) [A-19].
  - So no monotone change in the per-variable price helps both suites. That is exactly the owner's rejection criterion.
- This is the argument the memo needs. It should be stated, not left implicit.

## Required changes added under the owner direction

7. **§1, argue that nothing material exists beyond option 1.** Add the decomposition above (`failure_type` and `diag_post` in the records, 0 fits) for S2 ν ∈ {6, 3.52} and strong S1, together with the opposite-direction argument for the near-ties. Also state what option 1 is worth:
   - modest but real in the feasible S2 cells: 523 → 577 of 1,200 at ν = 6, which widens the interim lead (exact 154 / 142 / 127 for SMC / BAS / ASI over 3,000 S2 fits, reps 1–25);
   - nothing for S1, where the gap to ASI, 773 against 759, remains.

8. **§8, the mixture-of-g family is missing from the "none exist" argument.** The plan screens fixed g values (n/4, 4n, max(n, p²)) and BB variants. It never mentions hyper-g or Zellner–Siow (Liang et al. 2008). That is the standard principled default with no S1/S2-tuned constant, and its adaptive shrinkage bears on exactly the under-selection in the d ≤ −1 column. Either:
   - re-score it on the stored lists with the A-11/E0 screen (Owls, under 2 CPU-h, 0 fits), or
   - reject it in one line on its theory class: it leaves the fixed-g Song–Liang route, so it is not on the CHEAP map.

   Without one of the two, the "none exist" answer is assumed, not argued.

9. **§3 X1/X2, "holds on BOTH suites on fresh seeds" is untestable as planned.**
   - Fresh S1 is 80 fits, with an expected discordance of about 0.4 (R2: 1 win and 0 losses in 1,600 archived fits). G1 cannot detect harm.
   - Add S1 p = 500, SNR 2–3, reps 161–200: 160 more fits at about 6 core-h, 12 billed, giving 240 strong-S1 fresh fits.
   - Add S1 p = 500, SNR ≤ 1, reps 141–160: 80 fits at about 3 core-h, a Hamming harm guard only.
   - Pre-declare "holds on S1" as G1 plus G2 on those fits.

10. **§3 X3/X4, C1 needs a reason that does not come from the suites.** Write it as: the final run's exactness does not depend on whether the calibration grid converged, so an unconverged rebuild alone is a quality warning, not a validity failure. The S1/S2 savings are then the measurement, not the reason.
    - The fallback "C1 plus a trigger at 1 nat below the list sum" adds a constant. If it is ever used, the 1 nat must come from the existing flag convention, not from S1/S2.

## Suggestions (non-blocking)
- §1 "SMC-BVS is already first at S2 ν = 6": add that ASI is not in that comparison. On the interim reps 1–25, ν = 6, SMC-BVS gets 130 of 300 exact, BAS 113 and ASI 98, so the claim holds, but cite it.
- G1 (80 strong-S1 fits, expected discordance ≈ 0.4) is a tripwire, not a test. Say so, and lean on the 1,600 archived S1 fits (R2: 1 win, 0 losses) for the "both suites" rule.
- §4 item 6: a bootstrap interval for the mean of a ratio with maximum 33 is unreliable. Keep it descriptive, as "not contradicted" already does.
- Fix E "is the whole fix for the 165 fits": write "the reported point becomes the list lower bound". Whether Z ≈ Z_list there is not shown.
- X4 changed-set: the stage-table proxy is a superset, and X4b checks identity. That is good. Add the X4_prep manifest's definition of "changed" to the plan, so readers can see it.

**Verdict:** Run the minimum package (already running), tranche c and the cheap fresh S1 slice under corrected X2 rules. Adopt E. Re-target X3 before X4 runs. Defer M to a separate version. Write out the decomposition behind "nothing material beyond option 1", and settle the mixture-of-g gap.
