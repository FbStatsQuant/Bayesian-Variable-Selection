# Gating review of commit 2c′ (d23e0427, branch `theory/p1b-thm12-2cprime`)

Non-author reviewer (F-G, Fable 5.2, high), 2026-12-09. Scope: `git diff 25606ee7 d23e0427 -- Manuscript/`
(`A1_thm1.tex`, `A2_thm2.tex`), with memo `W_C2CP.md`. Nothing was edited except this file. Lean was not read: the
memo's Lean line references are taken as given, and the paper text is checked on its own.

## Verdict: **PASS**

No correctness defect and no required fix. One optional one-word nit (finding 1).

## Gates (run by me at d23e0427)

| Gate | Result |
|---|---|
| `python Theory_work/Dept/p1b/thm12/lock_check.py 70c94d05` | **LOCK CHECK PASS** (OK 1, 1b, NOTE 2d, NOTE 2f, OK 2 with 28 protected labels, OK 3, 5, 2e, 6) |
| `bash Theory_work/Dept/p1b/thm12/build_check.sh <private dir> d23e0427` | **0 errors / 0 undefined / 0 multiply defined / 0 bibtex warnings, 172 pages**; fourth pass leaves `main.aux` unchanged |
| overfull boxes | the same 2 (1.6pt in `A4_cor2g_part2.tex` 480–485, 1.5pt in `A6_thm4.tex` 489); none in the two edited files |
| manuscript tree | HEAD has the same `Manuscript/` as d23e0427; working tree clean |

## Findings

1. **Optional nit — `A2_thm2.tex:186`.** "(e)" stands alone in §A.3, which has its own lettered items; it means
   Lemma `A0r:comp`(e), cited two lines above. Replace "beyond it the determinant bound~(e) may fail" with
   "beyond it the determinant bound of~(e) may fail". No change of meaning.

## U9 — Step 3(c) of `lem:B-aux-core` (`A1_thm1.tex:148–160`): correct, bound unchanged, not longer

Recomputed for fixed $v\ge\frac12$ and $g$, with $x=X_{c,S}\theta+\sqrt v\,g$ and $1\le k\le q$ (as $k>s_0+j_t\ge1$):

- (F; $g_0,q$) gives $\lambda_{\min}(G_S)\ge g_0$, so $P_S=X_{c,S}G_S^{-1}X_{c,S}^\top$ and
  $P_S(x-\mu_c)=X_{c,S}\theta-P_S(\mu_c-\sqrt v\,g)=X_{c,S}(\theta-\theta_0)$ with the stated $\theta_0$.
- On $\{x\in\mathcal G\}$, (N2) at $T=S$ ($k\le\bar d$) gives
  $(\theta-\theta_0)^\top G_S(\theta-\theta_0)=\lVert P_S(x-\mu_c)\rVert^2\le\mathsf R^2$; this ellipsoid is
  $G_S^{-1/2}$ times a ball of radius $\mathsf R$, volume $\pi^{k/2}\mathsf R^k/\{\Gamma(\frac k2+1)\sqrt{\det G_S}\}$.
- The $\Normal(0,nv(G_S+I)^{-1})$ density is at most $(2\pi nv)^{-k/2}\sqrt{\det(G_S+I)}$, and
  $\det(G_S+I)/\det G_S=\prod_i(1+1/\lambda_i)\le(1+1/g_0)^k=c_D^{-k}$.
- Product: $(2nv)^{-k/2}c_D^{-k/2}\mathsf R^k/\Gamma(\frac k2+1)\le(2v)^{-k/2}\{2e\mathsf R^2/(kc_Dn)\}^{k/2}$ by
  $\Gamma(\frac k2+1)\ge(k/2e)^{k/2}$, and $(2v)^{-k/2}\le1$ for $v\ge\frac12$.

