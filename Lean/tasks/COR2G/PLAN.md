# Corollary 2G Lean Module Plan & CP-B Crosswalk (`Lean/SmcBvs/Cor2G/`)

Synced to **C2G CP-B delivery** (`dept/theory-c2g-short` @ `05ec9c12`, `Theory_work/Dept/short/c2g/COR2G_SHORT.md`,
`LEAN_HANDOFF.md`, `W2_RULES.md`, and integrated appendix `dept/theory-a1-short` @ `beae3dc1`).
Branch: `lean/cor2g`. Signed CP1 statement baseline: `33887b1f` (see `Lean/CP1_cor2g.md`).

## 1. Existing Thm 1 / Thm 2 / Cor 1 Lean pieces consumed by Corollary 2G

| Existing Lean module | Consumed items | Role in Cor 2G |
|---|---|---|
| `SmcBvs.Model.Data` | `Data`, `xcol`, `yraw`, `retained`, `pret`, `Exceptional`, `Xstd`, `ystd`, `xbar`, `ybar`, `dcol`, `sy` | Raw data, standardisation, failure convention |
| `SmcBvs.Model.Truth` | `TruthSeq`, `S0`, `mean`, `var`, `sd`, `zeta`, `wz`, `corr`, `beff`, `trueMean`, `iidLaw` | Candidate target `(α_𝒞, β^𝒞, σ_𝒞)`, standardised effects `b^𝒞_j`, Gaussian reference `G_n = tr.iidLaw n` |
| `SmcBvs.Prior.ModelPrior`, `Prior.Lemmas` | `wPrior`, `capK`, `varpi`, `Omega`, `modelPrior`, `lem_prior_a_sum`, `lem_prior_e` | Deterministic prior inequalities (D3) |
| `SmcBvs.Posterior.Basic`, `ClosedForm`, `Conjugacy`, `GaussInt` | `postNum`, `postProb`, `betaOrig`, `sigma2Orig`, `fittedMean`, `post_model_eq`, `margLik`, `lem_IGint_lintegral`, `lintegral_exp_neg_quad_shift` | Definition of `Π` and `Π^w`; closed form in contrast coordinates (§0.2); conditional draw laws (D9) |
| `SmcBvs.Hellinger.Basic`, `Hellinger.Reduction` | `dH`, `epsN`, `dH_sq_le`, `H_id` | Hellinger distance `d_H(f, f₀)` and window inequality (D8) |
| `SmcBvs.Scale.Basic` | `TruthSeq.affine`, `scaleY`, `affineY`, `postProb_affineY`, `dH_affine`, `S0_affine`, `exceptional_affineY` | Unit-variance reduction §0.1 (`CapPosterior.candidateProjection_red`) |
| `SmcBvs.Assumptions.Basic`, `ThmD.Companion` | `GaussianLinearModel`, `Sparsity`, `Dimension`, `SubGaussian`, `NoNearCollinearity`, `BoundedSNR`, `corrMat` | Candidate assumptions A3–A6, A10; reference `G_n` hypotheses |
| `SmcBvs.LinAlg.LambdaMin`, `Spectral`, `SpectralCore`, `SpectralDet`, `Net` | `lambdaMin`, `Msmooth`, `Dfac`, `Qscore`, `colProj`, spectral/determinant bounds | Deterministic facts (D1), (D2), (D4), (D5), (D6), (D10), (D11) |
| `SmcBvs.Probability.Gaussian`, `ChiSquare`, `SubExp` | `stdGaussPi`, `stdGaussPi_map_orth`, `stdGaussPi_map_mulVec_of_mul_transpose`, `chiSqMgf_dotProduct_self` | Conditional draw laws (D9); multivariate Gaussian representations and orthogonal invariance in Part II |
| `SmcBvs.ThmD.Proof` | `thm_th_dist_density` | Part II(i) reference theorem (`IsThm1DistConst` inhabited directly) |
| `SmcBvs.ThmS.Statement`, `ThmS.Proof`, `ThmS.Summaries` | `j0sel`, `Csel`, `rN`, `nWindow`, `SmallSetFloor`, `BetaMinAt`, `Jsel`, `postModel`, `pip`, `mpm`, `IsHPM`, `thm_th_select`, `one_sub_pip_le`, `hpm_mpm_of_half` | Part II(ii) reference theorem; deterministic summaries (D7) extended to `Π^w` |

## 2. Complete Module Tree under `Lean/SmcBvs/Cor2G/` (24 files, 0 `sorry`)

