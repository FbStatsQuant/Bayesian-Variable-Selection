# Independent check of the switched-null example

The strict inequality in the joint memo is sufficient. In fact the conditional Gaussian maximum gives a negative \(\log\log p\) term at equality. The threshold concerns the **best single addition**. It does not determine the full posterior at or below equality.

## Population calculation

The claim checked is [joint memo:16](/home/fb31/.t3/worktrees/Bayesian-Variable-Selection/t3-ab93cc84-b2776f4d6c98677c/Theory_work/Dept/a6_snr/gauss/GAUSS_JOINT_2026-12-01.md:16), with the law in [adviser report:31–39](/home/fb31/.t3/worktrees/Bayesian-Variable-Selection/t3-ab93cc84-b2776f4d6c98677c/Theory_work/Dept/a6_snr/gauss/GAUSS_REVIEW_ASTRA_2026-12-01.md:31). Take independent rows and independent \(B,w,e,(z_j)_{1\le j\le m}\) within each row, with the Bernoulli and normal laws specified there. Take \(p=\lfloor n^A\rfloor,\ m=p-1\), a deterministic candidate set and any **fixed finite \(b\ne0\)**. Write \(D=\operatorname{diag}(B_i)\), \(q=1/4,\delta=1/2\), \(v=q+(1-q)\delta^2=7/16\), \(\rho=1/v=16/7\).

- All predictors have mean zero and variance one. Distinct covariances vanish by independence and centring of the normal factors, even though the nulls share their switch. Since \(E(u\mid B,w,z)=0\), projection with intercept gives intercept zero, coefficient \(b\) on \(w\), zero elsewhere, and residual variance \(v\). The identity covariance makes this minimizer unique. Minimizing the expected negative Gaussian log score over the working variance gives the mean squared projection error \(v\) (differentiate \(\log t+v/t\)). Thus \(S_0^{\mathcal C}=\{w\}\), A10 holds with \(s_{\mathcal C}=1\), and \(b_w^{\mathcal C}=|b|/\sqrt v\). [Lock:47–53](/home/fb31/.t3/worktrees/Bayesian-Variable-Selection/t3-ab93cc84-b2776f4d6c98677c/Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md:47), [lock:214](/home/fb31/.t3/worktrees/Bayesian-Variable-Selection/t3-ab93cc84-b2776f4d6c98677c/Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md:214), [lock:351–363](/home/fb31/.t3/worktrees/Bayesian-Variable-Selection/t3-ab93cc84-b2776f4d6c98677c/Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md:351).
- A3 holds eventually for fixed \(A\ge1\). A linear combination with weights \((a,h)\) has conditional variance \(a^2+B\|h\|^2/q\), at most \((a^2+\|h\|^2)/q\). Its conditional normal mgf therefore proves A4 in every dimension with \(L=q^{-1/2}=2\). Every nonempty population correlation submatrix is identity, giving A5 with \(c_\psi=1\) and A7′(a) with \(\varphi=1\). New A6 holds with \(\bar\kappa=b^2/v\). For any fixed \(C_\beta>C_{\rm sel}(1,A)\), \(|b|/\sqrt v\) eventually exceeds \(C_\beta\sqrt{\log(p\sqrt n)/n}\), giving A7′(b). If \(\bar\kappa\) is prescribed, choose \(0<|b|\le\sqrt{\bar\kappa v}\). [Lock:89–104](/home/fb31/.t3/worktrees/Bayesian-Variable-Selection/t3-ab93cc84-b2776f4d6c98677c/Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md:89), [lock:110](/home/fb31/.t3/worktrees/Bayesian-Variable-Selection/t3-ab93cc84-b2776f4d6c98677c/Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md:110), [lock:125–133](/home/fb31/.t3/worktrees/Bayesian-Variable-Selection/t3-ab93cc84-b2776f4d6c98677c/Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md:125).
- For \(m\ge1\), \(B=1_{\{\sum_j x_j^2>0\}}\) almost surely, since a normal vector of positive dimension has no atom at zero. The independent \(e\) therefore gives \(u\mid x_{\mathcal C}\sim N(0,B+(1-B)\delta^2)\). A9′ has the stipulated sampling scheme, nonsingular covariance and positive pooled variance. Its fixed conditional Gaussian law fails. In its literal marginal-plus-independence formulation **both** independence and marginal \(N(0,v)\) fail. Indeed \(Eu^4=3E[(B+(1-B)\delta^2)^2]>3v^2\) by strict variance positivity of the switch. Full-model A1 and fixed-dimension A8 are not separate hypotheses of this corollary. [Lock:180–189](/home/fb31/.t3/worktrees/Bayesian-Variable-Selection/t3-ab93cc84-b2776f4d6c98677c/Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md:180), [lock:351–363](/home/fb31/.t3/worktrees/Bayesian-Variable-Selection/t3-ab93cc84-b2776f4d6c98677c/Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md:351).

