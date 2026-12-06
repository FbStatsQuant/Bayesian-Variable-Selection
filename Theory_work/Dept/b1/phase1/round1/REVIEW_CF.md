Overall: A9″, (R1) and (R2) are credible once their test records are corrected, and every claimed relation and example family survives my re-derivation at sketch level, but (C)/(R) pass none of the three credibility routes as ledger assumptions, A10 and A7′(b) change meaning under a general law, and Part I says nothing about the method's own posterior, so Option 1 as written is not ready for sign-off.

# B1, phase 1, round 1 — review, Council-Fable (CF)

Read: `MERGED.md`, `CITE_VERIFY.md`, `THEORY_PROTOCOL.md`, `THEORY_BACKLOG.md` §B1, `LEDGER.md`, [LS] v1.1,
`wave2/M/PROOF.md` §1 and §8, `a6_snr/gauss/COUNTEREXAMPLE_CHECK.md` §1–2, headers of `L-SIZE.md` and `X.md` §4.
Not read: the drafts, other reviews, the P1/P3/T03R cores (so the U1–U11 line references are not checked).
"Re-derived" below means I redid the argument myself at sketch level; nothing is line-checked.

## Verdict by assumption

| Assumption | Route that holds | Verdict |
|---|---|---|
| A9″ (R0) | Fundamental (it is A8(a) in array form); item 9 VERIFIED for the projection framework | credible |
| (R1) | Literature, item 12 (form). Not Fundamental as argued. Items 9, 11 do not support it | credible; record must change (CF-4) |
| (R2) with $2A(\varkappa-1)<1$ | Literature, items 5 and 11 (form and mechanism); threshold by the in-repo counterexample | credible; record and wording must change (CF-5) |
| (C), (R) | none | not credible as ledger rows (CF-1) |
| L-07 with $j_0^\varkappa$ | same route as L-07; formula re-derived | credible, conditional on L-07 |
| A10, A7′(b) "unchanged" | not re-argued for the wider class | need a new paragraph (CF-2) |
| A3–A6 "unchanged" | no test on the ledger yet | CF-11 |

## Remarks

