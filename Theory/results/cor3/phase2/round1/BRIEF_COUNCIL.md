# Corollary 3, PHASE 2, round 1: council brief (full review)

You are one of three independent council members (same seats as phase 1); you do not see the other reviews.
**Do not edit the proof.** Binding: `Docs/HQ/THEORY_PROTOCOL.md`, "Phase 2" and "Safe stop".

- Proof under review: `Theory_work/Dept/cor3/phase2/round1/MERGED.md` (worktree `C:\Users\felip\BVS-wt\COR3`).
- Signed statement: `Theory_work/Dept/cor3/phase1/PROPOSAL_FINAL.md` (signed by HQ under owner delegation 2026-12-06,
  incl. the sign-off fixes to note 5 and O-8). Lemma D⁺ ACCEPTED as pinned (§3.4 there): it is consumed, not re-proved;
  check only that its use matches the pinned lines. Ledger L-01…L-10 (main). Inputs: Theorem 3 = Thm M, Corollary 2 =
  Cor M1 with A9′ ([LS] v1.1) and their proof files as cited. Citations: `phase1/round1/CITE_VERIFY.md` (with the (A6)
  erratum), `phase1/round2/CITE_VERIFY.md`. Do NOT read `DRAFT_*.md` or other reviews.

## Check
1. **Frozen text:** statement, notes and the ten ledger texts verbatim as signed (flag any change: it goes back to
   phase 1). Are the three "open readings" (note 4 non-empty target; note 5 centred candidates per model; note 7 via the
   iterated-logarithm lemma) readings or changes?
2. **Correctness:** every step of (I-a), (I-b), (II-a) (the headline, through Lemma D⁺), (II-b), and the notes that
   assert something (1, 2, 4, 5 as reworded, 7, 8); the sharpness proposition (O-5) and the constants (O-6:
   $C_L=162L^2$, $C_R=\{(24+32\bar\kappa)s_{\mathcal C}+4\bar\kappa\}/\varphi^2$, …). Give the failing step or a counterexample.
3. **Completeness:** every lemma proved in the file, an input from another theorem (exact location), Lemma D⁺ as
   pinned, or a verified citation; boundary cases; nothing uses B1.
4. The elementary facts used without proof: does any need writing out?

## Output
Write ONLY the file named in your task. First line `Overall: <one sentence>`. Numbered remarks `<SEAT>-1`, … with
location, problem, why it matters, concrete fix, suggested level `[important]`/`[minor]`. Do not commit or push.
