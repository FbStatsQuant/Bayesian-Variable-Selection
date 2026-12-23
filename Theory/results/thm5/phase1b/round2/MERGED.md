# Theorem 5, phase 1 (restart in the adopted form), round 2: MERGED proposal (Prover-F, from the two round-2 drafts)

Date 2026-12-06. Statement, assumptions, proof sketch (Lemma C at line level), open points. No full proof.
Base text: `phase1b/round1/MERGED.md`. This round applies the judge's five required fixes J1-1 to J1-5 and the seven
nitpicks N1-1 to N1-7 (`round1/JUDGE_RULINGS.md`), and nothing else of substance. The mathematics is unchanged:
Theorem T, C1, Corollary G, Lemma C with $C_{\rm cert}(u)=\sqrt{2u}+\sqrt2$, Lemma D.

**Read for this round.** `round1/PACKAGE.md`, `round1/JUDGE_RULINGS.md` (in full), `round1/CITE_VERIFY.md` (in full),
`round1/MERGED.md`; `Theory_work/LEDGER.md` on main 94038817 (rows L-34 to L-42); for the merge, `round2/DRAFT_F.md`
and `round2/DRAFT_A.md`.

## Merge notes

**Choice: a unified version, base `round2/DRAFT_F.md`.** The two round-2 drafts apply the five rulings in the same
way: the same texts for check (H), Theorem C2 (i), (i′), (ii), note (i), the Corollary S display, the label, and the
ledger rows L-34 to L-42 verbatim. No statement differs. What the merge takes from each:
- *From Prover-A:* check (H) fixes its candidates after the applicable searches and before its own first score, a
  duplicate entry is one candidate, and the test never adds a newly scored model to the list (§1, §2.2); the
  sentence that data-only events keep their data-law meaning under the launch convention (§1); in (i′), no claim when
  $|C|=K$ or when the search stops at its move limit (§4.6); three lines of the release gate (§7).
- *From Prover-F:* the large-sample reading of T(2) as error events; RG-5 as its own section, as the ruling asks; the
  table of what stays and what leaves under each owner decision (§6.2); the notes on why the two definitions are
  exact and total (§3.2).
- **The one point to settle: the ranking on a perfect fit.** Both drafts use the same statistic, and it is total. It
  is stated once, in §2.4 ("Totality of the ranking"): eligibility makes the columns of $F^{(k)}$ linearly
  independent, so $\lVert(I-P_{F\setminus\{j\}})x_j\rVert>0$ for every member; $\tau_j(F)$ contains no residual variance, so
  it is a finite number on every valid data set, also when the residual sum of squares is zero. The two forms of
  $\tau_j$ are equal by the Frisch–Waugh identity. Row L-38 and RG-5 refer to that paragraph.
- Compatibility with the pending owner decisions (D-1, the cap $u$, placement, PathSearch) is unchanged: §6.2.

## Round-2 changes

| Item | What changed | Where |
|---|---|---|
| **J1-1** N5-d: two definition rows, a label, a release gate | Row N5-d deleted. Rows **N5-d1** (L-37) and **N5-d2** (L-38) inserted with the ledger texts, tagged Route F, definition of the augmented method, conformance "No: not implemented at `method-v3.1.1-listpip`." The shipped and the augmented method are defined once, with the list of which result is about which. The label is printed with C2(ii) and with SP-1. The six implementation items and the four checks moved to a new section "Release gate RG-5", with the six additions. The two carrying options of the old §6.1 and the pending-status wording are deleted. Use maps retagged N5-d1 / N5-d2 | §1; §2.2; §2.4; §3.1, §3.2; §4.6–§4.8; §6; §7 |
| **J1-2** definitions exact and total | Candidates: the fixed list $\mathcal C_H$ of N5-d1. Path length: $K=\min(p,\lfloor n/2\rfloor)$ of $\Omega$, at most $K(K+1)/2$ models; SP-1 states that its guarantee needs $K\ge\min(p,k'_{\rm fix})$. Ranking: $\tau_j(F)$ replaces the "$|t|$-statistic" everywhere. Prefixes of lengths $1,\dots,k$. Eligibility exact under (I1); the numerical rule is a release-gate line | §2.2; §2.4; §3.2; §4.7; §7 |
| **J1-3** Theorem C2 | Check (H) redefined over a finite list of tested candidates. C2 split into (i) containment, (i′) shipped engine through row N5-f (L-40), (ii) best model for the augmented method. Converse stated for $S_0\in\mathcal C_H$. Old note (ii) deleted; notes (iii)–(v) attached to (ii). §4.6 split the same way; use map corrected (Lemma C and C2(i) use no A5, no (IN), no engine row) | §2.2; §3.1; §4.5; §4.6 |
| **J1-4** probability forms | Launch convention: the two added sentences. Corollary S: the display is now one error event tending to zero, with the $K_\varepsilon r_n$ form. Large-sample reading of T(1): $P^*(\min_rW_r\ge a,\ \widehat{\mathrm{MPM}}\ne z_n)\to0$. The reading of T(2) and one sentence of §4.6 rewritten as error events | §1; §2.1; §2.4; §4.6 |
| **J1-5** sharpness | §0(a), note (i) of C2 (verbatim), the last row of the reconciliation table and the paragraph after the counterexample now say: Lemma C fails when $\varphi\,C_\beta<\sqrt2$; whether the term $\sqrt{2u}$ is needed is open. The constant of the statement stays $\sqrt{2u}+\sqrt2$ | §0; §2.2; §4.5; §5 |
| N1-1 | Covered by the text of note (i) | §2.2 |
| N1-2 | §3.3 reproduces the Test texts of rows L-41 and L-42; the two phrases dropped; "$\rho\in[0,1)$" added | §3.3 |
| N1-3 | Lemma D: A2 added to hypotheses and bracket; "every column of $S_0$ is retained"; the factor $n/(n-1)$ in step 4; centring by the two-line argument of `CITE_VERIFY.md` V-2. Lemma C: the feasibility line after (C.4) | §4.4; §4.5 |
| N1-4 | §3.2 reproduces the conformance lines as ruled. L-22 tagged for both claims of T(3). N5-c used in Corollary V only. §4.7 added to the row of A1–A7′. L-06 dropped from the bracket of SP-1 | §3.1; §3.2; §4.2; §4.7 |
| N1-5 | $5/32$ where the bound is used as sufficient; $0.064$ for $(5,2)$; $18.70$; "A's condition implies it"; strict comparison distinguished from equality of the maximum | §0; §4.5; §5 |
| N1-6 | SP-0 reworded as ruled | §2.4 |
| N1-7 | Corollary V: "sufficient conditions, not assumed"; the total-variation sentence deleted | §2.5 |
| Row IDs | The Theorem 5 rows carry their ledger IDs: L-34 N5-a, L-35 N5-b, L-36 N5-c, L-37 N5-d1, L-38 N5-d2, L-39 N5-e, L-40 N5-f, L-41 A7′$^u$(a), L-42 A7⁺(a) | throughout |

**Owner decisions pending; not decided here.** D-1 (a)/(b)/(c); the cap $u$; the placement of the searches; PathSearch
kept or dropped. The text is written so that each option removes or keeps whole labelled parts (§6.2).

## 0. Record of the round-1 merge (kept, corrected where the rulings require)

The two round-1 drafts agreed on the form, on the tags, on the proof of Theorem T and on the finding that the added
searches are not in v3.1.1. The base text was DRAFT_F. From Prover-A: the two-predictor counterexample, the pooled
evidence bound for a growing number of islands, the N5-c wording, the placement notes. From Prover-F: C1 stated
jointly with "$S_0$ scored", the exact one-addition identity, the third literature item for the windows.

**(a) The constant of Lemma C and C2.** Reconciled line by line (table in §4.5). The two proofs are the same up to
two steps; both of A's steps are valid but not tight.
- *Noise level.* A bounds every noise amplitude by $\sqrt{2(u+s+1)\ell_n}$. The count of pairs is at most
  $s2^s(u+1)p^u$, so $\sqrt{(2u+o(1))\ell_n}$ is enough, with failure probability $2/\log n$.
- *Denominator.* A splits at $r(S)\le n$, where the residual scale is at most $2n$; this halves the gain and gives the
  "$+2$". Splitting at $r(S)\le(\log n)^2$ keeps the scale at $n(1+o(1))$ and gives "$+\sqrt2$".
- **Final constant: $C_{\rm cert}(u)=\sqrt{2u}+\sqrt2$** ($7.07$ at $u=16$). A's $\sqrt{2(u+s+1)}+2$ ($9.35$ at
  $u=16$, $s=10$, hence $18.70$ after division by $\varphi=\tfrac12$) is a valid, weaker sufficient constant. Lemma C
  fails when $\varphi\,C_\beta<\sqrt2$ (counterexample, §5). Whether the term $\sqrt{2u}$ is needed is open.
- **Final condition.** Theorem C2(ii) assumes $C_\beta>C_{\rm sel}(s,A)$ and $\varphi\,C_\beta>\sqrt{2u}+\sqrt2$. The maximum
  of the two constants is $C_{\rm sel}(s,A)$ exactly when $\varphi\,C_{\rm sel}(s,A)\ge\sqrt{2u}+\sqrt2$. At $u=16$:
  $\varphi\ge5/32$ at $(s,A)=(1,1)$, $\varphi\ge0.067$ at $(10,1)$. The strict comparison $C_{\rm cert}/\varphi<C_{\rm sel}$
  holds for S1 (AR(1), $\rho=0.6$: $\varphi=0.5$) and for the equicorrelated arm ($\rho_X=0.5$: $\varphi=0.707$), for
  every $(s,A)$.
- The value 40 is what the constant becomes if only Theorem 2's checked design event is used; both drafts use the
  sharp step, so it is a fallback, not a competing value.

**(b) Lemma D.** Kept. Its three proof citations were read by the verifier (`round1/CITE_VERIFY.md`, V-1 to V-3).

**(c) The added searches.** Row N5-d was rejected as written. It is replaced by the definition rows N5-d1 and N5-d2,
with the label and release gate RG-5 (J1-1).

**(d) Owner choices.** §6.2.

---

## 1. Setting, inputs, notation

**Sampler.** The sampler of Theorem 4 (`THM4.md` §1.1, §1.3, Definition 1), under rows L-11 to L-15, L-17, L-22 to
L-27 as passed, and the Theorem 5 rows L-34 to L-42 of §3.2 and §3.3. Independence between islands (optional clause of
L-12) is never used. Theorem 4 is not changed and no row of it is edited.

**The run; two methods.** Every statement is about an **uninterrupted ideal run** (L-15).
- *Shipped method:* the uninterrupted final run of v3.1.1.
- *Augmented method:* the shipped run followed by check (H) with its closure (N5-d1) and, where stated, by
  PathSearch (N5-d2). When both additions are used, check (H) fixes its candidates after the applicable searches
  and before its own first score.

$\mathcal S$ is the scored set of the method in question at the end of its run; $\widehat{\mathrm{HPM}}$ is the
$\succ$-largest element of $\mathcal S$ (L-26). Delivery by the guarded call is Corollary G.
*Which result is about which.* Theorem T, C1, C2(i), C2(i′), Corollary G, Corollary S in case SP-0 and Corollary V
hold for the shipped method (and for the augmented one). C2(ii) is about the augmented method with N5-d1.
Corollary S in case SP-1 is about the augmented method with N5-d2.

**Launch convention.** $J_n$ = {valid data, the method takes the sampler branch, the calibration is delivered}. A run
event $E$ is defined on $J_n$, and $P^*(E)$ means $P^*(J_n\cap E)$. Every probability statement of this file bounds an
error event intersected with $J_n$. No statement says that a launched run succeeds with probability tending to
one: no row controls $P^*(J_n)$. The data-only hypotheses, the input theorems and the good events of §4 keep their
data-law meaning; intersecting their error events with $J_n$ can only reduce their probability. Off $J_n$ either no report exists, or the method
enumerates $\Omega$ and reports exact quantities, for which the conclusions follow from Theorem 2(b) directly.
$\mathbb E_0,\mathbb P_0$: given the data and the frozen calibration (over the final streams). $P^*$: joint law of
data, calibration and streams.

**Inputs taken as given.**
- *Theorem 2(b) and Corollary 1*, as signed in phase 1 (`t2/phase1/PROPOSAL_FINAL.md` §1.2–1.3): under A1–A6 with
  $1\le s_0\le s$, A7′(a), and A7′(b) with a fixed $C_\beta>C_{\rm sel}(s,A)$,
  $$1-\Pi(S_0\mid D_n)=O_P(r_n),\qquad E^*\{1-\Pi(S_0\mid D_n)\}\le C_Er_n,\qquad P^*(\mathrm{HPM}=\mathrm{MPM}=S_0)\ge1-2C_Er_n,$$
  $r_n=\sqrt{\log n/n}$, with the loss set to one on data sets without a defined posterior. I use it only as
  **(IN)**: $\delta_{S_0}=O_P(r_n)$ and $P^*(\Pi(S_0\mid D_n)\le\tfrac12)\le2C_Er_n$ (Markov). Every bound "$\le2C_Er_n$"
  below is for $n$ beyond the indices of that statement ($n\ge\max\{n_{C_q+1},n_\beta,n_E\}$).
