import SmcBvs.ThmM.Statement
import SmcBvs.ThmM.PopM0
import SmcBvs.ThmM.ScoreF1
import SmcBvs.ThmM.LILCore

/-!
# Theorem 3 (`thm:mis`), Lemma `A3:L`: score sums obey the sharp LIL bound on one null set

Manuscript: `appendix/A3_thm3.tex` §`A3:sec-iii`, Lemma `A3:L` (l. 435–457), eq. `A3:lil`.

## Contents
* `scoreV Q = σ_𝒞² + ∑_j E(x_j² ε_𝒞²) = V` and `scoreV_nonneg`; `scoreV_eq_sum_option`
  (`V = ∑_{o ∈ {0,…,k}} E (Z_o ε)²`).
* `uVec Q Z n ω = (ε_𝒞(Z_i(ω)))_{i < n}`, the noise vector `𝗎`.
* `lilG Q o z = Z_o(z) ε_𝒞(z)`, `lilW Q Z o i ω = Z_{i,o} u_i`, `lilV Q P Z o = E W_{1,o}²`.
* `lilSet Q P Z o`: the event "eventually `|∑_{i<n} W_{i,o}|² ≤ (E W_{1,o}² + 1/(k+1)) 2 n log log n`"
  (the form of (I-6) used in the proof; it follows from `hartman_wintner_upper_eventually` with
  `δ = √(v + 1/(k+1)) - √v`).
* `Omega1 Q P Z hA8a hA8b`: the intersection over the `k + 1` coordinates `o` of the measurable hulls
  (`toMeasurable`) of the complements; `measurableSet_Omega1`, `measure_Omega1`. It depends only on
  `Q, P, Z` (not on `S`).
* `lemma_L` (`A3:L`): for `ω ∈ Ω₁` there is `N₁ ≥ 16` with
  `‖𝕫_Sᵀ 𝗎‖² ≤ 2 (V + 1) n log log n` for all `n ≥ N₁` and all `S ⊆ 𝒞`.

All binders explicit; no `variable` blocks, no hidden instances, no placeholders.
-/

noncomputable section
open scoped BigOperators ENNReal Matrix Topology
open MeasureTheory ProbabilityTheory Filter

namespace SmcBvs.ThmM

/-! ## The variance constant `V` -/

