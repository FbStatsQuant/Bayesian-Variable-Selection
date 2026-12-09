# Corollary 2G, Part I: old → new step map and Lean sketch for R1–R3

Lead theorist, 2026-12-09. Paper text: `R_draft.tex` (units U1–U9), to be pasted into `A4_cor2g_part1.tex` as
commit B. Lean names and spans are those of `LEAN_MAP.md` (tree at tag `lean-cor2g-original`). Nothing in `Lean/`
is edited by this pod; this file is for the Lean Dept to plan the rewrite. Lean signatures below are sketches in
the style of the present files, not compiled code.

## 0. What does not change

- The eight headers of `Cor2G/Proof.lean`, `Statement.lean`, and every witness that a header binds:
  `p1_cH`, `p1_M0` (Part I(i)), `p1_CselKappa`, `p1_c0Sel`, `p1_CstarSel`, `j0kappa` (Part I(ii)).
- All density constants: `C_j, C_N, C_d, C_P, C_x, Λ, C_Q, b̄, C_β', C_v, C_X, C_⋆, C_5, M_{0⋆}, ρ_w, g_0, c_D, M_E,
  M_C, B` keep their values. So `Dist` §2.5–§2.8 (`far_core`, `far`, `good_slice`, `propXw`, `window`,
  `cor2g_part1_dist_reduced`), `PostResid`, `P1B` and the scale transfers keep their statements.
- §0 and §1.1, §1.2, §1.4 of the paper: `CapPosterior`, `DetFacts` (except the D6 instance, now unused),
  `GenericProb`, `Tools` E3 (`lemE3_*`), `lemSC_cumulant`, `lemPR_full`, `lemPR`.
- Part II and its Lean: untouched. Lemma B(b) keeps 640.

New constants: `C_W := 12[(s+1)(A+1)+1]`, `C_𝔮 := (4eC_W)^{ϰ/2}/(2√c_D)` (replaces `p1_CqSel`),
`ρ_u := 2(1+1/g_0)(M_E+1)`. Changed: `C_R := {C_W(c_w+s+1)}^{1/2}` (was `{48[(c_w+s)(A+2)+1]}^{1/2}`); it enters
thresholds only. Removed: `λ, Γ, λ_2, λ_n, ϰ̄_n (p1_vkbar), C_A, τ_j, x_G, φ_0, η_n, ρ_n, δ̃_n, δ''_n, υ_n, Δ^s_n,
ω^s_n, ε'_n, ε^♭_n, ι_n, ω_n, c', E_n, J^samp_n`.

## 1. Old → new step map

Fate: KEPT (statement and proof), RESTATED (same role, new statement), MERGED, REMOVED, NEW.