- *Theorem 4*, in particular Lemmas 3–6: every elementary step at temperature $\varphi$ is $q_\varphi$-reversible, and
  for every stage $t\le T$ and every function $g$ on the stage-$t$ space
  $$\mathbb E_0\big[W_{(t)}\,\eta_t(g)\big]=\mu_t(g),\tag{FK}$$
  with $\eta_t$ the empirical measure of the island's particles, $W_{(t)}$ the stage-$t$ evidence estimate over its
  exact value ($W_{(T)}=W_r=\hat Z_r/Z$), $\mu_t=q_{\xi_t}$ for $t<T$, and $\mu_T=\bar\pi$, the law of the records of
  $L+5$ stationary rounds. (FK) is Lemma 5 with Lemma 6(a),(c). It needs no mixing and no bound on $M_n$.

**Notation.** $\gamma(S)=\varpi(S)m(S)$, $\pi=\gamma/Z$. For $z\in\Omega$:
$$\delta_z=1-\pi(z),\qquad\rho_z=\delta_z/\pi(z),\qquad o_0(z)=\{1-\pi_0(z)\}/\pi_0(z).$$
- $\mathcal T\subseteq\mathcal S$: the returned top store (N5-a). $\mathrm{PIP}^{\rm list}_j=\pi(j\in S\mid S\in\mathcal T)$,
  $Z^{\rm list}=\sum_{\mathcal T}\gamma$, $\mathrm{MPM}^{\rm list}=\{j:\mathrm{PIP}^{\rm list}_j>\tfrac12\}$.
- For particle $i$ of island $r$: $e_i=\tfrac14\sum_{u\le4}\max_j|o_j(y^i_{u,j},1)-\mathbf 1\{j\in z\}|$,
  $\bar e_r=N^{-1}\sum_ie_i$. Then $D_r:=\max_j|\widehat{\mathrm{PIP}}_{r,j}-\mathbf 1\{j\in z\}|\le\bar e_r$ and
  $D:=\max_j|\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in z\}|\le R^{-1}\sum_rD_r$.
- $b_r$: share of the final particles of island $r$ that never occupy $z$ from the end of the last bridge round
  through burn-in (checked after every elementary step); $b=R^{-1}\sum_rb_r$.
- $\ell_n:=\log(p\sqrt n)$. The beta-min of A7′(b) reads $\varphi\,b_{\min}\ge C_\beta\sqrt{\ell_n/n}$.
- Constants of Theorem 2: $j_0=\lceil(2A+1)s_0\rceil+1$; $C_{\rm sel}(s,A)=4\sqrt{c_0(s,A)}\ge32\sqrt{s+1}$, with
  $C_{\rm sel}(1,1)\approx45.25$, $C_{\rm sel}(10,1)\approx106.1$, $C_{\rm sel}(5,2)\approx111.4$.

---

## 2. Statements

### 2.1 Theorem 5, part T (transfer). Sampler untouched; any data set

**Theorem T.** For every valid data set, every frozen calibration, all $N,R\ge1$, $T\ge1$, $L\ge0$, every $B\ge0$ and
every model $z\in\Omega$ fixed before the final streams, in the uninterrupted run:

1. **Evidence form.** For each island, $\mathbb E_0[W_r\,\bar e_r]\le(B+5)\,\delta_z$. Hence, for all $a,\theta>0$,
$$\mathbb E_0D_r\le(B+5)\,\delta_z+\mathbb E_0(1-W_r)^+,\qquad\mathbb P_0\big(D_r>\theta,\ W_r\ge a\big)\le\frac{(B+5)\,\delta_z}{a\,\theta},$$
   and $\mathbb E_0D\le(B+5)\delta_z+R^{-1}\sum_r\mathbb E_0(1-W_r)^+$.
2. **Start form.** For every grid and every $N$:
   $\ \mathbb E_0(1-W_r)^+\le\pi(z)\max\{o_0(z),\rho_z\}$, so $\mathbb E_0|W_r-1|\le2\,\pi(z)\max\{o_0(z),\rho_z\}$.
3. **Visit form.** $D\le b+U$ with $U\in[0,1]$ and $\mathbb E_0U\le(1-\mathbb E_0b)\min\{1,(B+5)\rho_z\}$; and
   $\mathbb E_0[W_rb_r]\le\delta_z$.
4. **Best model.** If $\pi(z)>1/2$ then $\mathrm{HPM}=\mathrm{MPM}=z$, and $\widehat{\mathrm{HPM}}=z$ if and only if
   $z\in\mathcal S$.
5. **List outputs** (row N5-a). If $z\in\mathcal T$ then, for every $j$,
$$\big|\mathrm{PIP}^{\rm list}_j-\mathrm{PIP}_j\big|\le1-\pi(\mathcal T)\le\delta_z,\qquad\big|\mathrm{PIP}^{\rm list}_j-\mathbf 1\{j\in z\}\big|\le\delta_z,\qquad1-\delta_z\le\frac{Z^{\rm list}}{Z}\le1,$$
   and if also $\pi(z)>1/2$ then $\mathrm{MPM}^{\rm list}=z$. If $z\in\mathcal S$ and $\pi(z)>1/2$, then $z\in\mathcal T$.

*In words.* (1) The reported inclusion probabilities can be far from the indicators of a dominant model only if the
island's evidence estimate is far too small. (2) That cannot happen when the start law concentrates on the model,
whatever the grid and $N$. (3) The error is at most the share of particles that never reached the model, plus a term
of order $(B+5)\rho_z$. (4)–(5) The best model and the list outputs need one scoring of the model and nothing else.

**Large samples** ($B_n\le16$, row N5-e; target $z_n$ with $\Pi(z_n\mid D_n)\to1$ in probability; for $z_n=S_0$ this is
(IN), with $\delta_{S_0}=O_P(r_n)$).
- (4), (5): $P^*(z_n\in\mathcal S,\ \widehat{\mathrm{HPM}}\ne z_n)\to0$; on $\{z_n\in\mathcal T\}$ the list errors and
  $|Z^{\rm list}/Z-1|$ are at most $\delta_{z_n}$. For $z_n=S_0$: $P^*(S_0\in\mathcal S,\ \widehat{\mathrm{HPM}}\ne S_0)\le2C_Er_n$.
- (1): for fixed $a,\theta>0$, $P^*(D_r>\theta,\ W_r\ge a)\to0$, and for the pooled estimate
  $P^*(D>\theta,\ \min_rW_r\ge a)\to0$, also for a growing number of islands: on $\{\min_rW_r\ge a\}$,
  $D\le(aR)^{-1}\sum_rW_r\bar e_r$, whose conditional mean is at most $(B+5)\delta_z/a$. Hence
  $P^*\big(\min_rW_r\ge a,\ \widehat{\mathrm{MPM}}\ne z_n\big)\to0$. Nothing is said about the accuracy of the evidence.
- (3): $P^*(D>b+\varepsilon)\to0$ for every $\varepsilon>0$; $P^*(b\le\tfrac12-\epsilon,\ \widehat{\mathrm{MPM}}\ne z_n)\to0$ for
  every fixed $\epsilon>0$.
- (2): if $o_0(z_n)\to0$ in probability, then $P^*(|W_r-1|>\varepsilon)\to0$ and $P^*(D>\varepsilon)\to0$ for every
  $\varepsilon>0$, with no event of the run to check.
- For a general $B_n$, "$B_n\le16$" is replaced by $(B_n+5)\rho_{z_n}=o_P(1)$. This controls only the move-count term;
  consistency of the primary inclusion estimates also needs the other term (the evidence shortfall in (1), or $b_n$
  in (3)).
- The theorem is target-agnostic. Only the supplier Theorem 2(b)/Corollary 1 ($z_n=S_0$) is used here.

### 2.2 Theorem 5, part C (certificate). Sampler untouched

All checks are read on the outputs of the uninterrupted run of the method in question, with
$\hat H:=\widehat{\mathrm{HPM}}$ its best scored model (in the augmented method: **after** every search and closure).
$t\ge0$ is a tolerance.
- **(AG-M)** $\widehat{\mathrm{MPM}}=\hat H$.
- **(AG-P)$_t$** $\hat D:=\max_j|\widehat{\mathrm{PIP}}_j-\mathbf 1\{j\in\hat H\}|\le t$.
- **(EV)$_t$** $|\hat Z/\gamma(\hat H)-1|\le t$.
- **Check (H)**, for a fixed cap $u\ge1$. A model $S\in\Omega$ is *add-stationary* when
  $\gamma(S\cup\{j\})\le\gamma(S)$ for every $j\notin S$ with $S\cup\{j\}\in\Omega$. The method tests a finite list
  $\mathcal C_H\subseteq\Omega$ of candidates, chosen from the data and the run before any score of check (H) is
  made (row N5-d1). **(H) passes at $\hat S\in\mathcal C_H$** when (H1) $|\hat S|\le u$ and (H2) $\hat S$ is
  add-stationary. The **subset closure** then scores every subset of every passing candidate. The closure is a
  search, not a pass condition.
  In the augmented method $\mathcal C_H$ is the list of row N5-d1: the best scored model at that time; the returned
  model of the final local search; the returned model of LS0, when LS0 is run. Duplicate entries are one candidate.
  The test never adds a newly scored model to the list.

**Theorem C1 (joint false-pass bounds).**
(a) *Any data.* For every valid data set, calibration, $N,R,T,L$ and $z\in\Omega$: on $\{\hat H=z\}$,
(AG-M) gives $\widehat{\mathrm{MPM}}=z$; (AG-P)$_t$ gives $D\le t$; (EV)$_t$ gives
$\pi(z)(1-t)\le\hat Z/Z\le\pi(z)(1+t)$, hence $|\hat Z/Z-1|\le t+\delta_z$.
(b) *Large samples.* Under the hypotheses of Theorem 2(b), for every calibration, all $N,R,T,L$ and every sequence
$t_n\ge0$:
$$P^*\big(S_0\in\mathcal S,\ \text{(AG-M) passes},\ \widehat{\mathrm{MPM}}\ne S_0\big)\le2C_Er_n,\qquad P^*\big(S_0\in\mathcal S,\ \text{(AG-P)}_{t_n}\text{ passes},\ D>t_n\big)\le2C_Er_n,$$
$$P^*\Big(S_0\in\mathcal S,\ \text{(EV)}_{t_n}\text{ passes},\ \big|\hat Z/Z-1\big|>t_n+1-\Pi(S_0\mid D_n)\Big)\le2C_Er_n .$$
($D$ is taken at $z=S_0$.) So a check can pass on a wrong output only if $S_0$ was never scored, up to probability
$2C_Er_n$. Consistency of the primary inclusion estimates through (AG-P) needs $t_n\to0$.

**Theorem C2.** Let $C_{\rm cert}(u):=\sqrt{2u}+\sqrt2$.

**(i) Containment (a property of the posterior).** Assume A1 to A4 and A6 with $1\le s_0\le s$, the floor of
A7′(a) on the window $u$ (row A7′$^u$(a)), and A7′(b) with a fixed $C_\beta>C_{\rm cert}(u)/\varphi$. Then
$$P^*\big(\text{some }S\in\Omega\text{ with }|S|\le u\text{ and }S\not\supseteq S_0\text{ is add-stationary}\big)\to0 .$$
Hence, for every list of candidates, $P^*\big(\text{(H) passes at some }\hat S\in\mathcal C_H\text{ with }\hat S\not\supseteq S_0\big)\to0$.
For $u<s_0$: (H) passes with vanishing probability.

**(i′) Shipped engine (row N5-f; no code change).** Under the assumptions of (i),
$$P^*\big(\text{a local search of the final run ends with `no\_improvement` at a model }C,\ |C|\le u,\ C\not\supseteq S_0\big)\to0 .$$

**(ii) Best model (augmented method; row N5-d1).** Assume the hypotheses of Theorem 2(b), the floor of A7′(a)
on the window $\max\{j_0,u\}$ (row A7′$^u$(a)), and A7′(b) with a fixed
$C_\beta>\max\{C_{\rm sel}(s,A),\,C_{\rm cert}(u)/\varphi\}$. Then, for every calibration and all $N,R,T,L$, in the
uninterrupted run of the augmented method,
$$P^*\big(\text{(H) passes at some }\hat S\in\mathcal C_H,\ \ \hat H\ne S_0\big)\to0 .$$
Hence the three bounds of C1(b) hold with "(H) passes at some $\hat S\in\mathcal C_H$" in place of
"$S_0\in\mathcal S$" and $o(1)$ in place of $2C_Er_n$.
*Converse (joint form).* $P^*\big(S_0\in\mathcal C_H,\ s_0\le u,\ \text{(H) fails at }S_0\big)\le2C_Er_n$.

