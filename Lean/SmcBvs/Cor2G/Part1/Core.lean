import SmcBvs.Cor2G.Part1.Base
import SmcBvs.Cor2G.Part1.Thresholds
import SmcBvs.Posterior.ClosedForm

/-!
# Corollary 2G, Part I: the shared row layer (frozen interface)

`LEAN_SKETCH_PART1.md` v5 §§2.2–2.4, §4.1 (file **Core**), §7. This file freezes the **definitions and structures**
of the row layer shared by the density (`Dist`) and selection (`Select`) branches:

* `RowSetting P n Ω μ p S0 mbar`: the per-data-set quantities of §0.2 at one sample size, indexed by the measure,
  the dimension, the support and the cap of the statement (no draw data); index accessors `X.μ`, `X.p`, `X.S0`,
  `X.mbar` (abbreviations, so `Fin X.p` reduces to `Fin p`);
* derived definitions `s0, b, nu, ell, Omw, xd, BF, Jbig, jbar, K11, aSup, UpsK, N1, ST, good`;
* the row-only design facts `DesFacts` (no `D8`) and the row inputs `P1CoreInputs` (with `SCnetT`, `SCcritJ`,
  `WJ_le_WT` in place of `SCbT`, `SCbJ`, `SCcJ`);
* the conclusions `RowSetting.Lem22` (Lemma 2.2 on the full range `1 ≤ t ≤ (log n)²`, with both links `N2a`, `N2b`
  of (N2′)) and `RowSetting.Lem22E4` ((E4′), for `t` in (2.1));
* §7: the elaboration checks of the index encoding (dependent finsets, measure expressions, the row and the
  extended constructors).

Track C adds the proofs (`lem2_1`, `lem2_2`, `lem2_2_E4`, `ell_pos`, `log_ell`, `nu_eq`, `BF_pos`, `D11`,
`mem_Jbig`, `card_union_le_q`, `UpsK_nonneg`, `UpsK_measurable`, `lemSup_a/b/b'/b''/c`) to this file; their frozen
statements are published in `Lean/tasks/P1B_COR2G/SIGNATURES.md`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Filter Topology

namespace SmcBvs
namespace Cor2G

/-! ## §2.2 The row setting -/

/-- **The row setting at sample size `n`** (§0.1–§0.2, reduced units `α = 0`, `σ = 1`): a space `(Ω, μ)` of data
sets, indexed by the measure `μ`, the dimension `p`, the support `S0` and the cap `mbar` of the statement, with the
five standing bounds and the per-data-set quantities. Notation: `Q_S` (`Q`), `D_S` (`Dd`), `s_y²` (`sy2`), `‖e‖²`
(`e2`), `∑εᵢ²` (`sE`), `ε̄` (`eb`), `‖P_T e‖²` (`Pe`), `χ²_J = ‖(P_{S₀∪J} - P_{S₀})e‖²` (`chi2`), lack of fit
`𝖫_S = μ_cᵀ(I-M_S)μ_c` (`Lk`), `eᵀ(I-M_S)μ_c` (`cr`), `eᵀM_Se` (`eMe`), `‖M_Sy_c - μ_c‖²` (`ctr`), `‖μ‖²` (`mu2`),
`‖θ*‖²` (`th2`), `‖𝖶_T‖²` (`WT`), the **residual** score `‖𝖶_{S₀∪J ∣ S₀}‖²` (`WJ`), the design event `ℰ₃(q, δ)`
(`E3 δ`) and the failure set (`exc`). -/
structure RowSetting (P : P1Par) (n : ℕ) (Ω : Type*) [MeasurableSpace Ω]
    (μ : Measure Ω) (p : ℕ) (S0 : Finset (Fin p)) (mbar : ℕ) where
  hp2 : 2 ≤ p
  hpA : (p : ℝ) ≤ (n : ℝ) ^ P.A
  hS0 : S0.card ≤ P.s
  hmbar1 : P.s ≤ mbar
  hmbar2 : (mbar : ℝ) ≤ P.cw * Real.log n
  w : ℕ → ℝ
  Dd : Ω → Finset (Fin p) → ℝ
  Q : Ω → Finset (Fin p) → ℝ
  sy2 : Ω → ℝ
  e2 : Ω → ℝ
  sE : Ω → ℝ
  eb : Ω → ℝ
  Pe : Ω → Finset (Fin p) → ℝ
  chi2 : Ω → Finset (Fin p) → ℝ
  Lk : Ω → Finset (Fin p) → ℝ
  cr : Ω → Finset (Fin p) → ℝ
  eMe : Ω → Finset (Fin p) → ℝ
  ctr : Ω → Finset (Fin p) → ℝ
  mu2 : Ω → ℝ
  th2 : Ω → ℝ
  WT : Ω → Finset (Fin p) → ℝ
  WJ : Ω → Finset (Fin p) → ℝ
  E3 : ℝ → Ω → Prop
  exc : Ω → Prop

namespace RowSetting

/-! ### Index accessors (the unused explicit receiver gives dot notation; binder names are primed so that the
bodies refer to the index, not to the accessor being defined) -/

/-- The measure index `μ`. -/
abbrev μ {P : P1Par} {n : ℕ} {Ω : Type*} [MeasurableSpace Ω] {μ' : Measure Ω} {p' : ℕ}
    {S0' : Finset (Fin p')} {mbar' : ℕ} (_X : RowSetting P n Ω μ' p' S0' mbar') : Measure Ω := μ'

/-- The dimension index `p`. -/
abbrev p {P : P1Par} {n : ℕ} {Ω : Type*} [MeasurableSpace Ω] {μ' : Measure Ω} {p' : ℕ}
    {S0' : Finset (Fin p')} {mbar' : ℕ} (_X : RowSetting P n Ω μ' p' S0' mbar') : ℕ := p'

/-- The support index `S0`. -/
abbrev S0 {P : P1Par} {n : ℕ} {Ω : Type*} [MeasurableSpace Ω] {μ' : Measure Ω} {p' : ℕ}
    {S0' : Finset (Fin p')} {mbar' : ℕ} (_X : RowSetting P n Ω μ' p' S0' mbar') : Finset (Fin p') := S0'

