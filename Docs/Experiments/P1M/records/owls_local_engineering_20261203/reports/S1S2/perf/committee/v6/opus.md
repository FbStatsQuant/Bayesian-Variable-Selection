# Committee v6 review, JOINT_PLAN draft 6: Opus 5.5 (round 3 of 3, FINAL)

2026-11-28. Fresh reviewer. Object: `JOINT_PLAN_draft6.md`, sha256 d5b8694f54b83965d70f15c79f21ae914920282cf3680633a61d26b1bf9b5e38. It equals `JOINT_PLAN.md`; I checked, and B confirms it in `designer_B/D6_REVIEW.md`.

**Hashes checked against `LEAD_STATE.md`:**
- `X2_RULE_v5` 5234161e… ✓
- `X2_RULE_v5_LOCK` 6f098a60… ✓
- `X4_SPEC_v5` a0702ed6… ✓
- the official reader `x2_rule_v5_official.R` aa9ce524… ✓
- `X2_RESULT_v5_fresh.txt` 305757d2… ✓
- draft 5 a53308e4… ✓

**Independent checks** (light R on Owls, under 1 CPU-min):
- I recomputed every X2 gate from `X2_RESULT_v5_fresh_per_fit.tsv`: 800 fits, all ok, 0 NA lists. At ν = 6, R1 W/L is 10/3 (p 0.0461) and R2 is 6/1 (p 0.0625), so Holm gives 0.0923 for both. dHam at ν = 3.52 is +0.283 for R1 and +0.029 for R2. In strong S1, R1 is 0/2 (NI upper limit 0.0260) and R2 is 0/0 (0.0124). Everything matches the official output. The read follows the locked rule.
- CS counts from `CS_{a,b,c,d}.tsv`: 42 (one S1), 11, 115 and 25 ✓.
- Fix E code (`evidence_fix/core/v3_run.R:279–281`): the point is projected only on completed fits with a finite bound; the lower limit is projected whenever the bound is finite. This matches §2 and §4.
- The interim headlines in `X4/scoreboards/` match INTERIM_CSa and the execution record (0/2, 0/0, 0/0; ratio 0.338).

## Score: 9/10

## Round-2 items
- **Sol 1, BLOCKER (C1 scope): resolved.** Criterion 2 is now labelled an operational harm screen, with the 7/13-passes example. Seed conditioning is stated, W and L are reported per rule, and the wording on a pass is "did not trigger the harm screen". The locked arithmetic is untouched. §3 and §7 write out the owner question in one sentence. Criterion 5 applies to both S2 and X4d.
- **Sol 2, BLOCKER (execution record): resolved.** The record has all five items:
  - the count correction, backed by the pre-lock `CS_a.tsv`;
  - the X4b cost deviation: when it was seen (7.3 billed, 11 of 20 done), the stop raised to 12, the report to the manager, and identity 20/20;
  - the sequencing deviation and its consequence;
  - the interim readout with its time, its result per criterion, and the release state of every job, including X4a CS(c) submitted 7 s before the readout;
  - the S1 slice cost.

  The X4d split across two CPU families follows the spec's "check host" (STATUS l.94), so it is not a deviation.
- **Sol 3 (X2 wording and reader): resolved.** The plan now says: conditional sign symmetry with stratified sensitivity; simulated sizes are support, not proof; P2 is an observed threshold; the G gates are point screens; the bootstrap is post-selection; the freeze is designer-blind; the reader is pinned by hash.
- **Sol 4 (diagnostic limits): resolved.** The plan states the 51/9 join (4 at d ≤ −1), the "pattern, not theorem" wording, the proxies, terminal occupancy, the 63/250 closed gaps, and "c = 9 is a proxy".
- **Opus 1–7, Neon 1–4: resolved.** Reader pinned; disclosure paragraph present; costs shown as estimate → actual (329 and 476 recompute from the parts); the fix-E edge is now in the text, along with 13,598/13,600 and "certified bound, not 95% MC"; suite-level materiality (+67 of 12,000); mode-screen labels; the criterion-3 dilution. "Declined: none" is accurate.

