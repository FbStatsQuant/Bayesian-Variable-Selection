import SmcBvs.Thm5.Statement
import SmcBvs.Thm5.ImproveBounds

/-!
# Theorem 5, Lemma `A7:improve` ("Improving addition") and the display of C2(i)

Source: `Manuscript/jrssb_draft/appendix/A7_thm5.tex`, Lemma `A7:improve`: probability of the good event
(C.4) and (C.10) last sentence; case (C.8) `r(S) ≤ (log n)²`; case (C.9) `r(S) > (log n)²`;
the deterministic index `n_C` (C.10); paragraph C2(i).

The deterministic core (C.4)(b),(e)–(g), (C.5)–(C.7) is `SmcBvs.Thm5.ImproveBounds` (`GoodData`, `NCond`,
`exists_jstar_beta`, `fitGain_ge`, `insert_mem_Omega`, …); the one-addition identity and the price bound are
`SmcBvs.Thm5.ScoreInsert` (`gamma_lt_gamma_insert`).

Main results (namespace `SmcBvs.T5`):
* `Imp.gain_C8`, `Imp.gain_C9`: the arithmetic of (C.8) and (C.9) (strict score improvement from the bounds
  (C.5), (C.6), (C.7a), (C.7b)).
* `Imp.Tests`, `Imp.tests_eventually`: the deterministic inequalities that (C.4)–(C.9) use "for `n ≥ n_C`", at one `n`,
  and that they all hold eventually (this fixes the index `n_C` of (C.10)).
* `Imp.not_addStationary_of_good`: on `GoodData` at `n ≥ n_C` (and `n ≥ n_β`), every `S` with `|S \ S₀| ≤ 16`,
  `S ⊉ S₀` is not add-stationary (Lemma `A7:improve`).
* `Imp.bad_prob`: `P(GoodData fails) ≤ 4/n + 2/log² n + 2/log n` for `n` large ((C.4), (C.10)).
* `c2i_display`: the first conjunct of `thm_bridge_C2i`.

Route inside the steps.  `ℓ_n = log(p √n)` (raw `p`), `ε_n = epsD tr L n` and `τ_n = √(tauSq |𝒬| n)` are already
deterministic sequences in Lean, so the tests are stated on them directly (the paper's (C.10) reduces the inequalities of
(C.4)–(C.9) to deterministic sequences by (f), (g) and `τ_n² ≤ 2uℓ_n`).  The chain of gain-factor inequalities of (C.8) is
merged into one inequality `t5` (same content: `(1+ε_d)(β₀+Q̃_S)(ℓ_n+1) < n ℓ_n c²/2`, with
`c = √2 + η₀/2`).  `λ_n` is replaced by its lower bound `lamD = φ² − (s+u)ε_n` as in `ImproveBounds`.
-/

set_option linter.unusedSectionVars false

noncomputable section
open scoped BigOperators ENNReal Topology
open MeasureTheory ProbabilityTheory Finset Filter

namespace SmcBvs

namespace T5

namespace Imp

/-! ## 1. Arithmetic of (C.8) and (C.9) -/

/-- **(C.8), arithmetic.** In the case `r(S) ≤ (log n)²`: from the amplitude bound (C.7a)
`(1−ε₁) φ C_β √ℓ ≤ |α|`, the amplitude gap `φ C_β ε₁ + ϱ ≤ η₀/2` (`η₀ = φ C_β − C_cert`), `τ ≤ √(2u ℓ)`, `ℓ ≥ 1`
and the gain test, the lower bound of the fit gain from (C.5), (C.6) exceeds the price bound `ℓ + 1`. -/
theorem gain_C8 {n : ℕ} (hn : 0 < (n : ℝ)) {ℓ τ ρ εd cy r a o K η0 : ℝ}
    (hℓ : 1 ≤ ℓ) (hτ0 : 0 ≤ τ) (hτ : τ ≤ Real.sqrt (2 * 16 * ℓ)) (hρ : 0 ≤ ρ) (hεd : 0 ≤ εd)
    (hcy : 0 ≤ cy) (hr0 : 0 ≤ r) (hr : r ≤ Real.log n ^ 2) (hLg : 0 ≤ Real.log n)
    (hη0 : η0 = K - Ccert) (hη0p : 0 < η0)
    (ha : o * (K * Real.sqrt ℓ) ≤ a)
    (hT4 : K * (1 - o) + ρ ≤ η0 / 2)
    (hT5 : (1 + εd) * ((n : ℝ) + Real.log n ^ 2 + Real.sqrt n * Real.log n
        + 2 * Real.log n * Real.sqrt (2 * 16 * ℓ) + 3 * cy) * (ℓ + 1)
        < (n : ℝ) * ℓ * (Real.sqrt 2 + η0 / 2) ^ 2 / 2) :
    ℓ + 1 < (n : ℝ) / 2 * (max 0 (a - τ - ρ) ^ 2 / (1 + εd)
      / ((n : ℝ) + r + Real.sqrt n * Real.log n + 2 * Real.sqrt r * τ + 3 * cy)) := by
  obtain ⟨c, hc⟩ : ∃ c : ℝ, c = Real.sqrt 2 + η0 / 2 := ⟨_, rfl⟩
  rw [← hc] at hT5
  have hℓ0 : 0 ≤ ℓ := by linarith
  have hsl : 1 ≤ Real.sqrt ℓ := by
    rw [← Real.sqrt_one]
    exact Real.sqrt_le_sqrt hℓ
  have hs32 : Real.sqrt (2 * 16 * ℓ) = Real.sqrt (2 * 16) * Real.sqrt ℓ :=
    Real.sqrt_mul (by norm_num) ℓ
  have hcc : Ccert = Real.sqrt (2 * 16) + Real.sqrt 2 := rfl
  have hc0 : 0 < c := by
    have := Real.sqrt_nonneg 2
    rw [hc]
    linarith
  -- the amplitude gap
  have hgap : c ≤ o * K - Real.sqrt (2 * 16) - ρ := by
    rw [hη0, hcc] at hT4
    rw [hc, hη0, hcc]
    linarith
  have hx : Real.sqrt ℓ * c ≤ a - τ - ρ := by
    have h1 : ρ ≤ ρ * Real.sqrt ℓ := by nlinarith
    have h2 := mul_le_mul_of_nonneg_left hgap (Real.sqrt_nonneg ℓ)
    rw [hs32] at hτ
    nlinarith [h1, h2, ha, hτ]
  have hmax : Real.sqrt ℓ * c ≤ max 0 (a - τ - ρ) := le_max_of_le_right hx
  have hnum : ℓ * c ^ 2 ≤ max 0 (a - τ - ρ) ^ 2 := by
    have := pow_le_pow_left₀ (mul_nonneg (Real.sqrt_nonneg ℓ) hc0.le) hmax 2
    rwa [mul_pow, Real.sq_sqrt hℓ0] at this
  -- the denominator
  have hsr : Real.sqrt r ≤ Real.log n := by
    calc Real.sqrt r ≤ Real.sqrt (Real.log n ^ 2) := Real.sqrt_le_sqrt hr
      _ = Real.log n := Real.sqrt_sq hLg
  have hsn : 0 ≤ Real.sqrt (n : ℝ) := Real.sqrt_nonneg _
  have hden_pos : 0 < (n : ℝ) + r + Real.sqrt n * Real.log n + 2 * Real.sqrt r * τ + 3 * cy := by
    have := mul_nonneg hsn hLg
    have := mul_nonneg (mul_nonneg (by norm_num : (0 : ℝ) ≤ 2) (Real.sqrt_nonneg r)) hτ0
    linarith
  have hden_le : (n : ℝ) + r + Real.sqrt n * Real.log n + 2 * Real.sqrt r * τ + 3 * cy
      ≤ (n : ℝ) + Real.log n ^ 2 + Real.sqrt n * Real.log n + 2 * Real.log n * Real.sqrt (2 * 16 * ℓ)
        + 3 * cy := by
    have : Real.sqrt r * τ ≤ Real.log n * Real.sqrt (2 * 16 * ℓ) := mul_le_mul hsr hτ hτ0 hLg
    linarith
  have hε1 : 0 < 1 + εd := by linarith
  have hD8 : 0 < (n : ℝ) + Real.log n ^ 2 + Real.sqrt n * Real.log n
      + 2 * Real.log n * Real.sqrt (2 * 16 * ℓ) + 3 * cy :=
    lt_of_lt_of_le hden_pos hden_le
  have hnum0 : 0 ≤ (n : ℝ) * ℓ * c ^ 2 / 2 :=
    div_nonneg (mul_nonneg (mul_nonneg hn.le hℓ0) (sq_nonneg c)) (by norm_num)
  calc ℓ + 1 < (n : ℝ) * ℓ * c ^ 2 / 2
        / ((1 + εd) * ((n : ℝ) + Real.log n ^ 2 + Real.sqrt n * Real.log n
          + 2 * Real.log n * Real.sqrt (2 * 16 * ℓ) + 3 * cy)) := by
        rw [lt_div_iff₀ (mul_pos hε1 hD8)]
        have e : (ℓ + 1) * ((1 + εd) * ((n : ℝ) + Real.log n ^ 2 + Real.sqrt n * Real.log n
            + 2 * Real.log n * Real.sqrt (2 * 16 * ℓ) + 3 * cy))
            = (1 + εd) * ((n : ℝ) + Real.log n ^ 2 + Real.sqrt n * Real.log n
              + 2 * Real.log n * Real.sqrt (2 * 16 * ℓ) + 3 * cy) * (ℓ + 1) := by ring
        rw [e]
        exact hT5
    _ ≤ (n : ℝ) * ℓ * c ^ 2 / 2
        / ((1 + εd) * ((n : ℝ) + r + Real.sqrt n * Real.log n + 2 * Real.sqrt r * τ + 3 * cy)) :=
        div_le_div_of_nonneg_left hnum0 (mul_pos hε1 hden_pos)
          (mul_le_mul_of_nonneg_left hden_le hε1.le)
    _ = (n : ℝ) / 2 * (ℓ * c ^ 2 / (1 + εd)
          / ((n : ℝ) + r + Real.sqrt n * Real.log n + 2 * Real.sqrt r * τ + 3 * cy)) := by
        generalize (n : ℝ) + r + Real.sqrt n * Real.log n + 2 * Real.sqrt r * τ + 3 * cy = X
        generalize 1 + εd = E
        ring
    _ ≤ (n : ℝ) / 2 * (max 0 (a - τ - ρ) ^ 2 / (1 + εd)
          / ((n : ℝ) + r + Real.sqrt n * Real.log n + 2 * Real.sqrt r * τ + 3 * cy)) := by
        apply mul_le_mul_of_nonneg_left _ (by positivity)
        apply div_le_div_of_nonneg_right _ hden_pos.le
        exact div_le_div_of_nonneg_right hnum hε1.le

