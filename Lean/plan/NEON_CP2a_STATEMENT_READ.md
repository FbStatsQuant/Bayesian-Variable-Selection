# CP2a Statement-Fidelity Review

**Verdict:** `MATCH-WITH-MINOR-GAPS` (0 BLOCKING, 2 MINOR, 4 NOTE)  
**Score:** **9.3 / 10**  
**Reviewer:** Neon partner (read-only statement & definition fidelity audit; proofs not reviewed)  
**Target commit:** `2f95b8a8` (branch `lean/thm1`)  
**Sources:** `[P1]` (`PROOF_v3.tex` l.60–151), `X.md` (`Theory_work/Wave3/W3-DIST/lemmas/X.md`), `Lean/DECISIONS.md` (L-8).

---

## 1. Module 1: `Prior/Lemmas.lean`

**Definitions checked:** `qPrior` (`:23` = $\binom{p}{k}w(k)$), `WK` (`:26` = $\sum_{k\le K} q_k$, matching `varpi` by `rfl`), `RPrior` (`:232` = $\binom{p-s_0}{j}w(s_0+j)/w(s_0)$). All match `[P1]` verbatim.

| Lean theorem (`Prior/Lemmas.lean`) | Source item | Verdict | One-line reason |
|---|---|---|---|
| `lem_prior_a_sum` (`:147`), `lem_prior_a_WK` (`:157`) | `[P1] lem:prior(a)` (l.115) | **WEAKER** | Proves $\sum_{k=0}^p q_k = 1$ and $\frac12 = w(0) \le W_K \le 1$ (under `1 ≤ p`), omitting only the unused Beta-function identity $w(k) = B(1+k,2p-k)/B(1,p)$ (see N1). |
| `lem_prior_b` (`:170`) | `[P1] lem:prior(b)` (l.116) | **MATCH** | Cleared-denominator form $w(k+1)(2p-k-1) = w(k)(k+1)$ for `1 ≤ p`, `k ≤ p - 1`; equivalent to the ratio form since both denominators are positive. |
| `lem_prior_c_tail` (`:175`) | `[P1]` proof of `lem:prior(c)` tail line (l.128); `X.md` §4 (l.141) | **MATCH** | Exact $\sum_{m < k \le p} q_k \le 2^{-m}$ for `1 ≤ p`, `m : ℕ`; directly serves `X.md` §4's prior ratio $R_m$. |
| `lem_prior_c` (`:193`) | `[P1] lem:prior(c)` (l.117) | **MATCH** | Exact $\sum_{m < k \le K}\binom{p}{k}\varpi(k) \le 2^{1-m}$ for `m : ℕ` (for `m < 0` in $\mathbb Z$, $2^{1-m} > 1$ is trivial; size-sum form bridges easily to `Omega D`, see N2). |
| `lem_prior_d` (`:212`) | `[P1] lem:prior(d)` (l.118) | **MATCH** | Exact $\frac12(2p)^{-s_0} \le \varpi(s_0)$ under `1 ≤ p`, `s0 ≤ capK n p`. |
| `lem_prior_e` (`:351`) | `[P1] lem:prior(e)` (l.119) | **MATCH** | Exact chain $\binom{p-s_0}{j}\frac{w(s_0+j)}{w(s_0)} \le 2\binom{s_0+j}{j}2^{-j} \le 2(j+1)^{s_0}2^{-j}$ for `1 ≤ j`, `s0 + j ≤ p`. |
| `wPrior_ratio_le` (`:368`) | `X.md` §3 Step 4 (l.125) | **MATCH** | Exact $w(k) \le 2p\,w(k+1)$ for `k + 1 ≤ p`; directly serves the Step 4 induction over $|S'| - |S|$. |

---

## 2. Module 2: `Posterior/Conjugacy.lean`

**Definitions checked:** Uses `igDens` from `Prior/Slab.lean` (verified at CP1).

