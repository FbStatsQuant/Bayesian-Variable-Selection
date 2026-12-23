# Corollary 2G (B1), phase 2, round 2: complete proof — MERGED (Prover-F, from the round-2 DRAFT_F and DRAFT_A)

**Signed statement:** `phase1/PROPOSAL_FINAL.md` §3 (dept/theory-b1; signed by HQ under owner delegation, 2026-12-06).
It is reproduced word for word in §A and is not changed anywhere in this file.
**Ledger:** `Theory_work/LEDGER.md` on main `160f8cd8`; the statement cells and Notes 3, 5, 6 are copied by script into
§B.
**Base:** `phase2/round1/MERGED.md`, revised under `phase2/round2/PACKAGE.md` and `phase2/round1/JUDGE_RULINGS.md`
(J7-1 … J7-5, N7-1 … N7-11). **Sources of this merge:** `phase2/round2/DRAFT_F.md` (`fad6a29c`) and
`phase2/round2/DRAFT_A.md` (`b9f94144`), written independently.
**Status of this file.** A merged proof written by one prover. Round 2 is not yet checked by any seat. No experiment
was run. No new literature source is cited (§11). **No change to the statement or to an assumption is made or
requested** (both drafts).

## Merge notes

The two round-2 drafts revise the same base and agree on every ruling and on the mathematics. The merged text is
F's file with the additions listed in the last column.

| Point | Prover-A | Prover-F | Merged |
|---|---|---|---|
| J7-1 (FG) defined | Verbatim copy before Proposition 5.1 | Same, between two rules, with the pointer | F's (identical copy) |
| J7-2 Lemma 4.2 | One scaling; retained set; prior weights and cap written with $p_{\rm ret}$ | Same content in four numbered steps | F's steps; A's explicit formulas for $w$ and the cap added |
| J7-3 thresholds | (a)–(c) at every $n\ge n_{\rm I}$; $n_{\rm I}\ge\lceil e^{s/c_w}\rceil$ | Same, with the two groups of conditions displayed | F's |
| J7-4 size bound of the reference (Lemma 6.1) | From [X] §0, §2, §4 (events and bounds inside the proof of Lemma X) and [D] §6 Steps 0–2, 4, 5; $t=DM'\log n$ | From L-SIZE-S@1.0 (a checked shared lemma, used as stated), L-SCALE items 1, 5, L-DES (P$^+$), (i), (iv)′ and [P1] `lem:prior`(c), (d); $t=(M'+1)\log n$ | **F's is the proof**: it rests only on checked lemmas as stated. A's is kept as a second derivation, marked as a cross-check, because it uses steps from inside another proof |
| J7-4 bridge and full-cap case | Levels $M'>c_HM$ and $M'=1$; example with $y=x_1+U$; the in-probability version | Lemma 6.2 and Proposition 6.3 with the same levels | F's statements; A's $y=x_1+U$ and A's in-probability sentence added |
| J7-5 written-out steps | (F$_\lambda$) through $\mathcal E_2(q)$, (S3), (S5), (S6), $\rho_n$, (U1), (U2), geometric sums | The same steps, and also (0.1), the in-sample identity, the conditional-law step, the Chernoff arithmetic of Lemma SC(b), the $v$-step, the Fubini step of Lemma 6.1 | Every written-out step of either draft is present: F's set contains A's. For (F$_\lambda$) F's computation is in the proof and A's shorter form is noted |
| N7-2 $R_\tau$ | With the check $2u^\top\tau=\lVert u\rVert^2$ | Definition as ruled | F's, with A's check added |
| N7-3 Hoeffding | Tilted-variance proof | Convexity proof | F's (either is complete) |
| N7-4 $t_3$ | Reference bound from the moment generating function at $\frac14$ | Reference bound from [P3] `lem:chi`(a), as stated | F's |
| N7-9 symbols | $\mathfrak h$, $(I_-,I_+)$, $\epsilon^{\rm sign}$ | $\Theta$, $(\mathsf A,\mathsf D)$, $\mathsf{sg}$ | F's |
| Other nitpicks | Applied as worded | Applied as worded | F's; Note 6 of the ledger added to §B from A |

## Round-2 changes

| Ruling | What was done | Where |
|---|---|---|
| J7-1 | (FG) is defined in the file, copied word for word from the signed proposal §2.3, with the pointer; $m$ is named in §5.1; Remarks 5(b), 5(c) and "Who uses what" point to it | §5 (before Proposition 5.1); §5.1; §6; §B |
| J7-2 | Lemma 4.2 rewritten: one scaling ($\theta_j/\hat s_j$ and $v$); the statistics actually used; the posterior on $2\le p_{\rm ret}<p$ from its definition; "the same function in the two experiments" | §4, Lemma 4.2 |
| J7-3 | $c_w\log n\ge s$ added to condition (a); (a)–(c) imposed for every $n\ge n_{\rm I}$, (d)–(f) for every $n\ge n_{\rm I}$ and every $t$ in (2.1); Lemma 2.1 and $n_{\rm II}$ corrected; dependence through $e^{s/c_w}$ stated | §0.2, §0.3, §2.2, Lemma 2.1, §2.8, §3.1 |
| J7-4 | **Closed.** Lemma 6.1 proves (SZ) for the reference from L-SIZE-S@1.0 (a checked shared lemma, used as stated), L-SCALE and L-DES; Lemma 6.2 transfers it under (K); Proposition 6.3 states the bridge with its exact levels ($M'>c_HM$ in (i), $M'=1$ in (ii)); the head sentence and Remark 2 are corrected for the full-cap case, with the council's example | §6, Remark 2; head point 2; §8; §9; §10; §11 |
| J7-5 | Written out in the file: (F$_\lambda$), (U1) (now (D11)), (U2), the $\rho_n$ arithmetic, $2s_0+3x_G\le C_*\log n$, the three facts of (S6). Sweep of §§1–3: also the contrast identities (0.1), the conditional-law step of (D9), the Chernoff arithmetic of Lemma SC(b), the geometric sums of §2.4 and Lemma 3.3, the $v$-step of §2.6, the in-sample identity of (D8). Rule stated in §0 | §0, §0.2, §0.4, §1.3, §2.4, §2.6, §3.2–§3.4, §8 |
| N7-1 | $s_y^2\ge\frac12$ and $b>0$ proved after (S3); (S2), §3.5 and §8 refer to it | Lemma 3.1; §3.5; §8 |
| N7-2 | $R_\tau$ defined as ruled | §5.1 |
| N7-3 | Hoeffding's lemma and inequality proved in the file; (2e) completed; weak law named; Chebyshev in §7 | §5.4; §5.7 (2e); §5.8; §7; §10; §11 |
| N7-4 | The $t_3$ lower bound derived; "at least $c\,n^{-1/2}$" | §5.7, last paragraph |
| N7-5 | "contained in"; $\upsilon_n\to1$ | §10 item 1; §3.1 |
| N7-6 | Reading note on "about 240" placed under §A, outside the frozen text; kept in §10 | §A; §10 |
| N7-7 | L-HELL@1.0 cited in place of [DIST] Lemma H | (D8); §8; §11 |
| N7-8 | Crosswalk lines under the headings of §A and §B | §A; §B |
| N7-9 | Free level renamed $\Theta$; the sets of Lemma PR renamed $(\mathsf A,\mathsf D)$; the sign of §7 renamed $\mathsf{sg}$; "Symbols" extended | §0; §1.2; §1.4; §3.3–§3.5; §7 |
| N7-10 | The PIP consequence of Thm S(a) added to Proposition 4.3(ii) | §4 |
| N7-11 | Quantifier over $s_0$ moved to the start of $n_{\rm II}$; the maximum written as ruled | §3.1 |
| W-1 | For the signer only; no action | — |

**What the reader gets.**
- §A the signed statement; §B the assumptions with ledger rows.
- §0 conventions and the reduction to unit residual variance.
- §1 four tools proved here: a Bernstein bound for squares, the sparse design event, Lemma SC (score sums) and the
  sample-projection lemma.
- §2 Part I(i) and §3 Part I(ii): the two cores re-run for the size-capped posterior under (R1)–(R2).
- §4 the transfer lemma and §5 the family proposition (Part II), with the density, tail and Fourier steps in full.
- §6 the Remarks, with the size bound of the reference and the bridge; §7 the counterexample that shows the bound in
  (R2) cannot be dropped.
- §8 lemma status; §9 checks at the boundary cases; §10 open points; §11 citations used.

**Two points the brief asks to keep visible.**
1. *(R2) is the weakest row (L-30).* Under A4 and (R1) the display of (R2) always holds with some
   $\varkappa\le CL^2K^2$; the assumption is the bound $\varkappa<1+1/(2A)$. In this proof the bound is used in exactly
   two places: the existence of a power $\lambda\in(\frac{2A}{2A+1},\frac1\varkappa)$ in §2.4, and the positivity of
   $\vartheta=\frac12-A(\varkappa-1)$ in §3.3–§3.5. §7 proves that exact selection fails for a family of laws with any
   strict excess $A(\varkappa-1)>\frac12$ that satisfy every other hypothesis of Part I(ii)(b). The boundary
   $A(\varkappa-1)=\frac12$ and necessity for part (i) stay open.
2. *Theorem 5's bridge does not chain to Part I, except in the full-cap case.* Part I is about $\Pi^w$. When
   $\bar m_n\ge\min\{p,\lfloor n/2\rfloor\}$ (possible only when $p\le c_w\log n$), $\Pi^w=\Pi$ and Part I is a
   statement about the method's posterior. Otherwise the engine does not compute $\Pi^w$, and Part I reaches $\Pi$
   only through the bridge of Remark 2, whose size bound is known under A9′ and under (K) only. Theorem 5 takes
   $\Pi$ as its input.

---

## A. The signed statement (verbatim)

Notes outside the frozen text. *Crosswalk:* section numbers inside the frozen texts of §A and §B are those of
`phase1/PROPOSAL_FINAL.md`. In this file (K) is in §4, the bridge is in §6, Remark 2, $C_*$ is in §3.1 and $\delta_n$
is in §2.2. *Reading note:* in "What $\varkappa>1$ costs", both values of $\varkappa\,C_*$ are at $\varkappa=1.24$; "about
240" is $1.24\,C_*(5,2,26)$, the value at the unenlarged window. At $\varkappa=1$ the constant is $C_*(5,2,26)=193.9$.
The frozen text runs from "**Setting.**" to the end of the plain-English paragraph of Part II.

**Setting.** $\mathcal C=\mathcal C_n$, $2\le p=|\mathcal C|\le n^A$, fixed $A\ge1$. Target: the best linear predictor of
$y$ from the candidates, with coefficients $\beta^{\mathcal C}$, support $S_0^{\mathcal C}$, residual variance
$\sigma^2_{\mathcal C}$, and $f_0=P_{x_{\mathcal C}}(dx)\,\phi(y;\alpha_{\mathcal C}+x^\top\beta^{\mathcal C},\sigma^2_{\mathcal C})$,
the best Gaussian linear approximation (it is the law of the data only under A9′).
$\Pi(\cdot\mid D_n^{\mathcal C})$ is the method's posterior from $(y,X_{\mathcal C})$, with model-size cap
$\min\{p,\lfloor n/2\rfloor\}$; data sets with fewer than two retained columns or a constant response count as
failures. $\epsilon_n=\sqrt{M\log n/n}$, $r_n=\sqrt{\log n/n}$,
$b^{\mathcal C}_j=|\beta^{\mathcal C}_j|\operatorname{sd}(x_j)/\sigma_{\mathcal C}$.

*For Part I.* Fix $c_w>0$. $\bar m_n$ is a deterministic integer with $s_{\mathcal C}\le\bar m_n\le c_w\log n$ (for $n$
with $s_{\mathcal C}\le c_w\log n$). $\Pi^w(\cdot\mid D_n^{\mathcal C}):=\Pi(\cdot\mid\lvert S\rvert\le\bar m_n,D_n^{\mathcal C})$,
with $\mathrm{PIP}^w_j$, $\mathrm{HPM}^w$, $\mathrm{MPM}^w$. Put
$$\vartheta:=\tfrac12-A(\varkappa-1),\quad r_{n,\varkappa}:=p^{\varkappa-1}\sqrt{(\log n)^\varkappa/n}\le n^{-\vartheta}(\log n)^{\varkappa/2},\quad
j_0^\varkappa:=\Big\lceil\frac{(2A+1)s_0}{1-2A(\varkappa-1)}\Big\rceil+1 ,$$
with $s_0=|S_0^{\mathcal C}|$; so $r_{n,1}=r_n$ and $j_0^1=j_0$.

**Corollary 2G.** Assume A9″, A10, and A4–A6 for the candidate problem.

**Part I (primitive conditions; the size-capped posterior). [Part I only]**
Part I concerns $\Pi^w$, the posterior of the same method run with the model-size cap $\bar m_n$ in place of
$\min\{p,\lfloor n/2\rfloor\}$. It does not say that the method's posterior $\Pi$ puts its mass on models of at most
$\bar m_n$ predictors. Without a bound on $\Pi(\lvert S\rvert>\bar m_n\mid D_n^{\mathcal C})$, the method's inclusion
probabilities, HPM and MPM are not covered, and $\mathrm{PIP}^w_j$ can differ from $\mathrm{PIP}_j$.
Assume (R1) and (R2).
- **(i)** There are fixed $c_H>0$, $M_0$, depending only on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa,K,\varkappa)$ and not on
  $c_w$, such that for every fixed $M\ge M_0$ and all $n\ge n_0(M)$,
  $P^*[\Pi^w\{d_H(f,f_0)>\epsilon_n\mid D_n^{\mathcal C}\}>n^{-c_HM}]\le n^{-c_HM}$. The threshold $n_0(M)$ depends on $c_w$.
- **(ii)** Suppose $|S_0^{\mathcal C}|\ge1$ and A7′$^\varkappa$(a) for the candidate problem (A7′(a) itself when
  $\varkappa=1$). There is a constant $C_{\rm sel}(s_{\mathcal C},A,\varkappa)$, not sharp and not depending on $c_w$, such
  that for every fixed $C_\beta>C_{\rm sel}$: **(a)** with
  $J_n=\{j\in S_0^{\mathcal C}:\varphi b^{\mathcal C}_j\ge C_\beta\sqrt{\log(p\sqrt n)/n}\}$,
  $\Pi^w(S\supseteq J_n\mid D_n^{\mathcal C})=1-O_P(r_{n,\varkappa})$; **(b)** if A7′(b) holds for the candidate problem
  with this $C_\beta$, then $1-\Pi^w(S_0^{\mathcal C}\mid D_n^{\mathcal C})=O_P(r_{n,\varkappa})$,
  $\max_j\lvert\mathrm{PIP}^w_j-\mathbf 1\{j\in S_0^{\mathcal C}\}\rvert\le1-\Pi^w(S_0^{\mathcal C}\mid D_n^{\mathcal C})$, and
  $P^*(\mathrm{HPM}^w=\mathrm{MPM}^w=S_0^{\mathcal C})\to1$. The onsets of (ii) depend on $c_w$.
- *What $\varkappa>1$ costs.* $j_0^\varkappa$ and $C_{\rm sel}(s,A,\varkappa)$ grow without bound as
  $\varkappa\uparrow1+1/(2A)$. At $s_0=5$, $A=2$, $\varkappa=1.24$: $j_0^\varkappa=626$ against $j_0=26$, and
  $\varkappa\,C_*$ is about $4.7\times10^3$ against about $240$ ($C_*$ of §5.3).

**Part II (three families of laws; the method's posterior).** Assume that the law of the candidate data satisfies (FG-0), (FG-H) or (FJ). Let $M_0$, $c_H^{\rm ref}$ be the constants of Thm D for $(s_{\mathcal C},A,L,c_\psi,\bar\kappa)$.
- **(i)** There is $\gamma\in(0,1]$, depending only on the three cell probabilities and $C_0$ in (FG-0), on $C_0$ in (FG-H), or on the law of $U$ in (FJ), such
  that for every fixed $\eta<\gamma$,
  every fixed $M\ge M_0$ and all large $n$,
  $P^*[\Pi\{d_H(f,f_0)>\epsilon_n\mid D_n^{\mathcal C}\}>n^{-c_HM}]\le n^{-c_HM}$, $c_H=\eta\,c_H^{\rm ref}$.
- **(ii)** Suppose $|S_0^{\mathcal C}|\ge1$ and A7′(a) for the candidate problem, and fix
  $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$. Then the conclusions of Thm S(a) hold with $S_0^{\mathcal C}$, $b^{\mathcal C}_j$; and,
  under the candidate A7′(b), those of Thm S(b): $1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})=O_P(r_n)$, the PIP bound, and
  $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\to1$.
- *Limits of Part II.* Its proof compares the law of the sample means and cross-products with that of a Gaussian
  reference (inequality (K), §2.3). The comparison holds for (FG-0), (FG-H) and (FJ). It fails for jointly Gaussian candidates with a fixed independent lattice residual, and for i.i.d. sign designs with $p\ge2n$ and a fixed independent residual with $EU^4\ne3$. Elsewhere it is not known, and Part II claims nothing there.

**Remarks.**
1. Under A9′ the conclusions of Part II are Cor M1 ((K) holds with equality of the two laws).
2. **[Part I only]** If $\bar m_n\ge\min\{p,\lfloor n/2\rfloor\}$, then $\Pi^w=\Pi$; this choice is possible when
   $p\le c_w\log n$. Otherwise Part I reaches $\Pi$ only through the bridge of §2.5, which needs (SZ) or (SZ-P); these
   are known under A9′ and under (K) only.
3. **[Part I only]** *Window and thresholds.* A4, A5 and (R2) are used on the single window that contains every union
   $S\cup S_0^{\mathcal C}$ with $\lvert S\rvert\le\bar m_n$, i.e. sets of at most $(c_w+s_{\mathcal C})\log n$ candidates
   ($c=c_w+s_{\mathcal C}$). $n_0(M)$ and the onsets of (ii) depend on $c_w$ (through the onset $n_c$ at this $c$ and
   through $\delta_n\log n\to0$, §5.3), and on $n_\beta$ for (b). $c_H$, $M_0$ and $C_{\rm sel}$ do not depend on $c_w$.
4. In Part II the thresholds are those of the reference plus the onset of (K). For every $\varepsilon>0$ the
   constants of Thm S note 5 transfer with $\varepsilon$ replaced by $(\varepsilon/2C_K)^{1/\gamma}$. No expectation rate
   is claimed.
5. *Three remarks, not hypotheses.* (a) *Local departure (an array; the departure vanishes at rate $n^{-1/2}$):* if the
   standardised residual density given $x$ is $\phi(z)[1+n^{-1/2}h(x,z)]$ with $\lvert h\rvert\le\frac12$ and
   $\int\phi h=\int z\phi h=\int(z^2-1)\phi h=0$, then (K) holds with $\gamma=\frac12$ on any admissible design, and the
   conclusions of Part II follow. (b) *Fourth-moment variant of (FG):* with $\sup_nEU^4<\infty$ in place of bounded $V$
   (bounded $W$, the floor $c_0$ and $a_n\ge a_0$ kept), only a qualitative comparison holds; it gives II(ii) and II(i) in probability, not the
   polynomial bound.
   (c) *The wider family (FG) of §2.3* (a residual that may be random given a fixed number of bounded covariates, with bounds free of $n$): the family proposition gives (K), and the conclusions of Part II follow. (FG) is not a hypothesis of the corollary; only its sub-families (FG-0) and (FG-H) have a credibility record. (FG) contains unequal conditional variance through the covariates.

**Plain English.**
*Part I.* For any law of the response whose best linear predictor from the candidates is sparse (A10) and has a
bounded signal-to-noise ratio (A6), and, for exact selection, strong coefficients: if what the candidates leave
unexplained has normal-like tails, and its squared size along any few candidates is at most $\varkappa$ times its
average with $\varkappa<1+1/(2A)$, then the size-capped posterior behaves as in Corollary 2. The fitted law is within
$\sqrt{M\log n/n}$ of the best Gaussian linear approximation, strong projected effects are included, and under the
beta-min condition the support of the best linear predictor is selected. The rate is $\sqrt{\log n/n}$ with no excess
variance and slower by the factor $p^{\varkappa-1}(\log n)^{(\varkappa-1)/2}$ with excess. This is a statement about the method run with a cap of order
$\log n$ on the model size; it says nothing about the inclusion probabilities, HPM or MPM that the method itself
reports.
*Part II.* For the method's own posterior, Corollary 2 holds exactly as stated in three cases. (1) One candidate takes three values, coded $-1$, $0$, $1$. Given it, the other candidates and the response are jointly normal with the same covariance in the three groups, and the group means of the other candidates are linear in the code. The mean of the response may differ between the groups in any way (for example an ordinal predictor entered as one number whose effect is not linear). The unexplained part then has a mean that is nonlinear in that candidate, and constant variance.
(2) The candidates are jointly normal, and an unobserved factor with a few levels, independent of the candidates, shifts the mean of the response by amounts that are bounded in units of the noise; given the factor and the candidates the response is normal with constant variance (for example an omitted binary predictor). The unexplained part is then a mixture of normal laws, independent of the candidates.
(3) The candidates are jointly normal, and the unexplained part is independent of them with a fixed law that has a bounded density and bounded support (for example uniform). Departures from a normal unexplained part that vanish at rate $n^{-1/2}$ are also covered, as a remark.
The comparison behind this proof is known to fail in two situations: jointly normal candidates with an independent unexplained part that has a fixed law on a lattice; and independent sign-valued candidates, at least twice as many as observations, with an independent unexplained part that has a fixed law whose fourth moment differs from the normal value. Elsewhere it is not known.

---

## B. Assumptions, with their ledger rows

The statement cells are copied by script from `Theory_work/LEDGER.md` on main `160f8cd8`, inside a table so that the ledger's escaped bars keep their meaning. Section numbers inside the frozen cells and notes are those of `phase1/PROPOSAL_FINAL.md`; "theorem file, §4.3" in Note 3 is `PROPOSAL_FINAL.md` §4.3 (ledger Note 6).

| Row | Label; ledger status | Statement (verbatim from the ledger on main) |
|---|---|---|
| L-01 | LOCKED v1.1 A1; passed | **A1 (Gaussian linear model).** The pairs $(x_i,y_i)$ are i.i.d. copies of $(x,y)$, and $y=\alpha^*+x^\top\beta^*+\varepsilon$ with $\varepsilon\sim N(0,\sigma_*^2)$ independent of $x$ and $\sigma_*^2>0$. The quantities $\alpha^*,\beta^*,\sigma_*$ and $P_x$ may depend on $n$. |
| L-02 | LOCKED v1.1 A2; passed | **A2 (Sparsity).** $s_0\le s$ for a fixed integer $s\ge0$. $s_0$ may vary with $n$ inside $\{0,\dots,s\}$; constants are maxima over this range. |
| L-03 | LOCKED v1.1 A3; passed | **A3 (Dimension).** $2\le p\le n^A$ for a fixed $A\ge1$. |
| L-04 | LOCKED v1.1 A4; passed | **A4 (Sub-Gaussian predictors).** Every predictor has positive finite variance. There is a fixed $L\ge1$ such that, for every fixed $c>0$, there is $n_c$ with $E\exp(t\,w^\top\zeta)\le\exp\{L^2t^2\operatorname{Var}(w^\top\zeta)/2\}$ for all $n\ge n_c$, every $t\in\mathbb R$ and every $w\in\mathbb R^p$ supported on a set of at most $c\log n$ predictors. |
| L-05 | LOCKED v1.1 A5; passed | **A5 (No near-exact collinearity).** There is a fixed $c_\psi>0$ such that, for every fixed $c>0$, there is $n_c$ with $n\,\lambda_{\min}\{\operatorname{Corr}(x_T)\}\ge c_\psi$ for all $n\ge n_c$ and every nonempty set $T$ of at most $c\log n$ predictors. |
| L-06 | LOCKED v1.1 A6; passed | **A6 (Bounded signal-to-noise ratio).** There is a fixed $\bar\kappa>0$ with $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$. |
| L-07 | LOCKED v1.1 A7′; passed | **A7′ (Identifiability and signal), replaces A7.** Put $j_0:=\lceil(2A+1)s_0\rceil+1$. **(a) Small-set floor (anchored at the true model).** $\lambda_{\min}\{\operatorname{Corr}(x_{S_0\cup J})\}\ge\varphi^2$ for every set $J$ of at most $j_0$ predictors outside $S_0$, for a fixed $\varphi\in(0,1]$ (used with $s_0\ge1$, so $S_0\cup J\neq\emptyset$). Sets are subsets of $\{1,\dots,p\}$, so their size is automatically at most $\min\{p,s_0+j_0\}$. **(b) Beta-min.** $\varphi\,b_{\min}\ge C_\beta\sqrt{\log(p\sqrt n)/n}$ for a fixed constant $C_\beta$. The assumption only names $C_\beta$; the quantifier "$C_\beta>C_{\rm sel}(s,A)$" sits in the theorem (Fable memo 1.5). With $\varphi$ inside, $C_{\rm sel}$ depends only on $(s,A)$. The condition may hold only from some index on; $n_\beta$ is the least integer such that (b) holds at every $n\ge n_\beta$ ($n_\beta=1$ if it holds at every $n$; §0, Thm S note 5). |
| L-09 | LOCKED v1.1 A9′; passed | **A9′ (Gaussian residual given the candidates), replaces A9.** For a candidate set $\mathcal C=\mathcal C_n$ that is fixed before the data are seen, the pairs $(x_{\mathcal C,i},y_i)$ are i.i.d., $\operatorname{Var}(x_{\mathcal C})$ is nonsingular, and the residual $\varepsilon_{\mathcal C}=y-\alpha_{\mathcal C}-x_{\mathcal C}^\top\beta^{\mathcal C}$ is $N(0,\sigma^2_{\mathcal C})$ and independent of the whole vector $x_{\mathcal C}$, with $\sigma^2_{\mathcal C}>0$. |
| L-10 | LOCKED v1.1 A10; passed | **A10 (Sparse pseudo-true model).** $\|S_0^{\mathcal C}\|\le s_{\mathcal C}$ for a fixed integer $s_{\mathcal C}\ge0$. |
| L-28 | B1 R1 A9″ (new row; L-09 unchanged); passed | **A9″ (Candidate projection framework).** For a candidate set $\mathcal C=\mathcal C_n$ that is fixed before the data are seen, the pairs $(x_{\mathcal C,i},y_i)$ are i.i.d., $Ey^2<\infty$, $E\lVert x_{\mathcal C}\rVert^2<\infty$, $\operatorname{Var}(x_{\mathcal C})$ is nonsingular, and $\sigma^2_{\mathcal C}>0$. |
| L-29 | B1 R1 (R1); passed | **(R1) Sub-Gaussian residual.** There is a fixed $K\ge1$ with $E\exp(t\,\varepsilon_{\mathcal C}/\sigma_{\mathcal C})\le\exp(K^2t^2/2)$ for every $t\in\mathbb R$. |
| L-30 | B1 R2 (R2), fixed ϰ; passed | **(R2) Bounded score variance.** There is a fixed $\varkappa$ with $1\le\varkappa<1+1/(2A)$ such that, for every fixed $c>0$, there is $n_c$ with $E[(w^\top\zeta_{\mathcal C})^2\varepsilon_{\mathcal C}^2]\le\varkappa\,\sigma^2_{\mathcal C}\operatorname{Var}(w^\top\zeta_{\mathcal C})$ for all $n\ge n_c$ and every $w$ supported on at most $c\log n$ candidates. |
| L-31 | B1 R2 A7′^ϰ(a); passed | **A7′$^\varkappa$(a) (Small-set floor on the enlarged window).** A7′(a) with $j_0$ replaced by $j_0^\varkappa:=\lceil(2A+1)s_0/\{1-2A(\varkappa-1)\}\rceil+1$. |
| L-32 | B1 R2 (FG-0); passed | **(FG-0) Gaussian candidates and response given one three-level covariate.** One candidate $W$ takes the values $-1,0,1$ with fixed positive probabilities. The other candidates form a block $X_G$. Given $W$, $(X_G,y)$ is jointly Gaussian with a positive-definite covariance common to the three cells, $E[X_G\mid W]=b_0+b_1W$, and $E[y\mid W]=m(W)$ with $\{\max m-\min m\}/\tau\le C_0$ for a fixed $C_0$, where $\tau^2$ is the conditional variance of $y$ given $(W,X_G)$. |
| L-33 | B1 R2 (FJ); passed | **(FJ) Jointly Gaussian candidates with an independent bounded residual.** The candidate rows are $N(m_n,\Sigma_n)$ with $\Sigma_n$ nonsingular. $\varepsilon_{\mathcal C}/\sigma_{\mathcal C}$ is independent of $x_{\mathcal C}$, and its law does not depend on $n$: it has mean 0, variance 1, a bounded density, bounded support, and a nonsingular covariance matrix of $(U,U^2)$, $U=\varepsilon_{\mathcal C}/\sigma_{\mathcal C}$. |
| L-43 | B1 R3 (FG-H); passed | **(FG-H) Gaussian candidates and response given an omitted factor.** The candidate rows are $N(m_n,\Sigma_n)$ with $\Sigma_n$ nonsingular. A factor $H$ with a fixed number of levels is independent of the candidates and is not a candidate. Given $H$ and the candidates, $y$ is normal with mean $c(H)+d^\top x_{\mathcal C}$ and variance $\tau^2$, and $\{\max c-\min c\}/\tau\le C_0$ for a fixed $C_0$. |

Ledger notes the statement relies on (copied from the same file):

- **Note 3 (candidate form under a general law; B1)** on L-07 (B1 judge, phase 1 R2, dept/theory-b1 93448be9). Candidate form under a general law (Corollary 2G): the effects are coefficients of the best linear predictor from the candidates, in units of the residual standard deviation $\sigma_{\mathcal C}$. A nonlinear conditional mean with dependent non-Gaussian candidates can give a dense vector with small nonzero effects; A7′(b) then fails, and candidate beta-min is a separate restriction (theorem file, §4.3).
- **Note 5 (conventions for L-43; B1 judge, phase 1 R3).** The rows $(H_i,x_{\mathcal C,i},y_i)$ are i.i.d. Only the law of $(x_{\mathcal C},y)$ matters: the row says that this law has such a representation, with $\tau>0$. The maximum and minimum of $c$ are over the levels of positive probability. The probabilities of the levels, $c$, $d$, $\tau$, $m_n$ and $\Sigma_n$ may change with $n$; the number of levels and $C_0$ do not. $H$ is the omitted factor, not the moment matrix $H_n$ of the comparison inequality.
- **Note 6 (pointers in the B1 Tests; B1 judge, phase 2 R1).** In the Tests of L-10, L-29, L-32, L-33 and L-43 and in Note 3, "the theorem file" is `Theory_work/Dept/b1/phase1/PROPOSAL_FINAL.md`, and the section numbers are its section numbers (§2.2, §2.3, §4.2, §4.3). The proof file of Corollary 2G has its own numbering and carries a crosswalk under its §A.

**Who uses what.** Part I: L-28, L-10, L-03–L-06 (candidate form), L-29, L-30, and for (ii) L-31 (L-07(a) itself when
$\varkappa=1$) and L-07(b). Part II: L-28, L-10, L-03–L-06 (candidate form), L-07 for (ii), and one of L-32, L-43,
L-33. L-01, L-02 and L-09 are not assumed: they hold for the Gaussian reference experiment of Part II by
construction (§4). The internal family (FG), through which L-32 and L-43 are used, is defined in §5; it is a
definition of the signed proposal, not a ledger row.

---

