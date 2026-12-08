import SmcBvs.ThmS.FD.GoodDefs

/-!
# Theorem FD: (G1) and (G2) of Lemma C.3 (W1 skeleton, proofs W7)

`THM2.md` Lemma C.3, first two items.
* (G1): `tail_N1` (`Dist/LemmaX/NoiseAux.lean`) at `t = log n` gives `|‖e_c‖² − N| ≤ 2√(N log n) + 2 log n` outside
  probability `2/n`, and `2 log n ≤ √(N log n)` once `N ≥ 4 log n`.
* (G2): for `|T| = k`, `‖P_T e_c‖² = εᵀP_Tε` (`sqPT_eq`) with `tr P_T ≤ k` (`colProj_trace_eq_rank`); `chi_upper` with
  `x_k = k(log p + 1) + log n`, at most `p^k` sets `T`, `Σ_k e^{−k}/n ≤ 1/n`; `2k + 3x_k ≤ C_A k log n` (`log p ≤ A log n`,
  `log n ≥ 1`).

The union bound over the nonempty `T ⊆ [p]` (`union_chi_le`) is shared with (G3) (`GoodG34.lean`).
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix
open SmcBvs.LX (eC)

namespace SmcBvs
namespace TS

variable {n p : ℕ}

/-! ## Arithmetic helpers -/

/-- `1 ≤ log n` for `n ≥ 3`. -/
theorem one_le_log_of_three_le (hn : 3 ≤ n) : 1 ≤ Real.log n := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  rw [Real.le_log_iff_exp_le hn0]
  have h3 : (3 : ℝ) ≤ n := by exact_mod_cast hn
  linarith [Real.exp_one_lt_d9]

/-- `log p ≤ A log n` from `1 ≤ p ≤ n^A`. -/
theorem log_le_A_log (hn : 3 ≤ n) {A : ℝ} (hp : 1 ≤ p) (hpA : (p : ℝ) ≤ (n : ℝ) ^ A) :
    Real.log p ≤ A * Real.log n := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hp0 : (0 : ℝ) < p := by exact_mod_cast (by omega : 0 < p)
  have := Real.log_le_log hp0 hpA
  rwa [Real.log_rpow hn0] at this

/-- `2k + 3(k(log p + 1) + log n) ≤ C_A k log n` for `k ≥ 1` (THM2 (G2): `≤ (5 + 3A + 3) k log n`). -/
theorem chi_thr_le (hn : 3 ≤ n) {A : ℝ} (hp : 1 ≤ p) (hpA : (p : ℝ) ≤ (n : ℝ) ^ A) {k : ℕ} (hk : 1 ≤ k) :
    2 * (k : ℝ) + 3 * ((k : ℝ) * (Real.log p + 1) + Real.log n) ≤ CAF A * k * Real.log n := by
  have hL := one_le_log_of_three_le hn
  have hlp := log_le_A_log hn hp hpA
  have hk' : (1 : ℝ) ≤ k := by exact_mod_cast hk
  have h1 : (k : ℝ) * 1 ≤ k * Real.log n := mul_le_mul_of_nonneg_left hL (by linarith)
  have h2 : (k : ℝ) * Real.log p ≤ k * (A * Real.log n) := mul_le_mul_of_nonneg_left hlp (by linarith)
  have h3 : 1 * Real.log n ≤ (k : ℝ) * Real.log n := mul_le_mul_of_nonneg_right hk' (by linarith)
  unfold CAF
  nlinarith [h1, h2, h3]

/-! ## Union bound over the nonempty subsets -/

