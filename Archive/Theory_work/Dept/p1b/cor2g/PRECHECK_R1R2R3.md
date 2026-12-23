# Corollary 2G, Part I — independent pre-draft review

**R1 — SOUND-WITH-FIXES.** The critical moment works at exactly \(\alpha=1/\varkappa\). The proposed \(\mathfrak q\) bound needs a restriction linking the cutoff \(k\) to the level \(t\). Both intended calls satisfy it. The weak-floor loss is a fixed factor.

**R2 — SOUND.** The population floor gives \(4c\log n\) of squared signal. The full-block noise bound spends at most \(c\log n\), and a weak-floor ridge correction costs \(O(1)\). The published \(C_{\rm sel}\) suffices.

**R3 — SOUND-WITH-FIXES.** Keep the positive cubic remainder in the net union bound. The unused geometric-series factor absorbs it, preserving the coefficient \(8\varkappa\) and the probability budgets.

## 1. Locks and quantifiers

At precheck HEAD `79e2e26d`, the statement, assumptions and remarks have empty diffs from the pod base `aedc6e2a` (main results, §3 assumptions, Appendix B assumptions, B2 result remarks, and signed `b1/COR2G.md`). Both Cor2G Lean statement and proof files have empty diffs against `lean-cor2g-original`. The eight theorem headers in `Proof.lean` also match those in CP1 commit `33887b1f` after newline normalization. `Statement.lean` lines 98–133 give the rate, cutoff and population-floor definitions. This is a check of the current lock and the proposed dependencies before drafting.

- **I(i), Proof lines 29–50.** Fix \((s,A,L,c_\psi,\bar\kappa,K,\varkappa)\), then choose \(c_H,M_0\), then quantify over \(c_w,\bar m\), the laws and \(M\), then choose \(n_0\). Density uses A3–A6, A9″, A10 and the two residual assumptions. The population small-set floor first enters in I(ii).
- **I(ii), lines 60–100.** Choose \(C_{\rm sel}\) after \((s,A,\varkappa)\) alone. After \(L,c_\psi,\bar\kappa,K,\varphi,C_\beta,\varepsilon\), choose **one** \(K_\varepsilon\) for inclusion and exact selection, before \(c_w,\bar m\) and the laws. The starting indices come later. The PIP bound is deterministic on every nonexceptional data set. For \(s=0\) the probabilistic selection hypotheses \(1\le s_0\le s\) are inconsistent, so a positive witness can be chosen separately without taking a maximum over an empty set.
- **II(i), lines 107, 132, 156.** Choose the transfer exponent from the FG-0 cell probabilities and \(C_0\), from \(C_0\) alone for FG-H (before the number of levels), or from the residual law for FJ. Then quantify over the reference constants, laws, \(\eta<\gamma\) and \(M\ge M_0\), followed by the onset. **II(ii), lines 182, 222, 260.** Each family fixes its listed parameters and the ordinary \(C_{\rm sel}(s,A)\) hypothesis, then chooses \(K_\varepsilon,n_\varepsilon\) before the laws (also before the number of levels in FG-H), with the separate window and beta-min onsets as stated. These six declarations concern the uncapped posterior. The Part I interface used by the bridge retains the \(5,10\) bounds below.

Keep the definitions from Part I TeX lines 554–559:
\[
 \vartheta=\tfrac12-A(\varkappa-1)>0,\quad
 j_*=\lceil(A+\tfrac12)s_0/\vartheta\rceil+1,\quad
 C_*=2s_0+3[Aj_*+s_0+\log(j_*+1)+1],
\]
\[
 c_0^\varkappa(s_0,A)=\max\{4\varkappa C_*,32[s_0(A+1)+2]\},\qquad
 C_{\rm sel}(s,A,\varkappa)=4\sqrt{\max_{1\le s_0\le s}c_0^\varkappa(s_0,A)}.
\]
For \(s_0=5,A=2\), the values at \(\varkappa=1\) are \(j_*=26\) and \(C_*=184+3\log27=193.887\ldots\). At \(1.24\), \(j_*=626\), and the same formula gives the printed \(4.7\times10^3\) and \(240\) comparisons.