## Finite-sample reduction and simultaneous bounds

The implementation computes the sample SD of the response, the retained dimension, the prior and the model score as specified. [Preprocessing:111–127](/home/fb31/.t3/worktrees/Bayesian-Variable-Selection/t3-ab93cc84-b2776f4d6c98677c/Scripts/SMC_BVS/core/v3_preprocess.R:111), [cap and prior:40–70](/home/fb31/.t3/worktrees/Bayesian-Variable-Selection/t3-ab93cc84-b2776f4d6c98677c/Scripts/SMC_BVS/core/cpp/v3_score.h:40), [factorization and score:192–223](/home/fb31/.t3/worktrees/Bayesian-Variable-Selection/t3-ab93cc84-b2776f4d6c98677c/Scripts/SMC_BVS/core/cpp/v3_score.h:192).

Use \(P\) for projection onto \(\operatorname{span}(1,w)\), \(M=I-P\), \(C=I-11^\top/n\), raw column \(h_j=D z_j/\sqrt q\), \(r=Mu\), \(d_j=h_j^\top M h_j\), and \(T=\|Dr\|^2/q\). Conditional on \(\mathcal F=(B,w,u)\), \(h_j^\top r=\sqrt T\,Z_j\), where on \(T>0\) the \(Z_j\) are independent standard normals. This follows by taking the *same fixed linear functional* of independent normal vectors given \(\mathcal F\). Define independent standard normals conditionally on \(T=0\) if needed. The fitted RSS gain on adding \(j\) is exactly \(\Delta_j=(h_j^\top r)^2/d_j\) whenever \(d_j>0\), by projection onto \(Mh_j\). This denominator can depend on \(Z_j\).

Here and below constants in bounds can depend on \(A,b,q,\delta\) but not on \(j,n\). The following event construction gives errors small enough even to retain the constant scale of the extreme-value limit. Put \(k=\sum B_i,\ t=(A+5)\log n,\ H=\sqrt{nt}+t\). Impose the following bounds for large \(n\).

1. \(|k-nq|\le\sqrt{nt}\). For \(I=\{i:B_i=1\}\) and its complement require \(|\sum_{i\in I}e_i^2-|I||\le 2\sqrt{nt}+2t\) on each group. Also require \(\|w\|^2\le n+2\sqrt{nt}+2t\) and \(\|Pu\|^2\le 2+2\sqrt{2t}+2t\).
2. For every null require \(|q\|h_j\|^2-k|\le 2\sqrt{nt}+2t\), \(q\|P h_j\|^2\le 2+2\sqrt{2t}+2t\), and \(Z_j^2\le 2t\).

