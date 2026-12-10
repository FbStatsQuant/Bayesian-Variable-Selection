# P1B Cor2G — frozen v5 interface (Track B, W2-B)

Source of truth: `LEAN_SKETCH_PART1.md` v5 (`17d0720a`) §§2.2–2.5, §3, §4.1, §7 and `REVIEW_LEAN_SKETCH_V5.md`
(`9e4d55de`, READY-WITH-NOTES). **Authoring-only: nothing below has been compiled.** The §7 elaboration check is in
`Core.lean` (section `ElabCheck`); it must pass at the first compile before C, D, S, R make compile claims.

All declarations live in `namespace SmcBvs.Cor2G` unless stated otherwise.

## 0. Files and imports (owned by Track B)

| File | Imports | Owns |
|---|---|---|
| `Part1/Defs.lean` | `Cor2G.Statement` | `p1_*` scalars; NEW `p1_CW`, `p1_Cq`, `p1_rhou`; RESTATED `p1_CR := √(p1_CW s A · (cw + s + 1))`; REMOVED `p1_lam`, `p1_Gamma`, `p1_vkbar`, `p1_CA`, `p1_CqSel` |
| `Part1/Base.lean` | `Part1.Defs` | `P1Par` + accessors; sequences; `structure CondI`; `abbrev P1Par.CondI`; `SelPar`, `SelPar.Valid`, `toP1Par`; `Ksel` family; `rpow_sum_le` |
| `Part1/Thresholds.lean` | `Part1.Base` | constant lemmas; `P1D` helpers; `P1Par` lemmas, `ev_CondI`, `exists_nI`; `CondI.*` consequences |
| `Part1/Core.lean` | `Part1.Base`, `Part1.Thresholds`, `Posterior.ClosedForm` | `RowSetting` + accessors + derived defs; `DesFacts`; `P1CoreInputs`; `RowSetting.Lem22`, `Lem22E4`, `Lem22.N2`; §7 checks. Track C adds its proofs **to this file**. |

`P1BThresholds.lean` is deleted. Its §5–§6 (selection-only) stay in git at `ff5ca657` (see §4 below).

## 1. Frozen definitions (Base, Core)

### 1.1 Parameters (Base)

```lean
structure P1Par where
  s : ℕ; A L cψ κbar K vk cw : ℝ
  hA : 1 ≤ A; hL : 1 ≤ L; hcψ : 0 < cψ; hκbar : 0 < κbar; hK : 1 ≤ K
  hvk1 : 1 ≤ vk; hvk2 : vk < 1 + 1 / (2 * A); hcw : 0 < cw
-- accessors (namespace P1Par): th Cj CW Cq CN Cd CP Cx Lam CQ bbar Cb Cv CX Cst C5 M0s ME MC B g0 cD rhow rhou bS CR cH M0
-- (no lam, Gam, CA, vkn, om, lam2)
structure SelPar where s : ℕ; A L cψ κbar K vk φ Cβ cw : ℝ
structure SelPar.Valid (pp : SelPar) : Prop  -- one_le_s one_le_A one_le_L cψ_pos κbar_pos one_le_K one_le_vk vk_lt φ_pos φ_le Csel_lt cw_pos
abbrev toP1Par (pp : SelPar) (hv : pp.Valid) : P1Par   -- top level of SmcBvs.Cor2G (was P1SelResid.toP1Par)
```

### 1.2 Sequences (Base, `namespace P1Par`, `variable (P : P1Par)`)