/-- **(C.9), arithmetic.** In the case `r(S) > (log n)²`: from (C.7b) `√(λ r/s) ≤ |α|`, `λ ≥ φ²/2`, the
half-amplitude test, `ε_d ≤ 1`, the cross-term test `2τ ≤ log n`, `√n log n + 3c_y ≤ n`, `(log n)² ≤ n` and the
price test, the lower bound of the fit gain exceeds `ℓ + 1`. -/
theorem gain_C9 {n : ℕ} (hn : 0 < (n : ℝ)) {ℓ τ ρ εd cy r a lam φ s : ℝ} (hs : 0 < s)
    (hτ0 : 0 ≤ τ) (hρ : 0 ≤ ρ) (hεd0 : 0 ≤ εd) (hεd : εd ≤ 1) (hφ : 0 < φ) (hlam : φ ^ 2 / 2 ≤ lam)
    (hcy : 0 ≤ cy) (hr : Real.log n ^ 2 < r) (hLg : 0 ≤ Real.log n)
    (ha : Real.sqrt (lam * r / s) ≤ a)
    (hT7 : 4 * (τ + ρ) ^ 2 ≤ φ ^ 2 * Real.log n ^ 2 / (2 * s))
    (hT8 : 2 * τ ≤ Real.log n)
    (hT9 : Real.sqrt n * Real.log n + 3 * cy ≤ n)
    (hT10 : Real.log n ^ 2 ≤ n)
    (hT11 : ℓ + 1 < φ ^ 2 * Real.log n ^ 2 / (128 * s)) :
    ℓ + 1 < (n : ℝ) / 2 * (max 0 (a - τ - ρ) ^ 2 / (1 + εd)
      / ((n : ℝ) + r + Real.sqrt n * Real.log n + 2 * Real.sqrt r * τ + 3 * cy)) := by
  have hLg2 : 0 ≤ Real.log (n : ℝ) ^ 2 := sq_nonneg _
  have hr0 : 0 < r := lt_of_le_of_lt hLg2 hr
  have hφ2 : 0 < φ ^ 2 := pow_pos hφ 2
  have hlam0 : 0 < lam := lt_of_lt_of_le (div_pos hφ2 two_pos) hlam
  have ha0 : 0 ≤ a := le_trans (Real.sqrt_nonneg _) ha
  -- `a² ≥ λ r/s ≥ φ² (log n)²/(2s)`
  have ha2 : lam * r / s ≤ a ^ 2 := by
    have h := pow_le_pow_left₀ (Real.sqrt_nonneg _) ha 2
    rwa [Real.sq_sqrt (div_nonneg (mul_nonneg hlam0.le hr0.le) hs.le)] at h
  have hlr : φ ^ 2 * Real.log n ^ 2 / (2 * s) ≤ lam * r / s := by
    have h1 : φ ^ 2 / 2 * Real.log n ^ 2 ≤ lam * r := mul_le_mul hlam hr.le hLg2 hlam0.le
    have e : φ ^ 2 * Real.log n ^ 2 / (2 * s) = φ ^ 2 / 2 * Real.log n ^ 2 / s := by ring
    rw [e]
    exact div_le_div_of_nonneg_right h1 hs.le
  -- half amplitude: `2 (τ + ρ) ≤ a`
  have hhalf : 2 * (τ + ρ) ≤ a := by
    have h : (2 * (τ + ρ)) ^ 2 ≤ a ^ 2 := by nlinarith [hT7, hlr, ha2]
    exact (pow_le_pow_iff_left₀ (by linarith) ha0 two_ne_zero).1 h
  have hx : a / 2 ≤ max 0 (a - τ - ρ) := le_max_of_le_right (by linarith)
  have hnum0 : lam * r / s / 4 ≤ max 0 (a - τ - ρ) ^ 2 := by
    have := pow_le_pow_left₀ (by linarith) hx 2
    nlinarith [this, ha2]
  have hε1 : 0 < 1 + εd := by linarith
  have hq0 : 0 ≤ φ ^ 2 * r / (16 * s) := div_nonneg (mul_nonneg hφ2.le hr0.le) (by linarith)
  have hnum : φ ^ 2 * r / (16 * s) ≤ max 0 (a - τ - ρ) ^ 2 / (1 + εd) := by
    rw [le_div_iff₀ hε1]
    have h1 : φ ^ 2 * r / (16 * s) * (1 + εd) ≤ φ ^ 2 * r / (16 * s) * 2 :=
      mul_le_mul_of_nonneg_left (by linarith) hq0
    have h2 : φ ^ 2 * r / (16 * s) * 2 ≤ lam * r / s / 4 := by
      have e : φ ^ 2 * r / (16 * s) * 2 = φ ^ 2 / 2 * r / s / 4 := by ring
      rw [e]
      apply div_le_div_of_nonneg_right _ (by norm_num)
      exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right hlam hr0.le) hs.le
    linarith
  -- the denominator: `≤ 2 (n + r)`
  have hsr : Real.log n ≤ Real.sqrt r := by
    calc Real.log n = Real.sqrt (Real.log n ^ 2) := (Real.sqrt_sq hLg).symm
      _ ≤ Real.sqrt r := Real.sqrt_le_sqrt hr.le
  have hcross : 2 * Real.sqrt r * τ ≤ r := by
    have h1 : Real.sqrt r * (2 * τ) ≤ Real.sqrt r * Real.log n :=
      mul_le_mul_of_nonneg_left hT8 (Real.sqrt_nonneg r)
    have h2 : Real.sqrt r * Real.log n ≤ Real.sqrt r * Real.sqrt r :=
      mul_le_mul_of_nonneg_left hsr (Real.sqrt_nonneg r)
    rw [Real.mul_self_sqrt hr0.le] at h2
    linarith
  have hden_pos : 0 < (n : ℝ) + r + Real.sqrt n * Real.log n + 2 * Real.sqrt r * τ + 3 * cy := by
    have := mul_nonneg (Real.sqrt_nonneg (n : ℝ)) hLg
    have := mul_nonneg (mul_nonneg (by norm_num : (0 : ℝ) ≤ 2) (Real.sqrt_nonneg r)) hτ0
    linarith
  have hden : (n : ℝ) + r + Real.sqrt n * Real.log n + 2 * Real.sqrt r * τ + 3 * cy
      ≤ 2 * ((n : ℝ) + r) := by
    linarith
  -- `n r/(n + r) ≥ (log n)²/2`
  have hmin : Real.log n ^ 2 * ((n : ℝ) + r) ≤ 2 * ((n : ℝ) * r) := by
    have h1 : 0 ≤ (n : ℝ) * (r - Real.log n ^ 2) := mul_nonneg hn.le (by linarith)
    have h2 : 0 ≤ r * ((n : ℝ) - Real.log n ^ 2) := mul_nonneg hr0.le (by linarith)
    nlinarith [h1, h2]
  have hnr : 0 < (n : ℝ) + r := by linarith
  calc ℓ + 1 < φ ^ 2 * Real.log n ^ 2 / (128 * s) := hT11
    _ ≤ (n : ℝ) / 2 * (φ ^ 2 * r / (16 * s) / (2 * ((n : ℝ) + r))) := by
        have e : (n : ℝ) / 2 * (φ ^ 2 * r / (16 * s) / (2 * ((n : ℝ) + r)))
            = φ ^ 2 * ((n : ℝ) * r) / (64 * s * ((n : ℝ) + r)) := by
          generalize (n : ℝ) + r = Y
          ring
        rw [e, div_le_div_iff₀ (by linarith) (mul_pos (by linarith) hnr)]
        have := mul_le_mul_of_nonneg_left hmin (mul_nonneg hφ2.le (by linarith) : (0 : ℝ) ≤ φ ^ 2 * (64 * s))
        nlinarith [this]
    _ ≤ (n : ℝ) / 2 * (max 0 (a - τ - ρ) ^ 2 / (1 + εd)
          / ((n : ℝ) + r + Real.sqrt n * Real.log n + 2 * Real.sqrt r * τ + 3 * cy)) := by
        apply mul_le_mul_of_nonneg_left _ (by positivity)
        exact div_le_div₀ (le_trans hq0 hnum) hnum hden_pos hden

