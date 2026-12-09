# Fix list for the units (kept by the lead)

Fixes found after the writers delivered. Each is applied to `tex/<unit>.tex` and to `tex_wp/<unit>.tex` (the
transliterated copy), after the independent checker's verdict on the unit unless marked "pointer only". Status: OPEN /
DONE (commit).

| # | Unit | Line | Fix | Kind | Source of the fix | Status |
|---|---|---|---|---|---|---|
| 1 | `T1_design.tex` | 245 (`lem:B-window`(a)) | "Remark~\ref{rem:th-thresholds}" → "\eqref{eq:csel}" (the main text's definition of $C_q$, `sections/04_main_results.tex` l.49–53): the remark is deleted with the older selection branch | pointer only | T2 orchestrator; lead's grep | OPEN |
| 2 | `T1_thm1.tex` | conventions; Step 3 | the bad set of `prop:B-contract` is centred at the population size $s_0$ (as `T1_contraction.tex` and the source A0d l.123–139 state it), not at the retained size | consistency between units | lead (F2's own doubt 9) | with F2 |
| 3 | `T1_thm1.tex` | whole | tightening pass (278 lines against a plan of 110–130) | writing | lead | with F2 |
| 4 | `T1_core.tex` | preamble | the unit uses a `definition` environment that `main.tex`'s preamble does not define (it is defined in `A0_preliminaries.tex` l.7–17); the assembled build needs that block or the unit's own `\providecommand`/`\newtheorem` guard | build | W1's summary | OPEN |
| 5 | `T1_core.tex` / `T1_contraction.tex` | — | `T1_alt_E2.tex` cites step (2c) of the core's proof: that step label must exist in `T1_core.tex` | cross-unit | W2's doubt (d) | to check |
