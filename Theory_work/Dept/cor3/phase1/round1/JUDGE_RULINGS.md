IMPORTANT: 6  NITPICK: 9

# Corollary 3, phase 1, round 1: judge rulings

Judge: Fable 5.2 (Claude Work), effort high, 2026-12-06. Protocol: `Docs/HQ/THEORY_PROTOCOL.md` (main `514b5cdd`).
Read: `round1/MERGED.md` in full, the three reviews, `round1/CITE_VERIFY.md` in full, the two briefs, the ledger on main
(`514b5cdd`), [LS] v1.1 (A8, A9′, A10, Thm M, Cor M1), [PD] v1.1 §0–§6, [PM] Lemma R-M1 and §8.2, [HL] §4, the B1 records
behind the L-10 pass (`dept/theory-b1` `93448be9`: R2 `JUDGE_RULINGS.md` row L-10, R2 `CITE_VERIFY.md` V-L10; R1
`CITE_VERIFY.md` item 9). Not read: the two drafts. Nothing of B1's theorem is used.

**What I checked myself.**
- **D⁺.** [PD] v1.1 Lemma D-3.1(c2): on $(\mathcal G\cap\mathcal E^+_{\rm des})\setminus\mathcal N$,
  $\Pi(\mathrm{Bad}_t\mid D_n)\le e^{-c_\star t}=n^{-2c_HM}$, where $\mathrm{Bad}_t$ (§6 Step 3) is
  $\{d_H>\epsilon_n\ \text{or}\ |S|>s_0+C'_\star t/\log n\}$ and $t/\log n=M/C_\star^2$. Lemma D-3.1(b), (c3) and §6
  Steps 4–5: $P^*(\mathcal G^c\cup\mathcal E^{+c}_{\rm des}\cup\mathcal N)\le n^{-c_HM}$. So D⁺ holds as displayed in
  `MERGED.md` §3.4, with $C_1=C'_\star/C_\star^2$, a function of $(s_{\mathcal C},A,c_\psi,\bar\kappa)$, at the constants
  and threshold of Corollary 2(i). [PM] Lemma R-M1(a)–(d) makes the candidate data a literal A1–A3 problem with truth
  $f_0$, so the whole proof applies, not only its conclusion. [PD] §2.4 confirms the size clause is dropped only at
  Step 3. `DIST12.md` has the checked sha `111c31af7990b881` today.
- **Lemma V, Lemma HL.** Recomputed: $E\min\{1,W^2\}\le1.6\,\epsilon^2$; $EW^4\le128L^4(EW^2)^2$ (uses $L\ge1$);
  Paley–Zygmund gives $1/(512L^4)$; $819.2\,L^4\epsilon^2<1$ when $\epsilon\le1/(29L^2)$; $C_L=162L^2$. Correct. The bound
  covers the plug-in intercept term as well.
- **(II-b) step 2.** $H_T=(n+1)G_T+I$; the centre identity and the three bounds are correct;
  $\|H_T^{-1}(G_T+I)\|\le2/(n+1)$ needs $\lambda_{\min}(G_T)\ge(n-1)/(n+1)$, so $n\ge4/\varphi^2$ (CN-6).
- **CF-3's two cases.** Equal correlation: $\Sigma_{\mathcal C\mathcal C}^{-1}\mathbf 1=\mathbf 1/\{1+(|\mathcal C|-1)\rho\}$,
  so $\gamma_j=\beta^*_O\rho/\{1+(|\mathcal C|-1)\rho\}$ for every $j$. Correct. Correlation $\rho^{|j-k|}$: the Markov
  property gives the nearest candidate on each side. Correct.
- **L-08(b) without White.** Under A8(a), candidates bounded by $C_2$ give
  $E(x_j^2\varepsilon^2_{\mathcal C})\le C_2^2\sigma^2_{\mathcal C}<\infty$. Bounded covariates are Bühlmann and van de
  Geer's (A2) (recorded with its page in the B1 round-1 record, item 9; not quoted in this round's record).

## Remark table

