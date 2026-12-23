# Pod 5 commit A: gate review (non-author Fable)

VERDICT: PASS

Reviewed: `git diff 8701b940 a9eab79af -- Manuscript/jrssb_draft/appendix/A5_cor3.tex` (884 → 783 lines). A5 at HEAD
(`ee86a2db1`) is byte-identical to `a9eab79af`. Line numbers below are those of A5 at `a9eab79af`.
I wrote none of this text. I edited no `.tex` file and made no commit.

Required fixes: **none**. Seven optional nits and two notes for the hand-off are at the end.

## What I did, and what I did not

- Read the new A5 in full beside the old one, and every hunk of the diff.
- Read the sources each changed passage cites: `03_assumptions.tex` (A7′, A8, A9′, A10), `04_main_results.tex` l.20–47,
  128–148, 167–226, 350–434, B2 `app:rem-thm1` and `app:rem-cor3`, `B_assumptions.tex` l.322–426, 470–512,
  `A0t_tools.tex` l.18–29, 78–155, `A1_thm1.tex` l.329–378, 558–559, `COR3.md` Part F, the lock list (Part 1), the plan
  and the five note files.
- Re-derived by hand: O5; the A7′(a) sentence; $n_0(M)\ge n_{C_qM+1}$; the total-variation line; Remark 1 through
  Lemma N4(ii), including the proof of N4(ii) itself; the whole proof of SH with its final display; N5(d), (e); the
  two-point bound and the Jensen step of N2; the citation of `A0t:ridgefit`.
- Machine checks of my own (script in my scratchpad, not in the repo), old against new:
  labels 33 → 32, only `A5:conv-rem` gone, order kept; theorem-like environments 17 → 15, only the two approved
  remarks gone, the 15 remaining bodies identical after whitespace normalisation; the 7 labelled displays identical;
  `\emph{….}` heads 38 → 34, only the four X3 heads gone, none added, order kept; `\subsubsection` (9), `\paragraph`
  (12), `\noindent(a)`–`(f)` (6), `\item[(P1)]`–`[(P4)]` (4), `\qed` (4) and the bold hypothesis marks (13) identical;
  44 distinct `\ref`/`\eqref` targets, all defined; no `\todo`; none of the banned phrases.
- `bash Theory_work/Dept/p1b/cor3/tools/lockcheck.sh`, run by me at HEAD: `STEPSTABLE PASS`, `LOCKCHECK PASS`.
- `git diff --name-only 8701b940 a9eab79af` outside the pod folder lists A5 only.
- **Not done:** I did not run the LaTeX build. The build result (180 pp, 0 errors, 0 undefined, 0 multiply-defined) is
  the manager's, from `STATE.md`. I did not confirm the Lean lead's clearance of F1 or the manager's approvals of
  X1–X3, O5 and the SH sentence beyond their record in `STATE.md`. Passages the diff does not touch were re-verified
  only where a changed passage newly leans on them (N4(ii), `A5:fit`, Lemma ID, Lemma C(iv), Lemma SL).

## 1. Correctness: the ten packet items

**Item 1. O5 (l.741–742). Correct.**
- Theorem `thm:mis`(iii) reads: under A8(a) and A8(b), $\Pi(\SzC\mid\DnC)\to1$ almost surely. With $T=\emptyset$ this
  is $\Pi(\emptyset\mid\Dn)\to1$.
- On the empty model $\beta=0$ by (P4), and $\bC=0$ because $\bC$ vanishes off $T$. So
  $\{\norm{\beta-\bC}_2>t\}\subseteq\{S\ne\emptyset\}$ for every $t\ge0$, and the printed bound follows. The bound does
  not depend on $t$, so it covers $t=M/\sqrt n$ for fixed $M>0$, which is B2 remark 5's sentence.
- It says the remark uses (iii): "Unlike the corollary's proof, this uses part (iii)." This agrees with the opening
  of A5, which lists (i) and (ii) only for the four parts.