| Lean theorem (`Posterior/Conjugacy.lean`) | Source item | Verdict | One-line reason |
|---|---|---|---|
| `lem_IGint` (`:22`) | `[P1] lem:IGint` (l.83–85) | **MATCH** | Exact Bochner integral $\int_0^\infty v^{-a-1}e^{-b/v}\,dv = \Gamma(a)b^{-a}$ for `0 < a`, `0 < b`. |
| `lem_IGint_lintegral` (`:44`) | `[P1] lem:IGint` (`lintegral` form) | **MATCH** | Exact `∫⁻` counterpart matching `Posterior/Basic.lean`'s `postNum`. |
| `igDens_integral` (`:56`) | Normalisation of $\IG(a,b)$ | **MATCH** | Exact $\int_0^\infty \text{igDens}(a,b,v)\,dv = 1$ for `0 < a`, `0 < b`. |

---

## 3. Module 3: `Probability/ChiSquare.lean`

**Definitions checked:**
- `ChiSqMgf X μ r` (`:172`): `∀ u < 1/2, mgf X μ u = (1 - 2u)^{-r/2}`. Matches L-8; since RHS $> 0$, equality automatically rules out Bochner-0 non-integrability (`ChiSqMgf.integrable`, `:182`), and handles $r = 0$ ($\chi^2_0 \equiv 0$).
- `ChiSqMgfLe X μ r` (`:177`): `nonneg` a.e., explicit `integrable` on `[0, 1/2)`, and `mgf ≤ (1 - 2u)^{-r/2}` on `[0, 1/2)`. Matches L-8 and avoids the Bochner-0 trap.
- `GammaMgf X μ ν` (`:287`): `∀ u < 1, mgf X μ u = (1 - u)^{-ν}`. Matches $\text{Gamma}(\nu, 1)$ (rate 1); automatically implies integrability (`GammaMgf.integrable`, `:325`).

| Lean theorem (`Probability/ChiSquare.lean`) | Source item | Verdict | One-line reason |
|---|---|---|---|
| `subGamma_right` (`:109`), `subGamma_left` (`:130`), `_ennreal` (`:153, :159`) | `X.md` (F1) proof mechanism (l.27) | **MATCH** | Exact generic sub-gamma Chernoff right/left tails (`0 < v`, `0 ≤ c`, `0 < x`). |
| `lem_chi_a` (`:200`) | `[P1] lem:chi(a)` (l.142) = `X.md` (F2) (l.28) | **STRONGER** | Exact bound $P(X \ge 2d\log 2 + 4x) \le e^{-x}$ for `r ≤ d`, `0 ≤ x`, generalised to one-sided `ChiSqMgfLe` (serves both `X.md` §2 (N2) and §6 $\theta$-step, including $r = d = 0$). |
| `laurentMassart_upper` (`:261`), `laurentMassart_lower` (`:272`) | `X.md` (F1) at $\nu = N/2$ (l.27) | **MATCH** | Exact Laurent–Massart upper/lower tails for `1 ≤ N`, `ChiSqMgf X μ N`, `0 < x`; directly serves `X.md` §2 (N1) ($N = n - 1 \ge 1$, $t > 0$). |
| `mgf_gammaMeasure` (`:291`) | `Gamma(ν, 1)` mgf (`X.md` l.27) | **MATCH** | Exact `mgf id (gammaMeasure ν 1) u = (1 - u)^{-ν}` for `0 < ν`, `u < 1`, confirming rate-1 parameterisation. |
| `gamma_upper` (`:368`), `gamma_lower` (`:378`), `gammaMeasure_upper` (`:387`), `gammaMeasure_lower` (`:393`) | `X.md` (F1) real-shape Gamma tails (l.27) | **STRONGER** / **MATCH** | `gammaMeasure_*` match (F1) verbatim for `0 < ν`, `0 < x`; `gamma_*` generalise to any `GammaMgf` variable (serves `X.md` §6 $v$-step). |

---

## 4. Module 4: `Probability/Gaussian.lean`

**Definitions checked:** `stdGaussPi N := Measure.pi (fun _ : Fin N => gaussianReal 0 1)` (`:27`). Exact $\Normal_N(0, I_N)$ law on `Fin N → ℝ`.