## 2. R3 — the score event used by both routes

Let \(n\) exceed the A4, A5 and residual (R2) onsets at the single window \(c_w+s\). Set \(q=\lfloor(c_w+s)\log n\rfloor\), \(1\le d\le\min(p,q)\), \(1\le t\le\log^2 n\), and \(x_d=d\log(5p)+d+t\). For a fixed unit net vector \(a\) in a full population-whitened block \(T\), apply SC(a) (Part I lines 208–215) at \(\theta=\sqrt{2x_d/\varkappa}\,a\). Uniformly in \(p\le n^A,d,t\), \(\max x_d=O_{c_w,s,A}(\log^2 n)\), so \(\|\theta\|\le\sqrt n/(4\mathsf b)\) eventually. Chernoff gives
\[
 \Pr(a^\top W_T>\sqrt{2\varkappa x_d})\le e^{-x_d+h_n},\qquad
 h_n=3\mathsf b^3(2\max x_d/\varkappa)^{3/2}/\sqrt n=o(1).
\]
A one-sided half-net gives \(\|W_T\|\le 2\max_a a^\top W_T\). Union over \(5^d\) directions and at most \(p^d\) sets. The score failure costs at most \(e^{-t}e^{h_n}\sum_{d\ge1}e^{-d}=e^{-t}e^{h_n}/(e-1)\le e^{-t}\) eventually. This last inequality pays for the cubic term. The coarser exponent at Part I line 253 by itself gives a factor 16 in the squared radius. With the design event E3 (\(e^{-t}\)) and the two N1′ tests (\(4e^{-t}\), requiring \(640K^4t\le n\)), the intersection \(H_t\) has failure probability at most \(6e^{-t}\). All probabilities here use the joint row law.

For \(D=S_0\cup J\), write \(\Sigma=\operatorname{Corr}(x_D)\). The stacked whitening \(\Lambda\zeta_D=(u_{S_0},u_{D\mid S_0})\) of lines 150–156 satisfies \((\Lambda\Sigma^{1/2})(\Lambda\Sigma^{1/2})^\top=I_{|D|}\). Thus the stacked score is an orthogonal transform of the full score \(W_D\), and its \(j\)-dimensional last block \(W_J\) has norm at most \(\|W_D\|\). For \(s_0=0\) this is equality. Since \(s_0+j\le(s+1)j\) for \(j\ge1\), choose \(R_j^2=C_s(j\log n+t)\ge4j\) with \(C_s\) depending only on \(s,A,\varkappa\). The global envelope \(\max R_j=O_{c_w}(\log n)\) may affect the onset.

PR (Part I lines 268–275) with N1′ and the full-block bounds yields, on \(H_t\),
\[
 \|P_T e\|^2\le\|W_T\|^2+O_{c_w}(\delta_n\log^2 n),\qquad
 \chi_J^2\le\|W_J\|^2+O_{c_w}(\delta_n\log^2 n).
\]
Indeed each score and \(\sqrt n|\bar\varepsilon|\) is \(O_{c_w}(\log n)\). Expansion of either PR square gives the displayed error, uniformly \(o(1)\) since \(\delta_n=O_{c_w}(\log n/\sqrt n)\). This uses only the original one-sided PR. In particular \(8\varkappa x_d+o(1)\le(34+21A)(d\log n+t)\) eventually, by \(\varkappa<3/2\) and \(\log p\le A\log n\). Thus the old \(C_N,C_P,C_x,C_X,C_\star\) suffice for the density steps below \(d_t\).

If deleting (LM), the conditional Gamma upper tail in (D9) still needs its own bound. For \(G\sim\Gamma(\nu,1)\), \(0<u<1\), \(\log E e^{u(G-\nu)}\le\nu u^2/[2(1-u)]\). Set \(b=\sqrt{2t/\nu}\), \(u=b/(1+b)\). Subtracting \(u(\sqrt{2\nu t}+t)\) gives \(-t\) exactly. This works for the nonintegral \(\nu\). The lower and chi-square tails in (D9) retain their existing proofs.