- It matches ruling F-1 (`COR3.md` l.1100–1104): same hypotheses, same use of Theorem 3(iii), same reason (the empty
  model carries no coefficient).

**Item 2. SH A7′(a) sentence (l.660–661). Correct.**
- A7′(a) (`03_assumptions.tex` l.107–114) asks $\lmin\{\Corr(x_{\Sz\cup J})\}\ge\varphi^2$ for every $J$ of at most
  $j_0$ predictors outside the support, with the **population** correlation. For the candidate problem it is anchored
  at $\SzC$ (l.139).
- Here $\beta_n>0$ ($C_\beta>0$), so $\SzC=\{1\}$. With $\Cc=\{1,2\}$ the only sets $J$ are $\emptyset$ and $\{2\}$,
  whatever $j_0$ is. $\Corr(x)=I_2$, so both minimal eigenvalues are $1=\varphi^2$, at every $n\ge4$, with no
  probability involved.
- This is what `prop:B-Cbeta` (l.337–339) asserts with $\varphi=1$ and sends to SH for proof. The sentence uses the
  design law and not the sample facts of "Facts", which is the right object.
- The other hypotheses that `prop:B-Cbeta` lists are in the same paragraph (A9′, A4, A5, A6, A10). I checked
  $\beta_n^2\le1$ for $n\ge4$: $\beta_n^2<2\log(2\sqrt n)/n$, which is $0.693$ at $n=4$ and decreases.
  "$\varphi\,\bbmin=C_\beta\sqrt{\log(p\sqrt n)/n}$ exactly" is the definition of $\beta_n$ with unit variances,
  $\sigC=1$, $p=2$; it was not spelled out before either (nit N2).

**Item 3. F1 (l.403–404, 413–415). Correct.**
- `A1_thm1.tex` l.348: $n_0(M):=\max\{n_0^{\rm A},\,n_{C_qM+1},\,n_M\}$, with $n_{C_qM+1}$ the larger of the onsets of
  A4 and A5 at the window $c=C_qM+1$ (l.350–351). So $n_0(M)\ge n_{C_qM+1}$, and "is at least" is true.
- `A1_thm1.tex` l.558–559 and the statement of Corollary 2(i) (M l.180–181) carry this to the candidate problem.
  Remark 2 of `app:rem-thm1` says the same ("Besides the index $n_{C_qM+1}$, the threshold $n_0(M)$ ensures …").
- The implication "$n\ge n_0(M)$ implies $n\ge n_{C_qM+1}$, the onset of the candidate A4" is byte-identical. So is the
  paragraph "Fix $M\ge M_0$ and $n\ge n_1(M)$ …". The Thresholds paragraph of the statement (M l.418–422) is untouched:
  nothing outside A5 changed.

**Item 4. Z8 deletions. Correct.**
- Step 1 of (II-b): the total-variation line is $\abs{\Pi(\beta\in B\mid\Dn)-\Pi(\beta\in B\mid T,\Dn)}\le\sum_{S\ne T}\pi(S)=\delta_n$,
  on each data set with a defined posterior and $\pi(T)>0$. It uses no rate. The deleted clause "the rate $\OP(r_n)$
  is used in the total-variation line" was false. The rate enters only as the quoted input $\delta_n=\OP(r_n)$, which
  the head of the section and the first line of Step 3 still state. Nothing needed is lost.
- End of Step 2: "Only the first two moments of the residual … its normality is used by the input" is audit prose. No
  step cites it. The bold marks **A9′** in (c) and (e) stay.

**Item 5. Remark 1 (l.576–597). Correct; no circularity.**
- Variance: $G_T=n-1$, $H_T=n^2$, so by (P2), (P4) $\beta_1\mid v,T,\Dn$ is normal with variance
  $vn/(n^2\hat s_1^2)=v/(n\hat s_1^2)$ and a mean free of $v$. Hence $\Var(\beta_1\mid T,\Dn)=\E[v\mid T,\Dn]/(n\hat s_1^2)$.
  $n\hat s_1^2=\norm{\AfiveCen z_{\cdot1}}^2/(n-1)\to1$. Lemma Q at $g=n-1$ gives $\tfrac n{n+1}s_y^2$ as printed
  ($(1+\tfrac1{n-1})/(n+1)\cdot(n-1)s_y^2$). $\E[v\mid T,\Dn]\to1$.
