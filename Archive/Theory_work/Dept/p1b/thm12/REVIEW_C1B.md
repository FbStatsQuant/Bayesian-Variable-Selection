# Commit 1b gating review

**PASS** for the manuscript diff from `f84be884` to `7c63018d` on `theory/p1b-thm12-core`. Every retained assertion has a proof, and the downstream citations still apply. The one clarity suggestion below is optional. Line numbers refer to the reviewed head in the manuscript appendix.

## Item lock and correctness

The event definitions at A0e_design.tex:6–25 are byte-identical to the base. The lock checker passed all 26 protected labels. I inspected all six edits printed by check 2c. Two redirect references to the entropy and determinant displays. Four remove references to dissolved estimates and their connecting words. The hypotheses, quantifiers, inequalities and constants in (P), (P$^+$) and (i)–(v) survive.

| Claim | Verification |
|---|---|
| (P), A0e_design.tex:116–124 | A4 covers each coordinate since $q'\ge1$. The sample-variance and sparse-isometry lemmas give the two failure terms. The latter also gives measurability of $\mathcal E_2(q)$, independently of its probability bound (A0t_tools.tex:338,353). The definition of $n_B$ requires the inequality for every subsequent integer. Its left side is $o(N)$ and contains only $C_q(s,A)$, $A$ and $N$. Thus the threshold is finite and independent of $M$. The entropy estimate uses $q'\le C_q\sqrt n+1$ and $\log(ep/q')\le1+A\log n$. |
| (P$^+$), A0e_design.tex:126–136 | Zero variance gives a constant signal almost surely. At positive variance the standardized signal has unit second moment and satisfies the MGF bound in A0t_tools.tex:326. Centering minimizes the sum of squares, and $4n/3\le2(n-1)$ even at $n=3$. Adding the signal tail to the first bound in (P) gives the stated two-term bound, then $4p+2\le5p$. A2 and the cap at $p$ give $s_0\le q_n(M)$. |
| (i)–(iv), A0e_design.tex:138–147 | The variance event retains every column and preserves support. The affine inequality holds by the definition of $\mathcal E_2(q)$. Choosing $a=-w^\top\bar\zeta$ gives the covariance bound. The Gram lemma and A5 give $c_\psi/4\ge g_0$. The sharper energy bound $2(n-1)\bar\kappa\sigma_*^2$ already holds on $\mathcal E_0$ under A6. The coefficient bound follows from the Gram floor on the nonempty support, with $\theta^*=0$ for the empty support. Scaling divides both sides of the signal-event inequality by $\sigma_*^2$. |
| (v), A0e_design.tex:149–159 | For $c_D=g_0/(1+g_0)$, each addition within the window has determinant ratio at least $c_D(n+1)$. The empty product is one. For each eligible $j$, the union with $S_0$ has at most $\min(p,s_0+m)$ columns. Every reciprocal square root therefore satisfies the required bound, as does its average. This proves (ND) for every stated $m$, including the vacuous $j$ range at $m=0$. |
| (W) and the size check, A0e_design.tex:158–171 and A2_thm2.tex:96–99 | Monotonicity follows from the cutoff formula. With $h=\log n/\log2\ge1$ and $M\ge1$, the ceiling estimate gives the coefficient $sA+4s+6$ of $Mh$, bounded by $C_q\log2=2sA+4s+8$. This covers $n=2$ and survives the cap at $p$. For Theorem 2 all columns are retained, so the two cutoffs have the same $K$ and $m_n(0)\le m_n(\log n)$ at $M=1$. |

## Consumers and earlier review fixes

- A manuscript-wide citation search, including the alias `prop:B-conc`, found no citation to a dissolved letter. A1_thm1.tex:350,388–408 uses the threshold, probability and fixed-design bounds. A2_thm2.tex:88–104 uses the probability, energy and size checks with their stated hypotheses. A4_cor2g_part1.tex:171,194–203 still obtains its event inclusion, support, floors, determinant and energy bounds. A5_cor3.tex:516–527 uses the candidate-specific $n_B(s_{\mathcal C},A,L)$, (P$^+$), (i), (ii) and the sharper energy inequality from (iv).
- A0a_setting.tex:57–70 distinguishes the sequence-dependent onset from the constants-only thresholds. A1_thm1.tex:16–18 now adopts the shared exceptional-data convention. A0t_tools.tex:180 removes the stale crosswalk pointer.
- A2_thm2.tex:11–19 gives the onset, assumptions, cutoff description and beta-min wording requested by the earlier reviews. **(P) is the correct citation for $n_B$**. Its second sentence supplies entropy at $M=1$ since $\log n\le\sqrt n$. The enlarged-event probability comes from (P$^+$), as lines 88–92 explicitly record. Lines 25–27 credit both Laurent–Massart and Oliveira and retain the item-numbering note. Lines 33–45 collect the cutoff, tail bound and size bound under (C.0).

## Clarity finding

**Optional, A0e_design.tex:149–152.** The one-column argument is correct. Lemma A2:smoother(e) already bounds a block of $j$ added columns in one application (A0t_tools.tex:87–90). The following replacement for lines 149–152 preserves the labelled display and all locked text.

```tex
\emph{(v)} Put $c_D:=g_0/(1+g_0)$. For $J\ne\emptyset$, (iii) gives $\lmin(G_{S\cup J})\ge g_0$.
Lemma~\ref{A2:smoother}(e) applied to the $\abs J$ added columns gives (DG), with equality for $J=\emptyset$:
```

The probability, energy and window calculations give their intermediate inequalities explicitly. Verification consisted of source comparison, the lock check and the citation audit for this zero-Lean commit.
