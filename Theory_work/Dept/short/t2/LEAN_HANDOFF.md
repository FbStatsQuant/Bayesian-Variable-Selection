# Lean handoff note: shortened proof of Theorem 2 + Corollary 1 (Team T2 → Lean Dept)

Author: Opus seat W2-B, Team T2 (proof-shortening campaign), first version 2026-12-08, before CP-B. It is written for a
Lean engineer who has not followed the campaign. It goes inside T2's CP-B (`Theory_work/Dept/short/BRIEF.md` §6).
The correspondence table between the signed and the short paper proof is the lead's `CORRESPONDENCE.md`; this note
may be updated once that table is final. The step-by-step map "signed paper step → Lean declaration" is
`Theory_work/Dept/short/t2/check/LEAN_DECLS.md`.

**What I read.** The Lean source is `Lean/SmcBvs/**` of the paper branch `dept/theory-t2-short` (commit cc9e1629). For
`Lean/SmcBvs/` it is byte-identical to the frozen tag `lean-thm2-original` (cbcc3a41) and to `origin/lean/thm2-short`
(854013f3); all three were compared with `git diff --quiet`. `ThmS/FD/` is present in the working tree. Line numbers
below are declaration lines; "code" counts non-blank, non-comment lines, from the Lean Dept's counter
`Lean/scripts/lean_length.py` (copied from `origin/lean/thm2-short`, run with stdlib Python on a scratch copy of the
source). Reference checks are by name, over comment-stripped source. **No Lean was built or run.** All paths without a
prefix are relative to `Lean/SmcBvs/`.

**Words used.** "Signed proof" is `Theory_work/Dept/t2/THM2.md` §4 (Parts A–D), which the current Lean formalises.
"Short proof" is `Theory_work/Dept/short/t2/THM2_SHORT.md` (being assembled tonight). "The BRIEF metric" is the Lean
length of BRIEF §2: the lines of every `SmcBvs` module in the import closure of `ThmS/Proof.lean` (the module that
proves both mains): today **75 files, 20,122 lines, 16,104 code lines** (`Lean/tasks/SHORT/BASELINE.md` on
`origin/lean/thm2-short` gives the same numbers). "Shared" means a module also in Theorem 1's closure (50 of the 75).

## 1. The task in five lines, and what is frozen

1. The short paper proof is the **same mathematical proof** as the signed one: same skeleton, events, lemma roles and
   constants. Every change is paper-only (inlining, merging, writing). **No Lean statement and no Lean lemma has to
   change for the Lean to formalise the short proof**: the current Lean lemmas are as fine as or finer than the short
   paper's (§2, §3).
2. The work is therefore **shortening the existing Lean** by the delta list of §4: pruning imports, deleting
   unreferenced declarations, removing verbatim duplicates, merging the $Z^{\rm(i)}$ / $Z^{\rm(iv)}$ proofs and
   compressing threshold bookkeeping. None of these changes a proof route.
3. Expected result: **16,104 → about 13,000 code lines** of the BRIEF metric with the items I could verify by reading
   (−19 %); about **11,600** if the shared Theorem 1 files are also split (§4, item 17; UNVERIFIED).
4. Items in shared files (most of the saving) need **the manager's coordination with Team T1** (THM1_SHORT), because
   they change Theorem 1's files too; a shared file is edited on one branch only and the other branch takes the commit
   (`Lean/tasks/SHORT/COMMON.md` §2).
5. Each step ends with the gate below; the order is in §5. Optional route changes for the owner are in §6 (none adopted).

**Frozen (do not touch).**
- The six mains and their signed statements: `SmcBvs.thm_th_select` (`ThmS/Proof.lean:64`, statement through the
  `:=`; 29 statement lines) and `SmcBvs.cor_fixed_effects` (`ThmS/Proof.lean:189`), signed at CP1 6d60bb7c
  (`Lean/CP1_thm2.md` §0); the four Theorem 1 mains in `ThmD/Proof.lean` (CP1 d8d681e3). The definitions the
  statements unfold to: `ThmS/Statement.lean` (whole file: `j0sel` :33, `Cstar` :36, `c0sel` :41, `Csel` :45, `rN` :48,
  `tNp` :51, `nWindow` :57, `SmallSetFloor` :66, `BetaMinAt` :72, `Jsel` :76, `postModel` :84, `pip` :87, `mpm` :90,
  `IsHPM` :95, `OuterExpLE` :98, `lossExact` :102, `SelAssumptions` :108, `nStar` :133), `Design/B2.lean:25` (`Cq`),
  `ThmD/Statement.lean`, `ThmD/Companion.lean`, `Assumptions/Basic.lean`, `Model/*`, `Prior/{ModelPrior,Slab}`,
  `Posterior/Basic`. `Lean/scripts/statement_guard.sh` (on `origin/lean/thm2-short`) checks all of this.
- `Lean/scripts/check.sh` **final mode** (no `--allow-sorry`) must pass: the build completes; no `sorry`, `admit`,
  `native_decide` or `axiom` keyword anywhere in `SmcBvs/` and `SmcBvs.lean` (comments stripped); `#print axioms` of each
  of the six `MAINS` (`check.sh:22`) is within `[propext, Classical.choice, Quot.sound]` (`check.sh:23`). `MAINS` and the
  check logic never change (`COMMON.md` §4).
- In practice also: the lead-fixed Part C interface `ThmS/FD/Defs.lean` (`FDClass` :47, `Jsamp` :61, `BM` :65, `Ziv`
  :69, `Zi` :74, `msharp` :42) and the black box `PD.FDConclusion` (`ThmS/Integrate.lean:41`). Changing them is a route
  change (§6), not a shortening.
