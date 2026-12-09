# N1 Independent Route Proposal: Shortest Rigorous Proof of Theorem 1 & Corollary 2(i)

**Agent:** N1 (Team T1) · **Scope:** Frozen Theorem 1 + Corollary 2(i) + signed Notes 3, 5, 8 (`Theory_work/Dept/t1/THM1.md` Parts A–B).  
**Core thesis:** The present proof chain spans ~31 paper pages (excluding commentary Props S & C) because it routes Theorem 1 through a general-purpose fixed-design interface (`Prop B-contract` / `DIST-1`), a distribution-free VC transfer lemma (`lem:B-aux-transfer`), a duplicate assembly (`A0f_proof_D.tex` + `A1_thm1.tex`), and three separate design events ($\mathcal E_1,\mathcal E_0,\mathcal E_2$). A direct blank-page proof exploiting **three mathematical collapses**—(i) using a single two-sided sparse covariance event $\mathcal E_{\rm des}(q_n)$ to replace $\mathcal E_1$, $\mathcal E_0$, $\mathcal E_2$ **and** the entire VC transfer lemma, (ii) replacing Lemma V(a) / general-$c$ ridge forms in $\mathcal M_2$ with the 2-line bound $\mathsf Q_{S_0}-\mathsf Q_{S_0\cup J}\le \|P_{S_0\cup J}e\|^2+B_*$, and (iii) collapsing all four assembly layers into one conditioning step—reduces the entire proof (self-contained, with Cor 2(i) and Notes 3, 5, 8) to **~4.3 paper pages** (~3.7 pp if citing shared §A.1 deterministic primitives).

---

## 1. Where the Length of the Present Proof Sits

Page estimates use the JRSS-B appendix density (~58 `.tex` lines/page). Items cited by Thm 2–5 or Cors 2G/3 are marked **SHARED**.

| Link of the chain | Location (`Manuscript/jrssb_draft/appendix/`) | Approx. length | Essential? |
|---|---|---|---|
| Thm 1 re-assembly (conventions, inputs, constants, `A1:lem:dep/support/joint`, Steps 0–5) | `A1_thm1.tex:1–377` | ~377 lines (~6.5 pp) | **No** (mostly duplicates `A0f_proof_D` and re-wraps `Prop B-contract`) |
| Complements (Notes 3, 5, 8) & Cor 2(i) | `A1_thm1.tex:378–455` (`lem:B-red` in `A0h_proof_M:486–536`) | ~78 + 50 lines (~2.2 pp) | **Yes** (~0.5 pp needed; Cor 2(i) duplicates `A0h_proof_M:538–545`) |
| Commentary Props S & C (slack $\Omega(M)$, A5 necessary) | `A1_thm1.tex:456–680` | ~225 lines (~4.0 pp) | **Commentary** (not part of signed statement) |
| Duplicate density-only assembly (`thm:th-dist`, `lem:B-D-exc`, `prop:B-D-explicit`) | `A0a_setting:75–87`, `A0f_proof_D:1–216` | ~230 lines (~4.0 pp) | **No** (superseded by Thm 1; only `A0h_proof_M` cites `thm:th-dist`) |
| Contraction wrapper (`prop:B-contract` statement & proof, measurability, 2nd scale reduction) | `A0d_cited:123–158`, `A0i_cited_proofs:732–813` | ~118 lines (~2.0 pp) | **No** (Thm-1-only modular wrapper) |
| VC sample-to-population transfer (`lem:B-aux-transfer`) | `A0i_cited_proofs:684–730` | ~47 lines (~0.8 pp) | **No** (Thm-1-only; replaced by $\mathcal E_{\rm des}(q_n)$!) |
| Fixed-design core (`lem:B-aux-core`, Lemma X) | `A0i_cited_proofs:408–682` | ~275 lines (~4.6 pp) | **Partly** (core ~1.6 pp essential; Step 1/Lemma V(a) & (ND)/Jensen are detours) |
| Design concentration (`lem:B-aux-subg`, `prop:B-conc`, `lem:B-des` wrapper) | `A0d_cited:75–121`, `A0e_design:1–88`, `A0i_cited_proofs:18–47, 203–400` | ~360 lines (~6.0 pp) | **Partly / SHARED** (one ~0.75 pp two-sided event replaces $\mathcal E_1,\mathcal E_0,\mathcal E_2$ & wrapper) |
| Algebraic/analytic tools (`lem:B-score/scale/hell/window`, `lem:B-aux-det/chi/prior/tail/ridge/mix`) | `A0c_tools:48–315`, `A0i_cited_proofs:49–188` | ~408 lines (~6.8 pp) | **Partly / SHARED** (~0.8 pp needed; `ridge`, `det`(b), duplicate prior lemmas cut) |
| Notation tables (4 tables, ~40% interface symbols) | `A0b_notation:1–177` | ~177 lines (~3.0 pp) | **SHARED** (can drop ~25 Thm-1 interface symbols) |

**Current total touched by Thm 1 + Cor 2(i) (excluding commentary Props S & C and notation tables):** ~1,840 `.tex` lines ≈ **~31 pp** (~15 pp Thm-1-exclusive, ~16 pp in shared §A.1).

---

## 2. Proposed Blank-Page Proof Architecture

