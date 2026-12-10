# Theorem 5 reuse inventory

**The arbitrary-terminal-test identity is proved for the abstract particle system. A theorem connecting it to the concrete `islandRun` is NOT FOUND in this checkout.** The other major gap is the sharp design event for C2. Theorem 2’s design event gives a fixed-factor eigenvalue floor. Using that floor directly would lose the beta-min constant in C2(i).

I checked `lean/thm5` at `eaa0ff4bb`, read the appendix, statement and brief, and searched the Lean sources. **Every `SmcBvs` file cited below has zero proof-body `sorry`s except `Thm4/Proof.lean`, whose nine main theorems all have `sorry` bodies.** This is a source audit only. I made no edits and ran no Lean, Lake or builds. LOC ranges are estimates of new proof code. Related estimates overlap where indicated. [Appendix A7][paper] · [Theorem and corollary][statement] · [Lean brief][brief] · [Thm4 proof bodies][t4proof]

## A. Theorem 4 inputs

Names below omit the common `SmcBvs.` prefix. In this section `Invariance`, `Positive`, `RevCore`, `AbstractFK`, `ListCatCore`, `StreamCore` and `RandomCalibCore` are under `SmcBvs.Thm4`.

| Input | Verified declarations and their scope | Missing work |
|---|---|---|
| **In-1. Elementary steps** | `RevCore.ModelSpec.stepKer_rev` proves stochasticity, support and detailed balance for every label and temperature. Its `IsRevKernel.balance` field uses `gammaPhi`. `stepKer_invariant` gives invariance for normalized `qPhi`. `Invariance.stepProb_eq_stepKer` translates each non-independence label. **For `.indep`, only the sum over the recorded proposal `ξ` is the state kernel**, by `Invariance.sum_stepProb_indep`. `Positive.qPhi_one_eq_piPost` gives temperature one. `Invariance.Rker_funInvariant`, `Kker_qPhi_invariant` and `Kker_piPost_invariant` already give concrete round-end invariance. [ReversibilityCore][rev] · [Invariance][inv] · [Positive][positive] | A uniform statement for the proposal-marginalized elementary kernel, including normalized detailed balance, is **30–75 LOC**. Fixing `ξ` in the independence label would give the wrong statement. |
| **In-2. Stationary rounds** | `RevCore.ModelSpec.lem4a` and `lem4a_law` cover every label in every terminal round. `path_marginal` covers every position of a fixed order, including the start and end. `round_marginal` allows a position selected from the order. Concrete `Invariance.piBar_enter_gibbs` covers arbitrary real `f`, any round and any **Gibbs** label. Its proof already uses `RevCore.chainProb_marginal`, `Invariance.sum_Rker_mul` and `piPost_funInvariant`. [ReversibilityCore][rev] · [Invariance, concrete marginal][enter] | Concrete all-label, round-start and round-0-end corollaries are **50–120 LOC**. Extract the common argument at lines 973–1006. The round-start and round-0-end forms are the ones needed for T(1) and T(3). |
| **In-3. Orders and paths** | `Invariance.Rker_of_bij` is exactly `1/m!` times the product of the scheduled `stepProb`s. `Rker_of_not` excludes invalid orders and inconsistent starts. `sum_Rker_xi` sums out the recorded proposal. `KTker_eq_chain` identifies the concrete terminal kernel with the successive `L+5` round kernels. `Rker_sum_eq_one`, `KTker_sum_eq_one` and `KTker_eq_zero_of_not_mem` supply normalization and support. [Invariance][inv] | The kernel formula itself is available. Factoring all orders and splitting a path at an elementary time inside a round requires **120–300 LOC**, shared with T(3). One can work with finite sums over orders, including zero-mass paths. |
| **In-3. Actual particle sampler** | `AbstractFK.Flow.proposal` is the weighted ancestor mixture. `Flow.Run.sample` is the conditional product law for the new population, tested against **any** function of the history and new population. It is a **field required to construct a run**. `ListCatCore.catStep`, `StreamStep.bind`, `StreamStep.seqMap`, `StreamStep.foldl`, `StreamStep.measure`, `drawOrder_uniform` and `fresh_tail_at_stop` give cursor-aware execution tools. `StreamCore.CatProgram.joint_product` gives the product law of a padded categorical program. `Invariance.lem0_samplerLaw` identifies the abstract backward-sampler mass with `pi0`. [AbstractFeynmanKac][fk] · [ListCatCore][listcat] · [AbstractStreamCore][stream] · [Invariance][inv] | Concrete conditional i.i.d. law for `islandRun` terminal records: **NOT FOUND**. Prove the law of the actual backward draw, orders and moves, then of `stageStep` and the round-major `termStep` folds. The latter must be regrouped into particle-major terminal records. Budget **2,000–4,000 LOC** from this checkout, shared with In-4. Thm4’s status records substantial work in progress on this very dependency. [Thm4 status][status] |
| **In-4. All horizons** | `AbstractFK.Flow.Run.weighted_mean` gives `∫ zₜ ηₜ(g) = Γₜ(g)` for every `t ≤ T` and every real test on that stage. `AbstractFK.Dynamics.lem5` gives `Γₜ(g) = ζₜ μₜ(g)` on the tagged state space. `lawAt` selects the tempered model law before `T` and the terminal-record law at `T`. `lem5_terminal` specializes the last step. `Flow.Run.integrable_history` supplies integrability of finite-history tests. [AbstractFeynmanKac][fk] | Divide by the positive deterministic `ζₜ`. For the concrete version, identify each population prefix, the evidence product and the normalizer. `Dynamics.raw_evidence` already relates the raw and centered products at **every** horizon. `Positive.muT_mul_Gbar_eq` is the concrete one-step tilt identity for T(2). **150–350 LOC** once the run representation is available. [Positive][positive] |
| **In-4. Terminal records and weights** | `AbstractFK.Dynamics.terminal_weighted` takes exactly `h : Pterm → ℝ` and proves `∫ W · estimate h = μT.mean h`. `empirical_terminal` identifies the tagged empirical statistic with the ordinary terminal-array mean. `Dynamics.part1` gives `E W = 1`. `Dynamics.W_mem` gives `0 < W ≤ M`. `Dynamics.part2_variance` supplies the variance bound used in the appendix’s optional visit condition. [Terminal identity][terminal] · [AbstractFeynmanKac][fk] | Concrete arbitrary-`g` identity: **NOT FOUND**. The exact header to generalize is **the third conjunct of `thm_smc_part1`**, lines 25–26, for `Wr * pipHatR`. It is a stub. `Invariance.piBar_hRec_eq_pipPost` computes its right-hand side only. Add a sibling in Thm5 for arbitrary tests on the list `terms` inside `islandRun`, then specialize to `hRec`, `eRec` or the non-visit indicator. **60–150 LOC after the shared run bridge.** [Thm4 proof][t4proof] · [Concrete `islandRun`][island] |

