CLOSED: 6 of 6 J1 items, 9 of 9 nitpicks  OPEN: 0  NEW: 0

# Corollary 3, phase 1, round 2: judge rulings

Judge: Fable 5.2 (Claude Work), effort high, 2026-12-06. Protocol: `Docs/HQ/THEORY_PROTOCOL.md`.
Read: `round2/MERGED.md` in full (`dept/theory-cor3` `82b014ab`), the three fix-checks, `round2/CITE_VERIFY.md`,
`round1/CITE_VERIFY.md` with its round-2 erratum, my `round1/JUDGE_RULINGS.md`, `Dept/cor3/STATE.md`, and the ledger on
main (`e6f6ef91`; `Theory_work/LEDGER.md` last changed at `96f38694`). Not read: the round-2 drafts.

**What I checked myself.**
- The three pins of Lemma D⁺, recomputed today: `917441014785cc60`, `92a063a7dd52b1b4`, `111c31af7990b881`. Unchanged.
- §3.4: Lemma D⁺ and its four derivation lines are my round-1 text. §3.6 and O-1 are as ruled.
- §3.3 (the new derivation for (I-b)): $E[v\mid S,D]\le s_y^2(n-0.98)/(n-1.98)\le2s_y^2$ for $n\ge3$; the trace bound; the
  centre identity; $E\{(x_j-Ex_j)^2\varepsilon^2_{\mathcal C}\}<\infty$ from A8(b) and A8(a). Correct. No step from inside
  the proof of Thm M remains in Part I.
- §2.3, correlation $\rho^{|j-k|}$: the two coefficients $\rho^a(1-\rho^{2b})/(1-\rho^{2(a+b)})$ and
  $\rho^b(1-\rho^{2a})/(1-\rho^{2(a+b)})$ solve the two normal equations. Correct. The block and equal-correlation cases
  are as I derived them in round 1.
- The two replacement sentences for L-08(b): $\lvert x_j\rvert\le C_2+\lvert Ex_j\rvert$ almost surely gives the raw bound;
  the (A6) correction agrees with the verifier's erratum and addendum.
- The ledger cells of L-08 and L-10, extracted by script from main. The L-10 **Test** cell is well formed (all formulas
  delimited). The formula without delimiters is in the L-10 **Exact statement** cell (item 3 below).

## Remark table

The council made no remark in round 2 (CF, CA, CN: 6 of 6 FIXED, no new issue). The table closes the round-1 items.

| Item | Ruling | Where it is fixed |
|---|---|---|
| J1-1 (Lemma D⁺ named and pinned; inputs line) | **RESOLVED** | Header; §1.3; §1.7; §3.4; §3.6; §4 O-1. Tracking is in `Dept/cor3/STATE.md` (pinned files and the Theorem 1 dependency). |
| J1-2 (L-09: test, scope, statement) | **RESOLVED** | §0 and §1.4 (scope sentence, verbatim); §2.3 (three Test texts, verbatim); §5. |
| J1-3 (L-08(b)) | **RESOLVED** | §2.1–§2.3; `round2/CITE_VERIFY.md` V-A2. The row passes (ruling below). |
| J1-4 (A10 with left-out predictors) | **RESOLVED** | §2.3: Note 4 verbatim, three derivations, the two simulation designs read at the source, with the two stated limits. |
| J1-5 (statement-side hypotheses) | **RESOLVED** | §0 (headline clause); §1.5 note 9. |
| J1-6 (Part I from conclusions only) | **RESOLVED** | §3.2; §3.3; §3.6. |
| Nitpicks marked "Apply" (CF-8, CN-6(2), CN-6(3)) | **CLOSED** | §2.1; §3.5. |
| Optional nitpicks (CF-6 second and third bullets, CA-6, CA-1 second sentence, CN-6(1) "centred") | **CLOSED**, applied | §0; §1.5 note 3; §1.7; §2.1. |
| Nitpicks needing no edit (CF-4/CA-4/CN-4, absorbed in the L-08(a) Test; CA-7 remainder) | **CLOSED** | — |

Nothing theorem-breaking was raised in this round, by the council or by me.

## Required fixes

None for the provers. The text-only edits owed for `PROPOSAL_FINAL.md` are listed under "Pause check and safe stop".

## D⁺

Unchanged from round 1: option (a), Lemma D⁺ as a named, pinned checked lemma; the headline is (II-a). Conditions 1
(record), 2 (tracking, now in `STATE.md`) and 4 (derivation lines listed for phase 2) are met. Condition 3 (the
Theorem 1 brief asks for the size clause) is logged and falls due when Theorem 1 opens. Condition 5 (one line for the
owner) is in §0.

## Ledger rulings

The manager writes from this section. ‹commit› = the commit that carries this file on `dept/theory-cor3`.

