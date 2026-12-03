# Committee v5 review, JOINT_PLAN.md draft 5: Opus 5.5 (round 2 of 3)

2026-11-28. Fresh reviewer. Object: `JOINT_PLAN_draft5.md`, sha256 a53308e4…7efb481a (= `JOINT_PLAN.md`; checked). Locked files checked against `LEAD_STATE.md`: X2_RULE_v5 5234161e… ✓, X2_RULE_v5_LOCK 6f098a60… ✓, X4_SPEC_v5 a0702ed6… ✓. Also read: REQUIRED_v5, RESPONSE, committee/v4 (all three), PROJECT_BRIEF (owner direction), draft 4 §3, `designer_A/scripts/26_x2_rule_v5.R` (sha fb971590…), `experiments/X2/VERIFY_26.md`, `designer_B/D5_REVIEW.md`, `designer_B/evidence_fix/core/v3_run.R:109–282` and README, `experiments/X1/STATUS.md`. I opened no X1 record. No fits, no NOTS, no git.

**Score: 8/10.** Run as planned. Every round-1 change is resolved, or declined with evidence that holds. The locked rules are sound and pre-declared. The decision code was independently verified. What remains is text and bookkeeping: pinning the reader, a disclosure line on what was seen before signing, actual costs, one fix-E code/text edge, and how materiality is stated. None of it changes a gate.

## Round-1 items
- Opus 1 (no R1 without tranche c): **resolved.** Tranche c is in the package; with no c there is no recommendation (rule §4). R1 passes G2c with probability 8.6%, which matches my 0.08.
- Opus 2 (power, not p-at-expectation; NA list; wording): **resolved.** OC under the final gates: 86.7 / 0.1 / 13.2 archived, 40.7 / 3.2 / 56.0 at half. The winner's-curse note gives numbers. NA → R0 and empty → empty model (lock 1); the reader implements this (VERIFY_26 T06–T08).
- Opus 3 (form-(a) overclaim): **resolved.** §4 gives 59 and 2 side by side and claims marginal disagreement only.
- Opus 4 (class wording): **resolved** (§4: 2.32 → 2.47; 63 of 250; 13.165 / 13.163 / 13.163). The paragraph on the manager's rule is adequate.
- Opus 5 (C1 noise): **resolved.** X3 runs on CS(a+b) = 53, and criterion 2 is a sign test against a matched re-seed.
- Opus 6 (M / X6 out): **resolved** by the lead's ruling. The readouts stay descriptive.
- Opus 7 (argue "nothing material"): **resolved.** §2 (i)–(iv) reproduces the decomposition. The opposite-direction argument and seven slot items are explicit.
- Opus 8 (mixture-of-g): **resolved by evidence.** Hyper-g a = 3/4, hyper-g/n and ZS lose on both suites, and every sign repeats on reps 101–140 [A-24]. FLS and g = 9n trade the suites.
- Opus 9 (S1 untestable): **resolved.** The slice is adopted: 240 strong + 80 weak, with NI at L ≤ 1 of 240.
- Opus 10 (C1 reason not from the suites): **resolved** (T12: validity given any frozen calibration; the 1 nat is the existing flag convention).
- Sol 2 (stratified gate): **declining it is justified.** The bound Var(W−L) = Σ[(a_i+b_i) − (a_i−b_i)²] ≤ E[W+L] is correct, so heterogeneity makes the pooled McNemar conservative. The simulated sizes 0.012–0.032 back this. The stratified z reaches 0.061. The power cost is stated.
- Neon 1 / Bernoulli(m/p): **resolved.** It is named as the exception and rejected on stated grounds: hand-set m sitting at the suites' true sizes; FP ×2.7 / ×6.8; not on the map. The owner question is recorded.
- Neon 3 / Sol 3 (fix E code = text): **resolved, with one edge** (change 4).

## Accept
- Limiting factor: data plus size-prior price. The search is not the limit (1 in 13,600 ledger miss; 0 of 200 S1 ASI losses are search losses).
- Option ranking: 1 > 0 > C1 (compute only); fix E is output-only. "Nothing material beyond option 1" is argued slot by slot, not assumed.
- Q2: keep g = n. A and B converged independently, and the reasons do not depend on the suites (one Occam factor; S1 over-selects, S2 under-selects).
- X2: locked before any designer saw a fresh outcome. Fixed sample, eight gates, tie-break on both suites, incomplete package → no recommendation, wording pre-declared.
- Seeds: reps 141–160 and 161–200 are disjoint from 1–140 (0 pre-existing slice records, STATUS T2). X3 at +5e6 has no collision.
- Fix E theory: the point is never farther from Z; the lower limit keeps ≥ 95% because Z_list ≤ Z on every run; raw Ẑ is kept for T12 and for the C1 criteria. The 269 refits are rightly withdrawn.
- §7 claim bounds: no fresh ranking against BAS / SuSiE / lasso / SCAD; fresh ASI only on 80 S1 p = 500 fits; fresh S1 claims bound to p = 500; ASI cited for "first at ν = 6".
- X4 spec: exact changed set, matched noise arm, same CPU family, futility L − W ≥ 4 with p < 0.05, low-signal tolerances, identity check.

