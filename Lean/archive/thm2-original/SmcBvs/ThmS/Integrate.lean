import SmcBvs.ThmS.Reduce
import SmcBvs.ThmS.Design
import SmcBvs.ThmS.Summaries
import SmcBvs.ThmS.Consts
import SmcBvs.Dist.Dist1.Prod
import SmcBvs.Dist.Dist1.Meas
import SmcBvs.ThmD.Numeric

/-!
# THM2 Part D, Steps 3–4: the posterior on the design event and the integration over the design, (D.1)

Theorem FD enters as a black box: `FDConclusion s₀ A M φ₀ g₀ c` is the conclusion of `TS.thmFD` (verbatim), and the
main result `expectation_bound` takes `∀ s₀ ≥ 1, L_*(s₀,A) < c → FDConclusion …` as a hypothesis (discharged by
`thmFD` in `ThmS/Proof.lean`).

* Step 3 (`lossIncl_le_Ziv`, `lossExact_eq_Zi`): for a raw design in the class, the losses of the data set
  `noiseData X β ε` are bounded by Theorem FD's `Z^(iv)`, `Z^(i)` (definitionally the same posterior; THM2's "`C y ≠ 0`
  a.s." is not needed: both sides are `1` on a constant response).
* Step 4 (`lintegral_le_good`): Tonelli over design × noise (`D1.iidLaw_eq_map`), with the measurable good set
  `G₁ = (toMeasurable Gᶜ)ᶜ ⊆ G` of `dist1_good`, so no measurability of the design event is needed.
* (D.1) (`expectation_bound`): `C_E = C° + 1`, `n_E = max{3, 2s, n_B, n°, n_{A,L}}`, `C°`, `n°` the sums over
  `1 ≤ s₀' ≤ s` of Theorem FD's constants (bounds for their maxima), `n_{A,L}` from `exists_onset_design` at
  `c = 1/2`, `M = 1` (`5p e^{-c₂n/L⁴} ≤ n^{-1/2} ≤ r_n`).
-/

noncomputable section
open scoped ENNReal
open MeasureTheory ProbabilityTheory Finset

namespace SmcBvs
namespace TS
namespace PD

variable {n p : ℕ}

/-- The loss of part (a): `1 − Π(S ⊇ J_n ∣ Dₙ)`, set to `1` on excluded data sets. -/
def lossIncl (tr : TruthSeq) (φ Cβ : ℝ) (n : ℕ) (D : Data n (tr.p n)) : ℝ := by
  classical exact if Exceptional D then 1 else 1 - postProb D (fun S _ _ => Jsel tr φ Cβ n ⊆ S)

/-- The conclusion of Theorem FD (`TS.thmFD`) for the class constants `(s₀, A, M, φ₀, g₀, c)`. -/
def FDConclusion (s0 : ℕ) (A M φ0 g0 c : ℝ) : Prop :=
  ∃ CFD : ℝ, ∃ nFD : ℕ, ∀ n : ℕ, nFD ≤ n → ∀ p : ℕ, 2 ≤ p → (p : ℝ) ≤ (n : ℝ) ^ A →
    ∀ (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ), FDClass n p s0 A M φ0 g0 X β →
      ∫⁻ ε, ENNReal.ofReal (Ziv n c φ0 X β ε) ∂(stdGaussPi n) ≤ ENNReal.ofReal (CFD * rN n) ∧
      (BM n c φ0 X β →
        ∫⁻ ε, ENNReal.ofReal (Zi X β ε) ∂(stdGaussPi n) ≤ ENNReal.ofReal (CFD * rN n))

/-! ## Posterior facts -/

