# Pod 1 (Corollary 2G), Phase 1B: reduction plan

Lead theorist (Fable 5.2), 2026-12-09. Charter: `../BRIEF.md`. Nothing is edited yet. Inputs read in full: the two
tex files, the statement (`sections/04_main_results.tex` 257–319), `Lean/SmcBvs/Cor2G/Statement.lean` and
`Proof.lean`, `b1/COR2G.md` §A–§B, `short/c2g/CP_A.md` and `STATE.md`, the shared tools (`A0t_tools.tex`,
`A0c_tools.tex`, `A0e_design.tex`), the cores of Theorems 1 and 2, and the three Astra files of this folder
(`LEAN_MAP.md`, `SCOUT_PART1.md`, `SCOUT_PART2.md`). The scouts' proposals were re-derived by hand before being
ranked; what I did not verify is said in §5.

## 0. Bottom line

- §A.5 is **22.3 pp** (pp 100.5–122.9 of 190; 1,323 tex lines). Part I is 14.1 pp, Part II on the path 5.2 pp, and
  3.0 pp prove remark claims and Proposition B-R2, not the corollary.
- Phase 1A left a tight text. The remaining length is in the *route* of Part I: the superset computation is done
  twice with two moving powers, and the selection half carries a second good event and a sample floor that a
  population argument makes unnecessary.
- **Recommended package: about −4.7 pp (range −3.8 to −5.6), to about 17.6 pp.** Part I −3.4 pp by three route
  changes; Part II −0.8 pp and the remark unit −0.45 pp with no Lean change.
- The statement, the assumptions and every constant a statement or remark prints are untouched (§2).
- Lean: Part II and the remark unit need nothing. The Part I changes need about 1,300–1,900 Lean lines rewritten,
  for a net saving of about 1,200–1,900 of the 14,761 Part I lines. If the Lean Dept cannot take that, the
  zero-Lean subset still gives about −2.0 pp (§4.2).

## 1. Where the length is now

Measured from a full build (190 pp, 0 undefined references), heading positions by `pdftotext`.

| Block | Tex lines | Pages | Lean lines (`LEAN_MAP.md`) |
|---|---:|---:|---|
| Opening, §0 conventions, reduction, (D1)–(D11) | 115 | 1.95 | CapPosterior 725, DetFacts 760 |
| §1 four tools (B + nets 29, E3 58, SC 60, PR 26) | 176 | 2.88 | Tools 2,763, GenericProb ~615 |
| §2 Part I(i) (constants and $n_{\rm I}$ 50, good event 70, §2.4 sizes 45, far/good/Hellinger 83) | 254 | 4.63 | Dist 3,306, DistInst 1,011, PostResid 1,305 |
| §3 Part I(ii) (constants and $n_{\rm II}$ 51, Lemma 3.1 67, supersets 50, underfitting 59, proof 33) | 266 | 4.63 | Select 3,252, SelInst 794, SelResid 1,085 |
| **Part I** | **811** | **14.09** | 14,761 under `Part1/` plus shared |
| Part II transfer (Ref, Meas, Transfer) | 75 | 1.13 | RefAndTransfer 1,028 |
| Family proposition, Steps 1–5 | 162 | 2.57 | FamilyFG 679, FGStepRep 1,930, ChiSquareDensity 428 |
| (FG-0), (FG-H) ⊂ (FG) | 28 | 0.47 | FGReductions 1,178 |
| (FJ) ⇒ (K), Fourier bound | 55 | 1.06 | FamilyFJ 1,856, FGKernelStep 796 |
| **Part II on the path** | **320** | **5.23** | 7,208 under `Part2/` plus RefAndTransfer |
| Proofs of remark claims (bridge and (SZ) 58, limits (L1), (L2) and extensions 48, $t_3$ 12) | 123 | 1.99 | 0 |
| Proof of Proposition B-R2(b),(c) | 63 | 1.02 | 0 |
| **Total §A.5** | **1,323** (with headers) | **22.33** | 26,263 |