For the shared bridge, `AbstractFK.Model.positive` requires strictly positive starting mass at **every** state. Use the subtype of feasible models, `↥(Omega D)`, for the model state. The terminal type can remain the full concrete `TerminalRecord`. Expose the local list at `islandRun` lines 424–427 and its length separately. The PIP projection then follows by unfolding. `Thm4.WorstCase.histRun` is an example of discharging `Flow.Run.sample` on a finite history space, but its law is the worst-case instance. [AbstractFeynmanKac][fk] · [Concrete `islandRun`][island] · [WorstCase][wc]

### A6:lem12 and A7:lemM

| Object | Verified reuse | Gap |
|---|---|---|
| Run measurable in calibration and stream, fixed data | `StreamCore.CatProgram.measurable_runProgram` and `measurable_runOutcomes` give parameter–stream measurability for a padded program with continuous probabilities on each fixed history. `ListCatCore.measurable_catDraw_fixedLabels` needs only measurable weights. `measurable_seqMap_discrete` and `measurable_foldl` support the actual list recursion. `RandomCalibCore.measurable_condLaw` and `disintegrate_condLaw` take joint measurability as an input. [AbstractStreamCore][stream] · [ListCatCore][listcat] · [RandomCalibCore][random] | Concrete uncurry-measurability of `islandRun`, even with `D` fixed: **NOT FOUND**. `thm_smc_random_calib_fixedN` concerns named outputs at fixed `D`, assumes independence of calibration and the stream **vector**, and has a `sorry`. [Thm4 proof][t4proof] |
| Data-dependent scores | `D1.meas_Xstd`, `meas_ystd`, `meas_dcol`, `meas_sy`, `meas_pret`, `meas_mem_Omega`, `meas_gram`, `meas_det` and `meas_modelPrior` cover preprocessing and the prior. `D1.meas_postNum` handles a data-dependent draw event with measurable slices. `TS.PD.meas_postProb_model` handles every fixed predicate on models, including singletons. `TS.PD.meas_exceptional`, `meas_lossExact` and `Cor2.measurable_lossExact` cover the exceptional convention and loss. `measurable_numH` and `measurable_PsiG` give the Cor2G Gram-statistic route. [Dist1/Meas][meas] · [Integrate][integrate] · [LemmaR][lemmar] · [RefAndTransfer][ref] | Direct `Measurable (fun D => mS D S)`: **NOT FOUND**. `LX.measurable_mgen` holds the design matrix fixed. Prove data measurability once using `DS`, `QS`, the positive-definite ridge inverse, and `mS`’s closed form. For valid data, a second route recovers a feasible model’s score from the measurable singleton posterior numerator. **60–150 LOC**. [ClosedForm][closed] · [NumAux][numaux] · [ScoreF1][scoref1] |
| Run measurable in `(d,c,u)` | The fixed-label categorical lemma permits `Θ` to contain both data and grid. The records, comparisons and `enterState` are finite/discrete on each fixed `B,T,N,L` piece. [ListCatCore][listcat] · [Thm4 statement][island] | **NOT FOUND**. Prove the joint version once and specialize to fixed `D`. Include the varying record types, random cursor, score sums, grid, `ssOf` fibers and launch indicator. **600–1,300 LOC** beyond scalar score measurability, with savings if the Thm4 stream bridge lands. |
| One-island transfer | `RandomCalibCore.condMeanLE_of_indep` transfers nonnegative `ofReal` bounds on each measurable preimage without requiring a global first moment. `condProbLE_of_indep` allows an arbitrary event contained in a measurable envelope. `condMeanEq_of_indep` requires a **global** bound. `SmcBvs.freezing` gives measurability of the bounded section mean and its set-integral identity. [RandomCalibCore][random] · [AnalyticHelpers][freeze] | Take `X = (Dat, Cal, Deliv)` and `Uᵣ` separately for each island. Use launch as a restriction and sum the resulting inequalities. **75–180 LOC** for the nonnegative applications. The full data-bounded signed lemma needs localization, roughly **80–160 additional LOC**. No vector-independence hypothesis is needed. |

