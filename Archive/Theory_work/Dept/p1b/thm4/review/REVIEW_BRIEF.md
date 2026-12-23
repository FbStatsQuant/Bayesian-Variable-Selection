# Pod 4 gating review brief (non-author Fable 5.2)

You did not write this text. You are the GATE for one commit of Phase 1B Pod 4, which shortens the proof of Theorem 4
(`thm:smc`) in `Manuscript/jrssb_draft/appendix/A6_thm4.tex`.

Checkout: C:\Users\felip\.t3\worktrees\Bayesian-Variable-Selection\t3-2eb6dac4-7266a681bb237971. Read first:
- `Theory_work/Dept/p1b/thm4/plan/CONTEXT.md`;
- `Theory_work/Dept/p1b/thm4/PLAN.md`;
- the statement `thm:smc` in `sections/04_main_results.tex`.

The commit under review is named in your task, with its base. Compare `git diff <base> <commit> -- Manuscript/jrssb_draft/appendix/A6_thm4.tex`
against the base text, `git show <base>:Manuscript/jrssb_draft/appendix/A6_thm4.tex`.

## What the commit may do (commit A: zero-Lean, step-stable and label-stable)
- **Allowed:**
  - remove repetition and audit prose;
  - replace a repeated argument by a pointer to where it is done;
  - replace recalled §2 definitions by pointers;
  - tighten wording;
  - replace the proof of Hoeffding's lemma by a citation (statement kept);
  - the prose fixes PD-T4-1 (the case test of ε_* in "Proof of Part 3") and PD-T4-2 (scoring sentence, end of the reading of the assumptions).
- **Forbidden:**
  - dropping, merging or reordering a proof STEP;
  - changing an event, a constant or an intermediate claim;
  - changing any lemma or definition statement, label, labelled display or locked head (`tools/lean_cited.txt`, `tools/lockspans.txt`);
  - "it can be shown"-style gaps.
- **Commit A-F1 only:**
  - (G2), (G4) and Steps A–E of `A6:lemGauss` are deleted;
  - its proof becomes Lévy's continuity theorem, `\citep[Theorem~3.10.5]{Durrett2019}`, verified in `plan/CITE_VERIFY_P1B.md`;
  - the labels, the ⇒/N_d definitions, (G1), the first identity of (G3) and the `A6:lemGauss` statement stay.

## Pass 1: correctness (the gate)
For every hunk:
1. Does every step of the base argument survive, so that a reader can still check it line by line? List any step that is lost or made unverifiable.
2. Is every new sentence TRUE, including the pointers (does the pointed-to place really contain the argument) and the §2 pointers (do the §2 equations define the symbols exactly as A6 uses them)?
3. Do the citations match the use (Durrett Thm 1.7.1/1.7.2, Example 4.1.7, Example 3.3.5, Thm 3.10.5; Hoeffding 1963 eq. (4.16))?
4. Did any constant, exponent, event or quantifier change? Pay special attention to "every horizon / every g / every label", which A7_thm5.tex relies on.
5. Do the PD-T4-1 and PD-T4-2 wordings agree with the statement and with `plan/THEORY_HANDOFF_be52dff4.md` §5.2?

## Pass 2: clarity
Check readability: no new ambiguity, no undefined symbol after the §2 pointer, and sentences parse. Clarity issues are NITs unless they hide a step.

## Output
Write `Theory_work/Dept/p1b/thm4/review/<NAME>.md` (the name is given in your task). It must contain:
- a verdict, **PASS**, **PASS-WITH-FIXES** (list exact fixes: old → new text) or **FAIL** (list blockers);
- for each finding: severity (BLOCKER / FIX / NIT), A6 line, the issue and the exact fix.

Effort high. Do not spawn sub-agents, do not commit and do not edit A6. Reply with the verdict and counts.
