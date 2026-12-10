# Pod 5 commit B: gate review (non-author Fable)

VERDICT: PASS

Required fixes: **none**. Eight optional nits are at the end; N1 is the one I would apply before the commit.

**Reviewed.** `commitB/B_PATCH.diff` (6 hunks), which I confirmed is byte-for-byte `diff -u` of the live
`Manuscript/jrssb_draft/appendix/A5_cor3.tex` (commit A, 783 lines, sha1 `789071e2ec9f`) against `commitB/A5_B.tex`
(751 lines, sha1 `20de963d9c49`). Line numbers below are those of `A5_B.tex`. I wrote none of this text, edited no
`.tex` file, no `Lean/` file and no `commitB/` draft, and made no commit. During the review HEAD moved from
`92c5203c9` to `a6276afbc`; that changed only `STATE.md` and `LEAN_MEMO.md`, not the reviewed files.

## What I did, and what I did not

- Read `A5_B.tex` in full and every hunk of the patch; read `B_NOTES.md`, `IIb_STEP2_NOTES.md` and `LEAN_MEMO.md` as
  claims to check.
- Read every result the changed passages cite: Lemmas `lem:B-window`, `lem:B-gram`, `lem:B-des` with proofs
  (`A0e_design.tex`), `A2:chisq`, `A2:scalar` (`A0t_tools.tex`), `A3:R`, `T1s:null`, assumptions A7′, A8, A9′, A10
  (`03_assumptions.tex`), and the signed statement with its "Meaning of $O_P$" (`04_main_results.tex` l.87–91,
  354–423).
- Re-derived by hand every inequality of the four changed passages (item 1).
- Read at `origin/lean/cor3` (`f67c9f81b`): `PartIIb.lean` (header, `Kdet`, `iibNoiseBad`, `iib_dot_tail`,
  `iib_noise_le`, `iib_exists_t`, `iib_exists_design_onset`, `RnCoef_isBigO_one`), `Hellinger.lean` (`lemma_A5_PZ`,
  `lemma_A5_ID`), the `PartIb.lean` header, `MEMO_IIb_STEP2.md` §1–3, and the lock rows L30, L33, L34, S11, R18, I10,
  I13, I17, I23, K19, K21, K22, K26, R01, R02.
- Ran the splice-build myself for B and, the same way, for the commit-A baseline (item 7).
- **Not done.** I did not compile Lean. I did not re-verify passages the patch leaves alone, except where a changed
  passage leans on them (Lemmas A, V, M4, C, SL, N4(ii), N5, Remark 1, Step 1 and Step 3 of (II-b)). I took the HQ
  rulings from the task brief, not from their original record. I did not run `lockcheck.sh` on B (it reads the live A5).

## 1. Correctness of every changed passage

### 1.1 (II-b) Step 2, l.456–511. Correct.

**Preamble (l.456–462).**
- $n\ge3$ and $2\le\abs{\Cc}\le n^A$ put us in the setting of Lemma `lem:B-des`. $\abs T\le s_{\Cc}<C_q\le C_q\log n$
  holds because $C_q\log2=2sA+4s+8$ and $\log n>1$; with $\abs T\le\abs{\Cc}$ this is $\abs T\le q_n(1)$.
- A4 on sets of at most $q_n(1)\le(C_q+1)\log n$ candidates holds from $n_{C_q+1}$ (Lemma `lem:B-window`(a)).
- $1\le\sqrt n/\log n$ holds for every $n\ge2$ (the minimum of $\sqrt u/\log u$ is $e/2$ at $u=e^2$), so the size
  condition of (P) holds for $n\ge n_B$.
- (P$^+$) with $\bstar=\bC$ then gives $\Ps(\mathcal E^c)\le5\abs{\Cc}e^{-c_2n/L^4}\le5n^Ae^{-c_2n/L^4}$.
- The index $\max\{n_{C_q+1},4,2s_{\Cc},n_B\}$ covers everything used later: $n\ge3$ ((c), bound on $s_y^2$),
  $n\ge4$ (Lemma `A5:C`), $n\ge2s_{\Cc}$ ($T\in\Om$).