| Lean theorem (`Probability/Gaussian.lean`) | Source item | Verdict | One-line reason |
|---|---|---|---|
| `stdGaussPi_map_orth` (`:72`) | Rotation invariance of $\Normal_N(0, I_N)$ | **MATCH** | Exact for square `Oᵀ * O = 1` (rectangular `Uᵀ` in contrast reduction needs square extension + projection; see N3). |
| `stdGaussPi_map_smul` (`:87`) | Scaling $\sigma z \sim \Normal_N(0, \sigma^2 I_N)$ | **MATCH** | Exact pushforward to product of `gaussianReal 0 σ²`. |
| `stdGaussPi_map_dotProduct` (`:99`) | Linear functionals $a^\top z \sim \Normal(0, \|a\|^2)$ | **MATCH** | Exact law via characteristic functions; serves `X.md` §2 (N3). |
| `gaussianReal_one_abs_ge_le` (`:170`), `gaussianReal_one_abs_gt_le` (`:177`) | `X.md` (F3) (l.29) | **STRONGER** / **MATCH** | Non-strict `≤ |x|` is stronger than (F3); strict `< |x|` matches (F3) verbatim for `0 ≤ x0`. |
| `gaussianReal_abs_ge_le_sigma` (`:183`), `gaussianReal_abs_gt_le_sigma` (`:197`) | `X.md` (F3) scaled, used in §2 (N3) (l.90) | **MATCH** (ergonomic caveat on `s = 0`) | Exact for `0 < s`, `0 ≤ x0`; however `gaussianReal_abs_gt_le_sigma` also holds at `s = 0` (`s₀ = 0`, `μ_c = 0` in `X.md` §2 (N3)), so requiring `0 < s` forces a caller case split (see M2). |
| `lintegral_exp_quad` (`:334`) | `X.md` (F4) (l.30) | **MATCH** | Exact $\E\exp(z^\top A z / 2) = \det(I - A)^{-1/2}$ in `lintegral` form for `A.IsHermitian` and `(1 - A).PosDef` ($A \prec I_N$). |
| `chiSqMgf_dotProduct_self` (`:438`) | `X.md` §2 (N1) ($z^\top z \sim \chi^2_N$) | **MATCH** | Exact `ChiSqMgf (fun z => z ⬝ᵥ z) (stdGaussPi N) N`; combines directly with `laurentMassart_*`. |
| `chiSqMgf_proj` (`:407`) | `X.md` §2 (N2) ($\|P_T z\|^2 \sim \chi^2_r$) | **MATCH** (missing bridge for `htr`) | Exact for symmetric idempotent `P` with `P.trace = r`; downstream `X.md` §2 (N2) still needs a bridge lemma proving `∃ r, (colProj A).trace = r ∧ r ≤ Fintype.card κ` (see M1). |
| `chiSqMgfLe_of_le_proj` (`:444`) | `X.md` §6 $\theta$-step ($0 \preceq M_S \preceq P_S$) | **MATCH** (missing bridge for `htr`) | Exact one-sided `ChiSqMgfLe` for `0 ⪯ B ⪯ P`; same missing `colProj` trace bridge for `r ≤ |S|` (see M1). |
| `lintegral_exp_le_proj` (`:473`) | `X.md` §3 Step 2 mgf bound (l.109) | **MATCH** (missing bridge for `htr`) | Exact $\E\exp(\lambda_1 z^\top B z / 2) \le (1-\lambda_1)^{-r/2}$ for `0 ⪯ B ⪯ P`, `0 ≤ l < 1`, matching $B = D'_J$, $P = P_S$; same missing `colProj` trace bridge for `r ≤ s₀ + |J|` (see M1). |

---

## 5. Module 5: `LinAlg/*.lean` (umbrella `Spectral.lean`)

