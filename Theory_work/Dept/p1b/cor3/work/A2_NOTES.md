# Card A2 notes (Opus 5.5): `A5_cor3.tex`, the reading in words and Remarks 3, 1, 2 (Z9–Z12, X3)

Range: from `\subsubsection{The readings in words, and the remarks}\label{A5:rem}` up to, not including,
`\paragraph{Remark 4 …}`. Both boundaries were confirmed by grep before editing: HEAD l.593 and l.715, the same in the
working file after cards A4 and A3 (lines 1–714 were unedited; the file had 862 lines). X3 was granted (checker
allowlist in `tools/stepstable.py`). I took it for all four heads, because deleting gives the shorter clean text.

## Counts

| part | base (HEAD) lines | count | new lines | count |
|---|---|---:|---|---:|
| whole range (subsubsection head to the last line before the blank before Remark 4) | 593–713 | 121 | 593–672 | 80 |
| "Headline and fitted intercept" | 599–604 | 6 | 599–603 | 5 |
| "Scope" (unchanged, byte-identical) | 606–607 | 2 | 605–606 | 2 |
| "Part I", "(II-a)", "(II-b)" (X3) | 609–619 | 11 | — | 0 |
| "The target" with the `\todo` | 620–625 | 6 | 608–609 | 2 |
| Remark 3, first paragraph (unchanged) | 627–630 | 4 | 611–614 | 4 |
| "The scale of the radius in (II-a)" (X3) | 631–640 | 10 | — | 0 |
| Remark 1 (head, claim, proof, closing sentence) | 642–672 | 31 | 616–637 | 22 |
| Remark 2 paragraph (unchanged) | 674–678 | 5 | 639–643 | 5 |
| Lemma `A5:N2` statement (byte-identical, checked by `diff`) | 680–691 | 12 | 645–656 | 12 |
| proof of N2 (`\begin{proof}`…`\end{proof}`) | 693–707 | 15 | 658–668 | 11 |
| afterword of N2 | 708–713 | 6 | 669–672 | 4 |

Net −41 (target with X3: −37 to −42). File 862 → 821. Remark 1 is at 22 lines, one above the card's 19–21; the N2
afterword is at 4, one above the card's 3. The range total is inside the target, so I did not cut further.

Checks:
- `bash Theory_work/Dept/p1b/cor3/tools/lockcheck.sh` → `STEPSTABLE PASS`, `LOCKCHECK PASS (base 8701b9401f…)`.
- `grep -n '\\todo' A5_cor3.tex` → nothing. The letter $\gamma$ is gone from the range. The only $\gamma$ left in
  the file is l.819, card A4's "$\gamma=3$" of `prop:B-A8b`, outside this range and a different object.
- In the new range: braces balanced; `\[`/`\]` 1/1; `$` count even; environments lemma 1/1 and proof 2/2. The same
  holds for the whole file (proof 16/16, lemma 14/14, proposition 1/1, remark 2/2, enumerate 5/5, itemize 5/5,
  equation 7/7, `\[`/`\]` 19/19).
- LF only (no CR bytes). Rewrites used Python with `newline=''`.
- `git diff -U0` hunks all lie in base 599–713. No `\label`, no environment body, no labelled display, and no
  `\paragraph` title changed. The kept `\emph{….}` heads are `Headline and fitted intercept.`, `Scope.`,
  `The target.` and `Claim.`. The four X3 heads are gone. No new `\emph{…}`.
- New symbols: $\eta$ in "The target" (the card asks for it), and $\delta$ in Remark 1, where it is the file's own
  $\delta=\beta-\bC$ (l.69).

## Cuts

