# Literature check: growing s0 (Lead-G, 2026-11-28)

**Method.** Each statement below was read in the paper's text. The local copies are the cite-audit set
(`/home/fb31/BVS-wt/THEORY-DEPT/.rc_tmp/cite_audit/papers/`, manifest
`Theory_work/Dept/cite_audit/PAPERS_MANIFEST.tsv`): journal versions or arXiv reprints of them. Line numbers refer to
the `.txt` extractions. Bibliographic data (journal, volume, pages, DOI) were confirmed by web search on 2026-11-28
(Project Euclid / Wiley / arXiv). "CHECKED" = read in the text. "UNVERIFIED" = not read.

## L1. Song & Liang (2015), JRSSB 77(5) 947–972, doi:10.1111/rssb.12095 (SL; supplement SLs)

- **Prior.** Independent inclusion with $\lambda_n=r_n/P_n$, plus a **hard size cap** $|\xi|\le\bar r_n$ (SL (6), l.226–233).
  Slab $N(0,\sigma^2V_\xi)$, IG$(a_0,b_0)$. SL say the cap "can be removed by imposing an additional condition, say, there
  exists $\bar r_n$ such that $\pi(|\xi|>\bar r_n)\to0$ with an appropriate rate" (l.251–253). CHECKED.
- **Sparsity.** Two conditions: (3) $\lim\sum_j|\beta^*_j|<\infty$ (bounded $\ell_1$) and (4)
  $\lim\sum_j1\{\beta^*_j\ne0\}<\infty$ ("strictly sparse", i.e. **bounded true size**) (l.203–214). CHECKED.
- **Thm 1** (posterior consistency, bounded predictors, under (3)): conditions (8)–(14) are all in terms of the cap
  $\bar r_n$, e.g. (10) $\bar r_n\ln P_n\prec n\epsilon_n^2$, (12) $1\prec r_n\le\bar r_n<P_n$, (13) $r_n\prec P_n$ (l.313–331).
  So the posterior's model size is controlled by the **cap $\bar r_n$**, not by the dimension prior. CHECKED.
- **Thm 2 and Cor 1** (sub-Gaussian-type Condition 1): Thm 2 assumes "the model is strictly sparse, i.e. condition (4)
  holds" (l.385–392). Cor 1 gives the rate $\epsilon_n=O\{n^{-(1-\alpha)/2}\log^{k/2}n\}$ for $\bar r_n\prec\log^kn$ (l.396–413). CHECKED.
- **Thm 3** (sure screening) assumes all conditions of Thm 2, hence (4) (l.520). **Thm S / Cor S1** (SLs §3.1,
  l.738–957): "sparse true model $t$", with eigenvalue conditions on models of size $|t|+\bar r_n$ ((22), (23)
  $\bar r_n\log P_n\prec nl_n$). Cor S1 takes $P_n<n^{\kappa\log n}$ with $\kappa<1/4$ and $\bar r_n\prec\log^{k_1}n$ or $n^q$. CHECKED.
- **Growing $s_0$:** SL's selection results (Thms 2, 3) assume a **bounded true size** (4). Only Thm 1 allows many
  nonzero coefficients, and then only with bounded $\ell_1$ norm (3), bounded predictors and the cap $\bar r_n$. So SL does
  **not** give selection with $s_0\to\infty$. Their device for model size is a **cap** that our engine does not have
  (our truncation $K=\min\{p,\lfloor n/2\rfloor\}$ is not a sparsity-level cap).

## L2. Castillo, Schmidt-Hieber & van der Vaart (2015), Ann. Statist. 43(5) 1986–2018, doi:10.1214/15-AOS1334 (CSvdV)

- **Setting:** known noise variance (1), Laplace slabs with scale $\lambda$ in the range (2.1), fixed design.
- **Assumption 1 / (2.2):** $A_1p^{-A_3}\pi_p(s-1)\le\pi_p(s)\le A_2p^{-A_4}\pi_p(s-1)$, an **exponentially decreasing
  dimension prior** (l.247–251). Example 5 (l.258–263): the hierarchical Beta$(1,p^u)$ inclusion prior satisfies it for
  **$u>1$**. CHECKED.
