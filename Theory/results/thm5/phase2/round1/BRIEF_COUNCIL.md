# Theorem 5, PHASE 2, round 1: council brief (full review)

You are one of three independent council members (same seats as phase 1); you do not see the other reviews.
**Do not edit the proof.** Binding: `Docs/HQ/THEORY_PROTOCOL.md`, "Phase 2" and "Safe stop".

- Proof under review: `Theory_work/Dept/t5/phase2/round1/MERGED.md` (worktree `C:\Users\felip\BVS-wt\T5`).
- Signed statement: `Theory_work/Dept/t5/phase1b/PROPOSAL_FINAL.md`, MINUS the parts the owner removed on 2026-12-06
  (PathSearch / Corollary S case SP-1; rows L-38, L-42 withdrawn), with cap $u=16$ and check (H) + closure as
  post-processing. Phase-2 scope: `phase1b/round2/JUDGE_RULINGS.md`. Ledger rows used (main): L-01…L-07, L-11…L-41
  (L-38 and L-42 withdrawn). Inputs: `Theory_work/Dept/t4/THM4.md`; Theorem 2(b)/Corollary 1 as signed
  (`Theory_work/Dept/t2/phase1/PROPOSAL_FINAL.md`). Citations: `phase1b/round1/CITE_VERIFY.md`.
  Do NOT read `phase2/round1/DRAFT_*.md` or other reviews.

## Check
1. **Frozen text:** statement, notes and the ledger texts verbatim as signed, with only the four owner substitutions
   listed in the merge notes (flag any other change: it goes back to phase 1). Is the "Borel reading" (§9 item 1)
   a reading or a change?
2. **Correctness:** every step of Theorem T (parts 1–5), C1, Corollary G, Lemma D, Lemma C at
   $C_{\rm cert}(16)=5\sqrt2$, C2 (i), (i′), (ii), Corollary S (SP-0) and Corollary V; Proposition X / the
   counterexample of note (i). Give the failing step or a counterexample. The merger did not re-read Prover-A's
   §§1–3, §§4.2–4.3 line by line, so check §4.2–4.3 independently.
3. **Completeness:** every lemma proved in the file, an input from another theorem (exact location), or a verified
   citation (V-1…V-3); boundary cases (§8); constants and onsets as signed; RG-5 (§6) correctly kept out of the proof.
4. The elementary facts of §4.9: does any need more?

## Output
Write ONLY the file named in your task. First line `Overall: <one sentence>`. Numbered remarks `<SEAT>-1`, … with
location, problem, why it matters, concrete fix, suggested level `[important]`/`[minor]`. Do not commit or push.
