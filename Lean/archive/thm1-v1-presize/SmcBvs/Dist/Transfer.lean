import Mathlib
import SmcBvs.Dist.Transfer.Comb
import SmcBvs.Dist.Transfer.PropR
import SmcBvs.Dist.Transfer.Extend

/-!
# Lemma T: distribution-free sample-to-population transfer (W3-DIST `work/B_transfer/T.md`)

Source: `Theory_work/Wave3/W3-DIST/STATEMENT.md` §3 "Lemma T" and its proof `work/B_transfer/T.md` (§T.0–§T.4):
for `x₁, …, x_n` i.i.d. from **any** Borel probability `ν` on `ℝ^P`, `1 ≤ d ≤ min(P, n − 1)` and `δ ∈ (0, 1)`, with
probability at least `1 − δ`, simultaneously for all `a ∈ ℝ`, `c > 0` and `u ∈ ℝ^P` with `|supp u| ≤ d`,
`E_x min{1, (a + uᵀx)²/c} ≤ 2 n⁻¹ Σᵢ min{1, (a + uᵀxᵢ)²/c} + η²ₙ(d, δ)`,
`η²ₙ(d, δ) = (4/n)[d log(eP/d) + 2(d + 1) log(2en/(d + 1)) + log(4/δ)]`.

Lean form (lead-fixed statement, CP3): the bad set is measured by the outer measure of `ν^{⊗n}` (the D3
convention; no measurability side condition). T.md proves the bound `δ/2`; the statement keeps the cited `δ`.

Route (T.md): (T1) Cantelli, (T2) Hoeffding for Rademacher sums, (T3) binomial sums, (T4) Sauer–Shelah
(Mathlib `Finset.card_shatterer_le_sum_vcDim`), (T5) VC dimension of open half-spaces ≤ d + 1 (Dudley/Radon);
Lemma T-G growth function; Proposition R (ghost sample + random swaps) on the countable rational class `𝒜₀`;
Steps 2–5 (real thresholds by monotone limits, layer cake, rational-to-real approximation, all supports).

Status: **proved** (0 sorry). Helper modules `SmcBvs/Dist/Transfer/{Comb,Rad,Ghost,PropR,Extend}.lean`:
`Comb` (T3–T5, Lemma T-G), `Rad` (T2 + swap count), `Ghost` (T1 + binomial tail), `PropR` (Prop. R),
`Extend` (Steps 2–4: real thresholds, layer cake via Mathlib `lintegral_eq_lintegral_meas_lt`, real `(a, u)`).
Deviations from T.md: Step 4 uses rational `u_k` with `supp u_k ⊆ supp u` (so Step 5 "all supports ⊆ T" is
only needed inside T-G); the proved bound is `δ/2 ≤ δ`; no outer-measure workaround (the bad set is
contained in the measurable countable union `E₁`, and `measure_mono` is applied to the outer measure).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory

namespace SmcBvs

/-- The truncated loss `g_{a,u,c}(x) = min{1, (a + uᵀx)²/c}` (T.md §T.0). -/
def gLoss {P : ℕ} (a : ℝ) (u : Fin P → ℝ) (c : ℝ) (x : Fin P → ℝ) : ℝ :=
  min 1 ((a + u ⬝ᵥ x) ^ 2 / c)

/-- The remainder `η²ₙ(d, δ) = (4/n)[d log(eP/d) + 2(d + 1) log(2en/(d + 1)) + log(4/δ)]`. -/
def etaSq (P n d : ℕ) (δ : ℝ) : ℝ :=
  4 / n * ((d : ℝ) * Real.log (Real.exp 1 * P / d)
    + 2 * ((d : ℝ) + 1) * Real.log (2 * Real.exp 1 * n / ((d : ℝ) + 1)) + Real.log (4 / δ))