**Statement about the augmented method. No released engine implements it (`method-v3.1.1-listpip` does not). It certifies no fit until release gate RG-5 passes.**
(This label belongs to (ii). Parts (i) and (i′) carry no label and use no N5-d row.)

*Notes.*
(i) **At Theorem 2's own constant.** The maximum in (ii) equals $C_{\rm sel}(s,A)$ exactly when
$\varphi\,C_{\rm sel}(s,A)\ge\sqrt{2u}+\sqrt2$. On that domain the hypothesis on the signal is the one of Theorem
2(b) and nothing more. This is a comparison of two sufficient proof constants, at the present value of
$C_{\rm sel}$, which is not sharp. Outside the domain the theorem asks more than Theorem 2(b). Some extra
condition is needed for a check based on add-stationarity: when $\varphi\,C_\beta<\sqrt2$ there is a design
satisfying every hypothesis of Theorem 2(b) in which a wrong model is add-stationary with probability tending
to one (§5). For $\sqrt2\le\varphi\,C_\beta\le\sqrt{2u}+\sqrt2$ nothing is proved either way. The example
concerns add-stationarity; it does not show that the conclusion of (ii) fails.
(Note (ii) of round 1 is deleted; it is now the last sentence of part (i). The next three notes attach to part (ii).)
(iii) A trapped model $S_0\cup\{j,k\}$ of size at most $u$ is repaired by the closure.
(iv) The closure is performed at every passing candidate, also when one of its subsets scores above it. The guarantee
covers the whole list $\mathcal C_H$, because the event of part (i) is simultaneous over all models of size at most $u$.
(v) Agreement of the models, (AG-M), allows individual inclusion estimates arbitrarily close to one half; only
(AG-P) with $t_n\to0$ covers the inclusion estimates.

**What Theorem C does not say.** The bounds are joint. "A run that passes is right" is a conditional statement; it
would need the pass frequency to stay bounded below, which is neither assumed nor claimed here. The measured pass
frequencies belong in a later remark.

### 2.3 Corollary G (guarded delivery; shared by every statement above and below)
The engine's final call has a time guard (L-27). Take the guarded ideal call with the same inputs and streams as the
uninterrupted run, and let $C_n$ be the event that it returns with completed status. On $C_n$ it delivers the outputs
of the uninterrupted run. So, for every **error event** $E$ of the uninterrupted run that appears in this file (a
report that differs from $S_0$, an error above a stated bound, a false pass), and $E^{\rm g}$ the same event read on the
delivered outputs,
$$P^*\big(C_n\cap E^{\rm g}\big)\le P^*(E).$$
Hence every statement $P^*(E)\to0$, and every $O_P$ tail, holds **jointly with completion**. Nothing is claimed
conditionally on completion. No probability that the guarded call delivers a correct fit is claimed: that would need
$P^*(C_n)$, which no row controls.

### 2.4 Corollary S (SEARCH COROLLARY: scoring only)

*Label, to travel with the statement.* This corollary is proved by exact scoring of a model that a deterministic
search has reached, not by the particles. It would hold with the islands deleted. Its median-model statement is the
best-model statement relabelled.

**Search property (SP).** $P^*(S_0\notin\mathcal S)\to0$.

**Corollary S.** Assume the hypotheses of Theorem 2(b), row N5-a and (SP).
Then, for every calibration and all $N,R,T,L$, in the uninterrupted run,
$$P^*\Big(\widehat{\mathrm{HPM}}\ne S_0\ \text{ or }\ \mathrm{MPM}^{\rm list}\ne S_0\ \text{ or }\ \max_j\big|\mathrm{PIP}^{\rm list}_j-\mathbf 1\{j\in S_0\}\big|>1-\Pi(S_0\mid D_n)\ \text{ or }\ \frac{Z^{\rm list}}{Z}<\Pi(S_0\mid D_n)\Big)\to0 .$$
So for every $\varepsilon>0$ there is $K_\varepsilon$ with
$P^*\big(\max_j|\mathrm{PIP}^{\rm list}_j-\mathbf 1\{j\in S_0\}|>K_\varepsilon r_n\big)\le\varepsilon$ and
$P^*\big(|Z^{\rm list}/Z-1|>K_\varepsilon r_n\big)\le\varepsilon$ for all large $n$.
Also Theorem C1(b) holds without the event $\{S_0\in\mathcal S\}$, with $o(1)$ in place of $2C_Er_n$.
**Not covered:** the primary $\widehat{\mathrm{PIP}}_j$, $\widehat{\mathrm{MPM}}$, $\hat Z$.

**When (SP) holds.**
- **SP-0 (shipped engine; row N5-b; no code change).** On the event that $S_0$ lies inside one block (which needs
  $s_0\le16$), $S_0\in\mathcal S$. For $s_0=1$ this event is the retention of one column, so (SP) holds. No
  probability is claimed for the event when $s_0\ge2$.
