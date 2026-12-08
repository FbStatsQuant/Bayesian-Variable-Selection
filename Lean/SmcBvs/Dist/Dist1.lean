import SmcBvs.Dist.LemmaX
import SmcBvs.Dist.Transfer
import SmcBvs.Dist.Dist1.Prod
import SmcBvs.Dist.Dist1.Meas
import SmcBvs.Dist.Dist1.Noise
import SmcBvs.Dist.Dist1.Numeric
import SmcBvs.Dist.Dist1.Pointwise

/-!
# DIST-1, display (1.1), in the good-event form used by PROOF.md (W3-DIST `lemmas/DIST12.md` §D.0–D.5)

Source: `Theory_work/Wave3/W3-DIST/lemmas/DIST12.md` §D.1–§D.4 and PROOF.md §5 Lemma D-3.1(b), (c). The proof
of (1.1) runs on the good event `G_t ∩ 𝒯_{1,t} ∩ 𝓘_t ∩ 𝓗_t`:
* `𝒯_{1,t}`: Lemma T at the deterministic level `d₁ = min{p, 2s₀ʳ + ⌈32t/log n⌉}`, `δ = e^{−t}`, `c = 4σ²`;
* `𝓘_t = {ε̄² ≤ 2σ²t/n}`, `P(𝓘_tᶜ) ≤ 2e^{−t}`;
* `𝓗_t = {Π(Bad_X | D) ≤ e^{−t/2}}` from Lemma X given the design (Fubini over design then noise);
* (D.3) via Lemma H (`dH_sq_le`) and (H-id) (`H_id`); the event inclusion of §D.4 Step 2 with `C′ = 33`, both halves:
  size (item (a): outside `badX`, `|S| ≤ s₀ + ⌈32t/log n⌉ ≤ s₀ + 33t/log n` as `t/log n ≥ 16`) and distance (item (b)).
  `badX` counts `s₀ = supSize β*`; the bridge `D1.supSize_eq_S0_card` turns it into `(tr.S0 n).card`.

Lean form (lead-fixed statement, CP3; DECISIONS L-9): the instance used by PROOF.md §6 — unit noise and zero
intercept (after L-SCALE), `κ₀ = ½` (`t ≤ √n`), the size clause kept (restored by THM1_SIZE, 2026-12-07, for the
signed Theorem 1, `THM1.md` L-Δ4; v1.1 had dropped it as PROOF.md §6 Step 3 did), and the
remainder is the outer measure of the data whose design is outside a design set `G` on which the interfaces
`p_ret = p`, (E; M), (C; M′), (ND; c_D, m_n(t)) hold (PROOF.md Lemma D-3.1(c3), Step 5: `G = E⁺_des(q_n(M))` at LOCK v1.1, so
the design failure is counted once). Exceptional data (`p_ret < 2` or constant `y`) count as failures: the
first is excluded on `G`, the second is null (Lemma D-3.1(b)).

Status: **proved** (0 sorry; `#print axioms dist1_good` standard).
Helper modules `Dist/Dist1/{Prod,Meas,Noise,Numeric,Pointwise}.lean`:
`Prod` (`tr.iidLaw n` = image of `Pₓ^{⊗n} ⊗ N(0, I_n)` under the measurable equivalence `(X, ε) ↦ noiseData X β ε`,
valid on all sets), `Meas` (`D ↦ Π(badX | D)` is Borel, for Tonelli), `Noise` (`P(ε̄² > 2t/n) ≤ 2e^{-t}`, constant
`y` is null), `Numeric` (`η²ₙ(d₁, e^{-t}) ≤ C_T t/n`, `d₁ + 1 ≤ n`, monotonicity of the posterior in the event),
`Pointwise` (§D.3 bound via `dH_sq_le`, `lemmaT`, `H_id`).
Deviation from DIST12.md / N1: instead of a Borel superset `G_max ⊇ G` the proof replaces `G` by the measurable
subset `G₁ := (toMeasurable (Pₓ^{⊗n}) Gᶜ)ᶜ ⊆ G` (same remainder, since the product law of `Gᶜ × ℝⁿ` is `Pₓ^{⊗n}(Gᶜ)`),
so no measurability of the interface conditions (e.g. `NDAvg`) is needed; Tonelli then runs on `G₁`.
Constants: `C_T = 4(34(A+9)+2)`, `Cs = √(C_X² + C_X/2 + 1 + C_T)` (`C_X` from `lemmaX`),
`M0s = max M0 (2s)`, `n0 = max n_X 1600`.
-/

noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory

namespace SmcBvs

/-- The bridge between the population support size used by `badX` and the true model of the size clause
(THM1.md L-Δ4, L-Δ8): `supSize (tr.β n) = |supp β*| = (tr.S0 n).card`. -/
lemma D1.supSize_eq_S0_card (tr : TruthSeq) (n : ℕ) : supSize (tr.β n) = (tr.S0 n).card := by
  classical
  unfold supSize TruthSeq.S0
  congr 1

/-- The size half of the inclusion of DIST12.md §D.4 Step 2, item (a), with `C′ = 33`: outside `badX` (size constant
32), `|S| ≤ s₀ + ⌈32 t / log n⌉ < s₀ + 32 t / log n + 1 ≤ s₀ + 33 t / log n`, as `t / log n ≥ 16`. -/
lemma D1.not_size_of_not_badX {n : ℕ} (tr : TruthSeq) (D : Data n (tr.p n)) (C t : ℝ)
    (S : Finset (Fin (tr.p n))) (θ : S → ℝ) (v : ℝ) (hlog : 0 < Real.log n) (ht : 16 * Real.log n ≤ t)
    (hbad : ¬ badX D (tr.β n) (supSize (tr.β n)) C 32 t S θ v) :
    ¬ (((tr.S0 n).card : ℝ) + 33 * t / Real.log n < (S.card : ℝ)) := by
  intro hsize
  have hcard : S.card ≤ supSize (tr.β n) + ⌈32 * t / Real.log n⌉₊ :=
    not_lt.mp fun h => hbad (Or.inr (Or.inr h))
  rw [D1.supSize_eq_S0_card] at hcard
  have hcardR : (S.card : ℝ) ≤ ((tr.S0 n).card : ℝ) + (⌈32 * t / Real.log n⌉₊ : ℝ) := by
    exact_mod_cast hcard
  have ht0 : 0 ≤ t := by linarith
  have hceil : (⌈32 * t / Real.log n⌉₊ : ℝ) < 32 * t / Real.log n + 1 :=
    Nat.ceil_lt_add_one (div_nonneg (by linarith) hlog.le)
  have h16 : 16 ≤ t / Real.log n := by rw [le_div_iff₀ hlog]; linarith
  have h33 : 32 * t / Real.log n + 1 ≤ 33 * t / Real.log n := by
    rw [show 33 * t / Real.log n = 32 * t / Real.log n + t / Real.log n by ring]; linarith
  linarith

