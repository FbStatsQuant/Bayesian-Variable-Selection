# Checkpoint 1: Corollary 2G statement (Lean)

**Note (2026-12-22).** The eight mains now live in `SmcBvs/Cor2G/Proof.lean`; the family (FG) is in `Part2/Defs.lean` and
`RefAndTransfer.lean` exists. "`sorry` at CP1" and "planned" below are the CP1 record. Every main is proved; the current check of all mains is `REVISION_2026-12.md`.

**SIGNED by HQ (owner delegation), 2026-12-08, at `33887b1f`** (Codex Astra 9/10 MATCH-WITH-LISTED-DEVIATIONS + HQ Fable consultant SIGN WITH CONDITIONS; zero statement changes; `D-G1`–`D-G5`, M1, M2 approved; all three documentation conditions satisfied below).

Task COR2G (owner order 2026-12-08). Task lead: Gemini 4 Neon (high). Branch `lean/cor2g`.
Signed text: `Theory_work/Dept/b1/COR2G.md` §A–§B (verbatim `phase1/PROPOSAL_FINAL.md` §3; ledger rows
L-03 … L-07, L-10, L-28 … L-33, L-43, and Notes 3, 5, 6, 7), SIGNED 2026-12-06 by HQ under owner delegation.
Manuscript statement: `Manuscript/jrssb_draft/sections/04_main_results.tex` (`\label{cor:manyG}`),
`sections/03_assumptions.tex`, and appendix **§A.5 (`A4_cor2g_part{1,2}.tex`)** (`\label{app:cor2g}`, rendered `main.pdf` pp. 147–176).
Lean file: `Lean/SmcBvs/Cor2G/Statement.lean` (8 main declarations; proofs `sorry` at CP1).

**Appendix numbering check (per brief):** HQ's order referred to "§A.5". Verified against
`Manuscript/jrssb_draft/appendix/A_proofs.tex` (`\section{Proofs}\label{app:proofs}`):
`A0_preliminaries.tex` is §A.1, `A1_thm1.tex` is §A.2, `A2_thm2.tex` is §A.3, `A3_thm3.tex` is §A.4, and
`A4_cor2g_part1.tex` (`\subsection{Proof of Corollary~\ref{cor:manyG}}\label{app:cor2g}`) **is §A.5** in the
rendered document (the `A4_` filename prefix is 0-indexed from `A0_preliminaries.tex`). One minor internal draft
note: `A4_cor2g_part1.tex` l.13 says "Part~II is proved in the next subsection", whereas `A4_cor2g_part2.tex` uses
`\subsubsection` (rendering as §A.5.1–§A.5.3 inside §A.5, while `A5_cor3.tex` is §A.6).

## 0. The Lean statements (8 main declarations in `SmcBvs/Cor2G/Statement.lean`)

No `variable` blocks or hidden instances are used; every hypothesis is explicit in every main theorem.

1. `SmcBvs.cor2g_part1_dist` — Part I(i): density contraction for `Π^w` under A9″, A10, candidate A3–A6, (R1), (R2).
2. `SmcBvs.cor2g_part1_select` — Part I(ii): inclusion (a), exact selection in probability (b), deterministic `PIP^w` bound,
   and `P*(HPM^w = MPM^w = S₀^𝒞) → 1` under A9″, A10, `|S₀^𝒞| ≥ 1`, candidate A3–A6, (R1), (R2), A7′^ϰ(a), and A7′(b) for (b).