**(a) Design.**
- Lemma `lem:B-des`(i) gives retention and $\tfrac12\le\hat s_j^2/\Var(x_j)\le2$; $\norm{X_j}^2=n-1$ is the
  convention on retained columns.
- Lemma `lem:B-gram` needs $1\le\abs T\le q'$; $\abs T\ge1$ is a hypothesis of (II-b), stated at l.438. With A7′(a) at
  $J=\emptyset$, $\lmin(G_T)\ge\tfrac n4\varphi^2=n\rho\ge(n-1)\rho$.
- Lemma `lem:B-des`(iv) gives $\norm\mu^2\le2(n-1)\bar\kappa\sigC^2$ on $\mathcal E_0$ under A6; it does not need A5.

**(b) Noise event.**
- Under A9′ the residual is $\Normal(0,\sigC^2)$, independent of $x_{\Cc}$, and rows are i.i.d., so given the design
  $u\sim\Normal(0,\sigC^2I_n)$.
- $X_j$ is a function of the design with $\norm{X_j}^2=n-1$, so $X_j^\top u\sim\Normal(0,\sigC^2(n-1))$. Lemma
  `A2:scalar`(i) with $\kappa^2=\sigC^2(n-1)$ and threshold $\sqrt{2t\sigC^2(n-1)}$ gives $2e^{-t}$.
- $\norm{\AfiveCen u}^2/\sigC^2\sim\chi^2_{n-1}$. Lemma `A2:chisq`(a) with $d=n-1$, $x=t$, and its inequality
  $d+2\sqrt{dx}+2x\le2d+3x$, gives $\P\{\chi^2_{n-1}>2(n-1)+3t\}\le e^{-t}$.
- Union bound: $(2k+1)e^{-t}\le(1+2s_{\Cc})e^{-t}\le(2+2s_{\Cc})e^{-t}$. The printed bound is true; it carries a slack
  of $e^{-t}$ so that $t_\varepsilon$ equals Lean's (`iib_noise_le` uses a two-sided $\chi^2$ tail).

**(c) Bound on the event.** Every line checked:
- Posterior defined, $T\in\Om$, $\pi(T)>0$: non-constant response, $\pret=\abs{\Cc}\ge2$,
  $k\le s_{\Cc}\le\lfloor n/2\rfloor$, (P1).
- $\Lambda=(n+1)\lmin(G_T)+1\ge(n^2-1)\rho\ge n^2\rho/2$ (the last step needs $n^2\ge2$).
- $X_T\theta^\circ=\AfiveCen\Xr_T\bC_T=\mu$, so $(n-1)\rho\norm\vartheta^2\le\norm\mu^2/\sigC^2\le2(n-1)\bar\kappa$,
  that is $\norm\vartheta^2\le2\bar\kappa/\rho$. $\norm g^2\le2tk(n-1)\le2s_{\Cc}tn$.
- Centre: Lemma `A5:C`(iv), first display, times $H_T/\sigC$, is $H_Tz=ng-(G_T+I)\vartheta$. With
  $w=z+\vartheta/(n+1)$: $H_Tw=ng-(G_T+I)\vartheta+G_T\vartheta+\vartheta/(n+1)=ng-\tfrac n{n+1}\vartheta$. Then
  $\Lambda^2\norm w^2\le\norm{H_Tw}^2\le2n^2\norm g^2+2\norm\vartheta^2$ and
  $\norm z^2\le2\norm w^2+2\norm\vartheta^2/(n+1)^2$.
- The display: with $\Lambda^2\ge n^4\rho^2/4$, the three terms are
  $4n^3\cdot2s_{\Cc}tn\cdot4/(n^4\rho^2)=32s_{\Cc}t/\rho^2$;
  $4n\cdot(2\bar\kappa/\rho)\cdot4/(n^4\rho^2)=32\bar\kappa/(n^3\rho^3)\le32\bar\kappa/\rho^3$;
  $2\cdot\tfrac14\cdot2\bar\kappa/\rho=\bar\kappa/\rho$.
