# THM2_REUSE: what Theorem 1's Lean library already gives for Theorem 2 (`Theory_work/Dept/t2/THM2.md` §4)

Read-only survey (branch `lean/thm2`, Thm 1 merged). Paths are relative to `Lean/SmcBvs/`. `file:line` is the
declaration line (checked against the statements, not just names). Coverage: FULL = a Lean declaration states what the
human lemma says (constants checked); PARTIAL = close variant or ingredients exist; NONE = to build. "Est." = new
Lean lines to write (proof + statement), my estimate.

**Frame choice that removes work.** Thm 1's chain works at a *raw* fixed design `X : Fin n → Fin p → ℝ` and `β`
(original units, after L-SCALE: `α = 0`, `σ = 1`), with data `noiseData X β ε` (`Dist/LemmaX/Defs.lean:23`),
design quantities `Xmat (DX X)` (`Design/B2.lean:261`, `Design/LDes.lean:260`), `muVec (DX X) β = C Xʳβ`,
`thetaVec (DX X) β = D_x β` (`Design/B1.lean:272,276`). THM2's `(X, θ*, μ)` of Part C ARE these objects, so state
Theorem FD directly in this frame. Then A.3(ii), B.5(i)/(vii) conversions and Part D Step 3 become definitional
(`noiseData X β ε` is the data), exactly as `dist1_good` does (`Dist/Dist1.lean:46`).

## 1. Coverage table

### Part A (algebra of the posterior)

| THM2 item | Existing Lean | Cov. | Gap / est. |
|---|---|---|---|
| A.1 slab integral + min form | `lem_slab_lintegral` Posterior/ClosedForm.lean:73 (A, Y generic; `Qscore`, `Dfac`), `slab_lik_lintegral` :196, min form `Qscore_eq_J_at_min` LinAlg/SpectralCore.lean:173, `Qscore_le_J` :182 | FULL | 0 |
| A.2 closed form of Π(S∣D) | `post_model_eq` Dist/LemmaX/P1.lean:48 (`postProb D (fun S _ _ => 𝒜 S) = Σ_{Ω∩𝒜} ell / Σ_Ω ell`; needs `3 ≤ n`, `0 < sy D`); `ell` :28 uses normalised ϖ (W_K cancels in every ratio, so ℓ₀ ratios agree); `joint_lintegral` ClosedForm:404, `postNum_univ_eq` :415; ratio form `ell_ratio_eq` Dist/LemmaX/Moment.lean:460 | FULL | 0–10 (restate ℓ₀ ratio) |
| A.3(i) invariance of y ↦ (y−a)/σ | `postProb_affineY` Scale/Basic.lean:181, `ystd_affineY` :137, `exceptional_affineY` :151, `iidLaw_affine` :336, `TruthSeq.affine` :217, `S0_affine` :275, `beff_affine` :281 | FULL | 0 |
| A.3(ii) invariance in X | not needed in Lean frame (see above); the posterior is stated on raw `Data`, sees `Xstd`, `ystd` only | NOT NEEDED | 0 |
| A.4(a) M = h(AAᵀ), Q = Yᵀ(I−M)Y | `Msmooth_eq_resolvent` LinAlg/SpectralCore.lean:223, `Qscore_eq_dot` :154 | FULL | 0 |
| A.4(b) 0 ⪯ M ⪯ n/(n+1)·P_A | `Msmooth_posSemidef` :354, `Msmooth_le_scaled_proj` :358 | FULL | 0 |
| A.4(c) M ⪰ n/(n+1)(1−1/((n+1)g))P_A | `Msmooth_ge_proj_of_lambdaMin` :662 (hyp. `g ≤ lambdaMin (AᵀA)`, `[Nonempty κ]`), `_of_gram` :604; complement `one_sub_Msmooth_le_of_lambdaMin` :668 | FULL | 0 |
| A.4(d) column monotonicity | `Msmooth_mono_cols` :524, `Qscore_antitone_cols` :518 | FULL | 0 |
| A.4(e) D = ∏ f(λᵢ), bounds, D'/D | `Dfac_eq_prod` LinAlg/SpectralDet.lean:392, `one_le_Dfac` :428, `Dfac_le_pow_card` :433, `Dfac_ratio_le` :470 (≤ (n+1)^{j}), `Dfac_ratio_ge_lambdaMin` :499 (≥ ((n+1)/(1+1/g))^{j}); proved by rank-one updates, NO interlacing | FULL | 0 |
| A.5(a) w(k)/w(k') ≤ (2p)^{k'−k} | one step `wPrior_ratio_le` Prior/Lemmas.lean:381; closed ratio `wPrior_succ_mul` :50 | PARTIAL | iterate: ~20 |
| A.5(b) q_{k+1}/q_k ≤ ½ (k ≥ 1) | `qPrior_succ_mul` :70 (identity), `qPrior_le_pow` :103 (q_k ≤ 2^{−k}, different normalisation) | PARTIAL | ~25 |
| A.5(c) C(p−s₀,j)w(s₀+j)/w(s₀) ≤ 2(j+1)^{s₀}2^{−j} | `lem_prior_e` :364 (both inequalities) | FULL | 0 |
| A.5(d) cutoff m♯ and R_m ≤ n^{−(s₀+2)/2} | **Reuse `mcut`**: `m♯ := mcut n p s₀ (capK n p) 0` (Design/B2.lean:32, t = 0 is exactly `s₀+⌈(s₀log2p+(s₀+2)/2 log(n+1))/log2⌉` clipped at K). Tail: `prior_tail_le` Dist/LemmaX/SizeAux.lean:75 (`ϖ(|S|>m) ≤ ϖ(S₀)·2(2p)^{s₀}2^{−m}`; hyp. is `Setting` but proof uses only non-constant columns and S₀∈Ω) → R_{m♯} ≤ 2^{1−s₀}(n+1)^{−(s₀+2)/2} ≤ n^{−(s₀+2)/2}. Window: `window_min_le` B2:140 | PARTIAL | generalise `prior_tail_le` ~25; arithmetic ~40 |
| A.6(1)–(3) PIP/MPM/HPM, `|π(B)−1{S₀∈B}| ≤ δ` | none (no PIP/HPM/MPM defs). Only `post_model_eq` P1:48 turns `postProb` of a model event into Σℓ/Σℓ | NONE | defs + pmf lemma ~120 |
| A.7 rate lower bound 1/(1+√(n+1)) | ingredients: `ell_ratio_eq` Moment:460, `wPrior_succ_mul` Prior:50, `Dfac_ratio_le` SpectralDet:470, `Qscore_antitone_cols` SpectralCore:518, `post_model_eq` | PARTIAL | ~90 (optional: only for note 3) |

