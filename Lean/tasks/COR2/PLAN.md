# Corollary 2 (`cor:many`) Lean Module Plan & Paper-Step Crosswalk (`Lean/SmcBvs/Cor2/`)

Branch: `lean/cor2` (seeded from `origin/lean/cor2` at `9ae4b5eb`).
Statement sources: `Manuscript/jrssb_draft/sections/04_main_results.tex` l.167–233 (`cor:many`), `sections/03_assumptions.tex` (A9′, A10, A1–A7′), `sections/02_model_method.tex` (`sec:set-cand`, `eq:pseudo`), `Theory_work/Dept/t3/THM3.md` Part A §1.3, `Theory_work/Dept/t1/THM1.md` Part A §1.3.
Proof sources: `Manuscript/jrssb_draft/appendix/A3_thm3.tex` l.569–751 (Lemma `A3:R`, `A3:sec-cor2i`, `A3:sec-cor2ii`) and `A1_thm1.tex` (`A1:sec:cor`).

## 1. Existing Verified Lean Pieces Consumed as Black Boxes

| Existing Lean module | Consumed items | Role in Cor 2 |
|---|---|---|
| `SmcBvs.Model.Data` | `Data`, `Exceptional` | Candidate data sets `D_n^𝒞` and failure convention |
| `SmcBvs.Model.Truth` | `TruthSeq`, `S0`, `mean`, `var`, `sd`, `zeta`, `wz`, `corr`, `beff`, `trueMean`, `rowLaw`, `iidLaw` | Candidate target `(α_𝒞, β^𝒞, σ_𝒞)`, `b^𝒞_j`, `rowLaw`, `iidLaw` |
| `SmcBvs.Posterior.Basic` | `postProb` | Method posterior `Π(· ∣ D_n^𝒞)` |
| `SmcBvs.Hellinger.Basic` | `dH`, `epsN` | Hellinger distance `d_H(f, f₀)` and rate `ε_n` |
| `SmcBvs.Assumptions.Basic` | `GaussianLinearModel`, `Sparsity`, `Dimension`, `SubGaussian`, `NoNearCollinearity`, `BoundedSNR`, `corrMat`, `TruthSeq.signal` | Candidate A1–A6 & A10 |
| `SmcBvs.ThmD.Companion` | `SubGaussianAt`, `NoNearCollinearityAt` | Windowed candidate A4–A5 at `c = C_q M + 1` |
| `SmcBvs.ThmD.Proof` | `thm_th_dist`, `thm_th_dist_window` | Verified Theorem 1 (with size clause & `n₀(M)` companion) |
| `SmcBvs.ThmS.Statement` | `Csel`, `rN`, `tNp`, `nWindow`, `SmallSetFloor`, `BetaMinAt`, `Jsel`, `postModel`, `pip`, `mpm`, `IsHPM`, `OuterExpLE`, `lossExact` | Selection constants, assumptions, summaries, and loss |
| `SmcBvs.ThmS.Proof` | `thm_th_select` | Verified Theorem 2(a)–(b) (including `OuterExpLE` & HPM/MPM) |
| `SmcBvs.Cor2G.Statement` | `covMat`, `candRes`, `stdRes`, `CandidateProjection` | Covariance matrix & projection residual definitions |
| `SmcBvs.Cor2G.DetFacts` | `covMat_posDef`, `CandidateProjection.blp_unique`, `CandidateProjection.var_pos`, `CandidateProjection.px_memLp` | Lemma `A3:R`(o) uniqueness of `(α_𝒞, β^𝒞)` & `Var(x_𝒞) ≻ 0` |
| `SmcBvs.Cor2G.RefAndTransfer` | `gramHn`, `measurable_gramHn`, `Psi3`, `measurable_Psi3`, `Psi3_gramHn`, `Psi3_event` | Measurability of `lossExact` under `P_n'` and `P*` (Lemma `A3:R`(d)) |

## 2. Planned Module Tree under `Lean/SmcBvs/Cor2/`

