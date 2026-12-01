# BRIDGE — L-DES(iv)′: the energy bounds (E), (C) under bounded SNR (new A6)

**Status: v0.2 (Lead-K, 2026-12-01).** Written forward by the lead; the HQ review's sketch
(`A6_REVIEW_2026-12-01.md` §3, option B, marked UNVERIFIED there) was not used as a premise. Line check: Astra
(`LINECHECK_ASTRA.md`: VERIFIED-WITH-AMENDMENT, no blocking finding; amendments F3–F5 applied in v0.2). Council: PASS at R2, 2026-12-01 (R1 Opus 8.6, Sol 8.4, Neon 8.3; R2 Opus 9.1, Sol 9.6, Neon 9.4). Base: `dept/theory` 8639d450; LOCK v1.0.3 → v1.1.
Paths are relative to `Theory_work/` unless they start with `Docs/`. [LS] = `Dept/wave1_plan/LOCKED_STATEMENTS.md`;
[DIST] = `Wave3/W3-DIST/STATEMENT.md`; `B1.md`, `B2.md` = `Wave3/W3-DIST/work/E_bridges/B1.md` (sha `9c06b7ffabb109ce`),
`B2.md` (sha `5c1328b5bad99922`); L-DES = `Dept/wave2/shared/L-DES.md`; L-FLOOR = `Dept/wave2/shared/L-FLOOR.md`.

## 0. The change and what this file supplies

- **Old A6.** There is a fixed $\bar b>0$ with $b_j=|\beta^*_j|\operatorname{sd}(x_j)/\sigma_*\le\bar b$ for every $j$.
- **New A6 (bounded signal-to-noise ratio).** There is a fixed $\bar\kappa>0$ with
  $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\,\sigma_*^2$.