- The recorded Lean route differences stay as they are (they are not new deviations): `Lean/PAPER_DELTA_thm2.md` rows
  D-S1, D-S2, R1 (Lemma B.4 bypassed through Theorem 1's event $\mathcal E_0$), R2 (scale event of C.2 by exponential
  tails, not Chebyshev), R3 (no interlacing), R4 (Theorem 1's cutoff `mcut` at $t=0$), G-C1 (chi-square tail by one
  Chernoff bound, trace form), G-C2, K-C9, K-FD; and O2 §2.4 P3 (no design measurability), P4 (trace bound in place of
  the exact chi-square law).
- **Rule 0 of the Lean Dept** (`COMMON.md` §0): the Lean follows the handoff skeleton with the same lemmas in the same
  roles; any Lean-side need to deviate is a STOP and goes to the manager.
- **HQ's independent gate:** a fresh Fable verifier (not an author) checks the Theorem 2-short Lean before the freeze
  (HQ decision of 2026-12-08 on main, relayed by the T2 lead), in addition to the CP3 auditors of `COMMON.md` §3–§5.

## 2. New proof skeleton ↔ Lean

One row per item of the **short** paper proof, in its order. "Lean today" names the main declaration(s), file:line and
code lines; helpers and the full lists are in `check/LEAN_DECLS.md`. Actions: **KEEP AS IS**; **KEEP, CAN BE
SHORTENED** (the reason is a §4 item); **RESTATE**; **MERGE WITH …**; **DELETE**. "Paper-only change; Lean lemma may
stay" means the short paper inlines or merges, but the Lean lemma is correct as it stands and nothing forces a change.

