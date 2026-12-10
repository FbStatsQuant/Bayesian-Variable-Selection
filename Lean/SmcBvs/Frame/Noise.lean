import SmcBvs.Dist.LemmaX.NoiseAux2
import SmcBvs.Dist.LemmaX.P1
import SmcBvs.Probability.ChiSquare
import SmcBvs.LinAlg.Proj
import SmcBvs.Dist.Dist1.Noise

/-!
# Centered Gaussian noise event

The event bounds the total centered noise energy and every eligible model projection.
The projection tail uses a separate Gaussian level at each model size.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory ProbabilityTheory Finset Matrix

namespace SmcBvs.Frame

variable {n p : ℕ}

def N1 (n : ℕ) (x : ℝ) (ε : Fin n → ℝ) : Prop :=
  |(LX.eC ε ⬝ᵥ LX.eC ε) - ((n : ℝ) - 1)| ≤ 2 * Real.sqrt (((n : ℝ) - 1) * x) + 2 * x

def N2 (A : ℝ) (n : ℕ) (X : Fin n → Fin p → ℝ) (dbar : ℕ) (x : ℝ) (ε : Fin n → ℝ) : Prop :=
  ∀ T : Finset (Fin p), 1 ≤ T.card → T.card ≤ min dbar p →
    (colProj (colSub (Xmat (DX X)) T) *ᵥ LX.eC ε) ⬝ᵥ
      (colProj (colSub (Xmat (DX X)) T) *ᵥ LX.eC ε) ≤
      (3 * A + 5) * (T.card : ℝ) * Real.log n + 3 * x

def NoiseEvent (A : ℝ) (n : ℕ) (X : Fin n → Fin p → ℝ) (dbar : ℕ) (x : ℝ) (ε : Fin n → ℝ) : Prop :=
  N1 n x ε ∧ N2 A n X dbar x ε

theorem measurableSet_noiseEvent (A : ℝ) (n : ℕ) (X : Fin n → Fin p → ℝ) (dbar : ℕ) (x : ℝ) :
    MeasurableSet {ε : Fin n → ℝ | NoiseEvent A n X dbar x ε} := by
  classical
  have he : Measurable (LX.eC (n := n)) := by
    refine measurable_pi_iff.2 fun i => ?_
    change Measurable (fun ε : Fin n → ℝ => ε i - (∑ k, ε k) / n)
    fun_prop
  have hsq (f : (Fin n → ℝ) → Fin n → ℝ) (hf : Measurable f) :
      Measurable (fun ε => f ε ⬝ᵥ f ε) := by
    unfold dotProduct
    exact Finset.measurable_sum _ fun i _ =>
      ((measurable_pi_apply i).comp hf).mul ((measurable_pi_apply i).comp hf)
  change MeasurableSet ({ε | N1 n x ε} ∩ {ε | N2 A n X dbar x ε})
  apply MeasurableSet.inter
  · unfold N1
    exact measurableSet_le ((hsq _ he).sub measurable_const).abs measurable_const
  · let E (T : Finset (Fin p)) : Set (Fin n → ℝ) :=
      {ε | 1 ≤ T.card → T.card ≤ min dbar p →
        (colProj (colSub (Xmat (DX X)) T) *ᵥ LX.eC ε) ⬝ᵥ
          (colProj (colSub (Xmat (DX X)) T) *ᵥ LX.eC ε) ≤
          (3 * A + 5) * (T.card : ℝ) * Real.log n + 3 * x}
    have hset : {ε | N2 A n X dbar x ε} = ⋂ T, E T := by
      ext ε
      simp only [Set.mem_iInter, Set.mem_setOf_eq, N2, E]
    rw [hset]
    apply MeasurableSet.iInter
    intro T
    by_cases h₁ : 1 ≤ T.card
    · by_cases h₂ : T.card ≤ min dbar p
      · let P := colProj (colSub (Xmat (DX X)) T)
        have hP : Measurable (fun ε => P *ᵥ LX.eC ε) :=
          measurable_pi_iff.2 fun i => (D1.meas_dot (P i)).comp he
        simp only [E, h₁, h₂, true_implies]
        exact measurableSet_le (hsq _ hP) measurable_const
      · have hU : E T = Set.univ := by
          ext ε
          simp only [E, Set.mem_setOf_eq, Set.mem_univ, iff_true]
          intro _ h
          exact absurd h h₂
        rw [hU]
        exact MeasurableSet.univ
    · have hU : E T = Set.univ := by
        ext ε
        simp only [E, Set.mem_setOf_eq, Set.mem_univ, iff_true]
        intro h
        exact absurd h h₁
      rw [hU]
      exact MeasurableSet.univ

