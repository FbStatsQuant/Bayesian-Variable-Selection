import SmcBvs.Dist.LemmaX.Defs

/-!
# DIST-1, step 3: two small posterior facts (O1a: the transfer-level numerics `etaSq_le`, `d_succ_le` are gone)

* `postProb_mono`: monotonicity of `Π(· | D)` in the event on `v > 0`;
* `ssd_pos_of_not_const`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory

namespace SmcBvs
namespace D1

variable {n p : ℕ}

lemma ssd_pos_of_not_const (hn : 2 ≤ n) {u : Fin n → ℝ} (h : ¬ IsConstVec u) : 0 < ssd u := by
  have hn' : (2 : ℝ) ≤ n := by exact_mod_cast hn
  unfold ssd
  apply Real.sqrt_pos.mpr
  apply div_pos _ (by linarith)
  obtain ⟨i, hi⟩ : ∃ i, u i ≠ smean u := by
    by_contra hcon
    have hcon' : ∀ i, u i = smean u := fun i => by
      by_contra hne; exact hcon ⟨i, hne⟩
    exact h fun i k => (hcon' i).trans (hcon' k).symm
  exact Finset.sum_pos' (fun i _ => sq_nonneg _)
    ⟨i, Finset.mem_univ _, sq_pos_of_ne_zero (sub_ne_zero.mpr hi)⟩

lemma postNum_mono (D : Data n p) {E1 E2 : DrawEvent p}
    (h : ∀ S θ v, 0 < v → E1 S θ v → E2 S θ v) : postNum D E1 ≤ postNum D E2 := by
  unfold postNum
  refine Finset.sum_le_sum fun S _ => ?_
  refine setLIntegral_mono' measurableSet_Ioi fun v hv => ?_
  refine lintegral_mono fun θ => ?_
  by_cases h1 : E1 S θ v
  · simp [h1, h S θ v hv h1]
  · simp [h1]

theorem postProb_mono (D : Data n p) {E1 E2 : DrawEvent p}
    (h : ∀ S θ v, 0 < v → E1 S θ v → E2 S θ v) : postProb D E1 ≤ postProb D E2 := by
  unfold postProb
  have h1 := postNum_mono D h
  have h2 : postNum D E2 ≤ postNum D (fun _ _ _ => True) :=
    postNum_mono D (fun _ _ _ _ _ => trivial)
  have h3 : postNum D E2 / postNum D (fun _ _ _ => True) ≤ 1 :=
    ENNReal.div_le_of_le_mul (by simpa using h2)
  refine ENNReal.toReal_mono (ne_top_of_le_ne_top ENNReal.one_ne_top h3) ?_
  exact ENNReal.div_le_div_right h1 _

end D1
end SmcBvs
