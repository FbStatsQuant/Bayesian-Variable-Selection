import SmcBvs.Thm5.Statement
import SmcBvs.Thm4.Positive
import SmcBvs.Thm4.PosteriorOrderCore

/-!
# Theorem 5: the deterministic scoring statements (worker A1)

Fixed valid data, finite sets of models. Paper: `Manuscript/jrssb_draft/sections/04_main_results.tex` l.635–642
(T(4), T(5)), l.683–685 (C1(a)), l.729 (converse of C2(ii)), l.815–818 (P2); proofs in
`Manuscript/jrssb_draft/appendix/A7_thm5.tex` l.297–310 (T(4), T(5)), l.335–337 (C1(a)), l.674–676 (converse),
l.700–705 (P2), l.319–321 (`MPM̂ ≠ z` forces `D ≥ 1/2`).

Main lemmas (statements identical to the mains of `Thm5/Proof.lean`):
* `T5.thm_bridge_T4`, `T5.thm_bridge_T5`, `T5.thm_bridge_C1a`, `T5.rem_search_P2`;
* the pointwise core of the converse of C2(ii): `T5.addStationary_of_half`, `T5.passH_of_half`;
* extras for C1(b), `rem:search`, the large-sample readings and `cor:visit`: `T5.eq_of_isBestScored_of_half`,
  `T5.piPost_le_half_of_passAGM` (and `…AGP`, `…EV`), `T5.half_le_errPool_of_mpmHat_ne`,
  `T5.half_le_errOf_of_mpmOf_ne`, `T5.list_outputs_of_half`, `T5.abs_zList_div_sub_one_le`.
-/

noncomputable section
open scoped BigOperators
open Finset

namespace SmcBvs.T5

open SmcBvs.Thm4

/-! ## 1. Posterior facts at valid data -/

theorem mem_Omega_of_piPost_pos {n p : ℕ} {D : Data n p} (hD : ValidData D) {S : Finset (Fin p)}
    (h : 0 < piPost D S) : S ∈ Omega D := by
  by_contra hS
  rw [Positive.piPost_eq D hD, ite_eq_right hS] at h
  exact lt_irrefl _ h

theorem piPost_le_one {n p : ℕ} {D : Data n p} (hD : ValidData D) (S : Finset (Fin p)) :
    piPost D S ≤ 1 := by
  by_cases hS : S ∈ Omega D
  · rw [← Positive.piPost_sum_eq_one D hD]
    exact single_le_sum (fun T _ => Positive.piPost_nonneg D hD T) hS
  · rw [Positive.piPost_eq D hD, ite_eq_right hS]
    norm_num

/-- Two distinct models carry total posterior mass at most one. -/
theorem piPost_add_le_one {n p : ℕ} {D : Data n p} (hD : ValidData D) {S z : Finset (Fin p)} (hne : S ≠ z) :
    piPost D S + piPost D z ≤ 1 := by
  have h0 : ∀ T, T ∉ Omega D → piPost D T = 0 := fun T hT => by
    rw [Positive.piPost_eq D hD, ite_eq_right hT]
  by_cases hS : S ∈ Omega D
  · by_cases hz : z ∈ Omega D
    · rw [← Positive.piPost_sum_eq_one D hD, ← sum_pair hne]
      exact sum_le_sum_of_subset_of_nonneg (insert_subset_iff.2 ⟨hS, singleton_subset_iff.2 hz⟩)
        (fun T _ _ => Positive.piPost_nonneg D hD T)
    · rw [h0 z hz, add_zero]
      exact piPost_le_one hD S
  · rw [h0 S hS, zero_add]
    exact piPost_le_one hD z