| Layer | Module | Role |
|---|---|---|
| Statement | `Cor2G/Statement.lean` | Byte-identical CP1 (`33887b1f` lines 1–223) definitions: `covMat`, `candRes`, `stdRes`, `CandidateProjection`, `postProbCap`, `postModelCap`, `pipCap`, `mpmCap`, `IsHPMCap`, `thetaKappa`, `rNKappa`, `j0kappa`, `SubGaussianResidual`, `BoundedScoreVar`, `SmallSetFloorKappa`, `IsThm1DistConst`, `FamilyFG0`, `FamilyFGH`, `IsFJResidualLaw`, `FamilyFJ`. Zero `variable` blocks or hidden instances. |
| 0 | `Cor2G/Part1/Defs.lean` | §2.1 & §3.1 constants, CP-B `p1_delta` (`log(9 n^A)`), whitened blocks, `EventE3`, `scoreSum`. |
| 0 | `Cor2G/Part2/Defs.lean` | `rowAug`, `gramHn`, `TransferIneqK`, `fgWVec`, `fgWWMat`, internal family `FamilyFG`. |
| 1 | `Cor2G/Part1/Thresholds.lean` | Constant positivity/relations (§2.1, §3.1), `deltaE3_le_p1_delta`, `tendsto_p1_delta_zero`, `eventually_q_ge_s`, asymptotic `n₀` bounds. |
| 1 | `Cor2G/DetFacts.lean` | `covMat_posDef`, `corrMat_posDef`, `blp_unique`, (D1) upper/lower, (D2), (D3) `sum_wPrior_subsets_eq_one` & ratio, (D5) two halves, (D10), (D11). |
| 1 | `Cor2G/CapPosterior.lean` | `postProbCap` / `postModelCap` closed form & properties, (D7) for `Π^w` (`cor2g_part1_pip_det`, `hpmCap_mpmCap_of_half`), §0.1 unit-variance reduction (`trRed`, `candidateProjection_red`, `postProbCap_affineY`). |
| 1 | `Cor2G/GenericProb.lean` | Lemma B (`subg_sq_mgf`, `subg_sq_mean_tail`, `subg_mean_tail`), spherical ε-nets (`exists_sphere_net`, `sym_quad_le_of_quarter_net`, `vec_norm_le_of_half_net`), Hoeffding (`hoeffding_mgf`, `hoeffding_iid_tail`, via Mathlib `HasSubgaussianMGF` per `LEAN_HANDOFF.md` §4.4), in-house Gamma bounds `(A4.2)` (`gamma_bounds`), Householder reflection (`householderMat*`). |
| 1 | `Cor2G/RefAndTransfer.lean` | Lemma 4.1 (`toRefGL`, `toRefSel`, `exists_isThm1DistConst`), `gramHn` & Lemma 4.2 (`Psi1/2/3`, measurability via Tonelli), Proposition 4.3 (`transfer_part2_dist`, `transfer_part2_select` with CP-B failure-set union). |
| 1 | `Cor2G/Part2/ChiSquareDensity.lean` | Explicit Lebesgue density `chiSqPdf` of `χ²_d` (`stdGaussPi_map_sqNorm_eq_withDensity` via MGF analytic continuation + `Measure.ext_of_charFun`), orthogonal Gaussian projections, independent block disintegration (`lintegral_stdGaussPi_pair_sqNorm`), ratio helpers. |
| 1 | `Cor2G/Part2/FGReductions.lean` | Prop 5.1(b)–(c): Schur-complement Gaussian law (`schur_law`), `fg0_implies_fg`, `fgh_implies_fg` (`kH`-free constants). |
| 1 | `Cor2G/Part2/FamilyFG.lean` | Prop 5.1(a) analytic core: `(A4.3)` `chiSq_sup_le`, `lemDens_const_le`, Step 3 `lemLow_core`/`lemLow` (general `k`), `(A4.1)` `comparison_A41`, Step 5 `step5_clip`, `prop_family_fg_implies_K_of_steps`. |
| 1 | `Cor2G/Part2/FamilyFJ.lean` | Prop 5.1(d) analytic & Fourier core: Step 1 Jacobian + `(A4.1)`, Steps 2a–2e in-house Fourier bound (polar 3-term density, `I₆`, `ρ_δ < 1`, origin Taylor bound, Gaussian-smoothed inversion), Step 4 Hoeffding tail, Step 5 clip optimisation (`prop_family_fj_implies_K`). |
| 1 | `Cor2G/Part1/Tools.lean` | Whitened/conditional/stacked blocks, Lemma E3 (`lemE3_prob`, `lemE3_i`, `lemE3_ii` with Astra CP-B `s₀ ≤ q` hypothesis, `lemE3_ii_consequences`), Lemma SC (`lemSC_cumulant` (a), `lemSC_trunc_mgf` (c), `lemSC_tail` (b)), Lemma PR (`pr_core`, `lemPR`, `lemPR_full`). |
| 1 | `Cor2G/Part1/Dist.lean` | Core Part I(i) §§2.1–2.8: `exists_nI` (with CP-B `p1_delta`), Lemma 2.1 (`lem2_1`), split Lemma 2.2 (`lem2_2_tier1`, `lem2_2`), §2.4 fractional moment (`step12`–`step5`), §2.5 far models (`far`), §2.6 good models (`good_slice`, in-house Gamma/χ² tails), §2.7–2.8 (`propXw`, `window`, `cor2g_part1_dist_reduced`). |
| 1 | `Cor2G/Part1/Select.lean` | Core Part I(ii) §§3.1–3.5: `Ksel`, `NII` (`ev_NII`, CP-B simplified thresholds), Lemma 3.1 (`lem3_1_prob`, `Flam` via `ℰ₂(q)`, `eq3_1`, `S2c`–`S6`), §3.3 (`lem3_2`, `lem3_3a/b/c`; `cor3.4` removed), §3.4 (`U2`, `U3`, `lem3_5`, `lem3_5_tail`; `U1` removed), §3.5 (`cor2g_part1_select_reduced`). |
| 2 | `Cor2G/Part1/Bridge.lean` | Discharges Wave-1 hypotheses (`lemBHyp_holds`, `sphereNetHyp_holds`, `corrPosDefHyp_of_cp`), unit-variance transfer + (D7) (`cor2g_part1_dist_impl_of_inst`, `cor2g_part1_select_impl_of_inst`). |
| 2 | `Cor2G/Part2/FGKernelStep.lean` | Discharges `GammaA42` (`gammaA42_holds`), `lemLow_holds`, `lemLowK0_holds`, `fjKernelLemma_holds` (Householder reflection at `k = 0`), unconditional **`prop_family_fj_implies_K_uncond`**. |
| 3 | `Cor2G/Part1/DistInst.lean` | Concrete `mkRed` reduced-problem construction on `Data n p` discharging all non-posterior fields of `P1DistInputs` (`E3prob`, `Bb`/`Bc`, `SCb`/`SCc`, `DesFacts`, `(D1)`–`(D4)`, `D10`, `PRT`/`PRJ`). |
| 3 | `Cor2G/Part1/SelInst.lean` | Concrete posterior, smoother, and `SmallSetFloorKappa` fields of `P1SelAt` (`post_le_of`, `D1Q_of`, `D5_of`, `D11_of`, `floor_of`). |
| 3 | `Cor2G/Part2/FGStepRep.lean` | Householder QR rotation `rotM`, Markov kernel `fgKer`, noncentral χ² density bound `pW_dens`, Gaussian reference `refLaw_eq`, Hoeffding + sub-Gaussian `tail_bound`, discharging `FGStepRep` → unconditional **`prop_family_fg_implies_K`**. |
| 4 | `Cor2G/Part1/PostResid.lean` | Draw-space sigma measure `postF`, exact Gamma/χ² MGFs (`Gup`, `Glo`, `chiM`), window inequality `(D8)` (`dH_sq_le_window`, `key_ineq`), discharging `P1DistPostResidual` → unconditional **`cor2g_part1_dist_uncond`**. |
| 4 | `Cor2G/Part1/SelResid.lean` | Concrete good event `Ecal` (`good_compl_le`, `tier1_part`), `gramE2_of`, `D6_of`, `D10_of`, `SCbG_of`, discharging `P1SelResidInstantiation` → unconditional **`cor2g_part1_select_uncond`**. |
| 4 | `Cor2G/Part2/Bridge.lean` | Assembles `RefAndTransfer` + `FGReductions` + `FGStepRep` + `FGKernelStep` → all 6 unconditional Part II mains (`cor2g_part2_{dist,select}_{fg0,fgh,fj}_uncond`). |
| Final | `Cor2G/Proof.lean` | The 8 signed CP1 (`33887b1f`) main theorem declarations (headers byte-identical to CP1, zero `variable` blocks or hidden instances), each proved in 1 line from `Part1/PostResid`, `Part1/SelResid`, and `Part2/Bridge`. Imported in `SmcBvs.lean`. |