**Definitions checked:**
- `colSub A S` (`Proj.lean:26`): column submatrix `Matrix ι S ℝ`; `(colSub (Xstd D) S)ᵀ * colSub (Xstd D) S` agrees with `gram D S` (`Prior/Slab.lean:29`).
- `colProj A` (`Proj.lean:64`): unique symmetric orthogonal projection onto `col A` (`0` if `κ` empty). Exact match to $P_{\mathsf{A}}$.
- `ridgeObj`, `ridgeSmoother`, `ridgeMin` (`Ridge.lean:38–47`): exact general ridge objective, smoother, and minimiser.
- `Hmat` (`SpectralCore.lean:34` = $(n+1)A^\top A + I$), `Dfac` (`:37` = $\det H / \det(G+I)$), `Qscore` (`:40` = $Y^\top Y - n(A^\top Y)^\top H^{-1}(A^\top Y)$), `Msmooth` (`:44` = $n A H^{-1} A^\top$), `penaltyC` (`:47` = $\frac{c}{n}(G+I)$), `McSmooth` (`:50` = $A(G + \frac{c}{n}(G+I))^{-1}A^\top$), `QcScore` (`:54` = $Y^\top(I - M^{(c)})Y$), `Jc` (`:58`), `McMin` (`:106`), `slabMean` (`:164` = $n H^{-1} A^\top Y$), `GapSupp` (`SpectralDet.lean:248`). All match `[P1]` §2 and `X.md` §1 verbatim.