The accepted proofs use old A6 in one way only: with A2, on the design event $\mathcal E_1$, it gives the two
sample-level interfaces of [DIST]:55–58 (unit noise),
$$\text{(E; }M)\colon\ \|\mu\|^2\le nM,\qquad\text{(C; }M')\colon\ \|\theta^*\|^2\le nM',$$
with $M_E=2s^2\bar b^2$ and $M_C=2s\bar b^2$ (L-DES(iv), which is B1(c), `B1.md:16–19`). Every later step sees A6 only
through $(M_E,M_C)$ (audit: `AUDIT.md`). This file re-derives (E) and (C) from the new A6.

- **Part A** (§2, density route: Thm D, Cor M1(i); A7′ is **not** available). A new design event $\mathcal E_0$ and the
  bounds $M_E=2\bar\kappa$, $M_C=16\bar\kappa/c_\psi$. This is the new item L-DES(iv)′.
- **Part B** (§3, selection route: Thm S, Cor S1, Cor M1(ii); A7′(a) is available). Under A7′(a), new A6 implies old A6
  with $\bar b=\sqrt{\bar\kappa}/\varphi$. No new event; the selection proofs stand with this $\bar b$.
- §4 lists the constants that change.

## 1. Setting and notation (as in L-DES §3 and [DIST] §0)

Rows $x_1,\dots,x_n$ are i.i.d. copies of $x\in\mathbb R^p$, $2\le p\le n^A$, every $\operatorname{Var}(x_j)\in(0,\infty)$,
$n\ge3$. $\beta^*\in\mathbb R^p$ and $\sigma_*>0$ are deterministic (they may depend on $n$), $S_0=\operatorname{supp}\beta^*$,
$s_0=|S_0|\le s$ (A2). $\zeta_j=(x_j-Ex_j)/\operatorname{sd}(x_j)$. $C=I-\mathbf1\mathbf1^\top/n$,
$\hat s_j^2=\|Cx^r_j\|^2/(n-1)$, $D_x=\operatorname{diag}(\hat s_j)$; on $\{p_{\rm ret}=p\}$: $X=CX^rD_x^{-1}$,
$\theta^*=D_x\beta^*$, $G_T=X_T^\top X_T$. $\mu=CX^r\beta^*$. $c_1=1/576$, $c_2=10^{-5}$,
$\mathcal E_1$, $\mathcal E_2(q)$, $\mathcal E_{\rm des}(q)=\mathcal E_1\cap\mathcal E_2(q)$, $q'=\min(q,p)$ and $g_0=c_\psi/8$ are
those of L-DES §3.

**The signal variable.** $u:=x^\top\beta^*$, $u_i:=x_i^\top\beta^*$, $\bar u:=n^{-1}\sum_iu_i$, and
$$v_*^2:=\operatorname{Var}(x^\top\beta^*)\in[0,\infty)\quad(\text{finite: a finite sum of square-integrable terms}).$$
Since $\mu=CX^r\beta^*=(u_i-\bar u)_{i\le n}$,
$$\|\mu\|^2=\sum_{i=1}^n(u_i-\bar u)^2.\tag{1.1}$$
This identity holds on every data set (a column that is constant in the sample contributes $0$ to both sides).

**The new design event.**
$$\mathcal E_0:=\Big\{\sum_{i=1}^n(u_i-\bar u)^2\le2(n-1)\,v_*^2\Big\}.$$
It says that the sample variance of the signal is at most twice its population variance. It is a function of
$x_1,\dots,x_n$ only ($\beta^*$ is deterministic), a closed condition on a continuous function of $X^r$, hence
$\sigma(X^r)$-measurable. Put
$$\mathcal E^+_{\rm des}(q):=\mathcal E_{\rm des}(q)\cap\mathcal E_0=\mathcal E_1\cap\mathcal E_2(q)\cap\mathcal E_0 .$$

## 2. Part A — the bridge for the density route (L-DES(iv)′)

### 2.1 Statement

**Lemma BR (L-DES(iv)′).** In the setting of §1, let $q\ge1$ be an integer with $s_0\le q'=\min(q,p)$.

- **(P0)** If A4 holds at this $n$ on supports of size at most $q'$ (constant $L$), then
  $P(\mathcal E_0^c)\le e^{-c_1n/L^4}$.
- **(P)** If, in addition, $q'\log(ep/q')\le c_2n/L^4$, then
  $$P\big(\mathcal E^+_{\rm des}(q)^c\big)\le(4p+1)\,e^{-c_1n/L^4}+e^{-c_2n/L^4}\le5p\,e^{-c_2n/L^4}.$$
  So the probability bound of L-DES (P) holds for $\mathcal E^+_{\rm des}(q)$ with the same right-hand side.
- **(E)** Under the new A6, on $\mathcal E_0$:
  $$\|\mu\|^2\le2(n-1)\bar\kappa\,\sigma_*^2\le n\,M_E\,\sigma_*^2,\qquad M_E:=2\bar\kappa .$$
- **(C)** Under the new A6 and A5 through $q'$ at this $n$, on $\mathcal E^+_{\rm des}(q)$:
  $$\|\theta^*\|^2\le\frac{\|\mu\|^2}{g_0}\le n\,M_C\,\sigma_*^2,\qquad M_C:=\frac{M_E}{g_0}=\frac{16\bar\kappa}{c_\psi}.$$

(E) and (C) are (E; $M_E$) and (C; $M_C$) in units of $\sigma_*^2$. After L-SCALE with $(a,\sigma)=(\alpha^*,\sigma_*)$ they
are [DIST]'s (E; $M_E$) and (C; $M_C$) for the unit-noise problem (§2.3 (2)). A2 enters only through the hypothesis
$s_0\le q'$ (§2.3 (1)); the constants $M_E$, $M_C$ do not depend on $s$.

### 2.2 Proof

