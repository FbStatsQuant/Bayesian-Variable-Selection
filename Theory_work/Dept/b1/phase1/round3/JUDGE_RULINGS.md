IMPORTANT: 0  NITPICK: 6

# B1 (Corollary 2 without Gaussian residuals), phase 1, round 3: judge rulings

J2-1, J2-2 and J2-3 are closed, and the four round-2 nitpicks are applied. (FG-H) is accepted as a new ledger row, L-43, and goes into the statement of Part II. The council's six minor remarks reduce to four edits; I add two. No round 4 is needed: the incorporation edits are an exact list, and a manager-verified check is enough before the owner's signature.

Read: `round3/MERGED.md` (header, changes, merge notes, §0, §1.2, §2.1–§2.3, §3, §4.1, §5.2 heading, §5.4, §6.1, §6.2, §6.5, §7 in full; the rest is round-2 text I ruled on), the three fix-checks, the round-3 brief, `round2/JUDGE_RULINGS.md`, `round2/PACKAGE.md`, `round2/CITE_VERIFY.md` (V-E6), the ledger at main `e6f6ef91` (L-01 … L-10, L-28 … L-33, notes, change log). Not read: the round-3 drafts.

Ledger rechecked at main `761da5a9` (by script): the statements and tests of L-28 … L-33 and the test of L-10 are in `round3/MERGED.md` word for word. Since `e6f6ef91` the only change that touches B1 is in L-10: its statement cell has its math delimiters restored (display only) and its Evidence gained two Corollary 3 entries. The B1 file does not print the statement of L-10 (it cites A10 by name), so nothing needs recopying there; its copy of the L-10 Evidence line is behind main (item 22).

Compared by me with my round-2 texts: §3 Part II (first sentence, (i), *Limits*), Remark (5c), the plain English of case (1) and of the last sentence, the sentence for the paper in §2.2, row E5b and the sentence after the derivations. All are word for word. Re-derived by me: "(FG-0) implies (FG)" with $a_0=(1+C_0^2/4)^{-1/2}$, $\lvert V\rvert\le C_0/(2\sqrt{\pi_{\min}})$, $c_0\ge\operatorname{Var}(W)/2$; "(FG-H) implies (FG)" at $k=0$ with constants in $C_0$ only; that every law of (FG-H) is in the class of V-E6 claim 1; that the law of $(H,x_{\mathcal C},y)$ is the model of L-01 with the dummies of $H$ as predictors; CA3-1 and CA3-2.

## Pause check

**No pause condition holds.** Round 3 of 5. No experiment exists. Nobody disputes the statement; no seat reports a theorem-breaking issue and I found none.

## J2 items and round-2 nitpicks

| Item | Ruling | Checked in `round3/MERGED.md` |
|---|---|---|
| J2-1 | **CLOSED** | Part II assumes "(FG-0) or (FJ)"; (i) and *Limits of Part II* carry my clauses. Remark (5) is "Three remarks", with (5c) word for word. §2.3 prints L-32 first, then (FG) as a definition only; (FG-fixed) is gone; the derivation states $a_0$, the bound on $V$ and $c_0$, all correct. The routes equal the ledger tests; the Theorem 2 items are "not used as support" (§6.5). Case (1) of the plain English is my text. Consequential edits done in §0, §1.2, §2.4, §4.1, §5.2, §5.4, §6.1. |
| J2-2 | **CLOSED** | The last plain-English sentence of Part II is my text, word for word. |
| J2-3 | **CLOSED** | The sentence for the paper, row E5b with its Part I cell, and the sentence on the dense example are my texts. |
| N2-1 … N2-4 | **applied** | No nesting claim; the local-departure sentence and the E1 clause are in; §3 writes the cap as $\min\{p,\lfloor n/2\rfloor\}$; row texts stand alone with the ledger pointer outside. |

Closed: 3 of 3. Open: 0.

## (FG-H)

**ACCEPT, as a NEW row L-43, incorporated into the statement.**