```lean
def q (n : ℕ) : ℕ := p1_q P.s P.cw n
def dn (n : ℕ) : ℝ := p1_delta P.s P.A P.L P.cw n
def j1 (n : ℕ) (t : ℝ) : ℕ := ⌈P.Cj * t / Real.log n⌉₊
def rho (n : ℕ) : ℝ := 24 * P.bS ^ 3 * P.CR ^ 3 * (Real.log n) ^ 3 / Real.sqrt n
def eps1 (n : ℕ) (t : ℝ) : ℝ := 44 * P.K ^ 2 * Real.sqrt (t / n)
def eps2 (n : ℕ) (t : ℝ) : ℝ := P.eps1 n t + 1.5 * P.CN * ((P.q n : ℝ) * Real.log n + t) / n
def eps1Star (n : ℕ) : ℝ := P.eps1 n ((Real.log n) ^ 2)
def eps2Star (n : ℕ) : ℝ := P.eps2 n ((Real.log n) ^ 2)
def eps3Star (n : ℕ) : ℝ := ((n : ℝ) + 0.02) / (((n : ℝ) - 1) * (1 - P.eps2Star n)) - 1
def Del (n : ℕ) : ℝ := P.dn n * (3 * P.CR + 3 * P.K) * Real.log n
def hn (n : ℕ) : ℝ := 5 * P.dn n * P.CR ^ 2 * (Real.log n) ^ 2 + 2 * (2 * P.CR * Real.log n * P.Del n + P.Del n ^ 2)
def sig (n : ℕ) : ℝ := (1 / 2) * P.eps3Star n * (P.rhow + P.CR ^ 2 * (Real.log n) ^ 2) + (1 / 2) * (1 + P.eps3Star n) * P.hn n
def qSup (p n : ℕ) : ℝ := (2 : ℝ) ^ (-(1 / P.vk)) * (p : ℝ) ^ (1 - 1 / P.vk) * (P.cD * ((n : ℝ) + 1)) ^ (-(1 / (2 * P.vk))) * Real.sqrt (4 * Real.exp 1 * P.CW * Real.log n)
```

Equation lemmas (Thresholds): `P.rho_eq`, `P.Del_eq`, `P.hn_eq`, `P.sig_eq` (all `rfl`; use `rw [P.hn_eq]`, not
`unfold hn`, because `hn` is also a common hypothesis name).

### 1.3 The threshold `n_I` (Base)

```lean
structure CondI (P : P1Par) (n : ℕ) : Prop where
  a_exp : Real.exp 8 ≤ (n : ℝ)
  a_2s : 2 * P.s ≤ n
  a_cw : (P.s : ℝ) ≤ P.cw * Real.log n
  a_q1 : 1 ≤ P.q n
  a_sq : P.s ≤ P.q n
  b_d : P.dn n ≤ 1 / 8
  b_dK : P.dn n * P.K ≤ 1
  b_640 : 640 * P.K ^ 4 * (Real.log n) ^ 2 ≤ (n : ℝ)
  c_rho : P.rho n ≤ Real.log 2
  d1 : P.eps1Star n + 3 * ((P.s : ℝ) + 1) * P.CN * (Real.log n) ^ 2 / ((n : ℝ) - 1) ≤ 1 / 2
  d2 : P.eps2Star n ≤ 1 / 2
  d3 : P.hn n ≤ 1
  d4 : P.sig n ≤ Real.log 2
  d5 : P.bbar + P.B + ((n : ℝ) - 1) * (1 + P.eps1Star n) ≤ 2 * ((n : ℝ) - 1)
  d6_lam : (Real.log n) ^ 2 ≤ 8 * (n : ℝ) / P.Lam
  d6_Cv : P.Cv * Real.log n ≤ Real.sqrt n
  e_q : Real.exp P.s * P.Cq ^ (1 / P.vk) * (Real.log n) ^ (1 / 2 : ℝ) ≤ (n : ℝ) ^ (3 * P.th / (4 * P.vk))
  e_two : 2 ≤ (n : ℝ) ^ (P.th / (4 * P.vk))
abbrev P1Par.CondI (P : P1Par) (n : ℕ) : Prop := CondI P n   -- so `P.CondI n` also works
```

### 1.4 The row layer (Core)

```lean
structure RowSetting (P : P1Par) (n : ℕ) (Ω : Type*) [MeasurableSpace Ω]
    (μ : Measure Ω) (p : ℕ) (S0 : Finset (Fin p)) (mbar : ℕ) where
  hp2 : 2 ≤ p
  hpA : (p : ℝ) ≤ (n : ℝ) ^ P.A
  hS0 : S0.card ≤ P.s
  hmbar1 : P.s ≤ mbar
  hmbar2 : (mbar : ℝ) ≤ P.cw * Real.log n
  w : ℕ → ℝ
  Dd Q : Ω → Finset (Fin p) → ℝ          -- (declared one per line in the file, in this order)
  sy2 e2 sE eb : Ω → ℝ
  Pe chi2 Lk cr eMe ctr : Ω → Finset (Fin p) → ℝ
  mu2 th2 : Ω → ℝ
  WT WJ : Ω → Finset (Fin p) → ℝ         -- WJ ω J = ‖𝖶_{S₀∪J ∣ S₀}‖² (residual score)
  E3 : ℝ → Ω → Prop
  exc : Ω → Prop
-- index accessors (abbrev, unused explicit receiver): X.μ : Measure Ω, X.p : ℕ, X.S0 : Finset (Fin X.p), X.mbar : ℕ
```