## 2. What the statement fixes (checked against the paper, the signed md and the Lean lock)

| Quantity | Where it is printed | Consequence for the plan |
|---|---|---|
| $\vartheta$, $r_{n,\varkappa}$, $j_0^\varkappa$, $J_n$, $\epsilon_n$ | statement; `Statement.lean` 99–107 | locked; the new route gives $r_{n,\varkappa}$ exactly |
| $c_H$, $M_0$ (Part I) | existential; depend on $(s,A,L,c_\psi,\bar\kappa,K,\varkappa)$, not on $c_w$ | values free; dependence must be kept |
| $C_{\rm sel}(s,A,\varkappa)$ | statement names it; Lean `∃ CselKappa`. Its ingredient $\varkappa C_*$ is printed with numbers in remark 3 (`B2_result_remarks.tex` 153–156: 626, $4.7\times10^3$, 240, **193.9**) and in the signed "What $\varkappa>1$ costs" | $j_*$, $C_*$, $c_0^\varkappa$, $C_{\rm sel}$ kept verbatim |
| $K_\varepsilon$ | $O_P$; Lean `∃ Kε` chosen before $c_w$ | value free; must not depend on $c_w$ (checked for the new route) |
| $n_0(M)$, starting indices, $n_{\rm I}$, $n_{\rm II}$ | existential; $n_{\rm I}$, $n_{\rm II}$ only in the proof | free |
| 51 in $\delta_n$, 640 in Lemma B(b) | proof only | free; both kept (E3 is not touched; 640 feeds 1138 in Part II) |
| $\chi$, $C_K$, $c_K$, $n_K$ | $\chi$ existential, depends on the family parameters only | free; dependence kept |
| $(\varepsilon/2C_K)^{1/\chi}$ | Proposition Transfer(ii) and signed Remark 4 | form kept |

## 3. Candidate reductions

Savings are estimates from block counts, not from a draft. Lean figures are judgments from the spans in
`LEAN_MAP.md` §2; "rework" is new or rewritten Lean. Pages: Part I 57.6 lines/pp, Part II 61.

### 3.1 Part I: three route changes

**R1. One superset lemma for both parts, at the exact power $1/\varkappa$, with the weak floor.**
Now: §2.4 Steps 1–3, 5 (fixed power $\lambda$, constants $\Gamma$, $\lambda_2$, two identities, conditions (e), (f)) and
Lemmas 3.2–3.3 (moving power $\lambda_n$, $\mathfrak q_n$, $C_{\mathfrak q}$, $\varsigma_n$, floor $N\varphi_0^2$,
$\rho_n$, $\varepsilon^\flat_n$) do the same computation twice. New, with $\alpha:=1/\varkappa$ and $H_t$ the good
event:
- On $H_t$, for $1\le|J|=j$: $\mathrm{BF}_J\le C\,\frac{w(s_0+j)}{w(s_0)}[c_D(n+1)]^{-j/2}e^{\|\mathsf W_J\|^2/2}$ and
  $\|\mathsf W_J\|\le R_j$, $R_j^2=C_s(j\log n+t)$. The floor is $g_0$ of (WF) in both parts ($C=2e^{\rho_w}$); every
  multiplicative error is $e^{o(1)}$ because $R_j^2\le C(\log n)^2$ and $\delta_n(\log n)^2\to0$.
- $\E[e^{\alpha\|\mathsf W\|^2/2};\|\mathsf W\|\le R]\le2e^{o(1)}(4eR^2/j)^{j/2}$: for $\|w\|\le R$ and $R^2\ge2j$,
  $e^{\alpha\|w\|^2/2}\le2\int_{\|g\|\le2R}e^{\sqrt\alpha g^\top w}d\gamma_j(g)$ (shifted Gaussian), then SC(a) inside
  the ball; the quadratic term $\varkappa\alpha\|g\|^2/2$ cancels the Gaussian density exactly and leaves the volume
  of a ball (`A2:chisq`(b)). Equivalent form that keeps SC(c) as it is: apply it at
  $\lambda=(1-j/R^2)/\varkappa(R)$ and pay $e^{j/2+o(1)}$.
