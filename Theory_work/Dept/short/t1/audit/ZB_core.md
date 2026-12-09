# Z-B audit: the fixed-design core (Lemma X / Lemma B-aux-core) and its auxiliary lemmas

Agent Z-B (Opus 5.5), Team T1, CP-A audit wave, 2026-12-08. Read only. Written after TEAM_BRIEF §8 (path labels) and
§9 (owner rule: same proof, only shorter). Every cut below is tagged with its kind (TANGENT / DUPLICATE / INLINE /
BOOKKEEPING / WRITING / EXACT-CITATION). Anything that would change an event, a decomposition, a union-bound order or
replace a proof is listed only under §5 Owner options.
Paper line numbers refer to `Manuscript/jrssb_draft/appendix/`. Page rate of §A.1: 3,438 tex lines over 56 pp, so about
**61 lines per page**. Lean line numbers refer to `Lean/SmcBvs/`. Lean counts are by text (grep, import closure, a
declaration-level name cone); no build was run.

**Headline.** The core is close to minimal. About 93% of Lemma B-aux-core is on Theorem 1's critical path. Its length
comes from four real model classes, not from tangents. The same-proof shortening available is about 25% of the core
and auxiliary lemmas (≈ 100 tex lines, ≈ 1.7 pp on the T1 side), mostly bookkeeping (eight named constants, the
$\kappa_0$ generality) and duplicates (the prior-weight lemmas restate each other; Lemma B-score re-proves facts of
Lemmas B-aux-ridge and B-aux-det; the fixed-design notation is written twice). The large Lean savings need a decision
by Team T2 (shared denominator), so I list them separately.

