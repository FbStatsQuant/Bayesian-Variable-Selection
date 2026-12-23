# Pod 4 write wave: common brief for every unit writer (read in full)

Checkout: C:\Users\felip\.t3\worktrees\Bayesian-Variable-Selection\t3-2eb6dac4-7266a681bb237971, branch
`theory/p1b-thm4`. Read these:
- `Theory_work/Dept/p1b/thm4/plan/CONTEXT.md`;
- `Theory_work/Dept/p1b/thm4/PLAN.md`;
- `Theory_work/Dept/p1b/thm4/plan/FABLE_THM4.md` §2 (the cut ids Z1–Z6, F1), §3 (lock spans) and §9 (your unit's row).

## Your job
You own ONE unit: a line range [a, b] of the BASE A6. Get it with

    git show 757c3eab:Manuscript/jrssb_draft/appendix/A6_thm4.tex | sed -n 'a,bp'

Write its replacement text, exactly the LaTeX that replaces lines a..b, to `Theory_work/Dept/p1b/thm4/tex/U<k>.tex`,
using LF line ends. Do NOT edit A6_thm4.tex or any other file, apart from an optional notes file
`tex/U<k>_NOTES.md`. The manager splices the units.

## Hard rules: commit A is zero-Lean, step-stable and label-stable
1. Every `\label{...}`, every `\begin{lemma}`/`AsixDef` environment (statement text byte-identical, including item letters and `[nosep]` options), and every labelled display (`\begin{equation}...\label...`) stays EXACTLY as it is, in the same order.
2. Every string in `Theory_work/Dept/p1b/thm4/tools/lean_cited.txt` and `tools/lockspans.txt` that falls in your range stays verbatim. This includes the paragraph heads, the Step heads and the (M)/(C) heads.
3. No proof STEP is dropped, merged or reordered. No event, constant or intermediate claim changes. You may remove repetition, audit sentences ("No X is used", "Nothing here ..."), symbol notes and verbose phrasing; replace a repeated argument by a pointer to where it is already done; and tighten wording.
   If your target saving cannot be reached without dropping a step, stop at what is safe and say so. A smaller saving is fine; a silent step loss is not.
4. Readability: no "it can be shown", "clearly", "it is easy to see" replacing an argument. Each step must still be checkable from the text.
5. Keep the paper's style: plain declarative sentences, the existing macros, no new macros, and no new citations except those named in your unit task.

## Self-check before you finish
- Diff your file against the base range, in your own scratch directory (`git show 757c3eab:<A6> | sed -n 'a,bp' > base.tex;
  diff base.tex tex/U<k>.tex`), and confirm that rules 1–3 hold: every label, environment and labelled display in the
  base range appears byte-identical in yours (`grep -c '\\label'` must match). Do not touch `tex/units.txt`; the manager owns it.
- In `tex/U<k>_NOTES.md`, list each change as one line (base line → what changed, lines saved) and give the final line count (base → new).

Effort high. Do not spawn sub-agents, do not commit, never edit `Lean/`. Reply with a 3-line summary: lines base → new, the cuts, and any step you were unsure about.
