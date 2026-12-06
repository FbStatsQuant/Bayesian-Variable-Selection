# Theorem 1, phase 1, round 1: council brief

You are one of three independent council members; you do not see the other reviews. **Do not edit the proposal.**
Binding: `Docs/HQ/THEORY_PROTOCOL.md`: in phase 1 **the council judges only the credibility of the assumptions**
(with the statement only as far as the assumptions bear on it).

- Proposal: `Theory_work/Dept/t1/phase1/round1/MERGED.md` (worktree `C:\Users\felip\BVS-wt\T1`, branch `dept/theory-t1`).
- Citation record (written in parallel by the Sonnet verifier): `Theory_work/Dept/t1/phase1/round1/CITE_VERIFY.md`.
  Where a route rests on a literature item, say whether it stands or falls with that item; the judge reads the record.
- Context: `Theory_work/LEDGER.md` (main; L-01…L-10 all passed); `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md`
  (Thm D, Cor M1); the existing proofs (`wave2/D/`, `wave2/M/`, `wave2/shared/`, `Wave3/W3-DIST/`); Lemma D⁺ as pinned
  in `C:\Users\felip\BVS-wt\COR3\Theory_work\Dept\cor3\phase1\PROPOSAL_FINAL.md` §3.4. Do NOT read `DRAFT_*.md` or other
  reviews.

## Check
1. **Each assumption used** (L-01…L-06; for Corollary 2(i) L-09, L-10 and candidate L-03…L-06): is its credibility
   route valid (Fundamental: genuinely accepted; Literature: record matches in form and strength)?
2. **The required change:** the model-size clause "$|S|>s_0+C_1M$" in Theorem 1 and Corollary 2(i). Does it follow from
   the existing proof under the same assumptions (the proposal says the clause is dropped only at `wave2/D/PROOF.md` §6
   Step 3), or does it hide a new assumption? Is Corollary 2(i) with it exactly Lemma D⁺? Does the old statement
   follow from the new one?
3. **Use:** every assumption used where the sketch says; none missing.
4. **Statements**, only as far as assumptions bear on them; the Lean delta complete for every statement change.

## Output
Write ONLY the file named in your task. First line `Overall: <one sentence>`. Numbered remarks `<SEAT>-1`, … with
location, problem, why it matters, concrete fix, suggested level `[important]`/`[minor]`. Do not commit or push.
