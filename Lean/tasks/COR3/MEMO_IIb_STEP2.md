# Memo: the Lean proof of (II-b) Step 2, $R_n = O_P(1)$, for Theory Pod 5

Source: `Lean/SmcBvs/Cor3/PartIIb.lean` (W3-IIb; compiled and integrated on `lean/cor3` @ `41ab0e02f`).
Deviation D-W3-1 (accepted by HQ): the paper's conditional-expectation + Markov argument (A5 §"Proof of (II-b)",
Step 2, l.516–582) is replaced by a Gaussian tail-event argument given the design. Below, every inequality and
constant is copied from the Lean file. Each step names the Lean lemma that proves it. Notation is the paper's: candidate
problem $(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma_{\mathcal C})$, $T=S_0^{\mathcal C}$, $s=s_{\mathcal C}$, $p=|\mathcal C|$,
standardised design $X$ (columns $X_j=(x_{\cdot j}-\bar x_j)/\hat s_j$, $\|X_j\|^2=n-1$), $G_S=X_S^\top X_S$,
$H_S=(n+1)G_S+I$, $C=I-\mathbf 1\mathbf 1^\top/n$.

## 1. The claim

`RnCoef_isBigO_one` (= item 3, third clause, of `cor_coef_IIb`, with $R:=$ `RnCoef`): for every $\varepsilon>0$
there are $K_R$, $n_R$, depending only on $(\varepsilon,s,A,L,\bar\kappa,\varphi)$ (law-free), such that for every
candidate law satisfying the hypotheses and every $n\ge\max\{n_{C_q+1},n_R\}$,
$$P^*\{\text{no defined posterior, or } R_n>K_R\}\le\varepsilon .$$
**Hypotheses used:** A9′ (Gaussian residual, $\sigma_{\mathcal C}>0$), A10 ($|T|\le s$), $|T|\ge1$, A3
($2\le p\le n^A$), the window forms of A4 and A5 at $c=C_q+1$ (only through Theorem 2's design lemma, which is stated
with both), A6 ($\operatorname{Var}(x^\top\beta^{\mathcal C})\le\bar\kappa\sigma_{\mathcal C}^2$), A7′(a) with
$J=\emptyset$. **A7′(b) is not used.** Here $n_{C_q+1}=$ `nWindow`.

**What $R_n$ is in Lean** (`Cor3/PostCond.lean`, D-PC1, D-PC2). On a data set with a defined posterior,
$$R_n=\frac{n}{\sigma_{\mathcal C}^2}\Big[\,2\,\mathrm{mW}+2\,\mathrm{cW}\cdot\frac{|T|\,n\,E[\sigma^2\mid T,D]}{\lambda_T}\Big],$$
$$\mathrm{mW}=\sum_j\big(\operatorname{sd}(x_j)(\bar b_{T,j}-\beta^{\mathcal C}_j)\big)^2,\qquad
\mathrm{cW}=\sum_{j\in T}\big(\operatorname{sd}(x_j)/\hat s_j\big)^2,\qquad
\lambda_T=(n+1)\max\{0,\lambda_{\min}(G_T)\}+1 .$$
Here $\bar b_T$ is the conditional posterior mean of $\beta$ in original units ($\bar b_{T,j}=s_y\bar\theta_{T,j}/\hat s_j$,
$0$ off $T$), and $E[\sigma^2\mid T,D]=B_T/(\nu-1)$ is on the response scale. Elsewhere $R_n:=0$. This is an **upper
bound** of the paper's $R_n=(n/\sigma_{\mathcal C}^2)E[\|\beta-\beta^{\mathcal C}\|_{\rm st}^2\mid T,D]$. It comes
from $(a+b)^2\le2a^2+2b^2$ and from replacing the trace $n\,\mathrm{tr}(\hat D^{-1}H_T^{-1}\hat D^{-1})$ by
$|T|\,n\,\mathrm{cW}/\lambda_T$, using $H_T\succeq\lambda_T I$. The Markov line (A5:tv) holds with it
(`postProb_stdNorm_le_RnCoef`). The paper may keep its own (smaller) $R_n$, because $O_P(1)$ for the Lean $R_n$ implies
it, or it may adopt the Lean one.

## 2. Reduction to unit noise