## 0. What the consumer needs (THM1.md Lemma C.3a, via (I-4)(b))
For each raw sparsity $k\le s$ and one set of interface constants $(M_E,M_C,c_D)$, unit noise, and **one** threshold
$n_0^{\rm A}$ that does not depend on $M$ (frozen note 2: $n_0(M)=\max\{n_0^{\rm A},n_{C_qM+1},n_M\}$), uniformly over
$t\in[M_{0\star}\log n,\sqrt n]$:
$P^*(G_t\cap\{\Pi(B_X\mid D_n)>e^{-t/2}\})\le2e^{-t/2}$, with all three clauses of $B_X$. The $\mu$ clause ($C_Xt$) and the
$v$ clause ($C_X\sqrt{t/n}$) feed $d_H^2\le(v-1)^2+\dots$. The size clause ($s_0^{\rm ret}+\lceil C't/\log n\rceil$) feeds
both the size part of (1) and the sparsity $d_1$ of the transfer. The constants $C_X$, $C'=32$, $c=\tfrac12$ are
existential: only how they depend on $(k,A,M,M',c_D)$ matters. So: **$\kappa_0=\tfrac12$ only; $\sigma_*^2=1$ only** (the
scale reduction (I-1) comes first); the explicit values of $C_{X,1},\dots,C_{X,8}$ are not needed. But the range up to
$t=\sqrt n$ **is** needed, because $n_0^{\rm A}$ must serve every $M\le\sqrt n/\log n$. The generality $\sz\le\bar s$ **is** needed,
because the retained support can be smaller than the raw support.

## 1. Length ledger (paper, working proof, Lean) with path labels

### 1a. Paper, `A0i_cited_proofs.tex` (1,109 lines), the parts in this block
| Unit | Lines | Label | Who uses it | ON-T1 / OFF lines |
|---|---|---|---|---|
| Section header and roadmap | 1–16 (16) | SHARED (header) | navigation | 6 / 10 (TANGENT, WRITING) |
| Lem B-aux-subg | 18–47 (30) | SHARED via Prop B-conc (design) | B-conc proof only (l.214–307) | Z-C's block |
| Lem B-aux-det (a) | 49–53, 61–74 | SHARED | (a): B-aux-mix (T1 and T2); A1 Prop C (OFF) | ON |
| Lem B-aux-det (b) | 54–55, 75–82 | SHARED | core Step 4 (l.569); fd Step 5 (l.994); B-lb (OFF); A1 l.484 (Prop S, OFF); A4 (LATER) | ON, but DUPLICATE of B-score(d) (§2 D3) |
| Lem B-aux-det (c) | 56–57, 83–84 | ON-T2 | fd Step 5 (l.1026); A4 (LATER) | 0 / 4 |
| Lem B-aux-chi (a) | 89–91, 97 | SHARED | core Steps 2, 6; fd Step 1 | ON (already Laurent–Massart 2000 Lemma 1) |
| Lem B-aux-chi (b) | 92, 97–100 | ON-T2 | fd Step 4 (l.980); A4 (LATER) | 0 / 5 |
| Lem B-aux-prior | 103–120 (18) | SHARED | (a) core Step 4, fd Step 5; (b) fd Step 4 and tail(c) | ON, DUPLICATE with tail (§2 D2) |
| Lem B-aux-tail | 122–139 (18) | ON-T1 (+A4 LATER) | (a) core Step 3; (b) core Step 5; (c) core Step 4 | (b) restates prior(a) |
| Lem B-aux-ridge | 141–160 (20) | ON-T1 (+A4 LATER) | core Steps 1, 2, 4, 5, 6 | ON |
| Lem B-aux-mix | 162–188 (27) | SHARED | core Step 3; fd Step 3 | ON |
| Prop B-cutoff proof | 190–201 (12) | ON-T2 | fd; A0e | re-derives tail(a)'s ratio (§2 D2) |
| Prop B-conc proof | 203–400 | SHARED (design) | design event | Z-C's block |
| Constants of the core | 408–440 (33) | ON-T1 | core only | 18 / 15 (BOOKKEEPING; $\kappa_0$) |
| **Lem B-aux-core** statement + proof | 442–682 (241) | **ON-T1 only** | A1 (I-4); A0f via B-contract; nothing later | ≈ 238 / 3 |
| Lem B-aux-transfer, proof of Prop B-contract | 684–813 | ON-T1 | — | Z-C / Z-A; flags in §2 (F1, F2) |
| Lem B-aux-fd and Props B-fd, B-fd-exp | 815–1085 (271) | ON-T2 | Thm 2 | T2 (duplicates with the core: §2 D5–D8) |
| Prop B-lb proof | 1087–1109 (23) + A0d 205–209 | **OFF** | "not used in the proofs" (A0d l.209) | T2 lead's call |

Lemma B-score (`A0c_tools.tex` 48–129, 82 lines; the closed-form marginal likelihood) is **SHARED** and also used by
LATER results. The core uses (a), (b), (f), (h); Thm 2 also uses (c), (d). Duplicates inside it: §2 D3, D4. The 3-line
remark on the shape $a_0+n/2$ (l.85–87) is OFF (TANGENT; keep only if the Writing Dept wants it).

**Lemma B-aux-core, ON vs OFF at Theorem 1's generality** (unit noise, $\kappa_0=\tfrac12$, one set of interface
constants), with 281 lines counted from l.402 to l.682 including the constants block:
- logically ON: ≈ 262 lines (93%);
- extra generality ($\kappa_0\in(0,1)$): ≈ 3 lines (1%);
- constants sharper or more explicit than needed (eight named $C_{X,i}$, $\eta_1,\eta_2,\mathsf u_{n,t}$ as named objects,
  the check of (sandwich) l.438–440, numerics 0.59, 1.17, 52, 71): ≈ 12 lines (4%);
- side remarks and navigation (l.402–406): ≈ 4 lines (1.5%).
Of the 262 ON lines, about 20 duplicate estimates also proved in Lemma B-aux-fd or B-score (§2).

### 1b. Working proof (pinned; never edited; counted for the ledger)
| File: section | Lines | Label |
|---|---|---|
| X.md header (provenance, route choice) | 1–23 | OFF (TANGENT) |
| X.md §0–§7 (constants, Lemma V(a), X1–X4, assembly) | 25–179 (155) | ON-T1 (the working form of the core) |
| X.md §8 R1–R4 (remarks on the route) | 181–195 (15) | OFF (TANGENT; "no step uses this section") |
| X.md §9 Lemma X′ (no (ND)) | 197–222 (26) | OFF-T1 (DIST-2 only; LATER if a later result uses DIST-2) |
| X.md §10 check notes | 224–234 (11) | OFF (TANGENT) |
| DIST12.md D.0, D.4 Step 1 | 12–21, 50–54 | ON-T1 (D.1–D.5: Z-C / Z-A) |
| DIST12.md D.6–D.7 (DIST-2) | 83–97 | OFF-T1 |

X.md and A0i Lemma B-aux-core are two write-ups of the **same** proof with different bookkeeping (X.md: $C_d=34$,
$C_A'=4A+6$, Step "X4(a)" through [P1] `thm:Ta` and the window proof of `lem:den`; A0i: $C_{X,1}=3A+5$, Step 3
through the inequality $\mathsf x^a/\Gamma(a)\le a\,e^{\mathsf x}$). THM1_SHORT should cite one of them (the A0i form is
the shorter; see F3).