## 3. Skeleton ↔ C2G CP-B (`05ec9c12`, `COR2G_SHORT.md`) Proof-Step Crosswalk

| C2G CP-B unit & items (`COR2G_SHORT.md` §1, §3) | Lean module(s) | Key Lean declarations |
|---|---|---|
| `c2g_s0.tex` §0.1 Unit-variance reduction (`lem:B-scale`, `(P0)`) | `Cor2G/CapPosterior.lean`, `Part1/Bridge.lean` | `postProbCap_affineY`, `candidateProjection_red`, `trRed` |
| `c2g_s0.tex` §0.2 Contrast coords, `Π^w`, (0.1)–(0.2) | `Cor2G/CapPosterior.lean`, `Part1/SelInst.lean` | `postModelCap_le_ratio`, `postProbCap_eq_div`, `post_le_of` |
| `c2g_s0.tex` §0.4 Deterministic facts (D1)–(D7), (D10)–(D11), (D5) two halves | `Cor2G/DetFacts.lean`, `CapPosterior.lean` | `D1_upper`/`D1_lower`, `D2_*`, `sum_wPrior_subsets_eq_one`, `D5_lower`/`D5_upper`, `cor2g_part1_pip_det`, `hpmCap_mpmCap_of_half`, `D10`, `D11` |
| `c2g_s1.tex` §1.1 Lemma B (`A4:lemB`) & spherical nets | `Cor2G/GenericProb.lean` | `subg_sq_mgf`, `subg_sq_mean_tail`, `subg_mean_tail`, `exists_sphere_net`, `sym_quad_le_of_quarter_net`, `vec_norm_le_of_half_net` |
| `c2g_s1.tex` §1.2–§1.4 Lemmas E3 (with `s₀ ≤ q`), SC(a)–(c), PR | `Cor2G/Part1/Tools.lean` | `lemE3_prob`, `lemE3_ii`, `lemE3_ii_consequences`, `lemSC_cumulant`, `lemSC_trunc_mgf`, `lemSC_tail`, `lemPR`, `lemPR_full` |
| `c2g_s2.tex` §2.1–§2.8 Core I(i) (`p1_delta` with `log(9n^A)`, split Lem 2.2, §2.4–2.6, (D9), `propXw`, (D8) window) | `Cor2G/Part1/{Defs,Thresholds,Dist,DistInst,PostResid}.lean` | `p1_delta`, `exists_nI`, `lem2_1`, `lem2_2_tier1`, `lem2_2`, `step12`–`step5`, `far`, `good_slice`, `propXw`, `window`, `dH_sq_le_window`, `cor2g_part1_dist_uncond` |
| `c2g_s3.tex` §3.1–§3.5 Core I(ii) (`NII`, Lem 3.1 with `(F_λ)` via `ℰ₂(q)` and eq. (3.1), Lem 3.2/3.3, (U2)/(U3)/Lem 3.5; `cor3.4` & `U1` removed) | `Cor2G/Part1/{Select,SelInst,SelResid}.lean` | `ev_NII`, `lem3_1_prob`, `Flam`, `eq3_1`, `lem3_2`, `lem3_3a/b/c`, `U2`, `U3`, `lem3_5`, `cor2g_part1_select_uncond` |
| `c2g_p2a.tex` §4 Transfer (`A4:lemRef`, `A4:lemMeas`, `A4:K`, `A4:propTransfer` with failure-set union) | `Cor2G/RefAndTransfer.lean`, `Part2/Defs.lean` | `toRefGL`, `toRefSel`, `gramHn`, `Psi1/2/3`, `TransferIneqK`, `transfer_part2_dist`, `transfer_part2_select` |
| `c2g_p2a.tex` §5.1–§5.5 Prop 5.1(a) `(FG) ⇒ (K)` (in-house Gamma `(A4.2)`, Hoeffding `A4:lemHoef` via Mathlib `HasSubgaussianMGF` per `LEAN_HANDOFF.md` §4.4, `lemKernel/Dens/Low/Tail`, clip opt) | `Cor2G/GenericProb.lean`, `Part2/{ChiSquareDensity,FamilyFG,FGKernelStep,FGStepRep}.lean` | `gamma_bounds`, `hoeffding_*`, `chiSqPdf`, `lemLow`, `step5_clip`, `fgStepRep_of_familyFG`, `prop_family_fg_implies_K` |
| `c2g_p2b.tex` §5.6 Prop 5.1(b)–(c) `(FG-0), (FG-H) ⇒ (FG)` | `Cor2G/Part2/FGReductions.lean` | `schur_law`, `fg0_implies_fg`, `fgh_implies_fg` |
| `c2g_p2b.tex` §5.7 Prop 5.1(d) `(FJ) ⇒ (K)` (Householder + in-house Fourier Steps 2a–2e + `lemLow` at `k=0`) | `Cor2G/Part2/{FamilyFJ,FGKernelStep}.lean` | `TV_densLe`, `fjKernelLemma_holds`, `lemLowK0_holds`, `prop_family_fj_implies_K_uncond` |
| Final 8 mains (`SmcBvs.cor2g_*`) | `Cor2G/{Statement,Part2/Bridge,Proof}.lean` | All 8 `SmcBvs.cor2g_*` mains (byte-identical to signed CP1 `33887b1f`) |

*Out of Lean scope (per brief & `COR2G_SHORT.md` §1): `c2g_rem.tex` (part 2 l.429–731: remark proofs, $t_3$, (L1)/(L2) sign-design counterexample).*
