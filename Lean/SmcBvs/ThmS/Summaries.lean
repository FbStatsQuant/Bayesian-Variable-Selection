import SmcBvs.ThmS.FD.Defs

/-!
# Theorem 2, Part A: the posterior summaries (`THM2.md` Lemma A.6) and the outer Markov bound

Everything here is deterministic. A *model event* is a `DrawEvent` of the form `fun S _ _ => B S`; its numerator
`postNum` is a finite sum over `Ω` of the closed forms `ofReal (π(S) m(S))` (`joint_lintegral`), so the posterior
probabilities of model events are finite-sum computations and need no measurability.

* `postProb_model_sub_le`  (A.6(1)): `|Π(B) - 1{B(S₀)}| ≤ 1 - Π(S₀)`;
* `thm_item3`  (item 3 of `thm_th_select`), `thm_item2` (item 2);
* `hpm_mpm_of_half` (A.6(2)): `Π(S₀) > 1/2` forces `HPM = MPM = S₀`;
* `one_sub_pip_le` (A.6(3)): `1 - PIP_j ≤ 1 - Π(S ⊇ J)` for `j ∈ J`;
* `outer_markov`: Markov for an outer-expectation bound `OuterExpLE`.
-/

noncomputable section
open scoped ENNReal
open MeasureTheory Finset

namespace SmcBvs
namespace TS

variable {n p : ℕ}

/-- A data set with a defined posterior has `n ≥ 1` (`n = 0` has a constant response). -/
lemma one_le_of_not_exceptional (D : Data n p) (hD : ¬ Exceptional D) : 1 ≤ n := by
  rcases Nat.eq_zero_or_pos n with rfl | h
  · exact absurd (by unfold Exceptional; right; exact fun i _ => i.elim0) hD
  · exact h

open Classical in
/-- `postNum` of a model event is the finite sum of the closed forms over the models in `B`. -/
lemma postNum_model (hn : 1 ≤ n) (D : Data n p) (B : Finset (Fin p) → Prop) :
    postNum D (fun S _ _ => B S) =
      ∑ S ∈ Omega D, if B S then ENNReal.ofReal (modelPrior D S * mS D S) else 0 := by
  unfold postNum
  refine Finset.sum_congr rfl fun S _ => ?_
  by_cases h : B S
  · rw [if_pos h, ← joint_lintegral hn D S]
    simp [h]
  · simp [h]

lemma div_le_one_aux {a T : ℝ≥0∞} (h : a ≤ T) : a / T ≤ 1 :=
  ENNReal.div_le_of_le_mul (by simpa using h)

