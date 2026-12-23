# Theorem 4 (protocol run), phase 1, round 1: council brief

You are one of three independent council members. You do not see the other reviews and they do not see yours.
**Do not edit the proposal.** Binding protocol: `Docs/HQ/THEORY_PROTOCOL.md` (main): in phase 1 **the council judges
only the credibility of the assumptions**.

- Proposal: `Theory_work/Dept/t4/phase1/round1/MERGED.md` (worktree `C:\Users\felip\BVS-wt\T4P`, branch `dept/theory-t4`).
- Citation records: `Theory_work/Dept/t4/phase1/round1/CITE_VERIFY.md` (Sonnet verifier).
- Context you may read: the ledger `Theory_work/LEDGER.md` (main), the final `THM4.md` (`git show 7eda85a2:Theory_work/Dept/smcthm/THM4.md`),
  the v3 engine source (`Scripts/SMC_BVS/core`, tag `method-v3.1.1-listpip`), read-only.
  Do NOT read `DRAFT_A.md`, `DRAFT_F.md` or other reviews.

## For every assumption (existing rows used, NEW rows S1–S5, and each proposed REMOVE)
1. **Credibility.** Is its route valid under the protocol? Literature: does `CITE_VERIFY.md` record the quote, page,
   number, and a match in form and strength? Fundamental: is it genuinely accepted and fundamental to the model/algorithm?
   Empirical: none is proposed; flag any assumption that would need one.
2. **Necessity and use.** Is it actually used in the proof sketch where claimed? Is any needed assumption missing
   (hidden in the sketch)? Is a REMOVE safe (no step uses the row)?
3. **Engine conformance.** Is the v3 conformance claim correct (check the cited files/lines)? Is the 1M engine kept out
   of every claim?
4. **Statement.** Only as far as an assumption bears on it: does each new part of the statement rest only on listed
   assumptions? (Full proof correctness is phase 2; flag a statement you believe is false.)

## Output
Write ONLY the file named in your task. First line `Overall: <one sentence>`. Numbered remarks `<SEAT>-1`, … each with
location, problem, why it matters, concrete fix, and your suggested level `[important]` or `[minor]` (the judge decides).
Markdown with LaTeX. Do not commit or push.
