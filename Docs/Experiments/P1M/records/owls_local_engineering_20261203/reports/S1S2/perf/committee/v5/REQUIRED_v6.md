# Draft 6: changes required by committee v5 (lead's consolidation, 2026-11-28)

**Scores.** Committee v5 (round 2 of 3) scored Opus 8, Sol 7 and Neon 9. Sol has 2 BLOCKERS; Opus and Neon have none. The bar is ≥ 8 from each reviewer and no open blocker, so a draft 6 is needed. The v6 committee (round 3, the last) reviews it with FRESH reviewers. If it fails, the lead escalates to the manager.

Sources: `committee/v5/{opus,sol,neon}.md`. Read all three in full.

**Process**
- A copies `JOINT_PLAN.md` to `designer_A/out/JOINT_PLAN_draft5_signed.md` and edits `JOINT_PLAN.md` into draft 6. `JOINT_PLAN_draft5.md` (read-only) is the reviewed version.
- B reviews and signs.
- Both add a section "Committee v5" to `committee/v4/RESPONSE.md`, or create `committee/v5/RESPONSE.md`. It gives one row per numbered item from each v5 reviewer: accepted / partly / declined, with a one-line reason.
- Non-blocking nitpicks may be declined with a one-line reason.
- Keep the plan's length ≤ draft 5. No locked rule changes; the deviations are DECLARED, not hidden.

## Sol BLOCKER 1: scope C1 to what the evidence can show (§3 X3/X4, §7)
- **Criterion 2 is an operational harm screen, not a non-inferiority test.**
  - State the W and L counts.
  - State the seed conditioning. Changed-set membership is defined by X1's calibration seed, which C1 shares and X3 replaces.
  - On a pass the memo says "did not trigger the harm screen (W/L = …)", not "excludes large harm".
  - Keep the locked arithmetic unchanged.
- **Deployment scope.**
  - Fresh accuracy evidence for C1 covers S2 (CS(a+b) = 52 S2 fits, plus CS(c) and CS(d)) and only 1 fresh S1 fit. X4d is S1 p = 5,000 timing on 8 archived fits; its accuracy is descriptive.
  - The plan therefore recommends C1, IF it passes, with this scope stated. A blanket deployment (including S1-type regimes) is flagged as an **OWNER RULING** item in the memo. The plan writes the question the owner must answer, in one sentence.
- **Timing.** The final readout uses the locked criterion 5 for BOTH S2 and X4d.

## Sol BLOCKER 2: execution record for X4, declared deviations (§3 X3/X4, new short "Execution record" paragraph)
Record these facts from `LEAD_STATE.md` and `experiments/X1/STATUS.md`:
1. **Count correction (not a deviation).** CS(a) is 43 → 42; CS(b) = 11, CS(d) = 25.
2. **Cost deviation, X4b.**
   - The upper estimate was 3; the 25% stop was 3.75.
   - The overrun was seen at 7.3 billed, after all 20 tasks were submitted and 11 were done.
   - The lead raised the hard stop to 12 so that the identity check would complete. It was reported to the manager at once.
   - Final billed: about 11. Identity: PASS 20/20.
   - The cause was an estimate error: the non-changed fits include tier-1 escalations.
3. **Sequencing deviation.**
   - The spec order was: X4b and X4a/X3 on CS(a) first; then b, c, d as they land; X4d last.
   - Actual:
     - X4a and X3 were submitted on CS(a+b) together (b had already landed);
     - X4d was submitted at the same time as X4a/X3, not last;
     - X4c was submitted when d completed;
     - all of this happened BEFORE the CS(a) interim-stop readout.
   - Consequence: if the interim stop fires, X4 stops, C1 is not recommended, and the compute already released (X4a CS(b), X4c, X4d) is a sunk cost that is reported and not used to rescue C1.
4. **Interim-stop evaluation.** State the time, the result per criterion (1, 5, and C1 vs X3 L − W per rule with the sign p), and which jobs had been released by then. The lead supplies the readout in `experiments/X4/INTERIM_CSa.md` when X3 CS(a) completes. Until then, leave a marked placeholder that the lead will check.
5. **S1 slice cost.** Estimate 18; final 20.9; HQ cap 25.

## Non-blocking items (adopt unless you give a one-line reason)
**X2 inference and reader (Sol 3, Opus 1, Neon 1)**
- Report P1 as a test under conditional sign symmetry, with the stratified result as sensitivity.
- P2 is an observed threshold and the G2 gates are point screens. The bootstrap interval is descriptive, computed after selection.
- Describe the freeze as "**designer-blind**": the lead had seen the tranche-a scoreboard before the lock.
- The official reader is `experiments/X2/x2_rule_v5_official.R`, sha256 aa9ce524e8511a9866231fc82a12a51da7fc680e007300d5508cf8dc97ef37f2. It is A's script fb971590 plus the verifier's `26_fix.diff`, which adds §9 and W/L by cell and changes no gate; VERIFY_26 records it.
- The reader takes one records root, so all strata are merged into one root before the read.
- The §10 extras come from the companion scripts, as reported-only output.

**Timing disclosure (Opus 2).** State that the X1 a+b, X1 d and S1-slice scoreboards existed before B signed draft 5, and that no post-lock edit depends on outcomes. Name the post-lock edits: the count correction, the cost lines, and the fix-E wording.

**Actual costs (Opus 3).**
- b: 137.5 against 121.
- S1 slice: 20.9.
- ASI_fresh: about 37 against 51.
- X4b: about 11.
- X4c: 2.5.
- X4a CS(a+b): 13.2.
- X3: about 35 (projected).
- X4d: about 46 (projected).
- Package totals are recomputed from these.

**Fix E (Neon 2, Opus 3)**
- §2 should say: "the 526 reported points below the list bound (including all 269 raw gaps > 1 nat) become 0".
- The lower-limit projection is not gated on "completed". The exact branch also takes max(), at `v3_run.R:281`, which is valid because log_Z_list ≤ log_Z.
- The projected lower limit equals the list bound in 13,598 of 13,600 fits. Say so.

**Materiality in suite terms (Opus 3).** Express option 1's expected gain against whole-suite denominators, e.g. about +67 of 12,000 S2 fits, beside the stratum figures.

**C1 criterion 3 (Neon 3).** Report the mean paired Hamming difference within CS(a+b+c) beside the locked 560-fit gate, so the dilution is visible. Note that criterion 4 simplifies to (# C1) ≤ (# X3) + 3.

**Diagnostic-claim limits (Sol 4).**
- A-15 × A-23 at ν = 6: 51 of 60 R2 wins have d ≥ 0, and 9 have d < 0, 4 of them at d ≤ −1. State that a negative mode gap rules out an exact R1 but not an exact R2.
- Describe the opposite-direction near-ties as a pattern seen in the screens.
- Restrict the necessary-condition claim to its theoretical target; the t² rule and the eigenvalue search are empirical proxies.
- Q1 measures terminal occupancy, and tier changes alter more than N.
- Describe missed bridge mass as a plausible explanation, and report 63 of 250 gaps closed.

**Q2 caveats (Neon 4, Sol 4).** The screen finds pure g-prior local modes without the unit ridge, not SMC PIPs. c = 9 is a proxy within the g-prior family for Griffin's independent slab V = 9I.