| Remark | Ruling | Item | Reason |
|---|---|---|---|
| CF-1, CA-5, CN-3 (model-size input D⁺) | **IMPORTANT** | J1-1 | D⁺ is true and checked, but it is a display of a proof, not the conclusion of Corollary 2(i). It must be a named, pinned lemma. CN-3's point on Theorem A(ii) is right: that reader theorem is proved under the old A6 and is not the source. |
| CF-9 (status of the inputs) | **IMPORTANT** (merged) | J1-1 | Same mechanism: the ledger tracks rows, not statements or proof displays. One line in the file. |
| CF-2, CA-2, CN-1 (L-09, A9′) | **IMPORTANT** | J1-2 | Sustained: the nonsingularity clause is not covered by "A1 for the candidates"; item 4 is not support (the record says the opposite); items 6, 9, 10 are not tests; the scope must be in the Test. Not sustained: CN-1's demotion of Route F. A9′ is A1 for the measured predictors, and L-01 passed on Route F; the same ruling applies. Route L is recorded as a second leg, so the pass does not rest on Route F alone. |
| CF-6, first bullet (say what Part II is) | **IMPORTANT** (merged) | J1-2 | A corollary titled "under misspecification" whose headline assumes a correctly specified candidate model must say so in the statement's plain English. |
| CF-5, CA-3, CN-2 (L-08(b)) | **IMPORTANT** | J1-3 | The proposed route (same form: White, Buja) is not verified: White is unreachable and Buja et al. leave the moment condition implicit. A route by a verified stronger condition exists. The necessity sentence is not proved for the posterior and goes. The row's parenthesis becomes false. |
| CF-3, CA-7 (part), CN-5 (L-10) | **IMPORTANT** | J1-4 | The pass stands (ruling below). The file must show when A10 holds with left-out predictors: under A9′ it is the binding condition and the recorded sufficient routes are empty there. CN-5's pointer wording is a nitpick inside this item. |
| CA-1 (first sentence), CN-6(1) (headline omits A3) | **IMPORTANT** | J1-5 | With unboundedly many null candidates the headline as printed is false. §1.3 has the bound; §0 must. |
| CF-6, last bullet ((II-b) and ledger Note 2 on L-07) | **IMPORTANT** (merged) | J1-5 | (II-b) uses A7′(b) with $C_\beta>C_{\rm sel}\ge45.25$; the ledger records that no simulated cell meets it. A file that uses the hypothesis says so. |
| CF-7 (Part I uses the inside of the proof of Thm M) | **IMPORTANT** | J1-6 | Avoidable at no cost. Otherwise Part I needs a second pinned proof dependency like D⁺. |
| CF-4, CA-4, CN-4 (L-08(a)) | NITPICK | — | The route stands. The points on $\sigma^2_{\mathcal C}>0$, on a singular design and on Song–Liang are in the Test text below; §2.3 is replaced by it (J1-2, point 1 covers the replacement). |
| CF-6, second bullet ((II-a) is also a corollary of Theorem 1) | NITPICK | — | True. One sentence, optional. It goes into the Theorem 1 brief through D⁺, condition 3. |
| CF-6, third bullet; CA-6 (novelty wording; sharpness note) | NITPICK | — | §1.7 compares with the paper's own selection results, as the brief asked, and is accurate on that reading. Suggested: say "for this posterior" once; in §1.5 note 3 say "at least the effect" and claim a lower bound only once the mass on omitting models is shown. If Castillo, Schmidt-Hieber and van der Vaart (2015) is cited, it goes to the verifier first. |
| CF-8 (§2.1 own-use cell; reading of "used") | NITPICK | — | Apply: A9′, (II-a): "none; through Lemma D⁺ only". The reading is ruled in "Pause check and safe stop", point 3. |
| CA-1, second sentence ($1\le|S_0^{\mathcal C}|$ in (II-b)) | NITPICK | — | The statement already carries it as a hypothesis. Call it "a restriction on the target, inherited from Corollary 2(ii)" in §2.1. |
| CA-7, remainder (keep the passes of L-03–L-07) | NITPICK | — | Confirmed; no action. |
| CN-6(1), second part ("centred") | NITPICK | — | Lemma HL bounds $E_x\Delta(x)^2$ with the plug-in intercept, so the plain English is true as printed. Add "centred" or say "with the fitted intercept". |
| CN-6(2) (name the design window in (II-b)) | NITPICK | — | Apply: $\mathcal E^+_{\rm des}(q_n(1))$ in §3.5 step 2 and in §2.1. |
| CN-6(3) (two slips in §3.5) | NITPICK | — | Apply: $\sigma^2_{\mathcal C}$; and $n\ge4/\varphi^2$ or the bound $1/(n+1)+4/(n\varphi^2)$. Constants are re-derived in phase 2 (O-6). |