| Paper, old | Lean now | Fate | Paper, new (`R_draft.tex`) |
|---|---|---|---|
| §1.2 whitened blocks | `Tools` 90–318 | KEPT + NEW identity | U1: (1.1) $\|W_D\|^2=\|W_A\|^2+\|W_{D\mid A}\|^2$ |
| SC(a) | `lemSC_cumulant` | KEPT | SC(a) |
| SC(b) sharp tail, (LM) | `lemSC_tail` (1660–1910) | REMOVED from the paper; Lean may keep (§4) | SC(b): net tail $\|W\|^2\le8ϰx$ |
| SC(c) truncated moment, power $λ$ | `lemSC_trunc_mgf` (1417–1659) | RESTATED | SC(c): power $1/ϰ$, bound $2e^{24b^3R^3/\sqrt n}(4eR^2/d)^{d/2}$ |
| §2.1 constants | `Dist` 40–251, `Defs` 20–57 | KEPT minus `lam, Gam`, plus `C_W, C_𝔮` | U3 |
| §2.2 sequences, $n_{\rm I}$ (a)–(f) | `Dist` 252–724 (`CondABC`, `CondDEF`, `exists_nI`) | RESTATED: (a)–(e), no $t$, $p$, $s_0$ in any condition | U4 |
| (S), two families | `good`, `SCbT`, `SCbJ` | RESTATED: one family, $8ϰx_d$, $x_d=d(\log5p+1)+t$ | U5 |
| Lemma 2.1, $9e^{-t}$ | `lem2_1`; copy `SelResid.good_compl_le` | RESTATED: $7e^{-t}$; MERGED (one copy) | Lemma 2.1 |
| (E0), (E1′), (N3′) | `lem2_2_tier1` | KEPT; (E0) adds $\|W_T\|^2\le C_R^2(\log n)^2$ | Lemma 2.2 |
| (N2′) | `lem2_2_tier1` 1629– | RESTATED: $\|P_Te\|^2\le\|W_T\|^2+h_n\le C_N(\cdot)$ | (N2′), (2.3) |
| (E2′), for $t$ in (2.1) | `lem2_2` 1829– | RESTATED: same bounds, full range $1\le t\le(\log n)^2$ | (E2′) |
| (E3′) two clauses | `lem2_2_tier1` 1670–, `lem2_2` 1872– | RESTATED: $Q_S\ge N(1-ε_2)\ge N/2$ on the full range; the $ν/Q$ clause moves into the superset lemma | (E3′) |
| (E4′) | `lem2_2` 1888– | KEPT | (E4′) |
| (E5′), multiplicative, $ω_n$ | `lem2_2_tier1` 1692– | RESTATED: $\|W_J\|^2\le8ϰx_{s_0+j}$, $χ^2_J\le\|W_J\|^2+h_n$ | (E5′) |
| §2.4 (2.2), Step 1 | `step12` | MERGED into the superset lemma (a) | Lemma Sup(a) |
| §2.4 Steps 2, 3 | `BF_rpow_le`, `lr_le`, `step3`, part of `step5` | REMOVED (replaced by Sup(b)) | Lemma Sup(b) |
| §2.4 Step 4 | `step4`, `piw_*`, `An_le` | KEPT | "Non-supersets" |
| §2.4 Step 5 | `step5` | RESTATED: Markov on `Υ_{j_1}` at power $1/ϰ$; $\mathcal F_2$ unconditional | "Markov" |
| (D9)(i) via (LM) | `gamma_upper`, `gamma_upper_arith` | KEPT (statement identical; the paper now proves it directly) | U7(i) |
| §2.5–§2.8 | `far*`, `good_slice`, `propXw`, `window` | KEPT (probability count $7+1\le10$) | unchanged |
| §3.1 sequences, $n_{\rm II}$ (17 conditions) | `Select` 34–985 (`SelPar` sequences, envelopes, `NII`, `ev_NII`) | RESTATED: 5 conditions | U8 §3.1 |
| (G4′), $x_G$ | `G4`, `lem3_1_prob`, `Stand.xG_*`, `G4_radius`; conditional-block score in `SelResid` | REMOVED | — |
| Lemma 3.1 probability $12/n$ | `lem3_1_prob` | RESTATED: $\mathcal G_n=\mathcal E_{\log n}$, $7/n$ | Lemma 3.1 |
| (S1) $θ^{*2}\ge b^2/2$, (F$_λ$) | `Flam`, `Flam_S0`, `Flam_union`; `SelInst` 520–573, `SelResid` 595–687 (`gram_E2`, `floor`) | REMOVED (replaced by the population signal bound) | Lemma U, "Signal" |
| (S2), (3.1), (S3) | `S2c`, `eq3_1`, `eps1_le_*` | MERGED into (E2′), (E3′) of Lemma 2.2 | Lemma 3.1 |
| (S4) | `two_xd_le`, `PR_add_le`, `S4` | MERGED into (E5′) | (E5′) |
| (S5), (S6), $J^{\rm samp}_n$, (D6) | `S5`, `Jsamp`, `S6`; D6 instance `SelResid` 546–594 | REMOVED | — |
| Lemma 3.2 | `upsTerm`, `Ups`, `lem3_2` | MERGED into Sup(a) | Lemma Sup(a) |
| Lemma 3.3(a) | `term_bound`, `lem3_3a` | MERGED into Sup(b) | Lemma Sup(b) |
| Lemma 3.3(b) | `log_qn`, `log_Cq`, `log_CqrN_le`, `lem3_3b`, `CqrN_le` | REMOVED: now the identity $\mathfrak q_n^{ϰ}\le C_𝔮 r_{n,ϰ}$ | Sup(b), "The base" |
| Lemma 3.3(c) | `lem3_3c` | RESTATED: $Θ^{-2/3}$, constant $16e^{ρ_w}$ | Sup(c) |
| (U2), (U3) | `U2`, `U3`; D1/D5 instances `SelInst` 383–519 | REMOVED; NEW Lemma U | Lemma U |
| Lemma 3.5 | `lem3_5`, `lem3_5_tail` | RESTATED: $κ_n=n^{-2}$ built in; tail via Sup(c) | Lemma 3.5 |
| §3.5 | `Select` 2924–3252 | KEPT in shape: $K_ε$, $Θ_ε$ with $16e^{ρ_w}$ and $Θ^{-2/3}$; $21/ε$ | §3.5 |

