# T5U (Theorem 5 unified proposal), round 1: council brief

You are one of three independent council members; you do not see the other reviews. **Do not edit the proposal.**
This is a **proposal stage** for the owner's benefit-versus-cost decision (no formal proof yet).

- Proposal: `Theory_work/Dept/t5u/round1/PROPOSAL.md` (worktree `C:\Users\felip\BVS-wt\T5U`, branch `dept/theory-t5u`).
- The brief it answers: `Theory_work/Dept/t5u/round1/BRIEF_THEORISTS.md` (incl. the owner's addendum on Theorem 4 grades).
- Citation record (being written in parallel by the Sonnet verifier): `Theory_work/Dept/t5u/round1/CITE_VERIFY.md`.
  Where a claim rests on a literature item, say whether it would stand or fall with that item; the judge reads the record.
- Context: the inputs listed in the theorists' brief; `Theory_work/Dept/t4/THM4.md`; `Theory_work/LEDGER.md`;
  `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md`; the v3 engine source (read-only).

## Check, per route (S, C, V, A and its options, hybrids) and for the core Theorem T
1. **Claims:** is each statement true as sketched? Give the failing step or a counterexample. In particular verify
   Theorem T, Theorem C1/C2, the stickiness and first-moment lemmas, and anything taken from the bridge reports (NEON.md
   overclaims in places).
2. **Assumptions:** tags against the ledger; credibility under the three tests; whether S1 AR(1) $\rho=0.6$ and the
   equicorrelated arm satisfy them.
3. **Engine changes and Theorem 4 grades:** are the grades (none / local / substantial), affected lemmas/rows, effort,
   and validation/rerun costs right? Is "engine untouched" true for the routes that claim it (scoring-only search)?
4. **Gain versus cost and the recommendation:** accurate and honest for the owner's decision? Anything overstated?

## Output
Write ONLY the file named in your task. First line `Overall: <one sentence>`. Numbered remarks `<SEAT>-1`, … with
location, problem, why it matters, concrete fix, and your suggested level `[important]`/`[minor]` (the judge decides).
Markdown with LaTeX. Do not commit or push.
