# Corollary 2G, Part II proof handoff

Against the 512-line Part II at commit bc91dd01, the revised file has 425 lines, a net saving of 87. Ranges are inclusive physical TeX lines. Each changed block is counted once.

| Item | Old lines | New lines | Lines saved | Step map and labels |
|---|---:|---:|---:|---|
| P6 transfer | 69–79 | 69–81 | −2 | Transfer (i) treats nonpositive $\chi'$ directly. Positive-exponent and selection failure events include $\mathsf F$. Transfer (ii) records inclusion for empty $J_n$. `A4:propTransfer` stays. |
| P4 density comparison and tails | 134–242 | 136–205 | 39 | The common-kernel comparison still uses $(t,v)$. Old Steps 2 and 3 become the two halves of `A4:lemRatio`. Old Step 4(1)–(3) become the three paragraphs of `A4:lemTail`, with Hoeffding cited at each use. Step 5 optimises the same bound, including at zero reference probability. |
| P3 FJ density | 272–314 | 235–256 | 21 | Step (2a) stays verbatim. Old Steps (2b)–(2e) become new Step (2b), which groups independent triples, rescales in dimension two and convolves the independent remainder. The paragraph retains `A4:fj`. |
| P4 calls from FJ | 316–325 | 258–267 | 0 | FJ Step 3 uses the reference half of the ratio proof at $k=0$. Step 4 cites Hoeffding and the identity for $v$. Step 5 keeps its original exponent. |
| P5 size bridge | 332–384 | 274–308 | 18 | Old reference and transfer size lemmas (342–368) become the opening of the bridge proof (291–299). The two cap arguments follow at 301–308. `A4:bridge` and `A4:propBridge` stay. |
| P6 fourth moment | 425–432 | 349–358 | −2 | For density failure, first take a limsup at fixed $R$, then send $R$ to infinity. For the two selection failures, choose $R$, the reference error level, and finally $n$ in that order. No label changes. |
| P5 Student witness | 437–448 | 363–368 | 6 | One integral for the scaled Student density, followed by the maximum of the independent observations. The original $n^{-1/2}$ lower bound and its constant survive. No label changes. |
| P5/P6 Proposition B-R2 | 451–512 | 371–425 | 7 | Old rows (2) become (1), with nonconstancy proved first. Old columns (3) become (2), using E3 at sparsity two. Old score (1) becomes (3) on the simultaneous retention event. Steps (4)–(6) keep the Gaussian maximum, uniform score expansion and posterior conclusions. `A4:counter`, `A4:propCounter`, `A4:score`, `A4:chimaxj` stay. |

## Checks on proof dependencies

- In P4 the upper density bound is obtained conditionally on $(W,V)$ and then averaged over $V$ given $W$. The reference lower bound holds for every design rank. The design event is needed only for the unconditional tail of $t$. The $640$ to $1138$ calculation, $\chi=c_t/(5+c_t)$, $n_K=64(k+1)^2$ and the witnesses for $C_K,c_K$ use only the four family parameters.
- Transfer (ii) retains $(\varepsilon/2C_K)^{1/\chi}$ under (K). The fourth-moment proof chooses its reference level after fixing $R$. The bridge includes exceptional data in the reference and transferred size failures. It uses Proposition 2.7 at $t=4c_HM\log n$, with posterior loss $5e^{-t}$ and failure probability $10e^{-t}$.
- In B-R2, A4 and identity covariance come from part (a). E3 at $(2,\log n)$ gives the simultaneous pair covariance bound once $\delta_n(2,\log n)\le1/8$. Thus every candidate survives before the factor $1/(p-1)$ is used. The conditional Gaussian maximum uses only the row sigma-field. Both the maximum estimate and the design event hold with probability tending to one. The exponent remains $A(v-1)-1/2$, including $3/2$ at $A=1$, $v=3$.
- A manuscript-wide TeX search found no external uses of the six removed labels `A4:lemDens`, `A4:lemLow`, `A4:step3`, `A4:lemHoef`, `A4:lemSZ`, `A4:lemSZK`. The sole new label is `A4:lemRatio`. `A4:step2` now identifies the combined Steps 2–3. The equation anchors `A4:gam`, `A4:chimax` and the external link from `B_assumptions.tex` to `A4:propCounter` remain. No Lean changes were needed.

## P3 density constants and citation

The planar density witness changes from $\bar p=I_{\rm FJ}/(2\pi)^2$ to $4eM_3$, where $M_3=\pi\|f\|_\infty^3/\sqrt3$ as before. The corresponding witness $C_p^{\rm FJ}$ changes from $\sqrt2 I_{\rm FJ}/(4\pi^2)$ to $4\sqrt2\,eM_3$. The only downstream use of $C_p^{\rm FJ}$ is FJ Step 5, through the coefficient $C_p^{\rm FJ}/c_g$ of $e^{5R^2}G_n^H(B)$. This changes the numerical witness available for the existential prefactor $C_K$. The tail bound, the exponent $\chi=c_t^{\rm FJ}/(5+c_t^{\rm FJ})$, the sample thresholds and the transfer formula $(\varepsilon/2C_K)^{1/\chi}$ retain their stated forms.

The active manuscript has no remaining citation to `Teschl2014`. The bibliography retains its entry, and the archived source `Theory_work/Dept/short/c2g/tex/c2g_p2b.tex` still cites it. The shared bibliography already contained the following entry when copied for the private build. This writer made no change to it.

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

## Private build

A fresh copy of the full manuscript was built outside the repository with pdfLaTeX, BibTeX and two more pdfLaTeX passes. One additional pdfLaTeX pass settled the cross-references. The final log has zero errors, undefined references, undefined citations or multiply-defined labels. All auxiliary label keys are unique. The PDF has **189 pages**. The §A.5 heading is on **page 100**, and its proof ends on **page 121**, before §A.6 on that same page. Pagination includes the concurrent Part I snapshot with SHA-256 prefix 9ad4289b3d0ed6f5.

The final log also reports duplicate PDF destinations for `equation.A.29`, `equation.A.49` and `equation.A.53`. These are hyperref destination warnings. The private build directory is `C:/Users/felip/AppData/Local/Temp/cor2g-p3-final-mghm92zg`.

## Review fixes

The fourth-moment argument now proves the fixed-radius limit for every sequence of measurable Gram events before applying it to density failure. In B-R2 the projection identity holds on the design event, the Gaussian maximum is computed conditional only on the row sigma-field, and a final union bound combines the two events. FJ Step 2 now uses $s$ for the remainder in $n=3m+s$. These edits add five lines to the reviewed 425-line proof and preserve LF line endings.

The lock check passed. The private build produced 189 pages (§A.5 on pp. 100–121), with zero errors, undefined references or citations, multiply-defined labels, or BibTeX warnings. A final pdfLaTeX pass settled the references. The three previously recorded duplicate PDF destination names persist.