/-- `log 3 ≤ 4/3`. -/
private theorem log_three_le : Real.log 3 ≤ 4 / 3 := by
  have h1 : (4 / 3 : ℝ) ≤ Real.exp (1 / 3) := by
    have := Real.add_one_le_exp (1 / 3 : ℝ); linarith
  have h2 : (3 : ℝ) ≤ Real.exp (1 / 3) ^ 4 :=
    calc (3 : ℝ) ≤ (4 / 3) ^ 4 := by norm_num
      _ ≤ Real.exp (1 / 3) ^ 4 := pow_le_pow_left₀ (by norm_num) h1 4
  have h3 : Real.exp (1 / 3) ^ 4 = Real.exp (4 / 3) := by
    rw [← Real.exp_nat_mul]; norm_num
  rw [Real.log_le_iff_le_exp (by norm_num), ← h3]
  exact h2

/-- Gaussian upper tail: for `P` symmetric idempotent with `tr P = r ≤ d` and `x > 0`,
`P(zᵀPz ≥ 2d + 3x) ≤ e^{−x}` under `N_N(0, I)`. -/
private theorem chi_upper {N : ℕ} {P : Matrix (Fin N) (Fin N) ℝ} (hs : P.IsHermitian) (hP : P * P = P)
    {r d : ℕ} (htr : P.trace = (r : ℝ)) (hrd : r ≤ d) {x : ℝ} (hx : 0 < x) :
    stdGaussPi N {z | 2 * (d : ℝ) + 3 * x ≤ z ⬝ᵥ P *ᵥ z} ≤ ENNReal.ofReal (Real.exp (-x)) := by
  have hX := chiSqMgf_proj hs hP htr
  apply measure_le_ofReal_of_real
  have hch := measure_ge_le_exp_mul_mgf (μ := stdGaussPi N) (X := fun z => z ⬝ᵥ P *ᵥ z) (t := 1 / 3)
    (2 * (d : ℝ) + 3 * x) (by norm_num) (hX.integrable (by norm_num))
  refine hch.trans ?_
  rw [hX (1 / 3) (by norm_num)]
  have e : (1 - 2 * (1 / 3 : ℝ)) = 1 / 3 := by norm_num
  have h3 : ((1 : ℝ) / 3) ^ (-(r : ℝ) / 2) = Real.exp ((r : ℝ) / 2 * Real.log 3) := by
    rw [Real.rpow_def_of_pos (by norm_num), one_div, Real.log_inv]; congr 1; ring
  rw [e, h3, ← Real.exp_add]
  apply Real.exp_le_exp.mpr
  have hr : (r : ℝ) ≤ d := by exact_mod_cast hrd
  have hr0 : (0 : ℝ) ≤ r := Nat.cast_nonneg r
  have h4 := mul_le_mul_of_nonneg_left log_three_le hr0
  nlinarith

private theorem union_chi_proj {N : ℕ} (hp : 1 ≤ p) (Q : Finset (Fin p) → Matrix (Fin N) (Fin N) ℝ)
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

