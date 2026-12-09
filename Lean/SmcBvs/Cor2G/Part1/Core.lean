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
