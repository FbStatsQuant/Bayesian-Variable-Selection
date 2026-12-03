# L-RAND@1.0 — uniform fixed-design form and random-design transfer (owner: Lead-S)

**Status, as consumed by Thm S: PROMISING until the council N7-R2 PASS and the Manager's approval are recorded in the final status line of `Dept/wave2/S/PROOF.md` §8, DEFINITIVE thereafter.** Check record: (Sol line check at `5da5aea7`: Steps 1–3 VERIFIED, interface description VERIFIED-WITH-AMENDMENTS. See `Dept/wave2/S/LINECHECK_SOL.md`. Text added after that check ((T)/(Q) split, interface errata) is checked in the OPUS-1 Sol delta check (`Dept/wave2/S/LINECHECK_SOL_DELTA.md`, head `437296c2`: VERIFIED-WITH-AMENDMENTS, 0 ERROR, amendments applied). Selection proof council R1 PASS on `b1527ade`, Manager 2026-11-28; the later changes (`b1527ade`→`6ebf8b7b`) are the scope of council N7-R2 part (B).) Base: LOCK v1.0.1
(f47c99eb). Interface: `Theory_work/Dept/wave1_plan/MASTER_PROOF_PLAN.md` §1 row L-RAND (frozen) = part (T) below (cited
from the checked [W3P] item 6); part (Q) is the quantitative transfer of the two losses Thm S uses; part
(U) is the uniform form the diagonal argument yields, and it is what Thm S note 5 needs (constants that depend only on the fixed
constants, not on the law sequence). Source of the argument: the diagonal tightness transfer of
`Theory_work/Wave2/W2-APP/lemmas/L1_POST.md` step (5) (l.58–66; sha 38d0d65010d1c3cc, `INFRA/registry/claims.tsv:153`
W2-APP:POST PROVED-CHECKED, council R3) and [W3P] Thm 1 item 6 (`Wave3/W3-POST/STATEMENT.md:95-100`). Consumers: Thm S and Cor M1(ii), as specified below. Consumes: L-T03♯@1.0, L-SCORE@1.0 (1)(e).

## Interface errata (Manager ADOPT 11-28)

This file is the authoritative L-RAND interface. Part (T) carries the frozen §1 row. The Manager adopted the following
additions on 2026-11-28.

- **(U)** For each $\eta>0$, common $K_\eta,N_\eta$ depending only on $(\eta,s_0,A,\kappa)$ give the uniform fixed-design tail
  bound for $Z^{\rm(iv)}$ on $\mathcal X_n$ and for $Z^{\rm(i)}$ on $\mathcal X_n^{\rm BM}$ whenever $n\ge N_\eta$.
- **(Q)** Under the design measurability and independent unit-noise hypotheses below, an observed loss that almost surely on
  $\mathcal A_n$ equals, or is bounded above by, the corresponding fixed-design loss satisfies $P\{Z_n>K_\eta r_n\}\le\eta+P(\mathcal A_n^c)$ for
  $n\ge N_\eta$. The corresponding class condition is required on $\mathcal A_n$.

Thm S uses (U) in Steps 3–4. Cor M1(ii) may cite (U) for the note-(5) constants of its candidate problem.

## Setting
Fix an integer $s_0\ge1$, $A\ge1$ and constants $\kappa=(M,\varphi_0,g_0,c)$ with $M>0$, $0<\varphi_0\le1$, $g_0>0$ and
$c>c_0(s_0,A)$. For $n\ge3$ and $2\le p\le n^A$ let $\mathcal X_n(p)$ be the set of pairs $(X,\theta^*)$ with $X\in\mathbb R^{n\times p}$,
$CX=X$, $\|x_j\|^2=n-1$ for every $j$, $\theta^*\in\mathbb R^p$, $|\operatorname{supp}\theta^*|=s_0\le K=\min(p,\lfloor n/2\rfloor)$, satisfying
(E;$M$), (F$_\lambda$;$\varphi_0$), (F$_w$;$g_0$) of L-T03♯; $\mathcal X^{\rm BM}_n(p)\subseteq\mathcal X_n(p)$ adds BM($c$). Put
$\mathcal X_n=\bigcup_{2\le p\le n^A}\mathcal X_n(p)$, $\mathcal X^{\rm BM}_n=\bigcup_p\mathcal X^{\rm BM}_n(p)$. For $(X,\theta^*)$ and $e\in\mathbb R^n$ let
$\pi_{X,\theta^*,e}$ be the coded posterior for the data $(X,\ y^r=X\theta^*+e)$ (L-SCORE(1)), with the convention that it is
the point mass at $\emptyset$ when $C y^r=0$ (a null event), and put
$$Z^{\rm(iv)}(X,\theta^*,e):=\pi_{X,\theta^*,e}\big(S\not\supseteq J^{\rm samp}_n(c)\big),\qquad Z^{\rm(i)}(X,\theta^*,e):=1-\pi_{X,\theta^*,e}(S_0).$$
Both are Borel functions of $(X,\theta^*,e)$ (finite sums and ratios of continuous functions on $\{Cy^r\ne0\}$; $J^{\rm samp}_n(c)$ and
$S_0$ are given by finitely many Borel conditions on $\theta^*$). $P_e$ denotes the law $e\sim N_n(0,I_n)$.