## 3. R1 — critical moment, cutoff and assembly

**Domain of the odds.** First form the design projections and \(y_c=\mu_c+e\) on E3, which ensures retention. These linear-algebra objects exist also for constant responses. For \(D\supseteq S_0,\ |D|\le q\), the residual sum of squares is \(\mathrm{RSS}_D=\|e\|^2-\|P_De\|^2\). On \(H_t\) this is at least \(N-O(\sqrt{nt})-O(q\log n+t)=N(1-o(1))\), by N1′ and PR. Taking \(D=S_0\) proves \(s_y^2\ge1/2\) eventually. Also \(\|\mu_c\|^2\le nM_E\) and \(|\mu_c^\top e|\le\|\mu_c\|\|P_{S_0}e\|=o(n)\), so \(s_y^2\le2(M_E+1)\) eventually. Both bounds cover \(t=\log n\), which is outside the stated density range (2.1). Now \(b>0\) and posterior odds are defined. All uses of indicators below extend the finite sums by zero off \(H_t\).

**Weak-floor bound.** For \(D=S_0\cup J\) use (2.2), (DG) and \(g_0=c_\psi/8\) at \(S_0\), omitting its floor term when \(s_0=0\). Since \(Q_D\ge\mathrm{RSS}_D\),
\[
 \frac{\nu}{2b+Q_D}\le\tfrac12(1+u_n),\quad
 u_n=O_{c_w}(\log n/\sqrt n+\log^2 n/n),\qquad u_n\max R_j^2=o(1).
\]
The extra term in (2.2), including \(n/(n+1)\), is at most \(\rho_w=2(M_E+1)/g_0\). Substitution of the PR estimate gives on \(H_t\)
\[
 B_J:=\ell(D)/\ell(S_0)
 \le 2 e^{\rho_w}\frac{w(s_0+j)}{w(s_0)}
 [c_D(n+1)]^{-j/2}e^{\|W_J\|^2/2},\qquad c_D=g_0/(1+g_0).
\]
The weak floor contributes a bounded, potentially nonvanishing factor. Only the uniform approximation errors in the exponent are \(o(1)\).

**Critical moment.** For \(G\sim N(0,I_j)\), \(\|w\|\le R\), \(R^2\ge2j\), square completion gives
\[
 \int_{\|g\|\le2R} e^{\sqrt\alpha\,g^\top w}\,d\gamma_j(g)
 =e^{\alpha\|w\|^2/2}\Pr(\|G+\sqrt\alpha w\|\le2R)
 \ge \tfrac12 e^{\alpha\|w\|^2/2}
\]
by \(\Pr(\|G\|>R)\le j/R^2\) and \(\sqrt\alpha\le1\). Take \(R=R_j\). Tonelli and positivity allow dropping the truncation indicator inside this bounded-ball integral. SC(a) applies at \(\sqrt\alpha g\), since \(2\sqrt\alpha R_j\le\sqrt n/(4\mathsf b)\) eventually. Its cubic remainder is at most \(24\mathsf b^3 R_j^3/\sqrt n=O_{c_w}(\log^3 n/\sqrt n)\). The quadratic cancels the standard normal density since \(\alpha\varkappa=1\). The result, by shared `A2:chisq`(b) at \(\tau=4R^2\), is
\[
 E[e^{\alpha\|W_J\|^2/2};\,\|W_J\|\le R]
 \le 2e^{o(1)}(2\pi)^{-j/2}\operatorname{vol} B_j(2R)
 \le 2e^{o(1)}(4eR^2/j)^{j/2}.
\]
The SC(c) fallback is valid too: require \(R^2\ge4j,\ R\le\sqrt n/(16\mathsf b)\), use \(\lambda=(1-j/R^2)/\varkappa(R)\), and note \((\alpha-\lambda)R^2/2\le j/2+O(R^3/\sqrt n)\). The strictly subcritical integral then costs \((R^2/j)^{j/2}+e^{-2R^2}\).

