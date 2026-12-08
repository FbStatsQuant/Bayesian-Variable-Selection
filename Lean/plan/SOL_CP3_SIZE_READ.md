Verdict — PASS-WITH-MINORS
Score — 9.8/10
Blocking findings — 0

# Sol-1 CP3 audit — THM1_SIZE

- **Note — CP1 identity.** The entire `ThmD/Proof.lean` blob is identical at `d8d681e3`,
  `92625225` and checkout HEAD `aa23aac3`. Between CP1 and the audited commit, only `DECISIONS.md`
  and `LOG.md` changed to record HQ approval. HEAD adds the CP3 evidence file.
  (Lean/SmcBvs/ThmD/Proof.lean:45,266; Lean/DECISIONS.md:17; Lean/LOG.md:140; Lean/CP3_thm1_size.md:3)

- **Note — Signed event, levels and hypotheses.** Both joint declarations use one `postProb` for the
  strict distance-or-size event. The size comparison uses the draw's `S.card` and the row-specific
  population support `(tr.S0 n).card`. The outer failure event includes every `Exceptional D`, and
  both levels are `n ^ (-(cH * M))`. A1–A6 are explicit, with A4's moment conditions and the local
  A4/A5 window in the companion. The Bayes posterior, distance, radius and assumption definitions
  match the presize baseline. The recorded D1–D3, S1 and V1 conventions account for the existing
  presentation and scope differences.
  (origin/main:Theory_work/Dept/t1/THM1.md:55–74,156–161,186–193; Lean/SmcBvs/ThmD/Proof.lean:45–57,266–276;
  Lean/SmcBvs/Model/Data.lean:52; Lean/SmcBvs/Model/Truth.lean:41; Lean/SmcBvs/Assumptions/Basic.lean:24–67;
  Lean/SmcBvs/Hellinger/Basic.lean:22–32; Lean/SmcBvs/Posterior/Basic.lean:35–50; Lean/PAPER_DELTA.md:15–21)

- **Note — Witnesses and onset.** Both declarations bind positive `C1` before `L`, then bind
  positive `cH` and `M0 ≥ 1` before the laws. The proof gets `Cs` without `L` and uses
  `C1 = 33 / Cs ^ 2`. The companion selects `N : ℝ → ℕ` before the laws. For each fixed
  `M ≥ M0`, the main proof takes `n0 = max (N M) (max nc1 nc2)` using only the onsets at `Cq s A * M + 1`.
  (origin/main:Theory_work/Dept/t1/THM1.md:69–74,114–119,933–940;
  Lean/SmcBvs/ThmD/Proof.lean:45–53,60–75,266–293)

- **Note — Presize declarations.** I compared the full declaration headers through the conclusion.
  Both density-only statements match tag `lean-thm1-v1-presize` (`721cbf6f`) verbatim after the
  `_density` renames. Posterior and outer-measure monotonicity preserve the witnesses.
  (Lean/SmcBvs/ThmD/Proof.lean:295–341; Lean/CP1_thm1_size.md:43–45)

- **Note — Proof and non-vacuity.** DIST-1 converts the ceiling in `badX` to the real-valued size
  bound and uses the population-support equality. The affine reduction preserves the whole event,
  carrying exceptional data through its own branch. The existing Gaussian examples satisfy A1–A6
  for every admitted constant tuple, with an additional nonzero-signal example for `s ≥ 1`.
  Their global A4/A5 hypotheses supply the companion's window for all sufficiently large `n`.
  The changed Lean sources contain no `sorry`, `admit`, `native_decide`, `axiom`, `implemented_by`,
  `@[extern]`, `unsafe`, or checking overrides such as `debug.skipKernelTC`.
  (Lean/SmcBvs/Dist/Dist1.lean:48–91,231–240; Lean/SmcBvs/ThmD/Proof.lean:178–222,287–293;
  Lean/SmcBvs/ThmD/NonVacuity.lean:205–213,291–306; Lean/lakefile.toml:11–12)

- **Note — Build evidence.** `MAINS` covers all four declarations. Compared with presize, the audit
  logic is identical apart from expanding `MAINS` and using Slurm's existing CPU allocation.
  The recorded NOTS final-mode run at `92625225` finished all 9000 jobs and reports zero `sorry`,
  `admit`, `native_decide`, and `axiom` matches. All four axiom reports list exactly
  `propext`, `Classical.choice`, and `Quot.sound`. This audit reviewed the recorded run.
  (Lean/scripts/check.sh:14–29,34–81; Lean/CP3_thm1_size.md:18–44; Lean/tasks/COMMON.md:13–21)

- **Minor — Status entry.** `STATUS.md` still marks the NOTS run pending. CP1 records that as the
  historical CP1 state, while CP3 records the final-mode pass. Update the live status with the
  completed run and its CP3 reference.
  (Lean/STATUS.md:37; Lean/CP1_thm1_size.md:96–98; Lean/CP3_thm1_size.md:18–44)