- **Thm 1 (dimension):** $\Pi(|S_\beta|>s_0+\frac M{A_4}(1+\frac{16}{\phi(S_0)^2}\frac\lambda{\bar\lambda})s_0\mid Y)\to0$, uniformly
  in $\beta^0$, **any $s_0$** (l.467–473). **Thm 2 (recovery):** $\|X(\beta-\beta^0)\|_2\lesssim\sqrt{|S_0|\log p}/(\psi\phi)$,
  with $\ell_1$ and $\ell_2$ analogues (l.501–530). **Thm 4 (no supersets)** needs (2.2) with **$A_4>1$**, $s_n\le p^a$,
  $a<A_4-1$, $s_n\lambda\sqrt{\log p}/\|X\|\to0$ (l.590–600). **Thm 5 (selection), Cor 1:** beta-min thresholds
  $M|S_0|\sqrt{\log p}/(\psi^2\|X\|\phi^2)$ or $M\sqrt{|S_0|\log p}/(\tilde\psi^2\|X\|\phi)$. Only under mutual coherence
  ($|S_0|\le d_0\,\mathrm{mc}(X)^{-1}$) do they reach $M\sqrt{\log p}/\|X\|$ (l.609–660). For random design,
  $\|X\|\asymp\sqrt n$, so the generic beta-min is $\sqrt{s_0\log p/n}$. CHECKED.
- **Growth:** $s_0$ is free in Thms 1–2 (rates $\propto s_0\log p/n$). Selection needs $s_0\le p^a$ with $a<A_4-1$ and
  $s_0\lambda\sqrt{\log p}/\|X\|\to0$, i.e. $s_0=o(\sqrt{n/\log p})$ at $\lambda\asymp1$ (they say so for Thm 2's
  $\ell_\infty$ part, l.538–541: "$|S_0|\le s_n=o(\sqrt{n/\log p})$"). CHECKED.
- **Our prior vs (2.2).** The coded prior is the Beta$(1,p)$ inclusion prior, the **boundary case $u=1$**. Its dimension
  prior $q_k=\binom pk\frac12\binom{2p-1}k^{-1}$ has $q_k/q_{k-1}=(p-k+1)/(2p-k)\approx\frac12$, so (2.2) fails for every
  $A_4>0$. DERIVED (Lead-G). The model-specific penalty $\log\binom{2p-1}{k}\approx k\log(2p/k)$ exactly offsets the
  count $\binom pk$, so it supplies **no net penalty per extra variable beyond $O(1)$**. The only net penalty is the $g=n$
  Occam factor $(n+1)^{-1/2}$ per variable.

## L3. Narisetty & He (2014), Ann. Statist. 42(2) 789–817, doi:10.1214/14-AOS1207 (NH)

- **Prior:** Gaussian spike/slab with **$n$- and $p$-dependent** variances: $n\tau_{0n}^2=o(1)$,
  $n\tau_{1n}^2\sim(n\vee p^{2+3\delta})$, $q_n\sim p^{-1}$ (Cond. 4.2, l.516–519). CHECKED.
- **Cond. 4.3:** "the size of the true model $|t|$ is **fixed**" (l.522–524). Cond. 4.1: $\log p=o(n)$. Cond. 4.4
  (identifiability) $\Delta_n(K)>5\sigma^2|t|(1+\delta)\log(\sqrt n\vee p)$, over models of size $<K|t|$. Cond. 4.5 allows a
  vanishing eigenvalue floor $p^{-\kappa}$ (l.532–541). CHECKED.
- **Thm 4.1** (known $\sigma^2$) and **Thm 4.2** (IG prior on $\sigma^2$, models of dimension $\le|t|+wn/\log p$):
  $P(Z=t\mid Y)\to1$ (l.597–671). Section 3 gives an example of **inconsistency under fixed prior parameters**
  (l.296–300, referring to George–McCulloch). CHECKED.
