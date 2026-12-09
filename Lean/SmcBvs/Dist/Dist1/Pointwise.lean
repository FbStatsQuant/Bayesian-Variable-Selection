import SmcBvs.Dist.Dist1.Numeric
import SmcBvs.Hellinger.Reduction

/-!
# DIST-1, step 4: the pointwise bound (DIST12.md §D.3)

On a design outside the Lemma-T bad set, with `ε̄² ≤ 2t/n`, and a posterior draw `(S, θ, v)` outside `badX`:
`d_H² ≤ (C_X² + C_X/2 + 1 + C_T) t/n`, by Lemma H (`dH_sq_le`), Lemma T at `c = 4` (`gLoss`) and (H-id).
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
    (X : Fin n → Fin (tr.p n) → ℝ) (ε : Fin n → ℝ) (t CX CT : ℝ) (s d : ℕ)
    (_hCX : 0 ≤ CX) (ht : 0 ≤ t)
    (hs : (tr.S0 n).card ≤ s)
    (hdd : d = min (tr.p n) (2 * s + ⌈32 * t / Real.log n⌉₊))
    (hY : ¬ IsConstVec (yraw (noiseData X (tr.β n) ε)))
    (hT : X ∉ transferBad (tr.Px n) n d (Real.exp (-t)))
    (hI : smean ε ^ 2 ≤ 2 * t / n)
    (heta : etaSq (tr.p n) n d (Real.exp (-t)) ≤ CT * (t / n))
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
  have hint_eq : (fun x => min 1 ((fittedMean D S θ x - tr.trueMean n x) ^ 2 / 4)) =
      fun x => gLoss a u 4 x := by
    funext x
    rw [diff_eq]
    rfl
  have hcard : (Finset.univ.filter fun j => u j ≠ 0).card ≤ d := by
    rw [hdd]
    refine le_min ?_ ?_
    · calc _ ≤ (Finset.univ : Finset (Fin (tr.p n))).card := Finset.card_le_card (Finset.subset_univ _)
        _ = tr.p n := by simp
    · have this : (Finset.univ.filter fun j => u j ≠ 0).card ≤ S.card + (tr.S0 n).card :=
        supp_card_le tr n D S θ
      have h3 : S.card ≤ (tr.S0 n).card + ⌈32 * t / Real.log n⌉₊ := hb3
      omega
  have hint : ∫ x, gLoss a u 4 x ∂(tr.Px n) ≤
      2 * ((∑ i, gLoss a u 4 (X i)) / n) + etaSq (tr.p n) n d (Real.exp (-t)) := by
    by_contra hlt
    rw [not_le] at hlt
    exact hT ⟨a, 4, u, by norm_num, hcard, hlt⟩
  -- (H-id)
  have hy : ∀ i, yraw D i = tr.α n + ∑ j, xcol D j i * tr.β n j + ε i := by
    intro i
    simp [yraw, hD, noiseData, xcol, hα]
  have hid : (∑ i, (fittedMean D S θ (X i) - tr.trueMean n (X i)) ^ 2) / n =
      smean ε ^ 2 + (∑ i, (fitCent D S θ i - muVec D (tr.β n) i) ^ 2) / n := by
    have := (H_id hn0 D (tr.α n) (tr.β n) ε hy S θ).2.2
    simp only [muVec_eq_centMean]
    exact this
  have hsum : ∑ i, gLoss a u 4 (X i) ≤ (∑ i, (fittedMean D S θ (X i) - tr.trueMean n (X i)) ^ 2) / 4 := by
    rw [Finset.sum_div]
    refine Finset.sum_le_sum fun i _ => ?_
    have := diff_eq tr n D S θ (X i)
    unfold gLoss
    refine (min_le_right _ _).trans_eq ?_
    rw [this]
  have hF : (∑ i, (fitCent D S θ i - muVec D (tr.β n) i) ^ 2) / n ≤ CX * (t / n) := by
    rw [div_le_iff₀ hnR]
    have : CX * (t / n) * n = CX * t := by field_simp
    linarith
  have hI' : smean ε ^ 2 ≤ 2 * (t / n) := by
    have : 2 * t / n = 2 * (t / n) := by ring
    linarith
  have hmid : 2 * ((∑ i, gLoss a u 4 (X i)) / n) ≤ (1 + CX / 2) * (t / n) := by
    have h1 : (∑ i, gLoss a u 4 (X i)) / n ≤
        ((∑ i, (fittedMean D S θ (X i) - tr.trueMean n (X i)) ^ 2) / 4) / n :=
      div_le_div_of_nonneg_right hsum hnR.le
    have h2 : ((∑ i, (fittedMean D S θ (X i) - tr.trueMean n (X i)) ^ 2) / 4) / n =
        ((∑ i, (fittedMean D S θ (X i) - tr.trueMean n (X i)) ^ 2) / n) / 4 := by ring
    rw [h2, hid] at h1
    nlinarith
  rw [← hint_eq] at *
  have hlast := h0
  calc dH tr n D S θ v ^ 2 ≤ (sigma2Orig D v - 1) ^ 2 +
        ∫ x, min 1 ((fittedMean D S θ x - tr.trueMean n x) ^ 2 / 4) ∂(tr.Px n) := hlast
    _ ≤ CX ^ 2 * (t / n) + (2 * ((∑ i, gLoss a u 4 (X i)) / n) + etaSq (tr.p n) n d (Real.exp (-t))) := by
        rw [hint_eq]
        exact add_le_add hA1 hint
    _ ≤ (CX ^ 2 + CX / 2 + 1 + CT) * (t / n) := by nlinarith

end D1
end SmcBvs
