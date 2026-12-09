# R1: Theorem 1's fixed-design lemma by three tests. Step map, thresholds, Lean sketch

Lead theorist (Fable 5.2), 2026-12-09. Draft `R1_core.tex` (four blocks against `A1_thm1.tex` at 7c63018d, commit 1b;
ranges in its header); gating review `../REVIEW_R1.md` (PASS-WITH-FIXES, all findings applied); frame
`R0_frame_tight.tex` (labels `A0r:sec`, `A0r:noise`, `A0r:test`); constants `CSTAR.md`. Full R1 is GO (Lean Dept);
the fallback is not used, but the swap point stays documented in the header of `R1_core.tex`.

## 1. Measured

Private build of 7c63018d + tight frame + the four blocks (after the review fixes, with `def:B-fd` kept): 0 errors,
one undefined reference (`lem:B-aux-ridge` from `A4`, §4 item 1). `A1_thm1.tex` 560 → 408 lines (40,529 → 29,434
bytes, −27%; −30% once the kept definition goes with R3); §A.2 about 8.3 → 6.2 pp; the fixed-design subsection
(kept definition, constants, statement, proof) is about 2.2 pp (was 4.3). Total 188 → 187 pp with the frame
(1.3 pp) added and nothing yet removed from §A.3.

## 2. Old → new step map

| f84be884 | R1 |
|---|---|
| "Fixed designs" paragraph, `def:B-fd` (E), (C), (ND), cutoff $m_n(t)$ | setting and (E), (F; $g_0,q$) of `A0r:sec`; hypotheses $q\le C_wt$ and ($q\ge p$ or $2^{-q}\le e^{-8t}$) |
| `lem:B-aux-ridge` ($\mathsf M^{(c)}_T$) | not used |
| constants $C_{X,1},\dots,C_{X,8}$, $C_X$, $M_X$, $n_X$, sandwich | $H$, $C_X^\circ$, $C_{X,8}$, $M_X$, $C'_w$, $C_m$, $n_X$ (one display, one list of four conditions) |
| statement of `lem:B-aux-core` | same conclusion, $\mathcal U_t$, $j_t$, range of $t$; new hypotheses |
| Step 1 (signal and noise through two ridge matrices) | not needed |
| Step 2 noise event (G1), (G2), (G3) and (2a)–(2c) | Step 1: $\mathcal G=\mathcal H_{2t}(\bar d)$ (`A0r:noise`), and (A1:eq:WT): $d_T\ge n/2$, $\lvert W_T-d_T\rvert\le10ud_T$ |
| Step 3 models above $m_n(t)$ (mixture density, Markov) | test (a) inside Step 2: prior mass above $q$, $2^{-q}\le e^{-8t}$; the density argument is `A0r:test` |
| Step 4 sizes between $s_0+j_t$ and $m$ (fractional moment $\mathsf c_A$, Jensen, (ND)) | test (c): Gaussian ball bound at the floor $g_0$ on $S$ |
| Step 5 small models that lose signal (cross term (G3)) | test (d): one-dimensional Gaussian test along $X_S\theta-\mu$ |
| Step 6 remaining models (conditional laws of $v$ and $\theta$) | tests (b) and (d) for the draw itself; no conditional law |
| Step 7 | Step 4: $\mathsf D_n\le e^{4t}$, Markov |
| `A1:sec:const` first paragraph | $C_\star^2=C_X^2+C_X/2+1$, $C_w=C_qC_\star^2+1$; boxed display unchanged |
| proof Step 0 | + the window: $q_n(M)\le C_wt$, $2^{-q_n(M)}\le e^{-8t}$ if $q_n(M)<p$ |
| Step 2 (D2) (E), (C); (D3) (W), (ND) | (D2) (E); (D3) (F; $g_0,q_n(M)$) from `lem:B-des`(iii), $s_0\le\min\{q_n(M),K\}$ |
| Step 4 Support through $m_n(t)$ | direct: $2s+j_t\le(2s+1)M\le C_qM\le q_n(M)$, or $q_n(M)=p$ |
| Steps 1, 3, 5, complements, Cor 2(i) | unchanged |