- **Growth:** NH does **not** allow $s_0\to\infty$ (Cond. 4.3). The per-variable penalty is
  $\tfrac12\log(n\tau_{1n}^2)+\log(1/q_n)\approx(2+\tfrac32\delta)\log p$, which beats the $\approx\log p$ gain of a spurious
  variable by a $p$-power. With fixed $g=n$ this margin is only $\tfrac12\log n$.

## L4. Yang, Wainwright & Jordan (2016), Ann. Statist. 44(6) 2497–2532, doi:10.1214/15-AOS1417; arXiv:1505.07925 (YWJ)

- **Prior (5a)–(5d):** $\pi(\phi)\propto1/\phi$, Zellner $\beta_\gamma\mid\gamma\sim N(0,g\phi^{-1}(X_\gamma^\top X_\gamma)^{-1})$,
  $\pi(\gamma)\propto p^{-\kappa|\gamma|}1[|\gamma|\le s_0]$ (arXiv l.305–320). CHECKED.
- **Assumption C:** $g\asymp p^{2\alpha}$, $\kappa+\alpha\ge C_1(L+\tilde L)+2$ (l.414–428). YWJ note that $g=n$ and
  $g=\max\{n,p^2\}$ are recommended for **low** dimension, and motivate $g\asymp p^{2\alpha}$ for high dimension. CHECKED.
- **Assumption A:** $\|X\beta^*\|_2^2/n\le g\sigma_0^2\log p/n$ (signal energy may grow; tied to the information paradox).
  **Assumption B:** RE$(s)$ on $|\gamma|\le s$, and sparse projection SI$(s)$ with constant $L$. $L=O(s_0)$ always, $L=O(1)$
  for orthogonal designs (l.392–412). **Assumption D$(s^*)$:** $s^*\le\frac1{8C_0K}\frac n{\log p}-16\tilde L\sigma_0^2$,
  i.e. **$s^*\log p\lesssim n$** (l.429–437). CHECKED.