- Step (3): on $S=T=\{1\}$, $\delta$ is supported on $\{1\}$ and $\sd(x_1)=n^{-1/2}$, so
  $\norm\delta_{\rm st}=\norm\delta_2/\sqrt n$ with equality, and $\sigC=1$. So
  $\{\norm\delta_2>\tfrac14\}\supseteq\{\norm\delta_{\rm st}>\tfrac14\sigC/\sqrt n\}\cap\{S=T\}$, which gives the printed
  inequality with $-\delta_n$. $\delta_n\to0$ in probability by (II-b).
- N4(ii) at $M=\tfrac14$, $s_{\Cc}=1$: $2M\sqrt{2s_{\Cc}}=\sqrt2/2$. I re-derived N4(ii):
  $\Var(\theta_j\mid v,T)\ge vn/\{(n^2-1)\abs T+1\}\ge v/(ns_{\Cc})$; $\sd(x_j)/\hat s_j\ge1/\sqrt2$; for $v\ge\sigC^2/4$ the
  normal bound is $2\bar\Phi(2M\sqrt{2s_{\Cc}})$; the $v$-tail is at most $4/(\nu-2)$ by Chebyshev. It holds.
- Circularity: the proof of N4(ii) uses the event $\mathcal E$ of (II-b), (P2), Lemma Q, A9′, `A5:exact` and
  $\pi(T)=1-\delta_n$. It does not use Remark 1. The forward reference is safe. Its hypotheses are those of (II-b),
  which the first five lines of the proof of Remark 1 check.
- Numerics, recomputed: $2\bar\Phi(\sqrt2/2)=\operatorname{erfc}(1/2)=0.4795001\ldots>0.47$.
- B2 remark 1 is fully covered (see §4). The Claim is weaker in its constant than before ($0.4795-o_P(1)$ against
  "$\ge\tfrac12$ with probability tending to one"); see note H1.