- Spread: $n\operatorname{tr}H_T^{-1}\le nk/\Lambda\le2s_{\Cc}/(n\rho)$; $\E[v\mid T,\Dn]\le2s_y^2$ (Lemma `A5:C`(i));
  $(n-1)s_y^2\le2\norm\mu^2+2\norm{\AfiveCen u}^2\le4(n-1)\bar\kappa\sigC^2+2\sigC^2\{2(n-1)+3t\}$, and
  $6t/(n-1)\le3t$ for $n\ge3$, so $s_y^2\le(4\bar\kappa+4+3t)\sigC^2$.
- Together: $\norm{\beta-\bC}_{\rm st}^2\le2\norm{\theta-\theta^\circ}^2$ on $S=T$ (both vectors vanish off $T$;
  $\sd(x_j)^2/\hat s_j^2\le2$). Lemma `A5:C`(ii) for $\theta$ gives the first inequality of the last display, and
  $\tfrac{2n}{\sigC^2}\cdot2s_y^2\cdot\tfrac{2s_{\Cc}}{n\rho}=8s_{\Cc}s_y^2/(\rho\sigC^2)$ the second.
- $K(t)$: the chain gives
  $64s_{\Cc}t/\rho^2+64\bar\kappa/\rho^3+\{2\bar\kappa+8s_{\Cc}(4\bar\kappa+4+3t)\}/\rho$. Each term is at most the
  matching term of $K(t)$: $64\le128$, $64\le256$, $2\le32$, and
  $8s_{\Cc}(4\bar\kappa+4+3t)\le16s_{\Cc}^2(6\bar\kappa+4+3t)$ because $s_{\Cc}\ge\abs T\ge1$. So $R_n\le K(t)$.
- $K(t)$ is Lean's `Kdet sC (2κ̄) (φ/2) t` exactly: with $q=\varphi_0^2=\rho$ and $M=2\bar\kappa$,
  $(128stq+128M+16Mq^2+16s^2(3M+4+3t)q^2)/q^3$ expands to the printed $K(t)$.

**(d) Conclusion.**
- $t_\varepsilon=\max\{1,\log(4(1+s_{\Cc})/\varepsilon)\}>0$ and
  $(2+2s_{\Cc})e^{-t_\varepsilon}\le(2+2s_{\Cc})\varepsilon/\{4(1+s_{\Cc})\}=\varepsilon/2$. Same as `iib_exists_t`.
- $K_R=K(t_\varepsilon)$ is affine in $t_\varepsilon$, hence of order $\log(1/\varepsilon)$. It depends on
  $(s_{\Cc},\bar\kappa,\varphi,\varepsilon)$.
- $n_\varepsilon$ exists because $5N^Ae^{-c_2N/L^4}\to0$; $n_R=\max\{4,2s_{\Cc},n_B,n_\varepsilon\}$ depends on
  $(s_{\Cc},A,L,\varepsilon)$. Both are free of the law.
- Starting index: $n\ge\max\{n_{C_q+1},n_R\}$ implies the preamble's index.
- Inclusion: on $\mathcal E\cap\mathcal N_{t_\varepsilon}$ with a non-constant response the posterior is defined,
  $\pi(T)>0$ and $R_n\le K_R$; where $R_n:=0$ nothing is to prove. So a failure lies in
  $\{\text{constant response}\}\cup\mathcal E^c\cup(\mathcal E\setminus\mathcal N_{t_\varepsilon})$, of probability at
  most $0+5n^Ae^{-c_2n/L^4}+(2+2s_{\Cc})e^{-t_\varepsilon}\le\varepsilon$.
- This is the signed reading of $\OP$ ("a data set without a defined posterior, or a loss above $K$"), with constants
  that depend on a subset of the allowed list and with no $n_\beta$. It matches `RnCoef_isBigO_one`
  (`KR := Kdet …`, `nR := max (2*sC) (max nB ND)`, index `max nWindow nR`, event `Exceptional ∨ KR < RnCoef`).

### 1.2 (I-b) Step 3, l.351–360. Correct.
- Lemma `A5:C`(iv), first display, times $H_S$: $H_S(\bar\theta_S-\theta^\circ)=nX_S^\top u-(G_S+I)\theta^\circ$.
- $X_S^\top u=\hat D_S^{-1}\Xr_S^\top\AfiveCen u=\hat D_S^{-1}\sum_i(x_{iS}-\bar x_S)u_i$, which equals both
  $(n-1)\hat D_S^{-1}\hat c_{Su}$ and $\hat D_S^{-1}(\sum_ix_{iS}u_i-\bar x_S\sum_iu_i)$.