- *Derivation.* Correct. Given $(H,x_{\mathcal C})$ the variable $e=(y-c(H)-d^\top x_{\mathcal C})/\tau$ is $N(0,1)$ for every value, so it is independent of $(H,x_{\mathcal C})$; with $H$ independent of the candidates, the three are mutually independent. Then $\beta^{\mathcal C}=d$, $\varepsilon_{\mathcal C}=c(H)-Ec(H)+\tau e$, $\sigma^2_{\mathcal C}=\operatorname{Var}(c(H))+\tau^2$. This is (FG) with $k=0$, $c_0=1$, $\lvert V\rvert\le C_0$ and $a_n\ge(1+C_0^2/4)^{-1/2}$. The level probabilities do not enter, so a level whose probability tends to 0 is allowed. The council's array ($\beta^*_O=n^{1/4}$, $\sigma_*=1$) has range $n^{1/4}\tau$ and is excluded.
- *Route.* Valid, on the footing of L-32: every law of (FG-H) is an instance, with one discrete variable, of the class verified in V-E6 claim 1, and the verifier's flag 2 already gives the residual form when the factor does not shift the candidates. No new citation. One more leg, derived: with the dummies of $H$ as predictors the law is the Gaussian linear model of L-01, so (FG-H) is that model with a discrete predictor left out of the candidates. This is the setting the corollary was written for.
- *Why into the statement.* All three seats accept it and found §7.5, items 1–5, exact for the statement. It adds no proof step (the family proposition at $k=0$). It makes the omitted binary predictor, the example of the locked statements in which A9′ fails, a hypothesis of Part II and not a remark. A passed row used by no statement would serve nothing.
- *What it does not add.* Unequal conditional variance (still Remark (5c) only); a factor that depends on the candidates; a design that is not jointly Gaussian.

## Council remarks

| Remark | Level | Ruling | Edit | One line |
|---|---|---|---|---|
| CF3-1, CA3-3, CN3-1 | minor | **apply** | N3-1 | One finding in three reviews: §7.5 leaves stale lines outside the statement block. All are in the list below (items 10–18). |
| CF3-2 | minor | **apply** | N3-2 | Correct: A9″ speaks of the pairs $(x_{\mathcal C,i},y_i)$; the row introduces an unobserved variable. The conventions say how it enters. The row text is unchanged. |
| CA3-1 | minor | **apply** | N3-3 | Correct: A1 has an intercept, so the E3 mapping is $c(H)=\alpha^*+\beta^*_OH$. |
| CA3-2 | minor | **apply** | N3-4 | Correct: with a factor that shifts the candidates the slope changes by $\operatorname{Var}(x_{\mathcal C})^{-1}\operatorname{Cov}(x_{\mathcal C},c(H))$, which can vanish. "Would" becomes "can". |
| CF, supporting fact for the test | — | **apply** | Test of L-43 | The L-01 sentence; checked. |
| CA3-3, last sentence | minor | **apply** | none | L-32's test keeps "not covered by this row: … an omitted discrete factor"; it describes that row. |

Declined: none. Two edits of my own: N3-5 (L-09 is not retired) and N3-6 (the letter $H$).

## Incorporation edits (the final phase-1 file)

Base: `round3/MERGED.md`. Nothing else changes.

**Statement block, §3** (reviewed by the council as exact): §7.5, items 1–5, as printed.

**§7.5, items 6–9**, as printed, with one change in item 6 (N3-3): the E3 cell reads "yes when the candidates are jointly Gaussian and $\lvert\beta^*_O\rvert/\sigma_*$ is bounded: (FG-H) with $H=x_O$, $c(H)=\alpha^*+\beta^*_OH$, $d=\beta^*_{\mathcal C}$, $\tau=\sigma_*$". The same mapping replaces the one in the plain English of the row.

**Further items (N3-1 … N3-6):**

