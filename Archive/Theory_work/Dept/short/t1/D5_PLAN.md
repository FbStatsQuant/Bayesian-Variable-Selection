# D5: the one-copy merge of the shared tools, with R6 and the same-proof cuts (Team T1)

Lead's plan, 2026-12-09. Authority: `JOINT_CELL.md` §7 (J1–J9), §10, §11; HQ's rulings relayed by the manager on
2026-12-09 (D5 can start; R6 approved inside D5; Astra's cuts in one table, same-proof ones inside D5; non-author Fable
check). Base: `dept/theory-a1-short` @ `c1ee9f97`. Result: ONE commit on that branch, 0 undefined references, the
notation seam closed, the old labels alive as aliases.

From D5 on, the units in `tex_wp/` (working proofs' notation) are the only source. The copies in `tex/` are the
record of what was checked against the frozen files and are not updated.

## 1. What D5 does

| # | Part | Content | Owner |
|---|---|---|---|
| A | Tools | The six twins of §A.1 (`lem:B-post`, `lem:B-score`, `lem:B-aux-det`, `-chi`, `-prior`, `-tail`) lose their statements and proofs and become thin crosswalk lemmas with the old labels and letters (`tex_wp/J3_crosswalk.tex`). The items Theorem 1 and later results need and T2's file lacks are added to `A0t_tools.tex` (`tex_wp/J3_additions.tex`: conditional laws, the ridge-fit line, determinant items, weight tails, the mixture density) | agent TOOLS |
| B | Notation | `A0a_setting.tex`, `A0b_notation.tex` and what is left of `A0c`, `A0i` go to the working proofs' notation (dictionary `SYMBOLS_FINAL.md`); the bridge paragraph and its table leave §A.2; one sentence ties the appendix's letters to Section 2 | agent TOOLS |
| C | Design rows | `lem:B-aux-subg`, `prop:B-conc`(a), (c) are the same statements as `A2:scalar`, `A2:sampvar`, `A2:isometry` (same $c_1=1/576$, $c_2=10^{-5}$, same condition, measurability stated). Their proofs in the design block go; the items cite the tools file | W3 |
| D | R6 | One design statement: `prop:B-conc` and `lem:B-des` become one lemma. HQ's conditions: both labels kept; every item letter kept ((a)–(g); (P), (P$^+$), (i)–(v), (iv)$'$, (DG), (ND), (W)); both Gram-floor values; the measurability clause; the $M=1$ case; the design-only implications stay free of the hypotheses of (P) | W3 |
| E | Same-proof cuts | Table of §2 | W1, W2, W3, W4 |
| F | Citations | Theorem 1's units cite the surviving items directly (`A2:*`, `A0t:*`); the crosswalk lemmas serve the later sections, which are not edited | agent TOOLS (map), port |
| G | Integration | The updated units replace their blocks in the manuscript; full build | PORT agent |
| H | Gate | A Fable who wrote none of it: the tools against both signed proofs (`THM1.md`, `THM2.md`); the design lemma and every cut against the checked units | third Fable |

## 2. Astra's further cuts, in one table (`audit/ASTRA_CPB_review.md` §D)

None changes an event, a constant, a statement of a theorem, an item letter or the order of a union bound. Each is
tighter writing of a step that stays. Line numbers are Astra's (units before this morning's fixes).

| # | Unit | Lines | The cut | Est. lines | Same proof? | In D5? |
|---|---|---|---|---|---|---|
| 1 | `T1_thm1` | 9–12 | shorten the roadmap | 2–3 | yes (writing) | yes |
| 2 | `T1_thm1` | 70–74, 99–102, 128–130 | state the arithmetic once, under its label, and cite it | 4–6 | yes (duplicate) | yes |
| 3 | `T1_thm1` | 151–165 | the two one-clause consequences in one quantified sentence | 3–5 | yes (writing; same content of note 3) | yes |
| 4 | `T1_thm1` | 207–221 | tighten the repeated description of the candidate posterior | 3–5 | yes (writing) | yes |
| 5 | `T1_core` | 181–188 | one displayed mass bound after the Gamma cancellation | 2–4 | yes (writing) | yes |
| 6 | `T1_core` | 195–201 | remove the preview of the estimate that closes l.229–234 | 3–4 | yes (duplicate) | yes |
| 7 | `T1_core` | 258–294 | combine the last variance/fit recap with the conditional conclusion | 2–4 | yes (writing) | yes |
| 8 | `T1_contraction` | 78–86 | refer once to the range and the event list | 2–3 | yes (duplicate) | yes, in the O1a text as well |
| 9 | `T1_contraction` | 118–129 | keep the $\eta_n^2$ calculation, give the Hellinger bound once | 2–4 | yes | only if O1a is withdrawn (O1a removes the passage) |
| 10 | `T1_contraction` | 133–137 | end after the three costs are summed | 1–2 | yes (writing) | yes, in the O1a text as well |
| 11 | `T1_design` | 53–77, 266–324 | R6: the common setting and proof once | 8–12 | yes (HQ's ruling, with conditions) | yes |
| 12 | `T1_design` | items (iii), (iv), (DG)/(ND) | point to the exact clause instead of restating it | 3–5 | yes (duplicate) | yes |
| 13 | `T1_design` | 263–264, 326–327 | one explanation of the $M=1$ case, both conclusions kept | 2–4 | yes (duplicate) | yes |
| 14 | `T1_design` | 103–124 | cite the already computed upper tail once | 3–5 | yes (duplicate) | yes |
| 15 | `T1_scale_hell` | 44–57 | the two conditional normal laws are pushforwards; integrate once | 2–4 | yes (writing) | yes |
| 16 | `T1_scale_hell` | 94–105 | keep the completed square and one evaluated integral | 2–3 | yes (writing) | yes |
| 17 | `T1_scale_hell` | 123–136 | state the centring identity once and finish by orthogonality | 2–3 | yes (writing) | yes |

Astra's "lines to retain" column binds every writer: the conditional nullity, the inclusion and the three terms, both
half-budget checks, the four model classes, the $m=K$ case, the fractional-moment sum, the sandwich and onset tests, the
$C_{X,5}$ threshold, both conditional tails, Step 7, the kernel step, the net and the union order, $c_\psi/4\ge g_0$,
(W), (P$^+$), the six scale letters, the general Borel target, the affinity formula.

If a writer finds that a cut would touch an event or a constant, it is not made and comes back to HQ through the
manager.

## 3. Order

1. In parallel: TOOLS (own checkout of the integration branch); W3 (`tex_wp/T1_design.tex`); W1 (`tex_wp/T1_core.tex`);
   W4 (`tex_wp/T1_scale_hell.tex`); W2 (`tex_wp/T1_thm1.tex` and the two O1a files).
2. PORT agent: units into TOOLS' branch, citation map applied, one commit, full build.
3. Third Fable: the gate. Fixes. Push. SHA to the manager.

O1a is not part of D5. It lands as its own commit after the Lean verdict; W2 keeps both versions of the proof of
Theorem 1 in step with the cuts.