/-- **Union bound (G2)/(G3)**: for quadratic forms `zᵀQ_Tz` of symmetric idempotents of trace `≤ |T|`, at the levels
`2k + 3x_k`, `x_k = k(log p + 1) + t` (`k = |T| ≥ 1`), the union over the nonempty `T ⊆ [p]` has probability
`≤ Σ_{k ≥ 1} e^{−k} e^{−t} ≤ e^{−t}` (C.1(a) per set, `sum_card_le` for the count). -/
theorem union_chi_le {N : ℕ} (hp : 1 ≤ p) (Q : Finset (Fin p) → Matrix (Fin N) (Fin N) ℝ)
    (hs : ∀ T, (Q T).IsHermitian) (hQ : ∀ T, Q T * Q T = Q T)
    (htr : ∀ T, ∃ r : ℕ, (Q T).trace = (r : ℝ) ∧ r ≤ T.card) {t : ℝ} (ht : 0 < t) :
    stdGaussPi N (⋃ T : Finset (Fin p), {z | 1 ≤ T.card ∧
      2 * (T.card : ℝ) + 3 * ((T.card : ℝ) * (Real.log p + 1) + t) ≤ z ⬝ᵥ Q T *ᵥ z})
      ≤ ENNReal.ofReal (Real.exp (-t)) := by
  set f : Finset (Fin p) → ℝ := fun T => Real.exp (-((T.card : ℝ) * (Real.log p + 1) + t)) with hf
  set g : Finset (Fin p) → ℝ := fun T => if T = ∅ then 0 else f T with hg
  have hg0 : ∀ T, 0 ≤ g T := fun T => by
    simp only [hg]
    split_ifs
    · exact le_rfl
    · exact (Real.exp_pos _).le
  have hb : ∀ T : Finset (Fin p), stdGaussPi N {z | 1 ≤ T.card ∧
      2 * (T.card : ℝ) + 3 * ((T.card : ℝ) * (Real.log p + 1) + t) ≤ z ⬝ᵥ Q T *ᵥ z}
      ≤ ENNReal.ofReal (g T) := by
    intro T
    by_cases hT : T = ∅
    · subst hT
      have : {z : Fin N → ℝ | 1 ≤ (∅ : Finset (Fin p)).card ∧
          2 * ((∅ : Finset (Fin p)).card : ℝ) + 3 * (((∅ : Finset (Fin p)).card : ℝ) * (Real.log p + 1) + t)
            ≤ z ⬝ᵥ Q ∅ *ᵥ z} = ∅ := by
        ext z; simp
      rw [this, measure_empty]
      exact bot_le
    · obtain ⟨r, hr, hrT⟩ := htr T
      have hx : 0 < (T.card : ℝ) * (Real.log p + 1) + t := by
        have : 0 ≤ Real.log p := Real.log_natCast_nonneg p
        positivity
      calc _ ≤ stdGaussPi N {z | 2 * (T.card : ℝ) + 3 * ((T.card : ℝ) * (Real.log p + 1) + t)
              ≤ z ⬝ᵥ Q T *ᵥ z} := measure_mono fun z hz => hz.2
        _ ≤ ENNReal.ofReal (Real.exp (-((T.card : ℝ) * (Real.log p + 1) + t))) :=
            chi_upper (hs T) (hQ T) hr hrT hx
        _ = ENNReal.ofReal (g T) := by rw [show g T = f T from ite_eq_right_of_eq_false _ _ (eq_false hT)]
  -- `Σ_T g T ≤ e^{−t}`
  have hsum : ∑ T : Finset (Fin p), g T ≤ Real.exp (-t) := by
    have hS := LX.sum_card_le hp 1 t (by norm_num)
    have hS' : ∑ T : Finset (Fin p), f T ≤ 1 * Real.exp (-t) * (1 / (1 - Real.exp (-1))) := by
      simpa only [hf, one_mul] using hS
    have h1 : ∑ T : Finset (Fin p), f T
        = f ∅ + ∑ T ∈ (univ : Finset (Finset (Fin p))).erase ∅, f T :=
      (Finset.add_sum_erase _ _ (Finset.mem_univ _)).symm
    have h2 : ∑ T : Finset (Fin p), g T = ∑ T ∈ (univ : Finset (Finset (Fin p))).erase ∅, f T := by
      rw [← Finset.add_sum_erase _ g (Finset.mem_univ (∅ : Finset (Fin p)))]
      have hge : g ∅ = 0 := ite_eq_left_of_eq_true _ _ (eq_true rfl)
      rw [hge, zero_add]
      refine Finset.sum_congr rfl fun T hT => ?_
      exact ite_eq_right_of_eq_false _ _ (eq_false (Finset.ne_of_mem_erase hT))
    have hf0 : f ∅ = Real.exp (-t) := by simp [hf]
    have hr := Real.exp_one_gt_d9
    have hr1 : Real.exp (-1) ≤ 1 / 2 := by
      rw [Real.exp_neg, inv_le_comm₀ (Real.exp_pos _) (by norm_num)]
      norm_num; linarith
    have hden : 0 < 1 - Real.exp (-1) := by linarith
    have hq : 1 / (1 - Real.exp (-1)) ≤ 2 := by
      rw [div_le_iff₀ hden]; linarith
    have het : 0 < Real.exp (-t) := Real.exp_pos _
    have h3 : 1 * Real.exp (-t) * (1 / (1 - Real.exp (-1))) ≤ Real.exp (-t) * 2 := by
      rw [one_mul]; exact mul_le_mul_of_nonneg_left hq het.le
    linarith
  calc stdGaussPi N _ ≤ ∑ T : Finset (Fin p), stdGaussPi N {z | 1 ≤ T.card ∧
        2 * (T.card : ℝ) + 3 * ((T.card : ℝ) * (Real.log p + 1) + t) ≤ z ⬝ᵥ Q T *ᵥ z} :=
        measure_iUnion_fintype_le _ _
    _ ≤ ∑ T : Finset (Fin p), ENNReal.ofReal (g T) := Finset.sum_le_sum fun T _ => hb T
    _ = ENNReal.ofReal (∑ T : Finset (Fin p), g T) :=
        (ENNReal.ofReal_sum_of_nonneg fun T _ => hg0 T).symm
    _ ≤ ENNReal.ofReal (Real.exp (-t)) := ENNReal.ofReal_le_ofReal hsum