/-- **DIST-1 (1.1), good-event form** (DIST12.md §D.4; PROOF.md Lemma D-3.1(b), (c); `THM1.md` C.3a), unit-noise
instance, with the size clause `|S| > s₀ + 33 t / log n` (`C′ = 33`). -/
theorem dist1_good (s : ℕ) {A M M' cD : ℝ} (hA : 1 ≤ A) (hM : 0 ≤ M) (hM' : 0 ≤ M') (hcD : 0 < cD) :
    ∃ Cs M0s : ℝ, 1 ≤ Cs ∧ 16 ≤ M0s ∧ ∃ n0 : ℕ, ∀ n : ℕ, n0 ≤ n →
      ∀ t : ℝ, M0s * Real.log n ≤ t → t ≤ Real.sqrt n →
      ∀ tr : TruthSeq, tr.α n = 0 → tr.σ n = 1 → 2 ≤ tr.p n → (tr.p n : ℝ) ≤ (n : ℝ) ^ A →
        (tr.S0 n).card ≤ s →
      ∀ G : Set (Fin n → Fin (tr.p n) → ℝ),
        (∀ X ∈ G, (∀ j, ¬ IsConstVec (xcol (DX X) j)) ∧
          ∑ i, muVec (DX X) (tr.β n) i ^ 2 ≤ n * M ∧
          ∑ j, thetaVec (DX X) (tr.β n) j ^ 2 ≤ n * M' ∧
          NDAvg n (Xmat (DX X)) (tr.S0 n) cD
            (mcut n (tr.p n) (tr.S0 n).card (capK n (tr.p n)) t)) →
        tr.iidLaw n {D | Exceptional D ∨ Real.exp (-(t / 2)) <
            postProb D (fun S θ v => Cs * Real.sqrt (t / n) < dH tr n D S θ v ∨
              ((tr.S0 n).card : ℝ) + 33 * t / Real.log n < (S.card : ℝ))}
          ≤ ENNReal.ofReal (3 * Real.exp (-(t / 2))) + tr.iidLaw n {D | (fun i => (D i).1) ∉ G} := by
  classical
  obtain ⟨CX, M0, hCX, hM0, nX, hX⟩ := lemmaX s hA hM hM' hcD
  set CT : ℝ := 4 * (34 * (A + 9) + 2) with hCT
  have hCT0 : 0 ≤ CT := by rw [hCT]; nlinarith
  set K : ℝ := CX ^ 2 + CX / 2 + 1 + CT with hK
  have hK1 : 1 ≤ K := by nlinarith [sq_nonneg CX]
  refine ⟨Real.sqrt K, max M0 (2 * s), ?_, le_trans hM0 (le_max_left _ _), max nX 1600, ?_⟩
  · rw [show (1 : ℝ) = Real.sqrt 1 by simp]; exact Real.sqrt_le_sqrt hK1
  intro n hn t ht0 ht1 tr hα hσ hp2 hpA hS0 G hG
  have hnX : nX ≤ n := le_trans (le_max_left _ _) hn
  have hn1600 : 1600 ≤ n := le_trans (le_max_right _ _) hn
  have hn3 : 3 ≤ n := by omega
  have hn2 : 2 ≤ n := by omega
  have hnR : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hL1 : 1 ≤ Real.log n := log_ge_one hn3
  have hL0 : 0 < Real.log n := by linarith
  have ht16L : 16 * Real.log n ≤ t :=
    le_trans (mul_le_mul_of_nonneg_right (le_trans hM0 (le_max_left _ _)) hL0.le) ht0
  have hM0L : M0 * Real.log n ≤ t :=
    le_trans (mul_le_mul_of_nonneg_right (le_max_left _ _) hL0.le) ht0
  have h2sL : 2 * (s : ℝ) * Real.log n ≤ t :=
    le_trans (mul_le_mul_of_nonneg_right (le_max_right _ _) hL0.le) ht0
  have ht16 : 16 ≤ t := by linarith
  have htn0 : 0 ≤ t := by linarith
  -- the Lemma-T level
  set d : ℕ := min (tr.p n) (2 * s + ⌈32 * t / Real.log n⌉₊) with hd
  have hm1 : 1 ≤ ⌈32 * t / Real.log n⌉₊ :=
    Nat.one_le_iff_ne_zero.mpr (Nat.pos_iff_ne_zero.mp (Nat.ceil_pos.mpr (by positivity)))
  have hd1 : 1 ≤ d := le_min (by omega) (by omega)
  have hdP : d ≤ tr.p n := min_le_left _ _
  have hdn : d + 1 ≤ n := by
    have := D1.d_succ_le (s := s) hn1600 hL1 htn0 ht1 h2sL
    have h' : d ≤ 2 * s + ⌈32 * t / Real.log n⌉₊ := min_le_right _ _
    omega
  have hη : etaSq (tr.p n) n d (Real.exp (-t)) ≤ CT * (t / n) :=
    D1.etaSq_le hA hn3 hp2 hpA ht16L h2sL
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
  set TB := transferBad (tr.Px n) n d (Real.exp (-t)) with hTB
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
  have hμTB : (μX.prod ν) (TB ×ˢ Set.univ) ≤ ENNReal.ofReal (Real.exp (-t)) := by
    rw [Measure.prod_prod, measure_univ, mul_one]
    exact lemmaT (tr.Px n) hd1 hdP hdn (Real.exp_pos _) (by
      have := Real.exp_lt_exp.mpr (show -t < 0 by linarith)
      rwa [Real.exp_zero] at this)
  have hμI : (μX.prod ν) (Set.univ ×ˢ Ibad) ≤ ENNReal.ofReal (2 * Real.exp (-t)) := by
    rw [Measure.prod_prod, measure_univ, one_mul]
    exact D1.noise_mean_tail (by omega) htn0
  have hμH : (μX.prod ν) (FH ∩ G1 ×ˢ Set.univ) ≤ ENNReal.ofReal (2 * Real.exp (-(t / 2))) := by
    rw [Measure.prod_apply (hFHm.inter (hG1m.prod MeasurableSet.univ))]
    calc ∫⁻ X, ν (Prod.mk X ⁻¹' (FH ∩ G1 ×ˢ Set.univ)) ∂μX
        ≤ ∫⁻ _X, ENNReal.ofReal (2 * Real.exp (-(t / 2))) ∂μX := by
          refine lintegral_mono fun X => ?_
          by_cases hXG1 : X ∈ G1
          · obtain ⟨hnc, hmu, hth, hnd⟩ := hG X (hG1G X hXG1)
            have := hX n hnX t hM0L ht1 (tr.p n) X (tr.β n) hp2 hpA hS0 hnc hmu hth hnd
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
      (B' ×ˢ Set.univ ∪ TB ×ˢ Set.univ ∪ Set.univ ×ˢ Ibad ∪ FC) ∪ (FH ∩ G1 ×ˢ Set.univ) := by
    intro z hz
    obtain ⟨X, ε⟩ := z
    by_cases hXB' : X ∈ B'
    · exact Or.inl (Or.inl (Or.inl (Or.inl ⟨hXB', trivial⟩)))
    have hXG1 : X ∈ G1 := hXB'
    by_cases hXT : X ∈ TB
    · exact Or.inl (Or.inl (Or.inl (Or.inr ⟨hXT, trivial⟩)))
    by_cases hXI : 2 * t / n < smean ε ^ 2
    · exact Or.inl (Or.inl (Or.inr ⟨trivial, hXI⟩))
    by_cases hXC : IsConstVec (yraw (noiseData X (tr.β n) ε))
    · exact Or.inl (Or.inr hXC)
    refine Or.inr ⟨?_, hXG1, trivial⟩
    obtain ⟨hnc, hmu, hth, hnd⟩ := hG X (hG1G X hXG1)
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
        hdH'.resolve_right (D1.not_size_of_not_badX tr _ CX t S θ v hL0 ht16L hbad)
      have hsq := D1.dH_sq_good tr n hn2 hα hσ X ε t CX CT s d hCX.le htn0 hS0 hd hXC hXT
        (not_lt.mp hXI) hη S θ v hv hbad
      have hdH0 : 0 ≤ dH tr n (noiseData X (tr.β n) ε) S θ v := by
        unfold dH hellinger; exact Real.sqrt_nonneg _
      have hle : dH tr n (noiseData X (tr.β n) ε) S θ v ≤ Real.sqrt K * Real.sqrt (t / n) := by
        rw [← Real.sqrt_mul (by linarith [hK1])]
        calc dH tr n (noiseData X (tr.β n) ε) S θ v
            = Real.sqrt (dH tr n (noiseData X (tr.β n) ε) S θ v ^ 2) := (Real.sqrt_sq hdH0).symm
          _ ≤ _ := Real.sqrt_le_sqrt hsq
      linarith
  -- assemble
  rw [hrem, D1.iidLaw_apply tr n hα hσ]
  have e1 : (μX.prod ν) (B' ×ˢ Set.univ) = μX B := by
    rw [Measure.prod_prod, measure_univ, mul_one, hremB']
  have hU1 := measure_union_le (μ := μX.prod ν)
    (B' ×ˢ Set.univ ∪ TB ×ˢ Set.univ ∪ Set.univ ×ˢ Ibad ∪ FC) (FH ∩ G1 ×ˢ Set.univ)
  have hU2 := measure_union_le (μ := μX.prod ν)
    (B' ×ˢ Set.univ ∪ TB ×ˢ Set.univ ∪ Set.univ ×ˢ Ibad) FC
  have hU3 := measure_union_le (μ := μX.prod ν)
    (B' ×ˢ Set.univ ∪ TB ×ˢ Set.univ) (Set.univ ×ˢ Ibad)
  have hU4 := measure_union_le (μ := μX.prod ν) (B' ×ˢ Set.univ) (TB ×ˢ Set.univ)
  have hsum : (μX.prod ν) ((B' ×ˢ Set.univ ∪ TB ×ˢ Set.univ ∪ Set.univ ×ˢ Ibad ∪ FC) ∪
      (FH ∩ G1 ×ˢ Set.univ)) ≤
      μX B + ENNReal.ofReal (Real.exp (-t)) + ENNReal.ofReal (2 * Real.exp (-t)) + 0 +
        ENNReal.ofReal (2 * Real.exp (-(t / 2))) := by
    refine le_trans hU1 (add_le_add ?_ hμH)
    refine le_trans hU2 (add_le_add ?_ hμFC.le)
    refine le_trans hU3 (add_le_add ?_ hμI)
    exact le_trans hU4 (add_le_add e1.le hμTB)
  have hE : 3 * Real.exp (-t) ≤ Real.exp (-(t / 2)) := by
    have h1 : Real.exp (-t) = Real.exp (-(t / 2)) * Real.exp (-(t / 2)) := by
      rw [← Real.exp_add]; congr 1; ring
    have h2 : 3 ≤ Real.exp (t / 2) := by
      have := Real.add_one_le_exp (t / 2); linarith
    have h3 : Real.exp (-(t / 2)) * Real.exp (t / 2) = 1 := by
      rw [← Real.exp_add]; simp
    have h4 : 0 < Real.exp (-(t / 2)) := Real.exp_pos _
    nlinarith
  have hfin : ENNReal.ofReal (Real.exp (-t)) + ENNReal.ofReal (2 * Real.exp (-t)) +
      ENNReal.ofReal (2 * Real.exp (-(t / 2))) ≤ ENNReal.ofReal (3 * Real.exp (-(t / 2))) := by
    rw [← ENNReal.ofReal_add (Real.exp_pos _).le (by positivity),
      ← ENNReal.ofReal_add (by positivity) (by positivity)]
    apply ENNReal.ofReal_le_ofReal
    have := Real.exp_pos (-(t / 2))
    linarith
  calc (μX.prod ν) (Φ ⁻¹' {D | Exceptional D ∨ Real.exp (-(t / 2)) <
        postProb D (fun S θ v => Real.sqrt K * Real.sqrt (t / n) < dH tr n D S θ v ∨
          ((tr.S0 n).card : ℝ) + 33 * t / Real.log n < (S.card : ℝ))})
      ≤ _ := le_trans (measure_mono hsub) hsum
    _ = (ENNReal.ofReal (Real.exp (-t)) + ENNReal.ofReal (2 * Real.exp (-t)) +
          ENNReal.ofReal (2 * Real.exp (-(t / 2)))) + μX B := by ring
    _ ≤ ENNReal.ofReal (3 * Real.exp (-(t / 2))) + μX B := add_le_add hfin le_rfl

end SmcBvs