**CF-1 [important]. (C) and (R) pass no credibility route. §2.3, §3 Part II, §6.1 (headline sub-choice), §6.2 rows new-3, new-4.**
- *Fundamental.* The argument is "A9′ gives $P_n^H=G_n^H$". Containing an accepted case is not the rule ("already
  accepted and fundamental to the model"). On that reading every generalisation of A9′ would pass.
- *Literature.* Item 1 is UNREACHABLE, and the proposal itself says it supports the device, not the condition. No
  cited paper assumes contiguity of a moment-matrix law to a Gaussian reference.
- *Empirical.* Not available even in principle: (C) quantifies over all sequences of events, and the §6.6 diagnostic
  checks two statistics.
- *Substance.* (C) is a design condition in disguise. I re-derived §2.4: a Gram matrix fixes $[\mathbf 1,X,y]$ up to a
  left rotation; for sign designs with $p\ge2n$, Odlyzko (item 14, VERIFIED) plus $Q\mathbf 1=\mathbf 1$ forces a
  permutation, so $H_n$ reveals the residual sample and (C) fails for every fixed independent residual with
  $EU^4\ne3$. With Gaussian candidates and a Rademacher residual (C) fails on a reference-null event
  ($\|U\|^2=n$) that has nothing to do with the posterior. Every proved case has Gaussian innovations in the design
  or a departure of order $n^{-1/2}$. Nobody can check (C) for a given law.
- *Why it matters.* Safe stop needs a passed test for every row. A row that reads as design-free but holds only on
  Gaussian-innovation designs also conflicts with the owner's rule that assumptions be shown to hold for real designs.
- *Fix.* Make the ledger rows the primitive hypotheses of E6 and E7 (the design form
  $X=[\mathbf 1,W]B_n+ZL_n$ with the residual form of each), and E8 if kept. Move (C)/(R) to a transfer lemma in the
  supplement. The route for the design row is Literature (Gaussian random designs), which needs a verified item;
  candidates from memory, unverified: Wainwright (2009, IEEE Trans. Inform. Theory 55, sharp thresholds for the Lasso,
  Gaussian ensembles); Raskutti, Wainwright, Yu (2010, JMLR 11, correlated Gaussian designs). If the judge keeps (C)
  as the printed hypothesis, record its test as not passed and print the two failure cases in the statement.
- *Side benefit.* With the family as the hypothesis, phase 2 may argue through the kernel (law of $H_n$ given
  $(W,t,v)$) instead of contiguity, which is what would admit lattice residuals on Gaussian designs (§6.4 item 2).

**CF-2 [important]. A10 and A7′(b) are not "unchanged" in meaning. §3 (hypotheses), §4.3, §6.2 row L-10.**
- *Problem.* Under A9′ the conditional mean is linear, so a sparse $\beta^{\mathcal C}$ is a sparse regression function.
  The proposal now advertises "no linear conditional mean" and "whatever the law of the response", yet keeps A10
  (exact sparsity of the projection) and A7′(b) (every nonzero projected coefficient is large). With a nonlinear mean
  and dependent non-Gaussian candidates the projection is generically dense with small entries.
- *Counterexample.* $x_1$ uniform on $[-\sqrt3,\sqrt3]$ (bounded, symmetric, variance 1);
  $g=(x_1^2-1)/\operatorname{sd}(x_1^2)$; $x_j=\rho_jg+\sqrt{1-\rho_j^2}\,z_j$ for $j\ge2$, with $z_j$ i.i.d. $N(0,1)$
  and $0<|\rho_j|<1$; $y=x_1^2+\varepsilon$. The response depends on $x_1$ only, and A4 holds with a fixed $L$. Then
  $\operatorname{Cov}(x_1,y)=0$ and $c_j:=\operatorname{Cov}(x_j,y)=\rho_j\operatorname{sd}(x_1^2)\ne0$. With
  $D=\operatorname{diag}(1-\rho_j^2)$, $\operatorname{Var}(x_{2:p})=D+\rho\rho^\top$ and
  $\beta^{\mathcal C}_{2:p}=\operatorname{sd}(x_1^2)\,D^{-1}\rho/(1+\rho^\top D^{-1}\rho)$, every entry nonzero. So
  $\beta^{\mathcal C}_1=0$, $|S_0^{\mathcal C}|=p-1$ and A10 fails. With small $\rho_j$, A7′(b) fails as well.
- *Why it matters.* The rows are tagged "no text change", but their credibility was argued only for the linear case
  ([LS], paragraph on when A10 holds). §4.3 is honest about what $S_0^{\mathcal C}$ is; it does not say that A10 itself
  becomes a strong restriction on the wider class.
- *Fix.* Add to §4.3, and to the A10 row's evidence, when A10 holds outside A9′: (a) $E[y\mid x_{\mathcal C}]$ depends on
  $x_T$ only and $E[x_j\mid x_T]$ is linear in $x_T$ for $j\notin T$ (Gaussian or elliptical candidates), or $x_T$ is
  independent of the other candidates; then $S_0^{\mathcal C}\subseteq T$. (b) the counterexample above. I recall,
  unverified, that item 9 (Bühlmann–van de Geer 2015, already read by the verifier) has a support-containment
  result for Gaussian designs; ask the verifier to record it. Narrow the plain English: the widened class is
  "any law whose best linear predictor is sparse with strong coefficients".

**CF-3 [important]. Part I is not about the method's posterior, and the summary lines read broader. §0 items 2 and 5, §3 Part I and its plain English, §6.1 Options 1 and 3.**
- *Problem.* By (1.2) of `wave2/M/PROOF.md` the prior is $\varpi(S)=w(|S|)/W_K$ on $|S|\le K$, so $\Pi^w$ is exactly
  the posterior of the same method with the cap $K=\min\{p,\lfloor n/2\rfloor\}$ replaced by $\bar m_n$. It is a
  different method. Without (SZ) nothing bounds $\Pi(|S|>\bar m_n\mid D_n^{\mathcal C})$, so $\mathrm{PIP}_j$, HPM and
  MPM (what Theorem 5 bridges and the sampler reports) are not covered, and $\mathrm{PIP}^w_j$ may differ from
  $\mathrm{PIP}_j$ by any amount.
- *Why it matters.* For the method's own posterior the net new coverage of Option 1 is Part II alone, i.e.
  Gaussian-innovation designs and vanishing departures. §0 item 4 says so. "The window form is covered for every
  admissible design" and "among models with at most a multiple of $\log n$ predictors the posterior behaves as in
  Corollary 2" will be read as more than that.
- *Fix.* (a) Say in the statement and the plain English: "Part I concerns the method run with the model-size cap
  $\bar m_n$; it does not say that the uncapped posterior puts its mass on such models." (b) List the capped reading
  as its own option (CF-10). Item 16 is VERIFIED for the existence of a size cap in a published prior, with the
  verifier's flag that their consistency theorem does not need it.

**CF-4 [important]. (R1): the recorded support does not survive CITE_VERIFY; a better one exists. §2.2, §6.2 row new-1.**
- *Problem.* "Fundamental: contains A9′" is not the rule (as in CF-1). Of items 9–12: item 9 NOT VERIFIED for (R1)
  (a moment condition), item 11 NOT VERIFIED (Gaussian), item 10 UNREACHABLE, item 12 VERIFIED in form but with a
  fixed design, known variance and noise independent of the design. Our (R1) is marginal and allows dependence on $x$.
- *Judgment.* Credible. In the independent case (R1) is item 12's condition; in the dependent case it asks less than
  a conditional sub-Gaussian bound.
- *Stronger support, derived.* Under the full model A1, A2, A4, A6 and candidate A10, (R1) holds automatically.
  Centred, $\varepsilon_{\mathcal C}=\varepsilon+(x-Ex)^\top\beta^*-(x_{\mathcal C}-Ex_{\mathcal C})^\top\beta^{\mathcal C}$. Each
  term is sub-Gaussian (A1; A4 on $S_0$; A4 on $S_0^{\mathcal C}$), with
  $\operatorname{Var}(x_{\mathcal C}^\top\beta^{\mathcal C})\le\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\sigma_*^2\le\bar\kappa\sigma^2_{\mathcal C}$
  (the R-M1(e) argument with nested linear spaces, no A9′). Hölder with three factors gives
  $E\exp(t\varepsilon_{\mathcal C}/\sigma_{\mathcal C})\le\exp\{3(1+2L^2\bar\kappa)t^2/2\}$, so $K^2\le3(1+2L^2\bar\kappa)$.
  In general: (R1) holds if $y-Ey$ is sub-Gaussian relative to $\operatorname{sd}(y)$, given A4, A6, A10.
- *Fix.* Record the test as Literature (item 12; item 10 when the owner supplies it) plus this lemma. Remove items 9
  and 11 as support for (R1). State in the paper that in the omitted-predictor setting (R1) is not an extra assumption.

**CF-5 [minor]. (R2): correct the record; say plainly how restrictive the threshold is. §2.2, §3, §6.1 sub-choice, §6.2 row new-2.**
- *Record.* "Fundamental: holds with $\varkappa=1$ under A9′" is not the rule. Items 6, 7 are UNREACHABLE; item 8 has
  no threshold. The supports that hold are item 5 (VERIFIED, weaker: one adjusted coordinate) and item 11, Prop 7
  (VERIFIED: $\bar\lambda_{tm}$ is a largest eigenvalue, i.e. a supremum over directions, and enters as the power
  $1/\bar\lambda_{tm}$, which is the mechanism of $\lambda<1/\varkappa$). The credibility paragraph cites items 5–8 and
  omits item 11.
- *Checked.* G-c satisfies (R2) with $\varkappa=\varrho$ in every direction, not only coordinates: for
  $T=a_ww+\sum_ja_jx_j$ the ratio is $(a_w^2v+\|a\|^2)/\{v(a_w^2+\|a\|^2)\}\le1/v$. A's example: $\varkappa=3$, exponent
  $A(\varkappa-1)-\frac12=\frac32$. $j_0^\varkappa$ follows from $j_0\vartheta>(A+\frac12)s_0$. All agree with the proposal.
- *Wording.* (a) (R2) alone restricts nothing: A4 and (R1) give $\varkappa\le CL^2K^2$ by Cauchy–Schwarz. The assumption
  is $\varkappa<1+1/(2A)$: below $1.5$ at $A=1$, $1.25$ at $A=2$. Put the numbers in the plain English. (b) With a
  nonlinear mean the squared lack of fit is part of $\varepsilon_{\mathcal C}^2$ (item 5: $m^2=\sigma^2+\eta^2$), so
  nonlinearity spends the same budget as unequal variance. (c) Tightness is shown for exact selection, part (ii)(b),
  only; "both counterexamples make it tight" in §6.1 should say so (§6.4 item 4 already does).
- *A natural family beyond E5.* Under the full model, $\varepsilon_{\mathcal C}=\varepsilon+r_O$ with $\varepsilon$
  independent of $x$, so $\varkappa-1\le(1-\sigma_*^2/\sigma^2_{\mathcal C})(\varkappa_O-1)$, with $\varkappa_O$ the ratio for
  the left-out signal alone: (R2) holds when the left-out signal is a small share of the residual variance.
- *L-07.* $j_0^\varkappa$ grows without bound as $\varkappa\uparrow1+1/(2A)$ (at $A=1$, $\varkappa=1.4$: $15s_0+1$ against
  $3s_0+1$). It stays a fixed-size floor, so the route is that of L-07.

**CF-6 [minor]. Relations of §2.4: all hold as sketches; two clarifications.**
- *Re-derived, no failing step found.* (C) $\not\Rightarrow$ (R1) (fourth moments give step 4 by Chebyshev). (C), (R)
  $\not\Rightarrow$ the threshold (gated $W$: $E U=E[WU]=0$, ratio $c^2+a^2=2.5$). (R1)–(R2) $\not\Rightarrow$ (C)
  (both examples). (C) or (R) $\Rightarrow$ (SZ), including the $C_{\rm sz}/\eta$ bookkeeping. E6 steps 1–5; E7 (the
  threefold convolution of the law of $(U,U^2)$ has a bounded density, because the fibre is a circle of radius $r$
  and the Jacobian is $2\sqrt3\,r$; hence $\int|\phi|^6<\infty$, which covers the claimed $\int|\phi|^{12}<\infty$);
  E8 (second moment $\le e^{1/4}$).
- *(R) does not imply (C).* Take $dP_n/dG_n$ large on a set of reference probability $1/\log n$ carrying half the
  actual mass. So "(R) suffices alone" is true for (i) only, and (ii) needs (C). Say it once in §2.3.
- *One condition instead of two.* Optimising $R$ in §5.2 step 5 gives $P_n^H(B)\le C\,G_n^H(B)^\gamma+Ce^{-cn}$ with
  $\gamma=c/(C+c)$ for E6 (bounded $V$) and E7; E8 has $\gamma=\frac12$. If a comparison condition is kept at all,
  this single inequality serves both parts; (C) alone is needed only for the fourth-moment variant.

**CF-7 [minor]. "U3 is not replaceable by a tail condition" is not shown. §1.2 last row, §2.6 title.**
The four points are heuristics. Item 13 needs bounded densities and independent coordinates, and "a bound that
loses $c>1$ per dimension fails" is the repo's own step (verifier's caveat). §6.4 item 1 says "No counterexample".
The claim decides Options 3 and 4, so write "not replaced here; open".

**CF-8 [minor]. Lemma SC and verifier findings 1–2. §1.2 (U6 row), §5.3, §6.5 items 2–3.**
- *Finding 1 does not break sufficiency.* SC(a) follows from a direct expansion:
  $Ee^{s\xi}\le1+\frac{s^2}2E\xi^2+\sum_{k\ge3}|s|^kE|\xi|^k/k!$ with $E|\xi|^k\le k!(C\|\xi\|_{\psi_1})^k$, for
  $|s|\le1/(2C\|\xi\|_{\psi_1})$; the leading constant is the variance. (R1), (R2), A4 suffice. Prove it in the file
  and cite only Lemma 2.7.7 (which needs no independence). Items 2 (Thm 2.8.1, 4.6.1) and 3 are templates, not support.
- *Finding 2.* The sketch does not use Hanson–Wright: (N2′) goes through SC(b). The U6 row of §1.2 should say
  "Bernstein and Lemma SC", and note for the owner that the backlog's Hanson–Wright route works only when the
  residual is independent of the candidates.

**CF-9 [minor]. Example labels. §3 plain English, §4.1.**
- E3 is called the failure example of A9′ in [LS]. That example only needs the binary predictor to stay random given
  the candidates; E3 adds independence. With dependence, Part I needs CF-5's bound and E6 does not apply.
- Part II plain English says "any bounded-density law independent of them". E7 also needs bounded support and a
  nondegenerate covariance of $(U,U^2)$.
- E6 needs a Gaussian component in the residual (fixed $a>0$) and a residual that depends on the candidates only
  through $W$. Unequal variance driven by a Gaussian candidate is excluded. Say both in the table.
- E8 is an array in which the departure vanishes; label it "local" in the plain English too.

**CF-10 [minor]. Options, §6.1.**
- *Option 1.* Accurate, with two costs missing: for the method's posterior it covers the same laws as Option 2
  (CF-3), so its gain over Option 2 is the capped statement only, bought with a re-run of both cores; and the
  statement carries two mechanisms, two rates and two sets of constants.
- *Option 2.* "Covers only departures that vanish with $n$" is proved for sign designs with $p\ge2n$; elsewhere it is
  unknown (§6.4 item 1).
- *Option 3.* Add the capped-method reading (CF-3). Its assumptions, (R1) and (R2), are the credible ones.
- *Option 4.* Agreed, not recommended. Item 15 is NOT VERIFIED and item 16's cap is not what gives consistency
  there, so the analogies do not support (SZ) as an assumption.
- *Missing.* Option 2′: Part II with the families as hypotheses (CF-1). With Option 3 at $\varkappa=1$ it is the
  cheapest package in which every row can pass a test.

**CF-11 [minor]. Ledger mechanics. §6.2.**
- A9″ tagged CHANGES L-09 removes the Gaussian residual from the ledger and marks Cor M1 REVISIT while Cor 2G is
  unproved; A9′ is still the reference experiment, E1 and Remark 1. Make A9″ a NEW row and retire L-09 only when
  Cor 2G is signed.
- The L-07 line is tagged CHANGES with REVISIT "none". The text of L-07 does not change; make $j_0^\varkappa$ a NEW
  row or a parameter of the theorem.
- L-03 to L-07 and L-10 are "not yet verified". Part II takes them through Theorems 1–2 as given. Part I re-runs
  the cores and uses them directly, so safe stop needs a test for each; the proposal offers none.