For the binomial count, Chernoff gives failure at most \(2e^{-2t}\) (the centred Bernoulli log mgf has second derivative at most \(1/4\)). For a chi-square with \(d\) degrees of freedom, the mgf \((1-2s)^{-d/2}\) and exponential Markov give tails at most \(e^{-t}\) above \(d+2\sqrt{dt}+2t\) and below \(d-2\sqrt{dt}\) (optimize in \(s\), or bound the centred log mgf by \(ds^2/(1-2s)\) for \(0<s<1/2\) and by \(ds^2\) for \(s<0\)). The group norms are chi-square given \(B\), as are \(q\|h_j\|^2\) with \(k\) degrees. Given \(w,B\), both \(Pu\) and \(\sqrt q P h_j\) have normal covariance bounded by \(P\), hence squared norms dominated by \(\chi^2_2\) by diagonalization. The normal Chernoff bound gives \(P(Z_j^2>2t)\le2e^{-t}\) conditionally. A union bound gives failure \(O((m+1)e^{-t})=O(n^{-5})\) without conditioning on any norm of a null to derive its score law.

On this event \(\|u\|^2=nv+O(H)\), \(\|Y\|^2\le2b^2\|w\|^2+2\|u\|^2=O(n)\), and the singleton raw RSS \(\|r\|^2=nv+O(H)\). Also \(\|Du\|^2=nq+O(H)\). Since \(Dr=Du-DPu\), the change in this last squared norm is at most \(2\|Du\|\|Pu\|+\|Pu\|^2=O(H)\). Thus \(T=n+O(H)\). Uniformly \(d_j=\|h_j\|^2-\|P h_j\|^2=n+O(H)\). For \(n\) large all nulls are retained, \(w,Y\) are nonconstant almost surely by their continuous distributions, and the cap permits size two. On these events
\[
\max_j|\Delta_j-Z_j^2|\le C tH/n,\qquad \max_j\Delta_j=O(t).
\]
In fact all nulls survive almost surely conditional on \(k>0\) for \(n\ge2\); the exceptional \(k=0\) has probability \((1-q)^n\).

## Exact posterior odds

Work with \(Y_c=CY,\ s_y^2=\|Y_c\|^2/(n-1)\), standardized retained design \(X\), \(G_S=X_S^\top X_S\). Use \(Q_S^c=s_y^2 Q_S\), so the additive inverse-gamma term is **\(2b_0s_y^2\)** on the raw response scale, \(2b_0\) on the standardized scale, and \(\nu=n/2+0.01\) on both. [Coded target:18–29](/home/fb31/.t3/worktrees/Bayesian-Variable-Selection/t3-ab93cc84-b2776f4d6c98677c/Theory_work/Wave3/W3-POST/STATEMENT.md:18), [L-SCORE:13–24](/home/fb31/.t3/worktrees/Bayesian-Variable-Selection/t3-ab93cc84-b2776f4d6c98677c/Theory_work/Dept/wave2/shared/L-SCORE.md:13), [L-SCORE:29–35](/home/fb31/.t3/worktrees/Bayesian-Variable-Selection/t3-ab93cc84-b2776f4d6c98677c/Theory_work/Dept/wave2/shared/L-SCORE.md:29).

Write \(S=\{w\}\), \(S_j=S\cup\{j\}\). The prior ratio is \(\binom{2p-1}1/\binom{2p-1}2=1/(p-1)=1/m\). For the pair the sample correlation satisfies
\[
|\widehat r_{wj}|\le\|P h_j\|/\|C h_j\|=O(\sqrt{t/n}),
\]
since the centred unit direction of \(w\) belongs to the range of \(P\) and \(\|C h_j\|^2\ge d_j\). The pair Gram eigenvalues are \((n-1)(1\pm\widehat r_{wj})\), uniformly between \(n/2\) and \(2n\) eventually, and the singleton eigenvalue is \(n-1\). Each determinant factor equals \((n+1)[1-n/((n+1)(1+\lambda))]\); thus \(-\tfrac12\log(D_{S_j}/D_S)=-\tfrac12\log n+O(1/n)\) uniformly. [L-SCORE:46–51](/home/fb31/.t3/worktrees/Bayesian-Variable-Selection/t3-ab93cc84-b2776f4d6c98677c/Theory_work/Dept/wave2/shared/L-SCORE.md:46).