## 0. Conventions, reduction, and the deterministic facts used

**Sources cited as inputs.** [LS] = `Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md` v1.1.
[P1] = `Wave3/W3-T03ACC/sources/P1/PROOF_v3.tex`; [P3] = `…/P3/PROOF_v2.tex`; [T03R] = `…/W1-T03R/PROOF.md`;
[X] = `Wave3/W3-DIST/lemmas/X.md`; [D12] = `…/DIST12.md`; [DIST] = `Wave3/W3-DIST/STATEMENT.md`;
[D] = `Dept/wave2/D/PROOF.md`; [S] = `Dept/wave2/S/PROOF.md`; L-DES, L-FLOOR, L-SCALE, L-POST, L-HELL, L-SIZE =
`Dept/wave2/shared/`. Paths are relative to `Theory_work/`. An item of these files is used here only if it is
**deterministic** (true for every data set) or is a statement about the **conditional law of a posterior draw**; each
such use is named. Every step of those files that uses the law of the data is replaced by a step proved in this file. **Rule of this file:** an item of another file is used only as stated and under its stated hypotheses; a step taken from inside another proof is written out here.
Thm D and Thm S themselves are used as stated only in §4, for the Gaussian reference experiment.

**Symbols (to avoid three clashes).** $K$ is the constant of (R1), as in the signed statement; the model-size cap
$\min\{p,\lfloor n/2\rfloor\}$ is written $K_{\rm cap}$. $b=b_0s_y^2$ is the inverse-gamma rate of [P1]; the constant
of Lemma SC is $\mathsf b:=4LK$. $L$ is the constant of A4; the lack of fit of a model is
$\mathsf L_S:=\mu_c^\top(I-M_S)\mu_c$. Score sums are written $\mathsf W$; in §5, $W$ is the covariate of (FG).
$N:=n-1$. $s:=s_{\mathcal C}$ and $s_0:=\lvert S_0^{\mathcal C}\rvert\le s$.
Five letters change meaning between parts of the file, never inside one section: $v$ is the variance of a posterior
draw in §§0–4, the statistic $(\ell-d)/\sqrt{2d}$ in §5 and the variance ratio in §7; $t$ is the level in §§2–3 and the
vector $O^\top U$ in §5; $q$ is the window in §§0–3 and a Bernoulli probability in §7; $e$ is the contrast noise
vector $U^\top\varepsilon$ in §§0–3 and §7 and the Gaussian part of the residual in (FG) (§5), and $e_1,e_j$ are
coordinate vectors; $U$ is the fixed $n\times N$ contrast matrix in §§0–3 and the standardised residual
$\varepsilon_{\mathcal C}/\sigma_{\mathcal C}$ (or the vector of its $n$ copies) in §§4–6. The free level of the probability
bounds of §3 is $\Theta$; the nested sets of Lemma PR are $(\mathsf A,\mathsf D)$; the fair sign of §7 is $\mathsf{sg}$.

### 0.1 Reduction to unit residual variance

Put $\tilde y_i:=(y_i-\alpha_{\mathcal C})/\sigma_{\mathcal C}$. L-SCALE items 1–4 and 6, with the deterministic pair
$(a,\sigma)=(\alpha_{\mathcal C},\sigma_{\mathcal C})$, hold for every data set in the proof domain (their proofs use
no property of the law of the data): the posterior of the reduced data is the image of the posterior under
$(S,\theta,v)\mapsto(S,\theta/\sigma_{\mathcal C},v/\sigma_{\mathcal C}^2)$, the model marginal is unchanged, and
$d_H(f,f_0)$ is preserved draw by draw when $f_0$ is replaced by $\tilde f_0=P_{x_{\mathcal C}}\otimes N(x^\top\beta,1)$,
$\beta:=\beta^{\mathcal C}/\sigma_{\mathcal C}$. The map keeps $S$, so the same holds for $\Pi^w$. L-SCALE item 5 (which
uses A1) is replaced by the following direct statement. The rows $(x_i,\tilde y_i)$ are i.i.d. (A9″) and

$$\tilde y=x^\top\beta+\varepsilon,\qquad\varepsilon:=\varepsilon_{\mathcal C}/\sigma_{\mathcal C},\qquad
E\varepsilon=0,\quad E\varepsilon^2=1,\quad E[\zeta_j\varepsilon]=0\ \text{ for every }j\in\mathcal C.\tag{P0}$$

(P0) is the system of normal equations of the best linear predictor, which exists and is unique under A9″. The
supports, the effects $b^{\mathcal C}_j=\lvert\beta_j\rvert\operatorname{sd}(x_j)$ and the ratio of A6 are unchanged,
and (R1), (R2) read $Ee^{t\varepsilon}\le e^{K^2t^2/2}$ and
$E[(w^\top\zeta)^2\varepsilon^2]\le\varkappa\operatorname{Var}(w^\top\zeta)$. **From here on (§§1–3 and §7) the
problem is the reduced one**: $\alpha_{\mathcal C}=0$, $\sigma_{\mathcal C}=1$, $S_0=\operatorname{supp}\beta$, and $y$
denotes $\tilde y$.

### 0.2 The posterior in contrast coordinates

All of the following is algebra for a data set with $p_{\rm ret}=p$ and a non-constant response ([P1] `thm:T01i`,
[P3] `lem:red`(a) and the first sentence of (b), eq. (`eq:score`), eq. (`eq:ratio`)). $C=I-\mathbf 1\mathbf 1^\top/n$;
$U$ is a fixed $n\times N$ matrix with $U^\top U=I_N$, $UU^\top=C$; $X=CX^rD_x^{-1}$; $y_c=U^\top y^r$;
$X_c=U^\top X$; $G_S=X_S^\top X_S$; $H_S=(n+1)G_S+I$; $D_S=\det H_S/\det(G_S+I)$; $M_S=nX_{c,S}H_S^{-1}X_{c,S}^\top$;
$P_S$ the orthogonal projection onto $\operatorname{col}(X_{c,S})$; $t_S=y_c^\top M_Sy_c$;
$Q_S:=Q^c_S=\lVert y_c\rVert^2-t_S$; $b=b_0s_y^2$ with $\lVert y_c\rVert^2=Ns_y^2$; $\nu=0.01+n/2$;
$w(k)=\frac12/\binom{2p-1}k$; $\ell(S):=w(\lvert S\rvert)D_S^{-1/2}(2b+Q_S)^{-\nu}$ for every $S\subseteq[p]$.
Then $\pi(S)=\ell(S)/\sum_{\Omega}\ell$ on $\Omega=\{\lvert S\rvert\le K_{\rm cap}\}$, and given $(S,y)$:
$v\sim\mathrm{IG}(\nu,b+Q_S/2)$, $\theta_S\mid v\sim N(nH_S^{-1}X_{c,S}^\top y_c,\ nvH_S^{-1})$.

With $\theta^*:=D_x\beta$, $\mu_c:=X_c\theta^*$, $\mu:=X\theta^*$ and $e:=U^\top\varepsilon$ ($\varepsilon$ the vector
of residuals):
$$y_c=\mu_c+e,\qquad\mu_c\in\operatorname{col}(X_{c,S_0}),\qquad\lVert\mu_c\rVert=\lVert\mu\rVert,\qquad
\lVert e\rVert^2=\sum_i\varepsilon_i^2-n\bar\varepsilon^2 .\tag{0.1}$$
These are written out (they are the algebraic part of [P3] `lem:red`(b)). $U^\top\mathbf 1=0$, $U^\top C=U^\top$
and, on $\{p_{\rm ret}=p\}$, $CX^r=XD_x$; so $y_c=U^\top(X^r\beta+\varepsilon)=U^\top XD_x\beta+U^\top\varepsilon=X_c\theta^*+e$.
Next $\lVert\mu_c\rVert^2=\theta^{*\top}X^\top UU^\top X\theta^*=\lVert X\theta^*\rVert^2$ because $CX=X$; and
$\mu_c=X_{c,S_0}\theta^*_{S_0}$ because $\operatorname{supp}\theta^*=S_0$ ($D_x$ is diagonal with positive entries).
Finally $\lVert U^\top\varepsilon\rVert^2=\varepsilon^\top C\varepsilon$. **The law of $e$ is never used below.**

**The size-capped posterior.** The Setting defines $\bar m_n$ (an integer with $s\le\bar m_n\le c_w\log n$) only
for $n$ with $c_w\log n\ge s$; so $\Pi^w$ is defined only for such $n$. Condition (a) of §2.2 puts every
$n\ge n_{\rm I}$ in this range. $\Omega^w:=\{S:\lvert S\rvert\le\min(\bar m_n,K_{\rm cap})\}$. Conditioning the
posterior on $\{\lvert S\rvert\le\bar m_n\}$ gives $\pi^w(S)=\ell(S)/\sum_{\Omega^w}\ell$ with the same conditional
laws of $(\theta,v)$ given $S$; this is also the posterior of the method run with the cap $\min(\bar m_n,K_{\rm cap})$,
because the normalising constant of the prior cancels. If $p_{\rm ret}=p$ and $n\ge2s$ then
$s_0\le\min(\bar m_n,K_{\rm cap})$ (the Setting has $s\le\bar m_n$), so $S_0\in\Omega^w$ and
$$\pi^w(S)\le\ell(S)/\ell(S_0)\qquad(S\in\Omega^w).\tag{0.2}$$

### 0.3 The window

$q:=\lfloor(c_w+s)\log n\rfloor$. Every union $S\cup S_0$ with $\lvert S\rvert\le\bar m_n$ has at most
$c_w\log n+s\le(c_w+s)\log n$ elements (for $n\ge3$), hence at most $q$. A4, A5 and (R2) are used at the single
window $c=c_w+s$, for $n\ge n_c$ (the larger of the three onsets). This is Remark 3 of the statement. Every statement of §§2–3 is for $n\ge\max\{n_{\rm I},n_c\}$, with $n_{\rm I}$ of §2.2.

### 0.4 Deterministic facts taken from the checked files

None of these uses the law of the data.

- **(D1)** [P3] `lem:smoother`, [P1] `lem:spec`: $0\preceq M_S\preceq\frac n{n+1}P_S$; $M_S\preceq M_T$ for
  $S\subseteq T$; if $S\ne\emptyset$ and $\lambda_{\min}(G_S)\ge g>0$ then
  $M_S\succeq\frac n{n+1}\big(1-\frac1{(n+1)g}\big)P_S$.
- **(D2)** [P3] `lem:det`: $1\le D_S\le(n+1)^{\lvert S\rvert}$, and $D_T/D_S\le(n+1)^{\lvert T\rvert-\lvert S\rvert}$ for
  $S\subseteq T$.
- **(D3)** [P1] `lem:prior`: $w(k)/w(k')\le(2p)^{k'-k}$ for $k<k'\le p$;
  $\binom{p-s_0}j\frac{w(s_0+j)}{w(s_0)}\le2(j+1)^{s_0}2^{-j}$ for $j\ge1$, $s_0+j\le p$; $1/w(s_0)\le2(2p)^{s_0}$;
  $\sum_{S\subseteq[p]}w(\lvert S\rvert)=1$.
- **(D4)** [P1] `lem:slab`: $Q_S=\min_\phi\{\lVert y_c-X_{c,S}\phi\rVert^2+\phi^\top(G_S+I)\phi/n\}$. With
  $\phi=\theta^*_{S_0}$: $Q_{S_0}\le\lVert e\rVert^2+\rho'$, $\rho':=(\lVert\mu\rVert^2+\lVert\theta^*\rVert^2)/n$.
- **(D5)** [P3] `cor:diff`: for $S\subseteq T$, $T\ne\emptyset$, $\lambda_{\min}(G_T)\ge N\varphi_0^2$ and
  $\eta_n:=1/((n+1)N\varphi_0^2)$:
  $\frac n{n+1}[\lVert(P_T-P_S)u\rVert^2-\eta_n\lVert P_Tu\rVert^2]\le u^\top(M_T-M_S)u\le\frac n{n+1}[\lVert(P_T-P_S)u\rVert^2+\eta_n\lVert P_Su\rVert^2]$.
- **(D6)** [P3] `lem:signal`: if $J(S)=S_0\setminus S\ne\emptyset$ and $\lambda_{\min}(G_{S\cup S_0})\ge N\varphi_0^2$
  then $\Delta_S:=\lVert(I-P_S)\mu_c\rVert^2\ge N\varphi_0^2\lVert\theta^*_{J(S)}\rVert^2$.
- **(D7)** L-POST items 1, 2, 4 (the PIP bound; $\pi(S_0)>\frac12$ implies HPM = MPM = $S_0$;
  $1-\mathrm{PIP}_j\le\pi(S\not\supseteq J)$ for $j\in J$). They hold for any probability vector on models, so for
  $\pi^w$.
- **(D8)** L-HELL@1.0 (`Dept/wave2/shared/L-HELL.md`, DEFINITIVE v1.0), (H-pop) in its general-target form, with
  target mean $x^\top\beta$ and target variance $1$ (the reduced $f_0$): for every data set and every draw,
  $d_H^2(f_{S,\theta,v},f_0)\le(v-1)^2+E_x\min\{1,\Delta(x)^2/4\}$, where
  $\Delta(x):=(\hat a+x^\top b_{\rm draw})-x^\top\beta$, $b_{{\rm draw},j}=\theta_j/\hat s_j$ on $S$ and $0$ off $S$,
  $\hat a=\bar y-\bar x^\top b_{\rm draw}$. *In-sample identity, written out* (it is (H-id) of L-HELL, which is stated
  under A1 and whose proof uses only the model equation): from $y_i=x_i^\top\beta+\varepsilon_i$,
  $\bar y=\bar x^\top\beta+\bar\varepsilon$, so
  $\Delta(x_i)=\bar\varepsilon+(x_i-\bar x)^\top(b_{\rm draw}-\beta)=\bar\varepsilon+(\hat\mu-\mu)_i$ with $\hat\mu=X_S\theta$
  (as $X_{ij}=(x_{ij}-\bar x_j)/\hat s_j$ and $\theta^*_j=\hat s_j\beta_j$); and $\mathbf 1^\top(\hat\mu-\mu)=0$, so
  $n^{-1}\sum_i\Delta(x_i)^2=\bar\varepsilon^2+\lVert\hat\mu-\mu\rVert^2/n$. (Lemma T of [DIST] is not used; see §2.8.)
- **(D9)** Conditional laws of a draw ([P1] `thm:T01i`, as in §0.2): given $(S,y)$,
  $(b+Q_S/2)/v\sim\mathrm{Gamma}(\nu,1)$; given $(v,S,y)$, $\theta_S\sim N(\hat\theta_S,nvH_S^{-1})$ with
  $\hat\theta_S=nH_S^{-1}X_{c,S}^\top y_c$ and $X_{c,S}\hat\theta_S=M_Sy_c$. So
  $X_{c,S}(\theta-\hat\theta_S)/\sqrt v\sim N(0,M_S)$, and since $M_S\preceq P_S$ has rank at most $\lvert S\rvert$,
  $\lVert X_{c,S}(\theta-\hat\theta_S)\rVert^2/v$ is stochastically at most $\chi^2_{\lvert S\rvert}$ (it has the law of
  $\mathsf z^\top M_S\mathsf z\le\lVert P_S\mathsf z\rVert^2$ for a standard normal $\mathsf z$). These are laws under the
  posterior, not under the data. Two tail facts are used with them, as stated in their sources: for
  $\mathsf G\sim\mathrm{Gamma}(\nu,1)$ and $x>0$, $P(\mathsf G\ge\nu+\sqrt{2\nu x}+x)\le e^{-x}$ and
  $P(\mathsf G\le\nu-\sqrt{2\nu x})\le e^{-x}$ ([X] §0, (F1)); and $P(\chi^2_r\ge2d\log2+4x)\le e^{-x}$ for $r\le d$
  ([P1] `lem:chi`(a)).
- **(D10)** *(a consequence of (D1), proved here; it is [T03R] Lemma B(B3) with a general floor $g$).* Let
  $S\supseteq S_0$, and let $s_0=0$ or $\lambda_{\min}(G_{S_0})\ge g>0$. Then
  $$Q_{S_0}-Q_S=t_S-t_{S_0}\le\tfrac n{n+1}\Big[\lVert(P_S-P_{S_0})e\rVert^2+\frac{\lVert y_c\rVert^2}{(n+1)g}\Big]$$
  (the last term is absent if $s_0=0$). *Proof.* By (D1), $M_S-M_{S_0}\preceq\frac n{n+1}(P_S-P_{S_0})+\frac n{n+1}\frac1{(n+1)g}P_{S_0}$.
  Apply this to $y_c$; $(P_S-P_{S_0})y_c=(P_S-P_{S_0})e$ because both projections fix $\mu_c$ (0.1); and
  $\lVert P_{S_0}y_c\rVert\le\lVert y_c\rVert$. $\square$
