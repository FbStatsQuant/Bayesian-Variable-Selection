# Old ↔ new correspondence: signed THM2.md ↔ THM2_SHORT.md (checkpoint CP-B)

Author: Opus seat W3-C, Team T2, 2026-12-08. Signed = `Theory_work/Dept/t2/THM2.md`. Short = `Theory_work/Dept/short/t2/THM2_SHORT.md`
as frozen at e26669cb. **All line numbers are lines of these two files** (s. = signed, n. = short). Lean names and file:line come from
`check/LEAN_DECLS.md` (paths relative to `Lean/SmcBvs/`).

**How this was checked.**
- *Offsets.* The §3–§4 text of `write/PART_AB.md` (from "## 3.") is byte-identical to n.122–384 (n = AB line + 118). The text of
  `write/PART_CD.md` (from "### Part C") is byte-identical to n.386–714 (n = CD line + 385). §1–§2 of the short are byte-identical
  to s.20–125 (s = n + 4).
- *Rows.* Every row below was opened in both files at the lines given. Each row marked "kept verbatim" was also compared word for
  word by script (whitespace and line breaks ignored), over the full ranges.
- *Lean.* All 147 Lean name/file:line pairs of `LEAN_DECLS.md` were checked by script against `Lean/SmcBvs/` of this checkout:
  each name occurs at the line given. Nothing was built.

Kinds: **kept verbatim** / **kept, compressed** (same content and argument; what changed is named) / **inlined into X** /
**moved to X** / **cut as tangent** / **proved by citation**.

## Table 1. Old ↔ new, every main step (order of the signed proof)

