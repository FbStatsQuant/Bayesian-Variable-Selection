IMPORTANT: 3  NITPICK: 4

# B1 (Corollary 2 without Gaussian residuals), phase 1, round 2: judge rulings

Seven of the nine round-1 fixes are resolved. J1-1 and J1-5 leave three residues, J2-1 … J2-3, each with an exact text. Four nitpicks (N2-1 … N2-4). Phase 1 is not yet at a safe stop: the statement still names the family (FG), whose route does not stand.

Read: `round2/MERGED.md` in full, `round2/CITE_VERIFY.md`, the three fix-checks, the brief, `round1/JUDGE_RULINGS.md`, the ledger at main `903fe9dc` (L-02, L-07, L-10, L-28, L-29), the Theorem 2 round-2 rulings (precedent for exact edits). Not read: the round-2 drafts.

Re-derived by me this round: (FG-0) $\Rightarrow$ (FG), with $a_0$, the bound on $V$ and $c_0$ functions of the cell probabilities and $C_0$; that every law of (FG-0) is in the class of V-E6 claim 1; CA2-1 and CA2-2; that the Gaussian-design model of V-E7 satisfies (FJ); Lemma R1 and the example showing that A2 is needed; CA2-4; SC(a) line by line, SC(c), and the range of SC(b); the proof of §4.3(a). Searched: no "(R0)", no condition called (R), no "design-agnostic". Not line-checked by anyone: §5.2 steps 2–4, A's counterexample at $p=n$, the Part I cores.

