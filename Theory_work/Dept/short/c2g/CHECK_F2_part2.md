# CHECK_F2: independent check of Part II and the remark unit

Checker: second Fable (wrote none of these three units; wrote `c2g_s2` only). 2026-12-09, night.

Files checked, as they stand now (md5 prefixes): `tex/c2g_p2a.tex` (**A**, c7a7d132d6e7), `tex/c2g_p2b.tex` (**B**,
2333032a34b2), `tex/c2g_rem.tex` (**R**, ff74495de0ed), against the frozen `appendix/A4_cor2g_part2.tex` (**P2**). Also
read: `W2_RULES.md`, `STATE.md` (CP-A SIGNED), the three notes files, `CITATIONS.md`, `w1/D_audit_part2.md` §1.3,
`sections/04_main_results.tex` 23–92 and 234–329, `sections/03_assumptions.tex` 246–290, `appendix/B_assumptions.tex`
464–515, `appendix/B2_result_remarks.tex` 126–202, `appendix/A1_thm1.tex` 37–44, `tex/c2g_s0.tex` (D1)–(D5), and my own
`tex/c2g_s2.tex`. Every display of A, B and R was recomputed by hand. I read `REVIEW_ASTRA.md` only after my own pass;
where a finding below coincides with one of Astra's it says so.

**Not done:** Odlyzko's paper was not opened (neither by me nor by the citation desk; `CITATIONS.md` §3 checked a
restatement). `B_assumptions.tex` 520–560 was not read; for those claims I rely on the map in `w1/D_audit_part2.md` §1.3.

## Status table

| Unit | A line check | B same proof | C constants, statements | D cross-unit | E completeness | F clarity |
|---|---|---|---|---|---|---|
| `c2g_p2a` | no error, no gap | yes | identical (permitted changes only) | consistent | proves what it must | 1 should-fix |
| `c2g_p2b` | no error; 1 small gap inherited from P2 | yes | identical, except $M_f$ (should-fix) | consistent | proves (b), (c), (d) | 2 minor |
| `c2g_rem` | no error | yes, except Lemma `A4:lemSZ` (new proof, by HQ ruling D2) | identical; $C_{\rm sz}$ kept | consistent, 1 notation clash | every claim of the list covered | 2 should-fix, 2 minor |

## Blocking for CP-B

**None.** No mathematical error was found in the three units; no constant differs; no step of the old proof is
missing. Everything below is wording, one definition, and coordination.

## Should fix (small; none changes a statement, a constant or the route)