/-! ## 2. The deterministic sequences and the inequalities that (C.4)–(C.9) use for `n ≥ n_C` -/

/-- `ℓ_n = log(p √n)` (raw `p`). -/
def ellC (tr : TruthSeq) (n : ℕ) : ℝ := Real.log ((tr.p n : ℝ) * Real.sqrt n)

/-- `τ_n = √(2 log(2|𝒬|) + 2 log log n)`, `𝒬 = Qidx S₀ 16` ((C.4)(d)). -/
def tauC (tr : TruthSeq) (n : ℕ) : ℝ := Real.sqrt (tauSq (Qidx (tr.S0 n) 16).card n)

/-- `λ = φ² − (s + 16) ε_n`. -/
def lamC (tr : TruthSeq) (s : ℕ) (L φ : ℝ) (n : ℕ) : ℝ := lamD φ s 16 (epsD tr L n)

/-- `ϱ_n` at `λ`. -/
def rhoC (tr : TruthSeq) (s : ℕ) (L κbar φ : ℝ) (n : ℕ) : ℝ := rhoD (cyD s κbar φ) (lamC tr s L φ n) n

/-- `ε_d` at `λ`. -/
def edC (tr : TruthSeq) (s : ℕ) (L φ : ℝ) (n : ℕ) : ℝ := epsDd (lamC tr s L φ n) n

/-- `1 − ε₁`. -/
def oC (tr : TruthSeq) (s : ℕ) (L φ : ℝ) (n : ℕ) : ℝ := oneMinusEps1 φ s 16 (epsD tr L n) n

/-- **The deterministic inequalities that (C.4)–(C.9) use "for `n ≥ n_C`", at one `n`** (they involve only `n`, the
sequences `ℓ_n`, `ε_n`, `τ_n` and the fixed constants; (C.10) only fixes the index from which they hold). Throughout:
`ncond`, `ell_ge`, `tau_le` (with the nonnegativity facts `rho_nonneg`, `ed_nonneg`); case (C.8): `t4` (amplitude gap),
`t5` (gain factor and strict improvement, merged); case (C.9): `t6`–`t11`. -/
structure Tests (tr : TruthSeq) (s : ℕ) (L κbar φ Cβ : ℝ) (n : ℕ) : Prop where
  ncond : NCond s 16 φ (epsD tr L n) n
  ell_ge : 1 ≤ ellC tr n
  tau_le : tauC tr n ≤ Real.sqrt (2 * 16 * ellC tr n)
  rho_nonneg : 0 ≤ rhoC tr s L κbar φ n
  ed_nonneg : 0 ≤ edC tr s L φ n
  t4 : φ * Cβ * (1 - oC tr s L φ n) + rhoC tr s L κbar φ n ≤ (φ * Cβ - Ccert) / 2
  t5 : (1 + edC tr s L φ n) * ((n : ℝ) + Real.log n ^ 2 + Real.sqrt n * Real.log n
        + 2 * Real.log n * Real.sqrt (2 * 16 * ellC tr n) + 3 * cyD s κbar φ) * (ellC tr n + 1)
        < (n : ℝ) * ellC tr n * (Real.sqrt 2 + (φ * Cβ - Ccert) / 2) ^ 2 / 2
  t6 : edC tr s L φ n ≤ 1
  t7 : 4 * (tauC tr n + rhoC tr s L κbar φ n) ^ 2 ≤ φ ^ 2 * Real.log n ^ 2 / (2 * s)
  t8 : 2 * tauC tr n ≤ Real.log n
  t9 : Real.sqrt n * Real.log n + 3 * cyD s κbar φ ≤ n
  t10 : Real.log n ^ 2 ≤ n
  t11 : ellC tr n + 1 < φ ^ 2 * Real.log n ^ 2 / (128 * s)

/-! ### Eventual bounds -/

lemma ev_log_ge (C : ℝ) : ∀ᶠ n : ℕ in atTop, C ≤ Real.log n :=
  (Real.tendsto_log_atTop.comp tendsto_natCast_atTop_atTop).eventually_ge_atTop C

lemma ev_sub_mul {a : ℝ} (ha : 0 < a) (C : ℝ) : ∀ᶠ n : ℕ in atTop, C ≤ ((n : ℝ) - 1) * a := by
  filter_upwards [tendsto_natCast_atTop_atTop.eventually_ge_atTop (C / a + 1)] with n hn
  have h : C / a ≤ (n : ℝ) - 1 := by linarith
  exact (div_le_iff₀ ha).1 h

lemma ev_logsq_le {δ : ℝ} (hδ : 0 < δ) : ∀ᶠ n : ℕ in atTop, Real.log n ^ 2 ≤ δ * n := by
  have ht := (Real.tendsto_pow_log_div_mul_add_atTop 1 0 2 one_ne_zero).comp tendsto_natCast_atTop_atTop
  filter_upwards [ht.eventually (Iio_mem_nhds hδ), eventually_ge_atTop 1] with m hm h1
  have hm1 : (0 : ℝ) < m := by exact_mod_cast h1
  simp only [Function.comp_apply, one_mul, add_zero] at hm
  rw [div_lt_iff₀ hm1] at hm
  exact hm.le

lemma ev_logsq_le' {a C : ℝ} (ha : 0 < a) (hC : 0 < C) :
    ∀ᶠ n : ℕ in atTop, C * Real.log n ^ 2 ≤ a * n := by
  filter_upwards [ev_logsq_le (div_pos ha hC)] with n h
  rw [div_mul_eq_mul_div, le_div_iff₀ hC] at h
  linarith

lemma ev_log_le_sqrt {δ : ℝ} (hδ : 0 < δ) : ∀ᶠ n : ℕ in atTop, Real.log n ≤ δ * Real.sqrt n := by
  filter_upwards [ev_logsq_le (pow_pos hδ 2), eventually_ge_atTop 1] with m hm h1
  have hm1 : (1 : ℝ) ≤ m := by exact_mod_cast h1
  have hL0 : 0 ≤ Real.log m := Real.log_nonneg hm1
  calc Real.log m = Real.sqrt (Real.log m ^ 2) := (Real.sqrt_sq hL0).symm
    _ ≤ Real.sqrt (δ ^ 2 * m) := Real.sqrt_le_sqrt hm
    _ = δ * Real.sqrt m := by rw [Real.sqrt_mul (sq_nonneg δ), Real.sqrt_sq hδ.le]

