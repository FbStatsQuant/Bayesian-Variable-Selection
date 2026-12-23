# Citation verification for Corollary 2G, Part II (FJ)

**USABLE.** Keep Step (2a) and replace (2b)–(2e) with the block argument below. For every \(n\ge6\), it gives \(4eM_3\) for the density of \((T_n,V_n)\) and \(4\sqrt2\,eM_3\) for that of \((t,v)\).

## Published result

S. G. Bobkov and G. P. Chistyakov, “Bounds on the Maximum of the Density for Sums of Independent Random Variables,” *Journal of Mathematical Sciences* **199**, no. 2 (May 2014), 100–106. DOI 10.1007/s10958-014-1836-9. The English journal pagination places Corollary 2 and its equation (4) on p. 100. [Publisher record](https://link.springer.com/article/10.1007/s10958-014-1836-9) · [Author-hosted paper, p. 100](https://www-users.cse.umn.edu/~bobko001/papers/2014_JMS-199_BC_Max.density.pdf#page=1)

> **Corollary 2.** Assume that independent vectors \(X_k\) in \(\mathbb R^d\) satisfy the estimate \(M(X_k)\le M,\quad 1\le k\le n\). Then
> \[
> M(a_1X_1+\cdots+a_nX_n)\le e^{d/2}\,M \tag{4}
> \]
> for any \(a_k\in\mathbb R\) such that \(a_1^2+\cdots+a_n^2=1\).

Here \(M(X)\) denotes the essential supremum of the Lebesgue density, with value \(+\infty\) for a law lacking a density. The corollary requires independence and a common finite density bound. The vectors may have different laws and arbitrary dependence among their own coordinates. It imposes no moment, centering, covariance or smoothness condition. For \(m\) vectors in dimension two, equal weights \(m^{-1/2}\) give \(eM\) for the normalized sum, equivalently \(eM/m\) for the unnormalized sum. [Corollary 2 and definition of \(M\), p. 100](https://www-users.cse.umn.edu/~bobko001/papers/2014_JMS-199_BC_Max.density.pdf#page=1)

## Application under (FJ)

The i.i.d. rows in Part II give independent residuals \(U_i\). Under (FJ), \(U_i\) has a fixed bounded density \(f\), so \(M_f=\|f\|_\infty\) is uniform in \(n\). The single vector \(\xi_i=(U_i,U_i^2-1)\) lies on a parabola. Step (2a) supplies the required planar density by grouping three rows. In its polar coordinates the product density is at most \(M_f^3\), angular integration contributes \(2\pi\), and \(r\,dx\,dr=ds\,dq/(2\sqrt3)\). Centering the sum of squares translates the second coordinate by \(-3\). Thus each disjoint, unnormalized triple sum has density bounded by \(M_3=\pi M_f^3/\sqrt3\). Bounded support also enters Step 4's tail estimate. [Assumption (FJ)](../../../../Manuscript/jrssb_draft/sections/03_assumptions.tex#L277) · [Appendix, Steps 1 and 2](../../../../Manuscript/jrssb_draft/appendix/A4_cor2g_part2.tex#L272)

## Ready-to-paste proof after (2a)

Introduce \(\xi_i\) as in the current Step 2 before (2a). The following paragraph replaces (2b)–(2e) and the concluding formula for \(C_p^{\rm FJ}\).

~~~tex
Write $n=3m+r$ with $m=\lfloor n/3\rfloor$ and $0\le r\le2$.
The disjoint triple sums $Y_j:=\sum_{i=3j-2}^{3j}\xi_i$, $1\le j\le m$,
are independent and each has a density bounded by $M_3$ by (2a).
The density bound for weighted sums of independent vectors
\citep[Corollary~2, eq.~(4), p.~100]{BobkovChistyakov2014}, with $d=2$
and all weights $m^{-1/2}$, gives a density bounded by $eM_3$ for
$m^{-1/2}\sum_{j=1}^mY_j$. Scaling this vector by $\sqrt{m/n}$ multiplies
its density supremum by $n/m=3+r/m\le4$ for $n\ge6$, since $m\ge2$.
Choose a version $h$ of the scaled density bounded everywhere by $4eM_3$.
The independent remainder $R:=n^{-1/2}\sum_{i=3m+1}^n\xi_i$ is zero
when $r=0$. Thus $(T_n,V_n)$ has density $x\mapsto\E[h(x-R)]\le4eM_3$.
By Step~1, $(t,v)$ has density bounded by $C_p^{\rm FJ}:=4\sqrt2\,eM_3$.
~~~

The expectation formula holds for every remainder law, including the point mass at zero and the one-row law on the parabola. The factor \(4\) is attained in the ratio \(n/m\) at \(n=8\). The factor \(\sqrt2\) comes from Step 1's inverse Jacobian, \(\sqrt{2(n-1)/n}\le\sqrt2\). The resulting \(C_p^{\rm FJ}\) depends only on the law of \(U\), as required in Step 5.

## BibTeX

~~~bibtex
@article{BobkovChistyakov2014,
  author  = {Bobkov, S. G. and Chistyakov, G. P.},
  title   = {Bounds on the Maximum of the Density for Sums of Independent Random Variables},
  journal = {Journal of Mathematical Sciences},
  year    = {2014},
  volume  = {199},
  number  = {2},
  pages   = {100--106},
  doi     = {10.1007/s10958-014-1836-9}
}
~~~