**(P0).** If $v_*^2=0$, then $u=Eu$ almost surely, every $u_i=Eu$ almost surely, and the left side of $\mathcal E_0$ is
$0$ almost surely; so $P(\mathcal E_0^c)=0$. Let $v_*^2>0$. Put $w:=(\beta^*_j\operatorname{sd}(x_j))_{j\le p}$. It is
supported on $S_0$, a set of $s_0\le q'$ predictors, and
$$w^\top\zeta=\sum_{j\in S_0}\beta^*_j(x_j-Ex_j)=u-Eu,\qquad\operatorname{Var}(w^\top\zeta)=v_*^2 .$$
A4 at this $n$ (on supports of size at most $q'$) gives $E\exp\{t(u-Eu)\}\le\exp(L^2t^2v_*^2/2)$ for every real $t$.
Put $Z:=(u-Eu)/v_*$ and $Z_i:=(u_i-Eu)/v_*$. Then $EZ^2=1$ and, with $t=\lambda/v_*$,
$$E\exp(\lambda Z)\le\exp(L^2\lambda^2/2)\qquad\text{for every }\lambda\in\mathbb R .$$
This is the hypothesis of Lemma B1.1 (`B1.md:37–44`, a checked source item) with $K=L$. That lemma gives $L\ge1$ and
$E\exp\{\lambda(Z^2-1)\}\le\exp(16\lambda^2L^4)$ for $0\le\lambda\le1/(4L^2)$. Let $W:=n^{-1}\sum_iZ_i^2$ and
$\bar Z:=n^{-1}\sum_iZ_i$. The $Z_i$ are i.i.d. copies of $Z$. Take $\lambda:=1/(96L^4)$, which is at most $1/(4L^2)$
because $L\ge1$. By Markov's inequality and independence (this is tail bound (2) in the proof of B1(a), `B1.md:52–54`,
for the variable $Z$),
$$P(W\ge\tfrac43)=P\Big(\sum_i(Z_i^2-1)\ge\frac n3\Big)\le e^{-\lambda n/3}\big(Ee^{\lambda(Z^2-1)}\big)^n\le\exp\Big(-\frac{\lambda n}3+16n\lambda^2L^4\Big)=\exp\Big(-\frac n{576L^4}\Big),$$
since $-\lambda/3+16\lambda^2L^4=-\frac1{288L^4}+\frac{16}{9216L^4}=-\frac1{288L^4}+\frac1{576L^4}=-\frac1{576L^4}$.
On $\{W<\tfrac43\}$, because $u_i-\bar u=v_*(Z_i-\bar Z)$,
$$\sum_i(u_i-\bar u)^2=v_*^2\sum_i(Z_i-\bar Z)^2=v_*^2\,n\,(W-\bar Z^2)\le v_*^2\,nW<\tfrac43\,n\,v_*^2\le2(n-1)\,v_*^2,$$
the last step being $4n\le6n-6$, i.e. $n\ge3$. So $\mathcal E_0^c\subseteq\{W\ge\tfrac43\}$ and
$P(\mathcal E_0^c)\le e^{-n/(576L^4)}=e^{-c_1n/L^4}$. Only the upper tail is needed, which is why the bound has the
factor $1$ and not the factor $4$ of B1(a). ∎