/-- `A0r:noise`, tail bound: `P_e(ℋ_x(d̄)ᶜ) ≤ 3 e^{-x}`. -/
theorem noiseEvent_bad_le (hn : 3 ≤ n) {A : ℝ} (hA : 1 ≤ A) (hp : 1 ≤ p)
    (hpA : (p : ℝ) ≤ (n : ℝ) ^ A) (X : Fin n → Fin p → ℝ) (dbar : ℕ) {x : ℝ} (hx : 0 < x) :
    stdGaussPi n {ε | ¬ NoiseEvent A n X dbar x ε} ≤ ENNReal.ofReal (3 * Real.exp (-x)) := by
  classical
  let Q (T : Finset (Fin p)) := colProj (colSub (Xmat (DX X)) T)
  let U := ⋃ T : Finset (Fin p), {ε : Fin n → ℝ | 1 ≤ T.card ∧
    2 * (T.card : ℝ) + 3 * ((T.card : ℝ) * (Real.log p + 1) + x) ≤ ε ⬝ᵥ Q T *ᵥ ε}
  have hU : stdGaussPi n U ≤ ENNReal.ofReal (Real.exp (-x)) :=
    union_chi_proj hp Q (fun _ => colProj_isHermitian _) (fun _ => colProj_idem _)
      (colProj_colSub_trace (Xmat (DX X))) hx
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hp0 : (0 : ℝ) < p := by exact_mod_cast (by omega : 0 < p)
  have hlog := Real.log_le_log hp0 hpA
  rw [Real.log_rpow hn0] at hlog
  have hsub : {ε | ¬ NoiseEvent A n X dbar x ε} ⊆ {ε | ¬ N1 n x ε} ∪ U := by
    intro ε hε
    by_cases h₁ : N1 n x ε
    · right
      have h₂ : ¬ N2 A n X dbar x ε := fun h => hε ⟨h₁, h⟩
      unfold N2 at h₂
      push Not at h₂
      obtain ⟨T, hT, _, hfail⟩ := h₂
      refine Set.mem_iUnion.2 ⟨T, hT, ?_⟩
      have hcenter := LX.colProj_eC (colSub (Xmat (DX X)) T)
        (fun j => LX.sum_Xstd (DX X) (by omega) j) ε
      rw [hcenter, ← dot_colProj] at hfail
      have hk := Nat.cast_nonneg (α := ℝ) T.card
      have h₃ := mul_le_mul_of_nonneg_left hlog hk
      have h₄ := mul_le_mul_of_nonneg_left (log_ge_one hn) hk
      change 2 * (T.card : ℝ) + 3 * ((T.card : ℝ) * (Real.log p + 1) + x) ≤
        ε ⬝ᵥ colProj (colSub (Xmat (DX X)) T) *ᵥ ε
      nlinarith only [hfail, h₃, h₄]
    · exact Or.inl h₁
  calc stdGaussPi n _ ≤ stdGaussPi n ({ε | ¬ N1 n x ε} ∪ U) := measure_mono hsub
    _ ≤ stdGaussPi n {ε | ¬ N1 n x ε} + stdGaussPi n U := measure_union_le _ _
    _ ≤ ENNReal.ofReal (2 * Real.exp (-x)) + ENNReal.ofReal (Real.exp (-x)) :=
      add_le_add (LX.tail_N1 (n := n) (by omega) hx) hU
    _ = ENNReal.ofReal (3 * Real.exp (-x)) := by
      rw [← ENNReal.ofReal_add (show 0 ≤ 2 * Real.exp (-x) by positivity) (Real.exp_pos _).le]
      congr 1
      ring

