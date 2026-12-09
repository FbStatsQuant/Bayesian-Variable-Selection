# Corollary 3 (`cor:coef`) Lean Module Plan & Paper-Step Crosswalk (`Lean/SmcBvs/Cor3/`)

Branch: `lean/cor3` (seeded from `origin/lean/cor3` at `1e29223c`).
Statement sources: `Manuscript/jrssb_draft/sections/04_main_results.tex` l.354–423 (`cor:coef`), `sections/03_assumptions.tex` (A8, A9′, A10, A4–A7′), `sections/02_model_method.tex` (`sec:set-cand`, `eq:pseudo`), `Theory_work/Dept/cor3/COR3.md` Part A.
Proof sources: `Manuscript/jrssb_draft/appendix/A5_cor3.tex` (`app:cor3`), `Theory_work/Dept/cor3/COR3.md` Part C.

## 1. Existing Verified Lean Pieces Consumed as Black Boxes / Reused Helpers

| Existing Lean module | Consumed items | Role in Cor 3 |
|---|---|---|
| `SmcBvs.Model.Data` | `Data`, `Exceptional`, `xcol`, `yraw`, `xbar`, `ybar`, `dcol`, `sy`, `Xstd`, `ystd` | Candidate data sets `D_n^𝒞` and sample moments |
| `SmcBvs.Model.Truth` | `TruthSeq`, `S0`, `mean`, `var`, `sd`, `zeta`, `wz`, `corr`, `beff`, `trueMean`, `iidLaw` | Candidate target `(α_𝒞, β^𝒞, σ_𝒞)` and population moments |
| `SmcBvs.Posterior.Basic` | `postProb`, `postNum`, `DrawEvent`, `betaOrig`, `sigma2Orig`, `fittedMean` | Exact posterior and original-unit draw map |
| `SmcBvs.Posterior.ClosedForm` | `Aof`, `DS`, `QS`, `nuPost`, `bPost`, `mS`, `slabG`, `likG` | Closed-form conditional posteriors and marginal weights |
| `SmcBvs.Hellinger.Basic` | `dH`, `epsN`, `hellinger`, `phi` | Hellinger distance `d_H(f, f₀)` and rate `ε_n` |
| `SmcBvs.Hellinger.Reduction` | `affA`, `affB`, `affA_le_one`, `affB_le_one`, `hellAff_eq_integral`, `hellinger_sq` | Exact Gaussian affinity identity for Lemma `A5:A` |
| `SmcBvs.Probability.SubExp` | `SubG`, `SubG.lintegral_pow_le` | 4th moment bound under A4 (`A5:M4`) |
| `SmcBvs.LinAlg.LambdaMin`, `LambdaMinEig` | `lambdaMin`, `lambdaMin_eq_min_eigenvalues` | Rayleigh infimum & spectral theorem |
| `SmcBvs.LinAlg.SpectralCore` | `Hmat`, `Qscore`, `Qscore_antitone_cols`, `Msmooth` | Ridge score monotonicity and eigen-bounds (`A5:Q`) |
| `SmcBvs.Design.BR` | `EdesPlus`, `DesConclusions`, `ldes_window`, `qwin` | Design event `𝓔^+_des` for (II-b) Step 2 |
| `SmcBvs.ThmD.Companion` | `SubGaussianAt`, `NoNearCollinearityAt` | Windowed candidate A4–A5 |
| `SmcBvs.ThmS.Statement` | `Csel`, `rN`, `nWindow`, `SmallSetFloor`, `BetaMinAt`, `postModel` | Selection constants, windows, and model posterior |
| `SmcBvs.Cor2G.Statement` | `covMat`, `candRes` | Candidate covariance and projection residual |
| `SmcBvs.Cor2G.DetFacts` | `covMat_posDef`, `CandidateProjection.*` | `Var(x_𝒞) ≻ 0` and BLP properties |
| `SmcBvs.Cor2.Statement` | `candProjectData`, `CandGaussianResidual` | Candidate A9′ |
| `SmcBvs.Cor2.LemmaR` | `toGaussianLinearModel`, `px_memLp`, `var_pos`, `CandGaussianResidual.res_*` | Adapter from A9′ to `TruthSeq` and `iidLaw` |
| `SmcBvs.Cor2.Proof` | `cor_many_dist_window`, `cor_many_select`, `Cor2.pstar_setOf_le` | Black-box inputs for Part (II-a) and Part (II-b) |
| `SmcBvs.Cor2.NonVacuity` | `trOV`, `QOV`, `PstarOV`, `omitted_predictor_witness`, `trNull`, `null_target_witness` | Part II non-vacuity witnesses (`W-OV`, `W-NULL`) |
| `SmcBvs.ThmM.Statement` | `FixedCandA8a`, `FixedCandA8b`, `alphaC`, `betaC`, `sigma2C`, `epsC`, `S0C`, `dH_mis`, `prefixData` | Part I assumptions, target, and `d_H` |
| `SmcBvs.ThmM.PopM0` | `PopA8`, `popCovX_posDef`, `lambdaMin_popCovX_pos`, `integrable_*`, `memLp_*` | Population moments and `Var(x_𝒞) ≻ 0` (`A5:N`(c), `A5:SB`) |
| `SmcBvs.ThmM.PostP` | `BS`, `condMeanV`, `condVarV`, `betaBar`, `KS`, `hatSigmaS`, `hatCSy`, `betaBar_eq`, `ig_moment_one` | Conditional posterior formulas and IG moments (`A5:C`) |
| `SmcBvs.ThmM.LimitsF2` | `Omega0`, `measurableSet_Omega0`, `measure_Omega0`, `tendsto_*` | Strong-law event `Ω₀` and sample-limit lemmas (`A5:SL`) |
| `SmcBvs.ThmM.Proof` | `thm_mis` | Black-box input for Part (I-a) and Part (I-b) |

