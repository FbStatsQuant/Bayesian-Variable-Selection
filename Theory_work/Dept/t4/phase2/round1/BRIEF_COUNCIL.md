# Theorem 4 (protocol run), PHASE 2, round 1: council brief

You are one of three independent council members (same seats as phase 1). You do not see the other reviews.
**Do not edit the proof.** Binding: `Docs/HQ/THEORY_PROTOCOL.md`, "Phase 2" and "Safe stop".

- Proof under review: `Theory_work/Dept/t4/phase2/round1/MERGED.md` (worktree `C:\Users\felip\BVS-wt\T4P`).
- Approved statement and assumptions: `phase1/round2/MERGED.md` and `Theory_work/LEDGER.md` (main ae50b15d).
- Citation record: `phase2/round1/CITE_VERIFY.md` (and `phase1/round1/CITE_VERIFY.md`).
- You may read the v3 engine source and the final `THM4.md` (`git show 7eda85a2:Theory_work/Dept/smcthm/THM4.md`).
  Do NOT read `DRAFT_A.md`, `DRAFT_F.md` or other reviews.

## Check
1. **Statement and assumptions unchanged:** word for word as approved (any change must go back to phase 1: flag it).
2. **Correctness:** every step of parts 1–5, including Lemma 9 (new part-3 bound), the pooled evidence tails, Lemma 11,
   part 5 under random calibration and its measurability, guarded delivery. Give the failing step or a counterexample.
3. **Completeness:** every lemma proved here, an input from another theorem, or a verified citation. Gaps, hand-waving,
   boundary cases ($N=1$, $T=1$, $R=1$, $M_n=1$, $p=1$).
4. **Open points O1 and O5:** is (M4) a reading of rows I1–I2 or a new assumption? Do any of the standard facts listed
   in O5 need a citation?

## Output
Write ONLY the file named in your task. First line `Overall: <one sentence>`. Numbered remarks `<SEAT>-1`, … with
location, problem, why it matters, concrete fix, and your suggested level `[important]` or `[minor]`. Do not commit or push.
