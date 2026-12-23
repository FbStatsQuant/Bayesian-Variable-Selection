# Pod 2 (Theorem 1 + Cor 2(i), Theorem 2 + Cor 1, shared core), Phase 1B: reduction plan

Lead theorist (Fable 5.2), 2026-12-09. Charter `../BRIEF.md`, context `CONTEXT.md`. Nothing is edited. Read in full:
§A.1 (`A0*.tex`), §A.2 (`A1_thm1.tex`), §A.3 (`A2_thm2.tex`), the statements (`04_main_results.tex` 23–34, 45–113),
the remarks that quote proof objects (`B2_result_remarks.tex` 8–66, `B_assumptions.tex` 204–282), Phase 1A options
(`short/t1/CPA_PLAN.md` §11, `short/t2/CP_A.md` §6, `PRIORITY2_DOSSIER.md`, both `LATER.md`, `OPEN_DECISIONS.md`),
Pod 1's `PLAN.md`, and this folder's `USAGE_MAP_NOW.md`, `LEAN_MAP.md`, `SCOUT_T1.md`, `SCOUT_T2.md`. Lean was read
for statements and structure only. Every route below was re-derived by hand (§6); `SCOUT_T1`'s medium-size step and
its fixed-$M$ thresholds were corrected (§5). Provenance of each item: end of §2.3.

## 0. Bottom line

- Now: §A.1 16.67 pp, §A.2 10.03 pp, §A.3 10.59 pp, together **37.3 pp** (measured build, 190 pp).
- **Recommended package: about −11 pp (range −9.7 to −12.7), to about 26 pp.** Zero-Lean part −4.2 to −5.6 pp;
  route changes −5.5 to −7.1 pp.
- The unification asked for is real and mostly free: **Lean already proves Theorem 2 on Theorem 1's design event**
  $\mathcal E^+_{\rm des}(q_n(1))$ with $M_E=2\bar\kappa$ (`ThmS/Design.lean`, route deviation R1) and already uses
  Theorem 1's cutoff for $m^\sharp_n$ (`ThmS/FD/Defs.lean`). The paper's separate Part B is the outlier (Z1).
- Route changes: one fixed-design frame for both theorems (one noise event, one evidence lower bound, the window
  $q$ as the only size cutoff). Theorem 1's core becomes three tests of a posterior draw (R1); Theorem 2's core
  loses $m^\sharp_n$, $J^{\rm samp}$, (F$_\lambda$), BM($c$), $E_n$, $\eta_n$, (G3), (G4) (R2, incl. carry-over O3).
- Statements, assumptions, printed constants ($C_q$, $j_0$, $C_*$, $c_0$, $C_{\rm sel}$; $c_H=1/(4C_\star^2)$,
  $C_1=33/C_\star^2$, $M_0$) and every sentence of the frozen remarks stay true as printed (§2.0).
- Lean: zero-Lean items need nothing. R1: Thm 1 net about −1,500 to −3,000 lines after 1,100–2,800 reworked.
  R2: Thm 2 net about −750 to −1,450 after 1,100–2,100 reworked. Fallback if Lean cannot take R1: §3.3.

## 1. Where the length is

Pages from the build and `USAGE_MAP_NOW.md`; ≈ 61 tex lines/page in §A.1–§A.2, ≈ 47 in §A.3 (long lines).

| Block | Lines | Pages | Lean (`LEAN_MAP.md`) |
|---|---:|---:|---|
| **§A.1** setting, notation text, 4 tables (`A0_`, `A0a`, `A0b`) | 266 | 4.13 | definitions only |
| posterior algebra `A2:slab`–`A2:summaries` (`A0t` 1–272) | 272 | 4.3 | Posterior 715, LinAlg 1,874, Prior 449 (shared) |
| chi-square, scalar, $\mathcal E_1$, $\mathcal E_2$ (`A0t` 273–378) | 106 | 1.8 | Probability 1,720, Design/B1, B2 (shared) |
| crosswalks + `lem:B-scale` + `lem:B-hell` (`A0c`) | 155 | 2.45 | Scale 365, Hellinger 449 |
| design: events, window, `lem:B-des` (a)–(g), (P), (P$^+$), (i)–(v) (`A0e`) | 215 | 3.57 | Design/BR 501, LDes 658 |
| crosswalks (`A0i`) | 32 | 0.40 | — |
| **§A.2** conventions | 24 | 0.42 | — |
| fixed-design core: definition, ridge lemma, constants, `lem:B-aux-core` Steps 1–7 | 298 | 4.54 | Dist/LemmaX 6,397 (Moment 1,325; Good 617; Far+FarAux 500; Core 686; Noise 428; CondLaw 329; SizeTail+SizeAux 421) |
| contraction bound `prop:B-contract` + remark | 118 | 1.86 | Dist/Dist1 + 5 helpers 932; ThmD/E2Raw 97 |
| constants, proof Steps 0–5 | 116 | 1.99 | ThmD/Proof 346, Numeric 130 |
| complements, Cor 2(i) | 57 | 1.13 | density forms only |
| **§A.3** opening, roadmaps | 30 | 0.6 | — |
| Part B `A2:design` | 77 | 1.27 | ThmS/Design 221 (already on $\mathcal E^+_{\rm des}$) |
| Part C: setting 46, size tail 50, good event 31, on-good 30, supersets 31, $S$ against $S'$ 35, $n_0$ + proof 38 | 270 | 5.75 | ThmS/FD 4,669 (Size* 874; Good* 519; OnGood 348; Super+SuperExp 625; Under+UnderMass 628; Assembly+Main 659) |
| Part D Steps 1–7, (M) | 82 | 1.85 | ThmS/{Reduce, Integrate, Summaries, Proof} 918 |
| Step 8 complements, list of facts | 41 | 1.1 | none |

The two cores are 10.3 pp. They restate one frame twice (fixed design, contrast coordinates, score ratio, good
event, size tail, crude comparison $S\to S\cup S_0$) and prove the superset step by two different techniques.

## 2. Candidate reductions

### 2.0 What is fixed (checked against the frozen files)

