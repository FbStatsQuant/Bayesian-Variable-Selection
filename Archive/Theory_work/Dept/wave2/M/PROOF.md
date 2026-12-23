# Wave 2 Lead-M — PROOF of Thm M (misspecification under A8) and Cor M1 (many candidates)

**Version:** v1.2 (2026-11-28; Cor M1(ii) update after Thm S became DEFINITIVE at `dept/theory` `6d130fde`: Thm S re-pinned at PROOF@0.4, Thm D re-pinned at `a5349603`, L-POST@1.0 and L-RAND@1.0 (U) pinned, status wording — no proof change; v1.1 = `268c0355`: pin update after Lead-S and Lead-D delivery, per Manager R1 ruling — no proof change; v1.0 = `5a0890e4`: council R1 PASSED on v0.3 = `2b76d181` — Opus 9.2/8.9, Sol 9.5/9.6, Neon 9.4/9.3, 0 blocking; R1 corrections per Manager ruling, `council/RESPONSE_R1.md`; pre-council fixes from Astra P0, Sol line check, Fable P0 — see `FIX_LOG.md`). **Base:** LOCK v1.0.1 = `f47c99eb` on `dept/theory` (`Theory_work/Dept/wave1_plan/LOCKED_STATEMENTS.md`, = [LS]).
**LOCK v1.1 edit (Lead-K, 2026-12-01; new A6 = bounded signal-to-noise ratio, $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\sigma_*^2$).** Thm M does not use A6 and is unchanged. In Cor M1 the edits are: the parenthetical on inherited assumptions in the statement quote (§0), Lemma R-M1(e) and its proof (the candidate A6 now **follows** from the full-model A1 and A6, with the same $\bar\kappa$; the candidate A7′ is still a hypothesis), the constant lists in §8.2 (i) and §8.3 ($\bar b\to\bar\kappa$), and the T-29 row. Cor M1 still assumes the candidate A6, so the assembly §8.2 is unchanged (change table: `Theory_work/Dept/a6_snr/CHANGES.md`). Check record for this edit: council PASS at R2, 2026-12-01 (R1 Opus 8.6, Sol 8.4, Neon 8.3; R2 Opus 9.1, Sol 9.6, Neon 9.4; reviews in `Theory_work/Dept/a6_snr/COUNCIL_R1/`, `COUNCIL_R2/`).
**Route:** `MASTER_PROOF_PLAN.md` §3 (= [MPP]), steps M-1 … M-5.
**Aliases** (as in [MPP] l.5–8): [P1] = T01/T02 `PROOF_v3.tex`, cited here at its copy `Theory_work/Wave3/W3-T03ACC/sources/P1/PROOF_v3.tex` (LF sha16 `585fe943e7766bf0`, identical to the [MPP] pin `…/main@c4ef0dc/Docs/Theory/proofs/T01_T02_contrast_dimension/PROOF_v3.tex`); [W3P] = `Theory_work/Wave3/W3-POST/STATEMENT.md`; [LS], [MPP] as above.
**Status (T-18 words): Thm M, Cor M1(i) and Cor M1(ii) are PROMISING until the council CM1-R1 PASS and the Manager's approval are recorded in the final status line of §11 (item 5), DEFINITIVE thereafter.** Check coverage, by commit: (1) the Sol line check reviewed §§2–7 of v0.1 = `ed269180` (`reviews/LC_sol.md`: VERIFIED-WITH-AMENDMENTS); its amendments and the pre-council adviser fixes were applied in v0.2 and v0.3 (`FIX_LOG.md` R0); (2) proof council R1 reviewed v0.3 = `2b76d181` (Thm M / Cor M1: Opus 9.2/8.9, Sol 9.5/9.6, Neon 9.4/9.3; zero blockers; Manager ruling PASS, 2026-11-28; `council/R1_*.md`); (3) the adopted R1 fixes and the R1 housekeeping edits (`2b76d181`→`5a0890e4` = v1.0; `council/RESPONSE_R1.md`) were drafted and cross-checked by Lead-M and the two advisers, but no council scored them before CM1-R1; they are the scope of CM1-R1 part (A); (4) the pin update v1.1 (`5a0890e4`→`268c0355`) and the Cor M1(ii) update v1.2 change no proof step; they are the scope of CM1-R1 part (B). Cor M1 is a reduction to Thm D (Lead-D) and Thm S (Lead-S), and its status can never exceed theirs: Thm D v1.0 is DEFINITIVE at `dept/theory` `a5349603` (caps Cor M1(i)), and Thm S PROOF@0.4 is DEFINITIVE at `dept/theory` `6d130fde` (caps Cor M1(ii)). Thm M is self-contained modulo the cited checked deterministic lemmas and two classical probability theorems (SLLN; Hartman–Wintner LIL).
**Author of the text:** Lead-M (Opus 5.5). Fix authorship per finding is recorded in `FIX_LOG.md`.

---

## 0. Statements proved (verbatim from [LS] v1.0.1 §2; the Cor M1 parenthetical on inherited assumptions is as at LOCK v1.1)

**Thm M — Misspecification: fixed candidates, any response law (SL Thm 4, Cor 2).**
Assume A8(a). Then, $P^*$-almost surely (one null set for all $\epsilon$):
- **(i) Density.** $\Pi\{d_H(f,f_0)>\epsilon\mid D_n^{\mathcal C}\}\to0$ for every fixed $\epsilon>0$.
- **(ii) Inclusion.** $\Pi(S\supseteq S_0^{\mathcal C}\mid D_n^{\mathcal C})\to1$.
- **(iii) Exact support.** If in addition A8(b) holds, i.e. $E(x_j^2\varepsilon_{\mathcal C}^2)<\infty$ for every $j\in\mathcal C$, then
  $\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\to1$, and $\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C}$ for all large $n$.

Here $f_0(x_{\mathcal C},y)=P_{x_{\mathcal C}}(dx_{\mathcal C})\,\phi(y;\alpha_{\mathcal C}+x_{\mathcal C}^\top\beta^{\mathcal C},\sigma^2_{\mathcal C})$
is **defined** as the Gaussian linear law that maximises the expected Gaussian log score
$E\log\phi(y;\alpha+x_{\mathcal C}^\top\beta,\sigma^2)$, uniquely by A8(a), and $d_H(f,f_0)$ compares two Gaussian
conditional laws of $y$ averaged over the same $P_{x_{\mathcal C}}$, whatever the law of $y$,
and $\Pi(\cdot\mid D_n^{\mathcal C})$ is the posterior computed from $(y,X_{\mathcal C})$ with $p$ replaced by $|\mathcal C|$.
All statements hold along one i.i.d. sequence from the fixed law. $S_0^{\mathcal C}=\emptyset$ is covered.