| # | Where | Old | Issue | Minimal fix |
|---|---|---|---|---|
| S1 | A:42–43 | P2:68–70 | In the proof of Lemma `A4:lemMeas` the fitted law is written "mean $\bar y+(x-\bar x)^\top\beta$ and variance $\sigma^2$". In this subsection $(\alpha,\beta,\sigma)$ are the fixed target (A:4). Read literally the sentence describes $f_0$, not the draw. (Astra's item 1.) | "$\bar y+(x-\bar x)^\top\beta_{\rm draw}$, with $\beta_{{\rm draw},j}=\vartheta_j/\hat s_j$ on $S$ and $0$ elsewhere, and variance $\sigma^2_{\rm draw}$" |
| S2 | B:30–31 | P2:369–370 | "let $M_f$ bound the density of $U$" allows any upper bound; the old text sets $M_f:=\lVert f\rVert_\infty$. $M_3=\pi M_f^3/\sqrt3$ is a named constant of rule 3, so its value must stay determined by the law of $U$. (Astra's item 3.) | "let $f$ be the density of $U$, $M_f:=\lVert f\rVert_\infty$" |
| S3 | R:109–110 | P2:429–430 | "Let $U=\mathsf T/\sqrt3$ … Its density $\frac2{\pi\sqrt3}(1+\mathsf t^2/3)^{-2}$": that is the density of $\mathsf T$, not of $U$. The numbers that follow are right. (Astra's item 4.) | "The density of $\mathsf T$, …" |
| S4 | R:168–169 | P2:707–708 | "$\upsilon_n(N/2)$" is the function of `lem:B-score`(b), but $\upsilon_n$ is also a sequence of §3.1 (`c2g_s3.tex`:31), with another meaning. | write the value: "$\ge\frac{(n+1)N/2+1}{N/2+1}\ge(n+1)(1+2/N)^{-1}$", or "with $\upsilon_n(\cdot)$ of that lemma" |
| S5 | B:33 | P2:364 | Lemma `A4:lemKernel` is stated inside "Assume (FG)" (A:101), and (FJ) is not an instance of (FG) (no Gaussian part in $U$). Its proof uses only $X=H_WB_n+ZL_n$ and the independence of $Z$ and $(W,U)$, which B:33 hints at with "($Z$ is independent of $U$)". Same shorthand as P2. | B:33: "The proof of Lemma~\ref{A4:lemKernel} uses only the design part of (FG) and the independence of $Z$ and $(W,U)$; so with $k=0$ …" |
| S6 | coordination | — | New outside dependencies: `lem:B-score`**(d)** (R:168, closure of the old marker P2:708) and **(h)** (A:41; also `c2g_s0`:37, `c2g_s2`:180). The list sent to the manager (`STATE.md`:81) names (a), (b), (f), (g). | tell the manager that Cor 2G needs `lem:B-score`(a), (b), (d), (h) to survive with these letters |
| S7 | `B_assumptions.tex`:508 | — | "see Proposition~\ref{A4:propCounter}" now points at a subsubsection (known: controller F2, notes of R §4.3). | redirect list: "Appendix~\ref{A4:propCounter}" |

## Minor

- B:75–78 (P2:419–422): the reduction of $\{\lvert v\rvert>R\}$ to the event on $\sum_i(U_i^2-1)$ holds on
  $\{\lvert T_n\rvert\le R\}$; the cited step (3) of Lemma `A4:lemTail` says so, the sentence here does not. Add "on
  $\{\lvert T_n\rvert\le R\}$". The count $4e^{-c_t^{\rm FJ}R^2}$ is unchanged. (Astra's item 2.)
- B:45–46 (P2:381): the reason why $Y-Y'$ has a density bounded by $M_3$ was dropped ("a density bounded by $M_3$
  convolved with a probability law"). Eight words; restore.
- R:74 (P2:460): "a $j$-dimensional subspace contains at most $2^j$ sign vectors" lost its reason ("some $j$
  coordinates determine a point of the subspace"). Restore the clause.
- R:36–38 (P2:559–562): in Lemma `A4:lemSZK` the set $B$ contains the failure set $\mathsf F$ because the loss is read
  as $1$ there and $n^{-M''}<1$. This is true and is what "as $\Psi_2$ in Lemma `A4:lemMeas`" means; unlike Proposition
  `A4:propTransfer`(ii), no union with $\mathsf F$ is needed. Optional: add "(equal to $1$ on $\mathsf F$)". This
  answers the controller's F3: **not a gap**.
- A:160: the inline formula is followed by a bare "(A4.3)"; harmless, but it reads as a stray tag.
- A:101–126 and A:27: $\Psi$ is both the map of Lemma `A4:lemKernel` and $\Psi_1,\Psi_2,\Psi_3$ (as in P2).
- B:4–27: $g$ is the cell-mean function of FG-0/FG-H (the paper's letter), while A uses $g_i$, $g:=G_n^H(B)$, $g_W$,
  $c_g$. Local, and recorded in the notes of B.
- Paper wording, outside the units: `B2_result_remarks.tex`:159 says "independent sign-valued candidates"; (L2) is
  proved for i.i.d. **uniform** signs, as in P2 (Astra's item 5). For the Writing Dept.
- Paper wording, outside the units: under A9$'$, Proposition `A4:propTransfer`(i) with $\chi=1$ gives
  $c_H=\chi'c_H^{\rm ref}$, $\chi'<1$; remark 4 says Part II "gives Corollary many(i) without its size clause" (notes
  of R §4.4). Not a gap in the proof.

## A. Line check, by unit

### `c2g_p2a`

| Step | A lines | Verdict | What was recomputed |
|---|---|---|---|
| Setup, (K), Lemma `A4:lemRef` | 4–23 | OK | A1 by construction; A2 = A10; A3–A5, A7$'$(a) concern $P_{x_{\Cc}}$, $S_0^{\Cc}$ only; A6, A7$'$(b) are the candidate ones; $f^*=f_0$ |
| Lemma `A4:lemMeas` (short form) | 25–46 | OK, with S1 | $\mathsf F$ is a Borel function of $H_n$ ($\hat s_j$ and $y^\top Cy$ come from $H_n$). On each cell $\{\mathsf R_{\rm ret}=R\}$ the prior weights and the cap are constant ($\pret=\lvert R\rvert$), and $G_S$, $X_{c,S}^\top y_c$, $\lVert y_c\rVert^2$ are continuous in $H_n$; `lem:B-score`(a), (h) are stated on retained columns with a non-constant response, which is the cell off $\mathsf F$. $\Psi_i=1$ on $\mathsf F$. Nothing but $(P_{x_{\Cc}},\alpha,\beta,\sigma)$, $J_n$, $n$, $M$ enters. **This is exactly what Proposition `A4:propTransfer` needs**: the same Borel functions and the same set $\mathsf F$ in both experiments |
| Proposition `A4:propTransfer`(i) | 65–67 | OK | $B_n\supseteq\mathsf F$ (as $\Psi_1=1>n^{-c_H^{\rm ref}M}$); $B_n$ lies in the event of Theorem 1 for $G_n$ (its event is "$d_H>\epsilon_n$ or $\lvert S\rvert>s_0+C_1M$", and by `A1_thm1.tex`:40–43 it includes data sets without a defined posterior); $C_Kn^{-\chi c_H^{\rm ref}M}+C_Ke^{-c_Kn}\le n^{-\chi'c_H^{\rm ref}M}$ for large $n$ since $\chi'<\chi$; $n^{-c_HM}\ge n^{-c_H^{\rm ref}M}$ since $\chi'<1$ |
| Proposition `A4:propTransfer`(ii) | 68–72 | OK | Theorem 2's paragraph on $O_P$ (`04_main_results.tex`:87–91) bounds by $\varepsilon'$ the probability of "a data set without a defined posterior, or a loss above $K_{\varepsilon'}r_n$": that is $G_n^H(E_i)$ with $E_i=\mathsf F\cup\{\Psi_i>K_{\varepsilon'}r_n\}$, exactly. Starting indices: $\max\{n_{C_q+1},n'_{\varepsilon'}\}$ for (a), with $n_\beta$ added for (b): as in the theorem. $C_K\varepsilon'^\chi=\varepsilon/2$ and $C_Ke^{-c_Kn}\le\varepsilon/2$ for $n\ge\log(2C_K/\varepsilon)/c_K$; also $n\ge n_K$. The union with $\mathsf F$ closes the old gap ($K_{\varepsilon'}r_n\ge1$) |
| (FG), Proposition `A4:propFamily` | 78–99 | OK | statement identical ($\gamma\to\chi$) |
| Lemma `A4:lemKernel` | 111–126 | OK | $Q$ orthogonal, $QH_W=H_W$, $Q\one=\one$, $QU=Ot+\sqrt\ell\,O_\perp e_1$; the three Gram identities; $\tilde Z=QZ\sim\mathsf N_{n\times m}$ given $(W,U)$ because $Z$ is independent of $(W,U)$ |
| (A4.1) | 128–137 | OK | needs $g_W>0$ on $\mathsf R$ (Lemma `A4:lemLow`) and the same law of $W$ in both experiments |
| (A4.2) by DLMF 5.6.1 | 139–145 | OK | $\Gamma(z+1)=z\Gamma(z)$ turns $\sqrt{2\pi}\,x^{x-1/2}e^{-x}<\Gamma(x)<\sqrt{2\pi}\,x^{x-1/2}e^{-x}e^{1/(12x)}$ into $\sqrt{2\pi z}\,z^ze^{-z}<\Gamma(z+1)<\sqrt{2\pi z}\,e^{1/(12z)}z^ze^{-z}$; $e^{-1/2}=0.607\le2.507$; for $z\ge1$, $\sqrt{2\pi}e^{1/12}=2.725\le8$. The citation holds for real $x>0$ (`CITATIONS.md` §2) |
| Lemma `A4:lemDens`, (A4.3), $C_p$ | 147–163 | OK | $f_m(m-2)=z^ze^{-z}/(2\Gamma(z+1))$; $2\sqrt z\ge\sqrt m$ iff $m\ge4$; $m=d-1\ge n-k-2\ge4$; $\sqrt{2d/(d-1)}\le2$; $(2\pi a_n^2)^{-r/2}\le\max\{1,(2\pi a_0^2)^{-(k+1)/2}\}$ |
| Lemma `A4:lemLow`, $c_g$ | 167–184 | OK | $d\ge n/2\ge12$; $\sqrt{2d}R\le d/4\le d/2-3$; $\lvert u'\rvert\le\frac12$; $zu'^2\le(2dv^2+4)/(d-2)\le(4dv^2+8)/d\le4v^2+1$; $\sqrt{2d}/(16\sqrt{d/2})=\frac18$ |
| Lemma `A4:lemHoef` (cited) | 188–194 | OK | (a) is eq. (4.16) with $\mu_i=0$; (b) is Theorem 2, eq. (2.6) at $t=\tau/n$, $\sum_i(b_i-a_i)^2=n\ell_Y^2$, applied to both signs. Hypotheses (independent, bounded) hold at the three uses. Confirmed in `CITATIONS.md` §1 |
| Lemma `A4:lemTail`: $c_t$, $C_t$, $C_{\mathcal W}$, $c_{\mathcal W}$, 1138 | 196–226 | OK | (1) length $2(1+C_0^2)$, $\tau=n\tau_0$: exponent $n\tau_0^2/(2(1+C_0^2)^2)=c_{\mathcal W}n$, $(k+1)^2$ entries; (2) $\E e^{r\xi}\le e^{r^2C_1^2(1+C_0^2)/2}$, $\lVert t\rVert^2\le\frac{2(k+1)}{c_0}\max_a(\cdot)^2$; (3) $\lvert v\rvert>R$ and $\lVert t\rVert\le R$ force $\lvert\sum_i(U_i^2-1)\rvert>\frac34R\sqrt{2d}\ge\frac34R\sqrt n$; $16\cdot640/9=1137.8$ |
| Step 5: $C_K$, $c_K$, $\chi$, $n_K$ | 228–236 | OK | $64(k+1)^2\ge\max\{k+6,24\}$, so $n_K$ is the old one. Lower clip: $g^\chi>e^{-\chi(5+c_t)}=e^{-c_t}$. Otherwise $R^2=\min\{\cdot\}\in[1,n/64]$, $e^{5R^2}g\le g^\chi$, $e^{-c_tR^2}=\max\{g^\chi,e^{-c_tn/64}\}$ (also at $g=0$). The two old cases "no clip" and "upper clip" are this one line. Same $C_K$, $c_K$, $\chi$ |

### `c2g_p2b`

| Step | B lines | Verdict | What was recomputed |
|---|---|---|---|
| (FG-0) ⊂ (FG) | 4–20 | OK | against the definition at `03_assumptions.tex`:250–255: $\tau^2$ is the conditional variance given $(x_1,x_{-1})$; $(z,e)$ standard normal in every cell, hence $x_1$, $z$, $e$ mutually independent; $\E h=\E[x_1h]=\E[x_{-1}h]=0$; $\varepsilon_{\Cc}=h(x_1)+\tau e$ by uniqueness of the projection; $\E h^2\le(\max g-\min g)^2/4$; $a_0=(1+C_0^2/4)^{-1/2}$; $\lvert V\rvert\le C_0/(2\sqrt{\pi_{\min}})$; $\lambda_{\min}\E[ww^\top]\ge\det/\operatorname{tr}\ge\operatorname{Var}(W)/2$ |
| (FG-H) ⊂ (FG) | 22–27 | OK | against `03_assumptions.tex`:263–267; $k=0$, $c_0=1$, $\lvert V\rvert\le C_0$, same $a_0$ |
| (FJ) Step 1 | 33–36 | OK, with S5 | $v=(\sqrt nV_n+1-T_n^2)/\sqrt{2(n-1)}$; Jacobian $\sqrt{n/(2(n-1))}$ |
| (2a), $M_3$ | 40–44 | OK, with S2 | Jacobian $2\sqrt3\,r$; $M_f^3\cdot2\pi/(2\sqrt3)=\pi M_f^3/\sqrt3$ |
| (2b), (2c), (2d) | 45–58 | OK | Gaussian integral: $(2\pi/\epsilon)e^{-\lVert x\rVert^2/(2\epsilon)}=(2\pi)^2k_\epsilon(x)$; $\delta_0$ gives $\frac12z^\top\Sigma_\xi z\le1$ and $c_\xi^3\lVert z\rVert^3/6\le\frac14z^\top\Sigma_\xi z$ |
| (2e), $I_{\rm FJ}$, $C_p^{\rm FJ}$ | 59–71 | OK | $\int e^{-\lambda_-\lVert z\rVert^2/4}=4\pi/\lambda_-$; substitution $w=z/\sqrt n$; $n\rho^{n-6}I_6$ |
| Steps 3–5, $c_t^{\rm FJ}$ | 73–82 | OK | lengths $2c_U$ and $c_U^2$ in Lemma `A4:lemHoef`(b): exponents $R^2/(2c_U^2)$ and $9R^2/(8c_U^4)$; $n\ge64$ covers $n\ge6$ (2e), $n\ge24$ (Lemma `A4:lemLow` at $k=0$) and the reduction |

### `c2g_rem`

| Step | R lines | Verdict | What was recomputed |
|---|---|---|---|
| Full cap; (A4.4); (SZ; $C$) | 6–14 | OK | $\bar m_n\ge\min\{p,\lfloor n/2\rfloor\}$ and $\bar m_n<\lfloor n/2\rfloor$ force $p\le\bar m_n\le c_w\log n$ |
| Lemma `A4:lemSZ` from Theorem 1 | 16–29 | OK | **exact against `thm:dist`** (`04_main_results.tex`:23–34). With $M=\max\{M_0^{\rm ref},M'/c_H^{\rm ref}\}$: $M\ge M_0^{\rm ref}$ is fixed, and $n^{-c_H^{\rm ref}M}\le n^{-M'}$. For $n\ge n_0^{\rm ref}(M)$ with $s_{\Cc}+C_1^{\rm ref}M\le C_{\rm sz}M'\log n$: $\Pi\{\lvert S\rvert>C_{\rm sz}M'\log n\}\le\Pi\{d_H>\epsilon_n$ or $\lvert S\rvert>s_0+C_1^{\rm ref}M\}$, and "$>n^{-M'}$" implies "$>n^{-c_H^{\rm ref}M}$"; so the event of (SZ) lies in the event of (eq:thm1), which by `A1_thm1.tex`:40–43 includes the data sets without a defined posterior, as (SZ) does. Probability $\le n^{-c_H^{\rm ref}M}\le n^{-M'}$. Theorem 1 is applied to $G_n$ only (Lemma `A4:lemRef`); $C_{\rm sz}$ is the printed one; only $n_{\rm sz}(M')$ changes. This is HQ's ruling D2 to the letter |
| Lemma `A4:lemSZK` | 31–41 | OK | $(C_{\rm sz}/\chi')M'=C_{\rm sz}M''$; $C_Kn^{-\chi M'/\chi'}+C_Ke^{-c_Kn}\le n^{-M'}$ for large $n$ as $\chi/\chi'>1$; $n^{-M'}\ge n^{-M''}$. $B\supseteq\mathsf F$ (Minor, above) |
| Proposition `A4:propBridge` | 43–57 | OK | uses "$\Pi^w(E)\le5n^{-4c_HM}$ off an event of probability at most $10n^{-4c_HM}$", which is exactly `c2g_s2.tex`:246–247 (for $n\ge n_0(M)$, and with $c_H$, $M_0$ free of $c_w$, which matters because here $c_w\ge CM'$). $M'>c_HM$ strict is used for both sums. (ii): $n^{-1}\le r_{n,\varkappa}$ since $r_{n,\varkappa}\ge n^{-1/2}$ |
| (L1) | 62–65 | OK | $\sum_iU_i\in na+h\mathbb Z$ a.s.; a countable set has $\Normal(0,n)$-measure $0$. The proof does not use that the candidates are Gaussian, so it covers the paper's claim |
| (L2) | 67–89 | OK | $n\le p-10p/\log p$ for $p\ge2n$, $p\ge e^{20}$; $\sum_{j<n}2^{j-p}\le2^{n-p}$; in (5), $X'=X$ qualifies (then $y'=y$), and for any qualifying $X'$ the full Gram matrix matches, so (4) applies: $\mathsf T=n^{-1}\sum_iU_i^4$ on $\mathcal O_n$. The uniqueness remark of P2:471 is not needed |
| Extensions: A9$'$; local departure | 91–96 | OK | $\E_G[h(x_i,g_i)]=0$ kills the cross term; $(1+\frac1{4n})^n\le e^{1/4}$; $e^{1/8}$, $\chi=\frac12$ |
| Wider family; fourth moment | 96–104 | OK | remark 4's family (`B2_result_remarks.tex`:173–180) is (FG) letter by letter; $\E\lVert\sum_iw_iU_i\rVert^2=n\E\lVert wU\rVert^2\le n(1+C_0^2)$; $\operatorname{Var}(U^2)\le C_4$ gives $16C_4/(9R^2)$; Steps 1–3 indeed use only $a_n\ge a_0$ |
| $t_3$ | 109–119 | OK, with S3 | $\frac2{\pi\sqrt3}\cdot\frac94=\frac9{2\pi\sqrt3}$; $2\int_{\mathsf y}^\infty=\frac{\sqrt3}\pi\mathsf y^{-3}$; $(3x)^{-3/2}\sqrt3/\pi=x^{-3/2}/(3\pi)$; $\frac12n(2n)^{-3/2}/(3\pi)=n^{-1/2}/(6\pi2^{3/2})$; $1+2/\sqrt8+\frac14=1.957\le2$ |
| Counterexample, preamble and (1)–(4) | 124–166 | OK | everything the proof takes from the law is now stated at R:124–126 or is in `prop:B-R2` and its part (a): i.i.d. rows, $p=\lfloor n^A\rfloor$, $u$ independent of $x_1$, $u^2\le v$, $\E[Bu^2]/q=v$, $\beta^{\Cc}=e_1$, $\sigma_{\Cc}=1$. $w(2)/w(1)=1/(p-1)$; mean of $\lVert\widetilde P_1u\rVert^2$ is $2$; three bounds per column, $6n^{-(A+1)}$ each, $p\le n^A$ columns: $6/n$; Mills bound and both union bounds; (A4.6) |
| Counterexample (5): closures | 168–177 | OK, with S4 | `lem:B-score`(d) with $\lambda=\lambda_{\min}(G_{S_j})\ge N/2$ and (b) ($\upsilon_n$ increasing): $D_{S_j}/D_{S_0}\ge\frac{(n+1)N/2+1}{N/2+1}\ge(n+1)(1+2/N)^{-1}$, **exact**. (D5) of `c2g_s0.tex`:82–87 at $g=N/2$: upper half needs the floor on $S_0$ ($\lambda_{\min}(G_{S_0})=N$), lower half on $S_j$ ($\ge N/2$); both hold; $\eta(N/2)=2/((n+1)N)$; the two-sided bound by $\eta\lVert y_c\rVert^2$ follows from $\lVert P_\cdot y_c\rVert\le\lVert y_c\rVert$ and $\frac n{n+1}\le1$: **exact**. (D4): $\rho'=(N\hat s_1^2+\hat s_1^2)/n=\hat s_1^2$: **exact**. (D1): $Q_{S_j}\ge\lVert(I-P_{S_j})e\rVert^2=\lVert r\rVert^2-\chi^2_j$ |
| Counterexample (6) | 179–182 | OK | $-\log(p-1)-\frac12\log(D_{S_j}/D_{S_0})=-(A+\frac12)\log n+o(1)$; $1\cdot2-\frac12=\frac32$; $\{1,j\}\in\Om^w$ needs $\bar m_n\ge2$ |

## B. Same proof: where each main step of the old text is now

| Old (P2) | New | Same argument? |
|---|---|---|
| 6–34 setup, (K), Lemma Ref | A:2–23 | yes |
| 36–79 Lemma Meas (four numbered steps) | A:25–46 | yes; shorter; $\mathsf F$ made explicit (permitted X fix) |
| 81–109 Proposition Transfer | A:48–73 | yes; (ii) now applies (K) to $\mathsf F\cup\{\Psi_i>K_{\varepsilon'}r_n\}$ (rule 11) |
| 141–185 Step 1, Lemma Kernel, (A4.1) | A:101–137 | yes; Householder formula not spelled out |
| 187–204 (A4.2), (A4.3) | A:139–145, 159–160 | (A4.2): **citation in place of the in-house proof** (rule 11; same display, same $e^{-1/2}$ and $8$). (A4.3): inline, same |
| 206–249 Lemmas Dens, Low | A:147–184 | yes |
| 254–269 Lemma Hoef with proof | A:188–194 | statement kept, **proof replaced by the citation** (rule 11) |
| 271–305 Lemma Tail | A:196–226 | yes, same three events and counts |
| 310–322 Step 5 | A:228–236 | yes: same $R$, same clipping; two of the three cases written as one line |
| 325–357 (FG-0), (FG-H) | B:3–27 | yes; letters of the paper's statement of FG-0, FG-H |
| 360–427 (FJ) | B:29–82 | yes, step by step (2a)–(2e) |
| 429–439 $t_3$ | R:109–119 | yes |
| 442–478 (L1), (L2) | R:59–89 | yes |
| 483 A9$'$ | R:91–92 | yes |
| 485–498 full cap, (A4.4), (SZ) | R:6–14 | yes |
| 500–536 Lemma SZ | R:16–29 | **no: a different proof** (from Theorem 1's size clause instead of the fixed-design size tail). This is HQ's ruling D2; statement and $C_{\rm sz}$ unchanged |
| 552–565 Lemma SZK | R:31–41 | yes; second claim (in probability) removed with the plan (T-SZK; claimed nowhere in the paper) |
| 567–585 Proposition Bridge | R:43–57 | yes |
| 599–616 thresholds, local departure, fourth moment, wider (FG) | R:91–107 | yes |
| 662–725 proof of the counterexample, (1)–(6) | R:124–182 | yes; markers closed by `lem:B-score`(d),(b), (D1), (D2), (D4), (D5) |

No other change of estimate, event, decomposition or idea was found. Cut and not replaced: the annotations "This
uses …", the example at P2:487–489, the "registered form" and "second derivation" (538–550), "In probability" (587–589),
"What is known" (591–594), "Remark 3" (596–597), the Law, Lemma `A4:lemHyp` and the statement of the counterexample
(623–660, now `prop:B-R2`), "Reading" (727–731). Each is in the tangent or duplicate lists of `CP_A.md` §3.

## C. Constants and statements

Identical to P2, checked one by one: $C_p$ (A:150), $c_g$ (A:169), $c_t$ with 1138, $C_t$, $C_{\mathcal W}$,
$c_{\mathcal W}$ (A:201–202), $C_K$, $c_K$, $\chi=c_t/(5+c_t)$ (A:229–235), $n_K=64(k+1)^2$ (equal to the old maximum),
$M_3$, $I_6$ bound, $\delta_0$, $I_{\rm FJ}$, $C_p^{\rm FJ}$, $c_t^{\rm FJ}$ (B:44–77), $C_{\rm sz}$ (R:18), $e^{1/8}$,
$16C_4/(9R^2)$, $c=1/(6\pi2^{3/2})$, $\mathsf L_n=(A+1)\log n$, $6/n$, $(n+1)(1+2/N)^{-1}$, $2/((n+1)N)$. The only
looseness is $M_f$ (S2).

Statements: Lemma Ref, Proposition Transfer, (FG), Proposition Family, Lemmas Kernel, Dens, Low, Hoef, Tail, SZ and
Proposition Bridge have the same hypotheses and conclusions. Differences, all permitted: $\gamma,\eta\to\chi,\chi'$;
$\gamma_{n\times m}\to\mathsf N_{n\times m}$; Lemma Meas names $\mathsf F$ and drops the stray "$c$"; Lemma Kernel
drops "No condition on $p/n$ is used"; Lemma Tail's range is written $n\ge64(k+1)^2$; Lemma SZK keeps its first claim
only; Proposition Bridge (ii) says "$\bar m_n\ge C\log n$" for "with $M'=1$".

## D. Cross-unit consistency

| Consumer | Takes | From | Holds? |
|---|---|---|---|
| B (FJ Step 1) | Lemma Kernel, (A4.1) | A:111–137 | yes, see S5 |
| B (FJ Step 3) | Lemma Low at $k=0$ | A:167–170 | yes ($n\ge24$) |
| B (FJ Step 4) | Lemma Hoef(b); step (3) of Lemma Tail | A:188–191, 219–221 | yes |
| B (FJ Step 5) | Step 5 | A:228–236 | yes |
| A (Lemma Tail (3)) | Lemma `A4:lemB`(b) with 640 | `c2g_s1.tex`:12 | yes, 640 kept |
| R (SZ, SZK, extensions) | Lemmas Ref, Meas; Propositions Transfer, Family; Lemma Tail (1)–(3); Steps 1–3 | A | yes |
| R (Bridge) | $5n^{-4c_HM}$, $10n^{-4c_HM}$; $c_H$, $M_0$ free of $c_w$ | `c2g_s2.tex`:246–249 | yes, exact form |
| R (Bridge (ii)) | conclusions of Part I(ii) | `c2g_s3` | by statement |
| R (counterexample) | §0.2 notation, (0.1), (D1), (D2), (D4), (D5) with a general floor $g$ | `c2g_s0.tex`:37, 65–87 | yes |
| R, A | `lem:B-score`(a), (b), (d), (h); `lem:B-aux-chi`(a); `lem:B-post`(a), (b), (d); `lem:B-scale`(f); `thm:dist`, `thm:select`, `prop:B-R2` | paper | see S6 |

## E. Completeness

- **Part II(i).** Proposition Transfer(i) with (K); (K) from Proposition Family: (a) for (FG) by Steps 1–5, (b), (c)
  for FG-0, FG-H through (FG), (d) for FJ. $\chi=c_t/(5+c_t)$ depends on $(k,C_0,c_0,a_0)$, which for FG-0 are
  $k=1$, $\max\{1,C_0/(2\sqrt{\pi_{\min}})\}$, $\operatorname{Var}(W)/2$, $(1+C_0^2/4)^{-1/2}$: the three cell
  probabilities and $C_0$; for FG-H: $C_0$ only; for FJ: the law of $U$ ($c_U$). This is what the statement says
  (`04_main_results.tex`:294–296). $M_0$, $c_H^{\rm ref}$ are those of Theorem 1 for $(s_{\Cc},A,L,c_\psi,\bar\kappa)$.
- **Part II(ii).** Proposition Transfer(ii): (a) with $\max_{j\in J_n}(1-\PIP_j)$; (b) with the PIP bound and
  $\HPM=\MPM$ in probability; no expectation bound, as the statement says.
- **Remark unit.** Every REMARK-PATH row of `w1/D_audit_part2.md` §1.3 has its proof in R (the writer's table, notes
  of R §6, was checked row by row against R): full cap (R:7–8), (A4.4), "known under A9$'$" (Lemma SZ), "and for the
  laws to which the comparison applies" (Lemma SZK), "returns nothing new" (Bridge), (L1), (L2), A9$'$, local
  departure, wider family, fourth moment, thresholds of Part II, $t_3$, and `prop:B-R2`(b), (c) with the exponent
  $\frac32$.

## F. Clarity

The three units read at least as clearly as P2, with the exceptions listed: S1, S3, S4, S5 and the three dropped
reasons under "Minor". R:91–104 packs four extensions into one paragraph; it is the old text with the headings
removed and is still readable.

## Signed verdict

| Unit | Same proof | Correct |
|---|---|---|
| `c2g_p2a` | **yes** (with the two citations and the union with $\mathsf F$ that rule 11 prescribes) | **yes**; S1 should be fixed for clarity |
| `c2g_p2b` | **yes** | **yes, with S2 and S5** (one definition, one clause) |
| `c2g_rem` | **yes**, except Lemma `A4:lemSZ`, whose proof is new by HQ's ruling D2 | **yes, with S3 and S4** (two wordings) |

Second Fable, 2026-12-09.

## Summary (15 lines)

1. **Blocking for CP-B: none.** All three units are correct as mathematics; every display was recomputed.
2. Constants: every named constant of rule 3 in Part II and the remark unit is identical to the old text ($C_p$, $c_g$, $c_t$ with 1138, $C_t$, $C_{\mathcal W}$, $c_{\mathcal W}$, $C_K$, $c_K$, $\chi$, $n_K$, $M_3$, $I_{\rm FJ}$, $C_p^{\rm FJ}$, $c_t^{\rm FJ}$, $C_{\rm sz}$).
3. Lemma `A4:lemMeas` (short form) establishes what the transfer needs: the same Borel functions $\Psi_i$ of $H_n$ and the same failure set $\mathsf F$ in both experiments.
4. Proposition `A4:propTransfer`(ii): the union with $\mathsf F$ matches Theorem 2's paragraph on $O_P$ word for word, with its two starting indices; the old gap is closed.
5. Step 5 in one line is the old three cases; (A4.2) follows from DLMF 5.6.1 and $\Gamma(z+1)=z\Gamma(z)$ with $e^{-1/2}$ and $8$; Hoeffding (4.16) and Theorem 2 (2.6) are used under their hypotheses.
6. Lemma `A4:lemSZ` from Theorem 1's size clause is exact: level $M=\max\{M_0^{\rm ref},M'/c_H^{\rm ref}\}$, event inclusion, failure convention on both sides, $G_n$ only, $C_{\rm sz}$ kept.
7. The bridge uses $5n^{-4c_HM}$ and $10n^{-4c_HM}$ exactly as `c2g_s2.tex`:246–247 states them.
8. Counterexample: nothing is used that is no longer stated; the closures by `lem:B-score`(d),(b) at the floor $N/2$ and by (D1), (D2), (D4), (D5) of `c2g_s0` are exact.
9. Same proof: yes for all three units; the only new proof is that of Lemma `A4:lemSZ` (HQ ruling D2), and the only replaced proofs are the two citations of rule 11.
10. Should fix S1: A:42, the fitted law is written with the target's $\beta$, $\sigma^2$; write $\beta_{\rm draw}$, $\sigma^2_{\rm draw}$.
11. Should fix S2: B:30, set $M_f:=\lVert f\rVert_\infty$ (it defines the named constant $M_3$). S3: R:109, "The density of $\mathsf T$", not of $U$.
12. Should fix S4: R:168, $\upsilon_n(N/2)$ collides with the sequence $\upsilon_n$ of §3.1; write the value. S5: B:33, say that Lemma `A4:lemKernel` uses only the design part of (FG).
13. Coordination S6: Cor 2G now cites `lem:B-score`(d) and (h); the manager's "must survive" list has (a), (b), (f), (g). S7: redirect `B_assumptions.tex`:508.
14. Minor: three one-clause reasons dropped in the cuts (B:46, B:76, R:74); the controller's F3 on Lemma `A4:lemSZK` is not a gap.
15. Not verified by me: Odlyzko's theorem in the original paper (the desk checked a restatement); `B_assumptions.tex` 520–560.

---

## Final re-check at 54df4e4e

Second Fable, 2026-12-09. Object: `tex/c2g_p2a.tex`, `tex/c2g_p2b.tex`, `tex/c2g_rem.tex` as committed at **54df4e4e**
(md5 prefixes 0f003356c8ca, b955550668e6, 0886a6382aa8).

**Method.** The versions I line-checked above are byte-identical to the blobs at e0d81c4f (md5 c7a7d132d6e7,
2333032a34b2, ff74495de0ed: the prefixes at the head of this file). So `git diff e0d81c4f 54df4e4e` on the three files
is the complete list of changes since that check: 11 hunks (4 in A, 3 in B, 4 in R). I read every changed line in its
context and re-derived what each asserts. No hunk touches the statement of a lemma or proposition, a displayed
constant, or a threshold: all eleven are inside proofs, except the roadmap sentence after Proposition `A4:propFamily`.
Also checked at 54df4e4e: no control character, braces and dollars balanced, no marker (`\todo`, `\Aimp`,
`\AfourImp`) in the three files; each unit builds with "tex errors: 0" (A 4 pages, B 2, R 4). The working tree differs
from 54df4e4e in R only by one re-wrapped line (R:77–78, no change of content).

| Item of the first check | Where at 54df4e4e | Resolved? | Re-derivation |
|---|---|---|---|
| S1: fitted law written with the target's $\beta$, $\sigma^2$ | A:38–46 | **yes** | the response-scale draw is $(\vartheta_S,v_{\rm draw})$, $b_{{\rm draw},j}=\vartheta_j/\hat s_j$ on $S$; mean $\bar y+(x-\bar x)^\top b_{\rm draw}$, variance $v_{\rm draw}$: this is `lem:B-score`(h) with `lem:B-scale`(f). The centred cross-products now come from "the first row (the means) and the other blocks (the raw cross-products)": correct |
| S2: $M_f$ | B:30–31 | **yes** | $M_f:=\lVert f\rVert_\infty$, so $M_3=\pi M_f^3/\sqrt3$ is the old constant. $\Sigma_\xi:=\operatorname{Var}((U,U^2)^\top)$, a $2\times2$ matrix: the same object as before, nonsingular by FJ |
| S3: "its density" | R:110–113 | **yes** | "The density of $\mathsf T$ is $\frac2{\pi\sqrt3}(1+\mathsf t^2/3)^{-2}\ge\frac9{2\pi\sqrt3}\mathsf t^{-4}$ for $\mathsf t^2\ge3$"; the added "$U$ has a bounded density" is true and is the point of the paragraph |
| S4: $\upsilon_n(N/2)$ | R:170–171 | **yes** | $\frac{(n+1)N/2+1}{N/2+1}\ge\frac{(n+1)N/2}{N/2+1}=(n+1)(1+2/N)^{-1}$; no symbol $\upsilon_n$ left in R |
| S5: Lemma `A4:lemKernel` used for FJ | B:33 | **yes** | the sentence says what the proof of the lemma uses (design part of (FG); $Z$ independent of $(W,U)$), and both hold under FJ with $k=0$ |
| Minor: Step 4 of FJ on $\{\lvert T_n\rvert\le R\}$ | B:75–78 | **yes** | on $\{\lvert T_n\rvert\le R\}$, $\lvert v\rvert>R$ forces the second event; the first bound covers $\{\lvert T_n\rvert>R\}$; total $4e^{-c_t^{\rm FJ}R^2}$ unchanged |
| Minor: reason in (2b) | B:46 | **yes** | restored |
| Minor: reason for $2^j$ in (L2) | R:75–76 | **yes** | restored |
| Minor: $B\supseteq\mathsf F$ in Lemma `A4:lemSZK` | R:36–38 | **yes** | the loss is read as $1$ on $\mathsf F$ and $n^{-M''}<1$; line 38 reads `$C_{\rm sz}/\chi'\ge1$` correctly (no corrupted macro left) |
| Other change: three uses of `lem:B-post` in Proposition `A4:propTransfer`(ii) | A:72–74 | correct | (d) gives $\max_{j\in J_n}(1-\PIP_j)\le1-\Pi(S\supseteq J_n\mid\DnC)$ (true on every data set off $\mathsf F$, in particular off $E_2$); (a) is the PIP bound off $\mathsf F$; (b) gives $\HPM=\MPM=S_0^{\Cc}$ off $E_3$ once $K_{\varepsilon'}r_n<\frac12$ |
| Other changes: "a set of $H_n$-values"; "(b)--(d) are proved after Step 5"; "Else take" | A:69, 101, 234 | wording only | — |

Already in the version of the first check, and unchanged: Lemma `A4:lemHoef` with Hoeffding (1963) eq. (4.16) and
Theorem 2, eq. (2.6) (A:195–196); (A4.2) through DLMF 5.6.1 and $\Gamma(z+1)=z\Gamma(z)$ (A:145–147); Chernoff's bound in
step (2) of Lemma `A4:lemTail` (A:216–217); the Theorem 1 constants as symbols in R.

**Nothing changed for the worse.** Statements, named constants and steps at 54df4e4e are those I checked, plus the
fixes above. Sections A to F of this file stand for the committed text. Still open, none of them in these three
files: S6 (tell the manager that `lem:B-score`(d), (h) must survive), S7 (redirect `B_assumptions.tex`:508), the two
wording points for the Writing Dept, and Odlyzko's theorem read only through a restatement. Cosmetic leftovers in A
(the bare "(A4.3)" after the inline formula at A:162; $\Psi$ used for two things) do not affect correctness.

### Signed verdict at 54df4e4e

| Unit | Same proof | Correct | Blocking for CP-B |
|---|---|---|---|
| `c2g_p2a` | yes | **yes** | none |
| `c2g_p2b` | yes | **yes** | none |
| `c2g_rem` | yes, except Lemma `A4:lemSZ` (new proof by HQ ruling D2) | **yes** | none |

Second Fable (non-author of the three units), 2026-12-09.
