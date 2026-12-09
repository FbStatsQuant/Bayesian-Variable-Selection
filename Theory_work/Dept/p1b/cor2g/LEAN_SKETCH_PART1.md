# Corollary 2G, Part I: Lean delta and Lean sketch for commit 2 (R1–R3)

Lead theorist, 2026-12-09, v2. Paper text: `Manuscript/jrssb_draft/appendix/A4_cor2g_part1.tex` in the working
tree (commit 2: commit 1 + R1–R3 + the four review fixes of `REVIEW_C1_PART1.md`); `R_draft.tex` is the earlier
unit form. Lean names and line spans are those of `LEAN_MAP.md` (tree at tag `lean-cor2g-original`). This pod
edits nothing under `Lean/`. Lean signatures below are sketches in the style of the present files; they have not
been compiled.

Order of this note: §1 LEAN-DELTA table; §2 the new lemmas, as Lean should prove them; §3 the `n ≥ n_*`
conditions; §4 parallel work split; §5 what does not change; §6 existing lemmas that stay valid as stronger
statements; §7 points to check.

## 1. LEAN-DELTA

Fate: **KEPT** (statement and proof stand), **RESTATED** (same role, new statement: old → new), **MERGED** (into
the item named), **REMOVED**, **NEW**. Module areas: Tools, GenericProb, Defs, Thresholds, Dist, DistInst,
PostResid, Select, SelInst, SelResid, Bridge (`Part1/Bridge`), CapPosterior, DetFacts. Paper labels are those of
the file before commit 2 (prefix `A4:`); the last column gives the new paper item.

### 1.1 §0 and §1 (tools)

| Paper (old) | Lean name(s) | Module area | Fate | New paper item |
|---|---|---|---|---|
| §0.1 reduction, (P0) | `trRed`, `Qred`, `Pdred`, `*_red` | CapPosterior, Bridge | KEPT | §0.1 |
| §0.2 contrasts, (0.1), (0.2), cap | `postModelCap_le_ratio`, `postProbCap_*` | CapPosterior, DistInst, PostResid, SelInst | KEPT. Paper now defines $y_c$, $M_S$, $Q_S$ for constant responses too and $\ell$ only for $s_y>0$; no Lean change | §0.2 |
| (D1), (D2), (D5), (D10) | smoother and determinant bounds; `DesFacts.D10` | DetFacts, DistInst | KEPT | (D1), (D2), (D5), (D10) |
| (D3), (D4), (D7), (D11) | `sum_wPrior_subsets_eq_one`, `wPrior_div_le_pow`; D4 at DistInst 495–516; `hpmCap_mpmCap_of_half`, `cor2g_part1_pip_det`; `D11` | DetFacts, DistInst, CapPosterior, Dist | KEPT | same labels |
| (D6) | D6 instance, SelResid 546–594 | SelResid | REMOVED (served (U3) only) | — |
| Lemma B, nets | `subg_sq_mgf*`, `subg_sq_mean_tail`, `subg_mean_tail`, `exists_sphere_net`, `*_net`; adapters `lemBHyp_holds`, `sphereNetHyp_holds` | GenericProb, Bridge | KEPT (640 stays) | Lemma B |
| Whitened blocks | `IsWhitenedBlock`, `uBlock`, `uCondBlock`, stacked block (Tools 1911–2146) | Tools | KEPT + NEW identity (1.1) | (1.1) |
| Lemma E3, (WF), (DG), (E), (C) | `lemE3_prob`, `lemE3_i`, `lemE3_ii*`, `lemE3_ii_consequences` | Tools | KEPT | Lemma E3 |
| SC(a) cumulant | `lemSC_cumulant` | Tools | KEPT | SC(a) |
| SC(b) sharp tail, (LM) | `lemSC_tail` | Tools | RESTATED: $\|W\|^2\le ϰ(R_0)(d+2\sqrt{dx}+2x)$ w.p. $1-3e^{-x}$ → net tail $\|W\|^2\le8ϰx$ w.p. $1-5^de^{-x+9b^3x^{3/2}/\sqrt n}$. Old lemma may stay (§6) | SC(b) |
| SC(c) truncated moment | `lemSC_trunc_mgf` | Tools | RESTATED: power $λ$ with $λϰ(R_0)<1$, bound $(1-λϰ(R_0))^{-d/2}+e^{-2R_0^2}$ → power $1/ϰ$, bound $2e^{24b^3R^3/\sqrt n}(4eR^2/d)^{d/2}$. Old lemma feeds the new one (§2.1) | SC(c) |
| Lemma PR | `lemPR_full`, `lemPR` | Tools | KEPT | Lemma PR |

### 1.2 §2 (Part I(i))