/-- `V = E ‖Z u‖² = σ_𝒞² + ∑_j E(x_j² ε_𝒞²)`. -/
def scoreV {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : ℝ :=
  sigma2C Q + ∑ j : Fin k, ∫ z, (z.1 j) ^ 2 * (epsC Q z) ^ 2 ∂Q

theorem sigma2C_nonneg {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : 0 ≤ sigma2C Q := by
  unfold sigma2C popRisk
  exact integral_nonneg fun _ => sq_nonneg _

theorem scoreV_nonneg {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : 0 ≤ scoreV Q :=
  add_nonneg (sigma2C_nonneg Q)
    (Finset.sum_nonneg fun _ _ => integral_nonneg fun _ => mul_nonneg (sq_nonneg _) (sq_nonneg _))

/-- `V = ∑_{o ∈ {none} ∪ Fin k} E (Z_o ε_𝒞)²`. -/
theorem scoreV_eq_sum_option {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) :
    scoreV Q = ∑ o : Option (Fin k), ∫ z, (popZ z.1 o * epsC Q z) ^ 2 ∂Q := by
  rw [Fintype.sum_option, scoreV]
  congr 1
  · rw [← integral_epsC_sq_eq_sigma2C Q]
    refine integral_congr_ae (Filter.Eventually.of_forall fun z => ?_)
    have h : popZ z.1 none = 1 := rfl
    simp only [h, one_mul]
  · refine Finset.sum_congr rfl fun j _ => ?_
    refine integral_congr_ae (Filter.Eventually.of_forall fun z => ?_)
    have h : popZ z.1 (some j) = z.1 j := rfl
    simp only [h, mul_pow]

/-! ## The noise vector and the coordinate sequences -/

/-- The noise vector `𝗎 = (ε_𝒞(Z_i))_{i < n}`. -/
def uVec {k : ℕ} {Ω : Type*} (Q : Measure ((Fin k → ℝ) × ℝ)) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (n : ℕ)
    (ω : Ω) : Fin n → ℝ :=
  fun i => epsC Q (Z i.val ω)

/-- `z ↦ Z_o(z) ε_𝒞(z)`, the `o`-th coordinate of one score `Z u`. -/
def lilG {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (o : Option (Fin k)) (z : (Fin k → ℝ) × ℝ) : ℝ :=
  popZ z.1 o * epsC Q z

/-- `W_{i,o} = Z_{i,o} u_i`. -/
def lilW {k : ℕ} {Ω : Type*} (Q : Measure ((Fin k → ℝ) × ℝ)) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ)
    (o : Option (Fin k)) (i : ℕ) (ω : Ω) : ℝ :=
  lilG Q o (Z i ω)

/-- `v_o = E W_{1,o}²`. -/
def lilV {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ)) (P : Measure Ω)
    (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (o : Option (Fin k)) : ℝ :=
  ∫ ω, (lilW Q Z o 0 ω) ^ 2 ∂P

theorem measurable_lilG {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (o : Option (Fin k)) :
    Measurable (lilG Q o) := by
  have hp : Measurable fun z : (Fin k → ℝ) × ℝ => popZ z.1 o := by
    cases o with
    | none => exact measurable_const
    | some j => exact (measurable_pi_apply j).comp measurable_fst
  have he : Measurable (epsC Q) :=
    measurable_snd.sub (measurable_const.add
      (Finset.measurable_sum _ fun j _ => ((measurable_pi_apply j).comp measurable_fst).mul
        measurable_const))
  exact hp.mul he

theorem lilG_none {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) : lilG Q none = epsC Q := by
  funext z
  have h : popZ z.1 none = 1 := rfl
  simp only [lilG, h, one_mul]

theorem lilG_some {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (j : Fin k) (z : (Fin k → ℝ) × ℝ) :
    lilG Q (some j) z = z.1 j * epsC Q z := rfl

theorem memLp_lilG {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (hA8b : FixedCandA8b Q)
    (hm : PopMoments Q) (o : Option (Fin k)) : MemLp (lilG Q o) 2 Q := by
  cases o with
  | none =>
    rw [lilG_none]
    exact memLp_epsC Q hm
  | some j =>
    rw [memLp_two_iff_integrable_sq (measurable_lilG Q (some j)).aestronglyMeasurable]
    refine (hA8b j).congr (Filter.Eventually.of_forall fun z => ?_)
    simp only [lilG_some, mul_pow]

theorem integral_lilG {k : ℕ} (Q : Measure ((Fin k → ℝ) × ℝ)) (h : PopA8 Q) (o : Option (Fin k)) :
    ∫ z, lilG Q o z ∂Q = 0 := by
  cases o with
  | none =>
    rw [lilG_none]
    exact integral_epsC_eq_zero Q h.toPopMoments
  | some j => exact integral_x_mul_epsC_eq_zero Q h j

theorem measurable_lilW {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hZ : ∀ i, Measurable (Z i)) (o : Option (Fin k)) (i : ℕ) :
    Measurable (lilW Q Z o i) :=
  (measurable_lilG Q o).comp (hZ i)

/-- `E W_{1,o}² = E_Q (Z_o ε)²`. -/
theorem lilV_eq {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z)
    (o : Option (Fin k)) : lilV Q P Z o = ∫ z, (popZ z.1 o * epsC Q z) ^ 2 ∂Q := by
  have hg : Measurable fun z : (Fin k → ℝ) × ℝ => (lilG Q o z) ^ 2 := (measurable_lilG Q o).pow_const 2
  have h := integral_map (μ := P) (hA8a.Z_meas 0).aemeasurable hg.aestronglyMeasurable
  rw [hA8a.Z_law 0] at h
  exact h.symm

theorem lilV_nonneg {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (o : Option (Fin k)) : 0 ≤ lilV Q P Z o :=
  integral_nonneg fun _ => sq_nonneg _

theorem sum_lilV {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z) :
    ∑ o : Option (Fin k), lilV Q P Z o = scoreV Q := by
  rw [scoreV_eq_sum_option]
  exact Finset.sum_congr rfl fun o _ => lilV_eq Q P Z hA8a o

/-! ## The event `Ω₁` -/

/-- The LIL event of coordinate `o`: eventually
`|∑_{i<n} W_{i,o}| ≤ √(v_o + 1/(k+1)) · √(2 n log log n)`. -/
def lilSet {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ)) (P : Measure Ω)
    (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (o : Option (Fin k)) : Set Ω :=
  {ω | ∀ᶠ n : ℕ in atTop, |∑ i ∈ Finset.range n, lilW Q Z o i ω| ≤
    Real.sqrt (lilV Q P Z o + 1 / ((k : ℝ) + 1)) *
      Real.sqrt (2 * (n : ℝ) * Real.log (Real.log (n : ℝ)))}

/-- The LIL event of one coordinate has probability one (upper Hartman–Wintner, `(I-6)`). -/
theorem lilSet_ae {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z)
    (hA8b : FixedCandA8b Q) (o : Option (Fin k)) : ∀ᵐ ω ∂P, ω ∈ lilSet Q P Z o := by
  have hQ := PopA8.of_A8a k Q P Z hA8a
  have hP := hA8a.P_prob
  have hv0 := lilV_nonneg Q P Z o
  have hc : 0 < 1 / ((k : ℝ) + 1) := by positivity
  have hδ : 0 < Real.sqrt (lilV Q P Z o + 1 / ((k : ℝ) + 1)) - Real.sqrt (lilV Q P Z o) :=
    sub_pos.mpr (Real.sqrt_lt_sqrt hv0 (by linarith))
  have hg := measurable_lilG Q o
  have hindep : iIndepFun (lilW Q Z o) P :=
    hA8a.Z_indep.comp (fun _ => lilG Q o) (fun _ => hg)
  have hident : ∀ i, IdentDistrib (lilW Q Z o i) (lilW Q Z o 0) P P := by
    intro i
    have h0 : IdentDistrib (Z i) (Z 0) P P :=
      ⟨(hA8a.Z_meas i).aemeasurable, (hA8a.Z_meas 0).aemeasurable, by
        rw [hA8a.Z_law i, hA8a.Z_law 0]⟩
    exact h0.comp hg
  have hmean : ∫ ω, lilW Q Z o 0 ω ∂P = 0 := by
    have h := integral_map (μ := P) (hA8a.Z_meas 0).aemeasurable hg.aestronglyMeasurable
    rw [hA8a.Z_law 0] at h
    exact h.symm.trans (integral_lilG Q hQ o)
  have hL2 : MemLp (lilW Q Z o 0) 2 P := by
    have h : MemLp (lilG Q o) 2 (P.map (Z 0)) := by
      rw [hA8a.Z_law 0]
      exact memLp_lilG Q hA8b hQ.toPopMoments o
    exact (memLp_map_measure_iff hg.aestronglyMeasurable (hA8a.Z_meas 0).aemeasurable).mp h
  have hev := hartman_wintner_upper_eventually P hP (lilW Q Z o)
    (measurable_lilW Q Z hA8a.Z_meas o) hindep hident hmean hL2 _ hδ
  filter_upwards [hev] with ω hω
  show ∀ᶠ n : ℕ in atTop, _
  filter_upwards [hω] with n hn
  have hn' : |∑ i ∈ Finset.range n, lilW Q Z o i ω| ≤
      (Real.sqrt (lilV Q P Z o) +
        (Real.sqrt (lilV Q P Z o + 1 / ((k : ℝ) + 1)) - Real.sqrt (lilV Q P Z o))) *
        Real.sqrt (2 * (n : ℝ) * Real.log (Real.log (n : ℝ))) := hn
  rw [add_sub_cancel] at hn'
  exact hn'

/-- **The event `Ω₁`** of Lemma `A3:L`: the intersection of the `k + 1` coordinate LIL events, made
measurable. It depends only on `Q`, `P`, `Z` (not on `S`). -/
def Omega1 {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ)) (P : Measure Ω)
    (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (_hA8a : FixedCandA8a k Q P Z) (_hA8b : FixedCandA8b Q) : Set Ω :=
  ⋂ o : Option (Fin k), (toMeasurable P (lilSet Q P Z o)ᶜ)ᶜ

theorem measurableSet_Omega1 {k : ℕ} {Ω : Type*} [MeasurableSpace Ω]
    (Q : Measure ((Fin k → ℝ) × ℝ)) (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ)
    (hA8a : FixedCandA8a k Q P Z) (hA8b : FixedCandA8b Q) :
    MeasurableSet (Omega1 Q P Z hA8a hA8b) :=
  MeasurableSet.iInter fun _ => (measurableSet_toMeasurable _ _).compl

theorem measure_Omega1 {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z)
    (hA8b : FixedCandA8b Q) : P (Omega1 Q P Z hA8a hA8b) = 1 := by
  have := hA8a.P_prob
  rw [← prob_compl_eq_zero_iff (measurableSet_Omega1 Q P Z hA8a hA8b)]
  unfold Omega1
  rw [Set.compl_iInter]
  refine measure_iUnion_null fun o => ?_
  rw [compl_compl, measure_toMeasurable]
  exact ae_iff.mp (lilSet_ae Q P Z hA8a hA8b o)

theorem mem_lilSet_of_mem_Omega1 {k : ℕ} {Ω : Type*} [MeasurableSpace Ω]
    (Q : Measure ((Fin k → ℝ) × ℝ)) (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ)
    (hA8a : FixedCandA8a k Q P Z) (hA8b : FixedCandA8b Q) {ω : Ω}
    (hω : ω ∈ Omega1 Q P Z hA8a hA8b) (o : Option (Fin k)) : ω ∈ lilSet Q P Z o := by
  have h1 := Set.mem_iInter.mp hω o
  have h2 : (lilSet Q P Z o)ᶜ ⊆ toMeasurable P (lilSet Q P Z o)ᶜ := subset_toMeasurable _ _
  by_contra hc
  exact h1 (h2 hc)

/-! ## Lemma `A3:L` -/

/-- `((Z_Sᵀ 𝗎)_o) = ∑_{i<n} W_{i,o}` (`o` read in `𝒞`). -/
theorem Zmat_tmulVec_uVec_apply {k : ℕ} {Ω : Type*} (Q : Measure ((Fin k → ℝ) × ℝ))
    (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (n : ℕ) (ω : Ω) (S : Finset (Fin k)) (o : Option S) :
    ((Zmat (prefixData Z n ω) S)ᵀ *ᵥ uVec Q Z n ω) o =
      ∑ i ∈ Finset.range n, lilW Q Z (Option.map Subtype.val o) i ω := by
  rw [← Fin.sum_univ_eq_sum_range (fun i => lilW Q Z (Option.map Subtype.val o) i ω) n]
  simp only [Matrix.mulVec, dotProduct, Matrix.transpose_apply]
  refine Finset.sum_congr rfl fun i _ => ?_
  cases o with
  | none => rfl
  | some j => rfl

/-- **Lemma `A3:L`** (score sums). For `ω ∈ Ω₁` there is `N₁ ≥ 16` such that for all `n ≥ N₁` and every
`S ⊆ 𝒞`, `‖𝕫_Sᵀ 𝗎‖² ≤ 2 (V + 1) n log log n`. -/
theorem lemma_L {k : ℕ} {Ω : Type*} [MeasurableSpace Ω] (Q : Measure ((Fin k → ℝ) × ℝ))
    (P : Measure Ω) (Z : ℕ → Ω → (Fin k → ℝ) × ℝ) (hA8a : FixedCandA8a k Q P Z)
    (hA8b : FixedCandA8b Q) {ω : Ω} (hω : ω ∈ Omega1 Q P Z hA8a hA8b) :
    ∃ N1 : ℕ, 16 ≤ N1 ∧ ∀ n : ℕ, N1 ≤ n → ∀ S : Finset (Fin k),
      ((Zmat (prefixData Z n ω) S)ᵀ *ᵥ uVec Q Z n ω) ⬝ᵥ
        ((Zmat (prefixData Z n ω) S)ᵀ *ᵥ uVec Q Z n ω)
      ≤ 2 * (scoreV Q + 1) * (n : ℝ) * Real.log (Real.log (n : ℝ)) := by
  have hall : ∀ᶠ n : ℕ in atTop, ∀ o : Option (Fin k),
      |∑ i ∈ Finset.range n, lilW Q Z o i ω| ≤
        Real.sqrt (lilV Q P Z o + 1 / ((k : ℝ) + 1)) *
          Real.sqrt (2 * (n : ℝ) * Real.log (Real.log (n : ℝ))) :=
    eventually_all.2 fun o => mem_lilSet_of_mem_Omega1 Q P Z hA8a hA8b hω o
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hall.and (eventually_ge_atTop 16))
  refine ⟨max N 16, le_max_right _ _, fun n hn S => ?_⟩
  obtain ⟨h1, h16⟩ := hN n (le_trans (le_max_left _ _) hn)
  have hn16 : (16 : ℝ) ≤ (n : ℝ) := by exact_mod_cast h16
  have hn0 : (0 : ℝ) ≤ (n : ℝ) := by linarith
  have hlog1 : 1 ≤ Real.log (n : ℝ) := by
    rw [Real.le_log_iff_exp_le (by linarith)]
    have := Real.exp_one_lt_d9
    linarith
  have hL : 0 ≤ Real.log (Real.log (n : ℝ)) := Real.log_nonneg hlog1
  set L : ℝ := Real.log (Real.log (n : ℝ)) with hLdef
  set M : ℝ := 2 * (n : ℝ) * L with hM
  have hM0 : 0 ≤ M := mul_nonneg (mul_nonneg two_pos.le hn0) hL
  have hc : (0 : ℝ) < 1 / ((k : ℝ) + 1) := by positivity
  -- one coordinate, squared
  have hT : ∀ o : Option (Fin k), (∑ i ∈ Finset.range n, lilW Q Z o i ω) ^ 2 ≤
      (lilV Q P Z o + 1 / ((k : ℝ) + 1)) * M := by
    intro o
    have hv : 0 ≤ lilV Q P Z o + 1 / ((k : ℝ) + 1) := add_nonneg (lilV_nonneg Q P Z o) hc.le
    calc (∑ i ∈ Finset.range n, lilW Q Z o i ω) ^ 2
        = |∑ i ∈ Finset.range n, lilW Q Z o i ω| ^ 2 := (sq_abs _).symm
      _ ≤ (Real.sqrt (lilV Q P Z o + 1 / ((k : ℝ) + 1)) * Real.sqrt M) ^ 2 :=
          pow_le_pow_left₀ (abs_nonneg _) (h1 o) 2
      _ = (lilV Q P Z o + 1 / ((k : ℝ) + 1)) * M := by
          rw [mul_pow, Real.sq_sqrt hv, Real.sq_sqrt hM0]
  -- sum over all `k + 1` coordinates
  have hsum : ∑ o : Option (Fin k), (∑ i ∈ Finset.range n, lilW Q Z o i ω) ^ 2 ≤
      2 * (scoreV Q + 1) * (n : ℝ) * L := by
    calc ∑ o : Option (Fin k), (∑ i ∈ Finset.range n, lilW Q Z o i ω) ^ 2
        ≤ ∑ o : Option (Fin k), (lilV Q P Z o + 1 / ((k : ℝ) + 1)) * M :=
          Finset.sum_le_sum fun o _ => hT o
      _ = (scoreV Q + 1) * M := by
          rw [← Finset.sum_mul, Finset.sum_add_distrib, sum_lilV Q P Z hA8a, Finset.sum_const,
            Finset.card_univ, Fintype.card_option, Fintype.card_fin, nsmul_eq_mul]
          congr 1
          push_cast
          field_simp
      _ = 2 * (scoreV Q + 1) * (n : ℝ) * L := by rw [hM]; ring
  -- the subvector
  have hinj : Function.Injective (Option.map (Subtype.val : S → Fin k)) :=
    Option.map_injective Subtype.val_injective
  calc ((Zmat (prefixData Z n ω) S)ᵀ *ᵥ uVec Q Z n ω) ⬝ᵥ
        ((Zmat (prefixData Z n ω) S)ᵀ *ᵥ uVec Q Z n ω)
      = ∑ o : Option S, (∑ i ∈ Finset.range n, lilW Q Z (Option.map Subtype.val o) i ω) ^ 2 := by
        simp only [dotProduct, Zmat_tmulVec_uVec_apply, sq]
    _ = ∑ x ∈ (Finset.univ : Finset (Option S)).image (Option.map Subtype.val),
          (∑ i ∈ Finset.range n, lilW Q Z x i ω) ^ 2 :=
        (Finset.sum_image (f := fun x => (∑ i ∈ Finset.range n, lilW Q Z x i ω) ^ 2)
          fun _ _ _ _ h => hinj h).symm
    _ ≤ ∑ o : Option (Fin k), (∑ i ∈ Finset.range n, lilW Q Z o i ω) ^ 2 :=
        Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) fun _ _ _ => sq_nonneg _
    _ ≤ 2 * (scoreV Q + 1) * (n : ℝ) * L := hsum

end SmcBvs.ThmM