- Hence $\E[(\mathbf 1_{H_t}\sum_{j>k}\Xi_j)^\alpha]\le C\,K_{s_0,k}\,\mathfrak q^{\,k+1}$ with
  $\mathfrak q=D\,p^{1-\alpha}n^{-\alpha/2}(\log n)^{1/2}$, and $\mathfrak q^\varkappa=D^\varkappa r_{n,\varkappa}$
  **exactly**: no slippage between the power and $1/\varkappa$.
- Density: $k=\lceil C_jt/\log n\rceil$, $\mathfrak q\le n^{-\vartheta/(2\varkappa)}$, tail $\le e^{-t}$ as now, same
  $d_t$. Selection: $t=\log n$, $k=0$ and $k=j_*$.

Removed: $\lambda$, $\Gamma$, $\lambda_2$, $\lambda_n$, $\bar\varkappa_n$ in powers, $\mathfrak q_n$, $C_{\mathfrak q}$,
$\varsigma_n$, $\upsilon_n$, $\varepsilon'_n$, $\varepsilon^\flat_n$, $\omega_n$, $\omega^{\rm s}_n$, $\Delta_n$,
$\Delta^{\rm s}_n$, $\eta_n$, $\rho_n$ in supersets, (3.1), conditions (e), (f) and five of $n_{\rm II}$.
*Statement:* untouched; $K_\varepsilon$ changes value (now through $e^{\rho_w}$, a function of $(c_\psi,\bar\kappa)$, no
$c_w$). *Saving:* 55–80 lines (1.0–1.4 pp). *Lean:* Dist `step12`, `step3`, `step5` (~570), Select `lem3_2`,
`lem3_3` (~700), part of the thresholds (~400) replaced by one lemma (~450–600) and two calls: net −500 to −800.
*Risk:* medium (both cores change interface); mathematics checked by hand (§5). *Shared items:* none.