Nothing in the three reviews disputes that a statement is true. No seat found a hidden assumption or a dependence on B1;
I found none.

## Required fixes

**J1-1 (D⁺ as a named, pinned lemma).**
1. In §3.4, replace "Input D⁺" by:
   > **Lemma D⁺ (density and model size; a checked lemma of the proof of Theorem 1, not a conclusion of Corollary 2(i)).**
   > Under the hypotheses of Corollary 2(i), with its constants $c_H$, $M_0$ and threshold $n_0(M)$, and with
   > $C_1:=C'_\star/C_\star^2$ (a function of $(s_{\mathcal C},A,c_\psi,\bar\kappa)$): for every fixed $M\ge M_0$ and all $n\ge n_0(M)$,
   > $$P^*\big[\Pi\{d_H(f,f_0)>\epsilon_n\ \ \text{or}\ \ |S|>|S_0^{\mathcal C}|+C_1M\mid D_n^{\mathcal C}\}>n^{-c_HM}\big]\le n^{-c_HM}.$$
   > *Source.* `Dept/wave2/D/PROOF.md` v1.1 (commit `97b9b890`, sha256 `917441014785cc60`): §3.3 (constants), Lemma
   > D-3.1(a), (b), (c2), (c3), §6 Steps 0–5; with `Dept/wave2/M/PROOF.md` Lemma R-M1(a)–(d) (same commit, sha256
   > `92a063a7dd52b1b4`) for the candidate problem. The display used inside is W3-DIST:DIST-1@1.0.3 (1.1)
   > (`Wave3/W3-DIST/lemmas/DIST12.md` @ `111c31af7990b881`; registry `claims.tsv:484`).
2. Delete the reference to `Wave3/W3-DIST/STATEMENT.md` Theorem A(ii) and `claims.tsv:488` as a source in §4 O-1 (old
   A6). It may stay as "reader form under the old A6, not used".
3. §3.6, row Cor M1(i): "not the conclusion: Lemma D⁺, from its proof". Add a row "Lemma D⁺" under checked lemmas. §1.3
   and §1.7 say "Lemma D⁺" where they now say "the model-size bound of its proof".
4. Add to the header: "Inputs as locked at [LS] v1.1 (Theorem 3 = Thm M, Corollary 2 = Cor M1 with A9′) and Lemma D⁺ as
   pinned in §3.4. A change to either statement, to `wave2/D/PROOF.md` §3.3, §5 or §6, or to DIST-1 (1.1), marks
   Corollary 3 REVISIT."
5. Phase 2 writes the derivation of Lemma D⁺ from the pinned lines (the four lines under "What I checked myself"); it
   does not reprove [PD].

**J1-2 (L-09: test, scope, statement).**
1. Replace §2.3 from "**L-08(a).**" to the end of "**L-09 (A9′).**" by the three Test texts of "Ledger rulings",
   verbatim, each followed by its status. Nothing else stays in those paragraphs: no item 4 under "where it holds", no
   item 9 or 10 as support, no "implied by a stronger condition" for Song and Liang.
2. Add to §1.4, as the first sentence of the paragraph on Part II, and to §0 after the headline: "Under A9′ the Gaussian
   linear model is correct for the candidates: in Part II the only misspecification is that predictors may have been
   left out. A response law that no Gaussian linear model fits is covered by Part I only."
3. §5: move item 4 to "known limits of L-09" and keep it for L-08; mark items 2 and 5 "unreachable, not used as a
   test"; mark item 8 "not used".

**J1-3 (L-08(b)).**
1. Route: as in the Test text below (implied by a verified stronger condition; same object). The manager asks the
   verifier for one addendum to `CITE_VERIFY.md`, from arXiv:1503.06426v1: the quote and page of (A2) (bounded
   covariates), and a line on form and strength against A8(b). In the same sitting, the quote of (A5)(b), p. 5, so that
   this record also carries the L-10 object (not a gate).
2. Delete from §2.3 the sentence "It is a condition on the law of the data that cannot be removed for a $\sqrt n$
   rate (…)". §1.5 note 4 stays: it says only that (I-b) is not claimed under A8(a) alone. The Test says
   "sufficient; necessity is not claimed".