Fix constants $(s,A,L,c_\psi,\bar\kappa)$ with $a_0=b_0=0.01$. Let $C_q:=2\{s(A+2)+4\}/\log 2$, $q_n:=q_n(M):=\min\{p,\lceil C_q M\log n\rceil\}$, $g_0:=c_\psi/8$, $c_D:=g_0/(1+g_0)$, and $B_*:=2\bar\kappa(1+8/c_\psi)$. All constants in Steps 3–5 ($C_1',\dots,C_8, C_X, C_\star, c_H, M_0, C_1$) depend **only on $(s,A,c_\psi,\bar\kappa)$**; $L$ enters only $n_B, n_R$ inside $n_0^{\rm A}$.

### Step 0: Scale reduction to $\alpha^*=0, \sigma_*=1$
- **Event / Operation:** Deterministic affine map $\tilde y^{\rm r}:=(y^{\rm r}-\alpha^*\mathbf 1)/\sigma_*$ (uses **A1**: $\sigma_*>0$, independent normal noise).
- **Key identity:** Standardised response $y = P^\perp_{\mathbf 1} y^{\rm r}/s_y$ and retained design $X$ are invariant, so the standardised posterior $(S,\theta_S,v)$ is unchanged; on original units $(\beta,\sigma^2)\mapsto(\sigma_*\beta,\sigma_*^2\sigma^2)$ and $\hat\alpha\mapsto\alpha^*+\sigma_*\hat\alpha$. Affine invariance of $d_H$ between normals preserves $d_H(f,f^*)$ draw-by-draw; $|S|$, $s_0$, $p_{\rm ret}$, $\{y^{\rm r}\text{ constant}\}$, and A1–A6 (with identical constants and onsets) are preserved.
- **Closure:** WLOG $\alpha^*=0$ and $\sigma_*=1$ throughout. (Inline ~10 lines, or 4 lines citing shared `lem:B-scale`.)

### Step 1: Compact deterministic toolkit (conjugate posterior, interlacing, prior ratios)
On any data set with $p_{\rm ret}\ge 2$ and $\mathsf y:=P^\perp_{\mathbf 1} y^{\rm r}\ne 0$ (response-scale coordinates $\vartheta_S=s_y\theta_S$, $\sigma^2=s_y^2 v$, $\hat b:=b_0 s_y^2$, $\bar a_n:=a_0+n/2$, $\mathsf Q_S:=\mathsf y^\top(I-\mathsf M_S)\mathsf y$, $\mathsf D_S:=\det H_S/\det(G_S+I)$):
- **(T1) Closed-form conjugate posterior** (normal–inverse-gamma conjugacy, completing the square):
  $$\Pi(S\mid D_n)\propto \mathsf q(S):=w(|S|)\mathsf D_S^{-1/2}(2\hat b+\mathsf Q_S)^{-\bar a_n}\quad(S\in\Omega),$$
  $$\sigma^2\mid S,D_n\sim\mathrm{IG}\big(\bar a_n,\hat b+\mathsf Q_S/2\big),\qquad X_S\vartheta_S\mid\sigma^2,S,D_n\sim N_n\big(\mathsf M_S\mathsf y,\sigma^2\mathsf M_S\big).$$
  Furthermore $\mathsf Q_S = \min_{\phi\in\mathbb R^S}\{\|\mathsf y-X_S\phi\|^2+\frac1n(\|X_S\phi\|^2+\|\phi\|^2)\}$, which immediately gives: (a) $\mathsf Q_{S'}\le \mathsf Q_S$ for $S\subseteq S'$, (b) $\mathsf Q_S\ge\|(I-P_S)\mathsf y\|^2$, and (c) $0\preceq \mathsf M_S\preceq P_S$. By **Sylvester's determinant identity** (Horn & Johnson 2013, *Matrix Analysis*, 2nd ed., Thm 1.3.20; checks: finite rectangular $X_S$), $\det(I-\mathsf M_S) = \mathsf D_S^{-1}$.
- **(T2) Determinant interlacing (both sides in 2 lines):** $\mathsf D_S=\prod_{l=1}^{|S|}\upsilon_n(\lambda_l(G_S))$ with $\upsilon_n(\lambda)=\frac{(n+1)\lambda+1}{\lambda+1}\in[1,n+1]$ increasing. By **Cauchy's interlacing theorem** (Horn & Johnson 2013, Thm 4.3.17; checks: Hermitian $G_{S\cup\{j\}}$ and principal submatrix $G_S$), $\lambda'_1\le\lambda_1\le\lambda'_2\le\dots\le\lambda_k\le\lambda'_{k+1}$, giving **both**
  $$\upsilon_n\big(\lambda_{\min}(G_{S\cup\{j\}})\big)\ \le\ \frac{\mathsf D_{S\cup\{j\}}}{\mathsf D_S}\ \le\ n+1\qquad(j\notin S).$$
- **(T3) Prior weight ratios (one 6-line lemma):** From $w(0)=\frac12$ and $w(k+1)/w(k)=(k+1)/(2p-1-k)$ ($0\le k<p$, $p\ge 2$): (a) $w(k)/w(k')\le(2p)^{k'-k}$ ($k\le k'\le p$) and $1/w(k)\le 2(2p)^k$; (b) $\binom{p}{k}w(k)\le\frac23 2^{-k}$ ($k\ge 1$), so $\sum_{k>m}\binom{p}{k}w(k)\le 2^{-m}$ and $\sum_{k=0}^p\binom{p}{k}w(k)\le 2$; (c) $\binom{p-s_0}{j}w(s_0+j)/w(s_0)\le 2(j+1)^{s_0}2^{-j}$ ($0\le s_0\le p$, $0\le j\le p-s_0$).
- **(T4) Conjugate marginal density on $\mathbf 1^\perp$:** For any $c>0$ and $S\subseteq[p]$, integrating $N(0,v(I-\mathsf M_S)^{-1})$ on $\mathbf 1^\perp\cong\mathbb R^{n-1}$ against $v\sim\mathrm{IG}(a_0+\frac12,c)$ (using $\det(I-\mathsf M_S)=\mathsf D_S^{-1}$ and $(a_0+\frac12)+\frac{n-1}{2}=\bar a_n$) shows that
  $$\mathsf m_c(S;u):=\mathsf C_n(c)\mathsf D_S^{-1/2}\big(2c+u^\top(I-\mathsf M_S)u\big)^{-\bar a_n},\qquad \mathsf C_n(c):=\frac{2^{\bar a_n}\Gamma(\bar a_n)c^{a_0+1/2}}{(2\pi)^{(n-1)/2}\Gamma(a_0+1/2)}$$
  is a probability density on $\mathbf 1^\perp$.

### Step 2: Single unified two-sided design event $\mathcal E_{\rm des}(q_n)$ (replaces $\mathcal E_1,\mathcal E_0,\mathcal E_2$ AND VC transfer!)
- **Assumptions entering:** A1 (i.i.d. rows), A2 ($s_0\le s$), A3 ($2\le p\le n^A$), A4 & A5 on sets of size $\le q_n$ (valid for $n\ge n_{C_q M+1}$ since $q_n\le(C_q M+1)\log n$ for $n\ge 3$), A6 ($\operatorname{Var}(x^\top\beta^*)\le\bar\kappa$), and $n\ge \max\{4, n_M, n_B(s,A,L)\}$ (so $M\log n\le\sqrt n$ and $q_n\log(ep/q_n)\le c_2' n/L^4$).
- **Event:** Define the Borel, $X^{\rm r}$-measurable event
  $$\mathcal E_{\rm des}:=\Big\{\tfrac12\big(a^2+\operatorname{Var}(w^\top\zeta)\big)\le \frac1n\sum_{i=1}^n(a+w^\top\zeta_i)^2\le \tfrac32\big(a^2+\operatorname{Var}(w^\top\zeta)\big)\ \ \forall a\in\mathbb R,\ \forall w:|\operatorname{supp}w|\le q_n\Big\}.$$
- **Probability bound ($P(\mathcal E_{\rm des}^c)\le e^{-c_2' n/L^4}$):**
  For each $T\subseteq[p]$ with $|T|=q_n$, let $\check\zeta_i:=(1,\zeta_{i,T}^\top)^\top\in\mathbb R^{1+q_n}$, $\mathsf R_T:=E[\check\zeta_1\check\zeta_1^\top]=\operatorname{diag}\{1,\operatorname{Corr}(x_T)\}$, and $\hat{\mathsf R}_T:=\frac1n\sum_i\check\zeta_i\check\zeta_i^\top$. By **A5** on $T$, $\lambda_{\min}(\operatorname{Corr}(x_T))\ge c_\psi/n>0$, so $\mathsf R_T\succ 0$ is **strictly invertible** (no degenerate directions!). Put $\Delta_T:=\mathsf R_T^{-1/2}\hat{\mathsf R}_T\mathsf R_T^{-1/2}-I_{1+q_n}$; then $\mathcal E_{\rm des}=\bigcap_{|T|=q_n}\{\|\Delta_T\|_{\rm op}\le\frac12\}$.
  1. Take a $\frac14$-net $\mathcal N_T$ of $S^{q_n}\subset\mathbb R^{1+q_n}$; by **Vershynin (2018, *High-Dimensional Probability*, Cor 4.2.13)**, $|\mathcal N_T|\le 9^{1+q_n}$. By the 2-line quadratic-form net bound (**Vershynin 2018, Ex 4.4.3(b)**), $\|\Delta_T\|_{\rm op}\le 2\max_{u\in\mathcal N_T}|u^\top\Delta_T u|$.
  2. For fixed $u\in\mathcal N_T$, set $(a,w_T^\top)^\top:=\mathsf R_T^{-1/2}u$, so $a^2+\operatorname{Var}(w^\top\zeta)=1$, and $h_i:=a+w^\top\zeta_i$ are i.i.d. with $E[h_i^2]=1$. By **A4** on $w$ and the 1-line Gaussian-integral bound $E[e^{\lambda(w^\top\zeta)^2}]=E_g E_\zeta[e^{\sqrt{2\lambda}g w^\top\zeta}]\le(1-2\lambda L^2)^{-1/2}$ at $\lambda=3/(8L^2)$ (cf. **Vershynin 2018, Prop 2.5.2**), $\|w^\top\zeta\|_{\psi_2}\le 2L$, so $\|h_i\|_{\psi_2}\le |a|/\sqrt{\log 2}+2L\le 4L$ (since $L\ge 1$). By **Vershynin (2018, Lem 2.7.6)** and the triangle inequality, $\|h_i^2-1\|_{\psi_1}\le \|h_i\|_{\psi_2}^2+\|1\|_{\psi_1}\le 18L^2$.
  3. By **Bernstein's inequality (Vershynin 2018, Thm 2.8.1; hypotheses: i.i.d., mean-zero $h_i^2-1$, sub-exponential norm $\le 18L^2$)** at $\delta=\frac14$: $P(|u^\top\Delta_T u|>\frac14)\le 2e^{-c_0 n/L^4}$ (absolute $c_0>0$).
  4. Union bound over $\binom{p}{q_n}\le(ep/q_n)^{q_n}$ sets $T$ and $9^{1+q_n}$ net points gives $P(\mathcal E_{\rm des}^c)\le 2(ep/q_n)^{q_n}9^{1+q_n}e^{-c_0 n/L^4}\le e^{-c_2' n/L^4}$ (with $c_2':=c_0/20$) whenever $q_n\log(ep/q_n)\le c_2' n/L^4$, which holds for all $n\ge n_B(s,A,L)$ (since $q_n\le C_q\sqrt n+1$ and $\log(ep/q_n)\le 1+A\log n$).
- **Four deterministic consequences on $\mathcal E_{\rm des}$ (for $n\ge 4$):**
  - **(D1) Scales & retention:** Taking $w=e_j$ ($|\operatorname{supp}w|=1\le q_n$) with $a=-\bar\zeta_j$ (lower) and $a=0$ (upper) gives $\frac12\le d_j^2/\operatorname{Var}(x_j)=\frac{n}{n-1}\frac1n\sum_i(\zeta_{ij}-\bar\zeta_j)^2\le\frac{3n}{2(n-1)}\le 2$. Hence $p_{\rm ret}=p\ge 2$ and $S_0^{\rm ret}=S_0$.
  - **(D2) Gram floor & pointwise Occam factor:** For $1\le|T|\le q_n$ and $u\in\mathbb R^T$, set $w_T=\operatorname{diag}\{\operatorname{sd}(x_j)/d_j\}u$ and $a=-w^\top\bar\zeta$; **A5** and (D1) yield $u^\top G_T u \ge \frac{n}{2}w_T^\top\operatorname{Corr}(x_T)w_T\ge\frac{c_\psi}{2}\|w\|^2\ge\frac{c_\psi}{4}\|u\|^2$, so $\lambda_{\min}(G_T)\ge c_\psi/4\ge g_0$. By (T2), $\mathsf D_{S\cup J}/\mathsf D_S\ge[c_D(n+1)]^{|J|}$ for all disjoint $S,J$ with $|S\cup J|\le q_n$.
  - **(D3) Signal & coefficient energy:** Since $s_0\le\min(p,s)\le q_n$ (**A2**), taking $w_j=\beta^*_j\operatorname{sd}(x_j)$ and $a=0$ with **A6** gives $\|\mu\|^2\le\sum_i(w^\top\zeta_i)^2\le \frac32 n\operatorname{Var}(x^\top\beta^*)\le 2\bar\kappa n$. Taking $T=S_0$ in (D2) (or trivial if $s_0=0$) gives $\|\vartheta^*\|^2\le\|\mu\|^2/g_0\le(16\bar\kappa/c_\psi)n$, so $(\|\mu\|^2+\|\vartheta^*\|^2)/n\le B_*$.
  - **(D4) Population-to-sample transfer (replaces VC `lem:B-aux-transfer`!):** For every $a\in\mathbb R$ and $u\in\mathbb R^p$ with $|\operatorname{supp}u|\le q_n$, write $a+u^\top x = \tilde a + w^\top\zeta$ with $\tilde a:=a+u^\top E[x]$ and $w_j:=\operatorname{sd}(x_j)u_j$ ($\operatorname{supp}w=\operatorname{supp}u$, finite moments by **A4**). Since $E[w^\top\zeta]=0$,
    $$E_x\big[(a+u^\top x)^2\big]=\tilde a^2+\operatorname{Var}(w^\top\zeta)\ \le\ \frac2n\sum_{i=1}^n(\tilde a+w^\top\zeta_i)^2=\frac2n\sum_{i=1}^n(a+u^\top x_i)^2.$$

### Step 3: Conditional noise event $\mathcal G_t$ (fixed $X^{\rm r}\in\mathcal E_{\rm des}$)
Set $t:=M\log n/C_\star^2$ (with $C_\star\ge 1$ fixed in Step 5 from $(A,c_\psi,\bar\kappa)$), $j_t:=\lceil 32t/\log n\rceil$, and $m:=m_n(t):=\min\{K, s_0+\lceil(s_0\log(2p)+\frac{s_0+2}{2}\log(n+1)+3t)/\log 2\rceil\}$. Elementary arithmetic (as in `prop:B-conc`(g)) gives $\min\{p,s_0+m\}\le q_n$ (since $t\le M\log n$), and $\min\{p, 2s_0+j_t\}\le q_n$ (since $C_\star>500$ gives $2s_0+j_t\le 2s+1+M<C_q M\log n$). Condition on $X^{\rm r}\in\mathcal E_{\rm des}$: by **A1**, $\varepsilon\sim N_n(0,I_n)$ is independent of $X^{\rm r}$, $\bar\varepsilon\sim N(0,1/n)$, $\mathsf e=P^\perp_{\mathbf 1}\varepsilon$ has $\|\mathsf e\|^2\sim\chi^2_{n-1}$, and $P_e(\mathcal N)=0$ for $\mathcal N:=\{\mathsf y=0\}$ (an affine line in $\mathbb R^n$, $n\ge 2$). Note $X_S$ has full rank on $\mathcal E_{\rm des}$ for $|S|\le\min(p,m+s_0)\le q_n$, so $P_S=X_S G_S^{-1}X_S^\top$ is continuous in $X^{\rm r}$ on $\mathcal E_{\rm des}$.

Define $\mathcal G_t$ as the Borel event where:
- **(N0)** $\bar\varepsilon^2\le 2t/n$ (Gaussian tail: $\le 2e^{-t}$);
- **(N1)** $|\|\mathsf e\|^2-(n-1)|\le 2\sqrt{(n-1)t}+2t$ (**Laurent & Massart 2000, *Ann. Statist.* 28, Lem 1** on $\chi^2_{n-1}$: $\le 2e^{-t}$);
- **(N2)** $\|P_T\varepsilon\|^2\le (3A+5)|T|\log n+3t$ for all $1\le |T|\le \min(p,m+s_0)$ (**Laurent & Massart 2000, Lem 1** at $x=k(\log p+1)+t$, using $2\sqrt{rx}\le r+x$, union bound over $\sum_k p^k$: $\le e^{-t}$);
- **(N3)** $|\varepsilon^\top(I-\mathsf M_S)\mu|\le\sqrt{2x_{|S|}\mathsf d_S}$ for all $|S|\le s_0+j_t$, where $x_k:=k(\log p+1)+t+1$ and $\mathsf d_S:=\mu^\top(I-\mathsf M_S)\mu$ (Gaussian tail with variance $\|(I-\mathsf M_S)\mu\|^2\le\mathsf d_S$ + union bound: $\le 2e^{-t}$).

Thus $P_e(\mathcal G_t^c)\le 7e^{-t}$. On $\mathcal G_t$ (for $n\ge n_0^{\rm A}$ and $M_{0\star}\log n\le t\le\sqrt n$):
- **(G-a)** $\frac12\le s_y^2\le 3(B_*+1)$, so $\mathsf y\ne 0$ and $b_-\le\hat b\le b_+$ ($b_-:=b_0/2$, $b_+:=3b_0(B_*+1)$);
- **(G-b)** for $S=S_0\cup J$ with $1\le|J|\le\min(m,p-s_0)$, since $\mu\in\operatorname{col}(X_S)$, (T1)(b) gives **exact** $\mathsf Q_S\ge\|(I-P_S)\mathsf e\|^2=\|\mathsf e\|^2-\|P_S\varepsilon\|^2\ge(n-1)(1-\eta_2)$, hence $\bar a_n/\mathsf Q_S\le \mathsf u_{n,t}/2$ with $\mathsf u_{n,t}:=\frac{n+2a_0}{(n-1)(1-\eta_2)}\le 1+\frac{1}{8A+2}$;
- **(G-c)** for $|S|\le s_0+j_t$: $|S|\log n\le 34t$, $\|P_S\varepsilon\|^2\le C_3 t$, $x_{|S|}\le C_4 t$.

### Step 4: Four-way posterior mass bound (given $X^{\rm r}\in\mathcal E_{\rm des}$)
Since $S_0\in\Omega$ ($n\ge 2s$), $\Pi(S\mid D_n)\le\mathsf q(S)/\mathsf q(S_0)$ by (T1). Also $\mathsf Q_{S_0}\le\|\mathsf e\|^2+B_*$ by plugging $\phi=\vartheta^*_{S_0}$ into (T1) and using (D3) (trivially $\mathsf Q_\emptyset=\|\mathsf e\|^2$ if $s_0=0$). Partition $\Omega$ into $\mathcal M_1=\{|S|>m\}$, $\mathcal M_2=\{s_0+j_t<|S|\le m\}$, $\mathcal M_3=\{|S|\le s_0+j_t,\ \mathsf d_S>C_5 t\}$, $\mathcal M_4=\{|S|\le s_0+j_t,\ \mathsf d_S\le C_5 t\}$:
- **$\mathcal M_1$ (huge models; prior tail + conjugate density):** Let $\mathsf f(u):=(2\pi)^{-(n-1)/2}e^{-\|u-\mu\|^2/2}$ be the density of $\mathsf y$ on $\mathbf 1^\perp$ and $\mathsf H_t:=\sum_{S\in\mathcal M_1}w(|S|)\mathsf m_{b_-}(S;\mathsf y)/\mathsf f(\mathsf y)$. By (T4) and (T3)(b), $E_e[\mathsf H_t]\le\sum_{k>m}\binom{p}{k}w(k)\le 2^{-m}$. Put $\mathcal H_1:=\{\mathsf H_t\le e^t 2^{-m}\}$; Markov gives $P_e(\mathcal H_1^c)\le e^{-t}$. On $\mathcal G_t\cap\mathcal H_1$, bounding $\mathsf q(S)$ above via $\hat b\ge b_-$, $\mathsf q(S_0)$ below via $\hat b\le b_+$, $\mathsf D_{S_0}\le(n+1)^{s_0}$, $\mathsf Q_{S_0}\le\|\mathsf e\|^2+B_*$, and using $\mathsf x^{\bar a_n}/\Gamma(\bar a_n)\le\bar a_n e^{\mathsf x}$ (cancelling $e^{-\|\mathsf e\|^2/2}$) with the definition of $m=m_n(t)$ gives $\Pi(\mathcal M_1\mid D_n)\le e^{-t}$.
- **$\mathcal M_2$ (moderately oversized models; streamlined fractional moment — NO Lemma V(a), NO Jensen):**
  1. *Non-superset reduction:* For $S\in\mathcal M_2$, put $S^+:=S\cup S_0=S_0\cup J$ ($j_t<|J|\le\min(m,p-s_0)$). By (T3)(a), (T2), and (T1)(a), $\mathsf q(S)\le(2p)^{s_0}(n+1)^{s_0/2}\mathsf q(S^+)$, with $\le 2^{s_0}$ models $S$ per $S^+$. Hence $\Pi(\mathcal M_2\mid D_n)\le\mathsf A_n\mathsf Y_t$ with $\mathsf A_n:=2^{s_0}(2p)^{s_0}(n+1)^{s_0/2}$ and $\mathsf Y_t:=\sum_{j_t<|J|\le\min(m,p-s_0)}\mathsf q(S_0\cup J)/\mathsf q(S_0)$.
  2. *2-line likelihood ratio:* Because $\mathsf Q_{S_0}\le\|\mathsf e\|^2+B_*$ and $\mathsf Q_{S_0\cup J}\ge\|\mathsf e\|^2-\|P_{S_0\cup J}\varepsilon\|^2$ (exact, since $S_0\subseteq S_0\cup J$),
     $$0\ \le\ \mathsf Q_{S_0}-\mathsf Q_{S_0\cup J}\ \le\ \|P_{S_0\cup J}\varepsilon\|^2+B_*.$$
     On $\mathcal G_t$, by (G-b), $\big(\frac{2\hat b+\mathsf Q_{S_0}}{2\hat b+\mathsf Q_{S_0\cup J}}\big)^{\bar a_n}\le\exp\big\{\frac{\mathsf u_{n,t}}{2}(\|P_{S_0\cup J}\varepsilon\|^2+B_*)\big\}$.
  3. *Fractional moment $\lambda:=\frac{4A+1}{4A+2}$:* Put $\lambda_1:=\lambda\mathsf u_{n,t}\le 1-\frac{1}{8A+4}$. Since $\|P_{S_0\cup J}\varepsilon\|^2\sim\chi^2_r$ ($r\le s_0+|J|$), the standard $\chi^2_r$ MGF $E[e^{\lambda_1\chi^2_r/2}]=(1-\lambda_1)^{-r/2}$ and **pointwise (D2)** $(\mathsf D_{S_0}/\mathsf D_{S_0\cup J})^{\lambda/2}\le[c_D(n+1)]^{-\lambda j/2}$ give
     $$E_e\Big[\mathbf 1_{\mathcal G_t}\Big(\frac{\mathsf q(S_0\cup J)}{\mathsf q(S_0)}\Big)^\lambda\Big]\le\Big(\frac{w(s_0+j)}{w(s_0)}\Big)^\lambda[c_D(n+1)]^{-\lambda j/2}e^{B_*/2}(8A+4)^{(s_0+j)/2}.$$
     Summing over $|J|=j$ via (T3)(c) ($\binom{p-s_0}{j}[w(s_0+j)/w(s_0)]^\lambda\le 2n^{A(1-\lambda)j}(j+1)^{s_0}$) and $A(1-\lambda)-\lambda/2=-\frac14$ gives $E_e[\mathbf 1_{\mathcal G_t}\mathsf Y_t^\lambda]\le 4e^{B_*/2}(8A+4)^{s_0/2}e^{-4t}$ (using $n^{1/8}\ge e^s(8A+4)^{1/2}c_D^{-1/2}$). Put $\mathcal H_2:=\{\mathsf A_n\mathsf Y_t\le e^{-t}\}$; Markov at power $\lambda$ gives $P_e(\mathcal G_t\cap\mathcal H_2^c)\le C_8 e^{-2t}\le e^{-t}$, and on $\mathcal H_2$, $\Pi(\mathcal M_2\mid D_n)\le e^{-t}$.
- **$\mathcal M_3$ (small far models):** On $\mathcal G_t$, by (N3) and (G-c), $\mathsf Q_S-\mathsf Q_{S_0}\ge\mathsf d_S-2\sqrt{2C_4 t\mathsf d_S}-C_3 t-B_*\ge\frac14 C_5 t$ while $2\hat b+\mathsf Q_{S_0}\le 2n$; hence $\big(\frac{2\hat b+\mathsf Q_{S_0}}{2\hat b+\mathsf Q_S}\big)^{\bar a_n}\le e^{-3t}$ and (T3)(a),(b) give $\Pi(\mathcal M_3\mid D_n)\le e^{-t}$.
- **$\mathcal M_4$ (good models):** On $\mathcal G_t$, for every $S\in\mathcal M_4$: $\|\mathsf M_S\mathsf y-\mu\|^2\le 2(C_3+C_5)t$ and $|2\hat b+\mathsf Q_S-n|\le(2b_++C_6+5)\sqrt{nt}$. From (T1):
  - *Variance:* $\sigma^2=(\hat b+\mathsf Q_S/2)/\mathsf G$ with $\mathsf G\sim\mathrm{Gamma}(\bar a_n,1)$. By **Boucheron–Lugosi–Massart (2013, *Concentration Inequalities*, §2.4)** (or splitting $2\mathsf G=\chi^2_n+2\mathrm{Gamma}(a_0,1)$ with Laurent–Massart + $\mathrm{Exp}(1)$), $|2\mathsf G/n-1|\le 6\sqrt{t/n}\le\frac12$ with cond. prob. $\ge 1-2e^{-t}$, yielding $|\sigma^2-1|\le C_7\sqrt{t/n}\le 1$ (so $\sigma^2\le 2$).
  - *Coefficients:* Given $(S,\sigma^2)$, $\|X_S\vartheta_S-\mathsf M_S\mathsf y\|^2/\sigma^2\le_{\rm st}\chi^2_{|S|}$, so **Laurent & Massart (2000, Lem 1)** gives $\le 2|S|+3t\le 71t$ with cond. prob. $\ge 1-e^{-t}$.
  Thus $\Pi(\|X_S\vartheta_S-\mu\|^2>C_X t\text{ or }|\sigma^2-1|>C_X\sqrt{t/n}\mid S,D_n)\le 3e^{-t}$ for all $S\in\mathcal M_4$.

### Step 5: Hellinger bound via (D4) and single joint union bound
Let $C_\star:=(C_X^2+C_X/2+1)^{1/2}$, $c_H:=1/(4C_\star^2)$, $C_1:=33/C_\star^2$, $M_0:=\max\{1,C_\star^2 M_{0\star}\}$, and $n_0(M):=\max\{n_0^{\rm A},n_{C_q M+1},n_M\}$. Work on $\mathcal E_{\rm des}\cap(\mathcal G_t\cap\mathcal H_1\cap\mathcal H_2)\setminus\mathcal N$:
- The posterior is defined (by (D1) and $\mathsf y\ne 0$) and $S_0^{\rm ret}=S_0$.
- For any draw outside $B_X:=\{\|X_S\vartheta_S-\mu\|^2>C_X t\}\cup\{|\sigma^2-1|>C_X\sqrt{t/n}\}\cup\{|S|>s_0+j_t\}$:
  1. $|S|\le s_0+\lceil 32t/\log n\rceil\le s_0+33t/\log n=s_0+C_1 M$ (since $t/\log n\ge M_{0\star}\ge 1$).
  2. Put $\Delta(x):=(\hat\alpha+x^\top\beta(\vartheta_S))-x^\top\beta^*=a+u^\top x$ with $u=\beta(\vartheta_S)-\beta^*$. Then $|\operatorname{supp}u|\le\min(p,2s_0+j_t)\le q_n$, and by Pythagoras ($\mathbf 1^\top(X_S\vartheta_S-\mu)=0$), $n^{-1}\sum_i\Delta(x_i)^2=\bar\varepsilon^2+n^{-1}\|X_S\vartheta_S-\mu\|^2$.
  3. By the **exact Gaussian Hellinger affinity** $\int\sqrt{\phi(y;m_1,w_1)\phi(y;m_2,w_2)}\,dy=\big(\frac{2\sqrt{w_1w_2}}{w_1+w_2}\big)^{1/2}\exp\big(-\frac{(m_1-m_2)^2}{4(w_1+w_2)}\big)$ (Pardo 2006, *Statistical Inference Based on Divergence Measures*, p. 51; or 4-line square completion), $1-ab\le(1-a)+(1-b)$, $1-a\le 1-a^4=(\sigma^2-1)^2/(\sigma^2+1)^2\le(\sigma^2-1)^2$, and $1-e^{-z}\le z$ (no truncation!), then **(D4)** and **(N0)**:
     $$d_H^2(f,f^*)\le(\sigma^2-1)^2+\frac14 E_x[\Delta(x)^2]\le(\sigma^2-1)^2+\frac12\Big(\bar\varepsilon^2+\frac{\|X_S\vartheta_S-\mu\|^2}{n}\Big)\le C_\star^2\frac{t}{n}=\epsilon_n^2.$$
- Hence $B_n\subseteq B_X$ and $\Pi(B_n\mid D_n)\le 6e^{-t}\le e^{-t/2}=n^{-2c_H M}\le n^{-c_H M}$ (as $t\ge 16$).
- **Final union bound (Fubini on explicitly Borel events only):**
  $$\mathfrak F_n\subseteq\mathcal E_{\rm des}^c\cup\mathcal N\cup\big(\mathcal E_{\rm des}\cap(\mathcal G_t\cap\mathcal H_1\cap\mathcal H_2)^c\big),$$
  $$P^*(\mathfrak F_n)\le e^{-c_2' n/L^4}+0+9e^{-t}\le e^{-c_2' n/L^4}+n^{-2c_H M}\le n^{-c_H M}$$
  for $n\ge n_0(M)$ (using $9e^{-t}\le e^{-t/2}$ for $t\ge 16$, $n^{c_H M}\ge 2$, and $2e^{-c_2' n/L^4}\le e^{-c_H\sqrt n}\le n^{-c_H M}$). $\square$

### Step 6: Corollary 2(i) and signed complements (Notes 3, 5, 8)
- **Cor 2(i):** Under A9$'$, $\operatorname{Var}(x_{\mathcal C})\succ 0$ makes $(\alpha_{\mathcal C},\beta^{\mathcal C})$ unique (3 lines); $(x_{\mathcal C,i},y_i)$ satisfies A1–A6 with $(s_{\mathcal C},f_0,S_0^{\mathcal C})$ and the posterior $\Pi(\cdot\mid D_n^{\mathcal C})$ is identical data-set-by-data-set; apply Theorem 1 directly (~10 lines).
- **Notes 3, 5, 8:** Subset inclusion (2 lines); uniqueness of sparse $(\alpha,\beta,\sigma)$ from A5 on $|T|\le 2s\le q_n$ (10 lines); first Borel–Cantelli when $c_H M>1$ (4 lines).

---

## 3. Target Length & What §A.1 Material Theorem 1 No Longer Needs

| Component | Target length (self-contained) | Target length (reusing shared §A.1) |
|---|---|---|
| Step 0: Scale reduction | 0.25 pp (~15 lines) | 0.10 pp (cites `lem:B-scale`) |
| Step 1: Deterministic toolkit (T1)–(T4) | 0.65 pp (~38 lines) | 0.25 pp (cites `lem:B-score`, merges prior+mix) |
| Step 2: Unified design event $\mathcal E_{\rm des}(q_n)$ & (D1)–(D4) | 0.75 pp (~45 lines) | 0.75 pp (or shared with T2!) |
| Step 3: Conditional noise event $\mathcal G_t$ | 0.35 pp (~20 lines) | 0.35 pp |
| Step 4: Four-way posterior bound ($\mathcal M_1$–$\mathcal M_4$) | 1.40 pp (~82 lines) | 1.40 pp |
| Step 5: Hellinger bound via (D4) & final assembly | 0.45 pp (~26 lines) | 0.40 pp (cites `lem:B-hell`(a)) |
| Step 6: Cor 2(i) + Notes 3, 5, 8 | 0.45 pp (~26 lines) | 0.45 pp |
| **Total (Thm 1 + Cor 2(i) + Notes 3, 5, 8)** | **~4.3 pp (~252 lines)** | **~3.7 pp (~215 lines)** |

**Present §A.1 items no longer needed by Theorem 1 (with downstream check across `A2`–`A7`, `A0g`, `A0h`):**
- **Thm-1-only (can be deleted completely from §A.1, ~11.5 pp saved!):**
  - `A0a_setting.tex:75–87` (`Prop thm:th-dist`), `A0f_proof_D.tex` (all 216 lines: `lem:B-D-exc`, `prop:B-D-explicit`, `rem:B-D-as`) — *only `A0h_proof_M:538–545` cites `thm:th-dist` (to prove the old size-free `cor:th-many`(i)), which is superseded by Cor 2(i)*.
  - `A0d_cited.tex:123–158` & `A0i_cited_proofs.tex:732–813` (`Prop prop:B-contract`).
  - `A0i_cited_proofs.tex:408–682` (`lem:B-aux-core`) and `A0i_cited_proofs.tex:684–730` (`lem:B-aux-transfer`).
  - `A0d_cited.tex:54–58, 71` (interfaces `(C)`, `(ND)` in `def:B-fd`), plus ~25 Thm-1-only interface symbols in `A0b_notation.tex`.
- **SHARED items Theorem 1 no longer needs (coordinate with T2 / Cor 2G / Cor 3 before touching):**
  - `lem:B-des` (`A0e_design:18–88`, **SHARED** with Cor 2G & Cor 3), `prop:B-conc` (`A0d_cited:97–121` & `A0i_cited_proofs:203–400`, **SHARED** via `lem:B-floor`/`lem:B-des` with Thm 2, Cor 2G, Cor 3 — note that upgrading `prop:B-conc` to our unified two-sided event shortens their design chain too!).
  - `lem:B-aux-ridge` (`A0i_cited_proofs:141–160`, **SHARED** with `A4_cor2g_part1` at $c=1$ only), `lem:B-aux-subg` (`A0i_cited_proofs:18–47`, **SHARED** via `prop:B-conc`), `lem:B-window` (`A0c_tools:292–315`, **SHARED** with Thm 2).

---

## 4. Three Most Likely Failure Points & Quick Tests

1. **Replacing VC transfer (`lem:B-aux-transfer`) with $\mathcal E_{\rm des}(q_n)$ on $E_x[\Delta(x)^2]$:**
   - *Risk:* (a) Requires $|\operatorname{supp}(\beta-\beta^*)|\le 2s_0+j_t\le q_n(M)$; if constants were tweaked so $C_\star$ became tiny, $32M/C_\star^2$ could exceed $C_q M\log n$. (b) Requires centering $a+u^\top x=(a+u^\top E[x])+w^\top\zeta$ and finite second moments ($E[x_j],\operatorname{sd}(x_j)$) without violating the frozen assumptions.
   - *Quick test:* Verify $C_\star\ge C_X\ge 4(71+48/\log 2)>560\implies 32/C_\star^2<10^{-3}\implies 2s_0+j_t\le 2s+1+M<C_q M\log n$ for all $n\ge 3, M\ge 1$. Confirm A4 ("Every predictor has positive finite variance") supplies $E[x_j]\in\mathbb R$ and $\operatorname{sd}(x_j)\in(0,\infty)$ so $\operatorname{supp}w=\operatorname{supp}u$ and $E_x[(a+u^\top x)^2]=(a+u^\top E[x])^2+\operatorname{Var}(w^\top\zeta)<\infty$.
2. **Replacing Lemma V(a) by $\mathsf Q_{S_0}-\mathsf Q_{S_0\cup J}\le\|P_{S_0\cup J}\varepsilon\|^2+B_*$ and conditioning on $\mathcal E_{\rm des}$:**
   - *Risk:* (a) $\mathsf Q_{S_0\cup J}\ge\|(I-P_{S_0\cup J})\mathsf y\|^2=\|\mathsf e\|^2-\|P_{S_0\cup J}\varepsilon\|^2$ uses $\mu\in\operatorname{col}(X_{S_0})\subseteq\operatorname{col}(X_{S_0\cup J})$, which **breaks** if any column of $S_0$ was dropped ($S_0^{\rm ret}\subsetneq S_0$). (b) Edge case $s_0=0$ and continuity of $P_S$ in $X^{\rm r}$ (for Fubini measurability) must both hold.
   - *Quick test:* Confirm $\{p_{\rm ret}<p\}\subseteq\mathcal E_{\rm des}^c$ so Step 3–4 is only ever run on $X^{\rm r}\in\mathcal E_{\rm des}$ where $S_0^{\rm ret}=S_0$ and $\lambda_{\min}(G_S)\ge g_0>0$ for all $|S|\le q_n$ (so $P_S=X_S G_S^{-1}X_S^\top$ is continuous). Separately check $s_0=0$: $\mu=0$, $\vartheta^*=0$, $\mathsf Q_\emptyset=\|\mathsf e\|^2$, and (T3)(c) has factor $2$ covering $s_0=0$.
3. **Unified two-sided $\mathcal E_{\rm des}(q_n)$ via Bernstein + $\frac14$-net — mean-zero, $n\ge 4$, and $L$-free $C_1$:**
   - *Risk:* (a) Directly citing Vershynin Thm 4.6.1 on $\check\zeta_i=(1,\zeta_{i,T}^\top)^\top$ would be **invalid** because $E[\check\zeta_i]\ne 0$; using Bernstein (Thm 2.8.1) on $h_i^2-1$ avoids this, but the sub-Gaussian norm bound $\|a+w^\top\zeta\|_{\psi_2}\le 4L$ requires $L\ge 1$ and $a^2\le 1$. (b) Getting $d_j^2/\operatorname{Var}(x_j)\le 2$ from $\frac1n\sum\zeta_{ij}^2\le\frac32$ needs $\frac{3n}{2(n-1)}\le 2$, i.e. $n\ge 4$ (safe asymptotically via $n_0^{\rm A}\ge 4$, or tighten upper bound to $\frac43$ for $n\ge 3$). (c) Must keep $L$ completely out of $(B_*, C_X, C_\star, c_H, M_0, C_1)$.
   - *Quick test:* Check $\|h_i\|_{\psi_2}\le 4L$ at extreme points $(a=1,w=0)$ and $(a=0,w^\top\zeta\sim N(0,1))$; check the dependency graph of $(c_H, M_0, C_1)$ to verify $L$ appears only in $n_B, n_R$.

---

## 5. Smaller Independent Cuts in the Present Proof

Even without the full rewrite above, each of the following is an independent, low-risk cut:
1. **Eliminate the duplicate assembly (`A0f_proof_D.tex` + `Prop thm:th-dist`, ~4.3 pp):** Keep only Theorem 1; point `A0h_proof_M` (`cor:th-many`(i)) to Corollary 2(i) (or delete the redundant `cor:th-many`(i) proof).
2. **Merge `lem:B-des` into `prop:B-conc` (`A0e_design:18–88`, ~1.5 pp, SHARED):** `lem:B-des` merely restates `prop:B-conc`(a)–(g) with a 25-line pass-through proof.
3. **Delete `lem:B-aux-det`(b) (`A0i_cited_proofs:54–55, 73–81`, ~0.3 pp, SHARED):** Both $\upsilon_n(\lambda_{\min})\le\mathsf D_{S\cup\{j\}}/\mathsf D_S\le n+1$ follow in 2 lines from the Cauchy interlacing already proved in `lem:B-score`(d).
4. **Merge `lem:B-aux-prior` and `lem:B-aux-tail` (`A0i_cited_proofs:103–139`, ~0.4 pp, SHARED):** Both re-derive $w(k+1)/w(k)=(k+1)/(2p-1-k)$.
5. **Drop repeated scale reductions (~0.5 pp):** Currently performed in `prop:B-contract:805–812`, `A0f_proof_D` Step 1, and `A1_thm1` Step 1.
6. **Drop `lem:B-aux-ridge` for $c\ne 1$ and Lemma V(a) (`A0i_cited_proofs:141–160, 472–490`, ~0.7 pp):** Replace with the 2-line $\mathsf Q_{S_0}-\mathsf Q_{S_0\cup J}\le\|P_{S_0\cup J}\varepsilon\|^2+B_*$ (also removes the spurious $-\bar{\mathsf B}$ in `A0i_cited_proofs:520`).
7. **Drop the averaged `(ND)` interface and Jensen's inequality (`A0i_cited_proofs:381–383, 590–592`, ~0.2 pp):** `prop:B-conc`(f) proves the pointwise bound on every $J$, averages it into `(ND)`, and Step 4 uses Jensen to recover the $\lambda$-mean.
8. **Drop the $2^p$ retained-column measurability split and Tonelli proof (`A0i_cited_proofs:758–771`, ~0.3 pp):** Unnecessary once restricted to $\mathcal E_{\rm des}$ (where $p_{\rm ret}=p$ and $G_S\succ 0$).
9. **Restrict `(G3)` (`A0i_cited_proofs:496`) to $|S|\le s_0+j_t$** (unused on $(s_0+j_t, m]$) and absorb $\mathcal E^{\rm int}_t$ into $\mathcal G_t$.

---

## 6. Owner Options (Not Adopted; Require Changing Statement or Commentary)

- **O1 (Move/drop commentary Propositions S & C from §A.2):** Saves ~4.0 pp (`A1_thm1.tex:456–680`) immediately; they are commentary (`TEAM_BRIEF.md` §2), not part of the signed statement.
- **O2 (Replace $d_H(f,f^*)$ with in-sample prediction error + variance error):** Eliminates Hellinger affinity, intercept event (N0), and transfer (D4) (~0.4 pp further cut), at the cost of weakening the conclusion.
- **O3 (Drop A5 and weaken rate to $\sqrt{M\log n\cdot\log(p\vee n)/n}$ and size to $s_0+O(M\log n)$):** Removes $\mathcal M_2$ and the fractional moment (~0.45 pp further cut; recovers `DIST-2`), but strictly weakens Theorem 1.
- **O4 (Strengthen A5 to fixed $\lambda_{\min}(\operatorname{Corr}(x_T))\ge\varphi^2$ on sets of size $\le c\log n$):** Eliminates $1/c_\psi$ from $B_*$ and simplifies $D_T$ bounds marginally (~0.1 pp); not worth strengthening A5.