- $\E(x_ju)=0$ and $\E u=0$ by `A5:normal`; $\E(x_j^2u^2)<\infty$ by A8(b); $\E u^2=\sigC^2$. Chebyshev gives
  $\OP(\sqrt n)$ for both sums. (The printed attribution of the variance of $u_i$ is loose: nit N1.)
- On $\mathcal O_0$, $n\ge N_0$: $\norm{\hat D_S^{-1}}\le\{2/\min_j\Sigma_{jj}\}^{1/2}$,
  $\norm{\theta^\circ}\le\{2\max_j\Sigma_{jj}\}^{1/2}\norm{\bC}$, $\lambda_{\max}(G_S)\le\operatorname{tr}G_S=(n-1)\abs S$,
  so $\norm{(G_S+I)\theta^\circ}\le(nk+1)\norm{\theta^\circ}$; and
  $H_S\succeq(n+1)\tfrac n2\lmin(R)I\succeq\tfrac12n^2\lmin(R)I$ by SL(c).
- Hence $\norm{\bar\theta_S-\theta^\circ}\le2\{n\,\OP(\sqrt n)+O(n)\}/\{n^2\lmin(R)\}=\OP(n^{-1/2})$ and
  $n\norm{\hat D_S^{-1}(\bar\theta_S-\theta^\circ)}^2\le2n\norm{\bar\theta_S-\theta^\circ}^2/\min_j\Sigma_{jj}=\OP(1)$.
- The random index $N_0(\omega)$ is handled by Step 4 as before. This is Lean's route (D-Ib1, D-Ib2:
  `Hmat_mulVec_slabMean_sub`, `ib_cov_eq`, `ib_cheb`).

### 1.3 PZ folded into HL, l.174–176. Correct.
- $\omega^2=\E[W^2\ind{W^2\le\omega^2/2}]+\E[W^2\ind{W^2>\omega^2/2}]\le\tfrac12\omega^2+\{\E W^4\,\P(W^2>\omega^2/2)\}^{1/2}$
  by Cauchy–Schwarz.
- So $\omega^4/4\le\E W^4\,\P(\cdot)$, and with $\E W^4\le128L^4\omega^4$ (Lemma `A5:M4`; $\omega>0$)
  $\P(W^2>\omega^2/2)\ge1/(512L^4)$.
- The statement of HL and the numerals 512, 1.582, 810, 1620, 25920, $C_L=162L^2$, $1/(29L^2)$, 8 are unchanged.

### 1.4 SB folded into ID, and the reworded ID, l.182–211. Correct.
- *Small ball.* $h^\top\Gamma h=(h_0+m^\top h_1)^2+h_1^\top\Sigma h_1>0$ for $h\ne0$ ($\Sigma$ nonsingular, A8(a)).
  For $\norm h=1$, splitting on $\norm Z\le\rho_0$ and then on $\abs{h^\top Z}<t_0$:
  $\lambda_\Gamma\le\lambda_\Gamma/4+t_0^2+\rho_0^2\,\P(\abs{h^\top Z}\ge t_0)$, so
  $\P(\cdot)\ge\lambda_\Gamma/(2\rho_0^2)=p_0$. $p_0\in(0,1]$ follows ($\rho_0\ge1$ because $\norm Z\ge1$ and
  $\lambda_\Gamma\le\Gamma_{00}=1$). Homogeneity covers every $h$, $h=0$ included.
- *Identifiability.* $\eta\le\eta_0\le\tfrac14$, so Lemma `A5:V` gives $\abs{v-\sigC^2}\le8\sigC^2\eta$ and
  $4(v+\sigC^2)\le16\sigC^2$. Lemma `A5:A` and the small ball give
  $\eta^2\ge(1-e^{-1})p_0\min\{1,t_0^2\norm h^2/(16\sigC^2)\}$; $\eta^2\le\eta_0^2\le(1-e^{-1})p_0/4$ excludes the
  value 1, so $\norm h^2\le K_0^2\eta^2$.