**Cor M1 — Many candidates (omitted predictors, high dimension).**
Let $\mathcal C=\mathcal C_n$ be fixed before the data are seen, with $2\le|\mathcal C|\le n^A$ for a fixed
$A\ge1$. Assume A9′ and A10, and assume A4–A6 for the candidate problem (A4 and A5 are inherited from the full-design A4,
A5 when those hold, and A6 from the full-model A1 and A6, with the same $\bar\kappa$, since then
$\operatorname{Var}(x_{\mathcal C}^\top\beta^{\mathcal C})\le\operatorname{Var}(x^\top\beta^*)$ and $\sigma^2_{\mathcal C}\ge\sigma_*^2$; A7′ is not, since
its floor is anchored at $S_0^{\mathcal C}$ and its effects are those of $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$, in units of
$\sigma_{\mathcal C}$; v1.1), i.e. with
$(x_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$ in place of $(x,\beta^*,\sigma_*^2)$.
- **(i)** The conclusion of Thm D holds for $\Pi(\cdot\mid D_n^{\mathcal C})$ with $f_0$ in place of $f^*$, and with
  $s_{\mathcal C}$ in place of $s$ in the constants.
- **(ii)** Suppose also $1\le|S_0^{\mathcal C}|$ (so $s_{\mathcal C}\ge1$), and write
  $b^{\mathcal C}_j=|\beta^{\mathcal C}_j|\operatorname{sd}(x_j)/\sigma_{\mathcal C}$ (units of $\sigma_{\mathcal C}$, not $\sigma_*$).
  Fix $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$. **(a)** If A7′(a) holds for the candidate problem, the conclusion of
  Thm S(a) holds with $S_0^{\mathcal C}$, $b^{\mathcal C}_j$ in place of $S_0$, $b_j$. **(b)** If, in addition, A7′(b) holds for
  the candidate problem with this $C_\beta$, the conclusion of Thm S(b) holds with $S_0^{\mathcal C}$ in place of $S_0$.
  (Some lower bound on $C_\beta$ is needed: with $|\mathcal C|=2$ independent standard normal candidates and one signal
  of size $C_\beta\sqrt{\log(2\sqrt n)/n}$, $C_\beta<\sqrt2$, the true model's posterior tends to 0 in probability; Plan
  Council R1, SOL-3; wording of v1.0.3, G2.)
  Thresholds are as in Thm S note 5, with the candidate-problem $n_c$ and, for (b), the candidate-problem $n_\beta$.

(The assumptions A8(a), A8(b), A9′, A10 and the pseudo-true objects are as in [LS] §1; they are restated in §1 below
in the notation used here, without change of content.)

## 0a. Consumes table

| ID@version | Used where | Exact statement used | Check status (registry / record) |
|---|---|---|---|
| L-SCORE(1)@[MPP] v1.0 = [P1] Prop. `prop:closed` (l.155–171), Thm `thm:T01i` (l.173–179), Lemma `lem:spec` (l.90–111) | §1 (1.2), §3 (F1), §5, §7 | $\pi(S)\propto\varpi(S)D_S^{-1/2}(2b_0+Q_S)^{-\nu}$ on $\Omega$; (a) $Q=Y^\top(I-\mathsf M)Y$; (b) $Q\ge\|(I-P_A)Y\|^2$; (c) for a nonempty model, if $\lambda_{\min}(G)\ge g>0$, $I-\mathsf M\preceq(I-P_A)+\gamma P_A$, $\gamma=(1+1/g)/(n+1)$; (e) $D=\prod_i f(\lambda_i(G))$, $f(\lambda)=((n+1)\lambda+1)/(\lambda+1)$, $1\le D\le(n+1)^{|S|}$ for the model $S$ | [P1] whole-file LF sha16 `585fe943e7766bf0`; `claims.tsv:483` (SOP:TH09-T01T03: the T01–T03 package) PROVED-LOCKED, SAME-FAMILY-ONLY; `claims.tsv:11` (SOP:TH09) is PROVED-CHECKED for T03♯ only. The P1 steps consumed here are checked by the blind cross-family Sol line check LC-A VERIFIED (`W3-T03ACC/reviews/LC_A_line_check_sol.md:3`; RECONCILIATION row T2, CONSISTENT) |
| L-SCORE(2)@[MPP] v1.0 = [P1] `thm:T01i` (l.173–179, conditionals l.178; l.42–50 and proof l.181 give $z^c_S=X_{c,S}^\top y_c=X_S^\top Cy^r=X_S^\top Y_c$) | §6 (M-3) | given $S$: $v\mid S,y\sim\mathrm{IG}(\nu,\,b_0s_y^2+Q^c_S/2)$ and $\theta_S\mid v,S,y\sim N(nH_S^{-1}z^c_S,\ nvH_S^{-1})$, $z^c_S=X_S^\top Y_c$ | as above (Lean tier 2, axiom G1) |
| [P1] l.50 (both definitions) and `lem:prior`(a) (l.113–115, l.123–124 for the beta identity) | §1 (1.2)–(1.3), §5, §7 | $w(k)=\tfrac12\binom{2p-1}{k}^{-1}$, $\varpi(S)=w(|S|)/W_K$ | as above |
| L-HELL@[MPP] v1.0 = `W3-DIST/work/B_transfer/H.md` (H-pop), l.35–37, proof l.44–80 (H.2–H.5); general-target form in L-HELL@1.0 §3, proof §4 (`Dept/wave2/shared/L-HELL.md` at `dept/theory` `94b7ee11`, LF sha16 `d37295316eda3ac8`, DEFINITIVE, owner Lead-D; only the status header changed since 0.1 at `9077fbea`); (H-id) is not used with $f_0$ | §6 (M-3) | for Gaussian conditionals sharing the $x$-marginal: $d_H^2(f_{S,\theta,v},f^\dagger)\le(v/\sigma_\dagger^2-1)^2+E_x\min\{1,\Delta(x)^2/(4\sigma_\dagger^2)\}$, with $f^\dagger=f_0$, $\sigma_\dagger^2=\sigma^2_{\mathcal C}$ (H.2–H.5 use only that $f^\dagger$ is a Gaussian linear conditional law with variance $\sigma^2_\dagger>0$ and the same $x$-marginal; [MPP] §1 row L-HELL: "$f^\dagger$ may be $f^*$ or $f_0$") | whole-file LF sha16 `1ca0d39c24eebd49`; `claims.tsv:491` PROVED-CHECKED (Sol `L3_sol_B.md` VERIFIED; council R2); RECONCILIATION D4 |
| L-POST@[MPP] v1.0 = C-PACK SL0 (iii) at $q=\tfrac12$ and (iv) (`Wave1C/C-PACK/lemmas/I4_SL_corollaries.md:24–25`; primary, checked), restated as L-POST@1.0 item 2 (`Dept/wave2/shared/L-POST.md` at `dept/theory` `6d130fde`, LF sha16 `84debdd57b010baa`; statement and proof unchanged since `5da5aea7`, only the status header changed; DEFINITIVE as consumed by Thm S, per the final status line of `wave2/S/PROOF.md` §8; owner Lead-S) | §7 (M-4) | $\delta<\tfrac12\Rightarrow\mathrm{MPM}=S_0$ and $S_0$ is the unique maximiser of $\pi$ (HPM $=S_0$ for every tie rule), $\delta=1-\pi(S_0)$, any probability $\pi$ on $\Omega$ | whole-file LF sha16 `8c7f8dadd2025258` (the registry SHA field of line 71 starts `2463cdea` and refers to an earlier text; the two are distinct); `claims.tsv:71` C-PACK:SL0 v1.0.1 PROVED-CHECKED (council C1 Sol 9.0 / Opus 8.7). L-POST pinned at `dept/theory` `6d130fde` (§11 item 3) |
| **L-FIX@1.0** (this file, §3; owner Lead-M) | §5–§7 | Lemma F1 (deterministic) + Lemma F2 (a.s.) | NEW; written here; Sol line check VERIFIED (`reviews/LC_sol.md` §3) |
| **L-LIL@1.0** (this file, §4; owner Lead-M) | §7 | Lemma L | NEW; consumes Hartman–Wintner (named axiom P6) |
| SLLN (Kolmogorov) | §3 | i.i.d. integrable $W_i$: $n^{-1}\sum_{i\le n}W_i\to EW_1$ a.s. | classical (Mathlib `ProbabilityTheory.strong_law_ae`) |
| Hartman–Wintner LIL | §4 | i.i.d. $W_i$, $EW_1=0$, $EW_1^2=\varsigma^2<\infty$: $\limsup_n\sum_{i\le n}W_i/\sqrt{2n\log\log n}=\varsigma$ a.s. (one-sided form; applied to $W$ and to $-W$) | classical (Hartman & Wintner 1941); Lean named axiom P6 ([MPP] L-LIL row), registered in O-form (LEAN_PLAN §2; see the §4 Lean note) |
| Thm D@Lead-D (`wave2/D/PROOF.md`) | §8 (Cor M1(i)) | [LS] Thm D verbatim, for any sequence of laws satisfying A1–A6 | Thm D v1.0 DEFINITIVE (council R1 PASS; D-R2 resolved all four R1 items and required a further round; D-R3 resolved both follow-up items with zero blockers, Manager PASS 2026-11-28; check-record line at `wave2/D/PROOF.md` l.478), `wave2/D/PROOF.md` LF sha16 `d69d0076e30fa2c9` at `dept/theory` `a5349603` (since `94b7ee11`: one duplicated sentence removed and the check-record line added; no proof step changed); interfaces confirmed and unchanged (§8.3). **LOCK v1.1:** the pin above is the record of Thm D v1.0 (old A6). Cor M1(i) under the new A6 invokes Thm D **v1.1** (`wave2/D/PROOF.md` at LOCK v1.1, energy bounds from `Theory_work/Dept/a6_snr/BRIDGE.md` Lemma BR; check record in `Theory_work/Dept/a6_snr/`) |
| Thm S(a), (b)@Lead-S (`wave2/S/PROOF.md`) | §8 (Cor M1(ii)) | [LS] Thm S verbatim (incl. note 5 thresholds), for any sequence of laws satisfying its hypotheses | Thm S PROOF@0.4 DEFINITIVE (check record in `wave2/S/PROOF.md` §8: council R1 PASS; N7-R1 passed Step 6 on the mathematics and required status corrections; N7-R2 fix-only PASS, Manager's approval 2026-11-28, final status line DEFINITIVE), `wave2/S/PROOF.md` LF sha16 `80521319268a46b0` at `dept/theory` `6d130fde`; proved via the uniform route L-RAND@1.0 (U) (`Dept/wave2/shared/L-RAND.md`, LF sha16 `2fb3d467b737ad84` at `6d130fde`, DEFINITIVE as consumed by Thm S; Cor M1 applies Thm S as stated; the L-RAND(U) pin identifies the route used in its proof). Consumed here: the conclusions of Thm S(a) and (b) in the [LS] (math) block, with $O_P$ and the thresholds read as in note 5. Not consumed: Step 6 of PROOF@0.4, the note (7) expectation form of (b). The optional expectation sentence of [LS] Cor M1 note (2) is not claimed in this file; [LS] says it is not part of Criterion 2. Interfaces confirmed and unchanged (§8.3). **LOCK v1.1:** the pin above is the record of PROOF@0.4 (old A6). Under the new A6 the same proof applies with $\bar b=\sqrt{\bar\kappa}/\varphi$ (`Theory_work/Dept/a6_snr/BRIDGE.md` Lemma BS; `wave2/S/PROOF.md` at LOCK v1.1; check record in `Theory_work/Dept/a6_snr/`) |

No other result is used beyond elementary facts (Cauchy interlacing; continuity of eigenvalues and of the matrix inverse; the mean and variance of an inverse-gamma law; Markov's and Chebyshev's inequalities; the law of total variance). In particular (T-15) no Gaussian-likelihood identity of the truth ($E^*[m_b/f_0]=1$, exact
$\chi^2$ laws, truncated moments) is used anywhere in §2–§7: the response law under A8 is arbitrary.

---

## 1. Setting and notation under A8

Throughout §1–§7, A8(a) holds. Write $k:=|\mathcal C|$, $2\le k<\infty$, relabel $\mathcal C=\{1,\dots,k\}$ and write
$x:=x_{\mathcal C}\in\mathbb R^k$, $x_i:=x_{\mathcal C,i}$. The pairs $(x_i,y_i)$, $i=1,2,\dots$, are **one** i.i.d. sequence
from a fixed law $P$ (T-22; $P$ is the $P^*$ of [LS] Thm M); all a.s. statements refer to this sequence, and $D_n^{\mathcal C}=\{(x_i,y_i)\}_{i\le n}$.

*Population objects.* $m:=Ex$, $\Sigma:=\operatorname{Var}(x)\succ0$, $c_{xy}:=\operatorname{Cov}(x,y)$, $\tau^2:=\operatorname{Var}(y)$,
$D_\infty:=\operatorname{diag}(\Sigma_{jj})^{1/2}$, $R:=D_\infty^{-1}\Sigma D_\infty^{-1}=\operatorname{Corr}(x)$.
$Z:=(1,x^\top)^\top\in\mathbb R^{k+1}$, $\Gamma:=E ZZ^\top$; for $S\subseteq\mathcal C$, $Z_S:=(1,x_S^\top)^\top$ and
$\Gamma_S:=EZ_SZ_S^\top$ (a principal submatrix of $\Gamma$). All entries are finite by A8(a) and Cauchy–Schwarz
($E|x_jx_l|,E|x_jy|<\infty$).
For $S\subseteq\mathcal C$:
$$\sigma^2_S:=\inf_{a\in\mathbb R,\,b\in\mathbb R^S}E(y-a-x_S^\top b)^2,\qquad \rho^2_S:=1-\sigma^2_S/\tau^2 .$$
The pseudo-true objects of [LS] §1 are $(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$, $u:=\varepsilon_{\mathcal C}=y-\alpha_{\mathcal C}-x^\top\beta^{\mathcal C}$,
$T:=S_0^{\mathcal C}=\operatorname{supp}\beta^{\mathcal C}$.

*Sample objects (the method as coded, [P1] §setting, [W3P] §0).* $\bar x$, $\bar y$ the sample means; $Y_c:=y-\bar y\mathbf 1$
(the centred response, $y=(y_1,\dots,y_n)^\top$); $s_y^2:=\|Y_c\|^2/(n-1)$; $\hat s_j^2:=\sum_i(x_{ij}-\bar x_j)^2/(n-1)$;
$\hat\Sigma:=\sum_i(x_i-\bar x)(x_i-\bar x)^\top/(n-1)$, $\hat c_{xy}:=\sum_i(x_i-\bar x)(y_i-\bar y)/(n-1)$;
$\hat D:=\operatorname{diag}(\hat s_j)$. When all $\hat s_j>0$ and $s_y>0$: the standardised design $X$ has columns
$X_j=(x_{\cdot j}-\bar x_j\mathbf 1)/\hat s_j$ ($\|X_j\|^2=n-1$, $\mathbf 1^\top X_j=0$), the standardised response is
$\tilde y:=Y_c/s_y$ ($\|\tilde y\|^2=n-1$), and for $S\subseteq\mathcal C$
$$G_S=X_S^\top X_S=(n-1)\hat D_S^{-1}\hat\Sigma_S\hat D_S^{-1},\quad H_S=(n+1)G_S+I,\quad D_S=\frac{\det H_S}{\det(G_S+I)},$$
$$Q_S=\tilde y^\top\tilde y-n\,\tilde y^\top X_SH_S^{-1}X_S^\top\tilde y,\qquad Q_S^c=s_y^2Q_S,\qquad \nu=a_0+n/2,\ a_0=b_0=0.01 .$$
($D_\emptyset=1$, $Q_\emptyset=n-1$.) The raw OLS residual sum of squares with intercept is
$$\mathrm{RSS}_S:=\min_{a,b}\|y-a\mathbf 1-\mathbb X_Sb\|^2=\|(I-P_{\mathbb Z_S})y\|^2,\qquad \mathbb Z_S:=[\mathbf 1,\mathbb X_S]\in\mathbb R^{n\times(|S|+1)},$$
with $\mathbb X$ the **raw, uncentred** $n\times k$ matrix of the $x_i$. Since $\operatorname{span}\mathbb Z_S=\operatorname{span}\{\mathbf 1\}\oplus\operatorname{span}X_S$
(orthogonal sum, as $X_S$ is centred and has the same span as the centred raw columns),
$$\mathrm{RSS}_S=\|(I-P_{X_S})Y_c\|^2=s_y^2\,\|(I-P_{X_S})\tilde y\|^2=:s_y^2\,\mathrm{RSS}^{\rm std}_S .\tag{1.1}$$

*The posterior.* $\Pi(\cdot\mid D_n^{\mathcal C})$ is the method's exact posterior run on $(y,\mathbb X)$ with $p$ replaced by $k$
([LS] Thm M). On the all-retained event $p_{\rm ret}=k$ with $s_y>0$ (inside the [LS] §0 proof domain $p_{\rm ret}\ge2$, $s_y>0$) and for $n\ge2k$ the cap is
$K=\min(k,\lfloor n/2\rfloor)=k$, so $\Omega=2^{\mathcal C}$, and by L-SCORE(1) and [P1] `lem:prior`(a)
$$\pi(S):=\Pi(S\mid D_n^{\mathcal C})=\frac{\varpi(S)D_S^{-1/2}(2b_0+Q_S)^{-\nu}}{\sum_{S'\subseteq\mathcal C}\varpi(S')D_{S'}^{-1/2}(2b_0+Q_{S'})^{-\nu}},\qquad \varpi(S)=\frac{w(|S|)}{W_K},\ w(j)=\tfrac12\tbinom{2k-1}{j}^{-1}.\tag{1.2}$$
Every prior ratio is bounded by a constant of $k$ alone:
$$\frac{\varpi(S)}{\varpi(S')}=\frac{w(|S|)}{w(|S'|)}\le c_k:=\binom{2k-1}{k}\qquad(S,S'\subseteq\mathcal C),\tag{1.3}$$
since $1\le\binom{2k-1}{j}\le\binom{2k-1}{k}$ for $0\le j\le k$. Given $S$, a draw $(\theta,v)$ ($\theta\in\mathbb R^S$ the
response-scale coefficient on the standardised columns, $v$ the response-scale variance) is mapped to original units by
$b_j:=\theta_j/\hat s_j$ ($j\in S$), $b_j:=0$ ($j\notin S$), plug-in intercept $\hat a:=\bar y-\bar x^\top b$, and defines
$$f(x,y)=P_x(dx)\,\phi(y;\hat a+x^\top b,v)=P_x(dx)\,\phi(y;\bar y+(x-\bar x)^\top b,v)\qquad([LS]\ \S0).$$
Data sets outside the proof domain are failures in every statement ([LS] §0). Data sets in the proof domain with $p_{\rm ret}<k$
or $n<2k$ are not described by (1.2): the engine then uses $p_{\rm ret}$ columns, or a cap $K<k$. By Lemma F2(a), almost surely
only finitely many $n$ are of either kind. Every statement of Thm M is a limit as $n\to\infty$ along one path, so these $n$ do
not affect it (T-10).

---

## 2. Lemma M0 (population; deterministic given the law)

**Lemma M0.** Under A8(a):
- (a) For every $S\subseteq\mathcal C$ the infimum $\sigma^2_S$ is attained at a unique $(\alpha_S,\beta^S)$, with
  $\beta^S=\Sigma_S^{-1}c_{Sy}$ ($\beta^\emptyset$ empty), $\alpha_S=Ey-m_S^\top\beta^S$ and
  $\sigma^2_S=\tau^2-c_{Sy}^\top\Sigma_S^{-1}c_{Sy}$. In particular $(\alpha_{\mathcal C},\beta^{\mathcal C})=(\alpha_{\mathcal C},\Sigma^{-1}c_{xy})$ is unique,
  and $\sigma^2_{\mathcal C}\le\sigma^2_S\le\sigma^2_\emptyset=\tau^2$; hence $\tau^2\ge\sigma^2_{\mathcal C}>0$ and $1-\rho^2_S=\sigma^2_S/\tau^2\ge 1-\rho^2_{\mathcal C}>0$.
- (b) (*Normal equations.*) $Eu=0$, $E(x_ju)=0$ for all $j\in\mathcal C$, i.e. $E(Zu)=0$; and $Eu^2=\sigma^2_{\mathcal C}$.
- (c) (*Supersets share the pseudo-true value.*) If $S\supseteq T$ then $(\alpha_S,\beta^S)=(\alpha_{\mathcal C},\beta^{\mathcal C}_S)$ and $\sigma^2_S=\sigma^2_{\mathcal C}$.
- (d) (*Risk gap.*) If $S\not\supseteq T$ then $\sigma^2_S>\sigma^2_{\mathcal C}$, i.e. $\rho^2_S<\rho^2_{\mathcal C}$.
- (e) (*Log score; the definition of $f_0$.*) For $(a,b,s^2)\in\mathbb R\times\mathbb R^k\times(0,\infty)$,
  $L(a,b,s^2):=E\log\phi(y;a+x^\top b,s^2)=-\tfrac12\log(2\pi s^2)-E(y-a-x^\top b)^2/(2s^2)$ is finite and is uniquely
  maximised at $(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$. Distinct parameters give distinct laws $P_x(dx)\phi(y;a+x^\top b,s^2)$: if
  $a+x^\top b=a'+x^\top b'$ $P_x$-a.s., then $\operatorname{Var}((b-b')^\top x)=0$, so $b=b'$ by $\Sigma\succ0$, and then $a=a'$. So the maximising law $f_0$ is unique.

*Proof.* (a) $r_S(a,b):=E(y-a-x_S^\top b)^2$ is a finite quadratic in $(a,b)$ with Hessian $2\Gamma_S$. $\Gamma_S\succ0$:
for $(a,b)\ne0$, $(a,b^\top)\Gamma_S(a,b^\top)^\top=E(a+x_S^\top b)^2=(a+m_S^\top b)^2+b^\top\Sigma_Sb>0$, because $\Sigma_S$ is a principal
submatrix of $\Sigma\succ0$. So $r_S$ is strictly convex and coercive, its minimiser is unique and solves the normal
equations $E[Z_S(y-a-x_S^\top b)]=0$, whose solution is the displayed one; substituting gives $\sigma^2_S$. Monotonicity in $S$
holds because the feasible set grows with $S$; $\sigma^2_\emptyset=\tau^2$ is the variance; $\sigma^2_{\mathcal C}>0$ is A8(a).
(b) The normal equations for $S=\mathcal C$, and $Eu^2=r_{\mathcal C}(\alpha_{\mathcal C},\beta^{\mathcal C})=\sigma^2_{\mathcal C}$.
(c) Since $\operatorname{supp}\beta^{\mathcal C}=T\subseteq S$, the pair $(\alpha_{\mathcal C},\beta^{\mathcal C}_S)$ is feasible for $S$ and
attains $r_{\mathcal C}(\alpha_{\mathcal C},\beta^{\mathcal C})=\sigma^2_{\mathcal C}\le\sigma^2_S$. Hence it is a minimiser for $S$, and by
uniqueness it is $(\alpha_S,\beta^S)$.
(d) If $\sigma^2_S=\sigma^2_{\mathcal C}$, then $(\alpha_S,\beta^S)$ padded with zeros on $\mathcal C\setminus S$ attains
$\sigma^2_{\mathcal C}$ over $\mathcal C$, so by uniqueness in (a) it equals $(\alpha_{\mathcal C},\beta^{\mathcal C})$; then
$T=\operatorname{supp}\beta^{\mathcal C}\subseteq S$, a contradiction. With (a), $\sigma^2_S>\sigma^2_{\mathcal C}$.
(e) $E(y-a-x^\top b)^2<\infty$ by A8(a). For fixed $s^2$, $L$ is maximised exactly where $r_{\mathcal C}$ is minimised, i.e.
uniquely at $(\alpha_{\mathcal C},\beta^{\mathcal C})$ by (a); the profile $-\tfrac12\log(2\pi s^2)-\sigma^2_{\mathcal C}/(2s^2)$ has derivative
$(\sigma^2_{\mathcal C}-s^2)/(2s^4)$ in $s^2$, so it is uniquely maximised at $s^2=\sigma^2_{\mathcal C}>0$. Any maximiser
$(a,b,s^2)$ satisfies $L(a,b,s^2)\le L(\alpha_{\mathcal C},\beta^{\mathcal C},s^2)\le L(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$ with equality
throughout only at the stated point. $\square$

*Remark (T-21).* (e) is the definition of $f_0$ used in [LS] Thm M. No KL divergence is used; "KL projection" applies only
when some Gaussian working law has finite KL divergence from the truth ([LS] Thm M note 3).

*Lean:* tier 1 (finite-dimensional quadratic minimisation; the expectations are axiomatised as the entries of $\Gamma$,
$c_{xy}$, $\tau^2$).

---

## 3. L-FIX@1.0 — fixed-dimension score asymptotics (KEY M-1; owner Lead-M)

### 3.1 Lemma F1 (deterministic; every data set, every $n\ge3$)

**Lemma F1.** Fix $n\ge3$ and a data set with $\hat s_j>0$ for all $j\in\mathcal C$ and $s_y>0$. Suppose
$\lambda_{\min}(G_{\mathcal C})\ge g$ for some $g\ge1$. Then for every $S\subseteq\mathcal C$:
- (i) $\lambda_{\min}(G_S)\ge g$ (for $S\ne\emptyset$);
- (ii) $|S|\log(n+1)-|S|\log2\le\log D_S\le|S|\log(n+1)$;
- (iii) $\mathrm{RSS}^{\rm std}_S\le Q_S\le\mathrm{RSS}^{\rm std}_S+2$, equivalently $\mathrm{RSS}_S\le Q^c_S\le\mathrm{RSS}_S+2s_y^2$.

*Proof.* (i) $G_S$ is a principal submatrix of $G_{\mathcal C}$, so $\lambda_{\min}(G_S)\ge\lambda_{\min}(G_{\mathcal C})$ (Cauchy interlacing).
(ii) By [P1] `lem:spec`(e), $D_S=\prod_{i\le|S|}f(\lambda_i(G_S))$ with $f(\lambda)=((n+1)\lambda+1)/(\lambda+1)$ increasing and
$f<n+1$; for $\lambda\ge g\ge1$, $f(\lambda)\ge(n+1)\lambda/(\lambda+1)\ge(n+1)/2$. Take logarithms. ($S=\emptyset$: $D_\emptyset=1$.)
(iii) Apply [P1] `lem:spec` with $\mathsf A=X_S$, $Y=\tilde y$ (so $Q=Q_S$ and $P_{\mathsf A}=P_{X_S}$). By (b),
$Q_S\ge\|(I-P_{X_S})\tilde y\|^2=\mathrm{RSS}^{\rm std}_S$. By (c) with $g$ from (i),
$Q_S\le\|(I-P_{X_S})\tilde y\|^2+\gamma\|P_{X_S}\tilde y\|^2$ with $\gamma=(1+1/g)/(n+1)\le2/(n+1)$, and
$\|P_{X_S}\tilde y\|^2\le\|\tilde y\|^2=n-1$, so $Q_S-\mathrm{RSS}^{\rm std}_S\le2(n-1)/(n+1)<2$. ($S=\emptyset$: $Q_\emptyset=n-1=\mathrm{RSS}^{\rm std}_\emptyset$.)
Multiply by $s_y^2$ and use (1.1). $\square$

This is the "ridge correction $O(1)$" and "determinant scale" of [MPP] L-FIX in explicit form: once
$\lambda_{\min}(G_{\mathcal C})\ge1$, the ridge changes $Q_S$ by less than 2 and $\log D_S-|S|\log(n+1)\in[-|S|\log2,0]$, for all
$2^k$ models at once. *Lean:* tier 1.

### 3.2 Lemma F2 (almost sure; one null set)

**Lemma F2.** Under A8(a) there is an event $\Omega_0$ with $P(\Omega_0)=1$ such that for every $\omega\in\Omega_0$, as
$n\to\infty$:
$$\bar x\to m,\quad \bar y\to Ey,\quad \hat\Sigma\to\Sigma,\quad \hat c_{xy}\to c_{xy},\quad s_y^2\to\tau^2,\quad n^{-1}\mathbb Z_{\mathcal C}^\top\mathbb Z_{\mathcal C}\to\Gamma .\tag{3.1}$$
Consequently, for every $\omega\in\Omega_0$:
- (a) there is $N_0(\omega)<\infty$ such that for all $n\ge N_0(\omega)$: $n\ge\max\{4,2k\}$; $\hat s_j^2\in[\Sigma_{jj}/2,2\Sigma_{jj}]$ for all $j$
  (so all $k$ columns are retained, $p_{\rm ret}=k$, $K=k$, $\Omega=2^{\mathcal C}$); $s_y^2\in[\tau^2/2,2\tau^2]$ (so $y$ is non-constant);
  $\lambda_{\min}(G_{\mathcal C})\ge(n-1)\lambda_{\min}(R)/2\ge1$; and $\lambda_{\min}(n^{-1}\mathbb Z_S^\top\mathbb Z_S)\ge\lambda_{\min}(\Gamma)/2>0$ for every $S\subseteq\mathcal C$.
  In particular the data set is in the proof domain and Lemma F1 applies with $g=1$ for all $n\ge N_0(\omega)$.
- (b) for every $S\subseteq\mathcal C$: $\mathrm{RSS}_S/(n-1)\to\sigma^2_S$, $\mathrm{RSS}^{\rm std}_S/(n-1)\to1-\rho^2_S$ and $Q_S/(n-1)\to1-\rho^2_S$;
- (c) for every nonempty $S\subseteq\mathcal C$: $\hat\Sigma_S^{-1}\hat c_{Sy}\to\beta^S$, and on this same path, for every sequence of conformable
  matrices $E_n\to0$, $(\hat\Sigma_S+E_n)^{-1}\hat c_{Sy}\to\beta^S$.

*Proof.* The finitely many variables $x_j$, $y$, $x_jx_l$, $x_jy$, $y^2$ ($j,l\le k$) are integrable (A8(a), Cauchy–Schwarz).
Let $\Omega_0$ be the intersection of the finitely many probability-one events on which their sample means converge
(SLLN). On $\Omega_0$, $\bar x\to m$, $\bar y\to Ey$, $n^{-1}\sum_ix_ix_i^\top\to E xx^\top$, etc.; then
$\hat\Sigma=\tfrac n{n-1}(n^{-1}\sum_ix_ix_i^\top-\bar x\bar x^\top)\to Exx^\top-mm^\top=\Sigma$, and likewise $\hat c_{xy}\to c_{xy}$,
$s_y^2\to\tau^2$, $n^{-1}\mathbb Z^\top_{\mathcal C}\mathbb Z_{\mathcal C}\to\Gamma$. This is (3.1).
(a) $\hat s_j^2=\hat\Sigma_{jj}\to\Sigma_{jj}>0$ and $s_y^2\to\tau^2>0$ (Lemma M0(a)). The sample correlation matrix $G_{\mathcal C}/(n-1)=\hat D^{-1}\hat\Sigma\hat D^{-1}$ tends to $R$,
the population correlation matrix, and $\lambda_{\min}$ is continuous, with $\lambda_{\min}(R)>0$ since $\Sigma\succ0$. So eventually
$\lambda_{\min}(G_{\mathcal C})\ge(n-1)\lambda_{\min}(R)/2$, which is $\ge1$ once $n\ge1+2/\lambda_{\min}(R)$. The $\mathbb Z_S$ claim follows from
$n^{-1}\mathbb Z_S^\top\mathbb Z_S\to\Gamma_S$ and $\lambda_{\min}(\Gamma_S)\ge\lambda_{\min}(\Gamma)>0$ (interlacing; $\Gamma\succ0$ by the argument of
M0(a)). Each condition holds from some finite $n$ on; $N_0(\omega)$ is the maximum of these finitely many indices and of $\max\{4,2k\}$.
(b) For $n\ge N_0(\omega)$ and $S\neq\emptyset$, $\hat\Sigma_S\succ0$ and, by the OLS formula in centred coordinates,
$\mathrm{RSS}_S=(n-1)(s_y^2-\hat c_{Sy}^\top\hat\Sigma_S^{-1}\hat c_{Sy})$; for $S=\emptyset$, $\mathrm{RSS}_\emptyset=(n-1)s_y^2$. By (3.1) and continuity of
the inverse at $\Sigma_S\succ0$, $\mathrm{RSS}_S/(n-1)\to\tau^2-c_{Sy}^\top\Sigma_S^{-1}c_{Sy}=\sigma^2_S$ (Lemma M0(a)). Divide by $s_y^2\to\tau^2$
(by (1.1)) for the second limit; the third follows from Lemma F1(iii), since $2/(n-1)\to0$.
(c) Continuity of $(A,c)\mapsto A^{-1}c$ at $(\Sigma_S,c_{Sy})$, $\Sigma_S\succ0$, and Lemma M0(a). $\square$

*Notes.* (1) $\Omega_0$ is defined by finitely many SLLN events; it does not depend on $\epsilon$, on $S$, or on any
other quantity in the theorem (T-28). (2) All "eventually" statements are pathwise: $N_0(\omega)$ depends on $\omega$ (T-28).
(3) On each such path, for every nonempty $S$, $G_S/n\to R_S=\operatorname{Corr}(x_S)\succ0$ by taking principal submatrices in (a) and multiplying by $(n-1)/n$. For every $S$, F1 gives $|\log D_S-|S|\log(n+1)|\le |S|\log2$ and $0\le Q_S^c-\mathrm{RSS}_S\le2s_y^2\le4\tau^2$ eventually. For any sequence of raw coefficients $b_{S,n}\to\beta^S$, the plug-in intercept $\bar y-\bar x_S^\top b_{S,n}\to Ey-m_S^\top\beta^S=\alpha_S$ by (3.1), including $S=\emptyset$. The raw coded posterior mean is such a sequence by the identity in §6 Step 3 and (c), whose algebra applies to every nonempty $S$ before the specialization $S\supseteq T$. These are the $O(1)$ claims of [MPP] M-1, on $\Omega_0$ for $n\ge N_0(\omega)$.
*Lean:* tier 2 (SLLN in Mathlib; continuity of matrix inverse / eigenvalues).

---

## 4. L-LIL@1.0 — the score LIL (owner Lead-M)

**Lemma L.** Assume A8(a) and A8(b). Put $W:=Zu\in\mathbb R^{k+1}$ (raw, **uncentred** $Z=(1,x^\top)^\top$, $u=\varepsilon_{\mathcal C}$) and
$V:=E\|W\|^2=E u^2+\sum_{j\in\mathcal C}E(x_j^2u^2)<\infty$. There is an event $\Omega_1$ with $P(\Omega_1)=1$ such that for every
$\omega\in\Omega_1$ there is $3\le N_1(\omega)<\infty$ with
$$\Big\|\sum_{i\le n}Z_iu_i\Big\|^2\le2(V+1)\,n\log\log n\qquad\text{for all }n\ge N_1(\omega).\tag{4.1}$$
In particular $\|\mathbb Z_S^\top u\|^2\le2(V+1)n\log\log n$ for every $S\subseteq\mathcal C$ and $n\ge N_1(\omega)$, where $u=(u_1,\dots,u_n)^\top$.

*Proof.* The coordinates $W_j$, $j=0,\dots,k$ ($Z_0\equiv1$), satisfy $EW_j=0$ (Lemma M0(b)) and $EW_j^2=E(Z_j^2u^2)<\infty$
($j=0$: $Eu^2=\sigma^2_{\mathcal C}$; $j\ge1$: A8(b)), and $(W_{i,j})_{i\ge1}$ is i.i.d. By the Hartman–Wintner LIL (one-sided form, applied to
$W_j$ and to $-W_j$; the $\limsup$ of $|\cdot|$ is the larger of the two one-sided $\limsup$s, which are equal), there is a
probability-one event on which $\limsup_n(\sum_{i\le n}W_{i,j})^2/(2n\log\log n)=EW_j^2$ when $EW_j^2>0$. If $EW_j^2=0$, then $W_{i,j}=0$ almost surely for all $i$ (countable intersection), giving the same squared $\limsup$, $0$. Let $\Omega_1$ be the intersection over
$j=0,\dots,k$. On $\Omega_1$, for all large $n$, $(\sum_{i\le n}W_{i,j})^2\le(EW_j^2+\tfrac1{k+1})\,2n\log\log n$ for each $j$; sum over $j$.
$\mathbb Z_S^\top u$ is a subvector of $\sum_iZ_iu_i$. $\square$

*Why raw uncentred $Z$ (T-32).* $\sum_iZ_iu_i$ is a sum of i.i.d. mean-zero vectors, so the i.i.d. LIL applies directly;
no LIL is applied to empirically centred products. The moment bookkeeping is exactly [LS] Thm M(iii): the intercept
coordinate needs only $Eu^2<\infty$ (automatic), the others $E(x_j^2u^2)<\infty$ (T-16). *Lean:* tier 3 (named axiom P6,
Hartman–Wintner; only the upper half is used). The paper proof uses the classical theorem with its exact constant. LEAN_PLAN §2
registers P6 in the weaker O-form, $\sum_{i\le n}\xi_i=O(\sqrt{n\log\log n})$ a.s., where the constant may depend on the path.
Applied to $W_j$ and to $-W_j$ for $j=0,\dots,k$, it gives (4.1) with a pathwise constant $C(\omega)<\infty$ in place of $2(V+1)$.
Then $4(V+1)/\lambda_{\min}(\Gamma)$ in (7.1) and $C_1$ in (7.2) become pathwise constants; $C_2$ is unchanged. §7 needs no other
change: it uses only that the gain is $O(\log\log n)$ on the path, against the Occam factor $\tfrac d2\log(n+1)$.

---

## 5. Proof of Thm M(ii) — inclusion (KEY M-2)

Fix $\omega\in\Omega_0$ and $n\ge N_0(\omega)$ (Lemma F2(a)); then (1.2), (1.3) and Lemma F1 (with $g=1$) hold. For $S\subseteq\mathcal C$,
by (1.2),
$$\log\frac{\pi(S)}{\pi(\mathcal C)}=\log\frac{\varpi(S)}{\varpi(\mathcal C)}-\tfrac12\log D_S+\tfrac12\log D_{\mathcal C}-\nu\log\frac{2b_0+Q_S}{2b_0+Q_{\mathcal C}} .\tag{5.1}$$
By (1.3) the first term is $\le\log c_k$. By Lemma F1(ii), $-\tfrac12\log D_S\le0$ and $\tfrac12\log D_{\mathcal C}\le\tfrac k2\log(n+1)$.

Now let $S\not\supseteq T$ (if $T=\emptyset$ there is no such $S$ and (ii) is trivial). The $2b_0$ is kept in the
denominator (T-32): by Lemma F1(iii), $2b_0+Q_S\ge\mathrm{RSS}^{\rm std}_S$ and $2b_0+Q_{\mathcal C}\le\mathrm{RSS}^{\rm std}_{\mathcal C}+2+2b_0$, so
$$\frac{2b_0+Q_S}{2b_0+Q_{\mathcal C}}\ \ge\ \varrho_n(S):=\frac{\mathrm{RSS}^{\rm std}_S/(n-1)}{\mathrm{RSS}^{\rm std}_{\mathcal C}/(n-1)+2.02/(n-1)}\ \longrightarrow\ \frac{1-\rho^2_S}{1-\rho^2_{\mathcal C}}=\frac{\sigma^2_S}{\sigma^2_{\mathcal C}}=:1+\eta_S ,$$
by Lemma F2(b), where $\eta_S>0$ by Lemma M0(d) and the denominator limit $1-\rho^2_{\mathcal C}$ is $>0$ (M0(a)). (Only a lower
bound on the numerator is used, so no step depends on the sign of $Q_S-Q_{\mathcal C}$. The lower bound uses an upper bound on
the entire denominator, including $2b_0$; removing $2b_0$ from that upper bound is unjustified by the crude ridge bound used
here, [MPP] M-2, T-32.) Hence there is $N_S(\omega)\ge N_0(\omega)$ with $\varrho_n(S)\ge1+\eta_S/2$ for
$n\ge N_S(\omega)$, and since $\nu\ge n/2$,
$$\log\pi(S)\le\log\frac{\pi(S)}{\pi(\mathcal C)}\le\log c_k+\frac k2\log(n+1)-\frac n2\log\Big(1+\frac{\eta_S}2\Big)\xrightarrow[n\to\infty]{}-\infty .\tag{5.2}$$
So $\pi(S)\to0$ for each of the finitely many $S\not\supseteq T$, and
$$\Pi(S\not\supseteq S_0^{\mathcal C}\mid D_n^{\mathcal C})=\sum_{S\not\supseteq T}\pi(S)\to0\qquad\text{on }\Omega_0 .$$
This is (ii), almost surely (T-16: stronger than SL Cor 2's in-probability inclusion). (For each such $S$, exponentiating (5.2) gives $\pi(S)\le c_k(n+1)^{k/2}(1+\eta_S/2)^{-n/2}$ for $n\ge N_S(\omega)$. This upper bound
decays exponentially in $n$, but its onset $N_S(\omega)$ depends on the path and is not controlled, so Thm M claims no rate.) $\square$

*Lean:* tier 1 given Lemma F2 (the limit argument is a deterministic $\epsilon$–$N$ statement on a fixed path).

---

## 6. Proof of Thm M(i) — density (KEY M-3)

Fix $\omega\in\Omega_0$ and $n\ge N_0(\omega)$. For every $\epsilon>0$,
$$\Pi\{d_H(f,f_0)>\epsilon\mid D_n^{\mathcal C}\}=\sum_{S\subseteq\mathcal C}\pi(S)\,\Pi\{d_H>\epsilon\mid S,D_n^{\mathcal C}\}\le\Pi(S\not\supseteq T\mid D_n^{\mathcal C})+\sum_{S\supseteq T}\Pi\{d_H>\epsilon\mid S,D_n^{\mathcal C}\}.\tag{6.1}$$
The first term $\to0$ by §5. It remains to show $\Pi\{d_H(f,f_0)>\epsilon\mid S,D_n^{\mathcal C}\}\to0$ for each of the finitely many
$S\supseteq T$; the tied supersets are handled model by model, which is why M-2 alone does not suffice ([MPP] M-3). Fix such
an $S$ and write $\delta:=b-\beta^{\mathcal C}\in\mathbb R^k$; since $b$ vanishes off $S$ and $\operatorname{supp}\beta^{\mathcal C}=T\subseteq S$,
$\delta$ is supported on $S$ and $\|\delta\|=\|b_S-\beta^{\mathcal C}_S\|$. ($d_H$ is a continuous function of $(\theta,v)$ for fixed data,
so all events below are measurable.)

**Step 1 (Hellinger reduction; L-HELL with $f^\dagger=f_0$; the plug-in intercept and the cross term, T-2).** By L-HELL,
$$d_H^2(f,f_0)\le\Big(\frac v{\sigma^2_{\mathcal C}}-1\Big)^2+\frac{E_x\Delta(x)^2}{4\sigma^2_{\mathcal C}},\qquad \Delta(x):=(\hat a+x^\top b)-(\alpha_{\mathcal C}+x^\top\beta^{\mathcal C}),$$
where $E_x$ integrates a fresh $x\sim P_x$ with the data and the draw fixed. (L-HELL is registered for the target $f^*$. The
instance $f^\dagger=f_0$ is the same computation, repeated here. For fixed data and draw, $f$ and $f_0$ have the densities
$\phi(y;\hat a+x^\top b,v)$ and $\phi(y;\alpha_{\mathcal C}+x^\top\beta^{\mathcal C},\sigma^2_{\mathcal C})$ with respect to $P_x\otimes\mathrm{Leb}$. By Tonelli and the
Gaussian affinity (H.2, H.3), $1-d_H^2(f,f_0)=E_x[A\,B(x)]$ with $A=\{2\sqrt{v\sigma^2_{\mathcal C}}/(v+\sigma^2_{\mathcal C})\}^{1/2}\in(0,1]$ and
$B(x)=\exp\{-\Delta(x)^2/(4(v+\sigma^2_{\mathcal C}))\}\in(0,1]$. Then $1-AB\le(1-A)+(1-B)$,
$1-A\le1-A^2=(\sqrt v-\sigma_{\mathcal C})^2/(v+\sigma^2_{\mathcal C})\le(v/\sigma^2_{\mathcal C}-1)^2$ and $1-B(x)\le\Delta(x)^2/(4\sigma^2_{\mathcal C})$ (H.4). No step uses the law
of $y$ or of the data.) Since $\alpha_{\mathcal C}=Ey-m^\top\beta^{\mathcal C}$ and
$\hat a=\bar y-\bar x^\top b$,
$$\Delta(x)=a_\Delta+(x-m)^\top\delta,\qquad a_\Delta:=(\bar y-Ey)-(\bar x-m)^\top b ,$$
[check: $\hat a-\alpha_{\mathcal C}+x^\top\delta=\bar y-\bar x^\top b-Ey+m^\top\beta^{\mathcal C}+(x-m)^\top\delta+m^\top b-m^\top\beta^{\mathcal C}$]. The second term of $a_\Delta$
is the cross term between the coefficient and the sample centring $\bar x-Ex$ at a fresh $x$. As $E_x(x-m)=0$ and
$E_x\|x\|^2<\infty$ (A8(a)), $E_x\Delta^2=a_\Delta^2+\delta^\top\Sigma\delta$ is finite, and with $\|b\|\le\|\beta^{\mathcal C}\|+\|\delta\|$,
$$E_x\Delta(x)^2\le e_n+\kappa_n\|\delta\|^2,\qquad e_n:=2(\bar y-Ey)^2+4\|\bar x-m\|^2\|\beta^{\mathcal C}\|^2,\quad \kappa_n:=4\|\bar x-m\|^2+\lambda_{\max}(\Sigma).$$
$e_n,\kappa_n$ depend on the data only, and on $\Omega_0$, $e_n\to0$ and $\kappa_n\to\lambda_{\max}(\Sigma)$ by (3.1). Let
$N'(\omega,\epsilon)\ge N_0(\omega)$ be such that $e_n\le\sigma^2_{\mathcal C}\epsilon^2$ and $\kappa_n\le\bar\kappa:=2\lambda_{\max}(\Sigma)$ for $n\ge N'$. If
$(v/\sigma^2_{\mathcal C}-1)^2\le\epsilon^2/2$ and $\|\delta\|^2\le\sigma^2_{\mathcal C}\epsilon^2/\bar\kappa$, then
$d_H^2\le\epsilon^2/2+(\sigma^2_{\mathcal C}\epsilon^2+\sigma^2_{\mathcal C}\epsilon^2)/(4\sigma^2_{\mathcal C})=\epsilon^2$. Hence for $n\ge N'$,
$$\Pi\{d_H>\epsilon\mid S,D_n^{\mathcal C}\}\le\Pi\{|v-\sigma^2_{\mathcal C}|>\sigma^2_{\mathcal C}\epsilon/\sqrt2\mid S\}+\Pi\{\|b_S-\beta^{\mathcal C}_S\|^2>\sigma^2_{\mathcal C}\epsilon^2/\bar\kappa\mid S\}.\tag{6.2}$$
(The truncation $\min\{1,\cdot\}$ of L-HELL is not needed here because $E\|x\|^2<\infty$; dropping it only enlarges the bound.)

**Step 2 (the variance; IG rate $b_0s_y^2$ on the response scale, T-30).** By L-SCORE(2), $v\mid S,D_n^{\mathcal C}\sim\mathrm{IG}(\nu,B_n)$
with $B_n:=b_0s_y^2+Q^c_S/2=s_y^2(b_0+Q_S/2)$. For $\nu>2$ (true for $n\ge4$),
$$E[v\mid S]=\frac{B_n}{\nu-1},\qquad \operatorname{Var}[v\mid S]=\frac{B_n^2}{(\nu-1)^2(\nu-2)} .$$
On $\Omega_0$, $B_n/n\to\tau^2(1-\rho^2_S)/2=\sigma^2_S/2=\sigma^2_{\mathcal C}/2$ (Lemma F2(b), $s_y^2\to\tau^2$, Lemma M0(c)), and $\nu/n\to\tfrac12$.
Hence $E[v\mid S]\to\sigma^2_{\mathcal C}$ and $\operatorname{Var}[v\mid S]=O(1/n)\to0$, and by Chebyshev, for every $t>0$,
$$\Pi\{|v-\sigma^2_{\mathcal C}|>t\mid S\}\le\frac{\operatorname{Var}[v\mid S]+(E[v\mid S]-\sigma^2_{\mathcal C})^2}{t^2}\to0 .$$
The data-dependent rate $b_0s_y^2$ enters only through $B_n$, and $b_0s_y^2/n\to0$; the shape $\nu=a_0+n/2$ is used as coded.

**Step 3 (the coefficients; map to raw units).** If $S=\emptyset$, then $T=\emptyset$ and the coefficient error in (6.2) is identically zero ($b=\beta^{\mathcal C}=0$). For the remainder of Step 3 suppose $S\ne\emptyset$. By L-SCORE(2), $\theta\mid v,S\sim N(\bar\theta,\ nvH_S^{-1})$ with
$\bar\theta:=nH_S^{-1}X_S^\top Y_c$, which does not depend on $v$; and $b_S=\hat D_S^{-1}\theta$. Hence
$$E\big[\|b_S-\beta^{\mathcal C}_S\|^2\mid S\big]=\|\hat D_S^{-1}\bar\theta-\beta^{\mathcal C}_S\|^2+E[v\mid S]\;n\operatorname{tr}\big(\hat D_S^{-1}H_S^{-1}\hat D_S^{-1}\big).\tag{6.3}$$
*Mean.* $X_S^\top Y_c=(n-1)\hat D_S^{-1}\hat c_{Sy}$ and $G_S=(n-1)\hat D_S^{-1}\hat\Sigma_S\hat D_S^{-1}$, so
$\hat D_S H_S\hat D_S=(n+1)(n-1)\hat\Sigma_S+\hat D_S^2$ and
$$\hat D_S^{-1}\bar\theta=n(n-1)\big[(n+1)(n-1)\hat\Sigma_S+\hat D_S^2\big]^{-1}\hat c_{Sy}=\frac n{n+1}\Big[\hat\Sigma_S+\frac{\hat D_S^2}{(n+1)(n-1)}\Big]^{-1}\hat c_{Sy}\to\beta^S=\beta^{\mathcal C}_S$$
on $\Omega_0$, by Lemma F2(c) with $E_n=\hat D_S^2/((n+1)(n-1))\to0$ and Lemma M0(c).
*Spread.* $H_S\succeq((n+1)\lambda_{\min}(G_S)+1)I$, so
$n\operatorname{tr}(\hat D_S^{-1}H_S^{-1}\hat D_S^{-1})\le\dfrac{n|S|}{(n+1)\lambda_{\min}(G_S)\min_j\hat s_j^2}\le\dfrac{4|S|}{(n-1)\lambda_{\min}(R)\min_j\Sigma_{jj}}\to0$
for $n\ge N_0(\omega)$ (Lemma F2(a)), and $E[v\mid S]\to\sigma^2_{\mathcal C}$ (Step 2). So (6.3) $\to0$, and by Markov's inequality
$\Pi\{\|b_S-\beta^{\mathcal C}_S\|^2>t\mid S\}\to0$ for every $t>0$.

**Step 4 (assembly; one null set, T-28).** By (6.2) and Steps 2–3, $\Pi\{d_H>\epsilon\mid S,D_n^{\mathcal C}\}\to0$ for every $S\supseteq T$; with
(6.1) and §5, $\Pi\{d_H(f,f_0)>\epsilon\mid D_n^{\mathcal C}\}\to0$. Every step holds for every $\omega\in\Omega_0$ and every $\epsilon>0$; the
eventual indices for the bounds (e.g. $N'(\omega,\epsilon)$) may depend on $\epsilon$, but the event $\Omega_0$ is fixed. So the single null set $\Omega_0^c$ serves all $\epsilon>0$ at once (no countable
union over $\epsilon$ is needed; equivalently, rational $\epsilon$ plus monotonicity of $\epsilon\mapsto\Pi\{d_H>\epsilon\}$ gives the same). This is (i). $\square$

*Lean:* Step 1 tier 2 (L-HELL, Gaussian affinity, axiom G1); Steps 2–3 tier 2 (for $r=1,2$ and $\nu>2$, the IG density and [P1] `lem:IGint` give $E[v^r\mid S]=B_n^r\Gamma(\nu-r)/\Gamma(\nu)$; the Gamma recurrence gives the displayed mean and variance. LEAN_PLAN P4 concerns real-shape Gamma/IG bounds. Step 3 uses the mean and covariance of the Gaussian law in L-SCORE(2), whose derivation uses G1(c)) plus
tier 1 linear algebra; Step 4 tier 1.

---

## 7. Proof of Thm M(iii) — exact support (KEY M-4)

Assume also A8(b). Fix $\omega\in\Omega_0\cap\Omega_1$ (probability one) and $n\ge\max\{N_0(\omega),N_1(\omega),16\}$ (so $\log\log n>0$).
Let $S\supsetneq T$, $d:=|S\setminus T|\ge1$.

**Step 1 (exact gain via the raw projection).** In the sample, $y=\alpha_{\mathcal C}\mathbf 1+\mathbb X\beta^{\mathcal C}+u=\alpha_{\mathcal C}\mathbf 1+\mathbb X_T\beta^{\mathcal C}_T+u$
exactly, with $u_i=\varepsilon_{\mathcal C,i}$ (definition of $u$; $\operatorname{supp}\beta^{\mathcal C}=T$). The vector $\alpha_{\mathcal C}\mathbf 1+\mathbb X_T\beta^{\mathcal C}_T$
lies in $\operatorname{span}\mathbb Z_T\subseteq\operatorname{span}\mathbb Z_S$, hence $(I-P_{\mathbb Z_T})y=(I-P_{\mathbb Z_T})u$, $(I-P_{\mathbb Z_S})y=(I-P_{\mathbb Z_S})u$, and, as
$P_{\mathbb Z_T}P_{\mathbb Z_S}=P_{\mathbb Z_T}$ (nested spans, so $P_{\mathbb Z_S}-P_{\mathbb Z_T}$ is an orthogonal projection) and $P_{\mathbb Z_S}=\mathbb Z_S(\mathbb Z_S^\top\mathbb Z_S)^{-1}\mathbb Z_S^\top$ ($\mathbb Z_S^\top\mathbb Z_S\succ0$ by Lemma F2(a)),
$$0\le\mathrm{RSS}_T-\mathrm{RSS}_S=u^\top(P_{\mathbb Z_S}-P_{\mathbb Z_T})u\le u^\top P_{\mathbb Z_S}u=(\mathbb Z_S^\top u)^\top(\mathbb Z_S^\top\mathbb Z_S)^{-1}(\mathbb Z_S^\top u)\le\frac{\|\mathbb Z_S^\top u\|^2}{\lambda_{\min}(\mathbb Z_S^\top\mathbb Z_S)} .$$
By Lemma L and Lemma F2(a),
$$\mathrm{RSS}_T-\mathrm{RSS}_S\le\frac{2(V+1)n\log\log n}{n\lambda_{\min}(\Gamma)/2}=\frac{4(V+1)}{\lambda_{\min}(\Gamma)}\log\log n .\tag{7.1}$$
This is the ridge-free gain; the ridge enters only in Step 2 (care point (2) of [MPP] §3).

**Step 2 (coded score on the standardised scale, T-30, T-32).** By (1.2),
$$\log\frac{\pi(S)}{\pi(T)}=\log\frac{w(|S|)}{w(|T|)}-\tfrac12(\log D_S-\log D_T)+\nu\log\frac{2b_0+Q_T}{2b_0+Q_S}.$$
By (1.3), the first term is $\le\log c_k$. By Lemma F1(ii), $\log D_S-\log D_T\ge|S|\log(n+1)-|S|\log2-|T|\log(n+1)=d\log(n+1)-|S|\log2$:
the Occam factor is $-\tfrac d2\log(n+1)+O(1)$. For the last term use $\log t\le t-1$:
$$\nu\log\frac{2b_0+Q_T}{2b_0+Q_S}\le\nu\,\frac{Q_T-Q_S}{2b_0+Q_S}.$$
By Lemma F1(iii), (1.1) and (7.1), $Q_T-Q_S\le\mathrm{RSS}^{\rm std}_T+2-\mathrm{RSS}^{\rm std}_S=(\mathrm{RSS}_T-\mathrm{RSS}_S)/s_y^2+2\le\dfrac{8(V+1)}{\tau^2\lambda_{\min}(\Gamma)}\log\log n+2$,
using $s_y^2\ge\tau^2/2$ (Lemma F2(a)). (So the ridge correction contributes at most the "+2", and the response-scale
rate $b_0s_y^2$ does not enter: on the standardised scale the rate is the constant $b_0$.) For the denominator,
$2b_0+Q_S\ge\mathrm{RSS}^{\rm std}_S$ and $\mathrm{RSS}^{\rm std}_S/(n-1)\to1-\rho^2_S=1-\rho^2_{\mathcal C}>0$ (Lemma F2(b), M0(c)), so for
$n\ge N''_S(\omega)$, where $N''_S(\omega)\ge\max\{N_0(\omega),N_1(\omega),16\}$ is finite, $2b_0+Q_S\ge(n-1)(1-\rho^2_{\mathcal C})/2$. From here on $n\ge N''_S(\omega)$. With $\nu\le n$ and $n/(n-1)\le2$,
$$\nu\frac{Q_T-Q_S}{2b_0+Q_S}\le\frac4{1-\rho^2_{\mathcal C}}\Big(\frac{8(V+1)}{\tau^2\lambda_{\min}(\Gamma)}\log\log n+2\Big)=:C_1\log\log n+C_2 ,$$
with $C_1,C_2$ constants of the fixed law. (The bound on $Q_T-Q_S$ is positive, so dividing it by a lower bound of the positive denominator is valid whatever the sign of $Q_T-Q_S$.) Hence, for $n\ge N''_S(\omega)$,
$$\log\pi(S)\le\log\frac{\pi(S)}{\pi(T)}\le\log c_k+\frac{|S|}2\log2+C_2+C_1\log\log n-\frac d2\log(n+1)\xrightarrow[n\to\infty]{}-\infty ,\tag{7.2}$$
since $d\ge1$. So $\pi(S)\to0$ for each of the finitely many $S\supsetneq T$.

**Step 3 (assembly).** $1-\pi(T)=\sum_{S\not\supseteq T}\pi(S)+\sum_{S\supsetneq T}\pi(S)\to0$ on $\Omega_0\cap\Omega_1$ by §5 and (7.2). This is
$\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})\to1$ a.s. Hence for every $\omega\in\Omega_0\cap\Omega_1$ there is $N_2(\omega)$ with $1-\pi(T)<\tfrac12$ for
$n\ge N_2(\omega)$, and SL0 (iii) at $q=\tfrac12$ and (iv) (restated as L-POST@1.0 item 2), applied to the probability $\pi$ on $\Omega=2^{\mathcal C}\ni T$, give
$\mathrm{MPM}=T$ and $\mathrm{HPM}=T$ (for every tie rule) for all $n\ge N_2(\omega)$. "For all large $n$" depends on $\omega$ (T-28). $\square$

*Remarks.* (1) Without A8(b), $\|\mathbb Z_S^\top u\|=o(n)$ a.s. by the SLLN only, which does not beat the $\tfrac d2\log n$
Occam factor; this is why the moment condition is used for exclusion only ([LS] Thm M note 2). (2) The rate in (7.2) is
$\pi(S)/\pi(T)\le C(\omega)\,n^{-d/2}(\log n)^{C_1}$; no rate is claimed. *Lean:* Step 1 tier 1 (projection algebra) + tier 3 via
Lemma L; Steps 2–3 tier 1.

---

## 8. Proof of Cor M1 (M-5)

### 8.1 Reduction lemma

**Lemma R-M1 (the candidate problem is an A1 instance).** Let $\mathcal C=\mathcal C_n$ be deterministic (fixed before the data;
T-9) with $2\le|\mathcal C|\le n^A$, and assume A9′. Put $p':=|\mathcal C|$, $x':=x_{\mathcal C}$ and
$(\alpha',\beta',\sigma'^2):=(\alpha_{\mathcal C},\beta^{\mathcal C},\sigma^2_{\mathcal C})$. Then:
- (a) the pairs $(x'_i,y_i)$, $i\le n$, are i.i.d. copies of $(x',y)$ with $y=\alpha'+x'^\top\beta'+\varepsilon'$, $\varepsilon':=\varepsilon_{\mathcal C}\sim N(0,\sigma'^2)$
  independent of $x'$, $\sigma'^2>0$: this is A1 for the problem $(x',y)$, whose law may depend on $n$;
- (b) its truth is $f^{*\prime}(x',y)=P_{x'}(dx')\phi(y;\alpha'+x'^\top\beta',\sigma'^2)=f_0$; its support is $S_0'=\operatorname{supp}\beta'=S_0^{\mathcal C}$, and
  its standardised effects are $b'_j=|\beta'_j|\operatorname{sd}(x_j)/\sigma'=b^{\mathcal C}_j$ (units of $\sigma_{\mathcal C}$; T-29);
- (c) A10 is A2 for this problem with $s:=s_{\mathcal C}$; $2\le p'\le n^A$ is A3;
- (d) the posterior $\Pi(\cdot\mid D_n^{\mathcal C})$ is, data set by data set, the method's posterior on the data $(y,X')$ of this
  problem (the engine sees only $(y,X_{\mathcal C})$, with $p$ replaced by $p'$), and the proof domain and the failure
  convention of [LS] §0 are the same. Every posterior quantity in the conclusions of Thm D and Thm S for this problem is a
  function of $D_n^{\mathcal C}$ alone. So each sampling event in those conclusions has the form $\{D_n^{\mathcal C}\in B\}$, and its $P^*$-probability is its
  probability under the law of the candidate data $(x'_i,y_i)_{i\le n}$, which is the law to which the two theorems are applied;
- (e) A4 and A5 for the candidate problem follow from the full-design A4, A5 whenever those hold (with the same $L$,
  $c_\psi$ and thresholds $n_c$). A6 for the candidate problem follows from the full-model A1 and A6 whenever those hold (with the
  same $\bar\kappa$; LOCK v1.1). A7′ for the candidate problem is a hypothesis, not a consequence.

*Proof.* (a) A9′ verbatim. (b) $f^{*\prime}$ is the joint law of $(x',y)$ under (a), which by definition of $f_0$ in [LS] §1 is $f_0$;
the other identities are definitions. (c) Definitions. (d) [LS] Thm M (closing paragraph; the same symbol is used in Cor M1) defines $\Pi(\cdot\mid D_n^{\mathcal C})$ as the posterior computed
from $(y,X_{\mathcal C})$; [LS] §0 defines $\Pi(\cdot\mid D_n)$ as the method's posterior on $(y,X)$ for any design. (e) $\zeta_j$ is the same
for $j\in\mathcal C$ in both problems; a $w$ supported on at most $c\log n$ candidates is supported on at most $c\log n$
predictors of the full design; a set $T\subseteq\mathcal C$ has the same $\operatorname{Corr}(x_T)$.
*A6 (LOCK v1.1).* Assume the full-model A1 and A6, so $y=\alpha^*+x^\top\beta^*+\varepsilon$ with $\varepsilon\sim N(0,\sigma_*^2)$ independent
of $x$ and $\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\sigma_*^2<\infty$. Then $\operatorname{Var}(y)=\operatorname{Var}(x^\top\beta^*)+\sigma_*^2<\infty$.
By (a), $\varepsilon_{\mathcal C}$ is centred and independent of $x_{\mathcal C}$, so $\operatorname{Var}(y)=\operatorname{Var}(x_{\mathcal C}^\top\beta^{\mathcal C})+\sigma^2_{\mathcal C}$
and $\alpha_{\mathcal C}+x_{\mathcal C}^\top\beta^{\mathcal C}=E[y\mid x_{\mathcal C}]$. Since $E[y\mid x]=\alpha^*+x^\top\beta^*$ minimises the mean squared
error over all square-integrable functions of $x$, and $E[y\mid x_{\mathcal C}]$ is one of them,
$$\sigma^2_{\mathcal C}=E\big(y-E[y\mid x_{\mathcal C}]\big)^2\ \ge\ E\big(y-E[y\mid x]\big)^2=\sigma_*^2 .$$
Subtracting the two variance identities,
$\operatorname{Var}(x_{\mathcal C}^\top\beta^{\mathcal C})=\operatorname{Var}(x^\top\beta^*)-(\sigma^2_{\mathcal C}-\sigma_*^2)\le\operatorname{Var}(x^\top\beta^*)\le\bar\kappa\sigma_*^2\le\bar\kappa\sigma^2_{\mathcal C}$,
which is A6 for the candidate problem with the same $\bar\kappa$. (The old A6, $b_j\le\bar b$, was not inherited: $b^{\mathcal C}_j$ involves $\beta^{\mathcal C}_j$,
which the full-design assumptions do not bound coordinate by coordinate.)
*A7′.* $b^{\mathcal C}_j$ and A7′(a) on
$S_0^{\mathcal C}\cup J$ involve $\beta^{\mathcal C}$ (equal to $\beta^*_{\mathcal C}+\gamma$, in raw units, when A1 also holds), its support $S_0^{\mathcal C}$, and, for $b^{\mathcal C}_j$, the scale $\sigma_{\mathcal C}$, which the full-design assumptions do not control
([LS] remark after A9′). $\square$

### 8.2 Assembly

(i) By Lemma R-M1(a)–(d), the candidate problem satisfies A1–A3 (with $s=s_{\mathcal C}$, $p=p'$), and A4–A6 are assumed for it.
Thm D applied to this problem, verbatim, gives the conclusion of Thm D for $\Pi(\cdot\mid D_n^{\mathcal C})$ with $f^{*\prime}=f_0$, constants
$c_H,M_0$ depending on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa)$ of the candidate problem, and $n_0(M)$ from the candidate-problem
threshold $n_c$ at $c=C_qM+1$ and the requirements $n\ge3$, $\sqrt n/\log n\ge M$ (T-3, T-23, T-26). (T-34: this is a statement about the fitted joint law only.)
(ii) Assume also $1\le|S_0^{\mathcal C}|\le s_{\mathcal C}$ (T-4). Thm S is stated with $s_0$ varying in $\{1,\dots,s\}$ (T-7; Lead-S S-0).
(a) With candidate A7′(a) (that is, with $j_0=\lceil(2A+1)|S_0^{\mathcal C}|\rceil+1$ and $J$ ranging over the subsets of $\mathcal C\setminus S_0^{\mathcal C}$ of size at most $j_0$) and $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$, Thm S(a) applied verbatim gives
$\Pi(S\supseteq J_n^{\mathcal C}\mid D_n^{\mathcal C})=1-O_P(r_n)$ with $J_n^{\mathcal C}=\{j\in S_0^{\mathcal C}:\varphi\,b^{\mathcal C}_j\ge C_\beta\sqrt{\log(p'\sqrt n)/n}\}$, where
$\varphi^2$ is the candidate A7′(a) eigenvalue floor. Consequently $\max_{j\in J_n^{\mathcal C}}(1-\mathrm{PIP}_j)=O_P(r_n)$, vacuously if $J_n^{\mathcal C}=\emptyset$. (b) With candidate A7′(b) as well, Thm S(b) gives
$1-\Pi(S_0^{\mathcal C}\mid D_n^{\mathcal C})=O_P(r_n)$, the PIP bound and $P^*(\mathrm{HPM}=\mathrm{MPM}=S_0^{\mathcal C})\to1$ (along $n\ge n_\beta$ of the
candidate problem). Thresholds: Thm S note 5 with the candidate-problem $n_{C_q+1}$ and $n_\beta$ (T-26). $\square$

*Prose rule (T-34; [MPP] M-5).* "Stand-in" ($\beta^*_j=0$, $\gamma_j\neq0$) and "cancelled effect" ($\beta^*_j\neq0$,
$\beta^*_j+\gamma_j=0$) describe the target $S_0^{\mathcal C}$ only (under A1, $\beta^{\mathcal C}=\beta^*_{\mathcal C}+\gamma$). "The method keeps a
stand-in" carries candidate A7′(a) and a strong projected effect ((ii)(a)); "drops a cancelled predictor" carries candidate
A7′(a)+(b) ((ii)(b)). Part (i) makes no coefficient or support claim.

### 8.3 Interfaces with Lead-S and Lead-D (confirmed on 2026-11-28 by Lead-S at `dept/theory-w2-S` `5da5aea7` and by Lead-D at `dept/theory-w2-D` `9077fbea`; §11 item 1)

Cor M1 consumes Thm D and Thm S **as stated in [LS]**, and needs from their proofs only the following, which are properties of the
locked statements: (I-1) the theorems hold for **every** sequence of laws of $(x,y)$ satisfying their hypotheses (the law
and $p$ may depend on $n$); (I-2) the posterior is the method's posterior on the design actually fed to the engine, with
$p$ = its raw number of columns, with retention and exceptional-data conventions as in [LS] §0, and no property of predictors outside the design is used; (I-3) use [LS] Thm D notes 1–2 and Thm S note 5 with candidate parameters throughout. In D, $c_H,M_0$ depend only on $(s_{\mathcal C},A,L,c_\psi,\bar\kappa)$. For each fixed $M\ge M_0$, $n_0(M)$ also accounts for $M$ and the candidate onset at $c=C_qM+1$ and enforces $n\ge3$ and $\sqrt n/\log n\ge M$ (Lead-D, `wave2/D/PROOF.md` l.163–165 at `9077fbea` for the threshold formula, and §3.3 "Threshold" at LOCK v1.1 for the parameter list with $\bar\kappa$: $n_0(M)=\max\{n_0^{\rm A},\ n_{C_qM+1},\ n_M\}$, where $n_0^{\rm A}$ depends only on the constants $(s_{\mathcal C},A,L,c_\psi,\bar\kappa)$, $n_{C_qM+1}$ is the candidate A4–A5 onset at $c=C_qM+1$ (the larger one if the A4 and A5 onsets differ), and $n_M=\min\{N\ge8:\sqrt N/\log N\ge M\}$). Here $C_q=2(s_{\mathcal C}(A+2)+4)/\log2$. In S, $C_{\rm sel}$ depends only on $(s_{\mathcal C},A)$, while $K_\varepsilon,n'_\varepsilon$ depend only on $(\varepsilon,s_{\mathcal C},A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$. The onset for (a) is $\max\{n_{C_q+1},n'_\varepsilon\}$; (b) additionally takes the maximum with the candidate $n_\beta$. Lemma R-M1 verifies the hypotheses of these two applications. Cor M1 introduces no new lemma and duplicates none of Lead-S's or Lead-D's machinery.

---

## 9. Transcription checklist pass (T-1 … T-34)

| ID | Applies? | Where satisfied |
|---|---|---|
| T-1 | N/A to Thm M (no capped window; $K=k$, $\Omega=2^{\mathcal C}$ for $n\ge2k$); Cor M1 inherits from Thm D / Thm S | §1 (1.2); §8.2 |
| T-2 | Yes (M(i) variant) | §6 Step 1: plug-in intercept $\hat a=\bar y-\bar x^\top b$, $a_\Delta=(\bar y-Ey)-(\bar x-m)^\top b\to0$ in posterior probability given each $S\supseteq T$ on $\Omega_0$, by Steps 1 and 3 (cross term with $\bar x-Ex$ at a fresh $x$); population mean-error second moment bounded directly ($e_n+\kappa_n\|\delta\|^2$) |
| T-3 | Cor M1(i) | §8.2(i): "for every fixed $M\ge M_0$ and all $n\ge n_0(M)$", inherited verbatim from Thm D |
| T-4 | Cor M1(ii) | §8.2(ii): $|S_0^{\mathcal C}|\ge1$; Thm M covers $S_0^{\mathcal C}=\emptyset$ (§5 trivial case; §6 Step 3 empty-model branch; §7 with $T=\emptyset$, $\mathbb Z_\emptyset=\mathbf 1$) |
| T-5 | Cor M1 (via Thm D/S) | inherited; Thm M uses no scale reduction at all (the posterior is analysed directly on the coded scale) |
| T-6 | Cor M1(ii) | $C_\beta>C_{\rm sel}(s_{\mathcal C},A)$, strict, inherited from Thm S |
| T-7 | Cor M1(ii) | §8.2(ii): $|S_0^{\mathcal C}|$ may vary with $n$ in $\{1,\dots,s_{\mathcal C}\}$; handled inside Thm S (S-0) |
| T-8 | Cor M1(ii)(a) | $J^{\mathcal C}_n$ population-defined by $b^{\mathcal C}_j$; inherited from Thm S |
| T-9 | Yes | §8.1: $\mathcal C$ deterministic; data-split $\mathcal C$ only as the [LS] A9′ remark, not claimed here |
| T-10 | Yes | §1 last paragraph; Lemma F2(a): $p_{\rm ret}=k$, $s_y>0$ eventually a.s.; Cor M1 inherits |
| T-11 | Cor M1 | §8.1(b): $b^{\mathcal C}_j$ uses population sd and $\sigma_{\mathcal C}$ |
| T-12 | Cor M1(i) | inherited from Thm D (same $d_H$ normalisation, [LS] §0) |
| T-13 | Cor M1(ii) | inherited from Thm S (candidate A7′(a) anchored on $S_0^{\mathcal C}\cup J$) |
| T-14 | Cor M1 | §8.2: constants of the candidate problem, $s_{\mathcal C}$ in place of $s$ |
| T-15 | Yes | §0a last paragraph; §5–§7 use sample moment limits, LIL, deterministic inequalities and moments under the coded conditional posterior; L-HELL compares two working Gaussian laws |
| T-16 | Yes | §5 ((ii) is a.s.); §4 and §7 (moment bookkeeping: intercept needs $Eu^2<\infty$ only) |
| T-17 | Yes | "high-dimensional" only (§8) |
| T-18 | Yes | header status: Thm M, Cor M1(i) and Cor M1(ii) take their status word from the final status line of §11 item 5 (PROMISING while that line is PENDING; DEFINITIVE once it records the CM1-R1 PASS and the Manager's ruling), with check coverage by commit in the header; Cor M1 is capped by Thm D (DEFINITIVE) and Thm S (DEFINITIVE); cited files by registry claim + checked sha (§0a); stale source headers (`H.md` l.3, [P1] l.31) reconciled by RECONCILIATION D4, T2 |
| T-19 | N/A | (Cor S1 only) |
| T-20 | N/A | (Thm S constants) |
| T-21 | Yes | Lemma M0(e) and its remark |
| T-22 | Yes | §1 first paragraph: one fixed law, one i.i.d. sequence |
| T-23 | Cor M1 | §8.2 (candidate $n_c$ at $c=C_qM+1$, resp. $C_q+1$) |
| T-24 | Cor M1(ii) | N/A on this route (A-2 not needed): Thm S is proved via the uniform route L-RAND@1.0 (U) (`Dept/wave2/shared/L-RAND.md` at `dept/theory` `6d130fde`, LF sha16 `2fb3d467b737ad84`), approved by the Manager; Thm M does not use it. |
| T-25 | Cor M1 | inherited (label crosswalk inside Lead-D/Lead-S) |
| T-26 | Cor M1 | §8.2, §8.3 (I-3): Thm D onset at $c=C_qM+1$ and $n\ge3$, $\sqrt n/\log n\ge M$; Thm S(a) at $c=C_q+1$; (ii)(b) adds candidate $n_\beta$ |
| T-27 | N/A | (Prop. LB) |
| T-28 | Yes | Lemma F2 note (1); §6 Step 4 (one null set $\Omega_0^c$ for all $\epsilon$); §7 Step 3 ($N_2(\omega)$) |
| T-29 | Yes | §8.1(b), §8.2: units of $\sigma_{\mathcal C}$; $C_{\rm sel}(s_{\mathcal C},A)$; candidate A7′ not inherited; candidate A6 inherited from the full-model A1 and A6 (LOCK v1.1; Lemma R-M1(e)) |
| T-30 | Yes | §1 ($Q_S$ standardised, $Q^c_S=s_y^2Q_S$); §6 Step 2 (IG rate $b_0s_y^2$ on the response scale); §7 Step 2 (rate $b_0$ on the standardised scale) |
| T-31 | N/A to Thm M (no use of $E[m_b/f_0]=1$ at all) | §0a, §5–§7; Cor M1 inherits the data-free-rate restriction from D/S. |
| T-32 | Yes | §5 ($2b_0$ kept in the denominator); §4/§7 (raw uncentred $\mathbb Z_S$; $Q^c_S-\mathrm{RSS}_S\in[0,2s_y^2]$ by Lemma F1(iii)) |
| T-33 | N/A to Thm M (every model of $2^{\mathcal C}$ is in $\Omega$) | §1 (1.2) for eventual full cap; Cor M1 inherits the score-only convention from D/S. |
| T-34 | Yes | §8.2 prose rule |

## 10. Lean annotation (for Lead-L)

| Step | Tier | Axiom / library |
|---|---|---|
| Lemma M0 | 1 | none (quadratic minimisation in $\mathbb R^{k+1}$) |
| Lemma F1 | 1 | [P1] `lem:spec` (Lean module of L-SCORE, tier 1) |
| Lemma F2 | 2 | Mathlib SLLN; continuity of inverse/eigenvalues |
| Lemma L | 3 | P6 (Hartman–Wintner LIL, one-sided; registered in O-form, so in Lean the constants of (4.1) and (7.1) and $C_1$ of (7.2) are pathwise; §4 Lean note) |
| §5 (ii) | 1 on top of F1, F2 | — |
| §6 (i) | 2 | Gaussian affinity via G1(a), L-HELL; conditional Gaussian law via L-SCORE(2), G1(c); IG moments via [P1] `lem:IGint` and the Gamma recurrence (see P4 for real-shape IG bounds) |
| §7 (iii) | 1 on top of F1, F2, L | L-POST (tier 1) |
| §8 Cor M1 | as Thm D / Thm S (Thm S Step 6, the note (7) form, is not consumed) | inherits |

## 11. Open items (none believed fatal)

1. **Interfaces (I-1)–(I-3) with Lead-S and Lead-D** (§8.3): Lead-S CONFIRMED all three (2026-11-28, `5da5aea7`; Thm S's per-row proof quantifies over every sequence of laws, $s_0=s_0(n)$ handled by a max over $s_0$; the note-5 thresholds $n^{(a)}_\varepsilon=\max\{n_{C_q+1},n'_\varepsilon\}$, $n^{(b)}_\varepsilon=\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$ match (I-3)). Lead-S's S-4 route (uniform fixed-design L-RAND(U) plus a max over $s_0$; no statement change) is approved by the Manager, and L-RAND (U), (Q) are registered in `wave2/shared/L-RAND.md` (pinned in §0a, Thm S row). Lead-D CONFIRMED all three (2026-11-28, `9077fbea`; the bound is uniform over the laws meeting A1–A6 at each $n$; in Lead-D's proof $c_H,M_0$ depend only on $(s,A,c_\psi,\bar b)$, a fortiori on the [LS] list $(s,A,L,c_\psi,\bar b)$, here with $s=s_{\mathcal C}$; caveats $2\le|\mathcal C|\le n^A$ and A1 for $(x_{\mathcal C},y)$, both built into Cor M1 and R-M1(a)). Both leads reconfirmed (I-1)–(I-3) unchanged at delivery (Lead-S `21ef5022`, Lead-D `94b7ee11`). Thm S PROOF@0.4 (`6d130fde`) adds Step 6 (the note (7) expectation form, for (b) only), one consumes row for it, and status, checklist and record edits. Its locked statement block and Steps 0–5, which prove (a) and (b) with the note 5 constants and thresholds, are unchanged from `21ef5022` (by diff). Thm D v1.0 at `a5349603` differs from `94b7ee11` by one removed duplicate sentence and one check-record line in §12. So (I-1)–(I-3) are unchanged. Cor M1's status is capped by the status of Thm D and Thm S.
2. **Sol line check of the KEY steps M-1 … M-4** ([MPP] §0 item 3): done, VERIFIED-WITH-AMENDMENTS (`reviews/LC_sol.md`); all amendments applied in v0.2 (`FIX_LOG.md` R0).
3. **L-POST version pin:** SL0 (iii), (iv) is the primary (checked) source, restated as L-POST@1.0 item 2 (Lead-S; pinned at `dept/theory` `6d130fde`, LF sha16 `84debdd57b010baa`; statement and proof unchanged since `5da5aea7`); only the level $q=\tfrac12$ is used, so no general-$q$ item is needed. The checked source SL0 (iii), (iv) stays cited (registry PROVED-CHECKED). CLOSED.
4. **Pin updates after Lead-S and Lead-D deliver** (Manager ruling R1): v1.1 pinned L-POST@1.0 (`21ef5022`), L-HELL@1.0 (`94b7ee11`, §3–§4 unchanged), Thm D v1.0 and Thm S PROOF@0.3. v1.2 re-pins Thm S PROOF@0.4 (DEFINITIVE) and L-POST@1.0 at `dept/theory` `6d130fde`, pins L-RAND@1.0 (U) there (v1.1 named it without a pin), and re-pins Thm D v1.0 at `a5349603` (one duplicated sentence removed, check-record line added; no proof step changed). In L-POST and L-RAND only the status header changed since `21ef5022`. L-HELL@1.0 is unchanged (`d37295316eda3ac8`). (I-1)–(I-3) are unchanged, so no interface changed in substance. Lead-S's Sol delta clarifications (L-FLOOR "A2 with $1\le s_0\le s$"; L-RAND(T) $\sigma_*$-threshold strong set) concern statements Cor M1 does not cite: it applies Thm S verbatim. T-24 resolved by the S-4 ruling. Both pin updates are in the scope of council CM1-R1 (item 5).
5. **Check record, council CM1-R1** (owner's rule of 2026-11-28: every proof-text change is scored by a council). Scope: `2b76d181` → the reviewed head. Part (A), fix-only: the R1 fixes SOL-1, SOL-2 (= NEON-1/2), SOL-3, OPUS-1, OPUS-3, NEON-3 and the R1 housekeeping (`council/RESPONSE_R1.md`); the council marks each RESOLVED, PARTIAL or NOT RESOLVED. Part (B): the pin update v1.1 and the Cor M1(ii) update v1.2 (pins, status wording and this record; no proof step). Brief, reviews and triage: `council/CM1_R1_*.md`.
   - **Final status line (result of CM1-R1): DEFINITIVE.** Council CM1-R1 reviewed head `e607d552`: Opus 9.3/9.2, Sol 9.6/9.7, Neon 9.7/9.6 (Thm M / Cor M1); part (A) 8/8 RESOLVED at every seat; zero blockers, zero regressions (`council/CM1_R1_TRIAGE.md`). Manager's approval: PASS, 2026-11-28. Thm M, Cor M1(i) and Cor M1(ii) are DEFINITIVE. This is the only line edited after CM1-R1.
