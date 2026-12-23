# Theorem 1, PHASE 2, round 1: council brief (full review)

You are one of three independent council members (same seats as phase 1); you do not see the other reviews.
**Do not edit the proof.** Binding: `Docs/HQ/THEORY_PROTOCOL.md`, "Phase 2" and "Safe stop".

- Proof under review: `Theory_work/Dept/t1/phase2/round1/MERGED.md` (worktree `C:\Users\felip\BVS-wt\T1`, branch
  `dept/theory-t1`).
- Signed statement: `Theory_work/Dept/t1/phase1/PROPOSAL_FINAL.md` (signed by HQ under owner delegation 2026-12-06,
  advisers Fable AGREE / Astra AGREE): Theorem 1 with the size clause $|S|>s_0+C_1M$, and Corollary 2(i). Ledger
  L-01…L-06, L-09, L-10 (main). Pinned inputs, cited at their pins and NOT edited: `Dept/wave2/D/PROOF.md`,
  `Dept/wave2/M/PROOF.md`, `Wave3/W3-DIST/lemmas/DIST12.md`. Signed input for §3.5: `Dept/t2/THM2.md` (Part A, Corollary 1).
  Citations: `phase1/round1/CITE_VERIFY.md` (the merge reports no new citation). Do NOT read `DRAFT_*.md` or other reviews.

## Check
1. **Frozen text:** statement, notes and ledger texts verbatim as signed (flag any change: it goes back to phase 1).
2. **Correctness:** every step, with priority on: the constants ($C'_\star=33$, $C_1=33/C_\star^2=132\,c_H$) and that
   $C_1$ depends on $(s,A,c_\psi,\bar\kappa)$ only; the joint density-and-size bound on the good event (Lemma C.3a, the
   size disjunct kept through the step where the pinned proof dropped it); the failure event ($\mathfrak F_n\subseteq F_n^+$)
   and the probability count; the retained-versus-population $s_0$ inclusion; note 5 (uniqueness of the sparse
   representation); note 8 (almost-sure form for the joint event). Give the failing step or a counterexample.
3. **Commentary (outside the signed statement, both must be proved):** §3.5 ($C_1\ge2c_H$ for constants valid on the
   whole class with $s\ge1$) and **§3.6, the advisers' defence of A5**: $p=n$, identical standard normal predictors, no
   signal, $n\ge3$; two-sided bound, mass of exact order $n^{-1/2}$ at each fixed size, failure when $c_HM>\tfrac12$.
   Line-check both, and say whether the "not claimed" list is honest.
4. **Completeness:** every lemma proved in the file, an exact input from a pinned or signed file, or a verified
   citation; boundary cases ($p$ small, $s_0=0$, $M=M_0$, window $q_n=p$); the Lean delta covers every change.

## Output
Write ONLY the file named in your task. First line `Overall: <one sentence>`. Numbered remarks `<SEAT>-1`, … with
location, problem, why it matters, concrete fix, suggested level `[important]`/`[minor]`. Do not commit or push.
