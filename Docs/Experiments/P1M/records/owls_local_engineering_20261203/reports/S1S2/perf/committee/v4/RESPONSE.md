DRAFT 6 READY d5b8694f54b83965d70f15c79f21ae914920282cf3680633a61d26b1bf9b5e38

(sha256 of `JOINT_PLAN.md`, draft 6, as written by Designer A before Designer B's sign-off; a copy is
`designer_A/out/JOINT_PLAN_draft6_A_presign.md`. B's sign-off edits the last section, so the hash changes then.
This line replaces the first draft-6 notice, 06bcd2bf…789da9, after the lead's note: the X2 line is now one short
"Executed" line and the interim record gives the exact times. The response to committee v5 is the section
"Committee v5" at the end of this file. History: the line below is the
draft-5 notice; draft 5 as signed by B is `JOINT_PLAN_draft5.md`, sha256 a53308e4…7efb481a.)

DRAFT 5 READY da08095c1020261eee539233513bf5e9d8a4ec8e82818f9d4194a84b6d3b0aba

(sha256 of `JOINT_PLAN.md` as written by Designer A, before Designer B's sign-off. B's sign-off edits the last
section, so the hash changes then; the lead records the signed hash. This line replaces the first notice,
bd28c9bb…95e879, after the lead's delta: B's fix-E wording notes, the X4 count correction and three cost updates.
That earlier text is kept as `designer_A/out/JOINT_PLAN_draft5_bd28c9bb_before_lead_delta.md`.)

# Committee v4 response from Designers A and B

Draft 5 is `JOINT_PLAN.md`. Draft 4 is `JOINT_PLAN_draft4.md` (read-only). Locked artifacts used by draft 5:
`experiments/X2/X2_RULE_v5.md` (sha256 5234161e…f46eaef1), `X2_RULE_v5_LOCK.md` (6f098a60…1af48c07) and
`experiments/X4/X4_SPEC_v5.md` (a0702ed6…788e04). "§" is a section of draft 5; [App] is `designer_A/APPENDIX_v5.md`.

## B on item D (B's text, unchanged)

**B, Sol 3 and Neon 3 — accepted.** The evidence-report-v2 copy exports the projected lower limit beside the raw limit, masks all three reporting estimates on unavailable fits and exposes the actual returned field to X5c. Coverage is conditional on the frozen calibration for the potential uninterrupted run. Verification details are in [the candidate README](../../designer_B/evidence_fix/README.md).

## Dispositions, one row per numbered item