| Fixed | Where | Consequence |
|---|---|---|
| $C_q$, $j_0$, $C_*$, $c_0$, $C_{\rm sel}=4\sqrt{c_0}$; windows $n_{C_qM+1}$, $n_{C_q+1}$ | statements | R2 uses exactly $c_0\ge4C_*$ and $c_0\ge32[k(A+1)+2]$ (§6.4) |
| $c_H=1/(4C_\star^2)$, $C_1=33/C_\star^2$, $C_\star\ge1$, $M_{0\star}\ge16$, labels `A1:eq:consts`, `A1:sec:const` | `B_assumptions` 209–213 quotes them | boxed display kept verbatim; R1 keeps $e^{-t/2}$, $j_t=\lceil32t/\log n\rceil$, 33 |
| "$n_0(M)$ ensures $M\log n\le\sqrt n$ and conditions that depend on the constants only" | `B2` Thm 1 remark 2 | all new thresholds are in the constants only, uniformly in $M_X\log n\le t\le\sqrt n$ (§6.3) |
| $C_E$, $n_E$ depend only on $(s,A,L,c_\psi,\bar\kappa,\varphi,C_\beta)$; $K_\varepsilon=C_E/\varepsilon$ | statement; `B2` Thm 2 remark 1 | kept; (M) kept |
| rate lower bound $1/(1+\sqrt{n+1})$; uniqueness of $s_0$; each clause alone | `B2` remarks | complements kept, shortened |
| `T1s:null` (Cor 3), `lem:B-des` (P$^+$), (i), (ii), (iv), $n_B$ (Cor 3), Pod 1's list | §4 | kept verbatim |

### 2.1 Zero-Lean items

