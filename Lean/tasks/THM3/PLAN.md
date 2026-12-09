# Theorem 3 (`thm:mis`) Lean Module Plan & Paper Crosswalk (`Lean/SmcBvs/ThmM/`)

Target: `Manuscript/jrssb_draft/sections/04_main_results.tex` l.133–157, `appendix/A3_thm3.tex` l.1–513, `Theory_work/Dept/t3/THM3.md`.
Branch: `lean/thm3` (seeded at `9ae4b5eb`).

## 1. Existing Verified `SmcBvs` & Mathlib Inputs Consumed

| Input (paper §A.3) | Existing Lean module / Mathlib theorem | Consumed declarations & role in `ThmM` |
|---|---|---|
| Raw data, standardisation, models | `SmcBvs.Model.Data`, `Prior.ModelPrior`, `Prior.Slab`, `Posterior.Basic`, `Hellinger.Basic`, `ThmS.Statement` | `Data`, `xcol`, `yraw`, `smean`, `ssd`, `xbar`, `ybar`, `dcol`, `sy`, `Xstd`, `ystd`, `retained`, `pret`, `Exceptional`, `Omega`, `wPrior`, `capK`, `modelPrior`, `postProb`, `postModel`, `pip`, `mpm`, `IsHPM`, `fittedMean`, `sigma2Orig`, `phi`, `hellinger` |
| **(I-1)** Completed square | `SmcBvs.LinAlg.SpectralCore` | `Hmat`, `slabMean`, `Qscore`, `J_eq_Qscore_add`, `Qscore_nonneg`, `posDef_Hmat` |
| **(I-2)** Closed form of posterior | `SmcBvs.Posterior.ClosedForm`, `Posterior.Conjugacy`, `Posterior.GaussInt` | `Aof`, `DS`, `QS`, `nuPost`, `bPost`, `mS`, `slab_lik_lintegral`, `inner_u`, `igMeasure`, `cond_law_integral`, `joint_lintegral`, `postNum_univ_pos_lt_top`, `lem_IGint`, `lem_IGint_lintegral`, `igDens_integral`, `lintegral_exp_neg_quad_shift` |
| **(I-3)** Smoother & determinant | `SmcBvs.LinAlg.SpectralCore`, `SpectralDet`, `Proj`, `LambdaMinEig` | `Msmooth`, `Dfac`, `colSub`, `colProj`, `Qscore_eq_dot`, `Msmooth_posSemidef`, `Msmooth_le_scaled_proj`, `Qscore_ge_proj`, `Msmooth_ge_proj_of_lambdaMin`, `one_sub_Msmooth_le_of_lambdaMin`, `Dfac_eq_prod`, `one_le_f`, `f_le`, `one_le_Dfac`, `Dfac_le_pow_card`, `Dfac_empty`, `le_lambdaMin_iff` |
| **(I-4)** Posterior summaries | `SmcBvs.ThmS.Summaries` | `TS.postProb_model_sub_le`, `TS.hpm_mpm_of_half` |
| **Lemma `A3:H`** Hellinger bound | `SmcBvs.Hellinger.Reduction` | `hellinger_sq_le` (`d_H² ≤ (v₁/v₂ - 1)² + E_x[min 1 (Δ²/(4v₂))]`, combined with `min_le_right`) |
| **(I-5)** Strong law of large numbers | Mathlib `Mathlib.Probability.StrongLaw` | `ProbabilityTheory.strong_law_ae_real` (for `F2`: **L¹ (integrability)** of `1, x_j, y, x_j x_l, x_j y, y²` via Cauchy–Schwarz from `x_j, y ∈ L²` under A8(a); no 4th-moment requirements) |
| **(I-6)** Hartman–Wintner LIL | **In-house in `ThmM/LILCore.lean`** | Checked Mathlib at rev `065356127b1d`: no LIL theorem exists in `Mathlib/Probability/`. Formalising sharp upper Hartman–Wintner LIL (`~800–1500` lines) via **de Acosta's finite-variance truncation** (`E Σ_n |W_n| 1{|W_n| > τ√(n/LLn)} / √(n LLn) ≤ C·E W²/τ`, then Kronecker — NOT `Σ P(|W| > c√(n/LLn)) < ∞`, which is false under `E W² < ∞` alone) + Taylor `e^u` + elementary Doob exponential maximal inequality + geometric blocks + Borel–Cantelli. Handles `ς = 0` without dividing by `ς` and exposes the direct eventual `δ`-bound (avoiding unbounded real `limsup` traps). Fallback policy (only after escalating to HQ if de Acosta genuinely stalls): `o(n log n)` bound `‖Σ Z_i u_i‖² = o(n log n)` a.s. via `√i` truncation + 4th-moment dyadic maximal bound + Borel–Cantelli (`thm_mis` stays byte-identical). |

