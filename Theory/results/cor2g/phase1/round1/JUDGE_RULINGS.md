IMPORTANT: 9  NITPICK: 7

# B1 (Corollary 2 without Gaussian residuals), phase 1, round 1: judge rulings

Counts are after merging duplicates: 9 required fixes (J1-1 … J1-9) and 7 nitpicks (N1 … N7). The 33 council remarks are ruled one by one in the table.

Read: `MERGED.md`, `CITE_VERIFY.md`, the three reviews, the council brief, the protocol, the ledger and the backlog on main, [LS] v1.1 (A9′, A10, Thm D, Thm S, Cor M1), `wave2/M/PROOF.md` §1 and §8, `P3/PROOF_v2.tex` (events G1–G4, `lem:Gprob`), `shared/L-SIZE.md` §3, `shared/L-DES.md` (DG), the G-c check §1–2, and the Theorem 2 round-1 rulings (precedents N3 and N10). Not read: the two drafts; the P1, T03R and X cores beyond the lines named, so the line references of U1–U11 are not checked.

Re-derived by me: CA-3's counterexample (all moment identities, A4 on sparse sets, the statistic and both laws); CN-6's counterexample; CA-4's $t_3$ example; the failure of SC(b) for all $x$; CF-2's dense projection; CF-4's lemma; CF-5's Cauchy–Schwarz remark and its omitted-signal bound; CA-2's example; CA-10's slope $8/7$; CN-3's values of $C_*$; CF-6's optimisation of $R$; the row-rotation step of §5.2; that $\Pi^w$ is the method's posterior with cap $\bar m_n$. Not line-checked by anyone: §5.2 steps 2–4 and the Fourier bound, A's counterexample at $p=n$, the Part I cores.

## Pause check

**No pause condition holds.**
- *Cap.* Round 1 of 5.
- *Empirical threshold.* No experiment was run and no assumption is routed Empirical.
- *Truth of the statement.* Nobody disputes Corollary 2G. Part I and Part II are conditional statements; no reviewer gives a law that satisfies the hypotheses of a part and violates its conclusion, and I found none.
  - **CA-3 is correct, and it concerns an example family, not the statement.** In the triangular array ($D\sim$ Bernoulli$(1/n)$, $W=S\{D+(1-D)/(n-1)\}$, $V=cS(1-2D)$) every condition printed for E6 holds row by row, the statistic $\sum W_iU_i/(\sum W_i^2)^{1/2}$ is a function of $H_n$, it is $N(0,1)$ under the reference and $c\sqrt n+aN(0,1)$ with probability tending to $e^{-1}$ under the data. So the claim "E6 satisfies (C) and (R)" is false as written. The cause is that $\lambda_{\min}E[ww^\top]=1/(n-1)\to0$; §5.2 steps 2 and 4 silently use a law of $(W,V)$ that does not change with $n$. With a fixed law (or uniform bounds) the claim stands at sketch level, and CA says so. Fix: J1-2.
  - **CN-6 is correct, and it concerns one cell of the example table.** With $q_n=n^{-1/2}$, $\beta^*_O=n^{1/4}$, $\sigma_*=1$: $a\to1/\sqrt2$, yet $v$ is of order $n^{1/4}$ under the data and $O_P(1)$ under the reference, so (C) fails. The E3 cell names only "$a$ bounded below" and omits the bounded $V$ that E6 itself requires. Fix: J1-2.
  - Four sentences around the statement are false as written and are repaired without touching its claims: Remark (2) of §3 (CA-2; J1-4), the plain-English description of E7 (CA-4; J1-2), SC(b) for all $x$ and the formula for $C_{\rm sel}(s,A,\varkappa)$ in the sketch (CA-6, CN-3; J1-7, J1-5).

**For the owner** (not pause conditions):
1. No option proves Corollary 2 for the method's own posterior with a general residual on a general design. For that posterior the proposal covers three families only (J1-1). For a general sub-Gaussian residual it covers the method run with a model-size cap of order $\log n$ (J1-3). The missing step is a bound on the model size without the Gaussian identity; it is open, with no counterexample.
2. Part II's hypotheses are design families. That departs from the standing line that assumptions on $X$ are general and families are examples. The alternative print keeps a comparison condition in the statement, which nobody can check for a given law (Options).
3. The Hanson–Wright route named in the backlog works only when the residual is independent of the candidates (J1-7, point 5).
4. Unreachable papers: only item 10 (Wainwright 2019, Thm 7.13) can still add support, for (R1). Items 1, 6, 7 no longer carry any test.
5. J1-4, J1-7 and most of J1-5 are needed only if Part I stays. A choice between the options before round 2 would save that work.

## Remark table