3. `SmcBvs.cor2g_part2_dist_fg0` — Part II(i) under (FG-0): density contraction for `Π` with `c_H = η c_H^ref`; `γ ∈ (0, 1]` depends only on `(πm1, π0, π1, C0)`.
4. `SmcBvs.cor2g_part2_dist_fgh` — Part II(i) under (FG-H): density contraction for `Π` with `c_H = η c_H^ref`; `γ ∈ (0, 1]` depends only on `C0` (bound before `kH`).
5. `SmcBvs.cor2g_part2_dist_fj` — Part II(i) under (FJ): density contraction for `Π` with `c_H = η c_H^ref`; `γ ∈ (0, 1]` depends only on `μU`.
6. `SmcBvs.cor2g_part2_select_fg0` — Part II(ii) under (FG-0): Thm 2(a) + Thm 2(b) in probability, deterministic PIP bound, `P*(HPM = MPM = S₀^𝒞) → 1`.
7. `SmcBvs.cor2g_part2_select_fgh` — Part II(ii) under (FG-H): same (`K_ε, n_ε` bound before `kH`).
8. `SmcBvs.cor2g_part2_select_fj` — Part II(ii) under (FJ): same.

All 8 declarations are added to `Lean/scripts/check.sh` `MAINS` alongside the 6 existing mains.

## 1. Line-by-line fidelity map

`COR2G.md` line numbers at `9d65963a`. Lean paths under `Lean/SmcBvs/`. `St` = `Cor2G/Statement.lean`.

