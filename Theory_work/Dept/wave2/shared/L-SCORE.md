# L-SCORE@1.0 — the coded score and the conditional posterior (owner: Lead-S)

**Status, as consumed by Thm S: PROMISING until the council N7-R2 PASS and the Manager's approval are recorded in the final status line of `Dept/wave2/S/PROOF.md` §8, DEFINITIVE thereafter.** Check record: Sol line check at `5da5aea7` VERIFIED (`Dept/wave2/S/LINECHECK_SOL.md`); the edits made at `b1527ade` are VERIFIED in the OPUS-1 Sol delta check, item C03 (`Dept/wave2/S/LINECHECK_SOL_DELTA.md`); selection proof council R1 PASS on `b1527ade`; statement and proof unchanged since `b1527ade`. (Algebra written in full; sources checked as listed.) Base: LOCK v1.0.1 (f47c99eb). Interface:
`Theory_work/Dept/wave1_plan/MASTER_PROOF_PLAN.md` §1 row L-SCORE (frozen). Consumers: Thm S, Thm D, Thm M.
Paths relative to `Theory_work/`. Aliases: [W3P] = `Wave3/W3-POST/STATEMENT.md` @ 48d0db53bdb1adaa (§0, l.16–30;
`INFRA/registry/claims.tsv:344`); [P1], [P3] = the locked T01/T02 and T03 proofs
(`Old_Projects/New_BVS_Headquarters/branch_snapshots/main@c4ef0dc/Docs/Theory/proofs/…`), labels `lem:spec`, `lem:det`,
`lem:smoother`. The LF-normalised file shas are 585fe943e7766bf0 ([P1]) and bbc0bc0a346a5147 ([P3]); registry row 483,
SOP:TH09-T01T03@1.0.0, records PROVED-LOCKED, SAME-FAMILY-ONLY for the original T01–T03; the spans used here have the
W3-T03ACC checks recorded in `Dept/wave1_plan/RECONCILIATION.md` T2–T3. B2 = `Wave3/W3-DIST/work/E_bridges/B2.md` @ 5c1328b5bad99922 (`claims.tsv:502`, PROVED-CHECKED).

## Setting (the method as coded; [W3P] §0)
Data $(X^r,y^r)$, $n\ge3$, $p_{\rm ret}\ge2$ retained (non-constant) columns, $y^r$ non-constant. $C=I-\mathbf1\mathbf1^\top/n$,
$X=CX^rD_x^{-1}$ (retained columns, $\|x_j\|^2=n-1$), $s_y^2=\|Cy^r\|^2/(n-1)$, $y=Cy^r/s_y$ (the standardised response; $Y_c:=Cy^r=s_yy$
on the original scale). $\Omega=\{S\subseteq[p_{\rm ret}]:|S|\le K\}$, $K=\min(p_{\rm ret},\lfloor n/2\rfloor)$. $G_S=X_S^\top X_S$,
$H_S=(n+1)G_S+I$, $D_S=\det H_S/\det(G_S+I)$ ($D_\emptyset=1$), $z_S=X_S^\top y$, $Q_S=y^\top y-nz_S^\top H_S^{-1}z_S$,
$\nu=a_0+n/2$, $a_0=b_0=0.01$, $\varpi(S)=w(|S|)/W_K$ with $w(k)=\tfrac12/\binom{2p_{\rm ret}-1}k$.

## Statement
**(1) Score (tier 1).**
(a) $\pi(S\mid y)\propto\varpi(S)\,D_S^{-1/2}(2b_0+Q_S)^{-\nu}$ on $\Omega$.
(b) $1\le D_S\le(n+1)^{|S|}$.
(c) $S\subseteq S'\Rightarrow Q_{S'}\le Q_S$.
(d) For $j\notin S$, with $\lambda:=\lambda_{\min}(G_{S\cup\{j\}})$: $D_{S\cup\{j\}}/D_S\ge((n+1)\lambda+1)/(\lambda+1)$.
(e) *(Invariance.)* $\pi(\cdot\mid y)$ depends on the data only through $(X,y)$. In particular it is unchanged by
$y^r\mapsto(y^r-a\mathbf1)/\sigma$ for deterministic $a\in\mathbb R$, $\sigma>0$, and by replacing the raw design $X^r$ by any
raw design with the same standardised retained matrix $X$ (e.g. by $X$ itself).

