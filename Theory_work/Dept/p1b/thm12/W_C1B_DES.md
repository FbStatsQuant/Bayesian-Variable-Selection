# Commit 1b design estimates

## Scope and savings

Compared with commit `f84be884`, `A0e_design.tex` falls from 217 to 171 source lines (46 saved). The assigned size-check sentence in `A2_thm2.tex` has the same line count and now cites the deterministic cutoff directly at $M=1$. The event definitions, constants and the window and Gram lemmas are byte-identical to that commit.

## Where each estimate is used

| Former estimate | Location and argument |
|---|---|
| (a) | Proof of (P). A4 on coordinate vectors gives the hypotheses of `A2:sampvar` and its $4p\exp(-c_1n/L^4)$ failure bound. |
| (b) | Proof of (P$^+$) handles zero signal variance separately. For positive variance it applies the generic upper tail in `A2:sampvar` to the standardized signal and uses $4n/3\le 2(n-1)$. Proof of (iv) gets energy from the signal event and A6, then gets the coefficient bound from the Gram floor on the support. |
| (c) | Proof of (P) cites `A2:isometry` for measurability of $\mathcal E_2(q)$ and its $\exp(-c_2n/L^4)$ failure bound. The union bounds for the two design events appear in (P) and (P$^+$). |
| (d) | Proof of (P) defines $n_B(s,A,L)$ as the least admissible integer, proves finiteness and independence of $M$, and derives the entropy bound in `eq:B-window-entropy`. |
| (e) | Proof of (iii) applies `lem:B-gram` under A5 to obtain $c_\psi/4\ge g_0$. |
| (f) | Proof of (v) defines $c_D=g_0/(1+g_0)$, multiplies `A2:smoother`(e) along a chain of single additions to give `eq:B-des-dg`, and averages the reciprocal square roots to obtain (ND) for every admissible $m$. |
| (g) | The paragraph immediately after the proof establishes monotonicity and `eq:B-cutoff-window` for $n\ge2$, $M\ge1$, independently of the design event. Both (v)(W) and the Theorem 2 size check use it. |

## Check 2c

```text
replace: -[by~(d).] +[by \eqref{eq:B-window-entropy}.]
delete: -[(b) gives] +[]
delete: -[of~(e)] +[]
delete: -[of~(b)] +[]
replace: -[of~(f),] +[\eqref{eq:B-des-dg}]
delete: -[of~(f),] +[]
```

The lock check passed all 26 protected labels. The private build of the shared working tree produced 188 pages with 0 TeX errors, 0 undefined references or citations, 0 multiply defined labels and 0 BibTeX warnings. The log also reports duplicate PDF destination warnings.

During verification, a concurrent edit introduced a separate roadmap citation to former item (d) in A2. It was flagged to the task manager for redirection to (P) by the writer responsible for that sentence.
