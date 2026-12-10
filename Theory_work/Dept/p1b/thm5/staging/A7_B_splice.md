# A7_B splice report (commit B, staging only; nothing committed)

Source: `Manuscript/jrssb_draft/appendix/A7_thm5.tex` at HEAD 2daa1ebbc (720 lines; worktree file byte-identical to HEAD).
Output: `staging/A7_B.tex` (689 lines), `staging/A7_B.diff` (`git diff --no-index` HEAD file → staging, 8 hunks).
Spliced bottom-up by a script that asserts, for each range, the CONTENT of the first and last line (prefix match) and that
the first line occurs once in the file. All 8 ranges matched; none ambiguous. Everything outside the blocks is byte-identical
(the diff has only the 8 hunks listed below).

## Blocks: old range → new range

| Block | Source | HEAD lines (first … last line content) | Staging lines | Lines HEAD → staging |
|---|---|---|---|---|
| header l.5 | task | 5 (`%   \check y, \check x  augmented …`) | 5 (`%   \tilde y := \kappa y …`) | 1 → 1 |
| B1 `A7:lemM` | `B_lemM.tex` | 49–86 (`\begin{lemma}[One island]` … `\end{proof}`) | 49–80 | 38 → 32 (−6) |
| I1 (E) facts | `B_improve.tex` | 346–370 (`\paragraph{Elementary facts.}` … `\end{itemize}`) | 340–359 | 25 → 20 (−5) |
| B2 `A7:design` | `B_design.tex` | 372–429 (`\begin{lemma}[Design on fixed windows]` … `\end{proof}`) | 361–418 | 58 → 58 (0) |
| I2 statement of `A7:improve` | `B_improve.tex` | 433–434 (`$C_\beta$ such that …` … `$\mathcal G_n$ with …`) | 422–423 | 2 → 2 (0) |
| I3 (C.1) fit identity | `B_improve.tex` | 459–467 (`For $v\in\R^{\abs S}$ …` … `… Insert the three ratios …`) | 448–456 | 9 → 9 (0) |
| I4 (C.4)(g) | `B_improve.tex` | 520–522 (`\item[(g)] Wherever …` … `inequality is one between deterministic …`) | 509–511 | 3 → 3 (0) |
| I6 (C.9) | `B_improve.tex` | 595–596 (`using $nr/(n+r)…` … `$\log\{\gamma(S^+)/\gamma(S)\}>0$ …`) | 584–585 | 2 → 2 (0) |
| I7 (C.10) | `B_improve.tex` | 598–628 (`\medskip\noindent\textbf{(C.10) …` … `bounds of (C.4) give …`) | 587–597 | 31 → 11 (−20) |
| B4 | withdrawn | (C.7) untouched | | |

**File total: 720 → 689 lines (−31)** = −6 −5 −20. Staging ranges are computed from the final file (HEAD line − cumulative
shift of the blocks above: −6 after B1, −11 after I1, −11 after B2 … −31 after I7).

Notes: the drop-in text is taken verbatim from the blocks (`B_lemM.tex` / `B_design.tex` without their leading `%` header
lines; `B_improve.tex` between its `%%% BEGIN/END` markers). The B_improve header's "current-file" ranges matched HEAD
exactly (C2 added its lines after all of them).

## Build (scratch copy of `Manuscript/jrssb_draft` in the temp dir, A7_thm5.tex replaced by A7_B.tex)

`build.sh` copied with a `SRC` override (scratchpad copy; `tools/build.sh` is unchanged). pdflatex → bibtex → pdflatex ×2.

- Errors: 0
- Undefined references: 0; undefined citations: 0; multiply-defined labels: 0
- Overfull 3 / underfull 2 (same count as the memo's reference builds)
- Page count: **177 pp**
- A7 page span: **pp. 145–158** (14 pages), ends on p.158 (`pod6:A7end` p.158; `A7:s-search` and `A7:s-visit` p.157;
  `A7:s-T` p.148; `A7:s-C1`, `A7:s-C2` p.151). `A7:s-const` has no label in the file (the script prints it blank; not an error).
- Verdict: BUILD PASS.
- Scratch build dir: `C:/Users/felip/AppData/Local/Temp/claude/612d1c1d42123b9c/8b66fa0c-b21b-4772-ab28-353bdb7ed029/scratchpad/build_B` (verified identical to `staging/A7_B.tex`).

## Grep of `staging/A7_B.tex` (fixed-string search)

| Pattern | Hits in staging | Hits in HEAD file |
|---|---|---|
| `C_D` | 0 | 5 |
| `E^*_n` (and `E_n^*`) | 0 | n/a |
| `(E4)` | 0 | 2 |
| `(E6)` | 0 | 1 |
| `\check` | 0 | 7 |

No leftovers. (`(E1)`, `(E2)`, `(E3)`, `(E5)`, `(E7)` are kept, as ruled.)

## Labels

HEAD has 22 `\label`s; staging has the same 22, in the same order, no duplicates (`cmp` of the two extracted label lists is identical):
`app:thm5, A7:s-conv, A7:lemM, A7:IN, A7:FK, A7:s-T, A7:stay, A7:dom, A7:round, A7:s-C1, A7:s-C2, A7:design, A7:improve,
A7:C1, A7:C2, A7:C3, A7:C5, A7:C6, A7:amp1, A7:amp2, A7:s-search, A7:s-visit`.

## Files written

Only `staging/A7_B.tex`, `staging/A7_B.diff`, `staging/A7_B_splice.md`. `Manuscript/` and `Lean/` untouched; no commit.