**Item 6. SH (l.636–704). Correct; final display re-derived.**
- Facts: for a projection $P$ with $Pa_1=a_1$, $P\AfiveCen=P$: $PY_c=\beta_na_1+P\varepsilon$ and
  $a_1^\top P\varepsilon=\norm{a_1}h_1^\top\varepsilon$, so the expansion holds. With $P=\AfiveCen$ it gives
  $\norm{Y_c}^2=n(1+o_P(1))$. With $P=P_S$, $S\ni1$ ($a_1$ in the span of $X_S$; $P_S\AfiveCen=P_S$), the last term is
  $\chi^2_{k'}$ given the design, so `A5:fitted` follows.
- Prior: $\binom30=1$, $\binom31=\binom32=3$, ratio $\tfrac13$. Determinant: eigenvalues $n-1$ and $(n-1)(1\pm r_{12})$;
  for $\lambda_l\ge1$ each factor is at least $(n+1)/2$. Fit: $(a+c)/(a+c(1-t))\le1/(1-t)$ for $a\ge0$;
  $-\log(1-u)\le u+u^2$ on $[0,\tfrac12]$ (the difference has derivative $u(1-2u)/(1-u)\ge0$);
  $\nu t_S=\tfrac12C_\beta^2\ell_n(1+o_P(1))$; $\nu t_S^2=\OP(\ell_n^2/n)$.
- Sum: $-\log3-\tfrac{k'}2\log\tfrac{n+1}2+\tfrac12C_\beta^2\ell_n(1+o_P(1))+o_P(1)$, and with
  $\ell_n=\log2+\tfrac12\log n$ this is $-\tfrac12\log n\,(k'-C_\beta^2/2)+o_P(\log n)$. It tends to $-\infty$ because
  $C_\beta^2/2<1\le k'$. This is the printed display.
- Bullets: $\norm\delta_{\rm pr}^2\ge\beta_n^2=C_\beta^2\ell_n/n\ge C_\beta^2\log n/(2n)$ uses $\ell_n\ge\tfrac12\log n$.
- `prop:B-Cbeta`, sentence by sentence: setting = statement of SH; hypotheses = l.658–661 (now with A7′(a));
  $\Pin{1\in S}\to0$ = Steps 1–2 and Conclusion; "in particular $\{1\}$" = one summand. B2 remark 4: "at least that
  effect" l.661–663; "tends to $0$" Conclusion; "every $c<C_\beta/\sqrt2$" first bullet; "$C$ cannot be below $1$" the
  comment l.651–655 with its parenthesis, kept whole. The deleted last sentence of the comment is a disclaimer that
  B2 l.230–231 and `B_assumptions` l.349–350 print; it needs no proof.

**Item 7. N5 (l.763–783). Correct.**
- (e), new clause "on $S$": $[\Xi_S]_{jj}=\E[(x_j-m_j)^2u^2]$ and the two-sided bound on $(x_j-m_j)^2$ give the claim for
  $j\in S$; off-diagonal entries by Cauchy–Schwarz. It is in the proof only; the statement of (e) is unchanged. It
  proves B2 remark 7's "for $j\in S$".
- Example: `prop:B-A8b` has $x_1\sim t_\gamma$, $x_2\sim\Normal(0,1)$, $\xi$ a fair sign, independent, $y=\xi\abs{x_1}$,
  $\gamma\in(2,4)$. At $\gamma=3$ this is the law that was printed ($\varsigma=\xi$; $\sigC^2=\gamma/(\gamma-2)=3$).
  Its (1) gives A8(a), its (2) the failure of A8(b). The law matches.
- (d): $\E[x_jx_l]=\ind{j=l}$ and $\E[x_jx_lx_1x_2x_3]=0$ in both cases, so $\Xi_{\Cc}=I_3=\sigC^2\Sigma$ with a
  non-constant $\E(u^2\mid x)$. Correct.

**Item 8. Z4, proof of `A5:Q` (l.243–245). Correct; the setting covers the lemma.**
- Setting of `A0t:ridgefit` (`A0t_tools.tex` l.113–115): a data set with a defined posterior, a model $S$,
  $\mathsf M_S=nX_SH_S^{-1}X_S^\top$. "Model" there is any set of retained columns (Lemma `A0t:det` writes
  $S\subseteq\{1,\dots,p\}$ with $p=p_{\rm ret}$), and its proof is the matrix Lemma `A2:smoother` with $\mathsf A=X_S$,
  which has no size restriction.
- Its hypotheses for the upper bound are those of `A5:Q` word for word ($S\ne\emptyset$, $\lmin(G_S)\ge g>0$), with the
  same $\mathsf r_g=(1+1/g)/(n+1)$. $Q_S=\ty^\top(I-\mathsf M_S)\ty$ is A5's definition of $Q_S$. The two Loewner bounds
  give the first display, because $(I-P_S)\ty$ and $P_S\ty$ are orthogonal. The second display is the first times $s_y^2$.
- The statement of `A5:Q` and its role are unchanged; only the paper's own derivation went.

**Item 9. The two uses of $\eta$ (l.562 and l.568). Not confused.**
- l.562: $\eta$ is the Hellinger radius of Lemma `A5:ID`, bound by "In the setting of Lemma `A5:ID`", with $h$,
  $\Gamma$, $K_0$ from the same lemma. The bound $h^\top\Gamma h\le\lambda_{\max}(\Gamma)\norm h^2\le\lambda_{\max}(\Gamma)K_0^2\eta^2$
  is right.
- l.568: $\eta$ is the vector of projection coefficients, glossed in the sentence, and it is the paper's own letter
  (`03_assumptions.tex` l.187, `B_assumptions.tex` l.369, 483–486, 508–509). Under A1,
  $\bC=\bstar_{\Cc}+\Var(x_{\Cc})^{-1}\Cov(x_{\Cc},x_O)\bstar_O$, which is that vector.
- One is a scalar and one a vector, each is defined where it stands, and neither is used again. The red `\todo` and the
  letter $\gamma$ for this vector are gone. Acceptable; nit N4 would remove the last doubt.

**Item 10. Signed remarks.** See §4. All covered.

**The other hunks** (opening paragraph; the A9′ parenthesis; classical tools; N(b); proof of A; the sentence after A;
the comment after ID; end of (I-a); X1; (I-b) Steps 2–4; the input paragraph of (II-a); "Standardised coefficients";
X2; the reading in words; N2 proof and afterword; N4 proof and afterword; N5 afterword). Each is a deletion of audit
prose, a reflow, or a pointer to a display that A5 still prints. Checked one by one:
- Proof of A: the inner integral is $\mathsf a_\sigma\mathsf a_\mu(x)$ with $\Delta_g=\mathsf m_1-\mathsf m_0$. Same formula.
- "For the draws of the posterior, $g=f$ …": said again at l.334 and l.421–422, and $\Delta_g=\Delta$ by the definitions.
- (I-b) Step 3: the second display of Lemma C(iv) with $b^\circ=\bC_S$ is the display that was printed; its last two
  terms are $O(1/n)$ by SL(a), (e); the first term is named.
- N2: $P^{(2)}(\mathcal A_2)\le P^{(1)}(\mathcal A_2)+\mathrm{TV}$ and disjoint $\mathcal A_l$ give the merged chain.
  $\mathrm{TV}=\E[2\Phi(b\sqrt V/(2\sigma))-1]\le\tau$ by Jensen. Afterword: $\phi_n(M)=c/n$ because $\{1,2\}$ is in the
  family ($m_M\ge2$).
- N4(i): the merged chain is the same two inequalities.

## 2. Zero-Lean

PASS.
- Labels, environment bodies, labelled displays, heads, step numbers, item letters and tags: unchanged apart from
  X1–X3 (my script, above; the pod's `lockcheck.sh` agrees). The 20 locked spans are intact.
- Constants: none changed in the proof proper ($162L^2$, $1/(29L^2)$, $8$, $m_M$, $n_1(M)$, $C_R$, $K_\varepsilon$,
  the index list of (II-b) Step 2, $s_{\Cc}R_n/a_n^2$).
- Hypothesis lists and events: unchanged ($\mathcal O_M$, $\mathcal O_{\rm inc}$, $\mathcal O_0$, $N_0$, $\mathcal E$;
  the bold marks A3, A4, A6, A7′(a), A9′, A10 in (II-b) Step 2, and no A7′(b) there).
- Proof steps in the proof proper (l.1–552): none reworded except F1 (cleared, per `STATE.md`) and the proof of
  `A5:Q`, now a citation (plan Z4; lock S12 keeps the statement and the role, both unchanged).
- Additions: O5 and the SH sentence are in `A5:rem`, which no Lean file reads (L46, L47).
- One point for the record, not a violation: lock K06 lists "no $n$-uniform lower bound" under Keep. The sentence
  "No lower bound independent of $n$ is used." (old l.476) is deleted. The property stands: the text uses only
  $\phi_n(M)>0$ from A9′. See nit N3.

## 3. Readability

PASS.
- None of "it can be shown", "clearly", "one checks", "easy to see", "obviously", "straightforward" occurs. "trivial"
  occurs twice, both in unchanged lines (l.158, l.476), each for a case that is a one-line check.
- Every changed step names what it uses: `A5:aff`; `A0t:ridgefit` with $\mathsf M_S$ and $\mathsf r_g$ written out;
  Lemma C(iv) "second display"; SL(a), (e); N4(ii) with its parameters; "the expansion of Facts"; `A1:sec:const`;
  `prop:B-A8b`(1), (2).
- No dangling pointer. The seven new reference targets exist; the dropped `\ref{A5:N5}` had one use, in the deleted
  parenthesis. "that section" at l.406 points to Section `A5:conv`, named in the sentence before.
- Notation: consistent. $\delta$, $T$, $\Dn$, $\bar\Phi$, $o_P(1)$ are used as elsewhere in the file. For $\eta$ see item 9.

## 4. Signed remarks of `app:rem-cor3`

| Remark | Sentences | Proved in A5 at |
|---|---|---|
| 1 | setting; $\SzC=\{1\}$, identity correlation, effect and noise scale $1$, hypotheses of (II-b) hold eventually | Claim l.577–578; proof l.583–587 |
| 1 | raw coefficient $\sqrt n$; posterior variance $E[\sigma^2\mid S=\SzC]/(nd_1^2)\to1$ | l.583; l.588–593 |
| 1 | $\norm\cdot_2$ does not contract; $\norm\cdot_{\rm st}$ contracts at $n^{-1/2}$; scale-free units | l.593–596 with N4(ii); (II-b) itself, whose hypotheses l.583–587 check; the last is a consequence |
| 2 | bound on each $\sd(x_j)\abs{\beta_j-\bC_j}$; fixed floor gives the rate | l.599–600 (Lemma N(a), standardised form of `A5:IIa`) |
| 2 | $\phi_n$ may be $c_\psi/n$; cost $2b^2c_\psi/n$ | l.600–602; N2 and its afterword l.629–630 |
| 2 | "only the prediction norm can contract" | Lemma N2, proof, afterword l.629–632 |
| 3 | hypotheses and rates of (II-a), (II-b); (II-a) holds under (II-b) | l.571–574; statements of `A5:IIa`, `A5:IIb` |
| 4 | omitted active candidate; models containing it vanish; $c<C_\beta/\sqrt2$; $C\ge1$ | SH proof l.661–663, Conclusion l.703, bullets, comment l.649–655 |
| 4 | "no minimax bound is claimed" | a non-claim; nothing to prove |
| 5 | $a_n$ must diverge; nonempty targets | N4(i), (ii); l.739 |
| 5 | empty target, any fixed multiplier | O5, l.741–742 |
| 5 | not claimed under A8(a) alone; A8(a) controls first moments only | l.739–740; integrability in the proof of SL (l.308); "A8(a) does not imply A8(b)" in N5(e), l.781 |
| 7 | model-based spread; sandwich centre; agreement criterion | N5(a), (b), (c) |
| 7 | constant $E(\epsC^2\mid x)$ sufficient, not necessary; Rademacher example | N5(d), l.772–777 |
| 7 | finite sandwich needs A8(b) for $j\in S$ | N5(e) with the new clause, l.778–781 |
| 7 | location and rate, not coverage; the list of non-claims | l.783; non-claims need no proof |
| 8 | bound on $E_x\{(\hat a+x^\top\beta)-(\alpha_{\Cc}+x^\top\bC)\}^2$ in (I-a), (II-a) | l.559–563 (`A5:fit`; Lemma ID) |
| 8 | $=\norm{\beta-\bC}_{\rm pr}^2$ plus squared error at $E x_{\Cc}$; true with the fitted intercept | identity in Lemma HL (l.170); l.562–563 |

Remark 6 has no proof and needs none. The `\inwords` sentences of Corollary 3 (M l.425–432) are still covered after
X3: Part I by `A5:Ia`, `A5:Ib`; the root-mean-square sentence by l.559–561; the standardised sentence by Step 3 of
`A5:IIb`; the target by l.568–569.

## Required fixes

None.

## Optional nits (none blocks; each is one line)

- **N1, l.739–740.** The sentence "Step 3 … is the only use of A8(b)" is followed at once by O5, which uses A8(b).
  Proposed: replace `Step~3 of Section~\ref{A5:Ib} is the` / `only use of A8(b);` by
  `In the proof of the corollary, Step~3 of Section~\ref{A5:Ib} is the only use of A8(b);`.
- **N2, l.660.** The statement of SH lists the hypotheses of (II-a), which do not include A7′(a), so a reader may ask
  why it is checked. Proposed: replace `A7$'$(a) holds with $\varphi=1$ at every $n\ge4$:` by
  `A7$'$(a), which Proposition~\ref{prop:B-Cbeta} needs, holds with $\varphi=1$ at every $n\ge4$:`. This adds one
  `\ref` to a locked file's label, so it needs the manager's word. The same sentence could end with
  `; and $\varphi\,\bbmin=\beta_n$.` to make `prop:B-Cbeta`'s "exactly" explicit.
- **N3, l.443.** To keep lock K06's phrase in print, restore after `is nonsingular (A9$'$).` the sentence
  `No lower bound independent of $n$ is used.` (+0 or +1 line). Otherwise tell the Lean lead that it went.
- **N4, l.562.** Bind the scalar in place: replace `$\E_x\Delta^2=h^\top\Gamma h\le\lambda_{\max}(\Gamma)K_0^2\eta^2$.`
  by `$\E_x\Delta^2=h^\top\Gamma h\le\lambda_{\max}(\Gamma)K_0^2\eta^2$ when $d_H(f,f_0)\le\eta\le\eta_0$.`
- **N5, l.626–627.** Concavity is read off a decreasing derivative. Proposed: replace
  `(its` / `derivative is proportional to $t^{-1/2}\exp\{-b^2t/(8\sigma^2)\}$)` by
  `(its derivative is proportional to $t^{-1/2}\exp\{-b^2t/(8\sigma^2)\}$, which decreases)`.
- **N6, l.740.** B2 remark 5's last sentence is now proved in two places. A pointer would help: after
  `with no rate.` add `A8(a) does not give $\E(x_j^2u^2)<\infty$ (Lemma~\ref{A5:N5}(e)).`
- **N7, l.71, 733, 737, 741, 742, 776.** Source lines of 134–141 columns, all from this commit; reflow to the file's
  width (source only, no effect on the PDF).

## Notes for the hand-off (no action on A5)

- **H1.** The Claim of Remark 1 now reads "$\ge2\bar\Phi(\sqrt2/2)-o_P(1)$", with $2\bar\Phi(\sqrt2/2)>0.47$. The signed
  working proof has "$\Ps[\Pi\{\cdot\}\ge\tfrac12]\to1$" (`COR3.md` l.756). The printed signed text, B2 remark 1, says
  only "does not contract at all" and is fully proved. The constants $\tfrac14$, $\tfrac12$ are printed nowhere else.
  Record the change in the old → new map.
- **H2.** A5 has three new read-only dependencies outside itself that carry mathematics: `A0t:ridgefit` (proof of
  `A5:Q`), `A1:sec:const` (Step 1 of (II-a)) and `prop:B-A8b`(1), (2) (N5(e)). A later edit of any of them must keep
  what A5 uses: the hypotheses and $\mathsf r_g$ of `A0t:ridgefit`; $n_{C_qM+1}$ inside the maximum that defines
  $n_0(M)$; the law of `prop:B-A8b` and its items (1), (2).

## Manager actions after the gate (2026-12-09)
- N3 applied verbatim (restores the base sentence "No lower bound independent of $n$ is used.", lock K06). This restores
  base text, so it needs no re-review; lockcheck PASS.
- N1, N2, N4–N7: not applied (optional; N2 would add a `\ref` to `prop:B-Cbeta`). They are kept for a later polish pass.
- Remark 1 Claim constant: now $0.4795-o_P(1)$ (signed COR3.md l.756 has "$\ge\frac12$ w.p.→1"). B2 remark 1 is
  unaffected. Recorded in the old → new map for the hand-off.
