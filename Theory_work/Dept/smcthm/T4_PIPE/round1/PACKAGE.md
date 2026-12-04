# Round 1 → round 2 revision package (to Prover-A and Prover-F)

Judge ruling (round1/JUDGE_RULINGS.md): IMPORTANT 25, NITPICK 2 (CF-9, CN-2 dropped). No remark finds a false
inequality in parts 1–4 or Remark 4.1. The 25 IMPORTANT remarks merge into ten required fixes, J1-1 to J1-10.

**Base text:** `round1/UNIFIED.md` (the reviewed draft). Each prover revises it **independently** into its own round-2
draft. Do not read the other prover's round-2 draft.

**Fixes required (exact wording in `round1/JUDGE_RULINGS.md`, section "Required fixes"; source remarks in
`round1/REVIEW_CF.md`, `REVIEW_CA.md`, `REVIEW_CN.md`, which you may now read):**
- J1-1: $\gamma$ used for two objects; rename the §3.2 measures to $\Gamma_s$ and fix the Lemma 5 display.
- J1-2: interruption convention: guarded run under (I1)–(I4); define "completes"; list all stop routes; drop "memory";
  give the reading for parts 1–2.
- J1-3: close O1 (i)–(iii) with code line ranges; three new rows in the match table; "Lemma 2" → "Lemma 3".
- J1-4: block tables $r_b(U)$, $e_b(j)$ restricted to $|U|\le K$.
- J1-5: (R1) := $\operatorname{Var}(\hat Z_r/Z)\le(M_n-1)\{1-(1-1/N)^T\}$; point to it from part 2; fix sharpness wording
  in O3 and checks 3–4.
- J1-6: (R3) carries the order-$1/N$ bias bound $M_n\sqrt{T(T+1)(M_n-1)}/N$, as a minimum with the current one.
- J1-7: Remark 4.0: pooled $\hat Z$ bound; sharpness among laws on $(0,M_n]$ with mean one; $N$ in the "close to one"
  sentence; check 7 rounds lower bounds down ($e^{1.060}=2.886$).
- J1-8: Remark 4.2 **stays in scope** (manager's decision; it goes into THM4.md): restate as a plug-in, conditional value,
  with the 1M-engine caveat and the occupancy-estimate basis of $M_n\ge2.5\times10^9$.
- J1-9: drop the covariance identification that cites SOL_VERDICT.md; put the short verification against Chopin (2004)
  eqs. (9)–(10) in the text; close O8. If you cannot open the paper, say so and list it under unreachable sources
  with full reference and DOI (10.1214/009053604000000698).
- J1-10: close O7; record textbook theorem numbers as verified only if you verified them; for Boucheron–Lugosi–Massart
  cite Lemma 2.2 by number only (section/page disputed); rewrite the "Unreachable sources" paragraph.

Nitpicks are not required. Do not reopen settled mathematics unless a fix forces it; if it does, say so.