Derived (`namespace RowSetting`, `variable (X : RowSetting P n Ω μ p S0 mbar)`); binder types use `Fin X.p`, bodies
use the accessors `X.S0`, `X.p`, `X.mbar` (as in the frozen `Dist.lean`):

```lean
def s0 : ℕ := X.S0.card
def b (ω : Ω) : ℝ := b0 * X.sy2 ω
def nu (_X : RowSetting P n Ω μ p S0 mbar) : ℝ := nuPost n
def ell (ω : Ω) (S : Finset (Fin X.p)) : ℝ := X.w S.card * X.Dd ω S ^ (-(1 / 2 : ℝ)) * (2 * X.b ω + X.Q ω S) ^ (-X.nu)
def Omw : Finset (Finset (Fin X.p)) := (Finset.univ : Finset (Finset (Fin X.p))).filter fun S => S.card ≤ min X.mbar (capK n X.p)
def xd (d : ℕ) (t : ℝ) : ℝ := (d : ℝ) * (Real.log (5 * (X.p : ℝ)) + 1) + t
def BF (ω : Ω) (J : Finset (Fin X.p)) : ℝ := X.ell ω (X.S0 ∪ J) / X.ell ω X.S0
def Jbig (k : ℕ) : Finset (Finset (Fin X.p)) := (Finset.univ \ X.S0).powerset.filter fun J => k < J.card ∧ J.card ≤ X.mbar
def jbar : ℕ := min X.mbar (X.p - X.s0)
def K11 : ℝ := Real.exp (X.s0 * Real.log (2 * X.p) + X.s0 / 2 * Real.log ((n : ℝ) + 1))
def aSup (j : ℕ) : ℝ := X.w (X.s0 + j) / X.w X.s0 * (P.cD * ((n : ℝ) + 1)) ^ (-(j : ℝ) / 2)
def UpsK (k : ℕ) (ω : Ω) : ℝ := 2 * Real.exp P.rhow * ∑ J ∈ X.Jbig k,
    X.aSup J.card * (if X.WJ ω J ≤ P.CW * J.card * Real.log n then Real.exp (X.WJ ω J / 2) else 0)
def N1 (t : ℝ) (ω : Ω) : Prop := |X.sE ω - n| ≤ Real.sqrt (640 * P.K ^ 4 * n * t) ∧ (n : ℝ) * X.eb ω ^ 2 ≤ 2 * P.K ^ 2 * t
def ST (t : ℝ) (ω : Ω) : Prop := ∀ T : Finset (Fin X.p), 1 ≤ T.card → T.card ≤ P.q n → X.WT ω T ≤ 8 * P.vk * X.xd T.card t
def good (t : ℝ) (ω : Ω) : Prop := X.E3 (deltaE3 P.L n X.p (P.q n) t) ω ∧ X.N1 t ω ∧ X.ST t ω
```

`DesFacts P n X δ ω` (row-only, **no `D8`**): fields `noexc DG D10 E C PRT PRJ`, statements verbatim from Dist
1034–1048 with `Finset (Fin X.p)` binders.

`P1CoreInputs P n X : Prop`: fields of the former `P1DistInputs` from `E3prob` to `sy2_eq` (Dist 1056–1105), `des`
returning the row-only `DesFacts`, and in place of `SCbT`, `SCbJ`, `SCcJ`:

```lean
  SCnetT : ∀ T : Finset (Fin X.p), 1 ≤ T.card → T.card ≤ P.q n → ∀ x : ℝ, 0 < x →
    Real.sqrt (2 * x) ≤ Real.sqrt n / (4 * P.bS) →
    X.μ {ω | 8 * P.vk * x < X.WT ω T}
      ≤ ENNReal.ofReal (5 ^ T.card * Real.exp (-x + 9 * P.bS ^ 3 * x ^ (3 / 2 : ℝ) / Real.sqrt n))
  SCcritJ : ∀ J : Finset (Fin X.p), Disjoint J X.S0 → 1 ≤ J.card → J.card ≤ X.mbar →
    ∀ R : ℝ, 0 ≤ R → 4 * (J.card : ℝ) ≤ R ^ 2 → 16 * P.bS * R ≤ Real.sqrt n →
    ∫⁻ ω, (if X.WJ ω J ≤ R ^ 2 then ENNReal.ofReal (Real.exp (X.WJ ω J / (2 * P.vk))) else 0) ∂X.μ
      ≤ ENNReal.ofReal (2 * Real.exp (24 * P.bS ^ 3 * R ^ 3 / Real.sqrt n) *
          (4 * Real.exp 1 * R ^ 2 / J.card) ^ ((J.card : ℝ) / 2))
  WJ_le_WT : ∀ (ω : Ω) (J : Finset (Fin X.p)), Disjoint J X.S0 → X.WJ ω J ≤ X.WT ω (X.S0 ∪ J)
```