## 2. Planned Module Tree under `Lean/SmcBvs/Cor3/`

| Wave | Module | Role & Paper Crosswalk |
|---|---|---|
| 1 (CP1) | `Cor3/Statement.lean` | Definitions (`euclidNorm`, `predNorm`, `stdNorm`, `CL`, `mM`, `phiFamily`, `phiN`, `postProbCond`) + 5 CP1 main theorems (`cor_coef_Ia`, `cor_coef_Ib`, `cor_coef_IIa`, `cor_coef_IIa_window`, `cor_coef_IIb`) with `sorry` at CP1. Zero `variable` blocks, zero hidden instances. |
| 1 (CP1) | `Cor3/NonVacuity.lean` | Part I witnesses (`W-P1-NONNULL`, `W-P1-NULL` proving `FixedCandA8a` & `FixedCandA8b`) and Part II wrappers (`W-OV`, `W-NULL` from `Cor2.NonVacuity`). |
| 2 | `Cor3/Norms.lean` | **Lemma `A5:N`(a),(c)** (`A5_cor3.tex` §A.6.1): norm inequalities on `U`, `euclidNorm`/`predNorm`/`stdNorm` equivalence under `PopA8`, plus `phiN_pos` and `phiN_le_lambdaMin`. |
| 2 | `Cor3/Hellinger.lean` | **Lemmas `A5:A`, `A5:V`, `A5:PZ`, `A5:M4`, `A5:HL`, `A5:SB`, `A5:ID`** (`A5_cor3.tex` §A.6.2): deterministic Hellinger lower bounds in coefficient/variance units for sparse sub-Gaussian directions and fixed laws. |
| 2 | `Cor3/PostCond.lean` | **Lemmas `A5:Q`, `A5:C`(i)–(iv)**, mixture bound `(A5:mix)`, exact TV inequality (`|Π(B∣D)-Π(B∣S₀,D)| ≤ 1-Π(S₀∣D)`), and `RnCoef` Markov bound (`A5_cor3.tex` §A.6.3, Step 1 of `(I-b)`, Step 1 of `(II-b)`). |
| 3 | `Cor3/PartIa.lean` | **Proof of (I-a)** (`A5_cor3.tex` §A.6.4): black-box `thm_mis` (conjunct 1) + `A5:ID`. |
| 3 | `Cor3/PartIb.lean` | **Lemma `A5:SL`** + **Proof of (I-b)** (`A5_cor3.tex` §A.6.3–A.6.5): `Omega0` spread bound, `A8(b)` `L²`/Chebyshev centre rate, black-box `thm_mis` (conjunct 1 part ii). |
| 3 | `Cor3/PartIIa.lean` | **Proof of (II-a)** (`A5_cor3.tex` §A.6.6): black-box `cor_many_dist_window` + `A5:HL` + `A5:N`(a) + `phiN_pos`. |
| 3 | `Cor3/PartIIb.lean` | **Proof of (II-b)** (`A5_cor3.tex` §A.6.7): `ldes_window` design event, `λ_min(G_T) ≥ nφ²/4`, Tonelli expectation `E[R_n · 1_𝓔] ≤ C_R`, Markov uniform `O_P(1)`, black-box `cor_many_select` item 1. |
| 4 | `Cor3/Proof.lean` | Final assembly of the 5 byte-identical HQ-signed CP1 mains (`cor_coef_Ia`, `cor_coef_Ib`, `cor_coef_IIa`, `cor_coef_IIa_window`, `cor_coef_IIb`), delegating directly to `PartIa`–`PartIIb`. |
