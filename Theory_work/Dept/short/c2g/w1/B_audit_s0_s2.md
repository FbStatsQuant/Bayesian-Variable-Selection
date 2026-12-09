# W1-B: redundancy, logic-chain and dead-weight audit of Cor 2G Part I, §0–§2

Worker W1-B (Opus 5.5, CT, effort high), 2026-12-08. Team C2G, branch `dept/theory-c2g-short` (read-only except this file).

**Read in full:** `A4_cor2g_part1.tex` 1–961 (§3 only for what it takes from §0–§2); statement `sections/04_main_results.tex` 234–329;
R1/R2 `sections/03_assumptions.tex` 196–240; `A0c_tools.tex`; `A0d_cited.tex`; `A0e_design.tex`; `A0i_cited_proofs.tex` 1–870;
`A1_thm1.tex` 1–380; `A2_thm2.tex` 1–465 (§A.3 Parts A–B and the start of C, because several Cor 2G "port" items are proved
there); the headings of `b1/COR2G.md`. **Read via `git show`:** T1 `STATE.md`, `audit/F3_critical_path.md` (origin/dept/theory-t1-short
4cc15c6a); T2 `CP_A.md`, `LATER.md`, `audit/F3_partsAB_architecture.md` (origin/dept/theory-t2-short 42b47a25). The manager's
§A.1 usage map is not yet on `dept/theory-short-a1map` (its head is still c65882c3).

**Conventions.** `P1:n` = `A4_cor2g_part1.tex` line n; `P2:n` = `A4_cor2g_part2.tex`; `A0c:n`, `A0i:n`, … = the §A.1 files;
`A1:n` = `A1_thm1.tex`; `A2:n` = `A2_thm2.tex` (Theorem 2, §A.3). Savings are tex lines. "Cite" means a citation of a result
that already exists in the paper or in print and states the step exactly; nothing below changes $c_H$, $M_0$, $C_\star$,
$C_X$, $C_5$, $M_{0\star}$, $\Csel$, any rate, or any assumption, unless it is under §6 (options).

---

## 1. Block table, `P1:1–631`

ON = needed for the signed Part I(i)/(ii); OFF = remark, discussion, cross-check, motivation, provenance, restatement.
"Used by" lists the consumers (line numbers in P1 unless marked).