This is the old value $\{2e\mathsf R^2/(kc_Dn)\}^{k/2}$ (the old route had density $\le(\pi c_Dn)^{-k/2}$ times the ball
volume: the same product). The rest of the display, $\le(C_m\log n/n)^{k/2}\le n^{-k/4}<e^{-8t}$, and the constants
$C_m$, $\mathsf R^2\le(3A+6)k\log n$ are verbatim. The bound is free of $(g,v)$; the indicator of the closed set
$\mathcal G$ is jointly measurable and nonnegative, so Tonelli over $\theta$, $g$, $v$ is legitimate, and the laws of
$g$ and of $v$ have mass at most one. Cover: after (b) the remaining draws have $\frac12\le v\le\frac32$, a subset of
$\{v\ge\frac12\}$; (d) still uses $v\le\frac32$, and the sentence before (c) that supplies it is kept. Length: 13
source lines against 14 (hunk: 9 lines out, 8 in), so the "not longer" rule holds.

## U4 — the lemma at $C_X=(\sqrt H+\sqrt{32})^2$: consistent everywhere, constants unchanged

`grep` over `Manuscript/`: no `C_X^\circ` is left. Every use of $C_X$ outside `A4_cor2g_part1.tex` is in `A1_thm1.tex`
(14 lines: 67, 72, 80, 87, 88, 145, 146, 162, 185, 190, 194, 209, 319, 342), each read:

| Line | Use | Consistent |
|---|---|---|
| 67, 72 | definition in `eq:B-aux-CX`; $C_X\ge50$ from $H\ge286$ ($C_X\approx509$ at $A=1$) | yes; the sentence reads "put … , so $C_X\ge50$" |
| 80, 194, 209 | "$C_X$ depends on $A$ only" / "a function of $A$ alone" | yes |
| 87, 88 | $\mathcal U_t$ in the lemma statement (byte-identical; "constants as above") | yes |
| 145, 146 | cover after (b) uses $C_X\ge50$ | yes |
| 162, 165 (proof (d)) | $\lVert\mathsf z\rVert>(\sqrt H+\sqrt{32})\sqrt t=\sqrt{C_Xt}$ | yes, now with no reduction step needed |
| 185 | "Let $C_X$ and $M_X$ be the constants of Lemma `lem:B-aux-core` at $\bar s=s$ …" | yes ($C_X$ does not depend on $\bar s$, $\mathsf B$, $g_0$) |
| 190, 319, 342 | $C_\star$; draw outside $\mathcal U_t$; $(C_X^2+1+C_X/2)t/n=C_\star^2t/n$ | yes |

The dropped generality ($C_X\ge C_X^\circ$) had no user in the manuscript: `lem:B-aux-core` is cited only inside
`A1_thm1.tex`, at the one value. `A4_cor2g_part1.tex:306–307, 502–503, 531` define and use Corollary 2G's own
$C_X$, $C_\star$, $M_{0\star}$ locally and do not cite this lemma (unchanged by this commit). Theorem 1: the boxed
`A1:eq:consts` and the display above it are not in the diff; $C_\star=(C_X^2+C_X/2+1)^{1/2}\ge1$,
$M_{0\star}=M_X\ge16$, $c_H=1/(4C_\star^2)$, $C_1=33/C_\star^2$, $C_1/c_H=132$, all with the same values as before
(Theorem 1 already took $C_X=C_X^\circ$); $C_X$, hence $C_1$, is a function of $A$ alone, so free of $L$; no numeric
value printed (lock check 5). `B_assumptions.tex:209–213` stays true.

## P1 — `A2_thm2.tex:186`: correct

Beyond the window (F; $g_0,q$) gives no floor on $G_D$, and the bound $D_D/D_{S_0}\ge[c_D(n+1)]^j$ can fail: with
$S_0=\{1\}$ and a second column equal to the first, $G_D$ has eigenvalues $0$ and $2N$, so
$D_D/D_{S_0}=f(2N)/f(N)\approx1<c_D(n+1)$ for large $n$. The clause "Lemma `A0r:comp`(e) applies … rank $j$, so
$\chi^2_J\sim\chi^2_j$ exactly" is unchanged and still follows from the floor on the window, so the proof reads as
before; the parenthetical now names the use of the window that cannot be avoided.