| Remark | Council level | Ruling | Item | Reason, in one line |
|---|---|---|---|---|
| CF-1 | important | **IMPORTANT** | J1-1 | Correct. "Contains A9′" is not rule 2 (T2 N10 reads rule 2 narrowly); item 1 is unreachable and supports the device only; no experiment can test a statement about every sequence of events. |
| CN-1 | important | **IMPORTANT** | J1-1 | Same as CF-1. Its example that (R) does not imply (C) is correct. |
| CA-5 | important | **IMPORTANT** | J1-1, J1-5 | Same as CF-1 for (C), (R); same as CF-4, CF-5 for the records of (R1), (R2). |
| CF-6 | minor | **IMPORTANT** | J1-1 | Point 1 confirms the relations (no action). Points 2–3 are right: (R) does not imply (C), and one inequality serves both parts ($\gamma=c/(C+c)$, re-derived). |
| CA-1 | important | **IMPORTANT** | J1-4, J1-1 | Correct. (C) gives the size bound in probability only; the displayed (SZ) has a polynomial outer bound. The two must have two names. |
| CA-3 | important | **IMPORTANT** | J1-2 | Correct (Pause check). E6 needs a fixed law of $(W,V)$ or uniform bounds. |
| CN-6 | important | **IMPORTANT** | J1-2 | Correct (Pause check). |
| CA-4 | important | **IMPORTANT** | J1-2 | Correct. A standardised $t_3$ residual has a bounded density and violates (C) and (R); the plain English of §3 says "any bounded-density law". E4, E5 omit (R1). |
| CF-9 | minor | **IMPORTANT** | J1-2 | Same as CA-4, CN-6; the labels of E3, E6, E8 must say what they require. |
| CN-7 | minor | **IMPORTANT** | J1-2 | Points 1, 2, 4 correct (ratio $2.0$, not $2.5$, without symmetry of $W$). Point 3: the needed condition is a uniform lower bound on $E[ww^\top]$ with $w=(1,W^\top)^\top$; §5.2 already uses a basis of the column space, so rank is not what breaks. |
| CF-3 | important | **IMPORTANT** | J1-3 | Correct. By (1.2) of `wave2/M/PROOF.md`, $\Pi^w$ is the method's posterior with cap $\bar m_n$ in place of $K$. Nothing bounds $\Pi(\lvert S\rvert>\bar m_n)$, so the method's PIPs, HPM and MPM are not covered. |
| CF-7 | minor | **IMPORTANT** | J1-3 | Correct. §2.6 gives heuristics and §6.4 item 1 says "no counterexample". An unproved impossibility may not be the stated reason why Part I stops at the cap. |
| CA-2 | important | **IMPORTANT** | J1-4 | Correct. $p=2$, $\bar m_n=s_{\mathcal C}=1$: $\Pi^w\ne\Pi$ although $p\le c_w\log n$. |
| CN-4 | important | **IMPORTANT** | J1-4 | Correct. $c_w$ is never fixed, and the onsets depend on it. The statement is frozen after phase 1. |
| CF-4 | important | **IMPORTANT** | J1-5 | Correct (verifier's finding 3). Its lemma is right: under the full model (R1) holds with $K^2\le3(1+2L^2\bar\kappa)$. |
| CN-2 | important | **IMPORTANT** | J1-5 | Correct on the citations. Not adopted: "(R1) passes Fundamental as a relaxation of A9′"; that is the argument CN-1 rejects for (C). |
| CF-5 | minor | **IMPORTANT** | J1-5 | Correct. A4 and (R1) give (R2) with some $\varkappa\le CL^2K^2$, so the assumption is the bound $\varkappa<1+1/(2A)$; it belongs in the row text. |
| CN-3 | important | **IMPORTANT** | J1-7, J1-5 | Points 1–2: same as CA-6, CF-8. Point 3 correct: $C_*=2s_0+3[Aj_*+s_0+\log(j_*+1)+1]$ must be taken at $j_*=j_0^\varkappa$. |
| CA-8 | minor | **IMPORTANT** | J1-5, J1-6 | Correct: the floor at $j_0^\varkappa$ is a separate row; L-10 has no passed test; L-03 … L-07 are passed on main. |
| CF-2 | important | **IMPORTANT** | J1-6 | Correct. Counterexample re-derived: $\beta^{\mathcal C}_1=0$, every other entry nonzero, so A10 fails although the response depends on $x_1$ only. |
| CA-10 | minor | **IMPORTANT** | J1-6 | Correct: slope $8/7$. The sentence of §4.3 on nonlinear effects is false as a general statement, and it is paper text about the target. |
| CA-6 | important | **IMPORTANT** | J1-7 | Correct. SC(b) for all $x$ is false; the constant $\varkappa$ needs the moment expansion, not the cited theorems. |
| CA-7 | important | **IMPORTANT** | J1-7 | Correct. The sample-residualised score has the extra term $\widehat G_{J0}\widehat G_{00}^{-1}s_0$; the relative bound $\mathcal E_3$ alone does not give the additive error. No new assumption is needed. |
| CF-8 | minor | **IMPORTANT** | J1-7 | Correct: SC(a) follows from (R1), (R2), A4 by a direct expansion; Hanson–Wright is not used and could not be. |
| CF-10 | minor | **IMPORTANT** | J1-8 | Correct on every option. |
| CA-11 | important | **IMPORTANT** | J1-8, J1-3 | Correct. One limit: its finite-row-type design has rank at most the number of types, so $p$ is bounded there. It shows that "only vanishing departures" is unproved outside sign designs, not that Part II reaches discrete designs in high dimension. |
| CN-8 | important | **IMPORTANT** | J1-8 | Correct on the three understated costs and on items 15–16. |
| CF-11 | minor | **IMPORTANT** | J1-9 | Points 1–2 correct. Point 3: see N7 and J1-6. |
| CN-5 | important | **IMPORTANT** | J1-9 | Points 1–2 correct. Point 3: see N7 and J1-6. |
| CN-9 (point 1) | minor | NITPICK | N1 | Correct: the Odlyzko sketch needs $EU^4<\infty$, or the threshold $1$ when $EU^4=\infty$. |
| CN-9 (point 2) | minor | NITPICK | N2 | Correct: "(C) or (R) implies (SZ)" uses A10 and the candidate A3–A6 for the reference. Say so. |
| CN-9 (point 3) | minor | NITPICK | N3 | Correct: $c_D$ is the determinant constant of L-DES. Use $c_H^{\rm ref}$ for the exponent of Thm D. |
| CA-9 | minor | NITPICK | N4 | Correct, and consistent with §6.4 item 4. The wording is adopted in J1-5, point 4. |
| CA-12 | important | NITPICK | N5 | Correct: a ratio to a Gaussian median at $p\le24<n$ cannot certify either threshold of (SZ). Option 4 is removed, so nothing depends on it. |
| CA-13 | minor | NITPICK | N6 | Correct: Lemma S needs conditioning on $(X,\eta)$ and a lower bound on $\operatorname{Var}(g)/\sigma^2_{\mathcal C}$; E6 overlaps Option 5 and does not contain it. Option 5 is not on the table. |
| CF-11 (point 3), CN-5 (point 3) | minor, important | NITPICK | N7 | Wrong for L-03 … L-07: they are passed on main (T2 R1, R2). The copy of `LEDGER.md` on `dept/theory-b1` is behind main. Right for L-10 (J1-6). |

Remarks ruled wrong: none in full. Inexact sub-points: N7; CN-2 on the Fundamental route of (R1); CN-7 point 3; CA-11's discrete design; CF's overall line "every example family survives", which holds only for a fixed law of $(W,V)$.

## Required fixes

Round 2: the council checks only J1-1 … J1-9. Every new citation goes to the Sonnet verifier before the council sees the proposal.

**J1-1. Part II rests on primitive family hypotheses; the comparison condition becomes a lemma.** (CF-1, CN-1, CA-5, CF-6, CA-1, CN-8)
1. §2.3 and the tests line of §6.2: delete "Fundamental: A9′ gives $P_n^H=G_n^H$" and item 1 as tests of (C) and (R). Rows new-3 and new-4 are rejected (Ledger rulings).
2. Part II is restated in three pieces.
   - *Hypotheses:* the named families, each with an exact text (J1-2): the Gaussian-innovation design with a Gaussian-smoothed residual (now E6, bounded $V$), and jointly Gaussian candidates with an independent residual (now E7). These are the proposed ledger rows.
   - *Transfer lemma (internal, no ledger row):* if there are fixed $C_K,c_K>0$ and $\gamma\in(0,1]$ with $P_n^H(B)\le C_K\,G_n^H(B)^\gamma+C_Ke^{-c_Kn}$ for every measurable $B$ and all large $n$, then II(i) holds in its polynomial form with any $\eta<\gamma$, and II(ii) holds.
   - *Family proposition:* each family satisfies the inequality (optimise $R$ in §5.2 step 5).
3. E8 is an array in which the residual law tends to the normal law at rate $n^{-1/2}$. It stays a remark. The fourth-moment variant of E6 gives (C) only, hence II(ii) and II(i) in probability; it stays a remark or is dropped. Either becomes a hypothesis only with its own row and route.
4. §2.3 says once that the polynomial condition does not imply the qualitative one (CN-1's mixture, or CA-1's conditioning on a set of reference mass $1/\log n$). With the single inequality the distinction disappears.
5. The statement and the plain English of Part II print its limits: the comparison holds for the named families; it fails for a lattice residual with jointly Gaussian candidates, and for i.i.d. sign designs with $p\ge2n$ and any fixed independent residual with $EU^4\ne3$; elsewhere it is not known. "Design-agnostic" is deleted from §6.1.
6. Each family row needs a route. Design side: for jointly Gaussian rows, Wainwright (2009, Lasso), rows $N(0,\Sigma)$, is already verified in the Theorem 2 record (item 8; item 7 for the standard ensemble); the verifier confirms the match for this use. The Gaussian-innovation form needs a verified item (CF names two candidates, unverified). Residual side: each residual condition needs a verified item or an implication from one. A family whose hypotheses pass no test stays an example in the supplement and is not a hypothesis of the corollary.

**J1-2. Example families carry their exact hypotheses.** (CA-3, CN-6, CN-7, CA-4, CF-9) Edits to §0, §2.4, §3 (plain English), §4.1, §4.2, §5.2:
1. E6: add "the joint law of $(W,V)$ does not depend on $n$" (or CA-3's uniform version: $\lvert W\rvert,\lvert V\rvert\le C_0$, $\lambda_{\min}E[ww^\top]\ge c_0>0$, $a\ge a_0>0$, constants free of $n$). Write $w=(1,W^\top)^\top$, $E[wU]=0$, $EU^2=1$. $B_n$, $L_n$ are such that A9″ and the candidate A4–A6 hold. The table says: the residual depends on the candidates only through $W$ and has a Gaussian component; unequal variance driven by a Gaussian candidate is not covered. The fourth-moment variant needs $\sup_nEU^4<\infty$ and gives (C) only. §5.2 steps 2 and 4 say where the fixed law is used. CA-3's array goes into §4.2.
2. E3, Part II cell: "yes when the candidates are jointly Gaussian and $\lvert\beta^*_O\rvert/\sigma_*$ is bounded (then $V$ is bounded and $a$ is bounded below)". CN-6's example goes into §4.2. The row says that E3 adds independence of the omitted predictor from the candidates to the [LS] example.
3. E4: add (R1). E5: $e$ centred, with unit variance and sub-Gaussian with a fixed $K_e$; then (R1) holds with $K=\sqrt\varkappa K_e$. E2, E3: one $K$ for the whole array.
4. E7, in §0 item 3 and the plain English of §3: replace "any bounded-density law independent of them" by the hypotheses of E7 (fixed law, bounded density, bounded support, mean 0, variance 1, nondegenerate covariance of $(U,U^2)$). Add that a standardised $t_3$ residual violates (C) and (R).
5. E8 is labelled "local departure (an array; the departure vanishes at rate $n^{-1/2}$)" in the table and the plain English.
6. §2.4, gated example: $P(W=1)=P(W=-1)=q/2$.

**J1-3. Part I is stated as a result about the size-capped posterior.** (CF-3, CF-7, CA-11, CN-8)
1. §3, first sentence of Part I, and its plain English: "Part I concerns $\Pi^w$, the posterior of the same method run with the model-size cap $\bar m_n$ in place of $K=\min\{p,\lfloor n/2\rfloor\}$. It does not say that the method's posterior $\Pi$ puts its mass on models of at most $\bar m_n$ predictors. Without a bound on $\Pi(\lvert S\rvert>\bar m_n\mid D_n^{\mathcal C})$, the method's inclusion probabilities, HPM and MPM are not covered, and $\mathrm{PIP}^w_j$ can differ from $\mathrm{PIP}_j$."
2. §0 items 2 and 5 and the plain English of §3: "the posterior behaves as in Corollary 2" becomes "the size-capped posterior behaves as in Corollary 2".
3. §1.2 (last row) and the title of §2.6: "U3 is not replaceable by a tail condition" becomes "U3 is not replaced here; whether (R1)–(R2) control the model size of $\Pi$ is open (no proof, no counterexample)". The four points of §2.6 are labelled heuristics, with the verifier's limits on item 13 (independent coordinates with bounded densities; the step "a loss of $c>1$ per dimension fails" is the repo's own).

**J1-4. The window and the size bridge.** (CA-2, CN-4, CA-1) Needed only if Part I stays.
1. §3, Setting: "Fix $c_w>0$. $\bar m_n$ is a deterministic integer with $s_{\mathcal C}\le\bar m_n\le c_w\log n$ (for $n$ with $s_{\mathcal C}\le c_w\log n$)."
2. Part I and Remark (3) state the dependence on $c_w$: $n_0(M)$ and the onsets of (ii) depend on $c_w$; the sketch shows whether $c_H$, $M_0$, $C_{\rm sel}$ do (CN-4: they do not). A4, A5 and (R2) are used on the single window that contains every union $S\cup S_0^{\mathcal C}$ with $\lvert S\rvert\le\bar m_n$, i.e. $c=c_w+s_{\mathcal C}$; the reference to the windows of Thm D note 2 and Thm S note 5 is replaced.
3. Remark (2), second sentence: "If $\bar m_n\ge\min\{p,\lfloor n/2\rfloor\}$, then $\Pi^w=\Pi$; this choice is possible when $p\le c_w\log n$." The same correction in §6.3 (Theorem 3 bullet).
4. §2.4, §2.5 and the merge table use two names. **(SZ)**: as displayed, outer probability at most $n^{-M}$; it holds under A9′ and under the polynomial comparison, with $C_{\rm sz}/\eta$. **(SZ-P)**: for each fixed $M$ the outer probability tends to 0; this is all the qualitative comparison gives. The bridge $\Pi(B)\le\Pi^w(B)+\Pi(\lvert S\rvert>\bar m_n)$ needs $\bar m_n\ge C_{\rm sz}M'\log n$, so $c_w\ge C_{\rm sz}M'$ with $M'$ set by the wanted exponent. (SZ) carries I(i) and I(ii) to $\Pi$; (SZ-P) carries the $O_P$ statements and I(i) in probability only.

**J1-5. (R1) and (R2): the records, the text of (R2), and what $\varkappa>1$ costs.** (CF-4, CF-5, CN-2, CA-5, CN-3, CA-8)
1. (R1), §2.2 and §6.2: the route is Literature, item 12 (form), with the verifier's differences. "Fundamental: contains A9′" and items 9, 11 are deleted as support. Item 10 is "with the owner; supporting only".
2. §2.2 gains the lemma with CF-4's proof: under the full model A1, A4, A6 and the candidate A10, (R1) holds with $K^2\le3(1+2L^2\bar\kappa)$. General form: (R1) holds if $(y-Ey)/\operatorname{sd}(y)$ is sub-Gaussian with a fixed constant, given the candidate A4, A6, A10. One sentence for the paper: in the omitted-predictor setting (R1) is not an extra assumption.
3. (R2): the bound on $\varkappa$ moves into the assumption (text in Ledger rulings). The plain English gives the numbers ($\varkappa<1.5$ at $A=1$, $\varkappa<1.25$ at $A=2$) and says that with a nonlinear conditional mean the squared lack of fit is part of $\varepsilon_{\mathcal C}^2$ (item 5), so nonlinearity and unequal variance spend the same budget.
4. (R2) record: Literature, item 5 (Definition 11.4 and Lemma 11.4; one adjusted coordinate, so weaker) and item 11 (Proposition 7: the largest eigenvalue of the variance-inflation matrix enters as the power $1/\bar\lambda_{tm}$; Gaussian errors, fixed design, known covariance). Item 8 is supporting. Items 6, 7 are unreachable and not part of the route. "Fundamental: holds with $\varkappa=1$ under A9′" is deleted. The threshold is shown necessary for exact selection, (ii)(b), only, and only in the strict case $A(\varkappa-1)>\tfrac12$ (G-c, line-checked; A's example, a sketch); the boundary, part (i) and individual designs are open. §6.1 "both counterexamples make it tight" says this.
5. §4.1 gains CF-5's family: under the full model, $\varkappa-1\le(1-\sigma_*^2/\sigma^2_{\mathcal C})(\varkappa_O-1)$.
6. If $\varkappa>1$ is kept: (a) the floor at $j_0^\varkappa$ is a NEW row and L-07 is unchanged; (b) §5.3 takes $C_*$ at $j_*=j_0^\varkappa$ inside $C_{\rm sel}(s,A,\varkappa)$, not $\varkappa\,C_*(j_0)$; (c) §3 and §6.1 say that $j_0^\varkappa$ and $C_{\rm sel}(s,A,\varkappa)$ grow without bound as $\varkappa\uparrow1+1/(2A)$ (at $s_0=5$, $A=2$, $\varkappa=1.24$: $j_0^\varkappa=626$ against $26$; $\varkappa C_*$ about $4.7\times10^3$ against about $240$).

**J1-6. A10, A7′(b) and the meaning of the target under a general law.** (CF-2, CA-10, CA-8)
1. §4.3 gains a paragraph "When A10 holds outside A9′". (a) Sufficient: $E[y\mid x_{\mathcal C}]$ depends on $x_T$ only, and for each $j\notin T$ either $E[x_j\mid x_T]$ is affine in $x_T$ (jointly Gaussian or elliptical candidates) or $x_T$ is independent of the other candidates; then $S_0^{\mathcal C}\subseteq T$. (b) CF-2's counterexample: the response depends on $x_1$ only, yet $\beta^{\mathcal C}_1=0$ and every other coefficient is nonzero, so A10 fails, and A7′(b) fails for small $\rho_j$. (c) With a nonlinear mean and dependent non-Gaussian candidates the projection is generically dense with small entries, so A10 and A7′(b) are strong restrictions on the wider class.
2. §4.3, second bullet: replace the sentence "A candidate that acts only nonlinearly, or only on the variance, has zero projected slope … excludes it" by: "A candidate is outside $S_0^{\mathcal C}$ exactly when the response is uncorrelated with the part of that candidate that the other candidates do not explain linearly. A purely nonlinear effect can have a nonzero projected slope ($x$ uniform on $\{-1,0,2\}$, $y=x^2+e$: slope $8/7$) or a zero one (a symmetric candidate with an even effect, as in the instance of E6). The posterior is shown to exclude such a candidate only under the exact-selection hypotheses of (ii)(b)."
3. §0 and the plain English of §3: "whatever the law of the response" becomes "for any law of the response whose best linear predictor from the candidates is sparse (A10) and has a bounded signal-to-noise ratio (A6), and, for exact selection, strong coefficients". In §1.2 the verdict "Linear conditional mean: not needed" adds "A10 then restricts the law (§4.3)".
4. L-10 has no passed test. Round 2 proposes one: Literature, the same form as the verified items of L-02 (a fixed bound on the number of nonzero coefficients of the target), applied to the projection, plus what item 9 states about the sparsity of its projection $\beta^0$ and about support containment for Gaussian designs (the verifier records quote and page). The test text carries the note of point 1(c).

**J1-7. Lemma SC and the sample-projection step.** (CA-6, CA-7, CN-3, CF-8) Needed only if Part I stays.
1. SC(a) is proved in the file by the moment expansion ($Ee^{s\xi}\le1+\tfrac{s^2}2E\xi^2+\sum_{k\ge3}\lvert s\rvert^kE\lvert\xi\rvert^k/k!$, $E\lvert\xi\rvert^k\le k!(C\lVert\xi\rVert_{\psi_1})^k$, for $\lvert s\rvert\le1/(2C\lVert\xi\rVert_{\psi_1})$). It uses (R1), (R2), A4 and the projection identity only. The only citation is Lemma 2.7.7 of item 2. In §6.5, Theorems 2.8.1, 4.6.1, 6.2.1 of item 2 and item 3 are marked "template, not support".
2. SC(b) is stated on an explicit range of $(d,x)$ that covers every use ($x=O((\log n)^2+M\log n)$), with the truncation probability on the right side. As printed it is false: for $d=1$ and standard normal predictor and residual, the moment generating function of $W_T$ is $(1-t^2/n)^{-n/2}$, infinite for $\lvert t\rvert\ge\sqrt n$.
3. SC(c) gives the two radii and the bound at $\lambda\varkappa_n=1-1/\log n$; a fixed gap does not give the selection rate.
4. The step $\lVert(P_{S_0\cup J}-P_{S_0})e\rVert^2\le(1+\delta_n)\lVert W_{J\mid S_0}\rVert^2+o(1/\log n)$ does not follow from $\mathcal E_3$ alone: the sample-residualised score is $s_J-\widehat G_{J0}\widehat G_{00}^{-1}s_0$, plus centring corrections. The sketch names the event (bounds on the block scores, the covariate means and the residual mean; the sparse covariance rate in population-whitened coordinates of each union), derives the additive error on it, and uses the pointwise determinant bound (DG) of L-DES(v) before taking unconditional moments. No step conditions on $X$.
5. §1.2, row "Concentration of quadratic forms": "Replaceable by rowwise Bernstein and Lemma SC." Add: "Hanson–Wright needs independent coordinates and a fixed matrix, so it applies only when the residual is independent of the candidates."
6. $\mathcal E_3$ is the provers' own net argument; Theorem 4.6.1 is not cited for it.

**J1-8. §6.1 is rewritten to the Options section below; §6.5 and §6.6 follow.** (CF-10, CA-11, CN-8) Options 2 (as written), 4 and 5 leave the list. Items 15–17 and the experiment P-SZ are deleted, or kept in one line as "not adopted" with the verifier's verdicts (item 15 NOT VERIFIED; item 16: the cap is not what gives consistency). The sentence "E6 supersedes Option 5" is deleted.

**J1-9. Labels and ledger tags.** (CF-11, CN-5) §2.1, §3, §6.2:
1. One label, A9″, in every section; "(R0)" disappears. The text of §2.1 equals the row text word for word.
2. A9″ is tagged NEW. L-09 is not changed; it is retired by a ruling when Corollary 2G is signed.
3. L-07 is tagged "uses L-07" (Part II; Part I at $\varkappa=1$). The floor at $j_0^\varkappa$ is tagged NEW.
4. No comparison condition is called (R) next to (R1), (R2).
5. The tests line of §6.2 follows the Ledger rulings. The header sentence "none is marked verified" is replaced by the verdicts of `CITE_VERIFY.md`.

## Nitpicks (optional)

- **N1** (CN-9.1). §2.4: add "$EU^4<\infty$; if $EU^4=\infty$ use the threshold 1".
- **N2** (CN-9.2). §2.4: "(SZ) holds under the reference because the reference satisfies A1, A10 and the candidate A3–A6".
- **N3** (CN-9.3). Part II(i): $c_H^{\rm ref}$ for the constant of Thm D, $c_H=\eta\,c_H^{\rm ref}$.
- **N4** (CA-9). Describe competitors' scores as conditionally independent given the shared row quantities where that is used.
- **N5** (CA-12). Nothing to do unless the owner reopens Option 4; then the experiment is redesigned (absolute cutoff, the regime $p\ge n$, uncertainty fit for rare events) before any council review.
- **N6** (CA-13). If the near-A9′ case is kept as a remark of §2.5, state the conditions CA-13 lists.
- **N7** (CF-11.3, CN-5.3). Merge main into `dept/theory-b1` so that the worktree shows the ledger in force.

## Ledger rulings

Nothing is written for a DEFER or a REJECT. IDs are the manager's.

| Proposal | Ruling | Text, test and reason |
|---|---|---|
| CHANGES L-09 → A9″ | **REJECT the tag; ACCEPT WITH TEXT as a NEW row** | L-09 keeps its text: Cor M1 stands until Corollary 2G is signed, and A9′ is still the reference experiment, E1 and Remark (1). **Row text:** "**A9″ (Candidate projection framework).** For a candidate set $\mathcal C=\mathcal C_n$ that is fixed before the data are seen, the pairs $(x_{\mathcal C,i},y_i)$ are i.i.d., $Ey^2<\infty$, $E\lVert x_{\mathcal C}\rVert^2<\infty$, $\operatorname{Var}(x_{\mathcal C})$ is nonsingular, and $\sigma^2_{\mathcal C}>0$." **Users:** Cor 2G (proposed). **Test:** "Route F (Fundamental): the sampling model, with the conditions under which the target (the best linear predictor from the candidates, its support and its residual variance) exists, is unique and is not degenerate; A8(a) in array form. Literature, verified, same form: Bühlmann and van de Geer (2015), §3, (5)–(6), arXiv:1503.06426v1 pp. 3–4 (i.i.d. rows; linear projection with an error uncorrelated with, not independent of, the predictors; target support $\{j:\beta^0_j\ne0\}$)." **Evidence:** this file; B1 phase 1 R1 `CITE_VERIFY.md`, item 9. **Status:** passed. No theorem is marked REVISIT. |
| NEW (R1) | **ACCEPT WITH TEXT** | **Row text:** as proposed in §6.2, unchanged. **Users:** Cor 2G Part I (proposed). **Test:** "Route L (Literature), same form: Gao, van der Vaart and Zhou (2020), noise condition (6), arXiv:1506.02174v2 p. 7 (a sub-Gaussian bound with a fixed constant on the noise about its mean, under a Gaussian working likelihood; (R1) is that bound for one residual, in moment-generating-function form). Differences: there the design is fixed, the noise level is known, and the prior constant is taken above a threshold that depends on the sub-Gaussianity number. Here the residual may depend on the candidates; (R1) does not restrict that dependence, (R2) does. Not support: Bühlmann and van de Geer (2015) (a moment condition); Rossell (2022) (Gaussian errors)." **Evidence:** this file; `CITE_VERIFY.md`, item 12. **Status:** pending J1-5, points 1–2; when they are done the Test gains "Under L-01, L-04, L-06 and L-10 it holds with $K^2\le3(1+2L^2\bar\kappa)$ (derivation in the theorem file)". Rule 2 is not used: a tail class is a regularity condition (T2 N10). The row is removed if the owner drops Part I. |
| NEW (R2) | **DEFER to round 2** | Credible on Route L (items 5 and 11; record per J1-5, point 4). The text must change, and it depends on the owner's sub-choice. Required text, fixed $\varkappa$: "**(R2) Bounded score variance.** There is a fixed $\varkappa$ with $1\le\varkappa<1+1/(2A)$ such that, for every fixed $c>0$, there is $n_c$ with $E[(w^\top\zeta_{\mathcal C})^2\varepsilon_{\mathcal C}^2]\le\varkappa\,\sigma^2_{\mathcal C}\operatorname{Var}(w^\top\zeta_{\mathcal C})$ for all $n\ge n_c$ and every $w$ supported on at most $c\log n$ candidates." Required text, $\varkappa=1$: "**(R2) No excess score variance.** For every fixed $c>0$ there is $n_c$ with $E[(w^\top\zeta_{\mathcal C})^2\varepsilon_{\mathcal C}^2]\le\sigma^2_{\mathcal C}\operatorname{Var}(w^\top\zeta_{\mathcal C})$ for all $n\ge n_c$ and every $w$ supported on at most $c\log n$ candidates." |
| NEW (C) | **REJECT** | No route passes. Rule 2: containing A9′ is not "accepted and fundamental"; every extension of A9′ would pass. Rule 1: item 1 is unreachable and at best supports the device, not the condition for $H_n$. Rule 3: not testable. The condition fails on natural laws (§2.4) and cannot be checked for a given law. |
| NEW (R) | **REJECT** | Same reasons; no source at all. It does not imply (C), and one inequality replaces both. |
| Council alternative: family hypotheses as rows (CF-1; CA-5; CN-1(a)) | **DEFER to round 2** | Required by J1-1. Texts per J1-2; each row with a verified route. |
| Council alternative: a comparison condition as a row tied to the families (CN-1(b)) | **DEFER to the owner's choice of print** | Admissible only as the single inequality of J1-1, with the test "implied by verified stronger conditions" (T2 N3): the family rows passed, the family proposition written in the file and re-derived by the council, the failure cases printed in the statement. It needs the same family rows. |
| CHANGES L-07 (Part I, $\varkappa>1$) | **REJECT** | A row has one text, and a change marks Thm S and Cor S1 REVISIT; "REVISIT: none" contradicts the tag. L-07 is unchanged and is used as it stands in Part II and in Part I at $\varkappa=1$. |
| Floor at $j_0^\varkappa$ as a NEW row (CF-11, CA-8, CN-5) | **DEFER to round 2** | Needed only if $\varkappa>1$ is kept. Text to submit: "A7′(a) with $j_0$ replaced by $j_0^\varkappa:=\lceil(2A+1)s_0/\{1-2A(\varkappa-1)\}\rceil+1$." The route of L-07(a) covers it (Zhang and Huang (4.5) bounds every set). |
| uses L-03, L-04, L-05, L-06 | **ACCEPT** | No text change. Their tests (passed, T2 R1) are on the row texts, which the candidate problem uses unchanged. The users column gains Cor 2G when its rows are written. |
| uses L-07 | **ACCEPT** | As above (passed, T2 R2). |
| uses L-10 | **ACCEPT the tag; DEFER the test** | No text change. L-10 is "not yet verified"; safe stop needs a passed test (J1-6, point 4). |
| A10 / A7′(b) under a general law (CF-2) | **DEFER to round 2** | No row text changes. The Test of L-10 and a row note on L-07 ("candidate form under a general law: the effects are projection coefficients; a nonlinear mean can make them dense and small") are written from the J1-6 text once it is checked. |
| L-01 usage note | **ACCEPT** | No ledger write. A1 holds for the reference experiment by construction. |
| (SZ) | **No row** | Not proposed; not admissible under any option (Options). |

## Options

For the method's own posterior, every option below covers the same laws. Part I adds a result for the size-capped posterior only.

**On the table.**

| Option | What it is | What it must state |
|---|---|---|
| **A** (was 1) | Corollary 2G = Part I + Part II, with Part II in the form of J1-1 | Two posteriors with different guarantees. For the method's posterior it covers what Option B covers and no more. Part I concerns the method with cap $\bar m_n\le c_w\log n$, on any admissible design. Cost: both cores re-run without conditioning on $X$ (Lemma X, T03♯, a new Lemma SC, a sparse design event); two mechanisms, two rates, two sets of constants in one statement. |
| **B** (new; replaces 2) | Part II only, on the family hypotheses | The method's posterior, with the rate and constants of Corollary 2, for: (1) Gaussian-innovation designs whose residual depends on a fixed number of bounded covariates and has a Gaussian component; (2) jointly Gaussian candidates with an independent residual of bounded density and bounded support. Local departures as a remark. Not covered: lattice residuals, even with Gaussian candidates; sign designs with $p\ge2n$ and any fixed independent non-Gaussian residual with $EU^4\ne3$; unknown elsewhere. The hypotheses are design families. Cost: small (the transfer is short; the work is the line check of the family proposition) plus the citations of J1-1, point 6. |
| **C** (was 3) | Part I only | The size-capped posterior only, on any admissible design; nothing for the method's PIPs, HPM, MPM. Its assumptions, (R1) and (R2), are the ones that pass on standard literature. Cost: as Part I of A. Making it a result about the method would mean changing the method's cap, which is a method decision and is not proposed. |
| **0** | Keep Corollary 2 under A9′; record the findings as remarks | Nothing new is proved. Kept for comparison: the map U1–U11, the two counterexamples, the examples and the open problem are results of round 1 whatever is chosen. |

**Sub-choices** (owner):
- *$\varkappa$ fixed or $\varkappa=1$ in Part I.* Fixed $\varkappa$: the weaker assumption; rate $r_{n,\varkappa}$; a new row for the floor at $j_0^\varkappa$; $j_0^\varkappa$ and $C_{\rm sel}$ unbounded near the threshold; the budget is small ($\varkappa<1.5$ at $A=1$, $<1.25$ at $A=2$) and nonlinearity spends it too; the threshold is shown necessary for exact selection only. $\varkappa=1$: shorter, rate $r_n$, L-07 as it stands; excludes mildly unequal variance.
- *Print of Part II.* Families as the hypotheses (the judge's default for round 2), or the single comparison inequality as the hypothesis with the families as its verified cases and the failure cases printed. The ledger work is the same.

**Off the table.**
- *Option 2 as written* ((C) and (R) as assumptions on a Fundamental route): rows rejected.
- *Option 4* ((SZ) as a hypothesis): a posterior-level assumption with no route. Item 15 is NOT VERIFIED, the cap of item 16 is not what gives consistency there, and the proposed experiment cannot test either threshold of (SZ) (N5).
- *Option 5* (near A9′ only): narrow; at most a remark of §2.5 (N6).

**Judge's note.** Option B is the cheapest package in which every row can pass a test; its price is the design-family hypotheses. Option A buys, on top of B, the capped-posterior result at the cost of a large phase 2. The choice is the owner's.
