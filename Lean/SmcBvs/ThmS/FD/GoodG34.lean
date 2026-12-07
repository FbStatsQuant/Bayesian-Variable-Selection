import SmcBvs.ThmS.FD.GoodG12

/-!
# Theorem FD: (G3) and (G4) of Lemma C.3 (W1 skeleton, proofs W7)

`THM2.md` Lemma C.3, last two items.
* (G3): `χ²_J = εᵀ(P_{S₀∪J} − P_{S₀})ε` (`chiJ_eq`), a symmetric idempotent of trace `≤ |J|` (`projDiff_*`);
  `chi_upper` with `x_j = j(log p + 1) + log n`, at most `p^j` sets `J` of size `j`, threshold `τ_j = C_A j log n`
  (the union bound `union_chi_le` of `GoodG12.lean`, over all nonempty `J`).
* (G4): `N_S = εᵀ(P_{S∪S₀} − P_S)ε` (`NS_eq`), trace `≤ |S₀ \ S| ≤ s₀`; `S` is determined by `J'(S) = S \ S₀`
  (`≤ (j₀+1)p^{j₀}` choices) and `S ∩ S₀` (`≤ 2^{s₀}` choices); `chi_upper` with
  `x = j₀ log p + s₀ log 2 + log(j₀+1) + log n`, and `2s₀ + 3x ≤ C_* log n`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix
open SmcBvs.LX (eC)

namespace SmcBvs
namespace TS

variable {n p : ℕ}

/-- **(G3)**: `P_e(G3ᶜ) ≤ 1/n` for `n ≥ 3`, `1 ≤ A`, `1 ≤ p ≤ n^A`. -/
theorem g3_bad_le (hn : 3 ≤ n) {A : ℝ} (hA : 1 ≤ A) (hp : 1 ≤ p) (hpA : (p : ℝ) ≤ (n : ℝ) ^ A)
    (s0 : ℕ) (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) :
    stdGaussPi n {ε | ¬ G3 s0 A X β ε} ≤ ENNReal.ofReal (1 / n) := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hL := one_le_log_of_three_le hn
  have ht : 0 < Real.log n := by linarith
  have hsub : {ε : Fin n → ℝ | ¬ G3 s0 A X β ε} ⊆ ⋃ J : Finset (Fin p), {z | 1 ≤ J.card ∧
      2 * (J.card : ℝ) + 3 * ((J.card : ℝ) * (Real.log p + 1) + Real.log n)
        ≤ z ⬝ᵥ (PT X (suppF β ∪ J) - PT X (suppF β)) *ᵥ z} := by
    intro ε hε
    simp only [Set.mem_ofPred_eq, G3] at hε
    push Not at hε
    obtain ⟨J, _, h1, _, h3⟩ := hε
    refine Set.mem_iUnion.2 ⟨J, h1, ?_⟩
    rw [chiJ_eq] at h3
    have hk := chi_thr_le hn hp hpA h1
    unfold tauJ at h3
    linarith
  have hb := union_chi_le hp (fun J => PT X (suppF β ∪ J) - PT X (suppF β))
    (fun J => projDiff_isHermitian (Xmat (DX X)) (suppF β) (suppF β ∪ J))
    (fun J => projDiff_idem (Xmat (DX X)) (Finset.subset_union_left))
    (fun J => by
      obtain ⟨r, hr, hrJ⟩ := projDiff_trace (Xmat (DX X)) (S := suppF β) (T := suppF β ∪ J)
        (Finset.subset_union_left)
      refine ⟨r, hr, hrJ.trans (Finset.card_le_card fun x hx => ?_)⟩
      simp only [Finset.mem_sdiff, Finset.mem_union] at hx
      tauto) ht
  calc stdGaussPi n {ε | ¬ G3 s0 A X β ε} ≤ _ := measure_mono hsub
    _ ≤ ENNReal.ofReal (Real.exp (-Real.log n)) := hb
    _ = ENNReal.ofReal (1 / n) := by rw [Real.exp_neg, Real.exp_log hn0, one_div]

/-! ## (G4) -/