- **(D11)** *(proved here; it is the statement of [T03R] (C6)(a)).* For every $S\subseteq[p]$, with $S'=S\cup S_0$ and
  $J(S)=S_0\setminus S$: $\ell(S)/\ell(S')\le(2p)^{\lvert J(S)\rvert}(n+1)^{\lvert J(S)\rvert/2}\le(2p)^{s_0}(n+1)^{s_0/2}$.
  *Proof.* By §0.2,
  $\frac{\ell(S)}{\ell(S')}=\frac{w(\lvert S\rvert)}{w(\lvert S'\rvert)}\big(\frac{D_{S'}}{D_S}\big)^{1/2}\big(\frac{2b+Q_{S'}}{2b+Q_S}\big)^\nu$.
  The first factor is at most $(2p)^{\lvert S'\rvert-\lvert S\rvert}$ (D3), the second at most
  $(n+1)^{(\lvert S'\rvert-\lvert S\rvert)/2}$ (D2), and the third at most $1$, because $M_S\preceq M_{S'}$ (D1) gives
  $Q_{S'}\le Q_S$. And $\lvert S'\rvert-\lvert S\rvert=\lvert J(S)\rvert\le s_0$. $\square$

---

## 1. Four tools

### 1.1 Lemma B (squares and means of a sub-Gaussian variable)

Let $\mathsf x$ be real with $E\mathsf x^2=1$ and $Ee^{t\mathsf x}\le e^{c^2t^2/2}$ for all $t$, where $c\ge1$.
- **(a)** $Ee^{\lambda\mathsf x^2}\le(1-2\lambda c^2)^{-1/2}$ for $0\le\lambda<1/(2c^2)$; in particular
  $Ee^{\mathsf x^2/(4c^2)}\le\sqrt2$.
- **(b)** For i.i.d. copies and $0<\tau\le1$:
  $P\{\lvert n^{-1}\sum_i(\mathsf x_i^2-1)\rvert\ge\tau\}\le2\exp\{-n\tau^2/(640c^4)\}$.
- **(c)** For $\tau>0$: $P\{\lvert n^{-1}\sum_i\mathsf x_i\rvert\ge\tau\}\le2\exp\{-n\tau^2/(2c^2)\}$.

*Proof.* (a) For a standard normal $g$ independent of $\mathsf x$, $e^{\lambda\mathsf x^2}=E_ge^{\sqrt{2\lambda}g\mathsf x}$,
so by Tonelli $Ee^{\lambda\mathsf x^2}=E_gEe^{\sqrt{2\lambda}g\mathsf x}\le E_ge^{\lambda c^2g^2}=(1-2\lambda c^2)^{-1/2}$.
(b) Put $Y=\mathsf x^2-1$, so $EY=0$. By (a) and $u^k/k!\le e^u$, $E\mathsf x^{2k}\le\sqrt2\,k!\,(4c^2)^k$. By
convexity, $E\lvert Y\rvert^k\le2^{k-1}(E\mathsf x^{2k}+1)\le2^{k-1}(\sqrt2+1)k!(4c^2)^k\le1.21\,k!\,(8c^2)^k$ (using
$c\ge1$). With $v:=160c^4$ and $\mathsf c:=8c^2$ this is $E\lvert Y\rvert^k\le\frac{k!}2v\,\mathsf c^{k-2}$ for $k\ge2$
($1.21\cdot64\le80$). Hence for $\lvert\lambda\rvert\le1/(2\mathsf c)$,
$Ee^{\lambda Y}\le1+\sum_{k\ge2}\lvert\lambda\rvert^kE\lvert Y\rvert^k/k!\le1+\frac{v\lambda^2}{2(1-\mathsf c\lvert\lambda\rvert)}\le e^{v\lambda^2}$.
Take $\lambda=\tau/(2v)$, which is at most $1/(2\mathsf c)$ because $\tau\le1\le v/\mathsf c$. Chernoff's bound gives
$P\{n^{-1}\sum Y_i\ge\tau\}\le\exp\{n(-\lambda\tau+v\lambda^2)\}=\exp\{-n\tau^2/(4v)\}$; the same holds for $-Y$.
(c) Chernoff's bound with $Ee^{t\sum\mathsf x_i}\le e^{nc^2t^2/2}$ at $t=\tau/c^2$, for $\pm\mathsf x$. $\square$

**Nets.** For $\rho\in(0,1)$ the unit sphere of $\mathbb R^d$ has a $\rho$-net of at most $(1+2/\rho)^d$ points (take
a maximal $\rho$-separated set; the balls of radius $\rho/2$ around its points are disjoint and lie in the ball of
radius $1+\rho/2$). For a symmetric $d\times d$ matrix $\mathsf F$ and a $\frac14$-net $\mathcal N$:
$\lVert\mathsf F\rVert\le2\max_{a\in\mathcal N}\lvert a^\top\mathsf Fa\rvert$ (if $a^*$ attains the norm and $a\in\mathcal N$ is
within $\frac14$, then $\lvert a^{*\top}\mathsf Fa^*-a^\top\mathsf Fa\rvert\le2\cdot\frac14\lVert\mathsf F\rVert$). For a vector $m$ and
a $\frac12$-net: $\lVert m\rVert\le2\max_{a\in\mathcal N}a^\top m$.

### 1.2 Lemma E3 (the sparse design event)

**Whitened blocks.** Under A9″, $\operatorname{Corr}(x_{\mathsf D})$ is nonsingular for every set
$\mathsf D\subseteq\mathcal C$. A *whitened block in $\mathsf D$* is a random vector
$\mathsf v=\Lambda\zeta_{\mathsf D}\in\mathbb R^d$ ($\Lambda$ a fixed $d\times\lvert\mathsf D\rvert$ matrix, $d\ge1$) with
$\operatorname{Var}(\mathsf v)=I_d$. For a unit vector $a$, $a^\top\mathsf v=w^\top\zeta$ with $w$ supported on $\mathsf D$ and
$\operatorname{Var}(w^\top\zeta)=1$. Two examples are used:
$u_{\mathsf D}:=\operatorname{Corr}(x_{\mathsf D})^{-1/2}\zeta_{\mathsf D}$, and, for $\mathsf A\subset\mathsf D$ with
$J=\mathsf D\setminus\mathsf A$,
$u_{\mathsf D\mid\mathsf A}:=\Sigma_{J\cdot\mathsf A}^{-1/2}(\zeta_J-\Sigma_{J\mathsf A}\Sigma_{\mathsf A\mathsf A}^{-1}\zeta_{\mathsf A})$,
the whitened population residual of $\zeta_J$ on $\zeta_{\mathsf A}$ ($\Sigma=\operatorname{Corr}(x_{\mathsf D})$;
$u_{\mathsf D\mid\emptyset}=u_{\mathsf D}$). The stacked vector $(u_{\mathsf A},u_{\mathsf D\mid\mathsf A})$ is a whitened block in
$\mathsf D$ of dimension $\lvert\mathsf D\rvert$.

**Lemma E3.** Let $n\ge3$, $1\le q$ an integer, $t>0$, and let A4 hold at this $n$ for every $w$ supported on at most
$q$ candidates. Put
$$\delta_n(q,t):=51L^2\sqrt{\{q\log(9p)+t+3\}/n}$$
and assume $\delta_n(q,t)\le\frac18$. Let $\mathcal E_3(q,t)$ be the event that, for every $w$ supported on at most
$q$ candidates, with $\delta=\delta_n(q,t)$,
$$\Big\lvert n^{-1}\sum_i(w^\top\zeta_i)^2-\operatorname{Var}(w^\top\zeta)\Big\rvert\le\delta\operatorname{Var}(w^\top\zeta),\qquad
\Big\lvert n^{-1}\sum_iw^\top\zeta_i\Big\rvert\le\delta\operatorname{sd}(w^\top\zeta).$$
Then $P(\mathcal E_3(q,t)^c)\le e^{-t}$. On $\mathcal E_3(q,t)$:
- **(i)** for every whitened block $\mathsf v$ in a set of at most $q$ candidates:
  $\lVert n^{-1}\sum_i\mathsf v_i\mathsf v_i^\top-I\rVert\le\delta$, $\lVert\bar{\mathsf v}\rVert\le\delta$, and
  $\widehat G:=n^{-1}\sum_i(\mathsf v_i-\bar{\mathsf v})(\mathsf v_i-\bar{\mathsf v})^\top$ has $\lVert\widehat G-I\rVert\le2\delta$;
- **(ii)** the events $\mathcal E_1$, $\mathcal E_2(q)$ of L-DES §3 hold, and so does $\mathcal E_0$ if $s_0\le q$;
  that is, $\mathcal E_3(q,t)\subseteq\mathcal E^+_{\rm des}(q)$.

*Proof.* *Probability.* Let $q'=\min(q,p)$. Every $w$ in question is supported in a set $T$ of exactly $q'$
candidates, and the two displays for all $w$ supported in $T$ are equivalent to $\lVert \mathsf F_T\rVert\le\delta$ and
$\lVert\bar u_T\rVert\le\delta$, where $\mathsf F_T:=n^{-1}\sum_iu_{i,T}u_{i,T}^\top-I$ (substitute
$w=\operatorname{Corr}(x_T)^{-1/2}a$). Fix $T$ and a unit $a$. By A4, $\mathsf x=a^\top u_T$ satisfies Lemma B with
$c=L$. By Lemma B(b) with $\tau=\delta/2\le1$,
$P\{\lvert a^\top \mathsf F_Ta\rvert\ge\delta/2\}\le2\exp\{-n\delta^2/(2560L^4)\}\le2\exp\{-(q\log(9p)+t+3)\}$, because
$51^2/2560\ge1$. By Lemma B(c) with $\tau=\delta/2$,
$P\{a^\top\bar u_T\ge\delta/2\}\le\exp\{-n\delta^2/(8L^2)\}\le\exp\{-(q\log(9p)+t+3)\}$. Use a $\frac14$-net ($9^{q'}$
points) for $\mathsf F_T$ and a $\frac12$-net ($5^{q'}$ points) for $\bar u_T$, and at most $p^{q'}$ sets $T$:
$P(\mathcal E_3^c)\le p^{q'}(2\cdot9^{q'}+5^{q'})e^{-q\log(9p)-t-3}\le3e^{-3}e^{-t}\le e^{-t}$.
*(i).* For a unit $a$, $a^\top\mathsf v=w^\top\zeta$ with unit variance and sparse $w$; the two displays give
$\lvert a^\top(n^{-1}\sum\mathsf v_i\mathsf v_i^\top-I)a\rvert\le\delta$ and $\lvert a^\top\bar{\mathsf v}\rvert\le\delta$.
Take the supremum over $a$. Then $\widehat G=n^{-1}\sum\mathsf v_i\mathsf v_i^\top-\bar{\mathsf v}\bar{\mathsf v}^\top$
and $\delta^2\le\delta$.
*(ii).* $\mathcal E_1$: with $w=e_j$,
$\hat s_j^2/\operatorname{Var}(x_j)=\frac n{n-1}(n^{-1}\sum_i\zeta_{ij}^2-\bar\zeta_j^2)\in[1-\delta-\delta^2,\frac32(1+\delta)]\subseteq[\frac12,2]$.
$\mathcal E_2(q)$: $n^{-1}\sum_i(a+w^\top\zeta_i)^2\ge a^2-2\lvert a\rvert\delta\operatorname{sd}+(1-\delta)\operatorname{Var}\ge(1-\delta)a^2+(1-2\delta)\operatorname{Var}\ge\frac12(a^2+\operatorname{Var})$,
with $\operatorname{Var}=\operatorname{Var}(w^\top\zeta)$. $\mathcal E_0$: with $w_j=\beta_j\operatorname{sd}(x_j)$ on $S_0$,
$\sum_i(x_i^\top\beta-\overline{x^\top\beta})^2\le n(1+\delta)\operatorname{Var}(x^\top\beta)\le2(n-1)\operatorname{Var}(x^\top\beta)$
for $n\ge3$. $\square$

**What the design event gives (cited, deterministic on the event).** Let A5 hold at this $n$ for nonempty sets of at
most $q$ candidates, and $s_0\le q$. On $\mathcal E_3(q,t)$, by L-DES (i), (iii), (iv)′, (v):
- $p_{\rm ret}=p\ge2$ and $\operatorname{supp}\theta^*=S_0$; $\frac12\le\hat s_j^2/\operatorname{Var}(x_j)\le2$;
- **(WF)** $\lambda_{\min}(G_T)\ge g_0:=c_\psi/8$ for $1\le\lvert T\rvert\le q$;
- **(DG)** $D_{S\cup J}/D_S\ge[c_D(n+1)]^{\lvert J\rvert}$ for disjoint $S,J$ with $\lvert S\cup J\rvert\le q$,
  $c_D:=g_0/(1+g_0)$;
- **(E), (C)** under A6: $\lVert\mu\rVert^2\le nM_E$ and $\lVert\theta^*\rVert^2\le nM_C$, $M_E:=2\bar\kappa$,
  $M_C:=16\bar\kappa/c_\psi$; so $\rho'\le B:=M_E+M_C$ in (D4).

L-DES §3 is stated for i.i.d. rows $x_i$ with $2\le p\le n^A$ and positive finite variances, and for a deterministic
vector $\beta^*$; no law of the response appears in its statement. It is applied here with $\beta^*:=\beta$ and unit
residual variance, under its stated hypotheses (A5 through $q$ for (iii), (v) and (C); A6 for (E)).

### 1.3 Lemma SC (score sums)

Let A4 and (R2) hold at this $n$ for every $w$ supported on at most $q$ candidates, and assume (R1) and (P0). Let
$\mathsf v$ be a whitened block of dimension $d$ in a set of at most $q$ candidates, and
$$\mathsf W:=n^{-1/2}\sum_{i=1}^n\mathsf v_i\varepsilon_i\in\mathbb R^d,\qquad\mathsf b:=4LK.$$

**(a) Cumulant bound.** For $\lVert\theta\rVert\le\sqrt n/(4\mathsf b)$:
$$\log E\exp(\theta^\top\mathsf W)\le\frac\varkappa2\lVert\theta\rVert^2+\frac{3\mathsf b^3\lVert\theta\rVert^3}{\sqrt n}.$$

*Proof.* Fix a unit $a$ and put $\mathsf u=a^\top\mathsf v=w^\top\zeta$, $\xi=\mathsf u\varepsilon$.
*Mean and variance:* $E\xi=\sum_jw_jE[\zeta_j\varepsilon]=0$ by (P0), and $E\xi^2\le\varkappa$ by (R2), because
$\operatorname{Var}(w^\top\zeta)=1$.
*Exponential moment:* $\lvert\mathsf u\varepsilon\rvert\le\frac K{2L}\mathsf u^2+\frac L{2K}\varepsilon^2$, so
$\lvert\xi\rvert/\mathsf b\le\mathsf u^2/(8L^2)+\varepsilon^2/(8K^2)$ and, by Cauchy–Schwarz and Lemma B(a) (for
$\mathsf u$ with $c=L$, by A4; for $\varepsilon$ with $c=K$, by (R1)),
$Ee^{\lvert\xi\rvert/\mathsf b}\le\{Ee^{\mathsf u^2/(4L^2)}\}^{1/2}\{Ee^{\varepsilon^2/(4K^2)}\}^{1/2}\le\sqrt2$.
*Moments:* $E\lvert\xi\rvert^k\le k!\,\mathsf b^kEe^{\lvert\xi\rvert/\mathsf b}\le2\,k!\,\mathsf b^k$.
*Expansion:* for $\lvert r\rvert\le1/(4\mathsf b)$,
$Ee^{r\xi}\le1+\frac{r^2}2E\xi^2+\sum_{k\ge3}\frac{\lvert r\rvert^kE\lvert\xi\rvert^k}{k!}\le1+\frac{\varkappa r^2}2+\frac{2(\lvert r\rvert\mathsf b)^3}{1-\lvert r\rvert\mathsf b}\le\exp\{\tfrac{\varkappa r^2}2+3\mathsf b^3\lvert r\rvert^3\}$.
*Sum:* the rows are i.i.d. (A9″); take $a=\theta/\lVert\theta\rVert$ and $r=\lVert\theta\rVert/\sqrt n$, so
$E\exp(\theta^\top\mathsf W)=(Ee^{r\xi})^n$. $\square$

For $R_0>0$ write $\varkappa(R_0):=\varkappa+24\mathsf b^3R_0/\sqrt n$.

**(c) Truncated exponential moment.** Let $R_0^2\ge4d$, $R_0\le\sqrt n/(16\mathsf b)$, and $0<\lambda\le1$ with
$\lambda\varkappa(R_0)<1$. Then
$$E\big[e^{\lambda\lVert\mathsf W\rVert^2/2}\mathbf 1\{\lVert\mathsf W\rVert\le R_0\}\big]\le\{1-\lambda\varkappa(R_0)\}^{-d/2}+e^{-2R_0^2}.$$

*Proof.* Let $g\sim N(0,I_d)$ be independent of the data and $R_1:=4R_0$. Since
$e^{\lambda\lVert\mathsf W\rVert^2/2}=E_ge^{\sqrt\lambda g^\top\mathsf W}$, Tonelli gives that the left side equals
$E_g\,E[\mathbf 1\{\lVert\mathsf W\rVert\le R_0\}e^{\sqrt\lambda g^\top\mathsf W}]$.
On $\{\lVert g\rVert\le R_1\}$: drop the indicator and apply (a) with $\theta=\sqrt\lambda g$
($\lVert\theta\rVert\le R_1\le\sqrt n/(4\mathsf b)$). Since $\lambda^{3/2}\le\lambda$,
$Ee^{\sqrt\lambda g^\top\mathsf W}\le\exp\{\tfrac\lambda2\lVert g\rVert^2(\varkappa+6\mathsf b^3\lVert g\rVert/\sqrt n)\}\le\exp\{\tfrac{\lambda\varkappa(R_0)}2\lVert g\rVert^2\}$,
and $E_ge^{\lambda\varkappa(R_0)\lVert g\rVert^2/2}=\{1-\lambda\varkappa(R_0)\}^{-d/2}$.
On $\{\lVert g\rVert>R_1\}$: the integrand is at most $e^{\lVert g\rVert R_0}\le e^{\lVert g\rVert^2/4}$, and
$E_g[e^{\lVert g\rVert^2/4};\lVert g\rVert>R_1]=2^{d/2}P(\chi^2_d>R_1^2/2)\le2^{d/2}\cdot2^de^{-3R_0^2}\le e^{-2R_0^2}$:
the equality is the substitution $g=\sqrt2g'$; the first inequality is Chernoff's bound with
$Ee^{3\chi^2_d/8}=2^d$ and $R_1^2/2=8R_0^2$; the last uses $\frac32d\log2\le R_0^2$. $\square$

**(b) Tail with the leading constant $\varkappa$.** Let $x>0$, $R_0^2:=16\varkappa(2d+x)$ and
$R_0\le\sqrt n/(6\mathsf b^3)$. Then
$$P\big\{\lVert\mathsf W\rVert^2>\varkappa(R_0)\,(d+2\sqrt{dx}+2x)\big\}\le3e^{-x}.$$

*Proof.* *Truncation.* Let $\mathcal N$ be a $\frac12$-net of the unit sphere, $\lvert\mathcal N\rvert\le5^d$, and
$\tau=R_0/2$. For $a\in\mathcal N$, by (a) at $\theta=(\tau/\varkappa)a$ (allowed:
$\tau/\varkappa\le\sqrt n/(4\mathsf b)$),
$P(a^\top\mathsf W>\tau)\le\exp\{-\frac{\tau^2}{2\varkappa}+\frac{3\mathsf b^3\tau^3}{\varkappa^3\sqrt n}\}\le\exp\{-\frac{\tau^2}{4\varkappa}\}$,
because $3\mathsf b^3\tau/(\varkappa^2\sqrt n)\le\frac14$ when $\tau\le\sqrt n/(12\mathsf b^3)$. So
$P(\lVert\mathsf W\rVert>R_0)\le5^de^{-R_0^2/(16\varkappa)}=5^de^{-2d-x}\le e^{-x}$.
*On the truncation event.* $R_0^2\ge4d$ and $R_0\le\sqrt n/(16\mathsf b)$ (as $6\mathsf b^3\ge16\mathsf b$), so (c)
applies. Let $\lambda_{\rm LM}:=\sqrt x/(\sqrt d+2\sqrt x)\in(0,\frac12)$ and
$\lambda:=2\lambda_{\rm LM}/\varkappa(R_0)\in(0,1)$, and $u:=\varkappa(R_0)(d+2\sqrt{dx}+2x)$. By Markov's inequality
and (c),
$P\{\lVert\mathsf W\rVert^2>u,\ \lVert\mathsf W\rVert\le R_0\}\le e^{-\lambda u/2}\big[(1-2\lambda_{\rm LM})^{-d/2}+e^{-2R_0^2}\big]$.
Here $e^{-\lambda u/2}(1-2\lambda_{\rm LM})^{-d/2}=e^{-\lambda_{\rm LM}(d+2\sqrt{dx}+2x)}(1-2\lambda_{\rm LM})^{-d/2}\le e^{-x}$:
indeed, write $\mathsf a=\sqrt d$ and $\mathsf s=\sqrt x$, so that $\lambda_{\rm LM}=\mathsf s/(\mathsf a+2\mathsf s)$ and
$1-2\lambda_{\rm LM}=\mathsf a/(\mathsf a+2\mathsf s)$. For $0<\lambda<\frac12$,
$-\lambda d-\frac d2\log(1-2\lambda)\le d\lambda^2/(1-2\lambda)$ (from $-\log(1-\mathsf u)-\mathsf u\le\mathsf u^2/(2(1-\mathsf u))$ at
$\mathsf u=2\lambda$). At $\lambda=\lambda_{\rm LM}$: $d\lambda^2/(1-2\lambda)=\mathsf a\mathsf s^2/(\mathsf a+2\mathsf s)$ and
$\lambda(2\sqrt{dx}+2x)=2\mathsf s^2(\mathsf a+\mathsf s)/(\mathsf a+2\mathsf s)$, and the difference is $-\mathsf s^2=-x$ (this is the
arithmetic of [P3] `lem:chi`(a)). And
$e^{-2R_0^2}\le e^{-x}$. $\square$

*Remarks.* (1) $d+2\sqrt{dx}+2x\le2d+3x$. (2) $\varkappa<\frac32$ gives $R_0^2\le48(d+x)$ in (b). (3) Without a range
the statement is false (for $d=1$ and normal $\mathsf v,\varepsilon$ the moment generating function of $\mathsf W$ is
infinite beyond $\sqrt n$). (4) Only (R1), (R2), A4, (P0) and the i.i.d. rows are used. The residual may depend on the
candidates. (5) Prover-A's draft states (c) with the fixed radius $R=(\log n)^2$, outer radius $8R$, correction
$48\mathsf b^3R/\sqrt n$ and remainder $e^{-R^2}$; it is the same computation with other numbers, and either form serves in
§2.4 and §3.3.

### 1.4 Lemma PR (sample projections through population-whitened scores)

Let $\delta\le\frac18$ and let $\mathcal E_3$ hold with this $\delta$ at the window $q$. Let
$\mathsf A\subset\mathsf D\subseteq[p]$, $\lvert\mathsf D\rvert\le q$, $J:=\mathsf D\setminus\mathsf A\ne\emptyset$
($\mathsf A=\emptyset$ allowed). Let $\mathsf W_{\mathsf A}$, $\mathsf W_{\mathsf D\mid\mathsf A}$ be the score sums of §1.3 for the
blocks $u_{\mathsf A}$ and $u_{\mathsf D\mid\mathsf A}$ ($\mathsf W_\emptyset:=0$). Then
$$\lVert(P_{\mathsf D}-P_{\mathsf A})e\rVert^2\le(1+5\delta)\big(\lVert\mathsf W_{\mathsf D\mid\mathsf A}\rVert+3\delta\lVert\mathsf W_{\mathsf A}\rVert+2\delta\sqrt n\lvert\bar\varepsilon\rvert\big)^2,\qquad
\lVert P_{\mathsf D}e\rVert^2\le(1+5\delta)\big(\lVert\mathsf W_{\mathsf D}\rVert+\delta\sqrt n\lvert\bar\varepsilon\rvert\big)^2 .$$

*Proof.* Let $\mathsf v=(u_{\mathsf A},u_{\mathsf D\mid\mathsf A})$, a whitened block in $\mathsf D$ of dimension $\lvert\mathsf D\rvert$,
and $\mathsf V$ the $n\times\lvert\mathsf D\rvert$ matrix with rows $\mathsf v_i^\top$. $\mathsf v$ is an invertible linear image of
$\zeta_{\mathsf D}$, so $\operatorname{col}(C\mathsf V)=\operatorname{col}(X_{\mathsf D})$, and its first $\lvert\mathsf A\rvert$
columns span $\operatorname{col}(X_{\mathsf A})$. Since $X=UX_c$ and $U$ is an isometry onto $\mathbf 1^\perp$,
$\lVert P_{\mathsf D}e\rVert^2$ is the squared length of the projection of $C\varepsilon$ onto $\operatorname{col}(C\mathsf V)$. With
$\widehat G=n^{-1}\mathsf V^\top C\mathsf V$ and
$\mathsf s:=n^{-1/2}\mathsf V^\top C\varepsilon=\mathsf W-\sqrt n\,\bar{\mathsf v}\bar\varepsilon$,
$\mathsf W=(\mathsf W_{\mathsf A},\mathsf W_{\mathsf D\mid\mathsf A})$:
$\lVert P_{\mathsf D}e\rVert^2=\mathsf s^\top\widehat G^{-1}\mathsf s$ and
$\lVert P_{\mathsf A}e\rVert^2=\mathsf s_{\mathsf A}^\top\widehat G_{\mathsf A\mathsf A}^{-1}\mathsf s_{\mathsf A}$. The block-inverse
identity gives
$$\lVert(P_{\mathsf D}-P_{\mathsf A})e\rVert^2=\rho^\top\widehat G_{JJ\cdot\mathsf A}^{-1}\rho,\qquad\rho:=\mathsf s_J-\widehat G_{J\mathsf A}\widehat G_{\mathsf A\mathsf A}^{-1}\mathsf s_{\mathsf A} .$$
By Lemma E3(i), $\lVert\widehat G-I\rVert\le2\delta$ and $\lVert\bar{\mathsf v}\rVert\le\delta$. Hence
$\lVert\widehat G_{J\mathsf A}\rVert\le2\delta$, $\widehat G_{\mathsf A\mathsf A}\succeq(1-2\delta)I$, and
$\widehat G_{JJ\cdot\mathsf A}\succeq\lambda_{\min}(\widehat G)I\succeq(1-2\delta)I$ (a Schur complement). So
$\lVert\rho\rVert\le\lVert\mathsf s_J\rVert+\frac{2\delta}{1-2\delta}\lVert\mathsf s_{\mathsf A}\rVert\le\lVert\mathsf W_{\mathsf D\mid\mathsf A}\rVert+3\delta\lVert\mathsf W_{\mathsf A}\rVert+(1+3\delta)\delta\sqrt n\lvert\bar\varepsilon\rvert$,
and $(1-2\delta)^{-1}\le1+5\delta$. The second display is the case $\mathsf A=\emptyset$ with the block $u_{\mathsf D}$. $\square$

The second term of $\rho$ can be nonzero when $\mathsf s_J=0$; this is why $\mathcal E_3$ alone does not give the step.

---

## 2. Part I(i): the fitted density under the size-capped posterior

This section re-runs Lemma X ([X] §§2–7), DIST-1 ([D12] D.2–D.4) and the assembly of Thm D ([D] §6) for $\Pi^w$,
with every noise step replaced. Assumptions: A9″, A10, A3–A6 (candidate form), (R1), (R2). $s_0=0$ is allowed.

### 2.1 Constants

All constants below depend only on $(s,A,c_\psi,\bar\kappa,K,\varkappa)$, and none depends on $c_w$ or $L$.

- $M_E=2\bar\kappa$, $M_C=16\bar\kappa/c_\psi$, $B=M_E+M_C$, $g_0=c_\psi/8$, $c_D=g_0/(1+g_0)$, $\rho_w:=2(M_E+1)/g_0$.
- $\vartheta:=\frac12-A(\varkappa-1)>0$ by (R2); $\lambda:=\frac12\big(\frac{2A}{2A+1}+\frac1\varkappa\big)$;
  $\Gamma:=(4A+2)/\vartheta$; $C_j:=16\varkappa/\vartheta$.
- $C_N:=34+21A$; $C_d:=C_j+2$; $C_P:=C_N(C_d+1)$; $C_x:=C_N(C_d+2)/2$;
  $\Lambda:=\max\{32C_x,8C_P,8B,48/\log2\}$; $C_Q:=C_P+2\sqrt{2C_x\Lambda}+\Lambda$; $\bar b:=0.04(M_E+1)$;
  $C_\beta':=\bar b+1+C_Q+29K^2$; $C_v:=2(C_\beta'+6)$; $C_X:=\max\{4(2C_d+4+C_P+\Lambda),C_v\}$.
- $C_\star:=(C_X^2+K^2+C_X/2)^{1/2}$; $C_5:=16\cdot4^se^{\rho_w}$; $M_{0\star}:=\max\{16,(A+1)s,\log C_5\}$.
- **Theorem constants:** $c_H:=1/(4C_\star^2)$, $M_0:=\max\{1,C_\star^2M_{0\star}\}$.

*Two identities for $\lambda$.* $1-\lambda\varkappa=\vartheta/(2A+1)$ and $\frac\lambda2-A(1-\lambda)=\vartheta/(2\varkappa)$.
(Indeed $1-\lambda\varkappa=\frac12(1-\frac{2A\varkappa}{2A+1})=\frac{1-2A(\varkappa-1)}{2(2A+1)}$, and
$\lambda(A+\frac12)-A=\frac{2A+1}{4\varkappa}-\frac A2=\frac{1-2A(\varkappa-1)}{4\varkappa}$.) So
$\lambda\in(\frac{2A}{2A+1},\frac1\varkappa)$, and this interval is nonempty exactly when $\varkappa<1+\frac1{2A}$. At
$\varkappa=1$: $\lambda=\frac{4A+1}{4A+2}$, $\Gamma=8A+4$, $C_j=32$, the values of [X].

### 2.2 Level, small sequences, and the threshold $n_{\rm I}$

Throughout §2, $t$ is a real number with
$$M_{0\star}\log n\le t\le(\log n)^2 .\tag{2.1}$$
Then $t\ge16$, $\log n\le t$, $s\log n\le t$, $(s_0+1)\log n\le2t$ and $n^{(A+1)s_0}\le e^t$. Define
- $j_1:=\lceil C_jt/\log n\rceil$, $d_t:=s_0+j_1$;
- $\delta_n:=51L^2\sqrt{\{q\log(9p)+(\log n)^2+3\}/n}$ (so $\delta_n(q,t)\le\delta_n$ on (2.1));
- $C_R:=\{48[(c_w+s)(A+2)+1]\}^{1/2}$ and $\bar\varkappa_n:=\varkappa+24\mathsf b^3C_R\log n/\sqrt n$;
- $\varepsilon_1:=44K^2\sqrt{t/n}$; $\varepsilon_2:=\varepsilon_1+1.5\,C_N(q\log n+t)/n$;
  $1+\varepsilon_3:=(n+0.02)/(N(1-\varepsilon_2))$;
- $\Delta_n:=\delta_n(3C_R+3K)\log n$; $\omega_n:=2(2C_R\log n\,\Delta_n+\Delta_n^2)$;
- $\lambda_2:=\lambda(1+\varepsilon_3)(1+5\delta_n)$.

With $p\le n^A$ and $q\le(c_w+s)\log n$, each of $\delta_n\log n$, $(\bar\varkappa_n-\varkappa)\log n$,
$\varepsilon_2$ (at $t=(\log n)^2$), $\varepsilon_3$, $\Delta_n\log n$, $\omega_n$ tends to $0$, at a rate that depends
on the constants of §2.1, on $L$ and on $c_w$. **$n_{\rm I}$** is the least integer such that the following hold.

*For every $n\ge n_{\rm I}$ (these three do not refer to (2.1)):*
- (a) $n\ge\max\{e^8,2s\}$; $c_w\log n\ge s$ (so that $\bar m_n$ of the Setting, hence $\Pi^w$, is defined); $q\ge1$ and
  $s\le q$;
- (b) $\delta_n\le\frac18$, $\delta_nK\le1$, and $640K^4(\log n)^2\le n$;
- (c) $C_R\log n\le\sqrt n/(6\mathsf b^3)$ and $\bar\varkappa_n\le2$.

*For every $n\ge n_{\rm I}$ and every $t$ in (2.1):*
- (d) $\varepsilon_1+6C_Nt/N\le\frac12$; $\varepsilon_2\le\frac12$;
  $\bar b+B+N(1+\varepsilon_1)\le2N$; $t\le8n/\Lambda$; $C_v\sqrt{t/n}\le1$;
- (e) $\lambda_2\le1$, $\lambda_2\bar\varkappa_n\le1-\vartheta/(4A+2)$, and $(1+\varepsilon_3)(\rho_w+\omega_n)\le2\rho_w$;
- (f) $e^s(\Gamma/c_D)^{1/2}\le n^{\vartheta/(4\varkappa)}$ and $n^{\vartheta/(4\varkappa)}\ge2$.

Conditions (a)–(c) are used at every $n\ge n_{\rm I}$ and for every $1\le t\le(\log n)^2$ (Lemma 2.1, and §3 at
$t=\log n$). For $\log n<M_{0\star}$ the interval (2.1) is empty and (d)–(f) impose nothing at that $n$; they are used
only with $t$ in (2.1). Each condition holds for all large $n$ ((e) because $\lambda\le\lambda\varkappa=1-\vartheta/(2A+1)<1$
and $\lambda_2\bar\varkappa_n\to\lambda\varkappa$). $n_{\rm I}$ depends on the constants of §2.1, on $L$ and on $c_w$;
through (a), $n_{\rm I}\ge e^{s/c_w}$. In addition $n\ge n_c$ at $c=c_w+s$ is required (§0.3).

### 2.3 The good event

For $1\le d\le q$ put $x_d:=d(\log p+1)+t$. Let $\mathcal E_t$ be the intersection of:
- **(D)** $\mathcal E_3(q,t)$ of Lemma E3;
- **(N1′)** $\lvert\sum_i\varepsilon_i^2-n\rvert\le\sqrt{640K^4nt}$ and $n\bar\varepsilon^2\le2K^2t$;
- **(S)** $\lVert\mathsf W_T\rVert^2\le\bar\varkappa_n(2d+3x_d)$ for every $T\subseteq[p]$ with $1\le\lvert T\rvert=d\le q$; and
  $\lVert\mathsf W_{S_0\cup J\mid S_0}\rVert^2\le\bar\varkappa_n(2j+3x_j)$ for every $J\subseteq[p]\setminus S_0$ with
  $1\le\lvert J\rvert=j\le\min(\bar m_n,p-s_0)$.

**Lemma 2.1.** For $n\ge\max\{n_{\rm I},n_c\}$ and $1\le t\le(\log n)^2$: $P(\mathcal E_t^c)\le9e^{-t}$. (The lower
end of (2.1) is not used here: conditions (a)–(c) of §2.2 hold at every $n\ge n_{\rm I}$ and do not refer to (2.1). §3
uses this lemma at $t=\log n$.)

*Proof.* (D): Lemma E3, $e^{-t}$ (its hypothesis $\delta_n(q,t)\le\frac18$ is (b)). (N1′): Lemma B(b) for
$\varepsilon$ with $c=K$ and $\tau=\sqrt{640K^4t/n}\le1$, and Lemma B(c) with $\tau=K\sqrt{2t/n}$: $4e^{-t}$.
(S): fix a block of dimension $d\le q$ and apply Lemma SC(b) with $x=x_d$. Its radius has
$R_0^2\le48(d+x_d)\le48[q(A\log n+2)+(\log n)^2]\le C_R^2(\log n)^2$, so its hypothesis is (c), and
$\varkappa(R_0)\le\bar\varkappa_n$. With Remark (1) after Lemma SC the failure probability is at most $3e^{-x_d}$.
There are at most $p^d$ sets of size $d$ in each family, so the union bound gives
$2\sum_{d\ge1}p^d\cdot3e^{-d\log p-d-t}\le\frac6{e-1}e^{-t}\le4e^{-t}$. $\square$

**Lemma 2.2 (consequences).** Let $n\ge\max\{n_{\rm I},n_c\}$ and $t$ in (2.1). On $\mathcal E_t$ the following hold.
Items (E0), (E1′), (N2′), (N3′) and (E5′) need only $1\le t\le(\log n)^2$.
- **(E0)** $p_{\rm ret}=p\ge2$, $S_0\in\Omega^w$, and (WF), (DG), (E), (C) of §1.2 hold;
- **(E1′)** $\lvert\lVert e\rVert^2-N\rvert\le29K^2\sqrt{nt}\le N\varepsilon_1$, and $\bar\varepsilon^2\le2K^2t/n$;
- **(N2′)** $\lVert P_Te\rVert^2\le C_N(\lvert T\rvert\log n+t)$ for every $T$ with $1\le\lvert T\rvert\le q$;
- **(N3′)** $\lvert e^\top(I-M_S)\mu_c\rvert\le\lVert P_{S\cup S_0}e\rVert\sqrt{\mathsf L_S}$ for every $S$ with
  $\lvert S\cup S_0\rvert\le q$;
- **(E2′)** $\frac12\le s_y^2\le2(M_E+1)$; so $y$ is not constant and $0<2b\le\bar b$;
- **(E3′)** $Q_S\ge N(1-\varepsilon_2)>0$ for every $S\supseteq S_0$ with $\lvert S\rvert\le q$; hence
  $\nu/Q_S\le(1+\varepsilon_3)/2$;
- **(E4′)** for $S\in\Omega^w$ with $\lvert S\rvert\le d_t$: $\lVert P_Se\rVert^2\le C_Pt$ and
  $\lvert e^\top(I-M_S)\mu_c\rvert\le\sqrt{2C_xt\,\mathsf L_S}$;
- **(E5′)** for every $J$ as in (S), with $\chi^2_J:=\lVert(P_{S_0\cup J}-P_{S_0})e\rVert^2$:
  $\chi^2_J\le(1+5\delta_n)\lVert\mathsf W_{S_0\cup J\mid S_0}\rVert^2+\omega_n$.

*Proof.* (E0): §1.2 with A5 at the window, and §0.2. (E1′): by (0.1) and (N1′),
$\lvert\lVert e\rVert^2-N\rvert\le25.3K^2\sqrt{nt}+2K^2t+1\le29K^2\sqrt{nt}$ ($t\le\sqrt{nt}$), and $n/N\le1.5$.
(N2′): Lemma PR, (S) and (N1′), with $\delta_n^2\cdot2K^2t\le2t$ by (b) and $\bar\varkappa_n\le2$:
$\lVert P_Te\rVert^2\le1.7\cdot2\{\bar\varkappa_n(2d+3x_d)+2t\}\le3.4\{10d+6Ad\log n+8t\}\le C_N(d\log n+t)$.
(N3′): $\mu_c\in\operatorname{col}(X_{c,S_0})$ and $M_S$ maps into $\operatorname{col}(X_{c,S})$, so
$(I-M_S)\mu_c\in\operatorname{col}(X_{c,S\cup S_0})$ and
$e^\top(I-M_S)\mu_c=(P_{S\cup S_0}e)^\top(I-M_S)\mu_c$; and $\lVert(I-M_S)\mu_c\rVert^2\le\mathsf L_S$ because
$0\preceq I-M_S\preceq I$. (This replaces the Gaussian linear form (N3) of [X].)
(E2′): $Ns_y^2=\lVert\mu\rVert^2+2\mu_c^\top e+\lVert e\rVert^2$, and by (N3′) at $S=\emptyset$ and (N2′),
$2\lvert\mu_c^\top e\rvert\le2\lVert\mu\rVert\sqrt{C_N(s_0\log n+t)}\le2\lVert\mu\rVert\sqrt{2C_Nt}$ (zero if $s_0=0$).
With $2\lVert\mu\rVert\sqrt{2C_Nt}\le\lVert\mu\rVert^2+2C_Nt$: $Ns_y^2\ge N(1-\varepsilon_1-2C_Nt/N)\ge N/2$. With
$2\lVert\mu\rVert\sqrt{2C_Nt}\le\lVert\mu\rVert^2/3+6C_Nt$ and $\lVert\mu\rVert^2/N\le1.5M_E$:
$s_y^2\le2M_E+1+\varepsilon_1+6C_Nt/N\le2M_E+2$. Both by (d).
(E3′): by (D1), $Q_S\ge\lVert(I-P_S)y_c\rVert^2=\lVert e\rVert^2-\lVert P_Se\rVert^2\ge N(1-\varepsilon_1)-C_N(q\log n+t)\ge N(1-\varepsilon_2)$.
(E4′): $\lvert S\rvert\log n\le(s_0+1)\log n+C_jt\le C_dt$ and $\lvert S\cup S_0\rvert\log n\le(C_d+1)t$, with
$\lvert S\cup S_0\rvert\le\bar m_n+s_0\le q$; apply (N2′) and (N3′).
(E5′): Lemma PR with $(\mathsf A,\mathsf D)=(S_0,S_0\cup J)$. By (S), $\lVert\mathsf W_{S_0\cup J\mid S_0}\rVert\le C_R\log n$ and
$\lVert\mathsf W_{S_0}\rVert\le C_R\log n$ (both squared radii are at most
$2(2q+3q(A\log n+1)+3(\log n)^2)\le C_R^2(\log n)^2$); by (N1′), $2\delta_n\sqrt n\lvert\bar\varepsilon\rvert\le2\delta_nK\sqrt{2t}\le3\delta_nK\log n$.
So the additive term of Lemma PR is at most $\Delta_n$, and
$(1+5\delta_n)(\lVert\mathsf W\rVert+\Delta_n)^2\le(1+5\delta_n)\lVert\mathsf W\rVert^2+2(2C_R\log n\,\Delta_n+\Delta_n^2)$. $\square$

### 2.4 Sizes in $(d_t,\bar m_n]$: a fractional moment without Gaussianity

For $J\subseteq[p]\setminus S_0$ with $1\le\lvert J\rvert=j\le\min(\bar m_n,p-s_0)$ put $S_J:=S_0\cup J$,
$\mathrm{BF}_J:=\ell(S_J)/\ell(S_0)$, and $\mathsf W_J:=\mathsf W_{S_J\mid S_0}\in\mathbb R^j$.

**Step 1 (pointwise, on $\mathcal E_t$).** By §0.2,
$\mathrm{BF}_J=\frac{w(s_0+j)}{w(s_0)}(D_{S_0}/D_{S_J})^{1/2}\{(2b+Q_{S_0})/(2b+Q_{S_J})\}^\nu$. Since
$Q_{S_0}\ge Q_{S_J}>0$ ((D1), (E3′)) and $b>0$, the last ratio is at most $Q_{S_0}/Q_{S_J}$; with
$(1+\xi)^\nu\le e^{\nu\xi}$,
$$\mathrm{BF}_J\le\frac{w(s_0+j)}{w(s_0)}\Big(\frac{D_{S_0}}{D_{S_J}}\Big)^{1/2}\exp\Big\{\frac{\nu}{Q_{S_J}}(Q_{S_0}-Q_{S_J})\Big\}.$$
By (DG), $(D_{S_0}/D_{S_J})^{1/2}\le[c_D(n+1)]^{-j/2}$. By (D10) with $g=g_0$ (WF) and (E2′),
$Q_{S_0}-Q_{S_J}\le\chi^2_J+\frac{n}{(n+1)^2g_0}\cdot2N(M_E+1)\le\chi^2_J+\rho_w$. By (E3′) and (E5′),
$$\mathrm{BF}_J\le\frac{w(s_0+j)}{w(s_0)}[c_D(n+1)]^{-j/2}\exp\Big\{\frac{1+\varepsilon_3}2(\rho_w+\omega_n)\Big\}\exp\Big\{\frac{(1+\varepsilon_3)(1+5\delta_n)}2\lVert\mathsf W_J\rVert^2\Big\}.$$
(Lemma V(a) of [X] is not needed: the weak floor on $S_0$ gives the constant $\rho_w$ directly.)

**Step 2 ($\lambda$-th moment).** On $\mathcal E_t$, $\lVert\mathsf W_J\rVert\le R_{0,j}:=\{\bar\varkappa_n(2j+3x_j)\}^{1/2}\le C_R\log n$.
Lemma SC(c) applies with radius $R_{0,j}$ and power $\lambda_2$: $R_{0,j}^2\ge4j$; $R_{0,j}\le\sqrt n/(16\mathsf b)$ by
(c); $\varkappa(R_{0,j})\le\bar\varkappa_n$; and $\lambda_2\le1$, $\lambda_2\bar\varkappa_n\le1-\vartheta/(4A+2)$ by (e).
With $\lambda\le1$, (e) and $1-\lambda_2\bar\varkappa_n\ge1/\Gamma$:
$$E\big[\mathbf 1_{\mathcal E_t}\mathrm{BF}_J^\lambda\big]\le\Big[\frac{w(s_0+j)}{w(s_0)}\Big]^\lambda[c_D(n+1)]^{-\lambda j/2}e^{\rho_w}\big(\Gamma^{j/2}+1\big)
\le2e^{\rho_w}\Big[\frac{w(s_0+j)}{w(s_0)}\Big]^\lambda c_D^{-j/2}n^{-\lambda j/2}\Gamma^{j/2}.$$
The expectation is over the joint law of the i.i.d. rows. Nothing is conditioned on, and the design-dependent
factors were bounded pointwise first.

**Step 3 (sum over $\lvert J\rvert=j$).** By (D3) and $p\le n^A$,
$\binom{p-s_0}j[\frac{w(s_0+j)}{w(s_0)}]^\lambda=[\binom{p-s_0}j\frac{w(s_0+j)}{w(s_0)}]^\lambda\binom{p-s_0}j^{1-\lambda}\le2(j+1)^{s_0}n^{Aj(1-\lambda)}$.
Hence, with the second identity of §2.1,
$$T_j:=\sum_{\lvert J\rvert=j}E\big[\mathbf 1_{\mathcal E_t}\mathrm{BF}_J^\lambda\big]\le4e^{\rho_w}(j+1)^{s_0}\tilde q^{\,j},\qquad
\tilde q:=(\Gamma/c_D)^{1/2}n^{A(1-\lambda)-\lambda/2}=(\Gamma/c_D)^{1/2}n^{-\vartheta/(2\varkappa)} .$$
By (f), $e^{s_0}\tilde q\le n^{-\vartheta/(4\varkappa)}\le\frac12$. For $j=j_1+1+i$ with $i\ge0$:
$(j+1)^{s_0}\le\{(j_1+2)(1+i)\}^{s_0}\le e^{s_0(j_1+1)}e^{s_0i}$, so
$(j+1)^{s_0}\tilde q^{\,j}\le(e^{s_0}\tilde q)^{j_1+1}(e^{s_0}\tilde q)^i$. Summing over $i$ with $e^{s_0}\tilde q\le\frac12$,
$$\sum_{j>j_1}(j+1)^{s_0}\tilde q^{\,j}\le2(e^{s_0}\tilde q)^{j_1+1}\le2n^{-\vartheta(j_1+1)/(4\varkappa)}\le2e^{-4t},$$
because $j_1+1\ge C_jt/\log n$ and $C_j\vartheta/(4\varkappa)=4$.

**Step 4 (non-supersets through $S\cup S_0$; deterministic).** Let $S\in\Omega^w$ with
$d_t<\lvert S\rvert$ and $S\not\supseteq S_0$, $J'=S\setminus S_0$, $S'=S\cup S_0=S_{J'}$. Then
$j_1<\lvert J'\rvert\le\min(\bar m_n,p-s_0)$ and, by (D11),
$\ell(S)/\ell(S')\le(2p)^{s_0}(n+1)^{s_0/2}$. Each $S'$ arises from fewer than $2^{s_0}$ such $S$. With (0.2), for
every data set in the domain,
$$\pi^w(\lvert S\rvert>d_t)\le A_nV,\qquad V:=\sum_{J:\ j_1<\lvert J\rvert\le\min(\bar m_n,p-s_0)}\mathrm{BF}_J,\qquad
A_n:=1+2^{s_0}(2p)^{s_0}(n+1)^{s_0/2}\le2\cdot4^{s_0}e^t .$$
(If $d_t\ge\bar m_n$ the left side is $0$.)

**Step 5 (Markov at power $\lambda$).** Let $\mathcal F_2:=\{A_nV\le e^{-t}\}$. By $(\sum a_i)^\lambda\le\sum a_i^\lambda$,
$$P(\mathcal E_t\cap\mathcal F_2^c)\le e^{\lambda t}A_n^\lambda\sum_{j>j_1}T_j\le e^t\cdot2\cdot4^{s_0}e^t\cdot4e^{\rho_w}\cdot2e^{-4t}\le C_5e^{-2t}\le e^{-t}.$$

So on $\mathcal E_t\cap\mathcal F_2$: $\pi^w(\lvert S\rvert>d_t)\le e^{-t}$.

### 2.5 Small far models (deterministic on $\mathcal E_t$; [X] §5)

$\mathrm{Far}:=\{S\in\Omega^w:\lvert S\rvert\le d_t,\ \mathsf L_S>\Lambda t\}$; write $\mathsf L_S=\lambda_St$. On
$\mathcal E_t$: by (E4′) and $M_S\preceq P_S$,
$Q_S=\mathsf L_S+2e^\top(I-M_S)\mu_c+e^\top(I-M_S)e\ge\mathsf L_S-2\sqrt{2C_xt\mathsf L_S}+\lVert e\rVert^2-C_Pt$; by
(D4) and (C), $Q_{S_0}\le\lVert e\rVert^2+B$. So
$Q_S-Q_{S_0}\ge t[\lambda_S-2\sqrt{2C_x\lambda_S}-C_P-B]\ge t\lambda_S/4\ge\Lambda t/4$. By (E1′), (E2′) and (d),
$2b+Q_{S_0}\le2N$, and with $\log(1+u)\ge(\log2)\min(u,1)$, $\nu\ge n/2$:
$\nu\log\big(1+\frac{Q_S-Q_{S_0}}{2b+Q_{S_0}}\big)\ge\min\{\tfrac n2\log2,\ (\log2)\Lambda t/16\}\ge3t$. With (0.2),
(D2), (D3):
$$\pi^w(\mathrm{Far})\le2(2p)^{s_0}(n+1)^{s_0/2}e^{-3t}\le2^{s_0+1}e^{-2t}\le e^{-t}.$$

### 2.6 Good models (deterministic on $\mathcal E_t$, plus conditional laws of draws; [X] §6)

$\mathrm{Good}:=\{S\in\Omega^w:\lvert S\rvert\le d_t,\ \mathsf L_S\le\Lambda t\}$. On $\mathcal E_t$, for every good $S$:
- *Centre.* $\lVert M_Sy_c-\mu_c\rVert^2\le2\lVert P_Se\rVert^2+2\mathsf L_S\le2(C_P+\Lambda)t$.
- *Scale.* $\lvert Q_S-\lVert e\rVert^2\rvert\le\lVert P_Se\rVert^2+2\lvert e^\top(I-M_S)\mu_c\rvert+\mathsf L_S\le C_Qt$. With
  $\beta_S:=b+Q_S/2$, (E1′), (E2′): $\lvert2\beta_S/n-1\rvert\le[\bar b+1+C_Qt+29K^2\sqrt{nt}]/n\le C_\beta'\sqrt{t/n}$.
- *$v$.* By (D9), $\mathsf G:=\beta_S/v\sim\mathrm{Gamma}(\nu,1)$ given $(S,y)$, and by its two tail bounds, with
  conditional probability at least $1-2e^{-t}$: $\lvert\mathsf G-\nu\rvert\le\sqrt{2\nu t}+t$, hence (as $2\nu=n+0.02$ and
  $t\le n$) $\lvert2\mathsf G-n\rvert\le0.02+2\sqrt{(n+0.02)t}+2t\le6\sqrt{nt}$. Then
  $v=\frac{2\beta_S/n}{2\mathsf G/n}=\frac{1+\mathsf a}{1+\mathsf g}$ with $\lvert\mathsf a\rvert\le C_\beta'\sqrt{t/n}$ and
  $\lvert\mathsf g\rvert\le6\sqrt{t/n}\le\frac12$ (by (d)), so
  $\lvert v-1\rvert\le2(\lvert\mathsf a\rvert+\lvert\mathsf g\rvert)\le C_v\sqrt{t/n}$ and $v\le2$.
- *$\theta$.* By (D9) and its chi-square bound, with conditional probability at least $1-e^{-t}$,
  $\lVert X_{c,S}(\theta-\hat\theta_S)\rVert^2/v\le2\lvert S\rvert\log2+4t\le(2C_d+4)t$.

So, with $\hat\mu=X_S\theta$ and $\mathrm{Bad}_X:=\{\lVert\hat\mu-\mu\rVert^2>C_Xt\}\cup\{\lvert v-1\rvert>C_X\sqrt{t/n}\}\cup\{\lvert S\rvert>d_t\}$:
$\sup_{S\in\mathrm{Good}}\Pi^w(\lVert\hat\mu-\mu\rVert^2>C_Xt\ \text{or}\ \lvert v-1\rvert>C_X\sqrt{t/n}\mid S,y)\le3e^{-t}$.

### 2.7 Proposition X$^w$ (the in-sample core for $\Pi^w$)

*For $n\ge\max\{n_{\rm I},n_c\}$ and $t$ in (2.1): on $\mathcal E_t\cap\mathcal F_2$ the posterior is defined and
$\Pi^w(\mathrm{Bad}_X\mid D_n)\le5e^{-t}$; and $P\{(\mathcal E_t\cap\mathcal F_2)^c\}\le10e^{-t}$.*

*Proof.* Every $S\in\Omega^w$ has $\lvert S\rvert>d_t$, or is far, or is good; add §2.4, §2.5, §2.6, and Lemma 2.1 with
Step 5. $\square$

No model above $\bar m_n$ is present, so the identity $E[m_b(S)/f_0]=1$ of [X] §4 (use U3) is not needed. This is the
only reason the result is about $\Pi^w$ and not about $\Pi$.

### 2.8 From the sample to the Hellinger distance, and the proof of Part I(i)

**The window inequality (Prover-A's (5)).** For a draw $(S,\theta,v)$ with $S\in\Omega^w$, let $\Delta(x)$ be the
difference between the fitted mean (with its plug-in intercept) and the target mean $x^\top\beta$, in the reduced
units. $\Delta$ is affine in $x$ and its slope vector is supported on $S\cup S_0$, a set of at most $q$ candidates
(§0.3); write $\Delta(x)=a'+w^\top\zeta$. On $\mathcal E_3(q,t)\subseteq\mathcal E_2(q)$ (Lemma E3(ii)), for $x$ drawn
from $P_{x_{\mathcal C}}$ independently of the data,
$$E_x\Delta(x)^2=a'^2+\operatorname{Var}(w^\top\zeta)\le2\,n^{-1}\sum_i\Delta(x_i)^2 .$$
With (D8) and (E1′), for a draw outside $\mathrm{Bad}_X$ on $\mathcal E_t$:
$$d_H^2(f,f_0)\le(v-1)^2+\tfrac14E_x\Delta(x)^2\le(v-1)^2+\frac{\bar\varepsilon^2+\lVert\hat\mu-\mu\rVert^2/n}2\le C_X^2\frac tn+\frac{2K^2t/n+C_Xt/n}2=C_\star^2\frac tn.$$
So on $\mathcal E_t$: $\{d_H(f,f_0)>C_\star\sqrt{t/n}\}\subseteq\mathrm{Bad}_X$.

This replaces Lemma T of [D12] D.1. Lemma T is needed for $\Pi$, whose draws are not confined to the window; for
$\Pi^w$ the design event already compares the population and the sample second moments of every function that
occurs. (Lemma T would also work here, at the cost of one more event and one more constant.)

**Proof of Part I(i).** Fix $M\ge M_0$ and let
$$n\ge n_0(M):=\max\{n_{\rm I},\ n_{c_w+s},\ \lceil e^{M/C_\star^2}\rceil,\ \lceil10^{1/(3c_H)}\rceil\}.$$
Put $t:=M\log n/C_\star^2$. Then $t\ge M_{0\star}\log n$ and $t\le(\log n)^2$, so (2.1) holds, and
$C_\star\sqrt{t/n}=\epsilon_n$. On $\mathcal E_t\cap\mathcal F_2$ the data set is in the proof domain (E0, E2′), so the
failure convention is not invoked, and by Proposition X$^w$
$$\Pi^w\{d_H(f,f_0)>\epsilon_n\mid D_n^{\mathcal C}\}\le\Pi^w(\mathrm{Bad}_X\mid D_n)\le5e^{-t}=5n^{-4c_HM}\le n^{-c_HM}.$$
The complement has probability at most $10e^{-t}=10n^{-4c_HM}\le n^{-c_HM}$, since $n^{3c_HM}\ge10$. By §0.1 the same
holds in the original units. $c_H$ and $M_0$ depend only on $(s,A,c_\psi,\bar\kappa,K,\varkappa)$; $n_0(M)$ depends in
addition on $L$, on $c_w$ and on the onset $n_c$ at $c=c_w+s$; through condition (a), $n_0(M)\ge e^{s/c_w}$. $\blacksquare$

---

## 3. Part I(ii): selection under the size-capped posterior

This section re-runs T03♯ ([T03R] §6 with [P3] §§4–7) and the assembly of Thm S ([S] Steps 0–4, with L-FLOOR) for
$\pi^w$. Assumptions: those of §2, $1\le s_0\le s$, and A7′$^\varkappa$(a) for the candidate problem; A7′(b) for (b).
The size tail above the cutoff ([T03R] T02(i♯), use U3) is not needed, because $\Omega^w$ has no such model. L-RAND is
not used: nothing is conditioned on the design.

### 3.1 Constants and notation

- $\vartheta=\frac12-A(\varkappa-1)$; $j_*:=j_0^\varkappa=\lceil(A+\frac12)s_0/\vartheta\rceil+1$ (the integer of L-31,
  since $(2A+1)s_0/\{1-2A(\varkappa-1)\}=(A+\frac12)s_0/\vartheta$).
- $C_A:=8+3A$, $\tau_j:=C_Aj\log n$; $C_*:=C_*(s_0,A,j_*)=2s_0+3[Aj_*+s_0+\log(j_*+1)+1]$.
- $c_0^\varkappa(s_0,A):=\max\{4\varkappa C_*,\ 32[s_0(A+1)+2]\}$, so
  $C_{\rm sel}(s,A,\varkappa)=4\{\max_{1\le s_0\le s}c_0^\varkappa(s_0,A)\}^{1/2}$, as in the signed §5.3. Fix
  $C_\beta>C_{\rm sel}(s,A,\varkappa)$ and put $c:=C_\beta^2/16$ and
  $c':=\frac12(c+\max_{s_0\le s}c_0^\varkappa(s_0,A))$. Then $c>c'>c_0^\varkappa(s_0,A)$ for every $s_0\le s$.
- $\varphi_0:=\varphi/2$; $\eta_n:=1/((n+1)N\varphi_0^2)$; $\rho_n:=8(M_E+1)/(N\varphi_0^2)$.
- $J_n=\{j\in S_0:\varphi b^{\mathcal C}_j\ge C_\beta\sqrt{\log(p\sqrt n)/n}\}$;
  $J^{\rm samp}_n:=\{j\in S_0:\theta^{*2}_j\ge c\log n/(n\varphi_0^2)\}$.
- For a model $S$: $J(S)=S_0\setminus S$, $J'(S)=S\setminus S_0$, $S'=S\cup S_0$; $S$ is *underfitting* if
  $J(S)\ne\emptyset$. $V_S:=\lVert(P_{S'}-P_S)y_c\rVert^2$, $N_S:=\lVert(P_{S'}-P_S)e\rVert^2$,
  $\Delta_S:=\lVert(I-P_S)\mu_c\rVert^2$. For $J\subseteq[p]\setminus S_0$: $S_J$, $\mathrm{BF}_J$, $\chi^2_J$,
  $\mathsf W_J$ as in §2.4; $\Xi_j:=\sum_{\lvert J\rvert=j}\mathrm{BF}_J$; $\bar\jmath:=\min(\bar m_n,p-s_0)$.
- $K_{s_0,j_1}:=\sum_{i\ge0}(j_1+2+i)^{s_0}2^{-i}$.

The level is $t=\log n$. $\delta_n$, $C_R$, $\bar\varkappa_n$ are those of §2.2 (they dominate the sequences at
$t=\log n$). Further sequences (each tends to $0$, except $\upsilon_n$, which tends to $1$):
- $\tilde\delta_n:=44K^2\sqrt{\log n/n}+1.5\,C_N(q+1)\log n/n$;
  $\delta''_n:=44K^2\sqrt{\log n/n}+(12b_0+8)(M_E+1)/N$;
- $\upsilon_n:=\{1+(0.02n+1)/(n^2-1)\}/(1-\tilde\delta_n)$;
- $\Delta_n^{\rm s}:=\delta_n\{3\sqrt{2C_Aq\log n}+3K\sqrt{\log n}\}$;
  $\omega_n^{\rm s}:=2(2\sqrt{2C_A\log n}\,\Delta_n^{\rm s}+(\Delta_n^{\rm s})^2)$;
- $1+\varepsilon'_n:=\upsilon_n(1+5\delta_n)$;
  $\varepsilon^\flat_n:=\varepsilon'_n\bar\varkappa_nC_A\log n/2+\upsilon_n\omega^{\rm s}_n/2$;
- $1+\iota_n:=(1+5\delta_n)(\bar\varkappa_n/\varkappa)\{1+\Delta^{\rm s}_n/\sqrt{C_*\log n}\}^2$.

Indeed $\delta_n$ is of order $\log n/\sqrt n$ and $q$ of order $\log n$, so $\Delta^{\rm s}_n$ is of order
$(\log n)^2/\sqrt n$, and $\tilde\delta_n\log n$, $\delta_n\log n$, $\omega^{\rm s}_n$, $\varepsilon^\flat_n$, $\iota_n$,
$(\bar\varkappa_n/\varkappa-1)\log n$ all tend to $0$.

**The power.** $\lambda_n:=(1-1/\log n)/\bar\varkappa_n$, and
$$\mathfrak q_n:=2^{-\lambda_n}p^{1-\lambda_n}[c_D(n+1)]^{-\lambda_n/2}e^{\lambda_n\varepsilon^\flat_n}(\log n)^{1/2}.$$

**Threshold.** $n_{\rm II}$ is the least integer such that, for every $1\le s_0\le s$ (with $j_*=j_*(s_0)$,
$C_*=C_*(s_0)$, $\iota_n=\iota_n(s_0)$) and for all $n\ge n_{\rm II}$: $n\ge n_{\rm I}$ (so conditions (a)–(c) of §2.2 hold
at $n$; (d)–(f) are not used in §3); $s+j_*\le q$ and $(Aj_*+j_*+2s+2)\log n\le(\log n)^2$; $\tilde\delta_n\le\frac12$,
$\delta''_n\le1$, $N\varphi_0^2\ge1$, $\rho_n\le1$, $n\ge5$, $n/5\ge(c'/32)\log n$; $(\bar\varkappa_n/\varkappa-1)\log n\le1$,
$\log n\ge2$, $\lambda_n\ge\frac12$, $\varepsilon^\flat_n\le0.1$;
$\max_{1\le s_0\le s}\{(1+\iota_n(s_0))\,4\varkappa\,C_*(s_0)\}\le c'$ and $(1-\frac1n)c\ge c'$;
$C_{\mathfrak q}n^{-\vartheta}(\log n)^{\varkappa/2}\le\frac14$ and
$2^{1.5s}C_{\mathfrak q}^{\,j_*+1}(\log n)^{\varkappa j_*/2}n^{-\vartheta}\le1$, with
$C_{\mathfrak q}:=c_D^{-1/2}e^{4A\varkappa+1}$. It depends on $(s,A,L,c_\psi,\bar\kappa,K,\varkappa,\varphi,C_\beta)$ and on
$c_w$; through $n_{\rm I}$, $n_{\rm II}\ge e^{s/c_w}$.

### 3.2 The good event

Let $x_G:=j_*\log p+s_0\log2+\log(j_*+1)+\log n$. $\mathcal G_n$ is the intersection of
- (D), (N1′), (S) of §2.3 at $t=\log n$; and
- **(G4′)** $\lVert\mathsf W_{S'\mid S}\rVert^2\le\bar\varkappa_n(2s_0+3x_G)$ for every underfitting $S\subseteq[p]$ with
  $\lvert J'(S)\rvert\le j_*$.

**Lemma 3.1.** For $n\ge\max\{n_{\rm II},n_c\}$: $P(\mathcal G_n^c)\le12/n$. On $\mathcal G_n$:
- **(S1)** $p_{\rm ret}=p$, $S_0\in\Omega^w$, (WF), (DG), (E) hold; $\theta^{*2}_j\ge(b^{\mathcal C}_j)^2/2$ for all
  $j$; and **(F$_\lambda$)** $\lambda_{\min}(G_{S_0\cup J})\ge N\varphi_0^2$ for every $J\subseteq[p]\setminus S_0$ with
  $\lvert J\rvert\le j_*$; the same floor holds for every nonempty subset of such a union;
- **(S2)** $\lvert\lVert e\rVert^2-N\rvert\le29K^2\sqrt{n\log n}$; $\lVert P_Te\rVert^2\le C_N(\lvert T\rvert+1)\log n$ for
  $1\le\lvert T\rvert\le q$; $\lVert y_c\rVert^2\le4n(M_E+1)$ and $b\le6b_0(M_E+1)$;
- **(S3)** $Q_S\ge N(1-\tilde\delta_n)$ for every $S\supseteq S_0$ with $\lvert S\rvert\le q$; and $s_y^2\ge\frac12$, so
  the response is not constant and $b>0$;
- **(S4)** for $1\le\lvert J\rvert=j\le\bar\jmath$: $\lVert\mathsf W_J\rVert^2\le\bar\varkappa_n\tau_j$ and
  $\chi^2_J\le(1+5\delta_n)\lVert\mathsf W_J\rVert^2+j\,\omega^{\rm s}_n$;
- **(S5)** $N_S\le\varkappa(1+\iota_n)C_*\log n$ for every underfitting $S$ with $\lvert J'(S)\rvert\le j_*$;
- **(S6)** $J_n\subseteq J^{\rm samp}_n$; and $J_n=S_0$ if A7′(b) holds at $n$.

*Proof.* *Probability.* Lemma 2.1 at $t=\log n$ gives $9/n$ (conditions (a)–(c) hold at every $n\ge n_{\rm I}$). (G4′):
$S'=S\sqcup J(S)$ has $\lvert S'\rvert\le s_0+j_*\le q$, and $u_{S'\mid S}$ is a whitened block of dimension
$\lvert J(S)\rvert\le s_0$. Lemma SC(b) with $x=x_G$ (its radius satisfies $R_0^2\le48(s_0+x_G)\le C_R^2(\log n)^2$) and
Remark (1) give failure probability at most $3e^{-x_G}$ for each $S$. An underfitting $S$ with
$\lvert J'(S)\rvert\le j_*$ is determined by $J'(S)$ (at most $(j_*+1)p^{j_*}$ choices) and $J(S)$ (fewer than $2^{s_0}$),
so the union bound gives $3/n$.

*(S1).* §1.2 with A5 at the window, and §0.2. $\theta^*_j=\hat s_j\beta_j$ and $\hat s_j^2\ge\operatorname{Var}(x_j)/2$
give $\theta^{*2}_j\ge(b^{\mathcal C}_j)^2/2$.
*(F$_\lambda$), written out (the computation of L-FLOOR Step 3, with $j_0^\varkappa$ in place of $j_0$).* Let
$J\subseteq[p]\setminus S_0$ with $\lvert J\rvert\le j_*$ and $T=S_0\cup J$; $T\ne\emptyset$ because $s_0\ge1$, and
$\lvert T\rvert\le s+j_*\le q$ by the choice of $n_{\rm II}$. The standardised column is
$X_j=C x^r_j/\hat s_j$, and $x_{ij}-\bar x_j=\operatorname{sd}(x_j)(\zeta_{ij}-\bar\zeta_j)$. So for $c\in\mathbb R^T$, with
$w_j:=c_j\operatorname{sd}(x_j)/\hat s_j$ (supported on $T$),
$$c^\top G_Tc=\Big\lVert\sum_{j\in T}c_jX_j\Big\rVert^2=\sum_i(w^\top\zeta_i-w^\top\bar\zeta)^2=n\Big[n^{-1}\sum_i(w^\top\zeta_i)^2-(w^\top\bar\zeta)^2\Big]\ge n(1-\delta_n-\delta_n^2)\operatorname{Var}(w^\top\zeta)$$
by Lemma E3. Now $1-\delta_n-\delta_n^2\ge\frac34$; $\operatorname{Var}(w^\top\zeta)=w^\top\operatorname{Corr}(x_T)w\ge\varphi^2\lVert w\rVert^2$
by A7′$^\varkappa$(a) (the set $J$ has at most $j_0^\varkappa$ elements outside $S_0$); and
$\lVert w\rVert^2\ge\frac12\lVert c\rVert^2$ because $\hat s_j^2\le2\operatorname{Var}(x_j)$. Hence
$c^\top G_Tc\ge\frac{3n}8\varphi^2\lVert c\rVert^2\ge N\frac{\varphi^2}4\lVert c\rVert^2=N\varphi_0^2\lVert c\rVert^2$. For a nonempty
$T'\subseteq T$, $G_{T'}$ is a principal submatrix of $G_T$, so $\lambda_{\min}(G_{T'})\ge\lambda_{\min}(G_T)$.
(Prover-A's form of the same step: $c^\top G_Tc=n\min_an^{-1}\sum_i(a+w^\top\zeta_i)^2\ge\frac n2\operatorname{Var}(w^\top\zeta)$ by
$\mathcal E_2(q)$, which gives $\frac n4\varphi^2\lVert c\rVert^2\ge N\varphi_0^2\lVert c\rVert^2$.)

*(S2).* Lemma 2.2 (E1′), (N2′) at $t=\log n$. Then
$\lVert y_c\rVert^2\le2\lVert\mu\rVert^2+2\lVert e\rVert^2\le2nM_E+2N(1+\tilde\delta_n)\le4n(M_E+1)$ and
$b=b_0\lVert y_c\rVert^2/N\le6b_0(M_E+1)$.
*(S3).* By (D1) and (0.1), for $S\supseteq S_0$:
$Q_S\ge\lVert(I-P_S)y_c\rVert^2=\lVert e\rVert^2-\lVert P_Se\rVert^2\ge N-29K^2\sqrt{n\log n}-C_N(q+1)\log n\ge N(1-\tilde\delta_n)$.
By (D1), $t_{S_0}\ge0$, so $\lVert y_c\rVert^2\ge Q_{S_0}\ge N(1-\tilde\delta_n)\ge N/2$. Hence $s_y^2\ge\frac12$, the response
is not constant, and $b=b_0s_y^2>0$.
*(S4).* $2j+3x_j=5j+3j\log p+3\log n\le C_Aj\log n$. Lemma PR with $(\mathsf A,\mathsf D)=(S_0,S_J)$; by (S),
$\lVert\mathsf W_{S_0}\rVert^2\le\bar\varkappa_nC_As_0\log n\le2C_Aq\log n$, and
$2\delta_n\sqrt n\lvert\bar\varepsilon\rvert\le2\delta_nK\sqrt{2\log n}$. So the additive term is at most
$\Delta^{\rm s}_n$, and
$(1+5\delta_n)(\lVert\mathsf W_J\rVert+\Delta^{\rm s}_n)^2\le(1+5\delta_n)\lVert\mathsf W_J\rVert^2+2(2\sqrt{2C_Aj\log n}\,\Delta^{\rm s}_n+(\Delta^{\rm s}_n)^2)$.
*(S5).* Since $\log p\le A\log n$ and $1,\log2\le\log n$:
$x_G=j_*\log p+s_0\log2+\log(j_*+1)+\log n\le\{Aj_*+s_0+\log(j_*+1)+1\}\log n$, so
$2s_0+3x_G\le\{2s_0+3[Aj_*+s_0+\log(j_*+1)+1]\}\log n=C_*\log n$. Lemma PR with $(\mathsf A,\mathsf D)=(S,S')$:
$\lVert\mathsf W_S\rVert^2\le2C_Aq\log n$ by (S) (if $S\ne\emptyset$), so by (G4′)
$N_S\le(1+5\delta_n)(\sqrt{\bar\varkappa_nC_*\log n}+\Delta^{\rm s}_n)^2\le\varkappa(1+\iota_n)C_*\log n$.
*(S6), written out (the computation of L-FLOOR Step 5).* Let $j\in J_n$, that is
$\varphi^2(b^{\mathcal C}_j)^2\ge C_\beta^2\log(p\sqrt n)/n$. Three facts: $\theta^{*2}_j\ge(b^{\mathcal C}_j)^2/2$ (S1);
$\varphi_0^2=\varphi^2/4$; and $\log(p\sqrt n)\ge\frac12\log n$. So
$$\theta^{*2}_j\,\frac{n\varphi_0^2}{\log n}\ge\frac{(b^{\mathcal C}_j)^2}2\cdot\frac{\varphi^2}4\cdot\frac n{\log n}\ge\frac{C_\beta^2}8\cdot\frac{\log(p\sqrt n)}{\log n}\ge\frac{C_\beta^2}{16}=c,$$
that is $j\in J^{\rm samp}_n$. If A7′(b) holds at $n$, then $\varphi b^{\mathcal C}_j\ge\varphi b_{\min}\ge C_\beta\sqrt{\log(p\sqrt n)/n}$
for every $j\in S_0$, so $J_n=S_0$. $\square$

### 3.3 Supersets

**Lemma 3.2 (one superset; [P3] `lem:onesup`, [T03R] (C4)).** On $\mathcal G_n$, $n\ge\max\{n_{\rm II},n_c\}$, for
$1\le\lvert J\rvert=j\le\bar\jmath$:
$$\mathrm{BF}_J\le a_j\,e^{\lVert\mathsf W_J\rVert^2/2}\,\mathbf 1\{\lVert\mathsf W_J\rVert^2\le\bar\varkappa_n\tau_j\},\qquad
a_j:=\frac{w(s_0+j)}{w(s_0)}[c_D(n+1)]^{-j/2}e^{\rho_n+j\varepsilon^\flat_n}.$$

*Proof.* Exactly, $\mathrm{BF}_J=\frac{w(s_0+j)}{w(s_0)}(D_{S_0}/D_{S_J})^{1/2}\big(1+\frac{t_{S_J}-t_{S_0}}{2b+Q_{S_J}}\big)^\nu$.
The determinant factor is at most $[c_D(n+1)]^{-j/2}$ (DG). By (D10) with $g=N\varphi_0^2$ (F$_\lambda$ at
$J=\emptyset$), $t_{S_J}-t_{S_0}\le\frac n{n+1}[\chi^2_J+\eta_n\lVert y_c\rVert^2]$. By (S3),
$2b+Q_{S_J}\ge N(1-\tilde\delta_n)$. With $\log(1+x)\le x$, $\frac{\nu n}{(n+1)N}=\frac12(1+\frac{0.02n+1}{n^2-1})$, and
$\nu\frac n{n+1}\frac{\eta_n\lVert y_c\rVert^2}{N/2}\le\rho_n$ by (3.1) of §3.4, which uses only $\nu\le n$ and (S2):
$\nu\log(1+\cdot)\le\frac{\upsilon_n}2\chi^2_J+\rho_n$. By (S4),
$\frac{\upsilon_n}2\chi^2_J\le\frac{1+\varepsilon'_n}2\lVert\mathsf W_J\rVert^2+\frac{j\upsilon_n\omega^{\rm s}_n}2$, and
on $\{\lVert\mathsf W_J\rVert^2\le\bar\varkappa_n\tau_j\}$,
$\frac{\varepsilon'_n}2\lVert\mathsf W_J\rVert^2\le j\varepsilon'_n\bar\varkappa_nC_A\log n/2$. $\square$

Let $\Upsilon_n^{>j_1}:=\sum_{j=j_1+1}^{\bar\jmath}\sum_{\lvert J\rvert=j}a_je^{\lVert\mathsf W_J\rVert^2/2}\mathbf 1\{\lVert\mathsf W_J\rVert^2\le\bar\varkappa_n\tau_j\}$.
By Lemma 3.2, on $\mathcal G_n$: $\sum_{j>j_1}\Xi_j\le\Upsilon_n^{>j_1}$ for every integer $j_1\ge0$.

**Lemma 3.3 (superset sums at the power $\lambda_n$; replaces [P3] `prop:sup`(b)).** For
$n\ge\max\{n_{\rm II},n_c\}$ and every integer $j_1\ge0$:
- (a) $E[(\Upsilon_n^{>j_1})^{\lambda_n}]\le4e\,K_{s_0,j_1}\mathfrak q_n^{\,j_1+1}$;
- (b) $\mathfrak q_n^{1/\lambda_n}\le C_{\mathfrak q}\,r_{n,\varkappa}$ and $\mathfrak q_n\le\frac12$;
- (c) for every $\Theta\ge1$: $P\{\Upsilon_n^{>j_1}>\Theta\,\mathfrak q_n^{(j_1+1)/\lambda_n}\}\le4e\,K_{s_0,j_1}\Theta^{-1/2}$.

*Proof.* (b) $1/\lambda_n=\varkappa(1+\varsigma_n)$ with
$\varsigma_n=\frac{\bar\varkappa_n/\varkappa}{1-1/\log n}-1\le2(\bar\varkappa_n/\varkappa-1+1/\log n)\le4/\log n$. So
$p^{1/\lambda_n-1}=p^{\varkappa-1}p^{\varkappa\varsigma_n}\le p^{\varkappa-1}e^{4A\varkappa}$ (as $p\le n^A$) and
$(\log n)^{1/(2\lambda_n)}\le(\log n)^{\varkappa/2}e^{2\varkappa\log\log n/\log n}\le(\log n)^{\varkappa/2}e^{1.2}$. Hence
$$\mathfrak q_n^{1/\lambda_n}=\tfrac12p^{1/\lambda_n-1}[c_D(n+1)]^{-1/2}e^{\varepsilon^\flat_n}(\log n)^{1/(2\lambda_n)}
\le\tfrac12e^{1.3}c_D^{-1/2}e^{4A\varkappa}\,p^{\varkappa-1}(\log n)^{\varkappa/2}n^{-1/2}\le C_{\mathfrak q}r_{n,\varkappa}.$$
Also $r_{n,\varkappa}\le n^{-\vartheta}(\log n)^{\varkappa/2}$ and $\lambda_n\ge\frac12$, so
$\mathfrak q_n\le(C_{\mathfrak q}r_{n,\varkappa})^{\lambda_n}\le(\frac14)^{1/2}$.
(a) By $(\sum a_i)^\lambda\le\sum a_i^\lambda$ and Lemma SC(c) with radius $(\bar\varkappa_n\tau_j)^{1/2}$ and power
$\lambda_n$ ($\bar\varkappa_n\tau_j\ge4j$; the radius is at most $C_R\log n$; $\lambda_n\le1$;
$\lambda_n\varkappa(R_0)\le\lambda_n\bar\varkappa_n=1-1/\log n$):
$$E[(\Upsilon_n^{>j_1})^{\lambda_n}]\le\sum_{j>j_1}\binom{p-s_0}ja_j^{\lambda_n}\big[(\log n)^{j/2}+1\big].$$
By (D3), $\binom{p-s_0}j[\frac{w(s_0+j)}{w(s_0)}]^{\lambda_n}\le[2(j+1)^{s_0}2^{-j}]^{\lambda_n}p^{j(1-\lambda_n)}\le2(j+1)^{s_0}(2^{-\lambda_n}p^{1-\lambda_n})^j$.
So the sum is at most $4e^{\rho_n}\sum_{j>j_1}(j+1)^{s_0}\mathfrak q_n^{\,j}\le4e\,K_{s_0,j_1}\mathfrak q_n^{\,j_1+1}$, because
$\sum_{j>j_1}(j+1)^{s_0}\mathfrak q_n^{\,j}=\mathfrak q_n^{\,j_1+1}\sum_{i\ge0}(j_1+2+i)^{s_0}\mathfrak q_n^{\,i}\le K_{s_0,j_1}\mathfrak q_n^{\,j_1+1}$
for $\mathfrak q_n\le\frac12$, and $e^{\rho_n}\le e$.
(c) Markov's inequality at the power $\lambda_n\ge\frac12$. $\square$

*Where the rate comes from.* A fixed gap $1-\lambda\varkappa$ would lose a power of $n$. The gap $1/\log n$ costs the
factor $(\log n)^{j/2}$ per model and gives $p^{\varkappa-1}(\log n)^{\varkappa/2}n^{-1/2}$ per added candidate. At
$\varkappa=1$ this is $C\,r_n$.

**Corollary 3.4.** $P\{\mathcal G_n\cap\{\sum_{j=1}^{\bar\jmath}\Xi_j>\Theta\,C_{\mathfrak q}r_{n,\varkappa}\}\}\le4e\,K_{s_0,0}\Theta^{-1/2}$
for $\Theta\ge1$.

### 3.4 Underfitting models

All statements are on $\mathcal G_n$, $n\ge\max\{n_{\rm II},n_c\}$, for an underfitting $S$ with $\lvert S\rvert\le\bar m_n$.

- **(U1) Crude bound, every such $S$.** $\ell(S)/\ell(S')\le(2p)^{\lvert J(S)\rvert}(n+1)^{\lvert J(S)\rvert/2}\le(2p)^{s_0}(n+1)^{s_0/2}$.
  This is (D11), for every data set in the domain.
- **(U2) Sharp bound when $\lvert J'(S)\rvert\le j_*$** (written out; it follows [P3] `lem:ongood`(c) and `lem:SvsSp`).
  Let $E_n:=2b+\lVert e\rVert^2+\frac2{n+1}\lVert y_c\rVert^2$. Then
  **(i)** $2b+Q_S\le E_n+V_S$; **(ii)** $N(1-\tilde\delta_n)\le E_n\le N(1+\delta''_n)$; **(iii)**
  $$\frac{\ell(S)}{\ell(S')}\le(2p)^{\lvert J(S)\rvert}(n+1)^{\lvert J(S)\rvert/2}\exp\Big\{-\min\Big(\frac{V_S}8,\frac n5\Big)+\rho_n\Big\}.$$
  *Proof.* $S'=S_0\cup J'(S)$ with $\lvert J'(S)\rvert\le j_*$, so by (F$_\lambda$), $\lambda_{\min}(G_{S'})\ge N\varphi_0^2$,
  and $\lambda_{\min}(G_S)\ge N\varphi_0^2$ if $S\ne\emptyset$; and $N\varphi_0^2\ge1$.
  (i) If $S=\emptyset$, $Q_\emptyset=\lVert y_c\rVert^2=\lVert(I-P_\emptyset)y_c\rVert^2$. If $S\ne\emptyset$, (D1) with
  $g=N\varphi_0^2\ge1$ gives $M_S\succeq\frac n{n+1}(1-\frac1{n+1})P_S$, so
  $I-M_S\preceq(I-P_S)+\frac{2n+1}{(n+1)^2}P_S\preceq(I-P_S)+\frac2{n+1}P_S$. In both cases
  $Q_S=y_c^\top(I-M_S)y_c\le\lVert(I-P_S)y_c\rVert^2+\frac2{n+1}\lVert y_c\rVert^2$. Since
  $\operatorname{col}(X_{c,S})\subseteq\operatorname{col}(X_{c,S'})$,
  $\lVert(I-P_S)y_c\rVert^2=\lVert(I-P_{S'})y_c\rVert^2+V_S$, and $(I-P_{S'})y_c=(I-P_{S'})e$ because $S'\supseteq S_0$ (0.1);
  so $\lVert(I-P_S)y_c\rVert^2\le\lVert e\rVert^2+V_S$. Add $2b$.
  (ii) $E_n\ge\lVert e\rVert^2\ge N(1-\tilde\delta_n)$, and
  $E_n\le12b_0(M_E+1)+N+29K^2\sqrt{n\log n}+8(M_E+1)\le N(1+\delta''_n)$, both by (S2).
  (iii) By §0.2, $\frac{\ell(S)}{\ell(S')}=\frac{w(\lvert S\rvert)}{w(\lvert S'\rvert)}\big(\frac{D_{S'}}{D_S}\big)^{1/2}(1-\mathsf x)^\nu$ with
  $\mathsf x:=\frac{t_{S'}-t_S}{2b+Q_S}$; $\mathsf x\ge0$ by (D1), and $\mathsf x<1$ because $2b+Q_{S'}>0$. The prior
  factor is at most $(2p)^{\lvert J(S)\rvert}$ (D3), the determinant factor at most $(n+1)^{\lvert J(S)\rvert/2}$ (D2), and
  $(1-\mathsf x)^\nu\le e^{-\nu\mathsf x}$. By (D5) for the pair $S\subseteq S'$ with $u=y_c$, and
  $\lVert P_{S'}y_c\rVert\le\lVert y_c\rVert$: $t_{S'}-t_S\ge\frac n{n+1}[V_S-\eta_n\lVert y_c\rVert^2]$. With (i),
  $$\nu\mathsf x\ \ge\ \nu\frac n{n+1}\frac{V_S-\eta_n\lVert y_c\rVert^2}{E_n+V_S}\ \ge\ \nu\frac n{n+1}\frac{V_S}{E_n+V_S}-\nu\frac n{n+1}\frac{\eta_n\lVert y_c\rVert^2}{E_n}.$$
  (First step: if $V_S\ge\eta_n\lVert y_c\rVert^2$, enlarging the denominator from $2b+Q_S$ to $E_n+V_S$ decreases the
  quotient; otherwise the middle expression is negative and $\nu\mathsf x\ge0$. Second step: $E_n+V_S\ge E_n>0$.) The
  last term is at most $\rho_n$: with $\nu\le n$, $\lVert y_c\rVert^2\le4n(M_E+1)$ and $E_n\ge N/2$,
  $$\nu\frac n{n+1}\frac{\eta_n\lVert y_c\rVert^2}{N/2}\le\frac{8n^3(M_E+1)}{(n+1)^2N^2\varphi_0^2}\le\frac{8(M_E+1)}{N\varphi_0^2}=\rho_n,\qquad\text{because }n^3\le(n+1)^2(n-1).\tag{3.1}$$
  For the main term, $\frac V{E_n+V}\ge\min(\frac V{2E_n},\frac12)$; with $\nu\ge n/2$ and $E_n\le2N$ (as
  $\delta''_n\le1$): $\nu\frac n{n+1}\frac{V_S}{2E_n}\ge\frac{n^2}{8(n^2-1)}V_S\ge\frac{V_S}8$, and
  $\nu\frac n{n+1}\cdot\frac12\ge\frac{n^2}{4(n+1)}\ge\frac n5$ for $n\ge4$. $\square$
- **(U3) Signal ([P3] `lem:signal`, `lem:signalgain`).** If $\lvert J'(S)\rvert\le j_*$ and $J(S)$ contains some
  $j\in J^{\rm samp}_n$, then $\ell(S)/\ell(S')\le e^{\rho_n}n^{-2}$.
  *Proof.* By (D6) and (F$_\lambda$), $\Delta_S\ge N\varphi_0^2\theta^{*2}_j\ge(1-\frac1n)c\log n\ge c'\log n$. By (S5)
  and the choice of $n_{\rm II}$, $N_S\le\varkappa(1+\iota_n)C_*\log n\le\frac{c'}4\log n\le\frac14\Delta_S$. Since
  $(P_{S'}-P_S)y_c=(I-P_S)\mu_c+(P_{S'}-P_S)e$, $\sqrt{V_S}\ge\sqrt{\Delta_S}-\sqrt{N_S}\ge\frac12\sqrt{\Delta_S}$, so
  $V_S/8\ge c'\log n/32$. By (U2), $p\le n^A$, $\lvert J(S)\rvert\le s_0$ and $\log2+\frac12\log(n+1)\le\log n$:
  $\ell(S)/\ell(S')\le\exp\{s_0(A+1)\log n+\rho_n-\min(c'\log n/32,\ n/5)\}\le e^{\rho_n}n^{-2}$, because
  $c'/32>s_0(A+1)+2$. $\square$

  This is where $C_{\rm sel}$ enters: $4\varkappa C_*<c'$ is the first entry of $c_0^\varkappa$, and
  $32[s_0(A+1)+2]<c'$ the second. The factor $\varkappa$ in front of $C_*$ is the leading constant of Lemma SC(b);
  the strict inequality $C_\beta>C_{\rm sel}$ absorbs $1+\iota_n$.

  *Variant (Prover-A's route; a cross-check, not used by the proof).* (S5) can be had without the sharp tail of Lemma
  SC(b). Bound $N_S\le\lVert P_{S'}e\rVert^2$, and by Lemma PR and (S), $\lVert P_{S'}e\rVert^2\le\lVert\mathsf W_{S'}\rVert^2+o(1)$
  uniformly (the block $u_{S'}$ has dimension at most $s+j_*$). By Markov's inequality and Lemma SC(c) at the power
  $\lambda_n$, for each such $S'$,
  $P\{\lVert\mathsf W_{S'}\rVert^2>\varkappa C_*\log n-1,\ \lVert\mathsf W_{S'}\rVert\le C_R\log n\}\le2(\log n)^{(s+j_*)/2}e^{-\lambda_n(\varkappa C_*\log n-1)/2}\le C(\log n)^{(s+j_*)/2}n^{-C_*/2}$,
  because $\lambda_n\varkappa\log n\ge\log n-O(1)$. There are at most $(j_*+1)p^{j_*}\le(j_*+1)n^{Aj_*}$ unions, and
  $C_*/2-Aj_*\ge s_0+\frac32>0$, so with probability tending to one $N_S\le\varkappa C_*\log n$ for all of them, with no
  factor $1+\iota_n$. In the same spirit the ridge corrections can be bounded with the weak floor alone: by [P1]
  `lem:spec`(c), $0\le Q_T-\lVert(I-P_T)y_c\rVert^2\le(1+1/g_0)\lVert y_c\rVert^2/(n+1)$ for $\lvert T\rvert\le q$, a bounded
  constant on the event; then $Q_S-Q_{S'}\ge V_S-D$ and (F$_\lambda$) is needed only for the signal bound (D6). Both
  routes give the same $C_{\rm sel}$ and the same rate.

**Lemma 3.5 (assembling; [T03R] (C8)).** Let $\mathcal U$ be a set of underfitting models in $\Omega^w$ such that
$\ell(S)/\ell(S')\le\kappa_n$ for every $S\in\mathcal U$ with $\lvert J'(S)\rvert\le j_*$. On $\mathcal G_n$,
$$\sum_{S\in\mathcal U}\frac{\ell(S)}{\ell(S_0)}\le2^{s_0}\kappa_n\big(1+\Upsilon_n^{>0}\big)+2^{s_0}Z_n,\qquad
Z_n:=(2p)^{s_0}(n+1)^{s_0/2}\,\Upsilon_n^{>j_*},$$
and for every $\Theta\ge1$: $P\{Z_n>\Theta\,r_{n,\varkappa}\}\le4e\,K_{s_0,j_*}\Theta^{-1/2}$.

*Proof.* $\frac{\ell(S)}{\ell(S_0)}=\frac{\ell(S)}{\ell(S')}\frac{\ell(S')}{\ell(S_0)}$, and $S'=S_0\cup J'(S)$ with
$\lvert J'(S)\rvert\le\bar\jmath$ arises from fewer than $2^{s_0}$ models $S$. For $\lvert J'\rvert\le j_*$ use $\kappa_n$,
and $1+\sum_{j\ge1}\Xi_j\le1+\Upsilon_n^{>0}$ for the second factor. For $\lvert J'\rvert>j_*$ use (U1) and
$\sum_{j>j_*}\Xi_j\le\Upsilon_n^{>j_*}$.
For the tail, by Lemma 3.3(c) it is enough to show
$(2p)^{s_0}(n+1)^{s_0/2}\mathfrak q_n^{(j_*+1)/\lambda_n}\le r_{n,\varkappa}$. By Lemma 3.3(b) the left side is at most
$$C_{\mathfrak q}r_{n,\varkappa}\cdot2^{1.5s_0}C_{\mathfrak q}^{\,j_*}(\log n)^{\varkappa j_*/2}\cdot p^{s_0}n^{s_0/2}\big(p^{\varkappa-1}n^{-1/2}\big)^{j_*}.$$
Write $p=n^a$ with $0<a\le A$. The exponent of $n$ in the last factor is
$\mathsf e(a)=(a+\frac12)s_0-j_*\{\frac12-a(\varkappa-1)\}$. Now $\frac12-a(\varkappa-1)\ge\vartheta$, and
$$(A+\tfrac12)\{\tfrac12-a(\varkappa-1)\}-(a+\tfrac12)\vartheta=\tfrac{\varkappa}2(A-a)\ge0,$$
so $\frac{(A+\frac12)s_0}{\vartheta}\{\frac12-a(\varkappa-1)\}\ge(a+\frac12)s_0$. Since
$j_*\ge(A+\frac12)s_0/\vartheta+1$, $\mathsf e(a)\le-\{\frac12-a(\varkappa-1)\}\le-\vartheta$. The claim follows from the
last condition in the definition of $n_{\rm II}$. $\square$

*This is where the enlarged floor is needed.* Beyond the floor window only the crude bound (U1) is available, and it
costs $(2p)^{s_0}(n+1)^{s_0/2}$. Each extra candidate gains only $p^{\varkappa-1}n^{-1/2}$ (not $n^{-1/2}$), so the
window must have $j_*\vartheta>(A+\frac12)s_0$. The computation keeps $p$ and does not replace it by $n^A$: the rate
$r_{n,\varkappa}$ depends on $p$, and the comparison has to hold for every $p$ between $2$ and $n^A$.

### 3.5 Proof of Part I(ii)

Fix $\varepsilon\in(0,1)$. Let $\Theta_\varepsilon\ge1$ be such that
$4e\max_{s_0\le s}\max\{K_{s_0,0},K_{s_0,j_*}\}\Theta_\varepsilon^{-1/2}\le\varepsilon/3$, and let
$n\ge n_\varepsilon:=\max\{n_{\rm II},n_c,\lceil36/\varepsilon\rceil\}$, so $P(\mathcal G_n^c)\le\varepsilon/3$. On
$\mathcal G_n$ the data set is in the proof domain (by (S1) and $s_y^2\ge\frac12$, Lemma 3.1), so the failure convention is not invoked.

**(a).** Every $S\in\Omega^w$ with $S\not\supseteq J_n$ misses some $j\in J_n\subseteq J^{\rm samp}_n$ (S6), so it is
underfitting and $j\in J(S)$. Let $\mathcal U$ be the set of these models. By (U3), Lemma 3.5 applies with
$\kappa_n=e^{\rho_n}n^{-2}$. With (0.2), on $\mathcal G_n$:
$$\Pi^w(S\not\supseteq J_n\mid D_n)\le2^{s_0}e^{\rho_n}n^{-2}(1+\Upsilon_n^{>0})+2^{s_0}Z_n .$$
By Lemma 3.3(b), (c) at $j_1=0$ and Lemma 3.5, outside an event of probability at most $\varepsilon$ (the union of
$\mathcal G_n^c$ and the two tail events): $\Upsilon_n^{>0}\le \Theta_\varepsilon C_{\mathfrak q}r_{n,\varkappa}$ and
$Z_n\le \Theta_\varepsilon r_{n,\varkappa}$, hence (using
$n^{-2}\le r_{n,\varkappa}$ and $r_{n,\varkappa}\le1$)
$$1-\Pi^w(S\supseteq J_n\mid D_n^{\mathcal C})\le K_\varepsilon\,r_{n,\varkappa},\qquad K_\varepsilon:=2^se(1+\Theta_\varepsilon C_{\mathfrak q})+2^s\Theta_\varepsilon .$$
This is $\Pi^w(S\supseteq J_n\mid D_n^{\mathcal C})=1-O_P(r_{n,\varkappa})$. ($J_n$ may be empty; then the left side is $0$.)

**(b).** Let A7′(b) hold for $n\ge n_\beta$ and let $n\ge\max\{n_\varepsilon,n_\beta\}$. Then $J_n=S_0$ (S6). Every
$S\in\Omega^w\setminus\{S_0\}$ is a superset $S_J$ with $1\le\lvert J\rvert\le\bar\jmath$, or is underfitting, in which
case $J(S)$ contains an element of $J_n$. By (0.2), on $\mathcal G_n$:
$$1-\Pi^w(S_0\mid D_n)\le\Upsilon_n^{>0}+2^{s_0}e^{\rho_n}n^{-2}(1+\Upsilon_n^{>0})+2^{s_0}Z_n,$$
so outside an event of probability at most $\varepsilon$,
$1-\Pi^w(S_0\mid D_n^{\mathcal C})\le(K_\varepsilon+\Theta_\varepsilon C_{\mathfrak q})r_{n,\varkappa}$. This is
$1-\Pi^w(S_0^{\mathcal C}\mid D_n^{\mathcal C})=O_P(r_{n,\varkappa})$.
*PIP bound.* (D7) item 1 for $\pi^w$: $\max_j\lvert\mathrm{PIP}^w_j-\mathbf 1\{j\in S_0\}\rvert\le1-\Pi^w(S_0\mid D_n)$ for
every data set in the domain.
*HPM, MPM.* For $n$ so large that also $(K_\varepsilon+\Theta_\varepsilon C_{\mathfrak q})r_{n,\varkappa}<\frac12$ (possible:
$r_{n,\varkappa}\le n^{-\vartheta}(\log n)^{\varkappa/2}\to0$), $\Pi^w(S_0\mid D_n)>\frac12$ with probability at least
$1-\varepsilon$, and then $\mathrm{HPM}^w=\mathrm{MPM}^w=S_0$ by (D7) item 2. As $\varepsilon$ is arbitrary,
$P^*(\mathrm{HPM}^w=\mathrm{MPM}^w=S_0^{\mathcal C})\to1$.

The constant $C_{\rm sel}(s,A,\varkappa)$ does not depend on $c_w$. The onsets do, through $n_{\rm II}$ and $n_c$ at
$c=c_w+s$; (b) also uses $n_\beta$. $\blacksquare$

---

## 4. Part II: the transfer lemma

In §§4–6 the data are in original units. $(\alpha,\beta,\sigma):=(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma_{\mathcal C})$,
$U:=\varepsilon_{\mathcal C}/\sigma_{\mathcal C}$, so $y_i=\alpha+x_i^\top\beta+\sigma U_i$ with $x_i=x_{\mathcal C,i}$.

**The reference experiment $G_n$.** $x_i$ i.i.d. from $P_{x_{\mathcal C}}$, and $y^G_i=\alpha+x_i^\top\beta+\sigma g_i$ with
$g_i$ i.i.d. $N(0,1)$, independent of the $x_i$. **The statistic.** $H_n:=n^{-1}[\mathbf 1,X,y]^\top[\mathbf 1,X,y]$, a
$(p+2)\times(p+2)$ matrix ($X$ the $n\times p$ raw candidate matrix); $P_n^H$ and $G_n^H$ are its laws under the data
and under $G_n$.

**Inequality (K).** There are fixed $C_K,c_K>0$, $\gamma\in(0,1]$ and $n_K$ with
$$P_n^H(B)\le C_K\,G_n^H(B)^\gamma+C_Ke^{-c_Kn}\qquad\text{for every measurable }B\text{ and every }n\ge n_K .\tag{K}$$

**Lemma 4.1 (the reference satisfies the hypotheses of Thm D and Thm S).** Assume A9″, A10 and the candidate A3–A6.
Then $G_n$ satisfies A1–A6 of [LS] with $(\alpha^*,\beta^*,\sigma_*)=(\alpha,\beta,\sigma)$, $P_x=P_{x_{\mathcal C}}$,
$s=s_{\mathcal C}$ and the same constants $(A,L,c_\psi,\bar\kappa)$ and onsets; its $f^*$ is $f_0$, its $S_0$ is
$S_0^{\mathcal C}$ and its $b_j$ is $b^{\mathcal C}_j$. If the candidate A7′ holds, A7′ holds for $G_n$ with the same
$\varphi$, $C_\beta$, $n_\beta$.

*Proof.* A1 holds by construction (A9″ gives i.i.d. rows, a unique $(\alpha,\beta)$ and $\sigma>0$). A2 is A10. A3–A5
and A7′(a) are statements about $P_{x_{\mathcal C}}$ and $S_0^{\mathcal C}$. A6 for $G_n$ reads
$\operatorname{Var}(x^\top\beta)\le\bar\kappa\sigma^2$, the candidate A6. A7′(b) reads
$\varphi\min_{j\in S_0^{\mathcal C}}b^{\mathcal C}_j\ge C_\beta\sqrt{\log(p\sqrt n)/n}$. $f^*=P_{x_{\mathcal C}}\otimes N(\alpha+x^\top\beta,\sigma^2)=f_0$. $\square$

**Lemma 4.2 (measurability in $H_n$).** There are measurable functions $\Psi_1,\Psi_2,\Psi_3$ of $H_n$ (depending on
$n$, $M$, $c$, $J_n$ and on the fixed $(P_{x_{\mathcal C}},\alpha,\beta,\sigma)$) such that, with the failure convention
of the Setting,
$$\Psi_1(H_n)=\Pi\{d_H(f,f_0)>\epsilon_n\mid D_n\},\quad\Psi_2(H_n)=1-\Pi(S\supseteq J_n\mid D_n),\quad\Psi_3(H_n)=1-\Pi(S_0^{\mathcal C}\mid D_n),$$
each read as $1$ on data sets with $p_{\rm ret}<2$ or a constant response. Each $\Psi_i$ is the same function in the
two experiments.

*Proof.* 1. *Statistics.* The first row of $H_n$ gives $\bar x$ and $\bar y$; then $H_n$ gives the centred
cross-products $n^{-1}X^\top CX$, $n^{-1}X^\top Cy$, $n^{-1}y^\top Cy$ ($X$ the raw matrix), hence the sample standard
deviations $\hat s_j$ and $s_y$. So the retained set $\mathsf R:=\{j:\hat s_j>0\}$, $p_{\rm ret}=\lvert\mathsf R\rvert$ and
the event $\{y\text{ constant}\}=\{y^\top Cy=0\}$ are functions of $H_n$. On the failure set put $\Psi_i:=1$.

2. *The posterior on the whole domain.* By its definition ([DIST] §0, l.28–44; [LS] §0, l.53–67) the method runs
on the retained columns: it standardises them, uses $p_{\rm ret}$ in the prior weights, $w(k)=\frac12/\binom{2p_{\rm ret}-1}k$, and in the cap
$\min\{p_{\rm ret},\lfloor n/2\rfloor\}$, and gives slope zero to the omitted columns. §0.2 and `wave2/M/PROOF.md`
l.102–111 write the formulas for $p_{\rm ret}=p$ only. On $2\le p_{\rm ret}<p$ the same formulas hold with $[p]$
replaced by $\mathsf R$ and $p$ by $p_{\rm ret}$: they are [P1] `thm:T01i`, which is stated for every valid input,
applied to the raw design restricted to $\mathsf R$. The statistics that enter are, for $S\subseteq\mathsf R$ and with
$\hat D_S=\operatorname{diag}(\hat s_j)_{j\in S}$:
$$G_S=\hat D_S^{-1}(X^\top CX)_{SS}\hat D_S^{-1},\qquad X_{c,S}^\top y_c=\hat D_S^{-1}(X^\top Cy)_S,\qquad\lVert y_c\rVert^2=y^\top Cy,$$
each a function of $n^{-1}X^\top CX$, $n^{-1}X^\top Cy$, $n^{-1}y^\top Cy$ and $\hat s$. So the model probabilities
$\pi(S)$, and the parameters of the conditional laws $v\mid S\sim\mathrm{IG}(\nu,b+Q_S/2)$ and
$\theta_S\mid v,S\sim N(nH_S^{-1}X_{c,S}^\top y_c,nvH_S^{-1})$, are functions of $H_n$.

3. *The fitted law of a draw.* The draw $(\theta,v)$ is on the response scale (§0.2), so
$\beta_{{\rm draw},j}=\theta_j/\hat s_j$ for $j\in S$, $\beta_{{\rm draw},j}=0$ otherwise, and the variance is $v$; the
fitted law $f$ has mean $\bar y+(x-\bar x)^\top\beta_{\rm draw}$ (`wave2/M/PROOF.md` l.108–111; L-SCALE §3). Hence
$d_H(f,f_0)$ is a measurable function of the draw, of $(\bar x,\bar y,\hat s)$ and of the fixed
$(P_{x_{\mathcal C}},\alpha,\beta,\sigma)$. Integrating the indicator against the posterior kernel gives $\Psi_1$
(Tonelli). $\Psi_2$ and $\Psi_3$ are finite sums of $\pi(S)$ over $S\subseteq\mathsf R$ (so $\Pi(S_0^{\mathcal C}\mid D_n)=0$
if $S_0^{\mathcal C}\not\subseteq\mathsf R$, and $\Pi(S\supseteq J_n\mid D_n)=0$ if $J_n\not\subseteq\mathsf R$).

4. *The same function in the two experiments.* $\Psi_i$ depends on the experiment only through
$(P_{x_{\mathcal C}},\alpha,\beta,\sigma)$, $J_n$ and $S_0^{\mathcal C}$, which are common to the data and to $G_n$. This
is what (K) needs: the event $\{\Psi_i(H_n)\in E\}$ is the same set of values of $H_n$ under $P_n^H$ and under $G_n^H$.
$\square$

**Proposition 4.3 (transfer).** Assume A9″, A10, the candidate A3–A6 and (K). Let $M_0$, $c_H^{\rm ref}$ be the
constants of Thm D for $(s_{\mathcal C},A,L,c_\psi,\bar\kappa)$.
- **(i)** For every fixed $\eta<\gamma$, every fixed $M\ge M_0$ and all large $n$:
  $P^*[\Pi\{d_H(f,f_0)>\epsilon_n\mid D_n^{\mathcal C}\}>n^{-c_HM}]\le n^{-c_HM}$ with $c_H=\eta\,c_H^{\rm ref}$.
- **(ii)** Suppose $\lvert S_0^{\mathcal C}\rvert\ge1$, the candidate A7′(a), and $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$.
  Then $\Pi(S\supseteq J_n\mid D_n^{\mathcal C})=1-O_P(r_n)$, hence $\max_{j\in J_n}(1-\mathrm{PIP}_j)=O_P(r_n)$ (vacuous if $J_n=\emptyset$); and under the candidate A7′(b),
  $1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})=O_P(r_n)$,
  $\max_j\lvert\mathrm{PIP}_j-\mathbf 1\{j\in S_0^{\mathcal C}\}\rvert\le1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})$ and
  $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\to1$. For every $\varepsilon>0$ the constants
  $K_{\varepsilon'}$, $n'_{\varepsilon'}$ of Thm S note 5 serve with $\varepsilon'=(\varepsilon/2C_K)^{1/\gamma}$, for $n$
  also beyond $n_K$ and beyond $\log(2C_K/\varepsilon)/c_K$.

*Proof.* (i) Let $B_n:=\{\Psi_1>n^{-c_H^{\rm ref}M}\}$. By Lemma 4.1 and Thm D ([D] Theorem D.1) applied to $G_n$,
$G_n^H(B_n)\le n^{-c_H^{\rm ref}M}$ for $n\ge n_0^{\rm ref}(M)$. By (K),
$P_n^H(B_n)\le C_Kn^{-\gamma c_H^{\rm ref}M}+C_Ke^{-c_Kn}\le n^{-\eta c_H^{\rm ref}M}$ for all large $n$ (as $\eta<\gamma$).
Since $n^{-c_HM}\ge n^{-c_H^{\rm ref}M}$, $\{\Psi_1>n^{-c_HM}\}\subseteq B_n$.
(ii) Fix $\varepsilon\in(0,1)$ and $\varepsilon'$ as stated. By Lemma 4.1 and Thm S in its note-(5) form ([S] Step 4)
applied to $G_n$: $G_n^H\{\Psi_2>K_{\varepsilon'}r_n\}\le\varepsilon'$ for $n\ge n^{(a)}_{\varepsilon'}$, and the same for
$\Psi_3$ for $n\ge n^{(b)}_{\varepsilon'}$ under A7′(b). By (K),
$P_n^H\{\Psi_i>K_{\varepsilon'}r_n\}\le C_K\varepsilon'^\gamma+C_Ke^{-c_Kn}\le\varepsilon$. This gives the two $O_P(r_n)$
statements. By (D7) item 4, $1-\mathrm{PIP}_j\le1-\Pi(S\supseteq J_n\mid D_n^{\mathcal C})$ for $j\in J_n$, so $\max_{j\in J_n}(1-\mathrm{PIP}_j)=O_P(r_n)$ (vacuous if $J_n=\emptyset$). The PIP bound and the implication $\Pi(S_0^{\mathcal C}\mid D_n)>\frac12\Rightarrow\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C}$
are (D7), true for every data set in the domain; with $K_{\varepsilon'}r_n<\frac12$ for large $n$ this gives the limit.
No expectation rate is claimed. $\square$

The size tail (use U3) is inherited: it is inside Thm D and Thm S for $G_n$.

---

## 5. Part II: the family proposition

**The internal family (FG)** (signed proposal, §2.3; a definition, not a ledger row). The text between the two
rules is copied word for word.

---

**(FG) Gaussian-innovation candidates with a Gaussian-smoothed residual.** Definition for the family proposition and Remark (5c). There are a fixed integer $k\ge0$ and fixed constants $C_0<\infty$, $c_0>0$, $a_0\in(0,1]$, none depending on $n$, such that for every $n$ the rows $(W_i,V_i,z_i,e_i)$, $i\le n$, are i.i.d. and:
- *Design.* $x_{\mathcal C,i}=B_n^\top w_i+L_n^\top z_i$, where $w_i=(1,W_i^\top)^\top$, $W_i\in\mathbb R^k$ with
  $\lVert W_i\rVert\le C_0$ and $\lambda_{\min}E[ww^\top]\ge c_0$; $z_i$ has i.i.d. $N(0,1)$ entries and is independent of
  $(W_i,V_i,e_i)$; $B_n$, $L_n$ are deterministic matrices.
- *Residual.* $U_i=V_i+a_n\,e_i$, where $\lvert V_i\rvert\le C_0$ and $V_i$ may depend on $W_i$; $e_i\sim N(0,1)$ is
  independent of $(W_i,V_i,z_i)$; $a_n\ge a_0$; $E[wU]=0$ and $EU^2=1$.

The joint law of $(W,V)$ may change with $n$ within these bounds. The condition is on the **projection residual** $U$.

---

**Proposition 5.1.** (a) (FG) implies (K), with $(C_K,c_K,\gamma,n_K)$ depending only on $(k,C_0,c_0,a_0)$.
(b) (FG-0) implies (FG) with $k=1$ and constants that depend only on the three cell probabilities and $C_0$.
(c) (FG-H) implies (FG) with $k=0$ and constants that depend only on $C_0$. (d) (FJ) implies (K), with constants that
depend only on the law of $U$.

With Proposition 4.3, (a)–(d) prove **Part II** of the corollary. The proof of (a) is §§5.1–5.5; (b), (c) are §5.6;
(d) is §5.7.

### 5.1 Step 1: a common kernel

Assume (FG). Matrices: $H_W$ is $n\times(k+1)$ with rows $w_i^\top$; $Z$ is $n\times m$ with rows $z_i^\top$, where $m$ is the length of $z_i$;
$X=H_WB_n+ZL_n$; $U=(U_i)$; $y=\alpha\mathbf 1+X\beta+\sigma U$. Under the data, $U=V+a_ne$; $Z$ has i.i.d. $N(0,1)$
entries and is independent of $(W,V,e)$, hence of $(W,U)$. The reference $G_n$ has the same representation with $U$
replaced by $g\sim N(0,I_n)$ independent of $(W,Z)$ (only the law of $(x,y^G)$ matters).

Let $O=O(H_W)$ be an $n\times r$ matrix with orthonormal columns spanning $\operatorname{col}(H_W)$,
$r=\operatorname{rank}H_W\le k+1$, and $O_\perp=O_\perp(H_W)$ an $n\times d$ matrix completing it to an orthonormal
basis, $d=n-r$; both chosen as measurable functions of $H_W$ (Gram–Schmidt). Put
$$t:=O^\top U\in\mathbb R^r,\qquad\ell:=\lVert O_\perp^\top U\rVert^2,\qquad v:=(\ell-d)/\sqrt{2d}.$$

**Claim.** There is a Markov kernel $\mathcal K$ such that the conditional law of $H_n$ given $(W,U)$ is
$\mathcal K(H_W,t,\ell;\cdot)$ under the data, and the conditional law of $H_n$ given $(W,g)$ is the same kernel
evaluated at $(H_W,O^\top g,\lVert O_\perp^\top g\rVert^2)$ under $G_n$. No condition on $p/n$ is used.

*Proof.* $nH_n$ has the entries $n$, $\mathbf 1^\top X$, $X^\top X$, $\mathbf 1^\top y$, $X^\top y$, $y^\top y$, and
$y=\alpha\mathbf 1+X\beta+\sigma U$, so $H_n=\Phi([\mathbf 1,X]^\top[\mathbf 1,X],\ [\mathbf 1,X]^\top U,\ \lVert U\rVert^2)$
for a fixed measurable $\Phi$. Write $U=Ot+O_\perp\tau$, $\tau=O_\perp^\top U$, $\lVert\tau\rVert^2=\ell$. Let
$R_\tau$ be the $d\times d$ orthogonal matrix defined by $R_\tau:=I$ if $\tau=\sqrt\ell\,e_1$ (including $\tau=0$), and
otherwise $R_\tau:=I-2\mathsf u\mathsf u^\top/\lVert\mathsf u\rVert^2$ with $\mathsf u=\tau-\sqrt\ell\,e_1$ (a Householder
reflection). In the second case $2\mathsf u^\top\tau=\lVert\mathsf u\rVert^2$ (both equal $2\ell-2\sqrt\ell\,\tau_1$), so $R_\tau\tau=\tau-\mathsf u=\sqrt\ell\,e_1$. $R_\tau$ is measurable in $\tau$. Let $Q:=OO^\top+O_\perp R_\tau O_\perp^\top$. $Q$ is
an $n\times n$ orthogonal matrix, a function of $(W,U)$, with $QH_W=H_W$ (so $Q\mathbf 1=\mathbf 1$, the first column
of $H_W$) and $QU=Ot+\sqrt\ell\,O_\perp e_1=:\tilde U(H_W,t,\ell)$. Put $\tilde Z:=QZ$ and
$\tilde X:=QX=H_WB_n+\tilde ZL_n$. Left multiplication by $Q$ leaves Gram matrices unchanged:
$$[\mathbf 1,X]^\top[\mathbf 1,X]=[\mathbf 1,\tilde X]^\top[\mathbf 1,\tilde X],\qquad[\mathbf 1,X]^\top U=[\mathbf 1,\tilde X]^\top\tilde U,\qquad\lVert U\rVert^2=\lVert t\rVert^2+\ell .$$
So $H_n=\Psi(H_W,\tilde Z,t,\ell)$ for a fixed measurable $\Psi$. Given $(W,U)$, the columns of $Z$ are i.i.d.
$N(0,I_n)$ and $Q$ is a fixed orthogonal matrix, so $\tilde Z$ has the law $\gamma_{n\times m}$ of $Z$, whatever
$(W,U)$ is. Define $\mathcal K(H_W,t,\ell;\cdot):=\gamma_{n\times m}\{Z':\Psi(H_W,Z',t,\ell)\in\cdot\}$. The same
computation with $g$ in place of $U$ gives the statement for $G_n$. $\square$

The law of $W$ is the same in the two experiments. Let $p_W$ and $g_W$ be the conditional densities of $(t,v)$ given
$W$ under the data and under $G_n$ (they exist by §5.2, §5.3). For $R>0$ let
$\mathsf R:=\{\lVert t\rVert\vee\lvert v\rvert\le R\}$. For every measurable $B$, since $0\le\mathcal K\le1$,
$$P_n^H(B)=E\!\int\!\mathcal K(H_W,t,\ell;B)\,p_W\le E\Big[\sup_{\mathsf R}\frac{p_W}{g_W}\int_{\mathsf R}\mathcal K\,g_W\Big]+P\{(t,v)\notin\mathsf R\}
\le\Big(\sup_W\sup_{\mathsf R}\frac{p_W}{g_W}\Big)G_n^H(B)+P\{(t,v)\notin\mathsf R\}.\tag{5.1}$$

### 5.2 Step 2: the actual density of $(t,v)$ is bounded

**Two elementary Gamma bounds.** For $z\ge1$:
$$e^{-1/2}\sqrt z\,z^ze^{-z}\le\Gamma(z+1)\le8\sqrt z\,z^ze^{-z}.\tag{5.2}$$
*Proof.* $\Gamma(z+1)=z^ze^{-z}\int_{-z}^\infty\exp\{z\log(1+s/z)-s\}ds$. Lower bound: for $0\le s\le\sqrt z$,
$z\log(1+s/z)-s\ge-s^2/(2z)\ge-\frac12$, so the integral is at least $\sqrt z\,e^{-1/2}$ (this holds for all $z>0$).
Upper bound: $\log(1+u)-u\le-u^2/2$ for $-1<u\le0$ and $\le-u^2/(2(1+u))$ for $u\ge0$. So the integrand is at most
$e^{-s^2/(2z)}$ for $s\le0$, at most $e^{-s^2/(4z)}$ for $0\le s\le z$, and at most $e^{-s/4}$ for $s\ge z$; the three
integrals are at most $\sqrt{\pi z/2}$, $\sqrt{\pi z}$ and $4$, and $\sqrt{\pi/2}+\sqrt\pi+4\le8$ for $z\ge1$. $\square$

**The chi-square density.** For $m\ge4$ let $f_m$ be the density of $\chi^2_m$ and $z=m/2-1\ge1$. $f_m$ is maximal at
$m-2$, and by (5.2)
$$\sup_xf_m(x)=\frac{z^ze^{-z}}{2\Gamma(z+1)}\le\frac{e^{1/2}}{2\sqrt z}\le\frac{e^{1/2}}{\sqrt m}.\tag{5.3}$$

**Lemma 5.2.** Assume (FG) and $n\ge k+6$. Given $(W,V)$, the pair $(t,v)$ has a density bounded by
$$C_p:=2e^{1/2}a_0^{-2}\max\{1,(2\pi a_0^2)^{-(k+1)/2}\}.$$
The same bound holds for the density $p_W$ given $W$.

*Proof.* Given $(W,V)$, $U=V+a_ne$ with $e\sim N(0,I_n)$, so $t=O^\top V+a_nO^\top e\sim N(O^\top V,a_n^2I_r)$ and
$\tau=O_\perp^\top V+a_nO_\perp^\top e\sim N(O_\perp^\top V,a_n^2I_d)$, and $t$, $\tau$ are independent. The density of
$t$ is at most $(2\pi a_n^2)^{-r/2}\le\max\{1,(2\pi a_0^2)^{-(k+1)/2}\}$, because $a_0\le a_n\le1$ ($EU^2=EV^2+a_n^2=1$)
and $r\le k+1$. After a rotation of $\mathbb R^d$ that sends the mean of $\tau/a_n$ to $me_1$,
$\ell/a_n^2=(g_1+m)^2+\chi^2_{d-1}$ with $g_1\sim N(0,1)$ independent of $\chi^2_{d-1}$. So the density of $\ell/a_n^2$
is $E[f_{d-1}(\cdot-(g_1+m)^2)]\le\sup f_{d-1}\le e^{1/2}/\sqrt{d-1}$ by (5.3) ($d-1\ge n-k-2\ge4$). Hence the density
of $v=(\ell-d)/\sqrt{2d}$ is at most $\sqrt{2d}\,a_n^{-2}e^{1/2}/\sqrt{d-1}\le2e^{1/2}a_0^{-2}$. Multiply, and
integrate over the conditional law of $V$ given $W$. $\square$

*This step uses $a_n\ge a_0$ and $r\le k+1$, both free of $n$. It does not use the bound on $V$.*

### 5.3 Step 3: the reference density of $(t,v)$ is bounded below on $\mathsf R$

**Lemma 5.3.** Let $n\ge\max\{2(k+1),24\}$ and $1\le R\le\sqrt n/8$. Under $G_n$, given $W$, the density of $(t,v)$
satisfies $g_W\ge c_ge^{-5R^2}$ on $\mathsf R$, with $c_g:=(2\pi)^{-(k+1)/2}e^{-2}/8$.

*Proof.* Given $W$, $t=O^\top g\sim N(0,I_r)$ and $\ell=\lVert O_\perp^\top g\rVert^2\sim\chi^2_d$ are independent, so
$g_W(t,v)=\phi_r(t)\sqrt{2d}\,f_d(d+\sqrt{2d}\,v)$. On $\lVert t\rVert\le R$,
$\phi_r(t)\ge(2\pi)^{-(k+1)/2}e^{-R^2/2}$. Let $z=d/2-1$ and $x=d+\sqrt{2d}\,v$. By (5.2),
$$f_d(x)=\frac{x^ze^{-x/2}}{2^{z+1}\Gamma(z+1)}\ge\frac{1}{16\sqrt z}\exp\{z[\log(1+u')-u']\},\qquad u':=\frac{x-2z}{2z}=\frac{\sqrt{2d}\,v+2}{d-2}.$$
Here $d\ge n-k-1\ge n/2\ge12$. For $\lvert v\rvert\le R\le\sqrt n/8\le\sqrt{d/32}$ we have $\sqrt{2d}R\le d/4\le d/2-3$,
so $\lvert\sqrt{2d}\,v+2\rvert\le(d-2)/2$, that is $\lvert u'\rvert\le\frac12$. For $\lvert u\rvert\le\frac12$,
$\log(1+u)-u\ge-u^2$: the function $\log(1+u)-u+u^2$ vanishes at $0$ and has derivative $u(1+2u)/(1+u)$, which is
$\le0$ on $[-\frac12,0]$ and $\ge0$ on $[0,\frac12]$. And
$zu'^2=(\sqrt{2d}\,v+2)^2/(2(d-2))\le(4dv^2+8)/d\le4v^2+1$. Hence
$$\sqrt{2d}\,f_d(d+\sqrt{2d}\,v)\ge\frac{\sqrt{2d}}{16\sqrt{d/2}}e^{-4v^2-1}=\frac{e^{-1}}8e^{-4v^2}\ge\frac{e^{-2}}8e^{-4R^2},$$
and $g_W\ge(2\pi)^{-(k+1)/2}e^{-R^2/2}\cdot\frac{e^{-2}}8e^{-4R^2}\ge c_ge^{-5R^2}$ on $\mathsf R$. $\square$

### 5.4 Step 4: the actual law of $(t,v)$ has Gaussian-type tails

Two facts for bounded variables are used; both are proved here.

*Hoeffding's lemma.* If $EY=0$ and $a\le Y\le b$, then $Ee^{rY}\le e^{r^2(b-a)^2/8}$ for every real $r$; in particular
$Ee^{rY}\le e^{r^2c^2/2}$ if $\lvert Y\rvert\le c$. *Proof.* By convexity of the exponential,
$e^{rY}\le\frac{b-Y}{b-a}e^{ra}+\frac{Y-a}{b-a}e^{rb}$, so $Ee^{rY}\le\frac{b}{b-a}e^{ra}-\frac{a}{b-a}e^{rb}=e^{\mathsf L(\mathsf h)}$
with $\mathsf h=r(b-a)$, $\theta=-a/(b-a)\in[0,1]$ and $\mathsf L(\mathsf h)=-\theta\mathsf h+\log(1-\theta+\theta e^{\mathsf h})$.
Now $\mathsf L(0)=\mathsf L'(0)=0$ and
$\mathsf L''(\mathsf h)=\frac{\theta e^{\mathsf h}(1-\theta)}{(1-\theta+\theta e^{\mathsf h})^2}\le\frac14$, so
$\mathsf L(\mathsf h)\le\mathsf h^2/8$. $\square$

*Hoeffding's inequality.* For i.i.d. $Y_i$ with values in an interval of length $\ell_Y$ and $\tau>0$,
$P\{\lvert\sum_{i\le n}(Y_i-EY_i)\rvert\ge\tau\}\le2\exp\{-2\tau^2/(n\ell_Y^2)\}$. *Proof.* By the lemma and independence,
$Ee^{r\sum(Y_i-EY_i)}\le e^{nr^2\ell_Y^2/8}$; Chernoff's bound at $r=4\tau/(n\ell_Y^2)$ gives
$P\{\sum(Y_i-EY_i)\ge\tau\}\le e^{-2\tau^2/(n\ell_Y^2)}$, and the same for $-Y_i$. $\square$

**Lemma 5.4.** Assume (FG), and let $C_1:=\max\{1,C_0\}$, $n\ge\max\{2(k+1),64(k+1)^2\}$, $1\le R\le\sqrt n/8$. Then
$$P\{(t,v)\notin\mathsf R\}\le C_te^{-c_tR^2}+C_{\mathcal W}e^{-c_{\mathcal W}n},$$
with $c_t:=\min\{\frac{c_0}{4(k+1)C_1^2(1+C_0^2)},\frac1{1138(1+C_0^2)^2}\}$, $C_t:=2(k+1)+2$,
$C_{\mathcal W}:=2(k+1)^2$, $c_{\mathcal W}:=c_0^2/\{8(k+1)^2(1+C_0^2)^2\}$.

*Proof.* *(1) The event $\mathcal W:=\{\lambda_{\min}(H_W^\top H_W/n)\ge c_0/2\}$.* The entries of $w_iw_i^\top$ lie in
$[-(1+C_0^2),1+C_0^2]$ ($\lVert w\rVert^2\le1+C_0^2$). By Hoeffding's inequality each of the $(k+1)^2$ entries of
$n^{-1}\sum_iw_iw_i^\top-E[ww^\top]$ exceeds $\tau_0:=c_0/(2(k+1))$ in absolute value with probability at most
$2\exp\{-n\tau_0^2/(2(1+C_0^2)^2)\}$. Off these events the operator norm of the difference is at most
$(k+1)\tau_0=c_0/2$, and $\lambda_{\min}E[ww^\top]\ge c_0$. So $P(\mathcal W^c)\le C_{\mathcal W}e^{-c_{\mathcal W}n}$.
*This uses $\lVert W\rVert\le C_0$ and the eigenvalue floor $c_0$, with constants free of $n$.*

*(2) $t$.* $\lVert t\rVert^2=U^\top H_W(H_W^\top H_W)^{-1}H_W^\top U\le\frac2{c_0n}\lVert H_W^\top U\rVert^2$ on $\mathcal W$
(where $r=k+1$). $H_W^\top U=\sum_iw_iU_i$. Fix a coordinate $a$ and put $\xi_i=w_{ia}U_i=w_{ia}V_i+a_nw_{ia}e_i$.
$E\xi=0$ ($E[wU]=0$), $E[w_ae]=0$, so $E[w_aV]=0$ and $\lvert w_aV\rvert\le C_1C_0$. Conditioning on $(W,V)$ and then
using Hoeffding's lemma, $Ee^{r\xi}=E[e^{rw_aV}e^{r^2a_n^2w_a^2/2}]\le e^{r^2C_1^2/2}e^{r^2C_1^2C_0^2/2}$. So
$P\{\lvert n^{-1/2}\sum_i\xi_i\rvert>\tau\}\le2\exp\{-\tau^2/(2C_1^2(1+C_0^2))\}$. On $\mathcal W$,
$\lVert t\rVert^2\le\frac{2(k+1)}{c_0}\max_a(n^{-1/2}\sum_i\xi_{ia})^2$, hence
$P\{\lVert t\rVert>R,\ \mathcal W\}\le2(k+1)\exp\{-c_0R^2/(4(k+1)C_1^2(1+C_0^2))\}$.
*This uses $E[wU]=0$ and the bounds on $W$ and $V$.*

*(3) $v$.* $\sqrt{2d}\,v=\ell-d=\sum_i(U_i^2-1)+r-\lVert t\rVert^2$, and $d\ge n/2$. On $\{\lVert t\rVert\le R\}$:
$\lVert t\rVert^2/\sqrt{2d}\le R^2/\sqrt n\le R/8$ and $r/\sqrt{2d}\le(k+1)/\sqrt n\le R/8$. So $\lvert v\rvert>R$ forces
$\lvert\sum_i(U_i^2-1)\rvert>\frac34R\sqrt n$. Now $EU=0$ (first coordinate of $E[wU]=0$), $EU^2=1$, and by
Hoeffding's lemma for $V$ ($EV=EU=0$, $\lvert V\rvert\le C_0$), $Ee^{rU}=Ee^{rV}\,e^{r^2a_n^2/2}\le e^{r^2(1+C_0^2)/2}$. Lemma
B(b) with $c^2=1+C_0^2$ and $\tau=3R/(4\sqrt n)\le1$ gives
$P\{\lvert\sum_i(U_i^2-1)\rvert\ge\frac34R\sqrt n\}\le2\exp\{-9R^2/(16\cdot640(1+C_0^2)^2)\}\le2\exp\{-R^2/(1138(1+C_0^2)^2)\}$.
*This uses $EU^2=1$ and the bound on $V$.*
Add (1), (2), (3). $\square$

The array of §4.2 of the proposal (council CA-3) shows that step (1) fails without the eigenvalue floor.

### 5.5 Step 5: the comparison, with $R$ optimised

Let $n\ge n_K:=\max\{k+6,24,64(k+1)^2\}$, $g:=G_n^H(B)$. By (5.1) and Lemmas 5.2–5.4, for $1\le R\le\sqrt n/8$:
$$P_n^H(B)\le\frac{C_p}{c_g}e^{5R^2}g+C_te^{-c_tR^2}+C_{\mathcal W}e^{-c_{\mathcal W}n}.$$
Put $\gamma:=c_t/(5+c_t)\in(0,1)$ and $R^2:=\log(1/g)/(5+c_t)$, clipped to $[1,n/64]$ ($R^2=n/64$ if $g=0$).
- No clip: $e^{5R^2}g=e^{-c_tR^2}=g^\gamma$, so $P_n^H(B)\le(C_p/c_g+C_t)g^\gamma+C_{\mathcal W}e^{-c_{\mathcal W}n}$.
- Lower clip ($\log(1/g)<5+c_t$): $g^\gamma>e^{-c_t}$, and $P_n^H(B)\le1\le e^{c_t}g^\gamma$.
- Upper clip ($R^2=n/64<\log(1/g)/(5+c_t)$): $e^{5R^2}g\le g^{1-5/(5+c_t)}=g^\gamma$ and
  $C_te^{-c_tR^2}=C_te^{-c_tn/64}$.

So (K) holds with $C_K:=\max\{C_p/c_g+C_t,\ e^{c_t},\ C_t+C_{\mathcal W}\}$, $c_K:=\min\{c_{\mathcal W},c_t/64\}$ and
this $\gamma$. All depend only on $(k,C_0,c_0,a_0)$. This proves Proposition 5.1(a). $\blacksquare$

### 5.6 (FG-0) and (FG-H) are instances of (FG)

**(b) (FG-0).** Let $\pi_u=P(W=u)>0$, $u\in\{-1,0,1\}$, $\pi_{\min}=\min_u\pi_u$.
1. *Representation.* Given $W$, $(X_G,y)$ is Gaussian with a positive-definite covariance common to the cells, with
   blocks $\Sigma_{GG}$, $\sigma_{Gy}$, $\sigma_{yy}$. So $X_G=b_0+b_1W+L_GZ$ with $L_GL_G^\top=\Sigma_{GG}$ and $Z$
   standard normal, and given $(W,X_G)$, $y$ is normal with mean $m(W)+d^\top(X_G-b_0-b_1W)$,
   $d=\Sigma_{GG}^{-1}\sigma_{Gy}$, and variance $\tau^2=\sigma_{yy}-\sigma_{yG}\Sigma_{GG}^{-1}\sigma_{Gy}>0$. Put
   $e:=\{y-m(W)-d^\top L_GZ\}/\tau$. Given $W$, $(Z,e)$ is standard normal in every cell, so $(Z,e)$ is independent of
   $W$ and $e$ is independent of $(W,Z)$.
2. *Design of (FG).* $x_{\mathcal C}=(W,X_G)=B_n^\top w+L_n^\top z$ with $w=(1,W)^\top$, $k=1$, $z=Z$: the first
   coordinate is $W$ and the others are $b_0+b_1W+L_GZ$. $\lvert W\rvert\le1$.
3. *The projection residual.* Let $h:=m-\operatorname{proj}m$, the $L^2(P_W)$-projection being onto the affine
   functions of $W$. Then $Eh(W)=0$, $E[Wh(W)]=0$, and $E[X_Gh(W)]=E[(b_0+b_1W)h(W)]+L_GE[Z]Eh=0$. Also $e$ is centred
   and independent of $(W,X_G)$. Since
   $y=\{\operatorname{proj}m(W)+d^\top(X_G-b_0-b_1W)\}+h(W)+\tau e$, where the bracket is affine in the candidates and
   $h(W)+\tau e$ is uncorrelated with $1$ and with every candidate, uniqueness of the best linear predictor (A9″) gives
   $\varepsilon_{\mathcal C}=h(W)+\tau e$ and $\sigma_{\mathcal C}^2=Eh^2+\tau^2$. So $U=V+a_ne$ with
   $V=h(W)/\sigma_{\mathcal C}$, $a_n=\tau/\sigma_{\mathcal C}$, $e$ independent of $(W,V,Z)$, $E[wU]=0$, $EU^2=1$.
4. *Constants.* With the constant $\frac12(\max m+\min m)$ as competitor, $Eh^2\le(\max m-\min m)^2/4\le C_0^2\tau^2/4$.
   So $a_n\ge a_0:=(1+C_0^2/4)^{-1/2}$. And $\pi_{\min}\max_uh(u)^2\le Eh^2$, so
   $\lvert V\rvert\le C_0\tau/(2\sqrt{\pi_{\min}}\sigma_{\mathcal C})\le C_0/(2\sqrt{\pi_{\min}})$. The bound of (FG) on
   $\lVert W\rVert$ and $\lvert V\rvert$ is $\max\{1,C_0/(2\sqrt{\pi_{\min}})\}$. $E[ww^\top]$ has determinant
   $\operatorname{Var}(W)>0$ and trace at most $2$, so $\lambda_{\min}E[ww^\top]\ge c_0:=\operatorname{Var}(W)/2$.

The constants depend only on the three cell probabilities and $C_0$; $b_0,b_1$, the covariance and $m$ may change with
$n$. The conditional mean of the residual, $h(W)$, is nonlinear unless $m$ is affine.

**(c) (FG-H).** By the conventions of Note 5, write $y=c(H)+d^\top x_{\mathcal C}+\tau e$ with $e\sim N(0,1)$ independent
of $(H,x_{\mathcal C})$, and $H$ independent of $x_{\mathcal C}$. Then $c(H)-Ec(H)$ and $e$ are uncorrelated with the
candidates, so $\varepsilon_{\mathcal C}=h(H)+\tau e$, $h(H):=c(H)-Ec(H)$, and
$\sigma_{\mathcal C}^2=\operatorname{Var}c(H)+\tau^2$. This is (FG) with $k=0$: $w\equiv1$, $E[ww^\top]=1$, $c_0=1$;
$x_{\mathcal C}=m_n+\Sigma_n^{1/2}z$; $V=h(H)/\sigma_{\mathcal C}$; $a_n=\tau/\sigma_{\mathcal C}$; $z$ independent of
$(V,e)$; $EU=0$, $EU^2=1$. With $R_c:=\max c-\min c\le C_0\tau$: $\lvert h\rvert\le R_c$, so $\lvert V\rvert\le C_0$;
$\operatorname{Var}c(H)\le R_c^2/4$, so $a_n\ge a_0:=(1+C_0^2/4)^{-1/2}$. No bound on the level probabilities is needed.
The number of levels is not used either; only the range bound is. $\blacksquare$

### 5.7 (FJ) implies (K): the Fourier bound

Assume (FJ): $x_{\mathcal C}=m_n+\Sigma_n^{1/2}z$, $z$ standard normal; $U$ independent of $x_{\mathcal C}$ with a fixed
law, density $f\le\lVert f\rVert_\infty<\infty$, support in $[-c_U,c_U]$, $EU=0$, $EU^2=1$,
$\Sigma_\xi:=\operatorname{Cov}(U,U^2)$ nonsingular.

**Step 1.** §5.1 with $k=0$, $H_W=\mathbf 1$, $O=\mathbf 1/\sqrt n$, $r=1$, $d=n-1$ ($Z$ is independent of $U$). So
$t=T_n:=n^{-1/2}\sum_iU_i$ and, with $V_n:=n^{-1/2}\sum_i(U_i^2-1)$,
$v=(\sqrt n\,V_n+1-T_n^2)/\sqrt{2(n-1)}$. The map $(T_n,V_n)\mapsto(t,v)$ is a bijection of $\mathbb R^2$ with Jacobian
determinant $\sqrt{n/(2(n-1))}\ge1/\sqrt2$, so the density of $(t,v)$ is at most $\sqrt2$ times the supremum of the
density of $(T_n,V_n)$.

**Step 2 (Fourier bound; self-contained, Prover-A's route).** Let $\xi_i:=(U_i,U_i^2-1)$, $\phi(z):=Ee^{\mathrm iz\cdot\xi}$,
$z\in\mathbb R^2$, and $M_f:=\lVert f\rVert_\infty$. The only analytic facts used are Fubini's theorem and the Gaussian
integral $\int_{\mathbb R^2}e^{\mathrm iz\cdot x-\epsilon\lVert z\rVert^2/2}dz=(2\pi)^2k_\epsilon(x)$, where $k_\epsilon$ is the
density of $N_2(0,\epsilon I)$.

*(2a) The sum of three terms has a bounded density.* $(U_1,U_2,U_3)$ has a density bounded by $M_f^3$ on
$\mathbb R^3$. Take orthonormal coordinates $(x,z_1,z_2)$ with $x=(u_1+u_2+u_3)/\sqrt3$, and polar coordinates
$(r,\omega)$ for $(z_1,z_2)$. Then $(\sum_iU_i,\sum_iU_i^2)=(\sqrt3x,\ x^2+r^2)=:(\mathsf s,\mathsf q)$, the volume element
is $dx\,r\,dr\,d\omega$, and $d\mathsf s\,d\mathsf q=2\sqrt3\,r\,dx\,dr$. So for every Borel set $E\subseteq\mathbb R^2$,
$P\{(\mathsf s,\mathsf q)\in E\}\le M_f^3\cdot2\pi\cdot\lvert E\rvert/(2\sqrt3)$: the sum $\xi_1+\xi_2+\xi_3$ (a shift of
$(\mathsf s,\mathsf q)$) has a density bounded by $M_3:=\pi M_f^3/\sqrt3$. *This uses the bounded density only.*

*(2b) $I_6:=\int\lvert\phi\rvert^6\le(2\pi)^2M_3$.* Let $Y,Y'$ be independent copies of $\xi_1+\xi_2+\xi_3$. Then $Y-Y'$
has characteristic function $\lvert\phi\rvert^6\ge0$ and a density $h$ bounded by $M_3$ (a density bounded by $M_3$
convolved with a probability law). For $\epsilon>0$, by Fubini and the Gaussian integral,
$$\int e^{-\epsilon\lVert z\rVert^2/2}\lvert\phi(z)\rvert^6dz=E\int e^{\mathrm iz\cdot(Y-Y')-\epsilon\lVert z\rVert^2/2}dz=(2\pi)^2E\,k_\epsilon(Y-Y')=(2\pi)^2\!\int k_\epsilon h\le(2\pi)^2M_3 .$$
Let $\epsilon\downarrow0$ (monotone convergence).

*(2c) $\rho_\delta:=\sup_{\lVert z\rVert\ge\delta}\lvert\phi(z)\rvert<1$ for every $\delta>0$.* $\lVert\xi\rVert\le c_\xi:=c_U+c_U^2+1$,
so $\lvert\phi(z)-\phi(z')\rvert\le c_\xi\lVert z-z'\rVert$. If $\lvert\phi(z_m)\rvert\ge\eta>0$ along a sequence with
$\lVert z_m\rVert\to\infty$, then $\lvert\phi\rvert\ge\eta/2$ on the balls of radius $\eta/(2c_\xi)$ around the $z_m$, and
infinitely many of these are disjoint, which contradicts $I_6<\infty$. So $\phi(z)\to0$ at infinity. If
$\lvert\phi(z)\rvert=1$ for some $z\ne0$, then $z_1U+z_2U^2$ takes values in a countable set almost surely; the set of
$u$ with $z_1u+z_2u^2$ in a countable set is countable, so it has probability zero under a density. Hence
$\lvert\phi\rvert<1$ off the origin, $\phi$ is continuous, and the supremum over a compact annulus is attained.
*This uses the density and, for the Lipschitz bound, the bounded support.*

*(2d) Near the origin.* $E\xi=0$, so
$\lvert\phi(z)-1+\frac12z^\top\Sigma_\xi z\rvert\le E\lvert z\cdot\xi\rvert^3/6\le c_\xi^3\lVert z\rVert^3/6$. Let
$\lambda_-,\lambda_+$ be the extreme eigenvalues of $\Sigma_\xi$ and
$\delta_0:=\min\{3\lambda_-/(2c_\xi^3),(2/\lambda_+)^{1/2}\}$. For $\lVert z\rVert\le\delta_0$:
$0\le1-\frac12z^\top\Sigma_\xi z$ and $c_\xi^3\lVert z\rVert^3/6\le\frac14z^\top\Sigma_\xi z$, so
$\lvert\phi(z)\rvert\le1-\frac14z^\top\Sigma_\xi z\le e^{-\lambda_-\lVert z\rVert^2/4}$.
*This uses the nonsingular covariance of $(U,U^2)$.*

*(2e) The density of $(T_n,V_n)$.* Its characteristic function is $\phi_n(z):=\phi(z/\sqrt n)^n$. For $n\ge6$, with
$\rho:=\rho_{\delta_0}$,
$$\int\lvert\phi_n(z)\rvert dz\le\int e^{-\lambda_-\lVert z\rVert^2/4}dz+n\int_{\lVert w\rVert>\delta_0}\lvert\phi(w)\rvert^ndw\le\frac{4\pi}{\lambda_-}+I_6\sup_{n\ge6}n\rho^{n-6}=:I_{\rm FJ}<\infty .$$
Let $\mu_n$ be the law of $(T_n,V_n)$. For $\epsilon>0$ the law $\mu_n*N_2(0,\epsilon I)$ has the density
$p_\epsilon(x)=E\,k_\epsilon(x-(T_n,V_n))=(2\pi)^{-2}\int e^{\mathrm iz\cdot x}\phi_n(-z)e^{-\epsilon\lVert z\rVert^2/2}dz$ (the
Gaussian integral and Fubini), so $p_\epsilon\le I_{\rm FJ}/(2\pi)^2$. For a continuous $\psi\ge0$ with compact support,
$\int\psi\,p_\epsilon=E\,\psi((T_n,V_n)+\sqrt\epsilon\,\mathsf g)\to\int\psi\,d\mu_n$ as $\epsilon\downarrow0$ ($\mathsf g$ standard
normal, independent), because $\psi$ is bounded and uniformly continuous; so
$\int\psi\,d\mu_n\le\{I_{\rm FJ}/(2\pi)^2\}\int\psi$. Taking increasing limits of such $\psi$ gives
$\mu_n(\mathsf O)\le\{I_{\rm FJ}/(2\pi)^2\}\lvert\mathsf O\rvert$ for every open set $\mathsf O$, hence for every Borel set by outer
regularity of Lebesgue measure. So $\mu_n$ is absolutely continuous with a density bounded by $I_{\rm FJ}/(2\pi)^2$.
With Step 1, for $n\ge6$ the density of $(t,v)$ is at most
$C_p^{\rm FJ}:=\sqrt2\,I_{\rm FJ}/(4\pi^2)$, which depends only on the law of $U$.
*The fixed law is used here: $M_f$, $c_U$, $\rho$, $\lambda_\pm$ do not change with $n$.*

**Step 3.** Lemma 5.3 with $k=0$ (the reference is the same as for (FG) with $k=0$).

**Step 4.** $\lvert U\rvert\le c_U$ and $U^2-1\in[-1,c_U^2-1]$. By Hoeffding's inequality,
$P\{\lvert T_n\rvert>R\}\le2e^{-R^2/(2c_U^2)}$ and
$P\{\lvert\sum_i(U_i^2-1)\rvert>\frac34R\sqrt n\}\le2e^{-9R^2/(8c_U^4)}$; the reduction of $\{\lvert v\rvert>R\}$ to the
second event is step (3) of Lemma 5.4 with $r=1$. So $P\{(t,v)\notin\mathsf R\}\le4e^{-c_t^{\rm FJ}R^2}$,
$c_t^{\rm FJ}:=\min\{1/(2c_U^2),9/(8c_U^4)\}$, for $1\le R\le\sqrt n/8$, $n\ge64$. *This uses the bounded support.*

**Step 5.** As §5.5, with $(C_p^{\rm FJ},c_t^{\rm FJ},C_t=4)$ and no $\mathcal W$-term: (K) holds with
$\gamma=c_t^{\rm FJ}/(5+c_t^{\rm FJ})$ and constants that depend only on the law of $U$. This proves Proposition
5.1(d). $\blacksquare$

*Why a bounded density is not enough.* Let $U$ be a standardised $t_3$ variable, $U=\mathsf T/\sqrt3$ with $\mathsf T$
Student with three degrees of freedom; its density is bounded. The density of $\mathsf T$ is
$\frac{2}{\pi\sqrt3}(1+\mathsf t^2/3)^{-2}\ge\frac{9}{2\pi\sqrt3}\mathsf t^{-4}$ for $\mathsf t^2\ge3$, so
$P(\lvert\mathsf T\rvert>\mathsf y)\ge\frac{\sqrt3}\pi\mathsf y^{-3}$ for $\mathsf y\ge\sqrt3$, and $P(U^2>x)\ge x^{-3/2}/(3\pi)$ for
$x\ge1$. Hence, with $\pi_n:=P(U^2>2n)$ and $n\pi_n\le1$,
$$P\Big\{\sum_iU_i^2>2n\Big\}\ge P\Big\{\max_iU_i^2>2n\Big\}=1-(1-\pi_n)^n\ge\tfrac12n\pi_n\ge c\,n^{-1/2},\qquad c:=\frac1{6\pi\,2^{3/2}} .$$
The statistic $\sum_iU_i^2=\sigma^{-2}\lVert y-\alpha\mathbf 1-X\beta\rVert^2$ is a function of $H_n$. Under the reference it
is $\chi^2_n$, and $P(\chi^2_n>2n)\le e^{-n/8}$ ([P3] `lem:chi`(a) with $x=n/8$, since $n+2n/\sqrt8+n/4\le2n$). So the
event has probability at least $c\,n^{-1/2}$ under the data and at most $e^{-n/8}$ under the reference, and (K)
fails. In the proof above it is Step 4 that fails. Bounded support is used in Step 4 and, through $c_\xi$, in (2c)
and (2d).

### 5.8 The two failures named in "Limits of Part II"

These show that (K) is not available in two situations. They are failures of the transfer device; they do not show
that the posterior misbehaves there.

**(L1) Jointly Gaussian candidates, a fixed independent lattice residual.** Let $U$ be independent of $x_{\mathcal C}$
with a fixed law on $a+h\mathbb Z$ ($EU=0$, $EU^2=1$). The first row of $H_n$ gives $\bar x$ and $\bar y$, and
$\sum_iU_i=n(\bar y-\alpha-\bar x^\top\beta)/\sigma$ is a function of $H_n$ and of the fixed $(\alpha,\beta,\sigma)$. Let
$B:=\{n(\bar y-\alpha-\bar x^\top\beta)/\sigma\in na+h\mathbb Z\}$. Then $P_n^H(B)=1$, while under $G_n$ the statistic is
$\sum_ig_i\sim N(0,n)$ and $G_n^H(B)=0$. (K) would give $1\le C_Ke^{-c_Kn}$, false for large $n$. $\square$

**(L2) I.i.d. sign designs with $p\ge2n$, a fixed independent residual with $EU^4\ne3$** (rank and measurability steps
from Prover-A). Let the entries of $X$ be i.i.d. uniform signs and $U$ independent of $X$ with a fixed law, $EU=0$,
$EU^2=1$, $EU^4\in[0,\infty]$, $EU^4\ne3$.
1. *Gram matrices.* If two $n\times(p+2)$ matrices have the same Gram matrix, one is the image of the other under an
   orthogonal $Q$ acting on the left (equal Gram matrices define an isometry between the two column spans; extend it).
2. *Row space.* By Odlyzko's theorem (round-1 item 14, VERIFIED): for $n$ i.i.d. uniform sign vectors of length $p$ with
   $n\le p-10p/\log p$, the probability that their span contains a sign vector other than $\pm$ the $n$ vectors is
   $4\binom n3(3/4)^p+O((7/10)^p)$. With $p\ge2n$ the condition holds for large $n$ and the probability tends to $0$.
3. *Full row rank.* A subspace of $\mathbb R^p$ of dimension $j$ contains at most $2^j$ sign vectors (some $j$
   coordinates determine a point of the subspace). Exposing the rows one at a time, the probability that row $j+1$
   lies in the span of the first $j$ is at most $2^{j-p}$, so the rows are linearly dependent with probability at most
   $\sum_{j<n}2^{j-p}\le2^{n-p}\to0$. Let $\mathcal O_n$ be the event that the rows of $X$ are linearly independent and
   the only sign vectors in their span are $\pm$ the rows.
4. *Rigidity.* On $\mathcal O_n$ let $[\mathbf 1,X',y']$ be any matrix with Gram matrix $nH_n$ and $X'$ a sign matrix.
   By 1, $[\mathbf 1,X',y']=Q[\mathbf 1,X,y]$. Each row of $X'=QX$ is a sign vector in the row space of $X$, hence
   $\pm$ a row of $X$; by linear independence each row of $Q$ has a single nonzero entry $\pm1$, so $Q$ is a signed
   permutation matrix, and $Q\mathbf 1=\mathbf 1$ makes every sign $+$. So $y'-\alpha\mathbf 1-X'\beta=\sigma QU$ is a
   permutation of $\sigma U$.
5. *A measurable statistic.* Enumerate the finitely many $n\times p$ sign matrices in a fixed order. Given a value of
   $H_n$, take the first sign matrix $X'$ of full row rank with $[\mathbf 1,X']^\top[\mathbf 1,X']$ equal to the
   corresponding block of $nH_n$ and for which $y':=(X'X'^\top)^{-1}X'\mathsf c$, with $\mathsf c$ the block $X^\top y$ of
   $nH_n$, satisfies $X'^\top y'=\mathsf c$ and reproduces the two remaining entries $\mathbf 1^\top y$, $y^\top y$ (with
   full row rank, $y'$ is the only vector with $X'^\top y'=\mathsf c$); put $\mathsf T:=n^{-1}\sum_i\{(y'_i-\alpha-x_i'^\top\beta)/\sigma\}^4$, and
   $\mathsf T:=0$ if there is none. $\mathsf T$ is a measurable function of $H_n$, and by 4, $\mathsf T=n^{-1}\sum_iU_i^4$
   on $\mathcal O_n$.
6. *The separating event.* If $EU^4<\infty$ let $B:=\{\lvert\mathsf T-3\rvert>\frac12\lvert EU^4-3\rvert\}$; if $EU^4=\infty$
   let $B:=\{\mathsf T>4\}$. By the weak law of large numbers for i.i.d. variables with a finite mean (for $EU^4=\infty$, applied to $U^4\wedge c$ with
   $E[U^4\wedge c]>4$) and $P(\mathcal O_n)\to1$, $P_n^H(B)\to1$. Under $G_n$ the design is the same, $\mathcal O_n$ has
   the same probability, and $\mathsf T=n^{-1}\sum_ig_i^4\to3$ on it, so $G_n^H(B)\to0$. This contradicts (K). $\square$

---

## 6. The Remarks of the statement

1. **Remark 1.** Under A9′ the data have the law of $G_n$, so $P_n^H=G_n^H$ and (K) holds with $C_K=\gamma=1$; Part II
   is then Cor M1 itself.
2. **Remark 2.** *(a) The full-cap case.* If $\bar m_n\ge\min\{p,\lfloor n/2\rfloor\}$ then $\Omega^w=\Omega$ and $\Pi^w=\Pi$
   (§0.2); since $\bar m_n\le c_w\log n$, this needs $p\le c_w\log n$ (for large $n$). Part I is then a statement
   about the method's posterior. Example (council CA): $p=\bar m_n=2$, independent standard Gaussian candidates and an
   independent fair-sign residual $U$, with $y=x_1+U$; then $\Pi^w=\Pi$, Part I applies with $K=\varkappa=1$, and (K) fails by (L1).

   *(b) The bridge inequality.* For every event $E$ of models and parameters,
   $$\Pi(E)=\Pi(E\mid\lvert S\rvert\le\bar m_n)\,\Pi(\lvert S\rvert\le\bar m_n)+\Pi(E,\lvert S\rvert>\bar m_n)\le\Pi^w(E)+\Pi(\lvert S\rvert>\bar m_n).\tag{6.1}$$
   Nothing in §§2–3 bounds the last term. The size statement used for it is the following (signed proposal, §2.5).
   **(SZ; $C$)** for a law of the data and a fixed $C\ge1$: for every fixed $M'\ge1$ there is $n_{\rm sz}(M')$ with
   $P^*[\Pi\{\lvert S\rvert>CM'\log n\mid D_n^{\mathcal C}\}>n^{-M'}]\le n^{-M'}$ for all $n\ge n_{\rm sz}(M')$ (failure
   convention of the Setting).

   **Lemma 6.1 (the reference satisfies (SZ)).** Assume A9″, A10 and the candidate A3–A6. Then (SZ; $C_{\rm sz}$) holds
   for $G_n$ with $C_{\rm sz}:=\{s(A+2)+9\}/\log2+1$, $s=s_{\mathcal C}$. In particular (SZ) holds under A9′.

   *Proof.* By Lemma 4.1, $G_n$ satisfies A1–A6 of [LS]. Fix $M'\ge1$, put $t:=(M'+1)\log n$ and
   $m:=\lfloor C_{\rm sz}M'\log n\rfloor$.
   - *Unit noise.* L-SCALE item 1 with $(a,\sigma)=(\alpha,\sigma)$ of the reference: the model marginal is unchanged,
     so the event in (SZ) is the same for the reduced data, which satisfy A1 with unit noise (L-SCALE item 5; this is
     [D] §6, Step 1).
   - *Design event.* L-DES §3 with $q=q_n(1)$ (the level $M=1$ is admissible, L-DES §5), for
     $n\ge\max\{3,2s,n_B(s,A,L),n_{C_q+1}\}$: by (P$^+$), $P(\mathcal E^+_{\rm des}(q_n(1))^c)\le5n^Ae^{-c_2n/L^4}$ (A4 at the
     window, $s_0\le q_n(1)$); on the event, by (i) and (iv)′ (A5 at the window, A6): $p_{\rm ret}=p\ge2$, the
     standardised design has centred columns of squared norm $n-1$, $\operatorname{supp}\theta^*=S_0$,
     $\lVert\mu\rVert^2\le nM_E$ and $\lVert\theta^*\rVert^2\le nM_C$. Also $s_0\le\min\{p,\lfloor n/2\rfloor\}$, so
     $S_0\in\Omega$. (These are the design events of [D] §6, Step 4, at the level $1$.)
   - *Size tail for a fixed design.* L-SIZE-S@1.0, explicit form (`Dept/wave2/shared/L-SIZE.md` §3.1;
     `W3-DIST/work/C_size/S.md` l.31–44): for a fixed design as above, truth $y^r=\alpha^*\mathbf 1+f+\varepsilon$ with
     Gaussian noise of variance $\sigma_*^2=1$, $\lVert\mu\rVert^2\le nM$, and a design-measurable reference
     $T\in\Omega$, $\vartheta$ with $B_T(\vartheta)\le B$: for every $t>0$ and every integer $m$ with
     $$\log R^T_m+\tfrac12\log D_T+\tfrac12\log n+C_S(1+\sqrt t+t/\sqrt n)\le-2t,\tag{S-hyp}$$
     $P_\varepsilon[\pi(\lvert S\rvert>m)>e^{-t}]\le5e^{-t}+4e^{-c_Bn}$, with $C_S$, $c_B$ depending only on $(M,B)$. Apply
     it on the design event with $f=X^r\beta$, $M=M_E$, $T=S_0$, $\vartheta=\theta^*_{S_0}$: then $X_T\vartheta=\mu$ and
     $B_T(\vartheta)=(\lVert\mu\rVert^2+\lVert\theta^*\rVert^2)/n\le M_E+M_C=B$.
   - *(S-hyp) holds for this $m$.* By [P1] `lem:prior`(c), (d), $R^{S_0}_m\le4(2p)^{s_0}2^{-m}$, and
     $D_{S_0}\le(n+1)^{s_0}$ (D2). For $n\ge n_1(M',C_S)$: $C_S(1+\sqrt t+t/\sqrt n)\le t$. So (S-hyp) follows from
     $m\log2\ge\log4+s\log(2p)+\frac s2\log(n+1)+\frac12\log n+3t$. With $p\le n^A$, $\log4\le2\log n$ and
     $\log(n+1)\le2\log n$, the right side is at most $\{s(A+2)+5.5+3M'\}\log n\le\{s(A+2)+9\}M'\log n$, and
     $m\ge C_{\rm sz}M'\log n-1\ge\{s(A+2)+9\}M'\log n/\log2$.
   - *Probability.* $\lvert S\rvert$ is an integer and $m\le C_{\rm sz}M'\log n$, so
     $\{\lvert S\rvert>C_{\rm sz}M'\log n\}\subseteq\{\lvert S\rvert>m\}$; and $e^{-t}=n^{-M'-1}\le n^{-M'}$. The noise is
     independent of the design (A1). Let $\mathsf h(\xi,\varepsilon)$ be the indicator of
     $\{\pi(\lvert S\rvert>m)>e^{-t}\}$ for a raw design $\xi$ in the design event, and $0$ off it; it is jointly
     measurable, and by independence and Fubini its expectation is at most $5e^{-t}+4e^{-c_Bn}$. Adding the complement
     of the design event,
     $P[\Pi\{\lvert S\rvert>C_{\rm sz}M'\log n\mid D_n\}>n^{-M'}]\le5n^{-M'-1}+4e^{-c_Bn}+5n^Ae^{-c_2n/L^4}\le n^{-M'}$ for
     $n\ge n_{\rm sz}(M')$. On the design event the data are in the proof domain almost surely (the response is
     constant with probability zero under A1), so the failure convention adds nothing. Under A9′ the data have the law
     of $G_n$. $\square$

   The registered form of the same lemma ([DIST] Lemma S, `claims.tsv:493`) has $Ce^{-t}+Ce^{-cn}$ on the range
   $1\le t\le n^{1-\kappa_0}$; with it the proof is the same, with $C$ in place of $5$ and $4$. The size tail of [X] §4
   is the instance of this lemma inside Lemma X; it is not used here, because it is a statement on the events of that
   proof and not a lemma with its own hypotheses.

   *A second derivation (Prover-A's; a cross-check, not the proof).* The same bound follows from the Gaussian core
   itself. After [D] §6 Step 1, take $t=DM'\log n$ with a fixed $D\ge2$ at least the level constant of [X] §0, and
   the design window of [D] at the level $C_{\star,D}^2DM'$ ([D] §6 Steps 0–2, 4). On that design event, [X] §4
   gives $\pi(\lvert S\rvert>m_n(t))\le e^{-3t/2}$ on the events $\mathcal E_t\cap\mathcal F_1$ of the proof of Lemma X,
   which fail with conditional probability at most $5e^{-t}+e^{-t}$ ([X] §2, §4), where
   $m_n(t)=\min\{K_{\rm cap},s_0+\lceil(s_0\log(2p)+\frac{s_0+2}2\log(n+1)+3t)/\log2\rceil\}$ ([DIST] l.67–68). Then
   $m_n(t)\le C'_{\rm sz}M'\log n$ with $C'_{\rm sz}=s+1+\{s(A+1)+s+2+3D\}/\log2$, $e^{-3t/2}\le n^{-M'}$, and
   $6n^{-DM'}+5n^Ae^{-c_2n/L^4}\le n^{-M'}$ for large $n$. This route uses the events and the bounds of [X] §2 and §4
   from inside the proof of Lemma X, so under the rule of §0 it is recorded as a check of Lemma 6.1 and is not relied
   on. The two constants differ; (SZ) only asks for some fixed constant.

   **Lemma 6.2 ((SZ) under (K)).** Assume the hypotheses of Lemma 6.1 and (K). Then for every fixed $\eta<\gamma$,
   (SZ; $C_{\rm sz}/\eta$) holds for the data. Under the qualitative comparison of Remark 5(b) only the version in
   probability holds: $P^*[\Pi\{\lvert S\rvert>C_{\rm sz}M'\log n\mid D_n\}>n^{-M'}]\to0$ for every fixed $M'\ge1$.

   *Proof.* The loss $\Pi\{\lvert S\rvert>c\mid D_n\}$ is a function of $H_n$, the same in the two experiments (as
   $\Psi_2$ in Lemma 4.2). Let $M'':=M'/\eta$. By Lemma 6.1 the event
   $B:=\{\Pi(\lvert S\rvert>C_{\rm sz}M''\log n\mid D_n)>n^{-M''}\}$ has $G_n^H(B)\le n^{-M''}$. By (K),
   $P_n^H(B)\le C_Kn^{-\gamma M'/\eta}+C_Ke^{-c_Kn}\le n^{-M'}$ for large $n$, because $\gamma/\eta>1$. Since
   $n^{-M'}\ge n^{-M''}$, the event of (SZ; $C_{\rm sz}/\eta$) at level $M'$ is contained in $B$. The second claim is
   the same argument with Remark 5(b) in place of (K). $\square$

   **Proposition 6.3 (the bridge, with its exact levels).** Let the hypotheses of Part I hold, let (SZ; $C$) hold for
   the law of the data, and let $\Pi^w$ be taken with a cap $\bar m_n\ge CM'\log n$ for the level $M'$ named below
   (so $c_w\ge CM'$).
   - **(i)** Fix $M\ge M_0$ and a fixed $M'\ge1$ with $M'>c_HM$ ($M_0$, $c_H$ of Part I(i); they do not depend on
     $c_w$). Then $P^*[\Pi\{d_H(f,f_0)>\epsilon_n\mid D_n^{\mathcal C}\}>n^{-c_HM}]\le n^{-c_HM}$ for all large $n$.
   - **(ii)** With $M'=1$: the conclusions of Part I(ii)(a) and (b) hold for $\Pi$, $\mathrm{PIP}_j$, HPM and MPM, with
     the rate $r_{n,\varkappa}$.

   *Proof.* (i) By (6.1) with $E=\{d_H(f,f_0)>\epsilon_n\}$ and $\bar m_n\ge CM'\log n$:
   $\Pi(E)\le\Pi^w(E)+\Pi(\lvert S\rvert>CM'\log n)$. On the good event of §2.8, $\Pi^w(E)\le5n^{-4c_HM}$; on the good
   event of (SZ; $C$), the second term is at most $n^{-M'}$. For large $n$, $5n^{-4c_HM}+n^{-M'}\le n^{-c_HM}$, because
   $M'>c_HM$. The two failure probabilities add to at most $10n^{-4c_HM}+n^{-M'}\le n^{-c_HM}$ for large $n$.
   (ii) By (6.1), $\Pi(S\not\supseteq J_n)\le\Pi^w(S\not\supseteq J_n)+\Pi(\lvert S\rvert>C\log n)$ and
   $1-\Pi(S_0)\le1-\Pi^w(S_0)+\Pi(\lvert S\rvert>C\log n)$. With probability at least $1-n^{-1}$ the last term is at most
   $n^{-1}\le r_{n,\varkappa}$. Add §3.5. The PIP bound and the HPM and MPM claims follow from (D7) applied to $\Pi$. $\square$

   *In probability (Prover-A).* If only the in-probability size bound of Lemma 6.2 is available, the same two
   additions give (ii), and give (i) in the form $P^*[\Pi\{d_H(f,f_0)>\epsilon_n\mid D_n^{\mathcal C}\}>n^{-c_HM}]\to0$.

   The signed §2.5 writes $M'=\max\{1,c_HM\}$ for (i); the proof needs the strict inequality $M'>c_HM$ (§10 item 1).
   §2.5 is not part of the statement of §A.

   *(c) What is known.* (SZ) is known under A9′ (Lemma 6.1) and under (K) (Lemma 6.2), and under no other condition
   in this file; in particular not under (R1)–(R2) alone. Under A9′ the bridge returns Cor M1, and under (K) it
   returns conclusions that Part II already gives directly, with a smaller exponent. So the bridge adds no new case;
   it records how Part I would reach $\Pi$ if a size bound became available. *Theorem 5* takes the method's posterior
   $\Pi$ as its input; it chains to Part I only in the full-cap case (a), and otherwise only through this bridge.
3. **Remark 3.** §0.3; the thresholds are $n_0(M)$ of §2.8 and $n_\varepsilon$, $n_\beta$ of §3.5.
4. **Remark 4.** Proposition 4.3(ii).
5. **Remark 5(a) (local departure).** Let the density of $U$ given $x$ be $\phi(z)[1+n^{-1/2}h(x,z)]$ with
   $\lvert h\rvert\le\frac12$ and $\int\phi h=\int z\phi h=\int(z^2-1)\phi h=0$ for every $x$. Then $E[U\mid x]=0$ and
   $E[U^2\mid x]=1$, so $(\alpha,\beta,\sigma)$ are the projection parameters and $G_n$ is the reference. The
   likelihood ratio of the data against $G_n$ is $\Lambda=\prod_i[1+n^{-1/2}h(x_i,g_i)]$, and
   $E_G\Lambda^2=\prod_iE[1+n^{-1}h^2]\le(1+\frac1{4n})^n\le e^{1/4}$ (the cross term vanishes). By Cauchy–Schwarz, for
   every event $B$ of the data, $P(B)=E_G[\Lambda\mathbf 1_B]\le e^{1/8}G(B)^{1/2}$: (K) holds with $\gamma=\frac12$,
   $C_K=e^{1/8}$, on any admissible design.
   **Remark 5(b) (fourth-moment variant).** Replace $\lvert V\rvert\le C_0$ in (FG) (defined in §5) by $\sup_nEU^4\le C_4$. §5.1–§5.3 do
   not use the bound on $V$. In Lemma 5.4, step (1) is unchanged; in (2), Chebyshev gives
   $P\{\lVert t\rVert>R,\mathcal W\}\le\frac{2}{c_0R^2}E\lVert wU\rVert^2\le\frac{2(1+C_0^2)}{c_0R^2}$; in (3),
   $P\{\lvert\sum_i(U_i^2-1)\rvert>\frac34R\sqrt n\}\le16C_4/(9R^2)$. So
   $P_n^H(B)\le Ce^{5R^2}G_n^H(B)+C/R^2+Ce^{-cn}$ for $1\le R\le\sqrt n/8$. If $G_n^H(B_n)\to0$, choose $R_n\to\infty$
   with $e^{5R_n^2}G_n^H(B_n)\to0$: then $P_n^H(B_n)\to0$. This transfers II(ii) (choose $R$ with $C/R^2\le\varepsilon/3$,
   then $\varepsilon'$ with $Ce^{5R^2}\varepsilon'\le\varepsilon/3$) and gives II(i) in the form
   $P^*[\Pi\{d_H>\epsilon_n\mid D_n\}>n^{-c_H^{\rm ref}M}]\to0$. It does not give the polynomial bound.
   **Remark 5(c) (the wider (FG)).** (FG) is the family defined in §5; apply Proposition 5.1(a) and Proposition 4.3.

---

## 7. The counterexample: the bound in (R2) cannot be dropped from Part I(ii)(b)

The family is Prover-A's; the signed example of the proposal (§2.4, §4.2) is its member $A=1$, $q=\frac14$, $v=3$.

**Law.** Fix $A\ge1$, $v>1$ and $q\in(0,1/v)$, and let $p=\lfloor n^A\rfloor$. The rows are i.i.d.; within a row
$B\sim\operatorname{Bernoulli}(q)$, $\mathsf{sg}$ a fair sign, $x_1,Z_2,\dots,Z_p$ standard normal, all independent;
$$x_j:=BZ_j/\sqrt q\ (j\ge2),\qquad u:=h(B)\,\mathsf{sg},\quad h(1)=\sqrt v,\ h(0)=\sqrt{(1-qv)/(1-q)},\qquad y:=x_1+u .$$

**Lemma 7.1 (the hypotheses).** $Eu^2=1$ and $E[u\mid x]=0$, so $\beta^{\mathcal C}=e_1$, $\alpha_{\mathcal C}=0$,
$\sigma_{\mathcal C}=1$, $\varepsilon_{\mathcal C}=u$, $S_0^{\mathcal C}=\{1\}$, $b^{\mathcal C}_1=1$. The law satisfies A9″;
A10 with $s_{\mathcal C}=1$; A3 with this $A$; A4 with $L=q^{-1/2}$ for every $w$; A5 with $c_\psi=1$; A6 with
$\bar\kappa=1$; A7′(a) and A7′$^\varkappa$(a) for every window, with $\varphi=1$; A7′(b) for every $C_\beta$, from some
$n_\beta$ on; (R1) with $K=\sqrt v$. For every $w$,
$E[(w^\top x)^2u^2]=w_1^2+v\lVert w_{-1}\rVert^2\le v\operatorname{Var}(w^\top x)$, with equality at $w=e_j$, $j\ge2$. So the
display of (R2) holds with the constant $v$ and with no smaller one: (R2) holds if and only if $v<1+1/(2A)$, with
$\varkappa=v$. For $v\ge1+1/(2A)$ only the bound of (R2) fails, and $A(\varkappa-1)=A(v-1)\ge\frac12$.

*Proof.* $Eu^2=qv+(1-q)\frac{1-qv}{1-q}=1$; $\mathsf{sg}$ is a centred sign independent of $(B,x_1,Z)$. The candidates are
centred with unit variances ($E[BZ_j^2]/q=1$) and uncorrelated, so the correlation matrix is the identity, $\zeta=x$,
and $E[x_ju]=0$. Given $B$, $w^\top x\sim N(0,w_1^2+(B/q)\lVert w_{-1}\rVert^2)$, so
$Ee^{rw^\top x}\le e^{r^2\lVert w\rVert^2/(2q)}$ and $\operatorname{Var}(w^\top x)=\lVert w\rVert^2$. $\operatorname{Var}(x^\top\beta)=1$.
$h(0)<1<\sqrt v$, so $Ee^{ru}=E\cosh(rh(B))\le e^{vr^2/2}$. Finally
$E[(w^\top x)^2u^2]=w_1^2Eu^2+\lVert w_{-1}\rVert^2E[Bh(B)^2]/q=w_1^2+v\lVert w_{-1}\rVert^2$. $\square$

**Proposition 7.2.** As $n\to\infty$,
$$\max_{2\le j\le p}\log\frac{\ell(\{1,j\})}{\ell(\{1\})}=\Big\{A(v-1)-\frac12+o_P(1)\Big\}\log n .$$
Consequently:
- **(a)** if $A(v-1)>\frac12$, then $\Pi(S_0^{\mathcal C}\mid D_n)\to0$ in probability, and
  $\Pi^w(S_0^{\mathcal C}\mid D_n)\to0$ in probability for every cap $\bar m_n\ge2$. The conclusion of Part I(ii)(b)
  fails, for $\Pi^w$ and for $\Pi$, although every hypothesis other than the bound of (R2) holds;
- **(b)** at $A=1$, $q=\frac14$, $v=3$ the largest odds of a one-predictor overfit against the target are
  $n^{3/2+o_P(1)}$;
- **(c)** if $A(v-1)<\frac12$ the exponent is negative, as Part I requires. At $A(v-1)=\frac12$ the display gives
  nothing.

This constructs a failure for each strict excess. It does not say that every law with $A(\varkappa-1)>\frac12$ fails,
and it says nothing for a cap that admits no added candidate ($\bar m_n=1$).

*Proof.* Raw columns are written $x_j\in\mathbb R^n$; $\widetilde P_1$ is the projection of $\mathbb R^n$ onto
$\operatorname{span}\{\mathbf 1,x_1\}$; $r:=(I-\widetilde P_1)u$; $N_B:=\sum_iB_i$. Let
$\mathcal F:=\sigma(B_i,\mathsf{sg}_i,x_{i1}:i\le n)$. Given $\mathcal F$, the columns $x_j=B\circ Z_j/\sqrt q$, $j\ge2$, are i.i.d.
$N(0,q^{-1}\operatorname{diag}(B))$. $S_0=\{1\}$, $S=S_j=\{1,j\}$, $\chi^2_j:=\lVert(P_{S_j}-P_{S_0})e\rVert^2$. All
"$o_P$", "$O_P$" are as $n\to\infty$, and "uniformly" means uniformly in $2\le j\le p$. $\mathsf L_n:=(A+1)\log n$.

*(1) Exact score ratio (§0.2).* $w(2)/w(1)=1/(p-1)$, so
$$\log\frac{\ell(S_j)}{\ell(S_0)}=-\log(p-1)-\frac12\log\frac{D_{S_j}}{D_{S_0}}+\nu\log\Big(1+\frac{Q_{S_0}-Q_{S_j}}{2b+Q_{S_j}}\Big).\tag{7.1}$$

*(2) Row quantities.* By Chebyshev's inequality (every variable below has a finite variance; $u^2\le v$): $\sum_iu_i^2/n\to1$, $\hat s_1^2\to1$, $s_y^2\to2$,
$\lVert Cx_1\rVert^2/n\to1$, $N_B/n\to q$ in probability; so $b=O_P(1)$ and $\lVert y_c\rVert^2=Ns_y^2=O_P(n)$. Next,
$\lVert\widetilde P_1u\rVert^2=n\bar u^2+\{(Cx_1)^\top u\}^2/\lVert Cx_1\rVert^2$ has mean $2$ ($u$ is independent of $x_1$,
with i.i.d. centred unit-variance entries), so it is $O_P(1)$, and $\lVert r\rVert^2=\lVert u\rVert^2-\lVert\widetilde P_1u\rVert^2=n(1+o_P(1))$.
Let $\mathsf s_n^2:=(nq)^{-1}\sum_iB_ir_i^2$. Since
$\lvert(\sum_iB_ir_i^2)^{1/2}-(\sum_iB_iu_i^2)^{1/2}\rvert\le\lVert\widetilde P_1u\rVert$ and
$(nq)^{-1}\sum_iB_iu_i^2\to E[Bu^2]/q=v$: $\mathsf s_n^2\to v$ in probability.

*(3) Column quantities, uniformly.* Given $\mathcal F$: $\lVert x_j\rVert^2\sim\chi^2_{N_B}/q$;
$n\bar x_j^2\sim\{N_B/(nq)\}\chi^2_1$; and $(Cx_1)^\top x_j$ is centred normal with variance
$q^{-1}\sum_iB_i(Cx_1)_i^2\le\lVert Cx_1\rVert^2/q$. By [P3] `lem:chi`(a) with $x=\mathsf L_n$, the bound
$P(\lvert g\rvert>\sqrt{2\mathsf L_n})\le2e^{-\mathsf L_n}$ and a union bound over $p\le n^A$ columns, with conditional
probability at least $1-6/n$, for every $j\ge2$:
$$\lvert q\lVert x_j\rVert^2-N_B\rvert\le2\sqrt{N_B\mathsf L_n}+2\mathsf L_n,\qquad n\bar x_j^2\le2\mathsf L_n/q,\qquad\lvert(Cx_1)^\top x_j\rvert\le\lVert Cx_1\rVert\sqrt{2\mathsf L_n/q}.$$
With (2), uniformly: $\lVert x_j\rVert^2=n(1+o_P(1))$; $\lVert Cx_j\rVert^2=\lVert x_j\rVert^2-n\bar x_j^2=n(1+o_P(1))$;
$$\lVert(I-\widetilde P_1)x_j\rVert^2=\lVert Cx_j\rVert^2-\frac{\{(Cx_1)^\top x_j\}^2}{\lVert Cx_1\rVert^2}=n(1+o_P(1));$$
and the sample correlation of columns $1$ and $j$ has $\lvert\hat\rho_{1j}\rvert\le\sqrt{2\mathsf L_n/q}/\lVert Cx_j\rVert=O_P(\sqrt{\log n/n})$.
So with probability tending to one every column is retained and
$\lambda_{\min}(G_{S_j})=N(1-\lvert\hat\rho_{1j}\rvert)\ge N/2$ for every $j$.

*(4) The gain is a ratio, and its maximum.* $\chi^2_j$ is the squared length of the projection of $u$ onto the
direction $(I-\widetilde P_1)x_j$, so $\chi^2_j=(r^\top x_j)^2/\lVert(I-\widetilde P_1)x_j\rVert^2$. Given $\mathcal F$, the
variables $r^\top x_j=q^{-1/2}\sum_iB_ir_iZ_{ij}$, $j=2,\dots,p$, are i.i.d. $N(0,n\mathsf s_n^2)$. Fix $\delta\in(0,1)$.
*Upper:* by a union bound, $P\{\max_j(r^\top x_j)^2>(2+\delta)n\mathsf s_n^2\log p\mid\mathcal F\}\le2p\cdot p^{-1-\delta/2}\to0$.
*Lower:* for a standard normal $g$ and $x>0$, $P(g\ge x)\ge\phi(x)x/(1+x^2)$ (the difference of the two sides tends to
$0$ at infinity and has derivative $-2\phi(x)/(1+x^2)^2<0$); with $x^2=(2-\delta)\log p$ this gives
$P(g^2\ge x^2)\ge c\,p^{-1+\delta/2}/\sqrt{\log p}$, so
$P\{\max_j(r^\top x_j)^2<(2-\delta)n\mathsf s_n^2\log p\mid\mathcal F\}\le\exp\{-(p-1)c\,p^{-1+\delta/2}/\sqrt{\log p}\}\to0$.
With (2), (3) and $\log p=A\log n+o(1)$:
$$\max_j\chi^2_j=\{2vA+o_P(1)\}\log n .\tag{7.2}$$

*(5) From $\chi^2_j$ to the score ratio, uniformly, on the event of (3).*
- *Determinant.* By (D2), $D_{S_j}/D_{S_0}\le n+1$; by [P3] `lem:det` with the floor $N/2$,
  $D_{S_j}/D_{S_0}\ge(n+1)(1+2/N)^{-1}$. So $\frac12\log(D_{S_j}/D_{S_0})=\frac12\log n+o(1)$ uniformly.
- *Numerator.* By (D5) with $\varphi_0^2=\frac12$, $\eta_n=2/((n+1)N)$, and $(P_{S_j}-P_{S_0})y_c=(P_{S_j}-P_{S_0})e$:
  $\lvert Q_{S_0}-Q_{S_j}-\frac n{n+1}\chi^2_j\rvert\le\eta_n\lVert y_c\rVert^2=O_P(1/n)$, uniformly.
- *Denominator.* By (D1), $Q_{S_j}\ge\lVert(I-P_{S_j})e\rVert^2=\lVert r\rVert^2-\chi^2_j=n(1+o_P(1))$ (by (2) and (7.2)); by
  (D1) and (D4), $Q_{S_j}\le Q_{S_0}\le\lVert e\rVert^2+\hat s_1^2\le n(1+o_P(1))$ ($\rho'=\hat s_1^2$ here). With
  $b=O_P(1)$: $2b+Q_{S_j}=n(1+o_P(1))$ uniformly.

So $\mathsf x_j:=(Q_{S_0}-Q_{S_j})/(2b+Q_{S_j})\ge0$ satisfies $\mathsf x_j=\{\chi^2_j+O_P(1/n)\}(1+o_P(1))/n$ uniformly, and
$\max_j\mathsf x_j=O_P(\log n/n)$. With $\mathsf x-\mathsf x^2/2\le\log(1+\mathsf x)\le\mathsf x$ and $\nu=n/2+0.01$:
$$\max_j\nu\log(1+\mathsf x_j)=\tfrac12\max_j\chi^2_j\,(1+o_P(1))+o_P(1)=\{vA+o_P(1)\}\log n .$$

*(6) Conclusion.* In (7.1) the first two terms are $-A\log n-\frac12\log n+o(1)$ uniformly in $j$, so the maximum over
$j$ is $\{vA-A-\frac12+o_P(1)\}\log n$. For (a): $\{1\}$ and $\{1,j\}$ lie in $\Omega$ and in $\Omega^w$ ($\bar m_n\ge2$), so
$\Pi(S_0\mid D_n)\le\ell(S_0)/\max_j\ell(S_j)$, and the same for $\Pi^w$. $\square$

**Reading.** The exponent is the one predicted by the analysis of §3: a null candidate whose score variance is
$\varkappa$ times the Gaussian value gains $p^{\varkappa(1+o(1))}$ in likelihood at the maximum over $p$ candidates,
against a cost $p\sqrt n$; the balance is $n^{A(\varkappa-1)-1/2}$. The residual is bounded and conditionally centred,
and the conditional mean is linear: a small $K$ does not help; the variance ratio decides. A separate, line-checked
instance with a Gaussian conditional error is G-c (`Dept/a6_snr/gauss/COUNTEREXAMPLE_CHECK.md`).

---

## 8. Lemma status

"Proved here" means the proof is written in this file and has not been checked by another seat. "Input" means a
result of another theorem file, used as stated; the column says which part and where. "Citation" means a verified
literature record. The column "Draft" says whose text the merged argument follows.

| Item | Where | Status | Uses | Draft |
|---|---|---|---|---|
| Reduction to unit residual variance | §0.1 | Input (deterministic): L-SCALE items 1–4, 6; item 5 replaced by (P0), proved here | A9″ | both |
| Contrast identities; $\Pi^w$ as a capped posterior | §0.2 | Input (deterministic): [P1] `thm:T01i`, [P3] `lem:red`(a), eq. (`eq:score`); (0.2) proved here | — | both |
| (D1)–(D9) | §0.4 | Inputs used as stated: [P1] `lem:slab`, `lem:spec`, `lem:prior`, `thm:T01i`, `lem:chi`(a); [P3] `lem:smoother`, `lem:det`, `lem:prior`, `cor:diff`, `lem:signal`; L-POST; L-HELL@1.0 (H-pop); [X] §0 (F1). The in-sample identity of (D8) and the conditional-law step of (D9) are written out | — | both |
| (D10), (D11) | §0.4 | Proved here ((D11) is the statement of [T03R] (C6)(a)) | (D1)–(D3) | F |
| Lemma B; net facts | §1.1 | Proved here | — | both |
| Lemma E3 (probability; (i); inclusion in $\mathcal E^+_{\rm des}$) | §1.2 | Proved here | A9″, A4 | F (A: (3)) |
| (WF), (DG), (E), (C) on the event | §1.2 | Input (deterministic on the event): L-DES (i), (iii), (iv)′, (v) | A5, A6 | both |
| Lemma SC (a), (b), (c) | §1.3 | Proved here | A9″, A4, (R1), (R2), (P0) | (a), (c) both; (b) F |
| Lemma PR | §1.4 | Proved here | Lemma E3 | both |
| Lemmas 2.1, 2.2 | §2.3 | Proved here | Lemmas B, E3, SC, PR; A3 | F |
| Sizes in $(d_t,\bar m_n]$ (Steps 1–5) | §2.4 | Proved here; Step 4 and the geometric sum follow [X] §3 Steps 3–4 (deterministic) | (R2) through $\lambda$; A3; A5 | F (A: same mechanism) |
| Far, Good | §2.5, §2.6 | Re-derived here on $\mathcal E_t$ from [X] §5–§6 (deterministic; conditional laws) | A6 through (E), (C) | F |
| Proposition X$^w$; window inequality; Part I(i) | §2.7, §2.8 | Proved here; L-HELL (H-pop) is an input; Lemma T is not used | A10 | F; §2.8 A |
| Lemma 3.1 | §3.2 | Proved here; (F$_\lambda$) and (S6) are written out, following L-FLOOR Steps 3 and 5 | A7′$^\varkappa$(a); A7′(b) | F |
| Lemmas 3.2, 3.3, Corollary 3.4 | §3.3 | Proved here | Lemma SC(c); (R2) through $\vartheta$ | both |
| (U1), (U2), (U3) | §3.4 | (U1) is (D11). (U2): proved here, following [P3] `lem:ongood`(c), `lem:SvsSp`. (U3): proved here | Lemma 3.1 | F |
| Variant for (S5) and the ridge corrections | §3.4 | A cross-check, not used by the proof | Lemma SC(c) | A |
| Lemma 3.5; Part I(ii) | §3.4, §3.5 | Proved here; L-POST is an input | A3 | F (A: same) |
| Lemmas 4.1, 4.2; Proposition 4.3 | §4 | Proved here. Thm D ([D] Theorem D.1) and Thm S ([S] Step 4, note (5) form) are inputs, applied to $G_n$ | A9″, A10, cand. A3–A7′, (K) | both |
| Kernel claim; (5.1) | §5.1 | Proved here | (FG) or (FJ) | both |
| (5.2), (5.3); Lemmas 5.2, 5.3, 5.4; §5.5 | §5.2–§5.5 | Proved here (Hoeffding's lemma and inequality are proved in §5.4) | (FG) | F |
| (FG-0) ⇒ (FG); (FG-H) ⇒ (FG) | §5.6 | Proved here | L-32; L-43 and Note 5 | both |
| (FJ) ⇒ (K), with the Fourier bound | §5.7 | Proved here; Step 2 uses only Fubini and the Gaussian integral | L-33 | Step 2 A; rest F |
| (L1) lattice failure of (K) | §5.8 | Proved here | — | both |
| (L2) sign-design failure of (K) | §5.8 | Proved here given round-1 item 14 (Odlyzko; VERIFIED) | — | A |
| Remarks 1, 3, 4, 5 | §6 | Proved here | — | both |
| Remark 2: Lemma 6.1 ((SZ) for the reference), Lemma 6.2 ((SZ) under (K)), Proposition 6.3 (the bridge) | §6 | Proved here. Inputs used as stated: L-SIZE-S@1.0 (explicit form), L-SCALE items 1 and 5, L-DES (P$^+$), (i), (iv)′, [P1] `lem:prior`(c), (d) | A9″, A10, cand. A3–A6; (K) | F; A's derivation of Lemma 6.1 is recorded as a cross-check |
| Counterexample: Lemma 7.1, Proposition 7.2 (two-sided) | §7 | Proved here | (D1), (D2), (D4), (D5) | A's family; F's line work |

**The eleven uses of A9′ (§1.1 of the proposal), and what replaces each in Part I.** U1 (reduction to A1): not
used; (P0). U2 (noise independent of the design): no step conditions on $X$. U3 ($E[m_b/f_0]=1$): not replaced; no
model above $\bar m_n$ is present. U4 (determinant formula for Gaussian quadratic forms): Lemma SC(c). U5 (exact
$\chi^2$ law and truncated moment): Lemmas PR and SC(c) at the power $\lambda_n$. U6 ($\chi^2$ concentration): Lemma
B, Lemma SC(b), Lemma PR. U7 (Gaussian linear forms): (N3′). U8 (law of $\bar\varepsilon$): Lemma B(c). U9 (scale
event): (E2′). U10 (non-constant response): (E2′), $s_y^2\ge\frac12$ on the good event; in §3, (S3) with (D1). U11: not needed.

## 9. Checks

**Numerical checks run** (deterministic arithmetic only, seconds on the laptop; no simulation): the two identities for
$\lambda$ and the identity of Lemma 3.5 on a grid of $(A,\varkappa,a)$; the two Gamma bounds (5.2) for
$1\le z\le3000$; the bound (5.3) for $4\le m\le5000$; the lower bound of Lemma 5.3 on a grid of $(d,v)$; the
Mills-ratio bound of §7 for $0<x<8$; the constants $1.21\cdot64\le80$ and $51^2/2560\ge1$; and the numbers of the
statement ($j_0=26$, $j_0^\varkappa=626$, $\varkappa C_*(5,2,626)=4716$, $\varkappa C_*(5,2,26)=240.4$,
$C_{\rm sel}(5,2)=111.4$ at $\varkappa=1$). All passed. They are sanity checks of displayed inequalities, not evidence
for the theorem.

**Boundary cases (union of the two drafts).**

| Case | What happens in the proof |
|---|---|
| $\varkappa=1$ | $\vartheta=\frac12$, $\lambda=\frac{4A+1}{4A+2}$, $\Gamma=8A+4$, $C_j=32$: the constants of [X]. $j_0^1=j_0$, $c_0^1=c_0$, $C_{\rm sel}(s,A,1)=C_{\rm sel}(s,A)$, and $r_{n,1}=r_n$: Lemma 3.3(b) gives $C\sqrt{\log n/n}$. A7′$^1$(a) is A7′(a). (R2) holds with $\varkappa=1$ when the residual is independent of the candidates or $E[\varepsilon_{\mathcal C}^2\mid x_{\mathcal C}]=\sigma^2_{\mathcal C}$. Even at $\varkappa=1$ Lemma SC needs the correction $\bar\varkappa_n>1$ (the residual is not Gaussian), which is why Lemma 3.3 works at the power $\lambda_n<1$ and not at $1$. A sub-Gaussian constant $K>1$ moves the onsets and the constants $C_\star$, $M_0$; it does not move the leading constant of Lemma SC. |
| $A(\varkappa-1)\uparrow\frac12$ | $\vartheta\downarrow0$. In (i): $\lambda\to\frac1\varkappa$ and $1-\lambda\varkappa=\vartheta/(2A+1)\to0$, so $\Gamma$, $C_j$, $C_\star$, $M_0$ grow without bound, $c_H\to0$, and condition (f) pushes $n_{\rm I}$ to infinity. In (ii): $j_0^\varkappa$, $C_*$, $C_{\rm sel}$ grow without bound and $r_{n,\varkappa}\le n^{-\vartheta}(\log n)^{\varkappa/2}$ loses its power. At $\vartheta=0$ no $\lambda$ exists and the proof stops; §7 shows failure of (ii)(b) for a family with any $A(\varkappa-1)>\frac12$. Nothing is proved at equality. |
| $S_0^{\mathcal C}=\emptyset$ | (i) holds: $\mu=0$, $\theta^*=0$, $\rho'=0$, $P_{S_0}=0$, $\mathsf W_{J\mid\emptyset}=\mathsf W_J$, the $\rho_w$-term of (D10) is absent, and $A_n=2$. With $s_{\mathcal C}=0$ the cap may be $\bar m_n=0$: then $\Omega^w=\{\emptyset\}$, the sums are empty, and (i) is a statement about the intercept and the variance ($q\ge1$ for large $n$ because $c_w>0$, so the design event still gives retention). (ii) is not claimed (the statement assumes $\lvert S_0^{\mathcal C}\rvert\ge1$; (F$_\lambda$) and (D10) at $g=N\varphi_0^2$ use $S_0\ne\emptyset$). |
| Cap at its lower bound, $\bar m_n=s_{\mathcal C}$ | $S_0\in\Omega^w$ (§0.2). Supersets exist only if $s_0<s_{\mathcal C}$. All sums are over $j\le\min(\bar m_n,p-s_0)$ and may be empty. Unions $S\cup S_0$ outside the cap are scored but are never posterior models. |
| Cap at its upper bound, $\bar m_n=\lfloor c_w\log n\rfloor$ | The unions $S\cup S_0$ have at most $q=\lfloor(c_w+s)\log n\rfloor$ elements: the window. If $d_t\ge\bar m_n$ (large $M$) the range of §2.4 is empty and the bound is trivial. |
| $\bar m_n\ge\min\{p,\lfloor n/2\rfloor\}$ | $\Pi^w=\Pi$; possible only when $p\le c_w\log n$ (Remark 2(a)). Then Part I is a statement about the method's posterior, and Theorem 5 chains to it. Example: $p=\bar m_n=2$, independent standard Gaussian candidates, an independent fair-sign residual: Part I applies with $K=\varkappa=1$ while (K) fails by (L1). |
| $p$ small or fixed | All counts stop at $p-s_0$; no lower growth bound on $p$ enters. At $p=2$, $r_{n,\varkappa}=2^{\varkappa-1}\sqrt{(\log n)^\varkappa/n}$. Lemma 3.5 is proved for every $p=n^a$, $0<a\le A$, not only at $p=n^A$; this is needed because the rate depends on $p$. |
| (FG-0) at its constants | $\gamma$ depends on $(\pi_{-1},\pi_0,\pi_1,C_0)$ through $c_0=\operatorname{Var}(W)/2$, the bound $\max\{1,C_0/(2\sqrt{\pi_{\min}})\}$ and $a_0=(1+C_0^2/4)^{-1/2}$. Equality in the range bound is allowed; the common covariance, $b_0$, $b_1$, $m$ may change with $n$. As $\pi_{\min}\to0$ or $C_0\to\infty$, $c_t\to0$ and $\gamma\to0$. $m$ affine gives $h=0$ and A9′ (then $\gamma=1$ by Remark 1). |
| (FG-H) at its constants | $k=0$, $c_0=1$; $\gamma$ depends on $C_0$ only. A level probability may tend to zero, and the number of levels does not enter. $C_0\to\infty$ gives $a_0\to0$, $C_p\to\infty$ and $c_t\to0$. Zero range gives $a_n=1$ and A9′. |
| (FJ) at its constants | $\gamma=c^{\rm FJ}_t/(5+c^{\rm FJ}_t)$ depends on $c_U$ only; $C_K$ depends on $\lVert f\rVert_\infty$, $c_U$, $\lambda_\pm(\Sigma_\xi)$ and $\rho$. No lower bound on $f$ and no smoothness is needed. For the standardised uniform law, $\operatorname{Cov}(U,U^2)=\operatorname{diag}(1,\frac45)$. Unbounded support breaks Step 4; no density breaks Step 2 (and (L1) shows (K) can fail). The reference density bound is used only on $R\le\sqrt n/8$; clipping supplies the exponentially small remainder. |
| $\gamma$ and the exponent | $c_H=\eta c_H^{\rm ref}$ with $\eta<\gamma<1$: the polynomial exponent of II(i) is smaller than for Cor M1; the radius $\epsilon_n$ and the constants of II(ii) are those of the reference. |
| Failure convention | Part I: on the good events every column is retained and $s_y^2\ge\frac12$, so the response is not constant; the complement is charged to the failure probability. Part II: failure is an event of $H_n$ and is transferred with the reference bound (Lemma 4.2). |
| Counterexample family | $q<1/v$ keeps $h(0)$ real; $v<1+1/(2A)$ gives a law that satisfies (R2), with a negative exponent in Proposition 7.2, consistent with Part I; $v=1$ is A9′-like in variance ($\varkappa=1$). |

**Every assumption is used.** A9″: (P0), i.i.d. rows in Lemmas B, E3, SC, and the reference. A10: $s_0\le s$, the
window, A2 of the reference. A3: union bounds, $n^{Aj(1-\lambda)}$, Lemma 3.5. A4: Lemma E3, Lemma SC(a). A5: (WF),
(DG). A6: (E), (C). (R1): Lemma SC(a), (N1′). (R2): Lemma SC(a), $\lambda$, $\vartheta$. A7′$^\varkappa$(a): (F$_\lambda$)
on the window $j_0^\varkappa$, used in Lemma 3.5. A7′(b): (S6). (FG-0), (FG-H), (FJ): §5.6, §5.7.

## 10. Open points

**No change to the statement or to an assumption is requested** (both drafts). Points for the checkers and the
manager:

1. **Proof-level departures from the phase-1 sketch** (§5 of the proposal). None changes a statement.
   - Lemma SC(b): the truncation radius is $R_0^2=16\varkappa(2d+x)$, not $9\varkappa(2d+x)$; with a $\frac12$-net the
     constant 9 is not enough. The range is stated as $R_0\le\sqrt n/(6\mathsf b^3)$. Lemma SC(c) is stated for a free
     radius; the fixed radius $(\log n)^2$ of the sketch and of Prover-A's draft is an instance.
   - §2.4 does not use Lemma V(a). It uses the weak floor on $S_0$ ((D10) with $g=g_0$), which gives the constant
     $\rho_w$. The size cut is $d_t=s_0+\lceil C_jt/\log n\rceil$ with $C_j=16\varkappa/\vartheta$ ($32$ at $\varkappa=1$).
   - §2.8 does not use Lemma T; the design event on the window gives the comparison (Prover-A).
   - The design event is stated for sparse directions $w$ and is shown to be contained in $\mathcal E^+_{\rm des}(q)$ (Lemma E3(ii)), so one
     event of probability $1-e^{-t}$ carries the design and its failure is inside the exponential bound.
   - (N3) of [X] is replaced by a Cauchy–Schwarz step through $P_{S\cup S_0}$; no linear-form bound is needed.
   - The Fourier bound uses the 6th power of the characteristic function, from a bound on the density of a sum of
     three terms (Prover-A); the sketch used the 12th power.
   - Step 2 of the family proposition avoids the Poisson-mixture form of the noncentral chi-square density and uses
     two elementary Gamma bounds proved in the file.
   - Remark 2: the size bound of the reference is derived from the shared lemma L-SIZE-S (Lemma 6.1), not from
     [X] §4, which is a step inside the proof of Lemma X. The bridge (i) needs the strict inequality $M'>c_HM$; the
     signed §2.5 (not part of the statement) writes $M'=\max\{1,c_HM\}$. Prover-A's derivation of Lemma 6.1 from
     [X] §4 and [D] §6 is kept in Remark 2 as a cross-check; if the judge prefers it as the proof, its use of the
     events of [X] §2 and §4 has to be accepted as an input or written out.
2. **Two routes for the selection noise bound.** The proof uses the sharp tail (Lemma SC(b)) on a block of rank at
   most $s_0$ and absorbs a factor $1+\iota_n$ in the strict inequality $C_\beta>C_{\rm sel}$. Prover-A's route (§3.4,
   Variant) uses only Lemma SC(c) and the slack in $C_*$, with no such factor. Both give the signed
   $C_{\rm sel}(s,A,\varkappa)$. The checker may prefer one; they are independent derivations of (S5).
3. **Standard facts.** Hoeffding's lemma and inequality are proved in §5.4. The weak law of large numbers for
   i.i.d. variables with a finite mean is used once, in §5.8 (L2); §7 uses Chebyshev's inequality only. The
   block-inverse identity, Cauchy interlacing and the Gram isometry are linear algebra. The Fourier step uses no
   named theorem. No verifier record is required for any of these (ruling N7-3), and no other new source is used.
4. **A reading note on a number in the statement (no change made; ruled a reading, N7-6; the note is also under §A).** In "What $\varkappa>1$
   costs", "about $240$" is $\varkappa\,C_*(5,2,j_0)=1.24\times193.9$, that is, the same $\varkappa$ with the unenlarged
   window. The value at $\varkappa=1$ is $C_*=193.9$. Both numbers in the statement are correct as computed; the
   comparison is between windows at the same $\varkappa$. If the owner wants the comparison with $\varkappa=1$, that
   is a wording CHANGE for phase 1, not made here.
5. **Line references.** The cited passages of [X], [D12], [P1], [P3], [T03R], [D], [S], L-DES, L-FLOOR and L-SCALE were
   re-read for this file. `Dept/wave2/shared/L-SIZE.md` and `L-HELL.md` were read for round 2. Not re-read:
   `W3-DIST/work/B_transfer/H.md`, `W3-DIST/work/C_size/S.md` (the proof behind L-SIZE-S), B1, B2-core, B2 and
   `a6_snr/BRIDGE.md`; they are used through their checked statements.
6. **Still open (unchanged from phase 1):** the model size of $\Pi$ under (R1)–(R2) on a general design; the boundary
   $A(\varkappa-1)=\frac12$; necessity of the bound for part (i); (R2) with inflation along a bounded number of
   directions; lattice residuals through the kernel instead of (K). A failure of the comparison (K) says nothing
   about the posterior by another proof. No expectation rate and no almost-sure statement is claimed.
7. **Constants are not optimised.** $51L^2$, $640$, $C_N=34+21A$, $C_R$, $1138$ are what the written inequalities
   give. $C_{\rm sel}(s,A,\varkappa)$ is the constant of the signed statement.

## 11. Citations used

**Verified literature records relied on by a proof step.**

| Record | Reference | Where used | What is taken |
|---|---|---|---|
| Round 1, item 14 (VERIFIED) | Odlyzko (1988), *J. Combin. Theory Ser. A* 47(1), 124–133, DOI 10.1016/0097-3165(88)90046-5, main theorem | §5.8 (L2) only | the probability that the span of random sign vectors contains another sign vector |

No other step of the proof rests on a literature source. The assumption rows carry their own records in the ledger
(L-28 to L-33, L-43, L-10, L-07; round-1 items 5, 8, 11, 12 and round-2 records V-E6, V-E7, V-L10); this file does not
add to them and cites no new source. The family references supply no comparison of laws; both residual
representations of §5.6 and the comparison (K) are derived here. Vershynin (2018), Lemma 2.7.7 (round 1, item 2) has
the content of the exponential-moment step of Lemma SC(a); the step is proved in the file and does not rely on it.

**Inputs from other theorem files (checked in their own records).** [P1] `thm:T01i`, `lem:slab`, `lem:spec`,
`lem:prior`; [P3] `lem:red`(a), `lem:smoother`, `cor:diff`, `lem:det`, `lem:signal`, `lem:chi`(a) (as a real-number
inequality and for exact $\chi^2$ variables in §7), `lem:ongood`(c),(d), `lem:SvsSp`; [T03R] (C6)(a), (C8) (structure);
[X] §0 (F1) (Gamma tails), and §3, §5, §6 for the structure of §2 (every step is written out here); L-HELL@1.0 (H-pop), general-target form; L-SIZE-S@1.0, explicit form (Remark 2 only);
L-SCALE items 1–4, 6 (and item 5 for the reference, Remark 2); L-DES (P$^+$), (i), (iii), (iv)′, (v); L-FLOOR Steps 3, 5 (followed, written out in §3.2); L-POST 1, 2, 4; and, for the reference
experiment only, Thm D (`wave2/D/PROOF.md`, Theorem D.1) and Thm S (`wave2/S/PROOF.md`, Step 4). The line-checked
Gaussian counterexample G-c (`Dept/a6_snr/gauss/COUNTEREXAMPLE_CHECK.md`) is quoted as a second instance, not used.

**Standard facts** (see §10 item 3): Markov, Chebyshev, Chernoff, Cauchy–Schwarz, Fubini–Tonelli; the Gaussian
Fourier integral; the weak law of large numbers for i.i.d. variables with a finite mean (§5.8 (L2) only); Cauchy
interlacing, the Gram isometry and the block-inverse identity; the moment generating function of a chi-square
variable. Hoeffding's lemma and inequality are proved in §5.4.