- **SP-1 (PathSearch; augmented method; row N5-d2).**
  **Statement about the augmented method. No released engine implements it (`method-v3.1.1-listpip` does not). It certifies no fit until release gate RG-5 passes.**
  *PathSearch*, in the words of row N5-d2. It runs after the islands, on the standardised data, and reads no
  variate. $F^{(0)}=\emptyset$. For $k=1,\dots,K$, with $K=\min(p,\lfloor n/2\rfloor)$ the size cap of $\Omega$: a column
  $j\notin F^{(k-1)}$ is eligible when $(I-P_{F^{(k-1)}})x_j\ne0$; if none is eligible the path stops; otherwise
  $F^{(k)}$ adds the eligible column with the largest $\{x_j^\top(I-P_{F^{(k-1)}})y\}^2/\lVert(I-P_{F^{(k-1)}})x_j\rVert^2$,
  ties to the smallest index. The members of $F^{(k)}$ are ordered by decreasing
  $$\tau_j(F):=\frac{\lvert x_j^\top(I-P_{F\setminus\{j\}})\,y\rvert}{\lVert(I-P_{F\setminus\{j\}})\,x_j\rVert}\ =\ \frac{\lvert\hat\beta_j\rvert}{\sqrt{(G_F^{-1})_{jj}}},\qquad F=F^{(k)},$$
  ties to the smallest index, and the nested prefixes of lengths $1,\dots,k$ are scored with the exact scorer. At
  most $K(K+1)/2$ models are scored. Eligibility is exact under (I1), like every comparison of the engine rows.
  **Totality of the ranking (stated once; rows and gate refer here).** Each added column has a nonzero residual on
  the span of the earlier ones, so the columns of $F=F^{(k)}$ are linearly independent and $G_F=X_F^\top X_F$ is
  positive definite. Hence $\lVert(I-P_{F\setminus\{j\}})x_j\rVert^2=1/(G_F^{-1})_{jj}>0$ for every $j\in F$, the least-squares
  coefficient $\hat\beta=G_F^{-1}X_F^\top y$ exists, $\hat\beta_j=x_j^\top(I-P_{F\setminus\{j\}})y/\lVert(I-P_{F\setminus\{j\}})x_j\rVert^2$
  (Frisch–Waugh), and the two forms of $\tau_j(F)$ are equal. $\tau_j$ contains no residual variance. It is therefore
  a finite nonnegative number on every valid data set, also on a perfect fit (residual sum of squares zero, for
  example $y=x_1$), where the $|t|$-statistic is $0/0$; equal values, including several zeros, are ordered by the
  tie rule. When the residual sum of squares is positive, $\tau_j$ is the $|t|$-statistic times the common residual
  scale, so it gives the same order. For $k=1$, $P_\emptyset=0$ and $\tau_j=|x_j^\top y|/\lVert x_j\rVert$.
  Assume A1–A6, $1\le s_0\le s$, and, **printed**:
  - **window (row A7⁺(a)):** the floor of A7′(a) for every $J$ outside $S_0$ with $|J|\le k'_1:=\max\{j_0,k'_{\rm fix}\}$,
    $$k_{\rm stage}=\Big\lceil\frac{4s}{\varphi^2}\log\frac{4s^2}{\varphi^2}\Big\rceil,\qquad k'_{\rm fix}=s\,k_{\rm stage};$$
  - **constant:** A7′(b) with $C_\beta>\max\{C_{\rm sel}(s,A),\,C_{\rm path}(s,\varphi)\}$,
    $$C_{\rm path}(s,\varphi)=\frac{4\sqrt s\,\sqrt{2(k'_{\rm fix}+s+1)}}{(1-2^{-1/2})\,\varphi}.$$
  Then (SP) holds for the augmented method. No bound on $b_{\max}/b_{\min}$ is assumed. **The guarantee needs
  $K\ge\min(p,k'_{\rm fix})$**, which holds for $n\ge2k'_{\rm fix}$.
  *Sizes at $s=10$, $\varphi^2=0.25$:* $k_{\rm stage}=1{,}181$, $k'_{\rm fix}=11{,}810$ nulls (against $j_0=31$ at $A=1$);
  $C_{\rm path}\approx1.3\times10^4$, about 125 times $C_{\rm sel}(10,1)$. Under Corollary 1 (fixed standardised effects)
  the constant is immaterial: the condition holds from some $n$ on.

### 2.5 Corollary V (visit corollary; conditional)

Let $\Pi(z_n\mid D_n)\to1$ in probability and $B_n\le16$ (N5-e). By Theorem T(3),(4) and row N5-c (a visited model is
scored): $D_n\le b_n+U_n$ with $U_n=O_P(\rho_{z_n})$, and for every fixed $\epsilon>0$
$$P^*\big(b_n\le\tfrac12-\epsilon,\ \widehat{\mathrm{MPM}}\ne z_n\text{ or }\widehat{\mathrm{HPM}}\ne z_n\big)\to0 .$$
Therefore:
- **under (V½)**, that is, if $P^*(C_n,\ b_n>\tfrac12-\epsilon)\to0$ for some fixed $\epsilon>0$, then
  $P^*(C_n,\ \widehat{\mathrm{MPM}}\ne z_n\text{ or }\widehat{\mathrm{HPM}}\ne z_n)\to0$;
- **under (V0)**, that is, if $P^*(C_n,\ b_n>\varepsilon)\to0$ for every $\varepsilon>0$, then
  $P^*(C_n,\ D_n>\varepsilon)\to0$ for every $\varepsilon>0$.

In both implications $C_n$ may be replaced by the whole uninterrupted experiment. (V½) and (V0) are **hypotheses of
this corollary**. They are not assumed to hold, have no ledger row and no empirical gate here; phase 1 assumes no
frequency of visits, of completion or of passes.
**Sufficient conditions, not assumed** (from Theorem T and Theorem 4): $o_0(z_n)\to0$ in probability (T(2)); a tight
lower tail of $W_r$, $\lim_{a\downarrow0}\limsup_nP^*(W_r<a)=0$ (from $\mathbb E_0[W_rb_r]\le\delta_z$);
$T_n(M_n-1)=o_P(N_n)$.

---

## 3. Assumptions

Rows are quoted from `Theory_work/LEDGER.md` (main), with their IDs. L-34 to L-42 are the Theorem 5 rows written by
the manager from the round-1 rulings.

### 3.1 Existing rows and the input (used as given)

| Item | Tag | Used by | Where (§4) |
|---|---|---|---|
| Valid data | uses L-17 | all | P0 |
| Exact arithmetic | uses L-11 | all (marks, kernels, scores, order $\succ$); the eligibility and ranking comparisons of the augmented definitions | P0, T4, C2, SP-1 |
| Ideal random numbers | uses L-12 (not its independence clause) | T(1)–(3) | P0, T1–T3 |
| Exact block sampling | uses L-13 | T(1)–(3) (independence step reversible; start draws in (FK)) | P0, T2 |
| Frozen calibration | uses L-14 | all conditional statements | P0 |
| Uninterrupted final experiment | uses L-15 | all | P0 |
| Multinomial resampling at every stage; no resampling after stage $T$ | uses L-22 | T(1), T(2), **both** claims of T(3): the first through its last sentence (no resampling after stage $T$), the second through (FK) | T1–T3 |
| Independent moves | uses L-23 | T(3) (single-path law); (FK) | T3 |
| The moves | uses L-24 | T(1)–(3) (reversibility, stay lemma) | P1 |
| Recording before the draw | uses L-25 | T(1), T(3); (AG-P) | P1, T1, T3 |
| Scoring | uses L-26 | T(4); C1; C2(ii); S | T4, §4.6 |
| Time guard | uses L-27 | Corollary G only | G |
| (IN) conclusion of Theorem 2(b) / Corollary 1 | INPUT (no row); rests on L-01 to L-07 | large-sample readings; C1(b); C2(ii); S; V with $z_n=S_0$ | T∞, C1, §4.6, §4.7 |
| A1, A2 ($1\le s_0\le s$), A3, A4, A6, A7′(a), A7′(b) | uses L-01, L-02, L-03, L-04, L-06, L-07 | Lemma D, Lemma C (C2(i), (i′), (ii)); SP-1 (S) uses L-01 to L-04 and L-07 directly | §4.4, §4.5, §4.6, §4.7 |
| A5 | uses L-05 | only through (IN) | — |

No row is changed. Theorem 4 is not marked REVISIT.

**Use map of Theorem C2.** Lemma C and C2(i) use L-01 to L-04, L-06, L-07 and the window row L-41; they use no A5,
no (IN) and no engine row. C2(i′) adds N5-f (L-40). C2(ii) adds N5-d1 (L-37), (IN) and L-26.

### 3.2 Theorem 5 rows, Route F

Code references are to `Scripts/SMC_BVS/core` at tag `method-v3.1.1-listpip` (7100bb3b). The statements, Test texts
and statuses are those of the ledger at main 94038817, written from the round-1 rulings. Evidence cell of every row:
T5 phase 1b R1 `JUDGE_RULINGS.md` (`dept/theory-t5` 7f7f7897), plus the items named in the row.

**L-34. N5-a. Status: passed.**
- *Exact statement.* "**N5-a (Top store and list outputs).** The store $\mathcal T$ holds the
  $\min\{|\mathcal S|,40p+1\}$ $\succ$-largest models of the scored set $\mathcal S$; in particular
  $\widehat{\mathrm{HPM}}\in\mathcal T$. The list outputs are the exact renormalisation of $\gamma=\varpi m$ on
  $\mathcal T$: $\mathrm{PIP}^{\rm list}_j=\sum_{S\in\mathcal T,S\ni j}\gamma(S)/\sum_{S\in\mathcal T}\gamma(S)$,
  $\mathrm{MPM}^{\rm list}=\{j:\mathrm{PIP}^{\rm list}_j>1/2\}$, $Z^{\rm list}=\sum_{S\in\mathcal T}\gamma(S)$."
- *Used in.* T(5); Corollary S.
- *Test.* "Route F (Fundamental): definition of the list outputs; design fixed in the code. v3 conformance at
  tag method-v3.1.1-listpip: Yes, given I1, for a completed fit; read by the three council seats and the judge.
  `cpp/v3_ledger.h:35–57` (order; the store keeps the capacity-best of everything offered), `:78` (capacity
  $40p+1$, HPM order), `:89–94` and `:104–113` (every fresh score is offered to the best-model record and to the
  store); `cpp/v3_util.h:121–126` (the same order as the best-model rule); `cpp/v3_core.cpp:407–409` (ledger and
  cache are created inside the final run), `:427` (inherited models are offered to the record and the store
  through `offer_stores`; they do not enter the cache), `:358–362, 366, 510` (the store is returned);
  `v3_run.R:210, 220, 245–268`; `v3_fit.R:176` (list fields only on a completed fit). Two exceptions, neither on a
  completed fit's path to the store: `cpp/v3_core.cpp:502` offers to the best-model record alone, in the
  numerical-failure branch; the centre of the final local search enters the cache without a score event
  (`cpp/v3_engine.h:382`, called at `cpp/v3_core.cpp:456`), and it is the current best model, already offered."

**L-35. N5-b. Status: passed.**
- *Exact statement.* "**N5-b (Block tables scored).** Every block submodel $U\subseteq C_b$ with $|U|\le K$
  belongs to the scored set of the final run."
- *Used in.* Corollary S, case SP-0 only.
- *Test.* "Route F (Fundamental): design fixed in the code. v3 conformance at tag method-v3.1.1-listpip: Yes,
  given I1; read by the three council seats and the judge. `cpp/v3_start.h:76–98` (every $U\subseteq C_b$ with
  $|U|\le K$ is scored; larger ones are left NaN); `cpp/v3_core.cpp:372–387` (every non-NaN table entry is a fresh
  score event), `:408` (called in the final run, before the islands)."

**L-36. N5-c. Status: passed.**
- *Exact statement.* "**N5-c (Occupied models scored).** Every model occupied by a particle of a final island at
  any time, and every feasible candidate actually formed by a final move, accepted or not, belongs to the scored
  set. (An infeasible Gibbs addition and a neighbour step with no candidate form no candidate.)"
- *Used in.* Corollary V only ("visited implies scored").
- *Test.* "Route F (Fundamental): design fixed in the code. v3 conformance at tag method-v3.1.1-listpip: Yes,
  given I1; read by the three council seats and the judge. `cpp/v3_engine.h:89–101` (`eval` emits one score event
  per evaluated model), `:286–292` (every start state is evaluated). A candidate is evaluated before it can
  become the state: Gibbs `:120–122`, then `:131`; uniform swap `:152–153`, then `:158`; neighbour swap
  `:172–174`, then `:179`; independence `:184–186`, then `:191`. Resampling copies evaluated states (`:324–327`)."

**L-37. N5-d1. NEW, Route F, definition of the augmented method. Status: accepted, pending J1-1, J1-2 and owner decision D-1.**
- *Exact statement.* "**N5-d1 (Check (H) and subset closure; definition of the augmented method).** After the
  final run the augmented method applies check (H), with the fixed cap $u$, to exactly these candidates, fixed
  before any score of check (H) is made: the best scored model at that time; the returned model of the final
  local search; the returned model of LS0, when LS0 is run. A candidate $\hat S$ passes when $|\hat S|\le u$ and
  $\gamma(\hat S\cup\{j\})\le\gamma(\hat S)$ for every $j\notin\hat S$ with $\hat S\cup\{j\}\in\Omega$. Every subset of
  every passing candidate joins the scored set. Check (H) is a deterministic function of the data and of the
  run's outputs at the time it runs; it reads no variate and changes no particle, weight, evidence factor or
  recording. $\widehat{\mathrm{HPM}}$, the store $\mathcal T$ and the list outputs are those of the enlarged
  scored set."
- *Used in.* C2(ii).
- *Conformance.* No: not implemented at `method-v3.1.1-listpip`.
- *Test.* "Route F (Fundamental): definition of the augmented method, by construction. Conformance at tag
  method-v3.1.1-listpip: **No, not implemented**; stated plainly in the theorem file with C2(ii). The row says
  that the method is well defined, not that an engine performs it. Implementation is checked at release gate
  RG-5, which is not a ledger status."
- *Why the definition is exact and total.* The three candidates exist on every completed final run (LS0 only when
  it is run) and are fixed before check (H) scores anything. (H1) and (H2) are finite comparisons of exact scores
  (I1). The closure of a candidate of size at most $u$ is a finite set of models of $\Omega$.

**L-38. N5-d2. NEW, Route F, definition of the augmented method. Status: accepted, pending J1-1, J1-2 and owner decision D-1; removed if the owner drops PathSearch.**
- *Exact statement.* "**N5-d2 (PathSearch; definition of the augmented method).** After the islands the
  augmented method runs PathSearch on the standardised data. $F^{(0)}=\emptyset$. For $k=1,\dots,K$, with
  $K=\min(p,\lfloor n/2\rfloor)$: a column $j\notin F^{(k-1)}$ is eligible when $(I-P_{F^{(k-1)}})x_j\ne0$; if none
  is eligible the path stops; otherwise $F^{(k)}$ adds the eligible column with the largest
  $\{x_j^\top(I-P_{F^{(k-1)}})y\}^2/\lVert(I-P_{F^{(k-1)}})x_j\rVert^2$, ties to the smallest index. The members of
  $F^{(k)}$ are ordered by decreasing
  $\tau_j=\lvert x_j^\top(I-P_{F^{(k)}\setminus\{j\}})y\rvert/\lVert(I-P_{F^{(k)}\setminus\{j\}})x_j\rVert$, ties to the
  smallest index, and the nested prefixes of lengths $1,\dots,k$ are scored with the exact scorer. At most
  $K(K+1)/2$ models are scored; each lies in $\Omega$ and joins the scored set. PathSearch reads no variate and
  changes no particle, weight, evidence factor or recording. $\widehat{\mathrm{HPM}}$, the store $\mathcal T$ and
  the list outputs are read after it."
- *Used in.* Corollary S, case SP-1 only.
- *Conformance.* No: not implemented at `method-v3.1.1-listpip`.
- *Test.* "Route F (Fundamental): definition of the augmented method, by construction. Conformance at tag
  method-v3.1.1-listpip: **No, not implemented**; stated plainly in the theorem file with Corollary S, case SP-1.
  The row says that the method is well defined, not that an engine performs it. Implementation is checked at
  release gate RG-5, which is not a ledger status."
- *Why the definition is exact and total.* The ranking is defined on every valid data set, perfect fits included
  (§2.4, "Totality of the ranking"). Every prefix has at most $k\le K$ members, so it lies in $\Omega$. Every
  comparison is exact under (I1).

**L-39. N5-e. Status: passed.**
- *Exact statement.* "**N5-e (Move count).** $B_n=\min(\lfloor\sqrt n\rfloor,\lfloor\sqrt p\rfloor,16)\le16$."
- *Used in.* Every large-sample statement about the primary inclusion estimates (T(1), T(3), Corollary V).
- *Test.* "Route F (Fundamental): design fixed in the code. v3 conformance at tag method-v3.1.1-listpip: Yes;
  read by the three council seats and the judge. `v3_preprocess.R:22` (the rule, on the retained $p$);
  `v3_setup.R:66–70` (the production setup uses this single $B$); `cpp/v3_core.cpp:410` (the engine receives it);
  `cpp/v3_core.cpp:145–146, 274` (the engine rejects every $B$ outside $1..16$, so $B\le16$ holds for every
  setup)."

**L-40. N5-f. Status: accepted, pending J1-3.**
- *Exact statement.* "**N5-f (Certified endpoints are add-stationary).** A local search of the final run (the
  final local search; LS0, when it is run) that terminates with `no_improvement` at a model $C$ has scored every
  $C\cup\{j\}$, $j\notin C$, when $|C|<K$, and none of them has $\gamma(C\cup\{j\})>\gamma(C)$. So (H2) holds at $C$."
- *Used in.* C2(i′); the reuse of a completed scan for (H2) in the release gate.
- *Test.* "Route F (Fundamental): design fixed in the code. v3 conformance at tag method-v3.1.1-listpip: Yes,
  given I1; read by Council-Fable and the judge, the other two seats to confirm in round 2.
  `cpp/v3_engine.h:394–399` (every flip is scanned; an addition is skipped only when $|C|\ge K$), `:407–415`
  (`no_improvement` only when no scanned neighbour has $F>F(C)$), `:97` ($F=\log\varpi+\log m$);
  `cpp/v3_core.cpp:456, 476` (the two searches)."

### 3.3 Theorem 5 rows, Route L (Literature)

**L-41. A7′$^u$(a). Status: passed.**
- *Exact statement.* "**A7′$^u$(a) (Small-set floor on the certificate window).** A7′(a) with $j_0$ replaced by
  $\max\{j_0,u\}$, for the fixed cap $u$ of check (H)."
- *Used in.* C2 (Lemma C on the window $u$; C2(ii) with Theorem 2(b)). New only when $u>j_0$.
- *Test.* "Route L (Literature), the route of L-07(a) and L-31: implied by a verified stronger condition, (4.5)
  of Zhang and Huang (2008), arXiv:0808.0967v1 p. 14, for centred predictors (zero mean is assumed in their
  Proposition 2, not printed with (4.5)), with $\varphi^2=\rho_*/\rho^*$ (derived); that condition bounds every
  finite set, so the window is covered. Same type, not a match: Yang, Wainwright and Jordan (2016), Assumption
  B, RE$(s)$ with $s=Ks^*$, arXiv:1505.07925v1 pp. 8–9 (a fixed floor on an uncentred normalised sample Gram
  matrix over all supports up to a fixed multiple of the true size; it backs the type of window, and the
  paper's own $K$ is not claimed to cover ours); Song and Liang (2023), A1(3), arXiv:1712.08964v2 p. 4 (a fixed
  floor on an uncentred, unstandardised sample Gram matrix of bounded columns over all subsets up to a diverging
  size; no floor and no value of $\varphi$ transfers). It holds on every window for correlation $\rho^{|j-k|}$
  with $\varphi^2=(1-|\rho|)/(1+|\rho|)$ and for equicorrelation $\rho\in[0,1)$ with $\varphi^2=1-\rho$ (derived,
  as in L-07). The passage from the population floor to the sample Gram matrix is Lemma D of the theorem file,
  not a claim of a cited paper."
- *Evidence.* T5 phase 1b R1 `CITE_VERIFY.md`, items W-1, W-2, W-3; T2 phase 1 R1 `CITE_VERIFY.md`, item 9(c).

**L-42. A7⁺(a). Status: passed; removed if the owner drops PathSearch.**
- *Exact statement.* "**A7⁺(a) (Small-set floor on the path window).** A7′(a) with $j_0$ replaced by
  $k'_1:=\max\{j_0,k'_{\rm fix}\}$, $k'_{\rm fix}=s\,\lceil(4s/\varphi^2)\log(4s^2/\varphi^2)\rceil$."
- *Used in.* Corollary S, case SP-1 only.
- *Test.* "Route L (Literature), the route of L-07(a) and L-31: implied by (4.5) of Zhang and Huang (2008),
  arXiv:0808.0967v1 p. 14, for centred predictors, with $\varphi^2=\rho_*/\rho^*$ (derived); that condition
  bounds every finite set, so this window is covered. Same type, not a match: Song and Liang (2023), A1(3),
  arXiv:1712.08964v2 p. 4 (uncentred, unstandardised; its size bound diverges, so every fixed window is
  eventually inside it); Yang, Wainwright and Jordan (2016), Assumption B, arXiv:1505.07925v1 pp. 8–9 (backs the
  type only). Narisetty and He (2014), Condition 4.5, is not a match and is not cited. $k'_1$ is a fixed integer
  for fixed $(s,A,\varphi)$: 11,810 at $s=10$, $\varphi^2=0.25$. When $p-s_0\le k'_1$ the row is the floor on the
  correlation matrix of all predictors. It holds on every window for correlation $\rho^{|j-k|}$ and for
  equicorrelation $\rho\in[0,1)$ (derived, as in L-07)."
- *Evidence.* As for L-41.

**Not rows.** The quantifiers $C_\beta>C_{\rm cert}(u)/\varphi$ and $C_\beta>C_{\rm path}(s,\varphi)$ sit in the statements, as
$C_\beta>C_{\rm sel}$ does in Theorem 2 (L-07 names only $C_\beta$). (IN), the search property (SP), (V½) and (V0) are an
input and hypotheses of corollaries, not assumptions. The checks are observed on the run. Release gate RG-5 (§7) is
not a ledger row and has no ledger status.

---

## 4. Proof sketch (where each assumption is used)

### 4.1 Common facts
- **P0 (reduction).** [L-11 to L-15, L-17] Fix valid data and a frozen calibration. The island is the object of
  `THM4.md` Definition 1; $z$ is fixed.
- **P1 (stay lemma; marks).** [L-24, L-13; `THM4.md` Lemma 3] Each step $P$ is $q_\varphi$-reversible, so
  $q_\varphi(z)P(z,y)\le q_\varphi(y)$. The $p$ Gibbs steps move to the distinct models $z\triangle\{j\}$ and cost one
  unit $\{1-q_\varphi(z)\}/q_\varphi(z)$ together; each of the other $B+2$ steps costs at most one unit. So a round
  started at $z$ stays at $z$ throughout with probability at least $1-(B+3)\{1-q_\varphi(z)\}/q_\varphi(z)$. [L-25, L-11]
  At $z$: $|o_j(z,1)-\mathbf 1\{j\in z\}|=\pi(z\triangle\{j\})/\{\pi(z)+\pi(z\triangle\{j\})\}\le\delta_z$.

### 4.2 Theorem T
- **T1 (part 1).** [L-12, L-22, L-23; (FK)] Under $\bar\pi$ the state entering each measured round has law $\pi$
  (`THM4.md` Lemma 4(a)). It differs from $z$ with probability $\delta_z$; if it equals $z$ the round leaves with
  probability at most $(B+3)\rho_z$ (P1); otherwise every mark is within $\delta_z$. So
  $\bar\pi(e)\le\delta_z+\pi(z)(B+3)\rho_z+\delta_z=(B+5)\delta_z$. (FK) with $g=e$: $\mathbb E_0[W_r\bar e_r]=\bar\pi(e)$.
  Since $\bar e_r\in[0,1]$: $\bar e_r\le W_r\bar e_r+(1-W_r)^+$. Markov for the tail.
- **T2 (part 2).** [L-22, L-13, L-24; (FK)] Put $a_t=q_{\xi_t}(z)$, $u_t(x)=q_{\xi_t}(x)/a_t$, $\mathsf D_t=W_{(t)}/a_t$. The
  evidence recursion gives $\mathsf D_{t+1}=\mathsf D_t\,\eta_t(h_{t+1})$, $h_{t+1}(x)=e^{\Delta_{t+1}[d(x)-d(z)]}$, and
  $u_th_{t+1}=u_{t+1}$. So $(\mathsf D_t-\mathsf D_{t+1})^+\le\mathsf D_t\,\eta_t\{(1-h_{t+1})^+\}$, and by (FK) its mean is at
  most $\sum_{x\ne z}\{u_t(x)-u_{t+1}(x)\}^+$. For each $x$, $u_t(x)=u_0(x)e^{\xi_t[d(x)-d(z)]}$ is monotone in $t$, so the
  drops telescope: $\sum_t\mathbb E_0(\mathsf D_t-\mathsf D_{t+1})^+\le\sum_{x\ne z}\{u_0(x)-u_T(x)\}^+\le o_0(z)$. With
  $\mathsf D_0=1/\pi_0(z)$, $\mathsf D_T=W_r/\pi(z)$ and $1/\pi(z)-1/\pi_0(z)=\rho_z-o_0(z)$:
  $\mathbb E_0(1-W_r)^+\le\pi(z)\{(\rho_z-o_0)^++o_0\}=\pi(z)\max\{o_0,\rho_z\}$. No $T$, $N$ or $M_n$. (Re-derived here.)
- **T3 (part 3).** [L-22 for both claims, L-23, L-24, L-25] As in `phase1/round1/MERGED.md` P1–P5: there is no
  resampling after stage $T$ (last sentence of L-22), so, given the
  island's history up to burn-in, a particle's remaining path is a chain of $L+4$ rounds from its entry state; at its
  first visit the state is $z$, and $\delta_z\le\pi/\pi(z)$ is preserved by every later kernel; one measured round from a
  law $\le c\pi$ has expected largest mark error at most $c\,\pi(z)(B+5)\rho_z$. Linearity over particles and islands.
  Second claim: (FK) with $g$ = "no visit", and a stationary chain is at $z$ at the entry time with probability $\pi(z)$.
- **T4 (part 4).** [L-26, L-11] $\pi(z)>1/2$ makes $z$ the $\succ$-largest model of $\Omega$ and puts every
  $\mathrm{PIP}_j$ on $z$'s side of one half; $\widehat{\mathrm{HPM}}$ is the $\succ$-largest scored model.
- **T5 (part 5).** [N5-a] Conditioning a probability on a set of mass $\pi(\mathcal T)$ moves it by at most
  $1-\pi(\mathcal T)$; $1-\pi(z\mid\mathcal T)\le\delta_z$; $Z^{\rm list}=Z\pi(\mathcal T)$; the store keeps the best scored model.
- **T∞ (large samples).** [(IN), N5-e] $\delta_{z_n}\to0$ in probability; bounded convergence on the capped conditional
  bounds; $P^*(\pi(S_0)\le\tfrac12)\le2E^*\delta_{S_0}\le2C_Er_n$.

### 4.3 Theorem C1 and Corollary G
- **C1(a).** On $\{\hat H=z\}$ the first two are identities of events. $\hat Z/Z=\pi(z)\,\hat Z/\gamma(z)$ gives the third:
  $1-\pi(z)(1-t)\le\delta_z+t$ and $\pi(z)(1+t)-1\le t$.
- **C1(b).** [(IN), L-26] By (a), each false-pass event intersected with $\{S_0\in\mathcal S\}$ lies in
  $\{S_0\in\mathcal S,\ \hat H\ne S_0\}\subseteq\{\Pi(S_0\mid D_n)\le\tfrac12\}$ (T(4)), of probability at most $2C_Er_n$.
- **G.** [L-27] On $C_n$ the guarded call executed every operation of the uninterrupted run with the same variates,
  and delivers its outputs; so $C_n\cap E^{\rm g}\subseteq E$. The new searches add checkpoints of the kind L-27
  describes ("after each search").

### 4.4 Lemma D (design on fixed windows; a lemma of this theorem, to be proved in phase 2)
**Lemma D.** Assume A1 (i.i.d. rows), A2 ($|S_0|\le s$), A3, A4 for single predictors, and the population floor
$\varphi^2$ on the windows $S_0\cup J$, $|J|\le w$, for a fixed $w$. There is a fixed $C_D$ such that, with
$\epsilon_n:=C_DL^2\sqrt{\log(pn)/n}\to0$ and probability tending to one:
(i) $|\hat s_j^2/\operatorname{Var}(x_j)-1|\le\epsilon_n$ for every $j\le p$; so every column is retained, in particular
every column of $S_0$;
(ii) every entry of the sample correlation matrix is within $\epsilon_n$ of the population one;
(iii) $\lambda_{\min}\{G_T/(n-1)\}\ge\varphi^2-(s+w)\epsilon_n$ for every $T=S_0\cup J$ with $|J|\le w$.
*Sketch, step by step.* [L-01, L-02, L-03, L-04]
1. A4 with one predictor ($w=e_j$, valid once $c\log n\ge1$) says that $\zeta_j$ is centred with
   $E e^{t\zeta_j}\le e^{L^2t^2/2}$: sub-Gaussian, norm at most an absolute constant times $L$ (V-1).
2. A product $\zeta_j\zeta_k$ of two sub-Gaussian variables is sub-exponential, with norm at most the product of the
   norms (V-2, Lemma 2.7.7). Centring: for a sub-exponential $X$, $|EX|\le\|X\|_{\psi_1}$ and a constant $c$ has
   $\|c\|_{\psi_1}=|c|/\ln2$, so $\|X-EX\|_{\psi_1}\le(1+1/\ln2)\|X\|_{\psi_1}$ (the two-line argument of
   `round1/CITE_VERIFY.md`, item V-2; no exercise of the book is used).
3. Bernstein's inequality for the mean of $n$ independent centred sub-exponential variables (V-3), at level
   $t=C L^2\sqrt{\log(pn)/n}$, and a union bound over the $p^2$ pairs: $\max_{j,k}|n^{-1}\sum_i\zeta_{ij}\zeta_{ik}-\operatorname{Corr}(x_j,x_k)|\le t$.
   For the $p$ means, the Chernoff bound from the same moment-generating bound: $\max_j|\bar\zeta_j|\le L\sqrt{2\log(pn)/n}$.
4. The sample covariance of $(\zeta_j,\zeta_k)$, with divisor $n-1$, is
   $\tfrac{n}{n-1}\{n^{-1}\sum_i\zeta_{ij}\zeta_{ik}-\bar\zeta_j\bar\zeta_k\}$. The sample correlation is this divided by the
   two sample standard deviations of $\zeta_j,\zeta_k$. (i) is the case $j=k$; (ii) follows; the factor $n/(n-1)$ is
   $1+O(1/n)$ and is absorbed in $\epsilon_n$.
5. $G_T/(n-1)$ is the sample correlation matrix of $T$, and $|T|\le s+w$ by A2. On such a set an entrywise error
   $\epsilon$ is an operator-norm error at most $(s+w)\epsilon$; Weyl's inequality gives (iii). $\log p\le A\log n$ (A3)
   gives $\epsilon_n\to0$.
*Soundness.* Each step is standard and the window is of fixed size, so no net or chaining is needed. Prover-A's
round-1 proof uses the same step. The verifier read the three cited items (`round1/CITE_VERIFY.md`, V-1 to V-3).
*Why it matters.* Theorem 2's checked design event ([FL]: variances within a factor 2, lower isometry with factor
$\tfrac12$) gives only $\lambda_{\min}\ge\varphi^2/4$ and $\hat s_j^2\ge\operatorname{Var}(x_j)/2$. Lemma C then holds with
$C_{\rm cert}$ multiplied by $4\sqrt2$ (§5). Lemma D uses the full declared floor to first order.

### 4.5 Lemma C, line by line

**Lemma C.** Assume A1, A2 with $1\le s_0\le s$, A3, A4, A6, the floor of A7′(a) on the window $u$, and A7′(b) with a
fixed $C_\beta$ such that $\varphi\,C_\beta>C_{\rm cert}(u)=\sqrt{2u}+\sqrt2$. Then, with probability tending to one,
**every** $S\in\Omega$ with $|S\setminus S_0|\le u$ and $S\not\supseteq S_0$ has a $j\in S_0\setminus S$ with
$S\cup\{j\}\in\Omega$ and $\gamma(S\cup\{j\})>\gamma(S)$.

Notation: $x_j$ the standardised columns ($\|x_j\|^2=n-1$), $y$ the standardised response, $\nu=0.01+n/2$,
$\varepsilon_0=1/(n+1)$. For $S\in\Omega$, $j\notin S$, $S^+=S\cup\{j\}$, $k=|S|$:
$$B_S:=I-X_S(G_S+\varepsilon_0I)^{-1}X_S^\top,\qquad c_j:=x_j^\top B_Sx_j,\qquad a_j:=x_j^\top\{I-X_S(G_S+I)^{-1}X_S^\top\}x_j .$$

**(C.1) Exact one-addition identity** (any data; from `THM4.md` §1.3; L-11).
$$\log\frac{\gamma(S^+)}{\gamma(S)}=-\underbrace{\Big[\log\frac{2p-1-k}{k+1}+\frac12\log\frac{1+(n+1)c_j}{1+a_j}\Big]}_{\text{price}}+\underbrace{\nu\log\frac{2b_0+Q_S}{2b_0+Q_S-\Delta_j}}_{\text{fit gain}},\qquad\Delta_j:=\frac{(x_j^\top B_Sy)^2}{(1+\frac1n)c_j+\frac1n}.$$
- Prior: $w(k+1)/w(k)=\binom{2p-1}{k}/\binom{2p-1}{k+1}=(k+1)/(2p-1-k)$.
- Determinants (Schur complements): $\det(I+G_{S^+})=\det(I+G_S)(1+a_j)$ and $\det H_{S^+}=\det H_S\{1+(n+1)c_j\}$.
- Fit: $Q_S=\min_v\{\|y-X_Sv\|^2+(\|X_Sv\|^2+\|v\|^2)/n\}$ is the residual sum of squares of an augmented least-squares
  problem with response $(y;0;0)$ and columns $(x_l;\,x_l/\sqrt n;\,e_l/\sqrt n)$. Adding one column lowers it by the
  squared residual inner product over the squared residual norm, which is $\Delta_j$.
- *Check.* Verified numerically against a direct evaluation of the score: 200 random cases
  ($n\in\{20,50,200\}$, $p\in\{6,12\}$, $k\le4$), largest discrepancy $2\times10^{-12}$ (R, one second; not committed).

**(C.2) Price bound** (any data). $(G_S+\varepsilon_0I)^{-1}\succeq(G_S+I)^{-1}$ gives $c_j\le a_j$, and
$(1+c)/(1+(n+1)c)\ge1/(n+1)$ for $c\ge0$. So
$$\text{price}\ \le\ \log(2p)+\tfrac12\log(n+1)\ =\ \ell_n+\log2+\tfrac12\log(1+\tfrac1n).$$
No remainder and no assumption. (In the numerical check the smallest slack was $0.045$.)

**(C.3) Noise units** [A1: L-01]. $\hat s_y\,y=X_{S_0}\theta+C\varepsilon$ with $\theta_j=\hat s_j\beta^*_j$ and $C$ the
centring. Put $\kappa=\hat s_y/\sigma_*$, $\tilde y=\kappa y=\mu+\eta$, $\mu=X_{S_0}t$, $t_j=\theta_j/\sigma_*$,
$\eta=C\varepsilon/\sigma_*$. Then $Q_S=\tilde Q_S/\kappa^2$, $\Delta_j=\tilde\Delta_j/\kappa^2$, and with $\beta_0:=2b_0\kappa^2$,
$$\text{fit gain}=\nu\log\frac{\beta_0+\tilde Q_S}{\beta_0+\tilde Q_S-\tilde\Delta_j}\ \ge\ \frac n2\cdot\frac{\tilde\Delta_j}{\beta_0+\tilde Q_S}\qquad(\log\tfrac1{1-x}\ge x,\ \nu\ge n/2).$$
Given the design, $\eta$ is a standard Gaussian vector on $\mathbf 1^\perp$.

**(C.4) Good event** $\mathcal G_n$, of probability tending to one.
- (a) [Lemma D with $w=u$: L-03, L-04, A7′$^u$(a)] $\lambda_n:=\min_T\lambda_{\min}\{G_T/(n-1)\}\ge\varphi^2(1-o(1))$ over
  the windows $T=S_0\cup J$, $|J|\le u$; and $|t_j|\ge b_j(1-o(1))$.
- (b) [A6 with A7′(a) at $J=\emptyset$: L-06, L-07] $b_j\le\sqrt{\bar\kappa}/\varphi$, so $\|\mu\|^2\le(1+o(1))s^2\bar\kappa\,n/\varphi^2$.
- (c) [A1] $\|\eta\|^2\le n+\sqrt{n\log n}$.
- (d) [A1, A2, A3] Let $\mathcal W$ be the set of pairs $(S,j)$ with $S=A\cup J$, $A\subsetneq S_0$, $J\cap S_0=\emptyset$,
  $|J|\le u$, $j\in S_0\setminus A$; $|\mathcal W|\le s2^s(u+1)p^u$. For such a pair let
  $h_{S,j}=(I-P_S)x_j/\|(I-P_S)x_j\|$ and $g_S=(I-P_S)\mu/\|(I-P_S)\mu\|$. Given the design, $h_{S,j}^\top\eta$ and
  $g_S^\top\eta$ are $N(0,1)$. With $\tau_n^2:=2\log(2|\mathcal W|)+2\log\log n$, a union bound gives
  $\max_{\mathcal W}\{|h_{S,j}^\top\eta|,|g_S^\top\eta|\}\le\tau_n$ off an event of probability at most $2/\log n$. Since
  $\log p\le\ell_n$ and $\ell_n\ge\tfrac12\log n\to\infty$: $\ \tau_n^2\le(2u+o(1))\,\ell_n$.

On $\mathcal G_n$, fix $S$ as in the lemma, $M:=S_0\setminus S\ne\emptyset$, $r(S):=\|(I-P_S)\mu\|^2$. All sets below lie in
a window ($S\cup S_0=S_0\cup J$), and $|S|+1\le\min(p,s+u)\le K$ for $n\ge2(s+u)$.

**(C.5) Denominator.** $\tilde Q_S\le\|(I-P_S)\tilde y\|^2+\{\|P_S\tilde y\|^2+\|\hat v\|^2\}/n$ (evaluate the minimum at the
least-squares coefficient $\hat v$), and $\|\hat v\|^2\le\|\tilde y\|^2/\{(n-1)\lambda_n\}$. By (b), (c):
$\|\tilde y\|^2=O(n)$, so the bracket is $O(1)$, and $\beta_0=0.02\,\|\tilde y\|^2/(n-1)=O(1)$. Also
$\|(I-P_S)\tilde y\|^2\le r(S)+2\sqrt{r(S)}\,\tau_n+\|\eta\|^2$. Hence, uniformly in $S$,
$$\beta_0+\tilde Q_S\le(1+o(1))\{n+r(S)\}.$$

**(C.6) Numerator.** With $d_j^2:=\|(I-P_S)x_j\|^2\ge(n-1)\lambda_n$ (interlacing on the window) and
$B_S=(I-P_S)+R_S$, $0\preceq R_S$, $\|R_S\|\le\varepsilon_0/\{(n-1)\lambda_n\}$:
$$x_j^\top B_S\tilde y=d_j\,(\alpha_j+h_{S,j}^\top\eta)+O(1/n),\qquad\alpha_j:=h_{S,j}^\top\mu,\qquad(1+\tfrac1n)c_j+\tfrac1n=d_j^2\{1+O(1/n)\}.$$
So $\tilde\Delta_j\ge(1-o(1))\,(|\alpha_j|-\tau_n-o(1))_+^2$.

**(C.7) A missing true predictor with a large signal amplitude** [A7′$^u$(a), A7′(b): L-07; A2]. Let
$\tilde G:=X_M^\top(I-P_S)X_M$, a Schur complement of $G_{S\cup S_0}$, so $\lambda_{\min}(\tilde G)\ge(n-1)\lambda_n$. Then
$(I-P_S)\mu=(I-P_S)X_Mt_M$, $r(S)=t_M^\top\tilde Gt_M$, and $d_j\alpha_j=(\tilde Gt_M)_j$ for $j\in M$. Two bounds for
$j^*:=\arg\max_{j\in M}|(\tilde Gt_M)_j|$, using $d_j\le\sqrt{n-1}$:
$$|\alpha_{j^*}|\ \ge\ \frac{\|\tilde Gt_M\|_2}{\sqrt{|M|(n-1)}}\ \ge\ \sqrt{n-1}\,\lambda_n\min_{j\in M}|t_j|\ \ge\ (1-o(1))\,\varphi^2b_{\min}\sqrt n\ \ge\ (1-o(1))\,\varphi\,C_\beta\sqrt{\ell_n},\tag{A1}$$
$$|\alpha_{j^*}|\ \ge\ \frac{r(S)}{\|t_M\|_1\sqrt{n-1}}\ \ge\ \sqrt{\frac{\lambda_n\,r(S)}{s}}\qquad\big(\|t_M\|_1\le\sqrt s\,\|t_M\|_2,\ \ r(S)\ge(n-1)\lambda_n\|t_M\|_2^2\big).\tag{A2}$$
In (A1) the factor is $\varphi^2b_{\min}$, that is $\varphi$ times the beta-min quantity $\varphi\,b_{\min}$. No bound on
$b_{\max}/b_{\min}$ is used.

**(C.8) Case $r(S)\le(\log n)^2$.** By (C.5), $\beta_0+\tilde Q_S\le(1+o(1))n$. By (C.3), (C.6), (A1) and (C.4)(d):
$$\text{fit gain}\ \ge\ \frac{1-o(1)}2\big(\varphi C_\beta-\sqrt{2u}-o(1)\big)^2\,\ell_n .$$
With (C.2): $\log\{\gamma(S^+)/\gamma(S)\}\ge\big[\tfrac12(\varphi C_\beta-\sqrt{2u})^2-1-o(1)\big]\ell_n$, positive for large $n$
because $\varphi C_\beta-\sqrt{2u}>\sqrt2$ and $\ell_n\to\infty$.

**(C.9) Case $r(S)>(\log n)^2$.** By (A2), $\alpha_{j^*}^2\ge\lambda_nr(S)/s\gg\tau_n^2=O(\log n)$, so
$\tilde\Delta_{j^*}\ge(1-o(1))\lambda_nr(S)/s$ and
$$\text{fit gain}\ \ge\ (1-o(1))\,\frac{\lambda_n}{2s}\cdot\frac{n\,r(S)}{n+r(S)}\ \ge\ (1-o(1))\,\frac{\varphi^2}{4s}(\log n)^2\ \gg\ \ell_n\ \ge\ \text{price}-O(1)$$
(A3: $\ell_n\le(A+\tfrac12)\log n$).

**(C.10) Conclusion.** All $o(1)$ terms are uniform over the window on $\mathcal G_n$. So on $\mathcal G_n$, for large $n$,
every $S$ of the lemma has $\gamma(S\cup\{j^*\})>\gamma(S)$. $\square$ (sketch)

**Reconciliation with Prover-A's proof of the same lemma, line by line.**

| Step | Prover-A | Prover-F | Merged |
|---|---|---|---|
| Units | columns scaled by population standard deviations; response in noise units | sample-standardised columns; $\tilde y=\kappa y$ | same object (the projections agree); F's notation |
| Sample floor | entrywise concentration, fixed window, $\lambda_{\min}\ge n(\varphi^2-o_P(1))$ | Lemma D | identical; named Lemma D (§4.4) |
| Signal, bound 1 | $\ge(1-o_P(1))\varphi^2\sqrt n\,b_{\min}$ | (A1) | identical |
| Signal, bound 2 | $\ge(1-o_P(1))\varphi\sqrt{r/s}$ | (A2) | identical |
| Noise level | $\sqrt{2(u+s+1)\,\ell_n}$; failure probability polynomially small | $\tau_n\le\sqrt{(2u+o(1))\,\ell_n}$; failure probability $2/\log n$ | **F's**: the count of pairs is at most $s2^s(u+1)p^u$, so $2u\log p$ plus lower-order terms is enough |
| Residual scale | $\mathrm{RSS}_S\le n+r+o_P(n)$ | (C.5), the same | identical |
| Ridge correction | $0\le d_y^2Q_S-\mathrm{RSS}_S=O_P(1)$ | exact identity (C.1), then (C.6) | F's exact form; A's bound is its consequence |
| Case split | $r\le n$: scale $\le2n$, gain $\ge\tfrac14(\cdot)^2\ell_n$; $r>n$: gain of order $n$ | $r\le(\log n)^2$: scale $n(1+o(1))$, gain $\ge\tfrac12(\cdot)^2\ell_n$; above: gain $\gtrsim(\log n)^2$ | **F's**: no factor 2 is lost |
| Price | $\le\ell_n+O(1)$ on the floor event | $\le\ell_n+\log2+\tfrac12\log(1+\tfrac1n)$ for every data set | F's (exact) |
| Constant | $\varphi\,C_\beta>\sqrt{2(u+s+1)}+2$ | $\varphi\,C_\beta>\sqrt{2u}+\sqrt2$ | **$\sqrt{2u}+\sqrt2$**; A's condition implies it |
| Limit of the lemma | two-predictor counterexample when $\varphi\,C_\beta<\sqrt2$ | population remark only | **A's** counterexample (§5); it shows that Lemma C fails below $\sqrt2/\varphi$ |

No step of either proof contradicts the other. Both differences are in bookkeeping, and in both the sharper line was
checked against the other draft's argument.

**Rows used in Lemma C:** L-01 (C.3, C.4(c),(d)), L-02 (counts, $\sqrt s$), L-03 (C.4(a),(d), C.9), L-04 (Lemma D),
L-06 (C.4(b), C.5), L-07(a) on the window $u$ (C.4(a), C.6, C.7), L-07(b) (A1), L-11 (C.1). A5 is not used.
**Not used:** Theorem 2, $C_{\rm sel}$, any property of the sampler.

### 4.6 Theorem C2
- **(i) Containment.** [L-01 to L-04, L-06, L-07, L-41 on the window $u$] This is Lemma C. A model $S$ with $|S|\le u$
  has $|S\setminus S_0|\le u$. If $S\not\supseteq S_0$, Lemma C gives a feasible $j$ with $\gamma(S\cup\{j\})>\gamma(S)$,
  so $S$ is not add-stationary. The event is simultaneous over all such $S$, hence over every list $\mathcal C_H$. For
  $u<s_0$ no model of size at most $u$ contains $S_0$, so no candidate passes off an event of vanishing
  probability. No A5, no (IN), no engine row.
- **(i′) Shipped engine.** [(i); N5-f (L-40)] By N5-f, a local search of the final run that ends with
  `no_improvement` at $C$ has (H2) at $C$: $C$ is add-stationary. If also $|C|\le u$ and $C\not\supseteq S_0$, the
  event of (i) occurs. So the probability is at most that of (i). When $|C|=K$ there is no feasible addition and
  add-stationarity holds trivially, as in the definition. A search that stops at its move limit gives no
  add-stationarity and is not covered.
- **(ii) Best model, augmented method.** [(i); N5-d1 (L-37); (IN); L-26; L-41 on the window $\max\{j_0,u\}$] Let (H)
  pass at some $\hat S\in\mathcal C_H$. Off the event of (i), $\hat S\supseteq S_0$. The closure puts every subset of
  $\hat S$ in the scored set (N5-d1), so $S_0\in\mathcal S$, and $\hat H$ is the $\succ$-largest model of the enlarged
  scored set (N5-d1, L-26). Off an event of probability at most $2C_Er_n$, $\Pi(S_0\mid D_n)>1/2$ ((IN); this is where
  $C_\beta>C_{\rm sel}$ and the window $j_0$ enter), and then $\hat H=S_0$ by T(4). So
  $P^*(\text{(H) passes at some }\hat S\in\mathcal C_H,\ \hat H\ne S_0)\le P^*(\text{event of (i)})+2C_Er_n\to0$. The three
  bounds of C1(b) follow from C1(a) on $\{\hat H=S_0\}$.
- *Converse.* On $\{S_0\in\mathcal C_H,\ s_0\le u\}$, (H1) holds at $S_0$; and if $\Pi(S_0\mid D_n)>1/2$ then
  $\gamma(S_0\cup\{j\})\le Z\delta_{S_0}<\gamma(S_0)$ for every $j$, so (H2) holds. The error event lies in
  $\{\Pi(S_0\mid D_n)\le\tfrac12\}$.

### 4.7 Corollary S
- **Statement.** [T(4), T(5), (IN), N5-a (L-34), L-26] The error event of the display is contained in
  $\{S_0\notin\mathcal S\}\cup\{\Pi(S_0\mid D_n)\le\tfrac12\}$: on the complement, $\hat H=S_0$ (T(4)), $S_0\in\mathcal T$
  (N5-a), and T(5) gives $\mathrm{MPM}^{\rm list}=S_0$, the list error at most $\delta_{S_0}$ and
  $Z^{\rm list}/Z\ge1-\delta_{S_0}$. Its probability is at most $P^*(S_0\notin\mathcal S)+2C_Er_n\to0$ by (SP) and (IN).
  The $K_\varepsilon r_n$ form follows from $\delta_{S_0}=O_P(r_n)$.
- **SP-0.** [N5-b (L-35)] A model inside one block with $|S_0|\le K$ is a block submodel, hence scored. A block has at
  most 16 predictors. For $s_0=1$ the event is that the true column is retained, which has probability tending to
  one (Lemma D(i)).
- **SP-1 (peeling; sketch as adopted, not line-checked).** [L-01 to L-04, L-07, A7⁺(a) (L-42), N5-d2 (L-38); A6
  enters only through (IN)]
  *Events:* sample floor $\lambda_{\min}\ge\varphi^2/2$ on the windows $S_0\cup J$, $|J|\le k'_{\rm fix}$; every single-addition
  noise amplitude on the path window at most $\tau$, $\tau^2=2(k'_{\rm fix}+s+1)\ell_n$. On the floor event every missing
  true column is eligible.
  *One step:* while $F\not\supseteq S_0$, some missing true predictor has signal amplitude at least
  $\sqrt{\varphi^2r(F)/(2s)}$ (bound (A2) with $\lambda_n=\varphi^2/2$); the selected predictor, true or not, has amplitude at
  least that minus $2\tau$; so it removes at least the fraction $\varphi^2/(4s)$ of $r(F)$ once
  $2\tau\le(1-2^{-1/2})\sqrt{\varphi^2r(F)/(2s)}$, which the constant $C_{\rm path}$ ensures through
  $r(F)\ge(\varphi^2/2)\,n\,b_j^2(1-o(1))$ for every missing true $j$.
  *Peeling:* order the true effects $b_{j_1}\ge\dots\ge b_{j_{s_0}}$. Once $j_1,\dots,j_m\in F$, $r(F)\le s^2n\,b_{j_{m+1}}^2(1+o(1))$;
  while $j_{m+1}\notin F$, $r(F)\ge(\varphi^2/2)n\,b_{j_{m+1}}^2(1-o(1))$; each step multiplies $r(F)$ by at most
  $1-\varphi^2/(4s)$; after $k_{\rm stage}$ steps the bounds contradict each other. So $F^{(k)}\supseteq S_0$ for some
  $k\le k'_{\rm fix}$; this is where $K\ge\min(p,k'_{\rm fix})$ is needed.
  *Ranking:* at that $k$, in noise units, $\tau_j(F^{(k)})$ is at least
  $(1-o(1))\varphi\sqrt{n/2}\,b_{\min}-\tau$ for a true $j$ and at most $\tau$ for a null one (the common factor
  $1/\kappa$ of the standardised response does not change the order). So the prefix of length $s_0$ is $S_0$, and it
  is scored (N5-d2).

### 4.8 Corollary V
[T(3), T(4), N5-c (L-36), N5-e (L-39), (IN) or its analogue; L-27 through G] $U_n=O_P(\rho_{z_n})$ by conditional Markov.
$\widehat{\mathrm{MPM}}\ne z_n$ forces $D_n\ge\tfrac12$, hence $U_n\ge\epsilon$ on $\{b_n\le\tfrac12-\epsilon\}$. $b_n<1$ means a
particle occupied $z_n$, so $z_n\in\mathcal S$ (N5-c) and T(4) applies. Intersect with $C_n$ and remove
$\{b_n>\tfrac12-\epsilon\}$ by (V½), or $\{b_n>\varepsilon\}$ by (V0).

**Every assumption is used:** L-11 to L-15, L-17 (P0); L-22 to L-26 (T1–T4); L-27 (G); (IN) (T∞, C1, C2(ii), S, V);
L-01 to L-04, L-06, L-07 (Lemma D, Lemma C), L-01 to L-04 and L-07 (SP-1), L-05 through (IN); N5-a, L-34 (T5, S);
N5-b, L-35 (SP-0); N5-c, L-36 (V); N5-d1, L-37 (C2(ii)); N5-d2, L-38 (SP-1); N5-e, L-39 (T∞, V); N5-f, L-40
(C2(i′)); A7′$^u$(a), L-41 (Lemma C, C2); A7⁺(a), L-42 (SP-1).

---

## 5. Does $C_{\rm cert}/\varphi<C_{\rm sel}$ hold?

Two statements are kept apart.
- **Equality of the maximum.** $\max\{C_{\rm sel}(s,A),C_{\rm cert}(u)/\varphi\}=C_{\rm sel}(s,A)$ if and only if
  $\varphi\ge\varphi_{\rm cert}:=C_{\rm cert}(u)/C_{\rm sel}(s,A)$, that is, $\varphi\,C_{\rm sel}(s,A)\ge\sqrt{2u}+\sqrt2$. On that
  domain C2(ii) asks of the signal what Theorem 2(b) asks.
- **Strict comparison.** $C_{\rm cert}(u)/\varphi<C_{\rm sel}(s,A)$ if and only if $\varphi>\varphi_{\rm cert}$. It holds on both
  study designs for every $(s,A)$ (below).
Theorem C2(ii) is stated with the maximum of the two constants, so it is true for every $\varphi$.

| $(s,A)$ | $C_{\rm sel}$ | $\varphi_{\rm cert}$ at $u=16$, with Lemma D ($C_{\rm cert}=7.07$) | $\varphi_{\rm cert}$ at $u=16$, with Theorem 2's design event only ($C_{\rm cert}=40$) |
|---|---|---|---|
| $(1,1)$ | 45.25 | $5/32$ | 0.884 |
| $(10,1)$ | 106.1 | 0.067 | 0.377 |
| $(5,2)$ | 111.4 | 0.064 | 0.359 |

- *General bound.* $C_{\rm sel}(s,A)\ge C_{\rm sel}(1,1)=32\sqrt2$, so $\varphi\ge5/32$ suffices for every $(s,A)$ at $u=16$.
  Also $C_{\rm sel}(s,A)\ge32\sqrt{s+1}$, so $\varphi\ge(\sqrt{2u}+\sqrt2)/(32\sqrt{s+1})$ suffices; with the smallest useful
  cap $u=s$ this is $\varphi\ge1/16$.
- *Prover-A's round-1 value.* With $\sqrt{2(u+s+1)}+2$ in place of $\sqrt{2u}+\sqrt2$ the same table reads $0.177$,
  $0.088$, $0.078$: a valid but smaller domain. A's condition implies ours.
- *Our designs.* S1: $\varphi=0.5$, $C_{\rm cert}/\varphi=14.14<45.25\le C_{\rm sel}(s,A)$. Equicorrelated arm at $\rho_X=0.5$:
  $\varphi=0.707$, $C_{\rm cert}/\varphi=10.0<45.25$. With the fallback constant 40 the equicorrelated arm would give
  $56.6>45.25$: there the comparison depends on Lemma D.
- *Where each number comes from.* $\sqrt{2u}$: the largest of the noise amplitudes over the window of $u$ nulls (C.4(d)).
  $\sqrt2$: the price $\ell_n$ against the gain $\tfrac12\alpha^2$ (C.2, C.8). The factor $1/\varphi$: (A1). The fallback
  multiplies by $4\sqrt2$: a factor 4 from $\lambda_{\min}\ge\varphi^2/4$ and $\sqrt2$ from $\hat s_j^2\ge\operatorname{Var}(x_j)/2$.

**Why the comparison needs a domain (Prover-A's counterexample; re-derived with the identities of §4.5).** A7′ allows
an arbitrarily small fixed $\varphi$. Fix $p\ge2$ and $s=s_0=2$. Take Gaussian variance-one predictors, the first two
with correlation $1-\varphi^2$ and the others independent; unit noise variance; coefficients $(b,-b,0,\dots)$ with
$b=C_\beta\sqrt{\ell_n/n}/\varphi$ and $C_\beta>C_{\rm sel}(2,1)\approx55.4$; and a fixed $\varphi<\sqrt2/C_\beta$ (so
$\varphi<0.026$).
- Every population window has the floor $\varphi^2$; the signal variance is $2\varphi^2b^2\to0$; $\varphi\,b_{\min}=C_\beta\sqrt{\ell_n/n}$.
  All hypotheses of Theorem 2(b) hold, so the posterior mass of the true pair tends to one.
- At $S=\emptyset$ each true predictor has signal amplitude $\varphi^2b\sqrt n\,(1+o_P(1))=\varphi\,C_\beta\sqrt{\ell_n}\,(1+o_P(1))$ and
  noise amplitude $O_P(1)$; $r(\emptyset)=O_P(\log n)$, so the residual scale is $n(1+o_P(1))$. By (C.1)–(C.3),
  $$\frac{\log\gamma(\{j\})-\log\gamma(\emptyset)}{\ell_n}\ \longrightarrow\ \tfrac12(\varphi\,C_\beta)^2-1<0\quad(j=1,2),$$
  and the limit is $-1$ for each null predictor.
- So the empty model is add-stationary with probability tending to one, while it is wrong. Lemma C fails there.

What this shows, and what it does not. The level $\sqrt2/\varphi$ is necessary for Lemma C. The term $\sqrt{2u}$ is not
shown to be needed: for $p\le n^A$ the same proof gives $\sqrt{4Au/(2A+1)}$ in its place (remark, not claimed in the
statement); indeed $\log p\le\{2A/(2A+1)\}\ell_n$ in (C.4)(d). Lemma C, and so a check based on add-stationarity, cannot hold at Theorem 2's own constant for every
$\varphi\in(0,1]$. The example covers $\varphi\,C_\beta<\sqrt2$ only; between $\sqrt2$ and $\sqrt{2u}+\sqrt2$ nothing is proved
either way. It concerns add-stationarity: it does not show that a run reports the empty model, nor that the
conclusion of C2(ii) fails. The constant of the statement stays $\sqrt{2u}+\sqrt2$.

**Final statement of the comparison.** The maximum in C2(ii) is Theorem 2's own constant on the domain
$\varphi\,C_{\rm sel}(s,A)\ge\sqrt{2u}+\sqrt2$. With $u=16$ this is $\varphi\ge5/32$ for every $(s,A)$, and less for larger
$s$ or $A$. It holds for S1 (AR(1), $\rho=0.6$, $\varphi=0.5$) and for the equicorrelated arm ($\rho_X=0.5$,
$\varphi=0.707$). This is a comparison of two sufficient proof constants: the S1 signal multipliers themselves are
below $C_{\rm sel}$ (L-07, Note 2), so C2 certifies no stored S1 fit.

---

## 6. Open points

### 6.1 Status of the rows that define the augmented method
Rows N5-d1 (L-37) and N5-d2 (L-38) are definition rows. Their conformance is "No: not implemented at
`method-v3.1.1-listpip`." They say that the augmented method is well defined; they do not say that any engine
performs it. C2(ii) and SP-1 are statements about that method and carry the printed label. Whether an implementation
conforms is the matter of release gate RG-5 (§7), which is not a ledger row. Nothing in this file says that the
engine runs check (H) or PathSearch, and no fit is called certified by (H).

### 6.2 Decisions for the owner (not decided here; the text is compatible with every option)

**D-1. What is signed about the augmented method.**

| Option | What stays in Theorem 5 | What leaves |
|---|---|---|
| (a) Sign C2(ii) and SP-1 as statements about the augmented method, with the label and RG-5 | everything in this file | nothing |
| (b) Sign only what holds for the shipped engine | Theorem T, C1, C2(i), C2(i′), Corollary G, Corollary S in case SP-0, Corollary V; rows L-34, L-35, L-36, L-39, L-40, L-41 | C2(ii) and its notes, SP-1, rows L-37, L-38, L-42, §7 |
| (c) Have the searches written first | as (a), after N5-d1 and N5-d2 are read at the new tag | nothing; phase 1 stays open meanwhile |

Under (b) the window row L-41 is still used by C2(i) and (i′) (window $u$); its part "$\max\{j_0,\cdot\}$" is then idle.
The judge recommends (a).

**The cap $u$ of check (H).** It enters the window row, the constant $C_{\rm cert}(u)=\sqrt{2u}+\sqrt2$ and the cost of
the closure. The rows and statements are written for a general fixed $u$; the choice changes printed numbers only.

| $u$ | scores per closure, at most | $C_{\rm cert}(u)$ | smallest $\varphi$ with Theorem 2's own constant, worst case $(s,A)=(1,1)$ | window row new when |
|---|---|---|---|---|
| 12 | 4,096 | 6.31 | 0.140 | $j_0<12$ |
| 16 | 65,536 | 7.07 | $5/32$ | $j_0<16$ |
| 20 | 1,048,576 | 7.74 | 0.171 | $j_0<20$ |

A pass at the true model needs $u\ge s_0$ ($s_0=10$ in S1). Both provers proposed 16 and the judge recommends 16.

**Where the added searches run.**
- (i) Inside the guarded final call, each search followed by a checkpoint. A run that would have completed can stop
  at a new checkpoint and return no output. New engine tag; every Route-F conformance line is read again at that
  tag; new fits for every reported field that changes.
- (ii) As post-processing of a completed fit. The sampler outputs stay bit-identical. The augmented outputs are
  labelled as such and the dependent fields are recomputed. It needs the full top store in each archive (the S1/S2
  records keep the top 50, so those need replays).
- The statements (uninterrupted run) and Corollary G cover both. The judge recommends (ii) from the theory side.

**Whether PathSearch is written at all.** If it is dropped: N5-d2 (L-38), A7⁺(a) (L-42) and SP-1 leave; Corollary S
stays for the shipped engine in case SP-0; C2 is not affected (it needs only the closure). No recommendation.

### 6.3 Other open points
1. **Lemma D** is a lemma of this theorem, to be proved in phase 2. The value $C_{\rm cert}=\sqrt{2u}+\sqrt2$ and the
   comparison for the equicorrelated arm rest on it.
2. **Whether the term $\sqrt{2u}$ is needed** in $C_{\rm cert}$ is open (§5).
3. **Constants of Corollary S, case SP-1** ($k_{\rm stage}$, $k'_{\rm fix}$, $C_{\rm path}$) are printed as adopted; SP-1 is a
   sketch and is not line-checked. The bookkeeping of Lemma C would lower them (roughly: window 4,800 nulls and
   constant about 4,200 at S1's values, by my arithmetic); not proposed.
4. **Inherited from Theorem 2:** the S1 design lies below $C_{\rm sel}$ at every $n$ (L-07, Note 2). No statement here
   certifies a stored fit, by design of an asymptotic result.
5. **Pseudo-true targets.** Theorem T is target-agnostic, but the only signed supplier is Theorem 2(b)/Corollary 1.
   Theorem C2 and SP-1 are for $S_0$ only (they use A1–A7′ directly).
6. **N5-f (L-40)** is pending the confirmation of its code lines by the other two council seats (ruling).
7. **Scope.** The v3.1.1 engine. The 1M engine is outside Theorem 4 and outside this theorem. The list outputs are
   outside Theorem 4's claim and are covered here only through N5-a.
8. **Not in this file:** pass frequencies of the checks and the grid's $b_n$ (a later remark).

---

## 7. Release gate RG-5 (implementation of the augmented method)

**RG-5 is not a ledger row and has no ledger status.** It is the list of what an implementation of N5-d1 and N5-d2
must satisfy and how that is checked, at the tag that adds the code. None of it is done. Until RG-5 passes, no fit
is called certified by (H) and no text says that the engine runs (H) or PathSearch.

**What an implementation must satisfy.**
1. **No variate, no side effect.** The search code calls no random-number routine and writes to no particle, weight,
   evidence factor or recording.
2. **PathSearch, exactly as row N5-d2.** At most $K=\min(p,\lfloor n/2\rfloor)$ additions; eligibility
   $(I-P_{F^{(k-1)}})x_j\ne0$; the eligible column with the largest
   $\{x_j^\top(I-P_{F^{(k-1)}})y\}^2/\lVert(I-P_{F^{(k-1)}})x_j\rVert^2$, ties to the smallest index; members ordered by
   decreasing $\tau_j(F^{(k)})=|\hat\beta_j|/\sqrt{(G_{F^{(k)}}^{-1})_{jj}}$ (total, perfect fits included: §2.4), ties to
   the smallest index; nested prefixes of lengths $1,\dots,k$ scored with the exact scorer; at most $K(K+1)/2$ models;
   every score kept.
3. **Check (H), exactly as row N5-d1.** The candidate list $\mathcal C_H$ (the best scored model at that time; the
   returned model of the final local search; the returned model of LS0, when LS0 is run) is fixed before any score
   of check (H) is made. (H1) is tested first, before any subset is generated. (H2) is decided by the exact scores
   of every feasible addition; it may be reused from a completed `no_improvement` scan at exactly that model (row
   N5-f), never from a scan that stopped at its move limit. Every subset of every passing candidate is scored, also
   when one of them scores above the candidate.
4. **Offers.** Every model scored in items 2 and 3 goes through the same offer as every other score: to the
   best-model record and to the top store (the path of `cpp/v3_ledger.h:89–94`). A reused score must have had an
   equivalent offer.
5. **Order of reading.** `hpm`, `hpm_F`, its provenance, `near_ties`, the top store, the list fields and the flags that
   depend on them are computed after the searches. `local_certified` keeps its shipped meaning (a complete scan of
   flips and swaps at the returned best model with no strict improvement); the result of (H2) is stored in a
   separate field and cannot set it.
6. **Guard.** Under placement (i) each added search is followed by a checkpoint of the kind of L-27; a run can then
   stop at a new checkpoint and return no output. Under placement (ii) the augmented outputs are labelled as such
   and every dependent field of item 5 is recomputed.

**Conformance checks.**
- A file:line read of items 1–6.
- **Bit-identity** of `pip_primary`, `pip_r`, `mpm`, `log_Z`, `log_Z_r` and of the stream positions, searches on
  against off: under placement (ii) on every completed fit; under placement (i) on runs that complete under both
  settings, with every stop at a new checkpoint recorded.
- **The list of outputs that may change:** `hpm`, `hpm_F`, provenance, `near_ties`, top store, list fields, flags;
  under placement (i) with PathSearch before the final local search also `local_search`, `hpm_before_local`, E3 and
  the LS0 fields.
- **Under placement (ii):** re-scoring every stored model reproduces its stored $F$ bit for bit.
- A fixture with small $p$ where all subsets can be enumerated: the closure's scored set against the full list of
  subsets; the (H2) decision against brute force; the PathSearch prefixes against an independent reference.
- **A perfect-fit fixture** ($y=x_1$) in which a later path coefficient is zero.
- **The numerical rule the code uses for "eligible"**, named with file:line, with its relation to the exact
  comparison of (I1). (The row is exact under (I1); the numerical rule is this line of the gate, not part of the row.)
- The diff audit of every Theorem 4 row (L-11 to L-27) at the new tag.
- **Under placement (i):** the Route-F evidence of L-13, L-22 to L-27 and of N5-a, N5-b, N5-c, N5-e, N5-f is read
  again at the new tag. The row texts do not change, so no REVISIT.

---

## 8. Sources

**Inputs from the repository.** Theorem 4 (`Theory_work/Dept/t4/THM4.md`): §1.1, §1.3, Definition 1, Lemmas 3–6,
"Guarded delivery". Theorem 2(b) and Corollary 1 (`t2/phase1/PROPOSAL_FINAL.md` §1). T5U `PROPOSAL.md` (the adopted
form). `Theory_work/LEDGER.md` (main): rows L-01 to L-07, L-11 to L-15, L-17, L-22 to L-27, L-34 to L-42.
`phase1b/round1/JUDGE_RULINGS.md` and `CITE_VERIFY.md`.

**Literature (all six items read by the Sonnet verifier: `phase1b/round1/CITE_VERIFY.md`, 2026-12-06).**

*A. Credibility of the two window rows L-41 and L-42.*

| # | Reference | Item | Verifier's reading |
|---|---|---|---|
| W-1 | C.-H. Zhang and J. Huang (2008), "The sparsity and bias of the Lasso selection in high-dimensional linear regression", *Ann. Statist.* 36(4), 1567–1594, DOI 10.1214/07-AOS520 (arXiv:0808.0967v1, p. 14) | condition (4.5) | VERIFIED; stronger; gives the floor $\rho_*/\rho^*$ on every finite set for centred predictors (derived); this is the item the two rows rest on |
| W-2 | Y. Yang, M. J. Wainwright and M. I. Jordan (2016), "On the computational complexity of high-dimensional Bayesian variable selection", *Ann. Statist.* 44(6), 2497–2532, DOI 10.1214/15-AOS1417 (arXiv:1505.07925v1, pp. 8–9) | Assumption B, RE$(s)$ with $s=Ks^*$ | VERIFIED; same type, not a match (uncentred sample Gram matrix; the paper's own $K$ is not claimed to cover our windows); backs the type only |
| W-3 | Q. Song and F. Liang (2023), "Nearly optimal Bayesian shrinkage for high-dimensional regression", *Sci. China Math.* 66(2), 409–442, DOI 10.1007/s11425-020-1912-6 (arXiv:1712.08964v2, p. 4) | condition A1(3) | VERIFIED as backing of the type; uncentred, unstandardised; no floor and no value of $\varphi$ transfers |

*B. Proof citations for Lemma D (not assumptions).* R. Vershynin (2018), *High-Dimensional Probability: An
Introduction with Applications in Data Science*, Cambridge University Press, DOI 10.1017/9781108231596; first edition,
author's draft of 20 May 2024 (the version the verifier read).

| # | Item | Used for | Verifier's reading |
|---|---|---|---|
| V-1 | Proposition 2.5.2, (v)⇒(iv), p. 24 | step 1 | VERIFIED |
| V-2 | Lemma 2.7.7, p. 33 | step 2 (product). Centring is by the two-line argument recorded under V-2 of `CITE_VERIFY.md`; Exercise 2.7.10 is not used | VERIFIED (Lemma 2.7.7) |
| V-3 | Theorem 2.8.1, p. 36; Corollary 2.8.3, p. 37 | step 3 | VERIFIED |

The means bound of step 3 needs no citation (Chernoff bound from A4).

**Unreachable sources.** None needed.