/-- Count of the underfitting rivals: the `S ⊆ [p]` with `|S \ S₀| ≤ j₀` number at most `(j₀+1) p^{j₀} 2^{|S₀|}`
(`S ↦ (S \ S₀, S ∩ S₀)` is injective). -/
theorem card_sdiff_le_filter (hp : 1 ≤ p) (S0 : Finset (Fin p)) (j0 : ℕ) :
    ((univ : Finset (Finset (Fin p))).filter (fun S => (S \ S0).card ≤ j0)).card
      ≤ (j0 + 1) * p ^ j0 * 2 ^ S0.card := by
  set B : Finset (Finset (Fin p)) :=
    (range (j0 + 1)).biUnion (fun j => powersetCard j (univ : Finset (Fin p))) with hB
  have hBc : B.card ≤ (j0 + 1) * p ^ j0 := by
    calc B.card ≤ ∑ j ∈ range (j0 + 1), (powersetCard j (univ : Finset (Fin p))).card :=
          card_biUnion_le
      _ ≤ ∑ _j ∈ range (j0 + 1), p ^ j0 := by
          refine sum_le_sum fun j hj => ?_
          rw [card_powersetCard, card_univ, Fintype.card_fin]
          have hj' : j ≤ j0 := Nat.lt_succ_iff.1 (mem_range.1 hj)
          exact (Nat.choose_le_pow p j).trans (Nat.pow_le_pow_right hp hj')
      _ = (j0 + 1) * p ^ j0 := by rw [sum_const, card_range, smul_eq_mul]
  calc ((univ : Finset (Finset (Fin p))).filter (fun S => (S \ S0).card ≤ j0)).card
      ≤ (B ×ˢ S0.powerset).card := by
        refine card_le_card_of_injOn (fun S => (S \ S0, S ∩ S0)) (fun S hS => ?_)
          (fun S1 _ S2 _ h => ?_)
        · have hS' := (Finset.mem_filter.1 (Finset.mem_coe.1 hS)).2
          rw [Finset.mem_coe, Finset.mem_product]
          refine ⟨?_, Finset.mem_powerset.2 Finset.inter_subset_right⟩
          rw [hB, Finset.mem_biUnion]
          exact ⟨(S \ S0).card, mem_range.2 (Nat.lt_succ_of_le hS'),
            Finset.mem_powersetCard.2 ⟨Finset.subset_univ _, rfl⟩⟩
        · simp only [Prod.mk.injEq] at h
          obtain ⟨h1, h2⟩ := h
          calc S1 = S1 \ S0 ∪ S1 ∩ S0 := (Finset.sdiff_union_inter S1 S0).symm
            _ = S2 \ S0 ∪ S2 ∩ S0 := by rw [h1, h2]
            _ = S2 := Finset.sdiff_union_inter S2 S0
    _ = B.card * 2 ^ S0.card := by rw [card_product, card_powerset]
    _ ≤ (j0 + 1) * p ^ j0 * 2 ^ S0.card := Nat.mul_le_mul_right _ hBc

/-- `2s₀ + 3x ≤ C_* log n` with `x = j₀ log p + s₀ log 2 + log(j₀+1) + log n` (`C_*` written out for a general
`j₀`; `Cstar` is the case `j₀ = j0sel A s₀`). -/
theorem g4_thr_le (hn : 3 ≤ n) {A : ℝ} (hp : 1 ≤ p) (hpA : (p : ℝ) ≤ (n : ℝ) ^ A) (s0 j0 : ℕ) :
    2 * (s0 : ℝ) + 3 * ((j0 : ℝ) * Real.log p + (s0 : ℝ) * Real.log 2 + Real.log ((j0 : ℝ) + 1)
      + Real.log n)
      ≤ (2 * (s0 : ℝ) + 3 * (A * (j0 : ℝ) + (s0 : ℝ) + Real.log ((j0 : ℝ) + 1) + 1)) * Real.log n := by
  have hL := one_le_log_of_three_le hn
  have hlp := log_le_A_log hn hp hpA
  have hs : (0 : ℝ) ≤ s0 := Nat.cast_nonneg _
  have hj : (0 : ℝ) ≤ j0 := Nat.cast_nonneg _
  have hlogj : 0 ≤ Real.log ((j0 : ℝ) + 1) := Real.log_nonneg (by linarith)
  have hl2 : Real.log 2 ≤ Real.log n :=
    Real.log_le_log (by norm_num) (by exact_mod_cast (by omega : 2 ≤ n))
  have e1 : (s0 : ℝ) * 1 ≤ s0 * Real.log n := mul_le_mul_of_nonneg_left hL hs
  have e2 : (j0 : ℝ) * Real.log p ≤ j0 * (A * Real.log n) := mul_le_mul_of_nonneg_left hlp hj
  have e3 : (s0 : ℝ) * Real.log 2 ≤ s0 * Real.log n := mul_le_mul_of_nonneg_left hl2 hs
  have e4 : Real.log ((j0 : ℝ) + 1) * 1 ≤ Real.log ((j0 : ℝ) + 1) * Real.log n :=
    mul_le_mul_of_nonneg_left hL hlogj
  nlinarith [e1, e2, e3, e4]

/-- **(G4)**: `P_e(G4ᶜ) ≤ 1/n` for `n ≥ 3`, `1 ≤ A`, `1 ≤ p ≤ n^A`, `|S₀| = s₀`. -/
theorem g4_bad_le (hn : 3 ≤ n) {A : ℝ} (hA : 1 ≤ A) (hp : 1 ≤ p) (hpA : (p : ℝ) ≤ (n : ℝ) ^ A)
    {s0 : ℕ} (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (hS0 : (suppF β).card = s0) :
    stdGaussPi n {ε | ¬ G4 s0 A X β ε} ≤ ENNReal.ofReal (1 / n) := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hp0 : (0 : ℝ) < p := by exact_mod_cast (by omega : 0 < p)
  have hL := one_le_log_of_three_le hn
  have ht : 0 < Real.log n := by linarith
  have hj1 : (0 : ℝ) < (j0sel A s0 : ℝ) + 1 := by positivity
  set F : Finset (Finset (Fin p)) :=
    (univ : Finset (Finset (Fin p))).filter (fun S => (S \ suppF β).card ≤ j0sel A s0) with hF
  -- the level `x` and `e^{−x} = 1/(p^{j₀} 2^{s₀} (j₀+1) n)`
  have hxpos : 0 < (j0sel A s0 : ℝ) * Real.log p + (s0 : ℝ) * Real.log 2
      + Real.log ((j0sel A s0 : ℝ) + 1) + Real.log n := by
    have a1 : 0 ≤ (j0sel A s0 : ℝ) * Real.log p :=
      mul_nonneg (Nat.cast_nonneg _) (Real.log_natCast_nonneg p)
    have a2 : 0 ≤ (s0 : ℝ) * Real.log 2 := mul_nonneg (Nat.cast_nonneg _) (Real.log_nonneg (by norm_num))
    have a3 : 0 ≤ Real.log ((j0sel A s0 : ℝ) + 1) := Real.log_nonneg (by
      have : (0 : ℝ) ≤ (j0sel A s0 : ℝ) := Nat.cast_nonneg _
      linarith)
    linarith
  have hexp : Real.exp ((j0sel A s0 : ℝ) * Real.log p + (s0 : ℝ) * Real.log 2
      + Real.log ((j0sel A s0 : ℝ) + 1) + Real.log n)
      = (p : ℝ) ^ (j0sel A s0) * 2 ^ s0 * ((j0sel A s0 : ℝ) + 1) * n := by
    rw [Real.exp_add, Real.exp_add, Real.exp_add, Real.exp_nat_mul, Real.exp_nat_mul,
      Real.exp_log hp0, Real.exp_log (by norm_num : (0 : ℝ) < 2), Real.exp_log hj1, Real.exp_log hn0]
  -- containment
  have hsub : {ε : Fin n → ℝ | ¬ G4 s0 A X β ε} ⊆ ⋃ S ∈ F, {z | 2 * (s0 : ℝ) +
      3 * ((j0sel A s0 : ℝ) * Real.log p + (s0 : ℝ) * Real.log 2 + Real.log ((j0sel A s0 : ℝ) + 1)
        + Real.log n) ≤ z ⬝ᵥ (PT X (S ∪ suppF β) - PT X S) *ᵥ z} := by
    intro ε hε
    simp only [Set.mem_ofPred_eq, G4] at hε
    push Not at hε
    obtain ⟨S, _, _, h3, h4⟩ := hε
    refine Set.mem_iUnion₂.2 ⟨S, ?_, ?_⟩
    · rw [hF, Finset.mem_filter]; exact ⟨Finset.mem_univ _, h3⟩
    · rw [NS_eq] at h4
      have hthr := g4_thr_le hn hp hpA s0 (j0sel A s0)
      have : Cstar s0 A = 2 * (s0 : ℝ) + 3 * (A * (j0sel A s0 : ℝ) + (s0 : ℝ)
          + Real.log ((j0sel A s0 : ℝ) + 1) + 1) := rfl
      rw [this] at h4
      exact (hthr.trans_lt h4).le
  -- per-set bound
  have hb : ∀ S ∈ F, stdGaussPi n {z | 2 * (s0 : ℝ) +
      3 * ((j0sel A s0 : ℝ) * Real.log p + (s0 : ℝ) * Real.log 2 + Real.log ((j0sel A s0 : ℝ) + 1)
        + Real.log n) ≤ z ⬝ᵥ (PT X (S ∪ suppF β) - PT X S) *ᵥ z}
      ≤ ENNReal.ofReal (Real.exp (-((j0sel A s0 : ℝ) * Real.log p + (s0 : ℝ) * Real.log 2
        + Real.log ((j0sel A s0 : ℝ) + 1) + Real.log n))) := by
    intro S _
    obtain ⟨r, hr, hrS⟩ := projDiff_trace (Xmat (DX X)) (S := S) (T := S ∪ suppF β)
      (Finset.subset_union_left)
    have hrs : r ≤ s0 := by
      refine hrS.trans (le_of_le_of_eq (Finset.card_le_card fun x hx => ?_) hS0)
      simp only [Finset.mem_sdiff, Finset.mem_union] at hx
      tauto
    exact chi_upper (projDiff_isHermitian (Xmat (DX X)) S (S ∪ suppF β))
      (projDiff_idem (Xmat (DX X)) (Finset.subset_union_left)) hr hrs hxpos
  -- count
  have hcard : (F.card : ℝ) ≤ ((j0sel A s0 : ℝ) + 1) * (p : ℝ) ^ (j0sel A s0) * 2 ^ s0 := by
    have := card_sdiff_le_filter hp (suppF β) (j0sel A s0)
    rw [hS0] at this
    exact_mod_cast this
  have hfin : (F.card : ℝ) * Real.exp (-((j0sel A s0 : ℝ) * Real.log p + (s0 : ℝ) * Real.log 2
      + Real.log ((j0sel A s0 : ℝ) + 1) + Real.log n)) ≤ 1 / n := by
    rw [Real.exp_neg, hexp, ← div_eq_mul_inv]
    have hM : 0 < (p : ℝ) ^ (j0sel A s0) * 2 ^ s0 * ((j0sel A s0 : ℝ) + 1) * n := by positivity
    rw [div_le_div_iff₀ hM hn0]
    have := mul_le_mul_of_nonneg_right hcard hn0.le
    nlinarith [this]
  calc stdGaussPi n {ε | ¬ G4 s0 A X β ε} ≤ _ := measure_mono hsub
    _ ≤ ∑ S ∈ F, stdGaussPi n {z | 2 * (s0 : ℝ) +
      3 * ((j0sel A s0 : ℝ) * Real.log p + (s0 : ℝ) * Real.log 2 + Real.log ((j0sel A s0 : ℝ) + 1)
        + Real.log n) ≤ z ⬝ᵥ (PT X (S ∪ suppF β) - PT X S) *ᵥ z} := measure_biUnion_finset_le _ _
    _ ≤ ∑ _S ∈ F, ENNReal.ofReal (Real.exp (-((j0sel A s0 : ℝ) * Real.log p + (s0 : ℝ) * Real.log 2
        + Real.log ((j0sel A s0 : ℝ) + 1) + Real.log n))) := Finset.sum_le_sum hb
    _ = ENNReal.ofReal ((F.card : ℝ) * Real.exp (-((j0sel A s0 : ℝ) * Real.log p
        + (s0 : ℝ) * Real.log 2 + Real.log ((j0sel A s0 : ℝ) + 1) + Real.log n))) := by
        rw [Finset.sum_const, nsmul_eq_mul, ENNReal.ofReal_mul (Nat.cast_nonneg _),
          ENNReal.ofReal_natCast]
    _ ≤ ENNReal.ofReal (1 / n) := ENNReal.ofReal_le_ofReal hfin

end TS
end SmcBvs