/-- `1 − ε₁ → 1`. -/
lemma tendsto_oC (tr : TruthSeq) {A : ℝ} (hA3 : Dimension tr A) (s : ℕ) (L φ : ℝ) :
    Tendsto (oC tr s L φ) atTop (𝓝 1) := by
  have hε := tendsto_epsD tr hA3 L
  have h1 : Tendsto (fun n => 1 - ((s : ℝ) + ((16 : ℕ) : ℝ)) * epsD tr L n / φ ^ 2) atTop
      (𝓝 (1 - ((s : ℝ) + ((16 : ℕ) : ℝ)) * 0 / φ ^ 2)) :=
    tendsto_const_nhds.sub ((tendsto_const_nhds.mul hε).div_const _)
  have h2 : Tendsto (fun n => Real.sqrt (1 - epsD tr L n)) atTop (𝓝 (Real.sqrt (1 - 0))) :=
    (tendsto_const_nhds.sub hε).sqrt
  have h3' : Tendsto (fun n : ℕ => 1 - 1 / (n : ℝ)) atTop (𝓝 (1 - 0)) :=
    tendsto_const_nhds.sub tendsto_one_div_atTop_nhds_zero_nat
  have h3e : (fun n : ℕ => 1 - 1 / (n : ℝ)) =ᶠ[atTop] fun n : ℕ => ((n : ℝ) - 1) / n := by
    filter_upwards [eventually_ge_atTop 1] with n hn
    have hn0 : (n : ℝ) ≠ 0 := by
      have : (1 : ℝ) ≤ n := by exact_mod_cast hn
      linarith
    rw [eq_div_iff hn0, sub_mul, one_div, inv_mul_cancel₀ hn0, one_mul]
  have h3 : Tendsto (fun n : ℕ => Real.sqrt (((n : ℝ) - 1) / n)) atTop (𝓝 (Real.sqrt (1 - 0))) :=
    (h3'.congr' h3e).sqrt
  have h := (h1.mul h2).mul h3
  have e : (1 - ((s : ℝ) + ((16 : ℕ) : ℝ)) * 0 / φ ^ 2) * Real.sqrt (1 - 0) * Real.sqrt (1 - 0) = 1 := by
    simp
  rw [e] at h
  exact h

/-! ### The tests at one `n`, from elementary facts (pure real arithmetic) -/

/-- Test `t5` (gain factor, case (C.8)). -/
lemma t5_real {n : ℕ} {ℓ εd cy δ c A : ℝ} (hn0 : 0 < (n : ℝ)) (hLg0 : 0 ≤ Real.log n) (hℓ1 : 1 ≤ ℓ)
    (hℓlo : Real.log n / 2 ≤ ℓ) (hℓhi : ℓ ≤ (A + 1 / 2) * Real.log n) (hεd : εd ≤ δ)
    (hδ0 : 0 < δ) (hδ3 : (1 + δ) ^ 3 < c ^ 2 / 2) (hcy : 0 ≤ cy) (h64 : 1 ≤ 64 * (A + 1 / 2))
    (hlq2 : 64 * (A + 1 / 2) * Real.log n ^ 2 ≤ δ / 4 * n) (hlsδ : Real.log n ≤ δ / 4 * Real.sqrt n)
    (hncy : 3 * cy ≤ ((n : ℝ) - 1) * (δ / 4)) (hLδ : 2 ≤ Real.log n * δ) :
    (1 + εd) * ((n : ℝ) + Real.log n ^ 2 + Real.sqrt n * Real.log n
      + 2 * Real.log n * Real.sqrt (2 * 16 * ℓ) + 3 * cy) * (ℓ + 1) < (n : ℝ) * ℓ * c ^ 2 / 2 := by
  have hD8 : (n : ℝ) + Real.log n ^ 2 + Real.sqrt n * Real.log n
      + 2 * Real.log n * Real.sqrt (2 * 16 * ℓ) + 3 * cy ≤ (1 + δ) * n := by
    have a1 : Real.log (n : ℝ) ^ 2 ≤ δ / 4 * n := by
      have := mul_le_mul_of_nonneg_right h64 (sq_nonneg (Real.log (n : ℝ)))
      linarith
    have a2 : Real.sqrt n * Real.log n ≤ δ / 4 * n := by
      calc Real.sqrt n * Real.log n ≤ Real.sqrt n * (δ / 4 * Real.sqrt n) :=
            mul_le_mul_of_nonneg_left hlsδ (Real.sqrt_nonneg _)
        _ = δ / 4 * (Real.sqrt n * Real.sqrt n) := by ring
        _ = δ / 4 * n := by rw [Real.mul_self_sqrt hn0.le]
    have a3 : 2 * Real.log n * Real.sqrt (2 * 16 * ℓ) ≤ δ / 4 * n := by
      have hx : 1 ≤ 2 * 16 * ℓ := by linarith
      have hsq : Real.sqrt (2 * 16 * ℓ) ≤ 2 * 16 * ℓ :=
        (Real.sqrt_le_left (by linarith)).2 (by rw [sq]; exact le_mul_of_one_le_right (by linarith) hx)
      have b1 : 2 * Real.log n * Real.sqrt (2 * 16 * ℓ)
          ≤ 2 * Real.log n * (2 * 16 * ((A + 1 / 2) * Real.log n)) := by
        apply mul_le_mul_of_nonneg_left _ (by linarith)
        exact le_trans hsq (mul_le_mul_of_nonneg_left hℓhi (by norm_num))
      have e : 2 * Real.log n * (2 * 16 * ((A + 1 / 2) * Real.log n))
          = 64 * (A + 1 / 2) * Real.log n ^ 2 := by ring
      rw [e] at b1
      exact le_trans b1 hlq2
    have a4 : 3 * cy ≤ δ / 4 * n := by
      have h4 : ((n : ℝ) - 1) * (δ / 4) ≤ (n : ℝ) * (δ / 4) :=
        mul_le_mul_of_nonneg_right (by linarith) (by linarith)
      linarith
    have e : (1 + δ) * (n : ℝ) = n + 4 * (δ / 4 * n) := by ring
    rw [e]
    linarith
  have hℓ' : ℓ + 1 ≤ (1 + δ) * ℓ := by
    have h3 := mul_le_mul_of_nonneg_left hℓlo hδ0.le
    linarith
  have hD80 : 0 ≤ (n : ℝ) + Real.log n ^ 2 + Real.sqrt n * Real.log n
      + 2 * Real.log n * Real.sqrt (2 * 16 * ℓ) + 3 * cy := by
    have := mul_nonneg (Real.sqrt_nonneg (n : ℝ)) hLg0
    have := mul_nonneg (mul_nonneg (by norm_num : (0 : ℝ) ≤ 2) hLg0) (Real.sqrt_nonneg (2 * 16 * ℓ))
    have := sq_nonneg (Real.log (n : ℝ))
    linarith
  have s1 := mul_le_mul (by linarith : 1 + εd ≤ 1 + δ) hD8 hD80 (by linarith)
  have s2 := mul_le_mul s1 hℓ' (by linarith) (mul_nonneg (by linarith) (mul_nonneg (by linarith) hn0.le))
  have s3 : (1 + δ) * ((1 + δ) * n) * ((1 + δ) * ℓ) = (1 + δ) ^ 3 * ((n : ℝ) * ℓ) := by ring
  have s4 : (1 + δ) ^ 3 * ((n : ℝ) * ℓ) < c ^ 2 / 2 * ((n : ℝ) * ℓ) :=
    mul_lt_mul_of_pos_right hδ3 (mul_pos hn0 (by linarith))
  calc _ ≤ (1 + δ) * ((1 + δ) * n) * ((1 + δ) * ℓ) := s2
    _ = (1 + δ) ^ 3 * ((n : ℝ) * ℓ) := s3
    _ < c ^ 2 / 2 * ((n : ℝ) * ℓ) := s4
    _ = (n : ℝ) * ℓ * c ^ 2 / 2 := by ring