| short paper item | what changed on paper | Lean today | action for the short Lean |
|---|---|---|---|
| preamble, organisation | roadmap shortened | — | nothing |
| A.1 slab integral | none | `lem_slab_lintegral` `Posterior/ClosedForm.lean:73` (70), `lem_IGint` `Posterior/Conjugacy.lean:24` (21) | KEEP AS IS (shared). Unused `lem_IGint_lintegral` :46, `marginal_lik_lintegral` `ClosedForm.lean:354`, `likG_nonneg` :189, `lintegral_exp_neg_sq` `GaussInt.lean:50`: §4 item 3 |
| A.2 closed form, + one line on the two descriptions of the prior | shape remark cut; prior identity moved here | `LX.post_model_eq` `Dist/LemmaX/P1.lean:48` (56); the prior identity has **no Lean counterpart** (Lean defines the prior by its weights, `Prior/ModelPrior.lean:20,26,38`) | KEEP AS IS |
| A.3 invariance | none | `postProb_affineY` `Scale/Basic.lean:181` (4), `iidLaw_affine` :336 (10) | KEEP; `Scale/Basic` loses its `Hellinger.Reduction` import (§4 item 4); unused `postProb_dH_affine` :253 (item 3) |
| A.4 (a)–(e) smoother and determinant | application paragraph folded in | `LinAlg/SpectralCore.lean` (`Qscore` :40, `Msmooth_le_scaled_proj` :358, `Msmooth_ge_proj_of_lambdaMin` :662, `Qscore_antitone_cols` :518), `LinAlg/SpectralDet.lean` (`Dfac_eq_prod` :392, `Dfac_le_pow_card` :433, `Dfac_ratio_le` :470, `Dfac_ratio_ge_lambdaMin` :499, `Dfac_ge_of_subset` :326) | KEEP, CAN BE SHORTENED: 12 unused declarations in `SpectralCore` (115 code) and 3 in `SpectralDet` (9): item 3. `Msmooth_eq_resolvent` :223 is the literal form of A.4(a); keep it if the Lean Dept wants (a) on record |
| A.5 (a)–(d), with $s_0+m^\sharp_n\le C_m\log n$ stated once in (d) | the cutoff bound stated once | (a) `wPrior_ratio_le` `Prior/Lemmas.lean:381`; (b) `qPrior_succ_mul` :70, `qPrior_le_pow` :103; (c) `lem_prior_e` :364; (d) `mcut` `Design/B2.lean:32` (route R4), `prior_tail_msharp` `ThmS/FD/SizeTail.lean:98` (51), and the bound once: `msharp_add_le` `ThmS/FD/Frame.lean:187` (55) | KEEP. Paper-only change: Lean already states the cutoff bound once (`msharp_add_le`, with the larger $C_m$ of R4). Unused `lem_prior_b` :170, `lem_prior_c` :193: item 3 |
| A.6 summaries (1)–(3) | applications folded in | `ThmS/Summaries.lean`: `postProb_model_sub_le` :90 (14), `hpm_mpm_of_half` :129 (24), `one_sub_pip_le` :155 (7), `outer_markov` :164 (8) | KEEP, CAN BE SHORTENED: the model-event lemmas are proved again in `FD/Frame` (item 13) |
| (A.7 moved to Step 8) | moved, see Step 8 | **no Lean counterpart** | nothing |
| B.1 (i)–(iv), **(iii) kept** | none (HQ: (iii) kept) | `Probability/SubExp.lean`: `tail_ge` :200, `tail_abs` :214, `lintegral_pow_le` :297, `one_le_of_subG_sq` :580, `B1_1_upper` :597, `B1_1_lower` :613; `B1a_one_le` `Design/B1.lean:207` (3) states $K\ge1$ | KEEP AS IS. **Do not delete `B1a_one_le`** although nothing uses it: it is the Lean form of the kept B.1(iii)/(iv) clause "$K\ge1$" (item 3 excludes it). The centred variants `B1_1_upper_centered` :629, `B1_1_lower_centered` :644 are unused in Lean (item 3; the paper keeps its centred estimates, Astra finding 2: this does not affect them) |
| B.2 sample variances ($\mathcal E_1$, $c_1=1/576$) | Chernoff calculation written once with both signed parameter rows | `B1a_col` `Design/B1.lean:134` (51), `B1a_prob` :188 (17) | KEEP AS IS (shared, Theorem 1's L-DES) |
| B.3 lower isometry ($\mathcal E_2$, $c_2=10^{-5}$, window 2, degenerate directions) | as B.2 | `E2_of_net` `Design/B2.lean:583` (39), `Qemp_lower_of_net` :530, `exists_netQ` :498, `LinAlg/Net.lean`, `Edes_prob_sample` `Design/LDes.lean:509` | KEEP AS IS (shared) |
| (B.4 inlined into B.5(ii)) | inlined | **no Lean counterpart**: Lean already bypasses B.4 (route R1, `BR_E` `Design/BR.lean:62`, $M_E=2\bar\kappa$) | nothing |
| B.5 (o) probability of $\mathcal A_n$ | none | `ldes_window` `Design/BR.lean:408` (89), `EdesPlus_prob_sample5` :277 (25), `exists_onset_design` `ThmD/Numeric.lean:77` (51) | KEEP AS IS (shared) |
| B.5 (i) support, cap | one size check for (iii) and (iv) | `B1b_*` `Design/B1.lean:241–266`, `card_le_qwin` `Design/BR.lean:352`, `PD.card_union_le_qwin` `ThmS/Design.lean:145` (28) | KEEP (paper-only change) |
| B.5 (ii) energy (E) | B.4 inlined here | `BR_E` `Design/BR.lean:62` (13) | KEEP AS IS |
| B.5 (iii) floor (F$_\lambda$), with identity (B.1) inside the proof as signed | none | `PD.gram_floor_one` `ThmS/Design.lean:29` (93), a verbatim copy of `gram_floor` `Design/B2.lean:334` (96) | MERGE WITH `gram_floor` (item 7): state the single-set form once in `Design/B2.lean`, derive the all-sets form from it |
| B.5 (iv) floor (F$_w$) | none | `gram_floor` `Design/B2.lean:334` via `ND_of_Edes` :792 | KEEP (becomes a wrapper, item 7) |
| B.5 (v) folded into (vi): $\theta^{*2}_j\ge b_j^2/2$, $c=C_\beta^2/16$, $J_n\subseteq J^{\rm samp}$, BM | (v) inlined into (vi) | `PD.design_step` `ThmS/Design.lean:191` (123) | KEEP, CAN BE SHORTENED: index and constant bookkeeping (items 14, 19); paper-only merge otherwise |
| B.5 (vii) design measurability | none | **no Lean counterpart** (not needed: P3) | nothing |
| Part C setting, classes $\mathcal X_n(p)$, $\mathcal X^{\rm BM}_n(p)$, two losses | wording shortened | `ThmS/FD/Defs.lean` (`FDClass` :47, `Jsamp` :61, `BM` :65, `Ziv` :69, `Zi` :74) | KEEP AS IS (lead-fixed interface) |
| **Theorem FD** | unchanged | `thmFD` `ThmS/FD/Main.lean:354` (17); `PD.FDConclusion` `ThmS/Integrate.lean:41` | KEEP AS IS |
| contrast coordinates; score ratio (C.1), also outside $\Omega$ | none | `ThmS/FD/Frame.lean` (definitions :46–126, `lr_eq` :293, `postProb_le_sum_lr` :322); `LX.ell_ratio_eq` `Dist/LemmaX/Moment.lean:460` | KEEP; `Frame` stops importing `Dist/LemmaX/Moment` (item 1). Unused `mem_Omega_iff` :176 (item 10) |
| C.1(a) chi-square tails | **proved on paper by citation** (Laurent and Massart 2000, *Ann. Statist.* 28, §4.1, p. 1325, (4.3), (4.4)) | `chi_upper` `ThmS/FD/Chi.lean:62` (18) from `laurentMassart_upper` `Probability/ChiSquare.lean:261` (9) | KEEP AS IS. **Lean keeps its own proof of the chi-square tails** (`Probability/ChiSquare.lean` proves the Laurent–Massart bound from the mgf); nothing is imported from the literature. Unused `lm_le_two_three` :30 (item 10) |
| C.1(b) truncated moment | none | `chi_trunc` `ThmS/FD/Chi.lean:83` (55) | KEEP AS IS |
| C.2 size tail in expectation, stated at $m^\sharp_n$, own scale event | stated at $m^\sharp_n$; density from the A.1/A.2 integral | `sizeTail_msharp` `ThmS/FD/SizeTail.lean:282` (66), `sizeTail_general` :154 (125), `den_sign` `ThmS/FD/SizeDen.lean:284`, `den_win` :172, `win_pt` :89, `SG_bad_le` `ThmS/FD/SizeScale.lean:82` (91) | KEEP, CAN BE SHORTENED: `prior_tail_gen` re-proves Theorem 1's `LX.prior_tail_le` (item 12); `TS.sy_sq_eq` re-derives `LX.sy_sq_eq` (item 18); the constant $c'_{\rm IG}$ (item 16, needs approval). The paper's "stated at $m^\sharp_n$" is paper-only: `sizeTail_general` may stay (it is a natural unit; inlining it saves nothing) |
| good event (G1)–(G4) | unchanged | `ThmS/FD/GoodDefs.lean:25–51` | KEEP AS IS |
| C.3 $P_e(\mathcal G_n^c)\le5/n$ | none | `good_bad_le` `ThmS/FD/Good.lean:21` (34), `g1_bad_le`…`g4_bad_le` (`GoodG12.lean:131,155`, `GoodG34.lean:26,114`) | KEEP, CAN BE SHORTENED: a fourth proof of $1\le\log n$ (item 11) |
| C.4 (a)–(d) | (c), (d) with constants in place of $\delta''_n,\rho_n$ | `onGood_a` `ThmS/FD/OnGood.lean:163`, `onGood_b` :196, `onGood_c` :231, `onGood_En` :288, `onGood_d` :313 | KEEP. Paper-only change; Lean may keep `delta2N`, `rhoN` (`Frame.lean:107,111`). CAN BE SHORTENED: private copies of `Super`'s helpers (item 11), `lambdaMin_sub` (item 15) |
| (C.5 inlined into C.6) | inlined as step (a) of C.6 | `superset_ratio` `ThmS/FD/Super.lean:288` (68) | Paper-only change; Lean lemma may stay |
| C.6 superset sums, with $2^j$ in place of $e^{j\epsilon_n}$ | $\Upsilon_n$, $q_n$ written with $2^j$; the $n_0$ condition $e^{2\epsilon_n}\le4$ is the signed one | (a) `superset_sum_le` `ThmS/FD/Super.lean:363` (36); (b) `ups_expect` `ThmS/FD/SuperExp.lean:157` (88), `qN_le_rN` :44; `ups` `Super.lean:28`, `qN` `Frame.lean:121`, `epsN` :118 (signed $e^{j\epsilon_n}$ form) | KEEP AS IS. Paper-only change: the Lean $q_n$ is the signed one, which is smaller than the short paper's, and the signed bound implies the short one. Add one `PAPER_DELTA` row ("Lean keeps $e^{j\epsilon_n}$"). Restating `ups`/`qN` with $2^j$ would touch 6 declarations for no saving |
| C.7(a) crude ratio | none | `under_ratio_crude` `ThmS/FD/Under.lean:183`, `under_ratio_crude'` :204 | KEEP AS IS |
| C.7(b) = signed C.7(b) + C.8(a), (b) + signal step (C.5), one lemma, signed order (fit, signal, noise, conclusion) | merged on paper | `under_ratio_good` `ThmS/FD/Under.lean:225` (81), `u_score` :73, `signal_lower` :311 (41), `under_ratio_signal` :355 (37), `signal_kappa` `ThmS/FD/Assembly.lean:26` (44) | Paper-only change; Lean lemmas may stay (they are the same estimates, finer split) |
| C.9 bound for a family of small models, applied as signed (each $\mathcal U_j$; all underfits under BM) | written once for a family | `under_mass_le` `ThmS/FD/UnderMass.lean:52` (93), `under_tail_expect` :173 (54) | KEEP AS IS: `under_mass_le` already takes a family $\mathcal U$ and any bound $\kappa$ |
| threshold $n_0$, listed once | one list; $\delta''_n$, $\epsilon_n$ lose their names | `NCond` `ThmS/FD/Frame.lean:132` (one list already), `ThmS/FD/Threshold.lean` (261), `exists_n0FD` `ThmS/FD/Main.lean:260` | KEEP, CAN BE SHORTENED: each `m_ev_*` re-runs the same "eventually $\le r$" computation (item 6). The names may stay |
| proof of Theorem FD (union over $j\in J^{\rm samp}$ as signed) | constant-origin remarks and recap cut | `Ziv_pointwise` `ThmS/FD/Assembly.lean:199` (41), `Zi_pointwise` :243 (51), `m_H_expect` `ThmS/FD/Main.lean:169` (87), `Ziv_expect` :267 (40), `Zi_expect` :309 (41) | KEEP, CAN BE SHORTENED: the two expectation proofs and the two pointwise splits are near-duplicates (item 9). Same mathematics, same union order |
| Step 1 unit noise | none | `ThmS/Reduce.lean` (`PD.selAssumptions_red` :81, `PD.outerExpLE_of_red` :172) | KEEP; 4 unused declarations (item 10) |
| Steps 2–3 (one step on paper) | merged | `PD.design_step` `ThmS/Design.lean:191`; `PD.lossIncl_le_Ziv` `ThmS/Integrate.lean:138`, `PD.lossExact_le_Zi` :158 | Paper-only change; Lean lemmas may stay |
| Step 4 integration, (D.1) | none | `PD.lintegral_le_good` `ThmS/Integrate.lean:173` (37), `PD.expectation_bound` :240 (117) | KEEP, CAN BE SHORTENED: index bookkeeping (item 14) |
| (M) one Markov statement for Steps 5, 6 and note 7 | written once | `outer_markov` `ThmS/Summaries.lean:164` (8), `PD.markov_real` `ThmS/Proof.lean:29` (7), `PD.exists_rate_index` :38 (8) | Paper-only change: Lean already has one outer-Markov lemma used by both steps |
| Step 5 (a), Step 6 (b) | cite (M) | inside `thm_th_select` `ThmS/Proof.lean:64` (111) | KEEP; `le_max` chains (item 14) |
| Step 7 Corollary 1 | none | `cor_fixed_effects` `ThmS/Proof.lean:189`, `cor_item1` `ThmS/Consts.lean:95` (43) | KEEP AS IS |
| Step 8: note 3 with Lemma A.7; note 5; note 7 = (M); note 8 | compressed; A.7 moved here | **no Lean counterpart** for notes 3, 5 and A.7 (not clauses of the signed Lean statement, CP1 S1); note 7 is how item 1 of `thm_th_select` is proved; note 8 is the quantifier order of `cor_fixed_effects` | nothing |

## 3. Paper lemmas removed or merged, and the Lean consequence of each

| paper change (short vs signed) | Lean consequence |
|---|---|
| Lemma A.7 moved into Step 8 (note 3) | none: no Lean counterpart |
| Lemma B.4 inlined into the proof of B.5(ii) | none: Lean never had it (route R1) |
| B.5(v) folded into (vi) | none: both are inside `PD.design_step` |
| A.5(d) carries the bound $s_0+m^\sharp_n\le C_m\log n$ once | none: `msharp_add_le` already states it once |
| C.1(a) proved by citation (Laurent–Massart) | none: Lean keeps its own proof (`laurentMassart_upper`, `chi_upper`) |
| C.5 inlined into C.6 | none: `superset_ratio` may stay |
| C.6 with $2^j$ in place of $e^{j\epsilon_n}$ | none required; one `PAPER_DELTA_thm2.md` row (Lean keeps the signed, finer form) |
| C.7(b), C.8(a), (b) and the signal step (C.5) become one lemma | none: `under_ratio_good`, `signal_lower`, `under_ratio_signal`, `signal_kappa` may stay |
| C.9 written once for a family | none: `under_mass_le` is already the family form |
| $n_0$ listed once; $\delta''_n,\rho_n,\upsilon_n,\epsilon_n$ lose their names | none: `NCond` is already one list; the Lean names may stay |
| C.4(c), (d) with constants in place of $\delta''_n$, $\rho_n$ | none |
| C.2 stated at $m^\sharp_n$; density from the A.1/A.2 integral | none |
| Steps 2–3 merged; one Markov statement (M) | none |
| roadmap, shape remark, three constant-origin remarks, recaps, by-product and tie-rule sentences cut | none |
| **Kept as signed (HQ, CP-A signature):** B.1(iii); identity (B.1) inside the proof of B.5; every numerical value ($c_1=1/576$, $c_2=10^{-5}$, the window 2 of B.3, the Chebyshev scale event of C.2); C.4(c), (d), C.5, C.7(b), C.8(b), C.9 not restated with explicit hypotheses (Cor 2G's request rejected) | none. The Lean C.2 scale event stays on route R2 (exponential tails, recorded); `B1a_one_le` stays (§2) |
| §A.1 selection branch deleted (CP-A §4.1; held by HQ) | none in Lean code. Doc comments name the label `thm:th-select` at `ThmS/Proof.lean:50`, `ThmS/Statement.lean:6` and a comment at `Lean/scripts/check.sh:21` (CP-A §4.1 redirect 6): rename to the main-text label when the files are next touched (the statement file is frozen: leave its comment unless the guard allows comment edits) |

## 4. Lean delta list (the shortening work), ranked by code lines saved

All savings are in code lines of the BRIEF metric (Thm 2 closure), re-measured by me against the source unless marked
"O2 estimate". "Shared" = the file is also in Theorem 1's closure: **needs the manager's coordination with Team T1**.
"Build" = only a build can confirm that nothing else breaks; such items are **UNVERIFIED**. Item numbers are mine; the
O2 id (`Theory_work/Dept/short/t2/audit/O2_lean.md` §2.3) is in brackets.

**Correction to O2 / CP-A §8.** O2's "≈ −3,600 code lines by import pruning" is the number of code lines in the Thm 2
closure that Thm 2 never uses. Pure import edits (moving a handful of declarations to small leaf files) remove only
whole files: four files, **≈ −2,180 code lines** (items 1, 2, 4, 5; verified on the import graph from
`lean_length.py --graph`, with name-level reference checks). The remaining ≈ 1,430 code lines sit inside shared files
that Thm 2 uses in part (`LemmaX/DenAux`, `SizeAux`, `Constants`, `P1`, `Probability/Gaussian`, …); removing them means
splitting Theorem 1's files (item 17). The total below is therefore ≈ 13.0k, not ≈ 11.5k, unless item 17 is done.

| # | item [O2 id] | location and change | code lines saved | risk | shared? | build needed |
|---|---|---|---:|---|---|---|
| 1 | Prune `Moment` [LN-4] | `ThmS/FD/Frame.lean:2` `import SmcBvs.Dist.LemmaX.Moment` (1,236 code, 1,369 lines). Thm 2 uses only `LX.ell_nonneg` (`Moment.lean:48`, 9) and `LX.ell_ratio_eq` (`:460`, 24), which use no other `Moment` declaration. Move both to a new leaf `Dist/LemmaX/Ell.lean` (imports `Dist.LemmaX.P1`); `Moment` imports the leaf; `Frame` imports the leaf instead of `Moment`. `Moment` is imported by nothing else in the Thm 2 closure | **−1,200** (−1,330 lines) | low; check `continuous_quad` (defined both in `Moment.lean:1188` and `Probability/Gaussian.lean:400`): the `FD` files must still resolve the one they use | shared (`Moment`; new leaf) | yes, UNVERIFIED |
| 2 | Drop `LemmaX/Noise` [LN-4] | 375 code, 428 lines, used 0 times by Thm 2. In the Thm 2 closure it is imported only by `Dist/LemmaX/CondLaw.lean:1` and `Dist/LemmaX/SizeAux.lean:2`, and neither file references any `Noise` declaration by name. After item 5 (which takes `CondLaw` out of the closure), delete the import at `SizeAux.lean:2` (adding any direct import `SizeAux` needs, e.g. `NoiseAux2`) | **−375** (−428 lines) | low (an instance or notation used implicitly would show only in a build) | shared | yes, UNVERIFIED |
| 3 | Dead declarations, shared files [LN-2] | 50 declarations in 19 shared files that no main reaches (O2 §2.1 table; I re-checked every name: the only references are the declaration itself or other dead ones). Keep the `@[simp]`/instance items (IMPL) and **keep `B1a_one_le`** (`Design/B1.lean:207`, the Lean form of the kept B.1(iii)). Optionally keep the ones that document a paper statement (`lem_prior_b`, `lem_prior_c`, `marginal_lik_lintegral`, `ldes_truth`, `lem_IGint_lintegral`, `lintegral_exp_quad`, `Msmooth_eq_resolvent`: ≈ 100 code) | **−280 to −380** (−4 are inside files dropped by items 1, 4) | low; Theorem 1 owners must agree | shared (19 files) | one build |
| 4 | Prune `Hellinger/Reduction` [LN-4] | 317 code, 397 lines, used 0 times by Thm 2; imported by `Dist/LemmaX/Defs.lean:2` and `Scale/Basic.lean:2`, which use only `fitCent` (`Reduction.lean:294`, 1), `phi_eq` (:27, 5), `phi_of_nonpos` (:35, 4). Move these three to `Hellinger/Basic.lean` (already imported by `Reduction`), delete the two imports; every Theorem 1 module that uses the rest of `Reduction` must then import it directly | **−307** (−385 lines) | low; Theorem 1's import graph changes | shared | yes, UNVERIFIED |
| 5 | Prune `LemmaX/CondLaw` [LN-4] | 295 code, 337 lines; Thm 2 needs only `LX.modelMass` (`CondLaw.lean:26`) and `LX.postNum_eq_sum` (:29) (6 code), through `P1.lean:1` and `P1Aux.lean:1`. Move the pair to a leaf (e.g. `Dist/LemmaX/ModelMass.lean`); `P1`, `P1Aux` and `CondLaw` import the leaf. Needed before item 2 | **−289** (−325 lines) | low | shared | yes, UNVERIFIED |
| 6 | Threshold bookkeeping [LN-13] | `ThmS/FD/Threshold.lean` (261): each `m_ev_*` (`delta` :68, `delta2` :94, `rho` :115, `sig` :137, `prior` :157, `q` :269, …) re-runs "$K(\log m)^k/(m-1)\le r$ eventually"; `m_eps_le` :173 (70). One helper "if $f\to0$ then eventually $f\le r$" plus `Tendsto` algebra. `NCond` fields unchanged | **−80 to −110** (O2 estimate) | medium (needs a prototype) | ThmS only | yes, UNVERIFIED |
| 7 | `gram_floor_one` = verbatim copy of `gram_floor` [LN-3] | `ThmS/Design.lean:29` (93) vs `Design/B2.lean:334` (96). Diff (checked): only the A5 hypothesis (one set $T$ instead of all $\lvert T\rvert\le q$), the binder order and two comments. State the single-set lemma once in `B2.lean`; `gram_floor` becomes a ≈ 4-line wrapper (its only call site is `B2.lean:775`); delete the copy | **−89** | none mathematically | shared (`B2`) | one build |
| 8 | Inline small single-use lemmas [LN-16] | 51 single-use `ThmS` lemmas of ≤ 10 code lines (O2 §2.2) → `have` | **−50 to −70** (O2 estimate) | low; readability | ThmS only | yes, UNVERIFIED |
| 9 | Merge the $Z^{\rm(iv)}$ / $Z^{\rm(i)}$ proofs [LN-6, LN-7] | `Ziv_expect` `ThmS/FD/Main.lean:267` (40) and `Zi_expect` :309 (41) differ only in the coefficients of `underTerm`/`ups`; `m_H_expect` :169 is already parametric. One lemma over any $Z$ with a pointwise bound, instantiated twice. Also `Ziv_pointwise` `ThmS/FD/Assembly.lean:199` (41) and `Zi_pointwise` :243 (51) repeat the same split $\{\lvert S\rvert>m^\sharp\}\cup\ldots$: one helper. Same mathematics, same union order | **−55** (O2 estimate) | low | ThmS only | yes, UNVERIFIED |
| 10 | Dead declarations, ThmS [LN-1] | `TS.half_log_le_log_p_sqrt` `ThmS/Consts.lean:55` (8; better reused, item 19), `TS.rN_antitone` :75 (4), `TS.lm_le_two_three` `ThmS/FD/Chi.lean:30` (7), `TS.mem_Omega_iff` `ThmS/FD/Frame.lean:176` (9), `TS.PD.red_nWindow` `ThmS/Reduce.lean:43` (2), `TS.PD.pip_scaleY` :130 (3), `TS.PD.mpm_scaleY` :134 (7), `TS.PD.prob_le_red` :163 (7). All confirmed: no reference outside their own declaration, comments, or another dead one | **−39** (−47 without item 19) | none | ThmS only | one build |
| 11 | Duplicated helpers [LN-5] | `ThmS/FD/OnGood.lean` private copies of `ThmS/FD/Super.lean`'s public helpers (checked line by line): `sq_nn` :26 = `fd_sq_nonneg` :38, `yc_add` :60 = `fd_yc_add` :46, `Qc_eq` :64 = `fd_Qc_eq` :50, `proj_mu` :70 = `fd_proj_mu` :66; `PT_PT_of_subset` :114 vs `colProj_mul_of_subset` `ThmS/FD/Chi.lean:178`. Three more proofs of $1\le\log n$: `one_le_log_of_three_le` `GoodG12.lean:29`, `fd_one_le_log` `Super.lean:40`, `m_one_le_log` `Threshold.lean:34`, besides shared `log_ge_one` `Design/LDes.lean:643`. `Super` imports `OnGood`, so keep one public copy in `OnGood` or in `Frame`; use `log_ge_one` | **−35 to −40** | none | ThmS only | one build |
| 12 | `prior_tail_gen` re-proves `LX.prior_tail_le` [LN-8] | `ThmS/FD/SizeTail.lean:57` (38) vs `Dist/LemmaX/SizeAux.lean:75` (44); weaken the hypothesis of `LX.prior_tail_le` from `Setting …` to the three facts its proof uses; Theorem 1's call `Dist/LemmaX/SizeTail.lean:158` passes them | **−35** (O2 estimate) | low | shared (`SizeAux`) | yes, UNVERIFIED |
| 13 | Model-event lemmas proved twice [LN-9] | `ThmS/Summaries.lean:48,68` vs `ThmS/FD/Frame.lean:357,374`, `ThmS/Integrate.lean:52`, `ThmS/FD/SizeTail.lean:44`: one set in `Summaries` | **−35** (O2 estimate) | medium: the `Frame` versions carry extra hypotheses | ThmS only | yes, UNVERIFIED |
| 14 | Index bookkeeping [LN-15, LN-17] | `thm_th_select` `ThmS/Proof.lean:64` (items 1, 4), `PD.expectation_bound` `ThmS/Integrate.lean:240`, `PD.design_step` `ThmS/Design.lean:191`: `le_max` chains → `simp only [max_le_iff]` once; `Finset.sup'` for the maxima | **−35 to −40** (O2 estimate) | low (the frozen header of `thm_th_select` is untouched: only its proof) | ThmS only | yes, UNVERIFIED |
| 15 | One general Rayleigh lemma [LN-10] | `lambdaMin_gram_mul_le` `ThmS/FD/SizeDen.lean:255` (22), `lambdaMin_sub` `ThmS/FD/OnGood.lean:96` (16), `rayleigh_supp` `Design/B2.lean:299` (18): one lemma in `LinAlg/LambdaMinEig.lean` | **−20** (O2 estimate) | low | shared + ThmS | yes, UNVERIFIED |
| 16 | $c'_{\rm IG}$ as an explicit bound [LN-14] | `ThmS/FD/SizeDen.lean:29–80` (`cIGw`, `igDens_contW`, `cIGw_isLeast`, `cIGw_le`, `cIGw_pos`): define the constant by its explicit lower bound instead of the minimum over $[1/2,2]$ | ~~−20~~ (declined; not counted) | the paper keeps the minimum (HQ: no numerical value changes), so this is a Lean-side change of an internal existence constant: **MANAGER: DECLINED (2026-12-08 night; HQ and the Lean Dept manager ruled the same): the Lean constant would differ from the paper's, and the owner wants the Lean to match the paper proof. NOT on the Lean Dept's to-do. Owner option only** | ThmS only | not to be done |
| 17 | **Optional, large:** split partly-used shared files [rest of LN-4] | move Theorem 1-only declarations out of shared files that Thm 2 uses in part (O2 §1.2 "reach" column: e.g. `Dist/LemmaX/DenAux` 206 code / 59 reached, `SizeAux` 209/47, `Constants` 313/189, `P1` 302/246, `Probability/Gaussian` 454/381, `LinAlg/SpectralCore` 494/312) into Theorem 1-only files | **up to −1,430** | restructures Theorem 1's modules; no proof change; saves nothing for Theorem 1 | shared (T1 decision) | yes, UNVERIFIED |
| 18 | `TS.sy_sq_eq` re-derives `LX.sy_sq_eq` [LN-11] | `ThmS/FD/SizeScale.lean:35` (20) vs `Dist/LemmaX/Contrast.lean:69` | **−6** | none | ThmS only | one build |
| 19 | Reuse `half_log_le_log_p_sqrt` [LN-12] | `PD.design_step` re-derives $\log(p\sqrt n)\ge\frac12\log n$ inline | **−6** | none | ThmS only | one build |
| 20 | Mathlib forms of elementary facts [LN-18] | `log_le_sqrt_self` `ThmS/Design.lean:131`, `log_three_le` `ThmS/FD/Chi.lean:49`, `quad_eq_dot_proj` :39 | 0 to −15 | no Mathlib name confirmed | ThmS only | yes, UNVERIFIED |

The numbers are labels used in §2 and §5; rows are in roughly decreasing order of saving, except the optional item 17.
Items 1, 2, 4 and 5 together: **−2,171 code lines, ≈ −2,470 lines**; four files leave the Thm 2 closure (75 → 71, plus 2–3 small leaf files).

**Totals (code lines of the BRIEF metric).**

| group | items | saving |
|---|---|---:|
| import pruning, whole files | 1, 2, 4, 5 | ≈ −2,170 |
| shared declarations | 3, 7, 12, 15 (shared part) | ≈ −410 to −510 |
| ThmS declarations | 6, 8, 9, 10, 11, 13, 14, 15 (ThmS part), 16, 18, 19, 20 | ≈ −370 to −450 |
| **total without item 17** | | **≈ −2,960 to −3,130** |
| item 17 (optional) | 17 | up to −1,430 |

**Expected Lean length (BRIEF §2 metric), Thm 2 + Cor 1:**

| | files | lines | code lines |
|---|---:|---:|---:|
| today (`lean-thm2-original`) | 75 | 20,122 | 16,104 |
| after items 1–16, 18–20 | ≈ 73–74 (71 + 2–3 leaves) | ≈ 16,500 | **≈ 12,970–13,150** (−19 %) |
| also after item 17 | more, smaller files | ≈ 14,800 | **≈ 11,600** (−28 %) |

Theorem 1's own length is unchanged by items 1, 2, 4, 5 (the files stay in its closure) and falls by items 3, 7, 12,
15. The measured result is `Lean/scripts/lean_length.py --compare lean-thm2-original` (`COMMON.md` §3).

## 5. Suggested order of work

Before step 1: the Lean Dept's CP1 (`COMMON.md` §3): `statement_guard.sh --text-only` passes, and the manager checks the
skeleton map, which for this task is `check/LEAN_DECLS.md` (unchanged skeleton). Each step below ends with the gate:
`statement_guard.sh` and `check.sh` (final mode) pass, and the commit message quotes the `lean_length.py` delta.

1. **ThmS only, mechanical (no shared file, lowest risk):** items 10, 11, 18, 19, then 14. Module builds of `ThmS` on
   the desktop or Owls; one full gate at the end.
2. **ThmS refactors:** items 9, 13, 8, then item 6 (threshold; prototype one `m_ev_*` first and stop if the
   helper does not cut it). Item 16 is declined by the manager and is not to be done (owner option).
3. **Shared files, through the manager with THM1_SHORT** (one branch edits, the other takes the same commit):
   items 5 → 2 (CondLaw leaf, then the `Noise` import), 1 (`Moment` leaf), 4 (`Hellinger/Reduction`), 7
   (`gram_floor`), 12, 15, then 3 (dead shared declarations). One commit per item, so that a failure points to one
   change. Each needs a full build, because it changes Theorem 1's import graph: run the full gate (all six mains).
4. **Optional:** item 17, only if Team T1 and the manager want it.
5. **Freeze** per `COMMON.md` §3 (CP3 auditors, HQ's fresh Fable verifier, tag `lean-thm2-short`, archive snapshot).

**Build constraints (as the Lean Dept knows them).**
- **NOTS**, `/scratch/fb31/smc_lean/`, only through the Lean Dept: Slurm, `commons` partition, no `$HOME` writes; every
  submission through `nots_submit.sh`; full check `nots_submit.sh short_check_job.sh t2short <sha>` (16 cores, 8 h
  limit; warm ≈ 1.5–2 h, cold 3.5–4.5 h). Cap: the campaign brief (`BRIEF.md` §3 rule 6) says **at most 2 jobs and
  32 cores in total across both teams**; the cap of record is the config block of `Lean/scripts/nots_submit.sh` on
  `origin/lean/thm2-short`, which now reads 4 jobs / 64 cores (owner/HQ 2026-12-08) with a drop-back to 2 / 32 if a
  BQTF submission is ever blocked. The manager settles which applies.
- **Owls**: only through `Lean/scripts/owls_build.sh`, once the Lean Dept says it is ready: CPUs 70–79 (10 cores),
  `MemoryMax=40G`, no swap, one build at a time (flock queue), start only with ≥ 30 GB available.
- **Desktop**: only through `Lean/scripts/desktop_build.sh` (CPUs 0–5, low priority, RAM guard); module targets and
  single files, a full `check` only when the manager allows it.

## 6. Owner options that would change Lean (not adopted; information only)

From `CP_A.md` §6 and `PRIORITY2_DOSSIER.md` §1.4, §3. HQ adopted none.

- **RC-1, size tail by the closed form and a Gamma lower bound** ($\Gamma(\nu)\ge e^{-1/2}\nu^{\nu-1/2}e^{-\nu}$, in place of
  the Laplace window and Taylor step). Touches `ThmS/FD/SizeDen.lean` (rewritten, est. 292 → 100–140 code),
  `sizeTail_general` in `ThmS/FD/SizeTail.lean`, and needs a new Gamma lower bound (none in the repo).
- **RC-2, good event without (G2)** (one event for $S_0$; optionally also without (G4)'s union bound, with the
  unrounded (G3) threshold). Touches `ThmS/FD/GoodDefs.lean` (`G2`), `GoodG12.lean` (`g2_bad_le`), `Good.lean`,
  `OnGood.lean` (`onGood_b`), `NCond`/`Threshold.lean` if $\delta_n$ changes, and `GoodG34.lean` (`g4_bad_le`) for the
  second form.
- **RC-5, one loss in Theorem FD.** Changes the lead-fixed `Ziv`/`Zi` (`ThmS/FD/Defs.lean:69,74`), `thmFD`,
  `PD.FDConclusion` (`ThmS/Integrate.lean:41`), `Assembly.lean` (`Ziv_pointwise`, `Zi_pointwise`), `Main.lean`
  (`Ziv_expect`, `Zi_expect`), `Integrate.lean` (`lossIncl_le_Ziv`, `lossExact_le_Zi`, `expectation_bound`).
- **ST-1, better constant $C_{\rm sel}=2\sqrt{c_0}$** (a statement change). Changes `Csel` (`ThmS/Statement.lean:45`,
  frozen: a new CP1 for both mains), `Jsamp`, `BM`, `Ziv` (`ThmS/FD/Defs.lean:61–69`), `PD.FDConclusion`,
  `ThmS/Integrate.lean:243` (`Cβ^2/4`), `PD.design_step`, `c0sel_lt_of_Csel_lt` (`ThmS/Consts.lean:32`).

## 7. Prototype branch

`lean/thm2-short` exists (origin at 854013f3). Its two commits after the brief (45fd601a, 854013f3) are the Lean
Dept's preparation: `statement_guard.sh`, `lean_length.py`, the build wrappers, `nots/short_check_job.sh`, a 2-line
`check.sh` change (`SMC_LEAN_CPUSET`, Owls only; `MAINS` and the checks unchanged) and `Lean/tasks/SHORT/`
(`COMMON.md`, `BASELINE.md`, `REUSE_MAP.md`, `INVENTORY.tsv`, task briefs). Its `Lean/SmcBvs/` is identical to
`lean-thm2-original`. **Team T2 made no Lean change and ran no build: there is no prototype and no `check.sh` output
from T2.**

## 8. Not verified (needs a build or a decision)

- Every saving in §4 is from reading. Items 1, 2, 4, 5 (import pruning) are checked on the import graph and by
  name-level references only: an instance, `@[simp]` lemma, notation or `open` that a file uses implicitly from a
  dropped import would show only in a build. Same for the Theorem 1 modules that must import `Hellinger/Reduction`
  directly after item 4.
- The O2 estimates (items 6, 8, 9, 12, 13, 14, 15, 16, 20) were not re-derived; their net savings need a
  prototype. Item 17 is an upper bound.
- Dead-code claims: no references by name in comment-stripped `Lean/SmcBvs/**`; implicit uses are excluded only for
  the IMPL items O2 marked.
- The A.5(b) and A.1 rows of §2 map files by declaration names and docstrings; I did not read those proofs.
- Total lines (not code lines) after the changes are approximate (±300).
- The NOTS cap (2/32 in the brief vs 4/64 in `nots_submit.sh`) is for the manager to confirm.
- This note follows the short-proof plan as relayed by the lead with HQ's CP-A changes; it was written before
  `THM2_SHORT.md` and `CORRESPONDENCE.md` were final. If those change an item of §2, §2 and §3 must be re-checked.

## LATER (outside T2's scope; not developed)

- Theorem 1 Lean: `TS.postProb_mono` (`ThmS/FD/Frame.lean:357`) and `D1.postProb_mono` (`Dist/Dist1/Numeric.lean`)
  share name and purpose (`REUSE_MAP.md` observation); ≈ 10 lines in a Theorem 1-only file.
- Theorem 1 Lean: dead declarations in Theorem 1-only files (outside the Thm 2 closure) were not audited.
- Cor 2G: `Dist/LemmaX/{Far,Good,SizeTail}` (Theorem 1 only) are re-derived "on $\mathcal E_t$" in Cor 2G's plan
  (`REUSE_MAP.md`); a shared Lean form would serve both; size not estimated.