| Paper (old) | Lean name(s) | Module area | Fate | New paper item |
|---|---|---|---|---|
| §2.1 constants | `p1_*` (Defs 20–57), `Dist` 40–251, `Thresholds` 21–257 | Defs, Dist, Thresholds | KEPT, except: REMOVED `lam`, `Gam`, `lam_id1`, `lam_id2`, `lam_*`, `Gam_*`; NEW `C_W`, `C_𝔮`; RESTATED `p1_CR` (§5) | §2.1 |
| §2.2 sequences; $n_{\rm I}$ (a)–(f) | `dn`, `vkn`, `eps1..3`, `Del`, `om`, `lam2`; `CondABC`, `CondDEF`, `exists_nI`; envelopes | Dist 252–724, Defs 58–82, Thresholds 347–565 | RESTATED: conditions (a)–(e) of §3 below; REMOVED `vkn` ($\barϰ_n$), `om`, `lam2`; NEW `ϱ_n`, `h_n`, `ς_n`, `𝔮_n`; `eps3` now at the endpoint $t=(\log n)^2$ | §2.2 |
| (S), two families | `good`; inputs `SCbT`, `SCbJ` | Dist, DistInst | RESTATED: one family, $\|W_T\|^2\le8ϰx_d$, $x_d=d(\log5p+1)+t$ | (S) |
| Lemma 2.1 | `lem2_1`; copy `good_compl_le` | Dist 1127–1499; SelResid 51–222 | RESTATED: $9e^{-t}$ → $7e^{-t}$; the SelResid copy is MERGED into it | Lemma 2.1 |
| (E0), (E1′), (N3′) | `lem2_2_tier1`; copy `tier1_part` | Dist 1568–; SelResid 223–346 | KEPT; (E0) adds $\|W_T\|^2\le C_R^2(\log n)^2$; copy MERGED | Lemma 2.2 |
| (N2′) | `lem2_2_tier1` (1629–) | Dist | RESTATED: adds the form $\|P_Te\|^2\le\|W_T\|^2+h_n$; the bound $C_N(\cdot)$ is unchanged | (N2′), (2.3) |
| (E2′) | `lem2_2` (1829–) | Dist | RESTATED: same bounds, range (2.1) → $1\le t\le(\log n)^2$ | (E2′) |
| (E3′) | `lem2_2_tier1` (1670–), `lem2_2` (1872–) | Dist | RESTATED: $Q_S\ge N(1-ε_2)\ge N/2$ on the full range; the clause $ν/Q_S\le(1+ε_3)/2$ is MERGED into Sup(a) | (E3′) |
| (E4′) | `lem2_2` (1888–) | Dist | KEPT | (E4′) |
| (E5′) | `lem2_2_tier1` (1692–) | Dist | RESTATED: $χ^2_J\le(1+5δ_n)\|W_J\|^2+ω_n$ → $\|W_J\|^2\le8ϰx_{s_0+j}$ and $χ^2_J\le\|W_J\|^2+h_n$ | (E5′) |
| (2.2), §2.4 Step 1 | `step12` | Dist 2000–2131 | MERGED into `lemSup_a` | Lemma Sup(a) |
| §2.4 Steps 2, 3 | `BF_rpow_le`, `lr_le`, `step3`; integral part of `step5` | Dist 2132–2327, 2544–2647 | REMOVED (replaced by `lemSup_b`) | Lemma Sup(b) |
| §2.4 Step 4 | `piw_*`, `step4`, `An_le` | Dist 2328–2462 | KEPT | "Non-supersets" |
| §2.4 Step 5 | `step5` | Dist 2463–2701 | RESTATED: $\P(\mathcal E_t\cap\mathcal F_2^c)\le e^{-t}$ with $\mathcal F_2=\{A_nV\le e^{-t}\}$ → $\P(\mathcal F_2^c)\le e^{-t}$ with $\mathcal F_2=\{A_nΥ_{j_1}\le e^{-t}\}$ | "Markov" |
| §2.5 far | `far_core`, `far` | Dist | KEPT | §2.5 |
| §2.6 good, (D9) | `good_slice`; `gamma_upper(_arith)`, `gamma_lower`, `chi_tail`; `Gup`, `Glo`, `chiM` | Dist, PostResid | KEPT (statements identical; the paper proves (D9)(i) directly) | §2.6 |
| Proposition 2.7 | `propXw` | Dist | KEPT (count is now $7+1\le10$) | Prop. 2.7 |
| §2.8, (D8), proof of I(i) | `window`, `cor2g_part1_dist_reduced`; domination | Dist, PostResid, Bridge | KEPT | §2.8 |

### 1.3 §3 (Part I(ii))