open Classical in
/-- `Π(B) + Π(not B) = 1` for model events (`n ≥ 1`). -/
lemma postProb_model_add_compl (hn : 1 ≤ n) (D : Data n p) (B : Finset (Fin p) → Prop) :
    postProb D (fun S _ _ => B S) + postProb D (fun S _ _ => ¬ B S) = 1 := by
  obtain ⟨hpos, hlt⟩ := postNum_univ_pos_lt_top hn D
  have hsum : postNum D (fun S _ _ => B S) + postNum D (fun S _ _ => ¬ B S) =
      postNum D (fun _ _ _ => True) := by
    rw [postNum_model hn D B, postNum_model hn D (fun S => ¬ B S), postNum_univ_eq hn,
      ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun S _ => ?_
    by_cases h : B S <;> simp [h]
  have h1 : postNum D (fun S _ _ => B S) ≤ postNum D (fun _ _ _ => True) := by
    rw [← hsum]; exact le_self_add
  have h2 : postNum D (fun S _ _ => ¬ B S) ≤ postNum D (fun _ _ _ => True) := by
    rw [← hsum]; exact le_add_self
  unfold postProb
  rw [← ENNReal.toReal_add (ne_top_of_le_ne_top ENNReal.one_ne_top (div_le_one_aux h1))
    (ne_top_of_le_ne_top ENNReal.one_ne_top (div_le_one_aux h2)), ← ENNReal.add_div, hsum,
    ENNReal.div_self hpos.ne' hlt.ne, ENNReal.toReal_one]

lemma meas_exceptional : MeasurableSet {D : Data n p | Exceptional D} := by
  have e : {D : Data n p | Exceptional D} =
      (fun D : Data n p => pret D) ⁻¹' {k | k < 2} ∪ ⋂ i, ⋂ k, {D | yraw D i = yraw D k} := by
    ext D; simp [Exceptional, IsConstVec]
  rw [e]
  exact (D1.meas_pret (MeasurableSet.of_discrete)).union
    (MeasurableSet.iInter fun i => MeasurableSet.iInter fun k =>
      measurableSet_eq_fun (D1.meas_yraw i) (D1.meas_yraw k))

lemma meas_postProb_model (B : Finset (Fin p) → Prop) :
    Measurable fun D : Data n p => postProb D (fun S _ _ => B S) := by
  unfold postProb
  have h1 := D1.meas_postNum (n := n) (fun _ => fun S (_ : _ → ℝ) (_ : ℝ) => B S)
    (fun S => MeasurableSet.const (B S))
  have h2 := D1.meas_postNum (n := n) (fun _ => fun (_ : Finset (Fin p)) (_ : _ → ℝ) (_ : ℝ) => True)
    (fun S => by simp)
  exact (h1.div h2).ennreal_toReal

lemma meas_lossIncl (tr : TruthSeq) (φ Cβ : ℝ) (n : ℕ) :
    Measurable fun D => ENNReal.ofReal (lossIncl tr φ Cβ n D) := by
  classical
  unfold lossIncl
  exact (Measurable.ite meas_exceptional measurable_const
    (measurable_const.sub (meas_postProb_model _))).ennreal_ofReal

lemma meas_lossExact (tr : TruthSeq) (n : ℕ) :
    Measurable fun D => ENNReal.ofReal (lossExact tr n D) := by
  classical
  unfold lossExact
  exact (Measurable.ite meas_exceptional measurable_const
    (measurable_const.sub (meas_postProb_model _))).ennreal_ofReal

lemma lossIncl_le_one (tr : TruthSeq) (φ Cβ : ℝ) (n : ℕ) (D : Data n (tr.p n)) :
    lossIncl tr φ Cβ n D ≤ 1 := by
  unfold lossIncl
  split_ifs with h
  · exact le_rfl
  · have := (postProb_mem_Icc (one_le_of_not_exceptional D h) D
      (fun S _ _ => Jsel tr φ Cβ n ⊆ S)).1
    linarith

lemma lossExact_le_one (tr : TruthSeq) (n : ℕ) (D : Data n (tr.p n)) : lossExact tr n D ≤ 1 := by
  unfold lossExact
  split_ifs with h
  · exact le_rfl
  · unfold postModel
    have := (postProb_mem_Icc (one_le_of_not_exceptional D h) D
      (fun S' _ _ => S' = tr.S0 n)).1
    linarith

/-! ## Step 3 -/

lemma exceptional_noiseData_iff (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ) (ε : Fin n → ℝ)
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) (hp : 2 ≤ p) :
    Exceptional (noiseData X β ε) ↔ IsConstVec (yraw (noiseData X β ε)) := by
  have hret : retained (noiseData X β ε) = Finset.univ := by
    ext j
    simp only [retained, Finset.mem_filter, Finset.mem_univ, true_and]
    exact iff_of_true (hnc j) trivial
  have hpret : pret (noiseData X β ε) = p := by unfold pret; rw [hret]; simp
  unfold Exceptional
  constructor
  · rintro (h | h)
    · omega
    · exact h
  · exact Or.inr

/-- **Step 3, part (a).** On a design in the class with `J ⊆ J^samp`, the inclusion loss is at most `Z^(iv)`. -/
lemma lossIncl_le_Ziv (tr : TruthSeq) (φ Cβ c φ0 : ℝ) (n : ℕ) (X : Fin n → Fin (tr.p n) → ℝ)
    (ε : Fin n → ℝ) (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) (hp : 2 ≤ tr.p n)
    (hJ : Jsel tr φ Cβ n ⊆ Jsamp n c φ0 X (tr.β n)) :
    lossIncl tr φ Cβ n (noiseData X (tr.β n) ε) ≤ Ziv n c φ0 X (tr.β n) ε := by
  have hiff := exceptional_noiseData_iff X (tr.β n) ε hnc hp
  unfold Ziv
  split_ifs with hc
  · exact lossIncl_le_one tr φ Cβ n _
  · have hne : ¬ Exceptional (noiseData X (tr.β n) ε) := fun h => hc (hiff.1 h)
    have hn := one_le_of_not_exceptional _ hne
    unfold lossIncl
    rw [if_neg hne]
    have h1 := postProb_model_add_compl hn (noiseData X (tr.β n) ε)
      (fun S => Jsamp n c φ0 X (tr.β n) ⊆ S)
    have h2 : postProb (noiseData X (tr.β n) ε) (fun S _ _ => Jsamp n c φ0 X (tr.β n) ⊆ S) ≤
        postProb (noiseData X (tr.β n) ε) (fun S _ _ => Jsel tr φ Cβ n ⊆ S) :=
      postProb_model_mono hn _ fun S hS => hJ.trans hS
    linarith

/-- **Step 3, part (b).** On a design in the class, the exact loss is `Z^(i)`. -/
lemma lossExact_le_Zi (tr : TruthSeq) (n : ℕ) (X : Fin n → Fin (tr.p n) → ℝ) (ε : Fin n → ℝ)
    (hnc : ∀ j, ¬ IsConstVec (xcol (DX X) j)) (hp : 2 ≤ tr.p n) :
    lossExact tr n (noiseData X (tr.β n) ε) ≤ Zi X (tr.β n) ε := by
  have hiff := exceptional_noiseData_iff X (tr.β n) ε hnc hp
  unfold Zi
  split_ifs with hc
  · exact lossExact_le_one tr n _
  · have hne : ¬ Exceptional (noiseData X (tr.β n) ε) := fun h => hc (hiff.1 h)
    unfold lossExact
    rw [if_neg hne, S0_eq_suppF tr n] <;> exact le_rfl

/-! ## Step 4: Tonelli over design × noise -/

/-- **Step 4.** For the unit-noise truth, a measurable `[0,1]`-valued loss whose noise-average is at most `a` on every
design of `G` has data-law expectation at most `a + P*(design ∉ G)` (outer measure). -/
theorem lintegral_le_good (tr : TruthSeq) (n : ℕ) (hα : tr.α n = 0) (hσ : tr.σ n = 1)
    (f : Data n (tr.p n) → ℝ≥0∞) (hf : Measurable f) (hf1 : ∀ D, f D ≤ 1)
    (G : Set (Fin n → Fin (tr.p n) → ℝ)) (a : ℝ≥0∞)
    (hG : ∀ X ∈ G, ∫⁻ ε, f (noiseData X (tr.β n) ε) ∂(stdGaussPi n) ≤ a) :
    ∫⁻ D, f D ∂(tr.iidLaw n) ≤ a + tr.iidLaw n {D | (fun i => (D i).1) ∉ G} := by
  classical
  set μX : Measure (Fin n → Fin (tr.p n) → ℝ) := Measure.pi fun _ : Fin n => tr.Px n with hμX
  set ν : Measure (Fin n → ℝ) := stdGaussPi n with hν
  set Φ := D1.noiseEquiv (n := n) (tr.β n) with hΦ
  set B : Set (Fin n → Fin (tr.p n) → ℝ) := {X | X ∉ G} with hB
  set B' : Set (Fin n → Fin (tr.p n) → ℝ) := toMeasurable μX B with hB'
  have hB'm : MeasurableSet B' := measurableSet_toMeasurable μX B
  have : IsProbabilityMeasure μX := by rw [hμX]; infer_instance
  have : IsProbabilityMeasure ν := by rw [hν]; infer_instance
  have hrem : tr.iidLaw n {D | (fun i => (D i).1) ∉ G} = μX B := by
    rw [D1.iidLaw_apply tr n hα hσ]
    have : Φ ⁻¹' {D | (fun i => (D i).1) ∉ G} = B ×ˢ Set.univ := by
      ext z; simp [hΦ, D1.noiseEquiv_apply, noiseData, hB]
    rw [this, Measure.prod_prod, measure_univ, mul_one]
  rw [hrem, D1.iidLaw_eq_map tr n hα hσ, lintegral_map hf Φ.measurable,
    lintegral_prod (fun z => f (Φ z)) (hf.comp Φ.measurable).aemeasurable]
  calc ∫⁻ X, ∫⁻ ε, f (Φ (X, ε)) ∂ν ∂μX ≤ ∫⁻ X, (a + B'.indicator 1 X) ∂μX := by
        refine lintegral_mono fun X => ?_
        by_cases hX : X ∈ B'
        · rw [Set.indicator_of_mem hX]
          calc ∫⁻ ε, f (Φ (X, ε)) ∂ν ≤ ∫⁻ _ε, 1 ∂ν := lintegral_mono fun ε => hf1 _
            _ = 1 := by simp
            _ ≤ a + 1 := le_add_self
        · rw [Set.indicator_of_notMem hX, add_zero]
          have hXG : X ∈ G := by
            by_contra hXG
            exact hX (subset_toMeasurable μX B hXG)
          exact hG X hXG
    _ = a + μX B' := by
        rw [lintegral_add_left measurable_const, lintegral_const, measure_univ, mul_one,
          lintegral_indicator_one hB'm]
    _ = a + μX B := by rw [hB', measure_toMeasurable]

/-! ## (D.1) -/

/-- `5 p e^{-c₂n/L⁴} ≤ r_n` from an index on (`n_{A,L}`), for `p ≤ n^A`. -/
lemma exists_onset_rN {A L : ℝ} (hA : 0 ≤ A) (hL : 0 < L) :
    ∃ N : ℕ, 3 ≤ N ∧ ∀ n : ℕ, N ≤ n → ∀ p : ℕ, (p : ℝ) ≤ (n : ℝ) ^ A →
      5 * (p : ℝ) * Real.exp (-(c2 * n / L ^ 4)) ≤ rN n := by
  obtain ⟨N, hN⟩ := exists_onset_design (c := 1 / 2) (A := A) (L := L) (by norm_num) hA hL
  refine ⟨max N 3, le_max_right _ _, fun n hn p hp => ?_⟩
  have hn3 : 3 ≤ n := (le_max_right _ _).trans hn
  have hn0 : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hlog1 : 1 ≤ Real.log n := log_ge_one hn3
  have h1 := hN n ((le_max_left _ _).trans hn) 1 (by rw [one_mul]; exact log_le_sqrt_self hn0)
  have h2 : (n : ℝ) ^ (-((1 : ℝ) / 2 * 1)) ≤ rN n := by
    rw [show ((1 : ℝ) / 2 * 1) = 1 / 2 by norm_num, Real.rpow_neg hn0.le, ← Real.sqrt_eq_rpow,
      ← Real.sqrt_inv]
    unfold rN
    refine Real.sqrt_le_sqrt ?_
    rw [inv_eq_one_div]
    gcongr
  have h3 : 5 * (p : ℝ) * Real.exp (-(c2 * n / L ^ 4)) ≤
      10 * (n : ℝ) ^ A * Real.exp (-(c2 * n / L ^ 4)) := by
    have := Real.exp_pos (-(c2 * n / L ^ 4))
    have hp0 : (0 : ℝ) ≤ p := Nat.cast_nonneg p
    have hnA : 0 ≤ (n : ℝ) ^ A := by positivity
    nlinarith [mul_le_mul_of_nonneg_right hp this.le]
  linarith

/-- **(D.1)**: the expectation bounds of Step 4, for both losses, with `C_E`, `n_E` depending only on the
constants (and Theorem FD's constants). Part (b) at every `n` at which A7′(b) holds. -/
theorem expectation_bound (s : ℕ) {A L cψ κbar φ Cβ : ℝ} (hA : 1 ≤ A) (hL : 1 ≤ L) (hcψ : 0 < cψ)
    (hκ : 0 < κbar) (hφ0 : 0 < φ) (hCβ : Csel s A < Cβ)
    (hFD : ∀ s0 : ℕ, 1 ≤ s0 → Lstar s0 A < Cβ ^ 2 / 16 →
      FDConclusion s0 A (2 * κbar) (φ / 2) (cψ / 8) (Cβ ^ 2 / 16)) :
    ∃ CE : ℝ, 0 < CE ∧ ∃ nE : ℕ, 3 ≤ nE ∧
      ∀ (tr : TruthSeq) (P : ∀ n, Measure (Data n (tr.p n))), SelAssumptions tr P s A L cψ κbar φ →
        ∀ n : ℕ, max (nWindow tr s A L cψ) nE ≤ n →
          OuterExpLE (P n) (fun D => ENNReal.ofReal (lossIncl tr φ Cβ n D))
              (ENNReal.ofReal (CE * rN n)) ∧
          (BetaMinAt tr φ Cβ n →
            OuterExpLE (P n) (fun D => ENNReal.ofReal (lossExact tr n D))
              (ENNReal.ofReal (CE * rN n))) := by
  classical
  have hA0 : (0 : ℝ) ≤ A := by linarith
  have hL0 : 0 < L := by linarith
  have hCβ0 : 0 ≤ Cβ := le_trans (by unfold Csel; positivity) hCβ.le
  -- Theorem FD's constants for every support size `1 ≤ s₀' ≤ s`
  have hex : ∀ k : ℕ, ∃ C : ℝ, ∃ N : ℕ, 1 ≤ k → k ≤ s →
      ∀ n : ℕ, N ≤ n → ∀ p : ℕ, 2 ≤ p → (p : ℝ) ≤ (n : ℝ) ^ A →
        ∀ (X : Fin n → Fin p → ℝ) (β : Fin p → ℝ),
          FDClass n p k A (2 * κbar) (φ / 2) (cψ / 8) X β →
          ∫⁻ ε, ENNReal.ofReal (Ziv n (Cβ ^ 2 / 16) (φ / 2) X β ε) ∂(stdGaussPi n)
              ≤ ENNReal.ofReal (C * rN n) ∧
          (BM n (Cβ ^ 2 / 16) (φ / 2) X β →
            ∫⁻ ε, ENNReal.ofReal (Zi X β ε) ∂(stdGaussPi n) ≤ ENNReal.ofReal (C * rN n)) := by
    intro k
    by_cases hk : 1 ≤ k ∧ k ≤ s
    · have hc : Lstar k A < Cβ ^ 2 / 16 :=
        lt_of_le_of_lt (Lstar_le_c0sel hA0 hk.1 hk.2) (c0sel_lt_of_Csel_lt hA0 hCβ)
      obtain ⟨C, N, h⟩ := hFD k hk.1 hc
      exact ⟨C, N, fun _ _ => h⟩
    · exact ⟨0, 0, fun h1 h2 => absurd ⟨h1, h2⟩ hk⟩
  choose Cf Nf hCN using hex
  set C0 : ℝ := ∑ k ∈ Finset.range (s + 1), |Cf k| with hC0
  set N0 : ℕ := ∑ k ∈ Finset.range (s + 1), Nf k with hN0
  have hC0k : ∀ k, k ≤ s → Cf k ≤ C0 := fun k hk =>
    (le_abs_self _).trans (Finset.single_le_sum (f := fun k => |Cf k|) (fun i _ => abs_nonneg _)
      (Finset.mem_range.2 (by omega)))
  have hN0k : ∀ k, k ≤ s → Nf k ≤ N0 := fun k hk =>
    Finset.single_le_sum (f := Nf) (fun i _ => Nat.zero_le _) (Finset.mem_range.2 (by omega))
  have hC00 : 0 ≤ C0 := Finset.sum_nonneg fun i _ => abs_nonneg _
  obtain ⟨NR, hNR3, hNR⟩ := exists_onset_rN hA0 hL0
  refine ⟨C0 + 1, by linarith, max 3 (max (2 * s) (max (nB s A L) (max N0 NR))), le_max_left _ _, ?_⟩
  intro tr P hSel n hn
  have hnW : nWindow tr s A L cψ ≤ n := (le_max_left _ _).trans hn
  have hnE : max 3 (max (2 * s) (max (nB s A L) (max N0 NR))) ≤ n := (le_max_right _ _).trans hn
  have hn3 : 3 ≤ n := (le_max_left _ _).trans hnE
  have hn2s : 2 * s ≤ n := ((le_max_left _ _).trans (le_max_right _ _)).trans hnE
  have hnB : nB s A L ≤ n :=
    (((le_max_left _ _).trans (le_max_right _ _)).trans (le_max_right _ _)).trans hnE
  have hnN0 : N0 ≤ n := ((((le_max_left _ _).trans (le_max_right _ _)).trans
    (le_max_right _ _)).trans (le_max_right _ _)).trans hnE
  have hnNR : NR ≤ n := ((((le_max_right _ _).trans (le_max_right _ _)).trans
    (le_max_right _ _)).trans (le_max_right _ _)).trans hnE
  have hσ : 0 < tr.σ n := hSel.gl.σ_pos n
  have hn0 : n ≠ 0 := by omega
  -- Step 1: the reduced truth
  set tr' := red tr with htr'
  have hSel' := selAssumptions_red hSel
  have hα' : tr'.α n = 0 := red_α tr n
  have hσ' : tr'.σ n = 1 := red_σ tr hσ
  -- Step 2: the design event
  obtain ⟨hPdes, hgood⟩ := design_step hSel' hA hL hcψ hκ hφ0 n hσ' hnW hnB hn2s
  obtain ⟨hp2, hpA⟩ := hSel'.dim.bounds n (by omega)
  set k := (tr'.S0 n).card with hk
  have hk1 : 1 ≤ k := hSel'.s0_pos n
  have hks : k ≤ s := hSel'.sparse.card_S0_le n
  have hrN0 : 0 ≤ rN n := Real.sqrt_nonneg _
  have hFDn := hCN k hk1 hks n ((hN0k k hks).trans hnN0) (tr'.p n) hp2 hpA
  have hCk : ENNReal.ofReal (Cf k * rN n) ≤ ENNReal.ofReal (C0 * rN n) :=
    ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_right (hC0k k hks) hrN0)
  have hdes : (red tr).iidLaw n {D | (fun i => (D i).1) ∉ Agood tr' s A n} ≤ ENNReal.ofReal (rN n) :=
    hPdes.trans (ENNReal.ofReal_le_ofReal (hNR n hnNR _ hpA))
  have hfin : ENNReal.ofReal (C0 * rN n) + ENNReal.ofReal (rN n) = ENNReal.ofReal ((C0 + 1) * rN n) := by
    rw [← ENNReal.ofReal_add (by positivity) hrN0]; ring_nf
  refine ⟨?_, fun hbm => ?_⟩
  · -- part (a)
    refine outerExpLE_of_red hSel.gl n _ (fun D => ENNReal.ofReal (lossIncl tr' φ Cβ n D)) _
      (fun D => ?_) ⟨_, meas_lossIncl tr' φ Cβ n, le_rfl, ?_⟩
    · show ENNReal.ofReal (lossIncl tr φ Cβ n D) =
        ENNReal.ofReal (lossIncl tr' φ Cβ n (scaleY (tr.α n) (tr.σ n) D))
      congr 1
      have hE := exceptional_scaleY hσ (tr.α n) D
      have e1 := postProb_scaleY hn0 hσ (tr.α n) D (fun S _ _ => Jsel tr φ Cβ n ⊆ S)
      have e2 : Jsel tr' φ Cβ n = Jsel tr φ Cβ n := red_Jsel tr hσ φ Cβ
      unfold lossIncl
      split_ifs with h1 h2 h2
      · rfl
      · exact absurd (hE.2 h1) h2
      · exact absurd (hE.1 h2) h1
      · exact congrArg (1 - ·) (e1.symm.trans (congrArg (fun J : Finset (Fin (tr.p n)) =>
          postProb (scaleY (tr.α n) (tr.σ n) D) (fun S _ _ => J ⊆ S)) e2.symm))
    · refine (lintegral_le_good tr' n hα' hσ' _ (meas_lossIncl tr' φ Cβ n)
        (fun D => ENNReal.ofReal_le_one.2 (lossIncl_le_one _ _ _ _ _)) (Agood tr' s A n)
        (ENNReal.ofReal (C0 * rN n)) ?_).trans ?_
      · intro X hX
        obtain ⟨hcl, hJ, -⟩ := hgood X hX
        calc ∫⁻ ε, ENNReal.ofReal (lossIncl tr' φ Cβ n (noiseData X (tr'.β n) ε)) ∂(stdGaussPi n)
            ≤ ∫⁻ ε, ENNReal.ofReal (Ziv n (Cβ ^ 2 / 16) (φ / 2) X (tr'.β n) ε) ∂(stdGaussPi n) :=
              lintegral_mono fun ε => ENNReal.ofReal_le_ofReal
                (lossIncl_le_Ziv tr' φ Cβ _ _ n X ε hcl.nonconst hp2 (hJ Cβ hCβ0))
          _ ≤ _ := (hFDn X (tr'.β n) hcl).1
          _ ≤ _ := hCk
      · rw [← hfin]; exact add_le_add le_rfl hdes
  · -- part (b)
    have hbm' : BetaMinAt tr' φ Cβ n := (red_betaMin tr hσ φ Cβ).2 hbm
    refine outerExpLE_of_red hSel.gl n _ (fun D => ENNReal.ofReal (lossExact tr' n D)) _
      (fun D => congrArg ENNReal.ofReal (lossExact_red tr hn0 hσ D).symm) ⟨_, meas_lossExact tr' n, le_rfl, ?_⟩
    refine (lintegral_le_good tr' n hα' hσ' _ (meas_lossExact tr' n)
      (fun D => ENNReal.ofReal_le_one.2 (lossExact_le_one _ _ _)) (Agood tr' s A n)
      (ENNReal.ofReal (C0 * rN n)) ?_).trans ?_
    · intro X hX
      obtain ⟨hcl, -, hBM⟩ := hgood X hX
      calc ∫⁻ ε, ENNReal.ofReal (lossExact tr' n (noiseData X (tr'.β n) ε)) ∂(stdGaussPi n)
          ≤ ∫⁻ ε, ENNReal.ofReal (Zi X (tr'.β n) ε) ∂(stdGaussPi n) :=
            lintegral_mono fun ε => ENNReal.ofReal_le_ofReal
              (lossExact_le_Zi tr' n X ε hcl.nonconst hp2)
        _ ≤ _ := (hFDn X (tr'.β n) hcl).2 (hBM Cβ hCβ0 hbm')
        _ ≤ _ := hCk
    · rw [← hfin]; exact add_le_add le_rfl hdes

end PD
end TS
end SmcBvs