**(P).** L-DES (P) gives $P(\mathcal E_1^c)\le4p\,e^{-c_1n/L^4}$ and $P(\mathcal E_2(q)^c)\le e^{-c_2n/L^4}$ (B1(a),
B2-core; their hypotheses are those of (P0) and (P): single predictors are supports of size $1\le q'$). With (P0) and the
union bound, $P(\mathcal E^+_{\rm des}(q)^c)\le(4p+1)e^{-c_1n/L^4}+e^{-c_2n/L^4}$. Since $c_2<c_1$, this is at most
$(4p+2)e^{-c_2n/L^4}$, and $4p+2\le5p$ because $p\ge2$. ∎

**(E).** By (1.1), on $\mathcal E_0$, $\|\mu\|^2\le2(n-1)v_*^2$. The new A6 is $v_*^2\le\bar\kappa\sigma_*^2$. So
$\|\mu\|^2\le2(n-1)\bar\kappa\sigma_*^2\le n\cdot2\bar\kappa\cdot\sigma_*^2$. ∎

**(C).** If $s_0=0$ then $\theta^*=0$ and there is nothing to prove. Let $s_0\ge1$. On $\mathcal E_1$, every
$\hat s_j>0$, so $p_{\rm ret}=p$ and $\theta^*=D_x\beta^*$ is supported on $S_0$ (L-DES(i)). Then
$$\mu=CX^r\beta^*=\sum_{j\in S_0}(\hat s_j\beta^*_j)\,\frac{Cx^r_j}{\hat s_j}=X_{S_0}\theta^*_{S_0},\qquad
\|\mu\|^2=\theta^{*\top}_{S_0}G_{S_0}\theta^*_{S_0}\ge\lambda_{\min}(G_{S_0})\,\|\theta^*\|^2 .$$
$S_0$ is a set with $1\le|S_0|\le q'$. On $\mathcal E_{\rm des}(q)$, under A5 through $q'$ at this $n$, L-DES(iii)
(B2(a), `B2.md:24`, proof l.45–52) gives $\lambda_{\min}(G_{S_0})\ge g_0=c_\psi/8>0$. Hence
$\|\theta^*\|^2\le\|\mu\|^2/g_0$, and by (E) (we are also on $\mathcal E_0$),
$\|\theta^*\|^2\le n\,(M_E/g_0)\,\sigma_*^2=n\,(16\bar\kappa/c_\psi)\,\sigma_*^2$. ∎

### 2.3 Remarks for consumers

1. **The hypothesis $s_0\le q'$ holds on both windows.** $s_0\le p$ because $S_0\subseteq[p]$. For $q=q_n(M)$ with
   $M\ge1$ and $n\ge3$: $C_qM\log n\ge C_q=2(s(A+2)+4)/\log2>s\ge s_0$, so $s_0\le\lceil C_qM\log n\rceil$ and
   $s_0\le q_n(M)=q'$. In the paper's form of A4 this is the statement that $S_0$ is a sparse set at the window
   $c=C_qM+1$ already used by L-DES (L-DES §2, "From the paper's window to $q'$"). No new window and no new onset
   $n_c$ is introduced.
2. **Scale and location.** $\mathcal E_0$ is unchanged if $\beta^*$ and $\sigma_*$ are both divided by $\sigma>0$, and it
   does not involve $\alpha^*$ or $y$. The ratio $\operatorname{Var}(x^\top\beta^*)/\sigma_*^2$ is unchanged too. So the
   unit-noise problem of L-SCALE ($\tilde\beta=\beta^*/\sigma_*$, $\tilde\sigma=1$) satisfies the new A6 with the same
   $\bar\kappa$, has the same event $\mathcal E_0$, and (E), (C) read $\|\tilde\mu\|^2\le nM_E$,
   $\|\tilde\theta^*\|^2\le nM_C$ there.
3. **Design-only event.** $\mathcal E^+_{\rm des}(q)$ is $\sigma(x_1,\dots,x_n)$-measurable, like $\mathcal E_{\rm des}(q)$
   (L-DES §5, T-5). Consumers condition on it before the noise enters.
4. **What (C) now says.** The old bound was $\|\theta^*\|^2\le2s\bar b^2\sigma_*^2$, with no factor $n$. The new bound is
   of order $n$, and this cannot be improved under the new A6 and A5. Example: two centred, unit-variance, jointly
   Gaussian predictors with correlation $1-c_\psi/n$ (so A4 holds with $L=1$, and A5 holds), raw coefficients $(K,-K)$
   and a fixed $\sigma_*>0$. Then $\operatorname{Var}(x^\top\beta^*)=2K^2c_\psi/n$, so $K^2=n\bar\kappa\sigma_*^2/(2c_\psi)$ is allowed,
   and on $\mathcal E_1$, $\|\theta^*\|^2=K^2(\hat s_1^2+\hat s_2^2)\ge K^2$. So no $n$-independent bound on the
   coefficient cost, and no $n$-independent cap on a single $b_j$, follows from the new A6 and A5 (A5 on $S_0$ gives
   only $\sum_jb_j^2\le n\bar\kappa/c_\psi$). The interface (C; $M'$) of [DIST] is the order-$n$ form
   $\|\theta^*\|^2\le nM'$ ([DIST]:56), which is all that Lemma X and DIST-1 use (audit, Q1). No per-coordinate bound on
   $b_j$ holds on the density route, and none is used there.
5. **(L$_0$).** As in B1(c), $L_{S_0}\le(\|\mu\|^2+\|\theta^*\|^2)/n\le(M_E+M_C)\sigma_*^2$ on $\mathcal E^+_{\rm des}(q)$
   (the variational formula of `B1.md:71–79` is an identity). So (L$_0$; $M_E+M_C$) holds with the new constants.
6. **The sharper floor.** B2(a) gives $\lambda_{\min}(G_{S_0})\ge c_\psi/4$, hence also $\|\theta^*\|^2\le n(8\bar\kappa/c_\psi)\sigma_*^2$.
   The interface keeps $g_0=c_\psi/8$ (L-DES §5, "Sharper floor"), so $M_C=16\bar\kappa/c_\psi$ is the value used.

## 3. Part B — the selection route: reduction to the old A6

**Lemma BS.** Assume A2 with $s_0\ge1$, positive finite variances, and A7′(a) (only its case $J=\emptyset$:
$\lambda_{\min}\{\operatorname{Corr}(x_{S_0})\}\ge\varphi^2$). If the new A6 holds with $\bar\kappa$, then
$$\sum_{j\in S_0}b_j^2\le\frac{\bar\kappa}{\varphi^2},\qquad\text{hence}\qquad b_j\le\bar b_\kappa:=\frac{\sqrt{\bar\kappa}}{\varphi}\ \text{ for every }j\le p,$$
i.e. the old A6 holds with $\bar b=\bar b_\kappa$. Conversely (no floor needed), the old A6 with $\bar b$ and A2 imply
the new A6 with $\bar\kappa=s^2\bar b^2$.

*Proof.* With $w=(\beta^*_j\operatorname{sd}(x_j))_{j\in S_0}$,
$$\operatorname{Var}(x^\top\beta^*)=\operatorname{Var}\Big(\sum_{j\in S_0}w_j\zeta_j\Big)=w^\top\operatorname{Corr}(x_{S_0})\,w\ge\varphi^2\|w\|^2=\varphi^2\sigma_*^2\sum_{j\in S_0}b_j^2 .$$
So $\varphi^2\sigma_*^2\sum_{j\in S_0}b_j^2\le\bar\kappa\sigma_*^2$. Each $b_j^2$ is at most the sum, and $b_j=0$ off
$S_0$. Conversely, $\operatorname{sd}(x^\top\beta^*)\le\sum_{j\in S_0}|\beta^*_j|\operatorname{sd}(x_j)=\sigma_*\sum_{j\in S_0}b_j\le s\bar b\sigma_*$
(Minkowski). ∎

**Consequence for the selection proofs.** Thm S(a), (b), Cor S1 and Cor M1(ii) assume A7′(a). So wherever their proofs
invoke A6, the old statement $b_j\le\bar b$ is available with $\bar b=\bar b_\kappa$. L-FLOOR(ii) then holds on
$\mathcal A_n=\mathcal E_1\cap\mathcal E_2(q_n)$, as before, with
$$M_E^{\rm sel}:=2s^2\bar b_\kappa^2=\frac{2s^2\bar\kappa}{\varphi^2},$$
and no step of the selection route changes. The event $\mathcal E_0$ is not used there. (The bridge of Part A would
also work for selection and would give $M_E=2\bar\kappa$ at the price of adding $\mathcal E_0$ to $\mathcal A_n$; that
is not done, to keep the selection proofs unchanged.)

## 4. Constants: what changes and what does not

| Constant | Old (LOCK ≤ v1.0.3) | New (LOCK v1.1) | Depends on |
|---|---|---|---|
| $M_E$, density route | $2s^2\bar b^2$ | $2\bar\kappa$ | $\bar\kappa$ |
| $M_C$, density route | $2s\bar b^2$ | $16\bar\kappa/c_\psi$ | $\bar\kappa,c_\psi$ |
| $B=M_E+M_C$ ([DIST]:56; `X.md:23`) | $2s(s+1)\bar b^2$ | $2\bar\kappa(1+8/c_\psi)$ | $\bar\kappa,c_\psi$ |
| $\Lambda=\max\{32C_x,8C_P,8B/\sigma^2,48/\log2\}$ (`X.md:35`), at $\sigma^2=1$ | formula in $B$ | same formula, new $B$ | $A,\bar\kappa,c_\psi$ |
| $C_5=2\cdot4^{s+1}e^{3B/(2\sigma^2)}(8A+4)^{s/2}$, $M_{0\star}\le16+4(1+s)(A+1)+3B/2$ (`X.md:37–40`) | formula in $B$ | same formula, new $B$ | $s,A,\bar\kappa,c_\psi$ |
| Lemma X internal $\bar b_X:=0.04(M_E+\sigma^2)$, $C_\beta^X$, $C_v$, $C_X$ (`X.md:35–36`), conditions (e), (f), (g) of $n_0$ (`X.md:57–59`) | formulas in $M_E$, $B$ | same formulas | $s,A,\bar\kappa,c_\psi$ |
| master constants $C_\star$, $C'_\star$, $M_{0\star}$, $n_{0\star}$ of `D/PROOF.md` §3.3; $c_\star=\tfrac12$ | functions of $(s,A,\bar b,c_\psi)$ | the same functions of $(s,A,M_E,M_C,c_D)$, now of $(s,A,\bar\kappa,c_\psi)$ | — |
| $c_H=1/(4C_\star^2)$, $M_0=\max\{1,C_\star^2M_{0\star}\}$ | depend on $(s,A,L,c_\psi,\bar b)$ | depend on $(s,A,L,c_\psi,\bar\kappa)$ | — |
| $n_0^{\rm A}$, $n_0(M)=\max\{n_0^{\rm A},n_{C_qM+1},n_M\}$ | $(s,A,L,c_\psi,\bar b)$; $M$; onsets | $(s,A,L,c_\psi,\bar\kappa)$; $M$; the same onsets | — |
| design-failure bound on the density route | $P(\mathcal E_{\rm des}^c)\le5p\,e^{-c_2n/L^4}$ | $P(\mathcal E^{+c}_{\rm des})\le5p\,e^{-c_2n/L^4}$ (same); $n_B(s,A,L)$ and the function $n_R(A,L,c)$ are unchanged; $n_R$ is used at the new $c_H$, so the value $n_R(A,L,c_H)$ may change | bound and $n_B$: $s,A,L$; $n_R(A,L,c_H)$: $A,L,c_H$ |
| $M_E$, selection route ($\kappa=(M_E,\varphi_0,g_0,c)$ of `S/PROOF.md` Step 1) | $2s^2\bar b^2$ | $2s^2\bar\kappa/\varphi^2$ | $s,\bar\kappa,\varphi$ |
| $K_\varepsilon$, $n'_\varepsilon$ (Thm S note 5; `S/PROOF.md` Step 4) | $(\varepsilon,s,A,L,c_\psi,\bar b,\varphi,C_\beta)$ | $(\varepsilon,s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$ | — |
| $C^\circ$, $n''$ (Thm S note 7; `S/PROOF.md` Step 6; no $\varepsilon$) | $C^\circ$: $(s,A,\bar b,\varphi,c_\psi,C_\beta)$; $n''$: also $L$ | $C^\circ$: $(s,A,\bar\kappa,\varphi,c_\psi,C_\beta)$; $n''$: also $L$ | — |
| $c_0(s,A)$, $C_*$, $C_{\rm sel}(s,A)=4\sqrt{c_0}$; $C_q$, $j_0$, $m^\sharp_n$; $\varphi_0$, $g_0$, $c_D$, $c=C_\beta^2/16$; $c_1$, $c_2$, $n_B$ | — | **unchanged** ($\bar b$ never entered them) | — |
| A7′(b), $b_{\min}$, $J_n$, $n_\beta$ | — | **unchanged** (they use the per-coordinate $b_j$, which is still defined in [LS] §0) | — |

Thm M does not use A6. Cor M1 applies Part A (for (i)) and Part B (for (ii)) to the candidate problem
$(x_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$, whose A6 now reads
$\operatorname{Var}(x_{\mathcal C}^\top\beta^{\mathcal C})\le\bar\kappa\,\sigma_{\mathcal C}^2$.