## Required changes
1. **non-blocking (must be done before the X2 read). §3 X2 "Analysis code" (lines 244–248) is stale. Pin the reader.** The lead ruled at 00:31Z that script 26 is the official X2 implementation, subject to VERIFY_26 (LEAD_STATE). VERIFY_26 PASSes the decision logic in 200/200 scenarios. It FAILs §9: the bootstrap is not implemented, and of §10 only the ν = 6 W/L by cell is produced. Change: name the official reader by hash, either fb971590… plus `experiments/X2/26_fix.diff` → aa9ce524… (gates and decision lines identical, §9 added), and say which script produces each §10 item. `x2_analysis.R`'s reported items are unverified and sit next to draft-4 gates, which must not be printed as a decision. Note that the reader takes ONE records root `<setting>/rep_RRR.rds` for all four strata (VERIFY_26 "One records directory").
2. **non-blocking. §3 X1 lines 179–181: disclose what was seen before signing.** The text says the designers read "the tranche-a scoreboard". By B's signature (00:54Z) the a+b (00:12Z), d (00:40Z) and S1 slice (00:43Z) scoreboards also existed (LEAD_STATE). State which fresh results A had seen at da08095c and B had seen at signing. Affirm that the only edits after the lock (CS 42/11/53 from records, costs, fix-E wording) do not depend on outcomes. The lock protects the rule, but the audit trail should be exact.
3. **non-blocking. §3 X1 table and Packages: use actual costs.** X1 b billed 137.5 against the 121 shown (+14%, LEAD_STATE 00:12Z). The S1 slice billed 20.9, not "projected 23.5". X1 d billed 8.6. The decision package is about 330 (67.3 + 137.5 + 104 est. + 20.9), not 318. Status column: c and X4 progress as of signing.
4. **non-blocking. Fix E edge: code and text.** `v3_add_list_fields` (v3_run.R:279–281) gates the point on `status == "completed"` but projects `log_Z_lower95_report` whenever a finite list bound exists, so it also projects on exact-enumeration fits. That is harmless, because Z_list ≤ exact Z. But §2's spec block and §4 say "on completed SMC fits". Either gate it in code or say so in the text. Also state plainly that the projected limit equals the deterministic list bound in 13,598 of 13,600 archived fits (X5a). There it is a certified bound (coverage 1), not a new Monte Carlo interval, and the memo should not present it as a 95% interval.
5. **non-blocking. Materiality in suite terms (owner direction 2).** P2's 0.02 is defined on the feasible ν = 6 stratum. Add to the X2 "reported" list, and to the memo, the effect on the whole suite. On the archive, R2 is +54 at ν = 6 and +13 at ν = 3.52, about +67 of 12,000 S2 fits (≈ 0.6 points suite-wide) and +1 of 1,600 in S1. Also give its effect on the interim standing (154 / 142 / 127 of 3,000). The owner judges "MATERIAL" from those numbers, not from 0.02 alone. The locked §6 wording is unchanged; this is an extra line.
6. **non-blocking. §8 Q2 and §1: label the screen.** The slab and g counts (and "with g = 4n or 9n S0 is the mode in all 15") are local mode-proxy screens without the unit ridge (B, D5_REVIEW "Reading the results"), not refitted recovery. Write "mode screen" in §8 as §1 does.
7. **non-blocking (nit). Wording.**
   - §5 "No setting and rep is run twice with the same seed" contradicts X4a/X4b, which reuse X1's seed by design. Write "no baseline fit is duplicated; the C1 arms reuse X1's seeds (paired)".
   - §1 lines 41–42 "under-weight posterior mass that the engine's own list holds" should match §4: "disagree in their PIPs with the engine's own list (marginal; Q1: under-occupied in 8 chosen fits)".

## Note on the locked rules (no change requested; memo note only)
- X4 criterion 3 averages over all 560 fits of a–c, with unchanged fits as ties. With about 175 changed fits, +0.05 allows about +0.16 Hamming per changed fit. C1 is not paired by random numbers with X1 on changed fits. The memo should say that criterion 3 bounds diluted harm. Criterion 6 is the same (25 of 40).
- X2's S1 side gives R2 a 100% pass only because the archive holds 0 R2 losses. The true-loss table (P = 0.24 at 1%) is the honest figure. Quote it in the memo, as the plan does.

## Suggestions
- Once the reader is pinned, add its sha to the X2 lock record, so that rule, lock and code form one hashed trio.

## Verdict
8/10: run as planned. Pin the X2 reader (fb971590… + 26_fix.diff) before the read and fix the disclosure, cost and fix-E text items; no blocker.
