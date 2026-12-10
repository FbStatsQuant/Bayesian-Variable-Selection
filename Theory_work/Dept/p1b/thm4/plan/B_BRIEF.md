# Pod 4 commit-B drafts: common brief (Lean-impacting; HELD until `lean-thm4-original`)

Checkout: C:\Users\felip\.t3\worktrees\Bayesian-Variable-Selection\t3-2eb6dac4-7266a681bb237971.

Read these:
- `Theory_work/Dept/p1b/thm4/plan/CONTEXT.md`;
- `PLAN.md` (the "Commit B" table);
- `plan/FABLE_THM4.md` §2 (R1–R3) and the PLAN's R4;
- `plan/THEORY_HANDOFF_be52dff4.md` §§3–5 (the Lean map, the heavy steps, and the routes already taken in Lean);
- `plan/LEAN_MAP.md`.

**Base for your draft:** commit `0710e3b5`, the A6 after commits A and A-F1. Get it with
`git show 0710e3b5:Manuscript/jrssb_draft/appendix/A6_thm4.tex > <your scratch dir>/A6.tex`. The file has CRLF line ends; keep them.

## What B may do
Within your item ONLY, B may change a proof step, an intermediate statement (a lemma statement or a labelled display), an event, or an internal constant. It must NOT change:
- the theorem statement, an assumption, any printed constant of the statement, or a signed remark;
- any label: labels stay, with the same names;
- any item letter or paragraph head that `A7_thm5.tex` uses: `A6:lem1`(b,c), `lem2`(P2), `lem3`, `lem4`(a), `lem5`, `lem6`(a,c), `lem12`, `def-island`, `A6:guard`, and "The event of Part 4".

Readability: no "it can be shown". If a change would remove or rename a Lean lock-list item (THEORY_HANDOFF §1), STOP and report it as a FLAG.

## Output (do NOT edit the repo's A6 and do not commit)
1. Edit your scratch copy, then write `Theory_work/Dept/p1b/thm4/b/R<k>.patch` with
   `git diff --no-index <scratch>/A6_orig.tex <scratch>/A6.tex`. The manager re-targets the paths. Keep the hunks only in your region.
2. Write `Theory_work/Dept/p1b/thm4/b/R<k>_LEAN_MEMO.md` with these sections:
   - what changed in the paper (old → new, A6 line numbers at 0710e3b5);
   - TeX lines saved;
   - the Lean impact, by module and declaration (`git show origin/lean/thm4:Lean/SmcBvs/Thm4/<M>.lean`): which declarations are restated, merged, bypassed but still used elsewhere (name the users), or become unused;
   - the estimated Lean-line delta;
   - a 3–8 line Lean-proof sketch of the new step;
   - the risks.
3. Check in your scratch copy that, apart from your intended changes, every label is still present (`grep -o '\\label{[^}]*}' | sort | diff`) and that no other region moved.

Effort high. Do not spawn sub-agents, do not commit, and never edit `Lean/`. Reply with a 3-line summary.