10. Header: "Part II uses L-32 and L-33." becomes "Part II uses L-32, L-33 and L-43."
11. §0 item 5: delete "A third family for Part II is proposed separately in §7; items 1–4 do not include it."
12. §1.2, first row: "(FJ) assumes it" becomes "(FJ) and (FG-H) assume it".
13. §2.3, after (FJ): the row text of L-43 (below, word for word), then "Ledger L-43 (E3).", then the conventions (below), the plain English of §7.1 and the derivation of §7.2. In *Routes for the family rows* add a bullet "**(FG-H), L-43.**" with the Test of L-43 word for word.
14. §5.4, family row: first cell "(FG-0), (FG-H) or (FJ)"; Part II cell "(FG-0) implies (FG) by §2.3, and (FG-H) implies (FG) with $k=0$ by its derivation in §2.3. Apply the family proposition to (FG) or (FJ) to obtain (K)."
15. §6.1: Option B, "for (FG-0), (FG-H) and (FJ)"; *Selected forms*, "the three family hypotheses".
16. §6.2: "The six rows below" becomes "The seven rows below"; add the row "L-43 (FG-H) | Part II | " with the Test of L-43 word for word.
17. §6.5: "either Part II family" becomes "any Part II family"; V-E6, "Used for": add "(FG-H), L-43 (same form, narrower)".
18. §7 is dissolved into §2.3 and §6.2 (items 13, 16). The last row of the Round-3 changes table and merge notes 2–3 say "accepted in the round-3 ruling and incorporated".
19. (N3-4) In the paragraph after the derivation, replace "If the factor shifted the candidates as well, step 2 would fail: the projection coefficient would differ from $d$ and the residual would contain a normal term correlated with $z$ (V-E6, flag 2)." by: "If the factor also shifted the candidates, the independence used in step 2 would be lost: the projection coefficient can then differ from $d$, the residual can contain a normal term correlated with $z$ (V-E6, flag 2), and the family proposition would need a separate check. (FG-H) assumes independence."
20. (N3-5) §2.1: "L-09 (A9′) keeps its text; it is retired by a ruling when Corollary 2G is signed." becomes "L-09 (A9′) keeps its text and its status. It is not retired: it is the reference experiment of Part II, and Corollary 3 uses it."
21. (N3-6, optional) The conventions end with the sentence on the letter $H$ (below).
22. §6.2, "L-10, passed Test": the Evidence line is recopied from main `761da5a9` (it now also lists the Corollary 3 scope note and V-A5b), or replaced by "Evidence: see the ledger". The Test text is current. If the final file ever prints the statement of A10, it is copied from main at that commit.

## Ledger rulings

‹commit› is the commit that adds this file.

### L-43, NEW: ACCEPT WITH TEXT, write now

**Source:**

> B1 R3 (FG-H)

**Exact statement** (§7.1, word for word; the text the council re-derived):

> **(FG-H) Gaussian candidates and response given an omitted factor.** The candidate rows are $N(m_n,\Sigma_n)$ with $\Sigma_n$ nonsingular. A factor $H$ with a fixed number of levels is independent of the candidates and is not a candidate. Given $H$ and the candidates, $y$ is normal with mean $c(H)+d^\top x_{\mathcal C}$ and variance $\tau^2$, and $\{\max c-\min c\}/\tau\le C_0$ for a fixed $C_0$.

**Theorems using it:**

> Corollary 2G Part II (B1, proposed)

**Test:**

> Route L (Literature), same form, narrower: an instance, with one discrete variable, of the conditional Gaussian model of Lee and Hastie (2015), §2, eqs. (4)–(5), arXiv:1205.5012v3 p. 4 ('the continuous variables conditioned on the discrete are multivariate Gaussian with common covariance, but with means that depend on the value of the discrete variables'): given $H$ the vector $(x_{\mathcal C},y)$ is Gaussian with a common covariance, and only the mean of the response depends on $H$. Ours, not the paper's: the factor is not observed and is not a candidate, it does not shift the candidates (independence), and the bound on the range of $c$ in units of $\tau$. The paper is about structure learning; it supports that the model class is standard, not any statement about posteriors. Derived in the theorem file (§2.3): the projection residual is $c(H)-Ec(H)+\tau e$, with $e$ standard normal and independent of the candidates and of $H$; it is independent of the candidates and is a finite mixture of normal laws. Also derived: with the dummies of $H$ added to the candidates as predictors, the law is the Gaussian linear model of L-01, so (FG-H) is that model with a discrete predictor left out of the candidates. Not covered by this row: a factor that shifts the candidates, unequal conditional variance.

**Evidence:**

> B1 phase 1 R3 JUDGE_RULINGS.md (dept/theory-b1 ‹commit›); B1 phase 1 R2 CITE_VERIFY.md, V-E6 (claim 1; flag 2 gives the residual form when the factor does not shift the candidates); B1 phase 1 R3 REVIEW_CF.md, REVIEW_CA.md, REVIEW_CN.md (derivation re-derived by the three seats)

**Status:**

> passed

**Row note** (ledger "Row notes"; the same text is the conventions paragraph of §2.3, outside the row text):

