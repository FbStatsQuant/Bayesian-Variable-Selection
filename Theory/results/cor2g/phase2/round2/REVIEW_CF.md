Overall: All five required fixes and all eleven nitpicks (the "about 240" reading note among them) are made and correct, the frozen texts and the copied definition of (FG) are verbatim, Lemma 6.1 uses each checked lemma only as stated, and I found no new issue that breaks a statement or a proof step.

# Corollary 2G (B1), phase 2, round 2 — fix-check, seat CF (Council-Fable)

Checked: `phase2/round2/MERGED.md` at `9dc9f3e4`, against `round1/JUDGE_RULINGS.md`, `round1/MERGED.md` (by diff),
`phase1/PROPOSAL_FINAL.md` and the ledger on main `160f8cd8`. Not read: the round-2 drafts, other reviews. Nothing
edited, committed or pushed.

Counts: FIXED 16, NOT FIXED 0. Remarks: 0 [important], 0 [minor].

## Frozen texts (by script)

- **§A.** The text from "**Setting.**" to the end of the plain-English paragraph equals §3 of `PROPOSAL_FINAL.md` line
  for line (79 lines). The only addition under the heading is the five-line note block, which is outside the frozen
  text and says so.
- **§B.** The 16 statement cells (L-01–L-07, L-09, L-10, L-28–L-33, L-43) and Notes 3, 5 and 6 equal the ledger on
  main `160f8cd8`, which is the current main and the hash the file pins.
- **(FG).** The block between the two rules in §5 equals `PROPOSAL_FINAL.md` §2.3 from "**(FG) Gaussian-innovation
  candidates …**" to "… the **projection residual** $U$." (923 characters after white-space normalisation, exact
  match).

## Fix table

