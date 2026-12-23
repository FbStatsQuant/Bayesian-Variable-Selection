# Old ↔ new correspondence: signed THM2.md ↔ THM2_SHORT.md (checkpoint CP-B)

**This table is for `THM2_SHORT.md` v1.1, frozen at commit 98db3b49** (re-checked 2026-12-09; the v1 table was for e26669cb).

**Result (v1.1, commit 98db3b49; F7 check applied 2026-12-09):** 113 rows: kept verbatim 47, kept compressed 40, inlined 8, moved 8, cut as tangent 9, proved by citation 1. Events: none changed. Thresholds: none changed (three exact rewordings: #14, #16, #17; #7 same threshold $n\ge3$, re-derived arithmetic). Frozen constants: none changed; intermediate $e^{\rho_n}$, $+\rho_n$ read $e$, $+1$ (same threshold $\rho_n\le1$, applied earlier in C.4(d); lead confirmed bookkeeping within the rule).

Author: Opus seat W3-C, Team T2. Signed = `Theory_work/Dept/t2/THM2.md`. Short = `Theory_work/Dept/short/t2/THM2_SHORT.md` v1.1.
**All line numbers are lines of these two files** (s. = signed, n. = short). Lean names and file:line come from
`check/LEAN_DECLS.md` (paths relative to `Lean/SmcBvs/`).

**How this was checked.**
- *Offsets.* The §3–Part B text of `write/PART_AB.md` (from "## 3.") is byte-identical to n.125–390 (n = AB line + 121). The text of
  `write/PART_CD.md` (from "### Part C") is byte-identical to n.392–725 (n = CD line + 391, as the lead said). §1–§2 of the short
  are byte-identical to s.20–125 (s = n + 1). Section starts: §3 n.125, §4 n.140, Part A n.159, Part B n.256, Part C n.392,
  Part D n.624, §5 n.726.
- *Renumbering.* The v1 numbers were carried to v1.1 through a line alignment of the two versions (`git show e26669cb:` against
  the file at 98db3b49 = HEAD; the diff agrees with `check/DIFF_v1_v11.patch`). Every row was then re-opened in v1.1: the first and
  last line of each short range were printed and checked against the item, and the rows touched by the diff were re-read in full.
- *Kinds.* Rows marked "kept verbatim" were checked against v1.1 (F7's independent check `check/CORRESPONDENCE_CHECK.md` verified all 113 rows word by word; row 68 was reclassified from verbatim to compressed, display to inline, and rows 69, 70, 84, 87, 88 were relabelled per F5–F6).
- *Lean.* All 147 Lean name/file:line pairs of `LEAN_DECLS.md` were checked by script against `Lean/SmcBvs/` of this checkout:
  each name occurs at the line given. Nothing was built.

Kinds: **kept verbatim** / **kept, compressed** (same content and argument; what changed is named) / **inlined into X** /
**moved to X** / **cut as tangent** / **proved by citation**.

## Table 1. Old ↔ new, every main step (order of the signed proof)

| # | signed item | THM2.md lines | in the short proof | THM2_SHORT.md lines | kind | Lean declaration(s) |
|---|---|---|---|---|---|---|
| 1 | §3 organisation, steps 1–4 | 128–139 | §3, first paragraph | 127–132 | kept, compressed: same four steps, events, constants. Cut: "$m^\sharp_n=O(\log n)$", "with constants that depend only on the class", and the lemma and step lists | none (whole proof: `SmcBvs.thm_th_select` `ThmS/Proof.lean:64`) |
| 2 | §3 "The one difference from [PF]" | 141–145 | — | — | cut as tangent | none |
| 3 | §3 "Where each assumption enters" | 147–151 | same paragraph | 134–138 | kept, compressed: B.4 removed (A6, A7′(a) now "Lemma B.5(ii)"); A3 gains "(iv) (through Lemma A.5(d))" and "Part C (union bounds, Lemma A.5(d))"; "Steps 1, 3, 4" → "Steps 1–4" (Steps 2–3 merged) | none |
| 4 | §4 Plan | 155–159 | Plan | 142–147 | kept, compressed: the three parentheses listing contents are cut; "§8" → "§5"; "Every lemma is proved here" now excepts the two tail bounds of C.1(a) (cited); new sentence on the vacant numbers A.7, B.4, B.5(v), C.5, C.8, C.9 | none |
| 5 | Standing notation | 161–169 | Standing notation | 149–157 | kept verbatim | none |
| 6 | Lemma A.1 (slab integral), statement and proof | 173–185 | Lemma A.1 | 161–173 | kept verbatim | `lem_slab_lintegral` `Posterior/ClosedForm.lean:73`; `lem_IGint` `Posterior/Conjugacy.lean:24`; `lintegral_exp_neg_quad` `Posterior/GaussInt.lean:117` |
| 7 | Lemma A.2 (closed form, Δ0), statement and proof | 187–197 | Lemma A.2 | 175–185 | kept, compressed: last sentence of the proof (s.197, "The shape $\nu=a_0+n/2$ …") cut | `LX.post_model_eq` `Dist/LemmaX/P1.lean:48`; `joint_lintegral` `Posterior/ClosedForm.lean:404` |
| 8 | identity of the two descriptions of the prior | 199–200 | same | 187–188 | kept verbatim | none (Lean defines the prior by the weights: `wPrior`, `varpi`, `modelPrior` `Prior/ModelPrior.lean:20,26,38`) |
| 9 | Lemma A.3 (invariance) | 202–208 | Lemma A.3 | 190–196 | kept verbatim | `postProb_affineY` `Scale/Basic.lean:181`; `iidLaw_affine` `Scale/Basic.lean:336` |
| 10 | Lemma A.4 (a)–(d), statement | 210–216 | A.4 (a)–(d) | 198–204 | kept verbatim | (a) `Qscore` `LinAlg/SpectralCore.lean:40`, `Qscore_eq_J_at_min` :173; (b) `Msmooth_le_scaled_proj` :358; (c) `Msmooth_ge_proj_of_lambdaMin` :662, `Msmooth_ge_proj_of_gram` :604; (d) `Qscore_antitone_cols` :518 |
| 11 | Lemma A.4 (e), statement | 217–219 | A.4 (e) | 205–206 | kept, compressed: "$D'/D\le(n+1)^j$" → "$1\le D'/D\le(n+1)^j$"; "$D'$ is its determinant ratio" → "with determinant ratio $D'$" | `Dfac_eq_prod` `LinAlg/SpectralDet.lean:392`, `Dfac_le_pow_card` :433, `Dfac_ratio_le` :470, `Dfac_ratio_ge_lambdaMin` :499, `Dfac_ge_of_subset` :326 |
| 12 | Lemma A.4, proof | 221–233 | A.4, proof | 210–222 | kept verbatim except (e), n.221–222: "$\ge f(g)^j$" → "which is at least 1, and at least $f(g)^j$ under the floor" | as rows 10–11 |
| 13 | paragraph "Applied to $\mathsf A=X_S$ …" | 235–236 | last, unlettered item of A.4 | 207–208 | moved to the statement of A.4, compressed: "(d), (e) apply to $S\subseteq T$ …", and (n.208) the conclusion $Q_T\le Q_S$, $1\le D_T/D_S\le(n+1)^{\lvert T\rvert-\lvert S\rvert}$ written out "with equality when $T=S$" | `Dfac_ge_of_subset` :326; `Qscore_antitone_cols` :518 |
| 14 | Lemma A.5 (a)–(d), statement | 238–245 | A.5 (a)–(d) | 224–232 | kept verbatim; one sentence added to (d) (n.231–232, row 16) | (a) `wPrior_ratio_le` `Prior/Lemmas.lean:381`; (b) `qPrior_succ_mul` :70, `qPrior_le_pow` :103; (c) `lem_prior_e` :364; (d) `mcut` `Design/B2.lean:32`, `msharp` `ThmS/FD/Defs.lean:42`, `prior_tail_msharp` `ThmS/FD/SizeTail.lean:98`, `window_min_le` `Design/B2.lean:140` |
| 15 | Lemma A.5, proof | 247–255 | A.5, proof | 234–243 | kept verbatim; proof of the added sentence appended (n.242–243) | as row 14 |
| 16 | bound $s_0+m^\sharp_n\le\dots$ in the proof of B.5(iv); "$m^\sharp_n+s_0\le C_m\log n$, $C_m:=\dots$" after C.3 | 411–412; 553 | A.5(d), last sentence and its proof | 231–232; 242–243 | moved to A.5(d): stated once, rounded form $C_m\log n$, same $C_m$ | `msharp_add_le` `ThmS/FD/Frame.lean:187` |
| 17 | Lemma A.6 (summaries) 1–3, statement and proof | 257–265 | Lemma A.6 | 245–254 | kept verbatim (plus the parenthesis of row 18) | (1) `postProb_model_sub_le` `ThmS/Summaries.lean:90`; (2) `hpm_mpm_of_half` :129; (3) `one_sub_pip_le` :155 |
| 18 | paragraph "For a data set with a defined posterior …" (extension by zero) | 267–269 | parenthesis in the statement of A.6 | 246–247 | moved to the statement of A.6, compressed | none |
| 19 | Lemma A.7 (rate lower bound), statement and proof | 271–279 | Step 8, *Note 3* | 700–708 | moved to Step 8, verbatim; number A.7 kept | none |
| 20 | Part B opening; $c_1$, $c_2$ | 283–285 | same | 258–260 | kept verbatim | none separately ($c_1$ in `B1a_prob`, $c_2$ in `E2_of_net`) |
| 21 | Lemma B.1 (i)–(iv), statement and proof | 287–298 | Lemma B.1 | 262–273 | kept verbatim | (i) `tail_ge` `Probability/SubExp.lean:200`, `tail_abs` :214; (ii) `lintegral_pow_le` :297; (iii) `one_le_of_subG_sq` :580 (`B1a_one_le` `Design/B1.lean:207` unused); (iv) `B1_1_upper` :597, `B1_1_lower` :613 |
| 22 | Lemma B.2 (sample variances, $\mathcal E_1$) | 300–311 | Lemma B.2 | 275–286 | kept verbatim | `B1a_col` `Design/B1.lean:134`, `B1a_prob` :188; `E1` `Design/B2.lean:273` |
| 23 | Lemma B.3, statement ($\mathcal E_2(q)$) | 313–317 | Lemma B.3 | 288–292 | kept verbatim | `E2_of_net` `Design/B2.lean:583`; `Edes_prob_sample` `Design/LDes.lean:509` |
| 24 | B.3 proof, *Reduction* (kernel, Moore–Penrose root) | 319–329 | same | 294–304 | kept verbatim | `Qemp_lower_of_net` `Design/B2.lean:530` |
| 25 | B.3 proof, *One direction* | 331–340 | same | 306–315 | kept verbatim | `B2_lower_tail`, `B2_upper_tail`, `B2_shifted_moments` `Probability/SubExp.lean:736,752,776` |
| 26 | B.3 proof, *Net* | 342–347 | same | 317–322 | kept verbatim | `exists_netQ` `Design/B2.lean:498`; `exists_net` `LinAlg/Net.lean:82`, `net_lower` :131, `quad_lower_of_net` :186 |
| 27 | B.3 proof, *Union bound* | 349–352 | same | 324–327 | kept verbatim | `E2_of_net` `Design/B2.lean:583` |
| 28 | Lemma B.4 (SNR, floor on $S_0$), statement and proof | 354–360 | proof of B.5(ii), first two sentences | 358–360 | inlined into the proof of B.5(ii), at unit noise ($\sigma_*=1$); "$\sum b_j^2\le\bar\kappa/\varphi^2$" not displayed | none (bypassed, route R1: `BR_E` `Design/BR.lean:62`) |
| 29 | B.5 statement: setting, $q_n$, $\mathcal A_n$, $M_E,\varphi_0,g_0,c$, $n_B$, the fixed $n$ | 362–368 | same | 329–335 | kept verbatim | `ldes_window` `Design/BR.lean:408`; `Cq` `Design/B2.lean:25` |
| 30 | B.5 (o) | 369 | (o) | 336 | kept verbatim | `ldes_window` `Design/BR.lean:408`, `EdesPlus_prob_sample5` `Design/BR.lean:277`, `exists_onset_design` `ThmD/Numeric.lean:77` |
| 31 | B.5 (i)–(iv), statements | 371–377 | (i)–(iv) | 338–344 | kept verbatim | (i) `B1b_retained`, `B1b_pret`, `B1b_theta_ne_zero_iff` `Design/B1.lean:241,249,253`, `card_le_qwin` `Design/BR.lean:352`, `PD.card_union_le_qwin` `ThmS/Design.lean:145`; (ii) `BR_E` `Design/BR.lean:62`; (iii) `PD.gram_floor_one` `ThmS/Design.lean:29`; (iv) `gram_floor` `Design/B2.lean:334` via `ND_of_Edes` :792 |
| 32 | B.5 (v), statement | 378 | (vi), first sentence | 345 | inlined into (vi), still for every $j$ | `PD.design_step` `ThmS/Design.lean:191` |
| 33 | B.5 (vi), (vii), statements | 379–383 | (vi), (vii) | 345–350 | kept verbatim | (vi) `PD.design_step` `ThmS/Design.lean:191`, `c0sel_lt_of_Csel_lt` `ThmS/Consts.lean:32`; (vii) none (not needed in Lean) |
| 34 | proof of (o) | 385–387 | same | 352–354 | kept verbatim | as row 30 |
| 35 | proof of (i) | 389–390 | same | 356 | kept, compressed: "Lemma B.2 and A3 ($p\ge2$)" in place of "Lemma B.2 gives $p_{\rm ret}=p$ ($\ge2$ by A3) and $\operatorname{supp}\theta^*=S_0$" | as row 31 (i) |
| 36 | proof of (v) | 392 | proof of (vi), first sentence | 383 | inlined into the proof of (vi); "for every $j$" added | `PD.design_step` |
| 37 | proof of (ii) | 394–396 | proof of (ii) | 360–363 | kept verbatim after B.4's proof (row 28); the citation "Lemma B.4" removed, "Now" added | `BR_E` `Design/BR.lean:62` |
| 38 | *An identity*, (B.1) | 398–403 | same | 365–370 | kept verbatim except $\tilde u_T^\top\Gamma_T\tilde u_T$ for $\tilde u^\top\Gamma_T\tilde u$ (n.368, subscripts only); display (B.1) as signed | inside `gram_floor` `Design/B2.lean:334` and `PD.gram_floor_one` `ThmS/Design.lean:29` |
| 39 | proof of (iii): size of $T$ | 405–407 | *Size check for (iii) and (iv)*, first claim | 372–375 | kept, compressed: one check for (iii) and (iv) with new arithmetic ($h:=\log n/\log2$); re-derived, correct (§6.4, fifth bullet, n.372–375) | inside the declarations of row 31 (iii) (no separate row in LEAN_DECLS) |
| 40 | proof of (iii): floor | 408–409 | (iii) | 377–378 | kept verbatim | `PD.gram_floor_one` |
| 41 | proof of (iv): size of $T$ | 411–415 | *Size check*, second claim (with A.5(d), row 16) | 372–375 | kept, compressed (as row 39); "the difference … is positive" cut | `msharp_add_le` `ThmS/FD/Frame.lean:187`; `gram_floor` |
| 42 | proof of (iv): floor | 415–416 | (iv) | 380–381 | kept verbatim | `gram_floor` via `ND_of_Edes` |
| 43 | parenthesis "(Only the size clipped at $p$ is used …)" | 416–417 | — | — | cut as tangent | none |
| 44 | proof of (vi) | 419–423 | proof of (vi) | 384–387 | kept verbatim except "By (v), $\varphi_0^2=\dots$" → "Then, as $\varphi_0^2=\dots$" | `PD.design_step`; `c0sel_lt_of_Csel_lt` |
| 45 | proof of (vii) | 425–427 | same | 389–390 | kept, compressed: $X=CX^rD_x^{-1}$, $\theta^*=D_x\beta^*$ not repeated | none |
| 46 | closing paragraph (dependence of the constants; A4 enters (o) only) | 429–430 | — | — | cut as tangent | none |
| 47 | Setting of Part C: constants, $L_*$, $C_*$, $j_0$, class, (E), (F$_\lambda$), (F$_w$) | 434–441 | Setting of Part C | 394–401 | kept verbatim | `FDClass` `ThmS/FD/Defs.lean:47`; `Lstar` :39 |
| 48 | $\mathcal X^{\rm BM}_n$; data; posterior; noise; null event | 443–447 | same | 403–407 | kept, compressed (wording); the null-event sentences of s.464–465 and s.657 folded in here | `BM` `ThmS/FD/Defs.lean:65` |
| 49 | $J^{\rm samp}$, $Z^{\rm(iv)}$, $Z^{\rm(i)}$; Borel remark | 448–450 | same | 408–410 | kept verbatim | `Jsamp` `ThmS/FD/Defs.lean:61`, `Ziv` :69, `Zi` :74 |
| 50 | **Theorem FD** (statement; both loss bounds) | 452–454 | Theorem FD | 412–414 | kept verbatim | `thmFD` `ThmS/FD/Main.lean:354`; `PD.FDConclusion` `ThmS/Integrate.lean:41` |
| 51 | convention "for $n\ge n_0$", "$n_0\ge16$" | 456–457 | same paragraph | 416–418 | kept, compressed: duplicate "$n_0\ge16$" dropped (already in the signed $n_0$ list, s.652); "$n_0$ is enlarged finitely many times" replaced by "the conditions that define $n_0$ are listed once, before the proof of Theorem FD" (n.417–418) | none |
| 52 | Contrast coordinates | 459–466 | same | 420–426 | kept, compressed: "Throughout Part C we work off the null event, so $s_y>0$ and $b>0$" folded into the Setting and "$b:=b_0s_y^2>0$" | frame `ThmS/FD/Frame.lean:46–126` |
| 53 | score ratio (C.1), also outside $\Omega$ | 466–467 | (C.1) | 426–427 | kept verbatim | `lr_eq` `ThmS/FD/Frame.lean:293`, `postProb_le_sum_lr` :322; `LX.ell_ratio_eq` `Dist/LemmaX/Moment.lean:460` |
| 54 | $J(S)$, $J'(S)$, $S'$, superset, underfitting, $\eta_n$, $C_A$, $\tau_j$ | 468–470 | same | 428–430 | kept verbatim | frame `ThmS/FD/Frame.lean:46–126` |
| 55 | Lemma C.1, statement (a), (b) | 472–475 | Lemma C.1 | 432–435 | kept, compressed: "an integer $d\ge1$" and "if $d\le d'$ are integers" (the cited bound is for sums of squared normals; every use is at an integer rank) | (a) `chi_upper` `ThmS/FD/Chi.lean:62`; (b) `chi_trunc` :83 |
| 56 | C.1 proof of the two tails of (a) (mgf, Chernoff) | 477–481 | proof of C.1(a), first sentence | 437–439 | proved by citation: Laurent and Massart (2000), *Ann. Statist.* 28, §4.1, p. 1325, (4.3), (4.4), "with $D=d$" (decision D6) | `chi_upper` from `laurentMassart_upper` `Probability/ChiSquare.lean:261` |
| 57 | C.1 proof: $2\sqrt{dx}\le d+x$, monotonicity in $d$, (b) | 481–483 | same | 439–441 | kept verbatim | `chi_trunc` `ThmS/FD/Chi.lean:83` |
| 58 | Lemma C.2, statement | 485–490 | Lemma C.2 | 443–447 | kept, compressed: stated at $m=m^\sharp_n$ only (signed: every $0\le m\le K$); three-term bound, $b_\pm$, $\kappa$, $\bar\rho$, $c'_{\rm IG}$, $c_{\rm den}$, $C_T$ unchanged | `sizeTail_msharp` `ThmS/FD/SizeTail.lean:282`; general $m$: `sizeTail_general` :154 |
| 59 | C.2 proof, *Contrast marginals*, (C.2) | 492–497 | same | 449–455 | kept, compressed: "By Lemma A.1 ($a=N$, …) and the gamma integral in the proof of Lemma A.2 ($\mathfrak a=0.51+N/2=\nu$, $\mathfrak b=b'+Q^c_S(x)/2$)" for "By Lemma A.1 … because $0.51+N/2=\nu$"; $Q^c_S(x)$ written out; $w$ in place of $\varpi$ | within `sizeTail_general` :154; `prior_tail_gen` :57 |
| 60 | C.2, *Envelope*, (C.3) | 498–501 | same | 456–459 | kept, compressed: (C.3) with $w(\lvert S\rvert)$, $w(s_0)$ in place of $\varpi$ | `LX.thmTa` `Dist/LemmaX/P1.lean:109` |
| 61 | C.2, *Scale event* | 502–506 | same | 460–464 | kept verbatim | `SG_bad_le` `ThmS/FD/SizeScale.lean:82`, `SG_imp` :57 (Lean route R2: exponential tails, not Chebyshev) |
| 62 | C.2, *Numerator* | 507–509 | same | 465–467 | kept, compressed: $E_e\mathsf N_{\mathcal E}=\sum_{\mathcal E}w(\lvert S\rvert)$ | `LX.lemNum` `Dist/LemmaX/P1.lean:216` |
| 63 | C.2, *Denominator*, (C.4) | 510–519 | same | 468–477 | kept verbatim except $\theta^{*\top}_{S_0}(G_{S_0}+I)\theta^*_{S_0}$ for $\theta^{*\top}(G_{S_0}+I)\theta^*$ (n.468, subscripts only) | `den_sign` `ThmS/FD/SizeDen.lean:284`, `den_win` :172, `win_pt` :89 |
| 64 | C.2, *Assembly* | 520–525 | same | 478–484 | kept, compressed: only $m=m^\sharp_n$; $\sum_{\mathcal E}w=w(s_0)R_{m^\sharp_n}$ | `sizeTail_msharp` :282; `prior_tail_msharp` `ThmS/FD/SizeTail.lean:98` |
| 65 | The good event: $\chi^2_J$, $N_S$, $V_S$, (G1)–(G4) | 527–535 | same | 486–494 | kept verbatim | `G1`, `G2`, `G3`, `G4`, `Good` `ThmS/FD/GoodDefs.lean:25,29,34,39,44`; `measurableSet_good` :51 |
| 66 | Lemma C.3 and proof | 537–547 | Lemma C.3 | 496–506 | kept verbatim | `good_bad_le` `ThmS/FD/Good.lean:21`; `g1_bad_le` `ThmS/FD/GoodG12.lean:131`, `g2_bad_le` :155, `union_chi_le` :60; `g3_bad_le` `ThmS/FD/GoodG34.lean:26`, `g4_bad_le` :114 |
| 67 | remark "(G4) is where $C_*$ comes from" | 549 | — | — | cut as tangent | none |
| 68 | sequence $\delta_n$ | 551–552 | paragraph after C.3 | 508 | kept, compressed (display to inline; same formula) | none in LEAN_DECLS (Lean `deltaN` `ThmS/FD/Frame.lean:103` is the $p$-free form, i.e. $\bar\delta_n$) |
| 69 | sequence $\delta''_n$ | 552 | not named; its bound is $n_0$ condition 6 (n.590), used in C.4(c) (n.526) | 526, 590 | kept, compressed (name removed; its $n_0$ condition applied in C.4(c)) | none in LEAN_DECLS (Lean `delta2N` `ThmS/FD/Frame.lean:107`) |
| 70 | sequence $\rho_n$ | 552 | not named; $\frac{8(M+1)}{N\varphi_0^2}$ in C.4(d); "$e$" and "$+1$" where the signed text has $e^{\rho_n}$, $+\rho_n$ | 516, 528, 591 | kept, compressed (name removed; its $n_0$ condition applied in C.4(d)) | none in LEAN_DECLS (Lean `rhoN` `ThmS/FD/Frame.lean:111`) |
| 71 | $C_m$; "bounded by sequences that tend to 0 …" | 553–555 | $\bar\delta_n$ and its limit | 508–509 | kept, compressed: $C_m$ moved to A.5(d) (row 16); $\bar\delta_n$ named; $\delta''_n$, $\rho_n$ not named; cut: that $\delta''_n$, $\rho_n$ are bounded by sequences tending to 0 depending only on $(s_0,A,M,\varphi_0)$, and "thresholds such as … are put in $n_0$" (read off n.590–591; nothing later needs them) | `msharp_add_le` `ThmS/FD/Frame.lean:187` |
| 72 | Lemma C.4(a) | 557–558, 564–565 | C.4(a) | 511–512, 518–519 | kept verbatim except "(when $Cy^r\ne0$)" dropped (covered by the Setting, n.406–407) | `onGood_a` `ThmS/FD/OnGood.lean:163` |
| 73 | Lemma C.4(b) | 559, 565–566 | C.4(b) | 513, 519–520 | kept verbatim; proof adds "$\delta_n\le\bar\delta_n\le\frac12$" | `onGood_b` :196 |
| 74 | Lemma C.4(c) | 560–561, 566–572 | C.4(c) | 514–515, 520–526 | kept, compressed: "$N/2\le E_n\le2N$" for "$N(1-\delta_n)\le E_n\le N(1+\delta''_n)$"; same proof | `onGood_c` :231, `onGood_En` :288 |
| 75 | Lemma C.4(d) | 562, 572–573 | C.4(d) | 516, 526–528 | kept, compressed: hypothesis "$B\ge N/2$" for "$B\ge N(1-\delta_n)$" (the signed proof uses only $B\ge N/2$); conclusion "$\le\frac{8(M+1)}{N\varphi_0^2}\le1$" for "$\le\rho_n$" | `onGood_d` :313 |
| 76 | Lemma C.5 (one superset), statement | 575–577 | display in the proof of C.6(a); $\upsilon_n$ in the paragraph before C.6 | 530; 541; 550 | inlined into the proof of C.6(a): quantifiers at n.541, the bound for one superset at n.550, "$+1$" for "$+\rho_n$"; $\upsilon_n$ defined before C.6 | `superset_ratio` `ThmS/FD/Super.lean:288` |
| 77 | Lemma C.5, proof (determinant, numerator, denominator) | 578–585 | proof of C.6(a), first part (determinant, numerator, denominator) | 541–550 | inlined into the proof of C.6(a), same proof; "$\ge N/2$" added to the denominator bound; "$+1$" for "$+\rho_n$" | `superset_ratio` :288, `fd_det_part` :221, `fd_score_part` :245, `fd_tdiff` :269 |
| 78 | $\epsilon_n$, bound on $\upsilon_n-1$ | 587–588 | paragraph before Lemma C.6 | 530–532 | kept, compressed: signed text kept; the definition of $\upsilon_n$ (from the statement of C.5) moved in front, "for $n$ with $\bar\delta_n\le\frac12$" | none in LEAN_DECLS (Lean `epsN` `ThmS/FD/Frame.lean:118`) |
| 79 | Lemma C.6, statement | 590–595 | Lemma C.6 (superset sums) | 534–539 | kept, compressed: signed $\Upsilon_n$, $q_n$, $c_q$, $K_{s_0,j_1}$, $\Xi_j$; "$e$" for "$e^{\rho_n}$" in (a); one clause added: this $q_n$ is not the window of Lemma B.5 | (a) `superset_sum_le` `ThmS/FD/Super.lean:363`; (b) `ups_expect` `ThmS/FD/SuperExp.lean:157`, `qN_le_rN` :44, `fd_prior_count` :85; `qN` `ThmS/FD/Frame.lean:121` (**signed** $q_n$, §6.1 D1) |
| 80 | Lemma C.6(a), proof | 597–598 | proof of C.6(a), last part | 551–553 | kept, compressed: "Insert this into the display" for "Insert into Lemma C.5" | `superset_sum_le` :363 |
| 81 | Lemma C.6(b), proof | 599–602 | proof of C.6(b) | 554–557 | kept verbatim | `ups_expect`, `qN_le_rN`, `fd_prior_count` |
| 82 | Lemma C.7(a) | 604–605, 608–610 | C.7(a) | 559–560, 563–565 | kept verbatim | `under_ratio_crude` `ThmS/FD/Under.lean:183`, `under_ratio_crude'` :204 |
| 83 | Lemma C.7(b), statement | 606–607 | display in the proof of C.7(b) (end of *Fit*) | 565–566; 576 | inlined into the proof of C.7(b); "$+1$" for "$+\rho_n$" | `under_ratio_good` `ThmS/FD/Under.lean:225` |
| 84 | Lemma C.7(b), proof | 610–618 | proof of C.7(b), *Fit* | 567–576 | kept, compressed (now the *Fit* stage of C.7(b)); both sign cases kept; "$E_n\le2N$" from C.4(c) | `under_ratio_good` :225, `u_score` :73 |
| 85 | Lemma C.8(a) (signal), statement and proof | 620–622, 626–628 | proof of C.7(b), *Signal* | 577–580 | inlined into the proof of C.7(b) | `signal_lower` `ThmS/FD/Under.lean:311` |
| 86 | Lemma C.8(b), statement and proof | 623–624, 628–631 | proof of C.7(b), *Noise* and *Conclusion* | 582–586 | inlined into the proof of C.7(b), at $L=L_*$ only | `under_ratio_signal` `ThmS/FD/Under.lean:355` |
| 87 | Lemma C.9 (assembling the underfitting mass), statement | 633–637 | proof of Theorem FD, *Assembling the underfitting mass*, displays (C.6), (C.7) | 596–599 | moved to the proof of Theorem FD (its only user; statement kept as (C.6), (C.7)); $e$ for $e^{\rho_n}$; new display tags (C.6), (C.7); "On $\mathcal G_n$, (C.6) holds; unconditionally, (C.7) holds" | `under_mass_le` `ThmS/FD/UnderMass.lean:52`, `under_tail_expect` :173 |
| 88 | Lemma C.9, proof | 639–645 | same paragraph | 600–605 | moved to the proof of Theorem FD (its only user), same proof; "the distinct completions $S'$ contribute at most $1+\sum_j\Xi_j\le1+e\,\Upsilon_n$" for "is 1 … plus terms of" | as row 87 |
| 89 | remark "This is where $j_0$ comes from" | 647–648 | — | — | cut as tangent | none |
| 90 | **The threshold $n_0$** | 650–654 | The threshold $n_0$ | 588–592 | kept, compressed: same 11 conditions in one list; (4) as $\bar\delta_n\le\frac12$, (6), (7) multiplied out (equivalent); (8), (9) word for word as signed (Table 3) | `NCond` `ThmS/FD/Frame.lean:132`, `FDHyp` :149; `ThmS/FD/Threshold.lean` (`m_ev_NCond` :291); `exists_n0FD` `ThmS/FD/Main.lean:260` |
| 91 | proof of FD, opening: repeat of two $n_0$ conditions; null event | 656–657 | "Let $n\ge n_0$." | 594 | kept, compressed: the duplicate conditions and the null-event sentence (now in the Setting) cut | none |
| 92 | the signal; (C.5) | 659–662 | Lemma C.7(b): statement with (C.5); *Signal* last sentence; *Conclusion* | 561–562, 580–581, 584–586 | moved to Lemma C.7(b); (C.5) is its display, $e\,n^{-2}$ for $e^{\rho_n}n^{-2}$ | `signal_kappa` `ThmS/FD/Assembly.lean:26` |
| 93 | remark on the two parts of $L_*$ | 663–664 | — | — | cut as tangent | none |
| 94 | bound for $Z^{\rm(iv)}$ (union over $j\in J^{\rm samp}$, factor $s_0$) | 666–673 | *Bound for $Z^{\rm(iv)}$* | 607–614 | kept, compressed: cites (C.6), (C.7) for Lemma C.9; "$e\,n^{-2}$" for "$e^{\rho_n}n^{-2}$"; "$\rho_n\le1$" dropped | `Ziv_pointwise` `ThmS/FD/Assembly.lean:199`, `a_under_le` :88, `a_sum_Jsamp` :128; `m_H_expect` `ThmS/FD/Main.lean:169`, `Ziv_expect` :267 |
| 95 | bound for $Z^{\rm(i)}$ under BM($c$); $C_{\rm FD}$, $n_{\rm FD}:=n_0$ | 675–681 | *Bound for $Z^{\rm(i)}$* | 616–622 | kept, compressed: cites (C.6) for Lemma C.9; "$e\,n^{-2}$" for "$e^{\rho_n}n^{-2}$" | `Zi_pointwise` `ThmS/FD/Assembly.lean:243`, `a_superset_le` :163; `Zi_expect` `ThmS/FD/Main.lean:309` |
| 96 | "Use of the class hypotheses in Part C" | 683–687 | — | — | cut as tangent (recap) | none |
| 97 | Part D, hypothesis line | 691 | same | 626 | kept verbatim | none |
| 98 | Step 1 (reduction to unit noise) | 693–700 | Step 1 | 628–635 | kept, compressed: wording; "A1–A7′ hold for it" → "the rescaling preserves A1–A6, A7′(a) … and the truth of A7′(b) at each index, hence its onset $n_\beta$" | `PD.selAssumptions_red` `ThmS/Reduce.lean:81`, `PD.outerExpLE_of_red` :172, `PD.lossExact_red` :142, `PD.iidLaw_red_eq` :157 |
| 99 | *Losses* | 702–703 | *Losses* | 637–638 | kept verbatim | none separately |
| 100 | Step 2 (the design event; class membership) | 705–711 | Steps 2–3, first part | 640–646 | kept, compressed (merged with Step 3); "(o)–(vii)" → "(o), (i)–(iv), (vi), (vii)" | `PD.design_step` `ThmS/Design.lean:191` |
| 101 | Step 3 (posterior on $\mathcal A_n$ is a fixed-design posterior) | 713–721 | Steps 2–3, second part | 646–653 | kept, compressed: closing clause "no quantity that depends on the response enters them" cut | `PD.lossIncl_le_Ziv` `ThmS/Integrate.lean:138`, `PD.lossExact_le_Zi` :158, `PD.exceptional_noiseData_iff` :122 |
| 102 | Step 4 (integration over the design), $C^\circ$, $n^\circ$, $n_{A,L}$, $C_E$, $n_E$ | 723–733 | Step 4 | 655–665 | kept, compressed: "By Step 3" → "By Steps 2–3"; "(Step 2)" after "$s_0(n)$" cut; zero extension and maximum over $s_0'\le s$ kept | `PD.lintegral_le_good` `ThmS/Integrate.lean:173`, `PD.expectation_bound` :240, `PD.exists_onset_rN` :214 |
| 103 | (D.1) | 734 | (D.1) | 666 | kept verbatim | `PD.expectation_bound` `ThmS/Integrate.lean:240` |
| 104 | by-product sentence after (D.1) | 735 | — | — | cut as tangent | none |
| 105 | Step 5: $K_\varepsilon$, $n'_\varepsilon$, failure event, Markov | 737–742 | (M) | 668–673 | moved to (M), written once for Steps 5, 6 and note 7 | `outer_markov` `ThmS/Summaries.lean:164`; `PD.markov_real` `ThmS/Proof.lean:29`, `PD.exists_rate_index` :38 |
| 106 | Step 5, rest (meaning of $O_P$, PIP, $J_n=\emptyset$) | 742–745 | Step 5 | 675–679 | kept verbatim (opening sentence points to (M)); one sentence added: the maximum over an empty $J_n$ is 0 | inside `thm_th_select` `ThmS/Proof.lean:64`; `one_sub_pip_le` `ThmS/Summaries.lean:155` |
| 107 | Step 5, two closing remarks (excluded data sets; strict inequalities and tie rules) | 745–747 | — | — | cut as tangent (the first is (M); "for every tie rule" stays in Step 6, n.690) | none |
| 108 | Step 6 (part (b)): expectation, in probability, PIP, HPM/MPM | 749–760 | Step 6 | 681–691 | kept, compressed: *In probability* cites (M); "and it is note 7" moved to note 7 | inside `thm_th_select` `ThmS/Proof.lean:64`; `hpm_mpm_of_half` :129, `thm_item2` `ThmS/Summaries.lean:112`, `thm_item3` :106; `Lstar_le_c0sel` `ThmS/Consts.lean:18` |
| 109 | Step 7 (Corollary 1) | 762–766 | Step 7 | 693–697 | kept verbatim | `cor_fixed_effects` `ThmS/Proof.lean:189`; `cor_item1` `ThmS/Consts.lean:95`, `log_p_sqrt_le` :43, `logdiv_antitone` :65 |
| 110 | Step 8, note 3 | 768–774 | *Note 3* (after Lemma A.7) | 699, 710–716 | kept, compressed: "(Step 3)" → "(Steps 2–3)"; "With (D.1)" → "Under (b), for $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$, (D.1) also gives the upper bound $C_Er_n$" | none |
| 111 | Step 8, note 5 | 775–778 | *Note 5* | 717–720 | kept, compressed: "By Markov" → "Under (b), for these $n$, by Markov" | none |
| 112 | Step 8, note 7 | 779–780 | *Note 7* | 721–722 | kept, compressed: "Proved in Step 6" → "It is (M) as used in Step 6" | none separately (item 1 of `thm_th_select`; `PD.exists_rate_index`) |
| 113 | Step 8, note 8 | 781–782 | *Note 8* | 723–724 | kept verbatim | none separately (quantifier order of `cor_fixed_effects`) |

**Counts of rows by kind (113 rows, one kind each, verified by F7):** kept verbatim 47; kept, compressed 40; inlined 8 (rows 28, 32, 36, 76, 77, 83, 85, 86); moved 8 (rows 13, 16, 18, 19, 87, 88, 92, 105); cut as tangent 9 (rows 2, 43, 46, 67, 89, 93, 96, 104, 107); proved by citation 1 (row 56). Rows 12, 37, 38, 44, 63, 72 are verbatim but for one named phrase or subscript; rows 14, 15, 17, 73 gain one added sentence or parenthesis; row 106 has two named changes (opening sentence replaced and empty-maximum sentence added).

*Headings and overlaps.* Section and part headings (s.126, 153, 171, 281, 432, 689; n.125, 140, 159, 256, 392, 624) sit outside the rows. "One kind each" holds per row, not per line: for example, s.411–412 is in rows 16 and 41, and several short ranges (such as n.345, 360, 372–375, 508, 541, 565, 576, plus boundary lines) are shared by two rows.

## Table 2. Exceptional events

"def" = where the event is defined or named; "bound" = where its probability bound is proved or invoked.

| event | signed: def / bound (lines) | short: def / bound (lines) | probability bound | same / changed | Lean |
|---|---|---|---|---|---|
| per coordinate $j$ in B.2: $\{W\le\frac34\}$, $\{W\ge\frac43\}$, $\{\lvert\bar Z\rvert\ge\frac12\}$ | 306–309 / 307–311 | 281–284 / 282–286 | $e^{-n/(512L^4)}$, $e^{-n/(576L^4)}$, $2e^{-n/(8L^2)}\le2e^{-n/(8L^4)}$; together $\le4e^{-n/(576L^4)}$ | same | `B1a_col` `Design/B1.lean:134` |
| $\mathcal E_1^c$ | 301 / 302, 311 | 276 / 277, 286 | $4p\,e^{-c_1n/L^4}$, $n\ge3$ | same | `B1a_prob` `Design/B1.lean:188`; `E1` `Design/B2.lean:273` |
| B.3 almost-sure event ($v^\top w_i=0$ for all $i$, $v$ in a basis of $\ker\Gamma^w$) | 325–326 / 325–326 | 300–301 / 300–301 | probability 1 | same | within `E2_of_net` |
| B.3 one direction: $\{n^{-1}\sum X_i^2\le\frac45\}$, $\{n^{-1}\sum X_i^2\ge2\}$ | 336–339 / 337–340 | 311–314 / 312–315 | $e^{-n/(6400L^4)}$, $e^{-n/(768L^4)}$; together $\le2e^{-n/(6400L^4)}$ | same | `B2_lower_tail`, `B2_upper_tail` `Probability/SubExp.lean:736,752` |
| $\mathcal E_2(q)^c$ | 316 / 317, 349–352 | 291 / 292, 324–327 | $e^{-c_2n/L^4}$ if $q'\log(ep/q')\le c_2n/L^4$ | same | `E2_of_net` `Design/B2.lean:583`; `Edes_prob_sample` `Design/LDes.lean:509` |
| $\mathcal A_n^c=(\mathcal E_1\cap\mathcal E_2(q_n))^c$ | 364 / 369, 385–387; used 731–734, 772–773 | 331 / 336, 352–354; used 663–666, 713–716 | $4p\,e^{-c_1n/L^4}+e^{-c_2n/L^4}\le5n^Ae^{-c_2n/L^4}$ ($\le r_n$ for $n\ge n_{A,L}$) | same | `ldes_window` `Design/BR.lean:408`, `EdesPlus_prob_sample5` :277 |
| null event $\{Cy^r=0\}$ | 445–447, 449, 464–465, 657, 716 | 405–407, 409, 649 | $P_e$-null (losses set to 1 on it) | same | `PD.exceptional_noiseData_iff` `ThmS/Integrate.lean:122` |
| scale event of C.2, $\mathcal B_n^c$ | 500 / 502–506, 523 | 458 / 460–464, 483 | $(8+24M)/(n-1)$ (Chebyshev) | same | `SG_bad_le` `ThmS/FD/SizeScale.lean:82` (Lean: exponential tail, route R2) |
| $\{E'>2N\}$ in C.2 | 516–518 / 523–524 | 474–476 / 483 | $e^{-N/8}$ (C.1(a), $x=N/8$) | same | within `sizeTail_general` `ThmS/FD/SizeTail.lean:154` |
| (G1) fails | 532 / 539–540 | 491 / 498–499 | $2/n$ | same | `g1_bad_le` `ThmS/FD/GoodG12.lean:131` |
| (G2) fails | 533 / 540–543 | 492 / 499–502 | $1/n$ | same | `g2_bad_le` :155, `union_chi_le` :60 |
| (G3) fails | 534 / 543–544 | 493 / 502–503 | $1/n$ | same | `g3_bad_le` `ThmS/FD/GoodG34.lean:26` |
| (G4) fails | 535 / 544–547 | 494 / 503–506 | $1/n$ | same | `g4_bad_le` `ThmS/FD/GoodG34.lean:114` |
| $\mathcal G_n^c$ | 531 / 537 | 490 / 496 | $5/n$ for $n\ge n_0$ | same | `good_bad_le` `ThmS/FD/Good.lean:21` |
| failure event of (a): excluded data set or $Z^{(a)}_n>K_\varepsilon r_n$ | 739–741 / 740–741 | 671–672 (M) / 672–673, used 675 | $\le\varepsilon$ for $n\ge\max\{n_{C_q+1},n'_\varepsilon\}$ | same | `outer_markov`, `PD.markov_real` |
| failure event of (b): excluded data set or $Z^{(b)}_n>K_\varepsilon r_n$ | 752–753 / 753 | 671–672 (M) / 672–673, used 684 | $\le\varepsilon$ for $n\ge\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$ | same | as above |
| HPM/MPM failure $\{Z^{(b)}_n\ge\frac12\}$ | 758–760 / 760 | 689–691 / 691 | $\le2C_Er_n$ | same | inside `thm_th_select`; `hpm_mpm_of_half` |
| note 5: $\{Z^{(b)}_n\ge\min(q,1-q)\}$ | 776–778 / 778 | 718–720 / 720 | $\le C_Er_n/\min(q,1-q)$ | same | none |
| note 3: $\mathcal A_n$ (lower bound) | 771–773 | 712–716 | $P^*(\mathcal A_n)\ge1-5n^Ae^{-c_2n/L^4}$ | same | none |

**No event and no probability bound changed.**

## Table 3. Thresholds on $n$

| # | condition | signed: form, location | short: form, location | verdict |
|---|---|---|---|---|
| 1 | $n\ge3$ throughout | 169 | 157 | same |
| 2 | $n\ge3$ in B.2 ($\frac43n\le2(n-1)$) | 302, 310 | 277, 285 | same |
| 3 | $q'\log(ep/q')\le c_2n/L^4$ (B.3) | 317 | 292 | same |
| 4 | $n\ge2s$ | 366, 390; 706, 726, 732, 773 | 333, 356; 641, 658, 664, 714 | same |
| 5 | $n_B(s,A,L)$: least integer $\ge3$ with $(C_q\sqrt n+1)(1+A\log n)\le c_2n/L^4$ for all $n\ge n_B$ | 365; used 386, 706, 726, 732, 773 | 332; used 353, 641, 658, 664, 714 | same |
| 6 | $n_{C_q+1}$ (§1) and $\lceil C_q\log n\rceil\le(C_q+1)\log n$ for $n\ge3$ | 49; 367; 706, 726, 734, 739, 751–752, 759, 773, 775, 782 | 48; 334; 641, 658, 666, 675, 683–684, 690, 714, 717, 724 | same |
| 7 | $n\ge3$ in the size of $T$ (B.5(iii), (iv)) | 406–407 ($\frac{\log3}{\log2}$, 3.16), 413 ($\log n/\log2\ge1$) | 372–374 ($h=\log n/\log2\ge\log n\ge1$) | same ($n\ge3$); arithmetic re-derived, rows 39, 41 |
| 8 | $n\ge3$, $p\le n^A$ in $m^\sharp_n+s_0\le C_m\log n$ | 411–412, 553 | 231–232, 242–243 | same (moved to A.5(d)) |
| 9 | C.2: $n\ge16$ ($I\subseteq[\frac34,\frac54]$) | 485, 515–516 | 443, 473–474 | same |
| 10 | C.2: $n/N\le\frac32$, $\frac1{n-1}\le\frac3{2\sqrt n}$, $e^{-N/8}\le\frac8{\sqrt n}$ | 504, 525 | 462, 484 | same |
| 11 | $n_0$ (1): $n\ge16$ | 457, 652 | 590 | same |
| 12 | $n_0$ (2): $N\ge4\log n$ | 652; used 540 | 590; used 499 | same |
| 13 | $n_0$ (3): $3\sqrt{\log n/N}\le1$ | 652; used 564 | 590; used 518 | same |
| 14 | $n_0$ (4): $3\sqrt{\log n/N}+C_AC_m(\log n)^2/N\le\frac12$ | 652; used 559 ($\delta_n\le\frac12$) | 590 as $\bar\delta_n\le\frac12$ ($\bar\delta_n$ defined 509); used 519 | reworded (equivalent: $\bar\delta_n$ is that expression) |
| 15 | $n_0$ (5): $N\varphi_0^2\ge1$ | 652; used 568 | 590; used 522 | same |
| 16 | $n_0$ (6): $\delta''_n\le1$, $\delta''_n=3\sqrt{\log n/N}+(12b_0+8)(M+1)/N$ | 552, 653; used 617 | $(12b_0+8)(M+1)+3\sqrt{N\log n}\le N$, 590; used 526 | reworded (equivalent: the signed inequality multiplied by $N>0$) |
| 17 | $n_0$ (7): $\rho_n\le1$, $\rho_n=8(M+1)/(N\varphi_0^2)$ | 552, 653; used 669 | $8(M+1)\le N\varphi_0^2$, 591; used 516, 528 | reworded (equivalent: multiplied by $N\varphi_0^2>0$) |
| 18 | $n_0$ (8): $e^{2\epsilon_n}\le4$ with $\epsilon_n$ replaced by its bound in $(s_0,A)$ and $n$ | 587–588, 653; used 599 | word for word, 591; $\upsilon_n$, $\epsilon_n$ and the bound $\upsilon_n-1\le2(\delta_n+\frac{0.02n+1}{n^2-1})$ at 530–532; used 554 | same (Lean `NCond.eps`, `ThmS/FD/Frame.lean:140`) |
| 19 | $n_0$ (9): $q_n\le\frac12$, $q_n=[\frac{eC_A\log n}{4(n+1)}(1+\frac1{g_0})e^{2\epsilon_n}]^{1/2}$ ($\epsilon_n$ by its bound) | 591, 653; used 595, 599 | word for word, 591; $q_n$ as signed, 535; used 539, 554 | same (Lean `NCond.q`, `ThmS/FD/Frame.lean:141`). **Defect D1 of v1 is fixed.** |
| 20 | $n_0$ (10): $n\ge c/(c-L_*)$ | 654, 656; used 660 | 591; used 581 | same |
| 21 | $n_0$ (11): $n/5\ge(s_0(A+1)+2)\log n$ | 654, 656–657; used 661–662 | 591; used 585 | same |
| 22 | $\log2+\frac12\log(n+1)\le\log n$ (from $n\ge16$) | 631 | 584 | same |
| 23 | $n_{\rm FD}$ | 452–453; $n_{\rm FD}:=n_0$ 681 | 412–413; 622 | same |
| 24 | $n^\circ:=\max_{s_0'\le s}n_{\rm FD}(s_0')$; $n\ge\max\{3,2s,n_B,n_{C_q+1},n^\circ\}$ | 725, 726 | 657, 658 | same |
| 25 | $n_{A,L}$: least integer $\ge3$ with $5n^Ae^{-c_2n/L^4}\le r_n$ for all $n\ge n_{A,L}$ | 731 | 663 | same |
| 26 | $n_E:=\max\{3,2s,n_B,n^\circ,n_{A,L}\}$ | 732; used 734, 737, 751, 759, 775, 782 | 664; used 666, 669, 683, 690, 717, 724 | same |
| 27 | $n'_\varepsilon$: least $n\ge n_E$ with $C_Er_n<\varepsilon$ ($r_n$ decreasing for $n\ge3$) | 737–738; used 739, 752 | 668–669; used 675, 684 | same |
| 28 | $n_\beta$ | 124 (§2); used 734, 749, 751–752, 759, 775 | 123 (§2); used 666, 681, 683–684, 690, 714, 717 | same |
| 29 | $n^*$: least $n\ge3$ with $(C_{\rm sel}+1)\sqrt{(A+\frac12)\log n/n}\le\varphi\underline b$ | 763–765; used 782 | 694–696; used 724 | same |
| 30 | (D.1) ranges $n\ge\max\{n_{C_q+1},n_E\}$, $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$ | 734 | 666, 714 | same |
| 31 | Step 5 / Step 6 / note 3 / note 5 / note 8 ranges | 739; 751, 752, 759; 773; 775; 782 | 675; 683, 684, 690; 714; 717; 724 | same |
| 32 | Chernoff parameter ranges: $0\le\lambda\le1/(4K^2)$; $\lambda=1/(96L^4)\le1/(4L^2)$; $0\le\lambda\le1/(16L^2)$ | 290; 307; 337 | 265; 282; 312 | same |

**None changed.** Every threshold is "same" or "reworded (equivalent)"; the three rewordings (#14, #16, #17) are exact
equivalences, and #7 is the same threshold ($n\ge3$) with re-derived arithmetic. $n_0$ is the signed $n_0$, and Lean's `NCond` (`ThmS/FD/Frame.lean:132–144`) encodes the same eleven conditions.

## Table 4. Frozen constants and internal values

| constant | signed lines | short lines | same / changed |
|---|---|---|---|
| $j_0=\lceil(2A+1)s_0\rceil+1$ (§1 $j_0(k)$; A7′; B.5(iii); Setting) | 46, 124, 375, 435; used 406, 534–535, 545–547, 634–645, 670 | 45, 123, 342, 395; used 373, 494, 504–506, 597–605, 611 | same |
| $C_*(k,A)=2k+3[Aj_0(k)+k+\log(j_0(k)+1)+1]$ | 47, 379, 435; used 547, 623, 630 | 46, 346, 395; used 506, 583 | same |
| $c_0(s,A)=\max_{1\le k\le s}\max\{4C_*(k,A),32[k(A+1)+2]\}$ | 47; 379, 419, 711, 724 | 46; 346, 384, 646, 656 | same |
| $C_{\rm sel}(s,A)=4\sqrt{c_0(s,A)}$ | 48; 379, 691, 762–763, 781 | 47; 345, 626, 693–694, 723 | same |
| $C_q=2(s(A+2)+4)/\log2$ | 48; 364–367, 385, 407, 413 | 47; 331–334, 352, 372 | same |
| $c_1=1/576$ | 285; 302, 369, 386 | 260; 277, 336, 353 | same |
| $c_2=10^{-5}$ | 285; 317, 351–352, 365, 369, 731, 772 | 260; 292, 326–327, 332, 336, 663, 713 | same |
| window 2: B.3 window $[\frac45,2]$ (and B.2's $[\frac12,2]$ of $\mathcal E_1$) | 339–340, 345; 301 | 314–315, 320; 276 | same |
| B.2 Chernoff: $\mu=1/(64L^4)$, $\lambda=1/(96L^4)$, thresholds $\frac34,\frac43,\frac12$ | 306–309 | 281–284 | same |
| B.3 Chernoff: $\mu=1/(640L^4)$, $\lambda=1/(384L^4)$; 64, 128, 192, $\frac32(8L^2)^k$; net $\frac1{10},\frac1{20},21$ | 335–347 | 310–322 | same |
| B.1(iv) coefficients 16 and 8 ($e^{16\lambda^2K^4}$, $e^{8\mu^2K^4}$, $EZ^4\le16K^4$) | 290, 296–298 | 265, 271–273 | same |
| $C_A=8+3A$ | 470; 543 | 430; 502 | same |
| $C_m=2s_0+1+\frac{s_0A+(s_0+2)/2}{\log2}$ | 553 | 232 | same (Lean `CmF` `ThmS/FD/Frame.lean:97` is $4s_0+2+\dots$, already so against the signed text) |
| $C_T=2^{s_0/2}\kappa^2/c_{\rm den}+12+36M+8$ | 490 | 446 | same |
| $b_-=b_0/2$, $b_+=b_0(2(1+M)+1)$ | 486 | 444 | same |
| $\kappa=(b_+/b_-)^{0.51}$; $\bar\rho$, $c'_{\rm IG}$, $c_{\rm den}$ | 486–487 | 444–445 | same |
| $L_*=\max\{4C_*,32[s_0(A+1)+2]\}$ | 435 | 395 | same |
| signal step: $\frac14$ ($N_S\le\frac14\Delta_S$, $V_S\ge\frac14\Delta_S$) | 630 | 583 | same |
| signal step: $\frac18$ ($\frac{V_S}8$) | 607, 617 | 574, 576, 585 | same |
| signal step: $\frac n5$ | 607, 618, 624, 654 | 575–576, 585, 591 | same |
| signal step: $\frac1{32}$ ($\frac{L\log n}{32}$, $L_*/32$) | 624, 661 | 585 | same |
| $q_n$ (C.6), weights of $\Upsilon_n$, $c_q$, $K_{s_0,j_1}$ | 591–593 | 535–537 | same (v1.1 restored the signed forms) |
| intermediate factor $e^{\rho_n}$, term $+\rho_n$ | 552, 562, 573, 577, 584, 594, 607, 614, 624, 636, 641, 643, 662, 669, 677 | 516, 528, 538, 548, 550, 571, 576, 586, 598, 602, 604, 610, 618 | $e$, $+1$ in intermediate bounds (same threshold $\rho_n\le1$ applied in C.4(d); final displays s.670 = n.611, s.679 = n.620 identical; lead confirmed bookkeeping within the rule) |

All frozen constants HQ ordered kept are the same.

## 5. Line ledger (v1.1; raw lines include headings and blanks)

Counted directly by script between the headings "## 3.", "## 4. Proof", "### Part A", "### Part B", "### Part C", "### Part D", "## 5.".

| part | signed lines | raw | non-blank | chars | short lines | raw | non-blank | chars | raw change |
|---|---|---|---|---|---|---|---|---|---|
| §4 preamble (Plan, notation) | 153–170 | 18 | 15 | 1522 | 140–158 | 19 | 16 | 1674 | +1 |
| Part A | 171–280 | 110 | 93 | 9832 | 159–255 | 97 | 84 | 9234 | −13 |
| Part B | 281–431 | 151 | 126 | 12989 | 256–391 | 136 | 114 | 12264 | −15 |
| Part C | 432–688 | 257 | 224 | 24826 | 392–623 | 232 | 207 | 23336 | −25 |
| Part D | 689–783 | 95 | 84 | 9197 | 624–725 | 102 | 89 | 9911 | +7 |
| **§4 total** | 153–783 | **631** | **542** | **58366** | 140–725 | **586** | **510** | **56419** | **−45 (−7.1 %)** |
| §3 | 126–152 | 27 | 23 | 2228 | 125–139 | 15 | 12 | 1262 | −12 |
| **§3 + §4** | 126–783 | **658** | **565** | **60594** | 125–725 | **601** | **522** | **57681** | **−57 (−8.7 %)** |

Lemma A.7 moved from Part A (s.271–280, 10 raw, 849 chars) to Part D (n.700–709, 10 raw, 859 chars incl. "*Note 3.*"). Like for
like: Part A 100 → 97, Part D 85 → 92. §4: non-blank −32 (−5.9 %), characters −1947 (−3.3 %). Against v1 (578 raw) v1.1 adds 8
lines to §4 (review fixes and the signed Lemma C.6).

## 6. Corrections and open points

### 6.1 Defects of v1 and their status in v1.1

- **D1 (fixed).** v1 stated Lemma C.6 with $2^j$ for $e^{j\epsilon_n}$ and a larger $q_n$, which made the $n_0$ condition
  "$q_n\le\frac12$" stronger than signed. v1.1 (n.530–557, 590–592) has the signed $\upsilon_n$, $\epsilon_n$, $\Upsilon_n$, $q_n$ and
  conditions (8), (9) word for word (checked by script against s.577, 587–588, 590–595, 599–602, 653). Table 3: no threshold changed.
  Lean `NCond` (`ThmS/FD/Frame.lean:132–144`) encodes exactly these conditions.
- **D2 (fixed).** The head (n.8–13), the Plan (n.143–144) and §5 (n.738–739: "Citations used in the proof: one") now agree with
  §4 (n.437–439), where Laurent–Massart (4.3), (4.4) is the proof of the two tails of C.1(a). The chi-square moment generating
  function has left the list of elementary facts (n.728–736).
- **No defect open in Tables 2–4.**

### 6.2 Corrections to the writers' tables (v1 and v1.1), including the independent checkers'

1. Line offsets: the writers' "new" numbers are lines of their part files: `THM2_SHORT.md` = PART_AB + 121 (§3–Part B;
   `write/PART_AB.md` l.273–276 says to add 2 or 3 more to the frozen-text numbers of its tables) and = PART_CD + 391 (verified).
   F4 AB-4 and F5 m6(1); this file uses `THM2_SHORT.md` numbers throughout.
2. B.4 row (F4 AB-5): $\sum_{j\in S_0}b_j^2\le\bar\kappa/\varphi^2$ is derived in the line, not displayed (Table 1 row 28).
3. Missing threshold rows (F5 m6(2), F5 §5): $n_{C_q+1}$, $n\ge3$, $n\ge2s$ and all uses of $n_\beta$ are Table 3 #1, #4, #6, #28.
4. C.8(b) range (F5 m6(4)): *Noise* and *Conclusion* are n.582–586 (Table 1 row 86). In v1 the writer's *Fit*, *Signal* ranges
   were also one or two lines short; v1.1 PART_CD gives *Fit* CD 176–184 = n.567–575 plus the display n.576 (row 84), *Signal* n.577–580.
5. "Lemma C.6(a), proof: kept" (F5 m6(3)): in v1.1 the only change is "Insert this into the display" for "Insert into Lemma
   C.5": classed "kept, compressed" here (row 80); PART_CD (i-a) still says "kept".
6. Lean column (F4 AB-4, F5 m6(5)): filled from `LEAN_DECLS.md` in every row.
7. From my v1 table, still valid: the C.1 tails end at s.481, not s.480; the bounds for $Z^{\rm(iv)}$, $Z^{\rm(i)}$ and Step 6 are
   "compressed", not "kept"; the §3 row lists the Part C addition "Lemma A.5(d)".

### 6.3 Signed items that are no longer citable separately (their arguments survive inside proofs)

| item | where it now lives | cited from outside this proof? |
|---|---|---|
| Lemma B.4; B.5(v) | proof of B.5(ii) (n.358–360); first sentence of (vi) (n.345, 383) | yes, by the Lean records: B.4 in `Lean/CP1_thm2.md:187`, `Lean/DECISIONS.md:25`, `Lean/PAPER_DELTA_thm2.md:11`; B.5(v) in `Lean/plan/THM2_REUSE.md:52` |
| Lemma C.5 (one superset) | display n.550 in the proof of C.6(a) | yes, by the Lean records and docstrings (see below) |
| Lemma C.8 (a), (b) for general $L\ge4C_*$ | *Signal*, *Noise*, *Conclusion* of the proof of C.7(b), at $L=L_*$ (n.577–586) | yes, by the Lean records and docstrings (see below) |
| Lemma C.9 | first paragraph of the proof of Theorem FD, displays (C.6), (C.7) (n.596–605) | yes: `Lean/PAPER_DELTA_thm2.md:17` and the Lean docstrings (see below) |
| C.2 at a general $m$ | only $m=m^\sharp_n$ is stated (n.443–447) | no |
| signed C.7(b) without the signal hypothesis | display n.576 inside the proof of C.7(b) | no |
| names $\delta''_n$, $\rho_n$ | the $n_0$ list and C.4(d) (n.516, 526–528, 590–591) | no |

"Cited from outside": grep of `Theory_work/` and `Lean/` (`*.md`, `*.tex`, `*.lean`; this campaign's `Dept/short/t2/` and the signed
`Dept/t2/` excluded) for these numbers. Hits that mean Theorem 2's signed numbering are only in the Lean records
(`Lean/CP1_thm2.md`, `Lean/DECISIONS.md`, `Lean/PAPER_DELTA_thm2.md`, `Lean/STATUS_thm2.md`, `Lean/plan/THM2_REUSE.md`) and in
docstrings of `Lean/SmcBvs/ThmS/Design.lean`, `ThmS/FD/{Assembly,Main,Super,Under,UnderMass}.lean`. They cite the **signed**
THM2.md, which is unchanged, so nothing is broken; a reader who goes from them to the short file finds the map in its Plan
(n.145–147). The other hits (`Dept/cor3/`, `Dept/proofs_fix*/`, `Dept/assess/`) use their own section or lemma numbers, not Theorem 2's.

**Tags (C.6), (C.7) against Lemmas C.6, C.7.** The display tags (C.6), (C.7) (n.598–599) are new and share numbers with Lemmas
C.6 (n.534) and C.7 (n.559); the text always writes "Lemma C.6", "Lemma C.7" for the lemmas and the bare "(C.6)", "(C.7)" for the
displays (n.597, 600, 603, 610, 612, 619), and the Plan names the displays. Unambiguous as written, but a renumbering of the tags
(e.g. (C.6′), or (C.9a), (C.9b)) would remove the clash at no cost; left open for the lead.

### 6.4 Short text with no signed source (v1.1)

- n.8–17 (head): the description of the file, the citation and the keys [LS], [FL] (outside the proof).
- n.143–147: the Plan's exception for C.1(a) and the sentence on the vacant numbers A.7, B.4, B.5(v), C.5, C.8, C.9.
- n.205–206, 221–222: "$1\le D'/D$" and "which is at least 1" in A.4(e) (explicit step for s.236; rows 11, 12).
- n.208: the conclusion of A.4 for $S\subseteq T$ written out, "with equality when $T=S$" (the signed s.235–236 has it without the equality clause).
- n.372–375: the arithmetic of the size check (re-derived by me and by F4, Astra: correct).
- n.231–232, 242–243: the $C_m$ sentence of A.5(d) and its two-line proof (source s.411–412, 553; the proof is new text).
- n.417–418: "the conditions that define $n_0$ are listed once, before the proof of Theorem FD" (pointer; row 51).
- n.437–439: the Laurent–Massart citation (D6), "with $D=d$"; n.432–434 "integer $d$".
- n.445, 451–452, 455, 478–479: pointers "$R_m$ as in Lemma A.5(d)", parameters of A.1 and the gamma integral, and $w$ for $\varpi$ (rows 58, 59, 64).
- n.509: the name $\bar\delta_n$ (the expression is s.652); n.519, 525–528: "$\delta_n\le\bar\delta_n\le\frac12$" and explicit $n_0$ conditions (4), (6), (7) in C.4(b)–(d) (rows 73–75).
- n.530: "For $n$ with $\bar\delta_n\le\frac12$" before the definition of $\upsilon_n$; n.536–537: the clause separating C.6's $q_n$
  from the window of Lemma B.5; n.547, 552–553: "$\ge N/2$" and "sum over the $J$ with $j_1<\lvert J\rvert\le m^\sharp_n$" (rows 77, 80).
- n.565–566, 575, 581, 583, 585: C.7(b) stage hypotheses (source s.606; row 83), "With (a),", "as $n\ge c/(c-L_*)$" (source s.656), "and $L_*\ge4C_*$" (row 86), and "$V_S/8\ge\frac{L_*}{32}\log n$", the explicit link that the signed text leaves to C.8(b).
- n.597: "On $\mathcal G_n$, (C.6) holds; unconditionally, (C.7) holds"; n.602: "at most $1+\sum_j\Xi_j$".
- n.598–599: display tags (C.6), (C.7) (6.3).
- n.668–673: the block (M) (source s.737–742, stated for a generic loss $Z$).
- n.632–635: Step 1's "preserves A1–A6, A7′(a), and the truth of A7′(b) at each index" (Astra 9); n.679: the empty-maximum
  convention (Astra 10); n.714–716, 719–720: "Under (b), for …" in notes 3 and 5 (Astra 11). Each makes explicit what the signed
  text left implicit; none changes a claim.