**The needed restriction.** Let \(V_k=\sum_{k<j\le\min(\bar m_n,p-s_0)}\Xi_j\). For feasible \(j\), writing \(m_j=\binom{p-s_0}{j}\), (D3) from shared `A2:weights`(c) gives
\[
 m_j [w(s_0+j)/w(s_0)]^\alpha
 \le[2(j+1)^{s_0}2^{-j}]^\alpha p^{(1-\alpha)j}.
\]
Subadditivity for \(0<\alpha\le1\) (equality at \(1\)) and
\(\mathbf 1_{H_t} B_J^\alpha\) bounded by the truncated integrand above give the unrestricted result
\[
 E[(\mathbf 1_{H_t}V_k)^\alpha]\le C\sum_{k<j\le\min(\bar m_n,p-s_0)}
 (j+1)^{s_0}
 [D_0p^{1-\alpha}n^{-\alpha/2}\sqrt{\log n+t/j}]^j .
\]
Here and below \(C,D_0,D\) can be chosen independently of \(c_w\) by absorbing the vanishing errors in the onset. In particular \(C_s\) in the radius controls \(D_0\). An unrestricted replacement of the square root by \(D\sqrt{\log n}\) does not follow: at \(j=1,t=\log^2 n\) the squared radius divided by \(j\) has order \(\log^2 n\). State the simplified lemma for \(t\le(k+1)\log n\), or retain the displayed \(t/j\) until specializing. Both intended calls satisfy the restriction. With
\[
 \mathfrak q=Dp^{1-\alpha}n^{-\alpha/2}\sqrt{\log n},\quad
 \mathfrak q^\varkappa=D^\varkappa r_{n,\varkappa},\quad
 \mathfrak q\le D n^{-\vartheta/\varkappa}\sqrt{\log n}\le\tfrac12 ,
\]
the sum is at most \(CK_{s_0,k}\mathfrak q^{k+1}\), where \(K_{s_0,k}=\sum_{i\ge0}(k+2+i)^{s_0}2^{-i}\).

**Density call.** Use (2.1) and \(k=\lceil16\varkappa t/(\vartheta\log n)\rceil\). This \(k\) can grow with \(n\). Absorb \((j+1)^{s_0}\le2^{sj}\) in the base before summing, so \(2^s\mathfrak q\le n^{-\vartheta/(2\varkappa)}\le1/2\) eventually. The resulting tail is \(\le2C e^{-8t}\). Mapping \(S\) to \(S\cup S_0\), (D11) and multiplicity \(2^{s_0}\) give \(\pi^w(|S|>s_0+k)\le A_nV_k\) on \(H_t\) with \(A_n\le2\cdot4^se^t\) (Part I lines 451–456). Therefore
\(\Pr(H_t, A_nV_k>e^{-t})\le e^{\alpha t}A_n^\alpha\,2Ce^{-8t}\le e^{-t}\) eventually. The far and good terms retain \(e^{-t},3e^{-t}\). Proposition 2.7 has posterior budget \(1+1+3=5\) and data budget \(6+1=7\le10\), in units of \(e^{-t}\). The original \(c_H=1/(4C_\star^2)\), \(M_0\) and \(d_t\) work, including the bridge specialization \(t=M\log n/C_\star^2\). Fixed prefactors are absorbed by the onset uniformly since \(t\ge M_{0\star}\log n\).