### Part B (design event)

| THM2 item | Existing Lean | Cov. | Gap / est. |
|---|---|---|---|
| B.1(i) tail 2e^{−t²/2κ²} | `SubG.tail_abs` Probability/SubExp.lean:214 (`SubG` def :70) | FULL | 0 |
| B.1(ii),(iii) even moments, EY² ≤ κ² | `SubG.lintegral_pow_le` :297, `SubG.lintegral_sq_le` :313 | FULL | 0 |
| B.1(iv) K ≥ 1, mgf of Z²−1 (16λ²K⁴ / 8μ²K⁴) | `one_le_of_subG_sq` :580, `B1_1_upper` :597, `B1_1_lower` :613 (+`_centered` :629,:644); this IS Thm 1's "B1.1" | FULL | 0 |
| B.2 sample variances, P(E₁ᶜ) ≤ 4p e^{−c₁n/L⁴}, c₁ = 1/576 | `B1a_col` Design/B1.lean:134, `B1a_prob` :188, `E1x` :94, `E1D` :213, `E1` B2:273; no-constant-column: `B1b_retained` :241, `B1b_pret` :249, `B1b_support` :259, `B1b_Dn` :266 | FULL | 0 |
| B.3 lower isometry on q-sparse directions, c₂ = 10⁻⁵ | `E2` B2:279, `Edes` B2:285, deterministic net core `E2_of_net` B2:583 (via `LinAlg/Net.lean:82,131,186,246`), probability `Edes_prob_sample` LDes:509, `Edes_prob_sample5` :542 (≤ 5p e^{−c₂n/K⁴}), `hbd_prob` :430, `tail_dir` :289, entropy `window_entropy_le` B2:709 (this is THM2's `q'log(ep/q') ≤ c₂n/L⁴`), `nB` B2:693 / `nB_spec` :696; `null_ae` :213 (measure-zero part) | FULL | 0. Instantiate `q = qwin n p s A 1` |
| B.4 Σ b_j² ≤ κ̄/φ² | not as stated. Lean avoids it: event E₀ and `BR_E` Design/BR.lean:62 give `‖μ‖² ≤ n(2κ̄)σ²` with probability cost `E0_prob_sample` BR:176 (≤ e^{−n/(576K⁴)}); `variance_signal` BR:152 (`Var(xᵀβ)=wᵀΓw`) | PARTIAL (replaceable) | Recommended: use `EdesPlus` (BR:314) and drop B.4, taking M_E = 2κ̄ (better than 2s²κ̄/φ²). Else ~40 |
| B.5(o) P(𝒜_nᶜ) ≤ 5p e^{−c₂n/L⁴} | `EdesPlus_prob_sample5` BR:277 (𝓔_des ∩ 𝓔₀), `EdesPlus_prob_data` BR:318 (data law, outer measure), `ldes_window` BR:408 (per-n, hyps at `c = C_q·M+1`; M=1 gives THM2's `q_n`, same `Cq` as THM2's C_q = 2(s(A+2)+4)/log 2: `Cq` B2:25) | FULL | 0 |
| B.5(i) p_ret = p ≥ 2, supp θ* = S₀, s₀ ≤ K | `DesConclusions` (i) BR:379 (`B1b_*`), `card_le_qwin` BR:352 (s₀ ≤ q_n); s₀ ≤ ⌊n/2⌋ from n ≥ 2s (omega) | PARTIAL | ~15 |
| B.5(ii) (E) ‖μ‖² ≤ nM_E | `BR_E` BR:62; in `DesConclusions` BR:388 (M_E = 2κ̄) | FULL (other constant) | 0 |
| B.5(iii) (F_λ) λ_min(G_{S₀∪J}) ≥ (n−1)φ₀², \|J\| ≤ j₀ | `gram_floor` B2:334 gives `cψ/4 ≤ λ_min(G_T)` for all T up to q from A5 `cψ/n ≤ λ_min(Γ_T)`. Taking `cψ := nφ²` gives `nφ²/4 ≥ (n−1)φ₀²` BUT its hyp. A5 is ∀T, while A7′(a) is only for T = S₀∪J | PARTIAL | single-T copy of `gram_floor` (proof body unchanged) ~25; arithmetic `\|S₀∪J\| ≤ q_n` (THM2 B.5 (iii)) ~40 (pattern `window_arith` B2:45, `qwin_le_log` LDes:651) |
| B.5(iv) (F_w) λ_min(G_{S₀∪J}) ≥ g₀=cψ/8, \|J\| ≤ m♯ | `FW_of_Edes` B2:768 (`FW (Xmat D) q (cψ/8)`), `FW` B2:169; sizes: `window_min_le` B2:140 (`min (mcut …+s₀) p ≤ qwin`) with t = 0 ≤ M log n; also in `DesConclusions` (iii) BR:384 | FULL | glue ~15 |
| B.5(v) θ*ⱼ² ≥ bⱼ²/2 | `E1` B2:273 (½σ² ≤ dcol² ≤ 2σ²); `thetaVec` B1:276; `B1b_theta_ne_zero_iff` B1:253 | PARTIAL | ~20 |
| B.5(vi) C_β > C_sel ⇒ c > c₀ ≥ L_*; J_n ⊆ J^samp; BM(c) | none (the constants Δ1: j₀, C_*, c₀, C_sel; J_n; β_min assumption A7′(b)) | NONE | defs ~60 + arithmetic ~80 |
| B.5(vii) measurability of 𝒜_n, J^samp | `meas_Xstd` Dist/Dist1/Meas.lean:50, `meas_dcol` :38, `meas_isConstVec` :58; (Thm 1 avoids measurability of 𝓔_des via the `toMeasurable` trick, `Dist/Dist1.lean:104`) | PARTIAL | ~40 |
| identity (B.1) (u^TG u = ‖X_T u‖²; used in B.3/B.5) | inside `gram_floor` B2:334 (`quad_G` Ridge:136, `zrow_sub_mean` B2:319) | FULL | 0 |

### Part C (fixed-design core)

| THM2 item | Existing Lean | Cov. | Gap / est. |
|---|---|---|---|
| contrast basis U | `exists_contrastBasis` Dist/LemmaX/Contrast.lean:125 (`UᵀU=1`, `UUᵀ=I−11ᵀ/n`), `eC` :28, `ycen` :25, `ycen_noise` :39 (y_c = μ + eC ε), `Qc` :31, `Qc_eq_Qscore` :105, `sy_sq_eq` :69, `eC_dot_eq` NoiseAux:63; rectangular isometry `stdGaussPi_map_mulVec_of_mul_transpose` Probability/Gaussian.lean:515 (e_c = Uᵀε ∼ N_{n−1}(0,I)) | FULL | 0 |
| C.1(a) χ² tails d+2√(dx)+2x, lower tail, ≤ 2d+3x, monotone in d | MGF-characterised only: `ChiSqMgf` ChiSquare:172, `laurentMassart_upper` :261, `laurentMassart_lower` :272 (need exact rank r ≥ 1, `ChiSqMgf`); `chiSqMgf_proj` Gaussian:407 (symmetric idempotent, tr = r); `colProj_trace_eq_rank` Proj:189 (tr = r ≤ #cols); `lem_chi_a` ChiSquare:200 / `projSq_tail` NoiseAux:50 have DIFFERENT constants (2d log 2 + 4x): not usable for the signed [Δ1] constants (2d+3x) | PARTIAL | monotone-in-d and 2d+3x algebra ~40 |
| C.1(b) E[e^{χ²/2}1{χ²≤τ}] ≤ (eτ/d)^{d/2} | no exact χ²_d density in repo or Mathlib. But provable from MGF: `lintegral_exp_le_proj` Gaussian:473 (E e^{l zᵀBz/2} ≤ (1−l)^{−r/2}) and `e^{x/2}1{x≤τ} ≤ e^{lx/2}e^{(1−l)τ/2}`, optimise `1−l = d/τ` (needs τ ≥ d) | NONE (provable) | ~45 |
| C.2 contrast marginals (C.2) | `cmarg` P1:33, `mcB` P1:38 (closed form), `lintegral_mgen` ContrastMarg:181, `inner_gen` :97, `lintegral_num_model` NumAux:82 | FULL | 0 |
| C.2 envelope (C.3), κ=(b₊/b₋)^{0.51} | `thmTa` P1:109 (`postProb ≤ κ²·Σϖ m^c_{b₋}/(ϖ(S₀) m^c_{b₊}(S₀))` on `Bev`), `kappa`/`bminus`/`bplus` Constants:34-40, `post_model_eq` P1:48 | FULL | 0 |
| C.2 scale event P(𝓑ᶜ) ≤ (8+24M)/(n−1) | `Bev` P1:42; `good_scale` Good:242 / `NoiseCons.E2` Noise:162 work on Lemma X's tail event, not a Chebyshev bound | PARTIAL | replace Chebyshev by tails: `tail_N1` NoiseAux:76 + Gaussian tail of μᵀε (`stdGaussPi_map_dotProduct` Gaussian:99, `gaussianReal_abs_gt_le_sigma_of_nonneg` :497) ~50 |
| C.2 numerator E N_𝓔 = ϖ(𝓔) | `lemNum` P1:216 (`∫⁻ ofReal(Nm) = ofReal(Σ ϖ)`), `Nm` P1:209, `Nm_measurable` P1:263 | FULL | 0 |
| C.2 denominator (C.4): m^c_{b₊}(S₀)/f₀ ≥ c_den D^{−1/2} n^{−1/2} on {E′ ≤ 2N} | `lemDenRho` P1:309 and `den_analytic` DenAux:143, `window_ineq` DenAux:83 give `≥ D^{−1/2} cIG n^{−1/2} exp(−Λ″)`, `Λ″ = \|E′−N\|/(2√n)+E′/(2n)+B/2`, a ONE-sided window [1,1+n^{−1/2}]; on {E′≤2N} Λ″ is only O(√n) and with (G1) it is O(√log n): loses n^{o(1)}, so NOT sufficient. THM2's sign-adapted window (I = [1,1+n^{−1/2}] or [1−n^{−1/2},1], Taylor of F, F″ ≤ 6N) is new. Reusable: `Qc_le_den` P1Aux:69 (Q^c_{S₀} ≤ E′+ρ′), `lintegral_ig_gauss` DenAux:22, `cIG`/`cIG_pos` Constants:43,82, `f0` Contrast:35, `muVec_eq_theta` P1Aux:46 | PARTIAL | ~120 |
| C.2 assembly E π(\|S\|>m) ≤ … | skeleton of `sizeTail_det` SizeTail:75 (deterministic assembly; high-probability form with cut `mn(t)` and `Setting`); expectation version is new | PARTIAL | ~120 |
| good event G1 | `tail_N1` NoiseAux:76 (|E′−N| ≤ 2√(Nt)+2t, prob 2e^{−t}), t = log n | FULL | arithmetic ~15 |
| G2 ‖P_T e_c‖² ≤ C_A\|T\|log n, T ≤ m♯+s₀ | same structure as (N2) in `noise_prob` Noise:38 and `projSq_tail` NoiseAux:50, counting `choose_mul_exp_le` NoiseAux:169, `sum_card_le` :181; constants differ (C_A = 8+3A from C.1(a)) | PARTIAL | ~120 |
| G3 χ²_J = ‖(P_{S₀∪J}−P_{S₀})e_c‖² ≤ τ_{\|J\|}, `\|J\| ≤ m♯` | NONE. Needs: P_T−P_S is a symmetric idempotent of trace ≤ \|J\| (`colProj_mul_A` Proj:119, `colProj_unique` :85, `colProj_trace_eq_rank` :189; trace via P_T−P_S = colProj((I−P_S)X_J), avoids the full-rank lemma), then C.1(a), union bound | NONE | ~140 |
| G4 N_S ≤ C_*log n over underfitting S, `\|J'(S)\| ≤ j₀` | NONE (same tools as G3; count (j₀+1)p^{j₀}2^{s₀}) | NONE | ~150 |
| Lemma C.3 P(𝒢ᶜ) ≤ 5/n | assembles G1–G4 | NONE | ~40 |
| C.4(a) ‖y_c‖² ≤ 4n(M+1), b ≤ 6b₀(M+1) | `Qc`, `sy_sq_eq` Contrast:69, `ycen_noise` Contrast:39 | NONE | ~30 |
| C.4(b) Q^c_S ≥ N(1−δ_n), S ⊇ S₀ | `Qscore_ge_proj` SpectralCore:395 (Q ≥ ‖(I−P)Y‖²), `colProj_least_squares` Proj:163, `muVec_mem` NoiseAux2:88 (μ∈col A_S for S ⊇ S₀) | PARTIAL | ~30 |
| C.4(c) Q^c_S ≤ E_n + V_S (underfitting S) | `Msmooth_ge_proj_of_lambdaMin` SpectralCore:662 (+`gapSupp_of_lambdaMin` SpectralDet:447, `padVec` Ridge:180) for λ_min(G_S) ≥ λ_min(G_{S′}) (principal submatrix, no interlacing needed); `dot_sub_col_eq` Proj:148 | PARTIAL | ~80 |
| C.4(d) ν n η_n‖y_c‖²/((n+1)B) ≤ ρ_n | arithmetic | NONE | ~20 |
| C.5 one superset: ℓ(S)/ℓ(S₀) ≤ w-ratio (n+1)^{−j/2}(1+1/g₀)^{j/2} e^{υ_nχ²_J/2+ρ_n} | ingredients: `ell_ratio_eq` Moment:460, `Dfac_ratio_ge_lambdaMin` SpectralDet:499, `Msmooth_ge_proj_of_lambdaMin` :662, `Msmooth_le_scaled_proj` :358, `Msmooth_mono_cols` :524. Lean's own route (`BF_pointwise` Moment:488 with `Dp` Moment:364, `eps3 ≤ 1/(8A+2)`, 3B in exponent) is too lossy: exponent (1+ε₃)/2 instead of υ_n/2 with υ_n → 1 | PARTIAL | ~150 |
| C.6(a) Σ_{j>j₁} Ξ_j ≤ e^{ρ_n}Υ^{>j₁} | NONE (arith. on G3) | NONE | ~40 |
| C.6(b) q_n ≤ min(½, c_q r_n), E Υ^{>j₁} ≤ 2K q_n^{j₁+1} | `lem_prior_e` Prior:364 (counting factor), C.1(b) (new), linearity | PARTIAL | ~120 |
| C.7(a),(b) ℓ(S)/ℓ(S′) | `ell_ratio_eq` Moment:460, `Dfac_ratio_le` SpectralDet:470, `Qscore_antitone_cols` SpectralCore:518, prior factor (A.5(a) iteration), (F_λ) + `Msmooth_ge_proj_of_lambdaMin` for S′ | PARTIAL | ~130 |
| C.8(a),(b) signal Δ_S ≥ Nφ₀²‖θ*_J‖² | `colProj_least_squares` Proj:163, `dot_sub_col_eq` :148, `Dfac`-free; (b) algebra | PARTIAL | ~100 |
| C.9 assembling underfitting mass | none (S↦S′ has ≤ 2^{s₀}−1 preimages; Σ over distinct S′) | NONE | ~140 |
| Theorem FD + threshold n₀ (≈10 conditions) | pattern: `exists_n0` Constants:197 (+`Asymp.lean` Tendsto lemmas :12-34) | NONE | ~200 + ~150 |

### Part D (Theorem 2, Corollary 1, notes)

| THM2 item | Existing Lean | Cov. | Gap / est. |
|---|---|---|---|
| Step 1 reduction to α = 0, σ = 1 (A1–A7′ preserved, J_n, n_β same) | `TruthSeq.affine`, `iidLaw_affine` Scale:217,336; `postProb_affineY` :181; template of the whole transfer incl. `BoundedSNR` for the affine truth, inline in `ThmD/Proof.lean:83-110` and event inclusion :167-202 | PARTIAL | lemma-ise + A7′ transfer (Corr(x) depends on Px only; `beff_affine` Scale:281) ~60 |
| Step 2 design event, class membership | `ldes_window` BR:408 (per-n), template ThmD/Proof.lean:112-141 (`hG` extraction from `EdesPlus`) | PARTIAL | A7′(a) threading + (F_λ), BM ~60 |
| Step 3 Π(·∣D_n) = fixed-design posterior; null event {Cy=0} | by construction (`noiseData X β ε` is the data); `const_y_null` Dist1/Noise:65 (`stdGaussPi n {IsConstVec y} = 0`, n ≥ 2); `Exceptional` Model/Data:52 = "no defined posterior" exactly | FULL | ~30 (identity Z = 1−postProb …) |
| Step 4 Fubini over design, then noise; (D.1) | `D1.noiseEquiv` Dist1/Prod:22, `iidLaw_eq_map` :52, `iidLaw_apply` :83 (valid on all sets, outer measure), measurability `meas_postNum` Dist1/Meas:203 (any measurable-slice event), `meas_postProb_badX` :261 (pattern), `meas_mem_Omega` :76; Fubini/measurable-majorant trick `Dist/Dist1.lean:104-165` | PARTIAL | expectation form (lintegral over `μ_X ⊗ ν`, Tonelli) ~150 |
| Step 5/6 Markov, O_P unwinding, HPM = MPM = S₀, PIP bound | `mul_meas_ge_le_lintegral₀` (Mathlib); A.6 | NONE | ~120 |
| Step 7 Corollary 1 | none (arithmetic: log(p√n) ≤ (A+½)log n, n*) | NONE | ~40 |
| Step 8 notes 3,5,7,8 | A.7, A.6 | NONE | ~150 (optional; not in signed Thm 2) |
| Statement layer: A7′(a),(b) structures, `j₀`, C_*, c₀, C_sel (Δ1), J_n, O_P form | `Assumptions/Basic.lean` pattern (`NoNearCollinearity`, `corrMat`, `BoundedSNR`); `TruthSeq.beff` Model/Truth:63 (b_j), `Cq` B2:25 | NONE | ~150 + theorem statements ~80 |

### Totals (my estimate)

Part A ≈ 320 new lines (≈ 85 % of its content has a Lean counterpart); Part B ≈ 310 (≈ 80 %); Part C ≈ 2,000
(≈ 30 %); Part D ≈ 700 (+150 optional) (≈ 40 %). **≈ 3,300 new lines (≈ 60 % of them in Part C), ≈ 55 % of the
human proof's content reused by weight.**

## 2. Key interfaces (exact signatures, copied)

```lean
-- Posterior (Posterior/Basic.lean:40-50)
abbrev DrawEvent (p : ℕ) := (S : Finset (Fin p)) → (S → ℝ) → ℝ → Prop
def postNum (D : Data n p) (E : DrawEvent p) : ℝ≥0∞ :=
  ∑ S ∈ Omega D, ∫⁻ v in Set.Ioi (0 : ℝ), ∫⁻ θ : S → ℝ, if E S θ v then ENNReal.ofReal (joint D S θ v) else 0
def postProb (D : Data n p) (E : DrawEvent p) : ℝ := (postNum D E / postNum D fun _ _ _ => True).toReal
-- closed forms (Posterior/ClosedForm.lean:158,161,218,227; Prior/ModelPrior.lean:34,38; Model/Data.lean:52)
def DS (D : Data n p) (S : Finset (Fin p)) : ℝ := Dfac n (Aof D S)
def QS (D : Data n p) (S : Finset (Fin p)) : ℝ := Qscore n (Aof D S) (ystd D)
def nuPost (n : ℕ) : ℝ := a0 + (n : ℝ) / 2
def mS (D : Data n p) (S : Finset (Fin p)) : ℝ := (2 * b0) ^ a0 * Real.Gamma (nuPost n) / (Real.pi ^ ((n : ℝ) / 2) * Real.Gamma a0) * DS D S ^ (-(1 : ℝ) / 2) * (2 * b0 + QS D S) ^ (-(nuPost n))
def Omega (D : Data n p) : Finset (Finset (Fin p)) := (retained D).powerset.filter fun S => S.card ≤ capK n (pret D)
def modelPrior (D : Data n p) (S : Finset (Fin p)) : ℝ := varpi n (pret D) S.card
def Exceptional (D : Data n p) : Prop := pret D < 2 ∨ IsConstVec (yraw D)
theorem postNum_univ_eq (hn : 1 ≤ n) (D : Data n p) : postNum D (fun _ _ _ => True) = ∑ S ∈ Omega D, ENNReal.ofReal (modelPrior D S * mS D S)
theorem postProb_mem_Icc (hn : 1 ≤ n) (D : Data n p) (E : DrawEvent p) : 0 ≤ postProb D E ∧ postProb D E ≤ 1
-- model-level posterior (Dist/LemmaX/P1.lean:28,48,109,216,309)
def ell (D : Data n p) (S : Finset (Fin p)) : ℝ := modelPrior D S * DS D S ^ (-(1 : ℝ) / 2) * (2 * (b0 * sy D ^ 2) + Qc D S) ^ (-(nuPost n))
theorem post_model_eq (hn : 3 ≤ n) (D : Data n p) (hsy : 0 < sy D) (𝒜 : Finset (Fin p) → Prop) :
    postProb D (fun S _ _ => 𝒜 S) = (∑ S ∈ (Omega D).filter 𝒜, ell D S) / ∑ S ∈ Omega D, ell D S
theorem thmTa (hn : 3 ≤ n) (D : Data n p) (hsy : 0 < sy D) {M : ℝ} (hB : Bev D M) {S0 : Finset (Fin p)} (hS0 : S0 ∈ Omega D) (𝒜 : Finset (Fin p) → Prop) :
    postProb D (fun S _ _ => 𝒜 S) ≤ kappa M ^ 2 * (∑ S ∈ (Omega D).filter 𝒜, modelPrior D S * mcB D bminus S) / (modelPrior D S0 * mcB D (bplus M) S0)
theorem lemNum (hn : 3 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (𝒜 : Finset (Fin p) → Prop) :
    ∫⁻ ε, ENNReal.ofReal (Nm (noiseData X β ε) ε 𝒜) ∂(stdGaussPi n) = ENNReal.ofReal (∑ S ∈ (Omega (noiseData X β 0)).filter 𝒜, modelPrior (noiseData X β 0) S)
theorem lemDenRho (hn : 3 ≤ n) (X) (β) {M M' : ℝ} (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) (hmu : ∑ i, muVec (DX X) β i ^ 2 ≤ n * M) (hth : ∑ j, thetaVec (DX X) β j ^ 2 ≤ n * M') (ε : Fin n → ℝ) (hsy : 0 < sy (noiseData X β ε)) :
    DS (noiseData X β ε) (suppF β) ^ (-(1 : ℝ) / 2) * cIG M * (n : ℝ) ^ (-(1 : ℝ) / 2) * Real.exp (-(|(eC ε ⬝ᵥ eC ε) - ((n : ℝ) - 1)| / (2 * Real.sqrt n) + (eC ε ⬝ᵥ eC ε) / (2 * n) + (M + M') / 2)) ≤ mcB (noiseData X β ε) (bplus M) (suppF β) / f0 n ε
-- fixed-design data (Dist/LemmaX/Defs.lean:23,27; Dist/Dist1/Prod.lean:22,83)
def noiseData (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ) : Data n p := fun i => (X i, ∑ j, X i j * β j + ε i)
def noiseEquiv (β : Fin p → ℝ) : ((Fin n → Fin p → ℝ) × (Fin n → ℝ)) ≃ᵐ Data n p
theorem D1.iidLaw_apply (tr : TruthSeq) (n : ℕ) (hα : tr.α n = 0) (hσ : tr.σ n = 1) (E : Set (Data n (tr.p n))) :
    tr.iidLaw n E = ((Measure.pi fun _ : Fin n => tr.Px n).prod (stdGaussPi n)) (noiseEquiv (tr.β n) ⁻¹' E)
-- L-SCALE (Scale/Basic.lean:181,217,336)
theorem postProb_affineY (hn : n ≠ 0) {c : ℝ} (hc : 0 < c) (a : ℝ) (D : Data n p) (E : DrawEvent p) : postProb (affineY a c D) E = postProb D E
def TruthSeq.affine (T : TruthSeq) (a c : ℕ → ℝ) : TruthSeq   -- α̃=(α−a)/c, β̃=β/c, σ̃=σ/c
theorem iidLaw_affine (hc : 0 < c n) : (T.iidLaw n).map (fun D i => ((D i).1, ((D i).2 - a n) / c n)) = (T.affine a c).iidLaw n
-- measurability of the posterior in D (Dist/Dist1/Meas.lean:203)
theorem meas_postNum (E : Data n p → DrawEvent p) (hE : ∀ S : Finset (Fin p), MeasurableSet {x : (Data n p × ℝ) × (S → ℝ) | E x.1.1 S x.2 x.1.2}) : Measurable fun D : Data n p => postNum D (E D)
-- design event (Design/B2.lean:25,28,32,169,273,279,285; BR.lean:314)
def Cq (s : ℕ) (A : ℝ) : ℝ := 2 * ((s : ℝ) * (A + 2) + 4) / Real.log 2     -- = THM2's C_q
def qwin (n p s : ℕ) (A M : ℝ) : ℕ := min p ⌈Cq s A * M * Real.log n⌉₊      -- THM2's q_n is M = 1
def mcut (n p s₀ K : ℕ) (t : ℝ) : ℕ := min K (s₀ + ⌈((s₀ : ℝ) * Real.log (2 * p) + (((s₀ : ℝ) + 2) / 2) * Real.log ((n : ℝ) + 1) + 3 * t) / Real.log 2⌉₊)
def FW (A : Matrix ι κ ℝ) (q : ℕ) (g₀ : ℝ) : Prop := ∀ T : Finset κ, T.Nonempty → T.card ≤ q → g₀ ≤ lambdaMin ((colSub A T)ᵀ * colSub A T)
def E1 (σ : Fin p → ℝ) (D : Data n p) : Prop := ∀ j, (1 / 2) * σ j ^ 2 ≤ dcol D j ^ 2 ∧ dcol D j ^ 2 ≤ 2 * σ j ^ 2
def E2 (m σ : Fin p → ℝ) (Γ : Matrix (Fin p) (Fin p) ℝ) (q : ℕ) (D : Data n p) : Prop := ∀ (a : ℝ) (w : Fin p → ℝ), supSize w ≤ q → (1 / 2) * (a ^ 2 + w ⬝ᵥ Γ *ᵥ w) ≤ ((n : ℝ))⁻¹ * ∑ i, (a + ∑ j, w j * zrow m σ D i j) ^ 2
def EdesPlus (tr : TruthSeq) (q n : ℕ) (D : Data n (tr.p n)) : Prop := Edes (tr.mean n) (tr.sd n) (Matrix.of (tr.corr n)) q D ∧ E0 (tr.β n) (sigVar tr n) D
theorem ldes_window {P : ∀ n, Measure (Data n (tr.p n))} {L cψ A κbar M : ℝ} {s : ℕ} (hL : 1 ≤ L) (hA : 1 ≤ A) (hcψ : 0 < cψ) (hκ : 0 ≤ κbar) (hM : 1 ≤ M)
    (hGL : GaussianLinearModel tr P) (hDim : Dimension tr A) (hSp : Sparsity tr s) (hSNR : BoundedSNR tr κbar) (n : ℕ)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) (hvar : ∀ j, 0 < tr.var n j)
    (h1 : ∀ (t : ℝ) (w : Fin (tr.p n) → ℝ), (#{j | w j ≠ 0} : ℝ) ≤ (Cq s A * M + 1) * Real.log n → ∫⁻ x, ENNReal.ofReal (Real.exp (t * tr.wz n w x)) ∂(tr.Px n) ≤ ENNReal.ofReal (Real.exp (L ^ 2 * t ^ 2 * variance (tr.wz n w) (tr.Px n) / 2)))
    (h2 : ∀ T : Finset (Fin (tr.p n)), T.Nonempty → (T.card : ℝ) ≤ (Cq s A * M + 1) * Real.log n → cψ ≤ n * lambdaMin (corrMat tr n T))
    (hnB : nB s A L ≤ n) (hMn : M ≤ Real.sqrt n / Real.log n) :
    P n {D | ¬ EdesPlus tr (qwin n (tr.p n) s A M) n D} ≤ ENNReal.ofReal (5 * (tr.p n : ℝ) * Real.exp (-(c2 * n / L ^ 4))) ∧
      ∀ D, EdesPlus tr (qwin n (tr.p n) s A M) n D → DesConclusions tr s A cψ κbar M n D
theorem gram_floor (m σ : Fin p → ℝ) (Γ : Matrix (Fin p) (Fin p) ℝ) (q : ℕ) (D : Data n p) {cψ : ℝ} (hn : 1 ≤ n) (hcψ : 0 < cψ) (hσ : ∀ j, 0 < σ j) (hΓ : Γ.IsHermitian) (hE1 : E1 σ D) (hE2 : E2 m σ Γ q D)
    (hA5 : ∀ T : Finset (Fin p), T.Nonempty → T.card ≤ q → cψ / n ≤ lambdaMin (Γ.submatrix (Subtype.val : T → Fin p) Subtype.val)) :
    ∀ T : Finset (Fin p), T.Nonempty → T.card ≤ q → cψ / 4 ≤ lambdaMin ((colSub (Xmat D) T)ᵀ * colSub (Xmat D) T)
theorem window_min_le (n p s s₀ K : ℕ) (A M t : ℝ) (hn : 2 ≤ n) (hA : 1 ≤ A) (hM : 1 ≤ M) (hp2 : 2 ≤ p) (hpA : (p : ℝ) ≤ (n : ℝ) ^ A) (hs : s₀ ≤ s) (ht : t ≤ M * Real.log n) : min (mcut n p s₀ K t + s₀) p ≤ qwin n p s A M
-- linear algebra of the smoother and determinant (LinAlg/SpectralCore.lean:662,358,524; SpectralDet.lean:470,499)
lemma Msmooth_ge_proj_of_lambdaMin [Nonempty κ] (hn : 1 ≤ n) {g : ℝ} (hg : 0 < g) (A : Matrix ι κ ℝ) (hl : g ≤ lambdaMin (Aᵀ * A)) : (Msmooth n A - (((n : ℝ) / (n + 1)) * (1 - 1 / ((n + 1) * g))) • colProj A).PosSemidef
lemma Msmooth_le_scaled_proj (hn : 1 ≤ n) (A : Matrix ι κ ℝ) : (((n : ℝ) / (n + 1)) • colProj A - Msmooth n A).PosSemidef
theorem Dfac_ratio_ge_lambdaMin (n : ℕ) (A : Matrix ι κ ℝ) {S T : Finset κ} (hST : S ⊆ T) (hT : T.Nonempty) {g : ℝ} (hg : 0 < g) (hmin : g ≤ lambdaMin ((colSub A T)ᵀ * colSub A T)) : (((n : ℝ) + 1) / (1 + 1 / g)) ^ (T.card - S.card) ≤ Dfac n (colSub A T) / Dfac n (colSub A S)
-- projections, χ² and Gaussians (Probability/Gaussian.lean:407,473,515; ChiSquare.lean:172,261,272; NoiseAux.lean:76; LinAlg/Proj.lean:189)
theorem chiSqMgf_proj {P : Matrix (Fin N) (Fin N) ℝ} (hs : P.IsHermitian) (hP : P * P = P) {r : ℕ} (htr : P.trace = (r : ℝ)) : ChiSqMgf (fun z => z ⬝ᵥ P *ᵥ z) (stdGaussPi N) r
theorem lintegral_exp_le_proj {P B : Matrix (Fin N) (Fin N) ℝ} (hs : P.IsHermitian) (hP : P * P = P) {r : ℕ} (htr : P.trace = (r : ℝ)) (hB : B.PosSemidef) (hPB : (P - B).PosSemidef) {l : ℝ} (hl0 : 0 ≤ l) (hl1 : l < 1) : ∫⁻ z, ENNReal.ofReal (Real.exp (l * (z ⬝ᵥ B *ᵥ z) / 2)) ∂(stdGaussPi N) ≤ ENNReal.ofReal ((1 - l) ^ (-(r : ℝ) / 2))
theorem laurentMassart_upper {N : ℕ} (hN : 1 ≤ N) (h : ChiSqMgf X μ N) {x : ℝ} (hx : 0 < x) : μ {ω | (N : ℝ) + 2 * Real.sqrt (N * x) + 2 * x ≤ X ω} ≤ ENNReal.ofReal (Real.exp (-x))
theorem tail_N1 (hn : 2 ≤ n) {t : ℝ} (ht : 0 < t) : stdGaussPi n {ε | ¬ (|(eC ε ⬝ᵥ eC ε) - ((n : ℝ) - 1)| ≤ 2 * Real.sqrt (((n : ℝ) - 1) * t) + 2 * t)} ≤ ENNReal.ofReal (2 * Real.exp (-t))
lemma colProj_trace_eq_rank (A : Matrix ι κ ℝ) : ∃ r : ℕ, (colProj A).trace = (r : ℝ) ∧ r ≤ Fintype.card κ
theorem exists_contrastBasis (hn : 2 ≤ n) : ∃ U : Matrix (Fin n) (Fin (n - 1)) ℝ, Uᵀ * U = 1 ∧ U * Uᵀ = (1 : Matrix (Fin n) (Fin n) ℝ) - (1 / (n : ℝ)) • Matrix.of fun _ _ => (1 : ℝ)
theorem const_y_null {n p : ℕ} (hn : 2 ≤ n) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) : stdGaussPi n {ε | IsConstVec (yraw (noiseData X β ε))} = 0
-- template for the "bad design + good-design Fubini" statement (Dist/Dist1.lean:46, conclusion shape)
--   ∀ G : Set (Fin n → Fin (tr.p n) → ℝ), (∀ X ∈ G, nonconst ∧ ‖μ‖² ≤ nM ∧ ‖θ‖² ≤ nM' ∧ NDAvg …) →
--   tr.iidLaw n {D | Exceptional D ∨ …} ≤ ofReal (3 e^{−t/2}) + tr.iidLaw n {D | (fun i => (D i).1) ∉ G}
```

(`Dist/LemmaX/Noise.lean:38` `noise_prob` and `Design/LDes.lean:542` `Edes_prob_sample5` are the other two
statements to copy the style of; `Assumptions/Basic.lean:31-60` shows how a new `A7′` structure should look.)

## 3. Risks (≤ 10)

1. **Lean's Moment route is too lossy for C.5/C.6.** `BF_pointwise` (Moment.lean:488) uses `D′ = M^{(1/2)}−M^{(2)}`, fixed
   `ε₃ ≤ 1/(8A+2)` and a `3B` in the exponent. THM2 needs the exponent `υ_n χ²/2` with `υ_n → 1` (critical
   e^{χ²/2} against (n+1)^{−j/2}), from A.4(b)(c) with λ_min(G_{S₀}) ≥ Nφ₀². Build C.5 from scratch; do not try to adapt Lemma X.
2. **Sign-adapted denominator window (C.4) is not in the repo** (`window_ineq`/`den_analytic` are one-sided and lose
   `exp(−|E′−N|/(2√n))`, an n^{o(1)} factor that breaks the rate `r_n`). ~120 lines of real analysis (Taylor of
   `F(v) = −(N/2)log v + (E′/2)(1−1/v)` on `[3/4,5/4]`).
3. **No exact χ²_d law, no interlacing in Mathlib.** Both avoidable: C.1(b) from the MGF (`lintegral_exp_le_proj`), P_T−P_S
   of trace ≤ |J| via `colProj((I−P_S)X_J)`, λ_min of a principal submatrix by `padVec`/`gapSupp` (SpectralDet.lean:247-282),
   A.4(e) already by rank-one updates. Watch that `laurentMassart_*` need exact rank r ≥ 1 and an `n ≥ 1` positivity guard.
4. **Signed constants force the χ² form `d+2√(dx)+2x ≤ 2d+3x`.** The repo's `projSq_tail`/`lem_chi_a` (2d log 2 + 4x) have
   different constants and cannot be used for G2–G4 / C_* / C_A without changing [Δ1] (signed). Rebuild G2–G4 on `laurentMassart_upper` + `chiSqMgf_proj`.
5. **Measurability and Fubini over design × noise.** `iidLaw_apply` handles outer measure on arbitrary sets, but Thm 2
   needs an *expectation* of `Z = 1 − postProb …` (or the data-dependent event `S ⊉ J^samp(D)`): use `meas_postNum`
   (needs `MeasurableSet` of the slice incl. `J^samp(D)` through `meas_dcol`) and the `toMeasurable(G^c)ᶜ` trick of
   `dist1_good` (Dist1.lean:104) so that measurability of `𝓔_des`/`E₀`/`NDAvg` is never required.
6. **`gram_floor` hypothesis shape** (B2.lean:334): A5 is required for all T up to q, but (F_λ) comes from A7′(a), only
   for S₀∪J. Needs a single-T copy (proof body unchanged, ~25 lines). Also `|S₀∪J| ≤ q_n` for `|J| ≤ j₀` is new arithmetic
   (B.5 (iii)); (F_w) covers `|S₀∪J| ≤ m♯+s₀` through `window_min_le` at M = 1, t = 0.
7. **Window index trap.** Using Lemma X's `sizeTail_det` at `t = M₀ log n` would give n^{−16}-tail for free, but its cut
   `mn(t)` needs the design window `q_n(M₀)` (so onset `n_{C_qM₀+1}`), contradicting the signed index `n_{C_q+1}`.
   Keep THM2's `m♯ = mcut … 0` (M = 1) and redo C.2 in expectation form.
8. **Scale event.** THM2 uses Chebyshev with `E Δ² ≤ (2+6M)/N` (Gaussian moments not in the repo). Replace by
   `tail_N1` + Gaussian tail of `μᵀε` (exponential bounds, hence ≤ (8+24M)/(n−1) for n large); small cost, but it changes the displayed constant of C.2 (harmless, `C_T` is an existence constant).
9. **Many asymptotic conditions in n₀** (≈ 10, with `δ_n log n → 0`, `ε_n → 0`, `q_n ≤ ½`, …). Lean idiom is `exists_n0`
   (Constants.lean:197) built from `Tendsto` lemmas (`Asymp.lean`); budget ~150 lines and a separate file; `Real.log`, `⌈·⌉₊`,
   `x/0=0` are total, so each positivity side condition (as `cIG_pos`) needs an explicit lemma.
10. **Missing API, small but pervasive:** no PIP/HPM/MPM definitions (A.6), no A7′/Δ1 definitions, no `O_P` unwinding
    (`∃ K_ε n'_ε`), and THM2's "B.4" is replaced by `E₀`/`BR_E` (M_E = 2κ̄) — if the lead keeps B.4 the (E) constant is `2s²κ̄/φ²` and the
    Lean `DesConclusions` (iv)′ is not usable verbatim.