## Accept
- Limiting factor: the data plus the price set by the size prior. Search is not the limit (1 in 13,600; 0 of 200).
- "Nothing material beyond option 1" is argued slot by slot. Bernoulli(m/p) is named as the exception and rejected on stated grounds.
- Q2 is answered: FLS, 9n and 4n trade the suites; hyper-g (a = 3, 4), hyper-g/n and ZS lose on both, and the signs repeat on reps 101–140. A and B reached this independently.
- X2 was pre-declared, locked, run on fresh disjoint seeds with honest OCs (the half-effect row and the true-loss table) and a fixed sample, with the cross-suite rule written out. It was executed mechanically, and option 0 is the correct pre-declared outcome.
- X4 is locked before outcomes. The deviations are declared and none changes a criterion. The interim stop did not fire.
- Fix E: the code matches the text, nothing is overclaimed (class (b), "plausible explanation"), and the theory scope is right: the point is never farther from Z, coverage is ≥ 95% because Z_list ≤ Z, and the raw values are kept.
- The §7 claim bounds are adequate.

## Required changes (none blocking)
1. **non-blocking. §3 X2 "Executed" (l.246–250): use the full pre-declared wording, per rule (rule §6).**
   - R2 failed only P1, so it takes the P1 sentence in full, including the power clause the plan elides with "…": "detects the archived gain of R2 with probability 0.88 and half of it with probability 0.43 (R1: 0.76 and 0.36)".
   - R1 also failed G2c, which has its own pre-declared row: "Rejected for harm: mean Hamming rose by 0.28 at ν = 3.52". R1's S1-side failures, G1 (0 wins, 2 losses) and NI (upper limit 2.6%), should be named.
   - Restore the omitted last line of rule §6: "An extension on more seeds after a failed P1 would be a new plan version with its own error control, counting this look." B notes the omission in D6_REVIEW. With R2 at 6/1 (unadjusted p 0.0625), this sentence is the guard against a forking path.
   - Evidence: `X2_RULE_v5.md` §6; `X2_RESULT_v5_fresh.txt`.
2. **non-blocking. Stale conditional text after the X2 read.** The summary says option 0 stands, but the body still reads as if X2 were pending:
   - §2 table, rank 1: "R2 was the pre-declared expected outcome".
   - §4 l.361: "and by option 1 if X2 passes".
   - §7 owner ruling (1), which is now moot.
   - §1 "What option 1 is worth", which quotes only archived gains.

   Mark each as resolved by X2. Beside the archived +4.5 points, put the fresh estimate: R2 +2.1 points at ν = 6 (W/L 6/1; descriptive interval [0, +4.2]). That is about half the archived effect, where the locked OC gave P(adopt R2) = 40.7%. State that R2's descriptive Hamming interval at ν = 6 (−0.26 [−0.44, −0.10]) and any pooling of archive and fresh data are not grounds for adoption under the locked rule. Also note, so the memo does not blame Holm, that R2's unadjusted p (0.0625) also exceeds 0.05.
3. **non-blocking. §3 X1 "What was seen, and when" (l.171–178): one more disclosure line.** The 00:12Z a+b log line already held the complete P1 inputs for both rules (10/3 and 6/1). The 00:43Z line held a mechanical S1-side gate reading ("R1 fails G1, NI; R2 passes"). Both came before the official reader was locked (01:08Z). Say so. Also say that the reader's verification (VERIFY_26, 200/200 synthetic scenarios, no fresh records opened) makes it outcome-independent, and that no interim action followed either look. This is not a validity problem, because the rule was locked at 23:35Z and the outcome is the conservative one. It belongs in an exact audit trail. Evidence: `LEAD_STATE.md` 00:12Z, 00:43Z, 01:08Z.
4. **non-blocking (nit). §3 criterion 5, final readout.** X4d's 8 fits sit on two CPU families, 4 sapphirerapids and 4 cascadelake (STATUS l.94). Report the per-fit C1/stored ratios by family beside the pooled median, so that a family mix cannot drive the 0.50 call. Also note that criterion 5 for X4d compares against the stored campaign record, which came from the frozen engine, not the export harness.

## Suggestions
- In the C1 scope paragraph, note that CS(c) and CS(d) contribute accuracy evidence only against X1 on a shared seed, through criteria 3 and 6. The matched-noise harm screen covers CS(a+b) only.
- After the execution record, the memo could state in one line that compute released before the interim readout neither enters nor is excluded from the final criteria selectively.

## Verdict
9/10, no blocker. Both of Sol's blockers are resolved, the X2 read follows the locked rule, and keeping v3.1.1 is the correctly declared outcome. The remaining items are memo wording and audit-trail lines; C1 waits on X4 completion and the owner's scope ruling.