## B. Fixed-data Part T helpers

| Paper item | Existing proof components | Gap |
|---|---|---|
| **A7:stay(a,b)** | `Invariance.stepProb_gibbs_eq` gives the Gibbs row. `RevCore.ModelSpec.oProb_insert`, `oProb_erase`, `oProb_of_not_mem_Omega` handle the two labels and infeasibility. `Positive.piPost_eq` is the exact feasible `modelPrior * mS / Zev` formula with zero outside. `gammaPhi_one_eq` includes the `mS D ∅` scaling. `mS_pos_of_valid`, `modelPrior_pos_of_mem_Omega`, `piPost_pos_of_mem_Omega`, `gammaPhi_pos_of_mem_Omega` and `piPost_sum_eq_one` discharge positivity and total mass. [Invariance][inv] · [ReversibilityCore][rev] · [Positive][positive] | **NOT FOUND**, **170–320 LOC**. Sum the Gibbs exit probabilities by injectivity of `j ↦ z △ {j}`. Bound each of the other `B+2` exits by detailed balance. For the mark use the sharper `x/(π(z)+x) ≤ 1−π(z)`. This distinction gives the paper’s `B+3`. |
| **A7:dom** | `RevCore.ModelSpec.IsRevKernel.invariant_univ`, `compList_invariant` and `compList_stochastic` give the required invariance and nonnegativity, including the empty product. [ReversibilityCore][rev] | Pointwise domination and its Dirac specialization: **NOT FOUND**, **25–65 LOC** by finite-sum monotonicity. |
| **A7:round and T(3) first visit** | `Invariance.oProb_mem_Icc`, `hRec_mem_Icc` and `Rker_path_mem` provide mark range and path support. `hRec` fixes the four measured indices. The single-coordinate result `piBar_hRec_eq_pipPost` does not control the maximum over coordinates. [Invariance][enter] · [Thm4 statement][island] | A7:round **50–110 LOC** after stay. The main T(3) gap is the fixed-order first-hit factorization, **250–550 LOC** including elementary-time indexing. Split by the first hit at each deterministic time, including entry time zero and the last burn-in step. This avoids a general stopping-time theorem. |
| **T(4), T(5), C1** | `PosOrderCore.modelGtOf_trans`, `modelGtOf_trichotomous` and `existsUnique_isSuccMax` have concrete wrappers in `Positive`. `Positive.isSuccMax_hpmPost`, `succMax_eq_of_mem_subset`, `pipPost_eq_sum` and `mem_mpmPost_iff` are directly usable. `TS.hpm_mpm_of_half` accepts an arbitrary target but requires `¬ Exceptional D`. Thm4 `ValidData` permits `p=1`, so use the finite-sum proof for that case or uniformly. [PosteriorOrderCore][order] · [Positive][positive] · [Summaries][summaries] | Majority-mass/scoring bridge **50–100 LOC**. Restricted-list mass, PIPs, list MPM and top-store inclusion **110–230 LOC**. Guarded event inclusion already exists as `RandomCalibCore.guarded_event_le`. [RandomCalibCore][random] |
| **T(2)** | `Positive.muT_zero_eq_pi0`, `muT_last_eq_piPost`, `muT_pos_of_mem_Omega`, `gridAt_strictMono` and `muT_mul_Gbar_eq` cover the endpoint and one-stage algebra. The all-horizons FK result above supplies each weighted expectation. [Positive][positive] · [AbstractFeynmanKac][fk] | The positive-part telescoping estimate for each model’s relative tempered mass is **NOT FOUND**, **180–350 LOC** after FK. A terminal-only bridge would leave this proof blocked. |