### 1c. Lean (in the import closure of `ThmD/Proof.lean`; per paper step)
| Paper step | Lean files | Lines |
|---|---|---|
| Constants, $n_0$ | `Dist/LemmaX/Constants` 398, `Asymp` 48 | 446 |
| Setting, contrast coordinates, [P1] results | `LemmaX/Defs` 36, `Contrast` 180, `P1` 351, `P1Aux` 98 | 665 |
| Steps 1–2 (noise event, (2a)–(2c)) | `LemmaX/Noise` 428, `NoiseAux` 249, `NoiseAux2` 277 | 954 |
| Step 3 (sizes above $m$) | `SizeTail` 234, `SizeAux` 239, `DenAux` 230, `NumAux` 149, `GaussDens` 85, `ContrastMarg` 221 | 1,158 |
| Step 4 (fractional moment) | `LemmaX/Moment` | 1,369 |
| Step 5 (far small models) | `Far` 218, `FarAux` 282 | 500 |
| Step 6 (good models: $\mu$, $v$) | `Good` 621, `CondLaw` 337 | 958 |
| Step 7 and `lemmaX` | `Dist/LemmaX.lean` | 251 |
| **Lemma X subtotal** | | **6,301** |
| Posterior closed form | `Posterior/{Basic 63, ClosedForm 457, Conjugacy 71, GaussInt 168}` | 759 |
| Prior | `Prior/{Lemmas 392, ModelPrior 40, Slab 42}` | 474 |
| Probability tools | `Probability/{ChiSquare 400, Gaussian 552}` (SubExp 867: design, Z-C) | 952 |
| `dist1_good` wrapper and helpers | `Dist/Dist1.lean` 292 + `Dist1/{Noise 113, Numeric 166, Pointwise 151, Prod 90, Meas 270}` | 1,082 (part Z-A/Z-C) |

Lean labels: the whole Lemma X subtree is **SHARED in Lean**. `ThmS/FD/Frame.lean` imports `Moment`, `SizeAux`,
`NoiseAux`, `NoiseAux2`; `FD/Defs` imports `LemmaX.P1`; `ThmS/Integrate` imports `Dist1.Prod`, `Dist1.Meas`; and
`ThmS/FD/*` cite `LX.*` 85 times (`SizeTail` 26, `Frame` 27, `SizeDen` 13). Declaration-level dead weight (no use
anywhere, or outside both cones), about **170 lines**: `lem_prior_c` (Prior/Lemmas:193, 19), `lem_prior_b` (:170, 5),
`lintegral_exp_quad` (Gaussian:334, 40), `B1_1_lower_centered` (SubExp:644, 24), `stdGaussPi_map_smul` (Gaussian:87, 12),
`lem_IGint_lintegral` (Conjugacy:46, 12), `marginal_lik_lintegral` (ClosedForm:354, 14), `lintegral_exp_neg_sq`
(GaussInt:50, 12), `likG_nonneg` (ClosedForm:189, 7), `GammaMgf.of_map` (ChiSquare:334, 6), `slabMean_smul`
(Good:77, 5), `one_sub_lam` (Moment:687, 4). Cone by name matching: possible false positives from name collisions.
**Lean follows X.md, not A0i**: its Step 3 is [P1] `thmTa`/`Bev`/`lemDenRho` with the window of `DenAux`.

## 2. Audit table
Kinds: T = TANGENT, D = DUPLICATE, I = INLINE, B = BOOKKEEPING, W = WRITING, C = EXACT-CITATION.