3. Tag: **CHANGES L-08 (wording only)**, accepted below. §2.2 copies the new row text from the ledger on main after the
   manager's write; the remark under §2.2 is deleted.

**J1-4 (L-10 with left-out predictors).** Add to §2.3, after the L-09 text, a paragraph "A10 when predictors are left
out", with the content of the row note ruled below: A10 is a condition on $\gamma$; the two recorded sufficient routes
say nothing new under A9′; the three derived cases (correlation $\rho^{|j-k|}$: holds; independent blocks of bounded
size: holds; equal correlation: fails, and "no beta-min" does not cover it). The provers check the three derivations.
State whether the paper's two simulation designs are of the first type only after reading the simulation
specification (pointer: `Docs/HQ/advisers/MILD_POINTS_FABLE_2026-12-01.md:34`, which says $\Sigma_{jk}=\rho^{|j-k|}$ for
both; confirm against the specification itself). In the sentence on passed rows write "recorded in
`Theory_work/LEDGER.md` on main; citation records on `dept/theory-t2` and `dept/theory-b1`".

**J1-5 (statement-side hypotheses).**
1. §0: the headline opens "For $2\le|\mathcal C|\le n^A$ candidates fixed before the data are seen, under A9′, A10 and
   A4–A6 for the candidates, with no beta-min and no fixed eigenvalue floor,".
2. §1.5: add a note for (II-b): "Its hypothesis A7′(b) with $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$ is that of Theorem 2;
   ledger Note 2 on L-07 applies: $C_{\rm sel}\ge45.25$ is a proof constant, and no simulated cell satisfies it. (II-a)
   has no such hypothesis."

**J1-6 (Part I from conclusions only).**
1. §3.2: route 1 (Lemma ID and the conclusion of Thm M(i)) is the proof; route 2 is kept as a cross-check, marked as
   using the inside of [PM] §6.
2. §3.3 step 2: derive the spread from checked lemmas and A8(a), as §3.5 does ($E[v\mid S,D]\le2s_y^2$ by [SC];
   $s_y^2\to\operatorname{Var}(y)$ and $\lambda_{\min}(G_S)/n\to$ a positive limit by the strong law), without [PM] §6
   Step 3. §3.6 then lists, for Part I, Thm M(i) and (ii) as conclusions, and [PM] Lemma M0 only.

Nitpicks marked "Apply" in the table are applied in the same round; the others are optional.

## D⁺

**Ruling: option (a), accepted. D⁺ is a named, pinned checked lemma (text and record in J1-1). The headline stays
(II-a).** It is not a conclusion of a signed result and not a hidden assumption: it uses A9′, A10 and candidate A3–A6
and nothing else, and I verified it line by line against the record.

Conditions.
1. **Record.** `Theory_work/Dept/wave2/D/PROOF.md` v1.1 at commit `97b9b890` (sha256 `917441014785cc60`; council PASS
   2026-12-01), §3.3, Lemma D-3.1, §6 Steps 0–5; `Theory_work/Dept/wave2/M/PROOF.md` Lemma R-M1(a)–(d) at the same
   commit; DIST-1 (1.1) at `111c31af7990b881`. Not Theorem A(ii).
2. **Tracking.** The manager records in `Theory_work/Dept/cor3/STATE.md`, and in the Theorem 1 and Corollary 2 files
   when they are opened, that Corollary 3 depends on these lines (J1-1, point 4).
3. **Theorem 1.** Its phase 1 brief asks the provers to carry the size clause in the statement of Theorem 1 and
   Corollary 2(i) (option (b)). Lemma D⁺ then becomes a signed conclusion. Corollary 3 does not wait for it.
4. **Phase 2.** Lemma D⁺ counts as a proved lemma by pinned reference, with the short derivation written out (J1-1,
   point 5).
5. **Owner.** The phase 1 package says in one line that the headline consumes a display from the proof of Theorem 1,
   which has not yet been through the 12-05 protocol. If the owner declines, (II-a) is withdrawn and the headline is
   (II-b). Option (c) is not used in either case.

## Ledger rulings

The manager writes from this table. ‹commit› = the commit that carries this file on `dept/theory-cor3`.