| Paper (old) | Lean name(s) | Module area | Fate | New paper item |
|---|---|---|---|---|
| §3.1 $j_*$, $C_*$, $c_0^ϰ$, $C_{\rm sel}$, $c$ | `js`, `Cst`, `c0max`, `cc`; `p1_CstarSel`, `p1_c0Sel`, `p1_CselKappa` | Select, Defs, Thresholds | KEPT | §3.1 |
| §3.1 $c'$, $φ_0$, $η_n$, $ρ_n$, $C_A$, $τ_j$, $x_G$ and the sequences $\tildeδ_n$, $δ''_n$, $υ_n$, $Δ^s_n$, $ω^s_n$, $ε'_n$, $ε^♭_n$, $ι_n$, $λ_n$, $\mathfrak q_n$ (old), $C_{\mathfrak q}$ (old) | `ccp`, `φ0`, `eta`, `rho`, `CA`, `tau`, `xG`, `dtil`, `dpp`, `ups`, `Dels`, `oms`, `epr`, `efl`, `iota`, `lam`, `qn`, `Cq`, their envelopes (`*_le_env`) | Select 34–746, Defs 83–100 | REMOVED; NEW `ρ_u`, and `C_𝔮`, `𝔮_n` of §2 | §3.1 |
| $n_{\rm II}$ | `NII`, `ev_NII`, `exists_nII`, `NII.*` | Select 747–985 | RESTATED: 5 conditions (§3) | "Threshold" |
| (G4′) and its probability | `G4`, `Gn`, `lem3_1_prob`, `Stand.xG_*`, `Stand.G4_radius`; conditional-block score `u_{S∪S_0∣S}` | Select 1183–1377; SelResid | REMOVED; `Gn := good (log n)`; probability $12/n$ → $7/n$ | Lemma 3.1 |
| (S1), (F$_λ$) | `Flam`, `Flam_S0`, `Flam_union`; `floor`, `gram_E2` | Select 1378–1438; SelInst 520–573; SelResid 595–687 | REMOVED; replaced by the input `signal` (§2.5) | Lemma U, "Signal" |
| (S2), (3.1), (S3) | `eps1_le_NN`, `eps1_le_dtil`, `S2c`, `eq3_1` | Select 1439–1516 | MERGED into (E2′), (E3′) of Lemma 2.2 | Lemma 3.1 |
| (S4) | `two_xd_le`, `PR_add_le`, `S4` | Select 1517–1622 | MERGED into (E5′) | (E5′) |
| (S5) | `S5` | Select 1623–1675 | REMOVED | — |
| (S6), $J^{\rm samp}_n$ | `Jsamp`, `S6` | Select 1676–1721 | REMOVED, except its last line ($J_n=S_0$ under A7′(b)), KEPT | Lemma 3.1 |
| Lemma 3.2 | `upsTerm`, `Ups`, `lem3_2` | Select 1722–1862 | MERGED into `lemSup_a` | Lemma Sup(a) |
| Lemma 3.3(a) | `term_bound`, `Ups_measurable`, `lem3_3a` | Select 1863–1938, 2159–2381 | MERGED into `lemSup_b` | Lemma Sup(b) |
| Lemma 3.3(b) | `log_rN`, `log_qn`, `log_Cq`, `log_CqrN_le`, `lem3_3b`, `CqrN_le` | Select 1939–2158 | REMOVED: replaced by $\mathfrak q_n^{ϰ}\le C_𝔮r_{n,ϰ}$ (two lines). `rN_pos`, `rN_le_one`, `inv_sq_le_rN` KEPT (re-proved from (e)) | Sup(b), "The base" |
| Lemma 3.3(c) | `lem3_3c` | Select 2382–2423 | RESTATED: $4eK_{s_0,j_1}Θ^{-1/2}$ → $16e^{ρ_w}K_{s_0,k}Θ^{-2/3}$, at the level $(C_𝔮r_{n,ϰ})^{k+1}$ | Sup(c) |
| (U2), (U3) | `U2`, `U3`; D1/D5 instances | Select 2424–2696; SelInst 383–519 | REMOVED; NEW `lemU` | Lemma U |
| Lemma 3.5 | `lem3_5`, `lem3_5_tail` | Select 2697–2923 | RESTATED: general $κ_n$ → $n^{-2}$ built in, for $\mathcal U=\{S\in Ω^w:J(S)\cap J_n\neq\emptyset\}$; the exponent computation of the tail is unchanged | Lemma 3.5 |
| §3.5 | final assembly | Select 2924–3252; Bridge 340–537; SelResid 1019–1085 | KEPT in shape; constants $16e^{ρ_w}$, $Θ^{-2/3}$, $\lceil21/ε\rceil$ | §3.5 |
| interfaces | `RedSetting`, `P1DistInputs`; `P1SelAt`, `P1SelInputs`, `Stand`; `mkRed`; residual interfaces | Dist 937–1126; Select 1047–1182; DistInst; SelInst 574–794; SelResid 713–1018 | RESTATED as in §2.2 and §2.5 | — |

## 2. The new lemmas, as Lean should prove them

### 2.1 Lemma SC (Tools)

(a) `lemSC_cumulant`: unchanged.

(b) NEW `lemSC_net_tail`. Hypotheses as `lemSC_tail` up to `hd`, then
```
{x : ℝ} (hx : 0 < x) (hxn : Real.sqrt (2 * x) ≤ Real.sqrt n / (4 * bSC L K)) :
P n {D | 8 * varkappa * x < scoreSum tr n d Dset Λ D ⬝ᵥ scoreSum tr n d Dset Λ D}
  ≤ ENNReal.ofReal (5 ^ d * Real.exp (-x + 9 * bSC L K ^ 3 * x ^ (3/2 : ℝ) / Real.sqrt n))
```
Proof: half-net (`SphereNetHyp`, `vec_norm_le_of_half_net`), `lemSC_cumulant` at `θ = √(2x/ϰ)·a`, Chernoff at level
`√(2ϰx)`: exponent `−2x + x + 3b³(2x/ϰ)^{3/2}/√n`. The "Truncation" paragraph of the present proof of `lemSC_tail`
is the same argument with a cruder exponent and can be adapted.

