import Mathlib

/-!
# Lemma T, combinatorial part (T.md §T.1 (T3)–(T5), §T.2 Lemma T-G)

* `sum_choose_le_pow`   : (T3) `∑_{i ≤ k} C(m, i) ≤ (e m / k)^k` for `1 ≤ k ≤ m`.
* `halfFam_card_le`     : (T4)+(T5) the open half-space traces on `m` indexed points (for the
  `(|T| + 1)`-dimensional space of affine functions of the coordinates in `T`) number at most
  `∑_{k ≤ |T|+1} C(m, k)` (Mathlib's Sauer–Shelah `Finset.card_shatterer_le_sum_vcDim`).
* `trace_cover`        : (Lemma T-G) the traces of the level sets `{x | r < |a + u ⬝ᵥ x|}` with `|supp u| ≤ d`
  on any indexed point set are covered by `≤ C(P, d) Φ_{d+1}(m)²` index sets.
* `trace_cover_le`     : the bound `(eP/d)^d (em/(d+1))^{2(d+1)}`.
-/

noncomputable section
open scoped BigOperators Classical
open Finset

namespace SmcBvs.Transfer

/-- (T3). -/
theorem sum_choose_le_pow (k m : ℕ) (hk : 1 ≤ k) (hkm : k ≤ m) :
    (∑ i ∈ range (k + 1), (m.choose i : ℝ)) ≤ (Real.exp 1 * m / k) ^ k := by
  have hm : (0 : ℝ) < m := by exact_mod_cast lt_of_lt_of_le hk hkm
  have hk' : (0 : ℝ) < k := by exact_mod_cast hk
  set r : ℝ := k / m with hr
  have hr0 : 0 < r := by positivity
  have hr1 : r ≤ 1 := by rw [hr, div_le_one hm]; exact_mod_cast hkm
  have h1 : r ^ k * ∑ i ∈ range (k + 1), (m.choose i : ℝ)
      ≤ ∑ i ∈ range (k + 1), (m.choose i : ℝ) * r ^ i := by
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun i hi => ?_
    have hik : i ≤ k := Nat.lt_succ_iff.mp (Finset.mem_range.mp hi)
    have : r ^ k ≤ r ^ i := pow_le_pow_of_le_one hr0.le hr1 hik
    have h0 : (0 : ℝ) ≤ (m.choose i : ℝ) := Nat.cast_nonneg _
    nlinarith
  have h2 : ∑ i ∈ range (k + 1), (m.choose i : ℝ) * r ^ i
      ≤ ∑ i ∈ range (m + 1), (m.choose i : ℝ) * r ^ i := by
    apply Finset.sum_le_sum_of_subset_of_nonneg
    · intro i hi
      simp only [Finset.mem_range] at hi ⊢
      omega
    · intros; positivity
  have h3 : ∑ i ∈ range (m + 1), (m.choose i : ℝ) * r ^ i = (1 + r) ^ m := by
    rw [show (1 + r) = r + 1 by ring, add_pow]
    refine Finset.sum_congr rfl fun i _ => by simp [mul_comm]
  have h4 : (1 + r) ^ m ≤ Real.exp k := by
    have : 1 + r ≤ Real.exp r := by linarith [Real.add_one_le_exp r]
    calc (1 + r) ^ m ≤ (Real.exp r) ^ m := pow_le_pow_left₀ (by linarith) this m
      _ = Real.exp k := by
        rw [← Real.exp_nat_mul, hr]; congr 1; field_simp
  have hrk : 0 < r ^ k := pow_pos hr0 k
  have h5 : ∑ i ∈ range (k + 1), (m.choose i : ℝ) ≤ Real.exp k / r ^ k := by
    rw [le_div_iff₀ hrk, mul_comm]
    linarith
  calc ∑ i ∈ range (k + 1), (m.choose i : ℝ) ≤ Real.exp k / r ^ k := h5
    _ = (Real.exp 1 * m / k) ^ k := by
      rw [← Real.exp_one_pow, hr, div_pow, div_pow, mul_pow]
      field_simp

variable {P : ℕ} {ι : Type*} [Fintype ι]

/-- The traces on `z` of the open half-spaces `{x | 0 < ∑_{j ∈ T} w_j x_j + β}`. -/
def halfFam (T : Finset (Fin P)) (z : ι → (Fin P → ℝ)) : Finset (Finset ι) :=
  (Set.toFinite {t : Finset ι | ∃ (w : Fin P → ℝ) (β : ℝ),
    t = Finset.univ.filter fun i => 0 < ∑ j ∈ T, w j * z i j + β}).toFinset

theorem mem_halfFam {T : Finset (Fin P)} {z : ι → (Fin P → ℝ)} {t : Finset ι} :
    t ∈ halfFam T z ↔ ∃ (w : Fin P → ℝ) (β : ℝ),
      t = Finset.univ.filter fun i => 0 < ∑ j ∈ T, w j * z i j + β := by
  simp [halfFam]

/-- (T5): a shattered index set has at most `|T| + 1` elements. -/
theorem halfFam_shatters_card_le {T : Finset (Fin P)} {z : ι → (Fin P → ℝ)} {s : Finset ι}
    (hs : (halfFam T z).Shatters s) : s.card ≤ T.card + 1 := by
  by_contra hlt
  have hlt := not_le.mp hlt
  -- the vectors `(z_i|_T, 1)` indexed by `s` are linearly dependent
  let v : s → (T → ℝ) × ℝ := fun i => (fun j => z i j, 1)
  have hdep : ¬ LinearIndependent ℝ v := by
    intro hli
    have := hli.fintype_card_le_finrank
    simp [Module.finrank_prod, Module.finrank_fintype_fun_eq_card] at this
    omega
  obtain ⟨g, hg, i0, hi0⟩ := Fintype.not_linearIndependent_iff.mp hdep
  -- normalise so that some coefficient is positive
  obtain ⟨g, hg, i1, hi1⟩ : ∃ g : s → ℝ, ∑ i, g i • v i = 0 ∧ ∃ i, 0 < g i := by
    rcases lt_or_gt_of_ne hi0 with h | h
    · refine ⟨fun i => - g i, ?_, i0, by linarith⟩
      simp only [neg_smul, Finset.sum_neg_distrib, hg, neg_zero]
    · exact ⟨g, hg, i0, h⟩
  have hg1 : ∀ j : T, ∑ i, g i * z i j = 0 := by
    intro j
    have := congrArg (fun p => p.1 j) hg
    simpa [v, Prod.fst_sum, Finset.sum_apply] using this
  have hg2 : ∑ i, g i = 0 := by
    have := congrArg (fun p => p.2) hg
    simpa [v, Prod.snd_sum] using this
  -- shattering gives an affine function realising the sign pattern of `g`
  obtain ⟨u, hu, hsu⟩ := hs (t := s.filter fun i => ∃ h : i ∈ s, 0 < g ⟨i, h⟩) (Finset.filter_subset _ _)
  obtain ⟨w, β, rfl⟩ := mem_halfFam.mp hu
  have key : ∀ i : s, (0 < g i ↔ 0 < ∑ j ∈ T, w j * z i j + β) := by
    intro i
    have := Finset.ext_iff.mp hsu i
    simp only [Finset.mem_inter, Finset.mem_filter, Finset.mem_univ, true_and] at this
    constructor
    · intro hpos
      exact (this.mpr ⟨i.2, i.2, hpos⟩).2
    · intro hpos
      obtain ⟨_, h, hh⟩ := this.mp ⟨i.2, hpos⟩
      exact hh
  set h : s → ℝ := fun i => ∑ j ∈ T, w j * z i j + β with hh
  have hsum : ∑ i, g i * h i = 0 := by
    have a1 : ∑ i, g i * ∑ j ∈ T, w j * z i j = ∑ j ∈ T, w j * ∑ i, g i * z i j := by
      simp_rw [Finset.mul_sum]
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun i _ => by ring
    have a2 : ∑ i, g i * β = β * ∑ i, g i := by
      rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => mul_comm _ _
    have e1 : ∑ i, g i * h i = ∑ j ∈ T, w j * (∑ i, g i * z i j) + β * ∑ i, g i := by
      simp only [hh, mul_add, Finset.sum_add_distrib]
      rw [a1, a2]
    rw [e1, hg2]
    have : ∀ j ∈ T, ∑ i, g i * z i j = 0 := fun j hj => hg1 ⟨j, hj⟩
    rw [Finset.sum_eq_zero (fun j hj => by rw [this j hj, mul_zero])]
    ring
  have hnn : ∀ i : s, 0 ≤ g i * h i := by
    intro i
    by_cases hp : 0 < g i
    · exact (mul_pos hp ((key i).mp hp)).le
    · have hq : ¬ 0 < h i := fun hq => hp ((key i).mpr hq)
      exact mul_nonneg_of_nonpos_of_nonpos (not_lt.mp hp) (not_lt.mp hq)
  have hpos : 0 < g i1 * h i1 := mul_pos hi1 ((key i1).mp hi1)
  have : 0 < ∑ i, g i * h i :=
    lt_of_lt_of_le hpos (Finset.single_le_sum (fun i _ => hnn i) (Finset.mem_univ i1))
  linarith

theorem halfFam_vcDim_le (T : Finset (Fin P)) (z : ι → (Fin P → ℝ)) :
    (halfFam T z).vcDim ≤ T.card + 1 := by
  unfold Finset.vcDim
  refine Finset.sup_le fun s hs => ?_
  exact halfFam_shatters_card_le (Finset.mem_shatterer.mp hs)

/-- (T4) + (T5). -/
theorem halfFam_card_le (T : Finset (Fin P)) (z : ι → (Fin P → ℝ)) :
    (halfFam T z).card ≤ ∑ k ∈ range (T.card + 2), (Fintype.card ι).choose k := by
  refine (Finset.card_le_card_shatterer _).trans
    (Finset.card_shatterer_le_sum_vcDim.trans ?_)
  refine Finset.sum_le_sum_of_subset ?_
  intro k hk
  simp only [Finset.mem_Iic] at hk
  simp only [Finset.mem_range]
  have := halfFam_vcDim_le T z
  omega

/-- The trace on `z` of `{x | r < |a + u ⬝ᵥ x|}`. -/
def levelTrace (z : ι → (Fin P → ℝ)) (a : ℝ) (u : Fin P → ℝ) (r : ℝ) : Finset ι :=
  Finset.univ.filter fun i => r < |a + u ⬝ᵥ z i|

/-- Lemma T-G (cover form). -/
theorem trace_cover (d : ℕ) (hdP : d ≤ P) (z : ι → (Fin P → ℝ)) :
    ∃ 𝒯 : Finset (Finset ι),
      (𝒯.card : ℝ) ≤ (P.choose d : ℝ) * (∑ k ∈ range (d + 2), ((Fintype.card ι).choose k : ℝ)) ^ 2 ∧
      ∀ (a : ℝ) (u : Fin P → ℝ) (r : ℝ),
        (Finset.univ.filter fun j => u j ≠ 0).card ≤ d → levelTrace z a u r ∈ 𝒯 := by
  refine ⟨(Finset.powersetCard d (Finset.univ : Finset (Fin P))).biUnion fun T =>
      (halfFam T z ×ˢ halfFam T z).image fun p => p.1 ∪ p.2, ?_, ?_⟩
  · set Φ : ℝ := ∑ k ∈ range (d + 2), ((Fintype.card ι).choose k : ℝ) with hΦ
    have hbound : ∀ T ∈ Finset.powersetCard d (Finset.univ : Finset (Fin P)),
        (((halfFam T z ×ˢ halfFam T z).image fun p => p.1 ∪ p.2).card : ℝ) ≤ Φ ^ 2 := by
      intro T hT
      have hTc : T.card = d := (Finset.mem_powersetCard.mp hT).2
      have h1 : (halfFam T z).card ≤ ∑ k ∈ range (d + 2), (Fintype.card ι).choose k := by
        have := halfFam_card_le T z
        rwa [hTc] at this
      have h1' : ((halfFam T z).card : ℝ) ≤ Φ := by
        rw [hΦ]; exact_mod_cast h1
      calc (((halfFam T z ×ˢ halfFam T z).image fun p => p.1 ∪ p.2).card : ℝ)
          ≤ ((halfFam T z ×ˢ halfFam T z).card : ℝ) := by
            exact_mod_cast Finset.card_image_le
        _ = ((halfFam T z).card : ℝ) ^ 2 := by rw [Finset.card_product]; push_cast; ring
        _ ≤ Φ ^ 2 := by gcongr
    calc ((((Finset.powersetCard d (Finset.univ : Finset (Fin P))).biUnion fun T =>
          (halfFam T z ×ˢ halfFam T z).image fun p => p.1 ∪ p.2).card : ℕ) : ℝ)
        ≤ ∑ T ∈ Finset.powersetCard d (Finset.univ : Finset (Fin P)),
            (((halfFam T z ×ˢ halfFam T z).image fun p => p.1 ∪ p.2).card : ℝ) := by
          exact_mod_cast Finset.card_biUnion_le
      _ ≤ ∑ T ∈ Finset.powersetCard d (Finset.univ : Finset (Fin P)), Φ ^ 2 :=
          Finset.sum_le_sum hbound
      _ = (P.choose d : ℝ) * Φ ^ 2 := by
          rw [Finset.sum_const, Finset.card_powersetCard, Finset.card_univ, Fintype.card_fin,
            nsmul_eq_mul]
  · intro a u r hsupp
    obtain ⟨T, hsub, hT⟩ := Finset.exists_superset_card_eq hsupp (by simpa using hdP)
    rw [Finset.mem_biUnion]
    refine ⟨T, Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _, hT⟩, ?_⟩
    rw [Finset.mem_image]
    have hu : ∀ j ∉ T, u j = 0 := by
      intro j hj
      by_contra hne
      exact hj (hsub (by simp [hne]))
    have hdot : ∀ i, u ⬝ᵥ z i = ∑ j ∈ T, u j * z i j := by
      intro i
      unfold dotProduct
      symm
      refine Finset.sum_subset (Finset.subset_univ _) ?_
      intro j _ hj
      rw [hu j hj, zero_mul]
    refine ⟨(Finset.univ.filter fun i => 0 < ∑ j ∈ T, u j * z i j + (a - r),
      Finset.univ.filter fun i => 0 < ∑ j ∈ T, (-u) j * z i j + (-a - r)), ?_, ?_⟩
    · rw [Finset.mem_product]
      exact ⟨mem_halfFam.mpr ⟨u, a - r, rfl⟩, mem_halfFam.mpr ⟨-u, -a - r, rfl⟩⟩
    · ext i
      simp only [levelTrace, Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and,
        hdot, Pi.neg_apply, neg_mul, Finset.sum_neg_distrib]
      rw [lt_abs]
      constructor
      · rintro (h | h) <;> [left; right] <;> linarith
      · rintro (h | h) <;> [left; right] <;> linarith

/-- The numerical form of the growth bound. -/
theorem trace_cover_le (d : ℕ) (hd1 : 1 ≤ d) (hdP : d ≤ P) (m : ℕ) (hm : d + 1 ≤ m) :
    (P.choose d : ℝ) * (∑ k ∈ range (d + 2), (m.choose k : ℝ)) ^ 2 ≤
      (Real.exp 1 * P / d) ^ d * (Real.exp 1 * m / (d + 1 : ℕ)) ^ (2 * (d + 1)) := by
  have h1 : (P.choose d : ℝ) ≤ (Real.exp 1 * P / d) ^ d := by
    refine le_trans ?_ (sum_choose_le_pow d P hd1 hdP)
    exact Finset.single_le_sum (f := fun i => (P.choose i : ℝ)) (fun i _ => Nat.cast_nonneg _)
      (Finset.mem_range.mpr (Nat.lt_succ_self d))
  have h2 := sum_choose_le_pow (d + 1) m (by omega) hm
  have h0 : 0 ≤ ∑ k ∈ range (d + 2), (m.choose k : ℝ) := Finset.sum_nonneg fun _ _ => Nat.cast_nonneg _
  calc (P.choose d : ℝ) * (∑ k ∈ range (d + 2), (m.choose k : ℝ)) ^ 2
      ≤ (Real.exp 1 * P / d) ^ d * ((Real.exp 1 * m / (d + 1 : ℕ)) ^ (d + 1)) ^ 2 := by
        gcongr
    _ = _ := by rw [← pow_mul, mul_comm (d + 1) 2]

end SmcBvs.Transfer