- **Thm 1:** with $s=Ks^*$, if $C_\beta^2\ge c_0(L+\tilde L+\alpha+\kappa)\sigma_0^2\log p/n$, then
  $\pi_n(\gamma^*\mid Y)\ge1-c_1p^{-1}$ w.p. $\ge1-c_2p^{-c_3}$ (l.461–470). Beta-min is $\sqrt{\log p/n}$ times
  $\sqrt{L}$, which is $\sqrt{s_0}$ in the worst case (Rossell's reading, below: "$(c+p_t)\log p/n$"). CHECKED.
- **Growth:** $s_0\log p=O(n)$, but **only with $g\asymp p^{2\alpha}$ and the $p^{-\kappa}$ per-variable penalty**.
  The rate $1-c_1p^{-1}$ comes from a net per-variable penalty of order $(\alpha+\kappa)\log p$.

## L5 (added: the closest match to the coded prior). Rossell (2022), Bayesian Anal. 17(2) 565–591, doi:10.1214/21-BA1262; arXiv:1806.04071v7

- **Setting:** Zellner prior with dispersion $\tau$, $g=\tau n$, so **$\tau=1$ is our $g=n$**. Unknown variance with
  IG prior. Model priors uniform, **Beta-Binomial(1,1)** (dimension uniform) or Complexity$(c)$ (l.440–458). Conditions
  B1 $\bar p\ll\min\{n,p,n\tau\}$, **B2 $p_t\ll\min\{\bar p,n\}$** (l.463–466). CHECKED.
- **§5.2 (Beta-Binomial, spurious models), Lemma S16 (unknown $\phi$, Zellner):**
  $E_{f^*}P(\mathcal S\mid y)\lesssim\frac{(p_t+1)}{(\tau n)^{1/2}}e^{2\log^{3/2}((\tau n)^{1/2}(p-p_t))\sqrt{(p-p_t)/(n-\bar p)}}$
  (l.1069–1107). In the polynomial regime the leading factor is **$(p_t+1)/\sqrt n$**: at $g=n$ spurious (superset)
  mass vanishes only if $p_t=o(\sqrt n)$ up to logs. CHECKED.
- **Prop 9 (non-spurious):** for the Beta-Binomial ($c=0$), part (i) needs (F1)
  $\underline\lambda/2-(\alpha-1)\log p-\tfrac12\log(n\tau)\to\infty$, and the bound
  $e^{-\underline\lambda/2+[p_t-1+\alpha(1+c)]\log p+\frac\alpha2\log(n\tau)}$ contains **$p_t\log p$**. With
  $\underline\lambda\approx n v\min_j\theta_j^{*2}/\phi^*$ (Lemma 3), this is again a beta-min of order $p_t\log p/n$
  (union-bound route). Rossell's §2.3 summary (l.523–535): CSvdV "essentially required
  $\min_j|\theta^*_j|^2/\phi^*>p_t(\log p)/n$", YWJ "$(c+p_t)(\log p)/n$", NH and Yang–Pati $(\log p)/n$. Growth
  conditions: NH $p_t$ fixed, CSvdV and YWJ $p_t\le n/\log p$, Yang–Pati $p_t\log(p/p_t)\le n$. CHECKED (Rossell's
  reading; the CSvdV and YWJ parts agree with L2 and L4 above).

## L6. The coded prior, plainly (answers the brief's question)

1. **Does fixed $g=n$ + BB(1,p) with no extra size penalty control model size when $s_0\to\infty$?**
   - **Density/size (posterior $|S|$):** yes, up to a constant factor. The Occam factor $(n+1)^{-1/2}$ per variable,
     against the $O(1)$ net prior and count terms, makes adding $m$ nulls cost about $m(\tfrac12\log n-\log\frac{s_0+m}{m}-O(1))$.
     This is positive once $m\gtrsim s_0/\sqrt n$. So supersets beyond $s_0(1+o(1))+O(1)$ variables are exponentially
     suppressed (heuristic; DIST-1's size clause $|S|\le s_0+C't/\log n$ is the checked fixed-$s$ version).
   - **Exact selection (posterior mass of $S_0$):** **no, beyond $s_0\asymp\sqrt n$.** This is an obstruction, proved by the
     Prop LB argument verbatim (Lead-G, DERIVED from `W3-POST/lemmas/LB_rate_lower_bound.md`): for every design and every
     data set, with $1\le s_0<p$, $s_0+1\le K$,
     $$1-\Pi(S_0\mid D_n)\ \ge\ \frac{x}{1+x},\qquad x=\frac{(p-s_0)(s_0+1)}{(2p-1-s_0)\sqrt{n+1}}\ \ge\ \frac{s_0+1}{3\sqrt{n+1}}\quad(p\ge2s_0-1).$$
     At $s_0=1$ this is the locked Prop LB. Rossell §5.2 gives the matching upper rate $(p_t+1)/\sqrt n$ for the
     Beta-Binomial with $\tau=1$. **So the coded prior is the obstacle for exact posterior-mass selection: it needs
     $s_0=o(\sqrt n)$, with rate $\asymp s_0/\sqrt n$ at best.**
2. **What the literature does instead:** a $p$-power per-variable penalty (CSvdV (2.2) $A_4>1$; YWJ $p^{-\kappa}$ with
   $g\asymp p^{2\alpha}$; NH $n\tau_1^2\sim p^{2+3\delta}$), or a hard size cap (SL $\bar r_n$). Each gives superset mass
   $\lesssim s_0p^{-c}$ and allows $s_0\log p\lesssim n$. None of these devices is in the coded engine.

## L7. Not verified

- Yang & Pati (2017) and Martin et al. (2017), named only through Rossell's summary: UNVERIFIED (not read).
- Rossell's Supplement S3/S11 expressions for the Beta-Binomial: UNVERIFIED (only the main-text §5.2–5.4 was read).
- The Beta-Binomial in Rossell is BB(1,1) (uniform dimension). Ours is Beta$(1,p)$ (geometric(1/2) dimension). For
  supersets with $p_m=p_t+1$ the prior ratios are $(p_t+1)/(p-p_t)$ vs $(s_0+1)/(2p-1-s_0)$, the same order. The
  transfer of Rossell's rate to our prior is DERIVED, not checked in his text.