## C. Theorem 2 input and transfer to the joint law

- **Exact bound.** The fourth conjunct of `SmcBvs.thm_th_select` gives `∃ CE nE` **before** the quantifiers over truth and law. Under `SelAssumptions` and `BetaMinAt` from `nβ`, for `max (nWindow tr s A L cψ) (max nβ nE) ≤ n`, it gives `OuterExpLE (P n) (fun D => ENNReal.ofReal (lossExact tr n D)) (ENNReal.ofReal (CE * rN n))`. The first conjunct separately supplies the uniform `ε,Kε,nε` tail for the exact-model loss. `lossExact` is one on `Exceptional D`. `piPost` and `postModel` unfold to the same singleton `postProb`. [ThmS/Proof][select] · [ThmS/Statement][selstmt] · [Thm4/Statement][island]
- **Markov.** `TS.PD.markov_real` accepts **any** set on which the real loss is at least `t>0`, and bounds its outer measure by `ENNReal.ofReal (b/t)`. `TS.outer_markov` is the underlying `ℝ≥0∞` theorem for `t ≠ 0, ⊤`. Put `t=1/2` to get `2 CE rN`. The separate HPM/MPM conclusion of Theorem 2 alone would not give this probability bound for the posterior-mass event. [ThmS/Proof][select] · [Summaries][summaries]
- **Change of law.** `CandGaussianResidual.outerExpLE_comp` contains the exact proof pattern, specialized to candidate data. For general measurable `Dat` with `Ps.map Dat = P n`, unpack the majorant `g` from `OuterExpLE`, use `g ∘ Dat` as witness, and rewrite its integral by `lintegral_map` and the map equality. For an arbitrary data event use `Measure.le_map_apply`; equality from `Measure.map_apply` requires a measurable event. **10–25 LOC** for the general transport lemma, **25–60 LOC** for (IN) and its exceptional-data convention. [Cor2/LemmaR, lines 359–386][transfer]

## D. C2 design and improving addition

### A7:design

| Item | Existing declarations | What must be proved |
|---|---|---|
| **(i) Variance ratios and retention** | `B1a_col`, `B1a_prob` control all `sratio`s in `[1/2,2]`. `sratio_eq` expresses the ratio using standardized sample moments. `B1b_retained` and `B1b_pret` give all columns retained and `pret D = p` on `E1D`. `SGq.single` extracts the single-column MGF. `TruthSeq.iidLaw_map_proj` gives the product design marginal. `Cor2G.subg_mean_tail` and `subg_sq_mean_tail` take variable thresholds, the latter for unit second moment. [B1][b1] · [LDes][ldes] · [GenericProb][gp] | The sharper `|sratio−1| ≤ εₙ` is **NOT FOUND**. Reuse retention verbatim once `εₙ ≤ 1/2`. Sharp diagonal and mean estimates, including finite union bounds, **100–220 LOC**. |
| **(ii) Correlation entries** | `ThmM.sampleCorrX`, `dcol_sq_eq` and `gram_apply_eq` give the sample correlation and its exact Gram identity. `ThmM.tendsto_sampleCorrX_apply` is for a fixed-dimensional prefix experiment. `SubG.lintegral_pow_le`, `pi_chernoff_ge`, `pi_chernoff_le`, `pi_sq_upper_tail_gen` and `pi_sq_lower_tail_gen` provide MGF/moment tools. [LimitsF2][f2] · [SubExp][subexp] | Uniform `p²` entry control at `L²√(log(pn)/n)` with the stated failure probability: **NOT FOUND**, **280–550 LOC**. Obtain a centered-product Bernstein estimate from the marginal moment bounds, then center the samples and divide by sample deviations. A7:design assumes only singleton sub-Gaussian control. Applying the unit-second-moment square theorem to an arbitrarily normalized pair without a uniform proxy would introduce an extra assumption. |
| **(iii) Window floor** | `gram_floor_one` and `gram_floor` in B2 accept `q` as an argument. The former turns a population floor `cψ/n` into a Gram floor `cψ/4` under `E1,E2`. `ldes_window` and `TS.PD.design_step` use the larger design event and A5. `TS.PD.Agood` uses `qwin … 1`. `TS.FDClass.floor_lam` and `SmallSetFloor.floor` fix `j0sel A s₀`; `design_step` outputs `φ/2` for the fixed-design parameter. `ThmM.quad_ge_of_near` uses the **sum of all absolute entry errors**, yielding a quadratic window-size factor if applied directly. [B2][b2] · [BR][br] · [ThmS/Design][design] · [FD/Defs][fddefs] · [ThmS/Statement][selstmt] · [LimitsF2][f2] | **No verbatim window-size substitution proves A7:design.** Add a local window predicate with arbitrary `w`, restrict the maximum window to `j₀` for Thm2 and to `16` for C2. From entrywise error prove the **row-sum** Rayleigh bound `(s+w) εₙ`, then apply `le_lambdaMin_iff`. This retains `φ²−o(1)` and avoids A5. **100–210 LOC** including window adapters. [LambdaMinEig][lmin] |