| Item | Verdict | Reason (location) |
|---|---|---|
| J7-1 | FIXED | (FG) is defined word for word before Proposition 5.1, with the pointer "(signed proposal, §2.3; a definition, not a ledger row)". $m$ is named in §5.1. Remarks 5(b), 5(c) and "Who uses what" in §B point to §5. |
| J7-2 | FIXED | Lemma 4.2, steps 1–4. One scaling: $\beta_{{\rm draw},j}=\theta_j/\hat s_j$ on $S$, $0$ off $S$, variance $v$. The statistics are $G_S$, $X_{c,S}^\top y_c$, $\lVert y_c\rVert^2$ as functions of the centred cross-products and $\hat s$; I checked the three formulas. The case $2\le p_{\rm ret}<p$ is stated from the definition; the cited place ([DIST] §0, l.28–44) says what is claimed (prior, model space and cap use $p_{\rm ret}$; dropped columns get slope zero), and [P1] `thm:T01i` is stated "for every valid input". "The same function in the two experiments" is step 4. |
| J7-3 | FIXED | §2.2: (a) now has $c_w\log n\ge s$; (a)–(c) hold for every $n\ge n_{\rm I}$ with $(\log n)^2$ in (b) and no reference to (2.1); (d)–(f) are for $t$ in (2.1). Lemma 2.1 and $n_{\rm II}$ are worded to match. §0.2 and §0.3 say where $\Pi^w$ is defined and that §§2–3 are for $n\ge\max\{n_{\rm I},n_c\}$. The dependence through $e^{s/c_w}$ is in §2.2, §2.8 and §3.1. |
| J7-4 | FIXED | §6, Remark 2: Lemma 6.1, Lemma 6.2, Proposition 6.3, parts (a)–(c); head point 2; §8, §9, §10, §11. See "Lemma 6.1" below. The bridge has its exact levels ($M'>c_HM$ in (i), $M'=1$ in (ii)) and is correct; the strict inequality is listed in §10 item 1. The head sentence is the judge's. The full-cap example is in Remark 2(a) and in §9, and it is right ($p=\bar m_n=2$ gives $\Pi^w=\Pi$; a fair sign has $K=1$, independence gives $\varkappa=1$; (K) fails by (L1)). |
| J7-5 | FIXED | (U2) is proved in §3.4 in the symbols of §3, parts (i)–(iii), with (3.1); (F$_\lambda$) and (S6) are written out in the proof of Lemma 3.1; (U1) is (D11), proved in §0.4; the $\rho_n$ arithmetic is (3.1) and Lemma 3.2 refers to it; $2s_0+3x_G\le C_*\log n$ is written in (S5). The sweep also wrote out (0.1), the in-sample identity of (D8), the conditional-law step of (D9), the $\lambda_{\rm LM}$ arithmetic of Lemma SC(b), the two geometric sums and the $v$-step of §2.6. The rule is stated in §0, and §8 is updated. A search for "goes through", "is deterministic given", "as in [X]" and "as in [P3]" finds nothing left. |
| N7-1 | FIXED | Lemma 3.1, (S3) and its proof: $\lVert y_c\rVert^2\ge Q_{S_0}\ge N/2$, so $s_y^2\ge\frac12$ and $b>0$. §3.5 and the U10 line of §8 refer to it. |
| N7-2 | FIXED | §5.1: $R_\tau$ as ruled; the check $2\mathsf u^\top\tau=\lVert\mathsf u\rVert^2$ is correct. |
| N7-3 | FIXED | §5.4: Hoeffding's lemma (convexity, $\mathsf L''\le\frac14$) and the inequality (Chernoff at $r=4\tau/(n\ell_Y^2)$) are proved, correctly. §5.7 (2e) has the two missing sentences. The weak law is named in §5.8; §7 uses Chebyshev. §10 item 3 and §11 agree. |
| N7-4 | FIXED | §5.7, last paragraph: the lower bound is derived. I recomputed the $t_3$ density bound, $P(U^2>x)\ge x^{-3/2}/(3\pi)$, the constant $c$, and $P(\chi^2_n>2n)\le e^{-n/8}$. |
| N7-5 | FIXED | §10 item 1: "contained in … (Lemma E3(ii))". §3.1: "except $\upsilon_n$, which tends to $1$". |
| N7-6 (reading note) | FIXED | The note is under the heading of §A, outside the frozen text, in the judge's words; §10 item 4 is kept. §A is unchanged. |
| N7-7 | FIXED | (D8), §8 and §11 cite L-HELL@1.0 (H-pop), general-target form. The in-sample identity is written out, because (H-id) is stated under A1. |
| N7-8 | FIXED | Crosswalk lines under §A and under §B; Note 6 of the ledger is copied into §B. |
| N7-9 | FIXED | The free level is $\Theta$ (Lemma 3.3(c), Corollary 3.4, Lemma 3.5, §3.5); the sets of Lemma PR are $(\mathsf A,\mathsf D)$; the sign of §7 is $\mathsf{sg}$; the net matrix is $\mathsf F$. The "Symbols" paragraph covers $v$, $t$, $q$, $e$, $U$. No old symbol is left. |
| N7-10 | FIXED | Proposition 4.3(ii), statement and proof: $\max_{j\in J_n}(1-\mathrm{PIP}_j)=O_P(r_n)$ by (D7) item 4. |
| N7-11 | FIXED | §3.1: "for every $1\le s_0\le s$" opens the definition of $n_{\rm II}$, and the maximum is written as ruled. |

## Lemma 6.1: each checked lemma is used as stated

I read the stated hypotheses at the source and compared them with the use.