**Correction of my own round-1 text.** In the ruling on (R1) and in J1-5 point 2 I listed "L-01, L-04, L-06 and L-10". L-02 is also needed (CF-4's own statement had A2). The provers are right; the L-29 Test below carries the full list.

## Pause check

**No pause condition holds.** Round 2 of 5. No experiment exists. Nobody disputes Corollary 2G, and no council member reports a theorem-breaking issue; I found none. CA's examples refute a route claim (CA2-1), a nesting claim between alternative texts (CA2-2), and one example cell with one sentence for the paper (CA2-4). None gives a law that satisfies a part's hypotheses and violates its conclusion.

## J1 items

| Item | Ruling | Checked in `round2/MERGED.md` |
|---|---|---|
| J1-1 | **NOT RESOLVED: two residues, J2-1 and J2-2** | Done: Part II on named families; (K) internal, with the transfer lemma and the family proposition (optimised $R$, clipping); local and fourth-moment cases as Remark (5); the round-1 conditions and item 1 carry no test; the limits are exact in the statement ("Limits of Part II"). Residues: the route claimed for the row (FG) does not stand (CA2-1; CF agrees in part), so the hypothesis printed in the statement has no passed row; the last plain-English sentence of Part II is false as written (CF2-1, CA2-3). The Wainwright items were not confirmed by the verifier; no row needs them (J2-1, point 4). |
| J1-2 | **RESOLVED** | (FG) has bounds free of $n$, $E[wU]=0$, $EU^2=1$, and §5.2 steps 2 and 4 say where they are used; both council arrays violate it and are in §4.2; E3, E4, E5, E2 corrected; (FJ) printed with all hypotheses, $t_3$ excluded; E8 labelled wherever it appears; the gated example is symmetric. CA's wish for a local-departure sentence in the plain English is N2-2. |
| J1-3 | **RESOLVED** | My sentence opens Part I word for word; "size-capped posterior" in §0 and the plain English; §1.2 and §2.6 say "not replaced here; open", with the heuristics labelled and item 13's limits stated. |
| J1-4 | **RESOLVED** | $c_w$ fixed in the Setting; the window $c=c_w+s_{\mathcal C}$ and the $c_w$-dependence in Remark (3); Remark (2) and §6.3 corrected; (SZ) and (SZ-P) separate, with $c_w\ge C_{\rm sz}M'$. |
| J1-5 | **NOT RESOLVED: one residue, J2-3** | Done: (R1) on item 12 only; Lemma R1 with proof, the general form and the example for A2; the bound on $\varkappa$ inside (R2), with the numbers and the lack-of-fit sentence; record on items 5 and 11 with necessity limited to (ii)(b), strict case; the floor at $j_0^\varkappa$ as a NEW row; $C_*$ at $j_0^\varkappa$; growth near the threshold. Residue: E5b and the sentence for the paper invoke Lemma R1 without its premises (CA2-4). |
| J1-6 | **RESOLVED** | "When A10 holds outside A9′" (a)–(c), with the verified counterparts of V-L10; the sentence on nonlinear effects replaced (slope $8/7$); "whatever the law" narrowed in §0 and §3; §1.2 adds the A10 restriction; the L-10 test and the L-07 note are proposed. |
| J1-7 | **RESOLVED** | SC(a) is proved in the file and is correct line by line ($b=4LK$, $Ee^{\lvert\xi\rvert/b}\le\sqrt2$, the expansion for $\lvert s\rvert\le1/(4b)$, leading constant $\varkappa$). SC(b) on $d+x\le\sqrt n$ with $3e^{-x}$. SC(c) with $R_0$, $R_1=4R_0$ and the value at $\lambda\varkappa_n=1-1/\log n$. The projection step has $\rho=s_J-\widehat G_{J0}\widehat G_{00}^{-1}s_0$, its event, $\Delta_n$, and (DG) before the unconditional moment. Nothing conditions on $X$. §1.2 and §6.5 as ruled. |
| J1-8 | **RESOLVED** | §6.1 is the Options table (A, B, C, 0) with both sub-choices; old options, P-SZ and items 15–17 are one "not adopted" line. Option B's text follows J2-1. |
| J1-9 | **RESOLVED** | §2.1 equals L-28 word for word; A9″ NEW; L-09 untouched; L-07 "uses"; the floor NEW; no stale label. See N2-4. |

## Remarks

| Remark | Council level | Ruling | Item | Reason, in one line |
|---|---|---|---|---|
| CA2-1 | important | **IMPORTANT** | J2-1 | Correct. $W$ equiprobable on $\{-1,0,1\}$, $y=W^2+\tau_ne$, $\tau_n\downarrow0$: inside the class of V-E6, and $a_n\to0$, so (FG) fails. The verified class does not imply (FG). "(FG-0) implies (FG)" shows only that (FG) contains a restricted instance; a $V$ that is random given $W$, a $W$ that is not finite-valued, and the arrays rest on no record. |
| CF, row table and note on (FG) | — | **IMPORTANT** | J2-1 | Same finding: the route stands in full for (FG-0) only. |
| CF2-1 | minor | **IMPORTANT** | J2-2 | Correct. With a normal residual Part II holds on sign designs; the sentence is in the statement block, which is frozen after phase 1. |
| CA2-3 (sign designs) | minor | **IMPORTANT** | J2-2 | Same as CF2-1. |
| CA2-4 | important | **IMPORTANT** | J2-3 | Correct. The dense example of §2.2 has $\varkappa_O=1$, so E5b's variance test passes, and no fixed $K$ exists. E5b and the sentence for the paper need the premises of Lemma R1. |
| CA2-2 | important | NITPICK | N2-1 | Correct: with $\tau_n$ alternating between 1 and 2 the law of the standardised residual alternates, so (FG-0) does not imply (FG-fixed). (FG-fixed) is not adopted, so nothing depends on it. |
| CA2-3 (local sentence; table key) | minor | NITPICK | N2-2 | Useful additions, not corrections. |
| CF, note 1 | — | NITPICK | N2-3 | Correct: $K$ is both the constant of (R1) and the cap. |
| CF, note 2; CN, note 2 | — | **IMPORTANT** | J2-1 | Correct: the Theorem 2 items "to be confirmed" have no B1 record. They leave the routes. |
| CN, note 1 ("implied by a verified instance") | — | ruled | Ledger | For (FJ) the whole verified model implies the row: passes. For (FG) it does not: fails. |
| CN, note 3 ((K) needs §5.2 checked) | — | ruled | Ledger | Agreed; see row (K). |

Remarks ruled wrong: none. One inexact claim in the proposal: "three nested versions" (N2-1).

## Required fixes

J2-2 and J2-3 are exact substitutions. I can confirm them on the final file; they need no council round (precedent: T2 R2). J2-1 changes the hypothesis printed in the statement, so the council checks it in a round-3 fix-check. If the owner drops Part II before that, J2-1 and J2-2 fall away; if he drops Part I, J2-3 falls away.

**J2-1. The first family of Part II is (FG-0); the wider (FG) becomes a remark.** (CA2-1; CF; CN)
1. §3, Part II, first sentence: "Assume that the law of the candidate data satisfies (FG-0) or (FJ)." In (i): "depending only on the three cell probabilities and $C_0$ in (FG-0), or on the law of $U$ in (FJ)". In *Limits of Part II*: "The comparison holds for (FG-0) and (FJ)."
2. Remark (5) becomes "Three remarks, not hypotheses" and gains: "(c) *The wider family (FG) of §2.3* (a residual that may be random given a fixed number of bounded covariates, with bounds free of $n$): the family proposition gives (K), and the conclusions of Part II follow. (FG) is not a hypothesis of the corollary; only its sub-family (FG-0) has a credibility record. (FG) contains unequal conditional variance through the covariates, and the omitted binary predictor of E3."
3. §2.3: the row text (FG-0) comes first, word for word as in the Ledger rulings. (FG) follows as the definition used by the family proposition and Remark (5c), without "proposed row". (FG-fixed) is deleted. The derivation "(FG-0) implies (FG)" stays and states $a_0$, the bound on $V$ and $c_0$ in terms of the cell probabilities and $C_0$.
4. The routes in §2.3, §6.2 and §6.5 follow the Ledger rulings. The Theorem 2 items marked "match to be confirmed" leave the routes of both family rows, or stay in §6.5 as "not used as support".
5. Plain English of Part II, case (1), exact text: "(1) One candidate takes three values, coded $-1$, $0$, $1$. Given it, the other candidates and the response are jointly normal with the same covariance in the three groups, and the group means of the other candidates are linear in the code. The mean of the response may differ between the groups in any way (for example an ordinal predictor entered as one number whose effect is not linear). The unexplained part then has a mean that is nonlinear in that candidate, and constant variance."
6. Consequential edits: §0 item 3; Merge notes (a); §1.2 ("family (FG-0) allows a nonlinear conditional mean"; "harmless in the wider family (FG), Remark (5c)"); §2.4 (the examples are in the wider family; say so); §4.1 key and rows E3 (Part II: "as a remark: (FG) with $k=0$, when the candidates are jointly Gaussian and $\lvert\beta^*_O\rvert/\sigma_*$ is bounded"), E5b, E6 (two lines: (FG-0), yes; the wider (FG), as a remark; A's instance belongs to the second); §5.2 heading ("(FG), hence (FG-0), and (FJ) imply (K)"); §5.4 row "(FG-0) or (FJ)"; §6.1 Option B.
7. *Permitted, not required: a second sub-family for the omitted discrete factor.* (FG-0) does not contain E3, the failure example of A9′ in [LS]. A row of this form may be submitted in round 3: jointly Gaussian candidates; a discrete factor $H$ with a fixed number of levels, independent of the candidates (or, as in CF's note, dependent on a finite-valued $W$ whose dummies are candidates); given $H$ and the candidates, the response is normal with mean $c(H)+d^\top x_{\mathcal C}$ and variance $\tau^2$; $\{\max c-\min c\}/\tau\le C_0$. Its route would be that of (FG-0): V-E6 claim 1, and the verifier's flag 2 already derives the residual $V(H)+\tau e$ when the factor does not shift the candidates. It needs the exact text, the derivation in the file, and the council's re-derivation. No new citation. Without it E3 and unequal variance are covered by Part II as remarks only.

**J2-2. Plain English of Part II, last sentence.** (CF2-1, CA2-3) Replace "It is known to break down, for this proof, when the unexplained part takes values on a lattice, and for sign-valued designs with at least twice as many candidates as observations." by: "The comparison behind this proof is known to fail in two situations: jointly normal candidates with an independent unexplained part that has a fixed law on a lattice; and independent sign-valued candidates, at least twice as many as observations, with an independent unexplained part that has a fixed law whose fourth moment differs from the normal value. Elsewhere it is not known."

**J2-3. E5b and the sentence for the paper carry the premises of Lemma R1.** (CA2-4)
1. §2.2, sentence for the paper: "in the omitted-predictor setting with a sparse full model (A1, A2, A4, A6) and a sparse projection (A10), (R1) is not an extra assumption. With a dense full signal it can fail (example above)."
2. §4.1, E5b: "(R1) by Lemma R1" becomes "(R1) is assumed, or follows from Lemma R1 under its premises (A2, A4, A6 for the full model, and A10)". The Part I cell becomes "yes if (R1) holds and the right side is below $1/(2A)$". Add after the derivations: "The dense example of §2.2 has $\varkappa_O=1$ and no fixed $K$, so the variance bound alone does not give Part I."

## Nitpicks (optional)

- **N2-1** (CA2-2). "Three nested versions" is wrong: (FG-0) allows $m(W)/\tau$ to change with $n$, (FG-fixed) does not. Moot once (FG-fixed) is deleted.
- **N2-2** (CA2-3). Plain English of Part II may add: "Departures from a normal unexplained part that vanish at rate $n^{-1/2}$ are also covered, as a remark." §4.1 key may add "or the law is the reference itself (E1)".
- **N2-3** (CF). In §3 write the cap as $\min\{p,\lfloor n/2\rfloor\}$ without the letter $K$; L-29 keeps $K$ for the constant of (R1).
- **N2-4** (mine). In §2.1–§2.3 print each row text exactly as in the ledger and put pointers ("ledger L-29", "E6", "proposed row") outside it, so the Haiku check compares like with like.

## Ledger rulings

‹commit› is the commit that adds this file. IDs are the manager's. "As printed" means the text of `round2/MERGED.md` §6.2, word for word. The ledger is written to match the draft as it stands (Option A, fixed $\varkappa$); the standing instructions say what the owner's choice removes or replaces.

| Row | Ruling | Exact text | Test | Evidence | Status |
|---|---|---|---|---|---|
| (R2), fixed $\varkappa$ | **ACCEPT WITH TEXT; write now** | As printed, row "(R2), fixed $\varkappa$" (equal to my round-1 text). Users: Corollary 2G Part I (B1, proposed). | "Route L (Literature). Same form for one adjusted coordinate, so weaker: Buja et al. (2019), Definition 11.4 and Lemma 11.4, arXiv:1404.1578v4 p. 22 (the ratio of asymptotic variances; it equals 1 when the conditional mean squared error is constant or independent of the adjusted regressor). Same mechanism: Rossell (2022), Proposition 7, arXiv:1806.04071v7 pp. 17–18 (the largest eigenvalue of the variance-inflation matrix enters as the power $1/\bar\lambda_{tm}$ of the prior odds; Gaussian errors, fixed design, known covariance). Supporting: Lv and Liu (2014), Theorems 1–2, arXiv:1005.5483v2 pp. 6–7 (fixed model, no threshold). Under L-04 and (R1) the display holds with some $\varkappa\le CL^2K^2$, so the assumption is the bound $\varkappa<1+1/(2A)$. No cited source has this numerical bound; it belongs to this method. It is shown necessary for exact selection only, in the strict case $A(\varkappa-1)>\tfrac12$ (G-c, line-checked; one further example, a sketch); the boundary, the density part and individual designs are open." | B1 phase 1 R2 JUDGE_RULINGS.md (dept/theory-b1 ‹commit›); B1 phase 1 R1 CITE_VERIFY.md, items 5, 11, 8; `Dept/a6_snr/gauss/COUNTEREXAMPLE_CHECK.md` | passed; removed if the owner drops Part I |
| (R2), $\varkappa=1$ | **ACCEPT WITH TEXT; not written now** | As printed, row "(R2), $\varkappa=1$". | "The route of the fixed-$\varkappa$ form (Buja et al. (2019), Lemma 11.4; Rossell (2022), Proposition 7; same records). The display holds when the residual is independent of the candidates or $E[\varepsilon_{\mathcal C}^2\mid x_{\mathcal C}]=\sigma^2_{\mathcal C}$ (by conditioning; Lemma 11.4 is the one-coordinate counterpart)." | as above | passed. **Standing instruction:** if the owner chooses $\varkappa=1$, this text and test replace the fixed-$\varkappa$ row and A7′$^\varkappa$(a) is removed. No other theorem uses either row, so nothing is marked REVISIT. |
| A7′$^\varkappa$(a) | **ACCEPT WITH TEXT; write now** | As printed, row "A7′$^\varkappa$(a)". Users: Corollary 2G Part I(ii) (B1, proposed). | "Route L (Literature), the route of L-07(a): implied by (4.5) of Zhang and Huang (2008), arXiv:0808.0967v1 p. 14, with $\varphi^2=\rho_*/\rho^*$; that condition bounds every set, so the larger window is covered. $j_0^\varkappa$ is a fixed integer for fixed $(s,A,\varkappa)$ and grows without bound as $\varkappa\uparrow1+1/(2A)$." | B1 phase 1 R2 JUDGE_RULINGS.md (dept/theory-b1 ‹commit›); T2 phase 1 R1 CITE_VERIFY.md, item 9(c) | passed; removed if the owner chooses $\varkappa=1$ or drops Part I |
| E6 family | **(FG-0): ACCEPT WITH TEXT; write now. (FG): REJECT as a row. (FG-fixed): REJECT** | "**(FG-0) Gaussian candidates and response given one three-level covariate.** One candidate $W$ takes the values $-1,0,1$ with fixed positive probabilities. The other candidates form a block $X_G$. Given $W$, $(X_G,y)$ is jointly Gaussian with a positive-definite covariance common to the three cells, $E[X_G\mid W]=b_0+b_1W$, and $E[y\mid W]=m(W)$ with $\{\max m-\min m\}/\tau\le C_0$ for a fixed $C_0$, where $\tau^2$ is the conditional variance of $y$ given $(W,X_G)$." Users: Corollary 2G Part II (B1, proposed). | "Route L (Literature), same form, narrower: an instance, with one discrete variable, of the conditional Gaussian model of Lee and Hastie (2015), §2, eqs. (4)–(5), arXiv:1205.5012v3 p. 4 ('the continuous variables conditioned on the discrete are multivariate Gaussian with common covariance, but with means that depend on the value of the discrete variables'). Ours, not the paper's: the three levels entered as one numeric candidate, the fixed cell probabilities, the affine cell means of the other candidates, and the bound on the range of $m$ in units of $\tau$. The paper is about structure learning; it supports that the model class is standard, not any statement about posteriors. Derived in the theorem file (§2.3): the projection residual is $h(W)+\tau e$, with $e$ standard normal and independent of the candidates; its conditional variance is constant and its mean is nonlinear in $W$ unless $m$ is affine. Not covered by this row: unequal conditional variance, an omitted discrete factor, a covariate that is not a candidate." | B1 phase 1 R2 JUDGE_RULINGS.md (dept/theory-b1 ‹commit›); B1 phase 1 R2 CITE_VERIFY.md, V-E6 (claim 1) | passed; the theorem file takes this text under J2-1; removed if the owner drops Part II. *Reasons for the rejections:* the verified class does not imply (FG) (CA2-1), and the clauses that carry its extra content are on no record; (FG-fixed) has the same gap and is not implied by (FG-0) (CA2-2). |
| A second sub-family for an omitted discrete factor (J2-1, point 7) | **DEFER to round 3, if submitted** | — | — | — | — |
| (FJ) | **ACCEPT WITH TEXT; write now** | As printed, row "(FJ)". The uniform-only fallback is not needed. Users: Corollary 2G Part II (B1, proposed). | "Route L (Literature), implied by a verified stronger condition: the model of Yi and Neykov (2024) with a Gaussian design, arXiv:2108.07630v3 p. 1 ('$\varepsilon\sim U([-a,a])$ … we will additionally assume that $\varepsilon$ is independent of $x$') and Example 2.10, p. 9 ('Suppose $x\sim N(0,\Sigma)$, where $\Sigma$ has smallest eigenvalue $\lambda_{\min}>0$'), satisfies (FJ): for every $a$ the standardised residual is uniform on $[-\sqrt3,\sqrt3]$, with density $1/(2\sqrt3)$ and $\operatorname{Cov}(U,U^2)=\operatorname{diag}(1,\tfrac45)$ (derived). Supporting, same source, p. 2: their proofs extend to 'continuous, symmetric, bounded noise'. Differences: (FJ) asks a bounded density and no symmetry, and allows a mean vector and an intercept. The paper concerns a non-Bayesian estimator and gives no comparison of laws. Known limit: a bounded density without bounded support is not enough (standardised $t_3$; theorem file, §4.2)." | B1 phase 1 R2 JUDGE_RULINGS.md (dept/theory-b1 ‹commit›); B1 phase 1 R2 CITE_VERIFY.md, V-E7 | passed; removed if the owner drops Part II |
| (K) | **DEFER to the owner's choice of print; not ready** | As printed, if chosen. | Would be: "implied by the passed rows (FG-0) and (FJ) through the family proposition of the theorem file; failure cases printed in the statement." | — | Not written. Under this print the family proposition is the test, so §5.2 must be written out in full and checked by the council in phase 1; today steps 2–4 are a sketch. That costs a further round. Under the family print (the draft) (K) is an internal lemma and has no row. |
| L-10, Test | **ACCEPT WITH TEXT; write now** | Row text unchanged. Users gain "Corollary 2G (B1, proposed)". | As printed (§6.2, "L-10, proposed Test", from "Route L (Literature). Same form and strength:" to "derived in the theorem file, not quoted."). | B1 phase 1 R2 JUDGE_RULINGS.md (dept/theory-b1 ‹commit›); B1 phase 1 R2 CITE_VERIFY.md, V-L10; T2 phase 1 R1 CITE_VERIFY.md, items 1(b), 3(a), 16 | passed |
| L-07, row note | **ACCEPT; write now as Note 3** | "**Note 3 (candidate form under a general law; B1).**" followed by the text as printed (§6.2, "L-07, row note"). | — | B1 phase 1 R2 JUDGE_RULINGS.md (dept/theory-b1 ‹commit›) | L-07 stays passed. No row text changes. |
| L-29 (R1), Test addition | **ACCEPT WITH TEXT; write now** | Row text unchanged. | Append to the Test: "Under the full model with L-01, L-02, L-04, L-06 and L-10 it holds, for $n$ beyond the L-04 onset, with $K^2\le3(1+2L^2\bar\kappa)$ (derivation in the theorem file, §2.2). L-02 is needed: L-04 covers only directions with at most $c\log n$ nonzero entries, and with a dense full signal the implication fails (example in the theorem file)." | append "; B1 phase 1 R2 JUDGE_RULINGS.md (dept/theory-b1 ‹commit›)" | passed; removed if the owner drops Part I |
| L-28, L-03 … L-06, L-07 (uses) | **stay passed** | none | none | none | passed |
| L-09, L-01 | no change | — | — | — | L-09 keeps its text and status; L-01 is a usage note only. |

No "Exact statement" of an existing row changes, so no theorem is marked REVISIT. Suggested change-log line: "B1 judge, phase 1 R2 (dept/theory-b1 ‹commit›): NEW (R2) (fixed $\varkappa$), A7′$^\varkappa$(a), (FG-0), (FJ): passed. L-29 passed (Test extended; L-02 added to the list). L-10 passed. Note 3 on L-07. (FG), (FG-fixed) rejected as rows; (K) deferred. Rows of a dropped part are removed at the owner's option choice."

## Rows under each option

| Row | A (Parts I + II) | B (Part II) | C (Part I) | 0 (keep Cor 2) |
|---|---|---|---|---|
| L-28 A9″ | passed | passed | passed | not used; removed |
| L-29 (R1) | passed | removed | passed | removed |
| (R2), one form | passed | removed | passed | removed |
| A7′$^\varkappa$(a) | passed, if $\varkappa>1$ | removed | passed, if $\varkappa>1$ | removed |
| (FG-0) | passed (J2-1 open) | passed (J2-1 open) | removed | removed |
| (FJ) | passed | passed | removed | removed |
| L-03 … L-07 | passed | passed | passed | passed |
| L-10 | passed | passed | passed | passed |
| L-09 A9′ | reference only | reference only | not used | the assumption of Cor 2; "not yet verified", tested with Theorem 3 |

Under every option each assumption of the chosen statement has a passed row once this ruling is written, except that under A and B the statement must first name (FG-0) (J2-1).

## Phase-1 safe stop

| Condition | Verdict |
|---|---|
| The judge rules every approved issue resolved | **Does not hold.** J1-1 and J1-5 leave J2-1, J2-2, J2-3. |
| Nothing theorem-breaking in the last round | **Holds.** |
| Every assumption has a passed test recorded in the ledger | **Holds for Part I** once the manager writes this ruling. **Does not hold for Part II** until the statement names (FG-0): the draft assumes (FG), which has no row. |
| The sketch uses every assumption | **Holds** (§5.4; after J2-1 the row reads "(FG-0) or (FJ)", used through (FG-0) $\Rightarrow$ (FG) $\Rightarrow$ (K)). |
| The Haiku ledger check is clean | Open. It cannot be clean before J2-1 and N2-4. |
| The owner approves | Open; the option (A, B, C, 0) and the sub-choices are not chosen. |

**Verdict: no safe stop yet.** What remains, in order:
1. The owner chooses the option and, with Part I, the form of (R2).
2. The provers apply the J2 edits that survive that choice.
3. Under A or B: a round-3 fix-check of J2-1 by the council (a substitution check, plus a re-derivation only if the optional second sub-family is submitted). Under C: no council round; I confirm J2-3 on the final file.
4. The Haiku check, then the owner's approval.

**For the owner.**
1. With the rows that pass, Part II covers two cases for the method's own posterior: a three-level candidate entered as one number whose effect is not linear, with the other candidates and the response normal given it; and jointly normal candidates with an independent bounded unexplained part. Unequal variance and the omitted binary predictor (the example in the locked statements where A9′ fails) are proved at sketch level for a wider family, but that family has no credibility record, so they appear as remarks. One more council check could bring the omitted-factor case in as a hypothesis (J2-1, point 7).
2. Part I is unchanged: a general sub-Gaussian residual with limited excess score variance, on any admissible design, for the method with a model-size cap of order $\log n$. Its rows all pass.
3. Printing the comparison inequality (K) as the hypothesis is not ready and would cost a further round.
4. Still open, as in round 1: the method's own posterior for a general residual on a general design.