### A7:improve

| Step | Existing declarations and recommended reuse | Remaining LOC |
|---|---|---|
| **C.1. Exact score ratio** | `Aof`, `DS`, `QS`, `nuPost` and `mS` give the standardized matrix, determinant ratio, residual score, shape and closed form. `ThmM.mS_eq_mConst` isolates the common constant. Thm2 uses `LX.ell_ratio_eq` and `TS.lr_eq` for the response-unit score ratio, with `TS.XT`, `TS.PT`, `TS.yc`, `TS.bsc`, `TS.DeltaS` for design, projection, centered response, scaled rate and residual signal. `wPrior_succ_mul` is the exact prior step. **The exact determinant step already exists** as `DW_step`, with `Dfac_eq_DW`, `gram_colSub_insert`, `uVal_eq_ridge` and `inv_eq_one_sub_smoother`. In its notation `cⱼ = uVal (n+1) W xⱼ`, `aⱼ = uVal 1 W xⱼ`, `W = X_S X_Sᵀ`. [ClosedForm][closed] · [ScoreF1][scoref1] · [Ell][ell] · [Frame][frame] · [Prior/Lemmas][prior] · [SpectralDet][sd] | Exact `QS(insert j S) = QS S − Δⱼ`: **NOT FOUND**. A short route writes `B=(I+(n+1)W)⁻¹` and `Q(y)=(yᵀy+n yᵀBy)/(n+1)`, then applies the installed `Matrix.add_mul_mul_inv_eq_sub` with a singleton update. This proves the same identity without constructing the augmented `n+n+p` projection. Fit identity and log assembly **190–360 LOC**. `LX.mgen` in ContrastMarg is a contrast marginal, with no insertion theorem. [Mathlib Woodbury][wood] · [ContrastMarg][cm] |
| **C.2. Price** | `Dset_insert_le` is exactly `D_insert ≤ (n+1)D_S`. `DS_eq_Dfac_colSub` transfers to the posterior determinant. Combine with `wPrior_succ_mul`, `DS_pos` and the scalar logarithm bounds. [SpectralDet][sd] · [DetFacts][detfacts] · [Prior/Lemmas][prior] | Complete `price ≤ log(p√n)+1`: **30–75 LOC**. |
| **C.3. Noise units** | `D1.noiseEquiv` and `D1.iidLaw_eq_map` identify unit-noise data as the image of the product of the design law and `stdGaussPi n`. `TS.PD.red_α`, `red_σ`, `red_S0`, `red_beff`, `iidLaw_red_eq` give the reduction. `Xmat_mulVec_theta`, `LX.ycen_noise`, `LX.Qscore_smul`, `LX.sy_sq_eq`, `LX.Qc_eq_Qscore` and `TS.yc_eq` supply the linear and scale identities. `TS.m_ae_nonconst` discharges the constant-response null event at fixed design. `LX.cond_theta` in CondLaw is about posterior coefficient draws; the sampling-law identity needed here is in Dist1/Prod. [Dist1/Prod][prod] · [Reduce][reduce] · [BR][br] · [Contrast][contrast] · [Frame][frame] · [FD/Main][fdmain] · [CondLaw][condlaw] | Transfer the score-comparison event under response rescaling, scale `Δⱼ`, and apply the scalar log bound. **90–180 LOC**. |
| **C.4(c). Noise norm** | `LX.exists_contrastBasis` and `LX.eC_dot_eq` identify centered noise energy with a standard Gaussian squared norm in dimension `n−1`. `LX.tail_N1` already bounds its two-sided deviation by `2 exp(−t)` at threshold `2√((n−1)t)+2t`. `TS.chi_upper` also treats projection quadratics, at a different threshold. [Contrast][contrast] · [NoiseAux][noise] · [FD/Chi][chi] | The precise Chebyshev display is **NOT FOUND**. A shorter proof of the same event and budget uses `tail_N1` with `t=log n`. Eventually its threshold is at most `√n log n`, and `2/n ≤ 2/log² n`. **35–90 LOC**. |
| **C.4(d). Noise directions** | `stdGaussPi_map_dotProduct` gives the scalar Gaussian law of every fixed direction. `gaussianReal_abs_ge_le` has the sharp exponent `−τ²/2` at unit variance. `LX.sum_Xstd`, `LX.colProj_eC` and `TS.PT_eC` record centering identities. `TS.union_chi_le` is a different finite-model union estimate. [Gaussian][gauss] · [NoiseAux2][noise2] · [FD/Chi][chi] · [GoodG12][good12] | **NOT FOUND** for the two design-dependent direction families. Prove the count `≤ 2s·2ˢ(u+1)pᵘ`, handle zero residuals, prove section measurability, and integrate the fixed-design bound. On the good window the Gram matrices have full rank, so the inverse-Gram formula gives measurable projections there. Keep `τₙ² ≤ 2uℓₙ`. **200–400 LOC**. |
| **C.4(a,b,e–g)** | `variance_signal` expresses the population signal variance as a correlation quadratic form. `Xmat_mulVec_theta` identifies the standardized sample signal. `gapSupp_of_lambdaMin` and `gram_floor_of_gapSupp` transfer a window floor to its submodels. [BR][br] · [SpectralDet][sd] · [DetFacts][detfacts] | Combine A6 with the true-set floor, the sharp variance event and the noise bound. Establish feasibility of each addition and deterministic error bounds. **110–220 LOC**. |
| **C.5. Denominator** | `Qscore_le_J` is the variational inequality in the paper. `one_sub_Msmooth_le_of_gram` gives the comparison to least squares directly for any response. `ThmM.lemma_F1_iii` demonstrates the latter argument for standardized data under a full-design floor. Apply the underlying lemma on `S`, including the empty case. [SpectralCore][sc] · [ScoreF1][scoref1] | Expand the signal/noise cross term and apply the `g_S` bound to obtain C.5. **80–160 LOC**. |
| **C.6. Numerator** | `gap_step` is already the lower bound for the residual of one new column against all coefficients on `S`. `Msmooth_le_scaled_proj` and `Msmooth_ge_proj_of_gram` sandwich the smoother. Since `I−B_S=((n+1)/n)Msmooth`, rescaling gives the paper’s quadratic-form bound for `R_S`. `Cor2G.bilin_le_of_quad` converts it to the needed cross-term bound. [SpectralDet][sd] · [SpectralCore][sc] · [Part1/Tools][bilin] | The displayed bound for `Δⱼ`, including its positive part and both remainders, is **NOT FOUND**. **160–320 LOC**. This route avoids a new operator-norm spectral decomposition. |
| **C.7. Signal amplitude** | `TS.signal_lower` proves the lower bound on residual signal energy by projecting and zero-padding on the union window. Its statement requires all of `FDClass` and `j0sel`, so extract the proof with just the window `GapSupp`. `colProj_mulVec_mem`, `colProj_orth` and `colProj_least_squares` are available. [Under][under] · [Proj][proj] · [SpectralDet][sd] | **NOT FOUND** for one missing `j*` satisfying both bounds. Choose a maximizer of `|dⱼ αⱼ|`. Use `r ≤ max |dⱼ αⱼ| · ‖t_M‖₁`, `r ≥ (n−1)λₙ‖t_M‖₂²` and `dⱼ ≤ √(n−1)`. These yield both C.7a and C.7b for the same choice, avoiding a separate residual-Gram eigenvector argument. **170–330 LOC**. |
| **C.8–C.10. Two regimes and onset** | `TS.m_ev_pow`, `TS.m_ev_sqrt` and `LX.tendsto_log_div_sqrt_nat` provide the numerical limits. `TS.m_ev_NCond` demonstrates packaging finitely many eventual tests. `TS.under_ratio_signal` compares `S` to `S∪S₀`; that comparison cannot establish that a **single** addition improves. [Threshold][threshold] · [Asymp][asymp] · [Under][under] | Both scalar case proofs and the common `n_C` are **NOT FOUND**. **220–440 LOC**. Take the onset using the deterministic envelopes in A7 lines 616–635 so it is uniform over designs, models and admissible dimension sequences. |