- With $\eta=\eta(\epsilon)=\min\{\eta_0,\epsilon/K_0,\epsilon/(8\sigC^2)\}>0$: $\norm{b-\bC}_2\le K_0\eta\le\epsilon$,
  $\abs{a-\alpha_{\Cc}}\le\epsilon$, $\abs{v-\sigC^2}\le\epsilon$. All three bounds of the old statement are kept.
- **(I-a) still follows.** Section `A5:Ia` (l.314–318) uses only "let $\eta(\epsilon)$ be as in Lemma ID" and the
  inclusion $\{\norm{\beta-\bC}_2>\epsilon\text{ or }\abs{v-\sigC^2}>\epsilon\}\subseteq\{d_H(f,f_0)>\eta(\epsilon)\}$,
  which is the contrapositive of the new statement.
- **Lean form.** `lemma_A5_ID` reads: for $\varepsilon>0$ there is $\eta>0$ such that, for all $(a,b,v)$ with $v>0$,
  $d_H\le\eta$ implies $\norm{b-\beta^{\mathcal C}}_2\le\varepsilon$ and $\abs{v-\sigma_{\mathcal C}^2}\le\varepsilon$.
  The paper's statement is this plus the intercept clause (R18), so it implies the Lean form.

## 2. Hypotheses of (II-b) Step 2

| used | where |
|---|---|
| A3 ($2\le\abs{\Cc}\le n^A$) | setting of `lem:B-des`; $\Ps(\mathcal E^c)\le5n^Ae^{-c_2n/L^4}$; $\pret\ge2$ |
| A4 at the window $c=C_q+1$ | `lem:B-des`(P), (P$^+$) |
| A6 | `lem:B-des`(iv), energy |
| A7′(a), $J=\emptyset$ | floor, (a) |
| A9′ | Gaussian residual independent of the design, i.i.d. rows; constant response is null |
| A10 | $k\le s_{\Cc}$ |
| $\abs T\ge1$ | `lem:B-gram` |

- **A7′(b) is not used**, and l.510 says so. $n_\beta$ does not enter the index of Step 2.
- **A5 is not used**: `lem:B-des`(P), (P$^+$), (i), the energy half of (iv), and `lem:B-gram` do not assume it. The
  only trace is the name $n_{C_q+1}$, which the signed text defines as the joint onset of the candidate A4 and A5.
- **No new assumption enters.** The list equals lock I23 and the ruling. Lean's `RnCoef_isBigO_one` carries the A5
  binder only because it goes through Theorem 2's design lemma; the paper cites `lem:B-des` and `lem:B-gram` directly.

## 3. Printed constants and indices outside A5 (required by HQ)

**Confirmed: no printed constant or index changes outside A5.**

- The patch touches one file. Its header names `appendix/A5_cor3.tex` only, and `git status` shows no change under
  `Manuscript/`.
- Fixed-string grep of `sections/*.tex`, `appendix/B_assumptions.tex`, `appendix/B2_result_remarks.tex`:

| token | hits |
|---|---|
| `K_R`, `n_R`, `C_R` | none |
| `K_\varepsilon` | `04_main_results.tex` l.87, 89, 219, 221, 801–803; `B2` l.37. All are the generic $K_\varepsilon$ of the "Meaning of $\OP$" of Theorem `thm:select` and Corollary `cor:many`, and of the sampler remark. None is the old $K_\varepsilon=2C_R/\varepsilon$ of A5 |
| `n'_\varepsilon` | `04` l.88, 90, 219, 222; `B2` l.38. Same generic reading |
| `4/\varphi^2`, `\varphi^2/4`, `\max\{5` | none |
| `Paley`, `Zygmund`, `mall ball`, `Lemma PZ`, `Lemma SB`, `K_0`, `\eta_0` | none |
| `A5:PZ`, `A5:SB`, `A5:ID`, `A5:HL` | none |
| `A5:` | `B_assumptions.tex` l.345, `\ref{A5:SH}` (label kept); `B2` l.30 is the assumption "A5" |
| `n_{C_q+1}` | `04` l.56, 82, 90, 213, 222, 223, 604: the signed index, unchanged and consistent with Step 2 |

