# O-1 citation audit for the sparse lower isometry

**USABLE. Cite Oliveira (2016), Theorem 4.1, p. 1183.** The journal multiplier is \(9\). The scout's multiplier \(7\) is correct for arXiv:1312.2903v1, Theorem 3.1, p. 5. Even the journal multiplier gives an error below \(0.310\) wherever the manuscript allows \(1/2\). The proof below uses the published theorem. [Journal PDF, p. 1183](https://link.springer.com/content/pdf/10.1007/s00440-016-0738-9.pdf#page=9) · [arXiv PDF, p. 5](https://arxiv.org/pdf/1312.2903v1#page=5)

## Primary-source statement and numbering

In the preprint, the random matrices “are i.i.d. random positive semidefinite matrices whose coordinates have bounded second moments.” Its conclusion, transcribed in the paper's notation, reads

> \[
> \mathbb P\!\left(\forall v\in\mathbb R^p:\ v^T\widehat\Sigma_n v\ge
> \left(1-7h\sqrt{\frac{p+2\ln(2/\delta)}{n}}\right)v^T\Sigma v\right)\ge1-\delta .
> \]

The table links the complete original wording. For the full mathematical statement in common notation, let \(A_i\in\mathbb R^{d\times d}\) have the stated properties, put \(\Sigma=E A_1\) entrywise and \(\widehat\Sigma_n=n^{-1}\sum_{i=1}^n A_i\), and assume there is an \(h\in(1,\infty)\) such that
\[
\big[E(v^\top A_1v)^2\big]^{1/2}\le h\,v^\top\Sigma v
\quad\text{for all }v\in\mathbb R^d .
\]
For every \(\delta\in(0,1)\), the conclusion is
\[
\Pr\!\left(\forall v\in\mathbb R^d,\quad v^\top\widehat\Sigma_n v
 \ge \left[1-Kh\sqrt{\frac{d+2\ln(2/\delta)}{n}}\right]v^\top\Sigma v\right)\ge1-\delta .
\]

