# Corollary 2G: Lean handoff note (C2G → Lean Department)

Written 2026-12-08 night by the W2-lean research agent of Team C2G, branch `dept/theory-c2g-short`. It covers the
proof of `cor:manyG` (Corollary 2G) as written now. The shortened tex (CP-B) is the **same proof**: the same
assumptions, statement, events, lemmas, constants and labels. So this skeleton is stable.

**Sources.**
- **P1:n** is line n of `Manuscript/jrssb_draft/appendix/A4_cor2g_part1.tex` (Part I, §0–§3).
- **P2:n** is line n of `A4_cor2g_part2.tex`.
- **S4:n** is line n of `sections/04_main_results.tex` (statement S4:234–329; Theorems 1, 2 at S4:23–92).
- **S3:n** is line n of `sections/03_assumptions.tex`.
- The checks: `w1/A_linecheck_part1.md` (cited as **A§**) and `w1/N2_part2_math.md` (cited as **N2**). No error was found
  in either part; every constant was recomputed.

**Out of scope for Lean.** P2:429–731 is not part of the corollary: the $t_3$ paragraph, (L1), (L2), the proofs of
the remarks, and the R2 counterexample. One fact is kept for the record: the size bound (SZ) for the Gaussian
reference is now proved from the size clause of Theorem 1. It is not part of the corollary.

**What changes in the shortened text** (`W2_RULES.md` §3). Labels are unchanged; only these points move.
1. $\delta_n:=51L^2\sqrt{\{q\log(9n^A)+(\log n)^2+3\}/n}$, with $\log(9n^A)$ in place of $\log(9p)$. Every
   threshold is then free of the sequence $p_n$.
2. (D5) becomes one item with two halves, each under its own floor hypothesis. (D10) is kept as its stated
   consequence.