/-- Monotonicity of `Π` on model events. -/
theorem postProb_model_mono (hn : 1 ≤ n) (D : Data n p) {B B' : Finset (Fin p) → Prop}
    (h : ∀ S, B S → B' S) :
    postProb D (fun S _ _ => B S) ≤ postProb D (fun S _ _ => B' S) := by
  classical
  obtain ⟨hpos, hlt⟩ := postNum_univ_pos_lt_top hn D
  have h1 : postNum D (fun S _ _ => B S) ≤ postNum D (fun S _ _ => B' S) := by
    rw [postNum_model hn D B, postNum_model hn D B']
    refine Finset.sum_le_sum fun S _ => ?_
    by_cases hb : B S
    · simp [hb, h S hb]
    · simp [hb]
  have h2 : postNum D (fun S _ _ => B' S) ≤ postNum D (fun _ _ _ => True) := by
    rw [postNum_model hn D B', postNum_univ_eq hn]
    refine Finset.sum_le_sum fun S _ => ?_
    by_cases hb : B' S <;> simp [hb]
  unfold postProb
  exact ENNReal.toReal_mono (ne_top_of_le_ne_top ENNReal.one_ne_top (div_le_one_aux h2))
    (ENNReal.div_le_div_right h1 _)

/-- Two model events that never hold together have total posterior mass at most `1`. -/
theorem postProb_model_add_le (hn : 1 ≤ n) (D : Data n p) (B C : Finset (Fin p) → Prop)
    (hBC : ∀ S, B S → C S → False) :
    postProb D (fun S _ _ => B S) + postProb D (fun S _ _ => C S) ≤ 1 := by
  classical
  obtain ⟨hpos, hlt⟩ := postNum_univ_pos_lt_top hn D
  have hsum : postNum D (fun S _ _ => B S) + postNum D (fun S _ _ => C S)
      ≤ postNum D (fun _ _ _ => True) := by
    rw [postNum_model hn D B, postNum_model hn D C, postNum_univ_eq hn, ← Finset.sum_add_distrib]
    refine Finset.sum_le_sum fun S _ => ?_
    by_cases hb : B S <;> by_cases hc : C S <;> first
      | exact (hBC S hb hc).elim
      | simp [hb, hc]
  have hB := div_le_one_aux (le_trans le_self_add hsum)
  have hC := div_le_one_aux (le_trans le_add_self hsum)
  have hBC' := div_le_one_aux hsum
  unfold postProb
  rw [← ENNReal.toReal_add (ne_top_of_le_ne_top ENNReal.one_ne_top hB)
    (ne_top_of_le_ne_top ENNReal.one_ne_top hC), ← ENNReal.add_div]
  have := ENNReal.toReal_mono ENNReal.one_ne_top hBC'
  simpa using this

/-- **Lemma A.6(1).** `|Π(B ∣ D) - 1{B(S₀)}| ≤ 1 - Π(S₀ ∣ D)`. -/
theorem postProb_model_sub_le (hn : 1 ≤ n) (D : Data n p) (hD : ¬ Exceptional D)
    (S0 : Finset (Fin p)) (B : Finset (Fin p) → Prop) [DecidablePred B] :
    |postProb D (fun S _ _ => B S) - (if B S0 then 1 else 0)| ≤ 1 - postModel D S0 := by
  have ha := postProb_mem_Icc hn D (fun S _ _ => B S)
  have hm : postModel D S0 = postProb D (fun S _ _ => S = S0) := rfl
  by_cases h : B S0
  · have hle : postProb D (fun S _ _ => S = S0) ≤ postProb D (fun S _ _ => B S) :=
      postProb_model_mono hn D (fun S hS => hS ▸ h)
    rw [if_pos h, abs_le, hm]
    constructor <;> linarith [ha.2]
  · have hadd : postProb D (fun S _ _ => B S) + postProb D (fun S _ _ => S = S0) ≤ 1 :=
      postProb_model_add_le hn D B (fun S => S = S0) (fun S hb hs => h (hs ▸ hb))
    rw [if_neg h, sub_zero, abs_le, hm]
    constructor <;> linarith [ha.1]

/-- **Theorem 2, item 3.** -/
theorem thm_item3 : ∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)), ¬ Exceptional D →
    ∀ j : Fin (tr.p n), |pip D j - (if j ∈ tr.S0 n then 1 else 0)| ≤ 1 - postModel D (tr.S0 n) := by
  intro tr n D hD j
  exact postProb_model_sub_le (one_le_of_not_exceptional D hD) D hD (tr.S0 n) (fun S => j ∈ S)

/-- **Theorem 2, item 2.** -/
theorem thm_item2 (φ Cβ : ℝ) : ∀ (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)),
    Jsel tr φ Cβ n = ∅ → ¬ Exceptional D →
      postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S) = 1 := by
  intro tr n D h hD
  have hn := one_le_of_not_exceptional D hD
  have hev : (fun (S : Finset (Fin (tr.p n))) (_ : S → ℝ) (_ : ℝ) => Jsel tr φ Cβ n ⊆ S)
      = fun _ _ _ => True := by
    funext S _ _
    rw [h]
    simp
  rw [hev]
  obtain ⟨hpos, hlt⟩ := postNum_univ_pos_lt_top hn D
  unfold postProb
  rw [ENNReal.div_self hpos.ne' hlt.ne]
  simp

/-- **Lemma A.6(2).** If `Π(S₀ ∣ D) > 1/2` then `S₀` is the unique HPM and the MPM. -/
theorem hpm_mpm_of_half (hn : 1 ≤ n) (D : Data n p) (hD : ¬ Exceptional D) (S0 : Finset (Fin p))
    (h : 1 / 2 < postModel D S0) : (∀ S, IsHPM D S → S = S0) ∧ mpm D = S0 := by
  constructor
  · intro S hS
    by_contra hne
    have h1 : postModel D S0 ≤ postModel D S := hS S0
    have h2 : postModel D S + postModel D S0 ≤ 1 :=
      postProb_model_add_le hn D (fun S' => S' = S) (fun S' => S' = S0)
        (fun T hT1 hT2 => hne (hT1.symm.trans hT2))
    linarith
  · ext j
    have hp : |pip D j - (if j ∈ S0 then 1 else 0)| ≤ 1 - postModel D S0 :=
      postProb_model_sub_le hn D hD S0 (fun S => j ∈ S)
    unfold mpm
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    by_cases hj : j ∈ S0
    · rw [if_pos hj, abs_le] at hp
      constructor
      · intro _; exact hj
      · intro _; linarith [hp.1]
    · rw [if_neg hj, sub_zero, abs_le] at hp
      constructor
      · intro hlt; exfalso; linarith [hp.2]
      · intro hh; exact absurd hh hj

/-- **Lemma A.6(3).** `1 - PIP_j ≤ 1 - Π(S ⊇ J)` for `j ∈ J`. -/
theorem one_sub_pip_le (hn : 1 ≤ n) (D : Data n p) (hD : ¬ Exceptional D) {J : Finset (Fin p)}
    {j : Fin p} (hj : j ∈ J) :
    1 - pip D j ≤ 1 - postProb D (fun S _ _ => J ⊆ S) := by
  have h : postProb D (fun S _ _ => J ⊆ S) ≤ postProb D (fun S _ _ => j ∈ S) :=
    postProb_model_mono hn D (fun S hS => hS hj)
  have : pip D j = postProb D (fun S _ _ => j ∈ S) := rfl
  linarith

/-- Markov for an outer-expectation bound: `μ{t ≤ f} ≤ b / t` (`μ` of an arbitrary set is the outer measure). -/
theorem outer_markov {α : Type*} [MeasurableSpace α] {μ : Measure α} {f : α → ℝ≥0∞} {b t : ℝ≥0∞}
    (h : OuterExpLE μ f b) (ht0 : t ≠ 0) (ht : t ≠ ⊤) : μ {x | t ≤ f x} ≤ b / t := by
  obtain ⟨g, hg, hfg, hb⟩ := h
  calc μ {x | t ≤ f x} ≤ μ {x | t ≤ g x} := by
        refine measure_mono fun x hx => ?_
        exact le_trans hx (hfg x)
    _ ≤ (∫⁻ x, g x ∂μ) / t := meas_ge_le_lintegral_div hg.aemeasurable ht0 ht
    _ ≤ b / t := ENNReal.div_le_div_right hb t

end TS
end SmcBvs