## 2. Suggested module layout

The present tree runs the good event twice (`Dist.lem2_1`/`lem2_2_tier1` and `SelResid.good_compl_le`/`tier1_part`)
because `P1DistInputs` carries the posterior-draw fields. The new route makes the shared part larger (the
superset lemma), so it pays to have **one core file** with a minimal input record and no draw space:

- `Part1/Core.lean` (new): constants and sequences of U3–U4, `CondI` ((a)–(e)) with `exists_nI`; a record
  `P1CoreInputs` = the fields of `P1DistInputs` up to `sy2_eq` (no `post_*`, `Gup`, `Glo`, `chiM`, `muErr_le`,
  `dH_*`), with the three changes of §3.1–§3.2 below; the good event; Lemma 2.1; Lemma 2.2 items (E0)–(E3′),
  (E5′); the superset lemma.
- `Part1/Dist.lean`: imports `Core`; keeps `P1DistInputs` as `P1CoreInputs` plus the draw fields; (E4′); the size
  step; §2.5–§2.8.
- `Part1/Select.lean`: imports `Core`; Lemma U, Lemma 3.5, §3.5. `SelResid` loses its rerun (78–346).

## 3. The new lemmas, as Lean should prove them

### 3.1 Lemma SC (`Tools.lean`)

(a) `lemSC_cumulant`: unchanged.

(b) New `lemSC_net_tail`. Hypotheses as `lemSC_tail` up to `hd`, then
```
{x : ℝ} (hx : 0 < x) (hxn : Real.sqrt (2 * x) ≤ Real.sqrt n / (4 * bSC L K)) :
P n {D | 8 * varkappa * x < scoreSum … D ⬝ᵥ scoreSum … D}
  ≤ ENNReal.ofReal (5 ^ d * Real.exp (-x + 9 * bSC L K ^ 3 * x ^ (3/2 : ℝ) / Real.sqrt n))
```
Proof: `SphereNetHyp` half-net (`vec_norm_le_of_half_net`), `lemSC_cumulant` at `θ = √(2x/ϰ) a`, Chernoff. This is
the "Truncation" paragraph of the present proof of `lemSC_tail` with a sharper exponent; that code can be adapted.

(c) New `lemSC_crit_mgf`. Hypotheses as `lemSC_trunc_mgf` up to `hDq`, then
```
(hd : 1 ≤ d) {R : ℝ} (hR0 : 0 ≤ R) (hRd : 4 * (d : ℝ) ≤ R ^ 2) (hRn : 16 * bSC L K * R ≤ Real.sqrt n)
(hvk : 1 ≤ varkappa) :
∫⁻ D, (if W D ⬝ᵥ W D ≤ R ^ 2 then ENNReal.ofReal (Real.exp ((W D ⬝ᵥ W D) / (2 * varkappa))) else 0) ∂(P n)
  ≤ ENNReal.ofReal (2 * Real.exp (24 * bSC L K ^ 3 * R ^ 3 / Real.sqrt n) * (4 * Real.exp 1 * R ^ 2 / d) ^ ((d : ℝ) / 2))
```
Two routes; the Lean pod chooses.
- **Route B (recommended, about 60–100 lines):** from the existing `lemSC_trunc_mgf` at
  `lam := (1 - d / R^2) / vkR varkappa b R n`. Its hypotheses hold (`0 < lam` as `d/R² ≤ 1/4`; `lam ≤ 1` and
  `lam * vkR < 1` as `vkR ≥ ϰ ≥ 1`). On `‖W‖² ≤ R²`:
  `exp(‖W‖²/(2ϰ)) ≤ exp(lam‖W‖²/2) · exp((1/ϰ − lam)R²/2)` and
  `(1/ϰ − lam) R² = R²(vkR − ϰ + ϰ d/R²)/(ϰ·vkR) ≤ 24 b³R³/√n + d`. With `(1 − lam·vkR)^{−d/2} = (R²/d)^{d/2} ≥ 1 ≥
  e^{−2R²}` the bound is `2 e^{12b³R³/√n} (eR²/d)^{d/2}`, which is below the stated one.