`RnCoef_affineY`: for $\sigma_{\mathcal C}>0$, write $D=\alpha_{\mathcal C}+\sigma_{\mathcal C}D'$ (responses
$y_i=\alpha_{\mathcal C}+\sigma_{\mathcal C}y'_i$, same design). Then $R_n(\text{truth},D)=R_n(\text{red truth},D')$.
The reduced truth is $(0,\beta^{\mathcal C}/\sigma_{\mathcal C},1)$ with the same $P_x$ and the same $T$. The reason is
that $\tilde y$, $G$, $\lambda_T$ and $\mathrm{cW}$ are invariant, while $\bar b_T$, $E[\sigma^2\mid T,D]$ and
$\beta^{\mathcal C}$ scale by $\sigma_{\mathcal C}$, $\sigma_{\mathcal C}^2$ and $\sigma_{\mathcal C}$. Data
exceptionality is invariant. From here on, $\alpha=0$, $\sigma=1$ and $y=X^r\beta+\varepsilon$ with
$\varepsilon\sim N_n(0,I)$ independent of the design (A9′). The paper can simply carry $\sigma_{\mathcal C}$; this step
only removes it.

## 3. The design event

$\mathcal A_n=\mathcal E^+_{\rm des}(q_n(1))$, with $q_n(1)=\min\{p,\lceil C_q\log n\rceil\}$: Theorem 2's event, i.e. the
paper's $\mathcal E$ of Step 2 (`TS.PD.design_step`, from `ldes_window` at $M=1$). For
$n\ge\max\{n_{C_q+1},n_B(s,A,L),2s\}$ (note $n_B\ge3$):
$$P(\text{design}\notin\mathcal A_n)\le5p\,e^{-c_2n/L^4}\le5n^Ae^{-c_2n/L^4},$$
and $\mathcal A_n$ depends on the design only. On $\mathcal A_n$ (unit noise), Lean uses exactly:
1. no constant column (so every column is retained), and $\tfrac12\operatorname{sd}(x_j)^2\le\hat s_j^2\le2\operatorname{sd}(x_j)^2$
   (`E1`). It enters (b) as $\operatorname{sd}_j^2/\hat s_j^2\le2$ and (e) as $\mathrm{cW}\le2|T|$;