| Lean theorem (`LinAlg/*.lean`) | Source item | Verdict | One-line reason |
|---|---|---|---|
| `lambdaMin_eq_min_eigenvalues` (`LambdaMinEig.lean:92`), `le_lambdaMin_iff` (`:114`) | Guard lemma G-c (`LinAlg/LambdaMin.lean` docstring) | **MATCH** | Exact equality of Rayleigh infimum `lambdaMin C` with `Finset.univ.inf' ... hC.eigenvalues` for `[Nonempty ι]`, `C.IsHermitian`, plus Rayleigh equivalence. |
| `QcScore_eq_Jc_min` (`SpectralCore.lean:110`), `QcScore_le_Jc` (`:115`), `QcScore_nonneg` (`:120`), `Qscore_eq_J_at_min` (`:173`), `Qscore_le_J` (`:182`), `Qscore_nonneg` (`:190`), `J_eq_Qscore_add` (`:194`) | `[P1] lem:slab` deterministic min form (l.73, 78–80) & `X.md` §1 (l.66) | **STRONGER** | Exact minimum representation, $Q \ge 0$, and completing-the-square identity for both $Q$ and $Q^{(c)}$, needing only `1 ≤ n` (vs `n ≥ 3`) and handling `κ` empty. |
| `Msmooth_eq_resolvent` (`SpectralCore.lean:223`), `Qscore_eq_dot` (`:154`) | `[P1] lem:spec(a)` (l.93, 101) | **STRONGER** | Exact $\mathsf{M} = n((n+1)AA^\top+I)^{-1}AA^\top = h(AA^\top)$ and $Q = Y^\top(I-\mathsf{M})Y$ without even needing `1 ≤ n`. |
| `Msmooth_posSemidef` (`:354`), `Msmooth_le_scaled_proj` (`:358`), `Msmooth_le_proj` (`:363`), `one_sub_Msmooth_ge_one_sub_proj` (`:368`), `one_sub_Msmooth_ge_inv` (`:375`), `Qscore_ge_proj` (`:395`), `Qscore_ge_norm` (`:400`) | `[P1] lem:spec(b)` (l.94) | **STRONGER** | All six Loewner and quadratic-form inequalities of `lem:spec(b)` matched exactly under `1 ≤ n`. |
| `McSmooth_posSemidef` (`:311`), `McSmooth_le_scaled_proj` (`:318`), `McSmooth_le_proj` (`:324`), `McSmooth_eigenvalues` (`:334`), `one_sub_McSmooth_ge` (`:418`) | `X.md` §1 properties of $M^{(c)}$ (l.67, 71) | **WEAKER** (harmless; see N4) | Proves $0 \preceq M^{(c)} \preceq \frac{n}{n+c} P_A \preceq P_A$ and eigenvalues in $[0, n/(n+c)] \subset [0, 1)$, omitting only the unused exact SVD formula $g/(g+c(g+1)/n)$. |
| `Msmooth_ge_proj_of_gram` (`:604`), `one_sub_Msmooth_le_of_gram` (`:634`), `Msmooth_ge_proj_of_lambdaMin` (`:662`), `one_sub_Msmooth_le_of_lambdaMin` (`:668`) | `[P1] lem:spec(c)` (l.95) | **MATCH** / **STRONGER** | `_of_lambdaMin` matches both Loewner bounds of `lem:spec(c)` verbatim under `[Nonempty κ]`, `1 ≤ n`, `0 < g`; `_of_gram` drops `[Nonempty κ]`. |
| `QcScore_antitone_cols` (`:505`), `McSmooth_mono_cols` (`:511`), `Qscore_antitone_cols` (`:518`), `Msmooth_mono_cols` (`:524`), `QcScore_mono_c` (`:468`), `McSmooth_anti_c` (`:481`) | `[P1] lem:spec(d)` (l.96) & `X.md` §1 Lemma V(a)(ii) monotonicity (l.76) | **STRONGER** | Exact monotonicity in columns (`S ⊆ T` and general injective embeddings) and in `c > 0`, giving $0 \preceq D'_J \preceq M_S^{(1/2)} \preceq P_S$ directly; needs only `1 ≤ n`. |
| `Dfac_eq_prod` (`SpectralDet.lean:392`), `one_le_Dfac` (`:428`), `Dfac_le_pow_card` (`:433`) | `[P1] lem:spec(e)` first sentence (l.97) | **STRONGER** | Exact $D = \prod_i f(\lambda_i(G))$ and $1 \le D \le (n+1)^k$ for all `n : ℕ` (including `κ` empty). |
| `Dfac_ratio_le` (`SpectralDet.lean:470`) | `X.md` §3 Step 4 (l.126–128) | **MATCH** | Exact $D_T / D_S \le (n+1)^{|T|-|S|}$ for `S ⊆ T` (no cap or rank assumption needed). |
| `Dfac_ratio_ge` (`:478`), `Dfac_ratio_ge'` (`:486`), `Dfac_ratio_ge_lambdaMin` (`:499`) | `[P1] lem:spec(e)` second sentence (l.97) | **STRONGER** / **MATCH** | Exact $f(g)^{|T|-|S|} \le D_T/D_S$ and $((n+1)/(1+1/g))^{|T|-|S|} \le D_T/D_S$ for `S ⊆ T`, `0 < g`; `GapSupp` form also handles `S = T` and `T = ∅`, and `Dfac_ratio_ge_lambdaMin` takes `T.Nonempty` and `g ≤ lambdaMin (G_T)` (discharged in `X.md` §3 Step 3 since $|J| \ge 1$). |

---

## 6. Findings

### BLOCKING: 0
None. Every definition matches the paper's mathematical object, no silent weakening affects downstream proofs, and every theorem statement is faithful.

### MINOR: 2

