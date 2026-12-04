# Theorem 4 proof pipeline: council brief (round 4)

You are one of three independent council members. Review the draft below. You do not see the other reviews and they
do not see yours. **Do not edit the draft.**

- Draft under review: `Theory_work/Dept/smcthm/T4_PIPE/round4/UNIFIED.md` (worktree `C:\Users\felip\BVS-wt\T4`,
  branch `dept/theory-smcthm`).
- Context you may read: `Theory_work/Dept/smcthm/THM4.md`, `DRAFT.md`, `RULINGS.md`, `CITATIONS.md`,
  `astra/A2_DERIVATION.md`, `inputs/`, and the SMC engine code read-only. You may read `round1/`–`round3/` JUDGE_RULINGS.md and PACKAGE.md to check that fixes J1-1..J1-10, J2-1..J2-4 and J3-1 are resolved. Do NOT read other files in `T4_PIPE/`
  (other drafts, verdicts, reviews) except this brief.

## What to check
1. **Correctness.** Every step of the proofs of parts 1–4 and Remark 4.1: is each claim true, each inequality valid,
   each constant right? Give a counterexample or the failing step where you can.
2. **Completeness.** Gaps, hand-waving, missing cases (degenerate data, ties, $T$, $L$, $R=1$, dependence between
   islands, the size cap), unproved imports.
3. **Model fidelity.** Does the mathematical algorithm match what the engine does?
4. **Statement.** Is each part true as stated, readable on its own, and not weaker than the proof supports
   (sharpness)? Are any changes to the original statement justified?
5. **Citations.** Exact and checkable (author, year, theorem number). Flag any you cannot verify.

## Output
Write your review ONLY to the file named in your task. Format:
- First line: `Overall: <one sentence>`.
- Numbered remarks `<SEAT>-1`, `<SEAT>-2`, … Each remark: location (section/equation), the problem, why it matters,
  and a concrete fix. Mark each with your own suggested level, `[important]` or `[minor]`; the judge decides.
- Markdown with LaTeX math. Do not edit any other file; do not commit or push.
