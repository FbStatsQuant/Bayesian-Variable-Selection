import SmcBvs.Dist.Tests.Main
import SmcBvs.Dist.Dist1.Prod
import SmcBvs.Dist.Dist1.Meas
import SmcBvs.Dist.Dist1.Noise
import SmcBvs.Dist.Dist1.Numeric
import SmcBvs.Dist.Dist1.Pointwise
import SmcBvs.ThmD.E2Raw

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory Matrix

namespace SmcBvs

private lemma supSize_eq_S0_card (tr : TruthSeq) (n : ℕ) : supSize (tr.β n) = (tr.S0 n).card := by
  classical
  unfold supSize TruthSeq.S0
  congr 1

private lemma not_size_of_not_badX {n : ℕ} (tr : TruthSeq) (D : Data n (tr.p n)) (C t : ℝ)
    (S : Finset (Fin (tr.p n))) (θ : S → ℝ) (v : ℝ) (hlog : 0 < Real.log n) (ht : 16 * Real.log n ≤ t)
    (hbad : ¬ badX D (tr.β n) (supSize (tr.β n)) C 32 t S θ v) :
    ¬ (((tr.S0 n).card : ℝ) + 33 * t / Real.log n < (S.card : ℝ)) := by
  intro hsize
  have hcard : S.card ≤ supSize (tr.β n) + ⌈32 * t / Real.log n⌉₊ :=
    not_lt.mp fun h => hbad (Or.inr (Or.inr h))
  rw [supSize_eq_S0_card] at hcard
  have hcardR : (S.card : ℝ) ≤ ((tr.S0 n).card : ℝ) + (⌈32 * t / Real.log n⌉₊ : ℝ) := by
    exact_mod_cast hcard
  have ht0 : 0 ≤ t := by linarith
  have hceil : (⌈32 * t / Real.log n⌉₊ : ℝ) < 32 * t / Real.log n + 1 :=
    Nat.ceil_lt_add_one (div_nonneg (by linarith) hlog.le)
  have h16 : 16 ≤ t / Real.log n := by rw [le_div_iff₀ hlog]; linarith
  have h33 : 32 * t / Real.log n + 1 ≤ 33 * t / Real.log n := by
    rw [show 33 * t / Real.log n = 32 * t / Real.log n + t / Real.log n by ring]; linarith
  linarith