**R2. Underfitting through the population floor.**
Now: (S1), (F$_\lambda$), (S5), (S6), $J^{\rm samp}_n$, the event (G4$'$), (U2) with $E_n$, $\delta''_n$, (U3), (D6),
$c'$. New, for $S$ missing $j\in J_n$ with $|J'(S)|\le j_*$, $D=S\cup S_0$:
- $\Delta_S=\min_{a,b}\sum_i(x_i^\top\beta-a-x_{i,S}^\top b)^2\ge\frac n2\min_b\Var(x^\top\beta-x_S^\top b)\ge
  \frac n2\varphi^2(b^{\Cc}_j)^2\ge4c\log n$, $c=C_\beta^2/16$: $\mathcal E_2(q)$, then A7$'^\varkappa$(a) on $D$.
- $N_S\le\|P_De\|^2\le\{8\varkappa[A(s_0+j_*)+1]+o(1)\}\log n<4\varkappa C_*\log n\le c\log n$ from the full-block
  score bound (the inequality uses $j_*\ge(2A+1)s_0$). So $V_S\ge c\log n$.
- $Q_S-Q_D\ge V_S-O(1)$ by $Q_S\ge\mathrm{RSS}_S$ and `A0t:ridgefit` at the weak floor on $D$; $2b+Q_D\le2N$; so
  $\ell(S)/\ell(D)\le Cn^{(A+1)s_0-c/8}\le n^{-2}$.

*Statement:* $C_*$, $c_0^\varkappa$, $C_{\rm sel}$ verbatim; the proof now needs less than $4\varkappa C_*$ (option O5).
*Saving:* 60–80 lines (1.0–1.4 pp): §3.1 −20, Lemma 3.1 −40, §3.4 −22, some returned for the new step. *Lean:*
Select `lem3_1` (G4$'$, floor, S4–S6, ~400), `U2`/`U3` (~270), the floor and D5/D6 instances in SelInst/SelResid and
the conditional-block score (~450), threshold parts (~300), against ~400 new: net −700 to −1,100. *Risk:* low
(mathematics), medium (Lean: a variational identity in population coordinates). *Shared:* none.

**R3. One score event on full blocks, with the plain net bound.**
$\|\mathsf W_T\|^2\le8\varkappa x_d$ for all $|T|=d\le q$, $x_d=d\log(5p)+d+t$, by SC(a), Chernoff and the half-net
(this is the first half of the present proof of SC(b)); $\mathsf W_J$ is a component of $\mathsf W_{S_0\cup J}$, so
the second family of (S) and $x_G$ go; $\P(H_t^c)\le6e^{-t}$. The sharp constant of SC(b) and (LM) served only (S5),
which R2 removes. The Gamma upper tail in (D9) gets a one-line Chernoff proof. *Saving:* 20–30 lines (0.4–0.5 pp).
*Lean:* 0 if `lemSC_tail` is kept (it proves more), up to −250 if replaced. *Risk:* low. Needs R2.

**R4 (optional). Lemma PR by subtracting two projection energies.** $|\|P_De\|^2-\|\mathsf W_D\|^2|\le
10\delta(\|\mathsf W_D\|+\sqrt n|\bar\varepsilon|)^2=:h_n\to0$ and orthogonal invariance of $\|\mathsf W_D\|^2$ replace the
Schur-complement proof. R1 already uses PR only through "$\chi^2_J\le\|\mathsf W_J\|^2+o(1)$", which the present PR
gives. *Saving:* 6–10 lines. *Lean:* ~250 new for ~450 removed. Not in the package unless the Lean pod prefers it.

### 3.2 Zero-Lean items

| # | Item | Saving (lines / pp) | Risk | Shared |
|---|---|---|---|---|
| P1 | Thresholds: one sentence "for $n\ge n_*$ (uniformly in $p\le n^A$, $s_0\le s$, $t$ in (2.1))" and one short list per part, as in Theorem 2 Part C; the sequences that survive R1–R3 are $\delta_n$, $\varepsilon_1$–$\varepsilon_3$, $h_n$ | 15–25 after R1–R3 (25–35 alone) / 0.3–0.4 | low; uniformity must be reviewed (the Phase 1A gap 6.3(1) was of this kind) | none |
| P2 | Cite the one-copy tools as stated: `A2:smoother`(a)–(e) for (D1), (D2), (D5), (DG); `A2:weights`, `A0t:weights` for (D3); `A2:slab` (D4); `A2:summaries` (D7); `A2:scalar`(iv) for Lemma B(b) (gives 64, so 640 stands); `A2:chisq` for (D9)(iii) | 12–18 / 0.2–0.3 | none; the items must survive the Thm 1/Thm 2 pods | cited, not changed |
| P3 | (FJ): replace Steps (2b)–(2e) by Bobkov and Chistyakov (2014), Corollary 2: $m$ independent triple sums with density $\le M_3$ give density $\le eM_3$ for $m^{-1/2}\sum Y_j$ in $\R^2$, so $(T_n,V_n)$ has density $\le4eM_3$ for every $n\ge6$. (2a) stays | 21–25 / 0.35–0.4 | low; **citation to be read against the source** | none |
| P4 | Steps 2–5 of (FG): same route and statistic; one ratio lemma "$p_W/g_W\le Ce^{5R^2}$ on $\mathsf R$", generic $C,c$ depending only on $(k,C_0,c_0,a_0)$, Hoeffding cited inline | 22–32 / 0.35–0.5 | low; Lean constants are one instance | none |
| P5 | Remark unit: both (SZ) claims proved inside the bridge (−12 to −20); $t_3$ witness by one integral (−4); optional: B-R2 through Lemma E3 at sparsity 2 (−7 to −12) | 20–35 / 0.3–0.6 | low; needs the $5e^{-t}$, $10e^{-t}$ form of Proposition 2.7 kept | none |
| P6 | Fixes carried with the rewrite, no saving: opening sentence lists A7$'$ for all of Part I; contrast objects are defined for non-constant $y$ before non-constancy is proved; B-R2 uses $p$ before retention is shown; fourth-moment remark needs the fixed-$R$ argument | 0 | none | none |

### 3.3 Considered and not recommended

- **Scout 2, item 2 (new Gram kernel on raw moments, −63 to −85 lines).** Most of that saving is generic constants,
  which P4 takes on the present route. The rest needs a matched rewrite of ~3,000 Lean lines (FGStepRep, FamilyFG,
  FGKernelStep); without it the new argument would have no Lean gate.
- **P2-D (E3 from a published matrix bound):** −8 lines, and Lean keeps its proof anyway.
- **Theorem 1's or Theorem 2's core "as stated":** both are stated for unit Gaussian noise or on Gaussian good
  events; they cannot be cited for a residual that depends on the design.
- **Local limit theorem for (FJ):** superseded by P3, which holds for every $n\ge6$ with an explicit constant.

## 4. Recommended package

### 4.1 Package and totals

R1 + R2 + R3 + P1–P6.

| | Lines | Pages | Lean net | Lean rework |
|---|---|---|---|---|
| Part I (R1, R2, R3, P1, P2) | −160 to −235 | −2.8 to −4.1 | −1,200 to −1,900 | 1,300–1,900 |
| Part II on the path (P3, P4) | −43 to −57 | −0.7 to −0.9 | 0 | 0 |
| Remark unit and B-R2 (P5) | −20 to −35 | −0.3 to −0.6 | 0 | 0 |
| **Total** | **−225 to −325** | **−3.8 to −5.6 (22.3 → about 17.6)** | | |

New skeleton of Part I: §0 as now, with citations; §1 Lemma B, E3, SC ((a), net tail, one truncated moment), PR;
§2 constants, good event $H_t$ and consequences, **superset lemma**, sizes above $d_t$ (8 lines), far, good,
Hellinger; §3 constants ($j_*$, $C_*$, $c_0^\varkappa$, $C_{\rm sel}$ and the 193.9 line), $\mathcal G_n=H_{\log n}$,
underfitting (R2), assembling, proof. Section 3 falls from 266 to about 130–150 lines.

### 4.2 Fallback

If the Lean Dept cannot re-verify Part I in this phase: P1 (alone), P2–P6 only, about −100 to −145 lines
(−1.7 to −2.4 pp), no Lean change. R1–R3 then stay as a ready option.

### 4.3 Options for the Theory manager (not plan items)

- **O1. Cut remark material** (P2-F of Phase 1A): the (L2) sign-design proof (32 lines), the fourth-moment variant
  (8), the $t_3$ paragraph (12). Needs changes to signed remark text, `B2_result_remarks.tex` and
  `03_assumptions.tex` 285. Up to −0.8 pp.
- **O2. Placement:** move the proof of Proposition B-R2(b),(c) to Appendix B (−1.0 pp in §A.5, 0 in the paper).
- **O3. Theorem 2's core has the same two redundancies** as R1/R2 in Gaussian form ($J^{\rm samp}$, (F$_\lambda$),
  $E_n$). A note for the Theorem 2 pod, not for this one.
- **O4. Shared:** state `lem:B-hell`(b) for an arbitrary residual vector (now "under A1"); Cor 2G would cite it (−3).
- **O5. A smaller $C_{\rm sel}(s,A,\varkappa)$** is supported by R2, but the remark prints its numbers. Not done.
- **O6.** (FJ) no longer uses the nonsingular covariance of $(U,U^2)$, which a density implies anyway. The
  assumption text is not changed.
- **Must survive in §A.1** (cited as stated): `A2:slab`, `A2:closedform`, `A2:smoother`(a)–(e), `A0t:condlaw`,
  `A0t:ridgefit`, `A2:weights`(a),(c), `A0t:weights`, `A2:summaries`, `A2:chisq`, `A2:scalar`(iv), `lem:B-des`
  (events, (i)–(v)), `lem:B-scale`, `lem:B-hell`(a).

## 5. Risks and review plan

**What was and was not verified.** By hand: the shifted-Gaussian bound and the ball volume; $\mathfrak
q^\varkappa=D^\varkappa r_{n,\varkappa}$; the density tail at $k=\lceil C_jt/\log n\rceil$; the population floor
chain; $8\varkappa[A(s_0+j_*)+1]<4\varkappa C_*$; the ridge-to-RSS step and the $n^{-2}$ bound; that $K_\varepsilon$,
$c_H$, $M_0$, $C_{\rm sel}$ keep their dependences. Not verified: the Bobkov–Chistyakov statement in its source
(the scout cites J. Math. Sci. 199, p. 100, Corollary 2); every line and Lean figure (estimates, ±25% paper, ±40%
Lean); nothing has been drafted.

**Risks.**
1. §3 was the most checked part of the proof (17 threshold conditions traced in Phase 1A). R1–R2 rewrite it; a new
   error is possible. Mitigation: line check by a non-author, then Lean.
2. Lean effort for Part I is real (1,300–1,900 lines) and Astra ends at 06:34 CT on 12-10. The fallback is §4.2.
3. "For $n\ge n_*$" can hide a non-uniform limit. Each use is listed once in the hand-off with what it is uniform in.
4. P3 and P4 leave the paper and Lean with different derivations of two internal lemmas (precedent: P2-E, Teschl).
5. The Thm 1 and Thm 2 pods may change §A.1 items this plan cites (list in §4.3).

**What an independent Astra must check.**
1. Lock: empty diff of the statement, the assumptions and the remarks; $j_*$, $C_*$, $c_0^\varkappa$, $C_{\rm sel}$
   verbatim; quantifier order of the eight Lean headers against the new dependences (no $c_w$ in $c_H$, $M_0$,
   $C_{\rm sel}$, $K_\varepsilon$).
2. R1: domain of SC(a) on the ball; the cubic remainder $O(R^3/\sqrt n)$ uniform in $j\le q$, $t\le(\log n)^2$,
   $p\le n^A$; subadditivity at $\alpha\le1$ including $\varkappa=1$; the indicator of $H_t$ kept inside the
   expectation; the count with (D3); $K_{s_0,k}$; Lemma 3.5's exponent.
3. R2: the variational identity with a free intercept; supports within $q$; $S=\emptyset$; `A0t:ridgefit` used with
   its hypotheses; the strict margin that absorbs $o(1)$.
4. R3: $\P(H_t^c)\le6e^{-t}$; the budgets $5e^{-t}$, $10e^{-t}$ of Proposition 2.7 (the bridge uses them).
5. Boundary cases: $s_0=0$ in (i); $p-s_0<j$; $J_n=\emptyset$; $\bar m_n$ at its two ends.
6. P3: the cited inequality in dimension 2, the scaling $n/m\le4$, the leftover terms; P4: $\chi$ depends only on the
   family parameters; exceptional data inside every transferred event; $\chi'\le0$.
7. Anchors used from outside: Lemma B(b) with 640 (Part II Step 4), (D1), (D2), (D4), (D5), (0.1) (B-R2 proof),
   `A4:propCounter` (`B_assumptions.tex` 600).
8. Build: 0 undefined references; page count against this plan.

**Hand-off to the Lean pod** (with the text): old → new step map; the superset lemma in the form Lean should prove
(two calls); which existing Lean lemmas remain valid as stronger statements (`lemSC_tail`, `lemSC_trunc_mgf`,
`lemPR`); the list of "$n\ge n_*$" conditions. Independent of this plan, `LEAN_MAP.md` §4 lists pure Lean
refactors (shared good event −200 to −250; clip lemma −45 to −70).