| # | Lines | n | Block | Role | Mark | Used by / note |
|---|---|---|---|---|---|---|
| B01 | 1–9 | 9 | macros `\AfourLab`, `\Ar`, `\Aimp`, `\AfourPart`, `\AfourSub` | infrastructure | ON | everywhere; `\Aimp` (l.7) goes once the markers close |
| B02 | 11–19 | 9 | subsection title, roadmap of §0–§3, assumption list | roadmap | OFF except the assumption list (2 l.) | – |
| B03 | 21–25 | 5 | "Where the two assumptions on the residual enter" | signpost | OFF | the two uses are visible at 411–415 and in §3.1 |
| B04 | 29–36 | 8 | "Results used as inputs" | policy for citing §A.1 items stated under A1 | ON (3 l.): only deterministic items and conditional laws of a draw are taken from §A.1; every data-law step is proved here. Rest restates | justifies every §A.1 citation |
| B05 | 38–48 | 11 | Symbols; letters that change meaning | notation | ON 6 l.; Part II collisions ($v,t,q,U,W$) belong in Part II's header | throughout |
| B06 | 50–68 | 19 | §0.1 reduction: `lem:B-scale`(a)–(d),(f) + (P0) + reduced R1, R2 | reduction | ON | (P0): SC(a) 305; R1/R2 reduced: SC, N1′; units: 629 |
| B07 | 70–79 | 10 | §0.2 contrast coordinates, $\ell(S)$, $\pi$, conditional laws | algebra | ON | D9, D11, 2.4 Step 1 (525), U2 (853) |
| B08 | 81–91 | 11 | (0.1) and its derivation | algebra | ON (derivation 5 l. → 2) | D10 (162), E1′ (500), §3 (744, 847) |
| B09 | 93–103 | 11 | size-capped posterior, (0.2) | definition | ON; 97–99 "this is also the posterior of the method run with the cap" restates `04:250` → OFF | (0.2): 556, 573, 934, 945 |
| B10 | 105–109 | 5 | §0.3 window $q$, onsets | definition | ON | §2.2 (453), §2.8 (612), E3/SC hypotheses |
| B11 | 114–117 | 4 | (D1) + `\todo` | smoother bounds | ON | D10, D11, N3′ (505), E3′ (511), 2.4 (527), §3 (744, 746, 842, 854) |
| B12 | 118–119 | 2 | (D2) | determinants | ON | D11, 2.5 (574), U2 (855) |
| B13 | 120–124 | 5 | (D3) + `\todo` | prior weights | ON | D11 (168), 2.4 Step 3 (543), 2.5 (574), §3 (812, 855) |
| B14 | 125–127 | 3 | (D4) | ridge fit at $\theta^*$ | ON, single use | 2.5 (569) (and $B$ in 274) |
| B15 | 128–130 | 3 | (D5) + `\todo` | difference of smoothers | ON for (ii) only, single use | U2 (856) |
| B16 | 131–133 | 3 | (D6) | signal | ON for (ii) only | U3 (871) |
| B17 | 134–136 | 3 | (D7) | PIP/HPM/MPM | ON for (ii) only | 3.5 (951, 956) |
| B18 | 137–146 | 10 | (D8) Hellinger bound + in-sample identity written out | Hellinger | ON for (i), single use | §2.8 (615) |
| B19 | 147–156 | 10 | (D9) conditional laws + Gamma and $\chi^2$ tails + 2 `\todo` | draws | ON for (i), single use | §2.6 (583, 589) |
| B20 | 157–163 | 7 | (D10) proved here | superset gain | ON | 2.4 Step 1 (529), Lemma 3.2 (777) |
| B21 | 164–170 | 7 | (D11) proved here | $S$ vs $S\cup S_0$ | ON | 2.4 Step 4 (555), U1 (833) |
| B22 | 177–186 | 10 | Lemma B statement | Bernstein for squares; means | ON: (a) only in SC(a) (308–310); (b) E3 (246), N1′ (471), `P2:299`; (c) E3 (248), N1′ (472) | |
| B23 | 187–200 | 14 | Lemma B proof | | ON | duplicate estimate of `lem:B-aux-subg`(iv),(i) (§2, D-01) |
| B24 | 202–208 | 7 | Nets | covering, norm via nets | ON | E3 (249–250), SC(b) (333) |
| B25 | 212–222 | 11 | Whitened blocks $u_{\mathsf D}$, $u_{\mathsf D\mid\mathsf A}$ | definition | ON | E3(i), SC, PR, (S) |
| B26 | 224–240 | 17 | Lemma E3 statement | design event | ON | (D) 458, E0/S1, §2.8 (613), PR (384), (F$_\lambda$) (732) |
| B27 | 241–263 | 23 | Lemma E3 proof (probability; (i); (ii)) | | ON | |
| B28 | 265–279 | 15 | "What the design event gives" (WF), (DG), (E), (C) + `\todo` | interface to `lem:B-des` | ON (labels used 484, 529, 569, 702, 777); 276–279 provenance → 2 l. | |
| B29 | 283–301 | 19 | Lemma SC statement + ordering note | score sums | ON: (a)→(b),(c); (b)→(S) 473, (G4′) 718; (c)→2.4 Step 2 (535), Lemma 3.3 (808) | |
| B30 | 303–316 | 14 | SC(a) proof | cumulant bound | ON | |
| B31 | 318–330 | 13 | SC(c) proof | truncated mgf | ON | |
| B32 | 332–351 | 20 | SC(b) proof (truncation; Laurent–Massart arithmetic 343–349) | tail | ON | |
| B33 | 353–360 | 8 | Remark `A4:remSC` | | (1),(2) ON (used 474–475, 718–719); (3) motivation, (4) provenance, (5) alternative form: OFF | |
| B34 | 364–389 | 26 | Lemma PR + proof | sample projections | ON | N2′ (501), E5′ (514), S4 (749), S5 (756), variant (883) |
| B35 | 390 | 1 | "The second term of $\rho$ …" | motivation | OFF | – |
| B36 | 392–397 | 6 | §2 title, intro with `\Aimp` (396), assumption line | provenance | OFF except the assumption line | – |
| B37 | 399–410 | 12 | §2.1 constants | define $c_H$, $M_0$ | ON | all of §2 |
| B38 | 411–415 | 5 | two identities for $\lambda$; values at $\varkappa=1$ | | ON; "At $\varkappa=1$ …" (415) is a cross-check with Thm 1: OFF | 2.4 Step 3 (545), (e) |
| B39 | 417–431 | 15 | §2.2 level (2.1), $j_1,d_t,\delta_n,C_R,\bar\varkappa_n,\varepsilon_{1,2,3},\Delta_n,\omega_n,\lambda_2$ | bookkeeping | ON | §2, §3 (659) |
| B40 | 432–447 | 16 | rates → 0; $n_{\rm I}$ conditions (a)–(f) | thresholds | ON | |
| B41 | 448–453 | 6 | comments on where (a)–(f) apply; $n\ge n_c$ | | ON 3 l.; rest restates 436, 442 | |
| B42 | 455–463 | 9 | good event $\mathcal E_t$: (D), (N1′), (S) | | ON | Lemma 2.1, §3.2 (694) |
| B43 | 465–478 | 14 | Lemma 2.1 | probability | ON; 467–468 parenthetical restates 448–450: OFF | propXw (603), Lemma 3.1 (716) |
| B44 | 480–519 | 40 | Lemma 2.2 (E0)–(E5′) | consequences | ON | E0: 626; E1′: 571, 582, 615, S2; N2′: E2′, E4′, S2; N3′: E2′, E4′; E2′: 529, 571, 582, 626; E3′: 527, 530; E4′: 567 (+2.6 centre/scale); E5′: 530 |
| B45 | 521–532 | 12 | §2.4 setup, Step 1 | pointwise BF bound | ON; 532 "(The weak floor … directly.)" OFF | |
| B46 | 534–541 | 8 | Step 2 ($\lambda$-th moment) | | ON; 540–541 → 1 l. | |
| B47 | 543–552 | 10 | Step 3 (sum over $\lvert J\rvert=j$) | | ON. **Its factors feed $C_5\to M_{0\star}\to M_0$: do not retouch numbers** | |
| B48 | 554–564 | 11 | Step 4 (non-supersets), Step 5 (Markov) | | ON ($C_5$) | propXw |
| B49 | 566–575 | 10 | §2.5 far models | | ON | propXw |
| B50 | 577–594 | 18 | §2.6 good models | | ON | propXw |
| B51 | 596–605 | 10 | Proposition `A4:propXw` | | ON, single use (627); `P2:539` mentions it only inside a remark | |
| B52 | 606 | 1 (≈2 printed) | "No model above $\bar m_n$ …" | motivation | OFF | – |
| B53 | 608–617 | 10 | window inequality, $d_H$ bound | | ON | 628 |
| B54 | 619–620 | 2 | "(For the uncapped posterior … transfer lemma …)" | motivation | OFF | – |
| B55 | 622–631 | 10 | proof of Part I(i) | assembly | ON | statement |