| ID | cat / kind | location | what | proposed action | est. saving (tex; Lean) | used elsewhere / SHARED? | risk | conf |
|---|---|---|---|---|---|---|---|---|
| K1 | R3 / T | A0i 408–440, 442–455; `eq:B-aux-nX`, `eq:B-aux-sandwich` | $\kappa_0\in(0,1)$ generality; Thm 1 uses $\kappa_0=\frac12$ only (A0f "Constants", A1 (I-4)) | state the lemma for $t\le\sqrt n$; $n^{\kappa_0}\to\sqrt n$ | 3; Lean 0 (Lean already has $\kappa_0=\frac12$) | ON-T1 only. Prop B-contract (A0d 130–160) and Prop `thm:th-dist` state general $\kappa_0$: Z-A to check | none: the consumer needs $t\le\sqrt n$ only | H |
| K2 | R2 / B | A0i 408–426 | 8 named constants $C_{X,1..8}$ + $M_X$. $C_{X,3}$, $C_{X,4}$ both bound $\|P_Se\|^2$ and $x_{\lvert S\rvert}$ at level $t$; $C_{X,6}\le2C_{X,5}$; $C_{X,7}$ and $4(71+C_{X,3}+C_{X,5})$ are both $\le8(C_{X,5}+b_++36)$ | keep $C_A:=3A+5$ (G2), $C_m$ (only $n_X$), $C_P:=34C_A+3$ (absorbs $C_{X,3}$, $C_{X,4}$), $\Lambda:=32C_P+8\bar{\mathsf B}$, $C_X:=8(\Lambda+b_++36)$, $C_8$; the four checks of (sandwich) become the definition of $n_X$ | 8–10; Lean `Constants` ≈ 60–100 | ON-T1 only | low: every use re-checked at writing (list in §6 Q3) | M |
| K3 | R2 / B, W | A0i 412–440 | $\eta_1,\eta_2,\mathsf u_{n,t}$ named, then the sandwich re-derived (l.438–440) | define $n_X$ directly by the inequalities used in (2a), (2b), Step 4, Step 6; inline $\eta$ into (G1) and (2b) | 6 | ON-T1 | low | M |
| N1 | R1 / D | core notation A0i 457–475 vs fd notation A0i 821–840 | same objects ($\bar a_n$, $\mathsf e$, $\mathsf y$, $\hat b$, $\mathsf Q_S$, $\mathsf q(S)$, $\Pi(S)\le\mathsf q(S)/\mathsf q(\Sz)$, null set, measurability, $P_S\mathsf e=P_Se$) defined twice | one shared paragraph "Fixed-design notation" before Lemma B-aux-core; fd says "notation as there" | T1 −7, T2 −13 | **SHARED** (joint cell) | none | H |
| N2 | R3 / W | A0i 472–475 | four sentences on $e$ vs $\mathsf e$ | one sentence: "all column spaces and $\mu$ lie in $\one^\perp$, so every quantity below is unchanged when $e$ is replaced by $\mathsf e$" | 3 | ON-T1 | none | H |
| S2 | R2 / B, W | Step 2, A0i 496–533 | probability arithmetic (0.59, 1.17); proofs of (2a)–(2c) with arithmetic written out | compress to "$\le e^{-t}\sum_k e^{-k}$" style; keep every inequality | 6 | ON-T1 | none | H |
| S3 | R2 / W | Step 3, A0i 538–563 | $c_\sharp<52$ numerics and the $M_X\ge5+\bar{\mathsf B}$ clause written out | keep the inequality chain, drop the numeric aside (fold $\log c_\sharp$ into $C_8$) | 4 | ON-T1 | none | M |
| D1 | R1 / D | core Step 4 A0i 569–573; fd Step 5 A0i 994–1001; A1 l.484 (Prop S, OFF) | the same inequality $\mathsf q(S)\le(2p)^{\lvert\Sz\setminus S\rvert}(n+1)^{\lvert\Sz\setminus S\rvert/2}\mathsf q(S\cup\Sz)$, from prior(a), det(b), $\mathsf Q$ monotone, proved three times | state it once, as a one-line item of the prior/determinant lemma ("superset device"); cite it three times | T1 −3, T2 −5 | **SHARED** | none | H |
| D2 | R1 / D | Lem B-aux-prior 103–120 and B-aux-tail 122–139; Prop B-cutoff proof 190–201 | tail(b) is prior(a) at $k=0$ (said so in its proof); tail(c) is prior(b) plus the case $\sz=0$; B-cutoff re-derives tail(a)'s ratio $\mathsf h_{k+1}/\mathsf h_k\le\frac12$ | merge into one "Prior weights" lemma: ratio; (a) $w(k)/w(k')\le(2p)^{k'-k}$; (b) $\binom pk w(k)\le\frac23 2^{-k}$ and tails; (c) $\binom{p-\sz}j w(\sz+j)/w(\sz)\le2(j+1)^{\sz}2^{-j}$, without the 2 if $\sz\ge1$; (d) = D1. B-cutoff cites (b) | T1 −8, T2 −4; Lean `lem_prior_b`, `lem_prior_c` dead (24) | **SHARED**; A4 (LATER) cites prior and tail by letter: redirect list | none; LATER labels renumbered | H |
| D3 | R1 / D | B-score(b), (d) (A0c 52–55, 105–122) vs B-aux-det(b) (A0i 54–55, 75–82) | two proofs of monotonicity of $\mathsf D$ under adding a column: (d) by interlacing, det(b) by Schur complement | keep the interlacing proof of (d) and add its second half ($\lambda'_i\le\lambda_i$, same hyperplane argument); then $1\le\mathsf D_{S\cup\{j\}}/\mathsf D_S\le\upsilon_n(\lambda'_{k+1})\le n+1$ is a two-line consequence; det(b)'s Schur-complement proof goes | 8 | **SHARED** (B-score: Thm 2, A4, A5; det(b): A4 LATER, cite the new item) | low: the interlacing proof is in the text; adds one sentence | M |
| D4 | R1 / D | B-score(c) and first half of (f) (A0c 57–60, 123–129) vs Lem B-aux-ridge (A0i 141–160) | "$\mathsf Q$ is a penalised minimum, so $\mathsf Q_{S'}\le\mathsf Q_S$" and "$\mathsf M_S\preceq P_S$" are ridge (a), (b) at $c=1$, proved twice (completing the square twice) | move ridge (a), (b) next to B-score (as B-score's ridge item, general $c$); prove (c) and $\mathsf M_S\preceq P_S$ by "take $c=1$" | 7 | **SHARED** (+ A4 LATER refers to ridge: redirect) | none | H |
| D5 | R1 / D | core Step 3 (A0i 538–563) vs fd Step 3 (A0i 920–990) | the same estimate (size tail through Lemma B-aux-mix: Markov or expectation on $\sum_{\lvert S\rvert>m}w\,\mathsf m_{b_-}/\mathsf f$, plus a lower bound on $\mathsf m(\Sz;\mathsf y)/\mathsf f(\mathsf y)$) proved twice, with two different denominator arguments | T1 side: none (the core's 6-line $\Gamma$ argument stays). T2 side: see §5 O1 | T1 0; T2 up to −25 | **SHARED** | the fd needs an $n^{-1/2}$ factor that the core's version does not give: §5 O1 | M |
| D6 | R1 / D | core (G1) A0i 501 vs fd (G1) A0i 884 | the same $\chi^2_{n-1}$ deviation at levels $t$ and $\log n$ | none worth it (two lines each) | 0 | SHARED | — | H |
| C1 | R4 / C | core Step 6 "Variance" A0i 652–656 | "$\mathsf G=\mathsf G_1+\mathsf G_2$, $2\mathsf G_1\sim\chi^2_n$, $\mathsf G_2\preceq$ Exp" then LM: proves a two-sided Gamma$(\bar a_n,1)$ tail | cite the Gamma tail exactly (Boucheron, Lugosi and Massart 2013, §2.4: Gamma is sub-gamma; tail of their Thm 2.3) **only if** CIT-B confirms the theorem number; otherwise keep | 2 | ON-T1; Lean has `gammaMeasure_upper/lower` (ChiSquare:387–400), so Lean already does it this way | low; small gain | L |
| W1 | R3 / W | core Step 4 A0i 565–609 | correct and tight; the $\mathsf H_2$ / $\mathsf A_n$ bookkeeping restated in prose | tighter prose only | 4 | ON-T1 | none | M |
| W2 | R3 / W | core Step 5 A0i 611–635 | final sum: three inequalities in prose | compress | 3 | ON-T1 | none | M |
| W3 | R3 / W | core Step 6 A0i 637–675 | centre / scale / variance / coefficients: each correct; constants $2b_++C_{X,6}+5$, $71t$ written out | with K2, one constant $C_X$; compress | 6 | ON-T1 | none | M |
| T1 | R3 / T | A0i 1–16, 402–406 | roadmaps of the section and of Prop B-contract | keep the literature sentence (l.7–10); cut the rest | 12 | SHARED (header) | none | H |
| T2 | R3 / T | X.md §8, §10, header; §9 and D.6–D.7 | remarks, check notes, Lemma X′, DIST-2 | THM1_SHORT does not cite them (pinned files stay as they are) | 0 tex; ≈ 70 working-proof lines leave the T1 ledger | X′: check LATER (COR2G cites [X] §§2–7, l.498) | none | H |
| F1 | R3 / T | Prop B-contract proof, "General noise variance" A0i 802–812; "every $\kappa_0$" l.799 | Thm 1 applies the proposition only at $\sigma_*^2=1$, $\kappa_0=\frac12$ (A0f (R-d), A1 (I-1)) | OFF-T1: cut, or keep as a one-line remark if a LATER result applies B-contract at other $\sigma_*^2$ | 11 | Z-A / Z-C to confirm | none | M |
| F2 | R1 / D | Prop B-contract proof "bound on the good event", "probability bound" A0i 778–801 vs A1 Lemma C.3a | the same combination (size rounding to 33, $\lvert\operatorname{supp}u\rvert\le d_1$, $d_H^2\le C^2t/n$, $3e^{-t}\le e^{-t/2}$) written twice | one copy (Z-A decides which) | ≈ 20 | ON-T1 (A0f, A1) | none | H |
| F3 | R1 / D | X.md (working) vs A0i B-aux-core (paper) | two write-ups of one proof with different constants and different Step 3 bookkeeping; Lean follows X.md | THM1_SHORT cites the shortened A0i form; Lean Dept writes Lean from it (§4 L1) | — (ledger: the pinned X.md leaves the T1 citation chain) | ON-T1 | none: same proof | H |
| L2 | R1 / D | Lean `Posterior/GaussInt.lean` vs `Probability/Gaussian.lean` | `exists_orthDiag'`/`exists_orthDiag`, `quad_orthDiag'`/`quad_orthDiag`, `lintegral_exp_neg_diag`/`lintegral_exp_diag`, `…_orthDiag`: the diagonalisation machinery twice (for $e^{-q}$ and for $e^{+q/2}$) | one generic diagonalisation file | Lean ≈ 60 | SHARED | none | M |
| L3 | R1 / D | Lean `Moment.lean:1188` vs `Gaussian.lean:400` | `continuous_quad` twice | delete one | Lean 5 | SHARED | none | H |
| L4 | R4 / D | Lean `ChiSquare.lean` 261–285 vs 368–400 | `laurentMassart_upper/lower` and `gamma_upper/lower`: the same sub-gamma tail, for $\chi^2_N$ and Gamma$(\nu)$ | derive LM from the Gamma version ($\chi^2_N=2\,$Gamma$(N/2)$) | Lean ≈ 40 | SHARED | low | M |
| L5 | R4 / D | Lean `Moment.lean:589–646` (`real_rpow_add_le`, `rpow_sum_le_sum_rpow'`, `sum_rpow_le_card_mul`) | subadditivity of $x^\lambda$ ($\lambda\le1$) and Jensen: Mathlib has the subadditivity (`Real.rpow_add_le_add_rpow`, `ENNReal.rpow_add_le_add_rpow`), to be confirmed | use Mathlib | Lean ≈ 25 | SHARED | name check needed | L |
| L6 | R3 / T | Lean dead declarations (§1c) | ≈ 170 lines nothing in either cone uses | delete | Lean ≈ 170 | — | false positives possible (name cone) | M |

## 3. Same-proof shortening of Lemma B-aux-core (old ↔ new, per step)
Present lines are A0i lines; the targets are for the rewritten paper text at the same rigour. "New" names refer to K2.
| Step | Old (lines) | New (target) | What goes (kind) | Kept unchanged (role) |
|---|---|---|---|---|
| Roadmap | 402–406 (5) | 1 | roadmap (T) | — |
| Constants and $n_X$ | 408–440 (33) | 17 | $\kappa_0$ (T); $C_{X,3},C_{X,4},C_{X,6},C_{X,7}$ absorbed into $C_P,\Lambda,C_X$ (B); $\eta_1,\eta_2,\mathsf u_{n,t}$ as named objects and the re-derivation of (sandwich) (B) | $\mathsf c_A=(4A+1)/(4A+2)$; $j_t=\lceil32t/\log n\rceil$; $M_X$; $n_X$ through the same four inequalities |
| Statement | 442–455 (14) | 13 | $\kappa_0$ (T) | three-part $\mathcal U_t$; $2e^{-t/2}$ |
| Notation | 457–475 (19) | 10 | duplicate with fd (D, N1); $e$/$\mathsf e$ sentences (W, N2) | $\mathsf q(S)$, $\Pi(S)\le\mathsf q(S)/\mathsf q(\Sz)$, measurability |
| Step 1 (signal and noise; ridge sandwich, $\mathsf W_J$) | 477–494 (18) | 15 | prose (W) | the two-sided bound on $\mathsf Q_S$, $\mathsf Q_{\Sz}\le\|\mathsf e\|^2+\bar{\mathsf B}$, $0\le\mathsf Q_{\Sz}-\mathsf Q_{\Sz\cup J}\le e^\top\mathsf W_Je+3\bar{\mathsf B}$ |
| Step 2 (event $\mathcal G_t$: (G1)–(G3); (2a)–(2c); partition $\mathcal M_1..\mathcal M_4$) | 496–537 (42) | 35 | numerics (B, S2); prose (W) | same three events, same levels, same four classes |
| Step 3 ($\mathcal M_1$: Markov on $\mathsf H_t$, mixture, $\Gamma$ inequality) | 538–563 (26) | 21 | $c_\sharp<52$ aside (B, S3) | same event $\mathcal H_1$, same bound |
| Step 4 ($\mathcal M_2$: superset device, fractional moment, (ND), Jensen, geometric sum, Markov at power $\mathsf c_A$) | 565–609 (45) | 39 | superset inequality cited from the merged prior lemma (D, D1); prose (W, W1) | same $\mathsf Y_t$, $\mathsf A_n$, $\mathcal H_2$, same exponent $-\frac14$ |
| Step 5 ($\mathcal M_3$: lost signal $\mathsf d_S>\Lambda t$) | 611–635 (25) | 21 | constants (B); prose (W, W2) | same deterministic bound on $\mathcal G_t$ |
| Step 6 ($\mathcal M_4$: centre, scale, variance, coefficients) | 637–675 (39) | 32 | constants absorbed (B, W3); optionally the Gamma split (C1) | same conditional laws (B-score(h)), same two conditional events |
| Step 7 (conclusion) | 677–682 (6) | 6 | — | $7e^{-t}\le e^{-t/2}$; $6e^{-t}\le2e^{-t/2}$ |
| **Total** | **281** | **≈ 210** | **≈ −70 lines ≈ −1.15 pp (−25%)** | skeleton, events, classes, main lemmas unchanged |

**Auxiliary lemmas on the T1 path** (old → target): roadmap 1–16 (16 → 6, T); det(a), (b) (30 → 20, D3); chi(a) (6 → 6;
it is already an exact citation); prior + tail (36 → 26, D2, with D1 added); ridge (20 → 20, moved next to B-score, and
B-score loses 7 lines, D4); mix (27 → 23, W). Total ≈ 135 → ≈ 101 on the T1 side (+ 7 in B-score), and det(c), chi(b)
stay as T2 items.

**Block total.** T1-side paper ≈ −110 lines ≈ **−1.8 pp** (core −70, auxiliaries and B-score −40); flags for
neighbours: F1 −11, F2 ≈ −20 (Z-A / Z-C); T2 side (if co-signed): N1 −13, D1 −5, D2 −4, B-lb −28 (OFF). Lean: ≈ −300
for certain (L2–L6 plus `Constants`), and ≈ −450 more SHARED if §4 L1 is taken.

## 4. Top cuts (largest safe savings, in order)
1. **K1 + K2 + K3 (BOOKKEEPING, TANGENT): one constants block at $\kappa_0=\frac12$**, five constants in place of nine,
   $n_X$ defined by the inequalities used. ≈ −17 tex; Lean `Constants.lean` ≈ −60 to −100. T1 only.
2. **N1 + N2 (DUPLICATE, WRITING): one fixed-design notation paragraph** shared by Lemma B-aux-core and Lemma B-aux-fd.
   −10 (T1), −13 (T2). SHARED: needs the T2 co-sign.
3. **D2 + D1 (DUPLICATE): one prior-weight lemma**, including the superset device used three times. −11 (T1), −9 (T2);
   Lean −24 (dead) and simpler call sites. SHARED; A4 (LATER) gets a redirect.
4. **D3 + D4 (DUPLICATE): B-score proves each $\mathsf D$ and $\mathsf Q$ monotonicity fact once** (interlacing for
   $\mathsf D$; ridge item for $\mathsf Q$, $\mathsf M_S\preceq P_S$). ≈ −15. SHARED (B-score is used by Thm 2 and LATER).
5. **Writing pass on Steps 2–6 (S2, S3, W1–W3)**, no change of any event or estimate. ≈ −28. T1 only.
Then: T1 roadmaps (−12), and the neighbours' F2 (≈ −20) and F1 (−11).

**Lean handoff hints (for CP-B, not proposals for the paper).**
- L1: Lean's Step 3 follows X.md ([P1] `thmTa`, `Bev`, `lemDenRho` with the window in `DenAux`, 230 lines). The
  paper's Step 3 (A0i 538–563) reaches the same bound through $\mathsf x^a/\Gamma(a)\le a\,e^{\mathsf x}$ and needs no window,
  no $c_{\rm IG}$ and no `thmTa`. Writing the Lean from the shortened paper text would drop `DenAux` and most of the
  `P1` [P1] wrappers: ≈ −350 Lean on T1's side. `ThmS/FD/SizeTail` uses `LX.thmTa` and `LX.lemNum`, so this is
  SHARED in Lean.
- L2–L6 as in the table.

## 5. Owner options (route changes; listed, not developed, not adopted)
- **O1 (Thm 2 side, one denominator for both theorems).** Replace fd Step 3's window proof of
  $\mathsf m_{b'_+}(\Sz;\mathsf y)\ge c\,\mathsf D_{\Sz}^{-1/2}n^{-1/2}\mathsf f(\mathsf y)$ (A0i 940–972, ≈ 30 lines) by the core's
  $\Gamma$-inequality argument, sharpened by $\Gamma(a+1)\ge e^{-1}\sqrt a\,(a/e)^a$ (three elementary lines:
  integrate $u^ae^{-u}$ over $[a,a+\sqrt a]$) to obtain the $n^{-1/2}$ factor. Then one shared lemma serves both Steps 3.
  Saving ≈ −25 tex (T2), Lean ≈ −450 (`ThmS/FD/SizeDen` 344, `DenAux` 230, against one new ≈ 120-line lemma). It
  replaces a proof on the T2 side, so it is the owner's call (or the T2 lead's, if they count it as removing a
  duplicated estimate).
- **O2 (one ratio bound instead of four classes).** Bounding all $S$ by $\mathsf q(S)/\mathsf q(\Sz)$ summed by size
  does not work at the same rate. The first-moment bound gives no Occam factor (X.md R1), so the classes $\mathcal M_1$
  (mixture) and $\mathcal M_2$ (fractional moment with (ND)) cannot be merged. Far models ($\mathcal M_3$) need the good
  event at level $t$. Not a viable shortening; no saving claimed.
- **O3 ($v$ through the ratio).** The $v$ clause is a statement about the conditional posterior given $S$ (inverse
  gamma). No ratio argument gives it. Not viable.
- **O4 (size clause at $m_n(t)$).** Deleting Step 4 (≈ 45 lines, Lean `Moment` 1,369) would leave a size clause of
  order $t$, not $t/\log n$. That changes the signed $C_1M$ clause, and through $d_1$ the transfer rate. Forbidden;
  listed only to size Step 4.
- **O5 (unify the core's fractional moment with the fd's truncated moment).** The two use different design conditions
  ((ND) versus (F$_w$)) and give different rates ($n^{-1/4}$ versus $(\log n/n)^{1/2}$ per variable). Not a
  same-proof merge.

## 6. Open questions for the lead
1. **Joint cell (T2 co-sign):** N1 (shared notation), D1/D2 (one prior-weight lemma, superset device), D3/D4
   (B-score and ridge, det(b)). All SHARED; none changes Theorem 2's argument. O1 is the only T2-side route change.
2. **$\kappa_0$ and $\sigma_*^2$ in the statements of Prop B-contract and Prop `thm:th-dist`** (A0d, A0a): Z-A should
   confirm that nothing (A0f, A1, LATER) uses $\kappa_0\ne\frac12$ or $\sigma_*^2\ne1$ there. COR2G re-runs Lemma X on its
   own (A4 part 1, ≈ l.400–605; [X] §§2–7) and is not affected by the paper rewrite. It stays a LATER duplicate for the
   redirect list.
3. **K2 constants:** at writing, re-check the five places where $C_{X,3}$, $C_{X,4}$, $C_{X,6}$, $C_{X,7}$ enter (2c), Step 5
   (the $\frac14$ margin), Step 6 (centre, scale, the $71t$ term), with $C_P$, $\Lambda$, $C_X$ as defined in K2.
4. **C1:** CIT-B to confirm the exact theorem number for the Gamma tail (BLM 2013) before C1 is used; otherwise drop C1.
5. **F3:** THM1_SHORT should cite the shortened A0i core rather than the pinned X.md. Confirm this is acceptable
   (the same proof; X.md stays pinned for COR2G).