/-- Removing a signal in the column span leaves the same orthogonal residual. -/
private lemma residual_energy_le {κ : Type*} [Fintype κ]
    (Z : Matrix (Fin n) κ ℝ) (θ : κ → ℝ) (e y : Fin n → ℝ) (hy : y = Z *ᵥ θ + e) :
    e ⬝ᵥ e - (colProj Z *ᵥ e) ⬝ᵥ (colProj Z *ᵥ e) ≤ y ⬝ᵥ y := by
  have hres : y - colProj Z *ᵥ y = e - colProj Z *ᵥ e := by
    rw [hy, mulVec_add, colProj_mulVec_col]
    abel
  have hsplit := dot_self_split Z y
  rw [hres] at hsplit
  linarith only [hsplit, dot_self_split Z e, dot_self_nonneg' (colProj Z *ᵥ y)]

private lemma energy_add_le (u v : Fin n → ℝ) :
    (u + v) ⬝ᵥ (u + v) ≤ 2 * (u ⬝ᵥ u) + 2 * (v ⬝ᵥ v) := by
  have h := dot_self_nonneg' (u - v)
  simp only [add_dotProduct, dotProduct_add, sub_dotProduct, dotProduct_sub] at h ⊢
  rw [dotProduct_comm v u] at h ⊢
  linarith

/-- `A0r:noise`, scale & remainder bounds on `ℋ_x(d̄)` (note `3 b₀ (B + 1) = LX.bplus (3 * B / 2)`). -/
theorem noiseEvent_scale (hn : 3 ≤ n) {A B g0 x : ℝ} (hA : 1 ≤ A) (hB : 0 ≤ B) (hg0 : 0 < g0)
    (hx : 0 ≤ x) {X : Fin n → Fin p → ℝ} (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j))
    {β : Fin p → ℝ} (hmu : ∑ i, muVec (DX X) β i ^ 2 ≤ n * B)
    {dbar : ℕ} (hs0 : (suppF β).card ≤ min dbar p)
    (hcond : 2 * Real.sqrt (x / ((n : ℝ) - 1)) +
        ((3 * A + 5) * ((suppF β).card : ℝ) * Real.log n + 5 * x) / ((n : ℝ) - 1) ≤ 1 / 2)
    {ε : Fin n → ℝ} (hH : NoiseEvent A n X dbar x ε) :
    ((n : ℝ) - 1) / 2 ≤ LX.ycen (noiseData X β ε) ⬝ᵥ LX.ycen (noiseData X β ε) ∧
    LX.ycen (noiseData X β ε) ⬝ᵥ LX.ycen (noiseData X β ε) ≤ 3 * (B + 1) * ((n : ℝ) - 1) ∧
    ¬ IsConstVec (yraw (noiseData X β ε)) ∧
    LX.Bev (noiseData X β ε) (3 * B / 2) ∧
    (1 + 1 / g0) / ((n : ℝ) + 1) * (LX.ycen (noiseData X β ε) ⬝ᵥ LX.ycen (noiseData X β ε)) ≤
      3 * (B + 1) * (1 + 1 / g0) := by
  classical
  let N := (n : ℝ) - 1
  let S := suppF β
  let Z := colSub (Xmat (DX X)) S
  let K := (3 * A + 5) * (S.card : ℝ) * Real.log n
  let e := LX.eC ε
  let y := LX.ycen (noiseData X β ε)
  let μ := muVec (DX X) β
  have hn' : (3 : ℝ) ≤ n := by exact_mod_cast hn
  have hN : 0 < N := by dsimp [N]; linarith
  have hK : 0 ≤ K := mul_nonneg
    (mul_nonneg (by linarith) (Nat.cast_nonneg S.card)) (Real.log_natCast_nonneg n)
  -- Express the smallness condition in the same units as the two energy bounds.
  have hroot : Real.sqrt (N * x) = N * Real.sqrt (x / N) := by
    have h : N * x = N ^ 2 * (x / N) := by field_simp [hN.ne'] <;> ring
    rw [h, Real.sqrt_mul (sq_nonneg N), Real.sqrt_sq hN.le]
  have hbudget : 2 * Real.sqrt (N * x) + K + 5 * x ≤ N / 2 := by
    change 2 * Real.sqrt (x / N) + (K + 5 * x) / N ≤ 1 / 2 at hcond
    have h := mul_le_mul_of_nonneg_right hcond hN.le
    rw [add_mul, div_mul_cancel₀ _ hN.ne'] at h
    rw [hroot]
    linarith only [h]
  have hnoise : |e ⬝ᵥ e - N| ≤ 2 * Real.sqrt (N * x) + 2 * x := hH.1
  obtain ⟨heLo, heHi⟩ := abs_le.mp hnoise
  have hproj : (colProj Z *ᵥ e) ⬝ᵥ (colProj Z *ᵥ e) ≤ K + 3 * x := by
    by_cases hS : 1 ≤ S.card
    · exact hH.2 S hS hs0
    · obtain ⟨θ, hθ⟩ := colProj_mulVec_mem Z e
      have hz : θ = 0 := by
        funext j
        exact False.elim (hS (Finset.card_pos.mpr ⟨j.val, j.property⟩))
      rw [hθ, hz, mulVec_zero, zero_dotProduct]
      linarith only [hK, hx]
  have hy : y = μ + e := LX.ycen_noise X β ε
  obtain ⟨θ, hθ⟩ := LX.muVec_mem (by omega : 2 ≤ n) hnc (Finset.Subset.refl (suppF β))
  have hyθ : y = Z *ᵥ θ + e := hy.trans (congrArg (fun v => v + e) hθ)
  have hlo : N / 2 ≤ y ⬝ᵥ y := by
    linarith only [residual_energy_le Z θ e y hyθ, hproj, heLo, hbudget]
  have hμ : μ ⬝ᵥ μ ≤ n * B := by simpa only [μ, dotProduct, pow_two] using hmu
  have hhi : y ⬝ᵥ y ≤ 3 * (B + 1) * N := by
    have he : 2 * (e ⬝ᵥ e) ≤ 3 * N := by linarith only [heHi, hbudget, hK, hx]
    have hnB := mul_le_mul_of_nonneg_right (show 2 * (n : ℝ) ≤ 3 * N by
      dsimp [N]; linarith) hB
    rw [hy]
    linarith only [energy_add_le μ e, he, hnB, hμ]
  have hsy : sy (noiseData X β ε) ^ 2 = (y ⬝ᵥ y) / N := LX.sy_sq_eq (by omega) _
  have hslo : 1 / 2 ≤ sy (noiseData X β ε) ^ 2 := by
    rw [hsy, le_div_iff₀ hN]
    linarith only [hlo]
  have hshi : sy (noiseData X β ε) ^ 2 ≤ 3 * (B + 1) := by
    rwa [hsy, div_le_iff₀ hN]
  refine ⟨hlo, hhi, ?_, ?_, ?_⟩
  · intro hconst
    have hz : sy (noiseData X β ε) = 0 := ssd_const _ hconst
    rw [hz] at hslo
    norm_num at hslo
  · unfold LX.Bev LX.bminus LX.bplus
    constructor
    · linarith only [mul_le_mul_of_nonneg_left hslo b0_pos.le]
    · linarith only [mul_le_mul_of_nonneg_left hshi b0_pos.le]
  · have hplus : 0 < (n : ℝ) + 1 := by positivity
    have hy' : y ⬝ᵥ y ≤ 3 * (B + 1) * ((n : ℝ) + 1) :=
      hhi.trans (mul_le_mul_of_nonneg_left (by dsimp [N]; linarith) (by positivity))
    have hr := mul_le_mul_of_nonneg_left ((div_le_iff₀ hplus).mpr hy')
      (show 0 ≤ 1 + 1 / g0 by positivity)
    change (1 + 1 / g0) / ((n : ℝ) + 1) * (y ⬝ᵥ y) ≤ _
    calc _ = (1 + 1 / g0) * ((y ⬝ᵥ y) / ((n : ℝ) + 1)) := by ring
      _ ≤ (1 + 1 / g0) * (3 * (B + 1)) := hr
      _ = _ := mul_comm _ _

end SmcBvs.Frame