- **Route A (the paper's proof):** shifted Gaussian, Tonelli, `lemSC_cumulant` inside the ball, then the truncated
  chi-square moment `E[e^{χ²_d/2}; χ²_d ≤ τ] ≤ (eτ/d)^{d/2}` (the paper's `A2:chisq`(b); check whether `ThmS` has it).
  Then `lemSC_trunc_mgf` can be deleted (−243).

(1.1) New, small: for `IsWhitenedBlock` data `Λ, Λ'` of dimension `Dset.card` on the same `Dset`,
`scoreSum … Λ' D = O *ᵥ scoreSum … Λ D` with `O` orthogonal; consequence in the form used:
`‖W_{S₀∪J ∣ S₀}‖² ≤ ‖W_{S₀∪J}‖²` (the stacked block of `Tools` 1911–2146 already exhibits `(u_A, u_{D|A})` as a
whitened block, so only the comparison of two full blocks is new).

### 3.2 Changes to the abstract inputs (`P1CoreInputs`)

Replace `SCbT`, `SCbJ`, `SCcJ` by
```
SCnetT : ∀ T, 1 ≤ T.card → T.card ≤ P.q n → ∀ x, 0 < x → Real.sqrt (2*x) ≤ Real.sqrt n / (4*P.bS) →
  X.μ {ω | 8 * P.vk * x < X.WT ω T} ≤ ENNReal.ofReal (5 ^ T.card * Real.exp (-x + 9*P.bS^3*x^(3/2:ℝ)/Real.sqrt n))
SCcritJ : ∀ J, Disjoint J X.S0 → 1 ≤ J.card → J.card ≤ X.mbar → ∀ R, 0 ≤ R → 4 * J.card ≤ R^2 →
  16 * P.bS * R ≤ Real.sqrt n →
  ∫⁻ ω, (if X.WJ ω J ≤ R^2 then ENNReal.ofReal (Real.exp (X.WJ ω J / (2*P.vk))) else 0) ∂X.μ
    ≤ ENNReal.ofReal (2 * Real.exp (24*P.bS^3*R^3/Real.sqrt n) * (4*Real.exp 1*R^2/J.card)^((J.card:ℝ)/2))
WJ_le_WT : ∀ ω J, Disjoint J X.S0 → X.WJ ω J ≤ X.WT ω (X.S0 ∪ J)
```
(`WT`, `WJ` are squared norms, as now.) `PRT`, `PRJ`, `D10`, `DG`, `E`, `C` and the (D1)–(D4) fields are unchanged.
`DistInst` supplies the three new fields from §3.1.

### 3.3 Good event, Lemmas 2.1 and 2.2

- `good t ω := E3 (δ_n) ω ∧ (N1′) ∧ ∀ T, 1 ≤ |T| ≤ q → WT ω T ≤ 8 ϰ x_{|T|}`, `x_d := d (log (5p) + 1) + t`.
- `lem2_1 : 1 ≤ t → t ≤ (log n)² → μ (good t)ᶜ ≤ 7 e^{-t}`. Count: `1 + 4 + 2/(e−1)`; the factor 2 is
  `e^{ϱ_n} ≤ 2` from (c). Uses `x_d ≤ C_R²(log n)²/12`.
- `lem2_2` on `good t`, **for all `1 ≤ t ≤ (log n)²`**: (E0) plus `WT ω T ≤ C_R²(log n)²`; (E1′); (N2′) in the two
  forms `Pe ω T ≤ WT ω T + h_n` and `≤ C_N (|T| log n + t)`; (N3′); (E2′) `1/2 ≤ sy2 ≤ 2(M_E+1)`; (E3′)
  `N(1 − ε_2 t) ≤ Q ω S` and `ε_2 t ≤ 1/2`; (E5′) `WJ ω J ≤ 8ϰ x_{s₀+j}` and `chi2 ω J ≤ WJ ω J + h_n`.
  The one scalar inequality behind (N2′) and (E5′) is (2.3):
  `0 ≤ w ≤ C_R log n → 0 ≤ a ≤ Δ_n → (1+5δ_n)(w+a)² ≤ w² + h_n`.
- (E4′) only for `t` in (2.1), as now.

### 3.4 The superset lemma (`Core.lean`)

```
def aSup (X) (j : ℕ) : ℝ := X.w (X.s0 + j) / X.w X.s0 * (P.cD * (n + 1)) ^ (-(j : ℝ) / 2)
def UpsK (X) (k : ℕ) (ω : Ω) : ℝ :=
  2 * Real.exp P.rhow * ∑ J ∈ supJ X.p X.S0 X.mbar k,     -- J ∩ S₀ = ∅, k < |J| ≤ min(m̄, p − s₀)
    aSup X J.card * (if X.WJ ω J ≤ P.CW * J.card * Real.log n then Real.exp (X.WJ ω J / 2) else 0)
def qSup (P) (p n : ℕ) : ℝ :=
  2 ^ (-(1/P.vk)) * (p:ℝ) ^ (1 - 1/P.vk) * (P.cD * (n+1)) ^ (-(1/(2*P.vk))) * Real.sqrt (4 * Real.exp 1 * P.CW * Real.log n)
```
- `lemSup_a (hI : CondI n) (I : P1CoreInputs P n X) {t} (ht1 : 1 ≤ t) (ht2 : t ≤ (log n)^2) (k : ℕ)
  (hk : t ≤ (k+1) * log n) {ω} (hω : good t ω) :
  ∑ J ∈ supJ X.p X.S0 X.mbar k, X.ell ω (X.S0 ∪ J) / X.ell ω X.S0 ≤ UpsK X k ω`.
  Proof: (2.2) (the present `step12` up to the display before "Step 1"), then exponent
  `≤ WJ/2 + ρ_w/2 + ς_n ≤ WJ/2 + ρ_w + log 2`; indicator from (E5′) and `hk`.
- `lemSup_b (hI) (I) (k) : ∫⁻ ω, ENNReal.ofReal (UpsK X k ω ^ (1/P.vk)) ∂X.μ
  ≤ ENNReal.ofReal (16 * Real.exp P.rhow * ∑ j ∈ Finset.Ioc k jbar, ((j:ℝ)+1) ^ X.s0 * qSup P X.p n ^ j)`.
  Proof: `rpow_sum_le` (exists twice: `Dist` 920, `Select` 1870), `SCcritJ` at `R² = C_W j log n`, `D3b`,
  `card_small_sets`-type count `≤ choose (p − s₀) j`. Measurability as `Ups_measurable`.
- Scalar facts (no probability): `qSup ^ P.vk ≤ C_𝔮 * rNKappa n p P.vk` (an identity up to `(n+1)^{-1/2} ≤ n^{-1/2}`);
  `Real.exp s * qSup ≤ n ^ (-(ϑ/(4ϰ)))`, `≤ 1/2` (condition (e)); hence
  `∑_{j>k} (j+1)^{s₀} q^j ≤ Ksel s₀ k * q^{k+1}` (`sum_tail_le_Ksel` exists) and `≤ 2 n^{-ϑ(k+1)/(4ϰ)}`.
- `lemSup_c (Θ) (hΘ : 1 ≤ Θ) : X.μ {ω | Θ * (C_𝔮 * rNKappa n p P.vk) ^ (k+1) < UpsK X k ω}
  ≤ ENNReal.ofReal (16 * Real.exp P.rhow * Ksel X.s0 k * Θ ^ (-(2/3 : ℝ)))`.

`UpsK` does not depend on `t`; only `lemSup_a` does. Empty index sets (`k ≥ min(m̄, p − s₀)`) give 0.

### 3.5 Density: sizes above `d_t` (`Dist.lean`)

`step4` (with `A_n = 1 + 2^{s₀}(2p)^{s₀}(n+1)^{s₀/2} ≤ 2·4^{s₀}e^t`) is unchanged. New `step5`:
`F2 t := {ω | A_n * UpsK X (j₁ t) ω ≤ e^{-t}}`, `μ (F2 t)ᶜ ≤ e^{-t}` for `t` in (2.1), by Markov at power `1/ϰ`,
`lemSup_b` in its second form, `C_j ϑ/(4ϰ) = 4` (`Cj_th`), and `4 C_5 e^{-2t} ≤ e^{-t}` from `t ≥ 8 log C_5`.
On `good t ∩ F2 t`: `π^w(|S| > d_t) ≤ e^{-t}` by `step4` and `lemSup_a` at `k = j₁` (`t ≤ (j₁+1) log n`).
`propXw`: `μ (good t ∩ F2 t)ᶜ ≤ 8 e^{-t} ≤ 10 e^{-t}`.

### 3.6 Lemma U and the selection core (`Select.lean`)

Fields of the per-`n` selection interface that Lemma U reads on a data set `D` in the good event (replacing
`floor`, `gram_E2`, `th2_ge`, `D5`, `D6`, `D1Q` at `g = 1` and the conditional-block score):
```
signal : ∀ S j, j ∈ S0 \ S → (S ∪ S0).card ≤ qw → (S \ S0).card ≤ js pp S0.card →
           n / 2 * (pp.φ * bj j) ^ 2 ≤ Delta D S           -- on E₂(q); needs SmallSetFloorKappa
Q_ge_RS    : ∀ S, RS D S ≤ Q D S                             -- (D1), no floor
ridge_up   : ∀ T, T.Nonempty → T.card ≤ qw → Q D T ≤ RS D T + (1 + 1/g₀) * yc2 D / (n + 1)   -- (D1) lower, (WF)
pyth       : ∀ S, RS D S - RS D (S ∪ S0) = VS D S            -- exists
sqrtV      : ∀ S, Real.sqrt (Delta D S) - Real.sqrt (NS D S) ≤ Real.sqrt (VS D S)             -- exists
NS_le_Pe   : ∀ S, NS D S ≤ Pe D (S ∪ S0)
```
plus what `Core` gives at `t = log n`: (N2′) additive form, (S), (E1′), (E2′), `Q D S0 ≤ e2 + B`, `Qmono`, (D2),
(D3a), `ell_def`.

`signal` is the only new mathematics in the instantiation. Proof at the concrete level: `Delta D S = min over
(a, b supported on S) of ∑ᵢ (xᵢᵀβ − a − xᵢᵀb)²` (centring absorbs `a`; the column scaling `D_x` is absorbed in `b`);
each competitor is `a' + wᵀζᵢ` with `w` supported on `S ∪ S₀`, `w_j = β_j sd(x_j)`; `E₂(q)` (`lemE3_ii`) gives
`≥ n/2 · wᵀ Corr(x_D) w`; `SmallSetFloorKappa.floor` at `J = S \ S₀` gives `≥ φ² w_j²`. The present `gram_E2`
(`SelResid`, following `Design/B2.gram_floor`) already contains the `E₂(q)` step for vectors in the column span;
the change is to stop at the population quadratic form instead of passing to `lambdaMin (gram D T)`.

```
lemma lemU (hv : pp.Valid) (hS : Stand pp n p S0 m) (I) {D} (hD : D ∈ Gn I) {S : Finset (Fin p)}
    (hSm : S.card ≤ m) {j : Fin p} (hj : j ∈ S0 \ S) (hjJ : j ∈ Jn) (hJ' : (S \ S0).card ≤ js pp S0.card) :
    I.ell D S / I.ell D (S ∪ S0) ≤ (n : ℝ) ^ (-(2 : ℝ))
```
Scalar steps, in order: `Delta ≥ 4c log n` (`c = C_β²/16`, `log(p√n) ≥ ½ log n`); `NS ≤ Pe ≤ 8ϰ{A(s₀+j_*)+1} log n +
32(s₀+j_*) + 1 ≤ 4ϰ C_* log n ≤ c log n` (uses `4C_* − 8{A(s₀+j_*)+1} ≥ 4(s₀+j_*)` from `js_ge`, and `log n ≥ 9`);
`VS ≥ c log n`; `Q S − Q (S∪S₀) ≥ c log n − ρ_u ≥ 0`; `2b + Q (S∪S₀) ≤ 2N`; `ν log(1 + x) ≥ (n/4) min(x,1)` and
`min{(c log n − ρ_u)/8, n/4} ≥ (s₀(A+1)+2) log n`; weights and determinants `≤ n^{s₀(A+1)}`.

`lem3_5`: for `𝒰 := {S ∈ Ω^w : (S₀ \ S) ∩ J_n ≠ ∅}`, on `Gn`:
`∑_{S∈𝒰} ell S / ell S₀ ≤ 2^{s₀} n^{-2} (1 + UpsK 0) + 2^{s₀} (2p)^{s₀}(n+1)^{s₀/2} UpsK j_*`; tail of the last term
from `lemSup_c` at `k = j_*` and the exponent computation of the present `lem3_5_tail` (unchanged).

Final assembly: as `Select` 2924–3252 with `Gn := good (log n)` (probability `7/n`, so `⌈21/ε⌉`), `Θ_ε` from
`16 e^{ρ_w} max K Θ^{-2/3} ≤ ε/3`, and the common witness `K_ε := 2^s (1 + Θ_ε C_𝔮 + Θ_ε) + Θ_ε C_𝔮`. It depends on
`(ε, s, A, ϰ, c_ψ, κ̄)` only, so it is chosen before `c_w`, as the header requires. The `s = 0` witness of `P1B`
345–346 is unchanged.

## 4. Existing Lean lemmas that remain valid as stronger statements

- `lemSC_tail` (sharp `ϰ(R₀)(d + 2√(dx) + 2x)`): no longer cited by the paper. If the Lean pod prefers not to
  touch the event, the old `good` (two families, bound `ϰ̄_n(2d + 3x'_d)`, `x'_d = d(log p + 1) + t`) implies the new
  (S) when `ϰ̄_n ≤ 2`, since `2(2d + 3x'_d) ≤ 8(d log(5p) + d + t)`. Cost of that shortcut: the old conditions
  `ϰ̄_n ≤ 2` and the old `C_R` stay, and the probabilities are `9e^{-t}` and `9/n` (then `10e^{-t}` in `propXw` is
  attained exactly, and `⌈27/ε⌉` in §3.5).
- `lemSC_trunc_mgf`: feeds Route B of §3.1.
- `lemPR`, `lemPR_full`: used as stated; the additive forms are (2.3).
- `gamma_upper`, `gamma_lower`, `chi_tail`: statements unchanged.
- `Ksel`, `Ksel_le`, `sum_tail_le_Ksel`, `rpow_sum_le`, `card_small_sets`, `card_undJ`, `D11`, `step4`.

## 5. Threshold conditions and what each is uniform in

All conditions are inequalities in `n` alone, with parameters `(s, A, L, c_ψ, κ̄, K, ϰ, c_w)`. None contains `p`,
`s₀` or `t`; uniformity in `2 ≤ p ≤ n^A`, `s₀ ≤ s`, `1 ≤ t ≤ (log n)²` is built into the sequences (`δ_n` uses
`log(9n^A)`; `ε_1^*`, `ε_2^*` are taken at `t = (log n)²`). The onsets `n_c` of A4, A5, (R2) at the window
`c_w + s` are separate, as now.

| Condition | Used in | Why it holds eventually |
|---|---|---|
| (a) `n ≥ max{e⁸, 2s}`, `c_w log n ≥ s`, `q ≥ 1`, `s ≤ q` | (E0), cap | — |
| (b) `δ_n ≤ 1/8`, `δ_n K ≤ 1`, `640K⁴(log n)² ≤ n` | E3, PR, (N1′) | `δ_n ≍ log n/√n` |
| (c) `ϱ_n := 24 b³C_R³(log n)³/√n ≤ log 2` (gives `16 b C_R log n ≤ √n`) | SC(b), SC(c) | power of log over `√n` |
| (d1) `ε_1^* + 3(s+1)C_N(log n)²/N ≤ 1/2` | (E2′) | same |
| (d2) `ε_2^* ≤ 1/2` | (E3′) | `q ≤ (c_w+s) log n` |
| (d3) `h_n ≤ 1` | (N2′), Lemma U | `δ_n(log n)² → 0` |
| (d4) `ς_n := ½ε_3{ρ_w + C_R²(log n)²} + ½(1+ε_3)h_n ≤ log 2` | Sup(a) | `ε_3(log n)² → 0` |
| (d5) `b̄ + B + N(1+ε_1^*) ≤ 2N` | §2.5, Lemma U | — |
| (d6) `(log n)² ≤ 8n/Λ`, `C_v log n ≤ √n` | §2.5, §2.6 | — |
| (e) `e^s C_𝔮^{1/ϰ}(log n)^{1/2} ≤ n^{3ϑ/(4ϰ)}`, `n^{ϑ/(4ϰ)} ≥ 2` | Sup(b), `r_{n,ϰ} ≤ 1` | `ϑ > 0` |
| (II-1) `log n ≥ 9`, `ρ_u ≤ 48 log n`, `n/4 ≥ {s(A+1)+2} log n` | Lemma U | — |
| (II-2) `2^{1.5s} C_𝔮^{j_*+1}(log n)^{ϰ j_*/2} n^{-ϑ} ≤ 1` for each `1 ≤ s₀ ≤ s` | Lemma 3.5 tail | finitely many `j_*(s₀)` |

Level-dependent facts used with (2.1) only: `t ≥ 16`, `s log n ≤ t`, `n^{(A+1)s₀} ≤ e^t`, `t ≥ 8 log C_5`
(all from `t ≥ M_{0⋆} log n`, `log n ≥ 8`). `n_II` no longer depends on `φ` or `C_β`.

## 6. Order of work and rough sizes

1. `Tools`: `lemSC_net_tail`, `lemSC_crit_mgf` (Route B), the orthogonal identity (1.1). About 250–350 new.
2. `Core`: constants, sequences, `CondI`, `exists_nI` (new envelopes for `ϱ_n`, `h_n`, `ς_n`; the old ones for
   `δ_n`, `ε_1`, `ε_2` are reused); `P1CoreInputs`; `lem2_1`; `lem2_2`. About 700–900, mostly moved from `Dist`
   1127–1916 and `Thresholds`.
3. `Core`: superset lemma `lemSup_a/b/c` and the scalar facts on `qSup`. About 450–600 (adapting `step12`,
   `lem3_3a`).
4. `Dist`: new `step5`, removal of `BF_rpow_le`, `lr_le`, `step3`, `lam_*`, `Gam_*`; §2.5–§2.8 untouched. Net about
   −450.
5. `DistInst`: the three new input fields. About 100–150.
6. `Select`: new `SelPar` sequences and `NII` (5 conditions), `lemU`, `lem3_5`, final assembly; removal of the
   items marked REMOVED in §1. About 700–900 new for about 2,300 removed.
7. `SelInst`/`SelResid`: `signal`, `ridge_up`, `NS_le_Pe`; removal of the floor, D5, D6 instances, the
   conditional-block score and the rerun of the good event. About 250–350 new for about 800 removed.
8. `P1B`, `PostResid`, `Proof`: no change expected beyond renamed imports; rerun the statement guard and
   `check.sh` FINAL.

Steps 1–3 unblock everything; 4–5 (density) and 6–7 (selection) are then independent.

## 7. Points to check when formalising

- `lemSup_a` needs `t ≤ (k+1) log n`; the two calls are `k = j₁(t)` (density) and `t = log n`, `k ∈ {0, j_*}`.
- `ℱ₂` is now an event of the rows alone (`UpsK` is defined off the good event too).
- (E2′) on the full range is what makes the posterior defined on `𝒢_n`; it replaces (S2), (S3).
- Lemma U uses the weak floor `g₀` on `D = S ∪ S₀` (nonempty as `s₀ ≥ 1`, `|D| ≤ m̄ + s ≤ q`), never `N φ₀²`.
- `K_ε` and `Θ_ε` must be built before `c_w`; `C_R` (which contains `c_w`) appears in thresholds only.
- `ϰ = 1`: the power is 1, `rpow_sum_le` is an equality, `Θ^{-1/ϰ} = Θ^{-1} ≤ Θ^{-2/3}`.
