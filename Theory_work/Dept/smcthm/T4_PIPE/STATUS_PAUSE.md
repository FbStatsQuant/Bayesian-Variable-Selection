# T4_PIPE: paused after round 4 (stop rule: 4-round limit reached with 1 IMPORTANT open)

Checkpoint: `round4/UNIFIED.md` (dept/theory-smcthm). `THM4.md` NOT updated (the process has not stopped).

**Open (1 IMPORTANT, J4-1, `round4/JUDGE_RULINGS.md`):** §3.1, comment after Lemma 2 (UNIFIED.md line 267) says that
under another resampling scheme the $N$ terms of a stage "would not be conditionally independent". False for residual
and stratified resampling (offspring independent, not identically distributed). Fix: one-sentence replacement, "need
not be conditionally iid with law $\Phi_t$", exact text in the rulings. No statement, lemma or proof step changes.

**Trajectory.** Important items per round: 25 → 4 → 1 → 1, each round's fixes all confirmed resolved. No round found
a false inequality in parts 1–4 or Remark 4.1. Round 4: CA and CN no remarks; CF 2 minor; judge ruled CF4-1 IMPORTANT
on the same standard as J3-1 (a false general sentence).

**Disagreements.** Provers vs council: none on the mathematics. Provers diverged in rounds 2–3 only on added side
claims by Prover-F (a strictness claim false at $N=1$; a necessity claim in (I3)); the chooser picked Prover-A both
times. Council vs judge: the council self-tagged J4-1's source as minor; the judge ruled it IMPORTANT.

**Remaining open points recorded in the proof (§5, not blocking):** O1 (iv) code-review scope; O2 1M engine not
covered; O3 sharpness for the method's own moves; O4 Remark 4.0 empirical sentence rests on START_MASS arithmetic;
O5 floating point; O6 CLT covariance not simplified.

**Recommendation.** Authorise the manager to apply J4-1's exact replacement text verbatim, drop the change tables
(CF4-2), and put the result into THM4.md as the final proof, with the judge confirming the one sentence. No new round.