**Z1. One design lemma, one design event.** *Now:* `lem:B-des` states every fact twice (estimates (a)–(g), then
(P), (P$^+$), (i)–(v)); `A2:design` re-proves retention, the Gram identity (B.1), the floor and $n_B$ on its own
event $\mathcal A_n=\mathcal E_1\cap\mathcal E_2(q_n)$, and gets the energy from A7$'$(a) with $M_E=2s^2\bar\kappa/\varphi^2$.
*New:* (1) `lem:B-des` keeps its label, alias, events and (P), (P$^+$), (i)–(v) verbatim; the list (a)–(g) is
dissolved into their proofs; one item is added, the inequality already inside the proof of (e):
$$\text{(vi)}\quad u^\top G_Tu\ \ge\ \tfrac n2(\Theta_Tu)^\top\Gamma_T(\Theta_Tu)\ \ge\ \tfrac n4\lambda_{\min}(\Gamma_T)\lVert u\rVert^2
\qquad(1\le|T|\le q',\ u\in\mathbb R^T,\ \text{on }\mathcal E_{\rm des}(q)).$$
(2) $\mathcal E_0$: `A2:sampvar`'s upper-tail line is stated for one generic variable, so (P$^+$) is three lines.
(3) Theorem 2: $\mathcal A_n:=\mathcal E^+_{\rm des}(q_n(1))$; (o) = (P$^+$), (i) = (i), (E) = (iv) with
$M_E=2\bar\kappa$, (F$_w$) = (iii), (F$_\lambda$) = (vi) with A7$'$(a). Part B keeps only the size check, (vi) of
the old lemma and measurability. The printed bound $5n^Ae^{-c_2n/L^4}$ and $n_{C_q+1}$ are unchanged.
*Statement impact:* none ($C_E$, $n_E$ keep their listed dependence). *Saving:* `A0e` −40 to −55 lines
(0.7–0.9 pp), `A2` −30 to −38 lines (0.65–0.8 pp). *Lean:* Thm 1: 0. Thm 2: 0; the paper moves onto what
`ThmS/Design.lean` (`design_step`, `BR_E`, `gram_floor_one`) and `Design/BR.lean` (`ldes_window`) already prove.
*Risk:* low. Also deletes the unused `lem:B-aux-subg` and the "level $M=1$" paragraph.

**Z2. $m^\sharp_n:=m_n(0)$** (only if R2 is not approved; R2 removes the cutoff). Lean's `msharp := mcut … 0` already
is this. `A2:weights`(d) (statement and proof, 14 lines) becomes two lines: $R_m\le\binom p{s_0}2^{-(m-s_0)}\le n^{-(s_0+2)/2}$
unless $m=K$, and $s_0+m_n(0)\le\lceil C_q\log n\rceil$ by `lem:B-des`(g). −10 lines (0.2 pp). Lean: 0 / 0. Risk: low.

**Z3. The contraction bound merged into the proof of Theorem 1.** *Now:* `prop:B-contract` is stated for general
$(\mathsf B,\mathsf B',c_D)$, any window, designs that lose columns (two support sizes, strata of retained sets, the
event $G_t$), then instantiated once. *New:* the proof conditions directly on $\mathcal E^+=\mathcal E^+_{\rm des}(q_n(M))$:
there every column is retained, $s_0^{\rm ret}=s_0$, $(X,\theta^*)$ is continuous in $X^{\mathrm r}$ on an open set,
and $\mathcal E^+\subseteq G_t$. Kept in full: the pointwise bound
$d_H^2\le(v-1)^2+\bar\varepsilon^2/2+\lVert X_S\theta_S-\mu\rVert^2/(2n)$ (`lem:B-hell`, $\mathcal E_2$), Fubini over
design then noise, `T1s:null`, the failure convention. Removed: the proposition's statement, its setting, the
remark `T1s:rem-sm`, the duplicated conventions, one of the three layers of constants ($c_{\rm ct},\dots$).
*Statement impact:* none. *Saving:* −75 to −100 lines (1.25–1.65 pp). *Lean:* Thm 1: 0 (`Dist/Dist1.lean`
`dist1_good` is stated for an arbitrary design set $G$; the paper becomes its instance $G=\mathcal E^+$). Thm 2: 0.
*Risk:* low; one long proof must stay readable (five steps).

**Z4. Theorem 1 tidy.** Constants in one layer with the boxed display verbatim; Steps 3–5 say once that a lost
column is a design failure; complements kept (each clause alone 3 lines; uniqueness 10; almost-sure form 4);
Cor 2(i) as is. −20 to −30 lines (0.35–0.5 pp). Lean 0 / 0. Risk: none.

**Z5. Theorem 2 tidy.** One roadmap instead of three plus an assumption index (−12); Steps 4–6 use (M) once (−8);
Step 8: the rate lower bound stays (remark 4), "in-probability form" and "constants in Cor 1" become one sentence
each (−5), the rule "$\mathrm{PIP}_j>q$" (no statement or remark claims it) and the list of elementary facts go,
except the sentence that Laurent–Massart is the only cited result (−12). −35 to −50 `A2` lines (0.75–1.05 pp).
Lean 0 / 0. Risk: none; the two deletions are listed in §5 for the manager.

**Z6. §A.1 housekeeping.** Delete the unused crosswalk `lem:B-aux-mix`; state the proof domain and the threshold
convention once (now in `A0a` 57–68, `A0b` 147–156 and `A1` 18–20); notation tables 3–4 follow their own rule
(no single-proof symbols: $c_{\rm ct},\dots$, $C_\star,\dots$, $C_X,\dots$, $\mathsf M^{(c)}_T$, $\mathsf f$). −25 to −40
lines (0.45–0.7 pp). Lean 0 / 0. Risk: none.

### 2.2 Route changes

**R0. One fixed-design frame (new §A.1.6, about 55 lines, +0.85 to 1.0 pp; replaces twice that in §A.2–§A.3).**
Fixed design $(X,\theta^*)$, $S_0$, $s_0\le K$, $\mu=X\theta^*$; contrast coordinates, $y=\mu+e$, $e\sim N_N(0,I)$,
$N=n-1$, $b=b_0\lVert y\rVert^2/N$, $\nu=a_0+n/2$, $h_0=a_0+\frac12$, $\ell(S)=w(|S|)D_S^{-1/2}(2b+Q_S)^{-\nu}$.
Conditions: (E; $\mathsf B$) $\lVert\mu\rVert^2\le n\mathsf B$; (F; $g_0,q$) $\lambda_{\min}(G_T)\ge g_0$ for $1\le|T|\le\min(q,p)$.
- **F1 (deterministic).** $\ell(S)/\ell(S\cup S_0)\le(2p)^{s_0}(n+1)^{s_0/2}$. For $D\supseteq S_0$, $|D|\le q$:
  $\lVert(I-P_D)e\rVert^2\le Q_D\le\lVert(I-P_D)e\rVert^2+h$, $h:=(1+1/g_0)\lVert y\rVert^2/(n+1)$ (`A2:smoother`(b),
  `A0t:ridgefit`). For every $S$: $Q_S\ge\lVert(I-P_S)y\rVert^2$. $\lVert\theta^*\rVert^2\le n\mathsf B/g_0$.
- **F2 (noise event $H_x$).** $\big|\lVert e\rVert^2-N\big|\le2\sqrt{Nx}+2x$ and $\lVert P_Te\rVert^2\le(3A+5)|T|\log n+3x$
  for all $1\le|T|\le\min(p,q+s_0)$. $P_e(H_x^c)\le3e^{-x}$ (`A2:chisq`(a), $p^d$ sets). No design property is
  used. On $H_x$ (with $x\le2\sqrt n$, $q\le C_wx$, $n$ large in the constants): $b_-\le b\le b_+$, $b_-=b_0/2$,
  $b_+=3b_0(\mathsf B+1)$.
- **F3 (evidence lower bound and testing inequality).** With `A0t:mix`'s density $\mathsf m_c(S;\cdot)$ and
  $\mathsf f=N_N(\mu,I)$: $\mathsf m_{b_+}(S_0;y)/\mathsf f(y)\ge c_{\rm den}D_{S_0}^{-1/2}n^{-1/2}$ **for every $y$**.
  Hence, for a data event $G\subseteq\{b_-\le b\le b_+\}$ and a set $U$ of draws that does not depend on $y$,
  $$E_e\big[\mathbf 1_G\,\Pi(U)\big]\ \le\ \mathsf D_n\sum_{S\in\Omega}w(|S|)\int\mathbf 1_U(S,\theta,v)\,Q_{S,\theta,v}(G)\,K_{b_-,S}(d\theta,dv),
  \qquad\mathsf D_n:=C_{\rm den}\sqrt n\,(n+1)^{s_0/2}/w(s_0),$$
  where $K_{b',S}$ is the prior $v\sim\mathrm{IG}(h_0,b')$, $\theta\mid v\sim N(0,nv(G_S+I)^{-1})$ and
  $Q_{S,\theta,v}=N_N(X_S\theta,vI)$. For model sets, $Q\le1$ gives $E_e[\mathbf 1_G\pi(\mathcal E)]\le\mathsf D_n\sum_{S\in\mathcal E}w(|S|)$.
Removed by R0: Theorem 1's "Fixed designs" paragraph, Notation and Step 3; Theorem 2's contrast paragraph, (C.1)–(C.4),
`A2:sizetail` (2.0 pp), the Chebyshev scale event, the Laplace window. *Statement impact:* none. *Lean:* in R1, R2.

**R1. Theorem 1: `lem:B-aux-core` proved by three tests; same conclusion.** *Now (4.5 pp):* (E), (C), (ND on
average), cutoff $m_n(t)$, ridge matrices $\mathsf M^{(1/2)},\mathsf M^{(2)}$, noise event (G1)–(G3), four model
classes, a fractional moment $\mathsf c_A$ with Jensen, signal comparison, conditional laws of $(\theta,v)$, constants
$C_{X,1},\dots,C_{X,8}$. *New:* hypotheses (E; $\mathsf B$), (F; $g_0,q$) with $q\le C_wt$ and ($q=p$ or $2^{-q}\le e^{-8t}$);
conclusion as now, $P_e[\Pi(\mathcal U_t)>e^{-t/2}]\le2e^{-t/2}$ for $M_X\log n\le t\le\sqrt n$, $n\ge n_X$. Proof:
$G:=H_{2t}$, $u:=\sqrt{t/n}$, F3 with $U=\mathcal U_t$, and for a draw $(S,\theta,v)$, $k=|S|$, $T=S\cup S_0$:
- (a) $k>q$: prior mass, $\sum_{k>q}\binom pkw(k)\le2^{-q}\le e^{-8t}$;
- (b) $k\le q$, $|v-1|>50u$: under $Q$, $\lVert(I-P_T)y\rVert^2=v\chi^2_d$; on $G$ it lies in $d(1\pm10u)$: $Q(G)\le e^{-8t}$;
- (c) $s_0+j_t<k\le q$, $\frac12\le v\le2$: integrate $\theta$ out; $P_Sy$ is Gaussian on $\operatorname{col}X_S$ with
  covariance $\succeq\frac12c_Dn$ (floor on $S$), and $G$ puts it in a ball of radius$^2$ $\le C k\log n$:
  $\int Q(G)\,dK\le(C_m\log n/n)^{k/2}\le n^{-k/4}\le e^{-8t}$;
- (d) $k\le s_0+j_t$, $v\le2$, $\lVert X_S\theta-\mu\rVert^2>C_Xt$: the unit direction of $X_S\theta-\mu$ lies in
  $\operatorname{col}X_T$; a $N(\lVert z\rVert,v)$ variable is below $\sqrt{Ht}$ with probability $\le e^{-8t}$.
With $\sum_Sw(|S|)\le2$: $E_e[\mathbf 1_G\Pi(\mathcal U_t)]\le7\mathsf D_ne^{-8t}\le7e^{-7t}$, then Markov. In the
theorem, $q=q_n(M)$, $t=M\log n/C_\star^2$: $2^{-q}\le e^{-C_q\log2\cdot t}\le e^{-8t}$, and the supports of the
Hellinger step satisfy $2s+33t/\log n\le q_n(M)$ directly. $m_n(t)$, (ND), (W), (C), (G3), the conditional laws
and `lem:B-aux-ridge` are not used. *Statement impact:* none; $C_\star^2:=C_X^2+C_X/2+1$ with $C_X:=\max\{50,(\sqrt H+\sqrt{32})^2\}$,
$H=35(3A+5)+6$ (values of $c_H,M_0,C_1$ change, forms do not). *Saving:* core 298 → about 80 lines, −200 to −230
lines (3.3–3.8 pp). *Lean, Thm 1:* bypassed `Dist/LemmaX/{Moment 1,325, Good 617, Far 218, FarAux 282, CondLaw 329,
SizeTail 234, SizeAux 187}` and parts of `Core`, `Noise`, `Constants`; hypotheses of `lemmaX` and `dist1_good`
change (`NDAvg` at `mcut` → `FW` at the window; `FW_of_Edes` exists); new: restricted numerator with an event
(extends `P1.thmTa`, `P1.lemNum`; `postProb` is Bayes' formula by definition), Gamma bound, chi-square test,
Gaussian ball bound, mean test: 1,000–2,500 lines reworked plus 120–300 of assembly; net −1,500 to −3,000.
*Lean, Thm 2:* 0 beyond R2 (shares F2, F3). *Risk:* medium on paper (a new core, hand-checked in §6.1–6.3), high
Lean effort.

**R2. Theorem 2: Part C on the frame (window split, power one at the weak floor, population signal; O3).**
*Now (5.75 pp):* class with (F$_\lambda$), (F$_w$ up to $m^\sharp_n$), BM($c$), $J^{\rm samp}$; size tail by a Laplace
window; good event (G1)–(G4); $\eta_n$, $E_n$, $\upsilon_n$, $\epsilon_n$; $\Upsilon_n$; two assemblies. *New:* class
(E; $M$), (F; $g_0,q$), and for a set $J^\circ\subseteq S_0$
$$\text{(SIG)}\qquad\lVert(I-P_S)\mu\rVert^2\ge4c\log n\quad\text{for every }S\not\supseteq J^\circ\text{ with }|S\setminus S_0|\le j_0,\ |S\cup S_0|\le q .$$
Part B proves (SIG) for $J^\circ=J_n$ on the design event, $c=C_\beta^2/16$: by (vi) of Z1 in its first form and
A7$'$(a), $\lVert(I-P_S)\mu\rVert^2\ge\frac n2\varphi^2b_j^2\ge\frac{C_\beta^2}2\log(p\sqrt n)\ge4c\log n$ (the
sample-variance factors cancel: the $j$-th entry of $\Theta_Tu$ is $\beta^*_j\operatorname{sd}(x_j)$). Part C on $H:=H_{\log n}$:
- sizes: $\mathcal L:=\{S\in\Omega:|S\cup S_0|>q\}$, $E_e[\mathbf 1_H\pi(\mathcal L)]\le\mathsf D_n2^{s_0-q}\le Cn^{-7}$ (F3);
  no $m^\sharp_n$, no Laplace window, no event $\{E'\le2N\}$;
- supersets $D=S_0\cup J$, $|D|\le q$, $|J|=j$: $\ell(D)/\ell(S_0)\le\frac{w(s_0+j)}{w(s_0)}[c_D(n+1)]^{-j/2}\exp\{\frac{\upsilon_n}2(\chi^2_J+h)\}$,
  $\chi^2_J\sim\chi^2_j$ exactly, $\chi^2_J\le\mathsf B_Aj\log n$ on $H$; `A2:chisq`(b) at dimension $j$:
  $E_e[\mathbf 1_H\sum_{j>a}\Xi_j]\le C K_{s_0,a}(c_qr_n)^{a+1}$ for $a=0$ and $a=j_0$;
- underfitting, $D=S\cup S_0$, $|J'(S)|\le j_0$, $S\not\supseteq J^\circ$: $2b+Q_S\ge a_D+V_S$, $2b+Q_D\le a_D+h$,
  $N_S\le\lVert P_De\rVert^2\le4C_*\log n<c\log n$, so $V_S\ge c\log n$ and $\ell(S)/\ell(D)\le Cn^{-2}$;
- one assembly for both losses (the superset term is added for $J^\circ=S_0$).
Removed: `A2:weights`(d), (F$_\lambda$), BM($c$), $J^{\rm samp}$, $\varphi_0$, $\theta^{*2}_j\ge b_j^2/2$, (G3), (G4),
`A2:ongood`(c),(d), $\eta_n$, $E_n$, six of the eleven conditions of $n_0$, the inequality $J_n\subseteq J^{\rm samp}$
(now $Z^{(a)}_n=Z^{\rm(iv)}$). *Statement impact:* none: $c>c_0\ge4C_*$ pays the noise, $c>c_0\ge32[k(A+1)+2]$ the
prior and determinant (§6.4); the factor 4 that ST-1 would publish is spent inside the proof. *Saving:* Part C 270 →
about 100–115 lines, Part B/D −8 to −12 more: −135 to −165 `A2` lines (2.9–3.6 pp). *Lean, Thm 2:* `ThmS/FD/{Defs
(FDClass, Jsamp, BM, Ziv), SizeScale 178, SizeDen 344, SizeTail 352, GoodDefs, GoodG12, GoodG34 195, OnGood 348,
Super 377, SuperExp 248, Under 396, UnderMass 232, Assembly 286, Threshold 294, Main 373}`, `ThmS/{Design 221,
Integrate 355}`; `FDConclusion` (internal) changes; 1,100–2,100 reworked, net −750 to −1,450. *Lean, Thm 1:* 0.
*Risk:* low on the mathematics, medium on the interface. Sub-choice: keeping (G4) costs +6 lines and keeps `GoodG34`.

**R3. §A.1 after R1 + R2.** `lem:B-des`: (f)'s (ND) part, (g), and in (v) the clauses (ND), (W) go ((v) = (DG));
`def:B-fd`'s (C), (ND), $m_n(t)$ and `lem:B-aux-ridge` go; `A2:weights`(d) goes; table rows follow. −25 to −35
lines (0.4–0.55 pp). *Lean:* `Design/B2.lean` `NDAvg`, `ND`, `ND_of_Edes`, `W_of_Edes`, `mcut`, `window_arith`,
`window_min_le` (≈ 250 lines) and the general-$c$ ridge lemmas of `LinAlg/SpectralCore` leave both mains' proofs;
whether they can be deleted depends on Cor 2G's closure (Lean pod). *Risk:* coordination only (§4).

### 2.3 Totals

| | Paper | Thm 1 Lean (net / reworked) | Thm 2 Lean (net / reworked) |
|---|---|---|---|
| Z1, Z3–Z6 (Z2 if no R2) | −4.2 to −5.6 pp | 0 / 0 | 0 / 0 |
| R0 + R1 + R3 (Thm 1 side) | −2.6 to −3.2 pp | −1,500 to −3,000 / 1,100–2,800 | 0 / 0 |
| R2 (+ R3, Thm 2 side) | −2.9 to −3.9 pp | 0 / 0 | −750 to −1,450 / 1,100–2,100 |
| **Package** | **−9.7 to −12.7 pp (37.3 → about 26)** | | |

Expected lengths: §A.1 about 15.4–16.1 pp (it gains the frame), §A.2 about 4.1–5.1 pp, §A.3 about 5.1–6.3 pp.
All figures are estimates from block counts (±20% paper, ±40% Lean); nothing is drafted and no Lean was built.

**Provenance (credit).** `SCOUT_T1.md` (Astra): §1 → Z3; §2 → F3 and R1 (the testing route is the scout's; the ball
bound, the one-sided chi-square test and the uniformity in $t$ are the lead's corrections); §3 → Z1; §4 → O-1;
§5 → F3's denominator and the one-variable form of $\mathcal E_0$; §6 → fallback 3.3; §7 → rejected; §8 → Z1, Z6.
`SCOUT_T2.md` (Astra): §1 → Z1; §2 → R2 signal and fit (Pod 1's R2 in Gaussian form); §3 → R2 sizes (window
split); §4 → F2 and R2 supersets; §5–6 → R2 assembly and Z5. Phase 1A: RC-1 (Gamma bound, F2 of T2's dossier),
RC-11, RC-2, T1-R6, T1-O4. Found by the lead: the alignment of Z1 and Z2 with what Lean already proves; the
constraints of §2.0 from the frozen remarks; Z3 as an instance of `dist1_good`; §4.

## 3. Order of landing

### 3.1 Commit 1, zero Lean
Z1, Z3, Z4, Z5, Z6 (and Z2 only if R2 is refused). No statement of a Lean-proved lemma becomes stronger than what
Lean proves; the paper becomes an instance (Z3) or moves onto Lean's own route (Z1, Z2).

### 3.2 Commit 2, route changes
R0 → R1 and R2 (independent of each other once R0 is written) → R3. R2 alone is worth taking if R1 is refused: it
needs F1–F3 of R0, which then live in §A.3.

### 3.3 Fallbacks
- **Thm 1 without R1** (Lean cannot rebuild the core): keep the core's route and take only the ordinary-projection
  simplification (old O4/O6; `SCOUT_T1.md` §6): $Q_{S_0}\le\lVert e\rVert^2+\rho$, $Q_T\ge\lVert e\rVert^2-\lVert P_Te\rVert^2$,
  no ridge pair, no (G3). −45 to −75 lines (0.75–1.2 pp); Lean 250–800 lines rewritten in `Moment`, `Noise`,
  `Far`, `Good`.
- **Thm 2 without R2:** Z1 + Z2 + Z5 only.

## 4. Shared items: every change, its consumers, the redirect

Consumers from `USAGE_MAP_NOW.md` and `grep` on `Manuscript/jrssb_draft` (main and Pod 1's tip 13860565).

| Item | Change | Consumers outside §A.2–§A.3 | Redirect / condition |
|---|---|---|---|
| `lem:B-aux-subg` (`A0e` 27–31) | removed (Z1) | none | — |
| `lem:B-aux-mix` (`A0i` 30–32) | removed (Z6) | none (`A0i` 7 names the range) | shorten the range sentence |
| `lem:B-des` estimates (a)–(g) as items | dissolved into the proofs of (P), (P$^+$), (i)–(v) (Z1) | `A0b` 87 cites (f) | → (v); (g) stays as a sentence until R3 |
| `lem:B-des` (vi) | **added** (Z1) | — | Cor 3 `A5` 534–538 could cite it later (LATER) |
| `lem:B-des` (v) | restated as (DG) only (R3) | **Pod 1** `A4` part 1, 181–187 cites (v) for (DG) only | **coordinated option**: tell Pod 1; no edit needed in `A4` |
| `lem:B-des` events, (P), (P$^+$), (i)–(iv), $n_B$, $g_0$, $M_E$, $M_C$, $c_D$ | verbatim | Pod 1 (events, (i), (iii), (iv)); Cor 3 `A5` 517–521 ((P$^+$), (i), (ii), (iv), $n_B$) | none |
| `lem:B-window` | statement kept, proof 8 → 3 lines | none | — |
| `A2:sampvar` | statement verbatim; one sentence added (the upper tail for one generic variable) | none as stated | — |
| `A2:weights`(d) | removed (R2; or reduced by Z2) | none (Pod 1 cites (a), (c)) | (a)–(c) verbatim |
| `A0t:mix`, `A0t:det`, `A0t:condlaw`, `A0t:ridgefit` | verbatim | Pod 1, Cor 3 through crosswalks | none (R1 stops using `A0t:condlaw`; it stays) |
| `def:B-fd`, `eq:B-mnt` (`A1`) | (C), (ND), $m_n(t)$ removed (R1, R3) | `A0b` rows only | rows deleted |
| `lem:B-aux-ridge` (`A1` 67–87) | removed (R1) | **main's** `A4` part 1 @20, 82 ((b), $c=1$), 91 ((a), $c=1$); Pod 1's tip: none | remove only after Pod 1's citation pass lands; otherwise redirect in `A4`: (a) → `A2:slab` (minimum formula), (b) → `A2:smoother`(b),(d) |
| `prop:B-contract`, `eq:B-contract`, `T1s:rem-sm` (`A1`) | merged into the proof (Z3) | `A0b` rows only | rows deleted |
| `T1s:null` | kept on the same display | Cor 3 `A5` 530 | none |
| `A1:eq:consts`, `A1:sec:const` | label and boxed display verbatim | `B_assumptions` 209–210 | none |
| `A2:design`, `A2:FD`, `A2:sizetail`, … | internal to §A.3 | none | — |
| crosswalks `lem:B-post`, `lem:B-score`, `lem:B-aux-det`, `lem:B-aux-chi` | kept | Thm 3, Cor 2G, Cor 3, `B_assumptions` (frozen) | — |
| crosswalks `lem:B-aux-prior`, `lem:B-aux-tail` | kept now | main's `A4` only; Pod 1's tip: none | delete after Pod 1 lands |
| new §A.1.6 (frame, F1–F3) | added (R0) | — | Cor 2G cannot cite it (its residual is not Gaussian) |

Pod 1's as-stated list (`A2:slab`, `A2:closedform`, `A2:smoother`(a)–(e), `A0t:condlaw`, `A0t:ridgefit`,
`A2:weights`(a),(c), `A0t:weights`, `A2:summaries`, `A2:chisq`, `A2:scalar`(iv), `lem:B-scale`, `lem:B-hell`(a),
`lem:B-des` events and (i)–(iv)) survives verbatim. The single flagged item is (v). Theorems 3, 4, 5 cite no
§A.1 result that changes (Thm 3: `lem:B-post`, `app:thm1`; Thm 4, 5: nothing).

## 5. Options (not done) and what was rejected

**Options for the Theory manager.**
- **O-1. Cite Oliveira (lower tail of sample covariance, Thm 3.1) for `A2:isometry`** in place of the net proof:
  −23 to −30 lines (0.4–0.5 pp), same $c_2$, same statement, Lean keeps its proof (`SCOUT_T1.md` §4 gives the
  arithmetic). It adds a second outside citation and needs the source read by a reviewer. Not in the package.
- **O-2. ST-1, $C_{\rm sel}=2\sqrt{c_0}$.** R2 proves $\lVert(I-P_S)\mu\rVert^2\ge4c\log n$ and uses the factor 4 to drop
  (G4). Publishing it is a statement change in Theorem 2, Cor 1, Cor 2(ii), Cor 2G. Not done.
- **O-3. Complements.** "$\mathrm{PIP}_j>q$" and the list of elementary facts (Z5) are in no statement or remark; if
  the manager wants them kept, Z5 loses 0.3 pp. The almost-sure form (note 8 of the signed `THM1.md`) is kept.
- **O-4. Placement.** The proofs of remark claims (uniqueness of $s_0$, rate lower bound) could move next to the
  remarks in Appendix B (−0.7 pp here, 0 in the paper); Appendix B is frozen.
- **O-5. `lem:B-hell`(b) for an arbitrary residual vector** (Pod 1's O4): one word in a shared statement; Pod 1 saves 3 lines.

**Considered and rejected.**
- *Scout T1's medium-size step as written* (coordinatewise intervals, thresholds at fixed $M$): it would make
  $n_0(M)$ depend on $M$ beyond $M\log n\le\sqrt n$, against the frozen remark. Replaced by the ball bound of §6.3,
  which is uniform in $t\le\sqrt n$.
- *The testing inequality for Theorem 2's supersets:* $\mathsf D_n$ carries $\sqrt n$, so at $j=1$ it gives
  $\sqrt{\log n}$, not $r_n$. Theorem 2 keeps the direct first moment.
- *An untruncated chi-square moment at power one* (RC-8): it diverges; the truncation at dimension $j$ stays.
- *ST-2* (Theorem 1's size clause inside Theorem 2): needs A4–A5 beyond $n_{C_q+1}$. R2's window split does the job.
- *A two-sided design event or Cor 2G's Lemma E3 as the single design lemma* (O2, RC-6, P2-G): 10–20 lines, a new
  Lean module, and Lean's design lemmas are already shared.
- *RC-5* (one loss in FD): subsumed by R2's one assembly. *RC-7, RC-10:* closed by HQ.
- *Deleting the remaining crosswalks:* `B_assumptions.tex` (frozen) cites two of them.
- *Changing $j_t$, 33 or $e^{-t/2}$ in Theorem 1:* `B_assumptions` prints $C_1=132c_H$, $C_1M\ge528$, $c_HM\ge4$.

## 6. Hand-checked computations

**6.1 Evidence lower bound (F3).** `A2:slab` at $\theta^*_{S_0}$: $Q_{S_0}\le\lVert e\rVert^2+\rho$, $\rho:=(\lVert\mu\rVert^2+\lVert\theta^*\rVert^2)/n\le\mathsf B(1+1/g_0)$
($s_0=0$: $\rho=0$). With $x:=b_++(\lVert e\rVert^2+\rho)/2$ and `A0t:mix`,
$$\frac{\mathsf m_{b_+}(S_0;y)}{\mathsf f(y)}\ \ge\ \frac{b_+^{h_0}e^{-b_+-\rho/2}}{\Gamma(h_0)}\,D_{S_0}^{-1/2}\,\Gamma(\nu)x^{-\nu}e^{x}
\ \ge\ \frac{b_+^{h_0}e^{-b_+-\rho/2-1/2}}{\Gamma(h_0)}\,D_{S_0}^{-1/2}\,\nu^{-1/2},$$
because $x^\nu e^{-x}\le\nu^\nu e^{-\nu}$ and $\Gamma(\nu)\ge e^{-1/2}\nu^{\nu-1/2}e^{-\nu}$: for $g(z)=\nu\log z-z$,
$g'(\nu)=0$ and $g''\ge-1/\nu$ on $z\ge\nu$, so $\Gamma(\nu+1)\ge\int_\nu^{\nu+\sqrt\nu}e^{g}\ge\sqrt\nu\,e^{-1/2}\nu^\nu e^{-\nu}$.
Checked against $\mathsf C_n(c)$ of `A0t:mix`: the factors $(2\pi)^{N/2}$ and $2^\nu$ cancel. No event is needed
(the present proof needs $\{E'\le2N\}$ and a Taylor step; Theorem 1's present Gamma line loses a factor $\sqrt n$).

**6.2 Testing inequality (F3).** In contrast coordinates the posterior of $(S,\theta,v)$ on the response scale is
$w(|S|)\,N_N(y;X_S\theta,vI)\,K_{b,S}(d\theta,dv)$ normalised, $b=b_0\lVert y\rVert^2/N$ (the direction $\mathbf 1$ turns
$\mathrm{IG}(a_0,\cdot)$ into $\mathrm{IG}(a_0+\frac12,\cdot)$; completing the square returns `A0t:condlaw`(b) and
`A2:closedform`). For $b\in[b_-,b_+]$: $K_{b,S}\le\kappa K_{b_-,S}$ and $\mathsf m_b(S_0;\cdot)\ge\kappa^{-1}\mathsf m_{b_+}(S_0;\cdot)$,
$\kappa=(b_+/b_-)^{h_0}$ (ratio of IG densities). So on $G$,
$\Pi(U)\le\kappa^2\sum_Sw\int_U N_N(y;X_S\theta,vI)\,dK_{b_-,S}\big/\{w(s_0)\mathsf m_{b_+}(S_0;y)\}$; divide by $\mathsf f$,
use 6.1 and $D_{S_0}\le(n+1)^{s_0}$, integrate in $e$ (Tonelli; $U$ and $K_{b_-,S}$ do not depend on $y$):
$E_e[\mathbf 1_GN_N(y;X_S\theta,vI)/\mathsf f(y)]=Q_{S,\theta,v}(G)$. $\mathsf D_n\le2C_{\rm den}\sqrt n(2p)^{s_0}(n+1)^{s_0/2}\le e^t$
for $t\ge M_X\log n$ with $M_X\ge2[(A+2)\bar s+\frac12]$ and $t\ge2\log(2^{\bar s+1}C_{\rm den})$.

**6.3 The tests of R1, uniformly in $M_X\log n\le t\le\sqrt n$.** $G=H_{2t}$: $P_e(G^c)\le3e^{-2t}$; for
$|T|=d\le q+\bar s\le C_wt+\bar s$: $\lVert P_Te\rVert^2\le(3A+5)d\log n+6t$. Put $W_T:=\lVert(I-P_T)e\rVert^2$,
$d_T:=N-\operatorname{rank}P_T\ge n/2$. On $G$: $|W_T-d_T|\le2\sqrt{2nt}+C'_wt\log n$, so
$|W_T/d_T-1|\le u(4\sqrt2+2C'_wn^{-1/4}\log n)\le10u$ once $2C'_wn^{-1/4}\log n\le4$ (constants only, since
$\sqrt{t/n}\le n^{-1/4}$). Scale: $\lVert y\rVert^2\ge W_{S_0}\ge N/2$ and $\lVert y\rVert^2\le2n\mathsf B+2\lVert e\rVert^2\le3(\mathsf B+1)N$.
- (b) Under $Q_{S,\theta,v}$, $\lVert(I-P_T)y\rVert^2=v\chi^2_{d_T}$; on $G$ it equals $W_T$ ($\mu\in\operatorname{col}X_T$).
  If $v>1+50u$: $\chi^2_d\le d(1+10u)/(1+50u)\le d(1-20u)$, and $2\sqrt{dx}\le20ud$ at $x=8t$ because $100u^2d\ge50t$:
  probability $\le e^{-8t}$. If $v<1-50u$: $\chi^2_d\ge d(1+40u)$, and $2\sqrt{8td}+16t\le8ud+32u^2d\le40ud$:
  probability $\le e^{-8t}$ (`A2:chisq`(a); needs $50u\le\frac12$, i.e. $n\ge10^8$).
- (c) At fixed $v\in[\frac12,2]$ the $\theta$-mixture of $Q_{S,\theta,v}$ is $N_N(0,v(I-\mathsf M_S)^{-1})$ (`A0t:det`(a));
  on $\operatorname{col}X_S$ (dimension $k$ by the floor) its eigenvalues are $v\{1+n\lambda_i/(1+\lambda_i)\}\ge\frac12c_Dn$.
  $G\subseteq\{\lVert P_S(y-\mu)\rVert\le R\}$, $R^2\le(3A+5)(k+\bar s)\log n+6t\le C''k\log n$ because $k>32t/\log n$.
  Density bound times the volume of a ball: $\le(R^2/(c_Dn))^{k/2}/\Gamma(\frac k2+1)\le(2eR^2/(kc_Dn))^{k/2}
  \le(C_m\log n/n)^{k/2}\le n^{-k/4}<e^{-8t}$ once $C_m\log n\le\sqrt n$. (This is `A2:chisq`(b)'s computation.)
- (d) $|T|\log n\le(2\bar s+1)\log n+32t\le35t$, so on $G$ $\lVert P_Te\rVert^2\le Ht$. For $z=X_S\theta-\mu$,
  $\lVert z\rVert>(\sqrt H+\sqrt{32})\sqrt t$: $\langle z/\lVert z\rVert,y-\mu\rangle\sim N(\lVert z\rVert,v)$ under $Q$ and is
  $\le\sqrt{Ht}$ on $G$: probability $\le e^{-32t/(2v)}\le e^{-8t}$.
- Sum: $E_e[\mathbf 1_G\Pi(\mathcal U_t)]\le\mathsf D_n(e^{-8t}+2\cdot3e^{-8t})\le7e^{-7t}$;
  $P_e[\Pi(\mathcal U_t)>e^{-t/2}]\le3e^{-2t}+7e^{-6.5t}\le2e^{-t/2}$ ($t\ge16$). The statement of `lem:B-aux-core`,
  $c_\star=\frac12$, $C'_\star=33$ and the arithmetic `A1:eq:arith` are unchanged.
- Theorem level: $q=q_n(M)\le C_qC_\star^2t+1=:C_wt$ ($C_X$ does not depend on $C_w$: no circularity);
  $2^{-q}\le e^{-(2s(A+2)+8)t}$ if $q<p$; Hellinger supports $2s+33M/C_\star^2\le C_qM\le q_n(M)$ or $q_n(M)=p$.

**6.4 Underfitting in R2.** $S\not\supseteq J_n$, $j\in J_n\setminus S$, $D=S\cup S_0$, $|J'(S)|\le j_0$, $|D|\le q$.
*Signal.* $\lVert(I-P_S)\mu\rVert^2=\min_\gamma\lVert X_Du\rVert^2$ over $u$ with $u_{S_0\setminus S}=\theta^*_{S_0\setminus S}$;
by (vi), $\lVert X_Du\rVert^2\ge\frac n2\tilde u^\top\Gamma_D\tilde u\ge\frac n2\varphi^2\tilde u_j^2$ with
$\tilde u_j=\theta^*_j\operatorname{sd}(x_j)/\hat s_j=\beta^*_j\operatorname{sd}(x_j)$, so $\ge\frac n2\varphi^2b_j^2\ge\frac{C_\beta^2}2\log(p\sqrt n)\ge4c\log n$.
*Noise.* $N_S\le\lVert P_De\rVert^2\le[(3A+5)(k+j_0)+3]\log n\le4C_*(k,A)\log n<c\log n$: indeed
$3Ak+5j_0\le6Aj_0\le15k+9Aj_0+12\log(j_0+1)+9$ as $j_0\ge3k+1$, $A\ge1$. So $\sqrt{V_S}\ge2\sqrt{c\log n}-\sqrt{c\log n}$.
*Fit.* With $a_D=2b+\lVert(I-P_D)e\rVert^2\in[N/2,2n]$ (F1, F2):
$\big(\frac{2b+Q_D}{2b+Q_S}\big)^\nu\le\big(1+\frac h{a_D}\big)^\nu\big(1+\frac{c\log n}{2n}\big)^{-\nu}\le e^{3h}n^{-c/8}$
($\nu/a_D\le3$; $\log(1+x)\ge x/2$ on $[0,1]$; $\nu\ge n/2$). *Total.* $\ell(S)/\ell(D)\le(2p)^k(n+1)^{k/2}e^{3h}n^{-c/8}
\le e^{3h}n^{k(A+1)-4[k(A+1)+2]}\le e^{3h}n^{-2}$, using $c>c_0\ge32[k(A+1)+2]$. Both branches of $c_0$ are used.

**6.5 Supersets in R2.** $Q_{S_0}-Q_D\le\chi^2_J+h$ (F1; $(P_D-P_{S_0})\mu=0$), $2b+Q_D\ge N(1-\delta_n)$ on $H$,
$\delta_n=O(\sqrt{\log n/N}+(\log n)^2/N)$ deterministic, so the ratio is at most
$\frac{w(s_0+j)}{w(s_0)}[c_D(n+1)]^{-j/2}e^{h}\exp\{\frac{\upsilon_n}2\chi^2_J\}$, $\upsilon_n=(n+2a_0)/\{(n-1)(1-\delta_n)\}$.
On $H$: $\chi^2_J\le\lVert P_De\rVert^2\le\mathsf B_Aj\log n=:\tau_j$, $\mathsf B_A=(3A+5)(s+1)+3$; then
$e^{(\upsilon_n-1)\tau_j/2}=e^{j\epsilon_n}$, $\epsilon_n\to0$; $E[e^{\chi^2_j/2}\mathbf 1\{\chi^2_j\le\tau_j\}]\le(e\mathsf B_A\log n)^{j/2}$;
`A2:weights`(c). Per size: $2e^h(j+1)^{s_0}q_n^j$, $q_n\le c_qr_n$. The exponent check
$\frac{j_0+1}2\ge s_0(A+\frac12)+1$ for the tail beyond $j_0$ is the present (C.7).

**6.6 Sizes in R2.** $\sum_{S\in\mathcal L}w(|S|)\le\sum_{k>q-s_0}\binom pkw(k)\le2^{s_0-q}$ (`A0t:weights`(a)); if
$q<p$, $2^{-q}\le n^{-C_q\log2}=n^{-(2s(A+2)+8)}$; $\mathsf D_n\le Cn^{1/2+(A+1)s}$: product $\le Cn^{-7}$.

**6.7 Design (Z1).** (vi) is `eq:B-aux-centred` before its last two steps. $\mathcal E_0$: for $\xi_i$ i.i.d.,
$E\xi^2=1$, $L$-sub-Gaussian, $P(n^{-1}\sum\xi_i^2\ge\frac43)\le e^{-n/(576L^4)}$ is the line already in `A2:sampvar`,
and $\frac43n\le2(n-1)$. Energy in Theorem 2: $\lVert\mu\rVert^2\le2\bar\kappa(n-1)$ on $\mathcal E_0$ (unit noise, A6).

## 7. Risks; what was not verified

1. R1 replaces Theorem 1's most-checked block by a new argument. Mitigation: line check by a non-author Astra on
   §6.1–6.3 (domain of each tail bound, the uniformity in $t$, $s_0=0$, $q=p$, $K$ binding), then Lean.
2. Lean effort for R1 and R2 is large and Astra ends 06:34 CT on 12-10. Commit 1 is independent of it.
3. "For $n\ge n_0$": every threshold must be in the constants only (frozen remark; dependence of $n_E$). The
   hand-off lists each one.
4. Landing order with Pod 1: `lem:B-aux-ridge`, the two crosswalks and item (v) (§4).
5. Cor 2G's Lean closure imports `Dist/LemmaX`; the Lean pod must check before deleting bypassed modules.
6. Not verified: all line, page and Lean figures (estimates; nothing drafted, nothing built in Lean); Oliveira's
   theorem in its source (O-1); the scouts' Lean line spans.
