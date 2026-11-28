# Plan Council R3 — SOL
Commit reviewed: 0696fb7a8767e4650342df9ed98849421833d1c9
SCORE_STATEMENTS: 8.8 / 10   (bar 8.5)
SCORE_PLAN:       8.7 / 10   (bar 8.0)
OPEN BLOCKING: 0

## Fix verification (SOL-3/4/5/8 and Round 2 non-blocking notes)

| ID | Verdict | Evidence (file:line) | Remaining gap (if any) |
|---|---|---|---|
| SOL-3 | FIXED | LOCKED_STATEMENTS.md:308–324 distinguishes the fitted law, inclusion of strong projected effects and exact selection. The stand-in and cancellation examples describe the target support, with method-level claims expressly conditional on (ii)(a) or (ii)(b). MASTER_PROOF_PLAN.md:174–176 and TRANSCRIPTION_CHECKLIST.md:41 carry this distinction into the proof and writing workflow. | — |
| SOL-4 | FIXED | LOCKED_STATEMENTS.md:225–236 adds the sequence-specific A7′(b) onset n_β to the maximum for (b) and leaves (a) independent of it. LOCKED_STATEMENTS.md:306, MASTER_PROOF_PLAN.md:73–77 and TRANSCRIPTION_CHECKLIST.md:33 preserve that split. | — |
| SOL-5 | FIXED | MASTER_PROOF_PLAN.md:53 requires A3 for the common event, so retention of all columns gives p_ret=p≥2. Item (iv) derives (E) and (C) under A2/A6. Items (iii) and (v) retain the current-window A5 and clipped-union (ND) hypotheses. | — |
| SOL-8 | FIXED | MASTER_PROOF_PLAN.md:57 restores the centred, normalised fixed design, Gaussian response and energy hypotheses for Lemma S. The 1a′ tail, cutoff and normalisation now all use the reference size h=∣T∣, matching W3-POST/lemmas/L1a_size_tail.md:10–19. The exact-reference case and Lemma S's approximation-cost case retain distinct hypotheses. | — |
| SOL-9 | FIXED | LOCKED_STATEMENTS.md:134–136 treats a one-column candidate set as outside the proof domain and describes the triangular-array comparison as an impossibility of distinguishing two supports consistently. | — |
| Cor S1 supplement comparison | PARTLY FIXED | LOCKED_STATEMENTS.md:258–264 states the correct clipped-window criterion and limits the implication to the design conditions. | Non-blocking arithmetic in the added examples. See below. |
| SOL R2 note 1 | FIXED | LOCKED_STATEMENTS.md:98–99 states that the lower bound concerns uniform recovery over unknown support locations. | — |
| SOL R2 note 2 | FIXED | MASTER_PROOF_PLAN.md:99–103 applies Amendment A-2 on each subsequence with its actual s₀, checks feasibility of the replacement truth, and applies L-RAND on the completed pair's measurable event. | — |

## Regressions introduced by v0.5 (if any)

No blocking regressions in the changed statements or proof interfaces. The Cor S1 supplement examples at LOCKED_STATEMENTS.md:262–264 introduce one non-blocking error. The condition can hold when s>s₀. For example, at s=6, s₀=5 and A=2, C_q≈80.79 and C_q+1/log n≤81.71 for n≥3, below the old coefficient 90. Also, for s=s₀=1 and A=1.03, the sufficient inequality holds when log n is at least about 63.663, so “only for log n≥64” should read “for example, when log n≥64.” The criterion at lines 260–262 is correct and suffices on its own. This supplementary comparison does not affect either score.

## NON-BLOCKING NOTES (new points; outside the verdict)

- LOCKED_STATEMENTS.md:249–251 gives a uniform upper bound for the least onset n_β in Cor S1. Say “n_β is bounded above by a threshold depending only on (b̲, φ, A, s).” The least onset itself can vary with the effect and dimension sequences.