/-- Test `t7` (half amplitude, case (C.9)). -/
lemma t7_real {Lg τ ρ ℓ A φ s : ℝ} (hτsq : τ ^ 2 ≤ 2 * 16 * ℓ) (hℓhi : ℓ ≤ (A + 1 / 2) * Lg)
    (hρ0 : 0 ≤ ρ) (hρ1 : ρ ≤ 1) (hL1 : 1 ≤ Lg) (hφ2 : 0 < φ ^ 2) (hs0 : 0 < s)
    (hL7 : 2 * s * (256 * (A + 1 / 2) + 8) / φ ^ 2 ≤ Lg) :
    4 * (τ + ρ) ^ 2 ≤ φ ^ 2 * Lg ^ 2 / (2 * s) := by
  have h1 : (τ + ρ) ^ 2 ≤ 2 * τ ^ 2 + 2 * ρ ^ 2 := by linarith [sq_nonneg (τ - ρ)]
  have h2 : ρ ^ 2 ≤ 1 := pow_le_one₀ hρ0 hρ1
  have h4 : 4 * (τ + ρ) ^ 2 ≤ (256 * (A + 1 / 2) + 8) * Lg := by linarith
  have h5 : 256 * (A + 1 / 2) + 8 ≤ φ ^ 2 * Lg / (2 * s) := by
    rw [le_div_iff₀ (by linarith)]
    rw [div_le_iff₀ hφ2] at hL7
    linarith
  calc 4 * (τ + ρ) ^ 2 ≤ (256 * (A + 1 / 2) + 8) * Lg := h4
    _ ≤ φ ^ 2 * Lg / (2 * s) * Lg := mul_le_mul_of_nonneg_right h5 (by linarith)
    _ = φ ^ 2 * Lg ^ 2 / (2 * s) := by ring

/-- Test `t8` (cross term, case (C.9)). -/
lemma t8_real {Lg τ ℓ A : ℝ} (hτ0 : 0 ≤ τ) (hτsq : τ ^ 2 ≤ 2 * 16 * ℓ) (hℓhi : ℓ ≤ (A + 1 / 2) * Lg)
    (hLg0 : 0 ≤ Lg) (hLA : 128 * (A + 1 / 2) ≤ Lg) : 2 * τ ≤ Lg := by
  have hh := mul_le_mul_of_nonneg_right hLA hLg0
  have h : (2 * τ) ^ 2 ≤ Lg ^ 2 := by linarith
  exact (pow_le_pow_iff_left₀ (by linarith) hLg0 two_ne_zero).1 h

/-- Test `t11` (price, case (C.9)). -/
lemma t11_real {Lg ℓ A φ s : ℝ} (hℓhi : ℓ ≤ (A + 1 / 2) * Lg) (hL16 : 16 ≤ Lg) (hφ2 : 0 < φ ^ 2)
    (hs0 : 0 < s) (hL11 : 128 * s * (A + 1 / 2 + 2) / φ ^ 2 ≤ Lg) :
    ℓ + 1 < φ ^ 2 * Lg ^ 2 / (128 * s) := by
  rw [lt_div_iff₀ (by linarith)]
  have h1 : 128 * s * (A + 1 / 2 + 2) ≤ Lg * φ ^ 2 := (div_le_iff₀ hφ2).1 hL11
  have h2 := mul_le_mul_of_nonneg_left h1 (by linarith : (0 : ℝ) ≤ Lg)
  have h3 := mul_le_mul_of_nonneg_right hℓhi (by linarith : (0 : ℝ) ≤ 128 * s)
  have h4 := mul_le_mul_of_nonneg_left hL16 hs0.le
  linarith

/-- `√n log n ≤ n/2` from `log n ≤ √n/2`. -/
lemma sqrt_log_le {n : ℕ} {δ : ℝ} (hn0 : 0 ≤ (n : ℝ)) (h : Real.log n ≤ δ * Real.sqrt n) :
    Real.sqrt n * Real.log n ≤ δ * n := by
  calc Real.sqrt n * Real.log n ≤ Real.sqrt n * (δ * Real.sqrt n) :=
        mul_le_mul_of_nonneg_left h (Real.sqrt_nonneg _)
    _ = δ * (Real.sqrt n * Real.sqrt n) := by ring
    _ = δ * n := by rw [Real.mul_self_sqrt hn0]