(c) NEW `lemSC_crit_mgf`. Hypotheses as `lemSC_trunc_mgf` up to `hDq`, then
```
(hd : 1 ≤ d) (hvk : 1 ≤ varkappa) {R : ℝ} (hR0 : 0 ≤ R) (hRd : 4 * (d : ℝ) ≤ R ^ 2)
(hRn : 16 * bSC L K * R ≤ Real.sqrt n) :
∫⁻ D, (if W D ⬝ᵥ W D ≤ R ^ 2 then ENNReal.ofReal (Real.exp ((W D ⬝ᵥ W D) / (2 * varkappa))) else 0) ∂(P n)
  ≤ ENNReal.ofReal (2 * Real.exp (24 * bSC L K ^ 3 * R ^ 3 / Real.sqrt n)
        * (4 * Real.exp 1 * R ^ 2 / d) ^ ((d : ℝ) / 2))         -- W D := scoreSum tr n d Dset Λ D
```
Two routes; the Lean pod chooses.
- **Route B (recommended, about 60–100 lines).** From the existing `lemSC_trunc_mgf` at
  `lam := (1 - d / R^2) / vkR varkappa b R n`. Its hypotheses hold: `0 < lam` (`d/R² ≤ 1/4`), `lam ≤ 1` and
  `lam * vkR < 1` (`vkR ≥ ϰ ≥ 1`). On `‖W‖² ≤ R²`: `exp(‖W‖²/(2ϰ)) ≤ exp(lam‖W‖²/2) · exp((1/ϰ − lam)R²/2)` and
  `(1/ϰ − lam)R² = R²(vkR − ϰ + ϰd/R²)/(ϰ·vkR) ≤ 24b³R³/√n + d`. With
  `(1 − lam·vkR)^{−d/2} = (R²/d)^{d/2} ≥ 1 ≥ e^{−2R²}` this gives `2e^{12b³R³/√n}(eR²/d)^{d/2}`, below the stated bound.