| Row | Ruling | Status |
|---|---|---|
| L-08, row text | **CHANGES L-08 (wording only): ACCEPT.** Delete "(used only for exact support) " from (b); nothing else changes. Thm M is marked REVISIT (wording only): its statement (i)–(iii) does not contain the parenthesis and is unaffected; the REVISIT is cleared in Theorem 3's own run, where [LS] A8 is aligned. | — |
| L-08(a), Test | **ACCEPT WITH TEXT; write now.** | passed |
| L-08(b), Test | **ACCEPT WITH TEXT; write now.** | accepted, pending Corollary 3 J1-3 (the verifier's quote of (A2)) |
| L-09, Test | **ACCEPT WITH TEXT; write now.** | passed |
| L-10 | **CONFIRMED for Corollary 3.** Row text and Test unchanged. Add the row note below. | passed (unchanged) |
| L-03–L-07 (candidate forms) | No ruling needed; passes stand. | passed (unchanged) |

**Status cell of L-08:** "(a) passed; (b) accepted, pending Corollary 3 J1-3".

**"Theorems using it".** Both rows gain Corollary 3. L-08: "Thm M (any law) ✓; Corollary 3 (phase 1, proposed):
(a) Part I, (b) (I-b)". L-09: "Cor M1 (many candidates) ✓; Corollary 3 (phase 1, proposed): Part II". By the
Theorem 5 precedent also: L-03–L-06 "Corollary 3 (phase 1, proposed): Part II, cand."; L-07 "Corollary 3 (phase 1,
proposed): (II-b), cand., (a) and (b)"; L-10 "Corollary 3 (phase 1, proposed): Part II"; L-01 and L-02 "Corollary 3
via A9′" and "via A10". Only L-08 changes text, so only Thm M is marked REVISIT.

**L-08, Test (exact text).**
> **(a)** Route F (Fundamental): the sampling model (one i.i.d. sequence from one fixed law and a fixed finite candidate set, the classical fixed-dimension setting) with the conditions under which the target exists, is unique and is not degenerate. Finite second moments make the mean squared error finite. Nonsingular $\operatorname{Var}(x_{\mathcal C})$ makes the coefficient vector of the best linear predictor unique; with a singular covariance the predictor is still unique but its coefficients, and so $S_0^{\mathcal C}$, are not. $\sigma^2_{\mathcal C}>0$ keeps the target inside the working family, whose variance is positive; it excludes a response exactly linear in the candidates. Nothing is asked of the law of the response beyond $Ey^2<\infty$. Same ruling as L-28 (the array form). Literature, supporting, verified, same form for the moment and rank conditions: Buja et al. (2019), §3.1–§3.2 and (4), arXiv:1404.1578v4 p. 6 (square-integrable variables, full-rank $E[\vec X\vec X^\top]$, the target is the population least-squares functional and the response surface is not assumed linear; i.i.d. pairs, p. 11; an expository paper, 'stated without regularity conditions', p. 4); Bühlmann and van de Geer (2015), §3, (5)–(6), arXiv:1503.06426v1 p. 3 (i.i.d. rows, second moments, linear projection; stronger in the response law: additive noise independent of the covariates). Same type, not nested: Song and Liang (2015), Condition 4, Theorem 4 and Corollary 2, p. 957 (second moments of the subset; 'no exact multicollinearity' for the support result; a Gaussian linear full model). None of the three states $\sigma^2_{\mathcal C}>0$; that clause rests on Route F. Known limits: predictors or a response without second moments; exactly collinear candidates (a full set of dummy columns, compositional predictors); a candidate set chosen from the same data; a law that changes with $n$. **(b)** Route L (Literature), implied by a verified stronger condition: under (a), bounded covariates (Bühlmann and van de Geer (2015), (A2), arXiv:1503.06426v1 p. 4) give $E(x_j^2\varepsilon^2_{\mathcal C})\le C_2^2\,\sigma^2_{\mathcal C}<\infty$ (derived). Same object, verified: the variance of the least-squares score of the projection is the middle matrix $E[\delta^2\vec X\vec X^\top]$ of the limit law in Buja et al. (2019), Proposition 7, (16)–(18), arXiv:1404.1578v4 p. 15, where the moment condition is left implicit; its finiteness is assumed for the adjusted regressor in Bühlmann and van de Geer (2015), (A6), p. 5. No source that could be read states $E(x_j^2\varepsilon^2_{\mathcal C})<\infty$ in these words. White (1980), International Economic Review 21(1), 149–170, is the expected place and is unreachable; the row does not depend on it. The condition also holds when $E\lVert x_{\mathcal C}\rVert^4<\infty$ and $Ey^4<\infty$ (Cauchy–Schwarz; derived). It is used as a sufficient condition; its necessity is not claimed. Known limit: candidates and a residual with second moments only.