/-- **The tests at one `n`** from the elementary facts that hold eventually. -/
theorem tests_at (tr : TruthSeq) {s : ℕ} {A L κbar φ Cβ : ℝ} (hA : 1 ≤ A) (hφ0 : 0 < φ) (hs : 1 ≤ s)
    (hA2 : Sparsity tr s) (hA3 : Dimension tr A) {η0 c δ ρ0 e0 : ℝ}
    (hη0 : η0 = φ * Cβ - Ccert) (hc : c = Real.sqrt 2 + η0 / 2) (hK0 : 0 < φ * Cβ) (hcy0 : 0 ≤ cyD s κbar φ)
    (hδ0 : 0 < δ) (hδ1 : δ ≤ 1) (hδ3 : (1 + δ) ^ 3 < c ^ 2 / 2)
    (hρ0a : ρ0 ≤ η0 / 4) (hρ0b : ρ0 ≤ 1)
    (he0a : e0 ≤ 1 / 2) (he0b : e0 ≤ φ ^ 2 / (2 * ((s : ℝ) + 16)))
    {n : ℕ} (hε : epsD tr L n < e0) (hon : 1 - η0 / (4 * (φ * Cβ)) < oC tr s L φ n)
    (hn3 : max 3 (2 * (s + 16)) ≤ n)
    (hls1 : Real.log n ≤ 1 * Real.sqrt n) (hlsδ : Real.log n ≤ δ / 4 * Real.sqrt n)
    (hls2 : Real.log n ≤ 1 / 2 * Real.sqrt n)
    (hlq2 : 64 * (A + 1 / 2) * Real.log n ^ 2 ≤ δ / 4 * n) (hlq3 : Real.log n ^ 2 ≤ 1 * n)
    (hL16 : 16 ≤ Real.log n) (hLq : 4 * Real.log (2 * ((s * 2 ^ s * (16 + 1) : ℕ) : ℝ) + 1) ≤ Real.log n)
    (hLδ : 2 / δ ≤ Real.log n) (hLA : 128 * (A + 1 / 2) ≤ Real.log n)
    (hL7 : 2 * s * (256 * (A + 1 / 2) + 8) / φ ^ 2 ≤ Real.log n)
    (hL11 : 128 * s * (A + 1 / 2 + 2) / φ ^ 2 ≤ Real.log n)
    (hn1 : 1 ≤ ((n : ℝ) - 1) * (φ ^ 2 / 2)) (hncy1 : 3 * cyD s κbar φ ≤ ((n : ℝ) - 1) * (δ / 4))
    (hncy2 : 3 * cyD s κbar φ ≤ ((n : ℝ) - 1) * (1 / 2)) (hned : 16 ≤ ((n : ℝ) - 1) * (δ * φ ^ 4))
    (hnρ : 2 * Real.sqrt 2 * Real.sqrt (cyD s κbar φ) ≤ ((n : ℝ) - 1) * (ρ0 * φ ^ 3)) :
    Tests tr s L κbar φ Cβ n := by
  have hs' : (1 : ℝ) ≤ s := by exact_mod_cast hs
  have hs0 : (0 : ℝ) < s := by linarith
  have hφ2 : 0 < φ ^ 2 := pow_pos hφ0 2
  have hn3' : 3 ≤ n := le_trans (le_max_left _ _) hn3
  have hn2s : 2 * (s + 16) ≤ n := le_trans (le_max_right _ _) hn3
  have hnR : (3 : ℝ) ≤ n := by exact_mod_cast hn3'
  have hn0 : (0 : ℝ) < n := by linarith
  have hLg0 : 0 ≤ Real.log (n : ℝ) := by linarith
  -- test `ncond`: `NCond`
  have hε1 : epsD tr L n ≤ 1 / 2 := le_trans hε.le he0a
  have hε2 : ((s : ℝ) + 16) * epsD tr L n ≤ φ ^ 2 / 2 := by
    have h := le_trans hε.le he0b
    rw [le_div_iff₀ (by positivity)] at h
    linarith
  have hN : NCond s 16 φ (epsD tr L n) n := by
    refine ⟨hn3', hε1, ?_, hn2s, by rw [one_mul] at hls1; exact hls1, by linarith⟩
    push_cast
    exact hε2
  have hlam := lamD_ge_half hN
  have hlam0 : 0 < lamD φ s 16 (epsD tr L n) := lt_of_lt_of_le (div_pos hφ2 two_pos) hlam
  -- `ℓ_n`
  obtain ⟨hp2, hpA⟩ := hA3.bounds n (by omega)
  have hp1 : 1 ≤ tr.p n := by omega
  have hℓlo : Real.log (n : ℝ) / 2 ≤ ellC tr n := ell_ge_half (by omega) hp1
  have hℓhi : ellC tr n ≤ (A + 1 / 2) * Real.log (n : ℝ) := ell_le (by omega) hp1 hpA
  have hℓ1 : 1 ≤ ellC tr n := by linarith
  -- `τ_n`
  have htsq : tauSq (Qidx (tr.S0 n) 16).card n ≤ 2 * 16 * ellC tr n := by
    have h := tauSq_le (u := 16) (s := s) (by norm_num) hp1 (card_Qidx_le (hA2.card_S0_le n) 16 hp1)
      hL16 hLq
    have h16 : ((16 : ℕ) : ℝ) = 16 := by norm_num
    rw [h16] at h
    exact h
  have hτ0 : 0 ≤ tauC tr n := Real.sqrt_nonneg _
  have hτle : tauC tr n ≤ Real.sqrt (2 * 16 * ellC tr n) := Real.sqrt_le_sqrt htsq
  have hτsq : tauC tr n ^ 2 ≤ 2 * 16 * ellC tr n := by
    have := pow_le_pow_left₀ hτ0 hτle 2
    rwa [Real.sq_sqrt (by linarith)] at this
  -- `ϱ_n`
  have hρnn : 0 ≤ rhoC tr s L κbar φ n := by
    unfold rhoC rhoD lamC
    apply div_nonneg (Real.sqrt_nonneg _)
    apply mul_nonneg (mul_nonneg hlam0.le (Real.sqrt_nonneg _))
    linarith
  have hρle : rhoC tr s L κbar φ n ≤ ρ0 := by
    have h := rhoD_le (cy := cyD s κbar φ) (by omega : 2 ≤ n) hφ0 hlam
    have hden : 0 < φ ^ 3 * ((n : ℝ) - 1) := mul_pos (pow_pos hφ0 3) (by linarith)
    calc rhoC tr s L κbar φ n
        ≤ 2 * Real.sqrt 2 * Real.sqrt (cyD s κbar φ) / (φ ^ 3 * ((n : ℝ) - 1)) := h
      _ ≤ ρ0 := by
        rw [div_le_iff₀ hden]
        linarith
  -- `ε_d`
  have hed0 : 0 ≤ edC tr s L φ n := by unfold edC epsDd; positivity
  have hedδ : edC tr s L φ n ≤ δ := by
    have h := epsDd_le (by omega : 1 ≤ n) hφ0 hlam
    have hden : 0 < (n : ℝ) * φ ^ 4 := mul_pos hn0 (pow_pos hφ0 4)
    have hd4 : 0 ≤ δ * φ ^ 4 := mul_nonneg hδ0.le (pow_pos hφ0 4).le
    have h1 : ((n : ℝ) - 1) * (δ * φ ^ 4) ≤ (n : ℝ) * (δ * φ ^ 4) :=
      mul_le_mul_of_nonneg_right (by linarith) hd4
    calc edC tr s L φ n ≤ 16 / ((n : ℝ) * φ ^ 4) := h
      _ ≤ δ := by
        rw [div_le_iff₀ hden]
        have e : (n : ℝ) * (δ * φ ^ 4) = δ * ((n : ℝ) * φ ^ 4) := by ring
        linarith
  -- t4
  have ht4 : φ * Cβ * (1 - oC tr s L φ n) + rhoC tr s L κbar φ n ≤ η0 / 2 := by
    have h1 : φ * Cβ * (1 - oC tr s L φ n) ≤ η0 / 4 := by
      have h0 : 1 - oC tr s L φ n ≤ η0 / (4 * (φ * Cβ)) := by linarith
      have h2 := mul_le_mul_of_nonneg_left h0 hK0.le
      rwa [mul_div_assoc', mul_comm (φ * Cβ) η0, mul_div_mul_right _ _ hK0.ne'] at h2
    linarith
  -- t5
  have ht5 := t5_real (εd := edC tr s L φ n) (c := c) hn0 hLg0 hℓ1 hℓlo hℓhi hedδ hδ0 hδ3 hcy0
    (by linarith) hlq2 hlsδ hncy1 ((div_le_iff₀ hδ0).1 hLδ)
  exact
    { ncond := hN
      ell_ge := hℓ1
      tau_le := hτle
      rho_nonneg := hρnn
      ed_nonneg := hed0
      t4 := by rw [← hη0]; exact ht4
      t5 := by rw [← hη0, ← hc]; exact ht5
      t6 := le_trans hedδ hδ1
      t7 := t7_real hτsq hℓhi hρnn (le_trans hρle hρ0b) (by linarith) hφ2 hs0 hL7
      t8 := t8_real hτ0 hτsq hℓhi hLg0 hLA
      t9 := by
        have := sqrt_log_le hn0.le hls2
        linarith
      t10 := by linarith
      t11 := t11_real hℓhi hL16 hφ2 hs0 hL11 }