## E. Proposed `Lean/SmcBvs/Thm5/` module plan

These filenames are proposals. Groups in the same wave can be developed independently once their stated inputs are available.

| Wave | Proposed modules | Dependencies | New LOC | Difficulty |
|---|---|---|---:|---|
| 0 | `Statement.lean`, `Records.lean` | Frozen Thm4/ThmS statements. Expose terminal list, stage-prefix populations, visits and launch conventions. | 400–800 | Medium |
| 1 | `Round.lean`, `FirstVisit.lean` | `Records`, Thm4 Invariance. Prove stay, domination, round expectations and first-hit split. | 550–1,000 | High |
| 1 | `RunLaw.lean`, `Weighted.lean` | `Records`, Thm4 stream and FK cores. Use Thm4’s incoming structure bridge when integrated. | 2,200–4,500 from this checkout | Very high |
| 1 | `Measurable.lean`, `OneIsland.lean` | `Records`, posterior/data measurability, ListCatCore and RandomCalibCore. Coordinate shared traversal with `RunLaw`. | 750–1,600 | High |
| 1 | `SelectionInput.lean`, `Scoring.lean` | Thm2, Positive, statement. Covers (IN), T(4–5), list normalization and C1(a). | 220–450 | Medium |
| 1 | `Design.lean`, `ScoreInsert.lean`, `Noise.lean` | Independent C2 foundations. Design uses marginal MGFs, score insertion uses ridge algebra, noise uses the unit-noise product law. | 1,000–2,000 combined | High |
| 2 | `TransferT.lean` | `Round`, `FirstVisit`, `Weighted`, `Records`. T(1–3), including all-stage telescoping and pooling. | 380–750 | High |
| 2 | `ImproveBounds.lean`, `Improve.lean` | `Design`, `ScoreInsert`, `Noise`. C.5–C.10 and simultaneous strict improvement. | 750–1,450 | High |
| 3 | `LargeSample.lean`, `Certificate.lean`, `Visit.lean`, `Proof.lean` | Join the two branches. C1(b), C2(i/i′/ii), guarded delivery, corollary and optional search remark. | 450–900 | Medium–high |