## 2. Module Tree under `Lean/SmcBvs/ThmM/`

| Layer | Module | Paper section (`A3_thm3.tex`) | Key declarations |
|---|---|---|---|
| Statement | `ThmM/Statement.lean` | `04_main_results.tex` l.133–157, A8(a)–(b) | `prefixData`, `popMeanX`, `popMeanY`, `popCovX`, `popCovXY`, `popVarY`, `popRisk`, `popRiskInf`, `betaC`, `alphaC`, `sigma2C`, `epsC`, `S0C`, `expectedLogScore`, `gaussLinearLaw`, `IsUniqueLogScoreMax`, `dH_mis`, `FixedCandA8a`, `FixedCandA8b`; `thm_mis` (`sorry` at CP1) |
| 0 | `ThmM/LILCore.lean` | Input `(I-6)` (~800–1500 lines) | `kronecker_nonneg`, `exp_taylor_upper`, `doob_exp_maximal`, `hartman_wintner_upper_lil`, `hartman_wintner_upper_eventually` |
| 0 | `ThmM/ScoreF1.lean` | Lemma `A3:F1` (l.203–236) & eq. `A3:rss` | `IsRegular`, `rssRaw`, `rssStd`, `rssRaw_eq_sy_sq_mul_rssStd`, `lemma_F1_o/i/ii/iii` |
| 0 | `ThmM/PostP.lean` | Lemma `A3:P` (l.123–151) & `A3:H` (l.331–354) | `ig_moment_one`, `ig_moment_two`, `ig_variance`, `lemma_H`, `postProb_slice_hellinger_le`, `betaBar_eq` |
| 1 | `ThmM/PopM0.lean` | Lemma `A3:M0` (l.153–201) | `popCovX_posDef`, `popGamma_posDef`, `lemma_M0_a/b/c/d/e` (`IsUniqueLogScoreMax`) |
| 2 | `ThmM/LIL.lean` | Lemma `A3:L` (l.433–457) | `lemma_L` (`Ω₁`, `P Ω₁ = 1`, `‖Z_Sᵀ u‖² ≤ 2 (V + 1) n log log n`) |
| 2 | `ThmM/LimitsF2.lean` | Lemma `A3:F2` (l.246–295) | `Omega0`, `lemma_F2_lim`, `lemma_F2_a/b/c` |
| 3 | `ThmM/PartII.lean` | §`A3:sec-ii` (l.297–320) | `thm_mis_partII` (on `Ω₀`: `Π(S ⊇ S₀^𝒞 | D_n) → 1`) |
| 3 | `ThmM/PartI.lean` | §`A3:sec-i` (l.329–429) | `thm_mis_partI_of_partII` (on `Ω₀`, one null set for all `ε > 0`: `Π(d_H > ε | D_n) → 0`) |
| 3 | `ThmM/PartIII.lean` | §`A3:sec-iii` (l.459–509) | `thm_mis_partIII` (on `Ω₀ ∩ Ω₁`: `Π(S₀^𝒞 | D_n) → 1`, eventually `MPM = S₀^𝒞`, unique `HPM = S₀^𝒞`) |
| Final | `ThmM/Proof.lean` | Final assembly | `SmcBvs.thm_mis` (signature byte-identical to signed CP1 `Statement.lean`) |