| # | signed item | THM2.md lines | in the short proof | THM2_SHORT.md lines | kind | Lean declaration(s) |
|---|---|---|---|---|---|---|
| 1 | §3 organisation, steps 1–4 | 126–139 | §3, first paragraph | 124–129 | kept, compressed: same four steps, events, constants. Cut: "$m^\sharp_n=O(\log n)$", "with constants that depend only on the class", and the lemma and step lists | none (whole proof: `SmcBvs.thm_th_select` `ThmS/Proof.lean:64`) |
| 2 | §3 "The one difference from [PF]" | 141–145 | — | — | cut as tangent | none |
| 3 | §3 "Where each assumption enters" | 147–151 | same paragraph | 131–135 | kept, compressed: B.4 removed (A6, A7′(a) now "Lemma B.5(ii)"); A3 gains "(iv) (through Lemma A.5(d))" **and** "Part C (union bounds, Lemma A.5(d))" | none |
| 4 | §4 Plan | 155–159 | Plan | 139–142 | kept, compressed: the three parentheses listing contents are cut; "§8" → "§5"; new last sentence on the vacant numbers A.7, B.4, B.5(v) | none |
| 5 | Standing notation | 161–169 | Standing notation | 144–152 | kept verbatim | none |
| 6 | Lemma A.1 (slab integral), statement and proof | 173–185 | Lemma A.1 | 156–168 | kept verbatim | `lem_slab_lintegral` `Posterior/ClosedForm.lean:73`; `lem_IGint` `Posterior/Conjugacy.lean:24`; `lintegral_exp_neg_quad` `Posterior/GaussInt.lean:117` |
| 7 | Lemma A.2 (closed form, Δ0), statement and proof | 187–197 | Lemma A.2 | 170–180 | kept, compressed: last sentence of the proof (s.197, "The shape $\nu=a_0+n/2$ …") cut | `LX.post_model_eq` `Dist/LemmaX/P1.lean:48`; `joint_lintegral` `Posterior/ClosedForm.lean:404` |
| 8 | identity of the two descriptions of the prior | 199–200 | same | 182–183 | kept verbatim | none (Lean defines the prior by the weights: `wPrior`, `varpi`, `modelPrior` `Prior/ModelPrior.lean:20,26,38`) |
| 9 | Lemma A.3 (invariance) | 202–208 | Lemma A.3 | 185–191 | kept verbatim | `postProb_affineY` `Scale/Basic.lean:181`; `iidLaw_affine` `Scale/Basic.lean:336` |
| 10 | Lemma A.4 (a)–(d), statement | 210–216 | A.4 (a)–(d) | 193–199 | kept verbatim | (a) `Qscore` `LinAlg/SpectralCore.lean:40`, `Qscore_eq_J_at_min` :173; (b) `Msmooth_le_scaled_proj` :358; (c) `Msmooth_ge_proj_of_lambdaMin` :662, `Msmooth_ge_proj_of_gram` :604; (d) `Qscore_antitone_cols` :518 |
| 11 | Lemma A.4 (e), statement | 217–219 | A.4 (e) | 200–201 | kept, compressed: "$D'/D\le(n+1)^j$" → "$1\le D'/D\le(n+1)^j$"; "$D'$ is its determinant ratio" → "with determinant ratio $D'$" | `Dfac_eq_prod` `LinAlg/SpectralDet.lean:392`, `Dfac_le_pow_card` :433, `Dfac_ratio_le` :470, `Dfac_ratio_ge_lambdaMin` :499, `Dfac_ge_of_subset` :326 |
| 12 | Lemma A.4, proof | 221–233 | A.4, proof | 204–216 | kept verbatim except (e), n.215–216: "$\ge f(g)^j$" → "which is at least 1, and at least $f(g)^j$ under the floor" | as rows 10–11 |
| 13 | paragraph "Applied to $\mathsf A=X_S$ …" | 235–236 | last, unlettered item of A.4 | 202 | moved to the statement of A.4, compressed: "(d), (e) apply to $S\subseteq T$ ($\mathsf A'=X_T$, $j=\lvert T\rvert-\lvert S\rvert$)" | `Dfac_ge_of_subset` :326; `Qscore_antitone_cols` :518 |
| 14 | Lemma A.5 (a)–(d), statement | 238–245 | A.5 (a)–(d) | 218–226 | kept verbatim; one sentence added to (d) (n.225–226, row 16) | (a) `wPrior_ratio_le` `Prior/Lemmas.lean:381`; (b) `qPrior_succ_mul` :70, `qPrior_le_pow` :103; (c) `lem_prior_e` :364; (d) `mcut` `Design/B2.lean:32`, `msharp` `ThmS/FD/Defs.lean:42`, `prior_tail_msharp` `ThmS/FD/SizeTail.lean:98`, `window_min_le` `Design/B2.lean:140` |
| 15 | Lemma A.5, proof | 247–255 | A.5, proof | 228–237 | kept verbatim; proof of the added sentence appended (n.236–237) | as row 14 |
| 16 | bound $s_0+m^\sharp_n\le\dots$ in the proof of B.5(iv); "$m^\sharp_n+s_0\le C_m\log n$, $C_m:=\dots$" after C.3 | 411–412; 553 | A.5(d), last sentence and its proof | 225–226; 236–237 | moved to A.5(d): stated once, rounded form $C_m\log n$, same $C_m$ | `msharp_add_le` `ThmS/FD/Frame.lean:187` |
| 17 | Lemma A.6 (summaries) 1–3, statement and proof | 257–265 | Lemma A.6 | 239–248 | kept verbatim (plus the parenthesis of row 18) | (1) `postProb_model_sub_le` `ThmS/Summaries.lean:90`; (2) `hpm_mpm_of_half` :129; (3) `one_sub_pip_le` :155 |
| 18 | paragraph "For a data set with a defined posterior …" (extension by zero) | 267–269 | parenthesis in the statement of A.6 | 240–241 | moved to the statement of A.6, compressed | none |
| 19 | Lemma A.7 (rate lower bound), statement and proof | 271–279 | Step 8, *Note 3* | 690–698 | moved to Step 8, verbatim; number A.7 kept | none |
| 20 | Part B opening; $c_1$, $c_2$ | 283–285 | same | 252–254 | kept verbatim | none separately ($c_1$ in `B1a_prob`, $c_2$ in `E2_of_net`) |
| 21 | Lemma B.1 (i)–(iv), statement and proof | 287–298 | Lemma B.1 | 256–267 | kept verbatim | (i) `tail_ge` `Probability/SubExp.lean:200`, `tail_abs` :214; (ii) `lintegral_pow_le` :297; (iii) `one_le_of_subG_sq` :580 (`B1a_one_le` `Design/B1.lean:207` unused); (iv) `B1_1_upper` :597, `B1_1_lower` :613 |
| 22 | Lemma B.2 (sample variances, $\mathcal E_1$) | 300–311 | Lemma B.2 | 269–280 | kept verbatim | `B1a_col` `Design/B1.lean:134`, `B1a_prob` :188; `E1` `Design/B2.lean:273` |
| 23 | Lemma B.3, statement ($\mathcal E_2(q)$) | 313–317 | Lemma B.3 | 282–286 | kept verbatim | `E2_of_net` `Design/B2.lean:583`; `Edes_prob_sample` `Design/LDes.lean:509` |
| 24 | B.3 proof, *Reduction* (kernel, Moore–Penrose root) | 319–329 | same | 288–298 | kept verbatim | `Qemp_lower_of_net` `Design/B2.lean:530` |
| 25 | B.3 proof, *One direction* | 331–340 | same | 300–309 | kept verbatim | `B2_lower_tail`, `B2_upper_tail`, `B2_shifted_moments` `Probability/SubExp.lean:736,752,776` |
| 26 | B.3 proof, *Net* | 342–347 | same | 311–316 | kept verbatim | `exists_netQ` `Design/B2.lean:498`; `exists_net` `LinAlg/Net.lean:82`, `net_lower` :131, `quad_lower_of_net` :186 |
| 27 | B.3 proof, *Union bound* | 349–352 | same | 318–321 | kept verbatim | `E2_of_net` `Design/B2.lean:583` |
| 28 | Lemma B.4 (SNR, floor on $S_0$), statement and proof | 354–360 | proof of B.5(ii), first two sentences | 352–354 | inlined into the proof of B.5(ii), at unit noise ($\sigma_*=1$); "$\sum b_j^2\le\bar\kappa/\varphi^2$" not displayed | none (bypassed, route R1: `BR_E` `Design/BR.lean:62`) |
| 29 | B.5 statement: setting, $q_n$, $\mathcal A_n$, $M_E,\varphi_0,g_0,c$, $n_B$, the fixed $n$ | 362–368 | same | 323–329 | kept verbatim | `ldes_window` `Design/BR.lean:408`; `Cq` `Design/B2.lean:25` |
| 30 | B.5 (o) | 369 | (o) | 330 | kept verbatim | `ldes_window` `Design/BR.lean:408`, `EdesPlus_prob_sample5` `Design/BR.lean:277`, `exists_onset_design` `ThmD/Numeric.lean:77` |
| 31 | B.5 (i)–(iv), statements | 371–377 | (i)–(iv) | 332–338 | kept verbatim | (i) `B1b_retained`, `B1b_pret`, `B1b_theta_ne_zero_iff` `Design/B1.lean:241,249,253`, `card_le_qwin` `Design/BR.lean:352`, `PD.card_union_le_qwin` `ThmS/Design.lean:145`; (ii) `BR_E` `Design/BR.lean:62`; (iii) `PD.gram_floor_one` `ThmS/Design.lean:29`; (iv) `gram_floor` `Design/B2.lean:334` via `ND_of_Edes` :792 |
| 32 | B.5 (v), statement | 378 | (vi), first sentence | 339 | inlined into (vi), still for every $j$ | `PD.design_step` `ThmS/Design.lean:191` |
| 33 | B.5 (vi), (vii), statements | 379–383 | (vi), (vii) | 339–344 | kept verbatim | (vi) `PD.design_step` `ThmS/Design.lean:191`, `c0sel_lt_of_Csel_lt` `ThmS/Consts.lean:32`; (vii) none (not needed in Lean) |
| 34 | proof of (o) | 385–387 | same | 346–348 | kept verbatim | as row 30 |
| 35 | proof of (i) | 389–390 | same | 350 | kept, compressed: "Lemma B.2 and A3 ($p\ge2$)" in place of "Lemma B.2 gives $p_{\rm ret}=p$ ($\ge2$ by A3) and $\operatorname{supp}\theta^*=S_0$" | as row 31 (i) |
| 36 | proof of (v) | 392 | proof of (vi), first sentence | 377 | inlined into the proof of (vi); "for every $j$" added | `PD.design_step` |
| 37 | proof of (ii) | 394–396 | proof of (ii) | 352–357 | kept verbatim after B.4's proof (row 28); the citation "Lemma B.4" removed | `BR_E` `Design/BR.lean:62` |
| 38 | *An identity*, (B.1) | 398–403 | same | 359–364 | kept verbatim | inside `gram_floor` `Design/B2.lean:334` and `PD.gram_floor_one` `ThmS/Design.lean:29` |
| 39 | proof of (iii): size of $T$ | 405–407 | *Size check for (iii) and (iv)*, first claim | 366–369 | kept, compressed: one check for (iii) and (iv) with new arithmetic ($h:=\log n/\log2$); re-derived, correct (§6, item 9) | inside the declarations of row 31 (iii) (no separate row in LEAN_DECLS) |
| 40 | proof of (iii): floor | 408–409 | (iii) | 371–372 | kept verbatim | `PD.gram_floor_one` |
| 41 | proof of (iv): size of $T$ | 411–415 | *Size check*, second claim (with A.5(d), row 16) | 366–369 | kept, compressed (as row 39); "the difference … is positive" cut | `msharp_add_le` `ThmS/FD/Frame.lean:187`; `gram_floor` |
| 42 | proof of (iv): floor | 415–416 | (iv) | 374–375 | kept verbatim | `gram_floor` via `ND_of_Edes` |
| 43 | parenthesis "(Only the size clipped at $p$ is used …)" | 416–417 | — | — | cut as tangent | none |
| 44 | proof of (vi) | 419–423 | proof of (vi) | 378–381 | kept verbatim except "By (v), $\varphi_0^2=\dots$" → "Then, as $\varphi_0^2=\dots$" | `PD.design_step`; `c0sel_lt_of_Csel_lt` |
| 45 | proof of (vii) | 425–427 | same | 383–384 | kept, compressed: $X=CX^rD_x^{-1}$, $\theta^*=D_x\beta^*$ not repeated | none |
| 46 | closing paragraph (dependence of the constants; A4 enters (o) only) | 429–430 | — | — | cut as tangent | none |
| 47 | Setting of Part C: constants, $L_*$, $C_*$, $j_0$, class, (E), (F$_\lambda$), (F$_w$) | 434–441 | Setting of Part C | 388–395 | kept verbatim | `FDClass` `ThmS/FD/Defs.lean:47`; `Lstar` :39 |
| 48 | $\mathcal X^{\rm BM}_n$; data; posterior; noise; null event | 443–447 | same | 397–401 | kept, compressed (wording); the null-event sentences of s.464–465 and s.657 folded in here | `BM` `ThmS/FD/Defs.lean:65` |
| 49 | $J^{\rm samp}$, $Z^{\rm(iv)}$, $Z^{\rm(i)}$; Borel remark | 448–450 | same | 402–404 | kept verbatim | `Jsamp` `ThmS/FD/Defs.lean:61`, `Ziv` :69, `Zi` :74 |
| 50 | **Theorem FD** (statement; both loss bounds) | 452–454 | Theorem FD | 406–408 | kept verbatim | `thmFD` `ThmS/FD/Main.lean:354`; `PD.FDConclusion` `ThmS/Integrate.lean:41` |
| 51 | convention "for $n\ge n_0$", "$n_0\ge16$" | 456–457 | same paragraph | 410–412 | kept, compressed: "$n_0\ge16$" moved into the list of $n_0$ (n.582) | none |
| 52 | Contrast coordinates | 459–466 | same | 414–420 | kept, compressed: "Throughout Part C we work off the null event, so $s_y>0$ and $b>0$" folded into the Setting and "$b:=b_0s_y^2>0$" | frame `ThmS/FD/Frame.lean:46–126` |
| 53 | score ratio (C.1), also outside $\Omega$ | 466–467 | (C.1) | 420–421 | kept verbatim | `lr_eq` `ThmS/FD/Frame.lean:293`, `postProb_le_sum_lr` :322; `LX.ell_ratio_eq` `Dist/LemmaX/Moment.lean:460` |
| 54 | $J(S)$, $J'(S)$, $S'$, superset, underfitting, $\eta_n$, $C_A$, $\tau_j$ | 468–470 | same | 422–424 | kept verbatim | frame `ThmS/FD/Frame.lean:46–126` |
| 55 | Lemma C.1, statement (a), (b) | 472–475 | Lemma C.1 | 426–429 | kept verbatim | (a) `chi_upper` `ThmS/FD/Chi.lean:62`; (b) `chi_trunc` :83 |
| 56 | C.1 proof of the two tails of (a) (mgf, Chernoff) | 477–481 | proof of C.1(a), first sentence | 431–433 | proved by citation: Laurent and Massart (2000), (4.3), (4.4) (decision D6) | `chi_upper` from `laurentMassart_upper` `Probability/ChiSquare.lean:261` |
| 57 | C.1 proof: $2\sqrt{dx}\le d+x$, monotonicity in $d$, (b) | 481–483 | same | 433–435 | kept verbatim | `chi_trunc` `ThmS/FD/Chi.lean:83` |
| 58 | Lemma C.2, statement | 485–490 | Lemma C.2 | 437–441 | kept, compressed: stated at $m=m^\sharp_n$ only (signed: every $0\le m\le K$); three-term bound, $b_\pm$, $\kappa$, $\bar\rho$, $c'_{\rm IG}$, $c_{\rm den}$, $C_T$ unchanged | `sizeTail_msharp` `ThmS/FD/SizeTail.lean:282`; general $m$: `sizeTail_general` :154 |
| 59 | C.2 proof, *Contrast marginals*, (C.2) | 492–497 | same | 443–449 | kept, compressed: "the integral of Lemmas A.1 and A.2 at dimension $a=N$" for "By Lemma A.1"; $Q^c_S(x)$ written out; $w$ in place of $\varpi$ | within `sizeTail_general` :154; `prior_tail_gen` :57 |
| 60 | C.2, *Envelope*, (C.3) | 498–501 | same | 450–453 | kept, compressed: (C.3) with $w(\lvert S\rvert)$, $w(s_0)$ in place of $\varpi$ | `LX.thmTa` `Dist/LemmaX/P1.lean:109` |
| 61 | C.2, *Scale event* | 502–506 | same | 454–458 | kept verbatim | `SG_bad_le` `ThmS/FD/SizeScale.lean:82`, `SG_imp` :57 (Lean route R2: exponential tails, not Chebyshev) |
| 62 | C.2, *Numerator* | 507–509 | same | 459–461 | kept, compressed: $E_e\mathsf N_{\mathcal E}=\sum_{\mathcal E}w(\lvert S\rvert)$ | `LX.lemNum` `Dist/LemmaX/P1.lean:216` |
| 63 | C.2, *Denominator*, (C.4) | 510–519 | same | 462–471 | kept verbatim | `den_sign` `ThmS/FD/SizeDen.lean:284`, `den_win` :172, `win_pt` :89 |
| 64 | C.2, *Assembly* | 520–525 | same | 472–478 | kept, compressed: only $m=m^\sharp_n$; $\sum_{\mathcal E}w=w(s_0)R_{m^\sharp_n}$ | `sizeTail_msharp` :282; `prior_tail_msharp` `ThmS/FD/SizeTail.lean:98` |
| 65 | The good event: $\chi^2_J$, $N_S$, $V_S$, (G1)–(G4) | 527–535 | same | 480–488 | kept verbatim | `G1`, `G2`, `G3`, `G4`, `Good` `ThmS/FD/GoodDefs.lean:25,29,34,39,44`; `measurableSet_good` :51 |
| 66 | Lemma C.3 and proof | 537–547 | Lemma C.3 | 490–500 | kept verbatim | `good_bad_le` `ThmS/FD/Good.lean:21`; `g1_bad_le` `ThmS/FD/GoodG12.lean:131`, `g2_bad_le` :155, `union_chi_le` :60; `g3_bad_le` `ThmS/FD/GoodG34.lean:26`, `g4_bad_le` :114 |
| 67 | remark "(G4) is where $C_*$ comes from" | 549 | — | — | cut as tangent | none |
| 68 | sequence $\delta_n$ | 552 | paragraph after C.3 | 502 | kept verbatim | none in LEAN_DECLS (Lean `deltaN` `ThmS/FD/Frame.lean:103` is the $p$-free form, i.e. $\bar\delta_n$) |
| 69 | sequence $\delta''_n$ | 552 | not named; its bound is $n_0$ condition 6 (n.582), used in C.4(c) (n.520) | 520, 582 | inlined into C.4(c) and $n_0$ | none in LEAN_DECLS (Lean `delta2N` `ThmS/FD/Frame.lean:107`) |
| 70 | sequence $\rho_n$ | 552 | not named; $\frac{8(M+1)}{N\varphi_0^2}$ in C.4(d); "$e$" and "$+1$" where the signed text has $e^{\rho_n}$, $+\rho_n$ | 510, 522, 583 | inlined into C.4(d) and $n_0$ | none in LEAN_DECLS (Lean `rhoN` `ThmS/FD/Frame.lean:111`) |
| 71 | $C_m$; "bounded by sequences that tend to 0 …" | 553–555 | $\bar\delta_n$ and its limit | 502–503 | kept, compressed: $C_m$ moved to A.5(d) (row 16); $\bar\delta_n$ named; $\delta''_n$, $\rho_n$ not named | `msharp_add_le` `ThmS/FD/Frame.lean:187` |
| 72 | Lemma C.4(a) | 558, 564–565 | C.4(a) | 506, 512–513 | kept verbatim except "(when $Cy^r\ne0$)" dropped (covered by the Setting, n.400–401) | `onGood_a` `ThmS/FD/OnGood.lean:163` |
| 73 | Lemma C.4(b) | 559, 565–566 | C.4(b) | 507, 513–514 | kept verbatim; proof adds "$\delta_n\le\bar\delta_n\le\frac12$" | `onGood_b` :196 |
| 74 | Lemma C.4(c) | 560–561, 566–572 | C.4(c) | 508–509, 514–520 | kept, compressed: "$N/2\le E_n\le2N$" for "$N(1-\delta_n)\le E_n\le N(1+\delta''_n)$"; same proof | `onGood_c` :231, `onGood_En` :288 |
| 75 | Lemma C.4(d) | 562, 572–573 | C.4(d) | 510, 520–522 | kept, compressed: hypothesis "$B\ge N/2$" for "$B\ge N(1-\delta_n)$" (the signed proof uses only $B\ge N/2$); conclusion "$\le\frac{8(M+1)}{N\varphi_0^2}\le1$" for "$\le\rho_n$" | `onGood_d` :313 |
| 76 | Lemma C.5 (one superset), statement | 575–577 | C.6(a), first half; display in its proof | 530, 540 | inlined into C.6 | `superset_ratio` `ThmS/FD/Super.lean:288` |
| 77 | Lemma C.5, proof (determinant, numerator, denominator) | 578–585 | proof of C.6(a) | 534–541 | inlined into the proof of C.6(a); same proof; "$+1$" for "$+\rho_n$" | `superset_ratio` :288, `fd_det_part` :221, `fd_score_part` :245, `fd_tdiff` :269 |
| 78 | $\epsilon_n$, bound on $\upsilon_n-1$ | 587–588 | proof of C.6(a), *Truncation*; $n_0$ condition 8 | 541–543; 583 | inlined into the proof of C.6(a) and $n_0$ ($\epsilon_n$ not named) | none in LEAN_DECLS (Lean `epsN` `ThmS/FD/Frame.lean:118`) |
| 79 | Lemma C.6, statement | 590–595 | Lemma C.6 (now titled "supersets") | 524–532 | kept, compressed: weights $a_J$ carry $2^j$ in place of $e^{j\epsilon_n}$; $q_n$ redefined without $\frac14e^{2\epsilon_n}$ (larger, see Table 3 #19); $e$ for $e^{\rho_n}$; $c_q$, $K_{s_0,j_1}$, $\Xi_j$ unchanged | (a) `superset_sum_le` `ThmS/FD/Super.lean:363`; (b) `ups_expect` `ThmS/FD/SuperExp.lean:157`, `qN_le_rN` :44, `fd_prior_count` :85; `qN` `ThmS/FD/Frame.lean:121` (**signed** $q_n$, §6 item 4) |
| 80 | Lemma C.6(a), proof | 597–598 | proof of C.6(a), last sentence | 544–545 | kept, compressed (truncation through $2^j$) | `superset_sum_le` :363 |
| 81 | Lemma C.6(b), proof | 599–602 | proof of C.6(b) | 546–549 | kept, compressed: "once $e^{2\epsilon_n}\le4$" no longer needed; one added line (n.548) for the new $q_n$ | `ups_expect`, `qN_le_rN`, `fd_prior_count` |
| 82 | Lemma C.7(a) | 605, 608–610 | C.7(a) | 552, 555–557 | kept verbatim | `under_ratio_crude` `ThmS/FD/Under.lean:183`, `under_ratio_crude'` :204 |
| 83 | Lemma C.7(b), statement | 606–607 | display in the proof of C.7(b) (end of *Fit*) | 568 | inlined into the proof of C.7(b); "$+1$" for "$+\rho_n$" | `under_ratio_good` `ThmS/FD/Under.lean:225` |
| 84 | Lemma C.7(b), proof | 610–618 | proof of C.7(b), *Fit* | 559–568 | inlined into the proof of C.7(b); both sign cases kept; "$E_n\le2N$" from C.4(c) | `under_ratio_good` :225, `u_score` :73 |
| 85 | Lemma C.8(a) (signal), statement and proof | 620–622, 626–628 | proof of C.7(b), *Signal* | 569–572 | inlined into the proof of C.7(b) | `signal_lower` `ThmS/FD/Under.lean:311` |
| 86 | Lemma C.8(b), statement and proof | 623–624, 628–631 | proof of C.7(b), *Noise* and *Conclusion* | 574–578 | inlined into the proof of C.7(b), at $L=L_*$ only | `under_ratio_signal` `ThmS/FD/Under.lean:355` |
| 87 | Lemma C.9 (assembling the underfitting mass), statement | 633–637 | proof of Theorem FD, *Assembling the underfitting mass*, displays (C.6), (C.7) | 587–590 | inlined into the proof of Theorem FD; $e$ for $e^{\rho_n}$; new display tags (C.6), (C.7) | `under_mass_le` `ThmS/FD/UnderMass.lean:52`, `under_tail_expect` :173 |
| 88 | Lemma C.9, proof | 639–645 | same paragraph | 591–596 | inlined into the proof of Theorem FD, same proof | as row 87 |
| 89 | remark "This is where $j_0$ comes from" | 647–648 | — | — | cut as tangent | none |
| 90 | **The threshold $n_0$** | 650–654 | The threshold $n_0$ | 580–583 | kept, compressed: same 11 conditions in one list; 6–9 rewritten, 9 **changed** (Table 3) | `NCond` `ThmS/FD/Frame.lean:132`, `FDHyp` :149; `ThmS/FD/Threshold.lean` (`m_ev_NCond` :291); `exists_n0FD` `ThmS/FD/Main.lean:260` |
| 91 | proof of FD, opening: repeat of two $n_0$ conditions; null event | 656–657 | "Let $n\ge n_0$." | 585 | kept, compressed: the duplicate conditions and the null-event sentence (now in the Setting) cut | none |
| 92 | the signal; (C.5) | 659–662 | Lemma C.7(b): statement with (C.5); *Signal* last sentence; *Conclusion* | 553–554, 572–573, 576–578 | moved to Lemma C.7(b); (C.5) is its display, $e\,n^{-2}$ for $e^{\rho_n}n^{-2}$ | `signal_kappa` `ThmS/FD/Assembly.lean:26` |
| 93 | remark on the two parts of $L_*$ | 663–664 | — | — | cut as tangent | none |
| 94 | bound for $Z^{\rm(iv)}$ (union over $j\in J^{\rm samp}$, factor $s_0$) | 666–673 | *Bound for $Z^{\rm(iv)}$* | 598–605 | kept, compressed: cites (C.6), (C.7) for Lemma C.9; "$e\,n^{-2}$" for "$e^{\rho_n}n^{-2}$"; "$\rho_n\le1$" dropped | `Ziv_pointwise` `ThmS/FD/Assembly.lean:199`, `a_under_le` :88, `a_sum_Jsamp` :128; `m_H_expect` `ThmS/FD/Main.lean:169`, `Ziv_expect` :267 |
| 95 | bound for $Z^{\rm(i)}$ under BM($c$); $C_{\rm FD}$, $n_{\rm FD}:=n_0$ | 675–681 | *Bound for $Z^{\rm(i)}$* | 607–613 | kept, compressed: cites (C.6) for Lemma C.9; "$e\,n^{-2}$" for "$e^{\rho_n}n^{-2}$" | `Zi_pointwise` `ThmS/FD/Assembly.lean:243`, `a_superset_le` :163; `Zi_expect` `ThmS/FD/Main.lean:309` |
| 96 | "Use of the class hypotheses in Part C" | 683–687 | — | — | cut as tangent (recap) | none |
| 97 | Part D, hypothesis line | 691 | same | 617 | kept verbatim | none |
| 98 | Step 1 (reduction to unit noise) | 693–700 | Step 1 | 619–625 | kept, compressed (wording; every claim kept) | `PD.selAssumptions_red` `ThmS/Reduce.lean:81`, `PD.outerExpLE_of_red` :172, `PD.lossExact_red` :142, `PD.iidLaw_red_eq` :157 |
| 99 | *Losses* | 702–703 | *Losses* | 627–628 | kept verbatim | none separately |
| 100 | Step 2 (the design event; class membership) | 705–711 | Steps 2–3, first part | 630–636 | kept, compressed (merged with Step 3) | `PD.design_step` `ThmS/Design.lean:191` |
| 101 | Step 3 (posterior on $\mathcal A_n$ is a fixed-design posterior) | 713–721 | Steps 2–3, second part | 636–643 | kept, compressed: closing clause "no quantity that depends on the response enters them" cut | `PD.lossIncl_le_Ziv` `ThmS/Integrate.lean:138`, `PD.lossExact_le_Zi` :158, `PD.exceptional_noiseData_iff` :122 |
| 102 | Step 4 (integration over the design), $C^\circ$, $n^\circ$, $n_{A,L}$, $C_E$, $n_E$ | 723–733 | Step 4 | 645–655 | kept, compressed: "By Step 3" → "By Steps 2–3"; "(Step 2)" after "$s_0(n)$" cut; zero extension and maximum over $s_0'\le s$ kept | `PD.lintegral_le_good` `ThmS/Integrate.lean:173`, `PD.expectation_bound` :240, `PD.exists_onset_rN` :214 |
| 103 | (D.1) | 734 | (D.1) | 656 | kept verbatim | `PD.expectation_bound` `ThmS/Integrate.lean:240` |
| 104 | by-product sentence after (D.1) | 735 | — | — | cut as tangent | none |
| 105 | Step 5: $K_\varepsilon$, $n'_\varepsilon$, failure event, Markov | 737–742 | (M) | 658–663 | moved to (M), written once for Steps 5, 6 and note 7 | `outer_markov` `ThmS/Summaries.lean:164`; `PD.markov_real` `ThmS/Proof.lean:29`, `PD.exists_rate_index` :38 |
| 106 | Step 5, rest (meaning of $O_P$, PIP, $J_n=\emptyset$) | 742–745 | Step 5 | 665–669 | kept verbatim (opening sentence points to (M)) | inside `thm_th_select` `ThmS/Proof.lean:64`; `one_sub_pip_le` `ThmS/Summaries.lean:155` |
| 107 | Step 5, two closing remarks (excluded data sets; strict inequalities and tie rules) | 745–747 | — | — | cut as tangent (the first is (M); "for every tie rule" stays in Step 6, n.680) | none |
| 108 | Step 6 (part (b)): expectation, in probability, PIP, HPM/MPM | 749–760 | Step 6 | 671–681 | kept, compressed: *In probability* cites (M); "and it is note 7" moved to note 7 | inside `thm_th_select` `ThmS/Proof.lean:64`; `hpm_mpm_of_half` :129, `thm_item2` `ThmS/Summaries.lean:112`, `thm_item3` :106; `Lstar_le_c0sel` `ThmS/Consts.lean:18` |
| 109 | Step 7 (Corollary 1) | 762–766 | Step 7 | 683–687 | kept verbatim | `cor_fixed_effects` `ThmS/Proof.lean:189`; `cor_item1` `ThmS/Consts.lean:95`, `log_p_sqrt_le` :43, `logdiv_antitone` :65 |
| 110 | Step 8, note 3 | 769–774 | *Note 3* (after Lemma A.7) | 700–705 | kept verbatim except "(Step 3)" → "(Steps 2–3)" | none |
| 111 | Step 8, note 5 | 775–778 | *Note 5* | 706–709 | kept verbatim | none |
| 112 | Step 8, note 7 | 779–780 | *Note 7* | 710–711 | kept, compressed: "Proved in Step 6" → "It is (M) as used in Step 6" | none separately (item 1 of `thm_th_select`; `PD.exists_rate_index`) |
| 113 | Step 8, note 8 | 781–782 | *Note 8* | 712–713 | kept verbatim | none separately (quantifier order of `cor_fixed_effects`) |

**Counts of rows by kind (113 rows, one kind each, by script):** kept verbatim 50 (in rows 12, 44, 72, 110 one named phrase
changes; rows 14, 15, 17 also gain one added sentence or parenthesis); kept, compressed 33; inlined 14 (rows 28, 32, 36, 69, 70,
76, 77, 78, 83, 84, 85, 86, 87, 88); moved 6 (rows 13, 16, 18, 19, 92, 105); cut as tangent 9 (rows 2, 43, 46, 67, 89, 93, 96, 104,
107); proved by citation 1 (row 56).

## Table 2. Exceptional events

"def" = where the event is defined or named; "bound" = where its probability bound is proved or invoked.

| event | signed: def / bound (lines) | short: def / bound (lines) | probability bound | same / changed | Lean |
|---|---|---|---|---|---|
| per coordinate $j$ in B.2: $\{W\le\frac34\}$, $\{W\ge\frac43\}$, $\{\lvert\bar Z\rvert\ge\frac12\}$ | 306–309 / 307–311 | 275–278 / 276–280 | $e^{-n/(512L^4)}$, $e^{-n/(576L^4)}$, $2e^{-n/(8L^2)}\le2e^{-n/(8L^4)}$; together $\le4e^{-n/(576L^4)}$ | same | `B1a_col` `Design/B1.lean:134` |
| $\mathcal E_1^c$ | 301 / 302, 311 | 270 / 271, 280 | $4p\,e^{-c_1n/L^4}$, $n\ge3$ | same | `B1a_prob` `Design/B1.lean:188`; `E1` `Design/B2.lean:273` |
| B.3 almost-sure event ($v^\top w_i=0$ for all $i$, $v$ in a basis of $\ker\Gamma^w$) | 325–326 / 325–326 | 294–295 / 294–295 | probability 1 | same | within `E2_of_net` |
| B.3 one direction: $\{n^{-1}\sum X_i^2\le\frac45\}$, $\{n^{-1}\sum X_i^2\ge2\}$ | 336–339 / 337–340 | 305–308 / 306–309 | $e^{-n/(6400L^4)}$, $e^{-n/(768L^4)}$; together $\le2e^{-n/(6400L^4)}$ | same | `B2_lower_tail`, `B2_upper_tail` `Probability/SubExp.lean:736,752` |
| $\mathcal E_2(q)^c$ | 316 / 317, 349–352 | 285 / 286, 318–321 | $e^{-c_2n/L^4}$ if $q'\log(ep/q')\le c_2n/L^4$ | same | `E2_of_net` `Design/B2.lean:583`; `Edes_prob_sample` `Design/LDes.lean:509` |
| $\mathcal A_n^c=(\mathcal E_1\cap\mathcal E_2(q_n))^c$ | 364 / 369, 385–387; used 731–734, 772–773 | 325 / 330, 346–348; used 653–656, 703–704 | $4p\,e^{-c_1n/L^4}+e^{-c_2n/L^4}\le5n^Ae^{-c_2n/L^4}$ ($\le r_n$ for $n\ge n_{A,L}$) | same | `ldes_window` `Design/BR.lean:408`, `EdesPlus_prob_sample5` :277 |
| null event $\{Cy^r=0\}$ | 445–447, 449, 464–465, 657, 716 | 399–401, 403, 639 | $P_e$-null (losses set to 1 on it) | same | `PD.exceptional_noiseData_iff` `ThmS/Integrate.lean:122` |
| scale event of C.2, $\mathcal B_n^c$ | 500 / 502–506, 523 | 452 / 454–458, 477 | $(8+24M)/(n-1)$ (Chebyshev) | same | `SG_bad_le` `ThmS/FD/SizeScale.lean:82` (Lean: exponential tail, route R2) |
| $\{E'>2N\}$ in C.2 | 516–518 / 523–524 | 468–470 / 477 | $e^{-N/8}$ (C.1(a), $x=N/8$) | same | within `sizeTail_general` `ThmS/FD/SizeTail.lean:154` |
| (G1) fails | 532 / 539–540 | 485 / 492–493 | $2/n$ | same | `g1_bad_le` `ThmS/FD/GoodG12.lean:131` |
| (G2) fails | 533 / 540–543 | 486 / 493–496 | $1/n$ | same | `g2_bad_le` :155, `union_chi_le` :60 |
| (G3) fails | 534 / 543–544 | 487 / 496–497 | $1/n$ | same | `g3_bad_le` `ThmS/FD/GoodG34.lean:26` |
| (G4) fails | 535 / 544–547 | 488 / 497–500 | $1/n$ | same | `g4_bad_le` `ThmS/FD/GoodG34.lean:114` |
| $\mathcal G_n^c$ | 531 / 537 | 484 / 490 | $5/n$ for $n\ge n_0$ | same | `good_bad_le` `ThmS/FD/Good.lean:21` |
| failure event of (a): excluded data set or $Z^{(a)}_n>K_\varepsilon r_n$ | 739–741 / 740–741 | 661–662 (M) / 662–663, used 665 | $\le\varepsilon$ for $n\ge\max\{n_{C_q+1},n'_\varepsilon\}$ | same | `outer_markov`, `PD.markov_real` |
| failure event of (b): excluded data set or $Z^{(b)}_n>K_\varepsilon r_n$ | 752–753 / 753 | 661–662 (M) / 662–663, used 674 | $\le\varepsilon$ for $n\ge\max\{n_{C_q+1},n_\beta,n'_\varepsilon\}$ | same | as above |
| HPM/MPM failure $\{Z^{(b)}_n\ge\frac12\}$ | 758–760 / 760 | 679–681 / 681 | $\le2C_Er_n$ | same | inside `thm_th_select`; `hpm_mpm_of_half` |
| note 5: $\{Z^{(b)}_n\ge\min(q,1-q)\}$ | 776–778 / 778 | 707–709 / 709 | $\le C_Er_n/\min(q,1-q)$ | same | none |
| note 3: $\mathcal A_n$ (lower bound) | 771–773 | 702–704 | $P^*(\mathcal A_n)\ge1-5n^Ae^{-c_2n/L^4}$ | same | none |

**No event and no probability bound changed.**

## Table 3. Thresholds on $n$

| # | condition | signed: form, location | short: form, location | verdict |
|---|---|---|---|---|
| 1 | $n\ge3$ throughout | 169 | 152 | same |
| 2 | $n\ge3$ in B.2 ($\frac43n\le2(n-1)$) | 302, 310 | 271, 279 | same |
| 3 | $q'\log(ep/q')\le c_2n/L^4$ (B.3) | 317 | 286 | same |
| 4 | $n\ge2s$ | 366, 390; 706, 726, 732, 773 | 327, 350; 631, 648, 654, 704 | same |
| 5 | $n_B(s,A,L)$: least integer $\ge3$ with $(C_q\sqrt n+1)(1+A\log n)\le c_2n/L^4$ for all $n\ge n_B$ | 365; used 386, 706, 726, 732, 773 | 326; used 347, 631, 648, 654, 704 | same |
| 6 | $n_{C_q+1}$ (§1) and $\lceil C_q\log n\rceil\le(C_q+1)\log n$ for $n\ge3$ | 49; 367; 706, 726, 734, 739, 751–752, 759, 773, 775, 782 | 45; 328; 631, 648, 656, 665, 673–674, 680, 704, 706, 713 | same |
| 7 | $n\ge3$ in the size of $T$ (B.5(iii), (iv)) | 406–407 ($\frac{\log3}{\log2}$, 3.16), 413 ($\log n/\log2\ge1$) | 366–368 ($h=\log n/\log2\ge\log n\ge1$) | reworded (equivalent: both use only $n\ge3$, i.e. $\log n\ge1$) |
| 8 | $n\ge3$, $p\le n^A$ in $m^\sharp_n+s_0\le C_m\log n$ | 411–412, 553 | 225–226, 236–237 | same (moved to A.5(d)) |
| 9 | C.2: $n\ge16$ ($I\subseteq[\frac34,\frac54]$) | 485, 515–516 | 437, 467–468 | same |
| 10 | C.2: $n/N\le\frac32$, $\frac1{n-1}\le\frac3{2\sqrt n}$, $e^{-N/8}\le\frac8{\sqrt n}$ | 504, 525 | 456, 478 | same |
| 11 | $n_0$ (1): $n\ge16$ | 457, 652 | 582 | same |
| 12 | $n_0$ (2): $N\ge4\log n$ | 652; used 540 | 582; used 493 | same |
| 13 | $n_0$ (3): $3\sqrt{\log n/N}\le1$ | 652; used 564 | 582; used 512 | same |
| 14 | $n_0$ (4): $3\sqrt{\log n/N}+C_AC_m(\log n)^2/N\le\frac12$ | 652; used 559 ($\delta_n\le\frac12$) | 582 as $\bar\delta_n\le\frac12$ ($\bar\delta_n$ defined 503); used 513 | reworded (equivalent: $\bar\delta_n$ is that expression) |
| 15 | $n_0$ (5): $N\varphi_0^2\ge1$ | 652; used 568 | 582; used 516 | same |
| 16 | $n_0$ (6): $\delta''_n\le1$, $\delta''_n=3\sqrt{\log n/N}+(12b_0+8)(M+1)/N$ | 552, 653; used 617 | $(12b_0+8)(M+1)+3\sqrt{N\log n}\le N$, 582; used 520 | reworded (equivalent: the signed inequality multiplied by $N>0$) |
| 17 | $n_0$ (7): $\rho_n\le1$, $\rho_n=8(M+1)/(N\varphi_0^2)$ | 552, 653; used 669 | $8(M+1)\le N\varphi_0^2$, 583; used 510, 522 | reworded (equivalent: multiplied by $N\varphi_0^2>0$) |
| 18 | $n_0$ (8): $e^{2\epsilon_n}\le4$ with $\epsilon_n$ replaced by its bound in $(s_0,A)$ and $n$ | 587–588, 653; used 599 | $(\bar\delta_n+\frac{0.02n+1}{n^2-1})C_A\log n\le\log2$, 583; used 542 | reworded (equivalent: s.587 gives $\epsilon_n\le(\delta_n+\frac{0.02n+1}{n^2-1})C_A\log n$ and $\delta_n\le\bar\delta_n$; the bound $\le\log2$ is $e^{2\cdot\text{bound}}\le4$; Lean `NCond.eps` with $p$-free `deltaN` encodes exactly this) |
| 19 | $n_0$ (9): $q_n\le\frac12$ | $q_n=[\frac{eC_A\log n}{4(n+1)}(1+\frac1{g_0})e^{2\epsilon_n}]^{1/2}$ ($\epsilon_n$ by its bound), 591, 653; used 595, 599 | $q_n=[\frac{eC_A\log n}{n+1}(1+\frac1{g_0})]^{1/2}$, 527, 583; used 532, 546 | **changed**: new $q_n^2=4e^{-2\bar\epsilon_n}\cdot$ old $q_n^2\ge$ old $q_n^2$ under (8). The new condition $eC_A(1+\frac1{g_0})\log n/(n+1)\le\frac14$ implies the signed one, not conversely: $n_0$ may increase (by about a factor up to 4 at the margin). Same constants $(s_0,A,g_0)$. **Defect D1.** |
| 20 | $n_0$ (10): $n\ge c/(c-L_*)$ | 654, 656; used 660 | 583; used 573 | same |
| 21 | $n_0$ (11): $n/5\ge(s_0(A+1)+2)\log n$ | 654, 656–657; used 661–662 | 583; used 577 | same |
| 22 | $\log2+\frac12\log(n+1)\le\log n$ (from $n\ge16$) | 631 | 576 | same |
| 23 | $n_{\rm FD}$ | 452–453; $n_{\rm FD}:=n_0$ 681 | 406–407; 613 | same definition; numerically inherits D1 through $n_0$ |
| 24 | $n^\circ:=\max_{s_0'\le s}n_{\rm FD}(s_0')$; $n\ge\max\{3,2s,n_B,n_{C_q+1},n^\circ\}$ | 725, 726 | 647, 648 | same (inherits D1) |
| 25 | $n_{A,L}$: least integer $\ge3$ with $5n^Ae^{-c_2n/L^4}\le r_n$ for all $n\ge n_{A,L}$ | 731 | 653 | same |
| 26 | $n_E:=\max\{3,2s,n_B,n^\circ,n_{A,L}\}$ | 732; used 734, 737, 751, 759, 775, 782 | 654; used 656, 659, 673, 680, 706, 713 | same (inherits D1 through $n^\circ$) |
| 27 | $n'_\varepsilon$: least $n\ge n_E$ with $C_Er_n<\varepsilon$ ($r_n$ decreasing for $n\ge3$) | 737–738; used 739, 752 | 658–659; used 665, 674 | same |
| 28 | $n_\beta$ | 124 (§2); used 734, 749, 751–752, 759, 775 | 120 (§2); used 656, 671, 673–674, 680, 706 | same |
| 29 | $n^*$: least $n\ge3$ with $(C_{\rm sel}+1)\sqrt{(A+\frac12)\log n/n}\le\varphi\underline b$ | 763–765; used 782 | 684–686; used 713 | same |
| 30 | (D.1) ranges $n\ge\max\{n_{C_q+1},n_E\}$, $n\ge\max\{n_{C_q+1},n_\beta,n_E\}$ | 734 | 656 | same |
| 31 | Step 5 / Step 6 / note 3 / note 5 / note 8 ranges | 739; 751, 752, 759; 773; 775; 782 | 665; 673, 674, 680; 704; 706; 713 | same |
| 32 | Chernoff parameter ranges: $0\le\lambda\le1/(4K^2)$; $\lambda=1/(96L^4)\le1/(4L^2)$; $0\le\lambda\le1/(16L^2)$ | 290; 307; 337 | 259; 276; 306 | same |

**Only #19 is changed.** It moves an existential threshold of Part C. The signed statement (constants and indices that exist,
depending on the same arguments) is unaffected, but the short proof's $n_0$ is not literally the signed one, and Lean's `NCond.q`
(`ThmS/FD/Frame.lean:141`) encodes the signed condition.

## Table 4. Frozen constants and internal values

| constant | signed lines | short lines | same / changed |
|---|---|---|---|
| $j_0=\lceil(2A+1)s_0\rceil+1$ (§1 $j_0(k)$; A7′; B.5(iii); Setting) | 46, 124, 375, 435; used 406, 534–535, 545–547, 634–645, 670 | 42, 120, 336, 389; used 367, 488, 498–500, 588–596, 602 | same |
| $C_*(k,A)=2k+3[Aj_0(k)+k+\log(j_0(k)+1)+1]$ | 47, 379, 435; used 547, 623, 630 | 43, 340, 389; used 500, 575 | same |
| $c_0(s,A)=\max_{1\le k\le s}\max\{4C_*(k,A),32[k(A+1)+2]\}$ | 47; 379, 419, 711, 724 | 43; 340, 378, 636, 646 | same |
| $C_{\rm sel}(s,A)=4\sqrt{c_0(s,A)}$ | 48; 379, 691, 762–763, 781 | 44; 339, 617, 683–684, 712 | same |
| $C_q=2(s(A+2)+4)/\log2$ | 48; 364–367, 385, 407, 413 | 44; 325–328, 346, 366 | same |
| $c_1=1/576$ | 285; 302, 369, 386 | 254; 271, 330, 347 | same |
| $c_2=10^{-5}$ | 285; 317, 351–352, 365, 369, 731, 772 | 254; 286, 320–321, 326, 330, 653, 703 | same |
| window 2: B.3 window $[\frac45,2]$ (and B.2's $[\frac12,2]$ of $\mathcal E_1$) | 339–340, 345; 301 | 308–309, 314; 270 | same |
| B.2 Chernoff: $\mu=1/(64L^4)$, $\lambda=1/(96L^4)$, thresholds $\frac34,\frac43,\frac12$ | 306–309 | 275–278 | same |
| B.3 Chernoff: $\mu=1/(640L^4)$, $\lambda=1/(384L^4)$; 64, 128, 192, $\frac32(8L^2)^k$; net $\frac1{10},\frac1{20},21$ | 335–347 | 304–316 | same |
| B.1(iv) coefficients 16 and 8 ($e^{16\lambda^2K^4}$, $e^{8\mu^2K^4}$, $EZ^4\le16K^4$) | 290, 296–298 | 259, 265–267 | same |
| $C_A=8+3A$ | 470; 543 | 424; 496 | same |
| $C_m=2s_0+1+\frac{s_0A+(s_0+2)/2}{\log2}$ | 553 | 226 | same (Lean `CmF` `ThmS/FD/Frame.lean:97` is $4s_0+2+\dots$, already so against the signed text) |
| $C_T=2^{s_0/2}\kappa^2/c_{\rm den}+12+36M+8$ | 490 | 440 | same |
| $b_-=b_0/2$, $b_+=b_0(2(1+M)+1)$ | 486 | 438 | same |
| $\kappa=(b_+/b_-)^{0.51}$; $\bar\rho$, $c'_{\rm IG}$, $c_{\rm den}$ | 486–487 | 438–439 | same |
| $L_*=\max\{4C_*,32[s_0(A+1)+2]\}$ | 435 | 389 | same |
| signal step: $\frac14$ ($N_S\le\frac14\Delta_S$, $V_S\ge\frac14\Delta_S$) | 630 | 575 | same |
| signal step: $\frac18$ ($\frac{V_S}8$) | 607, 617 | 566, 568, 577 | same |
| signal step: $\frac n5$ | 607, 618, 624, 654 | 567–568, 577, 583 | same |
| signal step: $\frac1{32}$ ($\frac{L\log n}{32}$, $L_*/32$) | 624, 661 | 577 | same |
| $q_n$ (C.6), weights of $\Upsilon_n$ | 591 | 525–527 | **changed** ($a_J$ has $2^j$ for $e^{j\epsilon_n}$; $q_n$ larger; D1). $c_q$, $K_{s_0,j_1}$ same (592–593 / 528–529) |

All constants HQ ordered kept are the same.

## 5. Line ledger (§4 of each file; raw lines include headings and blanks)

Counted directly by script between the headings "## 4. Proof", "### Part A", "### Part B", "### Part C", "### Part D", "## 5.".

| part | signed lines | raw | non-blank | chars | short lines | raw | non-blank | chars | raw change |
|---|---|---|---|---|---|---|---|---|---|
| §4 preamble (Plan, notation) | 153–170 | 18 | 15 | 1522 | 137–153 | 17 | 14 | 1400 | −1 |
| Part A | 171–280 | 110 | 93 | 9832 | 154–249 | 96 | 83 | 9135 | −14 |
| Part B | 281–431 | 151 | 126 | 12989 | 250–385 | 136 | 114 | 12260 | −15 |
| Part C | 432–688 | 257 | 224 | 24826 | 386–614 | 229 | 205 | 23132 | −28 |
| Part D | 689–783 | 95 | 84 | 9197 | 615–714 | 100 | 87 | 9590 | +5 |
| **§4 total** | 153–783 | **631** | **542** | **58366** | 137–714 | **578** | **503** | **55517** | **−53 (−8.4 %)** |
| (§3, for reference) | 126–152 | 27 | 23 | 2228 | 122–136 | 15 | 12 | 1266 | −12 |

Lemma A.7 moved from Part A (s.271–280, 10 raw, 849 chars) to Part D (n.690–699, 10 raw, 859 chars incl. "*Note 3.*"). Like for
like: Part A 100 → 96, Part D 85 → 90. §4 non-blank −39 (−7.2 %), characters −2849 (−4.9 %). The 578 matches the commit message of
e26669cb.

## 6. Corrections and open points

### 6.1 Defects found (Tables 2–4 and the text)

- **D1 (Table 3 #19, Table 4).** $n_0$ condition "$q_n\le\frac12$" is **changed**: it is stated for the new, larger $q_n$ (n.527,
  583) and is stronger than the signed condition (s.591, 653). The proof is correct with it, but the short proof's $n_0$, hence
  $n_{\rm FD}$, $n^\circ$, $n_E$, can be larger than the signed ones. The writers called it "larger or equal" (PART_CD (i-c) #9) and
  "same condition on the new (larger) $q_n$" ((i-d)) but did not classify it as a change. Lean `NCond.q` / `qN` encode the signed form.
- **D2 (§5 of THM2_SHORT, n.726–728, against §4 n.431–433).** §5 says "Citations used in the proof: **none** in the main text of §4.
  One exact citation is offered **as an alternative** for Lemma C.1(a) (marked there …)". In §4 the citation **is** the proof of the
  two tails of C.1(a) (signed proof s.477–481 removed) and is not marked as an alternative. §5 must say that C.1(a)'s tails are
  proved by citation. Also §5 still lists "the moment generating function … of a chi-square variable", which only the cut proof
  used (harmless).
- No defect in Table 2 (all events and bounds same) or in the frozen constants of Table 4.

### 6.2 Corrections to the writers' tables

1. PART_CD (i-a), "Lemma C.7(b), proof → *Fit* 174–182": *Fit* is CD 174–183 = n.559–568 (the display n.568 is its end).
2. PART_CD (i-a), "Lemma C.8(a) → *Signal* 184–187": *Signal* is CD 184–188 = n.569–573. Signed C.8(a) statement starts at s.620
   (s.621–622 for $\Delta_S$ and (a)), not s.622.
3. PART_CD (i-a), "Lemma C.8(b) → *Noise*, *Conclusion* 189–191": they are CD 189–193 = n.574–578.
4. PART_CD (i-a), "Lemma C.1, proof of the two tails 477–480": the cut proof runs to s.481 ("take $t=2\sqrt{dx}$").
5. PART_CD (i-a) marks the bounds for $Z^{\rm(iv)}$, $Z^{\rm(i)}$ "kept"; the script shows three and two replaced phrases
   ($e\,n^{-2}$ for $e^{\rho_n}n^{-2}$; (C.6), (C.7) for Lemma C.9; "$\rho_n\le1$" dropped). Reclassified "kept, compressed".
6. PART_CD (i-a), Step 6 "kept": *In probability* is rewritten (cites (M); "and it is note 7" moved). Reclassified "kept, compressed".
7. PART_AB (i), §3 "Where each assumption enters": the change list misses "Part C (union bounds, **Lemma A.5(d)**)" (n.132–133).
8. PART_AB (i), "Lemma A.7 → Part D, Step 8; new lines 23": its place is now n.690–698.
9. PART_AB (iii) item 1 (size check, n.366–369): **re-derived and confirmed.** $C_q\log n=(2sA+4s+8)h$; $s_0+j_0\le(2A+2)s_0+2\le
   2sA+2s+2\le C_q\log n$; $s_0+m^\sharp_n\le C_m(s)\log n=(2s+1)\log n+(sA+\frac s2+1)h\le(sA+\frac52s+2)h\le C_q\log n$, using
   $h\ge\log n\ge1$ for $n\ge3$. The "by (i)" supplies $s_0\le K$ for A.5(d).
10. LEAN_DECLS rows used as given; all names resolve at the lines given. Lean `NCond` carries the signed
    $\delta''_n$, $\rho_n$, $\epsilon_n$, $q_n$ forms (`ThmS/FD/Frame.lean:107–124, 132–144`); for rows 74, 75, 77–81, 83–86, 90
    the Lean declarations certify the signed statements, which the short text implies (C.4(c),(d) with equivalent thresholds) except
    for C.6's new $q_n$ (D1).

### 6.3 Signed items with no counterpart in the short text

All are cuts listed in Table 1: s.141–145 ([PF] difference); s.197 (shape sentence); s.416–417 (clipped size); s.429–430 (closing
paragraph of B.5); s.549, 647–648, 663–664 (remarks on $C_*$, $j_0$, $L_*$); s.683–687 (use of the class hypotheses); s.720–721
(last clause of Step 3); s.735 (by-product); s.745–747 (two closing remarks of Step 5; tie rules survive in Step 6, n.680). Content
that is no longer **citable** although its argument survives: C.2 at a general $m$ (s.488, first display); signed C.7(b) without
the signal hypothesis (now only the display n.568); C.8(b) for general $L\ge4C_*$ (now only $L=L_*$); the names $\delta''_n$,
$\rho_n$, $\epsilon_n$ and Lemmas C.5, C.8, C.9. Nothing in §4 of the short cites a vacant number (checked: no "B.4" outside the
Plan sentence n.142, no "B.5(v)", "C.5", "C.8", "C.9", "§8", $\rho_n$, $\epsilon_n$, $\delta''_n$, $\varpi$).

### 6.4 Short text with no signed source

- n.141–142: the sentence on the vacant numbers A.7, B.4, B.5(v).
- n.366–369: the arithmetic of the size check (new; item 9 above).
- n.225–226, 236–237: the $C_m$ sentence of A.5(d) and its two-line proof (source s.411–412, 553, but the proof is new text).
- n.431–433: the Laurent–Massart citation (D6; D2).
- n.503: the name $\bar\delta_n$ (the expression is s.652).
- n.525, 541–545, 548: $a_J$ with the factor $2^j$, the *Truncation* step, the arithmetic for the new $q_n$ (D1).
- n.577: "$V_S/8\ge\frac{L_*}{32}\log n$", the explicit link that the signed text leaves to C.8(b).
- n.589–590: display tags (C.6), (C.7) (new labels; not Lemmas C.6, C.7 — a reader may confuse them).
- n.658–663: the block (M) (source s.737–742, now stated for a generic loss $Z$).
- n.630: the heading "Steps 2–3". Open: §3 (n.131) still says "Steps 1, 3, 4" for A1 and the Plan/§3 keep signed step numbers;
  "Step 3" no longer exists as a heading (minor wording; note 3, n.702, was updated to "Steps 2–3").