**Five heaviest steps**, in order:

1. **Constructing the concrete FK run.** One stopped stream drives backward draws, resampling, orders and moves. The executable loop interleaves terminal rounds by particle, while the required conditional law is a product over whole records. This is the dependency to reconcile with upstream Thm4 first.
2. **Joint data/calibration/stream measurability.** `B,T,N,L` vary and affect the types or lengths of records. Proving the joint statement once avoids duplicating the fixed-data traversal.
3. **The sharp design event.** The shrinking correlation error and its coefficient enter C.7a. Theorem 2’s `φ/2` output cannot recover the claimed threshold.
4. **The stopped-path estimate in T(3).** The first visit may fall inside any burn-in round. The proof must retain the joint factor `P(visit)` and cover `L=0`, empty transition products and the round-0 entry state.
5. **The improving-addition numerator and amplitude.** C.6 needs a bilinear ridge remainder; C.7 needs two estimates for the *same* missing predictor. The smoother bounds and residual-energy argument above remove most of the new spectral theory.

Two statement details affect reuse. Lean real division gives zero at a zero denominator, whereas A7 assigns infinite odds to an infeasible target. Split large-sample events on feasibility, or encode the exceptional convention explicitly. Also, the appendix’s three sufficient conditions for `(V0)` are marked optional in the manuscript and do not appear in the stated corollary. The variance bridge is needed only if that additional result is included. [A7 conventions and corollary proof][paper] · [Corollary statement][statement]