**Selection calls.** At \(t=\log n\), Markov gives
\(\Pr(\mathbf1_{H_t}V_k>\Theta\mathfrak q^{\varkappa(k+1)})\le CK_{s_0,k}\Theta^{-\alpha}\) for \(k=0,j_*\). For Lemma 3.5 let \(L_n=(2p)^{s_0}(n+1)^{s_0/2}\) and \(a=\log p/\log n\le A\). In \(L_n\mathfrak q^{\varkappa(j_*+1)}/r_{n,\varkappa}\) the power of \(n\) is
\[
 (a+\tfrac12)s_0-j_*[\tfrac12-a(\varkappa-1)]
 \le(A+\tfrac12)s_0-j_*\vartheta\le-\vartheta .
\]
The remaining factor is at most \(2^{3s/2}D^{\varkappa(j_*+1)}(\log n)^{\varkappa j_*/2}\). For fixed \(s,A,\varkappa\) there are finitely many \(j_*(s_0)\), so the product is at most one eventually. This retains the actual \(p\) in the final rate even for bounded \(p\).

Choose \(\Theta\ge1\) using \(C\max_{1\le s_0\le s,\ k\in\{0,j_*(s_0)\}}K_{s_0,k}\Theta^{-\alpha}\le\varepsilon/3\), and then \(6/n\le\varepsilon/3\) at the onset. On the joint good event \(V_0\le\Theta D^\varkappa r,\ L_nV_{j_*}\le\Theta r\), with \(r=r_{n,\varkappa}\). R2 gives missed-signal mass \(\le2^s[n^{-2}(1+V_0)+L_nV_{j_*}]\). Under beta-min, add \(V_0\) for proper supersets. Since \(n^{-2}\le r\le1\) eventually, a common witness is
\[
 K_\varepsilon=2^s(1+\Theta D^\varkappa+\Theta)+\Theta D^\varkappa .
\]
This witness works before \(c_w,\bar m\) and the laws. Taking the onset also large enough that \(K_\varepsilon r<1/2\) gives the strict majority needed for every HPM tie rule and MPM. Shared `A2:summaries` supplies the deterministic PIP clause independently of this event.

## 4. R2 — population signal and ridge likelihood