Field order: `E3prob E3mono des Bb Bc SCnetT SCcritJ WJ_le_WT WJmeas WT_nn WT_empty WJ_nn Qdecomp eMe_nn eMe_le Q_nn
Qmono Qsup Lk_nn Lk_empty N3 Pe_nn Pe_empty chi2_nn ctr_le mu2_nn th2_nn D2a D2b D2c w_pos D3a D3b D3c D3d D4 e2_eq
sy2_eq`.

`RowSetting.Lem22 X t ω : Prop` (`1 ≤ t ≤ (log n)²`), fields in order:

```lean
  E0_E3 : X.E3 (P.dn n) ω
  E0_des : DesFacts P n X (P.dn n) ω
  E0_S0 : X.S0 ∈ X.Omw
  E0_W : ∀ T : Finset (Fin X.p), 1 ≤ T.card → T.card ≤ P.q n → X.WT ω T ≤ P.CR ^ 2 * (Real.log n) ^ 2
  E1a : |X.e2 ω - ((n : ℝ) - 1)| ≤ 29 * P.K ^ 2 * Real.sqrt (n * t)
  E1b : 29 * P.K ^ 2 * Real.sqrt (n * t) ≤ ((n : ℝ) - 1) * P.eps1 n t
  E1c : X.eb ω ^ 2 ≤ 2 * P.K ^ 2 * t / n
  N2a : ∀ T : Finset (Fin X.p), 1 ≤ T.card → T.card ≤ P.q n → X.Pe ω T ≤ X.WT ω T + P.hn n
  N2b : ∀ T : Finset (Fin X.p), 1 ≤ T.card → T.card ≤ P.q n → X.WT ω T + P.hn n ≤ P.CN * ((T.card : ℝ) * Real.log n + t)
  N3 : ∀ S : Finset (Fin X.p), |X.cr ω S| ≤ Real.sqrt (X.Pe ω (S ∪ X.S0)) * Real.sqrt (X.Lk ω S)
  E2a : 1 / 2 ≤ X.sy2 ω
  E2b : X.sy2 ω ≤ 2 * (P.ME + 1)
  E2c : 0 < X.b ω ∧ 2 * X.b ω ≤ P.bbar
  E3a : ∀ S : Finset (Fin X.p), X.S0 ⊆ S → S.card ≤ P.q n → ((n : ℝ) - 1) * (1 - P.eps2 n t) ≤ X.Q ω S
  E3b : P.eps2 n t ≤ 1 / 2
  E3c : ∀ S : Finset (Fin X.p), X.S0 ⊆ S → S.card ≤ P.q n → X.nu / (2 * X.b ω + X.Q ω S) ≤ (1 + P.eps3Star n) / 2
  E5 : ∀ J : Finset (Fin X.p), Disjoint J X.S0 → 1 ≤ J.card → J.card ≤ X.mbar →
    X.WJ ω J ≤ 8 * P.vk * X.xd (X.s0 + J.card) t ∧ X.chi2 ω J ≤ X.WJ ω J + P.hn n
```

`RowSetting.Lem22E4 X t ω : Prop` (`t` in (2.1)): `E4a : ∀ S ∈ X.Omw, S.card ≤ X.s0 + P.j1 n t → X.Pe ω S ≤ P.CP * t`,
`E4b : ∀ S ∈ X.Omw, S.card ≤ X.s0 + P.j1 n t → |X.cr ω S| ≤ Real.sqrt (2 * P.Cx * t * X.Lk ω S)`.

Already proved (Core): `theorem RowSetting.Lem22.N2 (h : X.Lem22 t ω) (T : Finset (Fin X.p)) (h1 : 1 ≤ T.card)
(h2 : T.card ≤ P.q n) : X.Pe ω T ≤ P.CN * ((T.card : ℝ) * Real.log n + t)` (all of `P n Ω μ p S0 mbar X t ω`
implicit), so `T1.N2 T h1 h2` keeps working.

