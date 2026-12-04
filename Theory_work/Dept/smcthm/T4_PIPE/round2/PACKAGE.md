# Round 2 → round 3 revision package (to Prover-A and Prover-F)

Round 2: Sol ruled the two revisions DIVERGENT (round2/SOL_VERDICT.md); a fresh chooser picked Prover-A's
(round2/CHOICE.md). Council on round2/DRAFT_A.md: CF 5, CA 4, CN 0 remarks. Judge (round2/JUDGE_RULINGS.md):
IMPORTANT 4, NITPICK 5 (CF2-1..CF2-5 dropped). All J1 fixes resolved; no false inequality found.

**Base text:** `round2/DRAFT_A.md`. Each prover revises it **independently** into its own round-3 draft. Do not read
the other prover's round-3 draft. You may read everything in `round1/` and `round2/`.

**Fixes required (exact wording in `round2/JUDGE_RULINGS.md`, "Required fixes"; source remarks in `round2/REVIEW_CA.md`):**
- J2-1 (CA2-1): (R1) is sharp in the class the proof covers. Replace "a matching lower bound for $T>1$ is open" (O3,
  check 3) with the sharpness statement and its short proof (identity moves, first $T-1$ grid steps tending to zero,
  two-point weights; limiting variance $(M-1)(1-a)\{1-(1-1/N)^T\}$). Narrow O3 to the method's own moves on regression
  targets.
- J2-2 (CA2-2): Remark 4.2: restore the sentence that $M_n$ can grow exponentially under Theorem 2(b) (equicorrelated
  example), with its status ("derived twice, not yet reviewed, not proved here"), and record it in C7; or record the
  deletion and the reason in C7.
- J2-3 (CA2-3): (I3): independence of successive $\pi_0$ calls holds within one island; add "within one island" in (I3)
  and "of that island's stream" in §1.6.
- J2-4 (CA2-4): Remark 4.1(a): write the two-sided tail $\lvert\hat Z/Z-1\rvert$, as (3.4) proves; add "for every
  $v>0$" to (R2).

Nitpicks are not required; you may fold in CF2-1..CF2-5 if they cost one line each. Do not reopen settled mathematics.
Do not claim strict improvements or exclusions that fail at boundary cases ($N=1$, $M_n=1$, ties at $1/2$): round 2
diverged on exactly that.
