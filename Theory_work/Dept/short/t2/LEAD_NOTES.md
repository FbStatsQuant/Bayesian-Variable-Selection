# Lead notes (T2): own shortening ideas, to be checked independently

**Classification under the OWNER RULE of 2026-12-08 (same proof, only shorter):** L1 steps 1–3 replace the Laplace step
of Lemma C.2 by a different argument (a replacement proof of a step), L1 step 4 and L2 change the good event. All three
are therefore **ROUTE CHANGES: owner options at CP-A only; not to be carried out** unless the owner picks them.

## L1. Lemma C.2 (size tail) collapses  [status: derived by the lead; to be line-checked by a second seat]
Current proof: contrast marginals, envelope ($\kappa^2$), scale event by Chebyshev, numerator, denominator by a
Taylor/Laplace argument on $\{E'\le2N\}$ with $I=[1,1\pm n^{-1/2}]$, assembly (THM2.md 485–525, ≈40 lines).

Shorter route.
1. *Monotone in $b$.* For $b_-\le b\le b_+$ and $\mathcal E\subseteq\Omega$, by (C.1),
   $\pi(\mathcal E)\le\dfrac{\sum_{S\in\mathcal E}w(|S|)D_S^{-1/2}(2b_-+Q^c_S)^{-\nu}}{w(s_0)D_{S_0}^{-1/2}(2b_++Q^c_{S_0})^{-\nu}}$
   (numerator decreasing, denominator decreasing in $b$). No envelope of IG densities is needed.
2. *Numerator.* $x\mapsto D_S^{-1/2}(2b_-+Q^c_S(x))^{-\nu}$ integrates over $\mathbb R^N$ to
   $c_N:=(2\pi)^{N/2}\Gamma(0.51)\big/\big(\Gamma(\nu)2^\nu b_-^{0.51}\big)$ for every $S$ (Tonelli + Lemma A.1 + the gamma
   integral; this is (C.2)). So $E_e\big[D_S^{-1/2}(2b_-+Q^c_S(y_c))^{-\nu}/f_0(y_c)\big]=c_N$.
3. *Denominator, with no event.* $Q^c_{S_0}\le E'+\rho$, $\rho\le\bar\rho$ (as now). Put $x:=b_++(E'+\bar\rho)/2$. Then
   $(2b_++Q^c_{S_0})^{-\nu}\ge(2x)^{-\nu}$ and $f_0(y_c)^{-1}=(2\pi)^{N/2}e^{E'/2}=(2\pi)^{N/2}e^{x-b_+-\bar\rho/2}$. With
   Stirling's lower bound $\Gamma(\nu)\ge\sqrt{2\pi}\,\nu^{\nu-1/2}e^{-\nu}$ (DLMF 5.6.1, all $\nu>0$):
   $\Gamma(\nu)x^{-\nu}e^{x}\ge\sqrt{2\pi/\nu}\exp\{\nu[x/\nu-1-\log(x/\nu)]\}\ge\sqrt{2\pi/\nu}$, since $\log u\le u-1$.
   Hence the ratio numerator/denominator has $E_e[\,\cdot\,\mathbf 1_{\mathcal B}]\le
   \dfrac{\varpi(\mathcal E)}{\varpi(S_0)}\sqrt{D_{S_0}}\,\Big(\dfrac{b_+}{b_-}\Big)^{0.51}\dfrac{\Gamma(0.51)e^{b_++\bar\rho/2}}{b_+^{0.51}\sqrt{2\pi}}\sqrt\nu$,
   and $\nu\le n$. Valid for every $e$: the event $\{E'\le2N\}$, the interval $I$, Taylor's formula, $c'_{\rm IG}$ and
   $n\ge16$ all disappear.
4. *Scale event merged into $\mathcal G_n$.* On $\mathcal G_n$: $b\le6b_0(M+1)$ (Lemma C.4(a)) and
   $\|y_c\|^2\ge\|(I-P_{S_0})e_c\|^2\ge N(1-\delta_n)\ge N/2$ ((G1), (G2)), so $b\ge b_0/2$. Take $b_-=b_0/2$,
   $b_+=6b_0(M+1)$; then $\mathcal B\supseteq\mathcal G_n$ and the Chebyshev computation goes.
   Result: $E_e[\pi(|S|>m^\sharp_n)\mathbf 1_{\mathcal G_n}]\le C_T'n^{-1/2}$, ≈12 lines instead of ≈40.
Check needed: constants only enter $C_{\rm FD}$ (existence constant), so nothing frozen moves.

## L2. Good event: (G2) is implied by (G3) plus one event for $S_0$
(G2) is used only in Lemma C.4(b), for $T=S\supseteq S_0$ with $|S|\le m^\sharp_n+s_0$; and
$\|P_{S_0\cup J}e_c\|^2=\|P_{S_0}e_c\|^2+\chi^2_J$. So (G2) can be replaced by $\|P_{S_0}e_c\|^2\le3\log n+2s_0$ (one
chi-square variable) and (G3). (G4) must keep its own union bound: $C_*$ is frozen and tight there.
One union-bound template ("at most $M$ projections of rank $\le d$: all $\|Pe\|^2\le2d+3\log(Mn)$ off probability $1/n$")
then serves (G3), (G4) in one line each.

## L3. Structure
- §A.3 does not use §A.1; §A.1's selection branch is an older copy of the same proof (see `TARGET_MAP.md`).
- Part D Steps 5–8: notes 3, 5, 7, 8 are complements; (D.1) first bound is a by-product. Check what the paper's main
  text actually states before cutting (owner decision if a stated remark loses its proof).