/-- **(C.10) The deterministic index `n_C`.** Every inequality of `Tests` holds eventually. -/
theorem tests_eventually (tr : TruthSeq) {s : ℕ} {A L κbar φ Cβ : ℝ} (hA : 1 ≤ A) (hκ : 0 < κbar)
    (hφ0 : 0 < φ) (hs : 1 ≤ s) (hA2 : Sparsity tr s) (hA3 : Dimension tr A) (hη : 0 < φ * Cβ - Ccert) :
    ∀ᶠ n in atTop, Tests tr s L κbar φ Cβ n := by
  have hK0 : 0 < φ * Cβ := by
    have hCc : 0 < Ccert := by rw [Ccert_eq]; positivity
    linarith
  obtain ⟨η0, hη0⟩ : ∃ η0 : ℝ, η0 = φ * Cβ - Ccert := ⟨_, rfl⟩
  have hη' : 0 < η0 := by rw [hη0]; exact hη
  obtain ⟨c, hc⟩ : ∃ c : ℝ, c = Real.sqrt 2 + η0 / 2 := ⟨_, rfl⟩
  have hg0 : 0 < c ^ 2 / 2 - 1 := by
    have hs2 := Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
    have e : c ^ 2 = Real.sqrt 2 ^ 2 + Real.sqrt 2 * η0 + η0 ^ 2 / 4 := by rw [hc]; ring
    have h1 : 0 < η0 ^ 2 := pow_pos hη' 2
    have h2 : 0 ≤ Real.sqrt 2 * η0 := mul_nonneg (Real.sqrt_nonneg 2) hη'.le
    rw [e, hs2]
    linarith
  obtain ⟨δ, hδ0, hδ1, hδg⟩ : ∃ δ : ℝ, 0 < δ ∧ δ ≤ 1 ∧ δ ≤ (c ^ 2 / 2 - 1) / 8 :=
    ⟨min 1 ((c ^ 2 / 2 - 1) / 8), lt_min one_pos (by linarith), min_le_left _ _, min_le_right _ _⟩
  have hδ3 : (1 + δ) ^ 3 < c ^ 2 / 2 := by
    have h2 : δ ^ 2 ≤ δ := pow_le_of_le_one hδ0.le hδ1 two_ne_zero
    have h3 : δ ^ 3 ≤ δ := pow_le_of_le_one hδ0.le hδ1 (by norm_num)
    have e : (1 + δ) ^ 3 = 1 + 3 * δ + 3 * δ ^ 2 + δ ^ 3 := by ring
    rw [e]
    linarith
  have hcy0 : 0 ≤ cyD s κbar φ := by
    unfold cyD
    have : 0 ≤ 4 * (s : ℝ) * κbar / φ ^ 2 :=
      div_nonneg (mul_nonneg (by positivity) hκ.le) (sq_nonneg φ)
    linarith
  have hAh0 : 0 < A + 1 / 2 := by linarith
  obtain ⟨ρ0, hρ00, hρ0a, hρ0b⟩ : ∃ ρ0 : ℝ, 0 < ρ0 ∧ ρ0 ≤ η0 / 4 ∧ ρ0 ≤ 1 :=
    ⟨min (η0 / 4) 1, lt_min (by linarith) one_pos, min_le_left _ _, min_le_right _ _⟩
  have hφ2 : 0 < φ ^ 2 := pow_pos hφ0 2
  obtain ⟨e0, he00, he0a, he0b⟩ :
      ∃ e0 : ℝ, 0 < e0 ∧ e0 ≤ 1 / 2 ∧ e0 ≤ φ ^ 2 / (2 * ((s : ℝ) + 16)) :=
    ⟨min (1 / 2) (φ ^ 2 / (2 * ((s : ℝ) + 16))), lt_min (by norm_num) (div_pos hφ2 (by positivity)),
      min_le_left _ _, min_le_right _ _⟩
  have hεev : ∀ᶠ n in atTop, epsD tr L n < e0 :=
    (tendsto_epsD tr hA3 L).eventually (Iio_mem_nhds he00)
  have hoev : ∀ᶠ n in atTop, 1 - η0 / (4 * (φ * Cβ)) < oC tr s L φ n := by
    have : 0 < η0 / (4 * (φ * Cβ)) := div_pos hη' (by linarith)
    exact (tendsto_oC tr hA3 s L φ).eventually (lt_mem_nhds (by linarith))
  filter_upwards [hεev, hoev, eventually_ge_atTop (max 3 (2 * (s + 16))),
    ev_log_le_sqrt (δ := 1) one_pos, ev_log_le_sqrt (δ := δ / 4) (by linarith),
    ev_log_le_sqrt (δ := 1 / 2) (by norm_num),
    ev_logsq_le' (a := δ / 4) (C := 64 * (A + 1 / 2)) (by linarith) (by linarith),
    ev_logsq_le (δ := 1) one_pos,
    ev_log_ge 16, ev_log_ge (4 * Real.log (2 * ((s * 2 ^ s * (16 + 1) : ℕ) : ℝ) + 1)),
    ev_log_ge (2 / δ), ev_log_ge (128 * (A + 1 / 2)),
    ev_log_ge (2 * s * (256 * (A + 1 / 2) + 8) / φ ^ 2),
    ev_log_ge (128 * s * (A + 1 / 2 + 2) / φ ^ 2),
    ev_sub_mul (a := φ ^ 2 / 2) (div_pos hφ2 two_pos) 1,
    ev_sub_mul (a := δ / 4) (by linarith) (3 * cyD s κbar φ),
    ev_sub_mul (a := 1 / 2) (by norm_num) (3 * cyD s κbar φ),
    ev_sub_mul (a := δ * φ ^ 4) (mul_pos hδ0 (pow_pos hφ0 4)) 16,
    ev_sub_mul (a := ρ0 * φ ^ 3) (mul_pos hρ00 (pow_pos hφ0 3)) (2 * Real.sqrt 2 * Real.sqrt (cyD s κbar φ))]
    with n hε hon hn3 hls1 hlsδ hls2 hlq2 hlq3 hL16 hLq hLδ hLA hL7 hL11 hn1 hncy1 hncy2 hned hnρ
  exact tests_at tr hA hφ0 hs hA2 hA3 hη0 hc hK0 hcy0 hδ0 hδ1 hδ3 hρ0a hρ0b he0a he0b hε hon hn3
    hls1 hlsδ hls2 hlq2 hlq3 hL16 hLq hLδ hLA hL7 hL11 hn1 hncy1 hncy2 hned hnρ

/-! ## 3. Lemma `A7:improve`, deterministic part: (C.8), (C.9) on the good data -/

/-- **Lemma `A7:improve` (deterministic part).** On `GoodData` at an `n` where `Tests` and A7′(b)
hold, every `S` with `|S \ S₀| ≤ 16` and `S ⊉ S₀` is not add-stationary: the `j*` of (C.7) is a feasible strictly
improving addition. -/
theorem not_addStationary_of_good {tr : TruthSeq} {s : ℕ} {L κbar φ Cβ : ℝ} {n : ℕ}
    (hT : Tests tr s L κbar φ Cβ n) (hη : 0 < φ * Cβ - Ccert) (hβ : BetaMinAt tr φ Cβ n)
    {D : Data n (tr.p n)} (hG : GoodData tr φ s 16 (epsD tr L n) (tauC tr n) κbar n D)
    {S : Finset (Fin (tr.p n))} (hSu : (S \ tr.S0 n).card ≤ 16) (hS0 : ¬ tr.S0 n ⊆ S) :
    ¬ AddStationary D S := by
  intro hAS
  have hN := hT.ncond
  obtain ⟨j, hj, hjS, hamp1, hamp2⟩ := hG.exists_jstar_beta hN hβ hSu hS0
  have hins := hG.insert_mem_Omega hN hSu hj hjS
  have hε1 : epsD tr L n < 1 := by have := hN.2.1; linarith
  have hpret : pret D = tr.p n := designEvent_pret hG.design hε1
  have hfit := hG.fitGain_ge hN hSu hS0 hj hjS
  have hn3 : (3 : ℝ) ≤ n := by exact_mod_cast hN.1
  have hn0 : (0 : ℝ) < n := by linarith
  have hLg : 0 ≤ Real.log (n : ℝ) := Real.log_nonneg (by linarith)
  have hcy := hG.cyD_pos
  have hr0 : 0 ≤ rS tr D S := by
    unfold rS
    simp only [dotProduct]
    exact Finset.sum_nonneg fun i _ => mul_self_nonneg _
  have hs1 : (1 : ℝ) ≤ s := by exact_mod_cast le_trans hG.one_le_card hG.card_le
  have hgain : Real.log ((pret D : ℝ) * Real.sqrt n) + 1
      < (n : ℝ) / 2 * (deltaIns D S j / (2 * b0 + QS D S)) := by
    rw [hpret]
    refine lt_of_lt_of_le ?_ hfit
    by_cases hr : rS tr D S ≤ Real.log n ^ 2
    · -- (C.8)
      exact gain_C8 (ℓ := ellC tr n) (o := oC tr s L φ n) (K := φ * Cβ) hn0 hT.ell_ge
        (Real.sqrt_nonneg _) hT.tau_le hT.rho_nonneg hT.ed_nonneg hcy.le hr0 hr hLg rfl hη hamp1 hT.t4 hT.t5
    · -- (C.9)
      exact gain_C9 (ℓ := ellC tr n) hn0 (by linarith : (0 : ℝ) < s) (Real.sqrt_nonneg _)
        hT.rho_nonneg hT.ed_nonneg hT.t6 hG.φ_pos (lamD_ge_half hN) hcy.le (lt_of_not_ge hr) hLg hamp2
        hT.t7 hT.t8 hT.t9 hT.t10 hT.t11
  have hlt := gamma_lt_gamma_insert D hjS hins hgain
  exact absurd (hAS j hjS hins) (not_le.2 hlt)

/-! ## 4. Probability of the good event ((C.4), (C.10)) -/