## Statement
**(U) Uniform fixed-design bound.** For every $\eta>0$ there are $K_\eta<\infty$ and $N_\eta$, depending only on
$(\eta,s_0,A,\kappa)$, such that for every $n\ge N_\eta$:
$$\sup_{(X,\theta^*)\in\mathcal X_n}P_e\{Z^{\rm(iv)}>K_\eta r_n\}\le\eta,\qquad \sup_{(X,\theta^*)\in\mathcal X^{\rm BM}_n}P_e\{Z^{\rm(i)}>K_\eta r_n\}\le\eta .$$

**(T) Transfer (frozen interface; [W3P] Theorem 1 item 6, l.95–100).** In R1 let $\varepsilon\sim N(0,\sigma_*^2I_n)$, with fixed
$\sigma_*>0$, be independent of $(X,\theta^*)$. Suppose there are $(X,\theta^*)$-measurable events of probability tending to one on
which $|\operatorname{supp}\theta^*|=s_0$ and (E), (F$_\lambda$), (F$_w$) hold with common constants. If BM holds on those events
with a common fixed constant $c_{\rm BM}>c_0$, L-T03♯(i)–(iii) hold under the joint law, including the PIP, MPM and global-HPM
conclusions. Without requiring BM, [W3P] 5(a),(b) hold under the joint law: $\pi(S\supsetneq S_0)=O_P(r_n)$, and for every fixed
$c>c_0$, with $J^{\rm samp}_{n,\sigma_*}(c):=\{j\in S_0:\theta_j^{*2}\ge c\sigma_*^2\log n/(n\varphi_0^2)\}$,
$\pi(S\not\supseteq J^{\rm samp}_{n,\sigma_*}(c))=O_P(r_n)$ and $\max_{j\in J^{\rm samp}_{n,\sigma_*}(c)}(1-\mathrm{PIP}_j)=O_P(r_n)$, vacuously for
the empty set. This is L-T03♯(iv) with the noise variance carried in the threshold. These conclusions are the checked item 6, cited.

**(Q) Quantitative transfer of the two losses in (U) (unit noise).** Let $\Xi_n$ be a random element (e.g. a raw design) and $e_n\sim N_n(0,I_n)$ independent of
$\Xi_n$; let $\mathcal A_n\in\sigma(\Xi_n)$ and let $(X_n,\theta^*_n)$ be a Borel function of $\Xi_n$ with $(X_n,\theta^*_n)\in\mathcal X_n$ on
$\mathcal A_n$. Let $Z_n$ be any random variable in $[0,1]$ with $Z_n\le Z^{\rm(iv)}(X_n,\theta^*_n,e_n)$ almost surely on $\mathcal A_n$ (equality is the main case). Then for every $\eta>0$
and $n\ge N_\eta$: $P\{Z_n>K_\eta r_n\}\le\eta+P(\mathcal A_n^c)$. The same holds with $\mathcal X^{\rm BM}_n$ and $Z^{\rm(i)}$. In particular, if
$P(\mathcal A_n)\to1$ then $Z_n=O_P(r_n)$ under the joint law (for these two losses, with regime R1, a common $c>c_0$ and
$|\operatorname{supp}\theta^*|=s_0$ on $\mathcal A_n$). (Q) is per $n$ and does not need $P(\mathcal A_n)\to1$.

## Proof
**Step 1 (the classes are eventually nonempty).** Let $N_0=N_0(s_0,A,\kappa)$ be the least integer
$N_0\ge\max\{3,2s_0,s_0+2,g_0+1\}$ such that $c\log n/(n\varphi_0^2)\le M/s_0$ for every $n\ge N_0$ (it exists because
$\log n/n$ decreases on $n\ge3$ and tends to $0$). For $n\ge N_0$ take $p=s_0+1$ ($2\le p\le n-1\le n^A$), an orthonormal family
$u_1,\dots,u_p$ in $\{v\in\mathbb R^n:\mathbf 1^\top v=0\}$ (dimension $n-1\ge p$), $x_j=\sqrt{n-1}\,u_j$, and $\theta^*=t\sum_{j\le s_0}e_j$
with $t^2=M/s_0$. Then $CX=X$, $\|x_j\|^2=n-1$, $G_T=(n-1)I$ for every $T$, so (F$_\lambda$) holds ($1\ge\varphi_0^2$) and (F$_w$) holds
($n-1\ge g_0$); $\|X\theta^*\|^2=(n-1)s_0t^2\le nM$; $s_0\le\min(s_0+1,\lfloor n/2\rfloor)=K$; and $\min_{j\in S_0}\theta^{*2}_j=M/s_0\ge c\log n/(n\varphi_0^2)$.
So this pair $w_n\in\mathcal X^{\rm BM}_n\subseteq\mathcal X_n$.