[paper]: <Manuscript/jrssb_draft/appendix/A7_thm5.tex>
[statement]: <Manuscript/jrssb_draft/sections/04_main_results.tex:547>
[brief]: <Lean/tasks/THM5/BRIEF.md>
[status]: <Lean/tasks/THM4/STATUS.md>
[t4proof]: <Lean/SmcBvs/Thm4/Proof.lean:20>
[rev]: <Lean/SmcBvs/Thm4/ReversibilityCore.lean:1568>
[inv]: <Lean/SmcBvs/Thm4/Invariance.lean:531>
[enter]: <Lean/SmcBvs/Thm4/Invariance.lean:970>
[positive]: <Lean/SmcBvs/Thm4/Positive.lean:99>
[fk]: <Lean/SmcBvs/Thm4/AbstractFeynmanKac.lean:577>
[terminal]: <Lean/SmcBvs/Thm4/AbstractFeynmanKac.lean:2487>
[listcat]: <Lean/SmcBvs/Thm4/ListCatCore.lean:383>
[stream]: <Lean/SmcBvs/Thm4/AbstractStreamCore.lean:297>
[island]: <Lean/SmcBvs/Thm4/Statement.lean:419>
[wc]: <Lean/SmcBvs/Thm4/WorstCase.lean:724>
[random]: <Lean/SmcBvs/Thm4/RandomCalibCore.lean:51>
[meas]: <Lean/SmcBvs/Dist/Dist1/Meas.lean:129>
[integrate]: <Lean/SmcBvs/ThmS/Integrate.lean:79>
[lemmar]: <Lean/SmcBvs/Cor2/LemmaR.lean:142>
[ref]: <Lean/SmcBvs/Cor2G/RefAndTransfer.lean:632>
[closed]: <Lean/SmcBvs/Posterior/ClosedForm.lean:154>
[numaux]: <Lean/SmcBvs/Dist/LemmaX/NumAux.lean:75>
[scoref1]: <Lean/SmcBvs/ThmM/ScoreF1.lean:315>
[freeze]: <Lean/SmcBvs/Thm4/AnalyticHelpers.lean:407>
[order]: <Lean/SmcBvs/Thm4/PosteriorOrderCore.lean:28>
[summaries]: <Lean/SmcBvs/ThmS/Summaries.lean:129>
[select]: <Lean/SmcBvs/ThmS/Proof.lean:64>
[selstmt]: <Lean/SmcBvs/ThmS/Statement.lean:66>
[transfer]: <Lean/SmcBvs/Cor2/LemmaR.lean:376>
[b1]: <Lean/SmcBvs/Design/B1.lean:188>
[ldes]: <Lean/SmcBvs/Design/LDes.lean:137>
[gp]: <Lean/SmcBvs/Cor2G/GenericProb.lean:508>
[f2]: <Lean/SmcBvs/ThmM/LimitsF2.lean:412>
[subexp]: <Lean/SmcBvs/Probability/SubExp.lean:533>
[b2]: <Lean/SmcBvs/Design/B2.lean:342>
[br]: <Lean/SmcBvs/Design/BR.lean:407>
[design]: <Lean/SmcBvs/ThmS/Design.lean:97>
[fddefs]: <Lean/SmcBvs/ThmS/FD/Defs.lean:46>
[lmin]: <Lean/SmcBvs/LinAlg/LambdaMinEig.lean:106>
[ell]: <Lean/SmcBvs/Dist/LemmaX/Ell.lean:29>
[frame]: <Lean/SmcBvs/ThmS/FD/Frame.lean:49>
[prior]: <Lean/SmcBvs/Prior/Lemmas.lean:50>
[sd]: <Lean/SmcBvs/LinAlg/SpectralDet.lean:77>
[wood]: <Lean/.lake/packages/mathlib/Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean:604>
[cm]: <Lean/SmcBvs/Dist/LemmaX/ContrastMarg.lean:22>
[detfacts]: <Lean/SmcBvs/Cor2G/DetFacts.lean:501>
[prod]: <Lean/SmcBvs/Dist/Dist1/Prod.lean:52>
[reduce]: <Lean/SmcBvs/ThmS/Reduce.lean:26>
[contrast]: <Lean/SmcBvs/Dist/LemmaX/Contrast.lean:39>
[fdmain]: <Lean/SmcBvs/ThmS/FD/Main.lean:82>
[condlaw]: <Lean/SmcBvs/Dist/LemmaX/CondLaw.lean:292>
[noise]: <Lean/SmcBvs/Dist/LemmaX/NoiseAux.lean:35>
[chi]: <Lean/SmcBvs/ThmS/FD/Chi.lean:53>
[gauss]: <Lean/SmcBvs/Probability/Gaussian.lean:84>
[noise2]: <Lean/SmcBvs/Dist/LemmaX/NoiseAux2.lean:37>
[good12]: <Lean/SmcBvs/ThmS/FD/GoodG12.lean:53>
[sc]: <Lean/SmcBvs/LinAlg/SpectralCore.lean:464>
[bilin]: <Lean/SmcBvs/Cor2G/Part1/Tools.lean:2166>
[under]: <Lean/SmcBvs/ThmS/FD/Under.lean:311>
[proj]: <Lean/SmcBvs/LinAlg/Proj.lean:139>
[threshold]: <Lean/SmcBvs/ThmS/FD/Threshold.lean:20>
[asymp]: <Lean/SmcBvs/Dist/LemmaX/Asymp.lean:18>