2. **floor** $\lambda_{\min}(G_T)\ge(n-1)(\varphi/2)^2$ (Theorem 2's (F$_\lambda$) with $J=\emptyset$, A7′(a)). It enters
   paper (a), giving $\lambda_T\ge(n+1)(n-1)\varphi^2/4\ge n^2\varphi^2/8$ for $n\ge3$;
3. **energy** $\|\mu\|^2\le2\bar\kappa\,n$ with $\mu=CX^r\beta=X_T\theta^\circ$ and $\theta^\circ_j=\hat s_j\beta_j$
   (Theorem 2's (E), A6). It enters (d) and (e).

## 4. The noise event given the design

`iibNoiseBad` is the failure event. Its complement, for a fixed design $X\in\mathcal A_n$ and a level $t>0$, is:
- (N1) the response is not constant;
- (N2) $\big|\|C\varepsilon\|^2-(n-1)\big|\le2\sqrt{(n-1)t}+2t$, which implies $\|C\varepsilon\|^2\le2(n-1)+3t$
  (`iib_u_bound`, via $2\sqrt{ab}\le a+b$);
- (N3) $(X_j^\top\varepsilon)^2\le2t\,\|X_j\|^2=2t(n-1)$ for every $j\in T$.

**For every design** $X$, the conditional probability of failure is at most $(2+2s)e^{-t}$ (`iib_noise_le`):
- (N1) has probability $0$ (`D1.const_y_null`);
- (N2) fails with probability $\le2e^{-t}$ (Laurent–Massart for $\|C\varepsilon\|^2\sim\chi^2_{n-1}$, `LX.tail_N1`);
- (N3) fails for a fixed $j$ with probability $\le2e^{-t}$, because $X_j^\top\varepsilon\sim N(0,\|X_j\|^2)$
  (`iib_dot_tail`). A union over $|T|\le s$ columns gives $\le2se^{-t}$.

The event is measurable in (design, noise) (`iib_measurableSet_noiseBad`). Because the columns are centred,
$X_T^\top C\varepsilon=X_T^\top\varepsilon$ (`iib_At_eC`), so (N3) gives
$\|X_T^\top u\|^2\le|T|\cdot2t(n-1)$ with $u=C\varepsilon$.

## 5. The deterministic bound (paper sub-steps (a)–(f))

On $\mathcal A_n\cap\{\text{noise event}\}$, with $n\ge3$, there is a defined posterior and
$R_n\le K_{\det}(s,2\bar\kappa,\varphi/2,t)$ (`iib_det_bound` ← `iib_core_bound`). In Lean,
$$K_{\det}(s,M,\varphi_0,t)=\frac{128\,s\,t\,q+128M+16Mq^2+16s^2(3M+4+3t)q^2}{q^3},\qquad q=\varphi_0^2,$$
used with $M=2\bar\kappa$ and $\varphi_0=\varphi/2$, so $q=\varphi^2/4$. The chain is as follows; write
$\lambda=\lambda_T$ and $u=C\varepsilon$.
- **Centre identity.** $s_y\tilde y=X_T\theta^\circ+u$ (`iib_noise_Y`, `iib_Aof_theta`). By linearity,
  $s_y\bar\theta_T=\bar\theta_T(X_T\theta^\circ+u)$. With $z:=s_y\bar\theta_T-\theta^\circ$, Lemma A5:C(iv) gives
  $H_Tz=nX_T^\top u-(G_T+I)\theta^\circ$ (`Hmat_mulVec_slabMean_sub`).
- **Shift.** $w=z+\theta^\circ/(n+1)$ satisfies $H_Tw=nX_T^\top u-\frac n{n+1}\theta^\circ$ (`iib_H_shift`). Since
  $H_T\succeq\lambda I$, we get $\lambda^2\|w\|^2\le\|H_Tw\|^2$ (`iib_sq_le_of_floor`). Hence
  $$\lambda^2\|z\|^2\le4n^2\|X_T^\top u\|^2+4\|\theta^\circ\|^2+2\lambda^2\|\theta^\circ\|^2/(n+1)^2\quad(\texttt{iib\_z\_bound}).$$
  This single operator-floor inequality replaces the paper's (c) (sampling error) and (d) (prior shrinkage).
- **(b)** $\bar b_{T,j}-\beta_j=z_j/\hat s_j$ on $T$, so $\mathrm{mW}\le2\|z\|^2$ (`iib_meanW_le`).
- **(d)** $(n-1)\varphi_0^2\|\theta^\circ\|^2\le\theta^{\circ\top}G_T\theta^\circ=\|\mu\|^2\le nM$, hence
  $q\|\theta^\circ\|^2\le2M$ (`iib_alg_qT`). These are sample quantities on $\mathcal A_n$; no population norm and no
  Lemma A5:N are needed.
- **(e)** $E[\sigma^2\mid T,D]\le2s_y^2$ (Lemma A5:C(i), `condMeanV_le_two`, $n\ge3$). On the event,
  $(n-1)s_y^2=\|\mu+u\|^2\le2nM+2(2(n-1)+3t)$, hence $s_y^2\le3M+4+3t$ (`iib_alg_B`). Also $\mathrm{cW}\le2|T|$.
- **(f), arithmetic** (`iib_alg`, split into `iib_alg_nc/_lam/_qT/_hc/_Z/_A/_B`). With $\lambda\ge n^2q/2$:
  $nq^2\|z\|^2\le32|T|t+16\|\theta^\circ\|^2+2q^2\|\theta^\circ\|^2$, so the coefficient part satisfies
  $n\cdot2\,\mathrm{mW}\cdot q^3\le128stq+128M+16Mq^2$. The spread part satisfies
  $n\cdot2\,\mathrm{cW}\,|T|nE[\sigma^2]/\lambda\cdot q^3\le16s^2(3M+4+3t)q^2$. The sum, divided by $q^3$, is $K_{\det}$.

**Where the Lean constant is cruder than needed.** The term $128M/q^3$ comes from $4n\|\theta^\circ\|^2/\lambda^2$,
which is really $O(n^{-3})$ and was bounded by an $n$-free constant. Without it,
$K_{\det}\asymp ts/\varphi^4+(\bar\kappa+s^2(\bar\kappa+t))/\varphi^2$. The sampling term is $O(ts/\varphi^4)$ where the paper's
trace bound gives $O(s/\varphi^2)$. A $\chi^2_{|T|}$ tail for $\|P_Tu\|^2$ instead of (N3) together with the exact
eigen-decomposition would restore $\varphi^{-2}$. Constants are not part of the statement.

## 6. Probability assembly

- **Tonelli without measurability of $R_n$** (`iib_iidLaw_le`). Under unit noise, the data law is the image of
  $P_x^{\otimes n}\otimes N_n(0,I)$ under $(X,\varepsilon)\mapsto$ data. The failure set pulls back into
  $(\mathcal A_n^c\times\mathbb R^n)\cup N$, where $N=\{\text{noise event fails}\}$ is measurable. Hence
  $P(\text{fail})\le P(\mathcal A_n^c)+\int P_\varepsilon(N_X)\,dP_x^{\otimes n}(X)\le P(\mathcal A_n^c)+(2+2s)e^{-t}$
  (outer measures, `Measure.prod_prod` for the first piece, `Measure.prod_apply` for $N$). Back to the original scale
  by §2 (`iib_Rn_tail`): $P(\mathrm{Exc}\vee R_n>K)\le5pe^{-c_2n/L^4}+(2+2s)e^{-t}$.
- **Choices** (`iib_exists_t`, `iib_exists_design_onset`, `RnCoef_isBigO_one`):
  - $t(\varepsilon)=\max\{1,\log(4(s+1)/\varepsilon)\}$, so $(2+2s)e^{-t}\le\varepsilon/2$;
  - $K_R=K_{\det}(s,2\bar\kappa,\varphi/2,t(\varepsilon))$;
  - $n_R=\max\{2s,\,n_B(s,A,L),\,N_\varepsilon\}$ with $N_\varepsilon=\max\{3,N_{\rm des},\lceil2/\varepsilon\rceil+1\}$,
    where $N_{\rm des}$ gives $10n^Ae^{-c_2n/L^4}\le n^{-1}$ (`exists_onset_design`, $c=M=1$). Then
    $5pe^{-c_2n/L^4}\le n^{-1}\le\varepsilon/2$.
- **Final.** For $n\ge\max\{n_{C_q+1},n_R\}$, the bound is $\le\varepsilon/2+\varepsilon/2$. It is transferred to
  $P^*$ by $P^*(D_n^{\mathcal C}\in B)\le P'_n(B)$ (`Cor2.pstar_setOf_le`).

## 7. Paper (A5 l.516–582) versus Lean

| paper | Lean counterpart | status |
|---|---|---|
| index $n\ge\max\{5,2s,n_B,n_{C_q+1},4/\varphi^2\}$ | $\max\{n_{C_q+1},2s,n_B,N_\varepsilon\}$; $n\ge3$ from $n_B$ | **changed**: no $5$, no $4/\varphi^2$; adds $N_\varepsilon$ |
| $\mathcal E$ and $P(\mathcal E^c)\le5\lvert\mathcal C\rvert e^{-c_2n/L^4}$ | same event, same bound | same |
| (a) Floor $\lambda_{\min}(G_T)\ge n\varphi^2/4\ge1$ | $\ge(n-1)\varphi^2/4$; Lean uses $\lambda_T\ge(n+1)(n-1)\varphi^2/4$, never "$\ge1$" | **changed** constant ($n-1$) |
| (b) $\|\beta-\beta^{\mathcal C}\|_{\rm st}^2\le2\|\theta-\theta^\circ\|^2$, A5:C(ii)+(iv) | $\mathrm{mW}\le2\|z\|^2$, $\mathrm{cW}\le2\lvert T\rvert$; $R_n$ = D-PC1 upper bound | same idea; $R_n$ upper bound |
| (c) $E\|nH^{-1}X^\top u\|^2\le4s\sigma^2/(n\varphi^2)$ | event (N3) + operator floor `iib_z_bound` | **replaced** |
| (d) eigenvalues $\le2/(n+1)$, $\|\theta^\circ\|^2\le2\bar\kappa\sigma^2/\varphi^2$ (population) | shift $w=z+\theta^\circ/(n+1)$; $\|\theta^\circ\|^2\le nM/((n-1)\varphi_0^2)$ (sample, on $\mathcal A_n$) | **changed** |
| (e) $E[v\mid T,D]\le2s_y^2$; $E[s_y^2\mid\text{design}]\le(2\bar\kappa+1)\sigma^2$ | $E[v]\le2s_y^2$ kept; $s_y^2\le3M+4+3t$ on the event (N2) | first kept, second **replaced** |
| (f) cross term has conditional mean $0$; $C_R=((24+32\bar\kappa)s+4\bar\kappa)/\varphi^2$ | no expectation; $(a+b)^2\le2a^2+2b^2$; $K_{\det}$ of §5 | **replaced** |
| Markov line $P(R_n>K)\le C_R/K+5n^Ae^{-c_2n/L^4}$ | $P(R_n>K_{\det}(t))\le(2+2s)e^{-t}+5n^Ae^{-c_2n/L^4}$ | **replaced** |
| $K_\varepsilon=2C_R/\varepsilon$ | $K_R=K_{\det}(\dots,t(\varepsilon))$, which grows like $\log(1/\varepsilon)$ | **replaced** (better in $\varepsilon$) |
| "only the first two moments of the residual are used in this step" | the step uses **Gaussianity** of the residual given the design (A9′) | **sentence must change** |
| "A10 also enters in Step 2" | A10: $\lvert T\rvert\le s$ in (N3) union, $\mathrm{cW}$, $K_{\det}$ | same |