/-- **(C.4), (C.10) last sentence.** For `n ≥ max{n_D, n₁₆}`, where `log n ≥ 16` from `n₁₆` on, the good
data fail with probability at most `4/n + 2/log² n + 2/log n` (outer measure). The paper's onset is `n_D`; the extra
condition comes from the tail bound `eta_norm_tail`. -/
theorem bad_prob (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))) {s : ℕ} {A L κbar φ : ℝ}
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (hA1 : GaussianLinearModel tr P) (hA2 : Sparsity tr s)
    (hs0 : ∀ n, 1 ≤ (tr.S0 n).card) (hA3 : Dimension tr A) (hA4 : SubGaussian tr L)
    (hA6 : BoundedSNR tr κbar) (hfloor : WindowFloor tr φ fun _ => uCap) :
    ∃ nG : ℕ, ∀ n : ℕ, nG ≤ n →
      P n {D | ¬ GoodData tr φ s 16 (epsD tr L n) (tauC tr n) κbar n D}
        ≤ ENNReal.ofReal (4 / n) + ENNReal.ofReal (2 / Real.log n ^ 2) + ENNReal.ofReal (2 / Real.log n) := by
  obtain ⟨nD, hnD3, hD⟩ := design_fixed_windows tr P hA1.law (w := 16) (φ := φ) hA2 hA3 hA4
    (fun n J hJ hc => hfloor n J hJ hc)
  obtain ⟨n16, hn16⟩ := Filter.eventually_atTop.1 (ev_log_ge 16)
  refine ⟨max nD n16, fun n hn => ?_⟩
  have hnD : nD ≤ n := le_trans (le_max_left _ _) hn
  have hL16 : 16 ≤ Real.log n := hn16 n (le_trans (le_max_right _ _) hn)
  have hn2 : 2 ≤ n := by omega
  obtain ⟨-, hdes⟩ := hD n hnD
  -- the deterministic fields
  have hfl0 : φ ^ 2 ≤ lambdaMin (corrMat tr n (tr.S0 n)) := by
    have h := hfloor n ∅ (Finset.disjoint_empty_left _) (by simp)
    rwa [Finset.union_empty] at h
  have hsnr : ∑ j ∈ tr.S0 n, tr.beff n j ^ 2 ≤ κbar / φ ^ 2 :=
    sum_beff_sq_le tr n hA6 (hA4.memLp_two n) (hA4.var_pos n) (hA1.σ_pos n) hφ0 hκ.le
      (Finset.card_pos.1 (hs0 n)) hfl0
  have hsub : {D | ¬ GoodData tr φ s 16 (epsD tr L n) (tauC tr n) κbar n D} ⊆
      (((designEvent tr φ s 16 (epsD tr L n) n)ᶜ ∪
        {D | (n : ℝ) + Real.sqrt n * Real.log n < etaVec tr n D ⬝ᵥ etaVec tr n D}) ∪
        {D | ∃ q ∈ Qidx (tr.S0 n) 16,
          Real.sqrt (tauSq (Qidx (tr.S0 n) 16).card n) < |hDir (designOf D) q.1 q.2 ⬝ᵥ etaVec tr n D| ∨
          Real.sqrt (tauSq (Qidx (tr.S0 n) 16).card n) < |gDir tr n (designOf D) q.1 ⬝ᵥ etaVec tr n D|}) ∪
        {D | IsConstVec (yraw D)} := by
    intro D hD
    by_contra hcon
    apply hD
    have h1 : D ∈ designEvent tr φ s 16 (epsD tr L n) n := by
      by_contra h
      exact hcon (Set.mem_union_left _ (Set.mem_union_left _ (Set.mem_union_left _ h)))
    have h2 : etaVec tr n D ⬝ᵥ etaVec tr n D ≤ (n : ℝ) + Real.sqrt n * Real.log n := by
      by_contra h
      exact hcon (Set.mem_union_left _ (Set.mem_union_left _ (Set.mem_union_right _ (lt_of_not_ge h))))
    have h3 : ∀ q ∈ Qidx (tr.S0 n) 16, |hDir (designOf D) q.1 q.2 ⬝ᵥ etaVec tr n D| ≤ tauC tr n ∧
        |gDir tr n (designOf D) q.1 ⬝ᵥ etaVec tr n D| ≤ tauC tr n := by
      intro q hq
      by_contra h
      apply hcon (Set.mem_union_left _ (Set.mem_union_right _ ⟨q, hq, ?_⟩))
      by_cases ha : |hDir (designOf D) q.1 q.2 ⬝ᵥ etaVec tr n D| ≤ tauC tr n
      · exact Or.inr (lt_of_not_ge fun hb => h ⟨ha, hb⟩)
      · exact Or.inl (lt_of_not_ge ha)
    have h4 : ¬ IsConstVec (yraw D) := fun h => hcon (Set.mem_union_right _ h)
    exact
      { design := h1
        eta_sq := h2
        dirs := h3
        sy_ne := (LX.ssd_pos_of_nonconst hn2 h4).ne'
        σ_pos := hA1.σ_pos n
        card_le := hA2.card_S0_le n
        one_le_card := hs0 n
        snr := hsnr
        φ_pos := hφ0 }
  have hW : P n {D | IsConstVec (yraw D)} = 0 := const_null hA1 hn2
  have hB := eta_norm_tail hA1 hL16
  have hC := dirs_tail hA1 (by linarith : (1 : ℝ) ≤ Real.log n) (Qidx (tr.S0 n) 16)
  refine le_trans (measure_mono hsub) ?_
  refine le_trans (measure_union_le _ _) ?_
  rw [hW, add_zero]
  refine le_trans (measure_union_le _ _) ?_
  exact add_le_add (le_trans (measure_union_le _ _) (add_le_add hdes hB)) hC

end Imp

/-! ## 5. The display of C2(i) -/

/-- **Theorem 5, C2(i), the display** (`A7`, paragraph C2(i)): under the assumptions of `thm_bridge_C2i`, the probability
that some `S ∈ Ω` with `|S| ≤ 16` and `S ⊉ S₀` is add-stationary tends to zero. (For `n ≥ n_C` the event is
contained in the failure of the good event of Lemma `A7:improve`.) -/
theorem c2i_display (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))) (s : ℕ) (A L κbar φ Cβ : ℝ)
    (hA : 1 ≤ A) (_hL : 1 ≤ L) (hκ : 0 < κbar) (hφ0 : 0 < φ) (_hφ1 : φ ≤ 1)
    (hA1 : GaussianLinearModel tr P) (hA2 : Sparsity tr s) (hs0 : ∀ n, 1 ≤ (tr.S0 n).card)
    (hA3 : Dimension tr A) (hA4 : SubGaussian tr L) (hA6 : BoundedSNR tr κbar)
    (hfloor : WindowFloor tr φ fun _ => uCap) (hCβ : Ccert / φ < Cβ)
    (nβ : ℕ) (hβ : ∀ n : ℕ, nβ ≤ n → BetaMinAt tr φ Cβ n) :
    Tendsto (fun n => P n {D | ∃ S ∈ Omega D, S.card ≤ uCap ∧ ¬ tr.S0 n ⊆ S ∧ AddStationary D S})
      atTop (𝓝 0) := by
  have hs : 1 ≤ s := le_trans (hs0 0) (hA2.card_S0_le 0)
  have hη : 0 < φ * Cβ - Ccert := by
    have := (div_lt_iff₀ hφ0).1 hCβ
    linarith
  obtain ⟨nG, hG⟩ := Imp.bad_prob tr P hκ hφ0 hA1 hA2 hs0 hA3 hA4 hA6 hfloor
  obtain ⟨nT, hT⟩ := Filter.eventually_atTop.1 (Imp.tests_eventually tr (L := L) hA hκ hφ0 hs hA2 hA3 hη)
  have hLg : Tendsto (fun n : ℕ => Real.log n) atTop atTop :=
    Real.tendsto_log_atTop.comp tendsto_natCast_atTop_atTop
  have h1 : Tendsto (fun n : ℕ => (4 : ℝ) / n) atTop (𝓝 0) := tendsto_const_div_atTop_nhds_zero_nat 4
  have h2 : Tendsto (fun n : ℕ => (2 : ℝ) / Real.log n ^ 2) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop ((tendsto_pow_atTop two_ne_zero).comp hLg)
  have h3 : Tendsto (fun n : ℕ => (2 : ℝ) / Real.log n) atTop (𝓝 0) := tendsto_const_nhds.div_atTop hLg
  have hlim := ((ENNReal.tendsto_ofReal h1).add (ENNReal.tendsto_ofReal h2)).add (ENNReal.tendsto_ofReal h3)
  rw [ENNReal.ofReal_zero, add_zero, add_zero] at hlim
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hlim
    (Eventually.of_forall fun n => by simp) ?_
  filter_upwards [eventually_ge_atTop (max nG (max nT nβ))] with n hn
  have hnG : nG ≤ n := le_trans (le_max_left _ _) hn
  have hnT : nT ≤ n := le_trans (le_trans (le_max_left _ _) (le_max_right _ _)) hn
  have hnβ : nβ ≤ n := le_trans (le_trans (le_max_right _ _) (le_max_right _ _)) hn
  refine le_trans (measure_mono fun D hD => ?_) (hG n hnG)
  obtain ⟨S, -, hcard, hS0, hAS⟩ := hD
  show ¬ GoodData tr φ s 16 (epsD tr L n) (Imp.tauC tr n) κbar n D
  intro hGood
  exact Imp.not_addStationary_of_good (hT n hnT) hη (hβ n hnβ) hGood
    (le_trans (Finset.card_le_card Finset.sdiff_subset) hcard) hS0 hAS

end T5

end SmcBvs