| Row | Ruling | Status |
|---|---|---|
| L-08, Test | **REPLACE WITH TEXT; write now.** Part (a) is unchanged. In part (b), three sentences change: the derived bound (centred covariates), the clause on (A6), and the known limits (one clause added). The route is unchanged. | — |
| L-08(b) | **PASSES** on the verified record of (A2) (`round2/CITE_VERIFY.md`, V-A2). | passed |
| L-08, row text | No change in this round. | — |
| L-09 | No change. | passed (unchanged) |
| L-10, Test | No change. The Test cell has no defect. | passed (unchanged) |
| L-10, Exact statement | **Display-only repair; write now.** The seed dropped the math delimiters of the first formula. With them the cell equals [LS] v1.1 A10 character for character (table escapes aside). The condition is unchanged, so this is not a row change: no tag, and no theorem is marked REVISIT. | passed (unchanged) |

**(i) Why the two corrections are accepted.** Both are right, and all three seats agree.
- (A2) is stated for covariates with mean zero, so for our law it bounds $x_j-Ex_j$. The bound $C_2^2\sigma^2_{\mathcal C}$
  holds for the centred product, which is what the proof of (I-b) uses; A8(b) as written follows with
  $(C_2+\lvert Ex_j\rvert)^2$.
- (A6) is a lower bound on the score variance. Its finiteness is the remark after (A6), from (A3) and (A7). My round-1
  sentence followed the round-1 record, which the verifier has corrected.
- I add one clause to the known limits, from the same verified record: (A2) excludes Gaussian candidates. The row
  should say so, and say which sentence of the Test covers them.

**(ii) Why L-08(b) passes.** The pending item was the verifier's quote of (A2). It is recorded, read on the page image:
"(A2) $\max_j\lVert X_j^{(0)}\rVert_\infty\le C_2<\infty$", p. 4, an almost-sure bound, verdict VERIFIED, strength
"stronger". Under A8(a) it implies A8(b) by the one-line bound in the Test. That is the ledger's "implied by a verified
stronger condition" route (as for L-04, L-05, L-07(a)). No White paper is needed.

**L-08, Test (exact text).**
> **(a)** Route F (Fundamental): the sampling model (one i.i.d. sequence from one fixed law and a fixed finite candidate set, the classical fixed-dimension setting) with the conditions under which the target exists, is unique and is not degenerate. Finite second moments make the mean squared error finite. Nonsingular $\operatorname{Var}(x_{\mathcal C})$ makes the coefficient vector of the best linear predictor unique; with a singular covariance the predictor is still unique but its coefficients, and so $S_0^{\mathcal C}$, are not. $\sigma^2_{\mathcal C}>0$ keeps the target inside the working family, whose variance is positive; it excludes a response exactly linear in the candidates. Nothing is asked of the law of the response beyond $Ey^2<\infty$. Same ruling as L-28 (the array form). Literature, supporting, verified, same form for the moment and rank conditions: Buja et al. (2019), §3.1–§3.2 and (4), arXiv:1404.1578v4 p. 6 (square-integrable variables, full-rank $E[\vec X\vec X^\top]$, the target is the population least-squares functional and the response surface is not assumed linear; i.i.d. pairs, p. 11; an expository paper, 'stated without regularity conditions', p. 4); Bühlmann and van de Geer (2015), §3, (5)–(6), arXiv:1503.06426v1 p. 3 (i.i.d. rows, second moments, linear projection; stronger in the response law: additive noise independent of the covariates). Same type, not nested: Song and Liang (2015), Condition 4, Theorem 4 and Corollary 2, p. 957 (second moments of the subset; 'no exact multicollinearity' for the support result; a Gaussian linear full model). None of the three states $\sigma^2_{\mathcal C}>0$; that clause rests on Route F. Known limits: predictors or a response without second moments; exactly collinear candidates (a full set of dummy columns, compositional predictors); a candidate set chosen from the same data; a law that changes with $n$. **(b)** Route L (Literature), implied by a verified stronger condition: under (a), bounded centred covariates, $\lvert x_j-Ex_j\rvert\le C_2$ almost surely (Bühlmann and van de Geer (2015), (A2), arXiv:1503.06426v1 p. 4, stated there for covariates with mean zero), give $E\{(x_j-Ex_j)^2\varepsilon^2_{\mathcal C}\}\le C_2^2\,\sigma^2_{\mathcal C}$ and $E(x_j^2\varepsilon^2_{\mathcal C})\le(C_2+\lvert Ex_j\rvert)^2\sigma^2_{\mathcal C}<\infty$ (derived). Same object, verified: the variance of the least-squares score of the projection is the middle matrix $E[\delta^2\vec X\vec X^\top]$ of the limit law in Buja et al. (2019), Proposition 7, (16)–(18), arXiv:1404.1578v4 p. 15, where the moment condition is left implicit; its finiteness for the adjusted regressor follows from (A3) and (A7) in Bühlmann and van de Geer (2015) (remark after (A6), p. 5: 'The existence of $\omega_{p;jj}<\infty$ is implied by (A3) and (A7)'); (A6) itself is a lower bound. No source that could be read states $E(x_j^2\varepsilon^2_{\mathcal C})<\infty$ in these words. White (1980), International Economic Review 21(1), 149–170, is the expected place and is unreachable; the row does not depend on it. The condition also holds when $E\lVert x_{\mathcal C}\rVert^4<\infty$ and $Ey^4<\infty$ (Cauchy–Schwarz; derived). It is used as a sufficient condition; its necessity is not claimed. Known limits: candidates and a residual with second moments only; (A2) excludes Gaussian candidates (the source, p. 8: 'This is in conflict with assumption (A2)'), which are covered by the fourth-moment sentence when $Ey^4<\infty$.