| Wave | Module | Role & Paper Crosswalk |
|---|---|---|
| 1 (CP1) | `Cor2/Statement.lean` | `candProjectData`, `CandGaussianResidual` (A9′, L-09), and the 3 CP1 main theorems (`cor_many_dist`, `cor_many_dist_window`, `cor_many_select`). Zero `variable` blocks, zero hidden instances. |
| 2 | `Cor2/LemmaR.lean` | **Lemma `A3:R`** (`A3_thm3.tex` l.574–657 & `A1_thm1.tex` `A1:sec:cor` items 1–2): **(o)** uniqueness of `(α_𝒞, β^𝒞)` & `y ∈ L²(Q_n)` & normal equations (`toCandidateProjection`, `blp_unique`); **(a)** `Q_n = tr.rowLaw n` (`rowLaw_eq`), `(Pstar n).map (DnC n) = tr.iidLaw n` (`map_DnC_eq_iidLaw`), `GaussianLinearModel tr (fun n => tr.iidLaw n)` (`toGaussianLinearModel`); **(b)–(c)** `f₀`, `S₀^𝒞`, `b^𝒞_j`, `A10`, `A3`; **(d)** pushforward of failure events (`measure_preimage_le_iidLaw`), measurability of `lossExact` (`Cor2.measurable_lossExact`, via `TS.PD.meas_lossExact` / `Psi3` + `gramHn`), `[0, 1]` bound, `Pstar_prob`, `Integrable` and the real pushforward identity (`integral_map`: `∫ ω, lossExact tr n (DnC n ω) ∂(Pstar n) = ∫ D, lossExact tr n D ∂(tr.iidLaw n) ≤ CE' * rN n` with `CE' = max CE 0`, plus `OuterExpLE`), and HPM/MPM bound via `{ω | 1 / 2 ≤ lossExact tr n (DnC n ω)}` + Markov; **(e) positive** inheritance of candidate A4, A5, A6 from full-model A1, A4, A5, A6 (`full_to_cand_subGaussian`, `full_to_cand_noNearCollinearity`, `full_to_cand_boundedSNR`). |
| 2 | `Cor2/NonVacuity.lean` | Explicit non-vacuity witnesses: 3-predictor Gaussian model with `𝒞 = {1, 2}` (omitted active predictor `x_3` creating omitted-variable bias `β^𝒞 ≠ β^*_𝒞` and `σ_𝒞² > σ_*²`, `|S₀^𝒞| = 1`), plus null-target (`sC = 0`) witness for `cor_many_dist`. |
| 2 (opt) | `Cor2/Counterexamples.lean` | **Lemma `A3:R`(e) negative** (`A3_thm3.tex` l.631–656): concrete constructions showing candidate `A7′(b)` and candidate `A10` do not follow from full-model `A1–A7′`. |
| 3 | `Cor2/Proof.lean` | Final assembly of the 3 byte-identical CP1 mains (`cor_many_dist`, `cor_many_dist_window`, `cor_many_select`), plugging `LemmaR` directly into `thm_th_dist`, `thm_th_dist_window`, and `thm_th_select` as black boxes (`A1:sec:cor` item 3; `A3:sec-cor2i`, `A3:sec-cor2ii` Steps 1–4); item 4 uses `max CE 0` as the common law-independent expectation/rate witness since `thm_th_select` does not export `0 ≤ CE`. |

## 3. Execution Waves
- **Wave 1 (CP1):** Worker W1-CP1 (`claude-opus-5-5`) writes `Cor2/Statement.lean`, `Lean/CP1_cor2.md`, updates `SmcBvs.lean` and `check.sh`. Lead checks locally (`statement_guard.sh --text-only`), hands back for plan review, then pushes and sends CP1 to HQ (copying manager).
- **Wave 2 (Parallel during HQ CP1 review):** W2-LemmaR (`claude-opus-5-5`) builds `Cor2/LemmaR.lean`; W4-NonVacuity (`claude-sonnet-5-5`) builds `Cor2/NonVacuity.lean`; (optional) W5-Counterexamples (`claude-sonnet-5-5`) builds `Cor2/Counterexamples.lean`.
- **Wave 3 (After HQ CP1 sign-off + Wave 2):** W3-Proof (`claude-opus-5-5`) assembles `Cor2/Proof.lean` with byte-identical CP1 headers; lead runs NOTS final-mode `check.sh` + `statement_guard.sh`, CP3 audit, and reports to manager.