3. (D8) moves to §2.8 and (D9) to §2.6, under the same labels.
4. (D7) loses its third claim, which nothing uses.
5. Removed: (U1) (cite (D11) instead), `A4:cor3.4`, `A4:remSC` (items (1) and (2) go inline) and `A4:lemHyp`.
6. Eq. (3.1) moves into Lemma 3.1.
7. Lemma 2.2: the first clause of (E3$'$) is valid for $1\le t\le(\log n)^2$.
8. §3:
   - $\tilde\delta_n$ is *defined* as $\varepsilon_2$ at $t=\log n$.
   - (S2) clauses 1–2 and (S3) clause 1 are citations of (E1$'$), (N2$'$) and (E3$'$) at $t=\log n$.
9. $n_{\rm II}$ drops "$n\ge5$" and "$\log n\ge2$". $\lambda_2$ and $\mathfrak q_n$ are unchanged.
10. (F$_\lambda$) is proved through $\mathcal E_2(q)$ (§3 below, node 33).
11. Transfer (ii) applies (K) to the union of the failure set and the loss event.
12. In the paper, Hoeffding is cited (Hoeffding 1963, eq. (4.16) and Thm 2) and so is (A4.2) (DLMF 5.6.1).
    **For Lean, the in-house proofs are the ones to formalise** (§4.4).
13. Part II notation: $(\gamma,\eta)\to(\chi,\chi')$ and $\gamma_{n\times m}\to\mathsf N_{n\times m}$.

---

## 1. Scope and target statements

### Common setting (S4:242–254, P1:38–68)
- $\Cc=\Cc_n$ with $2\le p:=\abs{\Cc}\le n^A$, $A\ge1$.
- The target $(\alpha,\beta,\sigma)=(\alpha_{\Cc},\bC,\sigC)$ is the best linear predictor; $f_0=P_{x_{\Cc}}\otimes
  N(\alpha+x^\top\beta,\sigma^2)$; $S_0=\SzC=\operatorname{supp}\beta$, $s_0=\abs{S_0}\le s:=s_{\Cc}$.
- $U=\epsC/\sigC$ is the standardised residual.
- $\epsilon_n=\sqrt{M\log n/n}$ and $\rnk=p^{\varkappa-1}\sqrt{(\log n)^\varkappa/n}$.
- **Failure convention**, as for Theorems 1 and 2: a data set with $\pret<2$ or a constant response counts as a
  failure (Lean `Exceptional D`).
- **Size-capped posterior** $\Piw(\cdot\mid\DnC)=\Pi(\cdot\mid\abs S\le\mbar,\DnC)$.
  - $\mbar$ is a deterministic integer with $s\le\mbar\le c_w\log n$, defined only for $n$ with $c_w\log n\ge s$.
  - P1:96–103 shows that $\Piw$ equals the posterior with cap $\min(\mbar,K_{\rm cap})$, and that
    $\pi^w(S)=\ell(S)/\sum_{\Om^w}\ell$.

### Part I (assume A9$''$, A10, candidate A3–A6, R1 ($K\ge1$), R2 ($1\le\varkappa<1+\frac1{2A}$))

**I(i)** (S4:266–271; proof P1:622–631).
- $c_H:=1/(4C_\star^2)$ and $M_0:=\max\{1,C_\star^2M_{0\star}\}$ (explicit, §5).
- These depend only on $(s,A,c_\psi,\bar\kappa,K,\varkappa)$, not on $L$ or $c_w$ (P1:400). The statement says "on
  $(s_{\Cc},A,L,c_\psi,\bar\kappa,K,\varkappa)$, not on $c_w$", so the proof gives slightly more.

For every $c_w>0$ and $M\ge M_0$, and every $n\ge n_0(M)$:
$$\Ps\big[\text{fail}\ \vee\ \Piw\{d_H(f,f_0)>\epsilon_n\mid\DnC\}>n^{-c_HM}\big]\le n^{-c_HM}.$$

The threshold is $n_0(M)=\max\{n_{\rm I},n_c,\lceil e^{M/C_\star^2}\rceil,\lceil10^{1/(3c_H)}\rceil\}$ (P1:624):
- $n_c$ is the onset of A4, A5 and R2 at the single window $c=c_w+s$;
- $n_{\rm I}$ depends on the constants, on $L$ and on $c_w$ (§5).

The proof works at $t:=M\log n/C_\star^2$ and gives the stronger bounds $5e^{-t}=5n^{-4c_HM}$ and $10e^{-t}$
(P1:628–629).

**I(ii)** (S4:272–287; proof P1:924–960). Assume also $s_0\ge1$ and the candidate A7$'^\varkappa$(a), with $\varphi$ and
$j_*=\jzk=\lceil(A+\frac12)s_0/\vartheta\rceil+1$. Fix $C_\beta>\Csel(s,A,\varkappa)$, where
$\Csel=4\{\max_{1\le s_0\le s}c_0^\varkappa(s_0,A)\}^{1/2}$ is explicit (§5). Let
$J_n=\{j\in S_0:\varphi b^{\Cc}_j\ge C_\beta\sqrt{\log(p\sqrt n)/n}\}$.

$O_P$ is unfolded as in §3.5 (P1:925–949). For every $\varepsilon\in(0,1)$:
- $\Theta_\varepsilon\ge1$ is chosen with $4e\max_{s_0\le s}\max\{K_{s_0,0},K_{s_0,j_*}\}\Theta_\varepsilon^{-1/2}\le\varepsilon/3$;
- $K_\varepsilon:=2^se(1+\Theta_\varepsilon C_{\mathfrak q})+2^s\Theta_\varepsilon$ depends only on
  $(\varepsilon,s,A,c_\psi,\varkappa)$;
- $n_\varepsilon:=\max\{n_{\rm II},n_c,\lceil36/\varepsilon\rceil\}$.

The claims:
- **(a)** For all $n\ge n_\varepsilon$: $\Ps[\text{fail}\vee 1-\Piw(S\supseteq J_n\mid\DnC)>K_\varepsilon\rnk]\le\varepsilon$.
  If $J_n=\emptyset$ the loss is 0. Part I(ii)(a) makes **no** claim about inclusion probabilities.
- **(b)** Under A7$'$(b) from $n_\beta$ on, for $n\ge\max\{n_\varepsilon,n_\beta\}$:
  $\Ps[\text{fail}\vee1-\Piw(S_0\mid\DnC)>(K_\varepsilon+\Theta_\varepsilon C_{\mathfrak q})\rnk]\le\varepsilon$.
- **(b), deterministic.** On every non-failed data set,
  $\max_j\abs{\PIP^w_j-\ind{j\in S_0}}\le1-\Piw(S_0\mid\DnC)$.
- **(b), limit.** $\Ps(\HPM^w=\MPM^w=S_0)\to1$: for $n$ also beyond the index where
  $(K_\varepsilon+\Theta_\varepsilon C_{\mathfrak q})\rnk<\frac12$, $\Ps(\text{fail}\vee\neg(\HPM^w=\MPM^w=S_0))\le\varepsilon$.
- All starting indices depend on $c_w$ (through $n_{\rm II}$ and $n_c$).

### Part II (assume A9$''$, A10, candidate A3–A6, and one of FG-0, FG-H, FJ)

**II(i)** (S4:294–299; proof P2:96–100).
- $\chi$ is explicit: $\chi=c_t/(5+c_t)$ for (FG), with $c_t$ in §5, and $\chi=c_t^{\rm FJ}/(5+c_t^{\rm FJ})$ for (FJ).
- $M_0$ and $c_H^{\rm ref}$ are **Theorem 1's** constants for $(s,A,L,c_\psi,\bar\kappa)$.

For every fixed $\chi'<\chi$, every $M\ge M_0$ and all large $n$:
$$\Ps[\text{fail}\vee\Pi\{d_H(f,f_0)>\epsilon_n\mid\DnC\}>n^{-\chi'c_H^{\rm ref}M}]\le n^{-\chi'c_H^{\rm ref}M}.$$

"All large $n$" means: $n\ge n_0^{\rm ref}(M)$ (Theorem 1 applied to the reference), $n\ge n_K$, and
$C_Kn^{-\chi c^{\rm ref}_HM}+C_Ke^{-c_Kn}\le n^{-\chi'c^{\rm ref}_HM}$. This is existential, as in Lean's
`thm_th_dist` ("$\exists n_0$" after the law).

**II(ii)** (S4:301–311; proof P2:102–108). Assume $s_0\ge1$, the candidate A7$'$(a), and $C_\beta>\Csel(s,A)$ (Theorem 2's
constant).
- **(a)** Theorem 2(a) for $\Pi$, with $(S_0,b^{\Cc}_j,p)$:
  - $1-\Pi(S\supseteq J_n\mid\DnC)=O_P(r_n)$ and $\max_{j\in J_n}(1-\PIP_j)=O_P(r_n)$;
  - if $J_n=\emptyset$, $\Pi(S\supseteq J_n\mid\DnC)=1$ on every data set with a defined posterior.
- **(b)** Under the candidate A7$'$(b): $1-\Pi(S_0\mid\DnC)=O_P(r_n)$; the deterministic PIP bound; and
  $\Ps(\HPM=\MPM=S_0)\to1$.
- **$O_P$ unfolded.** For $\varepsilon$, take Theorem 2's $(K_{\varepsilon'},n'_{\varepsilon'})$ at
  $\varepsilon'=(\varepsilon/2C_K)^{1/\chi}$. Then $n\ge\max\{n_{C_q+1},n'_{\varepsilon'},n_K,\log(2C_K/\varepsilon)/c_K\}$,
  and also $n\ge n_\beta$ in (b).
- **Failure set** (the fix of item 11). Apply (K) to $F_{\rm undef}\cup\{\Psi_i>K_{\varepsilon'}r_n\}$, where
  $F_{\rm undef}$ is the set of data sets with no defined posterior.

### What the corollary does NOT claim
- No model-size clause in (i), in either part.
- No expectation bound $\Es\{1-\Pi(S_0)\}$.
- No rate for $\Ps(\HPM=\MPM=S_0)$; only that it tends to 1.
- Exact selection holds in probability only.
- Part I says nothing about $\Pi$ itself, so nothing about the method's $\PIP_j$, $\HPM$ or $\MPM$ (S4:262–264).
- Part II is claimed only for the three families.

### How to mirror the signed Lean statements
- **Part I(i)**: mirror `SmcBvs.thm_th_dist` and its window companion `thm_th_dist_window` (`Lean/SmcBvs/ThmD/Proof.lean`).
  - Use the same `TruthSeq tr` for the *target* $(\Cc,\alpha,\beta,\sigma,P_{x_{\Cc}})$, the same `P n` (data law)
    and `Exceptional D`, the same `dH tr n D S θ v` and `epsN M n`.
  - Replace `postProb` by a new `postProbW D mbar` (§2).
  - The event is `{D | Exceptional D ∨ n^(-cH*M) < postProbW D mbar (fun S θ v => epsN M n < dH tr n D S θ v)}`, and
    its outer measure is `≤ ofReal (n^(-cH*M))`.
  - Window form: `SubGaussianAt`, `NoNearCollinearityAt` and a new `ScoreVarAt` at window `cw + s`, at `n`, with
    `N : ℝ → ℕ` chosen before the law.
  - **This form is possible only because of the new $\delta_n$.** With $\log(9p)$, $n_{\rm I}$ depended on $p_n$.
- **Part I(ii)**: mirror item 1 of `SmcBvs.thm_th_select` (`Lean/SmcBvs/ThmS/Proof.lean`).
  - Use `∀ ε > 0, ∃ Kε, …` with the failure event `{D | Exceptional D ∨ Kε * rNk n p ϰ < 1 - postProbW …}`.
  - Use the `BetaMinAt`/`nβ` pattern, and `IsHPM` ("every tie rule") for HPM$^w$.
  - Put the PIP bound in the "deterministic on non-exceptional data" form of items 2–3.
  - A new rate `rNk n p ϰ` is needed. Lean's `rN` is $p$-free and $\varkappa=1$; at $\varkappa=1$, `rNk = rN`.
- **Part II**: reuse `thm_th_dist` and `thm_th_select` as black boxes. The reference experiment is `tr.iidLaw n`, and
  `GaussianLinearModel tr (fun n => tr.iidLaw n)` holds by `⟨σ_pos, fun _ => rfl⟩`. Open point 4 explains how to name
  "Theorem 1's $c_H^{\rm ref}$".

## 2. Assumptions as Lean hypotheses

Existing structures are in `Lean/SmcBvs/Assumptions/Basic.lean`, `ThmS/Statement.lean` and `ThmD/Companion.lean`.

| Assumption | Content | Lean |
|---|---|---|
| A9$''$ (S3:201) | i.i.d. rows $(x_{\Cc},y)$, $Ey^2<\infty$, $E\norm{x}^2<\infty$, $\Var(x_{\Cc})$ nonsingular, $\sigC^2>0$. The target is defined by the normal equations (P0) (P1:59–63) | **New.** E.g. `CandFramework tr Q P`: `P n = Measure.pi (fun _ => Q n)`; the x-marginal of `Q n` is `tr.Px n`; second moments; for $r=y-\alpha-x^\top\beta$: $E r=0$, $E[x_jr]=0$ for all $j$, $Er^2=\sigma^2>0$. This replaces `GaussianLinearModel` |
| A10 (S3:182) | $\abs{S_0}\le s$ | `Sparsity tr s` (reuse) |
| A3 | $2\le p\le n^A$ | `Dimension tr A` (reuse; L-6: for $n\ge2$) |
| A4 (cand.) | sub-Gaussian $w^\top\zeta$ on sparse sets | `SubGaussian tr L`, `SubGaussianAt tr L c n` (reuse; they read only `tr.Px`) |
| A5 (cand.) | $n\lambda_{\min}\Corr(x_T)\ge c_\psi$ | `NoNearCollinearity`, `NoNearCollinearityAt` (reuse) |
| A6 (cand.) | $\Var(x^\top\beta)\le\bar\kappa\sigma^2$ | `BoundedSNR tr κbar` (reuse) |
| R1 (S3:210) | $Ee^{tU}\le e^{K^2t^2/2}$, $K\ge1$ | **New**, a lower-integral (L-4) mgf bound on `Q n` |
| R2 (S3:220) | $1\le\varkappa<1+\frac1{2A}$; for every $c$ there is $n_c$ such that $E[(w^\top\zeta)^2\epsC^2]\le\varkappa\sigC^2\Var(w^\top\zeta)$ for $w$ on at most $c\log n$ candidates | **New**: `ScoreVar tr Q A ϰ` plus the window form `ScoreVarAt tr Q ϰ c n` |
| A7$'^\varkappa$(a) (S3:237) | A7$'$(a) with $j_0^\varkappa=\lceil(2A+1)s_0/\{1-2A(\varkappa-1)\}\rceil+1$ | **New**, a copy of `SmallSetFloor` with `j0kap A ϰ s0`. At $\varkappa=1$ it equals `j0sel` (prove it) |
| A7$'$(a), (b) (cand.) | as in Theorem 2 | `SmallSetFloor`, `BetaMinAt`, `Jsel` (reuse; `tNp n p`) |
| $\Piw$, $\PIP^w$, $\HPM^w$, $\MPM^w$ | posterior conditioned on $\abs S\le\mbar$ | **New**. Either `postProbW D m E := postProb D (E ∧ card ≤ m) / postProb D (card ≤ m)`, or the posterior with `Omega` capped at `min m (capK n p)`. P1:96–99 proves they are equal; one lemma (open point 2) |
| FG-0 (S3:250) | three-level $x_1$; $(x_{-1},y)\mid x_1$ Gaussian, with a common covariance and $E[x_{-1}\mid x_1]$ affine; $(\max g-\min g)/\tau\le C_0$ | **New** structure on `Q n` |
| FG-H (S3:263) | $x_{\Cc}$ Gaussian; factor $F\perp x$; $y\mid F,x\sim N(g(F)+x^\top\vartheta,\tau^2)$; range of $g$ at most $C_0\tau$ | **New** |
| FJ (S3:277) | $x_{\Cc}$ Gaussian; $U\perp x$ with a fixed law: mean 0, variance 1, density $\le M_f$, support in $[-c_U,c_U]$, $\Cov(U,U^2)$ nonsingular | **New**. Write "density $\le M_f$" as `law U ≤ M_f • volume` |
| (FG), internal (P2:118–127) | $x=B_n^\top w+L_n^\top z$; $U=V+a_ne$; bounds $C_0,c_0,a_0$; $\E[wU]=0$, $\E U^2=1$ | **New** (needed for (a)–(c)) |
| (K) (P2:17–20) | $P_n^H(B)\le C_KG_n^H(B)^\chi+C_Ke^{-c_Kn}$ for $n\ge n_K$ | **New** Prop. It could also be stated for rotation-invariant data sets (open point 6) |

## 3. Proof skeleton as a dependency DAG (in formalisation order)

**Kinds.**
- **LA**: deterministic linear algebra or arithmetic.
- **PD**: probability on the design rows only.
- **PJ**: probability on the joint row law of $(x_i,\varepsilon_i)$. Design and residual are **not** independent.
- **PC**: conditional law of a posterior draw (no data law).
- **AS**: assembly on events.
- **MT**: measure theory of Part II.

**Size** (rough Lean cost): S is below about 150 lines, M is 150–600, L is above 600.

### Part I

| # | Node (label) | Lines | Statement (one line) | Depends on | Kind | Size |
|---|---|---|---|---|---|---|
| 1 | §0.1 reduction, (P0) `A4:eqP0` | P1:50–68 | posterior of $(y-\alpha)/\sigma$ is the image of the posterior; $d_H$ preserved; (P0): $E\varepsilon=0$, $E\varepsilon^2=1$, $E\zeta_j\varepsilon=0$ | `lem:B-scale`(a)–(d),(f) | LA | S (reuse) |
| 2 | §0.2 contrast coordinates, $\ell(S)$; `A4:eq0.1` | P1:70–91 | $\pi(S)\propto\ell(S)=w(\abs S)D_S^{-1/2}(2b+Q_S)^{-\nu}$; $y_c=\mu_c+e$, $\mu_c\in\operatorname{col}X_{c,S_0}$, $\norm{\mu_c}=\norm\mu$ | `lem:B-score`(a),(b),(h) | LA | S–M (reuse) |
| 3 | capped posterior, `A4:eq0.2` | P1:93–103 | $\pi^w(S)=\ell(S)/\sum_{\Om^w}\ell$; $\pi^w(S)\le\ell(S)/\ell(S_0)$ | 2 | LA | S |
| 4 | §0.3 window $q=\lfloor(c_w+s)\log n\rfloor$ | P1:105–109 | $\abs{S\cup S_0}\le q$ for $\abs S\le\mbar$ | — | LA | S |
| 5 | (D1) | P1:114–117 | $0\preceq M_S\preceq\frac n{n+1}P_S$; monotone in $S$; $\lambda_{\min}(G_S)\ge g\Rightarrow M_S\succeq\frac n{n+1}(1-\frac1{(n+1)g})P_S$. **The exact form is needed for (3.1)** | 2 | LA | S (exists) |
| 6 | (D5)+(D10) | P1:128–130, 157–163 | upper half: floor $g$ on the smaller set, $M_T-M_S\preceq\frac n{n+1}[(P_T-P_S)+\eta(g)P_S]$; lower half: floor on $T$, $M_T-M_S\succeq\frac n{n+1}[(P_T-P_S)-\eta(g)P_T]$; (D10): $Q_{S_0}-Q_S\le\frac n{n+1}[\norm{(P_S-P_{S_0})e}^2+\norm{y_c}^2/((n+1)g)]$ | 5, (0.1) | LA | S |
| 7 | (D2) | P1:118–119 | $1\le D_S\le(n+1)^{\abs S}$; $D_T/D_S\le(n+1)^{\abs T-\abs S}$ | — | LA | S (exists) |
| 8 | (D3) | P1:120–124 | $w(k)/w(k')\le(2p)^{k'-k}$; $\binom{p-s_0}j\frac{w(s_0+j)}{w(s_0)}\le2(j+1)^{s_0}2^{-j}$; $1/w(s_0)\le2(2p)^{s_0}$; $\sum_Sw(\abs S)=1$ | — | LA | S (exists) |
| 9 | (D4) | P1:125–127 | $Q_S$ = ridge minimum; $Q_{S_0}\le\norm e^2+\rho'$ | — | LA | S (exists) |
| 10 | (D6) | P1:131–133 | **general floor** (corrected 2026-12-09): if $J(S)=S_0\setminus S\ne\emptyset$ and $\lambda_{\min}(G_{S\cup S_0})\ge g>0$, then $\Delta_S:=\norm{(I-P_S)\mu_c}^2\ge g\norm{\theta^*_{J(S)}}^2$. Single use: (U3), at $g=N\varphi_0^2$ from (F$_\lambda$) | — | LA | S (exists, ThmS) |
| 11 | (D7) | P1:134–136 | PIP bound; $\pi(S_0)>\frac12\Rightarrow\HPM=\MPM=S_0$; valid for any probability on models | — | LA | S (generalise) |
| 12 | (D11) | P1:164–170 | $\ell(S)/\ell(S\cup S_0)\le(2p)^{\abs{J(S)}}(n+1)^{\abs{J(S)}/2}$ | 5, 7, 8 | LA | S (exists, ThmS) |
| 13 | (D8) (moves to §2.8) | P1:137–146 | $d_H^2\le(v-1)^2+\E_x\min\{1,\Delta^2/4\}$; in-sample identity $n^{-1}\sum\Delta(x_i)^2=\bar\varepsilon^2+\norm{\hat\mu-\mu}^2/n$ | `lem:B-hell`(a),(b) | LA | S (exists) |
| 14 | (D9) (moves to §2.6) | P1:147–156 | given $(S,y)$: $(b+Q_S/2)/v\sim$ Gamma$(\nu,1)$, $\nu=0.01+n/2$; $\theta_S\mid v\sim N(\hat\theta_S,nvH_S^{-1})$; Gamma tails $\nu\pm\sqrt{2\nu x}(+x)$; $\P(\chi^2_r\ge2d\log2+4x)\le e^{-x}$ | `lem:B-score`(h) | PC | S (exists) |
| 15 | Lemma B `A4:lemB` (a),(b),(c) | P1:177–200 | (a) $Ee^{\lambda\mathsf x^2}\le(1-2\lambda c^2)^{-1/2}$; (b) $\P\{\abs{\frac1n\sum(\mathsf x_i^2-1)}\ge\tau\}\le2e^{-n\tau^2/(640c^4)}$, $\tau\le1$; (c) mean, $2e^{-n\tau^2/(2c^2)}$ | i.i.d. | PJ | M |
| 16 | Nets | P1:202–208 | $\rho$-net with at most $(1+2/\rho)^d$ points; $\norm F\le2\max_{\mathcal N_{1/4}}\abs{a^\top Fa}$; $\norm m\le2\max_{\mathcal N_{1/2}}a^\top m$ | — | LA | S (partly exists) |
| 17 | whitened blocks | P1:212–222 | $u_{\mathsf D}$, $u_{\mathsf D\mid\mathsf A}$, stacked block has identity covariance | A9$''$ | LA | S–M |
| 18 | Lemma E3 `A4:lemE3` | P1:224–263 | $\P(\mathcal E_3(q,t)^c)\le e^{-t}$ when $\delta_n(q,t)\le\frac18$; (i) whitened-block bounds $\norm{\hat G-I}\le2\delta$; (ii) (corrected 2026-12-09) on $\mathcal E_3(q,t)$ the events $\mathcal E_1$, $\mathcal E_2(q)$ hold, and $\mathcal E_0$ holds **if $s_0\le q$**; that is, $\mathcal E_3(q,t)\subseteq\mathcal E^+_{\rm des}(q)$ **when $s_0\le q$** (without it only $\mathcal E_3\subseteq\mathcal E_1\cap\mathcal E_2(q)$) | 15, 16, 17, A4 | PD | M–L |
| 19 | (WF), (DG), (E), (C) | P1:265–279 | on $\mathcal E_3$: $\lambda_{\min}(G_T)\ge g_0=c_\psi/8$; $D_{S\cup J}/D_S\ge[c_D(n+1)]^{\abs J}$; $\norm\mu^2\le nM_E$; $\norm{\theta^*}^2\le nM_C$ | 18, `lem:B-des`(i),(iii),(iv),(v), A5, A6 | LA on PD event | M (mostly exists) |
| 20 | Lemma SC (a) `A4:lemSC` | P1:288–316 | $\log Ee^{\theta^\top\mathsf W}\le\frac\varkappa2\norm\theta^2+3\mathsf b^3\norm\theta^3/\sqrt n$ for $\norm\theta\le\sqrt n/(4\mathsf b)$ | 15(a), (P0), R1, R2, A4 | PJ | M |
| 21 | Lemma SC (c) | P1:296–298, 318–330 | $E[e^{\lambda\norm{\mathsf W}^2/2}\mathbf1\{\norm{\mathsf W}\le R_0\}]\le\{1-\lambda\varkappa(R_0)\}^{-d/2}+e^{-2R_0^2}$ | 20, Gaussian randomisation, Tonelli, chi-square Chernoff | PJ | M–L |
| 22 | Lemma SC (b) | P1:293–295, 332–351 | $\P\{\norm{\mathsf W}^2>\varkappa(R_0)(d+2\sqrt{dx}+2x)\}\le3e^{-x}$ (used as $\le\varkappa(R_0)(2d+3x)$, ex-Remark SC(1)) | 20, 21, 16 | PJ | M |
| 23 | Lemma PR `A4:lemPR` | P1:362–389 | on $\mathcal E_3$: $\norm{(P_{\mathsf D}-P_{\mathsf A})e}^2\le(1+5\delta)(\norm{\mathsf W_{\mathsf D\mid\mathsf A}}+3\delta\norm{\mathsf W_{\mathsf A}}+2\delta\sqrt n\abs{\bar\varepsilon})^2$ | 18(i), block inverse | LA | M |
| 24 | §2.1 constants, §2.2 sequences, $n_{\rm I}$ | P1:399–453 | §5 | — | LA | M (arithmetic) |
| 25 | Lemma 2.1 `A4:lem2.1` | P1:465–478 | $\P(\mathcal E_t^c)\le9e^{-t}$ for $1\le t\le(\log n)^2$; $\mathcal E_t=$(D)∩(N1$'$)∩(S) | 18, 15(b),(c), 22, union bounds | PJ | M |
| 26 | Lemma 2.2 `A4:lem2.2` | P1:480–519 | on $\mathcal E_t$: (E0), (E1$'$), (N2$'$), (N3$'$), (E2$'$), (E3$'$), (E4$'$), (E5$'$) | 19, 23, 5, 25's event | LA on event | M |
| 27 | §2.4 Steps 1–5 | P1:521–564 | $\P(\mathcal E_t\cap\mathcal F_2^c)\le e^{-t}$ and $\pi^w(\abs S>d_t)\le e^{-t}$ on $\mathcal E_t\cap\mathcal F_2$ | 6 (D10), 19, 26, 21, 8, 12, $(\sum a_i)^\lambda\le\sum a_i^\lambda$, Markov | PJ+LA | L |
| 28 | §2.5 far models | P1:566–575 | on $\mathcal E_t$: $\pi^w(\mathrm{Far})\le e^{-t}$ | 26, 9, 19(C), 7, 8 | LA | M (Thm 1 analogue) |
| 29 | §2.6 good models | P1:577–594 | on $\mathcal E_t$, for good $S$: $\Piw(\mathrm{Bad}_X\mid S,y)\le3e^{-t}$; includes the $C_X$ line (gap G2) | 26, 14 | PC+LA | M (Thm 1 analogue) |
| 30 | Prop. In-sample core `A4:propXw` | P1:596–605 | $\Piw(\mathrm{Bad}_X)\le5e^{-t}$ on $\mathcal E_t\cap\mathcal F_2$; $\P((\mathcal E_t\cap\mathcal F_2)^c)\le10e^{-t}$ | 25, 27–29 | AS | S |
| 31 | §2.8 window inequality and I(i) | P1:608–631 | on $\mathcal E_2(q)$: $\E_x\Delta^2\le2n^{-1}\sum\Delta(x_i)^2$; then $d_H\le C_\star\sqrt{t/n}$ off $\mathrm{Bad}_X$; plug in $t=M\log n/C_\star^2$ | 13, 18(ii), 30, 1 | AS | M |
| 32 | §3.1 constants, sequences, $\lambda_n$, $\mathfrak q_n$, $n_{\rm II}$ | P1:641–689 | §5 | — | LA | M |
| 33 | Lemma 3.1 `A4:lem3.1`, (G4$'$), (F$_\lambda$), (S1)–(S6), (3.1) | P1:691–766, 862–864 | $\P(\mathcal G_n^c)\le12/n$; (F$_\lambda$): $\lambda_{\min}(G_{S_0\cup J})\ge N\varphi_0^2$ for $\abs J\le j_*$ | 25 at $t=\log n$, 22, 26, 23, 18(ii), A7$'^\varkappa$(a) | PJ+LA | M–L |
| 34 | Lemma 3.2 `A4:lem3.2` | P1:770–785 | $\mathrm{BF}_J\le a_je^{\norm{\mathsf W_J}^2/2}\mathbf1\{\norm{\mathsf W_J}^2\le\bar\varkappa_n\tau_j\}$ | 6, 19, 33 | LA | M |
| 35 | Lemma 3.3 `A4:lem3.3` (a),(b),(c) | P1:790–818 | (a) $E[(\Upsilon^{>j_1}_n)^{\lambda_n}]\le4eK_{s_0,j_1}\mathfrak q_n^{j_1+1}$; (b) $\mathfrak q_n^{1/\lambda_n}\le C_{\mathfrak q}\rnk$, $\mathfrak q_n\le\frac12$; (c) Markov | 21, 8, 34, 32 | PJ+LA | M–L |
| 36 | (U2) `A4:U2` (i)–(iii) | P1:834–867 | for underfitting $S$ with $\abs{J'(S)}\le j_*$: $\ell(S)/\ell(S')\le(2p)^{\abs{J(S)}}(n+1)^{\abs{J(S)}/2}\exp\{-\min(V_S/8,n/5)+\rho_n\}$ | 5, 6, 7, 8, 33 | LA | M (ThmS analogue) |
| 37 | (U3) `A4:U3` | P1:868–876 | if $J(S)\ni j\in J_n^{\rm samp}$: $\ell(S)/\ell(S')\le e^{\rho_n}n^{-2}$ | 10, 33 (F$_\lambda$),(S5), 36 | LA | S–M (ThmS analogue) |
| 38 | Lemma 3.5 `A4:lem3.5` | P1:895–917 | $\sum_{\mathcal U}\ell(S)/\ell(S_0)\le2^{s_0}\kappa_n(1+\Upsilon^{>0}_n)+2^{s_0}Z_n$; $\P(Z_n>\Theta\rnk)\le4eK_{s_0,j_*}\Theta^{-1/2}$ | 12, 34, 35, $n_{\rm II}$ #17 | AS+LA | M |
| 39 | §3.5 proof of I(ii) | P1:924–960 | (a), (b), PIP, HPM/MPM | 3, 11, 33, 35, 37, 38 | AS | M |

### Part II

| # | Node (label) | Lines | Statement (one line) | Depends on | Kind | Size |
|---|---|---|---|---|---|---|
| 40 | $G_n$, $H_n$, (K) `A4:K` | P2:8–20 | reference: Gaussian noise; $H_n=n^{-1}[\mathbf1,X,y]^\top[\mathbf1,X,y]$ | — | def | S |
| 41 | Lemma Ref `A4:lemRef` | P2:22–34 | $G_n$ satisfies A1–A6 and A7$'$ with the same constants; its $f^*=f_0$ | A9$''$, A10 | LA | S |
| 42 | Lemma Meas `A4:lemMeas` | P2:36–79 | $\Psi_1$ ($d_H$ loss), $\Psi_2$, $\Psi_3$ and the failure set are Borel functions of $H_n$, the same in both experiments | `lem:B-score`(a),(h), (D-def. of method) | MT+LA | M–L |
| 43 | Prop. Transfer `A4:propTransfer` (i),(ii) | P2:81–109 | (K) plus Theorems 1 and 2 on $G_n$ give II(i), II(ii) | 41, 42, Thm 1, Thm 2, `lem:B-post` | AS | M |
| 44 | (FG) and Prop. Family `A4:propFamily` | P2:118–139 | (a) (FG)⇒(K); (b) FG-0⊂(FG); (c) FG-H⊂(FG); (d) FJ⇒(K) | 45–57 | AS | S |
| 45 | Step 1, Lemma Kernel `A4:lemKernel` | P2:141–177 | a common Markov kernel $\mathcal K(H_W,t,\ell;\cdot)$ for $H_n$ given $(W,U)$ (Householder $R_\tau$, $Q=OO^\top+O_\perp R_\tau O_\perp^\top$) | rotation invariance of $\mathsf N_{n\times m}$ | MT | L |
| 46 | display (A4.1) `A4:comp` | P2:179–185 | $P_n^H(B)\le(\sup p_W/g_W\text{ on }\mathsf R)\,G_n^H(B)+\P((t,v)\notin\mathsf R)$ | 45, 48, 49 | MT | M |
| 47 | (A4.2) `A4:gam`, (A4.3) `A4:chimax` | P2:188–204 | $e^{-1/2}\sqrt zz^ze^{-z}\le\Gamma(z+1)\le8\sqrt zz^ze^{-z}$ ($z\ge1$); $\sup f_m\le e^{1/2}/\sqrt m$ ($m\ge4$) | real analysis | LA | M |
| 48 | Lemma Dens `A4:lemDens` | P2:206–223 | given $(W,V)$, density of $(t,v)$ is at most $C_p$ ($n\ge k+6$) | 47, Gaussian law of $t,\tau$, noncentral $\chi^2$ | MT | M–L |
| 49 | Lemma Low `A4:lemLow` | P2:229–249 | under $G_n$: $g_W\ge c_ge^{-5R^2}$ on $\mathsf R$ ($n\ge\max\{2(k+1),24\}$, $1\le R\le\sqrt n/8$) | 47, $\chi^2_d$ density | MT+LA | M |
| 50 | Lemma Hoef `A4:lemHoef` | P2:254–269 | Hoeffding's lemma and inequality | (Mathlib, §4.4) | PJ | S |
| 51 | Lemma Tail `A4:lemTail` | P2:271–305 | $\P((t,v)\notin\mathsf R)\le C_te^{-c_tR^2}+C_{\mathcal W}e^{-c_{\mathcal W}n}$; event $\mathcal W$, (2) $t$, (3) $v$ | 50, 15(b) (`A4:lemB`) | PJ | M |
| 52 | Step 5 `A4:step5` | P2:310–322 | optimise $R$ (three clip cases), giving (K) with $\chi=c_t/(5+c_t)$ | 46, 48, 49, 51 | LA | S–M |
| 53 | (FG-0)⊂(FG) `A4:fgfam` | P2:327–349 | representation, BLP residual $h(W)+\tau e$, constants | A9$''$ uniqueness | PJ+LA | M |
| 54 | (FG-H)⊂(FG) | P2:351–357 | $k=0$; $\epsC=h(H)+\tau e$ | A9$''$ | LA | S |
| 55 | (FJ) Step 1 `A4:fj` | P2:364–367 | $k=0$; $(T_n,V_n)\mapsto(t,v)$ with Jacobian $\ge1/\sqrt2$ | 45 | MT | S–M |
| 56 | (FJ) (2a)–(2e) | P2:369–415 | (2a) $\xi_1+\xi_2+\xi_3$ has density $\le M_3$; (2b) $I_6\le(2\pi)^2M_3$; (2c) $\rho_\delta<1$; (2d) $\abs\phi\le e^{-\lambda_-\norm z^2/4}$ near 0; (2e) density of $(T_n,V_n)$ $\le I_{\rm FJ}/(2\pi)^2$ | Fubini, Gaussian integral, polar coordinates | MT | L |
| 57 | (FJ) Steps 3–5 | P2:417–427 | Lemma Low at $k=0$; Hoeffding tails; Step 5 | 49, 50, 51(3), 52 | AS | S |

## 4. Reuse map against the existing Lean tree

Paths are relative to `Lean/SmcBvs/`. Verdicts: **use** (as it stands), **gen** (needs a generalisation; the
Gaussian-specific part is named), **new** (no counterpart). Both existing cores are in Thm 1/2's *fixed-raw-design
frame*:
- the design `X` is fixed;
- the noise is `ε ∼ stdGaussPi n`;
- data are `noiseData X β ε`, `Xmat (DX X)`, `eC ε`, `ycen`.

Cor 2G integrates over the **joint** row law and never conditions on the design. So their deterministic lemmas
transfer, but their probability statements do not.

### 4.1 Posterior representation and deterministic layer

| Cor 2G node | Lean declaration (file) | Verdict |
|---|---|---|
| posterior, $\Om$, prior $w$, cap | `postProb`, `postNum`, `DrawEvent` (`Posterior/Basic`); `Omega`, `modelPrior`, `wPrior`, `capK` (`Prior/ModelPrior`) | use. $\Piw$ is new on top (node 3) |
| $D_S$, $Q_S$, $\nu$, $b$, conditional laws | `DS`, `QS`, `nuPost`, `bPost`, `cond_law_integral`, `marginal_lik_lintegral` (`Posterior/ClosedForm`); `ell`, `ell_le_of_subset`, `ell_ratio_eq` (`Dist/LemmaX/Moment`); `Qc`, `Qc_eq_Qscore`, `exists_contrastBasis`, `ycen_noise` (`Dist/LemmaX/Contrast`); `lr`, `lr_eq`, `postProb_le_sum_lr`, `one_sub_postModel` (`ThmS/FD/Frame`) | use. Lean works in $\R^n$ with centred vectors, not $\R^N$ contrast coordinates (A§1.1 remark 1: the translation is exact). Stay in the Lean frame |
| (D1) | `Msmooth_le_scaled_proj` ($\frac n{n+1}P$), `Msmooth_le_proj`, `Msmooth_posSemidef`, `Msmooth_mono_cols`, `Msmooth_ge_proj_of_gram` and `Msmooth_ge_proj_of_lambdaMin` (**exact** lower bound $\frac n{n+1}(1-\frac1{(n+1)g})P$) (`LinAlg/SpectralCore`); `fd_M_le`, `fd_M_ge` (`ThmS/FD/Super`) | use |
| (D5)/(D10) | two lines from the above; `fd_tdiff` (`ThmS/FD/Super`) is the (D10) step at floor $N\varphi_0^2$ | use / gen (state with a general $g$) |
| (D2), (DG) | `one_le_Dfac`, `Dfac_le_pow_card`, `Dfac_ratio_le`, `Dfac_ratio_ge_lambdaMin` (`LinAlg/SpectralDet`); `DG`, `DG_of_Edes`, `cD` (`Design/B2`) | use |
| (D3) | `wPrior_ratio_le`, `lem_prior_e`, `wPrior_ge`, `lem_prior_a_sum` ($\sum_k\binom pkw(k)=1$) (`Prior/Lemmas`) | use |
| (D4) | `Qscore_le_J`, `Qscore_eq_J_at_min`, `QcScore_le_Jc` (`LinAlg/SpectralCore`) | use |
| (D6) | `signal_lower` (`ThmS/FD/Under`). It needs `FDClass` only for `floor_lam` | gen (pass the floor as a hypothesis) |
| (D7) | `TS.one_sub_pip_le`, `TS.hpm_mpm_of_half` (`ThmS/Summaries`), stated for `postProb` | gen (restate for `postProbW` or any probability on models) |
| (D11) = (U1) | `under_ratio_crude` (`ThmS/FD/Under`): hypotheses `3 ≤ n`, non-constant columns, non-constant $y$ | use |
| (D8) | `dH_sq_le`, `H_id`, `hellinger_sq_le` (`Hellinger/Reduction`). They need no law; the target is `tr` | use |
| (D9) | `igMeasure_tail` (both Gamma tails, real $\nu$), `cond_theta` ($2\abs S\log2+4t$ form) (`Dist/LemmaX/CondLaw`); `gamma_upper`, `gamma_lower`, `lem_chi_a` (`Probability/ChiSquare`) | use. **The real Gamma shape $\nu=0.01+n/2$ is already handled** |
| scale reduction §0.1 | `postProb_affineY`, `dH_affine`, `postProb_dH_affine`, `TruthSeq.affine`, `exceptional_affineY` (`Scale/Basic`) | use for the posterior side. `iidLaw_affine` is Gaussian; the data-law side under A9$''$ (rescale `Q n`) is new |
| §2.5 far models | `far_det`, `far_gap`, `gain_arith`, `far_arith`, `sum_modelPrior_Omega` (`Dist/LemmaX/Far`, `FarAux`) | gen. `far_det` takes `Setting P …` (Thm 1 constants `Par`: `Cd = 34`, Lemma X's $\lambda$) and `NoiseEv` (Gaussian-calibrated N1–N3). Same shape as §2.5 with other constants ($C_N=34+21A$, $\Lambda$, …). `far_gap`, `gain_arith` are pure arithmetic and are likely reusable |
| §2.6 good models | `good_center`, `good_scale`, `good_v`, `good_notbad`, `good_cond` (`Dist/LemmaX/Good`) | gen, for the same reason (`Setting`, `NoiseEv`) |
| §2.4 Step 1 | `BF_pointwise` (`Dist/LemmaX/Moment`) | gen. It bounds $\mathrm{BF}$ by a Gaussian quadratic form `ε ⬝ Dp ε`; Cor 2G needs $\norm{\mathsf W_J}^2$ through (E5$'$) |
| §2.4 Steps 2–5 | `mid_prob`, `layer_sum`, `tau_sum`, `An_le`, `geom_tail`, `rpow_sum_le_sum_rpow'`, `prior_part` (`Dist/LemmaX/Moment`) | `mid_prob` is Gaussian (expectation over ε given X) and is **new** for Cor 2G (Lemma SC(c) on the joint law). The arithmetic helpers (`geom_tail`, `rpow_sum_le_sum_rpow'`, `prior_part`) are use |
| design events $\mathcal E_0,\mathcal E_1,\mathcal E_2(q)$, `lem:B-des` | `E1`, `E2`, `Edes`, `gram_floor`, `FW_of_Edes`, `ND_of_Edes` (`Design/B2`); `E0`, `BR_E`, `BR_C_floor`, `EdesPlus`, `ldes_window`, `ldes_truth`, `DesConclusions` (`Design/BR`) | gen. The **deterministic** consequences (WF, DG, E, C, $\mathcal E_2$ floor) are use. The **probability** of the Lean design event is the fixed-deviation $5pe^{-c_2n/L^4}$ (`ldes_truth`); Cor 2G's Lemma E3 is the $\delta_n$-deviation event with $e^{-t}$, which is **new** |
| Lemma B | `pi_chernoff_ge`, `pi_chernoff_le`, `chernoff_ge`, `SubG` (`Probability/SubExp`); `B1a_col` (`Design/B1`, a Bernstein bound for squared standardised columns, constant 576) | gen. Prove B(a) by the Gaussian trick, then B(b) with $640c^4$ via `pi_chernoff_ge`. B(c) is direct |
| Nets | `exists_net` (any $\varepsilon$; card $\le(1+2/\varepsilon)^{\dim}$), `quad_lower_of_net`, `net_lower` (`LinAlg/Net`); `exists_netQ` (`Design/B2`, 1/10-net) | use `exists_net` at $\frac14$, $\frac12$. The two "factor 2" facts are new (S) |
| Lemma SC (a),(b),(c), Lemma PR, whitened blocks | — | **new** (no non-Gaussian score sums in either tree) |

### 4.2 Theorem 2's Part C against §3.3–§3.4

Binding note: the **paper does not cite** these lemmas. Cor 2G keeps its own (U2), (U3) and Lemma 3.5. The table only
says what has the same deterministic content.

Common pattern: every lemma takes `h : FDHyp s0 A M φ0 g0 c n p X β` and `hG : Good s0 A X β ε`.
- `FDHyp` holds the constants, `NCond` (numeric), and `FDClass` (design class: `floor_lam` = (F$_\lambda$) on window
  `j0sel A s0`, `floor_w` = $g_0$ floor up to `msharp`, `energy` = (E)).
- `Good` = G1–G4 with **Gaussian** constants:
  - G1: $\abs{\norm{e_c}^2-N}\le3\sqrt{N\log n}$;
  - G3: $\chi^2_J\le\tau_{\abs J}$;
  - G4: $N_S\le C_*\log n$.
- Cor 2G instead has (S2): $29K^2\sqrt{n\log n}$; (S4): $\chi^2_J\le(1+5\delta_n)\norm{\mathsf W_J}^2+j\omega^{\rm s}_n$; (S5):
  $N_S\le\varkappa(1+\iota_n)C_*\log n$.
- Cor 2G's window is $\jzk$, and models have $\abs S\le\mbar$ (not `msharp`).

Shared definitions with identical formulas: `etaN` = $\eta_n$, `rhoN` = $\rho_n$, `CAF` = $C_A=8+3A$, `tauJ` = $\tau_j$, `En` =
$E_n$, `VS`, `NS`, `DeltaS`, `chiJ`, `Jsamp` = $J^{\rm samp}_n$, `Lstar` = $\max\{4C_*,32[s_0(A+1)+2]\}$ (at $\varkappa=1$)
(`ThmS/FD/Frame`, `Defs`).

| Cor 2G | `ThmS/FD` declaration | Same content? | What to generalise |
|---|---|---|---|
| (U2)(i) $2b+Q_S\le E_n+V_S$ | `onGood_c` (`OnGood`) | yes | uses `Good` only for $\norm{y_c}$ bounds; pass them as hypotheses |
| (U2)(ii) $E_n$ bounds | `onGood_En` | same role, other constants | replace G1 by (S2) |
| (U2)(iii) sharp bound | `under_ratio_good` (`Under`): conclusion **identical** to (U2)(iii) | yes | replace `hG : Good` and the `msharp`/`j0sel` sizes by: (F$_\lambda$) on $S'$, $N\varphi_0^2\ge1$, $\norm{y_c}^2\le4n(M+1)$, $N/2\le E_n\le2N$, window $\jzk$ |
| (U3) | `under_ratio_signal` (`Under`) gives $\exp\{s_0(A+1)\log n+\rho_n-\min(L\log n/32,n/5)\}$ given $L\ge4C_*$, $L\log n\le\Delta_S$ | yes, at $L=c'$ | replace G4 by "$N_S\le\frac{L}4\log n$" (Cor 2G gets it from (S5) and $n_{\rm II}$ #14) |
| (D6) | `signal_lower` (`Under`) | yes | floor as hypothesis |
| Lemma 3.2 | `superset_ratio` (`Super`), and the arithmetic `fd_det_part`, `fd_score_part`, `fd_tdiff`, `fd_coef` | same skeleton; constants differ ($(1+1/g_0)^{j/2}$ and $\upsilon_n\chi^2_J$ there; $[c_D(n+1)]^{-j/2}$, the $\mathsf W_J$-truncation and $\varepsilon^\flat_n$ here) | reuse the arithmetic lemmas; restate the main one |
| Lemma 3.3 | `ups`, `ups_expect`, `qN`, `qN_le_rN`, `KS`, `KS_summable`, `fd_prior_count` (`SuperExp`); `chi_trunc` (`Chi`) | `ups_expect` is Gaussian (`chi_trunc`) and is replaced by Lemma SC(c). `fd_prior_count`, `KS*` (= $K_{s_0,j_1}$) are reusable | new expectation step |
| Lemma 3.5 | `under_mass_le` (`UnderMass`), `u_fibre_card` (fibres of $S\mapsto S\setminus S_0$, at most $2^{s_0}$) | yes (same decomposition: window part $2^{s_0}\kappa(1+\cdots)$, crude part via $\Upsilon^{>j_0}$) | replace `ups` by $\Upsilon^{>j_1}_n$, `msharp` by $\mbar$, `j0sel` by $\jzk$ |
| $\mathfrak q_n$, rate | `qN`, `qN_le_rN`, `Main.m_logtail` | different (power $\lambda_n$, $\varkappa$) | new arithmetic |

Bottom line: copying `Under`/`UnderMass`/`OnGood` and replacing `Good`/`FDHyp` by explicit numeric hypotheses is
mechanical, and is probably cheaper than generalising them in place, because Thm 2 is signed and frozen. The Lean
Dept decides.

### 4.3 Theorem 1 as a black box (Part II) and the Hellinger side
- **Theorem 1** is `thm_th_dist`. It has an existential `cH`, `M0` and `n0` after the law, and joint size clause
  events. The density-only form `thm_th_dist_density` is exactly what Transfer (i) needs. For "Theorem 1's $c_H$",
  see open point 4.
- **Theorem 2** is `thm_th_select`, item 1: $(K_\varepsilon, n_\varepsilon)$ are chosen before the law, and the
  failure event is `Exceptional D ∨ …`, so the failure-set fix of Transfer (ii) is automatic. Items 2–3 give the
  deterministic clauses.
- **Lemma Ref**: `SelAssumptions` and `GaussianLinearModel` for `tr.iidLaw`. This is trivial once the candidate
  assumptions are on the same `tr`.
- **Measurability**: `meas_postNum`, `meas_postProb_badX` (`Dist/Dist1/Meas`) give the measurability of posterior
  quantities in the data. Lemma Meas needs the factorisation through $H_n$ (or rotation invariance, open point 6).

### 4.4 Probability and Mathlib for Part II

I could **not** check Mathlib in this pass (there is no local `.lake`). The statements below come from the Lean
Dept's own records (`Lean/CP1.md` rows 8 and 10; `DECISIONS.md` L-1: Mathlib rev `065356127b1d`).

| Need | Status |
|---|---|
| Hoeffding's lemma and inequality (node 50) | `CP1.md` rows 8 and 10: "Hoeffding, Hoeffding's lemma FOUND" at this rev, presumably under `HasSubgaussianMGF`; check the exact names. Fallback, in-house (P2:261–268): (a) convexity, $Ee^{rY}\le e^{\mathsf L(\mathsf h)}$, $\mathsf L(\mathsf h)=-\theta\mathsf h+\log(1-\theta+\theta e^{\mathsf h})$, $\mathsf L(0)=\mathsf L'(0)=0$, $\mathsf L''\le\frac14$; (b) Chernoff at $r=4\tau/(n\ell_Y^2)$. Or reuse `pi_chernoff_ge` with (a) |
| Gamma function bounds (A4.2) | Mathlib has `Real.Gamma` and Stirling for factorials only. **Formalise the in-house proof** (P2:192–198, reproduced below) |
| $\chi^2_d$ **law and density** (nodes 48, 49) | The Thm 1 tree avoided the $\chi^2$ law (L-8: mgf only), and `gammaMeasure` exists. Needed: the law of $\norm{O_\perp^\top g}^2$ is Gamma$(d/2,\frac12)$ with its explicit density. **Main gap**: prove it via polar coordinates, or via mgf uniqueness, or by induction on $d$ with Gamma convolution |
| Markov kernels (node 45) | `ProbabilityTheory.Kernel` exists, but a kernel object is not needed. Fix $W$. $\Pr(H_n\in B\mid W,U)=\kappa(t,\ell):=\mathsf N_{n\times m}\{Z':\Psi(H_W,Z',t,\ell)\in B\}$ follows from `stdGaussPi_map_orth` (`Probability/Gaussian`) pointwise in $U$, then Tonelli. **No measurable choice of $Q$, $R_\tau$ or $O(H_W)$ is needed**: $O$ is chosen per fixed $W$, and the inner integral is measurable by Tonelli on $\mathbf1_B(H(Z,U))$ |
| "density bounded by $C$" / "below by $c$ on $\mathsf R$" | Use measure inequalities `μ ≤ C • volume` and `c • volume.restrict R ≤ ν`; no Radon–Nikodym. (A4.1) becomes $\int_{\mathsf R}\kappa\,d\mu_W\le(C_p/c_g)e^{5R^2}\int_{\mathsf R}\kappa\,d\nu_W$ |
| characteristic functions and inversion in $\R^2$ (node 56) | Mathlib has `charFun`, Fourier inversion on inner product spaces, and the Gaussian Fourier transform (names to check at this rev). **HQ ruling (2026-12-09, P2-E):** the paper replaces the in-house Gaussian-mollifier arguments in (2b), (2c), (2e) by citations to Teschl (2014, Theorems 7.4–7.5, Lemmas 7.6–7.7), keeping identical constants ($M_3, I_6, c_\xi, \delta_0, I_{\rm FJ}, C_p^{\rm FJ}$). **Lean keeps the in-house route** (P2:369–415 / `beae3dc1` A4 part 2 l.281–314: Fubini, Gaussian integral, monotone convergence, outer regularity) as the alternate derivation |
| polar and orthogonal change of variables (2a) | `polarCoord`, `integral_comp_polarCoord_symm`, `LinearIsometryEquiv.measurePreserving`: M work |
| Householder | not in Mathlib; explicit matrix algebra (S), only needed pointwise |
| Gram–Schmidt $O(H_W)$ | `gramSchmidtOrthonormalBasis`; pointwise only (see Markov kernels) |

**(A4.2), the proof to formalise** (P2:193–197).
$\Gamma(z+1)=z^ze^{-z}\int_{-z}^\infty\exp\{z\log(1+s/z)-s\}\,ds$.
- *Lower bound.* For $0\le s\le\sqrt z$: $z\log(1+s/z)-s\ge-s^2/(2z)\ge-\frac12$, because $\log(1+u)-u\ge-u^2/2$ for
  $u\ge0$. So the integral is at least $\sqrt z\,e^{-1/2}$, for every $z>0$.
- *Upper bound.* $\log(1+u)-u\le-u^2/2$ on $(-1,0]$ and $\le-u^2/(2(1+u))$ on $[0,\infty)$. So the integrand is:
  - at most $e^{-s^2/(2z)}$ for $s\le0$;
  - at most $e^{-s^2/(4z)}$ for $0\le s\le z$;
  - at most $e^{-s/4}$ for $s\ge z$.

  The three integrals are at most $\sqrt{\pi z/2}$, $\sqrt{\pi z}$ and $4$, and $\sqrt{\pi/2}+\sqrt\pi+4=7.03\le8$ for
  $z\ge1$.
- (A4.3) follows: $\sup f_m=z^ze^{-z}/(2\Gamma(z+1))$ at $x=m-2$, with $z=m/2-1\ge1$, so
  $\sup f_m\le e^{1/2}/(2\sqrt z)\le e^{1/2}/\sqrt m$.

**(F$_\lambda$) in the shortened form** (decision 10; P1:737–738 written out).
- Let $T=S_0\cup J$, $\abs J\le j_*$, $a\in\R^T$, and $w_j:=a_j\operatorname{sd}(x_j)/\hat s_j$.
- Then $a^\top G_Ta=\sum_i(w^\top\zeta_i-w^\top\bar\zeta)^2=n\min_{u\in\R}n^{-1}\sum_i(u+w^\top\zeta_i)^2\ge\frac n2\Var(w^\top\zeta)$,
  by $\mathcal E_2(q)$, which holds since $\mathcal E_3\subseteq\mathcal E_2(q)$ by Lemma E3(ii).
- Next, $\Var(w^\top\zeta)\ge\varphi^2\norm w^2$ by A7$'^\varkappa$(a), and $\norm w^2\ge\frac12\norm a^2$ by $\mathcal E_1$.
- So $a^\top G_Ta\ge\frac n4\varphi^2\norm a^2\ge N\varphi_0^2\norm a^2$.
- Principal submatrices inherit the floor.

## 5. Constants and thresholds (verbatim; P1 lines)

### 5.1 Conventions
- $b_0=a_0=0.01$, $\nu=0.01+n/2$, $N=n-1$, $\varkappa\ge1$ (R2), $K\ge1$ (R1), $L\ge1$, $A\ge1$.
- $q=\lfloor(c_w+s)\log n\rfloor$.
- $\mathsf b:=4LK$ and $\varkappa(R_0):=\varkappa+24\mathsf b^3R_0/\sqrt n$ (P1:286, 291).
- $x_d:=d(\log p+1)+t$ (P1:456).

### 5.2 §2.1 (P1:401–415)
These depend only on $(s,A,c_\psi,\bar\kappa,K,\varkappa)$.
- $M_E=2\bar\kappa$, $M_C=16\bar\kappa/c_\psi$, $B=M_E+M_C$, $g_0=c_\psi/8$, $c_D=g_0/(1+g_0)$, $\rho_w:=2(M_E+1)/g_0$.
- $\vartheta:=\frac12-A(\varkappa-1)>0$; $\lambda:=\frac12(\frac{2A}{2A+1}+\frac1\varkappa)$; $\Gamma:=(4A+2)/\vartheta$;
  $C_j:=16\varkappa/\vartheta$.
- $C_N:=34+21A$; $C_d:=C_j+2$; $C_P:=C_N(C_d+1)$; $C_x:=C_N(C_d+2)/2$.
- $\Lambda:=\max\{32C_x,8C_P,8B,48/\log2\}$; $C_Q:=C_P+2\sqrt{2C_x\Lambda}+\Lambda$; $\bar b:=0.04(M_E+1)$.
- $C_\beta':=\bar b+1+C_Q+29K^2$; $C_v:=2(C_\beta'+6)$; $C_X:=\max\{4(2C_d+4+C_P+\Lambda),C_v\}$.
- $C_\star:=(C_X^2+K^2+C_X/2)^{1/2}$; $C_5:=16\cdot4^se^{\rho_w}$; $M_{0\star}:=\max\{16,(A+1)s,\log C_5\}$.
- **$c_H:=1/(4C_\star^2)$, $M_0:=\max\{1,C_\star^2M_{0\star}\}$.**
- Identities: $1-\lambda\varkappa=\vartheta/(2A+1)$ and $\frac\lambda2-A(1-\lambda)=\vartheta/(2\varkappa)$. At
  $\varkappa=1$: $\lambda=\frac{4A+1}{4A+2}$, $\Gamma=8A+4$, $C_j=32$.

### 5.3 §2.2 (P1:419–431, with the new $\delta_n$)
The level is $t$ with $M_{0\star}\log n\le t\le(\log n)^2$ (2.1).
- $j_1:=\lceil C_jt/\log n\rceil$, $d_t:=s_0+j_1$.
- **$\delta_n:=51L^2\sqrt{\{q\log(9n^A)+(\log n)^2+3\}/n}$**.
- $C_R:=\{48[(c_w+s)(A+2)+1]\}^{1/2}$; $\bar\varkappa_n:=\varkappa+24\mathsf b^3C_R\log n/\sqrt n$.
- $\varepsilon_1:=44K^2\sqrt{t/n}$; $\varepsilon_2:=\varepsilon_1+1.5C_N(q\log n+t)/n$;
  $1+\varepsilon_3:=(n+0.02)/(N(1-\varepsilon_2))$.
- $\Delta_n:=\delta_n(3C_R+3K)\log n$; $\omega_n:=2(2C_R\log n\,\Delta_n+\Delta_n^2)$; $\lambda_2:=\lambda(1+\varepsilon_3)(1+5\delta_n)$.

### 5.4 §3.1 (P1:642–687)
- $j_*:=\lceil(A+\frac12)s_0/\vartheta\rceil+1$; $C_A:=8+3A$; $\tau_j:=C_Aj\log n$;
  $C_*:=2s_0+3[Aj_*+s_0+\log(j_*+1)+1]$.
- $c_0^\varkappa(s_0,A):=\max\{4\varkappa C_*,32[s_0(A+1)+2]\}$; $\Csel(s,A,\varkappa)=4\{\max_{1\le s_0\le s}c_0^\varkappa\}^{1/2}$;
  $c:=C_\beta^2/16$; $c':=\frac12(c+\max_{s_0\le s}c_0^\varkappa)$.
- $\varphi_0:=\varphi/2$; $\eta_n:=1/((n+1)N\varphi_0^2)$; $\rho_n:=8(M_E+1)/(N\varphi_0^2)$;
  $J^{\rm samp}_n:=\{j\in S_0:\theta^{*2}_j\ge c\log n/(n\varphi_0^2)\}$.
- $K_{s_0,j_1}:=\sum_{i\ge0}(j_1+2+i)^{s_0}2^{-i}$; $x_G:=j_*\log p+s_0\log2+\log(j_*+1)+\log n$.
- $\tilde\delta_n:=44K^2\sqrt{\log n/n}+1.5C_N(q+1)\log n/n$ ($=\varepsilon_2$ at $t=\log n$);
  $\delta''_n:=44K^2\sqrt{\log n/n}+(12b_0+8)(M_E+1)/N$.
- $\upsilon_n:=\{1+(0.02n+1)/(n^2-1)\}/(1-\tilde\delta_n)$.
- $\Delta^{\rm s}_n:=\delta_n\{3\sqrt{2C_Aq\log n}+3K\sqrt{\log n}\}$;
  $\omega^{\rm s}_n:=2(2\sqrt{2C_A\log n}\,\Delta^{\rm s}_n+(\Delta^{\rm s}_n)^2)$.
- $1+\varepsilon'_n:=\upsilon_n(1+5\delta_n)$; $\varepsilon^\flat_n:=\varepsilon'_n\bar\varkappa_nC_A\log n/2+\upsilon_n\omega^{\rm s}_n/2$;
  $1+\iota_n:=(1+5\delta_n)(\bar\varkappa_n/\varkappa)\{1+\Delta^{\rm s}_n/\sqrt{C_*\log n}\}^2$.
- $\lambda_n:=(1-1/\log n)/\bar\varkappa_n$; $\mathfrak q_n:=2^{-\lambda_n}p^{1-\lambda_n}[c_D(n+1)]^{-\lambda_n/2}e^{\lambda_n\varepsilon^\flat_n}(\log n)^{1/2}$;
  $C_{\mathfrak q}:=c_D^{-1/2}e^{4A\varkappa+1}$.
- $E_n:=2b+\norm e^2+\frac2{n+1}\norm{y_c}^2$; $\Theta_\varepsilon$ and $K_\varepsilon$ as in §1.

**Probabilities.**
- Lemma 2.1: $9e^{-t}=e^{-t}$ (D) $+4e^{-t}$ (N1$'$) $+\frac6{e-1}e^{-t}$ (S).
- Prop. 2.7: $10e^{-t}$.
- Lemma 3.1: $12/n=9/n+3/n$ (G4$'$).

### 5.5 Part II (P2)
- $C_1:=\max\{1,C_0\}$; $C_p:=2e^{1/2}a_0^{-2}\max\{1,(2\pi a_0^2)^{-(k+1)/2}\}$; $c_g:=(2\pi)^{-(k+1)/2}e^{-2}/8$.
- $c_t:=\min\{\frac{c_0}{4(k+1)C_1^2(1+C_0^2)},\frac1{1138(1+C_0^2)^2}\}$; $C_t:=2(k+1)+2$; $C_{\mathcal W}:=2(k+1)^2$;
  $c_{\mathcal W}:=c_0^2/\{8(k+1)^2(1+C_0^2)^2\}$.
- $n_K:=64(k+1)^2$; $\chi:=c_t/(5+c_t)$; $C_K:=\max\{C_p/c_g+C_t,e^{c_t},C_t+C_{\mathcal W}\}$; $c_K:=\min\{c_{\mathcal W},c_t/64\}$.
- The clip: $R^2:=\log(1/g)/(5+c_t)$ clipped to $[1,n/64]$.
- FG-0: $k=1$, $a_0=(1+C_0^2/4)^{-1/2}$, $\abs V\le\max\{1,C_0/(2\sqrt{\pi_{\min}})\}$, $c_0=\Var(W)/2$.
- FG-H: $k=0$, $c_0=1$, $a_0=(1+C_0^2/4)^{-1/2}$, $\abs V\le C_0$.
- FJ:
  - $M_3:=\pi M_f^3/\sqrt3$; $I_6\le(2\pi)^2M_3$; $c_\xi:=c_U+c_U^2+1$;
    $\delta_0:=\min\{3\lambda_-/(2c_\xi^3),(2/\lambda_+)^{1/2}\}$;
  - $I_{\rm FJ}:=4\pi/\lambda_-+I_6\sup_{n\ge6}n\rho_{\delta_0}^{n-6}$; $C_p^{\rm FJ}:=\sqrt2I_{\rm FJ}/(4\pi^2)$;
  - $c_t^{\rm FJ}:=\min\{1/(2c_U^2),9/(8c_U^4)\}$; $C_t=4$; no $\mathcal W$ term; $n\ge64$.

### 5.6 $n_{\rm I}$: the least $n$ with the conditions below (P1:434–453, A§2.2)
With the new $\delta_n$, $n_{\rm I}$ is a function of the constants, $L$ and $c_w$ only.

| Condition | Used at |
|---|---|
| (a) $n\ge\max\{e^8,2s\}$ | $n\ge3$, $\log n\ge1$ everywhere; in §3, $n\ge5$, $\log n\ge2$; $2s$: $S_0\in\Om^w$ (P1:99), (E0), (S1) |
| (a) $c_w\log n\ge s$; $q\ge1$, $s\le q$ | $\mbar$, $\Piw$ defined (P1:94); Lemma E3 ($q\ge1$); §1.2 ($s_0\le q$); (N2$'$) at $T=S_0$ |
| (b) $\delta_n\le\frac18$ | Lemma E3 hypothesis (P1:471); Lemma PR in (N2$'$), (E5$'$), (S4), (S5); $1-\delta_n-\delta_n^2\ge\frac34$ |
| (b) $\delta_nK\le1$ | (N2$'$) (P1:501), hence (S2) |
| (b) $640K^4(\log n)^2\le n$ | (N1$'$): $\tau\le1$ in Lemma B(b) (P1:472) |
| (c) $C_R\log n\le\sqrt n/(6\mathsf b^3)$ | SC(b) radius in (S) (P1:474) and (G4$'$) (P1:718); SC(c) radius (P1:535, 809) |
| (c) $\bar\varkappa_n\le2$ | (N2$'$), (E5$'$), (S4), (S5) |
| (d) $\varepsilon_1+6C_Nt/N\le\frac12$ | (E2$'$) (P1:508–510) |
| (d) $\varepsilon_2\le\frac12$ | (E3$'$) positivity, $\varepsilon_3$ defined; Step 1 |
| (d) $\bar b+B+N(1+\varepsilon_1)\le2N$ | Far: $2b+Q_{S_0}\le2N$ (P1:572) |
| (d) $t\le8n/\Lambda$ | Far: $\frac n2\log2\ge3t$ (P1:573) |
| (d) $C_v\sqrt{t/n}\le1$ | Good: $\abs{\mathsf g}\le\frac12$, $v\le2$ (P1:587–588) |
| (e) $\lambda_2\le1$; $\lambda_2\bar\varkappa_n\le1-\vartheta/(4A+2)$ | SC(c) hypotheses and the factor $\Gamma^{j/2}$ (P1:536–537) |
| (e) $(1+\varepsilon_3)(\rho_w+\omega_n)\le2\rho_w$ | the factor $e^{\rho_w}$ (P1:538) |
| (f) $e^s(\Gamma/c_D)^{1/2}\le n^{\vartheta/(4\varkappa)}$, $n^{\vartheta/(4\varkappa)}\ge2$ | Step 3: $e^{s_0}\tilde q\le\frac12$ (P1:548) |

Conditions (a)–(c) hold for every $1\le t\le(\log n)^2$. Conditions (d)–(e) hold for every $t$ in (2.1), with the worst
case at $t=(\log n)^2$. Also required: $n\ge n_c$ at $c=c_w+s$.

### 5.7 $n_{\rm II}$: for every $1\le s_0\le s$ and all $n\ge n_{\rm II}$ (P1:679–689, A§2.3; #8 and #11 dropped)

| # | Condition | Used at |
|---|---|---|
| 1 | $n\ge n_{\rm I}$ | Lemma 2.1 at $t=\log n$; Lemmas E3, SC, PR |
| 2 | $s+j_*\le q$ | (G4$'$); (F$_\lambda$); hence (S5), (U2), (U3) |
| 3 | $(Aj_*+j_*+2s+2)\log n\le(\log n)^2$ | radius of (G4$'$): $48(s_0+x_G)\le C_R^2(\log n)^2$ (named at the point of use in the new text) |
| 4 | $\tilde\delta_n\le\frac12$ | (S2), (S3), $E_n\ge N/2$ |
| 5 | $\delta''_n\le1$ | $E_n\le2N$ |
| 6 | $N\varphi_0^2\ge1$ | (U2)(i) |
| 7 | $\rho_n\le1$ | $e^{\rho_n}\le e$ (Lemma 3.3(a), $K_\varepsilon$) |
| 9 | $n/5\ge(c'/32)\log n$ | (U3) |
| 10 | $(\bar\varkappa_n/\varkappa-1)\log n\le1$ | $\varsigma_n\le4/\log n$ (Lemma 3.3(b)) |
| 12 | $\lambda_n\ge\frac12$ | Lemma 3.3(b),(c) |
| 13 | $\varepsilon^\flat_n\le0.1$ | $\frac12e^{1.3}\le e$ (Lemma 3.3(b)) |
| 14 | $\max_{s_0}(1+\iota_n)4\varkappa C_*\le c'$ | (U3): $N_S\le\frac{c'}4\log n$ |
| 15 | $(1-\frac1n)c\ge c'$ | (U3): $\Delta_S\ge c'\log n$ |
| 16 | $C_{\mathfrak q}n^{-\vartheta}(\log n)^{\varkappa/2}\le\frac14$ | $\mathfrak q_n\le\frac12$ |
| 17 | $2^{1.5s}C_{\mathfrak q}^{\,j_*+1}(\log n)^{\varkappa j_*/2}n^{-\vartheta}\le1$ | Lemma 3.5 |

Each condition holds for all large $n$. A§2.4 is the converse table, 26 inequalities → supplier, all closing; it is the
best checklist for the Lean `NCond`-style structure. $n_{\rm II}$ depends on $(s,A,L,c_\psi,\bar\kappa,K,\varkappa,\varphi,C_\beta,c_w)$.

### 5.8 Constants script (A§6), and $C_*(5,2,26)=184+3\log27=193.8875$

At $\varkappa=1.24$ the ceiling ratio is exactly 625, so it must be evaluated in exact arithmetic (in floating point,
$\vartheta=0.020000000000000018$).

```python
import math
from fractions import Fraction as F
def jstar(s0, A, kap):            # kap as a string, e.g. "1.24"
    return math.ceil((2*F(A)+1)*s0 / (1-2*F(A)*(F(kap)-1))) + 1
def Cstar(s0, A, j): return 2*s0 + 3*(A*j + s0 + math.log(j+1) + 1)
print(jstar(5,2,"1"), Cstar(5,2,26))                  # 26  193.887510598013
print(jstar(5,2,"1.24"), 1.24*Cstar(5,2,626))         # 626 4716.120321131154
print(1.24*Cstar(5,2,26), 4*math.sqrt(4*Cstar(5,2,26)))  # 240.42...  111.39479645958707
```

## 6. Suggested staging for one night

Ordered by cost, cheapest first. A–C are realistic tonight; D–F are multi-day.

- **A. Statements and structures (S–M).** The new assumption structures of §2, `postProbW` with its
  cap-equivalence lemma, `rNk`, `j0kap`, and the statements of I(i), I(ii), II(i), II(ii) with `sorry`. Use Thm 1
  and Thm 2 as templates. This is the fidelity checkpoint.
- **B. Deterministic layer (S each, mostly reuse).**
  - (D1)–(D11), the merged (D5)/(D10), and `lem_prior_a_sum` for $\sum w=1$.
  - Lemma PR (block-inverse identity on an abstract $\hat G$ with $\norm{\hat G-I}\le2\delta$).
  - (U2), (U3) and (3.1): copy `under_ratio_good`, `under_ratio_signal` and `onGood_c` with explicit hypotheses.
  - The window inequality of §2.8 on $\mathcal E_2(q)$, and (D8)/(D9) by citation.
- **C. Assembly on abstract events (M).** State Lemma 2.2, Prop. 2.7, Lemma 3.5 and §3.5 with the good events as
  **hypotheses**: "on $\mathcal E_t$" becomes a structure whose fields are (D), (N1$'$), (S) as inequalities. Then
  Lemma 3.5 and §3.5, (a), (b), PIP and HPM/MPM, Part I(i) from Prop. 2.7, and Transfer (i), (ii) from (K), Theorems
  1 and 2, Lemma Ref, and Lemma Meas stated as an axiom-free hypothesis. This leaves only the probability lemmas open.
- **D. The heavy Part I probability (L): Lemma B, Lemma E3, Lemma SC (a),(b),(c).** SC(c) is the hardest: Gaussian
  randomisation with Tonelli on the joint law, truncation, and the chi-square Chernoff for the outer part. After
  those come Lemma 2.1, Lemma 3.1's probability, and the two fractional-moment steps (§2.4 Step 2, Lemma 3.3(a)).
  The fractional moments need the truncated moment of SC(c) **combined with a pointwise bound on $\mathcal E_t$**:
  "$\mathbf1_{\mathcal E_t}\mathrm{BF}^\lambda\le$ (function of $\mathsf W_J$)·$\mathbf1\{\norm{\mathsf W_J}\le R\}$". That
  is fine, but write the measurability once.
- **E. Part II (L, the heavier half).**
  - Lemma Kernel per fixed $W$ (see §4.4: pointwise Householder; no measurable selection).
  - The $\chi^2_d$ density, Lemmas Dens and Low as measure inequalities, (A4.2), Lemma Tail with Hoeffding, and the
    Step 5 arithmetic.
  - FG-0/FG-H ⊂ (FG): M; it needs BLP uniqueness under A9$''$.
  - FJ Fourier (2a)–(2e): L; polar coordinates and Gaussian smoothing.
  - Lemma Meas: M–L.
- **F. Threshold bookkeeping (M, tedious).** "Each condition holds for all large $n$" for 6 + 15 conditions. Follow
  Thm 2's `Threshold.lean`/`exists_n0FD` pattern: $(\log n)^k/\sqrt n\to0$.

**Main risks for Lean.**
1. Part II measure theory:
   - the $\chi^2$ law as a measure with an explicit density (Thm 1 deliberately avoided it, L-8);
   - conditional laws given $W$ for (A4.1);
   - the FJ change of variables and Fourier smoothing;
   - the factorisation of the posterior through $H_n$ (Lemma Meas).
2. The non-Gaussian probabilistic core (Lemmas E3, SC, §2.4 Step 2, Lemma 3.3(a)) on the **joint** row law. Thm 1/2's
   noise lemmas condition on the design and use Gaussian noise; nothing there transfers except Chernoff and nets.
3. Constants:
   - Thm 1/2's deterministic cores are hard-wired to their Gaussian constants (`Par`, `Setting`, `NoiseEv`, `Good`,
     `FDHyp`). Copying with explicit hypotheses is the practical route.
   - About 45 named constants and 21 threshold conditions in this proof; arithmetic errors are likely without the A§2.4
     table.
4. $O_P$ statements: no new difficulty; use `thm_th_select`'s explicit "∀ε ∃Kε nε" form.
5. Non-integer Gamma shape:
   - **Retired** for (D9): `igMeasure_tail` and `gamma_upper`/`gamma_lower` take real $\nu$.
   - In Part II it remains only in (A4.2) at half-integer $z$, which is real analysis and harmless.
6. Real-valued chi-square: (D9)'s $2\abs S\log2+4t$ is `cond_theta`. In Part II, the noncentral $\chi^2_{d-1}$ plus
   shift bound in Lemma Dens needs a convolution-with-a-bounded-density lemma (S, as a measure inequality).

## 7. Open points to ask the C2G orchestrator

1. **A9$''$ in Lean.** Should the hypothesis carry `tr` (the target) and require the normal equations, or should the
   target be *defined* from the row law `Q n`? The first is simpler and equivalent under nonsingular $\Var(x)$.
   Recommended: the first.
2. **$\Piw$ and $\mbar$.**
   - Define $\Piw$ by conditioning, or by the capped `Omega`? (P1:96–99 proves equality.)
   - Quantify "for every $\mbar$ with $s\le\mbar\le c_w\log n$" at each $n$ (stronger, and the proof gives it), or
     for a fixed sequence $\mbar_n$ as in S4:243?
3. **Quantifier order in I(i).** The proof gives $c_H$, $M_0$ independent of $L$ and $c_w$ (P1:400). Should Lean
   state the stronger "$\exists c_H, M_0$ before $\forall L, c_w$", or mirror the statement ($L$ first)? Same question
   for $K_\varepsilon$ in I(ii) (independent of $L$, $c_w$, $K$, $\bar\kappa$, $\varphi$, $C_\beta$).
4. **"Theorem 1's $c_H^{\rm ref}$, $M_0$" in II(i).** In Lean these are existential witnesses of `thm_th_dist`
   (inside the proof, $c_H=1/(4C_s^2)$ from `dist1_good`). Options: expose an explicit `cHref s A L cψ κ̄`, or state
   II(i) jointly with Theorem 1's conclusion under one $\exists$. The first changes nothing signed but touches Thm 1's
   proof file.
5. **"All large $n$" in II(i).** May $n_0$ depend on the law (through Theorem 1's onset), as in `thm_th_dist`? The
   proof needs it.
6. **(K) and $H_n$.** Formalise $H_n$ and Lemma Meas literally, or state (K) for data sets invariant under
   $D\mapsto(QX,Qy)$, $Q$ orthogonal with $Q\mathbf1=\mathbf1$? The second avoids factorising the posterior through
   $H_n$, but changes the form of (K).
7. **(FG) generality.** The paper keeps general $k$ (Remark 5(c) uses it). Lean needs only $k\in\{0,1\}$ for the
   corollary. Is general $k$ wanted?
8. **R2's onset.** One onset $n_c$ for A4, A5 and R2 together at $c=c_w+s$ (P1:107), as in the Lean companion form?
9. **$\HPM^w$.** Is the maximiser taken over all $S$ (with $\pi^w=0$ off $\Om^w$, as Lean's `IsHPM`) or over $\Om^w$?
   They coincide once $\pi^w(S_0)>\frac12$.
10. **Thm 2 Part C reuse.** Copy `Under`/`UnderMass`/`OnGood` with explicit hypotheses, or generalise in place? This
    is the Lean Dept's call; the paper does not cite them (binding).
11. **Constants table.** Once the shortened tex is final, the orchestrator should confirm that the constants and
    threshold lists of §5 match it **verbatim**, especially the new $\delta_n$ and the two dropped conditions, and
    that no other intermediate sequence moved.

## 8. Answers of the C2G orchestrator to §7 (2026-12-08 night)

1. **A9$''$.** Carry the target `tr` in the hypothesis and require the normal equations (P0). Equivalent under
   nonsingular $\operatorname{Var}(x)$, and it is how the proof uses it.
2. **$\Pi^w$ and $\bar m_n$.** Define $\Pi^w$ through the capped model space $\Omega^w=\{|S|\le\min(\bar m_n,K_{\rm cap})\}$
   and prove the conditioning identity as a lemma (P1:96–99). State the results for a fixed deterministic sequence
   $\bar m_n$ with $s\le\bar m_n\le c_w\log n$, as in the statement; the "for every such $\bar m$ at each $n$" form
   is what the proof gives and may be used inside.
3. **Quantifier order.** Mirror the statement: $c_H$, $M_0$ (and $C_{\rm sel}$) are fixed first as functions of the
   listed parameters, then $c_w$, then $M$, then $n_0(M)$. The proof's stronger independence of $L$ is optional;
   independence of $c_w$ is part of the statement and must be visible in the quantifier order.
4. **Theorem 1's constants in II(i).** Do not touch Theorem 1's signed statement or proof file. State II(i) under
   one existential together with Theorem 1's conclusion (the witness pair of `thm_th_dist` is the pair
   $(c_H^{\rm ref},M_0)$ of II(i)), and never as numerals: HQ is choosing tonight which numerical witness the paper
   prints for Theorem 1, and Cor 2G is independent of that choice (it uses the constants as symbols).
5. **"All large $n$" in II(i).** Yes: the threshold may depend on the law through Theorem 1's onset and through the
   onset $n_K$ of (K), as in `thm_th_dist`.
6. **(K) and $H_n$.** Keep (K) for the law of $H_n$ and Lemma Meas literally: that is the paper's statement and the
   proof's route. The invariance under $D\mapsto(QX,Qy)$ may be used as an internal lemma (it is what the proof of
   Lemma Kernel shows), but (K) keeps its form.
7. **(FG) generality.** The proof is for general $k$, and Proposition `A4:propFamily`(a) is stated so. The corollary
   needs $k\in\{0,1\}$ only. Keep the general-$k$ statement; if time forces a choice tonight, prove $k\in\{0,1\}$
   first and say so.
8. **Onsets.** Yes: one onset $n_c$ for A4, A5 and R2 together at the single window $c=c_w+s$ (P1:107).
9. **$\mathrm{HPM}^w$.** Use Lean's `IsHPM` convention on $\pi^w$ (zero off $\Omega^w$). The two readings coincide
   on the event used.
10. **Theorem 2 Part C.** Your call. The paper does not cite those lemmas; the mathematics of (U2), (U3), (3.1) and
    the decomposition of Lemma 3.5 is the same as theirs with the noise inputs as explicit hypotheses.
11. **Constants.** The controller's first pass over the new units found every named constant and numeric factor
    identical to the old text, with exactly the two permitted changes ($\delta_n$ with $\log(9n^A)$; $n_{\rm II}$
    without "$n\ge5$", "$\log n\ge2$"). A final confirmation comes with CP-B. Hoeffding in the paper: eq. (4.16)
    for the lemma and Theorem 2, eq. (2.6), for the inequality (`CITATIONS.md`).

## 9. Compute note (manager, 2026-12-09; `Theory_work/Dept/short/BRIEF_AMENDMENTS.md` on main d94acbde)
The Lean NOTS cap is 4 jobs / 64 cores across all SMC Lean work, Cor 2G included; the Lean Dept's
`nots_submit.sh` is authoritative; Owls is unavailable tonight. Team C2G runs no Lean builds.
The final paper text is `Manuscript/jrssb_draft/appendix/A4_cor2g_part1.tex`, `A4_cor2g_part2.tex` on
`dept/theory-a1-short` @ beae3dc1, now on main (CP-B signed by HQ and merged, 2026-12-09). Labels are
unchanged. What the final text changes beyond the header list of this note is in §10.

## 10. Addendum after HQ's signature of CP-B (2026-12-09): `COR2G_SHORT.md` §3, items 14–22

These are the points where the final text differs from the frozen proof beyond the thirteen of the header list.
None changes an assumption, the statement, a constant or a rate. Line references are to the final
`A4_cor2g_part1.tex` on main (written **F1:n**); the P1/P2 references elsewhere in this note are to the frozen
files (tag `proof-cor2g-original`). Two rows of §3 stated the old forms and are corrected above (nodes 10 and 18).

| CP-B item | What the final text says | For Lean |
|---|---|---|
| 14 | (D6) has a general floor $g$: $\lambda_{\min}(G_{S\cup S_0})\ge g>0\Rightarrow\Delta_S\ge g\norm{\theta^*_{J(S)}}^2$ (F1:99–102; was the floor $N\varphi_0^2$). Same proof (`lem:B-aux-det`(c) with $T=J(S)$). Its single use, (U3), takes $g=N\varphi_0^2$ from (F$_\lambda$) and is the old inequality | state node 10 with $g$ as a hypothesis; this is the "gen" already planned for `signal_lower` in §4.1 and §4.2 |
| 15 | (D7) has two claims: the PIP bound, and $\pi(S_0)>\frac12\Rightarrow\HPM=\MPM=S_0$. The third claim, $1-\mathrm{PIP}_j\le\pi(S\not\supseteq J)$, is dropped; no step of Part I uses it | header item 4 already says so; nothing more |
| 16 | (S1) and (S2) cite the whole items (E0), (E1$'$) at $t=\log n$, so they also carry (C) and the bound on $\bar\varepsilon$, which the old (S1), (S2) did not list. True and unused | either form may be the Lean statement; the extra conjuncts have no later use |
| 17 | Commentary, restatement and provenance sentences are cut; none carries a step | none |
| 18 | The proofs of (FG-0), (FG-H) use the names of the paper's definitions (`sections/03_assumptions.tex`); every range, variance and eigenvalue estimate is the same | none |
| 19 | Lemma `A4:lemSZK` keeps its first claim only; its in-probability second claim is cut | none: the remark unit is out of scope for Lean (see "Out of scope" above) |
| 20 | Lemma E3(ii): on $\mathcal E_3(q,t)$ the events $\mathcal E_1$, $\mathcal E_2(q)$ hold, and $\mathcal E_0$ if $s_0\le q$; that is, $\mathcal E_3(q,t)\subseteq\mathcal E^+_{\rm des}(q)$ **when $s_0\le q$** (F1:171–172). "What the design event gives" opens with "Let $s_0\le q$" (F1:194), so (WF), (DG), (E), (C) are under that hypothesis; the two citations of (ii) that need only $\mathcal E_1$, $\mathcal E_2(q)$ (the window inequality of §2.8, F1:525; (F$_\lambda$), F1:638) do not. Lemma PR: one closing clause in the proof, on the coefficient $\delta$ of the second display; statement unchanged | node 18(ii) and node 19 carry `s₀ ≤ q` as a hypothesis. In the corollary it holds: $s_0\le s$, and "$s\le q$" is in condition (a) of $n_{\rm I}$ (§5.6) |
| 21 | The standing hypotheses are stated once and no longer repeated in the statements: "$n\ge\max\{n_{\rm I},n_c\}$" for §2 (Lemmas 2.1, 2.2, Proposition 2.7), and "$n\ge\max\{n_{\rm II},n_c\}$, on $\mathcal G_n$" for §3.3–§3.5 (Lemmas 3.1, 3.2, 3.3, 3.5 and §3.4) | **each Lean statement must still carry them explicitly**: read every lemma of §2 with $n\ge\max\{n_{\rm I},n_c\}$, and every lemma of §3.3–§3.5 with $n\ge\max\{n_{\rm II},n_c\}$ and on $\mathcal G_n$ |
| 22 | Form only: four displays are inline (same bounds); the union of $\mathcal G_n^c$ and the two tail events of §3.5 is named $\mathcal B_\varepsilon$; (D4) no longer points to `lem:B-score`(f); local letters $\mathsf y$ (proof of Lemma E3), $\mathsf m$ (proof of (E2$'$)); Lemma Meas names the response-scale draw $(\vartheta_S,v_{\rm draw})$, $b_{\rm draw}$; the thresholds of Steps 2–5 in Part II are written $64(k+1)^2$, equal to the old maxima for every $k\ge0$ | none; the threshold values of §5 are unchanged |

**Three points that were reserved for the owner, all settled on 2026-12-09** (paragraph corrected the same day).
- The weakly enlarged $n_{\rm I}$ ($\delta_n$ with $\log(9n^A)$ in place of $\log(9p)$, header item 1) is
  ACCEPTED. This is the only one in scope for Lean: §5.3 and §5.6 give the final form.
- The proof of the size bound `A4:lemSZ` from Theorem 1's size clause is in the merged text and STANDS (ruling D2,
  signed by HQ with both consultants). Out of scope for Lean.
- The sign-design limit of Part II is narrowed to "independent uniform signs" in the paper's two remarks and in
  `b1/COR2G.md` (erratum of 2026-12-09). Out of scope for Lean; no statement of Parts I and II changes.

## 11. HQ rulings on `OPEN_DECISIONS.md` §C (2026-12-09)

- **P2-E (Fourier citations in (FJ) Step 2, `A4_cor2g_part2.tex` l.281–314): APPROVED & APPLIED** (PASSED Claude Third
  Fable gate `CHECK_CT_P2E_M1.md` on all 3 HQ points). The paper cites Teschl (2014, eq. (7.3), Theorems 7.4–7.5,
  Lemmas 7.6–7.7) for Plancherel (2b), Riemann–Lebesgue on $\phi^3$ (2c), and 2-D $L^2$/$L^1\cap L^2$ inversion (2e),
  keeping the strict $|\phi|<1$ step and all constants ($M_3, I_6, c_\xi, \delta_0, I_{\rm FJ}, \bar p, C_p^{\rm FJ}$)
  identical. **For Lean:** no change; Lean keeps its in-house Gaussian-mollifier proof as the alternate derivation.
- **Conservative M1 (one parameterised superset-BF display `\eqref{A4:eq2.2}` for §2.4 Step 1 and Lemma 3.2):
  APPROVED, UNLOCKED & APPLIED** on 2026-12-09 (Cor 2G Lean `lean/cor2g @ b15a0370` passed both verifiers, frozen as tag
  `lean-cor2g-original`, merged to main `7d86b4a4`; PASSED Claude Third Fable gate `CHECK_CT_P2E_M1.md` on all 5 HQ
  conditions). Paper-only; Lean is untouched.
- **Rejected (status quo):** P2-A, B, C, D, F, error-sequence merge, SZ-MERGE. Nothing changes for Lean.