- `COR3.md` Part A (l.32–213): no hit for `K_R`, `n_R`, `C_R`, `K_\varepsilon`, `4/\varphi^2`, `max{5`, `PZ`, `SB`,
  `Paley`, `small ball`, `K_0`, `\eta_0`, `A5:`. It names "Lemma ID" and "Lemma HL" once each (file l.209, 211), as
  the lemmas behind (I-a) and (II-a); both remain. The $C_R$, $K_\varepsilon$, "5" and "$4/\varphi^2$" of `COR3.md`
  are in its proof part (l.630–680, 1071), outside Part A.
- The signed (II-b) says only "there is $R_n=\OP(1)$" and "$\OP$ and the starting indices are read as in Theorem
  `thm:select`, with the candidate problem's $n_c$ and $n_\beta$". It prints none of $K_R$, $n_R$, $C_R$. The new
  Step 2 delivers that reading (§1.1(d)).
- The old "5" and "$4/\varphi^2$" were only inside A5 and its lock rows K19, K22.

## 4. Consumers

| consumer | needs | status |
|---|---|---|
| (II-b) Step 1 (`A5:tv`) | definition of $R_n$ | untouched; Step 2 bounds that $R_n$ |
| (II-b) Step 3, l.513–519 | "$\delta_n=\OP(r_n)$ and Step 2"; "indices of the input and of Step 2" | holds: Step 2 ends at $\max\{n_{C_q+1},n_R\}$ |
| Lemma N4(ii), l.700–705 | "the event $\mathcal E$ of Section `A5:IIb`"; $\sd(x_j)^2/\hat s_j^2\ge\tfrac12$; $\operatorname{tr}G_T=(n-1)\abs T$ | $\mathcal E$ is still defined in the preamble; (a) gives the ratio and $\norm{X_j}^2=n-1$. Reads correctly (see nit N5) |
| Remark 1, l.556–564 | N4(ii) | unaffected |
| N5(b), l.734–738 | the identity for $(n-1)\hat c_{Su}$ | now printed inline; I checked it and the resulting $\rho_n$. "$\OP(1/n)$ (Chebyshev for $\bar x_S$, $\bar u$)" is right under A8(a). The finite variance of $\tilde x_{iS}u_i$ under A8(b) is covered by N5(e) |
| N5(a), l.732–733 | covariance clause of `A5:C`(ii) | unchanged |
| Remark 5 afterword, l.707–708 | Step 3 is the only use of A8(b); A8(a) alone gives $\hat c_{Su}\to0$ | true for the new Step 3, which keeps $X_S^\top u=(n-1)\hat D_S^{-1}\hat c_{Su}$ |
| Reading, l.529–530 | "In the proof of Lemma ID", $K_0$, $\eta$, $h$ | these objects are now in the proof; the bound $h^\top\Gamma h\le\lambda_{\max}(\Gamma)K_0^2\eta^2$ follows from it (nit N6) |
| (I-a), l.314–318 | $\eta(\epsilon)$ of Lemma ID | holds (§1.4) |
| `B2` remark "Intercept" (l.248–251); `B_assumptions` l.388–391 ("scores $x_j\epsC$") | intercept bound; A8(b) in (I-b) | both still true |

- **No `\ref` to a removed label.** `A5:PZ` and `A5:SB` occur in `Manuscript/` only in the live A5 (5 lines, all
  removed by the patch) and nowhere in `A5_B.tex`. The label sets of A and B differ by exactly these two. Every
  `\ref`/`\eqref` target of `A5_B.tex` is defined. No A5 label other than `A5:SH` is referenced outside A5.
- No statement of a lemma or proposition changes other than `A5:ID` (and the removal of PZ, SB): I diffed all
  theorem-like environments.
- No `.tex` file hard-codes a printed "Lemma A.k" number, so the shift of numbers (item 7) breaks no prose.

## 5. Readability

- None of "it can be shown", "clearly", "one checks", "obviously", "straightforward", "trivially", "routine" occurs
  in `A5_B.tex`.
- Every step of the changed passages can be checked from the page and the cited lemmas; I did so in item 1. The
  steps that cost a reader the most are listed as nits N3, N4, N8: one unstated one-line reason each.