| # | Signed clause (`COR2G.md` §A–§B) | Lean form | Deviation |
|---|---|---|---|
| 1 | l.39 Setting: `𝒞 = 𝒞_n`, `2 ≤ p = |𝒞| ≤ n^A`, fixed `A ≥ 1` | `tr : TruthSeq`, `tr.p n`, `Dimension tr A`, `(hA : 1 ≤ A)` (`Assumptions/Basic.lean:34`) | `D1` (inherited: `n ≥ 2`, stronger) |
| 2 | l.39–42 Target: best linear predictor `α_𝒞, β^𝒞`, support `S₀^𝒞`, residual variance `σ_𝒞²`, `f₀ = P_{x_𝒞}(dx) φ(y; α_𝒞 + xᵀβ^𝒞, σ_𝒞²)` | `tr.α n`, `tr.β n`, `tr.S0 n`, `tr.σ n`, `tr.Px n`, `dH tr n D S θ v` (`Model/Truth.lean`, `Hellinger/Basic.lean:28`); best linear predictor characterised by `CandidateProjection` (`St`) | **D-G1** (§1.1) |
| 3 | l.43–45 Posterior `Π(· ∣ D_n^𝒞)` with cap `min{p, ⌊n/2⌋}`; `< 2` retained columns or constant response count as failures | `postProb`, `postModel`, `pip`, `mpm`, `IsHPM`, `Exceptional D` (`Posterior/Basic.lean`, `ThmS/Statement.lean`, `Model/Data.lean`) | `D3`, `D-S1`, `D-S2` (inherited) |
| 4 | l.45–46 `ε_n = √(M log n / n)`, `r_n = √(log n / n)`, `b_j^𝒞 = |β_j^𝒞| sd(x_j) / σ_𝒞` | `epsN M n`, `rN n`, `tr.beff n j` (`Hellinger/Basic.lean:32`, `ThmS/Statement.lean:48`, `Model/Truth.lean:63`) | none |
| 5 | l.48–50 Part I setting: fixed `c_w > 0`; deterministic integer `m̄_n` with `s_𝒞 ≤ m̄_n ≤ c_w log n` (for `n` with `s_𝒞 ≤ c_w log n`); `Π^w(· ∣ D_n^𝒞) := Π(· ∣ |S| ≤ m̄_n, D_n^𝒞)` with `PIP^w_j`, `HPM^w`, `MPM^w` | `(cw : ℝ) (hcw : 0 < cw)`, `(mbar : ℕ → ℕ)` with `∀ n, (sC : ℝ) ≤ cw * Real.log n → sC ≤ mbar n ∧ (mbar n : ℝ) ≤ cw * Real.log n`; `postProbCap`, `postModelCap`, `pipCap`, `mpmCap`, `IsHPMCap` (`St`) | none (`postProbCap` equals both conditional probability on `|S| ≤ m` and method run with cap `min(m, K_cap)`) |
| 6 | l.50–53 `ϑ := 1/2 - A(ϰ - 1)`, `r_{n,ϰ} := p^{ϰ - 1} √((log n)^ϰ / n)`, `j₀^ϰ := ⌈(2A+1)s₀ / (1 - 2A(ϰ-1))⌉ + 1` | `thetaKappa`, `rNKappa`, `j0kappa` (`St`). At `ϰ = 1`: `rNKappa n p 1 = rN n` (`n, p ≥ 1`), `j0kappa A 1 k = j0sel A k` | none |
| 7 | l.142 A9″ (L-28): deterministic `𝒞_n`, i.i.d. `(x_{𝒞,i}, y_i)`, `E y² < ∞`, `E ‖x_𝒞‖² < ∞`, `Var(x_𝒞)` nonsingular, `σ_𝒞² > 0` | `CandidateProjection tr Q P` (`St`): `Q_prob`, `law` (`Measure.pi`), `Px_eq`, `y_memLp`, `x_memLp`, `cov_nonsing` (`(covMat tr n).det ≠ 0`), `σ_pos`, normal equations `res_mean_zero`, `res_orth`, `res_var_eq` | **D-G1** (§1.1) |
| 8 | l.141 A10 (L-10): `|S₀^𝒞| ≤ s_𝒞`, fixed integer `s_𝒞 ≥ 0` | `Sparsity tr sC` (`Assumptions/Basic.lean:29`) | none |
| 9 | l.136–138 Candidate A4–A6 (L-04 … L-06) | `SubGaussian tr L`, `NoNearCollinearity tr cψ`, `BoundedSNR tr κbar` (`Assumptions/Basic.lean:41,56,66`) | `D2` (inherited) |
| 10 | l.143 (R1) (L-29): fixed `K ≥ 1`, `E exp(t ε_𝒞 / σ_𝒞) ≤ exp(K² t² / 2)` for all `t ∈ ℝ` | `(hK : 1 ≤ K)` + `SubGaussianResidual tr Q K` (`St`) using `∫⁻` | **D-G2** (§1.1) |
| 11 | l.144 (R2) (L-30): fixed `1 ≤ ϰ < 1 + 1/(2A)`, `∀ c > 0, ∃ n_c, ∀ n ≥ n_c`, `E[(wᵀζ_𝒞)² ε_𝒞²] ≤ ϰ σ_𝒞² Var(wᵀζ_𝒞)` on `|supp w| ≤ c log n` | `(hvk1 : 1 ≤ varkappa) (hvk2 : varkappa < 1 + 1 / (2 * A))` + `BoundedScoreVar tr Q varkappa` (`St`) using `∫⁻` on LHS | **D-G2** (§1.1) |
| 12 | l.145 A7′^ϰ(a) (L-31): A7′(a) with `j₀^ϰ` | `SmallSetFloorKappa tr A varkappa φ` (`St`) with `0 < φ ≤ 1` | `D2` (inherited) |
| 13 | l.139 A7′(a), A7′(b) (L-07) for candidate problem | `SmallSetFloor tr A φ`, `BetaMinAt tr φ Cβ n` (`ThmS/Statement.lean:66,72`); theorem accepts any valid `n_β` | none (stronger: any valid `n_β`, as Thm 2 row 17) |
| 14 | l.63–65 Part I(i): `∃ c_H > 0, M₀` depending only on `(s_𝒞, A, L, c_ψ, κ̄, K, ϰ)` and not on `c_w`, `∀ M ≥ M₀, ∀ n ≥ n₀(M)` (`n₀` may depend on `c_w`), `P*[Π^w{d_H(f, f₀) > ε_n ∣ D_n^𝒞} > n^{-c_H M}] ≤ n^{-c_H M}` | `cor2g_part1_dist`: `∃ cH > 0, ∃ M0 ≥ 1` bound before `cw, mbar, tr, Q, P, M`; `∃ n0` after `M` | **D-G5** (`1 ≤ M0`, equivalent) |
| 15 | l.66–73 Part I(ii): `|S₀^𝒞| ≥ 1`, A7′^ϰ(a), `∃ C_sel(s_𝒞, A, ϰ)` not depending on `c_w`, `∀ C_β > C_sel`: (a) `Π^w(S ⊇ J_n ∣ D_n^𝒞) = 1 - O_P(r_{n,ϰ})`; (b) under A7′(b), `1 - Π^w(S₀^𝒞 ∣ D_n^𝒞) = O_P(r_{n,ϰ})`, `max_j |PIP^w_j - 1{j ∈ S₀^𝒞}| ≤ 1 - Π^w(S₀^𝒞 ∣ D_n^𝒞)`, `P*(HPM^w = MPM^w = S₀^𝒞) → 1`. Onsets depend on `c_w`. | `cor2g_part1_select`: `∃ CselKappa > 0` bound immediately after `(sC, A, varkappa)`; `Kε` bound before `cw, mbar, tr, Q, P`; `nε` bound after `cw, mbar, tr, Q, P` (and `nβ` in (b)); deterministic `pipCap` bound for all `tr, n, m, D` with `¬ Exceptional D`; HPM^w quantified over every tie rule | `D-S1`, `D-S2`, **D-G5** |
| 16 | l.146 (FG-0) (L-32): one candidate `W ∈ {-1, 0, 1}` with fixed positive probs; given `W`, `(X_G, y)` jointly Gaussian with common positive-definite covariance, `E[X_G ∣ W] = b₀ + b₁ W`, `E[y ∣ W] = m(W)`, `{max m - min m}/τ ≤ C₀` | `FamilyFG0 tr Q πm1 π0 π1 C0` (`St`), with `(hπm1 : 0 < πm1) (hπ0 : 0 < π0) (hπ1 : 0 < π1) (hπsum : πm1 + π0 + π1 = 1) (hC0 : 0 ≤ C0)` | **D-G3** (§1.1) |
| 17 | l.148, 153 (FG-H) (L-43, Note 5): `x_𝒞 ~ N(m_n, Σ_n)` nonsingular; omitted factor `H` with fixed number of levels independent of `x_𝒞`; `y ∣ (H, x_𝒞) ~ N(c(H) + dᵀx_𝒞, τ²)` with `τ > 0`; `{max c - min c}/τ ≤ C₀` over levels of positive prob; probs, `c, d, τ, m_n, Σ_n` may vary with `n` | `FamilyFGH tr Q kH C0` (`St`); `μH, c, d, τ, mn, Ln` existentially quantified inside `∀ n`; range bound restricted to `0 < μH {l₁}` and `0 < μH {l₂}` | none |
| 18 | l.147 (FJ) (L-33): `x_𝒞 ~ N(m_n, Σ_n)` nonsingular; `U = ε_𝒞 / σ_𝒞` independent of `x_𝒞` with fixed law (independent of `n`): mean 0, variance 1, bounded density, bounded support, nonsingular `Cov(U, U²)` | `IsFJResidualLaw μU` + `FamilyFJ tr Q μU` (`St`) | none |
| 19 | l.78–82 Part II(i): `M₀, c_H^ref` constants of Thm D; `∃ γ ∈ (0, 1]` depending only on `(πm1, π0, π1, C₀)` in (FG-0), on `C₀` in (FG-H), or on `μU` in (FJ); `∀ η < γ, ∀ M ≥ M₀`, all large `n`, `P*[Π{d_H(f, f₀) > ε_n ∣ D_n^𝒞} > n^{-c_H M}] ≤ n^{-c_H M}`, `c_H = η c_H^ref` | `cor2g_part2_dist_fg0`, `cor2g_part2_dist_fgh`, `cor2g_part2_dist_fj` (`St`); `∃ γ ∈ (0, 1]` bound before all other parameters (including `kH` in `_fgh`) and before `IsThm1DistConst sC A L cψ κbar cHref M0` | **D-G4**, **D-G5** (§1.1) |
| 20 | l.83–86 Part II(ii): `|S₀^𝒞| ≥ 1`, candidate A7′(a), `C_β > C_sel(s_𝒞, A)`: Thm S(a) with `S₀^𝒞, b_j^𝒞`; under candidate A7′(b), `1 - Π(S₀^𝒞 ∣ D_n^𝒞) = O_P(r_n)`, PIP bound, `P*(HPM = MPM = S₀^𝒞) → 1` | `cor2g_part2_select_fg0`, `cor2g_part2_select_fgh`, `cor2g_part2_select_fj` (`St`), with Thm 2's `Csel sC A`, `nWindow tr sC A L cψ`, `Kε, nε` bound before the law (and before `kH` in `_fgh`), plus deterministic `J_n = ∅` and PIP clauses | `D-S1`, `D-S2`, **D-G5** |
| 21 | l.74–76, 87–108 Commentary ("What `ϰ > 1` costs", "Limits of Part II", Remarks 1–5) | not encoded in main theorems (remarks / commentary, not hypotheses or theorem clauses; see §2) | scope (as Thm 2 row 28) |