Order of the cover (pre-check I3), as written in the draft: for $\lvert S\rvert>q$ test (a); for $\lvert S\rvert\le q$: (b)
$\lvert v-1\rvert>50u$; then, on $\frac12\le v\le\frac32$, since $C_X\ge50$ a draw of $\mathcal U_t$ has $k>s_0+j_t$ (c) or
$\lVert X_S\theta-\mu\rVert^2>C_Xt$ (d).

## 3. Constants and thresholds (pre-check I4), all in the constants only and free of $t$

- $C_X\ge C_X^\circ=(\sqrt H+\sqrt{32})^2$, $H=35(3A+5)+6$; function of $A$. Used: (d); $C_X\ge50$ in the cover.
- $M_X=\max\{16,(A+1)\bar s,\frac12\log C_{X,8}\}$, $C_{X,8}=2\cdot4^{\bar s}\kappa^2/c_{\rm den}$; function of $(\bar s,A,\mathsf B,g_0)$,
  nondecreasing in $\bar s$, $\ge16$. Used: $t\ge16$; $\bar s\log n\le t$; $(2\bar s+1)\log n\le3t$; $\mathsf D_n\le e^{4t}$.
- $n_X$: least integer $\ge\max\{10^8,2\bar s\}$ from which (i) $(C_w+\bar s)\sqrt n\le n/2-1$ [$d_T\ge n/2$];
  (ii) $2C'_wn^{-1/4}\log n\le4$ [$10u$ bound]; (iii) $C_m\log n\le\sqrt n$ [test (c)]; (iv) the scale condition of
  `A0r:noise` at $x=2\sqrt n$. $n\ge10^8$ gives $50u\le\frac12$. Function of $(\bar s,A,g_0,C_w)$, nondecreasing in $\bar s$.
- Order of definition: $H\to C_X\to C_\star\to C_w\to n_X$; $C_X$ is a function of $A$, so there is no circularity.
- In the theorem: $\bar s=s$, $\mathsf B=M_E=2\bar\kappa$, $g_0=c_\psi/8$, $C_w=C_qC_\star^2+1$. No $L$ anywhere.

## 4. Conditions for landing BLOCK A (PLAN §4; review finding 2)

1. `lem:B-aux-ridge` (7c63018d: `A1` 58–78) is cited by main's `A4_cor2g_part1.tex` (20, 82, 91): delete only after
   Pod 1's citation pass is merged; if it is not merged when R1 lands, keep those lines verbatim after the
   definition, or redirect in `A4` ((a), $c=1$ → `A2:slab`; (b), $c=1$ → `A2:smoother`(b),(d)).