## 2. Track C — statements to prove in `Core.lean`

Context: `namespace RowSetting`, `variable {P : P1Par} {n : ℕ} {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
{p : ℕ} {S0 : Finset (Fin p)} {mbar : ℕ} (X : RowSetting P n Ω μ p S0 mbar)`. Every probabilistic statement takes
`(hI : CondI P n) (I : P1CoreInputs P n X)` explicitly.

```lean
lemma mem_Omw {S : Finset (Fin X.p)} : S ∈ X.Omw ↔ S.card ≤ min X.mbar (capK n X.p)
lemma mem_Jbig {k : ℕ} {J : Finset (Fin X.p)} :
    J ∈ X.Jbig k ↔ Disjoint J X.S0 ∧ k < J.card ∧ J.card ≤ X.mbar
lemma card_union_le_q (hI : CondI P n) {S : Finset (Fin X.p)} (hS : S.card ≤ X.mbar) :
    (S ∪ X.S0).card ≤ P.q n

theorem lem2_1 (hI : CondI P n) (I : P1CoreInputs P n X) {t : ℝ} (ht1 : 1 ≤ t)
    (ht2 : t ≤ Real.log n ^ 2) :
    X.μ {ω | ¬ X.good t ω} ≤ ENNReal.ofReal (7 * Real.exp (-t))
theorem lem2_2 (hI : CondI P n) (I : P1CoreInputs P n X) {t : ℝ} (ht1 : 1 ≤ t)
    (ht2 : t ≤ Real.log n ^ 2) {ω : Ω} (hω : X.good t ω) : X.Lem22 t ω
theorem lem2_2_E4 (hI : CondI P n) (I : P1CoreInputs P n X) {t : ℝ}
    (ht0 : P.M0s * Real.log n ≤ t) (ht2 : t ≤ Real.log n ^ 2) {ω : Ω} (hω : X.good t ω) :
    X.Lem22E4 t ω

lemma K11_pos : 0 < X.K11
lemma K11_eq : X.K11 = (2 * (X.p : ℝ)) ^ X.s0 * ((n : ℝ) + 1) ^ ((X.s0 : ℝ) / 2)
lemma ell_pos (I : P1CoreInputs P n X) {ω : Ω} (hb : 0 < X.b ω) (S : Finset (Fin X.p)) : 0 < X.ell ω S
lemma log_ell (I : P1CoreInputs P n X) {ω : Ω} (hb : 0 < X.b ω) (S : Finset (Fin X.p)) :
    Real.log (X.ell ω S) = Real.log (X.w S.card) - 1 / 2 * Real.log (X.Dd ω S) -
      X.nu * Real.log (2 * X.b ω + X.Q ω S)
lemma nu_eq : X.nu = ((n : ℝ) + 0.02) / 2
lemma BF_pos (I : P1CoreInputs P n X) {ω : Ω} (hb : 0 < X.b ω) (J : Finset (Fin X.p)) : 0 < X.BF ω J
/-- (D11), ratio form (Select 2716–2731, Dist `step4`). -/
theorem D11 (I : P1CoreInputs P n X) {ω : Ω} (hb : 0 < X.b ω) (S : Finset (Fin X.p)) :
    X.ell ω S / X.ell ω (S ∪ X.S0) ≤ (2 * (X.p : ℝ)) ^ X.s0 * ((n : ℝ) + 1) ^ ((X.s0 : ℝ) / 2)
/-- (D11), multiplicative form (for Dist 2365 onward). -/
theorem D11_mul (I : P1CoreInputs P n X) {ω : Ω} (hb : 0 < X.b ω) (S : Finset (Fin X.p)) :
    X.ell ω S ≤ X.K11 * X.ell ω (S ∪ X.S0)

lemma UpsK_nonneg (I : P1CoreInputs P n X) (k : ℕ) (ω : Ω) : 0 ≤ X.UpsK k ω
lemma UpsK_measurable (I : P1CoreInputs P n X) (k : ℕ) : Measurable (X.UpsK k)

theorem lemSup_a (hI : CondI P n) (I : P1CoreInputs P n X) (k : ℕ) {t : ℝ} (ht1 : 1 ≤ t)
    (ht2 : t ≤ Real.log n ^ 2) (hk : t ≤ ((k : ℝ) + 1) * Real.log n) {ω : Ω} (hω : X.good t ω) :
    ∑ J ∈ X.Jbig k, X.BF ω J ≤ X.UpsK k ω
theorem lemSup_b (hI : CondI P n) (I : P1CoreInputs P n X) (k : ℕ) :
    ∫⁻ ω, ENNReal.ofReal (X.UpsK k ω ^ (1 / P.vk)) ∂X.μ
      ≤ ENNReal.ofReal (16 * Real.exp P.rhow *
          ∑ j ∈ Finset.Ioc k X.jbar, ((j : ℝ) + 1) ^ X.s0 * P.qSup X.p n ^ j)
theorem lemSup_b' (hI : CondI P n) (I : P1CoreInputs P n X) (k : ℕ) :
    ∫⁻ ω, ENNReal.ofReal (X.UpsK k ω ^ (1 / P.vk)) ∂X.μ
      ≤ ENNReal.ofReal (16 * Real.exp P.rhow * Ksel X.s0 k * P.qSup X.p n ^ (k + 1))
theorem lemSup_b'' (hI : CondI P n) (I : P1CoreInputs P n X) (k : ℕ) :
    ∫⁻ ω, ENNReal.ofReal (X.UpsK k ω ^ (1 / P.vk)) ∂X.μ
      ≤ ENNReal.ofReal (32 * Real.exp P.rhow * (n : ℝ) ^ (-(P.th * ((k : ℝ) + 1) / (4 * P.vk))))
theorem lemSup_c (hI : CondI P n) (I : P1CoreInputs P n X) (k : ℕ) {Θ : ℝ} (hΘ : 1 ≤ Θ) :
    X.μ {ω | Θ * (P.Cq * rNKappa n X.p P.vk) ^ (k + 1) < X.UpsK k ω}
      ≤ ENNReal.ofReal (16 * Real.exp P.rhow * Ksel X.s0 k * Θ ^ (-(2 / 3 : ℝ)))
```