**Step 2 ((U) by contradiction).** We prove the first bound; the second is identical with $\mathcal X^{\rm BM}_n$, $Z^{\rm(i)}$ and
L-T03♯(i). Suppose it fails for some $\eta>0$: for every $k\in\mathbb N$ and every $N$ there are $n\ge N$ and $x\in\mathcal X_n$ with
$P_e\{Z^{\rm(iv)}(x,e)>k\,r_n\}>\eta$. Choose inductively $n_1<n_2<\cdots$ with $n_1\ge N_0$ and $x_{n_k}\in\mathcal X_{n_k}$ such that
$P_e\{Z^{\rm(iv)}(x_{n_k},e)>k\,r_{n_k}\}>\eta$. Define a sequence $(x_n)_{n\ge N_0}$ by $x_n:=x_{n_k}$ if $n=n_k$ and $x_n:=w_n$ (Step 1)
otherwise. Every $x_n$ lies in $\mathcal X_n$, i.e. satisfies at every $n\ge N_0$: dimension $2\le p_n\le n^A$, support size exactly
$s_0\le K$, (E;$M$), (F$_\lambda$;$\varphi_0$), (F$_w$;$g_0$), with the common constants. This is regime R1 with fixed $s_0$, fixed
$\sigma_*^2=1$ and noise G, so L-T03♯(iv) applies along $(x_n)$ with this fixed $c>c_0(s_0,A)$: there are $K'$, $N'$ with
$P_e\{Z^{\rm(iv)}(x_n,e)>K'r_n\}\le\eta$ for all $n\ge N'$. Take $k\ge K'$ with $n_k\ge N'$: then
$\eta<P_e\{Z^{\rm(iv)}(x_{n_k},e)>k\,r_{n_k}\}\le P_e\{Z^{\rm(iv)}(x_{n_k},e)>K'r_{n_k}\}\le\eta$, a contradiction. Hence some pair $(K,N)$ works. Fix it by a rule that uses only the class (the least positive integer $K$ for which the tail bound holds for all rows from some integer $N\ge N_0$ onward,
then the least such $N$); do the same for the second bound and take the larger $K$ and $N$. The classes are determined by
$(n,s_0,A,\kappa)$, so $K_\eta,N_\eta$ are functions of $(\eta,s_0,A,\kappa)$ only, and not of any particular sequence. They are
existence constants (no formula is given).

**Step 3 ((Q)).** Up to a null event, $\{Z_n>K_\eta r_n\}\subseteq\mathcal A_n^c\cup(\mathcal A_n\cap\{Z^{\rm(iv)}(X_n,\theta^*_n,e_n)>K_\eta r_n\})$, since $Z_n\le Z^{\rm(iv)}$ almost surely on $\mathcal A_n$. Let
$h(\xi,e):=\mathbf 1\{Z^{\rm(iv)}(X_n(\xi),\theta^*_n(\xi),e)>K_\eta r_n\}$ for $\xi$ in the measurable good set $\{\Xi_n\in\mathcal A_n\}$ and $h(\xi,e):=0$
off it. This zero extension is jointly Borel, and $e_n$ is independent of $\Xi_n$, so by Fubini
$P(\mathcal A_n\cap\{Z^{\rm(iv)}(X_n,\theta^*_n,e_n)>K_\eta r_n\})=E[h(\Xi_n,e_n)]=E[\Phi(\Xi_n)]$ with $\Phi(\xi)=\int h(\xi,e)\,dP_e(e)$. On
$\mathcal A_n$, $(X_n,\theta^*_n)\in\mathcal X_n$, so $\Phi\le\eta$ by (U) for $n\ge N_\eta$; off it $\Phi=0$. Hence $P\{Z_n>K_\eta r_n\}\le P(\mathcal A_n^c)+\eta$. If
$P(\mathcal A_n)\to1$, for every $\eta$ the bound is $\le2\eta$ for all large $n$, which is $O_P(r_n)$. ∎

*Remarks.* (1) The noise law conditional on $\Xi_n$ is exactly $N_n(0,I_n)$, the fixed-design law of L-T03♯; nothing
response-dependent enters $(X_n,\theta^*_n)$ or $\mathcal A_n$ (T-5). (2) Off $\mathcal A_n$ nothing is claimed and no replacement
design is needed: $\mathcal A_n^c$ is charged to the failure probability. (3) The varying support size $s_0\in\{1,\dots,s\}$ of Thm S is
handled by taking the maximum of $K_\eta,N_\eta$ over the finitely many $s_0$ (`Dept/wave2/S/PROOF.md` Step 3); no subsequence
argument is needed. *Lean: tier 2 (Step 1–2 are pure logic on the cited O_P statement; Step 3 is Fubini).* (4) Taking $\Xi_n=(X,\theta^*)$ meets the
frozen independence condition of (T); taking $\Xi_n=X^r$ meets the raw-design independence available in Thm S.