/-- The bad set of Lemma T: some `(a, c, u)` with `c > 0`, `|supp u| ≤ d` violates the transfer inequality. -/
def transferBad {P : ℕ} (ν : Measure (Fin P → ℝ)) (n d : ℕ) (δ : ℝ) : Set (Fin n → Fin P → ℝ) :=
  {X | ∃ (a c : ℝ) (u : Fin P → ℝ), 0 < c ∧ (Finset.univ.filter fun j => u j ≠ 0).card ≤ d ∧
    2 * ((∑ i, gLoss a u c (X i)) / n) + etaSq P n d δ < ∫ x, gLoss a u c x ∂ν}

/-- The bracket `L = d log(eP/d) + 2(d + 1) log(2en/(d + 1))` of `η²ₙ` (T.md §T.0). -/
def Lval (P n d : ℕ) : ℝ :=
  (d : ℝ) * Real.log (Real.exp 1 * P / d) + 2 * ((d : ℝ) + 1) * Real.log (2 * Real.exp 1 * n / ((d : ℝ) + 1))

theorem etaSq_eq (P n d : ℕ) (δ : ℝ) : etaSq P n d δ = 4 / n * (Lval P n d + Real.log (4 / δ)) := rfl

/-- T.md Step 0: `L ≥ 7` on the range of the lemma. -/
theorem Lval_ge {P n d : ℕ} (hd1 : 1 ≤ d) (hdP : d ≤ P) (hdn : d + 1 ≤ n) : 7 ≤ Lval P n d := by
  have hd : (1 : ℝ) ≤ d := by exact_mod_cast hd1
  have hdP' : (d : ℝ) ≤ P := by exact_mod_cast hdP
  have hdn' : (d : ℝ) + 1 ≤ n := by exact_mod_cast hdn
  have hd0 : (0 : ℝ) < d := by linarith
  have he : (1 : ℝ) < Real.exp 1 := by
    have := Real.exp_one_gt_d9; linarith
  have h1 : 1 ≤ Real.log (Real.exp 1 * P / d) := by
    have : Real.exp 1 ≤ Real.exp 1 * P / d := by
      rw [le_div_iff₀ hd0]; nlinarith [Real.exp_pos 1]
    calc (1 : ℝ) = Real.log (Real.exp 1) := (Real.log_exp 1).symm
      _ ≤ _ := Real.log_le_log (Real.exp_pos 1) this
  have h2 : 1 + Real.log 2 ≤ Real.log (2 * Real.exp 1 * n / ((d : ℝ) + 1)) := by
    have hd1' : (0 : ℝ) < (d : ℝ) + 1 := by linarith
    have : 2 * Real.exp 1 ≤ 2 * Real.exp 1 * n / ((d : ℝ) + 1) := by
      rw [le_div_iff₀ hd1']; nlinarith [Real.exp_pos 1]
    calc 1 + Real.log 2 = Real.log (2 * Real.exp 1) := by
          rw [Real.log_mul (by norm_num) (Real.exp_pos 1).ne', Real.log_exp]; ring
      _ ≤ _ := Real.log_le_log (by positivity) this
  have hl2 := Real.log_two_gt_d9
  unfold Lval
  have : (1 : ℝ) ≤ (d : ℝ) * Real.log (Real.exp 1 * P / d) := by nlinarith
  have : 4 * (1 + Real.log 2) ≤ 2 * ((d : ℝ) + 1) * Real.log (2 * Real.exp 1 * n / ((d : ℝ) + 1)) := by
    have h3 : 0 ≤ 1 + Real.log 2 := by linarith
    nlinarith
  linarith

theorem exp_Lval {P n d : ℕ} (hd1 : 1 ≤ d) (hdP : d ≤ P) (hdn : d + 1 ≤ n) :
    Real.exp (Lval P n d) = (Real.exp 1 * P / d) ^ d * (2 * Real.exp 1 * n / ((d : ℝ) + 1)) ^ (2 * (d + 1)) := by
  have hd0 : (0 : ℝ) < d := by exact_mod_cast hd1
  have hdP' : (d : ℝ) ≤ P := by exact_mod_cast hdP
  have hP0 : (0 : ℝ) < P := by linarith
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have h1 : 0 < Real.exp 1 * P / d := by positivity
  have h2 : 0 < 2 * Real.exp 1 * n / ((d : ℝ) + 1) := by positivity
  unfold Lval
  rw [Real.exp_add, Real.exp_nat_mul, Real.exp_log h1]
  congr 1
  have : 2 * ((d : ℝ) + 1) = ((2 * (d + 1) : ℕ) : ℝ) := by push_cast; ring
  rw [this, Real.exp_nat_mul, Real.exp_log h2]

open scoped Classical in
/-- Lemma T-G in pattern form: for any `z, z'` the patterns of all level sets with `|supp u| ≤ d`
lie in a set of at most `C(P, d) Φ_{d+1}(n + n)²` patterns. -/
theorem pattern_cover {P : ℕ} (d : ℕ) (hdP : d ≤ P) (n : ℕ) (z z' : Fin n → Fin P → ℝ) :
    ∃ 𝒯 : Finset (Fin n → Bool × Bool),
      (𝒯.card : ℝ) ≤ (P.choose d : ℝ) * (∑ k ∈ Finset.range (d + 2), ((n + n).choose k : ℝ)) ^ 2 ∧
      ∀ (a : ℝ) (u : Fin P → ℝ) (r : ℝ), (Finset.univ.filter fun j => u j ≠ 0).card ≤ d →
        (fun i => (decide (z i ∈ Transfer.lvl a u r), decide (z' i ∈ Transfer.lvl a u r))) ∈ 𝒯 := by
  obtain ⟨𝒯₀, h1, h2⟩ := Transfer.trace_cover (ι := Fin n ⊕ Fin n) d hdP (Sum.elim z z')
  refine ⟨𝒯₀.image fun t => fun i => (decide (Sum.inl i ∈ t), decide (Sum.inr i ∈ t)), ?_, ?_⟩
  · have hc : ((𝒯₀.image fun t : Finset (Fin n ⊕ Fin n) =>
        fun i : Fin n => (decide (Sum.inl i ∈ t), decide (Sum.inr i ∈ t))).card : ℝ)
        ≤ 𝒯₀.card := by exact_mod_cast Finset.card_image_le
    refine hc.trans (h1.trans ?_)
    simp
  · intro a u r hu
    refine Finset.mem_image.mpr ⟨_, h2 a u r hu, ?_⟩
    funext i
    simp only [Transfer.levelTrace, Transfer.lvl, Finset.mem_filter, Finset.mem_univ, true_and,
      Sum.elim_inl, Sum.elim_inr, Set.mem_setOf_eq]

/-- **Lemma T** (`STATEMENT.md` §3; T.md §T.0–§T.4). -/
theorem lemmaT {P n d : ℕ} (ν : Measure (Fin P → ℝ)) [IsProbabilityMeasure ν]
    (hd1 : 1 ≤ d) (hdP : d ≤ P) (hdn : d + 1 ≤ n) {δ : ℝ} (hδ0 : 0 < δ) (hδ1 : δ < 1) :
    (Measure.pi fun _ : Fin n => ν) (transferBad ν n d δ) ≤ ENNReal.ofReal δ := by
  classical
  have hn0 : 0 < n := by omega
  have hnR : (0 : ℝ) < n := by exact_mod_cast hn0
  set η2 := etaSq P n d δ with hη2
  set L := Lval P n d with hL
  have hlogδ : 0 ≤ Real.log (4 / δ) := Real.log_nonneg (by rw [le_div_iff₀ hδ0]; linarith)
  have hL7 : 7 ≤ L := Lval_ge hd1 hdP hdn
  have hη_eq : η2 = 4 / n * (L + Real.log (4 / δ)) := etaSq_eq P n d δ
  have hnη : (n : ℝ) * η2 = 4 * (L + Real.log (4 / δ)) := by
    rw [hη_eq]; field_simp
  have hη0 : 0 < η2 := by
    have : 0 < (n : ℝ) * η2 := by rw [hnη]; linarith
    by_contra h
    have := mul_nonpos_of_nonneg_of_nonpos hnR.le (not_lt.mp h)
    linarith
  have h25 : 25 ≤ (n : ℝ) * η2 := by rw [hnη]; linarith
  -- the countable index set of rational level sets
  let I₀ := {p : ℚ × (Fin P → ℚ) × ℚ // 0 < ((p.2.2 : ℚ) : ℝ) ∧
    (Finset.univ.filter fun j => ((p.2.1 j : ℚ) : ℝ) ≠ 0).card ≤ d}
  haveI : Nonempty I₀ := ⟨⟨(0, fun _ => 0, 1), by norm_num, by simp⟩⟩
  obtain ⟨f, hf⟩ := exists_surjective_nat I₀
  let A : ℕ → Set (Fin P → ℝ) := fun k => Transfer.lvl (((f k).1.1 : ℚ) : ℝ)
    (fun j => (((f k).1.2.1 j : ℚ) : ℝ)) (((f k).1.2.2 : ℚ) : ℝ)
  have hAm : ∀ k, MeasurableSet (A k) := fun k => Transfer.measurableSet_lvl _ _ _
  have hS : ∀ z z' : Fin n → Fin P → ℝ, ∃ 𝒯 : Finset (Fin n → Bool × Bool),
      (𝒯.card : ℝ) ≤ Real.exp L ∧
      ∀ k, (fun i => (decide (z i ∈ A k), decide (z' i ∈ A k))) ∈ 𝒯 := by
    intro z z'
    obtain ⟨𝒯, h1, h2⟩ := pattern_cover d hdP n z z'
    refine ⟨𝒯, h1.trans ?_, fun k => h2 _ _ _ (f k).2.2⟩
    have := Transfer.trace_cover_le (P := P) d hd1 hdP (n + n) (by omega)
    refine this.trans (le_of_eq ?_)
    rw [exp_Lval hd1 hdP hdn]
    congr 2
    push_cast; ring
  have hR := Transfer.propR ν A hAm n η2 hη0 h25 (Real.exp L) (Real.exp_pos L).le hS
  have hval : 2 * Real.exp L * Real.exp (-((n : ℝ) * η2 / 4)) = δ / 2 := by
    have : (n : ℝ) * η2 / 4 = L + Real.log (4 / δ) := by rw [hnη]; ring
    rw [this, neg_add, Real.exp_add, Real.exp_neg, Real.exp_neg, Real.exp_log (by positivity)]
    field_simp
    norm_num
  rw [hval] at hR
  -- the bad set is contained in the measurable event `E₁`
  have hsub : transferBad ν n d δ ⊆
      {X : Fin n → Fin P → ℝ | ∃ k, 2 * (Transfer.cnt (A k) X / n) + η2 < ν.real (A k)} := by
    intro X hX
    by_contra hnot
    have hH : ∀ k, ν.real (A k) ≤ 2 * (Transfer.cnt (A k) X / n) + η2 := by
      intro k
      by_contra hk
      exact hnot ⟨k, not_le.mp hk⟩
    have hgood := Transfer.good_of_rational (d := d) hn0 ν X hη0.le (fun a u r hr hsupp => by
      obtain ⟨k, hk⟩ := hf ⟨(a, u, r), hr, hsupp⟩
      have := hH k
      simp only [A, hk] at this
      exact this)
    obtain ⟨a, c, u, hc, hu, hlt⟩ := hX
    have := hgood a c u hc hu
    exact absurd hlt (not_lt.mpr this)
  refine (measure_mono hsub).trans (hR.trans ?_)
  exact ENNReal.ofReal_le_ofReal (by linarith)

end SmcBvs
