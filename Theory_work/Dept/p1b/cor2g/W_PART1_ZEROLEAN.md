# Corollary 2G, Part I — zero-Lean edits

Part I went from 811 to 786 TeX lines, a net saving of 25 against branch head `79e2e26d`. Old and new ranges below refer to `A4_cor2g_part1.tex`. The fixed-power density proof, moving-power selection proof, sample floor and two score events still follow the original route.

| Item | Old lines → new lines | Net lines saved |
|---|---|---:|
| P1. Cap, window, standing onset, opening of §2, density level | 60–65 → 58–61, 71–72 → 67–69, 295–296 → 282, 315 → 301 | 2 |
| P1. Density sequences, threshold (a)–(f), final onset | 319–346 → 305–326, 536 → 515 | 6 |
| P1. Selection sequences, threshold and event | 572–587 → 551–562, 590–601 → 565–574, 604 → 577, 630–631 → 603–604 | 6 |
| P1. Consequences for the moving power, ridge floor and probability onset | 705 → 678–680, 727 → 702, 782 → 757 | −2 |
| P2. Shared inputs, (D1)–(D5), (D7) | 18–21 → 18–19, 76–98 → 73–89, 103–105 → 94–95 | 9 |
| P2. Lemma B(b), (DG), (D9)(iii) | 134–138 → 124–125, 196 → 183, 201 → 188, 484–485 → 464 | 4 |
| P6. Hypotheses in the opening | 14–16 → 14–16 | 0 |

## P1. Thresholds and step map

For a fixed candidate-law sequence, $n_c$ is its joint A4, A5 and (R2) onset at $c=c_w+s$. The deterministic inequalities use one threshold uniformly in $2\le p\le n^A$, $s_0\le s$ and all allowed integer caps. In §2 the density argument uses (2.1). Lemma 2.1 and the indicated clauses of Lemma 2.2 still hold for $1\le t\le(\log n)^2$. Selection uses $1\le s_0\le s$ and $t=\log n$, which need not satisfy the lower bound in (2.1).

| Old step | New step and reason |
|---|---|
| §2 standing maximum, §3 standing maximum | §0.3 calls the applicable maximum $n_*$. The explicit $n_0(M)$, $n_\varepsilon$ and additional $n_\beta$ have the same roles. |
| $n_{\rm I}$(a)–(c) | Same letters. (a) covers the cap and support, (b) the design, projections and squared residuals, (c) the score radius and inflation. In particular $n_{\rm I}\ge e^{s/c_w}$. |
| $n_{\rm I}$(d)–(f) | Same letters. Check (d) and (e) at $t=(\log n)^2$. Once $\varepsilon_2\le1/2$ there, their left sides increase weakly with $t$. This also gives $\tilde\delta_n\le1/2$ at the selection level. Condition (f) is independent of $t$. |
| $n_{\rm II}\ge n_{\rm I}$, $\log n\ge8$, $\tilde\delta_n\le1/2$ | Inherit the density threshold, in particular (a) and endpoint (d). |
| Size, radius, $\delta''_n$, ridge floor, $\rho_n$ | Selection condition 1. Its radius inequality gives $s+j_*\le\lfloor\log n\rfloor\le q$ since $s\ge1$. Its bound $\rho_n\le1$ gives $N\varphi_0^2\ge8(M_E+1)\ge1$. |
| Three signal margins | Selection condition 2. The strict gaps $4\varkappa C_*<c'<c$ hold over the finite range of $s_0$. |
| Inflation, lower bound on $\lambda_n$, $\varepsilon^\flat_n$, cutoff at $1/4$, final tail | Selection condition 3. Inflation at most $1/\log n$ gives $\lambda_n\ge(7/8)/[(9/8)\varkappa]>1/2$. Divide the final tail inequality by the extra factor $2^{1.5s}C_{\mathfrak q}^{j_*}(\log n)^{\varkappa(j_*-1)/2}\ge4$ to get the cutoff. |
| Final HPM/MPM onset in (ii)(b) | Still after $\varepsilon$ is fixed. The bound $r_{n,\varkappa}\le n^{-\vartheta}(\log n)^{\varkappa/2}$ is uniform in $p$. |

The new text chooses sufficiently large integer witnesses. A least witness is unnecessary. The definitions of the constants, the sequences used by Lean, the dependence on $c_w$ of the onsets, and the quantifier order of $c_H,M_0,C_{\rm sel},K_\varepsilon$ are preserved.

## P2. Shared-tool hypotheses

- Apply `A2:smoother`(a)–(e) with the contrast design $X_{c,S}$. Its Gram matrix is $G_S$. For (DG) use (WF) on the enlarged nonempty support when $J\ne\emptyset$. For (D5) subtract the two one-model inequalities, keeping the distinct floor hypotheses and the empty-model case.
- `A2:weights`(a),(c) and `A0t:weights`(b) give the three bounds in (D3) for $p\ge2$, including $s_0=0$ in the count. `A0t:weights`(a) gives only an upper bound of 2 for the total mass. The local binomial-mixture integral proves the required equality to 1.
- `A2:slab` includes zero columns. Apply it to $(X_{c,S},y_c)$ and evaluate at $\theta^*_{S_0}$ for (D4). `A2:summaries`(1),(2) applies to the capped law extended by zero.
- In Lemma B(b), `A2:scalar`(iv) gives the positive and negative mgf bounds under the stated unit second moment and sub-Gaussian mgf. The admissible Chernoff parameter $\tau/(32c^4)$ gives denominator 64 for each tail. The displayed two-sided statement keeps 640.
- `A2:chisq`(a) gives an upper-tail cutoff $r+2\sqrt{rx}+2x$ for positive integer $r$. For $r=d$ and $x=d/4$, this cutoff is $2.5d$, larger than the required $(2\log2+1)d$. The one-line Markov proof at $1/4$ covers the printed (D9)(iii) and the degenerate $r=0$ case.

## P6, anchors and build

The opening assigns A7$'^\varkappa$(a) to I(ii) and A7$'$(b) to I(ii)(b). No step, lemma or anchor was renamed. The ordered inventories of 19 direct labels, 37 named fact labels and 25 internal section anchors match the original. In particular Part II still finds (D1), (D2), (D4), (D5), (0.1), Lemma B(b) and the in-sample core. The formulas for $j_*,C_*,c_0^\varkappa,C_{\rm sel}$ and the worked numerical example match the baseline verbatim.

| Private build | Manuscript pages | §A.5, inclusive | Errors / undefined refs or cites / duplicate labels |
|---|---:|---|---|
| Part I edit with the other manuscript sources at branch head | 190 | 100–122 | 0 / 0 / 0 |
| Shared draft snapshot including the concurrent Part II work | 189 | 100–121 | 0 / 0 / 0 |

Both builds ran pdfLaTeX, BibTeX and two more pdfLaTeX passes. One additional pdfLaTeX pass stabilized the cross-references in each build. The rendered text confirms that §A.6 begins partway down the final page of §A.5 in each case.
