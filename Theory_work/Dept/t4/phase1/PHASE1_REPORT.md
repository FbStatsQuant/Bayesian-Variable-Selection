# Theorem 4 (protocol run): phase 1 report — SAFE STOP reached, waiting for the owner

**Proposal:** `phase1/round2/MERGED.md` (dept/theory-t4). **Rounds used:** 2 of 5.

**Statement.** THM4.md (final, 7eda85a2) parts 1–4 kept; additions:
- part 2: one-sided evidence tails and a pooled tail for independent islands;
- part 3: a second simultaneous bound $2\sqrt{(T+1)M_n\ell/N}$ (particles needed grow like $M_n$, not $M_n^2$), with a
  mean-square and bias bound for the inclusion estimates;
- part 5 (was Remark 4.1): the $N\to\infty$ limit; random calibration covered for parts 1–4, part 5 by its own sentence;
- guarded delivery stated as a comparison of two ideal runs (time-guard row L-27);
- the 1M-engine numerical remarks left out; the 1M engine is not covered.

**Assumptions (ledger, main ae50b15d): 12, all "passed", all route F (Fundamental).** L-11 exact arithmetic, L-12 ideal
random numbers (both stated idealisations: the engine does not meet them literally), L-13 exact block sampling, L-14
frozen calibration, L-15 uninterrupted experiment, L-17 valid data, L-22 multinomial resampling, L-23 independent
moves, L-24 the moves, L-25 recording, L-26 scoring, L-27 time guard. L-22/L-23 also have verified literature support
(Chopin 2004; Marion–Mathews–Schmidler arXiv v3). Removed: L-16, L-18–L-21 (scope/duplicates). v3 conformance checked
line by line at tag method-v3.1.1-listpip. No empirical premise.

**Safe-stop conditions (protocol):** judge: all approved issues resolved, nothing theorem-breaking in round 2 ✓; every
assumption passed in the ledger ✓; the sketch uses every assumption ✓; Haiku ledger check CLEAN (`LEDGER_CHECK.md`) ✓;
**owner approval: pending.**

**Phase 2 (needed: the statement changed).** Prove the new part-3 lemma (Lemma 9) and the pooled tail; measurability
details of part 5 under random calibration; write out the score/prior formulas taken from THM4.md §1.1.
Optional owner fetch: journal version of Marion–Mathews–Schmidler 2023, DOI 10.1214/23-AOS2295 (no route depends on it).