**L-08, Evidence (exact text).**
> Cor 3 phase 1 R1 JUDGE_RULINGS.md (dept/theory-cor3 c16bc3da); Cor 3 phase 1 R2 JUDGE_RULINGS.md (dept/theory-cor3 ‹commit›); Cor 3 phase 1 R1 CITE_VERIFY.md, items 3(a), 3(b), 4(a), 4(b) (with its round-2 erratum), 6(a); Cor 3 phase 1 R2 CITE_VERIFY.md, V-A2

**L-08, Status (exact text).**
> passed; Thm M REVISIT (wording only)

**L-10, Test (exact text).** No change: the cell on main stands as it is.

**L-10, Exact statement (exact text, as it goes into the table cell).**
> **A10 (Sparse pseudo-true model).** $\|S_0^{\mathcal C}\|\le s_{\mathcal C}$ for a fixed integer $s_{\mathcal C}\ge0$.

(In the cell the two bars stay escaped, `\|`, as in the L-08 row; the only edit is the pair of `$`. Outside a table
the text reads $|S_0^{\mathcal C}|\le s_{\mathcal C}$.)

**L-10, Evidence.** Append:
> ; Cor 3 phase 1 R2 CITE_VERIFY.md, V-A5b

**Any other ledger change.** None. No "Exact statement" changes in content, so no theorem is marked REVISIT in this
round (Thm M keeps its round-1 REVISIT, wording only). "Theorems using it" stays "Corollary 3 (phase 1, proposed)"
until the owner signs.

**Suggested change-log line.**
> 2026-12-06: Corollary 3 judge, phase 1 R2 (dept/theory-cor3 ‹commit›): L-08(b) passed (Test part (b) corrected: centred-covariate bound; finiteness from (A3) and (A7), not (A6); (A2) excludes Gaussian candidates); L-08 status "passed; Thm M REVISIT (wording only)". L-10 statement cell: math delimiters restored (display only; no row change, no REVISIT); Evidence gains V-A5b.

**For the manager, one line.** Any file that copied the L-10 cell "as it stands" (this proposal, §2.2; the B1 files)
recopies it with the delimiters before its next Haiku check.

## Pause check and safe stop

**Pause check: no pause.** Round 2 of 5. No dispute about the truth of a statement. No empirical route.

**Verdict: phase 1 is at a safe stop on the judge's side. The proposal is ready for the owner's signature once the
mechanical items below are done. No round 3 is needed.**

Protocol list:
1. *Every approved issue resolved, nothing theorem-breaking in the last round.* Yes.
2. *Every assumption has a passed test in the ledger.* Yes once the manager writes this ruling: L-03–L-07, L-08 (both
   parts), L-09, L-10.
3. *The sketch uses every assumption.* Yes (§2.1, with the round-1 reading for A5, A7′(b) and A9′ in (II-a)).
4. *Haiku ledger check clean.* Owed, on `PROPOSAL_FINAL.md`.
5. *Owner approves.* Owed.

**Owed before `PROPOSAL_FINAL.md` goes to the owner.**
1. The manager writes the ledger from "Ledger rulings" (L-08 Test, Evidence, Status; L-10 statement cell and
   Evidence; change-log line).
2. `PROPOSAL_FINAL.md` = `round2/MERGED.md` with these text-only edits, all copies of ruled text:
   - §2.2: recopied from the ledger on main after the write (L-10 now with its delimiters; the display-only note for
     the manager is deleted); the commit named in the header, §2.1 and §2.3 is updated.
   - §2.3: part (b) of the L-08 Test replaced by the new text; its status line reads "passed"; the opening status
     paragraph says L-08 passed; the block "For the judge: two wording corrections …" and the paragraph after it are
     deleted.
   - §4 O-2: "L-08(b) passed (judge, round 2)".
   - "Merge notes" and "Round-2 changes" are removed.
3. The Haiku ledger check on `PROPOSAL_FINAL.md` is clean.

**Not gates.**
- The White papers: no row and no statement depends on them. If the owner fetches item 1, the verifier adds a record
  and the L-08(b) Test gains one same-form sentence.
- Theorem 1's brief asks for the size clause in its statement (logged in `STATE.md`).
- O-5 (sharpness note) and O-6 (constants) belong to phase 2. O-8 (the $p=10^6$ design) matters only if the paper's
  sentence on A10 is to cover those runs.

**For the owner's signature, the four lines of §0 stand:** Lemma D⁺ is a display from the proof of Theorem 1, pinned
and checked, with (II-b) as the fallback headline; A9′ is strong and removing it is B1; L-08 changed in wording only
(Thm M REVISIT for that wording); the White papers carry no row.
