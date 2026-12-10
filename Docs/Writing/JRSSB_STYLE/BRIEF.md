# JRSSB style rewrite: brief (HQ, 2026-12-10, owner greenlight)

## Goal

Rewrite the manuscript `Manuscript/jrssb_draft` so that it reads like a JRSSB paper, main text and proofs alike.
- The style models are Song & Liang (2015, JRSSB) with its supplement, and the owner's two papers.
- The mathematics must not change. Every statement, constant, rate and proof route stays as it is in the frozen original. The paper must still correspond to the Lean formalisation.

## Frozen original

- The original is tag `writing-jrssb-original` (= main `c33b310f`). It builds to 169 pp with 0 undefined and 0 multiply-defined references.
- The work branch is `writing/jrssb-style`, started from that tag. Push it after every piece.
- Style references are outside the repo; never commit them:
  - `C:\Users\felip\SMC_JRSSB_style_refs\`
  - Song_Liang_2015.pdf
  - Song_Liang_2015_supplement.pdf
  - Large_Prior.pdf (owner)
  - Quantile_Trend_Filtering_Bayesian_P_MALA.pdf (owner)

## Invariants (the reviewers check these)

1. **Statements.** Every theorem, proposition, corollary, lemma, assumption, condition and definition is mathematically identical to the original:
   - the same hypotheses, quantifiers, constants, rates and conclusions;
   - the same `\label`s;
   - you may reword a statement for readability only if its meaning is unchanged.
2. **Proofs.**
   - The route is the same: the same steps in the same logical order, the same lemma uses and the same case splits.
   - Constants are tracked exactly as before.
   - You may reorganise how a proof is presented: step headers, a short roadmap, moving a self-contained computation into a displayed claim, shortening prose.
   - You may not drop a non-trivial step or case, replace an argument with "it is easy to see", or change any inequality or constant.
   - Keep any Lean correspondence notes and pointers.
3. **No new claims.** Add no new claims, citations of results that are not already used, or simulation numbers. Remove none of the existing ones.
4. **The build stays clean:** `pdflatex main && bibtex main && pdflatex main && pdflatex main` runs with rc=0, 0 undefined references and 0 multiply-defined references.
5. **Out of scope:** the author placeholders, `\todo` markers (keep them), `Lean/`, and everything outside `Manuscript/jrssb_draft`.

## Style

Read the four PDFs once. Then write `Docs/Writing/JRSSB_STYLE/STYLE.md` (≤ 1 page) on the branch. It covers:
- voice and tense;
- how a section opens;
- how results are stated and then discussed;
- how proofs are laid out (roadmap, steps, how much algebra is shown);
- notation habits;
- what to avoid: in-house jargon, registry ids, status boxes, process words such as "gate", "freeze", "campaign" or "lead".

Then follow STYLE.md.

## Pieces (in this order; one commit per piece)

| # | Files |
|---|---|
| M1 | sections/00_abstract, 01_introduction |
| M2 | sections/02_model_method |
| M3 | sections/03_assumptions |
| M4 | sections/04_main_results |
| M5 | sections/05_simulation (+ tables), 06_discussion |
| P0a | appendix/A_proofs, A0_preliminaries, A0a_setting, A0b_notation, A0c_tools, A0i_cited_proofs, A0r_frame |
| P0b | appendix/A0e_design, A0t_tools |
| P1 | appendix/A1_thm1 |
| P2 | appendix/A2_thm2 |
| P3 | appendix/A3_thm3 |
| P4 | appendix/A4_cor2g_part1, A4_cor2g_part2 |
| P5 | appendix/A5_cor3 |
| P6 | appendix/A6_thm4 |
| P7 | appendix/A7_thm5 |
| B | appendix/B_assumptions, B2_result_remarks, C_visits |

## Process

- **Writer.** The writer (Fable 5.2, Claude Personal, effort high) does one piece per run.
  - It commits and pushes the piece, then ends the run with a report of at most 8 lines:
    - the piece;
    - the commit SHA;
    - the page count;
    - the build status;
    - anything it was unsure kept the meaning.
  - HQ then sends the next piece together with any fixes from the reviews of earlier pieces. Apply the fixes first, as a separate commit.
- **Helpers.**
  - At most 2 at a time, on Claude Third (`claudeAgent_claude_third`): Opus 5.5 or Sonnet 5.5 for LaTeX work, Haiku 5.5 for builds. Effort at most high.
  - The prose is the writer's own.
  - No swarming. Use no other provider.
- **Reviews.** HQ starts the reviews itself; the writer does not.
  - One Neon clarity read (antigravity), on clarity only.
  - Two independent Opus 5.5 fidelity reviewers on Claude Personal. Each compares `writing-jrssb-original:<file>` with the branch version, using the invariants above.
  - A piece passes when both fidelity reviewers pass it.
  - A piece gets at most 2 fix rounds; after that it goes to HQ.
- **Do not:**
  - touch `main`, merge, rebase, or force-push;
  - touch NOTS or Owls;
  - delete anything outside the branch's own edits.
- **Merge.** HQ merges the branch to main once every piece has passed.