| Input | Stated hypotheses (source) | Use in Lemma 6.1 | As stated? |
|---|---|---|---|
| L-SCALE item 1 | fixed raw design with $p_{\rm ret}\ge2$, non-constant $y$, deterministic $(a,\sigma)$ (`L-SCALE.md` l.38–47) | $(a,\sigma)=(\alpha,\sigma)$ of the reference; the model marginal is unchanged | yes |
| L-SCALE item 5 | A1 | the reference satisfies A1 (Lemma 4.1) | yes |
| L-DES (P$^+$), (i), (iv)′ | i.i.d. rows, $2\le p\le n^A$, positive finite variances, deterministic $\beta^*$; A4 on supports of size $\le q'$; $q'\log(ep/q')\le c_2n/L^4$, true for $q=q_n(M)$, $1\le M\le\sqrt n/\log n$, $n\ge n_B$; $s_0\le q'$; A5 through $q'$ and A6 for (iv)′ (`L-DES.md` §3, §5) | $q=q_n(1)$, $n\ge\max\{3,2s,n_B,n_{C_q+1}\}$; bound $5p\,e^{-c_2n/L^4}\le5n^Ae^{-c_2n/L^4}$ | yes; $M=1$ is admissible by L-DES §5 |
| L-SIZE-S@1.0, explicit form | $n\ge3$; fixed design with centred columns of squared norm $n-1$, $p\ge2$; $y^{\rm r}=\alpha^*\mathbf 1+f+\varepsilon$ with Gaussian noise; $\lVert\mu\rVert^2\le nM$; design-measurable $T\in\Omega$, $\vartheta$ with $B_T(\vartheta)\le B$; every $t>0$ and every integer $m$ with (S-hyp) (`L-SIZE.md` §3.1–3.2) | on the design event: $f=X^r\beta$, unit noise, $M=M_E$, $T=S_0$, $\vartheta=\theta^*_{S_0}$, $B=M_E+M_C$; $C_S$, $c_B$ depend on $(M_E,B)$ only, so the bound is uniform over designs | yes |
| [P1] `lem:prior`(c), (d) | none beyond $s_0\le K$ for (d) | $R^{S_0}_m=\varpi(\lvert S\rvert>m)/\varpi(S_0)\le2^{1-m}\cdot2(2p)^{s_0}$ | yes; this is the "4" of the proof |

The remaining steps are correct:
- **(S-hyp).** With $t=(M'+1)\log n$ and $C_S(1+\sqrt t+t/\sqrt n)\le t$ for large $n$, it follows from
  $m\log2\ge\log4+s\log(2p)+\frac s2\log(n+1)+\frac12\log n+3t$. The right side is at most
  $\{s(A+2)+5.5+3M'\}\log n\le\{s(A+2)+9\}M'\log n$, and $m\ge C_{\rm sz}M'\log n-1$ gives the left side.
- **Probability.** The event of (SZ) is contained in $\{\pi(\lvert S\rvert>m)>e^{-t}\}$; Fubini with the independence
  of noise and design gives $5n^{-M'-1}+4e^{-c_Bn}+5n^Ae^{-c_2n/L^4}\le n^{-M'}$ for large $n$.
- **Lemma 6.2.** The transfer at the level $M'/\eta$ is correct.
- **Second derivation.** Prover-A's route through [X] §4 is marked as a cross-check and is not relied on, which is
  what the rule of §0 requires.

## Extra written-out steps

All correct on re-derivation:
- **(F$_\lambda$).** $c^\top G_Tc=n[n^{-1}\sum_i(w^\top\zeta_i)^2-(w^\top\bar\zeta)^2]\ge\frac{3n}4\operatorname{Var}(w^\top\zeta)\ge\frac{3n}8\varphi^2\lVert c\rVert^2\ge N\varphi_0^2\lVert c\rVert^2$,
  using both displays of Lemma E3, A7′$^\varkappa$(a) and $\hat s_j^2\le2\operatorname{Var}(x_j)$; subsets by principal
  submatrices.
- **(U2).** (i) from (D1) at the floor $N\varphi_0^2\ge1$, with $\frac{2n+1}{(n+1)^2}\le\frac2{n+1}$; (ii) from (S2); (iii)
  with $(1-\mathsf x)^\nu\le e^{-\nu\mathsf x}$, (D5), (3.1) ($n^3\le(n+1)^2(n-1)$), and the two branches $V_S/8$ and
  $n/5$.
- **(D11), (S6), (D8) identity, (D9), the $v$-step of §2.6, the two geometric sums, the $\lambda_{\rm LM}$ identity.**
  Each checks.

## Remarks

None. No item is NOT FIXED, and I found no new issue that breaks a statement or a proof step.

A note that asks for no ruling: in the $t_3$ paragraph of §5.7 the condition "$n\pi_n\le1$" is stated as an
assumption; it always holds, since $\pi_n=P(U^2>2n)\le1/(2n)$ by Markov's inequality.

This is a fix-check on the diff against round 1, not a line check of the whole file.