| Primary source | Location of verbatim statement | \(K\) | Equation numbers |
|---|---|---:|---|
| arXiv:1312.2903v1, submitted 10 December 2013 | [Theorem 3.1, §3, p. 5](https://arxiv.org/pdf/1312.2903v1#page=5) | 7 | The theorem displays are unnumbered. The rank-one moment assumption is (3), p. 2, repeated as (9), p. 6. |
| *Probability Theory and Related Fields* 166 (2016), 1175–1194 | [Theorem 4.1, §4, p. 1183](https://link.springer.com/content/pdf/10.1007/s00440-016-0738-9.pdf#page=9) | 9 | The theorem displays are unnumbered. The published rank-one Theorem 1.1, pp. 1176–1177, gives hypothesis (3), conclusion (4), and the equivalent sufficient sample size \(81h^2[d+2\ln(2/\delta)]/\varepsilon^2\). |

The published theorem specifies self-adjoint PSD matrices. Its proof explicitly covers singular \(\Sigma\) in §4.1, p. 1184. The arXiv submission history lists only v1, so no arXiv revision has the journal numbering. The published and preprint titles also differ. [Published proof, p. 1184](https://link.springer.com/content/pdf/10.1007/s00440-016-0738-9.pdf#page=10) · [arXiv version history](https://arxiv.org/abs/1312.2903) · [Publisher record](https://doi.org/10.1007/s00440-016-0738-9)

## Applying the theorem under the manuscript hypotheses

Fix a support \(T\) of size \(q'=\min(p,q)\). Population standardisation \(\zeta_j=(x_j-Ex_j)/\operatorname{sd}(x_j)\) is deterministic, so the \(n\) rows stay independent and identically distributed. Their coordinates have mean zero and variance one, hence \(L\ge1\) by A4 on one coordinate and Lemma A2:scalar(iii). Set \(d=q'+1\), \(w_i=(1,\zeta_{i,T}^\top)^\top\), and \(A_i=w_iw_i^\top\). These matrices are i.i.d., symmetric and PSD. Their mean is the **second moment** \(\Sigma_T=\operatorname{diag}(1,\Gamma_T)\). The first coordinate contributes exactly the square of the intercept.

For \(v=(a,u_T^\top)^\top\), let \(Y=u_T^\top\zeta_T\), \(\sigma^2=EY^2\), \(X=a+Y\), and \(m=EX^2=a^2+\sigma^2=v^\top\Sigma_Tv\). The zero extension of \(u_T\) is \(q\)-sparse. For an independent fair sign \(\epsilon\), A4 at both signs of \(\lambda\) gives
\[
E e^{\lambda\epsilon X}
=\tfrac12(e^{\lambda a}Ee^{\lambda Y}+e^{-\lambda a}Ee^{-\lambda Y})
\le \cosh(\lambda a)e^{L^2\sigma^2\lambda^2/2}
\le e^{L^2m\lambda^2/2}.
\]
The last step uses \(\cosh t\le e^{t^2/2}\) and \(L\ge1\). For \(m>0\), A2:scalar(ii) with \(k=2\) yields
\[
E X^4=E(\epsilon X)^4\le 2(2!)(2L^2m)^2=16L^4m^2 .
\]
For \(m=0\), \(X=0\) almost surely. Thus \(\{E(v^\top A_i v)^2\}^{1/2}\le4L^2 v^\top\Sigma_Tv\) in every direction, and \(h=4L^2>1\). Taking coordinate directions gives finite fourth moments for \(w_{ij}\), and Cauchy–Schwarz gives \(E(A_i)_{jk}^2\le(Ew_{ij}^4 Ew_{ik}^4)^{1/2}<\infty\). Singular \(\Gamma_T\) is admissible. Indeed, on a finite basis of \(\ker\Sigma_T\), the corresponding \(v^\top w_i\) vanish almost surely for all \(i\). The published range reduction therefore applies, and using the ambient \(d\) only enlarges the error bound. [Oliveira, §4.1, p. 1184](https://link.springer.com/content/pdf/10.1007/s00440-016-0738-9.pdf#page=10)

The random intercept used in empirical centring comes **after** the simultaneous inequality. Taking \(a=-u_T^\top\bar\zeta_T\) gives \(u_T^\top\widehat\Sigma_T^\zeta u_T\ge\frac12[(u_T^\top\bar\zeta_T)^2+u_T^\top\Gamma_Tu_T]\) for the centred covariance with divisor \(n\). Sample standardisation then enters through \(G_T=n\Theta_T\widehat\Sigma_T^\zeta\Theta_T\) on retention, as in A0e_design. Thus neither the dependent sample-centred rows nor the random sample standard deviations enter Oliveira's i.i.d. hypothesis.

## Constants, sample size and design probabilities

Write \(\Lambda=q'\log(ep/q')\), \(z=10^{-5}n/L^4\), \(N_T=\binom p{q'}\), and choose \(\delta=e^{-z}/N_T\) on each support. For every integer \(n\ge\lceil10^5 L^4\Lambda\rceil\), precisely the printed condition, \(z\ge\Lambda\ge q'\ge1\), \(0<\delta<1\), \(d=q'+1\le2z\), and \(\log N_T\le\Lambda\le z\). Consequently
\[
d+2\log(2/\delta)=d+2\log 2+2z+2\log N_T
 \le (6+2\log2)z.
\]
The error \(Kh\sqrt{[d+2\log(2/\delta)]/n}\) is at most \(4K\sqrt{(6+2\log2)10^{-5}}\). This is \(0.240642\) to six decimals for arXiv and \(0.309397\) for the journal. Both are strictly below \(1/2\), including at equality in the sample-size condition. The \(L^2\) in \(h\) cancels the \(L^{-2}\) from \(\sqrt{z/n}\).

Every support of size at most \(q\) is contained in one of the \(N_T\) supports. On each, the simultaneous matrix inequality implies the desired affine inequality with factor \(1/2\). Taking a union bound gives exactly \(N_T\delta=e^{-z}\) as an upper bound on \(P(\mathcal E_2(q)^c)\). The event is the finite intersection of the closed conditions \(\widehat\Sigma_{n,T}-\Sigma_T/2\succeq0\), each a continuous matrix function of the raw sample tested against the PSD cone. This also covers \(q\ge p\), when \(N_T=1\).

In A0e_design, the ordinary design bound remains \(4p e^{-c_1 n/L^4}+e^{-z}\le 5p e^{-z}\) with \(c_1=1/576\). For the enlarged event the corresponding sum is \((4p+1)e^{-c_1 n/L^4}+e^{-z}\le(4p+2)e^{-z}\le5p e^{-z}\) since \(p\ge2\). With \(p\le n^A\) both give \(5n^Ae^{-c_2n/L^4}\). The definition of \(n_B(s,A,L)\) still uses \((C_q\sqrt N+1)(1+A\log N)\le c_2 N/L^4\) for every \(N\ge n_B\), starting at \(n_B\ge3\). The window indices \(n_{C_q M+1},n_{C_q+1}\), the absorption indices \(n_R,n_{A,L}\), and the bounds used by Corollary 3 therefore retain their printed thresholds. The Phase 1A halving of \(c_2\) is unnecessary.

## Drop-in LaTeX proof

~~~latex
\begin{proof}
Put $z=c_2n/L^4$, $N_T=\binom p{q'}$, $\delta=e^{-z}/N_T$. Fix $|T|=q'$ and set
$w_i=(1,\zeta_{i,T}^\top)^\top$, $A_i=w_iw_i^\top$, $\Sigma=EA_i=\operatorname{diag}(1,\Gamma_T)$.
For $v=(a,u^\top)^\top$ put $Y=u^\top\zeta_T$, $X=a+Y$, $m=EX^2=v^\top\Sigma v$. By Lemma~\ref{A2:scalar}(iii), $L\ge1$.
For an independent fair sign $\epsilon$, A4 gives $Ee^{\lambda\epsilon X}\le\cosh(\lambda a)e^{L^2\lambda^2EY^2/2}\le e^{L^2m\lambda^2/2}$.
Lemma~\ref{A2:scalar}(ii) yields $EX^4\le16L^4m^2$ (also for $m=0$, when $X=0$ a.s.).
Thus the i.i.d.\ PSD matrices $A_i$ have square-integrable entries by Cauchy--Schwarz and satisfy the moment hypothesis with $h=4L^2$.
By \citet[Theorem~4.1]{Oliveira2016}, including singular $\Sigma$, with probability at least $1-\delta$,
$n^{-1}\sum_i A_i\succeq(1-9h\sqrt{(q'+1+2\log(2/\delta))/n})\Sigma$.
Since $z\ge q'\log(ep/q')\ge q'\ge1$ and $\log N_T\le z$, the subtracted term is at most
$36\sqrt{(6+2\log2)c_2}<1/2$. Every admissible support lies in such a $T$, so a union bound gives
$P(\mathcal E_2(q)^c)\le N_T\delta=e^{-z}$. The event is measurable as the finite intersection
of the closed conditions $n^{-1}\sum_i A_i-\Sigma/2\succeq0$ over these $T$.
\end{proof}
~~~

## BibTeX

~~~bibtex
@article{Oliveira2016,
  author  = {Oliveira, Roberto Imbuzeiro},
  title   = {The lower tail of random quadratic forms with applications to ordinary least squares},
  journal = {Probability Theory and Related Fields},
  year    = {2016},
  volume  = {166},
  number  = {3-4},
  pages   = {1175--1194},
  doi     = {10.1007/s00440-016-0738-9}
}
~~~

## Applied

The 37-line proof at lines 342--378 of A0t_tools.tex is now 14 lines (342--355). It cites the journal's Theorem 4.1, p. 1183, with multiplier 9. The final sentence proves measurability by a finite intersection of closed PSD conditions on the sample. The old proof had no internal labels or numbered displays, and its callers in A0e, A1 and A2 use the lemma statement. The bibliography gained the single entry Oliveira2016.