theorem dist1_good_tests (s : ℕ) {A M g0 : ℝ} (hA : 1 ≤ A) (hM : 0 ≤ M) (hg0 : 0 < g0) :
    ∃ Cs M0s : ℝ, 1 ≤ Cs ∧ 16 ≤ M0s ∧ ∀ Cw : ℝ, 1 ≤ Cw → ∃ n0 : ℕ,
      ∀ n : ℕ, n0 ≤ n → ∀ t : ℝ, M0s * Real.log n ≤ t → t ≤ Real.sqrt n →
      ∀ (tr : TruthSeq) (q : ℕ),
        tr.α n = 0 → tr.σ n = 1 → 2 ≤ tr.p n → (tr.p n : ℝ) ≤ (n : ℝ) ^ A →
        (tr.S0 n).card ≤ s → (∀ j, MemLp (fun x : Fin (tr.p n) → ℝ => x j) 2 (tr.Px n)) →
        1 ≤ q → (q : ℝ) ≤ Cw * t →
        (tr.p n ≤ q ∨ (2 : ℝ)⁻¹ ^ q ≤ Real.exp (-8 * t)) →
        (tr.S0 n).card ≤ min q (capK n (tr.p n)) →
      ∀ G : Set (Fin n → Fin (tr.p n) → ℝ),
        (∀ X ∈ G, (∀ j, ¬ IsConstVec (xcol (DX X) j)) ∧
          ∑ i, muVec (DX X) (tr.β n) i ^ 2 ≤ n * M ∧
          FW (Xmat (DX X)) q g0 ∧
          ∀ (a : ℝ) (u : Fin (tr.p n) → ℝ), supSize u ≤ 2 * s + ⌈32 * t / Real.log n⌉₊ →
            ∫ x, (a + u ⬝ᵥ x) ^ 2 ∂(tr.Px n) ≤ 2 / n * ∑ i, (a + u ⬝ᵥ X i) ^ 2) →
        tr.iidLaw n {D | Exceptional D ∨ Real.exp (-(t / 2)) <
            postProb D (fun S θ v => Cs * Real.sqrt (t / n) < dH tr n D S θ v ∨
              ((tr.S0 n).card : ℝ) + 33 * t / Real.log n < (S.card : ℝ))}
          ≤ ENNReal.ofReal (3 * Real.exp (-(t / 2))) + tr.iidLaw n {D | (fun i => (D i).1) ∉ G} := by
  classical
  obtain ⟨M0, hM0, _, hX⟩ := lemmaX_tests s hA hM hg0
  let CX := CX0 A
  have hCX : 0 ≤ CX := sq_nonneg _
  let K := CX ^ 2 + CX / 2 + 1
  have hK1 : 1 ≤ K := by dsimp [K]; nlinarith [sq_nonneg CX, hCX]
  refine ⟨Real.sqrt K, M0, ?_, hM0, fun Cw hCw => ?_⟩
  · rw [show (1 : ℝ) = Real.sqrt 1 by simp]; exact Real.sqrt_le_sqrt hK1
  obtain ⟨nX, _, hXn⟩ := hX Cw hCw
  refine ⟨max nX 1600, ?_⟩
  intro n hn t ht0 ht1 tr q hα hσ hp2 hpA hS0 hL2 hq1 hqw htail hcap G hG
  have hnX : nX ≤ n := le_trans (le_max_left _ _) hn
  have hn1600 : 1600 ≤ n := le_trans (le_max_right _ _) hn
  have hn3 : 3 ≤ n := by omega
  have hn2 : 2 ≤ n := by omega
  have hnR : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hL1 : 1 ≤ Real.log n := log_ge_one hn3
  have hL0 : 0 < Real.log n := by linarith
  have ht16L : 16 * Real.log n ≤ t :=
    (mul_le_mul_of_nonneg_right hM0 hL0.le).trans ht0
  have ht16 : 16 ≤ t := by linarith
  have htn0 : 0 ≤ t := by linarith
  -- measure-theoretic set-up
  have : IsProbabilityMeasure (Measure.pi fun _ : Fin n => tr.Px n) := inferInstance
  set μX : Measure (Fin n → Fin (tr.p n) → ℝ) := Measure.pi fun _ : Fin n => tr.Px n with hμX
  set ν : Measure (Fin n → ℝ) := stdGaussPi n with hν
  have : IsProbabilityMeasure ν := by
    rw [hν, stdGaussPi]; infer_instance
  set Φ := D1.noiseEquiv (n := n) (tr.β n) with hΦ
  set B : Set (Fin n → Fin (tr.p n) → ℝ) := {X | X ∉ G} with hB
  set B' : Set (Fin n → Fin (tr.p n) → ℝ) := toMeasurable μX B with hB'
  set G1 : Set (Fin n → Fin (tr.p n) → ℝ) := B'ᶜ with hG1
  have hG1m : MeasurableSet G1 := (measurableSet_toMeasurable μX B).compl
  have hG1G : ∀ X ∈ G1, X ∈ G := by
    intro X hX1
    by_contra hXG
    exact hX1 (subset_toMeasurable μX B hXG)
  -- the remainder term
  have hrem : tr.iidLaw n {D | (fun i => (D i).1) ∉ G} = μX B := by
    rw [D1.iidLaw_apply tr n hα hσ]
    have : Φ ⁻¹' {D | (fun i => (D i).1) ∉ G} = B ×ˢ Set.univ := by
      ext z; simp [hΦ, D1.noiseEquiv_apply, noiseData, hB]
    rw [this, Measure.prod_prod, measure_univ, mul_one]
  have hremB' : μX B' = μX B := measure_toMeasurable B
  -- the sets
  set Ibad : Set (Fin n → ℝ) := {ε | 2 * t / n < smean ε ^ 2} with hIbad
  set FC : Set ((Fin n → Fin (tr.p n) → ℝ) × (Fin n → ℝ)) :=
    Φ ⁻¹' {D | IsConstVec (yraw D)} with hFC
  set FH : Set ((Fin n → Fin (tr.p n) → ℝ) × (Fin n → ℝ)) :=
    Φ ⁻¹' {D | Real.exp (-(t / 2)) <
      postProb D (badX D (tr.β n) (supSize (tr.β n)) CX 32 t)} with hFH
  have hFCm : MeasurableSet FC := by
    refine Φ.measurable ?_
    have : {D : Data n (tr.p n) | IsConstVec (yraw D)} =
        ⋂ i, ⋂ k, {D | yraw D i = yraw D k} := by
      ext D; simp [IsConstVec]
    rw [this]
    exact MeasurableSet.iInter fun i => MeasurableSet.iInter fun k =>
      measurableSet_eq_fun (D1.meas_yraw i) (D1.meas_yraw k)
  have hFHm : MeasurableSet FH := by
    refine Φ.measurable ?_
    exact measurableSet_lt measurable_const
      (D1.meas_postProb_badX (n := n) (tr.β n) (supSize (tr.β n)) CX 32 t)
  -- the probability bounds
  have hμFC : (μX.prod ν) FC = 0 := by
    rw [Measure.prod_apply hFCm]
    have : ∀ X, ν (Prod.mk X ⁻¹' FC) = 0 := fun X => D1.const_y_null hn2 X (tr.β n)
    simp [this]
  have hμI : (μX.prod ν) (Set.univ ×ˢ Ibad) ≤ ENNReal.ofReal (2 * Real.exp (-t)) := by
    rw [Measure.prod_prod, measure_univ, one_mul]
    exact D1.noise_mean_tail (by omega) htn0
  have hμH : (μX.prod ν) (FH ∩ G1 ×ˢ Set.univ) ≤ ENNReal.ofReal (2 * Real.exp (-(t / 2))) := by
    rw [Measure.prod_apply (hFHm.inter (hG1m.prod MeasurableSet.univ))]
    calc ∫⁻ X, ν (Prod.mk X ⁻¹' (FH ∩ G1 ×ˢ Set.univ)) ∂μX
        ≤ ∫⁻ _X, ENNReal.ofReal (2 * Real.exp (-(t / 2))) ∂μX := by
          refine lintegral_mono fun X => ?_
          by_cases hXG1 : X ∈ G1
          · obtain ⟨hnc, hmu, hFW, -⟩ := hG X (hG1G X hXG1)
            have := hXn n hnX t ht0 ht1 (tr.p n) q X (tr.β n) hp2 hpA
              (by rwa [supSize_eq_S0_card]) hq1 hqw htail
              (show (suppF (tr.β n)).card ≤ _ from hcap) hnc hmu hFW
            refine le_trans (measure_mono ?_) this
            intro ε hε
            exact hε.1
          · have : Prod.mk X ⁻¹' (FH ∩ G1 ×ˢ Set.univ) = ∅ := by
              ext ε; simp [hXG1]
            rw [this]; simp
      _ = ENNReal.ofReal (2 * Real.exp (-(t / 2))) := by simp
  -- the pointwise inclusion
  have hsub : Φ ⁻¹' {D | Exceptional D ∨ Real.exp (-(t / 2)) <
        postProb D (fun S θ v => Real.sqrt K * Real.sqrt (t / n) < dH tr n D S θ v ∨
          ((tr.S0 n).card : ℝ) + 33 * t / Real.log n < (S.card : ℝ))} ⊆
      (B' ×ˢ Set.univ ∪ Set.univ ×ˢ Ibad ∪ FC) ∪ (FH ∩ G1 ×ˢ Set.univ) := by
    intro z hz
    obtain ⟨X, ε⟩ := z
    by_cases hXB' : X ∈ B'
    · exact Or.inl (Or.inl (Or.inl ⟨hXB', trivial⟩))
    have hXG1 : X ∈ G1 := hXB'
    by_cases hXI : 2 * t / n < smean ε ^ 2
    · exact Or.inl (Or.inl (Or.inr ⟨trivial, hXI⟩))
    by_cases hXC : IsConstVec (yraw (noiseData X (tr.β n) ε))
    · exact Or.inl (Or.inr hXC)
    refine Or.inr ⟨?_, hXG1, trivial⟩
    obtain ⟨hnc, _, _, hE2⟩ := hG X (hG1G X hXG1)
    have hz' : Exceptional (noiseData X (tr.β n) ε) ∨ Real.exp (-(t / 2)) <
        postProb (noiseData X (tr.β n) ε)
          (fun S θ v => Real.sqrt K * Real.sqrt (t / n) < dH tr n (noiseData X (tr.β n) ε) S θ v ∨
            ((tr.S0 n).card : ℝ) + 33 * t / Real.log n < (S.card : ℝ)) := hz
    rcases hz' with hexc | hpost
    · exfalso
      rcases hexc with hlt | hc
      · have hret : retained (noiseData X (tr.β n) ε) = Finset.univ := by
          ext j
          simp only [retained, Finset.mem_filter, Finset.mem_univ, true_and]
          exact iff_of_true (hnc j) trivial
        have : pret (noiseData X (tr.β n) ε) = tr.p n := by
          unfold pret; rw [hret]; simp
        omega
      · exact hXC hc
    · show Real.exp (-(t / 2)) < postProb (noiseData X (tr.β n) ε)
        (badX (noiseData X (tr.β n) ε) (tr.β n) (supSize (tr.β n)) CX 32 t)
      refine lt_of_lt_of_le hpost (D1.postProb_mono _ ?_)
      intro S θ v hv hdH'
      by_contra hbad
      -- the size half of the inclusion (DIST12.md §D.4 Step 2, item (a); `C′ = 33`)
      have hdH : Real.sqrt K * Real.sqrt (t / n) < dH tr n (noiseData X (tr.β n) ε) S θ v :=
        hdH'.resolve_right (not_size_of_not_badX tr _ CX t S θ v hL0 ht16L hbad)
      have hsq := D1.dH_sq_good tr n hn2 hα hσ X ε t CX 0 s le_rfl htn0 hS0 hL2 hE2 hXC
        (not_lt.mp hXI) S θ v hv hbad
      have hdH0 : 0 ≤ dH tr n (noiseData X (tr.β n) ε) S θ v := by
        unfold dH hellinger; exact Real.sqrt_nonneg _
      have hle : dH tr n (noiseData X (tr.β n) ε) S θ v ≤ Real.sqrt K * Real.sqrt (t / n) := by
        rw [← Real.sqrt_mul (by linarith [hK1])]
        calc dH tr n (noiseData X (tr.β n) ε) S θ v
            = Real.sqrt (dH tr n (noiseData X (tr.β n) ε) S θ v ^ 2) := (Real.sqrt_sq hdH0).symm
          _ ≤ _ := Real.sqrt_le_sqrt (by simpa only [K, add_zero] using hsq)
      linarith
  -- assemble
  rw [hrem, D1.iidLaw_apply tr n hα hσ]
  have e1 : (μX.prod ν) (B' ×ˢ Set.univ) = μX B := by
    rw [Measure.prod_prod, measure_univ, mul_one, hremB']
  have hU1 := measure_union_le (μ := μX.prod ν)
    (B' ×ˢ Set.univ ∪ Set.univ ×ˢ Ibad ∪ FC) (FH ∩ G1 ×ˢ Set.univ)
  have hU2 := measure_union_le (μ := μX.prod ν) (B' ×ˢ Set.univ ∪ Set.univ ×ˢ Ibad) FC
  have hU3 := measure_union_le (μ := μX.prod ν) (B' ×ˢ Set.univ) (Set.univ ×ˢ Ibad)
  have hsum : (μX.prod ν) ((B' ×ˢ Set.univ ∪ Set.univ ×ˢ Ibad ∪ FC) ∪ (FH ∩ G1 ×ˢ Set.univ)) ≤
      μX B + ENNReal.ofReal (2 * Real.exp (-t)) + 0 + ENNReal.ofReal (2 * Real.exp (-(t / 2))) := by
    refine le_trans hU1 (add_le_add ?_ hμH)
    refine le_trans hU2 (add_le_add ?_ hμFC.le)
    exact le_trans hU3 (add_le_add e1.le hμI)
  have hE : 3 * Real.exp (-t) ≤ Real.exp (-(t / 2)) := by
    have h1 : Real.exp (-t) = Real.exp (-(t / 2)) * Real.exp (-(t / 2)) := by
      rw [← Real.exp_add]; congr 1; ring
    have h2 : 3 ≤ Real.exp (t / 2) := by
      have := Real.add_one_le_exp (t / 2); linarith
    have h3 : Real.exp (-(t / 2)) * Real.exp (t / 2) = 1 := by
      rw [← Real.exp_add]; simp
    have h4 : 0 < Real.exp (-(t / 2)) := Real.exp_pos _
    nlinarith
  have hfin : ENNReal.ofReal (2 * Real.exp (-t)) + ENNReal.ofReal (2 * Real.exp (-(t / 2))) ≤
      ENNReal.ofReal (3 * Real.exp (-(t / 2))) := by
    rw [← ENNReal.ofReal_add (by positivity) (by positivity)]
    apply ENNReal.ofReal_le_ofReal
    have := Real.exp_pos (-t)
    linarith
  calc (μX.prod ν) (Φ ⁻¹' {D | Exceptional D ∨ Real.exp (-(t / 2)) <
        postProb D (fun S θ v => Real.sqrt K * Real.sqrt (t / n) < dH tr n D S θ v ∨
          ((tr.S0 n).card : ℝ) + 33 * t / Real.log n < (S.card : ℝ))})
      ≤ _ := le_trans (measure_mono hsub) hsum
    _ = (ENNReal.ofReal (2 * Real.exp (-t)) + ENNReal.ofReal (2 * Real.exp (-(t / 2)))) + μX B := by ring
    _ ≤ ENNReal.ofReal (3 * Real.exp (-(t / 2))) + μX B := add_le_add hfin le_rfl

end SmcBvs