- No dangling pointer. Local symbols reused with another meaning elsewhere: $k$ (nit N2) and $n_R$ (nit N7).

## 6. The skipped item (2b)

**Correctly skipped.** Lemma N5(a) (l.732–733) writes
$n\Cov(\beta_S\mid S,\Dn)=\E[v\mid S,\Dn]\cdot n^2\hat D_S^{-1}H_S^{-1}\hat D_S^{-1}\to\sigC^2\Sigma_S^{-1}$ and cites
Lemma `A5:C`(ii) for the equality; a limit cannot be taken from an upper bound. So A5 text other than (I-b) and (II-b)
uses C(ii) as an equality, and the reason given holds. The other uses ((I-b) Step 2, the new (II-b) Step 2) need only
"$\le$". Weakening only the moment clause would save no line and would still not be Lean's D-PC1 form.

## 7. Splice-build

Scratch copy of `Manuscript/jrssb_draft`, `A5_B.tex` in place of `appendix/A5_cor3.tex`;
pdflatex → bibtex → pdflatex ×2, plus one more pdflatex because the third pass still said "Label(s) may have changed".
The commit-A baseline was built the same way.

| | errors | undefined refs | undefined cites | multiply-defined labels | overfull boxes | pages |
|---|---:|---:|---:|---:|---:|---:|
| A (live) | 0 | 0 | 0 | 0 | 3 | 176 |
| B (spliced) | 0 | 0 | 0 | 0 | 3 | 176 |

- The three overfull boxes are the same in both builds and none is in A5 (`A0e_design.tex` l.71,
  `A4_cor2g_part2.tex` l.480–485, `A6_thm4.tex` l.489).
- §A.6 runs from p.114 to p.126 (start of §A.7) in both builds.
- Printed numbers: `A5:M4` A.72→A.71, `A5:HL` A.73→A.72, `A5:ID` A.75→A.73, `A5:Q` A.76→A.74, `A5:N5` A.82→A.80.
  Equation numbers are unchanged.
- **Mismatch with `B_NOTES.md` §2–3:** the notes report 177 pages and 4 overfull boxes for both builds. I get 176 and
  3 for both. The comparison A vs B (same page count, 0 errors, 0 undefined, 0 multiply-defined) reproduces; the
  absolute numbers do not. This concerns the notes, not the patch.

## Required fixes

None.

## Optional nits (none blocks; each is local to `A5_B.tex`)

**N1 (recommended; hypothesis attribution), l.354–356.** A8(b) is $\E(x_j^2\epsC^2)<\infty$; it does not give the
variance of $u_i$, which is $\sigC^2$ by `A5:normal`. The claim is true; its stated reason is loose in the one
sentence that marks where A8(b) enters. Replace
> `The variables $x_{ij}u_i$`
> `($j\in S$) and $u_i$ are i.i.d.\ with mean $0$ by~\eqref{A5:normal} and finite variance \emph{by A8(b)}, so by`
> `Chebyshev's inequality both sums are $\OP(\sqrt n)$.`

by
> `The variables $x_{ij}u_i$`
> `($j\in S$) and $u_i$ are i.i.d.\ with mean $0$ by~\eqref{A5:normal}; $\Var(u_i)=\sigC^2$, and`
> `$\E(x_{ij}u_i)^2<\infty$ \emph{by A8(b)}. So by Chebyshev's inequality both sums are $\OP(\sqrt n)$.`

**N2 ($k$ is redefined), l.462.** Section `A5:conv` fixes $k=\abs{\Cc}$ (l.21), and (I-b) Steps 2–3, Lemma SL(c) and
Lemma ID use it so; Proposition SH writes $k'$ to avoid it. Step 2 sets $k=\abs T$. Minimal change: replace
`Write $k=\abs T$,` by `Write $k=\abs T$ (in this step only),`. Cleaner: use $\abs T$ in place of $k$ at l.462, 472,
474, 478, 482 and 490.

**N3, l.460.** Replace `part~(P) with $M=1\le\sqrt n/\log n$)` by
`part~(P) with $M=1\le\sqrt n/\log n$, true for every $n\ge3$)`. The old text had this clause.