/-- The cap index `mbar`. -/
abbrev mbar {P : P1Par} {n : ℕ} {Ω : Type*} [MeasurableSpace Ω] {μ' : Measure Ω} {p' : ℕ}
    {S0' : Finset (Fin p')} {mbar' : ℕ} (_X : RowSetting P n Ω μ' p' S0' mbar') : ℕ := mbar'

variable {P : P1Par} {n : ℕ} {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} {p : ℕ}
  {S0 : Finset (Fin p)} {mbar : ℕ}
variable (X : RowSetting P n Ω μ p S0 mbar)

/-! ### Derived definitions (moved from `Dist.lean` 1006–1028, 1135–1150, 1920; §2.3, §2.4) -/

/-- `s₀ = |S₀|`. -/
def s0 : ℕ := X.S0.card
/-- The inverse-gamma rate `b = b₀ s_y²`. -/
def b (ω : Ω) : ℝ := b0 * X.sy2 ω
/-- `ν = a₀ + n/2` (takes the setting explicitly so that `X.nu` works). -/
def nu (_X : RowSetting P n Ω μ p S0 mbar) : ℝ := nuPost n
/-- The posterior weight `ℓ(S) = w(|S|) D_S^{-1/2} (2b + Q_S)^{-ν}` (§0.2). -/
def ell (ω : Ω) (S : Finset (Fin X.p)) : ℝ :=
  X.w S.card * X.Dd ω S ^ (-(1 / 2 : ℝ)) * (2 * X.b ω + X.Q ω S) ^ (-X.nu)
/-- `Ω^w = {S : |S| ≤ min(m̄, K_cap)}`. -/
def Omw : Finset (Finset (Fin X.p)) :=
  (Finset.univ : Finset (Finset (Fin X.p))).filter fun S => S.card ≤ min X.mbar (capK n X.p)
/-- `x_d = d(log(5p) + 1) + t` (restated, §2.3). -/
def xd (d : ℕ) (t : ℝ) : ℝ := (d : ℝ) * (Real.log (5 * (X.p : ℝ)) + 1) + t
/-- The Bayes factor `BF_J = ℓ(S₀ ∪ J)/ℓ(S₀)`. -/
def BF (ω : Ω) (J : Finset (Fin X.p)) : ℝ := X.ell ω (X.S0 ∪ J) / X.ell ω X.S0
/-- The increments `{J ⊆ [p] ∖ S₀ : k < |J| ≤ m̄}` (§2.4). -/
def Jbig (k : ℕ) : Finset (Finset (Fin X.p)) :=
  (Finset.univ \ X.S0).powerset.filter fun J => k < J.card ∧ J.card ≤ X.mbar
/-- The upper endpoint `j̄ = min(m̄, p - s₀)` of the increment sizes. -/
def jbar : ℕ := min X.mbar (X.p - X.s0)
/-- `(2p)^{s₀} (n+1)^{s₀/2}`, the constant of (D11), in exponential form. -/
def K11 : ℝ := Real.exp (X.s0 * Real.log (2 * X.p) + X.s0 / 2 * Real.log ((n : ℝ) + 1))
/-- `a_j = w(s₀+j)/w(s₀) [c_D(n+1)]^{-j/2}` (§2.4). -/
def aSup (j : ℕ) : ℝ := X.w (X.s0 + j) / X.w X.s0 * (P.cD * ((n : ℝ) + 1)) ^ (-(j : ℝ) / 2)
/-- `Υ_k = 2 e^{ρ_w} ∑_{J ∈ Jbig k} a_{|J|} e^{‖𝖶_J‖²/2} 1{‖𝖶_J‖² ≤ C_W |J| log n}` (§2.4). It does not depend on
`t` and is defined off the good event. -/
def UpsK (k : ℕ) (ω : Ω) : ℝ :=
  2 * Real.exp P.rhow * ∑ J ∈ X.Jbig k,
    X.aSup J.card * (if X.WJ ω J ≤ P.CW * J.card * Real.log n then Real.exp (X.WJ ω J / 2) else 0)

/-- (N1′): `|∑εᵢ² - n| ≤ √(640K⁴nt)` and `nε̄² ≤ 2K²t`. -/
def N1 (t : ℝ) (ω : Ω) : Prop :=
  |X.sE ω - n| ≤ Real.sqrt (640 * P.K ^ 4 * n * t) ∧ (n : ℝ) * X.eb ω ^ 2 ≤ 2 * P.K ^ 2 * t

/-- (S), one family: `‖𝖶_T‖² ≤ 8ϰ x_d` for `1 ≤ |T| = d ≤ q`. -/
def ST (t : ℝ) (ω : Ω) : Prop :=
  ∀ T : Finset (Fin X.p), 1 ≤ T.card → T.card ≤ P.q n → X.WT ω T ≤ 8 * P.vk * X.xd T.card t

/-- **The good event** `ℰ_t = ℰ₃(q, t) ∩ (N1′) ∩ (S)` (level-specific design tolerance). -/
def good (t : ℝ) (ω : Ω) : Prop :=
  X.E3 (deltaE3 P.L n X.p (P.q n) t) ω ∧ X.N1 t ω ∧ X.ST t ω

end RowSetting

/-! ## §2.2 Row-only design facts and the row inputs -/

/-- Design-event facts used on `ℰ₃(q, δ)`, `δ ≤ 1/8` (row-only: no `D8`): (WF)+(D10), (DG), (E), (C) and Lemma PR
(both displays). -/
structure DesFacts (P : P1Par) (n : ℕ) {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} {p : ℕ}
    {S0 : Finset (Fin p)} {mbar : ℕ} (X : RowSetting P n Ω μ p S0 mbar) (δ : ℝ) (ω : Ω) : Prop where
  noexc : 0 < X.sy2 ω → ¬ X.exc ω
  DG : ∀ S J : Finset (Fin X.p), Disjoint S J → (S ∪ J).card ≤ P.q n →
    (P.cD * ((n : ℝ) + 1)) ^ J.card ≤ X.Dd ω (S ∪ J) / X.Dd ω S
  D10 : ∀ J : Finset (Fin X.p), Disjoint J X.S0 → (X.S0 ∪ J).card ≤ P.q n →
    X.Q ω X.S0 - X.Q ω (X.S0 ∪ J) ≤
      n / ((n : ℝ) + 1) * (X.chi2 ω J + ((n : ℝ) - 1) * X.sy2 ω / (((n : ℝ) + 1) * P.g0))
  E : X.mu2 ω ≤ n * P.ME
  C : X.th2 ω ≤ n * P.MC
  PRT : ∀ T : Finset (Fin X.p), 1 ≤ T.card → T.card ≤ P.q n →
    X.Pe ω T ≤ (1 + 5 * δ) * (Real.sqrt (X.WT ω T) + δ * Real.sqrt n * |X.eb ω|) ^ 2
  PRJ : ∀ J : Finset (Fin X.p), Disjoint J X.S0 → 1 ≤ J.card → (X.S0 ∪ J).card ≤ P.q n →
    X.chi2 ω J ≤ (1 + 5 * δ) * (Real.sqrt (X.WJ ω J) + 3 * δ * Real.sqrt (X.WT ω X.S0) +
      2 * δ * Real.sqrt n * |X.eb ω|) ^ 2

/-- **The row inputs of Part I** at sample size `n`: the fields `E3prob … sy2_eq` of the former `P1DistInputs`
(Dist 1056–1105), with `des` returning the row-only `DesFacts`, and Lemma SC(b), SC(c) in the forms `SCnetT`,
`SCcritJ` (power `1/ϰ`), plus the score comparison `WJ_le_WT` (from (1.1)). -/
structure P1CoreInputs (P : P1Par) (n : ℕ) {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} {p : ℕ}
    {S0 : Finset (Fin p)} {mbar : ℕ} (X : RowSetting P n Ω μ p S0 mbar) : Prop where
  -- Lemma E3
  E3prob : ∀ t : ℝ, 0 < t → deltaE3 P.L n X.p (P.q n) t ≤ 1 / 8 →
    X.μ {ω | ¬ X.E3 (deltaE3 P.L n X.p (P.q n) t) ω} ≤ ENNReal.ofReal (Real.exp (-t))
  E3mono : ∀ (δ δ' : ℝ) (ω : Ω), δ ≤ δ' → X.E3 δ ω → X.E3 δ' ω
  des : ∀ (δ : ℝ) (ω : Ω), δ ≤ 1 / 8 → X.E3 δ ω → DesFacts P n X δ ω
  -- Lemma B(b), (c) for `ε` (constant `K`)
  Bb : ∀ τ : ℝ, 0 < τ → τ ≤ 1 →
    X.μ {ω | τ ≤ |X.sE ω / n - 1|} ≤ ENNReal.ofReal (2 * Real.exp (-(n * τ ^ 2 / (640 * P.K ^ 4))))
  Bc : ∀ τ : ℝ, 0 < τ →
    X.μ {ω | τ ≤ |X.eb ω|} ≤ ENNReal.ofReal (2 * Real.exp (-(n * τ ^ 2 / (2 * P.K ^ 2))))
  -- Lemma SC(b) (net tail), SC(c) (critical moment), and the score comparison (1.1)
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
  WJmeas : ∀ J : Finset (Fin X.p), Measurable fun ω => X.WJ ω J
  WT_nn : ∀ ω T, 0 ≤ X.WT ω T
  WT_empty : ∀ ω, X.WT ω ∅ = 0
  WJ_nn : ∀ ω J, 0 ≤ X.WJ ω J
  -- (D1) as used, and the (N3′) projection identity
  Qdecomp : ∀ ω S, X.Q ω S = X.Lk ω S + 2 * X.cr ω S + X.e2 ω - X.eMe ω S
  eMe_nn : ∀ ω S, 0 ≤ X.eMe ω S
  eMe_le : ∀ ω S, X.eMe ω S ≤ X.Pe ω S
  Q_nn : ∀ ω S, 0 ≤ X.Q ω S
  Qmono : ∀ ω (S S' : Finset (Fin X.p)), S ⊆ S' → X.Q ω S' ≤ X.Q ω S
  Qsup : ∀ ω (S : Finset (Fin X.p)), X.S0 ⊆ S → X.e2 ω - X.Pe ω S ≤ X.Q ω S
  Lk_nn : ∀ ω S, 0 ≤ X.Lk ω S
  Lk_empty : ∀ ω, X.Lk ω ∅ = X.mu2 ω
  N3 : ∀ ω S, |X.cr ω S| ≤ Real.sqrt (X.Pe ω (S ∪ X.S0)) * Real.sqrt (X.Lk ω S)
  Pe_nn : ∀ ω T, 0 ≤ X.Pe ω T
  Pe_empty : ∀ ω, X.Pe ω ∅ = 0
  chi2_nn : ∀ ω J, 0 ≤ X.chi2 ω J
  ctr_le : ∀ ω S, X.ctr ω S ≤ 2 * X.Pe ω S + 2 * X.Lk ω S
  mu2_nn : ∀ ω, 0 ≤ X.mu2 ω
  th2_nn : ∀ ω, 0 ≤ X.th2 ω
  -- (D2), (D3), (D4), (0.1)
  D2a : ∀ ω S, 1 ≤ X.Dd ω S
  D2b : ∀ ω (S : Finset (Fin X.p)), X.Dd ω S ≤ ((n : ℝ) + 1) ^ S.card
  D2c : ∀ ω (S T : Finset (Fin X.p)), S ⊆ T → X.Dd ω T / X.Dd ω S ≤ ((n : ℝ) + 1) ^ (T.card - S.card)
  w_pos : ∀ k, 0 < X.w k
  D3a : ∀ k k' : ℕ, k < k' → k' ≤ X.p → X.w k / X.w k' ≤ (2 * (X.p : ℝ)) ^ (k' - k)
  D3b : ∀ j : ℕ, 1 ≤ j → X.s0 + j ≤ X.p →
    (Nat.choose (X.p - X.s0) j : ℝ) * (X.w (X.s0 + j) / X.w X.s0) ≤ 2 * ((j : ℝ) + 1) ^ X.s0 * (1 / 2) ^ j
  D3c : 1 / X.w X.s0 ≤ 2 * (2 * (X.p : ℝ)) ^ X.s0
  D3d : ∑ S : Finset (Fin X.p), X.w S.card = 1
  D4 : ∀ ω, X.Q ω X.S0 ≤ X.e2 ω + (X.mu2 ω + X.th2 ω) / n
  e2_eq : ∀ ω, X.e2 ω = X.sE ω - n * X.eb ω ^ 2
  sy2_eq : ∀ ω, ((n : ℝ) - 1) * X.sy2 ω = X.mu2 ω + 2 * X.cr ω ∅ + X.e2 ω

/-! ## §2.3 The conclusions of Lemma 2.2 -/

namespace RowSetting

variable {P : P1Par} {n : ℕ} {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} {p : ℕ}
  {S0 : Finset (Fin p)} {mbar : ℕ}
variable (X : RowSetting P n Ω μ p S0 mbar)

/-- **Lemma 2.2** (`A4:lem2.2`), items valid for `1 ≤ t ≤ (log n)²`: (E0) with the score radius, (E1′), both links
of (N2′), (N3′), (E2′), (E3′), (E5′). -/
structure Lem22 (t : ℝ) (ω : Ω) : Prop where
  -- (E0)
  E0_E3 : X.E3 (P.dn n) ω
  E0_des : DesFacts P n X (P.dn n) ω
  E0_S0 : X.S0 ∈ X.Omw
  E0_W : ∀ T : Finset (Fin X.p), 1 ≤ T.card → T.card ≤ P.q n → X.WT ω T ≤ P.CR ^ 2 * (Real.log n) ^ 2
  -- (E1′)
  E1a : |X.e2 ω - ((n : ℝ) - 1)| ≤ 29 * P.K ^ 2 * Real.sqrt (n * t)
  E1b : 29 * P.K ^ 2 * Real.sqrt (n * t) ≤ ((n : ℝ) - 1) * P.eps1 n t
  E1c : X.eb ω ^ 2 ≤ 2 * P.K ^ 2 * t / n
  -- (N2′): `Pe ≤ WT + h_n ≤ C_N (d log n + t)`
  N2a : ∀ T : Finset (Fin X.p), 1 ≤ T.card → T.card ≤ P.q n → X.Pe ω T ≤ X.WT ω T + P.hn n
  N2b : ∀ T : Finset (Fin X.p), 1 ≤ T.card → T.card ≤ P.q n →
    X.WT ω T + P.hn n ≤ P.CN * ((T.card : ℝ) * Real.log n + t)
  -- (N3′)
  N3 : ∀ S : Finset (Fin X.p), |X.cr ω S| ≤ Real.sqrt (X.Pe ω (S ∪ X.S0)) * Real.sqrt (X.Lk ω S)
  -- (E2′)
  E2a : 1 / 2 ≤ X.sy2 ω
  E2b : X.sy2 ω ≤ 2 * (P.ME + 1)
  E2c : 0 < X.b ω ∧ 2 * X.b ω ≤ P.bbar
  -- (E3′)
  E3a : ∀ S : Finset (Fin X.p), X.S0 ⊆ S → S.card ≤ P.q n →
    ((n : ℝ) - 1) * (1 - P.eps2 n t) ≤ X.Q ω S
  E3b : P.eps2 n t ≤ 1 / 2
  E3c : ∀ S : Finset (Fin X.p), X.S0 ⊆ S → S.card ≤ P.q n →
    X.nu / (2 * X.b ω + X.Q ω S) ≤ (1 + P.eps3Star n) / 2
  -- (E5′)
  E5 : ∀ J : Finset (Fin X.p), Disjoint J X.S0 → 1 ≤ J.card → J.card ≤ X.mbar →
    X.WJ ω J ≤ 8 * P.vk * X.xd (X.s0 + J.card) t ∧ X.chi2 ω J ≤ X.WJ ω J + P.hn n

/-- **(E4′)** (for `t` in (2.1), `M_{0⋆} log n ≤ t ≤ (log n)²`). -/
structure Lem22E4 (t : ℝ) (ω : Ω) : Prop where
  E4a : ∀ S ∈ X.Omw, S.card ≤ X.s0 + P.j1 n t → X.Pe ω S ≤ P.CP * t
  E4b : ∀ S ∈ X.Omw, S.card ≤ X.s0 + P.j1 n t →
    |X.cr ω S| ≤ Real.sqrt (2 * P.Cx * t * X.Lk ω S)

end RowSetting

/-- The familiar (N2′) bound `‖P_T e‖² ≤ C_N(|T| log n + t)`: the composition `N2a.trans N2b` (for the present
callers of Dist 1507–1508). -/
theorem RowSetting.Lem22.N2 {P : P1Par} {n : ℕ} {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} {p : ℕ}
    {S0 : Finset (Fin p)} {mbar : ℕ} {X : RowSetting P n Ω μ p S0 mbar} {t : ℝ} {ω : Ω}
    (h : X.Lem22 t ω) (T : Finset (Fin X.p)) (h1 : 1 ≤ T.card) (h2 : T.card ≤ P.q n) :
    X.Pe ω T ≤ P.CN * ((T.card : ℝ) * Real.log n + t) :=
  (h.N2a T h1 h2).trans (h.N2b T h1 h2)

/-! ## Track C: the proofs of §§2.3–2.4 (Lemmas 2.1, 2.2, (E4′), the shared weights, Lemma Sup) -/

namespace RowSetting

variable {P : P1Par} {n : ℕ} {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} {p : ℕ}
  {S0 : Finset (Fin p)} {mbar : ℕ}
variable (X : RowSetting P n Ω μ p S0 mbar)

/-! ### Scalar helpers (private) -/

/-- `(x^m)^y = (x^y)^m` for `x ≥ 0`. -/
private lemma pow_rpow_comm' {x : ℝ} (hx : 0 ≤ x) (y : ℝ) (m : ℕ) : (x ^ m) ^ y = (x ^ y) ^ m := by
  rw [← Real.rpow_natCast x m, ← Real.rpow_mul hx, ← Real.rpow_natCast (x ^ y) m, ← Real.rpow_mul hx,
    mul_comm]

/-- `C r^α ≤ B^α P^{1-α}` from `C r ≤ B`, `C ≤ P`, `0 ≤ α ≤ 1` (`C = C^α C^{1-α}`). -/
private lemma mul_rpow_le_aux {C r B Pp α : ℝ} (hC : 0 < C) (hr : 0 < r) (hCP : C ≤ Pp)
    (hCr : C * r ≤ B) (hα0 : 0 ≤ α) (hα1 : α ≤ 1) :
    C * r ^ α ≤ B ^ α * Pp ^ (1 - α) := by
  have hCα : C = C ^ α * C ^ (1 - α) := by
    rw [← Real.rpow_add hC, show α + (1 - α) = 1 by ring, Real.rpow_one]
  have h1 : C * r ^ α = (C * r) ^ α * C ^ (1 - α) := by
    rw [Real.mul_rpow hC.le hr.le]
    calc C * r ^ α = (C ^ α * C ^ (1 - α)) * r ^ α := by rw [← hCα]
      _ = C ^ α * r ^ α * C ^ (1 - α) := by ring
  rw [h1]
  exact mul_le_mul (Real.rpow_le_rpow (mul_pos hC hr).le hCr hα0)
    (Real.rpow_le_rpow hC.le hCP (by linarith)) (Real.rpow_nonneg hC.le _)
    (Real.rpow_nonneg ((mul_pos hC hr).le.trans hCr) _)

/-- The per-size bound of Lemma Sup(b) in pure scalars: with `C = (p-s₀ choose j)`, `r = w(s₀+j)/w(s₀)`,
`c = c_D(n+1)`, `Z = 4eC_W log n`, (D3) gives `C a_j^{1/ϰ} · 4 Z^{j/2} ≤ 8 (j+1)^{s₀} 𝔮_n^j`. -/
private lemma sup_term_le {C r Pn c Z vk : ℝ} {m s0 : ℕ} (hC1 : 1 ≤ C) (hr : 0 < r) (hPn : 0 ≤ Pn)
    (hCP : C ≤ Pn ^ m) (hc : 0 < c) (hZ : 0 ≤ Z) (hvk : 1 ≤ vk)
    (hD3 : C * r ≤ 2 * ((m : ℝ) + 1) ^ s0 * (1 / 2) ^ m) :
    C * ((r * c ^ (-(m : ℝ) / 2)) ^ (1 / vk) * (2 * 2 * Z ^ ((m : ℝ) / 2))) ≤
      8 * (((m : ℝ) + 1) ^ s0 *
        ((2 : ℝ) ^ (-(1 / vk)) * Pn ^ (1 - 1 / vk) * c ^ (-(1 / (2 * vk))) * Real.sqrt Z) ^ m) := by
  have hvk0 : 0 < vk := by linarith
  have hα0 : 0 < 1 / vk := div_pos one_pos hvk0
  have hα1 : 1 / vk ≤ 1 := by rw [div_le_one hvk0]; exact hvk
  have hC0 : 0 < C := by linarith
  have hm0 : (0 : ℝ) ≤ m := Nat.cast_nonneg m
  have e1 : (r * c ^ (-(m : ℝ) / 2)) ^ (1 / vk) = r ^ (1 / vk) * (c ^ (-(1 / (2 * vk)))) ^ m := by
    rw [Real.mul_rpow hr.le (Real.rpow_nonneg hc.le _), ← Real.rpow_mul hc.le,
      ← Real.rpow_natCast (c ^ (-(1 / (2 * vk)))) m, ← Real.rpow_mul hc.le,
      show -(m : ℝ) / 2 * (1 / vk) = -(1 / (2 * vk)) * (m : ℝ) by ring]
  have e2 : Z ^ ((m : ℝ) / 2) = Real.sqrt Z ^ m := by
    rw [Real.sqrt_eq_rpow, ← Real.rpow_natCast (Z ^ (1 / 2 : ℝ)) m, ← Real.rpow_mul hZ,
      show (1 / 2 : ℝ) * (m : ℝ) = (m : ℝ) / 2 by ring]
  have e3 : (((1 : ℝ) / 2) ^ m) ^ (1 / vk) = ((2 : ℝ) ^ (-(1 / vk))) ^ m := by
    rw [pow_rpow_comm' (by norm_num : (0 : ℝ) ≤ 1 / 2) (1 / vk) m, one_div (2 : ℝ),
      Real.inv_rpow (by norm_num : (0 : ℝ) ≤ 2), Real.rpow_neg (by norm_num : (0 : ℝ) ≤ 2)]
  have e4 : (Pn ^ m) ^ (1 - 1 / vk) = (Pn ^ (1 - 1 / vk)) ^ m := pow_rpow_comm' hPn _ m
  have hB1 : (1 : ℝ) ≤ 2 * ((m : ℝ) + 1) ^ s0 := by
    have : (1 : ℝ) ≤ ((m : ℝ) + 1) ^ s0 := one_le_pow₀ (by linarith)
    linarith
  have eB : (2 * ((m : ℝ) + 1) ^ s0 * (1 / 2) ^ m) ^ (1 / vk) =
      (2 * ((m : ℝ) + 1) ^ s0) ^ (1 / vk) * ((2 : ℝ) ^ (-(1 / vk))) ^ m := by
    rw [Real.mul_rpow (by linarith : (0 : ℝ) ≤ 2 * ((m : ℝ) + 1) ^ s0)
      (pow_nonneg (by norm_num : (0 : ℝ) ≤ 1 / 2) m), e3]
  have hB2 : (2 * ((m : ℝ) + 1) ^ s0) ^ (1 / vk) ≤ 2 * ((m : ℝ) + 1) ^ s0 :=
    (Real.rpow_le_rpow_of_exponent_le hB1 hα1).trans_eq (Real.rpow_one _)
  have hCr := mul_rpow_le_aux hC0 hr hCP hD3 hα0.le hα1
  have hK0 : 0 ≤ (c ^ (-(1 / (2 * vk)))) ^ m * (2 * 2 * Real.sqrt Z ^ m) :=
    mul_nonneg (pow_nonneg (Real.rpow_nonneg hc.le _) _)
      (mul_nonneg (by norm_num) (pow_nonneg (Real.sqrt_nonneg _) _))
  have hK1 : 0 ≤ ((2 : ℝ) ^ (-(1 / vk))) ^ m * (Pn ^ (1 - 1 / vk)) ^ m *
      ((c ^ (-(1 / (2 * vk)))) ^ m * (2 * 2 * Real.sqrt Z ^ m)) :=
    mul_nonneg (mul_nonneg (pow_nonneg (Real.rpow_nonneg (by norm_num) _) _)
      (pow_nonneg (Real.rpow_nonneg hPn _) _)) hK0
  rw [e1, e2]
  calc C * (r ^ (1 / vk) * (c ^ (-(1 / (2 * vk)))) ^ m * (2 * 2 * Real.sqrt Z ^ m))
      = C * r ^ (1 / vk) * ((c ^ (-(1 / (2 * vk)))) ^ m * (2 * 2 * Real.sqrt Z ^ m)) := by ring
    _ ≤ (2 * ((m : ℝ) + 1) ^ s0 * (1 / 2) ^ m) ^ (1 / vk) * (Pn ^ m) ^ (1 - 1 / vk) *
          ((c ^ (-(1 / (2 * vk)))) ^ m * (2 * 2 * Real.sqrt Z ^ m)) :=
        mul_le_mul_of_nonneg_right hCr hK0
    _ = (2 * ((m : ℝ) + 1) ^ s0) ^ (1 / vk) * (((2 : ℝ) ^ (-(1 / vk))) ^ m * (Pn ^ (1 - 1 / vk)) ^ m *
          ((c ^ (-(1 / (2 * vk)))) ^ m * (2 * 2 * Real.sqrt Z ^ m))) := by
        rw [eB, e4]; ring
    _ ≤ (2 * ((m : ℝ) + 1) ^ s0) * (((2 : ℝ) ^ (-(1 / vk))) ^ m * (Pn ^ (1 - 1 / vk)) ^ m *
          ((c ^ (-(1 / (2 * vk)))) ^ m * (2 * 2 * Real.sqrt Z ^ m))) :=
        mul_le_mul_of_nonneg_right hB2 hK1
    _ = 8 * (((m : ℝ) + 1) ^ s0 *
          ((2 : ℝ) ^ (-(1 / vk)) * Pn ^ (1 - 1 / vk) * c ^ (-(1 / (2 * vk))) * Real.sqrt Z) ^ m) := by
        rw [mul_pow, mul_pow, mul_pow]; ring

/-- `N (b a / N) / b = a`. -/
private lemma mul_div_div_self' {N b a : ℝ} (hN : N ≠ 0) (hb : b ≠ 0) : N * (b * a / N) / b = a := by
  rw [div_eq_iff hb, mul_div_assoc', div_eq_iff hN]; ring

/-- `n √(a/n) = √(a n)` (`n > 0`, `a ≥ 0`). -/
private lemma mul_sqrt_div' {N a : ℝ} (hN : 0 < N) (ha : 0 ≤ a) : N * Real.sqrt (a / N) = Real.sqrt (a * N) := by
  have e : a * N = a / N * N ^ 2 := by
    rw [div_mul_eq_mul_div, eq_div_iff hN.ne']; ring
  rw [e, Real.sqrt_mul (div_nonneg ha hN.le), Real.sqrt_sq hN.le, mul_comm]

/-- Union bound over a two-level finite family with a uniform bound in the inner index (as Dist `P1D.union_bound`). -/
private lemma union_bound_aux {Ω' : Type*} [MeasurableSpace Ω'] (ν : Measure Ω') {ι κ : Type*}
    (I' : Finset ι) (F : ι → Finset κ) (B : ι → κ → Set Ω') (c : ι → ℝ) (hc : ∀ i, 0 ≤ c i)
    (hB : ∀ i ∈ I', ∀ k ∈ F i, ν (B i k) ≤ ENNReal.ofReal (c i)) :
    ν (⋃ i ∈ I', ⋃ k ∈ F i, B i k) ≤ ENNReal.ofReal (∑ i ∈ I', ((F i).card : ℝ) * c i) := by
  calc ν (⋃ i ∈ I', ⋃ k ∈ F i, B i k) ≤ ∑ i ∈ I', ν (⋃ k ∈ F i, B i k) :=
        measure_biUnion_finset_le _ _
    _ ≤ ∑ i ∈ I', ∑ k ∈ F i, ν (B i k) := Finset.sum_le_sum fun i _ => measure_biUnion_finset_le _ _
    _ ≤ ∑ i ∈ I', ∑ k ∈ F i, ENNReal.ofReal (c i) :=
        Finset.sum_le_sum fun i hi => Finset.sum_le_sum fun k hk => hB i hi k hk
    _ = ∑ i ∈ I', ENNReal.ofReal (((F i).card : ℝ) * c i) := by
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [Finset.sum_const, nsmul_eq_mul, ENNReal.ofReal_mul (Nat.cast_nonneg _),
          ENNReal.ofReal_natCast]
    _ = ENNReal.ofReal (∑ i ∈ I', ((F i).card : ℝ) * c i) :=
        (ENNReal.ofReal_sum_of_nonneg fun i _ => mul_nonneg (Nat.cast_nonneg _) (hc i)).symm

/-! ### Membership lemmas and the window -/

lemma mem_Omw {S : Finset (Fin X.p)} : S ∈ X.Omw ↔ S.card ≤ min X.mbar (capK n X.p) := by
  simp only [RowSetting.Omw, Finset.mem_filter, Finset.mem_univ, true_and, iff_self]

lemma mem_Jbig {k : ℕ} {J : Finset (Fin X.p)} :
    J ∈ X.Jbig k ↔ Disjoint J X.S0 ∧ k < J.card ∧ J.card ≤ X.mbar := by
  simp only [RowSetting.Jbig, Finset.mem_filter, Finset.mem_powerset]
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨(Finset.subset_sdiff.mp h1).2, h2⟩
  · rintro ⟨h1, h2⟩
    exact ⟨Finset.subset_sdiff.mpr ⟨Finset.subset_univ _, h1⟩, h2⟩

lemma card_union_le_q (hI : CondI P n) {S : Finset (Fin X.p)} (hS : S.card ≤ X.mbar) :
    (S ∪ X.S0).card ≤ P.q n :=
  le_trans (Finset.card_union_le _ _)
    (le_trans (Nat.add_le_add_right hS _) (P.card_le_q hI X.hmbar2 X.hS0))

/-! ### `x_d` and one block of (S) -/

private lemma log5p_nonneg : 0 ≤ Real.log (5 * (X.p : ℝ)) := by
  have hp1 : (1 : ℝ) ≤ X.p := by
    have h : 2 ≤ X.p := X.hp2
    exact_mod_cast (show 1 ≤ X.p by omega)
  exact Real.log_nonneg (by linarith)

private lemma xd_pos (d : ℕ) {t : ℝ} (ht : 0 < t) : 0 < X.xd d t := by
  have h1 := log5p_nonneg X
  have h2 : 0 ≤ (d : ℝ) * (Real.log (5 * (X.p : ℝ)) + 1) := mul_nonneg (Nat.cast_nonneg _) (by linarith)
  show 0 < (d : ℝ) * (Real.log (5 * (X.p : ℝ)) + 1) + t
  linarith

/-- `log(5p) + 1 ≤ (A + 1) log n` (`2 ≤ p ≤ n^A`, `log n ≥ 8`). -/
private lemma log5p_le (hI : CondI P n) : Real.log (5 * (X.p : ℝ)) + 1 ≤ (P.A + 1) * Real.log n := by
  have hl8 := hI.log_ge_8
  have hn0 : (0 : ℝ) < n := by have := hI.n_ge_256; linarith
  have hp0 : (0 : ℝ) < X.p := by
    have h : 2 ≤ X.p := X.hp2
    exact_mod_cast (show 0 < X.p by omega)
  have h5 : Real.log 5 + 1 ≤ Real.log n := by
    have := Real.log_le_sub_one_of_pos (show (0 : ℝ) < 5 by norm_num)
    linarith
  have hlogp : Real.log (X.p : ℝ) ≤ P.A * Real.log n := by
    have h := Real.log_le_log hp0 X.hpA
    rwa [Real.log_rpow hn0] at h
  rw [Real.log_mul (by norm_num) hp0.ne']
  linarith

/-- The geometric sum of Lemma 2.1: `∑_{d=1}^{D} p^d · 2·5^d e^{-x_d} ≤ 2e^{-t}` (`∑ e^{-d} ≤ 1`). -/
private lemma geom_S5 (D : ℕ) (t : ℝ) :
    ∑ d ∈ Finset.Icc 1 D, (X.p : ℝ) ^ d * (2 * 5 ^ d * Real.exp (-X.xd d t)) ≤ 2 * Real.exp (-t) := by
  have hp0 : (0 : ℝ) < 5 * (X.p : ℝ) := by
    have h : 2 ≤ X.p := X.hp2
    have : (0 : ℝ) < X.p := by exact_mod_cast (show 0 < X.p by omega)
    linarith
  have hterm : ∀ d ∈ Finset.Icc 1 D, (X.p : ℝ) ^ d * (2 * 5 ^ d * Real.exp (-X.xd d t)) =
      2 * Real.exp (-t) * Real.exp (-1) ^ d := by
    intro d _
    have hpd : (X.p : ℝ) ^ d * 5 ^ d = Real.exp (d * Real.log (5 * (X.p : ℝ))) := by
      rw [Real.exp_nat_mul, Real.exp_log hp0, mul_pow, mul_comm]
    have he1 : Real.exp (-1) ^ d = Real.exp (d * -1) := (Real.exp_nat_mul _ _).symm
    calc (X.p : ℝ) ^ d * (2 * 5 ^ d * Real.exp (-X.xd d t))
        = 2 * ((X.p : ℝ) ^ d * 5 ^ d) *
            Real.exp (-((d : ℝ) * (Real.log (5 * (X.p : ℝ)) + 1) + t)) := by
          unfold xd; ring
      _ = 2 * (Real.exp (d * Real.log (5 * (X.p : ℝ))) *
            Real.exp (-((d : ℝ) * (Real.log (5 * (X.p : ℝ)) + 1) + t))) := by
          rw [hpd]; ring
      _ = 2 * Real.exp (d * Real.log (5 * (X.p : ℝ)) +
            -((d : ℝ) * (Real.log (5 * (X.p : ℝ)) + 1) + t)) := by
          rw [Real.exp_add]
      _ = 2 * Real.exp (-t + d * -1) := by
          rw [show (d : ℝ) * Real.log (5 * (X.p : ℝ)) + -((d : ℝ) * (Real.log (5 * (X.p : ℝ)) + 1) + t)
            = -t + d * -1 by ring]
      _ = 2 * Real.exp (-t) * Real.exp (-1) ^ d := by rw [Real.exp_add, he1]; ring
  rw [Finset.sum_congr rfl hterm, ← Finset.mul_sum]
  have hx0 : 0 ≤ Real.exp (-1) := (Real.exp_pos _).le
  have hx1 : Real.exp (-1) ≤ 1 / 2 := by
    have h2 : (2 : ℝ) ≤ Real.exp 1 := by have := Real.add_one_le_exp (1 : ℝ); linarith
    have hmul : Real.exp (-1) * Real.exp 1 = 1 := by rw [← Real.exp_add]; norm_num
    have := mul_le_mul_of_nonneg_left h2 hx0
    linarith
  have hgeom : ∑ d ∈ Finset.Icc 1 D, Real.exp (-1) ^ d ≤ 1 := by
    have hIco : Finset.Icc 1 D = Finset.Ico 1 (D + 1) := by
      ext d; simp only [Finset.mem_Icc, Finset.mem_Ico]; omega
    rw [hIco]
    refine (geom_sum_Ico_le_of_lt_one hx0 (by linarith)).trans ?_
    rw [pow_one, div_le_one (by linarith)]
    linarith
  have h2 : 0 ≤ 2 * Real.exp (-t) := by positivity
  calc 2 * Real.exp (-t) * ∑ d ∈ Finset.Icc 1 D, Real.exp (-1) ^ d ≤ 2 * Real.exp (-t) * 1 :=
        mul_le_mul_of_nonneg_left hgeom h2
    _ = 2 * Real.exp (-t) := mul_one _

/-- One block of (S): `P{8ϰ x_d < ‖𝖶_T‖²} ≤ 2·5^d e^{-x_d}` from `SCnetT` at `x = x_d` (radius and remainder
from (c): `√(2x_d) ≤ C_R log n ≤ √n/(4𝖻)` and `9𝖻³x_d^{3/2}/√n ≤ ϱ_n ≤ log 2`). -/
private lemma ST_block (hI : CondI P n) (I : P1CoreInputs P n X) {t : ℝ} (ht1 : 1 ≤ t)
    (ht2 : t ≤ Real.log n ^ 2) (T : Finset (Fin X.p)) (h1 : 1 ≤ T.card) (h2 : T.card ≤ P.q n) :
    X.μ {ω | 8 * P.vk * X.xd T.card t < X.WT ω T} ≤
      ENNReal.ofReal (2 * 5 ^ T.card * Real.exp (-X.xd T.card t)) := by
  have hl := hI.log_ge_8
  have hl0 : 0 ≤ Real.log n := by linarith
  have hn0 : (0 : ℝ) < n := by have := hI.n_ge_256; linarith
  have hsn : 0 < Real.sqrt n := Real.sqrt_pos.mpr hn0
  have hCR := P.CR_pos
  have hb := P.bS_pos
  have hR0 : 0 ≤ P.CR * Real.log n := mul_nonneg hCR.le hl0
  have hx0 : 0 < X.xd T.card t := xd_pos X T.card (by linarith)
  have hxR : X.xd T.card t ≤ P.CR ^ 2 * (Real.log n) ^ 2 / 12 :=
    hI.xd_le_CR_sq h2 ht1 ht2 X.hp2 X.hpA
  have hC0 : 0 ≤ P.CR ^ 2 * (Real.log n) ^ 2 := by positivity
  have hxR2 : X.xd T.card t ≤ (P.CR * Real.log n) ^ 2 := by rw [mul_pow]; linarith
  have hsq : Real.sqrt (2 * X.xd T.card t) ≤ Real.sqrt n / (4 * P.bS) := by
    refine le_trans (P1D.sqrt_le_of_le_sq hR0 ?_) hI.radius_4b
    rw [mul_pow]; linarith
  have h32 : X.xd T.card t ^ (3 / 2 : ℝ) ≤ (P.CR * Real.log n) ^ 3 := by
    have h := Real.rpow_le_rpow hx0.le hxR2 (by norm_num : (0 : ℝ) ≤ 3 / 2)
    have e : ((P.CR * Real.log n) ^ 2) ^ (3 / 2 : ℝ) = (P.CR * Real.log n) ^ 3 := by
      rw [← Real.rpow_natCast (P.CR * Real.log n) 2, ← Real.rpow_mul hR0,
        ← Real.rpow_natCast (P.CR * Real.log n) 3]
      congr 1
      norm_num
    rw [e] at h
    exact h
  have hrem : 9 * P.bS ^ 3 * X.xd T.card t ^ (3 / 2 : ℝ) / Real.sqrt n ≤ Real.log 2 := by
    have hc := hI.c_rho
    rw [P.rho_eq] at hc
    have hb3 : 0 ≤ P.bS ^ 3 := pow_nonneg hb.le 3
    have hR3 : 0 ≤ (P.CR * Real.log n) ^ 3 := pow_nonneg hR0 3
    have h1 := mul_le_mul_of_nonneg_left h32 hb3
    have hx32 : 0 ≤ P.bS ^ 3 * X.xd T.card t ^ (3 / 2 : ℝ) :=
      mul_nonneg hb3 (Real.rpow_nonneg hx0.le _)
    have h2 : 9 * P.bS ^ 3 * X.xd T.card t ^ (3 / 2 : ℝ) ≤
        24 * P.bS ^ 3 * P.CR ^ 3 * (Real.log n) ^ 3 := by
      rw [mul_pow] at h1 hR3
      have h3 : 0 ≤ P.bS ^ 3 * (P.CR ^ 3 * Real.log n ^ 3) := mul_nonneg hb3 hR3
      linarith
    calc 9 * P.bS ^ 3 * X.xd T.card t ^ (3 / 2 : ℝ) / Real.sqrt n
        ≤ 24 * P.bS ^ 3 * P.CR ^ 3 * (Real.log n) ^ 3 / Real.sqrt n :=
          div_le_div_of_nonneg_right h2 hsn.le
      _ ≤ Real.log 2 := hc
  refine (I.SCnetT T h1 h2 (X.xd T.card t) hx0 hsq).trans (ENNReal.ofReal_le_ofReal ?_)
  have he : Real.exp (-X.xd T.card t + 9 * P.bS ^ 3 * X.xd T.card t ^ (3 / 2 : ℝ) / Real.sqrt n) ≤
      2 * Real.exp (-X.xd T.card t) := by
    calc Real.exp (-X.xd T.card t + 9 * P.bS ^ 3 * X.xd T.card t ^ (3 / 2 : ℝ) / Real.sqrt n)
        ≤ Real.exp (-X.xd T.card t + Real.log 2) := Real.exp_le_exp.mpr (by linarith)
      _ = 2 * Real.exp (-X.xd T.card t) := by rw [Real.exp_add, Real.exp_log two_pos]; ring
  calc (5 : ℝ) ^ T.card *
        Real.exp (-X.xd T.card t + 9 * P.bS ^ 3 * X.xd T.card t ^ (3 / 2 : ℝ) / Real.sqrt n)
      ≤ 5 ^ T.card * (2 * Real.exp (-X.xd T.card t)) :=
        mul_le_mul_of_nonneg_left he (by positivity)
    _ = 2 * 5 ^ T.card * Real.exp (-X.xd T.card t) := by ring

/-! ### Lemma 2.1 -/

/-- **Lemma 2.1** (`A4:lem2.1`): for `1 ≤ t ≤ (log n)²`, `P(ℰ_tᶜ) ≤ 7e^{-t}` (`1 + 4 + 2/(e-1) ≤ 7`). -/
theorem lem2_1 (hI : CondI P n) (I : P1CoreInputs P n X) {t : ℝ} (ht1 : 1 ≤ t)
    (ht2 : t ≤ Real.log n ^ 2) :
    X.μ {ω | ¬ X.good t ω} ≤ ENNReal.ofReal (7 * Real.exp (-t)) := by
  have hn0 : (0 : ℝ) < n := by have := hI.n_ge_256; linarith
  have hn1 : 1 ≤ n := hI.one_le_n
  have hK := P.K_pos
  have ht0' : 0 < t := by linarith
  have hp1 : 1 ≤ X.p := by
    have h : 2 ≤ X.p := X.hp2
    omega
  have hδ : deltaE3 P.L n X.p (P.q n) t ≤ 1 / 8 :=
    (P.deltaE3_le hn1 hp1 X.hpA ht2).trans hI.b_d
  obtain ⟨τ1, hτ1⟩ : ∃ τ1, τ1 = Real.sqrt (640 * P.K ^ 4 * t / n) := ⟨_, rfl⟩
  obtain ⟨τ2, hτ2⟩ : ∃ τ2, τ2 = Real.sqrt (2 * P.K ^ 2 * t / n) := ⟨_, rfl⟩
  have hK4 : (0 : ℝ) < 640 * P.K ^ 4 := mul_pos (by norm_num) (pow_pos hK 4)
  have hK2 : (0 : ℝ) < 2 * P.K ^ 2 := mul_pos (by norm_num) (pow_pos hK 2)
  have hq1 : 0 < 640 * P.K ^ 4 * t / n := div_pos (mul_pos hK4 ht0') hn0
  have hq2 : 0 < 2 * P.K ^ 2 * t / n := div_pos (mul_pos hK2 ht0') hn0
  have hτ1sq : τ1 ^ 2 = 640 * P.K ^ 4 * t / n := by rw [hτ1]; exact Real.sq_sqrt hq1.le
  have hτ2sq : τ2 ^ 2 = 2 * P.K ^ 2 * t / n := by rw [hτ2]; exact Real.sq_sqrt hq2.le
  have hτ1pos : 0 < τ1 := by rw [hτ1]; exact Real.sqrt_pos.mpr hq1
  have hτ2pos : 0 < τ2 := by rw [hτ2]; exact Real.sqrt_pos.mpr hq2
  have hτ1le : τ1 ≤ 1 := by
    rw [hτ1]
    apply P1D.sqrt_le_of_le_sq zero_le_one
    rw [one_pow, div_le_one hn0]
    have h640 := hI.b_640
    have : 640 * P.K ^ 4 * t ≤ 640 * P.K ^ 4 * Real.log n ^ 2 := mul_le_mul_of_nonneg_left ht2 hK4.le
    linarith
  -- the four failure sets
  set A0 := {ω | ¬ X.E3 (deltaE3 P.L n X.p (P.q n) t) ω} with hA0
  set A1 := {ω | τ1 ≤ |X.sE ω / n - 1|} with hA1
  set A2 := {ω | τ2 ≤ |X.eb ω|} with hA2
  set A3 := ⋃ d ∈ Finset.Icc 1 (P.q n), ⋃ T ∈ (Finset.univ : Finset (Fin X.p)).powersetCard d,
    {ω | 8 * P.vk * X.xd d t < X.WT ω T} with hA3
  have hsub : {ω | ¬ X.good t ω} ⊆ A0 ∪ A1 ∪ A2 ∪ A3 := by
    intro ω hω
    by_contra hc
    simp only [Set.mem_union, not_or] at hc
    obtain ⟨⟨⟨h0, h1⟩, h2⟩, h3⟩ := hc
    have hω' : ¬ X.good t ω := hω
    apply hω'
    unfold RowSetting.good RowSetting.N1 RowSetting.ST
    refine ⟨not_not.mp h0, ⟨?_, ?_⟩, ?_⟩
    · have h1' : |X.sE ω / n - 1| < τ1 := not_le.mp h1
      have hs : X.sE ω / n * n = X.sE ω := div_mul_cancel₀ _ hn0.ne'
      have e0 : X.sE ω - n = n * (X.sE ω / n - 1) := by linarith
      have e2 : Real.sqrt (640 * P.K ^ 4 * n * t) = n * τ1 := by
        rw [hτ1, mul_sqrt_div' hn0 (mul_pos hK4 ht0').le]
        congr 1
        ring
      rw [e0, abs_mul, abs_of_pos hn0, e2]
      exact mul_le_mul_of_nonneg_left h1'.le hn0.le
    · have h2' : |X.eb ω| < τ2 := not_le.mp h2
      have hsq : X.eb ω ^ 2 < τ2 ^ 2 := by
        have h := mul_self_lt_mul_self (abs_nonneg (X.eb ω)) h2'
        rw [← sq_abs (X.eb ω)]
        linarith
      rw [hτ2sq] at hsq
      have h3' : (n : ℝ) * X.eb ω ^ 2 ≤ n * (2 * P.K ^ 2 * t / n) :=
        mul_le_mul_of_nonneg_left hsq.le hn0.le
      have e : (n : ℝ) * (2 * P.K ^ 2 * t / n) = 2 * P.K ^ 2 * t := by
        rw [mul_div_assoc', div_eq_iff hn0.ne']; ring
      linarith
    · intro T hT1 hTq
      by_contra hlt
      apply h3
      rw [hA3]
      simp only [Set.mem_iUnion]
      exact ⟨T.card, Finset.mem_Icc.mpr ⟨hT1, hTq⟩, T,
        Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _, rfl⟩, not_le.mp hlt⟩
  -- the four bounds
  have b0 : X.μ A0 ≤ ENNReal.ofReal (Real.exp (-t)) := I.E3prob t ht0' hδ
  have b1 : X.μ A1 ≤ ENNReal.ofReal (2 * Real.exp (-t)) := by
    have h := I.Bb τ1 hτ1pos hτ1le
    have e : (n : ℝ) * τ1 ^ 2 / (640 * P.K ^ 4) = t := by
      rw [hτ1sq]; exact mul_div_div_self' hn0.ne' hK4.ne'
    rw [e] at h
    exact h
  have b2 : X.μ A2 ≤ ENNReal.ofReal (2 * Real.exp (-t)) := by
    have h := I.Bc τ2 hτ2pos
    have e : (n : ℝ) * τ2 ^ 2 / (2 * P.K ^ 2) = t := by
      rw [hτ2sq]; exact mul_div_div_self' hn0.ne' hK2.ne'
    rw [e] at h
    exact h
  have hcpos : ∀ d : ℕ, 0 ≤ 2 * 5 ^ d * Real.exp (-X.xd d t) := fun d => by positivity
  have hcard : ∀ d : ℕ,
      (((Finset.univ : Finset (Fin X.p)).powersetCard d).card : ℝ) ≤ (X.p : ℝ) ^ d := by
    intro d
    rw [Finset.card_powersetCard, Finset.card_univ, Fintype.card_fin]
    exact_mod_cast Nat.choose_le_pow X.p d
  have b3 : X.μ A3 ≤ ENNReal.ofReal (2 * Real.exp (-t)) := by
    refine (union_bound_aux X.μ (Finset.Icc 1 (P.q n))
      (fun d => (Finset.univ : Finset (Fin X.p)).powersetCard d)
      (fun d T => {ω | 8 * P.vk * X.xd d t < X.WT ω T})
      (fun d => 2 * 5 ^ d * Real.exp (-X.xd d t)) hcpos ?_).trans (ENNReal.ofReal_le_ofReal ?_)
    · intro d hd T hT
      have hT' := Finset.mem_powersetCard.mp hT
      have hd' := Finset.mem_Icc.mp hd
      have h := ST_block X hI I ht1 ht2 T (by rw [hT'.2]; exact hd'.1) (by rw [hT'.2]; exact hd'.2)
      rw [hT'.2] at h
      exact h
    · exact le_trans (Finset.sum_le_sum fun d _ => mul_le_mul_of_nonneg_right (hcard d) (hcpos d))
        (geom_S5 X (P.q n) t)
  have he := Real.exp_pos (-t)
  calc X.μ {ω | ¬ X.good t ω} ≤ X.μ (A0 ∪ A1 ∪ A2 ∪ A3) := measure_mono hsub
    _ ≤ X.μ A0 + X.μ A1 + X.μ A2 + X.μ A3 := by
        refine (measure_union_le _ _).trans (add_le_add ?_ le_rfl)
        refine (measure_union_le _ _).trans (add_le_add ?_ le_rfl)
        exact measure_union_le _ _
    _ ≤ ENNReal.ofReal (Real.exp (-t)) + ENNReal.ofReal (2 * Real.exp (-t)) +
          ENNReal.ofReal (2 * Real.exp (-t)) + ENNReal.ofReal (2 * Real.exp (-t)) :=
        add_le_add (add_le_add (add_le_add b0 b1) b2) b3
    _ = ENNReal.ofReal (7 * Real.exp (-t)) := by
        rw [← ENNReal.ofReal_add (by positivity) (by positivity),
          ← ENNReal.ofReal_add (by positivity) (by positivity),
          ← ENNReal.ofReal_add (by positivity) (by positivity)]
        congr 1
        ring

/-! ### The shared weights: `K₁₁`, `ℓ`, `ν`, `BF`, (D11) -/

lemma K11_pos : 0 < X.K11 := Real.exp_pos _

lemma K11_eq : X.K11 = (2 * (X.p : ℝ)) ^ X.s0 * ((n : ℝ) + 1) ^ ((X.s0 : ℝ) / 2) := by
  have hp : (0 : ℝ) < 2 * (X.p : ℝ) := by
    have h : 2 ≤ X.p := X.hp2
    have : (0 : ℝ) < X.p := by exact_mod_cast (show 0 < X.p by omega)
    linarith
  have hn1 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  unfold K11
  rw [Real.exp_add, Real.exp_nat_mul, Real.exp_log hp, Real.rpow_def_of_pos hn1, mul_comm (Real.log _)]

lemma ell_pos (I : P1CoreInputs P n X) {ω : Ω} (hb : 0 < X.b ω) (S : Finset (Fin X.p)) : 0 < X.ell ω S := by
  have hD : 0 < X.Dd ω S := by linarith [I.D2a ω S]
  have hQ : 0 < 2 * X.b ω + X.Q ω S := by linarith [I.Q_nn ω S]
  exact mul_pos (mul_pos (I.w_pos _) (Real.rpow_pos_of_pos hD _)) (Real.rpow_pos_of_pos hQ _)

lemma log_ell (I : P1CoreInputs P n X) {ω : Ω} (hb : 0 < X.b ω) (S : Finset (Fin X.p)) :
    Real.log (X.ell ω S) = Real.log (X.w S.card) - 1 / 2 * Real.log (X.Dd ω S) -
      X.nu * Real.log (2 * X.b ω + X.Q ω S) := by
  have hD : 0 < X.Dd ω S := by linarith [I.D2a ω S]
  have hQ : 0 < 2 * X.b ω + X.Q ω S := by linarith [I.Q_nn ω S]
  have hw := I.w_pos S.card
  unfold ell
  rw [Real.log_mul (mul_pos hw (Real.rpow_pos_of_pos hD _)).ne' (Real.rpow_pos_of_pos hQ _).ne',
    Real.log_mul hw.ne' (Real.rpow_pos_of_pos hD _).ne', Real.log_rpow hD, Real.log_rpow hQ]
  ring

lemma nu_eq : X.nu = ((n : ℝ) + 0.02) / 2 := by unfold nu nuPost a0; linarith

lemma BF_pos (I : P1CoreInputs P n X) {ω : Ω} (hb : 0 < X.b ω) (J : Finset (Fin X.p)) : 0 < X.BF ω J :=
  div_pos (X.ell_pos I hb _) (X.ell_pos I hb _)

/-- (D11) in multiplicative form, proved from (D1)–(D3) (Dist `D11`). -/
private lemma D11_mul_aux (I : P1CoreInputs P n X) {ω : Ω} (hb : 0 < X.b ω) (S : Finset (Fin X.p)) :
    X.ell ω S ≤ X.K11 * X.ell ω (S ∪ X.S0) := by
  have h1 := X.ell_pos I hb S
  have h2 := X.ell_pos I hb (S ∪ X.S0)
  have hkk : S.card ≤ (S ∪ X.S0).card := Finset.card_le_card Finset.subset_union_left
  have hk's : (S ∪ X.S0).card - S.card ≤ X.s0 := by
    have h := Finset.card_union_le S X.S0
    have h' : X.s0 = X.S0.card := rfl
    omega
  have hk'p : (S ∪ X.S0).card ≤ X.p := by
    calc (S ∪ X.S0).card ≤ (Finset.univ : Finset (Fin X.p)).card := Finset.card_le_univ _
      _ = X.p := by rw [Finset.card_univ, Fintype.card_fin]
  have hp2 : (1 : ℝ) ≤ 2 * X.p := by
    have h : 2 ≤ X.p := X.hp2
    exact_mod_cast (show 1 ≤ 2 * X.p by omega)
  have hl2p : 0 ≤ Real.log (2 * X.p) := Real.log_nonneg hp2
  have hln1 : 0 ≤ Real.log ((n : ℝ) + 1) :=
    Real.log_nonneg (by linarith [Nat.cast_nonneg (α := ℝ) n])
  -- the prior factor
  have hw : Real.log (X.w S.card) - Real.log (X.w (S ∪ X.S0).card) ≤
      (((S ∪ X.S0).card - S.card : ℕ) : ℝ) * Real.log (2 * X.p) := by
    rcases Nat.eq_or_lt_of_le hkk with he | hlt
    · rw [he]; simp
    · have h := I.D3a S.card (S ∪ X.S0).card hlt hk'p
      have hwk := I.w_pos S.card
      have hwk' := I.w_pos (S ∪ X.S0).card
      rw [← Real.log_div hwk.ne' hwk'.ne', ← Real.log_pow]
      exact Real.log_le_log (div_pos hwk hwk') h
  -- the determinant factor
  have hD : Real.log (X.Dd ω (S ∪ X.S0)) - Real.log (X.Dd ω S) ≤
      (((S ∪ X.S0).card - S.card : ℕ) : ℝ) * Real.log ((n : ℝ) + 1) := by
    have hD1 : 0 < X.Dd ω S := by linarith [I.D2a ω S]
    have hD2 : 0 < X.Dd ω (S ∪ X.S0) := by linarith [I.D2a ω (S ∪ X.S0)]
    have h := I.D2c ω S (S ∪ X.S0) Finset.subset_union_left
    rw [← Real.log_div hD2.ne' hD1.ne', ← Real.log_pow]
    exact Real.log_le_log (div_pos hD2 hD1) h
  -- the residual factor
  have hQ : X.Q ω (S ∪ X.S0) ≤ X.Q ω S := I.Qmono ω S _ Finset.subset_union_left
  have hQl : Real.log (2 * X.b ω + X.Q ω (S ∪ X.S0)) ≤ Real.log (2 * X.b ω + X.Q ω S) :=
    Real.log_le_log (by linarith [I.Q_nn ω (S ∪ X.S0)]) (by linarith)
  have hnu : 0 ≤ X.nu := by rw [X.nu_eq]; positivity
  have hks : (((S ∪ X.S0).card - S.card : ℕ) : ℝ) ≤ X.s0 := by exact_mod_cast hk's
  have e1 := mul_le_mul_of_nonneg_right hks hl2p
  have e2 := mul_le_mul_of_nonneg_right hks hln1
  have e3 := mul_le_mul_of_nonneg_left hQl hnu
  rw [← Real.exp_log h1, ← Real.exp_log h2, K11, ← Real.exp_add]
  apply Real.exp_le_exp.mpr
  rw [X.log_ell I hb, X.log_ell I hb]
  linarith

/-- (D11), ratio form (Select 2716–2731, Dist `step4`). -/
theorem D11 (I : P1CoreInputs P n X) {ω : Ω} (hb : 0 < X.b ω) (S : Finset (Fin X.p)) :
    X.ell ω S / X.ell ω (S ∪ X.S0) ≤ (2 * (X.p : ℝ)) ^ X.s0 * ((n : ℝ) + 1) ^ ((X.s0 : ℝ) / 2) := by
  rw [div_le_iff₀ (X.ell_pos I hb _), ← X.K11_eq]
  exact D11_mul_aux X I hb S

/-- (D11), multiplicative form (for Dist 2365 onward). -/
theorem D11_mul (I : P1CoreInputs P n X) {ω : Ω} (hb : 0 < X.b ω) (S : Finset (Fin X.p)) :
    X.ell ω S ≤ X.K11 * X.ell ω (S ∪ X.S0) :=
  D11_mul_aux X I hb S

/-! ### Lemma 2.2 -/

set_option maxHeartbeats 1600000 in
/-- **Lemma 2.2** (`A4:lem2.2`) on the full range `1 ≤ t ≤ (log n)²`. -/
theorem lem2_2 (hI : CondI P n) (I : P1CoreInputs P n X) {t : ℝ} (ht1 : 1 ≤ t)
    (ht2 : t ≤ Real.log n ^ 2) {ω : Ω} (hω : X.good t ω) : X.Lem22 t ω := by
  have hn256 := hI.n_ge_256
  have hn0 : (0 : ℝ) < n := by linarith
  have hN : (0 : ℝ) < (n : ℝ) - 1 := by linarith
  have hn1 : 1 ≤ n := hI.one_le_n
  have hl := hI.log_ge_8
  have hl0 : 0 ≤ Real.log n := by linarith
  have hK := P.hK
  have hCN := P.CN_pos
  have hCR := P.CR_pos
  have hCRl : 0 ≤ P.CR * Real.log n := mul_nonneg hCR.le hl0
  have ht0 : (0 : ℝ) ≤ t := by linarith
  have hp1 : 1 ≤ X.p := by
    have h : 2 ≤ X.p := X.hp2
    omega
  have hS0c : X.S0.card ≤ P.s := X.hS0
  have hmb1 : P.s ≤ X.mbar := X.hmbar1
  have h8vk : 8 * P.vk ≤ 12 := by linarith [P.vk_lt]
  have hL5 := log5p_le X hI
  have hlogsq : Real.log n ^ 2 ≤ n := by
    have h640 := hI.b_640
    have hK4 : (1 : ℝ) ≤ P.K ^ 4 := one_le_pow₀ hK
    have h1 : Real.log n ^ 2 ≤ P.K ^ 4 * Real.log n ^ 2 := le_mul_of_one_le_left (sq_nonneg _) hK4
    have h2 : 0 ≤ P.K ^ 4 * Real.log n ^ 2 := by positivity
    linarith
  have htn : t ≤ n := ht2.trans hlogsq
  obtain ⟨hD, ⟨hN1a, hN1b⟩, hST⟩ := hω
  have hE3 : X.E3 (P.dn n) ω := I.E3mono _ _ ω (P.deltaE3_le hn1 hp1 X.hpA ht2) hD
  have hdes := I.des (P.dn n) ω hI.b_d hE3
  have hδ0 := P.dn_nonneg n
  -- (E0)
  have hs0p : X.S0.card ≤ X.p := by
    calc X.S0.card ≤ (Finset.univ : Finset (Fin X.p)).card := Finset.card_le_univ _
      _ = X.p := by rw [Finset.card_univ, Fintype.card_fin]
  have hS0 : X.S0 ∈ X.Omw := by
    rw [X.mem_Omw]
    refine le_min (le_trans hS0c hmb1) ?_
    unfold capK
    refine le_min hs0p ?_
    rw [Nat.le_div_iff_mul_le (by norm_num)]
    have := hI.a_2s
    omega
  have hW : ∀ T : Finset (Fin X.p), 1 ≤ T.card → T.card ≤ P.q n →
      X.WT ω T ≤ P.CR ^ 2 * (Real.log n) ^ 2 := by
    intro T h1 h2
    have hS := hST T h1 h2
    have hx0 : 0 < X.xd T.card t := xd_pos X T.card (by linarith)
    have hxR : X.xd T.card t ≤ P.CR ^ 2 * (Real.log n) ^ 2 / 12 :=
      hI.xd_le_CR_sq h2 ht1 ht2 X.hp2 X.hpA
    have h12 : 8 * P.vk * X.xd T.card t ≤ 12 * X.xd T.card t := mul_le_mul_of_nonneg_right h8vk hx0.le
    linarith
  -- (E1′)
  set r := Real.sqrt (n * t) with hr
  have hr2 : r ^ 2 = n * t := Real.sq_sqrt (mul_nonneg hn0.le ht0)
  have hr1 : 1 ≤ r := by
    rw [hr]
    apply P1D.le_sqrt_of_sq_le zero_le_one
    have hnt := mul_le_mul hn256 ht1 zero_le_one (by linarith)
    linarith
  have htr : t ≤ r := by
    rw [hr]
    apply P1D.le_sqrt_of_sq_le ht0
    have htt := mul_le_mul_of_nonneg_right htn ht0
    linarith
  have hE1a : |X.e2 ω - ((n : ℝ) - 1)| ≤ 29 * P.K ^ 2 * r := by
    have hs : Real.sqrt (640 * P.K ^ 4 * n * t) ≤ 25.3 * P.K ^ 2 * r := by
      apply P1D.sqrt_le_of_le_sq (mul_nonneg (by positivity) (by linarith))
      rw [mul_pow, mul_pow, hr2]
      have hK4 : (0 : ℝ) ≤ P.K ^ 4 * (n * t) := mul_nonneg (by positivity) (mul_nonneg hn0.le ht0)
      linarith
    have he2 := I.e2_eq ω
    have hK2 : 1 ≤ P.K ^ 2 := one_le_pow₀ hK
    have e : X.e2 ω - ((n : ℝ) - 1) = (X.sE ω - n) - n * X.eb ω ^ 2 + 1 := by rw [he2]; ring
    rw [e]
    have hnb : 0 ≤ (n : ℝ) * X.eb ω ^ 2 := by positivity
    have h1 : 2 * P.K ^ 2 * t ≤ 2 * P.K ^ 2 * r := mul_le_mul_of_nonneg_left htr (by positivity)
    have h2 : 1 ≤ P.K ^ 2 * r := by
      have hKr := mul_le_mul hK2 hr1 zero_le_one (by positivity)
      linarith
    have hab1 := neg_abs_le (X.sE ω - n)
    have hab2 := le_abs_self (X.sE ω - n)
    rw [abs_le]
    constructor <;> linarith
  have hsq : Real.sqrt (t / n) * n = r := by
    rw [mul_comm, mul_sqrt_div' hn0 ht0, hr, mul_comm]
  have hE1b : 29 * P.K ^ 2 * r ≤ ((n : ℝ) - 1) * P.eps1 n t := by
    unfold P1Par.eps1
    have hst : 0 ≤ Real.sqrt (t / n) := Real.sqrt_nonneg _
    have hK2 : 0 ≤ P.K ^ 2 := by positivity
    have h44 : 44 * Real.sqrt (t / n) ≤ 15 * r := by
      rw [← hsq]
      have h4 := mul_le_mul_of_nonneg_left (show (44 : ℝ) ≤ 15 * n by linarith) hst
      linarith
    have h1 := mul_le_mul_of_nonneg_left h44 hK2
    have e : 44 * P.K ^ 2 * (Real.sqrt (t / n) * n) = 44 * P.K ^ 2 * r := by rw [hsq]
    linarith
  have hE1c : X.eb ω ^ 2 ≤ 2 * P.K ^ 2 * t / n := by
    rw [le_div_iff₀ hn0]; linarith
  -- the noise term `δ_n √n |ε̄| ≤ 1.5 δ_n K log n`
  have heb : Real.sqrt n * |X.eb ω| ≤ P.K * Real.sqrt (2 * t) := by
    have h1 : Real.sqrt n * |X.eb ω| = Real.sqrt (n * X.eb ω ^ 2) := by
      rw [Real.sqrt_mul hn0.le, Real.sqrt_sq_eq_abs]
    have h2 : Real.sqrt (2 * P.K ^ 2 * t) = P.K * Real.sqrt (2 * t) := by
      rw [show 2 * P.K ^ 2 * t = P.K ^ 2 * (2 * t) by ring, Real.sqrt_mul (by positivity),
        Real.sqrt_sq (by linarith)]
    rw [h1, ← h2]
    exact Real.sqrt_le_sqrt hN1b
  have h2t : Real.sqrt (2 * t) ≤ 1.5 * Real.log n := by
    apply P1D.sqrt_le_of_le_sq (by linarith)
    linarith
  have hebK : Real.sqrt n * |X.eb ω| ≤ P.K * (1.5 * Real.log n) :=
    heb.trans (mul_le_mul_of_nonneg_left h2t (by linarith))
  -- (N2′), both links
  have hN2a : ∀ T : Finset (Fin X.p), 1 ≤ T.card → T.card ≤ P.q n →
      X.Pe ω T ≤ X.WT ω T + P.hn n := by
    intro T h1 h2
    have hPR := hdes.PRT T h1 h2
    have hWnn := I.WT_nn ω T
    have hw : Real.sqrt (X.WT ω T) ≤ P.CR * Real.log n :=
      P1D.sqrt_le_of_le_sq hCRl (by rw [mul_pow]; exact hW T h1 h2)
    have ha0 : 0 ≤ P.dn n * Real.sqrt n * |X.eb ω| :=
      mul_nonneg (mul_nonneg hδ0 (Real.sqrt_nonneg _)) (abs_nonneg _)
    have ha : P.dn n * Real.sqrt n * |X.eb ω| ≤ P.Del n := by
      rw [P.Del_eq]
      have h := mul_le_mul_of_nonneg_left hebK hδ0
      have hk1 : 0 ≤ P.dn n * P.CR * Real.log n := mul_nonneg (mul_nonneg hδ0 hCR.le) hl0
      have hk2 : 0 ≤ P.dn n * P.K * Real.log n := mul_nonneg (mul_nonneg hδ0 (by linarith)) hl0
      linarith
    have key := hI.sq_add_le_add_hn (Real.sqrt_nonneg _) hw ha0 ha
    rw [Real.sq_sqrt hWnn] at key
    exact hPR.trans key
  have hN2b : ∀ T : Finset (Fin X.p), 1 ≤ T.card → T.card ≤ P.q n →
      X.WT ω T + P.hn n ≤ P.CN * ((T.card : ℝ) * Real.log n + t) := by
    intro T h1 h2
    have hS := hST T h1 h2
    have hx0 : 0 < X.xd T.card t := xd_pos X T.card (by linarith)
    have h12 : 8 * P.vk * X.xd T.card t ≤ 12 * X.xd T.card t := mul_le_mul_of_nonneg_right h8vk hx0.le
    have hxle : X.xd T.card t ≤ (T.card : ℝ) * ((P.A + 1) * Real.log n) + t := by
      have hxe : X.xd T.card t = (T.card : ℝ) * (Real.log (5 * (X.p : ℝ)) + 1) + t := rfl
      have := mul_le_mul_of_nonneg_left hL5 (Nat.cast_nonneg (α := ℝ) T.card)
      linarith
    have hCNe : P.CN = 34 + 21 * P.A := rfl
    rw [hCNe]
    have hm0 : 0 ≤ (T.card : ℝ) * Real.log n := mul_nonneg (Nat.cast_nonneg _) hl0
    have hAm := mul_nonneg P.A_pos.le hm0
    have hAt := mul_nonneg P.A_pos.le ht0
    have hhn := hI.d3
    linarith
  have hN2 : ∀ T : Finset (Fin X.p), 1 ≤ T.card → T.card ≤ P.q n →
      X.Pe ω T ≤ P.CN * ((T.card : ℝ) * Real.log n + t) :=
    fun T h1 h2 => (hN2a T h1 h2).trans (hN2b T h1 h2)
  -- `‖P_{S₀}e‖² ≤ (s+1) C_N (log n)²` (zero if `S₀ = ∅`)
  have hM0 : 0 ≤ ((P.s : ℝ) + 1) * P.CN * Real.log n ^ 2 :=
    mul_nonneg (mul_nonneg (by positivity) hCN.le) (sq_nonneg _)
  have hPS0 : X.Pe ω X.S0 ≤ ((P.s : ℝ) + 1) * P.CN * Real.log n ^ 2 := by
    rcases Nat.eq_zero_or_pos X.S0.card with h0 | h0
    · rw [Finset.card_eq_zero.mp h0, I.Pe_empty]; exact hM0
    · have hs0q : X.S0.card ≤ P.q n := le_trans hS0c hI.a_sq
      have h := hN2 X.S0 h0 hs0q
      have hs0r : (X.S0.card : ℝ) ≤ P.s := by exact_mod_cast hS0c
      have hlog1 : Real.log n ≤ Real.log n ^ 2 := by
        have := mul_le_mul_of_nonneg_left (show (1 : ℝ) ≤ Real.log n by linarith) hl0
        linarith
      have h1 : (X.S0.card : ℝ) * Real.log n ≤ (P.s : ℝ) * Real.log n ^ 2 :=
        calc (X.S0.card : ℝ) * Real.log n ≤ (P.s : ℝ) * Real.log n :=
              mul_le_mul_of_nonneg_right hs0r hl0
          _ ≤ (P.s : ℝ) * Real.log n ^ 2 := mul_le_mul_of_nonneg_left hlog1 (Nat.cast_nonneg _)
      have h2 : P.CN * ((X.S0.card : ℝ) * Real.log n + t) ≤
          P.CN * (((P.s : ℝ) + 1) * Real.log n ^ 2) :=
        mul_le_mul_of_nonneg_left (by linarith) hCN.le
      linarith
  -- (E2′)
  have hdd : ((n : ℝ) - 1) * P.eps1 n t + 3 * (((P.s : ℝ) + 1) * P.CN * Real.log n ^ 2) ≤
      ((n : ℝ) - 1) / 2 := by
    have h1 := mul_le_mul_of_nonneg_right hI.d1 hN.le
    have h2 : 3 * ((P.s : ℝ) + 1) * P.CN * (Real.log n) ^ 2 / ((n : ℝ) - 1) * ((n : ℝ) - 1) =
        3 * ((P.s : ℝ) + 1) * P.CN * (Real.log n) ^ 2 := div_mul_cancel₀ _ hN.ne'
    have h3 := mul_le_mul_of_nonneg_left (P.eps1_le_eps1Star ht2) hN.le
    linarith
  have hE := hdes.E
  have hsy := I.sy2_eq ω
  have hcr0 := I.N3 ω ∅
  rw [Finset.empty_union, I.Lk_empty] at hcr0
  obtain ⟨m, hm⟩ : ∃ m, m = Real.sqrt (X.mu2 ω) := ⟨_, rfl⟩
  obtain ⟨r0, hr0⟩ : ∃ r0, r0 = Real.sqrt (X.Pe ω X.S0) := ⟨_, rfl⟩
  rw [← hm, ← hr0] at hcr0
  have hm2 : m ^ 2 = X.mu2 ω := by rw [hm]; exact Real.sq_sqrt (I.mu2_nn ω)
  have hr02 : r0 ^ 2 = X.Pe ω X.S0 := by rw [hr0]; exact Real.sq_sqrt (I.Pe_nn ω _)
  have he2lo : ((n : ℝ) - 1) - ((n : ℝ) - 1) * P.eps1 n t ≤ X.e2 ω := by
    have := (abs_le.mp hE1a).1
    linarith
  have he2hi : X.e2 ω ≤ ((n : ℝ) - 1) + ((n : ℝ) - 1) * P.eps1 n t := by
    have := (abs_le.mp hE1a).2
    linarith
  have hcrl := abs_le.mp hcr0
  have hE2a : 1 / 2 ≤ X.sy2 ω := by
    have h1 : ((n : ℝ) - 1) * (1 / 2) ≤ ((n : ℝ) - 1) * X.sy2 ω := by
      rw [hsy]
      linarith [sq_nonneg (m - r0), hcrl.1]
    exact le_of_mul_le_mul_left h1 hN
  have hE2b : X.sy2 ω ≤ 2 * (P.ME + 1) := by
    have hME := P.ME_pos
    have h1 : ((n : ℝ) - 1) * X.sy2 ω ≤ ((n : ℝ) - 1) * (2 * (P.ME + 1)) := by
      rw [hsy]
      have h2 : 2 * (r0 * m) ≤ m ^ 2 / 3 + 3 * r0 ^ 2 := by linarith [sq_nonneg (m - 3 * r0)]
      have h3 : (4 / 3) * (n * P.ME) ≤ 2 * P.ME * ((n : ℝ) - 1) := by
        linarith [mul_nonneg hME.le (show (0 : ℝ) ≤ 2 / 3 * n - 2 by linarith)]
      linarith [hcrl.2]
    exact le_of_mul_le_mul_left h1 hN
  have hbe : X.b ω = 0.01 * X.sy2 ω := rfl
  have hE2c : 0 < X.b ω ∧ 2 * X.b ω ≤ P.bbar := by
    rw [hbe, P.bbar_eq]
    constructor <;> linarith
  -- (E3′)
  have hE3a : ∀ S : Finset (Fin X.p), X.S0 ⊆ S → S.card ≤ P.q n →
      ((n : ℝ) - 1) * (1 - P.eps2 n t) ≤ X.Q ω S := by
    intro S hS hSq
    have hQ := I.Qsup ω S hS
    have hqt : 0 ≤ P.CN * ((P.q n : ℝ) * Real.log n + t) :=
      mul_nonneg hCN.le (add_nonneg (mul_nonneg (Nat.cast_nonneg _) hl0) ht0)
    have hPe : X.Pe ω S ≤ P.CN * ((P.q n : ℝ) * Real.log n + t) := by
      rcases Nat.eq_zero_or_pos S.card with h0 | h0
      · rw [Finset.card_eq_zero.mp h0, I.Pe_empty]; exact hqt
      · refine (hN2 S h0 hSq).trans (mul_le_mul_of_nonneg_left ?_ hCN.le)
        have hSq' : (S.card : ℝ) ≤ P.q n := by exact_mod_cast hSq
        have hSL := mul_le_mul_of_nonneg_right hSq' hl0
        linarith
    have he : ((n : ℝ) - 1) - 29 * P.K ^ 2 * r ≤ X.e2 ω := by
      have hlo := (abs_le.mp hE1a).1
      linarith
    unfold P1Par.eps2
    have h15 : P.CN * ((P.q n : ℝ) * Real.log n + t) ≤
        ((n : ℝ) - 1) * (1.5 * P.CN * ((P.q n : ℝ) * Real.log n + t) / n) := by
      rw [mul_div_assoc', le_div_iff₀ hn0]
      linarith [mul_nonneg hqt (show (0 : ℝ) ≤ 0.5 * n - 1.5 by linarith)]
    linarith
  have hE3b : P.eps2 n t ≤ 1 / 2 := (P.eps2_le_eps2Star ht2).trans hI.d2
  have hE3c : ∀ S : Finset (Fin X.p), X.S0 ⊆ S → S.card ≤ P.q n →
      X.nu / (2 * X.b ω + X.Q ω S) ≤ (1 + P.eps3Star n) / 2 := by
    intro S hS hSq
    have hQ := hE3a S hS hSq
    have hQ' : ((n : ℝ) - 1) * (1 - P.eps2Star n) ≤ X.Q ω S := by
      have := mul_le_mul_of_nonneg_left (sub_le_sub_left (P.eps2_le_eps2Star ht2) 1) hN.le
      linarith
    rw [X.nu_eq]
    exact hI.nu_div_le_half_one_add_eps3Star hE2c.1.le hQ'
  -- (E5′)
  have hE5 : ∀ J : Finset (Fin X.p), Disjoint J X.S0 → 1 ≤ J.card → J.card ≤ X.mbar →
      X.WJ ω J ≤ 8 * P.vk * X.xd (X.s0 + J.card) t ∧ X.chi2 ω J ≤ X.WJ ω J + P.hn n := by
    intro J hJd hJ1 hJm
    have hJq : (X.S0 ∪ J).card ≤ P.q n := by
      rw [Finset.union_comm]; exact X.card_union_le_q hI hJm
    have hcard : (X.S0 ∪ J).card = X.s0 + J.card := Finset.card_union_of_disjoint hJd.symm
    have hc1 : 1 ≤ (X.S0 ∪ J).card := le_trans hJ1 (Finset.card_le_card Finset.subset_union_right)
    have hWJT := I.WJ_le_WT ω J hJd
    refine ⟨?_, ?_⟩
    · have h := hWJT.trans (hST (X.S0 ∪ J) hc1 hJq)
      rw [hcard] at h
      exact h
    · have hw : Real.sqrt (X.WJ ω J) ≤ P.CR * Real.log n :=
        P1D.sqrt_le_of_le_sq hCRl (by rw [mul_pow]; exact hWJT.trans (hW _ hc1 hJq))
      have hS0W : Real.sqrt (X.WT ω X.S0) ≤ P.CR * Real.log n := by
        rcases Nat.eq_zero_or_pos X.S0.card with h0 | h0
        · rw [Finset.card_eq_zero.mp h0, I.WT_empty, Real.sqrt_zero]; exact hCRl
        · exact P1D.sqrt_le_of_le_sq hCRl
            (by rw [mul_pow]; exact hW X.S0 h0 (le_trans hS0c hI.a_sq))
      have hext : 3 * P.dn n * Real.sqrt (X.WT ω X.S0) + 2 * P.dn n * Real.sqrt n * |X.eb ω| ≤
          P.Del n := by
        rw [P.Del_eq]
        have h1 := mul_le_mul_of_nonneg_left hS0W (by linarith : (0 : ℝ) ≤ 3 * P.dn n)
        have h2 := mul_le_mul_of_nonneg_left hebK (by linarith : (0 : ℝ) ≤ 2 * P.dn n)
        linarith
      have ha0 : 0 ≤ 3 * P.dn n * Real.sqrt (X.WT ω X.S0) + 2 * P.dn n * Real.sqrt n * |X.eb ω| :=
        add_nonneg (mul_nonneg (by linarith) (Real.sqrt_nonneg _))
          (mul_nonneg (mul_nonneg (by linarith) (Real.sqrt_nonneg _)) (abs_nonneg _))
      have key := hI.sq_add_le_add_hn (Real.sqrt_nonneg _) hw ha0 hext
      have hPR := hdes.PRJ J hJd hJ1 hJq
      calc X.chi2 ω J ≤ (1 + 5 * P.dn n) * (Real.sqrt (X.WJ ω J) +
            3 * P.dn n * Real.sqrt (X.WT ω X.S0) + 2 * P.dn n * Real.sqrt n * |X.eb ω|) ^ 2 := hPR
        _ = (1 + 5 * P.dn n) * (Real.sqrt (X.WJ ω J) + (3 * P.dn n * Real.sqrt (X.WT ω X.S0) +
            2 * P.dn n * Real.sqrt n * |X.eb ω|)) ^ 2 := by rw [add_assoc]
        _ ≤ Real.sqrt (X.WJ ω J) ^ 2 + P.hn n := key
        _ = X.WJ ω J + P.hn n := by rw [Real.sq_sqrt (I.WJ_nn ω J)]
  exact { E0_E3 := hE3, E0_des := hdes, E0_S0 := hS0, E0_W := hW, E1a := hE1a, E1b := hE1b,
          E1c := hE1c, N2a := hN2a, N2b := hN2b, N3 := I.N3 ω, E2a := hE2a, E2b := hE2b,
          E2c := hE2c, E3a := hE3a, E3b := hE3b, E3c := hE3c, E5 := hE5 }

/-! ### (E4′) -/

/-- Consequences of (2.1): `16 log n ≤ t`, `s log n ≤ t`, `1 ≤ t`. -/
private lemma t_facts (hI : CondI P n) {t : ℝ} (ht0 : P.M0s * Real.log n ≤ t) :
    16 * Real.log n ≤ t ∧ (P.s : ℝ) * Real.log n ≤ t ∧ 1 ≤ t := by
  have hl := hI.log_ge_8
  have hM := P.M0s_ge
  have hA := P.A_pos
  have h1 : 16 * Real.log n ≤ t := le_trans (mul_le_mul_of_nonneg_right hM.1 (by linarith)) ht0
  have h2 : (P.s : ℝ) * Real.log n ≤ t := by
    have hs : (P.s : ℝ) ≤ (P.A + 1) * P.s := by
      have := mul_nonneg hA.le (Nat.cast_nonneg (α := ℝ) P.s)
      linarith
    exact le_trans (mul_le_mul_of_nonneg_right (hs.trans hM.2.1) (by linarith)) ht0
  exact ⟨h1, h2, by linarith⟩

/-- `|S| log n ≤ C_d t` for `|S| ≤ d_t = s₀ + j₁` (§2.2). -/
private lemma card_log_le (hI : CondI P n) {t : ℝ} (ht0 : P.M0s * Real.log n ≤ t)
    {S : Finset (Fin X.p)} (hS : S.card ≤ X.s0 + P.j1 n t) : (S.card : ℝ) * Real.log n ≤ P.Cd * t := by
  obtain ⟨h16, hst, ht1⟩ := t_facts hI ht0
  have hl := hI.log_ge_8
  have hlpos : (0 : ℝ) < Real.log n := by linarith
  have hj : (P.j1 n t : ℝ) < P.Cj * t / Real.log n + 1 :=
    Nat.ceil_lt_add_one (div_nonneg (mul_nonneg P.Cj_pos.le (by linarith)) hlpos.le)
  have hs0 : (X.s0 : ℝ) ≤ P.s := by exact_mod_cast X.hS0
  have hS' : (S.card : ℝ) ≤ X.s0 + P.j1 n t := by exact_mod_cast hS
  have hjl : (P.j1 n t : ℝ) * Real.log n ≤ P.Cj * t + Real.log n := by
    have h := mul_le_mul_of_nonneg_right hj.le hlpos.le
    have e : P.Cj * t / Real.log n * Real.log n = P.Cj * t := div_mul_cancel₀ _ hlpos.ne'
    linarith
  rw [P.Cd_eq]
  have h1 := mul_le_mul_of_nonneg_right hS' hlpos.le
  have h2 := mul_le_mul_of_nonneg_right hs0 hlpos.le
  linarith

/-- **(E4′)** for `t` in (2.1). -/
theorem lem2_2_E4 (hI : CondI P n) (I : P1CoreInputs P n X) {t : ℝ}
    (ht0 : P.M0s * Real.log n ≤ t) (ht2 : t ≤ Real.log n ^ 2) {ω : Ω} (hω : X.good t ω) :
    X.Lem22E4 t ω := by
  obtain ⟨h16, hst, ht1⟩ := t_facts hI ht0
  have T1 := X.lem2_2 hI I ht1 ht2 hω
  have hl := hI.log_ge_8
  have hl0 : 0 ≤ Real.log n := by linarith
  have ht0' : (0 : ℝ) ≤ t := by linarith
  have hCN := P.CN_pos
  have hs0 : (X.s0 : ℝ) ≤ P.s := by exact_mod_cast X.hS0
  have hs0l : (X.s0 : ℝ) * Real.log n ≤ t := le_trans (mul_le_mul_of_nonneg_right hs0 hl0) hst
  have hmq : X.mbar ≤ P.q n := le_trans (Nat.le_add_right _ _) (P.card_le_q hI X.hmbar2 X.hS0)
  have hN2' : ∀ T : Finset (Fin X.p), T.card ≤ P.q n →
      X.Pe ω T ≤ P.CN * ((T.card : ℝ) * Real.log n + t) := by
    intro T hT
    rcases Nat.eq_zero_or_pos T.card with h0 | h0
    · rw [Finset.card_eq_zero.mp h0, I.Pe_empty]
      simp only [Finset.card_empty, Nat.cast_zero, zero_mul, zero_add]
      exact mul_nonneg hCN.le ht0'
    · exact T1.N2 T h0 hT
  have hcm : ∀ S ∈ X.Omw, S.card ≤ X.mbar := fun S hS =>
    le_trans (X.mem_Omw.mp hS) (min_le_left _ _)
  refine ⟨?_, ?_⟩
  · intro S hS hSd
    have hc := card_log_le X hI ht0 hSd
    have h := hN2' S (le_trans (hcm S hS) hmq)
    have h' := mul_le_mul_of_nonneg_left hc hCN.le
    rw [P.CP_eq]
    linarith
  · intro S hS hSd
    have hc := card_log_le X hI ht0 hSd
    have hU := X.card_union_le_q hI (hcm S hS)
    have h := hN2' (S ∪ X.S0) hU
    have hcu0 : (S ∪ X.S0).card ≤ S.card + X.s0 := Finset.card_union_le S X.S0
    have hcu : ((S ∪ X.S0).card : ℝ) ≤ S.card + X.s0 := by exact_mod_cast hcu0
    have hPe : X.Pe ω (S ∪ X.S0) ≤ 2 * P.Cx * t := by
      have e : 2 * P.Cx * t = P.CN * P.Cd * t + 2 * P.CN * t := by rw [P.Cx_eq]; ring
      rw [e]
      have hcu' := mul_le_mul_of_nonneg_right hcu hl0
      have h4 : ((S ∪ X.S0).card : ℝ) * Real.log n ≤ P.Cd * t + t := by linarith
      have h5 := mul_le_mul_of_nonneg_left h4 hCN.le
      linarith
    calc |X.cr ω S| ≤ Real.sqrt (X.Pe ω (S ∪ X.S0)) * Real.sqrt (X.Lk ω S) := T1.N3 S
      _ ≤ Real.sqrt (2 * P.Cx * t) * Real.sqrt (X.Lk ω S) :=
          mul_le_mul_of_nonneg_right (Real.sqrt_le_sqrt hPe) (Real.sqrt_nonneg _)
      _ = Real.sqrt (2 * P.Cx * t * X.Lk ω S) :=
          (Real.sqrt_mul (mul_nonneg (mul_nonneg zero_le_two P.Cx_pos.le) ht0') _).symm

/-! ### `Υ_k`: nonnegativity and measurability -/

private lemma aSup_nonneg (I : P1CoreInputs P n X) (j : ℕ) : 0 ≤ X.aSup j := by
  have h1 := I.w_pos (X.s0 + j)
  have h2 := I.w_pos X.s0
  have hc : 0 < P.cD * ((n : ℝ) + 1) := mul_pos P.cD_pos (by positivity)
  exact mul_nonneg (div_pos h1 h2).le (Real.rpow_pos_of_pos hc _).le

private lemma upsTerm_nonneg (I : P1CoreInputs P n X) (J : Finset (Fin X.p)) (ω : Ω) :
    0 ≤ X.aSup J.card *
      (if X.WJ ω J ≤ P.CW * J.card * Real.log n then Real.exp (X.WJ ω J / 2) else 0) := by
  refine mul_nonneg (aSup_nonneg X I _) ?_
  split_ifs
  · exact (Real.exp_pos _).le
  · exact le_refl 0

lemma UpsK_nonneg (I : P1CoreInputs P n X) (k : ℕ) (ω : Ω) : 0 ≤ X.UpsK k ω := by
  unfold UpsK
  exact mul_nonneg (by positivity) (Finset.sum_nonneg fun J _ => upsTerm_nonneg X I J ω)

lemma UpsK_measurable (I : P1CoreInputs P n X) (k : ℕ) : Measurable (X.UpsK k) := by
  have h : ∀ J ∈ X.Jbig k, Measurable fun ω => X.aSup J.card *
      (if X.WJ ω J ≤ P.CW * J.card * Real.log n then Real.exp (X.WJ ω J / 2) else 0) := fun J _ =>
    measurable_const.mul (Measurable.ite (measurableSet_le (I.WJmeas J) measurable_const)
      ((I.WJmeas J).div_const _).exp measurable_const)
  show Measurable fun ω => 2 * Real.exp P.rhow * ∑ J ∈ X.Jbig k, X.aSup J.card *
    (if X.WJ ω J ≤ P.CW * J.card * Real.log n then Real.exp (X.WJ ω J / 2) else 0)
  exact measurable_const.mul (Finset.measurable_sum _ h)

/-! ### Lemma Sup -/

/-- The summand of `Υ_k^{1/ϰ}` after the power: `a_j^{1/ϰ} e^{‖𝖶_J‖²/(2ϰ)} 1{‖𝖶_J‖² ≤ C_W j log n}`. -/
private def supInt (J : Finset (Fin X.p)) (ω : Ω) : ℝ :=
  X.aSup J.card ^ (1 / P.vk) *
    (if X.WJ ω J ≤ P.CW * J.card * Real.log n then Real.exp (X.WJ ω J / (2 * P.vk)) else 0)

/-- The per-size bound `2e^{ρ_w} a_j^{1/ϰ} · 4 (4eC_W log n)^{j/2}` of one block of Lemma Sup(b). -/
private def supB (j : ℕ) : ℝ :=
  2 * Real.exp P.rhow * (X.aSup j ^ (1 / P.vk) *
    (2 * 2 * (4 * Real.exp 1 * P.CW * Real.log n) ^ ((j : ℝ) / 2)))

private lemma supInt_nonneg (I : P1CoreInputs P n X) (J : Finset (Fin X.p)) (ω : Ω) :
    0 ≤ supInt X J ω := by
  unfold supInt
  refine mul_nonneg (Real.rpow_nonneg (aSup_nonneg X I _) _) ?_
  split_ifs
  · exact (Real.exp_pos _).le
  · exact le_refl 0

private lemma supInt_measurable (I : P1CoreInputs P n X) (J : Finset (Fin X.p)) :
    Measurable (supInt X J) := by
  show Measurable fun ω => X.aSup J.card ^ (1 / P.vk) *
    (if X.WJ ω J ≤ P.CW * J.card * Real.log n then Real.exp (X.WJ ω J / (2 * P.vk)) else 0)
  exact measurable_const.mul (Measurable.ite (measurableSet_le (I.WJmeas J) measurable_const)
    ((I.WJmeas J).div_const _).exp measurable_const)

private lemma supB_nonneg (hI : CondI P n) (I : P1CoreInputs P n X) (j : ℕ) : 0 ≤ supB X j := by
  unfold supB
  have hl0 : 0 ≤ Real.log n := by linarith [hI.log_ge_8]
  have hZ0 : 0 ≤ 4 * Real.exp 1 * P.CW * Real.log n := mul_nonneg (mul_pos (mul_pos (by norm_num) (Real.exp_pos 1)) P.CW_pos).le hl0
  exact mul_nonneg (by positivity) (mul_nonneg (Real.rpow_nonneg (aSup_nonneg X I j) _)
    (mul_nonneg (by norm_num) (Real.rpow_nonneg hZ0 _)))

private lemma upsTerm_rpow (I : P1CoreInputs P n X) (J : Finset (Fin X.p)) (ω : Ω) :
    (X.aSup J.card * (if X.WJ ω J ≤ P.CW * J.card * Real.log n then Real.exp (X.WJ ω J / 2) else 0)) ^
      (1 / P.vk) = supInt X J ω := by
  have hα0 : 0 < 1 / P.vk := div_pos one_pos P.vk_pos
  have ha0 := aSup_nonneg X I J.card
  unfold supInt
  split_ifs with h
  · rw [Real.mul_rpow ha0 (Real.exp_pos _).le, ← Real.exp_mul,
      show X.WJ ω J / 2 * (1 / P.vk) = X.WJ ω J / (2 * P.vk) by ring]
  · rw [mul_zero, Real.zero_rpow hα0.ne', mul_zero]

/-- Pointwise: `Υ_k^{1/ϰ} ≤ ∑_J 2e^{ρ_w} a_j^{1/ϰ} e^{‖𝖶_J‖²/(2ϰ)} 1{…}` (`(∑ a_i)^{1/ϰ} ≤ ∑ a_i^{1/ϰ}` and
`(2e^{ρ_w})^{1/ϰ} ≤ 2e^{ρ_w}`). -/
private lemma UpsK_rpow_le (I : P1CoreInputs P n X) (k : ℕ) (ω : Ω) :
    X.UpsK k ω ^ (1 / P.vk) ≤ ∑ J ∈ X.Jbig k, 2 * Real.exp P.rhow * supInt X J ω := by
  have hvk0 := P.vk_pos
  have hα0 : 0 < 1 / P.vk := div_pos one_pos hvk0
  have hα1 : 1 / P.vk ≤ 1 := by rw [div_le_one hvk0]; exact P.hvk1
  have h2e : (0 : ℝ) ≤ 2 * Real.exp P.rhow := by positivity
  have hE1 : (1 : ℝ) ≤ 2 * Real.exp P.rhow := by
    have := Real.one_le_exp P.rhow_pos.le
    linarith
  have hE : (2 * Real.exp P.rhow) ^ (1 / P.vk) ≤ 2 * Real.exp P.rhow :=
    (Real.rpow_le_rpow_of_exponent_le hE1 hα1).trans_eq (Real.rpow_one _)
  have hf0 : ∀ J ∈ X.Jbig k, 0 ≤ 2 * Real.exp P.rhow * (X.aSup J.card *
      (if X.WJ ω J ≤ P.CW * J.card * Real.log n then Real.exp (X.WJ ω J / 2) else 0)) :=
    fun J _ => mul_nonneg h2e (upsTerm_nonneg X I J ω)
  unfold UpsK
  rw [Finset.mul_sum]
  refine (rpow_sum_le _ _ hf0 hα0 hα1).trans (Finset.sum_le_sum fun J _ => ?_)
  rw [Real.mul_rpow h2e (upsTerm_nonneg X I J ω), upsTerm_rpow X I J ω]
  exact mul_le_mul_of_nonneg_right hE (supInt_nonneg X I J ω)

/-- One block of Lemma Sup(b): `SCcritJ` at `R² = C_W j log n`. -/
private lemma lint_J_le (hI : CondI P n) (I : P1CoreInputs P n X) {J : Finset (Fin X.p)}
    (hJd : Disjoint J X.S0) (hJ1 : 1 ≤ J.card) (hJm : J.card ≤ X.mbar) :
    ∫⁻ ω, ENNReal.ofReal (2 * Real.exp P.rhow * supInt X J ω) ∂X.μ ≤ ENNReal.ofReal (supB X J.card) := by
  have hl := hI.log_ge_8
  have hl0 : 0 ≤ Real.log n := by linarith
  have hn0 : (0 : ℝ) < n := by have := hI.n_ge_256; linarith
  have hsn : 0 < Real.sqrt n := Real.sqrt_pos.mpr hn0
  have hj0 : (0 : ℝ) < J.card := by exact_mod_cast (show 0 < J.card by omega)
  have hCW := P.CW_pos
  have hb := P.bS_pos
  have hCR := P.CR_pos
  have hCRl : 0 ≤ P.CR * Real.log n := mul_nonneg hCR.le hl0
  have hX0 : 0 ≤ P.CW * (J.card : ℝ) * Real.log n := mul_nonneg (mul_nonneg hCW.le hj0.le) hl0
  obtain ⟨R, hRdef⟩ : ∃ R, R = Real.sqrt (P.CW * (J.card : ℝ) * Real.log n) := ⟨_, rfl⟩
  have hR0 : 0 ≤ R := by rw [hRdef]; exact Real.sqrt_nonneg _
  have hR2 : R ^ 2 = P.CW * (J.card : ℝ) * Real.log n := by rw [hRdef]; exact Real.sq_sqrt hX0
  have hR2le : P.CW * (J.card : ℝ) * Real.log n ≤ (P.CR * Real.log n) ^ 2 := by
    have hjm : (J.card : ℝ) ≤ P.cw * Real.log n := le_trans (by exact_mod_cast hJm) X.hmbar2
    have hs1 : (0 : ℝ) ≤ ((P.s : ℝ) + 1) * Real.log n := mul_nonneg (by positivity) hl0
    have hj' : (J.card : ℝ) ≤ (P.cw + P.s + 1) * Real.log n := by linarith
    have h1 : P.CW * (J.card : ℝ) * Real.log n ≤ P.CW * ((P.cw + P.s + 1) * Real.log n) * Real.log n :=
      mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hj' hCW.le) hl0
    rw [mul_pow, P.CR_sq]
    linarith
  have hRle : R ≤ P.CR * Real.log n := by rw [hRdef]; exact P1D.sqrt_le_of_le_sq hCRl hR2le
  have h4 : 4 * (J.card : ℝ) ≤ R ^ 2 := by
    rw [hR2]
    have h288 : (36 : ℝ) * 8 ≤ P.CW * Real.log n := mul_le_mul P.CW_ge hl (by norm_num) hCW.le
    have := mul_le_mul_of_nonneg_right (show (4 : ℝ) ≤ P.CW * Real.log n by linarith) hj0.le
    linarith
  have h16 : 16 * P.bS * R ≤ Real.sqrt n := by
    have := mul_le_mul_of_nonneg_left hRle (by linarith : (0 : ℝ) ≤ 16 * P.bS)
    linarith [hI.radius_16b]
  have hexp : 24 * P.bS ^ 3 * R ^ 3 / Real.sqrt n ≤ Real.log 2 := by
    have hc := hI.c_rho
    rw [P.rho_eq] at hc
    refine le_trans (div_le_div_of_nonneg_right ?_ hsn.le) hc
    have h3 : R ^ 3 ≤ (P.CR * Real.log n) ^ 3 := pow_le_pow_left₀ hR0 hRle 3
    rw [mul_pow] at h3
    have hb3 : 0 ≤ 24 * P.bS ^ 3 := mul_nonneg (by norm_num) (pow_nonneg hb.le 3)
    have := mul_le_mul_of_nonneg_left h3 hb3
    linarith
  have hexp2 : Real.exp (24 * P.bS ^ 3 * R ^ 3 / Real.sqrt n) ≤ 2 := by
    calc Real.exp (24 * P.bS ^ 3 * R ^ 3 / Real.sqrt n) ≤ Real.exp (Real.log 2) :=
          Real.exp_le_exp.mpr hexp
      _ = 2 := Real.exp_log two_pos
  have hratio : 4 * Real.exp 1 * R ^ 2 / (J.card : ℝ) = 4 * Real.exp 1 * P.CW * Real.log n := by
    rw [hR2, div_eq_iff hj0.ne']; ring
  have hSC := I.SCcritJ J hJd hJ1 hJm R hR0 h4 h16
  have ha0 := aSup_nonneg X I J.card
  have hc0 : 0 ≤ 2 * Real.exp P.rhow * X.aSup J.card ^ (1 / P.vk) :=
    mul_nonneg (by positivity) (Real.rpow_nonneg ha0 _)
  have hZ0 : 0 ≤ 4 * Real.exp 1 * P.CW * Real.log n := mul_nonneg (mul_pos (mul_pos (by norm_num) (Real.exp_pos 1)) hCW).le hl0
  have hfun : ∀ ω, ENNReal.ofReal (2 * Real.exp P.rhow * supInt X J ω) =
      ENNReal.ofReal (2 * Real.exp P.rhow * X.aSup J.card ^ (1 / P.vk)) *
        (if X.WJ ω J ≤ R ^ 2 then ENNReal.ofReal (Real.exp (X.WJ ω J / (2 * P.vk))) else 0) := by
    intro ω
    unfold supInt
    rw [hR2]
    split_ifs with h
    · rw [← mul_assoc, ENNReal.ofReal_mul hc0]
    · simp
  calc ∫⁻ ω, ENNReal.ofReal (2 * Real.exp P.rhow * supInt X J ω) ∂X.μ
      = ∫⁻ ω, ENNReal.ofReal (2 * Real.exp P.rhow * X.aSup J.card ^ (1 / P.vk)) *
          (if X.WJ ω J ≤ R ^ 2 then ENNReal.ofReal (Real.exp (X.WJ ω J / (2 * P.vk))) else 0) ∂X.μ :=
        lintegral_congr hfun
    _ = ENNReal.ofReal (2 * Real.exp P.rhow * X.aSup J.card ^ (1 / P.vk)) *
          ∫⁻ ω, (if X.WJ ω J ≤ R ^ 2 then ENNReal.ofReal (Real.exp (X.WJ ω J / (2 * P.vk))) else 0)
            ∂X.μ :=
        lintegral_const_mul' _ _ ENNReal.ofReal_ne_top
    _ ≤ ENNReal.ofReal (2 * Real.exp P.rhow * X.aSup J.card ^ (1 / P.vk)) *
          ENNReal.ofReal (2 * 2 * (4 * Real.exp 1 * P.CW * Real.log n) ^ ((J.card : ℝ) / 2)) := by
        gcongr
        refine hSC.trans (ENNReal.ofReal_le_ofReal ?_)
        rw [hratio]
        exact mul_le_mul_of_nonneg_right (by linarith) (Real.rpow_nonneg hZ0 _)
    _ = ENNReal.ofReal (supB X J.card) := by
        rw [← ENNReal.ofReal_mul hc0]
        unfold supB
        congr 1
        ring

/-- The (D3) count per size: `(p-s₀ choose j) · supB_j ≤ 16 e^{ρ_w} (j+1)^{s₀} 𝔮_n^j`. -/
private lemma choose_mul_supB_le (hI : CondI P n) (I : P1CoreInputs P n X) {j : ℕ} (hj1 : 1 ≤ j)
    (hjp : X.s0 + j ≤ X.p) :
    ((X.p - X.s0).choose j : ℝ) * supB X j ≤
      16 * Real.exp P.rhow * (((j : ℝ) + 1) ^ X.s0 * P.qSup X.p n ^ j) := by
  have hjM : j ≤ X.p - X.s0 := by omega
  have hC1 : (1 : ℝ) ≤ ((X.p - X.s0).choose j : ℝ) := by exact_mod_cast Nat.choose_pos hjM
  have hCP : ((X.p - X.s0).choose j : ℝ) ≤ (X.p : ℝ) ^ j := by
    have : (X.p - X.s0).choose j ≤ X.p ^ j :=
      le_trans (Nat.choose_le_pow (X.p - X.s0) j) (Nat.pow_le_pow_left (Nat.sub_le _ _) j)
    exact_mod_cast this
  have hr : 0 < X.w (X.s0 + j) / X.w X.s0 := div_pos (I.w_pos _) (I.w_pos _)
  have hc : 0 < P.cD * ((n : ℝ) + 1) := mul_pos P.cD_pos (by positivity)
  have hl0 : 0 ≤ Real.log n := by linarith [hI.log_ge_8]
  have hZ : 0 ≤ 4 * Real.exp 1 * P.CW * Real.log n :=
    mul_nonneg (mul_pos (mul_pos (by norm_num) (Real.exp_pos 1)) P.CW_pos).le hl0
  have hD3 := I.D3b j hj1 hjp
  have hst := sup_term_le hC1 hr (Nat.cast_nonneg X.p) hCP hc hZ P.hvk1 hD3
  have h2e : (0 : ℝ) ≤ 2 * Real.exp P.rhow := by positivity
  have hmul := mul_le_mul_of_nonneg_left hst h2e
  calc ((X.p - X.s0).choose j : ℝ) * supB X j
      = 2 * Real.exp P.rhow * (((X.p - X.s0).choose j : ℝ) *
          ((X.w (X.s0 + j) / X.w X.s0 * (P.cD * ((n : ℝ) + 1)) ^ (-(j : ℝ) / 2)) ^ (1 / P.vk) *
            (2 * 2 * (4 * Real.exp 1 * P.CW * Real.log n) ^ ((j : ℝ) / 2)))) := by
        unfold supB aSup; ring
    _ ≤ _ := hmul
    _ = 16 * Real.exp P.rhow * (((j : ℝ) + 1) ^ X.s0 * P.qSup X.p n ^ j) := by
        unfold P1Par.qSup; ring

/-- **Lemma Sup(a)**: on `ℰ_t` with `t ≤ (k+1) log n`, `∑_{J ∈ Jbig k} BF_J ≤ Υ_k` ((2.2) for each `J`). -/
theorem lemSup_a (hI : CondI P n) (I : P1CoreInputs P n X) (k : ℕ) {t : ℝ} (ht1 : 1 ≤ t)
    (ht2 : t ≤ Real.log n ^ 2) (hk : t ≤ ((k : ℝ) + 1) * Real.log n) {ω : Ω} (hω : X.good t ω) :
    ∑ J ∈ X.Jbig k, X.BF ω J ≤ X.UpsK k ω := by
  have T := X.lem2_2 hI I ht1 ht2 hω
  have hb : 0 < X.b ω := T.E2c.1
  have hn0 : (0 : ℝ) < n := by have := hI.n_ge_256; linarith
  have hl := hI.log_ge_8
  have hl0 : 0 ≤ Real.log n := by linarith
  have hc : 0 < P.cD * ((n : ℝ) + 1) := mul_pos P.cD_pos (by positivity)
  have he0 := hI.eps3Star_nonneg
  have he1 : 0 ≤ (1 + P.eps3Star n) / 2 := by linarith
  have hρ0 := P.rhow_pos
  have hs0s : X.s0 ≤ P.s := X.hS0
  have h8vk : 8 * P.vk ≤ 12 := by linarith [P.vk_lt]
  have hnu0 : 0 ≤ X.nu := by rw [X.nu_eq]; positivity
  unfold UpsK
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun J hJ => ?_
  obtain ⟨hJd, hJk, hJm⟩ := X.mem_Jbig.mp hJ
  have hJ1 : 1 ≤ J.card := by omega
  have hJq : (X.S0 ∪ J).card ≤ P.q n := by
    rw [Finset.union_comm]; exact X.card_union_le_q hI hJm
  have hc1 : 1 ≤ (X.S0 ∪ J).card := le_trans hJ1 (Finset.card_le_card Finset.subset_union_right)
  have hE5 := T.E5 J hJd hJ1 hJm
  -- the indicator equals one: `‖𝖶_J‖² ≤ 12{(s₀+j)(A+1) log n + t} ≤ C_W j log n`
  have hind : X.WJ ω J ≤ P.CW * J.card * Real.log n := by
    have hW1 := hE5.1
    have hx0 : 0 ≤ X.xd (X.s0 + J.card) t := (xd_pos X _ (by linarith)).le
    have h12 : 8 * P.vk * X.xd (X.s0 + J.card) t ≤ 12 * X.xd (X.s0 + J.card) t :=
      mul_le_mul_of_nonneg_right h8vk hx0
    have hxe : X.xd (X.s0 + J.card) t =
        ((X.s0 + J.card : ℕ) : ℝ) * (Real.log (5 * (X.p : ℝ)) + 1) + t := rfl
    have hL := log5p_le X hI
    have hL0 := log5p_nonneg X
    have hkc : (k : ℝ) + 1 ≤ J.card := by exact_mod_cast (show k + 1 ≤ J.card by omega)
    have ht' : t ≤ (J.card : ℝ) * Real.log n := hk.trans (mul_le_mul_of_nonneg_right hkc hl0)
    have hJ1' : (1 : ℝ) ≤ J.card := by exact_mod_cast hJ1
    have hs0j : ((X.s0 + J.card : ℕ) : ℝ) ≤ ((P.s : ℝ) + 1) * J.card := by
      have hs0r : (X.s0 : ℝ) ≤ P.s := by exact_mod_cast hs0s
      have := mul_le_mul_of_nonneg_left hJ1' (Nat.cast_nonneg (α := ℝ) P.s)
      push_cast
      linarith
    have hmul : ((X.s0 + J.card : ℕ) : ℝ) * (Real.log (5 * (X.p : ℝ)) + 1) ≤
        ((P.s : ℝ) + 1) * J.card * ((P.A + 1) * Real.log n) :=
      mul_le_mul hs0j hL (by linarith) (by positivity)
    rw [P.CW_eq]
    linarith
  rw [if_pos hind]
  -- (2.2) in logarithmic form
  have hBFpos := X.BF_pos I hb J
  have hw0 := I.w_pos X.s0
  have hw1 := I.w_pos (X.s0 + J.card)
  have hwr0 : 0 < X.w (X.s0 + J.card) / X.w X.s0 := div_pos hw1 hw0
  have ha : 0 < X.aSup J.card := by
    show 0 < X.w (X.s0 + J.card) / X.w X.s0 * (P.cD * ((n : ℝ) + 1)) ^ (-(J.card : ℝ) / 2)
    exact mul_pos hwr0 (Real.rpow_pos_of_pos hc _)
  have hlogA : Real.log (X.aSup J.card) = Real.log (X.w (X.s0 + J.card) / X.w X.s0) +
      (-(J.card : ℝ) / 2) * Real.log (P.cD * ((n : ℝ) + 1)) := by
    show Real.log (X.w (X.s0 + J.card) / X.w X.s0 * (P.cD * ((n : ℝ) + 1)) ^ (-(J.card : ℝ) / 2)) = _
    rw [Real.log_mul hwr0.ne' (Real.rpow_pos_of_pos hc _).ne', Real.log_rpow hc]
  have hwr : Real.log (X.w (X.s0 + J.card) / X.w X.s0) =
      Real.log (X.w (X.s0 + J.card)) - Real.log (X.w X.s0) := Real.log_div hw1.ne' hw0.ne'
  have hR : 2 * Real.exp P.rhow * (X.aSup J.card * Real.exp (X.WJ ω J / 2)) =
      Real.exp (Real.log 2 + P.rhow + Real.log (X.aSup J.card) + X.WJ ω J / 2) := by
    rw [Real.exp_add, Real.exp_add, Real.exp_add, Real.exp_log two_pos, Real.exp_log ha]
    ring
  have hcard : (X.S0 ∪ J).card = X.s0 + J.card := Finset.card_union_of_disjoint hJd.symm
  have hBF : Real.log (X.BF ω J) = (Real.log (X.w (X.s0 + J.card)) - Real.log (X.w X.s0)) -
      1 / 2 * (Real.log (X.Dd ω (X.S0 ∪ J)) - Real.log (X.Dd ω X.S0)) +
      X.nu * (Real.log (2 * X.b ω + X.Q ω X.S0) - Real.log (2 * X.b ω + X.Q ω (X.S0 ∪ J))) := by
    unfold BF
    rw [Real.log_div (X.ell_pos I hb _).ne' (X.ell_pos I hb _).ne', X.log_ell I hb, X.log_ell I hb,
      hcard]
    unfold s0
    ring
  -- (DG)
  have hDG : (J.card : ℝ) * Real.log (P.cD * ((n : ℝ) + 1)) ≤
      Real.log (X.Dd ω (X.S0 ∪ J)) - Real.log (X.Dd ω X.S0) := by
    have h := T.E0_des.DG X.S0 J hJd.symm hJq
    have hD1 : 0 < X.Dd ω X.S0 := by linarith [I.D2a ω X.S0]
    have hD2 : 0 < X.Dd ω (X.S0 ∪ J) := by linarith [I.D2a ω (X.S0 ∪ J)]
    rw [← Real.log_div hD2.ne' hD1.ne', ← Real.log_pow]
    exact Real.log_le_log (pow_pos hc _) h
  -- the residual factor: (D10), (E2′), (E3′), (E5′)
  have hD10 := T.E0_des.D10 J hJd hJq
  have hρ : X.Q ω X.S0 - X.Q ω (X.S0 ∪ J) ≤ X.chi2 ω J + P.rhow := by
    have hg0 := P.g0_pos
    have hsy := T.E2b
    have hsy0 : 0 ≤ X.sy2 ω := by linarith [T.E2a]
    have hn1 : (1 : ℝ) ≤ n := Nat.one_le_cast.mpr (Nat.cast_pos.mp hn0)
    have hfrac : (n : ℝ) / ((n : ℝ) + 1) ≤ 1 := by rw [div_le_one (by linarith)]; linarith
    have h2 : ((n : ℝ) - 1) * X.sy2 ω / (((n : ℝ) + 1) * P.g0) ≤ P.rhow := by
      rw [P.rhow_eq, div_le_div_iff₀ (mul_pos (by positivity) hg0) hg0]
      have h' : ((n : ℝ) - 1) * X.sy2 ω ≤ ((n : ℝ) + 1) * (2 * (P.ME + 1)) := by
        have hs1 := mul_le_mul_of_nonneg_left hsy (by linarith : (0 : ℝ) ≤ (n : ℝ) - 1)
        linarith [P.ME_pos]
      have := mul_le_mul_of_nonneg_right h' hg0.le
      linarith
    have h3 : 0 ≤ X.chi2 ω J + ((n : ℝ) - 1) * X.sy2 ω / (((n : ℝ) + 1) * P.g0) := by
      have : 0 ≤ ((n : ℝ) - 1) * X.sy2 ω / (((n : ℝ) + 1) * P.g0) :=
        div_nonneg (mul_nonneg (by linarith) hsy0) (mul_pos (by positivity) hg0).le
      linarith [I.chi2_nn ω J]
    calc X.Q ω X.S0 - X.Q ω (X.S0 ∪ J) ≤ (n : ℝ) / ((n : ℝ) + 1) *
          (X.chi2 ω J + ((n : ℝ) - 1) * X.sy2 ω / (((n : ℝ) + 1) * P.g0)) := hD10
      _ ≤ 1 * (X.chi2 ω J + ((n : ℝ) - 1) * X.sy2 ω / (((n : ℝ) + 1) * P.g0)) :=
          mul_le_mul_of_nonneg_right hfrac h3
      _ ≤ X.chi2 ω J + P.rhow := by linarith
  have hpos1 : 0 < 2 * X.b ω + X.Q ω (X.S0 ∪ J) := by linarith [I.Q_nn ω (X.S0 ∪ J)]
  have hpos0 : 0 < 2 * X.b ω + X.Q ω X.S0 := by linarith [I.Q_nn ω X.S0]
  have hd0 : 0 ≤ X.Q ω X.S0 - X.Q ω (X.S0 ∪ J) := by
    linarith [I.Qmono ω X.S0 (X.S0 ∪ J) Finset.subset_union_left]
  have hE3c := T.E3c (X.S0 ∪ J) Finset.subset_union_left hJq
  have hlogQ : X.nu * (Real.log (2 * X.b ω + X.Q ω X.S0) - Real.log (2 * X.b ω + X.Q ω (X.S0 ∪ J))) ≤
      (1 + P.eps3Star n) / 2 * (X.Q ω X.S0 - X.Q ω (X.S0 ∪ J)) := by
    rw [← Real.log_div hpos0.ne' hpos1.ne']
    have hl1 := Real.log_le_sub_one_of_pos (div_pos hpos0 hpos1)
    rw [div_sub_one hpos1.ne'] at hl1
    calc X.nu * Real.log ((2 * X.b ω + X.Q ω X.S0) / (2 * X.b ω + X.Q ω (X.S0 ∪ J)))
        ≤ X.nu * ((2 * X.b ω + X.Q ω X.S0 - (2 * X.b ω + X.Q ω (X.S0 ∪ J))) /
            (2 * X.b ω + X.Q ω (X.S0 ∪ J))) := mul_le_mul_of_nonneg_left hl1 hnu0
      _ = X.nu / (2 * X.b ω + X.Q ω (X.S0 ∪ J)) * (X.Q ω X.S0 - X.Q ω (X.S0 ∪ J)) := by ring
      _ ≤ (1 + P.eps3Star n) / 2 * (X.Q ω X.S0 - X.Q ω (X.S0 ∪ J)) :=
          mul_le_mul_of_nonneg_right hE3c hd0
  have k1 := mul_le_mul_of_nonneg_left hρ he1
  have k2 := mul_le_mul_of_nonneg_left hE5.2 he1
  have hWJR : X.WJ ω J ≤ P.CR ^ 2 * (Real.log n) ^ 2 :=
    (I.WJ_le_WT ω J hJd).trans (T.E0_W _ hc1 hJq)
  have k3 := mul_le_mul_of_nonneg_left hWJR he0
  have hsig := hI.d4
  have hsige := P.sig_eq n
  rw [hR, ← Real.exp_log hBFpos]
  apply Real.exp_le_exp.mpr
  linarith

set_option maxHeartbeats 800000 in
/-- **Lemma Sup(b)**, first bound: `E[Υ_k^{1/ϰ}] ≤ 16 e^{ρ_w} ∑_{k < j ≤ j̄} (j+1)^{s₀} 𝔮_n^j`. -/
theorem lemSup_b (hI : CondI P n) (I : P1CoreInputs P n X) (k : ℕ) :
    ∫⁻ ω, ENNReal.ofReal (X.UpsK k ω ^ (1 / P.vk)) ∂X.μ
      ≤ ENNReal.ofReal (16 * Real.exp P.rhow *
          ∑ j ∈ Finset.Ioc k X.jbar, ((j : ℝ) + 1) ^ X.s0 * P.qSup X.p n ^ j) := by
  have h2e : (0 : ℝ) ≤ 2 * Real.exp P.rhow := by positivity
  have hpt : ∀ ω, ENNReal.ofReal (X.UpsK k ω ^ (1 / P.vk)) ≤
      ∑ J ∈ X.Jbig k, ENNReal.ofReal (2 * Real.exp P.rhow * supInt X J ω) := by
    intro ω
    rw [← ENNReal.ofReal_sum_of_nonneg (fun J _ => mul_nonneg h2e (supInt_nonneg X I J ω))]
    exact ENNReal.ofReal_le_ofReal (UpsK_rpow_le X I k ω)
  have hmeas : ∀ J ∈ X.Jbig k,
      AEMeasurable (fun ω => ENNReal.ofReal (2 * Real.exp P.rhow * supInt X J ω)) X.μ := by
    intro J _
    apply Measurable.aemeasurable
    apply ENNReal.measurable_ofReal.comp
    exact measurable_const.mul (supInt_measurable X I J)
  have hreal : ∑ J ∈ X.Jbig k, supB X J.card ≤
      16 * Real.exp P.rhow * ∑ j ∈ Finset.Ioc k X.jbar, ((j : ℝ) + 1) ^ X.s0 * P.qSup X.p n ^ j := by
    obtain ⟨M, hM⟩ : ∃ M, M = (Finset.univ \ X.S0).card := ⟨_, rfl⟩
    have hMp : M = X.p - X.S0.card := by
      rw [hM, Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ, Fintype.card_fin]
    have hs0p : X.S0.card ≤ X.p := by
      calc X.S0.card ≤ (Finset.univ : Finset (Fin X.p)).card := Finset.card_le_univ _
        _ = X.p := by rw [Finset.card_univ, Fintype.card_fin]
    have hsum1 : ∑ J ∈ X.Jbig k, supB X J.card =
        ∑ j ∈ Finset.range (M + 1), (M.choose j : ℝ) * (if k < j ∧ j ≤ X.mbar then supB X j else 0) := by
      unfold Jbig
      rw [Finset.sum_filter]
      have h := Finset.sum_powerset_apply_card (fun j => if k < j ∧ j ≤ X.mbar then supB X j else 0)
        (x := Finset.univ \ X.S0)
      simp only [nsmul_eq_mul] at h
      rw [hM]
      exact h
    have hnn : ∀ j : ℕ, 0 ≤ 16 * Real.exp P.rhow * (((j : ℝ) + 1) ^ X.s0 * P.qSup X.p n ^ j) :=
      fun j => mul_nonneg (by positivity)
        (mul_nonneg (by positivity) (pow_nonneg (P.qSup_nonneg X.p n) _))
    have hterm : ∀ j ∈ Finset.range (M + 1),
        (M.choose j : ℝ) * (if k < j ∧ j ≤ X.mbar then supB X j else 0) ≤
          (if j ∈ Finset.Ioc k X.jbar then
            16 * Real.exp P.rhow * (((j : ℝ) + 1) ^ X.s0 * P.qSup X.p n ^ j) else 0) := by
      intro j hj
      have hjM : j ≤ X.p - X.S0.card := by
        have h := Finset.mem_range.mp hj
        omega
      by_cases h : k < j ∧ j ≤ X.mbar
      · have hkj : k < j := h.1
        have hjm : j ≤ X.mbar := h.2
        have hjb : j ≤ X.jbar := by
          show j ≤ min X.mbar (X.p - X.s0)
          exact le_min hjm hjM
        have hjI : j ∈ Finset.Ioc k X.jbar := Finset.mem_Ioc.mpr ⟨hkj, hjb⟩
        rw [if_pos h, if_pos hjI, hMp]
        exact choose_mul_supB_le X hI I (by omega) (show X.S0.card + j ≤ X.p by omega)
      · rw [if_neg h, mul_zero]
        split_ifs
        · exact hnn j
        · exact le_refl 0
    calc ∑ J ∈ X.Jbig k, supB X J.card
        = ∑ j ∈ Finset.range (M + 1),
            (M.choose j : ℝ) * (if k < j ∧ j ≤ X.mbar then supB X j else 0) := hsum1
      _ ≤ ∑ j ∈ Finset.range (M + 1), (if j ∈ Finset.Ioc k X.jbar then
            16 * Real.exp P.rhow * (((j : ℝ) + 1) ^ X.s0 * P.qSup X.p n ^ j) else 0) :=
          Finset.sum_le_sum hterm
      _ = ∑ j ∈ Finset.range (M + 1) ∩ Finset.Ioc k X.jbar,
            16 * Real.exp P.rhow * (((j : ℝ) + 1) ^ X.s0 * P.qSup X.p n ^ j) :=
          Finset.sum_ite_mem _ _ _
      _ ≤ ∑ j ∈ Finset.Ioc k X.jbar, 16 * Real.exp P.rhow * (((j : ℝ) + 1) ^ X.s0 * P.qSup X.p n ^ j) :=
          Finset.sum_le_sum_of_subset_of_nonneg Finset.inter_subset_right (fun j _ _ => hnn j)
      _ = 16 * Real.exp P.rhow * ∑ j ∈ Finset.Ioc k X.jbar, ((j : ℝ) + 1) ^ X.s0 * P.qSup X.p n ^ j := by
          rw [Finset.mul_sum]
  calc ∫⁻ ω, ENNReal.ofReal (X.UpsK k ω ^ (1 / P.vk)) ∂X.μ
      ≤ ∫⁻ ω, ∑ J ∈ X.Jbig k, ENNReal.ofReal (2 * Real.exp P.rhow * supInt X J ω) ∂X.μ :=
        lintegral_mono hpt
    _ = ∑ J ∈ X.Jbig k, ∫⁻ ω, ENNReal.ofReal (2 * Real.exp P.rhow * supInt X J ω) ∂X.μ :=
        lintegral_finsetSum' _ hmeas
    _ ≤ ∑ J ∈ X.Jbig k, ENNReal.ofReal (supB X J.card) := by
        refine Finset.sum_le_sum fun J hJ => ?_
        obtain ⟨hJd, hJk, hJm⟩ := X.mem_Jbig.mp hJ
        exact lint_J_le X hI I hJd (by omega) hJm
    _ = ENNReal.ofReal (∑ J ∈ X.Jbig k, supB X J.card) :=
        (ENNReal.ofReal_sum_of_nonneg fun J _ => supB_nonneg X hI I J.card).symm
    _ ≤ _ := ENNReal.ofReal_le_ofReal hreal

/-- **Lemma Sup(b)**, second form: `E[Υ_k^{1/ϰ}] ≤ 16 e^{ρ_w} K_{s₀,k} 𝔮_n^{k+1}`. -/
theorem lemSup_b' (hI : CondI P n) (I : P1CoreInputs P n X) (k : ℕ) :
    ∫⁻ ω, ENNReal.ofReal (X.UpsK k ω ^ (1 / P.vk)) ∂X.μ
      ≤ ENNReal.ofReal (16 * Real.exp P.rhow * Ksel X.s0 k * P.qSup X.p n ^ (k + 1)) := by
  refine (X.lemSup_b hI I k).trans (ENNReal.ofReal_le_ofReal ?_)
  have h := sum_tail_le_Ksel X.s0 k (Finset.Ioc k X.jbar) (fun j hj => (Finset.mem_Ioc.mp hj).1)
    (P.qSup_nonneg X.p n) (hI.qSup_le_half X.hp2 X.hpA)
  have h16 : (0 : ℝ) ≤ 16 * Real.exp P.rhow := by positivity
  calc 16 * Real.exp P.rhow * ∑ j ∈ Finset.Ioc k X.jbar, ((j : ℝ) + 1) ^ X.s0 * P.qSup X.p n ^ j
      ≤ 16 * Real.exp P.rhow * (Ksel X.s0 k * P.qSup X.p n ^ (k + 1)) :=
        mul_le_mul_of_nonneg_left h h16
    _ = 16 * Real.exp P.rhow * Ksel X.s0 k * P.qSup X.p n ^ (k + 1) := by ring

/-- **Lemma Sup(b)**, third form: `E[Υ_k^{1/ϰ}] ≤ 32 e^{ρ_w} n^{-ϑ(k+1)/(4ϰ)}` (`j + 1 ≤ e^j`). -/
theorem lemSup_b'' (hI : CondI P n) (I : P1CoreInputs P n X) (k : ℕ) :
    ∫⁻ ω, ENNReal.ofReal (X.UpsK k ω ^ (1 / P.vk)) ∂X.μ
      ≤ ENNReal.ofReal (32 * Real.exp P.rhow * (n : ℝ) ^ (-(P.th * ((k : ℝ) + 1) / (4 * P.vk)))) := by
  refine (X.lemSup_b hI I k).trans (ENNReal.ofReal_le_ofReal ?_)
  have hn0 : (0 : ℝ) < n := by have := hI.n_ge_256; linarith
  have hq0 := P.qSup_nonneg X.p n
  obtain ⟨x, hx⟩ : ∃ x, x = Real.exp (P.s : ℝ) * P.qSup X.p n := ⟨_, rfl⟩
  have hx0 : 0 ≤ x := by rw [hx]; exact mul_nonneg (Real.exp_pos _).le hq0
  have hxh : x ≤ 1 / 2 := by rw [hx]; exact hI.exp_s_mul_qSup_le_half X.hp2 X.hpA
  have hxn : x ≤ (n : ℝ) ^ (-(P.th / (4 * P.vk))) := by rw [hx]; exact hI.exp_s_mul_qSup_le X.hp2 X.hpA
  have hterm : ∀ j ∈ Finset.Ioc k X.jbar, ((j : ℝ) + 1) ^ X.s0 * P.qSup X.p n ^ j ≤ x ^ j := by
    intro j _
    have h1 : (j : ℝ) + 1 ≤ Real.exp j := Real.add_one_le_exp _
    have h2 : ((j : ℝ) + 1) ^ X.s0 ≤ Real.exp (P.s : ℝ) ^ j := by
      calc ((j : ℝ) + 1) ^ X.s0 ≤ Real.exp (j : ℝ) ^ X.s0 := pow_le_pow_left₀ (by positivity) h1 _
        _ = Real.exp (X.s0 : ℝ) ^ j := by rw [← Real.exp_nat_mul, ← Real.exp_nat_mul, mul_comm]
        _ ≤ Real.exp (P.s : ℝ) ^ j :=
            pow_le_pow_left₀ (Real.exp_pos _).le (Real.exp_le_exp.mpr (by exact_mod_cast X.hS0)) _
    rw [hx, mul_pow]
    exact mul_le_mul_of_nonneg_right h2 (pow_nonneg hq0 _)
  have hgeo : ∑ j ∈ Finset.Ioc k X.jbar, x ^ j ≤ 2 * x ^ (k + 1) := by
    have hIoc : Finset.Ioc k X.jbar = Finset.Ico (k + 1) (X.jbar + 1) := by
      ext j; simp only [Finset.mem_Ioc, Finset.mem_Ico]; omega
    rw [hIoc]
    refine (geom_sum_Ico_le_of_lt_one hx0 (by linarith)).trans ?_
    rw [div_le_iff₀ (by linarith)]
    have hxk : 0 ≤ x ^ (k + 1) := pow_nonneg hx0 _
    have := mul_le_mul_of_nonneg_left (show (1 : ℝ) ≤ 2 * (1 - x) by linarith) hxk
    linarith
  have hpowe : ((n : ℝ) ^ (-(P.th / (4 * P.vk)))) ^ (k + 1) =
      (n : ℝ) ^ (-(P.th * ((k : ℝ) + 1) / (4 * P.vk))) := by
    rw [← Real.rpow_natCast, ← Real.rpow_mul hn0.le]
    congr 1
    push_cast
    ring
  have hxk : x ^ (k + 1) ≤ (n : ℝ) ^ (-(P.th * ((k : ℝ) + 1) / (4 * P.vk))) := by
    rw [← hpowe]; exact pow_le_pow_left₀ hx0 hxn _
  have hsum : ∑ j ∈ Finset.Ioc k X.jbar, ((j : ℝ) + 1) ^ X.s0 * P.qSup X.p n ^ j ≤
      2 * (n : ℝ) ^ (-(P.th * ((k : ℝ) + 1) / (4 * P.vk))) := by
    refine (Finset.sum_le_sum hterm).trans (hgeo.trans ?_)
    linarith
  have h16 : (0 : ℝ) ≤ 16 * Real.exp P.rhow := by positivity
  calc 16 * Real.exp P.rhow * ∑ j ∈ Finset.Ioc k X.jbar, ((j : ℝ) + 1) ^ X.s0 * P.qSup X.p n ^ j
      ≤ 16 * Real.exp P.rhow * (2 * (n : ℝ) ^ (-(P.th * ((k : ℝ) + 1) / (4 * P.vk)))) :=
        mul_le_mul_of_nonneg_left hsum h16
    _ = 32 * Real.exp P.rhow * (n : ℝ) ^ (-(P.th * ((k : ℝ) + 1) / (4 * P.vk))) := by ring

/-- **Lemma Sup(c)**: Markov at the power `1/ϰ`, `P{Υ_k > Θ(C_𝔮 r_{n,ϰ})^{k+1}} ≤ 16e^{ρ_w}K_{s₀,k}Θ^{-2/3}`. -/
theorem lemSup_c (hI : CondI P n) (I : P1CoreInputs P n X) (k : ℕ) {Θ : ℝ} (hΘ : 1 ≤ Θ) :
    X.μ {ω | Θ * (P.Cq * rNKappa n X.p P.vk) ^ (k + 1) < X.UpsK k ω}
      ≤ ENNReal.ofReal (16 * Real.exp P.rhow * Ksel X.s0 k * Θ ^ (-(2 / 3 : ℝ))) := by
  have hvk0 := P.vk_pos
  have hα0 : 0 < 1 / P.vk := div_pos one_pos hvk0
  have hn0 : (0 : ℝ) < n := by have := hI.n_ge_256; linarith
  have hlpos : 0 < Real.log n := by linarith [hI.log_ge_8]
  have hp0 : (0 : ℝ) < X.p := by
    have h : 2 ≤ X.p := X.hp2
    exact_mod_cast (show 0 < X.p by omega)
  have hq0 : 0 < P.qSup X.p n := by
    unfold P1Par.qSup
    exact mul_pos (mul_pos (mul_pos (Real.rpow_pos_of_pos two_pos _) (Real.rpow_pos_of_pos hp0 _))
      (Real.rpow_pos_of_pos (mul_pos P.cD_pos (by positivity)) _))
      (Real.sqrt_pos.mpr (mul_pos (mul_pos (mul_pos (by norm_num) (Real.exp_pos 1)) P.CW_pos) hlpos))
  have hD0 : 0 ≤ P.Cq * rNKappa n X.p P.vk := mul_nonneg P.Cq_pos.le (rNKappa_nonneg n X.p P.vk)
  have hqD : P.qSup X.p n ≤ (P.Cq * rNKappa n X.p P.vk) ^ (1 / P.vk) := by
    have h := Real.rpow_le_rpow (Real.rpow_nonneg hq0.le P.vk) (hI.qSup_rpow_vk_le X.p) hα0.le
    rwa [← Real.rpow_mul hq0.le, mul_one_div_cancel hvk0.ne', Real.rpow_one] at h
  have hΘ0 : 0 < Θ := by linarith
  have hΘp : 0 < Θ ^ (1 / P.vk) := Real.rpow_pos_of_pos hΘ0 _
  have hqp : 0 < P.qSup X.p n ^ (k + 1) := pow_pos hq0 _
  have hc0 : 0 < Θ ^ (1 / P.vk) * P.qSup X.p n ^ (k + 1) := mul_pos hΘp hqp
  have hsub : {ω | Θ * (P.Cq * rNKappa n X.p P.vk) ^ (k + 1) < X.UpsK k ω} ⊆
      {ω | ENNReal.ofReal (Θ ^ (1 / P.vk) * P.qSup X.p n ^ (k + 1)) ≤
        ENNReal.ofReal (X.UpsK k ω ^ (1 / P.vk))} := by
    intro ω hω
    simp only [Set.mem_setOf_eq] at hω ⊢
    apply ENNReal.ofReal_le_ofReal
    have h0 : 0 ≤ Θ * (P.Cq * rNKappa n X.p P.vk) ^ (k + 1) := mul_nonneg hΘ0.le (pow_nonneg hD0 _)
    have h1 := Real.rpow_le_rpow h0 hω.le hα0.le
    rw [Real.mul_rpow hΘ0.le (pow_nonneg hD0 _), pow_rpow_comm' hD0 (1 / P.vk) (k + 1)] at h1
    calc Θ ^ (1 / P.vk) * P.qSup X.p n ^ (k + 1)
        ≤ Θ ^ (1 / P.vk) * ((P.Cq * rNKappa n X.p P.vk) ^ (1 / P.vk)) ^ (k + 1) :=
          mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hq0.le hqD _) hΘp.le
      _ ≤ X.UpsK k ω ^ (1 / P.vk) := h1
  have hmeas : AEMeasurable (fun ω => ENNReal.ofReal (X.UpsK k ω ^ (1 / P.vk))) X.μ :=
    (ENNReal.measurable_ofReal.comp ((X.UpsK_measurable I k).pow_const _)).aemeasurable
  refine le_trans (measure_mono hsub) (le_trans (meas_ge_le_lintegral_div hmeas
    (ENNReal.ofReal_pos.mpr hc0).ne' ENNReal.ofReal_ne_top) ?_)
  refine le_trans (ENNReal.div_le_div_right (X.lemSup_b' hI I k) _) ?_
  rw [← ENNReal.ofReal_div_of_pos hc0]
  apply ENNReal.ofReal_le_ofReal
  have hK := Ksel_pos X.s0 k
  have h23 : 2 / 3 ≤ 1 / P.vk := by
    rw [div_le_div_iff₀ (by norm_num) hvk0]; linarith [P.vk_lt]
  have hΘ1 : 1 ≤ Θ ^ (-(2 / 3 : ℝ)) * Θ ^ (1 / P.vk) := by
    rw [← Real.rpow_add hΘ0]
    exact Real.one_le_rpow hΘ (by linarith)
  have hA0 : 0 ≤ 16 * Real.exp P.rhow * Ksel X.s0 k * P.qSup X.p n ^ (k + 1) :=
    mul_nonneg (mul_nonneg (by positivity) hK.le) hqp.le
  rw [div_le_iff₀ hc0]
  calc 16 * Real.exp P.rhow * Ksel X.s0 k * P.qSup X.p n ^ (k + 1)
      ≤ 16 * Real.exp P.rhow * Ksel X.s0 k * P.qSup X.p n ^ (k + 1) *
          (Θ ^ (-(2 / 3 : ℝ)) * Θ ^ (1 / P.vk)) := le_mul_of_one_le_right hA0 hΘ1
    _ = 16 * Real.exp P.rhow * Ksel X.s0 k * Θ ^ (-(2 / 3 : ℝ)) *
          (Θ ^ (1 / P.vk) * P.qSup X.p n ^ (k + 1)) := by ring

end RowSetting

/-! ## §7 Elaboration checks of the index encoding (all closed by `rfl` or a term; nothing here is exported) -/

section ElabCheck

/-- A selection-style record over the shared row setting (as `P1SelAt` will be): the row setting, its inputs, and
one extra field premised on the good event of the already supplied `X`. -/
private structure DummySel (P : P1Par) (n : ℕ) (Ω : Type*) [MeasurableSpace Ω] (μ : Measure Ω) (p : ℕ)
    (S0 : Finset (Fin p)) (mbar : ℕ) where
  X : RowSetting P n Ω μ p S0 mbar
  core : P1CoreInputs P n X
  extra : ∀ D : Ω, X.good (Real.log n) D → X.S0 ⊆ S0

/-- The draw layer, extending the row setting (as the density `RedSetting` will). -/
private structure DummyRed (P : P1Par) (n : ℕ) (Ω : Type*) [MeasurableSpace Ω] (Dr : Type*)
    [MeasurableSpace Dr] (μ : Measure Ω) (p : ℕ) (S0 : Finset (Fin p)) (mbar : ℕ)
    extends RowSetting P n Ω μ p S0 mbar where
  post : Ω → Measure Dr
  mdl : Dr → Finset (Fin p)
  vD : Dr → ℝ
  chiD : Ω → Dr → ℝ
  muErr : Ω → Dr → ℝ
  dH : Ω → Dr → ℝ

/-- A row constructor (the shape of `mkRow`). -/
private def dummyRow (P : P1Par) (n : ℕ) {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) (p : ℕ)
    (S0 : Finset (Fin p)) (mbar : ℕ) (hp2 : 2 ≤ p) (hpA : (p : ℝ) ≤ (n : ℝ) ^ P.A)
    (hS0 : S0.card ≤ P.s) (hm1 : P.s ≤ mbar) (hm2 : (mbar : ℝ) ≤ P.cw * Real.log n) :
    RowSetting P n Ω μ p S0 mbar where
  hp2 := hp2
  hpA := hpA
  hS0 := hS0
  hmbar1 := hm1
  hmbar2 := hm2
  w := fun _ => 1
  Dd := fun _ _ => 1
  Q := fun _ _ => 0
  sy2 := fun _ => 1
  e2 := fun _ => 0
  sE := fun _ => 0
  eb := fun _ => 0
  Pe := fun _ _ => 0
  chi2 := fun _ _ => 0
  Lk := fun _ _ => 0
  cr := fun _ _ => 0
  eMe := fun _ _ => 0
  ctr := fun _ _ => 0
  mu2 := fun _ => 0
  th2 := fun _ => 0
  WT := fun _ _ => 0
  WJ := fun _ _ => 0
  E3 := fun _ _ => True
  exc := fun _ => False

/-- An extended constructor (the shape of `mkRed := { toRowSetting := mkRow …, post := …, … }`). -/
private def dummyRed (P : P1Par) (n : ℕ) {Ω : Type*} [MeasurableSpace Ω] (Dr : Type*) [MeasurableSpace Dr]
    (μ : Measure Ω) (p : ℕ) (S0 : Finset (Fin p)) (mbar : ℕ) (hp2 : 2 ≤ p)
    (hpA : (p : ℝ) ≤ (n : ℝ) ^ P.A) (hS0 : S0.card ≤ P.s) (hm1 : P.s ≤ mbar)
    (hm2 : (mbar : ℝ) ≤ P.cw * Real.log n) : DummyRed P n Ω Dr μ p S0 mbar :=
  { toRowSetting := dummyRow P n μ p S0 mbar hp2 hpA hS0 hm1 hm2
    post := fun _ => 0
    mdl := fun _ => ∅
    vD := fun _ => 1
    chiD := fun _ _ => 0
    muErr := fun _ _ => 0
    dH := fun _ _ => 0 }

variable {P : P1Par} {n : ℕ} {Ω : Type*} [MeasurableSpace Ω] {Dr : Type*} [MeasurableSpace Dr]
  {μ : Measure Ω} {p : ℕ} {S0 : Finset (Fin p)} {mbar : ℕ}

/-! ### (1) Dependent finsets: `X.S0 : Finset (Fin X.p)` against `Finset (Fin p)` -/

example (X : RowSetting P n Ω μ p S0 mbar) : X.p = p := rfl
example (X : RowSetting P n Ω μ p S0 mbar) : X.mbar = mbar := rfl
example (X : RowSetting P n Ω μ p S0 mbar) : X.S0 = S0 := rfl
example (X : RowSetting P n Ω μ p S0 mbar) : Finset (Fin X.p) := X.S0
example (X : RowSetting P n Ω μ p S0 mbar) (S : Finset (Fin p)) : Finset (Fin X.p) := S ∪ X.S0
example (X : RowSetting P n Ω μ p S0 mbar) (S : Finset (Fin X.p)) : S ∪ X.S0 = S ∪ S0 := rfl
example (X : RowSetting P n Ω μ p S0 mbar) (ω : Ω) (S : Finset (Fin X.p)) :
    X.Q ω (S ∪ X.S0) = X.Q ω (S ∪ S0) := rfl
example (X : RowSetting P n Ω μ p S0 mbar) (ω : Ω) (J : Finset (Fin p)) :
    X.BF ω J = X.ell ω (S0 ∪ J) / X.ell ω S0 := rfl
example (X : RowSetting P n Ω μ p S0 mbar) : X.S0 ∈ (Finset.univ : Finset (Finset (Fin p))) :=
  Finset.mem_univ _
example (X : RowSetting P n Ω μ p S0 mbar) : X.s0 = S0.card := rfl

/-! ### (2) Measure expressions through a nested record (`I.X.μ`) -/

example (X : RowSetting P n Ω μ p S0 mbar) : X.μ = μ := rfl
example (X : RowSetting P n Ω μ p S0 mbar) (t : ℝ) :
    X.μ {ω | ¬ X.good t ω} = μ {ω | ¬ X.good t ω} := rfl
example (I : DummySel P n Ω μ p S0 mbar) (t : ℝ) : ℝ≥0∞ := I.X.μ {D | ¬ I.X.good t D}
example (I : DummySel P n Ω μ p S0 mbar) : I.X.μ = μ := rfl
example (I : DummySel P n Ω μ p S0 mbar) : P1CoreInputs P n I.X := I.core
example (I : DummySel P n Ω μ p S0 mbar) (D : Ω) (δ : ℝ) (h1 : δ ≤ 1 / 8) (h2 : I.X.E3 δ D) :
    DesFacts P n I.X δ D :=
  I.core.des δ D h1 h2
example (I : DummySel P n Ω μ p S0 mbar) (D : Ω) (hD : I.X.good (Real.log n) D) :
    I.X.S0 ⊆ S0 :=
  I.extra D hD

/-! ### (3) The row and the extended constructors, `.toRowSetting`, and parameter passing -/

example (hp2 : 2 ≤ p) (hpA : (p : ℝ) ≤ (n : ℝ) ^ P.A) (hS0 : S0.card ≤ P.s) (hm1 : P.s ≤ mbar)
    (hm2 : (mbar : ℝ) ≤ P.cw * Real.log n) :
    (dummyRow P n μ p S0 mbar hp2 hpA hS0 hm1 hm2).S0 = S0 := rfl
example (hp2 : 2 ≤ p) (hpA : (p : ℝ) ≤ (n : ℝ) ^ P.A) (hS0 : S0.card ≤ P.s) (hm1 : P.s ≤ mbar)
    (hm2 : (mbar : ℝ) ≤ P.cw * Real.log n) :
    (dummyRed P n Dr μ p S0 mbar hp2 hpA hS0 hm1 hm2).toRowSetting =
      dummyRow P n μ p S0 mbar hp2 hpA hS0 hm1 hm2 := rfl
example (Y : DummyRed P n Ω Dr μ p S0 mbar) : Y.toRowSetting.S0 = S0 := rfl
example (Y : DummyRed P n Ω Dr μ p S0 mbar) (ω : Ω) (T : Finset (Fin p)) :
    Y.WT ω T = Y.toRowSetting.WT ω T := rfl
example (Y : DummyRed P n Ω Dr μ p S0 mbar) (I : P1CoreInputs P n Y.toRowSetting) (δ : ℝ) (ω : Ω)
    (h1 : δ ≤ 1 / 8) (h2 : Y.E3 δ ω) : DesFacts P n Y.toRowSetting δ ω :=
  I.des δ ω h1 h2
example (Y : DummyRed P n Ω Dr μ p S0 mbar) (t : ℝ) : ℝ≥0∞ :=
  Y.toRowSetting.μ {ω | ¬ Y.toRowSetting.good t ω}
example (Y : DummyRed P n Ω Dr μ p S0 mbar) {t : ℝ} {ω : Ω} (h : Y.toRowSetting.Lem22 t ω) :
    Y.toRowSetting.E3 (P.dn n) ω :=
  h.E0_E3
example (Y : DummyRed P n Ω Dr μ p S0 mbar) {t : ℝ} {ω : Ω} (h : Y.toRowSetting.Lem22 t ω)
    (T : Finset (Fin p)) (h1 : 1 ≤ T.card) (h2 : T.card ≤ P.q n) :
    Y.Pe ω T ≤ P.CN * ((T.card : ℝ) * Real.log n + t) :=
  h.N2 T h1 h2
example (Y : DummyRed P n Ω Dr μ p S0 mbar) (d : Dr) (hd : Y.mdl d ∈ Y.toRowSetting.Omw) :
    Y.mdl d ∈ Y.toRowSetting.Omw :=
  hd

end ElabCheck

end Cor2G
end SmcBvs
