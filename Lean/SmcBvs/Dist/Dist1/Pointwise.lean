import SmcBvs.Dist.Dist1.Numeric
import SmcBvs.Hellinger.Reduction

/-!
# DIST-1, step 4: the pointwise bound (DIST12.md §D.3)

On a design satisfying the second-moment inequality of `E₂` for affine draws (O1a: `E(a + uᵀx)² ≤ (2/n) Σᵢ (a + uᵀxᵢ)²`,
`|supp u| ≤ 2s + ⌈32t/log n⌉`), with `ε̄² ≤ 2t/n`, and a posterior draw `(S, θ, v)` outside `badX`:
`d_H² ≤ (C_X² + C_X/2 + 1 + C_T) t/n` (`C_T ≥ 0` kept as slack), by Lemma H (`dH_sq_le`), `min{1, Δ²/4} ≤ Δ²/4` and (H-id).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Matrix

namespace SmcBvs
namespace D1

variable {n p : ℕ}

lemma muVec_eq_centMean (D : Data n p) (β : Fin p → ℝ) (i : Fin n) :
    muVec D β i = centMean D β i := by
  unfold muVec centMean
  exact Finset.sum_congr rfl fun j _ => mul_comm _ _

/-- `fittedMean - trueMean` is an affine function `a + uᵀx` of the design row. -/
lemma diff_eq (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n))) (θ : S → ℝ)
    (x : Fin (tr.p n) → ℝ) :
    fittedMean D S θ x - tr.trueMean n x =
      (ybar D - ∑ j, xbar D j * betaOrig D S θ j - tr.α n) +
        (fun j => betaOrig D S θ j - tr.β n j) ⬝ᵥ x := by
  unfold fittedMean TruthSeq.trueMean dotProduct
  have e1 : ∑ j, (x j - xbar D j) * betaOrig D S θ j
      = ∑ j, x j * betaOrig D S θ j - ∑ j, xbar D j * betaOrig D S θ j := by
    simp only [sub_mul, Finset.sum_sub_distrib]
  have e2 : ∑ j, (betaOrig D S θ j - tr.β n j) * x j
      = ∑ j, x j * betaOrig D S θ j - ∑ j, x j * tr.β n j := by
    rw [← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun j _ => by ring
  rw [e1, e2]
  ring

lemma supp_card_le (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) (S : Finset (Fin (tr.p n)))
    (θ : S → ℝ) :
    (Finset.univ.filter fun j => (betaOrig D S θ j - tr.β n j) ≠ 0).card ≤ S.card + (tr.S0 n).card := by
  classical
  refine le_trans (Finset.card_le_card (t := S ∪ tr.S0 n) ?_) (Finset.card_union_le _ _)
  intro j hj
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hj
  by_contra hjn
  simp only [Finset.mem_union, not_or] at hjn
  obtain ⟨h1, h2⟩ := hjn
  apply hj
  have a1 : betaOrig D S θ j = 0 := by simp [betaOrig, h1]
  have a2 : tr.β n j = 0 := by
    by_contra hne
    exact h2 (by simp [TruthSeq.S0, hne])
  rw [a1, a2]; ring

theorem dH_sq_good (tr : TruthSeq) (n : ℕ) (hn : 2 ≤ n) (hα : tr.α n = 0) (hσ : tr.σ n = 1)
    (X : Fin n → Fin (tr.p n) → ℝ) (ε : Fin n → ℝ) (t CX CT : ℝ) (s : ℕ)
    (_hCX : 0 ≤ CX) (hCT : 0 ≤ CT) (ht : 0 ≤ t)
    (hs : (tr.S0 n).card ≤ s)
    (hL2 : ∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n))
    (hE2 : ∀ (a : ℝ) (u : Fin (tr.p n) → ℝ), supSize u ≤ 2 * s + ⌈32 * t / Real.log n⌉₊ →
      ∫ x, (a + u ⬝ᵥ x) ^ 2 ∂(tr.Px n) ≤ 2 / n * ∑ i, (a + u ⬝ᵥ X i) ^ 2)
    (hY : ¬ IsConstVec (yraw (noiseData X (tr.β n) ε)))
    (hI : smean ε ^ 2 ≤ 2 * t / n)
    (S : Finset (Fin (tr.p n))) (θ : S → ℝ) (v : ℝ) (hv : 0 < v)
    (hbad : ¬ badX (noiseData X (tr.β n) ε) (tr.β n) (supSize (tr.β n)) CX 32 t S θ v) :
    dH tr n (noiseData X (tr.β n) ε) S θ v ^ 2 ≤ (CX ^ 2 + CX / 2 + 1 + CT) * (t / n) := by
  classical
  have hn0 : n ≠ 0 := by omega
  have hnR : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  set D := noiseData X (tr.β n) ε with hD
  have hsy : 0 < sy D := ssd_pos_of_not_const hn hY
  have hv' : 0 < sigma2Orig D v := by unfold sigma2Orig; positivity
  have h0 := dH_sq_le tr D S θ v hv' (by rw [hσ]; norm_num)
  rw [hσ] at h0
  simp only [one_pow, div_one, mul_one] at h0
  unfold badX at hbad
  simp only [not_or, not_lt] at hbad
  obtain ⟨hb1, hb2, hb3⟩ := hbad
  have hq : 0 ≤ t / n := by positivity
  -- first term
  have hA1 : (sigma2Orig D v - 1) ^ 2 ≤ CX ^ 2 * (t / n) := by
    have := pow_le_pow_left₀ (abs_nonneg _) hb2 2
    rw [sq_abs, mul_pow, Real.sq_sqrt hq] at this
    exact this
  -- the affine form
  set a : ℝ := ybar D - ∑ j, xbar D j * betaOrig D S θ j - tr.α n with ha
  set u : Fin (tr.p n) → ℝ := fun j => betaOrig D S θ j - tr.β n j with hu
  have hΔ : ∀ x, fittedMean D S θ x - tr.trueMean n x = a + u ⬝ᵥ x := diff_eq tr n D S θ
  have hcard : supSize u ≤ 2 * s + ⌈32 * t / Real.log n⌉₊ := by
    rw [← supSize_eq_card]
    have : (Finset.univ.filter fun j => u j ≠ 0).card ≤ S.card + (tr.S0 n).card :=
      supp_card_le tr n D S θ
    have h3 : S.card ≤ (tr.S0 n).card + ⌈32 * t / Real.log n⌉₊ := hb3
    omega
  -- (E₂) in place of Lemma T: `E min{1, Δ²/4} ≤ E Δ²/4 ≤ (2/n) Σᵢ Δ(xᵢ)²/4`
  have hInt : Integrable (fun x => (a + u ⬝ᵥ x) ^ 2) (tr.Px n) :=
    ((memLp_const a).add (memLp_finsetSum _ fun j _ => (hL2 j).const_mul (u j))).integrable_sq
  have hint : ∫ x, min 1 ((fittedMean D S θ x - tr.trueMean n x) ^ 2 / 4) ∂(tr.Px n) ≤
      (2 / n * ∑ i, (a + u ⬝ᵥ X i) ^ 2) / 4 := by
    simp only [hΔ]
    calc ∫ x, min 1 ((a + u ⬝ᵥ x) ^ 2 / 4) ∂(tr.Px n)
        ≤ ∫ x, (a + u ⬝ᵥ x) ^ 2 / 4 ∂(tr.Px n) :=
          integral_mono_of_nonneg (Filter.Eventually.of_forall fun x => le_min zero_le_one (by positivity))
            (hInt.div_const 4) (Filter.Eventually.of_forall fun x => min_le_right _ _)
      _ = (∫ x, (a + u ⬝ᵥ x) ^ 2 ∂(tr.Px n)) / 4 := integral_div _ _
      _ ≤ _ := by gcongr; exact hE2 a u hcard
  -- (H-id)
  have hy : ∀ i, yraw D i = tr.α n + ∑ j, xcol D j i * tr.β n j + ε i := by
    intro i
    simp [yraw, hD, noiseData, xcol, hα]
  have hid : (∑ i, (fittedMean D S θ (X i) - tr.trueMean n (X i)) ^ 2) / n =
      smean ε ^ 2 + (∑ i, (fitCent D S θ i - muVec D (tr.β n) i) ^ 2) / n := by
    have := (H_id hn0 D (tr.α n) (tr.β n) ε hy S θ).2.2
    simp only [muVec_eq_centMean]
    exact this
  have hF : (∑ i, (fitCent D S θ i - muVec D (tr.β n) i) ^ 2) / n ≤ CX * (t / n) := by
    rw [div_le_iff₀ hnR]
    have : CX * (t / n) * n = CX * t := by field_simp
    linarith
  have hI' : smean ε ^ 2 ≤ 2 * (t / n) := by
    have : 2 * t / n = 2 * (t / n) := by ring
    linarith
  have hmid : (2 / n * ∑ i, (a + u ⬝ᵥ X i) ^ 2) / 4 ≤ (1 + CX / 2) * (t / n) := by
    have e : ∑ i, (a + u ⬝ᵥ X i) ^ 2 = ∑ i, (fittedMean D S θ (X i) - tr.trueMean n (X i)) ^ 2 :=
      Finset.sum_congr rfl fun i _ => by rw [hΔ]
    rw [e, show ∀ z : ℝ, 2 / (n : ℝ) * z / 4 = z / n / 2 from fun z => by ring, hid]
    linarith
  calc dH tr n D S θ v ^ 2 ≤ (sigma2Orig D v - 1) ^ 2 +
        ∫ x, min 1 ((fittedMean D S θ x - tr.trueMean n x) ^ 2 / 4) ∂(tr.Px n) := h0
    _ ≤ CX ^ 2 * (t / n) + (1 + CX / 2) * (t / n) := add_le_add hA1 (hint.trans hmid)
    _ ≤ (CX ^ 2 + CX / 2 + 1 + CT) * (t / n) := by nlinarith [mul_nonneg hCT hq]

end D1
end SmcBvs