**N4, l.357.** Replace `$\norm{(G_S+I)\theta^\circ}\le(nk+1)\norm{\theta^\circ}=O(n)$` by
`$\norm{(G_S+I)\theta^\circ}\le(nk+1)\norm{\theta^\circ}=O(n)$ (as $\lambda_{\max}(G_S)\le\operatorname{tr}G_S=(n-1)\abs S$)`.

**N5, l.477–478.** The facts "posterior defined, $T\in\Om$, $\pi(T)>0$" need $\mathcal E$ and a non-constant response
only, and Lemma N4(ii) and Remark 1 use them on $\mathcal E$. Replace
`On $\mathcal E\cap\mathcal N_t$ with a non-constant response, the` … `$\pi(T)>0$ (P1). Put` by
`On $\mathcal E$ with a non-constant response, the` … `$\pi(T)>0$ (P1). On $\mathcal E\cap\mathcal N_t$ put`
(the words between are unchanged).

**N6, l.529–530.** Replace `In the proof of Lemma~\ref{A5:ID}, $\E_x\Delta^2=…$` by
`With $h$, $K_0$ and $\eta$ as in the proof of Lemma~\ref{A5:ID}, $\E_x\Delta^2=…$`. The display is a consequence of
that proof, not a line of it.

**N7 ($n_R$ has another meaning in §A.1).** `A1_thm1.tex` l.347–352 defines $n_R(A,L,c)$, a different index. The name
$n_R$ here is the ruling's and lock K19's, so I propose no change. If a rename is wanted, it is four occurrences
(l.505 twice, l.506, l.510).

**N8, l.494–499.** "term by term" asks the reader to form the intermediate bound. Optional sentence after the
display: `(The chain gives $64s_{\Cc}t/\rho^2+64\bar\kappa/\rho^3+\{2\bar\kappa+8s_{\Cc}(4\bar\kappa+4+3t)\}/\rho$; $K(t)$
is larger term by term, as $s_{\Cc}\ge1$.)`

## Notes for the hand-off

- `tools/lockcheck.sh` locks the letters `\noindent(a)`–`(f)` of (II-b) Step 2; with B they are (a)–(d). The checker
  list and lock rows I23, K19, K22, L30, L33, R18, I13, I17 must be updated in the same change (`B_NOTES.md` §4 and
  `LEAN_MEMO.md` §4 list them; I checked those rows against the lock list at `f67c9f81b`).
- The lock row K22 "Keep" column names $C_R$, $\E[R_n\ind{\mathcal E}]\le C_R$, the Markov step and
  $\lmin(G_T)\ge n\varphi^2/4$. The patch removes all four under ruling (i); this is the intended change, not a
  lock breach by oversight.
- `B_NOTES.md` §2–3 page and overfull-box counts do not reproduce at this HEAD (item 7).

## Manager actions after the gate (2026-12-09)
- N1 applied verbatim to `commitB/A5_B.tex` (attribution only: $\Var(u_i)=\sigC^2$ from `A5:normal`, $\E(x_{ij}u_i)^2<\infty$
  by A8(b)). `B_PATCH.diff` regenerated. No re-review is needed: the claim and the step are unchanged.
- N2–N8: not applied (optional). They are kept for a polish pass.
- B_NOTES page count: the gate's 176 pp (A and B alike) supersedes B_NOTES' 177. The A→B comparison stands (no page change).
- Lock tooling for B: lockcheck runs with `STEPSTABLE=0` on commit B (scope check only). After B lands, the step-stable
  base moves to post-B automatically (merge-base), so the (II-b) Step 2 letters (a)–(f) → (a)–(d) need no tool edit.

## ERRATUM (manager, after the Lean verifier, 2026-12-09)
§2 and the summary of this gate say "A5 is unused" in (II-b) Step 2. That is WRONG for the route as formalised. Lean's
`design_step`/`ldes_window` uses the window A5, and A5 is a standing (II-b) hypothesis. B-r2 (branch
`theory/p1b-cor3-B-r2`) states where A5 enters. A7′(b) remains unused (D-W3-1 met). This gate is superseded by `GATE_B_R2.md`.
