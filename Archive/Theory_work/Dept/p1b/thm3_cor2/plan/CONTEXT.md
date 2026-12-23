# Pod 3 shared context (read first)

Repo checkout: C:\Users\felip\.t3\worktrees\Bayesian-Variable-Selection\t3-3f928899-72034809906d5e8c, branch
`theory/p1b-thm3-cor2` (= main 051224fe + STATE). Charter: `Theory_work/Dept/p1b/BRIEF.md` (read it).

**Goal of Phase 1B:** shorten the proofs of Theorem 3 (`thm:mis`) and Corollary 2 (`cor:many`) in
`Manuscript/jrssb_draft/appendix/A3_thm3.tex` (§A.4; 904 lines: Thm 3 ≈ l.1–568, Cor 2 ≈ l.569–751, notes and
complements l.752–904).

**Hard invariant:** statements and assumptions stay IDENTICAL word for word, including every printed constant and the
Lean statement locks (`SmcBvs.thm_mis` in `Lean/SmcBvs/ThmM/Statement.lean`; Cor 2 headers in `Lean/SmcBvs/Cor2/`).
Inside proofs: maximal reduction allowed (shorter routes, merged lemmas, cleaner events, simpler internal constants),
gated by readability (no "it can be shown") and by later clean Lean re-verification by the Lean Dept. Anything needing a
statement/assumption change is an OPTION for the Theory manager, never done.

**Pod edits only** A3_thm3.tex and `Theory_work/Dept/p1b/thm3_cor2/`. Nobody edits `Lean/`. Shared §A.1 items
(`appendix/A0*`, A1–A5) are not changed without the Theory manager's OK.

**Inputs**
- Frozen Lean: tag `lean-thm3-original` (afd0e99a; modules `Lean/SmcBvs/ThmM/*.lean`, ≈6.6k lines: PostP 1124, PopM0
  1123, LILCore 1076, LimitsF2 801, ScoreF1 551, PartI 504, PartIII 496, PartII 326, LIL 309, Statement 176, Proof 75);
  tag `lean-cor2-original` (d9f6abcb; `Lean/SmcBvs/Cor2/*`). Read with `git show <tag>:<path>`.
- Thm 3 verifier report: `git show 267e7dc2:Lean/verify/THM3_FABLE.md` (note N3: Lean proves only the UPPER
  Hartman–Wintner LIL half, which is all `A3:L` uses, while the paper's (I-6) quotes the two-sided equality → must be
  cleaned up INSIDE the proof so it states exactly what is used and what Lean proves. Note N4: Lean constants in Part (i)
  differ harmlessly from the paper's).
- Cor 2 verifier report: `Lean/verify/COR2_FABLE.md`.
- Signed working proof: `Theory_work/Dept/t3/THM3.md`.
- §A.1 usage map: `Theory_work/Dept/short/A1_USAGE_MAP.md` (+ .csv).
- Cor 2 scout: `git show 1e9b013a:Theory_work/Dept/p1b/cor2/SCOUT.md` (estimates −81 to −98 of Cor 2's 183 tex lines).
- Paper statements: `Manuscript/jrssb_draft/sections/04_main_results.tex`, assumptions `sections/03_assumptions.tex`.
- PDF: `Manuscript/jrssb_draft/main.pdf` (≈55 source lines per page in §A.4).

**Known consumers of A3 labels:** Cor 3 (`appendix/A5_cor3.tex`) cites `A3:M0` and `A3:R`; A1 cites `A3:R`;
`appendix/B2_result_remarks.tex`, `appendix/B_assumptions.tex` may cite A3 items. Pods 1 and 2 also touch §A.1–§A.5;
Pod 2 (`theory/p1b-thm12-core`) is rewriting Thm 2's Part C → Cor 2 should cite Thm 2 by its STATEMENT only.

**Staff rules:** effort ≤ high. Do not spawn sub-agents. Do not commit or push; write only your own output file(s);
the manager commits. Do not edit A3_thm3.tex in the planning wave.
