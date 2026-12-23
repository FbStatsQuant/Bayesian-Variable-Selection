# Corollary 2G (B1), PHASE 2, round 2: council brief (fix-check)

From round 2 on, **the council only checks whether the approved issues were fixed. A new issue is allowed only if it
breaks a statement or a proof step.** Do not edit the proof.

- Proof: `Theory_work/Dept/b1/phase2/round2/MERGED.md` (worktree `C:\Users\felip\BVS-wt\B1`).
- Approved issues: `round1/JUDGE_RULINGS.md`: required fixes **J7-1** ((FG) defined verbatim before Prop. 5.1), **J7-2**
  (Lemma 4.2: single scaling; $2\le p_{\rm ret}<p$), **J7-3** (Part I thresholds: $c_w\log n\ge s$; (a)–(c) for every
  $n\ge n_{\rm I}$), **J7-4** (Remark 2: reference size bound as Lemma 6.1 — via L-SIZE-S, L-SCALE, L-DES, [P1] — the
  bridge Prop. 6.3 with exact levels, the head sentence, the full-cap case), **J7-5** ((U2), (F$_\lambda$) and every
  "the proof of a cited lemma goes through" written out), the 11 nitpicks, and the "about 240" reading note under §A.
- §A (the signed statement), the (FG) definition and the ledger texts must be verbatim (check by script). Check that
  Lemma 6.1 uses each checked lemma only as stated, and that the extra written-out steps are correct.
- You may read `round1/` (MERGED, your own review, JUDGE_RULINGS), the ledger and the cited proof files. Do NOT read the
  round-2 drafts or other reviews.

## Output
Write ONLY the file named in your task. First line `Overall: <one sentence>`. A table: item (J7-1…J7-5, each nitpick,
the reading note) | FIXED / NOT FIXED | one-line reason (location). Then, only if any, remarks `<SEAT>2-1`, … for a NOT
FIXED item or a new statement- or step-breaking issue, with location, problem, fix and `[important]`/`[minor]`. Do not
commit or push.