### 1.1 Deviations, complete list

Inherited from Thm 1 / Thm 2 (already signed by HQ):
- **D1:** `Dimension` (`2 ≤ p ≤ n^A`) required for `n ≥ 2` only (stronger theorem).
- **D2:** `lambdaMin` is the Rayleigh infimum (proved equal to least eigenvalue for symmetric matrices).
- **D3:** Bayes-formula posterior pointwise in the data; closed forms proved (`post_model_eq`).
- **D-S1:** `P*` is outer measure (`P n`), and `P*(HPM = MPM = S₀^𝒞) → 1` is stated as outer probability `≤ ε` of the failure event (implies inner/ordinary probability `≥ 1 - ε`).
- **D-S2:** HPM / HPM^w "any tie rule" is encoded by quantifying over every function returning a maximiser on non-exceptional data sets.

New for Corollary 2G (none weakens the signed text):
- **D-G1 (`CandidateProjection`, A9″):** The best linear predictor `(α_𝒞, β^𝒞, σ_𝒞)` is characterised by the normal equations `E[ε_𝒞] = 0`, `E[x_j ε_𝒞] = 0`, `E[ε_𝒞²] = σ_𝒞²` with `σ_𝒞 > 0`, `y, x_j ∈ L²(Q n)`, and `(covMat tr n).det ≠ 0`. Under finite second moments and nonsingular `Var(x_𝒞)`, this is mathematically equivalent to the unique `argmin` definition of `eq:pseudo`.
- **D-G2 (lower Lebesgue integrals in (R1) and (R2)):** `SubGaussianResidual` (R1) and the LHS of `BoundedScoreVar` (R2) use `∫⁻` on nonnegative integrands (Decision L-4), so non-integrable quantities evaluate to `∞` rather than Bochner's default `0`. Equivalent on integrable variables; prevents silent weakening.
- **D-G3 (`FamilyFG0` encoding):** Required for `n ≥ 2` (matching `D1` so `2 ≤ tr.p n` ensures `Fin (tr.p n)` is nonempty even if `tr.p 0 = 0`; weaker hypothesis ⇒ stronger theorem). The three cell values `-1, 0, 1` are indexed by `Fin 3` (`fg0Code = ![-1, 0, 1]`), making every `m : Fin 3 → ℝ` automatically measurable. The conditional variance `τ²` of `y` given `(W, X_G)` for common positive-definite covariance `Σ = L Lᵀ` (`L.det ≠ 0`) is written directly by the Schur-complement identity `(((L * Lᵀ)⁻¹) j0 j0)⁻¹`, which is exact and avoids baking Step 1 of the proof into the hypothesis.
- **D-G4 (`IsThm1DistConst` in Part II(i)):** Part II(i) quantifies universally over every pair `(cHref, M0)` satisfying Theorem 1's density contraction statement (`IsThm1DistConst`), which is inhabited by `thm_th_dist_density` and `thm_th_dist`. This avoids exposing proof-internal definitions while strictly covering Theorem 1's constants.
- **D-G5 (split into 8 mains + quantifier strengthenings):** Splitting Part II into three family-specific theorems per subpart enforces the exact signed dependence of `γ ∈ (0, 1]` (only `(πm1, π0, π1, C₀)` in (FG-0), only `C₀` in (FG-H), only `μU` in (FJ)). In Part I(i), `1 ≤ M0` is equivalent (`max 1 M0`); in Part I(ii), `0 < CselKappa` is equivalent (`max 1 CselKappa`), `Kε` is bound before `c_w, mbar` and the law (stronger), any valid `n_β` is accepted (stronger), and the deterministic `pipCap` bound holds unconditionally on all non-exceptional data sets (stronger). In Part II(ii) (supported by `COR2G.md` Prop 4.3 and Prop 5.1), `Kε` and `nε` are law-free (and chosen before the number of levels `kH` in `(FG-H)`), and the starting indices are displayed explicitly as `max (nWindow tr sC A L cψ) nε` in (a) and `max (nWindow tr sC A L cψ) (max nβ nε)` in (b) (stronger; matches Theorem 2's unfolded `O_P` form and Remark 4).

## 2. Ledger Note 7 non-claims (explicit verification)

Per `Theory_work/LEDGER.md` Note 7 (HQ ruling under owner delegation, 2026-12-06 / extended 2026-12-07) and
`COR2G.md` §A:

| Non-claim | Source | Verified ABSENT in `Cor2G/Statement.lean` |
|---|---|---|
| 1. **No model-size clause** `|S| > |S₀^𝒞| + C₁ M` in Part I(i) or Part II(i) | LEDGER Note 7; `04_main_results.tex` l.315 | `cor2g_part1_dist` and `cor2g_part2_dist_{fg0,fgh,fj}` use the density-only event `epsN M n < dH tr n D S θ v` (no size disjunct). |
| 2. **No expectation bound** `E*{1 - Π(S₀^𝒞 ∣ D_n^𝒞)} ≤ C_E r_n` in Part I(ii)(b) or Part II(ii)(b) | LEDGER Note 7; `COR2G.md` Remark 4 | `OuterExpLE` does not appear anywhere in `Cor2G/Statement.lean`; selection is in probability only (`O_P(r_{n,ϰ})` / `O_P(r_n)`). |
| 3. **No rate for `P*(HPM = MPM = S₀^𝒞)`** (no `≥ 1 - 2 C_E r_n`) in Part I(ii)(b) or Part II(ii)(b) | LEDGER Note 7; `04_main_results.tex` l.316 | `cor2g_part1_select` and `cor2g_part2_select_{fg0,fgh,fj}` state only the limit `P*(HPM = MPM = S₀^𝒞) → 1` (`∀ ε > 0, ... ≤ ENNReal.ofReal ε`). |
| 4. **Part I makes no claim about the uncapped posterior `Π`** (`PIP_j`, `HPM`, `MPM`, or `Π(|S| > m̄_n ∣ D_n^𝒞)`) | `COR2G.md` §A Part I preamble | `cor2g_part1_dist` and `cor2g_part1_select` refer exclusively to `postProbCap`, `postModelCap`, `pipCap`, `mpmCap`, `IsHPMCap`. |
| 5. **Remark 5 items are not hypotheses** (local `n^{-1/2}` departures, 4th-moment (FG), wider (FG)) | `COR2G.md` §A Remark 5 | Part II states only the three credited families `(FG-0)`, `(FG-H)`, `(FJ)` (the internal family `(FG)` will live in the proof modules, not the statement). |

## 3. Non-vacuity check (explicit nontrivial non-Gaussian witnesses)

**Proved in Lean on 2026-12-23:** `SmcBvs/Cor2G/NonVacuity.lean` (O1 of `REVISION_2026-12.md`). `part1_witness`, `fg0_witness`,
`fgh_witness` and `fj_witness` show that all hypotheses of the mains hold together, for all constants in their ranges
(`s_𝒞 ≥ 1`; for (FG-0) with the cell weights `(1/3, 1/3, 1/3)`). The eight `*_applies` theorems apply each main to its
witness. The laws are the ones below with slope `b = √κ̄` and, in Part II, means scaled by `C₀`; for (FJ) every allowed `μU`.
`isFJResidualLaw_unif` shows
that the uniform law on `[-√3, √3]` is allowed, and `fj_dist_unif`, `fj_select_unif` use it. The cap is `m̄_n = ⌊c_w log n⌋`.
The residuals in (FG-0) and (FG-H) are non-Gaussian when `C₀ > 0`. The step left open here, A4 for the three-level candidate, holds with `L = 1` (`cosh_three_le`: `(1 + 2 cosh s)/3 ≤ exp(s²/3)`).
The list below is the CP1 record.

Every declaration is non-vacuous with a genuine non-Gaussian residual:
- **Part I (`cor2g_part1_dist`, `cor2g_part1_select`):** `p = 2`, `x ~ N(0, I₂)` (`L = 1, c_ψ = 1, φ = 1`), `β^𝒞 = (1, 0)` (`s₀ = s_𝒞 = 1, κ̄ = 1`), independent Rademacher residual `ε_𝒞 ∈ {-1, 1}` (`σ_𝒞 = 1, K = 1, ϰ = 1`), `c_w = 1`, `m̄_n = min 2 ⌊log n⌋`.
- **Part II (FG-0):** `p = 2`, `W ∈ {-1, 0, 1}` uniform `(1/3, 1/3, 1/3)`, `X_G ∣ W ~ N(0, 1)`, `y ∣ (W, X_G) ~ N(W² + X_G, 1)` (`τ = 1, m = (1, 0, 1), C₀ = 1`); residual `ε_𝒞 = (W² - 2/3) + e` is non-Gaussian and depends on `W`.
- **Part II (FG-H):** `p = 2`, `x ~ N(0, I₂)`, omitted fair coin `H ∈ {0, 1}` independent of `x`, `y ∣ (H, x) ~ N(c(H) + x₁, 1)` with `c(0) = -1, c(1) = 1` (`τ = 1, C₀ = 2`).
- **Part II (FJ):** `p = 2`, `x ~ N(0, I₂)`, `y = x₁ + U` with `U ~ Uniform[-√3, √3]` independent of `x` (`M_f = 1/(2√3)`, `c_U = √3`, `det Cov(U, U²) = 4/5 ≠ 0`).

## 4. Independent fidelity read (Codex Astra)

Astra 6.2 (`codex`, `gpt-6.2-astra`, `reasoningEffort: high`), given only `COR2G.md` §A–§B, `LEDGER.md` Note 7,
manuscript §3–§4 and §A.5 (`A4_cor2g_part1/2.tex`, `main.pdf`), and the Lean source files (not this map), at commit `8b49ac44`.

- **Verdict: MATCH-WITH-LISTED-DEVIATIONS — 9/10.**
- **Blocking findings:** None. All 8 declarations elaborate cleanly under Lean 4.35.0-rc2 (zero errors; 8 `sorry` warnings, one per main). All 12 clause groups and all Note 7 non-claims marked **Match**. Non-vacuity confirmed across all 8 declarations with explicit non-Gaussian witnesses. Rendered appendix numbering confirmed as **§A.5** (`A.5. Proof of Corollary 2G`; Part II is §A.5.1–§A.5.2; `A4_cor2g_part1.tex` l.13 "next subsection" is imprecise).
- **Minor findings (lead resolution):**
  - **M1 (existential `CselKappa`):** Frozen §A states "There is a constant $C_{\rm sel}(s_{\mathcal C}, A, \varkappa)$, not sharp and not depending on $c_w$" without printing a formula; the existential binder matches §A literally, and our planned proof (`Part1/Select.lean`, using `p1_CselKappa` in `Part1/Defs.lean`) will witness it with the exact appendix §3.1 formula. Approved by HQ at CP1 sign-off.
  - **M2 (Remark 4 transfer formula / Part I window `c = c_w + s_𝒞`):** Remarks 3–4 are remarks rather than main clauses of §A (matching Thm 2 CP1 scope S1). Approved by HQ at CP1 sign-off; the planned `RefAndTransfer.lean` module will prove the Remark 4 transfer internally.

## 5. Build record

- 2026-12-08, Lean 4.35.0-rc2 single-file elaboration check of `Lean/SmcBvs/Cor2G/Statement.lean` against cached oleans (during Astra read at `8b49ac44`): **PASS**, zero errors, exactly 8 `declaration uses 'sorry'` warnings (the 8 main theorems).
- 2026-12-09, NOTS warm-seed + `check.sh --allow-sorry` job **`3157493`** (`smclean-cor2g-cp1`, 16 cores on `bb2u18c1`, `/scratch/fb31/smc_lean/cor2g/`, commit `8b49ac44`, log `/scratch/fb31/smc_lean/logs/cor2g-cp1-3157493.out`): **COMPLETED (exit 0, elapsed `01:59:14`, finished `2026-12-09T00:54:18-06:00`)**:
  - Single-file `lake env lean SmcBvs/Cor2G/Statement.lean`: exit 0, zero errors, 8 `sorry` warnings (one per Cor 2G main).
  - `check.sh --allow-sorry`: `Build completed successfully (9026 jobs)`, `sorry: 8` (`SmcBvs/Cor2G/Statement.lean` only), `admit: 0`, `native_decide: 0`, `axiom: 0`, `CHECK PASSED (checkpoint mode: sorries reported above)`.
  - `#print axioms`: all 6 existing mains (`thm_th_dist*`, `thm_th_select`, `cor_fixed_effects`) depend only on `[propext, Classical.choice, Quot.sound]`; all 8 Cor 2G mains (`cor2g_part1_{dist,select}`, `cor2g_part2_{dist,select}_{fg0,fgh,fj}`) depend only on `[propext, sorryAx, Classical.choice, Quot.sound]`.
- 2026-12-09, NOTS **FINAL-mode** `Lean/scripts/check.sh` (without `--allow-sorry`), Slurm job **`3160397`** (`smclean-cor2g-q`, 16 cores on `bc11u27n3`, commit `7c9fbea3`, log `/scratch/fb31/smc_lean/cor2g_q/logs/003_check_final.log`; re-verified at final HEAD in `/scratch/fb31/smc_lean/logs/cor2g-final-3160397.log`): **COMPLETED (exit 0, `2026-12-09T04:42:41`–`05:06:18-06:00`)**:
  - `Lean/SmcBvs/Cor2G/Statement.lean` (lines 1–223) and all 8 `theorem cor2g_*` headers in `Lean/SmcBvs/Cor2G/Proof.lean` verified **byte-identical** to signed CP1 `33887b1f` (zero `variable` blocks, zero hidden instances).
  - `== 1. build`: `Build completed successfully (9049 jobs).`
  - `== 2. source audit (comments stripped)`: `sorry: 0`, `admit: 0`, `native_decide: 0`, `axiom: 0`.
  - `== 3. axiom audit`: **all 14 `MAINS`** (`SmcBvs.thm_th_dist`, `SmcBvs.thm_th_dist_window`, `SmcBvs.thm_th_dist_density`, `SmcBvs.thm_th_dist_window_density`, `SmcBvs.thm_th_select`, `SmcBvs.cor_fixed_effects`, `SmcBvs.cor2g_part1_dist`, `SmcBvs.cor2g_part1_select`, `SmcBvs.cor2g_part2_dist_fg0`, `SmcBvs.cor2g_part2_dist_fgh`, `SmcBvs.cor2g_part2_dist_fj`, `SmcBvs.cor2g_part2_select_fg0`, `SmcBvs.cor2g_part2_select_fgh`, `SmcBvs.cor2g_part2_select_fj`) depend **only** on `[propext, Classical.choice, Quot.sound]`.
  - `== result`: **`CHECK PASSED (final mode)`**.