**L-08, Evidence.** "Cor 3 phase 1 R1 JUDGE_RULINGS.md (dept/theory-cor3 ‹commit›); Cor 3 phase 1 R1 CITE_VERIFY.md,
items 3(a), 3(b), 4(a), 4(b), 6(a); for (A2), the round-2 addendum when recorded".

**L-09, Test (exact text).**
> Route F (Fundamental): A9′ is A1 (L-01, passed on Route F) for the candidate data: the Gaussian linear model whose likelihood defines the posterior, stated for the predictors that are measured (`wave2/M/PROOF.md`, Lemma R-M1(a)). Under A9′ the working model is correct for the candidates; the only misspecification it allows is that predictors were left out. I.i.d. pairs and a candidate set fixed before the data are seen are the sampling design. Nonsingular $\operatorname{Var}(x_{\mathcal C})$ is not part of A1 and does not follow from the candidate A5, which bounds only sets of at most $c\log n$ candidates; it is the condition under which the coefficient target and its support are unique (the Fundamental ruling of L-08(a) and L-28). Route L (Literature), implied by a verified stronger condition, for the reading under a larger model: a Gaussian linear model with a jointly Gaussian random design (Wainwright (2009, Lasso), §3 and §3.1, arXiv:math/0605740v1 p. 8: 'each row $x_k$ is chosen as an i.i.d. Gaussian random vector with covariance matrix $\Sigma$', with independent $N(0,\sigma^2)$ noise) satisfies A9′ for every candidate subset with nonsingular covariance (derived from the conditional law of a Gaussian vector, LOCKED v1.1, remark after A9′; not a statement of the paper). Supporting, same model at the full predictor set: Song and Liang (2015), model (1) and density (2), pp. 947, 950. Joint Gaussianity is sufficient, not necessary: under A1, A9′ holds exactly when the left-out signal is affine in the candidates plus an independent centred normal term (the equivalence uses Cramér (1936), Satz 1, Math. Z. 41 p. 406). Known limits. A9′ fails whenever the residual is not normal or depends on the candidates: an active left-out binary predictor that stays random given the candidates; a nonlinear conditional mean, even with a jointly Gaussian design, since the projection error is then not mean-independent of the candidates (Bühlmann and van de Geer (2015), arXiv:1503.06426v1 p. 3: 'we typically have that $E[\varepsilon^{(0)}\mid X^{(0)}]\neq0$'); heteroscedastic noise. An exact linear dependence among the candidates violates the nonsingularity clause. Not support for the row: Bühlmann and van de Geer (2015), Proposition 3 (the support of the projection, not the law of its residual); Zhang and Huang (2008) (Gaussian covariates only). Related work, analogy only: Grünwald and van Ommen (2017) (arXiv:1412.3730v3 read, not the journal text).

**L-09, Evidence.** "Cor 3 phase 1 R1 JUDGE_RULINGS.md (dept/theory-cor3 ‹commit›); Cor 3 phase 1 R1 CITE_VERIFY.md,
items 7, 6, 9, 4(c), 10; T2 phase 1 R1 CITE_VERIFY.md, item 1(a)".

**L-10, scope of the recorded test (CF-3).**
- The pass stands for Corollary 3. It rests on the same-form leg (L-02 items, `dept/theory-t2`) and the same-object leg
  (Bühlmann and van de Geer (A5)(b)). Neither depends on the law of the residual.
- "Must not depend on B1" concerns B1's theorem and rows L-28 onward. V-L10 is a reading of a published paper; it is
  valid at its pinned commit on whichever branch holds it. No re-recording is required. The (A5)(b) quote asked in
  J1-3 makes the Corollary 3 record self-contained; it is not a gate.