Scalar tools already available (Thresholds): `hI.n_ge_256`, `hI.one_le_n`, `hI.three_le_n`, `hI.log_ge_8`,
`hI.radius_16b`, `hI.radius_4b`, `hI.eps3Star_nonneg`, `hI.nu_div_le_half_one_add_eps3Star`,
`hI.sq_add_le_add_hn` ((2.3)), `hI.xd_le_CR_sq`, `hI.qSup_rpow_vk_le`, `hI.qSup_le_env`, `hI.exp_s_mul_qSup_le`,
`hI.exp_s_mul_qSup_le_half`, `hI.qSup_le_half`, `hI.Cq_mul_rNKappa_le_one`, `hI.rNKappa_le_one`,
`hI.inv_sq_le_rNKappa`; `P.card_le_q hI`, `P.deltaE3_le`, `P.q_le`, `P.dn_le`, `P.dn_logpow_le`,
`P.eps1_le_eps1Star`, `P.eps2_le_eps2Star`, `P.eps3Star_le`, `P.Del_nonneg`, `P.hn_nonneg`, `P.qSup_nonneg`,
`P.qSup_rpow_vk`; `Ksel_le`, `Ksel_pos`, `sum_tail_le_Ksel`, `rpow_sum_le` (Base).

## 3. Track R — `Part1/RowInst.lean` (namespace `SmcBvs.Cor2G.P1Inst`, as DistInst)

Imports (v5 §4.1): `Part1.Core`, `Part1.Adapters`, `Part1.Tools`, `Cor2G.DetFacts`, `LinAlg.Spectral`. Move the
concrete row quantities (DistInst 61–140: `ycV … excF`, `wF`) and their lemmas (DistInst 234–583, 712–790) **with
statements unchanged**, then:

```lean
def mkRow (P : P1Par) (tr : TruthSeq) (n mbar : ℕ) (hp2 : 2 ≤ tr.p n)
    (hpA : (tr.p n : ℝ) ≤ (n : ℝ) ^ P.A) (hS0 : (tr.S0 n).card ≤ P.s) (hm1 : P.s ≤ mbar)
    (hm2 : (mbar : ℝ) ≤ P.cw * Real.log n) (μ : Measure (Data n (tr.p n))) :
    RowSetting P n (Data n (tr.p n)) μ (tr.p n) (tr.S0 n) mbar
-- fields as the row part of DistInst `mkRed` (w := wF (tr.p n), Dd := DdF, …, WT := WTF, WJ := WJF,
-- E3 := fun δ D => EventE3 tr n (P.q n) δ D, exc := excF)

theorem coreInputs_mkRow (P : P1Par) (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
    (Pd : ∀ n, Measure (Data n (tr.p n))) (n mbar : ℕ)
    (hCP : CandidateProjection tr Q Pd) (hσ : ∀ n, tr.σ n = 1) (hsg : SubGaussian tr P.L)
    (hsnr : BoundedSNR tr P.κbar) (hres : SubGaussianResidual tr Q P.K)
    (hn3 : 3 ≤ n) (hq1 : 1 ≤ P.q n) (hsmq : P.s + mbar ≤ P.q n)
    (hSG : SubGaussianWin tr P.L (P.q n) n) (hR2 : ScoreVarWin tr Q P.vk (P.q n) n)
    (hA5 : ∀ T : Finset (Fin (tr.p n)), T.Nonempty → T.card ≤ P.q n →
      P.cψ ≤ n * lambdaMin (corrMat tr n T))
    (hp2 : 2 ≤ tr.p n) (hpA : (tr.p n : ℝ) ≤ (n : ℝ) ^ P.A) (hS0 : (tr.S0 n).card ≤ P.s)
    (hm1 : P.s ≤ mbar) (hm2 : (mbar : ℝ) ≤ P.cw * Real.log n) :
    P1CoreInputs P n (mkRow P tr n mbar hp2 hpA hS0 hm1 hm2 (Pd n))

theorem mkRow_E0 {P : P1Par} {tr : TruthSeq} {n : ℕ} {δ : ℝ} {D : Data n (tr.p n)}
    (hn : 3 ≤ n) (hq : 1 ≤ P.q n) (hs0q : (tr.S0 n).card ≤ P.q n)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) (hvar : ∀ j, 0 < tr.var n j)
    (hA5 : ∀ T : Finset (Fin (tr.p n)), T.Nonempty → T.card ≤ P.q n →
             P.cψ ≤ n * lambdaMin (corrMat tr n T))
    (hSNR : BoundedSNR tr P.κbar)
    (hδ0 : 0 ≤ δ) (hδ1 : δ ≤ 1 / 8) (hE : EventE3 tr n (P.q n) δ D) :
    EdesPlus tr (P.q n) n D ∧ pret D = tr.p n ∧ FW (Xmat D) (P.q n) (p1_g0 P.cψ)
-- proof: h := lemE3_ii_consequences hn hq hδ0 hδ1 P.hcψ P.hκbar.le hE hL2 hvar hA5 hs0q hSNR; ⟨h.1, h.2.1, h.2.2.2.1⟩

lemma WTF_union_eq_add_WJF (hPD : CorrPosDefHyp tr) (D : Data n (tr.p n)) {J : Finset (Fin (tr.p n))}
    (hJ : Disjoint J (tr.S0 n)) :
    WTF (tr := tr) D (tr.S0 n ∪ J) = WTF (tr := tr) D (tr.S0 n) + WJF (tr := tr) D J
lemma WJF_le_WTF_union (hPD : CorrPosDefHyp tr) (D : Data n (tr.p n)) {J : Finset (Fin (tr.p n))}
    (hJ : Disjoint J (tr.S0 n)) : WJF (tr := tr) D J ≤ WTF (tr := tr) D (tr.S0 n ∪ J)

theorem exists_nA (P : P1Par) (tr : TruthSeq) (Q : ∀ n, Measure ((Fin (tr.p n) → ℝ) × ℝ))
    (hsg : SubGaussian tr P.L) (hnnc : NoNearCollinearity tr P.cψ) (hsv : BoundedScoreVar tr Q P.vk) :
    ∃ nA : ℕ, ∀ n : ℕ, nA ≤ n →
      3 ≤ n ∧ 1 ≤ Real.log n ∧ (P.s : ℝ) ≤ P.cw * Real.log n ∧ 1 ≤ P.q n ∧
      (∀ m : ℕ, (m : ℝ) ≤ P.cw * Real.log n → P.s + m ≤ P.q n) ∧
      SubGaussianWin tr P.L (P.q n) n ∧ ScoreVarWin tr Q P.vk (P.q n) n ∧
      (∀ T : Finset (Fin (tr.p n)), T.Nonempty → T.card ≤ P.q n →
        P.cψ ≤ n * lambdaMin (corrMat tr n T))
-- verbatim from DistInst 797; its proof uses `P1D.ev_log_ge`, now in Thresholds (review note (ii))
```

