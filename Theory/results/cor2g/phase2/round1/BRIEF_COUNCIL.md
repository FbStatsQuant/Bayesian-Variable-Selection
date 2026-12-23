# Corollary 2G (B1), PHASE 2, round 1: council brief (full review)

You are one of three independent council members (same seats as phase 1); you do not see the other reviews.
**Do not edit the proof.** Binding: `Docs/HQ/THEORY_PROTOCOL.md`, "Phase 2" and "Safe stop".

- Proof under review: `Theory_work/Dept/b1/phase2/round1/MERGED.md` (worktree `C:\Users\felip\BVS-wt\B1`).
- Signed statement: `Theory_work/Dept/b1/phase1/PROPOSAL_FINAL.md` (signed by HQ under owner delegation 2026-12-06;
  Option A, $\varkappa$ fixed; Part II families (FG-0), (FG-H), (FJ)). Ledger L-01…L-10, L-28…L-33, L-43 (main).
  Inputs: the wave2/Wave3 proof files as cited. Citations: `phase1/round1/CITE_VERIFY.md`, `phase1/round2/CITE_VERIFY.md`.
  Do NOT read `DRAFT_*.md` or other reviews.

## Check
1. **Frozen text:** statement, notes and the ledger texts verbatim as signed (flag any change: it goes back to phase 1).
   Is the "about 240" reading note a reading or a change?
2. **Correctness:** every step, with priority on the advisers' carry-forward: **the full re-run of the two Part I cores**
   (size-capped posterior; Lemma SC with tail radius $16\varkappa(2d+x)$; the window inequality replacing Lemma T; the
   selection noise bound giving $C_{\rm sel}(s,A,\varkappa)$), **§5.2 steps 2–4 and the Fourier bound** (three-term sum,
   Gaussian smoothing), the transfer lemma and family proposition for (FG-0), (FG-H), (FJ), the lattice and
   sign-design failures, and **the counterexample** (two-sided log odds $\{A(v-1)-\tfrac12+o_P(1)\}\log n$; the upper
   bound is new in the merge). Give the failing step or a counterexample.
3. **Completeness:** every lemma proved in the file, an input from another theorem (exact location), or a verified
   citation; textbook facts used (Hoeffding, Fourier inversion, Plancherel, Riemann–Lebesgue): say if any needs a record
   or a proof; boundary cases; (R2)/L-30's justification kept visible; Theorem 5's bridge stated not to chain to Part I.
4. The elementary facts used without proof: does any need writing out?

## Output
Write ONLY the file named in your task. First line `Overall: <one sentence>`. Numbered remarks `<SEAT>-1`, … with
location, problem, why it matters, concrete fix, suggested level `[important]`/`[minor]`. Do not commit or push.