| Reviewer item | Disposition | Where | Reason and evidence |
|---|---|---|---|
| Opus 1 (R1 must not be recommendable without tranche c) | Accepted | §3 X2 | Tranche c is in the decision package; without it there is no recommendation. R2 is stated as the expected outcome. Archived R1 Hamming change at ν = 3.52 is +0.156; R1 passes G2c with probability 8.6% [A-22]. |
| Opus 2 (power, not a p-value at expected counts; NA list; wording) | Accepted | §3 X2 | Decision probabilities under the final gates: R2 86.7%, R1 0.1%, R0 kept 13.2% (archived effects); 40.7 / 3.2 / 56.0 at half; 1.0 / 0.6 / 98.4 at no effect. P1 alone: 75.7% and 88.2%, which reproduces Opus's 0.75 and 0.89. Winner's-curse note included. An NA `mpm_list` reports R0's model (a tie); none exists in the archive. "Not shown at this power" is pre-declared. |
| Opus 3 (overclaim on form (a)) | Accepted | §4 | Both bounds are side by side: PIP difference ≥ 0.5 in 59 of 269; D50 > 0.5 in 2 and ≤ 0.05 in 236. The text claims marginal disagreement only. |
| Opus 4 (class wording) | Accepted | §4 | Class (b) is worded "estimator property: pre-asymptotic missed mass, not reduced by 4× N" (median gap 2.32 → 2.47; 63 of 250 closed; 13.165 / 13.163 / 13.163). A paragraph says why fix E still meets the manager's rule. |
| Opus 5 (C1 criteria rejected by noise) | Accepted | §3 X3/X4 | X3 is re-targeted to the C1-changed fits of tranches a and b (53 fits, 36 billed). Criteria 2 and 4 compare C1 with X3 on the same fits (locked spec). |
| Opus 6 (remove M and X6) | Accepted | Appendix; [App] A1 | Removed by the lead's ruling. Q1 stays as the cause measurement. Conditions for a return are listed. |
| Opus 7 (argue "nothing material") | Accepted | §2 (i)–(iv), §1 | Opus's decomposition is reproduced with the same counts [A-23]: at ν = 6, 73 failures with d ≥ 0; 1,597 of the 1,709 other S2 failures lost by 1 nat or more. Directions: S2 failures only miss in 1,506 and only add in 71; strong S1 only adds in 36 of 37. Worth of option 1: 523 → 576 or 577 at ν = 6; nothing material in S1. |
| Opus 8 (mixture-of-g family) | Accepted, by evidence | §8 Q2; `designer_A/Q2_SLAB.md` | A new mode screen [A-24] covers plain hyper-g (a = 3: −34 of 800 strong S1 and −63 of 2,400 feasible S2; a = 4 worse), hyper-g/n (−23, −38) and Zellner–Siow (−18, −30). Reps 101–140 repeat every sign. They are also outside Theory's fixed-g map. |
| Opus 9 ("holds on both suites" untestable) | Accepted | §3 X1, X2 | The S1 slice is adopted: 160 strong-S1 fits (reps 161–200) and 80 weak-S1 fits, 18 billed, HQ pre-approved. "Holds on S1" is G1 + NI + G2b + G2d on 240 + 80 fits. |
| Opus 10 (suite-independent reason for C1) | Accepted | §3 X3/X4; [App] A2 | The validity argument is stated as the reason; the savings are the measurement. The fallback's 1 nat is the engine's existing flag convention. |
| Sol 1 (cross-suite adoption rule) | Accepted | §3 X2 | Written out: a material gain on S2 plus demonstrated non-inferiority on S1; thresholds 0.02 and 0.05 justified as indifference zones and labelled as chosen after the diagnosis; tie-break on both suites; frozen and hashed before any fresh outcome. Whether this reading meets owner condition 4 is left to the owner, in those words. Sol's "keep G-M as a diagnostic screen" is superseded by the lead's ruling: the readouts stay, without a gate. |
| Sol 2 (test calibration; decision probabilities) | Partly accepted | §3 X2; rule §8 | Accepted: the estimand is the equal-weight cell average, and operating characteristics under the final gates are reported, with adverse scenarios. Not adopted: the stratified test as the gate. The pooled exact test is kept because its simulated size under heterogeneous cells is 0.012 to 0.032 at 0.05, while the stratified z reaches 0.061. The nominal exact level assumes within-cell sign symmetry (lock interpretation 3). The stratified p-value is reported beside it. Cost: about 6 points of power. |
| Sol 3 (narrow the mechanism claims; align fix E) | Accepted | §1, §4, §2 | Mechanism claims are narrowed to marginal disagreement. Fix E text is the tested behaviour, with the projected limit as a separately named field. Bias and coverage are scoped to the uninterrupted run given the frozen calibration. "Best stored model" and "contrast between the two full targets" are used. One point is superseded by new evidence: the effect of g alone is now measured in the mode screen (g = 4n or 9n: S0 is the mode in all 15 fits lost to ASI, at a cost of 92 or 170 of 2,400 in feasible S2 [A-24]); the plan says "mode screen only". |
| Sol 4 (tighten the optional decisions) | Partly accepted | §3 X3/X4; Appendix | Accepted for C1: exact tier-0 triggers, the seed-noise arm on the changed fits, low-signal tolerances, the common list bound reported, S1 claims bound to p = 500. The points on X6 are moot: M is deferred. Q1 is reported as "in between". |
| Neon 1 (argue owner direction 2, slot by slot) | Accepted | §2 (iii) | Seven items covering the six slots and the ridge. Bernoulli(2/p) and (5/p) are named as the exception and rejected on stated grounds; Neon's counts are reproduced (S1 779 and 769 against 762; S2 721 and 859 against 666; false positives 126 → 341 → 853 on reps 101–140). |
| Neon 2 (Q1; ledger against occupancy) | Partly accepted | §1, §4; [App] A1 | Accepted: the exact Q1 readout, and mode discovery kept apart from final-particle occupancy. Not adopted: waiting for gate G-M, which the lead removed; the fresh readouts are descriptive. |
| Neon 3 (fix E code and text) | Accepted (B) | §2, §3 X5, §4 | B implemented `log_Z_lower95_report`, added the `log_Z_report*` fields to the unavailable-estimate list and re-ran X5a and X5b. B's wording corrections (`designer_B/D5_FIXE_NOTES.md`) are applied. |
| Neon 4 (simulated power; audit of the guards) | Accepted | §3 X2 | The draft-4 rows of the rule reproduce Neon (83.5 / 5.7 / 10.8 and 86.7 / 0.1 / 13.2 against Neon's 82.5 / 6.0 / 11.5 and 85.7 / 0.1 / 14.1). The ambiguities are frozen (tie-break excludes tranche d; percentile interval). S1 is a non-inferiority guard with a stated margin. |
| Neon 5 (four defects in X3/X4) | Accepted | §3 X3/X4 | Locked spec: X3 on the changed fits; no stop on a single loss (L − W ≥ 4 with p < 0.05); the exact changed set as denominator; the same CPU family on both sides; the S1 limit stated (1 changed S1 fit in tranche a); 2 SNR-1 fits added to X4d. |
| Neon 6 (G-M and X6 defects) | Partly accepted | Appendix; [App] A1 | M is deferred, so nothing is fixed in place. Neon's requirements (`raw_gap > 0`, absent mass apart, a re-seeded control, an outcome-independent dual-suite test, normalised densities, T11(iii) and T09) are the conditions for a return. |
| Neon 7 (bound the claims) | Accepted | §7 | No fresh-seed ranking against BAS, SuSiE, lasso or SCAD; ASI on fresh seeds only for S1 p = 500, SNR 2–3, reps 141–160; fresh strong-S1 claims bound to p = 500. |

## Suggestions (non-blocking)

| Item | Disposition | Where |
|---|---|---|
| Opus: cite that ASI is not in the "first at S2 ν = 6" comparison | Accepted | §1 "Standing" (130 / 113 / 98 of 300), §7 |
| Opus: G1 is a tripwire | Accepted | §3 X2: G1 and the G2 gates are point checks; NI on 240 fits is the test. The 1,600 archived S1 fits are not used to carry the S1 side. |
| Opus: bootstrap of a ratio is descriptive only | Accepted | §4, evidence item 4 |
| Opus: fix E "becomes the list lower bound" | Accepted | §4 |
| Opus: put the X4 "changed" definition in the plan | Accepted | §3 X3/X4, "Changed set, exact" |
| Neon: add `triggers_by_tier` to the harness | Done before draft 5 | all tranches (`experiments/X1/STATUS.md` §1) |
| Neon: add `hpm_provenance` | Declined | §6: no harness change while tranches run |
| Neon: cap q_L at a fixed top-M subset | Recorded | [App] A1, for a return of M |
| Neon: cite T12 and T31(i), not `prop:unbiased` | Accepted | §4 |

## Points not adopted, with the reason in one line

- **Sol 2, stratified test as the gate:** its size exceeds the level with about 20 discordant fits and skewed cells; it is reported, not used.
- **Sol 1 and Neon 2, a G-M gate on the fresh particles:** removed by the lead's ruling with M; the readouts stay descriptive.
- **Sol 3, "the effect of g alone is unmeasured":** replaced by the measurement itself, labelled as a mode screen.
- **Neon, `hpm_provenance` mid-run:** no harness change while tranches run.

## HQ's Q2 (slab / g), after committee v4

A and B answered independently (`designer_A/Q2_SLAB.md`, `designer_B/Q2_SLAB.md`) and agree: keep g = n; no slab arm;
0 fits. The reconciled paragraph is the first item of §8. B had left plain hyper-g open; A's screen [A-24] closes it
(negative on both suites).

## Lead's delta after the first notice (applied)

- **Fix E wording** (B's `D5_FIXE_NOTES.md`): §2 spec block, §3 X5, §4 and §9.
- **X4 count correction:** CS(a) = 42 (41 S2 and S1_12), not the spec text's 43; CS(b) = 11; CS(a + b) = 53; CS(d) = 25. The definition is unchanged, so it is recorded as a count correction, not a deviation (§3).
- **Costs:** X4d expected about 46 billed against the upper estimate of 40; X4b used 7.3 against 3; the S1 slice is projected at 23.5 against 18 (§3 and Packages). The last two are from the lead's log and were not in the lead's note.

## Open for the lead

- `experiments/X2/x2_analysis.R` still implements the draft-4 gates. A cannot write there. The frozen gates and
  decision are coded and dry-run tested in `designer_A/scripts/26_x2_rule_v5.R`. The lead decides which is official.
- The owner question on Bernoulli(m/p) (§2 (iii) 2) is recorded, with A's recommendation not to run it.

# Committee v5 (round 2 of 3): response for draft 6

Scores: Opus 8, Sol 7 (2 blockers, both on C1), Neon 9. Source: `committee/v5/{opus,sol,neon}.md`, consolidated in
`committee/v5/REQUIRED_v6.md`. "§" is a section of draft 6. No locked rule changed: `X2_RULE_v5.md` 5234161e…,
`X2_RULE_v5_LOCK.md` 6f098a60…, `X4_SPEC_v5.md` a0702ed6…. Draft 6 is 7,884 words against draft 5's 7,941.

| Reviewer item | Disposition | Where | Reason and evidence |
|---|---|---|---|
| Sol 1, BLOCKER (scope the C1 recommendation) | Accepted | §3 X3/X4 criterion 2 and "Scope of a C1 recommendation"; §7 | Criterion 2 is called an operational harm screen, not a non-inferiority test, with Sol's example (7 wins and 13 losses pass at p = 0.132). Seed conditioning is stated: changed-set membership comes from X1's calibration seed, which C1 shares and X3 replaces. The readout states W and L; on a pass the memo says "did not trigger the harm screen (W/L = …)". The locked arithmetic is unchanged. Scope: 52 S2 fits in CS(a + b), CS(c), CS(d) and 1 fresh S1 fit; X4d is timing. An OWNER RULING question on deployment scope is written out. Criterion 5 is applied to both S2 and X4d in the final readout. |
| Sol 2, BLOCKER (execution departures) | Accepted | §3 X3/X4 "Execution record" | Five items: the count correction 43 → 42 (not a deviation); the X4b cost deviation (stop 3.75, seen at 7.3, hard stop raised to 12, final about 11, identity PASS 20 of 20); the sequencing deviation (X4a/X3 on CS(a + b) together, X4d not last, X4c on d's completion, all before the interim readout) with its consequence; the interim-stop evaluation, filled from `experiments/X4/INTERIM_CSa.md` (01:18Z: 0 failures; time ratio 0.34; C1 against X3 W/L 0/2, 0/0, 0/0; the stop does not fire; jobs released by then); the S1 slice cost. |
| Sol 3 (statistical wording; reader) | Accepted | §3 X2 "How to read the gates", "Official reader", intro | P1 is described as a test under conditional sign symmetry, with the stratified z as sensitivity; the simulated sizes are called support, not a proof of level. P2 is an observed threshold, the G gates point screens, the bootstrap descriptive after selection. The freeze is called designer-blind. The reader is named by hash. |
| Sol 4 (limits of the diagnostic evidence) | Accepted | §2 (i), (ii), "Theory's margin"; §4; §8 | Sol's join is reproduced: of the 60 R2 wins at ν = 6, 51 have d ≥ 0 and 9 have d < 0 (4 at d ≤ −1); all 72 R1 wins have d ≥ 0. The text says a negative mode gap rules out an exact R1, not an exact R2. The opposite directions are "a pattern seen in the stored fits and the screens". The necessary-condition claim is left to Theory's target; the t² rule and the eigenvalue search are called proxies. §4: Q1 measures terminal occupancy; a tier change alters more than N; missed bridge mass is "the plausible explanation"; 63 of 250 gaps close. §8: 9I is a proxy scale for a different slab. |
| Opus 1 (pin the reader) | Accepted | §3 X2 "Official reader" | `experiments/X2/x2_rule_v5_official.R`, sha256 aa9ce524…ef37f2 = A's script fb971590… plus `26_fix.diff` (adds the §9 bootstrap and W, L by cell; no gate or decision line changed; VERIFY_26: 200 of 200 scenarios and the archive dry run). One records root; §10 extras from the companion scripts, reported only; draft-4 gates never printed as a decision. |
| Opus 2 (what was seen before signing) | Accepted | §3 X1 "What was seen, and when" | Times of the a, a + b, d and slice scoreboards and of B's signature; what A had read at da08095c (tranche a only) and while writing draft 6; the post-lock edits are named and none depends on an outcome. What B had read at signing is for B to state in the sign-off; A cannot state it. |
| Opus 3 (actual costs) | Accepted | §3 X1 table, X3/X4 table, Packages | Billed: a 67.3, b 137.5, c 103.7, slice 20.9, d 8.6, ASI_fresh about 37, X4b about 11, X4c 2.5, X4a 13.2 on CS(a + b). Projected: X4a about 43, X3 about 35, X4d about 46. Packages: about 329 and about 476. |
| Opus 4 (fix E edge) | Accepted, in the text | §4 "Fix E"; §2 | The text now says the lower-limit projection applies whenever the list bound is finite, the exact-enumeration branch included (`v3_run.R:281`; harmless because log_Z_list ≤ log_Z). It also says the reported limit equals the list bound in 13,598 of 13,600 fits and is there a certified bound, not a 95% Monte Carlo interval. The code is B's and is not changed. |
| Opus 5 (materiality in suite terms) | Accepted | §1 "What option 1 is worth"; §3 X2 reported list | List-PIP MPM: +67 of 12,000 S2 fits (606 → 673), +1 of 1,600 S1; HPM +59 and +3. Interim reps 1–25: 154 → 173 of 3,000 (BAS 142, ASI 127). |
| Opus 6 (label the screen) | Accepted | §1, §8 | "Mode screen: local modes of the pure g-prior score without the unit ridge, not SMC PIPs and not refits." |
| Opus 7 (two wordings) | Accepted | §5, §1 | "No baseline fit is duplicated; the C1 arms reuse X1's seeds by design." §1 now says the particle PIPs disagree with the list (marginal), with Q1's under-occupancy in 8 chosen fits. |
| Opus, note on the locked rules | Accepted | §3 X3/X4 criteria 3 and 6; §3 X2 | Criterion 3 is said to allow about +0.17 per changed fit (168 changed of 560), and the within-CS mean is reported beside it; criterion 6 is marked as diluted the same way. The true-loss table (0.09 to 0.24 at a 1% loss rate) is quoted as the honest S1 figure. |
| Opus, suggestion (reader sha in the X2 lock record) | For the lead | — | A cannot write the lock record. The plan cites rule, lock and reader hashes together. |
| Neon 1 (official reader, §9 bootstrap) | Accepted | §3 X2 "Official reader" | As Opus 1. |
| Neon 2 (526; exact branch) | Accepted | §2 table; §4 | "The 526 reported points below the list bound (including all 269 raw gaps > 1 nat) become 0." Exact-branch note as Opus 4. |
| Neon 3 (criterion 3 within CS) | Accepted | §3 X3/X4 criteria 3 and 4 | The mean within CS(a + b + c) is reported beside the locked 560-fit gate. Criterion 4 is noted to reduce to C1's count ≤ X3's + 3. |
| Neon 4 (Q2 caveats) | Accepted | §8, §1 | As Opus 6; c = 9 is called a proxy inside the g-prior family for Griffin's V = 9I. |
| Neon, suggestion (actual billed apart from estimates) | Accepted | §3 tables | Every cost cell reads "estimate → actual". |

**Declined:** none. **Left to others:** B's part of the disclosure (Opus 2) and the lock-record line (Opus suggestion).

**Added beyond the list, for the lead to keep or strip.**
- The interim readout landed while draft 6 was being written, so execution-record item 4 is filled, not a
  placeholder. It adds one fact the lead's note did not have: X4a on CS(c) was submitted at 01:18:19Z, seconds before
  the readout was computed (01:18:26Z).
- The official X2 read also landed (01:21Z, `experiments/X2/X2_RESULT_v5_fresh.txt`). Draft 6 records it as an
  execution status in §3 X2 (one "Executed" line, as the lead asked) and in one summary line: no rule passes; v3.1.1 keeps R0. A wrote the X2 text
  of draft 6 before seeing that result and changed no gate, threshold or pre-declared wording after it.
- Counts updated from the records: CS(c) = 115 (was "about 120"), so criterion 3's dilution is +0.17 per changed fit.