Let \(P_U\) now denote projection onto the centred columns indexed by \(U\) and let \({\rm RSS}_U=\|(I-P_U)Y_c\|^2\). On each fitted eigenvector the difference \(Q_U^c-{\rm RSS}_U\) weights its squared fitted response by
\[
1-\frac{n\lambda}{(n+1)\lambda+1}
=\frac1{n+1}+\frac{n}{(n+1)((n+1)\lambda+1)}.
\]
The second weight is \(O(n^{-2})\) uniformly, hence the difference equals \(\|P_UY_c\|^2/(n+1)+O(1/n)\) for \(U=S,S_j\). The fitted energy increases by \(\Delta_j\). Consequently \(Q_S^c-Q_{S_j}^c=\Delta_j+O((t+1)/n)\) uniformly, a sharper cancellation than bounding each ridge correction by a constant. Also \(s_y^2=O(1)\), so \(V=2b_0s_y^2+Q_S^c=nv+O(H+1)\). For \(a_j=(Q_S^c-Q_{S_j}^c)/V=O(t/n)\), \(|-\log(1-a_j)-a_j|\le2a_j^2\) eventually. This gives the simultaneous estimate
\[
\max_j\left|\log\frac{\Pi(S_j\mid D_n)}{\Pi(S\mid D_n)}
+\log m+\tfrac12\log n-\frac{\rho}{2}Z_j^2\right|
\le C\{tH/n+t^2/n+(t+1)/n\}=o(1).
\]
The \(tH/n\) term covers both the random pooled variance and the denominator of the projection gain. The bound permits maximizing the **posterior odds** directly even when the maximizing index differs from the largest-score index.

## Maximum, boundary and convergence

For \(x_m=2\log m-\log\log m+y\), integration by parts in the normal tail gives \(P(Z^2>x)\sim\sqrt{2/\pi}\,x^{-1/2}e^{-x/2}\). Hence \(mP(Z^2>x_m)\to\pi^{-1/2}e^{-y/2}\). The conditional product law gives \(\Pr(\max_j Z_j^2\le x_m)\to\exp(-\pi^{-1/2}e^{-y/2})\). With \(G_m=\max_j Z_j^2-2\log m+\log\log m\), the best log odds are
\[
(\rho-1)\log m-\tfrac12\log n-\tfrac{\rho}{2}\log\log m+\tfrac{\rho}{2}G_m+o_P(1),
\]
where \(G_m\) has the preceding limit law. Thus the best odds diverge in probability for \(A(\rho-1)>1/2\), and \(\Pi(S\mid D_n)\le(1+\max_j\Pi(S_j\mid D_n)/\Pi(S\mid D_n))^{-1}\to0\) in probability. The strict case even holds almost surely under any joint coupling of the experiments over \(n\): choose \(\eta>0\) small enough that \(A(\rho(1-\eta)-1)>1/2\). The probability that \(\max Z_j^2<2(1-\eta)\log m\) is at most \(\exp[-c m^\eta/\sqrt{\log m}]\) by the same tail bound. This and the event-failure bound above are summable, so the required eventual lower bound follows by Borel–Cantelli.

For \(\rho=16/7\), the critical exponent is \(7/18\), below the stipulated \(A\ge1\). At \(A=1\) the leading coefficient is \(11/14\) on \(\log n\). Formally allowing other positive growth exponents, or varying \(q,\delta\) with fixed values in \((0,1)\), at equality the best log odds go to \(-\infty\) in probability at the \(-(\rho/2)\log\log m\) scale; below it they go to \(-\infty\) at the \(\log n\) scale. Neither converse proves recovery by the full posterior. An upper bound \(p\le n^A\) alone does not give the failure threshold: the actual \(\log(p-1)\) enters the formula. No numerical experiment is needed for these conclusions.

**TRUE**