- **Route A (the paper's proof).** Shifted Gaussian (`e^{‖w‖²/(2ϰ)}1{‖w‖≤R} ≤ 2∫_{‖g‖≤2R} e^{gᵀw/√ϰ} dγ_d`), Tonelli,
  `lemSC_cumulant` inside the ball, then `E[e^{χ²_d/2}; χ²_d ≤ τ] ≤ (eτ/d)^{d/2}` (paper `A2:chisq`(b)). Then
  `lemSC_trunc_mgf` can be deleted.

(1.1) NEW, small. For `IsWhitenedBlock tr n Dset.card Dset Λ` and `… Λ'` on the same `Dset`:
`scoreSum … Λ' D = O *ᵥ scoreSum … Λ D` with `O` orthogonal (`O = Λ' Λ⁻¹`, `O Oᵀ = Λ' Corr(x_D) Λ'ᵀ = 1`). Form
used: for disjoint `J`, `S₀`: `‖W_{S₀∪J ∣ S₀}‖² ≤ ‖W_{S₀∪J}‖²`, because `(u_{S₀}, u_{S₀∪J∣S₀})` is a whitened block of
full dimension in `S₀ ∪ J` (already in Tools 1911–2146).

### 2.2 Inputs of the shared core

In the abstract input record (now `P1DistInputs`; see §4 for a suggested `P1CoreInputs`), replace `SCbT`, `SCbJ`,
`SCcJ` by
```
SCnetT : ∀ T, 1 ≤ T.card → T.card ≤ P.q n → ∀ x, 0 < x → Real.sqrt (2*x) ≤ Real.sqrt n / (4*P.bS) →
  X.μ {ω | 8 * P.vk * x < X.WT ω T}
    ≤ ENNReal.ofReal (5 ^ T.card * Real.exp (-x + 9*P.bS^3*x^(3/2:ℝ)/Real.sqrt n))
SCcritJ : ∀ J, Disjoint J X.S0 → 1 ≤ J.card → J.card ≤ X.mbar → ∀ R, 0 ≤ R → 4 * (J.card:ℝ) ≤ R^2 →
  16 * P.bS * R ≤ Real.sqrt n →
  ∫⁻ ω, (if X.WJ ω J ≤ R^2 then ENNReal.ofReal (Real.exp (X.WJ ω J / (2*P.vk))) else 0) ∂X.μ
    ≤ ENNReal.ofReal (2 * Real.exp (24*P.bS^3*R^3/Real.sqrt n) * (4*Real.exp 1*R^2/J.card)^((J.card:ℝ)/2))
WJ_le_WT : ∀ ω J, Disjoint J X.S0 → X.WJ ω J ≤ X.WT ω (X.S0 ∪ J)
```
(`WT`, `WJ` are squared norms, as now.) `E3prob`, `E3mono`, `des` (`PRT`, `PRJ`, `D10`, `DG`, `E`, `C`), `Bb`, `Bc`
and the (D1)–(D4) fields are unchanged. `DistInst` supplies the three new fields from §2.1.

### 2.3 Good event, Lemmas 2.1 and 2.2

- `good t ω := E3 δ_n ω ∧ (N1′) ∧ ∀ T, 1 ≤ T.card → T.card ≤ q → WT ω T ≤ 8 * ϰ * x_{T.card}`,
  `x_d := d * (Real.log (5 * p) + 1) + t`.
- `lem2_1 : 1 ≤ t → t ≤ (log n)^2 → μ (good t)ᶜ ≤ 7 * exp (-t)`. Count `1 + 4 + 2/(e−1)`; the 2 is `e^{ϱ_n} ≤ 2`.
  Uses `x_d ≤ C_R²(log n)²/12`, hence `√(2x_d) ≤ C_R log n ≤ √n/(4b)` and `9b³x_d^{3/2}/√n ≤ ϱ_n`.
- `lem2_2` on `good t`, for **all** `1 ≤ t ≤ (log n)²`: (E0), with `WT ω T ≤ C_R²(log n)²`; (E1′);
  (N2′): `Pe ω T ≤ WT ω T + h_n` and `Pe ω T ≤ C_N (T.card * log n + t)`; (N3′); (E2′): `1/2 ≤ sy2 ω ≤ 2(M_E+1)`;
  (E3′): `N (1 − ε₂ t) ≤ Q ω S` and `ε₂ t ≤ 1/2` for `S ⊇ S₀`, `|S| ≤ q`; (E5′): `WJ ω J ≤ 8ϰ x_{s₀+j}` and
  `chi2 ω J ≤ WJ ω J + h_n`.
  The scalar inequality behind (N2′) and (E5′) is the paper's (2.3):
  `0 ≤ w → w ≤ C_R log n → 0 ≤ a → a ≤ Δ_n → (1 + 5δ_n)(w + a)² ≤ w² + h_n` (uses `1 + 5δ_n ≤ 2`).
  (E2′) uses `2|μ_cᵀe| ≤ 2‖μ‖ √((s+1)C_N) log n` in place of `2‖μ‖√(2C_N t)`.
- (E4′) for `t` in (2.1) only, as now.

### 2.4 The superset lemma

```
def aSup (X) (j : ℕ) : ℝ := X.w (X.s0 + j) / X.w X.s0 * (P.cD * (n + 1)) ^ (-(j : ℝ) / 2)
def UpsK (X) (k : ℕ) (ω : Ω) : ℝ :=
  2 * Real.exp P.rhow * ∑ J ∈ supJ X.p X.S0 X.mbar k,      -- Disjoint J S₀, k < J.card ≤ min m̄ (p − s₀)
    aSup X J.card * (if X.WJ ω J ≤ P.CW * J.card * Real.log n then Real.exp (X.WJ ω J / 2) else 0)
def qSup (P) (p n : ℕ) : ℝ :=
  2 ^ (-(1 / P.vk)) * (p : ℝ) ^ (1 - 1 / P.vk) * (P.cD * (n + 1)) ^ (-(1 / (2 * P.vk)))
    * Real.sqrt (4 * Real.exp 1 * P.CW * Real.log n)
```
- `lemSup_a (hI : CondI P n) (I : inputs) {t : ℝ} (ht1 : 1 ≤ t) (ht2 : t ≤ (Real.log n)^2) (k : ℕ)
  (hk : t ≤ (k + 1) * Real.log n) {ω} (hω : X.good t ω) :
  ∑ J ∈ supJ X.p X.S0 X.mbar k, X.ell ω (X.S0 ∪ J) / X.ell ω X.S0 ≤ UpsK X k ω`.
  Proof: (2.2) (the first half of `step12`); `ν/(2b+Q) ≤ (1+ε₃)/2` from (E3′); `chi2 ≤ WJ + h_n`;
  exponent `≤ WJ/2 + ρ_w/2 + ς_n ≤ WJ/2 + ρ_w + log 2`; the indicator is 1 by (E5′) and `hk`
  (`WJ ≤ 12((s₀+j)(A+1) log n + t) ≤ C_W j log n`).
- `lemSup_b (hI) (I) (k : ℕ) :
  ∫⁻ ω, ENNReal.ofReal (UpsK X k ω ^ (1 / P.vk)) ∂X.μ
    ≤ ENNReal.ofReal (16 * Real.exp P.rhow * ∑ j ∈ Finset.Ioc k jbar, ((j : ℝ) + 1) ^ X.s0 * qSup P X.p n ^ j)`.
  Proof: `rpow_sum_le` (exists in Dist 920 and Select 1870), `SCcritJ` at `R² = C_W j log n`
  (`R ≤ C_R log n`, remainder `≤ ϱ_n ≤ log 2`), `D3b`, count `≤ choose (p − s₀) j`. Measurability as
  `Ups_measurable`.
- Scalar facts: `qSup P p n ^ P.vk ≤ C_𝔮 * rNKappa n p P.vk`; `Real.exp s * qSup P p n ≤ (n:ℝ) ^ (-(ϑ / (4ϰ)))` and
  `≤ 1/2` (condition (e), `p ≤ n^A`); hence `∑_{j>k} (j+1)^{s₀} q^j ≤ Ksel s₀ k * q^(k+1)` (`sum_tail_le_Ksel`) and
  `≤ 2 * (n:ℝ) ^ (-(ϑ (k+1) / (4ϰ)))`.
- `lemSup_c (Θ : ℝ) (hΘ : 1 ≤ Θ) (k : ℕ) :
  X.μ {ω | Θ * (C_𝔮 * rNKappa n X.p P.vk) ^ (k + 1) < UpsK X k ω}
    ≤ ENNReal.ofReal (16 * Real.exp P.rhow * Ksel X.s0 k * Θ ^ (-(2/3 : ℝ)))`.

`UpsK` does not depend on `t` and is defined off the good event. Empty index sets give 0.

Density call (Dist): `F2 t := {ω | A_n * UpsK X (j₁ t) ω ≤ exp (-t)}`; for `t` in (2.1),
`μ (F2 t)ᶜ ≤ exp (-t)` by Markov at power `1/ϰ`, the second form of `lemSup_b`, `Cj_th` (`C_jϑ/(4ϰ) = 4`) and
`4 C_5 e^{-2t} ≤ e^{-t}` (`t ≥ 8 log C_5`); on `good t ∩ F2 t`, `π^w(|S| > d_t) ≤ e^{-t}` by `step4` and `lemSup_a`
at `k = j₁` (`t ≤ (j₁+1) log n` as `C_j ≥ 1`). `propXw`: `μ (good t ∩ F2 t)ᶜ ≤ 8e^{-t} ≤ 10e^{-t}`.

### 2.5 Lemma U and the selection core (Select)

Fields that Lemma U reads on a data set `D` of the good event. They replace `floor`, `gram_E2`, `th2_ge`, `D5`,
`D6`, `D1Q` (at `g = 1`) and the conditional-block score of `SelResid`:
```
signal   : ∀ S j, j ∈ S0 \ S → (S ∪ S0).card ≤ qw → (S \ S0).card ≤ js pp S0.card →
             n / 2 * (pp.φ * bj j) ^ 2 ≤ Delta D S            -- on E₂(q); uses SmallSetFloorKappa
Q_ge_RS  : ∀ S, RS D S ≤ Q D S                                 -- (D1) upper, no floor
ridge_up : ∀ T, T.Nonempty → T.card ≤ qw → Q D T ≤ RS D T + (1 + 1/g₀) * yc2 D / (n + 1)   -- (D1) lower with (WF)
pyth     : ∀ S, RS D S - RS D (S ∪ S0) = VS D S                -- exists
sqrtV    : ∀ S, Real.sqrt (Delta D S) - Real.sqrt (NS D S) ≤ Real.sqrt (VS D S)             -- exists
NS_le_Pe : ∀ S, NS D S ≤ Pe D (S ∪ S0)
```
plus, from the core at `t = log n`: (N2′) additive form, (S), (E1′), (E2′), `Q D S0 ≤ e2 + B`, `Qmono`, (D2),
(D3a), `ell_def`.

`signal` is the only new mathematics in the instantiation. At the concrete level:
`Delta D S = min over (a, b supported on S) of ∑ᵢ (xᵢᵀβ − a − xᵢᵀb)²` (centring absorbs `a`; the column scaling `D_x`
is absorbed in `b`); each competitor is `a' + wᵀζᵢ`, `w` supported on `S ∪ S₀`, `w_j = β_j sd(x_j)` for `j ∉ S`;
`E₂(q)` (`lemE3_ii`) gives `≥ n/2 · wᵀ Corr(x_{S∪S₀}) w`; `SmallSetFloorKappa.floor` at `J = S \ S₀` gives
`≥ φ² w_j²`. The present `gram_E2` (SelResid, after `Design/B2.gram_floor`) already has the `E₂(q)` step for
vectors in the column span; the change is to stop at the population quadratic form.

```
lemma lemU (hv : pp.Valid) (hS : Stand pp n p S0 m) (I) {D} (hD : D ∈ Gn I) {S : Finset (Fin p)}
    (hSm : S.card ≤ m) {j : Fin p} (hj : j ∈ S0 \ S) (hjJ : j ∈ Jn)
    (hJ' : (S \ S0).card ≤ js pp S0.card) :
    I.ell D S / I.ell D (S ∪ S0) ≤ (n : ℝ) ^ (-(2 : ℝ))
```
Scalar steps: `Delta ≥ 4c log n` (`c = C_β²/16`; `log(p√n) ≥ ½ log n`);
`NS ≤ Pe ≤ 8ϰ(A(s₀+j_*)+1) log n + 32(s₀+j_*) + 1 ≤ 4ϰC_* log n ≤ c log n`
(`4C_* − 8(A(s₀+j_*)+1) = 20s₀ + 4A(j_*−2s₀) + 12 log(j_*+1) + 4 ≥ 4(s₀+j_*)` from `js_ge`; `log n ≥ 9`);
`VS ≥ c log n`; `Q S − Q (S∪S₀) ≥ c log n − ρ_u ≥ 0`; `2b + Q (S∪S₀) ≤ 2N`;
`ν log(1 + x) ≥ (n/4) min(x, 1)`; `min((c log n − ρ_u)/8, n/4) ≥ (s₀(A+1)+2) log n`; weights and determinants
`≤ n^{s₀(A+1)}`.

`lem3_5`: for `𝒰 := {S ∈ Ω^w : (S₀ \ S) ∩ J_n ≠ ∅}`, on `Gn`:
`∑_{S∈𝒰} ell S / ell S₀ ≤ 2^{s₀} n^{-2} (1 + UpsK 0) + 2^{s₀} (2p)^{s₀} (n+1)^{s₀/2} UpsK j_*`; and
`μ {Θ r < (2p)^{s₀}(n+1)^{s₀/2} UpsK j_*} ≤ 16 e^{ρ_w} Ksel s₀ j_* Θ^{-2/3}` from `lemSup_c` at `k = j_*` and the
present exponent computation.

Final assembly: `Gn := good (log n)`, probability `7/n` (so `⌈21/ε⌉`); `Θ_ε` from
`16 e^{ρ_w} max_{s₀≤s} max(Ksel s₀ 0, Ksel s₀ j_*) Θ^{-2/3} ≤ ε/3`; common witness
`K_ε := 2^s (1 + Θ_ε C_𝔮 + Θ_ε) + Θ_ε C_𝔮`. It depends on `(ε, s, A, ϰ, c_ψ, κ̄)` only, so it is fixed before `c_w`.
The `s = 0` witness of Bridge 345–346 is unchanged.

## 3. The `n ≥ n_*` conditions

All are inequalities in `n` alone, with parameters `(s, A, L, c_ψ, κ̄, K, ϰ, c_w)`. None contains `p`, `s₀`, `m̄` or
`t`: uniformity over `2 ≤ p ≤ n^A`, `s₀ ≤ s`, `s ≤ m̄ ≤ c_w log n`, `1 ≤ t ≤ (log n)²` is built into the sequences
(`δ_n` uses `log(9n^A)`; `ε_1^*`, `ε_2^*` are the values at `t = (log n)²`, and `ε_i ≤ ε_i^*`). The onset `n_c` of A4,
A5, (R2) at the window `c_w + s` is separate and depends on the sequence of laws, as now.

| Condition | Used in | Holds eventually because |
|---|---|---|
| (a) `n ≥ max{e⁸, 2s}`, `c_w log n ≥ s`, `q ≥ max{1, s}` | (E0), cap | — |
| (b) `δ_n ≤ min{1/8, 1/K}`, `640K⁴(log n)² ≤ n` | E3, PR, (N1′), (N2′) | `δ_n ≍ log n/√n` |
| (c) `ϱ_n := 24b³C_R³(log n)³/√n ≤ log 2` (implies `16 b C_R log n ≤ √n`) | SC(b), SC(c) | log power over `√n` |
| (d1) `ε_1^* + 3(s+1)C_N(log n)²/N ≤ 1/2` | (E2′) | same |
| (d2) `ε_2^* ≤ 1/2` | (E3′) | `q ≤ (c_w+s) log n` |
| (d3) `h_n ≤ 1` | (N2′), Lemma U | `δ_n(log n)² → 0` |
| (d4) `ς_n := ½ε₃(ρ_w + C_R²(log n)²) + ½(1+ε₃)h_n ≤ log 2` | Sup(a) | `ε₃(log n)² → 0` |
| (d5) `b̄ + B + N(1+ε_1^*) ≤ 2N` | §2.5, Lemma U | — |
| (d6) `(log n)² ≤ 8n/Λ`, `C_v log n ≤ √n` | §2.5, §2.6 | — |
| (e) `e^s C_𝔮^{1/ϰ}(log n)^{1/2} ≤ n^{3ϑ/(4ϰ)}`, `n^{ϑ/(4ϰ)} ≥ 2` | Sup(b); `r_{n,ϰ} ≤ 1` | `ϑ > 0` |
| (II-1) `log n ≥ 9`, `ρ_u ≤ 48 log n`, `n/4 ≥ (s(A+1)+2) log n` | Lemma U | — |
| (II-2) `2^{1.5s} C_𝔮^{j_*+1}(log n)^{ϰj_*/2} n^{-ϑ} ≤ 1` for each `1 ≤ s₀ ≤ s` | Lemma 3.5 tail | finitely many `j_*(s₀)` |

`n_I`: (a)–(e). `n_II`: `n_I`, (II-1), (II-2); it no longer depends on `φ` or `C_β`. Level facts used with (2.1)
only: `t ≥ 16`, `s log n ≤ t`, `(s₀+1) log n ≤ 2t`, `n^{(A+1)s₀} ≤ e^t`, `t ≥ 8 log C_5`.

## 4. Suggested parallel work split

The present tree proves the good event twice (`Dist.lem2_1`, `lem2_2_tier1` and the SelResid copies) because
`P1DistInputs` carries posterior-draw fields. With the superset lemma shared as well, one core file with a
minimal input record (the fields of `P1DistInputs` up to `sy2_eq`, changed as in §2.2; no `post_*`, `Gup`, `Glo`,
`chiM`, `muErr_le`, `dH_*`) serves both halves. Sizes are rough.

| Track | Module area | Work | Depends on | New / removed lines |
|---|---|---|---|---|
| **T** | Tools | `lemSC_net_tail`, `lemSC_crit_mgf` (Route B), identity (1.1) | — | +250–350 |
| **C1** | Defs, Thresholds, new `Part1/Core` | constants `C_W`, `C_𝔮`, `C_R`; sequences; `CondI` (a)–(e), `exists_nI`; `P1CoreInputs`; `good`; `lem2_1`; `lem2_2` | statements of T only (as input fields) | +700–900, mostly moved from Dist 1127–1916 and Thresholds |
| **C2** | `Part1/Core` | `aSup`, `UpsK`, `qSup`; `lemSup_a/b/c`; scalar facts | C1 (interfaces) | +450–600 (adapting `step12`, `lem3_3a`) |
| **D** | Dist, DistInst, PostResid | new `step5`; remove Steps 2–3 and `lam_*`, `Gam_*`; supply `SCnetT`, `SCcritJ`, `WJ_le_WT`; §2.5–§2.8 untouched | C1, C2, T | net about −450 in Dist; +100–150 in DistInst |
| **S** | Select, Defs | new `SelPar` (no sequences), `NII` (5 conditions), `lemU`, `lem3_5`, final assembly; remove the REMOVED items of §1.3 | C1, C2 | +700–900 for about −2,300 |
| **I** | SelInst, SelResid | `signal`, `ridge_up`, `NS_le_Pe`; remove floor, D5, D6 instances, conditional-block score, the rerun of the good event | S (field statements), T | +250–350 for about −800 |
| **F** | Bridge, PostResid, Proof | imports; statement guard; `check.sh` FINAL | all | ≈ 0 |

T and C1 start at once (C1 against the input-field statements of §2.2). C2 follows C1. D and S+I are independent
of each other once the statements of `lemSup_a/b/c` are fixed, so they can start from those statements before C2
compiles. Estimated total: 1,300–1,900 lines written, net −1,200 to −1,900 in `Part1/`.

## 5. What does not change

- The eight headers of `Cor2G/Proof.lean`, `Statement.lean`, and every witness a header binds: `p1_cH`, `p1_M0`
  (Part I(i)); `p1_CselKappa`, `p1_c0Sel`, `p1_CstarSel`, `j0kappa` (Part I(ii)).
- All density constants keep their values: `C_j, C_N, C_d, C_P, C_x, Λ, C_Q, b̄, C_β', C_v, C_X, C_⋆, C_5, M_{0⋆},
  ρ_w, g_0, c_D, M_E, M_C, B`.
- Part II and its Lean. Lemma B(b) keeps 640.

New constants: `C_W := 12((s+1)(A+1)+1)`; `C_𝔮 := (4eC_W)^{ϰ/2}/(2√c_D)` (replaces `p1_CqSel`);
`ρ_u := 2(1+1/g₀)(M_E+1)`. Changed: `C_R := (C_W(c_w+s+1))^{1/2}` (was `(48((c_w+s)(A+2)+1))^{1/2}`); it occurs in
thresholds only.

## 6. Existing Lean lemmas that remain valid as stronger statements

- `lemSC_tail`: no longer cited by the paper. If the Lean pod prefers not to touch the event: the old `good` (two
  families, bound `ϰ̄_n(2d + 3x'_d)`, `x'_d = d(log p + 1) + t`) implies the new (S) when `ϰ̄_n ≤ 2`, since
  `2(2d + 3x'_d) ≤ 8(d log(5p) + d + t)`. Cost: the old conditions `ϰ̄_n ≤ 2` and the old `C_R` stay, and the
  probabilities are `9e^{-t}` and `9/n` (then `10e^{-t}` in `propXw` is attained exactly, and `⌈27/ε⌉` in §3.5).
- `lemSC_trunc_mgf`: feeds Route B of §2.1.
- `lemPR`, `lemPR_full`: used as stated; the additive forms come from (2.3).
- `gamma_upper`, `gamma_lower`, `chi_tail`: statements unchanged.
- `Ksel`, `Ksel_le`, `sum_tail_le_Ksel`, `rpow_sum_le`, `card_small_sets`, `card_undJ`, `D11`, `step4`, `An_le`.

## 7. Points to check when formalising

- `lemSup_a` needs `t ≤ (k+1) log n`. The calls are `k = j₁(t)` (density) and `t = log n`, `k ∈ {0, j_*}`.
- `ℱ₂` is an event of the rows alone.
- (E2′) on the full range is what makes the posterior defined on `𝒢_n`; it replaces (S2), (S3).
- Lemma U uses the weak floor `g₀` on `D = S ∪ S₀` (nonempty as `s₀ ≥ 1`; `|D| ≤ m̄ + s ≤ q`), never `Nφ₀²`.
- `K_ε`, `Θ_ε` are built before `c_w`; `C_R` (which contains `c_w`) occurs in thresholds only.
- `ϰ = 1`: the power is 1, `rpow_sum_le` is an equality, and `Θ^{-1} ≤ Θ^{-2/3}`.
- The paper's (D9)(i) now has a direct proof; `gamma_upper` needs no change.