| id | base lines | what went | why the remaining text still proves the step |
|---|---|---|---|
| Z9-a | 599–604 | The headline paragraph went from 6 lines to 5. "With the fitted intercept: \eqref{A5:fit} bounds …" became "By~\eqref{A5:fit}, $\E_x\Delta(x)^2$ … is at most …". "This is remark~8" became "(remark~8)". "On the same events" moved to the front of the last sentence | Each fact is kept: the "in particular" display is Section `A5:IIa`; the `A5:fit` bound on $\E_x\Delta^2$; $\E_x\Delta^2=h^\top\Gamma h\le\lambda_{\max}(\Gamma)K_0^2\eta^2$ under Lemma `A5:ID`; the two consequences for (I-a) and (II-a). Only wording changed |
| X3-a | 609–619 | Deleted, heads included: `\emph{Part I.}`, `\emph{Part II, (II-a).}`, `\emph{Part II, (II-b).}` and their paragraphs | They prove nothing. They only map `\inwords` phrases to steps, and they quoted phrases that the current `\inwords` (M 425–432) no longer contains (scout C4). Each `\inwords` sentence is still proved where it was: Part I by (I-a) in `A5:Ia` and (I-b) in `A5:Ib`; "within a constant times … in root mean square" by `A5:IIa` with `A5:fit` (headline paragraph, kept); "standardised coefficients within any slowly growing multiple" by Step 3 of `A5:IIb`; "the target is $\bC$" by "The target" (kept) |
| Z9-b | 620–625 | "The target": the normal-equations derivation with $\gamma$, and the printed red `\todo` (l.623–625). Replaced by one sentence: under A1, $\bC=\bstar_{\Cc}+\eta$, with $\eta$ the coefficients of the projection of the left-out signal on the candidates (Appendix `app:B-mis`); this is not used in the proof | The paragraph proved nothing ("not used in the proof"). The derivation repeats `B_assumptions` 367–370 and 508–520, which use $\eta$. The three structured cases named by the `\todo` are printed at `B_assumptions` 511–520 (scout C1). Note: $\eta$ is also the scalar Hellinger radius of Lemma `A5:ID`, used two paragraphs above. The gloss in the sentence says which $\eta$ is meant |
| X3-b | 631–640 | Deleted, head included: `\emph{The scale of the radius in (II-a).}` with the two criteria, the formula and the example $y=\sqrt n\,e$ | It supports no printed sentence: the word "radius" does not occur in `sections/`, B2 or App. B. The `COR3.md` C.8 sentence it backed is not in the paper. Taking X3 is shorter than Z10 (which keeps three lines) |
| Z11 | 642–672 | Remark 1: the claim is restated (see below). Removed from the proof: the bound on the probability of an interval, the $v$-tail ($\Pi(v<0.45\mid\cdot)$, Lemma `A5:C`(i), Chebyshev), the event $\{\E[v\mid T,\Dn]\ge0.9,\ n\hat s_1^2\le2\}$ with $0.421$, and the closing union bound. Removed after the proof: "The same data satisfy (II-b) … scale-free units." (l.671–672) | **Claim**, as the card says: all hypotheses of (II-b) hold eventually; $\Var(\beta_1\mid T,\Dn)=\E[v\mid T,\Dn]/(n\hat s_1^2)\to1$ in probability; $\Pi\{\norm{\beta-\bC}_2>\tfrac14\mid\Dn\}\ge2\bar\Phi(\sqrt2/2)-o_P(1)$, and $2\bar\Phi(\sqrt2/2)>0.47$. **Proof**: (1) the hypothesis check, word for word (l.623–627). (2) $G_T=n-1$, $H_T=n^2$, (P2), (P4) give the normal law of $\beta_1$ given $(v,T,\Dn)$. Its mean does not depend on $v$, so the variance is $\E[v\mid T,\Dn]/(n\hat s_1^2)$. $n\hat s_1^2\to1$ and $\E[v\mid T,\Dn]\to1$ are shown as at base 662–665, with the same facts and only a reflow (Lemma `A5:Q`, $\chi^2_{n-2}$, $s_y^2\to2$). (3) On $S=T$, $\delta$ is supported on $T=\{1\}$ and $\sd(x_1)=1/\sqrt n$, so $\norm\delta_{\rm st}=\norm\delta_2/\sqrt n$, with equality. Hence $\{\norm\delta_2>\tfrac14\}\supseteq\{\norm\delta_{\rm st}>\tfrac14\sigC/\sqrt n\}\cap\{S=T\}$ (here $\sigC=1$), and $\Pi\{\norm\delta_2>\tfrac14\mid\Dn\}\ge\Pi\{\norm\delta_{\rm st}>\tfrac14\sigC/\sqrt n\mid\Dn\}-\delta_n$. Lemma `A5:N4`(ii) with $M=\tfrac14$, $s_{\Cc}=1$ gives $\ge2\bar\Phi(2\cdot\tfrac14\sqrt2)-o_P(1)=2\bar\Phi(\sqrt2/2)-o_P(1)$. $\delta_n\to0$ in probability by (II-b) (l.628), so it goes into the $o_P(1)$. N4(ii) is a forward reference. Its proof (the (ii) paragraph of the proof of `A5:N4`) uses (P2), Lemma `A5:Q`, A9$'$, `A5:exact`, Chebyshev and $\pi(T)=1-\delta_n$, and not Remark 1, so there is no circularity. N4(ii) needs the hypotheses of (II-b), which (1) gives. The closing sentence 671–672 repeats B2 213–214 word for word. Its first half ("$\norm\cdot_{\rm st}$ contracts at $n^{-1/2}$") is (II-b) itself, whose hypotheses (1) checks |
| Z12-a | 693–707 | Proof of N2 went from 15 lines to 11. The two steps of the two-point bound were merged into one chain through $P^{(1)}_n(\mathcal A_1\cup\mathcal A_2)$. "(two normal laws with the same covariance: reduce to the line through the two means)" became "(Gaussian laws with the same covariance)". The parenthesis "(densities with respect to the design law times Lebesgue measure)" was dropped. "which decreases" was dropped | Every item the card lists is kept: the hypothesis check (word for word); disjoint balls, since $\norm{be_1-be_2}_{\rm st}=b\sqrt2$; disjoint $\mathcal A_l$; $P^{(1)}(\mathcal A_1)+P^{(2)}(\mathcal A_2)\le1+\mathrm{TV}$; TV is the mean of the conditional TV, because the design law is shared; the formula $2\Phi(b\sqrt V/(2\sigma))-1$; $\E V=2c$; concavity, with the derivative $\propto t^{-1/2}e^{-b^2t/(8\sigma^2)}$, which visibly decreases; Jensen. The two dropped justifications are the standard Gaussian-TV and mixture-TV facts, cited as standard as the plan allows |
| Z12-b | 708–713 | Afterword went from 6 lines to 4. Dropped "in particular the posterior of the method" and the illustration "the point mass at $be_{l_n}$ succeeds on a preassigned $l_n$" | Kept, as the card lists: the sequence depends on the procedure; $\phi_n(M)=c/n$ there; the bound $\tfrac12(1+\tau)<1$ on the probability of standardised-ball mass above $\tfrac12$; by (II-a) the method's posterior still contracts in $\norm\cdot_{\rm pr}$ |