/-! ## (G1) and (G2) -/

/-- **(G1)**: `P_e(G1ᶜ) ≤ 2/n` for `n ≥ 3` and `N ≥ 4 log n`. -/
theorem g1_bad_le (hn : 3 ≤ n) (hN : 4 * Real.log n ≤ (n : ℝ) - 1) :
    stdGaussPi n {ε | ¬ G1 n ε} ≤ ENNReal.ofReal (2 / n) := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hL := one_le_log_of_three_le hn
  have ht : 0 < Real.log n := by linarith
  have hsq : 2 * Real.log n ≤ Real.sqrt (((n : ℝ) - 1) * Real.log n) := by
    have h4 := mul_le_mul_of_nonneg_right hN ht.le
    have h : (2 * Real.log n) ^ 2 ≤ ((n : ℝ) - 1) * Real.log n := by nlinarith [h4]
    calc 2 * Real.log n = Real.sqrt ((2 * Real.log n) ^ 2) := (Real.sqrt_sq (by linarith)).symm
      _ ≤ _ := Real.sqrt_le_sqrt h
  have hsub : {ε : Fin n → ℝ | ¬ G1 n ε} ⊆ {ε | ¬ (|(eC ε ⬝ᵥ eC ε) - ((n : ℝ) - 1)|
        ≤ 2 * Real.sqrt (((n : ℝ) - 1) * Real.log n) + 2 * Real.log n)} := by
    intro ε hε
    simp only [Set.mem_ofPred_eq] at hε ⊢
    intro h
    apply hε
    unfold G1 sq
    linarith
  calc stdGaussPi n {ε | ¬ G1 n ε} ≤ _ := measure_mono hsub
    _ ≤ ENNReal.ofReal (2 * Real.exp (-Real.log n)) := LX.tail_N1 (by omega) ht
    _ = ENNReal.ofReal (2 / n) := by
        rw [Real.exp_neg, Real.exp_log hn0, div_eq_mul_inv]

/-- **(G2)**: `P_e(G2ᶜ) ≤ 1/n` for `n ≥ 3`, `1 ≤ A`, `1 ≤ p ≤ n^A`. -/
theorem g2_bad_le (hn : 3 ≤ n) {A : ℝ} (hA : 1 ≤ A) (hp : 1 ≤ p) (hpA : (p : ℝ) ≤ (n : ℝ) ^ A)
    (s0 : ℕ) (X : Fin n → Fin p → ℝ) :
    stdGaussPi n {ε | ¬ G2 s0 A X ε} ≤ ENNReal.ofReal (1 / n) := by
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hL := one_le_log_of_three_le hn
  have ht : 0 < Real.log n := by linarith
  have hsub : {ε : Fin n → ℝ | ¬ G2 s0 A X ε} ⊆ ⋃ T : Finset (Fin p), {z | 1 ≤ T.card ∧
      2 * (T.card : ℝ) + 3 * ((T.card : ℝ) * (Real.log p + 1) + Real.log n) ≤ z ⬝ᵥ PT X T *ᵥ z} := by
    intro ε hε
    simp only [Set.mem_ofPred_eq, G2] at hε
    push Not at hε
    obtain ⟨T, h1, h2, h3⟩ := hε
    refine Set.mem_iUnion.2 ⟨T, h1, ?_⟩
    rw [sqPT_eq] at h3
    have hk := chi_thr_le hn hp hpA h1
    have hm : (T.card : ℝ) ≤ (msharp n p s0 : ℝ) + s0 := by exact_mod_cast h2
    have hC : 0 ≤ CAF A := by unfold CAF; linarith
    have : CAF A * T.card * Real.log n ≤ CAF A * ((msharp n p s0 : ℝ) + s0) * Real.log n :=
      mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left hm hC) ht.le
    linarith
  have hb := union_chi_le hp (PT X) (fun T => colProj_isHermitian (XT X T))
    (fun T => colProj_idem (XT X T))
    (fun T => by
      obtain ⟨r, hr, hrT⟩ := colProj_trace_eq_rank (XT X T)
      exact ⟨r, hr, by simpa using hrT⟩) ht
  calc stdGaussPi n {ε | ¬ G2 s0 A X ε} ≤ _ := measure_mono hsub
    _ ≤ ENNReal.ofReal (Real.exp (-Real.log n)) := hb
    _ = ENNReal.ofReal (1 / n) := by rw [Real.exp_neg, Real.exp_log hn0, one_div]

end TS
end SmcBvs