2. While the design lemma retains (iv)'s (C) and (v)'s (ND), their definitions and the notation-table target are
   preserved: at 7c63018d, `lem:B-des`(iv) names (C; $M_C$), (v) names (ND; $c_D,m$), (W) names $m_n(t)$; commit 1b
   moved the old estimate (g) into the proof and the cutoff paragraph (`A0e` 158–169, display `eq:B-cutoff-window`),
   which cite `eq:B-mnt`; `A0b` 87, 89, 107 cite `def:B-fd` and `eq:B-mnt`. So BLOCK A **keeps the complete
   definition `def:B-fd`, with `eq:B-mnt`, verbatim**, each label once, with one sentence saying that the lemma of
   the section does not use (C), (ND), $m_n(t)$. The cutoff stays while the design proof or the opening of §A.3 cites
   it (`A2`'s (C.0) goes with R2, commit 2a; `A2:weights`(d) is removed there too). When R3 removes the remaining
   uses, the obsolete clauses, the definition and the affected rows of `A0b` go in the same change.
3. `A0b` rows of the old proof's own objects ($\mathsf M^{(c)}_T$, $C_T$, $\mathsf f$, $\bar a_n$-objects, $C_{X,\cdot}$) go with
   BLOCK A; the rows of (C), (ND), $m_n(t)$ stay until R3.
4. `lock_check.py` check 5 looks for "$C_\star\ge1$", "$M_{0\star}\ge16$" and the two boxed forms: BLOCK B keeps them.
5. With BLOCK A as drafted, a private build on 7c63018d + tight frame has 0 errors and one undefined reference,
   `lem:B-aux-ridge` from `A4` (condition 1).

## 5. Lean sketch (for the hand-off; R2 goes first)

Hard condition from the Lean Dept: R1 **bypasses** `Dist/LemmaX` in Theorem 1's proof and does not delete, move or
re-sign any shared `LX.*` declaration. So everything below is **added beside** the present files; the old `lemmaX`
and `dist1_good` stay as they are, unused by `ThmD/Proof.lean` after the switch.

**No longer called by Theorem 1** (may still be used by Cor 2G etc.; inventory `LEAN_DELTA_INV.md`):
`Dist/LemmaX/Moment` (`mid_det`, `mid_prob`, `BF_pointwise`, `layer_sum`, `tau_sum`, `F2ev`, `Vsum`);
`Far`, `FarAux` (`far_det`, `gain_arith`, `Qc_ge_far`); `Good` (`good_center`, `good_scale`, `good_v`, `good_cond`,
`good_notbad`); `CondLaw` (`igMeasure_tail`, `cond_theta`); `SizeTail`, `SizeAux` (`F1ev`, `F1_prob`, `sizeTail_det`,
`prior_tail_le`); in `Core`: `den_analytic`, `window_ineq`, `lemDenRho`, `Setting` (its (C), (ND) fields); in `Noise`:
the N3 part of `NoiseEv`/`noise_prob` and `noise_consequences`; `Constants` (`Par.C`, `exists_n0`, unless choice (I) of
`CSTAR.md` is taken for `C`, `M0`); `LemmaX.lean` (`lemmaX`, `lemmaX_setting`, `postProb_bad_le`,
`postProb_le_of_slices`); (until R3 the paper still states (ND) and (W) in `lem:B-des`, so their Lean counterparts stay
proved, just not called by the new Theorem 1 proof) in `Design/B2`: `NDAvg`, `ND`, `ND_of_Edes`, `W_of_Edes`, `mcut`, `window_arith`,
`window_min_le`; the general-$c$ ridge lemmas of `LinAlg/SpectralCore` (`McSmooth_*`, `QcScore_*`).

**Still used:** `Defs` (`noiseData`, `suppF`, `badX`: the bad set is unchanged), `Contrast`, `ContrastMarg` (`mgen`,
`inner_gen`, `lintegral_mgen`), `P1` (`post_model_eq`, `thmTa`, `lemNum`), `Ell`, `Retained`, `NoiseAux` (`tail_N1`),
`Probability/{ChiSquare, Gaussian}`, `Posterior/*`, `Prior/Lemmas`, `Design/{B1, B2 (E1, E2, gram_floor, FW,
FW_of_Edes), BR, LDes}`, `Dist/Dist1/{Prod, Meas, Noise, Numeric, Pointwise}`, `ThmD/{E2Raw, Numeric}`.

**New lemmas** (names are suggestions):
1. `gamma_lower`: $\Gamma(\nu)\ge e^{-1/2}\nu^{\nu-1/2}e^{-\nu}$ for $\nu>0$ (integral of $z^\nu e^{-z}$ over
   $[\nu,\nu+\sqrt\nu]$). Shared with R2.
2. `evidence_lower` (`A0r:test`(a)): for every contrast vector, $\mathsf m_{b_+}(S_0;x)\ge c_{\rm den}D_{S_0}^{-1/2}\nu^{-1/2}\mathsf f(x)$,
   from `mgen`'s closed form, the slab minimum at $\theta^*$ and `gamma_lower`. Shared with R2.
3. `testing_ineq` (`A0r:test`(b)): `postProb` is Bayes' formula by definition (`postNum` over `joint`), so this is
   `P1.thmTa` (the IG envelope) and `P1.lemNum` (unit expectation) with the indicator of a draw event kept inside
   the integral and a data event $\mathcal G$ kept in the expectation; Tonelli over $(\varepsilon,\theta,v)$. The change
   of scale standardised → response/contrast is the one already in `post_model_eq` and `LX.slabG_mul_likG_eq`.
   Model-set form (c) shared with R2.
4. `noise_event_2t`: (N1), (N2) at level $2t$ for $\lvert T\rvert\le\min(p,q+\bar s)$; `tail_N1` and the (N2) half of
   `noise_prob`, with the union taken over all sizes up to $\bar d$ (no design hypothesis). Shared with R2 at level
   $\log n$.
5. `resid_window` (A1:eq:WT): $d_T\ge n/2$, $\lvert W_T-d_T\rvert\le10ud_T$; arithmetic from the four $n_X$ conditions.
6. `test_var`: under $Q_{S,\theta,v}$, $\lVert(I-P_T)x\rVert^2=v\chi^2_{d_T}$; two one-sided tails at $8t$
   (`laurentMassart_upper`, lower tail of `lem_chi_a`).
7. `test_size`: at fixed $v$, the $\theta$-mixture is $N(0,v(I-\mathsf M_S)^{-1})$; density of its projection on
   $\operatorname{col}X_S$ is $\le(\pi c_Dn)^{-k/2}$; ball volume (Mathlib `EuclideanSpace.volume_ball`);
   $\Gamma(z+1)\ge z^ze^{-z}$ as in `TS.chi_trunc`. This is the one genuinely new computation.
8. `test_mean`: Gaussian one-dimensional tail along $\mathsf z/\lVert\mathsf z\rVert$.
9. `lemmaX_tests`: assembly, statement = `lemmaX` with the three interface hypotheses (`∑ μ² ≤ nM`,
   `∑ θ*² ≤ nM′`, `NDAvg … (mcut …)`) replaced by (`∑ μ² ≤ nM`, `FW (Xmat (DX X)) q g₀`, `q ≤ C_w t`,
   `p ≤ q ∨ 2^{-q} ≤ e^{-8t}`); same conclusion on `badX … C 32 t`.
10. `dist1_good_tests`: `dist1_good` with the same replacement in the interface of the design set $G$; its proof is
    the present one with `lemmaX_tests`; the $E_2$ clause already has supports $\le2s+\lceil32t/\log n\rceil$.
    In the new interface choose the explicit $C_X$ (respectively $C_\star$) and $M_X$ before quantifying over
    $C_w\ge1$, then choose $n_X(C_w)$. Quantify $q$ with the design and level, and include or derive
    $s_0\le\min(q,K)$. This order permits the theorem to instantiate $C_w=C_qC_\star^2+1$.
11. `ThmD/Proof.lean`: call 10 with $G=\mathcal E^+_{\rm des}(q_n(M))$; supply `FW` by `FW_of_Edes` (exists) instead of
    `ND_of_Edes`/`W_of_Edes`; add the two window facts of Step 0. The six locked headers are untouched; the
    existential witnesses may stay (choice (I) of `CSTAR.md`) or change.

**Witnesses (ruling).** The paper takes the clean $C_X=C_X^\circ(A)$ (choice (II) of `CSTAR.md`). The Lean pod **may
keep its old witnesses `C` and `M0`**: the lemma holds for any $C_X\ge C_X^\circ$ (the bad set shrinks), Lean's
`Par.C` is far above $C_X^\circ\le210A+426$, and $M_X$ only has to satisfy the three lower bounds of §3. It **must
re-derive `n0`** with the four conditions of §3 at $C_w=C_qC_\star^2+1$ for its own $C_\star$ (take the maximum with the
old `n0` where convenient): the old onset does not imply them.

Rough size: 1,000–2,000 new lines (items 3 and 7 dominate), nothing deleted in shared files.
