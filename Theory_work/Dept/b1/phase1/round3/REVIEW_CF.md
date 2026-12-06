Overall: J2-1, J2-2 and J2-3 are fixed with the judge's texts word for word, nothing breaks the theorem, and (FG-H) should be accepted: its derivation is correct, its route is the one that passed for (FG-0), and the statement-level substitutions of §7.5 are exact, with a few consequential edits missing from the list.

# B1, phase 1, round 3 — fix-check and (FG-H), Council-Fable (CF)

Read: `round3/MERGED.md` (§§0–4, 5.1, 5.2, 5.4–7 in full; §5.3 is unchanged Part I text and was not re-read),
`round2/JUDGE_RULINGS.md`, `round2/PACKAGE.md`, `round2/CITE_VERIFY.md` (V-E6), the ledger on main `e6f6ef91`
(L-10, L-28 … L-33, Note 3). Not read: the round-3 drafts, other reviews.
Checked by script: the row texts of L-28 … L-33 and the tests of L-10, L-28 … L-33 appear in the proposal exactly as
on main. Re-derived: "(FG-0) implies (FG)" with its constants; "(FG-H) implies (FG)" with its constants; that every
law of (FG-H) is in the class of V-E6, claim 1. Nothing is line-checked.

## Required fixes

| Item | Verdict | Reason (location) |
|---|---|---|
| J2-1 | FIXED | Part II assumes "(FG-0) or (FJ)"; (i) and *Limits of Part II* carry the judge's clauses (§3). Remark (5) is "Three remarks", with (5c) word for word. §2.3 prints L-32 first, then (FG) as a definition only; (FG-fixed) is gone; the derivation gives $a_0=(1+C_0^2/4)^{-1/2}$, $\lvert V\rvert\le C_0/(2\sqrt{\pi_{\min}})$ and $c_0\ge\operatorname{Var}(W)/2$, all correct. Routes equal the ledger tests; the Theorem 2 items are "not used as support" (§6.5). Plain English, case (1), is the judge's text. Consequential edits done: §0 item 3, §1.2, §2.4, §4.1 (key, E3, E5b, two E6 lines, both instances), §5.2 heading, §5.4, §6.1. |
| J2-2 | FIXED | The last plain-English sentence of Part II is the judge's text, word for word (§3). |
| J2-3 | FIXED | The sentence for the paper (§2.2), the E5b row with its Part I cell, and the added sentence on the dense example (§4.1) are the judge's texts. |
| N2-1 … N2-4 | applied | No nesting claim; the local-departure sentence and the E1 clause are in; §3 writes the cap as $\min\{p,\lfloor n/2\rfloor\}$ and keeps $K$ for (R1); pointers sit outside the row texts. |

No new theorem-breaking issue in §§0–6.

## (FG-H)

**1. The derivation "(FG-H) implies (FG)" is correct.** Re-derived:
- The conditional law of $y-c(H)-d^\top x_{\mathcal C}$ given $(H,x_{\mathcal C})$ is $N(0,\tau^2)$ for every value, so
  $y=c(H)+d^\top x_{\mathcal C}+\tau e$ with $e$ independent of $(H,x_{\mathcal C})$. With $H$ independent of the candidates,
  $H$, $x_{\mathcal C}$ and $e$ are mutually independent.
- $c(H)-Ec(H)$ and $e$ are uncorrelated with the candidates, so $\beta^{\mathcal C}=d$,
  $\varepsilon_{\mathcal C}=h(H)+\tau e$ and $\sigma^2_{\mathcal C}=\operatorname{Var}(c(H))+\tau^2$.
- This is (FG) with $k=0$: $w\equiv1$, $c_0=1$, $x_{\mathcal C}=m_n+\Sigma_n^{1/2}z$, $V=h(H)/\sigma_{\mathcal C}$,
  $a_n=\tau/\sigma_{\mathcal C}$. $z$ is independent of $(V,e)$ and $e$ of $(V,z)$ by mutual independence; $EU=0$, $EU^2=1$.
- Constants: $\lvert h\rvert\le R\le C_0\tau$ gives $\lvert V\rvert\le C_0$; $\operatorname{Var}(c(H))\le R^2/4$ gives
  $a_n\ge(1+C_0^2/4)^{-1/2}$. They depend on $C_0$ only. The level probabilities and the number of levels do not enter,
  so arrays with a vanishing level are covered.
- The council's array ($\beta^*_O=n^{1/4}$, $\sigma_*=1$) has $R/\tau=n^{1/4}$ and is excluded.
- (FG-H) is not inside (FJ) (a normal mixture has unbounded support) and not inside (FG-0), so it is a third family.

**2. The proposed route is valid, on the same footing as L-32.** Given $H$, $(x_{\mathcal C},y)$ is Gaussian with mean
$(m_n,\,c(H)+d^\top m_n)$ and one positive-definite covariance for all levels. That is an instance, with one discrete
variable, of the class VERIFIED in V-E6, claim 1. The test takes only claim 1 from the paper, lists as "ours" what the
paper does not give (the factor is hidden, it does not shift the candidates, the range bound), and puts the residual
form in the file. Its evidence line describes the verifier's flag 2 accurately. The judge named this route in J2-1,
point 7. No new citation is needed.
One supporting fact the test could add, with no citation: the full law satisfies A1 (L-01) with predictors
$(x_{\mathcal C},\text{dummies of }H)$, so (FG-H) is the omitted-predictor setting of the corollary itself.

**3. §7.5: exact for the statement, incomplete elsewhere.** Items 1–5 (the Part II heading and first sentence, (i),
*Limits*, Remark (5c), the plain English) are exact and consistent with §7.2; the J2-2 sentence stays true. Items 6–9
are right as far as they go. Missing from the list: see CF3-1.

**Verdict: ACCEPT** (FG-H) as a NEW row with the text of §7.1 and the test of §7.3. It brings E3, the omitted binary
predictor of the locked statements, into the hypotheses of Part II. It adds no unequal conditional variance, as §7.4
says.

## Remarks

**CF3-1 [minor]. §7.5 omits consequential edits outside the statement block.**
- *Problem.* If (FG-H) is accepted and only §7.5 is applied, these lines become false or stale:
  §0 item 5 ("A third family … is proposed separately in §7; items 1–4 do not include it");
  the header ("Part II uses L-32 and L-33");
  §5.4, the cell of the family row ("(FG-0) implies (FG) by §2.3" needs "and (FG-H), by its derivation");
  §6.1, *Selected forms* ("the two family hypotheses");
  §6.2, first sentence ("The six rows below");
  §6.5, V-E6, "Used for" (add (FG-H));
  §7 itself and merge notes 2–3, which describe the family as outside the corollary.
  Optional: §1.2, first row, may add that (FG-H) also has independence.
- *Fix.* Add these to §7.5 as items 10–16, with §7 dissolved into §2.3 (row, plain English, derivation) and §6.2 (test).

**CF3-2 [minor]. §7.1, conventions: say how the hidden factor enters the sample.**
- *Problem.* A9″ makes the pairs $(x_{\mathcal C,i},y_i)$ i.i.d.; the row introduces a variable that is not observed, and
  (FG) asks for i.i.d. rows including it.
- *Fix.* Add to the conventions: "The rows $(H_i,x_{\mathcal C,i},y_i)$ are i.i.d. Only the law of $(x_{\mathcal C},y)$
  matters: the row says that this law has such a representation, with $\tau>0$." This changes no proof step.