Let \(S\in\Omega^w\) miss \(j\in J_n\), \(J'=S\setminus S_0\), \(|J'|\le j_*\), and \(D=S\cup S_0\). Then \(D\ne\varnothing,\ |D|\le q\) and \(D=S_0\cup J'\) is exactly a block covered by A7′\(^{\varkappa}\)(a). Eliminating the free intercept centers the raw residual, and rescaling retained columns by their positive sample standard deviations preserves the fitted space. Thus
\[
 \Delta_S=\min_{a,b_S}\sum_i(x_i^\top\beta-a-x_{i,S}^\top b_S)^2 .
\]
For each competitor the residual is \(a'+w^\top\zeta\), \(w_\ell=\operatorname{sd}(x_\ell)(\beta_\ell-b_\ell)\) on \(D\), with \(b_\ell=0\) off \(S\). Shared `A0e_design` lines 6–13 gives \(\sum_i(a'+w^\top\zeta_i)^2\ge(n/2)[(a')^2+w^\top\operatorname{Corr}(x_D)w]\) simultaneously, including data-chosen competitors. The floor gives \(w^\top\operatorname{Corr}(x_D)w\ge\varphi^2\|w\|^2\ge\varphi^2(b_j^{\mathcal C})^2\) since \(b_j=0\) in the competitor. Membership in \(J_n\) yields
\[
 \Delta_S\ge (C_\beta^2/2)\log(p\sqrt n)\ge (C_\beta^2/4)\log n=4c\log n .
\]
For \(S=\varnothing\) the sole fitted parameter is the intercept, \(P_S=0\), and the same variational identity applies.

Because \(P_D-P_S\) is a subprojection, the full-block estimate at \(t=\log n\) gives
\[
 N_S\le\|P_De\|^2
 \le [8\varkappa\{A(s_0+j_*)+1\}+o(1)]\log n.
\]
The term \((\log5+1)|D|\) in \(x_d\) is bounded on these finitely many dimensions. Since \(\vartheta\le1/2,\ A\ge1\), \(j_*\ge(2A+1)s_0\ge3s_0\). In particular
\[
 4C_*-8[A(s_0+j_*)+1]
 =20s_0+4A(j_*-2s_0)+12\log(j_*+1)+4>0 .
\]
Hence eventually \(N_S\le c\log n\), since \(c>c_0^\varkappa\ge4\varkappa C_*\). The reverse triangle inequality on \((P_D-P_S)y_c\) yields \(V_S\ge(\sqrt{\Delta_S}-\sqrt{N_S})^2\ge c\log n\).

On the proven posterior domain, transfer `A0t:ridgefit` (lines 144–146) to the response scale by multiplying by \(s_y^2\), and to contrast coordinates by the isometry \(U\). The unconditional lower side gives \(Q_S\ge\mathrm{RSS}_S\) also for \(S=\varnothing\). Its upper side at nonempty \(D\) uses (WF) at \(g_0>0\):
\[
 Q_D\le\mathrm{RSS}_D+B_g,\qquad
 B_g=(1+1/g_0)\|y_c\|^2/(n+1)\le2(1+1/g_0)(M_E+1).
\]
This matrix bound applies even when \(D\) exceeds the posterior cap. Since \(\mathrm{RSS}_S-\mathrm{RSS}_D=V_S,\ \mathrm{RSS}_D\le\|e\|^2\), we have \(Q_S-Q_D\ge c\log n-B_g\) and \(0<2b+Q_D\le N+O(\sqrt{n\log n})+O(1)\le2N\) eventually. Write \(B\) for the fixed upper bound on \(B_g\). By monotonicity and \(\nu\ge n/2\),
\[
 \nu\log\left(1+\frac{Q_S-Q_D}{2b+Q_D}\right)
 \ge \frac n2\log\left(1+\frac{c\log n-B}{2N}\right)
 =(c/4+o(1))\log n\ge(c/8)\log n.
\]
Only the deterministic lower comparator is expanded, which permits arbitrarily large \(V_S\). The weight/determinant cost is \(\le(2p)^{s_0}(n+1)^{s_0/2}\le n^{(A+1)s_0}\) eventually by (D2)–(D3). Therefore \(\ell(S)/\ell(D)\le n^{(A+1)s_0-c/8}\le n^{-2}\) with strict room from \(c>32[(A+1)s_0+2]\). The fixed ridge loss and the strict margins are uniform over \(1\le s_0\le s\).

## 5. Boundary and onset checks

- All small-error envelopes above use fixed \(c_w>0\), \(q\le(c_w+s)\log n\), \(2\le p\le n^A\) and \(t\le\log^2 n\). SC(a) onsets, \(\delta_n\log^2 n\to0\), and the residual-energy and positivity tests may depend on \(c_w\). The fixed-dimensional selection margins can be maximized over \(1\le s_0\le s\). No step requires uniformity as \(\vartheta\downarrow0\).
- At \(\varkappa=1\), the ball is truncated at the critical power one, finite-sum subadditivity is equality, \(\vartheta=1/2\) and \(r=\sqrt{\log n/n}\). For density with \(s_0=0\), the empty score and signal vanish, the extra term in (2.2) is zero, and (D3) allows \(s_0=0\). No population floor on an empty block is needed.
- Take \(n\ge2s,\ c_w\log n\ge s,\ q\ge\max(1,s)\). At either cap endpoint \(s\le\bar m_n\le\lfloor c_w\log n\rfloor\), \(S_0\in\Omega^w\) and \(|S_0\cup J|\le s_0+\bar m_n\le q\) for the retained comparison terms. The auxiliary \(\ell(S_0\cup J)\) is defined algebraically even if the union exceeds the cap. Apply (D3) only when \(j\le p-s_0\). Empty tails (including \(k\ge\bar\jmath\) or \(p=s_0\)) have value zero. If \(d_t\) exceeds the cap, the large-size posterior mass is zero.
- For \(J_n=\varnothing\), inclusion has probability one on every defined posterior. Exceptional data are already included in \(H_t^c\). Under A7′(b) at its onset, \(J_n=S_0\). These endpoint conventions preserve the Lean failure events and the manuscript rates.