1. **M1 [MINOR] — Missing `colProj` trace/rank bridge lemma between `LinAlg/Proj.lean` and `Probability/Gaussian.lean`**
   - **Where:** `LinAlg/Proj.lean` ↔ `Probability/Gaussian.lean:407, 444, 473` (`chiSqMgf_proj`, `chiSqMgfLe_of_le_proj`, `lintegral_exp_le_proj`).
   - **Issue:** All three projection theorems in `Gaussian.lean` take `{r : ℕ} (htr : P.trace = (r : ℝ))`, and all three downstream `X.md` call sites need `r ≤` the number of columns:
     - `X.md` §2 (N2): `‖P_T e‖²/σ² ~ χ²_r` with `r ≤ |T|`;
     - `X.md` §3 Step 2: `E exp(λ₁ zᵀ D'_J z / 2) ≤ (1 - λ₁)^{-r/2} ≤ (1 - λ₁)^{-(s₀+|J|)/2}` with `r ≤ |S| = s₀ + |J|`;
     - `X.md` §6 $\theta$-step: `zᵀ M_S z` stochastically $\le \chi^2_r$ with `r ≤ |S|`.
     Currently `LinAlg/` has no lemma connecting `(colProj A).trace` to a natural number `r ≤ Fintype.card κ` (`grep` finds zero occurrences of `trace` or `rank` in `LinAlg/`).
   - **Fix:** Add `colProj_trace_le (A : Matrix ι κ ℝ) : ∃ r : ℕ, (colProj A).trace = (r : ℝ) ∧ r ≤ Fintype.card κ` in `LinAlg/Proj.lean` (or `Probability/Gaussian.lean`, using `orthDiag_idem` + `colProj_mulVec_mem` + `Module.finrank_range_le`).

2. **M2 [MINOR] — `gaussianReal_abs_gt_le_sigma` requires `0 < s` instead of `0 ≤ s`**
   - **Where:** `Probability/Gaussian.lean:197` (`gaussianReal_abs_gt_le_sigma`).
   - **Issue:** In `X.md` §2 (N3), the Gaussian linear functional $e^\top(I - M_S)\mu_c$ has standard deviation $s = \sigma\|(I-M_S)\mu_c\|$, which equals `0` whenever $s_0 = 0$ ($\mu_c = 0$, explicitly flagged in `X.md` l.234). While the non-strict version (`≤ |x|`) genuinely requires `0 < s`, the strict version (`< |x|`) holds at `s = 0` too (`gaussianReal 0 0 = Measure.dirac 0`, giving measure `0 ≤ 2e^{-x₀}`). Requiring `0 < s` forces an extra case split at the (N3) call site.
   - **Fix:** Relax `(hs : 0 < s)` to `(hs : 0 ≤ s)` in `gaussianReal_abs_gt_le_sigma` (handling `s = 0` in 3 lines inside the lemma).

### NOTE: 4

1. **N1 [NOTE] — `lem:prior(a)` Beta-function representation omitted (`Prior/Lemmas.lean:147, 157`):** `lem_prior_a_sum` + `lem_prior_a_WK` prove the sum $= 1$ and $1/2 = w(0) \le W_K \le 1$ algebraically without stating $w(k) = B(1+k,2p-k)/B(1,p)$. Harmless: the Beta identity is unused downstream in `[P1]` and `X.md`.
2. **N2 [NOTE] — Ergonomic bridges for `Prior/Lemmas.lean` (`:193, :224–227`):** `lem_prior_c` uses `m : ℕ` (trivial for `m < 0`) and the size-sum $\sum_k \binom{p}{k}\varpi(k)$ rather than a sum over `(Omega D).filter`; and `1/(2(2p)^{s_0}) ≤ wPrior p s0` is proved inline inside `lem_prior_d` rather than exported as a standalone `wPrior_ge` lemma (which `X.md` §4 & §5 use directly). Both are 3–5 line conveniences when wiring `X.md`.
3. **N3 [NOTE] — `stdGaussPi_map_orth` is square-only (`Probability/Gaussian.lean:72`):** Contrast reduction maps $\varepsilon \sim \Normal_n(0, \sigma^2 I_n)$ via the rectangular isometry $U^\top \in \R^{(n-1)\times n}$ ($U^\top U = I_{n-1}$). Easy to obtain by completing $U$ with $n^{-1/2}\mathbf 1$ to an $n\times n$ orthogonal matrix and projecting coordinates (or adding a small rectangular-isometry corollary).
4. **N4 [NOTE] — `McSmooth_eigenvalues` omits the exact formula $g/(g + c(g+1)/n)$ (`LinAlg/SpectralCore.lean:334`):** Proves eigenvalues $\in [0, n/(n+c)] \subset [0, 1)$ and $0 \preceq M^{(c)} \preceq P_A$, which is everything `X.md` §1 and §3 Step 2 actually use.