> **Note 5 (conventions for L-43; B1 judge, phase 1 R3).** The rows $(H_i,x_{\mathcal C,i},y_i)$ are i.i.d. Only the law of $(x_{\mathcal C},y)$ matters: the row says that this law has such a representation, with $\tau>0$. The maximum and minimum of $c$ are over the levels of positive probability. The probabilities of the levels, $c$, $d$, $\tau$, $m_n$ and $\Sigma_n$ may change with $n$; the number of levels and $C_0$ do not. $H$ is the omitted factor, not the moment matrix $H_n$ of the comparison inequality.

If the notes on main are numbered differently by then, the manager takes the next free number.

### Other ledger changes

**L-29, L-30, L-31, L-32, L-33, Status** (the owner chose Option A with fixed $\varkappa$, so the conditional clauses lapse; no text, test or evidence changes):

> passed

**L-03, L-04, L-05, L-06, Theorems using it:** append

> ; Corollary 2G (B1, proposed): cand.

**L-07, Theorems using it:** append

> ; Corollary 2G (B1, proposed): cand., (a) and (b) in Part II, (b) in Part I

**L-32, Test:** unchanged, including "Not covered by this row: … an omitted discrete factor".

**L-10:** no change from B1. The display fix of its statement cell and the added Evidence (Corollary 3 judge, main `761da5a9`) stand; the B1 test text is untouched.

**L-09:** no change. My round-1 remark that L-09 is retired when Corollary 2G is signed is withdrawn: L-09 is passed, Corollary 3 uses it, and it is the reference experiment of Part II.

**The $\varkappa=1$ form of (R2) and the row (K):** not written; the owner chose fixed $\varkappa$, and the draft keeps the family print.

No "Exact statement" of an existing row changes, so no theorem is marked REVISIT.

**Suggested change-log line:**

> B1 judge, phase 1 R3 (dept/theory-b1 ‹commit›): NEW L-43 (FG-H), passed (Note 5: conventions). Owner's choice recorded (Option A, fixed ϰ): L-29–L-33 status "passed" without conditions. Corollary 2G added to the users of L-03–L-07. L-09 not retired. No row text changed.

## Phase-1 safe stop

| Condition | Verdict |
|---|---|
| The judge rules every approved issue resolved | **Holds.** J1-1 … J1-9 and J2-1 … J2-3 are closed. |
| Nothing theorem-breaking in the last round | **Holds.** |
| Every assumption has a passed test recorded in the ledger | **Holds once the manager writes this ruling**: A9″ L-28, (R1) L-29, (R2) L-30, A7′$^\varkappa$(a) L-31, (FG-0) L-32, (FJ) L-33, (FG-H) L-43, and L-03 … L-07, L-10, all passed. |
| The sketch uses every assumption | **Holds** with item 14 (§5.4). |
| The Haiku ledger check is clean | Open. It runs on the final file. |
| The owner approves | Open. |

**Verdict: phase 1 is ready for the owner's signature after this round. No round 4.** Before the signature:
1. The manager writes the ledger from this ruling.
2. The incorporation edits above are applied to `round3/MERGED.md`.
3. A manager-verified check, with no council round: the Haiku ledger check, word for word, against main as it stands then (today `761da5a9`), for L-28 … L-33 and L-43 with their tests and for the test of L-10; and a diff of the final file against `round3/MERGED.md` showing only the listed edits. If the diff shows anything else, it comes back to me.

A council fix-check is not needed because every statement-level substitution (§7.5, items 1–5) and the row text were reviewed and accepted by the three seats in this round, and the remaining edits are the ones they listed.

**For the owner at approval** (not conditions):
1. Part II now holds for three families: a three-level candidate entered as one number with a nonlinear effect; jointly normal candidates with an omitted discrete factor independent of them (this contains the omitted binary predictor); jointly normal candidates with an independent bounded unexplained part. Unequal variance in Part II remains a remark.
2. Part I concerns the method run with a model-size cap of order $\log n$, not the method's own inclusion probabilities, HPM or MPM.
3. Still open: the method's own posterior for a general residual on a general design.
4. Phase 2 freezes this statement. Its size: Part II small (the line check of the family proposition and of the counterexamples); Part I large (both cores re-run without conditioning on the design). Nothing is line-checked yet.