**(2) Conditional posterior (tier 2, axiom G1).** (a) $\pi$ is the exact model marginal of the working model
$y\mid S,\beta_S,\sigma^2\sim N_n(X_S\beta_S,\sigma^2I_n)$, $\beta_S\mid S,\sigma^2\sim N(0,n\sigma^2(G_S+I)^{-1})$, $\sigma^2\sim\mathrm{IG}(a_0,b_0)$,
$S\sim\varpi$. (b) Given $S$: $\beta_S\mid\sigma^2,S,y\sim N(nH_S^{-1}z_S,\ n\sigma^2H_S^{-1})$ and $\sigma^2\mid S,y\sim\mathrm{IG}(a_0+n/2,\ b_0+Q_S/2)$.
(c) On the response scale, $\theta_S:=s_y\beta_S$, $v:=s_y^2\sigma^2$: $\theta_S\mid v,S\sim N(nH_S^{-1}X_S^\top Y_c,\ nvH_S^{-1})$ and
$v\mid S\sim\mathrm{IG}(a_0+n/2,\ b_0s_y^2+Q^c_S/2)$ with $Q^c_S=s_y^2Q_S$. The shape $a_0+n/2$ is the code's (`Scripts/SMC_BVS/core/cpp/v3_score.h`,
quoted in [W3P] §0); it is **not** the shape $a_0+(n-1)/2$ of the $(n-1)$-dimensional contrast likelihood. This difference is
recorded and kept: the target is the method as coded.

## Proof
(2)(a),(b). Standard normal–inverse-gamma conjugacy. With $V:=n(G_S+I)^{-1}$ the prior precision of $\beta_S/\sigma$ is
$V^{-1}=(G_S+I)/n$, so the posterior precision is $G_S+(G_S+I)/n=H_S/n$: mean $(H_S/n)^{-1}X_S^\top y=nH_S^{-1}z_S$, covariance
$n\sigma^2H_S^{-1}$. Completing the square, the residual quadratic form is $y^\top y-z_S^\top(H_S/n)^{-1}z_S=Q_S$, so
$\sigma^2\mid S,y\sim\mathrm{IG}(a_0+n/2,b_0+Q_S/2)$. Marginalising, $p(y\mid S)\propto\det(I_n+nX_S(G_S+I)^{-1}X_S^\top)^{-1/2}(b_0+Q_S/2)^{-\nu}$,
and by Sylvester's identity $\det(I_n+nX_S(G_S+I)^{-1}X_S^\top)=\det(I+n(G_S+I)^{-1}G_S)=\det((G_S+I)^{-1}H_S)=D_S$. With the
prior $\varpi$ this is (1)(a) (the constant $2^{\nu}$ cancels). (c): the map $(\beta_S,\sigma^2)\mapsto(s_y\beta_S,s_y^2\sigma^2)$, with
$X_S^\top Y_c=s_yz_S$; an IG$(a,b)$ variable times $s_y^2$ is IG$(a,s_y^2b)$. *(Working model and marginal score: [W3P] l.21–29. The conditional NIG laws and the response-scale transformation are derived above.)*

(1)(b). $G_S=Q\Lambda Q^\top$ with eigenvalues $\lambda_l\ge0$ gives $D_S=\prod_{l}\phi(\lambda_l)$, $\phi(\lambda)=((n+1)\lambda+1)/(\lambda+1)$
(B2 proof of (b), `B2.md:54-58`); $\phi$ is increasing from $\phi(0)=1$ to $\sup\phi=n+1$, so $1\le D_S\le(n+1)^{|S|}$ ([P1]
`lem:spec`(e), [P3] `lem:det`).
(1)(c). $Q_S=y^\top(I-M_S)y$ with the ridge smoother $M_S=nX_SH_S^{-1}X_S^\top$, and $t_S:=y^\top M_Sy$ is nondecreasing in $S$
([P3] `lem:smoother`(d)); hence $Q_{S'}\le Q_S$.
(1)(d). B2 (B2.1) (`B2.md:59-65`): Cauchy interlacing gives $D_{S\cup\{j\}}/D_S\ge\phi(\lambda_{\min}(G_{S\cup\{j\}}))$.
(1)(e). $X$ and $y$ are the only data entering (1)(a); $C(y^r-a\mathbf1)/\sigma=Cy^r/\sigma$ and $s_{(y^r-a\mathbf 1)/\sigma}=s_y/\sigma$, so $y$ is
unchanged; $\varpi$ and $K$ depend only on $n$ and $p_{\rm ret}$. If $X^r$ is replaced by $X$ (centred, $\|x_j\|^2=n-1$), then $CX=X$
and the sample sd's are $1$, so the standardised matrix is again $X$. ∎

*Lean.* (1)(b)–(e): tier 1 (spectral theorem, Cauchy interlacing, Sylvester). (2): tier 2 (Gaussian/IG integrals, axiom G1).