Unchanged in the range: the subsubsection head and its two-line lead; "Scope" with its locked citation of `A3:R`(a);
the first paragraph of Remark 3; the Remark 2 paragraph; Lemma `A5:N2` (byte-identical).

## Extra acceptance: B2 remarks 1, 2, 3, 8 (`app:rem-cor3`), sentence by sentence

New line numbers are in the edited `A5_cor3.tex`.

**Remark 1 (Why not raw units in Part II).**

| # | B2 sentence | proved at |
|---|---|---|
| 1.1 | "Let $x_1=z_1/\sqrt n$ and $y=z_1+e$, with $z_1$, $e$ and the other candidates independent standard normals." | Definition: Claim, l.617–618 |
| 1.2 | "Then $\SzC=\{1\}$, the candidate correlation matrix is the identity, the standardised effect and the noise scale are $1$, and all hypotheses of (II-b) hold eventually." | l.623–627: $\bC=(\sqrt n,0,\dots)$ so $T=\{1\}$; $R=I$; effect $=1$; $\sigC=1$; A4, A5, A6, A7$'$(a),(b), A9$'$, A10 checked |
| 1.3 | "The raw coefficient is $\sqrt n$, and given the target model its posterior variance is $E[\sigma^2\mid S=\SzC,\DnC]/(n\,d_1^2)\to1$ in probability, with $d_1$ the sample standard deviation of $x_1$." | $\bC_1=\sqrt n$: l.623. Variance formula: l.628–630 ((P2), (P4), $H_T=n^2$; the mean does not depend on $v$; $v$ is the file's $\sigma^2$ and $\hat s_1$ is $d_1$). Limit $\to1$: l.630–633 |
| 1.4 | "So $\norm{\beta-\bC}_2$ does not contract at all, while $\norm{\beta-\bC}_{\rm st}$ contracts at $n^{-1/2}$." | No contraction: l.633–636 with Lemma `A5:N4`(ii): mass above $\tfrac14$ is at least $0.47-o_P(1)$. Contraction in $\norm\cdot_{\rm st}$ at $n^{-1/2}$: (II-b) (Section `A5:IIb`), whose hypotheses hold by l.623–627 |
| 1.5 | "With laws that change with $n$, the statement must be in scale-free units." | Commentary drawn from 1.4: the example is a sequence of laws, under all hypotheses of (II-b), along which the raw-unit statement fails (Claim, l.617–620) |

**Remark 2 (Individual coefficients in (II-a)).**

| # | B2 sentence | proved at |
|---|---|---|
| 2.1 | "By~\eqref{eq:normrel}, each $\sd(x_j)\abs{\beta_j-\beta^{\Cc}_j}$ is at most $C_L\sigC\epsilon_n/\sqrt{\phi_n(M)}$ on the same event." | l.639–640: Lemma `A5:N`(a) (the last inequality, which is `eq:normrel`) on the event of the standardised form, Section `A5:IIa` |
| 2.2 | "$\phi_n(M)$ is a property of the design, not an assumption." | Definition in the statement of `cor:coef` (M, the definition of $\phi_n(M)$). No proof needed |
| 2.3 | "If it is bounded below by a fixed number, every standardised coefficient is recovered at the rate $\sigC\sqrt{\log n/n}$." | 2.1 with $\phi_n(M)\ge\phi>0$ and $\epsilon_n=\sqrt{M\log n/n}$ |
| 2.4 | "Under A5 alone it may be as small as $c_\psi/n$: two candidates with correlation $1-c_\psi/n$ can exchange a standardised effect $b$ at a cost $2b^2c_\psi/n$ in squared prediction norm, far below the rate." | The arithmetic: l.640–642 ($\norm\delta_{\rm pr}^2=b^2(2-2\rho)=2b^2c_\psi/n$, $\norm\delta_{\rm st}^2=2b^2$). "As small as $c_\psi/n$": Lemma `A5:N2` (A5 with $c_\psi=\min\{c,1\}$; take $c=c_\psi$) and afterword l.670, "$\phi_n(M)=c/n$". "Far below the rate": $2b^2c_\psi/n=o(\log n/n)$ |
| 2.5 | "So without a floor only the prediction norm can contract, and (II-a) is stated in it." | Lemma `A5:N2` (l.645–656), proof l.658–668, afterword l.669–672: for every procedure, some sequence of laws under (II-a) with fixed constants makes standardised-ball mass above $\tfrac12$ occur with probability at most $\tfrac12(1+\tau)<1$, while (II-a) gives contraction in $\norm\cdot_{\rm pr}$ |

**Remark 3 (The two statements of Part II are not nested).**

| # | B2 sentence | proved at |
|---|---|---|
| 3.1 | "(II-a) needs neither part of A7$'$ and is slower by $\sqrt{\log n}$; (II-b) needs both parts and gives the rate of a known support." | The hypotheses are read off the statement of `cor:coef`. The rates are $\sigC\sqrt{\log n/n}$ in (II-a) against $a_n\sigC/\sqrt n$ in (II-b). "Rate of a known support": the total-variation line of Step 1 of `A5:IIb` (posterior given $S=\SzC$). Remark 3, l.611–612 ("another norm and … another rate") |
| 3.2 | "Under the hypotheses of (II-b), (II-a) still holds and adds the variance and size clauses, with polynomially small exceptional probability." | l.611–612: the hypotheses of (II-b) contain those of (II-a), so (II-a) holds, with its variance and size clauses and its $n^{-c_HM}$ exceptional probability (first display of (II-a), Section `A5:IIa`). On $S=\SzC$ under A7$'$(a) the norms compare: l.612–614 (Lemma `A5:N`(a)) |

**Remark 8 (Intercept).**

| # | B2 sentence | proved at |
|---|---|---|
| 8.1 | "In (I-a) and (II-a) the bound is in fact on $E_x\{(\hat a+x^\top\beta)-(\alpha_{\Cc}+x^\top\bC)\}^2$, with $\hat a=\bar y-\bar x^\top\beta$ the plug-in intercept and $E_x$ the expectation over a new $x=x_{\Cc}$" | $\Delta$ and $\hat a$ are defined at l.69. (II-a): l.599–601 via `A5:fit` (bound $C_L^2\sigC^2\epsilon_n^2$ on the posterior event). (I-a): l.601–603 via Lemma `A5:ID` ($\E_x\Delta^2=h^\top\Gamma h\le\lambda_{\max}(\Gamma)K_0^2\eta^2$, and $\eta\to0$ on the (I-a) event) |
| 8.2 | "this is $\norm{\beta-\bC}_{\rm pr}^2$ plus the squared error of the fitted mean at $x=Ex_{\Cc}$." | The identity $\E_x\Delta_g^2=(a-\alpha_{\Cc}+m^\top\delta)^2+\norm\delta_{\rm pr}^2$ of Lemma `A5:HL` (l.183; also l.364 in (I-a)). The first term is the squared error at $x=m=\E x_{\Cc}$. Used at l.603 |
| 8.3 | "So the reading of (II-a) is true with the fitted intercept." | l.602–603: on the same events the fitted mean at $\E x_{\Cc}$ is within $C_L\sigC\epsilon_n$ of its target, and l.599–601 give the root-mean-square bound for the fitted predictor |

## Numeric check for Z11

$2\bar\Phi(\sqrt2/2)=\operatorname{erfc}(1/2)$, since $\bar\Phi(x)=\tfrac12\operatorname{erfc}(x/\sqrt2)$.

- `math.erfc(0.5)` = 0.479500122187.
- Independent check, $1-2\int_0^{\sqrt2/2}\varphi$ by composite Simpson with $10^6$ panels: 0.479500122187. The two
  differ by $5.6\times10^{-17}$.
- So $0.479<2\bar\Phi(\sqrt2/2)<0.480$. The printed bound "$>0.47$" is verified, with margin $0.0095$.
- The argument of N4(ii) at $M=\tfrac14$, $s_{\Cc}=1$ is $2M\sqrt{2s_{\Cc}}=\tfrac12\sqrt2=\sqrt2/2$, as printed.
- Script: `C:/Users/felip/AppData/Local/Temp/claude/9ce3772c9faedeee/a7853ac3-f8a2-4d56-ae7b-5e95276ccf71/scratchpad/z11.py`.

## Points for the gating read

- Z11 is a re-proof with no Lean gate. Please re-derive step (3): the support of $\delta$ on $S=T$, the equality
  $\norm\delta_{\rm st}=\norm\delta_2/\sqrt n$, the $-\delta_n$ union bound, and the N4(ii) constants.
- In the range, $\eta$ now names two objects: the scalar of Lemma `A5:ID` (headline paragraph) and the vector of
  `app:B-mis` ("The target"). The card prescribes the second. The gloss in the sentence keeps them apart.