/-- `γ(S) = π(S) Z` on `Ω` (`A7` l.30). -/
theorem gammaPost_eq {n p : ℕ} {D : Data n p} (hD : ValidData D) {S : Finset (Fin p)} (hS : S ∈ Omega D) :
    gammaPost D S = piPost D S * Zev D := by
  rw [Positive.piPost_eq D hD, ite_eq_left hS, gammaPost, div_mul_cancel₀ _ (Positive.Zev_pos D hD).ne']

/-- If `π(z) > 1/2` then `z` is the `≻`-largest element of `Ω`. -/
theorem isSuccMax_of_half {n p : ℕ} {D : Data n p} (hD : ValidData D) {z : Finset (Fin p)}
    (hz : 1 / 2 < piPost D z) : IsSuccMax D z :=
  ⟨mem_Omega_of_piPost_pos hD (by linarith),
    fun S _ hne => Or.inl (by have := piPost_add_le_one hD hne; linarith)⟩

/-! ## 2. Finite sums of indicator-weighted masses -/

theorem le_sum_ite_of_mem {p : ℕ} {A : Finset (Finset (Fin p))} {f : Finset (Fin p) → ℝ}
    (hf : ∀ S, 0 ≤ f S) {z : Finset (Fin p)} (hz : z ∈ A) {j : Fin p} (hj : j ∈ z) :
    f z ≤ ∑ S ∈ A, if j ∈ S then f S else 0 := by
  have h := single_le_sum (f := fun S => if j ∈ S then f S else 0)
    (fun S _ => by split_ifs; exacts [hf S, le_rfl]) hz
  simpa only [ite_eq_left hj] using h

theorem sum_ite_add_le_of_not_mem {p : ℕ} {A : Finset (Finset (Fin p))} {f : Finset (Fin p) → ℝ}
    (hf : ∀ S, 0 ≤ f S) {z : Finset (Fin p)} (hz : z ∈ A) {j : Fin p} (hj : j ∉ z) :
    (∑ S ∈ A, if j ∈ S then f S else 0) + f z ≤ ∑ S ∈ A, f S := by
  rw [← sum_erase_add A _ hz, ← sum_erase_add A f hz, ite_eq_right hj, add_zero]
  gcongr with S _
  split_ifs
  exacts [le_rfl, hf S]

theorem sum_ite_le {p : ℕ} (A : Finset (Finset (Fin p))) {f : Finset (Fin p) → ℝ} (hf : ∀ S, 0 ≤ f S)
    (j : Fin p) : (∑ S ∈ A, if j ∈ S then f S else 0) ≤ ∑ S ∈ A, f S := by
  gcongr with S _
  split_ifs
  exacts [le_rfl, hf S]

theorem sum_ite_nonneg {p : ℕ} (A : Finset (Finset (Fin p))) {f : Finset (Fin p) → ℝ} (hf : ∀ S, 0 ≤ f S)
    (j : Fin p) : 0 ≤ ∑ S ∈ A, if j ∈ S then f S else 0 :=
  sum_nonneg fun S _ => by split_ifs; exacts [hf S, le_rfl]

/-! ## 3. T(4) -/

theorem pipPost_lower_of_mem {n p : ℕ} {D : Data n p} (hD : ValidData D) {z : Finset (Fin p)}
    (hz : z ∈ Omega D) {j : Fin p} (hj : j ∈ z) : piPost D z ≤ pipPost D j := by
  rw [Positive.pipPost_eq_sum D hD]
  exact le_sum_ite_of_mem (Positive.piPost_nonneg D hD) hz hj

theorem pipPost_upper_of_not_mem {n p : ℕ} {D : Data n p} (hD : ValidData D) {z : Finset (Fin p)}
    (hz : z ∈ Omega D) {j : Fin p} (hj : j ∉ z) : pipPost D j ≤ 1 - piPost D z := by
  have h := sum_ite_add_le_of_not_mem (Positive.piPost_nonneg D hD) hz hj
  rw [Positive.piPost_sum_eq_one D hD, ← Positive.pipPost_eq_sum D hD] at h
  linarith

/-- The `≻`-largest element of a scored set containing a majority model is that model (T(4), last clause). -/
theorem eq_of_isBestScored_of_half {n p : ℕ} {D : Data n p} (hD : ValidData D)
    {Sc : Finset (Finset (Fin p))} {H z : Finset (Fin p)} (hB : IsBestScored D Sc H) (hzSc : z ∈ Sc)
    (hz : 1 / 2 < piPost D z) : H = z :=
  Positive.succMax_eq_of_mem_subset (isSuccMax_of_half hD hz) hB.1 hzSc hB.2.1 hB.2.2

/-- **T(4).** Statement identical to `SmcBvs.thm_bridge_T4`. -/
theorem thm_bridge_T4 {n p : ℕ} (D : Data n p) (hD : ValidData D) (z : Finset (Fin p))
    (hz : 1 / 2 < piPost D z) :
    hpmPost D = z ∧ mpmPost D = z ∧
      ∀ (Sc : Finset (Finset (Fin p))) (H : Finset (Fin p)), IsBestScored D Sc H → (H = z ↔ z ∈ Sc) := by
  have hzΩ : z ∈ Omega D := mem_Omega_of_piPost_pos hD (by linarith)
  refine ⟨(Positive.existsUnique_isSuccMax_D D hD).unique (Positive.isSuccMax_hpmPost D hD)
      (isSuccMax_of_half hD hz), ?_, fun Sc H hB => ⟨fun h => h ▸ hB.2.1,
        fun hzSc => eq_of_isBestScored_of_half hD hB hzSc hz⟩⟩
  ext j
  rw [Positive.mem_mpmPost_iff]
  by_cases hj : j ∈ z
  · simp only [hj, iff_true]
    exact lt_of_lt_of_le hz (pipPost_lower_of_mem hD hzΩ hj)
  · simp only [hj, iff_false, not_lt]
    have := pipPost_upper_of_not_mem hD hzΩ hj
    linarith

/-! ## 4. T(5): list outputs -/

/-- `Z_list / Z = π(T)`. -/
theorem zList_eq {n p : ℕ} {D : Data n p} (hD : ValidData D) {T : Finset (Finset (Fin p))}
    (hT : T ⊆ Omega D) : zList D T = piSet D T * Zev D := by
  rw [zList, piSet, sum_mul]
  exact sum_congr rfl fun S hS => gammaPost_eq hD (hT hS)

theorem zList_div_Zev {n p : ℕ} {D : Data n p} (hD : ValidData D) {T : Finset (Finset (Fin p))}
    (hT : T ⊆ Omega D) : zList D T / Zev D = piSet D T := by
  rw [zList_eq hD hT, mul_div_cancel_right₀ _ (Positive.Zev_pos D hD).ne']

/-- `PIP^list_j = (∑_{S ∈ T, j ∈ S} π(S)) / π(T)`. -/
theorem pipList_eq {n p : ℕ} {D : Data n p} (hD : ValidData D) {T : Finset (Finset (Fin p))}
    (hT : T ⊆ Omega D) (j : Fin p) :
    pipList D T j = (∑ S ∈ T, if j ∈ S then piPost D S else 0) / piSet D T := by
  have hZ := (Positive.Zev_pos D hD).ne'
  have hnum : (∑ S ∈ T.filter (fun S => j ∈ S), gammaPost D S)
      = (∑ S ∈ T, if j ∈ S then piPost D S else 0) * Zev D := by
    rw [sum_filter, sum_mul]
    refine sum_congr rfl fun S hS => ?_
    split_ifs
    · exact gammaPost_eq hD (hT hS)
    · rw [zero_mul]
  rw [pipList, hnum, zList_eq hD hT, mul_div_mul_right _ _ hZ]

/-- The algebraic core of the first display of T(5) (`A7` l.302–305). -/
theorem abs_div_sub_le {a b c : ℝ} (ha : 0 ≤ a) (hab : a ≤ b) (hb : 0 < b) (hb1 : b ≤ 1) (hc : 0 ≤ c)
    (hc1 : c ≤ 1 - b) : |a / b - (c + a)| ≤ 1 - b := by
  have hx : a / b * b = a := div_mul_cancel₀ a hb.ne'
  have h2 : a / b ≤ 1 := (div_le_one hb).2 hab
  have hx0 : 0 ≤ a / b := div_nonneg ha hb.le
  have h1 : a ≤ a / b := by nlinarith [mul_nonneg hx0 (sub_nonneg.2 hb1)]
  have h3 : a / b - a ≤ 1 - b := by nlinarith [mul_nonneg (sub_nonneg.2 h2) (sub_nonneg.2 hb1)]
  rw [abs_le]
  constructor <;> linarith

/-- Shared setting of T(5): `z ∈ T ⊆ Ω`. -/
theorem piSet_bounds {n p : ℕ} {D : Data n p} (hD : ValidData D) {T : Finset (Finset (Fin p))}
    (hT : T ⊆ Omega D) {z : Finset (Fin p)} (hzT : z ∈ T) :
    piPost D z ≤ piSet D T ∧ piSet D T ≤ 1 ∧ 0 < piPost D z := by
  have hπ := Positive.piPost_nonneg D hD
  refine ⟨single_le_sum (fun S _ => hπ S) hzT, ?_, Positive.piPost_pos_of_mem_Omega D hD (hT hzT)⟩
  rw [← Positive.piPost_sum_eq_one D hD]
  exact sum_le_sum_of_subset_of_nonneg hT fun S _ _ => hπ S

theorem abs_pipList_sub_pipPost_le {n p : ℕ} {D : Data n p} (hD : ValidData D) {T : Finset (Finset (Fin p))}
    (hT : T ⊆ Omega D) {z : Finset (Fin p)} (hzT : z ∈ T) (j : Fin p) :
    |pipList D T j - pipPost D j| ≤ 1 - piSet D T := by
  have hπ := Positive.piPost_nonneg D hD
  obtain ⟨hzb, hb1, hz0⟩ := piSet_bounds hD hT hzT
  have hsplit := sum_sdiff hT (f := fun S => if j ∈ S then piPost D S else 0)
  have hsplit1 := sum_sdiff hT (f := piPost D)
  rw [Positive.piPost_sum_eq_one D hD] at hsplit1
  rw [pipList_eq hD hT, Positive.pipPost_eq_sum D hD, ← hsplit]
  refine abs_div_sub_le (sum_ite_nonneg _ hπ j) (sum_ite_le _ hπ j) (lt_of_lt_of_le hz0 hzb) hb1
    (sum_ite_nonneg _ hπ j) ?_
  have := sum_ite_le (Omega D \ T) hπ j
  rw [piSet]
  linarith

theorem abs_pipList_sub_indZ_le {n p : ℕ} {D : Data n p} (hD : ValidData D) {T : Finset (Finset (Fin p))}
    (hT : T ⊆ Omega D) {z : Finset (Fin p)} (hzT : z ∈ T) (j : Fin p) :
    |pipList D T j - indZ z j| ≤ deltaZ D z := by
  have hπ := Positive.piPost_nonneg D hD
  obtain ⟨hzb, hb1, hz0⟩ := piSet_bounds hD hT hzT
  have hb : 0 < piSet D T := lt_of_lt_of_le hz0 hzb
  rw [pipList_eq hD hT, deltaZ, indZ]
  set a := ∑ S ∈ T, if j ∈ S then piPost D S else 0 with ha_def
  set b := piSet D T with hb_def
  have ha0 : 0 ≤ a := sum_ite_nonneg _ hπ j
  have hab : a ≤ b := sum_ite_le _ hπ j
  have hx : a / b * b = a := div_mul_cancel₀ a hb.ne'
  have hx0 : 0 ≤ a / b := div_nonneg ha0 hb.le
  have hx1 : a / b ≤ 1 := (div_le_one hb).2 hab
  split_ifs with hj
  · have hza : piPost D z ≤ a := le_sum_ite_of_mem hπ hzT hj
    have h1 : a ≤ a / b := by nlinarith [mul_nonneg hx0 (sub_nonneg.2 hb1)]
    rw [abs_le]
    constructor <;> linarith
  · have hza : a + piPost D z ≤ b := sum_ite_add_le_of_not_mem hπ hzT hj
    have h1 : a / b ≤ 1 - piPost D z := by
      by_contra hcon
      rw [not_le] at hcon
      nlinarith [mul_nonneg hz0.le (sub_nonneg.2 hb1), mul_lt_mul_of_pos_right hcon hb]
    rw [sub_zero, abs_of_nonneg hx0]
    exact h1

theorem mpmList_eq_of_half {n p : ℕ} {D : Data n p} (hD : ValidData D) {T : Finset (Finset (Fin p))}
    (hT : T ⊆ Omega D) {z : Finset (Fin p)} (hzT : z ∈ T) (hz : 1 / 2 < piPost D z) : mpmList D T = z := by
  ext j
  have h := abs_le.1 (abs_pipList_sub_indZ_le hD hT hzT j)
  rw [deltaZ, indZ] at h
  simp only [mpmList, mem_filter, mem_univ, true_and]
  by_cases hj : j ∈ z
  · rw [ite_eq_left hj] at h
    simp only [hj, iff_true]
    linarith [h.1]
  · rw [ite_eq_right hj] at h
    simp only [hj, iff_false, not_lt]
    linarith [h.2]

/-- The top store contains a majority model of the scored set (T(5), last clause). -/
theorem mem_of_isTopStore_of_half {n p : ℕ} {D : Data n p} (hD : ValidData D)
    {Sc T : Finset (Finset (Fin p))} {z : Finset (Fin p)} (hSc : Sc ⊆ Omega D) (hzSc : z ∈ Sc)
    (hz : 1 / 2 < piPost D z) (hTS : IsTopStore D Sc T) : z ∈ T := by
  by_contra hzT
  obtain ⟨hTsub, hcard, htop⟩ := hTS
  have hpos : 0 < T.card := by
    rw [hcard]
    exact lt_min (card_pos.2 ⟨z, hzSc⟩) (by omega)
  obtain ⟨S, hS⟩ := card_pos.1 hpos
  have h1 : modelGt D S z := htop S hS z hzSc hzT
  have hne : S ≠ z := fun h => hzT (h ▸ hS)
  have h2 : modelGt D z S := (isSuccMax_of_half hD hz).2 S (hSc (hTsub hS)) hne
  exact Positive.modelGt_asymm h1 h2

/-- **T(5).** Statement identical to `SmcBvs.thm_bridge_T5`. -/
theorem thm_bridge_T5 {n p : ℕ} (D : Data n p) (hD : ValidData D) (z : Finset (Fin p)) :
    (∀ T : Finset (Finset (Fin p)), T ⊆ Omega D → z ∈ T →
      (∀ j, |pipList D T j - pipPost D j| ≤ 1 - piSet D T) ∧ 1 - piSet D T ≤ deltaZ D z ∧
      (∀ j, |pipList D T j - indZ z j| ≤ deltaZ D z) ∧
      1 - deltaZ D z ≤ zList D T / Zev D ∧ zList D T / Zev D ≤ 1 ∧
      (1 / 2 < piPost D z → mpmList D T = z)) ∧
    (∀ Sc T : Finset (Finset (Fin p)), Sc ⊆ Omega D → z ∈ Sc → 1 / 2 < piPost D z → IsTopStore D Sc T →
      z ∈ T) := by
  refine ⟨fun T hT hzT => ?_, fun Sc T hSc hzSc hz hTS => mem_of_isTopStore_of_half hD hSc hzSc hz hTS⟩
  obtain ⟨hzb, hb1, _⟩ := piSet_bounds hD hT hzT
  rw [zList_div_Zev hD hT, deltaZ]
  exact ⟨abs_pipList_sub_pipPost_le hD hT hzT, by linarith, abs_pipList_sub_indZ_le hD hT hzT,
    by linarith, hb1, mpmList_eq_of_half hD hT hzT⟩

/-- `|Z_list / Z - 1| ≤ δ_z` for a list `z ∈ T ⊆ Ω` (the form used in the large-sample readings). -/
theorem abs_zList_div_sub_one_le {n p : ℕ} {D : Data n p} (hD : ValidData D) {T : Finset (Finset (Fin p))}
    (hT : T ⊆ Omega D) {z : Finset (Fin p)} (hzT : z ∈ T) : |zList D T / Zev D - 1| ≤ deltaZ D z := by
  obtain ⟨hzb, hb1, _⟩ := piSet_bounds hD hT hzT
  rw [zList_div_Zev hD hT, deltaZ, abs_le]
  constructor <;> linarith

/-- The list-output conclusions of `rem:search`'s display at fixed data (`A7` l.700–703). -/
theorem list_outputs_of_half {n p : ℕ} {D : Data n p} (hD : ValidData D) {Sc T : Finset (Finset (Fin p))}
    {H z : Finset (Fin p)} (hB : IsBestScored D Sc H) (hTS : IsTopStore D Sc T) (hzSc : z ∈ Sc)
    (hz : 1 / 2 < piPost D z) :
    H = z ∧ mpmList D T = z ∧ (∀ j, |pipList D T j - indZ z j| ≤ deltaZ D z) ∧
      piPost D z ≤ zList D T / Zev D := by
  have hT : T ⊆ Omega D := hTS.1.trans hB.1
  have hzT : z ∈ T := mem_of_isTopStore_of_half hD hB.1 hzSc hz hTS
  obtain ⟨hzb, -, -⟩ := piSet_bounds hD hT hzT
  refine ⟨eq_of_isBestScored_of_half hD hB hzSc hz, mpmList_eq_of_half hD hT hzT hz,
    abs_pipList_sub_indZ_le hD hT hzT, ?_⟩
  rw [zList_div_Zev hD hT]
  exact hzb

/-! ## 5. C1(a) -/

/-- **C1(a).** Statement identical to `SmcBvs.thm_bridge_C1a`. -/
theorem thm_bridge_C1a {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p) (c : Calib)
    {R : ℕ} (u : Fin R → ℕ → ℝ) (z : Finset (Fin p)) (hz : z ∈ Omega D) (t : ℝ) :
    (passAGM D ss c u z → mpmHat D ss c u = z) ∧
    (passAGP D ss c u z t → errPool D ss c z u ≤ t) ∧
    (passEV D ss c u z t →
      piPost D z * (1 - t) ≤ ZhatPool D ss c u / Zev D ∧ ZhatPool D ss c u / Zev D ≤ piPost D z * (1 + t) ∧
      |ZhatPool D ss c u / Zev D - 1| ≤ t + deltaZ D z) := by
  refine ⟨fun h => h, fun h => h, fun h => ?_⟩
  have hZ := Positive.Zev_pos D hD
  have hπ := Positive.piPost_pos_of_mem_Omega D hD hz
  have hπ1 := piPost_le_one hD z
  have hg := gammaPost_eq hD hz
  unfold passEV at h
  set x := ZhatPool D ss c u / gammaPost D z with hx_def
  have hkey : ZhatPool D ss c u / Zev D = piPost D z * x := by
    have hπ' := hπ.ne'
    have hZ' := hZ.ne'
    rw [hx_def, hg]
    field_simp
  rw [hkey, deltaZ]
  have ht : 0 ≤ t := (abs_nonneg _).trans h
  obtain ⟨hl, hu⟩ := abs_le.1 h
  have h1 : piPost D z * (1 - t) ≤ piPost D z * x := mul_le_mul_of_nonneg_left (by linarith) hπ.le
  have h2 : piPost D z * x ≤ piPost D z * (1 + t) := mul_le_mul_of_nonneg_left (by linarith) hπ.le
  have h3 : piPost D z * t ≤ t := by nlinarith
  exact ⟨h1, h2, abs_le.2 ⟨by linarith, by linarith⟩⟩

/-- The three checks of C1(b), in the contrapositive form "check passes at `H` and the output is wrong ⇒ `H ≠ z`". -/
theorem ne_of_passAGM {n p : ℕ} {D : Data n p} {ss : SamplerSettings p} {c : Calib} {R : ℕ}
    {u : Fin R → ℕ → ℝ} {H z : Finset (Fin p)} (h : passAGM D ss c u H) (hne : mpmHat D ss c u ≠ z) :
    ¬ H = z := fun hH => hne (hH ▸ h)

theorem ne_of_passAGP {n p : ℕ} {D : Data n p} {ss : SamplerSettings p} {c : Calib} {R : ℕ}
    {u : Fin R → ℕ → ℝ} {H z : Finset (Fin p)} {t : ℝ} (h : passAGP D ss c u H t)
    (hlt : t < errPool D ss c z u) : ¬ H = z := fun hH => by
  subst hH
  exact absurd h (not_le.2 hlt)

theorem ne_of_passEV {n p : ℕ} {D : Data n p} (hD : ValidData D) {ss : SamplerSettings p} {c : Calib} {R : ℕ}
    {u : Fin R → ℕ → ℝ} {H z : Finset (Fin p)} (hz : z ∈ Omega D) {t : ℝ} (h : passEV D ss c u H t)
    (hlt : t + deltaZ D z < |ZhatPool D ss c u / Zev D - 1|) : ¬ H = z := fun hH => by
  subst hH
  exact absurd ((thm_bridge_C1a D hD ss c u H hz t).2.2 h).2.2 (not_le.2 hlt)

/-- C1(b), (AG-M): the false-pass event is contained in `{z ∉ Sc} ∪ {π(z) ≤ 1/2}`. -/
theorem piPost_le_half_of_passAGM {n p : ℕ} {D : Data n p} (hD : ValidData D) {ss : SamplerSettings p}
    {c : Calib} {R : ℕ} {u : Fin R → ℕ → ℝ} {Sc : Finset (Finset (Fin p))} {H z : Finset (Fin p)}
    (hB : IsBestScored D Sc H) (hzSc : z ∈ Sc) (h : passAGM D ss c u H) (hne : mpmHat D ss c u ≠ z) :
    piPost D z ≤ 1 / 2 :=
  not_lt.1 fun hz => ne_of_passAGM h hne (eq_of_isBestScored_of_half hD hB hzSc hz)

/-- C1(b), (AG-P)_t: the false-pass event is contained in `{z ∉ Sc} ∪ {π(z) ≤ 1/2}`. -/
theorem piPost_le_half_of_passAGP {n p : ℕ} {D : Data n p} (hD : ValidData D) {ss : SamplerSettings p}
    {c : Calib} {R : ℕ} {u : Fin R → ℕ → ℝ} {Sc : Finset (Finset (Fin p))} {H z : Finset (Fin p)} {t : ℝ}
    (hB : IsBestScored D Sc H) (hzSc : z ∈ Sc) (h : passAGP D ss c u H t) (hlt : t < errPool D ss c z u) :
    piPost D z ≤ 1 / 2 :=
  not_lt.1 fun hz => ne_of_passAGP h hlt (eq_of_isBestScored_of_half hD hB hzSc hz)

/-- C1(b), (EV)_t: the false-pass event is contained in `{z ∉ Sc} ∪ {π(z) ≤ 1/2}`. -/
theorem piPost_le_half_of_passEV {n p : ℕ} {D : Data n p} (hD : ValidData D) {ss : SamplerSettings p}
    {c : Calib} {R : ℕ} {u : Fin R → ℕ → ℝ} {Sc : Finset (Finset (Fin p))} {H z : Finset (Fin p)} {t : ℝ}
    (hB : IsBestScored D Sc H) (hzSc : z ∈ Sc) (h : passEV D ss c u H t)
    (hlt : t + deltaZ D z < |ZhatPool D ss c u / Zev D - 1|) : piPost D z ≤ 1 / 2 :=
  not_lt.1 fun hz => ne_of_passEV hD (hB.1 hzSc) h hlt (eq_of_isBestScored_of_half hD hB hzSc hz)

/-! ## 6. `MPM̂ ≠ z` forces `D ≥ 1/2` (`A7` l.319–321) -/

/-- A pooled estimate whose median model is not `z` is at distance at least one half from `1{· ∈ z}`. -/
theorem half_le_iSup_of_filter_ne {p : ℕ} (f : Fin p → ℝ) (z : Finset (Fin p))
    (hne : univ.filter (fun j => 1 / 2 < f j) ≠ z) : 1 / 2 ≤ ⨆ j : Fin p, |f j - indZ z j| := by
  by_contra hlt
  rw [not_le] at hlt
  have hj : ∀ j, |f j - indZ z j| < 1 / 2 := fun j =>
    lt_of_le_of_lt (le_ciSup (Finite.bddAbove_range fun j => |f j - indZ z j|) j) hlt
  apply hne
  ext j
  have h := abs_lt.1 (hj j)
  rw [indZ] at h
  simp only [mem_filter, mem_univ, true_and]
  by_cases hjz : j ∈ z
  · rw [ite_eq_left hjz] at h
    simp only [hjz, iff_true]
    linarith [h.1]
  · rw [ite_eq_right hjz] at h
    simp only [hjz, iff_false, not_lt]
    linarith [h.2]

/-- `MPM̂ ≠ z ⇒ D ≥ 1/2` (no hypothesis on the estimates). -/
theorem half_le_errPool_of_mpmHat_ne {n p : ℕ} (D : Data n p) (ss : SamplerSettings p) (c : Calib) {R : ℕ}
    (u : Fin R → ℕ → ℝ) (z : Finset (Fin p)) (hne : mpmHat D ss c u ≠ z) : 1 / 2 ≤ errPool D ss c z u := by
  unfold errPool
  exact half_le_iSup_of_filter_ne (pipHatPool D ss c u) z hne

/-- The same on an output record: `MPM̂ ≠ z ⇒ D ≥ 1/2`. -/
theorem half_le_errOf_of_mpmOf_ne {p R : ℕ} (o : RunOut p R) (z : Finset (Fin p)) (hne : o.mpmOf ≠ z) :
    1 / 2 ≤ o.errOf z := by
  unfold RunOut.errOf
  exact half_le_iSup_of_filter_ne o.pipOf z hne

/-! ## 7. Converse of C2(ii), pointwise core (`A7` l.674–676) -/

/-- If `π(z) > 1/2` then `z` is add-stationary: `γ(z ∪ {j}) ≤ Z δ_z < Z π(z) = γ(z)`. -/
theorem addStationary_of_half {n p : ℕ} {D : Data n p} (hD : ValidData D) {z : Finset (Fin p)}
    (hz : 1 / 2 < piPost D z) : AddStationary D z := by
  intro j hj hins
  have hzΩ : z ∈ Omega D := mem_Omega_of_piPost_pos hD (by linarith)
  have hne : insert j z ≠ z := fun h => hj (h ▸ mem_insert_self j z)
  have hsum := piPost_add_le_one hD hne
  rw [gammaPost_eq hD hins, gammaPost_eq hD hzΩ]
  exact mul_le_mul_of_nonneg_right (by linarith) (Positive.Zev_pos D hD).le

/-- If `π(z) > 1/2` and `|z| ≤ u` then (H) passes at `z`. -/
theorem passH_of_half {n p : ℕ} {D : Data n p} (hD : ValidData D) {z : Finset (Fin p)}
    (hz : 1 / 2 < piPost D z) (hcard : z.card ≤ uCap) : PassH D z :=
  ⟨hcard, addStationary_of_half hD hz⟩

/-! ## 8. Remark `rem:search`, condition P2 -/

/-- **`rem:search`, P2.** Statement identical to `SmcBvs.rem_search_P2`. -/
theorem rem_search_P2 {n p : ℕ} (D : Data n p) (hD : ValidData D) (ss : SamplerSettings p)
    (Sc : Finset (Finset (Fin p))) (hP2 : BlocksScored D ss Sc) (S : Finset (Fin p)) :
    ((∃ b : Fin ss.J, S ⊆ ss.blocks.block b) → 2 * S.card ≤ n → S ∈ Sc) ∧
    (S.card = 1 → 2 ≤ n → S ∈ Sc) := by
  have key : ∀ S : Finset (Fin p), (∃ b : Fin ss.J, S ⊆ ss.blocks.block b) → 2 * S.card ≤ n → S ∈ Sc := by
    rintro S ⟨b, hb⟩ h2
    refine hP2 b S hb ?_
    rw [Positive.Kc_eq D hD, capK]
    have hp : S.card ≤ p := by simpa using card_le_univ S
    exact le_min hp (by omega)
  refine ⟨key S, fun h1 h2 => ?_⟩
  obtain ⟨j, rfl⟩ := card_eq_one.1 h1
  refine key {j} ⟨ss.blocks.blockOf j, ?_⟩ (by simpa using h2)
  rw [singleton_subset_iff, BlockPartition.block, mem_filter]
  exact ⟨mem_univ _, rfl⟩

end SmcBvs.T5