Also moved verbatim (statements unchanged): `wF_D3b`, `wF_D3c`, `wF_D3d` (562–580), `Bb_conc`, `Bc_conc` (604,
625), `delta_nonneg_of_E3` (643), `WJF_meas`, `WTF_nonneg`, `WJF_nonneg`, `WTF_empty` (712–735), `D10F`, `PRT_of`,
`PRJ_of` (749–790); with them the row-only helpers of note (ii): `candRes_mgf` (591), `candRes_sq_int` (599),
`E3_mono` (634), `noexc_of` (736). New concrete SC instances replace `SCbT_of`, `SCbJ_of`, `SCcJ_of` (663–711) and
prove `SCnetT`, `SCcritJ` from Track T's `lemSC_net_tail`, `lemSC_crit_mgf`; `WJ_le_WT` is `WJF_le_WTF_union`.

## 4. Track S — selection-only material (not relocated)

`git show ff5ca657:Lean/SmcBvs/Cor2G/Part1/P1BThresholds.lean`:
* §5 (lines 1182–1289): `CondII`, `ev_CondII`, `exists_nII`, `CondII.lemU_rate_min_ge` → `NII`, `exists_nII` in
  `Select.lean`. (`lemU_noise_le` is already relocated: `P1Par.lemU_noise_le` in Thresholds.)
* §6 (lines 1293–1478): `KselMax`, `Ksel_le_max`, `ThetaEps`, `Keps`, `one_le_ThetaEps`, `ThetaEps_ge_pow`,
  `tail_le_third`, `tail_le_third_ThetaEps`, `Keps_pos`. (`Ksel` family and `rpow_sum_le` are now in Base.)

Renames when porting: `P1BPar → P1Par`, `P.CondI n → CondI P n`, `p1b_Cq → p1_Cq`, `p1b_Cq_pos → p1_Cq_pos`,
`P.rhon → P.rho`, `P.Dn → P.Del`, `P.hnSeq → P.hn`, `P.sign → P.sig`, `log_rNKappa → log_rN`; drop
`namespace P1B`. Margins: `c0Sel_lt_cc`, `four_vk_Cst_lt_cc`, `thirtytwo_margin_lt_cc` (Thresholds).

## 5. Migration notes for D and S (old frozen name → v5)

| Old (Dist/Select) | v5 |
|---|---|
| `P1Par`, `P1Par.*` accessors in `Dist.lean` | `P1Par` in Base (delete the Dist copy; `lam`, `Gam`, `vkn`, `om`, `lam2`, `lam_id*` are gone) |
| `P.Dn`, `P.eps3 n t`, `P.om n`, `P.vkn n` | `P.Del`, `P.eps3Star n`, `P.hn n` (via (2.3)), — |
| `CondABC`, `CondDEF`, `P.exists_nI` (Dist 473) | `CondI P n`; `P.exists_nI : ∃ nI, ∀ n ≥ nI, CondI P n` (also top-level `exists_nI P`) |
| `P.log_ge_8 h`, `P.n_ge h`, `P.card_le_q h …` | `hI.log_ge_8`, `hI.n_ge_256` (≥ 256), `P.card_le_q hI …` |
| `RedSetting.{s0,b,nu,ell,Omw,xd,BF,Jbig,N1,ST,good,K11}` | `RowSetting.*` (`xd` now uses `log(5p) + 1`; `SJ` removed) |
| `Lem22T1`, `Lem22` (Dist 1497–1525) | `RowSetting.Lem22` (+ `Lem22.N2`), `RowSetting.Lem22E4` |
| `P1Sel.lg`, `P1Sel.log_rN`, `P1Sel.rN_pos` | `Real.log`, `log_rN`, `rNKappa_pos` (top level) |
| `SelPar`, `SelPar.Valid` (Select 37–62), `P1SelResid.toP1Par` | Base (top level `toP1Par`) |
| `Ksel*`, `exp_half_lt`, `sum_tail_le_Ksel`, `rpow_sum_le`, `rpow_add_le_add_rpow'` (Select) | Base |
| `P1D.*` asymptotic helpers (Dist 315–380) | `P1D.*` in Thresholds (delete the Dist copies) |