**OFF now:** about 45 lines (B02 7 of 9, B03 5, B04 5, B05 5, B09 3, B33 6, B35 1, B36 4, B38 1, B41 3, B43 2, B45 1, B52 2,
B54 2). Everything else is ON; the saving there comes from duplicates, single-use lemmas and writing (§3 below).

---

## 2. Duplicate map against Theorem 1, §A.1 (and §A.3 where Cor 2G's "port" items live)

(I) identical statement already proved, cite as it stands. (II) same computation with one step replaced: citable only if the
source were stated in the form given (a request to its owner via the manager). (III) new.

| ID | Cor 2G block | Counterpart (lines) | Class | What differs; what a citation needs; constant impact |
|---|---|---|---|---|
| D-01 | Lemma B(b) proof `P1:191–197` | `lem:B-aux-subg`(iv) `A0i:26–27, 40–46` (twin `A2:scalar`(iv) `A2:213–225`) | **(I), stronger constant** | Same estimate (mgf of $x^2-1$ via even moments). (iv) gives $\E e^{\lambda(x^2-1)}\le e^{16c^4\lambda^2}$ ($0\le\lambda\le1/(4c^2)$) and $\E e^{-\lambda(x^2-1)}\le e^{8c^4\lambda^2}$. Chernoff at $\lambda=\tau/(32c^4)$, $\tau/(16c^4)$ (both $\le1/(4c^2)$ for $\tau\le1$) gives $2e^{-n\tau^2/(64c^4)}\le2e^{-n\tau^2/(640c^4)}$. So Lemma B(b) **as stated, with 640,** follows in 2 lines. Keep 640: $\delta_n$'s 51, (b)'s $640K^4$, (N1′), `P2:299` unchanged. |
| D-02 | Lemma B(c) `P1:184, 199` | `lem:B-aux-subg`(i) applied to the mean with $\mathsf c^2=c^2/n$, exactly as `A0i:223–225` does | **(I)** | (i) is two-sided ("$>$"); E3 uses one side (248). With the two-sided form the E3 union bound reads $p^{q'}(2\cdot9^{q'}+2\cdot5^{q'})e^{-\dots}\le4e^{-3}e^{-t}\le e^{-t}$: an internal display only. |
| D-03 | Lemma B(a) `P1:180–181, 188–189` | none (`lem:B-aux-subg`(iv) at $\lambda=1/(4c^2)$ gives $e^{5/4}$, not $\sqrt2$) | (III) | Citing (iv) would change $\mathsf b=4LK$'s chain and SC(a)'s $3\mathsf b^3$: not allowed. Keep the 2-line Gaussian trick, inlined into SC(a). |
| D-04 | Nets `P1:202–208` | `A0i:323–330` (1/10-net, $21^r$), `A2:281–286` | (III) | Different radius and object (seminorm sphere); no shared statement. Published: §4 C-3. |
| D-05 | Lemma E3 statement/probability `P1:224–251` | `prop:B-conc`(a),(c) `A0d:100–108`, proof `A0i:212–231, 268–351`; twins `A2:sampvar`, `A2:isometry` | (III) in practice | Same architecture (reduce to $\lvert T\rvert=q'$; one direction; net; union bound), but E3 needs a **vanishing two-sided** deviation $\delta_n\to0$ (used through $(1+5\delta_n)$, $\Delta_n$ in PR, E5′, S4, S5); `prop:B-conc`(c) proves the fixed lower factor $\frac12$ only. A citation would need `prop:B-conc`(c) restated with a deviation parameter $\delta$ and the mean: generality that Thm 1/Thm 2 do not use. Not requested. (T2 lists the reverse direction as owner option RC-6 / L-C2G-3.) |
| D-06 | E3(ii) proof `P1:257–262` | `A0i:226–231` (E$_1$), `A0i:250–255` (E$_0$), `A2:357` (E$_2$ consequence) | (III) | Derives $\mathcal E_1,\mathcal E_2(q),\mathcal E_0$ from E3 deterministically (6 lines); this is what lets Cor 2G cite `lem:B-des`. Keep. |
| D-07 | "What the design event gives" `P1:265–279` | `lem:B-des`(i),(iii),(iv),(v)(DG) `A0e:30–54` | **(I)** | Already a citation. The `\todo` at 267 is cosmetic: (iii) proves $\lambda_{\min}\ge c_\psi/4\ge g_0$, and (WF) asks $\ge g_0=c_\psi/8$. Pointer errata: "(iv)$'$" is A1's (I-3) numbering, `lem:B-des` has (iv); the definitions of $\mathcal E_0,\mathcal E_1,\mathcal E_2,\mathcal E^+_{\rm des}$ (238) are in `A0d:75–96`, not in `lem:B-des` (becomes right after T1's planned merge of `prop:B-conc` into `lem:B-des`). |
| D-08 | §0.1 `P1:50–68` | `lem:B-scale` `A0c:141–163`; Thm 1 Step 1 `A1:268–279` | (I) for (a)–(d),(f); (III) for (P0) | `lem:B-scale`(e) is under A1, so replacing it by (P0) is necessary. |
| D-09 | §0.2 + (0.1) `P1:70–91` | contrast setup `A2:419–427` (Part C, inside a proposition) and `A0i:458–470` (inside the core's proof) | **(II)** | Three copies of the same setup ($U$, $X_c$, $y_c$, $\mu_c$, $\ell(S)$, $\pi\le\ell/\ell(S_0)$). Citable if the joint T1/T2 tool block states it once as a numbered, **law-free** convention (Part C's copy says $e_c\sim N(0,I)$ in the same sentence). Saves ≈10. No constants. |
| D-10 | (D1) `P1:114–117` | **`A2:smoother`(b),(c),(d)** `A2:101–131` (with $\mathsf A=X_{c,S}$, as `A2:424` itself does) | **(I)** | States exactly the three parts of (D1), including the factor $\frac n{n+1}$ and the lower bound the `\todo` asks for. `lem:B-score`(f) (`A0c:61–62`) is weaker ($\frac{1+1/g}{n+1}$). Closes the marker at 117. |
| D-11 | (D2) | `lem:B-score`(b), `lem:B-aux-det`(b); `A2:smoother`(e) | (I) | as now |
| D-12 | (D3) | `lem:B-aux-prior`(a), `lem:B-aux-tail`(b),(c); `A2:weights`(a),(c) | (I) | The marker at 124 ($\sum_Sw(\lvert S\rvert)=1$) is used only in §2.5 (573–575). `lem:B-aux-tail`(a) gives $\le2$: the display becomes $4(2p)^{s_0}(n+1)^{s_0/2}e^{-3t}\le4\cdot2^{s_0}e^{-2t}\le e^{-t}$ (as `A0i:631–634` does), true because $e^t\ge2^{s+2}$ on (2.1). The conclusion $\pi^w(\mathrm{Far})\le e^{-t}$ and every constant are unchanged. (The exact identity also has a 1-line proof from the Beta-mixture form, `A2:84–85`.) |
| D-13 | (D4) | `lem:B-aux-ridge`(a) + `lem:B-score`(f); `A2:slab` `A2:45–50` | (I) | `lem:B-aux-ridge` is set for centred $X\in\R^{n\times p}$; (D4) is in contrast coordinates. True through the isometry $U$, which the text does not say; `A2:slab` is stated for any matrix and fits literally. |
| D-14 | (D5) | `A2:smoother`(b),(c); used inline at `A2:576, 620` | (I)-derivable | Two lines: upper bound from $M_T\preceq\frac n{n+1}P_T$ and the lower bound on $M_S$ ($\lambda_{\min}(G_S)\ge\lambda_{\min}(G_T)$ by interlacing, $g=N\varphi_0^2$, $\frac1{(n+1)g}=\eta_n$); lower bound symmetric. Closes the marker at 130. Used only in U2 (§3). |
| D-15 | (D6), (D7) | `lem:B-aux-det`(c); `lem:B-post`(a),(b),(d) / `A2:summaries` | (I) | as now; §3 consumers only |
| D-16 | (D8) Hellinger part | `lem:B-hell`(a) `A0c:216–224` | (I) | as now |
| D-17 | (D8) in-sample identity `P1:142–146` | `lem:B-hell`(b) `A0c:225–230`, proof `A0c:270–287` | **(II)** | Same identity; (b) is stated "Under Assumption A1" but its proof uses only the model equation (`A0c:276` says so). Needed form: "for every data set with $y^{\rm r}=\alpha^*\mathbf 1+X^{\rm r}\beta^*+\varepsilon$, $\varepsilon\in\R^n$ arbitrary". Request to T1 (owner; their S3 keeps (b)). Saves 4–5. No constants. |
| D-18 | (D9) laws `P1:147–153` | `lem:B-score`(g); Thm 1 core Step 6 "Coefficients" `A0i:665–668` | (I) | as now |
| D-19 | (D9) $\chi^2$ tail `P1:156` + `\todo` | **`lem:B-aux-chi`(a) "in particular $\P(\chi^2_d>2d+3x)\le e^{-x}$"** `A0i:90–91` (twin `A2:chisq`(a)) | **(I)** | Apply at $d=r=\operatorname{rank}P_S\le\lvert S\rvert$, $x=t$: $2r+3t\le2\lvert S\rvert+3t\le(2C_d+4)t$, because $\lvert S\rvert\log n\le C_dt$ (512) and $\log n\ge8$. Same $(2C_d+4)$, so $C_X$, $C_\star$, $c_H$ unchanged. Closes the marker at 156. (T2's LATER note says Cor 2G "wants other constants in the chi-square tail": it does not.) |
| D-20 | (D9) Gamma tails `P1:153–155` + `\todo` | Thm 1 core Step 6 "Variance" `A0i:654–658` (split $2\mathsf G_1\sim\chi^2_n$ + shape-$a_0$ gamma, via `lem:B-aux-chi`, probability $1-3e^{-t}$) | (II), **not usable** | Using the A0i step changes $2e^{-t}\to3e^{-t}$, so §2.6's $3e^{-t}$ and propXw's $5e^{-t}$, $10e^{-t}$ change (internal displayed constants). Use the exact published citation instead (§4 C-1). |
| D-21 | (D10) `P1:157–163` | inline in `A2:superset` proof `A2:576–577` | (II) | Same two lines; not a stated item anywhere. Keep, compressed. |
| D-22 | (D11) `P1:164–170` | inline in the core's Step 4 `A0i:569–571` | (II) | Same sentence; not stated. Keep, compressed. |
| D-23 | Lemma SC (a),(c) | Gaussian exact mgf $\E e^{e^\top\mathsf We/2}=\prod(1-\lambda_i)^{-1/2}$ `A0i:582` | (III) | the non-Gaussian replacement of that step; new |
| D-24 | SC(b) arithmetic `P1:343–349` | `A2:chisq`(a) proof `A2:443–445` (identical $\mathsf a,\mathsf s,\lambda$ algebra); Laurent–Massart (2000) Lemma 1 proof | **(II)** | Citable if `A2:chisq` (or its joint-cell survivor) states the Chernoff step as an item: "(a′) for $d\ge1$, $x>0$, $\lambda_x:=\sqrt x/(\sqrt d+2\sqrt x)$: $e^{-\lambda_x(d+2\sqrt{dx}+2x)}(1-2\lambda_x)^{-d/2}\le e^{-x}$" (it is the content of its proof). Saves ≈5. No constants. |
| D-25 | Lemma PR | – | (III) | |
| D-26 | §2.1–§2.3 | Thm 1 core constants `A0i:408–441`, events (G1)–(G3) `A0i:492–507` | (III) | Parallel structure: $C_P,C_x,\Lambda,C_Q$ ↔ $C_{X,3},C_{X,4},C_{X,5},C_{X,6}$ with the **same formulas** ($\Lambda=\max\{32C_x,8C_P,8B,48/\log2\}$ ↔ $C_{X,5}=\max\{32C_{X,4},8C_{X,3},8\bar{\mathsf B},48/\log2\}$; $C_Q$ ↔ $C_{X,6}$), different inputs. |
| D-27 | §2.4 Steps 1–2 | core Step 4 `A0i:563–589` | (III) | noise step replaced (SC(c) for the Gaussian mgf; pointwise (DG) for Jensen + (ND)) |
| D-28 | §2.4 Step 3 `P1:543–552` | core Step 4 `A0i:590–602` | **(II)** | Identical arithmetic with $(\lambda,\Gamma,\vartheta/\varkappa)$ for $(\mathsf c_A,8A+4,\frac12)$; at $\varkappa=1$ the parameters coincide ($\lambda=\mathsf c_A$, $\Gamma=8A+4$, $n^{-\vartheta/(2\varkappa)}=n^{-1/4}$, $C_j=32$). Needed form: a summation sub-lemma with input "per-model bound $\le C_0\,[w(s_0+j)/w(s_0)]^\lambda c_D^{-j/2}n^{-\lambda j/2}\Gamma^{j/2}$" and output "$\sum_{j>j_1}\le4C_0\,e^{-4t}$ under $e^{\bar s}(\Gamma/c_D)^{1/2}\le n^{\vartheta'/2}$, $n^{\vartheta'/2}\ge2$". Both constants reproduce: Thm 1 $C_0=e^{3\bar{\mathsf B}/2}(8A+4)^{\bar s/2}$ gives `A0i:603`; Cor 2G $C_0=2e^{\rho_w}$ gives $8e^{\rho_w}e^{-4t}$, hence the same $C_5$. Saves ≈6 here, costs T1 ≈3. Medium risk (two teams' constants). |
| D-29 | §2.5 `P1:566–575` | core Step 5 `A0i:611–634` | (II) | Noise step replaced ((G3),(2c) → (E4′)); same algebra and same $\Lambda$ formula. Needs a deterministic sub-lemma with inputs $(a,b,\bar{\mathsf B})$. Saves ≈5, costs T1 ≈5: **not worth requesting.** |
| D-30 | §2.6 `P1:577–594` | core Step 6 `A0i:636–675` | (II), **not citable** | Same four bullets (centre, scale, variance, coefficients). The scale/variance inputs differ (Cor 2G: $29K^2$ from (E1′), $\bar b$, Gamma tail, $C_v=2(C_\beta'+6)$; Thm 1: $\eta_1$, $b_+$, $\chi^2$ split, $C_{X,7}=2(2b_++C_{X,6}+11)$; coefficients $2C_d+4$ vs 71). One shared form would change $C_X$ of one of the two theorems. |
| D-31 | propXw, §2.8 proof | core Step 7 `A0i:677–681`; `A1:lem:joint` `A1:224–252`, Thm 1 Steps 2–5 `A1:281–354` | (III) | Different exceptional sets; same shape. |
| D-32 | window inequality `P1:609–617` | `lem:B-aux-transfer` + $\eta_n^2$ `A0i:684–731, 776–792`; `A1:lem:joint` | (III), by design | Cor 2G uses $\mathcal E_2(q)$ instead of the VC transfer: this is exactly T1's owner option O1 (`t1/audit/F3_critical_path.md` §8). Hence $C_\star=(C_X^2+K^2+C_X/2)^{1/2}$ has no $C_T$. Keep. |

**Notes for the manager (shared clauses Cor 2G §0–§2 consumes, at these lettered forms):** `lem:B-scale`(a)–(d),(f);
`lem:B-score`(a),(b),(f) first identity,(g); `lem:B-hell`(a) with a general target, (b); `lem:B-des`(i),(iii) with $c_\psi/4\ge g_0$,
(iv),(v)(DG), and the definitions of $\mathcal E_0,\mathcal E_1,\mathcal E_2(q),\mathcal E^+_{\rm des}(q)$; `lem:B-aux-subg`(i),(iv) (if D-01/D-02 are
adopted); `lem:B-aux-det`(b),(c); `lem:B-aux-prior`(a); `lem:B-aux-tail`(a),(b),(c) with $s_0\ge0$; `lem:B-aux-ridge`(a),(b) or
`A2:slab`; `lem:B-aux-chi`(a) with the $2d+3x$ form; `A2:smoother`(b),(c),(d); `lem:B-post`(a),(b),(d). T1's redirect draft keeps all of
these (lettering kept for `-det/-prior/-tail/-ridge/-chi`; `lem:B-des` keeps its label after the merge; `lem:B-post` untouched).
**Risk:** if the joint cell keeps the §A.3 twins instead, `A2:weights` lacks `lem:B-aux-tail`(a),(b) ($\sum_k\binom pkw(k)\le2$,
$1/w(k)\le2(2p)^k$); the survivor must carry them, or Cor 2G adds 1 line. Nothing in T1's or T2's published plans breaks a
§0–§2 step.

---

## 3. Audit table inside the same route

Risk: L low, M medium. Savings are net tex lines in `P1:1–631`.

| ID | Location | What | Proposed action | Saving | Risk |
|---|---|---|---|---|---|
| R01 | P1:13–25 | roadmap + signpost (B02, B03) | keep the assumption list (2 l.) | 10 | L |
| R02 | P1:29–48 | policy paragraph and symbols (B04, B05) | 3 l. policy; move Part II letter collisions to Part II's header | 10 | L |
| R03 | P1:50–68 | §0.1 prose | tighter writing; keep (P0) and the reduced R1/R2 | 5 | L |
| R04 | P1:81–91 | derivation of (0.1) in 5 lines of prose | 2 lines | 3 | L |
| R05 | P1:97–99 | restates the statement's sentence on the cap | cut | 3 | L |
| R06 | P1:114–117 | (D1) + marker | cite `A2:smoother`(b)–(d) (D-10) | 2 | L |
| R07 | P1:120–124 | (D3) + marker | cite `lem:B-aux-tail`(a) in §2.5, factor 2→4 inside the display (D-12) | 1 | L |
| R08 | P1:128–130 | (D5) + marker | 2-line derivation from `A2:smoother`(b),(c) (D-14); move to U2 (W1-C) | 0 (closes a marker) | L |
| R09 | P1:137–146 | (D8), single use | move into §2.8; the definition of $\Delta$ is now written twice (140–141 and 610–612): keep one | 3 | L |
| R10 | P1:147–156 | (D9), single use, 2 markers | move into §2.6; cite `lem:B-score`(g), §4 C-1 (Gamma), `lem:B-aux-chi`(a) (D-19) | 5 | L |
| R11 | P1:157–170 | (D10), (D11) proofs | compress to 3–4 lines each (the steps are one line each) | 6 | L |
| R12 | P1:125–136 | (D4), (D6), (D7) | (D4) inline in §2.5 (single use); (D6), (D7) to §3 at point of use | 2 | L |
| R13 | P1:177–200 | Lemma B: (a) single use; (b),(c) duplicate `lem:B-aux-subg` | Lemma B := (b) (+ (c) in one line), proof = D-01/D-02 (3 l.); (a) inlined in SC(a) as one sentence. Keep label `A4:lemB` (cited at `P2:299`). The hypothesis $c\ge1$ is implied by $\E\mathsf x^2=1$ (`lem:B-aux-subg`(iii)) | 16 | L |
| R14 | P1:202–208 | nets | 4 lines (or §4 C-3) | 3 | L |
| R15 | P1:212–222 | whitened blocks | tighter writing | 3 | L |
| R16 | P1:224–263 | E3 | tighter writing; two-sided (c) via D-02 | 4 | L |
| R17 | P1:265–279 | interface chain E3 → `lem:B-des` → bullet list → (E0): three layers | put "(WF),(DG),(E),(C) hold on $\mathcal E_3(q,t)$" in E3(ii) as one display keeping the four labels; provenance 276–279 → 1 sentence; close marker 267 with "$c_\psi/4\ge g_0$"; fix "(iv)$'$" → "(iv)" | 6 | L |
| R18 | P1:291–299, 353–360 | Remark `A4:remSC`: only (1),(2) used; (b) is used only through (1) | state (b) with the conclusion "$\le3e^{-x}$ for $\lVert\mathsf W\rVert^2>\varkappa(R_0)(2d+3x)$" added as a last line of the proof ("since $d+2\sqrt{dx}+2x\le2d+3x$"); (2) moves into Lemma 2.1's proof (474); cut (3)–(5) | 6 | L |
| R19 | P1:343–349 | Laurent–Massart arithmetic written out | tighter (3 l.); or (II) D-24; or option O-1 | 2 | L |
| R20 | P1:390, 532, 540–541, 606, 619–620 | motivation sentences | cut | 7 | L |
| R21 | P1:394–397 | §2 intro with `\Aimp` (396) | one line ("Assumptions: …"); the marker closes because every step is written out (its own words) | 3 | L |
| R22 | P1:415 | values at $\varkappa=1$ | cut (cross-check) | 1 | L |
| R23 | P1:432–434, 448–453, 466–468, 481–482 | the same hypothesis stated four times: "$n\ge\max\{n_{\rm I},n_c\}$" (466, 481, 599, 771…) and "(a)–(c) and items E0, E1′, N2′, N3′, E5′ need only $1\le t\le(\log n)^2$" (448–450, 467–468, 481–482) | one standing sentence at the end of §2.2; lemma statements drop the repetition | 8 | L |
| R24 | P1:429, 495, 514–518 | $\Delta_n,\omega_n$ defined in §2.2, used only in (E5′) | define them inside (E5′) | 2 | L |
| R25 | P1:459, 485 | $n\bar\varepsilon^2\le2K^2t$ stated in (N1′) and again in (E1′) | (E1′) cites (N1′) for it | 1 | L |
| R26 | P1:492–493, 512–513, 567 | (E4′) = (N2′)+(N3′) at $\lvert S\rvert\le d_t$; consumers 2.5, 2.6 | keep (used in two places); shorten proof | 1 | L |
| R27 | P1:525–541 | Step 1–2 prose | tighter; keep every factor (they feed $C_5$) | 3 | L |
| R28 | P1:596–605 | propXw, single use | keep as a numbered claim (it is the Lean target and is mentioned in Part II); shorten statement | 2 | L |
| R29 | P1:742–747 (§3, for W1-C) | (S3) = (E3′) at $t=\log n$: $\tilde\delta_n$ **is** $\varepsilon_2$ at $t=\log n$ | add (E3′) to the list of items valid for $1\le t\le(\log n)^2$ (with "$>0$" when $\varepsilon_2<1$) so that §3 cites it | (≈3 in §3) | L |
| R30 | §2.4 Step 1 vs Lemma 3.2 (for W1-C) | the same BF bound twice ((D10), (DG), $Q$ lower bound, PR), with $(g_0,\rho_w)$ vs $(N\varphi_0^2,\rho_n)$ | W1-C to decide; one parametrised pointwise bound would serve both | (≈6) | M |

**Bookkeeping that must NOT be compressed** (it would move a statement constant): the factors 2, 4, 2, $2\cdot4^{s_0}$, $e^{\rho_w}$ in §2.4 Steps
2–5 (they form $C_5=16\cdot4^se^{\rho_w}$, hence $M_{0\star}$, hence $M_0$); $C_N,C_d,C_P,C_x,\Lambda,C_Q,\bar b,C_\beta',C_v,C_X$ (they form
$C_\star$, hence $c_H$, $M_0$); $(2C_d+4)$ in the $\theta$-bullet (D-19 keeps it).

**Markers in §0–§2 (7 of the 9):** 117 (R06), 124 (R07), 130 (R08), 155 (§4 C-1), 156 (D-19), 267 (R17), 396 (R21). All close
without a new proof and without a constant change.

---

## 4. Exact citations

| ID | Step (location) | Citation | Hypotheses checked | Saving |
|---|---|---|---|---|
| C-1 | (D9) Gamma tails `P1:154–155` (marker 155) | Boucheron, Lugosi & Massart (2013), *Concentration Inequalities*, OUP, §2.4: a Gamma$(a,b)$ variable is sub-gamma on the right tail with variance factor $ab^2$ and scale $b$, and sub-Gaussian on the left tail with variance factor $ab^2$; a centred sub-gamma $Z$ with $(v,c)$ has $\P(Z>\sqrt{2vx}+cx)\le e^{-x}$ | $\mathsf G\sim\mathrm{Gamma}(\nu,1)$, $\nu=0.01+n/2$ (non-integer shape allowed); $a=\nu$, $b=1$ give exactly both bounds of (D9). **Check the equation numbers in the book before CP-A** | 0 (closes the marker; no port needed) |
| C-2 | (D9) $\chi^2$ tail (marker 156) | in-paper: `lem:B-aux-chi`(a) = Laurent & Massart (2000), Lemma 1 | D-19 | 0 (closes the marker) |
| C-3 | Nets `P1:203–208` | Vershynin (2018), *High-Dimensional Probability*, Cor. 4.2.13 ($\mathcal N(S^{d-1},\rho)\le(1+2/\rho)^d$) and Lemma 4.4.1 ($\lVert A\rVert\le(1-\rho)^{-1}\sup_{x\in\mathcal N,y\in\mathcal M}\langle Ax,y\rangle$; at $\rho=\frac12$ with $A=m^\top$ it is the vector fact) | exact. The symmetric quadratic-form version ($\lVert\mathsf F\rVert\le2\max_{\mathcal N}\lvert a^\top\mathsf Fa\rvert$ for a $\frac14$-net) is only Exercise 4.4.3 there: keep the in-house one-liner for it | 2–3 |
| C-4 | Lemma B(b),(c) | in-paper `lem:B-aux-subg`(iv),(i) (D-01, D-02) | checked above | in R13 |
| – | not exact (do not use) | Bernstein's inequality (BLM 2013, Thm 2.10) for Lemma B(b): gives the $\sqrt{2vx}+cx$ form, not $2e^{-n\tau^2/(640c^4)}$. Matrix deviation for sub-Gaussian rows (Vershynin 2018, Thm 4.6.1) for E3: absolute constant unspecified, so the 51 in $\delta_n$ would change (option O-2) | | |

---

## 5. Lengths (tex lines, `P1`)

| Section | Now | In-route target (§3 actions, no (II)) | With the (II) citations D-09, D-17, D-24, D-28 |
|---|---|---|---|
| Preamble + §0 (1–171) | 171 | ≈ 98 (D8, D9 move to §2: −20 here, +11 there) | ≈ 84 (D-09 −10, D-17 −4) |
| §1 (173–390) | 218 | ≈ 168 | ≈ 163 (D-24 −5) |
| §2 (392–631) | 240 | ≈ 218 (incl. +11 moved in) | ≈ 212 (D-28 −6) |
| **Total** | **629** | **≈ 484 (−23%)** | **≈ 459 (−27%)** |

D-29 (far models) is not counted (net ≈0 for the paper). Options in §6 would take the total to about 440–450 at most. The
floor is set by the new mathematics of Part I(i): E3, SC, PR, §2.2–§2.4, which are (III) and carry the non-Gaussian argument.

---

## 6. Route-changing ideas (OPTIONS only; not developed)

| ID | Idea | Saving | Risk |
|---|---|---|---|
| O-1 | SC(b) proved directly in the only form used, $\lVert\mathsf W\rVert^2\le\varkappa(R_0)(2d+3x)$, with Markov at $\lambda\varkappa(R_0)=\frac23$: $e^{-(2d+3x)/3}\,3^{d/2}\le e^{-x}$ since $\frac12\log3<\frac23$; $\lambda\le1$ because $\varkappa\ge1$ (R2). Replaces the Laurent–Massart arithmetic and Remark (1); $\Csel$, $C_*$, $C_R$ unchanged | ≈ 8 | L (but it is a new proof of a lemma: owner's call) |
| O-2 | E3 from a published matrix-deviation bound (Vershynin 2018, Thm 4.6.1 + Lemma 2.7.6 for the $\psi_2$ norm) with a union over $T$ | ≈ 20 (E3 proof, nets, Lemma B(b) uses) | M: absolute constant unspecified, so $\delta_n$'s 51 and condition (b) change (thresholds only, but the text changes) |
| O-3 | One noise-agnostic core in §A.1 (Steps 4–6 of `lem:B-aux-core` stated on abstract events with parameters), used by Thm 1 with Gaussian inputs and by Cor 2G with (S), (E1′), (E4′), SC(c) | ≈ 50 in Cor 2G, ≈ 30 net in the paper | M–H: changes T1's route; $C_X$ of one theorem changes unless both constant maps are kept as parameters (D-30); Lean impact on both |
| O-4 | E3 as the single design lemma of the appendix (T2's RC-6 / L-C2G-3, seen from the other side) | ≈ 150 in shared tools | H: changes Thm 1 and Thm 2's good events |
| O-5 | Inline propXw into the proof of Part I(i) (B51) | ≈ 4 | L, but it removes the Lean anchor and the Part II mention |

---

## 7. Errata noticed (for W1-A / the rewrite)

1. `P1:267`: "items (i), (iii), (iv)$'$, (v)" of `lem:B-des`: (iv)$'$ is `A1:82`'s numbering; the lemma has (iv).
2. `P1:238`: the events $\mathcal E_0,\mathcal E_1,\mathcal E_2(q),\mathcal E^+_{\rm des}(q)$ are defined at `A0d:75–96`, not in `lem:B-des`.
3. `P1:116, 127`: `lem:B-aux-ridge` is set for centred $X\in\R^{n\times p}$; (D1), (D4) use it for $X_{c,S}\in\R^{N\times\lvert S\rvert}$. Correct through
   the isometry $U$ (unstated); `A2:slab`/`A2:smoother` are stated for any matrix.
4. No issue found with $\varkappa<1$: R2 assumes $1\le\varkappa$ (`03_assumptions.tex:221`), which §2.2(e) ("$\lambda\le\lambda\varkappa$") and SC(b)
   ("$\lambda\in(0,1)$") use; worth one word at §0.1 where R2 is restated (66), since the reduced form there drops "$\varkappa\ge1$".

---

## 8. Summary (15 lines)

1. §0–§2 is 629 tex lines; ≈45 are OFF-PATH (roadmap, signposts, motivation, the $\varkappa=1$ cross-check, Remark SC (3)–(5)).
2. All 7 open markers of §0–§2 close with citations of existing results and no constant change: (D1) = `A2:smoother`(b)–(d);
   (D5) is two lines from it; $\sum w\le2$ (`lem:B-aux-tail`(a)) suffices in §2.5; the $\chi^2$ tail is `lem:B-aux-chi`(a) with the
   same $(2C_d+4)$, so $C_X$ is unchanged; the Gamma tails are BLM 2013 §2.4 (exact; check numbering); 267 and 396 are cosmetic.
3. Lemma B duplicates `lem:B-aux-subg`: (b) follows in 2 lines from (iv) with 64 in place of 640 (keep 640), (c) is (i) for the
   mean; (a) is used once and inlines into SC(a). Lemma B shrinks from 24 to ≈8 lines; `P2:299` still cites it.
4. (D8), (D9) are single-use and move to §2.8/§2.6; (D4)–(D7) move to their point of use.
5. Category (II) requests (via the manager): `lem:B-hell`(b) stated for an arbitrary residual vector (−5); one law-free
   contrast-coordinates convention in the joint T1/T2 block (−10); `A2:chisq` item (a′) with the Chernoff step (−5); a summation
   sub-lemma of core Step 4 that reproduces both $C_5$ and Thm 1's constant (−6).
6. Not citable without changing a constant: §2.6 vs core Step 6 ($C_X$ maps differ), Gamma tail via the A0i $\chi^2$ split.
7. E3, SC, PR, §2.2–§2.4 Steps 1–2 and the window inequality are genuinely new (III); §2.8 already follows T1's option O1.
8. Within §2, "$n\ge\max\{n_{\rm I},n_c\}$" and the "$1\le t\le(\log n)^2$" scope are stated four times: one standing sentence.
9. §2.4's factors feed $C_5\to M_0$ and §2.1's chain feeds $C_\star\to c_H$: these must not be tidied.
10. For W1-C: (S3) is (E3′) at $t=\log n$ ($\tilde\delta_n=\varepsilon_2(\log n)$); §2.4 Step 1 and Lemma 3.2 are the same bound.
11. Lengths: 629 → ≈484 in route (−23%); ≈459 with the (II) citations (−27%); options O-1–O-5 add ≤ 40 more.
12. Options (owner only): SC(b) at $\lambda\varkappa=\frac23$ (−8, low risk); E3 from a published matrix bound; a noise-agnostic
    shared core; E3 as the appendix's single design lemma; inline propXw.
13. Shared clauses consumed by §0–§2 are listed in §2 (manager note); T1's and T2's published redirects break none of them.
14. One risk: if the joint cell keeps `A2:weights` instead of `lem:B-aux-tail`, the bounds $\sum_k\binom pkw(k)\le2$, $1/w(k)\le2(2p)^k$ must survive.
15. Errata: `lem:B-des`"(iv)$'$", the definitions pointer at 238, and `lem:B-aux-ridge` applied in contrast coordinates (§7).