- The council brief's sentence "L-10 has no recorded test" was wrong; the ledger on main is right.
- Append to the L-10 Evidence cell: "; Cor 3 phase 1 R1 JUDGE_RULINGS.md (dept/theory-cor3 ‹commit›), scope note".
- **Row note, exact text (new Note 4 under "Row notes"):**
  > **Note 4 (L-10 with left-out predictors; Corollary 3 judge, phase 1 R1, dept/theory-cor3 ‹commit›).** The pass rests on the same-form and same-object legs of the Test, which do not depend on the law of the residual. Under A9′ the two sufficient routes of the Test say nothing new: $E[y\mid x_{\mathcal C}]$ is then linear in the candidates, so the set of variables in the conditional mean is $S_0^{\mathcal C}$ itself. With a sparse full model (A1, A2) and left-out predictors, $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$, and A10 is a condition on $\gamma$, the coefficients of the projection of the left-out signal on the candidates; sparsity of the full model alone does not give it. For jointly Gaussian predictors (derived in the Corollary 3 file): with correlation $\rho^{\lvert j-k\rvert}$ each left-out active predictor projects on its nearest candidate on each side only, so $\lvert S_0^{\mathcal C}\rvert\le\lvert S_0\cap\mathcal C\rvert+2\lvert S_0\setminus\mathcal C\rvert$; with independent blocks of at most $b$ predictors, $\lvert S_0^{\mathcal C}\rvert\le\lvert S_0\cap\mathcal C\rvert+(b-1)\lvert S_0\setminus\mathcal C\rvert$; with equal correlation $\rho\in(0,1)$ and one left-out active predictor, $\gamma_j=\beta^*_O\rho/\{1+(\lvert\mathcal C\rvert-1)\rho\}$ for every candidate, so $S_0^{\mathcal C}$ is all of $\mathcal C$ unless a coefficient cancels, and A10 fails once $\lvert\mathcal C\rvert>s_{\mathcal C}$ although A9′, A4, A5 and A6 hold. Corollary 3(II-a) has no beta-min, but this case is excluded by A10.

**Suggested change-log line.** "Corollary 3 judge, phase 1 R1 (dept/theory-cor3 ‹commit›): L-08 text CHANGED (wording:
the usage parenthesis in (b) deleted; Thm M REVISIT, wording only); L-08(a) passed; L-08(b) accepted, pending J1-3;
L-09 passed; L-10 confirmed for Corollary 3, Note 4 added. Corollary 3 added to the users of L-01–L-10 (no other text
change)."

## Pause check and safe stop

**Pause check: no pause.** Round 1 of 5. No seat and no prover disputes that a statement is true. There is no
empirical route, so no threshold can fail. Round 2 proceeds: the provers apply J1-1 to J1-6 and the "Apply" nitpicks;
the council checks only those fixes.

**What the phase 1 safe stop needs.**
1. **Issues.** J1-1 to J1-6 ruled resolved, with nothing theorem-breaking in the last round.
2. **Ledger.** Every row used has a passed test. Now passed: L-03–L-07, L-08(a), L-09, L-10. Open: **L-08(b)** only. It
   passes in round 2 if the verifier's addendum confirms that (A2) of Bühlmann and van de Geer is almost-sure
   boundedness of the covariates (I confirm on the record; no new argument is needed).
3. **The sketch uses every assumption.** Reading: an assumption that is a hypothesis of an input, or of Lemma D⁺, and
   is used only there, counts as used, provided the where-used table says so (A5; A7′(b); A9′ in (II-a)). With the
   CF-8 edit the table is accurate.
4. **Haiku ledger check.** §2.2 is recopied from the ledger on main after the manager's write (the branch copy is
   behind main, and L-08 changes text).
5. **Owner approval.** The package states in one line each: Lemma D⁺ and its record; the scope sentence of J1-2
   (A9′ is strong; removing it is B1, which Corollary 3 does not use); the L-08 wording change and Thm M's REVISIT
   (wording only); the White papers.

**The White papers.** The safe stop can be reached without them.
- Items 2 and 5 (Econometrica 1980 and 1982) carry no row and are not needed.
- Item 1 (International Economic Review 1980) would add a same-form line to L-08(b) and a supporting line to L-08(a).
  If the owner fetches it, the verifier adds the record and the Test gains one sentence; nothing waits for it.
- If the (A2) addendum fails, L-08(b) is DEFERRED to the owner's fetch of item 1, and the safe stop is reached with
  (I-b) held out of the corollary (Part I = (I-a), which does not use A8(b)); (I-b) returns when the row passes. No
  other statement uses A8(b).
